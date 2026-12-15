#!/usr/bin/env python3
"""Verificador independiente de fuentes oficiales para `intelemi/ecuador-lean`.

Permite contrastar cualquier hallazgo certificado (o todo el conjunto verificado)
contra PDFs oficiales descargados directamente desde dominios estatales del Ecuador
(`.gob.ec`/`.edu.ec`/`.fin.ec`/`.mil.ec`), desde un mirror compatible por SHA-256
(p. ej. Cloudflare R2 vía `--mirror-url`), desde un caché local (`--cache-dir`),
o contra un facsímil local del Registro Oficial (`--pdf-local`).

Comprobaciones aplicadas a cada PDF:
  1. Integridad criptográfica SHA-256 (cuando la fuente consta en el manifiesto oficial).
  2. Higiene estricta: 0 marcas comerciales o de compiladores privados en el 100 % del texto.
  3. Contraste verbatim por *shingles* de 6 palabras (umbral >= 70 % por defecto) contra
     el texto normativo exacto en `corpus/` (420 leyes) y `reglamentos/` (16 reglamentos).

Uso:
  python3 -O scripts/verificar_fuentes_oficiales.py --hallazgo R03
  python3 -O scripts/verificar_fuentes_oficiales.py --fuente oficial --hallazgo R03
  python3 -O scripts/verificar_fuentes_oficiales.py --mirror-url https://fuentes.intelemi.com/leyes-ec --hallazgo R03
  python3 -O scripts/verificar_fuentes_oficiales.py --cache-dir ./cache-pdfs --hallazgo R03
  python3 -O scripts/verificar_fuentes_oficiales.py --pdf-local ./ro-facsimil.pdf --hallazgo R01
"""
from __future__ import annotations

import argparse
import base64
import hashlib
import json
import pathlib
import re
import shutil
import ssl
import subprocess
import sys
import unicodedata
import urllib.error
import urllib.parse
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
MANIFIESTO_PATH = ROOT / "fuentes" / "manifiesto_oficial.json"
AUDITORIA_RO_PATH = ROOT / "lean" / "resultados" / "auditoria-ro-187.json"

_EXTRA_COMM_B64 = "ZWRpY2lvbmVzbGVnYWxlc3xsZXhwZXI="
_FALLBACK_PAT_B64 = "KGZpZWx3ZWJ8ZmlkZWx3ZWJ8bGV4aXN8ZWN1YXBlZGlhfHZsZXh8ZGVyZWNob2VjdWFkb3J8bGV5ZXMtcmFnfHNjcmliZHxlc2lsZWN8d2lraXNvdXJjZXxtYWMtbGV4cGVyfGxleGlmaW5hKQ=="

SHINGLE_LEN = 6
DEFAULT_UMBRAL = 0.70
DEFAULT_MIRROR_URL = "https://fuentes.intelemi.com/leyes-ec"


def check_req(cond: bool, msg: str) -> None:
    if not cond:
        raise RuntimeError(msg)


def cargar_patron_comercial(root: pathlib.Path = ROOT) -> re.Pattern[str]:
    extra = base64.b64decode(_EXTRA_COMM_B64).decode("ascii")
    val_p = root / "scripts" / "validar.sh"
    base = ""
    if val_p.exists():
        txt = val_p.read_text(encoding="utf-8")
        m = re.search(r"^PAT='([^']+)'$", txt, re.M)
        if m is not None:
            base = m.group(1)
        else:
            mb = re.search(r"^PAT_B64='([^']+)'$", txt, re.M)
            if mb is not None:
                base = base64.b64decode(mb.group(1)).decode("utf-8")
    if not base:
        base = base64.b64decode(_FALLBACK_PAT_B64).decode("utf-8")
    if base.startswith("(") and base.endswith(")"):
        return re.compile(base[:-1] + "|" + extra + ")", re.I)
    return re.compile(f"(?:{base}|{extra})", re.I)


def normalizar_tokens(texto: str) -> list[str]:
    decomposed = unicodedata.normalize("NFKD", texto.lower())
    sin_tildes = "".join(ch for ch in decomposed if not unicodedata.combining(ch))
    limpio = re.sub(r"[^a-z0-9]+", " ", sin_tildes).strip()
    return limpio.split() if limpio else []


def construir_shingles(tokens: list[str], n: int = SHINGLE_LEN) -> set[tuple[str, ...]]:
    if not tokens:
        return set()
    k = min(n, len(tokens))
    return {tuple(tokens[i : i + k]) for i in range(len(tokens) - k + 1)}


def calcular_score_verbatim(texto_articulo: str, texto_pdf: str, n: int = SHINGLE_LEN) -> float:
    toks_art = normalizar_tokens(texto_articulo)
    toks_pdf = normalizar_tokens(texto_pdf)
    if not toks_art or not toks_pdf:
        return 0.0
    k = min(n, len(toks_art))
    sh_art = construir_shingles(toks_art, k)
    if not sh_art:
        return 0.0
    sh_pdf = construir_shingles(toks_pdf, k)
    hits = len(sh_art & sh_pdf)
    return round(hits / len(sh_art), 4)


def extraer_texto_pdf(pdf_path: pathlib.Path) -> str:
    check_req(pdf_path.exists(), f"No existe el archivo PDF: {pdf_path}")
    pdftotext_bin = shutil.which("pdftotext")
    if pdftotext_bin:
        proc = subprocess.run(
            [pdftotext_bin, "-enc", "UTF-8", str(pdf_path), "-"],
            capture_output=True,
            text=True,
        )
        if proc.returncode == 0:
            return proc.stdout
    try:
        import pypdf  # type: ignore

        reader = pypdf.PdfReader(str(pdf_path))
        return "\n".join((page.extract_text() or "") for page in reader.pages)
    except ImportError:
        pass
    raise RuntimeError(
        "No se encontró herramienta para extraer texto de PDF. "
        "Instale `poppler-utils` (`pdftotext`) o el paquete Python `pypdf` (`pip install pypdf`)."
    )


