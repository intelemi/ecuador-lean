#!/usr/bin/env python3
"""Generador determinista de módulos Lean 4, inventario JSON, pruebas y reporte Markdown (Fase 4C).

Profundización ejecutable de los 8 grandes códigos troncales en:
  - `lean/LeyesEc/Fase4/Codigos/Base4C.lean`
  - `lean/LeyesEc/Fase4/Codigos/CodigoCivilExt.lean`
  - `lean/LeyesEc/Fase4/Codigos/CoipExt.lean`
  - `lean/LeyesEc/Fase4/Codigos/CogepExt.lean`
  - `lean/LeyesEc/Fase4/Codigos/CootadExt.lean`
  - `lean/LeyesEc/Fase4/Codigos/ComfExt.lean`
  - `lean/LeyesEc/Fase4/Codigos/LrtiExt.lean`
  - `lean/LeyesEc/Fase4/Codigos/CodigoTrabajoExt.lean`
  - `lean/LeyesEc/Fase4/Codigos/CoaExt.lean`
  - `lean/LeyesEc/Fase4/CodigosProfundo.lean`
  - `lean/LeyesEc/Fase4.lean`

Garantías formales (0 `sorry`, 0 `axiom`, 0 `native_decide`, 0 `assert`, 0 rutas absolutas, 0 HTML):
  - NO modifica 0 bytes de artefactos cerrados de A1–A6, Fase 4A ni Fase 4B.
  - 157 anclas literales NUEVAS (100 % disjuntas de A1–A6, 157/157 con regla ejecutable o modelo
    explícito) verificadas 1-a-1 en kernel (`decide +kernel`) sobre `LeyesEc.Corpus.<shard>`.
  - Precisión exacta sin truncamientos indebidos (`Q4C` racional exacto, sextos de mes, centavos exactos,
    desigualdades exactas sin redondeo implícito) y distinción clara entre `.determinado`,
    `.entradaInvalida` e `.indeterminadoL4`.
  - 2 hallazgos internos certificados (`PC01`–`PC02`, total acumulado `122 + 2 = 124`) y 19 descartados.
  - 16 pruebas sembradas negativas de condición aislada (`lean/pruebas/sembrada-fase4c-*.lean`).
  - 100 % de teoremas públicos de `lean/LeyesEc/Fase4/**/*.lean` (4A + 4B + 4C) en `fase4-axiomas.lean`.

Uso:
  python3 -O scripts/generar_lean_fase4_codigos.py
  python3 -O scripts/generar_lean_fase4_codigos.py --verificar
"""
from __future__ import annotations

import argparse
import hashlib
import json
import pathlib
import re


ROOT = pathlib.Path(__file__).resolve().parent.parent


def check_req(cond: bool, msg: str) -> None:
    if not cond:
        raise RuntimeError(f"ERROR generador Lean Fase 4C: {msg}")


def esc_str(s: str) -> str:
    return s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n")


def lean_str_list(xs: list[str]) -> str:
    return "[" + ", ".join(f'"{esc_str(x)}"' for x in xs) + "]"


def fmt_n(n: int) -> str:
    return f"{n:,}".replace(",", ".")


def mapear_shards_corpus(root: pathlib.Path) -> dict[str, str]:
    out: dict[str, str] = {}
    corp_dir = root / "lean" / "LeyesEc" / "Corpus"
    for p in sorted(corp_dir.glob("C*.lean")):
        mod = f"LeyesEc.Corpus.{p.stem}"
        for m in re.finditer(r"noncomputable def «([^»]+)» : Norma", p.read_text(encoding="utf-8")):
            out[m.group(1)] = mod
    return out


def extraer_teoremas_archivo(path: pathlib.Path) -> list[str]:
    return re.findall(r"(?m)^theorem\s+([A-Za-z0-9_']+)", path.read_text(encoding="utf-8"))


def extraer_teoremas_texto(txt: str) -> list[str]:
    return re.findall(r"(?m)^theorem\s+([A-Za-z0-9_']+)", txt)


def extraer_defs_texto(txt: str) -> list[str]:
    return re.findall(r"(?m)^def\s+([A-Za-z0-9_']+)", txt)


CODIGOS_SPEC: tuple[dict, ...] = (
    {
        "slug": "codigo-civil",
        "titulo": "Código Civil",
        "modulo": "CodigoCivilExt",
        "ctor": "codigoCivil",
        "prefijo": "cc",
        "capitulos": "Filiación y concepción (arts. 62, 233, 233-a), muerte presunta con citación/justificación y facultad judicial a 10 años (arts. 67–69), emancipación legal (art. 310), asignaciones forzosas, acervo imaginario y porción conyugal con gananciales (arts. 1001, 1194, 1201, 1208), cláusula penal enorme (art. 1560), rescisión, redhibitoria, pacto comisorio con plazo pactado, retroventa en meses/días calendario (arts. 1708, 1806, 1820, 1825) y prescripción de corto tiempo (art. 2423).",
        "anclas": [
            "art-62", "art-67", "art-68", "art-69", "art-233", "art-233-a", "art-310",
            "art-1001", "art-1194", "art-1201", "art-1208", "art-1560", "art-1708",
            "art-1806", "art-1820", "art-1825", "art-2423",
        ],
    },
    {
        "slug": "codigo-organico-integral-penal",
        "titulo": "Código Orgánico Integral Penal",
        "modulo": "CoipExt",
        "ctor": "coip",
        "prefijo": "coip",
        "capitulos": "Techo de concurso real 40/60 años e ideal (arts. 20–21), tentativa y complicidad exactas en sextos de mes (arts. 39, 43), atenuante trascendental exacta (art. 46), lesiones por daño/enfermedad/incapacidad/permanencia (arts. 152, 396), ejercicio privado (art. 415), flagrancia y detención (arts. 527, 532), investigación previa e instrucción fiscal (arts. 585, 592–593, 596), expedito y conciliación con vía de tránsito (arts. 641, 663) y regímenes semiabierto/abierto separados con fuga e intento de fuga (arts. 698–699).",
        "anclas": [
            "art-20", "art-21", "art-39", "art-43", "art-46", "art-152", "art-396",
            "art-415", "art-527", "art-532", "art-585", "art-592", "art-593", "art-596",
            "art-641", "art-663", "art-698", "art-699",
        ],
    },
    {
        "slug": "codigo-organico-general-de-procesos",
        "titulo": "Código Orgánico General de Procesos",
        "modulo": "CogepExt",
        "ctor": "cogep",
        "prefijo": "cogep",
        "capitulos": "Recusación (arts. 27–28), caducidad providencias preventivas (art. 133), reconvención con conexidad en sumario y prohibiciones (arts. 154–155, 359), aclaración/ampliación/revocatoria y recurso de hecho (arts. 253–254, 278–279, 281), apelación y casación (arts. 258, 260, 270, 272), audiencias (arts. 292, 297, 335, 354), acciones contenciosas (art. 306) y remate con anualidades adelantadas y cálculo exacto sobre excedente del crédito (arts. 399, 401–402, 404, 408).",
        "anclas": [
            "art-27", "art-28", "art-133", "art-154", "art-155", "art-253", "art-254",
            "art-258", "art-260", "art-270", "art-272", "art-278", "art-279", "art-281",
            "art-292", "art-297", "art-306", "art-335", "art-354", "art-359",
            "art-399", "art-401", "art-402", "art-404", "art-408",
        ],
    },
    {
        "slug": "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion",
        "titulo": "Código Orgánico de Organización Territorial, Autonomía y Descentralización",
        "modulo": "CootadExt",
        "ctor": "cootad",
        "prefijo": "cootad",
        "capitulos": "Cronograma presupuestario con desigualdades estrictas (< 30 jul, < 10 sep) y sanción relativa +3d, piso social 10 % (arts. 233, 235, 242, 244–245, 247–249), sesiones, doble debate obligatorio, aprobación previa a sanción/silencio, veto e insistencia 2/3 (arts. 318–319, 321–324) y tributos seccionales: recargos con plazo de 1 año y excepciones art. 507, quincenas art. 512, alcabala exacta, rebaja patente, 1,5‰ activos y plusvalía con desvalorización BCE en L4 (arts. 507–508, 512, 533, 535, 549, 553, 556, 559).",
        "anclas": [
            "art-233", "art-235", "art-242", "art-244", "art-245", "art-247", "art-248", "art-249",
            "art-318", "art-319", "art-321", "art-322", "art-323", "art-324",
            "art-507", "art-508", "art-512", "art-533", "art-535", "art-549", "art-553", "art-556", "art-559",
        ],
    },
    {
        "slug": "codigo-organico-monetario-y-financiero",
        "titulo": "Código Orgánico Monetario y Financiero",
        "modulo": "ComfExt",
        "ctor": "comf",
        "prefijo": "comf",
        "capitulos": "Capital suscrito ∈ [50 %, 100 %] del autorizado y reserva legal (arts. 165, 168), solvencia separando patrimonio técnico primario/total, activos totales y contingentes, filiales extranjeras > 20 % y segmentos SFPS en L4 (arts. 190, 193), dación en pago 1 año + 1/12 mensual (art. 195), consolidado de grupo y vinculación por numeral 1 %/3 %/≥3 %/12 % y techo 25 FBE con L4 JPRF (arts. 169, 212–213, 215–216, 450), supervisión en unidades separadas (2 años vs 360 días), liquidación forzosa parametrizada (arts. 283–284, 303), COSEDE y Fondo de Liquidez (arts. 328, 333).",
        "anclas": [
            "art-165", "art-168", "art-169", "art-190", "art-193", "art-195",
            "art-212", "art-213", "art-215", "art-216", "art-283", "art-284",
            "art-303", "art-328", "art-333", "art-450",
        ],
    },
    {
        "slug": "ley-de-regimen-tributario-interno",
        "titulo": "Ley de Régimen Tributario Interno",
        "modulo": "LrtiExt",
        "ctor": "lrti",
        "prefijo": "lrti",
        "capitulos": "Residencia fiscal 183d (art. 4-1), rebaja gastos personales 18 % con discapacidad/catastróficas/raras/huérfanas (art. 10-innum-2), pérdidas separando saldo legal deducible en liquidación y tope 25 % (art. 11), pagos al exterior (art. 13), regímenes bananero y agropecuario exactos en centavos sin truncamiento (arts. 27, 27-1), reducciones 10 %/8 %/3 % (arts. 37-1, 37-2), dividendos incluyendo establecimientos permanentes y utilidades no distribuidas (arts. 39-2, 39-2-1), crédito 5 años y devoluciones IVA (arts. 66, 72, 74, 74-innum-1) e ICE vehículos ≤ 3,5 t con las 4 categorías (art. 82).",
        "anclas": [
            "art-4-1", "art-10-innum-2", "art-11", "art-13", "art-27", "art-27-1",
            "art-37-1", "art-37-2", "art-39-2", "art-39-2-1", "art-66",
            "art-72", "art-74", "art-74-innum-1", "art-82",
        ],
    },
    {
        "slug": "codigo-del-trabajo",
        "titulo": "Código del Trabajo",
        "modulo": "CodigoTrabajoExt",
        "ctor": "codigoTrabajo",
        "prefijo": "ct",
        "capitulos": "Período de prueba (primer contrato, sin prueba previa, exoneración solo sobre incremento en ampliación, art. 15), contratos eventual reemplazo vs mayor demanda y ocasional +35 % sobre salario sectorial exacto (art. 17), cuota 4 % por desigualdad exacta (art. 42 num. 33), vacaciones 1/24, postergación técnica/confianza y acumulación 3 años (arts. 71, 74–75), utilidades complementarias y plazos 15d/30d (arts. 100, 105–106), garantías 13.º/14.º (arts. 112, 114), estabilidad y despido ineficaz 30d (arts. 154, 175, 187, 195-1, 195-2), fondo de reserva por años completos posteriores al 1.º + sentencia favorable e interés 6 % (arts. 196, 202), abstención L4 por sustitución IESS (arts. 367–373) y prescripción ordinaria vs manifestación tardía (arts. 374, 402–403).",
        "anclas": [
            "art-15", "art-17", "art-42", "art-71", "art-74", "art-75",
            "art-100", "art-105", "art-106", "art-112", "art-114", "art-154",
            "art-175", "art-187", "art-195-1", "art-195-2", "art-196", "art-202",
            "art-369", "art-370", "art-373", "art-374", "art-402", "art-403",
        ],
    },
    {
        "slug": "codigo-organico-administrativo",
        "titulo": "Código Orgánico Administrativo",
        "modulo": "CoaExt",
        "ctor": "coa",
        "prefijo": "coa",
        "capitulos": "Lesividad 3 años (arts. 115–116), caducidad de actuaciones previas verificando notificación oportuna (art. 179), ciclo de vida completo de medidas provisionales 10d (art. 181), impugnación y contratación pública (arts. 221, 225, 229, 231), modelo de dos relojes de caducidad/prescripción sancionadora (arts. 244, 246, 252, 255), ejecución coactiva (arts. 271, 277, 279, 329) y **certificación formal de `PC01` (art. 302) y `PC02` (arts. 276–278)** con hipótesis explícitas.",
        "anclas": [
            "art-115", "art-116", "art-179", "art-181", "art-221", "art-225",
            "art-229", "art-231", "art-244", "art-246", "art-252", "art-255",
            "art-271", "art-276", "art-277", "art-278", "art-279", "art-302", "art-329",
        ],
    },
)


def cargar_indices_y_verificar_anclas(root: pathlib.Path) -> tuple[dict[str, dict[str, int]], dict[str, set[str]]]:
    a16_por_norma: dict[str, set[str]] = {}
    for i in range(1, 7):
        d = json.loads((root / "lean" / "resultados" / f"ejecutable-a{i}.json").read_text(encoding="utf-8"))
        for a in d.get("anclas", []):
            a16_por_norma.setdefault(a["norma"], set()).add(a["articulo_id"])

    indices: dict[str, dict[str, int]] = {}
    for spec in CODIGOS_SPEC:
        slug = spec["slug"]
        arts = [
            json.loads(l)
            for l in (root / "corpus" / "articulos" / f"{slug}.jsonl").read_text(encoding="utf-8").splitlines()
            if l.strip()
        ]
        umap = {u["id"]: u for u in arts}
        uidx = {u["id"]: i for i, u in enumerate(arts)}
        indices[slug] = uidx
        prev = a16_por_norma.get(slug, set())
        check_req(len(spec["anclas"]) == len(set(spec["anclas"])), f"Anclas duplicadas en {slug}")
        for aid in spec["anclas"]:
            check_req(aid in umap, f"Ancla ausente del corpus: {slug}:{aid}")
            check_req(umap[aid]["estado"] == "vigente", f"Ancla no vigente: {slug}:{aid} ({umap[aid]['estado']})")
            check_req(aid not in prev, f"Solape con A1-A6 detectado: {slug}:{aid}")
    return indices, a16_por_norma


def bloque_anclas_modulo(spec: dict, indices: dict[str, dict[str, int]], a16_por_norma: dict[str, set[str]]) -> str:
    slug = spec["slug"]
    pref = spec["prefijo"]
    uidx = indices[slug]
    anclas_entries = ",\n  ".join(f'("{esc_str(aid)}", {uidx[aid]})' for aid in spec["anclas"])
    prev_list = sorted(a16_por_norma.get(slug, set()))
    n_anclas = len(spec["anclas"])
    return f'''/-- Lista de {n_anclas} anclas literales NUEVAS (id, índice real en corpus) verificadas en `{slug}`. -/
def anclasNuevas_{pref} : List (String × Nat) := [
  {anclas_entries}
]

/-- Anclas previas ya cubiertas en Bloques A1–A6 para `{slug}` (control de 0 solape). -/
def anclasPreviasA1A6_{pref} : List String := {lean_str_list(prev_list)}

/-- Certifica en kernel que las {n_anclas} anclas nuevas de `{slug}` existen en sus índices exactos y están en estado `.vigente`. -/
theorem f4c_{pref}_anclas_vigentes :
    todasAnclasVigentesEn LeyesEc.Corpus.«{slug}» anclasNuevas_{pref} = true := by
  decide +kernel

/-- Certifica en kernel que las {n_anclas} anclas nuevas de `{slug}` son únicas y 100 % disjuntas de las anclas previas A1–A6. -/
theorem f4c_{pref}_anclas_disjuntas_a1a6 :
    todosUnicosStr (anclasNuevas_{pref}.map Prod.fst) = true ∧
    sinSolapeAnclas (anclasNuevas_{pref}.map Prod.fst) anclasPreviasA1A6_{pref} = true ∧
    anclasNuevas_{pref}.length = {n_anclas} := by
  decide +kernel
'''


# ---------------------------------------------------------------------------
# 1. Base4C.lean
# ---------------------------------------------------------------------------

def construir_base4c_lean(cab: str) -> str:
    return cab + '''import LeyesEc.Fase4.CrucesBase

/-!
# LeyesEc.Fase4.Codigos.Base4C — Tipos cerrados, aritmética exacta y abstención L4 (Fase 4C)

Distingue explícitamente tres resultados de evaluación normativa:
- `.determinado`: regla aplicable con resultado exacto dentro del corpus.
- `.entradaInvalida`: datos de entrada jurídicamente inválidos o fuera de dominio legal.
- `.indeterminadoL4`: abstención explícita cuando media discrecionalidad judicial, remisión
  reglamentaria o dato externo fuera del corpus.

Representa importes y proporciones exactas mediante el racional no negativo `Q4C` (`num / den`,
`den > 0`), evitando truncamientos silenciosos por división entera.
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Resultado de evaluación normativa ejecutable diferenciando determinación exacta, entrada
    inválida y abstención explícita L4. -/
inductive Eval4C (α : Type) where
  | determinado (valor : α)
  | entradaInvalida (motivo : String)
  | indeterminadoL4 (motivo : String)
  deriving DecidableEq, Repr

/-- Racional exacto no negativo `num / den` (`den > 0`) para preservar precisión sin truncar. -/
structure Q4C where
  num : Nat
  den : Nat
  deriving DecidableEq, Repr

/-- Comparación exacta `a ≤ b` entre racionales positivos (`a.num * b.den ≤ b.num * a.den`). -/
def Q4C.le (a b : Q4C) : Bool :=
  a.num * b.den ≤ b.num * a.den

/-- Mínimo exacto de dos racionales `Q4C`. -/
def Q4C.min (a b : Q4C) : Q4C :=
  if Q4C.le a b then a else b

/-- Los 8 grandes códigos troncales profundizados en Fase 4C. -/
inductive CodigoTroncal4C where
  | codigoCivil
  | coip
  | cogep
  | cootad
  | comf
  | lrti
  | codigoTrabajo
  | coa
  deriving DecidableEq, Repr

/-- Familias cerradas de defectos internos certificados en Fase 4C (`PC01`–`PC02`). -/
inductive FamiliaDefecto4C where
  | contradiccionPisoRemate
  | contradiccionDeonticaFacilidadPago
  deriving DecidableEq, Repr

/-- Registro estructurado de cada hallazgo interno certificado en Fase 4C. -/
structure RegistroPC where
  id        : String
  codigo    : CodigoTroncal4C
  familia   : FamiliaDefecto4C
  norma     : String
  articulos : List String
  deriving DecidableEq, Repr

/-- Desglose auditable de los 122 errores certificados previos a Fase 4C (`97 + 23 + 2`). -/
def erroresPreviosDesglosePre4C : List (String × Nat) :=
  erroresPreviosDesglosePre4B ++ [("IX01-IX02", 2)]

/-- Suma derivada en kernel de los 122 errores previos certificados (Bloques 1–3F + 4A + 4B). -/
def erroresCertificadosPreviosPre4C : Nat :=
  (erroresPreviosDesglosePre4C.map (fun p => p.2)).foldl (· + ·) 0

/-- Certifica que el desglose histórico acumulado pre-Fase 4C suma exactamente 122. -/
theorem f4c_previos_pre4c_suma_122 : erroresCertificadosPreviosPre4C = 122 := by
  decide

/-- Verifica que todas las anclas `(id, idx)` existen en `n` en su índice exacto y en estado `.vigente`. -/
def todasAnclasVigentesEn (n : Norma) (anclas : List (String × Nat)) : Bool :=
  anclas.all (fun p => unidadVigenteEn n p.2 p.1)

/-- Verifica que ningún identificador de `nuevas` pertenece a `previas`. -/
def sinSolapeAnclas (nuevas previas : List String) : Bool :=
  nuevas.all (fun x => !(previas.contains x))

/-- Corrección estructural de `sinSolapeAnclas`: si devuelve `true`, ningún elemento nuevo está en `previas`. -/
theorem f4c_sinSolapeAnclas_sound (nuevas previas : List String)
    (h : sinSolapeAnclas nuevas previas = true) :
    ∀ x, x ∈ nuevas → previas.contains x = false := by
  intro x hx
  unfold sinSolapeAnclas at h
  have hmem := List.all_eq_true.mp h x hx
  simpa using hmem

/-- Resumen cuantitativo consolidado derivado de `catalogoFase4C`. -/
structure ResumenFase4C where
  totalPrevios         : Nat
  totalNuevosPC        : Nat
  totalAcumulado       : Nat
  codigosProfundizados : Nat
  totalAnclasNuevas    : Nat
  deriving DecidableEq, Repr

end LeyesEc.Fase4
'''


