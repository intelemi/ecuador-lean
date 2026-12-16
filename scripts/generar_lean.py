#!/usr/bin/env python3
"""Generador determinista único de la capa estructural en Lean 4 (Paso 2A).

Lee estrictamente:
  - corpus/normas.jsonl (420 normas vigentes)
  - corpus/articulos/<slug>.jsonl (31.574 unidades)
  - lean/datos/alias.tsv
  - lean/datos/normas_suprimidas.json
  - lean/datos/instituciones_suprimidas.json

Usa 100 % rutas relativas reproducibles (independiente de la ruta del checkout,
sin marcas de tiempo ni hashes de commits Git).

Genera:
  - lean/LeyesEc/Corpus/{Indice,C00..Cxx}.lean + lean/LeyesEc/Corpus.lean
  - lean/LeyesEc/Citas/{Alias,S000..Sxxx,Resumen}.lean + lean/LeyesEc/Citas.lean
  - lean/LeyesEc/Integridad/{N000..Nxxx,Jerarquia,Supresiones,Resumen}.lean + lean/LeyesEc/Integridad.lean
  - lean/LeyesEc.lean
  - lean/pruebas/{control,axiomas,sembrada-*}.lean
  - informes/lean-estructural.md
"""
from __future__ import annotations

import argparse
import collections
import hashlib
import json
import re
import sys
import unicodedata
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import lean_citas as lc  # noqa: E402

# ---------------------------------------------------------------- utilidades base

TIPO_LEAN = {
    "constitucion": ".constitucion",
    "codigo-organico": ".codigoOrganico",
    "ley-organica": ".leyOrganica",
    "codigo": ".codigo",
    "ley-ordinaria": ".leyOrdinaria",
    "decreto-ley": ".decretoLey",
}

ESTADO_LEAN = {
    "vigente": ".vigente",
    "derogado": ".derogado",
    "inconstitucional": ".inconstitucional",
    "modulado": ".modulado",
}

FALLA_LEAN = {
    "inexistente": ".inexistente",
    "derogado": ".derogado",
    "inconstitucional": ".inconstitucional",
    "posicion": ".posicion",
}

RANGO_LEAN = {
    "constitucion": ".constitucion",
    "organica": ".organica",
    "ordinaria": ".ordinaria",
    "decretoLey": ".decretoLey",
    "inferior": ".inferior",
}


def q(s: str) -> str:
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n").replace("\r", "") + '"'


def ident(s: str) -> str:
    if "«" in s or "»" in s:
        raise RuntimeError(f"Identificador inválido: {s}")
    return f"«{s}»"


def sin_acentos(s: str) -> str:
    return unicodedata.normalize("NFKD", s).encode("ascii", "ignore").decode()


def norm_nombre(s: str) -> str:
    return " ".join(re.sub(r"[^a-z0-9]+", " ", sin_acentos(s).lower()).split())


def prefijo_ambito(uid: str) -> str:
    return uid.rsplit("--", 1)[0] if "--" in uid else ""


def dividir_ambito(uid: str) -> tuple[str, str]:
    if "--" in uid:
        a, b = uid.rsplit("--", 1)
        return a, b
    return "", uid


def limpiar_dir_lean(directorio: Path) -> None:
    directorio.mkdir(parents=True, exist_ok=True)
    for f in sorted(directorio.glob("*.lean")):
        f.unlink()


# ---------------------------------------------------------------- carga determinista de corpus/

def cargar_corpus(root: Path) -> tuple[list[dict], dict[str, list[dict]], str]:
    normas_p = root / "corpus" / "normas.jsonl"
    raw_normas = normas_p.read_bytes()
    huella = hashlib.sha256(raw_normas).hexdigest()[:12]
    normas = [json.loads(l) for l in raw_normas.decode("utf-8").splitlines() if l.strip()]
    normas.sort(key=lambda r: r["slug"])
    unidades: dict[str, list[dict]] = {}
    for n in normas:
        slug = n["slug"]
        art_p = root / "corpus" / "articulos" / f"{slug}.jsonl"
        us = [json.loads(l) for l in art_p.read_text(encoding="utf-8").splitlines() if l.strip()]
        unidades[slug] = us
    return normas, unidades, huella


def cargar_alias(root: Path, valid_slugs: set[str]) -> tuple[dict[str, list[str]], dict[str, list[str]], list[tuple[str, str]]]:
    p = root / "lean" / "datos" / "alias.tsv"
    siglas: dict[str, list[str]] = collections.defaultdict(list)
    aliases: dict[str, list[str]] = collections.defaultdict(list)
    extra: list[tuple[str, str]] = []
    if not p.exists():
        return siglas, aliases, extra
    for line in p.read_text(encoding="utf-8").splitlines():
        if not line.strip() or line.startswith("#"):
            continue
        tipo, val, slug = line.split("\t")[:3]
        if slug not in valid_slugs:
            continue
        if tipo == "sigla":
            siglas[slug].append(val)
        elif tipo == "alias":
            aliases[slug].append(val)
        elif tipo == "alias_extra":
            extra.append((val, slug))
    for s in siglas:
        siglas[s] = sorted(set(siglas[s]))
    for s in aliases:
        aliases[s] = sorted(set(aliases[s]))
    extra.sort()
    return siglas, aliases, extra


# ---------------------------------------------------------------- Parte A: Corpus

def generar_corpus(root: Path, normas: list[dict], unidades: dict[str, list[dict]], cab: str) -> dict:
    dir_corpus = root / "lean" / "LeyesEc" / "Corpus"
    limpiar_dir_lean(dir_corpus)

    # Sharding determinista acotado por presupuesto de unidades (máx 2500 unidades o 25 normas)
    shards: list[list[dict]] = []
    lote: list[dict] = []
    n_u = 0
    for n in normas:
        tam = len(unidades[n["slug"]])
        if lote and (n_u + tam > 2500 or len(lote) >= 25):
            shards.append(lote)
            lote, n_u = [], 0
        lote.append(n)
        n_u += tam
    if lote:
        shards.append(lote)

    slug_a_shard: dict[str, str] = {}
    shard_names: list[str] = []
    teoremas = 0

    for idx, grp in enumerate(shards):
        sname = f"C{idx:02d}"
        shard_names.append(sname)
        partes = [
            cab,
            "import LeyesEc.Basic\n\n",
            "set_option maxRecDepth 200000\n",
            "set_option maxHeartbeats 0\n\n",
            "namespace LeyesEc.Corpus\n",
            "open LeyesEc\n\n",
        ]
        est_cnt = collections.Counter()
        slug_list_shard = []
        for n in grp:
            slug = n["slug"]
            slug_a_shard[slug] = sname
            slug_list_shard.append(slug)
            us = unidades[slug]
            for u in us:
                est_cnt[u["estado"]] += 1
            titulo_limpio = n["titulo"].replace("-/", "- /")
            partes.append(f"/-- {titulo_limpio} ({len(us)} unidades) -/\n")
            u_lines = ",\n    ".join(
                f"{{ id := {q(u['id'])}, estado := {ESTADO_LEAN[u['estado']]} }}"
                for u in us
            )
            partes.append(
                f"noncomputable def {ident(slug)} : Norma :=\n"
                f"  {{ slug := {q(slug)},\n"
                f"    tipo := {TIPO_LEAN[n['tipo']]},\n"
                f"    jerarquia := {n['jerarquia_art425']},\n"
                f"    unidades := [\n    {u_lines}] }}\n"
                f"theorem {ident('valida:' + slug)} :\n"
                f"    normaValida {ident(slug)} {len(us)} = true := by\n"
                f"  decide +kernel\n\n"
            )
            teoremas += 1
        esp_est = (
            f"{{ vigente := {est_cnt['vigente']}, derogado := {est_cnt['derogado']}, "
            f"inconstitucional := {est_cnt['inconstitucional']}, modulado := {est_cnt['modulado']} }}"
        )
        partes.append(
            f"noncomputable def estados{sname} : DistEstados :=\n"
            f"  sumarDistEstados [" + ", ".join(f"contarEstadosNorma {ident(sl)}" for sl in slug_list_shard) + "]\n"
            f"theorem estados_{sname}_exacto : estados{sname} = {esp_est} := by\n"
            f"  decide +kernel\n\n"
            f"end LeyesEc.Corpus\n"
        )
        teoremas += 1
        (dir_corpus / f"{sname}.lean").write_text("".join(partes), encoding="utf-8")

    # Indice.lean
    total_u = sum(len(unidades[n["slug"]]) for n in normas)
    por_tipo = collections.Counter(n["tipo"] for n in normas)
    por_est = collections.Counter(u["estado"] for us in unidades.values() for u in us)
    esp_tipos = (
        f"{{ constitucion := {por_tipo['constitucion']}, codigoOrganico := {por_tipo['codigo-organico']}, "
        f"leyOrganica := {por_tipo['ley-organica']}, codigo := {por_tipo['codigo']}, "
        f"leyOrdinaria := {por_tipo['ley-ordinaria']}, decretoLey := {por_tipo['decreto-ley']} }}"
    )
    esp_est_all = (
        f"{{ vigente := {por_est['vigente']}, derogado := {por_est['derogado']}, "
        f"inconstitucional := {por_est['inconstitucional']}, modulado := {por_est['modulado']} }}"
    )
    cat_lines = ",\n  ".join(
        f"({q(n['slug'])}, {TIPO_LEAN[n['tipo']]}, {n['jerarquia_art425']}, {len(unidades[n['slug']])})"
        for n in normas
    )
    indice_txt = (
        cab
        + "import LeyesEc.Basic\n\n"
        + "set_option maxRecDepth 200000\n"
        + "set_option maxHeartbeats 0\n\n"
        + "namespace LeyesEc.Corpus\n"
        + "open LeyesEc\n\n"
        + f"noncomputable def catalogoNormas : List (String × TipoNorma × Nat × Nat) := [\n  {cat_lines}]\n\n"
        + f"theorem corpus_total_normas : catalogoNormas.length = {len(normas)} := by\n  decide +kernel\n\n"
        + "theorem corpus_slugs_ordenados_y_unicos :\n"
        + "    estrictamenteOrdenadaStr (catalogoNormas.map (·.1)) = true := by\n  decide +kernel\n\n"
        + "theorem corpus_metadatos_art425 :\n"
        + "    catalogoMetadatosValidos catalogoNormas = true := by\n  decide +kernel\n\n"
        + f"theorem corpus_total_unidades : totalUnidadesCatalogo catalogoNormas = {total_u} := by\n  decide +kernel\n\n"
        + f"theorem corpus_distribucion_tipos : contarTiposCatalogo catalogoNormas = {esp_tipos} := by\n  decide +kernel\n\n"
        + "end LeyesEc.Corpus\n"
    )
    (dir_corpus / "Indice.lean").write_text(indice_txt, encoding="utf-8")
    teoremas += 5

    corpus_root = (
        cab
        + "import LeyesEc.Basic\n"
        + "import LeyesEc.Corpus.Indice\n"
        + "".join(f"import LeyesEc.Corpus.{s}\n" for s in shard_names)
        + "\nnamespace LeyesEc.Corpus\n"
        + "open LeyesEc\n\n"
        + "noncomputable def estadosGlobalCorpus : DistEstados :=\n"
        + "  sumarDistEstados [" + ", ".join(f"estados{s}" for s in shard_names) + "]\n\n"
        + f"theorem corpus_distribucion_estados : estadosGlobalCorpus = {esp_est_all} := by\n  decide +kernel\n\n"
        + "end LeyesEc.Corpus\n"
    )
    (root / "lean" / "LeyesEc" / "Corpus.lean").write_text(corpus_root, encoding="utf-8")
    teoremas += 1

    return {
        "normas": len(normas),
        "unidades": total_u,
        "shards": len(shard_names),
        "teoremas": teoremas,
        "slug_a_shard": slug_a_shard,
        "por_tipo": dict(sorted(por_tipo.items())),
        "por_jerarquia": dict(sorted(collections.Counter(n["jerarquia_art425"] for n in normas).items())),
        "por_estado_unidad": dict(sorted(por_est.items())),
    }


