import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.LeyInquilinato.Bloque01

Formalización granular integral de las 60 unidades del Bloque01 de la
**Ley de Inquilinato** (`ley-de-inquilinato`, excluyendo el núcleo artesanal
`art-1`, `art-17`, `art-28`, `art-30`, `art-33`, `art-42`):
- Supletoriedad civil/procesal, habitabilidad y reparaciones con recargo del 10 % y sanciones (Arts. 2–7)
- Registro de Arrendamientos, certificado en 4 meses, tasas ≤ 5 sucres, multa 50–500 sucres y 6 meses (Arts. 8–16)
- Fijación de pensiones, prohibición de incremento automático ≤ 2 SMV, sobrecobro 2 años y mobiliario 25 % (Arts. 18–26)
- Forma escrita > 1 SBU en 30 días, transferencia (3 meses / 1 mes), fallecimiento (30 días), opción 15 años, subarriendo ≤ 3 meses (Arts. 27–41)
- Jurisdicción, procedimiento sumario, requisitos de demanda, prescripción 6 meses / 2 años, depósito 48 h, exoneración 5 años, anticrético 90 días / 50 % y transitorias (Arts. 43–62 y DT 1–4).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.LeyInquilinato.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-inquilinato"
def codigoPadre : String := "LeyInquilinato"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9"
  , "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-18"
  , "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26"
  , "art-27", "art-29", "art-31", "art-32", "art-34", "art-35", "art-36", "art-37"
  , "art-38", "art-39", "art-40", "art-41", "art-43", "art-44", "art-45", "art-46"
  , "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53", "art-54"
  , "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

structure CondicionesLocalArt3 where
  serviciosHigienicosCompletos : Bool
  aireacionYLuzSuficientes : Bool
  aguaPotableYLuzElectrica : Bool
  sinPeligroRuina : Bool
  certificadoSanidad : Bool
  deriving DecidableEq, Repr, BEq

inductive OrganoRegistroArrendamientosArt8 where
  | oficinaRegistroArrendamientos
  | jefaturaCatastrosMunicipales
  deriving DecidableEq, Repr, BEq

structure DatosInscripcionPredioArt9 where
  nombreYDireccionArrendador : Bool
  ubicacionYSuperficie : Bool
  serviciosExistentes : Bool
  avaluoCatastralComercial : Bool
  inventarioSiAmoblado : Bool
  deriving DecidableEq, Repr, BEq

inductive RemedioMobiliarioArt26 where
  | entregaODescuentoProporcional
  | terminacionContratoPorFaltaEsencial
  | sinIncumplimiento
  deriving DecidableEq, Repr, BEq

inductive FormaContratoArt27 where
  | verbal
  | escrito
  deriving DecidableEq, Repr, BEq

inductive DestinoInmuebleDT3 where
  | vivienda
  | viviendaTaller
  | viviendaNegocio
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 2 LI: aplicación supletoria de los Códigos Civil y de Procedimiento Civil en lo no previsto. -/
def aplicaSupletoriaInquilinatoArt2 (previstoEnLeyInquilinato esPertinente : Bool) : Bool :=
  !previstoEnLeyInquilinato && esPertinente

/-- Art. 3 LI: requisitos mínimos de habitabilidad y sanidad para locales destinados al arrendamiento. -/
def localCumpleCondicionesArt3 (c : CondicionesLocalArt3) (cumpleOrdenanzas : Bool) : Bool :=
  cumpleOrdenanzas && c.serviciosHigienicosCompletos && c.aireacionYLuzSuficientes &&
  c.aguaPotableYLuzElectrica && c.sinPeligroRuina && c.certificadoSanidad

/-- Art. 4 LI: obligación del arrendador de realizar reparaciones necesarias dentro del plazo judicial. -/
def arrendadorCumpleReparacionesArt4
    (reparacionesRealizadas ordenadaPorJuez dentroPlazoJudicial : Bool) : Bool :=
  reparacionesRealizadas && (!ordenadaPorJuez || dentroPlazoJudicial)

/-- Art. 5 LI: reparación por el inquilino tras vencimiento de plazo y descuento con `10 %` (`1000` bps) de recargo. -/
def recargoReparacionInquilinoBpsArt5 : PuntosBase := ⟨1000⟩

def descuentoReparacionConRecargoArt5
    (plazoVencido autorizacionJudicial : Bool) (valorInvertido : CentavosUSD) : CentavosUSD :=
  if plazoVencido && autorizacionJudicial then
    ⟨valorInvertido.valor + aplicarPuntosBase valorInvertido.valor recargoReparacionInquilinoBpsArt5⟩
  else ⟨0⟩

/-- Art. 6 LI: multa de `1` pensión mensual (`3` por reincidencia) e indemnización de `3` meses por desocupación. -/
def mesesMultaIncumplimientoArt6 : Nat := 1
def mesesMultaReincidenciaArt6 : Nat := 3
def mesesIndemnizacionDesocupacionArt6 : Nat := 3

def sancionEIndemnizacionArrendadorArt6
    (incurreEnInfraccion reincidente obligoDesocupar : Bool) (pensionMensual : CentavosUSD) :
    CentavosUSD × CentavosUSD :=
  if !incurreEnInfraccion then (⟨0⟩, ⟨0⟩)
  else
    let multa := if reincidente
      then pensionMensual.valor * mesesMultaReincidenciaArt6
      else pensionMensual.valor * mesesMultaIncumplimientoArt6
    let indem := if obligoDesocupar
      then pensionMensual.valor * mesesIndemnizacionDesocupacionArt6
      else 0
    (⟨multa⟩, ⟨indem⟩)

/-- Art. 7 LI: cobro por daños imputables al inquilino con aumento del `10 %` (`1000` bps) tras plazo judicial. -/
def recargoReparacionArrendadorBpsArt7 : PuntosBase := ⟨1000⟩

def cobroReparacionDanosInquilinoArt7
    (responsableInquilino vencidoPlazoJudicial : Bool) (valorInvertido : CentavosUSD) : CentavosUSD :=
  if responsableInquilino && vencidoPlazoJudicial then
    ⟨valorInvertido.valor + aplicarPuntosBase valorInvertido.valor recargoReparacionArrendadorBpsArt7⟩
  else ⟨0⟩

/-- Art. 8 LI: órgano competente para el Registro de Arrendamientos según cantón o resolución municipal. -/
def organoRegistroArrendamientosArt8
    (esQuitoOGuayaquil concejoResolvioOficinaPropia : Bool) : OrganoRegistroArrendamientosArt8 :=
  if esQuitoOGuayaquil || concejoResolvioOficinaPropia then .oficinaRegistroArrendamientos
  else .jefaturaCatastrosMunicipales

/-- Art. 9 LI: verificación de los datos obligatorios de inscripción del predio arrendado. -/
def inscripcionPredioCompletaArt9 (d : DatosInscripcionPredioArt9) : Bool :=
  d.nombreYDireccionArrendador && d.ubicacionYSuperficie && d.serviciosExistentes &&
  d.avaluoCatastralComercial && d.inventarioSiAmoblado

/-- Art. 10 LI: plazo máximo de `4` meses para fijar pensión máxima y entregar certificado de inscripción. -/
def plazoMaxCertificadoMesesArt10 : Meses := ⟨4⟩

def certificadoFijacionEnPlazoArt10 (mesesTranscurridos : Meses) (fijoPension : Bool) : Bool :=
  fijoPension && decide (mesesTranscurridos.valor ≤ plazoMaxCertificadoMesesArt10.valor)

/-- Art. 11 LI: tasa municipal máxima de `5` sucres por predio para inscripción y certificado. -/
def tasaMaxInscripcionSucresArt11 : Nat := 5

def tasaInscripcionValidaArt11 (tasaSucres : Nat) : Bool :=
  decide (tasaSucres ≤ tasaMaxInscripcionSucresArt11)

/-- Art. 12 LI: prohibición de arrendar sin certificado; multa de `50` a `500` sucres salvo culpa municipal. -/
def multaMinSinCertificadoSucresArt12 : Nat := 50
def multaMaxSinCertificadoSucresArt12 : Nat := 500

def arrendamientoConCertificadoOSancionArt12
    (tieneCertificado culpaMunicipal : Bool) (multaSucres : Nat) : Bool :=
  if tieneCertificado || culpaMunicipal then decide (multaSucres == 0)
  else decide (multaSucres ≥ multaMinSinCertificadoSucresArt12 &&
               multaSucres ≤ multaMaxSinCertificadoSucresArt12)

/-- Art. 13 LI: facultad permanente de inspección de predios inscritos por la Oficina de Registro. -/
def inspeccionRegistroPermitidaArt13 (predioInscrito : Bool) : Bool :=
  predioInscrito

/-- Art. 14 LI: multa de `6` meses de pensión por falta de inscripción (`50 %` inquilino y `50 %` Estado). -/
def mesesMultaNoInscripcionArt14 : Nat := 6
def cuotaInquilinoMultaBpsArt14 : PuntosBase := ⟨5000⟩
def cuotaEstadoMultaBpsArt14 : PuntosBase := ⟨5000⟩

def repartoMultaNoInscripcionArt14 (predioInscrito : Bool) (pensionMensual : CentavosUSD) :
    CentavosUSD × CentavosUSD :=
  if predioInscrito then (⟨0⟩, ⟨0⟩)
  else
    let total := pensionMensual.valor * mesesMultaNoInscripcionArt14
    ( ⟨aplicarPuntosBase total cuotaInquilinoMultaBpsArt14⟩
    , ⟨aplicarPuntosBase total cuotaEstadoMultaBpsArt14⟩
    )

/-- Art. 15 LI: exoneración de inscripción municipal para entidades públicas y privadas con finalidad pública. -/
def exoneradoInscripcionPredioArt15 (esEntidadPublicaOFinalidadPublica : Bool) : Bool :=
  esEntidadPublicaOFinalidadPublica

/-- Art. 16 LI: sujeción de entidades exoneradas del Art. 15 a los límites legales máximos de pensión. -/
def institucionPublicaRespetaTopeArt16 (pensionCobrada limiteLegal : CentavosUSD) : Bool :=
  decide (pensionCobrada.valor ≤ limiteLegal.valor)

/-- Art. 18 LI: prohibición de pactar incremento automático durante los 2 años cuando canon ≤ `2` SMV. -/
def topeSMVProhibicionIncrementoArt18 : Nat := 2

def pactoIncrementoAutomaticoValidoArt18
    (destinoVivienda dentroVigenciaMinima pactaIncremento : Bool) (canonSMV : Nat) : Bool :=
  if !pactaIncremento then true
  else !(destinoVivienda && dentroVigenciaMinima && decide (canonSMV ≤ topeSMVProhibicionIncrementoArt18))

/-- Art. 19 LI: sanción por sobrecobro (multa `1` canon + devolución exceso) y prescripción en `2` años. -/
def aniosPrescripcionSobrecobroArt19 : Anios := ⟨2⟩

def sancionYDevolucionSobrecobroArt19
    (cobrado fijado : CentavosUSD) (aniosTranscurridos : Anios) : CentavosUSD × CentavosUSD :=
  if cobrado.valor > fijado.valor && decide (aniosTranscurridos.valor ≤ aniosPrescripcionSobrecobroArt19.valor) then
    (cobrado, ⟨cobrado.valor - fijado.valor⟩)
  else (⟨0⟩, ⟨0⟩)

/-- Art. 20 LI: autorización provisional sin avalúo comercial o en edificio no terminado que cumpla Art. 3. -/
def autorizacionProvisionalLocalArt20
    (tieneAvaluoComercial inspeccionPrevia edificioTerminado cumpleArt3 : Bool) : Bool :=
  if !tieneAvaluoComercial then inspeccionPrevia && cumpleArt3
  else edificioTerminado || cumpleArt3

/-- Art. 21 LI: aumento de pensión por mejoras (no mantenimiento ni Art. 3) o `2` años desde última fijación. -/
def aniosMinEntreFijacionesArt21 : Anios := ⟨2⟩

def aumentoPensionProcedeArt21
    (obrasMejora soloMantenimientoOArt3 : Bool) (aniosDesdeUltimaFijacion : Anios) : Bool :=
  (obrasMejora && !soloMantenimientoOArt3) ||
  decide (aniosDesdeUltimaFijacion.valor ≥ aniosMinEntreFijacionesArt21.valor)

/-- Art. 22 LI: irrenunciabilidad absoluta de los derechos de los inquilinos. -/
def renunciaDerechoInquilinoValidaArt22 (implicaRenunciaDerechosInquilino : Bool) : Bool :=
  !implicaRenunciaDerechosInquilino

/-- Art. 23 LI: procedencia de rebaja de pensión por mal estado no imputable al arrendatario. -/
def rebajaPensionMalEstadoProcedeArt23 (localMalEstado imputableAlArrendatario : Bool) : Bool :=
  localMalEstado && !imputableAlArrendatario

/-- Art. 24 LI: valor de uso de muebles; si no consta por escrito, se presume `25 %` (`2500` bps) de la pensión. -/
def porcentajeDefectoMobiliarioBpsArt24 : PuntosBase := ⟨2500⟩

def valorUsoMobiliarioArt24
    (constaPorEscrito : Bool) (valorPactado pensionTotal : CentavosUSD) : CentavosUSD :=
  if constaPorEscrito then valorPactado
  else ⟨aplicarPuntosBase pensionTotal.valor porcentajeDefectoMobiliarioBpsArt24⟩

/-- Art. 25 LI: en vivienda, la renta por mobiliario no puede exceder la pensión máxima legal de la vivienda. -/
def rentaMobiliarioEnTopeArt25
    (destinoVivienda : Bool) (rentaMobiliario pensionMaxLegalVivienda : CentavosUSD) : Bool :=
  !destinoVivienda || decide (rentaMobiliario.valor ≤ pensionMaxLegalVivienda.valor)

/-- Art. 26 LI: remedios ante falta de entrega de muebles según si la parte faltante es esencial. -/
def remedioFaltaMobiliarioArt26 (mueblesFaltantes faltaEsencial : Bool) : RemedioMobiliarioArt26 :=
  if !mueblesFaltantes then .sinIncumplimiento
  else if faltaEsencial then .terminacionContratoPorFaltaEsencial
  else .entregaODescuentoProporcional

/-- Art. 27 LI: validez de forma verbal o escrita del contrato de arrendamiento (salvo regla Art. 29). -/
def formaContratoPermitidaArt27 (f : FormaContratoArt27) : Bool :=
  match f with
  | .verbal => true
  | .escrito => true

/-- Art. 29 LI: contratos > `1` SBU deben celebrarse por escrito y registrarse ante notario en `30` días. -/
def umbralSBUContratoEscritoArt29 : SBU := ⟨1⟩
def plazoRegistroNotarialDiasArt29 : Dias := ⟨30⟩

def formalizacionYRegistroContratoArt29
    (canonSBU : SBU) (esEscrito registradoNotario : Bool) (diasDesdeCelebracion : Dias) : Bool :=
  if canonSBU.cantidad ≤ umbralSBUContratoEscritoArt29.cantidad then true
  else esEscrito && registradoNotario && decide (diasDesdeCelebracion.valor ≤ plazoRegistroNotarialDiasArt29.valor)

/-- Art. 31 LI: transferencia de dominio termina contrato (`3` meses desocupación) salvo falta de desahucio
    en `1` mes desde inscripción o existencia de escritura pública inscrita. -/
def mesesDesocupacionTransferenciaArt31 : Meses := ⟨3⟩
def mesesPlazoDesahucioTransferenciaArt31 : Meses := ⟨1⟩

def contratoSubsisteTrasTransferenciaArt31
    (escrituraPublicaInscrita : Bool) (mesesSinDesahucioDesdeInscripcion : Meses) : Bool :=
  escrituraPublicaInscrita ||
  decide (mesesSinDesahucioDesdeInscripcion.valor > mesesPlazoDesahucioTransferenciaArt31.valor)

def plazoDesocupacionTransferenciaMesesArt31 (subsisteContrato : Bool) : Meses :=
  if subsisteContrato then ⟨0⟩ else mesesDesocupacionTransferenciaArt31

/-- Art. 32 LI: subsistencia del contrato tras fallecimiento del inquilino si familia/dependientes
    convivientes designan mandatario en `30` días. -/
def plazoMandatarioFallecimientoDiasArt32 : Dias := ⟨30⟩

def subsistenciaContratoPorFallecimientoArt32
    (familiaresOACargoConvivientes deseanContinuar : Bool) (diasDesignacionMandatario : Dias) : Bool :=
  familiaresOACargoConvivientes && deseanContinuar &&
  decide (diasDesignacionMandatario.valor ≤ plazoMandatarioFallecimientoDiasArt32.valor)

/-- Art. 34 LI: embargo sustituye al arrendador por depositario sin desalojo hasta el remate. -/
def efectoEmbargoSobreArrendamientoArt34 (remateVerificado : Bool) : Bool :=
  !remateVerificado

/-- Art. 35 LI: terminación por el arrendatario en contrato sin plazo o verbal con `1` mes de aviso previo. -/
def mesesAvisoPrevioArrendatarioArt35 : Meses := ⟨1⟩

def terminacionPorArrendatarioValidaArt35
    (sinPlazoOVerbal esExcepcionArt28 : Bool) (mesesAvisoPrevio : Meses) : Bool :=
  sinPlazoOVerbal && !esExcepcionArt28 &&
  decide (mesesAvisoPrevio.valor ≥ mesesAvisoPrevioArrendatarioArt35.valor)

/-- Art. 36 LI: prohibición de ceder o subarrendar sin autorización escrita y prohibición de sub-subarriendo. -/
def cesionOSubarriendoPermitidoArt36
    (autorizacionEscrita esSubarrendatarioOCesionarioQueVuelveASubarrendar : Bool) : Bool :=
  autorizacionEscrita && !esSubarrendatarioOCesionarioQueVuelveASubarrendar

/-- Art. 37 LI: primera opción de compra por ocupación ininterrumpida de `15` años o más cuando propietario vende. -/
def aniosMinOpcionCompraArt37 : Anios := ⟨15⟩

def tienePrimeraOpcionCompraArt37
    (aniosOcupacionIninterrumpida : Anios) (exclusivoViviendaOTaller propietarioDecideVender : Bool) : Bool :=
  decide (aniosOcupacionIninterrumpida.valor ≥ aniosMinOpcionCompraArt37.valor) &&
  exclusivoViviendaOTaller && propietarioDecideVender

/-- Art. 38 LI: prohibición de subarrendamiento de vivienda salvo ocasional/temporario ≤ `3` meses. -/
def plazoMaxSubarriendoOcasionalMesesArt38 : Meses := ⟨3⟩

def subarriendoViviendaPermitidoArt38 (esOcasionalOTemporario : Bool) (plazoMeses : Meses) : Bool :=
  esOcasionalOTemporario &&
  decide (plazoMeses.valor ≥ 1 && plazoMeses.valor ≤ plazoMaxSubarriendoOcasionalMesesArt38.valor)

/-- Art. 39 LI: subarrendatario sin autorización tiene `30` días para permanecer e indemnización de `3` meses. -/
def diasPermanenciaSubarrendatarioNoAutArt39 : Dias := ⟨30⟩
def mesesIndemnizacionSubarrendadorArt39 : Nat := 3

def derechosSubarrendatarioNoAutorizadoArt39
    (diasDesdeNotificacion : Dias) (pensionMensual : CentavosUSD) : Bool × CentavosUSD :=
  ( decide (diasDesdeNotificacion.valor ≤ diasPermanenciaSubarrendatarioNoAutArt39.valor)
  , ⟨pensionMensual.valor * mesesIndemnizacionSubarrendadorArt39⟩
  )

/-- Art. 40 LI: el desalojo imputable al arrendatario no perjudica al subarrendatario legal, quien sigue directo. -/
def subarrendatarioLegalContinuaDirectoArt40 (subarrendamientoLegal causaImputableSoloArrendatario : Bool) : Bool :=
  subarrendamientoLegal && causaImputableSoloArrendatario

/-- Art. 41 LI: extensión de derechos y obligaciones legales a los subarrendadores. -/
def aplicaRegimenASubarrendadorArt41 (esSubarrendador : Bool) : Bool :=
  esSubarrendador

/-- Art. 43 LI: designación y subrogación de jueces de inquilinato conforme al COFJ. -/
def juezInquilinatoDesignadoCOFJArt43 (designadoPorCJConformeCOFJ : Bool) : Bool :=
  designadoPorCJConformeCOFJ

/-- Art. 44 LI: competencia exclusiva de jueces de inquilinato en cantones donde existen. -/
def competenciaJuezInquilinatoArt44 (existeJuezInquilinatoEnCanton : Bool) : Bool :=
  existeJuezInquilinatoEnCanton

/-- Art. 45 LI: competencia fijada conforme a las reglas generales del COFJ. -/
def competenciaPorReglasCOFJArt45 (cumpleReglasCOFJ : Bool) : Bool :=
  cumpleReglasCOFJ

/-- Art. 46 LI: procedimiento sumario para idoneidad, privación de servicios y vecindad en propiedad horizontal. -/
def tramiteSumarioInquilinatoProcedeArt46
    (materiaIdoneidadOPrivacionServicios controversiaVecindadPH : Bool) : Bool :=
  materiaIdoneidadOPrivacionServicios || controversiaVecindadPH

