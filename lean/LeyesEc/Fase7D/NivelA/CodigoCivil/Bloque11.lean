import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque11

Formalización granular integral de las 110 unidades del Bloque11 del
**Código Civil** (`codigo-civil`, `art-1104` a `art-1213`):
- Libro III, Título IV, Parágrafos 2o–9o: asignaciones testamentarias condicionales
  (Arts. 1104–1107), asignaciones a día incluyendo tope de 30 años para corporaciones
  (Arts. 1108–1116), asignaciones modales y beneficio mínimo de 1/5 (Arts. 1117–1124),
  asignaciones a título universal y cálculo de cuotas (Arts. 1125–1131), asignaciones a
  título singular / legados y límite educativo de 18 años (Arts. 1132–1162), donaciones
  revocables (Arts. 1163–1173), derecho de acrecer (Arts. 1174–1182) y sustituciones
  vulgares y fideicomisarias (Arts. 1183–1193).
- Libro III, Título V, Parágrafos 1o–3o: asignaciones forzosas (Art. 1194), alimentos
  forzosos (Art. 1195), porción conyugal de 1/4 (Arts. 1196–1203), legítimas y cuarta de
  mejoras, acervos imaginarios y restitución de donaciones inoficiosas (Arts. 1204–1213).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque11

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque11"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-1104", "art-1105", "art-1106", "art-1107", "art-1108", "art-1109", "art-1110", "art-1111"
  , "art-1112", "art-1113", "art-1114", "art-1115", "art-1116", "art-1117", "art-1118", "art-1119"
  , "art-1120", "art-1121", "art-1122", "art-1123", "art-1124", "art-1125", "art-1126", "art-1127"
  , "art-1128", "art-1129", "art-1130", "art-1131", "art-1132", "art-1133", "art-1134", "art-1135"
  , "art-1136", "art-1137", "art-1138", "art-1139", "art-1140", "art-1141", "art-1142", "art-1143"
  , "art-1144", "art-1145", "art-1146", "art-1147", "art-1148", "art-1149", "art-1150", "art-1151"
  , "art-1152", "art-1153", "art-1154", "art-1155", "art-1156", "art-1157", "art-1158", "art-1159"
  , "art-1160", "art-1161", "art-1162", "art-1163", "art-1164", "art-1165", "art-1166", "art-1167"
  , "art-1168", "art-1169", "art-1170", "art-1171", "art-1172", "art-1173", "art-1174", "art-1175"
  , "art-1176", "art-1177", "art-1178", "art-1179", "art-1180", "art-1181", "art-1182", "art-1183"
  , "art-1184", "art-1185", "art-1186", "art-1187", "art-1188", "art-1189", "art-1190", "art-1191"
  , "art-1192", "art-1193", "art-1194", "art-1195", "art-1196", "art-1197", "art-1198", "art-1199"
  , "art-1200", "art-1201", "art-1202", "art-1203", "art-1204", "art-1205", "art-1206", "art-1207"
  , "art-1208", "art-1209", "art-1210", "art-1211", "art-1212", "art-1213"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive DerechoSubsistenciaEstadoCivilArt1104 where
  | usufructo
  | uso
  | habitacion
  | pensionPeriodica
  deriving DecidableEq, Repr, BEq

inductive TipoDiaAsignacionArt1109 where
  | ciertoYDeterminado
  | ciertoEIndeterminado
  | inciertoYDeterminado
  | inciertoEIndeterminado
  deriving DecidableEq, Repr, BEq

inductive RegimenImposibilidadModoArt1121 where
  | disposicionInvalida
  | cumplimientoAnalogoJudicial
  | subsisteSinGravamen
  | cumplimientoNormal
  deriving DecidableEq, Repr, BEq

inductive ResultadoPredioAgregadoArt1147 where
  | soloValorAnterior
  | todoPagandoAgregaciones
  | cosaOriginalSinAgregaciones
  | soloValorSolar
  deriving DecidableEq, Repr, BEq

inductive EstadoLegadoPosteriorArt1162 where
  | vigenteSinGravamen
  | vigenteConGravamenReal
  | extinguidoPorDestruccion
  | revocadoPorEnajenacionOAlteracion
  deriving DecidableEq, Repr, BEq

inductive TipoDonacionArt1163 where
  | revocablePorCausaDeMuerte
  | irrevocableEntreVivos
  deriving DecidableEq, Repr, BEq

inductive TipoSustitucionArt1183 where
  | vulgar
  | fideicomisaria
  deriving DecidableEq, Repr, BEq

inductive DerechoSucesorioPrelacionArt1190 where
  | transmision
  | sustitucion
  | acrecimiento
  | ninguno
  deriving DecidableEq, Repr, BEq

inductive TipoAsignacionForzosaArt1194 where
  | porcionConyugal
  | legitima
  | cuartaDeMejoras
  deriving DecidableEq, Repr, BEq

inductive RegimenResponsabilidadConyugeArt1203 where
  | prorrataComoHeredero
  | especialSociedadConyugal
  | subsidiariaComoLegatario
  deriving DecidableEq, Repr, BEq

inductive CategoriaLegitimarioArt1205 where
  | hijo
  | padre
  | otroPariente
  deriving DecidableEq, Repr, BEq

structure RepartoMasaLegitimariaArt1207 where
  mitadLegitimaria : CentavosUSD
  cuartaMejoras : CentavosUSD
  porcionLibreDisposicion : CentavosUSD
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 1104–1213)
-- ============================================================================

/-- Art. 1104 CC: validez de asignación de subsistencia mientras permanezca soltera o viuda. -/
def provisionSubsistenciaSolteraOViudaValidaArt1104
    (_derecho : DerechoSubsistenciaEstadoCivilArt1104) (paraSubsistencia : Bool) : Bool :=
  paraSubsistencia

/-- Art. 1105 CC: validez de condición de casarse o no casarse con persona determinada, o abrazar
    estado o profesión permitida por las leyes. -/
def condicionEstadoOProfesionValidaArt1105
    (personaDeterminada estadoOProfesionPermitidaPorLey : Bool) : Bool :=
  personaDeterminada || estadoOProfesionPermitidaPorLey

/-- Art. 1106 CC: asignación bajo condición suspensiva: pendiente solo da providencias conservativas;
    premoriencia no transmite; cumplida no da frutos intermedios salvo concesión expresa. -/
def efectosCondicionSuspensivaArt1106
    (condicionCumplida murioAntesCumplirse frutosConcedidosExpresamente : Bool) :
    Bool × Bool × Bool :=
  if murioAntesCumplirse then (false, false, false)
  else if !condicionCumplida then (true, false, false)
  else (false, true, frutosConcedidosExpresamente)

/-- Art. 1109 CC: clasificación taxativa de los días en asignaciones testamentarias. -/
def clasificarDiaAsignacionArt1109 (haDeLlegarNecesariamente seSabeCuando : Bool) :
    TipoDiaAsignacionArt1109 :=
  match haDeLlegarNecesariamente, seSabeCuando with
  | true, true => .ciertoYDeterminado
  | true, false => .ciertoEIndeterminado
  | false, true => .inciertoYDeterminado
  | false, false => .inciertoEIndeterminado

/-- Art. 1110 CC: asignación desde día que llega antes de la muerte del testador se debe desde apertura. -/
def exigibleDesdeAperturaDiaAnteriorArt1110 (llegoAntesMuerteTestador sucesionAbierta : Bool) : Bool :=
  llegoAntesMuerteTestador && sucesionAbierta

/-- Art. 1111 CC: el día incierto e indeterminado es siempre verdadera condición. -/
def esCondicionPorDiaInciertoIndetArt1111 (tipo : TipoDiaAsignacionArt1109) : Bool :=
  match tipo with
  | .inciertoEIndeterminado => true
  | _ => false

/-- Art. 1112 CC: asignación desde día cierto y determinado confiere propiedad/enajenación/transmisión
    desde la muerte, sin poder reclamar antes del día, salvo condición expresa de existir ese día. -/
def efectosDesdeDiaCiertoDetArt1112
    (condicionExpresaExistir diaLlegado : Bool) : Bool × Bool :=
  if condicionExpresaExistir then (diaLlegado, diaLlegado)
  else (true, diaLlegado)

/-- Art. 1113 CC: asignación desde día cierto pero indeterminado envuelve condición de existir ese día,
    salvo certeza de existencia (v.gr. establecimiento permanente). -/
def asignacionDesdeDiaCiertoIndetAdquiridaArt1113
    (esEstablecimientoPermanente existeEnEseDia : Bool) : Bool :=
  esEstablecimientoPermanente || existeEnEseDia

/-- Art. 1114 CC: toda asignación desde día incierto (determinado o no) es siempre condicional. -/
def asignacionDesdeDiaInciertoEsCondicionalArt1114 (tipo : TipoDiaAsignacionArt1109) : Bool :=
  match tipo with
  | .inciertoYDeterminado => true
  | .inciertoEIndeterminado => true
  | _ => false

/-- Art. 1115 CC: asignación hasta día cierto constituye usufructo; prestaciones periódicas son
    intransmisibles y para corporación o fundación no pueden durar más de `30` años. -/
def maxAniosPrestacionCorporacionArt1115 : Anios := ⟨30⟩

def duracionCorporacionValidaArt1115 (esCorporacionOFundacion : Bool) (aniosDuracion : Anios) : Bool :=
  if esCorporacionOFundacion then decide (aniosDuracion.valor ≤ maxAniosPrestacionCorporacionArt1115.valor)
  else true

def prestacionPeriodicaTransmisibleArt1115 (esPrestacionPeriodica : Bool) : Bool :=
  !esPrestacionPeriodica

/-- Art. 1116 CC: asignación hasta día incierto pero determinado unido a existencia del asignatario
    constituye usufructo salvo prestaciones periódicas; si unido a existencia de tercero, corre hasta su fecha. -/
def constituyeUsufructoHastaDiaInciertoDetArt1116
    (esPrestacionPeriodica unidoAExistenciaAsignatarioOEstadoTercero : Bool) : Bool :=
  !esPrestacionPeriodica && unidoAExistenciaAsignatarioOEstadoTercero

/-- Art. 1117 CC: el modo no suspende la adquisición de la cosa asignada. -/
def modoSuspendeAdquisicionArt1117 (_esModo : Bool) : Bool := false

/-- Art. 1118 CC: cláusula resolutoria modal solo opera si el testador la expresa. -/
def clausulaResolutoriaModalOperaArt1118 (expresadaPorTestador modoIncumplido : Bool) : Bool :=
  expresadaPorTestador && modoIncumplido

/-- Art. 1119 CC: para adquirir cosa modal no se exige fianza o caución previa. -/
def exigeCaucionAdquisicionModalArt1119 (_esAsignacionModal : Bool) : Bool := false

/-- Art. 1120 CC: modo en beneficio exclusivo del asignatario no impone obligación salvo cláusula resolutoria. -/
def modoBeneficioExclusivoObligaArt1120 (beneficioExclusivoAsignatario tieneClausulaResolutoria : Bool) : Bool :=
  !beneficioExclusivoAsignatario || tieneClausulaResolutoria

/-- Art. 1121 CC: régimen ante imposibilidad del modo. -/
def regimenImposibilidadModoArt1121
    (imposibleIlegalOIninteligibleAbInitio imposibleSoloFormaEspecial imposibleTotalSinCulpa sinCulpaAsignatario : Bool) :
    RegimenImposibilidadModoArt1121 :=
  if imposibleIlegalOIninteligibleAbInitio then .disposicionInvalida
  else if imposibleTotalSinCulpa && sinCulpaAsignatario then .subsisteSinGravamen
  else if imposibleSoloFormaEspecial && sinCulpaAsignatario then .cumplimientoAnalogoJudicial
  else .cumplimientoNormal