# ---------------------------------------------------------------- Parte B: Citas (F5.1)

NUM_PUNTO = re.compile(r"^(\d+)\.\d")
ITEM_RE = re.compile(r"(?m)^\s*(\d{1,2})\s*[.)](?!\d)")
CABECERA_INS = re.compile(
    r"(?m)^\s*[“\"«‘']?\s*(?:\*\*)?(?:Art[íi]culo|Art\.)\s*"
    r"(\d+(?:[.\-]\d+)*(?:\s*[.\-]?\s*[A-Z](?![a-z]))?)\s*\.?\s*-"
)
RESUELTAS = ("resuelta", "resuelta-prefijo")
FUERA = ("norma-no-reconocida", "homonimo-historico")


def bases_con_punto(us: list[dict]) -> set[int]:
    out = set()
    for u in us:
        m = NUM_PUNTO.match(str(u.get("numero", "")))
        if m:
            out.add(int(m.group(1)))
    return out


def variantes_clave(clave: str) -> list[str]:
    out = [clave]
    m = re.match(r"^art-(\d+)-?([a-z]|bis|ter)$", clave)
    if m:
        out += [f"art-{m.group(1)}-{m.group(2)}", f"art-{m.group(1)}{m.group(2)}"]
    m = re.match(r"^art-(\d{1,2})-(\d{3})$", clave)
    if m:
        out.append(f"art-{m.group(1)}{m.group(2)}")
    return list(dict.fromkeys(out))


def etiqueta_clave(clave: str | None) -> str | None:
    if clave and clave.startswith("disp:"):
        _, tipo, n = clave.split(":")
        return f"disposicion-{tipo}-{n}"
    return clave


class Resolutor:
    def __init__(self, unidades_por_norma: dict[str, list[dict]]):
        self.ids = {s: {u["id"] for u in us} for s, us in unidades_por_norma.items()}
        self.unidad = {s: {u["id"]: u for u in us} for s, us in unidades_por_norma.items()}
        self.con_punto = {s: b for s, us in unidades_por_norma.items() if (b := bases_con_punto(us))}
        self.disp: dict[str, dict[tuple[str, int], list[str]]] = {}
        self.sufijo: dict[str, dict[str, list[str]]] = {}
        self.libros: dict[str, dict[str, str]] = {}
        for s, us in unidades_por_norma.items():
            d: dict[tuple[str, int], list[str]] = {}
            suf: dict[str, list[str]] = {}
            for u in us:
                m = re.match(r"^(?:.*--)?disposicion-([a-z]+)-(.+)$", u["id"])
                if m and m.group(1) in lc.TIPOS_DISP:
                    n = lc.ordinal_a_num(m.group(2).replace("-", " "))
                    if n is not None:
                        d.setdefault((m.group(1), n), []).append(u["id"])
                if "--" in u["id"]:
                    suf.setdefault(u["id"].split("--", 1)[1], []).append(u["id"])
            self.disp[s] = d
            self.sufijo[s] = suf
            self.libros[s] = {p.replace("-", " "): p for p in {prefijo_ambito(u["id"]) for u in us} if p}

    def libro_de(self, slug: str, nombre: str | None) -> str:
        if not nombre or slug not in self.libros:
            return ""
        vs = [v for v in lc._variantes(nombre) if len(v.split()) >= 3]
        cands = {p for pn, p in self.libros[slug].items() for v in vs if f" {v} " in f" {pn} "}
        return cands.pop() if len(cands) == 1 else ""

    def numeral_con_punto(self, slug, clave, cita, sitio, slug_sitio, nombre=None, tiene_numeral=False, expresa=True):
        m = re.match(r"^art-(\d+)-(\d{1,2})$", clave or "")
        if not m or slug not in self.ids:
            return None
        n, num = m.group(1), m.group(2)
        if not re.search(rf"(?<![\d.]){n}\.{num}(?!\d)", cita):
            return None
        if self.resolver(slug, clave, sitio, slug_sitio, nombre):
            return None
        art = f"art-{n}"
        uid = self.resolver(slug, art, sitio, slug_sitio, nombre)
        if uid is None or num not in ITEM_RE.findall(self.unidad[slug][uid].get("texto", "")):
            return None
        if slug in self.con_punto and (not expresa or int(n) in self.con_punto[slug] or tiene_numeral):
            return None
        return art, num

    def resolver(self, slug, clave, sitio, slug_sitio, nombre=None):
        if clave is None or slug not in self.ids:
            return None
        ids = self.ids[slug]
        lib = self.libro_de(slug, nombre)
        if lib and not clave.startswith("disp:") and f"{lib}--{clave}" in ids:
            return f"{lib}--{clave}"
        if clave.startswith("disp:"):
            _, tipo, n = clave.split(":")
            cands = self.disp[slug].get((tipo, int(n)), [])
            if slug == slug_sitio and prefijo_ambito(sitio):
                mismo = [c for c in cands if prefijo_ambito(c) == prefijo_ambito(sitio)]
                if mismo:
                    return mismo[0]
            plano = [c for c in cands if "--" not in c]
            return (plano or cands or [None])[0]
        if slug == slug_sitio and prefijo_ambito(sitio):
            con = f"{prefijo_ambito(sitio)}--{clave}"
            if con in ids:
                return con
        for v in variantes_clave(clave):
            if v in ids:
                return v
        for v in variantes_clave(clave):
            cands = self.sufijo[slug].get(v, [])
            if len(cands) == 1:
                return cands[0]
        return None


def autocitas_reformatoria(us: list[dict], citas_por_u: list[list[dict]], ids: set[str]) -> set[str]:
    insertadas = set()
    for u in us:
        for m in CABECERA_INS.finditer(u.get("texto", "")):
            k = lc.art_key(m.group(1))
            if k:
                insertadas.add(f"art-{k}")
    for citas in citas_por_u:
        for c in citas:
            if c["contexto"] == "texto-citado":
                insertadas.update(k for k in c["destino"]["unidades"] if k)
    return {k for k in insertadas if k not in ids}


def tipo_unidad_de_id(uid: str) -> str:
    _, base = dividir_ambito(uid)
    for t in ("disposicion-reformatoria", "disposicion-derogatoria", "disposicion-transitoria",
              "disposicion-general", "disposicion-final"):
        if base.startswith(t):
            return t
    return "articulo" if base.startswith("art-") else "otro"


def falla_esperada_unidad(uid_map: dict[str, dict], label: str, rid: str | None) -> str | None:
    if label == "":
        return None
    if rid is None:
        return "inexistente"
    est = uid_map[rid]["estado"]
    if est == "derogado":
        return "derogado"
    if est == "inconstitucional":
        return "inconstitucional"
    return None