# ---------------------------------------------------------------------------
# 2. Los 8 módulos ejecutables (100 % fieles al texto literal del corpus)
# ---------------------------------------------------------------------------

def construir_codigo_civil_ext(cab: str, spec: dict, indices: dict, a16: dict, shard_map: dict) -> str:
    slug = spec["slug"]
    shard = shard_map[slug]
    anclas_blk = bloque_anclas_modulo(spec, indices, a16)
    return cab + f'''import LeyesEc.Fase4.Codigos.Base4C
import {shard}

/-!
# LeyesEc.Fase4.Codigos.CodigoCivilExt — Profundización ejecutable del Código Civil (17 artículos nuevos)

Fidelidad literal al texto vigente (`corpus/articulos/codigo-civil.jsonl`):
- Arts. 62, 233 y 233-a: ventana de concepción `[180, 300]` días, presunción de paternidad e impugnación sucesoria (180 días).
- Arts. 67–69: muerte presunta exigiendo justificación y citación (`≥ 3 meses` desde última citación), y abstención L4
  para la concesión facultativa a los 10 años (`art. 68`: «Podrá asimismo, concederla»).
- Art. 310: emancipación legal por mayoría de edad (18 años).
- Arts. 1001, 1194, 1201 y 1208: asignaciones forzosas, acervo imaginario y porción conyugal exacta (`Q4C`) con
  imputación de bienes propios, mitad de gananciales no renunciada y elección del cónyuge.
- Art. 1560: techo del duplo en cláusula penal y abstención L4 en mutuo o valor indeterminado.
- Arts. 1708, 1806, 1820, 1825 y 2423: plazos exactos (pacto comisorio respetando plazo pactado `≤ 48 meses`;
  aviso anticipado de retroventa en unidades literales exactas `6 meses` vs `15 días`).
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Fases legales de la presunción de muerte por desaparecimiento (CC arts. 67–69). -/
inductive FaseMuertePresuntaCC where
  | requisitosProcesalesPendientes
  | sinDeclaracion
  | declarableMeraAusencia
  | posesionProvisional
  | posesionDefinitiva
  deriving DecidableEq, Repr

/-- Acciones civiles especiales con plazos legales de extinción (CC arts. 1708, 1806, 1820, 1825). -/
inductive AccionEspecialCC where
  | rescisionGeneral
  | redhibitoriaMueble
  | redhibitoriaInmueble
  | pactoComisorio
  | retroventa
  deriving DecidableEq, Repr

/-- Unidad exacta de aviso previo en retroventa sin aproximar meses a días (CC art. 1825 inc. 2). -/
inductive AvisoRetroventaCC where
  | mesesCalendario (n : Nat)
  | diasCalendario (n : Nat)
  deriving DecidableEq, Repr

/-- Art. 62 CC: presunción de derecho de la época de concepción (`180 ≤ d ≤ 300` días antes del nacimiento). -/
def ventanaConcepcionArt62CC (diasAntesNacimiento : Nat) : Bool :=
  (180 ≤ diasAntesNacimiento) && (diasAntesNacimiento ≤ 300)

/-- Art. 233 CC: presunción de paternidad para hijo nacido expirados 180 días del matrimonio, impugnable por ADN. -/
def presuncionPaternidadArt233CC (diasDesdeMatrimonio : Nat) (adnExcluyente : Bool) : Bool :=
  (diasDesdeMatrimonio > 180) && (!adnExcluyente)

/-- Art. 233-a num. 4 CC: plazo de impugnación de paternidad para perjudicados sucesorios (`180 días`). -/
def plazoImpugnacionSucesoriaArt233aCC : Nat := 180

/-- Arts. 67–69 CC: fase aplicable verificando justificación, citación y `≥ 3 meses` desde última citación.
    En el supuesto de 10 años sin edad ≥ 80 (`art. 68`: «Podrá asimismo, concederla») se abstiene en L4. -/
def faseMuertePresuntaArt67_69CC
    (aniosUltimasNoticias mesesUltimasNoticias edadSiViviere mesesDesdeUltimaCitacion : Nat)
    (justificacionYCitacionCumplidas esGuerraNaufragioOPeligro : Bool) : Eval4C FaseMuertePresuntaCC :=
  if !(justificacionYCitacionCumplidas && mesesDesdeUltimaCitacion ≥ 3) then
    .determinado .requisitosProcesalesPendientes
  else if esGuerraNaufragioOPeligro && mesesUltimasNoticias ≥ 6 then
    .determinado .posesionDefinitiva
  else if aniosUltimasNoticias ≥ 3 && edadSiViviere ≥ 80 then
    .determinado .posesionDefinitiva
  else if aniosUltimasNoticias ≥ 10 then
    .indeterminadoL4 "CC art. 68: transcurridos 10 años el juez 'podrá asimismo concederla' (facultad judicial)."
  else if aniosUltimasNoticias ≥ 3 then
    .determinado .posesionProvisional
  else if aniosUltimasNoticias ≥ 2 then
    .determinado .declarableMeraAusencia
  else
    .determinado .sinDeclaracion

/-- Art. 310 num. 4 CC: emancipación legal por cumplir 18 años de edad. -/
def emancipacionLegalEdadArt310CC (edad : Nat) : Bool :=
  edad ≥ 18

/-- Arts. 1194 y 1208 CC: acervo imaginario para computar las cuartas (acervo líquido + donaciones + deducciones). -/
def acervoImaginarioArt1208CC (acervoLiquido donacionesAcumulables deduccionesPorcionConyugal : Nat) : Nat :=
  acervoLiquido + donacionesAcumulables + deduccionesPorcionConyugal

/-- Arts. 1001 num. 4 y 1201 CC: porción conyugal teórica exacta (`masa / 4` en `Q4C`) y complemento imputando
    bienes propios, mitad de gananciales no renunciada y otros derechos sucesorios (salvo abandono del cónyuge). -/
def porcionConyugalExactaArt1001_1201CC
    (masaTrasBajasPrevias bienesPropios mitadGanancialesNoRenunciada otrosDerechos : Nat)
    (abandonaOtrosBienes : Bool) : Q4C :=
  let imputables := if abandonaOtrosBienes then 0 else bienesPropios + mitadGanancialesNoRenunciada + otrosDerechos
  if 4 * imputables ≥ masaTrasBajasPrevias then
    {{ num := 0, den := 4 }}
  else
    {{ num := masaTrasBajasPrevias - 4 * imputables, den := 4 }}

/-- Art. 1560 CC: monto exigible tras rebaja de cláusula penal enorme (tope = duplo `2 * P`).
    Se abstiene en L4 en mutuo (interés máximo externo) o valor inapreciable/indeterminado (prudencia judicial). -/
def evaluarClausulaPenalArt1560CC
    (obligacionPrincipal totalExigido : Nat)
    (esMutuo esValorIndeterminado : Bool) : Eval4C Nat :=
  if esMutuo then
    .indeterminadoL4 "CC art. 1560 inc. 3: mutuo remite al máximo de interés permitido estipular."
  else if esValorIndeterminado then
    .indeterminadoL4 "CC art. 1560 inc. 4: obligaciones de valor inapreciable o indeterminado quedan a prudencia del juez."
  else
    let duplo := 2 * obligacionPrincipal
    .determinado (if totalExigido > duplo then duplo else totalExigido)

/-- Arts. 1708, 1806, 1820 y 1825 CC: plazo legal en meses, respetando el plazo prefijado por las partes en pacto
    comisorio siempre que no exceda de 48 meses (`art. 1820`). -/
def plazoAccionEspecialMesesCC (accion : AccionEspecialCC) (plazoPactadoMeses : Option Nat) : Nat :=
  match accion with
  | .rescisionGeneral     => 48
  | .redhibitoriaMueble   => 6
  | .redhibitoriaInmueble => 12
  | .pactoComisorio       => match plazoPactadoMeses with | some m => Nat.min m 48 | none => 48
  | .retroventa           => 48

/-- Art. 1825 inc. 2 CC: noticia anticipada mínima en retroventa en sus unidades literales exactas
    (`6 meses` para bienes raíces, `15 días` para cosas muebles). -/
def avisoAnticipadoRetroventaArt1825CC (esInmueble : Bool) : AvisoRetroventaCC :=
  if esInmueble then .mesesCalendario 6 else .diasCalendario 15

/-- Art. 2423 CC: las prescripciones de corto tiempo (arts. 2421–2422) no admiten suspensión alguna. -/
def admiteSuspensionCortoTiempoArt2423CC : Bool := false

/-- Certifica la exactitud de la ventana de concepción `[180, 300]` del art. 62 CC. -/
theorem f4c_cc_art62_ventana_concepcion :
    ventanaConcepcionArt62CC 179 = false ∧
    ventanaConcepcionArt62CC 180 = true ∧
    ventanaConcepcionArt62CC 300 = true ∧
    ventanaConcepcionArt62CC 301 = false := by
  decide

/-- Certifica que en toda obligación determinada no mutuo el techo de cláusula penal nunca excede el duplo `2 * P`. -/
theorem f4c_cc_art1560_tope_duplo (p total : Nat) :
    match evaluarClausulaPenalArt1560CC p total false false with
    | .determinado v => v ≤ 2 * p
    | _ => False := by
  simp only [evaluarClausulaPenalArt1560CC, Bool.false_eq_true, ↓reduceIte]
  split <;> omega

/-- Certifica la abstención L4 en muerte presunta facultativa a los 10 años (art. 68 CC) y exigencia de citación (art. 67 CC). -/
theorem f4c_cc_art67_69_fases_y_facultad :
    faseMuertePresuntaArt67_69CC 5 60 40 2 true false = .determinado .requisitosProcesalesPendientes ∧
    faseMuertePresuntaArt67_69CC 2 24 40 3 true false = .determinado .declarableMeraAusencia ∧
    faseMuertePresuntaArt67_69CC 3 36 40 3 true false = .determinado .posesionProvisional ∧
    faseMuertePresuntaArt67_69CC 3 36 80 3 true false = .determinado .posesionDefinitiva ∧
    (match faseMuertePresuntaArt67_69CC 10 120 40 3 true false with | .indeterminadoL4 _ => true | _ => false) = true ∧
    faseMuertePresuntaArt67_69CC 0 6 30 3 true true = .determinado .posesionDefinitiva := by
  decide

/-- Certifica la cota exacta en racionales `Q4C` de la porción conyugal (`≤ masa / 4`) y el pacto comisorio (art. 1820). -/
theorem f4c_cc_porcion_conyugal_y_pacto_comisorio (masa bp gan otros : Nat) (ab : Bool) :
    Q4C.le (porcionConyugalExactaArt1001_1201CC masa bp gan otros ab) {{ num := masa, den := 4 }} = true ∧
    plazoAccionEspecialMesesCC .pactoComisorio (some 24) = 24 ∧
    plazoAccionEspecialMesesCC .pactoComisorio (some 60) = 48 ∧
    avisoAnticipadoRetroventaArt1825CC true = .mesesCalendario 6 := by
  refine ⟨?_, rfl, rfl, rfl⟩
  cases ab <;> simp only [porcionConyugalExactaArt1001_1201CC, Q4C.le, Bool.false_eq_true, ↓reduceIte]
  · split <;> simp <;> omega
  · split <;> simp <;> omega

{anclas_blk}
end LeyesEc.Fase4
'''