/-- Art. 1122 CC: determinación judicial de tiempo/forma dejando al asignatario modal al menos
    la quinta parte (`1/5`) del valor de la cosa asignada. -/
def denominadorBeneficioMinimoModalArt1122 : Nat := 5

def beneficioMinimoModalArt1122 (valorCosa : CentavosUSD) : CentavosUSD :=
  ⟨valorCosa.valor / denominadorBeneficioMinimoModalArt1122⟩

def determinacionJudicialModoValidaArt1122 (valorCosa beneficioAsignatario : CentavosUSD) : Bool :=
  decide (beneficioAsignatario.valor * denominadorBeneficioMinimoModalArt1122 ≥ valorCosa.valor)

/-- Art. 1123 CC: el modo es transmisible a los herederos si es indiferente la persona que lo ejecute. -/
def modoTransmisibleAHerederosArt1123 (indiferentePersonaEjecutora : Bool) : Bool :=
  indiferentePersonaEjecutora

/-- Art. 1124 CC: en ejecución de cláusula resolutoria, el remanente acrece a la herencia excluyendo al
    asignatario modal incumplido. -/
def distribucionResolucionModalArt1124
    (valorTotal montoProporcionadoObjeto : CentavosUSD) : CentavosUSD × CentavosUSD :=
  let entregado := Nat.min valorTotal.valor montoProporcionadoObjeto.valor
  (⟨entregado⟩, ⟨valorTotal.valor - entregado⟩)

/-- Art. 1125 CC: asignatario a título universal es heredero aunque se le llame legatario. -/
def esHerederoUniversalArt1125 (llamadoATituloUniversal : Bool) : Bool :=
  llamadoATituloUniversal

/-- Art. 1126 CC: cuota en puntos base de heredero llamado sin designación de cuota. -/
def unidadHerenciaBpsArt1126 : PuntosBase := ⟨10000⟩

def cuotaHerederoSinDesignacionBpsArt1126
    (sumaCuotasDesignadasBps numSinDesignacion : Nat) : PuntosBase :=
  if numSinDesignacion == 0 then ⟨0⟩
  else ⟨(unidadHerenciaBpsArt1126.valor - sumaCuotasDesignadasBps) / numSinDesignacion⟩

/-- Art. 1127 CC: cuota en puntos base del asignatario del remanente. -/
def cuotaRemanenteBpsArt1127 (soloAsignacionesSingulares sumaCuotasDesignadasBps : Nat) : PuntosBase :=
  if soloAsignacionesSingulares == 1 then unidadHerenciaBpsArt1126
  else ⟨unidadHerenciaBpsArt1126.valor - sumaCuotasDesignadasBps⟩

/-- Art. 1128 CC: llamamiento supletorio de herederos abintestato como herederos del remanente o universales. -/
def cuotaAbintestatoSupletoriaBpsArt1128
    (hayAsignacionUniversal sumaCuotasDesignadasBps : Nat) : PuntosBase :=
  if hayAsignacionUniversal == 1 then ⟨0⟩
  else ⟨unidadHerenciaBpsArt1126.valor - sumaCuotasDesignadasBps⟩

/-- Art. 1129 CC: cuando cuotas designadas completan o exceden la unidad, el heredero universal
    recibe cuota `1 / totalHerederos`, salvo instituido solo en el remanente (`0`). -/
def cuotaHerederoUniversalExcesoArt1129
    (instituidoComoRemanente : Bool) (totalHerederos denominadorComun : Nat) : Nat :=
  if instituidoComoRemanente || totalHerederos == 0 then 0
  else denominadorComun / totalHerederos

/-- Art. 1130 CC: reducción de cuotas a común denominador: cuota efectiva = numerador / sumaNumeradores. -/
def sumaNumeradoresHerenciaArt1130 (numeradores : List Nat) : Nat :=
  numeradores.foldl (· + ·) 0

def montoCuotaEfectivaArt1130 (masa : CentavosUSD) (numerador sumaNumeradores : Nat) : CentavosUSD :=
  if sumaNumeradores == 0 then ⟨0⟩
  else ⟨(masa.valor * numerador) / sumaNumeradores⟩

/-- Art. 1131 CC: asignaciones testamentarias sujetas a acción de reforma de legitimarios y cónyuge. -/
def sujetoAAccionReformaArt1131 (vulneraLegitimaOPorcionConyugal : Bool) : Bool :=
  vulneraLegitimaOPorcionConyugal

/-- Art. 1132 CC: legatarios no representan al testador, salvo responsabilidad subsidiaria y acción de reforma. -/
def legatarioRespondeSubsidiariamenteArt1132
    (bienesHerenciaInsuficientesOAccionReforma : Bool) : Bool :=
  bienesHerenciaInsuficientesOAccionReforma

/-- Art. 1133 CC: validez del legado de cosa susceptible de apropiación privada al deferirse. -/
def legadoCosaApropiableValidoArt1133
    (inapropiableArt602 usoPublicoOInseparableEdificio cesaCausaAntesDeferirse : Bool) : Bool :=
  !inapropiableArt602 && (!usoPublicoOInseparableEdificio || cesaCausaAntesDeferirse)

/-- Art. 1134 CC: legado con carga de adquirir especie ajena: obligación de dar justo precio si dueño
    rehúsa o exige precio excesivo; si ya adquirió el legatario, solo si fue oneroso y equitativo. -/
def debeJustoPrecioEspecieAjenaArt1134
    (duenoRehusaOPrecioExcesivo adquiridoAntesPorLegatario fueTituloOnerosoYEquitativo : Bool) : Bool :=
  if adquiridoAntesPorLegatario then fueTituloOnerosoYEquitativo
  else duenoRehusaOPrecioExcesivo

/-- Art. 1135 CC: nulidad del legado de especie ajena salvo conocimiento del testador o parentesco
    privilegiado (descendiente, ascendiente o cónyuge). -/
def legadoEspecieAjenaValidoArt1135
    (perteneceATestadorUObligado testadorSabiaQueEraAjena esDescendienteAscendienteOConyuge : Bool) : Bool :=
  perteneceATestadorUObligado || testadorSabiaQueEraAjena || esDescendienteAscendienteOConyuge

/-- Art. 1136 CC: convalidación si la cosa ajena legada pasa al dominio del testador u obligado antes de la muerte. -/
def legadoConvalidadoPorDominioPrevioArt1136 (adquiridaAntesMuerteTestador : Bool) : Bool :=
  adquiridaAntesMuerteTestador

/-- Art. 1137 CC: si el obligado adquiere la cosa ajena después de la muerte, la debe restituyendo el
    legatario el justo precio ya recibido. -/
def reclamoEspecieAjenaPostMuerteValidoArt1137
    (obligadoAdquirioDespuesMuerte legatarioRestituyePrecioRecibido : Bool) : Bool :=
  obligadoAdquirioDespuesMuerte && legatarioRestituyePrecioRecibido

/-- Art. 1138 CC: presunción de legar únicamente la cuota o derecho que tenía el testador u obligado. -/
def cuotaLegadaPresuntaBpsArt1138 (cuotaTitularBps : PuntosBase) : PuntosBase :=
  ⟨Nat.min cuotaTitularBps.valor 10000⟩

/-- Art. 1139 CC: especie legada con designación de lugar: si está en otro sitio se debe; si no se halla,
    mediana calidad del género solo para personas del Art. 1135. -/
def procedeLegadoEspecieLugarArt1139
    (halladaEnOtroLugar esBeneficiarioArt1135 : Bool) : Bool :=
  halladaEnOtroLugar || esBeneficiarioArt1135

/-- Art. 1140 CC: cantidad debida en legado de cosa fungible según determinación, lugar y cláusula indivisible. -/
def cantidadDebidaLegadoFungibleArt1140
    (cantidadDeterminada cantidadEnLugar : Nat)
    (esBeneficiarioArt1135 clausulaLugarIndivisible : Bool) : Nat :=
  if cantidadDeterminada == 0 && cantidadEnLugar == 0 then 0
  else if cantidadDeterminada == 0 then cantidadEnLugar
  else if esBeneficiarioArt1135 || !clausulaLugarIndivisible then cantidadDeterminada
  else Nat.min cantidadDeterminada cantidadEnLugar

/-- Art. 1141 CC: validez del legado de cosa futura sujeto a que llegue a existir. -/
def legadoCosaFuturaEfectivoArt1141 (llegoAExistir : Bool) : Bool :=
  llegoAExistir

/-- Art. 1142 CC: legado indeterminado de una entre varias especies existentes en el patrimonio. -/
def legadoUnaEntreVariasPatrimonioValidoArt1142 (existenEspeciesEnPatrimonio : Bool) : Bool :=
  existenEspeciesEnPatrimonio

/-- Art. 1143 CC: legado de género ilimitado obliga a entregar cosa de mediana calidad o valor. -/
def cumpleLegadoGeneroIlimitadoArt1143 (calidadMedianaOValor : Bool) : Bool :=
  calidadMedianaOValor

/-- Art. 1144 CC: legado de cosa que testador creyó tener varias: si dejó una se debe esa; si ninguna,
    mediana del género solo para Art. 1135 y nunca si valor sin límites (casa, finca rural). -/
def procedeLegadoCreidoTenerArt1144
    (cantidadExistente : Nat) (esBeneficiarioArt1135 esInmuebleValorSinLimites : Bool) : Bool :=
  if cantidadExistente ≥ 1 then true
  else esBeneficiarioArt1135 && !esInmuebleValorSinLimites

/-- Art. 1145 CC: irrevocabilidad de la elección hecha una vez, salvo engaño o dolo. -/
def puedeRepetirEleccionLegadoArt1145 (eleccionYaHecha huboEnganoODolo : Bool) : Bool :=
  !eleccionYaHecha || huboEnganoODolo

/-- Art. 1146 CC: especie legada se debe en estado al tiempo de la muerte con utensilios necesarios existentes. -/
def incluyeUtensiliosNecesariosArt1146 (existenConLaEspecieAlMorir : Bool) : Bool :=
  existenConLaEspecieAlMorir

/-- Art. 1147 CC: agregaciones a predio legado después del testamento, medida de tierra y solar edificado. -/
def resultadoPredioAgregadoArt1147
    (esSolarEdificado esMedidaTierra indivisibleSinGravePerdida : Bool)
    (valorAnterior valorAgregaciones : CentavosUSD) : ResultadoPredioAgregadoArt1147 :=
  if esSolarEdificado then .soloValorSolar
  else if esMedidaTierra then .cosaOriginalSinAgregaciones
  else if !indivisibleSinGravePerdida then .cosaOriginalSinAgregaciones
  else if valorAgregaciones.valor > valorAnterior.valor then .soloValorAnterior
  else .todoPagandoAgregaciones

/-- Art. 1148 CC: legado de parte de predio incluye servidumbres necesarias para goce o cultivo. -/
def incluyeServidumbresNecesariasArt1148 (necesariasParaGoceOCultivo : Bool) : Bool :=
  necesariasParaGoceOCultivo

/-- Art. 1149 CC: casa con muebles (solo ajuar) y finca rural (solo cultivo/beneficio), salvo designación expresa. -/
def objetoIncluidoEnCasaOFincaArt1149
    (formaAjuarOCultivo designadoExpresamente : Bool) : Bool :=
  formaAjuarOCultivo || designadoExpresamente

/-- Art. 1150 CC: legado de rebaño comprende únicamente los animales existentes a la muerte del testador. -/
def animalesDebidosRebanoArt1150 (animalesALaMuerte : Nat) : Nat :=
  animalesALaMuerte

/-- Art. 1152 CC: la especie legada pasa al legatario con sus servidumbres y demás cargas reales. -/
def legatarioAsumeCargasRealesArt1152 (tieneServidumbreOCargaReal : Bool) : Bool :=
  tieneServidumbreOCargaReal

/-- Art. 1153 CC: cláusula de no enajenar se tiene por no escrita si no compromete derecho de tercero. -/
def clausulaNoEnajenarEficazArt1153 (comprometeDerechoTercero : Bool) : Bool :=
  comprometeDerechoTercero

/-- Art. 1154 CC: legado de crédito comprende intereses devengados y subsiste solo en la parte no cobrada. -/
def saldoSubsistenteLegadoCreditoArt1154
    (capitalOriginal interesesDevengados montoCobradoPorTestador : CentavosUSD) : CentavosUSD :=
  ⟨(capitalOriginal.valor + interesesDevengados.valor) - montoCobradoPorTestador.valor⟩

/-- Art. 1155 CC: legado de cosa empeñada al deudor extingue la prenda pero no la deuda salvo voluntad clara. -/
def extingueDeudaPorLegadoPrendaArt1155 (voluntadClaraExtinguirDeuda : Bool) : Bool :=
  voluntadClaraExtinguirDeuda

/-- Art. 1156 CC: condonación testamentaria de deuda frente a demanda, aceptación de pago o pago ignorado. -/
def legatarioReclamaPagoCondonadoArt1156
    (demandoTestador aceptoPagoTestador pagoSinNoticiaNiConsentimiento : Bool) : Bool :=
  !demandoTestador && !aceptoPagoTestador && pagoSinNoticiaNiConsentimiento

/-- Art. 1157 CC: condonación general sin cantidad solo abarca deudas existentes a la fecha del testamento. -/
def deudaCubiertaCondonacionGeneralArt1157 (fechaDeuda fechaTestamento : FechaCalendario) : Bool :=
  fechaLe fechaDeuda fechaTestamento

/-- Art. 1158 CC: legado a acreedor no se imputa a crédito salvo expresión o intención clara; si sí, acreedor elige. -/
def legadoImputableACreditoArt1158 (expresoOIntencionClara : Bool) : Bool :=
  expresoOIntencionClara

/-- Art. 1159 CC: mandato de pagar lo no debido se tiene por no escrito; exceso sobre deuda no se debe salvo donación. -/
def montoExigibleMandatoPagoArt1159
    (deudaReal montoMandadoPagar : CentavosUSD) (existeDeuda intencionDonarExceso : Bool) : CentavosUSD :=
  if !existeDeuda then ⟨0⟩
  else if montoMandadoPagar.valor > deudaReal.valor && !intencionDonarExceso then deudaReal
  else montoMandadoPagar

/-- Art. 1160 CC: deudas confesadas en testamento sin principio de prueba por escrito valen como legados gratuitos. -/
def tratadaComoLegadoGratuitoArt1160 (tienePrincipioPruebaEscrito : Bool) : Bool :=
  !tienePrincipioPruebaEscrito

/-- Art. 1161 CC: alimentos voluntarios; pensión anual de educación dura hasta que el legatario cumpla `18` años
    y cesa si muere antes. -/
def edadLimitePensionEducacionArt1161 : Anios := ⟨18⟩

def pensionEducacionVigenteArt1161 (edadLegatario : Anios) (legatarioVivo : Bool) : Bool :=
  legatarioVivo && decide (edadLegatario.valor < edadLimitePensionEducacionArt1161.valor)

/-- Art. 1162 CC: extinción o revocación del legado por destrucción, enajenación, gravamen o alteración sustancial. -/
def estadoLegadoPosteriorArt1162
    (especieDestruida enajenadaEnTodoOParte alteradaSustancialmenteMueble gravadaConPrendaOHipoteca : Bool) :
    EstadoLegadoPosteriorArt1162 :=
  if especieDestruida then .extinguidoPorDestruccion
  else if enajenadaEnTodoOParte || alteradaSustancialmenteMueble then .revocadoPorEnajenacionOAlteracion
  else if gravadaConPrendaOHipoteca then .vigenteConGravamenReal
  else .vigenteSinGravamen

/-- Art. 1163 CC: equivalencia legal entre donación revocable / por causa de muerte y entre vivos / irrevocable. -/
def clasificarDonacionArt1163 (revocableAArbitrio : Bool) : TipoDonacionArt1163 :=
  if revocableAArbitrio then .revocablePorCausaDeMuerte
  else .irrevocableEntreVivos

/-- Art. 1164 CC: validez de donación revocable según solemnidades, confirmación testamentaria o entre cónyuges. -/
def donacionRevocableValidaArt1164
    (conSolemnidadesDeClase entreVivosConReserva confirmadaEnTestamento entreConyuges : Bool) : Bool :=
  conSolemnidadesDeClase || entreConyuges || (entreVivosConReserva && confirmadaEnTestamento)

/-- Art. 1165 CC: nulidad por incapacidad de testar/donar o recibir, salvo entre cónyuges que vale como revocable. -/
def capacidadDonacionRevocableValidaArt1165
    (puedeTestarYDonar puedenRecibirReciprocamente entreConyuges : Bool) : Bool :=
  entreConyuges || (puedeTestarYDonar && puedenRecibirReciprocamente)

/-- Art. 1167 CC: donatario revocable con tradición tiene derechos/obligaciones de usufructuario sin caución salvo exigencia. -/
def donatarioRevocableDebeCaucionArt1167 (exigidaPorDonante : Bool) : Bool :=
  exigidaPorDonante

/-- Art. 1168 CC: preferencia de donaciones revocables a título singular con goce en vida sobre otros legados. -/
def prefiereSobreLegadosOrdinariosArt1168 (entregadoGoceEnVida bienesInsuficientes : Bool) : Bool :=
  entregadoGoceEnVida && bienesInsuficientes

/-- Art. 1169 CC: donación revocable universal o de cuota equivale a institución de heredero desde la muerte. -/
def donacionRevocableUniversalDaUsufructoEnVidaArt1169 (especiesEntregadas : Bool) : Bool :=
  especiesEntregadas

/-- Art. 1170 CC: donación revocable caduca si el donatario muere antes que el donante. -/
def donacionRevocableCaducaArt1170 (donatarioMurioAntesQueDonante : Bool) : Bool :=
  donatarioMurioAntesQueDonante

/-- Art. 1171 CC: confirmación automática al morir el donante sin revocación ni incapacidad/indignidad,
    salvo el caso del Art. 1164 inciso segundo. -/
def donacionRevocableConfirmadaArt1171
    (donanteMurioSinRevocar sobrevinoIncapacidadOIndignidad requiereConfirmacionArt1164Inc2 fueConfirmada : Bool) : Bool :=
  donanteMurioSinRevocar && !sobrevinoIncapacidadOIndignidad &&
  (!requiereConfirmacionArt1164Inc2 || fueConfirmada)

/-- Art. 1172 CC: revocación expresa o tácita de donaciones sigue reglas de herencias y legados. -/
def donacionQuedaRevocadaArt1172 (revocacionExpresa revocacionTacita : Bool) : Bool :=
  revocacionExpresa || revocacionTacita

/-- Art. 1174 CC: procedencia básica del acrecimiento cuando falta uno de los coasignatarios del mismo objeto. -/
def existeAcrecimientoBaseArt1174 (mismoObjetoDosOMas faltaUnCoasignatario : Bool) : Bool :=
  mismoObjetoDosOMas && faltaUnCoasignatario

/-- Art. 1175 CC: exclusión del acrecimiento entre cuotas distintas; procede entre coasignatarios de misma cuota o iguales partes. -/
def acrecimientoEntreCoasignatariosArt1175 (mismaParteOCuotaOIgualesPartes : Bool) : Bool :=
  mismaParteOCuotaOIgualesPartes

/-- Art. 1176 CC: acrecimiento en mismo instrumento (una o varias cláusulas); en dos instrumentos se presume revocado lo no común. -/
def acrecimientoSegunInstrumentoArt1176 (mismoInstrumento parteComunConPosterior : Bool) : Bool :=
  mismoInstrumento || parteComunConPosterior

/-- Art. 1177 CC: coasignatarios conjuntos solo faltan cuando faltan todos los miembros del conjunto. -/
def personaColectivaConjuntaFaltaArt1177 (todosFaltaron : Bool) : Bool :=
  todosFaltaron

/-- Art. 1178 CC: puede conservar propia porción y repudiar la que acrece, pero no al revés. -/
def aceptacionParcialAcrecimientoValidaArt1178 (conservaPropia aceptaAcrecida : Bool) : Bool :=
  conservaPropia || !aceptaAcrecida

/-- Art. 1179 CC: la porción que acrece transmite gravámenes salvo los de calidad/aptitud personal. -/
def gravamenTransitaEnAcrecimientoArt1179 (suponeCalidadOAptitudPersonal : Bool) : Bool :=
  !suponeCalidadOAptitudPersonal

/-- Art. 1180 CC: el derecho de transmisión del Art. 999 excluye el derecho de acrecer. -/
def acrecimientoPermitidoAnteTransmisionArt1180 (aplicaDerechoTransmisionArt999 : Bool) : Bool :=
  !aplicaDerechoTransmisionArt999

/-- Art. 1181 CC: usufructo, uso, habitación o pensión conjunta no se extinguen hasta que falte el último coasignatario. -/
def derechoGoceConjuntoExtinguidoArt1181 (coasignatariosVivos : Nat) : Bool :=
  decide (coasignatariosVivos == 0)

/-- Art. 1182 CC: el testador puede en todo caso prohibir el acrecimiento. -/
def acrecimientoPermitidoPorTestadorArt1182 (prohibidoPorTestador : Bool) : Bool :=
  !prohibidoPorTestador

/-- Art. 1183 CC: procedencia de la sustitución vulgar cuando no acepta o falta antes de deferirse. -/
def operaSustitucionVulgarArt1183
    (tipo : TipoSustitucionArt1183) (yaAcepto aceptacionInvalidada faltaPorNoAceptarOPremoriencia : Bool) : Bool :=
  match tipo with
  | .fideicomisaria => false
  | .vulgar => (!yaAcepto || aceptacionInvalidada) && faltaPorNoAceptarOPremoriencia

/-- Art. 1184 CC: sustitución expresa para un caso cubre cualquier otro caso de falta salvo voluntad contraria. -/
def sustitucionCubreOtroCasoFaltaArt1184 (voluntadContrariaTestador : Bool) : Bool :=
  !voluntadContrariaTestador

/-- Art. 1185 CC: validez de sustitución de uno o varios grados sucesivos. -/
def gradoSustitucionValidoArt1185 (grado : Nat) : Bool :=
  decide (grado ≥ 1)

/-- Art. 1186 CC: posibilidad de sustituir uno a muchos y muchos a uno. -/
def cardinalidadSustitucionValidaArt1186 (numDirectos numSustitutos : Nat) : Bool :=
  decide (numDirectos ≥ 1 && numSustitutos ≥ 1)

/-- Art. 1187 CC: sustitución recíproca entre `3` o más asignatarios divide la porción vacante a prorrata. -/
def minAsignatariosProrrataReciprocaArt1187 : Nat := 3

def cuotaSustitucionReciprocaArt1187
    (numAsignatariosReciprocos : Nat) (porcionVacante valorPropio sumaValoresRestantes : CentavosUSD) : CentavosUSD :=
  if numAsignatariosReciprocos < minAsignatariosProrrataReciprocaArt1187 || sumaValoresRestantes.valor == 0 then ⟨0⟩
  else ⟨(porcionVacante.valor * valorPropio.valor) / sumaValoresRestantes.valor⟩

/-- Art. 1188 CC: sustituto del sustituto asume mismos casos y cargas salvo orden distinta del testador. -/
def asumeMismasCargasSegundoSustitutoArt1188 (ordenDistintaTestador : Bool) : Bool :=
  !ordenDistintaTestador

