import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_DerechosYAmparoAlPaciente

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos)
de la **Ley de Derechos y Amparo al Paciente**
(Suplemento del R.O. No. 626, 03-02-1995; 18/18 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 5 garantiza consentimiento informado previo, derrotado en situaciones de emergencia.
  - Arts. 8 y 9 prohíben exigir pago previo o instrumentos de garantía (cheques, tarjetas,
    pagarés, letras) a pacientes en emergencia, habilitando el cobro únicamente tras su
    estabilización física.
  - Art. 13 fija prisión de `12` a `18` meses por negativa a atender emergencia y de `4` a `6` años
    (`48` a `72` meses) en caso de fallecimiento del paciente desatendido.
  - Art. 17 establece el plazo de `90` días para dictar el Reglamento.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_DerechosYAmparoAlPaciente

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (18/18 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-derechos-y-amparo-al-paciente"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 18
  , fechaVigenciaDesde := 19950203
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
  , "art-15"
  , "art-16"
  , "art-17"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoServicioSaludArt1 where
  | hospital
  | clinica
  | institutoMedico
  | centroMedico
  | policlinico
  | dispensarioMedico
  deriving DecidableEq, Repr, BEq

inductive RegimenServicioArt14 where
  | publico
  | privado
  | militarOPolicial
  | religiosoOBeneficencia
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Frontera explícita de abstención
-- ============================================================================

def fronteraArt10CalificacionEmergencia : FormalisationBoundary :=
  { unidadId := "art-10"
  , conceptoIndeterminado := "Calificación clínica del estado de emergencia al momento del arribo"
  , motivoAbstencion :=
      "La calificación médica de inminente peligro para la vida o integridad física al arribo exige valoración clínica inmediata por el servicio de salud."
  , autoridadInterprete := "Servicio de salud receptor al momento del arribo"
  }

-- ============================================================================
-- 4. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1, Art. 2, Art. 3 y Art. 4
def esServicioSaludAmparadoArt1 (_t : TipoServicioSaludArt1) (autorizadoConformeLey : Bool) : Bool :=
  autorizadoConformeLey

def atencionDignaOportunaArt2 (atendidoOportunamente tratadoConRespetoYEsmero : Bool) : Bool :=
  atendidoOportunamente && tratadoConRespetoYEsmero

def tratoSinDiscriminacionArt3 (discriminadoPorCondicionPersonal : Bool) : Bool :=
  !discriminadoPorCondicionPersonal

def reservaConfidencialArt4 (informacionMedicaConfidencial : Bool) : Bool :=
  informacionMedicaConfidencial

-- Art. 5 y Art. 6
def requiereConsentimientoInformadoArt5 (enEmergencia : Bool) (informacionComprensibleYMedico : Bool) : Bool :=
  if enEmergencia then true else informacionComprensibleYMedico

def eleccionTratamientoValidaArt6 (aceptaODeclina informadoSobreConsecuencias : Bool) : Bool :=
  aceptaODeclina && informadoSobreConsecuencias

-- Art. 7, Art. 8, Art. 9 y Art. 10
def configuraEstadoEmergenciaArt7 (contingenciaGrave peligroInminenteVidaOIntegridad imprevistaEInevitable : Bool) : Bool :=
  contingenciaGrave && peligroInminenteVidaOIntegridad && imprevistaEInevitable

def recepcionEmergenciaValidaArt8 (recibidoInmediatamente exigioPagoPrevio : Bool) : Bool :=
  recibidoInmediatamente && !exigioPagoPrevio

def puedeExigirGarantiaOPagoArt9 (enEmergencia pacienteEstabilizado : Bool) : Bool :=
  if enEmergencia then pacienteEstabilizado else true

def calificacionEmergenciaOportunaArt10 (calificadoAlArribo : Bool) : Bool :=
  calificadoAlArribo

-- Art. 11 y Art. 12
def procedeDeduccionIRArt11 (porAtencionEmergencia valorNoRecuperado cumpleLRTI : Bool) : Bool :=
  porAtencionEmergencia && valorNoRecuperado && cumpleLRTI

def responsabilidadNegativaEmergenciaArt12 (negoAtencionEmergencia : Bool) : Bool :=
  negoAtencionEmergencia

-- Art. 13: prisión 12–18 meses por negativa simple; 4–6 años por fallecimiento
def prisionMinMesesNegativaArt13 : Meses := ⟨12⟩
def prisionMaxMesesNegativaArt13 : Meses := ⟨18⟩
def prisionMinAniosFallecimientoArt13 : Anios := ⟨4⟩
def prisionMaxAniosFallecimientoArt13 : Anios := ⟨6⟩

def penaMesesNegativaEnRangoArt13 (meses : Meses) : Bool :=
  decide (prisionMinMesesNegativaArt13.valor ≤ meses.valor ∧
          meses.valor ≤ prisionMaxMesesNegativaArt13.valor)

def penaAniosFallecimientoEnRangoArt13 (anios : Anios) : Bool :=
  decide (prisionMinAniosFallecimientoArt13.valor ≤ anios.valor ∧
          anios.valor ≤ prisionMaxAniosFallecimientoArt13.valor)

-- Art. 14, Art. 15, Art. 16, Art. 17 y Disposición Final
def obligadoPorLeyArt14 (_r : RegimenServicioArt14) : Bool :=
  true

def exhibeDerechosYEjemplaresArt15 (ejemplaresDisponibles derechosVisibles : Bool) : Bool :=
  ejemplaresDisponibles && derechosVisibles

def exhibeTarifasVisiblesArt16 (tarifasExpuestasAlPublico : Bool) : Bool :=
  tarifasExpuestasAlPublico

def plazoReglamentoDiasArt17 : Dias := ⟨90⟩

def reglamentoEnPlazoArt17 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoDiasArt17.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaConsulta fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaConsulta

-- ============================================================================
-- 5. Clasificación exhaustiva 18/18
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Definición y tipología de Servicios de Salud (hospitales, clínicas, institutos, centros, policlínicos y dispensarios)."
    , funcionesAsociadas := ["esServicioSaludAmparadoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Derecho del paciente a atención oportuna, dignidad, respeto, esmero y cortesía."
    , funcionesAsociadas := ["atencionDignaOportunaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Derecho a la no discriminación por sexo, raza, edad, religión o condición social y económica."
    , funcionesAsociadas := ["tratoSinDiscriminacionArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Derecho a la confidencialidad de consulta, examen, diagnóstico, discusión y tratamiento médico."
    , funcionesAsociadas := ["reservaConfidencialArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Derecho a información comprensible sobre diagnóstico, tratamiento, riesgos e identidad del médico, derrotado en emergencia."
    , funcionesAsociadas := ["requiereConsentimientoInformadoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Derecho a aceptar o declinar tratamiento médico previa información de consecuencias."
    , funcionesAsociadas := ["eleccionTratamientoValidaArt6"] }
  , { unidadId := "art-7"
    , categoria := .definicion
    , resumen := "Definición de estado de emergencia como contingencia grave e imprevista con peligro inminente para vida o integridad."
    , funcionesAsociadas := ["configuraEstadoEmergenciaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Obligación de recibir inmediatamente a todo paciente en estado de emergencia sin pago previo."
    , funcionesAsociadas := ["recepcionEmergenciaValidaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de exigir cheques, tarjetas, pagarés o garantías en emergencia; derecho de cobro únicamente tras estabilización."
    , funcionesAsociadas := ["puedeExigirGarantiaOPagoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_mixta
    , resumen := "Calificación del estado de emergencia por el servicio de salud al momento del arribo del paciente."
    , funcionesAsociadas := ["calificacionEmergenciaOportunaArt10", "fronteraArt10CalificacionEmergencia"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Deducibilidad en Impuesto a la Renta (conforme LRTI) de valores no recuperados por atención en emergencia."
    , funcionesAsociadas := ["procedeDeduccionIRArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Prohibición absoluta de negar atención de emergencia y responsabilidad solidaria por daños y perjuicios."
    , funcionesAsociadas := ["responsabilidadNegativaEmergenciaArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Sanción penal de prisión de 12 a 18 meses por negativa a atender emergencia y de 4 a 6 años si fallece el paciente."
    , funcionesAsociadas := ["prisionMinMesesNegativaArt13", "prisionMaxMesesNegativaArt13", "prisionMinAniosFallecimientoArt13", "prisionMaxAniosFallecimientoArt13", "penaMesesNegativaEnRangoArt13", "penaAniosFallecimientoEnRangoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Obligatoriedad universal sobre servicios públicos, privados, militares, policiales, religiosos y de beneficencia."
    , funcionesAsociadas := ["obligadoPorLeyArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Obligación de disponer ejemplares de la ley y exhibir derechos del paciente en lugares visibles."
    , funcionesAsociadas := ["exhibeDerechosYEjemplaresArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Obligación de mantener expuestas en lugares visibles las tarifas cobradas por servicios de salud."
    , funcionesAsociadas := ["exhibeTarifasVisiblesArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que el Presidente de la República dicte el Reglamento de aplicación."
    , funcionesAsociadas := ["plazoReglamentoDiasArt17", "reglamentoEnPlazoArt17"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde la publicación en el Registro Oficial y encargo de ejecución al Ministerio de Salud Pública."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_emergencia_no_estabilizada_prohibe_cobro_art9 :
    puedeExigirGarantiaOPagoArt9 true false = false := by
  rfl

theorem thm_recepcion_con_pago_previo_invalida_art8 :
    ∀ (rec : Bool),
      recepcionEmergenciaValidaArt8 rec true = false := by
  intro rec
  unfold recepcionEmergenciaValidaArt8
  simp

theorem thm_pena_negativa_fuera_rango_art13 :
    ∀ (m : Meses),
      (m.valor < 12 ∨ m.valor > 18) →
      penaMesesNegativaEnRangoArt13 m = false := by
  intro m hm
  unfold penaMesesNegativaEnRangoArt13 prisionMinMesesNegativaArt13 prisionMaxMesesNegativaArt13
  dsimp
  exact decide_eq_false (by omega)

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esServicioSaludAmparadoArt1 .hospital true = true ∧
    atencionDignaOportunaArt2 true true = true ∧
    tratoSinDiscriminacionArt3 false = true ∧
    reservaConfidencialArt4 true = true ∧
    requiereConsentimientoInformadoArt5 true false = true ∧
    requiereConsentimientoInformadoArt5 false false = false ∧
    eleccionTratamientoValidaArt6 true true = true ∧
    configuraEstadoEmergenciaArt7 true true true = true ∧
    recepcionEmergenciaValidaArt8 true false = true ∧
    puedeExigirGarantiaOPagoArt9 true true = true ∧
    calificacionEmergenciaOportunaArt10 true = true ∧
    procedeDeduccionIRArt11 true true true = true ∧
    responsabilidadNegativaEmergenciaArt12 true = true ∧
    -- Art. 13 fronteras 11/12/13, 17/18/19 meses y 3/4/5, 5/6/7 años
    penaMesesNegativaEnRangoArt13 ⟨11⟩ = false ∧
    penaMesesNegativaEnRangoArt13 ⟨12⟩ = true ∧
    penaMesesNegativaEnRangoArt13 ⟨13⟩ = true ∧
    penaMesesNegativaEnRangoArt13 ⟨17⟩ = true ∧
    penaMesesNegativaEnRangoArt13 ⟨18⟩ = true ∧
    penaMesesNegativaEnRangoArt13 ⟨19⟩ = false ∧
    penaAniosFallecimientoEnRangoArt13 ⟨3⟩ = false ∧
    penaAniosFallecimientoEnRangoArt13 ⟨4⟩ = true ∧
    penaAniosFallecimientoEnRangoArt13 ⟨5⟩ = true ∧
    penaAniosFallecimientoEnRangoArt13 ⟨6⟩ = true ∧
    penaAniosFallecimientoEnRangoArt13 ⟨7⟩ = false ∧
    -- Art. 14 - 17 (frontera 89/90/91 días) y Disposición Final
    obligadoPorLeyArt14 .militarOPolicial = true ∧
    exhibeDerechosYEjemplaresArt15 true true = true ∧
    exhibeTarifasVisiblesArt16 true = true ∧
    reglamentoEnPlazoArt17 ⟨89⟩ = true ∧
    reglamentoEnPlazoArt17 ⟨90⟩ = true ∧
    reglamentoEnPlazoArt17 ⟨91⟩ = false ∧
    leyVigenteDesdeRO true ⟨1995, 2, 3⟩ ⟨1995, 2, 3⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_DerechosYAmparoAlPaciente