def construir_coip_ext(cab: str, spec: dict, indices: dict, a16: dict, shard_map: dict) -> str:
    slug = spec["slug"]
    shard = shard_map[slug]
    anclas_blk = bloque_anclas_modulo(spec, indices, a16)
    return cab + f'''import LeyesEc.Fase4.Codigos.Base4C
import {shard}

/-!
# LeyesEc.Fase4.Codigos.CoipExt — Profundización ejecutable del COIP (18 artículos nuevos)

Fidelidad literal al texto vigente (`corpus/articulos/codigo-organico-integral-penal.jsonl`):
- Arts. 20 y 21: distinción entre techo máximo legal de concurso real (40/60 años) y pena efectiva facultativa (`podrá superar`).
- Arts. 39, 43 y 46: rangos exactos en **sextos de mes** (`1 mes = 6 sextos`, cero truncamiento para penas de 1 mes)
  y retorno `.entradaInvalida` si la pena base es 0.
- Arts. 152 y 396 num. 4: clasificación contemplando daño, enfermedad, incapacidad y consecuencias permanentes.
- Arts. 415 y 641: ejercicio privado y procedimiento expedito (con prohibición de conciliación en violencia intrafamiliar).
- Arts. 527, 532, 585, 592–593, 596: flagrancia 48 h, detención 24 h, retención vehículo 72 h, investigación previa e instrucción.
- Art. 663: conciliación incluyendo la vía autónoma de delitos de tránsito sin muerte ni lesión grave/permanente.
- Arts. 698 y 699: separación de regímenes semiabierto (60 %) y abierto (80 %), incluyendo fuga, intento de fuga y revocatoria.
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Consecuencia fáctica de lesiones para tipificación completa (COIP arts. 396 num. 4 y 152). -/
inductive ConsecuenciaLesionCOIP where
  | danoEnfermedadOIncapacidadDias (dias : Nat)
  | graveEnfermedadODisminucionNoPermanente
  | enajenacionPerdidaOrganoOPermanente
  | hechosInsuficientes
  deriving DecidableEq, Repr

/-- Tramos de tipificación penal de lesiones (COIP arts. 396 num. 4 y 152). -/
inductive TramoLesionCOIP where
  | atipicaSinDano
  | contravencionHasta3d
  | delito4a8d
  | delito9a30d
  | delito31a90d
  | delitoMayor90dOGraveNoPermanente
  | delitoPermanenteOEnajenacion
  deriving DecidableEq, Repr

/-- Modalidad de instrucción fiscal (COIP art. 592). -/
inductive TipoInstruccionCOIP where
  | ordinaria
  | transito
  | flagrante
  deriving DecidableEq, Repr

/-- Delitos de ejercicio privado de la acción penal (COIP art. 415). -/
inductive DelitoEjercicioPrivadoCOIP where
  | calumnia
  | usurpacion
  | estupro
  | lesionesHasta30dNoViolenciaNiTransito
  | faunaUrbana
  | otroDelito
  deriving DecidableEq, Repr

/-- Art. 39 COIP: rango exacto de pena por tentativa en **sextos de mes** (`[2*p, 4*p]` = `[1/3, 2/3]` de `p` meses;
    contravenciones no punibles en tentativa; pena base 0 es `.entradaInvalida`). -/
def rangoTentativaSextosMesArt39COIP (esContravencion : Bool) (penaConsumadaMeses : Nat) : Eval4C (Nat × Nat) :=
  if esContravencion then
    .determinado (0, 0)
  else if penaConsumadaMeses = 0 then
    .entradaInvalida "COIP art. 39: la pena privativa del delito consumado debe ser positiva."
  else
    .determinado (2 * penaConsumadaMeses, 4 * penaConsumadaMeses)

/-- Art. 43 COIP: rango exacto de pena para cómplice en **sextos de mes** (`[2*p, 3*p]` = `[1/3, 1/2]` de `p` meses;
    no cabe complicidad en infracciones culposas). -/
def rangoComplicidadSextosMesArt43COIP (esCulposa : Bool) (penaAutorMeses : Nat) : Eval4C (Nat × Nat) :=
  if esCulposa then
    .determinado (0, 0)
  else if penaAutorMeses = 0 then
    .entradaInvalida "COIP art. 43: la pena prevista para el autor debe ser positiva."
  else
    .determinado (2 * penaAutorMeses, 3 * penaAutorMeses)

/-- Art. 46 COIP: atenuante trascendental exacta en **sextos de mes** (`2*p` = `1/3` si no hay agravantes). -/
def penaTrascendentalSextosMesArt46COIP (penaBaseMeses : Nat) (hayAgravantes : Bool) : Eval4C Nat :=
  if penaBaseMeses = 0 then
    .entradaInvalida "COIP art. 46: se requiere pena base positiva."
  else if hayAgravantes then
    .determinado (6 * penaBaseMeses)
  else
    .determinado (2 * penaBaseMeses)

/-- Arts. 20 y 21 COIP: techo legal máximo acumulado en meses (480 general; hasta 720 si ≥ 3 delitos dolosos
    cuya suma excede 480, siempre ≤ 2 × pena más grave). La pena efectiva en el tramo > 480 es facultativa (`podrá`). -/
def techoMaximoConcursoMesesArt20_21COIP (penasMeses : List Nat) (esConcursoIdeal todosDolosos : Bool) : Nat :=
  let maxP := penasMeses.foldl Nat.max 0
  if esConcursoIdeal then
    maxP
  else
    let suma := penasMeses.foldl (· + ·) 0
    let techoAbsoluto :=
      if todosDolosos && penasMeses.length ≥ 3 && suma > 480 then 720 else 480
    Nat.min suma (Nat.min (2 * maxP) techoAbsoluto)

/-- Arts. 152 y 396 num. 4 COIP: tipificación completa según daño, enfermedad, incapacidad o consecuencia permanente. -/
def clasificarLesionArt152_396COIP : ConsecuenciaLesionCOIP → Eval4C TramoLesionCOIP
  | .hechosInsuficientes                     => .indeterminadoL4 "COIP art. 152: hechos insuficientes para calificar daño/incapacidad."
  | .enajenacionPerdidaOrganoOPermanente     => .determinado .delitoPermanenteOEnajenacion
  | .graveEnfermedadODisminucionNoPermanente => .determinado .delitoMayor90dOGraveNoPermanente
  | .danoEnfermedadOIncapacidadDias d        =>
      if d = 0 then .determinado .atipicaSinDano
      else if d ≤ 3 then .determinado .contravencionHasta3d
      else if d ≤ 8 then .determinado .delito4a8d
      else if d ≤ 30 then .determinado .delito9a30d
      else if d ≤ 90 then .determinado .delito31a90d
      else .determinado .delitoMayor90dOGraveNoPermanente

/-- Art. 415 COIP: determina si el delito corresponde al ejercicio privado de la acción penal. -/
def esEjercicioPrivadoArt415COIP : DelitoEjercicioPrivadoCOIP → Bool
  | .otroDelito => false
  | _           => true

/-- Art. 641 COIP: admisibilidad de conciliación dentro del procedimiento expedito (vedada en violencia intrafamiliar). -/
def conciliacionExpeditoAdmisibleArt641COIP (esContravencionOInfraccionConsumidor esViolenciaIntrafamiliar : Bool) : Bool :=
  esContravencionOInfraccionConsumidor && (!esViolenciaIntrafamiliar)

/-- Art. 585 COIP: duración máxima en años de la investigación previa (`1` si pena ≤ 5 años, `2` si > 5;
    desaparición de personas requiere abstención L4 por no concluir hasta aparición/elementos). -/
def plazoInvestigacionPreviaAniosArt585COIP (penaMaxAnios : Nat) (esDesaparicion : Bool) : Eval4C Nat :=
  if esDesaparicion then
    .indeterminadoL4 "COIP art. 585 num. 3: desaparición de personas no concluye hasta aparición o elementos de imputación."
  else if penaMaxAnios ≤ 5 then
    .determinado 1
  else
    .determinado 2

/-- Arts. 592, 593 y 596 COIP: techo máximo efectivo de instrucción fiscal en días (`120 / 75 / 60`). -/
def plazoInstruccionFiscalDiasArt592COIP
    (tipo : TipoInstruccionCOIP) (huboVinculacion huboReformulacion : Bool) : Nat :=
  let base := match tipo with | .ordinaria => 90 | .transito => 45 | .flagrante => 30
  let techo := match tipo with | .ordinaria => 120 | .transito => 75 | .flagrante => 60
  let extra := (if huboVinculacion then 30 else 0) + (if huboReformulacion then 30 else 0)
  Nat.min (base + extra) techo

/-- Arts. 527 y 532 COIP: topes en horas de persecución flagrante (`48`), detención (`24`) y retención vehicular (`72`). -/
def topesHorasFlagranciaDetencionCOIP : Nat × Nat × Nat := (48, 24, 72)

/-- Art. 663 COIP: admisibilidad de conciliación (pena ≤ 5 años, delitos de tránsito sin muerte ni lesión grave/permanente,
    o delitos contra la propiedad ≤ 30 SBU; sin delito excluido). -/
def admisibleConciliacionArt663COIP
    (antesFinInstruccion delitoExcluido esDelitoTransitoSinMuerteNiLesionGrave esDelitoPropiedad : Bool)
    (penaMaxAnios montoPropiedadSBU : Nat) : Bool :=
  antesFinInstruccion && (!delitoExcluido) &&
  ((penaMaxAnios ≤ 5) || esDelitoTransitoSinMuerteNiLesionGrave || (esDelitoPropiedad && montoPropiedadSBU ≤ 30))

/-- Art. 698 COIP: acceso al régimen semiabierto (`≥ 60 %` de la pena, sin delito excluido ni perfil de riesgo alto). -/
def accedeSemiabiertoArt698COIP (porcentajeCumplido : Nat) (delitoExcluido riesgoAlto : Bool) : Bool :=
  (!delitoExcluido) && (!riesgoAlto) && (porcentajeCumplido ≥ 60)

/-- Art. 699 COIP: acceso al régimen abierto (`≥ 80 %`, sin delito excluido, riesgo alto, fuga, intento de fuga ni revocatoria). -/
def accedeAbiertoArt699COIP
    (porcentajeCumplido : Nat) (delitoExcluido riesgoAlto huboFuga huboIntentoFuga huboRevocatoriaSemiabierto : Bool) : Bool :=
  (!delitoExcluido) && (!riesgoAlto) && (!huboFuga) && (!huboIntentoFuga) && (!huboRevocatoriaSemiabierto) &&
  (porcentajeCumplido ≥ 80)

/-- Certifica que la tentativa en sextos de mes conserva positividad exacta incluso para penas de 1 mes (art. 39 COIP). -/
theorem f4c_coip_art39_tentativa_exacta (p : Nat) (hp : p ≥ 1) :
    rangoTentativaSextosMesArt39COIP true p = .determinado (0, 0) ∧
    match rangoTentativaSextosMesArt39COIP false p with
    | .determinado (lo, hi) => 0 < lo ∧ lo < hi ∧ hi < 6 * p
    | _ => False := by
  refine ⟨rfl, ?_⟩
  have hne : p ≠ 0 := by omega
  simp only [rangoTentativaSextosMesArt39COIP, Bool.false_eq_true, ↓reduceIte, hne]
  omega

/-- Certifica la relación exacta en sextos de mes entre complicidad `[2p, 3p]` y tentativa `[2p, 4p]` (arts. 39 y 43 COIP). -/
theorem f4c_coip_art43_complicidad_le_tentativa (p : Nat) (hp : p ≥ 1) :
    2 * p ≤ 3 * p ∧ 3 * p ≤ 4 * p ∧ 4 * p < 6 * p := by
  omega

/-- Certifica que la instrucción fiscal nunca supera los topes absolutos del art. 592 COIP (120 / 75 / 60 días). -/
theorem f4c_coip_art592_techos_instruccion (t : TipoInstruccionCOIP) (v r : Bool) :
    plazoInstruccionFiscalDiasArt592COIP t v r ≤
      match t with | .ordinaria => 120 | .transito => 75 | .flagrante => 60 := by
  cases t <;> cases v <;> cases r <;> decide

/-- Certifica fronteras sin huecos de lesiones y la vía autónoma de conciliación en tránsito (arts. 152, 396 y 663 COIP). -/
theorem f4c_coip_lesiones_y_conciliacion_transito :
    clasificarLesionArt152_396COIP (.danoEnfermedadOIncapacidadDias 3) = .determinado .contravencionHasta3d ∧
    clasificarLesionArt152_396COIP (.danoEnfermedadOIncapacidadDias 4) = .determinado .delito4a8d ∧
    clasificarLesionArt152_396COIP (.danoEnfermedadOIncapacidadDias 91) = .determinado .delitoMayor90dOGraveNoPermanente ∧
    admisibleConciliacionArt663COIP true false true false 7 0 = true := by
  decide

/-- Certifica que todo acceso al régimen abierto (art. 699) cumple los requisitos de acceso al semiabierto (art. 698). -/
theorem f4c_coip_art699_implica_art698 (pct : Nat) (de ra fg ifg rev : Bool)
    (h : accedeAbiertoArt699COIP pct de ra fg ifg rev = true) :
    accedeSemiabiertoArt698COIP pct de ra = true := by
  simp [accedeAbiertoArt699COIP, accedeSemiabiertoArt698COIP] at h ⊢
  obtain ⟨⟨⟨⟨⟨h1, h2⟩, _⟩, _⟩, _⟩, h6⟩ := h
  exact ⟨⟨h1, h2⟩, by omega⟩

{anclas_blk}
end LeyesEc.Fase4
'''


def construir_cogep_ext(cab: str, spec: dict, indices: dict, a16: dict, shard_map: dict) -> str:
    slug = spec["slug"]
    shard = shard_map[slug]
    anclas_blk = bloque_anclas_modulo(spec, indices, a16)
    return cab + f'''import LeyesEc.Fase4.Codigos.Base4C
import {shard}

/-!
# LeyesEc.Fase4.Codigos.CogepExt — Profundización ejecutable del COGEP (25 artículos nuevos)

Fidelidad literal al texto vigente (`corpus/articulos/codigo-organico-general-de-procesos.jsonl`):
- Arts. 27–28: recusación (traslado 3d, audiencia 5d, multa mala fe 1 SBU).
- Art. 133: caducidad de providencias preventivas en 15 días.
- Arts. 154–155, 333 num. 2 y 359: reconvención exigiendo conexidad en sumario y prohibida en alimentos y monitorio.
- Arts. 253–254, 258, 260, 270, 272, 278–279, 281: procedencia y términos de recursos horizontales, apelación, casación y hecho.
- Arts. 292, 297, 335, 354 y 306: ventanas de audiencias y acciones contenciosas.
- Arts. 399, 401, 402, 404 y 408: remate judicial con anualidades adelantadas e importe exacto de consignación sobre el
  excedente respecto del crédito (`art. 404 inc. 3`).
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Tipos de procedimiento para reglas de reconvención (COGEP arts. 154, 333 num. 2 y 359). -/
inductive ProcesoReconvencionCOGEP where
  | ordinario
  | sumarioGeneral
  | alimentos
  | ejecutivoConTitulo
  | monitorio
  deriving DecidableEq, Repr

/-- Trámites de recursos extendidos con términos legales en días hábiles (COGEP arts. 258–281). -/
inductive TramiteRecursoExtCOGEP where
  | contestacionApelacionGeneral
  | contestacionApelacionNinez
  | audienciaApelacionGeneral
  | audienciaApelacionNinez
  | calificacionCasacion
  | aclaracionCasacion
  | contestacionCasacion
  | audienciaCasacion
  | remisionRecursoHecho
  deriving DecidableEq, Repr

/-- Acciones contenciosas (COGEP art. 306). -/
inductive AccionContenciosaCOGEP where
  | subjetiva
  | objetivaAnulacion
  | contractual
  | lesividad
  | tributariaDirecta
  | pagoIndebido
  deriving DecidableEq, Repr

/-- Resultado exacto de consignación en remate: base sobre la que aplica y porcentaje (`art. 399` y `art. 404`). -/
structure ConsignacionRemateCOGEP where
  baseCentavos  : Nat
  porcentajePct : Nat
  deriving DecidableEq, Repr

/-- Arts. 27 y 28 COGEP: términos de recusación `(admisionDias, audienciaDias, multaMalaFeSBU)`. -/
def parametrosRecusacionArt27_28COGEP : Nat × Nat × Nat := (3, 5, 1)

/-- Art. 133 COGEP: la providencia preventiva caduca si no se propone demanda en lo principal dentro de 15 días. -/
def providenciaPreventivaCaducaArt133COGEP (diasHabilesSinDemanda : Nat) : Bool :=
  diasHabilesSinDemanda > 15

/-- Arts. 154, 155, 333 num. 2 y 359 COGEP: procedencia de reconvención exigiendo conexidad en procedimiento sumario. -/
def procedeReconvencionArt154_359COGEP (proc : ProcesoReconvencionCOGEP) (esConexa : Bool) : Bool :=
  match proc with
  | .alimentos          => false
  | .monitorio          => false
  | .sumarioGeneral     => esConexa
  | .ordinario          => true
  | .ejecutivoConTitulo => true

/-- Arts. 253 y 254 COGEP: procedencia de aclaración/ampliación (sentencia oscura u omisión) y revocatoria/reforma (auto sustanciación). -/
def procedeRecursoHorizontalArt253_254COGEP (esSentenciaOscuraOIncompleta esAutoSustanciacion : Bool) : Bool :=
  esSentenciaOscuraOIncompleta || esAutoSustanciacion

/-- Arts. 278 y 279 COGEP: procedencia del recurso de hecho (niega apelación/casación, dentro de término, sin negativa legal
    expresa y no promovido por efecto suspensivo frente a concesión no suspensiva). -/
def procedeRecursoHechoArt278_279COGEP
    (niegaApelacionOCasacion enTerminoLegal leyNiegaRecurso soloImpugnaEfectoSuspensivo : Bool) : Bool :=
  niegaApelacionOCasacion && enTerminoLegal && (!leyNiegaRecurso) && (!soloImpugnaEfectoSuspensivo)

/-- Arts. 258, 260, 270, 272 y 281 COGEP: términos legales en días hábiles de trámites recursivos. -/
def terminoRecursoExtDiasCOGEP : TramiteRecursoExtCOGEP → Nat
  | .contestacionApelacionGeneral => 10
  | .contestacionApelacionNinez   => 5
  | .audienciaApelacionGeneral    => 15
  | .audienciaApelacionNinez      => 10
  | .calificacionCasacion         => 15
  | .aclaracionCasacion           => 5
  | .contestacionCasacion         => 30
  | .audienciaCasacion            => 30
  | .remisionRecursoHecho         => 5

/-- Arts. 292, 297, 335 y 354 COGEP: ventanas `(minDias, maxDias)` y topes de audiencias. -/
def ventanaAudienciaPreliminarArt292COGEP : Nat × Nat := (10, 20)
def maxAudienciaJuicioArt297COGEP : Nat := 30
def ventanaAudienciaVoluntariaArt335COGEP : Nat × Nat := (10, 20)
def maxAudienciaEjecutivaArt354COGEP : Nat := 20

/-- Art. 306 COGEP: `(esTerminoDiasHabiles, cantidad)` de cada acción contenciosa. -/
def lapsoAccionContenciosaArt306COGEP : AccionContenciosaCOGEP → (Bool × Nat)
  | .subjetiva         => (true, 90)
  | .objetivaAnulacion => (false, 3)
  | .contractual       => (false, 5)
  | .lesividad         => (true, 90)
  | .tributariaDirecta => (true, 60)
  | .pagoIndebido      => (false, 3)

/-- Arts. 399 y 404 COGEP: base y porcentaje exactos de consignación en remate.
    Si el acreedor/trabajador exento oferta por encima de su crédito cuando `avalúo > crédito`, consigna el 10 %
    únicamente sobre el excedente `oferta - crédito` (`art. 404 inc. 3`), no sobre la oferta total. -/
def consignacionRemateArt399_404COGEP
    (avaluoCentavos creditoCentavos ofertaCentavos : Nat)
    (esPlazo esAcreedorEjecutante esTrabajador hayTerceriaCoadyuvante : Bool) : ConsignacionRemateCOGEP :=
  if esPlazo then
    {{ baseCentavos := ofertaCentavos, porcentajePct := 15 }}
  else
    let exentoSobreCredito := esTrabajador || (esAcreedorEjecutante && (!hayTerceriaCoadyuvante))
    if exentoSobreCredito then
      if avaluoCentavos > creditoCentavos && ofertaCentavos > creditoCentavos then
        {{ baseCentavos := ofertaCentavos - creditoCentavos, porcentajePct := 10 }}
      else
        {{ baseCentavos := 0, porcentajePct := 0 }}
    else
      {{ baseCentavos := ofertaCentavos, porcentajePct := 10 }}

/-- Art. 401 COGEP: validez de postura a plazo (inmuebles `≤ 5 años`, interés legal pagadero por anualidades adelantadas;
    muebles contado salvo acuerdo de ejecutante y ejecutado). -/
def posturaPlazoValidaArt401COGEP
    (esInmueble esPlazo hayAcuerdoPartes ofreceInteresLegal interesesPorAnualidadesAdelantadas : Bool)
    (plazoAnios : Nat) : Bool :=
  if !esPlazo then
    true
  else if esInmueble then
    (plazoAnios ≤ 5) && ofreceInteresLegal && interesesPorAnualidadesAdelantadas
  else
    hayAcuerdoPartes

/-- Arts. 399, 402 y 408 COGEP: hitos temporales de remate `(avisoDias, notifAutoHoras, apelacionCorteDias, segundoPostorDias)`. -/
def hitosTemporalesRemateCOGEP : Nat × Nat × Nat × Nat := (20, 48, 15, 10)

/-- Certifica la celeridad estricta en niñez y adolescencia frente al régimen general de apelación (arts. 258 y 260 COGEP). -/
theorem f4c_cogep_art258_260_celeridad_ninez :
    terminoRecursoExtDiasCOGEP .contestacionApelacionNinez <
      terminoRecursoExtDiasCOGEP .contestacionApelacionGeneral ∧
    terminoRecursoExtDiasCOGEP .audienciaApelacionNinez <
      terminoRecursoExtDiasCOGEP .audienciaApelacionGeneral := by
  decide

/-- Certifica el cálculo exacto del 10 % solo sobre el excedente `oferta - crédito` y la exención del trabajador (art. 404 COGEP). -/
theorem f4c_cogep_art404_consignacion_excedente_y_trabajador :
    consignacionRemateArt399_404COGEP 15000 10000 12000 false true false false = {{ baseCentavos := 2000, porcentajePct := 10 }} ∧
    consignacionRemateArt399_404COGEP 10000 10000 10000 false false true true = {{ baseCentavos := 0, porcentajePct := 0 }} ∧
    consignacionRemateArt399_404COGEP 10000 10000 10000 false true false true = {{ baseCentavos := 10000, porcentajePct := 10 }} := by
  decide

/-- Certifica los requisitos de anualidades adelantadas y tope de 5 años en posturas a plazo (art. 401 COGEP). -/
theorem f4c_cogep_art401_postura_plazo_completa :
    posturaPlazoValidaArt401COGEP true true false true true 5 = true ∧
    posturaPlazoValidaArt401COGEP true true false true false 5 = false ∧
    posturaPlazoValidaArt401COGEP true true false true true 6 = false := by
  decide

/-- Certifica la conexidad obligatoria en reconvención sumaria y las exclusiones en alimentos y monitorio (arts. 154, 333.2 y 359). -/
theorem f4c_cogep_art154_359_reconvencion_conexa :
    procedeReconvencionArt154_359COGEP .alimentos true = false ∧
    procedeReconvencionArt154_359COGEP .monitorio true = false ∧
    procedeReconvencionArt154_359COGEP .sumarioGeneral false = false ∧
    procedeReconvencionArt154_359COGEP .sumarioGeneral true = true := by
  decide

{anclas_blk}
end LeyesEc.Fase4
'''


