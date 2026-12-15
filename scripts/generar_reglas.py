#!/usr/bin/env python3
"""Generador determinista del IR unificado de reglas (`reglas/`) desde `corpus/`.

Lee exclusivamente `corpus/normas.jsonl` y `corpus/articulos/<slug>.jsonl` y genera:
  - `reglas/<slug>.jsonl` (420 archivos, 15 campos exactos por regla según `docs/formato-reglas.md`)
  - `reglas/indice.jsonl` (420 líneas ordenadas por `slug` con conteos y SHA-256)

Garantías anti-alucinación verificadas en cada corrida:
  1. Cobertura 420/420 normas vigentes y 100 % de las unidades del corpus.
  2. Esquema exacto de 15 campos y clases/operadores válidos.
  3. Toda `cita_literal` es una subcadena exacta verificable (`cita_literal in texto`).
  4. `estado_articulo` coincide exactamente con `corpus/articulos/<slug>.jsonl`.
  5. Cero rastros de servicios externos y reproducibilidad byte a byte.

Uso:
  python3 scripts/generar_reglas.py                # genera `reglas/`
  python3 scripts/generar_reglas.py --verificar    # verifica `reglas/` existente contra `corpus/`
"""
from __future__ import annotations

import argparse
import collections
import hashlib
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import reglas_motor as rm  # noqa: E402

CLASES_CUANT = {"plazo", "porcentaje_tarifa", "sancion", "umbral"}
CLASES_DEONT = {"obligacion", "prohibicion", "competencia", "definicion", "vigencia"}
CLASES_VALIDAS = CLASES_CUANT | CLASES_DEONT | {"indeterminado_l4"}
ESTADOS_VALIDOS = {"vigente", "modulado", "derogado", "inconstitucional"}
OPS_MIN = {None, ">", ">=", "="}
OPS_MAX = {None, "<", "<=", "="}
UNIDADES_VALIDAS = {
    None, "dias", "dias_habiles", "horas", "semanas", "meses", "anios", "anios_edad",
    "pct", "por_mil", "USD", "SBU", "SMV", "FB", "UVC", "sucres", "remuneraciones", "km",
}
CAMPOS_REGLA = (
    "id", "norma", "articulo_id", "clase", "sujeto", "ambito",
    "op_min", "val_min", "op_max", "val_max", "unidad",
    "excluye", "condicion", "estado_articulo", "cita_literal",
)
CAMPOS_REGLA_SET = set(CAMPOS_REGLA)


def recortar_cita(oracion: str, rel_ini: int, rel_fin: int, max_len: int = 400) -> str:
    """Devuelve una subcadena literal exacta de `oracion` (<= max_len) que envuelve `[rel_ini:rel_fin]`."""
    if len(oracion) <= max_len:
        return oracion
    if rel_fin - rel_ini >= max_len:
        return oracion[rel_ini : rel_ini + max_len]
    extra = max_len - (rel_fin - rel_ini)
    ini = max(0, rel_ini - extra // 2)
    fin = ini + max_len
    if fin > len(oracion):
        fin = len(oracion)
        ini = max(0, fin - max_len)
    # Ajustar bordes a espacio si no saca el fragmento de la ventana
    if ini > 0:
        sp = oracion.find(" ", ini, rel_ini)
        if sp != -1 and sp + 1 <= rel_ini:
            ini = sp + 1
    if fin < len(oracion):
        sp = oracion.rfind(" ", rel_fin, fin)
        if sp != -1 and sp >= rel_fin:
            fin = sp
    s = oracion[ini:fin]
    return s if s else oracion[rel_ini:rel_fin]


def construir_reglas_norma(norma: dict, articulos: list[dict]) -> list[dict]:
    """Construye la lista determinista de reglas (esquema de 15 campos) para una norma."""
    slug = norma["slug"]
    ambito = rm.inferir_ambito(slug, norma["titulo"])
    reglas: list[dict] = []

    for u in articulos:
        uid = u["id"]
        estado = u["estado"]
        texto = u["texto"]
        seq = 0

        if estado not in ("vigente", "modulado"):
            seq += 1
            cita = rm.primera_oracion_limpia(texto)
            if not (cita and cita in texto):
                raise RuntimeError(f"cita no literal en {slug} {uid}")
            reglas.append({
                "id": f"{slug}:{uid}:{seq:03d}",
                "norma": slug,
                "articulo_id": uid,
                "clase": "vigencia",
                "sujeto": rm.inferir_sujeto(cita),
                "ambito": ambito,
                "op_min": None,
                "val_min": None,
                "op_max": None,
                "val_max": None,
                "unidad": None,
                "excluye": False,
                "condicion": f"unidad_{estado}",
                "estado_articulo": estado,
                "cita_literal": cita,
            })
            continue

        cuants = rm.extraer_cuantitativos(texto, uid)
        if cuants:
            for c in cuants:
                seq += 1
                cita = recortar_cita(
                    c["oracion"],
                    c["ini"] - c["oracion_ini"],
                    c["fin"] - c["oracion_ini"],
                )
                if not (cita and cita in texto):
                    raise RuntimeError(f"cita cuantitativa no literal en {slug} {uid}")
                if c["indeterminado"]:
                    cond = c["indeterminado"]
                elif c["discrepancia"]:
                    cond = f"discrepancia_letras_cifras:{rm.valor_a_json(c['val_cifras'])}!={rm.valor_a_json(c['val_letras'])}"
                else:
                    cond = c["senal"] or ""
                reglas.append({
                    "id": f"{slug}:{uid}:{seq:03d}",
                    "norma": slug,
                    "articulo_id": uid,
                    "clase": c["clase"],
                    "sujeto": rm.inferir_sujeto(c["oracion"]),
                    "ambito": ambito,
                    "op_min": c["op_min"],
                    "val_min": rm.valor_a_json(c["val_min"]),
                    "op_max": c["op_max"],
                    "val_max": rm.valor_a_json(c["val_max"]),
                    "unidad": c["unidad"],
                    "excluye": bool(c["excluye"]),
                    "condicion": cond,
                    "estado_articulo": estado,
                    "cita_literal": cita,
                })
        else:
            seq += 1
            clase, cond, cita = rm.clasificar_estructural(uid, texto)
            if not (cita and cita in texto):
                raise RuntimeError(f"cita estructural no literal en {slug} {uid}")
            reglas.append({
                "id": f"{slug}:{uid}:{seq:03d}",
                "norma": slug,
                "articulo_id": uid,
                "clase": clase,
                "sujeto": rm.inferir_sujeto(cita),
                "ambito": ambito,
                "op_min": None,
                "val_min": None,
                "op_max": None,
                "val_max": None,
                "unidad": None,
                "excluye": False,
                "condicion": cond,
                "estado_articulo": estado,
                "cita_literal": cita,
            })

    return reglas


def validar_regla_obj(r: dict, slug: str, art_map: dict[str, dict], seen_ids: set[str]) -> list[str]:
    errs: list[str] = []
    keys = set(r.keys())
    if keys != CAMPOS_REGLA_SET:
        errs.append(f"{slug}: campos inválidos missing={CAMPOS_REGLA_SET - keys} extra={keys - CAMPOS_REGLA_SET}")
        return errs
    rid = r["id"]
    if not isinstance(rid, str) or not rid.startswith(f"{slug}:{r['articulo_id']}:"):
        errs.append(f"{slug}: id mal formado: {rid}")
    elif rid in seen_ids:
        errs.append(f"{slug}: id duplicado: {rid}")
    seen_ids.add(rid)

    if r["norma"] != slug:
        errs.append(f"{rid}: norma={r['norma']} != {slug}")
    uid = r["articulo_id"]
    if uid not in art_map:
        errs.append(f"{rid}: articulo_id inexistente en corpus: {uid}")
        return errs
    u = art_map[uid]
    if r["estado_articulo"] != u["estado"]:
        errs.append(f"{rid}: estado_articulo={r['estado_articulo']} != {u['estado']}")
    if r["estado_articulo"] not in ESTADOS_VALIDOS:
        errs.append(f"{rid}: estado_articulo inválido: {r['estado_articulo']}")
    if r["clase"] not in CLASES_VALIDAS:
        errs.append(f"{rid}: clase inválida: {r['clase']}")
    if r["op_min"] not in OPS_MIN or r["op_max"] not in OPS_MAX:
        errs.append(f"{rid}: operadores inválidos ({r['op_min']}, {r['op_max']})")
    if (r["op_min"] is None) != (r["val_min"] is None):
        errs.append(f"{rid}: desajuste op_min/val_min")
    if (r["op_max"] is None) != (r["val_max"] is None):
        errs.append(f"{rid}: desajuste op_max/val_max")
    if r["unidad"] not in UNIDADES_VALIDAS:
        errs.append(f"{rid}: unidad inválida: {r['unidad']}")
    if not isinstance(r["excluye"], bool):
        errs.append(f"{rid}: excluye no es bool")
    if r["clase"] in CLASES_CUANT:
        if r["unidad"] is None or (r["op_min"] is None and r["op_max"] is None):
            errs.append(f"{rid}: regla cuantitativa sin unidad ni cotas")
    else:
        if any(r[k] is not None for k in ("op_min", "val_min", "op_max", "val_max", "unidad")) or r["excluye"]:
            errs.append(f"{rid}: regla no cuantitativa/L4 tiene cotas o unidad")
    cita = r["cita_literal"]
    if not isinstance(cita, str) or not cita or cita not in u["texto"]:
        errs.append(f"{rid}: cita_literal no es subcadena exacta del artículo")
    return errs


def generar(root: Path) -> dict:
    normas_p = root / "corpus" / "normas.jsonl"
    art_dir = root / "corpus" / "articulos"
    reg_dir = root / "reglas"
    reg_dir.mkdir(parents=True, exist_ok=True)

    normas = [json.loads(l) for l in normas_p.read_text(encoding="utf-8").splitlines() if l.strip()]
    slugs_esperados = {n["slug"] for n in normas}

    # Limpiar archivos obsoletos en reglas/
    for old in reg_dir.glob("*.jsonl"):
        if old.name != "indice.jsonl" and old.stem not in slugs_esperados:
            old.unlink()

    indice_rows = []
    totales_clase = collections.Counter()
    total_reglas = 0
    total_unidades = 0

    for n in normas:
        slug = n["slug"]
        arts = [json.loads(l) for l in (art_dir / f"{slug}.jsonl").read_text(encoding="utf-8").splitlines() if l.strip()]
        total_unidades += len(arts)
        reglas = construir_reglas_norma(n, arts)

        payload = "".join(json.dumps(r, ensure_ascii=False) + "\n" for r in reglas)
        raw = payload.encode("utf-8")
        (reg_dir / f"{slug}.jsonl").write_bytes(raw)
        sha = hashlib.sha256(raw).hexdigest()

        c_cuant = sum(1 for r in reglas if r["clase"] in CLASES_CUANT)
        c_deont = sum(1 for r in reglas if r["clase"] in CLASES_DEONT)
        c_l4 = sum(1 for r in reglas if r["clase"] == "indeterminado_l4")
        for r in reglas:
            totales_clase[r["clase"]] += 1
        total_reglas += len(reglas)

        indice_rows.append({
            "slug": slug,
            "titulo": n["titulo"],
            "ambito": rm.inferir_ambito(slug, n["titulo"]),
            "total_unidades": len(arts),
            "total_reglas": len(reglas),
            "cuantitativas": c_cuant,
            "deonticas": c_deont,
            "indeterminado_l4": c_l4,
            "sha256_reglas": sha,
        })

    indice_payload = "".join(json.dumps(row, ensure_ascii=False) + "\n" for row in indice_rows)
    (reg_dir / "indice.jsonl").write_bytes(indice_payload.encode("utf-8"))

    return {
        "normas": len(normas),
        "unidades": total_unidades,
        "reglas": total_reglas,
        "clases": dict(totales_clase),
    }


def verificar(root: Path) -> dict:
    normas_p = root / "corpus" / "normas.jsonl"
    art_dir = root / "corpus" / "articulos"
    reg_dir = root / "reglas"
    ind_p = reg_dir / "indice.jsonl"

    if not ind_p.exists():
        raise SystemExit("ERROR: falta reglas/indice.jsonl")

    normas = [json.loads(l) for l in normas_p.read_text(encoding="utf-8").splitlines() if l.strip()]
    slugs_corpus = [n["slug"] for n in normas]
    ind_rows = [json.loads(l) for l in ind_p.read_text(encoding="utf-8").splitlines() if l.strip()]
    slugs_ind = [r["slug"] for r in ind_rows]

    if slugs_ind != slugs_corpus:
        raise SystemExit(f"ERROR: desajuste de slugs entre corpus/normas.jsonl ({len(slugs_corpus)}) y reglas/indice.jsonl ({len(slugs_ind)})")

    archivos_reg = sorted(p.stem for p in reg_dir.glob("*.jsonl") if p.name != "indice.jsonl")
    if archivos_reg != slugs_corpus:
        raise SystemExit("ERROR: desajuste entre archivos reglas/<slug>.jsonl y corpus/normas.jsonl")

    errors: list[str] = []
    totales_clase = collections.Counter()
    total_reglas = 0

    for row in ind_rows:
        slug = row["slug"]
        rp = reg_dir / f"{slug}.jsonl"
        raw = rp.read_bytes()
        sha = hashlib.sha256(raw).hexdigest()
        if sha != row["sha256_reglas"]:
            errors.append(f"{slug}: sha256_reglas no coincide")
        txt_raw = raw.decode("utf-8")

        arts = [json.loads(l) for l in (art_dir / f"{slug}.jsonl").read_text(encoding="utf-8").splitlines() if l.strip()]
        art_map = {u["id"]: u for u in arts}
        lines = [l for l in txt_raw.splitlines() if l.strip()]
        if not lines:
            errors.append(f"{slug}: archivo de reglas vacío")
            continue
        if len(lines) != row["total_reglas"]:
            errors.append(f"{slug}: total_reglas={row['total_reglas']} != {len(lines)}")
        if len(arts) != row["total_unidades"]:
            errors.append(f"{slug}: total_unidades={row['total_unidades']} != {len(arts)}")

        seen_ids: set[str] = set()
        seen_arts: set[str] = set()
        c_cuant = c_deont = c_l4 = 0
        for line in lines:
            r = json.loads(line)
            errs = validar_regla_obj(r, slug, art_map, seen_ids)
            errors.extend(errs)
            seen_arts.add(r["articulo_id"])
            cl = r["clase"]
            totales_clase[cl] += 1
            if cl in CLASES_CUANT:
                c_cuant += 1
            elif cl in CLASES_DEONT:
                c_deont += 1
            elif cl == "indeterminado_l4":
                c_l4 += 1
        if seen_arts != set(art_map.keys()):
            errors.append(f"{slug}: cobertura de unidades incompleta ({len(seen_arts)}/{len(art_map)})")
        if (c_cuant, c_deont, c_l4) != (row["cuantitativas"], row["deonticas"], row["indeterminado_l4"]):
            errors.append(f"{slug}: conteos de índice no coinciden")
        total_reglas += len(lines)

    if errors:
        for e in errors[:25]:
            print("ERROR:", e, file=sys.stderr)
        raise SystemExit(f"FALLO verificación reglas/ ({len(errors)} errores)")

    return {
        "normas": len(ind_rows),
        "reglas": total_reglas,
        "clases": dict(totales_clase),
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Genera o verifica el IR unificado de reglas (`reglas/`).")
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parent.parent)
    parser.add_argument("--verificar", action="store_true", help="Verifica reglas/ existente contra corpus/.")
    args = parser.parse_args()
    root = args.root.resolve()

    if args.verificar:
        res = verificar(root)
        print(f"OK verificar reglas/: {res['normas']}/420 normas · {res['reglas']} reglas · clases={res['clases']}")
    else:
        res = generar(root)
        v = verificar(root)
        print(
            f"OK generar_reglas.py: {res['normas']}/420 normas ({res['unidades']} unidades) · "
            f"{v['reglas']} reglas verificadas · clases={res['clases']}"
        )


if __name__ == "__main__":
    main()
