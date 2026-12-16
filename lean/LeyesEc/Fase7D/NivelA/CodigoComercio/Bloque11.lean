import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque11

Formalización granular integral de las 105 unidades del Bloque11 del
**Código de Comercio del Ecuador** (`codigo-de-comercio`, Arts. 1052–1156):
- Libro VII, Título II, Cap. V, Sec. V: Contrato de pasaje marítimo/fluvial (continuación:
  solidaridad transportador efectivo, objetos de valor, culpa del pasajero, tope 100 SBU,
  reclamo de equipaje en 3 días, irrenunciabilidad y competencia judicial, Arts. 1052–1066)
- Cap. VI: Contrato de remolque marítimo, fluvial y lacustre y remolque-maniobra (Arts. 1067–1075)
- Cap. VII: Riesgos, daños y averías en la navegación: gastos ordinarios, avería simple y
  avería gruesa o común, arribada forzosa, abordajes, naufragios (protesta ante 2 oficiales en
  24 horas, venta tras 1 año), liquidación de averías (48 horas, 90 días, 45 días, mora en 3 días)
  (Arts. 1076–1141)
- Cap. VIII: Servicios prestados a nave u otros bienes en peligro / salvamento marítimo y
  compensación especial ambiental (30 % / 100 % gastos) (Arts. 1142–1156).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque11

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-de-comercio"
def codigoPadre : String := "CodigoComercio"
def bloqueId : String := "Bloque11"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-1052", "art-1053", "art-1054", "art-1055", "art-1056", "art-1057", "art-1058", "art-1059"
  , "art-1060", "art-1061", "art-1062", "art-1063", "art-1064", "art-1065", "art-1066", "art-1067"
  , "art-1068", "art-1069", "art-1070", "art-1071", "art-1072", "art-1073", "art-1074", "art-1075"
  , "art-1076", "art-1077", "art-1078", "art-1079", "art-1080", "art-1081", "art-1082", "art-1083"
  , "art-1084", "art-1085", "art-1086", "art-1087", "art-1088", "art-1089", "art-1090", "art-1091"
  , "art-1092", "art-1093", "art-1094", "art-1095", "art-1096", "art-1097", "art-1098", "art-1099"
  , "art-1100", "art-1101", "art-1102", "art-1103", "art-1104", "art-1105", "art-1106", "art-1107"
  , "art-1108", "art-1109", "art-1110", "art-1111", "art-1112", "art-1113", "art-1114", "art-1115"
  , "art-1116", "art-1117", "art-1118", "art-1119", "art-1120", "art-1121", "art-1122", "art-1123"
  , "art-1124", "art-1125", "art-1126", "art-1127", "art-1128", "art-1129", "art-1130", "art-1131"
  , "art-1132", "art-1133", "art-1134", "art-1135", "art-1136", "art-1137", "art-1138", "art-1139"
  , "art-1140", "art-1141", "art-1142", "art-1143", "art-1144", "art-1145", "art-1146", "art-1147"
  , "art-1148", "art-1149", "art-1150", "art-1151", "art-1152", "art-1153", "art-1154", "art-1155"
  , "art-1156"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ObjetoValorPasajeroArt1055 where
  | dinero
  | documentoNegociable
  | alhaja
  | otroObjetoGranValor
  deriving DecidableEq, Repr, BEq

inductive EfectoCulpaPasajeroArt1056 where
  | sinExencionNiAtenuacion
  | atenuacionJudicial
  | exencionOAtentuacionJudicial
  deriving DecidableEq, Repr, BEq

inductive ForoPasajeArt1066 where
  | domicilioDemandado
  | sedeComercialDemandado
  | lugarIniciacionViaje
  | lugarTerminoViaje
  deriving DecidableEq, Repr, BEq

inductive FuenteRemolqueArt1068 where
  | convencionPartes
  | capituloRemolqueCCom
  | transporteMaritimoMercancias
  deriving DecidableEq, Repr, BEq

inductive FuenteRemolqueManiobraArt1070 where
  | convencionPartes
  | capituloRemolque
  | disposicionesMercantilesCCom
  | codigoCivil
  | normasMaritimasAplicables
  deriving DecidableEq, Repr, BEq

inductive GastoOrdinarioNavegacionArt1077 where
  | pilotajeYPracticaje
  | lanchasYRemolques
  | derechosPortuarios
  | cargaYDescarga
  | otroGastoOrdinario
  deriving DecidableEq, Repr, BEq

inductive ClaseAveriaArt1079 where
  | simpleOParticular
  | gruesaOComun
  deriving DecidableEq, Repr, BEq

inductive NaturalezaAveriaArt1079 where
  | averiaDeGastos
  | averiaDeDanos
  deriving DecidableEq, Repr, BEq

inductive CausaAveriaSimpleArt1083 where
  | fuerzaMayorOCasoFortuito
  | vicioPropio
  | actoCargadorNavieroOTerceros
  | gastoBeneficioExclusivo
  | otroNoCalificableGruesa
  deriving DecidableEq, Repr, BEq

inductive SupuestoAveriaGruesaArt1087 where
  | rescateApresamiento
  | aparejosAnclasCadenasAbandonadas
  | alijeOTrasbordo
  | aberturaDesague
  | reflotamientoEncallada
  | aberturaParaSalvarCarga
  | curacionTripulantesDefensa
  | rescateRehenesTripulacion
  | salarioDetencionFuerzaMayor
  | menoscaboVentaArribadaForzosa
  | gastoLiquidacionAveria
  deriving DecidableEq, Repr, BEq

inductive CalificacionArribadaForzosaArt1103 where
  | legitima
  | ilegitima
  deriving DecidableEq, Repr, BEq

inductive LeyAplicableAbordajeArt1107 where
  | leyAguasJurisdiccionales
  | leyTribunalDemanda
  deriving DecidableEq, Repr, BEq

inductive LugarLiquidacionAveriaArt1120 where
  | puertoDescargaEcuatoriano
  | puertoArribadaExtranjero
  | puertoDestinoCercano
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras (Sec. V Pasaje, Arts. 1052–1066)
-- ============================================================================

/-- Art. 1052 CCom: solidaridad cuando transportador y transportador efectivo son responsables. -/
def responsabilidadSolidariaTransportadoresArt1052
    (responsableTransportador responsableEfectivo : Bool) : Bool :=
  responsableTransportador && responsableEfectivo

/-- Art. 1053 CCom: acuerdos de obligaciones adicionales o renuncia de derechos no obligan al
    transportador efectivo salvo consentimiento expreso por escrito. -/
def acuerdoAplicaATransportadorEfectivoArt1053
    (consentimientoExpresoPorEscrito : Bool) : Bool :=
  consentimientoExpresoPorEscrito

/-- Art. 1054 CCom: subsistencia del derecho de repetición entre transportador y efectivo. -/
def subsisteDerechoRepeticionArt1054 (pagoEnExcesoOPorCuentaOtro : Bool) : Bool :=
  pagoEnExcesoOPorCuentaOtro

/-- Art. 1055 CCom: irresponsabilidad por dinero, documentos negociables, alhajas u objetos de
    gran valor salvo entrega en depósito convenido con el transportador. -/
def responsableObjetosValorArt1055
    (_obj : ObjetoValorPasajeroArt1055) (entregadoEnDepositoConvenido : Bool) : Bool :=
  entregadoEnDepositoConvenido

/-- Art. 1056 CCom: exención o atenuación judicial por culpa o negligencia del pasajero. -/
def evaluarCulpaPasajeroArt1056
    (culpaCausaExclusiva culpaContribuyente : Bool) : EfectoCulpaPasajeroArt1056 :=
  if culpaCausaExclusiva then .exencionOAtentuacionJudicial
  else if culpaContribuyente then .atenuacionJudicial
  else .sinExencionNiAtenuacion

/-- Art. 1057 CCom: tope indemnizatorio de `100` SBU por muerte o incapacidad total y permanente,
    o lesiones según gravedad sin exceder `100` SBU, salvo acciones judiciales de daños y perjuicios. -/
def topeIndemnizacionPasajeroSBUArt1057 : SBU := ⟨100⟩

def montoIndemnizacionDirectaSBUArt1057
    (esMuerteOIncapacidadTotal : Bool) (estimacionLesionSBU : SBU) : SBU :=
  if esMuerteOIncapacidadTotal then topeIndemnizacionPasajeroSBUArt1057
  else ⟨Nat.min estimacionLesionSBU.cantidad topeIndemnizacionPasajeroSBUArt1057.cantidad⟩

def pagoDirectoOJudicialValidoArt1057
    (montoPagadoSBU : SBU) (iniciaAccionJudicialDanos : Bool) : Bool :=
  decide (montoPagadoSBU.cantidad ≤ topeIndemnizacionPasajeroSBUArt1057.cantidad) ||
  iniciaAccionJudicialDanos

/-- Art. 1058 CCom: límites de responsabilidad por equipaje según normas andinas/internacionales,
    salvo pacto expreso por escrito superior. -/
def aplicaLimiteSuperiorEquipajeArt1058
    (pactoExpresoPorEscrito superaLimiteAndinoOInternacional : Bool) : Bool :=
  pactoExpresoPorEscrito && superaLimiteAndinoOInternacional

/-- Art. 1059 CCom: dependiente o agente invoca defensas del transportador si actuó en funciones. -/
def dependientePuedeInvocarDefensasArt1059 (actuoEnEjercicioFunciones : Bool) : Bool :=
  actuoEnEjercicioFunciones

/-- Art. 1060 CCom: límite total en acumulación de reclamaciones entre transportadores y agentes. -/
def acumulacionReclamacionesEnTopeArt1060
    (totalExigible sumaMayorConvenio : CentavosUSD) : Bool :=
  decide (totalExigible.valor ≤ sumaMayorConvenio.valor)

/-- Art. 1061 CCom: pérdida del beneficio de limitación por acto u omisión intencional o con
    conocimiento probable del daño. -/
def conservaBeneficioLimitacionArt1061 (actoIntencionalODoloEventual : Bool) : Bool :=
  !actoIntencionalODoloEventual

/-- Art. 1062 CCom: presunción de devolución íntegra de equipaje salvo reclamo escrito al entregar
    o dentro de los `3` días siguientes; la falta de formulario duplicado priva de presunción y límite. -/
def plazoReclamoEquipajeDiasArt1062 : Dias := ⟨3⟩

def presuncionBuenEstadoEquipajeArt1062
    (entregoFormularioDuplicado reclamoEscritoRealizado : Bool)
    (diasDesdeDesembarco : Dias) : Bool :=
  if !entregoFormularioDuplicado then false
  else if reclamoEscritoRealizado &&
          diasDesdeDesembarco.valor ≤ plazoReclamoEquipajeDiasArt1062.valor then false
  else true

/-- Art. 1063 CCom: exclusión de presunción si hubo examen conjunto y reclamo al devolver equipaje. -/
def presuncionExcluidaPorExamenConjuntoArt1063
    (examenConjuntoEnDevolucion reclamoEnEseActo : Bool) : Bool :=
  examenConjuntoEnDevolucion && reclamoEnEseActo

/-- Art. 1064 CCom: conservación del derecho a limitar responsabilidad conforme a la sección. -/
def conservaDerechoLimitarArt1064 (cumpleRequisitosSeccion : Bool) : Bool :=
  cumpleRequisitosSeccion

/-- Art. 1065 CCom: irrenunciabilidad en transporte comercial, nulidad de exoneración sin afectar
    validez contractual, y exigencia de probar culpa en transporte gratuito. -/
def estipulacionBoletoValidaArt1065
    (eximeResponsabilidad aumentaDerechosPasajero : Bool) : Bool :=
  !eximeResponsabilidad && (aumentaDerechosPasajero || !eximeResponsabilidad)

def contratoPasajeSubsistePeseNulidadClausulaArt1065 (contratoPrincipalValido : Bool) : Bool :=
  contratoPrincipalValido

def responsableTransporteGratuitoArt1065
    (esTransporteGratuito proboCulpaONegligencia : Bool) : Bool :=
  if esTransporteGratuito then proboCulpaONegligencia else true

/-- Art. 1066 CCom: competencia territorial a elección del demandante. -/
def foroCompetentePasajeArt1066 (eleccion : ForoPasajeArt1066) : Bool :=
  match eleccion with
  | .domicilioDemandado => true
  | .sedeComercialDemandado => true
  | .lugarIniciacionViaje => true
  | .lugarTerminoViaje => true

-- ============================================================================
-- 3. Reglas ejecutables puras (Cap. VI Remolque, Arts. 1067–1075)
-- ============================================================================

/-- Art. 1067 CCom: definición de operación de remolque bajo dirección del capitán remolcador. -/
def esContratoRemolqueArt1067
    (trasladoPorAgua bajoDireccionCapitanRemolcadora suministraTraccion : Bool) : Bool :=
  trasladoPorAgua && bajoDireccionCapitanRemolcadora && suministraTraccion

/-- Art. 1068 CCom: prelación normativa del contrato de remolque. -/
def fuenteAplicableRemolqueArt1068
    (hayConvenio reguladoEnCapVI : Bool) : FuenteRemolqueArt1068 :=
  if hayConvenio then .convencionPartes
  else if reguladoEnCapVI then .capituloRemolqueCCom
  else .transporteMaritimoMercancias

/-- Art. 1069 CCom: remolque-maniobra y dirección de la nave remolcadora salvo pacto en bitácoras. -/
def esRemolqueManiobraArt1069
    (facilitaEntradaSalidaPuerto atraqueODesatraque cargaODescarga : Bool) : Bool :=
  facilitaEntradaSalidaPuerto || atraqueODesatraque || cargaODescarga

def direccionManiobraEnRemolcadoraArt1069
    (acuerdoExpresoContrarioEnBitacoras : Bool) : Bool :=
  !acuerdoExpresoContrarioEnBitacoras

/-- Art. 1070 CCom: orden de fuentes supletorias del remolque-maniobra. -/
def fuenteSupletoriaManiobraArt1070
    (hayConvenio hayCapVI hayCCom hayCC : Bool) : FuenteRemolqueManiobraArt1070 :=
  if hayConvenio then .convencionPartes
  else if hayCapVI then .capituloRemolque
  else if hayCCom then .disposicionesMercantilesCCom
  else if hayCC then .codigoCivil
  else .normasMaritimasAplicables

/-- Art. 1071 CCom: operatividad, navegabilidad y dotación mínima de la nave remolcadora. -/
def remolcadoraOperativaArt1071
    (enBuenasCondicionesNavegabilidad equipadaYTripuladaSegunCertificado aptaParaContrato : Bool) : Bool :=
  enBuenasCondicionesNavegabilidad && equipadaYTripuladaSegunCertificado && aptaParaContrato

/-- Art. 1072 CCom: convoy como unidad frente a abordaje ajeno bajo dirección remolcadora y repetición. -/
def convoyUnidadAbordajeArt1072
    (abordajeConNaveAjena direccionEnRemolcadora : Bool) : Bool :=
  abordajeConNaveAjena && direccionEnRemolcadora

def repeticionRemolcadaArt1072
    (convoyUnidad pagoAlTercero : Bool) : Bool :=
  convoyUnidad && pagoAlTercero

/-- Art. 1073 CCom: nulidad de cláusulas exoneratorias por inobservancia de precauciones mutuas. -/
def clausulaExoneracionRemolqueValidaArt1073 (porInobservanciaPrecauciones : Bool) : Bool :=
  !porInobservanciaPrecauciones

/-- Art. 1074 CCom: vigencia temporal presunta del remolque-maniobra. -/
def remolqueManiobraActivoArt1074
    (inicioOperacionesPreparatorias dispuestoTerminoORetiro : Bool) : Bool :=
  inicioOperacionesPreparatorias && !dispuestoTerminoORetiro

/-- Art. 1075 CCom: derecho a remuneración de salvamento por peligro sobreviniente excepcional. -/
def derechoSalvamentoEnRemolqueArt1075
    (situacionPeligroSobreviniente fueraObligacionesNormales : Bool) : Bool :=
  situacionPeligroSobreviniente && fueraObligacionesNormales

-- ============================================================================
-- 4. Reglas ejecutables puras (Cap. VII Riesgos y Averías, Arts. 1076–1141)
-- ============================================================================

/-- Art. 1076 CCom: definición de avería por daño en expedición o gasto extraordinario de conservación. -/
def constituyeAveriaArt1076
    (danoNaveOCargaEnExpedicion gastoExtraordinarioConservacion : Bool) : Bool :=
  danoNaveOCargaEnExpedicion || gastoExtraordinarioConservacion

/-- Art. 1077 CCom: exclusión de gastos ordinarios del concepto de avería. -/
def gastoOrdinarioEsAveriaArt1077 (_g : GastoOrdinarioNavegacionArt1077) : Bool :=
  false

/-- Art. 1078 CCom: gastos ordinarios a cargo del transportador o fletante salvo regla o pacto. -/
def gastoOrdinarioCargoTransportadorArt1078 (otraReglaOAcuerdoContrario : Bool) : Bool :=
  !otraReglaOAcuerdoContrario

/-- Art. 1079 CCom: clasificación de averías por clase y naturaleza. -/
def esAveriaClasificadaArt1079
    (clase : ClaseAveriaArt1079) (nat : NaturalezaAveriaArt1079) : Bool :=
  match clase, nat with
  | .simpleOParticular, .averiaDeGastos => true
  | .simpleOParticular, .averiaDeDanos => true
  | .gruesaOComun, .averiaDeGastos => true
  | .gruesaOComun, .averiaDeDanos => true

/-- Art. 1080 CCom: aplicación supletoria del Cap. VII a falta de estipulación expresa. -/
def aplicaReglasCapituloAveriasArt1080 (existeEstipulacionExpresa : Bool) : Bool :=
  !existeEstipulacionExpresa

/-- Art. 1081 CCom: arreglo de averías fuera del Ecuador regido por ley y usos del lugar. -/
def aplicaLeyLugarArregloAveriaArt1081 (arregloFueraEcuador : Bool) : Bool :=
  arregloFueraEcuador

/-- Art. 1082 CCom: concepto general de avería y observancia supletoria del capítulo. -/
def esAveriaExpedicionArt1082
    (gastoExtraordinarioConservacion danoNaveSalidaArribo danoCargaEmbarqueDescarga : Bool) : Bool :=
  gastoExtraordinarioConservacion || danoNaveSalidaArribo || danoCargaEmbarqueDescarga

/-- Art. 1083 CCom: causales de avería simple o particular. -/
def esAveriaSimpleArt1083 (causa : CausaAveriaSimpleArt1083) : Bool :=
  match causa with
  | .fuerzaMayorOCasoFortuito => true
  | .vicioPropio => true
  | .actoCargadorNavieroOTerceros => true
  | .gastoBeneficioExclusivo => true
  | .otroNoCalificableGruesa => true

/-- Art. 1084 CCom: propietario de la cosa afectada soporta la avería simple. -/
def propietarioSoportaAveriaSimpleArt1084 (esPropietarioCosaAfectada : Bool) : Bool :=
  esPropietarioCosaAfectada

/-- Art. 1085 CCom: dueño de la cosa causante asume responsabilidad de avería simple. -/
def asumeResponsabilidadAveriaSimpleArt1085 (cosaDioLugarGastoODano : Bool) : Bool :=
  cosaDioLugarGastoODano

/-- Art. 1086 CCom: validez de sistemas internacionales o privados mencionados en títulos escritos. -/
def sistemaLiquidacionPactadoValidoArt1086
    (comunAcuerdo mencionEspecificaEnTitulo : Bool) : Bool :=
  comunAcuerdo && mencionEspecificaEnTitulo

/-- Art. 1087 CCom: avería gruesa o común exige acto deliberado para salvar de riesgo conocido y efectivo. -/
def esAveriaGruesaArt1087
    (causadoDeliberadamente riesgoConocidoYEfectivo : Bool)
    (_supuesto : SupuestoAveriaGruesaArt1087) : Bool :=
  causadoDeliberadamente && riesgoConocidoYEfectivo

/-- Art. 1088 CCom: libertad de pacto sobre normas de calificación, liquidación y repartición. -/
def pactoNormasAveriaGruesaValidoArt1088 (existeAcuerdoPartes : Bool) : Bool :=
  existeAcuerdoPartes

/-- Art. 1089 CCom: decisión exclusiva del capitán o sustituto para adoptar avería gruesa. -/
def decisionAveriaGruesaValidaArt1089 (decidioCapitanOSustituto : Bool) : Bool :=
  decidioCapitanOSustituto

/-- Art. 1090 CCom: constancia en bitácora de fecha, hora, lugar, medidas y fundamentos. -/
def registroBitacoraAveriaGruesaValidoArt1090
    (constaFechaHoraLugar constanMedidasYFundamentos : Bool) : Bool :=
  constaFechaHoraLugar && constanMedidasYFundamentos

/-- Art. 1091 CCom: ratificación en primer puerto ante notario/autoridad marítima o cónsul/tribunal. -/
def ratificacionAveriaGruesaValidaArt1091
    (puertoEcuatoriano ratificoAnteNotario informoAutoridadMaritima
     ratificoExtranjeroConsulONotarioOTribunal : Bool) : Bool :=
  if puertoEcuatoriano then ratificoAnteNotario && informoAutoridadMaritima
  else ratificoExtranjeroConsulONotarioOTribunal

/-- Art. 1092 CCom: admisión exclusiva de daños/gastos directos y exclusión de demoras e indirectos. -/
def admisibleEnAveriaGruesaArt1092
    (consecuenciaDirectaOInteresLiquidacion esDanoPorDemoraOIndirecto : Bool) : Bool :=
  consecuenciaDirectaOInteresLiquidacion && !esDanoPorDemoraOIndirecto

/-- Art. 1093 CCom: gastos de evitación admisibles hasta el límite del daño evitado o gasto economizado. -/
def montoAdmisibleGastoEvitacionArt1093
    (gastoIncurrido danoOGastoEvitado : CentavosUSD) : CentavosUSD :=
  ⟨Nat.min gastoIncurrido.valor danoOGastoEvitado.valor⟩

/-- Art. 1094 CCom: carga de la prueba de daño o gasto en quien reclama su admisión. -/
def cargaPruebaAveriaGruesaCumplidaArt1094 (esReclamante proboDanoOGasto : Bool) : Bool :=
  esReclamante && proboDanoOGasto

/-- Art. 1095 CCom: contribución proporcional entre nave, flete y mercancías existentes. -/
def contribucionProporcionalAveriaGruesaArt1095
    (valorBien totalMasaContribuyente montoAveria : Nat) : Nat :=
  if totalMasaContribuyente == 0 then 0
  else (valorBien * montoAveria) / totalMasaContribuyente

/-- Art. 1096 CCom: procedencia de liquidación pese a culpa de parte, salvo acciones de regreso. -/
def procedeLiquidacionPeseACulpaArt1096 (hayAveriaGruesa : Bool) : Bool :=
  hayAveriaGruesa

/-- Art. 1097 CCom: liquidación según valores en fecha y lugar de término salvo acuerdo. -/
def liquidaSegunValoresTerminoArt1097
    (existeAcuerdoDistinto enFechaYLugarTermino : Bool) : Bool :=
  existeAcuerdoDistinto || enFechaYLugarTermino

/-- Art. 1098 CCom: designación de peritos liquidadores (liquidador de seguros ecuatoriano en Ecuador). -/
def designacionLiquidadorValidaArt1098
    (huboAcuerdo puertoEcuatoriano esLiquidadorSegurosEcuatoriano nombradoPorJuez : Bool) : Bool :=
  if huboAcuerdo then true
  else if puertoEcuatoriano then nombradoPorJuez && esLiquidadorSegurosEcuatoriano
  else nombradoPorJuez

/-- Art. 1099 CCom: mercaderías aún no embarcadas no contribuyen a pérdidas de la nave. -/
def mercaderiaNoEmbarcadaContribuyeArt1099 (estaEmbarcada : Bool) : Bool :=
  estaEmbarcada

/-- Art. 1100 CCom: contribución de efectos salvados del primer riesgo si perece luego la nave,
    deducidos gastos de salvamento; efectos arrojados no contribuyen a daños posteriores. -/
def valorContribuyenteSalvadoPrimerRiesgoArt1100
    (valorEstadoActual gastosSalvamento : CentavosUSD) (esEfectoArrojado : Bool) : CentavosUSD :=
  if esEfectoArrojado then ⟨0⟩
  else ⟨valorEstadoActual.valor - gastosSalvamento.valor⟩

/-- Art. 1101 CCom: privilegio marítimo de haberes del capitán y tripulación sobre la contribución. -/
def tienePrivilegioMaritimoHaberesArt1101 (esCapitanOTripulacion : Bool) : Bool :=
  esCapitanOTripulacion

/-- Art. 1102 CCom: definición de arribada forzosa respecto del puerto de zarpe. -/
def esArribadaForzosaArt1102
    (entradaNecesaria puertoDistintoDelPrefijadoEnZarpe : Bool) : Bool :=
  entradaNecesaria && puertoDistintoDelPrefijadoEnZarpe

/-- Art. 1103 CCom: arribada forzosa legítima (caso fortuito/fuerza mayor) vs ilegítima (culpa/dolo). -/
def calificarArribadaForzosaArt1103
    (casoFortuitoOFuerzaMayor doloNegligenciaOImpericiaCapitan : Bool) :
    CalificacionArribadaForzosaArt1103 :=
  if casoFortuitoOFuerzaMayor && !doloNegligenciaOImpericiaCapitan then .legitima
  else .ilegitima

/-- Art. 1104 CCom: gastos de arribada forzosa como avería gruesa solo si hay interés común. -/
def gastosArribadaSonAveriaGruesaArt1104 (interesComunNaveCargaYFlete : Bool) : Bool :=
  interesComunNaveCargaYFlete

/-- Art. 1105 CCom: ámbito de abordajes por colisión o desplazamiento en cualquier vía navegable. -/
def aplicaReglasAbordajeArt1105
    (colisionEntreNaves danoPorDesplazamientoSinColision enViaNavegable : Bool) : Bool :=
  enViaNavegable && (colisionEntreNaves || danoPorDesplazamientoSinColision)

/-- Art. 1106 CCom: aplicación de reglas de abordaje a naves de un mismo dueño o administración. -/
def aplicaAbordajeMismoDuenoArt1106 (mismoDuenoOMismaAdministracion : Bool) : Bool :=
  mismoDuenoOMismaAdministracion

/-- Art. 1107 CCom: ley aplicable al abordaje según ocurra en aguas jurisdiccionales o no. -/
def leyAplicableAbordajeArt1107 (enAguasJurisdiccionalesEstado : Bool) : LeyAplicableAbordajeArt1107 :=
  if enAguasJurisdiccionalesEstado then .leyAguasJurisdiccionales
  else .leyTribunalDemanda

/-- Art. 1108 CCom: competencia civil electiva en caso de abordaje. -/
def foroCivilAbordajeCompetenteArt1108
    (domicilioDemandado puertoRefugioORetencionEmbargoSecuestro : Bool) : Bool :=
  domicilioDemandado || puertoRefugioORetencionEmbargoSecuestro

/-- Art. 1109 CCom: soporte individual en abordaje fortuito o de causa dudosa. -/
def soportaDanosPropiosAbordajeArt1109
    (fuerzaMayorOCasoFortuito dudaSobreCausa : Bool) : Bool :=
  fuerzaMayorOCasoFortuito || dudaSobreCausa

/-- Art. 1110 CCom: responsabilidad del armador por culpa o dolo de capitán, piloto o tripulación. -/
def armadorRespondeAbordajeArt1110
    (culpaODoloCapitanPilotoPracticoOTripulacion : Bool) : Bool :=
  culpaODoloCapitanPilotoPracticoOTripulacion