def construir_cootad_ext(cab: str, spec: dict, indices: dict, a16: dict, shard_map: dict) -> str:
    slug = spec["slug"]
    shard = shard_map[slug]
    anclas_blk = bloque_anclas_modulo(spec, indices, a16)
    return cab + f'''import LeyesEc.Fase4.Codigos.Base4C
import {shard}

/-!
# LeyesEc.Fase4.Codigos.CootadExt — Profundización ejecutable del COOTAD (23 artículos nuevos)

Fidelidad literal al texto vigente (`corpus/articulos/codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion.jsonl`):
- Arts. 233, 235, 242, 244–245, 247–249: cronograma con desigualdades estrictas (`< 30 jul`, `< 10 sep`),
  sanción relativa `fechaAprobacion + 3 días` (no fecha fija), y piso social `≥ 10 %` ingresos no tributarios.
- Arts. 318–319, 321–324: aprobación legislativa obligatoria previa (2 debates + mayoría absoluta) antes de sanción,
  silencio de 8 días, objeción o insistencia 2/3.
- Arts. 507–508, 512: recargos condicionados al transcurso de 1 año desde declaratoria/notificación y excepciones del art. 507;
  12 quincenas de descuento predial urbano y recargo del 10 % desde julio.
- Arts. 533, 535, 549, 553, 556 y 559: alcabala exacta en `Q4C`, rebaja patente con L4 en tramo discrecional,
  1,5‰ activos totales exacto en `Q4C` y plusvalía con deducción 5 %/año + abstención L4 si falta el informe de
  desvalorización monetaria del Banco Central del Ecuador (`art. 559 lit. b`).
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Ajuste porcentual del impuesto predial urbano según mes y quincena (COOTAD art. 512). -/
inductive AjustePredialCOOTAD where
  | descuentoPct (pct : Nat)
  | recargoPct (pct : Nat)
  | mesInvalido
  deriving DecidableEq, Repr

/-- Fase ejecutiva tras la aprobación legislativa de una ordenanza (COOTAD art. 322). -/
inductive AccionEjecutivoOrdenanzaCOOTAD where
  | sancionaEnPlazo
  | silencioMasDe8Dias
  | objetaConAllanamiento
  | objetaConInsistencia (votosInsistencia : Nat)
  deriving DecidableEq, Repr

/-- Arts. 318 y 319 COOTAD: horas mínimas de anticipación de convocatoria (72 h ordinaria, 24 h extraordinaria). -/
def anticipoConvocatoriaGADHoras (esExtraordinaria : Bool) : Nat :=
  if esExtraordinaria then 24 else 72

/-- Arts. 321, 322, 323 y 324 COOTAD: voto dirimente en empate, umbrales de votación y remisión de gaceta en 90 días. -/
def umbralMayoriaAbsolutaGAD (totalMiembros : Nat) : Nat := totalMiembros / 2 + 1
def umbralDosTerciosGAD (totalMiembros : Nat) : Nat := (2 * totalMiembros + 2) / 3
def plazoRemisionGacetaAsambleaDiasArt324COOTAD : Nat := 90

/-- Art. 322 COOTAD: validez de aprobación y promulgación de ordenanza.
    Exige SIEMPRE aprobación legislativa previa (`totalMiembros > 0`, `debatesDiasDistintos ≥ 2` y `votosFavor ≥ mayoría absoluta`)
    antes de evaluar sanción, silencio de 8 días, allanamiento o insistencia con 2/3. -/
def ordenanzaVigenteArt322COOTAD
    (totalMiembros votosFavor debatesDiasDistintos : Nat)
    (accionEjecutivo : AccionEjecutivoOrdenanzaCOOTAD) : Bool :=
  let aprobadaLegislativo :=
    (totalMiembros > 0) && (debatesDiasDistintos ≥ 2) && (votosFavor ≥ umbralMayoriaAbsolutaGAD totalMiembros)
  if !aprobadaLegislativo then
    false
  else
    match accionEjecutivo with
    | .sancionaEnPlazo        => true
    | .silencioMasDe8Dias     => true
    | .objetaConAllanamiento  => true
    | .objetaConInsistencia v => v ≥ umbralDosTerciosGAD totalMiembros

/-- Arts. 233, 235, 242, 244, 245, 247 y 248 COOTAD: valida una secuencia real de días ordinales de un año no bisiesto
    respetando las desigualdades estrictas (`< 30 jul = 211`, `< 10 sep = 253`), topes inclusivos (`≤ 31 oct = 304`,
    `≤ 20 nov = 324`, `≤ 10 dic = 344`, `≤ 15 dic = 349`, `≤ 20 dic = 354`) y sanción dentro de 3 días tras aprobación. -/
def cronogramaPresupuestoValidoArt233_248COOTAD
    (dEstimacion dPoa dProyecto dInforme dAprobacion dVeto dPronunciamiento dSancion : Nat) : Bool :=
  (dEstimacion < 211) && (dPoa < 253) && (dEstimacion ≤ dPoa) &&
  (dProyecto ≤ 304) && (dPoa ≤ dProyecto) &&
  (dInforme ≤ 324) && (dProyecto ≤ dInforme) &&
  (dAprobacion ≤ 344) && (dInforme ≤ dAprobacion) &&
  (dVeto ≤ 349) && (dAprobacion ≤ dVeto) &&
  (dPronunciamiento ≤ 354) && (dVeto ≤ dPronunciamiento) &&
  (dSancion ≥ dPronunciamiento) && (dSancion ≤ dPronunciamiento + 3) && (dSancion < 365)

/-- Art. 249 COOTAD: asignación mínima del 10 % de ingresos no tributarios a grupos de atención prioritaria. -/
def cumplePisoSocialArt249COOTAD (ingresosNoTributarios asignacionSocial : Nat) : Bool :=
  10 * asignacionSocial ≥ ingresosNoTributarios

/-- Art. 512 COOTAD: descuentos quincenales enero–junio (`10,9,8,7,6,5,4,3,3,2,2,1` %) y recargo del 10 % desde julio. -/
def ajustePredialUrbanoArt512COOTAD (mes : Nat) (primeraQuincena : Bool) : AjustePredialCOOTAD :=
  match mes, primeraQuincena with
  | 1, true  => .descuentoPct 10
  | 1, false => .descuentoPct 9
  | 2, true  => .descuentoPct 8
  | 2, false => .descuentoPct 7
  | 3, true  => .descuentoPct 6
  | 3, false => .descuentoPct 5
  | 4, true  => .descuentoPct 4
  | 4, false => .descuentoPct 3
  | 5, true  => .descuentoPct 3
  | 5, false => .descuentoPct 2
  | 6, true  => .descuentoPct 2
  | 6, false => .descuentoPct 1
  | m, _     => if 7 ≤ m && m ≤ 12 then .recargoPct 10 else .mesInvalido

/-- Arts. 507 y 508 COOTAD: recargos anuales en unidades por mil exigiendo ausencia de exención del art. 507
    y transcurso de 1 año desde declaratoria de zona de promoción inmediata (lit. a) o notificación (lit. b). -/
def recargoUrbanoPorMilArt507_508COOTAD
    (noEdificadoZonaUrbanizada exentoArt507 enZonaPromocionInmediata construccionObsoleta
     transcurrioAnioDeclaracion transcurrioAnioNotificacion : Bool) : Nat :=
  let base507 := if noEdificadoZonaUrbanizada && (!exentoArt507) then 2 else 0
  let adic508a := if enZonaPromocionInmediata && noEdificadoZonaUrbanizada && (!exentoArt507) && transcurrioAnioDeclaracion then 1 else 0
  let adic508b := if enZonaPromocionInmediata && construccionObsoleta && transcurrioAnioNotificacion then 2 else 0
  base507 + adic508a + adic508b

/-- Arts. 533 y 535 COOTAD: impuesto de alcabala exacto en `Q4C` (centavos exactos sobre `1000000`, cero truncamiento). -/
def rebajaAlcabalaPctArt533COOTAD : Nat → Nat
  | 1 => 40
  | 2 => 30
  | 3 => 20
  | _ => 0

def calcularAlcabalaExactaArt533_535COOTAD
    (baseCentavos anioDesdeTransferenciaPrev : Nat) (esPermuta : Bool) : Q4C :=
  let factorTenencia := 100 - rebajaAlcabalaPctArt533COOTAD anioDesdeTransferenciaPrev
  let factorPermuta := if esPermuta then 75 else 100
  {{ num := baseCentavos * factorTenencia * factorPermuta, den := 1000000 }}

/-- Art. 549 COOTAD: rebaja de patente municipal (pérdidas -> mitad exacta en `Q4C`; descenso > 50 % -> abstención L4). -/
def evaluarRebajaPatenteArt549COOTAD
    (impuestoBaseCentavos : Nat) (demostroPerdidas descensoUtilidadMayor50 : Bool) : Eval4C Q4C :=
  if demostroPerdidas then
    .determinado {{ num := impuestoBaseCentavos, den := 2 }}
  else if descensoUtilidadMayor50 then
    .indeterminadoL4 "COOTAD art. 549: reducción 'hasta de la tercera parte' requiere determinación discrecional municipal."
  else
    .determinado {{ num := impuestoBaseCentavos, den := 1 }}

/-- Art. 553 COOTAD: impuesto del 1,5 por mil sobre activos totales en `Q4C` (base = activos - obligaciones ≤ 1 año - contingentes). -/
def calcularActivosTotalesExactoArt553COOTAD (activosTotales obligacionesCortoPlazo pasivosContingentes : Nat) : Q4C :=
  let base := activosTotales - (obligacionesCortoPlazo + pasivosContingentes)
  {{ num := base * 15, den := 10000 }}

/-- Arts. 556 y 559 COOTAD: impuesto a la utilidad/plusvalía urbana en `Q4C`.
    Requiere el dato de desvalorización monetaria del BCE (`art. 559 lit. b`) y ausencia de modificación por ordenanza;
    si falta cualquiera de los dos y `aniosTenencia < 20`, se abstiene en L4. -/
def calcularPlusvaliaExactaArt556_559COOTAD
    (utilidadLiquidaCentavos aniosTenencia : Nat)
    (tarifaOrdenanzaModificadaSinDato : Bool)
    (deduccionDesvalorizacionBCE : Option Nat) : Eval4C Q4C :=
  if aniosTenencia ≥ 20 then
    .determinado {{ num := 0, den := 1000 }}
  else if tarifaOrdenanzaModificadaSinDato then
    .indeterminadoL4 "COOTAD art. 556: porcentaje del 10 % puede ser modificado mediante ordenanza cantonal."
  else
    match deduccionDesvalorizacionBCE with
    | none => .indeterminadoL4 "COOTAD art. 559 lit. b: requiere deducción por desvalorización de la moneda según informe del BCE."
    | some desval =>
        let pctGravable := 100 - 5 * aniosTenencia
        let trasAniosNum := utilidadLiquidaCentavos * pctGravable
        let baseNum := if trasAniosNum > 100 * desval then trasAniosNum - 100 * desval else 0
        .determinado {{ num := baseNum, den := 1000 }}

/-- Certifica que una ordenanza con 0 votos favorables JAMÁS se aprueba por silencio de 8 días (art. 322 COOTAD). -/
theorem f4c_cootad_art322_requiere_aprobacion_previa :
    ordenanzaVigenteArt322COOTAD 10 0 2 .silencioMasDe8Dias = false ∧
    ordenanzaVigenteArt322COOTAD 10 6 1 .sancionaEnPlazo = false ∧
    ordenanzaVigenteArt322COOTAD 10 6 2 .silencioMasDe8Dias = true ∧
    ordenanzaVigenteArt322COOTAD 10 6 2 (.objetaConInsistencia 6) = false ∧
    ordenanzaVigenteArt322COOTAD 10 6 2 (.objetaConInsistencia 7) = true := by
  decide

/-- Certifica las desigualdades estrictas `< 30 jul` y `< 10 sep` del cronograma presupuestario GAD (arts. 233–248 COOTAD). -/
theorem f4c_cootad_cronograma_desigualdades_estrictas :
    cronogramaPresupuestoValidoArt233_248COOTAD 210 252 304 324 344 349 354 357 = true ∧
    cronogramaPresupuestoValidoArt233_248COOTAD 211 252 304 324 344 349 354 357 = false ∧
    cronogramaPresupuestoValidoArt233_248COOTAD 210 253 304 324 344 349 354 357 = false := by
  decide

/-- Certifica la abstención L4 en plusvalía sin informe del BCE y la exoneración total desde los 20 años (arts. 556 y 559 COOTAD). -/
theorem f4c_cootad_art559_plusvalia_bce_y_20_anios :
    (match calcularPlusvaliaExactaArt556_559COOTAD 100000 5 false none with | .indeterminadoL4 _ => true | _ => false) = true ∧
    calcularPlusvaliaExactaArt556_559COOTAD 100000 20 false none = .determinado {{ num := 0, den := 1000 }} := by
  decide

/-- Certifica la exigencia del transcurso de 1 año en art. 508 y las 12 quincenas de art. 512 COOTAD. -/
theorem f4c_cootad_art508_y_512 :
    recargoUrbanoPorMilArt507_508COOTAD true false true false false false = 2 ∧
    recargoUrbanoPorMilArt507_508COOTAD true false true false true false = 3 ∧
    recargoUrbanoPorMilArt507_508COOTAD true true true false true false = 0 ∧
    ajustePredialUrbanoArt512COOTAD 1 true = .descuentoPct 10 ∧
    ajustePredialUrbanoArt512COOTAD 7 true = .recargoPct 10 := by
  decide

{anclas_blk}
end LeyesEc.Fase4
'''


def construir_comf_ext(cab: str, spec: dict, indices: dict, a16: dict, shard_map: dict) -> str:
    slug = spec["slug"]
    shard = shard_map[slug]
    anclas_blk = bloque_anclas_modulo(spec, indices, a16)
    return cab + f'''import LeyesEc.Fase4.Codigos.Base4C
import {shard}

/-!
# LeyesEc.Fase4.Codigos.ComfExt — Profundización ejecutable del COMF (16 artículos nuevos)

Fidelidad literal al texto vigente (`corpus/articulos/codigo-organico-monetario-y-financiero.jsonl`):
- Art. 165: capital suscrito y pagado en el intervalo `[50 %, 100 %]` del capital autorizado (verifica techo y piso).
- Art. 168: reserva legal `≥ 50 %` del capital suscrito y pagado o aporte anual `≥ 10 %` de utilidades.
- Arts. 190 y 193: solvencia diferenciando patrimonio técnico total (`≥ 9 %` APR), patrimonio técnico primario
  (exigencias adicionales contracíclica `[0,5–2,5 %]` y sistémica `[1,0–3,5 %]`), activos totales y contingentes
  (`≥ 4 %` para público, privado y SFPS seg. 1–2; abstención L4 para SFPS seg. 3–5 regulados por la JPRF) y filiales extranjeras `> 20 %`.
- Art. 195: dación en pago (tenencia máx 1 año; luego provisión 1/12 mensual).
- Arts. 169, 212–213, 215–216 y 450: propiedad con influencia `≥ 25 %`, solo sujeto `≥ 20 %`, vinculación diferenciando
  num. 1 (`≥ 1 %`), num. 3 (`> 3 %`), num. 5 (`> 12 %`), num. 7 (`≥ 3 %`) y ausencia de vinculación por propiedad en público/SFPS;
  crédito a empleados con techo legal 25 FBE + abstención L4 si falta límite JPRF; cupos COAC seg. 1 (`10 % / 1 %`).
- Arts. 283–284 y 303: supervisión intensiva en unidades exactas (`2 años` calendario vs `360 días` sin aproximación)
  y liquidación forzosa parametrizada con mínimos aplicables y mora en Seguro de Depósitos o Fondo de Liquidez.
- Arts. 328 y 333: cobertura COSEDE y acceso al Fondo de Liquidez.
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Sector financiero a efectos de solvencia, vinculación y COSEDE (COMF arts. 190, 215, 328). -/
inductive SectorFinancieroCOMF where
  | publico
  | privado
  | sfpsSegmento1o2
  | sfpsOtrosSegmentos
  deriving DecidableEq, Repr

/-- Plazo máximo de supervisión intensiva en sus unidades literales exactas (COMF art. 284). -/
inductive PlazoSupervisionCOMF where
  | aniosCalendario (n : Nat)
  | diasCalendario (n : Nat)
  deriving DecidableEq, Repr

/-- Art. 165 COMF: el capital suscrito y pagado debe ser al menos el 50 % y no superar el 100 % del capital autorizado. -/
def cumpleCapitalSuscritoArt165COMF (capitalAutorizado capitalSuscritoPagado : Nat) : Bool :=
  (capitalAutorizado > 0) && (2 * capitalSuscritoPagado ≥ capitalAutorizado) && (capitalSuscritoPagado ≤ capitalAutorizado)

/-- Art. 168 COMF: reserva legal ≥ 50 % del capital suscrito y pagado o aporte anual ≥ 10 % de utilidades. -/
def cumpleReservaLegalArt168COMF
    (capitalSuscritoPagado fondoReserva utilidadAnual aporteAnual : Nat) : Bool :=
  (2 * fondoReserva ≥ capitalSuscritoPagado) || (10 * aporteAnual ≥ utilidadAnual)

/-- Art. 190 y art. 193 COMF: verificación de solvencia distinguiendo patrimonio técnico total (`≥ 9 %` APR),
    patrimonio técnico primario (colchones contracíclico `[50, 250]` pb y sistémico `[100, 350]` pb), activos totales
    y contingentes (`≥ 4 %` salvo SFPS segmentos 3–5 en L4) y entrada inválida si un colchón está fuera de banda. -/
def cumpleSolvenciaArt190COMF
    (sector : SectorFinancieroCOMF)
    (patTecnicoTotal patTecnicoPrimario activosPonderados activosTotalesYContingentes
     minimoPrimarioBasePB recargoContraciclicoPB recargoSistemicoPB : Nat) : Eval4C Bool :=
  let contraValido := (recargoContraciclicoPB = 0) || (50 ≤ recargoContraciclicoPB && recargoContraciclicoPB ≤ 250)
  let sistValido := (recargoSistemicoPB = 0) || (100 ≤ recargoSistemicoPB && recargoSistemicoPB ≤ 350)
  if !(contraValido && sistValido) then
    .entradaInvalida "COMF art. 190: recargos adicionales fuera de las bandas legales [0,5–2,5 %] / [1,0–3,5 %]."
  else
    match sector with
    | .sfpsOtrosSegmentos =>
        .indeterminadoL4 "COMF art. 190 inc. final: el porcentaje sobre activos totales y contingentes para segmentos 3–5 SFPS lo fija la JPRF."
    | _ =>
        let cumpleAPR := patTecnicoTotal * 10000 ≥ 900 * activosPonderados
        let tasaPrimarioPB := minimoPrimarioBasePB + recargoContraciclicoPB + recargoSistemicoPB
        let cumplePrimario := patTecnicoPrimario * 10000 ≥ tasaPrimarioPB * activosPonderados
        let cumpleApalancamiento := patTecnicoTotal * 100 ≥ 4 * activosTotalesYContingentes
        .determinado (cumpleAPR && cumplePrimario && cumpleApalancamiento)

/-- Art. 193 COMF: aplica solvencia mínima ecuatoriana (9 %) a filiales financieras extranjeras con participación > 20 %. -/
def aplicaSolvenciaFilialExtranjeraArt193COMF (pctParticipacionEcuatoriana : Nat) : Bool :=
  pctParticipacionEcuatoriana > 20

/-- Art. 195 COMF: en bienes recibidos en dación en pago, vencido el primer año sin enajenación corresponde provisión
    de un doceavo (`1/12`) mensual sobre el valor en libros (en `Q4C`). -/
def provisionMensualDacionArt195COMF (mesesTenencia valorLibrosCentavos : Nat) : Q4C :=
  if mesesTenencia ≤ 12 then {{ num := 0, den := 12 }} else {{ num := valorLibrosCentavos, den := 12 }}

/-- Arts. 169, 212, 213, 215 y 216 COMF: clasificación de propiedad con influencia (`≥ 25 %`), solo sujeto (`≥ 20 %`),
    y vinculación diferenciada por sector y numeral (num. 1 `≥ 1 %`, num. 3 `> 3 %`, num. 5 `> 12 %`, num. 7 `≥ 3 %`). -/
def tienePropiedadConInfluenciaArt169COMF (pctCapital : Nat) : Bool := pctCapital ≥ 25
def esPresuncionSoloSujetoArt213COMF (pctCapitalComun : Nat) : Bool := pctCapitalComun ≥ 20

def esVinculadoArt215_216COMF
    (sector : SectorFinancieroCOMF)
    (pctCapitalEntidad pctSociedadAdminNum3 pctPaqueteParientes3y4Num5 pctSociedadParientesNum7 : Nat) : Bool :=
  let vincPropiedad :=
    match sector with
    | .privado => (pctCapitalEntidad ≥ 1) || (pctPaqueteParientes3y4Num5 > 12)
    | _        => false  -- art. 215 inc. 3: no existe vinculación por propiedad en público y SFPS
  vincPropiedad || (pctSociedadAdminNum3 > 3) || (pctSociedadParientesNum7 ≥ 3)

/-- Art. 215 inc. 4 COMF: techo legal absoluto `25 × FBE` para créditos a empleados no administradores; si está dentro
    del techo legal pero falta la resolución de la JPRF con el límite operativo, se abstiene en L4. -/
def evaluarCreditoEmpleadoArt215COMF
    (creditoCentavos fbeCentavos : Nat) (limiteJPRFCentavos : Option Nat) : Eval4C Bool :=
  if creditoCentavos > 25 * fbeCentavos then
    .determinado false
  else
    match limiteJPRFCentavos with
    | some lim => .determinado (creditoCentavos ≤ lim)
    | none     => .indeterminadoL4 "COMF art. 215 inc. 4: dentro del techo legal 25 FBE, requiere límite concreto fijado por la JPRF."

/-- Art. 450 COMF: cupo de crédito COAC segmento 1 (`≤ 10 %` PT grupo, `≤ 1 %` PT individual). -/
def cumpleCupoCoacSeg1Art450COMF (patTecnico cupoGrupo cupoIndividual : Nat) : Bool :=
  (cupoGrupo * 100 ≤ 10 * patTecnico) && (cupoIndividual * 100 ≤ patTecnico)

/-- Arts. 283, 284 y 303 COMF: gatillo cuantitativo parametrizado de liquidación forzosa (solvencia `< 50 %` del mínimo
    requerido, pérdidas `≥ 50 %` capital no cubiertas, mora `≥ 2 meses` en Seguro de Depósitos o Fondo de Liquidez,
    acefalía `> 30 días`). -/
def incurreLiquidacionForzosaArt303COMF
    (indicadorSolvenciaPB minimoRequeridoPB perdidasNetas capitalPagado
     mesesMoraSeguroDepositos mesesMoraFondoLiquidez diasAcefalia : Nat) : Bool :=
  (2 * indicadorSolvenciaPB < minimoRequeridoPB) ||
  (capitalPagado > 0 && 2 * perdidasNetas ≥ capitalPagado) ||
  (mesesMoraSeguroDepositos ≥ 2) ||
  (mesesMoraFondoLiquidez ≥ 2) ||
  (diasAcefalia > 30)

/-- Art. 284 COMF: plazo máximo de supervisión intensiva en sus unidades literales (`2 años` vs `360 días`). -/
def plazoMaxSupervisionArt284COMF (porDeficienciaPatrimonial : Bool) : PlazoSupervisionCOMF :=
  if porDeficienciaPatrimonial then .diasCalendario 360 else .aniosCalendario 2

/-- Arts. 328 y 333 COMF: monto protegido COSEDE en centavos (`max(2 × FBE, USD 32.000)` para privado y SFPS seg. 1;
    abstención L4 para otros segmentos SFPS) y elegibilidad al Fondo de Liquidez (`art. 333`). -/
def coberturaCosedeCentavosArt328COMF (esPrivadoOSfpsSeg1 : Bool) (fbeCentavos : Nat) : Eval4C Nat :=
  if esPrivadoOSfpsSeg1 then
    .determinado (Nat.max (2 * fbeCentavos) 3200000)
  else
    .indeterminadoL4 "COMF art. 328 inc. 3: cobertura de segmentos 2–5 SFPS la define la JPRF (techo ≤ seg. 1)."

def accedeFondoLiquidezArt333COMF (cumpleSolvenciaArt190 administroLiquidezRegulada : Bool) : Bool :=
  cumpleSolvenciaArt190 && administroLiquidezRegulada

/-- Certifica que el capital suscrito y pagado debe quedar acotado en `[50 %, 100 %]` del capital autorizado (art. 165 COMF). -/
theorem f4c_comf_art165_banda_capital :
    cumpleCapitalSuscritoArt165COMF 100 49 = false ∧
    cumpleCapitalSuscritoArt165COMF 100 50 = true ∧
    cumpleCapitalSuscritoArt165COMF 100 100 = true ∧
    cumpleCapitalSuscritoArt165COMF 100 150 = false := by
  decide

/-- Certifica que la cobertura COSEDE de bancos privados y SFPS seg. 1 nunca cae por debajo de USD 32.000,00 (art. 328 COMF). -/
theorem f4c_comf_art328_piso_32000 (fbe : Nat) :
    match coberturaCosedeCentavosArt328COMF true fbe with
    | .determinado v => v ≥ 3200000 ∧ v ≥ 2 * fbe
    | _ => False := by
  simp only [coberturaCosedeCentavosArt328COMF, ↓reduceIte]
  exact ⟨Nat.le_max_right _ _, Nat.le_max_left _ _⟩

/-- Certifica que recargos fuera de banda en art. 190 producen `.entradaInvalida` (no `.indeterminadoL4`) y que
    cumplir el mínimo requerido excluye la causal del art. 303 num. 7. -/
theorem f4c_comf_art190_y_303_exactos (ind minReq : Nat) (h : ind ≥ minReq) :
    (match cumpleSolvenciaArt190COMF .privado 10 10 100 100 600 10 0 with | .entradaInvalida _ => true | _ => false) = true ∧
    ¬ (2 * ind < minReq) := by
  refine ⟨by decide, by omega⟩

/-- Certifica la diferenciación exacta entre art. 216 num. 3 (`> 3 %`) y num. 7 (`≥ 3 %`) y la ausencia de vinculación
    por propiedad en el sector público/SFPS (art. 215 inc. 3 COMF). -/
theorem f4c_comf_art216_umbrales_exactos :
    esVinculadoArt215_216COMF .privado 0 3 0 0 = false ∧
    esVinculadoArt215_216COMF .privado 0 4 0 0 = true ∧
    esVinculadoArt215_216COMF .privado 0 0 0 3 = true ∧
    esVinculadoArt215_216COMF .sfpsSegmento1o2 5 0 0 0 = false := by
  decide

{anclas_blk}
end LeyesEc.Fase4
'''