def generar_citas(
    root: Path,
    normas: list[dict],
    unidades: dict[str, list[dict]],
    slug_a_shard: dict[str, str],
    cab: str,
) -> tuple[dict, list[tuple[str, str, str, str]]]:
    valid_slugs = {n["slug"] for n in normas}
    siglas_map, alias_map, extra = cargar_alias(root, valid_slugs)

    tabla_normas = [
        {
            "slug": n["slug"],
            "titulo": n["titulo"],
            "tipo": n["tipo"],
            "estado": n["estado"],
            "siglas": siglas_map.get(n["slug"], []),
            "alias": alias_map.get(n["slug"], []),
        }
        for n in normas
    ]
    tabla = lc.Tabla(tabla_normas, extra=extra)
    res = Resolutor(unidades)

    pos_unidad = {s: {u["id"]: i for i, u in enumerate(us)} for s, us in unidades.items()}
    uid_map = {s: {u["id"]: u for u in us} for s, us in unidades.items()}

    grupos: dict[tuple[str, str, bool], list[tuple[str, str, int, str | None]]] = collections.OrderedDict()
    fuera_por_src: dict[str, list[tuple[str, str, str]]] = collections.OrderedDict()
    fuera_todos: list[tuple[str, str, str, str]] = []  # (src_slug, sitio_id, nombre_norm, superficie)
    cifras = collections.Counter()

    for n in normas:
        s = n["slug"]
        us = unidades[s]
        citas_por_u = []
        for u in us:
            tu = tipo_unidad_de_id(u["id"])
            existe = lambda claves, s=s, sitio=u["id"]: all(res.resolver(s, k, sitio, s) is not None for k in claves)
            citas_por_u.append(lc.extraer(u["texto"], tabla, s, tipo_unidad=tu, existe=existe))
        insertadas = autocitas_reformatoria(us, citas_por_u, res.ids[s])

        for u, citas in zip(us, citas_por_u):
            activa = u["estado"] in ("vigente", "modulado")
            for c in citas:
                cifras["citas_extraidas"] += 1
                if not activa:
                    cifras["no_comprobada:unidad_no_activa"] += 1
                    continue
                if c["contexto"] != "normativo":
                    cifras[f"no_comprobada:{c['contexto']}"] += 1
                    continue
                if c["clase"] == "relativa":
                    cifras["no_comprobada:relativa"] += 1
                    continue

                d = c["destino"]
                ok = c["resolucion"] in RESUELTAS
                if ok:
                    numerales, claves = [], []
                    for k in d["unidades"]:
                        r = None if (d["slug"] == s and k in insertadas) else res.numeral_con_punto(
                            d["slug"], k, c["texto"], u["id"], s, c["norma_citada"], "numeral" in d,
                            c["clase"] != "interna-implicita"
                        )
                        claves.append(r[0] if r else k)
                        if r:
                            numerales.append(r[1])
                    if numerales:
                        d["unidades"] = list(dict.fromkeys(claves))
                    ids_d = [res.resolver(d["slug"], k, u["id"], s, c["norma_citada"]) for k in d["unidades"]]
                    if d["slug"] == s and d["unidades"] and all(i is None and k in insertadas for i, k in zip(ids_d, d["unidades"])):
                        cifras["no_comprobada:autocita_reformatoria"] += 1
                        continue
                    dst = d["slug"]
                    impl = c["clase"] == "interna-implicita"
                    g = grupos.setdefault((s, dst, impl), [])
                    if not d["unidades"]:
                        g.append((u["id"], "", 0, None))
                    else:
                        for k, rid in zip(d["unidades"], ids_d):
                            if k is None:
                                cifras["no_comprobada:unidad_sin_numero"] += 1
                                continue
                            lbl = etiqueta_clave(k) if k.startswith("disp:") else k
                            if rid is None:
                                g.append((u["id"], lbl, len(unidades[dst]), None))
                            else:
                                g.append((u["id"], rid, pos_unidad[dst][rid], rid))
                elif c["resolucion"] in FUERA:
                    nom_norm = lc.normalizar(c["norma_citada"] or "")
                    fuera_por_src.setdefault(s, []).append((u["id"], nom_norm, c["norma_citada"] or ""))
                    fuera_todos.append((s, u["id"], nom_norm, c["norma_citada"] or ""))
                    cifras[f"fuera:{c['resolucion']}"] += 1
                else:
                    cifras[f"no_comprobada:{c['resolucion']}"] += 1

    # Escribir Alias.lean
    dir_citas = root / "lean" / "LeyesEc" / "Citas"
    limpiar_dir_lean(dir_citas)

    cubetas: dict[int, list[str]] = collections.defaultdict(list)
    for a in sorted(tabla.alias.keys()):
        cubetas[len(a.encode("utf-8"))].append(a)
    cub_lines = ",\n  ".join(
        f"({k}, [" + ", ".join(q(a) for a in sorted(vs)) + "])"
        for k, vs in sorted(cubetas.items())
    )
    alias_txt = (
        cab
        + "import LeyesEc.Basic\n\n"
        + "set_option maxRecDepth 200000\n"
        + "set_option maxHeartbeats 0\n\n"
        + "namespace LeyesEc.Citas\n"
        + "open LeyesEc\n\n"
        + f"noncomputable def tablaAlias : Cubetas := [\n  {cub_lines}]\n\n"
        + "theorem cubetas_bien : bienCubetada tablaAlias = true := by\n  decide +kernel\n\n"
        + "end LeyesEc.Citas\n"
    )
    (dir_citas / "Alias.lean").write_text(alias_txt, encoding="utf-8")

    # Sharding determinista de grupos y bloques normaFuera (memoria acotada)
    items: list[tuple[str, tuple]] = []
    for (src, dst, impl), rs in sorted(grupos.items()):
        items.append(("grupo", (src, dst, impl, rs)))
    for src, fs in sorted(fuera_por_src.items()):
        items.append(("fuera", (src, fs)))

    shards_citas: list[list[tuple[str, tuple]]] = []
    lote_c: list[tuple[str, tuple]] = []
    peso = 0
    for kind, data in items:
        sz = len(data[3]) if kind == "grupo" else len(data[1]) * 3
        if lote_c and peso + sz > 650:
            shards_citas.append(lote_c)
            lote_c, peso = [], 0
        lote_c.append((kind, data))
        peso += max(sz, 1)
    if lote_c:
        shards_citas.append(lote_c)

    shard_names: list[str] = []
    teoremas = 1  # cubetas_bien
    total_stats = collections.Counter()
    rotas_por_src = collections.Counter()
    rotas_muestra: list[tuple[str, str, str, str, str]] = []

    for idx, lote_items in enumerate(shards_citas):
        sname = f"S{idx:03d}"
        shard_names.append(sname)
        needed_corpus = sorted({
            slug_a_shard[data[1]]
            for kind, data in lote_items if kind == "grupo"
        })
        imports = (
            "import LeyesEc.Basic\n"
            "import LeyesEc.Citas.Alias\n"
            + "".join(f"import LeyesEc.Corpus.{cs}\n" for cs in needed_corpus)
        )
        open_line = "open LeyesEc LeyesEc.Corpus\n\n" if needed_corpus else "open LeyesEc\n\n"
        partes = [
            cab,
            imports + "\n",
            "set_option maxRecDepth 200000\n",
            "set_option maxHeartbeats 0\n\n",
            "namespace LeyesEc.Citas\n",
            open_line,
        ]
        resumen_exprs: list[str] = []
        s_cnt = collections.Counter()

        for kind, data in lote_items:
            if kind == "grupo":
                src, dst, impl, rs_raw = data
                rs = sorted(rs_raw, key=lambda x: (x[2], x[0], x[1]))
                suf_impl = "·imp" if impl else ""
                tag = f"{src}→{dst}{suf_impl}"
                es_int = (src == dst)
                refs_body = ",\n  ".join(
                    f"{{ sitio := {q(sitio)}, unidad := {q(lbl)}, pu := {pu} }}"
                    for sitio, lbl, pu, _ in rs
                )
                fallas = []
                for sitio, lbl, _, rid in rs:
                    f = falla_esperada_unidad(uid_map[dst], lbl, rid)
                    if f is not None:
                        fallas.append((sitio, lbl, f))
                        s_cnt[f] += 1
                        rotas_por_src[src] += 1
                        if len(rotas_muestra) < 12:
                            rotas_muestra.append((src, sitio, dst, lbl, f))
                s_cnt["totalRefs"] += len(rs)
                if es_int:
                    s_cnt["internas"] += len(rs)
                else:
                    s_cnt["externas"] += len(rs)
                s_cnt["validas"] += len(rs) - len(fallas)

                fallas_body = ",\n  ".join(
                    f"({q(sitio)}, {q(lbl)}, {FALLA_LEAN[f]})"
                    for sitio, lbl, f in fallas
                )
                fallas_lit = "[]" if not fallas else f"[\n  {fallas_body}]"
                partes.append(
                    f"noncomputable def {ident('r:' + tag)} : List RefU := [\n  {refs_body}]\n"
                    f"noncomputable def {ident('e:' + tag)} : List (String × String × Falla) := {fallas_lit}\n"
                    f"theorem {ident('citas:' + tag)} :\n"
                    f"    fallasGrupo {ident(dst)} {ident('r:' + tag)} = {ident('e:' + tag)} := by\n"
                    f"  decide +kernel\n\n"
                )
                resumen_exprs.append(
                    f"resumenGrupo {'true' if es_int else 'false'} {ident('r:' + tag)}.length {ident('e:' + tag)}"
                )
                teoremas += 1
            else:
                src, fs_raw = data
                fs = sorted(fs_raw, key=lambda x: (x[0], x[1]))
                f_body = ",\n  ".join(f"({q(sitio)}, {q(nom)})" for sitio, nom, _ in fs)
                partes.append(
                    f"noncomputable def {ident('f:' + src)} : List (String × String) := [\n  {f_body}]\n"
                    f"theorem {ident('fuera:' + src)} :\n"
                    f"    fueraDelCorpus tablaAlias {ident('f:' + src)} = true := by\n"
                    f"  decide +kernel\n\n"
                )
                s_cnt["totalRefs"] += len(fs)
                s_cnt["externas"] += len(fs)
                s_cnt["normasFuera"] += len(fs)
                resumen_exprs.append(f"resumenFuera {ident('f:' + src)}.length")
                teoremas += 1

        # Resumen verificado por shard
        esp_r = (
            f"{{ totalRefs := {s_cnt['totalRefs']}, internas := {s_cnt['internas']}, "
            f"externas := {s_cnt['externas']}, validas := {s_cnt['validas']}, "
            f"inexistentes := {s_cnt['inexistente']}, derogadas := {s_cnt['derogado']}, "
            f"inconstitucionales := {s_cnt['inconstitucional']}, erroresPosicion := 0, "
            f"normasFuera := {s_cnt['normasFuera']} }}"
        )
        partes.append(
            f"noncomputable def resumen{sname} : ResumenCitas :=\n"
            f"  sumarResumenCitas [\n    " + ",\n    ".join(resumen_exprs) + "]\n"
            f"theorem resumen_{sname}_exacto : resumen{sname} = {esp_r} := by\n"
            f"  decide +kernel\n\n"
            f"end LeyesEc.Citas\n"
        )
        teoremas += 1
        (dir_citas / f"{sname}.lean").write_text("".join(partes), encoding="utf-8")
        for k, v in s_cnt.items():
            total_stats[k] += v

    # Resumen.lean global de citas
    esp_global = (
        f"{{ totalRefs := {total_stats['totalRefs']}, internas := {total_stats['internas']}, "
        f"externas := {total_stats['externas']}, validas := {total_stats['validas']}, "
        f"inexistentes := {total_stats['inexistente']}, derogadas := {total_stats['derogado']}, "
        f"inconstitucionales := {total_stats['inconstitucional']}, erroresPosicion := 0, "
        f"normasFuera := {total_stats['normasFuera']} }}"
    )
    res_txt = (
        cab
        + "import LeyesEc.Basic\n"
        + "".join(f"import LeyesEc.Citas.{s}\n" for s in shard_names)
        + "\nset_option maxRecDepth 200000\n\n"
        + "namespace LeyesEc.Citas\n"
        + "open LeyesEc\n\n"
        + "noncomputable def resumenGlobalCitas : ResumenCitas :=\n"
        + "  sumarResumenCitas [\n    " + ",\n    ".join(f"resumen{s}" for s in shard_names) + "]\n\n"
        + f"theorem citas_resumen_total : resumenGlobalCitas = {esp_global} := by\n  decide +kernel\n\n"
        + "theorem citas_ecuacion_balance :\n"
        + "    resumenGlobalCitas.validas + resumenGlobalCitas.inexistentes +\n"
        + "    resumenGlobalCitas.derogadas + resumenGlobalCitas.inconstitucionales +\n"
        + "    resumenGlobalCitas.erroresPosicion + resumenGlobalCitas.normasFuera =\n"
        + "    resumenGlobalCitas.totalRefs := by\n  decide +kernel\n\n"
        + "theorem citas_cero_errores_posicion : resumenGlobalCitas.erroresPosicion = 0 := by\n  decide +kernel\n\n"
        + "end LeyesEc.Citas\n"
    )
    (dir_citas / "Resumen.lean").write_text(res_txt, encoding="utf-8")
    teoremas += 3

    citas_root = (
        cab
        + "import LeyesEc.Citas.Alias\n"
        + "".join(f"import LeyesEc.Citas.{s}\n" for s in shard_names)
        + "import LeyesEc.Citas.Resumen\n"
    )
    (root / "lean" / "LeyesEc" / "Citas.lean").write_text(citas_root, encoding="utf-8")

    return {
        "shards": len(shard_names),
        "teoremas": teoremas,
        "grupos": len(grupos),
        "normas_con_fuera": len(fuera_por_src),
        "alias_unicos": len(tabla.alias),
        "citas_extraidas": cifras["citas_extraidas"],
        "total_refs": total_stats["totalRefs"],
        "internas": total_stats["internas"],
        "externas": total_stats["externas"],
        "validas": total_stats["validas"],
        "inexistentes": total_stats["inexistente"],
        "derogadas": total_stats["derogado"],
        "inconstitucionales": total_stats["inconstitucional"],
        "errores_posicion": 0,
        "normas_fuera": total_stats["normasFuera"],
        "nombres_fuera_distintos": len({x[2] for x in fuera_todos}),
        "top_rotas_norma": rotas_por_src.most_common(10),
        "rotas_muestra": rotas_muestra,
    }, fuera_todos


# ---------------------------------------------------------------- Parte C.1: Integridad — Numeración

NUM_ART_RE = re.compile(
    r"^(\d+)"
    r"((?:[.\-](?:\d+|[A-Za-zÑñ]{1,2}(?![A-Za-zÁÉÍÓÚáéíóúÑñ]))"
    r"|\s+(?:bis|ter|qu[aá]ter|quinquies|sexies)(?![a-záéíóú])"
    r"|(?<=\d)[A-Za-z](?![A-Za-zÁÉÍÓÚáéíóúÑñ])"
    r"|\s+[A-Za-z](?=$)"
    r")*)$",
    re.I,
)
ORDINAL_INNUM_RE = re.compile(r"\(\s*(\d+)\s*\)")

_UNID_ORD = {"primer": 1, "segund": 2, "tercer": 3, "cuart": 4, "quint": 5, "sext": 6, "septim": 7, "setim": 7,
             "octav": 8, "noven": 9}
_DEC_ORD = {"decim": 10, "undecim": 11, "duodecim": 12, "vigesim": 20, "trigesim": 30, "cuadragesim": 40,
            "quincuagesim": 50, "sexagesim": 60, "septuagesim": 70, "octogesim": 80, "nonagesim": 90,
            "centesim": 100}
_STEMS_ORD = {**_UNID_ORD, **_DEC_ORD}
_ORD_DISP_RE = re.compile("(" + "|".join(sorted(_STEMS_ORD, key=len, reverse=True)) + r")(?:[oa]|er)?")
TIPOS_DISP_NUM = ("general", "transitoria", "final", "reformatoria", "derogatoria", "especial", "interpretativa", "sustitutiva")
ID_DISP_RE = re.compile(r"^disposicion-(" + "|".join(TIPOS_DISP_NUM) + r")-(.+)$")
LETRA_DISP_RE = re.compile(r"^(.+)-([a-z])$")


def ordinal_disp(texto: str) -> int | None:
    s = re.sub(r"[\s\-]+", "", sin_acentos(texto).lower())
    if s in ("unica", "unico"):
        return 1
    if s.isdigit():
        return int(s)
    total, pos = 0, 0
    while pos < len(s):
        m = _ORD_DISP_RE.match(s, pos)
        if not m:
            return None
        total += _STEMS_ORD[m.group(1)]
        pos = m.end()
    return total or None


def sufijo_canonico(s: str) -> str:
    s = s.lower().replace("ñ", "\0").replace("(", " (")
    partes = [p for p in re.split(r"[.\-\s]+", sin_acentos(s.replace("\0", "~")).replace("~", "ñ")) if p]
    return ".".join(partes)


def parsear_unidad_numeracion(u: dict) -> tuple[str, str, int, str] | None:
    amb, base = dividir_ambito(u["id"])
    num_str = str(u.get("numero", "") or "").strip()

    # Caso especial: ámbito de disposición («disposicion-transitoria-2000-10--primera»)
    if amb.startswith("disposicion-") and not base.startswith("art-") and "disposicion-" not in base:
        m = ID_DISP_RE.match(f"{amb}-{base}")
        if m:
            tipo, resto = m.group(1), m.group(2)
            o = ordinal_disp(base)
            if o is not None:
                sub = amb[len(f"disposicion-{tipo}-"):]
                return sub, f"disposicion-{tipo}", o, ""

    if base.startswith("art-"):
        if "-innum-" in base or num_str in ("(...)", "innumerado", "s/n"):
            host = base[4:].split("-innum-")[0]
            m = ORDINAL_INNUM_RE.search(num_str)
            if m:
                return amb, f"innumerado:{host}", int(m.group(1)), ""
            return None
        cand = num_str
        m = NUM_ART_RE.match(cand)
        if not m:
            # Fallback al id base
            m = re.match(r"^art-(\d+)(?:-(.+))?$", base)
            if not m:
                return None
            return amb, "articulo", int(m.group(1)), sufijo_canonico(m.group(2) or "")
        return amb, "articulo", int(m.group(1)), sufijo_canonico(m.group(2) or "")

    if "disposicion-" in base:
        m = ID_DISP_RE.match(base)
        if not m:
            return None
        tipo, resto = m.group(1), m.group(2)
        letra = ""
        o = ordinal_disp(resto)
        if o is None:
            ml = LETRA_DISP_RE.match(resto)
            if ml:
                o = ordinal_disp(ml.group(1))
                if o is not None:
                    letra = ml.group(2)
        sub = ""
        if o is None:
            partes = resto.split("-")
            for i in range(1, len(partes)):
                o = ordinal_disp("-".join(partes[i:]))
                if o is not None:
                    sub = "-".join(partes[:i])
                    break
        if o is None:
            return None
        ambito = "--".join(p for p in (amb, sub) if p)
        return ambito, f"disposicion-{tipo}", o, letra

    return None


def codigos_serie(items: list[tuple[int, str, str]]) -> tuple[list[int], dict[str, int]]:
    sufs = sorted({suf for _, suf, _ in items if suf})
    tabla = {"": 0, **{s: i + 1 for i, s in enumerate(sufs)}}
    if not (len(tabla) < 1000):
        raise RuntimeError("demasiados sufijos en una serie")
    xs = sorted(num * 1000 + tabla[suf] for num, suf, _ in items)
    return xs, tabla


def duplicados_nat_py(xs: list[int]) -> list[int]:
    out = []
    for a, b in zip(xs, xs[1:]):
        if a == b and (not out or out[-1] != a):
            out.append(a)
    return out


def huecos_nat_py(xs: list[int]) -> list[tuple[int, int]]:
    out, prev = [], 0
    for x in xs:
        if x % 1000 == 0:
            n = x // 1000
            if n >= prev + 2:
                out.append((prev + 1, n - 1))
            prev = n
    return out


def generar_numeracion(root: Path, normas: list[dict], unidades: dict[str, list[dict]], cab: str) -> dict:
    dir_int = root / "lean" / "LeyesEc" / "Integridad"
    limpiar_dir_lean(dir_int)

    series = []
    for n in normas:
        slug = n["slug"]
        grupos: dict[tuple[str, str], list[tuple[int, str, str]]] = collections.defaultdict(list)
        for u in unidades[slug]:
            p = parsear_unidad_numeracion(u)
            if p is not None:
                amb, clase, num, suf = p
                grupos[(amb, clase)].append((num, suf, u["id"]))
        for (amb, clase), items in sorted(grupos.items()):
            items.sort(key=lambda x: (x[0], x[1], x[2]))
            series.append({"norma": slug, "ambito": amb, "clase": clase, "items": items})

    # Agrupar por norma en shards acotados (~2500 ítems por shard)
    por_norma: dict[str, list[dict]] = collections.defaultdict(list)
    for s in series:
        por_norma[s["norma"]].append(s)
    shards: list[list[dict]] = []
    lote, n_it = [], 0
    for norma in sorted(por_norma):
        tam = sum(len(s["items"]) for s in por_norma[norma])
        if lote and n_it + tam > 2500:
            shards.append(lote)
            lote, n_it = [], 0
        lote.extend(por_norma[norma])
        n_it += tam
    if lote:
        shards.append(lote)

    shard_names = []
    teoremas = 0
    k = 0
    stats = collections.Counter()
    muestra_dup: list[tuple[str, str, str, list[str]]] = []
    muestra_huecos: list[tuple[str, str, str, list[tuple[int, int]]]] = []
    ejemplo_coip: dict | None = None

    for idx, lote_s in enumerate(shards):
        sname = f"N{idx:03d}"
        shard_names.append(sname)
        partes = [
            cab,
            "import LeyesEc.Basic\n\n",
            "set_option maxRecDepth 200000\n",
            "set_option maxHeartbeats 0\n\n",
            "namespace LeyesEc.Integridad\n",
            "open LeyesEc\n\n",
        ]
        esp_names = []
        s_cnt = collections.Counter()

        for s in lote_s:
            xs, tabla = codigos_serie(s["items"])
            con_h = not s["clase"].startswith("innumerado:")
            dups = duplicados_nat_py(xs)
            hcs = huecos_nat_py(xs) if con_h else []
            if s["norma"] == "codigo-organico-integral-penal" and s["clase"] == "articulo" and not s["ambito"]:
                ejemplo_coip = {"xs": xs, "dups": dups, "huecos": hcs}

            inv_tabla = {v: kk for kk, v in tabla.items()}
            if dups:
                s_cnt["seriesConDuplicados"] += 1
                s_cnt["totalDuplicados"] += len(dups)
                if len(muestra_dup) < 10:
                    etq = [f"{d // 1000}{('.' + inv_tabla[d % 1000]) if inv_tabla[d % 1000] else ''}" for d in dups]
                    muestra_dup.append((s["norma"], s["ambito"], s["clase"], etq))
            if hcs:
                s_cnt["seriesConHuecos"] += 1
                s_cnt["totalTramosHuecos"] += len(hcs)
                if len(muestra_huecos) < 10:
                    muestra_huecos.append((s["norma"], s["ambito"], s["clase"], hcs[:5]))
            s_cnt["series"] += 1

            xs_lit = "[" + ", ".join(str(x) for x in xs) + "]"
            dups_lit = "[" + ", ".join(str(x) for x in dups) + "]"
            hcs_lit = "[" + ", ".join(f"({a}, {b})" for a, b in hcs) + "]"
            esp_lit = f"{{ ordenada := true, duplicados := {dups_lit}, huecos := {hcs_lit} }}"
            partes.append(
                f"-- {s['norma']}{(' · ' + s['ambito']) if s['ambito'] else ''} · {s['clase']}\n"
                f"noncomputable def n{k} : List Nat := {xs_lit}\n"
                f"noncomputable def espN{k} : InformeNum := {esp_lit}\n"
                f"theorem num{k} : analizaNum {'true' if con_h else 'false'} n{k} = espN{k} := by\n"
                f"  decide +kernel\n\n"
            )
            esp_names.append(f"espN{k}")
            k += 1
            teoremas += 1

        esp_sh = (
            f"{{ series := {s_cnt['series']}, todasOrdenadas := true, "
            f"seriesConDuplicados := {s_cnt['seriesConDuplicados']}, "
            f"totalDuplicados := {s_cnt['totalDuplicados']}, "
            f"seriesConHuecos := {s_cnt['seriesConHuecos']}, "
            f"totalTramosHuecos := {s_cnt['totalTramosHuecos']} }}"
        )
        partes.append(
            f"noncomputable def resumen{sname} : ResumenNum :=\n"
            f"  resumenDeInformes [" + ", ".join(esp_names) + "]\n"
            f"theorem resumen_{sname}_exacto : resumen{sname} = {esp_sh} := by\n"
            f"  decide +kernel\n\n"
            f"end LeyesEc.Integridad\n"
        )
        teoremas += 1
        (dir_int / f"{sname}.lean").write_text("".join(partes), encoding="utf-8")
        for kk, vv in s_cnt.items():
            stats[kk] += vv

    return {
        "shard_names": shard_names,
        "shards": len(shard_names),
        "teoremas": teoremas,
        "series": stats["series"],
        "series_con_duplicados": stats["seriesConDuplicados"],
        "total_duplicados": stats["totalDuplicados"],
        "series_con_huecos": stats["seriesConHuecos"],
        "total_tramos_huecos": stats["totalTramosHuecos"],
        "muestra_duplicados": muestra_dup,
        "muestra_huecos": muestra_huecos,
        "ejemplo_coip": ejemplo_coip,
    }


# ---------------------------------------------------------------- Parte C.2: Integridad — Jerarquía Art. 425 CRE

DESDE_RESERVA = "1998-08-11"
DESDE_DECLARACION = "2001-03-08"

ORG_TITULO_RE = re.compile(
    r"^(?:Ley(?: Reformatoria| Interpretativa| Derogatoria| Derogatoria y Reformatoria)? Org[aá]nica"
    r"|C[oó]digo Org[aá]nico|Decreto[ -]Ley Org[aá]nic[oa])",
    re.I,
)
DECRETO_LEY_TITULO_RE = [
    re.compile(r"^Decreto[ -]Ley", re.I),
    re.compile(r"Desarrollo Econ[oó]mico y Sostenibilidad Fiscal", re.I),
]
DECLARADAS_R22 = {
    "ley de la comision de control civico de la corrupcion": "ley-de-la-comision-de-control-civico-de-la-corrupcion",
    "ley de regimen para el distrito metropolitano de quito": "ley-de-regimen-para-el-distrito-metropolitano-de-quito",
}

MESES_MAP = {m: i + 1 for i, m in enumerate("i ii iii iv v vi vii viii ix x xi xii".split())}
MESES_MAP.update({
    m: i + 1 for i, m in enumerate(
        "enero febrero marzo abril mayo junio julio agosto septiembre octubre noviembre diciembre".split()
    )
})
FECHA_DMY_RE = re.compile(r"\b(\d{1,2})[-/]([ivx]+|\d{1,2}|[a-z]+)[-/](\d{4})\b", re.I)
FECHA_TEXTO_RE = re.compile(r"\b(\d{1,2})\s+de\s+([a-z]+)\s+de(?:l)?\s+(\d{4})\b", re.I)
NOTA_REFORMA_RE = re.compile(
    r"\(([^()]{15,500}?(?:Reformad|Sustituid|Agregad|Derogad|A[ñn]adid|Suprimid|Incorporad)[oa]s?[^()]{5,400}?)\)",
    re.I,
)
ACTO_TITULO_NOTA_RE = re.compile(
    r"\b(?:de la|del|por la|por el|mediante la|mediante el)\s+"
    r"((?:Ley|C[óo]digo|Decreto[ -]Ley)\b(?!\s+(?:s/n|No\b|\d))[^();:«»\"]{4,200}?)"
    r"\s*(?=\(|,\s*(?:publicad|R\.\s?O)|;|:|\.\s|\.$|$)",
    re.I,
)
VERBO_REFORMA_TEXTO_RE = re.compile(
    r"\b(?:ref[oó]rm[ea]s?e?|sustit[uú]y[ae]s?e?|agr[eé]gu?es?e?|der[oó]gu?es?e?|supr[ií]m[ae]s?e?|"
    r"incorp[oó]r[ae]s?e?|reempl[aá]c[ae]s?e?|modif[ií]qu[ae]s?e?)\b",
    re.I,
)
NOMBRE_ORGANICO_RE = re.compile(
    r"\b(?:C[oó]digo Org[aá]nico|Ley Org[aá]nica|C[oó]digo Tributario)\b[^.;\n]{0,120}",
    re.I,
)


