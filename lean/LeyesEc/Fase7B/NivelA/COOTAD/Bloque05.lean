import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COOTAD.Bloque05

Formalización granular integral de las 120 unidades del Bloque05 del
**Código Orgánico de Organización Territorial, Autonomía y Descentralización (COOTAD)**
(`codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion`):
- Impuesto de alcabalas: exceso de adjudicación, no devolución y reforma, remisión intercantonal
  en 48h con multa 3% mensual, base imponible (reclamo +50%/+20%, permuta -30%), rebajas por
  repetición en 3 años (40%/30%/20%) y permuta 75%, exenciones (10 SBU cooperativas 50%),
  tarifa 1%, adicionales tope 50%/100%, sanciones notariales 100% o 25%–125% SBU (Arts. 528–537).
- Impuesto a vehículos, espectáculos públicos (10% general, 5% deportivo profesional), patentes
  (plazo 30d, $10–$25.000, rebaja 50%/33,3%, anticipo 1% transferido en 8d hábiles), activos
  totales 1,5‰ (pago 30d post-IR), utilidades y plusvalía urbana (10%, deducción 5% anual hasta
  20 años, multa notarial 100% o 25%–125% SBU) y tasas por servicios (Arts. 538–567).
- Contribuciones especiales de mejoras (plazo 12m, 40% frente / 60% avalúo, 100% aceras/cercas,
  tope 20% gastos técnicos, tope 50% plusvalía), expropiación para vivienda social (5/3/6 años,
  10.000 m²) y regularización (25 años pago, 10 años inalienabilidad) (Arts. 569–598).
- Disposiciones Generales (primera–decimonovena: patronatos 1 año, deporte 10 años, codificación
  mes 1, afectación obra 50%) y Disposiciones Transitorias (primera–segunda-3: ponderaciones de
  equidad territorial, rural 120%, fronterizo 150%, regla prioritaria 65%/68%/70%, lineamientos 90d).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COOTAD.Bloque05

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion"
def codigoPadre : String := "COOTAD"
def bloqueId : String := "Bloque05"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-528", "art-529", "art-530", "art-531", "art-532", "art-533", "art-534", "art-535"
  , "art-536", "art-537", "art-538", "art-539", "art-540", "art-541", "art-542", "art-543"
  , "art-544", "art-545", "art-545-2", "art-546", "art-547", "art-548", "art-549", "art-550"
  , "art-551", "art-552", "art-553", "art-554", "art-555", "art-556", "art-557", "art-558"
  , "art-559", "art-560", "art-561", "art-562", "art-563", "art-564", "art-565", "art-566"
  , "art-567", "art-569", "art-570", "art-571", "art-572", "art-573", "art-574", "art-575"
  , "art-576", "art-577", "art-578", "art-579", "art-580", "art-581", "art-582", "art-583"
  , "art-584", "art-585", "art-586", "art-587", "art-588", "art-589", "art-590", "art-591"
  , "art-592", "art-592-1", "art-593", "art-594", "art-596", "art-597", "art-598"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"
  , "disposicion-general-decima", "disposicion-general-decimo-primera", "disposicion-general-decimo-segunda"
  , "disposicion-general-decimo-tercera", "disposicion-general-decimo-cuarta", "disposicion-general-decimo-quinta"
  , "disposicion-general-decimo-sexta", "disposicion-general-decimo-septima", "disposicion-general-decimo-octava"
  , "disposicion-general-decimo-novena", "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decimo-primera"
  , "disposicion-transitoria-decimo-segunda", "disposicion-transitoria-decimo-tercera"
  , "disposicion-transitoria-decimo-quinta", "disposicion-transitoria-decimo-sexta"
  , "disposicion-transitoria-decimo-septima", "disposicion-transitoria-decimo-octava"
  , "disposicion-transitoria-decimo-novena", "disposicion-transitoria-vigesima"
  , "disposicion-transitoria-vigesimo-primera", "disposicion-transitoria-vigesimo-segunda"
  , "disposicion-transitoria-vigesimo-tercera", "disposicion-transitoria-vigesimo-cuarta"
  , "disposicion-transitoria-vigesimo-quinta", "disposicion-transitoria-trigesimo-primera"
  , "disposicion-transitoria-primera-2", "disposicion-transitoria-segunda-2"
  , "disposicion-transitoria-tercera-2", "disposicion-transitoria-primera-3"
  , "disposicion-transitoria-segunda-3"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive CausalDevolucionAlcabalaArt529 where
  | nulidadImprevistaPartes
  | nulidadAutoAdjudicacion
  | contratoNoCelebradoCertificadoNotario
  | otraCausaReformaRescision
  deriving DecidableEq, Repr, BEq

inductive CategoriaExentoVehiculoArt541 where
  | diplomaticoOConsular
  | organismoInternacionalReciproco
  | cruzRojaAmbulancia
  | bomberosVehiculoEspecial
  | vehiculoEnTransito
  | personaConDiscapacidad
  | vehiculoParticularComun
  deriving DecidableEq, Repr, BEq

inductive CategoriaExentoActivosArt554 where
  | sectorPublicoOFinalidadSocial
  | beneficenciaOEducacionSinLucro
  | aportePublicoMixtaOMultinacional
  | artesanoLeyFomentoArtesanal
  | actividadAgropecuariaAcuicolaPesquera
  | cooperativaAhorroYCredito
  | actividadComercialGeneral
  deriving DecidableEq, Repr, BEq

inductive TipoObraCEMArt577 where
  | aperturaPavimentacionEnsancheVias
  | repavimentacionUrbana
  | acerasCercasSoterramiento
  | alcantarillado
  | aguaPotable
  | desecacionPantanosRellenoQuebradas
  | plazasParquesYJardines
  | otraObraOrdenanza
  deriving DecidableEq, Repr, BEq

inductive CausalExpropiacionSocialArt594 where
  | predioUrbanoSinEdificar
  | predioSinUrbanizarDiezMilM2
  | edificacionDeterioradaNoPatrimonial
  deriving DecidableEq, Repr, BEq

inductive NivelEquidadDT8 where
  | provincia
  | canton
  | parroquia
  deriving DecidableEq, Repr, BEq

inductive CriterioEquidadDT8 where
  | poblacion
  | densidadPoblacional
  | necesidadesBasicasInsatisfechas
  | logrosNivelVida
  | esfuerzoFiscal
  | esfuerzoAdministrativo
  | cumplimientoMetas
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes normativas y funciones ejecutables puras
-- ============================================================================

-- Art. 528: Exceso en adjudicaciones de particiones gravado con alcabala
def baseExcesoParticionAlcabalaArt528 (valorAdjudicado cuotaDerecho : CentavosUSD) : CentavosUSD :=
  ⟨valorAdjudicado.valor - cuotaDerecho.valor⟩

-- Art. 529: Excepciones a la no devolución y reforma con aumento de cuantía
def devolucionAlcabalaPermitidaArt529 (causal : CausalDevolucionAlcabalaArt529) : Bool :=
  match causal with
  | .otraCausaReformaRescision => false
  | _ => true

def baseReformaAlcabalaArt529 (cuantiaNueva cuantiaAnterior : CentavosUSD) : CentavosUSD :=
  ⟨cuantiaNueva.valor - cuantiaAnterior.valor⟩

-- Art. 530: Remisión intercantonal en 48 horas; multa 3% mensual por retardo
def plazoRemisionAlcabalaHorasArt530 : Horas := ⟨48⟩
def multaRetardoAlcabalaMensualBpsArt530 : PuntosBase := ⟨300⟩

def multaMensualPorRetardoRemisionAlcabalaArt530 (horasRetardo : Horas) (mesesMora : Nat)
    (impuesto : CentavosUSD) : CentavosUSD :=
  if decide (horasRetardo.valor > plazoRemisionAlcabalaHorasArt530.valor) && decide (mesesMora > 0) then
    ⟨aplicarPuntosBase impuesto.valor multaRetardoAlcabalaMensualBpsArt530 * mesesMora⟩
  else ⟨0⟩

-- Art. 531: Sujeto pasivo y prohibición de subrogación por entidades exoneradas
def sujetoPasivoAlcabalaValidoArt531 (parteExentaSeSubroga : Bool) (cobraSoloAParteNoExenta : Bool) : Bool :=
  !parteExentaSeSubroga && cobraSoloAParteNoExenta

-- Art. 532: Base imponible de alcabala (mayor contractual/catastral, reclamo +50%/+20%, permuta -30%)
def tasaProvisionalReclamoDiferenciaBpsArt532 : PuntosBase := ⟨5000⟩
def tasaProvisionalCuentaEspecialBpsArt532 : PuntosBase := ⟨2000⟩
def descuentoPermutaBaseBpsArt532 : PuntosBase := ⟨3000⟩
def pisoUsoHabitacionAvalBpsArt532 : PuntosBase := ⟨2500⟩

def baseImponibleAlcabalaArt532 (valorContractual avaluoCatastral : CentavosUSD) : CentavosUSD :=
  ⟨max valorContractual.valor avaluoCatastral.valor⟩

def baseProvisionalReclamoAlcabalaArt532 (valorContractual avaluoEntidad : CentavosUSD)
    (optaPorVeintePorCiento : Bool) : CentavosUSD :=
  if optaPorVeintePorCiento then
    let base := max valorContractual.valor avaluoEntidad.valor
    ⟨base + aplicarPuntosBase base tasaProvisionalCuentaEspecialBpsArt532⟩
  else
    let diff := avaluoEntidad.valor - valorContractual.valor
    ⟨valorContractual.valor + aplicarPuntosBase diff tasaProvisionalReclamoDiferenciaBpsArt532⟩

def descuentoPermutaBaseAlcabalaArt532 (valorPropiedad : CentavosUSD) : CentavosUSD :=
  ⟨valorPropiedad.valor - aplicarPuntosBase valorPropiedad.valor descuentoPermutaBaseBpsArt532⟩