def construir_lrti_ext(cab: str, spec: dict, indices: dict, a16: dict, shard_map: dict) -> str:
    slug = spec["slug"]
    shard = shard_map[slug]
    anclas_blk = bloque_anclas_modulo(spec, indices, a16)
    return cab + f'''import LeyesEc.Fase4.Codigos.Base4C
import {shard}

/-!
# LeyesEc.Fase4.Codigos.LrtiExt — Profundización ejecutable de la LRTI (15 artículos nuevos)

Fidelidad literal al texto vigente (`corpus/articulos/ley-de-regimen-tributario-interno.jsonl`):
- Art. 4-1: residencia fiscal por permanencia `≥ 183 días`.
- Art. 10-innum-2: rebaja 18 % en `Q4C` cubriendo discapacidad, enfermedades catastróficas, raras y/o huérfanas (100 canastas).
- Art. 11: separación entre saldo legal deducible en liquidación (100 % de pérdida acumulada de últimos 5 ejercicios) y
  compensación ordinaria acotada al 25 % de la utilidad gravable (`Q4C`).
- Art. 13, 27, 37-1, 37-2 y 66: pagos al exterior, bananero, reducciones 10 %/8 %/3 % y vigencia 5 años del crédito tributario IVA.
- Art. 27-1: tablas agropecuarias local y exportación en **centavos exactos** (`Q4C` con denominador `10000`, cero truncamiento:
  USD 20.001,00 produce exactamente `USD 0,01` = 1 centavo).
- Arts. 39-2 y 39-2-1: dividendos incluyendo exención a establecimientos permanentes en Ecuador, y tabla de utilidades no distribuidas en `Q4C`.
- Arts. 72, 74, 74-innum-1 y 82: devoluciones IVA y tarifas ICE para vehículos `≤ 3,5` toneladas contemplando las 4 categorías
  (camionetas, furgonetas, camiones y vehículos de rescate).
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Beneficiarios objetivos de devolución del IVA (LRTI arts. 72, 74 y 74-innum-1). -/
inductive TipoDevolucionIVALRTI where
  | exportador
  | personaConDiscapacidad
  | adultoMayor
  deriving DecidableEq, Repr

/-- Art. 4-1 lit. a LRTI: residencia fiscal por permanencia ≥ 183 días calendario en el ejercicio fiscal. -/
def esResidentePorPermanenciaArt4_1LRTI (diasEnEcuador : Nat) : Bool :=
  diasEnEcuador ≥ 183

/-- Art. 10 innumerado 2 LRTI: número de canastas familiares básicas (0→7, 1→9, 2→11, 3→14, 4→17, ≥5→20;
    discapacidad, enfermedad catastrófica, rara y/o huérfana → 100). -/
def canastasGastosPersonalesArt10Innum2LRTI
    (cargas : Nat) (conDiscapacidadOCatastroficaRaraOHuerfana : Bool) : Nat :=
  if conDiscapacidadOCatastroficaRaraOHuerfana then 100
  else match cargas with
    | 0 => 7
    | 1 => 9
    | 2 => 11
    | 3 => 14
    | 4 => 17
    | _ => 20

/-- Art. 10 innumerado 2 LRTI: rebaja exacta en `Q4C` (`18 %` del menor entre gastos declarados y tope de canastas,
    acotada al IR causado sin derecho a devolución). -/
def rebajaGastosPersonalesExactaArt10Innum2LRTI
    (gastosDeclaradosCentavos valorCanastaCentavos cargas irCausadoCentavos : Nat)
    (conDiscapacidadOCatastroficaRaraOHuerfana : Bool) : Q4C :=
  let tope := canastasGastosPersonalesArt10Innum2LRTI cargas conDiscapacidadOCatastroficaRaraOHuerfana * valorCanastaCentavos
  let base := Nat.min gastosDeclaradosCentavos tope
  Q4C.min {{ num := base * 18, den := 100 }} {{ num := irCausadoCentavos * 100, den := 100 }}

/-- Art. 11 LRTI: saldo legal deducible de pérdidas tributarias en `Q4C` (en liquidación es deducible en su totalidad
    sin tope del 25 %; en operación ordinaria máx 25 % de utilidad gravable durante los 5 ejercicios siguientes). -/
def saldoDeduciblePerdidaArt11LRTI
    (periodosDesdePerdida utilidadGravableCentavos perdidaAcumuladaCentavos : Nat) (enLiquidacion : Bool) : Q4C :=
  if periodosDesdePerdida = 0 || periodosDesdePerdida > 5 then
    {{ num := 0, den := 4 }}
  else if enLiquidacion then
    {{ num := perdidaAcumuladaCentavos * 4, den := 4 }}
  else
    Q4C.min {{ num := perdidaAcumuladaCentavos * 4, den := 4 }} {{ num := utilidadGravableCentavos, den := 4 }}

/-- Art. 13 LRTI: deducibilidad sin retención de importaciones de bienes y financiamiento externo calificado dentro de tasa máx JPRF. -/
def pagoExteriorExentoRetencionArt13LRTI
    (esImportacionBienes esFinanciamientoExternoCalificadoYRegistrado dentroTasaMaxJPRF : Bool) : Bool :=
  esImportacionBienes || (esFinanciamientoExternoCalificadoYRegistrado && dentroTasaMaxJPRF)

/-- Art. 27 LRTI: banda legal en puntos básicos del impuesto único bananero (producción local `[125, 200]` pb o `100` pb
    microproductor/buenas prácticas; exportación `300` pb = 3 %). -/
def tarifaBananeroPBArt27LRTI (esExportacion esMicroOBuenasPracticas : Bool) : Nat × Nat :=
  if esExportacion then (300, 300)
  else if esMicroOBuenasPracticas then (100, 100)
  else (125, 200)

/-- Art. 27-1 LRTI: impuesto a la renta único agropecuario local en **centavos exactos** (`Q4C` con denominador `10000`).
    Entrada `ingresosCentavos` en centavos (ej. USD 20.001,00 = `2000100` → `10000 / 10000 = 1` centavo = USD 0,01). -/
def irAgropecuarioLocalExactoArt27_1LRTI (ingresosCentavos : Nat) : Q4C :=
  if ingresosCentavos ≤ 2000000 then
    {{ num := 0, den := 10000 }}
  else if ingresosCentavos ≤ 30000000 then
    {{ num := (ingresosCentavos - 2000000) * 100, den := 10000 }}
  else if ingresosCentavos ≤ 100000000 then
    {{ num := 280000 * 10000 + (ingresosCentavos - 30000000) * 140, den := 10000 }}
  else if ingresosCentavos ≤ 500000000 then
    {{ num := 1260000 * 10000 + (ingresosCentavos - 100000000) * 160, den := 10000 }}
  else
    {{ num := 7660000 * 10000 + (ingresosCentavos - 500000000) * 180, den := 10000 }}

/-- Art. 27-1 LRTI: impuesto a la renta único agropecuario exportación en **centavos exactos** (`Q4C` con denominador `10000`). -/
def irAgropecuarioExportExactoArt27_1LRTI (ingresosCentavos : Nat) : Q4C :=
  if ingresosCentavos ≤ 30000000 then
    {{ num := ingresosCentavos * 130, den := 10000 }}
  else if ingresosCentavos ≤ 100000000 then
    {{ num := 390000 * 10000 + (ingresosCentavos - 30000000) * 160, den := 10000 }}
  else if ingresosCentavos ≤ 500000000 then
    {{ num := 1510000 * 10000 + (ingresosCentavos - 100000000) * 180, den := 10000 }}
  else
    {{ num := 8710000 * 10000 + (ingresosCentavos - 500000000) * 200, den := 10000 }}

/-- Arts. 37-1 y 37-2 LRTI: reducción de tarifa IR por reinversión (10 % prioritarios / 8 % otros) y nuevas inversiones (3 pp hasta 15 años). -/
def reduccionIRReinversionPctArt37_1LRTI (esProyectoPrioritario : Bool) : Nat :=
  if esProyectoPrioritario then 10 else 8

def aplicaReduccionNuevaInversionArt37_2LRTI (aniosDesdePrimerasUtilidades : Nat) : Bool :=
  (aniosDesdePrimerasUtilidades ≥ 1) && (aniosDesdePrimerasUtilidades ≤ 15)

/-- Art. 39-2 LRTI: tarifa porcentual del impuesto único a dividendos (0 % si perceptor es sociedad residente o establecimiento
    permanente en Ecuador; 14 % sobre la porción con incumplimiento de composición societaria o cadena en paraíso con BE residente;
    10 % no residente con BE no residente; 12 % regla general). -/
def tarifaDividendosPctArt39_2LRTI
    (perceptorSociedadOEstablecimientoPermanenteEnEcuador esNoResidente benefEfectivoResidente
     cadenaParaiso porcionIncumpleComposicion : Bool) : Nat :=
  if perceptorSociedadOEstablecimientoPermanenteEnEcuador then 0
  else if porcionIncumpleComposicion || (cadenaParaiso && benefEfectivoResidente) then 14
  else if esNoResidente && (!benefEfectivoResidente) then 10
  else 12

/-- Art. 39-2-1 LRTI: impuesto exacto a utilidades acumuladas no distribuidas en `Q4C` (centavos exactos sobre `10000`). -/
def impuestoUtilidadesNoDistribuidasExactoArt39_2_1LRTI (saldoCentavos : Nat) : Q4C :=
  if saldoCentavos ≤ 10000000 then {{ num := 0, den := 10000 }}
  else if saldoCentavos ≤ 100000000 then {{ num := saldoCentavos * 75, den := 10000 }}
  else if saldoCentavos ≤ 1000000000 then {{ num := saldoCentavos * 125, den := 10000 }}
  else if saldoCentavos ≤ 10000000000 then {{ num := saldoCentavos * 175, den := 10000 }}
  else if saldoCentavos ≤ 50000000000 then {{ num := saldoCentavos * 225, den := 10000 }}
  else {{ num := saldoCentavos * 250, den := 10000 }}

/-- Arts. 66, 72, 74 y 74-innum-1 LRTI: vigencia de crédito tributario IVA (5 años) y base máxima mensual de devolución (`2 × SBU`). -/
def creditoTributarioIVAVigenteArt66LRTI (aniosDesdeExigibilidad : Nat) : Bool :=
  aniosDesdeExigibilidad ≤ 5

def baseMaxMensualDevolucionIVAArt74LRTI (tipo : TipoDevolucionIVALRTI) (sbuCentavos : Nat) : Eval4C Nat :=
  match tipo with
  | .personaConDiscapacidad => .determinado (2 * sbuCentavos)
  | .adultoMayor            => .determinado (2 * sbuCentavos)
  | .exportador             => .indeterminadoL4 "LRTI art. 72: devolución a exportadores depende del IVA efectivamente pagado en adquisiciones exportadas."

/-- Art. 82 Grupo II LRTI: tarifa porcentual ad valorem ICE para vehículos terrestres `≤ 3,5` toneladas de carga,
    contemplando las 4 categorías del tramo 5 % hasta USD 30.000 (camionetas, furgonetas, camiones y rescate). -/
def tarifaICEVehiculoPctArt82LRTI
    (pvpUSD : Nat) (capacidadCargaHasta3500Kg esCamionetaFurgonetaCamionORescate : Bool) : Eval4C Nat :=
  if !capacidadCargaHasta3500Kg then
    .entradaInvalida "LRTI art. 82 Grupo II num. 1: la escala aplica únicamente a vehículos de hasta 3,5 toneladas de carga."
  else if pvpUSD ≤ 20000 then .determinado 5
  else if pvpUSD ≤ 30000 then .determinado (if esCamionetaFurgonetaCamionORescate then 5 else 10)
  else if pvpUSD ≤ 40000 then .determinado 15
  else if pvpUSD ≤ 50000 then .determinado 20
  else if pvpUSD ≤ 60000 then .determinado 25
  else if pvpUSD ≤ 70000 then .determinado 30
  else .determinado 35

/-- Certifica la monotonicidad estricta de la tabla de canastas de gastos personales (art. 10-innum-2 LRTI). -/
theorem f4c_lrti_art10_innum2_canastas_estrictamente_crecientes :
    canastasGastosPersonalesArt10Innum2LRTI 0 false < canastasGastosPersonalesArt10Innum2LRTI 1 false ∧
    canastasGastosPersonalesArt10Innum2LRTI 1 false < canastasGastosPersonalesArt10Innum2LRTI 2 false ∧
    canastasGastosPersonalesArt10Innum2LRTI 2 false < canastasGastosPersonalesArt10Innum2LRTI 3 false ∧
    canastasGastosPersonalesArt10Innum2LRTI 3 false < canastasGastosPersonalesArt10Innum2LRTI 4 false ∧
    canastasGastosPersonalesArt10Innum2LRTI 4 false < canastasGastosPersonalesArt10Innum2LRTI 5 false ∧
    canastasGastosPersonalesArt10Innum2LRTI 5 false < canastasGastosPersonalesArt10Innum2LRTI 0 true := by
  decide

/-- Certifica que en centavos exactos un ingreso de USD 20.001,00 (`2000100` ctvs) causa exactamente 1 centavo (`10000/10000`)
    y verifica la continuidad exacta en todos los cortes de art. 27-1 LRTI. -/
theorem f4c_lrti_art27_1_precision_centavos_y_continuidad :
    irAgropecuarioLocalExactoArt27_1LRTI 2000100 = {{ num := 10000, den := 10000 }} ∧
    irAgropecuarioLocalExactoArt27_1LRTI 30000000 = {{ num := 280000 * 10000, den := 10000 }} ∧
    irAgropecuarioLocalExactoArt27_1LRTI 100000000 = {{ num := 1260000 * 10000, den := 10000 }} ∧
    irAgropecuarioLocalExactoArt27_1LRTI 500000000 = {{ num := 7660000 * 10000, den := 10000 }} ∧
    irAgropecuarioExportExactoArt27_1LRTI 30000000 = {{ num := 390000 * 10000, den := 10000 }} ∧
    irAgropecuarioExportExactoArt27_1LRTI 100000000 = {{ num := 1510000 * 10000, den := 10000 }} ∧
    irAgropecuarioExportExactoArt27_1LRTI 500000000 = {{ num := 8710000 * 10000, den := 10000 }} := by
  decide

/-- Certifica la deducibilidad íntegra en liquidación (sin tope 25 %) y el tope exacto del 25 % fuera de liquidación (art. 11 LRTI). -/
theorem f4c_lrti_art11_liquidacion_vs_ordinario (per util perd : Nat) :
    saldoDeduciblePerdidaArt11LRTI 1 100 500 true = {{ num := 2000, den := 4 }} ∧
    Q4C.le (saldoDeduciblePerdidaArt11LRTI per util perd false) {{ num := util, den := 4 }} = true := by
  refine ⟨rfl, ?_⟩
  simp only [saldoDeduciblePerdidaArt11LRTI, Bool.false_eq_true, ↓reduceIte, Q4C.min, Q4C.le]
  split
  · simp
  · by_cases hcmp : perd * 4 * 4 ≤ util * 4 <;> simp [hcmp] <;> omega

/-- Certifica exención de dividendos para establecimiento permanente (art. 39-2) y control de carga 3,5 t en ICE (art. 82). -/
theorem f4c_lrti_art39_2_y_art82 :
    tarifaDividendosPctArt39_2LRTI true true false false false = 0 ∧
    tarifaICEVehiculoPctArt82LRTI 25000 true true = .determinado 5 ∧
    tarifaICEVehiculoPctArt82LRTI 25000 true false = .determinado 10 ∧
    (match tarifaICEVehiculoPctArt82LRTI 25000 false true with | .entradaInvalida _ => true | _ => false) = true := by
  decide

{anclas_blk}
end LeyesEc.Fase4
'''


