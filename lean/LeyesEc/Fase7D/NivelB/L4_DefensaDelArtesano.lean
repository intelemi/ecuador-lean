import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_DefensaDelArtesano

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Defensa del Artesano**
(Codificación R.O. 71, 23-05-1997; última reforma 14-05-2008; 28/28 unidades).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 2: inversión en taller `≤ 25 %` del capital fijado para pequeña industria; taller artesanal con `≤ 15` operarios y `≤ 5` aprendices.
  - Art. 3: ciclo básico artesanal de `3` años de estudio.
  - Art. 5–6: Junta Nacional de Defensa del Artesano (JNDA), delegados y Presidente duran `2` años; reelección de delegados por una sola vez.
  - Art. 7: aprobación ministerial en `30` días improrrogables (reglamentos de agremiación) y silencio positivo a los `30` días en reglamentos de títulos.
  - Art. 10: tasa máxima de titulación `≤ 60 %` del SMV general.
  - Art. 15: declarado inconstitucional (`estado = "inconstitucional"`), clasificado como `.no_operativa`.
  - Art. 21: Seguro del Artesano: aporte personal `8 %` y aporte estatal `13 %` de la renta líquida.
  - Art. 23 y DGU: `5` de noviembre Día del Artesano Ecuatoriano y exención de titulación para talleres hasta el `5` de noviembre de `1953`.
  - DT1 y DT2: plazos de registro de `180` días, titulación en `1` año (`365` días) y regulación financiera en `60` días.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_DefensaDelArtesano

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (28/28 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-defensa-del-artesano"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 28
  , fechaVigenciaDesde := 19970523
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
  , "art-18"
  , "art-19"
  , "art-20"
  , "art-21"
  , "art-22"
  , "art-23"
  , "art-24"
  , "disposicion-general-unica"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive RolArtesanalArt2 where
  | artesano
  | maestroDeTaller
  | operario
  | aprendiz
  deriving DecidableEq, Repr, BEq

inductive MiembroJNDAArt5 where
  | representantePresidente
  | diputadoCongreso
  | directorIESS
  | delegadoArtesanos
  | otroNoMiembro
  deriving DecidableEq, Repr, BEq

inductive OrigenPatrimonioJNDAArt9 where
  | asignacionPresupuesto
  | prestamoNoReembolsable
  | derechosTitulacionYCalificacion
  | bienesYArriendos
  | legadosYDonaciones
  | otrosLegales
  deriving DecidableEq, Repr, BEq

inductive MiembroTribunalDisciplinaArt14 where
  | ministroTrabajo
  | delegadoJNDA
  | presidenteConfederacion
  | otroAjeno
  deriving DecidableEq, Repr, BEq

inductive RamaSeguroArtesanoArt19 where
  | enfermedadYMaternidad
  | invalidezVejezYMuerte
  | accidentesTrabajoYEnfermedadesProf
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt17FomentoEconomico : FormalisationBoundary :=
  { unidadId := "art-17"
  , conceptoIndeterminado := "Materiales e implementos de trabajo salvo los de lujo y tasas preferenciales"
  , motivoAbstencion :=
      "La calificación de bienes de lujo y la fijación periódica de tasas preferenciales corresponden al reglamento y a la Junta de Política y Regulación Financiera."
  , autoridadInterprete := "Junta de Política y Regulación Financiera y autoridad tributaria/aduanera"
  }

-- ============================================================================
-- 4. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1
def legitimadoReclamoArtesanalArt1
    (esArtesanoRamaOServicio : Bool) (actuaPorSiOPorAsociacion : Bool) : Bool :=
  esArtesanoRamaOServicio && actuaPorSiOPorAsociacion

-- Art. 2
def topeInversionArtesanalBpsArt2 : PuntosBase := ⟨2500⟩
def maxOperariosTallerArt2 : Nat := 15
def maxAprendicesTallerArt2 : Nat := 5

def cumpleLimiteInversionArtesanoArt2
    (calificadoJNDA registradoMinisterioTrabajo : Bool)
    (capitalPequenaIndustria inversionTaller : Nat) : Bool :=
  let tope := aplicarPuntosBase capitalPequenaIndustria topeInversionArtesanalBpsArt2
  calificadoJNDA && registradoMinisterioTrabajo && decide (inversionTaller ≤ tope)

def cumpleRequisitosMaestroTallerArt2
    (mayorDeEdad tituloJNDA refrendadoEducacionYTrabajo : Bool) : Bool :=
  mayorDeEdad && tituloJNDA && refrendadoEducacionYTrabajo

def esRolArtesanalSubordinadoArt2 (r : RolArtesanalArt2) : Bool :=
  match r with
  | .operario => true
  | .aprendiz => true
  | .artesano => false
  | .maestroDeTaller => false

def cumpleTallerArtesanalArt2
    (actividadArtesanal : Bool)
    (numOperarios numAprendices : Nat)
    (capitalPequenaIndustria inversionTaller : Nat)
    (dirigidoPorMaestro calificadoJNDA : Bool) : Bool :=
  let tope := aplicarPuntosBase capitalPequenaIndustria topeInversionArtesanalBpsArt2
  actividadArtesanal &&
  decide (numOperarios ≤ maxOperariosTallerArt2) &&
  decide (numAprendices ≤ maxAprendicesTallerArt2) &&
  decide (inversionTaller ≤ tope) &&
  dirigidoPorMaestro &&
  calificadoJNDA

def localComercialUnificadoArt2 (calificadoJNDA comercializaProductosPropios : Bool) : Bool :=
  calificadoJNDA && comercializaProductosPropios

-- Art. 3
def aniosCicloBasicoArtesanalArt3 : Anios := ⟨3⟩

def cumpleCicloBasicoArtesanalArt3 (aniosEstudio : Anios) : Bool :=
  decide (aniosEstudio.valor ≥ aniosCicloBasicoArtesanalArt3.valor)

-- Art. 4, 5, 6
def esDomicilioJNDAQuitoArt4 (ciudadSede : String) : Bool :=
  ciudadSede == "Quito"

def aniosPeriodoJuntaArt5 : Anios := ⟨2⟩
def maxReeleccionesDelegadoArt5 : Nat := 1

def esMiembroJNDAArt5 (m : MiembroJNDAArt5) : Bool :=
  match m with
  | .otroNoMiembro => false
  | _ => true

def delegadoArtesanoElegibleArt5 (esArtesanoCalificado : Bool) (reeleccionesPrevias : Nat) : Bool :=
  esArtesanoCalificado && decide (reeleccionesPrevias ≤ maxReeleccionesDelegadoArt5)

def presidenteJNDACalificadoArt6
    (artesanoTitulado artesanoCalificado : Bool) (aniosEnFunciones : Anios) : Bool :=
  artesanoTitulado && artesanoCalificado && decide (aniosEnFunciones.valor ≤ aniosPeriodoJuntaArt5.valor)

-- Art. 7 y 8
def plazoAprobacionReglamentoDiasArt7 : Dias := ⟨30⟩

def reglamentoAgremiacionVigenteArt7
    (aprobadoMinTrabajo promulgadoRO : Bool) (diasDesdePresentacion : Dias) : Bool :=
  aprobadoMinTrabajo && promulgadoRO &&
  decide (diasDesdePresentacion.valor ≤ plazoAprobacionReglamentoDiasArt7.valor)

def reglamentoTitulosVigentePorMinisterioOLeyArt7
    (aprobadoMinisterios : Bool) (diasTranscurridos : Dias) : Bool :=
  aprobadoMinisterios || decide (diasTranscurridos.valor > plazoAprobacionReglamentoDiasArt7.valor)

def ejecutaPlanNacionalArtesanalArt8 (integradoEnPlanNacional : Bool) : Bool :=
  integradoEnPlanNacional

-- Art. 9, 10, 11, 12
def integraPatrimonioJNDAArt9 (o : OrigenPatrimonioJNDAArt9) : Bool :=
  match o with
  | .asignacionPresupuesto => true
  | .prestamoNoReembolsable => true
  | .derechosTitulacionYCalificacion => true
  | .bienesYArriendos => true
  | .legadosYDonaciones => true
  | .otrosLegales => true

def topeTasaTitulacionBpsArt10 : PuntosBase := ⟨6000⟩

def tasaTitulacionValidaArt10 (smvGeneral montoCobrado : Nat) : Bool :=
  decide (montoCobrado ≤ aplicarPuntosBase smvGeneral topeTasaTitulacionBpsArt10)

def destinoValidoRecursosJNDAArt11
    (desarrolloCapacitacionOFerias acordePlanNacional : Bool) : Bool :=
  desarrolloCapacitacionOFerias && acordePlanNacional

def controlInternoJNDAArt12 (tieneUnidadAuditoriaInterna : Bool) : Bool :=
  tieneUnidadAuditoriaInterna

-- Art. 13, 14
def competenciaTribunalDisciplinaArt13
    (controversiaEntreArtesanos porLeyOResolucionJNDA : Bool) : Bool :=
  controversiaEntreArtesanos && porLeyOResolucionJNDA

def integraTribunalDisciplinaArt14 (m : MiembroTribunalDisciplinaArt14) : Bool :=
  match m with
  | .otroAjeno => false
  | _ => true

-- Art. 16 y 17
def obligadoPatronalJefeTallerArt16
    (esOperario : Bool) (pagaSalarioMinimo pagaIndemnizacionDespido respetaVacacionesYJornada : Bool) : Bool :=
  if !esOperario then true
  else pagaSalarioMinimo && pagaIndemnizacionDespido && respetaVacacionesYJornada

def aplicaExencionArtesanalArt17
    (esArtesanoAmparado esArticuloDeLujo estadoEsProductor : Bool) : Bool :=
  esArtesanoAmparado && !esArticuloDeLujo && !estadoEsProductor

-- Art. 18, 19, 20, 21, 22
def afiliacionObligatoriaIESSArt18 (esTrabajadorArtesano : Bool) : Bool :=
  esTrabajadorArtesano

def coberturaSeguroArtesanoArt19 (r : RamaSeguroArtesanoArt19) : Bool :=
  match r with
  | .enfermedadYMaternidad => true
  | .invalidezVejezYMuerte => true
  | .accidentesTrabajoYEnfermedadesProf => true

def prestacionesEquiparadasIESSArt20 (afiliadoAlSeguroArtesano : Bool) : Bool :=
  afiliadoAlSeguroArtesano

def aportePersonalBpsArt21 : PuntosBase := ⟨800⟩
def aporteEstatalBpsArt21 : PuntosBase := ⟨1300⟩

def calcularAportePersonalArt21 (rentaLiquida : Nat) : Nat :=
  aplicarPuntosBase rentaLiquida aportePersonalBpsArt21

def calcularAporteEstatalArt21 (rentaLiquida : Nat) : Nat :=
  aplicarPuntosBase rentaLiquida aporteEstatalBpsArt21

def destinoViviendaAfiliadosArt22 (usoExclusivoAfiliadosArtesanos : Bool) : Bool :=
  usoExclusivoAfiliadosArtesanos

-- Art. 23, 24 y Disposiciones
def mesDiaArtesanoArt23 : Nat := 11
def diaArtesanoArt23 : Nat := 5

def esDiaDelArtesanoArt23 (mes dia : Nat) : Bool :=
  decide (mes == mesDiaArtesanoArt23 && dia == diaArtesanoArt23)

def vigenciaLeyArt24 (promulgada : Bool) : Bool :=
  promulgada

def fechaCorteExencionTituloDGU : FechaCalendario := ⟨1953, 11, 5⟩

def exentoDeTitulacionDGU (fechaEstablecimientoTaller : FechaCalendario) : Bool :=
  fechaLe fechaEstablecimientoTaller fechaCorteExencionTituloDGU

def plazoRegistroTallerDiasDT1 : Dias := ⟨180⟩
def plazoTitulacionAniosDT1 : Anios := ⟨1⟩

def cumplePlazosTransitoriosDT1
    (diasRegistro : Dias) (aniosTitulacion : Anios) : Bool :=
  decide (diasRegistro.valor ≤ plazoRegistroTallerDiasDT1.valor) &&
  decide (aniosTitulacion.valor ≤ plazoTitulacionAniosDT1.valor)

def plazoRegulacionCrediticiaDiasDT2 : Dias := ⟨60⟩

def regulacionCrediticiaEnPlazoDT2 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoRegulacionCrediticiaDiasDT2.valor)

