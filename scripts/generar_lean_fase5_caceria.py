#!/usr/bin/env python3
"""Generador determinista de módulos Lean 4 (`LeyesEc.Fase5`), pruebas sembradas, auditoría de
axiomas e informe Markdown del Bloque 5A (Cacería de Alto Retorno 420/420).

Lee exclusivamente:
  - `corpus/normas.jsonl` y `corpus/articulos/<slug>.jsonl`
  - `lean/resultados/z3-f5-caceria.json`
  - `lean/LeyesEc/Corpus/C*.lean`

Genera:
  - `lean/LeyesEc/Fase5/Base5.lean`
  - `lean/LeyesEc/Fase5/CaceriaAltoRetorno.lean`
  - `lean/LeyesEc/Fase5.lean`
  - `lean/pruebas/fase5-axiomas.lean` (`#print axioms` del 100 % de teoremas públicos)
  - `lean/pruebas/fase5-control.lean` (incluye controles positivos base de las sembradas)
  - 18 pruebas sembradas negativas aisladas `lean/pruebas/sembrada-fase5a-*.lean`
  - `informes/fase5a-caceria-alto-retorno.md` (0 HTML, 0 rutas absolutas, 0 rastros externos)

Garantías técnicas:
  - Recálculo independiente de ambas huellas (`normas.jsonl` y `articulos/*.jsonl` 420/420).
  - 0 `ast.Assert` (inmune a `python3 -O`).
  - 0 `sorry`, 0 `axiom`, 0 `native_decide`.
  - Soporte completo de `--verificar` (compara byte a byte todos los artefactos generados).

Uso:
  python3 -O scripts/generar_lean_fase5_caceria.py
  python3 -O scripts/generar_lean_fase5_caceria.py --verificar
"""
from __future__ import annotations

import argparse
import hashlib
import json
import pathlib
import re
import unicodedata


ROOT = pathlib.Path(__file__).resolve().parent.parent


def check_req(cond: bool, msg: str) -> None:
    if not cond:
        raise RuntimeError(f"ERROR generador Lean Fase 5A: {msg}")


def esc_str(s: str) -> str:
    return s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n")


def lean_nat_list(xs: list[int]) -> str:
    return "[" + ", ".join(str(x) for x in xs) + "]"


def lean_str_list(xs: list[str], indent: str = "  ") -> str:
    if not xs:
        return "[]"
    inner = ",\n".join(f'{indent}"{esc_str(x)}"' for x in xs)
    return "[\n" + inner + "\n]"


def lean_bool(b: bool) -> str:
    return "true" if b else "false"


def normalizar_titulo_norma(s: str) -> str:
    """Normalización determinista de títulos normativos (idéntica a `auditar_fase5_caceria.py`)."""
    s2 = unicodedata.normalize("NFKD", s)
    s2 = "".join(ch for ch in s2 if not unicodedata.combining(ch))
    s2 = s2.lower()
    s2 = re.sub(r"[^a-z0-9]+", " ", s2).strip()
    s2 = re.sub(r"^codificacion\s+de\s+(?:la|el|del)\s+", "", s2).strip()
    return s2


def calcular_huella_articulos_420(root: pathlib.Path, slugs: list[str]) -> str:
    h = hashlib.sha256()
    for slug in slugs:
        p = root / "corpus" / "articulos" / f"{slug}.jsonl"
        check_req(p.exists(), f"Falta archivo de artículos {p}")
        h.update(slug.encode("utf-8"))
        h.update(b"\0")
        h.update(p.read_bytes())
        h.update(b"\0")
    return h.hexdigest()[:12]


def mapear_shards_corpus(root: pathlib.Path) -> dict[str, str]:
    out: dict[str, str] = {}
    corp_dir = root / "lean" / "LeyesEc" / "Corpus"
    for p in sorted(corp_dir.glob("C*.lean")):
        mod = f"LeyesEc.Corpus.{p.stem}"
        for m in re.finditer(r"noncomputable def «([^»]+)» : Norma", p.read_text(encoding="utf-8")):
            out[m.group(1)] = mod
    check_req(len(out) == 420, f"Se esperaban 420 normas en Corpus/C*.lean, encontradas {len(out)}")
    return out


def cargar_indices_norma(root: pathlib.Path, slug: str) -> dict[str, int]:
    p = root / "corpus" / "articulos" / f"{slug}.jsonl"
    check_req(p.exists(), f"No existe {p}")
    idx_map: dict[str, int] = {}
    for i, line in enumerate(p.read_text(encoding="utf-8").splitlines()):
        if not line.strip():
            continue
        u = json.loads(line)
        idx_map[u["id"]] = i
    return idx_map


# ===========================================================================
# 1. LeyesEc/Fase5/Base5.lean
# ===========================================================================

