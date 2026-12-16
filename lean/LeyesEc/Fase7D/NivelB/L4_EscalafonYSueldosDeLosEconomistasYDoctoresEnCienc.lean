import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDeLosEconomistasYDoctoresEnCienc

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos)
de la **Ley de Escalafón y Sueldos de los Economistas y Doctores en Ciencias Económicas del Ecuador**
(R.O. 266, 02-03-1998; 17/17 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 4 integra la Comisión Nacional de Escalafón con `3` miembros y exige voto favorable
    de al menos `2` de ellos.
  - Art. 5 exige docencia universitaria por un tiempo no inferior a `1` año lectivo completo.
  - Art. 8 fija la primera categoría en `12` SMV generales al 1 de enero, un incremento del `12 %`
    (`1200` bps) por categoría superior y un reconocimiento adicional del `50 %` (`5000` bps) por
    investigación avalada por CONUEP o SENACYT.
  - Disposiciones Transitorias Primera (`01-01-1999`) y Segunda (`30` días constitución,
    `5` días hábiles convocatoria y `30` días primera calificación) se formalizan con sus plazos exactos.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDeLosEconomistasYDoctoresEnCienc

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (17/17 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 17
  , fechaVigenciaDesde := 19980302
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SectorDependenciaArt2 where
  | publico
  | privado
  deriving DecidableEq, Repr, BEq

inductive EntidadFinanciamientoDT1 where
  | autogestionAutonomaDescentralizada
  | gobiernoCentralSinAutogestion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1, Art. 2 y Art. 3
def amparadoEscalafonEconomistasArt2 (_s : SectorDependenciaArt2) (enRelacionDependencia esEconomistaODoctor : Bool) : Bool :=
  enRelacionDependencia && esEconomistaODoctor

def categoriaDeterminadaValidaArt3 (determinadaPorComision conformeReglamento : Bool) : Bool :=
  determinadaPorComision && conformeReglamento

-- Art. 4: Comisión tripartita (3 miembros), mayoría ≥ 2 votos
def totalMiembrosComisionArt4 : Nat := 3
def quorumVotosComisionArt4 : Nat := 2

def resolucionComisionValidaArt4 (votosFavorables : Nat) : Bool :=
  decide (quorumVotosComisionArt4 ≤ votosFavorables && votosFavorables ≤ totalMiembrosComisionArt4)

-- Art. 5 y Art. 6: docencia universitaria mínima 1 año lectivo completo e ininterrumpido
def minAniosDocenciaArt5 : Anios := ⟨1⟩

def computaDocenciaEscalafonArt5 (aniosLectivosIninterrumpidos : Anios) : Bool :=
  decide (aniosLectivosIninterrumpidos.valor ≥ minAniosDocenciaArt5.valor)

def procedePromocionCategoriaArt6 (cumpleRequisitosReglamento : Bool) : Bool :=
  cumpleRequisitosReglamento

-- Art. 7 y Art. 8: 12 SMV base, +12 % (1200 bps) por categoría superior, +50 % (5000 bps) por investigación avalada
def factorSmvPrimeraCategoriaArt8 : Nat := 12
def incrementoCategoriaBpsArt8 : PuntosBase := ⟨1200⟩
def bonoInvestigacionBpsArt8 : PuntosBase := ⟨5000⟩

def sueldoBasicoPrimeraCategoriaArt8 (smvGeneral : Nat) : Nat :=
  smvGeneral * factorSmvPrimeraCategoriaArt8

def sueldoCategoriaBaseArt8 (smvGeneral categoria : Nat) : Nat :=
  let rec aux (base : Nat) : Nat → Nat
    | 0 => base
    | n + 1 =>
      let prev := aux base n
      prev + aplicarPuntosBase prev incrementoCategoriaBpsArt8
  if categoria ≤ 1 then sueldoBasicoPrimeraCategoriaArt8 smvGeneral
  else aux (sueldoBasicoPrimeraCategoriaArt8 smvGeneral) (categoria - 1)

def sueldoConInvestigacionArt8 (sueldoCategoria : Nat) (dedicadoInvestigacion avaladoCONUEPoSENACYT : Bool) : Nat :=
  if dedicadoInvestigacion && avaladoCONUEPoSENACYT then
    sueldoCategoria + aplicarPuntosBase sueldoCategoria bonoInvestigacionBpsArt8
  else sueldoCategoria

def remuneracionTotalIncluyeComplementosArt7 (sueldoMinimoCat asignacionesComplementarias : Nat) : Nat :=
  sueldoMinimoCat + asignacionesComplementarias

-- Art. 9, Art. 10, Art. 11, Art. 12, Art. 13 y Art. 14
def fechaInicioPagoCategoriaArt9 (anioCalificacion : Nat) : FechaCalendario :=
  ⟨anioCalificacion + 1, 1, 1⟩

def derechoPagoEnFechaArt9 (anioCalificacion : Nat) (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe (fechaInicioPagoCategoriaArt9 anioCalificacion) fechaConsulta

def requiereConcursoOposicionArt10 (esLibreNombramientoYRemocion : Bool) : Bool :=
  !esLibreNombramientoYRemocion

def tribunalConcursoValidoArt11 (autoridadNominadora economistaSENDA economistaColegio : Bool) : Bool :=
  autoridadNominadora && economistaSENDA && economistaColegio

def acreditacionProfesionalValidaArt12 (tituloReconocidoEcuador afiliadoColegioProvincial : Bool) : Bool :=
  tituloReconocidoEcuador && afiliadoColegioProvincial

def estabilidadGarantizadaArt13 (enSectorPublicoALaPromulgacion nombramientoOContratoIndefinido : Bool) : Bool :=
  enSectorPublicoALaPromulgacion && nombramientoOContratoIndefinido

def incluyeGastosAdquiridosArt14 (gastosRepresentacion residencia responsabilidad : Nat) : Nat :=
  gastosRepresentacion + residencia + responsabilidad

-- Disposiciones Transitorias
def fechaVigenciaSectorPublicoDT1 : FechaCalendario := ⟨1999, 1, 1⟩

def financiamientoPublicoValidoDT1
    (entidad : EntidadFinanciamientoDT1) (fechaConsulta : FechaCalendario) (cargoAutogestion cargoPresupuestoInstitucional : Bool) : Bool :=
  fechaLe fechaVigenciaSectorPublicoDT1 fechaConsulta &&
  match entidad with
  | .autogestionAutonomaDescentralizada => cargoAutogestion
  | .gobiernoCentralSinAutogestion => cargoPresupuestoInstitucional

def plazoConstitucionComisionDiasDT2 : Dias := ⟨30⟩
def plazoConvocatoriaHabilesDT2 : Dias := ⟨5⟩
def plazoPrimeraCalificacionDiasDT2 : Dias := ⟨30⟩

def cronogramaComisionEnPlazoDT2
    (diasConstitucion diasConvocatoria diasCalificacion : Dias) : Bool :=
  decide (diasConstitucion.valor ≤ plazoConstitucionComisionDiasDT2.valor) &&
  decide (diasConvocatoria.valor ≤ plazoConvocatoriaHabilesDT2.valor) &&
  decide (diasCalificacion.valor ≤ plazoPrimeraCalificacionDiasDT2.valor)

def reglamentoPlazoConstitucionalDT3 (dictadoPorPresidenteDentroPlazoConstitucional : Bool) : Bool :=
  dictadoPorPresidenteDentroPlazoConstitucional

-- ============================================================================
-- 4. Clasificación exhaustiva 17/17
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Establecimiento declarativo del sistema de escalafón para economistas y doctores en Ciencias Económicas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Amparo a profesionales en ciencias económicas bajo relación de dependencia en los sectores público y privado."
    , funcionesAsociadas := ["amparadoEscalafonEconomistasArt2"] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Concepto de categoría escalafonaria y determinación del número de categorías por la Comisión Nacional."
    , funcionesAsociadas := ["categoriaDeterminadaValidaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Integración tripartita de la Comisión Nacional de Escalafón (3 miembros) con mayoría de al menos 2 votos."
    , funcionesAsociadas := ["totalMiembrosComisionArt4", "quorumVotosComisionArt4", "resolucionComisionValidaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Factores de puntuación escalafonaria incluyendo docencia universitaria mínima de 1 año lectivo completo."
    , funcionesAsociadas := ["minAniosDocenciaArt5", "computaDocenciaEscalafonArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Derecho y obligación de calificación para promoción a categorías superiores previo cumplimiento reglamentario."
    , funcionesAsociadas := ["procedePromocionCategoriaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Remuneración mínima de categoría más asignaciones complementarias y beneficios institucionales o patronales."
    , funcionesAsociadas := ["remuneracionTotalIncluyeComplementosArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Sueldo base de 12 SMV, +12 % por categoría superior y +50 % adicional por investigación avalada (CONUEP/SENACYT)."
    , funcionesAsociadas := ["factorSmvPrimeraCategoriaArt8", "incrementoCategoriaBpsArt8", "bonoInvestigacionBpsArt8", "sueldoBasicoPrimeraCategoriaArt8", "sueldoCategoriaBaseArt8", "sueldoConInvestigacionArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Inicio del derecho a remuneración escalafonaria el 1 de enero posterior a la calificación."
    , funcionesAsociadas := ["fechaInicioPagoCategoriaArt9", "derechoPagoEnFechaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Concurso obligatorio de merecimientos y oposición en el sector público, salvo libre nombramiento y remoción."
    , funcionesAsociadas := ["requiereConcursoOposicionArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Integración tripartita del tribunal de concurso (Autoridad Nominadora, economista SENDA y economista del Colegio)."
    , funcionesAsociadas := ["tribunalConcursoValidoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Acreditación documental del título universitario reconocido y afiliación a un colegio profesional provincial."
    , funcionesAsociadas := ["acreditacionProfesionalValidaArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Estabilidad laboral en el sector público para profesionales con nombramiento o contrato indefinido vigente."
    , funcionesAsociadas := ["estabilidadGarantizadaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Inclusión de gastos de representación, residencia y responsabilidad como derechos adquiridos en el escalafón."
    , funcionesAsociadas := ["incluyeGastosAdquiridosArt14"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Vigencia en el sector público desde el 1 de enero de 1999 con cargo a autogestión o presupuestos institucionales."
    , funcionesAsociadas := ["fechaVigenciaSectorPublicoDT1", "financiamientoPublicoValidoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazos de 30 días para constituir Comisión, 5 días hábiles para convocar y 30 días para primera calificación."
    , funcionesAsociadas := ["plazoConstitucionComisionDiasDT2", "plazoConvocatoriaHabilesDT2", "plazoPrimeraCalificacionDiasDT2", "cronogramaComisionEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Mandato al Presidente de la República para dictar el Reglamento dentro del plazo constitucional."
    , funcionesAsociadas := ["reglamentoPlazoConstitucionalDT3"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_sin_aval_no_hay_bono_investigacion_art8 :
    ∀ (s : Nat) (ded : Bool),
      sueldoConInvestigacionArt8 s ded false = s := by
  intro s ded
  unfold sueldoConInvestigacionArt8
  simp

theorem thm_sin_afiliacion_no_acredita_art12 :
    ∀ (tit : Bool),
      acreditacionProfesionalValidaArt12 tit false = false := by
  intro tit
  unfold acreditacionProfesionalValidaArt12
  simp

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    amparadoEscalafonEconomistasArt2 .publico true true = true ∧
    categoriaDeterminadaValidaArt3 true true = true ∧
    -- Art. 4 fronteras 1/2/3/4 votos
    resolucionComisionValidaArt4 1 = false ∧
    resolucionComisionValidaArt4 2 = true ∧
    resolucionComisionValidaArt4 3 = true ∧
    resolucionComisionValidaArt4 4 = false ∧
    -- Art. 5 frontera 0/1/2 años docencia
    computaDocenciaEscalafonArt5 ⟨0⟩ = false ∧
    computaDocenciaEscalafonArt5 ⟨1⟩ = true ∧
    computaDocenciaEscalafonArt5 ⟨2⟩ = true ∧
    -- Art. 6 - 8 (12 SMV, +12 % = 1200 bps, +50 % = 5000 bps)
    procedePromocionCategoriaArt6 true = true ∧
    sueldoBasicoPrimeraCategoriaArt8 1000 = 12000 ∧
    sueldoCategoriaBaseArt8 1000 1 = 12000 ∧
    sueldoCategoriaBaseArt8 1000 2 = 13440 ∧
    sueldoConInvestigacionArt8 12000 true true = 18000 ∧
    remuneracionTotalIncluyeComplementosArt7 12000 800 = 12800 ∧
    -- Art. 9 - 14
    derechoPagoEnFechaArt9 1998 ⟨1998, 12, 31⟩ = false ∧
    derechoPagoEnFechaArt9 1998 ⟨1999, 1, 1⟩ = true ∧
    requiereConcursoOposicionArt10 false = true ∧
    tribunalConcursoValidoArt11 true true true = true ∧
    acreditacionProfesionalValidaArt12 true true = true ∧
    estabilidadGarantizadaArt13 true true = true ∧
    incluyeGastosAdquiridosArt14 100 200 300 = 600 ∧
    -- Disposiciones Transitorias fronteras 1999-01-01, 29/30/31 días, 4/5/6 días, 29/30/31 días
    financiamientoPublicoValidoDT1 .autogestionAutonomaDescentralizada ⟨1998, 12, 31⟩ true false = false ∧
    financiamientoPublicoValidoDT1 .autogestionAutonomaDescentralizada ⟨1999, 1, 1⟩ true false = true ∧
    cronogramaComisionEnPlazoDT2 ⟨29⟩ ⟨5⟩ ⟨30⟩ = true ∧
    cronogramaComisionEnPlazoDT2 ⟨30⟩ ⟨5⟩ ⟨30⟩ = true ∧
    cronogramaComisionEnPlazoDT2 ⟨31⟩ ⟨5⟩ ⟨30⟩ = false ∧
    cronogramaComisionEnPlazoDT2 ⟨30⟩ ⟨4⟩ ⟨30⟩ = true ∧
    cronogramaComisionEnPlazoDT2 ⟨30⟩ ⟨6⟩ ⟨30⟩ = false ∧
    cronogramaComisionEnPlazoDT2 ⟨30⟩ ⟨5⟩ ⟨29⟩ = true ∧
    cronogramaComisionEnPlazoDT2 ⟨30⟩ ⟨5⟩ ⟨31⟩ = false ∧
    reglamentoPlazoConstitucionalDT3 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDeLosEconomistasYDoctoresEnCienc