def pisoBaseUsoHabitacionAlcabalaArt532 (avaluoPropiedad : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase avaluoPropiedad.valor pisoUsoHabitacionAvalBpsArt532⟩

-- Art. 533: Rebajas por repetición dentro de 3 años (40%/30%/20%) y permuta 75%
def maxAniosRebajaRepeticionArt533 : Anios := ⟨3⟩
def porcentajeImpuestoPermutaBpsArt533 : PuntosBase := ⟨7500⟩

def rebajaBpsRepeticionAlcabalaArt533 (anioRepeticion : Anios) : PuntosBase :=
  if anioRepeticion.valor == 1 then ⟨4000⟩
  else if anioRepeticion.valor == 2 then ⟨3000⟩
  else if anioRepeticion.valor == maxAniosRebajaRepeticionArt533.valor then ⟨2000⟩
  else ⟨0⟩

def impuestoPermutaAlcabalaArt533 (impuestoTotal : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase impuestoTotal.valor porcentajeImpuestoPermutaBpsArt533⟩

-- Art. 534: Exenciones de alcabala (100% vivienda social/público; cooperativas ≤ 10 SBU 100%, > 10 SBU 50%)
def umbralCapitalCooperativaSBUArt534 : SBU := ⟨10⟩
def exencionCooperativaExcedenteBpsArt534 : PuntosBase := ⟨5000⟩

def exencionBpsAlcabalaArt534 (esViviendaInteresSocialOPublico : Bool) (esAporteCooperativa : Bool)
    (capitalCooperativa valorUnSBU : CentavosUSD) : PuntosBase :=
  if esViviendaInteresSocialOPublico then ⟨10000⟩
  else if esAporteCooperativa then
    if decide (capitalCooperativa.valor ≤ umbralCapitalCooperativaSBUArt534.cantidad * valorUnSBU.valor)
    then ⟨10000⟩
    else exencionCooperativaExcedenteBpsArt534
  else ⟨0⟩

-- Art. 535: Tarifa básica de alcabala del 1%
def tarifaAlcabalaBpsArt535 : PuntosBase := ⟨100⟩

def impuestoAlcabalaBasicoArt535 (baseImponible : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase baseImponible.valor tarifaAlcabalaBpsArt535⟩

-- Art. 536: Topes a adicionales de alcabala (50% cada uno, 100% suma) y exención fideicomiso mercantil
def topeIndividualAdicionalAlcabalaBpsArt536 : PuntosBase := ⟨5000⟩
def topeSumaAdicionalesAlcabalaBpsArt536 : PuntosBase := ⟨10000⟩

def adicionalesAlcabalaTopeArt536 (esFideicomisoMercantil : Bool) (tarifaBasica : CentavosUSD)
    (adicionalesPropuestos : List CentavosUSD) : CentavosUSD :=
  if esFideicomisoMercantil then ⟨0⟩
  else
    let topeIndiv := aplicarPuntosBase tarifaBasica.valor topeIndividualAdicionalAlcabalaBpsArt536
    let topeSuma := aplicarPuntosBase tarifaBasica.valor topeSumaAdicionalesAlcabalaBpsArt536
    let sumaAcotada := adicionalesPropuestos.foldl (fun acc x => acc + min x.valor topeIndiv) 0
    ⟨min sumaAcotada topeSuma⟩

-- Art. 537: Multa a notarios/registradores (100% tributo no cobrado o 25%–125% SBU)
def multaMinFormalAlcabalaBpsArt537 : PuntosBase := ⟨2500⟩
def multaMaxFormalAlcabalaBpsArt537 : PuntosBase := ⟨12500⟩

def multaNotarioRegistradorAlcabalaArt537 (tributoDejadoDeCobrar : CentavosUSD)
    (porcentajeSBU : PuntosBase) : (CentavosUSD × Bool) :=
  let rangoFormalOk := decide (porcentajeSBU.valor ≥ multaMinFormalAlcabalaBpsArt537.valor) &&
    decide (porcentajeSBU.valor ≤ multaMaxFormalAlcabalaBpsArt537.valor)
  (tributoDejadoDeCobrar, rangoFormalOk)

-- Art. 538: Exigibilidad anual y responsabilidad del adquirente en impuesto vehicular
def obligacionImpuestoVehiculosArt538 (pagoAnualAlDia : Bool) (esAdquirenteSinPagoPrevio : Bool) : Bool :=
  pagoAnualAlDia && !esAdquirenteSinPagoPrevio

-- Art. 541: Exenciones al impuesto sobre vehículos
def exentoImpuestoVehiculoArt541 (cat : CategoriaExentoVehiculoArt541) : Bool :=
  match cat with
  | .vehiculoParticularComun => false
  | _ => true

-- Art. 542: Cantón competente por registro del vehículo
def cantonCompetenteVehiculoArt542 (cantonPago cantonRegistro : Nat) : Bool :=
  cantonPago == cantonRegistro

-- Art. 543: Impuesto único a espectáculos públicos (10% general, 5% deportivo profesional)
def tasaEspectaculoGeneralBpsArt543 : PuntosBase := ⟨1000⟩
def tasaEspectaculoDeportivoProfBpsArt543 : PuntosBase := ⟨500⟩

def impuestoEspectaculosPublicosArt543 (esDeportivoProfesional : Bool)
    (ingresosEntradasVendidas : CentavosUSD) : CentavosUSD :=
  let tasa := if esDeportivoProfesional then tasaEspectaculoDeportivoProfBpsArt543 else tasaEspectaculoGeneralBpsArt543
  ⟨aplicarPuntosBase ingresosEntradasVendidas.valor tasa⟩

-- Art. 544: Exoneración exclusiva para artistas ecuatorianos o en vivo extranjeros
def exoneradoEspectaculoPublicoArt544 (soloArtistasEcuatorianos : Bool) (enVivoArtistasExtranjeros : Bool) : Bool :=
  soloArtistasEcuatorianos || enVivoArtistasExtranjeros

-- Art. 547: Sujeto pasivo del impuesto de patentes municipales
def sujetoPasivoPatenteArt547 (ejercicioPermanenteActividadEconomica : Bool)
    (domicilioOEstablecimientoEnCanton : Bool) : Bool :=
  ejercicioPermanenteActividadEconomica && domicilioOEstablecimientoEnCanton

-- Art. 548: Patente anual en 30 días y tarifa entre $10 y $25.000
def plazoObtencionPatenteDiasArt548 : Dias := ⟨30⟩
def tarifaMinPatenteUSDArt548 : DolaresUSD := ⟨10⟩
def tarifaMaxPatenteUSDArt548 : DolaresUSD := ⟨25000⟩

def patenteEnPlazoYTarifaValidaArt548 (diasTranscurridos : Dias) (tarifaAnual : DolaresUSD) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoObtencionPatenteDiasArt548.valor) &&
  decide (tarifaAnual.valor ≥ tarifaMinPatenteUSDArt548.valor) &&
  decide (tarifaAnual.valor ≤ tarifaMaxPatenteUSDArt548.valor)

-- Art. 549: Reducción de patente por pérdidas (mitad) o caída > 50% respecto a promedio de 3 años (1/3)
def umbralDescensoUtilidadBpsArt549 : PuntosBase := ⟨5000⟩
def aniosPromedioUtilidadArt549 : Anios := ⟨3⟩

def reduccionMaximaPatenteArt549 (tuvoPerdidas : Bool) (descensoUtilidadBps : PuntosBase)
    (aniosReferencia : Anios) (impuestoPatente : CentavosUSD) : CentavosUSD :=
  if tuvoPerdidas then ⟨impuestoPatente.valor / 2⟩
  else if decide (descensoUtilidadBps.valor > umbralDescensoUtilidadBpsArt549.valor) &&
          aniosReferencia == aniosPromedioUtilidadArt549 then ⟨impuestoPatente.valor / 3⟩
  else ⟨0⟩

-- Art. 550: Exención única de patente a artesanos calificados
def exentoPatenteArtesanoArt550 (calificadoPorJNDA : Bool) : Bool :=
  calificadoPorJNDA

-- Art. 551: Anticipo 1% de sociedades y transferencia en 8 días hábiles
def tasaAnticipoPatenteSociedadesBpsArt551 : PuntosBase := ⟨100⟩
def plazoTransferenciaAnticipoDiasArt551 : Dias := ⟨8⟩

def anticipoPatenteSociedadesArt551 (capitalOPatrimonio : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase capitalOPatrimonio.valor tasaAnticipoPatenteSociedadesBpsArt551⟩

def transferenciaAnticipoPatenteEnPlazoArt551 (diasHabiles : Dias) : Bool :=
  decide (diasHabiles.valor ≤ plazoTransferenciaAnticipoDiasArt551.valor)

-- Art. 553: Impuesto 1,5 por mil sobre activos totales (deducción obligaciones hasta 1 año y contingentes)
def maxPlazoObligacionDeducibleAniosArt553 : Anios := ⟨1⟩

def baseImponibleActivosTotalesArt553 (activosTotales obligacionesCortoPlazo pasivosContingentes : CentavosUSD)
    (plazoObligacion : Anios) (obligadoContabilidad : Bool) : CentavosUSD :=
  if !obligadoContabilidad then ⟨0⟩
  else
    let dedCorto := if decide (plazoObligacion.valor ≤ maxPlazoObligacionDeducibleAniosArt553.valor)
      then obligacionesCortoPlazo.valor else 0
    ⟨activosTotales.valor - (dedCorto + pasivosContingentes.valor)⟩

-- Art. 554: Exenciones taxativas al 1,5 por mil sobre activos totales
def exentoActivosTotalesArt554 (cat : CategoriaExentoActivosArt554) : Bool :=
  match cat with
  | .actividadComercialGeneral => false
  | _ => true

-- Art. 555: Pago del 1,5 por mil hasta 30 días después de declaración de Impuesto a la Renta
def plazoPagoPostImpuestoRentaDiasArt555 : Dias := ⟨30⟩

def pagoActivosTotalesEnPlazoArt555 (diasDespuesLimiteIR : Dias) : Bool :=
  decide (diasDespuesLimiteIR.valor ≤ plazoPagoPostImpuestoRentaDiasArt555.valor)

-- Art. 556: Impuesto del 10% sobre utilidades y plusvalía en transferencia de inmuebles urbanos
def tasaPlusvaliaUrbanaBpsArt556 : PuntosBase := ⟨1000⟩

def impuestoUtilidadPlusvaliaUrbanaArt556 (utilidadImponible : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase utilidadImponible.valor tasaPlusvaliaUrbanaBpsArt556⟩

-- Art. 557: Deducción de contribuciones especiales de mejoras y concesión onerosa de derechos
def utilidadNetaConMejorasYConcesionArt557 (utilidadBruta cemPagada concesionOnerosaPagada : CentavosUSD) : CentavosUSD :=
  ⟨utilidadBruta.valor - (cemPagada.valor + concesionOnerosaPagada.valor)⟩

-- Art. 558: Derecho del comprador pagador a repetir vía coactiva salvo pacto
def derechoRepeticionCompradorPlusvaliaArt558 (compradorPagoImpuestoVendedor : Bool)
    (aceptoContractualmenteObligacion : Bool) : Bool :=
  compradorPagoImpuestoVendedor && !aceptoContractualmenteObligacion

-- Art. 559: Deducción del 5% por año transcurrido y exención total tras 20 años
def deduccionAnualPlusvaliaBpsArt559 : PuntosBase := ⟨500⟩
def limitePrescripcionCobroPlusvaliaAniosArt559 : Anios := ⟨20⟩

def utilidadGravableTrasDeduccionAnualArt559 (utilidadLiquida : CentavosUSD) (aniosTranscurridos : Anios) : CentavosUSD :=
  if decide (aniosTranscurridos.valor ≥ limitePrescripcionCobroPlusvaliaAniosArt559.valor) then ⟨0⟩
  else
    let bps := aniosTranscurridos.valor * deduccionAnualPlusvaliaBpsArt559.valor
    ⟨utilidadLiquida.valor - aplicarPuntosBase utilidadLiquida.valor ⟨bps⟩⟩

-- Art. 560: Multa a notarios en plusvalía (100% tributo omitido o 25%–125% SBU)
def multaMinNotarioPlusvaliaBpsArt560 : PuntosBase := ⟨2500⟩
def multaMaxNotarioPlusvaliaBpsArt560 : PuntosBase := ⟨12500⟩

def multaNotarioPlusvaliaArt560 (tributoOmitido : CentavosUSD) (porcentajeSBU : PuntosBase) : (CentavosUSD × Bool) :=
  let formalOk := decide (porcentajeSBU.valor ≥ multaMinNotarioPlusvaliaBpsArt560.valor) &&
    decide (porcentajeSBU.valor ≤ multaMaxNotarioPlusvaliaBpsArt560.valor)
  (tributoOmitido, formalOk)

-- Art. 566: Validez de tasas de servicios públicos (relación costo producción o servicio esencial cubierto)
def tasaServicioPublicoValidaArt566 (incluyeGastosGeneralesNoVinculados : Bool) (tasaPropuesta costoProduccion : CentavosUSD)
    (esServicioEsencialCubiertoPorIngresosGenerales : Bool) : Bool :=
  !incluyeGastosGeneralesNoVinculados &&
  (decide (tasaPropuesta.valor ≥ costoProduccion.valor) || esServicioEsencialCubiertoPorIngresosGenerales)

-- Art. 567: Obligación de pago de tasas por sector público y uso de espacio público por empresas privadas
def obligadoTasaServicioOEspacioPublicoArt567 (esEntidadSectorPublicoUsuario : Bool)
    (esEmpresaPrivadaOcupanteEspacio : Bool) : Bool :=
  esEntidadSectorPublicoUsuario || esEmpresaPrivadaOcupanteEspacio

-- Art. 569: Determinación, liquidación, emisión y notificación CEM dentro de 12 meses
def plazoEmisionCEMMesesArt569 : Meses := ⟨12⟩

def emisionCEMEnPlazoArt569 (mesesDesdeRecepcionOTramo : Meses) : Bool :=
  decide (mesesDesdeRecepcionOTramo.valor ≤ plazoEmisionCEMMesesArt569.valor)

-- Art. 570: Exención de CEM por aporte comunitario pecuniario o de trabajo
def exentoCEMPorAporteComunitarioArt570 (aportePecuniarioOTrabajoComunidad : Bool) : Bool :=
  aportePecuniarioOTrabajoComunidad

-- Art. 573: Existencia de beneficio por colindancia o zona de influencia
def predioBeneficiadoCEMArt573 (esColindanteObra : Bool) (enZonaInfluenciaOrdenanza : Bool) : Bool :=
  esColindanteObra || enZonaInfluenciaOrdenanza

-- Art. 575: Absorción de exenciones CEM por ordenanza con iniciativa privativa del alcalde
def exencionCEMConIniciativaAlcaldeArt575 (iniciativaAlcalde : Bool) (emitidaPorOrdenanza : Bool) : Bool :=
  iniciativaAlcalde && emitidaPorOrdenanza

-- Art. 576: Responsabilidad real CEM limitada al avalúo previo a las obras
def topeResponsabilidadCEMArt576 (debitoCEM avaluoPrevioObras : CentavosUSD) : CentavosUSD :=
  ⟨min debitoCEM.valor avaluoPrevioObras.valor⟩

-- Art. 577: Catálogo de tipos de obras que generan contribución especial de mejoras
def esObraGeneradoraCEMArt577 (obra : TipoObraCEMArt577) : Bool :=
  match obra with
  | .aperturaPavimentacionEnsancheVias => true
  | .repavimentacionUrbana => true
  | .acerasCercasSoterramiento => true
  | .alcantarillado => true
  | .aguaPotable => true
  | .desecacionPantanosRellenoQuebradas => true
  | .plazasParquesYJardines => true
  | .otraObraOrdenanza => true

-- Art. 579: Pavimentos urbanos (40% frente / 60% avalúo) y rurales (exención < 1 hectárea)
def proporcionFrentePavimentoBpsArt579 : PuntosBase := ⟨4000⟩
def proporcionAvaluoPavimentoBpsArt579 : PuntosBase := ⟨6000⟩
def umbralExencionPavimentoRuralM2Art579 : Nat := 10000

def distribucionPavimentoUrbanoCEMArt579 (costoObra : CentavosUSD) : (CentavosUSD × CentavosUSD) :=
  (⟨aplicarPuntosBase costoObra.valor proporcionFrentePavimentoBpsArt579⟩,
   ⟨aplicarPuntosBase costoObra.valor proporcionAvaluoPavimentoBpsArt579⟩)

def exentoPavimentoRuralCEMArt579 (superficiePredioM2 : Nat) : Bool :=
  decide (superficiePredioM2 < umbralExencionPavimentoRuralM2Art579)

-- Art. 580: Repavimentación urbana (40% frente / 60% avalúo)
def proporcionFrenteRepavimentacionBpsArt580 : PuntosBase := ⟨4000⟩
def proporcionAvaluoRepavimentacionBpsArt580 : PuntosBase := ⟨6000⟩

def distribucionRepavimentacionCEMArt580 (costoObra : CentavosUSD) : (CentavosUSD × CentavosUSD) :=
  (⟨aplicarPuntosBase costoObra.valor proporcionFrenteRepavimentacionBpsArt580⟩,
   ⟨aplicarPuntosBase costoObra.valor proporcionAvaluoRepavimentacionBpsArt580⟩)

-- Art. 581: Reembolso del 100% de aceras construidas por propietarios frentistas
def reembolsoAcerasCEMArt581 (costoAcera : CentavosUSD) (daFrenteALaVia : Bool) : CentavosUSD :=
  if daFrenteALaVia then costoAcera else ⟨0⟩

-- Art. 582: Cobro del 100% de cercas/cerramientos más recargo de ordenanza
def cobroCercasCEMArt582 (costoCerca recargoOrdenanza : CentavosUSD) (daFrenteALaVia : Bool) : CentavosUSD :=
  if daFrenteALaVia then ⟨costoCerca.valor + recargoOrdenanza.valor⟩ else ⟨0⟩

-- Art. 583: Alcantarillado (urbanizaciones nuevas a cargo del urbanizador; urbanizados por avalúo)
def reglaAlcantarilladoCEMArt583 (esNuevaUrbanizacion : Bool) (asumeUrbanizador : Bool)
    (prorrateoAvaluoCatastral : Bool) : Bool :=
  if esNuevaUrbanizacion then asumeUrbanizador else prorrateoAvaluoCatastral

-- Art. 584: CEM agua potable neta de tasas por servicios salvo otro financiamiento
def montoNetoAguaPotableCEMArt584 (costoObra tasasPorServicios : CentavosUSD)
    (tieneOtroFinanciamiento : Bool) : CentavosUSD :=
  if tieneOtroFinanciamiento then ⟨0⟩
  else ⟨costoObra.valor - tasasPorServicios.valor⟩

-- Art. 587: CEM sobre propiedades en otra jurisdicción (convenio o resolución CNC)
def procedeCEMExtraterritorialArt587 (beneficioDirectoIndudable : Bool) (mediareConvenio : Bool)
    (resolucionCNC : Bool) : Bool :=
  beneficioDirectoIndudable && (mediareConvenio || resolucionCNC)

-- Art. 588: Tope del 20% del costo total para estudios, administración, programación, fiscalización y dirección
def topeGastosTecnicosCEMBpsArt588 : PuntosBase := ⟨2000⟩

def costosAdministrativosCEMValidosArt588 (gastosTecnicosAdmin costoTotalObra : CentavosUSD) : Bool :=
  decide (gastosTecnicosAdmin.valor * 10000 ≤ costoTotalObra.valor * topeGastosTecnicosCEMBpsArt588.valor)

-- Art. 589: Exclusión absoluta de gastos generales de administración, mantenimiento y depreciación en CEM
def costoExcluidoCEMArt589 (esGastoGeneralAdminMantenimientoODepreciacion : Bool) : Bool :=
  esGastoGeneralAdminMantenimientoODepreciacion

-- Art. 590: División proporcional de deuda CEM en caso de división de propiedades
def divisionDeudaCEMValidaArt590 (tienePlanoCatastralOAdecuado : Bool) : Bool :=
  tienePlanoCatastralOAdecuado

-- Art. 592: Cobro fraccionado por tramos o partes terminadas de la obra
def cobroFraccionadoCEMValidoArt592 (tramoOParteTerminada : Bool) : Bool :=
  tramoOParteTerminada

-- Art. 592-1: Plazo de 12 meses desde recepción definitiva o tramo sin caducidad automática
def plazoDeterminacionCEMMesesArt592_1 : Meses := ⟨12⟩

def determinacionCEMEnPlazo12MesesArt592_1 (mesesTranscurridos : Meses) : (Bool × Bool) :=
  (decide (mesesTranscurridos.valor ≤ plazoDeterminacionCEMMesesArt592_1.valor), false)

-- Art. 593: Límite máximo de CEM igual al 50% del mayor valor experimentado por el inmueble
def topeMayorValorCEMBpsArt593 : PuntosBase := ⟨5000⟩

def topePlusvaliaCEMArt593 (mayorValorInmueble debitoCalculado : CentavosUSD) : CentavosUSD :=
  ⟨min debitoCalculado.valor (aplicarPuntosBase mayorValorInmueble.valor topeMayorValorCEMBpsArt593)⟩

-- Art. 594: Expropiación de predios para vivienda social (5 años abandono, 3 años plazo, 10.000 m², 6 años deterioro)
def minAniosSinEdificarOUrbanizarArt594 : Anios := ⟨5⟩
def plazoEdificarOUrbanizarTrasNotifAniosArt594 : Anios := ⟨3⟩
def superficieMinSinUrbanizarM2Art594 : Nat := 10000
def plazoReconstruirEdificacionDeterioradaAniosArt594 : Anios := ⟨6⟩

def procedeExpropiacionViviendaSocialArt594 (causal : CausalExpropiacionSocialArt594)
    (aniosAbandono aniosTrasNotificacion : Anios) (superficieM2 : Nat)
    (esPatrimonioCultural : Bool) : Bool :=
  match causal with
  | .predioUrbanoSinEdificar =>
      decide (aniosAbandono.valor ≥ minAniosSinEdificarOUrbanizarArt594.valor) &&
      decide (aniosTrasNotificacion.valor > plazoEdificarOUrbanizarTrasNotifAniosArt594.valor)
  | .predioSinUrbanizarDiezMilM2 =>
      decide (superficieM2 ≥ superficieMinSinUrbanizarM2Art594) &&
      decide (aniosAbandono.valor ≥ minAniosSinEdificarOUrbanizarArt594.valor) &&
      decide (aniosTrasNotificacion.valor > plazoEdificarOUrbanizarTrasNotifAniosArt594.valor)
  | .edificacionDeterioradaNoPatrimonial =>
      !esPatrimonioCultural &&
      decide (aniosTrasNotificacion.valor > plazoReconstruirEdificacionDeterioradaAniosArt594.valor)

-- Art. 596: Expropiación especial (pago hasta 25 años, inalienabilidad 10 años, sin pago si lotizó ilegal)
def maxPlazoPagoTitulosAniosArt596 : Anios := ⟨25⟩
def plazoInalienabilidadAdjudicadoAniosArt596 : Anios := ⟨10⟩

def plazoPagoExpropiacionEspecialArt596 (plazoTitulos : Anios) (lotizoContraviniendoNormas : Bool) : Bool :=
  !lotizoContraviniendoNormas &&
  decide (plazoTitulos.valor ≤ maxPlazoPagoTitulosAniosArt596.valor)

def puedeEnajenarLoteAdjudicadoArt596 (aniosDesdeAdjudicacion : Anios) (tieneValoresPendientes : Bool) : Bool :=
  !tieneValoresPendientes &&
  decide (aniosDesdeAdjudicacion.valor ≥ plazoInalienabilidadAdjudicadoAniosArt596.valor)

-- Art. 598: Integración paritaria del Consejo Cantonal para la Protección de Derechos
def integracionParitariaConsejoProteccionArt598 (delegadosSociedadCivil delegadosSectorPublico : Nat) : Bool :=
  decide (delegadosSociedadCivil > 0) && delegadosSociedadCivil == delegadosSectorPublico

-- Disposición General Primera: Irreversibilidad de convenios de descentralización
def convenioDescentralizacionIrreversibleDG1 (suscritoOEntroEnVigencia : Bool) : Bool :=
  suscritoOEntroEnVigencia

-- Disposición General Segunda: Cronograma 6% renta Manabí (2010) y 2%/2%/2% Guayas (2010–2012)
def porcentajeRentaGuayasManabiDG2 (esManabi : Bool) (anio : Nat) : PuntosBase :=
  if esManabi then (if anio == 2010 then ⟨600⟩ else ⟨0⟩)
  else if anio == 2010 || anio == 2011 || anio == 2012 then ⟨200⟩
  else ⟨0⟩

-- Disposición General Quinta: Transferencia de bienes donde funcionan juntas parroquiales rurales
def transfiereInmuebleParroquialDG5 (funcionaJuntaParroquialAlExpedirse : Bool)
    (enJurisdiccionParroquial : Bool) : Bool :=
  funcionaJuntaParroquialAlExpedirse && enJurisdiccionParroquial

-- Disposición General Sexta: Diferimiento al siguiente día hábil si vence en fin de semana o feriado
def diferimientoDiaHabilDG6 (venceFinDeSemanaOFeriado : Bool) : Bool :=
  venceFinDeSemanaOFeriado

-- Disposición General Octava: Extinción de patronatos en 1 año
def plazoExtincionPatronatosAniosDG8 : Anios := ⟨1⟩

def extincionPatronatosEnPlazoDG8 (aniosDesdePublicacion : Anios) (transfierePatrimonioGratis : Bool) : Bool :=
  transfierePatrimonioGratis &&
  decide (aniosDesdePublicacion.valor ≤ plazoExtincionPatronatosAniosDG8.valor)

-- Disposición General Novena: Prevalencia orgánica (solo derogable/reformable por ley orgánica expresa)
def reformaCOOTADValidaDG9 (peldanoNormaReforma : Peldano425) (disposicionExpresa : Bool) : Bool :=
  disposicionExpresa && (peldanoNormaReforma == .leyOrganica || peldanoNormaReforma == .constitucion)

-- Disposición General Décima: Citación al GAD en juicios de prescripción extraordinaria adquisitiva
def validezJuicioPrescripcionInmuebleDG10 (citadoGADMunicipalOMetropolitano : Bool) : Bool :=
  citadoGADMunicipalOMetropolitano

-- Disposición General Décimo Primera: Preservación de requisitos iniciales al desmembrar circunscripción
def desmembracionTerritorialValidaDG11 (afectaRequisitosInicialesOrigen : Bool) : Bool :=
  !afectaRequisitosInicialesOrigen

-- Disposición General Décimo Tercera: Delegación de instalaciones deportivas hasta por 10 años renovables
def maxPlazoConvenioDeporteAniosDG13 : Anios := ⟨10⟩

def plazoConvenioDeporteBarrialValidoDG13 (plazoConvenio : Anios) (organizacionReconocida : Bool) : Bool :=
  organizacionReconocida && decide (plazoConvenio.valor ≤ maxPlazoConvenioDeporteAniosDG13.valor)

-- Disposición General Décimo Cuarta: Prohibición absoluta de autorizar/regularizar asentamientos en zonas de riesgo
def autorizacionAsentamientoRiesgoDG14 (_esZonaRiesgo : Bool) : Bool :=
  false

-- Disposición General Décimo Quinta: Normativa constructiva local no menor a NEC
def normaConstructivaLocalValidaDG15 (cumpleNEC : Bool) (menorExigibilidadQueNEC : Bool) : Bool :=
  cumpleNEC && !menorExigibilidadQueNEC

-- Disposición General Décimo Sexta: Codificación y actualización anual en el primer mes del año
def mesCodificacionNormativaDG16 : Nat := 1

def codificacionNormativaEnPlazoDG16 (mes : Nat) (publicadoEnGacetaYWeb : Bool) : Bool :=
  publicadoEnGacetaYWeb && mes == mesCodificacionNormativaDG16

-- Disposición General Décimo Séptima: Notas de crédito hasta el 50% por reducción de valor por obra pública
def topeNotaCreditoAfectacionBpsDG17 : PuntosBase := ⟨5000⟩

def topeNotaCreditoAfectacionObraDG17 (valorCompra valorCatastral valorPosterior : CentavosUSD) : CentavosUSD :=
  let base := max valorCompra.valor valorCatastral.valor
  let reduccion := base - valorPosterior.valor
  ⟨aplicarPuntosBase reduccion topeNotaCreditoAfectacionBpsDG17⟩

-- Disposición Transitoria Primera: Plazo máximo de 8 años para transferir competencias adicionales
def maxPlazoCompetenciasAdicionalesAniosDT1 : Anios := ⟨8⟩

def transferenciaCompetenciasEnPlazoDT1 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ maxPlazoCompetenciasAdicionalesAniosDT1.valor)

-- Disposición Transitoria Tercera: Plazo máximo de 20 años para conformación de regiones autónomas
def maxPlazoConformacionRegionesAniosDT3 : Anios := ⟨20⟩

def conformacionRegionEnPlazoDT3 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ maxPlazoConformacionRegionesAniosDT3.valor)

-- Disposición Transitoria Cuarta: Incentivos durante 10 años para regiones conformadas antes del plazo
def duracionIncentivoRegionTempranaAniosDT4 : Anios := ⟨10⟩

def aplicaIncentivoRegionTempranaDT4 (aniosConformacion aniosDisfrute : Anios) : Bool :=
  decide (aniosConformacion.valor < maxPlazoConformacionRegionesAniosDT3.valor) &&
  decide (aniosDisfrute.valor ≤ duracionIncentivoRegionTempranaAniosDT4.valor)

-- Disposición Transitoria Sexta: Prohibición de crear nuevas provincias durante la regionalización
def creacionProvinciaPermitidaDT6 (procesoRegionalizacionEnCurso : Bool) : Bool :=
  !procesoRegionalizacionEnCurso

-- Disposición Transitoria Séptima: Aplicación del modelo de equidad territorial desde 2011
def anioInicioModeloEquidadDT7 : Nat := 2011

def aplicaModeloEquidadAnioDT7 (anio : Nat) : Bool :=
  decide (anio ≥ anioInicioModeloEquidadDT7)

-- Disposición Transitoria Octava: Ponderaciones de criterios constitucionales (aplicable 2 años)
def plazoTablaPonderacionAniosDT8 : Anios := ⟨2⟩

def ponderacionCriterioEquidadBpsDT8 (nivel : NivelEquidadDT8) (criterio : CriterioEquidadDT8) : PuntosBase :=
  match nivel, criterio with
  | .provincia, .poblacion => ⟨1000⟩
  | .provincia, .densidadPoblacional => ⟨1400⟩
  | .provincia, .necesidadesBasicasInsatisfechas => ⟨5300⟩
  | .provincia, .logrosNivelVida => ⟨500⟩
  | .provincia, .esfuerzoFiscal => ⟨200⟩
  | .provincia, .esfuerzoAdministrativo => ⟨600⟩
  | .provincia, .cumplimientoMetas => ⟨1000⟩
  | .canton, .poblacion => ⟨1000⟩
  | .canton, .densidadPoblacional => ⟨1300⟩
  | .canton, .necesidadesBasicasInsatisfechas => ⟨5000⟩
  | .canton, .logrosNivelVida => ⟨500⟩
  | .canton, .esfuerzoFiscal => ⟨600⟩
  | .canton, .esfuerzoAdministrativo => ⟨600⟩
  | .canton, .cumplimientoMetas => ⟨1000⟩
  | .parroquia, .poblacion => ⟨1500⟩
  | .parroquia, .densidadPoblacional => ⟨1500⟩
  | .parroquia, .necesidadesBasicasInsatisfechas => ⟨5000⟩
  | .parroquia, .logrosNivelVida => ⟨500⟩
  | .parroquia, .esfuerzoFiscal => ⟨0⟩
  | .parroquia, .esfuerzoAdministrativo => ⟨500⟩
  | .parroquia, .cumplimientoMetas => ⟨1000⟩

def tablaPonderacionVigenteDT8 (aniosDesdePromulgacion : Anios) : Bool :=
  decide (aniosDesdePromulgacion.valor ≤ plazoTablaPonderacionAniosDT8.valor)

-- Disposición Transitoria Novena: Plazo de 2 años para sistema de cuentas nacionales territoriales del PIB
def plazoCuentasTerritorialesAniosDT9 : Anios := ⟨2⟩

def plazoCuentasTerritorialesPIB_DT9 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ plazoCuentasTerritorialesAniosDT9.valor)

-- Disposición Transitoria Décima: Ponderación rural 120% y cantones fronterizos 150%
def ponderacionPoblacionRuralBpsDT10 : PuntosBase := ⟨12000⟩
def ponderacionPoblacionFronterizaBpsDT10 : PuntosBase := ⟨15000⟩

def ponderacionPoblacionalAfirmativaBpsDT10 (esRural : Bool) (esCantonFronterizo : Bool) : PuntosBase :=
  if esCantonFronterizo then ponderacionPoblacionFronterizaBpsDT10
  else if esRural then ponderacionPoblacionRuralBpsDT10
  else ⟨10000⟩

-- Disposición Transitoria Décimo Primera: Fórmula esfuerzo fiscal transitoria por 2 años
def plazoEsfuerzoFiscalTransitorioAniosDT11 : Anios := ⟨2⟩

def plazoFormulaEsfuerzoFiscalDT11 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ plazoEsfuerzoFiscalTransitorioAniosDT11.valor)