/-- Art. 47 LI: requisitos documentales obligatorios de la demanda del arrendador. -/
def demandaArrendadorAdmisibleArt47
    (adjuntaCertificadoFijacionOCopiaInscripcion adjuntaContratoODeclaracionJuramentada cumpleCOGEP : Bool) : Bool :=
  adjuntaCertificadoFijacionOCopiaInscripcion && adjuntaContratoODeclaracionJuramentada && cumpleCOGEP

/-- Art. 48 LI: oposiciones taxativas al desahucio por demolición o por transferencia de dominio. -/
def oposicionDesahucioAdmisibleArt48
    (esDemolicion localFueraAreaAutorizada
     esTransferenciaDominio pasoMasDeUnMes tieneContratoArt29 : Bool) : Bool :=
  if esDemolicion then localFueraAreaAutorizada
  else if esTransferenciaDominio then pasoMasDeUnMes || tieneContratoArt29
  else false

/-- Art. 49 LI: intervención de menores con representante legal sin dictamen fiscal salvo excepción judicial. -/
def requiereVistaMenoresOFiscalArt49 (razonesEspecialesProteccionJuez : Bool) : Bool :=
  razonesEspecialesProteccionJuez

/-- Art. 50 LI: prescripción de acciones de reintegro/sanción en `6` meses, o `2` años si pensión ≤ `2000` sucres. -/
def mesesPrescripcionGeneralArt50 : Meses := ⟨6⟩
def umbralSucresPrescripcionLargaArt50 : Nat := 2000
def aniosPrescripcionLargaArt50 : Anios := ⟨2⟩

def accionReintegroEnPlazoArt50 (pensionSucres : Nat) (mesesTranscurridos : Meses) : Bool :=
  let topeMeses := if pensionSucres ≤ umbralSucresPrescripcionLargaArt50
    then aniosPrescripcionLargaArt50.valor * 12
    else mesesPrescripcionGeneralArt50.valor
  decide (mesesTranscurridos.valor ≤ topeMeses)

/-- Art. 51 LI: sujeción de inmuebles urbanos, vivienda rural, anticresis y vecindad PH a competencia/procedimiento. -/
def sujetoACompetenciaYProcedimientoArt51
    (urbanoOViviendaTallerComercioRural anticresisVivienda vecindadPropiedadHorizontal : Bool) : Bool :=
  urbanoOViviendaTallerComercioRural || anticresisVivienda || vecindadPropiedadHorizontal

/-- Art. 52 LI: prohibición de desalojo mientras arrendador deba indemnización o devolución acreditada Art. 19. -/
def desalojoPermitidoSinDeudaArt52 (arrendadorDebeConProvidenciaOPruebaPlena deudaPagada : Bool) : Bool :=
  !arrendadorDebeConProvidenciaOPruebaPlena || deudaPagada

/-- Art. 53 LI: depósito judicial ante negativa de cobro y notificación en `48` horas sin derechos judiciales. -/
def plazoNotificacionDepositoHorasArt53 : Horas := ⟨48⟩

def depositoJudicialPensionValidoArt53 (arrendadorRehusoRecibir : Bool) (horasNotificacion : Horas) : Bool :=
  arrendadorRehusoRecibir && decide (horasNotificacion.valor ≤ plazoNotificacionDepositoHorasArt53.valor)

/-- Art. 54 LI: depósito ante Juez sin petición escrita ni gravamen cuando canon ≤ `2000` sucres mensuales. -/
def topeSucresDepositoSinPeticionArt54 : Nat := 2000

def depositoSinPeticionEscritaProcedeArt54 (canonMensualSucres : Nat) : Bool :=
  decide (canonMensualSucres ≤ topeSucresDepositoSinPeticionArt54)

/-- Art. 55 LI: obligación de depositar pensiones retenidas; falta de depósito > `2` meses termina contrato. -/
def mesesMoraRetencionTerminacionArt55 : Meses := ⟨2⟩

def moraDepositoRetencionTerminaContratoArt55
    (ordenRetencionVigente : Bool) (mesesSinDepositar : Meses) : Bool :=
  ordenRetencionVigente && decide (mesesSinDepositar.valor > mesesMoraRetencionTerminacionArt55.valor)

/-- Art. 56 LI: responsabilidad de arrendador/arrendatario por culpa propia y de familia, huéspedes o dependientes. -/
def responsablePorCulpaPropiaYDependientesArt56 (culpaPropia culpaFamiliaHuespedODependiente : Bool) : Bool :=
  culpaPropia || culpaFamiliaHuespedODependiente

/-- Art. 58 LI: acción directa simultánea contra subarrendatario por deterioros y derecho de repetición. -/
def accionDirectaDeteriorosSubarrendatarioArt58 (deterioroCausadoPorSubarrendatario : Bool) : Bool :=
  deterioroCausadoPorSubarrendatario

/-- Art. 59 LI: cuantía del juicio igual a pensión de `6` meses o tiempo estipulado si es menor. -/
def mesesCuantiaJuicioArt59 : Meses := ⟨6⟩

def cuantiaJuicioInquilinatoArt59 (pensionMensual : CentavosUSD) (mesesEstipulados : Meses) : CentavosUSD :=
  ⟨pensionMensual.valor * Nat.min mesesCuantiaJuicioArt59.valor mesesEstipulados.valor⟩

/-- Art. 60 LI: actuación del Oficial Mayor en juzgados de Inquilinato a falta de Secretario. -/
def oficialMayorPuedeActuarArt60 (faltaSecretario : Bool) : Bool :=
  faltaSecretario

/-- Art. 61 LI: exoneración por `5` años de impuestos prediales urbanos a edificios nuevos (excluye suelo). -/
def aniosExoneracionEdificiosArt61 : Anios := ⟨5⟩

def exoneradoImpuestoPredialEdificioArt61
    (esEdificioConstruidoEnPerimetroUrbano esSuelo existenLeyesEspeciales : Bool)
    (aniosDesdeTerminacion : Anios) : Bool :=
  esEdificioConstruidoEnPerimetroUrbano && !esSuelo && !existenLeyesEspeciales &&
  decide (aniosDesdeTerminacion.valor ≤ aniosExoneracionEdificiosArt61.valor)

/-- Art. 62 LI: registro de mutuo anticrético en `90` días o multa del `50 %` (`5000` bps) de pensiones de un año. -/
def plazoRegistroAnticreticoDiasArt62 : Dias := ⟨90⟩
def porcentajeMultaAnticreticoBpsArt62 : PuntosBase := ⟨5000⟩

def multaIncumplimientoAnticreticoArt62
    (diasDesdeCelebracion : Dias) (registradoEnPlazo : Bool) (pensionAnual : CentavosUSD) : CentavosUSD :=
  if registradoEnPlazo && decide (diasDesdeCelebracion.valor ≤ plazoRegistroAnticreticoDiasArt62.valor) then ⟨0⟩
  else ⟨aplicarPuntosBase pensionAnual.valor porcentajeMultaAnticreticoBpsArt62⟩