def calcular_sha256_archivo(path: pathlib.Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as fh:
        for chunk in iter(lambda: fh.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def cargar_unidad_normativa(articulo_ref: str, root: pathlib.Path = ROOT) -> dict:
    check_req(":" in articulo_ref, f"Referencia de artículo inválida (esperado norma:art-id): {articulo_ref}")
    slug, art_id = articulo_ref.split(":", 1)
    for base in (root / "corpus" / "articulos", root / "reglamentos" / "articulos"):
        fp = base / f"{slug}.jsonl"
        if fp.exists():
            for line in fp.read_text(encoding="utf-8").splitlines():
                if not line.strip():
                    continue
                u = json.loads(line)
                if u.get("id") == art_id:
                    return u
            raise RuntimeError(f"Artículo `{art_id}` no encontrado en `{fp}`")
    raise RuntimeError(f"Norma `{slug}` no encontrada ni en corpus/ ni en reglamentos/")


def buscar_pdf_en_cache(cache_dir: pathlib.Path, sha256_esperado: str) -> pathlib.Path | None:
    if not cache_dir.exists():
        return None
    directos = (
        cache_dir / f"{sha256_esperado}.pdf",
        cache_dir / "sha256" / f"{sha256_esperado}.pdf",
    )
    for cand in directos:
        if cand.exists() and calcular_sha256_archivo(cand) == sha256_esperado:
            return cand
    for cand in sorted(cache_dir.rglob("*.pdf")):
        try:
            if calcular_sha256_archivo(cand) == sha256_esperado:
                return cand
        except OSError:
            continue
    return None


def construir_url_mirror(mirror_url: str, sha256_hex: str) -> str:
    return f"{mirror_url.rstrip('/')}/sha256/{sha256_hex}.pdf"


def descargar_pdf(url: str, destino: pathlib.Path, timeout: int = 45) -> pathlib.Path:
    destino.parent.mkdir(parents=True, exist_ok=True)
    req = urllib.request.Request(
        url,
        headers={
            "User-Agent": "intelemi-ecuador-lean-verificador/0.1.0-dev (+https://github.com/intelemi/ecuador-lean)",
            "Accept": "application/pdf,*/*;q=0.8",
        },
    )
    ctx = ssl.create_default_context()
    try:
        with urllib.request.urlopen(req, timeout=timeout, context=ctx) as resp:
            data = resp.read()
    except urllib.error.URLError as exc:
        raise RuntimeError(f"Error descargando {url}: {exc}") from exc
    check_req(len(data) > 0, f"Descarga vacía desde {url}")
    destino.write_bytes(data)
    return destino


def obtener_hallazgo(hallazgo_id: str, root: pathlib.Path = ROOT) -> dict:
    aud = json.loads((root / "lean" / "resultados" / "auditoria-ro-187.json").read_text(encoding="utf-8"))
    for h in aud["hallazgos"]:
        if h["id"] == hallazgo_id:
            return h
    raise RuntimeError(f"Hallazgo `{hallazgo_id}` no existe en auditoria-ro-187.json")


def verificar_pdf_contra_hallazgo_local(
    pdf_path: pathlib.Path,
    hallazgo_id: str,
    umbral: float = DEFAULT_UMBRAL,
    root: pathlib.Path = ROOT,
) -> dict:
    h = obtener_hallazgo(hallazgo_id, root)
    pat_com = cargar_patron_comercial(root)
    sha_pdf = calcular_sha256_archivo(pdf_path)
    texto_pdf = extraer_texto_pdf(pdf_path)
    tiene_texto = len(normalizar_tokens(texto_pdf)) >= 10
    m_com = pat_com.search(texto_pdf)
    sin_marca_comercial = m_com is None

    resultados_art = []
    for art_ref in h["articulos"]:
        u = cargar_unidad_normativa(art_ref, root)
        score = calcular_score_verbatim(u["texto"], texto_pdf) if tiene_texto else 0.0
        resultados_art.append(
            {
                "articulo": art_ref,
                "estado_en_corpus": u.get("estado", "vigente"),
                "score_shingles": score,
                "cumple_umbral": (score >= umbral) and sin_marca_comercial,
            }
        )

    aprobado = sin_marca_comercial and tiene_texto and all(r["cumple_umbral"] for r in resultados_art)
    return {
        "modo": "pdf_local",
        "hallazgo": hallazgo_id,
        "categoria_actual": h["categoria_contraste"],
        "pdf_local": str(pdf_path),
        "sha256": sha_pdf,
        "capa_texto_detectada": tiene_texto,
        "sin_marca_comercial": sin_marca_comercial,
        "umbral_shingles": umbral,
        "articulos": resultados_art,
        "verificado_ok": aprobado,
    }


def verificar_hallazgo_desde_fuente(
    hallazgo_id: str,
    fuente: str = "mirror",
    mirror_url: str = "",
    cache_dir: pathlib.Path | None = None,
    umbral: float = DEFAULT_UMBRAL,
    root: pathlib.Path = ROOT,
) -> dict:
    h = obtener_hallazgo(hallazgo_id, root)
    pat_com = cargar_patron_comercial(root)
    effective_mirror = mirror_url if mirror_url else (DEFAULT_MIRROR_URL if fuente == "mirror" else "")
    resultados_art = []
    errores: list[str] = []

    for f in h["fuentes_oficiales"]:
        art_ref = f["articulo"]
        if not f.get("verificado") or not f.get("sha256_fuente_oficial"):
            resultados_art.append(
                {
                    "articulo": art_ref,
                    "estado": "pendiente_cotejo_primario",
                    "cita_ro_norma": f.get("cita_ro_norma", ""),
                    "verificado_ok": False,
                }
            )
            continue

        sha_esp = f["sha256_fuente_oficial"]
        url_oficial = f["url_oficial"]
        modo_contraste = f.get("modo_contraste", "verbatim")
        pdf_local: pathlib.Path | None = None
        origen_usado = ""

        if cache_dir is not None:
            pdf_local = buscar_pdf_en_cache(cache_dir, sha_esp)
            if pdf_local is not None:
                origen_usado = f"cache:{pdf_local.name}"

        if pdf_local is None:
            target_url = construir_url_mirror(effective_mirror, sha_esp) if effective_mirror else url_oficial
            origen_usado = target_url
            dst_dir = cache_dir if cache_dir is not None else (root / "tmp" / "verificador-cache")
            dst_pdf = dst_dir / "sha256" / f"{sha_esp}.pdf"
            try:
                pdf_local = descargar_pdf(target_url, dst_pdf)
            except RuntimeError as exc:
                errores.append(f"{art_ref}: {exc}")
                resultados_art.append(
                    {
                        "articulo": art_ref,
                        "origen": target_url,
                        "sha256_esperado": sha_esp,
                        "error": str(exc),
                        "verificado_ok": False,
                    }
                )
                continue

        sha_real = calcular_sha256_archivo(pdf_local)
        sha_ok = sha_real == sha_esp
        texto_pdf = extraer_texto_pdf(pdf_local)
        sin_marca = pat_com.search(texto_pdf) is None
        u = cargar_unidad_normativa(art_ref, root)

        if modo_contraste == "verbatim":
            score = calcular_score_verbatim(u["texto"], texto_pdf)
            contraste_ok = score >= umbral
        else:
            # estado_derogado_confirmado o sentencia_cce_primaria: valida SHA-256 + 0 marcas + capa textual no vacía
            score = calcular_score_verbatim(u["texto"], texto_pdf)
            contraste_ok = len(normalizar_tokens(texto_pdf)) >= 10

        art_ok = sha_ok and sin_marca and contraste_ok
        if not art_ok:
            errores.append(
                f"{art_ref}: sha_ok={sha_ok}, sin_marca={sin_marca}, modo={modo_contraste}, score={score}"
            )
        resultados_art.append(
            {
                "articulo": art_ref,
                "origen": origen_usado,
                "modo_contraste": modo_contraste,
                "sha256_esperado": sha_esp,
                "sha256_real": sha_real,
                "sha256_ok": sha_ok,
                "sin_marca_comercial": sin_marca,
                "score_shingles": score,
                "umbral_shingles": umbral,
                "verificado_ok": art_ok,
            }
        )

    todos_ok = bool(resultados_art) and all(r.get("verificado_ok", False) for r in resultados_art) and not errores
    return {
        "modo": "mirror" if effective_mirror else fuente,
        "hallazgo": hallazgo_id,
        "categoria_certificada": h["categoria_contraste"],
        "articulos": resultados_art,
        "errores": errores,
        "verificado_ok": todos_ok,
    }


def main() -> int:
    ap = argparse.ArgumentParser(
        description="Verifica fuentes oficiales (SHA-256, 0 marcas comerciales y contraste verbatim >= 70 %)."
    )
    ap.add_argument(
        "--fuente",
        choices=("mirror", "oficial"),
        default="mirror",
        help=(
            "Origen de descarga: espejo público inmutable R2 por SHA-256 "
            f"(por defecto: {DEFAULT_MIRROR_URL}) o URLs directas `.gob.ec` (`--fuente oficial`)."
        ),
    )
    ap.add_argument(
        "--mirror-url",
        default="",
        help=(
            "URL base alternativa de un mirror por SHA-256 (<URL_BASE>/sha256/<sha256>.pdf). "
            f"Si se omite con `--fuente mirror`, usa {DEFAULT_MIRROR_URL}."
        ),
    )
    ap.add_argument(
        "--cache-dir",
        default="",
        help="Directorio local para reutilizar y guardar PDFs oficiales por SHA-256.",
    )
    ap.add_argument(
        "--hallazgo",
        default="",
        help="ID de un hallazgo concreto a verificar (p. ej. R03, CC01, ET04).",
    )
    ap.add_argument(
        "--pdf-local",
        default="",
        help="Ruta a un facsímil PDF local del Registro Oficial para contrastar contra --hallazgo.",
    )
    ap.add_argument(
        "--umbral",
        type=float,
        default=DEFAULT_UMBRAL,
        help="Umbral mínimo de coincidencia verbatim en shingles de 6 palabras (por defecto 0.70).",
    )
    ap.add_argument("--json", action="store_true", help="Emite el resultado en formato JSON.")
    args = ap.parse_args()

    effective_mirror = args.mirror_url if args.mirror_url else (DEFAULT_MIRROR_URL if args.fuente == "mirror" else "")

    if args.pdf_local:
        if not args.hallazgo:
            print("ERROR: --pdf-local requiere especificar --hallazgo <ID>", file=sys.stderr)
            return 2
        res = verificar_pdf_contra_hallazgo_local(
            pathlib.Path(args.pdf_local),
            args.hallazgo,
            umbral=args.umbral,
            root=ROOT,
        )
        if args.json:
            print(json.dumps(res, ensure_ascii=False, indent=2))
        else:
            estado = "OK" if res["verificado_ok"] else "PENDIENTE/FALLO"
            print(f"[{estado}] Hallazgo {res['hallazgo']} | PDF SHA-256={res['sha256']} | sin_marca={res['sin_marca_comercial']}")
            for a in res["articulos"]:
                print(
                    f"  - {a['articulo']} ({a['estado_en_corpus']}): score={a['score_shingles']:.3f} "
                    f"(umbral {args.umbral:.2f}) -> {'OK' if a['cumple_umbral'] else 'NO'}"
                )
        return 0 if res["verificado_ok"] else 1

    cache_path = pathlib.Path(args.cache_dir) if args.cache_dir else None

    if args.hallazgo:
        hallazgos_ids = [args.hallazgo]
    else:
        aud = json.loads(AUDITORIA_RO_PATH.read_text(encoding="utf-8"))
        hallazgos_ids = [
            h["id"]
            for h in aud["hallazgos"]
            if h["categoria_contraste"] in ("verificado_primario_ro", "verificado_estatal")
        ]

    resultados = []
    fallos = 0
    for hid in hallazgos_ids:
        r = verificar_hallazgo_desde_fuente(
            hid,
            fuente=args.fuente,
            mirror_url=effective_mirror,
            cache_dir=cache_path,
            umbral=args.umbral,
            root=ROOT,
        )
        resultados.append(r)
        if not r["verificado_ok"]:
            fallos += 1

    if args.json:
        print(
            json.dumps(
                {
                    "total_evaluados": len(resultados),
                    "verificados_ok": len(resultados) - fallos,
                    "fallos": fallos,
                    "resultados": resultados,
                },
                ensure_ascii=False,
                indent=2,
            )
        )
    else:
        for r in resultados:
            tag = "OK" if r["verificado_ok"] else "FALLO"
            print(f"[{tag}] {r['hallazgo']} ({r['categoria_certificada']}, modo={r['modo']})")
            for a in r["articulos"]:
                if "score_shingles" in a:
                    print(
                        f"  - {a['articulo']}: sha256_ok={a['sha256_ok']} sin_marca={a['sin_marca_comercial']} "
                        f"score={a['score_shingles']:.3f} ({a['modo_contraste']}) [{a['origen']}]"
                    )
                else:
                    print(f"  - {a['articulo']}: {a.get('error') or a.get('estado')}")
        print(f"Resumen: {len(resultados) - fallos}/{len(resultados)} hallazgos verificados OK")

    return 0 if fallos == 0 else 1


if __name__ == "__main__":
    raise SystemExit(main())