-- Disposición Transitoria Décimo Segunda: Índice de cumplimiento de metas y plazo de 1 año
def plazoMetodologiaMetasAniosDT12 : Anios := ⟨1⟩

def indiceCumplimientoMetasBpsDT12 (gastoEjecutado gastoPresupuestado : CentavosUSD)
    (aniosMetodologia : Anios) : (Nat × Bool) :=
  let indice := if gastoPresupuestado.valor == 0 then 0
    else (gastoEjecutado.valor * 10000) / gastoPresupuestado.valor
  (indice, decide (aniosMetodologia.valor ≤ plazoMetodologiaMetasAniosDT12.valor))

-- Disposición Transitoria Décimo Tercera: Ponderación 5% calidad de vida, 6 meses NBI, 2 años revisión
def ponderacionCalidadVidaBpsDT13 : PuntosBase := ⟨500⟩
def plazoMetodologiaNBIMesesDT13 : Meses := ⟨6⟩
def plazoRevisionCalidadVidaAniosDT13 : Anios := ⟨2⟩

def ponderacionTransitoriaCalidadVidaDT13 (mesesMetodologia : Meses) (aniosRevision : Anios) : (PuntosBase × Bool) :=
  (ponderacionCalidadVidaBpsDT13,
   decide (mesesMetodologia.valor ≤ plazoMetodologiaNBIMesesDT13.valor) &&
   decide (aniosRevision.valor ≤ plazoRevisionCalidadVidaAniosDT13.valor))

-- Disposición Transitoria Décimo Quinta: Garantía de no disminución de rentas Ley 010 y Ley 047
def mantieneRentasAmazonicasYIncelDT15 (rentaActual rentaMinimaHistorica : CentavosUSD) : Bool :=
  decide (rentaActual.valor ≥ rentaMinimaHistorica.valor)

-- Disposición Transitoria Décimo Sexta: Administración por SRI hasta constitución de regiones
def administraImpuestosRegionalesSRIDT16 (regionAutonomaConstituida : Bool) (solicitoTransferencia : Bool) : Bool :=
  !regionAutonomaConstituida || !solicitoTransferencia

-- Disposición Transitoria Décimo Séptima: Elección CNC en 60 días e instalación en 30 días
def plazoEleccionCNCDiasDT17 : Dias := ⟨60⟩
def plazoInstalacionCNCDiasDT17 : Dias := ⟨30⟩

def plazosInstalacionCNC_DT17 (diasEleccion diasInstalacion : Dias) : Bool :=
  decide (diasEleccion.valor ≤ plazoEleccionCNCDiasDT17.valor) &&
  decide (diasInstalacion.valor ≤ plazoInstalacionCNCDiasDT17.valor)

-- Disposición Transitoria Vigésima: Licencias ambientales por GAD una vez acreditado
def autoridadLicenciaAmbientalGAD_DT20 (gadAcreditadoAutoridadAmbiental : Bool) : Bool :=
  gadAcreditadoAutoridadAmbiental

-- Disposición Transitoria Vigésimo Tercera: Legalización gratuita por el Estado de tierras ancestrales
def costosLegalizacionTierrasAncestralesEstadoDT23 (conMapasYActaProtocolizada : Bool) : Bool :=
  conMapasYActaProtocolizada

-- Disposición Transitoria Trigésimo Primera: Plazo de 6 meses para expedir y publicar ordenanzas
def plazoOrdenanzasReformaMesesDT31 : Meses := ⟨6⟩

def publicacionOrdenanzasReformaEnPlazoDT31 (mesesDesdeVigencia : Meses) (enGacetaYWeb : Bool) : Bool :=
  enGacetaYWeb && decide (mesesDesdeVigencia.valor ≤ plazoOrdenanzasReformaMesesDT31.valor)

-- Disposición Transitoria Primera-2: Regla gradual de asignación prioritaria (65% 2026, 68% 2027, 70% 2028+)
def pisoAsignacion2026BpsDT1_2 : PuntosBase := ⟨6500⟩
def pisoAsignacion2027BpsDT1_2 : PuntosBase := ⟨6800⟩
def pisoAsignacion2028PlusBpsDT1_2 : PuntosBase := ⟨7000⟩

def pisoAsignacionPrioritariaBpsDT1_2 (anio : Nat) : PuntosBase :=
  if anio == 2026 then pisoAsignacion2026BpsDT1_2
  else if anio == 2027 then pisoAsignacion2027BpsDT1_2
  else if decide (anio ≥ 2028) then pisoAsignacion2028PlusBpsDT1_2
  else ⟨0⟩

-- Disposición Transitoria Segunda-2: Lineamientos técnicos referenciales en plazo máximo de 90 días
def plazoLineamientosAnexoDiasDT2_2 : Dias := ⟨90⟩

def lineamientosAnexoEnPlazoDT2_2 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoLineamientosAnexoDiasDT2_2.valor)

-- Disposición Transitoria Tercera-2: Presupuesto prorrogado 2027 al codificado al 31 de diciembre de 2026
def aplicaExcepcionProrrogaPresupuestaria2027_DT3_2 (anioFiscal : Nat) (sujetoAReglaPrioritaria : Bool) : Bool :=
  anioFiscal == 2027 && sujetoAReglaPrioritaria

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % de las 120 unidades del Bloque05
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-528", categoria := .regla_determinista, resumen := "Sujeción al impuesto de alcabala del exceso sobre la cuota de derecho en particiones entre condóminos o socios.", funcionesAsociadas := ["baseExcesoParticionAlcabalaArt528"] }
  , { unidadId := "art-529", categoria := .regla_derrotable, resumen := "No devolución de alcabala salvo nulidad imprevista, nulidad de adjudicación o acto no celebrado, y reforma por aumento.", funcionesAsociadas := ["CausalDevolucionAlcabalaArt529", "devolucionAlcabalaPermitidaArt529", "baseReformaAlcabalaArt529"] }
  , { unidadId := "art-530", categoria := .regla_determinista, resumen := "Atribución territorial de alcabala y remisión intercantonal en 48 horas bajo multa del 3% mensual.", funcionesAsociadas := ["plazoRemisionAlcabalaHorasArt530", "multaMensualPorRetardoRemisionAlcabalaArt530"] }
  , { unidadId := "art-531", categoria := .regla_derrotable, resumen := "Sujetos pasivos de alcabala en proporción al beneficio no exento y prohibición de subrogación por exonerados.", funcionesAsociadas := ["sujetoPasivoAlcabalaValidoArt531"] }
  , { unidadId := "art-532", categoria := .regla_derrotable, resumen := "Base imponible de alcabala: mayor contractual/catastral, pago provisional +50%/+20%, permuta -30% y uso 25%.", funcionesAsociadas := ["baseImponibleAlcabalaArt532", "baseProvisionalReclamoAlcabalaArt532", "descuentoPermutaBaseAlcabalaArt532", "pisoBaseUsoHabitacionAlcabalaArt532"] }
  , { unidadId := "art-533", categoria := .regla_determinista, resumen := "Rebajas por repetición de traspaso en 3 años (40%/30%/20%) y tarifa del 75% en permutas.", funcionesAsociadas := ["rebajaBpsRepeticionAlcabalaArt533", "impuestoPermutaAlcabalaArt533"] }
  , { unidadId := "art-534", categoria := .regla_derrotable, resumen := "Exenciones de alcabala incluyendo cooperativas (100% hasta 10 SBU, 50% si excede) y prohibición de extensión.", funcionesAsociadas := ["umbralCapitalCooperativaSBUArt534", "exencionBpsAlcabalaArt534"] }
  , { unidadId := "art-535", categoria := .regla_determinista, resumen := "Tarifa básica del impuesto de alcabala equivalente al 1% sobre la base imponible.", funcionesAsociadas := ["tarifaAlcabalaBpsArt535", "impuestoAlcabalaBasicoArt535"] }
  , { unidadId := "art-536", categoria := .regla_derrotable, resumen := "Topes a impuestos adicionales de alcabala (50% individual, 100% acumulado) y exención total en fideicomiso mercantil.", funcionesAsociadas := ["adicionalesAlcabalaTopeArt536"] }
  , { unidadId := "art-537", categoria := .regla_determinista, resumen := "Deberes notariales/registrales en alcabala y sanciones de solidaridad más multa del 100% o 25%–125% SBU.", funcionesAsociadas := ["multaNotarioRegistradorAlcabalaArt537"] }
  , { unidadId := "art-538", categoria := .regla_determinista, resumen := "Obligación anual del impuesto a vehículos, responsabilidad del nuevo dueño y exigencia previa en tránsito.", funcionesAsociadas := ["obligacionImpuestoVehiculosArt538"] }
  , { unidadId := "art-539", categoria := .estandar_abierto { unidadId := "art-539", conceptoIndeterminado := "Tabla tarifaria del impuesto sobre vehículos omitida en texto vigente y modificable por ordenanza", motivoAbstencion := "El texto oficial vigente en el corpus remite a una tabla que no consta inserta y puede ser modificada por ordenanza municipal.", autoridadInterprete := "Concejos Municipales o Metropolitanos y Servicio de Rentas Internas" }, resumen := "Remisión a tabla tarifaria ausente en el texto del corpus y modificable por ordenanza municipal.", funcionesAsociadas := [] }
  , { unidadId := "art-540", categoria := .no_operativa, resumen := "Remisión a ordenanza municipal para la regulación del cobro del impuesto vehicular.", funcionesAsociadas := [] }
  , { unidadId := "art-541", categoria := .regla_determinista, resumen := "Exenciones taxativas del impuesto a los vehículos (diplomáticos, Cruz Roja, bomberos, tránsito y discapacidad).", funcionesAsociadas := ["CategoriaExentoVehiculoArt541", "exentoImpuestoVehiculoArt541"] }
  , { unidadId := "art-542", categoria := .regla_determinista, resumen := "Regla territorial de pago del impuesto vehicular en el cantón de registro.", funcionesAsociadas := ["cantonCompetenteVehiculoArt542"] }
  , { unidadId := "art-543", categoria := .regla_determinista, resumen := "Impuesto único a espectáculos públicos del 10% sobre entradas vendidas y del 5% en deportivos profesionales.", funcionesAsociadas := ["impuestoEspectaculosPublicosArt543"] }
  , { unidadId := "art-544", categoria := .regla_determinista, resumen := "Exoneración exclusiva en espectáculos públicos para artistas ecuatorianos o presentaciones en vivo extranjeras.", funcionesAsociadas := ["exoneradoEspectaculoPublicoArt544"] }
  , { unidadId := "art-545", categoria := .no_operativa, resumen := "Habilitación facultativa por ordenanza para excluir entradas de ínfimo valor del ingreso bruto.", funcionesAsociadas := [] }
  , { unidadId := "art-545-2", categoria := .no_operativa, resumen := "Atribución técnica del Instituto de Cine y Creación Audiovisual sobre clasificación de contenidos.", funcionesAsociadas := [] }
  , { unidadId := "art-546", categoria := .no_operativa, resumen := "Establecimiento declarativo del impuesto de patentes municipales y metropolitanas.", funcionesAsociadas := [] }
  , { unidadId := "art-547", categoria := .definicion, resumen := "Definición de sujetos pasivos, domicilio estatutario y establecimiento RUC del impuesto de patentes.", funcionesAsociadas := ["sujetoPasivoPatenteArt547"] }
  , { unidadId := "art-548", categoria := .regla_determinista, resumen := "Plazo de 30 días para obtener patente anual y banda tarifaria entre $10 y $25.000.", funcionesAsociadas := ["plazoObtencionPatenteDiasArt548", "patenteEnPlazoYTarifaValidaArt548"] }
  , { unidadId := "art-549", categoria := .regla_derrotable, resumen := "Reducción de patente a la mitad por pérdidas o hasta la tercera parte por descenso de utilidad > 50% en 3 años.", funcionesAsociadas := ["reduccionMaximaPatenteArt549"] }
  , { unidadId := "art-550", categoria := .regla_determinista, resumen := "Exención única del impuesto de patente para artesanos calificados por la Junta Nacional de Defensa del Artesano.", funcionesAsociadas := ["exentoPatenteArtesanoArt550"] }
  , { unidadId := "art-551", categoria := .regla_determinista, resumen := "Anticipo de patente de sociedades del 1% recaudado por el SRI y transferido en 8 días hábiles.", funcionesAsociadas := ["anticipoPatenteSociedadesArt551", "transferenciaAnticipoPatenteEnPlazoArt551"] }
  , { unidadId := "art-552", categoria := .definicion, resumen := "Definición de sujetos activos del impuesto de patentes municipales y metropolitanas.", funcionesAsociadas := [] }
  , { unidadId := "art-553", categoria := .regla_derrotable, resumen := "Impuesto del 1,5 por mil sobre activos totales con deducción de obligaciones hasta 1 año y pasivos contingentes.", funcionesAsociadas := ["baseImponibleActivosTotalesArt553"] }
  , { unidadId := "art-554", categoria := .regla_determinista, resumen := "Exenciones taxativas del impuesto del 1,5 por mil sobre activos totales y exclusión de leyes especiales.", funcionesAsociadas := ["CategoriaExentoActivosArt554", "exentoActivosTotalesArt554"] }
  , { unidadId := "art-555", categoria := .regla_determinista, resumen := "Período financiero del 1,5 por mil y pago hasta 30 días después de la fecha límite del Impuesto a la Renta.", funcionesAsociadas := ["plazoPagoPostImpuestoRentaDiasArt555", "pagoActivosTotalesEnPlazoArt555"] }
  , { unidadId := "art-556", categoria := .regla_derrotable, resumen := "Impuesto del 10% sobre utilidades y plusvalía en transferencia de inmuebles urbanos modificable por ordenanza.", funcionesAsociadas := ["tasaPlusvaliaUrbanaBpsArt556", "impuestoUtilidadPlusvaliaUrbanaArt556"] }
  , { unidadId := "art-557", categoria := .regla_determinista, resumen := "Deducción de contribuciones especiales de mejoras y concesión onerosa en el cálculo de plusvalía.", funcionesAsociadas := ["utilidadNetaConMejorasYConcesionArt557"] }
  , { unidadId := "art-558", categoria := .regla_derrotable, resumen := "Responsabilidad tributaria en plusvalía y derecho de repetición coactiva del comprador salvo pacto.", funcionesAsociadas := ["derechoRepeticionCompradorPlusvaliaArt558"] }
  , { unidadId := "art-559", categoria := .regla_determinista, resumen := "Deducción del 5% anual sobre utilidades líquidas y prohibición de cobro transcurridos 20 años.", funcionesAsociadas := ["limitePrescripcionCobroPlusvaliaAniosArt559", "utilidadGravableTrasDeduccionAnualArt559"] }
  , { unidadId := "art-560", categoria := .regla_determinista, resumen := "Prohibición notarial sin recibo de plusvalía y multa del 100% del tributo o 25%–125% SBU.", funcionesAsociadas := ["multaNotarioPlusvaliaArt560"] }
  , { unidadId := "art-561", categoria := .no_operativa, resumen := "Regla de consideración de plusvalía por inversión pública en revalorización bianual.", funcionesAsociadas := [] }
  , { unidadId := "art-562", categoria := .no_operativa, resumen := "Competencia declarativa de cobro de tributos por explotación de materiales áridos y pétreos.", funcionesAsociadas := [] }
  , { unidadId := "art-563", categoria := .definicion, resumen := "Definición de sujetos pasivos del impuesto al juego.", funcionesAsociadas := [] }
  , { unidadId := "art-564", categoria := .no_operativa, resumen := "Remisión a ordenanza municipal o metropolitana para la regulación del impuesto al juego.", funcionesAsociadas := [] }
  , { unidadId := "art-565", categoria := .no_operativa, resumen := "Cláusula general de vigencia de normas tributarias que financien ingresos municipales.", funcionesAsociadas := [] }
  , { unidadId := "art-566", categoria := .regla_derrotable, resumen := "Tasas de servicios públicos basadas en costo de producción o por debajo en servicios esenciales.", funcionesAsociadas := ["tasaServicioPublicoValidaArt566"] }
  , { unidadId := "art-567", categoria := .regla_determinista, resumen := "Obligación de pago de tasas por entidades públicas y contraprestación por ocupación de espacio público.", funcionesAsociadas := ["obligadoTasaServicioOEspacioPublicoArt567"] }
  , { unidadId := "art-569", categoria := .regla_determinista, resumen := "Objeto de contribución especial de mejoras y plazo obligatorio de 12 meses para emisión y notificación.", funcionesAsociadas := ["plazoEmisionCEMMesesArt569", "emisionCEMEnPlazoArt569"] }
  , { unidadId := "art-570", categoria := .regla_determinista, resumen := "Exención de contribución especial de mejoras para comunidades organizadas con aporte pecuniario o trabajo.", funcionesAsociadas := ["exentoCEMPorAporteComunitarioArt570"] }
  , { unidadId := "art-571", categoria := .no_operativa, resumen := "Mandato programático de subsidios solidarios cruzados en el cobro de servicios básicos.", funcionesAsociadas := [] }
  , { unidadId := "art-572", categoria := .no_operativa, resumen := "Regla general de generación de contribución de mejoras por vías conectoras y avenidas principales.", funcionesAsociadas := [] }
  , { unidadId := "art-573", categoria := .definicion, resumen := "Definición de beneficio tributario en CEM por colindancia o inclusión en zona de influencia.", funcionesAsociadas := ["predioBeneficiadoCEMArt573"] }
  , { unidadId := "art-574", categoria := .definicion, resumen := "Definición del sujeto activo de la contribución especial de mejoras.", funcionesAsociadas := [] }
  , { unidadId := "art-575", categoria := .regla_determinista, resumen := "Sujetos pasivos de CEM y exenciones con absorción presupuestaria mediante ordenanza e iniciativa del alcalde.", funcionesAsociadas := ["exencionCEMConIniciativaAlcaldeArt575"] }
  , { unidadId := "art-576", categoria := .regla_determinista, resumen := "Carácter real de la CEM con límite de responsabilidad hasta el avalúo municipal previo a las obras.", funcionesAsociadas := ["topeResponsabilidadCEMArt576"] }
  , { unidadId := "art-577", categoria := .definicion, resumen := "Catálogo de las ocho categorías de obras que generan contribución especial de mejoras.", funcionesAsociadas := ["TipoObraCEMArt577", "esObraGeneradoraCEMArt577"] }
  , { unidadId := "art-578", categoria := .no_operativa, resumen := "Principio general de base tributaria CEM prorrateada según ordenanzas.", funcionesAsociadas := [] }
  , { unidadId := "art-579", categoria := .regla_determinista, resumen := "Prorrateo de pavimentos urbanos (40% frente / 60% avalúo) y exoneración rural a predios menores de 1 hectárea.", funcionesAsociadas := ["distribucionPavimentoUrbanoCEMArt579", "exentoPavimentoRuralCEMArt579"] }
  , { unidadId := "art-580", categoria := .regla_determinista, resumen := "Distribución del costo de repavimentación urbana en 40% por frente y 60% por avalúo.", funcionesAsociadas := ["distribucionRepavimentacionCEMArt580"] }
  , { unidadId := "art-581", categoria := .regla_determinista, resumen := "Reembolso íntegro del 100% del costo de aceras por los propietarios frentistas.", funcionesAsociadas := ["reembolsoAcerasCEMArt581"] }
  , { unidadId := "art-582", categoria := .regla_determinista, resumen := "Cobro del 100% del costo de cercas o cerramientos más recargo de ordenanza a propietarios frentistas.", funcionesAsociadas := ["cobroCercasCEMArt582"] }
  , { unidadId := "art-583", categoria := .regla_determinista, resumen := "Pago íntegro de alcantarillado en nuevas urbanizaciones o por avalúo catastral en sectores urbanizados.", funcionesAsociadas := ["reglaAlcantarilladoCEMArt583"] }
  , { unidadId := "art-584", categoria := .regla_derrotable, resumen := "Contribución de mejoras para agua potable deduciendo tasas por servicios salvo otro financiamiento.", funcionesAsociadas := ["montoNetoAguaPotableCEMArt584"] }
  , { unidadId := "art-585", categoria := .no_operativa, resumen := "Remisión a ordenanza para obras de desecación de pantanos y relleno de quebradas.", funcionesAsociadas := [] }
  , { unidadId := "art-586", categoria := .no_operativa, resumen := "Remisión a ordenanza para el prorrateo de otras obras de contribución de mejoras.", funcionesAsociadas := [] }
  , { unidadId := "art-587", categoria := .regla_derrotable, resumen := "Procedencia de CEM sobre predios fuera de jurisdicción mediante convenio intercantonal o resolución del CNC.", funcionesAsociadas := ["procedeCEMExtraterritorialArt587"] }
  , { unidadId := "art-588", categoria := .regla_determinista, resumen := "Costos reembolsables de obras CEM con tope máximo del 20% para estudios, fiscalización y dirección técnica.", funcionesAsociadas := ["topeGastosTecnicosCEMBpsArt588", "costosAdministrativosCEMValidosArt588"] }
  , { unidadId := "art-589", categoria := .regla_determinista, resumen := "Prohibición de incluir gastos generales de administración, mantenimiento y depreciación en costos CEM.", funcionesAsociadas := ["costoExcluidoCEMArt589"] }
  , { unidadId := "art-590", categoria := .regla_determinista, resumen := "Derecho a división proporcional del débito CEM en caso de fraccionamiento de propiedades.", funcionesAsociadas := ["divisionDeudaCEMValidaArt590"] }
  , { unidadId := "art-591", categoria := .no_operativa, resumen := "Regla general de inclusión de propiedades beneficiadas y absorción municipal de exenciones.", funcionesAsociadas := [] }
  , { unidadId := "art-592", categoria := .regla_determinista, resumen := "Cobro fraccionado de CEM por tramos o partes terminadas y exigibilidad coactiva.", funcionesAsociadas := ["cobroFraccionadoCEMValidoArt592"] }
  , { unidadId := "art-592-1", categoria := .regla_determinista, resumen := "Plazo de 12 meses para determinar y notificar CEM desde recepción definitiva sin caducidad automática.", funcionesAsociadas := ["plazoDeterminacionCEMMesesArt592_1", "determinacionCEMEnPlazo12MesesArt592_1"] }
  , { unidadId := "art-593", categoria := .regla_determinista, resumen := "Límite máximo del débito CEM equivalente al 50% del mayor valor experimentado por el inmueble.", funcionesAsociadas := ["topeMayorValorCEMBpsArt593", "topePlusvaliaCEMArt593"] }
  , { unidadId := "art-594", categoria := .regla_derrotable, resumen := "Expropiación para vivienda social: 5 años sin edificar/urbanizar (10.000 m²), 3 años notificación y 6 años deterioro.", funcionesAsociadas := ["CausalExpropiacionSocialArt594", "procedeExpropiacionViviendaSocialArt594"] }
  , { unidadId := "art-596", categoria := .regla_derrotable, resumen := "Expropiación especial de asentamientos: pago hasta 25 años, inalienabilidad por 10 años y pérdida de pago por lotización ilegal.", funcionesAsociadas := ["plazoPagoExpropiacionEspecialArt596", "puedeEnajenarLoteAdjudicadoArt596"] }
  , { unidadId := "art-597", categoria := .no_operativa, resumen := "Disposición organizativa sobre unidades de Agentes de Control Metropolitano o Municipal.", funcionesAsociadas := [] }
  , { unidadId := "art-598", categoria := .regla_determinista, resumen := "Organización del Consejo Cantonal de Protección de Derechos con integración paritaria sociedad civil y sector público.", funcionesAsociadas := ["integracionParitariaConsejoProteccionArt598"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_derrotable, resumen := "Vigencia e irreversibilidad de convenios de descentralización suscritos previamente.", funcionesAsociadas := ["convenioDescentralizacionIrreversibleDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Cronograma de asignación del 6% adicional de renta a Manabí (2010) y 2% anual a Guayas (2010–2012).", funcionesAsociadas := ["porcentajeRentaGuayasManabiDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .no_operativa, resumen := "Regla presupuestaria general de recursos adicionales para creación de regiones.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .no_operativa, resumen := "Cláusula de supletoriedad respecto de los estatutos de autonomía regional y metropolitana.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "Transferencia patrimonial de inmuebles públicos donde funcionen gobiernos parroquiales rurales.", funcionesAsociadas := ["transfiereInmuebleParroquialDG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista, resumen := "Diferimiento automático al siguiente día hábil cuando un plazo vence en fin de semana o feriado.", funcionesAsociadas := ["diferimientoDiaHabilDG6"] }
  , { unidadId := "disposicion-general-septima", categoria := .no_operativa, resumen := "Preservación de vigencia de la Ley Orgánica de Régimen del Distrito Metropolitano de Quito.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista, resumen := "Extinción de patronatos de los GADs en el plazo de 1 año con transferencia gratuita de patrimonio.", funcionesAsociadas := ["plazoExtincionPatronatosAniosDG8", "extincionPatronatosEnPlazoDG8"] }
  , { unidadId := "disposicion-general-novena", categoria := .regla_determinista, resumen := "Garantía de prevalencia orgánica: reforma o derogatoria únicamente por disposición expresa de ley orgánica.", funcionesAsociadas := ["reformaCOOTADValidaDG9"] }
  , { unidadId := "disposicion-general-decima", categoria := .regla_determinista, resumen := "Citación obligatoria al GAD municipal o metropolitano en prescripción adquisitiva bajo sanción de nulidad.", funcionesAsociadas := ["validezJuicioPrescripcionInmuebleDG10"] }
  , { unidadId := "disposicion-general-decimo-primera", categoria := .regla_determinista, resumen := "Prohibición de afectar los requisitos iniciales de la circunscripción territorial de origen al crear una nueva.", funcionesAsociadas := ["desmembracionTerritorialValidaDG11"] }
  , { unidadId := "disposicion-general-decimo-segunda", categoria := .no_operativa, resumen := "Remisión general al Código Orgánico General de Procesos para el cómputo de términos.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decimo-tercera", categoria := .regla_determinista, resumen := "Convenios de delegación de instalaciones deportivas barriales y parroquiales hasta por 10 años renovables.", funcionesAsociadas := ["maxPlazoConvenioDeporteAniosDG13", "plazoConvenioDeporteBarrialValidoDG13"] }
  , { unidadId := "disposicion-general-decimo-cuarta", categoria := .regla_determinista, resumen := "Prohibición absoluta de autorizar o regularizar asentamientos humanos en zonas de riesgo.", funcionesAsociadas := ["autorizacionAsentamientoRiesgoDG14"] }
  , { unidadId := "disposicion-general-decimo-quinta", categoria := .regla_determinista, resumen := "Obligatoriedad de las Normas Ecuatorianas de la Construcción sin admitir menor exigibilidad local.", funcionesAsociadas := ["normaConstructivaLocalValidaDG15"] }
  , { unidadId := "disposicion-general-decimo-sexta", categoria := .regla_determinista, resumen := "Codificación y actualización normativa obligatoria por órganos legislativos en el primer mes de cada año.", funcionesAsociadas := ["codificacionNormativaEnPlazoDG16"] }
  , { unidadId := "disposicion-general-decimo-septima", categoria := .regla_determinista, resumen := "Reconocimiento de hasta el 50% de afectación por obra pública mediante notas de crédito tributarias.", funcionesAsociadas := ["topeNotaCreditoAfectacionBpsDG17", "topeNotaCreditoAfectacionObraDG17"] }
  , { unidadId := "disposicion-general-decimo-octava", categoria := .no_operativa, resumen := "Facultad habilitante general para crear instituciones educativas bajo la LOEI.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decimo-novena", categoria := .no_operativa, resumen := "Habilitación de coordinación y promoción con educación superior conforme a la LOES.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Plazo máximo de 8 años para la transferencia de competencias adicionales por el Consejo Nacional de Competencias.", funcionesAsociadas := ["maxPlazoCompetenciasAdicionalesAniosDT1", "transferenciaCompetenciasEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .no_operativa, resumen := "Remisión al Capítulo III del Título II para creación de cantones en provincias unicantonales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Plazo máximo de 20 años para concluir el proceso de conformación de regiones autónomas.", funcionesAsociadas := ["maxPlazoConformacionRegionesAniosDT3", "conformacionRegionEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Incentivos durante 10 años adicionales para regiones conformadas antes del plazo máximo de 20 años.", funcionesAsociadas := ["duracionIncentivoRegionTempranaAniosDT4", "aplicaIncentivoRegionTempranaDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .no_operativa, resumen := "Regla transitoria de duración de las primeras autoridades regionales y metropolitanas electas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Prohibición temporal de crear más provincias durante el proceso de regionalización.", funcionesAsociadas := ["creacionProvinciaPermitidaDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Inicio de vigencia del modelo de equidad territorial a partir del ejercicio fiscal 2011.", funcionesAsociadas := ["anioInicioModeloEquidadDT7", "aplicaModeloEquidadAnioDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Tabla de ponderación porcentual de criterios constitucionales para provincia, cantón y parroquia durante 2 años.", funcionesAsociadas := ["ponderacionCriterioEquidadBpsDT8", "tablaPonderacionVigenteDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Plazo máximo de 2 años para establecer cuentas nacionales territoriales del PIB.", funcionesAsociadas := ["plazoCuentasTerritorialesAniosDT9", "plazoCuentasTerritorialesPIB_DT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Ponderación poblacional afirmativa del 120% para lo rural y 150% para cantones fronterizos.", funcionesAsociadas := ["ponderacionPoblacionalAfirmativaBpsDT10"] }
  , { unidadId := "disposicion-transitoria-decimo-primera", categoria := .regla_determinista, resumen := "Fórmula transitoria del criterio esfuerzo fiscal y plazo de 2 años para metodología definitiva.", funcionesAsociadas := ["plazoEsfuerzoFiscalTransitorioAniosDT11", "plazoFormulaEsfuerzoFiscalDT11"] }
  , { unidadId := "disposicion-transitoria-decimo-segunda", categoria := .regla_determinista, resumen := "Índice transitorio de cumplimiento de metas (ejecutado/presupuestado) y plazo de 1 año para metodología.", funcionesAsociadas := ["indiceCumplimientoMetasBpsDT12"] }
  , { unidadId := "disposicion-transitoria-decimo-tercera", categoria := .regla_determinista, resumen := "Ponderación transitoria del 5% para calidad de vida, metodología NBI en 6 meses y revisión en 2 años.", funcionesAsociadas := ["ponderacionTransitoriaCalidadVidaDT13"] }
  , { unidadId := "disposicion-transitoria-decimo-quinta", categoria := .regla_determinista, resumen := "Garantía de no disminución de rentas amazónicas e hidroeléctricas de las leyes 010 y 047.", funcionesAsociadas := ["mantieneRentasAmazonicasYIncelDT15"] }
  , { unidadId := "disposicion-transitoria-decimo-sexta", categoria := .regla_derrotable, resumen := "Administración transitoria por el SRI de impuestos vehiculares e ICE hasta constitución y solicitud regional.", funcionesAsociadas := ["administraImpuestosRegionalesSRIDT16"] }
  , { unidadId := "disposicion-transitoria-decimo-septima", categoria := .regla_determinista, resumen := "Elección de representantes al Consejo Nacional de Competencias en 60 días e instalación en 30 días.", funcionesAsociadas := ["plazosInstalacionCNC_DT17"] }
  , { unidadId := "disposicion-transitoria-decimo-octava", categoria := .no_operativa, resumen := "Ejercicio transitorio de competencias exclusivas regionales por el gobierno nacional.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decimo-novena", categoria := .no_operativa, resumen := "Regla transitoria facultativa de mantenimiento de acciones productivas municipales en coordinación provincial.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima", categoria := .regla_derrotable, resumen := "Competencia ambiental de otorgamiento de licencias condicionada a acreditación del GAD.", funcionesAsociadas := ["autoridadLicenciaAmbientalGAD_DT20"] }
  , { unidadId := "disposicion-transitoria-vigesimo-primera", categoria := .no_operativa, resumen := "Disposición organizativa transitoria para ajuste estatutario de CONCOPE, AME y CONAJUPARE.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesimo-segunda", categoria := .no_operativa, resumen := "Mandato transitorio de actualización y codificación normativa y creación de gacetas oficiales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesimo-tercera", categoria := .regla_determinista, resumen := "Cobertura estatal de costos en legalización gratuita de territorios y tierras ancestrales.", funcionesAsociadas := ["costosLegalizacionTierrasAncestralesEstadoDT23"] }
  , { unidadId := "disposicion-transitoria-vigesimo-cuarta", categoria := .no_operativa, resumen := "Mandato consultivo sobre uso de tierra comunitaria en comunas dentro de perímetros urbanos.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesimo-quinta", categoria := .no_operativa, resumen := "Disposición histórica transitoria sobre finalización de períodos electorales 2014 y 2019.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-trigesimo-primera", categoria := .regla_determinista, resumen := "Plazo de 6 meses para expedir, codificar, actualizar y publicar ordenanzas tras reforma legal.", funcionesAsociadas := ["plazoOrdenanzasReformaMesesDT31", "publicacionOrdenanzasReformaEnPlazoDT31"] }
  , { unidadId := "disposicion-transitoria-primera-2", categoria := .regla_determinista, resumen := "Gradualidad de regla de asignación mínima prioritaria: 65% en 2026, 68% en 2027 y 70% desde 2028.", funcionesAsociadas := ["pisoAsignacionPrioritariaBpsDT1_2"] }
  , { unidadId := "disposicion-transitoria-segunda-2", categoria := .regla_determinista, resumen := "Plazo máximo de 90 días para expedir lineamientos técnicos referenciales del anexo prioritario.", funcionesAsociadas := ["plazoLineamientosAnexoDiasDT2_2", "lineamientosAnexoEnPlazoDT2_2"] }
  , { unidadId := "disposicion-transitoria-tercera-2", categoria := .regla_derrotable, resumen := "Excepción al Art. 107 COPLAFIP para prórroga presupuestaria del ejercicio fiscal 2027.", funcionesAsociadas := ["aplicaExcepcionProrrogaPresupuestaria2027_DT3_2"] }
  , { unidadId := "disposicion-transitoria-primera-3", categoria := .no_operativa, resumen := "Disposición derogatoria expresa de leyes seccionales y normas contrarias al COOTAD.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-segunda-3", categoria := .no_operativa, resumen := "Disposición reformatoria expresa de leyes externas (Leyes 122, 40 y 92 FONDVIAL).", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cootad_b5_alcabala_fideicomiso_exento_art536 :
    ∀ (tb : CentavosUSD) (ads : List CentavosUSD),
      adicionalesAlcabalaTopeArt536 true tb ads = ⟨0⟩ := by
  intro tb ads
  rfl

theorem thm_cootad_b5_alcabala_adicionales_no_superan_basica_art536 :
    ∀ (fide : Bool) (tb : CentavosUSD) (ads : List CentavosUSD),
      (adicionalesAlcabalaTopeArt536 fide tb ads).valor ≤
      aplicarPuntosBase tb.valor topeSumaAdicionalesAlcabalaBpsArt536 := by
  intro fide tb ads
  unfold adicionalesAlcabalaTopeArt536
  cases fide with
  | true => simp
  | false => exact Nat.min_le_right _ _

theorem thm_cootad_b5_plusvalia_exenta_desde_20_anios_art559 :
    ∀ (u : CentavosUSD) (a : Anios),
      a.valor ≥ 20 →
      utilidadGravableTrasDeduccionAnualArt559 u a = ⟨0⟩ := by
  intro u a ha
  unfold utilidadGravableTrasDeduccionAnualArt559 limitePrescripcionCobroPlusvaliaAniosArt559
  simp [ha]

theorem thm_cootad_b5_cem_no_supera_avaluo_previo_art576 :
    ∀ (deb av : CentavosUSD),
      (topeResponsabilidadCEMArt576 deb av).valor ≤ av.valor := by
  intro deb av
  unfold topeResponsabilidadCEMArt576
  exact Nat.min_le_right _ _

theorem thm_cootad_b5_cem_no_supera_mitad_plusvalia_art593 :
    ∀ (mv deb : CentavosUSD),
      (topePlusvaliaCEMArt593 mv deb).valor ≤
      aplicarPuntosBase mv.valor topeMayorValorCEMBpsArt593 := by
  intro mv deb
  unfold topePlusvaliaCEMArt593
  exact Nat.min_le_right _ _

theorem thm_cootad_b5_asentamiento_zona_riesgo_siempre_prohibido_dg14 :
    ∀ (r : Bool), autorizacionAsentamientoRiesgoDG14 r = false := by
  intro r
  rfl

theorem thm_cootad_b5_ponderacion_dt8_suma_100_por_ciento :
    ∀ (n : NivelEquidadDT8),
      (ponderacionCriterioEquidadBpsDT8 n .poblacion).valor +
      (ponderacionCriterioEquidadBpsDT8 n .densidadPoblacional).valor +
      (ponderacionCriterioEquidadBpsDT8 n .necesidadesBasicasInsatisfechas).valor +
      (ponderacionCriterioEquidadBpsDT8 n .logrosNivelVida).valor +
      (ponderacionCriterioEquidadBpsDT8 n .esfuerzoFiscal).valor +
      (ponderacionCriterioEquidadBpsDT8 n .esfuerzoAdministrativo).valor +
      (ponderacionCriterioEquidadBpsDT8 n .cumplimientoMetas).valor = 10000 := by
  intro n
  cases n <;> rfl

theorem thm_cootad_b5_regla_prioritaria_gradual_no_decreciente_dt1_2 :
    ∀ (a : Nat),
      a ≥ 2026 →
      (pisoAsignacionPrioritariaBpsDT1_2 a).valor ≥ 6500 := by
  intro a ha
  unfold pisoAsignacionPrioritariaBpsDT1_2 pisoAsignacion2026BpsDT1_2 pisoAsignacion2027BpsDT1_2 pisoAsignacion2028PlusBpsDT1_2
  by_cases h26 : a = 2026
  · subst h26; decide
  · have h26b : (a == 2026) = false := beq_false_of_ne h26
    by_cases h27 : a = 2027
    · subst h27; decide
    · have h27b : (a == 2027) = false := beq_false_of_ne h27
      have h28 : a ≥ 2028 := by omega
      simp [h26b, h27b, h28]

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    baseExcesoParticionAlcabalaArt528 ⟨1500⟩ ⟨1000⟩ = ⟨500⟩ ∧
    devolucionAlcabalaPermitidaArt529 .nulidadAutoAdjudicacion = true ∧
    devolucionAlcabalaPermitidaArt529 .otraCausaReformaRescision = false ∧
    baseReformaAlcabalaArt529 ⟨1500⟩ ⟨1000⟩ = ⟨500⟩ ∧
    plazoRemisionAlcabalaHorasArt530 = ⟨48⟩ ∧
    multaRetardoAlcabalaMensualBpsArt530 = ⟨300⟩ ∧
    multaMensualPorRetardoRemisionAlcabalaArt530 ⟨47⟩ 1 ⟨10000⟩ = ⟨0⟩ ∧
    multaMensualPorRetardoRemisionAlcabalaArt530 ⟨48⟩ 1 ⟨10000⟩ = ⟨0⟩ ∧
    multaMensualPorRetardoRemisionAlcabalaArt530 ⟨49⟩ 1 ⟨10000⟩ = ⟨300⟩ ∧
    sujetoPasivoAlcabalaValidoArt531 false true = true ∧
    sujetoPasivoAlcabalaValidoArt531 true true = false ∧
    tasaProvisionalReclamoDiferenciaBpsArt532 = ⟨5000⟩ ∧
    tasaProvisionalCuentaEspecialBpsArt532 = ⟨2000⟩ ∧
    descuentoPermutaBaseBpsArt532 = ⟨3000⟩ ∧
    pisoUsoHabitacionAvalBpsArt532 = ⟨2500⟩ ∧
    baseImponibleAlcabalaArt532 ⟨900⟩ ⟨1000⟩ = ⟨1000⟩ ∧
    baseProvisionalReclamoAlcabalaArt532 ⟨1000⟩ ⟨1400⟩ false = ⟨1200⟩ ∧
    baseProvisionalReclamoAlcabalaArt532 ⟨1000⟩ ⟨1400⟩ true = ⟨1680⟩ ∧
    descuentoPermutaBaseAlcabalaArt532 ⟨1000⟩ = ⟨700⟩ ∧
    pisoBaseUsoHabitacionAlcabalaArt532 ⟨1000⟩ = ⟨250⟩ ∧
    maxAniosRebajaRepeticionArt533 = ⟨3⟩ ∧
    porcentajeImpuestoPermutaBpsArt533 = ⟨7500⟩ ∧
    rebajaBpsRepeticionAlcabalaArt533 ⟨0⟩ = ⟨0⟩ ∧
    rebajaBpsRepeticionAlcabalaArt533 ⟨1⟩ = ⟨4000⟩ ∧
    rebajaBpsRepeticionAlcabalaArt533 ⟨2⟩ = ⟨3000⟩ ∧
    rebajaBpsRepeticionAlcabalaArt533 ⟨3⟩ = ⟨2000⟩ ∧
    rebajaBpsRepeticionAlcabalaArt533 ⟨4⟩ = ⟨0⟩ ∧
    impuestoPermutaAlcabalaArt533 ⟨1000⟩ = ⟨750⟩ ∧
    umbralCapitalCooperativaSBUArt534 = ⟨10⟩ ∧
    exencionCooperativaExcedenteBpsArt534 = ⟨5000⟩ ∧
    exencionBpsAlcabalaArt534 true false ⟨0⟩ ⟨100⟩ = ⟨10000⟩ ∧
    exencionBpsAlcabalaArt534 false true ⟨1000⟩ ⟨100⟩ = ⟨10000⟩ ∧
    exencionBpsAlcabalaArt534 false true ⟨1001⟩ ⟨100⟩ = ⟨5000⟩ := by
  decide

example :
    tarifaAlcabalaBpsArt535 = ⟨100⟩ ∧
    impuestoAlcabalaBasicoArt535 ⟨10000⟩ = ⟨100⟩ ∧
    topeIndividualAdicionalAlcabalaBpsArt536 = ⟨5000⟩ ∧
    topeSumaAdicionalesAlcabalaBpsArt536 = ⟨10000⟩ ∧
    adicionalesAlcabalaTopeArt536 true ⟨1000⟩ [⟨500⟩] = ⟨0⟩ ∧
    adicionalesAlcabalaTopeArt536 false ⟨1000⟩ [⟨600⟩, ⟨600⟩] = ⟨1000⟩ ∧
    multaMinFormalAlcabalaBpsArt537 = ⟨2500⟩ ∧
    multaMaxFormalAlcabalaBpsArt537 = ⟨12500⟩ ∧
    multaNotarioRegistradorAlcabalaArt537 ⟨500⟩ ⟨2499⟩ = (⟨500⟩, false) ∧
    multaNotarioRegistradorAlcabalaArt537 ⟨500⟩ ⟨2500⟩ = (⟨500⟩, true) ∧
    multaNotarioRegistradorAlcabalaArt537 ⟨500⟩ ⟨12500⟩ = (⟨500⟩, true) ∧
    multaNotarioRegistradorAlcabalaArt537 ⟨500⟩ ⟨12501⟩ = (⟨500⟩, false) ∧
    obligacionImpuestoVehiculosArt538 true false = true ∧
    obligacionImpuestoVehiculosArt538 true true = false ∧
    exentoImpuestoVehiculoArt541 .bomberosVehiculoEspecial = true ∧
    exentoImpuestoVehiculoArt541 .vehiculoParticularComun = false ∧
    cantonCompetenteVehiculoArt542 1 1 = true ∧
    cantonCompetenteVehiculoArt542 1 2 = false ∧
    tasaEspectaculoGeneralBpsArt543 = ⟨1000⟩ ∧
    tasaEspectaculoDeportivoProfBpsArt543 = ⟨500⟩ ∧
    impuestoEspectaculosPublicosArt543 false ⟨10000⟩ = ⟨1000⟩ ∧
    impuestoEspectaculosPublicosArt543 true ⟨10000⟩ = ⟨500⟩ ∧
    exoneradoEspectaculoPublicoArt544 true false = true ∧
    exoneradoEspectaculoPublicoArt544 false false = false ∧
    sujetoPasivoPatenteArt547 true true = true ∧
    sujetoPasivoPatenteArt547 true false = false ∧
    plazoObtencionPatenteDiasArt548 = ⟨30⟩ ∧
    tarifaMinPatenteUSDArt548 = ⟨10⟩ ∧
    tarifaMaxPatenteUSDArt548 = ⟨25000⟩ ∧
    patenteEnPlazoYTarifaValidaArt548 ⟨30⟩ ⟨10⟩ = true ∧
    patenteEnPlazoYTarifaValidaArt548 ⟨31⟩ ⟨10⟩ = false ∧
    patenteEnPlazoYTarifaValidaArt548 ⟨30⟩ ⟨9⟩ = false ∧
    patenteEnPlazoYTarifaValidaArt548 ⟨30⟩ ⟨25000⟩ = true ∧
    patenteEnPlazoYTarifaValidaArt548 ⟨30⟩ ⟨25001⟩ = false := by
  decide

example :
    umbralDescensoUtilidadBpsArt549 = ⟨5000⟩ ∧
    aniosPromedioUtilidadArt549 = ⟨3⟩ ∧
    reduccionMaximaPatenteArt549 true ⟨0⟩ ⟨0⟩ ⟨900⟩ = ⟨450⟩ ∧
    reduccionMaximaPatenteArt549 false ⟨5000⟩ ⟨3⟩ ⟨900⟩ = ⟨0⟩ ∧
    reduccionMaximaPatenteArt549 false ⟨5001⟩ ⟨3⟩ ⟨900⟩ = ⟨300⟩ ∧
    reduccionMaximaPatenteArt549 false ⟨5001⟩ ⟨2⟩ ⟨900⟩ = ⟨0⟩ ∧
    exentoPatenteArtesanoArt550 true = true ∧
    exentoPatenteArtesanoArt550 false = false ∧
    tasaAnticipoPatenteSociedadesBpsArt551 = ⟨100⟩ ∧
    plazoTransferenciaAnticipoDiasArt551 = ⟨8⟩ ∧
    anticipoPatenteSociedadesArt551 ⟨10000⟩ = ⟨100⟩ ∧
    transferenciaAnticipoPatenteEnPlazoArt551 ⟨7⟩ = true ∧
    transferenciaAnticipoPatenteEnPlazoArt551 ⟨8⟩ = true ∧
    transferenciaAnticipoPatenteEnPlazoArt551 ⟨9⟩ = false ∧
    maxPlazoObligacionDeducibleAniosArt553 = ⟨1⟩ ∧
    baseImponibleActivosTotalesArt553 ⟨1000⟩ ⟨200⟩ ⟨100⟩ ⟨1⟩ true = ⟨700⟩ ∧
    baseImponibleActivosTotalesArt553 ⟨1000⟩ ⟨200⟩ ⟨100⟩ ⟨2⟩ true = ⟨900⟩ ∧
    exentoActivosTotalesArt554 .cooperativaAhorroYCredito = true ∧
    exentoActivosTotalesArt554 .actividadComercialGeneral = false ∧
    plazoPagoPostImpuestoRentaDiasArt555 = ⟨30⟩ ∧
    pagoActivosTotalesEnPlazoArt555 ⟨29⟩ = true ∧
    pagoActivosTotalesEnPlazoArt555 ⟨30⟩ = true ∧
    pagoActivosTotalesEnPlazoArt555 ⟨31⟩ = false ∧
    tasaPlusvaliaUrbanaBpsArt556 = ⟨1000⟩ ∧
    impuestoUtilidadPlusvaliaUrbanaArt556 ⟨10000⟩ = ⟨1000⟩ ∧
    utilidadNetaConMejorasYConcesionArt557 ⟨5000⟩ ⟨500⟩ ⟨500⟩ = ⟨4000⟩ ∧
    derechoRepeticionCompradorPlusvaliaArt558 true false = true ∧
    derechoRepeticionCompradorPlusvaliaArt558 true true = false ∧
    deduccionAnualPlusvaliaBpsArt559 = ⟨500⟩ ∧
    limitePrescripcionCobroPlusvaliaAniosArt559 = ⟨20⟩ ∧
    utilidadGravableTrasDeduccionAnualArt559 ⟨10000⟩ ⟨19⟩ = ⟨500⟩ ∧
    utilidadGravableTrasDeduccionAnualArt559 ⟨10000⟩ ⟨20⟩ = ⟨0⟩ ∧
    multaMinNotarioPlusvaliaBpsArt560 = ⟨2500⟩ ∧
    multaMaxNotarioPlusvaliaBpsArt560 = ⟨12500⟩ ∧
    multaNotarioPlusvaliaArt560 ⟨300⟩ ⟨2499⟩ = (⟨300⟩, false) ∧
    multaNotarioPlusvaliaArt560 ⟨300⟩ ⟨2500⟩ = (⟨300⟩, true) ∧
    multaNotarioPlusvaliaArt560 ⟨300⟩ ⟨12500⟩ = (⟨300⟩, true) ∧
    multaNotarioPlusvaliaArt560 ⟨300⟩ ⟨12501⟩ = (⟨300⟩, false) := by
  decide

example :
    tasaServicioPublicoValidaArt566 false ⟨100⟩ ⟨100⟩ false = true ∧
    tasaServicioPublicoValidaArt566 true ⟨100⟩ ⟨100⟩ false = false ∧
    obligadoTasaServicioOEspacioPublicoArt567 true false = true ∧
    obligadoTasaServicioOEspacioPublicoArt567 false false = false ∧
    plazoEmisionCEMMesesArt569 = ⟨12⟩ ∧
    emisionCEMEnPlazoArt569 ⟨11⟩ = true ∧
    emisionCEMEnPlazoArt569 ⟨12⟩ = true ∧
    emisionCEMEnPlazoArt569 ⟨13⟩ = false ∧
    exentoCEMPorAporteComunitarioArt570 true = true ∧
    exentoCEMPorAporteComunitarioArt570 false = false ∧
    predioBeneficiadoCEMArt573 true false = true ∧
    predioBeneficiadoCEMArt573 false false = false ∧
    exencionCEMConIniciativaAlcaldeArt575 true true = true ∧
    exencionCEMConIniciativaAlcaldeArt575 false true = false ∧
    topeResponsabilidadCEMArt576 ⟨1500⟩ ⟨1000⟩ = ⟨1000⟩ ∧
    esObraGeneradoraCEMArt577 .alcantarillado = true ∧
    proporcionFrentePavimentoBpsArt579 = ⟨4000⟩ ∧
    proporcionAvaluoPavimentoBpsArt579 = ⟨6000⟩ ∧
    umbralExencionPavimentoRuralM2Art579 = 10000 ∧
    distribucionPavimentoUrbanoCEMArt579 ⟨10000⟩ = (⟨4000⟩, ⟨6000⟩) ∧
    exentoPavimentoRuralCEMArt579 9999 = true ∧
    exentoPavimentoRuralCEMArt579 10000 = false ∧
    proporcionFrenteRepavimentacionBpsArt580 = ⟨4000⟩ ∧
    proporcionAvaluoRepavimentacionBpsArt580 = ⟨6000⟩ ∧
    distribucionRepavimentacionCEMArt580 ⟨10000⟩ = (⟨4000⟩, ⟨6000⟩) ∧
    reembolsoAcerasCEMArt581 ⟨500⟩ true = ⟨500⟩ ∧
    reembolsoAcerasCEMArt581 ⟨500⟩ false = ⟨0⟩ ∧
    cobroCercasCEMArt582 ⟨500⟩ ⟨50⟩ true = ⟨550⟩ ∧
    reglaAlcantarilladoCEMArt583 true true false = true ∧
    montoNetoAguaPotableCEMArt584 ⟨1000⟩ ⟨200⟩ false = ⟨800⟩ ∧
    procedeCEMExtraterritorialArt587 true true false = true ∧
    procedeCEMExtraterritorialArt587 true false false = false := by
  decide

example :
    topeGastosTecnicosCEMBpsArt588 = ⟨2000⟩ ∧
    costosAdministrativosCEMValidosArt588 ⟨2000⟩ ⟨10000⟩ = true ∧
    costosAdministrativosCEMValidosArt588 ⟨2001⟩ ⟨10000⟩ = false ∧
    costoExcluidoCEMArt589 true = true ∧
    divisionDeudaCEMValidaArt590 true = true ∧
    cobroFraccionadoCEMValidoArt592 true = true ∧
    plazoDeterminacionCEMMesesArt592_1 = ⟨12⟩ ∧
    determinacionCEMEnPlazo12MesesArt592_1 ⟨12⟩ = (true, false) ∧
    determinacionCEMEnPlazo12MesesArt592_1 ⟨13⟩ = (false, false) ∧
    topeMayorValorCEMBpsArt593 = ⟨5000⟩ ∧
    topePlusvaliaCEMArt593 ⟨10000⟩ ⟨6000⟩ = ⟨5000⟩ ∧
    minAniosSinEdificarOUrbanizarArt594 = ⟨5⟩ ∧
    plazoEdificarOUrbanizarTrasNotifAniosArt594 = ⟨3⟩ ∧
    superficieMinSinUrbanizarM2Art594 = 10000 ∧
    plazoReconstruirEdificacionDeterioradaAniosArt594 = ⟨6⟩ ∧
    procedeExpropiacionViviendaSocialArt594 .predioUrbanoSinEdificar ⟨4⟩ ⟨4⟩ 0 false = false ∧
    procedeExpropiacionViviendaSocialArt594 .predioUrbanoSinEdificar ⟨5⟩ ⟨3⟩ 0 false = false ∧
    procedeExpropiacionViviendaSocialArt594 .predioUrbanoSinEdificar ⟨5⟩ ⟨4⟩ 0 false = true ∧
    procedeExpropiacionViviendaSocialArt594 .predioSinUrbanizarDiezMilM2 ⟨5⟩ ⟨4⟩ 9999 false = false ∧
    procedeExpropiacionViviendaSocialArt594 .predioSinUrbanizarDiezMilM2 ⟨5⟩ ⟨4⟩ 10000 false = true ∧
    procedeExpropiacionViviendaSocialArt594 .edificacionDeterioradaNoPatrimonial ⟨0⟩ ⟨6⟩ 0 false = false ∧
    procedeExpropiacionViviendaSocialArt594 .edificacionDeterioradaNoPatrimonial ⟨0⟩ ⟨7⟩ 0 false = true ∧
    maxPlazoPagoTitulosAniosArt596 = ⟨25⟩ ∧
    plazoInalienabilidadAdjudicadoAniosArt596 = ⟨10⟩ ∧
    plazoPagoExpropiacionEspecialArt596 ⟨25⟩ false = true ∧
    plazoPagoExpropiacionEspecialArt596 ⟨26⟩ false = false ∧
    puedeEnajenarLoteAdjudicadoArt596 ⟨9⟩ false = false ∧
    puedeEnajenarLoteAdjudicadoArt596 ⟨10⟩ false = true ∧
    integracionParitariaConsejoProteccionArt598 4 4 = true ∧
    integracionParitariaConsejoProteccionArt598 4 3 = false := by
  decide

example :
    convenioDescentralizacionIrreversibleDG1 true = true ∧
    porcentajeRentaGuayasManabiDG2 true 2010 = ⟨600⟩ ∧
    porcentajeRentaGuayasManabiDG2 true 2011 = ⟨0⟩ ∧
    porcentajeRentaGuayasManabiDG2 false 2010 = ⟨200⟩ ∧
    porcentajeRentaGuayasManabiDG2 false 2011 = ⟨200⟩ ∧
    porcentajeRentaGuayasManabiDG2 false 2012 = ⟨200⟩ ∧
    porcentajeRentaGuayasManabiDG2 false 2013 = ⟨0⟩ ∧
    transfiereInmuebleParroquialDG5 true true = true ∧
    diferimientoDiaHabilDG6 true = true ∧
    plazoExtincionPatronatosAniosDG8 = ⟨1⟩ ∧
    extincionPatronatosEnPlazoDG8 ⟨1⟩ true = true ∧
    extincionPatronatosEnPlazoDG8 ⟨2⟩ true = false ∧
    reformaCOOTADValidaDG9 .leyOrganica true = true ∧
    reformaCOOTADValidaDG9 .leyOrdinaria true = false ∧
    validezJuicioPrescripcionInmuebleDG10 true = true ∧
    validezJuicioPrescripcionInmuebleDG10 false = false ∧
    desmembracionTerritorialValidaDG11 false = true ∧
    desmembracionTerritorialValidaDG11 true = false ∧
    maxPlazoConvenioDeporteAniosDG13 = ⟨10⟩ ∧
    plazoConvenioDeporteBarrialValidoDG13 ⟨10⟩ true = true ∧
    plazoConvenioDeporteBarrialValidoDG13 ⟨11⟩ true = false ∧
    autorizacionAsentamientoRiesgoDG14 true = false ∧
    normaConstructivaLocalValidaDG15 true false = true ∧
    normaConstructivaLocalValidaDG15 true true = false ∧
    mesCodificacionNormativaDG16 = 1 ∧
    codificacionNormativaEnPlazoDG16 1 true = true ∧
    codificacionNormativaEnPlazoDG16 2 true = false ∧
    topeNotaCreditoAfectacionBpsDG17 = ⟨5000⟩ ∧
    topeNotaCreditoAfectacionObraDG17 ⟨10000⟩ ⟨8000⟩ ⟨6000⟩ = ⟨2000⟩ := by
  decide

example :
    maxPlazoCompetenciasAdicionalesAniosDT1 = ⟨8⟩ ∧
    transferenciaCompetenciasEnPlazoDT1 ⟨8⟩ = true ∧
    transferenciaCompetenciasEnPlazoDT1 ⟨9⟩ = false ∧
    maxPlazoConformacionRegionesAniosDT3 = ⟨20⟩ ∧
    conformacionRegionEnPlazoDT3 ⟨20⟩ = true ∧
    conformacionRegionEnPlazoDT3 ⟨21⟩ = false ∧
    duracionIncentivoRegionTempranaAniosDT4 = ⟨10⟩ ∧
    aplicaIncentivoRegionTempranaDT4 ⟨19⟩ ⟨10⟩ = true ∧
    aplicaIncentivoRegionTempranaDT4 ⟨20⟩ ⟨10⟩ = false ∧
    aplicaIncentivoRegionTempranaDT4 ⟨19⟩ ⟨11⟩ = false ∧
    creacionProvinciaPermitidaDT6 true = false ∧
    creacionProvinciaPermitidaDT6 false = true ∧
    anioInicioModeloEquidadDT7 = 2011 ∧
    aplicaModeloEquidadAnioDT7 2010 = false ∧
    aplicaModeloEquidadAnioDT7 2011 = true ∧
    plazoTablaPonderacionAniosDT8 = ⟨2⟩ ∧
    tablaPonderacionVigenteDT8 ⟨2⟩ = true ∧
    tablaPonderacionVigenteDT8 ⟨3⟩ = false ∧
    plazoCuentasTerritorialesAniosDT9 = ⟨2⟩ ∧
    plazoCuentasTerritorialesPIB_DT9 ⟨2⟩ = true ∧
    plazoCuentasTerritorialesPIB_DT9 ⟨3⟩ = false ∧
    ponderacionPoblacionRuralBpsDT10 = ⟨12000⟩ ∧
    ponderacionPoblacionFronterizaBpsDT10 = ⟨15000⟩ ∧
    ponderacionPoblacionalAfirmativaBpsDT10 false false = ⟨10000⟩ ∧
    ponderacionPoblacionalAfirmativaBpsDT10 true false = ⟨12000⟩ ∧
    ponderacionPoblacionalAfirmativaBpsDT10 false true = ⟨15000⟩ ∧
    plazoEsfuerzoFiscalTransitorioAniosDT11 = ⟨2⟩ ∧
    plazoFormulaEsfuerzoFiscalDT11 ⟨2⟩ = true ∧
    plazoFormulaEsfuerzoFiscalDT11 ⟨3⟩ = false ∧
    plazoMetodologiaMetasAniosDT12 = ⟨1⟩ ∧
    indiceCumplimientoMetasBpsDT12 ⟨800⟩ ⟨1000⟩ ⟨1⟩ = (8000, true) ∧
    indiceCumplimientoMetasBpsDT12 ⟨800⟩ ⟨1000⟩ ⟨2⟩ = (8000, false) := by
  decide

example :
    ponderacionCalidadVidaBpsDT13 = ⟨500⟩ ∧
    plazoMetodologiaNBIMesesDT13 = ⟨6⟩ ∧
    plazoRevisionCalidadVidaAniosDT13 = ⟨2⟩ ∧
    ponderacionTransitoriaCalidadVidaDT13 ⟨6⟩ ⟨2⟩ = (⟨500⟩, true) ∧
    ponderacionTransitoriaCalidadVidaDT13 ⟨7⟩ ⟨2⟩ = (⟨500⟩, false) ∧
    ponderacionTransitoriaCalidadVidaDT13 ⟨6⟩ ⟨3⟩ = (⟨500⟩, false) ∧
    mantieneRentasAmazonicasYIncelDT15 ⟨1000⟩ ⟨1000⟩ = true ∧
    mantieneRentasAmazonicasYIncelDT15 ⟨999⟩ ⟨1000⟩ = false ∧
    administraImpuestosRegionalesSRIDT16 true true = false ∧
    administraImpuestosRegionalesSRIDT16 true false = true ∧
    plazoEleccionCNCDiasDT17 = ⟨60⟩ ∧
    plazoInstalacionCNCDiasDT17 = ⟨30⟩ ∧
    plazosInstalacionCNC_DT17 ⟨60⟩ ⟨30⟩ = true ∧
    plazosInstalacionCNC_DT17 ⟨61⟩ ⟨30⟩ = false ∧
    plazosInstalacionCNC_DT17 ⟨60⟩ ⟨31⟩ = false ∧
    autoridadLicenciaAmbientalGAD_DT20 true = true ∧
    costosLegalizacionTierrasAncestralesEstadoDT23 true = true ∧
    plazoOrdenanzasReformaMesesDT31 = ⟨6⟩ ∧
    publicacionOrdenanzasReformaEnPlazoDT31 ⟨6⟩ true = true ∧
    publicacionOrdenanzasReformaEnPlazoDT31 ⟨7⟩ true = false ∧
    pisoAsignacion2026BpsDT1_2 = ⟨6500⟩ ∧
    pisoAsignacion2027BpsDT1_2 = ⟨6800⟩ ∧
    pisoAsignacion2028PlusBpsDT1_2 = ⟨7000⟩ ∧
    pisoAsignacionPrioritariaBpsDT1_2 2025 = ⟨0⟩ ∧
    pisoAsignacionPrioritariaBpsDT1_2 2026 = ⟨6500⟩ ∧
    pisoAsignacionPrioritariaBpsDT1_2 2027 = ⟨6800⟩ ∧
    pisoAsignacionPrioritariaBpsDT1_2 2028 = ⟨7000⟩ ∧
    plazoLineamientosAnexoDiasDT2_2 = ⟨90⟩ ∧
    lineamientosAnexoEnPlazoDT2_2 ⟨90⟩ = true ∧
    lineamientosAnexoEnPlazoDT2_2 ⟨91⟩ = false ∧
    aplicaExcepcionProrrogaPresupuestaria2027_DT3_2 2027 true = true ∧
    aplicaExcepcionProrrogaPresupuestaria2027_DT3_2 2026 true = false ∧
    aplicaExcepcionProrrogaPresupuestaria2027_DT3_2 2028 true = false := by
  decide

end LeyesEc.Fase7B.NivelA.COOTAD.Bloque05