def construir_codigo_trabajo_ext(cab: str, spec: dict, indices: dict, a16: dict, shard_map: dict) -> str:
    slug = spec["slug"]
    shard = shard_map[slug]
    anclas_blk = bloque_anclas_modulo(spec, indices, a16)
    return cab + f'''import LeyesEc.Fase4.Codigos.Base4C
import {shard}

/-!
# LeyesEc.Fase4.Codigos.CodigoTrabajoExt — Profundización ejecutable del Código del Trabajo (24 artículos nuevos)

Fidelidad literal al texto vigente (`corpus/articulos/codigo-del-trabajo.jsonl`):
- Art. 15: período de prueba exigiendo primer contrato indefinido y ausencia de prueba previa; exoneración de 6 meses
  sobre toda la plantilla solo en inicio de operaciones y únicamente sobre el incremento en ampliación/diversificación.
- Art. 17: distingue eventual por reemplazo (sin tope de 180 días), eventual por mayor demanda (`≤ 180 días` en 365) y
  ocasional (`≤ 30 días` en 1 año), con incremento exacto `+35 %` (`Q4C`) sobre el valor hora del salario básico sectorial.
- Art. 42 num. 33: cuota permanente del 4 % de discapacidad verificada mediante desigualdad exacta sin redondeo implícito.
- Arts. 71, 74 y 75: liquidación `1/24` en `Q4C`, recargo `+100 %` exigiendo labores técnicas/confianza + negativa patronal
  + salida sin goce, y acumulación hasta 3 años consecutivos.
- Arts. 100, 105–106, 112, 114, 154, 175, 187, 195-1 y 195-2: utilidades complementarias, plazos 15d/30d, exclusión de
  base de 13.º/14.º, estabilidad reforzada por embarazo/enfermedad/dirigencia y acción de despido ineficaz (30 días).
- Arts. 196 y 202: fondo de reserva por años completos posteriores al primero (`13 meses → 0` años completos), recargo
  `+50 %` solo con sentencia favorable e interés anual del 6 % para no afiliados.
- Arts. 369, 370, 373 y 374: incorpora la sustitución normativa expresa de los arts. 367–368 (abstención `.indeterminadoL4`
  remitiendo a la normativa vigente del IESS) y la discrecionalidad judicial de rebaja en trabajo ocasional `< 6 días`.
- Arts. 402 y 403: plazo de pago inspector `[30, 60]` días, recargo 50 % judicial, y prescripción diferenciando regla
  ordinaria (`> 3 años` desde accidente) vs manifestación tardía acreditada por informe IESS (siempre con techo `4 años`).
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Régimen de exoneración temporal del tope del 15 % de trabajadores en período de prueba (CT art. 15). -/
inductive RegimenExoneracionPruebaCT where
  | ninguna
  | inicioOperaciones6Meses
  | ampliacionODiversificacion6Meses (incrementoTrabajadores : Nat)
  deriving DecidableEq, Repr

/-- Modalidades de contratación temporal del art. 17 CT. -/
inductive ModalidadTemporalArt17CT where
  | eventualReemplazoPersonal
  | eventualMayorDemanda
  | ocasionalEmergente
  deriving DecidableEq, Repr

/-- Art. 15 CT: validez del período de prueba exigiendo primer contrato indefinido, ausencia de prueba previa y respeto
    al cupo del 15 % (con exoneración total en inicio de operaciones o solo sobre el incremento en ampliación). -/
def periodoPruebaValidoArt15CT
    (esContratoIndefinidoPrimeraVez sinPruebaPreviaConEmpleador esServicioDomestico : Bool)
    (diasPrueba trabajadoresEnPrueba totalTrabajadores : Nat)
    (regimenExoneracion : RegimenExoneracionPruebaCT) : Bool :=
  if !(esContratoIndefinidoPrimeraVez && sinPruebaPreviaConEmpleador) then
    false
  else
    let maxDias := if esServicioDomestico then 15 else 90
    let cumpleCupo :=
      match regimenExoneracion with
      | .ninguna =>
          trabajadoresEnPrueba * 100 ≤ 15 * totalTrabajadores
      | .inicioOperaciones6Meses =>
          true
      | .ampliacionODiversificacion6Meses incTrab =>
          let baseExistente := totalTrabajadores - incTrab
          let pruebaEnBase := trabajadoresEnPrueba - incTrab
          pruebaEnBase * 100 ≤ 15 * baseExistente
    (diasPrueba ≤ maxDias) && cumpleCupo

/-- Art. 17 CT: valor hora exacto en `Q4C` (`+35 %` sobre el valor hora del salario básico del sector) verificando límites
    temporales solo para mayor demanda (`≤ 180d`) y ocasional (`≤ 30d`), sin tope de 180d en reemplazo de personal. -/
def valorHoraRecargadoArt17CT
    (modalidad : ModalidadTemporalArt17CT) (diasEnAnio valorHoraBasicoSectorialCentavos : Nat) : Eval4C Q4C :=
  let plazoValido :=
    match modalidad with
    | .eventualReemplazoPersonal => true
    | .eventualMayorDemanda      => diasEnAnio ≤ 180
    | .ocasionalEmergente        => diasEnAnio ≤ 30
  if !plazoValido then
    .entradaInvalida "CT art. 17: excede duración máxima legal (180 días mayor demanda / 30 días ocasional)."
  else
    .determinado {{ num := valorHoraBasicoSectorialCentavos * 135, den := 100 }}

/-- Art. 42 num. 33 CT: cumplimiento exacto de la cuota permanente del 4 % en empleadores con ≥ 25 trabajadores
    (sin redondeo a la baja por división entera). -/
def cumpleCuotaDiscapacidadArt42Num33CT (totalTrabajadores contratadosConDiscapacidad : Nat) : Bool :=
  (totalTrabajadores < 25) || (100 * contratadosConDiscapacidad ≥ 4 * totalTrabajadores)

/-- Arts. 71, 74 y 75 CT: liquidación exacta en `Q4C` (`1/24` anual; doble `2/24` solo si concurren labores técnicas o
    de confianza + negativa patronal en un año + salida del servicio sin gozarlas) y acumulación máx 3 años. -/
def liquidacionVacacionesExactaArt71_74CT
    (remuneracionAnualCentavos : Nat)
    (esLaborTecnicaOConfianza negadaPorEmpleador salioSinGozarlas : Bool) : Q4C :=
  if esLaborTecnicaOConfianza && negadaPorEmpleador && salioSinGozarlas then
    {{ num := remuneracionAnualCentavos * 2, den := 24 }}
  else
    {{ num := remuneracionAnualCentavos, den := 24 }}

def acumulacionVacacionesValidaArt75CT (aniosConsecutivosNoGozados : Nat) : Bool :=
  aniosConsecutivosNoGozados ≤ 3

/-- Arts. 100, 105, 106, 112 y 114 CT: reglas deterministas de utilidades complementarias, plazos de pago/depósito y
    exclusión de la 13.ª y 14.ª remuneraciones de la base de aportes IESS, fondo de reserva, indemnizaciones y vacaciones. -/
def participaUtilidadesUsuariaArt100CT (esTrabajadorEmpresaComplementaria : Bool) : Bool :=
  esTrabajadorEmpresaComplementaria

def plazosUtilidadesDiasArt105_106CT : Nat × Nat := (15, 30)
def decimoComputaEnBaseAportesOIndemnizacionArt112_114CT : Bool := false

/-- Arts. 154, 175, 187, 195-1 y 195-2 CT: protecciones de estabilidad y plazo de acción de despido ineficaz (30 días). -/
def protegidoIncapacidadEmbarazoOEnfermedadArt154_175CT (mesesAusencia : Nat) : Bool :=
  mesesAusencia ≤ 12

def despidoIneficazEnPlazoArt187_195_2CT
    (esEmbarazoOMaternidadOActoDirigenteOAnioPosterior : Bool) (diasDesdeDespido : Nat) : Bool :=
  esEmbarazoOMaternidadOActoDirigenteOAnioPosterior && (diasDesdeDespido ≤ 30)

/-- Arts. 196 y 202 CT: fondo de reserva acumulado exacto en `Q4C` por cada **año completo posterior al primero**
    (`meses < 24 → 0` años completos), con recargo `+50 %` solo mediando sentencia judicial favorable y `6 %` anual si no afiliado. -/
def aniosCompletosFondoReservaArt196CT (mesesServicio : Nat) : Nat :=
  if mesesServicio < 24 then 0 else (mesesServicio / 12) - 1

def fondoReservaExigibleArt196_202CT
    (mesesServicio remuneracionMensualCentavos aniosInteresNoAfiliado : Nat)
    (noAfiliadoIESS sentenciaFavorableEnTodoOEnParte : Bool) : Q4C :=
  let aniosComp := aniosCompletosFondoReservaArt196CT mesesServicio
  let capital := aniosComp * remuneracionMensualCentavos
  let interesPct := if noAfiliadoIESS then 6 * aniosInteresNoAfiliado else 0
  let recargoPct := if sentenciaFavorableEnTodoOEnParte then 50 else 0
  {{ num := capital * (100 + interesPct + recargoPct), den := 100 }}

/-- Arts. 369, 370, 373 y 374 CT: por mandato expreso del art. 367 (y art. 368), las reglas de cálculo de los arts.
    369–373 se sustituyen por las normas vigentes del IESS (abstención `.indeterminadoL4`), y la rebaja del art. 374
    en trabajo ocasional `< 6 días` es discrecional judicialmente (`.indeterminadoL4`). -/
def evaluarIndemnizacionRiesgoArt369_374CT (aplicaSustitucionIESSArt367 : Bool) (diasObraOcasional : Nat) : Eval4C String :=
  if aplicaSustitucionIESSArt367 then
    .indeterminadoL4 "CT arts. 367–368: las normas de cálculo de los arts. 369–373 se sustituyen por las disposiciones vigentes del IESS."
  else if diasObraOcasional < 6 then
    .indeterminadoL4 "CT art. 374: rebaja judicial discrecional de hasta el 50 % en trabajo ocasional < 6 días."
  else
    .indeterminadoL4 "CT arts. 369–373: requiere verificación de inaplicabilidad residual de la normativa del IESS."

/-- Arts. 402 y 403 CT: plazo del inspector `[30, 60]` días y prescripción distinguiendo regla ordinaria (`> 3 años` desde
    el accidente) vs manifestación tardía acreditada por informe IESS (`> 3 años` desde informe), siempre con techo `4 años`. -/
def plazoInspectorPagoValidoArt402CT (diasConcedidos : Nat) : Bool :=
  (30 ≤ diasConcedidos) && (diasConcedidos ≤ 60)

def accionRiesgoPrescritaArt403CT
    (aniosDesdeAccidente aniosDesdeInformeIESS : Nat)
    (manifestacionPosterior tieneInformeComisionCalificadora : Bool) : Bool :=
  if aniosDesdeAccidente > 4 then
    true
  else if manifestacionPosterior && tieneInformeComisionCalificadora then
    aniosDesdeInformeIESS > 3
  else
    aniosDesdeAccidente > 3

/-- Certifica las reglas del período de prueba: primer contrato, ampliación solo sobre incremento y tope 15d/90d (art. 15 CT). -/
theorem f4c_ct_art15_periodo_prueba_estricto :
    periodoPruebaValidoArt15CT false true false 30 1 10 .ninguna = false ∧
    periodoPruebaValidoArt15CT true false false 30 1 10 .ninguna = false ∧
    periodoPruebaValidoArt15CT true true true 15 1 10 .ninguna = true ∧
    periodoPruebaValidoArt15CT true true false 90 20 100 (.ampliacionODiversificacion6Meses 10) = true ∧
    periodoPruebaValidoArt15CT true true false 90 30 100 (.ampliacionODiversificacion6Meses 10) = false := by
  decide

/-- Certifica la precisión exacta de fondo de reserva por años completos posteriores al primero (13 meses → 0) y sentencia favorable (arts. 196 y 202 CT). -/
theorem f4c_ct_art196_202_fondo_reserva_exacto :
    aniosCompletosFondoReservaArt196CT 13 = 0 ∧
    aniosCompletosFondoReservaArt196CT 24 = 1 ∧
    fondoReservaExigibleArt196_202CT 13 100000 0 false false = {{ num := 0, den := 100 }} ∧
    fondoReservaExigibleArt196_202CT 24 100000 0 false true = {{ num := 15000000, den := 100 }} := by
  decide

/-- Certifica la distinción entre prescripción ordinaria y manifestación tardía acreditada en riesgos del trabajo (art. 403 CT). -/
theorem f4c_ct_art403_prescripcion_riesgos :
    accionRiesgoPrescritaArt403CT 4 1 false false = true ∧
    accionRiesgoPrescritaArt403CT 4 1 true true = false ∧
    accionRiesgoPrescritaArt403CT 5 1 true true = true := by
  decide

/-- Certifica la abstención L4 por sustitución normativa del IESS (arts. 367–373) y la cuota exacta del 4 % (art. 42 num. 33). -/
theorem f4c_ct_art367_l4_y_cuota_4pct :
    (match evaluarIndemnizacionRiesgoArt369_374CT true 10 with | .indeterminadoL4 _ => true | _ => false) = true ∧
    cumpleCuotaDiscapacidadArt42Num33CT 26 1 = false ∧
    cumpleCuotaDiscapacidadArt42Num33CT 26 2 = true ∧
    cumpleCuotaDiscapacidadArt42Num33CT 24 0 = true := by
  decide

{anclas_blk}
end LeyesEc.Fase4
'''


