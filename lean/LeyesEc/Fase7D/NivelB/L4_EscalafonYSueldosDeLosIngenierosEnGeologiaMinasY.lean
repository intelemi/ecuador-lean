import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDeLosIngenierosEnGeologiaMinasY

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos)
de la **Ley de Escalafón y Sueldos de los Ingenieros en Geología, Minas y Petróleos**
(R.O. 143, 02-09-1997; 18/18 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 4 exige el voto favorable de al menos `2` de los `3` miembros de la Comisión Nacional
    de Escalafón para adoptar resoluciones.
  - Art. 8 fija el sueldo básico profesional de la primera categoría en `12` salarios mínimos
    vitales generales al 1 de enero, incrementado en `12 %` (`1200` bps) sobre la categoría
    inmediata anterior por cada ascenso.
  - Disposiciones Transitorias fijan vigencia de beneficios desde `01-01-1998`, constitución de
    la Comisión en `30` días, convocatoria en `5` días hábiles, calificación hasta `15-12-1997`,
    y reglamento en `90` días.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDeLosIngenierosEnGeologiaMinasY

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (18/18 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-escalafon-y-sueldos-de-los-ingenieros-en-geologia-minas-y"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 18
  , fechaVigenciaDesde := 19970902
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SectorLaboralArt2 where
  | publico
  | privado
  deriving DecidableEq, Repr, BEq

inductive FactorCalificacionArt5 where
  | experienciaProfesional
  | titulosAcademicos
  | funcionesDireccionPorConcurso
  | aportacionesTeoricasEInventos
  | cursosCapacitacion
  | dignidadesClasistas
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1, Art. 2 y Art. 3
def amparadoEnEscalafonArt2 (_s : SectorLaboralArt2) (esIngenieroGeologiaMinasPetroleos : Bool) : Bool :=
  esIngenieroGeologiaMinasPetroleos

def categoriaEscalafonariaValidaArt3 (determinadaPorComision conformeEstudiosYReglamento : Bool) : Bool :=
  determinadaPorComision && conformeEstudiosYReglamento

-- Art. 4: 3 integrantes, mínimo 2 votos favorables
def totalMiembrosComisionArt4 : Nat := 3
def quorumVotosComisionArt4 : Nat := 2

def resolucionComisionValidaArt4 (votosFavorables : Nat) : Bool :=
  decide (quorumVotosComisionArt4 ≤ votosFavorables && votosFavorables ≤ totalMiembrosComisionArt4)

-- Art. 5 y Art. 6
def factorPuntuacionValidoArt5 (_f : FactorCalificacionArt5) (documentadoConformeReglamento : Bool) : Bool :=
  documentadoConformeReglamento

def procedePromocionCategoriaArt6 (cumpleRequisitosReglamento calificadoPorComision : Bool) : Bool :=
  cumpleRequisitosReglamento && calificadoPorComision

-- Art. 7 y Art. 8: 12 SMV primera categoría, +12 % (1200 bps) por categoría superior
def factorSmvPrimeraCategoriaArt8 : Nat := 12
def incrementoPorCategoriaBpsArt8 : PuntosBase := ⟨1200⟩

def sueldoBasicoPrimeraCategoriaArt8 (smvGeneral : Nat) : Nat :=
  smvGeneral * factorSmvPrimeraCategoriaArt8

def sueldoCategoriaArt8 (smvGeneral : Nat) (categoria : Nat) : Nat :=
  let rec aux (base : Nat) : Nat → Nat
    | 0 => base
    | n + 1 =>
      let prev := aux base n
      prev + aplicarPuntosBase prev incrementoPorCategoriaBpsArt8
  if categoria ≤ 1 then sueldoBasicoPrimeraCategoriaArt8 smvGeneral
  else aux (sueldoBasicoPrimeraCategoriaArt8 smvGeneral) (categoria - 1)

def remuneracionTotalIncluyeComplementosArt7 (sueldoCat asignacionesComplementarias : Nat) : Nat :=
  sueldoCat + asignacionesComplementarias

-- Art. 9 y Art. 10
def requiereConcursoOposicionArt9 (esLibreNombramientoYRemocion : Bool) : Bool :=
  !esLibreNombramientoYRemocion

def tribunalConcursoValidoArt10
    (autoridadNominadora ingenieroSENDA ingenieroColegio : Bool) : Bool :=
  autoridadNominadora && ingenieroSENDA && ingenieroColegio

-- Art. 11, Art. 12 y Art. 13
def fechaInicioPagoCategoriaArt11 (anioCalificacion : Nat) : FechaCalendario :=
  ⟨anioCalificacion + 1, 1, 1⟩

def derechoPagoEnFechaArt11 (anioCalificacion : Nat) (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe (fechaInicioPagoCategoriaArt11 anioCalificacion) fechaConsulta

def tituloAcreditadoValidoArt12 (universidadReconocidaEcuador documentadoSegunReglamento : Bool) : Bool :=
  universidadReconocidaEcuador && documentadoSegunReglamento

def estabilidadGarantizadaArt13 (enSectorPublicoALaPromulgacion nombramientoOContratoIndefinido : Bool) : Bool :=
  enSectorPublicoALaPromulgacion && nombramientoOContratoIndefinido

-- Disposiciones Transitorias y Final
def fechaVigenciaBeneficiosDT1 : FechaCalendario := ⟨1998, 1, 1⟩

def beneficiosVigentesDT1 (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaBeneficiosDT1 fechaConsulta

def plazoConstitucionComisionDiasDT2 : Dias := ⟨30⟩
def plazoConvocatoriaHabilesDT2 : Dias := ⟨5⟩
def fechaLimitePrimeraCalificacionDT2 : FechaCalendario := ⟨1997, 12, 15⟩

def constitucionYConvocatoriaEnPlazoDT2
    (diasConstitucion diasHabilesConvocatoria : Dias) (fechaCalif : FechaCalendario) : Bool :=
  decide (diasConstitucion.valor ≤ plazoConstitucionComisionDiasDT2.valor) &&
  decide (diasHabilesConvocatoria.valor ≤ plazoConvocatoriaHabilesDT2.valor) &&
  fechaLe fechaCalif fechaLimitePrimeraCalificacionDT2

def delegadoSuplentePichinchaValidoDT3 (colegioNacionalConstituido delegadoDePichincha : Bool) : Bool :=
  !colegioNacionalConstituido && delegadoDePichincha

def plazoReglamentoDiasDT4 : Dias := ⟨90⟩

def reglamentoEnPlazoDT4 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoDiasDT4.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaConsulta fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 18/18
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Establecimiento declarativo y finalidades del Sistema de Escalafón para ingenieros en geología, minas y petróleos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito de aplicación sobre ingenieros en geología, minas y petróleos en los sectores público y privado."
    , funcionesAsociadas := ["amparadoEnEscalafonArt2"] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Concepto de categoría escalafonaria y competencia de la Comisión Nacional para fijar el número de categorías."
    , funcionesAsociadas := ["categoriaEscalafonariaValidaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Integración tripartita de la Comisión Nacional de Escalafón (3 miembros) con mayoría de al menos 2 votos."
    , funcionesAsociadas := ["totalMiembrosComisionArt4", "quorumVotosComisionArt4", "resolucionComisionValidaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Seis factores de puntuación para ubicación escalafonaria: experiencia, títulos, dirección, inventos, cursos y dignidades."
    , funcionesAsociadas := ["factorPuntuacionValidoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Derecho a calificación para promoción a categorías superiores previo cumplimiento reglamentario."
    , funcionesAsociadas := ["procedePromocionCategoriaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Derecho a percibir el sueldo básico profesional de categoría más asignaciones complementarias y beneficios."
    , funcionesAsociadas := ["remuneracionTotalIncluyeComplementosArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Sueldo básico de primera categoría de 12 SMV generales e incremento del 12 % por cada categoría superior."
    , funcionesAsociadas := ["factorSmvPrimeraCategoriaArt8", "incrementoPorCategoriaBpsArt8", "sueldoBasicoPrimeraCategoriaArt8", "sueldoCategoriaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_derrotable
    , resumen := "Llenado obligatorio de vacantes públicas por concurso de merecimientos y oposición, salvo libre nombramiento y remoción."
    , funcionesAsociadas := ["requiereConcursoOposicionArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Integración tripartita del Tribunal de Concurso (Autoridad Nominadora, ingeniero SENDA e ingeniero del Colegio)."
    , funcionesAsociadas := ["tribunalConcursoValidoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Inicio del derecho a remuneración de categoría el 1 de enero del año posterior a la calificación."
    , funcionesAsociadas := ["fechaInicioPagoCategoriaArt11", "derechoPagoEnFechaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Acreditación documentada mediante título universitario o politécnico nacional o revalidado."
    , funcionesAsociadas := ["tituloAcreditadoValidoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Garantía de estabilidad laboral en el sector público para profesionales con nombramiento o contrato indefinido vigente."
    , funcionesAsociadas := ["estabilidadGarantizadaArt13"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Inicio de vigencia económica de los beneficios el 1 de enero de 1998."
    , funcionesAsociadas := ["fechaVigenciaBeneficiosDT1", "beneficiosVigentesDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Constitución de la Comisión en 30 días, convocatoria en 5 días hábiles y calificación hasta el 15 de diciembre de 1997."
    , funcionesAsociadas := ["plazoConstitucionComisionDiasDT2", "plazoConvocatoriaHabilesDT2", "fechaLimitePrimeraCalificacionDT2", "constitucionYConvocatoriaEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Designación transitoria del delegado gremial por el Colegio de Pichincha hasta constituirse el Colegio Nacional."
    , funcionesAsociadas := ["delegadoSuplentePichinchaValidoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que el Presidente de la República dicte el Reglamento."
    , funcionesAsociadas := ["plazoReglamentoDiasDT4", "reglamentoEnPlazoDT4"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_voto_unico_insuficiente_art4 :
    resolucionComisionValidaArt4 1 = false := by
  rfl

theorem thm_libre_remocion_exenta_concurso_art9 :
    requiereConcursoOposicionArt9 true = false := by
  rfl

theorem thm_sueldo_categoria_no_decrece_art8 :
    ∀ (smv cat : Nat),
      sueldoCategoriaArt8 smv cat ≤ sueldoCategoriaArt8 smv (cat + 1) := by
  intro smv cat
  unfold sueldoCategoriaArt8
  cases cat with
  | zero => simp
  | succ n =>
    cases n with
    | zero =>
      dsimp [sueldoCategoriaArt8.aux]
      exact Nat.le_add_right _ _
    | succ m =>
      dsimp [sueldoCategoriaArt8.aux]
      exact Nat.le_add_right _ _

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    amparadoEnEscalafonArt2 .publico true = true ∧
    categoriaEscalafonariaValidaArt3 true true = true ∧
    -- Art. 4 fronteras 1/2/3/4 votos
    resolucionComisionValidaArt4 1 = false ∧
    resolucionComisionValidaArt4 2 = true ∧
    resolucionComisionValidaArt4 3 = true ∧
    resolucionComisionValidaArt4 4 = false ∧
    -- Art. 5 - 8 (12 SMV y +12 % = 1200 bps)
    factorPuntuacionValidoArt5 .experienciaProfesional true = true ∧
    procedePromocionCategoriaArt6 true true = true ∧
    sueldoBasicoPrimeraCategoriaArt8 1000 = 12000 ∧
    sueldoCategoriaArt8 1000 1 = 12000 ∧
    sueldoCategoriaArt8 1000 2 = 13440 ∧
    remuneracionTotalIncluyeComplementosArt7 12000 500 = 12500 ∧
    -- Art. 9 - 13
    requiereConcursoOposicionArt9 false = true ∧
    tribunalConcursoValidoArt10 true true true = true ∧
    derechoPagoEnFechaArt11 1997 ⟨1997, 12, 31⟩ = false ∧
    derechoPagoEnFechaArt11 1997 ⟨1998, 1, 1⟩ = true ∧
    tituloAcreditadoValidoArt12 true true = true ∧
    estabilidadGarantizadaArt13 true true = true ∧
    -- Disposiciones Transitorias fronteras 1998-01-01, 29/30/31 días, 4/5/6 días, 89/90/91 días
    beneficiosVigentesDT1 ⟨1997, 12, 31⟩ = false ∧
    beneficiosVigentesDT1 ⟨1998, 1, 1⟩ = true ∧
    constitucionYConvocatoriaEnPlazoDT2 ⟨29⟩ ⟨5⟩ ⟨1997, 12, 15⟩ = true ∧
    constitucionYConvocatoriaEnPlazoDT2 ⟨30⟩ ⟨5⟩ ⟨1997, 12, 15⟩ = true ∧
    constitucionYConvocatoriaEnPlazoDT2 ⟨31⟩ ⟨5⟩ ⟨1997, 12, 15⟩ = false ∧
    constitucionYConvocatoriaEnPlazoDT2 ⟨30⟩ ⟨4⟩ ⟨1997, 12, 15⟩ = true ∧
    constitucionYConvocatoriaEnPlazoDT2 ⟨30⟩ ⟨6⟩ ⟨1997, 12, 15⟩ = false ∧
    constitucionYConvocatoriaEnPlazoDT2 ⟨30⟩ ⟨5⟩ ⟨1997, 12, 16⟩ = false ∧
    delegadoSuplentePichinchaValidoDT3 false true = true ∧
    reglamentoEnPlazoDT4 ⟨89⟩ = true ∧
    reglamentoEnPlazoDT4 ⟨90⟩ = true ∧
    reglamentoEnPlazoDT4 ⟨91⟩ = false ∧
    leyVigenteDesdeRO true ⟨1997, 9, 2⟩ ⟨1997, 9, 2⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDeLosIngenierosEnGeologiaMinasY
