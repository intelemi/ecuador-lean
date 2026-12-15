import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COPCI.Bloque02

Formalización granular integral de las 106 unidades del Bloque02 del
**Código Orgánico de la Producción, Comercio e Inversiones (COPCI)**
(`codigo-organico-de-la-produccion-comercio-e-inversiones`):
- Política comercial exterior, COMEX, insumos agrobiológicos (exoneración 50 %), tarifas arancelarias, medidas no arancelarias, nomenclatura y normas de origen (Arts. 70–87)
- Defensa comercial (antidumping/compensatorios hasta 5 años, salvaguardias 4 + 4 años, devolución de provisionales), fomento exportador e industrias básicas (Arts. 88–95.1)
- Facilitación aduanera: territorio, obligación aduanera, tributos, exigibilidad, pago en 2 días hábiles, prescripción en 5 años (no de oficio), reclamo en 20/90 días, revisión en 120 días, exenciones, transferencia tras 5 años (Arts. 103–128)
- Control aduanero, abandono tácito (20 días / 25 días hábiles) y definitivo (2da fecha, 5 días viajero, 15 días riesgo con +20 % y subasta 90 días, 1 mes turista), regímenes aduaneros, prenda aduanera, garantías, infracciones y medidas preventivas ≤ 3 días (Arts. 129–176).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COPCI.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-la-produccion-comercio-e-inversiones"
def codigoPadre : String := "COPCI"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-70", "art-71", "art-72", "art-72-innum-1", "art-72-innum-2", "art-73", "art-74", "art-75"
  , "art-76", "art-77", "art-78", "art-79", "art-79-1", "art-80", "art-81", "art-82"
  , "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90"
  , "art-91", "art-92", "art-93", "art-94", "art-95", "art-95-innum-1", "art-103", "art-104"
  , "art-105", "art-106", "art-107", "art-108", "art-109", "art-111", "art-112", "art-113"
  , "art-114", "art-115", "art-116", "art-117", "art-118", "art-119", "art-120", "art-121"
  , "art-122", "art-123", "art-124", "art-125", "art-125-1", "art-126", "art-127", "art-128"
  , "art-129", "art-130", "art-131", "art-132", "art-133", "art-134", "art-135", "art-136"
  , "art-137", "art-138", "art-139", "art-140", "art-141", "art-142", "art-143", "art-144"
  , "art-144-1", "art-146", "art-146-innum-1", "art-147", "art-148", "art-149", "art-150", "art-151"
  , "art-152", "art-153", "art-154", "art-155", "art-156", "art-157", "art-157-1", "art-158"
  , "art-159", "art-160", "art-161", "art-162", "art-163", "art-164", "art-165", "art-166"
  , "art-167", "art-168", "art-169", "art-170", "art-171", "art-172", "art-173", "art-174"
  , "art-175", "art-176"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ToxicidadAgroquimicoArt72_1 where
  | bajaOModerada
  | altamenteToxico
  | extremadamenteToxico
  deriving DecidableEq, Repr, BEq

inductive ModalidadTarifaArancelArt76 where
  | adValorem (bps : PuntosBase)
  | especifico (centavosPorUnidad : CentavosUSD)
  | mixto (bps : PuntosBase) (centavosPorUnidad : CentavosUSD)
  deriving DecidableEq, Repr, BEq

inductive MedidaDefensaComercialArt89 where
  | antidumping
  | compensatoria
  | salvaguardia
  deriving DecidableEq, Repr, BEq

inductive GravamenComercioExteriorArt108 where
  | derechoArancelario
  | impuestoLeyIngresoSalida
  | tasaServicioAduanero
  | recargoDefensaComercial
  deriving DecidableEq, Repr, BEq

inductive OperacionMomentoAduaneroArt112 where
  | cumplimientoObligacion
  | docAcompanamientoImportacion
  | docAcompanamientoExportacion
  | tributoImportacionConsumo
  | tributoExportacion
  deriving DecidableEq, Repr, BEq

inductive HitoMomentoAduaneroArt112 where
  | fechaAceptacionDeclaracion
  | fechaEmbarqueUltimoViaje
  | fechaIngresoZonaPrimaria
  deriving DecidableEq, Repr, BEq

inductive TipoObligacionExigibleArt113 where
  | declaracionAduanera
  | tasaServicio
  | liquidacionComplementariaOActo
  deriving DecidableEq, Repr, BEq

inductive CausalPerdidaMercanciaArt122 where
  | casoFortuitoOFuerzaMayorAceptada
  | sustraccionHurtoORoboNacional
  deriving DecidableEq, Repr, BEq

inductive TipoImpugnacionAduaneraArt124 where
  | reclamoAdministrativo
  | recursoRevision
  deriving DecidableEq, Repr, BEq

inductive CausalAbandonoDefinitivoArt143 where
  | noSubsanadoTacito
  | ausenciaSegundaFechaAforo
  | viajeroNoRetirado
  | riesgoIntegralNoJustificado
  | vehiculoTuristaRetenido
  deriving DecidableEq, Repr, BEq

inductive RegimenAduaneroArt169 where
  | importacionConsumo
  | suspensivoOLiberatorio
  deriving DecidableEq, Repr, BEq

inductive MedidaPreventivaAduaneraArt176 where
  | inmovilizacion
  | retencionProvisional
  | aprehension
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes legales y funciones ejecutables puras y totales
-- ============================================================================

def bpsExoneracionAgroInsumosArt72_2 : PuntosBase := ⟨5000⟩
def plazoMaxAntidumpingAniosArt89 : Anios := ⟨5⟩
def plazoBaseSalvaguardiaAniosArt89 : Anios := ⟨4⟩
def plazoProrrogaSalvaguardiaAniosArt89 : Anios := ⟨4⟩
def plazoPagoTributosDiasHabilesArt116 : Dias := ⟨2⟩
def plazoPrescripcionAduaneraAniosArt120 : Anios := ⟨5⟩
def plazoReclamoMedioTransporteDiasArt123 : Dias := ⟨90⟩
def terminoReclamoAdminDiasArt124 : Dias := ⟨20⟩
def plazoResolucionReclamoDiasArt124 : Dias := ⟨90⟩
def plazoResolucionRevisionDiasArt124 : Dias := ⟨120⟩
def umbralCapitalPublicoBpsArt125 : PuntosBase := ⟨5000⟩
def aniosTransferenciaLibreArt127 : Anios := ⟨5⟩
def mesesTransferenciaLibreArt127 : Meses := ⟨60⟩
def terminoPagoAbandonoTacitoDiasArt142 : Dias := ⟨20⟩
def plazoSubsanacionAbandonoDiasHabilesArt142 : Dias := ⟨25⟩
def plazoSubsanacionLitADiasArt143 : Dias := ⟨25⟩
def numFechaAforoAbandonoArt143 : Nat := 2
def terminoRetiroViajeroDiasArt143 : Dias := ⟨5⟩
def terminoJustificacionRiesgoDiasArt143 : Dias := ⟨15⟩
def incrementoAbandonoRiesgoBpsArt143 : PuntosBase := ⟨2000⟩
def terminoSubastaAbandonoDiasArt143 : Dias := ⟨90⟩
def plazoRecuperacionVehiculoTuristaMesesArt143 : Meses := ⟨1⟩
def plazoMaxMedidaPreventivaDiasArt176 : Dias := ⟨3⟩

/-- Art. 71 COPCI: conformación del COMEX con Presidencia del Ministerio rector (voto dirimente)
    y rango mínimo de subsecretario para los delegados. -/
def composicionComexValidaArt71 (presideMinisterioRector rangoMinimoSubsecretario : Bool) : Bool :=
  presideMinisterioRector && rangoMinimoSubsecretario

/-- Art. 72 innum. 1 COPCI: autorización previa al embarque para insumos agrobiológicos y
    prohibición de productos altamente o extremadamente tóxicos. -/
def importacionAgroquimicoPermitidaArt72_1
    (tox : ToxicidadAgroquimicoArt72_1) (autorizadoPrevioEmbarque : Bool) : Bool :=
  match tox with
  | .bajaOModerada => autorizadoPrevioEmbarque
  | .altamenteToxico | .extremadamenteToxico => false

/-- Art. 72 innum. 2 COPCI: exoneración del 50 % de la tasa de registro e importación para
    asociaciones agrícolas o de economía popular y solidaria. -/
def montoTasaAgroInsumoArt72_2 (tasaBase : CentavosUSD) (esAsociacionAgricolaOEps : Bool) : CentavosUSD :=
  if esAsociacionAgricolaOEps then
    ⟨tasaBase.valor - aplicarPuntosBase tasaBase.valor bpsExoneracionAgroInsumosArt72_2⟩
  else tasaBase

/-- Art. 73 COPCI: obligatoriedad de resoluciones generales del COMEX tras su publicación en el
    Registro Oficial. -/
def resolucionComexObligatoriaArt73 (publicadaEnRegistroOficial : Bool) : Bool :=
  publicadaEnRegistroOficial

/-- Art. 74 COPCI: prohibición a ministerios de aplicar medidas comerciales administrativas o
    técnicas sin coordinación previa con el COMEX. -/
def medidaTecnicaComercioValidaArt74 (coordinadaPreviamenteConComex : Bool) : Bool :=
  coordinadaPreviamenteConComex

/-- Art. 76 COPCI: cálculo del arancel según modalidad ad-valórem, específica o mixta. -/
def calcularArancelModalidadArt76
    (mod : ModalidadTarifaArancelArt76) (valorAduana : CentavosUSD) (unidades : Nat) : CentavosUSD :=
  match mod with
  | .adValorem bps => ⟨aplicarPuntosBase valorAduana.valor bps⟩
  | .especifico unit => ⟨unidades * unit.valor⟩
  | .mixto bps unit => ⟨aplicarPuntosBase valorAduana.valor bps + unidades * unit.valor⟩

/-- Art. 77 COPCI: liquidación de contingente arancelario diferenciando cantidad dentro de cupo y
    excedente fuera de cupo. -/
def calcularContingenteArancelarioArt77
    (cantidad cupo : Nat) (tarifaCupo tarifaExceso : CentavosUSD) : CentavosUSD :=
  let dentro := min cantidad cupo
  let fuera := cantidad - dentro
  ⟨dentro * tarifaCupo.valor + fuera * tarifaExceso.valor⟩