def construir_base5_lean(
    cab: str,
    ids_126: list[str],
    titulos_norm_420: list[str],
) -> tuple[str, list[str]]:
    ids_126_lean = lean_str_list(ids_126, "  ")
    titulos_420_lean = lean_str_list(titulos_norm_420, "  ")
    code = cab + f'''import LeyesEc.Basic

set_option maxRecDepth 200000
set_option maxHeartbeats 0

/-!
# LeyesEc.Fase5.Base5 — Predicados formales, registro 126/126 y frontera de confianza (Fase 5A)

## Frontera de confianza explícita Python + Z3 ↔ Kernel de Lean 4

1. **Verificado directamente en el kernel de Lean 4 (`decide +kernel`, sin pruebas incompletas ni axiomas adicionales):**
   - Desglose auditable y suma exacta de los `126` errores históricos previos (`erroresPreviosDesglose126`),
     longitud (`126`) y unicidad estricta de `idsHistoricos126`.
   - Inventario real de las `420` identidades normativas normalizadas (`titulosNormalizados420`),
     derivadas directamente de `titulo` en `corpus/normas.jsonl` (longitud `420`, estrictamente ordenadas
     y únicas), y ausencia en ese inventario real de las `19` identidades de leyes derogadas.
   - Existencia exacta y estado `.vigente` de cada unidad citante, unidad derogatoria, unidad sucesora
     y unidad destino/referencia de subunidades rotas directamente sobre `LeyesEc.Corpus.<shard>`.
   - Derivación en el propio kernel del techo numérico real `maxNumArtSimple5` de `LeyesEc.Corpus`
     (`maxNumArtSimple5 «codigo-organico-general-de-procesos» = 439`), más ausencia total de `"art-941"`
     (`LD01`) y `"art-466"` (`LD02`) sobre `«codigo-organico-general-de-procesos»`.
   - En `LD07`, verificación simultánea en kernel sobre `«codigo-organico-integral-penal»` de:
     (a) `art-296` en estado `.derogado`, (b) ausencia de prefijo `"art-296-"` en todas las unidades,
     y (c) `art-257` en estado `.vigente`.
   - En `SR01`–`SR02`, ausencia universal de los numerales solicitados en `activasDest` y presencia
     completa en `activasRef` (`esSubunidadRota5A` + `esSubunidadRota5A_sound`).
   - Materialización en kernel de las `172` claves canónicas exactas (`cola172Claves`) de la cola
     cruda de Fase 4A (longitud `172`, estrictamente únicas) y correspondencia exacta con la suma
     disjunta `depuracionCola172`.
   - Unicidad de identificadores y claves de Fase 5A, no-solape contra `idsHistoricos126`, suma
     `23 + 2 + 0 = 25`, y acumulado `126 + 25 = 151`.

2. **Validado determinísticamente en Python + Z3 5.5.0 sobre `corpus/articulos/*.jsonl` (externo al kernel):**
   - Extracción en vivo y verificación verbatim de citas operativas y de las 19 disposiciones derogatorias
     intra-corpus.
   - Escaneo de las 420/420 leyes buscando cláusulas generales de sustitución nominal (confirmando `0`
     cláusulas generales aplicables para las 16 citas de Subclase A).
   - Extracción en vivo de números citados desde el texto, conteo real de libros de `codigo-organico-integral-penal`
     (`3`) y lectura directa del campo `ruta` de `art-391`, `art-563`, `art-583` y `art-257` en el COIP.
   - Repetición en vivo del inventario crudo de Fase 4A (`87 INT_SUBUNIDAD + 85 EXT_SUBUNIDAD = 172`),
     parseo de `activasDest`/`activasRef` y resolución Z3 5.5.0 con cuantificación universal y mutaciones
     unitarias (incluyendo cobertura parcial `7/8` en `SR02`).
   - Deduplicación a nivel de clave `(norma, articulo_id)` contra los 126 hallazgos previos y cobertura
     efectiva `177/177` (0 entradas sin clave) de los descartes históricos.
-/

namespace LeyesEc.Fase5
open LeyesEc

/-- Registro estructurado de frontera de confianza para cada hallazgo certificado de Fase 5A. -/
structure RegistroEvidencia5A where
  idHallazgo : String
  frente : String
  claveNormaArt : String
  nucleoVerificadoEnKernel : String
  hechosExternosPythonZ3 : String
  deriving DecidableEq, Repr

/-- Desglose auditable de los 126 errores certificados acumulados en Bloques 1–4D (`main` base `ef061fe9`). -/
def erroresPreviosDesglose126 : List (String × Nat) := [
  ("R01-R16", 16),
  ("D01-D02", 2),
  ("T06", 1),
  ("ET01-ET07", 7),
  ("LC01", 1),
  ("RC01-RC03", 3),
  ("CR01-CR05", 5),
  ("CI01-CI04", 4),
  ("DI01", 1),
  ("DD01-DD33", 33),
  ("CQ01-CQ04", 4),
  ("CD01-CD02", 2),
  ("CC01", 1),
  ("EA01-EA17", 17),
  ("RM01-RM23", 23),
  ("IX01-IX02", 2),
  ("PC01-PC02", 2),
  ("PL01-PL02", 2)
]

/-- Suma derivada en kernel de los 126 errores previos certificados hasta Fase 4D. -/
def totalErroresPrevios126 : Nat :=
  (erroresPreviosDesglose126.map (fun p => p.2)).foldl (· + ·) 0

/-- Registro completo de los 126 identificadores históricos certificados previos a Fase 5A. -/
def idsHistoricos126 : List String := {ids_126_lean}

/-- Inventario completo y ordenado de los 420 títulos normalizados reales de `corpus/normas.jsonl`. -/
def titulosNormalizados420 : List String := {titulos_420_lean}

/-- Verifica unicidad estricta de cadenas en una lista. -/
def todosUnicosStr5 : List String → Bool
  | []      => true
  | x :: xs => !(xs.contains x) && todosUnicosStr5 xs

/-- Verifica que una lista de cadenas es estrictamente creciente en bytes UTF-8 (implica unicidad en `O(n)`). -/
def estrictamenteOrdenadaStr5 (xs : List String) : Bool :=
  LeyesEc.estrictamenteOrdenadaStr xs

/-- Verifica que dos listas de cadenas sean completamente disjuntas (0 solape). -/
def sinSolapeStr5 (xs ys : List String) : Bool :=
  xs.all (fun x => !(ys.contains x))

/-- Parsea una lista no vacía de dígitos ASCII decimales a `Nat`. -/
def parseDigitosNat5 : List Char → Nat → Option Nat
  | [], acc      => some acc
  | c :: rs, acc =>
      if '0' ≤ c && c ≤ '9' then
        parseDigitosNat5 rs (acc * 10 + (c.toNat - '0'.toNat))
      else
        none

/-- Extrae el número `k` de un identificador de artículo simple `"art-<k>"` (solo dígitos). -/
def numArtSimple5 (id : String) : Option Nat :=
  match id.toList with
  | 'a' :: 'r' :: 't' :: '-' :: d :: rs => parseDigitosNat5 (d :: rs) 0
  | _                                   => none

/-- Deriva directamente en el kernel el máximo número de artículo simple `"art-<k>"` en `n`. -/
def maxNumArtSimple5 (n : Norma) : Nat :=
  n.unidades.foldl (fun mx u =>
    match numArtSimple5 u.id with
    | some k => if k > mx then k else mx
    | none   => mx) 0

/-- Mutador local fiel: altera exclusivamente el `estado` de la unidad `idObj` en `n`. -/
def mutarEstadoUnidad5 (n : Norma) (idObj : String) (nuevoEst : EstadoUnidad) : Norma :=
  {{ n with unidades := n.unidades.map (fun u => if u.id == idObj then {{ u with estado := nuevoEst }} else u) }}

/-- Mutador local fiel: añade una unidad adicional a `n` preservando todas las demás. -/
def agregarUnidad5 (n : Norma) (idNueva : String) (est : EstadoUnidad) : Norma :=
  {{ n with unidades := n.unidades ++ [{{ id := idNueva, estado := est }}] }}

/-- Mutador local fiel: reincorpora una identidad normativa al inventario real de 420 títulos. -/
def reincorporarIdentidad420 (identidadNorm : String) : List String :=
  identidadNorm :: titulosNormalizados420

/-- Verifica que la unidad en posición `idx` de `n` tiene exactamente `idEsperado` y estado `.vigente`. -/
def unidadVigenteEn5 (n : Norma) (idx : Nat) (idEsperado : String) : Bool :=
  match n.unidades[idx]? with
  | some u => (u.id == idEsperado) && (u.estado == .vigente)
  | none   => false

/-- Verifica que la unidad en posición `idx` de `n` tiene `idEsperado` y estado inactivo `est`. -/
def unidadInactivaEn5 (n : Norma) (idx : Nat) (idEsperado : String) (est : EstadoUnidad) : Bool :=
  match n.unidades[idx]? with
  | some u =>
      (u.id == idEsperado) && (u.estado == est) &&
      ((est == .derogado) || (est == .inconstitucional))
  | none   => false

/-- Verdadero si ninguna unidad del corpus de `n` posee el identificador `idBuscado`. -/
def unidadAusenteEn5 (n : Norma) (idBuscado : String) : Bool :=
  n.unidades.all (fun u => !(u.id == idBuscado))

/-- Verdadero si `pref` es prefijo de `xs` (recursión estructural pura, reducible en `decide` y kernel). -/
def esPrefijoChars5 : List Char → List Char → Bool
  | [], _             => true
  | _ :: _, []        => false
  | a :: as, b :: bs  => (a == b) && esPrefijoChars5 as bs

/-- Verdadero si ninguna unidad del corpus de `n` comienza con el prefijo `prefijo`. -/
def sinPrefijoUnidad5 (n : Norma) (prefijo : String) : Bool :=
  let prefChars := prefijo.toList
  n.unidades.all (fun u => !(esPrefijoChars5 prefChars u.id.toList))

/-- Verifica que una identidad normativa real normalizada no figura en `inventarioTitulos`. -/
def leyDerogadaAusenteDeLista5 (inventarioTitulos : List String) (identidadNorm : String) : Bool :=
  !(inventarioTitulos.contains identidadNorm)

/-- Verifica que una identidad normativa real normalizada no figura en los 420 títulos vigentes. -/
def leyDerogadaAusenteDe420 (identidadNorm : String) : Bool :=
  leyDerogadaAusenteDeLista5 titulosNormalizados420 identidadNorm

/-- Predicado de Frente 1 (Subclase A): cita vigente operativa a ley derogada íntegramente
    con derogatoria `.vigente` en el corpus, identidad real normalizada ausente en `inventarioTitulos`
    y 0 cláusulas generales de sustitución nominal en las 420 leyes. -/
def esCitaLeyDerogadaSinSust5
    (inventarioTitulos : List String)
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDerog : Norma) (idxDerog : Nat) (idDerog : String)
    (identidadNorm : String) (tieneSustGeneral420 : Bool) : Bool :=
  unidadVigenteEn5 nOrig idxOrig idOrig &&
  unidadVigenteEn5 nDerog idxDerog idDerog &&
  leyDerogadaAusenteDeLista5 inventarioTitulos identidadNorm &&
  (!tieneSustGeneral420)

/-- Predicado de Frente 1 (Subclase B1 — artículo inexistente en sucesor): deriva `maxNumArtSimple5 nSucesor`
    directamente en el kernel sobre `LeyesEc.Corpus`, comprueba identidad `nDerog.slug == nSucesor.slug`,
    ausencia exacta de `idArtSucesor` y desborde `valorCitado > maxNumArtSimple5 nSucesor`. -/
def esCitaDerogadaArtInexistenteSucesor5
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDerog : Norma) (idxDerog : Nat) (idDerog : String)
    (identidadNorm : String)
    (nSucesor : Norma) (idArtSucesor : String)
    (valorCitado : Nat) : Bool :=
  unidadVigenteEn5 nOrig idxOrig idOrig &&
  unidadVigenteEn5 nDerog idxDerog idDerog &&
  (nDerog.slug == nSucesor.slug) &&
  leyDerogadaAusenteDe420 identidadNorm &&
  unidadAusenteEn5 nSucesor idArtSucesor &&
  (valorCitado > maxNumArtSimple5 nSucesor)

/-- Predicado de Frente 1 (Subclase B2 — libro inexistente en sucesor): ancla `nSucesor` en el kernel
    (`nDerog.slug == nSucesor.slug`) y verifica `libroCitado > librosSucesor` (conteo extraído de `ruta`). -/
def esCitaDerogadaLibroInexistente5
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDerog : Norma) (idxDerog : Nat) (idDerog : String)
    (identidadNorm : String)
    (nSucesor : Norma)
    (libroCitado librosSucesor : Nat) : Bool :=
  unidadVigenteEn5 nOrig idxOrig idOrig &&
  unidadVigenteEn5 nDerog idxDerog idDerog &&
  (nDerog.slug == nSucesor.slug) &&
  leyDerogadaAusenteDe420 identidadNorm &&
  (libroCitado > librosSucesor)

/-- Predicado de Frente 1 (Subclase B3 — ruta incompatible en sucesor): el artículo homónimo existe
    y está `.vigente` en `nSucesor`, pero sus atributos de ruta (`sucesorEsLibroPrimero`, `sucesorEsTransito`)
    violan los requisitos funcionales de la cita (`requiereLibroPrimero`, `excluyeTransito`). -/
def esCitaDerogadaRutaIncompatible5
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDerog : Norma) (idxDerog : Nat) (idDerog : String)
    (identidadNorm : String)
    (nSucesor : Norma) (idxSuc : Nat) (idSuc : String)
    (sucesorEsLibroPrimero sucesorEsTransito requiereLibroPrimero excluyeTransito : Bool) : Bool :=
  unidadVigenteEn5 nOrig idxOrig idOrig &&
  unidadVigenteEn5 nDerog idxDerog idDerog &&
  (nDerog.slug == nSucesor.slug) &&
  leyDerogadaAusenteDe420 identidadNorm &&
  unidadVigenteEn5 nSucesor idxSuc idSuc &&
  !(((!requiereLibroPrimero) || sucesorEsLibroPrimero) && ((!excluyeTransito) || (!sucesorEsTransito)))

/-- Predicado de Frente 1 (Subclase B4 — controles separados COIP 296 y 257, caso `LD07`):
    verifica en kernel sobre `nSucesor` que `art-296` está `.derogado`, no existen unidades `"art-296-"`,
    `art-257` está `.vigente` y su materia real (ambiental) contradice el requerimiento no ambiental. -/
def esCitaDerogadaCoip296y257_5
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDerog : Norma) (idxDerog : Nat) (idDerog : String)
    (identidadNorm : String)
    (nSucesor : Norma)
    (idx296 : Nat) (id296 prefijoInnum : String)
    (idx257 : Nat) (id257 : String)
    (art257EsAmbiental requiereNoAmbiental : Bool) : Bool :=
  unidadVigenteEn5 nOrig idxOrig idOrig &&
  unidadVigenteEn5 nDerog idxDerog idDerog &&
  (nDerog.slug == nSucesor.slug) &&
  leyDerogadaAusenteDe420 identidadNorm &&
  unidadInactivaEn5 nSucesor idx296 id296 .derogado &&
  sinPrefijoUnidad5 nSucesor prefijoInnum &&
  unidadVigenteEn5 nSucesor idx257 id257 &&
  (art257EsAmbiental && requiereNoAmbiental)

/-- Predicado de Frente 2 (`SR01`–`SR02`): remisión vigente a subunidad(es) ausentes en destino vigente,
    con cobertura universal verificada sobre el artículo de referencia sano `nRef`. -/
def esSubunidadRota5A
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDest : Norma) (idxDest : Nat) (idDest : String)
    (nRef : Norma) (idxRef : Nat) (idRef : String)
    (solicitados activasDest activasRef : List Nat) : Bool :=
  unidadVigenteEn5 nOrig idxOrig idOrig &&
  unidadVigenteEn5 nDest idxDest idDest &&
  unidadVigenteEn5 nRef idxRef idRef &&
  !(solicitados.isEmpty) &&
  solicitados.all (fun k => !(activasDest.contains k)) &&
  solicitados.all (fun k => activasRef.contains k)

theorem f5_previos_126_suma : totalErroresPrevios126 = 126 := by
  decide

theorem f5_ids_126_longitud : idsHistoricos126.length = 126 := by
  decide

theorem f5_ids_126_unicos : estrictamenteOrdenadaStr5 idsHistoricos126 = true := by
  decide +kernel

theorem f5_titulos_420_longitud : titulosNormalizados420.length = 420 := by
  decide +kernel

theorem f5_titulos_420_unicos : estrictamenteOrdenadaStr5 titulosNormalizados420 = true := by
  decide +kernel

theorem mutarEstadoUnidad5_preserva_slug (n : Norma) (idObj : String) (e : EstadoUnidad) :
    (mutarEstadoUnidad5 n idObj e).slug = n.slug := rfl

theorem agregarUnidad5_preserva_slug (n : Norma) (idNueva : String) (e : EstadoUnidad) :
    (agregarUnidad5 n idNueva e).slug = n.slug := rfl

theorem leyDerogadaAusenteDeLista5_reincorporar_false (identidadNorm : String) :
    leyDerogadaAusenteDeLista5 (reincorporarIdentidad420 identidadNorm) identidadNorm = false := by
  simp [leyDerogadaAusenteDeLista5, reincorporarIdentidad420]

/-- Corrección proposicional de `esSubunidadRota5A`: si el predicado es verdadero, ningún
    elemento solicitado pertenece a `activasDest` y todos pertenecen a `activasRef`. -/
theorem esSubunidadRota5A_sound
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDest : Norma) (idxDest : Nat) (idDest : String)
    (nRef : Norma) (idxRef : Nat) (idRef : String)
    (solicitados activasDest activasRef : List Nat)
    (h : esSubunidadRota5A nOrig idxOrig idOrig nDest idxDest idDest nRef idxRef idRef solicitados activasDest activasRef = true) :
    (∀ k ∈ solicitados, activasDest.contains k = false) ∧
    (∀ k ∈ solicitados, activasRef.contains k = true) := by
  unfold esSubunidadRota5A at h
  simp only [Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true] at h
  constructor
  · intro k hk
    exact h.1.2 k hk
  · intro k hk
    exact h.2 k hk

end LeyesEc.Fase5
'''
    teos = [
        "LeyesEc.Fase5.f5_previos_126_suma",
        "LeyesEc.Fase5.f5_ids_126_longitud",
        "LeyesEc.Fase5.f5_ids_126_unicos",
        "LeyesEc.Fase5.f5_titulos_420_longitud",
        "LeyesEc.Fase5.f5_titulos_420_unicos",
        "LeyesEc.Fase5.mutarEstadoUnidad5_preserva_slug",
        "LeyesEc.Fase5.agregarUnidad5_preserva_slug",
        "LeyesEc.Fase5.leyDerogadaAusenteDeLista5_reincorporar_false",
        "LeyesEc.Fase5.esSubunidadRota5A_sound",
    ]
    return code, teos


# ===========================================================================
# 2. LeyesEc/Fase5/CaceriaAltoRetorno.lean
# ===========================================================================

def _descripcion_frontera(h: dict) -> tuple[str, str]:
    if h["frente"] == "F1_LEYES_DEROGADAS":
        if h["subclase"] == "LD_A_SIN_SUSTITUCION_GENERAL":
            return (
                "Ancla origen .vigente, derogatoria .vigente e identidad real ausente en 420 titulos",
                "Cita verbatim, derogatoria verbatim y barrido 420/420 con 0 clausulas de sustitucion nominal (Z3)",
            )
        rt = h["ruptura_tipo"]
        if rt == "articulo_fuera_de_rango":
            return (
                "Anclas .vigente, identidad ausente en 420, art ausente en sucesor y valor > maxNumArtSimple5 derivado en kernel",
                "Cita verbatim, numero extraido en vivo y modelo Z3 con mutacion de techo",
            )
        if rt == "libro_inexistente":
            return (
                "Anclas .vigente, slug derogante==sucesor, identidad ausente en 420 y libroCitado > librosSucesor",
                "Cita verbatim, numero de libro y conteo real de libros del COIP desde metadatos ruta (Z3)",
            )
        if rt == "ruta_incompatible_sucesor":
            return (
                "Anclas .vigente (origen, derogatoria y art homonimo en sucesor), slug derogante==sucesor e incompatibilidad booleana",
                "Cita verbatim, campo ruta real del COIP y modelo Z3 con mutacion de ruta compatible",
            )
        return (
            "Anclas .vigente origen/derogatoria/art-257, art-296 .derogado y sin prefijo art-296- en COIP",
            "Cita verbatim, ruta ambiental de art-257 y 3 controles Z3 independientes con mutacion unitaria",
        )
    return (
        "Anclas .vigente origen/destino/referencia y ausencia universal en activasDest con cobertura completa en activasRef",
        "Cola 172 reproducida en vivo, parseo de subunidades activas y modelo Z3 universal (con mutacion parcial 7/8 en SR02)",
    )