/-- Art. 1189 CC: los descendientes del asignatario no se entienden tácitamente sustituidos salvo voluntad del testador. -/
def sustitucionTacitaDescendientesArt1189 (sustitucionExpresaTestador : Bool) : Bool :=
  sustitucionExpresaTestador

/-- Art. 1190 CC: jerarquía de prelación sucesoria: Transmisión > Sustitución > Acrecimiento. -/
def resolverPrelacionSucesoriaArt1190
    (aplicaTransmision aplicaSustitucion aplicaAcrecimiento : Bool) : DerechoSucesorioPrelacionArt1190 :=
  if aplicaTransmision then .transmision
  else if aplicaSustitucion then .sustitucion
  else if aplicaAcrecimiento then .acrecimiento
  else .ninguno

/-- Art. 1191 CC: calificación de sustitución fideicomisaria sujeta a condición resolutoria/adquisitiva. -/
def esSustitucionFideicomisariaArt1191 (sujetaACondicionPropiedadFiduciaria : Bool) : Bool :=
  sujetaACondicionPropiedadFiduciaria

/-- Art. 1192 CC: sustitutos de fideicomisario se entienden vulgares; ni fideicomisario ni sustituto
    transmiten su mera expectativa si faltan antes de cumplirse la condición. -/
def transmiteExpectativaFideicomisariaArt1192 (condicionCumplidaAntesDeFaltar : Bool) : Bool :=
  condicionCumplidaAntesDeFaltar

/-- Art. 1193 CC: presunción a favor de sustitución vulgar salvo exclusión manifiesta en el tenor. -/
def calificarSustitucionDudosaArt1193 (tenorExcluyeManifiestamenteVulgar : Bool) : TipoSustitucionArt1183 :=
  if tenorExcluyeManifiestamenteVulgar then .fideicomisaria
  else .vulgar

/-- Art. 1194 CC: reconocimiento de calidad de asignación forzosa que se suple aun contra el testamento. -/
def prevaleceAsignacionForzosaArt1194 (_tipo : TipoAsignacionForzosaArt1194) : Bool := true

/-- Art. 1195 CC: asignatarios de alimentos no devuelven por deudas; alimentos futuros pueden rebajarse
    si son desproporcionados al caudal efectivo. -/
def alimentosForzososExigenDevolucionArt1195 (_hayDeudasSucesorias : Bool) : Bool := false

def procedeRebajaAlimentosFuturosArt1195 (desproporcionadosAlCaudalEfectivo : Bool) : Bool :=
  desproporcionadosAlCaudalEfectivo

/-- Art. 1196 CC: titularidad base de porción conyugal cuando carece de lo necesario para congrua sustentación. -/
def tieneDerechoBasePorcionConyugalArt1196 (esConyugeSobreviviente careceDeCongruaSustentacion : Bool) : Bool :=
  esConyugeSobreviviente && careceDeCongruaSustentacion

/-- Art. 1197 CC: el derecho existente al fallecimiento no caduca por adquisición posterior de bienes. -/
def caducaPorcionPorBienesPosterioresArt1197 (_adquirioBienesDespues : Bool) : Bool := false

/-- Art. 1198 CC: quien no tuvo derecho al fallecimiento no lo adquiere después por caer en pobreza. -/
def adquierePorcionPorPobrezaPosteriorArt1198 (tuvoDerechoAlFallecimiento : Bool) : Bool :=
  tuvoDerechoAlFallecimiento

/-- Art. 1199 CC: cálculo del complemento de porción conyugal imputando bienes propios, asignaciones
    sucesorias y gananciales no renunciados. -/
def complementoPorcionConyugalArt1199
    (porcionConyugalBienes bienesPropiosConyuge otrosDerechosSucesorios gananciales : CentavosUSD)
    (renunciaGananciales : Bool) : CentavosUSD :=
  let imputado := bienesPropiosConyuge.valor + otrosDerechosSucesorios.valor +
    (if renunciaGananciales then 0 else gananciales.valor)
  ⟨porcionConyugalBienes.valor - imputado⟩

/-- Art. 1200 CC: derecho de opción del cónyuge entre retener lo propio o abandonar bienes para pedir porción. -/
def montoEfectivoOpcionConyugeArt1200
    (eligePorcionAbandonandoBienes : Bool) (porcionConyugal bienesPropiosYDeudas : CentavosUSD) : CentavosUSD :=
  if eligePorcionAbandonandoBienes then porcionConyugal
  else bienesPropiosYDeudas

/-- Art. 1201 CC: cuantía fija de la porción conyugal: cuarta parte (`1/4`) de los bienes en todo orden. -/
def denominadorPorcionConyugalArt1201 : Nat := 4

def montoPorcionConyugalArt1201 (bienesDifunto : CentavosUSD) : CentavosUSD :=
  ⟨bienesDifunto.valor / denominadorPorcionConyugalArt1201⟩

/-- Art. 1202 CC: sobrante percibido por el cónyuge sobre su porción conyugal se imputa a libre disposición. -/
def sobranteConyugeALibreDisposicionArt1202
    (totalPercibidoConyuge porcionConyugal : CentavosUSD) : CentavosUSD :=
  ⟨totalPercibidoConyuge.valor - porcionConyugal.valor⟩

/-- Art. 1203 CC: régimen de responsabilidad del cónyuge según título de imputación. -/
def regimenResponsabilidadConyugeArt1203
    (recibidoATituloUniversal imputadoMitadGananciales : Bool) : RegimenResponsabilidadConyugeArt1203 :=
  if recibidoATituloUniversal then .prorrataComoHeredero
  else if imputadoMitadGananciales then .especialSociedadConyugal
  else .subsidiariaComoLegatario

/-- Art. 1204 CC: los legitimarios tienen la calidad legal de herederos. -/
def esLegitimarioHerederoArt1204 (esLegitimario : Bool) : Bool :=
  esLegitimario

/-- Art. 1205 CC: enumeración taxativa de legitimarios: hijos y padres. -/
def esLegitimarioArt1205 (cat : CategoriaLegitimarioArt1205) : Bool :=
  match cat with
  | .hijo => true
  | .padre => true
  | .otroPariente => false

/-- Art. 1206 CC: concurrencia y exclusión de padres legitimarios cuando existen hijos con derecho. -/
def padresLegitimariosConcurrenArt1206 (existenHijosODescendientesRepresentantes : Bool) : Bool :=
  !existenHijosODescendientesRepresentantes

/-- Art. 1207 CC: distribución de la masa hereditaria líquida (mitad legítimas; con descendientes:
    cuarta mejoras y cuarta libre disposición; sin descendientes: mitad libre disposición). -/
def divisorMitadLegitimariaArt1207 : Nat := 2
def divisorCuartaParteArt1207 : Nat := 4

def distribuirMasaLegitimariaArt1207
    (acervoLiquidoOImaginario : CentavosUSD) (hayDescendientes : Bool) : RepartoMasaLegitimariaArt1207 :=
  let mitad := acervoLiquidoOImaginario.valor / divisorMitadLegitimariaArt1207
  if hayDescendientes then
    let cuarta := acervoLiquidoOImaginario.valor / divisorCuartaParteArt1207
    { mitadLegitimaria := ⟨mitad⟩, cuartaMejoras := ⟨cuarta⟩, porcionLibreDisposicion := ⟨cuarta⟩ }
  else
    { mitadLegitimaria := ⟨mitad⟩, cuartaMejoras := ⟨0⟩, porcionLibreDisposicion := ⟨mitad⟩ }

/-- Art. 1208 CC: formación del primer acervo imaginario sumando donaciones de legítimas/mejoras
    al valor de entrega y deducciones de porción conyugal. -/
def primerAcervoImaginarioArt1208
    (acervoLiquido donacionesLegitimasOMejoras deduccionesPorcionConyugal : CentavosUSD) : CentavosUSD :=
  ⟨acervoLiquido.valor + donacionesLegitimasOMejoras.valor + deduccionesPorcionConyugal.valor⟩

/-- Art. 1209 CC: segundo acervo imaginario cuando donaciones entre vivos a extraños exceden la cuarta
    parte (`1/4`) de la suma de dichas donaciones más el primer acervo imaginario. -/
def divisorCuartaDonacionesExtranosArt1209 : Nat := 4

def excesoDonacionesExtranosArt1209
    (donacionesAExtranos primerAcervo : CentavosUSD) : CentavosUSD :=
  let suma := donacionesAExtranos.valor + primerAcervo.valor
  let cuarta := suma / divisorCuartaDonacionesExtranosArt1209
  ⟨donacionesAExtranos.valor - cuarta⟩

def segundoAcervoImaginarioArt1209
    (donacionesAExtranos primerAcervo : CentavosUSD) : CentavosUSD :=
  ⟨primerAcervo.valor + (excesoDonacionesExtranosArt1209 donacionesAExtranos primerAcervo).valor⟩

/-- Art. 1210 CC: acción de inoficiosa donación sobre la parte excesiva empezando por donaciones más recientes;
    insolvencia de un donatario no grava a los demás. -/
def restitucionDonacionRecienteArt1210
    (menoscaboRestante montoDonacionMasReciente : CentavosUSD) : CentavosUSD :=
  ⟨Nat.min menoscaboRestante.valor montoDonacionMasReciente.valor⟩

/-- Art. 1211 CC: valor computable de donación deduciendo gravamen pecuniario y excluyendo regalos
    moderados de costumbre y dones manuales de poco valor. -/
def valorComputableDonacionArt1211
    (valorBruto gravamenPecuniario : CentavosUSD) (esRegaloCostumbreODonManualPocoValor : Bool) : CentavosUSD :=
  if esRegaloCostumbreODonManualPocoValor then ⟨0⟩
  else ⟨valorBruto.valor - gravamenPecuniario.valor⟩

/-- Art. 1212 CC: déficit para completar la mitad del acervo imaginario se saca preferentemente de los bienes. -/
def deficitLegitimaPrioritarioArt1212
    (acervoImaginario dadoEnLegitimas : CentavosUSD) : CentavosUSD :=
  let mitad := acervoImaginario.valor / divisorMitadLegitimariaArt1207
  ⟨mitad - dadoEnLegitimas.valor⟩

/-- Art. 1213 CC: cuota de legitimario que falta sin representación y deducciones de porción conyugal
    retornan a la mitad legitimaria. -/