/-- DT 1 LI: declaración juramentada ante Juez como documento habilitante Art. 47 a falta de contrato escrito. -/
def declaracionJuramentadaHabilitanteDT1 (sinContratoEscrito declaracionRegistrada : Bool) : Bool :=
  sinContratoEscrito && declaracionRegistrada

/-- DT 2 LI: congelamiento y prórroga por `2` años de pensiones ≤ `6` SMVG desde mayo de 2000. -/
def aniosCongelamientoDT2 : Anios := ⟨2⟩
def topeSMVGCongelamientoDT2 : Nat := 6

def aplicaCongelamientoDT2 (cuantiaSMVG : Nat) (aniosDesdeMayo2000 : Anios) : Bool :=
  decide (cuantiaSMVG ≤ topeSMVGCongelamientoDT2) &&
  decide (aniosDesdeMayo2000.valor ≤ aniosCongelamientoDT2.valor)

/-- DT 3 LI: tope de canon en renovación bajo DT2: `5 %` (`500` bps) vivienda, `10 %` (`1000` bps) taller/negocio. -/
def topeCanonViviendaBpsDT3 : PuntosBase := ⟨500⟩
def topeCanonTallerNegocioBpsDT3 : PuntosBase := ⟨1000⟩

def canonRenovacionEnTopeDT3
    (destino : DestinoInmuebleDT3) (canonBase nuevoCanon : CentavosUSD) : Bool :=
  let bps := match destino with
    | .vivienda => topeCanonViviendaBpsDT3
    | .viviendaTaller => topeCanonTallerNegocioBpsDT3
    | .viviendaNegocio => topeCanonTallerNegocioBpsDT3
  decide (nuevoCanon.valor ≤ canonBase.valor + aplicarPuntosBase canonBase.valor bps)

/-- DT 4 LI: obligación de acompañar último contrato al inscribir; multa equivalente a `3` meses de canon. -/
def mesesMultaInscripcionDT4 : Nat := 3

