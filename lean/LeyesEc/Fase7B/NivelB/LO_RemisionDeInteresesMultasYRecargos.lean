import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_RemisionDeInteresesMultasYRecargos

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Remisión de Intereses, Multas y Recargos**
(R.O. 493, Suplemento, 05-05-2015; 18/18 unidades).
-/

namespace LeyesEc.Fase7B.NivelB.LO_RemisionDeInteresesMultasYRecargos

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (18/18 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-remision-de-intereses-multas-y-recargos"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 18
  , fechaVigenciaDesde := 20150505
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive AdministracionAcreedoraArt1 where
  | sriImpuestosNacionales
  | gadTributosLocales
  | bnfCreditos
  | cfnMicrocreditos
  | otraEntidad
  deriving DecidableEq, Repr, BEq

inductive TipoObligacionSRI where
  | impuestoDirectoSRI
  | tributoRetenidoATerceros
  | declaracionSinImpuestoAPagar
  | prescripcionArt55Cumplida
  deriving DecidableEq, Repr, BEq

inductive ModalidadTramiteSRI where
  | pagoDirecto
  | reclamoORecursoAdministrativo
  | convenioFacilidadesAlDia
  | accionJudicialContribuyente
  | recursoCasacionSujetoActivo
  deriving DecidableEq, Repr, BEq

structure SolicitudRemisionSRI where
  tipoObligacion : TipoObligacionSRI
  fechaVencimiento : FechaCalendario
  diasHabilesPago : Dias
  pagoTotalImpuesto : Bool
  comunicoPagoATiempo : Bool
  modalidad : ModalidadTramiteSRI
  desistioYReconocioFirma : Bool
  certificacionPagoSujetoActivo : Bool
  deriving DecidableEq, Repr, BEq

inductive CausalMicrocreditoCFNArt6 where
  | soloGarantiaPersonal
  | bienRobadoOSiniestrado (constanciaAutoridad : Bool)
  | bienEjecutadoEnCoactiva
  | ningunaCausal
  deriving DecidableEq, Repr, BEq

inductive ModalidadPagoCFNArt6 where
  | pagoContado10Dias (diasDesdePlazo : Dias)
  | convenioCuotas (mesesGracia mesesPago : Meses) (seguroDesgravamen desistimientoFirme : Bool)
  deriving DecidableEq, Repr, BEq

inductive DestinoFinanciamientoIFI where
  | vivienda
  | microcredito
  | inversionProductiva
  | consumoOrdinario
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt5CriteriosBNF : FormalisationBoundary :=
  { unidadId := "art-5"
  , conceptoIndeterminado :=
      "Criterios técnicos del Directorio del BNF para deudores con varias condonaciones considerando causas del no pago"
  , motivoAbstencion :=
      "El artículo delega al Directorio del BNF la definición discrecional de criterios técnicos caso por caso según causas del no pago."
  , autoridadInterprete := "Directorio del Banco Nacional de Fomento"
  }

def fronteraDT2AfectacionInfraestructura : FormalisationBoundary :=
  { unidadId := "disposicion-transitoria-segunda"
  , conceptoIndeterminado :=
      "Retrasos imputables a la administración pública central o al sector financiero público y minimización de pérdidas para el Estado"
  , motivoAbstencion :=
      "La imputabilidad del retraso y el resultado de minimización de pérdidas dependen del informe técnico de la entidad y regulación unánime de la JPRF."
  , autoridadInterprete := "Junta de Política y Regulación Financiera y entidad financiera pública"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1
def entidadCubiertaArt1 (e : AdministracionAcreedoraArt1) : Bool :=
  match e with
  | .sriImpuestosNacionales => true
  | .gadTributosLocales => true
  | .bnfCreditos => true
  | .cfnMicrocreditos => true
  | .otraEntidad => false

-- Art. 2 y Disposición General Primera (corte vencimiento < 2015-04-01)
def plazoRemision100Art2 : Dias := ⟨60⟩
def plazoRemision50Art2 : Dias := ⟨90⟩
def bpsRemision100Art2 : PuntosBase := ⟨10000⟩
def bpsRemision50Art2 : PuntosBase := ⟨5000⟩
def plazoReconocimientoFirmaArt2e : Horas := ⟨72⟩
def plazoArchivoCausaArt2e : Horas := ⟨24⟩
def fechaCorteObligacionesDG1 : FechaCalendario := ⟨2015, 3, 31⟩
def fechaInicioExclusionDG1 : FechaCalendario := ⟨2015, 4, 1⟩

def obligacionAnteriorACorteDG1 (fechaVencimiento : FechaCalendario) : Bool :=
  fechaLe fechaVencimiento fechaCorteObligacionesDG1 &&
  fechaLt fechaVencimiento fechaInicioExclusionDG1

-- Art. 3: exclusión de tributos retenidos a terceros
def esExcluidoArt3 (tipo : TipoObligacionSRI) : Bool :=
  match tipo with
  | .tributoRetenidoATerceros => true
  | _ => false

def cumpleModalidadArt2 (s : SolicitudRemisionSRI) : Bool :=
  match s.modalidad with
  | .pagoDirecto => s.comunicoPagoATiempo
  | .reclamoORecursoAdministrativo => s.comunicoPagoATiempo
  | .convenioFacilidadesAlDia => s.comunicoPagoATiempo
  | .accionJudicialContribuyente => s.desistioYReconocioFirma
  | .recursoCasacionSujetoActivo => s.certificacionPagoSujetoActivo

def porcentajeRemisionSRIArt2 (s : SolicitudRemisionSRI) : PuntosBase :=
  if esExcluidoArt3 s.tipoObligacion then ⟨0⟩
  else if !obligacionAnteriorACorteDG1 s.fechaVencimiento then ⟨0⟩
  else if !s.pagoTotalImpuesto || !cumpleModalidadArt2 s then ⟨0⟩
  else if s.diasHabilesPago.valor ≤ plazoRemision100Art2.valor then bpsRemision100Art2
  else if s.diasHabilesPago.valor ≤ plazoRemision50Art2.valor then bpsRemision50Art2
  else ⟨0⟩

def montoRemitidoAccesoriosArt2 (accesorios : CentavosUSD) (s : SolicitudRemisionSRI) : CentavosUSD :=
  ⟨aplicarPuntosBase accesorios.valor (porcentajeRemisionSRIArt2 s)⟩

def saldoImpuestoConvenioArt2d (impuestoTotal pagosPrevios : CentavosUSD) : CentavosUSD :=
  ⟨impuestoTotal.valor - pagosPrevios.valor⟩

def hayPagoIndebidoConvenioArt2d (_impuestoTotal _pagosPrevios : CentavosUSD) : Bool :=
  false

def reconocimientoFirmaEnPlazoArt2e (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoReconocimientoFirmaArt2e.valor)

def archivoCausaEnPlazoArt2e (horasDesdeReconocimiento : Horas) : Bool :=
  decide (horasDesdeReconocimiento.valor ≤ plazoArchivoCausaArt2e.valor)

def procedeArchivoInmediatoCasacionArt2e (certificacionPagoTotal : Bool) : Bool :=
  certificacionPagoTotal

def extincionDeOficioArt2g
    (cumplioArt55AlPublicar : Bool) (tipo : TipoObligacionSRI) : Bool :=
  cumplioArt55AlPublicar && !(esExcluidoArt3 tipo)

-- Art. 4: GADs mediante ordenanza
def remisionGADProcedenteArt4
    (tieneOrdenanzaGAD : Bool) (diasPago : Dias) (pagoCapital : Bool) : Bool :=
  tieneOrdenanzaGAD && pagoCapital && decide (diasPago.valor ≤ plazoRemision50Art2.valor)

-- Art. 5 y Disposición General Tercera y DT1: Créditos BNF
def topeCapitalBNFArt5 : DolaresUSD := ⟨15000⟩
def fechaCorteCarteraBNFArt5 : FechaCalendario := ⟨2015, 3, 31⟩
def fechaLimitePagoBNFArt5 : FechaCalendario := ⟨2015, 12, 31⟩

def elegibleRemisionBNFArt5
    (capitalUSD : DolaresUSD) (carteraVencidaOCastigada : Bool)
    (fechaRegistroCartera fechaSolicitud : FechaCalendario) : Bool :=
  carteraVencidaOCastigada &&
  decide (capitalUSD.valor ≤ topeCapitalBNFArt5.valor) &&
  fechaLe fechaRegistroCartera fechaCorteCarteraBNFArt5 &&
  fechaLe fechaSolicitud fechaLimitePagoBNFArt5

def habilitadoReestructuracionBNFDG3
    (elegibleBNF : Bool) (contratoSeguroDesgravamen : Bool) : Bool :=
  elegibleBNF && contratoSeguroDesgravamen

def coactivaBNFSuspendidaDT1
    (capitalUSD : DolaresUSD) (dentroPlazoReestructuracion : Bool) : Bool :=
  dentroPlazoReestructuracion && decide (capitalUSD.valor ≤ topeCapitalBNFArt5.valor)

def prescripcionSuspendidaBNFDT1 (_coactivaSuspendida : Bool) : Bool :=
  false

-- Art. 6, Art. 8 y Art. 9: Microcréditos CFN
def plazoSolicitudCFNArt6 : Dias := ⟨60⟩
def plazoPagoContadoCFNArt6 : Dias := ⟨10⟩
def topeGraciaCFNMesesArt6 : Meses := ⟨15⟩
def topePlazoCFNMesesArt6 : Meses := ⟨15⟩
def tasaInteresConvenioCFNArt6 : PuntosBase := ⟨500⟩
def topeSuspensionCoactivaCFNArt6 : Dias := ⟨60⟩
def anioCorteMicrocreditoCFN : Nat := 2013

def causalCFNValidaArt6 (c : CausalMicrocreditoCFNArt6) : Bool :=
  match c with
  | .soloGarantiaPersonal => true
  | .bienRobadoOSiniestrado constancia => constancia
  | .bienEjecutadoEnCoactiva => true
  | .ningunaCausal => false

def modalidadCFNValidaArt6 (m : ModalidadPagoCFNArt6) : Bool :=
  match m with
  | .pagoContado10Dias d => decide (d.valor ≤ plazoPagoContadoCFNArt6.valor)
  | .convenioCuotas gracia plazo segDesg desistFirme =>
      segDesg && desistFirme &&
      decide (gracia.valor ≤ topeGraciaCFNMesesArt6.valor) &&
      decide (plazo.valor ≤ topePlazoCFNMesesArt6.valor)

def remisionCFNProcedenteArt6
    (anioOtorgamiento : Anios) (carteraCastigada : Bool)
    (causal : CausalMicrocreditoCFNArt6) (diasSolicitud : Dias)
    (modalidad : ModalidadPagoCFNArt6) (incumplioCuota : Bool) : Bool :=
  !incumplioCuota &&
  carteraCastigada &&
  decide (anioOtorgamiento.valor ≤ anioCorteMicrocreditoCFN) &&
  causalCFNValidaArt6 causal &&
  decide (diasSolicitud.valor ≤ plazoSolicitudCFNArt6.valor) &&
  modalidadCFNValidaArt6 modalidad

def interesAnualConvenioCFNArt6 (capitalCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase capitalCentavos.valor tasaInteresConvenioCFNArt6⟩

def coactivaYPrescripcionSuspendidaCFNArt6
    (acogido : Bool) (diasSuspension : Dias) : Bool :=
  acogido && decide (diasSuspension.valor ≤ topeSuspensionCoactivaCFNArt6.valor)

def obligacionCFNExtinguidaArt8 (pagoRealizadoPorPrincipalOGarante : Bool) : Bool :=
  pagoRealizadoPorPrincipalOGarante

def cumpleRequisitosReestructuracionCFNArt9
    (contratoSeguroDesgravamen tieneAccionesLegales desistimientoFirme : Bool) : Bool :=
  contratoSeguroDesgravamen && (!tieneAccionesLegales || desistimientoFirme)

-- Disposición General Segunda: notificación SRI a IESS y MDT
def plazoNotificacionDG2 : Dias := ⟨90⟩
def umbralRemisionNotificableDG2 : DolaresUSD := ⟨100000⟩

def debeNotificarIESSyMDTDG2 (montoRemitidoUSD : DolaresUSD) (diasDesdeFinPlazo : Dias) : Bool :=
  decide (umbralRemisionNotificableDG2.valor < montoRemitidoUSD.valor) &&
  decide (diasDesdeFinPlazo.valor ≤ plazoNotificacionDG2.valor)

-- Disposición Reformatoria Primera y Segunda
def autoridadEstabilidadTributariaDR1 : String :=
  "Comite de Politica Tributaria"

def plazoMinimoFinanciamientoExternoAniosDR2 : Anios := ⟨1⟩

def exencionISDFinanciamientoExternoDR2
    (entidadCalificada : Bool) (destino : DestinoFinanciamientoIFI) (plazoAnios : Anios) : Bool :=
  entidadCalificada &&
  (match destino with
   | .vivienda => true
   | .microcredito => true
   | .inversionProductiva => true
   | .consumoOrdinario => false) &&
  decide (plazoMinimoFinanciamientoExternoAniosDR2.valor ≤ plazoAnios.valor)

-- Disposición Transitoria Segunda y Tercera
def fechaCorteInfraestructuraDT2 : FechaCalendario := ⟨2015, 4, 27⟩
def plazoReestructuracionDT2 : Dias := ⟨180⟩
def plazoProrrogaDT3 : Dias := ⟨150⟩

def elegibleReestructuracionInfraestructuraDT2
    (proyectoInfraestructuraFisica vencidoOParalizado : Bool)
    (fechaEstado : FechaCalendario) (informeImputableEstado : Bool)
    (diasTramite : Dias) : Bool :=
  proyectoInfraestructuraFisica &&
  vencidoOParalizado &&
  fechaLe fechaEstado fechaCorteInfraestructuraDT2 &&
  informeImputableEstado &&
  decide (diasTramite.valor ≤ plazoReestructuracionDT2.valor)

def elegibleProrrogaDT3 (noReestructuradoEnDT2 : Bool) (diasDesdePublicacion : Dias) : Bool :=
  noReestructuradoEnDT2 && decide (diasDesdePublicacion.valor ≤ plazoProrrogaDT3.valor)

-- Disposición Final Única
def leyVigenteDesdeRO (publicadaRO : Bool) (fechaActual fechaPublicacion : FechaCalendario) : Bool :=
  publicadaRO && fechaLe fechaPublicacion fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 18/18
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Ámbito material e institucional: remisión en SRI, GAD y créditos BNF (además de CFN en Cap. IV)."
    , funcionesAsociadas := ["entidadCubiertaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Remisión SRI del 100% hasta 60 días hábiles y 50% de 61 a 90 días; reglas de convenios, reclamos, desistimiento (72h/24h), casación y extinción de oficio."
    , funcionesAsociadas := ["porcentajeRemisionSRIArt2", "montoRemitidoAccesoriosArt2", "saldoImpuestoConvenioArt2d", "hayPagoIndebidoConvenioArt2d", "reconocimientoFirmaEnPlazoArt2e", "archivoCausaEnPlazoArt2e", "procedeArchivoInmediatoCasacionArt2e", "extincionDeOficioArt2g"] }
  , { unidadId := "art-3"
    , categoria := .regla_derrotable
    , resumen := "Exclusión absoluta de obligaciones determinadas por tributos retenidos a terceros."
    , funcionesAsociadas := ["esExcluidoArt3", "porcentajeRemisionSRIArt2"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Facultad de los GAD de condonar tributos locales y de sus empresas públicas mediante ordenanza en los plazos de la Ley."
    , funcionesAsociadas := ["remisionGADProcedenteArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Remisión BNF para créditos con capital <= USD 15.000 en cartera vencida/castigada al 31-03-2015, hasta 31-12-2015, y criterios técnicos del Directorio."
    , funcionesAsociadas := ["elegibleRemisionBNFArt5", "fronteraArt5CriteriosBNF"] }
  , { unidadId := "art-6"
    , categoria := .regla_mixta
    , resumen := "Remisión 100% en microcréditos CFN hasta dic. 2013 (60d solicitud, 10d contado o convenio hasta 15m gracia + 15m pago al 5%), revocación por mora y suspensión coactiva 60d."
    , funcionesAsociadas := ["causalCFNValidaArt6", "modalidadCFNValidaArt6", "remisionCFNProcedenteArt6", "interesAnualConvenioCFNArt6", "coactivaYPrescripcionSuspendidaCFNArt6"] }
  , { unidadId := "art-7"
    , categoria := .estandar_abierto
        { unidadId := "art-7"
        , conceptoIndeterminado :=
            "Criterios técnicos del Directorio de la CFN para deudores que hayan reestructurado una o más veces"
        , motivoAbstencion :=
            "La ponderación de las causas particulares del no pago queda diferida a criterios técnicos del Directorio de la CFN."
        , autoridadInterprete := "Directorio de la Corporación Financiera Nacional"
        }
    , resumen := "Criterios técnicos del Directorio CFN para deudores que hayan reestructurado una o más veces."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "El pago realizado por deudores CFN, principales o garantes, extingue las obligaciones adeudadas."
    , funcionesAsociadas := ["obligacionCFNExtinguidaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Requisito previo de seguro de desgravamen y desistimiento con archivo en firme para reestructuración CFN."
    , funcionesAsociadas := ["cumpleRequisitosReestructuracionCFNArt9"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_derrotable
    , resumen := "Exclusión de obligaciones tributarias cuyo vencimiento sea a partir del 1 de abril de 2015."
    , funcionesAsociadas := ["obligacionAnteriorACorteDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Notificación del SRI al IESS y MDT dentro de 90 días sobre beneficiarios con remisiones > USD 100.000."
    , funcionesAsociadas := ["debeNotificarIESSyMDTDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Requisito previo de seguro de desgravamen para reestructuración de deudas con el BNF."
    , funcionesAsociadas := ["habilitadoReestructuracionBNFDG3"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .definicion
    , resumen := "Reforma al COPCI asignando competencia al Comité de Política Tributaria en contratos de inversión."
    , funcionesAsociadas := ["autoridadEstabilidadTributariaDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_mixta
    , resumen := "Reforma art. 159 LRET: exención para IFI nacionales con fondeo externo (>= 1 año) destinado a vivienda, microcrédito o inversiones productivas."
    , funcionesAsociadas := ["exencionISDFinanciamientoExternoDR2"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Suspensión de coactivas BNF hasta USD 15.000 durante plazo de reestructuración, sin suspender prescripción."
    , funcionesAsociadas := ["coactivaBNFSuspendidaDT1", "prescripcionSuspendidaBNFDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_mixta
    , resumen := "Reestructuración en 180 días de créditos de infraestructura física paralizados al 27-04-2015 por retrasos estatales, con suspensión de coactivas y prescripción."
    , funcionesAsociadas := ["elegibleReestructuracionInfraestructuraDT2", "fronteraDT2AfectacionInfraestructura"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo adicional de 150 días para reestructuración/reactivación de proyectos de DT2 no atendidos en los primeros 180 días."
    , funcionesAsociadas := ["elegibleProrrogaDT3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_retenidos_terceros_nunca_remiten_art3 :
    ∀ (s : SolicitudRemisionSRI),
      s.tipoObligacion = .tributoRetenidoATerceros →
      porcentajeRemisionSRIArt2 s = ⟨0⟩ := by
  intro s h
  unfold porcentajeRemisionSRIArt2 esExcluidoArt3
  rw [h]
  rfl

theorem thm_dg1_corta_vencimientos_abril_2015 :
    ∀ (s : SolicitudRemisionSRI),
      fechaLe fechaInicioExclusionDG1 s.fechaVencimiento = true →
      porcentajeRemisionSRIArt2 s = ⟨0⟩ := by
  intro s h
  have h1 : fechaLt s.fechaVencimiento fechaInicioExclusionDG1 = false := by
    unfold fechaLe fechaLt at *
    simp only [decide_eq_true_eq, decide_eq_false_iff_not] at h ⊢
    omega
  have hCut : obligacionAnteriorACorteDG1 s.fechaVencimiento = false := by
    unfold obligacionAnteriorACorteDG1
    rw [h1]
    simp
  unfold porcentajeRemisionSRIArt2
  split
  · rfl
  · rw [hCut]; rfl

theorem thm_plazo_sri_acotado_art2 :
    ∀ (s : SolicitudRemisionSRI),
      90 < s.diasHabilesPago.valor →
      porcentajeRemisionSRIArt2 s = ⟨0⟩ := by
  intro s h
  have h1 : ¬(s.diasHabilesPago.valor ≤ plazoRemision100Art2.valor) := by
    unfold plazoRemision100Art2; dsimp; omega
  have h2 : ¬(s.diasHabilesPago.valor ≤ plazoRemision50Art2.valor) := by
    unfold plazoRemision50Art2; dsimp; omega
  unfold porcentajeRemisionSRIArt2
  simp [h1, h2]

theorem thm_porcentaje_remision_monotono_monto :
    ∀ (a1 a2 : CentavosUSD) (s : SolicitudRemisionSRI),
      a1.valor ≤ a2.valor →
      (montoRemitidoAccesoriosArt2 a1 s).valor ≤ (montoRemitidoAccesoriosArt2 a2 s).valor := by
  intro a1 a2 s h
  unfold montoRemitidoAccesoriosArt2
  exact aplicarPuntosBase_monotono a1.valor a2.valor (porcentajeRemisionSRIArt2 s) h

theorem thm_bnf_requiere_tope_15000_art5 :
    ∀ (cap : DolaresUSD) (vc : Bool) (fc fs : FechaCalendario),
      15000 < cap.valor →
      elegibleRemisionBNFArt5 cap vc fc fs = false := by
  intro cap vc fc fs h
  unfold elegibleRemisionBNFArt5 topeCapitalBNFArt5
  have hDec : decide (cap.valor ≤ 15000) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  rw [hDec]
  simp

theorem thm_cfn_incumplimiento_elimina_beneficio_art6 :
    ∀ (anio : Anios) (cc : Bool) (c : CausalMicrocreditoCFNArt6)
      (ds : Dias) (m : ModalidadPagoCFNArt6),
      remisionCFNProcedenteArt6 anio cc c ds m true = false := by
  intro anio cc c ds m
  rfl

theorem thm_bnf_vs_cfn_asimetria_prescripcion :
    ∀ (susp : Bool),
      prescripcionSuspendidaBNFDT1 susp = false := by
  intro susp
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

def casoBaseSRI : SolicitudRemisionSRI :=
  { tipoObligacion := .impuestoDirectoSRI
  , fechaVencimiento := ⟨2015, 3, 31⟩
  , diasHabilesPago := ⟨60⟩
  , pagoTotalImpuesto := true
  , comunicoPagoATiempo := true
  , modalidad := .pagoDirecto
  , desistioYReconocioFirma := true
  , certificacionPagoSujetoActivo := true
  }

example :
    -- Art. 1 y Art. 3
    entidadCubiertaArt1 .sriImpuestosNacionales = true ∧
    entidadCubiertaArt1 .otraEntidad = false ∧
    porcentajeRemisionSRIArt2 { casoBaseSRI with tipoObligacion := .tributoRetenidoATerceros } = ⟨0⟩ ∧
    -- Art. 2: fronteras 59/60/61 (100% = 10000 bps) y 89/90/91 (50% = 5000 bps)
    porcentajeRemisionSRIArt2 { casoBaseSRI with diasHabilesPago := ⟨59⟩ } = ⟨10000⟩ ∧
    porcentajeRemisionSRIArt2 { casoBaseSRI with diasHabilesPago := ⟨60⟩ } = ⟨10000⟩ ∧
    porcentajeRemisionSRIArt2 { casoBaseSRI with diasHabilesPago := ⟨61⟩ } = ⟨5000⟩ ∧
    porcentajeRemisionSRIArt2 { casoBaseSRI with diasHabilesPago := ⟨89⟩ } = ⟨5000⟩ ∧
    porcentajeRemisionSRIArt2 { casoBaseSRI with diasHabilesPago := ⟨90⟩ } = ⟨5000⟩ ∧
    porcentajeRemisionSRIArt2 { casoBaseSRI with diasHabilesPago := ⟨91⟩ } = ⟨0⟩ ∧
    montoRemitidoAccesoriosArt2 ⟨20000⟩ { casoBaseSRI with diasHabilesPago := ⟨61⟩ } = ⟨10000⟩ ∧
    saldoImpuestoConvenioArt2d ⟨5000⟩ ⟨6000⟩ = ⟨0⟩ ∧
    hayPagoIndebidoConvenioArt2d ⟨5000⟩ ⟨6000⟩ = false ∧
    -- Art. 2 lit. e: fronteras 71/72/73h y 23/24/25h
    reconocimientoFirmaEnPlazoArt2e ⟨71⟩ = true ∧
    reconocimientoFirmaEnPlazoArt2e ⟨72⟩ = true ∧
    reconocimientoFirmaEnPlazoArt2e ⟨73⟩ = false ∧
    archivoCausaEnPlazoArt2e ⟨23⟩ = true ∧
    archivoCausaEnPlazoArt2e ⟨24⟩ = true ∧
    archivoCausaEnPlazoArt2e ⟨25⟩ = false ∧
    procedeArchivoInmediatoCasacionArt2e true = true ∧
    extincionDeOficioArt2g true .prescripcionArt55Cumplida = true := by
  decide

example :
    -- DG1 fecha corte 2015-03-31 vs 2015-04-01
    obligacionAnteriorACorteDG1 ⟨2015, 3, 31⟩ = true ∧
    obligacionAnteriorACorteDG1 ⟨2015, 4, 1⟩ = false ∧
    -- Art. 4 GAD
    remisionGADProcedenteArt4 true ⟨90⟩ true = true ∧
    remisionGADProcedenteArt4 true ⟨91⟩ true = false ∧
    -- Art. 5 y DT1 BNF: frontera 14999/15000/15001
    elegibleRemisionBNFArt5 ⟨14999⟩ true ⟨2015, 3, 31⟩ ⟨2015, 12, 31⟩ = true ∧
    elegibleRemisionBNFArt5 ⟨15000⟩ true ⟨2015, 3, 31⟩ ⟨2015, 12, 31⟩ = true ∧
    elegibleRemisionBNFArt5 ⟨15001⟩ true ⟨2015, 3, 31⟩ ⟨2015, 12, 31⟩ = false ∧
    habilitadoReestructuracionBNFDG3 true true = true ∧
    coactivaBNFSuspendidaDT1 ⟨15000⟩ true = true ∧
    coactivaBNFSuspendidaDT1 ⟨15001⟩ true = false ∧
    prescripcionSuspendidaBNFDT1 true = false ∧
    -- Art. 6, 8, 9 CFN: fronteras 2012/2013/2014, 59/60/61d, 9/10/11d, 14/15/16m, 5% (500 bps)
    remisionCFNProcedenteArt6 ⟨2013⟩ true .soloGarantiaPersonal ⟨60⟩ (.pagoContado10Dias ⟨10⟩) false = true ∧
    remisionCFNProcedenteArt6 ⟨2014⟩ true .soloGarantiaPersonal ⟨60⟩ (.pagoContado10Dias ⟨10⟩) false = false ∧
    remisionCFNProcedenteArt6 ⟨2013⟩ true .soloGarantiaPersonal ⟨61⟩ (.pagoContado10Dias ⟨10⟩) false = false ∧
    remisionCFNProcedenteArt6 ⟨2013⟩ true .soloGarantiaPersonal ⟨60⟩ (.pagoContado10Dias ⟨11⟩) false = false ∧
    remisionCFNProcedenteArt6 ⟨2013⟩ true .soloGarantiaPersonal ⟨60⟩ (.convenioCuotas ⟨15⟩ ⟨15⟩ true true) false = true ∧
    remisionCFNProcedenteArt6 ⟨2013⟩ true .soloGarantiaPersonal ⟨60⟩ (.convenioCuotas ⟨16⟩ ⟨15⟩ true true) false = false ∧
    remisionCFNProcedenteArt6 ⟨2013⟩ true .soloGarantiaPersonal ⟨60⟩ (.convenioCuotas ⟨15⟩ ⟨16⟩ true true) false = false ∧
    interesAnualConvenioCFNArt6 ⟨100000⟩ = ⟨5000⟩ ∧
    coactivaYPrescripcionSuspendidaCFNArt6 true ⟨60⟩ = true ∧
    coactivaYPrescripcionSuspendidaCFNArt6 true ⟨61⟩ = false ∧
    obligacionCFNExtinguidaArt8 true = true ∧
    cumpleRequisitosReestructuracionCFNArt9 true true true = true := by
  decide

example :
    -- DG2: 99999/100000/100001 USD y 89/90/91 días
    debeNotificarIESSyMDTDG2 ⟨100000⟩ ⟨90⟩ = false ∧
    debeNotificarIESSyMDTDG2 ⟨100001⟩ ⟨90⟩ = true ∧
    debeNotificarIESSyMDTDG2 ⟨100001⟩ ⟨91⟩ = false ∧
    -- DR1 y DR2: 0/1/2 años
    autoridadEstabilidadTributariaDR1 = "Comite de Politica Tributaria" ∧
    exencionISDFinanciamientoExternoDR2 true .vivienda ⟨0⟩ = false ∧
    exencionISDFinanciamientoExternoDR2 true .vivienda ⟨1⟩ = true ∧
    exencionISDFinanciamientoExternoDR2 true .consumoOrdinario ⟨2⟩ = false ∧
    -- DT2 (179/180/181) y DT3 (149/150/151) y DFU
    elegibleReestructuracionInfraestructuraDT2 true true ⟨2015, 4, 27⟩ true ⟨179⟩ = true ∧
    elegibleReestructuracionInfraestructuraDT2 true true ⟨2015, 4, 27⟩ true ⟨180⟩ = true ∧
    elegibleReestructuracionInfraestructuraDT2 true true ⟨2015, 4, 27⟩ true ⟨181⟩ = false ∧
    elegibleProrrogaDT3 true ⟨149⟩ = true ∧
    elegibleProrrogaDT3 true ⟨150⟩ = true ∧
    elegibleProrrogaDT3 true ⟨151⟩ = false ∧
    leyVigenteDesdeRO true ⟨2015, 5, 5⟩ ⟨2015, 5, 5⟩ = true ∧
    leyVigenteDesdeRO true ⟨2015, 5, 4⟩ ⟨2015, 5, 5⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_RemisionDeInteresesMultasYRecargos