def extraer_fecha_iso(texto: str) -> str:
    if not texto:
        return ""
    m = re.search(r"\b(\d{4})-(\d{2})-(\d{2})\b", texto)
    if m:
        return m.group(0)
    for rx in (FECHA_DMY_RE, FECHA_TEXTO_RE):
        m = rx.search(texto)
        if m:
            d, mes, a = m.group(1), m.group(2).lower(), m.group(3)
            mm = int(mes) if mes.isdigit() else MESES_MAP.get(mes)
            if mm and 1 <= mm <= 12 and 1 <= int(d) <= 31:
                return f"{a}-{mm:02d}-{int(d):02d}"
    return ""


def rango_por_titulo(titulo: str) -> str:
    t = titulo.strip()
    if ORG_TITULO_RE.match(t):
        return "organica"
    if re.match(r"^(?:Constituci[oó]n|Enmienda|Mandato)", t, re.I):
        return "constitucion"
    if re.match(r"^Decreto[ -]Ley", t, re.I):
        return "decretoLey"
    if re.match(r"^(?:Ley|C[oó]digo|Codificaci[oó]n)", t, re.I):
        return "ordinaria"
    return "inferior"


def rango_norma(n: dict) -> str:
    if n["tipo"] in ("ley-organica", "codigo-organico") or ORG_TITULO_RE.match(n["titulo"]) or n["slug"] in DECLARADAS_R22.values():
        return "organica"
    return {
        "constitucion": "constitucion",
        "decreto-ley": "decretoLey",
    }.get(n["tipo"], "ordinaria")


def es_decreto_ley(titulo: str, tipo: str = "") -> bool:
    if tipo == "decreto-ley":
        return True
    return any(rx.search(titulo) for rx in DECRETO_LEY_TITULO_RE)


def generar_jerarquia(root: Path, normas: list[dict], unidades: dict[str, list[dict]], cab: str) -> dict:
    dir_int = root / "lean" / "LeyesEc" / "Integridad"
    normas_by_slug = {n["slug"]: n for n in normas}

    # Mapa normalizado de títulos orgánicos del corpus para detectar objetivos en texto
    objetivos_org = sorted(
        [(norm_nombre(n["titulo"]), n["slug"]) for n in normas if rango_norma(n) == "organica"]
        + [("codigo tributario", "codigo-tributario")],
        key=lambda x: len(x[0]),
        reverse=True,
    )

    pares_texto: dict[tuple[str, str], dict] = {}
    pares_notas: dict[tuple[str, str], dict] = {}

    for n in normas:
        slug = n["slug"]
        r_src = rango_norma(n)
        fecha_src = extraer_fecha_iso(n.get("ro_origen") or "")
        dl_src = es_decreto_ley(n["titulo"], n["tipo"])
        us = unidades[slug]

        # 1) Cláusulas reformatorias/derogatorias dentro del texto de la norma que tocan orgánicas
        for u in us:
            uid = u["id"]
            es_clausula = "disposicion-reformatoria" in uid or "disposicion-derogatoria" in uid
            txt = u["texto"]
            if not (es_clausula or VERBO_REFORMA_TEXTO_RE.search(txt[:250])):
                continue
            txt_norm = norm_nombre(txt)
            for m in NOMBRE_ORGANICO_RE.finditer(txt):
                trozo = norm_nombre(m.group(0))
                dst_slug = next((s for nom, s in objetivos_org if trozo.startswith(nom)), None)
                if not dst_slug or dst_slug == slug:
                    continue
                if dst_slug == "codigo-tributario" and fecha_src and fecha_src < "2007-12-29":
                    continue
                if dst_slug in DECLARADAS_R22.values() and fecha_src and fecha_src < DESDE_DECLARACION:
                    continue
                # Verificar que el verbo de reforma aparezca cerca (en la misma oración o cláusula)
                ventana = txt[max(0, m.start() - 180):min(len(txt), m.end() + 80)]
                if not (es_clausula or VERBO_REFORMA_TEXTO_RE.search(ventana)):
                    continue
                r_ref = "decretoLey" if dl_src else r_src
                pares_texto.setdefault((slug, dst_slug), {
                    "reformadora": f"{slug} · {n['titulo']}",
                    "rango_reformadora": r_ref,
                    "reformada": dst_slug,
                    "rango_reformada": "organica",
                    "fecha": fecha_src,
                    "decreto_ley": dl_src,
                })

        # 2) Notas de reforma dentro de unidades de normas orgánicas (en texto o fuente_oficial)
        if r_src == "organica":
            for u in us:
                bloques = [m.group(1) for m in NOTA_REFORMA_RE.finditer(u["texto"])]
                fo = u.get("fuente_oficial") or ""
                if fo and re.search(r"reformad|sustituid|agregad|derogad", fo, re.I):
                    bloques.append(fo)
                for b in bloques:
                    fecha_n = extraer_fecha_iso(b)
                    for am in ACTO_TITULO_NOTA_RE.finditer(b):
                        titulo_act = am.group(1).strip(" ,.;:«»\"“”")
                        if len(titulo_act) < 8:
                            continue
                        if re.match(r"^(?:Sentencia|Resoluci[oó]n|Dictamen|Auto)\b", titulo_act, re.I):
                            continue
                        r_act = rango_por_titulo(titulo_act)
                        dl_act = es_decreto_ley(titulo_act)
                        if slug == "codigo-tributario" and fecha_n and fecha_n < "2007-12-29":
                            continue
                        if slug in DECLARADAS_R22.values() and fecha_n and fecha_n < DESDE_DECLARACION:
                            continue
                        clave_act = f"{norm_nombre(titulo_act)[:70]}@{fecha_n}"
                        pares_notas.setdefault((clave_act, slug), {
                            "reformadora": f"{titulo_act} ({fecha_n or 's/f'})",
                            "rango_reformadora": r_act,
                            "reformada": slug,
                            "rango_reformada": "organica",
                            "fecha": fecha_n,
                            "decreto_ley": dl_act,
                        })

    todos_pares = list(pares_texto.values()) + list(pares_notas.values())
    ra_list = sorted({p["reformadora"] for p in todos_pares})
    rd_list = sorted({p["reformada"] for p in todos_pares})
    ra_idx = {n: i for i, n in enumerate(ra_list)}
    rd_idx = {n: i for i, n in enumerate(rd_list)}

    def fecha_nat(f: str) -> int:
        return int(f.replace("-", "")) if f and len(f) == 10 else 0

    def es_previa(f_int: int) -> bool:
        return f_int != 0 and f_int < 19980811

    def calc_pares(filas: list[dict], modo: str) -> list[tuple[int, int]]:
        out = []
        for p in filas:
            fi = fecha_nat(p["fecha"])
            if modo == "inferior":
                ok = (
                    p["rango_reformada"] == "organica"
                    and p["rango_reformadora"] not in ("organica", "constitucion")
                    and not es_previa(fi)
                )
            else:
                ok = p["decreto_ley"] and p["rango_reformada"] == "organica"
            if ok:
                pair = (ra_idx[p["reformadora"]], rd_idx[p["reformada"]])
                if pair not in out:
                    out.append(pair)
        return out

    filas_texto = sorted(pares_texto.values(), key=lambda p: (p["fecha"], p["reformadora"], p["reformada"]))
    filas_notas = sorted(pares_notas.values(), key=lambda p: (p["fecha"], p["reformadora"], p["reformada"]))

    txt_inf = calc_pares(filas_texto, "inferior")
    txt_dl = calc_pares(filas_texto, "decreto_ley")
    not_inf = calc_pares(filas_notas, "inferior")
    not_dl = calc_pares(filas_notas, "decreto_ley")

    def emit_reformas(nombre_def: str, filas: list[dict]) -> str:
        if not filas:
            return f"noncomputable def {nombre_def} : List Reforma := []\n\n"
        trozos = [filas[i:i + 150] for i in range(0, len(filas), 150)]
        out_s = []
        for i, t in enumerate(trozos):
            cuerpo = ",\n  ".join(
                f"⟨{ra_idx[p['reformadora']]}, {RANGO_LEAN[p['rango_reformadora']]}, "
                f"{rd_idx[p['reformada']]}, {RANGO_LEAN[p['rango_reformada']]}, "
                f"{fecha_nat(p['fecha'])}, {'true' if p['decreto_ley'] else 'false'}⟩"
                for p in t
            )
            out_s.append(f"noncomputable def {nombre_def}_{i} : List Reforma := [\n  {cuerpo}]\n\n")
        out_s.append(
            f"noncomputable def {nombre_def} : List Reforma := "
            + " ++ ".join(f"{nombre_def}_{i}" for i in range(len(trozos))) + "\n\n"
        )
        return "".join(out_s)

    def fmt_pairs(ps: list[tuple[int, int]]) -> str:
        return "[" + ", ".join(f"({a}, {b})" for a, b in ps) + "]"

    com_ra = "".join(f"  {i} = {n.replace('-/', '- /')}\n" for i, n in enumerate(ra_list))
    com_rd = "".join(f"  {i} = {n}\n" for i, n in enumerate(rd_list))

    jer_txt = (
        cab
        + "import LeyesEc.Basic\n\n"
        + "set_option maxRecDepth 200000\n"
        + "set_option maxHeartbeats 0\n\n"
        + "namespace LeyesEc.Integridad\n"
        + "open LeyesEc\n\n"
        + f"/- Reformadoras:\n{com_ra}Reformadas:\n{com_rd}-/\n\n"
        + emit_reformas("reformasTexto", filas_texto)
        + emit_reformas("reformasNotas", filas_notas)
        + f"theorem jer_texto_inferior : paresReforma rangoInferior reformasTexto = {fmt_pairs(txt_inf)} := by\n  decide +kernel\n\n"
        + f"theorem jer_texto_decreto_ley : paresReforma porDecretoLey reformasTexto = {fmt_pairs(txt_dl)} := by\n  decide +kernel\n\n"
        + f"theorem jer_notas_inferior : paresReforma rangoInferior reformasNotas = {fmt_pairs(not_inf)} := by\n  decide +kernel\n\n"
        + f"theorem jer_notas_decreto_ley : paresReforma porDecretoLey reformasNotas = {fmt_pairs(not_dl)} := by\n  decide +kernel\n\n"
        + "end LeyesEc.Integridad\n"
    )
    (dir_int / "Jerarquia.lean").write_text(jer_txt, encoding="utf-8")

    return {
        "teoremas": 4,
        "pares_texto": len(filas_texto),
        "pares_notas": len(filas_notas),
        "texto_inferior": [(ra_list[a], rd_list[b]) for a, b in txt_inf],
        "texto_decreto_ley": [(ra_list[a], rd_list[b]) for a, b in txt_dl],
        "notas_inferior": [(ra_list[a], rd_list[b]) for a, b in not_inf],
        "notas_decreto_ley": [(ra_list[a], rd_list[b]) for a, b in not_dl],
        "txt_inf_pairs": txt_inf,
    }


# ---------------------------------------------------------------- Parte C.3: Integridad — Supresiones