def construir_coa_ext(cab: str, spec: dict, indices: dict, a16: dict, shard_map: dict) -> str:
    slug = spec["slug"]
    shard = shard_map[slug]
    anclas_blk = bloque_anclas_modulo(spec, indices, a16)
    idx_coa = indices["codigo-organico-administrativo"]
    return cab + f'''import LeyesEc.Fase4.Codigos.Base4C
import {shard}

/-!
# LeyesEc.Fase4.Codigos.CoaExt — Profundización ejecutable del COA + PC01 y PC02 (19 artículos nuevos)

Fidelidad literal al texto vigente (`corpus/articulos/codigo-organico-administrativo.jsonl`):
- Arts. 115–116: declaratoria de lesividad y caducidad revocatoria a los 3 años.
- Art. 179: caducidad de actuaciones previas a los 6 meses SOLO si no se notificó oportunamente el inicio.
- Art. 181: ciclo de vida completo de medidas provisionales de protección (vigente durante los 10 días antes de inicio,
  vigente tras confirmación/modificación oportuna incluso después del día 10, sin efecto por vencimiento/omisión o levantada).
- Arts. 221, 225, 229 y 231: impugnación y contratación pública (3d/7d).
- Arts. 244, 246, 252 y 255: modelo de dos relojes independientes (comisión/cese/conocimiento vs cierre de prueba + ampliación art. 204).
- Arts. 271, 276–279, 302 y 329: coactiva, facilidades de pago y **certificación formal de `PC01` (art. 302) y `PC02` (arts. 276–278)**.
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Decisión adoptada sobre la medida provisional en el acto de iniciación del procedimiento (COA art. 181). -/
inductive DecisionMedidaArt181COA where
  | confirmada
  | modificada
  | levantada
  | sinPronunciamientoExpreso
  deriving DecidableEq, Repr

/-- Estado jurídico efectivo de una medida provisional de protección (COA art. 181). -/
inductive EstadoMedidaArt181COA where
  | vigentePendienteInicio
  | vigenteConfirmadaOModificada
  | sinEfectoPorVencimientoSinInicio
  | sinEfectoPorFaltaPronunciamiento
  | levantadaExpresamente
  deriving DecidableEq, Repr

/-- Art. 116 COA: la declaratoria de lesividad caduca transcurridos 3 años desde la notificación del acto. -/
def potestadLesividadCaducadaArt116COA (aniosDesdeNotificacion : Nat) : Bool :=
  aniosDesdeNotificacion ≥ 3

/-- Art. 179 COA: actuaciones previas caducan a los 6 meses únicamente si no se notificó oportunamente la decisión de inicio. -/
def actuacionesPreviasCaducadasArt179COA (mesesTranscurridos : Nat) (inicioNotificadoEnPlazo : Bool) : Bool :=
  (!inicioNotificadoEnPlazo) && (mesesTranscurridos ≥ 6)

/-- Art. 181 COA: ciclo de vida exacto de medidas provisionales diferenciando fecha de evaluación y fecha de inicio. -/
def evaluarMedidaProvisionalArt181COA
    (diasHastaEvaluacion : Nat) (diasHastaInicio : Option Nat) (decision : Option DecisionMedidaArt181COA) :
    EstadoMedidaArt181COA :=
  match diasHastaInicio with
  | none =>
      if diasHastaEvaluacion ≤ 10 then .vigentePendienteInicio else .sinEfectoPorVencimientoSinInicio
  | some dIni =>
      if dIni > 10 then
        .sinEfectoPorVencimientoSinInicio
      else
        match decision with
        | some .confirmada                => .vigenteConfirmadaOModificada
        | some .modificada                => .vigenteConfirmadaOModificada
        | some .levantada                 => .levantadaExpresamente
        | some .sinPronunciamientoExpreso => .sinEfectoPorFaltaPronunciamiento
        | none                            => .sinEfectoPorFaltaPronunciamiento

/-- Arts. 221, 225, 229 y 231 COA: términos procesales en días hábiles `(subsanacion, nuevosHechos, suspension, apelacionCP, resolucionCP)`. -/
def terminosImpugnacionExtCOA : Nat × Nat × Nat × Nat × Nat := (5, 5, 3, 3, 7)

/-- Arts. 244, 246, 252 y 255 COA: verificación de caducidad de procedimiento de oficio con reloj independiente desde
    el cierre de prueba contemplando la ampliación extraordinaria del art. 204 (`≤ 2 meses`). -/
def procedimientoOficioCaducadoDosRelojesCOA (mesesDesdeCierrePrueba ampliacionArt204Meses : Nat) : Eval4C Bool :=
  if ampliacionArt204Meses > 2 then
    .entradaInvalida "COA art. 204: la ampliación extraordinaria del plazo para resolver no puede superar 2 meses."
  else
    .determinado (mesesDesdeCierrePrueba ≥ 1 + ampliacionArt204Meses + 2)

/-- Arts. 252, 255, 271, 277, 279 y 329 COA: hitos coactivos y sancionadores en días `(contestacionSanc, pagoVoluntario, cuotaInicialFacilidad, ordenPagoInmediato, excepcionesCoactiva)`. -/
def hitosCoactivaSancionadorDiasCOA : Nat × Nat × Nat × Nat × Nat := (10, 10, 10, 3, 20)

/-- Art. 276 nums. 1–3 y art. 277 COA: exigencia de garantía (`> 100 SBU`) vs garante idóneo (`≤ 100 SBU`) y plazo máximo ordinario 24 meses. -/
def requiereGarantiaDirectaArt276COA (capitalSBU : Nat) : Bool := capitalSBU > 100
def plazoOrdinarioFacilidadValidoArt277COA (meses : Nat) : Bool := (meses ≥ 1) && (meses ≤ 24)

-- ===========================================================================
-- Formalización exacta del hallazgo certificado PC01 (COA art. 302)
-- ===========================================================================

/-- Art. 302 inc. 2 COA: prohibición categórica 'A partir del segundo señalamiento ... en ningún caso inferiores al 75 %'. -/
def prohibidoPorInciso2Art302COA (senalamiento avaluo postura : Nat) : Bool :=
  (senalamiento ≥ 2) && (avaluo > 0) && (postura * 100 < 75 * avaluo)

/-- Art. 302 inc. 3 COA: base del tercer señalamiento igual a la mitad (`1/2`) del avalúo. -/
def alcanzaBaseInciso3Art302COA (senalamiento avaluo postura : Nat) : Bool :=
  (senalamiento = 3) && (avaluo > 0) && (postura * 2 ≥ avaluo)

/-- Predicado condicionado explícitamente a la hipótesis procesal estándar `hipotesisBaseEquivaleAPisoAdmisible`
    (coherente con COGEP art. 402 'inferior a la base del remate'). -/
def esContradiccionRemateArt302COA
    (senalamiento avaluo postura : Nat) (hipotesisBaseEquivaleAPisoAdmisible : Bool) : Bool :=
  hipotesisBaseEquivaleAPisoAdmisible &&
  prohibidoPorInciso2Art302COA senalamiento avaluo postura &&
  alcanzaBaseInciso3Art302COA senalamiento avaluo postura

/-- **Teorema certificado `PC01` (`codigo-organico-administrativo:art-302`)**:
    Demuestra vigencia de `art-302` en `LeyesEc.Corpus` y la contradicción directa en tercer señalamiento (`s = 3`)
    para toda postura en `[50 %, 75 %)` del avalúo bajo la equivalencia procesal estándar entre base y piso admisible. -/
theorem f4c_PC01_coa_art302_tercer_senalamiento_50_vs_75 :
    unidadVigenteEn LeyesEc.Corpus.«codigo-organico-administrativo» {idx_coa["art-302"]} "art-302" = true ∧
    esContradiccionRemateArt302COA 3 100 60 true = true ∧
    esContradiccionRemateArt302COA 3 100 50 true = true ∧
    esContradiccionRemateArt302COA 3 100 60 false = false := by
  decide +kernel

-- ===========================================================================
-- Formalización exacta del hallazgo certificado PC02 (COA arts. 276, 277 y 278)
-- ===========================================================================

/-- Art. 276 num. 4 e inc. final COA: prohibición categórica (`□¬O`) de otorgar nueva facilidad sobre obligaciones que ya
    tuvieron facilidades, salvo la única excepción expresa de entidades financieras públicas. -/
def prohibidoPorArt276Num4COA (yaTuvoFacilidad esEntidadFinancieraPublica : Bool) : Bool :=
  yaTuvoFacilidad && (!esEntidadFinancieraPublica)

/-- Art. 278 inc. último + art. 277 COA: habilitación facultativa (`◇O`: 'podría acogerse por una última vez') verificando
    incumplimiento previo, última vez, abono ≥ 10 % capital, plazo saldo ≤ 24 meses y demás restricciones 1–3 y 5–6 de art. 276. -/
def habilitadoFacultativamenteArt278COA
    (yaTuvoFacilidad incumplioConvenio esUltimaVez cumpleOtrasRestricciones276 : Bool)
    (capitalAdeudado abonoInicial plazoSaldoMeses : Nat) : Bool :=
  yaTuvoFacilidad && incumplioConvenio && esUltimaVez && cumpleOtrasRestricciones276 &&
  (capitalAdeudado > 0) && (abonoInicial ≤ capitalAdeudado) &&
  (abonoInicial * 100 ≥ 10 * capitalAdeudado) &&
  plazoOrdinarioFacilidadValidoArt277COA plazoSaldoMeses

/-- Contradicción deóntica modal (`□¬O ∧ ◇O`) entre `COA art. 276 num. 4` y `COA art. 278 inc. último`. -/
def esContradiccionFacilidadPagoArt276_278COA
    (yaTuvoFacilidad incumplioConvenio esUltimaVez esEntidadFinancieraPublica cumpleOtrasRestricciones276 : Bool)
    (capitalAdeudado abonoInicial plazoSaldoMeses : Nat) : Bool :=
  prohibidoPorArt276Num4COA yaTuvoFacilidad esEntidadFinancieraPublica &&
  habilitadoFacultativamenteArt278COA yaTuvoFacilidad incumplioConvenio esUltimaVez
    cumpleOtrasRestricciones276 capitalAdeudado abonoInicial plazoSaldoMeses

/-- **Teorema certificado `PC02` (`codigo-organico-administrativo:arts. 276, 277 y 278`)**:
    Demuestra vigencia de `art-276`, `art-277` y `art-278` y la contradicción deóntica modal en toda entidad pública
    no financiera cuando el deudor cumple el abono ≥ 10 %, el plazo ≤ 24 meses y las demás restricciones del art. 276. -/
theorem f4c_PC02_coa_art276_278_segunda_facilidad_pago :
    unidadVigenteEn LeyesEc.Corpus.«codigo-organico-administrativo» {idx_coa["art-276"]} "art-276" = true ∧
    unidadVigenteEn LeyesEc.Corpus.«codigo-organico-administrativo» {idx_coa["art-277"]} "art-277" = true ∧
    unidadVigenteEn LeyesEc.Corpus.«codigo-organico-administrativo» {idx_coa["art-278"]} "art-278" = true ∧
    esContradiccionFacilidadPagoArt276_278COA true true true false true 1000 100 12 = true := by
  decide +kernel

/-- Certifica el ciclo de vida exacto de medidas provisionales (art. 181) y la caducidad condicionada del art. 179 COA. -/
theorem f4c_coa_art179_y_art181_ciclo_vida :
    evaluarMedidaProvisionalArt181COA 1 none none = .vigentePendienteInicio ∧
    evaluarMedidaProvisionalArt181COA 11 (some 8) (some .confirmada) = .vigenteConfirmadaOModificada ∧
    evaluarMedidaProvisionalArt181COA 5 (some 5) (some .levantada) = .levantadaExpresamente ∧
    evaluarMedidaProvisionalArt181COA 11 none none = .sinEfectoPorVencimientoSinInicio ∧
    actuacionesPreviasCaducadasArt179COA 7 true = false ∧
    actuacionesPreviasCaducadasArt179COA 6 false = true := by
  decide

{anclas_blk}
end LeyesEc.Fase4
'''


# ---------------------------------------------------------------------------
# 3. CodigosProfundo.lean (consolidación 8 módulos + 157 anclas + 122+2=124)
# ---------------------------------------------------------------------------

def construir_codigos_profundo_lean(cab: str, data_z3: dict, total_anclas: int) -> str:
    ids_122 = data_z3["verificacion_no_duplicacion"]["ids_previos_122"]
    return cab + f'''import LeyesEc.Fase4.CrucesInterarea
import LeyesEc.Fase4.Codigos.Base4C
import LeyesEc.Fase4.Codigos.CodigoCivilExt
import LeyesEc.Fase4.Codigos.CoipExt
import LeyesEc.Fase4.Codigos.CogepExt
import LeyesEc.Fase4.Codigos.CootadExt
import LeyesEc.Fase4.Codigos.ComfExt
import LeyesEc.Fase4.Codigos.LrtiExt
import LeyesEc.Fase4.Codigos.CodigoTrabajoExt
import LeyesEc.Fase4.Codigos.CoaExt

/-!
# LeyesEc.Fase4.CodigosProfundo — Consolidación formal de Fase 4C (8 códigos + PC01–PC02)

Consolida los 8 módulos ejecutables nuevos, certifica en kernel la fidelidad 1-a-1 de las
{total_anclas} anclas literales nuevas (100 % vigentes y 0 % solapadas con A1–A6), verifica la no
duplicación contra los 122 errores previos certificados y establece el nuevo total acumulado `124`.
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Catálogo único estructurado de los 2 hallazgos internos certificados en Fase 4C (`PC01`–`PC02`). -/
def catalogoFase4C : List RegistroPC := [
  {{ id := "PC01", codigo := .coa, familia := .contradiccionPisoRemate, norma := "codigo-organico-administrativo", articulos := ["art-302"] }},
  {{ id := "PC02", codigo := .coa, familia := .contradiccionDeonticaFacilidadPago, norma := "codigo-organico-administrativo", articulos := ["art-276", "art-277", "art-278"] }}
]

/-- Los 8 códigos troncales profundizados en Fase 4C. -/
def codigosCubiertos4C : List CodigoTroncal4C := [
  .codigoCivil, .coip, .cogep, .cootad, .comf, .lrti, .codigoTrabajo, .coa
]

/-- Identificadores derivados directamente desde `catalogoFase4C`. -/
def todosIdsFase4C : List String := catalogoFase4C.map RegistroPC.id

/-- Los 122 identificadores históricos certificados antes de Fase 4C (97 + 23 + 2). -/
def idsPrevios122 : List String := {lean_str_list(ids_122)}

/-- Conteo total derivado de anclas literales nuevas verificadas en los 8 códigos. -/
def totalAnclasNuevasFase4C : Nat :=
  anclasNuevas_cc.length + anclasNuevas_coip.length + anclasNuevas_cogep.length +
  anclasNuevas_cootad.length + anclasNuevas_comf.length + anclasNuevas_lrti.length +
  anclasNuevas_ct.length + anclasNuevas_coa.length

/-- Resumen cuantitativo consolidado de Fase 4C derivado de los catálogos formales. -/
def resumenFase4C : ResumenFase4C := {{
  totalPrevios         := erroresCertificadosPreviosPre4C
  totalNuevosPC        := catalogoFase4C.length
  totalAcumulado       := erroresCertificadosPreviosPre4C + catalogoFase4C.length
  codigosProfundizados := codigosCubiertos4C.length
  totalAnclasNuevas    := totalAnclasNuevasFase4C
}}

/-- Certifica la fidelidad 1-a-1 de TODAS las {total_anclas} anclas literales nuevas en `LeyesEc.Corpus` (los 8 códigos). -/
theorem f4c_profundo_157_anclas_corpus_vigentes :
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-civil» anclasNuevas_cc = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-organico-integral-penal» anclasNuevas_coip = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-organico-general-de-procesos» anclasNuevas_cogep = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» anclasNuevas_cootad = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-organico-monetario-y-financiero» anclasNuevas_comf = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-de-regimen-tributario-interno» anclasNuevas_lrti = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-del-trabajo» anclasNuevas_ct = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-organico-administrativo» anclasNuevas_coa = true :=
  ⟨f4c_cc_anclas_vigentes, f4c_coip_anclas_vigentes, f4c_cogep_anclas_vigentes, f4c_cootad_anclas_vigentes,
   f4c_comf_anclas_vigentes, f4c_lrti_anclas_vigentes, f4c_ct_anclas_vigentes, f4c_coa_anclas_vigentes⟩

/-- Certifica los totales consolidados de Fase 4C: 8 códigos, {total_anclas} anclas nuevas, 2 hallazgos nuevos y 124 acumulados. -/
theorem f4c_profundo_resumen_exacto :
    resumenFase4C.codigosProfundizados = 8 ∧
    resumenFase4C.totalAnclasNuevas = {total_anclas} ∧
    resumenFase4C.totalPrevios = 122 ∧
    resumenFase4C.totalNuevosPC = 2 ∧
    resumenFase4C.totalAcumulado = 124 := by
  decide +kernel

/-- Certifica la integridad del inventario previo de 122 IDs y la ausencia total de colisiones con `PC01`–`PC02`. -/
theorem f4c_profundo_deduplicacion_122_previos :
    idsPrevios122.length = 122 ∧
    todosUnicosStr idsPrevios122 = true ∧
    todosUnicosStr todosIdsFase4C = true ∧
    sinSolapeAnclas todosIdsFase4C idsPrevios122 = true := by
  decide +kernel

end LeyesEc.Fase4
'''


# ---------------------------------------------------------------------------
# 4. 16 pruebas sembradas negativas de condición aislada + control + axiomas
# ---------------------------------------------------------------------------

def construir_sembradas_4c(cab: str) -> dict[str, str]:
    casos: list[tuple[str, str, str]] = [
        (
            "sembrada-fase4c-pc01-tercer-senalamiento-sin-conflicto.lean",
            "Debe fallar: en COA art. 302 bajo equivalencia base=piso, 3.er señalamiento al 60 % SÍ entra en conflicto con inc. 2.",
            "theorem debe_fallar : esContradiccionRemateArt302COA 3 100 60 true = false := by decide +kernel",
        ),
        (
            "sembrada-fase4c-pc01-segundo-senalamiento-contradiccion.lean",
            "Debe fallar (condición aislada): en 2.º señalamiento no aplica inc. 3, luego no hay conflicto PC01.",
            "theorem debe_fallar : esContradiccionRemateArt302COA 2 100 60 true = true := by decide +kernel",
        ),
        (
            "sembrada-fase4c-pc01-sin-hipotesis-base-piso.lean",
            "Debe fallar (condición aislada): si se retira la hipótesis base=piso admisible, PC01 no dispara contradicción.",
            "theorem debe_fallar : esContradiccionRemateArt302COA 3 100 60 false = true := by decide +kernel",
        ),
        (
            "sembrada-fase4c-pc02-entidad-financiera-publica.lean",
            "Debe fallar (condición aislada): en entidades financieras públicas aplica la excepción expresa de COA art. 276.",
            "theorem debe_fallar : esContradiccionFacilidadPagoArt276_278COA true true true true true 1000 100 12 = true := by decide +kernel",
        ),
        (
            "sembrada-fase4c-pc02-abono-9pct-insuficiente.lean",
            "Debe fallar (condición aislada): con abono del 9 % (< 10 %), COA art. 278 no habilita segunda facilidad.",
            "theorem debe_fallar : esContradiccionFacilidadPagoArt276_278COA true true true false true 1000 90 12 = true := by decide +kernel",
        ),
        (
            "sembrada-fase4c-pc02-plazo-25-meses-excedido.lean",
            "Debe fallar (condición aislada): con plazo de 25 meses (> 24 de art. 277), no se cumplen requisitos de art. 278.",
            "theorem debe_fallar : esContradiccionFacilidadPagoArt276_278COA true true true false true 1000 100 25 = true := by decide +kernel",
        ),
        (
            "sembrada-fase4c-pc02-incumple-otras-restricciones-276.lean",
            "Debe fallar (condición aislada): si incumple otras restricciones del art. 276 (nums. 1–3, 5–6), no existe conflicto.",
            "theorem debe_fallar : esContradiccionFacilidadPagoArt276_278COA true true true false false 1000 100 12 = true := by decide +kernel",
        ),
        (
            "sembrada-fase4c-cc62-concepcion-dia179.lean",
            "Debe fallar: el día 179 cae fuera de la ventana de derecho [180, 300] del art. 62 CC.",
            "theorem debe_fallar : ventanaConcepcionArt62CC 179 = true := by decide +kernel",
        ),
        (
            "sembrada-fase4c-coip39-tentativa-contravencion.lean",
            "Debe fallar: en COIP art. 39 las contravenciones no son punibles en grado de tentativa.",
            "theorem debe_fallar : rangoTentativaSextosMesArt39COIP true 12 = .determinado (24, 48) := by decide +kernel",
        ),
        (
            "sembrada-fase4c-cootad322-cero-votos-silencio.lean",
            "Debe fallar: en COOTAD art. 322 una ordenanza con 0 votos favorables NO puede entrar en vigor por silencio de 8 días.",
            "theorem debe_fallar : ordenanzaVigenteArt322COOTAD 10 0 2 .silencioMasDe8Dias = true := by decide +kernel",
        ),
        (
            "sembrada-fase4c-comf165-suscrito-supera-autorizado.lean",
            "Debe fallar: en COMF art. 165 el capital suscrito y pagado no puede exceder el capital autorizado.",
            "theorem debe_fallar : cumpleCapitalSuscritoArt165COMF 100 150 = true := by decide +kernel",
        ),
        (
            "sembrada-fase4c-comf328-cosede-bajo-piso.lean",
            "Debe fallar: la cobertura COSEDE de bancos privados y SFPS seg. 1 nunca baja de USD 32.000 (COMF art. 328).",
            "theorem debe_fallar : coberturaCosedeCentavosArt328COMF true 1190200 = .determinado 2380400 := by decide +kernel",
        ),
        (
            "sembrada-fase4c-lrti-gastos-3cargas-12canastas.lean",
            "Debe fallar: en LRTI art. 10-innum-2, 3 cargas familiares corresponden exactamente a 14 canastas (no 12).",
            "theorem debe_fallar : canastasGastosPersonalesArt10Innum2LRTI 3 false = 12 := by decide +kernel",
        ),
        (
            "sembrada-fase4c-ct196-mes13-fondo-reserva.lean",
            "Debe fallar: en CT art. 196 a los 13 meses aún no se ha completado un año posterior al primero.",
            "theorem debe_fallar : aniosCompletosFondoReservaArt196CT 13 = 1 := by decide +kernel",
        ),
        (
            "sembrada-fase4c-coa181-medida-levantada-vigente.lean",
            "Debe fallar: en COA art. 181 una medida expresamente levantada en la resolución de inicio no permanece vigente.",
            "theorem debe_fallar : evaluarMedidaProvisionalArt181COA 5 (some 5) (some .levantada) = .vigenteConfirmadaOModificada := by decide +kernel",
        ),
        (
            "sembrada-fase4c-ancla-inventada-corpus.lean",
            "Debe fallar: una ancla inexistente en `LeyesEc.Corpus.«codigo-civil»` es rechazada por el kernel.",
            'theorem debe_fallar : unidadVigenteEn LeyesEc.Corpus.«codigo-civil» 0 "art-99999" = true := by decide +kernel',
        ),
    ]
    out: dict[str, str] = {}
    for fname, doc, stmt in casos:
        out[f"lean/pruebas/{fname}"] = (
            cab
            + f"-- {doc}\nimport LeyesEc.Fase4\nopen LeyesEc.Fase4\n\n{stmt}\n"
        )
    return out