/-- Art. 78 COPCI: validez de medidas no arancelarias del COMEX dentro de causales habilitadas. -/
def medidaNoArancelariaComexValidaArt78 (enCausalArt78 : Bool) : Bool :=
  enCausalArt78

/-- Art. 79 COPCI: restricción no arancelaria a la exportación conforme causales y acuerdos. -/
def restriccionExportacionPermitidaArt79 (enCausalArt79 compatibleAcuerdos : Bool) : Bool :=
  enCausalArt79 && compatibleAcuerdos

/-- Art. 79.1 COPCI: vigilancia previa a la importación basada en análisis técnico de amenaza de
    perjuicio, observancia de acuerdos y disponibilidad presupuestaria. -/
def vigilanciaPreviaImportacionValidaArt79_1
    (analisisTecnicoAmenaza compatibleAcuerdos disponibilidadPresupuestaria : Bool) : Bool :=
  analisisTecnicoAmenaza && compatibleAcuerdos && disponibilidadPresupuestaria

/-- Art. 81 COPCI: validez jurídica de trámites y notificaciones electrónicas de comercio exterior. -/
def tramiteElectronicoComercioValidoArt81 (esProcedimientoElectronicoAprobado : Bool) : Bool :=
  esProcedimientoElectronicoAprobado

/-- Art. 83 COPCI: nomenclatura basada en el Sistema Armonizado o códigos suplementarios del COMEX. -/
def nomenclaturaArancelariaValidaArt83 (sistemaArmonizadoOTratado codigoSuplementarioComex : Bool) : Bool :=
  sistemaArmonizadoOTratado || codigoSuplementarioComex

/-- Art. 85 COPCI: certificación de origen nacional por autoridad o habilitado incluyendo ZF/ZEDE. -/
def certificacionOrigenNacionalValidaArt85
    (entidadAutorizada cumpleNormasOrigen : Bool) : Bool :=
  entidadAutorizada && cumpleNormasOrigen

/-- Art. 86 COPCI: facultad de verificación aduanera de origen extranjero incluyendo visita en fábrica. -/
def verificacionOrigenImportacionValidaArt86 (mercanciaImportada : Bool) : Bool :=
  mercanciaImportada

/-- Art. 87 COPCI: aceptación de garantía por tributos ante duda o error en certificado de origen. -/
def nacionalizacionConGarantiaOrigenArt87 (dudaOErrorOrigen garantiaPorTributos : Bool) : Bool :=
  !dudaOErrorOrigen || garantiaPorTributos

/-- Art. 88 COPCI: procedencia de medidas de defensa comercial previo proceso de investigación formal. -/
def medidaDefensaComercialProcedenteArt88
    (investigacionFormalConcluida danoOAmenazaComprobado : Bool) : Bool :=
  investigacionFormalConcluida && danoOAmenazaComprobado

/-- Art. 89 COPCI: vigencia máxima de 5 años para derechos antidumping/compensatorios y 4 años
    (prorrogables hasta 4 años más) para salvaguardias. -/
def vigenciaMedidaDefensaComercialArt89
    (med : MedidaDefensaComercialArt89) (aniosTranscurridos : Anios) (prorrogadaJustificada : Bool) : Bool :=
  match med with
  | .antidumping | .compensatoria => decide (aniosTranscurridos.valor ≤ plazoMaxAntidumpingAniosArt89.valor)
  | .salvaguardia =>
    let tope :=
      if prorrogadaJustificada then
        plazoBaseSalvaguardiaAniosArt89.valor + plazoProrrogaSalvaguardiaAniosArt89.valor
      else
        plazoBaseSalvaguardiaAniosArt89.valor
    decide (aniosTranscurridos.valor ≤ tope)

/-- Art. 90 COPCI: devolución obligatoria de medidas provisionales si al término de la investigación
    no se determina daño ni amenaza de daño grave. -/
def devolucionMedidaProvisionalArt90 (determinoDanoOAmenazaGrave : Bool) : Bool :=
  !determinoDanoOAmenazaGrave

/-- Art. 91 COPCI: revisión de derechos definitivos previo informe y notificación a partes. -/
def revisionDefensaComercialValidaArt91
    (tieneInformeAutoridadInvestigadora notificoPartesInteresadas : Bool) : Bool :=
  tieneInformeAutoridadInvestigadora && notificoPartesInteresadas

/-- Art. 94 COPCI: cobertura del Seguro de Crédito a la Exportación frente a riesgo de no pago. -/
def coberturaSeguroCreditoExportacionArt94
    (esVentaExterior dentroParametrosSeguridadFinanciera : Bool) : Bool :=
  esVentaExterior && dentroParametrosSeguridadFinanciera

/-- Art. 104 COPCI: presunción de buena fe en trámites aduaneros y publicidad de disposiciones generales. -/
def principioBuenaFeYPublicidadArt104
    (esDisposicionGeneral publicada : Bool) : Bool :=
  !esDisposicionGeneral || publicada

/-- Art. 108 COPCI: los derechos arancelarios, impuestos ligados a ingreso/salida y tasas son
    tributos al comercio exterior; los recargos de defensa comercial no son tributos. -/
def esTributoComercioExteriorArt108 (g : GravamenComercioExteriorArt108) : Bool :=
  match g with
  | .derechoArancelario | .impuestoLeyIngresoSalida | .tasaServicioAduanero => true
  | .recargoDefensaComercial => false

/-- Art. 109 COPCI: perfeccionamiento de la obligación aduanera al aceptar la DA o constatar su
    generación tras el ingreso o salida de mercancías. -/
def obligacionAduaneraPerfeccionadaArt109
    (ingresoOSalidaTerritorio aceptadaDAOConsatada : Bool) : Bool :=
  ingresoOSalidaTerritorio && aceptadaDAOConsatada

/-- Art. 111 COPCI: exigibilidad de registro del exportador/importador en el SENAE. -/
def sujetoPasivoAduaneroHabilitadoArt111 (registradoEnSenae : Bool) : Bool :=
  registradoEnSenae

/-- Art. 112 COPCI: hito temporal que determina la normativa y tributos aplicables. -/
def momentoNormativaAduaneraArt112 (op : OperacionMomentoAduaneroArt112) : HitoMomentoAduaneroArt112 :=
  match op with
  | .cumplimientoObligacion => .fechaAceptacionDeclaracion
  | .docAcompanamientoImportacion => .fechaEmbarqueUltimoViaje
  | .docAcompanamientoExportacion => .fechaAceptacionDeclaracion
  | .tributoImportacionConsumo => .fechaAceptacionDeclaracion
  | .tributoExportacion => .fechaIngresoZonaPrimaria

/-- Art. 113 COPCI: momento desde el cual la obligación aduanera deviene exigible. -/
def esExigibleObligacionAduaneraArt113
    (tipo : TipoObligacionExigibleArt113) (autorizoPago diaHabilSiguienteNotif : Bool) : Bool :=
  match tipo with
  | .declaracionAduanera | .tasaServicio => autorizoPago
  | .liquidacionComplementariaOActo => diaHabilSiguienteNotif

/-- Art. 116 COPCI: plazo de pago de 2 días hábiles en declaraciones y tasas; en demás casos al
    adquirir firmeza el acto determinativo. -/
def pagoTributoAduaneroEnPlazoArt116
    (esDeterminacionPosteriorOActo actoFirme : Bool) (diasHabilesDesdeAutorizacion : Dias) : Bool :=
  if esDeterminacionPosteriorOActo then actoFirme
  else decide (diasHabilesDesdeAutorizacion.valor ≤ plazoPagoTributosDiasHabilesArt116.valor)

/-- Art. 117 COPCI: recaudación aduanera mediante instituciones del Sistema Financiero Nacional. -/
def recaudacionSistemaFinancieroValidaArt117 (canalInstitucionFinancieraAutorizada : Bool) : Bool :=
  canalInstitucionFinancieraAutorizada

/-- Art. 118 COPCI: ejercicio de la acción coactiva con título ejecutivo suficiente. -/
def procedeCoactivaAduaneraArt118 (tieneTituloEjecutivoSuficiente : Bool) : Bool :=
  tieneTituloEjecutivoSuficiente

/-- Art. 119 COPCI: compensación de deudas aduaneras firmes con créditos tributarios no prescritos. -/
def procedeCompensacionAduaneraArt119
    (deudaAduaneraFirme creditoTributarioCentralReconocido creditoPrescrito : Bool) : Bool :=
  deudaAduaneraFirme && creditoTributarioCentralReconocido && !creditoPrescrito

/-- Art. 120 COPCI: prescripción en 5 años (interrumpible), prohibida de declararse de oficio. -/
def prescripcionAduaneraDeclarableArt120
    (aniosTranscurridos : Anios) (interrumpida alegadaExpresamente : Bool) : Bool :=
  alegadaExpresamente && !interrumpida && decide (aniosTranscurridos.valor ≥ plazoPrescripcionAduaneraAniosArt120.valor)

/-- Art. 121 COPCI: aceptación del abandono expreso por dirección distrital salvo delito o abandono tácito. -/
def abandonoExpresoProcedeArt121
    (renunciaEscritaLegitimado aceptadaDistrital presuncionDelito abandonoTacitoPrevio : Bool) : Bool :=
  renunciaEscritaLegitimado && aceptadaDistrital && !presuncionDelito && !abandonoTacitoPrevio

/-- Art. 122 COPCI: extinción por pérdida o destrucción total por caso fortuito/fuerza mayor;
    excluido hurto, robo o sustracción dentro del territorio nacional. -/
def extincionPorPerdidaTotalArt122
    (causal : CausalPerdidaMercanciaArt122) (enEtapaCubierta : Bool) : Bool :=
  match causal with
  | .casoFortuitoOFuerzaMayorAceptada => enEtapaCubierta
  | .sustraccionHurtoORoboNacional => false

/-- Art. 123 COPCI: decomiso administrativo de medios de transporte elusivos no reclamados dentro
    de 90 días contados desde la notificación. -/