def multaInscripcionContratoDT4 (acompanoUltimoContrato : Bool) (canonFijado : CentavosUSD) : CentavosUSD :=
  if acompanoUltimoContrato then ⟨0⟩
  else ⟨canonFijado.valor * mesesMultaInscripcionDT4⟩

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque01 (60/60 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .regla_derrotable, resumen := "Supletoriedad de los Códigos Civil y de Procedimiento Civil en lo no previsto.", funcionesAsociadas := ["aplicaSupletoriaInquilinatoArt2"] }
  , { unidadId := "art-3", categoria := .regla_determinista, resumen := "Condiciones mínimas de habitabilidad, servicios, aireación, seguridad y sanidad.", funcionesAsociadas := ["CondicionesLocalArt3", "localCumpleCondicionesArt3"] }
  , { unidadId := "art-4", categoria := .regla_determinista, resumen := "Obligación del arrendador de efectuar reparaciones necesarias en plazo judicial.", funcionesAsociadas := ["arrendadorCumpleReparacionesArt4"] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Reparación por arrendatario previa autorización judicial y descuento con 10 % de recargo.", funcionesAsociadas := ["recargoReparacionInquilinoBpsArt5", "descuentoReparacionConRecargoArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Multa de 1 a 3 pensiones e indemnización de 3 meses por incumplir reparaciones o privar servicios.", funcionesAsociadas := ["mesesMultaIncumplimientoArt6", "mesesMultaReincidenciaArt6", "mesesIndemnizacionDesocupacionArt6", "sancionEIndemnizacionArrendadorArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Reparación de daños por inquilino o cobro con recargo del 10 % y terminación.", funcionesAsociadas := ["recargoReparacionArrendadorBpsArt7", "cobroReparacionDanosInquilinoArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Competencia de oficinas de Registro de Arrendamientos y Jefaturas de Catastros.", funcionesAsociadas := ["OrganoRegistroArrendamientosArt8", "organoRegistroArrendamientosArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "Inscripción de predios urbanos y contenido mínimo del registro.", funcionesAsociadas := ["DatosInscripcionPredioArt9", "inscripcionPredioCompletaArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Fijación de pensión máxima y entrega de certificado en plazo máximo de 4 meses.", funcionesAsociadas := ["plazoMaxCertificadoMesesArt10", "certificadoFijacionEnPlazoArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Límite de 5 sucres por predio para tasas de inscripción y certificado.", funcionesAsociadas := ["tasaMaxInscripcionSucresArt11", "tasaInscripcionValidaArt11"] }
  , { unidadId := "art-12", categoria := .regla_derrotable, resumen := "Prohibición de arrendar sin certificado; multa de 50 a 500 sucres salvo culpa municipal.", funcionesAsociadas := ["multaMinSinCertificadoSucresArt12", "multaMaxSinCertificadoSucresArt12", "arrendamientoConCertificadoOSancionArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Facultad de inspección en cualquier tiempo sobre predios inscritos.", funcionesAsociadas := ["inspeccionRegistroPermitidaArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Multa de 6 meses de pensiones por no inscribir predio (50 % inquilino, 50 % Estado).", funcionesAsociadas := ["mesesMultaNoInscripcionArt14", "cuotaInquilinoMultaBpsArt14", "cuotaEstadoMultaBpsArt14", "repartoMultaNoInscripcionArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Exoneración de inscripción para entidades de derecho público y privadas de finalidad pública.", funcionesAsociadas := ["exoneradoInscripcionPredioArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Sujeción de entidades exoneradas a los límites legales de canon.", funcionesAsociadas := ["institucionPublicaRespetaTopeArt16"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Prohibición de incremento automático en vivienda ≤ 2 SMV durante vigencia mínima.", funcionesAsociadas := ["topeSMVProhibicionIncrementoArt18", "pactoIncrementoAutomaticoValidoArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Multa de un canon, devolución de exceso por sobrecobro y prescripción de 2 años.", funcionesAsociadas := ["aniosPrescripcionSobrecobroArt19", "sancionYDevolucionSobrecobroArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Pensiones provisionales sin avalúo comercial y autorización de edificios inconclusos.", funcionesAsociadas := ["autorizacionProvisionalLocalArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Aumento de pensión por obras de mejora o transcurso de 2 años desde última fijación.", funcionesAsociadas := ["aniosMinEntreFijacionesArt21", "aumentoPensionProcedeArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Irrenunciabilidad absoluta de los derechos de los inquilinos.", funcionesAsociadas := ["renunciaDerechoInquilinoValidaArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Rebaja de pensión por mal estado no imputable al arrendatario.", funcionesAsociadas := ["rebajaPensionMalEstadoProcedeArt23"] }
  , { unidadId := "art-24", categoria := .regla_derrotable, resumen := "Locales amoblados: inventario escrito o presunción de 25 % para uso de muebles.", funcionesAsociadas := ["porcentajeDefectoMobiliarioBpsArt24", "valorUsoMobiliarioArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Límite de renta por mobiliario en vivienda hasta la pensión máxima legal del inmueble.", funcionesAsociadas := ["rentaMobiliarioEnTopeArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Entrega, rebaja proporcional o terminación por falta de muebles inventariados.", funcionesAsociadas := ["RemedioMobiliarioArt26", "remedioFaltaMobiliarioArt26"] }
  , { unidadId := "art-27", categoria := .definicion, resumen := "Admisibilidad general de forma verbal o escrita del contrato de arrendamiento.", funcionesAsociadas := ["FormaContratoArt27", "formaContratoPermitidaArt27"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Forma escrita y registro notarial en 30 días para contratos con canon > 1 SBU.", funcionesAsociadas := ["umbralSBUContratoEscritoArt29", "plazoRegistroNotarialDiasArt29", "formalizacionYRegistroContratoArt29"] }
  , { unidadId := "art-31", categoria := .regla_derrotable, resumen := "Terminación por transferencia de dominio (3 meses desocupación) salvo falta de desahucio en 1 mes o escritura inscrita.", funcionesAsociadas := ["mesesDesocupacionTransferenciaArt31", "mesesPlazoDesahucioTransferenciaArt31", "contratoSubsisteTrasTransferenciaArt31", "plazoDesocupacionTransferenciaMesesArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Subsistencia por fallecimiento del inquilino y designación de mandatario en 30 días.", funcionesAsociadas := ["plazoMandatarioFallecimientoDiasArt32", "subsistenciaContratoPorFallecimientoArt32"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Sustitución por depositario en embargo hasta la verificación del remate.", funcionesAsociadas := ["efectoEmbargoSobreArrendamientoArt34"] }
  , { unidadId := "art-35", categoria := .regla_derrotable, resumen := "Terminación por arrendatario en contrato sin plazo o verbal con 1 mes de aviso previo.", funcionesAsociadas := ["mesesAvisoPrevioArrendatarioArt35", "terminacionPorArrendatarioValidaArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Prohibición de cesión o subarriendo sin autorización escrita y de sub-subarriendo.", funcionesAsociadas := ["cesionOSubarriendoPermitidoArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Primera opción de compra tras 15 años de ocupación continua cuando el dueño vende.", funcionesAsociadas := ["aniosMinOpcionCompraArt37", "tienePrimeraOpcionCompraArt37"] }
  , { unidadId := "art-38", categoria := .regla_derrotable, resumen := "Prohibición de subarriendo de vivienda salvo contratos ocasionales hasta 3 meses.", funcionesAsociadas := ["plazoMaxSubarriendoOcasionalMesesArt38", "subarriendoViviendaPermitidoArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Subarriendo no autorizado: 30 días de permanencia e indemnización de 3 meses.", funcionesAsociadas := ["diasPermanenciaSubarrendatarioNoAutArt39", "mesesIndemnizacionSubarrendadorArt39", "derechosSubarrendatarioNoAutorizadoArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Continuación directa de subarrendatarios legales ante desalojo imputable al arrendatario.", funcionesAsociadas := ["subarrendatarioLegalContinuaDirectoArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Extensión de derechos y obligaciones legales del arrendador a subarrendadores.", funcionesAsociadas := ["aplicaRegimenASubarrendadorArt41"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Designación y subrogación de jueces de inquilinato conforme al COFJ.", funcionesAsociadas := ["juezInquilinatoDesignadoCOFJArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Competencia de jueces de inquilinato en cantones donde sean creados.", funcionesAsociadas := ["competenciaJuezInquilinatoArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Determinación de competencia conforme a reglas generales del COFJ.", funcionesAsociadas := ["competenciaPorReglasCOFJArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Procedimiento sumario para habitabilidad, privación de servicios y vecindad en propiedad horizontal.", funcionesAsociadas := ["tramiteSumarioInquilinatoProcedeArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Requisitos documentales habilitantes de la demanda del arrendador.", funcionesAsociadas := ["demandaArrendadorAdmisibleArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Causales taxativas de oposición al desahucio por demolición o transferencia de dominio.", funcionesAsociadas := ["oposicionDesahucioAdmisibleArt48"] }
  , { unidadId := "art-49", categoria := .regla_derrotable, resumen := "Juicios con menores representados sin vista fiscal salvo razones especiales.", funcionesAsociadas := ["requiereVistaMenoresOFiscalArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Prescripción de acciones del arrendatario en 6 meses, o 2 años si pensión ≤ 2000 sucres.", funcionesAsociadas := ["mesesPrescripcionGeneralArt50", "umbralSucresPrescripcionLargaArt50", "aniosPrescripcionLargaArt50", "accionReintegroEnPlazoArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Ámbito procesal para inmuebles urbanos, vivienda rural, anticresis y vecindad en PH.", funcionesAsociadas := ["sujetoACompetenciaYProcedimientoArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Prohibición de desalojo sin previo pago de indemnizaciones o devoluciones debidas.", funcionesAsociadas := ["desalojoPermitidoSinDeudaArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Depósito judicial de pensiones por negativa de cobro y notificación en 48 horas.", funcionesAsociadas := ["plazoNotificacionDepositoHorasArt53", "depositoJudicialPensionValidoArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Depósito directo sin petición escrita ni gravamen para cánones ≤ 2000 sucres.", funcionesAsociadas := ["topeSucresDepositoSinPeticionArt54", "depositoSinPeticionEscritaProcedeArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Depósito judicial de pensiones retenidas y terminación por mora mayor a 2 meses.", funcionesAsociadas := ["mesesMoraRetencionTerminacionArt55", "moraDepositoRetencionTerminaContratoArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Responsabilidad por culpa propia y de familia, huéspedes, dependientes o encargados.", funcionesAsociadas := ["responsablePorCulpaPropiaYDependientesArt56"] }
  , { unidadId := "art-57", categoria := .estandar_abierto { unidadId := "art-57", conceptoIndeterminado := "Límite discrecional de ocupantes extraños por razones de higiene o moralidad", motivoAbstencion := "Estándar administrativo casuístico dependiente de condiciones sanitarias y habitacionales concretas.", autoridadInterprete := "Autoridades Administrativas Municipales y Sanitarias" }, resumen := "Estándar abierto sobre limitación de ocupantes extraños por higiene o moralidad.", funcionesAsociadas := [] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Acción directa del arrendador contra subarrendatario por deterioros y derecho de repetición.", funcionesAsociadas := ["accionDirectaDeteriorosSubarrendatarioArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Cuantía de juicios equivalente a 6 meses de pensión o tiempo estipulado si es menor.", funcionesAsociadas := ["mesesCuantiaJuicioArt59", "cuantiaJuicioInquilinatoArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Subrogación de Secretario por Oficial Mayor en juzgados de Inquilinato.", funcionesAsociadas := ["oficialMayorPuedeActuarArt60"] }
  , { unidadId := "art-61", categoria := .regla_derrotable, resumen := "Exoneración predial urbana por 5 años para nuevas edificaciones (sin incluir suelo).", funcionesAsociadas := ["aniosExoneracionEdificiosArt61", "exoneradoImpuestoPredialEdificioArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Registro de mutuo anticrético en 90 días bajo multa del 50 % de pensiones anuales.", funcionesAsociadas := ["plazoRegistroAnticreticoDiasArt62", "porcentajeMultaAnticreticoBpsArt62", "multaIncumplimientoAnticreticoArt62"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Declaración juramentada ante Juez a falta de contrato escrito como habilitante Art. 47.", funcionesAsociadas := ["declaracionJuramentadaHabilitanteDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Congelamiento de cánones ≤ 6 SMVG y prórroga de contratos por 2 años desde mayo de 2000.", funcionesAsociadas := ["aniosCongelamientoDT2", "topeSMVGCongelamientoDT2", "aplicaCongelamientoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Tope de canon bajo DT2: 5 % vivienda y 10 % vivienda-taller o vivienda-negocio.", funcionesAsociadas := ["DestinoInmuebleDT3", "topeCanonViviendaBpsDT3", "topeCanonTallerNegocioBpsDT3", "canonRenovacionEnTopeDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Requisito del último contrato para inscripción y multa de 3 meses de canon.", funcionesAsociadas := ["mesesMultaInscripcionDT4", "multaInscripcionContratoDT4"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_inq_b1_derechos_inquilino_irrenunciables_art22 :
    renunciaDerechoInquilinoValidaArt22 true = false := by
  rfl

theorem thm_inq_b1_multa_no_inscripcion_reparto_igual_art14 :
    ∀ (p : CentavosUSD),
      (repartoMultaNoInscripcionArt14 false p).1 = (repartoMultaNoInscripcionArt14 false p).2 := by
  intro p
  rfl

theorem thm_inq_b1_suelo_nunca_exonerado_art61 :
    ∀ (u l : Bool) (a : Anios),
      exoneradoImpuestoPredialEdificioArt61 u true l a = false := by
  intro u l a
  unfold exoneradoImpuestoPredialEdificioArt61
  simp

theorem thm_inq_b1_cuantia_acotada_por_6_meses_art59 :
    ∀ (p : CentavosUSD) (m : Meses),
      (cuantiaJuicioInquilinatoArt59 p m).valor ≤ p.valor * 6 := by
  intro p m
  unfold cuantiaJuicioInquilinatoArt59 mesesCuantiaJuicioArt59
  exact Nat.mul_le_mul_left p.valor (Nat.min_le_left 6 m.valor)

theorem thm_inq_b1_desalojo_prohibido_si_arrendador_adeuda_art52 :
    desalojoPermitidoSinDeudaArt52 true false = false := by
  rfl

theorem thm_inq_b1_opcion_compra_requiere_15_anios_art37 :
    ∀ (a : Anios) (d v : Bool),
      a.valor < 15 → tienePrimeraOpcionCompraArt37 a d v = false := by
  intro a d v ha
  unfold tienePrimeraOpcionCompraArt37 aniosMinOpcionCompraArt37
  have hf : decide (a.valor ≥ 15) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    aplicaSupletoriaInquilinatoArt2 false true = true ∧
    localCumpleCondicionesArt3 ⟨true, true, true, true, true⟩ true = true ∧
    arrendadorCumpleReparacionesArt4 true true true = true ∧
    descuentoReparacionConRecargoArt5 true true ⟨10000⟩ = ⟨11000⟩ ∧
    sancionEIndemnizacionArrendadorArt6 true false false ⟨500⟩ = (⟨500⟩, ⟨0⟩) ∧
    sancionEIndemnizacionArrendadorArt6 true true true ⟨500⟩ = (⟨1500⟩, ⟨1500⟩) ∧
    cobroReparacionDanosInquilinoArt7 true true ⟨10000⟩ = ⟨11000⟩ ∧
    organoRegistroArrendamientosArt8 true false = .oficinaRegistroArrendamientos ∧
    organoRegistroArrendamientosArt8 false false = .jefaturaCatastrosMunicipales ∧
    inscripcionPredioCompletaArt9 ⟨true, true, true, true, true⟩ = true ∧
    certificadoFijacionEnPlazoArt10 ⟨3⟩ true = true ∧
    certificadoFijacionEnPlazoArt10 ⟨4⟩ true = true ∧
    certificadoFijacionEnPlazoArt10 ⟨5⟩ true = false ∧
    tasaInscripcionValidaArt11 4 = true ∧
    tasaInscripcionValidaArt11 5 = true ∧
    tasaInscripcionValidaArt11 6 = false ∧
    arrendamientoConCertificadoOSancionArt12 false false 49 = false ∧
    arrendamientoConCertificadoOSancionArt12 false false 50 = true ∧
    arrendamientoConCertificadoOSancionArt12 false false 51 = true ∧
    arrendamientoConCertificadoOSancionArt12 false false 499 = true ∧
    arrendamientoConCertificadoOSancionArt12 false false 500 = true ∧
    arrendamientoConCertificadoOSancionArt12 false false 501 = false ∧
    inspeccionRegistroPermitidaArt13 true = true ∧
    repartoMultaNoInscripcionArt14 false ⟨100⟩ = (⟨300⟩, ⟨300⟩) ∧
    exoneradoInscripcionPredioArt15 true = true ∧
    institucionPublicaRespetaTopeArt16 ⟨100⟩ ⟨100⟩ = true := by
  decide

example :
    pactoIncrementoAutomaticoValidoArt18 true true true 1 = false ∧
    pactoIncrementoAutomaticoValidoArt18 true true true 2 = false ∧
    pactoIncrementoAutomaticoValidoArt18 true true true 3 = true ∧
    sancionYDevolucionSobrecobroArt19 ⟨150⟩ ⟨100⟩ ⟨1⟩ = (⟨150⟩, ⟨50⟩) ∧
    sancionYDevolucionSobrecobroArt19 ⟨150⟩ ⟨100⟩ ⟨2⟩ = (⟨150⟩, ⟨50⟩) ∧
    sancionYDevolucionSobrecobroArt19 ⟨150⟩ ⟨100⟩ ⟨3⟩ = (⟨0⟩, ⟨0⟩) ∧
    autorizacionProvisionalLocalArt20 false true false true = true ∧
    aumentoPensionProcedeArt21 false false ⟨1⟩ = false ∧
    aumentoPensionProcedeArt21 false false ⟨2⟩ = true ∧
    aumentoPensionProcedeArt21 false false ⟨3⟩ = true ∧
    renunciaDerechoInquilinoValidaArt22 false = true ∧
    rebajaPensionMalEstadoProcedeArt23 true false = true ∧
    valorUsoMobiliarioArt24 false ⟨0⟩ ⟨10000⟩ = ⟨2500⟩ ∧
    rentaMobiliarioEnTopeArt25 true ⟨500⟩ ⟨500⟩ = true ∧
    remedioFaltaMobiliarioArt26 true true = .terminacionContratoPorFaltaEsencial ∧
    formaContratoPermitidaArt27 .escrito = true ∧
    formalizacionYRegistroContratoArt29 ⟨0⟩ false false ⟨40⟩ = true ∧
    formalizacionYRegistroContratoArt29 ⟨1⟩ false false ⟨40⟩ = true ∧
    formalizacionYRegistroContratoArt29 ⟨2⟩ false false ⟨30⟩ = false ∧
    formalizacionYRegistroContratoArt29 ⟨2⟩ true true ⟨29⟩ = true ∧
    formalizacionYRegistroContratoArt29 ⟨2⟩ true true ⟨30⟩ = true ∧
    formalizacionYRegistroContratoArt29 ⟨2⟩ true true ⟨31⟩ = false := by
  decide

example :
    contratoSubsisteTrasTransferenciaArt31 false ⟨0⟩ = false ∧
    contratoSubsisteTrasTransferenciaArt31 false ⟨1⟩ = false ∧
    contratoSubsisteTrasTransferenciaArt31 false ⟨2⟩ = true ∧
    plazoDesocupacionTransferenciaMesesArt31 false = ⟨3⟩ ∧
    subsistenciaContratoPorFallecimientoArt32 true true ⟨29⟩ = true ∧
    subsistenciaContratoPorFallecimientoArt32 true true ⟨30⟩ = true ∧
    subsistenciaContratoPorFallecimientoArt32 true true ⟨31⟩ = false ∧
    efectoEmbargoSobreArrendamientoArt34 false = true ∧
    terminacionPorArrendatarioValidaArt35 true false ⟨0⟩ = false ∧
    terminacionPorArrendatarioValidaArt35 true false ⟨1⟩ = true ∧
    terminacionPorArrendatarioValidaArt35 true false ⟨2⟩ = true ∧
    cesionOSubarriendoPermitidoArt36 true false = true ∧
    tienePrimeraOpcionCompraArt37 ⟨14⟩ true true = false ∧
    tienePrimeraOpcionCompraArt37 ⟨15⟩ true true = true ∧
    tienePrimeraOpcionCompraArt37 ⟨16⟩ true true = true ∧
    subarriendoViviendaPermitidoArt38 true ⟨0⟩ = false ∧
    subarriendoViviendaPermitidoArt38 true ⟨1⟩ = true ∧
    subarriendoViviendaPermitidoArt38 true ⟨2⟩ = true ∧
    subarriendoViviendaPermitidoArt38 true ⟨3⟩ = true ∧
    subarriendoViviendaPermitidoArt38 true ⟨4⟩ = false ∧
    derechosSubarrendatarioNoAutorizadoArt39 ⟨29⟩ ⟨200⟩ = (true, ⟨600⟩) ∧
    derechosSubarrendatarioNoAutorizadoArt39 ⟨30⟩ ⟨200⟩ = (true, ⟨600⟩) ∧
    derechosSubarrendatarioNoAutorizadoArt39 ⟨31⟩ ⟨200⟩ = (false, ⟨600⟩) ∧
    subarrendatarioLegalContinuaDirectoArt40 true true = true ∧
    aplicaRegimenASubarrendadorArt41 true = true := by
  decide

example :
    juezInquilinatoDesignadoCOFJArt43 true = true ∧
    competenciaJuezInquilinatoArt44 true = true ∧
    competenciaPorReglasCOFJArt45 true = true ∧
    tramiteSumarioInquilinatoProcedeArt46 true false = true ∧
    demandaArrendadorAdmisibleArt47 true true true = true ∧
    oposicionDesahucioAdmisibleArt48 true true false false false = true ∧
    requiereVistaMenoresOFiscalArt49 false = false ∧
    accionReintegroEnPlazoArt50 2001 ⟨5⟩ = true ∧
    accionReintegroEnPlazoArt50 2001 ⟨6⟩ = true ∧
    accionReintegroEnPlazoArt50 2001 ⟨7⟩ = false ∧
    accionReintegroEnPlazoArt50 1999 ⟨24⟩ = true ∧
    accionReintegroEnPlazoArt50 2000 ⟨23⟩ = true ∧
    accionReintegroEnPlazoArt50 2000 ⟨24⟩ = true ∧
    accionReintegroEnPlazoArt50 2000 ⟨25⟩ = false ∧
    sujetoACompetenciaYProcedimientoArt51 true false false = true ∧
    desalojoPermitidoSinDeudaArt52 false false = true ∧
    depositoJudicialPensionValidoArt53 true ⟨47⟩ = true ∧
    depositoJudicialPensionValidoArt53 true ⟨48⟩ = true ∧
    depositoJudicialPensionValidoArt53 true ⟨49⟩ = false ∧
    depositoSinPeticionEscritaProcedeArt54 1999 = true ∧
    depositoSinPeticionEscritaProcedeArt54 2000 = true ∧
    depositoSinPeticionEscritaProcedeArt54 2001 = false := by
  decide

example :
    moraDepositoRetencionTerminaContratoArt55 true ⟨1⟩ = false ∧
    moraDepositoRetencionTerminaContratoArt55 true ⟨2⟩ = false ∧
    moraDepositoRetencionTerminaContratoArt55 true ⟨3⟩ = true ∧
    responsablePorCulpaPropiaYDependientesArt56 false true = true ∧
    accionDirectaDeteriorosSubarrendatarioArt58 true = true ∧
    cuantiaJuicioInquilinatoArt59 ⟨100⟩ ⟨5⟩ = ⟨500⟩ ∧
    cuantiaJuicioInquilinatoArt59 ⟨100⟩ ⟨6⟩ = ⟨600⟩ ∧
    cuantiaJuicioInquilinatoArt59 ⟨100⟩ ⟨7⟩ = ⟨600⟩ ∧
    oficialMayorPuedeActuarArt60 true = true ∧
    exoneradoImpuestoPredialEdificioArt61 true false false ⟨4⟩ = true ∧
    exoneradoImpuestoPredialEdificioArt61 true false false ⟨5⟩ = true ∧
    exoneradoImpuestoPredialEdificioArt61 true false false ⟨6⟩ = false ∧
    multaIncumplimientoAnticreticoArt62 ⟨89⟩ true ⟨10000⟩ = ⟨0⟩ ∧
    multaIncumplimientoAnticreticoArt62 ⟨90⟩ true ⟨10000⟩ = ⟨0⟩ ∧
    multaIncumplimientoAnticreticoArt62 ⟨91⟩ true ⟨10000⟩ = ⟨5000⟩ ∧
    declaracionJuramentadaHabilitanteDT1 true true = true ∧
    aplicaCongelamientoDT2 5 ⟨2⟩ = true ∧
    aplicaCongelamientoDT2 6 ⟨2⟩ = true ∧
    aplicaCongelamientoDT2 7 ⟨2⟩ = false ∧
    aplicaCongelamientoDT2 6 ⟨1⟩ = true ∧
    aplicaCongelamientoDT2 6 ⟨3⟩ = false ∧
    canonRenovacionEnTopeDT3 .vivienda ⟨10000⟩ ⟨10499⟩ = true ∧
    canonRenovacionEnTopeDT3 .vivienda ⟨10000⟩ ⟨10500⟩ = true ∧
    canonRenovacionEnTopeDT3 .vivienda ⟨10000⟩ ⟨10501⟩ = false ∧
    canonRenovacionEnTopeDT3 .viviendaTaller ⟨10000⟩ ⟨10999⟩ = true ∧
    canonRenovacionEnTopeDT3 .viviendaTaller ⟨10000⟩ ⟨11000⟩ = true ∧
    canonRenovacionEnTopeDT3 .viviendaTaller ⟨10000⟩ ⟨11001⟩ = false ∧
    multaInscripcionContratoDT4 false ⟨200⟩ = ⟨600⟩ := by
  decide

end LeyesEc.Fase7D.NivelA.LeyInquilinato.Bloque01
