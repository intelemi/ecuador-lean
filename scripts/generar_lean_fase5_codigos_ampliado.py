#!/usr/bin/env python3
"""Generador determinista del Bloque 5D (Ampliación profunda de los 8 grandes códigos en Lean 4 +
sembradas negativas + informe 5D) sobre `corpus/`.

Etapas:
  --etapa-json : verifica 208 anclas `.vigente` (26 por código × 8 códigos), 0 solape contra
                 A1–A6 (145) y Fase 4C (157), y genera `lean/resultados/fase5d-codigos-ampliado.json`.
  --etapa-lean : genera los 10 módulos Lean 4 en `lean/LeyesEc/Fase5/CodigosAmpliado/`, extiende
                 los 3 agregadores compartidos de Fase 5 preservando íntegramente el cuerpo
                 histórico de 5A–5C, genera 22 pruebas sembradas negativas aisladas
                 `lean/pruebas/sembrada-fase5d-*.lean` y genera `informes/fase5d-codigos-ampliado.md`.
  --verificar  : valida idempotencia byte a byte sin modificar archivos.

Cero `ast.Assert`, cero HTML, cero `sorry`, cero `native_decide`, cero axiomas custom.
"""
from __future__ import annotations

import hashlib
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent

CODIGOS_SPECS: list[dict] = [
    {
        "codigo_ctor": "codigoCivil",
        "pref": "cc",
        "modulo": "CodigoCivilAmp",
        "slug": "codigo-civil",
        "norma_lean": "LeyesEc.Corpus.«codigo-civil»",
        "titulo": "Código Civil",
        "prev_a1a6_def": "anclasPreviasA1A6_cc",
        "prev_4c_def": "anclasNuevas_cc",
        "capitulos": (
            "Nulidad matrimonial y prescripción de divorcio por causal e hito inicial (arts. 95, 110, 124), "
            "unión de hecho con verificación de impedimentos art. 95 y 2 años (arts. 222–223), adopción por "
            "edad/diferencia y cuentas del guardador o exguardador (arts. 316–317), tutelas/curatelas y excusas "
            "por distancia 30d + 4d/50km (arts. 520, 539), fideicomiso 15 años (art. 754), patrimonio familiar "
            "USD 48.000 + 4.000/hijo y publicidad (arts. 843, 846), acciones posesorias 1 año (art. 964), "
            "sucesiones, deliberación 40d + prórroga judicial ≤ 1 año civil (arts. 1002, 1005, 1232, 1239, 1255, "
            "1292), nulidad parcial de donaciones en el exceso > USD 800 (art. 1417), cesión inembargable "
            "(art. 1634), rebaja de precio 1a/18m y desahucio de arriendo (arts. 1809, 1892), hipoteca por "
            "escritura pública, créditos primera clase por enfermedad de fallecimiento y prescripción "
            "extraordinaria (arts. 2311, 2374, 2410)."
        ),
        "anclas": [
            "art-95", "art-110", "art-124", "art-222", "art-223", "art-316", "art-317",
            "art-520", "art-539", "art-754", "art-843", "art-846", "art-964", "art-1002",
            "art-1005", "art-1232", "art-1239", "art-1255", "art-1292", "art-1417",
            "art-1634", "art-1809", "art-1892", "art-2311", "art-2374", "art-2410",
        ],
    },
    {
        "codigo_ctor": "coip",
        "pref": "coip",
        "modulo": "CoipAmp",
        "slug": "codigo-organico-integral-penal",
        "norma_lean": "LeyesEc.Corpus.«codigo-organico-integral-penal»",
        "titulo": "Código Orgánico Integral Penal",
        "prev_a1a6_def": "anclasPreviasA1A6_coip",
        "prev_4c_def": "anclasNuevas_coip",
        "capitulos": (
            "Interpretación estricta (art. 13), servicio comunitario ≤ 3h/d, ≥ 15h/sem y topes 240h/180h/120h "
            "e indulto con reiteración (arts. 63, 74), escala de personas jurídicas en delitos ambientales "
            "(arts. 246, 249, 250, 250-1, 250-2, 258 — laguna potencial documentada conservadoramente en `D5D_11`), "
            "daños materiales exactos en `Q5D` (2/5/4/7 SBU + 1/3 por embriaguez) y contravenciones 3.ª–7.ª clase "
            "(arts. 380, 388–392), compensación por recuperación efectiva 10%–20% y cooperación eficaz con acuerdo "
            "(arts. 430-2, 493), sustitución de prisión preventiva con estado obstétrico explícito y causales "
            "completas (art. 537), medidas de protección y suspensión condicional (arts. 558, 631), ejecución y "
            "apelación (arts. 646, 653), reparto 10%+35%+25%+30%=100% del trabajo penitenciario (art. 703) y "
            "régimen disciplinario penitenciario por clase de falta y reincidencia en 180d (arts. 722, 723, 725-1)."
        ),
        "anclas": [
            "art-13", "art-63", "art-74", "art-246", "art-249", "art-250", "art-250-1", "art-250-2",
            "art-258", "art-380", "art-388", "art-389", "art-390", "art-391", "art-392",
            "art-430-2", "art-493", "art-537", "art-558", "art-631", "art-646", "art-653",
            "art-703", "art-722", "art-723", "art-725-1",
        ],
    },
    {
        "codigo_ctor": "cogep",
        "pref": "cogep",
        "modulo": "CogepAmp",
        "slug": "codigo-organico-general-de-procesos",
        "norma_lean": "LeyesEc.Corpus.«codigo-organico-general-de-procesos»",
        "titulo": "Código Orgánico General de Procesos",
        "prev_a1a6_def": "anclasPreviasA1A6_cogep",
        "prev_4c_def": "anclasNuevas_cogep",
        "capitulos": (
            "Regularidad de citación por 3 boletas en días distintos/seguidos y comienzo del término de "
            "contestación por prensa tras 3 publicaciones + 20 días hábiles (arts. 55–56), notificación 24h y "
            "preventiva 48h (arts. 65, 127), modificación tipificada de términos legales/judiciales (arts. 75–77), "
            "suspensión justificada de audiencias 2d/10d hábiles (arts. 79, 82), calificación oportuna en 5d "
            "separada de admisibilidad (arts. 146–148, 151), secuestro y pericial (arts. 125, 227), desistimiento "
            "y allanamiento con indivisibilidad/art. 242 (arts. 240–241), casación ante CNJ (arts. 267, 269), "
            "supletoriedad sumaria (art. 355), oposición ejecutiva en 5d hábiles con causa posterior y prueba "
            "(arts. 372–373) y embargo/concurso con bienes hábiles y suficientes (arts. 389, 395, 414, 416)."
        ),
        "anclas": [
            "art-55", "art-56", "art-65", "art-75", "art-76", "art-77", "art-79", "art-82",
            "art-125", "art-127", "art-146", "art-147", "art-148", "art-151", "art-227",
            "art-240", "art-241", "art-267", "art-269", "art-355", "art-372", "art-373",
            "art-389", "art-395", "art-414", "art-416",
        ],
    },
    {
        "codigo_ctor": "cootad",
        "pref": "cootad",
        "modulo": "CootadAmp",
        "slug": "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion",
        "norma_lean": "LeyesEc.Corpus.«codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion»",
        "titulo": "Código Orgánico de Organización Territorial, Autonomía y Descentralización",
        "prev_a1a6_def": "anclasPreviasA1A6_cootad",
        "prev_4c_def": "anclasNuevas_cootad",
        "capitulos": (
            "Conformación de regiones/distritos: primer dictamen CCE 45d y convocatoria CNE 45d (arts. 16, 78, 80), "
            "equidad territorial y transferencias (arts. 193–195, 200), estimación trienal de ingresos, "
            "programación y prohibición de disminuir partidas en suplementos (arts. 218, 236, 250, 255, 259), "
            "sesiones, consulta y remoción (arts. 316–317, 325, 335), remuneraciones y dietas por dignatario con "
            "disponibilidad presupuestaria y prohibiciones expresas a viceprefectos y alcaldes (art. 358), cesión "
            "en urbanizaciones y requisitos reglados + avalúo L4 en expropiaciones (arts. 424, 446–447), catastros "
            "bienales, acumulación, alcabala y prorrateo global de repavimentación 40%+60%=100% (arts. 496, 505, "
            "530, 577, 580–581)."
        ),
        "anclas": [
            "art-16", "art-78", "art-80", "art-193", "art-194", "art-195", "art-200", "art-218",
            "art-236", "art-250", "art-255", "art-259", "art-316", "art-317", "art-325", "art-335",
            "art-358", "art-424", "art-446", "art-447", "art-496", "art-505", "art-530", "art-577",
            "art-580", "art-581",
        ],
    },
    {
        "codigo_ctor": "comf",
        "pref": "comf",
        "modulo": "ComfAmp",
        "slug": "codigo-organico-monetario-y-financiero",
        "norma_lean": "LeyesEc.Corpus.«codigo-organico-monetario-y-financiero»",
        "titulo": "Código Orgánico Monetario y Financiero",
        "prev_a1a6_def": "anclasPreviasA1A6_comf",
        "prev_4c_def": "anclasNuevas_comf",
        "capitulos": (
            "Conflicto de intereses patrimonial ≥ max(1% capital, 1.000 SBU) y remoción Asamblea (arts. 7, 15), "
            "capital mínimo BCE ≥ USD 100M con guarda pagado ≤ autorizado y casas de valores 48h (arts. 29, "
            "58-innum-1), sanciones BCE a sistemas auxiliares ≤ 300 y [300, 1.000] SBU (arts. 111–112), tasas y "
            "anatocismo (art. 130), fusiones, continuidad, riesgos e información SRI (arts. 170–171, 202, 208, 242), "
            "graduación L4 y multa de 35 SBU por sigilo (arts. 265, 272), supervisión, impugnación y FSP racional "
            "exacto ≤ 0,7% / min(0,8%, 120% × básica) (arts. 285, 310, 322, 329, 332, 349, 367), y Libro II Mercado "
            "de Valores: regularización con aviso 2d hábiles y prórroga autorizada (art. 91) + certificación formal "
            "de `CA01`, `CA02` y `CA03` (DR17 num. 7 + Libro II arts. 47, 101, 190 → art. 7 derogado)."
        ),
        "anclas": [
            "art-7", "art-15", "art-29", "art-58-innum-1", "art-111", "art-112", "art-130",
            "art-170", "art-171", "art-202", "art-208", "art-242", "art-265", "art-272",
            "art-285", "art-310", "art-322", "art-329", "art-332", "art-349", "art-367",
            "disposicion-reformatoria-decima-septima",
            "libro-ii-ley-de-mercado-de-valores-codif--art-47",
            "libro-ii-ley-de-mercado-de-valores-codif--art-91",
            "libro-ii-ley-de-mercado-de-valores-codif--art-101",
            "libro-ii-ley-de-mercado-de-valores-codif--art-190",
        ],
    },
    {
        "codigo_ctor": "lrti",
        "pref": "lrti",
        "modulo": "LrtiAmp",
        "slug": "ley-de-regimen-tributario-interno",
        "norma_lean": "LeyesEc.Corpus.«ley-de-regimen-tributario-interno»",
        "titulo": "Ley de Régimen Tributario Interno",
        "prev_a1a6_def": "anclasPreviasA1A6_lrti",
        "prev_4c_def": "anclasNuevas_lrti",
        "capitulos": (
            "Obligación contable con abstención L4 en personas naturales ≤ USD 300.000 por límites reglamentarios "
            "(arts. 19–20, 23), representantes extranjeros (art. 35), techo matemático y condiciones objetivas de "
            "reducción por inversión ≤ 5 pp (art. 37-3), no residentes, declaración anual, anticipo voluntario 50% "
            "y fideicomisos (arts. 39–42-1), retenciones y exterior (arts. 43, 48), CFC con residencia del "
            "beneficiario, agregación ≤ 100% y tasas racionales `Q5D` (art. 51-1), IVA (arts. 54, 61, 63, 67, "
            "69–70), ICE margen mínimo 30% y transferencia 24h (arts. 76, 83, 86, 89), RIMPE con ingresos netos "
            "legales y exclusiones (arts. 97-3, 97-4) y sanción art. 106 distinguiendo régimen general ≤ 10 RBU y "
            "régimen especial IF/SFPS 100–500 RBU con plazo ≥ 10d hábiles (art. 106)."
        ),
        "anclas": [
            "art-19", "art-20", "art-23", "art-35", "art-37-3", "art-39", "art-40", "art-41",
            "art-42", "art-42-1", "art-43", "art-48", "art-51-1", "art-54", "art-61", "art-63",
            "art-67", "art-69", "art-70", "art-76", "art-83", "art-86", "art-89", "art-97-3",
            "art-97-4", "art-106",
        ],
    },
    {
        "codigo_ctor": "codigoTrabajo",
        "pref": "ct",
        "modulo": "CodigoTrabajoAmp",
        "slug": "codigo-del-trabajo",
        "norma_lean": "LeyesEc.Corpus.«codigo-del-trabajo»",
        "titulo": "Código del Trabajo",
        "prev_a1a6_def": "anclasPreviasA1A6_ct",
        "prev_4c_def": "anclasNuevas_ct",
        "capitulos": (
            "Descanso semanal ≥ 48h consecutivas (arts. 51–52), vacaciones irrenunciables (art. 72), plazos de "
            "pago y retención máxima 10% (arts. 83, 90), prohibición de trabajo infantil por cuenta ajena < 15 "
            "años (art. 134), protección maternidad 12 semanas (art. 153), visto bueno por abandono > 3d en un mes "
            "y consignación de 1 mes (arts. 172–173, 183, 622), negociación colectiva completa 48h/15d/30d + "
            "prórroga comunicada al inspector (arts. 220, 223–224, 239, 244), régimen artesanal con techos ≤ 15 "
            "operarios y ≤ 5 aprendices + obligaciones art. 302 y L4 en inversión (arts. 285, 302), asociaciones "
            "y comité de empresa ≥ 30 y > 50% (arts. 443, 452, 459) y conflictos colectivos/huelga 24h/3d/48h/24h "
            "(arts. 468, 472, 497, 502, 527)."
        ),
        "anclas": [
            "art-51", "art-52", "art-72", "art-83", "art-90", "art-134", "art-153", "art-172",
            "art-173", "art-183", "art-220", "art-223", "art-224", "art-239", "art-244", "art-285",
            "art-302", "art-443", "art-452", "art-459", "art-468", "art-472", "art-497", "art-502",
            "art-527", "art-622",
        ],
    },
    {
        "codigo_ctor": "coa",
        "pref": "coa",
        "modulo": "CoaAmp",
        "slug": "codigo-organico-administrativo",
        "norma_lean": "LeyesEc.Corpus.«codigo-organico-administrativo»",
        "titulo": "Código Orgánico Administrativo",
        "prev_a1a6_def": "anclasPreviasA1A6_coa",
        "prev_4c_def": "anclasNuevas_coa",
        "capitulos": (
            "Órganos colegiados: quórum ≥ 1/2, mayoría simple, convocatoria ≥ 1d, sesión extraordinaria por "
            "urgencia o unanimidad total (arts. 55–56, 58–60), delegación (art. 69), nulidad y revocatoria "
            "(arts. 105, 108, 117, 119), caducidad de revisión de oficio al cumplirse ≥ 2 meses (art. 132), "
            "subsanación 10d, terceros 5d, acreditación de representación 10d o término mayor autorizado y orden "
            "de notificación 3d sin invalidez (arts. 140, 151, 153, 164, 173), ampliación extraordinaria ≤ 2m y "
            "abandono tipificado con excepción de impulso innecesario (arts. 204, 212), prohibición de reformatio "
            "in peius (art. 223), garantías sancionadoras con término concedido ≥ 10d hábiles (arts. 248, 256), "
            "ejecución coactiva, adjudicación 10d y tercería excluyente por título directo o juramento [10, 30]d "
            "(arts. 267, 299, 311, 324) y reclamo extracontractual 90d (art. 340)."
        ),
        "anclas": [
            "art-55", "art-56", "art-58", "art-59", "art-60", "art-69", "art-105", "art-108",
            "art-117", "art-119", "art-132", "art-140", "art-151", "art-153", "art-164", "art-173",
            "art-204", "art-212", "art-223", "art-248", "art-256", "art-267", "art-299", "art-311",
            "art-324", "art-340",
        ],
    },
]


def check_req(cond: bool, msg: str) -> None:
    if not cond:
        raise RuntimeError(msg)


def calcular_huella_articulos_420(root: pathlib.Path, slugs: list[str]) -> str:
    h = hashlib.sha256()
    for s in sorted(slugs):
        raw = (root / "corpus" / "articulos" / f"{s}.jsonl").read_bytes()
        h.update(s.encode("utf-8"))
        h.update(b"\0")
        h.update(raw)
        h.update(b"\0")
    return h.hexdigest()[:12]


def calcular_huella_8_codigos(root: pathlib.Path) -> str:
    h = hashlib.sha256()
    for s in sorted(spec["slug"] for spec in CODIGOS_SPECS):
        raw = (root / "corpus" / "articulos" / f"{s}.jsonl").read_bytes()
        h.update(s.encode("utf-8"))
        h.update(b"\0")
        h.update(raw)
        h.update(b"\0")
    return h.hexdigest()[:12]


def cargar_indices_codigos(root: pathlib.Path) -> dict[str, dict[str, tuple[int, dict]]]:
    res: dict[str, dict[str, tuple[int, dict]]] = {}
    for spec in CODIGOS_SPECS:
        slug = spec["slug"]
        units = [
            json.loads(l)
            for l in (root / "corpus" / "articulos" / f"{slug}.jsonl").read_text(encoding="utf-8").splitlines()
            if l.strip()
        ]
        res[slug] = {u["id"]: (idx, u) for idx, u in enumerate(units)}
    return res


def cargar_anclas_previas_a1a6_y_4c(root: pathlib.Path) -> tuple[dict[str, list[str]], dict[str, list[str]]]:
    inv4c = json.loads((root / "lean" / "resultados" / "fase4c-codigos-profundo.json").read_text(encoding="utf-8"))
    prev_4c = {c["slug"]: list(c["anclas_nuevas"]) for c in inv4c["por_codigo"]}
    prev_a1a6: dict[str, list[str]] = {}
    for c in inv4c["por_codigo"]:
        mod_p = root / "lean" / "LeyesEc" / "Fase4" / "Codigos" / f"{c['modulo']}.lean"
        txt = mod_p.read_text(encoding="utf-8")
        m = re.search(r"def\s+anclasPrevias\w*\s*:\s*List\s+String\s*:=\s*\[(.*?)\]", txt, re.S)
        check_req(m is not None, f"No se encontró anclasPrevias en {mod_p}")
        ids = re.findall(r'"([^"]+)"', m.group(1))
        prev_a1a6[c["slug"]] = ids
    check_req(sum(len(v) for v in prev_a1a6.values()) == 145, "Se esperaban exactamente 145 anclas A1-A6 en 8 códigos")
    check_req(sum(len(v) for v in prev_4c.values()) == 157, "Se esperaban exactamente 157 anclas 4C en 8 códigos")
    return prev_a1a6, prev_4c


def _strip_lean_comments(txt: str) -> str:
    sin_block = re.sub(r"/-.*?-/", "", txt, flags=re.S)
    return re.sub(r"--[^\n]*", "", sin_block)


def extraer_teoremas_de_archivo(txt: str, ns_default: str = "LeyesEc.Fase5") -> list[str]:
    clean = _strip_lean_comments(txt)
    ns_m = re.search(r"(?m)^[ \t]*namespace\s+([A-Za-z0-9_.]+)", clean)
    ns = ns_m.group(1) if ns_m else ns_default
    pat = re.compile(
        r"(?m)^[ \t]*(?:@\[[^\]]+\]\s*)*(?:(private|protected|noncomputable)\s+)*theorem\s+([A-Za-z0-9_'.]+)"
    )
    out: list[str] = []
    for m in pat.finditer(clean):
        if m.group(1) == "private":
            continue
        out.append(f"{ns}.{m.group(2)}")
    return out


def lean_anclas_list(anclas: list[str], idx_map: dict[str, tuple[int, dict]]) -> str:
    rows = []
    for a in anclas:
        idx, u = idx_map[a]
        check_req(u["estado"] == "vigente", f"Ancla no vigente: {a} ({u['estado']})")
        rows.append(f'  ("{a}", {idx})')
    return "[\n" + ",\n".join(rows) + "\n]"


def construir_json_5d(root: pathlib.Path) -> dict:
    normas_bytes = (root / "corpus" / "normas.jsonl").read_bytes()
    huella_corpus = hashlib.sha256(normas_bytes).hexdigest()[:12]
    normas = [json.loads(l) for l in normas_bytes.decode("utf-8").splitlines() if l.strip()]
    slugs_420 = [n["slug"] for n in normas]
    check_req(len(slugs_420) == 420, f"Se esperaban 420 normas, encontradas {len(slugs_420)}")
    huella_420 = calcular_huella_articulos_420(root, slugs_420)
    huella_8 = calcular_huella_8_codigos(root)

    indices = cargar_indices_codigos(root)
    prev_a1a6, prev_4c = cargar_anclas_previas_a1a6_y_4c(root)

    inv5c = json.loads((root / "lean" / "resultados" / "fase5c-grupo-a.json").read_text(encoding="utf-8"))
    anclas_prof_previas = inv5c["totales"]["anclas_profundas_acumuladas"]
    check_req(anclas_prof_previas == 1309, f"Se esperaban 1309 anclas profundas previas, halladas {anclas_prof_previas}")

    por_codigo: list[dict] = []
    total_anclas_nuevas = 0
    for spec in CODIGOS_SPECS:
        slug = spec["slug"]
        anclas = spec["anclas"]
        check_req(len(anclas) == len(set(anclas)), f"Anclas duplicadas en {slug}")
        s_a16 = set(prev_a1a6[slug])
        s_4c = set(prev_4c[slug])
        solape_a16 = sorted(set(anclas) & s_a16)
        solape_4c = sorted(set(anclas) & s_4c)
        check_req(not solape_a16, f"Solape con A1-A6 en {slug}: {solape_a16}")
        check_req(not solape_4c, f"Solape con 4C en {slug}: {solape_4c}")

        idx_map = indices[slug]
        anclas_detalle = []
        for a in anclas:
            check_req(a in idx_map, f"Ancla inexistente en corpus {slug}:{a}")
            idx, u = idx_map[a]
            check_req(u["estado"] == "vigente", f"Ancla no vigente en corpus {slug}:{a} ({u['estado']})")
            anclas_detalle.append({"articulo_id": a, "indice_corpus": idx, "estado": u["estado"]})

        total_anclas_nuevas += len(anclas)
        por_codigo.append(
            {
                "slug": slug,
                "titulo": spec["titulo"],
                "modulo": spec["modulo"],
                "anclas_previas_a1a6": len(s_a16),
                "anclas_previas_4c": len(s_4c),
                "anclas_nuevas_5d": len(anclas),
                "total_anclas_profundas_codigo": len(s_a16) + len(s_4c) + len(anclas),
                "solape_con_a1a6": 0,
                "solape_con_4c": 0,
                "anclas_nuevas": anclas,
                "anclas_detalle": anclas_detalle,
                "capitulos": spec["capitulos"],
            }
        )

    check_req(total_anclas_nuevas == 208, f"Se esperaban 208 anclas nuevas 5D, halladas {total_anclas_nuevas}")

    return {
        "fase": "Fase 5D — Ampliación profunda Lean 4 de los 8 grandes códigos troncales + cierre Fase 5",
        "huella_corpus": huella_corpus,
        "huella_articulos_420": huella_420,
        "huella_8_codigos": huella_8,
        "trazabilidad_epistemica": {
            "verificado_kernel_lean4": [
                "Existencia, índice exacto y estado `.vigente` en `LeyesEc.Corpus` de las 208 nuevas anclas (26 por código × 8 códigos).",
                "Disjunción universal (0 solape) contra las 145 anclas de los 8 códigos en `A1`–`A6` y contra las 157 anclas de los 8 códigos en `Fase 4C`, y ausencia de duplicados internos.",
                "Existencia en `LeyesEc.Corpus` del estado `.derogado` de `libro-ii-ley-de-mercado-de-valores-codif--art-7` y `.vigente` de `art-47`, `art-101`, `art-190` y `disposicion-reformatoria-decima-septima` del COMF (`CA01`–`CA03`).",
                "Propiedades universales (`∀`), invariantes racionales exactos (`Q5D` con `den > 0`), testigos de frontera y abstención `.indeterminadoL4` sobre las funciones de dominio reales.",
                "Deduplicación completa de `CA01`–`CA03` frente a la lista íntegra de los 153 identificadores históricos (`idsHistoricos153`) y consolidación `153 + 3 = 156` y `1.309 + 208 = 1.517` anclas profundas.",
            ],
            "verificado_z3_python_en_vivo": [
                "Extracción y parseo real en vivo desde `corpus/articulos/<slug>.jsonl` de todos los numerales en letras, cifras, decimales exactos, sujetos y estados de `CA01`–`CA03`, `LP5D_01`–`LP5D_10` y `D5D_01`–`D5D_11`.",
                "Barrido completo de las 1.116 unidades del COMF para ausencia de cláusula expresa de sustitución de `Libro II art-7`, con nota interpretativa sobre `Libro I art-14` y alcance parcial de `art-190`.",
                "Verificación simbólica en Z3 5.5.0 con mutaciones textuales/paramétricas y contramutaciones reales sobre registros mutados, más deduplicación sin excepciones contra 153 errores históricos y 223 descartes históricos (claves exactas y firmas).",
            ],
            "abstencion_explicita_l4": [
                "Discrecionalidad judicial/administrativa, graduación reglamentaria, requisitos de sustancia económica, avalúos técnicos o supuestos interpretativos abiertos (incluyendo la laguna potencial `COIP art-258` documentada en `D5D_11`) se abstienen explícitamente mediante `.indeterminadoL4`.",
            ],
        },
        "totales": {
            "codigos_ampliados": 8,
            "modulos_lean_nuevos_5d": 10,
            "anclas_previas_8_codigos_a1a6": 145,
            "anclas_previas_8_codigos_4c": 157,
            "anclas_nuevas_5d": total_anclas_nuevas,
            "anclas_totales_8_codigos_acumuladas": 145 + 157 + total_anclas_nuevas,
            "solape_con_a1a6": 0,
            "solape_con_4c": 0,
            "anclas_profundas_previas": anclas_prof_previas,
            "anclas_profundas_acumuladas": anclas_prof_previas + total_anclas_nuevas,
            "leyes_profundas_acumuladas": 184,
            "grupo_a_cerrado": 81,
            "hallazgos_previos_verificados": 153,
            "hallazgos_nuevos_ca": 3,
            "errores_acumulados_proyecto": 156,
        },
        "por_codigo": por_codigo,
    }


def _hdr(huella: str, huella420: str) -> str:
    return (
        f"-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ "
        f"(sha256 normas.jsonl: {huella}, articulos420: {huella420}). No editar a mano.\n"
    )


def gen_base5d(huella: str, huella420: str) -> str:
    return _hdr(huella, huella420) + """
import LeyesEc.Fase4.CodigosProfundo
import LeyesEc.Fase5.GrupoACierre.GrupoACierre

/-!
# LeyesEc.Fase5.CodigosAmpliado.Base5D — Tipos exactos, abstención L4 y guardas de kernel (Fase 5D)

Define el tipo de evaluación `Eval5D`, el racional exacto no negativo `Q5D` (con invariante
`den > 0`), la familia cerrada de defectos literales internos `CA01`–`CA03` y las guardas verificadas
en kernel para las 208 nuevas anclas `.vigente` de los 8 grandes códigos troncales (`0` solape frente
a las 145 anclas de `A1`–`A6` y a las 157 anclas de `Fase 4C`).
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5
open LeyesEc.Fase5.GrupoACierre

/-- Resultado de evaluación normativa ejecutable en Fase 5D (con abstención explícita L4). -/
inductive Eval5D (α : Type) where
  | determinado (valor : α)
  | entradaInvalida (motivo : String)
  | indeterminadoL4 (motivo : String)
  deriving DecidableEq, Repr

/-- Racional exacto no negativo `num / den` con invariante de tipo `den > 0`. -/
structure Q5D where
  num    : Nat
  den    : Nat
  denPos : den > 0 := by decide
  deriving DecidableEq

instance : Repr Q5D where
  reprPrec q _ := s!"{q.num}/{q.den}"

/-- Equivalencia matemática exacta entre racionales no negativos (`a.num * b.den = b.num * a.den`). -/
def Q5D.equiv (a b : Q5D) : Bool :=
  a.num * b.den == b.num * a.den

/-- Comparación exacta `a ≤ b` entre racionales no negativos (`a.num * b.den ≤ b.num * a.den`). -/
def Q5D.le (a b : Q5D) : Bool :=
  a.num * b.den ≤ b.num * a.den

/-- Mínimo exacto de dos racionales no negativos `Q5D`. -/
def Q5D.min (a b : Q5D) : Q5D :=
  if Q5D.le a b then a else b

/-- Reflexividad universal de la equivalencia racional `Q5D.equiv`. -/
theorem f5d_q5d_equiv_refl : ∀ q : Q5D, Q5D.equiv q q = true := by
  intro q
  simp [Q5D.equiv]

/-- Reflexividad universal del orden racional `Q5D.le`. -/
theorem f5d_q5d_le_refl : ∀ q : Q5D, Q5D.le q q = true := by
  intro q
  simp [Q5D.le]

/-- El mínimo `Q5D.min a b` es siempre menor o igual que `a`. -/
theorem f5d_q5d_min_le_left : ∀ a b : Q5D, Q5D.le (Q5D.min a b) a = true := by
  intro a b
  unfold Q5D.min
  cases h : Q5D.le a b with
  | true =>
      simp [Q5D.le]
  | false =>
      simp only [Q5D.le, decide_eq_false_iff_not, Nat.not_le] at h
      simp only [Q5D.le, decide_eq_true_eq]
      exact Nat.le_of_lt h

/-- Los 8 grandes códigos troncales ampliados en Fase 5D. -/
inductive CodigoTroncal5D where
  | codigoCivil
  | coip
  | cogep
  | cootad
  | comf
  | lrti
  | codigoTrabajo
  | coa
  deriving DecidableEq, Repr

/-- Familia cerrada de defectos literales internos certificados en Fase 5D (`CA01`–`CA03`). -/
inductive FamiliaDefecto5D where
  | remisionInternaDerogadaLibroII
  deriving DecidableEq, Repr

/-- Registro estructurado de cada hallazgo interno certificado en Fase 5D. -/
structure RegistroCA where
  id        : String
  codigo    : CodigoTroncal5D
  familia   : FamiliaDefecto5D
  norma     : String
  articulos : List String
  deriving DecidableEq, Repr

/-- Resumen cuantitativo consolidado del Bloque 5D derivado en kernel. -/
structure ResumenFase5D where
  codigosAmpliados          : Nat
  anclasPrevias8A1A6        : Nat
  anclasPrevias8F4C         : Nat
  anclasNuevas5D            : Nat
  anclasProfundasPrevias    : Nat
  anclasProfundasAcumuladas : Nat
  totalPrevios              : Nat
  totalNuevosCA             : Nat
  totalAcumulado            : Nat
  deriving DecidableEq, Repr

/-- Verifica en kernel que todas las anclas `(id, idx)` existen en `n` en su índice exacto y estado `.vigente`. -/
def todasAnclasVigentesEn5D (n : Norma) (anclas : List (String × Nat)) : Bool :=
  anclas.all (fun p =>
    match n.unidades[p.2]? with
    | some u => (u.id == p.1) && (u.estado == .vigente)
    | none   => false)

/-- Corrección estructural de `todasAnclasVigentesEn5D`. -/
theorem f5d_todasAnclasVigentesEn5D_sound (n : Norma) (anclas : List (String × Nat))
    (h : todasAnclasVigentesEn5D n anclas = true) :
    ∀ p, p ∈ anclas → ∃ u, n.unidades[p.2]? = some u ∧ u.id = p.1 ∧ u.estado = .vigente := by
  intro p hp
  unfold todasAnclasVigentesEn5D at h
  have hmem := List.all_eq_true.mp h p hp
  cases hget : n.unidades[p.2]? with
  | none =>
      simp [hget] at hmem
  | some u =>
      simp [hget, Bool.and_eq_true] at hmem
      exact ⟨u, rfl, hmem.1, hmem.2⟩

/-- Verifica en kernel que una unidad en índice `idx` de `n` tiene exactamente id `targetId` y estado `.derogado`. -/
def unidadDerogadaEn5D (n : Norma) (idx : Nat) (targetId : String) : Bool :=
  match n.unidades[idx]? with
  | some u => (u.id == targetId) && (u.estado == .derogado)
  | none   => false

/-- Corrección estructural de `unidadDerogadaEn5D`. -/
theorem f5d_unidadDerogadaEn5D_sound (n : Norma) (idx : Nat) (targetId : String)
    (h : unidadDerogadaEn5D n idx targetId = true) :
    ∃ u, n.unidades[idx]? = some u ∧ u.id = targetId ∧ u.estado = .derogado := by
  unfold unidadDerogadaEn5D at h
  cases hget : n.unidades[idx]? with
  | none =>
      simp [hget] at h
  | some u =>
      simp [hget, Bool.and_eq_true] at h
      exact ⟨u, rfl, h.1, h.2⟩

/-- Verifica en kernel que ningún identificador de `nuevas` pertenece a `previas`. -/
def sinSolapeAnclas5D (nuevas previas : List String) : Bool :=
  nuevas.all (fun x => !(previas.contains x))

/-- Corrección universal de `sinSolapeAnclas5D`: ningún elemento nuevo pertenece a `previas`. -/
theorem f5d_sinSolapeAnclas5D_sound (nuevas previas : List String)
    (h : sinSolapeAnclas5D nuevas previas = true) :
    ∀ x, x ∈ nuevas → previas.contains x = false := by
  intro x hx
  unfold sinSolapeAnclas5D at h
  have hmem := List.all_eq_true.mp h x hx
  simpa using hmem

/-- Verifica en kernel que una lista de cadenas no tiene elementos repetidos. -/
def sinDuplicadosStr5D : List String → Bool
  | []      => true
  | x :: xs => !(xs.contains x) && sinDuplicadosStr5D xs

/-- Desglose auditable de los 153 errores certificados previos a Fase 5D (`152 + 1`). -/
def erroresPreviosDesglosePre5D : List (String × Nat) :=
  erroresPreviosDesglosePre5C ++ [("GA01", 1)]

/-- Suma derivada en kernel de los 153 errores certificados previos a Fase 5D. -/
def erroresCertificadosPreviosPre5D : Nat :=
  (erroresPreviosDesglosePre5D.map (fun p => p.2)).foldl (· + ·) 0

/-- Certifica en kernel que los errores previos suman exactamente 153 y valida `Q5D`. -/
theorem f5d_base_previos_153_y_q5d :
    erroresCertificadosPreviosPre5D = 153 ∧
    Q5D.le { num := 7, den := 1000 } { num := 8, den := 1000 } = true ∧
    Q5D.equiv { num := 40, den := 100 } { num := 2, den := 5 } = true ∧
    sinDuplicadosStr5D ["a", "b", "c"] = true := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
"""


def gen_codigo_civil_amp(huella: str, huella420: str, spec: dict, idx_map: dict[str, tuple[int, dict]]) -> str:
    anclas_lean = lean_anclas_list(spec["anclas"], idx_map)
    return _hdr(huella, huella420) + f"""
import LeyesEc.Fase5.CodigosAmpliado.Base5D

/-!
# LeyesEc.Fase5.CodigosAmpliado.CodigoCivilAmp — Ampliación profunda Código Civil (26 anclas nuevas)

Modela capítulos ejecutables restantes del Código Civil (matrimonio/divorcio por causal e hito,
unión de hecho con impedimentos art. 95, adopción por edad/diferencia y exguardador, excusas de
tutela, fideicomiso, patrimonio familiar, deliberación de herencia en año civil de 365/366 días,
nulidad parcial de donación > USD 800, rebaja de precio, hipoteca por escritura pública y crédito
de primera clase por enfermedad del fallecimiento), con 0 solape frente a A1–A6 (27) y 4C (17).

Contrato temporal (arts. 33–35 CC): los parámetros expresados en días/años/meses representan
intervalos ya contrastados frente al aniversario civil correspondiente (respetando bisiesto de
366 días cuando el plazo es de 1 año).
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4

/-- Las 26 nuevas anclas `.vigente` del Código Civil en Fase 5D. -/
def anclasNuevas5D_cc : List (String × Nat) := {anclas_lean}

/-- Causales taxativas de divorcio enumeradas en el art. 110 CC (numerales 1 a 9). -/
inductive CausalDivorcioArt110CC where
  | causal1Adulterio
  | causal2TratosCrueles
  | causal3FaltaArmonia
  | causal4AmenazasGraves
  | causal5TentativaContraVida
  | causal6ActosCorrupcion
  | causal7CondenaEjecutoriada
  | causal8EbriedadOToxicomanias
  | causal9AbandonoInjustificado
  deriving DecidableEq, Repr

/-- Acontecimiento inicial del cómputo de prescripción anual del art. 124 CC. -/
inductive HitoInicioDivorcioCC where
  | conocimientoConyugePerjudicado
  | realizacionDelHecho
  | ejecutoriaSentenciaPenal
  deriving DecidableEq, Repr

/-- Art. 110 y 124 CC: prescripción anual (365 o 366 días en año bisiesto, art. 33 CC) según causal
    e hito inicial: causales 1, 5 y 6 desde conocimiento; causales 2, 3 y 4 desde el hecho; causal 7
    desde la ejecutoria; causales 8 y 9 sin distribución expresa en art. 124 → `.indeterminadoL4`. -/
def accionDivorcioVigenteArt124CC
    (causal : CausalDivorcioArt110CC) (hito : HitoInicioDivorcioCC)
    (diasDesdeHito : Nat) (esAnioBisiesto : Bool) : Eval5D Bool :=
  let maxDias := if esAnioBisiesto then 366 else 365
  match causal with
  | .causal1Adulterio | .causal5TentativaContraVida | .causal6ActosCorrupcion =>
      match hito with
      | .conocimientoConyugePerjudicado => .determinado (diasDesdeHito ≤ maxDias)
      | _ => .entradaInvalida "causales 1, 5 y 6 se computan desde el conocimiento del cónyuge perjudicado (art. 124 CC)"
  | .causal2TratosCrueles | .causal3FaltaArmonia | .causal4AmenazasGraves =>
      match hito with
      | .realizacionDelHecho => .determinado (diasDesdeHito ≤ maxDias)
      | _ => .entradaInvalida "causales 2, 3 y 4 se computan desde la realización del hecho (art. 124 CC)"
  | .causal7CondenaEjecutoriada =>
      match hito with
      | .ejecutoriaSentenciaPenal => .determinado (diasDesdeHito ≤ maxDias)
      | _ => .entradaInvalida "causal 7 se computa desde la ejecutoria de la sentencia (art. 124 CC)"
  | .causal8EbriedadOToxicomanias | .causal9AbandonoInjustificado =>
      .indeterminadoL4 "art. 124 CC no asigna expresamente hito inicial para las causales 8 y 9 del art. 110 CC"

/-- Art. 95, 222 y 223 CC: presunción temporal de estabilidad y monogamia de la unión de hecho
    (mayores ≥ 18, libres de vínculo, sin impedimentos del art. 95 —incl. parentesco—, ≥ 2 años completos).
    Nota: certifica la presunción legal del art. 223, distinta de la declaratoria judicial constitutiva. -/
def presuncionEstabilidadUnionHechoArt223CC
    (edadA edadB aniosCompletosConvivencia : Nat)
    (libresVinculo sinImpedimentosArt95 : Bool) : Eval5D Bool :=
  if edadA < 18 || edadB < 18 || !libresVinculo || !sinImpedimentosArt95 then
    .determinado false
  else
    .determinado (aniosCompletosConvivencia ≥ 2)

/-- Art. 316 y 317 CC: requisitos objetivos de adopción (adoptado menor < 18, adoptante > 30 años y
    diferencia ≥ 14 años, capaz, recursos suficientes, y prohibición para guardador o exguardador
    mientras no estén aprobadas y pagadas sus cuentas). -/
def adopcionAdmisibleArt316_317CC
    (edadAdoptante edadMenor : Nat) (capaz recursosSuficientes : Bool)
    (esGuardadorOExGuardador cuentasAprobadasYPagadas : Bool) : Eval5D Bool :=
  if edadMenor ≥ 18 then
    .entradaInvalida "el adoptado bajo el supuesto ordinario del art. 316 CC debe ser menor de 18 años"
  else if esGuardadorOExGuardador && !cuentasAprobadasYPagadas then
    .determinado false
  else if !capaz || !recursosSuficientes then
    .determinado false
  else
    .determinado (edadAdoptante > 30 && edadAdoptante ≥ edadMenor + 14)

/-- Art. 520 y 539 CC: plazo en días para alegar excusa de tutela/curatela (30d en misma provincia;
    +4d por cada 50 km dentro del territorio de la República; fuera del territorio → `.indeterminadoL4`). -/
def plazoExcusaTutorArt539CC (enMismaProvincia enTerritorioRepublica : Bool) (distanciaKm : Nat) : Eval5D Nat :=
  if !enTerritorioRepublica then
    .indeterminadoL4 "tutor fuera del territorio de la República: supuesto no cubierto por la fórmula de distancia del art. 539 CC"
  else if enMismaProvincia then
    .determinado 30
  else
    .determinado (30 + 4 * (distanciaKm / 50))

/-- Art. 754 CC: condición de restitución de fideicomiso (fallida si excede 15 años completos, salvo muerte del fiduciario). -/
def condicionFideicomisoFallidaArt754CC (aniosCompletosTranscurridos : Nat) (eventoEsMuerteFiduciario : Bool) : Bool :=
  if eventoEsMuerteFiduciario then false else aniosCompletosTranscurridos > 15

/-- Art. 843 y 846 CC: cuantía máxima de patrimonio familiar en USD (`48.000 + 4.000 * hijos`). -/
def cuantiaMaximaPatrimonioFamiliarArt843CC (numHijos : Nat) : Nat :=
  48000 + 4000 * numHijos

/-- Verifica cumplimiento de tope patrimonial (art. 843) y publicidad mínima (3d prensa + 10d carteles, art. 846). -/
def patrimonioFamiliarValidoArt843_846CC (valorUsd numHijos diasPrensa diasCarteles : Nat) : Bool :=
  valorUsd ≤ cuantiaMaximaPatrimonioFamiliarArt843CC numHijos && diasPrensa ≥ 3 && diasCarteles ≥ 10

/-- Art. 964, 1232, 1239, 1255 y 1292 CC: plazo ordinario de deliberación (≤ 40 días) separado de la
    prórroga judicial (≤ 365 o 366 días en año bisiesto, art. 33 CC), condicionada a causa legal
    (ausencia, bienes en distintas provincias o grave motivo → apreciación judicial `.indeterminadoL4`). -/
def plazoDeliberacionHerenciaValidoArt1255CC
    (diasPlazoOrdinario prorrogaDiasSolicitados : Nat)
    (esAnioBisiesto existeCausaProrroga : Bool) : Eval5D Bool :=
  let maxProrroga := if esAnioBisiesto then 366 else 365
  if diasPlazoOrdinario > 40 then
    .determinado false
  else if prorrogaDiasSolicitados = 0 then
    .determinado true
  else if !existeCausaProrroga || prorrogaDiasSolicitados > maxProrroga then
    .determinado false
  else
    .indeterminadoL4 "prórroga judicial por ausencia, bienes en distintas provincias o grave motivo sujeta a apreciación judicial (≤ 1 año civil, art. 1255 CC)"

/-- Descomposición exacta de una donación bajo el art. 1417 CC (eficaz hasta USD 800; nula en el exceso). -/
structure EfectoDonacionArt1417CC where
  montoEficazUsd     : Nat
  montoNuloExcesoUsd : Nat
  deriving DecidableEq, Repr

/-- Art. 1417 CC: la donación sin insinuación judicial no es nula en su totalidad, sino eficaz hasta
    USD 800 y nula únicamente en el exceso (`montoEficazUsd + montoNuloExcesoUsd = valorUsd`). -/
def efectoDonacionSinInsinuacionArt1417CC (valorUsd : Nat) (tieneInsinuacionJudicial : Bool) : EfectoDonacionArt1417CC :=
  if tieneInsinuacionJudicial || valorUsd ≤ 800 then
    {{ montoEficazUsd := valorUsd, montoNuloExcesoUsd := 0 }}
  else
    {{ montoEficazUsd := 800, montoNuloExcesoUsd := valorUsd - 800 }}

/-- Art. 1809 CC: prescripción de acción de rebaja de precio (12 meses muebles / 18 meses bienes raíces,
    contrastada frente al vencimiento del aniversario civil conforme arts. 33–35 CC). -/
def accionRebajaPrecioVigenteArt1809CC (esInmueble : Bool) (dentroDeAniversarioLegal : Bool) (mesesCompletos : Nat) : Bool :=
  if esInmueble then
    (mesesCompletos < 18) || (mesesCompletos = 18 && dentroDeAniversarioLegal)
  else
    (mesesCompletos < 12) || (mesesCompletos = 12 && dentroDeAniversarioLegal)

/-- Art. 2311 CC: solemnidad de la hipoteca (debe otorgarse por escritura pública). -/
def hipotecaValidaArt2311CC (esEscrituraPublica : Bool) : Bool :=
  esEscrituraPublica

/-- Art. 1002, 1005, 1634, 1892, 2374 num. 3 y 2410 CC: crédito de primera clase por gastos de la
    enfermedad de que falleció el deudor (≤ 6 meses preferente; > 6 meses el juez fija prudencialmente → L4). -/
def creditoEnfermedadPrimeraClaseArt2374CC (esEnfermedadFallecimiento : Bool) (mesesCompletos : Nat) : Eval5D Bool :=
  if !esEnfermedadFallecimiento then
    .determinado false
  else if mesesCompletos > 6 then
    .indeterminadoL4 "enfermedad > 6 meses: el juez fija prudencialmente la cantidad preferente (art. 2374 num. 3 CC)"
  else
    .determinado true

/-- Teorema universal: el tope de patrimonio familiar art. 843 crece exactamente en USD 4.000 por cada hijo adicional. -/
theorem f5d_cc_art843_crecimiento_por_hijo :
    ∀ h : Nat, cuantiaMaximaPatrimonioFamiliarArt843CC (h + 1) = cuantiaMaximaPatrimonioFamiliarArt843CC h + 4000 := by
  intro h
  unfold cuantiaMaximaPatrimonioFamiliarArt843CC
  omega

/-- Teorema universal: la nulidad parcial del art. 1417 CC conserva exactamente el valor total (`eficaz + nulo = valor`). -/
theorem f5d_cc_art1417_conservacion_nulidad_parcial :
    ∀ (v : Nat) (ins : Bool),
      (efectoDonacionSinInsinuacionArt1417CC v ins).montoEficazUsd +
      (efectoDonacionSinInsinuacionArt1417CC v ins).montoNuloExcesoUsd = v := by
  intro v ins
  unfold efectoDonacionSinInsinuacionArt1417CC
  cases ins with
  | true => simp
  | false =>
      by_cases h : v ≤ 800
      · simp [h]
      · simp [h]
        omega

/-- Teorema universal: la adopción del art. 316 exige estrictamente edad > 30 para cualquier menor (`< 18`). -/
theorem f5d_cc_art316_adopcion_menores_30_rechazada :
    ∀ (e m : Nat), m < 18 → e ≤ 30 →
      adopcionAdmisibleArt316_317CC e m true true false true = .determinado false := by
  intro e m hm he
  unfold adopcionAdmisibleArt316_317CC
  have hmnot : ¬(m ≥ 18) := Nat.not_le.mpr hm
  have henot : ¬(e > 30) := Nat.not_lt.mpr he
  simp [hmnot, henot]

/-- Testigos de frontera del Código Civil (arts. 95, 110, 124, 223, 316–317, 539, 754, 843–846, 1255, 1417, 1809, 2311, 2374). -/
theorem f5d_cc_fronteras_ampliadas :
    accionDivorcioVigenteArt124CC .causal1Adulterio .conocimientoConyugePerjudicado 365 false = .determinado true ∧
    accionDivorcioVigenteArt124CC .causal1Adulterio .conocimientoConyugePerjudicado 366 true = .determinado true ∧
    accionDivorcioVigenteArt124CC .causal1Adulterio .conocimientoConyugePerjudicado 366 false = .determinado false ∧
    accionDivorcioVigenteArt124CC .causal9AbandonoInjustificado .realizacionDelHecho 100 false =
      .indeterminadoL4 "art. 124 CC no asigna expresamente hito inicial para las causales 8 y 9 del art. 110 CC" ∧
    presuncionEstabilidadUnionHechoArt223CC 20 22 2 true true = .determinado true ∧
    presuncionEstabilidadUnionHechoArt223CC 20 22 2 true false = .determinado false ∧
    adopcionAdmisibleArt316_317CC 35 18 true true false true =
      .entradaInvalida "el adoptado bajo el supuesto ordinario del art. 316 CC debe ser menor de 18 años" ∧
    plazoExcusaTutorArt539CC true true 0 = .determinado 30 ∧
    plazoExcusaTutorArt539CC false true 100 = .determinado 38 ∧
    condicionFideicomisoFallidaArt754CC 15 false = false ∧
    condicionFideicomisoFallidaArt754CC 16 false = true ∧
    condicionFideicomisoFallidaArt754CC 25 true = false ∧
    patrimonioFamiliarValidoArt843_846CC 56000 2 3 10 = true ∧
    patrimonioFamiliarValidoArt843_846CC 56001 2 3 10 = false ∧
    plazoDeliberacionHerenciaValidoArt1255CC 40 0 false false = .determinado true ∧
    plazoDeliberacionHerenciaValidoArt1255CC 40 366 true true =
      .indeterminadoL4 "prórroga judicial por ausencia, bienes en distintas provincias o grave motivo sujeta a apreciación judicial (≤ 1 año civil, art. 1255 CC)" ∧
    plazoDeliberacionHerenciaValidoArt1255CC 40 366 false true = .determinado false ∧
    efectoDonacionSinInsinuacionArt1417CC 801 false = {{ montoEficazUsd := 800, montoNuloExcesoUsd := 1 }} ∧
    accionRebajaPrecioVigenteArt1809CC false true 12 = true ∧
    accionRebajaPrecioVigenteArt1809CC true true 18 = true ∧
    hipotecaValidaArt2311CC true = true ∧
    hipotecaValidaArt2311CC false = false ∧
    creditoEnfermedadPrimeraClaseArt2374CC false 3 = .determinado false ∧
    creditoEnfermedadPrimeraClaseArt2374CC true 6 = .determinado true ∧
    creditoEnfermedadPrimeraClaseArt2374CC true 7 =
      .indeterminadoL4 "enfermedad > 6 meses: el juez fija prudencialmente la cantidad preferente (art. 2374 num. 3 CC)" := by
  decide +kernel

/-- Certifica en kernel que las 26 nuevas anclas del Código Civil son `.vigente`, sin duplicados y con 0 solape frente a A1–A6 y 4C. -/
theorem f5d_cc_anclas_vigentes_y_disjuntas :
    anclasNuevas5D_cc.length = 26 ∧
    todasAnclasVigentesEn5D {spec["norma_lean"]} anclasNuevas5D_cc = true ∧
    sinDuplicadosStr5D (anclasNuevas5D_cc.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_cc.map Prod.fst) {spec["prev_a1a6_def"]} = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_cc.map Prod.fst) ({spec["prev_4c_def"]}.map Prod.fst) = true := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
"""


def gen_coip_amp(huella: str, huella420: str, spec: dict, idx_map: dict[str, tuple[int, dict]]) -> str:
    anclas_lean = lean_anclas_list(spec["anclas"], idx_map)
    return _hdr(huella, huella420) + f"""
import LeyesEc.Fase5.CodigosAmpliado.Base5D

/-!
# LeyesEc.Fase5.CodigosAmpliado.CoipAmp — Ampliación profunda COIP (26 anclas nuevas)

Modela capítulos ejecutables restantes del COIP: escala de personas jurídicas condicionada a
imputación art. 49 (arts. 13, 246, 249, 250, 250-1, 250-2, 258 — con abstención `.indeterminadoL4`
para penas `≤ 12` meses documentada en `D5D_11`), servicio comunitario (art. 63), indulto con
reiteración (art. 74), daños materiales exactos en `Q5D` y contravenciones de tránsito (arts. 380,
388–392), compensación por recuperación efectiva (art. 430-2), cooperación eficaz con cumplimiento de
acuerdo (art. 493), sustitución de prisión preventiva con estado obstétrico explícito (art. 537),
reparto de trabajo penitenciario sobre base neta tras deducción IESS (art. 703) y régimen
disciplinario penitenciario por clase de falta y reincidencia en 180 días (art. 725-1).
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4

/-- Las 26 nuevas anclas `.vigente` del COIP en Fase 5D. -/
def anclasNuevas5D_coip : List (String × Nat) := {anclas_lean}

/-- Tramo sancionatorio aplicable a persona jurídica según `COIP art. 258` (en meses de pena privativa). -/
inductive TramoPJArt258COIP where
  | noAplicaSinImputacionArt49
  | tramo1_100a300SBU_clausuraTemp
  | tramo2_200a500SBU_clausuraTemp
  | tramo3_500a1000SBU_clausuraDef
  deriving DecidableEq, Repr

/-- Art. 258 COIP (en relación con art. 13 y art. 49): evalúa la escala de persona jurídica en el
    Capítulo cuarto. Si no se acredita imputación del art. 49 no aplica; si la pena tiene techo
    `≤ 12` meses devuelve `.indeterminadoL4` (laguna potencial condicionada documentada en `D5D_11`). -/
def sancionPersonaJuridicaArt258COIP
    (minMeses maxMeses : Nat) (imputacionArt49Acreditada analogiaProhibidaArt13 : Bool) : Eval5D TramoPJArt258COIP :=
  if minMeses > maxMeses || maxMeses = 0 then
    .entradaInvalida "rango de pena privativa inválido"
  else if !imputacionArt49Acreditada then
    .determinado .noAplicaSinImputacionArt49
  else if !analogiaProhibidaArt13 then
    .indeterminadoL4 "sin prohibición de analogía penal (hipótesis contrafáctica)"
  else if minMeses = 12 && maxMeses = 36 then
    .determinado .tramo1_100a300SBU_clausuraTemp
  else if minMeses = 36 && maxMeses = 60 then
    .determinado .tramo2_200a500SBU_clausuraTemp
  else if minMeses ≥ 60 && maxMeses > 60 then
    .determinado .tramo3_500a1000SBU_clausuraDef
  else
    .indeterminadoL4 "rango fuera de los tres tramos literales del art. 258 COIP (laguna potencial condicionada D5D_11)"

/-- Art. 63 COIP: servicio comunitario exige tope total (240h general / 180h pena ≤ 6m / 120h contravención),
    duración diaria `≤ 3` horas y carga semanal `≥ 15` horas (regla 3). -/
def servicioComunitarioValidoArt63COIP
    (horasTotales horasDiarias horasSemanales : Nat) (esContravencion esPenaHasta6Meses : Bool) : Bool :=
  horasDiarias ≤ 3 && horasSemanales ≥ 15 &&
    if esContravencion then horasTotales ≤ 120
    else if esPenaHasta6Meses then horasTotales ≤ 180
    else horasTotales ≤ 240

/-- Art. 388–392 COIP: multa en puntos porcentuales de SBU para contravenciones de tránsito 3.ª a 7.ª clase. -/
def multaContravencionTransitoPctSBU (clase : Nat) : Eval5D Nat :=
  match clase with
  | 3 => .determinado 40
  | 4 => .determinado 30
  | 5 => .determinado 15
  | 6 => .determinado 10
  | 7 => .determinado 5
  | _ => .entradaInvalida "clase fuera de arts. 388–392 COIP (3.ª a 7.ª)"

/-- Resultado exacto del art. 380 COIP (inaplicable si ≤ 2 SBU; o multa racional exacta en SBU). -/
inductive MultaArt380COIP where
  | noAplicaArt380
  | multaSbu (monto : Q5D)
  deriving DecidableEq, Repr

/-- Art. 380 COIP: daños materiales en accidente de tránsito:
    - `≤ 2` SBU: `.noAplicaArt380`;
    - `(2, 6]` SBU: 2 SBU (5 SBU si licencia suspendida);
    - `> 6` SBU con solo daños materiales: 4 SBU (7 SBU si licencia suspendida); si concurren otros daños → L4;
    - Embriaguez o sustancias: incremento exacto de `+1/3` (`× 4/3` en `Q5D`). -/
def multaDaniosMaterialesArt380COIP
    (costoCentiSbu : Nat) (soloDaniosMateriales licenciaSuspendida embriaguezOSustancias : Bool) : Eval5D MultaArt380COIP :=
  if costoCentiSbu ≤ 200 then
    .determinado .noAplicaArt380
  else if costoCentiSbu ≤ 600 then
    let base : Nat := if licenciaSuspendida then 5 else 2
    let q : Q5D := if embriaguezOSustancias
      then {{ num := base * 4, den := 3, denPos := by decide }}
      else {{ num := base, den := 1, denPos := by decide }}
    .determinado (.multaSbu q)
  else if !soloDaniosMateriales then
    .indeterminadoL4 "costo > 6 SBU con daños adicionales a los materiales: aplican tipos de lesiones/muerte (art. 380 COIP)"
  else
    let base : Nat := if licenciaSuspendida then 7 else 4
    let q : Q5D := if embriaguezOSustancias
      then {{ num := base * 4, den := 3, denPos := by decide }}
      else {{ num := base, den := 1, denPos := by decide }}
    .determinado (.multaSbu q)

/-- Art. 430-2 COIP: compensación económica por recuperación de activos ilícitos (10 % a 20 %,
    sentencia ejecutoriada, no partícipe y aporte probatorio que permite recuperación efectiva). -/
def compensacionRecuperacionValidaArt430_2COIP
    (pctOfrecido : Nat) (sentenciaEjecutoriada participoEnDelito aporteProbatorioConRecuperacionEfectiva : Bool) : Bool :=
  sentenciaEjecutoriada && !participoEnDelito && aporteProbatorioConRecuperacionEfectiva &&
    10 ≤ pctOfrecido && pctOfrecido ≤ 20

/-- Art. 493 COIP: piso de pena propuesta en cooperación eficaz (≥ 20 % del mínimo; ≥ 10 % en alta
    relevancia y cúpula), condicionado al cumplimiento de obligaciones del acuerdo de cooperación. -/
def penaCooperacionValidaArt493COIP
    (penaPropuestaMeses minimoLegalMeses : Nat) (altaRelevanciaYCupula cumpleAcuerdoCooperacion : Bool) : Eval5D Bool :=
  if minimoLegalMeses = 0 then
    .entradaInvalida "mínimo legal debe ser positivo"
  else if !cumpleAcuerdoCooperacion then
    .determinado false
  else if altaRelevanciaYCupula then
    .determinado (penaPropuestaMeses * 10 ≥ minimoLegalMeses)
  else
    .determinado (penaPropuestaMeses * 5 ≥ minimoLegalMeses)

/-- Situación obstétrica explícita para evitar falsos positivos en `COIP art. 537 num. 1`. -/
inductive EstadoObstetricoArt537COIP where
  | noAplica
  | embarazada
  | posparto (diasPosparto : Nat) (hijoEnfermedadEspecial : Bool)
  deriving DecidableEq, Repr

/-- Art. 537 COIP: sustitución de prisión preventiva. Cubre embarazo/90d posparto (extensión
    facultativa 91–180d por enfermedad del recién nacido → `.indeterminadoL4`), > 65 años,
    enfermedad terminal/catastrófica o discapacidad severa, miembro de fuerza pública en deber legal,
    y restricción expresa de no sustituir en el domicilio de la víctima cuando aplica prohibición. -/
def sustitucionPrisionArt537COIP
    (edadAnios : Nat) (obstetrico : EstadoObstetricoArt537COIP)
    (enfermedadTerminalODiscapacidadSevera miembroSeguridadDeberLegal domicilioVictimaProhibido : Bool) : Eval5D Bool :=
  if domicilioVictimaProhibido then
    .determinado false
  else if edadAnios > 65 || enfermedadTerminalODiscapacidadSevera || miembroSeguridadDeberLegal then
    .determinado true
  else
    match obstetrico with
    | .noAplica => .determinado false
    | .embarazada => .determinado true
    | .posparto d enf =>
        if d ≤ 90 then .determinado true
        else if enf && d ≤ 180 then
          .indeterminadoL4 "extensión facultativa hasta 90 días adicionales por enfermedad del recién nacido (art. 537 num. 1 COIP)"
        else .determinado false

/-- Art. 703 COIP: distribución simultánea del producto neto del trabajo penitenciario (deducido
    aporte al IESS y salvas excepciones legales: 10 % + 35 % + 25 % + 30 % = 100 %). -/
def repartoTrabajoPenitenciarioArt703COIP : List Nat := [10, 35, 25, 30]

/-- Clasificación de faltas disciplinarias penitenciarias (arts. 722, 723 y 725-1 COIP). -/
inductive ClaseFaltaArt725_1COIP where
  | leve
  | grave
  | gravisima
  deriving DecidableEq, Repr

/-- Art. 722, 723 y 725-1 COIP: valida la duración sancionatoria por clase de falta y reincidencia
    dentro de 180 días (leve ≤ 30d; grave / reincidencia de leve → mes subsiguiente L4; gravísima o
    reincidencia de grave → máxima seguridad ≤ 365/366 días según año bisiesto). Nunca ignora `diasSancion`. -/
def sancionDisciplinariaValidaArt725_1COIP
    (clase : ClaseFaltaArt725_1COIP) (diasSancion diasDesdeFaltaPrevia : Nat)
    (esReincidencia esAnioBisiesto : Bool) : Eval5D Bool :=
  let maxAnio := if esAnioBisiesto then 366 else 365
  if esReincidencia && diasDesdeFaltaPrevia > 180 then
    .entradaInvalida "reincidencia disciplinaria requiere falta previa dentro de 180 días (art. 725-1 COIP)"
  else
    match clase with
    | .gravisima => .determinado (diasSancion ≤ maxAnio)
    | .grave =>
        if esReincidencia then .determinado (diasSancion ≤ maxAnio)
        else .indeterminadoL4 "falta grave: restricción de visitas durante el mes subsiguiente (duración de mes calendario, art. 725-1 COIP)"
    | .leve =>
        if esReincidencia then
          .indeterminadoL4 "reincidencia de falta leve en 180d escala a sanción de falta grave (mes subsiguiente, art. 725-1 COIP)"
        else .determinado (diasSancion ≤ 30)

/-- Art. 74, 558, 631, 646 y 653 COIP: indulto presidencial es facultad evaluativa discrecional
    (`.indeterminadoL4`); ante solicitud previa negada exige al menos 1 año adicional y conducta ejemplar. -/
def evaluarIndultoArt74COIP
    (sentenciaEjecutoriada privadoLibertad buenaConducta solicitudPreviaNegada anioAdicionalYConductaEjemplar : Bool) : Eval5D Bool :=
  if !sentenciaEjecutoriada || !privadoLibertad || !buenaConducta then
    .determinado false
  else if solicitudPreviaNegada && !anioAdicionalYConductaEjemplar then
    .determinado false
  else
    .indeterminadoL4 "procedencia del indulto sujeta a evaluación discrecional presidencial (art. 74 COIP)"

/-- Teorema universal: sin imputación acreditada bajo art. 49 COIP, el art. 258 nunca impone tramo sancionatorio. -/
theorem f5d_coip_art258_sin_imputacion_art49_no_aplica :
    ∀ (minM maxM : Nat) (an : Bool), 0 < maxM → minM ≤ maxM →
      sancionPersonaJuridicaArt258COIP minM maxM false an = .determinado .noAplicaSinImputacionArt49 := by
  intro minM maxM an hpos hle
  unfold sancionPersonaJuridicaArt258COIP
  have h1 : ¬(minM > maxM) := Nat.not_lt.mpr hle
  have h2 : maxM ≠ 0 := Nat.ne_of_gt hpos
  simp [h1, h2]

/-- Teorema universal: una persona ≤ 65 años sin causal obstétrica, médica ni de seguridad nunca obtiene sustitución art. 537. -/
theorem f5d_coip_art537_sin_causal_siempre_falso :
    ∀ (edad : Nat) (domProh : Bool), edad ≤ 65 →
      sustitucionPrisionArt537COIP edad .noAplica false false domProh = .determinado false := by
  intro edad domProh hedad
  unfold sustitucionPrisionArt537COIP
  have hnot : ¬(edad > 65) := Nat.not_lt.mpr hedad
  cases domProh <;> simp [hnot]

/-- Fronteras COIP ampliadas (arts. 63, 74, 258, 380, 388–392, 430-2, 493, 537, 703, 725-1). -/
theorem f5d_coip_fronteras_ampliadas :
    sancionPersonaJuridicaArt258COIP 12 36 true true = .determinado .tramo1_100a300SBU_clausuraTemp ∧
    sancionPersonaJuridicaArt258COIP 36 60 true true = .determinado .tramo2_200a500SBU_clausuraTemp ∧
    sancionPersonaJuridicaArt258COIP 156 192 true true = .determinado .tramo3_500a1000SBU_clausuraDef ∧
    sancionPersonaJuridicaArt258COIP 6 12 true true =
      .indeterminadoL4 "rango fuera de los tres tramos literales del art. 258 COIP (laguna potencial condicionada D5D_11)" ∧
    servicioComunitarioValidoArt63COIP 120 3 15 true false = true ∧
    servicioComunitarioValidoArt63COIP 120 4 15 true false = false ∧
    servicioComunitarioValidoArt63COIP 120 3 14 true false = false ∧
    servicioComunitarioValidoArt63COIP 180 3 15 false true = true ∧
    servicioComunitarioValidoArt63COIP 240 3 15 false false = true ∧
    multaContravencionTransitoPctSBU 3 = .determinado 40 ∧
    multaContravencionTransitoPctSBU 7 = .determinado 5 ∧
    multaDaniosMaterialesArt380COIP 200 true false false = .determinado .noAplicaArt380 ∧
    multaDaniosMaterialesArt380COIP 201 true false false = .determinado (.multaSbu {{ num := 2, den := 1 }}) ∧
    multaDaniosMaterialesArt380COIP 600 true true true = .determinado (.multaSbu {{ num := 20, den := 3 }}) ∧
    multaDaniosMaterialesArt380COIP 601 true true false = .determinado (.multaSbu {{ num := 7, den := 1 }}) ∧
    compensacionRecuperacionValidaArt430_2COIP 15 true false true = true ∧
    compensacionRecuperacionValidaArt430_2COIP 15 true false false = false ∧
    penaCooperacionValidaArt493COIP 12 60 false true = .determinado true ∧
    penaCooperacionValidaArt493COIP 11 60 false true = .determinado false ∧
    penaCooperacionValidaArt493COIP 12 60 false false = .determinado false ∧
    penaCooperacionValidaArt493COIP 6 60 true true = .determinado true ∧
    sustitucionPrisionArt537COIP 30 .noAplica false false false = .determinado false ∧
    sustitucionPrisionArt537COIP 66 .noAplica false false false = .determinado true ∧
    sustitucionPrisionArt537COIP 30 (.posparto 90 false) false false false = .determinado true ∧
    sustitucionPrisionArt537COIP 30 (.posparto 120 true) false false false =
      .indeterminadoL4 "extensión facultativa hasta 90 días adicionales por enfermedad del recién nacido (art. 537 num. 1 COIP)" ∧
    sustitucionPrisionArt537COIP 70 .noAplica false false true = .determinado false ∧
    repartoTrabajoPenitenciarioArt703COIP.foldl (· + ·) 0 = 100 ∧
    sancionDisciplinariaValidaArt725_1COIP .leve 30 0 false false = .determinado true ∧
    sancionDisciplinariaValidaArt725_1COIP .grave 10000 20 true false = .determinado false ∧
    sancionDisciplinariaValidaArt725_1COIP .gravisima 366 0 false true = .determinado true ∧
    evaluarIndultoArt74COIP true true true true false = .determinado false ∧
    evaluarIndultoArt74COIP true true true false false =
      .indeterminadoL4 "procedencia del indulto sujeta a evaluación discrecional presidencial (art. 74 COIP)" := by
  decide +kernel

/-- Certifica en kernel que las 26 nuevas anclas del COIP son `.vigente`, sin duplicados y con 0 solape frente a A1–A6 y 4C. -/
theorem f5d_coip_anclas_vigentes_y_disjuntas :
    anclasNuevas5D_coip.length = 26 ∧
    todasAnclasVigentesEn5D {spec["norma_lean"]} anclasNuevas5D_coip = true ∧
    sinDuplicadosStr5D (anclasNuevas5D_coip.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_coip.map Prod.fst) {spec["prev_a1a6_def"]} = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_coip.map Prod.fst) ({spec["prev_4c_def"]}.map Prod.fst) = true := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
"""


def gen_cogep_amp(huella: str, huella420: str, spec: dict, idx_map: dict[str, tuple[int, dict]]) -> str:
    anclas_lean = lean_anclas_list(spec["anclas"], idx_map)
    return _hdr(huella, huella420) + f"""
import LeyesEc.Fase5.CodigosAmpliado.Base5D

/-!
# LeyesEc.Fase5.CodigosAmpliado.CogepAmp — Ampliación profunda COGEP (26 anclas nuevas)

Modela capítulos ejecutables restantes del COGEP diferenciando explícitamente unidades procesales
(días hábiles conforme arts. 73 y 78 COGEP vs. horas), separando regularidad de citación por
boletas e inicio del término para contestar por prensa (arts. 55–56), tipificando modificaciones de
términos (arts. 75–76), separando calificación oportuna (art. 146) de admisibilidad (art. 147), y
completando requisitos de allanamiento (arts. 241–242), oposición ejecutiva (arts. 372–373) e
insolvencia (art. 416), con 0 solape frente a A1–A6 (19) y 4C (25).
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4

/-- Las 26 nuevas anclas `.vigente` del COGEP en Fase 5D. -/
def anclasNuevas5D_cogep : List (String × Nat) := {anclas_lean}

/-- Art. 55 COGEP: regularidad de la citación por boletas (al menos 3 boletas en días distintos y seguidos). -/
def citacionBoletasRegularArt55COGEP (boletas : Nat) (diasDistintosYSeguidos : Bool) : Bool :=
  boletas ≥ 3 && diasDistintosYSeguidos

/-- Art. 56 COGEP: inicio del término para contestar tras citación por prensa (3 publicaciones en
    fechas distintas + transcurso de 20 días hábiles desde la última publicación). -/
def terminoContestarIniciadoPrensaArt56COGEP (publicacionesDistintas diasHabilesDesdeUltima : Nat) : Bool :=
  publicacionesDistintas ≥ 3 && diasHabilesDesdeUltima ≥ 20

/-- Art. 65 y 127 COGEP: notificación de providencias (≤ 24 horas) y convocatoria de audiencia preventiva (≤ 48 horas). -/
def oportunidadNotificacionYPreventivaCOGEP (esProvidenciaPreventiva : Bool) (horasTranscurridas : Nat) : Bool :=
  if esProvidenciaPreventiva then horasTranscurridas ≤ 48 else horasTranscurridas ≤ 24

/-- Modalidad de alteración de un término procesal (arts. 75–76 COGEP). -/
inductive TipoModificacionTerminoArt76COGEP where
  | abreviacion
  | renuncia
  | ampliacion
  | suspension
  deriving DecidableEq, Repr

/-- Art. 75, 76 y 77 COGEP: el término legal es irrenunciable/improrrogable (solo admite suspensión
    por causa legal como fuerza mayor, enfermedad grave, calamidad doméstica o mediación tributaria);
    en término judicial común, la abreviación o renuncia requiere acuerdo de partes y aprobación judicial. -/
def modificacionTerminoPermitidaArt75_76COGEP
    (esTerminoLegal esComun acuerdoTodasPartes aprobacionJuez causaSuspensionLegal : Bool)
    (tipo : TipoModificacionTerminoArt76COGEP) : Bool :=
  match tipo with
  | .suspension => causaSuspensionLegal
  | .abreviacion | .renuncia =>
      if esTerminoLegal then false
      else if esComun then acuerdoTodasPartes && aprobacionJuez
      else acuerdoTodasPartes
  | .ampliacion =>
      if esTerminoLegal then false
      else acuerdoTodasPartes

/-- Art. 79 y 82 COGEP: suspensión justificada de audiencia (≤ 2 días hábiles por absoluta necesidad;
    ≤ 10 días hábiles por caso fortuito o fuerza mayor). -/
def suspensionAudienciaValidaArt82COGEP
    (diasHabilesSuspension : Nat) (porCasoFortuitoOFuerzaMayor conCausaLegalJustificada : Bool) : Bool :=
  conCausaLegalJustificada &&
    if porCasoFortuitoOFuerzaMayor then diasHabilesSuspension ≤ 10 else diasHabilesSuspension ≤ 2

/-- Art. 146 COGEP: oportunidad del examen/calificación de demanda (≤ 5 días hábiles), independiente
    del resultado de admisión o inadmisión. -/
def calificacionEnTerminoArt146COGEP (diasHabilesCalificacion : Nat) : Bool :=
  diasHabilesCalificacion ≤ 5

/-- Art. 147, 148 y 151 COGEP: causales objetivas de admisibilidad (competencia y acumulación válida). -/
def demandaAdmisibleArt147COGEP (competente acumulacionValida : Bool) : Bool :=
  competente && acumulacionValida

/-- Art. 240 y 241 COGEP (con remisión a art. 242): allanamiento antes de sentencia sobre derechos
    disponibles, sin causal de ineficacia del art. 242, y con concurrencia de todos si obligación indivisible. -/
def allanamientoAdmisibleArt241COGEP
    (antesDeSentencia esDerechoIndisponible esObligacionIndivisible concurrenTodos sinCausalIneficaciaArt242 : Bool) : Bool :=
  antesDeSentencia && !esDerechoIndisponible && sinCausalIneficaciaArt242 &&
    (!esObligacionIndivisible || concurrenTodos)

/-- Art. 125, 227, 267, 269, 355, 372 y 373 COGEP: oposición al mandamiento de ejecución en término
    de 5 días hábiles por causal taxativa producida con posterioridad a la ejecutoria/exigibilidad y
    debidamente justificada con prueba. -/
def oposicionEjecucionAdmisibleArt372_373COGEP
    (diasHabilesTermino : Nat) (causalTaxativaArt373 causalPosteriorAEjecutoria conJustificacionProbatoria : Bool) : Bool :=
  diasHabilesTermino ≤ 5 && causalTaxativaArt373 && causalPosteriorAEjecutoria && conJustificacionProbatoria

/-- Art. 389, 395, 414 y 416 COGEP: presunción de insolvencia si no paga ni dimite bienes hábiles,
    no litigiosos y suficientes para el embargo. -/
def presumeInsolvenciaArt416COGEP (pagoEfectuado dimitioBienesHabilesYSuficientes : Bool) : Bool :=
  !pagoEfectuado && !dimitioBienesHabilesYSuficientes

/-- Art. 267 y 269 COGEP: admisibilidad de fondo del recurso de casación corresponde a la CNJ (`.indeterminadoL4`). -/
def evaluarFondoCasacionArt269COGEP (dentroDeTerminoHabil : Bool) : Eval5D Bool :=
  if !dentroDeTerminoHabil then
    .determinado false
  else
    .indeterminadoL4 "calificación de fondo del recurso de casación compete a la Corte Nacional de Justicia (art. 269 COGEP)"

/-- Teorema universal: ningún término legal (art. 75 COGEP) puede abreviarse, renunciarse ni ampliarse por acuerdo de partes. -/
theorem f5d_cogep_art75_termino_legal_improrrogable :
    ∀ (c a j s : Bool),
      modificacionTerminoPermitidaArt75_76COGEP true c a j s .abreviacion = false ∧
      modificacionTerminoPermitidaArt75_76COGEP true c a j s .renuncia = false ∧
      modificacionTerminoPermitidaArt75_76COGEP true c a j s .ampliacion = false := by
  intro c a j s
  exact ⟨rfl, rfl, rfl⟩

/-- Teorema universal: la suspensión de audiencia por absoluta necesidad > 2 días hábiles siempre es inválida (art. 82 num. 1). -/
theorem f5d_cogep_art82_suspension_necesidad_max_2d :
    ∀ (d : Nat) (just : Bool), d > 2 → suspensionAudienciaValidaArt82COGEP d false just = false := by
  intro d just hd
  unfold suspensionAudienciaValidaArt82COGEP
  cases just <;> simp [Nat.not_le.mpr hd]

/-- Fronteras COGEP ampliadas (arts. 55–56, 65, 75–76, 82, 127, 146–147, 241, 269, 372–373, 416). -/
theorem f5d_cogep_fronteras_ampliadas :
    citacionBoletasRegularArt55COGEP 3 true = true ∧
    citacionBoletasRegularArt55COGEP 3 false = false ∧
    terminoContestarIniciadoPrensaArt56COGEP 3 20 = true ∧
    terminoContestarIniciadoPrensaArt56COGEP 3 19 = false ∧
    oportunidadNotificacionYPreventivaCOGEP false 24 = true ∧
    oportunidadNotificacionYPreventivaCOGEP true 48 = true ∧
    oportunidadNotificacionYPreventivaCOGEP true 49 = false ∧
    modificacionTerminoPermitidaArt75_76COGEP false true true true false .abreviacion = true ∧
    modificacionTerminoPermitidaArt75_76COGEP false true true false false .abreviacion = false ∧
    modificacionTerminoPermitidaArt75_76COGEP true false false false true .suspension = true ∧
    suspensionAudienciaValidaArt82COGEP 2 false true = true ∧
    suspensionAudienciaValidaArt82COGEP 10 true true = true ∧
    suspensionAudienciaValidaArt82COGEP 11 true true = false ∧
    calificacionEnTerminoArt146COGEP 5 = true ∧
    calificacionEnTerminoArt146COGEP 6 = false ∧
    demandaAdmisibleArt147COGEP true true = true ∧
    demandaAdmisibleArt147COGEP false true = false ∧
    allanamientoAdmisibleArt241COGEP true false true true true = true ∧
    allanamientoAdmisibleArt241COGEP true false true false true = false ∧
    oposicionEjecucionAdmisibleArt372_373COGEP 5 true true true = true ∧
    oposicionEjecucionAdmisibleArt372_373COGEP 5 true false true = false ∧
    presumeInsolvenciaArt416COGEP false false = true ∧
    evaluarFondoCasacionArt269COGEP true =
      .indeterminadoL4 "calificación de fondo del recurso de casación compete a la Corte Nacional de Justicia (art. 269 COGEP)" := by
  decide +kernel

/-- Certifica en kernel que las 26 nuevas anclas del COGEP son `.vigente`, sin duplicados y con 0 solape frente a A1–A6 y 4C. -/
theorem f5d_cogep_anclas_vigentes_y_disjuntas :
    anclasNuevas5D_cogep.length = 26 ∧
    todasAnclasVigentesEn5D {spec["norma_lean"]} anclasNuevas5D_cogep = true ∧
    sinDuplicadosStr5D (anclasNuevas5D_cogep.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_cogep.map Prod.fst) {spec["prev_a1a6_def"]} = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_cogep.map Prod.fst) ({spec["prev_4c_def"]}.map Prod.fst) = true := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
"""


def gen_cootad_amp(huella: str, huella420: str, spec: dict, idx_map: dict[str, tuple[int, dict]]) -> str:
    anclas_lean = lean_anclas_list(spec["anclas"], idx_map)
    return _hdr(huella, huella420) + f"""
import LeyesEc.Fase5.CodigosAmpliado.Base5D

/-!
# LeyesEc.Fase5.CodigosAmpliado.CootadAmp — Ampliación profunda COOTAD (26 anclas nuevas)

Modela capítulos ejecutables restantes del COOTAD (primer dictamen CCE 45d, estimación trienal de
ingresos con incrementos no negativos, prohibición de disminuir partidas en suplementos, topes y
prohibiciones expresas de remuneraciones y dietas del art. 358 por dignatario con disponibilidad
presupuestaria, requisitos reglados + avalúo L4 en expropiaciones, catastros bienales y prorrateo
global de repavimentación 40% + 60% = 100%), con 0 solape frente a A1–A6 (13) y 4C (23).
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4

/-- Las 26 nuevas anclas `.vigente` del COOTAD en Fase 5D. -/
def anclasNuevas5D_cootad : List (String × Nat) := {anclas_lean}

/-- Art. 16, 78 y 80 COOTAD: primer dictamen de constitucionalidad del estatuto (≤ 45 días; vencido sin
    pronunciamiento → silencio favorable; no cubre la segunda revisión de 10 días para modificaciones). -/
def dictamenFavorablePorSilencioArt78COOTAD (diasTranscurridos : Nat) (emitioDictamen : Bool) : Bool :=
  !emitioDictamen && diasTranscurridos > 45

/-- Art. 236, 250 y 255 COOTAD: base de estimación de ingresos con promedio exacto `Q5D` de incrementos
    no negativos de los últimos 3 años + recaudación año anterior (variaciones negativas fuera de `Nat`). -/
def baseEstimacionIngresosArt236COOTAD (recAnterior inc1 inc2 inc3 : Nat) : Q5D :=
  {{ num := 3 * recAnterior + inc1 + inc2 + inc3, den := 3, denPos := by decide }}

/-- Art. 259 COOTAD: comprueba únicamente la restricción negativa expresa de que un suplemento de
    crédito no disminuya partidas presupuestarias existentes. -/
def suplementoNoDisminuyePartidasArt259COOTAD (disminuyePartidasExistentes : Bool) : Bool :=
  !disminuyePartidasExistentes

/-- Dignatario GAD tipificado para remuneraciones y dietas bajo el art. 358 COOTAD. -/
inductive DignatarioArt358COOTAD where
  | legisladorGadGeneral
  | vocalParroquialRural
  | viceprefecto
  | alcaldeEnConsejoProvincial
  | presidenteParroquialEnConsejoProvincial
  deriving DecidableEq, Repr

/-- Art. 358 COOTAD: remuneración mensual respecto del ejecutivo sujeta irrestrictamente a
    disponibilidad de recursos (≤ 50 % legislador GAD, ≤ 40 % vocal parroquial rural, = 80 %
    viceprefecto y no inferior al funcionario mejor remunerado del gobierno provincial). -/
def remuneracionValidaArt358COOTAD
    (tipo : DignatarioArt358COOTAD) (remunDignatario remunEjecutivo : Nat)
    (disponibilidadRecursos noInferiorAFuncionarioMasAlto : Bool) : Eval5D Bool :=
  if remunEjecutivo = 0 then
    .entradaInvalida "remuneración del ejecutivo debe ser positiva"
  else if !disponibilidadRecursos then
    .determinado false
  else
    match tipo with
    | .legisladorGadGeneral => .determinado (remunDignatario * 100 ≤ remunEjecutivo * 50)
    | .vocalParroquialRural => .determinado (remunDignatario * 100 ≤ remunEjecutivo * 40)
    | .viceprefecto =>
        .determinado (remunDignatario * 100 = remunEjecutivo * 80 && noInferiorAFuncionarioMasAlto)
    | .alcaldeEnConsejoProvincial | .presidenteParroquialEnConsejoProvincial =>
        .indeterminadoL4 "alcaldes y presidentes parroquiales perciben la remuneración de su propio GAD (art. 358 COOTAD)"

/-- Art. 358 COOTAD: dietas mensuales sujetas a disponibilidad presupuestaria. Prohibición expresa
    de percibir dietas para viceprefectos y alcaldes/delegados en consejo provincial; topes ≤ 50 %
    remuneración mensual propia (general) y ≤ 10 % prefecto (presidentes parroquiales). -/
def dietasMensualesValidasArt358COOTAD
    (tipo : DignatarioArt358COOTAD) (dietasMensuales baseMensual : Nat) (disponibilidadRecursos : Bool) : Bool :=
  if !disponibilidadRecursos then
    false
  else
    match tipo with
    | .viceprefecto | .alcaldeEnConsejoProvincial => dietasMensuales = 0
    | .presidenteParroquialEnConsejoProvincial => dietasMensuales * 100 ≤ baseMensual * 10
    | .legisladorGadGeneral | .vocalParroquialRural => dietasMensuales * 100 ≤ baseMensual * 50

/-- Art. 496 y 505 COOTAD: actualización catastral obligatoria cada bienio (≤ 2 años). -/
def catastroActualizadoArt496COOTAD (aniosDesdeUltimaActualizacion : Nat) : Bool :=
  aniosDesdeUltimaActualizacion ≤ 2

/-- Art. 577, 580 y 581 COOTAD: distribución porcentual global de repavimentación urbana (40 % frente
    + 60 % avalúo = 100 %; sin perjuicio de reglas específicas de prorrateo para esquinas/varios frentes). -/
def repartoRepavimentacionArt580COOTAD : List Nat := [40, 60]

/-- Art. 193–195, 200, 218, 316–317, 325, 335, 424, 446–447 y 530 COOTAD: valida requisitos reglados
    de la declaratoria expropiatoria (motivación, individualización, fines de destino e informes/
    certificaciones) y se abstiene en `.indeterminadoL4` sobre el avalúo técnico de justa indemnización. -/
def evaluarExpropiacionArt446_447COOTAD
    (tieneDeclaratoriaMotivada tieneIndividualizacion constanFinesDestino adjuntaInformesYCertificaciones : Bool) : Eval5D Bool :=
  if !tieneDeclaratoriaMotivada || !tieneIndividualizacion || !constanFinesDestino || !adjuntaInformesYCertificaciones then
    .determinado false
  else
    .indeterminadoL4 "justa valoración e indemnización expropiatoria dependen de avalúo técnico catastral (arts. 446–447 COOTAD)"

/-- Teorema universal: la suma de porcentajes globales de repavimentación art. 580 es exactamente 100 %. -/
theorem f5d_cootad_art580_reparto_exacto_100 :
    repartoRepavimentacionArt580COOTAD.foldl (· + ·) 0 = 100 := by
  decide +kernel

/-- Teorema universal: si un vocal parroquial rural supera el 40 % del ejecutivo (> 40 %), siempre incumple el art. 358 COOTAD. -/
theorem f5d_cootad_art358_vocal_parroquial_techo_40 :
    ∀ (rem ej : Nat) (disp nf : Bool), ej > 0 → rem * 100 > ej * 40 →
      remuneracionValidaArt358COOTAD .vocalParroquialRural rem ej disp nf = .determinado false := by
  intro rem ej disp nf hej hgt
  unfold remuneracionValidaArt358COOTAD
  have hne : ej ≠ 0 := Nat.ne_of_gt hej
  have hnot : ¬(rem * 100 ≤ ej * 40) := Nat.not_le.mpr hgt
  cases disp <;> simp [hne, hnot]

/-- Teorema universal: viceprefectos y alcaldes en consejo provincial nunca pueden percibir dietas positivas (art. 358 COOTAD). -/
theorem f5d_cootad_art358_prohibicion_dietas_viceprefecto_alcalde :
    ∀ (d base : Nat) (disp : Bool), d > 0 →
      dietasMensualesValidasArt358COOTAD .viceprefecto d base disp = false ∧
      dietasMensualesValidasArt358COOTAD .alcaldeEnConsejoProvincial d base disp = false := by
  intro d base disp hd
  have hne : d ≠ 0 := Nat.ne_of_gt hd
  unfold dietasMensualesValidasArt358COOTAD
  cases disp <;> simp [hne]

/-- Fronteras COOTAD ampliadas (arts. 78, 236, 259, 358, 446–447, 496, 580). -/
theorem f5d_cootad_fronteras_ampliadas :
    dictamenFavorablePorSilencioArt78COOTAD 45 false = false ∧
    dictamenFavorablePorSilencioArt78COOTAD 46 false = true ∧
    Q5D.equiv (baseEstimacionIngresosArt236COOTAD 100 3 6 9) {{ num := 106, den := 1 }} = true ∧
    suplementoNoDisminuyePartidasArt259COOTAD false = true ∧
    suplementoNoDisminuyePartidasArt259COOTAD true = false ∧
    remuneracionValidaArt358COOTAD .legisladorGadGeneral 2500 5000 true true = .determinado true ∧
    remuneracionValidaArt358COOTAD .legisladorGadGeneral 2500 5000 false true = .determinado false ∧
    remuneracionValidaArt358COOTAD .vocalParroquialRural 2000 5000 true true = .determinado true ∧
    remuneracionValidaArt358COOTAD .viceprefecto 4000 5000 true true = .determinado true ∧
    remuneracionValidaArt358COOTAD .viceprefecto 4000 5000 true false = .determinado false ∧
    dietasMensualesValidasArt358COOTAD .presidenteParroquialEnConsejoProvincial 500 5000 true = true ∧
    dietasMensualesValidasArt358COOTAD .presidenteParroquialEnConsejoProvincial 501 5000 true = false ∧
    dietasMensualesValidasArt358COOTAD .viceprefecto 1 5000 true = false ∧
    dietasMensualesValidasArt358COOTAD .alcaldeEnConsejoProvincial 1 5000 true = false ∧
    catastroActualizadoArt496COOTAD 2 = true ∧
    catastroActualizadoArt496COOTAD 3 = false ∧
    evaluarExpropiacionArt446_447COOTAD true true false true = .determinado false ∧
    evaluarExpropiacionArt446_447COOTAD true true true true =
      .indeterminadoL4 "justa valoración e indemnización expropiatoria dependen de avalúo técnico catastral (arts. 446–447 COOTAD)" := by
  decide +kernel

/-- Certifica en kernel que las 26 nuevas anclas del COOTAD son `.vigente`, sin duplicados y con 0 solape frente a A1–A6 y 4C. -/
theorem f5d_cootad_anclas_vigentes_y_disjuntas :
    anclasNuevas5D_cootad.length = 26 ∧
    todasAnclasVigentesEn5D {spec["norma_lean"]} anclasNuevas5D_cootad = true ∧
    sinDuplicadosStr5D (anclasNuevas5D_cootad.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_cootad.map Prod.fst) {spec["prev_a1a6_def"]} = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_cootad.map Prod.fst) ({spec["prev_4c_def"]}.map Prod.fst) = true := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
"""


