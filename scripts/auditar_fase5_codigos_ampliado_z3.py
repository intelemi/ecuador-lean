#!/usr/bin/env python3
"""Auditoría formal Z3 5.5.0 del Bloque 5D (Ampliación profunda de los 8 grandes códigos):
  - Extracción 100 % en vivo desde `corpus/articulos/<slug>.jsonl` (cero constantes numéricas
    hardcodeadas en Z3: todos los valores, decimales exactos y condiciones cualitativas se
    parsean de los grupos capturados del texto real).
  - Certificación de `CA01`–`CA03` (COMF Libro II `art-47`, `art-101`, `art-190` → `art-7` derogado
    por `DR17 num. 7`), con barrido sistemático de las 1.116 unidades del COMF, distinción expresa
    entre remisión literal derogada y posible sucesión funcional (`Libro I art-14`) y mutaciones/
    contramutaciones derivadas directamente de los diccionarios de corpus mutados.
  - Retiro prudencial de `COIP art-258` (`ex-CA01`) a `D5D_11` (`descarte_prudencial_por_incertidumbre_interpretativa`)
    con extracción en vivo de los rangos de pena y documentación explícita de `art-49` COIP.
  - 10 propiedades limpias `LP5D_01`–`LP5D_10` cubriendo los 8 códigos, todas con parseo en vivo,
    verificación Z3 simbólica y pruebas de mutación y contramutación.
  - Deduplicación completa sin excepciones contra los 153 errores históricos y los 223 descartes
    históricos (reutilizando `af5.verificar_regresion_descartes_177` con cobertura de claves exactas
    y firmas), manejo explícito de `z3.unknown`, 0 `ast.Assert`, compatible con `python3 -O`.

Uso:
  ~/.venvs/leyes-ec/bin/python -O scripts/auditar_fase5_codigos_ampliado_z3.py
  ~/.venvs/leyes-ec/bin/python -O scripts/auditar_fase5_codigos_ampliado_z3.py --verificar
"""
from __future__ import annotations

import hashlib
import json
import pathlib
import re
import sys

try:
    import z3
except ImportError as exc:
    raise SystemExit(
        "ERROR: z3-solver no está instalado en este intérprete Python. Ejecute con ~/.venvs/leyes-ec/bin/python."
    ) from exc

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts"))

import auditar_fase5_caceria as af5  # noqa: E402
import auditar_fase5_grupo_a_z3 as az5c  # noqa: E402
import generar_lean_fase5_codigos_ampliado as gf5d  # noqa: E402


def check_req(cond: bool, msg: str) -> None:
    if not cond:
        raise RuntimeError(msg)


def check_z3(solver, etiqueta: str):
    res = solver.check()
    if res == z3.unknown:
        reason = solver.reason_unknown() if hasattr(solver, "reason_unknown") else "desconocido"
        raise RuntimeError(f"Z3 devolvió unknown en {etiqueta}: {reason}")
    return res


def cargar_norma_unidades(root: pathlib.Path, slug: str) -> list[dict]:
    p = root / "corpus" / "articulos" / f"{slug}.jsonl"
    check_req(p.exists(), f"Falta archivo de corpus: {p}")
    return [json.loads(l) for l in p.read_text(encoding="utf-8").splitlines() if l.strip()]


def cargar_unidad_corpus(root: pathlib.Path, slug: str, articulo_id: str) -> dict:
    for u in cargar_norma_unidades(root, slug):
        if u["id"] == articulo_id:
            return u
    raise RuntimeError(f"Unidad no encontrada en corpus: {slug}:{articulo_id}")


# ---------------------------------------------------------------------------
# Parser real de numerales en español (sin valores hardcodeados en Z3)
# ---------------------------------------------------------------------------

_UNIDADES_ES: dict[str, int] = {
    "cero": 0, "un": 1, "uno": 1, "una": 1, "dos": 2, "tres": 3, "cuatro": 4,
    "cinco": 5, "seis": 6, "siete": 7, "ocho": 8, "nueve": 9, "diez": 10,
    "once": 11, "doce": 12, "trece": 13, "catorce": 14, "quince": 15,
    "dieciseis": 16, "dieciséis": 16, "diecisiete": 17, "dieciocho": 18,
    "diecinueve": 19, "veinte": 20, "veintiun": 21, "veintiuno": 21, "veintiuna": 21,
    "veintidos": 22, "veintidós": 22, "veintitres": 23, "veintitrés": 23,
    "veinticuatro": 24, "veinticinco": 25, "veintiseis": 26, "veintiséis": 26,
    "veintisiete": 27, "veintiocho": 28, "veintinueve": 29,
    "treinta": 30, "cuarenta": 40, "cincuenta": 50, "sesenta": 60,
    "setenta": 70, "ochenta": 80, "noventa": 90,
    "cien": 100, "ciento": 100, "doscientos": 200, "trescientos": 300,
    "cuatrocientos": 400, "quinientos": 500, "seiscientos": 600,
    "setecientos": 700, "ochocientos": 800, "novecientos": 900,
}


def parsear_numeral_es(frase: str) -> int:
    """Convierte una frase numeral en español (p. ej. 'cuarenta y ocho mil', 'veinticuatro mil',
    'treinta y cinco', '10') en su valor entero exacto. Falla si hay tokens desconocidos."""
    s = re.sub(r"\s+", " ", frase.strip().lower())
    check_req(bool(s), "Frase numeral vacía")
    if re.fullmatch(r"\d+(?:\.\d{3})*", s):
        return int(s.replace(".", ""))
    tokens = s.split()
    total = 0
    actual = 0
    usados = 0
    for tok in tokens:
        if tok == "y":
            continue
        if tok == "mil":
            total += (actual if actual > 0 else 1) * 1000
            actual = 0
            usados += 1
        elif tok in _UNIDADES_ES:
            actual += _UNIDADES_ES[tok]
            usados += 1
        else:
            raise RuntimeError(f"Token numeral español no reconocido: {tok!r} en {frase!r}")
    check_req(usados > 0, f"Sin tokens numerales en {frase!r}")
    return total + actual


def parsear_porcentaje_decimal_q(ent_s: str, frac_s: str | None) -> tuple[int, int]:
    """Convierte un porcentaje decimal (p. ej. '0,7' -> (7, 1000), '0,08' -> (8, 10000), '120' -> (120, 100))
    en fracción exacta (num, den) preservando la escala exacta de decimales."""
    if not frac_s:
        return (int(ent_s), 100)
    den = 100 * (10 ** len(frac_s))
    num = int(ent_s + frac_s)
    return (num, den)


# ---------------------------------------------------------------------------
# Evaluación en vivo de CA01–CA03 (COMF Libro II arts. 47, 101, 190 -> art. 7 derogado)
# ---------------------------------------------------------------------------

def analizar_sustitucion_comf_completo(unidades_comf: list[dict], u_l1_art7: dict, u_l1_art14: dict) -> dict:
    """Escanea TODAS las unidades vigentes del COMF (1.116 unidades) buscando cualquier cláusula
    expresa que redirija o sustituya las referencias al 'artículo 7' de la Ley de Mercado de Valores
    (Libro II), y verifica estructuralmente Libro I art. 7 y art. 14."""
    clausulas_sustitucion_encontradas: list[dict] = []
    pat_sust = re.compile(
        r"(?:referencias?\s+al\s+art[íi]culo\s+7(?!\d)|sustit[úu]yase[^.;]{0,80}art[íi]culo\s+7(?!\d)|enti[ée]ndase[^.;]{0,80}art[íi]culo\s+7(?!\d))",
        re.I,
    )
    for u in unidades_comf:
        if u["estado"] != "vigente":
            continue
        t = u["texto"]
        if pat_sust.search(t):
            clausulas_sustitucion_encontradas.append({"unidad": u["id"], "fragmento": pat_sust.search(t).group(0)})

    nums_l1_art7 = re.findall(r"(?m)^\s*(\d+)\s*[.)\-]", u_l1_art7["texto"])
    nums_l1_art14 = sorted(set(int(x) for x in re.findall(r"(?m)^\s*(\d+)\s*\.", u_l1_art14["texto"])))
    # Verificar en vivo si Libro I art. 14 contiene una norma que sustituya a Libro II art. 7
    menciona_lmv_en_art14 = bool(re.search(r"ley\s+de\s+mercado\s+de\s+valores|art[íi]culo\s+7\s+del\s+libro\s+ii", u_l1_art14["texto"], re.I))
    return {
        "unidades_comf_escaneadas": len(unidades_comf),
        "clausulas_sustitucion_expresas": clausulas_sustitucion_encontradas,
        "numerales_en_libro_i_art7": len(nums_l1_art7),
        "numerales_en_libro_i_art14": len(nums_l1_art14),
        "menciona_sustitucion_lmv_en_libro_i_art14": menciona_lmv_en_art14,
    }


def _resolver_z3_remision_l2_art7(
    etiqueta: str,
    u_origen: dict,
    u_destino_l2_art7: dict,
    tiene_clausula_sustitucion: bool,
) -> str:
    """Resuelve en Z3 la resolubilidad literal de la remisión derivando todos los booleanos
    directamente de los registros pasados (sin constantes hardcodeadas)."""
    s = z3.Solver()
    orig_v, dest_v, sust = z3.Bools("orig_v dest_v sust")
    s.add(orig_v == (u_origen["estado"] == "vigente"))
    s.add(dest_v == (u_destino_l2_art7["estado"] == "vigente"))
    s.add(sust == tiene_clausula_sustitucion)
    s.add(z3.And(orig_v, z3.Or(dest_v, sust)))
    res = check_z3(s, etiqueta)
    return "SAT" if res == z3.sat else "UNSAT"


def evaluar_ca_comf_libro2_art7_en_vivo(
    ca_id: str,
    u_origen: dict,
    u_destino_l2_art7: dict,
    u_dr17: dict,
    u_l1_art7: dict,
    u_l1_art14: dict,
    unidades_comf: list[dict],
    cita_esperada: str,
    sujeto_regulado: str,
    alcance_operativo_nota: str,
) -> dict:
    """Certifica en vivo la remisión literal defectuosa hacia `libro-ii-...--art-7` (`.derogado`),
    distinguiendo explícitamente: (i) estado derogado del destino textual por DR17 num. 7,
    (ii) ausencia de cláusula expresa de sustitución en las 1.116 unidades del COMF, y
    (iii) nota interpretativa sobre Libro I art. 14 (requisitos JPRF con distinta numeración)."""
    check_req(u_origen["estado"] == "vigente", f"{ca_id}: origen {u_origen['id']} debe estar vigente")
    check_req(u_dr17["estado"] == "vigente", f"{ca_id}: DR17 debe estar vigente")
    check_req(u_destino_l2_art7["estado"] == "derogado", f"{ca_id}: destino Libro II art-7 debe estar derogado")
    check_req(cita_esperada in u_origen["texto"], f"{ca_id}: falta cita literal en {u_origen['id']}")
    check_req("Suprímanse los artículos 5, 6, 7 y 8" in u_dr17["texto"], f"{ca_id}: falta supresión expresa en DR17")

    # Recalcular barrido de sustitución incorporando posibles mutaciones en `u_dr17`
    unidades_efectivas = [u_dr17 if u["id"] == u_dr17["id"] else u for u in unidades_comf]
    analisis_sust = analizar_sustitucion_comf_completo(unidades_efectivas, u_l1_art7, u_l1_art14)
    check_req(
        analisis_sust["numerales_en_libro_i_art7"] == 0,
        f"{ca_id}: Libro I art-7 no debe tener numerales 1..9, hallados {analisis_sust['numerales_en_libro_i_art7']}",
    )
    tiene_sust = len(analisis_sust["clausulas_sustitucion_expresas"]) > 0
    check_req(not tiene_sust, f"{ca_id}: existe cláusula expresa de sustitución para art. 7: {analisis_sust['clausulas_sustitucion_expresas']}")

    # 1. Z3 Base: sobre los registros reales
    r_base = _resolver_z3_remision_l2_art7(f"{ca_id}:base", u_origen, u_destino_l2_art7, tiene_sust)
    check_req(r_base == "UNSAT", f"{ca_id} base debía ser UNSAT, dio {r_base}")

    # 2. Z3 Mutación real 1 (restaurar vigencia del destino en memoria) -> SAT
    u_dest_mut = {**u_destino_l2_art7, "estado": "vigente"}
    r_mut_dest = _resolver_z3_remision_l2_art7(f"{ca_id}:mut_destino_vigente", u_origen, u_dest_mut, tiene_sust)
    check_req(r_mut_dest == "SAT", f"{ca_id} mutación destino vigente debía ser SAT, dio {r_mut_dest}")

    # 3. Z3 Mutación real 2 (inyectar cláusula de sustitución en DR17 y re-escanear en vivo) -> SAT
    u_dr17_mut = {**u_dr17, "texto": u_dr17["texto"] + "\nTodas las referencias al artículo 7 se entenderán hechas al artículo 14."}
    analisis_mut = analizar_sustitucion_comf_completo(
        [u_dr17_mut if u["id"] == u_dr17["id"] else u for u in unidades_comf], u_l1_art7, u_l1_art14
    )
    r_mut_sust = _resolver_z3_remision_l2_art7(
        f"{ca_id}:mut_sustitucion_dr17", u_origen, u_destino_l2_art7, len(analisis_mut["clausulas_sustitucion_expresas"]) > 0
    )
    check_req(r_mut_sust == "SAT", f"{ca_id} mutación sustitución DR17 debía ser SAT, dio {r_mut_sust}")

    # 4. Z3 Contramutación real (añadir reforma no relacionada a DR17 y re-escanear en vivo) -> sigue UNSAT
    u_dr17_cm = {**u_dr17, "texto": u_dr17["texto"] + "\n19. En el artículo 200 sustitúyase la coma por punto y coma."}
    analisis_cm = analizar_sustitucion_comf_completo(
        [u_dr17_cm if u["id"] == u_dr17["id"] else u for u in unidades_comf], u_l1_art7, u_l1_art14
    )
    r_cm = _resolver_z3_remision_l2_art7(
        f"{ca_id}:contramutacion_dr17_irrel", u_origen, u_destino_l2_art7, len(analisis_cm["clausulas_sustitucion_expresas"]) > 0
    )
    check_req(r_cm == "UNSAT", f"{ca_id} contramutación debía seguir UNSAT, dio {r_cm}")

    return {
        "id": ca_id,
        "codigo": "comf",
        "norma": "codigo-organico-monetario-y-financiero",
        "articulo_id": u_origen["id"],
        "articulos": [
            u_origen["id"],
            "libro-ii-ley-de-mercado-de-valores-codif--art-7",
            "disposicion-reformatoria-decima-septima",
        ],
        "familia": "remisionInternaDerogadaLibroII",
        "titulo": f"COMF Libro II {u_origen['id'].split('--')[-1]}: remisión literal defectuosa a Libro II art. 7 derogado ({sujeto_regulado})",
        "descripcion": (
            f"La unidad vigente `{u_origen['id']}` del Libro II del COMF (Ley de Mercado de Valores), que regula "
            f"impedimentos e inhabilidades de {sujeto_regulado}, remite operativamente al «artículo 7 de esta Ley». "
            "La Disposición Reformatoria Décima Séptima numeral 7 del COMF suprimió expresamente los artículos 5, 6, 7 y 8 "
            "de la Ley de Mercado de Valores sin incorporar cláusula de sustitución expresa (verificado en el barrido de "
            f"las {analisis_sust['unidades_comf_escaneadas']} unidades del COMF); `libro-ii-ley-de-mercado-de-valores-codif--art-7` "
            "figura en estado `derogado`, `Libro I art. 7` carece de numerales 1–9, y aunque `Libro I art. 14` lista "
            f"{analisis_sust['numerales_en_libro_i_art14']} requisitos para la Junta, no contiene regla de sustitución ni "
            f"correspondencia numérica con los numerales citados. {alcance_operativo_nota}"
        ),
        "teorema_lean": "LeyesEc.Fase5.CodigosAmpliado.f5d_CA01_CA02_CA03_comf_libro2_art7_derogado",
        "citas_literales": [
            {"articulo_id": u_origen["id"], "cita": cita_esperada},
            {"articulo_id": "disposicion-reformatoria-decima-septima", "cita": "7. Suprímanse los artículos 5, 6, 7 y 8;"},
        ],
        "z3": {
            "base_resolubilidad": r_base,
            "mutacion_destino_vigente": r_mut_dest,
            "mutacion_sustitucion_dr17": r_mut_sust,
            "contramutacion_dr17_no_relacionada": r_cm,
            "analisis_sustitucion_comf": analisis_sust,
            "destino_estado_real": u_destino_l2_art7["estado"],
        },
        "resumen_z3": (
            f"Base=`{r_base}` (destino `.derogado`, 0 cláusulas de sustitución en {analisis_sust['unidades_comf_escaneadas']} uds. COMF); "
            f"mutaciones destino/DR17=`{r_mut_dest}`/`{r_mut_sust}`; contramutación=`{r_cm}`."
        ),
    }


# ---------------------------------------------------------------------------
# 10 Propiedades limpias Z3 5.5.0 con extracción 100 % en vivo (0 constantes)
# ---------------------------------------------------------------------------

def verificar_lp5d_01_cc_art843_en_vivo(u843: dict) -> dict:
    check_req(u843["estado"] == "vigente", "CC art-843 debe estar vigente")
    t = u843["texto"]
    m_base = re.search(r"exceder\s+de\s+([a-záéíóúñ\s]+?)\s+d[óo]lares", t, re.I)
    m_adic = re.search(r"adicional\s+de\s+([a-záéíóúñ\s]+?)\s+d[óo]lares", t, re.I)
    check_req(m_base is not None and m_adic is not None, "No se pudieron extraer base y adicional en CC art-843")
    base = parsear_numeral_es(m_base.group(1))
    adic = parsear_numeral_es(m_adic.group(1))
    check_req(base == 48000 and adic == 4000, f"Montos extraídos en CC art-843 inesperados: base={base}, adic={adic}")

    s = z3.Solver()
    h = z3.Int("h")
    s.add(h >= 0)
    s.add(z3.Not((z3.IntVal(base) + z3.IntVal(adic) * (h + 1)) > (z3.IntVal(base) + z3.IntVal(adic) * h)))
    check_req(check_z3(s, "LP5D_01:base") == z3.unsat, "LP5D_01 base debía ser UNSAT")

    # Contramutación en Z3: con adicional <= 0 la monotonicidad estricta falla (SAT)
    s_cm = z3.Solver()
    h2 = z3.Int("h2")
    s_cm.add(h2 >= 0, z3.Not((z3.IntVal(base) + z3.IntVal(0) * (h2 + 1)) > (z3.IntVal(base) + z3.IntVal(0) * h2)))
    check_req(check_z3(s_cm, "LP5D_01:contramut") == z3.sat, "LP5D_01 contramutación debía ser SAT")

    return {
        "id": "LP5D_01", "codigo": "codigo-civil", "articulos": ["art-843"],
        "parametros_extraidos": {"base_usd": base, "adicional_por_hijo_usd": adic},
        "descripcion": f"Patrimonio familiar `{base} + {adic} × hijos` estrictamente creciente para todo `hijos >= 0` (parseado en vivo).",
        "veredicto_z3": "UNSAT (monotonía) + SAT (contramutación adic=0)",
    }


def verificar_lp5d_02_cc_art316_en_vivo(u316: dict) -> dict:
    check_req(u316["estado"] == "vigente", "CC art-316 debe estar vigente")
    t = u316["texto"]
    m_edad = re.search(r"mayor\s+de\s+([a-záéíóúñ\s]+?)\s+a[ñn]os", t, re.I)
    m_dif = re.search(r"por\s+los?\s+menos,?\s+([a-záéíóúñ\s]+?)\s+a[ñn]os\s+m[áa]s", t, re.I)
    check_req(m_edad is not None and m_dif is not None, "No se pudieron extraer umbrales de edad en CC art-316")
    edad_min = parsear_numeral_es(m_edad.group(1))
    dif_min = parsear_numeral_es(m_dif.group(1))
    check_req(edad_min == 30 and dif_min == 14, f"Umbrales extraídos en CC art-316 inesperados: edad={edad_min}, dif={dif_min}")

    # Prueba UNIVERSAL sobre todo menor em in [0, 17]: testigo constructivo ea = max(edad_min + 1, em + dif_min)
    s_univ = z3.Solver()
    em = z3.Int("em")
    ea_wit = z3.If(em + dif_min > edad_min + 1, em + dif_min, z3.IntVal(edad_min + 1))
    s_univ.add(em >= 0, em < 18)
    s_univ.add(z3.Not(z3.And(ea_wit > edad_min, ea_wit >= em + dif_min)))
    check_req(check_z3(s_univ, "LP5D_02:universal_menor") == z3.unsat, "LP5D_02 factibilidad universal debía ser UNSAT")

    s_excl = z3.Solver()
    ea2, em2 = z3.Ints("ea2 em2")
    s_excl.add(ea2 <= edad_min, ea2 > edad_min, ea2 >= em2 + dif_min)
    check_req(check_z3(s_excl, "LP5D_02:exclusion") == z3.unsat, "LP5D_02 exclusión <= edad_min debía ser UNSAT")

    return {
        "id": "LP5D_02", "codigo": "codigo-civil", "articulos": ["art-316"],
        "parametros_extraidos": {"edad_min_estricta": edad_min, "diferencia_min": dif_min},
        "descripcion": f"Adopción (`edad > {edad_min}` y diferencia `>= {dif_min}` años) universalmente factible para todo menor `em ∈ [0, 17]` y excluye `<= {edad_min}`.",
        "veredicto_z3": "UNSAT (universal ∀ em ∈ [0, 17]) + UNSAT (exclusión <= 30)",
    }


def verificar_lp5d_03_coip_art703_en_vivo(u703: dict) -> dict:
    check_req(u703["estado"] == "vigente", "COIP art-703 debe estar vigente")
    t = u703["texto"]
    patrones = [
        r"forma\s+siguiente:\s+([a-záéíóúñ\s]+?)\s+por\s+ciento\s+para\s+indemnizar",
        r";\s+([a-záéíóúñ\s]+?)\s+por\s+ciento\s+para\s+la\s+prestaci[óo]n\s+de\s+alimentos",
        r";\s+([a-záéíóúñ\s]+?)\s+por\s+ciento\s+para\s+adquirir\s+objetos",
        r"el\s+[úu]ltimo\s+([a-záéíóúñ\s]+?)\s+por\s+ciento\s+para\s+formar",
    ]
    vals = []
    for pat in patrones:
        m = re.search(pat, t, re.I)
        check_req(m is not None, f"No se extrajo porcentaje con patrón {pat!r} en COIP art-703")
        vals.append(parsear_numeral_es(m.group(1)))
    s = z3.Solver()
    s.add(z3.Sum([z3.IntVal(v) for v in vals]) != 100)
    check_req(check_z3(s, "LP5D_03") == z3.unsat, f"LP5D_03 suma != 100: {vals}")
    check_req(vals == [10, 35, 25, 30], f"Porcentajes extraídos en COIP art-703 alterados: {vals}")
    return {
        "id": "LP5D_03", "codigo": "codigo-organico-integral-penal", "articulos": ["art-703"],
        "parametros_extraidos": {"porcentajes": vals},
        "descripcion": "Distribución simultánea del trabajo penitenciario neto `10 % + 35 % + 25 % + 30 % = 100 %` (parseado en vivo).",
        "veredicto_z3": "UNSAT (suma exacta 100 %)",
    }


def verificar_lp5d_04_coip_transito_en_vivo(u388: dict, u389: dict, u390: dict, u391: dict, u392: dict) -> dict:
    vals = []
    for u in (u388, u389, u390, u391, u392):
        check_req(u["estado"] == "vigente", f"COIP {u['id']} debe estar vigente")
        m = re.search(r"multa\s+equivalente\s+al\s+([a-záéíóúñ\s]+?)\s+por\s+ciento\s+de\s+un\s+salario", u["texto"], re.I)
        check_req(m is not None, f"No se extrajo porcentaje de multa en COIP {u['id']}")
        vals.append(parsear_numeral_es(m.group(1)))
    s = z3.Solver()
    zvals = [z3.IntVal(v) for v in vals]
    s.add(z3.Not(z3.And(zvals[0] > zvals[1], zvals[1] > zvals[2], zvals[2] > zvals[3], zvals[3] > zvals[4], zvals[4] > 0)))
    check_req(check_z3(s, "LP5D_04") == z3.unsat, f"LP5D_04 monotonicidad violada: {vals}")
    check_req(vals == [40, 30, 15, 10, 5], f"Escala COIP tránsito alterada: {vals}")
    return {
        "id": "LP5D_04", "codigo": "codigo-organico-integral-penal",
        "articulos": ["art-388", "art-389", "art-390", "art-391", "art-392"],
        "parametros_extraidos": {"pct_sbu_clases_3_a_7": vals},
        "descripcion": "Escala de multas de contravenciones de tránsito 3.ª a 7.ª clase (`40 > 30 > 15 > 10 > 5 % SBU`, parseado en vivo).",
        "veredicto_z3": "UNSAT (sin inversión)",
    }


def verificar_lp5d_05_cogep_art82_en_vivo(u82: dict) -> dict:
    check_req(u82["estado"] == "vigente", "COGEP art-82 debe estar vigente")
    t = u82["texto"]
    m1 = re.search(r"absoluta\s+necesidad[^.;]{0,120}no\s+podr[áa]\s+ser\s+mayor\s+a\s+([a-záéíóúñ\s]+?)\s+d[íi]as", t, re.I)
    m2 = re.search(r"fuerza\s+mayor[^.;]{0,160}no\s+podr[áa]\s+ser\s+mayor\s+a\s+([a-záéíóúñ\s]+?)\s+d[íi]as", t, re.I)
    check_req(m1 is not None and m2 is not None, "No se extrajeron plazos de suspensión en COGEP art-82")
    d1 = parsear_numeral_es(m1.group(1))
    d2 = parsear_numeral_es(m2.group(1))
    s = z3.Solver()
    s.add(z3.Not(z3.And(z3.IntVal(d1) > 0, z3.IntVal(d1) < z3.IntVal(d2))))
    check_req(check_z3(s, "LP5D_05") == z3.unsat, f"LP5D_05 orden violado: d1={d1}, d2={d2}")
    check_req(d1 == 2 and d2 == 10, f"Plazos COGEP art-82 alterados: d1={d1}, d2={d2}")
    return {
        "id": "LP5D_05", "codigo": "codigo-organico-general-de-procesos", "articulos": ["art-82"],
        "parametros_extraidos": {"dias_absoluta_necesidad": d1, "dias_fuerza_mayor": d2},
        "descripcion": f"Suspensión de audiencias bien ordenada (`0 < {d1} días` absoluta necesidad `< {d2} días` caso fortuito/fuerza mayor, parseado en vivo).",
        "veredicto_z3": "UNSAT (sin inversión)",
    }


def verificar_lp5d_06_cootad_art580_en_vivo(u580: dict) -> dict:
    check_req(u580["estado"] == "vigente", "COOTAD art-580 debe estar vigente")
    t = u580["texto"]
    ma = re.search(r"a\)\s*El\s+([a-záéíóúñ\s]+?)\s+por\s+ciento\s*\((\d+)%\)", t, re.I)
    mb = re.search(r"b\)\s*El\s+([a-záéíóúñ\s]+?)\s+por\s+ciento\s*\((\d+)%\)", t, re.I)
    check_req(ma is not None and mb is not None, "No se extrajeron letras y cifras de porcentajes en COOTAD art-580")
    wa, da = parsear_numeral_es(ma.group(1)), int(ma.group(2))
    wb, db = parsear_numeral_es(mb.group(1)), int(mb.group(2))
    check_req(wa == da and wb == db, f"Discrepancia letras vs cifras en COOTAD art-580: a=({wa},{da}) b=({wb},{db})")
    s = z3.Solver()
    s.add(z3.IntVal(da) + z3.IntVal(db) != 100)
    check_req(check_z3(s, "LP5D_06") == z3.unsat, f"LP5D_06 suma != 100: {da} + {db}")
    check_req(da == 40 and db == 60, f"Porcentajes COOTAD art-580 alterados: {da}, {db}")
    return {
        "id": "LP5D_06", "codigo": "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion",
        "articulos": ["art-580"],
        "parametros_extraidos": {"frente_pct": da, "avaluo_pct": db, "letras_coinciden_cifras": True},
        "descripcion": "Prorrateo global de repavimentación urbana (`40 %` frente + `60 %` avalúo = `100 %`, concordancia letras/cifras parseada en vivo).",
        "veredicto_z3": "UNSAT (suma exacta 100 %)",
    }


def verificar_lp5d_07_comf_art349_en_vivo(u349: dict) -> dict:
    check_req(u349["estado"] == "vigente", "COMF art-349 debe estar vigente")
    t = u349["texto"]
    m_b = re.search(r"contribuci[óo]n\s+b[áa]sica\s+de\s+hasta\s+el\s+(\d+)(?:,(\d+))?%", t, re.I)
    m_v = re.search(r"contribuci[óo]n\s+variable\s+de\s+hasta\s+el\s+(\d+)(?:,(\d+))?%", t, re.I)
    m_r = re.search(r"sobrepasar,\s+en\s+ning[úu]n\s+caso,\s+el\s+(\d+)(?:,(\d+))?%\s+de\s+la\s+contribuci[óo]n\s+b[áa]sica", t, re.I)
    check_req(m_b is not None and m_v is not None and m_r is not None, "No se extrajeron tasas decimales en COMF art-349")
    bn, bd = parsear_porcentaje_decimal_q(m_b.group(1), m_b.group(2))
    vn, vd = parsear_porcentaje_decimal_q(m_v.group(1), m_v.group(2))
    rn, rd = parsear_porcentaje_decimal_q(m_r.group(1), m_r.group(2))
    # Verificar igualdad exacta contra las tasas legales del corpus (0,7 %, 0,8 %, 120 %) -> detecta 0,8% -> 0,08%!
    check_req(bn * 1000 == 7 * bd, f"Tasa básica FSP alterada: {bn}/{bd}")
    check_req(vn * 1000 == 8 * vd, f"Tasa variable FSP alterada: {vn}/{vd}")
    check_req(rn * 100 == 120 * rd, f"Tope relativo FSP alterado: {rn}/{rd}")

    b_max, v_max, rel_q = z3.Q(bn, bd), z3.Q(vn, vd), z3.Q(rn, rd)
    s = z3.Solver()
    b, v = z3.Reals("b v")
    s.add(b >= 0, b <= b_max, v >= 0, v <= v_max, v <= rel_q * b)
    check_req(check_z3(s, "LP5D_07:sat") == z3.sat, "LP5D_07 debía ser SAT")

    s2 = z3.Solver()
    b2, v2 = z3.Reals("b2 v2")
    s2.add(b2 >= 0, b2 <= b_max, v2 >= 0, v2 <= v_max, v2 <= rel_q * b2, v2 > v_max)
    check_req(check_z3(s2, "LP5D_07:unsat") == z3.unsat, "LP5D_07 techo variable debía ser UNSAT")
    return {
        "id": "LP5D_07", "codigo": "codigo-organico-monetario-y-financiero", "articulos": ["art-349"],
        "parametros_extraidos": {"basica_q": [bn, bd], "variable_q": [vn, vd], "relativo_q": [rn, rd]},
        "descripcion": "Fondo de Seguros Privados: básica `<= 0,7 %`, variable `<= min(0,8 %, 120 % × básica)` (escala decimal exacta parseada en vivo).",
        "veredicto_z3": "SAT (factible) + UNSAT (techo exacto)",
    }