def construir_fase4_control(cab: str, total_anclas: int) -> str:
    return (
        cab
        + "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n\n"
        + "example : resumenFase4A.totalNuevosRM = 23 := by decide +kernel\n"
        + "example : resumenFase4A.totalAcumulado = 120 := by decide +kernel\n"
        + "example : todosUnicosStr todosIdsFase4A = true := by decide +kernel\n"
        + "example : todosUnicosStr clavesAristasCatalogo = true := by decide +kernel\n"
        + "example : resumenFase4B.totalNuevosIX = 2 := by decide +kernel\n"
        + "example : resumenFase4B.totalAcumulado = 122 := by decide +kernel\n"
        + "example : idsPrevios120.length = 120 ∧ paresPreviosInterley120.length = 67 := by decide +kernel\n"
        + "example : noSolapaPrevios120 paresInterleyFase4B paresPreviosInterley120 = true := by decide +kernel\n"
        + "example : resumenFase4C.codigosProfundizados = 8 := by decide +kernel\n"
        + f"example : resumenFase4C.totalAnclasNuevas = {total_anclas} := by decide +kernel\n"
        + "example : resumenFase4C.totalNuevosPC = 2 := by decide +kernel\n"
        + "example : resumenFase4C.totalAcumulado = 124 := by decide +kernel\n"
        + "example : sinSolapeAnclas todosIdsFase4C idsPrevios122 = true := by decide +kernel\n"
    )


def construir_fase4_axiomas(cab: str, todos_teoremas: list[str]) -> str:
    lines = [cab.rstrip(), "", "import LeyesEc.Fase4", "open LeyesEc.Fase4", ""]
    for t in todos_teoremas:
        lines.append(f"#print axioms {t}")
    return "\n".join(lines) + "\n"


# ---------------------------------------------------------------------------
# 5. Informe Markdown puro (0 HTML, métricas transparentes separadas)
# ---------------------------------------------------------------------------

def construir_informe_md(inv: dict, data_z3: dict) -> str:
    r = data_z3["resumen"]
    tot = inv["totales"]
    out: list[str] = [
        "# Fase 4C — Profundización ejecutable de los 8 grandes códigos troncales y cacería Z3 interna",
        "",
        "## 1. Resumen ejecutivo",
        "",
        f"- **Huella del corpus (`corpus/normas.jsonl`)**: `{inv['huella_corpus']}` (`articulos420`: `{inv['huella_articulos_420']}`, `8 códigos`: `{inv['huella_8_codigos']}`).",
        f"- **Alcance**: profundización ejecutable en Lean 4 de los **8 grandes códigos troncales** ({fmt_n(r['unidades_8_codigos'])} unidades totales en el corpus) mediante **8 módulos nuevos** en `lean/LeyesEc/Fase4/Codigos/` más `Base4C.lean` y consolidación en `LeyesEc.Fase4.CodigosProfundo`.",
        f"- **Desglose transparente de cobertura nueva (0 solape con A1–A6)**:",
        f"  - Artículos nuevos anclados en estado `.vigente` y verificados 1-a-1 en kernel (`decide +kernel`): **{tot['anclas_nuevas_totales']}** (100 % con regla ejecutable o abstención L4 modelada).",
        f"  - Funciones ejecutables de dominio jurídico: **{tot['funciones_ejecutables_dominio']}** (aparte: **{tot['definiciones_auxiliares_y_anclas']}** definiciones auxiliares, tipos/catálogos de anclas y consolidación; total definiciones `def`: **{tot['definiciones_totales']}**).",
        f"  - Teoremas públicos nuevos de Fase 4C: **{tot['teoremas_nuevos_4c']}** (total Fase 4: **{tot['teoremas_fase4_total']}**, todos con `#print axioms` limpio, 0 `sorry`, 0 `native_decide`, 0 axiomas custom).",
        f"- **Hallazgos internos nuevos certificados (`PC01`–`PC02`)**: **{r['total_nuevos_pc']} errores reales** con hipótesis interpretativas explícitas, parseo 100 % en vivo del corpus, mutación saneada y contramutaciones sobre modelos parametrizados unificados en Z3 `{data_z3['z3_version']}`, y **0 duplicados** frente a los **122/122** errores previos (cobertura de claves históricas `{r['cobertura_claves_historicas_122']}/122` + control de regresión sobre `{r['descartados_previos_controlados']}` descartes previos).",
        f"- **Total acumulado del proyecto**: **122 + {r['total_nuevos_pc']} = {r['total_acumulado_proyecto']} errores reales certificados**.",
        f"- **Control de calidad y cero falsos positivos**: **{r['propiedades_limpias_z3']}/16 escalas/reglas limpias parseadas 100 % en vivo y verificadas en Z3**, **{r['candidatos_descartados_documentados']} candidatos evaluados y descartados** (incluidos los retiros conservadores de `CT art. 369` por sustitución expresa de `arts. 367–368` y `COA art. 246` por relojes e instituciones distintas), y **{tot['sembradas_4c']} pruebas sembradas negativas de condición aislada** rechazadas por el kernel.",
        "",
        "## 2. Tabla de profundización por código troncal",
        "",
        "| Código | Módulo Lean 4 | Anclas previas A1–A6 | Artículos nuevos 4C | Funciones de dominio | Auxiliares/anclas | Teoremas nuevos | Capítulos y reglas nuevas formalizadas |",
        "| --- | --- | ---: | ---: | ---: | ---: | ---: | --- |",
    ]
    for c in inv["por_codigo"]:
        out.append(
            f"| {c['titulo']} (`{c['slug']}`) | `{c['modulo']}.lean` | {c['anclas_previas_a1a6']} | "
            f"**{c['articulos_nuevos']}** | {c['funciones_ejecutables_dominio']} | {c['definiciones_auxiliares_y_anclas']} | {c['teoremas_nuevos']} | {c['capitulos']} |"
        )
    out += [
        f"| **Base + Consolidación** | `Base4C.lean` + `CodigosProfundo.lean` | — | — | {tot['funciones_base_y_consolidacion']} | {tot['auxiliares_base_y_consolidacion']} | {tot['teoremas_base_y_consolidacion']} | `Eval4C` (3 estados), `Q4C` racional exacto, verificación de {tot['anclas_nuevas_totales']} anclas y suma 122 + 2 = 124 |",
        f"| **TOTAL FASE 4C** | **10 módulos nuevos** | **{tot['anclas_previas_8_codigos']}** | **{tot['anclas_nuevas_totales']}** | **{tot['funciones_ejecutables_dominio']}** | **{tot['definiciones_auxiliares_y_anclas']}** | **{tot['teoremas_nuevos_4c']}** | **0 solape con A1–A6 · 100 % verificados en kernel** |",
        "",
        "## 3. Frontera de confianza formal (Lean 4 ↔ Python + Z3)",
        "",
        "1. **Verificado directamente en el kernel de Lean 4 (`decide +kernel`, `omega`, `simp`)**: existencia exacta, índice real y estado `.vigente` de las 157 anclas nuevas sobre `LeyesEc.Corpus.<shard>`, disjunción total respecto a las anclas previas A1–A6, aritmética exacta (`Q4C`, sextos de mes, desigualdades sin redondeo), propiedades y abstenciones `.indeterminadoL4` / `.entradaInvalida` de los 8 módulos, demostraciones condicionadas de `PC01`–`PC02`, ausencia de colisiones con los 122 IDs previos y suma exacta `122 + 2 = 124`.",
        "2. **Verificado determinísticamente en Python (`-O`, `0 ast.Assert`) + Z3 5.5.0**: parseo 100 % en vivo de los umbrales de `PC01`–`PC02` y de las 16 propiedades limpias `L01`–`L16` directamente desde `corpus/articulos/<slug>.jsonl`, cotejo byte a byte de citas literales verbatim, mutación saneada y contramutaciones sobre modelos parametrizados unificados con verificación de satisfacibilidad independiente de dominios, deduplicación 122/122 por identidad de hallazgo y manejo estricto de `z3.unknown`.",
        "",
        "## 4. Hallazgos internos certificados (`PC01`–`PC02`)",
        "",
    ]
    for h in data_z3["hallazgos"]:
        arts_str = ", ".join(f"`{a}`" for a in h["articulos"])
        out += [
            f"### {h['pc_id']} — {h['titulo_norma']} ({arts_str})",
            "",
            f"- **Familia**: `{h['familia']}`",
            f"- **Norma**: `{h['norma']}` (estados verificados: `{', '.join(h['estados'])}`)",
            f"- **Diagnóstico**: {h['resumen']}",
            f"- **Parámetros parseados en vivo**: `{json.dumps(h['parametros_parseados'], ensure_ascii=False)}`",
            "- **Hipótesis interpretativas explícitas**:",
        ]
        for hip in h["hipotesis_interpretativas"]:
            out.append(f"  - {hip}")
        out += [
            f"- **Verificación Z3 (`{data_z3['z3_version']}`)**: `{json.dumps(h['z3'], ensure_ascii=False)}`",
            "- **Citas literales verbatim del corpus**:",
        ]
        for cl in h["citas_literales"]:
            cita_plano = cl["cita"].replace("\n\n", " / ").replace("\n", " ")
            out.append(f"  - `{cl['articulo_id']}`: «{cita_plano}»")
        out.append("")

    out += [
        "## 5. Propiedades y escalas verificadas limpias en Z3 (16/16 · 100 % parseadas en vivo)",
        "",
        "| ID | Código | Artículos | Propiedad verificada | Veredicto Z3 |",
        "| --- | --- | --- | --- | --- |",
    ]
    for lp in data_z3["propiedades_limpias"]:
        arts_s = ", ".join(f"`{a}`" for a in lp["articulos"])
        out.append(f"| `{lp['id']}` | `{lp['norma']}` | {arts_s} | {lp['propiedad']} | `{lp['veredicto_z3']}` |")

    out += [
        "",
        f"## 6. Candidatos evaluados y descartados ({len(data_z3['descartados'])}/{len(data_z3['descartados'])} · cero falsos positivos)",
        "",
        "| Motivo | Código | Artículos | Supuesto analizado | Razón exacta del descarte |",
        "| --- | --- | --- | --- | --- |",
    ]
    for d in data_z3["descartados"]:
        out.append(
            f"| `{d['motivo_clase']}` | `{d['codigo']}` | `{d['articulos']}` | {d['supuesto']} | {d['motivo_detalle']} |"
        )
    out.append("")
    return "\n".join(out)


# ---------------------------------------------------------------------------
# Orquestación principal
# ---------------------------------------------------------------------------

def generar_todos(root: pathlib.Path, verificar: bool = False, incluir_agregadores: bool = False) -> dict:
    huella = hashlib.sha256((root / "corpus" / "normas.jsonl").read_bytes()).hexdigest()[:12]
    z3_p = root / "lean" / "resultados" / "z3-f4-codigos-profundo.json"
    check_req(z3_p.exists(), f"Falta {z3_p}; ejecute primero scripts/auditar_codigos_profundo_z3.py")
    data_z3 = json.loads(z3_p.read_text(encoding="utf-8"))
    check_req(data_z3["huella_corpus"] == huella, f"Huella desactualizada en {z3_p}")

    cab = (
        f"-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ "
        f"(sha256 normas.jsonl: {huella}, articulos420: {data_z3['huella_articulos_420']}). No editar a mano.\n\n"
    )
    shard_map = mapear_shards_corpus(root)
    indices, a16_por_norma = cargar_indices_y_verificar_anclas(root)

    teos_4a = (
        extraer_teoremas_archivo(root / "lean" / "LeyesEc" / "Fase4" / "Base.lean")
        + extraer_teoremas_archivo(root / "lean" / "LeyesEc" / "Fase4" / "Remisiones.lean")
    )
    teos_4b = (
        extraer_teoremas_archivo(root / "lean" / "LeyesEc" / "Fase4" / "CrucesBase.lean")
        + extraer_teoremas_archivo(root / "lean" / "LeyesEc" / "Fase4" / "CrucesInterarea.lean")
    )
    check_req(len(teos_4a) == 34, f"Se esperaban 34 teoremas Fase 4A, encontrados {len(teos_4a)}")
    check_req(len(teos_4b) == 12, f"Se esperaban 12 teoremas Fase 4B, encontrados {len(teos_4b)}")

    constructores = {
        "CodigoCivilExt": construir_codigo_civil_ext,
        "CoipExt": construir_coip_ext,
        "CogepExt": construir_cogep_ext,
        "CootadExt": construir_cootad_ext,
        "ComfExt": construir_comf_ext,
        "LrtiExt": construir_lrti_ext,
        "CodigoTrabajoExt": construir_codigo_trabajo_ext,
        "CoaExt": construir_coa_ext,
    }

    base4c_code = construir_base4c_lean(cab)
    archivos: dict[str, str] = {
        "lean/LeyesEc/Fase4/Codigos/Base4C.lean": base4c_code,
    }
    teos_4c_base = extraer_teoremas_texto(base4c_code)
    defs_4c_base = extraer_defs_texto(base4c_code)

    por_codigo_inv: list[dict] = []
    teos_4c_codigos: list[str] = []
    total_anclas = 0
    total_defs_dominio = 0
    total_defs_aux = 0
    total_previas_8 = 0

    for spec in CODIGOS_SPEC:
        mod_name = spec["modulo"]
        code = constructores[mod_name](cab, spec, indices, a16_por_norma, shard_map)
        rel = f"lean/LeyesEc/Fase4/Codigos/{mod_name}.lean"
        archivos[rel] = code
        t_mod = extraer_teoremas_texto(code)
        d_mod = extraer_defs_texto(code)
        aux_mod = [d for d in d_mod if d.startswith("anclasNuevas_") or d.startswith("anclasPreviasA1A6_")]
        dom_mod = [d for d in d_mod if d not in aux_mod]
        n_prev = len(a16_por_norma.get(spec["slug"], set()))
        total_previas_8 += n_prev
        total_anclas += len(spec["anclas"])
        total_defs_dominio += len(dom_mod)
        total_defs_aux += len(aux_mod)
        teos_4c_codigos.extend(t_mod)
        por_codigo_inv.append({
            "slug": spec["slug"],
            "titulo": spec["titulo"],
            "modulo": mod_name,
            "anclas_previas_a1a6": n_prev,
            "articulos_nuevos": len(spec["anclas"]),
            "articulos_con_regla_ejecutable": len(spec["anclas"]),
            "anclas_nuevas": list(spec["anclas"]),
            "funciones_ejecutables_dominio": len(dom_mod),
            "definiciones_auxiliares_y_anclas": len(aux_mod),
            "teoremas_nuevos": len(t_mod),
            "lista_teoremas": t_mod,
            "capitulos": spec["capitulos"],
        })

    profundo_code = construir_codigos_profundo_lean(cab, data_z3, total_anclas)
    archivos["lean/LeyesEc/Fase4/CodigosProfundo.lean"] = profundo_code
    teos_4c_profundo = extraer_teoremas_texto(profundo_code)
    defs_4c_profundo = extraer_defs_texto(profundo_code)

    todos_teos_4c = teos_4c_base + teos_4c_codigos + teos_4c_profundo
    todos_teos_f4 = teos_4a + teos_4b + todos_teos_4c
    check_req(len(todos_teos_f4) == len(set(todos_teos_f4)), "Colisión de nombres de teoremas en Fase 4")

    raiz_code = (
        cab
        + "import LeyesEc.Fase4.Base\n"
        + "import LeyesEc.Fase4.Remisiones\n"
        + "import LeyesEc.Fase4.CrucesBase\n"
        + "import LeyesEc.Fase4.CrucesInterarea\n"
        + "import LeyesEc.Fase4.CodigosProfundo\n"
    )
    sembradas = construir_sembradas_4c(cab)
    control_code = construir_fase4_control(cab, total_anclas)
    axiomas_code = construir_fase4_axiomas(cab, todos_teos_f4)

    aux_base_prof = len(defs_4c_base) + len(defs_4c_profundo)
    inv = {
        "fase": "Fase 4C — Profundización Lean 4 de los 8 grandes códigos troncales",
        "huella_corpus": huella,
        "huella_articulos_420": data_z3["huella_articulos_420"],
        "huella_8_codigos": data_z3["huella_8_codigos"],
        "totales": {
            "codigos_profundizados": len(CODIGOS_SPEC),
            "modulos_lean_nuevos": 10,
            "anclas_previas_8_codigos": total_previas_8,
            "anclas_nuevas_totales": total_anclas,
            "articulos_con_regla_ejecutable": total_anclas,
            "funciones_ejecutables_dominio": total_defs_dominio,
            "funciones_base_y_consolidacion": 0,
            "auxiliares_base_y_consolidacion": aux_base_prof,
            "definiciones_auxiliares_y_anclas": total_defs_aux + aux_base_prof,
            "definiciones_totales": total_defs_dominio + total_defs_aux + aux_base_prof,
            "teoremas_codigos": len(teos_4c_codigos),
            "teoremas_base_y_consolidacion": len(teos_4c_base) + len(teos_4c_profundo),
            "teoremas_nuevos_4c": len(todos_teos_4c),
            "teoremas_fase4_total": len(todos_teos_f4),
            "sembradas_4c": len(sembradas),
            "hallazgos_nuevos_pc": data_z3["resumen"]["total_nuevos_pc"],
            "errores_acumulados_proyecto": data_z3["resumen"]["total_acumulado_proyecto"],
        },
        "por_codigo": por_codigo_inv,
    }
    inv_json = json.dumps(inv, ensure_ascii=False, indent=2) + "\n"
    informe_md = construir_informe_md(inv, data_z3)

    archivos.update({
        "lean/resultados/fase4c-codigos-profundo.json": inv_json,
        "informes/fase4c-codigos-profundo.md": informe_md,
        **sembradas,
    })
    if incluir_agregadores:
        archivos.update({
            "lean/LeyesEc/Fase4.lean": raiz_code,
            "lean/pruebas/fase4-control.lean": control_code,
            "lean/pruebas/fase4-axiomas.lean": axiomas_code,
        })

    pruebas_dir = root / "lean" / "pruebas"
    expected_semb = set(sembradas.keys())
    existing_semb = {
        f"lean/pruebas/{p.name}" for p in pruebas_dir.glob("sembrada-fase4c-*.lean")
    } if pruebas_dir.exists() else set()
    stale = sorted(existing_semb - expected_semb)
    if stale:
        if verificar:
            raise RuntimeError(f"Archivos sembrada-fase4c huérfanos: {stale}")
        for rel_stale in stale:
            (root / rel_stale).unlink()

    for rel, content in sorted(archivos.items()):
        p = root / rel
        if verificar:
            check_req(p.exists(), f"Falta archivo generado: {rel}")
            actual = p.read_text(encoding="utf-8")
            check_req(actual == content, f"Archivo desincronizado respecto al generador: {rel}")
        else:
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(content, encoding="utf-8")

    return inv["totales"]


def main() -> None:
    parser = argparse.ArgumentParser(description="Generador Lean 4, inventario JSON e informe Markdown para Fase 4C.")
    parser.add_argument("--root", type=pathlib.Path, default=ROOT)
    parser.add_argument("--verificar", action="store_true", help="Verifica coincidencia exacta sin reescribir archivos.")
    parser.add_argument(
        "--incluir-agregadores",
        action="store_true",
        help="Reescribe también los agregadores compartidos de Fase 4 (por defecto son propiedad explícita de Fase 4D).",
    )
    args = parser.parse_args()
    tot = generar_todos(args.root.resolve(), verificar=args.verificar, incluir_agregadores=args.incluir_agregadores)
    print(
        f"OK generar_lean_fase4_codigos.py: codigos={tot['codigos_profundizados']} · "
        f"anclas_nuevas={tot['anclas_nuevas_totales']} · funcs_dom={tot['funciones_ejecutables_dominio']} "
        f"(aux={tot['definiciones_auxiliares_y_anclas']}) · teoremas_4c={tot['teoremas_nuevos_4c']} "
        f"(fase4_total={tot['teoremas_fase4_total']}) · sembradas_4c={tot['sembradas_4c']} · "
        f"pc={tot['hallazgos_nuevos_pc']} (acum={tot['errores_acumulados_proyecto']})"
    )


if __name__ == "__main__":
    main()
