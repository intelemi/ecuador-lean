import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ReparacionDeLasVictimasYLaJudicializacionDeGravesVio

Formalización pura en Lean 4.36.0 (sin Mathlib, sin postulados externos, sin evaluación nativa externa)
de la **Ley para la Reparación de las Víctimas y la Judicialización de Graves Violaciones de
Derechos Humanos y Delitos de Lesa Humanidad ocurridos en el Ecuador entre el 4 de octubre de 1983
y el 31 de diciembre de 2008**
(R.O. Suplemento 143, 13-12-2013; 13/13 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 1: ventana histórica exacta `[1983-10-04, 2008-12-31]` documentada por la Comisión de la Verdad.
  - Art. 5 y Art. 8: beneficiarios son víctima directa, cónyuge o pareja en unión de hecho, y
    familiares hasta el `2`do grado de consanguinidad; prohibición de doble indemnización tras acuerdo.
  - Art. 7: indemnización según parámetros del Sistema Interamericano de Protección de DDHH.
  - DG1 y DG2: plazo de `90` días para implementación institucional y creación del Museo de la Memoria.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ReparacionDeLasVictimasYLaJudicializacionDeGravesVio

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (13/13 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-para-la-reparacion-de-las-victimas-y-la-judicializacion-de-graves-violaciones-de-derechos-humanos-y-delitos-de-lesa-humanidad"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 13
  , fechaVigenciaDesde := 20131213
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive VinculoBeneficiarioArt5 where
  | victimaDirecta
  | conyugeOParejaUnionHecho
  | familiarConsanguineo (grado : Nat)
  deriving DecidableEq, Repr, BEq

inductive MedidaIndividualArt6 where
  | rehabilitacionYPsicosocial
  | supresionDatosArchivos
  | busquedaLocalizacionExhumacion
  | declaratoriaMuertePresunta
  | capacitacionEInclusionEconomica
  | restitucionApellidos
  deriving DecidableEq, Repr, BEq

inductive LineaTrabajoDefensoriaArt9 where
  | rehabilitacionPsicosocial
  | asesoramientoYPatrocinioJudicial
  | educacionYDifusionInforme
  | medidasSimbolicasYSatisfaccion
  | archivoYCustodiaMemoria
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt7ParametrosSistemaInteramericano : FormalisationBoundary :=
  { unidadId := "art-7"
  , conceptoIndeterminado :=
      "Montos de indemnización según los parámetros y criterios más actuales del Sistema Interamericano de DDHH"
  , motivoAbstencion :=
      "La cuantificación de daños materiales e inmateriales depende de las circunstancias de cada víctima y de la jurisprudencia interamericana vigente al momento del acuerdo o sentencia."
  , autoridadInterprete :=
      "Ministerio de Justicia y Derechos Humanos, Defensoría del Pueblo y jueces constitucionales"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def fechaInicioVentanaComisionArt1 : FechaCalendario := ⟨1983, 10, 4⟩
def fechaFinVentanaComisionArt1 : FechaCalendario := ⟨2008, 12, 31⟩

def hechoCubiertoPorLeyArt1 (fechaHecho : FechaCalendario) (documentadoComisionVerdad : Bool) : Bool :=
  documentadoComisionVerdad &&
  fechaEnVentana fechaHecho fechaInicioVentanaComisionArt1 fechaFinVentanaComisionArt1

def estadoResponsableObjetivamenteArt2
    (documentadoComision errorJudicialRetardoTutelaDebidoProceso : Bool) : Bool :=
  documentadoComision || errorJudicialRetardoTutelaDebidoProceso

def reparacionIntegralCompletaArt3
    (verdadYRestitucion indemnizacion rehabilitacion noRepeticion satisfaccion : Bool) : Bool :=
  verdadYRestitucion && indemnizacion && rehabilitacion && noRepeticion && satisfaccion

def programaAdministrativoValidoArt4 (aCargoDefensoriaPueblo : Bool) : Bool :=
  aCargoDefensoriaPueblo

def maxGradoConsanguinidadArt5 : Nat := 2

def esBeneficiarioProgramaArt5 (v : VinculoBeneficiarioArt5) : Bool :=
  match v with
  | .victimaDirecta => true
  | .conyugeOParejaUnionHecho => true
  | .familiarConsanguineo g => decide (1 ≤ g && g ≤ maxGradoConsanguinidadArt5)

def medidaIndividualProcedenteArt6 (beneficiarioHabilitado : Bool) (_m : MedidaIndividualArt6)
    (aplicaArts66Y67CC : Bool) : Bool :=
  beneficiarioHabilitado && !aplicaArts66Y67CC

def pagoIndemnizacionValidoArt7 (porAcuerdoOMedidaSentenciaEjecutoriada sigueCriteriosSIDH : Bool) : Bool :=
  porAcuerdoOMedidaSentenciaEjecutoriada && sigueCriteriosSIDH

def puedeDemandarJudicialmenteArt8 (v : VinculoBeneficiarioArt5)
    (recibioIndemnizacionPorAcuerdo : Bool) : Bool :=
  esBeneficiarioProgramaArt5 v && !recibioIndemnizacionPorAcuerdo

def lineaTrabajoDefensoriaValidaArt9 (_l : LineaTrabajoDefensoriaArt9) (coordinaConPGE : Bool) : Bool :=
  coordinaConPGE

def deberJudicializacionPenalArt10 (cumpleEstandaresInternacionales : Bool) : Bool :=
  cumpleEstandaresInternacionales

def plazoImplementacionDiasDG1 : Dias := ⟨90⟩

def implementacionEnPlazoDG1 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoImplementacionDiasDG1.valor)

def plazoMuseoMemoriaDiasDG2 : Dias := ⟨90⟩

def museoMemoriaEnPlazoDG2 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoMuseoMemoriaDiasDG2.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacion.valor ≤ fechaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 13/13
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Objeto reparador y ámbito temporal exacto (04-10-1983 a 31-12-2008) para casos documentados por la Comisión de la Verdad."
    , funcionesAsociadas := ["hechoCubiertoPorLeyArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Reconocimiento de responsabilidad objetiva del Estado, error judicial, retardo injustificado y violaciones del debido proceso."
    , funcionesAsociadas := ["estadoResponsableObjetivamenteArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Dimensiones de la reparación integral (verdad, restitución, indemnización, rehabilitación, no repetición y satisfacción)."
    , funcionesAsociadas := ["reparacionIntegralCompletaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Creación del Programa de Reparación por vía administrativa a cargo de la Defensoría del Pueblo."
    , funcionesAsociadas := ["programaAdministrativoValidoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Beneficiarios individuales: víctima directa, cónyuge o pareja y familiares hasta el segundo grado de consanguinidad."
    , funcionesAsociadas := ["esBeneficiarioProgramaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Seis medidas individuales de reparación (incluyendo muerte presunta sin Arts. 66–67 CC y restitución de apellidos)."
    , funcionesAsociadas := ["medidaIndividualProcedenteArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Efectivización de indemnizaciones por acuerdo o sentencia ejecutoriada conforme criterios del Sistema Interamericano."
    , funcionesAsociadas := ["pagoIndemnizacionValidoArt7", "fronteraArt7ParametrosSistemaInteramericano"] }
  , { unidadId := "art-8"
    , categoria := .regla_derrotable
    , resumen := "Legitimación para demandar judicialmente y prohibición de doble indemnización tras suscripción de acuerdo indemnizatorio."
    , funcionesAsociadas := ["puedeDemandarJudicialmenteArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Cinco líneas de trabajo de la Defensoría del Pueblo y coordinación interinstitucional con la Procuraduría General del Estado."
    , funcionesAsociadas := ["lineaTrabajoDefensoriaValidaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Obligación estatal en etapas preprocesal y procesal penal para investigación y juzgamiento de graves violaciones."
    , funcionesAsociadas := ["deberJudicializacionPenalArt10"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que entidades públicas implementen medidas de cumplimiento."
    , funcionesAsociadas := ["implementacionEnPlazoDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para iniciar la creación del Museo de la Memoria."
    , funcionesAsociadas := ["museoMemoriaEnPlazoDG2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia a partir de la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_tercer_grado_no_beneficiario_art5 :
    ∀ (g : Nat), g > 2 → esBeneficiarioProgramaArt5 (.familiarConsanguineo g) = false := by
  intro g hg
  unfold esBeneficiarioProgramaArt5 maxGradoConsanguinidadArt5
  have hle : ¬ (g ≤ 2) := by omega
  simp [hle]

theorem thm_acuerdo_indemnizatorio_impide_demanda_art8 :
    ∀ (v : VinculoBeneficiarioArt5),
      puedeDemandarJudicialmenteArt8 v true = false := by
  intro v
  unfold puedeDemandarJudicialmenteArt8
  simp

theorem thm_fuera_de_ventana_no_cubierto_art1 :
    ∀ (f : FechaCalendario) (doc : Bool),
      fechaAEntero f < 19831004 →
      hechoCubiertoPorLeyArt1 f doc = false := by
  intro f doc hf
  unfold hechoCubiertoPorLeyArt1 fechaEnVentana fechaLe fechaInicioVentanaComisionArt1 fechaAEntero at *
  have hnot : ¬ (1983 * 10000 + 10 * 100 + 4 ≤ f.anio * 10000 + f.mes * 100 + f.dia) := by omega
  simp [hnot]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 1: ventana 1983-10-04 .. 2008-12-31
    hechoCubiertoPorLeyArt1 ⟨1983, 10, 3⟩ true = false ∧
    hechoCubiertoPorLeyArt1 ⟨1983, 10, 4⟩ true = true ∧
    hechoCubiertoPorLeyArt1 ⟨2008, 12, 31⟩ true = true ∧
    hechoCubiertoPorLeyArt1 ⟨2009, 1, 1⟩ true = false ∧
    -- Art. 2 - 4
    estadoResponsableObjetivamenteArt2 true false = true ∧
    reparacionIntegralCompletaArt3 true true true true true = true ∧
    programaAdministrativoValidoArt4 true = true ∧
    -- Art. 5: grado consanguinidad 1..2 (0 / 1 / 2 / 3)
    esBeneficiarioProgramaArt5 (.familiarConsanguineo 0) = false ∧
    esBeneficiarioProgramaArt5 (.familiarConsanguineo 1) = true ∧
    esBeneficiarioProgramaArt5 (.familiarConsanguineo 2) = true ∧
    esBeneficiarioProgramaArt5 (.familiarConsanguineo 3) = false ∧
    -- Art. 6 - 10
    medidaIndividualProcedenteArt6 true .declaratoriaMuertePresunta false = true ∧
    pagoIndemnizacionValidoArt7 true true = true ∧
    puedeDemandarJudicialmenteArt8 .victimaDirecta false = true ∧
    puedeDemandarJudicialmenteArt8 .victimaDirecta true = false ∧
    lineaTrabajoDefensoriaValidaArt9 .archivoYCustodiaMemoria true = true ∧
    deberJudicializacionPenalArt10 true = true ∧
    -- DG1 y DG2: 90 días (89 / 90 / 91) y DFU
    implementacionEnPlazoDG1 ⟨89⟩ = true ∧
    implementacionEnPlazoDG1 ⟨90⟩ = true ∧
    implementacionEnPlazoDG1 ⟨91⟩ = false ∧
    museoMemoriaEnPlazoDG2 ⟨89⟩ = true ∧
    museoMemoriaEnPlazoDG2 ⟨90⟩ = true ∧
    museoMemoriaEnPlazoDG2 ⟨91⟩ = false ∧
    leyVigenteDesdeRO true ⟨10⟩ ⟨10⟩ = true ∧
    leyVigenteDesdeRO true ⟨9⟩ ⟨10⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ReparacionDeLasVictimasYLaJudicializacionDeGravesVio
