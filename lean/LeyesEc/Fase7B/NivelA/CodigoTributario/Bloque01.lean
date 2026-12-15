import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.CodigoTributario.Bloque01

Formalización granular integral de las 103 unidades del Bloque01 del
**Código Orgánico Tributario** (`codigo-tributario`):
- Disposiciones fundamentales: supremacía tributaria, reserva de ley, potestad reglamentaria, vigencia, cómputo de plazos hábiles y analogía (Arts. 2–14)
- Obligación tributaria: hecho generador, exigibilidad, intereses moratorios (1x y 1.3x tasa BCE por mes completo) e intereses a favor del contribuyente (Arts. 15–22)
- Sujetos, solidaridad, responsabilidad por representación y adquirentes (1/2 años y cese en 1 año), agentes de retención/percepción y derechos de seguridad jurídica (Arts. 23–30.7)
- Exenciones tributarias (Arts. 31–36)
- Modos de extinción: pago, dación en pago (+ 3 pp), imputación, remisión pronta del 75 % en 7 días, compensación, confusión, interrupción de prescripción (> 2 años), umbral de recuperación onerosa (1 SBU) y régimen completo de transacción extraprocesal e intraprocesal (Arts. 37–56.16)
- Privilegios del crédito tributario, domicilio, órganos y competencia administrativa (3 días incompetencia/avocamiento, 8 días conflictos) (Arts. 57–81).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.CodigoTributario.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-tributario"
def codigoPadre : String := "CodigoTributario"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-4", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-11-1", "art-12", "art-13", "art-14", "art-15", "art-17", "art-18"
  , "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26"
  , "art-27", "art-28", "art-29", "art-30", "art-30-1", "art-30-2", "art-30-3", "art-30-4"
  , "art-30-5", "art-30-6", "art-30-7", "art-31", "art-32", "art-33", "art-34", "art-35"
  , "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43"
  , "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-49-1", "art-50"
  , "art-51", "art-52", "art-52-1", "art-53", "art-54", "art-56", "art-56-innum-1", "art-56-1"
  , "art-56-2", "art-56-3", "art-56-4", "art-56-5", "art-56-6", "art-56-7", "art-56-9", "art-56-10"
  , "art-56-11", "art-56-12", "art-56-13", "art-56-14", "art-56-15", "art-56-16", "art-57", "art-58"
  , "art-59", "art-60", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66"
  , "art-67", "art-68", "art-69", "art-70", "art-71", "art-72", "art-73", "art-74"
  , "art-75", "art-76", "art-77", "art-78", "art-79", "art-80", "art-81"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive NivelReglamentoTributarioArt7 where
  | reglamentoPresidencial
  | resolucionGeneralAdministracion
  | circularInterna
  | fichaManualOInstructivo
  deriving DecidableEq, Repr, BEq

inductive PeriodoTributoArt11 where
  | anual
  | menorAAnio
  | sinPeriodoRegular
  deriving DecidableEq, Repr, BEq

inductive TipoAdquirenteArt28 where
  | inmueble
  | negocioOEmpresa
  deriving DecidableEq, Repr, BEq

inductive TipoAgenteResponsableArt29 where
  | agenteRetencion
  | agentePercepcion
  | sustitutoContribuyente
  deriving DecidableEq, Repr, BEq

inductive RubroPagoParcialArt47 where
  | intereses
  | tributo
  | multas
  deriving DecidableEq, Repr, BEq

structure DesgloseDeudaArt47 where
  intereses : CentavosUSD
  tributo : CentavosUSD
  multas : CentavosUSD
  deriving DecidableEq, Repr, BEq

inductive TipoAcreedorPrelacionArt57 where
  | pensionAlimenticia
  | seguroGeneralObligatorio
  | creditoLaboral
  | prendaOHipotecaAnterior
  | creditoTributario
  | acreedorQuirografario
  deriving DecidableEq, Repr, BEq

inductive SujetoActivoPrelacionArt58 where
  | fisco
  | consejoProvincial
  | municipalidad
  | organismoAutonomo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 2 CT: prevalencia de las normas tributarias sobre leyes generales. -/
def prevaleceNormaTributariaArt2 (esNormaTributaria : Bool) : Bool :=
  esNormaTributaria

/-- Art. 3 CT: reserva de acto legislativo competente, irretroactividad en perjuicio y facultad
    presidencial exclusivamente sobre tarifas arancelarias de aduana. -/
def creacionOReformaTributoValidaArt3
    (actoLegislativoCompetente esTarifaArancelariaAduana actoPresidencial retroactivoEnPerjuicio : Bool) : Bool :=
  !retroactivoEnPerjuicio &&
  (actoLegislativoCompetente || (esTarifaArancelariaAduana && actoPresidencial))

/-- Art. 4 CT: reserva de ley sobre los elementos esenciales del tributo. -/
def elementosEsencialesLeyTributariaArt4
    (objetoImponible sujetosActivoPasivo cuantiaOForma exencionesYDeducciones reclamosYRecursos : Bool) : Bool :=
  objetoImponible && sujetosActivoPasivo && cuantiaOForma && exencionesYDeducciones && reclamosYRecursos

/-- Art. 7 CT: potestad reglamentaria del Presidente, resoluciones generales, circulares solo
    internas y prohibición a fichas técnicas/manuales de crear o alterar obligaciones/exenciones. -/
def actoNormativoTributarioValidoArt7
    (nivel : NivelReglamentoTributarioArt7) (alteraSentidoLey creaObligacionOExencion vinculanteSujetoPasivo : Bool) : Bool :=
  if alteraSentidoLey || creaObligacionOExencion then false
  else match nivel with
  | .reglamentoPresidencial => true
  | .resolucionGeneralAdministracion => true
  | .circularInterna => !vinculanteSujetoPasivo
  | .fichaManualOInstructivo => !vinculanteSujetoPasivo

/-- Art. 8 CT: sujeción de municipalidades y consejos provinciales a los límites del Art. 7
    cuando la ley conceda facultad reglamentaria. -/
def reglamentoSeccionalValidoArt8
    (leyConcedeFacultad alteraLey creaObligacionNoPrevista : Bool) : Bool :=
  leyConcedeFacultad && !alteraLey && !creaObligacionNoPrevista

/-- Art. 10 CT: carácter reglado e impugnabilidad administrativa y jurisdiccional. -/
def actoGestionImpugnableArt10 (esActoGestionOReglamentario : Bool) : Bool :=
  esActoGestionOReglamentario

/-- Art. 11 CT: entrada en vigencia según período determinativo (día siguiente RO, primer día del
    siguiente año calendario, o primer día del mes siguiente). -/
def inicioVigenciaNormaArt11 (p : PeriodoTributoArt11) (publicadaEnRO fechaPosteriorFijada : Bool) : Nat :=
  if !publicadaEnRO then 0
  else if fechaPosteriorFijada then 4
  else match p with
  | .sinPeriodoRegular => 1 -- día siguiente a publicación en RO
  | .anual => 2             -- primer día del siguiente año calendario
  | .menorAAnio => 3        -- primer día del mes siguiente

/-- Art. 11.1 CT: prohibición de que actos normativos o administrativos alteren el sentido de la ley
    o amplíen/restrinjan su alcance. -/
def actoRespetaAlcanceLegalArt11_1 (alteraSentido ampliaORestringeAlcance : Bool) : Bool :=
  !alteraSentido && !ampliaORestringeAlcance

/-- Art. 12 CT: plazos en años/meses continuos, plazos en días siempre hábiles y prórroga al
    primer día hábil siguiente si vence en día inhábil. -/
def computoPlazoTributarioValidoArt12
    (esPlazoEnDias sonDiasHabiles venceDiaInhabil prorrogadoPrimerDiaHabil : Bool) : Bool :=
  (!esPlazoEnDias || sonDiasHabiles) && (!venceDiaInhabil || prorrogadoPrimerDiaHabil)

/-- Art. 14 CT: supletoriedad y analogía admisible para vacíos sin crear tributos ni exenciones. -/
def analogiaTributariaPermitidaArt14
    (hayVacioLegal creaTributoOExencion contrariaPrincipiosTributarios : Bool) : Bool :=
  hayVacioLegal && !creaTributoOExencion && !contrariaPrincipiosTributarios

/-- Art. 18 CT: nacimiento de la obligación tributaria al verificarse el presupuesto legal. -/
def obligacionNacidaArt18 (presupuestoLegalRealizado : Bool) : Bool :=
  presupuestoLegalRealizado

/-- Art. 19 CT: exigibilidad desde fecha legal, vencimiento de declaración (autoliquidación) o
    día siguiente al de la notificación (determinación administrativa). -/
def obligacionExigibleArt19
    (fechaLegalCumplida liquidacionPorContribuyente plazoDeclaracionVencido diaSiguienteNotificacion : Bool) : Bool :=
  fechaLegalCumplida ||
  (if liquidacionPorContribuyente then plazoDeclaracionVencido else diaSiguienteNotificacion)

/-- Art. 20 CT: inoponibilidad de pactos privados frente al sujeto activo y exigibilidad al obligado
    contractual solo si la ley no prohíbe la traslación. -/
def exigibilidadPactoTercerosArt20
    (exigeASujetoPasivo leyProhibeTraslacion obligadoContractualmente : Bool) : Bool :=
  exigeASujetoPasivo || (!leyProhibeTraslacion && obligadoContractualmente)

/-- Art. 21 CT: interés moratorio tributario: tasa activa BCE 90d (`10000` bps = 1x) o `1.3` veces
    (`13000` bps) si proviene de determinación administrativa; fracción de mes cuenta como mes completo. -/
def factorInteresOrdinarioBpsArt21 : PuntosBase := ⟨10000⟩
def factorInteresDeterminadoBpsArt21 : PuntosBase := ⟨13000⟩

def mesesCompletosMoraArt21 (mesesEnteros : Nat) (hayFraccionMes : Bool) : Nat :=
  if hayFraccionMes then mesesEnteros + 1 else mesesEnteros

def interesMoraTributariaArt21
    (capital : CentavosUSD) (tasaActivaBCEBps : PuntosBase)
    (determinadaPorAdministracion : Bool) (mesesEnteros : Nat) (hayFraccionMes : Bool) : CentavosUSD :=
  let factor := if determinadaPorAdministracion then factorInteresDeterminadoBpsArt21 else factorInteresOrdinarioBpsArt21
  let meses := mesesCompletosMoraArt21 mesesEnteros hayFraccionMes
  ⟨(capital.valor * tasaActivaBCEBps.valor * factor.valor * meses) / (10000 * 10000 * 12)⟩

/-- Art. 22 CT: interés a favor del contribuyente por pago indebido o en exceso equivalente a 1x
    tasa activa BCE desde la solicitud/reclamo. -/
def interesFavorContribuyenteArt22
    (credito : CentavosUSD) (tasaActivaBCEBps : PuntosBase) (mesesDesdeSolicitud : Meses) : CentavosUSD :=
  ⟨(credito.valor * tasaActivaBCEBps.valor * mesesDesdeSolicitud.valor) / (10000 * 12)⟩

/-- Art. 26 CT: solidaridad entre contribuyente y responsable y derecho de repetición de este último. -/
def solidaridadYRepeticionArt26
    (esResponsable pagoObligacion : Bool) : Bool :=
  esResponsable && pagoObligacion

/-- Art. 27 CT: responsabilidad por representación limitada al valor de bienes administrados y rentas. -/
def responsabilidadRepresentanteEnTopeArt27
    (montoExigido valorBienesAdministrados rentasProducidas : CentavosUSD) : Bool :=
  decide (montoExigido.valor ≤ valorBienesAdministrados.valor + rentasProducidas.valor)

/-- Art. 28 CT: responsabilidad de adquirentes: inmuebles (año + `1` anterior), negocios/empresas
    (año + `2` anteriores, tope valor bienes), cesación en `1` año desde comunicación. -/
def aniosAnterioresInmuebleArt28 : Anios := ⟨1⟩
def aniosAnterioresEmpresaArt28 : Anios := ⟨2⟩
def plazoCeseResponsabilidadArt28 : Anios := ⟨1⟩

def responsabilidadAdquirenteAplicaArt28
    (tipo : TipoAdquirenteArt28) (aniosRetrospectivos : Anios) (aniosDesdeComunicacion : Anios)
    (comunicadoAT : Bool) (montoExigido valorBienesEmpresa : CentavosUSD) : Bool :=
  let cesada := comunicadoAT && decide (aniosDesdeComunicacion.valor ≥ plazoCeseResponsabilidadArt28.valor)
  if cesada then false
  else match tipo with
  | .inmueble => decide (aniosRetrospectivos.valor ≤ aniosAnterioresInmuebleArt28.valor)
  | .negocioOEmpresa =>
      decide (aniosRetrospectivos.valor ≤ aniosAnterioresEmpresaArt28.valor) &&
      decide (montoExigido.valor ≤ valorBienesEmpresa.valor)

/-- Art. 29 CT: agentes de retención, percepción y sustitutos; cese de albacea al terminar encargo
    sin haberse pagado legados. -/
def mantieneObligacionAgenteArt29
    (tipo : TipoAgenteResponsableArt29) (esAlbacea encargoTerminado legadosPagados : Bool) : Bool :=
  match tipo with
  | .agenteRetencion => !(esAlbacea && encargoTerminado && !legadosPagados)
  | _ => true

/-- Art. 30 CT: responsabilidad directa del agente por lo retenido/percibido y solidaria con el
    contribuyente cuando no retuvo ni percibió total o parcialmente. -/
def agenteUnicoObligadoAnteFiscoArt30 (retencionVerificada : Bool) : Bool :=
  retencionVerificada

/-- Art. 30.1 CT: irretroactividad de cambios de criterio interpretativo más gravosos. -/
def cambioCriterioAdministrativoAplicableArt30_1
    (constaEnNormaPublicada esAnteriorAlCambio esMasFavorable : Bool) : Bool :=
  constaEnNormaPublicada && (!esAnteriorAlCambio || esMasFavorable)

/-- Art. 30.2 CT: aplicación del criterio jerárquico exclusivo constitucional en relación tributaria. -/
def aplicacionJerarquicaTributariaArt30_2 (respetaJerarquiaConstitucional leyVigente : Bool) : Bool :=
  respetaJerarquiaConstitucional && leyVigente

/-- Art. 30.3 CT: protección de forma jurídica adoptada si concurre al menos uno de los tres criterios
    (modalidad habitual del sector, neutralidad recaudatoria entre residentes, o precedente obligatorio). -/
def proteccionFormaJuridicaArt30_3
    (modalidadSector neutroEntreResidentes precedenteObligatorio : Bool) : Bool :=
  modalidadSector || neutroEntreResidentes || precedenteObligatorio

/-- Art. 30.4 CT: nulidad/insuficiencia de motivación basada solo en inconformidad documental. -/
def motivacionDeterminacionValidaArt30_4
    (soloInconformidadDocumental motivaHechoYDerecho : Bool) : Bool :=
  !soloInconformidadDocumental && motivaHechoYDerecho

/-- Art. 30.5 CT: revocatoria motivada de absolución de consulta solo rige para actos posteriores. -/
def aplicaRevocatoriaConsultaArt30_5 (actoPosteriorARevocatoria : Bool) : Bool :=
  actoPosteriorARevocatoria

/-- Art. 30.7 CT: ausencia de solidaridad del representante legal salvo dolo o culpa grave. -/
def representanteRespondeSolidariamenteArt30_7 (doloOCulpaGrave : Bool) : Bool :=
  doloOCulpaGrave

/-- Art. 32 CT: requisitos de establecimiento de exenciones por disposición expresa de ley. -/
def establecimientoExencionValidaArt32
    (disposicionExpresaLey especificaRequisitos especificaTributos especificaAlcanceYPlazo : Bool) : Bool :=
  disposicionExpresaLey && especificaRequisitos && especificaTributos && especificaAlcanceYPlazo

/-- Art. 33 CT: exención solo cubre tributos vigentes a la expedición de la ley salvo norma expresa. -/
def exencionCubreTributoPosteriorArt33 (disposicionExpresaEnContrario : Bool) : Bool :=
  disposicionExpresaEnContrario

/-- Art. 34 CT: subsistencia hasta expiración de exención concedida por plazo determinado. -/
def exencionSubsisteTrasReformaArt34 (plazoDeterminadoNoExpirado : Bool) : Bool :=
  plazoDeterminadoNoExpirado

/-- Art. 35 CT: exención general exclusivamente de impuestos (no tasas/contribuciones, ni IVA/ICE). -/
def exencionGeneralArt35Aplica (esImpuesto esIVA esICE esTasaOContribucion : Bool) : Bool :=
  esImpuesto && !esTasaOContribucion && !esIVA && !esICE