def construir_caceria_lean(
    cab: str,
    root: pathlib.Path,
    data: dict,
    shards: dict[str, str],
) -> tuple[str, list[str], dict[str, dict[str, int]]]:
    hallazgos = data["hallazgos"]
    slugs_necesarios: set[str] = set()
    for h in hallazgos:
        slugs_necesarios.add(h["norma"])
        if "derogante_slug" in h:
            slugs_necesarios.add(h["derogante_slug"])
        if "sucesor_slug" in h:
            slugs_necesarios.add(h["sucesor_slug"])
        if "destino_norma" in h:
            slugs_necesarios.add(h["destino_norma"])

    mods = sorted({shards[s] for s in slugs_necesarios})
    idx_cache: dict[str, dict[str, int]] = {s: cargar_indices_norma(root, s) for s in sorted(slugs_necesarios)}

    lines: list[str] = [cab.rstrip("\n"), "", "import LeyesEc.Fase5.Base5"]
    for m in mods:
        lines.append(f"import {m}")
    lines += [
        "",
        "set_option maxRecDepth 200000",
        "set_option maxHeartbeats 0",
        "",
        "namespace LeyesEc.Fase5",
        "open LeyesEc LeyesEc.Corpus",
        "",
        "/-- Catálogo certificado de los 25 hallazgos del Bloque 5A con frontera kernel vs Python+Z3 explícita. -/",
        "def catalogoFase5A : List RegistroEvidencia5A := [",
    ]
    cat_rows = []
    for h in hallazgos:
        clave = f'{h["norma"]}:{h["articulo_id"]}'
        nuc, ext = _descripcion_frontera(h)
        cat_rows.append(
            "  { "
            f'idHallazgo := "{esc_str(h["id"])}", '
            f'frente := "{esc_str(h["frente"])}", '
            f'claveNormaArt := "{esc_str(clave)}", '
            f'nucleoVerificadoEnKernel := "{esc_str(nuc)}", '
            f'hechosExternosPythonZ3 := "{esc_str(ext)}"'
            " }"
        )
    lines.append(",\n".join(cat_rows))
    lines.append("]")
    lines.append("")

    # Cola 172 de Fase 4A materializada con sus 172 claves canónicas exactas + desglose disjunto
    f2 = data["frente_2_subunidades_172"]
    claves_172 = sorted(it["clave"] for it in f2["cola_172_materializada_detalle"])
    check_req(len(claves_172) == 172 and len(set(claves_172)) == 172, "cola_172_materializada_detalle debe tener 172 claves únicas")
    lines.append("/-- Las 172 claves canónicas exactas de la cola cruda de subunidades de Fase 4A (`87 INT + 85 EXT`). -/")
    lines.append(f"def cola172Claves : List String := {lean_str_list(claves_172, '  ')}")
    lines.append("")

    clasif_172 = f2["clasificacion_172_disjunta"]
    lines.append("/-- Desglose disjunto certificado de la cola completa de 172 subunidades rotas de Fase 4A. -/")
    lines.append("def depuracionCola172 : List (String × Nat) := [")
    lines.append(",\n".join(f'  ("{esc_str(k)}", {v})' for k, v in clasif_172.items()))
    lines.append("]")
    lines.append("")

    teos: list[str] = []

    # Teorema directo en kernel del techo numérico real del COGEP (sin constante externa)
    teos.append("LeyesEc.Fase5.f5_cogep_techo_articulos_439")
    lines.append("/-- Derivación directa en kernel del máximo artículo simple del COGEP (`439`) sobre `LeyesEc.Corpus`. -/")
    lines.append("theorem f5_cogep_techo_articulos_439 : maxNumArtSimple5 «codigo-organico-general-de-procesos» = 439 := by")
    lines.append("  decide +kernel")
    lines.append("")

    for h in hallazgos:
        hid = h["id"]
        norma = h["norma"]
        uid = h["articulo_id"]
        idx_o = idx_cache[norma][uid]

        if h["frente"] == "F1_LEYES_DEROGADAS":
            dslug = h["derogante_slug"]
            duid = h["derogante_unidad"]
            idx_d = idx_cache[dslug][duid]
            ident_norm = h["identidad_normativa_normalizada"]
            tname = f"f5_{hid}_certificado"
            teos.append(f"LeyesEc.Fase5.{tname}")

            if h["subclase"] == "LD_A_SIN_SUSTITUCION_GENERAL":
                lines.append(
                    f"/-- {hid} (F1 Subclase A): `{norma}:{uid}` remite operativamente a {h['ley_derogada_nombre']} "
                    f"(identidad real `\"{ident_norm}\"` ausente en 420 títulos; derogatoria en `{dslug}:{duid}`). -/"
                )
                lines.append(
                    f'theorem {tname} : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «{norma}» {idx_o} "{uid}" '
                    f'«{dslug}» {idx_d} "{duid}" "{esc_str(ident_norm)}" false = true := by'
                )
                lines.append("  decide +kernel")
                lines.append("")
            else:
                suc = h["sucesor_slug"]
                rt = h["ruptura_tipo"]
                if rt == "articulo_fuera_de_rango":
                    art_suc = f'art-{h["valor_citado"]}'
                    lines.append(
                        f"/-- {hid} (F1 Subclase B1): `{norma}:{uid}` cita `{art_suc}` derogado; ausente en `{suc}` "
                        f"y supera `maxNumArtSimple5` derivado en kernel (`439`). -/"
                    )
                    lines.append(
                        f'theorem {tname} : esCitaDerogadaArtInexistenteSucesor5 «{norma}» {idx_o} "{uid}" '
                        f'«{dslug}» {idx_d} "{duid}" "{esc_str(ident_norm)}" «{suc}» "{art_suc}" '
                        f'{h["valor_citado"]} = true := by'
                    )
                    lines.append("  decide +kernel")
                    lines.append("")
                elif rt == "libro_inexistente":
                    lines.append(
                        f"/-- {hid} (F1 Subclase B2): `{norma}:{uid}` cita Libro {h['valor_citado']} del CPP; "
                        f"`{suc}` cuenta con {h['techo_sucesor']} libros en el corpus. -/"
                    )
                    lines.append(
                        f'theorem {tname} : esCitaDerogadaLibroInexistente5 «{norma}» {idx_o} "{uid}" '
                        f'«{dslug}» {idx_d} "{duid}" "{esc_str(ident_norm)}" «{suc}» '
                        f'{h["valor_citado"]} {h["techo_sucesor"]} = true := by'
                    )
                    lines.append("  decide +kernel")
                    lines.append("")
                elif rt == "ruta_incompatible_sucesor":
                    art_num = h["articulo_sucesor_id"]
                    idx_s = idx_cache[suc][art_num]
                    he = h["z3"]["hechos_extraidos_en_vivo"]
                    lines.append(
                        f"/-- {hid} (F1 Subclase B3): `{norma}:{uid}` cita `{art_num}` derogado; ruta real de "
                        f"`{suc}:{art_num}` incompatible con el requisito funcional de la remisión. -/"
                    )
                    lines.append(
                        f'theorem {tname} : esCitaDerogadaRutaIncompatible5 «{norma}» {idx_o} "{uid}" '
                        f'«{dslug}» {idx_d} "{duid}" "{esc_str(ident_norm)}" «{suc}» {idx_s} "{art_num}" '
                        f'{lean_bool(he["sucesor_es_libro_primero"])} {lean_bool(he["sucesor_es_transito"])} '
                        f'{lean_bool(he["requiere_libro_primero"])} {lean_bool(he["excluye_transito"])} = true := by'
                    )
                    lines.append("  decide +kernel")
                    lines.append("")
                elif rt == "controles_separados_coip_296_257":
                    idx_296 = idx_cache[suc]["art-296"]
                    idx_257 = idx_cache[suc]["art-257"]
                    lines.append(
                        f"/-- {hid} (F1 Subclase B4): `{norma}:{uid}` cita art. 257 y art. innumerado tras 296; "
                        f"en `{suc}`, `art-296` está `.derogado`, existen 0 `art-296-*` y `art-257` es ambiental. -/"
                    )
                    lines.append(
                        f'theorem {tname} : esCitaDerogadaCoip296y257_5 «{norma}» {idx_o} "{uid}" '
                        f'«{dslug}» {idx_d} "{duid}" "{esc_str(ident_norm)}" «{suc}» '
                        f'{idx_296} "art-296" "art-296-" {idx_257} "art-257" true true = true := by'
                    )
                    lines.append("  decide +kernel")
                    lines.append("")
                else:
                    raise RuntimeError(f"Tipo de ruptura inesperado: {rt}")

        elif h["frente"] == "F2_SUBUNIDADES_172":
            dn = h["destino_norma"]
            du = h["destino_id"]
            ref_u = h["articulo_referencia_sano"]
            idx_d = idx_cache[dn][du]
            idx_r = idx_cache[dn][ref_u]
            sol = lean_nat_list(h["solicitados"])
            act_d = lean_nat_list(h["activas_destino"])
            act_r = lean_nat_list(h["z3"]["activas_articulo_real_referencia"])
            tname = f"f5_{hid}_certificado"
            teos.append(f"LeyesEc.Fase5.{tname}")
            lines.append(
                f"/-- {hid} (F2 Subunidades 172): `{norma}:{uid}` cita subunidades {h['solicitados']} "
                f"ausentes en `{dn}:{du}` (activas en `{ref_u}`). -/"
            )
            lines.append(
                f'theorem {tname} : esSubunidadRota5A «{norma}» {idx_o} "{uid}" '
                f'«{dn}» {idx_d} "{du}" «{dn}» {idx_r} "{ref_u}" '
                f"{sol} {act_d} {act_r} = true := by"
            )
            lines.append("  decide +kernel")
            lines.append("")
        else:
            raise RuntimeError(f"Frente inesperado en hallazgos certificados: {h['frente']}")

    # Teoremas globales de cierre, unicidad, cola 172/172, no-duplicación 126/126 y acumulación 126 + 25 = 151
    cierre_teos = [
        ("f5_catalogo_longitud", "catalogoFase5A.length = 25", "decide"),
        ("f5_catalogo_ids_unicos", "todosUnicosStr5 (catalogoFase5A.map (fun r => r.idHallazgo)) = true", "decide"),
        ("f5_catalogo_claves_unicas", "todosUnicosStr5 (catalogoFase5A.map (fun r => r.claveNormaArt)) = true", "decide"),
        ("f5_sin_solape_ids_126", "sinSolapeStr5 (catalogoFase5A.map (fun r => r.idHallazgo)) idsHistoricos126 = true", "decide"),
        (
            "f5_desglose_frentes_suma_25",
            '(catalogoFase5A.filter (fun r => r.frente == "F1_LEYES_DEROGADAS")).length + '
            '(catalogoFase5A.filter (fun r => r.frente == "F2_SUBUNIDADES_172")).length + '
            '(catalogoFase5A.filter (fun r => r.frente == "F3_LP_IP_MO")).length = 25',
            "decide",
        ),
        (
            "f5_desglose_ld_23_sr_2_f3_0",
            '(catalogoFase5A.filter (fun r => r.frente == "F1_LEYES_DEROGADAS")).length = 23 ∧ '
            '(catalogoFase5A.filter (fun r => r.frente == "F2_SUBUNIDADES_172")).length = 2 ∧ '
            '(catalogoFase5A.filter (fun r => r.frente == "F3_LP_IP_MO")).length = 0',
            "decide",
        ),
        (
            "f5_total_acumulado_151",
            "totalErroresPrevios126 + catalogoFase5A.length = 151",
            "decide",
        ),
        (
            "f5_cola_172_claves_longitud",
            "cola172Claves.length = 172",
            "decide +kernel",
        ),
        (
            "f5_cola_172_claves_unicas",
            "estrictamenteOrdenadaStr5 cola172Claves = true",
            "decide +kernel",
        ),
        (
            "f5_cola_172_depurada_completa",
            "(depuracionCola172.map (fun p => p.2)).foldl (· + ·) 0 = cola172Claves.length",
            "decide",
        ),
    ]
    for tname, prop, tac in cierre_teos:
        teos.append(f"LeyesEc.Fase5.{tname}")
        lines.append(f"theorem {tname} : {prop} := by")
        lines.append(f"  {tac}")
        lines.append("")

    lines.append("end LeyesEc.Fase5")
    lines.append("")
    return "\n".join(lines), teos, idx_cache