def procedeDecomisoMedioTransporteArt123
    (notificadoAlEstado diasDesdeNotif : Dias) (reclamadoEnPlazo : Bool) : Bool :=
  !reclamadoEnPlazo &&
  decide (notificadoAlEstado.valor ≥ 1) &&
  decide (diasDesdeNotif.valor > plazoReclamoMedioTransporteDiasArt123.valor)

/-- Art. 124 COPCI: término de 20 días para reclamo administrativo, 90 días para resolver reclamo
    y 120 días para resolver recurso de revisión. -/
def reclamoPresentadoEnTerminoArt124 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ terminoReclamoAdminDiasArt124.valor)

def resolucionImpugnacionEnPlazoArt124
    (tipo : TipoImpugnacionAduaneraArt124) (diasTranscurridos : Dias) : Bool :=
  match tipo with
  | .reclamoAdministrativo => decide (diasTranscurridos.valor ≤ plazoResolucionReclamoDiasArt124.valor)
  | .recursoRevision => decide (diasTranscurridos.valor ≤ plazoResolucionRevisionDiasArt124.valor)

/-- Art. 125 COPCI: exención tributaria (excepto tasas) para sociedades con ≥ 50 % de capital
    público y exención proporcional en economía mixta. -/
def porcentajeExencionSociedadPublicaArt125 (participacionPublica : PuntosBase) (esEconomiaMixta : Bool) : PuntosBase :=
  if participacionPublica.valor ≥ umbralCapitalPublicoBpsArt125.valor then ⟨10000⟩
  else if esEconomiaMixta then participacionPublica
  else ⟨0⟩

/-- Art. 125.1 COPCI: exención de tributos al comercio exterior para operadores y usuarios de
    Zonas Francas sobre bienes destinados exclusivamente a la zona autorizada. -/
def exencionImportacionZonaFrancaArt125_1
    (esUsuarioOUsuarioOperadorZF destinoExclusivoZonaOProceso : Bool) : Bool :=
  esUsuarioOUsuarioOperadorZF && destinoExclusivoZonaOProceso

/-- Art. 126 COPCI: exención en reimportación en el mismo estado condicionada a reintegro total
    previo de valores devueltos como Drawback. -/
def reimportacionMismoEstadoExentaArt126
    (mismoEstado reintegroPrevioDevoluciones : Bool) : Bool :=
  mismoEstado && reintegroPrevioDevoluciones

/-- Art. 127 COPCI: transferencia de dominio libre de tributos tras 5 años (60 meses) o en favor
    de beneficiario de igual exención; caso contrario previo pago proporcional mensual restante. -/
def transferenciaMercanciaExentaArt127
    (aniosTranscurridos : Anios) (mesesTranscurridos : Meses)
    (adquirenteMismoBeneficio pagoProporcionalRestante : Bool) : Bool :=
  if adquirenteMismoBeneficio ||
     decide (aniosTranscurridos.valor ≥ aniosTransferenciaLibreArt127.valor) ||
     decide (mesesTranscurridos.valor ≥ mesesTransferenciaLibreArt127.valor) then true
  else pagoProporcionalRestante

/-- Art. 129 COPCI: ingreso y salida por lugares, días y horas habilitados bajo control SENAE. -/
def ingresoSalidaHabilitadoArt129 (lugarDiaHoraHabilitado : Bool) : Bool :=
  lugarDiaHoraHabilitado

/-- Art. 130 COPCI: recepción en zona primaria con presentación de documentación reglamentaria. -/
def recepcionTransporteZonaPrimariaArt130 (enZonaPrimaria presentoDocumentacion : Bool) : Bool :=
  enZonaPrimaria && presentoDocumentacion

/-- Art. 131 COPCI: descripción obligatoria en manifiesto de carga salvo autorización distrital de
    descarga especial por cantidad, volumen o naturaleza. -/
def descargaYManifiestoValidoArt131
    (enManifiestoDeCarga descargaEspecialAutorizadaDistrital : Bool) : Bool :=
  enManifiestoDeCarga && descargaEspecialAutorizadaDistrital

/-- Art. 132 COPCI: unidades de carga no generan obligación tributaria aduanera salvo uso para
    otros fines o permanencia indeterminada. -/
def unidadCargaExentaTributosArt132 (usoExclusivoOperatividadComercio permanenciaIndeterminada : Bool) : Bool :=
  usoExclusivoOperatividadComercio && !permanenciaIndeterminada

/-- Art. 134 COPCI: entrega de mercancías descargadas a depósito temporal u operador autorizado. -/
def entregaADepositoTemporalValidaArt134 (entregadaADepositoUOperadorAutorizado : Bool) : Bool :=
  entregadaADepositoUOperadorAutorizado

/-- Art. 135 COPCI: responsabilidad del depositario por pérdida y tributos en traslado, salvo
    daños por peligrosidad no manifestada por el dueño o consignante. -/
def depositarioRespondePorSiniestroArt135
    (peligroNoManifestadoPorDueno : Bool) : Bool :=
  !peligroNoManifestadoPorDueno

/-- Art. 136 COPCI: reconocimiento previo autorizado y bajo control de la dirección distrital. -/
def reconocimientoPrevioAutorizadoArt136
    (antesDeDeclaracion autorizacionDistrital : Bool) : Bool :=
  antesDeDeclaracion && autorizacionDistrital

/-- Art. 138 COPCI: obligatoriedad de declaración aduanera con excepción expresa para material
    bélico exclusivo de Fuerzas Armadas y Policía Nacional. -/
def requiereDeclaracionAduaneraArt138 (esMaterialBelicoFuerzaPublica : Bool) : Bool :=
  !esMaterialBelicoFuerzaPublica

/-- Art. 141 COPCI: consultas anticipadas vinculantes previas a la importación. -/
def consultaAnticipadaVinculanteArt141 (previaAImportacion sobreMateriaArt141 : Bool) : Bool :=
  previaAImportacion && sobreMateriaArt141

/-- Art. 142 COPCI: configuración de abandono tácito por falta de pago pasados 20 días desde la
    exigibilidad (sin facilidades) y subsanación dentro de 25 días hábiles. -/
def abandonoTacitoSubsanableArt142
    (diasSinPago diasParaSubsanar : Dias) (tieneFacilidadesPago : Bool) : Bool :=
  if tieneFacilidadesPago then false
  else
    decide (diasSinPago.valor > terminoPagoAbandonoTacitoDiasArt142.valor) &&
    decide (diasParaSubsanar.valor ≤ plazoSubsanacionAbandonoDiasHabilesArt142.valor)

/-- Art. 143 COPCI: causales de abandono definitivo y compensación del valor en aduana + 20 %
    en casos de perfiles de riesgo integrales (con subasta en 90 días). -/
def procedeAbandonoDefinitivoArt143
    (causal : CausalAbandonoDefinitivoArt143)
    (diasTranscurridos : Dias) (numInasistenciaAforo : Nat) (mesesRetencionVehiculo : Meses)
    (presuncionDelito : Bool) : Bool :=
  match causal with
  | .noSubsanadoTacito => decide (diasTranscurridos.valor > plazoSubsanacionLitADiasArt143.valor)
  | .ausenciaSegundaFechaAforo => decide (numInasistenciaAforo ≥ numFechaAforoAbandonoArt143)
  | .viajeroNoRetirado => decide (diasTranscurridos.valor > terminoRetiroViajeroDiasArt143.valor)
  | .riesgoIntegralNoJustificado =>
    !presuncionDelito && decide (diasTranscurridos.valor > terminoJustificacionRiesgoDiasArt143.valor)
  | .vehiculoTuristaRetenido =>
    decide (mesesRetencionVehiculo.valor ≥ plazoRecuperacionVehiculoTuristaMesesArt143.valor)

def indemnizacionAbandonoRiesgoArt143
    (valorAduanaDeclarado : CentavosUSD) (diasSubasta : Dias) : CentavosUSD × Bool :=
  let pago := valorAduanaDeclarado.valor + aplicarPuntosBase valorAduanaDeclarado.valor incrementoAbandonoRiesgoBpsArt143
  (⟨pago⟩, decide (diasSubasta.valor ≤ terminoSubastaAbandonoDiasArt143.valor))

/-- Art. 144 COPCI: admisibilidad de liquidaciones complementarias y correcciones en control
    concurrente hasta antes del pago de tributos y sin presunción fundada de delito. -/
def correccionYLiquidacionConcurrenteArt144
    (antesDelPagoTributos presuncionFundadaDelito : Bool) : Bool :=
  antesDelPagoTributos && !presuncionFundadaDelito

/-- Art. 144.1 COPCI: inspección no intrusiva obligatoria previa a ingreso/salida de zona primaria
    para cargas perfiladas como riesgosas. -/
def requiereInspeccionNoIntrusivaArt144_1 (perfiladaComoRiesgosa : Bool) : Bool :=
  perfiladaComoRiesgosa

/-- Art. 148 COPCI: admisión temporal para reexportación en el mismo estado sin modificación. -/
def admisionTemporalMismoEstadoValidaArt148
    (finDeterminado sinModificacionSalvoDepreciacion : Bool) : Bool :=
  finDeterminado && sinModificacionSalvoDepreciacion

/-- Art. 149 COPCI: cambio a consumo de productos compensadores gravado sobre componente importado. -/
def cambioConsumoPerfeccionamientoActivoArt149 (pagaSobreComponenteImportado : Bool) : Bool :=
  pagaSobreComponenteImportado

/-- Art. 150 COPCI: reposición con franquicia arancelaria (exenta excepto tasas) de mercancías
    idénticas o similares a las usadas en exportación definitiva previa. -/
def reposicionFranquiciaArancelariaValidaArt150
    (mercanciaIdenticaOSimilar exportacionDefinitivaPrevia : Bool) : Bool :=
  mercanciaIdenticaOSimilar && exportacionDefinitivaPrevia

/-- Art. 151 COPCI: transformación bajo control aduanero tributa según subpartida del producto terminado. -/
def tributacionProductoTerminadoTransformacionArt151
    (aplicaNaturalezaProductoTerminado : Bool) : Bool :=
  aplicaNaturalezaProductoTerminado

/-- Art. 153 COPCI: reimportación en el mismo estado libre de tributos sujeta a no transformación en
    el exterior y devolución previa de beneficios de exportación. -/
def reimportacionExentaCondicionesArt153
    (sinTransformacionEnExterior sumasExportacionPagadas : Bool) : Bool :=
  sinTransformacionEnExterior && sumasExportacionPagadas

/-- Art. 155 COPCI: exportación temporal para reimportación en el mismo estado. -/
def exportacionTemporalMismoEstadoValidaArt155
    (dentroPlazo sinModificacionSalvoUso : Bool) : Bool :=
  dentroPlazo && sinModificacionSalvoUso

/-- Art. 156 COPCI: exportación temporal para perfeccionamiento pasivo hacia exterior o ZEDE. -/
def exportacionTemporalPerfeccionamientoPasivoArt156
    (enLibreCirculacion cumpleCondicionesReglamento : Bool) : Bool :=
  enLibreCirculacion && cumpleCondicionesReglamento

/-- Art. 157 COPCI: procedencia de devolución condicionada de tributos para insumos exportados. -/
def procedeDevolucionCondicionadaArt157
    (exportadaDentroPlazo utilizadaOIncorporadaOEnvase : Bool) : Bool :=
  exportadaDentroPlazo && utilizadaOIncorporadaOEnvase

/-- Art. 157.1 COPCI: devolución simplificada unificada (% FOB excluyendo IVA), incompatible con
    devolución condicionada del Art. 157. -/
def procedeDevolucionSimplificadaFOBArt157_1
    (presentoDaeDefinitiva acogidoArt157 esIva : Bool) : Bool :=
  presentoDaeDefinitiva && !acogidoArt157 && !esIva

/-- Art. 158 COPCI: exención en almacén libre en puertos y aeropuertos internacionales. -/
def ventaAlmacenLibreExentaArt158 (aPasajeroEntranteOSaliente enPuertoOAeropuertoInternacional : Bool) : Bool :=
  aPasajeroEntranteOSaliente && enPuertoOAeropuertoInternacional

/-- Art. 159 COPCI: almacenes especiales para naves, aeronaves y unidades de carga de transporte público. -/
def almacenEspecialTransportePublicoArt159
    (paraAprovisionamientoOReparacion servicioPublicoTransporte : Bool) : Bool :=
  paraAprovisionamientoOReparacion && servicioPublicoTransporte

/-- Art. 160 COPCI: régimen especial de ferias internacionales (exhibición y degustación/promoción). -/
def feriaInternacionalRegimenArt160 (recintoAutorizado cumpleReglamento : Bool) : Bool :=
  recintoAutorizado && cumpleReglamento

/-- Art. 162 COPCI: reembarque prohibido con presunción fundada de delito y obligatorio en prohibida
    importación (salvo prendas, perecibles y material educativo para donación social). -/
def reembarqueAutorizableArt162
    (presuncionDelito prohibidaImportacion bienDonableSocial : Bool) : Bool :=
  if presuncionDelito then false
  else if prohibidaImportacion then !bienDonableSocial
  else true

/-- Art. 164 COPCI: despacho simplificado para envíos postales dentro del límite de valor reglamentario. -/
def despachoPostalSimplificadoArt164 (valorEnAduana limiteReglamento : CentavosUSD) : Bool :=
  decide (valorEnAduana.valor ≤ limiteReglamento.valor)

/-- Art. 165 COPCI: despacho simplificado para correos rápidos o courier dentro de límites reglamentarios. -/
def despachoCourierSimplificadoArt165 (cumpleRequisitos limiteExcedido : Bool) : Bool :=
  cumpleRequisitos && !limiteExcedido

/-- Art. 166 COPCI: tráfico fronterizo libre de formalidades y tributos dentro de límites geográficos. -/
def traficoFronterizoExentoArt166 (consumoDomestico dentroLimitesGeograficos : Bool) : Bool :=
  consumoDomestico && dentroLimitesGeograficos

/-- Art. 167 COPCI: exención de tributos para vehículo de uso privado del turista dentro de plazo. -/
def vehiculoTuristaExentoArt167 (usoPrivadoTurista dentroPlazoYCondiciones : Bool) : Bool :=
  usoPrivadoTurista && dentroPlazoYCondiciones

/-- Art. 168 COPCI: procedimientos simplificados para equipaje de viajero, menaje y provisiones. -/
def procedimientoSimplificadoViajeroArt168 (esEquipajeMenajeOProvisiones : Bool) : Bool :=
  esEquipajeMenajeOProvisiones

/-- Art. 169 COPCI: prohibición absoluta de cambio de régimen de mercancías declaradas a consumo;
    cambio permitido antes del vencimiento en regímenes suspensivos o liberatorios. -/
def cambioRegimenAduaneroPermitidoArt169
    (origen : RegimenAduaneroArt169) (antesVencimiento cumpleRequisitos : Bool) : Bool :=
  match origen with
  | .importacionConsumo => false
  | .suspensivoOLiberatorio => antesVencimiento && cumpleRequisitos

/-- Art. 170 COPCI: pago en cambio a consumo sobre valor en aduana aplicando tarifas y tipo de
    cambio de la fecha de aceptación a consumo. -/
def liquidacionCambioAConsumoValidaArt170
    (usaValorEnAduana usaTarifaYCambioFechaConsumo : Bool) : Bool :=
  usaValorEnAduana && usaTarifaYCambioFechaConsumo

/-- Art. 171 COPCI: ningún régimen especial libera, compensa, suspende ni devuelve tasas por servicios. -/
def tasaServicioExigibleEnRegimenEspecialArt171 (_esRegimenEspecial : Bool) : Bool :=
  true

/-- Art. 172 COPCI: transferencia de dominio en perfeccionamiento activo requiere autorización previa. -/
def transferenciaPerfeccionamientoActivoValidaArt172 (autorizacionPreviaAduana : Bool) : Bool :=
  autorizacionPreviaAduana

/-- Art. 173 COPCI: prevalencia del derecho de prenda especial y preferente del SENAE. -/
def prendaAduaneraPrevaleceArt173 (mercanciaBajoPotestadAduanera : Bool) : Bool :=
  mercanciaBajoPotestadAduanera

/-- Art. 174 COPCI: garantías aduaneras irrevocables, incondicionales y de cobro inmediato. -/
def garantiaAduaneraValidaArt174 (irrevocable incondicional cobroInmediato : Bool) : Bool :=
  irrevocable && incondicional && cobroInmediato

/-- Art. 175 COPCI: sanción por simple trasgresión en contravenciones/faltas y destrucción inmediata
    de mercancía no apta para consumo humano. -/
def infraccionYDestruccionAduaneraArt175
    (huboTrasgresion noAptaConsumoHumano ordenoDestruccion : Bool) : Bool :=
  huboTrasgresion && (!noAptaConsumoHumano || ordenoDestruccion)

/-- Art. 176 COPCI: duración máxima de 3 días (hábiles para inmovilización/retención, días para
    aprehensión) de medidas preventivas aduaneras. -/