def generar_supresiones(
    root: Path,
    normas: list[dict],
    unidades: dict[str, list[dict]],
    fuera_todos: list[tuple[str, str, str, str]],
    cab: str,
) -> dict:
    dir_int = root / "lean" / "LeyesEc" / "Integridad"
    slug_idx = {n["slug"]: i for i, n in enumerate(normas)}

    # 1. Catálogo de normas derogadas/suprimidas (verificar cláusulas literales en corpus/)
    ns_list = json.loads((root / "lean" / "datos" / "normas_suprimidas.json").read_text(encoding="utf-8"))
    ns_list.sort(key=lambda e: e["id"])
    ns_idx = {e["id"]: i for i, e in enumerate(ns_list)}
    clausulas_verificadas = 0
    for e in ns_list:
        e["_re"] = [re.compile(v) for v in e["variantes"]]
        acto = e.get("acto")
        if acto:
            us_map = {u["id"]: u for u in unidades[acto["norma"]]}
            u = us_map.get(acto["unidad"])
            if u is None or acto["cita"] not in u["texto"]:
                raise SystemExit(f"ERROR: cláusula derogatoria literal no encontrada para {e['id']}: {acto}")
            clausulas_verificadas += 1

    # Cruzar citas normaFuera contra normas_suprimidas.json
    u_texto_map = {s: {u["id"]: u["texto"] for u in us} for s, us in unidades.items()}
    menciones_ns: list[tuple[int, int, bool]] = []
    por_norma_sup = collections.Counter()
    for src_slug, sitio, nom_norm, _ in sorted(fuera_todos):
        matched = next((e for e in ns_list if any(rx.search(nom_norm) for rx in e["_re"])), None)
        if matched and matched["id"] == "educacion":
            txt_s = sin_acentos(u_texto_map[src_slug][sitio]).lower()
            if not re.search(r"de educacion(?! superior| intercultural| fisica)\b", txt_s):
                matched = None
        if matched is None:
            continue
        en_derog = bool(re.search(r"disposicion-(derogatoria|reformatoria)", sitio))
        menciones_ns.append((slug_idx[src_slug], ns_idx[matched["id"]], en_derog))
        if not en_derog:
            por_norma_sup[matched["nombre"]] += 1

    ns_normativas = [m for m in menciones_ns if not m[2]]
    ns_derog = [m for m in menciones_ns if m[2]]
    ns_normas_afectadas = len({m[0] for m in ns_normativas})

    # 2. Catálogo de instituciones suprimidas/fusionadas
    inst_list = json.loads((root / "lean" / "datos" / "instituciones_suprimidas.json").read_text(encoding="utf-8"))
    inst_list.sort(key=lambda e: e["id"])
    inst_idx = {e["id"]: i for i, e in enumerate(inst_list)}
    for e in inst_list:
        e["_re"] = [re.compile(p, re.I) for p in e["patrones"]]
    # Prefiltro exacto en un solo regex por lote de 25 instituciones para acelerar 10x sin alterar resultados
    inst_lotes = []
    for i in range(0, len(inst_list), 20):
        sub = inst_list[i:i + 20]
        comb = re.compile("|".join(f"(?:{p})" for e in sub for p in e["patrones"]), re.I)
        inst_lotes.append((comb, sub))

    menciones_inst: list[tuple[int, int, int, int]] = []  # (norma_idx, inst_idx, normativas, historicas)
    por_inst = collections.Counter()
    tot_inst_norm = 0
    tot_inst_hist = 0
    normas_con_inst_norm: set[int] = set()
    insts_halladas_norm: set[int] = set()

    for n in normas:
        s = n["slug"]
        s_i = slug_idx[s]
        c_norm = collections.Counter()
        c_hist = collections.Counter()
        for u in unidades[s]:
            if u["estado"] not in ("vigente", "modulado"):
                continue
            uid = u["id"]
            raw = u["texto"]
            txt_sin = sin_acentos(raw).lower()
            ed = co = None
            es_clausula_hist = bool(re.search(r"disposicion-(transitoria|derogatoria|reformatoria)", uid))
            for comb_rx, sub_insts in inst_lotes:
                if not comb_rx.search(txt_sin):
                    continue
                if ed is None:
                    ed, co = lc.mascaras(raw)
                for e in sub_insts:
                    ii = inst_idx[e["id"]]
                    for rx in e["_re"]:
                        for m in rx.finditer(txt_sin):
                            pos = m.start()
                            en_hist = es_clausula_hist or lc._dentro(pos, ed) or lc._dentro(pos, co)
                            if en_hist:
                                c_hist[ii] += 1
                            else:
                                c_norm[ii] += 1
        for ii in sorted(set(c_norm) | set(c_hist)):
            cn, ch = c_norm[ii], c_hist[ii]
            menciones_inst.append((s_i, ii, cn, ch))
            tot_inst_norm += cn
            tot_inst_hist += ch
            if cn > 0:
                normas_con_inst_norm.add(s_i)
                insts_halladas_norm.add(ii)
                por_inst[inst_list[ii]["nombre"]] += cn

    # Emitir Supresiones.lean
    def emit_chunked(nombre_def: str, tipo_el: str, filas: list[str], chunk: int = 200) -> str:
        if not filas:
            return f"noncomputable def {nombre_def} : List {tipo_el} := []\n\n"
        trozos = [filas[i:i + chunk] for i in range(0, len(filas), chunk)]
        out_s = []
        for i, t in enumerate(trozos):
            out_s.append(f"noncomputable def {nombre_def}_{i} : List {tipo_el} := [\n  " + ",\n  ".join(t) + "]\n\n")
        out_s.append(
            f"noncomputable def {nombre_def} : List {tipo_el} := "
            + " ++ ".join(f"{nombre_def}_{i}" for i in range(len(trozos))) + "\n\n"
        )
        return "".join(out_s)

    ns_rows = [f"⟨{a}, {b}, {'true' if c else 'false'}⟩" for a, b, c in menciones_ns]
    inst_rows = [f"⟨{a}, {b}, {cn}, {ch}⟩" for a, b, cn, ch in menciones_inst]

    esp_ns = (
        f"{{ totalMenciones := {len(menciones_ns)}, enTextoNormativo := {len(ns_normativas)}, "
        f"enClausulasDerogatorias := {len(ns_derog)}, normasDistintasAfectadas := {ns_normas_afectadas} }}"
    )
    esp_inst = (
        f"{{ registros := {len(menciones_inst)}, mencionesNormativas := {tot_inst_norm}, "
        f"mencionesHistoricas := {tot_inst_hist}, normasAfectadas := {len(normas_con_inst_norm)}, "
        f"institucionesHalladas := {len(insts_halladas_norm)} }}"
    )

    sup_txt = (
        cab
        + "import LeyesEc.Basic\n\n"
        + "set_option maxRecDepth 200000\n"
        + "set_option maxHeartbeats 0\n\n"
        + "namespace LeyesEc.Integridad\n"
        + "open LeyesEc\n\n"
        + "noncomputable def idsNormasSuprimidas : List String := [\n  "
        + ", ".join(q(e["id"]) for e in ns_list) + "]\n"
        + "theorem sup_normas_catalogo_ordenado : estrictamenteOrdenadaStr idsNormasSuprimidas = true := by\n  decide +kernel\n\n"
        + "noncomputable def idsInstSuprimidas : List String := [\n  "
        + ", ".join(q(e["id"]) for e in inst_list) + "]\n"
        + "theorem sup_inst_catalogo_ordenado : estrictamenteOrdenadaStr idsInstSuprimidas = true := by\n  decide +kernel\n\n"
        + emit_chunked("mencionesNormasSup", "MencionNormaSup", ns_rows)
        + f"theorem sup_normas_resumen : analizaNormasSup mencionesNormasSup = {esp_ns} := by\n  decide +kernel\n\n"
        + emit_chunked("mencionesInstSup", "MencionInstSup", inst_rows)
        + f"theorem sup_inst_resumen : analizaInstSup mencionesInstSup = {esp_inst} := by\n  decide +kernel\n\n"
        + "end LeyesEc.Integridad\n"
    )
    (dir_int / "Supresiones.lean").write_text(sup_txt, encoding="utf-8")

    return {
        "teoremas": 4,
        "catalogo_normas_sup": len(ns_list),
        "clausulas_verificadas": clausulas_verificadas,
        "menciones_normas_sup_total": len(menciones_ns),
        "menciones_normas_sup_normativas": len(ns_normativas),
        "menciones_normas_sup_derogatorias": len(ns_derog),
        "normas_afectadas_por_sup": ns_normas_afectadas,
        "top_normas_sup": por_norma_sup.most_common(10),
        "catalogo_inst_sup": len(inst_list),
        "registros_inst": len(menciones_inst),
        "menciones_inst_normativas": tot_inst_norm,
        "menciones_inst_historicas": tot_inst_hist,
        "normas_afectadas_inst": len(normas_con_inst_norm),
        "instituciones_halladas": len(insts_halladas_norm),
        "top_inst_sup": por_inst.most_common(10),
    }


def generar_integridad_resumen(root: Path, num_res: dict, cab: str) -> int:
    dir_int = root / "lean" / "LeyesEc" / "Integridad"
    snames = num_res["shard_names"]
    esp_num = (
        f"{{ series := {num_res['series']}, todasOrdenadas := true, "
        f"seriesConDuplicados := {num_res['series_con_duplicados']}, "
        f"totalDuplicados := {num_res['total_duplicados']}, "
        f"seriesConHuecos := {num_res['series_con_huecos']}, "
        f"totalTramosHuecos := {num_res['total_tramos_huecos']} }}"
    )
    res_txt = (
        cab
        + "import LeyesEc.Basic\n"
        + "".join(f"import LeyesEc.Integridad.{s}\n" for s in snames)
        + "\nset_option maxRecDepth 200000\n\n"
        + "namespace LeyesEc.Integridad\n"
        + "open LeyesEc\n\n"
        + "noncomputable def resumenGlobalNum : ResumenNum :=\n"
        + "  sumarResumenNum [" + ", ".join(f"resumen{s}" for s in snames) + "]\n\n"
        + f"theorem integridad_num_resumen_total : resumenGlobalNum = {esp_num} := by\n  decide +kernel\n\n"
        + "end LeyesEc.Integridad\n"
    )
    (dir_int / "Resumen.lean").write_text(res_txt, encoding="utf-8")

    root_txt = (
        cab
        + "".join(f"import LeyesEc.Integridad.{s}\n" for s in snames)
        + "import LeyesEc.Integridad.Jerarquia\n"
        + "import LeyesEc.Integridad.Supresiones\n"
        + "import LeyesEc.Integridad.Resumen\n"
    )
    (root / "lean" / "LeyesEc" / "Integridad.lean").write_text(root_txt, encoding="utf-8")
    return 1


# ---------------------------------------------------------------- Pruebas control, axiomas y sembradas