# ===========================================================================
# 3. Pruebas sembradas negativas aisladas (18 pruebas con mutación local fiel)
# ===========================================================================

def construir_sembradas_fase5a(cab: str, idx_cache: dict[str, dict[str, int]]) -> dict[str, str]:
    i_ct104 = idx_cache["codigo-tributario"]["art-104"]
    i_coa_dd2 = idx_cache["codigo-organico-administrativo"]["disposicion-derogatoria-segunda"]
    i_los233 = idx_cache["ley-organica-de-salud"]["art-233"]
    i_cogep_dd1 = idx_cache["codigo-organico-general-de-procesos"]["disposicion-derogatoria-primera"]
    i_copl_dg15 = idx_cache["codigo-organico-de-planificacion-y-finanzas-publicas"]["disposicion-general-decima-quinta"]
    i_grav15 = idx_cache["ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob"]["art-15"]
    i_coip_dd1 = idx_cache["codigo-organico-integral-penal"]["disposicion-derogatoria-primera"]
    i_coip_dd2 = idx_cache["codigo-organico-integral-penal"]["disposicion-derogatoria-segunda"]
    i_lodc87 = idx_cache["ley-organica-de-defensa-del-consumidor"]["art-87"]
    i_coip391 = idx_cache["codigo-organico-integral-penal"]["art-391"]
    i_cge65 = idx_cache["ley-organica-de-la-contraloria-general-del-estado"]["art-65"]
    i_coip296 = idx_cache["codigo-organico-integral-penal"]["art-296"]
    i_coip257 = idx_cache["codigo-organico-integral-penal"]["art-257"]
    i_cc873 = idx_cache["codigo-civil"]["art-873"]
    i_lorhuaa_dd9 = idx_cache["ley-organica-de-recursos-hidricos-usos-y-aprovechamiento-del-agua"]["disposicion-derogatoria-novena"]
    i_loes_dg = idx_cache["ley-organica-de-educacion-superior"]["disposicion-general-decima-segunda-2"]
    i_loes24 = idx_cache["ley-organica-de-educacion-superior"]["art-24"]
    i_loes30 = idx_cache["ley-organica-de-educacion-superior"]["art-30"]
    i_disc82 = idx_cache["ley-organica-de-las-personas-con-discapacidad"]["art-82"]
    i_disc99 = idx_cache["ley-organica-de-las-personas-con-discapacidad"]["art-99"]
    i_disc96 = idx_cache["ley-organica-de-las-personas-con-discapacidad"]["art-96"]

    id_lmod = "ley de modernizacion del estado privatizaciones y prestacion de servicios publicos por parte de la iniciativa privada"

    def mk(body: str) -> str:
        hdr = (
            cab
            + "import LeyesEc.Fase5\n\n"
            + "set_option maxRecDepth 200000\nset_option maxHeartbeats 0\n\n"
            + "open LeyesEc LeyesEc.Corpus LeyesEc.Fase5\n\n"
        )
        return hdr + body.strip() + "\n"

    return {
        "lean/pruebas/sembrada-fase5a-ld-con-sustitucion-sin-ruptura.lean": mk(
            f'''-- Mutación unitaria sobre LD08: falla si `tieneSustGeneral420 = true`.
example : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «codigo-tributario» {i_ct104} "art-104" «codigo-organico-administrativo» {i_coa_dd2} "disposicion-derogatoria-segunda" "{id_lmod}" true = true := by
  decide'''
        ),
        "lean/pruebas/sembrada-fase5a-ld-ley-presente-en-420.lean": mk(
            f'''-- Mutación unitaria sobre LD08: falla si la identidad normativa real sí existe en `titulosNormalizados420` (`"codigo civil"`).
example : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «codigo-tributario» {i_ct104} "art-104" «codigo-organico-administrativo» {i_coa_dd2} "disposicion-derogatoria-segunda" "codigo civil" false = true := by
  decide'''
        ),
        "lean/pruebas/sembrada-fase5a-ld-identidad-reincorporada.lean": mk(
            f'''-- Mutación unitaria sobre LD22: falla si se reincorpora la identidad real `"ley de aguas"` al inventario de 420 títulos.
example : esCitaLeyDerogadaSinSust5 (reincorporarIdentidad420 "ley de aguas") «codigo-civil» {i_cc873} "art-873" «ley-organica-de-recursos-hidricos-usos-y-aprovechamiento-del-agua» {i_lorhuaa_dd9} "disposicion-derogatoria-novena" "ley de aguas" false = true := by
  decide'''
        ),
        "lean/pruebas/sembrada-fase5a-ld-origen-no-vigente.lean": mk(
            f'''-- Mutación local fiel sobre LD08: altera solo el estado de `art-104` en `«codigo-tributario»` a `.derogado`.
example : esCitaLeyDerogadaSinSust5 titulosNormalizados420 (mutarEstadoUnidad5 «codigo-tributario» "art-104" .derogado) {i_ct104} "art-104" «codigo-organico-administrativo» {i_coa_dd2} "disposicion-derogatoria-segunda" "{id_lmod}" false = true := by
  decide'''
        ),
        "lean/pruebas/sembrada-fase5a-ld-derogatoria-no-vigente.lean": mk(
            f'''-- Mutación local fiel sobre LD08: altera solo el estado de `disposicion-derogatoria-segunda` en COA a `.derogado`.
example : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «codigo-tributario» {i_ct104} "art-104" (mutarEstadoUnidad5 «codigo-organico-administrativo» "disposicion-derogatoria-segunda" .derogado) {i_coa_dd2} "disposicion-derogatoria-segunda" "{id_lmod}" false = true := by
  decide'''
        ),
        "lean/pruebas/sembrada-fase5a-ld01-cogep-art941-presente.lean": mk(
            f'''-- Mutación local fiel sobre LD01: añade solo `art-941` vigente al COGEP (elevando `maxNumArtSimple5` a 941 y eliminando su ausencia).
example : esCitaDerogadaArtInexistenteSucesor5 «ley-organica-de-salud» {i_los233} "art-233" «codigo-organico-general-de-procesos» {i_cogep_dd1} "disposicion-derogatoria-primera" "codigo de procedimiento civil" (agregarUnidad5 «codigo-organico-general-de-procesos» "art-941" .vigente) "art-941" 941 = true := by
  decide'''
        ),
        "lean/pruebas/sembrada-fase5a-ld02-cogep-art466-presente.lean": mk(
            f'''-- Mutación local fiel sobre LD02: añade solo `art-466` vigente al COGEP.
example : esCitaDerogadaArtInexistenteSucesor5 «codigo-organico-de-planificacion-y-finanzas-publicas» {i_copl_dg15} "disposicion-general-decima-quinta" «codigo-organico-general-de-procesos» {i_cogep_dd1} "disposicion-derogatoria-primera" "codigo de procedimiento civil" (agregarUnidad5 «codigo-organico-general-de-procesos» "art-466" .vigente) "art-466" 466 = true := by
  decide'''
        ),
        "lean/pruebas/sembrada-fase5a-ld03-coip-libro5-existente.lean": mk(
            f'''-- Mutación unitaria sobre LD03: falla si el COIP contara con 5 libros (`librosSucesor = 5`).
example : esCitaDerogadaLibroInexistente5 «ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob» {i_grav15} "art-15" «codigo-organico-integral-penal» {i_coip_dd2} "disposicion-derogatoria-segunda" "codigo de procedimiento penal" «codigo-organico-integral-penal» 5 5 = true := by
  decide'''
        ),
        "lean/pruebas/sembrada-fase5a-ld04-coip-ruta-compatible.lean": mk(
            f'''-- Mutación unitaria sobre LD04: falla si `art-391` del COIP no perteneciera a tránsito (`sucesorEsTransito = false`).
example : esCitaDerogadaRutaIncompatible5 «ley-organica-de-defensa-del-consumidor» {i_lodc87} "art-87" «codigo-organico-integral-penal» {i_coip_dd2} "disposicion-derogatoria-segunda" "codigo de procedimiento penal" «codigo-organico-integral-penal» {i_coip391} "art-391" true false false true = true := by
  decide'''
        ),
        "lean/pruebas/sembrada-fase5a-ld07-coip-art296-vigente.lean": mk(
            f'''-- Mutación local fiel sobre LD07: altera solo el estado de `art-296` del COIP a `.vigente`.
example : esCitaDerogadaCoip296y257_5 «ley-organica-de-la-contraloria-general-del-estado» {i_cge65} "art-65" «codigo-organico-integral-penal» {i_coip_dd1} "disposicion-derogatoria-primera" "codigo penal" (mutarEstadoUnidad5 «codigo-organico-integral-penal» "art-296" .vigente) {i_coip296} "art-296" "art-296-" {i_coip257} "art-257" true true = true := by
  decide'''
        ),
        "lean/pruebas/sembrada-fase5a-ld07-coip-art296-con-innumerado.lean": mk(
            f'''-- Mutación local fiel sobre LD07: añade solo `art-296-1` vigente al COIP, falsificando `sinPrefijoUnidad5`.
example : esCitaDerogadaCoip296y257_5 «ley-organica-de-la-contraloria-general-del-estado» {i_cge65} "art-65" «codigo-organico-integral-penal» {i_coip_dd1} "disposicion-derogatoria-primera" "codigo penal" (agregarUnidad5 «codigo-organico-integral-penal» "art-296-1" .vigente) {i_coip296} "art-296" "art-296-" {i_coip257} "art-257" true true = true := by
  decide'''
        ),
        "lean/pruebas/sembrada-fase5a-sr01-loes-art24-num1-presente.lean": mk(
            f'''-- Mutación unitaria sobre SR01: falla si `activasDest` contuviera el numeral `[1]`.
example : esSubunidadRota5A «ley-organica-de-educacion-superior» {i_loes_dg} "disposicion-general-decima-segunda-2" «ley-organica-de-educacion-superior» {i_loes24} "art-24" «ley-organica-de-educacion-superior» {i_loes30} "art-30" [1] [1] [1, 2, 3, 4, 5, 6] = true := by
  decide'''
        ),
        "lean/pruebas/sembrada-fase5a-sr02-discapacidad-art99-nums-presentes.lean": mk(
            f'''-- Mutación unitaria sobre SR02: falla si `activasDest` contuviera el numeral `[1]`.
example : esSubunidadRota5A «ley-organica-de-las-personas-con-discapacidad» {i_disc82} "art-82" «ley-organica-de-las-personas-con-discapacidad» {i_disc99} "art-99" «ley-organica-de-las-personas-con-discapacidad» {i_disc96} "art-96" [1, 2, 3, 4, 5, 6, 7, 8] [1] [1, 2, 3, 4, 5, 6, 7, 8, 9, 10] = true := by
  decide'''
        ),
        "lean/pruebas/sembrada-fase5a-sr02-referencia-parcial-7de8.lean": mk(
            f'''-- Mutación unitaria sobre SR02: falla si el artículo de referencia solo cubriera 7 de los 8 numerales solicitados (`[1..7]`).
example : esSubunidadRota5A «ley-organica-de-las-personas-con-discapacidad» {i_disc82} "art-82" «ley-organica-de-las-personas-con-discapacidad» {i_disc99} "art-99" «ley-organica-de-las-personas-con-discapacidad» {i_disc96} "art-96" [1, 2, 3, 4, 5, 6, 7, 8] [] [1, 2, 3, 4, 5, 6, 7] = true := by
  decide'''
        ),
        "lean/pruebas/sembrada-fase5a-sr-solicitados-vacios.lean": mk(
            f'''-- Mutación unitaria sobre SR01: `esSubunidadRota5A` rechaza lista vacía de subunidades solicitadas.
example : esSubunidadRota5A «ley-organica-de-educacion-superior» {i_loes_dg} "disposicion-general-decima-segunda-2" «ley-organica-de-educacion-superior» {i_loes24} "art-24" «ley-organica-de-educacion-superior» {i_loes30} "art-30" [] [] [1, 2, 3, 4, 5, 6] = true := by
  decide'''
        ),
        "lean/pruebas/sembrada-fase5a-dedup-colision-id-126.lean": mk(
            '''-- Condición aislada: falla la guarda de no-solape si se reutiliza un ID histórico (`PL01`).
example : sinSolapeStr5 ["LD01", "PL01"] idsHistoricos126 = true := by
  decide'''
        ),
        "lean/pruebas/sembrada-fase5a-cola172-duplicada.lean": mk(
            '''-- Condición aislada: falla el predicado de orden/unicidad estricta si una clave de la cola 172 se duplica.
example : estrictamenteOrdenadaStr5 ["INT:a->b[numeral:1]", "INT:a->b[numeral:1]"] = true := by
  decide'''
        ),
        "lean/pruebas/sembrada-fase5a-ancla-inventada-corpus.lean": mk(
            '''-- Condición aislada: falla al anclar una unidad inexistente (`art-9999`) en `LeyesEc.Corpus`.
example : unidadVigenteEn5 «codigo-tributario» 0 "art-9999" = true := by
  decide'''
        ),
    }