/-- Art. 1111 CCom: distribución proporcional de perjuicios en abordaje de culpa concurrente. -/
def cuotaPerjuicioAbordajeConcurrenteArt1111
    (totalPerjuicios : CentavosUSD) (culpaAsignadaBps : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase totalPerjuicios.valor culpaAsignadaBps⟩

/-- Art. 1112 CCom: solidaridad solo por muerte o lesiones; sin solidaridad en daños de cargamento,
    con derecho de repetición por exceso sobre porcentaje de culpa. -/
def solidaridadAbordajeAplicaArt1112 (esMuerteOLesiones : Bool) : Bool :=
  esMuerteOLesiones

def excesoRepetibleAbordajeArt1112 (pagado cuotaPropia : CentavosUSD) : CentavosUSD :=
  ⟨pagado.valor - cuotaPropia.valor⟩

/-- Art. 1113 CCom: presunción iuris tantum de hechos establecidos en sumario marítimo definitivo. -/
def presuncionHechosSumarioMaritimoArt1113
    (resolucionDefinitivaSumario pruebaEnContrario : Bool) : Bool :=
  resolucionDefinitivaSumario && !pruebaEnContrario

/-- Art. 1114 CCom: presunción de naufragio posterior como consecuencia del abordaje. -/
def naufragioPresuntoPorAbordajeArt1114
    (abordadaPreviamente naufragoEnRuta pruebaEnContrario : Bool) : Bool :=
  abordadaPreviamente && naufragoEnRuta && !pruebaEnContrario

/-- Art. 1115 CCom: atribución proporcional de restos salvados del naufragio o encalladura. -/
def cuotaRestosNaufragioArt1115
    (valorRestosSalvados : CentavosUSD) (participacionDuenoBps : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase valorRestosSalvados.valor participacionDuenoBps⟩

/-- Art. 1116 CCom: afectación preferente de objetos salvados al pago de gastos de salvamento. -/
def entregaObjetosSalvadosAutorizadaArt1116 (gastosSalvamentoSatisfechos : Bool) : Bool :=
  gastosSalvamentoSatisfechos

/-- Art. 1117 CCom: navegación en conserva; protesta ante al menos `2` oficiales de mar ratificada
    dentro de `24` horas de llegada al primer puerto; prioridad a objetos de más valor/menos volumen. -/
def minOficialesProtestaConservaArt1117 : Nat := 2
def plazoRatificacionProtestaHorasArt1117 : Horas := ⟨24⟩

def protestaNaufragioConservaValidaArt1117
    (negativaSinJustaCausa numOficiales : Nat) (horasDesdeLlegadaPrimerPuerto : Horas) : Bool :=
  negativaSinJustaCausa == 1 &&
  decide (numOficiales ≥ minOficialesProtestaConservaArt1117) &&
  decide (horasDesdeLlegadaPrimerPuerto.valor ≤ plazoRatificacionProtestaHorasArt1117.valor)

/-- Art. 1118 CCom: arribada de nave recolectora al puerto de consignación condicionada a
    consentimiento y ausencia de guerra o peligro portuario. -/
def arribadaEntregaSalvadosPermitidaArt1118
    (consientenCargadoresYOficialesYPasajeros tiempoDeGuerra puertoAccesoPeligroso : Bool) : Bool :=
  consientenCargadoresYOficialesYPasajeros && !tiempoDeGuerra && !puertoAccesoPeligroso

/-- Art. 1119 CCom: venta por autoridad competente de carga salvada por impago, peligro de
    conservación, o tras `1` año sin averiguar legítimos dueños. -/
def plazoAveriguacionDuenosAniosArt1119 : Anios := ⟨1⟩

def procedeVentaCargaSalvadaArt1119
    (nadieSatisfaceGastosYFletes conservacionPeligrosa duenosDesconocidos : Bool)
    (aniosTranscurridos : Anios) : Bool :=
  nadieSatisfaceGastosYFletes || conservacionPeligrosa ||
  (duenosDesconocidos && decide (aniosTranscurridos.valor ≥ plazoAveriguacionDuenosAniosArt1119.valor))

/-- Art. 1120 CCom: lugar de justificación y liquidación de averías a falta de convenio. -/
def determinarLugarLiquidacionArt1120
    (fueraAguasEcuatorianasOVentaArribada cercaPuertoDestino : Bool) :
    LugarLiquidacionAveriaArt1120 :=
  if cercaPuertoDestino then .puertoDestinoCercano
  else if fueraAguasEcuatorianasOVentaArribada then .puertoArribadaExtranjero
  else .puertoDescargaEcuatoriano

/-- Art. 1121 CCom: separación exacta en tasaciones de averías simples, gruesas y vicio propio. -/
def tasacionSeparadaAveriasValidaArt1121
    (separaSimpleYGruesa separaNaveYCarga separaVicioPropio : Bool) : Bool :=
  separaSimpleYGruesa && separaNaveYCarga && separaVicioPropio

/-- Art. 1122 CCom: convocatoria del capitán dentro de las `48` horas siguientes a la llegada al puerto. -/
def plazoConvocatoriaLiquidacionHorasArt1122 : Horas := ⟨48⟩

def convocatoriaCapitanEnPlazoArt1122 (horasDesdeLlegada : Horas) : Bool :=
  decide (horasDesdeLlegada.valor ≤ plazoConvocatoriaLiquidacionHorasArt1122.valor)

/-- Art. 1123 CCom: petición de interesado para declarar avería gruesa dentro de `90` días desde descarga. -/
def plazoPeticionDeclaracionAveriaDiasArt1123 : Dias := ⟨90⟩

def peticionDeclaracionAveriaEnTerminoArt1123 (diasDesdeFinDescarga : Dias) : Bool :=
  decide (diasDesdeFinDescarga.valor ≤ plazoPeticionDeclaracionAveriaDiasArt1123.valor)

/-- Art. 1124 CCom: objeción de legitimidad de avería gruesa declarada dentro de `45` días. -/
def plazoObjecionLegitimidadDiasArt1124 : Dias := ⟨45⟩

def puedeObjetarLegitimidadAveriaArt1124 (diasDesdeComunicacionOCompromiso : Dias) : Bool :=
  decide (diasDesdeComunicacionOCompromiso.valor ≤ plazoObjecionLegitimidadDiasArt1124.valor)

/-- Art. 1125 CCom: partes necesarias en juicio arbitral de impugnación de avería gruesa. -/
def esParteNecesariaImpugnacionArt1125
    (esImpugnante esArmadorNaveAfectada esSolicitanteDeclaracion : Bool) : Bool :=
  esImpugnante || esArmadorNaveAfectada || esSolicitanteDeclaracion

/-- Art. 1126 CCom: reconocimiento de daño oculto en mercaderías dentro de `48` horas tras descarga. -/
def plazoReconocimientoDanoOcultoHorasArt1126 : Horas := ⟨48⟩

def reconocimientoMercaderiaValidoArt1126
    (danoPerceptibleASimpleVista verificadoAntesEntrega : Bool)
    (horasTrasDescarga : Horas) : Bool :=
  if danoPerceptibleASimpleVista then verificadoAntesEntrega
  else decide (horasTrasDescarga.valor ≤ plazoReconocimientoDanoOcultoHorasArt1126.valor)

/-- Art. 1127 CCom: las impugnaciones de legitimidad no suspenden el trámite de liquidación. -/
def liquidacionContinuaPeseImpugnacionArt1127 (_hayImpugnacionLegitimidad : Bool) : Bool :=
  true

/-- Art. 1128 CCom: descuento de nuevo a viejo en implementos/aparejos, exceptuadas anclas y cadenas. -/
def aplicaDescuentoNuevoAViejoArt1128
    (esImplementoOAparejo esAnclaOCadena : Bool) : Bool :=
  esImplementoOAparejo && !esAnclaOCadena

/-- Art. 1129 CCom: paso del expediente al liquidador tras avalúo y aprobación de reparaciones. -/
def procedeDistribucionLiquidadorArt1129
    (avaluoPericialRealizado cuentasReparacionAprobadasONoNecesarias : Bool) : Bool :=
  avaluoPericialRealizado && cuentasReparacionAprobadasONoNecesarias

/-- Art. 1130 CCom: determinación del total de la masa contribuyente (carga + nave + flete neto). -/
def masaContribuyenteTotalArt1130
    (valorCargamento valorNave fleteBruto salariosYAlimentosTripulacion : CentavosUSD) :
    CentavosUSD :=
  ⟨valorCargamento.valor + valorNave.valor + (fleteBruto.valor - salariosYAlimentosTripulacion.valor)⟩

/-- Art. 1131 CCom: obligación de aseguradores de nave, flete y carga de pagar la avería gruesa. -/
def aseguradorObligadoAveriaGruesaArt1131 (interesAseguradoContribuye : Bool) : Bool :=
  interesAseguradoContribuye

/-- Art. 1132 CCom: pérdida de nave en el mismo riesgo extingue obligación de contribución. -/
def hayContribucionTrasPerdidaMismoRiesgoArt1132 (navePerdioEnMismoRiesgo : Bool) : Bool :=
  !navePerdioEnMismoRiesgo

/-- Art. 1133 CCom: afectación de efectos salvados del primer riesgo ante pérdida en accidente posterior. -/
def valorAfectoAccidentePosteriorArt1133
    (salvadoPrimerRiesgo perdidoEnSegundoAccidente : Bool)
    (valorActual gastosSalvamento : CentavosUSD) : CentavosUSD :=
  if salvadoPrimerRiesgo && perdidoEnSegundoAccidente then
    ⟨valorActual.valor - gastosSalvamento.valor⟩
  else ⟨0⟩

/-- Art. 1134 CCom: pérdida o robo posterior de carga tras daño de aparejos salvo hecho del dueño. -/
def exigeContribucionMercaderiaRobadaArt1134
    (perdidaORoboPorHechoDuenoOConsignatario : Bool) : Bool :=
  perdidaORoboPorHechoDuenoOConsignatario

/-- Art. 1135 CCom: restitución de indemnización si el dueño recobra las mercaderías arrojadas. -/
def montoRestitucionMercaderiaRecobradaArt1135
    (indemnizacionPercibida perjuicioEchazon gastosRecobro : CentavosUSD) : CentavosUSD :=
  ⟨indemnizacionPercibida.valor - (perjuicioEchazon.valor + gastosRecobro.valor)⟩

/-- Art. 1136 CCom: dueño que recobra sin reclamar indemnización no contribuye a averías posteriores. -/
def contribuyeAveriasPosterioresTrasRecobroArt1136 (reclamoIndemnizacion : Bool) : Bool :=
  reclamoIndemnizacion

/-- Art. 1137 CCom: validez de la repartición sujeta a conformidad o aprobación judicial previa audiencia. -/
def reparticionAveriaValidaArt1137
    (conformidadInteresados aprobacionTribunalConAudiencia : Bool) : Bool :=
  conformidadInteresados || aprobacionTribunalConAudiencia

/-- Art. 1138 CCom: responsabilidad del capitán por morosidad o negligencia en cobro del repartimiento. -/
def capitanRespondeCobroRepartimientoArt1138
    (liquidacionAprobada morosidadONegligenciaCapitan : Bool) : Bool :=
  liquidacionAprobada && morosidadONegligenciaCapitan

/-- Art. 1139 CCom: ejecución contra efectos salvados si no se paga en `3` días tras requerimiento. -/
def plazoPagoRepartimientoDiasArt1139 : Dias := ⟨3⟩

def procedeEjecucionEfectosSalvadosArt1139
    (pagoEfectuado : Bool) (diasDesdeRequerimiento : Dias) : Bool :=
  !pagoEfectuado && decide (diasDesdeRequerimiento.valor > plazoPagoRepartimientoDiasArt1139.valor)

/-- Art. 1140 CCom: facultad de diferir entrega de efectos salvados sin fianza suficiente ni pago. -/
def puedeDiferirEntregaEfectosArt1140 (dioFianzaSuficiente verificoPago : Bool) : Bool :=
  !dioFianzaSuficiente && !verificoPago

/-- Art. 1141 CCom: reconocimiento y evaluación pericial de averías simples. -/
def evaluacionAveriaSimpleValidaArt1141 (evaluadaPorPeritosNombrados : Bool) : Bool :=
  evaluadaPorPeritosNombrados

-- ============================================================================
-- 5. Reglas ejecutables puras (Cap. VIII Salvamento y Compensación, Arts. 1142–1156)
-- ============================================================================

/-- Art. 1142 CCom: prohibición de retirar nave o bienes salvados del primer puerto sin fianza o venia. -/
def puedeRetirarNaveSalvadaDePuertoArt1142
    (consentimientoRescatador fianzaSuficienteConstituida : Bool) : Bool :=
  consentimientoRescatador || fianzaSuficienteConstituida

/-- Art. 1143 CCom: ámbito de aplicación de las normas de salvamento y exclusiones públicas/náufragas. -/
def aplicaReglasSalvamentoArt1143
    (contratoDisponeContrario esNaveGuerraOPublicaOficial esRemocionRestosNaufragos : Bool) : Bool :=
  !contratoDisponeContrario && !esNaveGuerraOPublicaOficial && !esRemocionRestosNaufragos

/-- Art. 1144 CCom: causales para dejar sin efecto o modificar convenio de salvamento. -/
def contratoSalvamentoModificableArt1144
    (presionOEnganoYNoEquitativo pagoExcesivoODemasiadoBajo : Bool) : Bool :=
  presionOEnganoYNoEquitativo || pagoExcesivoODemasiadoBajo

/-- Art. 1145 CCom: deberes del armador, dueño y capitán de nave en peligro. -/
def cumpleDeberesNaveEnPeligroArt1145
    (adoptoMedidasYCoopero pidioAsistenciaSiObstaculoOPeligro aceptoOtroRescatadorSiNecesario : Bool) :
    Bool :=
  adoptoMedidasYCoopero && pidioAsistenciaSiObstaculoOPeligro && aceptoOtroRescatadorSiNecesario

/-- Art. 1146 CCom: deber del dueño de aceptar restitución en lugar seguro tras término de labor. -/
def obligadoAceptarRestitucionSalvadosArt1146
    (llevadosALugarSeguro laborRazonablementeTerminada : Bool) : Bool :=
  llevadosALugarSeguro && laborRazonablementeTerminada

/-- Art. 1147 CCom: preservación de remuneración del rescatador ante intervención adicional innecesaria. -/
def remuneracionAfectadaPorOtroAsistenteArt1147
    (intervencionSolicitadaEraNecesaria : Bool) : Bool :=
  intervencionSolicitadaEraNecesaria

/-- Art. 1148 CCom: procedencia de remuneración por auxilio en peligro o prevención ambiental. -/
def generaDerechoRemuneracionAsistenciaArt1148
    (auxilioNaveOBienesEnPeligro prevenirOAtentuarDanoAmbiental : Bool) : Bool :=
  auxilioNaveOBienesEnPeligro || prevenirOAtentuarDanoAmbiental

/-- Art. 1149 CCom: requisito de resultado útil para remuneración salvo pacto expreso en contrario. -/
def tieneDerechoRemuneracionSalvamentoArt1149
    (tuvoResultadoUtil convenioExpresoSinResultado : Bool) : Bool :=
  tuvoResultadoUtil || convenioExpresoSinResultado

/-- Art. 1151 CCom: tope de remuneración de salvamento igual al valor de los bienes asistidos. -/
def remuneracionDentroTopeBienesArt1151
    (remuneracion valorBienesAsistidosAlTermino : CentavosUSD) : Bool :=
  decide (remuneracion.valor ≤ valorBienesAsistidosAlTermino.valor)

/-- Art. 1152 CCom: compensación especial equivalente a gastos cuando nave/carga amenazaba daño
    ambiental y recompensa normal resultó inferior a dicha compensación. -/
def procedeCompensacionEspecialAmbientalArt1152
    (amenazaDanoAmbiental : Bool) (recompensaNormal gastosRescatador : CentavosUSD) : Bool :=
  amenazaDanoAmbiental && decide (recompensaNormal.valor < gastosRescatador.valor)

/-- Art. 1153 CCom: incremento de compensación especial hasta `30 %` (`3000` bps) de gastos si
    evitó o redujo daños ambientales, o hasta `100 %` (`10000` bps) por equidad judicial. -/
def maxIncrementoOrdinarioBpsArt1153 : PuntosBase := ⟨3000⟩
def maxIncrementoJudicialBpsArt1153 : PuntosBase := ⟨10000⟩

def topeIncrementoCompensacionEspecialArt1153
    (gastosRescatador : CentavosUSD) (incrementoEquitativoTribunal : Bool) : CentavosUSD :=
  if incrementoEquitativoTribunal then
    ⟨aplicarPuntosBase gastosRescatador.valor maxIncrementoJudicialBpsArt1153⟩
  else
    ⟨aplicarPuntosBase gastosRescatador.valor maxIncrementoOrdinarioBpsArt1153⟩

/-- Art. 1154 CCom: cálculo de gastos del rescatador (personales razonables + equipo/personal). -/
def gastosRescatadorComputablesArt1154
    (gastosPersonalesRazonables cantidadEquipoYPersonal : CentavosUSD)
    (efectivamenteEmpleados : Bool) : CentavosUSD :=
  if efectivamenteEmpleados then ⟨gastosPersonalesRazonables.valor + cantidadEquipoYPersonal.valor⟩
  else gastosPersonalesRazonables

/-- Art. 1155 CCom: privación total o parcial de compensación especial por negligencia ambiental. -/
def privacionCompensacionPorNegligenciaArt1155
    (negligenciaRescatador noEvitoNiRedujoDanoAmbiental : Bool) : Bool :=
  negligenciaRescatador && noEvitoNiRedujoDanoAmbiental

/-- Art. 1156 CCom: conservación del derecho de repetición del propietario de la nave. -/
def subsisteRepeticionPropietarioArt1156 (pagoEfectuadoPorPropietario : Bool) : Bool :=
  pagoEfectuadoPorPropietario

-- ============================================================================
-- 6. Clasificación 100 % exhaustiva del Bloque11 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-1052", categoria := .regla_determinista, resumen := "Solidaridad legal entre transportador y transportador efectivo cuando ambos son responsables.", funcionesAsociadas := ["responsabilidadSolidariaTransportadoresArt1052"] }
  , { unidadId := "art-1053", categoria := .regla_derrotable, resumen := "Inoponibilidad de acuerdos adicionales al transportador efectivo salvo consentimiento expreso por escrito.", funcionesAsociadas := ["acuerdoAplicaATransportadorEfectivoArt1053"] }
  , { unidadId := "art-1054", categoria := .regla_determinista, resumen := "Subsistencia del derecho de repetición entre transportador y transportador efectivo.", funcionesAsociadas := ["subsisteDerechoRepeticionArt1054"] }
  , { unidadId := "art-1055", categoria := .regla_derrotable, resumen := "Irresponsabilidad por dinero, títulos, alhajas y objetos valiosos salvo depósito convenido.", funcionesAsociadas := ["ObjetoValorPasajeroArt1055", "responsableObjetosValorArt1055"] }
  , { unidadId := "art-1056", categoria := .regla_mixta, resumen := "Exención o atenuación judicial de responsabilidad por culpa o negligencia del pasajero.", funcionesAsociadas := ["EfectoCulpaPasajeroArt1056", "evaluarCulpaPasajeroArt1056"] }
  , { unidadId := "art-1057", categoria := .regla_mixta, resumen := "Indemnización directa hasta 100 SBU por muerte, incapacidad o lesiones, sin perjuicio de acción judicial.", funcionesAsociadas := ["topeIndemnizacionPasajeroSBUArt1057", "montoIndemnizacionDirectaSBUArt1057", "pagoDirectoOJudicialValidoArt1057"] }
  , { unidadId := "art-1058", categoria := .regla_derrotable, resumen := "Tope de responsabilidad por equipaje según normas andinas/internacionales salvo pacto escrito superior.", funcionesAsociadas := ["aplicaLimiteSuperiorEquipajeArt1058"] }
  , { unidadId := "art-1059", categoria := .regla_derrotable, resumen := "Extensión de derechos y defensas al dependiente o agente que actuó en ejercicio de funciones.", funcionesAsociadas := ["dependientePuedeInvocarDefensasArt1059"] }
  , { unidadId := "art-1060", categoria := .regla_determinista, resumen := "Tope global en acumulación de reclamaciones entre transportadores, dependientes y agentes.", funcionesAsociadas := ["acumulacionReclamacionesEnTopeArt1060"] }
  , { unidadId := "art-1061", categoria := .regla_derrotable, resumen := "Pérdida del beneficio de limitación por acto u omisión intencional o con dolo eventual.", funcionesAsociadas := ["conservaBeneficioLimitacionArt1061"] }
  , { unidadId := "art-1062", categoria := .regla_derrotable, resumen := "Presunción de buen estado del equipaje salvo reclamo en 3 días y pérdida de límite sin formulario duplicado.", funcionesAsociadas := ["plazoReclamoEquipajeDiasArt1062", "presuncionBuenEstadoEquipajeArt1062"] }
  , { unidadId := "art-1063", categoria := .regla_derrotable, resumen := "Exclusión de presunción de buen estado si hubo examen conjunto y reclamo inmediato.", funcionesAsociadas := ["presuncionExcluidaPorExamenConjuntoArt1063"] }
  , { unidadId := "art-1064", categoria := .regla_determinista, resumen := "Resguardo del derecho del transportador y sus agentes a limitar responsabilidad conforme a la sección.", funcionesAsociadas := ["conservaDerechoLimitarArt1064"] }
  , { unidadId := "art-1065", categoria := .regla_mixta, resumen := "Irrenunciabilidad de derechos del pasajero, nulidad de exoneraciones y prueba de culpa en viaje gratuito.", funcionesAsociadas := ["estipulacionBoletoValidaArt1065", "contratoPasajeSubsistePeseNulidadClausulaArt1065", "responsableTransporteGratuitoArt1065"] }
  , { unidadId := "art-1066", categoria := .regla_determinista, resumen := "Competencia territorial a elección del demandante entre domicilio del demandado o extremos del viaje.", funcionesAsociadas := ["ForoPasajeArt1066", "foroCompetentePasajeArt1066"] }
  , { unidadId := "art-1067", categoria := .definicion, resumen := "Definición legal de operación de remolque bajo dirección del capitán de la remolcadora.", funcionesAsociadas := ["esContratoRemolqueArt1067"] }
  , { unidadId := "art-1068", categoria := .regla_mixta, resumen := "Prelación de fuentes aplicables al contrato de remolque.", funcionesAsociadas := ["FuenteRemolqueArt1068", "fuenteAplicableRemolqueArt1068"] }
  , { unidadId := "art-1069", categoria := .regla_mixta, resumen := "Definición de remolque-maniobra y dirección en la remolcadora salvo pacto en bitácoras.", funcionesAsociadas := ["esRemolqueManiobraArt1069", "direccionManiobraEnRemolcadoraArt1069"] }
  , { unidadId := "art-1070", categoria := .regla_mixta, resumen := "Fuentes supletorias del contrato de remolque-maniobra.", funcionesAsociadas := ["FuenteRemolqueManiobraArt1070", "fuenteSupletoriaManiobraArt1070"] }
  , { unidadId := "art-1071", categoria := .regla_determinista, resumen := "Exigencia de operatividad, navegabilidad y certificado de dotación mínima en remolcadora.", funcionesAsociadas := ["remolcadoraOperativaArt1071"] }
  , { unidadId := "art-1072", categoria := .regla_mixta, resumen := "Responsabilidad propia, unidad del convoy en abordaje con tercero y derecho de repetición.", funcionesAsociadas := ["convoyUnidadAbordajeArt1072", "repeticionRemolcadaArt1072"] }
  , { unidadId := "art-1073", categoria := .regla_determinista, resumen := "Deber mutuo de precaución y nulidad de exoneraciones por su inobservancia.", funcionesAsociadas := ["clausulaExoneracionRemolqueValidaArt1073"] }
  , { unidadId := "art-1074", categoria := .regla_derrotable, resumen := "Inicio y término presunto del remolque-maniobra frente al remolque-transporte.", funcionesAsociadas := ["remolqueManiobraActivoArt1074"] }
  , { unidadId := "art-1075", categoria := .regla_determinista, resumen := "Derecho a remuneración de salvamento por peligro sobreviniente fuera del contrato de remolque.", funcionesAsociadas := ["derechoSalvamentoEnRemolqueArt1075"] }
  , { unidadId := "art-1076", categoria := .definicion, resumen := "Definición de avería como daño en expedición o gasto extraordinario de conservación.", funcionesAsociadas := ["constituyeAveriaArt1076"] }
  , { unidadId := "art-1077", categoria := .regla_determinista, resumen := "Exclusión taxativa de gastos ordinarios de navegación del concepto de avería.", funcionesAsociadas := ["GastoOrdinarioNavegacionArt1077", "gastoOrdinarioEsAveriaArt1077"] }
  , { unidadId := "art-1078", categoria := .regla_derrotable, resumen := "Imputación de gastos ordinarios al transportador o fletante salvo acuerdo o regla contraria.", funcionesAsociadas := ["gastoOrdinarioCargoTransportadorArt1078"] }
  , { unidadId := "art-1079", categoria := .definicion, resumen := "Clasificación de averías en simples/particulares y gruesas/comunes, de gastos o daños.", funcionesAsociadas := ["ClaseAveriaArt1079", "NaturalezaAveriaArt1079", "esAveriaClasificadaArt1079"] }
  , { unidadId := "art-1080", categoria := .regla_derrotable, resumen := "Régimen supletorio legal para liquidación y pago de averías a falta de estipulación.", funcionesAsociadas := ["aplicaReglasCapituloAveriasArt1080"] }
  , { unidadId := "art-1081", categoria := .regla_determinista, resumen := "Sujeción del arreglo de averías en el exterior a la ley y usos del lugar.", funcionesAsociadas := ["aplicaLeyLugarArregloAveriaArt1081"] }
  , { unidadId := "art-1082", categoria := .definicion, resumen := "Concepto de avería desde salida/embarque hasta arribo/descarga y observancia supletoria.", funcionesAsociadas := ["esAveriaExpedicionArt1082"] }
  , { unidadId := "art-1083", categoria := .definicion, resumen := "Enumeración y definición residual de averías simples o particulares.", funcionesAsociadas := ["CausaAveriaSimpleArt1083", "esAveriaSimpleArt1083"] }
  , { unidadId := "art-1084", categoria := .regla_determinista, resumen := "Soporte de avería simple por el propietario de la cosa dañada o causante del gasto.", funcionesAsociadas := ["propietarioSoportaAveriaSimpleArt1084"] }
  , { unidadId := "art-1085", categoria := .regla_determinista, resumen := "Asunción de responsabilidades por el dueño de la cosa que originó la avería simple.", funcionesAsociadas := ["asumeResponsabilidadAveriaSimpleArt1085"] }
  , { unidadId := "art-1086", categoria := .regla_determinista, resumen := "Validez de sistemas privados o internacionales de liquidación mencionados en títulos escritos.", funcionesAsociadas := ["sistemaLiquidacionPactadoValidoArt1086"] }
  , { unidadId := "art-1087", categoria := .regla_mixta, resumen := "Definición y once supuestos de averías gruesas o comunes deliberadas ante riesgo efectivo.", funcionesAsociadas := ["SupuestoAveriaGruesaArt1087", "esAveriaGruesaArt1087"] }
  , { unidadId := "art-1088", categoria := .regla_determinista, resumen := "Libertad de pacto sobre normas nacionales o internacionales de avería gruesa.", funcionesAsociadas := ["pactoNormasAveriaGruesaValidoArt1088"] }
  , { unidadId := "art-1089", categoria := .regla_determinista, resumen := "Competencia exclusiva del capitán o sustituto para decidir medidas de avería gruesa.", funcionesAsociadas := ["decisionAveriaGruesaValidaArt1089"] }
  , { unidadId := "art-1090", categoria := .regla_determinista, resumen := "Deber de registro circunstanciado en el libro bitácora de las medidas de avería gruesa.", funcionesAsociadas := ["registroBitacoraAveriaGruesaValidoArt1090"] }
  , { unidadId := "art-1091", categoria := .regla_determinista, resumen := "Ratificación de hechos de avería gruesa en primer puerto ante notario, autoridad o cónsul.", funcionesAsociadas := ["ratificacionAveriaGruesaValidaArt1091"] }
  , { unidadId := "art-1092", categoria := .regla_determinista, resumen := "Admisión de consecuencias directas e intereses y exclusión de pérdidas por demora.", funcionesAsociadas := ["admisibleEnAveriaGruesaArt1092"] }
  , { unidadId := "art-1093", categoria := .regla_determinista, resumen := "Límite de gastos de evitación en avería gruesa hasta el valor del daño o gasto evitado.", funcionesAsociadas := ["montoAdmisibleGastoEvitacionArt1093"] }
  , { unidadId := "art-1094", categoria := .regla_determinista, resumen := "Carga de la prueba en el reclamante respecto del daño o gasto en avería gruesa.", funcionesAsociadas := ["cargaPruebaAveriaGruesaCumplidaArt1094"] }
  , { unidadId := "art-1095", categoria := .regla_determinista, resumen := "Contribución proporcional de nave, flete y mercancías existentes al ocurrir la avería gruesa.", funcionesAsociadas := ["contribucionProporcionalAveriaGruesaArt1095"] }
  , { unidadId := "art-1096", categoria := .regla_determinista, resumen := "Liquidación de avería gruesa procedente aun ante culpa de parte interesada.", funcionesAsociadas := ["procedeLiquidacionPeseACulpaArt1096"] }
  , { unidadId := "art-1097", categoria := .regla_derrotable, resumen := "Base de valoración en fecha y lugar de término de expedición salvo pacto distinto.", funcionesAsociadas := ["liquidaSegunValoresTerminoArt1097"] }
  , { unidadId := "art-1098", categoria := .regla_determinista, resumen := "Liquidación por peritos liquidadores y designación judicial en puerto ecuatoriano.", funcionesAsociadas := ["designacionLiquidadorValidaArt1098"] }
  , { unidadId := "art-1099", categoria := .regla_determinista, resumen := "Exclusión de contribución de mercaderías aún no embarcadas en la nave.", funcionesAsociadas := ["mercaderiaNoEmbarcadaContribuyeArt1099"] }
  , { unidadId := "art-1100", categoria := .regla_determinista, resumen := "Contribución de efectos salvados tras pérdida posterior y exención de efectos arrojados.", funcionesAsociadas := ["valorContribuyenteSalvadoPrimerRiesgoArt1100"] }
  , { unidadId := "art-1101", categoria := .regla_determinista, resumen := "Privilegio marítimo de haberes del capitán y tripulación sobre la contribución.", funcionesAsociadas := ["tienePrivilegioMaritimoHaberesArt1101"] }
  , { unidadId := "art-1102", categoria := .definicion, resumen := "Definición de arribada forzosa como entrada necesaria a puerto distinto del zarpe.", funcionesAsociadas := ["esArribadaForzosaArt1102"] }
  , { unidadId := "art-1103", categoria := .regla_mixta, resumen := "Calificación de arribada forzosa como legítima por fuerza mayor o ilegítima por culpa/dolo.", funcionesAsociadas := ["CalificacionArribadaForzosaArt1103", "calificarArribadaForzosaArt1103"] }
  , { unidadId := "art-1104", categoria := .regla_determinista, resumen := "Gastos de arribada forzosa como avería gruesa únicamente cuando responden al interés común.", funcionesAsociadas := ["gastosArribadaSonAveriaGruesaArt1104"] }
  , { unidadId := "art-1105", categoria := .regla_determinista, resumen := "Ámbito de reglas de abordaje por colisión o desplazamiento en toda vía navegable.", funcionesAsociadas := ["aplicaReglasAbordajeArt1105"] }
  , { unidadId := "art-1106", categoria := .regla_determinista, resumen := "Aplicación de normas de abordaje entre naves de un mismo dueño o administración.", funcionesAsociadas := ["aplicaAbordajeMismoDuenoArt1106"] }
  , { unidadId := "art-1107", categoria := .regla_determinista, resumen := "Ley aplicable al abordaje según ocurra en aguas jurisdiccionales o fuera de soberanía.", funcionesAsociadas := ["LeyAplicableAbordajeArt1107", "leyAplicableAbordajeArt1107"] }
  , { unidadId := "art-1108", categoria := .regla_determinista, resumen := "Foro civil electivo del reclamante por domicilio del demandado o puerto de retención.", funcionesAsociadas := ["foroCivilAbordajeCompetenteArt1108"] }
  , { unidadId := "art-1109", categoria := .regla_determinista, resumen := "Soporte individual de daños en abordaje por fuerza mayor, caso fortuito o causa dudosa.", funcionesAsociadas := ["soportaDanosPropiosAbordajeArt1109"] }
  , { unidadId := "art-1110", categoria := .regla_determinista, resumen := "Responsabilidad del armador por culpa o dolo del capitán, piloto o tripulación en abordaje.", funcionesAsociadas := ["armadorRespondeAbordajeArt1110"] }
  , { unidadId := "art-1111", categoria := .regla_determinista, resumen := "Reparto proporcional de perjuicios según cuota de culpa asignada en abordaje concurrente.", funcionesAsociadas := ["cuotaPerjuicioAbordajeConcurrenteArt1111"] }
  , { unidadId := "art-1112", categoria := .regla_mixta, resumen := "Solidaridad por muerte o lesiones y regla no solidaria con repetición en daños de carga.", funcionesAsociadas := ["solidaridadAbordajeAplicaArt1112", "excesoRepetibleAbordajeArt1112"] }
  , { unidadId := "art-1113", categoria := .regla_derrotable, resumen := "Presunción iuris tantum de hechos determinados en resolución definitiva del sumario marítimo.", funcionesAsociadas := ["presuncionHechosSumarioMaritimoArt1113"] }
  , { unidadId := "art-1114", categoria := .regla_derrotable, resumen := "Presunción de causalidad entre abordaje previo y naufragio posterior en ruta.", funcionesAsociadas := ["naufragioPresuntoPorAbordajeArt1114"] }
  , { unidadId := "art-1115", categoria := .regla_determinista, resumen := "Pérdidas individuales de dueños en naufragio/encalladura y reparto proporcional de restos.", funcionesAsociadas := ["cuotaRestosNaufragioArt1115"] }
  , { unidadId := "art-1116", categoria := .regla_determinista, resumen := "Afectación preferente de objetos salvados del naufragio al pago previo de gastos de salvamento.", funcionesAsociadas := ["entregaObjetosSalvadosAutorizadaArt1116"] }
  , { unidadId := "art-1117", categoria := .regla_determinista, resumen := "Navegación en conserva: reparto de carga, protesta ante 2 oficiales en 24 horas y prioridad de objetos.", funcionesAsociadas := ["minOficialesProtestaConservaArt1117", "plazoRatificacionProtestaHorasArt1117", "protestaNaufragioConservaValidaArt1117"] }
  , { unidadId := "art-1118", categoria := .regla_derrotable, resumen := "Depósito judicial de efectos salvados y arribada condicional salvo guerra o peligro portuario.", funcionesAsociadas := ["arribadaEntregaSalvadosPermitidaArt1118"] }
  , { unidadId := "art-1119", categoria := .regla_determinista, resumen := "Venta judicial de carga salvada por impago, conservación peligrosa o transcurso de 1 año sin dueño.", funcionesAsociadas := ["plazoAveriguacionDuenosAniosArt1119", "procedeVentaCargaSalvadaArt1119"] }
  , { unidadId := "art-1120", categoria := .regla_derrotable, resumen := "Determinación supletoria del puerto de justificación y liquidación de averías.", funcionesAsociadas := ["LugarLiquidacionAveriaArt1120", "determinarLugarLiquidacionArt1120"] }
  , { unidadId := "art-1121", categoria := .regla_determinista, resumen := "Separación obligatoria de gastos y daños entre averías simples, gruesas y vicio propio.", funcionesAsociadas := ["tasacionSeparadaAveriasValidaArt1121"] }
  , { unidadId := "art-1122", categoria := .regla_determinista, resumen := "Convocatoria por el capitán dentro de las 48 horas siguientes a llegada para liquidación de avería gruesa.", funcionesAsociadas := ["plazoConvocatoriaLiquidacionHorasArt1122", "convocatoriaCapitanEnPlazoArt1122"] }
  , { unidadId := "art-1123", categoria := .regla_determinista, resumen := "Plazo de 90 días desde fin de descarga para pedir declaración judicial de avería gruesa.", funcionesAsociadas := ["plazoPeticionDeclaracionAveriaDiasArt1123", "peticionDeclaracionAveriaEnTerminoArt1123"] }
  , { unidadId := "art-1124", categoria := .regla_determinista, resumen := "Término de 45 días para objetar legitimidad de avería gruesa declarada.", funcionesAsociadas := ["plazoObjecionLegitimidadDiasArt1124", "puedeObjetarLegitimidadAveriaArt1124"] }
  , { unidadId := "art-1125", categoria := .regla_determinista, resumen := "Legitimación ante omisión del capitán, designación arbitral y partes necesarias.", funcionesAsociadas := ["esParteNecesariaImpugnacionArt1125"] }
  , { unidadId := "art-1126", categoria := .regla_mixta, resumen := "Peritaje de nave y mercaderías con plazo de 48 horas tras descarga para daños no visibles.", funcionesAsociadas := ["plazoReconocimientoDanoOcultoHorasArt1126", "reconocimientoMercaderiaValidoArt1126"] }
  , { unidadId := "art-1127", categoria := .regla_determinista, resumen := "No suspensión del procedimiento de liquidación por impugnaciones a la legitimidad.", funcionesAsociadas := ["liquidacionContinuaPeseImpugnacionArt1127"] }
  , { unidadId := "art-1128", categoria := .regla_mixta, resumen := "Reglas de avalúo y descuento de nuevo a viejo exceptuando anclas y cadenas.", funcionesAsociadas := ["aplicaDescuentoNuevoAViejoArt1128"] }
  , { unidadId := "art-1129", categoria := .regla_determinista, resumen := "Remisión del expediente al liquidador tras avalúo pericial y aprobación de reparaciones.", funcionesAsociadas := ["procedeDistribucionLiquidadorArt1129"] }
  , { unidadId := "art-1130", categoria := .regla_determinista, resumen := "Determinación de masa contribuyente sumando carga, nave y flete neto de salarios/alimentos.", funcionesAsociadas := ["masaContribuyenteTotalArt1130"] }
  , { unidadId := "art-1131", categoria := .regla_determinista, resumen := "Obligación de los aseguradores de nave, flete y carga de pagar la indemnización exigida.", funcionesAsociadas := ["aseguradorObligadoAveriaGruesaArt1131"] }
  , { unidadId := "art-1132", categoria := .regla_determinista, resumen := "Exención de contribución cuando la nave se pierde corriendo el mismo riesgo.", funcionesAsociadas := ["hayContribucionTrasPerdidaMismoRiesgoArt1132"] }
  , { unidadId := "art-1133", categoria := .regla_determinista, resumen := "Afectación de efectos salvados del primer riesgo ante pérdida posterior en el viaje.", funcionesAsociadas := ["valorAfectoAccidentePosteriorArt1133"] }
  , { unidadId := "art-1134", categoria := .regla_derrotable, resumen := "Exoneración de contribución por pérdida o robo posterior salvo hecho del dueño o consignatario.", funcionesAsociadas := ["exigeContribucionMercaderiaRobadaArt1134"] }
  , { unidadId := "art-1135", categoria := .regla_determinista, resumen := "Devolución proporcional por dueño que recobra mercadería arrojada tras percibir indemnización.", funcionesAsociadas := ["montoRestitucionMercaderiaRecobradaArt1135"] }
  , { unidadId := "art-1136", categoria := .regla_determinista, resumen := "Exención de averías gruesas posteriores si recobró sin haber reclamado indemnización.", funcionesAsociadas := ["contribuyeAveriasPosterioresTrasRecobroArt1136"] }
  , { unidadId := "art-1137", categoria := .regla_determinista, resumen := "Requisito de conformidad o aprobación judicial tras audiencia para validez del repartimiento.", funcionesAsociadas := ["reparticionAveriaValidaArt1137"] }
  , { unidadId := "art-1138", categoria := .regla_determinista, resumen := "Deber del capitán de cobrar el repartimiento aprobado y responsabilidad por morosidad.", funcionesAsociadas := ["capitanRespondeCobroRepartimientoArt1138"] }
  , { unidadId := "art-1139", categoria := .regla_determinista, resumen := "Ejecución contra efectos salvados si contribuyentes no pagan dentro de 3 días del requerimiento.", funcionesAsociadas := ["plazoPagoRepartimientoDiasArt1139", "procedeEjecucionEfectosSalvadosArt1139"] }
  , { unidadId := "art-1140", categoria := .regla_determinista, resumen := "Facultad del capitán de diferir entrega de efectos salvados si falta fianza suficiente o pago.", funcionesAsociadas := ["puedeDiferirEntregaEfectosArt1140"] }
  , { unidadId := "art-1141", categoria := .regla_determinista, resumen := "Reconocimiento y evaluación pericial de averías simples conforme a reglas aplicables.", funcionesAsociadas := ["evaluacionAveriaSimpleValidaArt1141"] }
  , { unidadId := "art-1142", categoria := .regla_determinista, resumen := "Facultad del capitán en salvamento, obligación de fianza e inmovilidad en primer puerto sin ella.", funcionesAsociadas := ["puedeRetirarNaveSalvadaDePuertoArt1142"] }
  , { unidadId := "art-1143", categoria := .regla_derrotable, resumen := "Ámbito del salvamento, exclusión de naves públicas no comerciales y restos náufragos.", funcionesAsociadas := ["aplicaReglasSalvamentoArt1143"] }
  , { unidadId := "art-1144", categoria := .regla_derrotable, resumen := "Anulación o modificación de contrato de salvamento por presión/engaño o pago desproporcionado.", funcionesAsociadas := ["contratoSalvamentoModificableArt1144"] }
  , { unidadId := "art-1145", categoria := .regla_determinista, resumen := "Obligaciones de cooperación, prevención ambiental y solicitud de auxilio en nave en peligro.", funcionesAsociadas := ["cumpleDeberesNaveEnPeligroArt1145"] }
  , { unidadId := "art-1146", categoria := .regla_determinista, resumen := "Deber de dueños de aceptar restitución de nave o bienes salvados en lugar seguro.", funcionesAsociadas := ["obligadoAceptarRestitucionSalvadosArt1146"] }
  , { unidadId := "art-1147", categoria := .regla_derrotable, resumen := "Deber de diligencia del rescatador e intangibilidad de remuneración ante ayuda innecesaria.", funcionesAsociadas := ["remuneracionAfectadaPorOtroAsistenteArt1147"] }
  , { unidadId := "art-1148", categoria := .regla_determinista, resumen := "Derecho a remuneración por auxilio en peligro o prevención/atenuación de daño ambiental.", funcionesAsociadas := ["generaDerechoRemuneracionAsistenciaArt1148"] }
  , { unidadId := "art-1149", categoria := .regla_derrotable, resumen := "Exigencia de resultado útil para remuneración de salvamento salvo convenio expreso.", funcionesAsociadas := ["tieneDerechoRemuneracionSalvamentoArt1149"] }
  , { unidadId := "art-1150", categoria := .estandar_abierto { unidadId := "art-1150", conceptoIndeterminado := "Criterios abiertos no jerarquizados para fijar equitativamente la remuneración de asistencia (éxito, peligro, destreza ambiental, tiempo, riesgos, prontitud)", motivoAbstencion := "Estándar multifactorial abierto sin fórmula aritmética cerrada cuya ponderación depende de la apreciación judicial o arbitral del caso.", autoridadInterprete := "Jueces competentes o árbitros marítimos" }, resumen := "Criterios equitativos abiertos para fijar la remuneración de asistencia y salvamento.", funcionesAsociadas := [] }
  , { unidadId := "art-1151", categoria := .regla_determinista, resumen := "Límite máximo de la remuneración de salvamento igual al valor de los bienes asistidos.", funcionesAsociadas := ["remuneracionDentroTopeBienesArt1151"] }
  , { unidadId := "art-1152", categoria := .regla_determinista, resumen := "Compensación especial equivalente a gastos ante amenaza ambiental cuando recompensa es menor.", funcionesAsociadas := ["procedeCompensacionEspecialAmbientalArt1152"] }
  , { unidadId := "art-1153", categoria := .regla_mixta, resumen := "Incremento de compensación especial hasta 30 % de gastos o hasta 100 % por equidad judicial.", funcionesAsociadas := ["maxIncrementoOrdinarioBpsArt1153", "maxIncrementoJudicialBpsArt1153", "topeIncrementoCompensacionEspecialArt1153"] }
  , { unidadId := "art-1154", categoria := .definicion, resumen := "Definición de gastos del rescatador (personales razonables y cantidad equitativa equipo/personal).", funcionesAsociadas := ["gastosRescatadorComputablesArt1154"] }
  , { unidadId := "art-1155", categoria := .regla_derrotable, resumen := "Privación total o parcial de compensación especial si negligencia impidió evitar daño ambiental.", funcionesAsociadas := ["privacionCompensacionPorNegligenciaArt1155"] }
  , { unidadId := "art-1156", categoria := .regla_determinista, resumen := "Preservación del derecho de repetición del propietario de la nave.", funcionesAsociadas := ["subsisteRepeticionPropietarioArt1156"] }
  ]

-- ============================================================================
-- 7. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ccom_b11_tope_indemnizacion_pasajero_100_sbu_art1057 :
    ∀ (esMuerte : Bool) (lesion : SBU),
      (montoIndemnizacionDirectaSBUArt1057 esMuerte lesion).cantidad ≤ 100 := by
  intro esMuerte lesion
  unfold montoIndemnizacionDirectaSBUArt1057 topeIndemnizacionPasajeroSBUArt1057
  cases esMuerte
  · simp only [Bool.false_eq_true, ↓reduceIte]
    exact Nat.min_le_right _ 100
  · simp

theorem thm_ccom_b11_objetos_valor_sin_deposito_no_responsables_art1055 :
    ∀ (obj : ObjetoValorPasajeroArt1055),
      responsableObjetosValorArt1055 obj false = false := by
  intro obj
  rfl

theorem thm_ccom_b11_gastos_ordinarios_nunca_son_averia_art1077 :
    ∀ (g : GastoOrdinarioNavegacionArt1077),
      gastoOrdinarioEsAveriaArt1077 g = false := by
  intro g
  rfl

theorem thm_ccom_b11_gasto_evitacion_acotado_por_dano_evitado_art1093 :
    ∀ (gasto evitado : CentavosUSD),
      (montoAdmisibleGastoEvitacionArt1093 gasto evitado).valor ≤ evitado.valor := by
  intro gasto evitado
  unfold montoAdmisibleGastoEvitacionArt1093
  exact Nat.min_le_right _ _

theorem thm_ccom_b11_efectos_arrojados_no_contribuyen_despues_art1100 :
    ∀ (v g : CentavosUSD),
      valorContribuyenteSalvadoPrimerRiesgoArt1100 v g true = ⟨0⟩ := by
  intro v g
  rfl

theorem thm_ccom_b11_compensacion_especial_incremento_acotado_art1153 :
    ∀ (gastos : CentavosUSD) (judicial : Bool),
      (topeIncrementoCompensacionEspecialArt1153 gastos judicial).valor ≤ gastos.valor := by
  intro gastos judicial
  unfold topeIncrementoCompensacionEspecialArt1153 maxIncrementoJudicialBpsArt1153 maxIncrementoOrdinarioBpsArt1153 aplicarPuntosBase
  cases judicial
  · simp only [Bool.false_eq_true, ↓reduceIte]
    exact Nat.div_le_of_le_mul (by omega)
  · simp only [↓reduceIte]
    exact Nat.div_le_of_le_mul (by omega)

-- ============================================================================
-- 8. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    responsabilidadSolidariaTransportadoresArt1052 true true = true ∧
    responsabilidadSolidariaTransportadoresArt1052 true false = false ∧
    acuerdoAplicaATransportadorEfectivoArt1053 true = true ∧
    acuerdoAplicaATransportadorEfectivoArt1053 false = false ∧
    subsisteDerechoRepeticionArt1054 true = true ∧
    subsisteDerechoRepeticionArt1054 false = false ∧
    responsableObjetosValorArt1055 .alhaja true = true ∧
    responsableObjetosValorArt1055 .dinero false = false ∧
    evaluarCulpaPasajeroArt1056 true false = .exencionOAtentuacionJudicial ∧
    evaluarCulpaPasajeroArt1056 false true = .atenuacionJudicial ∧
    evaluarCulpaPasajeroArt1056 false false = .sinExencionNiAtenuacion ∧
    montoIndemnizacionDirectaSBUArt1057 true ⟨50⟩ = ⟨100⟩ ∧
    montoIndemnizacionDirectaSBUArt1057 false ⟨99⟩ = ⟨99⟩ ∧
    montoIndemnizacionDirectaSBUArt1057 false ⟨100⟩ = ⟨100⟩ ∧
    montoIndemnizacionDirectaSBUArt1057 false ⟨101⟩ = ⟨100⟩ ∧
    pagoDirectoOJudicialValidoArt1057 ⟨99⟩ false = true ∧
    pagoDirectoOJudicialValidoArt1057 ⟨100⟩ false = true ∧
    pagoDirectoOJudicialValidoArt1057 ⟨101⟩ false = false ∧
    pagoDirectoOJudicialValidoArt1057 ⟨150⟩ true = true ∧
    aplicaLimiteSuperiorEquipajeArt1058 true true = true ∧
    aplicaLimiteSuperiorEquipajeArt1058 false true = false ∧
    dependientePuedeInvocarDefensasArt1059 true = true ∧
    dependientePuedeInvocarDefensasArt1059 false = false ∧
    acumulacionReclamacionesEnTopeArt1060 ⟨5000⟩ ⟨5000⟩ = true ∧
    acumulacionReclamacionesEnTopeArt1060 ⟨5001⟩ ⟨5000⟩ = false ∧
    conservaBeneficioLimitacionArt1061 false = true ∧
    conservaBeneficioLimitacionArt1061 true = false ∧
    presuncionBuenEstadoEquipajeArt1062 false false ⟨0⟩ = false ∧
    presuncionBuenEstadoEquipajeArt1062 true true ⟨2⟩ = false ∧
    presuncionBuenEstadoEquipajeArt1062 true true ⟨3⟩ = false ∧
    presuncionBuenEstadoEquipajeArt1062 true true ⟨4⟩ = true ∧
    presuncionExcluidaPorExamenConjuntoArt1063 true true = true ∧
    presuncionExcluidaPorExamenConjuntoArt1063 true false = false ∧
    conservaDerechoLimitarArt1064 true = true ∧
    estipulacionBoletoValidaArt1065 false true = true ∧
    estipulacionBoletoValidaArt1065 true false = false ∧
    contratoPasajeSubsistePeseNulidadClausulaArt1065 true = true ∧
    responsableTransporteGratuitoArt1065 true false = false ∧
    responsableTransporteGratuitoArt1065 true true = true ∧
    foroCompetentePasajeArt1066 .domicilioDemandado = true ∧
    foroCompetentePasajeArt1066 .lugarTerminoViaje = true := by
  decide

example :
    esContratoRemolqueArt1067 true true true = true ∧
    esContratoRemolqueArt1067 true false true = false ∧
    fuenteAplicableRemolqueArt1068 true false = .convencionPartes ∧
    fuenteAplicableRemolqueArt1068 false true = .capituloRemolqueCCom ∧
    fuenteAplicableRemolqueArt1068 false false = .transporteMaritimoMercancias ∧
    esRemolqueManiobraArt1069 true false false = true ∧
    esRemolqueManiobraArt1069 false false false = false ∧
    direccionManiobraEnRemolcadoraArt1069 false = true ∧
    direccionManiobraEnRemolcadoraArt1069 true = false ∧
    fuenteSupletoriaManiobraArt1070 false false false true = .codigoCivil ∧
    fuenteSupletoriaManiobraArt1070 false false false false = .normasMaritimasAplicables ∧
    remolcadoraOperativaArt1071 true true true = true ∧
    remolcadoraOperativaArt1071 true false true = false ∧
    convoyUnidadAbordajeArt1072 true true = true ∧
    repeticionRemolcadaArt1072 true true = true ∧
    clausulaExoneracionRemolqueValidaArt1073 true = false ∧
    clausulaExoneracionRemolqueValidaArt1073 false = true ∧
    remolqueManiobraActivoArt1074 true false = true ∧
    remolqueManiobraActivoArt1074 true true = false ∧
    derechoSalvamentoEnRemolqueArt1075 true true = true ∧
    derechoSalvamentoEnRemolqueArt1075 true false = false ∧
    constituyeAveriaArt1076 true false = true ∧
    constituyeAveriaArt1076 false false = false ∧
    gastoOrdinarioEsAveriaArt1077 .pilotajeYPracticaje = false ∧
    gastoOrdinarioCargoTransportadorArt1078 false = true ∧
    gastoOrdinarioCargoTransportadorArt1078 true = false ∧
    esAveriaClasificadaArt1079 .gruesaOComun .averiaDeGastos = true ∧
    aplicaReglasCapituloAveriasArt1080 false = true ∧
    aplicaLeyLugarArregloAveriaArt1081 true = true ∧
    esAveriaExpedicionArt1082 false true false = true ∧
    esAveriaSimpleArt1083 .vicioPropio = true ∧
    propietarioSoportaAveriaSimpleArt1084 true = true ∧
    asumeResponsabilidadAveriaSimpleArt1085 true = true ∧
    sistemaLiquidacionPactadoValidoArt1086 true true = true := by
  decide

example :
    esAveriaGruesaArt1087 true true .alijeOTrasbordo = true ∧
    esAveriaGruesaArt1087 false true .alijeOTrasbordo = false ∧
    pactoNormasAveriaGruesaValidoArt1088 true = true ∧
    decisionAveriaGruesaValidaArt1089 true = true ∧
    decisionAveriaGruesaValidaArt1089 false = false ∧
    registroBitacoraAveriaGruesaValidoArt1090 true true = true ∧
    ratificacionAveriaGruesaValidaArt1091 true true true false = true ∧
    ratificacionAveriaGruesaValidaArt1091 false false false true = true ∧
    admisibleEnAveriaGruesaArt1092 true false = true ∧
    admisibleEnAveriaGruesaArt1092 true true = false ∧
    montoAdmisibleGastoEvitacionArt1093 ⟨500⟩ ⟨300⟩ = ⟨300⟩ ∧
    cargaPruebaAveriaGruesaCumplidaArt1094 true true = true ∧
    contribucionProporcionalAveriaGruesaArt1095 200 1000 500 = 100 ∧
    procedeLiquidacionPeseACulpaArt1096 true = true ∧
    liquidaSegunValoresTerminoArt1097 false true = true ∧
    designacionLiquidadorValidaArt1098 false true true true = true ∧
    designacionLiquidadorValidaArt1098 false true false true = false ∧
    mercaderiaNoEmbarcadaContribuyeArt1099 false = false ∧
    mercaderiaNoEmbarcadaContribuyeArt1099 true = true ∧
    valorContribuyenteSalvadoPrimerRiesgoArt1100 ⟨1000⟩ ⟨200⟩ false = ⟨800⟩ ∧
    tienePrivilegioMaritimoHaberesArt1101 true = true ∧
    esArribadaForzosaArt1102 true true = true ∧
    calificarArribadaForzosaArt1103 true false = .legitima ∧
    calificarArribadaForzosaArt1103 false true = .ilegitima ∧
    gastosArribadaSonAveriaGruesaArt1104 true = true ∧
    aplicaReglasAbordajeArt1105 true false true = true ∧
    aplicaAbordajeMismoDuenoArt1106 true = true ∧
    leyAplicableAbordajeArt1107 true = .leyAguasJurisdiccionales ∧
    leyAplicableAbordajeArt1107 false = .leyTribunalDemanda ∧
    foroCivilAbordajeCompetenteArt1108 false true = true ∧
    soportaDanosPropiosAbordajeArt1109 true false = true ∧
    armadorRespondeAbordajeArt1110 true = true ∧
    cuotaPerjuicioAbordajeConcurrenteArt1111 ⟨10000⟩ ⟨6000⟩ = ⟨6000⟩ ∧
    solidaridadAbordajeAplicaArt1112 true = true ∧
    solidaridadAbordajeAplicaArt1112 false = false ∧
    excesoRepetibleAbordajeArt1112 ⟨700⟩ ⟨500⟩ = ⟨200⟩ ∧
    presuncionHechosSumarioMaritimoArt1113 true false = true ∧
    naufragioPresuntoPorAbordajeArt1114 true true false = true ∧
    cuotaRestosNaufragioArt1115 ⟨10000⟩ ⟨2500⟩ = ⟨2500⟩ ∧
    entregaObjetosSalvadosAutorizadaArt1116 true = true := by
  decide

example :
    protestaNaufragioConservaValidaArt1117 1 1 ⟨24⟩ = false ∧
    protestaNaufragioConservaValidaArt1117 1 2 ⟨23⟩ = true ∧
    protestaNaufragioConservaValidaArt1117 1 2 ⟨24⟩ = true ∧
    protestaNaufragioConservaValidaArt1117 1 2 ⟨25⟩ = false ∧
    protestaNaufragioConservaValidaArt1117 1 3 ⟨24⟩ = true ∧
    arribadaEntregaSalvadosPermitidaArt1118 true false false = true ∧
    arribadaEntregaSalvadosPermitidaArt1118 true true false = false ∧
    procedeVentaCargaSalvadaArt1119 false false true ⟨0⟩ = false ∧
    procedeVentaCargaSalvadaArt1119 false false true ⟨1⟩ = true ∧
    procedeVentaCargaSalvadaArt1119 false false true ⟨2⟩ = true ∧
    determinarLugarLiquidacionArt1120 false true = .puertoDestinoCercano ∧
    determinarLugarLiquidacionArt1120 false false = .puertoDescargaEcuatoriano ∧
    tasacionSeparadaAveriasValidaArt1121 true true true = true ∧
    convocatoriaCapitanEnPlazoArt1122 ⟨47⟩ = true ∧
    convocatoriaCapitanEnPlazoArt1122 ⟨48⟩ = true ∧
    convocatoriaCapitanEnPlazoArt1122 ⟨49⟩ = false ∧
    peticionDeclaracionAveriaEnTerminoArt1123 ⟨89⟩ = true ∧
    peticionDeclaracionAveriaEnTerminoArt1123 ⟨90⟩ = true ∧
    peticionDeclaracionAveriaEnTerminoArt1123 ⟨91⟩ = false ∧
    puedeObjetarLegitimidadAveriaArt1124 ⟨44⟩ = true ∧
    puedeObjetarLegitimidadAveriaArt1124 ⟨45⟩ = true ∧
    puedeObjetarLegitimidadAveriaArt1124 ⟨46⟩ = false ∧
    esParteNecesariaImpugnacionArt1125 true false false = true ∧
    reconocimientoMercaderiaValidoArt1126 false false ⟨47⟩ = true ∧
    reconocimientoMercaderiaValidoArt1126 false false ⟨48⟩ = true ∧
    reconocimientoMercaderiaValidoArt1126 false false ⟨49⟩ = false ∧
    liquidacionContinuaPeseImpugnacionArt1127 true = true ∧
    aplicaDescuentoNuevoAViejoArt1128 true false = true ∧
    aplicaDescuentoNuevoAViejoArt1128 true true = false ∧
    procedeDistribucionLiquidadorArt1129 true true = true ∧
    masaContribuyenteTotalArt1130 ⟨1000⟩ ⟨2000⟩ ⟨500⟩ ⟨100⟩ = ⟨3400⟩ ∧
    aseguradorObligadoAveriaGruesaArt1131 true = true ∧
    hayContribucionTrasPerdidaMismoRiesgoArt1132 true = false ∧
    valorAfectoAccidentePosteriorArt1133 true true ⟨900⟩ ⟨100⟩ = ⟨800⟩ ∧
    exigeContribucionMercaderiaRobadaArt1134 false = false ∧
    montoRestitucionMercaderiaRecobradaArt1135 ⟨1000⟩ ⟨200⟩ ⟨100⟩ = ⟨700⟩ ∧
    contribuyeAveriasPosterioresTrasRecobroArt1136 false = false := by
  decide

example :
    reparticionAveriaValidaArt1137 false true = true ∧
    capitanRespondeCobroRepartimientoArt1138 true true = true ∧
    procedeEjecucionEfectosSalvadosArt1139 false ⟨2⟩ = false ∧
    procedeEjecucionEfectosSalvadosArt1139 false ⟨3⟩ = false ∧
    procedeEjecucionEfectosSalvadosArt1139 false ⟨4⟩ = true ∧
    puedeDiferirEntregaEfectosArt1140 false false = true ∧
    evaluacionAveriaSimpleValidaArt1141 true = true ∧
    puedeRetirarNaveSalvadaDePuertoArt1142 false true = true ∧
    puedeRetirarNaveSalvadaDePuertoArt1142 false false = false ∧
    aplicaReglasSalvamentoArt1143 false false false = true ∧
    aplicaReglasSalvamentoArt1143 false true false = false ∧
    contratoSalvamentoModificableArt1144 true false = true ∧
    cumpleDeberesNaveEnPeligroArt1145 true true true = true ∧
    obligadoAceptarRestitucionSalvadosArt1146 true true = true ∧
    remuneracionAfectadaPorOtroAsistenteArt1147 false = false ∧
    generaDerechoRemuneracionAsistenciaArt1148 false true = true ∧
    tieneDerechoRemuneracionSalvamentoArt1149 true false = true ∧
    tieneDerechoRemuneracionSalvamentoArt1149 false false = false ∧
    remuneracionDentroTopeBienesArt1151 ⟨5000⟩ ⟨5000⟩ = true ∧
    remuneracionDentroTopeBienesArt1151 ⟨5001⟩ ⟨5000⟩ = false ∧
    procedeCompensacionEspecialAmbientalArt1152 true ⟨999⟩ ⟨1000⟩ = true ∧
    procedeCompensacionEspecialAmbientalArt1152 true ⟨1000⟩ ⟨1000⟩ = false ∧
    topeIncrementoCompensacionEspecialArt1153 ⟨10000⟩ false = ⟨3000⟩ ∧
    topeIncrementoCompensacionEspecialArt1153 ⟨10000⟩ true = ⟨10000⟩ ∧
    gastosRescatadorComputablesArt1154 ⟨500⟩ ⟨300⟩ true = ⟨800⟩ ∧
    privacionCompensacionPorNegligenciaArt1155 true true = true ∧
    subsisteRepeticionPropietarioArt1156 true = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque11