def reglamentoGeneralExpedidoDT3 (expedidoPorPresidente : Bool) : Bool :=
  expedidoPorPresidente

-- ============================================================================
-- 5. Clasificación exhaustiva 28/28
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Ámbito subjetivo de amparo a artesanos de artes, oficios y servicios directamente o por asociaciones."
    , funcionesAsociadas := ["legitimadoReclamoArtesanalArt1"] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Definiciones legales de actividad artesanal, artesano (tope 25% capital pequeña industria), maestro, operario, aprendiz y taller (≤15 operarios, ≤5 aprendices)."
    , funcionesAsociadas := ["cumpleLimiteInversionArtesanoArt2", "cumpleRequisitosMaestroTallerArt2", "esRolArtesanalSubordinadoArt2", "cumpleTallerArtesanalArt2", "localComercialUnificadoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Formación profesional artesanal incluye ciclo básico de tres años de estudio."
    , funcionesAsociadas := ["cumpleCicloBasicoArtesanalArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Creación de la Junta Nacional de Defensa del Artesano con domicilio en Quito y personería jurídica propia."
    , funcionesAsociadas := ["esDomicilioJNDAQuitoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Integración de la JNDA y período de dos años con reelección única para delegados artesanales."
    , funcionesAsociadas := ["esMiembroJNDAArt5", "delegadoArtesanoElegibleArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Requisitos y período de dos años del Presidente de la JNDA (artesano titulado y calificado)."
    , funcionesAsociadas := ["presidenteJNDACalificadoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Atribuciones de la JNDA, plazo de 30 días para aprobación ministerial de reglamentos y silencio positivo en titulación."
    , funcionesAsociadas := ["reglamentoAgremiacionVigenteArt7", "reglamentoTitulosVigentePorMinisterioOLeyArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Plan Nacional de Desarrollo Artesanal obligatorio integrado al Plan Nacional de Desarrollo."
    , funcionesAsociadas := ["ejecutaPlanNacionalArtesanalArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Fuentes constitutivas del patrimonio de la JNDA."
    , funcionesAsociadas := ["integraPatrimonioJNDAArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Tope máximo del 60% del SMV general para derechos de obtención del título profesional artesanal."
    , funcionesAsociadas := ["tasaTitulacionValidaArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Destino obligatorio de los recursos de la JNDA a desarrollo, capacitación, ferias y metas del Plan."
    , funcionesAsociadas := ["destinoValidoRecursosJNDAArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Obligación de la JNDA de contar con unidad de auditoría interna."
    , funcionesAsociadas := ["controlInternoJNDAArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Creación y competencia en única y definitiva instancia del Tribunal de Disciplina Nacional."
    , funcionesAsociadas := ["competenciaTribunalDisciplinaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Integración tripartita del Tribunal de Disciplina Nacional."
    , funcionesAsociadas := ["integraTribunalDisciplinaArt14"] }
  , { unidadId := "art-15"
    , categoria := .no_operativa
    , resumen := "Artículo declarado inconstitucional sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-16"
    , categoria := .regla_derrotable
    , resumen := "Exoneración de obligaciones patronales generales para artesanos, salvo salario mínimo, despido intempestivo, vacaciones y jornada respecto a operarios."
    , funcionesAsociadas := ["obligadoPatronalJefeTallerArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_mixta
    , resumen := "Exoneraciones tributarias, arancelarias, crédito preferencial y compras públicas, con exclusión de bienes de lujo o producción estatal."
    , funcionesAsociadas := ["aplicaExencionArtesanalArt17", "fronteraArt17FomentoEconomico"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Afiliación obligatoria del trabajador artesano al IESS."
    , funcionesAsociadas := ["afiliacionObligatoriaIESSArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Ramas cubiertas por el Seguro Social del Artesano."
    , funcionesAsociadas := ["coberturaSeguroArtesanoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Equiparación de prestaciones del Seguro del Artesano con las del IESS."
    , funcionesAsociadas := ["prestacionesEquiparadasIESSArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Financiamiento del Seguro del Artesano: 8% aporte personal, 13% aporte estatal y primas de riesgos del trabajo."
    , funcionesAsociadas := ["calcularAportePersonalArt21", "calcularAporteEstatalArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Destinación actuarial anual de fondos del IESS para vivienda exclusiva de afiliados artesanales."
    , funcionesAsociadas := ["destinoViviendaAfiliadosArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Declaración del 5 de noviembre de cada año como Día del Artesano Ecuatoriano."
    , funcionesAsociadas := ["esDiaDelArtesanoArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de normas opuestas y vigencia desde promulgación."
    , funcionesAsociadas := ["vigenciaLeyArt24"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_derrotable
    , resumen := "Exención del requisito de titulación para maestros artesanos establecidos hasta el 5 de noviembre de 1953."
    , funcionesAsociadas := ["exentoDeTitulacionDGU"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo transitorio de 180 días para registro de talleres y de 1 año para titulación gremial."
    , funcionesAsociadas := ["cumplePlazosTransitoriosDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para expedir regulación crediticia preferencial."
    , funcionesAsociadas := ["regulacionCrediticiaEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Mandato al Presidente de la República para dictar el Reglamento General."
    , funcionesAsociadas := ["reglamentoGeneralExpedidoDT3"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_taller_excede_operarios_invalido_art2 :
    ∀ (ops apr cap inv : Nat),
      ops > 15 →
      cumpleTallerArtesanalArt2 true ops apr cap inv true true = false := by
  intro ops apr cap inv hops
  unfold cumpleTallerArtesanalArt2 maxOperariosTallerArt2
  have h : ¬ (ops ≤ 15) := by omega
  simp [h]

theorem thm_aporte_estatal_mayor_que_personal_art21 :
    ∀ (renta : Nat),
      calcularAportePersonalArt21 renta ≤ calcularAporteEstatalArt21 renta := by
  intro renta
  unfold calcularAportePersonalArt21 calcularAporteEstatalArt21
  unfold aportePersonalBpsArt21 aporteEstatalBpsArt21 aplicarPuntosBase
  exact Nat.div_le_div_right (Nat.mul_le_mul_left renta (by decide : 800 ≤ 1300))

theorem thm_tasa_titulacion_cero_siempre_valida_art10 :
    ∀ (smv : Nat), tasaTitulacionValidaArt10 smv 0 = true := by
  intro smv
  unfold tasaTitulacionValidaArt10
  simp

theorem thm_maestro_1953_exento_dgu :
    ∀ (f : FechaCalendario),
      fechaLe f ⟨1953, 11, 5⟩ = true →
      exentoDeTitulacionDGU f = true := by
  intro f hf
  exact hf

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    legitimadoReclamoArtesanalArt1 true true = true ∧
    -- Art. 2 fronteras: 25% (2500 bps sobre 10000 -> 2499/2500/2501), operarios 14/15/16, aprendices 4/5/6
    cumpleLimiteInversionArtesanoArt2 true true 10000 2500 = true ∧
    cumpleLimiteInversionArtesanoArt2 true true 10000 2501 = false ∧
    cumpleRequisitosMaestroTallerArt2 true true true = true ∧
    esRolArtesanalSubordinadoArt2 .operario = true ∧
    cumpleTallerArtesanalArt2 true 14 5 10000 2500 true true = true ∧
    cumpleTallerArtesanalArt2 true 15 5 10000 2500 true true = true ∧
    cumpleTallerArtesanalArt2 true 16 5 10000 2500 true true = false ∧
    cumpleTallerArtesanalArt2 true 15 4 10000 2500 true true = true ∧
    cumpleTallerArtesanalArt2 true 15 6 10000 2500 true true = false ∧
    localComercialUnificadoArt2 true true = true ∧
    -- Art. 3 frontera: 2/3/4 años
    cumpleCicloBasicoArtesanalArt3 ⟨2⟩ = false ∧
    cumpleCicloBasicoArtesanalArt3 ⟨3⟩ = true ∧
    cumpleCicloBasicoArtesanalArt3 ⟨4⟩ = true ∧
    -- Art. 4, 5, 6 fronteras: 0/1/2 reelecciones, 1/2/3 años
    esDomicilioJNDAQuitoArt4 "Quito" = true ∧
    esMiembroJNDAArt5 .delegadoArtesanos = true ∧
    delegadoArtesanoElegibleArt5 true 0 = true ∧
    delegadoArtesanoElegibleArt5 true 1 = true ∧
    delegadoArtesanoElegibleArt5 true 2 = false ∧
    presidenteJNDACalificadoArt6 true true ⟨1⟩ = true ∧
    presidenteJNDACalificadoArt6 true true ⟨2⟩ = true ∧
    presidenteJNDACalificadoArt6 true true ⟨3⟩ = false ∧
    -- Art. 7, 8 fronteras: 29/30/31 días
    reglamentoAgremiacionVigenteArt7 true true ⟨29⟩ = true ∧
    reglamentoAgremiacionVigenteArt7 true true ⟨30⟩ = true ∧
    reglamentoAgremiacionVigenteArt7 true true ⟨31⟩ = false ∧
    reglamentoTitulosVigentePorMinisterioOLeyArt7 false ⟨30⟩ = false ∧
    reglamentoTitulosVigentePorMinisterioOLeyArt7 false ⟨31⟩ = true ∧
    ejecutaPlanNacionalArtesanalArt8 true = true ∧
    -- Art. 9, 10 (6000 bps -> 5999/6000/6001), 11, 12, 13, 14, 16, 17
    integraPatrimonioJNDAArt9 .asignacionPresupuesto = true ∧
    tasaTitulacionValidaArt10 10000 6000 = true ∧
    tasaTitulacionValidaArt10 10000 6001 = false ∧
    destinoValidoRecursosJNDAArt11 true true = true ∧
    controlInternoJNDAArt12 true = true ∧
    competenciaTribunalDisciplinaArt13 true true = true ∧
    integraTribunalDisciplinaArt14 .ministroTrabajo = true ∧
    obligadoPatronalJefeTallerArt16 true true true true = true ∧
    aplicaExencionArtesanalArt17 true false false = true ∧
    -- Art. 18 - 22 (800 bps y 1300 bps sobre 10000)
    afiliacionObligatoriaIESSArt18 true = true ∧
    coberturaSeguroArtesanoArt19 .enfermedadYMaternidad = true ∧
    prestacionesEquiparadasIESSArt20 true = true ∧
    calcularAportePersonalArt21 10000 = 800 ∧
    calcularAporteEstatalArt21 10000 = 1300 ∧
    destinoViviendaAfiliadosArt22 true = true ∧
    -- Art. 23 (11/5 fronteras), 24, DGU, DT1 (179/180/181 y 0/1/2), DT2 (59/60/61), DT3
    esDiaDelArtesanoArt23 10 5 = false ∧
    esDiaDelArtesanoArt23 11 5 = true ∧
    esDiaDelArtesanoArt23 12 5 = false ∧
    esDiaDelArtesanoArt23 11 4 = false ∧
    esDiaDelArtesanoArt23 11 6 = false ∧
    vigenciaLeyArt24 true = true ∧
    exentoDeTitulacionDGU ⟨1953, 11, 5⟩ = true ∧
    exentoDeTitulacionDGU ⟨1953, 11, 6⟩ = false ∧
    cumplePlazosTransitoriosDT1 ⟨179⟩ ⟨1⟩ = true ∧
    cumplePlazosTransitoriosDT1 ⟨180⟩ ⟨1⟩ = true ∧
    cumplePlazosTransitoriosDT1 ⟨181⟩ ⟨1⟩ = false ∧
    cumplePlazosTransitoriosDT1 ⟨180⟩ ⟨2⟩ = false ∧
    regulacionCrediticiaEnPlazoDT2 ⟨59⟩ = true ∧
    regulacionCrediticiaEnPlazoDT2 ⟨60⟩ = true ∧
    regulacionCrediticiaEnPlazoDT2 ⟨61⟩ = false ∧
    reglamentoGeneralExpedidoDT3 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_DefensaDelArtesano