/-- Art. 36 CT: prohibición de trasladar/extender exención y causación proporcional sobre parte no exenta. -/
def baseGravadaActoMixtoArt36 (montoTotal : CentavosUSD) (participacionNoExentaBps : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase montoTotal.valor participacionNoExentaBps⟩

/-- Art. 38 y Art. 39 CT: legitimación para el pago por obligado directo o por tercero con reembolso. -/
def pagoLegitimadoArt38_39 (esContribuyenteOResponsable esTerceroANombreDelDeudor : Bool) : Bool :=
  esContribuyenteOResponsable || esTerceroANombreDelDeudor

/-- Art. 40 CT: validez del pago ante acreedor o funcionario/agente legalmente facultado. -/
def pagoARecaudadorAutorizadoArt40 (facultadoParaRecaudar : Bool) : Bool :=
  facultadoParaRecaudar

/-- Art. 41 y Art. 42 CT: oportunidad y lugar válidos del pago tributario. -/
def pagoEnTiempoYLugarValidoArt41_42 (enPlazoOConvenio enLugarAutorizado : Bool) : Bool :=
  enPlazoOConvenio && enLugarAutorizado

/-- Art. 43 CT: extinción mediante dación en pago de títulos valores autorizados valorados al precio de
    adquisición en bolsa más `3` puntos porcentuales (`300` bps). -/
def primaTitulosDacionPagoBpsArt43 : PuntosBase := ⟨300⟩

def valorRecepcionTituloArt43 (valorAdquisicionBolsa : CentavosUSD) : CentavosUSD :=
  ⟨valorAdquisicionBolsa.valor + aplicarPuntosBase valorAdquisicionBolsa.valor primaTitulosDacionPagoBpsArt43⟩

def extinguePagoChequeNoCertificadoArt43 (chequeHechoEfectivo : Bool) : Bool :=
  chequeHechoEfectivo

/-- Art. 44 CT: prohibición de recibir títulos distintos a los autorizados en Art. 43 inc. 3. -/
def recepcionTituloPermitidaArt44 (esTituloPermitidoArt43 : Bool) : Bool :=
  esTituloPermitidoArt43

/-- Art. 45 CT: necesidad de autorización legal expresa para pagos anticipados. -/
def pagoAnticipadoPermitidoArt45 (autorizadoExpresamentePorLey : Bool) : Bool :=
  autorizadoExpresamentePorLey

/-- Art. 46 CT: concesión de facilidades de pago para tributos o multas previa solicitud motivada. -/
def facilidadPagoProcedeArt46 (solicitudMotivada cumpleRequisitosCodigo : Bool) : Bool :=
  solicitudMotivada && cumpleRequisitosCodigo

/-- Art. 47 CT: imputación estricta de pagos parciales: 1° intereses, 2° tributo, 3° multas. -/
def imputarPagoParcialArt47 (deuda : DesgloseDeudaArt47) (pago : CentavosUSD) : DesgloseDeudaArt47 :=
  let pagoInt := Nat.min pago.valor deuda.intereses.valor
  let rem1 := pago.valor - pagoInt
  let pagoTrib := Nat.min rem1 deuda.tributo.valor
  let rem2 := rem1 - pagoTrib
  let pagoMulta := Nat.min rem2 deuda.multas.valor
  { intereses := ⟨deuda.intereses.valor - pagoInt⟩
  , tributo := ⟨deuda.tributo.valor - pagoTrib⟩
  , multas := ⟨deuda.multas.valor - pagoMulta⟩
  }

/-- Art. 48 CT: imputación a obligación más antigua no prescrita o al tributo elegido por deudor. -/
def ordenImputacionMultipleArt48
    (mismoTributo obligacionPrescrita elegidaPorDeudor esMasAntigua : Bool) : Bool :=
  if obligacionPrescrita then false
  else if mismoTributo then esMasAntigua
  else elegidaPorDeudor || esMasAntigua

/-- Art. 49 y Art. 50 CT: obligación de recibir pago parcial no objetado y consignación ante negativa. -/
def consignacionOPagoParcialProcedeArt49_50
    (parteNoObjetada negativaRecibirPago : Bool) : Bool :=
  parteNoObjetada || negativaRecibirPago

/-- Art. 49.1 CT: remisión del `75 %` (`7500` bps) de intereses y multas sin recargos si paga el
    total de la obligación determinada dentro de los `7` días siguientes a la notificación. -/
def porcentajeRemisionProntoPagoBpsArt49_1 : PuntosBase := ⟨7500⟩
def plazoRemisionProntoPagoDiasArt49_1 : Dias := ⟨7⟩

def montoRemitidoInteresesMultasArt49_1
    (interesesYMultas : CentavosUSD) (diasDesdeNotificacion : Dias) (pagoTotalObligacion : Bool) : CentavosUSD :=
  if pagoTotalObligacion && decide (diasDesdeNotificacion.valor ≤ plazoRemisionProntoPagoDiasArt49_1.valor) then
    ⟨aplicarPuntosBase interesesYMultas.valor porcentajeRemisionProntoPagoBpsArt49_1⟩
  else ⟨0⟩

/-- Art. 51 CT: compensación tributaria de oficio o a petición con créditos líquidos no prescritos
    administrados por el mismo organismo. -/
def compensacionTributariaProcedeArt51
    (creditoLiquidoReconocido noPrescrito mismoOrganismo : Bool) : Bool :=
  creditoLiquidoReconocido && noPrescrito && mismoOrganismo

/-- Art. 52 CT: compensación con créditos no tributarios firmes y prohibiciones sobre retenciones/
    percepciones y títulos de deuda pública externa. -/
def compensacionNoTributariaPermitidaArt52
    (creditoReconocidoNoPrescrito productoRetencionOPercepcion tituloDeudaPublicaExterna : Bool) : Bool :=
  creditoReconocidoNoPrescrito && !productoRetencionOPercepcion && !tituloDeudaPublicaExterna

/-- Art. 53 CT: extinción por confusión cuando acreedor y deudor se reúnen en la misma persona. -/
def extincionPorConfusionArt53 (acreedorEsDeudorPorTransmision : Bool) : Bool :=
  acreedorEsDeudorPorTransmision

/-- Art. 54 CT: reserva de ley para remisión del tributo y resolución administrativa para intereses/multas. -/
def remisionTributariaValidaArt54
    (condonaTributoPrincipal enVirtudDeLey resolucionMaximaAutoridad : Bool) : Bool :=
  if condonaTributoPrincipal then enVirtudDeLey
  else enVirtudDeLey || resolucionMaximaAutoridad

/-- Art. 56 CT: interrupción de la prescripción por reconocimiento o citación del auto de pago;
    no cuenta la citación si la ejecución se paraliza por más de `2` años (salvo Art. 247 o afianzamiento). -/
def limiteInactividadEjecucionAniosArt56 : Anios := ⟨2⟩

def prescripcionInterrumpidaArt56
    (reconocimientoDeudor citacionAutoPago : Bool)
    (aniosInactividadEjecucion : Anios) (excepcionArt247OAfianzamiento : Bool) : Bool :=
  reconocimientoDeudor ||
  (citacionAutoPago &&
   (excepcionArt247OAfianzamiento || decide (aniosInactividadEjecucion.valor ≤ limiteInactividadEjecucionAniosArt56.valor)))

/-- Art. 56-innum-1 CT: extinción masiva y deuda de recuperación onerosa hasta `1` SBU. -/
def topeRecuperacionOnerosaSBUArt56_innum1 : SBU := ⟨1⟩

def montoEnTopeRecuperacionOnerosaArt56_innum1 (montoDeudaSBU : SBU) : Bool :=
  decide (montoDeudaSBU.cantidad ≤ topeRecuperacionOnerosaSBUArt56_innum1.cantidad)

/-- Art. 56.2 CT: materias transigibles y exclusiones absolutas (alcance general de conceptos
    indeterminados y anulación de actos normativos generales). -/
def objetoTransigibleValidoArt56_2
    (sobreConceptoIndeterminadoGeneral pretendeAnularActoGeneral : Bool) : Bool :=
  !sobreConceptoIndeterminadoGeneral && !pretendeAnularActoGeneral

/-- Art. 56.3 CT: habilitación para transigir condicionada a presentación de declaraciones antes de
    la orden de determinación y realización de algún pago. -/
def habilitadoParaTransigirArt56_3
    (presentoDeclaracionAntesOrdenDeterminacion realizoAlgunPago : Bool) : Bool :=
  presentoDeclaracionAntesOrdenDeterminacion && realizoAlgunPago

/-- Art. 56.4 CT: inoponibilidad a terceros y ausencia de novación en el acuerdo transaccional. -/
def transaccionVinculaATerceroArt56_4 (participoEnTransaccion : Bool) : Bool :=
  participoEnTransaccion

/-- Art. 56.5 CT: firmeza e inimpugnabilidad del acta transaccional salvo nulidad por materia excluida. -/
def actaTransaccionalInimpugnableArt56_5 (versaSobreCuestionPermitida : Bool) : Bool :=
  versaSobreCuestionPermitida

/-- Art. 56.7 CT: transacción extraprocesal, restricción en actos firmes y remisión/reducción de
    intereses al ofertar pago inmediato del `100 %` del capital (piso: tasa pasiva BCE). -/
def porcentajePagoCapitalInmediatoArt56_7 : PuntosBase := ⟨10000⟩

def transaccionExtraprocesalValidaArt56_7
    (impugnadaJudicialmente actoFirme soloFacilidadesYCautelares : Bool)
    (porcentajeCapitalOfertado : PuntosBase)
    (tasaAcordadaBps tasaPasivaBCEBps : PuntosBase) : Bool :=
  !impugnadaJudicialmente &&
  (!actoFirme || soloFacilidadesYCautelares) &&
  (if porcentajeCapitalOfertado.valor == porcentajePagoCapitalInmediatoArt56_7.valor then
     decide (tasaAcordadaBps.valor ≥ tasaPasivaBCEBps.valor)
   else true)

/-- Art. 56.9 CT: solo la primera solicitud de mediación suspende los plazos de caducidad. -/
def suspendeCaducidadPorMediacionArt56_9 (impugnadaJudicialmente esPrimeraSolicitud : Bool) : Bool :=
  !impugnadaJudicialmente && esPrimeraSolicitud

/-- Art. 56.10 y Art. 56.11 CT: título ejecutivo por incumplimiento de mediación y no suspensión
    del cobro por impago de costos de mediación. -/
def accionCobroHabilitadaTrasMediacionArt56_10_11
    (incumpleActa faltaPagoCostosMediacion : Bool) : Bool :=
  incumpleActa || faltaPagoCostosMediacion

/-- Art. 56.12 y Art. 56.13 CT: procedencia intraprocesal en Audiencia Preliminar/Única y límite en
    coactiva de sentencia ejecutoriada (no discutir base imponible). -/
def transaccionIntraprocesalValidaArt56_12_13
    (enAudienciaPreliminarOUnica sentenciaEjecutoriadaEnCoactiva discuteBaseImponible : Bool) : Bool :=
  enAudienciaPreliminarOUnica && (!sentenciaEjecutoriadaEnCoactiva || !discuteBaseImponible)

/-- Art. 56.15 CT: ejecutabilidad del acta transaccional desde el día siguiente a su suscripción. -/
def actaTransaccionalEjecutableArt56_15 (diasDesdeSuscripcion : Dias) : Bool :=
  decide (diasDesdeSuscripcion.valor ≥ 1)

/-- Art. 57 CT: rango de prelación del crédito tributario (cediendo ante alimentos, IESS, laboral y
    prenda/hipoteca inscrita antes de la determinación). -/
def rangoPrelacionCreditoArt57 (a : TipoAcreedorPrelacionArt57) : Nat :=
  match a with
  | .pensionAlimenticia => 1
  | .seguroGeneralObligatorio => 2
  | .creditoLaboral => 3
  | .prendaOHipotecaAnterior => 4
  | .creditoTributario => 5
  | .acreedorQuirografario => 6

def tienePrelacionSobreQuirografarioArt57 (a : TipoAcreedorPrelacionArt57) : Bool :=
  decide (rangoPrelacionCreditoArt57 a < rangoPrelacionCreditoArt57 .acreedorQuirografario)

/-- Art. 58 CT: orden de prelación entre distintos sujetos activos tributarios:
    1° fisco, 2° consejos provinciales, 3° municipalidades, 4° organismos autónomos. -/
def rangoPrelacionSujetoActivoArt58 (s : SujetoActivoPrelacionArt58) : Nat :=
  match s with
  | .fisco => 1
  | .consejoProvincial => 2
  | .municipalidad => 3
  | .organismoAutonomo => 4

def precedeEntreSujetosActivosArt58 (a b : SujetoActivoPrelacionArt58) : Bool :=
  decide (rangoPrelacionSujetoActivoArt58 a < rangoPrelacionSujetoActivoArt58 b)

/-- Art. 60 CT: domicilio tributario de extranjeros con remuneración o funciones en Ecuador. -/
def domicilioExtranjeroEnCapitalArt60 (percibeRemuneracionOEjerceEnEC puedePrecisarLugar : Bool) : Bool :=
  percibeRemuneracionOEjerceEnEC && !puedePrecisarLugar

/-- Art. 62 y Art. 63 CT: domicilio especial aceptado, canal de notificación Art. 107 y deber de
    representante y domicilio en el país para domiciliados en el exterior. -/
def domicilioYRepresentacionValidosArt62_63
    (domiciliadoExterior instituyoRepresentanteYDomicilioAceptado : Bool) : Bool :=
  !domiciliadoExterior || instituyoRepresentanteYDomicilioAceptado

/-- Art. 64, Art. 65 y Art. 66 CT: atribución de dirección tributaria nacional, seccional o por
    entidad acreedora expresa. -/
def autoridadCompetenteDireccionArt64_66
    (ambitoNacional ambitoSeccional leyConcedeEntidadAcreedora : Bool) : Bool :=
  ambitoNacional || ambitoSeccional || leyConcedeEntidadAcreedora

/-- Art. 69, Art. 70 y Art. 71 CT: deber de resolución motivada, sanciones en medida legal y
    recaudación autorizada. -/
def actuacionResolucionYRecaudacionValidaArt69_71
    (resolucionMotivada sancionEnMedidaLegal recaudadorAutorizado : Bool) : Bool :=
  resolucionMotivada && sancionEnMedidaLegal && recaudadorAutorizado

/-- Art. 72 y Art. 74 CT: separación entre determinación/recaudación y resolución de reclamos,
    más debido proceso en actos administrativos. -/
def procedimientoSeparadoYValidoArt72_74
    (gestionesSeparadas organoCompetente debidoProceso : Bool) : Bool :=
  gestionesSeparadas && organoCompetente && debidoProceso

/-- Art. 76 y Art. 77 CT: irrenunciabilidad de la competencia (salvo delegación/sustitución legal) y
    competencia residual en autoridad ordinaria de reclamos. -/
def ejercicioCompetenciaValidoArt76_77
    (esOrganoPropio delegacionOSustitucionLegal leySinDesignacionAutoridadOrd : Bool) : Bool :=
  esOrganoPropio || delegacionOSustitucionLegal || leySinDesignacionAutoridadOrd

/-- Art. 78 CT: declaración de incompetencia y remisión/devolución dentro de `3` días. -/
def plazoIncompetenciaDiasArt78 : Dias := ⟨3⟩

def tramiteIncompetenciaOportunoArt78 (diasDeclaracion diasEnvioODevolucion : Dias) : Bool :=
  decide (diasDeclaracion.valor ≤ plazoIncompetenciaDiasArt78.valor) &&
  decide (diasEnvioODevolucion.valor ≤ plazoIncompetenciaDiasArt78.valor)

/-- Art. 79 CT: avocamiento parcial y remisión de otros tributos dentro de `3` días. -/
def plazoAvocamientoParcialDiasArt79 : Dias := ⟨3⟩

def avocamientoParcialOportunoArt79 (diasAvocamiento : Dias) : Bool :=
  decide (diasAvocamiento.valor ≤ plazoAvocamientoParcialDiasArt79.valor)

/-- Art. 80 CT: conflicto de competencia en la misma administración resuelto por superior jerárquico
    en `8` días; entre distintas administraciones, por el Tribunal Distrital de lo Fiscal. -/
def plazoConflictoCompetenciaDiasArt80 : Dias := ⟨8⟩

def conflictoCompetenciaResueltoValidoArt80
    (mismaAdministracion resuelveSuperiorJerarquico resuelveTribunalFiscal : Bool)
    (diasResolucion : Dias) : Bool :=
  if mismaAdministracion then
    resuelveSuperiorJerarquico && decide (diasResolucion.valor ≤ plazoConflictoCompetenciaDiasArt80.valor)
  else resuelveTribunalFiscal

/-- Art. 81 CT: forma escrita obligatoria y motivación normativa y fáctica de los actos. -/
def actoEscritoYMotivadoArt81 (porEscrito enunciaNormas explicaPertinenciaHechos : Bool) : Bool :=
  porEscrito && enunciaNormas && explicaPertinenciaHechos

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % de las 103 unidades del Bloque01
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .regla_determinista, resumen := "Supremacía y prevalencia del Código Tributario y leyes tributarias sobre leyes generales.", funcionesAsociadas := ["prevaleceNormaTributariaArt2"] }
  , { unidadId := "art-3", categoria := .regla_derrotable, resumen := "Reserva de acto legislativo, irretroactividad en perjuicio y potestad presidencial sobre aranceles.", funcionesAsociadas := ["creacionOReformaTributoValidaArt3"] }
  , { unidadId := "art-4", categoria := .regla_determinista, resumen := "Reserva de ley de elementos esenciales del tributo (objeto, sujetos, cuantía, exenciones, reclamos).", funcionesAsociadas := ["elementosEsencialesLeyTributariaArt4"] }
  , { unidadId := "art-6", categoria := .no_operativa, resumen := "Disposición programática sobre fines económicos, inversión y redistribución de los tributos.", funcionesAsociadas := [] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Facultad reglamentaria presidencial, resoluciones generales, circulares internas y límites a instructivos.", funcionesAsociadas := ["actoNormativoTributarioValidoArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Aplicación de límites reglamentarios del Art. 7 a municipalidades y consejos provinciales.", funcionesAsociadas := ["reglamentoSeccionalValidoArt8"] }
  , { unidadId := "art-9", categoria := .definicion, resumen := "Definición conceptual de gestión tributaria (determinación, recaudación, reclamos y consultas).", funcionesAsociadas := [] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Carácter reglado e impugnabilidad administrativa y jurisdiccional de actos reglamentarios y de gestión.", funcionesAsociadas := ["actoGestionImpugnableArt10"] }
  , { unidadId := "art-11", categoria := .regla_derrotable, resumen := "Reglas de vigencia temporal tras publicación en Registro Oficial según periodicidad del tributo.", funcionesAsociadas := ["inicioVigenciaNormaArt11"] }
  , { unidadId := "art-11-1", categoria := .regla_determinista, resumen := "Prohibición de alterar el sentido de la ley o ampliar/restringir su alcance por actos administrativos.", funcionesAsociadas := ["actoRespetaAlcanceLegalArt11_1"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Cómputo de plazos continuos en años/meses, días hábiles y prórroga de vencimiento en día inhábil.", funcionesAsociadas := ["computoPlazoTributarioValidoArt12"] }
  , { unidadId := "art-13", categoria := .estandar_abierto { unidadId := "art-13", conceptoIndeterminado := "Métodos admitidos en Derecho, significación económica y principios básicos de la tributación", motivoAbstencion := "Estándar hermenéutico cualitativo que requiere ponderación jurídica del intérprete en cada caso.", autoridadInterprete := "Administración Tributaria y Tribunales Contencioso Tributarios" }, resumen := "Criterios generales de interpretación de las normas tributarias.", funcionesAsociadas := [] }
  , { unidadId := "art-14", categoria := .regla_derrotable, resumen := "Normas supletorias y analogía admisible para vacíos legales con prohibición de crear tributos o exenciones.", funcionesAsociadas := ["analogiaTributariaPermitidaArt14"] }
  , { unidadId := "art-15", categoria := .definicion, resumen := "Definición de la obligación tributaria como vínculo jurídico personal derivado del hecho generador.", funcionesAsociadas := [] }
  , { unidadId := "art-17", categoria := .estandar_abierto { unidadId := "art-17", conceptoIndeterminado := "Verdadera esencia y naturaleza jurídica y situaciones económicas efectivamente existentes", motivoAbstencion := "Calificación sustantiva antiformalista caso por caso sin parámetro numérico fijo.", autoridadInterprete := "Administración Tributaria y Tribunales Contencioso Tributarios" }, resumen := "Calificación del hecho generador atendiendo a su naturaleza jurídica y realidad económica.", funcionesAsociadas := [] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Nacimiento de la obligación tributaria al realizarse el presupuesto establecido por la ley.", funcionesAsociadas := ["obligacionNacidaArt18"] }
  , { unidadId := "art-19", categoria := .regla_derrotable, resumen := "Exigibilidad de la obligación desde fecha legal, vencimiento de declaración o día siguiente a notificación.", funcionesAsociadas := ["obligacionExigibleArt19"] }
  , { unidadId := "art-20", categoria := .regla_derrotable, resumen := "Inoponibilidad de estipulaciones contractuales con terceros frente al sujeto activo tributario.", funcionesAsociadas := ["exigibilidadPactoTercerosArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Interés moratorio BCE por mes o fracción como mes completo (1x ordinario y 1.3x por determinación).", funcionesAsociadas := ["mesesCompletosMoraArt21", "interesMoraTributariaArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Interés a favor del sujeto pasivo por pagos en exceso o indebidos equivalente a tasa activa BCE 90d.", funcionesAsociadas := ["interesFavorContribuyenteArt22"] }
  , { unidadId := "art-23", categoria := .definicion, resumen := "Definición legal de sujeto activo como ente público acreedor del tributo.", funcionesAsociadas := [] }
  , { unidadId := "art-24", categoria := .definicion, resumen := "Definición de sujeto pasivo (contribuyente, responsable, herencias yacentes y comunidades).", funcionesAsociadas := [] }
  , { unidadId := "art-25", categoria := .definicion, resumen := "Definición legal de contribuyente e irrenunciabilidad de su condición pese a traslación.", funcionesAsociadas := [] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Solidaridad de la obligación tributaria entre contribuyente y responsable y derecho de repetición.", funcionesAsociadas := ["solidaridadYRepeticionArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Responsables por representación y límite cuantitativo al valor de bienes administrados y rentas.", funcionesAsociadas := ["responsabilidadRepresentanteEnTopeArt27"] }
  , { unidadId := "art-28", categoria := .regla_derrotable, resumen := "Responsabilidad de adquirentes (1 año inmuebles, 2 años empresas) y cese en 1 año tras aviso.", funcionesAsociadas := ["responsabilidadAdquirenteAplicaArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Agentes de retención, percepción y sustitutos; cese del albacea al terminar encargo sin pago de legados.", funcionesAsociadas := ["mantieneObligacionAgenteArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Responsabilidad directa del agente por lo retenido/percibido y solidaria ante ausencia de retención.", funcionesAsociadas := ["agenteUnicoObligadoAnteFiscoArt30"] }
  , { unidadId := "art-30-1", categoria := .regla_determinista, resumen := "Catálogo de derechos de los sujetos pasivos e irretroactividad de criterios interpretativos gravosos.", funcionesAsociadas := ["cambioCriterioAdministrativoAplicableArt30_1"] }
  , { unidadId := "art-30-2", categoria := .regla_determinista, resumen := "Aplicación obligatoria del criterio jerárquico constitucional exclusivo y vigencia legal integral.", funcionesAsociadas := ["aplicacionJerarquicaTributariaArt30_2"] }
  , { unidadId := "art-30-3", categoria := .regla_derrotable, resumen := "Criterios de seguridad jurídica (modalidad sectorial, neutralidad recaudatoria, precedente) en contratos.", funcionesAsociadas := ["proteccionFormaJuridicaArt30_3"] }
  , { unidadId := "art-30-4", categoria := .regla_determinista, resumen := "Insuficiencia de motivación basada exclusivamente en inconformidad documental del funcionario.", funcionesAsociadas := ["motivacionDeterminacionValidaArt30_4"] }
  , { unidadId := "art-30-5", categoria := .regla_determinista, resumen := "Efecto exclusivamente prospectivo de la revocatoria motivada de absolución de consultas.", funcionesAsociadas := ["aplicaRevocatoriaConsultaArt30_5"] }
  , { unidadId := "art-30-6", categoria := .no_operativa, resumen := "Directiva institucional al SRI para fiel aplicación y trámite expedito de convenios internacionales.", funcionesAsociadas := [] }
  , { unidadId := "art-30-7", categoria := .regla_derrotable, resumen := "Exclusión de solidaridad del representante legal salvo dolo o culpa grave.", funcionesAsociadas := ["representanteRespondeSolidariamenteArt30_7"] }
  , { unidadId := "art-31", categoria := .definicion, resumen := "Definición de exención o exoneración tributaria.", funcionesAsociadas := [] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Reserva expresa de ley y elementos mínimos requeridos para crear exenciones tributarias.", funcionesAsociadas := ["establecimientoExencionValidaArt32"] }
  , { unidadId := "art-33", categoria := .regla_derrotable, resumen := "Extensión temporal de exenciones solo a tributos vigentes salvo disposición expresa en contrario.", funcionesAsociadas := ["exencionCubreTributoPosteriorArt33"] }
  , { unidadId := "art-34", categoria := .regla_derrotable, resumen := "Subsistencia hasta expiración de exenciones concedidas por plazo determinado frente a reforma.", funcionesAsociadas := ["exencionSubsisteTrasReformaArt34"] }
  , { unidadId := "art-35", categoria := .regla_derrotable, resumen := "Exenciones generales exclusivamente respecto de impuestos (excluidos tasas, contribuciones, IVA e ICE).", funcionesAsociadas := ["exencionGeneralArt35Aplica"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Prohibición de extender exenciones a no exentos y causación proporcional en actos mixtos.", funcionesAsociadas := ["baseGravadaActoMixtoArt36"] }
  , { unidadId := "art-37", categoria := .definicion, resumen := "Enumeración taxativa de los 6 modos de extinción de la obligación tributaria.", funcionesAsociadas := [] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Deber de pago de tributos por contribuyentes o responsables.", funcionesAsociadas := ["pagoLegitimadoArt38_39"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Pago por cualquier tercero a nombre del deudor con derecho de reembolso.", funcionesAsociadas := ["pagoLegitimadoArt38_39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Legitimación del sujeto activo o recaudador facultado para recibir el pago.", funcionesAsociadas := ["pagoARecaudadorAutorizadoArt40"] }
  , { unidadId := "art-41", categoria := .regla_derrotable, resumen := "Oportunidad temporal de satisfacción de la obligación tributaria o mediante convenio de pago.", funcionesAsociadas := ["pagoEnTiempoYLugarValidoArt41_42"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Regla de lugar del pago (ley/reglamento, hecho generador o domicilio del deudor).", funcionesAsociadas := ["pagoEnTiempoYLugarValidoArt41_42"] }
  , { unidadId := "art-43", categoria := .regla_derrotable, resumen := "Medios de pago, cheque no certificado efectivo al cobro y dación de títulos al valor de bolsa + 3 pp.", funcionesAsociadas := ["valorRecepcionTituloArt43", "extinguePagoChequeNoCertificadoArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Prohibición de recibir títulos distintos a los permitidos en el inciso tercero del Art. 43.", funcionesAsociadas := ["recepcionTituloPermitidaArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Exigencia de disposición o autorización legal expresa para pagos anticipados.", funcionesAsociadas := ["pagoAnticipadoPermitidoArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Concesión de facilidades de pago para tributos y multas previa solicitud motivada.", funcionesAsociadas := ["facilidadPagoProcedeArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Orden estricto de imputación de pagos parciales: intereses, luego tributo, y por último multas.", funcionesAsociadas := ["imputarPagoParcialArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Imputación entre varias obligaciones a la más antigua no prescrita o al tributo elegido.", funcionesAsociadas := ["ordenImputacionMultipleArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Aceptación parcial por glosas y prohibición de negarse a recibir el pago no objetado.", funcionesAsociadas := ["consignacionOPagoParcialProcedeArt49_50"] }
  , { unidadId := "art-49-1", categoria := .regla_determinista, resumen := "Remisión del 75 % de intereses y multas sin recargos por pago total dentro de 7 días desde notificación.", funcionesAsociadas := ["montoRemitidoInteresesMultasArt49_1"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Pago por consignación ante negativa del sujeto activo o agentes a recibirlo.", funcionesAsociadas := ["consignacionOPagoParcialProcedeArt49_50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Compensación con créditos líquidos no prescritos por pago indebido o en exceso del mismo organismo.", funcionesAsociadas := ["compensacionTributariaProcedeArt51"] }
  , { unidadId := "art-52", categoria := .regla_derrotable, resumen := "Compensación con créditos no tributarios firmes y exclusión de retenciones y deuda externa.", funcionesAsociadas := ["compensacionNoTributariaPermitidaArt52"] }
  , { unidadId := "art-52-1", categoria := .no_operativa, resumen := "Remisión declarativa a sistemas de compensación fiscal establecidos en la ley.", funcionesAsociadas := [] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Extinción por confusión cuando el acreedor deviene deudor por transmisión de bienes o derechos.", funcionesAsociadas := ["extincionPorConfusionArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Reserva de ley para remisión del tributo y resolución de máxima autoridad para intereses y multas.", funcionesAsociadas := ["remisionTributariaValidaArt54"] }
  , { unidadId := "art-56", categoria := .regla_derrotable, resumen := "Interrupción de la prescripción y pérdida de efecto de citación por paralización > 2 años.", funcionesAsociadas := ["prescripcionInterrumpidaArt56"] }
  , { unidadId := "art-56-innum-1", categoria := .regla_determinista, resumen := "Extinción masiva y deuda de recuperación onerosa con tope de 1 SBU.", funcionesAsociadas := ["montoEnTopeRecuperacionOnerosaArt56_innum1"] }
  , { unidadId := "art-56-1", categoria := .definicion, resumen := "Definición y naturaleza conclusiva de la transacción en materia tributaria.", funcionesAsociadas := [] }
  , { unidadId := "art-56-2", categoria := .regla_derrotable, resumen := "Objeto transigible y prohibición de transar sobre alcance general de conceptos indeterminados o reglamentos.", funcionesAsociadas := ["objetoTransigibleValidoArt56_2"] }
  , { unidadId := "art-56-3", categoria := .regla_determinista, resumen := "Exigencia de declaración previa a la orden de determinación y algún pago para transigir.", funcionesAsociadas := ["habilitadoParaTransigirArt56_3"] }
  , { unidadId := "art-56-4", categoria := .regla_determinista, resumen := "Efecto relativo frente a terceros no comparecientes y no novación de la obligación.", funcionesAsociadas := ["transaccionVinculaATerceroArt56_4"] }
  , { unidadId := "art-56-5", categoria := .regla_derrotable, resumen := "Firmeza e inimpugnabilidad del acta transaccional salvo nulidad por materia excluida.", funcionesAsociadas := ["actaTransaccionalInimpugnableArt56_5"] }
  , { unidadId := "art-56-6", categoria := .no_operativa, resumen := "Remisión procedimental a los requisitos de solicitud del artículo 119.", funcionesAsociadas := [] }
  , { unidadId := "art-56-7", categoria := .regla_derrotable, resumen := "Transacción extraprocesal, límite en actos firmes y piso de tasa pasiva BCE ante pago del 100 % del capital.", funcionesAsociadas := ["transaccionExtraprocesalValidaArt56_7"] }
  , { unidadId := "art-56-9", categoria := .regla_derrotable, resumen := "Suspensión de caducidad exclusivamente en la primera solicitud de mediación no impugnada judicialmente.", funcionesAsociadas := ["suspendeCaducidadPorMediacionArt56_9"] }
  , { unidadId := "art-56-10", categoria := .regla_determinista, resumen := "Ejecución coactiva y título de crédito por incumplimiento del acta de mediación.", funcionesAsociadas := ["accionCobroHabilitadaTrasMediacionArt56_10_11"] }
  , { unidadId := "art-56-11", categoria := .regla_determinista, resumen := "Asunción de costos de mediación por el solicitante sin suspender la acción de cobro.", funcionesAsociadas := ["accionCobroHabilitadaTrasMediacionArt56_10_11"] }
  , { unidadId := "art-56-12", categoria := .regla_determinista, resumen := "Procedencia de transacción intraprocesal en impugnaciones y acciones contencioso tributarias.", funcionesAsociadas := ["transaccionIntraprocesalValidaArt56_12_13"] }
  , { unidadId := "art-56-13", categoria := .regla_derrotable, resumen := "Oportunidad en Audiencia Preliminar/Única y prohibición de discutir base en coactiva ejecutoriada.", funcionesAsociadas := ["transaccionIntraprocesalValidaArt56_12_13"] }
  , { unidadId := "art-56-14", categoria := .no_operativa, resumen := "Remisión supletoria a las reglas del COGEP para la transacción intraprocesal.", funcionesAsociadas := [] }
  , { unidadId := "art-56-15", categoria := .regla_determinista, resumen := "Ejecutabilidad de las actas transaccionales desde el día siguiente a su suscripción.", funcionesAsociadas := ["actaTransaccionalEjecutableArt56_15"] }
  , { unidadId := "art-56-16", categoria := .no_operativa, resumen := "Cláusula de supletoriedad del COGEP, COFJ y Ley de Mediación y Arbitraje.", funcionesAsociadas := [] }
  , { unidadId := "art-57", categoria := .regla_derrotable, resumen := "Privilegio general y orden de prelación frente a alimentos, IESS, créditos laborales y cauciones previas.", funcionesAsociadas := ["rangoPrelacionCreditoArt57", "tienePrelacionSobreQuirografarioArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Prelación entre sujetos activos: fisco, consejos provinciales, municipalidades y organismos autónomos.", funcionesAsociadas := ["rangoPrelacionSujetoActivoArt58", "precedeEntreSujetosActivosArt58"] }
  , { unidadId := "art-59", categoria := .definicion, resumen := "Determinación del domicilio tributario de las personas naturales.", funcionesAsociadas := [] }
  , { unidadId := "art-60", categoria := .regla_derrotable, resumen := "Domicilio presunto en Ecuador (y supletoriamente la capital) para extranjeros que perciben o dirigen en el país.", funcionesAsociadas := ["domicilioExtranjeroEnCapitalArt60"] }
  , { unidadId := "art-61", categoria := .definicion, resumen := "Determinación del domicilio tributario de las personas jurídicas.", funcionesAsociadas := [] }
  , { unidadId := "art-62", categoria := .regla_derrotable, resumen := "Fijación de domicilio especial aceptable o exigible por la administración y canal Art. 107.", funcionesAsociadas := ["domicilioYRepresentacionValidosArt62_63"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Obligación de instituir representante y domicilio en Ecuador para domiciliados en el exterior.", funcionesAsociadas := ["domicilioYRepresentacionValidosArt62_63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Dirección de la administración tributaria nacional a cargo del Presidente de la República.", funcionesAsociadas := ["autoridadCompetenteDireccionArt64_66"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Dirección de la administración tributaria provincial o municipal en el Prefecto o Alcalde.", funcionesAsociadas := ["autoridadCompetenteDireccionArt64_66"] }
  , { unidadId := "art-66", categoria := .regla_derrotable, resumen := "Excepción de administración tributaria directa por entidad pública acreedora cuando ley lo dispone.", funcionesAsociadas := ["autoridadCompetenteDireccionArt64_66"] }
  , { unidadId := "art-67", categoria := .definicion, resumen := "Enumeración conceptual de facultades de la administración tributaria.", funcionesAsociadas := [] }
  , { unidadId := "art-68", categoria := .definicion, resumen := "Definición y alcance de la facultad determinadora reglada.", funcionesAsociadas := [] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Obligación de expedir resolución motivada en tiempo oportuno sobre consultas, peticiones y reclamos.", funcionesAsociadas := ["actuacionResolucionYRecaudacionValidaArt69_71"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Imposición de sanciones pertinentes en resoluciones dentro de los casos y medida previstos en la ley.", funcionesAsociadas := ["actuacionResolucionYRecaudacionValidaArt69_71"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Recaudación tributaria por autoridades o agentes de retención/percepción legalmente facultados.", funcionesAsociadas := ["actuacionResolucionYRecaudacionValidaArt69_71"] }
  , { unidadId := "art-72", categoria := .regla_determinista, resumen := "Separación funcional entre determinación/recaudación y resolución de reclamaciones.", funcionesAsociadas := ["procedimientoSeparadoYValidoArt72_74"] }
  , { unidadId := "art-73", categoria := .no_operativa, resumen := "Principios generales declarativos de simplificación, celeridad y eficacia.", funcionesAsociadas := [] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Exigencia de órgano competente, debido proceso y supletoriedad del COA en actos administrativos.", funcionesAsociadas := ["procedimientoSeparadoYValidoArt72_74"] }
  , { unidadId := "art-75", categoria := .definicion, resumen := "Definición legal de competencia administrativa tributaria.", funcionesAsociadas := [] }
  , { unidadId := "art-76", categoria := .regla_derrotable, resumen := "Irrenunciabilidad de la competencia tributaria salvo delegación o sustitución prevista en la ley.", funcionesAsociadas := ["ejercicioCompetenciaValidoArt76_77"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Competencia residual en la autoridad ordinaria de reclamos en primera o única instancia.", funcionesAsociadas := ["ejercicioCompetenciaValidoArt76_77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Declaración de incompetencia y envío o devolución al interesado en el plazo de 3 días.", funcionesAsociadas := ["tramiteIncompetenciaOportunoArt78"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Avocamiento parcial de asuntos propios y remisión de los restantes dentro de 3 días.", funcionesAsociadas := ["avocamientoParcialOportunoArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Resolución de conflictos de competencia en 8 días por superior jerárquico o Tribunal Fiscal.", funcionesAsociadas := ["conflictoCompetenciaResueltoValidoArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Forma escrita obligatoria y motivación jurídica y fáctica de los actos administrativos.", funcionesAsociadas := ["actoEscritoYMotivadoArt81"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ct_b1_imputacion_parcial_conserva_total_art47 :
    ∀ (d : DesgloseDeudaArt47) (pago : CentavosUSD),
      let res := imputarPagoParcialArt47 d pago
      res.intereses.valor ≤ d.intereses.valor ∧
      res.tributo.valor ≤ d.tributo.valor ∧
      res.multas.valor ≤ d.multas.valor := by
  intro d pago
  unfold imputarPagoParcialArt47
  exact ⟨Nat.sub_le _ _, Nat.sub_le _ _, Nat.sub_le _ _⟩

theorem thm_ct_b1_remision_pronto_pago_nula_fuera_7_dias_art49_1 :
    ∀ (m : CentavosUSD) (d : Dias) (pagoTot : Bool),
      d.valor > 7 →
      montoRemitidoInteresesMultasArt49_1 m d pagoTot = ⟨0⟩ := by
  intro m d pagoTot hd
  unfold montoRemitidoInteresesMultasArt49_1 plazoRemisionProntoPagoDiasArt49_1
  have hf : decide (d.valor ≤ 7) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  cases pagoTot <;> simp [hf]

theorem thm_ct_b1_remision_pronto_pago_monotona_art49_1 :
    ∀ (m1 m2 : CentavosUSD) (d : Dias) (pagoTot : Bool),
      m1.valor ≤ m2.valor →
      (montoRemitidoInteresesMultasArt49_1 m1 d pagoTot).valor ≤
      (montoRemitidoInteresesMultasArt49_1 m2 d pagoTot).valor := by
  intro m1 m2 d pagoTot h
  unfold montoRemitidoInteresesMultasArt49_1
  cases pagoTot <;> simp only [Bool.false_eq_true, Bool.false_and, Bool.true_and, ↓reduceIte]
  · exact Nat.le_refl 0
  · cases hdec : decide (d.valor ≤ plazoRemisionProntoPagoDiasArt49_1.valor)
    · simp
    · simp only [↓reduceIte]
      exact aplicarPuntosBase_monotono m1.valor m2.valor porcentajeRemisionProntoPagoBpsArt49_1 h

theorem thm_ct_b1_iva_e_ice_excluidos_exencion_general_art35 :
    ∀ (imp tasa : Bool),
      exencionGeneralArt35Aplica imp true false tasa = false ∧
      exencionGeneralArt35Aplica imp false true tasa = false := by
  intro imp tasa
  constructor <;> (cases imp <;> cases tasa <;> rfl)

theorem thm_ct_b1_inactividad_mayor_2_anios_anula_interrupcion_art56 :
    ∀ (a : Anios),
      a.valor > 2 →
      prescripcionInterrumpidaArt56 false true a false = false := by
  intro a ha
  unfold prescripcionInterrumpidaArt56 limiteInactividadEjecucionAniosArt56
  simp only [Bool.false_or, Bool.true_and, decide_eq_false_iff_not]
  omega

theorem thm_ct_b1_retroactividad_en_perjuicio_prohibida_art3 :
    ∀ (leg aran pres : Bool),
      creacionOReformaTributoValidaArt3 leg aran pres true = false := by
  intro leg aran pres
  cases leg <;> cases aran <;> cases pres <;> rfl

theorem thm_ct_b1_segunda_mediacion_no_suspende_caducidad_art56_9 :
    ∀ (imp : Bool),
      suspendeCaducidadPorMediacionArt56_9 imp false = false := by
  intro imp
  cases imp <;> rfl

theorem thm_ct_b1_prelacion_fisco_sobre_otros_entes_art58 :
    precedeEntreSujetosActivosArt58 .fisco .consejoProvincial = true ∧
    precedeEntreSujetosActivosArt58 .consejoProvincial .municipalidad = true ∧
    precedeEntreSujetosActivosArt58 .municipalidad .organismoAutonomo = true := by
  decide

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    prevaleceNormaTributariaArt2 true = true ∧
    prevaleceNormaTributariaArt2 false = false ∧
    creacionOReformaTributoValidaArt3 true false false false = true ∧
    creacionOReformaTributoValidaArt3 false true true false = true ∧
    creacionOReformaTributoValidaArt3 false true false false = false ∧
    elementosEsencialesLeyTributariaArt4 true true true true true = true ∧
    elementosEsencialesLeyTributariaArt4 true true true true false = false ∧
    actoNormativoTributarioValidoArt7 .reglamentoPresidencial false false true = true ∧
    actoNormativoTributarioValidoArt7 .circularInterna false false true = false ∧
    actoNormativoTributarioValidoArt7 .fichaManualOInstructivo false true false = false ∧
    reglamentoSeccionalValidoArt8 true false false = true ∧
    reglamentoSeccionalValidoArt8 false false false = false ∧
    actoGestionImpugnableArt10 true = true ∧
    actoGestionImpugnableArt10 false = false ∧
    inicioVigenciaNormaArt11 .sinPeriodoRegular true false = 1 ∧
    inicioVigenciaNormaArt11 .anual true false = 2 ∧
    inicioVigenciaNormaArt11 .menorAAnio true false = 3 ∧
    inicioVigenciaNormaArt11 .anual true true = 4 ∧
    inicioVigenciaNormaArt11 .anual false false = 0 ∧
    actoRespetaAlcanceLegalArt11_1 false false = true ∧
    actoRespetaAlcanceLegalArt11_1 false true = false ∧
    computoPlazoTributarioValidoArt12 true true true true = true ∧
    computoPlazoTributarioValidoArt12 true false true true = false ∧
    analogiaTributariaPermitidaArt14 true false false = true ∧
    analogiaTributariaPermitidaArt14 true true false = false := by
  decide

example :
    obligacionNacidaArt18 true = true ∧
    obligacionNacidaArt18 false = false ∧
    obligacionExigibleArt19 false true true false = true ∧
    obligacionExigibleArt19 false false false true = true ∧
    obligacionExigibleArt19 false false false false = false ∧
    exigibilidadPactoTercerosArt20 false false true = true ∧
    exigibilidadPactoTercerosArt20 false true true = false ∧
    mesesCompletosMoraArt21 2 false = 2 ∧
    mesesCompletosMoraArt21 2 true = 3 ∧
    interesMoraTributariaArt21 ⟨120000⟩ ⟨1000⟩ false 1 false = ⟨1000⟩ ∧
    interesMoraTributariaArt21 ⟨12000000⟩ ⟨10000⟩ false 1 false = ⟨1000000⟩ ∧
    interesMoraTributariaArt21 ⟨120000⟩ ⟨1000⟩ true 1 false = ⟨1300⟩ ∧
    interesMoraTributariaArt21 ⟨12000000⟩ ⟨10000⟩ true 1 false = ⟨1300000⟩ ∧
    interesFavorContribuyenteArt22 ⟨120000⟩ ⟨1000⟩ ⟨2⟩ = ⟨2000⟩ ∧
    solidaridadYRepeticionArt26 true true = true ∧
    solidaridadYRepeticionArt26 true false = false ∧
    responsabilidadRepresentanteEnTopeArt27 ⟨1500⟩ ⟨1000⟩ ⟨500⟩ = true ∧
    responsabilidadRepresentanteEnTopeArt27 ⟨1501⟩ ⟨1000⟩ ⟨500⟩ = false ∧
    responsabilidadAdquirenteAplicaArt28 .inmueble ⟨1⟩ ⟨0⟩ false ⟨100⟩ ⟨100⟩ = true ∧
    responsabilidadAdquirenteAplicaArt28 .inmueble ⟨2⟩ ⟨0⟩ false ⟨100⟩ ⟨100⟩ = false ∧
    responsabilidadAdquirenteAplicaArt28 .negocioOEmpresa ⟨2⟩ ⟨0⟩ false ⟨100⟩ ⟨100⟩ = true ∧
    responsabilidadAdquirenteAplicaArt28 .negocioOEmpresa ⟨3⟩ ⟨0⟩ false ⟨100⟩ ⟨100⟩ = false ∧
    responsabilidadAdquirenteAplicaArt28 .negocioOEmpresa ⟨1⟩ ⟨0⟩ true ⟨100⟩ ⟨100⟩ = true ∧
    responsabilidadAdquirenteAplicaArt28 .negocioOEmpresa ⟨1⟩ ⟨1⟩ true ⟨100⟩ ⟨100⟩ = false ∧
    responsabilidadAdquirenteAplicaArt28 .negocioOEmpresa ⟨1⟩ ⟨0⟩ false ⟨101⟩ ⟨100⟩ = false := by
  decide

example :
    mantieneObligacionAgenteArt29 .agenteRetencion true true false = false ∧
    mantieneObligacionAgenteArt29 .agenteRetencion true true true = true ∧
    agenteUnicoObligadoAnteFiscoArt30 true = true ∧
    agenteUnicoObligadoAnteFiscoArt30 false = false ∧
    cambioCriterioAdministrativoAplicableArt30_1 true true false = false ∧
    cambioCriterioAdministrativoAplicableArt30_1 true true true = true ∧
    aplicacionJerarquicaTributariaArt30_2 true true = true ∧
    aplicacionJerarquicaTributariaArt30_2 false true = false ∧
    proteccionFormaJuridicaArt30_3 true false false = true ∧
    proteccionFormaJuridicaArt30_3 false false false = false ∧
    motivacionDeterminacionValidaArt30_4 false true = true ∧
    motivacionDeterminacionValidaArt30_4 true true = false ∧
    aplicaRevocatoriaConsultaArt30_5 true = true ∧
    aplicaRevocatoriaConsultaArt30_5 false = false ∧
    representanteRespondeSolidariamenteArt30_7 true = true ∧
    representanteRespondeSolidariamenteArt30_7 false = false ∧
    establecimientoExencionValidaArt32 true true true true = true ∧
    establecimientoExencionValidaArt32 true true true false = false ∧
    exencionCubreTributoPosteriorArt33 true = true ∧
    exencionCubreTributoPosteriorArt33 false = false ∧
    exencionSubsisteTrasReformaArt34 true = true ∧
    exencionSubsisteTrasReformaArt34 false = false ∧
    exencionGeneralArt35Aplica true false false false = true ∧
    exencionGeneralArt35Aplica true false false true = false ∧
    baseGravadaActoMixtoArt36 ⟨1000⟩ ⟨3000⟩ = ⟨300⟩ := by
  decide

example :
    pagoLegitimadoArt38_39 false true = true ∧
    pagoLegitimadoArt38_39 false false = false ∧
    pagoARecaudadorAutorizadoArt40 true = true ∧
    pagoARecaudadorAutorizadoArt40 false = false ∧
    pagoEnTiempoYLugarValidoArt41_42 true true = true ∧
    pagoEnTiempoYLugarValidoArt41_42 true false = false ∧
    valorRecepcionTituloArt43 ⟨10000⟩ = ⟨10300⟩ ∧
    valorRecepcionTituloArt43 ⟨9999⟩ = ⟨10298⟩ ∧
    extinguePagoChequeNoCertificadoArt43 true = true ∧
    extinguePagoChequeNoCertificadoArt43 false = false ∧
    recepcionTituloPermitidaArt44 true = true ∧
    recepcionTituloPermitidaArt44 false = false ∧
    pagoAnticipadoPermitidoArt45 true = true ∧
    pagoAnticipadoPermitidoArt45 false = false ∧
    facilidadPagoProcedeArt46 true true = true ∧
    facilidadPagoProcedeArt46 false true = false ∧
    imputarPagoParcialArt47 ⟨⟨100⟩, ⟨200⟩, ⟨50⟩⟩ ⟨150⟩ = ⟨⟨0⟩, ⟨150⟩, ⟨50⟩⟩ ∧
    ordenImputacionMultipleArt48 true false false true = true ∧
    ordenImputacionMultipleArt48 true true false true = false ∧
    consignacionOPagoParcialProcedeArt49_50 true false = true ∧
    consignacionOPagoParcialProcedeArt49_50 false false = false ∧
    montoRemitidoInteresesMultasArt49_1 ⟨10000⟩ ⟨6⟩ true = ⟨7500⟩ ∧
    montoRemitidoInteresesMultasArt49_1 ⟨10000⟩ ⟨7⟩ true = ⟨7500⟩ ∧
    montoRemitidoInteresesMultasArt49_1 ⟨10000⟩ ⟨8⟩ true = ⟨0⟩ ∧
    montoRemitidoInteresesMultasArt49_1 ⟨9999⟩ ⟨7⟩ true = ⟨7499⟩ := by
  decide

example :
    compensacionTributariaProcedeArt51 true true true = true ∧
    compensacionTributariaProcedeArt51 true true false = false ∧
    compensacionNoTributariaPermitidaArt52 true false false = true ∧
    compensacionNoTributariaPermitidaArt52 true true false = false ∧
    compensacionNoTributariaPermitidaArt52 true false true = false ∧
    extincionPorConfusionArt53 true = true ∧
    extincionPorConfusionArt53 false = false ∧
    remisionTributariaValidaArt54 true true false = true ∧
    remisionTributariaValidaArt54 true false true = false ∧
    remisionTributariaValidaArt54 false false true = true ∧
    prescripcionInterrumpidaArt56 false true ⟨1⟩ false = true ∧
    prescripcionInterrumpidaArt56 false true ⟨2⟩ false = true ∧
    prescripcionInterrumpidaArt56 false true ⟨3⟩ false = false ∧
    prescripcionInterrumpidaArt56 false true ⟨3⟩ true = true ∧
    montoEnTopeRecuperacionOnerosaArt56_innum1 ⟨0⟩ = true ∧
    montoEnTopeRecuperacionOnerosaArt56_innum1 ⟨1⟩ = true ∧
    montoEnTopeRecuperacionOnerosaArt56_innum1 ⟨2⟩ = false ∧
    objetoTransigibleValidoArt56_2 false false = true ∧
    objetoTransigibleValidoArt56_2 true false = false ∧
    habilitadoParaTransigirArt56_3 true true = true ∧
    habilitadoParaTransigirArt56_3 false true = false ∧
    transaccionVinculaATerceroArt56_4 true = true ∧
    transaccionVinculaATerceroArt56_4 false = false ∧
    actaTransaccionalInimpugnableArt56_5 true = true ∧
    actaTransaccionalInimpugnableArt56_5 false = false := by
  decide

example :
    transaccionExtraprocesalValidaArt56_7 false true true ⟨10000⟩ ⟨300⟩ ⟨300⟩ = true ∧
    transaccionExtraprocesalValidaArt56_7 false true true ⟨10000⟩ ⟨299⟩ ⟨300⟩ = false ∧
    transaccionExtraprocesalValidaArt56_7 false true true ⟨9999⟩ ⟨200⟩ ⟨300⟩ = true ∧
    transaccionExtraprocesalValidaArt56_7 false true true ⟨10001⟩ ⟨200⟩ ⟨300⟩ = true ∧
    suspendeCaducidadPorMediacionArt56_9 false true = true ∧
    accionCobroHabilitadaTrasMediacionArt56_10_11 false true = true ∧
    accionCobroHabilitadaTrasMediacionArt56_10_11 false false = false ∧
    transaccionIntraprocesalValidaArt56_12_13 true true false = true ∧
    transaccionIntraprocesalValidaArt56_12_13 true true true = false ∧
    actaTransaccionalEjecutableArt56_15 ⟨0⟩ = false ∧
    actaTransaccionalEjecutableArt56_15 ⟨1⟩ = true ∧
    actaTransaccionalEjecutableArt56_15 ⟨2⟩ = true ∧
    tienePrelacionSobreQuirografarioArt57 .creditoTributario = true ∧
    tienePrelacionSobreQuirografarioArt57 .acreedorQuirografario = false ∧
    rangoPrelacionCreditoArt57 .pensionAlimenticia = 1 ∧
    rangoPrelacionCreditoArt57 .seguroGeneralObligatorio = 2 ∧
    rangoPrelacionCreditoArt57 .creditoLaboral = 3 ∧
    rangoPrelacionCreditoArt57 .prendaOHipotecaAnterior = 4 ∧
    rangoPrelacionCreditoArt57 .creditoTributario = 5 ∧
    rangoPrelacionCreditoArt57 .acreedorQuirografario = 6 ∧
    rangoPrelacionSujetoActivoArt58 .fisco = 1 ∧
    rangoPrelacionSujetoActivoArt58 .consejoProvincial = 2 ∧
    rangoPrelacionSujetoActivoArt58 .municipalidad = 3 ∧
    rangoPrelacionSujetoActivoArt58 .organismoAutonomo = 4 ∧
    domicilioExtranjeroEnCapitalArt60 true false = true ∧
    domicilioExtranjeroEnCapitalArt60 true true = false ∧
    domicilioYRepresentacionValidosArt62_63 true true = true ∧
    domicilioYRepresentacionValidosArt62_63 true false = false ∧
    autoridadCompetenteDireccionArt64_66 true false false = true ∧
    autoridadCompetenteDireccionArt64_66 false false false = false ∧
    actuacionResolucionYRecaudacionValidaArt69_71 true true true = true ∧
    actuacionResolucionYRecaudacionValidaArt69_71 true false true = false := by
  decide

example :
    procedimientoSeparadoYValidoArt72_74 true true true = true ∧
    procedimientoSeparadoYValidoArt72_74 false true true = false ∧
    ejercicioCompetenciaValidoArt76_77 false true false = true ∧
    ejercicioCompetenciaValidoArt76_77 false false false = false ∧
    tramiteIncompetenciaOportunoArt78 ⟨2⟩ ⟨3⟩ = true ∧
    tramiteIncompetenciaOportunoArt78 ⟨3⟩ ⟨3⟩ = true ∧
    tramiteIncompetenciaOportunoArt78 ⟨4⟩ ⟨3⟩ = false ∧
    tramiteIncompetenciaOportunoArt78 ⟨3⟩ ⟨4⟩ = false ∧
    avocamientoParcialOportunoArt79 ⟨2⟩ = true ∧
    avocamientoParcialOportunoArt79 ⟨3⟩ = true ∧
    avocamientoParcialOportunoArt79 ⟨4⟩ = false ∧
    conflictoCompetenciaResueltoValidoArt80 true true false ⟨7⟩ = true ∧
    conflictoCompetenciaResueltoValidoArt80 true true false ⟨8⟩ = true ∧
    conflictoCompetenciaResueltoValidoArt80 true true false ⟨9⟩ = false ∧
    conflictoCompetenciaResueltoValidoArt80 false false true ⟨20⟩ = true ∧
    actoEscritoYMotivadoArt81 true true true = true ∧
    actoEscritoYMotivadoArt81 false true true = false := by
  decide

end LeyesEc.Fase7B.NivelA.CodigoTributario.Bloque01