def medidaPreventivaEnPlazoArt176
    (_med : MedidaPreventivaAduaneraArt176) (diasDuracion : Dias) : Bool :=
  decide (diasDuracion.valor ≤ plazoMaxMedidaPreventivaDiasArt176.valor)

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % del Bloque02 (0 .pendiente_granular)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-70", categoria := .no_operativa, resumen := "Facultad programática de SNP, CSP y GAD para impulsar desarrollo económico endógeno territorial.", funcionesAsociadas := [] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Integración del COMEX, voto dirimente presidencial y rango mínimo de subsecretario para delegados.", funcionesAsociadas := ["composicionComexValidaArt71"] }
  , { unidadId := "art-72", categoria := .no_operativa, resumen := "Catálogo competencial de atribuciones del organismo rector de política comercial (literales a–v).", funcionesAsociadas := [] }
  , { unidadId := "art-72-innum-1", categoria := .regla_determinista, resumen := "Autorización previa al embarque de insumos agrobiológicos y prohibición de productos altamente/extremadamente tóxicos.", funcionesAsociadas := ["importacionAgroquimicoPermitidaArt72_1"] }
  , { unidadId := "art-72-innum-2", categoria := .regla_determinista, resumen := "Exoneración del 50 % de la tasa de registro e importación para asociaciones agrícolas o de EPS.", funcionesAsociadas := ["montoTasaAgroInsumoArt72_2"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Adopción de normas generales del COMEX mediante Resoluciones publicadas en el Registro Oficial.", funcionesAsociadas := ["resolucionComexObligatoriaArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Prohibición de aplicar medidas administrativas o técnicas comerciales sin coordinación previa con COMEX.", funcionesAsociadas := ["medidaTecnicaComercioValidaArt74"] }
  , { unidadId := "art-75", categoria := .definicion, resumen := "Definición orgánica de Autoridad Investigadora en defensa comercial.", funcionesAsociadas := [] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Expresión de tarifas arancelarias en modalidades ad-valórem, específica, mixta o convencional.", funcionesAsociadas := ["calcularArancelModalidadArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Modalidades técnicas de aranceles fijos y contingentes arancelarios respetando tratados.", funcionesAsociadas := ["calcularContingenteArancelarioArt77"] }
  , { unidadId := "art-78", categoria := .regla_derrotable, resumen := "Causales taxativas de establecimiento de medidas de regulación no arancelaria por el COMEX.", funcionesAsociadas := ["medidaNoArancelariaComexValidaArt78"] }
  , { unidadId := "art-79", categoria := .regla_derrotable, resumen := "Causales adicionales de restricción no arancelaria a la exportación conforme acuerdos.", funcionesAsociadas := ["restriccionExportacionPermitidaArt79"] }
  , { unidadId := "art-79-1", categoria := .regla_mixta, resumen := "Vigilancia previa a importaciones por amenaza técnica de perjuicio en acuerdos y presupuesto.", funcionesAsociadas := ["vigilanciaPreviaImportacionValidaArt79_1"] }
  , { unidadId := "art-80", categoria := .estandar_abierto { unidadId := "art-80", conceptoIndeterminado := "Tasas proporcionales al costo efectivo y requisitos estrictamente necesarios", motivoAbstencion := "Fija estándares cualitativos de proporcionalidad al costo del servicio y necesidad estricta sin umbral numérico.", autoridadInterprete := "COMEX y entidades emisoras de tasas no aduaneras" }, resumen := "Estándar abierto sobre proporcionalidad de tasas no aduaneras y requisitos estrictamente necesarios.", funcionesAsociadas := [] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Validez jurídica de procedimientos electrónicos de comercio exterior e interconexión aduanera.", funcionesAsociadas := ["tramiteElectronicoComercioValidoArt81"] }
  , { unidadId := "art-82", categoria := .definicion, resumen := "Enumeración conceptual de medidas no arancelarias y remisión reglamentaria.", funcionesAsociadas := [] }
  , { unidadId := "art-83", categoria := .regla_determinista, resumen := "Uso obligatorio de la nomenclatura del Sistema Armonizado y códigos suplementarios del COMEX.", funcionesAsociadas := ["nomenclaturaArancelariaValidaArt83"] }
  , { unidadId := "art-84", categoria := .definicion, resumen := "Definición conceptual de normas de origen nacional y regional.", funcionesAsociadas := [] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Administración de certificación de origen nacional y de productos procesados en ZF/ZEDE.", funcionesAsociadas := ["certificacionOrigenNacionalValidaArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Vigilancia y verificación aduanera de reglas de origen de importación incluyendo visita en fábrica.", funcionesAsociadas := ["verificacionOrigenImportacionValidaArt86"] }
  , { unidadId := "art-87", categoria := .regla_derrotable, resumen := "Constitución de garantía por tributos ante duda o deficiencia en certificado de origen para nacionalizar.", funcionesAsociadas := ["nacionalizacionConGarantiaOrigenArt87"] }
  , { unidadId := "art-88", categoria := .regla_mixta, resumen := "Adopción de medidas antidumping, compensatorias y salvaguardias previo proceso de investigación formal.", funcionesAsociadas := ["medidaDefensaComercialProcedenteArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Vigencia máxima de 5 años para antidumping/compensatorios y 4 años (+4 prórroga) para salvaguardias.", funcionesAsociadas := ["vigenciaMedidaDefensaComercialArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Devolución de valores por medidas provisionales cuando no se determine daño ni amenaza grave.", funcionesAsociadas := ["devolucionMedidaProvisionalArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Revisión periódica de derechos definitivos previo informe y notificación a partes interesadas.", funcionesAsociadas := ["revisionDefensaComercialValidaArt91"] }
  , { unidadId := "art-92", categoria := .no_operativa, resumen := "Atribuciones institucionales del órgano rector frente a medidas comerciales de terceros países.", funcionesAsociadas := [] }
  , { unidadId := "art-93", categoria := .no_operativa, resumen := "Catálogo general programático de mecanismos estatales de fomento a exportaciones.", funcionesAsociadas := [] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Mecanismo de Seguro de Crédito a la Exportación frente a riesgo de no pago en ventas exteriores.", funcionesAsociadas := ["coberturaSeguroCreditoExportacionArt94"] }
  , { unidadId := "art-95", categoria := .no_operativa, resumen := "Asignación competencial de promoción de exportaciones e inversiones al ministerio rector y secretaría APP.", funcionesAsociadas := [] }
  , { unidadId := "art-95-innum-1", categoria := .definicion, resumen := "Enumeración taxativa de los 6 sectores económicos considerados industrias básicas.", funcionesAsociadas := [] }
  , { unidadId := "art-103", categoria := .definicion, resumen := "Objeto del título aduanero, definición de mercancía corporal y supletoriedad del Código Tributario.", funcionesAsociadas := [] }
  , { unidadId := "art-104", categoria := .regla_derrotable, resumen := "Principios aduaneros con presunción de buena fe y exigencia de publicidad de disposiciones generales.", funcionesAsociadas := ["principioBuenaFeYPublicidadArt104"] }
  , { unidadId := "art-105", categoria := .definicion, resumen := "Definición de territorio aduanero y coincidencia con la frontera nacional salvo excepciones legales.", funcionesAsociadas := [] }
  , { unidadId := "art-106", categoria := .definicion, resumen := "División del territorio aduanero en zona primaria y zona secundaria.", funcionesAsociadas := [] }
  , { unidadId := "art-107", categoria := .definicion, resumen := "Definición de obligación aduanera y sometimiento a potestad aduanera.", funcionesAsociadas := [] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Enumeración de tributos al comercio exterior y exclusión de recargos de defensa comercial.", funcionesAsociadas := ["esTributoComercioExteriorArt108"] }
  , { unidadId := "art-109", categoria := .regla_determinista, resumen := "Nacimiento y perfeccionamiento de la obligación aduanera con la aceptación o constatación.", funcionesAsociadas := ["obligacionAduaneraPerfeccionadaArt109"] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "Sujetos activo y pasivo de la obligación aduanera y registro obligatorio en el SENAE.", funcionesAsociadas := ["sujetoPasivoAduaneroHabilitadoArt111"] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Momentos de vigencia normativa y tributaria en importación, exportación y documentos de acompañamiento.", funcionesAsociadas := ["momentoNormativaAduaneraArt112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "Exigibilidad de la obligación aduanera desde autorización de pago o día hábil siguiente a notificación.", funcionesAsociadas := ["esExigibleObligacionAduaneraArt113"] }
  , { unidadId := "art-114", categoria := .definicion, resumen := "Enumeración taxativa de los 7 modos de extinción de la obligación tributaria aduanera.", funcionesAsociadas := [] }
  , { unidadId := "art-115", categoria := .no_operativa, resumen := "Remisión reglamentaria íntegra sobre medios de pago de obligaciones aduaneras.", funcionesAsociadas := [] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "Plazo de pago de 2 días hábiles en declaraciones y tasas o firmeza en determinaciones.", funcionesAsociadas := ["pagoTributoAduaneroEnPlazoArt116"] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "Recaudación aduanera exclusiva a través de instituciones del Sistema Financiero Nacional.", funcionesAsociadas := ["recaudacionSistemaFinancieroValidaArt117"] }
  , { unidadId := "art-118", categoria := .regla_determinista, resumen := "Acción coactiva del SENAE sustentada en títulos ejecutivos suficientes.", funcionesAsociadas := ["procedeCoactivaAduaneraArt118"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Compensación de deudas aduaneras firmes con créditos tributarios centrales no prescritos.", funcionesAsociadas := ["procedeCompensacionAduaneraArt119"] }
  , { unidadId := "art-120", categoria := .regla_derrotable, resumen := "Prescripción aduanera de 5 años, causales de interrupción y prohibición de declaratoria de oficio.", funcionesAsociadas := ["prescripcionAduaneraDeclarableArt120"] }
  , { unidadId := "art-121", categoria := .regla_derrotable, resumen := "Abandono expreso aceptado por dirección distrital salvo presunción de delito o abandono tácito.", funcionesAsociadas := ["abandonoExpresoProcedeArt121"] }
  , { unidadId := "art-122", categoria := .regla_derrotable, resumen := "Extinción por pérdida total por caso fortuito/fuerza mayor con exclusión de hurto, robo o sustracción.", funcionesAsociadas := ["extincionPorPerdidaTotalArt122"] }
  , { unidadId := "art-123", categoria := .regla_determinista, resumen := "Decomiso administrativo y plazo de 90 días para reclamar medios de transporte aprehendidos.", funcionesAsociadas := ["procedeDecomisoMedioTransporteArt123"] }
  , { unidadId := "art-124", categoria := .regla_determinista, resumen := "Término de 20 días para reclamo, 90 días para resolver reclamo y 120 días para recurso de revisión.", funcionesAsociadas := ["reclamoPresentadoEnTerminoArt124", "resolucionImpugnacionEnPlazoArt124"] }
  , { unidadId := "art-125", categoria := .regla_derrotable, resumen := "Exenciones de tributos (excepto tasas), umbral de 50 % capital público y proporcionalidad en mixtas.", funcionesAsociadas := ["porcentajeExencionSociedadPublicaArt125"] }
  , { unidadId := "art-125-1", categoria := .regla_determinista, resumen := "Exención aduanera para insumos, bienes de capital y materias primas en Zonas Francas.", funcionesAsociadas := ["exencionImportacionZonaFrancaArt125_1"] }
  , { unidadId := "art-126", categoria := .regla_derrotable, resumen := "Devolución al exterior y reimportación exenta condicionada a reintegro total de Drawback.", funcionesAsociadas := ["reimportacionMismoEstadoExentaArt126"] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Transferencia de dominio libre tras 5 años (60 meses) o a igual beneficiario y pago proporcional previo.", funcionesAsociadas := ["transferenciaMercanciaExentaArt127"] }
  , { unidadId := "art-128", categoria := .no_operativa, resumen := "Remisión reglamentaria sobre regulación de operaciones aduaneras.", funcionesAsociadas := [] }
  , { unidadId := "art-129", categoria := .regla_determinista, resumen := "Ingreso y salida exclusivamente por lugares, días y horas habilitados bajo control aduanero.", funcionesAsociadas := ["ingresoSalidaHabilitadoArt129"] }
  , { unidadId := "art-130", categoria := .regla_determinista, resumen := "Recepción de medios de transporte en zona primaria con presentación documental obligatoria.", funcionesAsociadas := ["recepcionTransporteZonaPrimariaArt130"] }
  , { unidadId := "art-131", categoria := .regla_derrotable, resumen := "Descripción obligatoria en manifiesto de carga y autorización distrital excepcional de descarga.", funcionesAsociadas := ["descargaYManifiestoValidoArt131"] }
  , { unidadId := "art-132", categoria := .regla_derrotable, resumen := "Exención tributaria de unidades de carga operativas salvo otro destino o permanencia indeterminada.", funcionesAsociadas := ["unidadCargaExentaTributosArt132"] }
  , { unidadId := "art-133", categoria := .definicion, resumen := "Definición aduanera de fecha de arribo de la mercancía.", funcionesAsociadas := [] }
  , { unidadId := "art-134", categoria := .regla_determinista, resumen := "Entrega obligatoria de mercancías descargadas a depósito temporal u operador autorizado.", funcionesAsociadas := ["entregaADepositoTemporalValidaArt134"] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Responsabilidad de depositarios por pérdida y tributos salvo peligrosidad no manifestada por el dueño.", funcionesAsociadas := ["depositarioRespondePorSiniestroArt135"] }
  , { unidadId := "art-136", categoria := .regla_determinista, resumen := "Reconocimiento previo de mercancías autorizado y controlado por la dirección distrital.", funcionesAsociadas := ["reconocimientoPrevioAutorizadoArt136"] }
  , { unidadId := "art-137", categoria := .definicion, resumen := "Definición de traslado aduanero dentro del territorio aduanero.", funcionesAsociadas := [] }
  , { unidadId := "art-138", categoria := .regla_derrotable, resumen := "Presentación obligatoria de declaración aduanera con excepción de material bélico de FF.AA. y Policía.", funcionesAsociadas := ["requiereDeclaracionAduaneraArt138"] }
  , { unidadId := "art-139", categoria := .definicion, resumen := "Definición de despacho aduanero, modalidades por perfiles de riesgo y régimen courier.", funcionesAsociadas := [] }
  , { unidadId := "art-140", categoria := .definicion, resumen := "Definición de aforo como acto de determinación tributaria aduanera.", funcionesAsociadas := [] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Consultas anticipadas vinculantes previas a la importación sobre clasificación, origen y valoración.", funcionesAsociadas := ["consultaAnticipadaVinculanteArt141"] }
  , { unidadId := "art-142", categoria := .regla_derrotable, resumen := "Abandono tácito tras 20 días sin pago y subsanación dentro de 25 días hábiles con multa.", funcionesAsociadas := ["abandonoTacitoSubsanableArt142"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Abandono definitivo (25d, 2da fecha aforo, 5d viajero, 15d riesgo + 20 % y subasta 90d, 1 mes turista).", funcionesAsociadas := ["procedeAbandonoDefinitivoArt143", "indemnizacionAbandonoRiesgoArt143"] }
  , { unidadId := "art-144", categoria := .regla_derrotable, resumen := "Control aduanero integral y límite de liquidaciones complementarias o correcciones antes del pago.", funcionesAsociadas := ["correccionYLiquidacionConcurrenteArt144"] }
  , { unidadId := "art-144-1", categoria := .regla_determinista, resumen := "Inspección no intrusiva obligatoria previo a ingreso y salida de zona primaria en cargas riesgosas.", funcionesAsociadas := ["requiereInspeccionNoIntrusivaArt144_1"] }
  , { unidadId := "art-146", categoria := .definicion, resumen := "Definición de perfiles de riesgo aduaneros.", funcionesAsociadas := [] }
  , { unidadId := "art-146-innum-1", categoria := .estandar_abierto { unidadId := "art-146-innum-1", conceptoIndeterminado := "Razones de orden público, interés social o nacional y seguridad", motivoAbstencion := "Habilita procedimientos administrativos aduaneros por conceptos jurídicos abiertos sin umbral determinista.", autoridadInterprete := "Servicio Nacional de Aduana del Ecuador (SENAE)" }, resumen := "Estándar abierto para intervención aduanera por orden público o interés nacional.", funcionesAsociadas := [] }
  , { unidadId := "art-147", categoria := .definicion, resumen := "Definición de régimen aduanero de importación para el consumo.", funcionesAsociadas := [] }
  , { unidadId := "art-148", categoria := .regla_determinista, resumen := "Admisión temporal para reexportación en el mismo estado con suspensión salvo depreciación normal.", funcionesAsociadas := ["admisionTemporalMismoEstadoValidaArt148"] }
  , { unidadId := "art-149", categoria := .regla_determinista, resumen := "Perfeccionamiento activo y cambio a consumo gravado sobre componente importado.", funcionesAsociadas := ["cambioConsumoPerfeccionamientoActivoArt149"] }
  , { unidadId := "art-150", categoria := .regla_determinista, resumen := "Reposición con franquicia arancelaria (exenta salvo tasas) tras exportación definitiva previa.", funcionesAsociadas := ["reposicionFranquiciaArancelariaValidaArt150"] }
  , { unidadId := "art-151", categoria := .regla_determinista, resumen := "Transformación bajo control aduanero sujeta a los tributos del producto terminado.", funcionesAsociadas := ["tributacionProductoTerminadoTransformacionArt151"] }
  , { unidadId := "art-152", categoria := .definicion, resumen := "Definición de régimen aduanero de depósito aduanero.", funcionesAsociadas := [] }
  , { unidadId := "art-153", categoria := .regla_determinista, resumen := "Reimportación exenta condicionada a ausencia de transformación exterior y reintegro previo.", funcionesAsociadas := ["reimportacionExentaCondicionesArt153"] }
  , { unidadId := "art-154", categoria := .definicion, resumen := "Definición de régimen aduanero de exportación definitiva.", funcionesAsociadas := [] }
  , { unidadId := "art-155", categoria := .regla_determinista, resumen := "Exportación temporal para reimportación en el mismo estado sin modificación salvo uso normal.", funcionesAsociadas := ["exportacionTemporalMismoEstadoValidaArt155"] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Exportación temporal para perfeccionamiento pasivo hacia exterior o ZEDE.", funcionesAsociadas := ["exportacionTemporalPerfeccionamientoPasivoArt156"] }
  , { unidadId := "art-157", categoria := .regla_determinista, resumen := "Devolución condicionada de tributos pagados por insumos o envases incorporados a exportaciones.", funcionesAsociadas := ["procedeDevolucionCondicionadaArt157"] }
  , { unidadId := "art-157-1", categoria := .regla_determinista, resumen := "Devolución simplificada por porcentaje FOB (excluye IVA) incompatible con devolución condicionada.", funcionesAsociadas := ["procedeDevolucionSimplificadaFOBArt157_1"] }
  , { unidadId := "art-158", categoria := .regla_determinista, resumen := "Almacén libre exento para ventas a pasajeros en puertos y aeropuertos internacionales.", funcionesAsociadas := ["ventaAlmacenLibreExentaArt158"] }
  , { unidadId := "art-159", categoria := .regla_determinista, resumen := "Almacenes especiales exentos para reparación y aprovisionamiento de transporte público.", funcionesAsociadas := ["almacenEspecialTransportePublicoArt159"] }
  , { unidadId := "art-160", categoria := .regla_determinista, resumen := "Régimen especial de ferias internacionales para exhibición y degustación/promoción.", funcionesAsociadas := ["feriaInternacionalRegimenArt160"] }
  , { unidadId := "art-161", categoria := .definicion, resumen := "Definición de régimen de tránsito aduanero.", funcionesAsociadas := [] }
  , { unidadId := "art-162", categoria := .regla_derrotable, resumen := "Reembarque prohibido por delito y obligatorio en prohibida importación salvo bienes donables.", funcionesAsociadas := ["reembarqueAutorizableArt162"] }
  , { unidadId := "art-163", categoria := .definicion, resumen := "Definición de régimen de transbordo bajo control aduanero.", funcionesAsociadas := [] }
  , { unidadId := "art-164", categoria := .regla_determinista, resumen := "Despacho simplificado para envíos postales dentro del límite de valor reglamentario.", funcionesAsociadas := ["despachoPostalSimplificadoArt164"] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Despacho simplificado para correos rápidos o courier dentro de límites reglamentarios.", funcionesAsociadas := ["despachoCourierSimplificadoArt165"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Tráfico fronterizo doméstico libre de formalidades y tributos dentro de límites fijados.", funcionesAsociadas := ["traficoFronterizoExentoArt166"] }
  , { unidadId := "art-167", categoria := .regla_determinista, resumen := "Exención tributaria de vehículo de uso privado del turista dentro de plazos y condiciones.", funcionesAsociadas := ["vehiculoTuristaExentoArt167"] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Procedimientos simplificados para equipaje de viajero, menaje de casa y provisiones.", funcionesAsociadas := ["procedimientoSimplificadoViajeroArt168"] }
  , { unidadId := "art-169", categoria := .regla_determinista, resumen := "Cambio de régimen antes del vencimiento y prohibición absoluta de cambiar desde consumo.", funcionesAsociadas := ["cambioRegimenAduaneroPermitidoArt169"] }
  , { unidadId := "art-170", categoria := .regla_determinista, resumen := "Liquidación de cambio de régimen a consumo según tarifas y tipo de cambio de la aceptación.", funcionesAsociadas := ["liquidacionCambioAConsumoValidaArt170"] }
  , { unidadId := "art-171", categoria := .regla_determinista, resumen := "Exigibilidad invariable de tasas por servicios en todos los regímenes especiales.", funcionesAsociadas := ["tasaServicioExigibleEnRegimenEspecialArt171"] }
  , { unidadId := "art-172", categoria := .regla_determinista, resumen := "Transferencia de dominio en perfeccionamiento activo sujeta a autorización previa aduanera.", funcionesAsociadas := ["transferenciaPerfeccionamientoActivoValidaArt172"] }
  , { unidadId := "art-173", categoria := .regla_determinista, resumen := "Prevalencia del derecho de prenda especial y preferente del SENAE sobre mercancías.", funcionesAsociadas := ["prendaAduaneraPrevaleceArt173"] }
  , { unidadId := "art-174", categoria := .regla_determinista, resumen := "Carácter irrevocable, incondicional y de cobro inmediato de las garantías aduaneras.", funcionesAsociadas := ["garantiaAduaneraValidaArt174"] }
  , { unidadId := "art-175", categoria := .regla_determinista, resumen := "Sanción por simple trasgresión y destrucción inmediata de mercancía no apta para consumo humano.", funcionesAsociadas := ["infraccionYDestruccionAduaneraArt175"] }
  , { unidadId := "art-176", categoria := .regla_derrotable, resumen := "Plazo máximo de 3 días para inmovilización, retención provisional y aprehensión aduanera.", funcionesAsociadas := ["medidaPreventivaEnPlazoArt176"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_copci_b2_recargos_defensa_no_son_tributos_art108 :
    esTributoComercioExteriorArt108 .recargoDefensaComercial = false := by
  rfl

theorem thm_copci_b2_prescripcion_nunca_de_oficio_art120 :
    ∀ (a : Anios) (interr : Bool),
      prescripcionAduaneraDeclarableArt120 a interr false = false := by
  intro a interr
  rfl

theorem thm_copci_b2_hurto_o_robo_nacional_no_extingue_art122 :
    ∀ (enEtapa : Bool),
      extincionPorPerdidaTotalArt122 .sustraccionHurtoORoboNacional enEtapa = false := by
  intro enEtapa
  rfl

theorem thm_copci_b2_cambio_desde_consumo_siempre_prohibido_art169 :
    ∀ (antesVenc cumpleReq : Bool),
      cambioRegimenAduaneroPermitidoArt169 .importacionConsumo antesVenc cumpleReq = false := by
  intro antesVenc cumpleReq
  rfl

theorem thm_copci_b2_regimenes_especiales_no_liberan_tasas_art171 :
    ∀ (esp : Bool),
      tasaServicioExigibleEnRegimenEspecialArt171 esp = true := by
  intro esp
  rfl

theorem thm_copci_b2_exoneracion_agro_50_porciento_reduce_tasa_art72_2 :
    ∀ (t : CentavosUSD),
      (montoTasaAgroInsumoArt72_2 t true).valor ≤ t.valor := by
  intro t
  unfold montoTasaAgroInsumoArt72_2
  dsimp
  exact Nat.sub_le _ _

theorem thm_copci_b2_devolucion_simplificada_incompatible_art157_1 :
    ∀ (dae esIva : Bool),
      procedeDevolucionSimplificadaFOBArt157_1 dae true esIva = false := by
  intro dae esIva
  cases dae <;> cases esIva <;> rfl

theorem thm_copci_b2_medida_preventiva_excede_3_dias_invalida_art176 :
    ∀ (med : MedidaPreventivaAduaneraArt176) (d : Dias),
      d.valor > 3 →
      medidaPreventivaEnPlazoArt176 med d = false := by
  intro med d hd
  unfold medidaPreventivaEnPlazoArt176 plazoMaxMedidaPreventivaDiasArt176
  simp only [decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    composicionComexValidaArt71 true true = true ∧
    composicionComexValidaArt71 true false = false ∧
    importacionAgroquimicoPermitidaArt72_1 .bajaOModerada true = true ∧
    importacionAgroquimicoPermitidaArt72_1 .altamenteToxico true = false ∧
    importacionAgroquimicoPermitidaArt72_1 .extremadamenteToxico true = false ∧
    montoTasaAgroInsumoArt72_2 ⟨10000⟩ true = ⟨5000⟩ ∧
    montoTasaAgroInsumoArt72_2 ⟨10000⟩ false = ⟨10000⟩ ∧
    resolucionComexObligatoriaArt73 true = true ∧
    resolucionComexObligatoriaArt73 false = false ∧
    medidaTecnicaComercioValidaArt74 true = true ∧
    medidaTecnicaComercioValidaArt74 false = false ∧
    calcularArancelModalidadArt76 (.adValorem ⟨1500⟩) ⟨10000⟩ 10 = ⟨1500⟩ ∧
    calcularArancelModalidadArt76 (.especifico ⟨200⟩) ⟨10000⟩ 10 = ⟨2000⟩ ∧
    calcularArancelModalidadArt76 (.mixto ⟨1500⟩ ⟨200⟩) ⟨10000⟩ 10 = ⟨3500⟩ ∧
    calcularContingenteArancelarioArt77 15 10 ⟨100⟩ ⟨500⟩ = ⟨3500⟩ ∧
    medidaNoArancelariaComexValidaArt78 true = true ∧
    medidaNoArancelariaComexValidaArt78 false = false ∧
    restriccionExportacionPermitidaArt79 true true = true ∧
    restriccionExportacionPermitidaArt79 true false = false ∧
    vigilanciaPreviaImportacionValidaArt79_1 true true true = true ∧
    vigilanciaPreviaImportacionValidaArt79_1 true true false = false := by
  decide

example :
    tramiteElectronicoComercioValidoArt81 true = true ∧
    tramiteElectronicoComercioValidoArt81 false = false ∧
    nomenclaturaArancelariaValidaArt83 true false = true ∧
    nomenclaturaArancelariaValidaArt83 false false = false ∧
    certificacionOrigenNacionalValidaArt85 true true = true ∧
    certificacionOrigenNacionalValidaArt85 true false = false ∧
    verificacionOrigenImportacionValidaArt86 true = true ∧
    verificacionOrigenImportacionValidaArt86 false = false ∧
    nacionalizacionConGarantiaOrigenArt87 true true = true ∧
    nacionalizacionConGarantiaOrigenArt87 true false = false ∧
    medidaDefensaComercialProcedenteArt88 true true = true ∧
    medidaDefensaComercialProcedenteArt88 false true = false ∧
    vigenciaMedidaDefensaComercialArt89 .antidumping ⟨4⟩ false = true ∧
    vigenciaMedidaDefensaComercialArt89 .antidumping ⟨5⟩ false = true ∧
    vigenciaMedidaDefensaComercialArt89 .antidumping ⟨6⟩ false = false ∧
    vigenciaMedidaDefensaComercialArt89 .compensatoria ⟨5⟩ false = true ∧
    vigenciaMedidaDefensaComercialArt89 .compensatoria ⟨6⟩ false = false ∧
    vigenciaMedidaDefensaComercialArt89 .salvaguardia ⟨3⟩ false = true ∧
    vigenciaMedidaDefensaComercialArt89 .salvaguardia ⟨4⟩ false = true ∧
    vigenciaMedidaDefensaComercialArt89 .salvaguardia ⟨5⟩ false = false ∧
    vigenciaMedidaDefensaComercialArt89 .salvaguardia ⟨7⟩ true = true ∧
    vigenciaMedidaDefensaComercialArt89 .salvaguardia ⟨8⟩ true = true ∧
    vigenciaMedidaDefensaComercialArt89 .salvaguardia ⟨9⟩ true = false ∧
    devolucionMedidaProvisionalArt90 false = true ∧
    devolucionMedidaProvisionalArt90 true = false ∧
    revisionDefensaComercialValidaArt91 true true = true ∧
    revisionDefensaComercialValidaArt91 true false = false ∧
    coberturaSeguroCreditoExportacionArt94 true true = true ∧
    coberturaSeguroCreditoExportacionArt94 true false = false := by
  decide

example :
    principioBuenaFeYPublicidadArt104 true true = true ∧
    principioBuenaFeYPublicidadArt104 true false = false ∧
    esTributoComercioExteriorArt108 .derechoArancelario = true ∧
    esTributoComercioExteriorArt108 .recargoDefensaComercial = false ∧
    obligacionAduaneraPerfeccionadaArt109 true true = true ∧
    obligacionAduaneraPerfeccionadaArt109 true false = false ∧
    sujetoPasivoAduaneroHabilitadoArt111 true = true ∧
    sujetoPasivoAduaneroHabilitadoArt111 false = false ∧
    momentoNormativaAduaneraArt112 .docAcompanamientoImportacion = .fechaEmbarqueUltimoViaje ∧
    momentoNormativaAduaneraArt112 .tributoExportacion = .fechaIngresoZonaPrimaria ∧
    esExigibleObligacionAduaneraArt113 .declaracionAduanera true false = true ∧
    esExigibleObligacionAduaneraArt113 .liquidacionComplementariaOActo false true = true ∧
    pagoTributoAduaneroEnPlazoArt116 false false ⟨1⟩ = true ∧
    pagoTributoAduaneroEnPlazoArt116 false false ⟨2⟩ = true ∧
    pagoTributoAduaneroEnPlazoArt116 false false ⟨3⟩ = false ∧
    pagoTributoAduaneroEnPlazoArt116 true true ⟨10⟩ = true ∧
    recaudacionSistemaFinancieroValidaArt117 true = true ∧
    recaudacionSistemaFinancieroValidaArt117 false = false ∧
    procedeCoactivaAduaneraArt118 true = true ∧
    procedeCoactivaAduaneraArt118 false = false ∧
    procedeCompensacionAduaneraArt119 true true false = true ∧
    procedeCompensacionAduaneraArt119 true true true = false := by
  decide

example :
    prescripcionAduaneraDeclarableArt120 ⟨4⟩ false true = false ∧
    prescripcionAduaneraDeclarableArt120 ⟨5⟩ false true = true ∧
    prescripcionAduaneraDeclarableArt120 ⟨6⟩ false true = true ∧
    prescripcionAduaneraDeclarableArt120 ⟨5⟩ true true = false ∧
    prescripcionAduaneraDeclarableArt120 ⟨5⟩ false false = false ∧
    abandonoExpresoProcedeArt121 true true false false = true ∧
    abandonoExpresoProcedeArt121 true true true false = false ∧
    extincionPorPerdidaTotalArt122 .casoFortuitoOFuerzaMayorAceptada true = true ∧
    extincionPorPerdidaTotalArt122 .sustraccionHurtoORoboNacional true = false ∧
    procedeDecomisoMedioTransporteArt123 ⟨0⟩ ⟨91⟩ false = false ∧
    procedeDecomisoMedioTransporteArt123 ⟨1⟩ ⟨89⟩ false = false ∧
    procedeDecomisoMedioTransporteArt123 ⟨1⟩ ⟨90⟩ false = false ∧
    procedeDecomisoMedioTransporteArt123 ⟨1⟩ ⟨91⟩ false = true ∧
    procedeDecomisoMedioTransporteArt123 ⟨1⟩ ⟨91⟩ true = false ∧
    reclamoPresentadoEnTerminoArt124 ⟨19⟩ = true ∧
    reclamoPresentadoEnTerminoArt124 ⟨20⟩ = true ∧
    reclamoPresentadoEnTerminoArt124 ⟨21⟩ = false ∧
    resolucionImpugnacionEnPlazoArt124 .reclamoAdministrativo ⟨89⟩ = true ∧
    resolucionImpugnacionEnPlazoArt124 .reclamoAdministrativo ⟨90⟩ = true ∧
    resolucionImpugnacionEnPlazoArt124 .reclamoAdministrativo ⟨91⟩ = false ∧
    resolucionImpugnacionEnPlazoArt124 .recursoRevision ⟨119⟩ = true ∧
    resolucionImpugnacionEnPlazoArt124 .recursoRevision ⟨120⟩ = true ∧
    resolucionImpugnacionEnPlazoArt124 .recursoRevision ⟨121⟩ = false := by
  decide

example :
    porcentajeExencionSociedadPublicaArt125 ⟨4999⟩ true = ⟨4999⟩ ∧
    porcentajeExencionSociedadPublicaArt125 ⟨5000⟩ false = ⟨10000⟩ ∧
    porcentajeExencionSociedadPublicaArt125 ⟨5001⟩ false = ⟨10000⟩ ∧
    porcentajeExencionSociedadPublicaArt125 ⟨4999⟩ false = ⟨0⟩ ∧
    exencionImportacionZonaFrancaArt125_1 true true = true ∧
    exencionImportacionZonaFrancaArt125_1 true false = false ∧
    reimportacionMismoEstadoExentaArt126 true true = true ∧
    reimportacionMismoEstadoExentaArt126 true false = false ∧
    transferenciaMercanciaExentaArt127 ⟨4⟩ ⟨59⟩ false false = false ∧
    transferenciaMercanciaExentaArt127 ⟨5⟩ ⟨59⟩ false false = true ∧
    transferenciaMercanciaExentaArt127 ⟨4⟩ ⟨60⟩ false false = true ∧
    transferenciaMercanciaExentaArt127 ⟨2⟩ ⟨24⟩ true false = true ∧
    transferenciaMercanciaExentaArt127 ⟨2⟩ ⟨24⟩ false true = true ∧
    ingresoSalidaHabilitadoArt129 true = true ∧
    ingresoSalidaHabilitadoArt129 false = false ∧
    recepcionTransporteZonaPrimariaArt130 true true = true ∧
    recepcionTransporteZonaPrimariaArt130 true false = false ∧
    descargaYManifiestoValidoArt131 true true = true ∧
    descargaYManifiestoValidoArt131 false true = false ∧
    unidadCargaExentaTributosArt132 true false = true ∧
    unidadCargaExentaTributosArt132 true true = false ∧
    entregaADepositoTemporalValidaArt134 true = true ∧
    entregaADepositoTemporalValidaArt134 false = false ∧
    depositarioRespondePorSiniestroArt135 false = true ∧
    depositarioRespondePorSiniestroArt135 true = false ∧
    reconocimientoPrevioAutorizadoArt136 true true = true ∧
    reconocimientoPrevioAutorizadoArt136 false true = false ∧
    requiereDeclaracionAduaneraArt138 false = true ∧
    requiereDeclaracionAduaneraArt138 true = false ∧
    consultaAnticipadaVinculanteArt141 true true = true ∧
    consultaAnticipadaVinculanteArt141 false true = false := by
  decide

example :
    abandonoTacitoSubsanableArt142 ⟨19⟩ ⟨25⟩ false = false ∧
    abandonoTacitoSubsanableArt142 ⟨20⟩ ⟨25⟩ false = false ∧
    abandonoTacitoSubsanableArt142 ⟨21⟩ ⟨24⟩ false = true ∧
    abandonoTacitoSubsanableArt142 ⟨21⟩ ⟨25⟩ false = true ∧
    abandonoTacitoSubsanableArt142 ⟨21⟩ ⟨26⟩ false = false ∧
    abandonoTacitoSubsanableArt142 ⟨21⟩ ⟨25⟩ true = false ∧
    procedeAbandonoDefinitivoArt143 .noSubsanadoTacito ⟨24⟩ 0 ⟨0⟩ false = false ∧
    procedeAbandonoDefinitivoArt143 .noSubsanadoTacito ⟨25⟩ 0 ⟨0⟩ false = false ∧
    procedeAbandonoDefinitivoArt143 .noSubsanadoTacito ⟨26⟩ 0 ⟨0⟩ false = true ∧
    procedeAbandonoDefinitivoArt143 .ausenciaSegundaFechaAforo ⟨0⟩ 1 ⟨0⟩ false = false ∧
    procedeAbandonoDefinitivoArt143 .ausenciaSegundaFechaAforo ⟨0⟩ 2 ⟨0⟩ false = true ∧
    procedeAbandonoDefinitivoArt143 .ausenciaSegundaFechaAforo ⟨0⟩ 3 ⟨0⟩ false = true ∧
    procedeAbandonoDefinitivoArt143 .viajeroNoRetirado ⟨4⟩ 0 ⟨0⟩ false = false ∧
    procedeAbandonoDefinitivoArt143 .viajeroNoRetirado ⟨5⟩ 0 ⟨0⟩ false = false ∧
    procedeAbandonoDefinitivoArt143 .viajeroNoRetirado ⟨6⟩ 0 ⟨0⟩ false = true ∧
    procedeAbandonoDefinitivoArt143 .riesgoIntegralNoJustificado ⟨14⟩ 0 ⟨0⟩ false = false ∧
    procedeAbandonoDefinitivoArt143 .riesgoIntegralNoJustificado ⟨15⟩ 0 ⟨0⟩ false = false ∧
    procedeAbandonoDefinitivoArt143 .riesgoIntegralNoJustificado ⟨16⟩ 0 ⟨0⟩ false = true ∧
    procedeAbandonoDefinitivoArt143 .vehiculoTuristaRetenido ⟨0⟩ 0 ⟨0⟩ false = false ∧
    procedeAbandonoDefinitivoArt143 .vehiculoTuristaRetenido ⟨0⟩ 0 ⟨1⟩ false = true ∧
    procedeAbandonoDefinitivoArt143 .vehiculoTuristaRetenido ⟨0⟩ 0 ⟨2⟩ false = true ∧
    indemnizacionAbandonoRiesgoArt143 ⟨10000⟩ ⟨89⟩ = (⟨12000⟩, true) ∧
    indemnizacionAbandonoRiesgoArt143 ⟨10000⟩ ⟨90⟩ = (⟨12000⟩, true) ∧
    indemnizacionAbandonoRiesgoArt143 ⟨10000⟩ ⟨91⟩ = (⟨12000⟩, false) := by
  decide

example :
    correccionYLiquidacionConcurrenteArt144 true false = true ∧
    correccionYLiquidacionConcurrenteArt144 true true = false ∧
    requiereInspeccionNoIntrusivaArt144_1 true = true ∧
    requiereInspeccionNoIntrusivaArt144_1 false = false ∧
    admisionTemporalMismoEstadoValidaArt148 true true = true ∧
    admisionTemporalMismoEstadoValidaArt148 true false = false ∧
    cambioConsumoPerfeccionamientoActivoArt149 true = true ∧
    cambioConsumoPerfeccionamientoActivoArt149 false = false ∧
    reposicionFranquiciaArancelariaValidaArt150 true true = true ∧
    reposicionFranquiciaArancelariaValidaArt150 false true = false ∧
    tributacionProductoTerminadoTransformacionArt151 true = true ∧
    tributacionProductoTerminadoTransformacionArt151 false = false ∧
    reimportacionExentaCondicionesArt153 true true = true ∧
    reimportacionExentaCondicionesArt153 true false = false ∧
    exportacionTemporalMismoEstadoValidaArt155 true true = true ∧
    exportacionTemporalMismoEstadoValidaArt155 false true = false ∧
    exportacionTemporalPerfeccionamientoPasivoArt156 true true = true ∧
    exportacionTemporalPerfeccionamientoPasivoArt156 false true = false ∧
    procedeDevolucionCondicionadaArt157 true true = true ∧
    procedeDevolucionCondicionadaArt157 false true = false ∧
    procedeDevolucionSimplificadaFOBArt157_1 true false false = true ∧
    procedeDevolucionSimplificadaFOBArt157_1 true true false = false ∧
    ventaAlmacenLibreExentaArt158 true true = true ∧
    ventaAlmacenLibreExentaArt158 true false = false ∧
    almacenEspecialTransportePublicoArt159 true true = true ∧
    almacenEspecialTransportePublicoArt159 true false = false := by
  decide

example :
    feriaInternacionalRegimenArt160 true true = true ∧
    feriaInternacionalRegimenArt160 false true = false ∧
    reembarqueAutorizableArt162 false false false = true ∧
    reembarqueAutorizableArt162 true false false = false ∧
    reembarqueAutorizableArt162 false true false = true ∧
    reembarqueAutorizableArt162 false true true = false ∧
    despachoPostalSimplificadoArt164 ⟨40000⟩ ⟨40000⟩ = true ∧
    despachoPostalSimplificadoArt164 ⟨40001⟩ ⟨40000⟩ = false ∧
    despachoCourierSimplificadoArt165 true false = true ∧
    despachoCourierSimplificadoArt165 true true = false ∧
    traficoFronterizoExentoArt166 true true = true ∧
    traficoFronterizoExentoArt166 true false = false ∧
    vehiculoTuristaExentoArt167 true true = true ∧
    vehiculoTuristaExentoArt167 true false = false ∧
    procedimientoSimplificadoViajeroArt168 true = true ∧
    procedimientoSimplificadoViajeroArt168 false = false ∧
    cambioRegimenAduaneroPermitidoArt169 .suspensivoOLiberatorio true true = true ∧
    cambioRegimenAduaneroPermitidoArt169 .importacionConsumo true true = false ∧
    liquidacionCambioAConsumoValidaArt170 true true = true ∧
    liquidacionCambioAConsumoValidaArt170 false true = false ∧
    tasaServicioExigibleEnRegimenEspecialArt171 true = true ∧
    transferenciaPerfeccionamientoActivoValidaArt172 true = true ∧
    transferenciaPerfeccionamientoActivoValidaArt172 false = false ∧
    prendaAduaneraPrevaleceArt173 true = true ∧
    prendaAduaneraPrevaleceArt173 false = false ∧
    garantiaAduaneraValidaArt174 true true true = true ∧
    garantiaAduaneraValidaArt174 true false true = false ∧
    infraccionYDestruccionAduaneraArt175 true true true = true ∧
    infraccionYDestruccionAduaneraArt175 true true false = false ∧
    medidaPreventivaEnPlazoArt176 .inmovilizacion ⟨2⟩ = true ∧
    medidaPreventivaEnPlazoArt176 .retencionProvisional ⟨3⟩ = true ∧
    medidaPreventivaEnPlazoArt176 .aprehension ⟨4⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelA.COPCI.Bloque02