def gen_comf_amp(huella: str, huella420: str, spec: dict, idx_map: dict[str, tuple[int, dict]], idx_l2_art7: int) -> str:
    anclas_lean = lean_anclas_list(spec["anclas"], idx_map)
    return _hdr(huella, huella420) + f"""
import LeyesEc.Fase5.CodigosAmpliado.Base5D

/-!
# LeyesEc.Fase5.CodigosAmpliado.ComfAmp — Ampliación profunda COMF (26 anclas nuevas + `CA01`–`CA03`)

Modela capítulos ejecutables restantes del COMF (Libros I y II) y certifica en el kernel de Lean 4
el estado `.derogado` del destino literal de **`CA01`**, **`CA02`** y **`CA03`**: los artículos
vigentes del Libro II (Ley de Mercado de Valores) `art-47`, `art-101` y `art-190` remiten a los
impedimentos y numerales (`1 al 5`, `8 y 9`) del `artículo 7 de esta Ley`
(`libro-ii-ley-de-mercado-de-valores-codif--art-7`), unidad en estado `.derogado` tras la supresión
expresa de `disposicion-reformatoria-decima-septima` num. 7 del COMF. La verificación de ausencia de
cláusula expresa de sustitución sobre las 1.116 unidades del COMF se ejecuta en vivo en el auditor
Z3/Python y se separa explícitamente de toda eventual integración analógica/sucesión interpretativa.
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4

/-- Las 26 nuevas anclas `.vigente` del COMF en Fase 5D. -/
def anclasNuevas5D_comf : List (String × Nat) := {anclas_lean}

/-- Índice exacto en `LeyesEc.Corpus.«codigo-organico-monetario-y-financiero»` de `libro-ii-ley-de-mercado-de-valores-codif--art-7` (`.derogado`). -/
def idxComfLibro2Art7Derogado : Nat := {idx_l2_art7}

/-- Estado de resolución literal de las remisiones de Libro II (arts. 47, 101 y 190) hacia `artículo 7 de esta Ley`. -/
inductive EstadoRemisionArt7LMV where
  | resueltaVigente
  | rotaDestinoDerogadoSinSustitucion
  deriving DecidableEq, Repr

/-- Función de dominio real para `CA01`–`CA03`: evalúa la resolubilidad literal de la remisión
    en función de la vigencia del destino en `LeyesEc.Corpus` y la existencia de cláusula expresa
    de sustitución normativa. -/
def resolverRemisionImpedimentosArt7LMV
    (destinoVigente tieneReglaSustitucion : Bool) : EstadoRemisionArt7LMV :=
  if destinoVigente || tieneReglaSustitucion then
    .resueltaVigente
  else
    .rotaDestinoDerogadoSinSustitucion

/-- Art. 7 Libro I COMF: conflicto de intereses patrimonial por titularidad `≥ max(1 % del capital suscrito
    y pagado, 1.000 SBU)` ("el que sea mayor": en base monetaria común USD equivale a superar ambos umbrales).
    Rechaza capital o SBU nulos y titularidad superior al capital total. -/
def conflictoInteresPatrimonialArt7COMF (valorTitularidadUsd capitalTotalUsd sbuUsd : Nat) : Eval5D Bool :=
  if capitalTotalUsd = 0 || sbuUsd = 0 || valorTitularidadUsd > capitalTotalUsd then
    .entradaInvalida "capital suscrito/pagado y SBU deben ser positivos y la titularidad no puede superar el capital"
  else
    .determinado (valorTitularidadUsd * 100 ≥ capitalTotalUsd && valorTitularidadUsd ≥ 1000 * sbuUsd)

/-- Art. 15 y 29 COMF: capital mínimo del BCE ≥ USD 100.000.000, rechazando capital pagado > autorizado. -/
def capitalBceValidoArt29COMF (capitalAutorizadoUsd capitalPagadoUsd : Nat) : Eval5D Bool :=
  if capitalPagadoUsd > capitalAutorizadoUsd then
    .entradaInvalida "capital pagado no puede superar el capital autorizado"
  else
    .determinado (capitalAutorizadoUsd ≥ 100000000 && capitalPagadoUsd ≥ 100000000)

/-- Art. 111 y 112 COMF: sanciones del BCE a sistemas auxiliares de pago (graves: ≤ 300 SBU; muy graves: [300, 1.000] SBU). -/
def multaSistemaAuxiliarValidaArt112COMF (esMuyGrave : Bool) (multaSbu : Nat) : Bool :=
  if esMuyGrave then 300 ≤ multaSbu && multaSbu ≤ 1000 else multaSbu ≤ 300

/-- Art. 272 COMF: multa fija de 35 SBU por divulgación de información sometida a sigilo o reserva. -/
def multaViolacionSigiloArt272COMF : Nat := 35

/-- Art. 349 lit. a) COMF: techo efectivo de contribución variable FSP para cualquier tasa básica
    racional `basica : Q5D` con `basica ≤ 7/1000`: `min(8/1000, 120 % × basica)`. -/
def techoContribucionVariableArt349COMF (basica : Q5D) : Eval5D Q5D :=
  let topeBasica : Q5D := {{ num := 7, den := 1000, denPos := by decide }}
  if !Q5D.le basica topeBasica then
    .entradaInvalida "contribución básica FSP no puede superar 0,7 % (7/1000)"
  else
    let topeAbs : Q5D := {{ num := 8, den := 1000, denPos := by decide }}
    let topeRel : Q5D := {{ num := basica.num * 12, den := basica.den * 10, denPos := Nat.mul_pos basica.denPos (by decide) }}
    .determinado (Q5D.min topeAbs topeRel)

/-- Art. 47 Libro II COMF: límite máximo 30 % de directores de bolsa vinculados a intermediarios del
    mercado de valores; rechaza directorio vacío o `vinculados > totalDirectores`. -/
def independenciaDirectorioBolsaArt47LMV (vinculados totalDirectores : Nat) : Eval5D Bool :=
  if totalDirectores = 0 || vinculados > totalDirectores then
    .entradaInvalida "directorio inválido: debe tener al menos un miembro y vinculados ≤ totalDirectores"
  else
    .determinado (vinculados * 100 ≤ totalDirectores * 30)

/-- Art. 91 Libro II COMF: separa aviso (≤ 2 días hábiles), plazo ordinario (60d colectivos / 15d
    administrados), extensión autorizada y número de prórrogas (1 prórroga de hasta 30d en colectivos;
    en administrados, si la duración cae en `(45, 60]` con prórroga autorizada ≤ 45d devuelve
    `.indeterminadoL4` por ambigüedad literal entre tope total vs. adicional). -/
def regularizacionFondoValidaArt91LMV
    (esColectivo : Bool) (diasHabilesAviso diasRegularizacion : Nat)
    (prorrogaDiasAutorizada : Option Nat) (numProrrogas : Nat) : Eval5D Bool :=
  if diasHabilesAviso > 2 then
    .determinado false
  else if esColectivo then
    match prorrogaDiasAutorizada with
    | none => .determinado (numProrrogas = 0 && diasRegularizacion ≤ 60)
    | some p => .determinado (numProrrogas = 1 && p ≤ 30 && diasRegularizacion ≤ 60 + p)
  else
    match prorrogaDiasAutorizada with
    | none => .determinado (numProrrogas = 0 && diasRegularizacion ≤ 15)
    | some p =>
        if numProrrogas ≠ 1 || p > 45 then
          .determinado false
        else if diasRegularizacion ≤ 45 then
          .determinado true
        else if diasRegularizacion ≤ 15 + p then
          .indeterminadoL4 "fondo administrado en (45, 15+prórroga] días depende de lectura acumulativa vs total del art. 91 Libro II COMF"
        else
          .determinado false

/-- Art. 58-innum-1, 130, 170–171, 202, 208, 242, 265, 285, 310, 322, 329, 332 y 367 COMF:
    graduación de sanciones art. 265 es discrecional (`.indeterminadoL4`). -/
def graduarSancionArt265COMF (existeInfraccion : Bool) : Eval5D Nat :=
  if !existeInfraccion then .determinado 0
  else .indeterminadoL4 "graduación de sanciones atiende gravedad, perjuicios, negligencia e intencionalidad (art. 265 COMF)"

/-- Teorema `CA01`–`CA03`: certifica en kernel el estado `.derogado` de `libro-ii-...--art-7` en
    `LeyesEc.Corpus` y el resultado de `resolverRemisionImpedimentosArt7LMV` bajo ausencia de
    sustitución normativa expresa (constatada sobre las 1.116 unidades del COMF en el auditor Z3). -/
theorem f5d_CA01_CA02_CA03_comf_libro2_art7_derogado :
    unidadDerogadaEn5D LeyesEc.Corpus.«codigo-organico-monetario-y-financiero» idxComfLibro2Art7Derogado
      "libro-ii-ley-de-mercado-de-valores-codif--art-7" = true ∧
    resolverRemisionImpedimentosArt7LMV false false = .rotaDestinoDerogadoSinSustitucion ∧
    resolverRemisionImpedimentosArt7LMV true false = .resueltaVigente ∧
    resolverRemisionImpedimentosArt7LMV false true = .resueltaVigente := by
  decide +kernel

/-- Teorema universal: la contribución variable FSP art. 349 nunca supera 0,8 % (`8/1000`) para
    NINGUNA tasa básica racional válida `basica : Q5D` con `basica ≤ 7/1000`. -/
theorem f5d_comf_art349_variable_le_8_por_mil :
    ∀ basica : Q5D, Q5D.le basica {{ num := 7, den := 1000, denPos := by decide }} = true →
      match techoContribucionVariableArt349COMF basica with
      | .determinado q => Q5D.le q {{ num := 8, den := 1000, denPos := by decide }} = true
      | _              => False := by
  intro basica hb
  unfold techoContribucionVariableArt349COMF
  simp only [hb, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
  exact f5d_q5d_min_le_left
    {{ num := 8, den := 1000, denPos := by decide }}
    {{ num := basica.num * 12, den := basica.den * 10, denPos := Nat.mul_pos basica.denPos (by decide) }}

/-- Fronteras COMF ampliadas (arts. 7, 29, 112, 265, 272, 349 y Libro II arts. 47, 91). -/
theorem f5d_comf_fronteras_ampliadas :
    conflictoInteresPatrimonialArt7COMF 460000 46000000 460 = .determinado true ∧
    conflictoInteresPatrimonialArt7COMF 230000 23000000 460 = .determinado false ∧
    conflictoInteresPatrimonialArt7COMF 460000 100000000 460 = .determinado false ∧
    conflictoInteresPatrimonialArt7COMF 101 100 460 =
      .entradaInvalida "capital suscrito/pagado y SBU deben ser positivos y la titularidad no puede superar el capital" ∧
    capitalBceValidoArt29COMF 100000000 100000000 = .determinado true ∧
    capitalBceValidoArt29COMF 100000000 100000001 =
      .entradaInvalida "capital pagado no puede superar el capital autorizado" ∧
    multaSistemaAuxiliarValidaArt112COMF false 300 = true ∧
    multaSistemaAuxiliarValidaArt112COMF false 301 = false ∧
    multaSistemaAuxiliarValidaArt112COMF true 300 = true ∧
    multaSistemaAuxiliarValidaArt112COMF true 1000 = true ∧
    multaViolacionSigiloArt272COMF = 35 ∧
    techoContribucionVariableArt349COMF {{ num := 7, den := 1000 }} = .determinado {{ num := 8, den := 1000, denPos := by decide }} ∧
    techoContribucionVariableArt349COMF {{ num := 65, den := 10000 }} = .determinado {{ num := 780, den := 100000, denPos := by decide }} ∧
    independenciaDirectorioBolsaArt47LMV 3 10 = .determinado true ∧
    independenciaDirectorioBolsaArt47LMV 4 10 = .determinado false ∧
    independenciaDirectorioBolsaArt47LMV 11 10 =
      .entradaInvalida "directorio inválido: debe tener al menos un miembro y vinculados ≤ totalDirectores" ∧
    regularizacionFondoValidaArt91LMV true 2 60 none 0 = .determinado true ∧
    regularizacionFondoValidaArt91LMV true 2 90 (some 30) 1 = .determinado true ∧
    regularizacionFondoValidaArt91LMV true 2 85 (some 20) 1 = .determinado false ∧
    regularizacionFondoValidaArt91LMV false 2 15 none 0 = .determinado true ∧
    regularizacionFondoValidaArt91LMV false 2 45 (some 45) 1 = .determinado true ∧
    regularizacionFondoValidaArt91LMV false 2 50 (some 45) 1 =
      .indeterminadoL4 "fondo administrado en (45, 15+prórroga] días depende de lectura acumulativa vs total del art. 91 Libro II COMF" ∧
    graduarSancionArt265COMF true =
      .indeterminadoL4 "graduación de sanciones atiende gravedad, perjuicios, negligencia e intencionalidad (art. 265 COMF)" := by
  decide +kernel

/-- Certifica en kernel que las 26 nuevas anclas del COMF son `.vigente`, sin duplicados y con 0 solape frente a A1–A6 y 4C. -/
theorem f5d_comf_anclas_vigentes_y_disjuntas :
    anclasNuevas5D_comf.length = 26 ∧
    todasAnclasVigentesEn5D {spec["norma_lean"]} anclasNuevas5D_comf = true ∧
    sinDuplicadosStr5D (anclasNuevas5D_comf.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_comf.map Prod.fst) {spec["prev_a1a6_def"]} = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_comf.map Prod.fst) ({spec["prev_4c_def"]}.map Prod.fst) = true := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
"""


def gen_lrti_amp(huella: str, huella420: str, spec: dict, idx_map: dict[str, tuple[int, dict]]) -> str:
    anclas_lean = lean_anclas_list(spec["anclas"], idx_map)
    return _hdr(huella, huella420) + f"""
import LeyesEc.Fase5.CodigosAmpliado.Base5D

/-!
# LeyesEc.Fase5.CodigosAmpliado.LrtiAmp — Ampliación profunda LRTI (26 anclas nuevas)

Modela capítulos ejecutables restantes de la LRTI: obligación contable con abstención L4 para
personas naturales ≤ USD 300.000 (art. 19), techo matemático y condiciones objetivas de reducción
por contrato de inversión (art. 37-3), anticipo voluntario 50 % con piso 0 explícito (art. 41),
CFC con beneficiario residente, participación agregada ≤ 100 % y tasas racionales `Q5D` (art. 51-1),
ICE margen mínimo 30 % y transferencia 24h (arts. 76, 89), clasificación RIMPE sobre ingresos brutos
netos legales (arts. 97-3, 97-4) y sanción art. 106 distinguiendo régimen general ≤ 10 RBU y régimen
especial IF/SFPS 100–500 RBU con plazo mínimo ≥ 10 días hábiles, con 0 solape frente a A1–A6 (9) y 4C (15).
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4

/-- Las 26 nuevas anclas `.vigente` de la LRTI en Fase 5D. -/
def anclasNuevas5D_lrti : List (String × Nat) := {anclas_lean}

/-- Art. 19 y 20 LRTI: todas las sociedades y las personas naturales con ingresos brutos > USD 300.000
    están obligadas a llevar contabilidad; para personas naturales ≤ USD 300.000 devuelve `.indeterminadoL4`
    porque pueden resultar obligadas por límites reglamentarios de capital o gastos anuales. -/
def obligadoContabilidadArt19LRTI (esSociedad : Bool) (ingresosBrutosUsd : Nat) : Eval5D Bool :=
  if esSociedad || ingresosBrutosUsd > 300000 then
    .determinado true
  else
    .indeterminadoL4 "persona natural con ingresos ≤ USD 300.000 puede estar obligada por límites reglamentarios de capital o gastos (art. 19 LRTI)"

/-- Art. 37-3 LRTI: evalúa el techo matemático (≤ 5 pp y acumulado ≤ inversión) junto con condiciones
    objetivas (contrato vigente, inversión nueva e ingresos atribuibles); los criterios reglamentarios
    de sustancia económica/transparencia no suministrados se abstienen en `.indeterminadoL4`. -/
def techoMatematicoReduccionInversionArt37_3LRTI
    (puntosReduccion reduccionAcumuladaUsd montoInversionUsd : Nat)
    (conContratoInversion esInversionNueva ingresosAtribuibles : Bool)
    (criteriosSustanciaReglamento : Option Bool) : Eval5D Bool :=
  if !conContratoInversion || !esInversionNueva || !ingresosAtribuibles ||
      puntosReduccion > 5 || reduccionAcumuladaUsd > montoInversionUsd then
    .determinado false
  else
    match criteriosSustanciaReglamento with
    | none => .indeterminadoL4 "elegibilidad final depende de criterios reglamentarios de sustancia económica y transparencia (art. 37-3 LRTI)"
    | some ok => .determinado ok

/-- Art. 41 LRTI: cálculo racional exacto del anticipo voluntario (`max(0, 50 % × IR causado anterior − retenciones)`).
    Nota de contrato: adopta piso 0 (no existe anticipo negativo a pagar) para expresar el monto exigible en `Q5D`. -/
def anticipoVoluntarioArt41LRTI (irCausadoAnteriorCtvs retencionesCtvs : Nat) : Q5D :=
  let mitadNum := irCausadoAnteriorCtvs
  let retDoble := 2 * retencionesCtvs
  if mitadNum ≤ retDoble then
    {{ num := 0, den := 2, denPos := by decide }}
  else
    {{ num := mitadNum - retDoble, den := 2, denPos := by decide }}

/-- Art. 51-1 LRTI: calificación de Compañía Foránea Controlada (entidad no residente, al menos un
    beneficiario final residente fiscal en Ecuador, participación individual o agregada de partes
    relacionadas `∈ [25, 100]` %, y tasa efectiva racional `< 60 %` de la tasa ecuatoriana o desconocida). -/
def esCompaniaForaneaControladaArt51_1LRTI
    (noResidenteEcuador tieneBeneficiarioResidenteEcuador : Bool)
    (participacionAgregadaPct : Nat)
    (tasaEfectivaExtranjera tasaEcuador : Q5D)
    (tasaExtranjeraDesconocida : Bool) : Eval5D Bool :=
  if participacionAgregadaPct > 100 then
    .entradaInvalida "participación agregada ordinaria no puede superar el 100 % (art. 51-1 LRTI)"
  else
    let menor60 := tasaEfectivaExtranjera.num * tasaEcuador.den * 100 < tasaEcuador.num * tasaEfectivaExtranjera.den * 60
    .determinado (noResidenteEcuador && tieneBeneficiarioResidenteEcuador &&
      participacionAgregadaPct ≥ 25 && (tasaExtranjeraDesconocida || menor60))

/-- Art. 67, 76, 83 y 89 LRTI: base ICE con margen mínimo 30 % (`130/100 × precio fabricante neto`). -/
def baseMinimaIceFabricanteArt76LRTI (precioFabricanteNetoCtvs : Nat) : Q5D :=
  {{ num := precioFabricanteNetoCtvs * 130, den := 100, denPos := by decide }}

/-- Art. 89 LRTI: transferencia oportuna de recaudación ICE a la CCUTN (≤ 24 horas). -/
def transferenciaIceOportunaArt89LRTI (horas : Nat) : Bool :=
  horas ≤ 24

/-- Categoría RIMPE según arts. 97-3 y 97-4 LRTI. -/
inductive CategoriaRimpeArt97_3LRTI where
  | negocioPopular
  | emprendedor
  | fueraDeRimpe
  deriving DecidableEq, Repr

/-- Art. 97-3 y 97-4 LRTI: clasificación RIMPE sobre ingresos brutos previamente depurados conforme
    al art. 97-3 (menos descuentos, devoluciones y sueldos afiliados al IESS en Negocios Populares). -/
def clasificarRimpeArt97_3LRTI
    (esPersonaNatural actividadExcluidaArt97_4 : Bool) (ingresosBrutosNetosArt97_3Usd : Nat) : CategoriaRimpeArt97_3LRTI :=
  if actividadExcluidaArt97_4 || ingresosBrutosNetosArt97_3Usd > 300000 then
    .fueraDeRimpe
  else if esPersonaNatural && ingresosBrutosNetosArt97_3Usd ≤ 20000 then
    .negocioPopular
  else
    .emprendedor

/-- Art. 23, 35, 39–40, 42–43, 48, 54, 61, 63, 69–70, 86 y 106 LRTI: sanción por falta de entrega de
    información tras requerimiento con plazo mínimo ≥ 10 días hábiles:
    - Régimen general: `[0, 10]` RBU (graduación reglamentaria → `.indeterminadoL4`; `> 10` → `false`);
    - Instituciones financieras SB y organizaciones SFPS SEPS: `[100, 500]` RBU por requerimiento
      (graduación concreta → `.indeterminadoL4`; fuera de `[100, 500]` → `false`). -/
def multaNoEntregaInfoArt106LRTI
    (esInstitucionFinancieraOSfps : Bool) (plazoConcedidoDiasHabiles multaRbu : Nat) : Eval5D Bool :=
  if plazoConcedidoDiasHabiles < 10 then
    .entradaInvalida "el requerimiento de información del art. 106 LRTI debe conceder al menos 10 días hábiles"
  else if esInstitucionFinancieraOSfps then
    if multaRbu < 100 || multaRbu > 500 then
      .determinado false
    else
      .indeterminadoL4 "graduación dentro de [100, 500] RBU para instituciones financieras/SFPS depende de criterios reglamentarios (art. 106 LRTI)"
  else if multaRbu > 10 then
    .determinado false
  else
    .indeterminadoL4 "graduación dentro de [0, 10] RBU según ingresos y capital se remite al Reglamento (art. 106 LRTI)"

/-- Teorema universal: ninguna persona jurídica (sociedad) puede ser clasificada como RIMPE Negocio Popular (art. 97-3). -/
theorem f5d_lrti_art97_3_sociedad_nunca_negocio_popular :
    ∀ (excl : Bool) (ing : Nat), clasificarRimpeArt97_3LRTI false excl ing ≠ .negocioPopular := by
  intro excl ing
  unfold clasificarRimpeArt97_3LRTI
  cases excl <;> simp
  split <;> simp

/-- Teorema universal: toda sociedad está siempre obligada a llevar contabilidad bajo art. 19 LRTI. -/
theorem f5d_lrti_art19_toda_sociedad_contabilidad :
    ∀ ing : Nat, obligadoContabilidadArt19LRTI true ing = .determinado true := by
  intro ing
  rfl

/-- Fronteras LRTI ampliadas (arts. 19, 37-3, 41, 51-1, 76, 89, 97-3, 106). -/
theorem f5d_lrti_fronteras_ampliadas :
    obligadoContabilidadArt19LRTI false 300001 = .determinado true ∧
    obligadoContabilidadArt19LRTI false 300000 =
      .indeterminadoL4 "persona natural con ingresos ≤ USD 300.000 puede estar obligada por límites reglamentarios de capital o gastos (art. 19 LRTI)" ∧
    techoMatematicoReduccionInversionArt37_3LRTI 5 100000 100000 true true true (some true) = .determinado true ∧
    techoMatematicoReduccionInversionArt37_3LRTI 6 100000 100000 true true true (some true) = .determinado false ∧
    techoMatematicoReduccionInversionArt37_3LRTI 5 100000 100000 true false true (some true) = .determinado false ∧
    Q5D.equiv (anticipoVoluntarioArt41LRTI 1000 300) {{ num := 200, den := 1 }} = true ∧
    esCompaniaForaneaControladaArt51_1LRTI true true 25 {{ num := 14, den := 100 }} {{ num := 25, den := 100 }} false = .determinado true ∧
    esCompaniaForaneaControladaArt51_1LRTI true true 25 {{ num := 15, den := 100 }} {{ num := 25, den := 100 }} false = .determinado false ∧
    esCompaniaForaneaControladaArt51_1LRTI true false 25 {{ num := 10, den := 100 }} {{ num := 25, den := 100 }} false = .determinado false ∧
    esCompaniaForaneaControladaArt51_1LRTI true true 101 {{ num := 10, den := 100 }} {{ num := 25, den := 100 }} false =
      .entradaInvalida "participación agregada ordinaria no puede superar el 100 % (art. 51-1 LRTI)" ∧
    Q5D.equiv (baseMinimaIceFabricanteArt76LRTI 1000) {{ num := 1300, den := 1 }} = true ∧
    transferenciaIceOportunaArt89LRTI 24 = true ∧
    transferenciaIceOportunaArt89LRTI 25 = false ∧
    clasificarRimpeArt97_3LRTI true false 20000 = .negocioPopular ∧
    clasificarRimpeArt97_3LRTI false false 20000 = .emprendedor ∧
    clasificarRimpeArt97_3LRTI true false 300000 = .emprendedor ∧
    clasificarRimpeArt97_3LRTI true false 300001 = .fueraDeRimpe ∧
    multaNoEntregaInfoArt106LRTI false 9 5 =
      .entradaInvalida "el requerimiento de información del art. 106 LRTI debe conceder al menos 10 días hábiles" ∧
    multaNoEntregaInfoArt106LRTI false 10 11 = .determinado false ∧
    multaNoEntregaInfoArt106LRTI true 10 250 =
      .indeterminadoL4 "graduación dentro de [100, 500] RBU para instituciones financieras/SFPS depende de criterios reglamentarios (art. 106 LRTI)" ∧
    multaNoEntregaInfoArt106LRTI true 10 501 = .determinado false := by
  decide +kernel

/-- Certifica en kernel que las 26 nuevas anclas de la LRTI son `.vigente`, sin duplicados y con 0 solape frente a A1–A6 y 4C. -/
theorem f5d_lrti_anclas_vigentes_y_disjuntas :
    anclasNuevas5D_lrti.length = 26 ∧
    todasAnclasVigentesEn5D {spec["norma_lean"]} anclasNuevas5D_lrti = true ∧
    sinDuplicadosStr5D (anclasNuevas5D_lrti.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_lrti.map Prod.fst) {spec["prev_a1a6_def"]} = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_lrti.map Prod.fst) ({spec["prev_4c_def"]}.map Prod.fst) = true := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
"""


def gen_codigo_trabajo_amp(huella: str, huella420: str, spec: dict, idx_map: dict[str, tuple[int, dict]]) -> str:
    anclas_lean = lean_anclas_list(spec["anclas"], idx_map)
    return _hdr(huella, huella420) + f"""
import LeyesEc.Fase5.CodigosAmpliado.Base5D

/-!
# LeyesEc.Fase5.CodigosAmpliado.CodigoTrabajoAmp — Ampliación profunda Código del Trabajo (26 anclas nuevas)

Modela capítulos ejecutables restantes del Código del Trabajo (descanso 48h, irrenunciabilidad de
vacaciones, pago de salarios/sueldos y retención máx. 10 %, prohibición de trabajo infantil por cuenta
ajena < 15 años, protección maternidad 12 semanas, visto bueno > 3d abandono, negociación colectiva
completa 48h/15d/30d + prórroga pactada comunicada al inspector, régimen artesanal con techos ≤ 15
operarios y ≤ 5 aprendices + obligaciones subsistentes del art. 302, comité de empresa ≥ 30 y > 50 %
y plazos de conflicto colectivo/huelga), con 0 solape frente a A1–A6 (25) y 4C (24).
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4

/-- Las 26 nuevas anclas `.vigente` del Código del Trabajo en Fase 5D. -/
def anclasNuevas5D_ct : List (String × Nat) := {anclas_lean}

/-- Art. 51 y 52 CT: descanso semanal obligatorio mínimo de 48 horas consecutivas. -/
def descansoSemanalValidoArt51CT (horasConsecutivas : Nat) : Bool :=
  horasConsecutivas ≥ 48

/-- Art. 83 y 90 CT: techo de retención por anticipos ≤ 10 % de la remuneración mensual. -/
def retencionAnticipoValidaArt90CT (retencionCtvs remuneracionMensualCtvs : Nat) : Eval5D Bool :=
  if remuneracionMensualCtvs = 0 then
    .entradaInvalida "remuneración mensual debe ser positiva"
  else
    .determinado (retencionCtvs * 100 ≤ remuneracionMensualCtvs * 10)

/-- Art. 134 CT: prohibición absoluta de trabajo por cuenta ajena a menores de 15 años (sanción civil: pago doble). -/
def trabajoInfantilProhibidoArt134CT (edadAnios : Nat) (porCuentaAjena : Bool) : Bool :=
  porCuentaAjena && edadAnios < 15

/-- Art. 153 CT: protección contra despido y reemplazo definitivo durante las 12 semanas por maternidad. -/
def reemplazoDefinitivoProhibidoArt153CT (semanasDesdeInicioLicencia : Nat) : Bool :=
  semanasDesdeInicioLicencia ≤ 12

/-- Art. 172 num. 1, 173, 183 y 622 CT: causal de abandono injustificado (> 3 días consecutivos en el mes). -/
def causalAbandonoArt172Num1CT (diasConsecutivosInjustificados : Nat) (dentroPeriodoMensual : Bool) : Bool :=
  dentroPeriodoMensual && diasConsecutivosInjustificados > 3

/-- Art. 220, 223, 224, 239 y 244 CT: plazos completos de negociación colectiva (notificación ≤ 48h,
    inicio tras ≥ 15 días, negociación ≤ 30 días + prórroga adicional pactada comunicada al inspector). -/
def negociacionColectivaEnPlazoArt223_224CT
    (horasNotif diasEsperaInicio diasNegociacion diasProrrogaPactados : Nat) (comunicadoInspector : Bool) : Bool :=
  horasNotif ≤ 48 &&
    diasEsperaInicio ≥ 15 &&
    (diasProrrogaPactados = 0 || comunicadoInspector) &&
    diasNegociacion ≤ 30 + diasProrrogaPactados

/-- Art. 443, 452 y 459 CT: constitución de comité de empresa (empresa ≥ 30, asamblea ≥ 30 y estrictamente > 50 %). -/
def comiteEmpresaConstituidoArt452_459CT (asistentes totalTrabajadores : Nat) : Eval5D Bool :=
  if asistentes > totalTrabajadores then
    .entradaInvalida "asistentes no pueden superar el total de trabajadores"
  else
    .determinado (totalTrabajadores ≥ 30 && asistentes ≥ 30 && 2 * asistentes > totalTrabajadores)

/-- Art. 468, 472, 497, 502 y 527 CT: plazos de conflicto colectivo (notificación pliego ≤ 24h,
    contestación ≤ 3d, vocales ≤ 48h, posesión ≤ 24h). -/
def plazosConflictoColectivoArt468_472CT (hNotif dContestacion hVocales hPosesion : Nat) : Bool :=
  hNotif ≤ 24 && dContestacion ≤ 3 && hVocales ≤ 48 && hPosesion ≤ 24

/-- Art. 72, 285, 302 y 622 CT: evalúa las condiciones determinables del régimen artesanal (calificación
    JNDA, ≤ 15 operarios, ≤ 5 aprendices y cumplimiento de obligaciones laborales subsistentes del art. 302)
    y se abstiene en `.indeterminadoL4` sobre el techo de inversión remitido a ley especial. -/
def evaluarRegimenArtesanoArt285_302CT
    (calificadoJnda : Bool) (operarios aprendices : Nat) (cumpleObligacionesArt302 : Bool) : Eval5D Bool :=
  if !calificadoJnda || operarios > 15 || aprendices > 5 || !cumpleObligacionesArt302 then
    .determinado false
  else
    .indeterminadoL4 "techo de inversión del taller artesanal depende de ley especial (arts. 285 y 302 CT)"

/-- Teorema universal: ninguna empresa con menos de 30 trabajadores puede constituir comité de empresa (arts. 452 y 459 CT). -/
theorem f5d_ct_art452_459_empresa_menor_30_imposible :
    ∀ (a t : Nat), a ≤ t → t < 30 →
      comiteEmpresaConstituidoArt452_459CT a t = .determinado false := by
  intro a t hle hlt
  unfold comiteEmpresaConstituidoArt452_459CT
  have h1 : ¬(a > t) := Nat.not_lt.mpr hle
  have h2 : ¬(t ≥ 30) := Nat.not_le.mpr hlt
  simp [h1, h2]

/-- Teorema universal: cualquier retención > 10 % de la remuneración mensual incumple el art. 90 CT. -/
theorem f5d_ct_art90_retencion_mayor_10pct_invalida :
    ∀ (ret rem : Nat), rem > 0 → ret * 100 > rem * 10 →
      retencionAnticipoValidaArt90CT ret rem = .determinado false := by
  intro ret rem hrem hgt
  unfold retencionAnticipoValidaArt90CT
  have hne : rem ≠ 0 := Nat.ne_of_gt hrem
  have hnot : ¬(ret * 100 ≤ rem * 10) := Nat.not_le.mpr hgt
  simp [hne, hnot]

/-- Fronteras Código del Trabajo ampliadas (arts. 51, 90, 134, 153, 172, 223–224, 285/302, 452/459, 468–472). -/
theorem f5d_ct_fronteras_ampliadas :
    descansoSemanalValidoArt51CT 48 = true ∧
    descansoSemanalValidoArt51CT 47 = false ∧
    retencionAnticipoValidaArt90CT 100 1000 = .determinado true ∧
    retencionAnticipoValidaArt90CT 101 1000 = .determinado false ∧
    trabajoInfantilProhibidoArt134CT 14 true = true ∧
    trabajoInfantilProhibidoArt134CT 14 false = false ∧
    trabajoInfantilProhibidoArt134CT 15 true = false ∧
    reemplazoDefinitivoProhibidoArt153CT 12 = true ∧
    reemplazoDefinitivoProhibidoArt153CT 13 = false ∧
    causalAbandonoArt172Num1CT 4 true = true ∧
    causalAbandonoArt172Num1CT 3 true = false ∧
    negociacionColectivaEnPlazoArt223_224CT 48 15 30 0 false = true ∧
    negociacionColectivaEnPlazoArt223_224CT 48 14 30 0 false = false ∧
    negociacionColectivaEnPlazoArt223_224CT 48 15 45 15 true = true ∧
    negociacionColectivaEnPlazoArt223_224CT 48 15 45 15 false = false ∧
    comiteEmpresaConstituidoArt452_459CT 30 59 = .determinado true ∧
    comiteEmpresaConstituidoArt452_459CT 30 60 = .determinado false ∧
    plazosConflictoColectivoArt468_472CT 24 3 48 24 = true ∧
    plazosConflictoColectivoArt468_472CT 25 3 48 24 = false ∧
    evaluarRegimenArtesanoArt285_302CT true 16 5 true = .determinado false ∧
    evaluarRegimenArtesanoArt285_302CT true 15 6 true = .determinado false ∧
    evaluarRegimenArtesanoArt285_302CT true 15 5 false = .determinado false ∧
    evaluarRegimenArtesanoArt285_302CT true 15 5 true =
      .indeterminadoL4 "techo de inversión del taller artesanal depende de ley especial (arts. 285 y 302 CT)" := by
  decide +kernel

/-- Certifica en kernel que las 26 nuevas anclas del Código del Trabajo son `.vigente`, sin duplicados y con 0 solape frente a A1–A6 y 4C. -/
theorem f5d_ct_anclas_vigentes_y_disjuntas :
    anclasNuevas5D_ct.length = 26 ∧
    todasAnclasVigentesEn5D {spec["norma_lean"]} anclasNuevas5D_ct = true ∧
    sinDuplicadosStr5D (anclasNuevas5D_ct.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_ct.map Prod.fst) {spec["prev_a1a6_def"]} = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_ct.map Prod.fst) ({spec["prev_4c_def"]}.map Prod.fst) = true := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
"""


def gen_coa_amp(huella: str, huella420: str, spec: dict, idx_map: dict[str, tuple[int, dict]]) -> str:
    anclas_lean = lean_anclas_list(spec["anclas"], idx_map)
    return _hdr(huella, huella420) + f"""
import LeyesEc.Fase5.CodigosAmpliado.Base5D

/-!
# LeyesEc.Fase5.CodigosAmpliado.CoaAmp — Ampliación profunda COA (26 anclas nuevas)

Modela capítulos ejecutables restantes del COA diferenciando explícitamente términos en días hábiles
(arts. 158–160 COA), sesiones colegiadas ordinarias y extraordinarias por urgencia o unanimidad
(arts. 58–60), caducidad de revisión de oficio al cumplirse 2 meses (art. 132), acreditación de
representación en 10 días o término mayor autorizado (art. 153), abandono tipificado con excepción
de impulso innecesario (art. 212), prohibición de reformatio in peius (art. 223), garantías
sancionadoras distinguiendo término concedido ≥ 10 días hábiles del usado (arts. 248, 255–256),
tercería excluyente por título directo o juramento en [10, 30] días hábiles (art. 324) y reclamo
extracontractual (art. 340), con 0 solape frente a A1–A6 (11) y 4C (15).
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4

/-- Las 26 nuevas anclas `.vigente` del COA en Fase 5D. -/
def anclasNuevas5D_coa : List (String × Nat) := {anclas_lean}

/-- Art. 55, 56, 58, 59 y 60 COA: sesión ordinaria (convocatoria ≥ 1 día hábil, quórum ≥ 1/2) o
    extraordinaria (por urgencia motivada/requerimiento de mayoría `> 1/2`, o unanimidad de todos los
    miembros); decisión por mayoría simple (`> 1/2` de asistentes). -/
def sesionColegiadaValidaArt58_59COA
    (totalMiembros asistentes votosAfirmativos diasHabilesAnticipacion : Nat)
    (urgenciaExtraordinaria unanimidadTodosMiembros : Bool) : Eval5D Bool :=
  if totalMiembros = 0 || asistentes > totalMiembros || votosAfirmativos > asistentes then
    .entradaInvalida "conteo de miembros/asistentes/votos inconsistente"
  else if unanimidadTodosMiembros then
    .determinado (asistentes = totalMiembros && 2 * votosAfirmativos > asistentes)
  else if urgenciaExtraordinaria then
    .determinado (2 * asistentes > totalMiembros && 2 * votosAfirmativos > asistentes)
  else
    .determinado (diasHabilesAnticipacion ≥ 1 && 2 * asistentes ≥ totalMiembros && 2 * votosAfirmativos > asistentes)

/-- Art. 105, 108, 117, 119 y 132 COA: caducidad del procedimiento de revisión de oficio al cumplirse
    el plazo de 2 meses completos sin acto resolutivo (`mesesCumplidosSinActo ≥ 2`). -/
def revisionOficioCaducadaArt132COA (mesesCumplidosSinActo : Nat) (seDictoActo : Bool) : Bool :=
  !seDictoActo && mesesCumplidosSinActo ≥ 2

/-- Art. 153 COA: acreditación de representación dentro de 10 días hábiles o del término mayor
    autorizado por el órgano administrativo. -/
def representacionAcreditadaArt153COA (diasHabiles : Nat) (terminoMayorAutorizado : Option Nat) : Eval5D Bool :=
  match terminoMayorAutorizado with
  | none => .determinado (diasHabiles ≤ 10)
  | some m =>
      if m < 10 then .entradaInvalida "el término mayor autorizado del art. 153 COA no puede ser inferior a 10 días hábiles"
      else .determinado (diasHabiles ≤ m)

/-- Art. 140, 151 y 173 COA: cumplimiento oportuno en días hábiles de subsanación (≤ 10d), terceros
    (≤ 5d) y orden de notificación (≤ 3d; nota art. 173: superar los 3 días no invalida la notificación). -/
def terminosProcedimientoValidosCOA (diasHabilesSubsanacion diasHabilesTerceros diasHabilesOrdenNotif : Nat) : Bool :=
  diasHabilesSubsanacion ≤ 10 && diasHabilesTerceros ≤ 5 && diasHabilesOrdenNotif ≤ 3

/-- Forma de inicio del procedimiento administrativo (art. 212 COA). -/
inductive OrigenProcedimientoCOA where
  | solicitudInteresado
  | deOficio
  deriving DecidableEq, Repr

/-- Art. 204 y 212 COA: procede el abandono únicamente en procedimientos iniciados por solicitud de
    la persona interesada tras cumplirse ≥ 2 meses de inactividad, salvo pronunciamiento pendiente
    de la administración o que por el estado del procedimiento no sea necesario el impulso del interesado. -/
def procedeAbandonoArt212COA
    (origen : OrigenProcedimientoCOA) (mesesCumplidosInactividad : Nat)
    (adminTienePronunciamientoPendiente impulsoNoNecesarioPorEstado : Bool) : Bool :=
  match origen with
  | .deOficio => false
  | .solicitudInteresado =>
      !adminTienePronunciamientoPendiente && !impulsoNoNecesarioPorEstado && mesesCumplidosInactividad ≥ 2

/-- Art. 223 COA: prohibición de `reformatio in peius` (la resolución de impugnación nunca puede agravar la situación inicial). -/
def resolucionRespetaReformatioInPeiusArt223COA (sancionInicial sancionImpugnada : Nat) : Bool :=
  sancionImpugnada ≤ sancionInicial

/-- Art. 248, 255 y 256 COA: separación obligatoria entre órgano instructor y sancionador, concesión
    de al menos 10 días hábiles para alegaciones/prueba y presentación oportuna dentro del término concedido. -/
def garantiasSancionadorArt248_256COA
    (instructorDistintoSancionador : Bool)
    (diasHabilesConcedidosAlegaciones diasHabilesUsadosAlegaciones : Nat) : Bool :=
  instructorDistintoSancionador &&
    diasHabilesConcedidosAlegaciones ≥ 10 &&
    diasHabilesUsadosAlegaciones ≤ diasHabilesConcedidosAlegaciones

/-- Art. 267, 299, 311 y 324 COA: tercería excluyente de dominio admisible si presenta el título
    directamente o, bajo juramento, dentro de un término fijado en `[10, 30]` días hábiles. -/
def terminoTerceriaExcluyenteValidoArt324COA
    (presentaTituloDirecto conJuramento : Bool) (diasHabilesPropuestos : Nat) : Bool :=
  presentaTituloDirecto || (conJuramento && 10 ≤ diasHabilesPropuestos && diasHabilesPropuestos ≤ 30)

/-- Art. 311 y 340 COA: oportunidad en días hábiles de consignación de adjudicación (≤ 10d) y reclamo
    de responsabilidad extracontractual (≤ 90d). -/
def oportunidadCoactivaYReclamoArt311_340COA (esReclamoExtracontractual : Bool) (diasHabilesTermino : Nat) : Bool :=
  if esReclamoExtracontractual then diasHabilesTermino ≤ 90 else diasHabilesTermino ≤ 10

/-- Art. 69, 164 y 204 COA: ampliación extraordinaria por complejidad depende de apreciación motivada (`.indeterminadoL4` dentro de ≤ 2m). -/
def evaluarAmpliacionExtraordinariaArt204COA (mesesAmpliacion : Nat) : Eval5D Bool :=
  if mesesAmpliacion > 2 then
    .determinado false
  else
    .indeterminadoL4 "calificación de complejidad o número de interesados para ampliar hasta 2 meses es discrecional motivada (art. 204 COA)"

/-- Teorema universal: la prohibición de reformatio in peius (art. 223 COA) rechaza todo incremento estricto de sanción. -/
theorem f5d_coa_art223_prohibe_agravar :
    ∀ (s0 s1 : Nat), s1 > s0 → resolucionRespetaReformatioInPeiusArt223COA s0 s1 = false := by
  intro s0 s1 hgt
  unfold resolucionRespetaReformatioInPeiusArt223COA
  simp [Nat.not_le.mpr hgt]

/-- Teorema universal: en tercería excluyente bajo juramento sin título directo (art. 324 COA), todo término `< 10` o `> 30` es inválido. -/
theorem f5d_coa_art324_intervalo_10_30 :
    ∀ d : Nat, (d < 10 ∨ d > 30) → terminoTerceriaExcluyenteValidoArt324COA false true d = false := by
  intro d hd
  unfold terminoTerceriaExcluyenteValidoArt324COA
  cases hd with
  | inl hlt =>
      have h1 : ¬(10 ≤ d) := Nat.not_le.mpr hlt
      simp [h1]
  | inr hgt =>
      have h2 : ¬(d ≤ 30) := Nat.not_le.mpr hgt
      simp [h2]

/-- Fronteras COA ampliadas (arts. 58–60, 132, 140/151/153/173, 204, 212, 223, 248/256, 311, 324, 340). -/
theorem f5d_coa_fronteras_ampliadas :
    sesionColegiadaValidaArt58_59COA 6 3 2 1 false false = .determinado true ∧
    sesionColegiadaValidaArt58_59COA 6 2 2 1 false false = .determinado false ∧
    sesionColegiadaValidaArt58_59COA 6 4 3 0 true false = .determinado true ∧
    sesionColegiadaValidaArt58_59COA 6 6 4 0 false true = .determinado true ∧
    revisionOficioCaducadaArt132COA 1 false = false ∧
    revisionOficioCaducadaArt132COA 2 false = true ∧
    representacionAcreditadaArt153COA 10 none = .determinado true ∧
    representacionAcreditadaArt153COA 15 (some 20) = .determinado true ∧
    terminosProcedimientoValidosCOA 10 5 3 = true ∧
    terminosProcedimientoValidosCOA 11 5 3 = false ∧
    procedeAbandonoArt212COA .solicitudInteresado 2 false false = true ∧
    procedeAbandonoArt212COA .solicitudInteresado 2 false true = false ∧
    procedeAbandonoArt212COA .deOficio 5 false false = false ∧
    resolucionRespetaReformatioInPeiusArt223COA 100 100 = true ∧
    resolucionRespetaReformatioInPeiusArt223COA 100 101 = false ∧
    garantiasSancionadorArt248_256COA true 10 10 = true ∧
    garantiasSancionadorArt248_256COA true 5 1 = false ∧
    garantiasSancionadorArt248_256COA false 10 10 = false ∧
    terminoTerceriaExcluyenteValidoArt324COA true false 0 = true ∧
    terminoTerceriaExcluyenteValidoArt324COA false true 10 = true ∧
    terminoTerceriaExcluyenteValidoArt324COA false true 30 = true ∧
    terminoTerceriaExcluyenteValidoArt324COA false true 9 = false ∧
    terminoTerceriaExcluyenteValidoArt324COA false true 31 = false ∧
    oportunidadCoactivaYReclamoArt311_340COA false 10 = true ∧
    oportunidadCoactivaYReclamoArt311_340COA true 90 = true ∧
    oportunidadCoactivaYReclamoArt311_340COA true 91 = false ∧
    evaluarAmpliacionExtraordinariaArt204COA 3 = .determinado false ∧
    evaluarAmpliacionExtraordinariaArt204COA 2 =
      .indeterminadoL4 "calificación de complejidad o número de interesados para ampliar hasta 2 meses es discrecional motivada (art. 204 COA)" := by
  decide +kernel

/-- Certifica en kernel que las 26 nuevas anclas del COA son `.vigente`, sin duplicados y con 0 solape frente a A1–A6 y 4C. -/
theorem f5d_coa_anclas_vigentes_y_disjuntas :
    anclasNuevas5D_coa.length = 26 ∧
    todasAnclasVigentesEn5D {spec["norma_lean"]} anclasNuevas5D_coa = true ∧
    sinDuplicadosStr5D (anclasNuevas5D_coa.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_coa.map Prod.fst) {spec["prev_a1a6_def"]} = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_coa.map Prod.fst) ({spec["prev_4c_def"]}.map Prod.fst) = true := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
"""


def gen_consolidado_5d(huella: str, huella420: str) -> str:
    return _hdr(huella, huella420) + """
import LeyesEc.Fase5.CodigosAmpliado.Base5D
import LeyesEc.Fase5.CodigosAmpliado.CodigoCivilAmp
import LeyesEc.Fase5.CodigosAmpliado.CoipAmp
import LeyesEc.Fase5.CodigosAmpliado.CogepAmp
import LeyesEc.Fase5.CodigosAmpliado.CootadAmp
import LeyesEc.Fase5.CodigosAmpliado.ComfAmp
import LeyesEc.Fase5.CodigosAmpliado.LrtiAmp
import LeyesEc.Fase5.CodigosAmpliado.CodigoTrabajoAmp
import LeyesEc.Fase5.CodigosAmpliado.CoaAmp

/-!
# LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado — Consolidación global Fase 5D (208 anclas + `CA01`–`CA03`)

Consolida las 208 nuevas anclas `.vigente` de los 8 códigos troncales (`1.309 + 208 = 1.517`),
verifica 0 solape universal contra A1–A6 (`145`) y Fase 4C (`157`), y certifica los 3 defectos
literales internos `CA01`–`CA03` con deduplicación en kernel frente a la lista íntegra de los
153 identificadores históricos (`idsHistoricos153`, acumulado `153 + 3 = 156`).
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5.GrupoACierre

/-- Catálogo cerrado de los 3 defectos literales internos certificados en Fase 5D (`CA01`–`CA03`). -/
def catalogoFase5D : List RegistroCA := [
  { id := "CA01"
    codigo := .comf
    familia := .remisionInternaDerogadaLibroII
    norma := "codigo-organico-monetario-y-financiero"
    articulos := ["libro-ii-ley-de-mercado-de-valores-codif--art-47", "libro-ii-ley-de-mercado-de-valores-codif--art-7", "disposicion-reformatoria-decima-septima"] },
  { id := "CA02"
    codigo := .comf
    familia := .remisionInternaDerogadaLibroII
    norma := "codigo-organico-monetario-y-financiero"
    articulos := ["libro-ii-ley-de-mercado-de-valores-codif--art-101", "libro-ii-ley-de-mercado-de-valores-codif--art-7", "disposicion-reformatoria-decima-septima"] },
  { id := "CA03"
    codigo := .comf
    familia := .remisionInternaDerogadaLibroII
    norma := "codigo-organico-monetario-y-financiero"
    articulos := ["libro-ii-ley-de-mercado-de-valores-codif--art-190", "libro-ii-ley-de-mercado-de-valores-codif--art-7", "disposicion-reformatoria-decima-septima"] }
]

/-- Inventario íntegro en kernel de los 153 identificadores históricos previos (`idsPrevios152 ++ idsHallazgos5C`). -/
def idsHistoricos153 : List String :=
  idsPrevios152 ++ idsHallazgos5C

/-- Desglose por área de las 792 anclas profundas de A1–A6 (`ejecutable-a1..a6.json`). -/
def anclasProfundasA1A6Desglose : List (String × Nat) :=
  [("A1", 172), ("A2", 104), ("A3", 137), ("A4", 133), ("A5", 114), ("A6", 132)]

/-- Suma derivada de las 792 anclas profundas de A1–A6. -/
def totalAnclasProfundasA1A6 : Nat :=
  (anclasProfundasA1A6Desglose.map Prod.snd).foldl (· + ·) 0

/-- Suma derivada en kernel de las 208 anclas nuevas en los 8 códigos de Fase 5D. -/
def totalAnclasNuevas5D : Nat :=
  anclasNuevas5D_cc.length + anclasNuevas5D_coip.length + anclasNuevas5D_cogep.length +
  anclasNuevas5D_cootad.length + anclasNuevas5D_comf.length + anclasNuevas5D_lrti.length +
  anclasNuevas5D_ct.length + anclasNuevas5D_coa.length

/-- Suma derivada en kernel de las 145 anclas previas A1–A6 de los 8 códigos. -/
def totalAnclasPrevias8A1A6 : Nat :=
  anclasPreviasA1A6_cc.length + anclasPreviasA1A6_coip.length + anclasPreviasA1A6_cogep.length +
  anclasPreviasA1A6_cootad.length + anclasPreviasA1A6_comf.length + anclasPreviasA1A6_lrti.length +
  anclasPreviasA1A6_ct.length + anclasPreviasA1A6_coa.length

/-- Suma derivada en kernel de las 157 anclas previas Fase 4C de los 8 códigos. -/
def totalAnclasPrevias8F4C : Nat :=
  anclasNuevas_cc.length + anclasNuevas_coip.length + anclasNuevas_cogep.length +
  anclasNuevas_cootad.length + anclasNuevas_comf.length + anclasNuevas_lrti.length +
  anclasNuevas_ct.length + anclasNuevas_coa.length

/-- Resumen cuantitativo consolidado del Bloque 5D derivado desde definiciones de A1–A6, 4C, 4D y 5C. -/
def resumenFase5D : ResumenFase5D :=
  let anclasPreviasProfundas :=
    totalAnclasProfundasA1A6 + totalAnclasPrevias8F4C + totalAnclasNuevasFase4D + totalAnclasNuevas5C
  { codigosAmpliados          := 8
    anclasPrevias8A1A6        := totalAnclasPrevias8A1A6
    anclasPrevias8F4C         := totalAnclasPrevias8F4C
    anclasNuevas5D            := totalAnclasNuevas5D
    anclasProfundasPrevias    := anclasPreviasProfundas
    anclasProfundasAcumuladas := anclasPreviasProfundas + totalAnclasNuevas5D
    totalPrevios              := erroresCertificadosPreviosPre5D
    totalNuevosCA             := catalogoFase5D.length
    totalAcumulado            := erroresCertificadosPreviosPre5D + catalogoFase5D.length }

/-- Certifica en kernel los totales consolidados de Fase 5D (`208` nuevas anclas → `1.517`, `153 + 3 = 156` errores). -/
theorem f5d_resumen_consolidado_exacto :
    resumenFase5D.codigosAmpliados = 8 ∧
    resumenFase5D.anclasPrevias8A1A6 = 145 ∧
    resumenFase5D.anclasPrevias8F4C = 157 ∧
    resumenFase5D.anclasNuevas5D = 208 ∧
    resumenFase5D.anclasProfundasPrevias = 1309 ∧
    resumenFase5D.anclasProfundasAcumuladas = 1517 ∧
    resumenFase5D.totalPrevios = 153 ∧
    resumenFase5D.totalNuevosCA = 3 ∧
    resumenFase5D.totalAcumulado = 156 ∧
    sinDuplicadosStr5D (catalogoFase5D.map (fun r => r.id)) = true := by
  decide +kernel

/-- Certifica en kernel que los 8 módulos amplían 208 anclas `.vigente` con 0 solape universal frente a A1–A6 y 4C. -/
theorem f5d_todas_208_anclas_vigentes_y_cero_solape_global :
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-civil» anclasNuevas5D_cc = true ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-organico-integral-penal» anclasNuevas5D_coip = true ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-organico-general-de-procesos» anclasNuevas5D_cogep = true ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» anclasNuevas5D_cootad = true ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-organico-monetario-y-financiero» anclasNuevas5D_comf = true ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«ley-de-regimen-tributario-interno» anclasNuevas5D_lrti = true ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-del-trabajo» anclasNuevas5D_ct = true ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-organico-administrativo» anclasNuevas5D_coa = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_cc.map Prod.fst) (anclasPreviasA1A6_cc ++ anclasNuevas_cc.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_coip.map Prod.fst) (anclasPreviasA1A6_coip ++ anclasNuevas_coip.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_cogep.map Prod.fst) (anclasPreviasA1A6_cogep ++ anclasNuevas_cogep.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_cootad.map Prod.fst) (anclasPreviasA1A6_cootad ++ anclasNuevas_cootad.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_comf.map Prod.fst) (anclasPreviasA1A6_comf ++ anclasNuevas_comf.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_lrti.map Prod.fst) (anclasPreviasA1A6_lrti ++ anclasNuevas_lrti.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_ct.map Prod.fst) (anclasPreviasA1A6_ct ++ anclasNuevas_ct.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_coa.map Prod.fst) (anclasPreviasA1A6_coa ++ anclasNuevas_coa.map Prod.fst) = true := by
  decide +kernel

/-- Certifica en kernel la integridad completa de los 153 IDs históricos y su disjunción total frente a `CA01`–`CA03` (`153 + 3 = 156`). -/
theorem f5d_dedup_ids_ca_disjuntos_153_previos :
    idsHistoricos153.length = 153 ∧
    sinDuplicadosStr5D idsHistoricos153 = true ∧
    sinSolapeAnclas5D (catalogoFase5D.map (fun r => r.id)) idsHistoricos153 = true ∧
    sinDuplicadosStr5D (idsHistoricos153 ++ catalogoFase5D.map (fun r => r.id)) = true ∧
    (idsHistoricos153 ++ catalogoFase5D.map (fun r => r.id)).length = 156 := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
"""