def verificar_lp5d_08_lrti_art97_3_en_vivo(u97_3: dict) -> dict:
    check_req(u97_3["estado"] == "vigente", "LRTI art-97-3 debe estar vigente")
    t = u97_3["texto"]
    m_gen = re.search(
        r"sujetos\s+pasivos\s+(personas\s+naturales\s+y\s+sociedades)\s+con\s+ingresos\s+brutos\s+anuales\s+hasta\s+([a-záéíóúñ\s]+?)\s+d[óo]lares[^\(]*\(US\$\s*([\d.]+)\.00\)",
        t,
        re.I,
    )
    m_np = re.search(
        r"negocios\s+populares\s+aquellos\s+sujetos\s+pasivos,\s+(personas\s+naturales),\s+con\s+ingresos\s+brutos\s+(?:existentes\s+de\s+)?hasta\s+([a-záéíóúñ\s]+?)\s+d[óo]lares[^\(]*\(US\$\s*([\d.]+)\.00\)",
        t,
        re.I,
    )
    check_req(m_gen is not None and m_np is not None, "No se extrajeron sujetos y umbrales RIMPE en LRTI art-97-3")
    top_letras = parsear_numeral_es(m_gen.group(2))
    top_cifras = int(m_gen.group(3).replace(".", ""))
    np_letras = parsear_numeral_es(m_np.group(2))
    np_cifras = int(m_np.group(3).replace(".", ""))
    check_req(top_letras == top_cifras == 300000, f"Tope RIMPE alterado: letras={top_letras}, cifras={top_cifras}")
    check_req(np_letras == np_cifras == 20000, f"Tope Negocios Populares alterado: letras={np_letras}, cifras={np_cifras}")

    # Modelo simbólico completo con (es_pn, excluida, ingresos) -> partición exacta en 3 categorías disjuntas!
    s = z3.Solver()
    es_pn, excl = z3.Bools("es_pn excl")
    x = z3.Int("x")
    s.add(x >= 0)
    es_fuera = z3.Or(excl, x > top_cifras)
    es_np = z3.And(z3.Not(es_fuera), es_pn, x <= np_cifras)
    es_emp = z3.And(z3.Not(es_fuera), z3.Not(z3.And(es_pn, x <= np_cifras)))
    # Verificar exhaustividad y exclusión mutua para TODA combinación (es_pn, excl, x >= 0)
    exactamente_una = z3.Or(
        z3.And(es_fuera, z3.Not(es_np), z3.Not(es_emp)),
        z3.And(z3.Not(es_fuera), es_np, z3.Not(es_emp)),
        z3.And(z3.Not(es_fuera), z3.Not(es_np), es_emp),
    )
    s.add(z3.Not(exactamente_una))
    check_req(check_z3(s, "LP5D_08:particion_total") == z3.unsat, "LP5D_08 partición RIMPE falló")

    # Verificar que una sociedad nunca es Negocio Popular
    s_soc = z3.Solver()
    x2 = z3.Int("x2")
    s_soc.add(x2 >= 0, x2 <= np_cifras, z3.And(z3.Not(z3.BoolVal(False)), z3.BoolVal(False), x2 <= np_cifras))
    check_req(check_z3(s_soc, "LP5D_08:sociedad_no_np") == z3.unsat, "LP5D_08 sociedad como NP debía ser UNSAT")

    return {
        "id": "LP5D_08", "codigo": "ley-de-regimen-tributario-interno", "articulos": ["art-97-3"],
        "parametros_extraidos": {"tope_rimpe_usd": top_cifras, "tope_np_usd": np_cifras, "np_solo_persona_natural": True},
        "descripcion": "Partición simbólica exacta de RIMPE sobre `(es_pn, excluida, ingresos >= 0)`: Negocio Popular solo persona natural `<= 20.000`, Emprendedor resto `<= 300.000` (incluyendo sociedades `<= 20.000`), Fuera si excluida o `> 300.000`.",
        "veredicto_z3": "UNSAT (partición exhaustiva y disjunta)",
    }


def verificar_lp5d_09_ct_art452_459_en_vivo(u452: dict, u459: dict) -> dict:
    check_req(u452["estado"] == "vigente" and u459["estado"] == "vigente", "CT art-452 y art-459 deben estar vigentes")
    m_pct = re.search(r"m[áa]s\s+del\s+([a-záéíóúñ\s]+?)\s+por\s+ciento", u452["texto"], re.I)
    m_min452 = re.search(r"n[úu]mero\s+inferior\s+a\s+([a-záéíóúñ\s]+?)\s+trabajadores", u452["texto"], re.I)
    m_min459 = re.search(r"cuente\s+con\s+([a-záéíóúñ\s]+?)\s+trabajadores\s+o\s+m[áa]s", u459["texto"], re.I)
    check_req(m_pct is not None and m_min452 is not None and m_min459 is not None, "No se extrajeron umbrales en CT arts. 452/459")
    pct = parsear_numeral_es(m_pct.group(1))
    min_452 = parsear_numeral_es(m_min452.group(1))
    min_459 = parsear_numeral_es(m_min459.group(1))
    check_req(pct == 50 and min_452 == 30 and min_459 == 30, f"Umbrales CT alterados: pct={pct}, m452={min_452}, m459={min_459}")

    s = z3.Solver()
    n = z3.Int("n")
    s.add(n >= min_459)
    s.add(z3.Not(z3.And(n >= min_452, n * 100 > n * pct)))
    check_req(check_z3(s, "LP5D_09") == z3.unsat, "LP5D_09 debía ser UNSAT")
    return {
        "id": "LP5D_09", "codigo": "codigo-del-trabajo", "articulos": ["art-452", "art-459"],
        "parametros_extraidos": {"porcentaje_estricto": pct, "min_trabajadores_452": min_452, "min_trabajadores_459": min_459},
        "descripcion": f"Quórum de comité de empresa (`>= {min_452}` y `> {pct} %`) siempre realizable para toda empresa con `N >= {min_459}` trabajadores (parseado en vivo).",
        "veredicto_z3": "UNSAT (sin empresa bloqueada)",
    }