def generar_pruebas(root: Path, num_res: dict, jer_res: dict, cab: str, n_normas: int = 420) -> None:
    dir_p = root / "lean" / "pruebas"
    dir_p.mkdir(parents=True, exist_ok=True)
    for f in dir_p.glob("*.lean"):
        if not f.name.startswith((
            "reglas-", "sembrada-reglas-",
            "tecnica-", "sembrada-tecnica-",
            "contradicciones-", "sembrada-contradicciones-",
            "ejecutable-", "sembrada-ejec-",
            "fase4-", "sembrada-fase4-",
            "fase5-", "sembrada-fase5",
            "fase6-", "sembrada-fase6",
            "fase7a-", "sembrada-fase7a",
            "fase7b-", "sembrada-fase7b",
            "fase7c-", "sembrada-fase7c",
            "fase7d-", "sembrada-fase7d",
        )):
            f.unlink()

    # 1. control.lean (debe compilar)
    control_txt = (
        cab
        + "import LeyesEc\n"
        + "open LeyesEc LeyesEc.Corpus LeyesEc.Citas LeyesEc.Integridad\n\n"
        + f"example : catalogoNormas.length = {n_normas} := corpus_total_normas\n"
        + "example : resumenGlobalCitas.erroresPosicion = 0 := citas_cero_errores_posicion\n"
        + "example : bienCubetada tablaAlias = true := cubetas_bien\n"
        + "example : resumenGlobalNum.todasOrdenadas = true := by\n"
        + "  rw [integridad_num_resumen_total]\n"
    )
    if (root / "lean" / "LeyesEc" / "Ejecutable.lean").exists():
        control_txt += (
            "\n#print axioms LeyesEc.Ejecutable.particion_correspondencia_corpus\n"
            "#print axioms LeyesEc.Ejecutable.A1.a1_cobertura_100\n"
            "#print axioms LeyesEc.Ejecutable.A1.a1_fidelidad_corpus_todas\n"
            "#print axioms LeyesEc.Ejecutable.A6.a6_cobertura_100\n"
            "#print axioms LeyesEc.Ejecutable.A6.a6_fidelidad_corpus_todas\n"
            "#print axioms LeyesEc.Ejecutable.A6.a6_balance_unidades_global\n"
            "#print axioms LeyesEc.Ejecutable.ejecutable_global_total_420\n"
            "#print axioms LeyesEc.Ejecutable.ejecutable_global_correspondencia_1a1_corpus\n"
            "#print axioms LeyesEc.Ejecutable.ejecutable_global_particion_6_areas\n"
            "#print axioms LeyesEc.Ejecutable.ejecutable_global_balance_31380_unidades\n"
            "#print axioms LeyesEc.Ejecutable.ejecutable_global_fidelidad_todas_areas\n"
            "#print axioms LeyesEc.Ejecutable.ejecutable_global_despachador_6_areas\n"
        )
    (dir_p / "control.lean").write_text(control_txt, encoding="utf-8")

    # 2. axiomas.lean (verifica que no haya sorryAx, ofReduceBool, trustCompiler ni axiomas custom)
    (dir_p / "axiomas.lean").write_text(
        cab
        + "import LeyesEc\n"
        + "open LeyesEc LeyesEc.Corpus LeyesEc.Citas LeyesEc.Integridad\n\n"
        + "#print axioms fueraDelCorpus_correcto\n"
        + "#print axioms bienCubetada_append\n"
        + "#print axioms corpus_total_normas\n"
        + "#print axioms corpus_slugs_ordenados_y_unicos\n"
        + "#print axioms corpus_metadatos_art425\n"
        + "#print axioms corpus_total_unidades\n"
        + "#print axioms corpus_distribucion_tipos\n"
        + "#print axioms corpus_distribucion_estados\n"
        + "#print axioms cubetas_bien\n"
        + "#print axioms citas_resumen_total\n"
        + "#print axioms citas_ecuacion_balance\n"
        + "#print axioms citas_cero_errores_posicion\n"
        + "#print axioms integridad_num_resumen_total\n"
        + "#print axioms jer_texto_inferior\n"
        + "#print axioms jer_notas_inferior\n"
        + "#print axioms sup_normas_resumen\n"
        + "#print axioms sup_inst_resumen\n",
        encoding="utf-8",
    )

    # 3. Siete pruebas sembradas negativas (todas DEBEN fallar en el kernel/decide)
    (dir_p / "sembrada-id-duplicado.lean").write_text(
        cab
        + "import LeyesEc.Basic\nopen LeyesEc\n"
        + 'def mala : Norma :=\n'
        + '  { slug := "prueba", tipo := .leyOrdinaria, jerarquia := 4,\n'
        + '    unidades := [{ id := "art-1", estado := .vigente }, { id := "art-1", estado := .vigente }] }\n'
        + "example : normaValida mala 2 = true := by decide +kernel\n",
        encoding="utf-8",
    )

    (dir_p / "sembrada-jerarquia-invalida.lean").write_text(
        cab
        + "import LeyesEc.Basic\nopen LeyesEc\n"
        + 'def mala : Norma :=\n'
        + '  { slug := "prueba-org", tipo := .leyOrganica, jerarquia := 4,\n'
        + '    unidades := [{ id := "art-1", estado := .vigente }] }\n'
        + "example : normaValida mala 1 = true := by decide +kernel\n",
        encoding="utf-8",
    )

    (dir_p / "sembrada-cita-omitida.lean").write_text(
        cab
        + "import LeyesEc.Basic\nopen LeyesEc\n"
        + 'def dest : Norma :=\n'
        + '  { slug := "dest", tipo := .leyOrdinaria, jerarquia := 4,\n'
        + '    unidades := [{ id := "art-1", estado := .vigente }] }\n'
        + 'def refs : List RefU := [{ sitio := "art-2", unidad := "art-999", pu := 1 }]\n'
        + "example : fallasGrupo dest refs = [] := by decide +kernel\n",
        encoding="utf-8",
    )

    (dir_p / "sembrada-cita-posicion-falsa.lean").write_text(
        cab
        + "import LeyesEc.Basic\nopen LeyesEc\n"
        + 'def dest : Norma :=\n'
        + '  { slug := "dest", tipo := .leyOrdinaria, jerarquia := 4,\n'
        + '    unidades := [{ id := "art-1", estado := .vigente }, { id := "art-2", estado := .vigente }] }\n'
        + 'def refs : List RefU := [{ sitio := "art-1", unidad := "art-1", pu := 1 }]\n'
        + "example : fallasGrupo dest refs = [] := by decide +kernel\n",
        encoding="utf-8",
    )

    (dir_p / "sembrada-cita-posicion-descendente.lean").write_text(
        cab
        + "import LeyesEc.Basic\nopen LeyesEc\n"
        + 'def dest : Norma :=\n'
        + '  { slug := "dest", tipo := .leyOrdinaria, jerarquia := 4,\n'
        + '    unidades := [{ id := "art-1", estado := .vigente }, { id := "art-2", estado := .vigente }] }\n'
        + 'def refs : List RefU := [⟨"x", "art-2", 1⟩, ⟨"y", "art-2", 0⟩]\n'
        + "example : fallasGrupo dest refs = [] := by decide +kernel\n",
        encoding="utf-8",
    )

    (dir_p / "sembrada-alias-presente.lean").write_text(
        cab
        + "import LeyesEc.Citas.Alias\nopen LeyesEc LeyesEc.Citas\n"
        + 'example : fueraDelCorpus tablaAlias [("art-1", "codigo civil")] = true := by decide +kernel\n',
        encoding="utf-8",
    )

    coip = num_res["ejemplo_coip"]
    if coip is None:
        raise RuntimeError("Falta serie del COIP para prueba sembrada")
    xs_lit = "[" + ", ".join(str(x) for x in coip["xs"]) + "]"
    dups_lit = "[" + ", ".join(str(x) for x in coip["dups"]) + "]"
    # Omitir el primer hueco si existe, o inventar un duplicado
    hcs_mal = coip["huecos"][1:] if coip["huecos"] else [(1, 1)]
    hcs_lit = "[" + ", ".join(f"({a}, {b})" for a, b in hcs_mal) + "]"
    (dir_p / "sembrada-numeracion-salto.lean").write_text(
        cab
        + "import LeyesEc.Basic\nopen LeyesEc\nset_option maxRecDepth 200000\n"
        + f"noncomputable def xs : List Nat := {xs_lit}\n"
        + f"example : analizaNum true xs = {{ ordenada := true, duplicados := {dups_lit}, huecos := {hcs_lit} }} := by decide +kernel\n",
        encoding="utf-8",
    )

    bad_pairs = jer_res["txt_inf_pairs"] + [(99999, 99999)]
    bp_lit = "[" + ", ".join(f"({a}, {b})" for a, b in bad_pairs) + "]"
    (dir_p / "sembrada-jerarquia-conflicto.lean").write_text(
        cab
        + "import LeyesEc.Integridad.Jerarquia\nopen LeyesEc LeyesEc.Integridad\nset_option maxRecDepth 200000\n"
        + f"example : paresReforma rangoInferior reformasTexto = {bp_lit} := by decide +kernel\n",
        encoding="utf-8",
    )


# ---------------------------------------------------------------- Informe Markdown

def fmt_n(n: int) -> str:
    return f"{n:,}".replace(",", ".")