def generar_sembradas_5d(huella: str, huella420: str) -> dict[str, str]:
    hdr = _hdr(huella, huella420)
    casos: dict[str, tuple[str, str]] = {
        "sembrada-fase5d-ancla-inventada-corpus.lean": (
            "Intenta verificar un artículo inexistente en el Código Civil (debe fallar).",
            'todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-civil» [("art-99999", 0)] = true',
        ),
        "sembrada-fase5d-ancla-derogada-rechazada.lean": (
            "Intenta aceptar como vigente `libro-ii-...--art-7` del COMF que está `.derogado` (debe fallar).",
            'todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-organico-monetario-y-financiero» [("libro-ii-ley-de-mercado-de-valores-codif--art-7", idxComfLibro2Art7Derogado)] = true',
        ),
        "sembrada-fase5d-solape-a1a6-rechazado.lean": (
            "Intenta admitir solape con un ancla ya modelada en A1–A6 (`art-1725` CC) (debe fallar).",
            'sinSolapeAnclas5D ["art-1725"] anclasPreviasA1A6_cc = true',
        ),
        "sembrada-fase5d-solape-4c-rechazado.lean": (
            "Intenta admitir solape con un ancla ya modelada en Fase 4C (`art-62` CC) (debe fallar).",
            'sinSolapeAnclas5D ["art-62"] (anclasNuevas_cc.map Prod.fst) = true',
        ),
        "sembrada-fase5d-q5d-orden-invertido.lean": (
            "Intenta afirmar que 8/1000 ≤ 7/1000 en `Q5D` (debe fallar).",
            "Q5D.le { num := 8, den := 1000 } { num := 7, den := 1000 } = true",
        ),
        "sembrada-fase5d-cc-adopcion-edad30.lean": (
            "Intenta admitir adopción art. 316 CC con adoptante de exactamente 30 años (exige > 30) (debe fallar).",
            "adopcionAdmisibleArt316_317CC 30 10 true true false true = .determinado true",
        ),
        "sembrada-fase5d-cc-patrimonio-excedido.lean": (
            "Intenta admitir patrimonio familiar USD 56.001 con 2 hijos (tope USD 56.000, art. 843 CC) (debe fallar).",
            "patrimonioFamiliarValidoArt843_846CC 56001 2 3 10 = true",
        ),
        "sembrada-fase5d-cc-donacion-801-sin-insinuacion.lean": (
            "Intenta atribuir eficacia íntegra de USD 801 a donación sin insinuación (art. 1417 CC: eficaz solo USD 800, nulo USD 1) (debe fallar).",
            "(efectoDonacionSinInsinuacionArt1417CC 801 false).montoEficazUsd = 801",
        ),
        "sembrada-fase5d-coip-art537-no-embarazada.lean": (
            "Intenta conceder sustitución art. 537 COIP a persona de 30 años sin causal obstétrica ni médica (debe fallar).",
            "sustitucionPrisionArt537COIP 30 .noAplica false false false = .determinado true",
        ),
        "sembrada-fase5d-comf-art7-conflicto-or-falso.lean": (
            "Intenta activar conflicto patrimonial art. 7 COMF con 1 % = 500 SBU < 1.000 SBU (exige el mayor de ambos) (debe fallar).",
            "conflictoInteresPatrimonialArt7COMF 230000 23000000 460 = .determinado true",
        ),
        "sembrada-fase5d-coip-cooperacion-bajo-piso.lean": (
            "Intenta validar pena de cooperación eficaz < 20 % del mínimo (art. 493 COIP) (debe fallar).",
            "penaCooperacionValidaArt493COIP 11 60 false true = .determinado true",
        ),
        "sembrada-fase5d-cogep-termino-legal-prorrogado.lean": (
            "Intenta ampliar un término legal por acuerdo de partes (prohibido por art. 75 COGEP) (debe fallar).",
            "modificacionTerminoPermitidaArt75_76COGEP true true true true false .ampliacion = true",
        ),
        "sembrada-fase5d-cogep-audiencia-3dias.lean": (
            "Intenta suspender audiencia 3 días hábiles por absoluta necesidad (máx. 2d, art. 82 num. 1 COGEP) (debe fallar).",
            "suspensionAudienciaValidaArt82COGEP 3 false true = true",
        ),
        "sembrada-fase5d-cootad-vocal-41pct.lean": (
            "Intenta validar remuneración de vocal parroquial rural > 40 % del ejecutivo (art. 358 COOTAD) (debe fallar).",
            "remuneracionValidaArt358COOTAD .vocalParroquialRural 2050 5000 true true = .determinado true",
        ),
        "sembrada-fase5d-ca01-comf-art7-lmv-vigente.lean": (
            "Intenta negar `CA01`–`CA03` afirmando que la remisión a `Libro II art. 7` derogado se resuelve vigente (debe fallar).",
            "resolverRemisionImpedimentosArt7LMV false false = .resueltaVigente",
        ),
        "sembrada-fase5d-comf-art349-basica-8pm.lean": (
            "Intenta validar contribución básica FSP de 0,8 % (tope 0,7 %, art. 349 COMF) (debe fallar).",
            "techoContribucionVariableArt349COMF { num := 8, den := 1000 } = .determinado { num := 8, den := 1000 }",
        ),
        "sembrada-fase5d-lrti-sociedad-negocio-popular.lean": (
            "Intenta clasificar una sociedad como RIMPE Negocio Popular (solo personas naturales, art. 97-3 LRTI) (debe fallar).",
            "clasificarRimpeArt97_3LRTI false false 10000 = .negocioPopular",
        ),
        "sembrada-fase5d-lrti-cfc-tasa-60pct.lean": (
            "Intenta calificar CFC con tasa efectiva exactamente igual al 60 % (exige estrictamente < 60 %, art. 51-1 LRTI) (debe fallar).",
            "esCompaniaForaneaControladaArt51_1LRTI true true 25 { num := 15, den := 100 } { num := 25, den := 100 } false = .determinado true",
        ),
        "sembrada-fase5d-ct-comite-empresa-50pct-exacto.lean": (
            "Intenta constituir comité de empresa con exactamente 50 % (30 de 60; exige > 50 %, arts. 452 y 459 CT) (debe fallar).",
            "comiteEmpresaConstituidoArt452_459CT 30 60 = .determinado true",
        ),
        "sembrada-fase5d-ct-descanso-47h.lean": (
            "Intenta validar descanso semanal de 47 horas consecutivas (mín. 48h, art. 51 CT) (debe fallar).",
            "descansoSemanalValidoArt51CT 47 = true",
        ),
        "sembrada-fase5d-coa-reformatio-in-peius.lean": (
            "Intenta validar agravación de sanción en impugnación (prohibido por art. 223 COA) (debe fallar).",
            "resolucionRespetaReformatioInPeiusArt223COA 100 101 = true",
        ),
        "sembrada-fase5d-coa-terceria-31dias.lean": (
            "Intenta admitir tercería excluyente bajo juramento a 31 días hábiles (tope 30d, art. 324 COA) (debe fallar).",
            "terminoTerceriaExcluyenteValidoArt324COA false true 31 = true",
        ),
    }
    out: dict[str, str] = {}
    for fname, (desc, prop) in sorted(casos.items()):
        out[fname] = (
            hdr
            + "\nimport LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado\n\n"
            + "open LeyesEc\n"
            + "open LeyesEc.Fase4\n"
            + "open LeyesEc.Fase5.CodigosAmpliado\n\n"
            + f"-- Prueba sembrada negativa Fase 5D: {desc}\n"
            + f"example : {prop} := by\n"
            + "  decide +kernel\n"
        )
    return out


def construir_informe_5d(root: pathlib.Path, f5d_data: dict, z3_data: dict, teos_5d: list[str], total_teos_f5: int) -> str:
    t = f5d_data["totales"]
    zr = z3_data["resumen"]
    md: list[str] = [
        "# Fase 5D — Ampliación Profunda de los 8 Grandes Códigos Troncales y Cierre Definitivo de Fase 5",
        "",
        f"- **Huella `corpus/normas.jsonl`:** `{f5d_data['huella_corpus']}`",
        f"- **Huella `corpus/articulos/*.jsonl` (420 archivos):** `{f5d_data['huella_articulos_420']}`",
        f"- **Huella 8 códigos troncales:** `{f5d_data['huella_8_codigos']}`",
        f"- **Ampliación en Lean 4 (`LeyesEc.Fase5.CodigosAmpliado.*`):** **+{t['anclas_nuevas_5d']} nuevas anclas `.vigente`** (26 por código × 8 códigos), **0 solape** frente a las {t['anclas_previas_8_codigos_a1a6']} anclas previas de `A1`–`A6` y a las {t['anclas_previas_8_codigos_4c']} anclas previas de `Fase 4C` (llevando el total en los 8 códigos a **{t['anclas_totales_8_codigos_acumuladas']}** y el total global de anclas profundas verificadas en kernel a **{t['anclas_profundas_previas']} + {t['anclas_nuevas_5d']} = {t['anclas_profundas_acumuladas']}**).",
        f"- **Defectos literales internos certificados en 5D (`CA01`–`CA03`):** **+{zr['total_nuevos_5d']}** → nuevo total acumulado del proyecto: **{zr['hallazgos_previos_verificados']} + {zr['total_nuevos_5d']} = {zr['total_acumulado_proyecto']}** (**0 falsos positivos** en verificación formal y auditoría independiente, **0 duplicados** sobre {zr['hallazgos_previos_verificados']} IDs y {zr['claves_historicas_previas_verificadas']} claves históricas, **0 regresiones** sobre {zr['descartados_historicos_verificados']} descartes históricos).",
        f"- **Verificación formal 5D:** 10 módulos Lean 4.36.0 puros (0 `sorry`, 0 `native_decide`, 0 axiomas custom, 0 definiciones sin referencia sintáctica en el grafo desde teoremas), **{len(teos_5d)} teoremas nuevos** (`{total_teos_f5}/{total_teos_f5}` en `#print axioms` de `LeyesEc.Fase5`), **22 pruebas sembradas negativas aisladas**, **{zr['propiedades_limpias_5d']} propiedades limpias Z3 5.5.0** y **{zr['candidatos_descartados_5d']} descartes conservadores** documentados (incluyendo `D5D_11`: laguna potencial condicionada de `COIP art-258`).",
        "",
        "---",
        "",
        "## 1. Cobertura ampliada por código troncal (0 solape con A1–A6 y Fase 4C)",
        "",
        "| Código troncal | Módulo Lean 5D | Anclas A1–A6 | Anclas 4C | Anclas nuevas 5D | Total código | Capítulos cubiertos en 5D |",
        "|---|---|---:|---:|---:|---:|---|",
    ]
    for c in f5d_data["por_codigo"]:
        md.append(
            f"| {c['titulo']} (`{c['slug']}`) | `{c['modulo']}` | {c['anclas_previas_a1a6']} | "
            f"{c['anclas_previas_4c']} | **+{c['anclas_nuevas_5d']}** | {c['total_anclas_profundas_codigo']} | {c['capitulos']} |"
        )
    md += [
        f"| **Total 8 códigos troncales** | **10 módulos (`Base5D` + 8 códigos + consolidado)** | **{t['anclas_previas_8_codigos_a1a6']}** | **{t['anclas_previas_8_codigos_4c']}** | **+{t['anclas_nuevas_5d']}** | **{t['anclas_totales_8_codigos_acumuladas']}** | **0 solape probado universalmente en kernel** |",
        "",
        "---",
        "",
        "## 2. Hallazgos literales certificados en Fase 5D (`CA01`–`CA03`)",
        "",
        "| ID | Código | Norma y artículos | Familia | Veredicto Z3 / Mutación / Contramutación | Teorema Lean 4 |",
        "|---|---|---|---|---|---|",
    ]
    for h in z3_data["hallazgos"]:
        arts = ", ".join(f"`{a}`" for a in h["articulos"])
        md.append(
            f"| `{h['id']}` | `{h['codigo']}` | `{h['norma']}` ({arts}) | `{h['familia']}` | "
            f"{h['resumen_z3']} | `{h['teorema_lean']}` |"
        )
    md += [""]
    for h in z3_data["hallazgos"]:
        md += [
            f"### `{h['id']}` — {h['titulo']}",
            "",
            f"- **Norma:** `{h['norma']}` · **Artículos:** " + ", ".join(f"`{a}`" for a in h["articulos"]),
            f"- **Descripción jurídica y alcance:** {h['descripcion']}",
            f"- **Prueba Lean 4:** `{h['teorema_lean']}`",
            f"- **Prueba Z3 5.5.0:** {h['resumen_z3']}",
            "",
        ]

    md += [
        "---",
        "",
        f"## 3. Propiedades limpias verificadas en Z3 5.5.0 ({zr['propiedades_limpias_5d']} propiedades sobre los 8 códigos)",
        "",
        "| ID | Código | Artículos | Propiedad verificada con extracción en vivo | Resultado Z3 |",
        "|---|---|---|---|---|",
    ]
    for p in z3_data["propiedades_limpias"]:
        arts = ", ".join(f"`{a}`" for a in p["articulos"])
        md.append(f"| `{p['id']}` | `{p['codigo']}` | {arts} | {p['descripcion']} | `{p['veredicto_z3']}` |")

    md += [
        "",
        "---",
        "",
        f"## 4. Candidatos descartados conservadoramente ({zr['candidatos_descartados_5d']} descartes documentados)",
        "",
        "| ID | Norma y artículo | Clase de descarte | Razón formal y ancla literal |",
        "|---|---|---|---|",
    ]
    for d in z3_data["candidatos_descartados"]:
        md.append(
            f"| `{d['id']}` | `{d['norma']}:{d['articulo_id']}` | `{d['clase_descarte']}` | {d['razon']} |"
        )

    md += [
        "",
        "---",
        "",
        "## 5. Frontera epistémica honesta",
        "",
        "- **Probado en el kernel de Lean 4.36.0 (`0 sorry`, `0 native_decide`, `0` axiomas custom):** vigencia e índice exacto de las 208 nuevas anclas en `LeyesEc.Corpus`, disjunción universal (0 solape) frente a las 145 anclas A1–A6 y 157 anclas 4C, estado `.derogado` de `libro-ii-ley-de-mercado-de-valores-codif--art-7` y `.vigente` de sus 3 remitentes y `DR17`, deduplicación íntegra contra los 153 identificadores históricos (`idsHistoricos153`), propiedades universales (`∀`), aritmética racional exacta `Q5D` y consolidación `153 + 3 = 156` / `1.309 + 208 = 1.517`.",
        "- **Probado en Z3 5.5.0 con extracción en vivo desde `corpus/articulos/`:** parseo real de numerales en letras, cifras, decimales exactos, sujetos y estados en `CA01`–`CA03`, `LP5D_01`–`LP5D_10` y `D5D_11`, barrido completo de las 1.116 unidades del COMF para ausencia de cláusula expresa de sustitución de `Libro II art-7`, mutaciones textuales/paramétricas y contramutaciones sobre registros mutados, y deduplicación sin excepciones contra 153 errores previos y 223 descartes históricos.",
        "- **Abstención explícita `.indeterminadoL4`:** supuestos de valoración judicial/administrativa discrecional, avalúos técnicos, remisiones reglamentarias o lagunas interpretativas abiertas (p. ej. `CC arts. 124/539/1255/2374`, `COIP arts. 74/258/380/537/725-1`, `COGEP art. 269`, `COOTAD arts. 358/446–447`, `COMF arts. 91/265`, `LRTI arts. 19/37-3/106`, `CT arts. 285/302`, `COA art. 204`).",
        "",
    ]
    return "\n".join(md)


def _escribir_o_verificar(path: pathlib.Path, contenido: str, verificar: bool) -> None:
    if verificar:
        check_req(path.exists(), f"Falta archivo esperado: {path.relative_to(ROOT)}")
        actual = path.read_text(encoding="utf-8")
        check_req(actual == contenido, f"Archivo desincronizado respecto al generador: {path.relative_to(ROOT)}")
    else:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(contenido, encoding="utf-8")


def ejecutar_etapa_json(root: pathlib.Path, verificar: bool = False) -> dict:
    data = construir_json_5d(root)
    out_p = root / "lean" / "resultados" / "fase5d-codigos-ampliado.json"
    contenido = json.dumps(data, ensure_ascii=False, indent=2) + "\n"
    _escribir_o_verificar(out_p, contenido, verificar)
    return data


def _extender_agregador_preservando_prefijo(
    base_txt: str, nueva_cabecera: str, lineas_nuevas: list[str]
) -> str:
    lineas_hist = base_txt.splitlines()[1:]
    cuerpo_hist = "\n".join(lineas_hist).rstrip()
    bloque_5d = "\n".join(lineas_nuevas).rstrip()
    return nueva_cabecera.rstrip() + "\n" + cuerpo_hist + "\n" + bloque_5d + "\n"


def ejecutar_etapa_lean(root: pathlib.Path, verificar: bool = False, f5d_data: dict | None = None) -> dict:
    if f5d_data is None:
        f5d_data = json.loads((root / "lean" / "resultados" / "fase5d-codigos-ampliado.json").read_text(encoding="utf-8"))
    z3_p = root / "lean" / "resultados" / "z3-f5-codigos-ampliado.json"
    check_req(z3_p.exists(), f"Falta {z3_p.relative_to(root)}; ejecute antes auditar_fase5_codigos_ampliado_z3.py")
    z3_data = json.loads(z3_p.read_text(encoding="utf-8"))

    huella = f5d_data["huella_corpus"]
    huella420 = f5d_data["huella_articulos_420"]
    indices = cargar_indices_codigos(root)
    comf_idx = indices["codigo-organico-monetario-y-financiero"]
    l2_art7_id = "libro-ii-ley-de-mercado-de-valores-codif--art-7"
    check_req(l2_art7_id in comf_idx, f"Falta {l2_art7_id} en COMF")
    idx_l2_art7, u_l2_art7 = comf_idx[l2_art7_id]
    check_req(u_l2_art7["estado"] == "derogado", f"{l2_art7_id} debe estar derogado")

    out_dir = root / "lean" / "LeyesEc" / "Fase5" / "CodigosAmpliado"
    specs_by_mod = {s["modulo"]: s for s in CODIGOS_SPECS}
    modulos_txt: dict[str, str] = {
        "Base5D.lean": gen_base5d(huella, huella420),
        "CodigoCivilAmp.lean": gen_codigo_civil_amp(huella, huella420, specs_by_mod["CodigoCivilAmp"], indices["codigo-civil"]),
        "CoipAmp.lean": gen_coip_amp(huella, huella420, specs_by_mod["CoipAmp"], indices["codigo-organico-integral-penal"]),
        "CogepAmp.lean": gen_cogep_amp(huella, huella420, specs_by_mod["CogepAmp"], indices["codigo-organico-general-de-procesos"]),
        "CootadAmp.lean": gen_cootad_amp(
            huella,
            huella420,
            specs_by_mod["CootadAmp"],
            indices["codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion"],
        ),
        "ComfAmp.lean": gen_comf_amp(
            huella,
            huella420,
            specs_by_mod["ComfAmp"],
            comf_idx,
            idx_l2_art7,
        ),
        "LrtiAmp.lean": gen_lrti_amp(huella, huella420, specs_by_mod["LrtiAmp"], indices["ley-de-regimen-tributario-interno"]),
        "CodigoTrabajoAmp.lean": gen_codigo_trabajo_amp(huella, huella420, specs_by_mod["CodigoTrabajoAmp"], indices["codigo-del-trabajo"]),
        "CoaAmp.lean": gen_coa_amp(huella, huella420, specs_by_mod["CoaAmp"], indices["codigo-organico-administrativo"]),
        "CodigosAmpliado.lean": gen_consolidado_5d(huella, huella420),
    }

    for fname, content in modulos_txt.items():
        _escribir_o_verificar(out_dir / fname, content, verificar)

    teos_5d: list[str] = []
    for fname in sorted(modulos_txt.keys()):
        teos_5d.extend(extraer_teoremas_de_archivo(modulos_txt[fname], "LeyesEc.Fase5.CodigosAmpliado"))

    f5_lean_p = root / "lean" / "LeyesEc" / "Fase5.lean"
    f5_ax_p = root / "lean" / "pruebas" / "fase5-axiomas.lean"
    f5_ctrl_p = root / "lean" / "pruebas" / "fase5-control.lean"

    def _recortar_hasta_5c(txt: str, marcador_5d: str) -> str:
        idx = txt.find(marcador_5d)
        return txt[:idx].rstrip() + "\n" if idx != -1 else txt

    base_f5 = _recortar_hasta_5c(f5_lean_p.read_text(encoding="utf-8"), "\nimport LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado")
    base_ax = _recortar_hasta_5c(f5_ax_p.read_text(encoding="utf-8"), "\n-- Bloque 5D (Ampliación 8 códigos)")
    base_ctrl = _recortar_hasta_5c(f5_ctrl_p.read_text(encoding="utf-8"), "\n-- Bloque 5D (Ampliación 8 códigos)")

    cab = _hdr(huella, huella420)
    nuevo_f5 = _extender_agregador_preservando_prefijo(
        base_f5,
        cab,
        ["import LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado"],
    )
    nuevo_ax = _extender_agregador_preservando_prefijo(
        base_ax,
        cab,
        ["", "-- Bloque 5D (Ampliación 8 códigos)"] + [f"#print axioms {t}" for t in teos_5d],
    )
    nuevo_ctrl = _extender_agregador_preservando_prefijo(
        base_ctrl,
        cab,
        [
            "",
            "-- Bloque 5D (Ampliación 8 códigos)",
            "example : LeyesEc.Fase5.CodigosAmpliado.resumenFase5D.anclasNuevas5D = 208 ∧",
            "    LeyesEc.Fase5.CodigosAmpliado.resumenFase5D.anclasProfundasAcumuladas = 1517 ∧",
            "    LeyesEc.Fase5.CodigosAmpliado.resumenFase5D.totalAcumulado = 156 := by",
            "  decide +kernel",
        ],
    )

    _escribir_o_verificar(f5_lean_p, nuevo_f5, verificar)
    _escribir_o_verificar(f5_ax_p, nuevo_ax, verificar)
    _escribir_o_verificar(f5_ctrl_p, nuevo_ctrl, verificar)

    # Sembradas negativas aisladas de 5D (retirar sembradas obsoletas en modo escritura)
    sembradas = generar_sembradas_5d(huella, huella420)
    if not verificar:
        for old_p in (root / "lean" / "pruebas").glob("sembrada-fase5d-*.lean"):
            if old_p.name not in sembradas:
                old_p.unlink()
    for fname, content in sembradas.items():
        _escribir_o_verificar(root / "lean" / "pruebas" / fname, content, verificar)

    teos_f5_all: set[str] = set()
    for p in sorted((root / "lean" / "LeyesEc" / "Fase5").rglob("*.lean")):
        for fq in extraer_teoremas_de_archivo(p.read_text(encoding="utf-8"), "LeyesEc.Fase5"):
            teos_f5_all.add(fq)

    inf_md = construir_informe_5d(root, f5d_data, z3_data, teos_5d, len(teos_f5_all))
    _escribir_o_verificar(root / "informes" / "fase5d-codigos-ampliado.md", inf_md, verificar)

    return {
        "modulos_5d": len(modulos_txt),
        "teoremas_5d": len(teos_5d),
        "teoremas_fase5_total": len(teos_f5_all),
        "sembradas_5d": len(sembradas),
    }


def main() -> int:
    args = sys.argv[1:]
    verificar = "--verificar" in args
    etapa_json = "--etapa-json" in args
    etapa_lean = "--etapa-lean" in args
    if not etapa_json and not etapa_lean:
        etapa_json = True
        etapa_lean = True

    f5d_data = None
    if etapa_json:
        f5d_data = ejecutar_etapa_json(ROOT, verificar=verificar)
        modo = "VERIFICADO" if verificar else "GENERADO"
        print(
            f"[Fase 5D JSON {modo}] 8 códigos · +{f5d_data['totales']['anclas_nuevas_5d']} anclas .vigente "
            f"(acumulado={f5d_data['totales']['anclas_profundas_acumuladas']}, solape=0)"
        )
    if etapa_lean:
        res = ejecutar_etapa_lean(ROOT, verificar=verificar, f5d_data=f5d_data)
        modo = "VERIFICADO" if verificar else "GENERADO"
        print(
            f"[Fase 5D Lean {modo}] {res['modulos_5d']} módulos · +{res['teoremas_5d']} teoremas "
            f"(Fase 5 total={res['teoremas_fase5_total']}) · {res['sembradas_5d']} sembradas"
        )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