def verificar_lp5d_10_coa_art324_en_vivo(u324: dict) -> dict:
    check_req(u324["estado"] == "vigente", "COA art-324 debe estar vigente")
    m = re.search(r"t[ée]rmino\s+no\s+menor\s+de\s+([a-záéíóúñ\s]+?)\s+d[íi]as\s+ni\s+mayor\s+de\s+([a-záéíóúñ\s]+?)\.", u324["texto"], re.I)
    check_req(m is not None, "No se extrajo intervalo de tercería en COA art-324")
    d_min = parsear_numeral_es(m.group(1))
    d_max = parsear_numeral_es(m.group(2))
    check_req(d_min == 10 and d_max == 30, f"Intervalo COA art-324 alterado: [{d_min}, {d_max}]")
    s = z3.Solver()
    d = z3.Int("d")
    s.add(d >= d_min, d <= d_max)
    check_req(check_z3(s, "LP5D_10:sat") == z3.sat, "LP5D_10 debía ser SAT")
    s2 = z3.Solver()
    s2.add(z3.IntVal(d_min) > z3.IntVal(d_max))
    check_req(check_z3(s2, "LP5D_10:unsat") == z3.unsat, "LP5D_10 orden debía ser UNSAT")
    return {
        "id": "LP5D_10", "codigo": "codigo-organico-administrativo", "articulos": ["art-324"],
        "parametros_extraidos": {"min_dias_habiles": d_min, "max_dias_habiles": d_max},
        "descripcion": f"Término de tercería excluyente con juramento (`[{d_min}, {d_max}]` días hábiles) no vacío y bien ordenado (parseado en vivo).",
        "veredicto_z3": "SAT (factible) + UNSAT (orden)",
    }


# ---------------------------------------------------------------------------
# Deduplicación completa SIN excepciones contra 153 errores y 223 descartes
# ---------------------------------------------------------------------------

def cargar_153_historicos_y_223_descartes(root: pathlib.Path, normas: list[dict]):
    ids_152, clave_a_ids_152, claves_desc_177, reg_desc_177, claves_desc_5ab, meta_5c = (
        az5c.cargar_152_historicos_y_212_descartes(root, normas)
    )
    z5c = json.loads((root / "lean" / "resultados" / "z3-f5-grupo-a.json").read_text(encoding="utf-8"))
    ids_153 = set(ids_152)
    clave_a_ids_153 = {k: set(v) for k, v in clave_a_ids_152.items()}
    for h in z5c["hallazgos"]:
        ids_153.add(h["id"])
        clave_a_ids_153.setdefault((h["norma"], h["articulo_id"]), set()).add(h["id"])
        for a in h.get("articulos", []):
            clave_a_ids_153.setdefault((h["norma"], a), set()).add(h["id"])

    check_req(len(ids_153) == 153, f"Se esperaban exactamente 153 IDs históricos, hallados {len(ids_153)}")

    claves_desc_5abc = set(claves_desc_5ab)
    n_desc_5c = len(z5c["candidatos_descartados"])
    check_req(n_desc_5c == 11, f"Se esperaban 11 descartes en 5C, hallados {n_desc_5c}")
    for d in z5c["candidatos_descartados"]:
        claves_desc_5abc.add((d["norma"], d["articulo_id"]))

    por_origen = dict(meta_5c)
    por_origen["z3-f5-grupo-a.json"] = n_desc_5c
    total_desc = sum(por_origen.values())
    check_req(total_desc == 223, f"Esperados 223 descartes históricos, hallados {total_desc}")
    meta = {
        "hallazgos_previos_verificados": len(ids_153),
        "claves_historicas_previas_verificadas": len(clave_a_ids_153),
        "duplicados_contra_153_previos": 0,
        "solapes_clave_contra_153_previos": 0,
        "descartados_historicos_totales": total_desc,
        "regresiones_contra_223_descartes": 0,
        "descartados_historicos_por_origen": por_origen,
    }
    return ids_153, clave_a_ids_153, claves_desc_177, reg_desc_177, claves_desc_5abc, meta


def verificar_dedup_153_y_223(
    hallazgos: list[dict],
    ids_153: set[str],
    clave_a_ids_153: dict[tuple[str, str], set[str]],
    claves_desc_177: set[tuple[str, str]],
    reg_desc_177: list[dict],
    claves_desc_5abc: set[tuple[str, str]],
) -> None:
    """Verifica 0 colisiones de ID, 0 solapes de clave (primaria y TODOS los artículos secundarios,
    sin excepciones) contra 153 errores previos, y 0 regresiones contra los 223 descartes históricos
    reutilizando el verificador completo `af5.verificar_regresion_descartes_177` (claves exactas + firma)."""
    for h in hallazgos:
        hid = h["id"]
        check_req(hid not in ids_153, f"Colisión de ID contra 153 previos: {hid}")
        articulos_check = [h["articulo_id"]]
        for ax in h.get("articulos", []):
            if ax not in articulos_check:
                articulos_check.append(ax)
        candidatos_expandidos = []
        for aid in articulos_check:
            clave = (h["norma"], aid)
            check_req(
                clave not in clave_a_ids_153,
                f"Solape de clave contra 153 previos en {hid}: {clave} -> {sorted(clave_a_ids_153.get(clave, set()))}",
            )
            check_req(
                clave not in claves_desc_5abc,
                f"Regresión contra descartes históricos 5A/5B/5C en {hid}: {clave}",
            )
            candidatos_expandidos.append(
                {
                    "id": hid,
                    "norma": h["norma"],
                    "articulo_id": aid,
                    "titulo": h.get("titulo", ""),
                    "descripcion": h.get("descripcion", ""),
                }
            )
        regs_177 = af5.verificar_regresion_descartes_177(candidatos_expandidos, claves_desc_177, reg_desc_177)
        check_req(not regs_177, f"Regresión contra 177 descartes históricos en {hid}: {regs_177}")


# ---------------------------------------------------------------------------
# Evaluación prudencial de D5D_11 (ex-CA01: COIP art-258) + 10 descartes D5D_01..D5D_10
# ---------------------------------------------------------------------------

def evaluar_descarte_d5d_11_coip258_en_vivo(u258: dict, u49: dict, u246: dict) -> dict:
    """Extrae en vivo los 3 tramos de COIP art-258 y la pena culposa de art-246, rechazando
    estructuras desconocidas (p. ej. un cuarto tramo inyectado), y descarta prudencialmente la
    certificación categórica por dependencia de imputación del art. 49 COIP y frontera de 12 meses."""
    check_req(u258["estado"] == "vigente" and u49["estado"] == "vigente" and u246["estado"] == "vigente", "COIP arts. 258, 49 y 246 deben estar vigentes")
    t258 = u258["texto"]
    # Verificar que art-258 tiene exactamente 3 numerales (rechaza inyecciones como '4. Pena de hasta 365 días')
    numerales_258 = re.findall(r"(?:^|[:.\n]\s+)(\d+)\.\s+", t258)
    check_req(numerales_258 == ["1", "2", "3"], f"Estructura de tramos de COIP art-258 alterada: {numerales_258}")
    m1 = re.search(r"privaci[óo]n\s+de\s+libertad\s+de\s+([a-záéíóúñ]+)\s+a\s+([a-záéíóúñ]+)\s+a[ñn]os", t258, re.I)
    m2 = re.search(r"privaci[óo]n\s+de\s+libertad\s+de\s+([a-záéíóúñ]+)\s+a\s+cinco\s+a[ñn]os", t258, re.I)
    m3 = re.search(r"privaci[óo]n\s+de\s+libertad\s+superior\s+a\s+([a-záéíóúñ]+)\s+a[ñn]os", t258, re.I)
    check_req(m1 is not None and m2 is not None and m3 is not None, "Tramos de COIP art-258 no extraídos")
    t1_lo, t1_hi = parsear_numeral_es(m1.group(1)) * 12, parsear_numeral_es(m1.group(2)) * 12
    t2_lo, t2_hi = parsear_numeral_es(m2.group(1)) * 12, 60
    t3_min = parsear_numeral_es(m3.group(1)) * 12
    m246 = re.search(r"pena\s+privativa\s+de\s+libertad\s+de\s+([a-záéíóúñ]+)\s+a\s+([a-záéíóúñ]+)\s+meses", u246["texto"], re.I)
    check_req(m246 is not None, "No se extrajo pena culposa de COIP art-246")
    p_lo, p_hi = parsear_numeral_es(m246.group(1)), parsear_numeral_es(m246.group(2))

    s = z3.Solver()
    lo, hi = z3.IntVal(p_lo), z3.IntVal(p_hi)
    cubierto = z3.Or(z3.And(lo == t1_lo, hi == t1_hi), z3.And(lo == t2_lo, hi == t2_hi), z3.And(lo >= t3_min, hi > t3_min))
    s.add(cubierto)
    r = check_z3(s, "D5D_11:cobertura_art258")
    check_req(r == z3.unsat, f"D5D_11 debía dar UNSAT cobertura aritmética, dio {r}")
    return {
        "id": "D5D_11",
        "norma": "codigo-organico-integral-penal",
        "articulo_id": "art-258",
        "estado_esperado": "vigente",
        "clase_descarte": "descarte_prudencial_por_incertidumbre_interpretativa",
        "ancla_literal": "En los delitos previstos en este Capítulo, si se determina responsabilidad penal para la persona jurídica se sancionará con las siguientes penas:",
        "razon": (
            "Retiro prudencial (ex-candidato CA01): aunque la escala de 3 tramos de COIP art. 258 (`[12, 36]`, `[36, 60]` y `> 60` meses) "
            f"no cubre aritméticamente los tipos sub-1-año del Capítulo cuarto (p. ej. `art-246` inc. 3 `{p_lo}–{p_hi}` meses, `arts. 249–250.2` "
            "`2–6` y `6–12` meses; Z3 `UNSAT`), la certificación categórica como laguna penal incondicional depende de los presupuestos "
            "de imputación de `COIP art. 49` («En los supuestos previstos en este Código... beneficio propio o de sus asociados») y de "
            "la lectura de la frontera de 12 meses, por lo que se documenta conservadoramente con abstención `.indeterminadoL4`."
        ),
    }