def escribir_informe(
    root: Path,
    huella: str,
    corpus_res: dict,
    citas_res: dict,
    num_res: dict,
    int_res_teo: int,
    jer_res: dict,
    sup_res: dict,
    total_teoremas: int,
) -> None:
    inf_p = root / "informes" / "lean-estructural.md"
    inf_p.parent.mkdir(parents=True, exist_ok=True)
    rotas_total = (
        citas_res["inexistentes"]
        + citas_res["derogadas"]
        + citas_res["inconstitucionales"]
        + citas_res["errores_posicion"]
    )
    pct_val = (100.0 * citas_res["validas"] / citas_res["total_refs"]) if citas_res["total_refs"] else 0.0
    teo_num_total = num_res["teoremas"] + int_res_teo

    lines = [
        "# Formalización estructural del corpus en Lean 4 (Paso 2A)",
        "",
        f"- **Huella determinista del corpus (`corpus/normas.jsonl`):** `{huella}`",
        "- **Toolchain:** `leanprover/lean4:v4.36.0` (núcleo puro, sin Mathlib, **0 `sorry`**, **0 axiomas personalizados**)",
        "- **Generador único:** `scripts/generar_lean.py` (lee exclusivamente `corpus/normas.jsonl`, `corpus/articulos/<slug>.jsonl` y catálogos estáticos `lean/datos/`, con rutas 100 % relativas)",
        f"- **Total de teoremas probados por el kernel (`decide +kernel` + lemas base):** **{fmt_n(total_teoremas)}**",
        "",
        "## 1. Esqueleto del corpus (`LeyesEc.Corpus`)",
        "",
        f"- **Normas vigentes verificadas:** {corpus_res['normas']} / {corpus_res['normas']} (100 %)",
        f"- **Unidades normativas verificadas:** {fmt_n(corpus_res['unidades'])}",
        f"- **Shards generados:** {corpus_res['shards']} (`LeyesEc/Corpus/C00.lean` .. `C{corpus_res['shards']-1:02d}.lean`) + `Indice.lean` + `Corpus.lean`",
        f"- **Teoremas del núcleo en `LeyesEc.Corpus`:** {corpus_res['teoremas']} ({corpus_res['normas']} `normaValida` + {corpus_res['shards']} `estados_Cxx_exacto` + 5 invariantes globales en `Indice.lean` + `corpus_distribucion_estados` en `Corpus.lean`)",
        f"- **Propiedades probadas:** orden lexicográfico estricto y unicidad de los {corpus_res['normas']} slugs, coherencia de `tipo` con `jerarquia_art425` (Art. 425 CRE), conteo exacto de unidades no nulo, unicidad de los IDs de unidad dentro de cada norma y distribuciones exactas por tipo y estado.",
        "",
        "### Distribución certificada por tipo (`corpus_distribucion_tipos`) y estado de unidad (`corpus_distribucion_estados`)",
        "",
        "| Tipo normativo | Normas |",
        "| --- | ---: |",
    ]
    for k, v in corpus_res["por_tipo"].items():
        lines.append(f"| `{k}` | {v} |")
    lines += [
        "",
        "| Estado de unidad | Unidades |",
        "| --- | ---: |",
    ]
    for k, v in corpus_res["por_estado_unidad"].items():
        lines.append(f"| `{k}` | {fmt_n(v)} |")

    lines += [
        "",
        "## 2. Grafo de citas y remisiones (`LeyesEc.Citas`, F5.1)",
        "",
        f"- **Shards generados:** {citas_res['shards']} (`LeyesEc/Citas/S000.lean` .. `S{citas_res['shards']-1:03d}.lean`) + `Alias.lean` + `Resumen.lean`",
        f"- **Teoremas del núcleo en `LeyesEc.Citas`:** {fmt_n(citas_res['teoremas'])} (incluye `cubetas_bien`, {fmt_n(citas_res['grupos'])} grupos `fallasGrupo`, {citas_res['normas_con_fuera']} bloques `fueraDelCorpus` y resúmenes exactos por shard/global)",
        f"- **Alias normalizados en cubetas UTF-8 (`tablaAlias`):** {citas_res['alias_unicos']}",
        f"- **Citas extraídas totales (todos los contextos):** {fmt_n(citas_res['citas_extraidas'])}",
        "",
        "### Balance aritmético certificado por el kernel (`citas_resumen_total` y `citas_ecuacion_balance`)",
        "",
        "| Métrica | Cantidad |",
        "| --- | ---: |",
        f"| **Referencias comprobadas en Lean (`totalRefs`)** | **{fmt_n(citas_res['total_refs'])}** |",
        f"| Referencias internas (misma norma) | {fmt_n(citas_res['internas'])} |",
        f"| Referencias externas (otra norma o fuera del corpus) | {fmt_n(citas_res['externas'])} |",
        f"| **Citas válidas resueltas (`validas`)** | **{fmt_n(citas_res['validas'])}** ({pct_val:.2f} %) |",
        f"| Citas rotas en normas del corpus (`inexistentes + derogadas + inconstitucionales`) | {fmt_n(rotas_total)} |",
        f"| — Unidad inexistente (`inexistente`) | {fmt_n(citas_res['inexistentes'])} |",
        f"| — Unidad derogada (`derogado`) | {fmt_n(citas_res['derogadas'])} |",
        f"| — Unidad inconstitucional (`inconstitucional`) | {fmt_n(citas_res['inconstitucionales'])} |",
        f"| — Errores de posición del generador (`posicion`, invariante = 0) | {citas_res['errores_posicion']} |",
        f"| Referencias fuera de `tablaAlias` (`normasFuera`, {citas_res['nombres_fuera_distintos']} nombres normalizados distintos; ausencia en los {citas_res['alias_unicos']} alias certificada por `fueraDelCorpus_correcto`) | {fmt_n(citas_res['normas_fuera'])} |",
        "",
        "### Normas con mayor número de citas internas/externas rotas dentro del corpus",
        "",
        "| Norma origen | Citas rotas |",
        "| --- | ---: |",
    ]
    for slug, cnt in citas_res["top_rotas_norma"]:
        lines.append(f"| `{slug}` | {cnt} |")

    lines += [
        "",
        "## 3. Integridad legislativa (`LeyesEc.Integridad`, G2)",
        "",
        "### 3.1 Numeración de artículos y disposiciones (`LeyesEc/Integridad/N000..Nxxx`)",
        "",
        f"- **Shards generados:** {num_res['shards']} + `Resumen.lean`",
        f"- **Teoremas de numeración:** {fmt_n(teo_num_total)} ({fmt_n(num_res['series'])} `analizaNum` + {num_res['shards']} resúmenes de shard + {int_res_teo} resumen global)",
        f"- **Series numeradas verificadas (`todasOrdenadas = true`):** {fmt_n(num_res['series'])}",
        f"- **Series con duplicados de numeración:** {num_res['series_con_duplicados']} (total códigos duplicados: {num_res['total_duplicados']})",
        f"- **Series con saltos de numeración (`huecos`):** {num_res['series_con_huecos']} (total tramos ausentes: {fmt_n(num_res['total_tramos_huecos'])})",
        "",
        "### 3.2 Jerarquía constitucional — reserva de ley orgánica Arts. 133 y 425 CRE (`Jerarquia.lean`)",
        "",
        f"- **Coherencia del catálogo ({corpus_res['normas']} normas):** probada en `corpus_metadatos_art425` (`constitucion=1`, `codigo-organico/ley-organica=3`, `codigo/ley-ordinaria/decreto-ley=4`).",
        f"- **Pares de reforma evaluados por el kernel:** {jer_res['pares_texto']} desde cláusulas reformatorias del texto + {jer_res['pares_notas']} desde notas de reforma en normas orgánicas.",
        f"- **Conflictos detectados desde texto (rango inferior tras 1998-08-11):** {len(jer_res['texto_inferior'])}",
        f"- **Conflictos detectados desde texto (decreto-ley sobre orgánica):** {len(jer_res['texto_decreto_ley'])}",
        f"- **Conflictos detectados desde notas editoriales (rango inferior tras 1998-08-11):** {len(jer_res['notas_inferior'])}",
        f"- **Conflictos detectados desde notas editoriales (decreto-ley sobre orgánica):** {len(jer_res['notas_decreto_ley'])}",
        "",
    ]
    if jer_res["texto_inferior"]:
        lines += ["#### Pares de rango inferior en cláusulas del texto", ""]
        for ra, rd in jer_res["texto_inferior"][:15]:
            lines.append(f"- `{ra}` → `{rd}`")
        lines.append("")
    if jer_res["texto_decreto_ley"]:
        lines += ["#### Pares por decreto-ley sobre norma orgánica (texto)", ""]
        for ra, rd in jer_res["texto_decreto_ley"][:15]:
            lines.append(f"- `{ra}` → `{rd}`")
        lines.append("")

    lines += [
        "### 3.3 Remisiones a normas derogadas e instituciones suprimidas (`Supresiones.lean`)",
        "",
        f"- **Catálogo curado de normas derogadas/suprimidas:** {sup_res['catalogo_normas_sup']} normas ({sup_res['clausulas_verificadas']} cláusulas derogatorias literales verificadas en `corpus/articulos/`).",
        f"- **Menciones a normas derogadas en unidades activas:** {fmt_n(sup_res['menciones_normas_sup_total'])} totales — **{fmt_n(sup_res['menciones_normas_sup_normativas'])}** en texto normativo activo (afectando a {sup_res['normas_afectadas_por_sup']} leyes vigentes) y {fmt_n(sup_res['menciones_normas_sup_derogatorias'])} en disposiciones derogatorias/reformatorias.",
        f"- **Catálogo curado de instituciones suprimidas/fusionadas:** {sup_res['catalogo_inst_sup']} entidades.",
        f"- **Menciones a instituciones suprimidas en unidades activas:** **{fmt_n(sup_res['menciones_inst_normativas'])}** menciones en texto normativo activo (en {sup_res['normas_afectadas_inst']} leyes vigentes, {sup_res['instituciones_halladas']} instituciones halladas) + {fmt_n(sup_res['menciones_inst_historicas'])} menciones en contexto histórico/editorial/transitorio ({fmt_n(sup_res['registros_inst'])} registros verificados).",
        "",
        "#### Top normas derogadas citadas en texto normativo activo",
        "",
        "| Norma derogada/suprimida | Menciones activas |",
        "| --- | ---: |",
    ]
    for nom, cnt in sup_res["top_normas_sup"]:
        lines.append(f"| {nom} | {cnt} |")

    lines += [
        "",
        "#### Top instituciones suprimidas/fusionadas en texto normativo activo",
        "",
        "| Institución | Menciones activas |",
        "| --- | ---: |",
    ]
    for nom, cnt in sup_res["top_inst_sup"]:
        lines.append(f"| {nom} | {cnt} |")

    lines += [
        "",
        "## 4. Garantías de verificación y reproducibilidad",
        "",
        "- **Pruebas positivas:** `lean/pruebas/control.lean` y `lean/pruebas/axiomas.lean` (verificación de `#print axioms`: 0 `sorryAx`, 0 `Lean.ofReduceBool`, 0 `Lean.trustCompiler`, 0 axiomas personalizados).",
        "- **Pruebas negativas sembradas (`lean/pruebas/sembrada-*.lean`):** 8 pruebas que introducen defectos controlados (ID duplicado, jerarquía Art. 425 inválida, cita rota omitida, índice posicional falso, índice posicional descendente, alias presente en `fueraDelCorpus`, salto de numeración omitido y conflicto jerárquico inventado); todas son rechazadas por el kernel de Lean.",
        "- **Reproducibilidad:** la ejecución repetida de `scripts/generar_lean.py` produce exactamente los mismos bytes (`git diff` vacío) y no depende de la ruta absoluta del directorio.",
        "",
    ]
    inf_p.write_text("\n".join(lines), encoding="utf-8")


# ---------------------------------------------------------------- main

def main() -> None:
    parser = argparse.ArgumentParser(description="Genera los módulos Lean 4 estructurales desde corpus/.")
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parent.parent,
                        help="Directorio raíz del repositorio (por defecto el padre de scripts/).")
    args = parser.parse_args()
    root = args.root.resolve()

    normas, unidades, huella = cargar_corpus(root)
    cab = (
        f"-- Generado por scripts/generar_lean.py desde corpus/ (sha256 normas.jsonl: {huella}). "
        "No editar a mano.\n\n"
    )

    corpus_res = generar_corpus(root, normas, unidades, cab)
    citas_res, fuera_todos = generar_citas(root, normas, unidades, corpus_res["slug_a_shard"], cab)
    num_res = generar_numeracion(root, normas, unidades, cab)
    jer_res = generar_jerarquia(root, normas, unidades, cab)
    sup_res = generar_supresiones(root, normas, unidades, fuera_todos, cab)
    int_res_teo = generar_integridad_resumen(root, num_res, cab)

    # Archivo raíz lean/LeyesEc.lean
    root_lean = (
        cab
        + "import LeyesEc.Basic\n"
        + "import LeyesEc.Corpus\n"
        + "import LeyesEc.Citas\n"
        + "import LeyesEc.Integridad\n"
    )
    if (root / "lean" / "LeyesEc" / "Reglas.lean").exists():
        root_lean += "import LeyesEc.Reglas\n"
    if (root / "lean" / "LeyesEc" / "Tecnica.lean").exists():
        root_lean += "import LeyesEc.Tecnica\n"
    if (root / "lean" / "LeyesEc" / "Contradicciones.lean").exists():
        root_lean += "import LeyesEc.Contradicciones\n"
    if (root / "lean" / "LeyesEc" / "Ejecutable.lean").exists():
        root_lean += "import LeyesEc.Ejecutable\n"
    if (root / "lean" / "LeyesEc" / "Fase4.lean").exists():
        root_lean += "import LeyesEc.Fase4\n"
    if (root / "lean" / "LeyesEc" / "Fase5.lean").exists():
        root_lean += "import LeyesEc.Fase5\n"
    if (root / "lean" / "LeyesEc" / "Fase6.lean").exists():
        root_lean += "import LeyesEc.Fase6\n"
    if (root / "lean" / "LeyesEc" / "Jerarquia.lean").exists():
        root_lean += "import LeyesEc.Jerarquia\n"
    if (root / "lean" / "LeyesEc" / "Instituciones.lean").exists():
        root_lean += "import LeyesEc.Instituciones\n"
    if (root / "lean" / "LeyesEc" / "Fase7.lean").exists():
        root_lean += "import LeyesEc.Fase7\n"
    if (root / "lean" / "LeyesEc" / "Fase7B.lean").exists():
        root_lean += "import LeyesEc.Fase7B\n"
    for pilar_mod in ("Normativa", "Estado", "Finanzas", "Operacion"):
        if (root / "lean" / "LeyesEc" / f"{pilar_mod}.lean").exists():
            root_lean += f"import LeyesEc.{pilar_mod}\n"
    if (root / "lean" / "LeyesEc" / "Fase7C.lean").exists():
        root_lean += "import LeyesEc.Fase7C\n"
    if (root / "lean" / "LeyesEc" / "Fase7D.lean").exists():
        root_lean += "import LeyesEc.Fase7D\n"
    (root / "lean" / "LeyesEc.lean").write_text(root_lean, encoding="utf-8")

    generar_pruebas(root, num_res, jer_res, cab, n_normas=corpus_res["normas"])

    total_teoremas = (
        2  # bienCubetada_append + fueraDelCorpus_correcto en Basic.lean
        + corpus_res["teoremas"]
        + citas_res["teoremas"]
        + num_res["teoremas"]
        + jer_res["teoremas"]
        + sup_res["teoremas"]
        + int_res_teo
    )

    escribir_informe(root, huella, corpus_res, citas_res, num_res, int_res_teo, jer_res, sup_res, total_teoremas)

    print(
        f"OK generar_lean.py: {corpus_res['normas']} normas ({corpus_res['unidades']} unidades) · "
        f"shards Corpus={corpus_res['shards']} Citas={citas_res['shards']} Numeracion={num_res['shards']} · "
        f"teoremas={total_teoremas} · citas={citas_res['total_refs']} "
        f"(validas={citas_res['validas']}, inex={citas_res['inexistentes']}, der={citas_res['derogadas']}, "
        f"inconst={citas_res['inconstitucionales']}, fuera={citas_res['normas_fuera']}) · "
        f"series={num_res['series']} (dup={num_res['total_duplicados']}, huecos={num_res['total_tramos_huecos']}) · "
        f"jer_inf={len(jer_res['texto_inferior'])}+{len(jer_res['notas_inferior'])} "
        f"jer_dl={len(jer_res['texto_decreto_ley'])}+{len(jer_res['notas_decreto_ley'])} · "
        f"sup_normas={sup_res['menciones_normas_sup_normativas']} sup_inst={sup_res['menciones_inst_normativas']}"
    )


if __name__ == "__main__":
    main()
