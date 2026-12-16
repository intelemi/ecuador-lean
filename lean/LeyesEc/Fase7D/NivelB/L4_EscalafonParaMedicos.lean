import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EscalafonParaMedicos

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos,
sin evaluación nativa) de la **Ley de Escalafón para Médicos**
(R.O. No. 984, 22-07-1992; 20/20 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 4 establece categorías Médico Residente `1..5` y Médico Tratante / función administrativa `1..15`.
  - Art. 5 fija promoción cada `1` año para residentes y cada `2` años para tratantes/administrativos.
  - Art. 7 fija la tabla completa de `20` factores escalafonarios (`0.96` a `2.85`, representados como
    centésimas exactas `96` a `285`, con `8` HD para residentes y `4` HD para tratantes).
  - Art. 10 y Art. 11 se encuentran derogados en el corpus (`estado = "derogado"` -> `.no_operativa`).
  - Art. 12 fija bonificación geográfica: `10 %` (`1000` bps) Guayas/Pichincha rural, `25 %` (`2500` bps)
    demás provincias rurales de Sierra/Costa, `50 %` (`5000` bps) cantones orientales y `100 %` (`10000` bps)
    Galápagos y parroquias rurales orientales.
  - Art. 14 fija escala de bonificación académica por puntaje `1..30` (`15 %`, `20 %`, `25 %`, `30 %`, `40 %`).
  - Art. 14-innum-1 fija bonificación mensual de `4` SMV y bonificaciones en febrero (mes `2`) y mayo (mes `5`).
  - Art. 15 integra la Comisión Nacional de Escalafón con `5` miembros y duración de `2` años.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EscalafonParaMedicos

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (20/20 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-escalafon-para-medicos"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 20
  , fechaVigenciaDesde := 19920722
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "art-7"
  , "art-8"
  , "art-9"
  , "art-10"
  , "art-11"
  , "art-12"
  , "art-13"
  , "art-14"
  , "art-14-innum-1"
  , "art-15"
  , "art-16"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive AreaMedicaArt2 where
  | administracion
  | prevencion
  | curacion
  | recuperacion
  | rehabilitacion
  | promocionSalud
  deriving DecidableEq, Repr, BEq

inductive TipoCategoriaEscalafonArt4 where
  | residente (nivel : Nat)
  | tratanteOAdministrativo (nivel : Nat)
  deriving DecidableEq, Repr, BEq

inductive ZonaBonificacionGeograficaArt12 where
  | guayasPichinchaRural
  | treceProvinciasRurales
  | cantonesOrientales
  | galapagosORuralesOrientales
  | otraZonaSinBonificacion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt6VariablesAscenso : FormalisationBoundary :=
  { unidadId := "art-6"
  , conceptoIndeterminado := "Ponderación reglamentaria de formación científica, experiencia, investigación, funciones y capacidad"
  , motivoAbstencion :=
      "Los parámetros cuantitativos de calificación de las cinco variables de ascenso remiten al Reglamento respectivo."
  , autoridadInterprete := "Comisión Nacional de Escalafón y Reglamento de la Ley"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def amparaEjercicioDependenciaArt1 (ejerceLegalmenteEnDependencia : Bool) : Bool :=
  ejerceLegalmenteEnDependencia

def esAreaMedicaReconocidaArt2 (a : AreaMedicaArt2) : Bool :=
  match a with
  | .administracion | .prevencion | .curacion | .recuperacion | .rehabilitacion | .promocionSalud => true

def tituloMedicoReconocidoArt3 (tituloLegalizadoORevalidado : Bool) : Bool :=
  tituloLegalizadoORevalidado

-- Art. 4 (Residente 1..5, Tratante/Admin 1..15)
def maxNivelResidenteArt4 : Nat := 5
def maxNivelTratanteArt4 : Nat := 15

def categoriaEscalafonValidaArt4 (c : TipoCategoriaEscalafonArt4) : Bool :=
  match c with
  | .residente n => decide (1 ≤ n && n ≤ maxNivelResidenteArt4)
  | .tratanteOAdministrativo n => decide (1 ≤ n && n ≤ maxNivelTratanteArt4)

-- Art. 5 (promoción cada 1 año residente, 2 años tratante)
def periodoPromocionResidenteAniosArt5 : Anios := ⟨1⟩
def periodoPromocionTratanteAniosArt5 : Anios := ⟨2⟩

def cumpleTiempoPromocionArt5 (esResidente : Bool) (aniosEnCategoria : Anios) : Bool :=
  if esResidente then decide (aniosEnCategoria.valor ≥ periodoPromocionResidenteAniosArt5.valor)
  else decide (aniosEnCategoria.valor ≥ periodoPromocionTratanteAniosArt5.valor)

def cumpleVariablesAscensoArt6
    (formacion experiencia investigacion funciones capacidad : Bool) : Bool :=
  formacion && experiencia && investigacion && funciones && capacidad

-- Art. 7 (dedicación 8 HD residente, 4 HD tratante; factores en centésimas exactas)
def dedicacionResidenteHDArt7 : Horas := ⟨8⟩
def dedicacionTratanteHDArt7 : Horas := ⟨4⟩

def factoresResidenteCentesimasArt7 : List Nat := [96, 97, 99, 101, 102]
def factoresTratanteCentesimasArt7 : List Nat :=
  [206, 212, 217, 223, 229, 234, 240, 246, 251, 257, 262, 268, 274, 279, 285]

def factorEscalafonCentesimasArt7 (c : TipoCategoriaEscalafonArt4) : Option Nat :=
  match c with
  | .residente n =>
      if n == 0 then none else factoresResidenteCentesimasArt7[n - 1]?
  | .tratanteOAdministrativo n =>
      if n == 0 then none else factoresTratanteCentesimasArt7[n - 1]?

def dedicacionHorariaDiariaArt7 (c : TipoCategoriaEscalafonArt4) : Horas :=
  match c with
  | .residente _ => dedicacionResidenteHDArt7
  | .tratanteOAdministrativo _ => dedicacionTratanteHDArt7

def promocionHastaUltimaCategoriaArt8 (areaReconocida cumpleReglamento : Bool) : Bool :=
  areaReconocida && cumpleReglamento

def sueldoNoInferiorALeyArt9 (sueldoPercibidoCentavos sueldoEscalafonCentavos : CentavosUSD) : Bool :=
  decide (sueldoPercibidoCentavos.valor ≥ sueldoEscalafonCentavos.valor)

-- Art. 12 (bonificación geográfica: 10%, 25%, 50%, 100%)
def bpsBonificacionGeograficaArt12 (z : ZonaBonificacionGeograficaArt12) : PuntosBase :=
  match z with
  | .guayasPichinchaRural => ⟨1000⟩
  | .treceProvinciasRurales => ⟨2500⟩
  | .cantonesOrientales => ⟨5000⟩
  | .galapagosORuralesOrientales => ⟨10000⟩
  | .otraZonaSinBonificacion => ⟨0⟩

def bonificacionGeograficaCentavosArt12
    (sueldoCategoriaCentavos : CentavosUSD) (z : ZonaBonificacionGeograficaArt12) : CentavosUSD :=
  ⟨aplicarPuntosBase sueldoCategoriaCentavos.valor (bpsBonificacionGeograficaArt12 z)⟩

def subsidioAntiguedadValidoArt13
    (subsidioPagadoCentavos pisoLeyRemuneracionesCentavos : CentavosUSD) : Bool :=
  decide (subsidioPagadoCentavos.valor ≥ pisoLeyRemuneracionesCentavos.valor)

-- Art. 14 (escala puntaje académico: 1..10->15%, 11..15->20%, 16..20->25%, 21..25->30%, 26..30->40%)
def limiteTramo1Art14 : Nat := 10
def limiteTramo2Art14 : Nat := 15
def limiteTramo3Art14 : Nat := 20
def limiteTramo4Art14 : Nat := 25
def limiteTramo5Art14 : Nat := 30

def bpsBonificacionAcademicaArt14 (puntaje : Nat) : PuntosBase :=
  if puntaje == 0 then ⟨0⟩
  else if puntaje ≤ limiteTramo1Art14 then ⟨1500⟩
  else if puntaje ≤ limiteTramo2Art14 then ⟨2000⟩
  else if puntaje ≤ limiteTramo3Art14 then ⟨2500⟩
  else if puntaje ≤ limiteTramo4Art14 then ⟨3000⟩
  else ⟨4000⟩

def puntajeEnEscalaArt14 (puntaje : Nat) : Bool :=
  decide (1 ≤ puntaje && puntaje ≤ limiteTramo5Art14)

def bonificacionAcademicaCentavosArt14
    (salarioBasicoCentavos : CentavosUSD) (puntaje : Nat) : CentavosUSD :=
  if puntajeEnEscalaArt14 puntaje then
    ⟨aplicarPuntosBase salarioBasicoCentavos.valor (bpsBonificacionAcademicaArt14 puntaje)⟩
  else ⟨0⟩

-- Art. 14-innum-1 (4 SMV mensual; febrero mes 2 y mayo mes 5)
def factorSMVBonificacionMensualArt14Innum1 : Nat := 4
def mesDiaDelMedicoArt14Innum1 : Meses := ⟨2⟩
def mesDiaMundialSaludArt14Innum1 : Meses := ⟨5⟩

def bonificacionMensualSMVCentavosArt14Innum1 (smvCentavos : CentavosUSD) : CentavosUSD :=
  ⟨smvCentavos.valor * factorSMVBonificacionMensualArt14Innum1⟩

def tieneBonificacionAnualMesArt14Innum1 (mes : Meses) : Bool :=
  decide (mes.valor = mesDiaDelMedicoArt14Innum1.valor) ||
  decide (mes.valor = mesDiaMundialSaludArt14Innum1.valor)

-- Art. 15 (Comisión 5 miembros, 2 años)
def miembrosComisionEscalafonArt15 : Nat := 5
def duracionComisionAniosArt15 : Anios := ⟨2⟩

def comisionMedicaValidaArt15 (miembros : Nat) (aniosDuracion : Anios) : Bool :=
  decide (miembros = miembrosComisionEscalafonArt15) &&
  decide (aniosDuracion.valor = duracionComisionAniosArt15.valor)

def sujecionEntidadesNoSaludArt16 (esEntidadPublicaOFinalidadSocial : Bool) : Bool :=
  esEntidadPublicaOFinalidadSocial

-- Disposiciones
def presupuestaAscensosDesde1993DT1 (anioFiscal : Nat) (partidaAsignada : Bool) : Bool :=
  decide (anioFiscal ≥ 1993) && partidaAsignada

def reglamentoEnPlazoConstitucionalDT2 (expedidoPorPresidente : Bool) : Bool :=
  expedidoPorPresidente

def aplicacionVigenteDesde1993DFU (publicadaEnRO : Bool) (fechaActual : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe ⟨1993, 1, 1⟩ fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 20/20
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Establecimiento del Sistema de Escalafón para médicos en relación de dependencia pública o privada."
    , funcionesAsociadas := ["amparaEjercicioDependenciaArt1"] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Reconocimiento de 6 áreas médicas: administración, prevención, curación, recuperación, rehabilitación y promoción."
    , funcionesAsociadas := ["esAreaMedicaReconocidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Reconocimiento de títulos de Doctor en Medicina/Cirugía y de especialistas/subespecialistas."
    , funcionesAsociadas := ["tituloMedicoReconocidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Categorías escalafonarias: Médico Residente 1 a 5 y Médico Tratante/Administrativo 1 a 15 (lit. c suprimido)."
    , funcionesAsociadas := ["categoriaEscalafonValidaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Asignación inicial en categoría 1 y promoción cada año para residentes y cada 2 años para tratantes."
    , funcionesAsociadas := ["cumpleTiempoPromocionArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_mixta
    , resumen := "Cinco requisitos de ascenso de categoría sujetos a desarrollo reglamentario."
    , funcionesAsociadas := ["cumpleVariablesAscensoArt6", "fronteraArt6VariablesAscenso"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Tabla de dedicación horaria (8 HD / 4 HD) y factores escalafonarios de 0,96 a 2,85."
    , funcionesAsociadas := ["factorEscalafonCentesimasArt7", "dedicacionHorariaDiariaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Promoción hasta la última categoría en todas las áreas médicas reconocidas."
    , funcionesAsociadas := ["promocionHastaUltimaCategoriaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Garantía de sueldo mínimo escalafonario más asignaciones y bonificaciones complementarias."
    , funcionesAsociadas := ["sueldoNoInferiorALeyArt9"] }
  , { unidadId := "art-10", categoria := .no_operativa, resumen := "Artículo derogado.", funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .no_operativa, resumen := "Artículo derogado.", funcionesAsociadas := [] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Escala de bonificaciones geográficas del 10 %, 25 %, 50 % y 100 % según provincia y ruralidad."
    , funcionesAsociadas := ["bonificacionGeograficaCentavosArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Piso mínimo legal para el pago del subsidio por antigüedad."
    , funcionesAsociadas := ["subsidioAntiguedadValidoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Escala de bonificación por títulos y méritos académicos (15 % a 40 % según puntaje 1–30)."
    , funcionesAsociadas := ["bonificacionAcademicaCentavosArt14"] }
  , { unidadId := "art-14-innum-1"
    , categoria := .regla_determinista
    , resumen := "Bonificación mensual equivalente a 4 SMV y bonificaciones anuales en febrero (Día del Médico) y mayo (Día Mundial de la Salud)."
    , funcionesAsociadas := ["bonificacionMensualSMVCentavosArt14Innum1", "tieneBonificacionAnualMesArt14Innum1"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Comisión Nacional de Escalafón en Quito integrada por 5 miembros con período de 2 años."
    , funcionesAsociadas := ["comisionMedicaValidaArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Sujeción al escalafón de médicos en entidades públicas o privadas con finalidad social no sanitarias."
    , funcionesAsociadas := ["sujecionEntidadesNoSaludArt16"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Previsión presupuestaria obligatoria de partidas para ascensos desde el ejercicio fiscal 1993."
    , funcionesAsociadas := ["presupuestaAscensosDesde1993DT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Expedición del Reglamento por el Presidente de la República en el plazo constitucional."
    , funcionesAsociadas := ["reglamentoEnPlazoConstitucionalDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde publicación en R.O. y aplicación desde el 1 de enero de 1993."
    , funcionesAsociadas := ["aplicacionVigenteDesde1993DFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_toda_categoria_valida_tiene_factor_art7 :
    ∀ (c : TipoCategoriaEscalafonArt4),
      categoriaEscalafonValidaArt4 c = true → (factorEscalafonCentesimasArt7 c).isSome = true := by
  intro c hc
  cases c with
  | residente n =>
      unfold categoriaEscalafonValidaArt4 maxNivelResidenteArt4 at hc
      simp at hc
      rcases hc with ⟨h1, h5⟩
      have hcases : n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 := by omega
      rcases hcases with rfl | rfl | rfl | rfl | rfl <;> rfl
  | tratanteOAdministrativo n =>
      unfold categoriaEscalafonValidaArt4 maxNivelTratanteArt4 at hc
      simp at hc
      rcases hc with ⟨h1, h15⟩
      have hcases :
          n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 ∨ n = 7 ∨ n = 8 ∨
          n = 9 ∨ n = 10 ∨ n = 11 ∨ n = 12 ∨ n = 13 ∨ n = 14 ∨ n = 15 := by omega
      rcases hcases with
        rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
        rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    amparaEjercicioDependenciaArt1 true = true ∧
    esAreaMedicaReconocidaArt2 .prevencion = true ∧
    tituloMedicoReconocidoArt3 true = true ∧
    -- Art. 4: fronteras 0/1/5/6 y 0/1/15/16
    categoriaEscalafonValidaArt4 (.residente 0) = false ∧
    categoriaEscalafonValidaArt4 (.residente 1) = true ∧
    categoriaEscalafonValidaArt4 (.residente 5) = true ∧
    categoriaEscalafonValidaArt4 (.residente 6) = false ∧
    categoriaEscalafonValidaArt4 (.tratanteOAdministrativo 0) = false ∧
    categoriaEscalafonValidaArt4 (.tratanteOAdministrativo 1) = true ∧
    categoriaEscalafonValidaArt4 (.tratanteOAdministrativo 15) = true ∧
    categoriaEscalafonValidaArt4 (.tratanteOAdministrativo 16) = false ∧
    -- Art. 5: fronteras 0/1/2 años
    cumpleTiempoPromocionArt5 true ⟨0⟩ = false ∧
    cumpleTiempoPromocionArt5 true ⟨1⟩ = true ∧
    cumpleTiempoPromocionArt5 false ⟨1⟩ = false ∧
    cumpleTiempoPromocionArt5 false ⟨2⟩ = true ∧
    cumpleVariablesAscensoArt6 true true true true true = true ∧
    -- Art. 7: todos los 20 factores de la tabla y dedicaciones 8 HD / 4 HD
    factorEscalafonCentesimasArt7 (.residente 1) = some 96 ∧
    factorEscalafonCentesimasArt7 (.residente 2) = some 97 ∧
    factorEscalafonCentesimasArt7 (.residente 3) = some 99 ∧
    factorEscalafonCentesimasArt7 (.residente 4) = some 101 ∧
    factorEscalafonCentesimasArt7 (.residente 5) = some 102 ∧
    factorEscalafonCentesimasArt7 (.tratanteOAdministrativo 1) = some 206 ∧
    factorEscalafonCentesimasArt7 (.tratanteOAdministrativo 2) = some 212 ∧
    factorEscalafonCentesimasArt7 (.tratanteOAdministrativo 3) = some 217 ∧
    factorEscalafonCentesimasArt7 (.tratanteOAdministrativo 4) = some 223 ∧
    factorEscalafonCentesimasArt7 (.tratanteOAdministrativo 5) = some 229 ∧
    factorEscalafonCentesimasArt7 (.tratanteOAdministrativo 6) = some 234 ∧
    factorEscalafonCentesimasArt7 (.tratanteOAdministrativo 7) = some 240 ∧
    factorEscalafonCentesimasArt7 (.tratanteOAdministrativo 8) = some 246 ∧
    factorEscalafonCentesimasArt7 (.tratanteOAdministrativo 9) = some 251 ∧
    factorEscalafonCentesimasArt7 (.tratanteOAdministrativo 10) = some 257 ∧
    factorEscalafonCentesimasArt7 (.tratanteOAdministrativo 11) = some 262 ∧
    factorEscalafonCentesimasArt7 (.tratanteOAdministrativo 12) = some 268 ∧
    factorEscalafonCentesimasArt7 (.tratanteOAdministrativo 13) = some 274 ∧
    factorEscalafonCentesimasArt7 (.tratanteOAdministrativo 14) = some 279 ∧
    factorEscalafonCentesimasArt7 (.tratanteOAdministrativo 15) = some 285 ∧
    dedicacionHorariaDiariaArt7 (.residente 1) = ⟨8⟩ ∧
    dedicacionHorariaDiariaArt7 (.tratanteOAdministrativo 1) = ⟨4⟩ ∧
    promocionHastaUltimaCategoriaArt8 true true = true ∧
    sueldoNoInferiorALeyArt9 ⟨1000⟩ ⟨1000⟩ = true := by
  decide

example :
    -- Art. 12: 10/25/50/100 %
    bonificacionGeograficaCentavosArt12 ⟨10000⟩ .guayasPichinchaRural = ⟨1000⟩ ∧
    bonificacionGeograficaCentavosArt12 ⟨10000⟩ .treceProvinciasRurales = ⟨2500⟩ ∧
    bonificacionGeograficaCentavosArt12 ⟨10000⟩ .cantonesOrientales = ⟨5000⟩ ∧
    bonificacionGeograficaCentavosArt12 ⟨10000⟩ .galapagosORuralesOrientales = ⟨10000⟩ ∧
    subsidioAntiguedadValidoArt13 ⟨500⟩ ⟨500⟩ = true ∧
    -- Art. 14: fronteras 0/1/10/11/15/16/20/21/25/26/30/31
    bonificacionAcademicaCentavosArt14 ⟨10000⟩ 0 = ⟨0⟩ ∧
    bonificacionAcademicaCentavosArt14 ⟨10000⟩ 1 = ⟨1500⟩ ∧
    bonificacionAcademicaCentavosArt14 ⟨10000⟩ 10 = ⟨1500⟩ ∧
    bonificacionAcademicaCentavosArt14 ⟨10000⟩ 11 = ⟨2000⟩ ∧
    bonificacionAcademicaCentavosArt14 ⟨10000⟩ 15 = ⟨2000⟩ ∧
    bonificacionAcademicaCentavosArt14 ⟨10000⟩ 16 = ⟨2500⟩ ∧
    bonificacionAcademicaCentavosArt14 ⟨10000⟩ 20 = ⟨2500⟩ ∧
    bonificacionAcademicaCentavosArt14 ⟨10000⟩ 21 = ⟨3000⟩ ∧
    bonificacionAcademicaCentavosArt14 ⟨10000⟩ 25 = ⟨3000⟩ ∧
    bonificacionAcademicaCentavosArt14 ⟨10000⟩ 26 = ⟨4000⟩ ∧
    bonificacionAcademicaCentavosArt14 ⟨10000⟩ 30 = ⟨4000⟩ ∧
    bonificacionAcademicaCentavosArt14 ⟨10000⟩ 31 = ⟨0⟩ ∧
    -- Art. 14-innum-1 y Art. 15: fronteras 4 SMV, meses 1/2/3 y 4/5/6, miembros 4/5/6, años 1/2/3
    bonificacionMensualSMVCentavosArt14Innum1 ⟨100⟩ = ⟨400⟩ ∧
    tieneBonificacionAnualMesArt14Innum1 ⟨1⟩ = false ∧
    tieneBonificacionAnualMesArt14Innum1 ⟨2⟩ = true ∧
    tieneBonificacionAnualMesArt14Innum1 ⟨3⟩ = false ∧
    tieneBonificacionAnualMesArt14Innum1 ⟨4⟩ = false ∧
    tieneBonificacionAnualMesArt14Innum1 ⟨5⟩ = true ∧
    tieneBonificacionAnualMesArt14Innum1 ⟨6⟩ = false ∧
    comisionMedicaValidaArt15 4 ⟨2⟩ = false ∧
    comisionMedicaValidaArt15 5 ⟨2⟩ = true ∧
    comisionMedicaValidaArt15 6 ⟨2⟩ = false ∧
    comisionMedicaValidaArt15 5 ⟨1⟩ = false ∧
    comisionMedicaValidaArt15 5 ⟨3⟩ = false ∧
    sujecionEntidadesNoSaludArt16 true = true ∧
    -- Disposiciones: frontera 1992/1993/1994
    presupuestaAscensosDesde1993DT1 1992 true = false ∧
    presupuestaAscensosDesde1993DT1 1993 true = true ∧
    presupuestaAscensosDesde1993DT1 1994 true = true ∧
    reglamentoEnPlazoConstitucionalDT2 true = true ∧
    aplicacionVigenteDesde1993DFU true ⟨1992, 12, 31⟩ = false ∧
    aplicacionVigenteDesde1993DFU true ⟨1993, 1, 1⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EscalafonParaMedicos