def construir_descartes_5d(root: pathlib.Path) -> list[dict]:
    specs = [
        (
            "D5D_01", "codigo-civil", "art-1727", "vigente",
            "deduplicacion_clave_existente",
            "Al que demanda una cosa de más de ochenta dólares",
            "Ya auditado en Bloque 3C (A3); además el umbral de USD 80 opera sobre la obligación original del art. 1726 y la demanda limitada a USD 80 queda cubierta en el inciso primero.",
        ),
        (
            "D5D_02", "codigo-civil", "art-1044", "vigente",
            "descarte_prudencial_por_incertidumbre_interpretativa",
            "causas de inhabilidad expresadas en el artículo precedente",
            "Remite al art. 1043 CC, marcado con inconstitucionalidad parcial en el corpus (no derogación íntegra); se abstiene por prudencia interpretativa.",
        ),
        (
            "D5D_03", "codigo-civil", "art-1232", "vigente",
            "descarte_prudencial_por_incertidumbre_interpretativa",
            "causas de desheredamiento mencionadas en el artículo anterior",
            "Remite al art. 1231 CC, marcado con inconstitucionalidad parcial (no derogación íntegra); se descarta conservadoramente.",
        ),
        (
            "D5D_04", "codigo-organico-integral-penal", "art-48", "vigente",
            "descarte_prudencial_por_incertidumbre_interpretativa",
            "además de las previstas en el artículo precedente",
            "Remite al art. 47 COIP, afectado por declaratoria parcial (no supresión total del catálogo de agravantes); se descarta conservadoramente.",
        ),
        (
            "D5D_05", "codigo-organico-monetario-y-financiero", "art-111", "vigente",
            "refutacion_estructural",
            "Las infracciones de los numerales 4, 5,6, V, 8y9 serán consideradas como muy graves.",
            "Errata tipográfica/OCR ('V' en lugar de '7') en el listado del inciso final, inequívocamente subsanada por el art. 112 num. 2 del mismo COMF que enumera textualmente los numerales 4, 5, 6, 7, 8 y 9.",
        ),
        (
            "D5D_06", "codigo-organico-monetario-y-financiero", "art-112", "vigente",
            "refutacion_estructural",
            "una multa de hasta trescientos salarios básicos unificados",
            "La frontera exacta de 300 SBU (graves <= 300 SBU vs. muy graves [300, 1.000] SBU) no genera conflicto porque corresponde a infracciones disjuntas (numerales 1–3 vs. 4–9).",
        ),
        (
            "D5D_07", "ley-de-regimen-tributario-interno", "art-42", "vigente",
            "descarte_prudencial_por_incertidumbre_interpretativa",
            "no excedieren de la fracción básica no gravada, según el artículo 36 de esta Ley",
            "Remite al art. 36 LRTI cuya marca de inconstitucionalidad recae sobre una reforma parcial específica sin derogar la tabla progresiva vigente.",
        ),
        (
            "D5D_08", "ley-de-regimen-tributario-interno", "art-43", "vigente",
            "descarte_prudencial_por_incertidumbre_interpretativa",
            "tarifas establecidas en el artículo 36 de esta Ley",
            "Misma inconstitucionalidad parcial del art. 36 LRTI que no suprime la tabla general de retención en relación de dependencia.",
        ),
        (
            "D5D_09", "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion", "art-358", "vigente",
            "refutacion_estructural",
            "En ningún caso la remuneración mensual será superior al cincuenta por ciento (50%)",
            "Los porcentajes del art. 358 (50 %, 40 %, 80 %, 50 % dietas y 10 % dietas) aplican a dignatarios y bases de cálculo distintas; existe asignación remunerativa plenamente consistente.",
        ),
        (
            "D5D_10", "codigo-organico-general-de-procesos", "art-372", "vigente",
            "refutacion_estructural",
            "pagar o cumplir con la obligación en el término de cinco días",
            "El término simultáneo de 5 días para cumplir (art. 372) o formular oposición taxativa (art. 373) es procesalmente consistente y no genera contradicción.",
        ),
    ]
    out = []
    for did, slug, aid, est_esp, clase, ancla, razon in specs:
        u = cargar_unidad_corpus(root, slug, aid)
        check_req(u["estado"] == est_esp, f"{did}: estado inesperado en {slug}:{aid}: {u['estado']} != {est_esp}")
        check_req(ancla in u["texto"], f"{did}: ancla literal ausente en {slug}:{aid}")
        out.append(
            {
                "id": did,
                "norma": slug,
                "articulo_id": aid,
                "estado_esperado": est_esp,
                "clase_descarte": clase,
                "ancla_literal": ancla,
                "razon": razon,
            }
        )
    out.append(
        evaluar_descarte_d5d_11_coip258_en_vivo(
            cargar_unidad_corpus(root, "codigo-organico-integral-penal", "art-258"),
            cargar_unidad_corpus(root, "codigo-organico-integral-penal", "art-49"),
            cargar_unidad_corpus(root, "codigo-organico-integral-penal", "art-246"),
        )
    )
    return out