def mitadLegitimariaAumentadaArt1213
    (mitadBase cuotaVacanteSinRepresentacion deduccionesRetornadas : CentavosUSD) : CentavosUSD :=
  ⟨mitadBase.valor + cuotaVacanteSinRepresentacion.valor + deduccionesRetornadas.valor⟩

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % de las 110 unidades del Bloque11
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-1104", categoria := .regla_determinista, resumen := "Validez de asignación para subsistencia mientras permanezca soltera o viuda.", funcionesAsociadas := ["provisionSubsistenciaSolteraOViudaValidaArt1104"] }
  , { unidadId := "art-1105", categoria := .regla_determinista, resumen := "Validez de condición de casarse o no con persona determinada o abrazar estado/profesión lícita.", funcionesAsociadas := ["condicionEstadoOProfesionValidaArt1105"] }
  , { unidadId := "art-1106", categoria := .regla_determinista, resumen := "Efectos de asignación bajo condición suspensiva: providencias conservativas, no transmisión y frutos.", funcionesAsociadas := ["efectosCondicionSuspensivaArt1106"] }
  , { unidadId := "art-1107", categoria := .no_operativa, resumen := "Remisión normativa pura de fideicomisos condicionales al Título De la propiedad fiduciaria.", funcionesAsociadas := [] }
  , { unidadId := "art-1108", categoria := .no_operativa, resumen := "Remisión normativa al Título De las obligaciones a plazo con las reglas siguientes.", funcionesAsociadas := [] }
  , { unidadId := "art-1109", categoria := .definicion, resumen := "Definición y clasificación cuatripartita del día cierto/incierto y determinado/indeterminado.", funcionesAsociadas := ["TipoDiaAsignacionArt1109", "clasificarDiaAsignacionArt1109"] }
  , { unidadId := "art-1110", categoria := .regla_determinista, resumen := "Asignación desde día llegado antes de la muerte del testador se debe desde apertura.", funcionesAsociadas := ["exigibleDesdeAperturaDiaAnteriorArt1110"] }
  , { unidadId := "art-1111", categoria := .regla_determinista, resumen := "El día incierto e indeterminado constituye siempre verdadera condición.", funcionesAsociadas := ["esCondicionPorDiaInciertoIndetArt1111"] }
  , { unidadId := "art-1112", categoria := .regla_determinista, resumen := "Asignación desde día cierto y determinado da propiedad desde la muerte salvo condición de existir.", funcionesAsociadas := ["efectosDesdeDiaCiertoDetArt1112"] }
  , { unidadId := "art-1113", categoria := .regla_derrotable, resumen := "Asignación desde día cierto indeterminado exige existir ese día salvo certeza de permanencia.", funcionesAsociadas := ["asignacionDesdeDiaCiertoIndetAdquiridaArt1113"] }
  , { unidadId := "art-1114", categoria := .regla_determinista, resumen := "Toda asignación desde día incierto, determinado o no, es siempre condicional.", funcionesAsociadas := ["asignacionDesdeDiaInciertoEsCondicionalArt1114"] }
  , { unidadId := "art-1115", categoria := .regla_determinista, resumen := "Asignación hasta día cierto como usufructo y límite máximo de 30 años para corporaciones.", funcionesAsociadas := ["maxAniosPrestacionCorporacionArt1115", "duracionCorporacionValidaArt1115", "prestacionPeriodicaTransmisibleArt1115"] }
  , { unidadId := "art-1116", categoria := .regla_determinista, resumen := "Asignación hasta día incierto pero determinado unido a existencia como usufructo.", funcionesAsociadas := ["constituyeUsufructoHastaDiaInciertoDetArt1116"] }
  , { unidadId := "art-1117", categoria := .definicion, resumen := "Definición del modo y su distinción frente a la condición suspensiva.", funcionesAsociadas := ["modoSuspendeAdquisicionArt1117"] }
  , { unidadId := "art-1118", categoria := .regla_determinista, resumen := "Cláusula resolutoria modal requiere expresión testamentaria.", funcionesAsociadas := ["clausulaResolutoriaModalOperaArt1118"] }
  , { unidadId := "art-1119", categoria := .regla_determinista, resumen := "Adquisición modal exenta de fianza o caución previa de restitución.", funcionesAsociadas := ["exigeCaucionAdquisicionModalArt1119"] }
  , { unidadId := "art-1120", categoria := .regla_derrotable, resumen := "Modo en beneficio exclusivo del asignatario no obliga salvo cláusula resolutoria.", funcionesAsociadas := ["modoBeneficioExclusivoObligaArt1120"] }
  , { unidadId := "art-1121", categoria := .regla_derrotable, resumen := "Régimen por imposibilidad total, parcial o ilegalidad del modo.", funcionesAsociadas := ["RegimenImposibilidadModoArt1121", "regimenImposibilidadModoArt1121"] }
  , { unidadId := "art-1122", categoria := .regla_mixta, resumen := "Determinación judicial supletoria del modo asegurando al menos 1/5 del valor asignado.", funcionesAsociadas := ["denominadorBeneficioMinimoModalArt1122", "beneficioMinimoModalArt1122", "determinacionJudicialModoValidaArt1122"] }
  , { unidadId := "art-1123", categoria := .regla_determinista, resumen := "Transmisibilidad del modo a herederos cuando es fungible el ejecutor.", funcionesAsociadas := ["modoTransmisibleAHerederosArt1123"] }
  , { unidadId := "art-1124", categoria := .regla_determinista, resumen := "Liquidación tras cláusula resolutoria excluyendo del acrecimiento al asignatario incumplido.", funcionesAsociadas := ["distribucionResolucionModalArt1124"] }
  , { unidadId := "art-1125", categoria := .definicion, resumen := "Asignatarios a título universal son herederos y representan al testador.", funcionesAsociadas := ["esHerederoUniversalArt1125"] }
  , { unidadId := "art-1126", categoria := .regla_determinista, resumen := "Cómputo de cuota para herederos instituidos sin designación de cuota.", funcionesAsociadas := ["cuotaHerederoSinDesignacionBpsArt1126"] }
  , { unidadId := "art-1127", categoria := .regla_determinista, resumen := "Cómputo de cuota del asignatario del remanente.", funcionesAsociadas := ["cuotaRemanenteBpsArt1127"] }
  , { unidadId := "art-1128", categoria := .regla_determinista, resumen := "Llamamiento supletorio de herederos abintestato al remanente o totalidad.", funcionesAsociadas := ["cuotaAbintestatoSupletoriaBpsArt1128"] }
  , { unidadId := "art-1129", categoria := .regla_determinista, resumen := "Cuota del heredero universal cuando las cuotas completan o exceden la unidad.", funcionesAsociadas := ["cuotaHerederoUniversalExcesoArt1129"] }
  , { unidadId := "art-1130", categoria := .regla_determinista, resumen := "Reducción de cuotas hereditarias a común denominador.", funcionesAsociadas := ["sumaNumeradoresHerenciaArt1130", "montoCuotaEfectivaArt1130"] }
  , { unidadId := "art-1131", categoria := .regla_derrotable, resumen := "Subordinación de disposiciones del Título a la acción de reforma.", funcionesAsociadas := ["sujetoAAccionReformaArt1131"] }
  , { unidadId := "art-1132", categoria := .definicion, resumen := "Calidad de legatarios y responsabilidad subsidiaria o por reforma.", funcionesAsociadas := ["legatarioRespondeSubsidiariamenteArt1132"] }
  , { unidadId := "art-1133", categoria := .regla_derrotable, resumen := "Nulidad del legado de cosa inapropiable o de uso público salvo cese previo.", funcionesAsociadas := ["legadoCosaApropiableValidoArt1133"] }
  , { unidadId := "art-1134", categoria := .regla_mixta, resumen := "Obligación de adquirir especie ajena o pagar su justo precio.", funcionesAsociadas := ["debeJustoPrecioEspecieAjenaArt1134"] }
  , { unidadId := "art-1135", categoria := .regla_derrotable, resumen := "Nulidad de legado de especie ajena salvo conocimiento del testador o parentesco cercano.", funcionesAsociadas := ["legadoEspecieAjenaValidoArt1135"] }
  , { unidadId := "art-1136", categoria := .regla_determinista, resumen := "Convalidación si la especie ajena pasa al dominio del testador u obligado antes del deceso.", funcionesAsociadas := ["legadoConvalidadoPorDominioPrevioArt1136"] }
  , { unidadId := "art-1137", categoria := .regla_determinista, resumen := "Entrega de especie ajena adquirida tras la muerte contra restitución del precio.", funcionesAsociadas := ["reclamoEspecieAjenaPostMuerteValidoArt1137"] }
  , { unidadId := "art-1138", categoria := .regla_determinista, resumen := "Presunción de legado limitado a la cuota o derecho del testador u obligado.", funcionesAsociadas := ["cuotaLegadaPresuntaBpsArt1138"] }
  , { unidadId := "art-1139", categoria := .regla_determinista, resumen := "Regla de especie legada con designación de lugar de guarda.", funcionesAsociadas := ["procedeLegadoEspecieLugarArt1139"] }
  , { unidadId := "art-1140", categoria := .regla_determinista, resumen := "Determinación cuantitativa del legado de cosa fungible y cláusula de lugar.", funcionesAsociadas := ["cantidadDebidaLegadoFungibleArt1140"] }
  , { unidadId := "art-1141", categoria := .regla_determinista, resumen := "Validez del legado de cosa futura sujeto a su existencia.", funcionesAsociadas := ["legadoCosaFuturaEfectivoArt1141"] }
  , { unidadId := "art-1142", categoria := .regla_determinista, resumen := "Legado indeterminado dentro de especies del patrimonio exige mediana calidad.", funcionesAsociadas := ["legadoUnaEntreVariasPatrimonioValidoArt1142"] }
  , { unidadId := "art-1143", categoria := .regla_determinista, resumen := "Legado de género ilimitado impone dar cosa de mediana calidad o valor.", funcionesAsociadas := ["cumpleLegadoGeneroIlimitadoArt1143"] }
  , { unidadId := "art-1144", categoria := .regla_determinista, resumen := "Legado de cosa que testador creyó tener y distinción para inmuebles sin límite de valor.", funcionesAsociadas := ["procedeLegadoCreidoTenerArt1144"] }
  , { unidadId := "art-1145", categoria := .regla_derrotable, resumen := "Irrevocabilidad de la elección del objeto legado salvo engaño o dolo.", funcionesAsociadas := ["puedeRepetirEleccionLegadoArt1145"] }
  , { unidadId := "art-1146", categoria := .regla_determinista, resumen := "Estado de entrega de la especie legada y sus utensilios necesarios.", funcionesAsociadas := ["incluyeUtensiliosNecesariosArt1146"] }
  , { unidadId := "art-1147", categoria := .regla_determinista, resumen := "Reglas de agregaciones posteriores a predios, medida de tierra y solar edificado.", funcionesAsociadas := ["ResultadoPredioAgregadoArt1147", "resultadoPredioAgregadoArt1147"] }
  , { unidadId := "art-1148", categoria := .regla_determinista, resumen := "Inclusión de servidumbres necesarias al legar parte de un predio.", funcionesAsociadas := ["incluyeServidumbresNecesariasArt1148"] }
  , { unidadId := "art-1149", categoria := .regla_determinista, resumen := "Alcance del legado de casa con muebles y finca rural.", funcionesAsociadas := ["objetoIncluidoEnCasaOFincaArt1149"] }
  , { unidadId := "art-1150", categoria := .regla_determinista, resumen := "Determinación del legado de rebaño según animales existentes al fallecimiento.", funcionesAsociadas := ["animalesDebidosRebanoArt1150"] }
  , { unidadId := "art-1151", categoria := .no_operativa, resumen := "Remisión pura al parágrafo precedente para división de cuotas entre legatarios.", funcionesAsociadas := [] }
  , { unidadId := "art-1152", categoria := .regla_determinista, resumen := "Transmisión de la especie legada con servidumbres y cargas reales.", funcionesAsociadas := ["legatarioAsumeCargasRealesArt1152"] }
  , { unidadId := "art-1153", categoria := .regla_derrotable, resumen := "Ineficacia de cláusula de no enajenar salvo compromiso de derecho de tercero.", funcionesAsociadas := ["clausulaNoEnajenarEficazArt1153"] }
  , { unidadId := "art-1154", categoria := .regla_determinista, resumen := "Legado de créditos e intereses devengados en la parte no cobrada.", funcionesAsociadas := ["saldoSubsistenteLegadoCreditoArt1154"] }
  , { unidadId := "art-1155", categoria := .regla_derrotable, resumen := "Legado de prenda al deudor extingue la garantía y no la deuda salvo voluntad clara.", funcionesAsociadas := ["extingueDeudaPorLegadoPrendaArt1155"] }
  , { unidadId := "art-1156", categoria := .regla_determinista, resumen := "Revocación tácita de condonación testamentaria y reclamo por pago ignorado.", funcionesAsociadas := ["legatarioReclamaPagoCondonadoArt1156"] }
  , { unidadId := "art-1157", categoria := .regla_determinista, resumen := "Alcance temporal de condonación general hasta la fecha del testamento.", funcionesAsociadas := ["deudaCubiertaCondonacionGeneralArt1157"] }
  , { unidadId := "art-1158", categoria := .regla_derrotable, resumen := "No imputación de legado al crédito del acreedor salvo expresión o intención clara.", funcionesAsociadas := ["legadoImputableACreditoArt1158"] }
  , { unidadId := "art-1159", categoria := .regla_determinista, resumen := "Invalidez del mandato de pagar lo indebido y límite del exceso salvo intención de donar.", funcionesAsociadas := ["montoExigibleMandatoPagoArt1159"] }
  , { unidadId := "art-1160", categoria := .regla_determinista, resumen := "Calificación como legado gratuito de deudas confesadas sin principio de prueba por escrito.", funcionesAsociadas := ["tratadaComoLegadoGratuitoArt1160"] }
  , { unidadId := "art-1161", categoria := .regla_mixta, resumen := "Alimentos voluntarios y extinción de pensión de educación al cumplir 18 años o morir antes.", funcionesAsociadas := ["edadLimitePensionEducacionArt1161", "pensionEducacionVigenteArt1161"] }
  , { unidadId := "art-1162", categoria := .regla_determinista, resumen := "Extinción y revocación del legado por destrucción, enajenación o alteración sustancial.", funcionesAsociadas := ["EstadoLegadoPosteriorArt1162", "estadoLegadoPosteriorArt1162"] }
  , { unidadId := "art-1163", categoria := .definicion, resumen := "Definición de donación revocable (por causa de muerte) frente a donación entre vivos.", funcionesAsociadas := ["TipoDonacionArt1163", "clasificarDonacionArt1163"] }
  , { unidadId := "art-1164", categoria := .regla_derrotable, resumen := "Solemnidades, confirmación testamentaria y régimen especial entre cónyuges.", funcionesAsociadas := ["donacionRevocableValidaArt1164"] }
  , { unidadId := "art-1165", categoria := .regla_derrotable, resumen := "Nulidad por incapacidad de testar/donar o recibir, con excepción entre cónyuges.", funcionesAsociadas := ["capacidadDonacionRevocableValidaArt1165"] }
  , { unidadId := "art-1166", categoria := .no_operativa, resumen := "Remisión normativa pura del otorgamiento de donaciones revocables al Art. 1038.", funcionesAsociadas := [] }
  , { unidadId := "art-1167", categoria := .regla_derrotable, resumen := "Derechos de usufructuario tras tradición en donación revocable sin caución salvo exigencia.", funcionesAsociadas := ["donatarioRevocableDebeCaucionArt1167"] }
  , { unidadId := "art-1168", categoria := .regla_determinista, resumen := "Asimilación a legados anticipados y preferencia frente a legados sin goce en vida.", funcionesAsociadas := ["prefiereSobreLegadosOrdinariosArt1168"] }
  , { unidadId := "art-1169", categoria := .regla_determinista, resumen := "Donación revocable universal o de cuota como institución de heredero con usufructo en vida.", funcionesAsociadas := ["donacionRevocableUniversalDaUsufructoEnVidaArt1169"] }
  , { unidadId := "art-1170", categoria := .regla_determinista, resumen := "Caducidad de la donación revocable por premoriencia del donatario.", funcionesAsociadas := ["donacionRevocableCaducaArt1170"] }
  , { unidadId := "art-1171", categoria := .regla_derrotable, resumen := "Confirmación automática de la donación revocable al fallecer el donante sin revocarla.", funcionesAsociadas := ["donacionRevocableConfirmadaArt1171"] }
  , { unidadId := "art-1172", categoria := .regla_determinista, resumen := "Revocación expresa o tácita de donaciones revocables.", funcionesAsociadas := ["donacionQuedaRevocadaArt1172"] }
  , { unidadId := "art-1173", categoria := .no_operativa, resumen := "Remisión normativa pura de donaciones revocables a reglas de asignaciones forzosas.", funcionesAsociadas := [] }
  , { unidadId := "art-1174", categoria := .definicion, resumen := "Definición del derecho de acrecer entre coasignatarios del mismo objeto.", funcionesAsociadas := ["existeAcrecimientoBaseArt1174"] }
  , { unidadId := "art-1175", categoria := .regla_determinista, resumen := "Exclusión del acrecimiento entre distintas partes o cuotas.", funcionesAsociadas := ["acrecimientoEntreCoasignatariosArt1175"] }
  , { unidadId := "art-1176", categoria := .regla_determinista, resumen := "Acrecimiento según llamamiento en uno o varios instrumentos testamentarios.", funcionesAsociadas := ["acrecimientoSegunInstrumentoArt1176"] }
  , { unidadId := "art-1177", categoria := .regla_determinista, resumen := "Cómputo de coasignatarios conjuntos como una sola persona.", funcionesAsociadas := ["personaColectivaConjuntaFaltaArt1177"] }
  , { unidadId := "art-1178", categoria := .regla_determinista, resumen := "Regla de aceptación o repudiación selectiva de la porción acrecida.", funcionesAsociadas := ["aceptacionParcialAcrecimientoValidaArt1178"] }
  , { unidadId := "art-1179", categoria := .regla_derrotable, resumen := "Transmisión de gravámenes en la porción acrecida salvo los personalísimos.", funcionesAsociadas := ["gravamenTransitaEnAcrecimientoArt1179"] }
  , { unidadId := "art-1180", categoria := .regla_determinista, resumen := "Exclusión del derecho de acrecer por el derecho de transmisión del Art. 999.", funcionesAsociadas := ["acrecimientoPermitidoAnteTransmisionArt1180"] }
  , { unidadId := "art-1181", categoria := .regla_determinista, resumen := "Supervivencia del acrecimiento en usufructo, uso, habitación y pensión hasta el último titular.", funcionesAsociadas := ["derechoGoceConjuntoExtinguidoArt1181"] }
  , { unidadId := "art-1182", categoria := .regla_determinista, resumen := "Facultad absoluta del testador para prohibir el acrecimiento.", funcionesAsociadas := ["acrecimientoPermitidoPorTestadorArt1182"] }
  , { unidadId := "art-1183", categoria := .definicion, resumen := "Definición de sustitución vulgar y fideicomisaria y presupuestos de falta.", funcionesAsociadas := ["TipoSustitucionArt1183", "operaSustitucionVulgarArt1183"] }
  , { unidadId := "art-1184", categoria := .regla_derrotable, resumen := "Extensión de la sustitución expresa a todo otro evento de falta salvo voluntad contraria.", funcionesAsociadas := ["sustitucionCubreOtroCasoFaltaArt1184"] }
  , { unidadId := "art-1185", categoria := .regla_determinista, resumen := "Admisibilidad de sustituciones sucesivas de varios grados.", funcionesAsociadas := ["gradoSustitucionValidoArt1185"] }
  , { unidadId := "art-1186", categoria := .regla_determinista, resumen := "Admisibilidad de sustitución plural uno a muchos y muchos a uno.", funcionesAsociadas := ["cardinalidadSustitucionValidaArt1186"] }
  , { unidadId := "art-1187", categoria := .regla_determinista, resumen := "Prorrateo de porción vacante en sustitución recíproca de tres o más asignatarios.", funcionesAsociadas := ["minAsignatariosProrrataReciprocaArt1187", "cuotaSustitucionReciprocaArt1187"] }
  , { unidadId := "art-1188", categoria := .regla_derrotable, resumen := "Subrogación de casos y cargas en el sustituto del sustituto salvo orden contraria.", funcionesAsociadas := ["asumeMismasCargasSegundoSustitutoArt1188"] }
  , { unidadId := "art-1189", categoria := .regla_determinista, resumen := "Inexistencia de sustitución tácita a favor de descendientes del asignatario.", funcionesAsociadas := ["sustitucionTacitaDescendientesArt1189"] }
  , { unidadId := "art-1190", categoria := .regla_determinista, resumen := "Prelación legal: transmisión excluye sustitución y sustitución excluye acrecimiento.", funcionesAsociadas := ["DerechoSucesorioPrelacionArt1190", "resolverPrelacionSucesoriaArt1190"] }
  , { unidadId := "art-1191", categoria := .definicion, resumen := "Definición de sustitución fideicomisaria y sujeción a propiedad fiduciaria.", funcionesAsociadas := ["esSustitucionFideicomisariaArt1191"] }
  , { unidadId := "art-1192", categoria := .regla_determinista, resumen := "Calificación vulgar de sustitutos del fideicomisario e intransmisibilidad de expectativa.", funcionesAsociadas := ["transmiteExpectativaFideicomisariaArt1192"] }
  , { unidadId := "art-1193", categoria := .regla_derrotable, resumen := "Presunción de sustitución vulgar salvo exclusión manifiesta en el tenor.", funcionesAsociadas := ["calificarSustitucionDudosaArt1193"] }
  , { unidadId := "art-1194", categoria := .definicion, resumen := "Enumeración taxativa de asignaciones forzosas y su prevalencia legal.", funcionesAsociadas := ["TipoAsignacionForzosaArt1194", "prevaleceAsignacionForzosaArt1194"] }
  , { unidadId := "art-1195", categoria := .regla_mixta, resumen := "Irrepetibilidad de alimentos forzosos y rebaja eventual de futuros desproporcionados.", funcionesAsociadas := ["alimentosForzososExigenDevolucionArt1195", "procedeRebajaAlimentosFuturosArt1195"] }
  , { unidadId := "art-1196", categoria := .definicion, resumen := "Definición de porción conyugal vinculada a falta de congrua sustentación.", funcionesAsociadas := ["tieneDerechoBasePorcionConyugalArt1196"] }
  , { unidadId := "art-1197", categoria := .regla_determinista, resumen := "Consolidación del derecho al fallecer sin caducidad por bienes posteriores.", funcionesAsociadas := ["caducaPorcionPorBienesPosterioresArt1197"] }
  , { unidadId := "art-1198", categoria := .regla_determinista, resumen := "Improcedencia de porción conyugal por pobreza sobreviniente tras el fallecimiento.", funcionesAsociadas := ["adquierePorcionPorPobrezaPosteriorArt1198"] }
  , { unidadId := "art-1199", categoria := .regla_determinista, resumen := "Complemento de porción conyugal e imputación de derechos sucesorios y gananciales.", funcionesAsociadas := ["complementoPorcionConyugalArt1199"] }
  , { unidadId := "art-1200", categoria := .regla_determinista, resumen := "Opción del cónyuge entre retener lo propio o abandonar bienes por porción conyugal.", funcionesAsociadas := ["montoEfectivoOpcionConyugeArt1200"] }
  , { unidadId := "art-1201", categoria := .regla_determinista, resumen := "Cuantía de porción conyugal fijada en la cuarta parte de los bienes en todo orden.", funcionesAsociadas := ["denominadorPorcionConyugalArt1201", "montoPorcionConyugalArt1201"] }
  , { unidadId := "art-1202", categoria := .regla_determinista, resumen := "Imputación a libre disposición del sobrante percibido por el cónyuge.", funcionesAsociadas := ["sobranteConyugeALibreDisposicionArt1202"] }
  , { unidadId := "art-1203", categoria := .regla_determinista, resumen := "Responsabilidad del cónyuge a prorrata, especial por gananciales o subsidiaria.", funcionesAsociadas := ["RegimenResponsabilidadConyugeArt1203", "regimenResponsabilidadConyugeArt1203"] }
  , { unidadId := "art-1204", categoria := .definicion, resumen := "Definición de legítima y carácter hereditario de los legitimarios.", funcionesAsociadas := ["esLegitimarioHerederoArt1204"] }
  , { unidadId := "art-1205", categoria := .definicion, resumen := "Enumeración taxativa de legitimarios: hijos y padres.", funcionesAsociadas := ["CategoriaLegitimarioArt1205", "esLegitimarioArt1205"] }
  , { unidadId := "art-1206", categoria := .regla_determinista, resumen := "Concurrencia, exclusión y representación de legitimarios según sucesión intestada.", funcionesAsociadas := ["padresLegitimariosConcurrenArt1206"] }
  , { unidadId := "art-1207", categoria := .regla_determinista, resumen := "División de masa sucesoria en mitad legitimaria, cuarta de mejoras y libre disposición.", funcionesAsociadas := ["RepartoMasaLegitimariaArt1207", "distribuirMasaLegitimariaArt1207"] }
  , { unidadId := "art-1208", categoria := .regla_determinista, resumen := "Formación del primer acervo imaginario con acumulación de donaciones y deducciones.", funcionesAsociadas := ["primerAcervoImaginarioArt1208"] }
  , { unidadId := "art-1209", categoria := .regla_determinista, resumen := "Segundo acervo imaginario por exceso de donaciones a extraños sobre la cuarta parte.", funcionesAsociadas := ["divisorCuartaDonacionesExtranosArt1209", "excesoDonacionesExtranosArt1209", "segundoAcervoImaginarioArt1209"] }
  , { unidadId := "art-1210", categoria := .regla_determinista, resumen := "Acción de inoficiosa donación en orden cronológico inverso sin solidaridad por insolvencia.", funcionesAsociadas := ["restitucionDonacionRecienteArt1210"] }
  , { unidadId := "art-1211", categoria := .regla_determinista, resumen := "Cálculo neto de donación descontando gravámenes y excluyendo regalos de costumbre.", funcionesAsociadas := ["valorComputableDonacionArt1211"] }
  , { unidadId := "art-1212", categoria := .regla_determinista, resumen := "Preferencia absoluta para enterar el déficit de la mitad legitimaria.", funcionesAsociadas := ["deficitLegitimaPrioritarioArt1212"] }
  , { unidadId := "art-1213", categoria := .regla_determinista, resumen := "Agregación de porción vacante sin representación y deducciones conyugales a mitad legitimaria.", funcionesAsociadas := ["mitadLegitimariaAumentadaArt1213"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b11_dia_incierto_siempre_condicional_art1111_1114 :
    asignacionDesdeDiaInciertoEsCondicionalArt1114 .inciertoYDeterminado = true ∧
    asignacionDesdeDiaInciertoEsCondicionalArt1114 .inciertoEIndeterminado = true ∧
    esCondicionPorDiaInciertoIndetArt1111 .inciertoEIndeterminado = true := by
  decide

theorem thm_cc_b11_modo_no_suspende_ni_exige_caucion_art1117_1119 :
    ∀ (b : Bool),
      modoSuspendeAdquisicionArt1117 b = false ∧
      exigeCaucionAdquisicionModalArt1119 b = false := by
  intro b
  exact ⟨rfl, rfl⟩

theorem thm_cc_b11_prelacion_transmision_excluye_sustitucion_y_acrecimiento_art1190 :
    ∀ (s a : Bool),
      resolverPrelacionSucesoriaArt1190 true s a = .transmision ∧
      acrecimientoPermitidoAnteTransmisionArt1180 true = false := by
  intro s a
  exact ⟨rfl, rfl⟩

theorem thm_cc_b11_sustitucion_excluye_acrecimiento_art1190 :
    ∀ (a : Bool),
      resolverPrelacionSucesoriaArt1190 false true a = .sustitucion := by
  intro a
  rfl

theorem thm_cc_b11_beneficio_modal_minimo_quinta_parte_art1122 :
    ∀ (v : CentavosUSD),
      (beneficioMinimoModalArt1122 v).valor * 5 ≤ v.valor := by
  intro v
  unfold beneficioMinimoModalArt1122 denominadorBeneficioMinimoModalArt1122
  exact Nat.div_mul_le_self v.valor 5

theorem thm_cc_b11_porcion_conyugal_es_cuarta_parte_art1201 :
    ∀ (b : CentavosUSD),
      (montoPorcionConyugalArt1201 b).valor * 4 ≤ b.valor := by
  intro b
  unfold montoPorcionConyugalArt1201 denominadorPorcionConyugalArt1201
  exact Nat.div_mul_le_self b.valor 4

theorem thm_cc_b11_masa_legitimaria_suma_acotada_art1207 :
    ∀ (m : CentavosUSD) (desc : Bool),
      let r := distribuirMasaLegitimariaArt1207 m desc
      r.mitadLegitimaria.valor + r.cuartaMejoras.valor + r.porcionLibreDisposicion.valor ≤ m.valor := by
  intro m desc
  unfold distribuirMasaLegitimariaArt1207 divisorMitadLegitimariaArt1207 divisorCuartaParteArt1207
  cases desc <;> simp only [Bool.false_eq_true, ↓reduceIte] <;> omega

theorem thm_cc_b11_segundo_acervo_no_menor_que_primero_art1209 :
    ∀ (d p : CentavosUSD),
      p.valor ≤ (segundoAcervoImaginarioArt1209 d p).valor := by
  intro d p
  unfold segundoAcervoImaginarioArt1209
  exact Nat.le_add_right _ _

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    provisionSubsistenciaSolteraOViudaValidaArt1104 .usufructo true = true ∧
    provisionSubsistenciaSolteraOViudaValidaArt1104 .pensionPeriodica false = false ∧
    condicionEstadoOProfesionValidaArt1105 true false = true ∧
    condicionEstadoOProfesionValidaArt1105 false false = false ∧
    efectosCondicionSuspensivaArt1106 false true true = (false, false, false) ∧
    efectosCondicionSuspensivaArt1106 false false false = (true, false, false) ∧
    efectosCondicionSuspensivaArt1106 true false false = (false, true, false) ∧
    efectosCondicionSuspensivaArt1106 true false true = (false, true, true) ∧
    clasificarDiaAsignacionArt1109 true true = .ciertoYDeterminado ∧
    clasificarDiaAsignacionArt1109 true false = .ciertoEIndeterminado ∧
    clasificarDiaAsignacionArt1109 false true = .inciertoYDeterminado ∧
    clasificarDiaAsignacionArt1109 false false = .inciertoEIndeterminado ∧
    exigibleDesdeAperturaDiaAnteriorArt1110 true true = true ∧
    exigibleDesdeAperturaDiaAnteriorArt1110 false true = false ∧
    esCondicionPorDiaInciertoIndetArt1111 .ciertoYDeterminado = false ∧
    esCondicionPorDiaInciertoIndetArt1111 .inciertoEIndeterminado = true ∧
    efectosDesdeDiaCiertoDetArt1112 false false = (true, false) ∧
    efectosDesdeDiaCiertoDetArt1112 true false = (false, false) ∧
    efectosDesdeDiaCiertoDetArt1112 true true = (true, true) ∧
    asignacionDesdeDiaCiertoIndetAdquiridaArt1113 false true = true ∧
    asignacionDesdeDiaCiertoIndetAdquiridaArt1113 false false = false ∧
    asignacionDesdeDiaInciertoEsCondicionalArt1114 .ciertoEIndeterminado = false ∧
    asignacionDesdeDiaInciertoEsCondicionalArt1114 .inciertoYDeterminado = true ∧
    duracionCorporacionValidaArt1115 true ⟨29⟩ = true ∧
    duracionCorporacionValidaArt1115 true ⟨30⟩ = true ∧
    duracionCorporacionValidaArt1115 true ⟨31⟩ = false ∧
    duracionCorporacionValidaArt1115 false ⟨50⟩ = true ∧
    prestacionPeriodicaTransmisibleArt1115 true = false ∧
    prestacionPeriodicaTransmisibleArt1115 false = true ∧
    constituyeUsufructoHastaDiaInciertoDetArt1116 false true = true ∧
    constituyeUsufructoHastaDiaInciertoDetArt1116 true true = false := by
  decide

example :
    modoSuspendeAdquisicionArt1117 true = false ∧
    clausulaResolutoriaModalOperaArt1118 true true = true ∧
    clausulaResolutoriaModalOperaArt1118 false true = false ∧
    exigeCaucionAdquisicionModalArt1119 true = false ∧
    modoBeneficioExclusivoObligaArt1120 true false = false ∧
    modoBeneficioExclusivoObligaArt1120 true true = true ∧
    regimenImposibilidadModoArt1121 true false false true = .disposicionInvalida ∧
    regimenImposibilidadModoArt1121 false false true true = .subsisteSinGravamen ∧
    regimenImposibilidadModoArt1121 false true false true = .cumplimientoAnalogoJudicial ∧
    regimenImposibilidadModoArt1121 false false false false = .cumplimientoNormal ∧
    beneficioMinimoModalArt1122 ⟨100⟩ = ⟨20⟩ ∧
    determinacionJudicialModoValidaArt1122 ⟨100⟩ ⟨19⟩ = false ∧
    determinacionJudicialModoValidaArt1122 ⟨100⟩ ⟨20⟩ = true ∧
    determinacionJudicialModoValidaArt1122 ⟨100⟩ ⟨21⟩ = true ∧
    modoTransmisibleAHerederosArt1123 true = true ∧
    modoTransmisibleAHerederosArt1123 false = false ∧
    distribucionResolucionModalArt1124 ⟨1000⟩ ⟨300⟩ = (⟨300⟩, ⟨700⟩) ∧
    esHerederoUniversalArt1125 true = true ∧
    cuotaHerederoSinDesignacionBpsArt1126 4000 0 = ⟨0⟩ ∧
    cuotaHerederoSinDesignacionBpsArt1126 10000 2 = ⟨0⟩ ∧
    cuotaHerederoSinDesignacionBpsArt1126 4000 2 = ⟨3000⟩ ∧
    cuotaRemanenteBpsArt1127 1 5000 = ⟨10000⟩ ∧
    cuotaRemanenteBpsArt1127 0 9999 = ⟨1⟩ ∧
    cuotaRemanenteBpsArt1127 0 10000 = ⟨0⟩ ∧
    cuotaRemanenteBpsArt1127 0 10001 = ⟨0⟩ ∧
    cuotaAbintestatoSupletoriaBpsArt1128 1 0 = ⟨0⟩ ∧
    cuotaAbintestatoSupletoriaBpsArt1128 0 0 = ⟨10000⟩ ∧
    cuotaAbintestatoSupletoriaBpsArt1128 0 10000 = ⟨0⟩ ∧
    cuotaAbintestatoSupletoriaBpsArt1128 0 6000 = ⟨4000⟩ ∧
    cuotaHerederoUniversalExcesoArt1129 true 3 12 = 0 ∧
    cuotaHerederoUniversalExcesoArt1129 false 0 12 = 0 ∧
    cuotaHerederoUniversalExcesoArt1129 false 3 12 = 4 ∧
    sumaNumeradoresHerenciaArt1130 [2, 3, 5] = 10 ∧
    montoCuotaEfectivaArt1130 ⟨1000⟩ 3 0 = ⟨0⟩ ∧
    montoCuotaEfectivaArt1130 ⟨1000⟩ 3 10 = ⟨300⟩ ∧
    sujetoAAccionReformaArt1131 true = true := by
  decide

example :
    legatarioRespondeSubsidiariamenteArt1132 true = true ∧
    legadoCosaApropiableValidoArt1133 false false false = true ∧
    legadoCosaApropiableValidoArt1133 false true false = false ∧
    legadoCosaApropiableValidoArt1133 false true true = true ∧
    debeJustoPrecioEspecieAjenaArt1134 true false false = true ∧
    debeJustoPrecioEspecieAjenaArt1134 true true false = false ∧
    legadoEspecieAjenaValidoArt1135 false true false = true ∧
    legadoEspecieAjenaValidoArt1135 false false false = false ∧
    legadoConvalidadoPorDominioPrevioArt1136 true = true ∧
    reclamoEspecieAjenaPostMuerteValidoArt1137 true true = true ∧
    reclamoEspecieAjenaPostMuerteValidoArt1137 true false = false ∧
    cuotaLegadaPresuntaBpsArt1138 ⟨5000⟩ = ⟨5000⟩ ∧
    cuotaLegadaPresuntaBpsArt1138 ⟨12000⟩ = ⟨10000⟩ ∧
    procedeLegadoEspecieLugarArt1139 false true = true ∧
    procedeLegadoEspecieLugarArt1139 false false = false ∧
    cantidadDebidaLegadoFungibleArt1140 0 0 false false = 0 ∧
    cantidadDebidaLegadoFungibleArt1140 0 25 false true = 25 ∧
    cantidadDebidaLegadoFungibleArt1140 30 10 true true = 30 ∧
    cantidadDebidaLegadoFungibleArt1140 30 10 false true = 10 ∧
    legadoCosaFuturaEfectivoArt1141 true = true ∧
    legadoUnaEntreVariasPatrimonioValidoArt1142 true = true ∧
    cumpleLegadoGeneroIlimitadoArt1143 true = true ∧
    procedeLegadoCreidoTenerArt1144 0 true false = true ∧
    procedeLegadoCreidoTenerArt1144 1 false true = true ∧
    procedeLegadoCreidoTenerArt1144 0 true true = false ∧
    puedeRepetirEleccionLegadoArt1145 true false = false ∧
    puedeRepetirEleccionLegadoArt1145 true true = true ∧
    incluyeUtensiliosNecesariosArt1146 true = true ∧
    resultadoPredioAgregadoArt1147 true false true ⟨100⟩ ⟨50⟩ = .soloValorSolar ∧
    resultadoPredioAgregadoArt1147 false true true ⟨100⟩ ⟨50⟩ = .cosaOriginalSinAgregaciones ∧
    resultadoPredioAgregadoArt1147 false false false ⟨100⟩ ⟨50⟩ = .cosaOriginalSinAgregaciones ∧
    resultadoPredioAgregadoArt1147 false false true ⟨100⟩ ⟨101⟩ = .soloValorAnterior ∧
    resultadoPredioAgregadoArt1147 false false true ⟨100⟩ ⟨100⟩ = .todoPagandoAgregaciones := by
  decide

example :
    incluyeServidumbresNecesariasArt1148 true = true ∧
    objetoIncluidoEnCasaOFincaArt1149 true false = true ∧
    objetoIncluidoEnCasaOFincaArt1149 false false = false ∧
    animalesDebidosRebanoArt1150 42 = 42 ∧
    legatarioAsumeCargasRealesArt1152 true = true ∧
    clausulaNoEnajenarEficazArt1153 false = false ∧
    clausulaNoEnajenarEficazArt1153 true = true ∧
    saldoSubsistenteLegadoCreditoArt1154 ⟨1000⟩ ⟨200⟩ ⟨300⟩ = ⟨900⟩ ∧
    extingueDeudaPorLegadoPrendaArt1155 false = false ∧
    legatarioReclamaPagoCondonadoArt1156 false false true = true ∧
    legatarioReclamaPagoCondonadoArt1156 true false true = false ∧
    deudaCubiertaCondonacionGeneralArt1157 ⟨2020, 5, 10⟩ ⟨2020, 5, 10⟩ = true ∧
    deudaCubiertaCondonacionGeneralArt1157 ⟨2020, 5, 11⟩ ⟨2020, 5, 10⟩ = false ∧
    legadoImputableACreditoArt1158 false = false ∧
    montoExigibleMandatoPagoArt1159 ⟨100⟩ ⟨150⟩ false false = ⟨0⟩ ∧
    montoExigibleMandatoPagoArt1159 ⟨100⟩ ⟨150⟩ true false = ⟨100⟩ ∧
    montoExigibleMandatoPagoArt1159 ⟨100⟩ ⟨150⟩ true true = ⟨150⟩ ∧
    tratadaComoLegadoGratuitoArt1160 false = true ∧
    pensionEducacionVigenteArt1161 ⟨17⟩ true = true ∧
    pensionEducacionVigenteArt1161 ⟨18⟩ true = false ∧
    pensionEducacionVigenteArt1161 ⟨19⟩ true = false ∧
    pensionEducacionVigenteArt1161 ⟨15⟩ false = false ∧
    estadoLegadoPosteriorArt1162 true false false false = .extinguidoPorDestruccion ∧
    estadoLegadoPosteriorArt1162 false true false false = .revocadoPorEnajenacionOAlteracion ∧
    estadoLegadoPosteriorArt1162 false false false true = .vigenteConGravamenReal ∧
    estadoLegadoPosteriorArt1162 false false false false = .vigenteSinGravamen ∧
    clasificarDonacionArt1163 true = .revocablePorCausaDeMuerte ∧
    clasificarDonacionArt1163 false = .irrevocableEntreVivos ∧
    donacionRevocableValidaArt1164 false true false false = false ∧
    donacionRevocableValidaArt1164 false true true false = true ∧
    capacidadDonacionRevocableValidaArt1165 false false true = true ∧
    donatarioRevocableDebeCaucionArt1167 false = false ∧
    prefiereSobreLegadosOrdinariosArt1168 true true = true ∧
    donacionRevocableUniversalDaUsufructoEnVidaArt1169 true = true ∧
    donacionRevocableCaducaArt1170 true = true ∧
    donacionRevocableConfirmadaArt1171 true false true false = false ∧
    donacionRevocableConfirmadaArt1171 true false true true = true ∧
    donacionQuedaRevocadaArt1172 false true = true := by
  decide

example :
    existeAcrecimientoBaseArt1174 true true = true ∧
    acrecimientoEntreCoasignatariosArt1175 true = true ∧
    acrecimientoSegunInstrumentoArt1176 false false = false ∧
    personaColectivaConjuntaFaltaArt1177 false = false ∧
    aceptacionParcialAcrecimientoValidaArt1178 true false = true ∧
    aceptacionParcialAcrecimientoValidaArt1178 false true = false ∧
    gravamenTransitaEnAcrecimientoArt1179 true = false ∧
    acrecimientoPermitidoAnteTransmisionArt1180 false = true ∧
    derechoGoceConjuntoExtinguidoArt1181 0 = true ∧
    derechoGoceConjuntoExtinguidoArt1181 1 = false ∧
    acrecimientoPermitidoPorTestadorArt1182 true = false ∧
    operaSustitucionVulgarArt1183 .vulgar false false true = true ∧
    operaSustitucionVulgarArt1183 .vulgar true false true = false ∧
    operaSustitucionVulgarArt1183 .vulgar true true true = true ∧
    operaSustitucionVulgarArt1183 .fideicomisaria false false true = false ∧
    sustitucionCubreOtroCasoFaltaArt1184 false = true ∧
    gradoSustitucionValidoArt1185 0 = false ∧
    gradoSustitucionValidoArt1185 1 = true ∧
    gradoSustitucionValidoArt1185 2 = true ∧
    cardinalidadSustitucionValidaArt1186 0 1 = false ∧
    cardinalidadSustitucionValidaArt1186 1 0 = false ∧
    cardinalidadSustitucionValidaArt1186 1 1 = true ∧
    cuotaSustitucionReciprocaArt1187 2 ⟨600⟩ ⟨100⟩ ⟨300⟩ = ⟨0⟩ ∧
    cuotaSustitucionReciprocaArt1187 3 ⟨600⟩ ⟨100⟩ ⟨300⟩ = ⟨200⟩ ∧
    cuotaSustitucionReciprocaArt1187 4 ⟨600⟩ ⟨100⟩ ⟨300⟩ = ⟨200⟩ ∧
    asumeMismasCargasSegundoSustitutoArt1188 false = true ∧
    sustitucionTacitaDescendientesArt1189 false = false ∧
    resolverPrelacionSucesoriaArt1190 false false true = .acrecimiento ∧
    resolverPrelacionSucesoriaArt1190 false false false = .ninguno ∧
    esSustitucionFideicomisariaArt1191 true = true ∧
    transmiteExpectativaFideicomisariaArt1192 false = false ∧
    calificarSustitucionDudosaArt1193 false = .vulgar ∧
    calificarSustitucionDudosaArt1193 true = .fideicomisaria := by
  decide

example :
    prevaleceAsignacionForzosaArt1194 .legitima = true ∧
    alimentosForzososExigenDevolucionArt1195 true = false ∧
    procedeRebajaAlimentosFuturosArt1195 true = true ∧
    tieneDerechoBasePorcionConyugalArt1196 true true = true ∧
    caducaPorcionPorBienesPosterioresArt1197 true = false ∧
    adquierePorcionPorPobrezaPosteriorArt1198 false = false ∧
    complementoPorcionConyugalArt1199 ⟨2500⟩ ⟨500⟩ ⟨400⟩ ⟨600⟩ false = ⟨1000⟩ ∧
    complementoPorcionConyugalArt1199 ⟨2500⟩ ⟨500⟩ ⟨400⟩ ⟨600⟩ true = ⟨1600⟩ ∧
    montoEfectivoOpcionConyugeArt1200 true ⟨2500⟩ ⟨1800⟩ = ⟨2500⟩ ∧
    montoEfectivoOpcionConyugeArt1200 false ⟨2500⟩ ⟨1800⟩ = ⟨1800⟩ ∧
    montoPorcionConyugalArt1201 ⟨10000⟩ = ⟨2500⟩ ∧
    sobranteConyugeALibreDisposicionArt1202 ⟨3200⟩ ⟨2500⟩ = ⟨700⟩ ∧
    regimenResponsabilidadConyugeArt1203 true false = .prorrataComoHeredero ∧
    regimenResponsabilidadConyugeArt1203 false true = .especialSociedadConyugal ∧
    regimenResponsabilidadConyugeArt1203 false false = .subsidiariaComoLegatario ∧
    esLegitimarioHerederoArt1204 true = true ∧
    esLegitimarioArt1205 .hijo = true ∧
    esLegitimarioArt1205 .padre = true ∧
    esLegitimarioArt1205 .otroPariente = false ∧
    padresLegitimariosConcurrenArt1206 false = true ∧
    padresLegitimariosConcurrenArt1206 true = false ∧
    distribuirMasaLegitimariaArt1207 ⟨10000⟩ true = ⟨⟨5000⟩, ⟨2500⟩, ⟨2500⟩⟩ ∧
    distribuirMasaLegitimariaArt1207 ⟨10000⟩ false = ⟨⟨5000⟩, ⟨0⟩, ⟨5000⟩⟩ ∧
    primerAcervoImaginarioArt1208 ⟨6000⟩ ⟨3000⟩ ⟨1000⟩ = ⟨10000⟩ ∧
    excesoDonacionesExtranosArt1209 ⟨3000⟩ ⟨9000⟩ = ⟨0⟩ ∧
    excesoDonacionesExtranosArt1209 ⟨3004⟩ ⟨9000⟩ = ⟨3⟩ ∧
    segundoAcervoImaginarioArt1209 ⟨3004⟩ ⟨9000⟩ = ⟨9003⟩ ∧
    restitucionDonacionRecienteArt1210 ⟨500⟩ ⟨300⟩ = ⟨300⟩ ∧
    valorComputableDonacionArt1211 ⟨1000⟩ ⟨200⟩ false = ⟨800⟩ ∧
    valorComputableDonacionArt1211 ⟨1000⟩ ⟨200⟩ true = ⟨0⟩ ∧
    deficitLegitimaPrioritarioArt1212 ⟨10000⟩ ⟨4200⟩ = ⟨800⟩ ∧
    mitadLegitimariaAumentadaArt1213 ⟨5000⟩ ⟨500⟩ ⟨250⟩ = ⟨5750⟩ := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque11