def construir_control_lean(cab: str, idx_cache: dict[str, dict[str, int]]) -> str:
    i_ct104 = idx_cache["codigo-tributario"]["art-104"]
    i_coa_dd2 = idx_cache["codigo-organico-administrativo"]["disposicion-derogatoria-segunda"]
    i_los233 = idx_cache["ley-organica-de-salud"]["art-233"]
    i_cogep_dd1 = idx_cache["codigo-organico-general-de-procesos"]["disposicion-derogatoria-primera"]
    i_cge65 = idx_cache["ley-organica-de-la-contraloria-general-del-estado"]["art-65"]
    i_coip_dd1 = idx_cache["codigo-organico-integral-penal"]["disposicion-derogatoria-primera"]
    i_coip296 = idx_cache["codigo-organico-integral-penal"]["art-296"]
    i_coip257 = idx_cache["codigo-organico-integral-penal"]["art-257"]
    id_lmod = "ley de modernizacion del estado privatizaciones y prestacion de servicios publicos por parte de la iniciativa privada"

    return (
        cab
        + "import LeyesEc.Fase5\n\n"
        + "set_option maxRecDepth 200000\nset_option maxHeartbeats 0\n\n"
        + "open LeyesEc LeyesEc.Corpus LeyesEc.Fase5\n\n"
        + "#check f5_previos_126_suma\n"
        + "#check f5_ids_126_unicos\n"
        + "#check f5_titulos_420_longitud\n"
        + "#check f5_titulos_420_unicos\n"
        + "#check f5_cogep_techo_articulos_439\n"
        + "#check f5_LD01_certificado\n"
        + "#check f5_LD07_certificado\n"
        + "#check f5_LD08_certificado\n"
        + "#check f5_SR01_certificado\n"
        + "#check f5_SR02_certificado\n"
        + "#check f5_sin_solape_ids_126\n"
        + "#check f5_total_acumulado_151\n"
        + "#check f5_cola_172_claves_longitud\n"
        + "#check f5_cola_172_claves_unicas\n"
        + "#check f5_cola_172_depurada_completa\n\n"
        + "-- Controles positivos sin mutar (demuestran que las sembradas fallan solo por su mutación puntual).\n"
        + f'example : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «codigo-tributario» {i_ct104} "art-104" «codigo-organico-administrativo» {i_coa_dd2} "disposicion-derogatoria-segunda" "{id_lmod}" false = true := by\n'
        + "  decide +kernel\n\n"
        + f'example : esCitaDerogadaArtInexistenteSucesor5 «ley-organica-de-salud» {i_los233} "art-233" «codigo-organico-general-de-procesos» {i_cogep_dd1} "disposicion-derogatoria-primera" "codigo de procedimiento civil" «codigo-organico-general-de-procesos» "art-941" 941 = true := by\n'
        + "  decide +kernel\n\n"
        + f'example : esCitaDerogadaCoip296y257_5 «ley-organica-de-la-contraloria-general-del-estado» {i_cge65} "art-65" «codigo-organico-integral-penal» {i_coip_dd1} "disposicion-derogatoria-primera" "codigo penal" «codigo-organico-integral-penal» {i_coip296} "art-296" "art-296-" {i_coip257} "art-257" true true = true := by\n'
        + "  decide +kernel\n"
    )


# ===========================================================================
# 4. Informe Markdown (0 HTML, 0 rutas absolutas, 0 rastros externos)
# ===========================================================================