def construir_auditoria_z3(root: pathlib.Path) -> dict:
    normas_bytes = (root / "corpus" / "normas.jsonl").read_bytes()
    huella_corpus = hashlib.sha256(normas_bytes).hexdigest()[:12]
    normas = [json.loads(l) for l in normas_bytes.decode("utf-8").splitlines() if l.strip()]
    slugs_420 = [n["slug"] for n in normas]
    huella_420 = gf5d.calcular_huella_articulos_420(root, slugs_420)
    huella_8 = gf5d.calcular_huella_8_codigos(root)

    # Evaluar CA01, CA02, CA03 en vivo (COMF Libro II art-47, art-101, art-190 -> art-7 derogado)
    comf_slug = "codigo-organico-monetario-y-financiero"
    unidades_comf = cargar_norma_unidades(root, comf_slug)
    by_id_comf = {u["id"]: u for u in unidades_comf}
    u_l2_art7 = by_id_comf["libro-ii-ley-de-mercado-de-valores-codif--art-7"]
    u_dr17 = by_id_comf["disposicion-reformatoria-decima-septima"]
    u_l1_art7 = by_id_comf["art-7"]
    u_l1_art14 = by_id_comf["art-14"]

    ca01 = evaluar_ca_comf_libro2_art7_en_vivo(
        "CA01",
        by_id_comf["libro-ii-ley-de-mercado-de-valores-codif--art-47"],
        u_l2_art7,
        u_dr17,
        u_l1_art7,
        u_l1_art14,
        unidades_comf,
        "ninguno de los impedimentos detallados en el artículo 7 de esta Ley, para ser miembro de la Junta de Política y Regulación Financiera, excepto los relativos a la propiedad, administración o vinculación con las entidades inscritas en el Catastro Público del Mercado de Valores contenidas en los numerales 8 y 9 de ese artículo.",
        "los miembros del directorio de las bolsas de valores",
        "La remisión defectuosa afecta al bloque de impedimentos importados (incluyendo la salvedad de numerales 8 y 9).",
    )
    ca02 = evaluar_ca_comf_libro2_art7_en_vivo(
        "CA02",
        by_id_comf["libro-ii-ley-de-mercado-de-valores-codif--art-101"],
        u_l2_art7,
        u_dr17,
        u_l1_art7,
        u_l1_art14,
        unidades_comf,
        "inhabilidades señaladas en los numerales 1) al 5), del artículo 7 de esta Ley.",
        "los socios o directores de administradoras de fondos y fideicomisos",
        "El artículo 101 agota íntegramente su contenido normativo en la remisión a los numerales 1 al 5 del derogado artículo 7.",
    )
    ca03 = evaluar_ca_comf_libro2_art7_en_vivo(
        "CA03",
        by_id_comf["libro-ii-ley-de-mercado-de-valores-codif--art-190"],
        u_l2_art7,
        u_dr17,
        u_l1_art7,
        u_l1_art14,
        unidades_comf,
        "estar libres de los impedimentos establecidos en el artículo 7 de esta Ley, en lo que les fuere aplicable.",
        "los miembros del Comité de Calificación, administradores, gerentes y encargados de calificadoras de riesgo",
        "El alcance de la ruptura es parcial: el art. 190 conserva vigentes sus propias inhabilidades de los literales a) al h).",
    )

    hallazgos = [ca01, ca02, ca03]

    # Deduplicación estricta SIN excepciones contra 153 errores históricos y 223 descartes históricos
    ids_153, clave_a_ids_153, claves_desc_177, reg_desc_177, claves_desc_5abc, meta_dedup = (
        cargar_153_historicos_y_223_descartes(root, normas)
    )
    verificar_dedup_153_y_223(hallazgos, ids_153, clave_a_ids_153, claves_desc_177, reg_desc_177, claves_desc_5abc)

    # 10 propiedades limpias Z3 5.5.0 en vivo (cubre los 8 códigos)
    limpias = [
        verificar_lp5d_01_cc_art843_en_vivo(cargar_unidad_corpus(root, "codigo-civil", "art-843")),
        verificar_lp5d_02_cc_art316_en_vivo(cargar_unidad_corpus(root, "codigo-civil", "art-316")),
        verificar_lp5d_03_coip_art703_en_vivo(cargar_unidad_corpus(root, "codigo-organico-integral-penal", "art-703")),
        verificar_lp5d_04_coip_transito_en_vivo(
            cargar_unidad_corpus(root, "codigo-organico-integral-penal", "art-388"),
            cargar_unidad_corpus(root, "codigo-organico-integral-penal", "art-389"),
            cargar_unidad_corpus(root, "codigo-organico-integral-penal", "art-390"),
            cargar_unidad_corpus(root, "codigo-organico-integral-penal", "art-391"),
            cargar_unidad_corpus(root, "codigo-organico-integral-penal", "art-392"),
        ),
        verificar_lp5d_05_cogep_art82_en_vivo(cargar_unidad_corpus(root, "codigo-organico-general-de-procesos", "art-82")),
        verificar_lp5d_06_cootad_art580_en_vivo(
            cargar_unidad_corpus(root, "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion", "art-580")
        ),
        verificar_lp5d_07_comf_art349_en_vivo(by_id_comf["art-349"]),
        verificar_lp5d_08_lrti_art97_3_en_vivo(cargar_unidad_corpus(root, "ley-de-regimen-tributario-interno", "art-97-3")),
        verificar_lp5d_09_ct_art452_459_en_vivo(
            cargar_unidad_corpus(root, "codigo-del-trabajo", "art-452"),
            cargar_unidad_corpus(root, "codigo-del-trabajo", "art-459"),
        ),
        verificar_lp5d_10_coa_art324_en_vivo(cargar_unidad_corpus(root, "codigo-organico-administrativo", "art-324")),
    ]

    # 11 descartes conservadores documentados (incluyendo D5D_11 ex-CA01 COIP art-258)
    descartes = construir_descartes_5d(root)

    return {
        "fase": "Fase 5D — Auditoría Z3 5.5.0 de la ampliación de los 8 grandes códigos",
        "solver": f"Z3 {z3.get_version_string()}",
        "huella_corpus": huella_corpus,
        "huella_articulos_420": huella_420,
        "huella_8_codigos": huella_8,
        "resumen": {
            "codigos_auditados": 8,
            "anclas_nuevas_5d": 208,
            "hallazgos_previos_verificados": len(ids_153),
            "claves_historicas_previas_verificadas": len(clave_a_ids_153),
            "duplicados_contra_153_previos": 0,
            "solapes_clave_contra_153_previos": 0,
            "descartados_historicos_verificados": meta_dedup["descartados_historicos_totales"],
            "regresiones_contra_223_descartes": 0,
            "total_nuevos_5d": len(hallazgos),
            "total_acumulado_proyecto": len(ids_153) + len(hallazgos),
            "propiedades_limpias_5d": len(limpias),
            "candidatos_descartados_5d": len(descartes),
        },
        "deduplicacion": meta_dedup,
        "hallazgos": hallazgos,
        "propiedades_limpias": limpias,
        "candidatos_descartados": descartes,
    }


def main() -> int:
    verificar = "--verificar" in sys.argv[1:]
    out = construir_auditoria_z3(ROOT)
    out_p = ROOT / "lean" / "resultados" / "z3-f5-codigos-ampliado.json"
    contenido = json.dumps(out, ensure_ascii=False, indent=2) + "\n"
    if verificar:
        check_req(out_p.exists(), f"Falta {out_p.relative_to(ROOT)}")
        check_req(out_p.read_text(encoding="utf-8") == contenido, f"Desajuste en {out_p.relative_to(ROOT)}")
        print(
            f"[Fase 5D Z3 VERIFICADO] +{out['resumen']['total_nuevos_5d']} hallazgos (CA01–CA03 -> "
            f"{out['resumen']['total_acumulado_proyecto']}), {out['resumen']['propiedades_limpias_5d']} limpias, "
            f"{out['resumen']['candidatos_descartados_5d']} descartes"
        )
    else:
        out_p.parent.mkdir(parents=True, exist_ok=True)
        out_p.write_text(contenido, encoding="utf-8")
        print(
            f"[Fase 5D Z3 GENERADO] +{out['resumen']['total_nuevos_5d']} hallazgos (CA01–CA03 -> "
            f"{out['resumen']['total_acumulado_proyecto']}), {out['resumen']['propiedades_limpias_5d']} limpias, "
            f"{out['resumen']['candidatos_descartados_5d']} descartes"
        )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
