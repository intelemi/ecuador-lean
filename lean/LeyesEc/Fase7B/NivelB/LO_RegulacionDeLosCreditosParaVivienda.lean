import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_RegulacionDeLosCreditosParaVivienda

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para la Regulación de los Créditos para Vivienda y Vehículos**
(R.O. 732, Segundo Suplemento, 26-06-2012; 15/15 unidades).
-/

namespace LeyesEc.Fase7B.NivelB.LO_RegulacionDeLosCreditosParaVivienda

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (15/15 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-la-regulacion-de-los-creditos-para-vivienda-y-vehiculos"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 15
  , fechaVigenciaDesde := 20120626
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoDeudorCredito where
  | personaNatural
  | personaJuridica
  deriving DecidableEq, Repr, BEq

inductive TipoBienFinanciadoArt3 where
  | viviendaFamiliarUnica (hipotecaConstituida : Bool)
  | segundaVivienda
  | vehiculoFamiliarOPersonalUnico (prendaOReservaDominio : Bool)
  | vehiculoComercialOAdicional
  deriving DecidableEq, Repr, BEq

structure SolicitudCreditoArt3 where
  deudor : TipoDeudorCredito
  bien : TipoBienFinanciadoArt3
  montoInicialSBU : SBU
  deriving DecidableEq, Repr, BEq

inductive GarantiaAdicionalArt4 where
  | ninguna
  | fianzaOGarantiaSolidaria
  | garantiaRealOtroBien
  | documentoObligacionAutonomo
  | extensionMismaGarantiaParaMejoras (creditoOriginalPendiente : Bool)
  deriving DecidableEq, Repr, BEq

inductive MecanismoEjecucionArt5 where
  | remateOSubasta
  | dacionEnPago
  | reservaDominioVehiculo
  | fideicomisoGarantia
  | coactivaCooperativaViviendaPatrimonioFamiliar
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraDG5PorcentajeHipotecarioObligatorio : FormalisationBoundary :=
  { unidadId := "disposicion-general-quinta"
  , conceptoIndeterminado :=
      "Porcentaje anual de operaciones hipotecarias obligatorias respecto del patrimonio técnico constituido"
  , motivoAbstencion :=
      "El porcentaje obligatorio varía anualmente por resolución del regulador financiero en función de la naturaleza, objeto y giro de negocio de cada entidad."
  , autoridadInterprete := "Junta de Política y Regulación Financiera / Superintendencia de Bancos"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1 y Art. 3: límites de 500 SBU (vivienda) y 100 SBU (vehículos)
def topeSBUViviendaArt3 : SBU := ⟨500⟩
def topeSBUVehiculoArt3 : SBU := ⟨100⟩

def esPersonaNaturalArt1 (d : TipoDeudorCredito) : Bool :=
  match d with
  | .personaNatural => true
  | .personaJuridica => false

def amparadoPorLeyArt3 (s : SolicitudCreditoArt3) : Bool :=
  esPersonaNaturalArt1 s.deudor &&
  (match s.bien with
   | .viviendaFamiliarUnica hipoteca =>
       hipoteca && decide (s.montoInicialSBU.cantidad ≤ topeSBUViviendaArt3.cantidad)
   | .vehiculoFamiliarOPersonalUnico prendaOReserva =>
       prendaOReserva && decide (s.montoInicialSBU.cantidad ≤ topeSBUVehiculoArt3.cantidad)
   | .segundaVivienda => false
   | .vehiculoComercialOAdicional => false)

-- Art. 4: prohibición de cauciones adicionales y excepción de extensión para mejoras
def garantiaPermitidaArt4 (g : GarantiaAdicionalArt4) : Bool :=
  match g with
  | .ninguna => true
  | .extensionMismaGarantiaParaMejoras pendiente => pendiente
  | .fianzaOGarantiaSolidaria => false
  | .garantiaRealOtroBien => false
  | .documentoObligacionAutonomo => false

def clausulaCareceDeCausaLicitaArt4 (g : GarantiaAdicionalArt4) : Bool :=
  !(garantiaPermitidaArt4 g)

-- Art. 5 y Disposiciones Reformatorias 1-3: extinción total de la deuda y excedente
def deudaExtinguidaTrasEjecucionArt5
    (amparado : Bool) (_mecanismo : MecanismoEjecucionArt5) : Bool :=
  amparado

def puedePerseguirBienesPersonalesORemanentesArt5 (amparado : Bool) : Bool :=
  !amparado

def aplicaExcepcionCodigoCivilYComercioDR1a3 (amparado : Bool) : Bool :=
  amparado

def excedenteRemateParaDeudorArt5 (valorRemate deudaTotal : CentavosUSD) : CentavosUSD :=
  ⟨valorRemate.valor - deudaTotal.valor⟩

-- Disposición General Primera: cese de devengamiento de intereses
def tasaInteresTrasEmbargoOAprehensionDG1
    (embargadoOAprehendido : Bool) (tasaContractual : PuntosBase) : PuntosBase :=
  if embargadoOAprehendido then ⟨0⟩ else tasaContractual

-- Disposición General Segunda: rechazo de ejecución extranjera por remanentes
def ejecutableSentenciaExtranjeraRemanenteDG2
    (esRemanenteHipotecarioViviendaExterior persigueBienesNoCaucionadosEcuatoriano : Bool) : Bool :=
  !(esRemanenteHipotecarioViviendaExterior && persigueBienesNoCaucionadosEcuatoriano)

-- Disposición General Tercera: patrimonio familiar en cooperativas de vivienda
def ejecutableGarantiaCooperativaPatrimonioFamiliarDG3
    (adjudicadoCooperativaVivienda hipotecaConstituida : Bool) : Bool :=
  adjudicadoCooperativaVivienda && hipotecaConstituida

-- Disposición General Cuarta: portabilidad hipotecaria
def puedeOponerseATrasladoHipotecarioDG4
    (entidadOfertanteAsumePago : Bool) : Bool :=
  !entidadOfertanteAsumePago

-- Disposición General Quinta: cumplimiento de cuota hipotecaria obligatoria
def cumpleCuotaHipotecariaObligatoriaDG5
    (patrimonioTecnico : CentavosUSD) (porcentajeFijadoBps : PuntosBase)
    (carteraHipotecaria : CentavosUSD) : Bool :=
  let minimoRequerido := aplicarPuntosBase patrimonioTecnico.valor porcentajeFijadoBps
  decide (minimoRequerido ≤ carteraHipotecaria.valor)

-- Disposición Final Única
def aplicableAProcesosEnCursoYVigenteDFU
    (publicadaRO : Bool) (fechaActual fechaPublicacion : FechaCalendario) (amparado : Bool) : Bool :=
  publicadaRO && fechaLe fechaPublicacion fechaActual && amparado

-- ============================================================================
-- 5. Clasificación exhaustiva 15/15
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Ámbito subjetivo y de orden público: créditos de vivienda y vehículos contraídos por personas naturales."
    , funcionesAsociadas := ["esPersonaNaturalArt1"] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: garantizar el derecho al hábitat seguro, vivienda digna y acceso a la propiedad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Condiciones de amparo: única vivienda familiar hasta 500 SBU con hipoteca; único vehículo personal/familiar hasta 100 SBU con prenda o reserva de dominio."
    , funcionesAsociadas := ["amparadoPorLeyArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de fianzas, garantías solidarias, cauciones sobre otros bienes o títulos autónomos; excepción para extender la misma garantía a mejoras."
    , funcionesAsociadas := ["garantiaPermitidaArt4", "clausulaCareceDeCausaLicitaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Extinción total de la deuda por ejecución, remate, dación en pago o reserva de dominio, prohibiendo perseguir bienes personales y ordenando devolver excedentes."
    , funcionesAsociadas := ["deudaExtinguidaTrasEjecucionArt5", "puedePerseguirBienesPersonalesORemanentesArt5", "excedenteRemateParaDeudorArt5"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Reforma art. 2327 del Código Civil introduciendo excepción legal a la acción personal por saldo insoluto."
    , funcionesAsociadas := ["aplicaExcepcionCodigoCivilYComercioDR1a3"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_derrotable
    , resumen := "Reforma art. 2367 del Código Civil exceptuando el derecho de persecución de otros bienes en los casos de esta Ley."
    , funcionesAsociadas := ["aplicaExcepcionCodigoCivilYComercioDR1a3"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_derrotable
    , resumen := "Reforma artículos innumerados 9 y 10 de reserva de dominio del Código de Comercio para extinguir deuda."
    , funcionesAsociadas := ["aplicaExcepcionCodigoCivilYComercioDR1a3"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Cese automático del devengamiento de intereses desde el embargo, aprehensión o recuperación del bien."
    , funcionesAsociadas := ["tasaInteresTrasEmbargoOAprehensionDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Inejecutabilidad en Ecuador de sentencias o títulos extranjeros por remanentes hipotecarios contra bienes no caucionados."
    , funcionesAsociadas := ["ejecutableSentenciaExtranjeraRemanenteDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Habilitación de garantía hipotecaria y ejecución (incluso coactiva) sobre inmuebles adjudicados por cooperativas con patrimonio familiar."
    , funcionesAsociadas := ["ejecutableGarantiaCooperativaPatrimonioFamiliarDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de oponerse al traslado de crédito hipotecario cuando la institución ofertante asume el pago."
    , funcionesAsociadas := ["puedeOponerseATrasladoHipotecarioDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_mixta
    , resumen := "Fijación anual de porcentaje obligatorio de cartera hipotecaria respecto del patrimonio técnico por el regulador."
    , funcionesAsociadas := ["cumpleCuotaHipotecariaObligatoriaDG5", "fronteraDG5PorcentajeHipotecarioObligatorio"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .no_operativa
    , resumen := "Cláusula derogatoria general de todas las disposiciones legales que se opongan a la Ley."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Aplicabilidad a todos los procesos de ejecución de garantías en curso y vigencia desde publicación en R.O."
    , funcionesAsociadas := ["aplicableAProcesosEnCursoYVigenteDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_persona_juridica_nunca_amparada_art1_y_3 :
    ∀ (b : TipoBienFinanciadoArt3) (m : SBU),
      amparadoPorLeyArt3 ⟨.personaJuridica, b, m⟩ = false := by
  intro b m
  rfl

theorem thm_vivienda_sobre_500_sbu_no_amparada_art3 :
    ∀ (h : Bool) (m : SBU),
      500 < m.cantidad →
      amparadoPorLeyArt3 ⟨.personaNatural, .viviendaFamiliarUnica h, m⟩ = false := by
  intro h m hGt
  unfold amparadoPorLeyArt3 topeSBUViviendaArt3 esPersonaNaturalArt1
  have hFalse : decide (m.cantidad ≤ 500) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  cases h <;> simp [hFalse]

theorem thm_vehiculo_sobre_100_sbu_no_amparado_art3 :
    ∀ (p : Bool) (m : SBU),
      100 < m.cantidad →
      amparadoPorLeyArt3 ⟨.personaNatural, .vehiculoFamiliarOPersonalUnico p, m⟩ = false := by
  intro p m hGt
  unfold amparadoPorLeyArt3 topeSBUVehiculoArt3 esPersonaNaturalArt1
  have hFalse : decide (m.cantidad ≤ 100) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  cases p <;> simp [hFalse]

theorem thm_credito_amparado_extingue_persecucion_personal_art5 :
    ∀ (s : SolicitudCreditoArt3) (mec : MecanismoEjecucionArt5),
      amparadoPorLeyArt3 s = true →
      deudaExtinguidaTrasEjecucionArt5 (amparadoPorLeyArt3 s) mec = true ∧
      puedePerseguirBienesPersonalesORemanentesArt5 (amparadoPorLeyArt3 s) = false := by
  intro s mec h
  rw [h]
  exact ⟨rfl, rfl⟩

theorem thm_embargo_detiene_intereses_dg1 :
    ∀ (tasa : PuntosBase),
      tasaInteresTrasEmbargoOAprehensionDG1 true tasa = ⟨0⟩ := by
  intro tasa
  rfl

theorem thm_garantias_prohibidas_sin_causa_licita_art4 :
    clausulaCareceDeCausaLicitaArt4 .fianzaOGarantiaSolidaria = true ∧
    clausulaCareceDeCausaLicitaArt4 .garantiaRealOtroBien = true ∧
    clausulaCareceDeCausaLicitaArt4 .documentoObligacionAutonomo = true := by
  exact ⟨rfl, rfl, rfl⟩

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 3 vivienda: fronteras 499/500/501 SBU
    amparadoPorLeyArt3 ⟨.personaNatural, .viviendaFamiliarUnica true, ⟨499⟩⟩ = true ∧
    amparadoPorLeyArt3 ⟨.personaNatural, .viviendaFamiliarUnica true, ⟨500⟩⟩ = true ∧
    amparadoPorLeyArt3 ⟨.personaNatural, .viviendaFamiliarUnica true, ⟨501⟩⟩ = false ∧
    amparadoPorLeyArt3 ⟨.personaNatural, .viviendaFamiliarUnica false, ⟨500⟩⟩ = false ∧
    amparadoPorLeyArt3 ⟨.personaNatural, .segundaVivienda, ⟨200⟩⟩ = false ∧
    -- Art. 3 vehículo: fronteras 99/100/101 SBU
    amparadoPorLeyArt3 ⟨.personaNatural, .vehiculoFamiliarOPersonalUnico true, ⟨99⟩⟩ = true ∧
    amparadoPorLeyArt3 ⟨.personaNatural, .vehiculoFamiliarOPersonalUnico true, ⟨100⟩⟩ = true ∧
    amparadoPorLeyArt3 ⟨.personaNatural, .vehiculoFamiliarOPersonalUnico true, ⟨101⟩⟩ = false ∧
    amparadoPorLeyArt3 ⟨.personaNatural, .vehiculoComercialOAdicional, ⟨50⟩⟩ = false ∧
    -- Art. 4
    garantiaPermitidaArt4 .ninguna = true ∧
    garantiaPermitidaArt4 (.extensionMismaGarantiaParaMejoras true) = true ∧
    garantiaPermitidaArt4 (.extensionMismaGarantiaParaMejoras false) = false ∧
    clausulaCareceDeCausaLicitaArt4 .fianzaOGarantiaSolidaria = true ∧
    -- Art. 5 y DR1-3
    deudaExtinguidaTrasEjecucionArt5 true .dacionEnPago = true ∧
    puedePerseguirBienesPersonalesORemanentesArt5 true = false ∧
    aplicaExcepcionCodigoCivilYComercioDR1a3 true = true ∧
    excedenteRemateParaDeudorArt5 ⟨120000⟩ ⟨100000⟩ = ⟨20000⟩ ∧
    -- DG1-DG5 y DFU
    tasaInteresTrasEmbargoOAprehensionDG1 true ⟨850⟩ = ⟨0⟩ ∧
    tasaInteresTrasEmbargoOAprehensionDG1 false ⟨850⟩ = ⟨850⟩ ∧
    ejecutableSentenciaExtranjeraRemanenteDG2 true true = false ∧
    ejecutableGarantiaCooperativaPatrimonioFamiliarDG3 true true = true ∧
    puedeOponerseATrasladoHipotecarioDG4 true = false ∧
    puedeOponerseATrasladoHipotecarioDG4 false = true ∧
    cumpleCuotaHipotecariaObligatoriaDG5 ⟨100000⟩ ⟨1000⟩ ⟨10000⟩ = true ∧
    cumpleCuotaHipotecariaObligatoriaDG5 ⟨100000⟩ ⟨1000⟩ ⟨9999⟩ = false ∧
    aplicableAProcesosEnCursoYVigenteDFU true ⟨2012, 6, 26⟩ ⟨2012, 6, 26⟩ true = true ∧
    aplicableAProcesosEnCursoYVigenteDFU true ⟨2012, 6, 25⟩ ⟨2012, 6, 26⟩ true = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_RegulacionDeLosCreditosParaVivienda