def construir_informe_md(data: dict, total_teos: int, n_sembradas: int) -> str:
    r = data["resumen"]
    pf = r["por_frente"]
    f1 = data["frente_1_leyes_derogadas"]
    f2 = data["frente_2_subunidades_172"]
    f3 = data["frente_3_lp_ip_mo"]
    huella = data["huella_corpus"]
    huella420 = data["huella_articulos_420"]

    lines: list[str] = [
        "# Fase 5A — Cacería de Alto Retorno 420/420 (Lean 4 + Z3 5.5.0)",
        "",
        f"- **Huella `corpus/normas.jsonl`:** `{huella}` (`420` normas vigentes · `31.380` unidades totales · `30.009` vigentes)",
        f"- **Huella `corpus/articulos/*.jsonl` (420/420):** `{huella420}`",
        f"- **Solver SMT:** Z3 `{data['z3_version']}` (control explícito de `z3.unknown`, `0 ast.Assert`, verificación bajo `python3 -O`)",
        f"- **Verificación formal Lean 4:** Capa `LeyesEc.Fase5` (`{total_teos}` teoremas públicos, `100 %` auditados con `#print axioms`, `{n_sembradas}` pruebas sembradas negativas aisladas con mutación local fiel, `0 sorry`, `0 native_decide`, `0` axiomas custom)",
        f"- **Resultado neto Bloque 5A:** **+{r['total_nuevos_5a']} nuevos errores reales certificados** (`LD = {pf['LD']}`, `SR = {pf['SR']}`, `LP = {pf['LP']}`, `IP = {pf['IP']}`, `MO = {pf['MO']}`)",
        f"- **Total acumulado del proyecto:** `{r['hallazgos_previos_verificados']} + {r['total_nuevos_5a']} = {r['total_acumulado_proyecto']}` errores reales certificados (`0` falsos positivos, `0` duplicados contra `126/126` previos, `0` solapes de clave `(norma, articulo_id)`, `0` regresiones contra `177/177` descartes históricos con `0` entradas sin cobertura efectiva)",
        "",
        "## 1. Metodología y frontera de confianza",
        "",
        "El Bloque 5A ejecuta 3 vetas complementarias sobre el universo completo de `420/420` leyes vigentes (`30.009` unidades vigentes):",
        "",
        "1. **Frente 1 (`LD01`–`LD23`) — Citas vigentes operativas a leyes derogadas íntegramente:**",
        "   - Solo se admite una ley como derogada cuando existe **prueba literal verbatim de su derogatoria total dentro del propio corpus de 420 leyes** (`estado == vigente`) y su identidad normativa real normalizada está ausente en los `420` títulos vigentes de `corpus/normas.jsonl` (`titulosNormalizados420` en Lean 4).",
        "   - Se aplica un barrido completo sobre las `420/420` leyes buscando **cláusulas generales de sustitución nominal**: las citas genéricas cubiertas por `COGEP DR1`, `COIP DR1`, `LOSEP DF4`, `COESCCI DR13` o `LOGIDC DR1` se descartan conservadoramente.",
        "   - Se certifican exclusivamente dos subclases indiscutibles: **Subclase B** (`LD01`–`LD07`, citas a `CPC`/`CP 1971`/`CPP 2000` cuya remisión colapsa estructuralmente incluso bajo `COGEP DR1`/`COIP DR1` por artículo fuera de rango con techo `439` derivado en el kernel, libro inexistente, ruta incompatible extraída en vivo del COIP, o 3 controles separados sobre `art-296`/`art-257`) y **Subclase A** (`LD08`–`LD23`, citas operativas vigentes a leyes derogadas íntegramente con `0` cláusulas generales de sustitución nominal en todas las 420 leyes).",
        "   - Tras revisión jurídica estricta de falsos positivos, la cita de `ley-de-defensa-contra-incendios:art-24` (contravenciones de 3.ª/4.ª clase) se retira conservadoramente a descartes (`D5A_F1_10`) porque el COIP conserva contravenciones de 3.ª y 4.ª clase (arts. 395–396) cuyo encabezado fue omitido en la extracción textual.",
        "2. **Frente 2 (`SR01`–`SR02`) — Depuración exhaustiva de la cola de 172 subunidades rotas de Fase 4A:**",
        "   - Se reproduce en vivo el inventario crudo exacto de `scripts/auditar_remisiones_420.py` (`87 INT_SUBUNIDAD + 85 EXT_SUBUNIDAD = 172`), materializando y verificando en Lean 4 las `172` claves canónicas exactas (`cola172Claves`) y su partición disjunta en `9` categorías.",
        "3. **Frente 3 (`LP = 0`, `IP = 0`, `MO = 0` nuevos sobre candidatos detectados) — Barrido automatizado 420/420 de lagunas punitivas, inversiones de polaridad y anomalías aritméticas/monetarias:**",
        f"   - {f3['alcance_metodologico']}",
        f"   - Candidatos auditados en los inventarios individualizados: `{len(f3['inventario_candidatos_lp'])}` candidatos `LP`, `{len(f3['inventario_candidatos_ip'])}` candidatos `IP`, `{len(f3['inventario_candidatos_mo_repartos'])}` repartos porcentuales explícitos (incluyendo `ley-de-desarrollo-de-puerto-bolivar:art-2` con «se destinarán», 70+10+10+10=100 % y 90+10=100 %) y `{len(f3['inventario_candidatos_mo_escalas'])}` escala en SMV (`ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so:art-1`), retirada conservadoramente a descartes (`D5A_F3_09`) porque el Código Tributario art. 133 mantiene vigente el SMV de USD 4,00 como referencia tributaria y el dominio continuo decimal sobre avalúos en SMV no resulta forzado legalmente.",
        "",
        "## 2. Tabla de evidencia intra-corpus de leyes derogadas íntegramente (19 leyes)",
        "",
        "| Código | Ley derogada (identidad normalizada ausente en 420 títulos) | Ley derogante y unidad verbatim | Cláusula sustitución general (420/420) | Citas crudas vigentes |",
        "|---|---|---|---|---:|",
    ]
    conteos_f1 = f1["citas_crudas_por_ley_derogada"]
    for ev in data["tabla_evidencia_leyes_derogadas"]:
        sust = f"Sí (`{ev['clausula_sustitucion_unidad']}`)" if ev["tiene_clausula_sustitucion_general"] else "No (0 en 420 leyes)"
        lines.append(
            f"| `{ev['codigo']}` | {ev['nombre_derogada']} (`{ev['identidad_normativa_normalizada']}`) | `{ev['derogante_slug']}:{ev['derogante_unidad']}` | {sust} | {conteos_f1[ev['codigo']]} |"
        )

    lines += [
        "",
        "## 3. Catálogo detallado de nuevos errores reales certificados (`LD01`–`LD23`, `SR01`–`SR02`)",
        "",
        "### 3.1 Frente 1 — Citas vigentes operativas a leyes derogadas íntegramente (`LD01`–`LD23`)",
        "",
        "| ID | Subclase | Norma y unidad citante | Ley derogada (evidencia verbatim) | Testigo Z3 / Lean 4 |",
        "|---|---|---|---|---|",
    ]
    for h in data["hallazgos"]:
        if h["frente"] != "F1_LEYES_DEROGADAS":
            continue
        sub = "B (ruptura estructural)" if h["subclase"] == "LD_B_RUPTURA_ESTRUCTURAL" else "A (sin sustitución)"
        z3_k = h["z3"]
        if "base_existencia_sucesor" in z3_k:
            w = f"Base `{z3_k['base_existencia_sucesor']}` · Mut `{z3_k['mutacion_techo_ampliado']}` · Lean `f5_{h['id']}_certificado`"
        elif "base_compatibilidad_ruta" in z3_k:
            w = f"Base `{z3_k['base_compatibilidad_ruta']}` · Mut `{z3_k['mutacion_ruta_compatible']}` · Lean `f5_{h['id']}_certificado`"
        elif "control_1_art296_vigente" in z3_k:
            w = (
                f"3 controles `{z3_k['control_1_art296_vigente']['base']}`/`{z3_k['control_2_innumerado_tras_296']['base']}`/"
                f"`{z3_k['control_3_art257_materia']['base']}` · Mut unitarias `SAT` · Lean `f5_{h['id']}_certificado`"
            )
        else:
            w = f"Base `{z3_k['base_resolubilidad']}` · Mut `{z3_k['mutacion_identidad_presente_420']}` · Lean `f5_{h['id']}_certificado`"
        lines.append(
            f"| `{h['id']}` | {sub} | `{h['norma']}:{h['articulo_id']}` | `{h['ley_derogada_codigo']}` (`{h['derogante_slug']}:{h['derogante_unidad']}`) | {w} |"
        )

    lines.append("")
    for h in data["hallazgos"]:
        if h["frente"] != "F1_LEYES_DEROGADAS":
            continue
        lines.append(f"- **`{h['id']}` (`{h['norma']}:{h['articulo_id']}`):** {h['resumen']}")
        lines.append(f"  - Cita operativa verbatim: «{h['cita_literal']}»")
        lines.append(f"  - Evidencia derogatoria verbatim (`{h['derogante_slug']}:{h['derogante_unidad']}`): «{h['cita_derogatoria_verbatim']}»")

    lines += [
        "",
        "### 3.2 Frente 2 — Depuración completa 172/172 de subunidades rotas (`SR01`–`SR02`)",
        "",
        "| Categoría disjunta (cola 172 de Fase 4A) | Entradas |",
        "|---|---:|",
    ]
    for k, v in f2["clasificacion_172_disjunta"].items():
        lines.append(f"| `{k}` | {v} |")
    lines.append(f"| **Total verificado (`87 INT + 85 EXT`, 172 claves en Lean)** | **{f2['total_clasificado_verificado']}** |")
    lines.append("")

    for h in data["hallazgos"]:
        if h["frente"] != "F2_SUBUNIDADES_172":
            continue
        z3s = h["z3"]
        extra_78 = ""
        if "mutacion_cobertura_parcial_faltante_detectado" in z3s:
            extra_78 = f", mutación parcial 7/8 `{z3s['mutacion_cobertura_parcial_faltante_detectado']}`"
        lines.append(f"- **`{h['id']}` (`{h['norma']}:{h['articulo_id']}` → `{h['destino_norma']}:{h['destino_id']}`):** {h['resumen']}")
        lines.append(f"  - Cita verbatim: «{h['cita_literal']}»")
        lines.append(
            f"  - Z3 / Lean 4: solicitados `{h['solicitados']}`, activas en destino `{h['activas_destino']}`, "
            f"referencia intacta `{h['articulo_referencia_sano']}` (`{z3s['activas_articulo_real_referencia']}`); "
            f"base `{z3s['base_pertenencia_destino']}`, mutación universal destino saneado `{z3s['mutacion_destino_saneado_universal_faltantes']}`, "
            f"contramutación universal artículo real `{z3s['contramutacion_articulo_real_universal_faltantes']}`{extra_78}; "
            f"teorema Lean `f5_{h['id']}_certificado`."
        )

    lines += [
        "",
        "### 3.3 Frente 3 — Barrido automatizado 420/420 `LP` / `IP` / `MO` (`0` nuevos certificados)",
        "",
        f"- **Alcance metodológico:** {f3['alcance_metodologico']}",
        f"- **Inventario `LP`:** `{len(f3['inventario_candidatos_lp'])}` candidatos individualizados auditados (todos cubiertos por cláusula general, tipo residual o ya certificados en fases previas).",
        f"- **Inventario `IP`:** `{len(f3['inventario_candidatos_ip'])}` candidatos individualizados auditados (todos descartados tras lectura contextual: cumplimiento de metas/requisitos o ya certificados).",
        f"- **Inventario `MO` repartos porcentuales:** `{len(f3['inventario_candidatos_mo_repartos'])}` unidades con partición porcentual explícita auditadas (sumas exactas `100 %`, sub-asignaciones sobre base distinta o ya certificadas en `ET07`/`CQ03`).",
        f"- **Inventario `MO` escalas en SMV:** `{len(f3['inventario_candidatos_mo_escalas'])}` escala auditada (`ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so:art-1`), retirada conservadoramente a `D5A_F3_09`.",
        "",
        "## 4. Catálogo completo de descartados documentados en Fase 5A (25 descartes)",
        "",
        "| ID | Frente | Norma y unidad ancla | Categoría | Motivo exacto |",
        "|---|---|---|---|---|",
    ]
    for d in data["candidatos_descartados"]:
        lines.append(
            f"| `{d['id']}` | `{d['frente']}` | `{d['norma']}:{d['articulo_id']}` | `{d['categoria']}` | {d['motivo']} |"
        )

    lines += [
        "",
        "## 5. Deduplicación certificada y totales acumulados",
        "",
        f"- **Errores previos verificados:** `{r['hallazgos_previos_verificados']}` (`19` base + `54` B1 + `7` B2 + `17` B3 + `23` 4A + `2` 4B + `2` 4C + `2` 4D).",
        f"- **Duplicados de ID contra 126 previos:** `{r['duplicados_contra_126_previos']}`.",
        f"- **Solapes de clave `(norma, articulo_id)` contra 126 previos:** `{r['solapes_clave_contra_126_previos']}`.",
        f"- **Descartes históricos verificados:** `{r['descartados_historicos_verificados']}/177` en 9 fuentes (`{r['descartados_historicos_sin_cobertura_efectiva']}` sin cobertura efectiva, `{r['claves_exactas_descartados_historicos']}` claves exactas extraídas, `0` regresiones).",
        f"- **Nuevos errores certificados en Bloque 5A:** `{r['total_nuevos_5a']}` (`LD = {pf['LD']}`, `SR = {pf['SR']}`, `LP = {pf['LP']}`, `IP = {pf['IP']}`, `MO = {pf['MO']}`).",
        f"- **Total acumulado del proyecto tras Fase 5A:** **`{r['hallazgos_previos_verificados']} + {r['total_nuevos_5a']} = {r['total_acumulado_proyecto']}`**.",
        "",
    ]
    return "\n".join(lines)


# ===========================================================================
# Orquestación principal
# ===========================================================================

def generar_todo(root: pathlib.Path, verificar: bool, sin_agregadores: bool = False) -> None:
    normas_p = root / "corpus" / "normas.jsonl"
    huella = hashlib.sha256(normas_p.read_bytes()).hexdigest()[:12]
    normas = [json.loads(l) for l in normas_p.read_text(encoding="utf-8").splitlines() if l.strip()]
    slugs_420 = [n["slug"] for n in normas]
    check_req(len(slugs_420) == 420, f"Se esperaban 420 normas, encontradas {len(slugs_420)}")

    huella_art420 = calcular_huella_articulos_420(root, slugs_420)

    titulos_norm_420 = sorted(normalizar_titulo_norma(n["titulo"]) for n in normas)
    check_req(
        len(titulos_norm_420) == 420 and len(set(titulos_norm_420)) == 420,
        "Los 420 títulos normalizados reales deben ser estrictamente únicos",
    )

    z3_json_p = root / "lean" / "resultados" / "z3-f5-caceria.json"
    check_req(z3_json_p.exists(), f"Falta {z3_json_p.relative_to(root)}")
    data = json.loads(z3_json_p.read_text(encoding="utf-8"))
    check_req(data["huella_corpus"] == huella, f"Huella corpus desactualizada: {data['huella_corpus']} != {huella}")
    check_req(
        data["huella_articulos_420"] == huella_art420,
        f"Huella artículos 420/420 desactualizada: {data['huella_articulos_420']} != {huella_art420}",
    )

    shards = mapear_shards_corpus(root)
    cab = (
        f"-- Generado por scripts/generar_lean_fase5_caceria.py desde corpus/ "
        f"(sha256 normas.jsonl: {huella}, articulos420: {huella_art420}). No editar a mano.\n\n"
    )

    ids_126 = data["deduplicacion"]["ids_historicos_126"]
    base5_code, teos_base5 = construir_base5_lean(cab, ids_126, titulos_norm_420)
    caceria_code, teos_caceria, idx_cache = construir_caceria_lean(cab, root, data, shards)
    todos_teos = teos_base5 + teos_caceria

    fase5_root = cab + "import LeyesEc.Fase5.Base5\nimport LeyesEc.Fase5.CaceriaAltoRetorno\n"

    ax_lines = [cab.rstrip("\n"), "", "import LeyesEc.Fase5", ""]
    for t in todos_teos:
        ax_lines.append(f"#print axioms {t}")
    ax_code = "\n".join(ax_lines) + "\n"

    ctrl_code = construir_control_lean(cab, idx_cache)
    sembradas = construir_sembradas_fase5a(cab, idx_cache)
    check_req(len(sembradas) == 18, f"Se esperaban 18 sembradas Fase 5A, generadas {len(sembradas)}")

    informe_md = construir_informe_md(data, len(todos_teos), len(sembradas))

    archivos: dict[str, str] = {
        "lean/LeyesEc/Fase5/Base5.lean": base5_code,
        "lean/LeyesEc/Fase5/CaceriaAltoRetorno.lean": caceria_code,
        "informes/fase5a-caceria-alto-retorno.md": informe_md,
        **sembradas,
    }
    if not sin_agregadores:
        archivos["lean/LeyesEc/Fase5.lean"] = fase5_root
        archivos["lean/pruebas/fase5-axiomas.lean"] = ax_code
        archivos["lean/pruebas/fase5-control.lean"] = ctrl_code

    for rel, content in sorted(archivos.items()):
        p = root / rel
        if verificar:
            check_req(p.exists(), f"Falta archivo generado {rel}")
            actual = p.read_text(encoding="utf-8")
            check_req(actual == content, f"Desfase determinista en {rel}")
        else:
            p.parent.mkdir(parents=True, exist_ok=True)
            if not p.exists() or p.read_text(encoding="utf-8") != content:
                p.write_text(content, encoding="utf-8")

    modo = "OK verificación" if verificar else "Generados"
    print(
        f"{modo} Fase 5A Lean 4: {len(archivos)} archivos "
        f"({len(todos_teos)} teoremas públicos, {len(sembradas)} pruebas sembradas, 1 informe MD)."
    )


def main() -> None:
    ap = argparse.ArgumentParser(description="Generador determinista Lean 4 de Fase 5A")
    ap.add_argument("--verificar", action="store_true", help="Verifica byte a byte los archivos generados")
    ap.add_argument(
        "--sin-agregadores",
        action="store_true",
        help="No escribe ni compara los agregadores compartidos de Fase 5 (por defecto cuando existe MotorHibrido)",
    )
    ap.add_argument(
        "--incluir-agregadores",
        action="store_true",
        help="Fuerza la escritura/verificación de los agregadores compartidos de Fase 5 (solo modo 5A aislado)",
    )
    args = ap.parse_args()
    hay_motor_hibrido = (ROOT / "lean" / "LeyesEc" / "Fase5" / "MotorHibrido").exists()
    sin_agr = args.sin_agregadores or (hay_motor_hibrido and not args.incluir_agregadores)
    generar_todo(ROOT, args.verificar, sin_agregadores=sin_agr)


if __name__ == "__main__":
    main()
