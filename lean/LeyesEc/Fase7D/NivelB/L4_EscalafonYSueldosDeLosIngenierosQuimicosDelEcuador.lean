import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDeLosIngenierosQuimicosDelEcuador

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley de Escalafón y Sueldos de los Ingenieros Químicos del Ecuador**
(R.O. No. 291, 6 de abril de 1998; 16/16 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 4 fija quórum resolutivo de la Comisión Nacional de Escalafón en al menos `2` de `3` votos.
  - Art. 5 lit. f) exige docencia universitaria por un tiempo no inferior a `1` año lectivo ininterrumpido.
  - Art. 8 establece sueldo básico de primera categoría en `12` SMVG y adición de `12 %` (`1200` bps)
    por cada categoría respecto de la inmediata anterior.
  - Disposición Transitoria Primera fija vigencia en el sector público desde `1999-01-01`.
  - Disposición Transitoria Segunda fija `30` días para constituir la Comisión y `5` días hábiles
    para la convocatoria presidencial tras la designación de delegados.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDeLosIngenierosQuimicosDelEcuador

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (16/16 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-escalafon-y-sueldos-de-los-ingenieros-quimicos-del-ecuador"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 16
  , fechaVigenciaDesde := 19980406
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
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SectorLaboralArt2 where
  | publico
  | privado
  deriving DecidableEq, Repr, BEq

inductive MiembroComisionArt4 where
  | delegadoMinisterioEnergiaMinas
  | delegadoSenda
  | delegadoColegioIngQuimicos
  deriving DecidableEq, Repr, BEq

inductive FactorPuntuacionArt5 where
  | experienciaProfesional
  | titulosAcademicos
  | funcionesDireccion
  | aportacionesInventos
  | investigacionesCenacytConuep
  | docenciaUniversitaria
  | cursosCapacitacion
  | dignidadesClasistas
  deriving DecidableEq, Repr, BEq

inductive TipoEntidadPublicaArt9 where
  | autonomaAdscritaDescentralizada
  | gobiernoCentralSinAutogestion
  deriving DecidableEq, Repr, BEq

inductive FuenteFinanciamientoArt9 where
  | ingresosPropiosAutogestion
  | presupuestoInstitucionalGobiernoCentral
  deriving DecidableEq, Repr, BEq

inductive ModalidadVinculacionArt14 where
  | nombramiento
  | contratoIndefinido
  | contratoOcasional
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt3NumeroCategorias : FormalisationBoundary :=
  { unidadId := "art-3"
  , conceptoIndeterminado := "Número de categorías escalafonarias determinado previo estudios técnicos y administrativos"
  , motivoAbstencion := "La fijación numérica de categorías corresponde a la Comisión Nacional de Escalafón tras estudios técnicos."
  , autoridadInterprete := "Comisión Nacional de Escalafón de los Ingenieros Químicos"
  }

def fronteraArt5PonderacionFactores : FormalisationBoundary :=
  { unidadId := "art-5"
  , conceptoIndeterminado := "Puntaje específico asignado a cada uno de los ocho factores de calificación"
  , motivoAbstencion := "La tabla cuantitativa de puntuación por mérito se remite expresamente al Reglamento de la Ley."
  , autoridadInterprete := "Reglamento de la Ley y Comisión Nacional de Escalafón"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

def aplicaLeyIngQuimicoArt2 (esIngenieroQuimico : Bool) (_sector : SectorLaboralArt2) : Bool :=
  esIngenieroQuimico

def categoriaValidaArt3 (categoria totalCategoriasFijadas : Nat) : Bool :=
  decide (1 ≤ categoria && categoria ≤ totalCategoriasFijadas)

def votosMinimosComisionArt4 : Nat := 2

def rolPresidenciaComisionArt4 (m : MiembroComisionArt4) : Bool :=
  match m with
  | .delegadoMinisterioEnergiaMinas => true
  | _ => false

def resolucionComisionValidaArt4 (votosFavorables : Nat) : Bool :=
  decide (votosFavorables ≥ votosMinimosComisionArt4)

def aniosMinDocenciaArt5 : Anios := ⟨1⟩

def factorCalificableArt5 (f : FactorPuntuacionArt5) (aniosDocencia : Anios) (avalado : Bool) : Bool :=
  match f with
  | .docenciaUniversitaria => avalado && decide (aniosDocencia.valor ≥ aniosMinDocenciaArt5.valor)
  | _ => avalado

def procedePromocionCategoriaArt6 (cumpleRequisitosReglamento : Bool) : Bool :=
  cumpleRequisitosReglamento

def remuneracionTotalArt7
    (sueldoBasicoProfesional asignacionesComplementarias gastosFuncionales : CentavosUSD) : CentavosUSD :=
  ⟨sueldoBasicoProfesional.valor + asignacionesComplementarias.valor + gastosFuncionales.valor⟩

def smvgPrimeraCategoriaArt8 : Nat := 12
def incrementoCategoriaBpsArt8 : PuntosBase := ⟨1200⟩

def sueldoBasicoCategoriaArt8 (categoria : Nat) (smvgCentavos : CentavosUSD) : CentavosUSD :=
  match categoria with
  | 0 => ⟨0⟩
  | 1 => ⟨smvgPrimeraCategoriaArt8 * smvgCentavos.valor⟩
  | n + 1 =>
    let anterior := sueldoBasicoCategoriaArt8 n smvgCentavos
    ⟨anterior.valor + aplicarPuntosBase anterior.valor incrementoCategoriaBpsArt8⟩

def fuenteFinanciamientoArt9 (entidad : TipoEntidadPublicaArt9) : FuenteFinanciamientoArt9 :=
  match entidad with
  | .autonomaAdscritaDescentralizada => .ingresosPropiosAutogestion
  | .gobiernoCentralSinAutogestion => .presupuestoInstitucionalGobiernoCentral

def requiereConcursoArt10 (cargoEnSectorPublico libreNombramientoYRemocion : Bool) : Bool :=
  cargoEnSectorPublico && !libreNombramientoYRemocion

def tribunalConcursoValidoArt11
    (presideAutoridadNominadora ingQuimicoSenda ingQuimicoColegio : Bool) : Bool :=
  presideAutoridadNominadora && ingQuimicoSenda && ingQuimicoColegio

def fechaInicioRemuneracionArt12 (anioCalificacion : Nat) : FechaCalendario :=
  ⟨anioCalificacion + 1, 1, 1⟩

def tituloAcreditadoArt13 (tituloNacionalOReconocido : Bool) : Bool :=
  tituloNacionalOReconocido

def estabilidadGarantizadaArt14
    (enSectorPublicoALaPromulgacion : Bool) (mod : ModalidadVinculacionArt14) : Bool :=
  enSectorPublicoALaPromulgacion &&
  (match mod with
   | .nombramiento => true
   | .contratoIndefinido => true
   | .contratoOcasional => false)

def fechaVigenciaSectorPublicoDT1 : FechaCalendario := ⟨1999, 1, 1⟩

def beneficioPublicoVigenteDT1 (fechaActual : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaSectorPublicoDT1 fechaActual

def diasConstitucionComisionDT2 : Dias := ⟨30⟩
def diasConvocatoriaPresidenteDT2 : Dias := ⟨5⟩

def constitucionYConvocatoriaEnPlazoDT2
    (diasDesdePromulgacion diasHabilesDesdeDesignacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ diasConstitucionComisionDT2.valor) &&
  decide (diasHabilesDesdeDesignacion.valor ≤ diasConvocatoriaPresidenteDT2.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 16/16
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Creación y finalidad declarativa del Sistema de Escalafón para los Ingenieros Químicos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito subjetivo aplicable a ingenieros químicos en el sector público o privado."
    , funcionesAsociadas := ["aplicaLeyIngQuimicoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Determinación del número de categorías escalafonarias por la Comisión Nacional previo estudios."
    , funcionesAsociadas := ["categoriaValidaArt3", "fronteraArt3NumeroCategorias"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Integración tripartita de la Comisión Nacional de Escalafón y quórum de al menos 2 votos favorables."
    , funcionesAsociadas := ["rolPresidenciaComisionArt4", "resolucionComisionValidaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Ocho factores de puntuación escalafonaria, exigiendo al menos 1 año lectivo en docencia universitaria."
    , funcionesAsociadas := ["factorCalificableArt5", "fronteraArt5PonderacionFactores"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Derecho a calificación para promoción a categorías superiores cumplidos requisitos reglamentarios."
    , funcionesAsociadas := ["procedePromocionCategoriaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Integración de la remuneración con sueldo básico, asignaciones complementarias y gastos funcionales."
    , funcionesAsociadas := ["remuneracionTotalArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Sueldo básico de primera categoría en 12 SMVG y adición del 12 % por cada categoría superior."
    , funcionesAsociadas := ["sueldoBasicoCategoriaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Financiamiento público diferenciado por autogestión en autónomas y presupuesto en Gobierno Central."
    , funcionesAsociadas := ["fuenteFinanciamientoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Provisión de vacantes públicas por concurso de merecimientos y oposición, salvo libre nombramiento."
    , funcionesAsociadas := ["requiereConcursoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Integración tripartita del tribunal de concurso de merecimientos y oposición."
    , funcionesAsociadas := ["tribunalConcursoValidoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Inicio del derecho a remuneración de categoría el 1 de enero del año posterior a la calificación."
    , funcionesAsociadas := ["fechaInicioRemuneracionArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Acreditación documental del título otorgado o reconocido en el Ecuador."
    , funcionesAsociadas := ["tituloAcreditadoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Garantía de estabilidad en el sector público con nombramiento o contrato indefinido."
    , funcionesAsociadas := ["estabilidadGarantizadaArt14"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Vigencia de beneficios en el sector público desde el 1 de enero de 1999."
    , funcionesAsociadas := ["beneficioPublicoVigenteDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazos de 30 días para constituir la Comisión y 5 días hábiles para convocatoria presidencial."
    , funcionesAsociadas := ["constitucionYConvocatoriaEnPlazoDT2"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_comision_requiere_al_menos_2_votos_art4 :
    ∀ (v : Nat), v < 2 → resolucionComisionValidaArt4 v = false := by
  intro v hv
  unfold resolucionComisionValidaArt4 votosMinimosComisionArt4
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_libre_nombramiento_exceptuado_concurso_art10 :
    ∀ (pub : Bool), requiereConcursoArt10 pub true = false := by
  intro pub
  cases pub <;> rfl

theorem thm_sueldo_categoria_crece_monotonamente_art8 :
    ∀ (cat : Nat) (smvg : CentavosUSD),
      cat ≥ 1 →
      (sueldoBasicoCategoriaArt8 cat smvg).valor ≤
      (sueldoBasicoCategoriaArt8 (cat + 1) smvg).valor := by
  intro cat smvg hcat
  cases cat with
  | zero => omega
  | succ k =>
    cases k with
    | zero => exact Nat.le_add_right _ _
    | succ _ => exact Nat.le_add_right _ _

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    aplicaLeyIngQuimicoArt2 true .publico = true ∧
    aplicaLeyIngQuimicoArt2 false .privado = false ∧
    categoriaValidaArt3 0 5 = false ∧
    categoriaValidaArt3 1 5 = true ∧
    categoriaValidaArt3 5 5 = true ∧
    categoriaValidaArt3 6 5 = false ∧
    rolPresidenciaComisionArt4 .delegadoMinisterioEnergiaMinas = true ∧
    rolPresidenciaComisionArt4 .delegadoSenda = false ∧
    resolucionComisionValidaArt4 1 = false ∧
    resolucionComisionValidaArt4 2 = true ∧
    resolucionComisionValidaArt4 3 = true ∧
    factorCalificableArt5 .docenciaUniversitaria ⟨0⟩ true = false ∧
    factorCalificableArt5 .docenciaUniversitaria ⟨1⟩ true = true ∧
    factorCalificableArt5 .docenciaUniversitaria ⟨2⟩ true = true ∧
    factorCalificableArt5 .experienciaProfesional ⟨0⟩ true = true ∧
    procedePromocionCategoriaArt6 true = true ∧
    remuneracionTotalArt7 ⟨1000⟩ ⟨200⟩ ⟨50⟩ = ⟨1250⟩ ∧
    sueldoBasicoCategoriaArt8 0 ⟨10000⟩ = ⟨0⟩ ∧
    sueldoBasicoCategoriaArt8 1 ⟨10000⟩ = ⟨120000⟩ ∧
    sueldoBasicoCategoriaArt8 2 ⟨10000⟩ = ⟨134400⟩ ∧
    fuenteFinanciamientoArt9 .autonomaAdscritaDescentralizada = .ingresosPropiosAutogestion ∧
    fuenteFinanciamientoArt9 .gobiernoCentralSinAutogestion = .presupuestoInstitucionalGobiernoCentral ∧
    requiereConcursoArt10 true false = true ∧
    requiereConcursoArt10 true true = false ∧
    tribunalConcursoValidoArt11 true true true = true ∧
    fechaInicioRemuneracionArt12 1998 = ⟨1999, 1, 1⟩ ∧
    tituloAcreditadoArt13 true = true ∧
    estabilidadGarantizadaArt14 true .nombramiento = true ∧
    estabilidadGarantizadaArt14 true .contratoIndefinido = true ∧
    estabilidadGarantizadaArt14 true .contratoOcasional = false ∧
    beneficioPublicoVigenteDT1 ⟨1998, 12, 31⟩ = false ∧
    beneficioPublicoVigenteDT1 ⟨1999, 1, 1⟩ = true ∧
    constitucionYConvocatoriaEnPlazoDT2 ⟨29⟩ ⟨5⟩ = true ∧
    constitucionYConvocatoriaEnPlazoDT2 ⟨30⟩ ⟨5⟩ = true ∧
    constitucionYConvocatoriaEnPlazoDT2 ⟨31⟩ ⟨5⟩ = false ∧
    constitucionYConvocatoriaEnPlazoDT2 ⟨30⟩ ⟨4⟩ = true ∧
    constitucionYConvocatoriaEnPlazoDT2 ⟨30⟩ ⟨6⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDeLosIngenierosQuimicosDelEcuador
