import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque10

Formalización granular integral de las 105 unidades del Bloque10 del
**Código de Comercio** (`codigo-de-comercio`, `art-947` a `art-1051`):
- Contratos de fletamento: normas generales, fletamento por tiempo (mora de `7` días,
  suspensión off-hire por paralización `> 24` horas, retardo en restitución `15` días a `1x` y
  subsiguientes a `2x`), fletamento por viaje (estadías/sobrestadías, carga incompleta `50 %`,
  despacho rápido `50 %`) y fletamento a casco desnudo (Arts. 947–988)
- Contrato de transporte marítimo de mercancías: definiciones, ámbito territorial, custodia y
  responsabilidad (incendio, animales vivos, salvamento, concurrencia, límite por retraso `2.5x`
  con tope en flete total, carga sobre cubierta, transportador efectivo), responsabilidad del
  cargador, conocimiento de embarque (`3` originales, 15 estipulaciones, reserva `dice contener`),
  flete, avisos de pérdida/daño (`3` días hábiles aparente, `8` días consecutivos oculto, `20` días
  aviso al cargador) y jurisdicción/arbitraje (Arts. 989–1037)
- Contrato de pasaje por vía acuática: definiciones, períodos de cobertura, boleto y guía de
  equipaje, cancelación, atraso, desistimiento (`50 %` del pasaje), interrupción y presunciones
  de culpa del transportador (Arts. 1038–1051).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque10

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-de-comercio"
def codigoPadre : String := "CodigoComercio"
def bloqueId : String := "Bloque10"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-947", "art-948", "art-949", "art-950", "art-951", "art-952", "art-953", "art-954"
  , "art-955", "art-956", "art-957", "art-958", "art-959", "art-960", "art-961", "art-962"
  , "art-963", "art-964", "art-965", "art-966", "art-967", "art-968", "art-969", "art-970"
  , "art-971", "art-972", "art-973", "art-974", "art-975", "art-976", "art-977", "art-978"
  , "art-979", "art-980", "art-981", "art-982", "art-983", "art-984", "art-985", "art-986"
  , "art-987", "art-988", "art-989", "art-990", "art-991", "art-992", "art-993", "art-994"
  , "art-995", "art-996", "art-997", "art-998", "art-999", "art-1000", "art-1001", "art-1002"
  , "art-1003", "art-1004", "art-1005", "art-1006", "art-1007", "art-1008", "art-1009", "art-1010"
  , "art-1011", "art-1012", "art-1013", "art-1014", "art-1015", "art-1016", "art-1017", "art-1018"
  , "art-1019", "art-1020", "art-1021", "art-1022", "art-1023", "art-1024", "art-1025", "art-1026"
  , "art-1027", "art-1028", "art-1029", "art-1030", "art-1031", "art-1032", "art-1033", "art-1034"
  , "art-1035", "art-1036", "art-1037", "art-1038", "art-1039", "art-1040", "art-1041", "art-1042"
  , "art-1043", "art-1044", "art-1045", "art-1046", "art-1047", "art-1048", "art-1049", "art-1050"
  , "art-1051"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Art. 947 CCom: requisitos formales y contenido del contrato de fletamento. -/
structure ContratoFletamentoArt947 where
  porEscritoEnEjemplaresPorParte : Bool
  datosNaveYBanderaMatricula : Bool
  datosFletanteYFletador : Bool
  objetoYPlazo : Bool
  datosCapitanYCapacidadCarga : Bool
  lugaresTiemposPrecioYDemora : Bool
  deriving DecidableEq, Repr, BEq

/-- Art. 948 CCom: modalidades tipificadas del contrato de fletamento. -/
inductive ModalidadFletamentoArt948 where
  | porTiempo
  | porViajeTotal
  | porViajeParcial
  | aCascoDesnudo
  | atipicaConvencional
  deriving DecidableEq, Repr, BEq

/-- Art. 951 CCom: distribución de la gestión náutica y comercial en el fletamento por tiempo. -/
inductive TipoGestionFletamentoTiempoArt951 where
  | gestionNautica
  | gestionComercial
  deriving DecidableEq, Repr, BEq

/-- Art. 951 CCom: titularidad de la gestión. -/
inductive TitularGestionArt951 where
  | fletante
  | fletador
  deriving DecidableEq, Repr, BEq

/-- Art. 964 CCom: enunciaciones propias del fletamento por viaje total o parcial. -/
structure FletamentoViajeArt964 where
  individualizacionNaveYPartes : Bool
  viajesYLugaresCargaDescarga : Bool
  descripcionCargaEstadiasYFlete : Bool
  certificadosNavegacionVigentes : Bool
  deriving DecidableEq, Repr, BEq

/-- Art. 968 CCom: causales de rescisión de pleno derecho antes de hacerse a la mar. -/
inductive CausalRescisionAntesZarpeArt968 where
  | guerraOInterdiccionComercio
  | bloqueoOPesteSobreviviente
  | prohibicionRecibirMercaderias
  | embargoODetencionAutoridad
  | inhabilitacionSinCulpaCapitanONaviero
  | demoraMenorSinImpedimentoLegal
  deriving DecidableEq, Repr, BEq

/-- Art. 990 CCom: sujetos definidos del transporte marítimo de mercancías. -/
inductive SujetoTransporteMaritimoArt990 where
  | porteadorOTransportador
  | porteadorEfectivo
  | cargadorOEmbarcador
  | consignatarioODestinatario
  deriving DecidableEq, Repr, BEq

/-- Art. 992 CCom: modalidades de emisión del conocimiento de embarque. -/
inductive FormaConocimientoEmbarqueArt992 where
  | aLaOrden
  | nominativo
  | alPortador
  deriving DecidableEq, Repr, BEq

/-- Art. 997 CCom: modalidades de entrega que ponen fin a la custodia del transportador. -/
inductive ModalidadEntregaDestinoArt997 where
  | puestaEnPoderConsignatario
  | puestaADisposicionSegunContratoOUso
  | entregaAAutoridadOTerceroObligatorio
  | retenidaEnBodegaSinAviso
  deriving DecidableEq, Repr, BEq

/-- Art. 1023 CCom: estipulaciones propias del conocimiento de embarque. -/
structure ConocimientoEmbarqueArt1023 where
  datosMercanciaBultosYPeso : Bool
  estadoAparenteYValorFlete : Bool
  identificacionTransportadorCargadorYConsignatario : Bool
  puertosCargaDescargaYFechaRecepcion : Bool
  numeroOriginalesLugarEmisionYFirma : Bool
  deriving DecidableEq, Repr, BEq

/-- Art. 1035 CCom: fueros judiciales competentes en transporte de mercancías por mar. -/
inductive FueroCompetenteTransporteArt1035 where
  | establecimientoOResidenciaDemandado
  | lugarCelebracionConSucursal
  | puertoCargaODescarga
  | lugarDesignadoContraTransportador
  | fueroSinConexionTerritorialNiPacto
  deriving DecidableEq, Repr, BEq

/-- Art. 1039 CCom: categorías conceptuales del contrato de pasaje por vía acuática. -/
inductive ConceptoPasajeArt1039 where
  | pasajeroConBoleto
  | acompananteVehiculoOAnimales
  | equipajeDeCamaroteOVehiculo
  | equipajeEntregadoEnCustodia
  | cargaDeConocimientoEmbarque
  deriving DecidableEq, Repr, BEq

/-- Art. 1048 CCom: consecuencias jurídicas de la interrupción temporal o definitiva del viaje de pasaje. -/
inductive EfectoInterrupcionPasajeArt1048 where
  | alojamientoYAlimentacionOResolucionIntegra
  | indemnizacionPorCulpaTransportador
  | pagoProporcionalAlTrayectoSinIndemnizacion
  | viajeContinuaNormalmente
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 947 CCom: completitud formal y documental del contrato de fletamento. -/
def contratoFletamentoFormalmenteCompletoArt947 (c : ContratoFletamentoArt947) : Bool :=
  c.porEscritoEnEjemplaresPorParte && c.datosNaveYBanderaMatricula && c.datosFletanteYFletador &&
  c.objetoYPlazo && c.datosCapitanYCapacidadCarga && c.lugaresTiemposPrecioYDemora

/-- Art. 948 CCom: identificación de las modalidades nominadas de fletamento. -/
def esModalidadTipificadaFletamentoArt948 (m : ModalidadFletamentoArt948) : Bool :=
  match m with
  | .atipicaConvencional => false
  | _ => true

/-- Art. 949 CCom: configuración esencial del fletamento por tiempo. -/
def esFletamentoPorTiempoArt949 (conservaTenenciaArmador naveArmadaTiempoDeterminado pagoFlete : Bool) : Bool :=
  conservaTenenciaArmador && naveArmadaTiempoDeterminado && pagoFlete

/-- Art. 950 CCom: conservación de validez del fletamento por tiempo ante omisión de buena fe
    siempre que la nave cuente con certificados vigentes. -/
def fletamentoTiempoValidoArt950 (certificadosVigentes omisionMalaFe : Bool) : Bool :=
  certificadosVigentes && !omisionMalaFe

/-- Art. 951 CCom: titularidad de gestión náutica (fletante) y gestión comercial (fletador). -/
def titularGestionFletamentoTiempoArt951 (g : TipoGestionFletamentoTiempoArt951) : TitularGestionArt951 :=
  match g with
  | .gestionNautica => .fletante
  | .gestionComercial => .fletador

/-- Art. 952 CCom: verificación de cumplimiento de obligaciones esenciales del fletante por tiempo. -/
def obligacionesFletanteTiempoCumplidasArt952
    (entregaYMantieneNavegable pagaGastosNauticos cumpleViajesEnZonas : Bool) : Bool :=
  entregaYMantieneNavegable && pagaGastosNauticos && cumpleViajesEnZonas

/-- Art. 953 CCom: verificación de obligaciones del fletador por tiempo (flete y gestión comercial). -/
def obligacionesFletadorTiempoCumplidasArt953 (pagaFletePactado pagaGastosGestionComercial : Bool) : Bool :=
  pagaFletePactado && pagaGastosGestionComercial

/-- Art. 954 CCom: responsabilidad del fletador por tiempo hasta culpa leve por daños derivados de gestión comercial. -/
def fletadorTiempoRespondePerjuicioArt954 (danoPorGestionComercial alMenosCulpaLeve pactoExoneratorio : Bool) : Bool :=
  danoPorGestionComercial && alMenosCulpaLeve && !pactoExoneratorio

/-- Art. 955 CCom: responsabilidad del fletante por tiempo por vicios ocultos advertibles o culpa náutica,
    excluyendo actuaciones bajo instrucciones comerciales del fletador. -/
def fletanteTiempoRespondeDanoArt955
    (porCulpaNauticaOMalEstado vicioOcultoNoAdvertibleConDiligencia porInstruccionComercialFletador : Bool) : Bool :=
  porCulpaNauticaOMalEstado && !vicioOcultoNoAdvertibleConDiligencia && !porInstruccionComercialFletador

/-- Art. 956 CCom: devengo del flete por tiempo desde el día de puesta a disposición en condiciones pactadas. -/
def fleteTiempoDevengadoArt956 (navePuestaADisposicionEnCondiciones : Bool) : Bool :=
  navePuestaADisposicionEnCondiciones

/-- Art. 957 CCom: terminación unilateral por mora del fletador tras `7` días desde fecha de pago,
    mediante comunicación escrita al fletador y aviso al capitán. -/
def diasMoraTerminacionFletamentoArt957 : Dias := ⟨7⟩

def puedeTerminarPorMoraFleteArt957
    (diasMora : Dias) (comunicoPorEscritoFletador avisoAlCapitan : Bool) : Bool :=
  comunicoPorEscritoFletador && avisoAlCapitan &&
  decide (diasMora.valor ≥ diasMoraTerminacionFletamentoArt957.valor)

/-- Art. 958 CCom: derecho del fletante tras terminación a percibir fletes de carga/equipaje pendiente
    mediante depósito judicial salvo caución suficiente. -/
def fletanteRetieneOCobraFleteCargaArt958
    (hayFleteCargaOEquipajePendiente fletadorOConsignatarioCauciono : Bool) : Bool :=
  hayFleteCargaOEquipajePendiente && !fletadorOConsignatarioCauciono

/-- Art. 959 CCom: suspensión del flete (off-hire) cuando la paralización no imputable al fletador
    excede estrictamente de `24` horas. -/
def horasMinParalizSuspendeFleteArt959 : Horas := ⟨24⟩

def fleteSuspendidoPorParalizacionArt959
    (horasParalizacion : Horas) (imputableAlFletador : Bool) : Bool :=
  !imputableAlFletador && decide (horasParalizacion.valor > horasMinParalizSuspendeFleteArt959.valor)

/-- Art. 960 CCom: en caso de pérdida de la nave, el flete se debe hasta el día de la pérdida inclusive salvo pacto. -/
def diasFleteHastaPerdidaNaveArt960 (diasHastaPerdidaInclusive diasTotalesContrato : Dias) (pactoContrario : Bool) : Dias :=
  if pactoContrario then diasTotalesContrato
  else ⟨Nat.min diasHastaPerdidaInclusive.valor diasTotalesContrato.valor⟩

/-- Art. 961 CCom: restitución válida en lugar estipulado o en el puerto de domicilio del fletante. -/
def lugarRestitucionNaveValidoArt961 (hayLugarEstipulado enLugarEstipulado enDomicilioFletante : Bool) : Bool :=
  if hayLugarEstipulado then enLugarEstipulado else enDomicilioFletante

/-- Art. 962 CCom: indemnización mínima por retardo en restitución: primeros `15` días al `1x` valor diario;
    días subsiguientes (`> 15`) al `2x` valor diario como mínimo. -/
def diasPrimerTramoRetardoArt962 : Nat := 15
def multiplicadorSegundoTramoArt962 : Nat := 2

def indemnizacionMinRetardoNaveArt962 (diasRetardo : Dias) (valorDiarioContrato : CentavosUSD) : CentavosUSD :=
  let diasTramo1 := Nat.min diasRetardo.valor diasPrimerTramoRetardoArt962
  let diasTramo2 := diasRetardo.valor - diasPrimerTramoRetardoArt962
  ⟨diasTramo1 * valorDiarioContrato.valor +
   diasTramo2 * multiplicadorSegundoTramoArt962 * valorDiarioContrato.valor⟩

/-- Art. 963 CCom: prohibición de sustituir la nave en fletamento por viaje salvo estipulación contraria. -/
def sustitucionNaveViajePermitidaArt963 (estipulacionEnContrario : Bool) : Bool :=
  estipulacionEnContrario

/-- Art. 964 CCom: conservación de validez del fletamento por viaje pese a omisión de enunciaciones
    cuando concurren certificados de navegación vigentes. -/
def fletamentoViajeValidoAunIncompletoArt964 (f : FletamentoViajeArt964) : Bool :=
  f.certificadosNavegacionVigentes

/-- Art. 965 CCom: responsabilidad del fletante por viaje por daños derivados de mal estado de la nave
    salvo prueba de vicio oculto no advertible con debida diligencia. -/
def fletanteViajeResponsableMercanciaArt965
    (danoPorMalEstadoNave vicioOcultoNoAdvertibleConDiligencia : Bool) : Bool :=
  danoPorMalEstadoNave && !vicioOcultoNoAdvertibleConDiligencia

/-- Art. 966 CCom: facultad del fletador de resolver por escrito ante incumplimiento de puesta a disposición. -/
def fletadorPuedeResolverPorNoPuestaArt966 (navePuestaEnCondicionesFechaYLugar comunicoPorEscrito : Bool) : Bool :=
  !navePuestaEnCondicionesFechaYLugar && comunicoPorEscrito

/-- Art. 967 CCom: atribución de facultad para designar sitio de carga/descarga en puerto entre fletador y fletante. -/
def titularEleccionSitioPuertoArt967
    (preestablecidoEnContrato fletadorDesigno variosFletadoresSinAcuerdo : Bool) : TitularGestionArt951 :=
  if preestablecidoEnContrato then .fletante
  else if fletadorDesigno && !variosFletadoresSinAcuerdo then .fletador
  else .fletante

/-- Art. 968 CCom: rescisión de pleno derecho antes de hacerse a la mar por causales taxativas. -/
def contratoRescindidoAntesZarpeArt968 (c : CausalRescisionAntesZarpeArt968) (antesDeHacerseALaMar : Bool) : Bool :=
  if !antesDeHacerseALaMar then false
  else match c with
  | .demoraMenorSinImpedimentoLegal => false
  | _ => true

/-- Art. 969 CCom: subsistencia del fletamento sin perjuicios ante cerramiento temporal de puerto u otra causa pasajera. -/
def impedimentoPasajeroSubsisteFletamentoArt969 (esCausaPasajeraAntesZarpe : Bool) : Bool :=
  esCausaPasajeraAntesZarpe

/-- Art. 970 CCom: responsabilidad del fletante por transporte de mercancías recibidas a bordo. -/
def fletanteViajeRespondeCargaABordoArt970 (mercanciasRecibidasABordo : Bool) : Bool :=
  mercanciasRecibidasABordo

/-- Art. 971 CCom: facultad resolutoria del fletante cuando la sobrestadía excede en días calendario
    a los días laborales de la estadía. -/
def fletantePuedeResolverPorSobrestadiaArt971 (diasSobrestadia diasEstadiaLaboral : Dias) : Bool :=
  decide (diasSobrestadia.valor > diasEstadiaLaboral.valor)

/-- Art. 972 CCom: validez del aviso de nave lista y determinación supletoria por estándares portuarios. -/
def avisoNaveListaValidoArt972 (comunicadoPorEscritoOMedioIdoneo : Bool) : Bool :=
  comunicadoPorEscritoOMedioIdoneo

/-- Art. 973 CCom: carga incompleta vencida la sobrestadía: zarpe con flete íntegro o resolución
    con pago mínimo del `50 %` (`5000` bps) del flete convenido salvo perjuicio mayor, previa protesta escrita. -/
def fraccionMitadFleteBpsArt973 : PuntosBase := ⟨5000⟩

def cobroPorCargaIncompletaArt973
    (optaPorZarparConCargaParcial tieneProtestaEscrita : Bool)
    (fleteConvenido perjuicioMayorProbado : CentavosUSD) : CentavosUSD :=
  if optaPorZarparConCargaParcial then fleteConvenido
  else if !tieneProtestaEscrita then ⟨0⟩
  else
    let mitad := aplicarPuntosBase fleteConvenido.valor fraccionMitadBps
    ⟨Nat.max mitad perjuicioMayorProbado.valor⟩
where
  fraccionMitadBps := fraccionMitadFleteBpsArt973

/-- Art. 974 CCom: suspensión de plazos de estadía por fuerza mayor o culpa del fletante, y cómputo a prorrata. -/
def computoSobrestadiaProrrataArt974
    (impedidoPorFuerzaMayorOCulpaFletante : Bool)
    (importeDiario : CentavosUSD) (horasSobrestadia : Horas) : CentavosUSD :=
  if impedidoPorFuerzaMayorOCulpaFletante then ⟨0⟩
  else (⟨(importeDiario.valor * horasSobrestadia.valor) / 24⟩)

/-- Art. 975 CCom: compensación por carga o descarga rápida (mitad `5000` bps de la sobrestadía a falta de pacto). -/
def fraccionMitadSobrestadiaBpsArt975 : PuntosBase := ⟨5000⟩

def compensacionCargaRapidaArt975
    (hayMontoConvenido : Bool) (montoConvenido importeSobrestadiaAhorrado : CentavosUSD) : CentavosUSD :=
  if hayMontoConvenido then montoConvenido
  else ⟨aplicarPuntosBase importeSobrestadiaAhorrado.valor fraccionMitadSobrestadiaBpsArt975⟩

/-- Art. 976 CCom: resolución sin indemnización antes del zarpe por prohibición comercial o fuerza mayor imposible. -/
def resueltoSinIndemnizacionAntesZarpeArt976 (antesDelZarpe imposibilidadPorProhibicionOFuerzaMayor : Bool) : Bool :=
  antesDelZarpe && imposibilidadPorProhibicionOFuerzaMayor

/-- Art. 977 CCom: suspensión por fuerza mayor temporal antes del zarpe y vigencia sin aumento durante el viaje. -/
def efectoFuerzaMayorEnViajeArt977 (ocurreDuranteViaje fletadorDescargaEnEscala : Bool) : Bool × Bool :=
  (ocurreDuranteViaje, ocurreDuranteViaje && fletadorDescargaEnEscala)

/-- Art. 978 CCom: exigibilidad anticipada del flete al terminar la carga salvo pacto distinto o flete ganado a todo evento. -/
def fleteExigibleTrasCargaArt978 (cargaTerminada detencionDefinitivaNoImputable fleteGanadoTodoEvento : Bool) : Bool :=
  cargaTerminada && (!detencionDefinitivaNoImputable || fleteGanadoTodoEvento)

/-- Art. 979 CCom: en fletamento total, descarga anticipada en puerto de ruta exige flete total más gastos. -/
def descargaAnticipadaEnRutaPagaTotalArt979 (esFletamentoTotal descargaEnRuta : Bool) : Bool :=
  esFletamentoTotal && descargaEnRuta

/-- Art. 980 CCom: caracterización del fletamento a casco desnudo (nave sin tripulación explotada por fletador). -/
def esFletamentoCascoDesnudoArt980 (sinTripulacion explotacionPorFletador : Bool) : Bool :=
  sinTripulacion && explotacionPorFletador

/-- Art. 981 CCom: calidad jurídica de armador del fletador a casco desnudo y devengo anticipado del flete. -/
def fletadorCascoDesnudoEsArmadorArt981 (esFletamentoCascoDesnudo : Bool) : Bool :=
  esFletamentoCascoDesnudo

/-- Art. 982 CCom: subfletamento o cesión a casco desnudo exige autorización escrita del fletante. -/
def subfletamentoCascoDesnudoValidoArt982 (autorizacionEscritaFletante : Bool) : Bool :=
  autorizacionEscritaFletante

/-- Art. 983 CCom: suspensión total del flete durante inmovilización debida a vicio oculto de la nave. -/
def suspensionFletePorVicioOcultoArt983 (inmovilizadaPorVicioOculto : Bool) : Bool :=
  inmovilizadaPorVicioOculto

/-- Art. 984 CCom: asignación de reparaciones en casco desnudo (vicio oculto al fletante; ordinarias al fletador). -/
def responsableReparacionCascoDesnudoArt984 (esOrigenVicioOculto : Bool) : TitularGestionArt951 :=
  if esOrigenVicioOculto then .fletante else .fletador

/-- Art. 985 CCom: asunción por el fletador a casco desnudo de dotación, aprovisionamiento y reclamos de terceros. -/
def fletadorCascoDesnudoAsumeGastosYReclamosArt985 (derivadoDeExplotacionNave : Bool) : Bool :=
  derivadoDeExplotacionNave

/-- Art. 986 CCom: restitución de nave a casco desnudo conforme al estado de entrega salvo desgaste normal. -/
def restitucionCascoDesnudoConformeArt986 (enLugarAcordadoODomicilioFletante soloDesgasteNormal : Bool) : Bool :=
  enLugarAcordadoODomicilioFletante && soloDesgasteNormal

/-- Art. 987 CCom: deber del fletador de garantizar liberación de todo crédito privilegiado derivado de la explotación. -/
def garantiaLibrePrivilegiosCumplidaArt987 (creditosPrivilegiadosExplotacionLiberados : Bool) : Bool :=
  creditosPrivilegiadosExplotacionLiberados

/-- Art. 989 CCom: elementos constitutivos del contrato de transporte marítimo de mercancías. -/
def esTransporteMaritimoMercanciasArt989 (obligacionTransportarPorMarDePuertoAPuerto pagoFlete : Bool) : Bool :=
  obligacionTransportarPorMarDePuertoAPuerto && pagoFlete

/-- Art. 990 CCom: identificación de sujetos contractuales y efectivos en el transporte marítimo. -/
def rolSujetoTransporteArt990 (s : SujetoTransporteMaritimoArt990) : Bool :=
  match s with
  | .porteadorOTransportador => true
  | .porteadorEfectivo => true
  | .cargadorOEmbarcador => true
  | .consignatarioODestinatario => true

/-- Art. 991 CCom: calificación de mercancía (incluye animales vivos; excluye contenedores/paletas y equipajes). -/
def esMercanciaTransporteMaritimoArt991 (esBienMuebleOAnimalVivo esContenedorOPaleta esEquipajePasajero : Bool) : Bool :=
  esBienMuebleOAnimalVivo && !esContenedorOPaleta && !esEquipajePasajero

/-- Art. 992 CCom: negociabilidad del conocimiento de embarque según su forma de emisión. -/
def conocimientoEmbarqueNegociableArt992 (f : FormaConocimientoEmbarqueArt992) : Bool :=
  match f with
  | .aLaOrden => true
  | .alPortador => true
  | .nominativo => false

/-- Art. 993 CCom: puntos de conexión para aplicar la ley ecuatoriana al transporte marítimo de mercancías. -/
def aplicaLeyEcuatorianaTransporteArt993
    (puertoCargaODescargaEnEcuador clausulaLeyEcuatoriana puertoEfectivoDescargaEnEcuador tratadoPrevalece : Bool) : Bool :=
  !tratadoPrevalece && (puertoCargaODescargaEnEcuador || clausulaLeyEcuatoriana || puertoEfectivoDescargaEnEcuador)

/-- Art. 994 CCom: irrelevancia de la nacionalidad de la nave o partes para aplicar el Código. -/
def nacionalidadExcluyeAplicacionArt994 (_esExtranjera : Bool) : Bool :=
  false

/-- Art. 995 CCom: aplicación de la sección al conocimiento emitido bajo fletamento solo frente a tenedor no fletador. -/
def aplicaSeccionTransporteAConocimientoArt995 (bajoFletamento tenedorEsFletador : Bool) : Bool :=
  !bajoFletamento || !tenedorEsFletador

/-- Art. 996 CCom: vigencia de responsabilidad del transportador mientras las mercancías están bajo su custodia. -/
def enPeriodoResponsabilidadTransportadorArt996 (bajoCuidadoYCustodiaEnTierraOABordo : Bool) : Bool :=
  bajoCuidadoYCustodiaEnTierraOABordo

/-- Art. 997 CCom: terminación jurídica de la custodia del transportador en destino. -/
def custodiaConcluidaPorEntregaArt997 (m : ModalidadEntregaDestinoArt997) : Bool :=
  match m with
  | .retenidaEnBodegaSinAviso => false
  | _ => true

/-- Art. 999 CCom: responsabilidad por pérdida o daño en custodia salvo prueba de medidas razonables. -/
def transportadorResponsablePerdidaODanoArt999 (hechoDuranteCustodia proboMedidasRazonables : Bool) : Bool :=
  hechoDuranteCustodia && !proboMedidasRazonables

/-- Art. 1000 CCom: responsabilidad por incendio solo probando culpa en el origen o en medidas para extinguirlo/mitigarlo. -/
def transportadorResponsablePorIncendioArt1000
    (proboCulpaEnOrigen proboCulpaEnExtincionOMitigacion : Bool) : Bool :=
  proboCulpaEnOrigen || proboCulpaEnExtincionOMitigacion

/-- Art. 1001 CCom: procedencia de investigación del incendio a bordo a solicitud del reclamante o transportador. -/
def procedeInvestigacionIncendioArt1001 (afectaMercancias solicitadoPorReclamanteOTransportador : Bool) : Bool :=
  afectaMercancias && solicitadoPorReclamanteOTransportador

/-- Art. 1002 CCom: responsabilidad en transporte de animales vivos ponderando riesgos inherentes,
    instrucciones del cargador y culpa del transportador. -/
def transportadorResponsableAnimalesVivosArt1002
    (cumplioInstruccionesEspeciales atribuibleARiesgosEspeciales proboCulpaTransportador : Bool) : Bool :=
  if proboCulpaTransportador then true
  else !(cumplioInstruccionesEspeciales && atribuibleARiesgosEspeciales)

/-- Art. 1003 CCom: exoneración por salvamento de vidas humanas o medidas razonables de salvamento de bienes salvo avería gruesa. -/
def transportadorResponsableEnSalvamentoArt1003 (porSalvamentoVidasOBienesRazonable esAveriaGruesa : Bool) : Bool :=
  !porSalvamentoVidasOBienesRazonable || esAveriaGruesa

/-- Art. 1004 CCom: atribución proporcional cuando concurre culpa del transportador con otra causa probada. -/
def montoImputableATransportadorConcurrenciaArt1004
    (danoTotal montoProbadoOtraCausa : CentavosUSD) (transportadorProboOtraCausa : Bool) : CentavosUSD :=
  if transportadorProboOtraCausa then ⟨danoTotal.valor - montoProbadoOtraCausa.valor⟩
  else danoTotal

/-- Art. 1006 CCom: límite máximo por retraso en entrega (con fecha pactada): menor entre
    `2.5` veces (`25000` bps) el flete de las mercancías retrasadas y el flete total del contrato. -/
def multiplicadorLimiteRetrasoBpsArt1006 : PuntosBase := ⟨25000⟩

def limiteResponsabilidadRetrasoArt1006
    (tieneFechaEntregaPactada : Bool) (fleteMercanciasRetrasadas fleteTotalContrato : CentavosUSD) : CentavosUSD :=
  if !tieneFechaEntregaPactada then ⟨0⟩
  else
    let topeParcial := aplicarPuntosBase fleteMercanciasRetrasadas.valor multiplicadorLimiteRetrasoBpsArt1006
    ⟨Nat.min topeParcial fleteTotalContrato.valor⟩

/-- Art. 1007 CCom: exclusión de intereses y costas judiciales respecto de los límites de responsabilidad. -/
def interesesYCostasSujetosATopeArt1007 (_esInteresOCostaJudicial : Bool) : Bool :=
  false

/-- Art. 1008 CCom: invocación de límites y exoneraciones por empleado u operador en ejercicio de funciones. -/
def dependienteInvocaLimitesArt1008 (actuoEnEjercicioFunciones : Bool) : Bool :=
  actuoEnEjercicioFunciones

/-- Art. 1009 CCom: verificación de no superación del tope global entre transportador y dependientes/operadores. -/
def reclamacionAcumuladaDentroDeTopeArt1009 (sumaExigible topeLimite : CentavosUSD) : Bool :=
  decide (sumaExigible.valor ≤ topeLimite.valor)

/-- Art. 1010 CCom: pérdida del derecho a limitar responsabilidad por dolo o actuación temeraria consciente. -/
def pierdeBeneficioLimitacionArt1010 (accionUOmisionDolosa temerariaConConocimientoProbabilidad : Bool) : Bool :=
  accionUOmisionDolosa || temerariaConConocimientoProbabilidad

/-- Art. 1011 CCom: carga sobre cubierta en nave no diseñada para contenedores requiere acuerdo previo con cargador. -/
def cargaSobreCubiertaAutorizadaArt1011 (naveAdecuadaContenedores acuerdoPrevioConCargador : Bool) : Bool :=
  naveAdecuadaContenedores || acuerdoPrevioConCargador

/-- Art. 1012 CCom: exigencia de expresar el acuerdo sobre cubierta en el conocimiento de embarque. -/
def constanciaCubiertaEnConocimientoArt1012 (constaEnConocimientoODocumento : Bool) : Bool :=
  constaEnConocimientoODocumento

/-- Art. 1013 CCom: presunción de conducta dolosa o culposa al infringir acuerdo expreso bajo cubierta. -/
def presuncionDoloPorCubiertaIndebidaArt1013 (infringioAcuerdoBajoCubierta : Bool) : Bool :=
  infringioAcuerdoBajoCubierta

/-- Art. 1014 CCom: responsabilidad integral del transportador y solidaridad con el transportador efectivo. -/
def responsabilidadSolidariaPorteadorEfectivoArt1014 (ejecutadoPorPorteadorEfectivo : Bool) : Bool :=
  ejecutadoPorPorteadorEfectivo

/-- Art. 1016 CCom: eficacia de acuerdos especiales frente al transportador efectivo solo mediante aceptación escrita expresa. -/
def acuerdoEspecialObligaAEfectivoArt1016 (aceptadoExpresamentePorEscrito : Bool) : Bool :=
  aceptadoExpresamentePorEscrito

/-- Art. 1017 CCom: límite global agregado entre transportador, transportador efectivo y sus dependientes. -/
def topeGlobalPorteadorYEfectivoCumplidoArt1017 (pagoTotalAcumulado limiteLegal : CentavosUSD) : Bool :=
  decide (pagoTotalAcumulado.valor ≤ limiteLegal.valor)

/-- Art. 1019 CCom: exoneración del primer transportador en tramo nominado de transportador efectivo. -/
def primerTransportadorExoneradoTramoNominalArt1019
    (estipuladoExplicitamenteTramo proboHechoEnCustodiaEfectivo proboAccionDisponibleContraSegundo : Bool) : Bool :=
  estipuladoExplicitamenteTramo && proboHechoEnCustodiaEfectivo && proboAccionDisponibleContraSegundo

/-- Art. 1020 CCom: responsabilidad del cargador, dependientes o agentes condicionada a su culpa o negligencia. -/
def cargadorRespondePorDanoArt1020 (culpaONegligenciaCargadorODependientes : Bool) : Bool :=
  culpaONegligenciaCargadorODependientes

/-- Art. 1021 CCom: descarga/destrucción de mercancías peligrosas sin indemnización salvo avería gruesa o conocimiento previo. -/
def indemnizableDescargaMercanciaPeligrosaArt1021
    (informoPeligro transportadorYaSabia peligroRealSobreviniente esAveriaGruesa : Bool) : Bool :=
  if peligroRealSobreviniente then esAveriaGruesa
  else !(!informoPeligro && !transportadorYaSabia)

/-- Art. 1022 CCom: emisión del conocimiento de embarque en `3` originales y con firma autorizada. -/
def originalesConocimientoEmbarqueArt1022 : Nat := 3

def emisionConocimientoValidaArt1022
    (originalesEmitidos : Nat) (firmaAutorizadaValida esUnicoEjemplarNegociable : Bool) : Bool :=
  decide (originalesEmitidos == originalesConocimientoEmbarqueArt1022) &&
  firmaAutorizadaValida && esUnicoEjemplarNegociable

/-- Art. 1023 CCom: verificación de contenido completo de estipulaciones del conocimiento de embarque. -/
def conocimientoEmbarqueCompletoArt1023 (c : ConocimientoEmbarqueArt1023) : Bool :=
  c.datosMercanciaBultosYPeso && c.estadoAparenteYValorFlete &&
  c.identificacionTransportadorCargadorYConsignatario &&
  c.puertosCargaDescargaYFechaRecepcion && c.numeroOriginalesLugarEmisionYFirma

/-- Art. 1024 CCom: presunción probatoria del conocimiento de embarque y exclusión de prueba contraria frente a tercero de buena fe. -/
def admitePruebaEnContrarioConocimientoArt1024
    (constaReservaDiceContener transferidoATerceroBuenaFe : Bool) : Bool :=
  constaReservaDiceContener || !transferidoATerceroBuenaFe

/-- Art. 1025 CCom: presunción legal de buen estado aparente si no se hizo constar observación en el conocimiento. -/
def presuncionBuenEstadoAparenteArt1025 (constoEstadoAparenteEnConocimiento : Bool) : Bool :=
  !constoEstadoAparenteEnConocimiento

/-- Art. 1026 CCom: deber de devolver el título o recibo provisional al recibir el conocimiento de embarque. -/
def debeDevolverReciboProvisionalArt1026 (emitioReciboProvisional : Bool) : Bool :=
  emitioReciboProvisional

/-- Art. 1027 CCom: requisitos legales de apoyo documental y normativo de acciones basadas en conocimiento de embarque. -/
def accionConocimientoAdmisibleArt1027 (apoyadaEnConocimiento sustentadaEnNormasAndinasOInternacionales : Bool) : Bool :=
  apoyadaEnConocimiento && sustentadaEnNormasAndinasOInternacionales

/-- Art. 1028 CCom: exigibilidad del flete (aun por pérdida por fuerza mayor o avería gruesa). -/
def fleteMaritimoExigibleArt1028 (perdidaCasoFortuitoOAveriaGruesa mercanciaEntregada : Bool) : Bool :=
  perdidaCasoFortuitoOAveriaGruesa || mercanciaEntregada

/-- Art. 1029 CCom: obligación de pagar gastos y demoras causados por culpa del cargador o consignatario. -/
def debePagarGastosYDemorasCargaArt1029 (generadosPorCulpaCargadorOConsignatario : Bool) : Bool :=
  generadosPorCulpaCargadorOConsignatario

/-- Art. 1030 CCom: obligación del cargador de indemnizar inexactitud de datos suministrados aun tras transferencia. -/
def cargadorIndemnizaInexactitudDatosArt1030 (datosSuministradosInexactos : Bool) : Bool :=
  datosSuministradosInexactos

/-- Art. 1031 CCom: plazos de aviso escrito para desvirtuar la presunción de entrega conforme (`3` días hábiles
    para daño aparente; `8` días consecutivos para daño no inmediatamente detectable) o inspección conjunta. -/
def diasAvisoDanoAparenteArt1031 : Dias := ⟨3⟩
def diasAvisoDanoOcultoArt1031 : Dias := ⟨8⟩

def avisoPerdidaODanoOportunoArt1031
    (inspeccionConjuntaAlRecibir esDanoNoDetectable : Bool) (diasDesdeEntrega : Dias) : Bool :=
  if inspeccionConjuntaAlRecibir then true
  else if esDanoNoDetectable then decide (diasDesdeEntrega.valor ≤ diasAvisoDanoOcultoArt1031.valor)
  else decide (diasDesdeEntrega.valor ≤ diasAvisoDanoAparenteArt1031.valor)

/-- Art. 1032 CCom: deber recíproco de facilitar inspección de bultos y acceso a registros computarizados o libros. -/
def accesoInspeccionYRegistrosExigibleArt1032 (existePerdidaODanoCiertoOPresunto : Bool) : Bool :=
  existePerdidaODanoCiertoOPresunto

/-- Art. 1033 CCom: validez del aviso dado al transportador efectivo, capitán/oficial o representante. -/
def avisoARepresentanteValidoArt1033 (dadoAEfectivoOCapitanORepresentante : Bool) : Bool :=
  dadoAEfectivoOCapitanORepresentante

/-- Art. 1034 CCom: plazo de `20` días consecutivos del transportador para avisar al cargador sobre daños por su culpa. -/
def diasAvisoTransportadorACargadorArt1034 : Dias := ⟨20⟩

def avisoTransportadorEnPlazoArt1034 (diasDesdeDanoOEntrega : Dias) : Bool :=
  decide (diasDesdeDanoOEntrega.valor ≤ diasAvisoTransportadorACargadorArt1034.valor)

/-- Art. 1035 CCom: fueros judiciales competentes en controversias de transporte marítimo de mercancías. -/
def tribunalCompetenteTransporteArt1035 (f : FueroCompetenteTransporteArt1035) : Bool :=
  match f with
  | .fueroSinConexionTerritorialNiPacto => false
  | _ => true

/-- Art. 1036 CCom: competencia adicional de los jueces del puerto ecuatoriano donde se retenga o embargue la nave. -/
def competenteJuezPuertoEmbargoArt1036 (naveONaveMismoPropietarioEmbargadaEnPuertoEc : Bool) : Bool :=
  naveONaveMismoPropietarioEmbargadaEnPuertoEc

/-- Art. 1037 CCom: procedencia del arbitraje en transporte marítimo por acuerdo previo de las partes. -/
def procedeArbitrajeTransporteArt1037 (acuerdoArbitralPrevio noOptaronOrdinaria : Bool) : Bool :=
  acuerdoArbitralPrevio && noOptaronOrdinaria

/-- Art. 1038 CCom: ámbito exclusivo de aplicación de la Sección V a contratos de pasaje por vía acuática. -/
def esContratoPasajeAcuaticoArt1038 (porViaAcuatica transportePersonaCambioPasaje : Bool) : Bool :=
  porViaAcuatica && transportePersonaCambioPasaje

/-- Art. 1039 CCom: calificación del equipaje de camarote frente a otro equipaje o carga. -/
def esEquipajeDeCamaroteArt1039 (c : ConceptoPasajeArt1039) : Bool :=
  match c with
  | .equipajeDeCamaroteOVehiculo => true
  | _ => false

/-- Art. 1041 CCom: cobertura temporal del contrato de pasaje (a bordo, embarque/desembarque y custodia de equipaje). -/
def enPeriodoContratoPasajeArt1041
    (aBordoOEmbarqueDesembarque enTerminalConEquipajeBajoCustodia equipajeNoCamaroteBajoCustodia : Bool) : Bool :=
  aBordoOEmbarqueDesembarque || enTerminalConEquipajeBajoCustodia || equipajeNoCamaroteBajoCustodia

/-- Art. 1042 CCom: pérdida del derecho a limitar responsabilidad por omisión de boleto o guía de equipaje,
    y restricción a la cesión del boleto. -/
def puedeLimitarResponsabilidadPasajeArt1042 (entregoBoletoCompleto entregoGuiaEquipaje : Bool) : Bool :=
  entregoBoletoCompleto && entregoGuiaEquipaje

def cesionBoletoPasajePermitidaArt1042 (esNominativo consentimientoTransportador viajeIniciado : Bool) : Bool :=
  if esNominativo then consentimientoTransportador && !viajeIniciado
  else !viajeIniciado

/-- Art. 1043 CCom: facultad del transportador de sustituir la nave por otra análoga sin alterar itinerario ni causar perjuicio. -/
def sustitucionNavePasajePermitidaArt1043 (naveAnaloga sinAlterarItinerario sinPerjuicioPasajero : Bool) : Bool :=
  naveAnaloga && sinAlterarItinerario && sinPerjuicioPasajero

/-- Art. 1044 CCom: derecho a restitución e indemnización ante cancelación del zarpe salvo fuerza mayor probada. -/
def pasajeroDerechoIndemnizacionCancelacionArt1044 (zarpeCancelado proboFuerzaMayorOCasoFortuito : Bool) : Bool :=
  zarpeCancelado && !proboFuerzaMayorOCasoFortuito

/-- Art. 1045 CCom: derechos del pasajero por atraso considerable en zarpe o retraso en arribo. -/
def derechosPasajeroPorAtrasoArt1045 (atrasoEnZarpe proboNoResponsabilidad : Bool) : Bool × Bool :=
  (true, atrasoEnZarpe && !proboNoResponsabilidad)

/-- Art. 1046 CCom: cobro exigible al pasajero ausente o que desembarca voluntariamente (excluye valor de alimentación). -/
def importeExigiblePasajeroAusenteArt1046 (precioPasaje valorAlimentacion : CentavosUSD) : CentavosUSD :=
  ⟨precioPasaje.valor - valorAlimentacion.valor⟩

/-- Art. 1047 CCom: desistimiento del pasajero antes del zarpe obliga a pagar la mitad (`5000` bps) del pasaje salvo pacto. -/
def fraccionMitadPasajeBpsArt1047 : PuntosBase := ⟨5000⟩

def montoPagoPorDesistimientoArt1047
    (hayPactoDistinto : Bool) (montoPactado precioPasaje : CentavosUSD) : CentavosUSD :=
  if hayPactoDistinto then montoPactado
  else ⟨aplicarPuntosBase precioPasaje.valor fraccionMitadPasajeBpsArt1047⟩

/-- Art. 1048 CCom: efectos de la interrupción temporal o definitiva del viaje de pasaje. -/
def efectoInterrupcionViajePasajeArt1048
    (hayInterrupcion esDefinitiva culpaTransportador fuerzaMayorOCasoFortuito : Bool) : EfectoInterrupcionPasajeArt1048 :=
  if !hayInterrupcion then .viajeContinuaNormalmente
  else if !esDefinitiva then .alojamientoYAlimentacionOResolucionIntegra
  else if culpaTransportador then .indemnizacionPorCulpaTransportador
  else if fuerzaMayorOCasoFortuito then .pagoProporcionalAlTrayectoSinIndemnizacion
  else .viajeContinuaNormalmente

/-- Art. 1049 CCom: responsabilidad por muerte, lesiones o daño de equipaje por culpa probada durante ejecución del transporte. -/
def transportadorRespondePasajeroArt1049 (ocurrioDuranteEjecucion proboPerjuicioYCulpa : Bool) : Bool :=
  ocurrioDuranteEjecucion && proboPerjuicioYCulpa

/-- Art. 1050 CCom: presunción iuris tantum de culpa en deficiencia de la nave o equipaje no de camarote. -/
def presumeCulpaTransportadorPasajeArt1050
    (porDeficienciaNave esEquipajeNoDeCamarote proboEnContrario : Bool) : Bool :=
  (porDeficienciaNave || esEquipajeNoDeCamarote) && !proboEnContrario

/-- Art. 1051 CCom: responsabilidad integral del transportador por ejecución confiada a transportador efectivo. -/
def transportadorRespondePorEfectivoPasajeArt1051 (actoEfectivoODependientesEnFunciones : Bool) : Bool :=
  actoEfectivoODependientesEnFunciones

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % de unidades del bloque
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-947", categoria := .regla_determinista, resumen := "Forma escrita, ejemplar por parte y menciones esenciales del contrato de fletamento.", funcionesAsociadas := ["ContratoFletamentoArt947", "contratoFletamentoFormalmenteCompletoArt947"] }
  , { unidadId := "art-948", categoria := .definicion, resumen := "Tipología legal de fletamentos: por tiempo, por viaje total o parcial y a casco desnudo.", funcionesAsociadas := ["ModalidadFletamentoArt948", "esModalidadTipificadaFletamentoArt948"] }
  , { unidadId := "art-949", categoria := .definicion, resumen := "Definición del contrato de fletamento por tiempo con tenencia conservada por el armador.", funcionesAsociadas := ["esFletamentoPorTiempoArt949"] }
  , { unidadId := "art-950", categoria := .regla_derrotable, resumen := "Características del fletamento por tiempo, certificados vigentes y conservación ante omisión de buena fe.", funcionesAsociadas := ["fletamentoTiempoValidoArt950"] }
  , { unidadId := "art-951", categoria := .regla_determinista, resumen := "Asignación de la gestión náutica al fletante y de la gestión comercial al fletador.", funcionesAsociadas := ["TipoGestionFletamentoTiempoArt951", "TitularGestionArt951", "titularGestionFletamentoTiempoArt951"] }
  , { unidadId := "art-952", categoria := .regla_determinista, resumen := "Obligaciones del fletante por tiempo sobre navegabilidad, gastos náuticos y ejecución de viajes.", funcionesAsociadas := ["obligacionesFletanteTiempoCumplidasArt952"] }
  , { unidadId := "art-953", categoria := .regla_determinista, resumen := "Obligaciones del fletador por tiempo de pagar el flete y los gastos de gestión comercial.", funcionesAsociadas := ["obligacionesFletadorTiempoCumplidasArt953"] }
  , { unidadId := "art-954", categoria := .regla_derrotable, resumen := "Responsabilidad del fletador por tiempo hasta culpa leve por daños derivados de gestión comercial.", funcionesAsociadas := ["fletadorTiempoRespondePerjuicioArt954"] }
  , { unidadId := "art-955", categoria := .regla_derrotable, resumen := "Responsabilidad del fletante por vicio oculto advertible y culpa náutica, excluyendo órdenes comerciales.", funcionesAsociadas := ["fletanteTiempoRespondeDanoArt955"] }
  , { unidadId := "art-956", categoria := .regla_derrotable, resumen := "Normas supletorias de devengo desde puesta a disposición y pago del flete por tiempo.", funcionesAsociadas := ["fleteTiempoDevengadoArt956"] }
  , { unidadId := "art-957", categoria := .regla_derrotable, resumen := "Terminación unilateral por mora de 7 días en pago del flete mediante comunicación escrita y aviso al capitán.", funcionesAsociadas := ["diasMoraTerminacionFletamentoArt957", "puedeTerminarPorMoraFleteArt957"] }
  , { unidadId := "art-958", categoria := .regla_derrotable, resumen := "Entrega de carga tras terminación y cobro de fletes o equipajes pendientes salvo caución suficiente.", funcionesAsociadas := ["fletanteRetieneOCobraFleteCargaArt958"] }
  , { unidadId := "art-959", categoria := .regla_derrotable, resumen := "Suspensión de flete cuando la paralización no imputable al fletador excede de 24 horas.", funcionesAsociadas := ["horasMinParalizSuspendeFleteArt959", "fleteSuspendidoPorParalizacionArt959"] }
  , { unidadId := "art-960", categoria := .regla_derrotable, resumen := "Devengo del flete hasta el día de pérdida de la nave inclusive salvo pacto en contrario.", funcionesAsociadas := ["diasFleteHastaPerdidaNaveArt960"] }
  , { unidadId := "art-961", categoria := .regla_determinista, resumen := "Lugar y término de restitución de la nave o supletoriamente en puerto de domicilio del fletante.", funcionesAsociadas := ["lugarRestitucionNaveValidoArt961"] }
  , { unidadId := "art-962", categoria := .regla_derrotable, resumen := "No prórroga tácita e indemnización por retardo: 1x los primeros 15 días y 2x los subsiguientes.", funcionesAsociadas := ["diasPrimerTramoRetardoArt962", "multiplicadorSegundoTramoArt962", "indemnizacionMinRetardoNaveArt962"] }
  , { unidadId := "art-963", categoria := .regla_derrotable, resumen := "Fletamento por viaje total o parcial y prohibición de sustituir la nave salvo pacto.", funcionesAsociadas := ["sustitucionNaveViajePermitidaArt963"] }
  , { unidadId := "art-964", categoria := .definicion, resumen := "Enunciaciones propias del fletamento por viaje cuya omisión no afecta la validez del contrato.", funcionesAsociadas := ["FletamentoViajeArt964", "fletamentoViajeValidoAunIncompletoArt964"] }
  , { unidadId := "art-965", categoria := .regla_derrotable, resumen := "Obligación de navegabilidad del fletante por viaje y exoneración por vicio oculto no advertible.", funcionesAsociadas := ["fletanteViajeResponsableMercanciaArt965"] }
  , { unidadId := "art-966", categoria := .regla_determinista, resumen := "Facultad resolutoria escrita del fletador por falta de puesta a disposición de la nave.", funcionesAsociadas := ["fletadorPuedeResolverPorNoPuestaArt966"] }
  , { unidadId := "art-967", categoria := .regla_derrotable, resumen := "Designación del sitio de carga o descarga en puerto por fletador o supletoriamente por fletante.", funcionesAsociadas := ["titularEleccionSitioPuertoArt967"] }
  , { unidadId := "art-968", categoria := .regla_determinista, resumen := "Causales taxativas de rescisión de pleno derecho antes de hacerse a la mar.", funcionesAsociadas := ["CausalRescisionAntesZarpeArt968", "contratoRescindidoAntesZarpeArt968"] }
  , { unidadId := "art-969", categoria := .regla_determinista, resumen := "Subsistencia del fletamento ante cerramiento de puerto u obstáculo pasajero antes del zarpe.", funcionesAsociadas := ["impedimentoPasajeroSubsisteFletamentoArt969"] }
  , { unidadId := "art-970", categoria := .regla_determinista, resumen := "Responsabilidad del fletante por el transporte de mercancías recibidas a bordo.", funcionesAsociadas := ["fletanteViajeRespondeCargaABordoArt970"] }
  , { unidadId := "art-971", categoria := .regla_determinista, resumen := "Concepto de estadía y sobrestadía, cómputo separado y resolución si sobrestadía excede días de estadía.", funcionesAsociadas := ["fletantePuedeResolverPorSobrestadiaArt971"] }
  , { unidadId := "art-972", categoria := .regla_derrotable, resumen := "Aviso escrito de nave lista y remisión supletoria a estándares operativos del puerto.", funcionesAsociadas := ["avisoNaveListaValidoArt972"] }
  , { unidadId := "art-973", categoria := .regla_derrotable, resumen := "Carga incompleta vencida sobrestadía: zarpe con flete íntegro o resolución cobrando mitad del flete.", funcionesAsociadas := ["fraccionMitadFleteBpsArt973", "cobroPorCargaIncompletaArt973"] }
  , { unidadId := "art-974", categoria := .regla_determinista, resumen := "Suspensión de estadías por fuerza mayor o culpa del fletante y prorrata diaria de sobrestadía.", funcionesAsociadas := ["computoSobrestadiaProrrataArt974"] }
  , { unidadId := "art-975", categoria := .regla_derrotable, resumen := "Compensación por despacho rápido equivalente a la mitad de la sobrestadía salvo monto convenido.", funcionesAsociadas := ["fraccionMitadSobrestadiaBpsArt975", "compensacionCargaRapidaArt975"] }
  , { unidadId := "art-976", categoria := .regla_determinista, resumen := "Resolución sin indemnización antes del zarpe por prohibición de comercio o fuerza mayor imposible.", funcionesAsociadas := ["resueltoSinIndemnizacionAntesZarpeArt976"] }
  , { unidadId := "art-977", categoria := .regla_determinista, resumen := "Suspensión temporal antes del zarpe, vigencia durante el viaje y facultad de descarga proporcional.", funcionesAsociadas := ["efectoFuerzaMayorEnViajeArt977"] }
  , { unidadId := "art-978", categoria := .regla_derrotable, resumen := "Exigibilidad anticipada del flete al concluir carga y flete sustitutivo salvo pacto a todo evento.", funcionesAsociadas := ["fleteExigibleTrasCargaArt978"] }
  , { unidadId := "art-979", categoria := .regla_determinista, resumen := "Descarga en puerto de ruta en fletamento total con obligación de pagar flete total y gastos.", funcionesAsociadas := ["descargaAnticipadaEnRutaPagaTotalArt979"] }
  , { unidadId := "art-980", categoria := .definicion, resumen := "Definición del fletamento a casco desnudo como arrendamiento de nave sin tripulación.", funcionesAsociadas := ["esFletamentoCascoDesnudoArt980"] }
  , { unidadId := "art-981", categoria := .regla_derrotable, resumen := "Calidad jurídica de armador del fletador a casco desnudo y devengo anticipado del flete.", funcionesAsociadas := ["fletadorCascoDesnudoEsArmadorArt981"] }
  , { unidadId := "art-982", categoria := .regla_determinista, resumen := "Exigencia de autorización escrita del fletante para subfletar o ceder a casco desnudo.", funcionesAsociadas := ["subfletamentoCascoDesnudoValidoArt982"] }
  , { unidadId := "art-983", categoria := .regla_determinista, resumen := "Reparaciones por vicios ocultos a cargo del fletante y suspensión de flete durante inmovilización.", funcionesAsociadas := ["suspensionFletePorVicioOcultoArt983"] }
  , { unidadId := "art-984", categoria := .regla_determinista, resumen := "Uso técnico convenido, terminación con retención provisional y reparaciones ordinarias al fletador.", funcionesAsociadas := ["responsableReparacionCascoDesnudoArt984"] }
  , { unidadId := "art-985", categoria := .regla_determinista, resumen := "Asunción por el fletador de dotación, gastos de explotación y reclamos de terceros.", funcionesAsociadas := ["fletadorCascoDesnudoAsumeGastosYReclamosArt985"] }
  , { unidadId := "art-986", categoria := .regla_determinista, resumen := "Restitución de nave a casco desnudo en iguales condiciones salvo desgaste normal o convenido.", funcionesAsociadas := ["restitucionCascoDesnudoConformeArt986"] }
  , { unidadId := "art-987", categoria := .regla_determinista, resumen := "Garantía de liberación de todo crédito privilegiado derivado de la explotación de la nave.", funcionesAsociadas := ["garantiaLibrePrivilegiosCumplidaArt987"] }
  , { unidadId := "art-988", categoria := .no_operativa, resumen := "Remisión supletoria pura al régimen general de fletamentos en lo compatible con casco desnudo.", funcionesAsociadas := [] }
  , { unidadId := "art-989", categoria := .definicion, resumen := "Definición del contrato de transporte marítimo de mercancías de puerto a puerto contra flete.", funcionesAsociadas := ["esTransporteMaritimoMercanciasArt989"] }
  , { unidadId := "art-990", categoria := .definicion, resumen := "Definiciones legales de porteador, porteador efectivo, cargador y consignatario.", funcionesAsociadas := ["SujetoTransporteMaritimoArt990", "rolSujetoTransporteArt990"] }
  , { unidadId := "art-991", categoria := .definicion, resumen := "Definición de mercancía incluyendo animales vivos y excluyendo contenedores, paletas y equipajes.", funcionesAsociadas := ["esMercanciaTransporteMaritimoArt991"] }
  , { unidadId := "art-992", categoria := .definicion, resumen := "Definición, función probatoria, emisión física o electrónica y negociabilidad del conocimiento.", funcionesAsociadas := ["FormaConocimientoEmbarqueArt992", "conocimientoEmbarqueNegociableArt992"] }
  , { unidadId := "art-993", categoria := .regla_derrotable, resumen := "Puntos de conexión territorial y contractual para aplicar la ley ecuatoriana salvo tratados.", funcionesAsociadas := ["aplicaLeyEcuatorianaTransporteArt993"] }
  , { unidadId := "art-994", categoria := .regla_determinista, resumen := "Aplicación del Código con independencia de la nacionalidad de la nave o de los interesados.", funcionesAsociadas := ["nacionalidadExcluyeAplicacionArt994"] }
  , { unidadId := "art-995", categoria := .regla_derrotable, resumen := "Inaplicabilidad a fletamentos salvo conocimiento frente a tercero no fletador y embarques sucesivos.", funcionesAsociadas := ["aplicaSeccionTransporteAConocimientoArt995"] }
  , { unidadId := "art-996", categoria := .regla_determinista, resumen := "Período de responsabilidad del transportador durante cuidado y custodia en tierra o a bordo.", funcionesAsociadas := ["enPeriodoResponsabilidadTransportadorArt996"] }
  , { unidadId := "art-997", categoria := .regla_determinista, resumen := "Delimitación del inicio de custodia en carga y su conclusión por entrega o consignación en destino.", funcionesAsociadas := ["ModalidadEntregaDestinoArt997", "custodiaConcluidaPorEntregaArt997"] }
  , { unidadId := "art-998", categoria := .no_operativa, resumen := "Remisión normativa a normas comunitarias andinas e instrumentos internacionales en conocimiento.", funcionesAsociadas := [] }
  , { unidadId := "art-999", categoria := .regla_derrotable, resumen := "Responsabilidad por pérdida o daño en custodia salvo prueba de adopción de medidas razonables.", funcionesAsociadas := ["transportadorResponsablePerdidaODanoArt999"] }
  , { unidadId := "art-1000", categoria := .regla_determinista, resumen := "Responsabilidad por incendio condicionada a prueba de culpa en origen o en extinción y mitigación.", funcionesAsociadas := ["transportadorResponsablePorIncendioArt1000"] }
  , { unidadId := "art-1001", categoria := .regla_determinista, resumen := "Derecho a investigación de causas de incendio a bordo y entrega del informe con conclusiones.", funcionesAsociadas := ["procedeInvestigacionIncendioArt1001"] }
  , { unidadId := "art-1002", categoria := .regla_derrotable, resumen := "Exoneración por riesgos inherentes en animales vivos cumplidas instrucciones salvo culpa probada.", funcionesAsociadas := ["transportadorResponsableAnimalesVivosArt1002"] }
  , { unidadId := "art-1003", categoria := .regla_derrotable, resumen := "Exoneración por salvamento de vidas o bienes en el mar salvo contribución a avería gruesa.", funcionesAsociadas := ["transportadorResponsableEnSalvamentoArt1003"] }
  , { unidadId := "art-1004", categoria := .regla_determinista, resumen := "Responsabilidad parcial ante concurrencia de causas probando el monto atribuible a causa ajena.", funcionesAsociadas := ["montoImputableATransportadorConcurrenciaArt1004"] }
  , { unidadId := "art-1005", categoria := .no_operativa, resumen := "Remisión normativa a normas andinas e instrumentos internacionales sobre cuantías de limitación.", funcionesAsociadas := [] }
  , { unidadId := "art-1006", categoria := .regla_determinista, resumen := "Límite de responsabilidad por retraso de 2.5 veces el flete retrasado sin exceder el flete total.", funcionesAsociadas := ["multiplicadorLimiteRetrasoBpsArt1006", "limiteResponsabilidadRetrasoArt1006"] }
  , { unidadId := "art-1007", categoria := .regla_determinista, resumen := "Exclusión de intereses sobre daños y costas judiciales de los límites de responsabilidad.", funcionesAsociadas := ["interesesYCostasSujetosATopeArt1007"] }
  , { unidadId := "art-1008", categoria := .regla_determinista, resumen := "Extensión de límites y exoneraciones a empleados y operadores que prueben actuar en funciones.", funcionesAsociadas := ["dependienteInvocaLimitesArt1008"] }
  , { unidadId := "art-1009", categoria := .regla_determinista, resumen := "Tope máximo agregado entre reclamaciones al transportador y a sus dependientes u operadores.", funcionesAsociadas := ["reclamacionAcumuladaDentroDeTopeArt1009"] }
  , { unidadId := "art-1010", categoria := .regla_determinista, resumen := "Pérdida del beneficio de limitación de responsabilidad por dolo o temeridad consciente.", funcionesAsociadas := ["pierdeBeneficioLimitacionArt1010"] }
  , { unidadId := "art-1011", categoria := .regla_derrotable, resumen := "Exigencia de acuerdo previo para carga sobre cubierta en naves no diseñadas para contenedores.", funcionesAsociadas := ["cargaSobreCubiertaAutorizadaArt1011"] }
  , { unidadId := "art-1012", categoria := .regla_determinista, resumen := "Constancia expresa en el conocimiento de embarque del convenio de carga sobre cubierta.", funcionesAsociadas := ["constanciaCubiertaEnConocimientoArt1012"] }
  , { unidadId := "art-1013", categoria := .regla_determinista, resumen := "Responsabilidad por carga irregular sobre cubierta y presunción de dolo o culpa bajo cubierta.", funcionesAsociadas := ["presuncionDoloPorCubiertaIndebidaArt1013"] }
  , { unidadId := "art-1014", categoria := .regla_determinista, resumen := "Responsabilidad total y solidaria del transportador respecto al tramo ejecutado por efectivo.", funcionesAsociadas := ["responsabilidadSolidariaPorteadorEfectivoArt1014"] }
  , { unidadId := "art-1015", categoria := .no_operativa, resumen := "Extensión remisoria de las normas de responsabilidad al transportador efectivo por su ejecución.", funcionesAsociadas := [] }
  , { unidadId := "art-1016", categoria := .regla_determinista, resumen := "Inoponibilidad de acuerdos especiales al transportador efectivo sin aceptación escrita expresa.", funcionesAsociadas := ["acuerdoEspecialObligaAEfectivoArt1016"] }
  , { unidadId := "art-1017", categoria := .regla_determinista, resumen := "Tope global agregado de indemnizaciones exigibles al transportador, al efectivo y a agentes.", funcionesAsociadas := ["topeGlobalPorteadorYEfectivoCumplidoArt1017"] }
  , { unidadId := "art-1018", categoria := .no_operativa, resumen := "Cláusula de reserva del derecho de repetición recíproco entre transportador y efectivo.", funcionesAsociadas := [] }
  , { unidadId := "art-1019", categoria := .regla_derrotable, resumen := "Exoneración pactada del primer transportador por tramo nominal ejecutado por efectivo demandable.", funcionesAsociadas := ["primerTransportadorExoneradoTramoNominalArt1019"] }
  , { unidadId := "art-1020", categoria := .regla_determinista, resumen := "Responsabilidad del cargador y sus dependientes por pérdidas o daños a nave solo por culpa.", funcionesAsociadas := ["cargadorRespondePorDanoArt1020"] }
  , { unidadId := "art-1021", categoria := .regla_mixta, resumen := "Etiquetado e información de mercancías peligrosas y descarga o destrucción sin indemnización.", funcionesAsociadas := ["indemnizableDescargaMercanciaPeligrosaArt1021"] }
  , { unidadId := "art-1022", categoria := .regla_determinista, resumen := "Emisión del conocimiento de embarque en 3 originales con único ejemplar negociable y firma válida.", funcionesAsociadas := ["originalesConocimientoEmbarqueArt1022", "emisionConocimientoValidaArt1022"] }
  , { unidadId := "art-1023", categoria := .regla_determinista, resumen := "Estipulaciones propias y contenido descriptivo del conocimiento de embarque.", funcionesAsociadas := ["ConocimientoEmbarqueArt1023", "conocimientoEmbarqueCompletoArt1023"] }
  , { unidadId := "art-1024", categoria := .regla_derrotable, resumen := "Reserva dice contener y prohibición de prueba contraria frente a tercero adquirente de buena fe.", funcionesAsociadas := ["admitePruebaEnContrarioConocimientoArt1024"] }
  , { unidadId := "art-1025", categoria := .regla_determinista, resumen := "Presunción de buen estado aparente por omisión de constancia contraria en el conocimiento.", funcionesAsociadas := ["presuncionBuenEstadoAparenteArt1025"] }
  , { unidadId := "art-1026", categoria := .regla_determinista, resumen := "Devolución obligatoria de recibo provisional previo a cambio del conocimiento de embarque.", funcionesAsociadas := ["debeDevolverReciboProvisionalArt1026"] }
  , { unidadId := "art-1027", categoria := .regla_determinista, resumen := "Sustento obligatorio de acciones en el conocimiento de embarque y normas andinas o internacionales.", funcionesAsociadas := ["accionConocimientoAdmisibleArt1027"] }
  , { unidadId := "art-1028", categoria := .regla_derrotable, resumen := "Obligación de pagar el flete por el cargador aun por pérdida por caso fortuito o avería gruesa.", funcionesAsociadas := ["fleteMaritimoExigibleArt1028"] }
  , { unidadId := "art-1029", categoria := .regla_determinista, resumen := "Pago accesorio de gastos y demoras en carga o retiro causados por cargador o consignatario.", funcionesAsociadas := ["debePagarGastosYDemorasCargaArt1029"] }
  , { unidadId := "art-1030", categoria := .regla_determinista, resumen := "Garantía de veracidad de datos del cargador e indemnización por inexactitud aun tras endoso.", funcionesAsociadas := ["cargadorIndemnizaInexactitudDatosArt1030"] }
  , { unidadId := "art-1031", categoria := .regla_derrotable, resumen := "Avisos de pérdida o daño en 3 días hábiles aparente y 8 días consecutivos oculto salvo examen conjunto.", funcionesAsociadas := ["diasAvisoDanoAparenteArt1031", "diasAvisoDanoOcultoArt1031", "avisoPerdidaODanoOportunoArt1031"] }
  , { unidadId := "art-1032", categoria := .regla_determinista, resumen := "Facilidades de inspección de bultos y acceso mutuo a registros computarizados o libros de a bordo.", funcionesAsociadas := ["accesoInspeccionYRegistrosExigibleArt1032"] }
  , { unidadId := "art-1033", categoria := .regla_determinista, resumen := "Equiparación de validez del aviso dado al efectivo, capitán, oficial al mando o representante.", funcionesAsociadas := ["avisoARepresentanteValidoArt1033"] }
  , { unidadId := "art-1034", categoria := .regla_determinista, resumen := "Aviso del transportador al cargador en 20 días consecutivos bajo presunción de ausencia de culpa.", funcionesAsociadas := ["diasAvisoTransportadorACargadorArt1034", "avisoTransportadorEnPlazoArt1034"] }
  , { unidadId := "art-1035", categoria := .regla_determinista, resumen := "Fueros judiciales alternativos competentes para acciones derivadas del transporte de mercancías.", funcionesAsociadas := ["FueroCompetenteTransporteArt1035", "tribunalCompetenteTransporteArt1035"] }
  , { unidadId := "art-1036", categoria := .regla_determinista, resumen := "Competencia adicional del juez del puerto ecuatoriano donde se retenga o embargue la nave.", funcionesAsociadas := ["competenteJuezPuertoEmbargoArt1036"] }
  , { unidadId := "art-1037", categoria := .regla_determinista, resumen := "Opción por procedimiento arbitral en transporte marítimo mediante acuerdo previo de partes.", funcionesAsociadas := ["procedeArbitrajeTransporteArt1037"] }
  , { unidadId := "art-1038", categoria := .definicion, resumen := "Definición y ámbito exclusivo de la Sección V sobre el contrato de pasaje por vía acuática.", funcionesAsociadas := ["esContratoPasajeAcuaticoArt1038"] }
  , { unidadId := "art-1039", categoria := .definicion, resumen := "Definiciones legales de transportador, efectivo, pasajero, equipaje y equipaje de camarote.", funcionesAsociadas := ["ConceptoPasajeArt1039", "esEquipajeDeCamaroteArt1039"] }
  , { unidadId := "art-1040", categoria := .estandar_abierto { unidadId := "art-1040", conceptoIndeterminado := "Plazo razonable para la entrega del equipaje desde el arribo de la nave", motivoAbstencion := "La determinación de cuándo el retardo en entregar el equipaje supera un plazo razonable depende de las operaciones portuarias y circunstancias concretas.", autoridadInterprete := "Juez competente o tribunal arbitral" }, resumen := "Estándar abierto sobre perjuicio pecuniario por no entrega del equipaje en plazo razonable.", funcionesAsociadas := [] }
  , { unidadId := "art-1041", categoria := .regla_determinista, resumen := "Delimitación de los períodos de ejecución cubiertos para pasajero, camarote y otro equipaje.", funcionesAsociadas := ["enPeriodoContratoPasajeArt1041"] }
  , { unidadId := "art-1042", categoria := .regla_determinista, resumen := "Boleto y guía de equipaje obligatorios para limitar responsabilidad y límites a su cesión.", funcionesAsociadas := ["puedeLimitarResponsabilidadPasajeArt1042", "cesionBoletoPasajePermitidaArt1042"] }
  , { unidadId := "art-1043", categoria := .regla_derrotable, resumen := "Debida diligencia en navegabilidad y sustitución por nave análoga sin alterar itinerario ni dañar.", funcionesAsociadas := ["sustitucionNavePasajePermitidaArt1043"] }
  , { unidadId := "art-1044", categoria := .regla_derrotable, resumen := "Restitución e indemnización por cancelación del zarpe salvo fuerza mayor o caso fortuito probado.", funcionesAsociadas := ["pasajeroDerechoIndemnizacionCancelacionArt1044"] }
  , { unidadId := "art-1045", categoria := .regla_mixta, resumen := "Alojamiento, alimentación, resolución y daños por atraso considerable en zarpe o retraso en arribo.", funcionesAsociadas := ["derechosPasajeroPorAtrasoArt1045"] }
  , { unidadId := "art-1046", categoria := .regla_determinista, resumen := "Exigibilidad del pasaje descontando alimentación ante no presentación o desembarco voluntario.", funcionesAsociadas := ["importeExigiblePasajeroAusenteArt1046"] }
  , { unidadId := "art-1047", categoria := .regla_derrotable, resumen := "Pago de la mitad del importe del pasaje convenido por desistimiento previo al zarpe salvo pacto.", funcionesAsociadas := ["fraccionMitadPasajeBpsArt1047", "montoPagoPorDesistimientoArt1047"] }
  , { unidadId := "art-1048", categoria := .regla_mixta, resumen := "Alojamiento/resolución en interrupción temporal e indemnización o prorrata en interrupción definitiva.", funcionesAsociadas := ["EfectoInterrupcionPasajeArt1048", "efectoInterrupcionViajePasajeArt1048"] }
  , { unidadId := "art-1049", categoria := .regla_determinista, resumen := "Responsabilidad por muerte, lesiones o daño de equipaje con carga de prueba sobre el reclamante.", funcionesAsociadas := ["transportadorRespondePasajeroArt1049"] }
  , { unidadId := "art-1050", categoria := .regla_derrotable, resumen := "Presunción de culpa por deficiencia de la nave o pérdida/daño de equipaje no de camarote.", funcionesAsociadas := ["presumeCulpaTransportadorPasajeArt1050"] }
  , { unidadId := "art-1051", categoria := .regla_determinista, resumen := "Responsabilidad total del transportador por ejecución confiada a un transportador efectivo.", funcionesAsociadas := ["transportadorRespondePorEfectivoPasajeArt1051"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ccom_b10_nacionalidad_no_excluye_codigo_art994 :
    ∀ (b : Bool), nacionalidadExcluyeAplicacionArt994 b = false := by
  intro b
  rfl

theorem thm_ccom_b10_intereses_y_costas_fuera_de_tope_art1007 :
    ∀ (b : Bool), interesesYCostasSujetosATopeArt1007 b = false := by
  intro b
  rfl

theorem thm_ccom_b10_limite_retraso_acotado_por_flete_total_art1006 :
    ∀ (p : Bool) (fRet fTot : CentavosUSD),
      (limiteResponsabilidadRetrasoArt1006 p fRet fTot).valor ≤ fTot.valor := by
  intro p fRet fTot
  unfold limiteResponsabilidadRetrasoArt1006
  cases p
  · simp
  · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    exact Nat.min_le_right _ _

theorem thm_ccom_b10_paralizacion_imputable_no_suspende_flete_art959 :
    ∀ (h : Horas), fleteSuspendidoPorParalizacionArt959 h true = false := by
  intro h
  rfl

theorem thm_ccom_b10_retardo_primer_tramo_lineal_art962 :
    ∀ (d : Dias) (v : CentavosUSD),
      d.valor ≤ diasPrimerTramoRetardoArt962 →
      (indemnizacionMinRetardoNaveArt962 d v).valor = d.valor * v.valor := by
  intro d v hd
  unfold indemnizacionMinRetardoNaveArt962
  have h1 : Nat.min d.valor diasPrimerTramoRetardoArt962 = d.valor := Nat.min_eq_left hd
  have h2 : d.valor - diasPrimerTramoRetardoArt962 = 0 := by omega
  rw [h1, h2]
  simp

theorem thm_ccom_b10_retardo_monotono_en_dias_art962 :
    ∀ (d1 d2 : Dias) (v : CentavosUSD),
      d1.valor ≤ d2.valor →
      (indemnizacionMinRetardoNaveArt962 d1 v).valor ≤ (indemnizacionMinRetardoNaveArt962 d2 v).valor := by
  intro d1 d2 v hd
  unfold indemnizacionMinRetardoNaveArt962 diasPrimerTramoRetardoArt962 multiplicadorSegundoTramoArt962
  dsimp only
  have h1 : Nat.min d1.valor 15 ≤ Nat.min d2.valor 15 := by
    simp only [Nat.min_def]
    split <;> split <;> omega
  have h2 : d1.valor - 15 ≤ d2.valor - 15 := by omega
  have h3 : (d1.valor - 15) * 2 ≤ (d2.valor - 15) * 2 := Nat.mul_le_mul_right 2 h2
  have h4 : Nat.min d1.valor 15 * v.valor ≤ Nat.min d2.valor 15 * v.valor := Nat.mul_le_mul_right v.valor h1
  have h5 : (d1.valor - 15) * 2 * v.valor ≤ (d2.valor - 15) * 2 * v.valor := Nat.mul_le_mul_right v.valor h3
  omega

theorem thm_ccom_b10_desistimiento_mitad_no_supera_pasaje_art1047 :
    ∀ (p : CentavosUSD),
      (montoPagoPorDesistimientoArt1047 false ⟨0⟩ p).valor ≤ p.valor := by
  intro p
  unfold montoPagoPorDesistimientoArt1047 fraccionMitadPasajeBpsArt1047 aplicarPuntosBase
  simp only [Bool.false_eq_true, ↓reduceIte]
  omega

theorem thm_ccom_b10_ausente_descuenta_alimentacion_art1046 :
    ∀ (p a : CentavosUSD),
      (importeExigiblePasajeroAusenteArt1046 p a).valor ≤ p.valor := by
  intro p a
  exact Nat.sub_le p.valor a.valor

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    contratoFletamentoFormalmenteCompletoArt947 ⟨true, true, true, true, true, true⟩ = true ∧
    contratoFletamentoFormalmenteCompletoArt947 ⟨true, true, false, true, true, true⟩ = false ∧
    esModalidadTipificadaFletamentoArt948 .porTiempo = true ∧
    esModalidadTipificadaFletamentoArt948 .atipicaConvencional = false ∧
    esFletamentoPorTiempoArt949 true true true = true ∧
    fletamentoTiempoValidoArt950 true false = true ∧
    fletamentoTiempoValidoArt950 true true = false ∧
    titularGestionFletamentoTiempoArt951 .gestionNautica = .fletante ∧
    titularGestionFletamentoTiempoArt951 .gestionComercial = .fletador ∧
    obligacionesFletanteTiempoCumplidasArt952 true true true = true ∧
    obligacionesFletadorTiempoCumplidasArt953 true true = true ∧
    fletadorTiempoRespondePerjuicioArt954 true true false = true ∧
    fletanteTiempoRespondeDanoArt955 true false false = true ∧
    fletanteTiempoRespondeDanoArt955 true true false = false ∧
    fleteTiempoDevengadoArt956 true = true ∧
    puedeTerminarPorMoraFleteArt957 ⟨6⟩ true true = false ∧
    puedeTerminarPorMoraFleteArt957 ⟨7⟩ true true = true ∧
    puedeTerminarPorMoraFleteArt957 ⟨8⟩ true true = true ∧
    fletanteRetieneOCobraFleteCargaArt958 true false = true ∧
    fletanteRetieneOCobraFleteCargaArt958 true true = false ∧
    fleteSuspendidoPorParalizacionArt959 ⟨23⟩ false = false ∧
    fleteSuspendidoPorParalizacionArt959 ⟨24⟩ false = false ∧
    fleteSuspendidoPorParalizacionArt959 ⟨25⟩ false = true ∧
    diasFleteHastaPerdidaNaveArt960 ⟨10⟩ ⟨30⟩ false = ⟨10⟩ ∧
    lugarRestitucionNaveValidoArt961 false false true = true ∧
    indemnizacionMinRetardoNaveArt962 ⟨14⟩ ⟨100⟩ = ⟨1400⟩ ∧
    indemnizacionMinRetardoNaveArt962 ⟨15⟩ ⟨100⟩ = ⟨1500⟩ ∧
    indemnizacionMinRetardoNaveArt962 ⟨16⟩ ⟨100⟩ = ⟨1700⟩ := by
  decide

example :
    sustitucionNaveViajePermitidaArt963 false = false ∧
    sustitucionNaveViajePermitidaArt963 true = true ∧
    fletamentoViajeValidoAunIncompletoArt964 ⟨false, false, false, true⟩ = true ∧
    fletanteViajeResponsableMercanciaArt965 true false = true ∧
    fletanteViajeResponsableMercanciaArt965 true true = false ∧
    fletadorPuedeResolverPorNoPuestaArt966 false true = true ∧
    titularEleccionSitioPuertoArt967 false true false = .fletador ∧
    titularEleccionSitioPuertoArt967 false true true = .fletante ∧
    contratoRescindidoAntesZarpeArt968 .bloqueoOPesteSobreviviente true = true ∧
    contratoRescindidoAntesZarpeArt968 .demoraMenorSinImpedimentoLegal true = false ∧
    impedimentoPasajeroSubsisteFletamentoArt969 true = true ∧
    fletanteViajeRespondeCargaABordoArt970 true = true ∧
    fletantePuedeResolverPorSobrestadiaArt971 ⟨4⟩ ⟨5⟩ = false ∧
    fletantePuedeResolverPorSobrestadiaArt971 ⟨5⟩ ⟨5⟩ = false ∧
    fletantePuedeResolverPorSobrestadiaArt971 ⟨6⟩ ⟨5⟩ = true ∧
    avisoNaveListaValidoArt972 true = true ∧
    cobroPorCargaIncompletaArt973 false true ⟨10000⟩ ⟨0⟩ = ⟨5000⟩ ∧
    cobroPorCargaIncompletaArt973 false true ⟨10000⟩ ⟨7000⟩ = ⟨7000⟩ ∧
    cobroPorCargaIncompletaArt973 true false ⟨10000⟩ ⟨0⟩ = ⟨10000⟩ ∧
    computoSobrestadiaProrrataArt974 false ⟨2400⟩ ⟨12⟩ = ⟨1200⟩ ∧
    computoSobrestadiaProrrataArt974 true ⟨2400⟩ ⟨12⟩ = ⟨0⟩ ∧
    compensacionCargaRapidaArt975 false ⟨0⟩ ⟨10000⟩ = ⟨5000⟩ ∧
    resueltoSinIndemnizacionAntesZarpeArt976 true true = true ∧
    efectoFuerzaMayorEnViajeArt977 true true = (true, true) ∧
    fleteExigibleTrasCargaArt978 true false false = true ∧
    descargaAnticipadaEnRutaPagaTotalArt979 true true = true ∧
    esFletamentoCascoDesnudoArt980 true true = true ∧
    fletadorCascoDesnudoEsArmadorArt981 true = true ∧
    subfletamentoCascoDesnudoValidoArt982 true = true ∧
    suspensionFletePorVicioOcultoArt983 true = true ∧
    responsableReparacionCascoDesnudoArt984 true = .fletante ∧
    responsableReparacionCascoDesnudoArt984 false = .fletador ∧
    fletadorCascoDesnudoAsumeGastosYReclamosArt985 true = true ∧
    restitucionCascoDesnudoConformeArt986 true true = true ∧
    garantiaLibrePrivilegiosCumplidaArt987 true = true := by
  decide

example :
    esTransporteMaritimoMercanciasArt989 true true = true ∧
    rolSujetoTransporteArt990 .porteadorOTransportador = true ∧
    esMercanciaTransporteMaritimoArt991 true false false = true ∧
    esMercanciaTransporteMaritimoArt991 true true false = false ∧
    conocimientoEmbarqueNegociableArt992 .aLaOrden = true ∧
    conocimientoEmbarqueNegociableArt992 .nominativo = false ∧
    aplicaLeyEcuatorianaTransporteArt993 true false false false = true ∧
    aplicaLeyEcuatorianaTransporteArt993 true false false true = false ∧
    aplicaSeccionTransporteAConocimientoArt995 true false = true ∧
    aplicaSeccionTransporteAConocimientoArt995 true true = false ∧
    enPeriodoResponsabilidadTransportadorArt996 true = true ∧
    custodiaConcluidaPorEntregaArt997 .puestaEnPoderConsignatario = true ∧
    custodiaConcluidaPorEntregaArt997 .retenidaEnBodegaSinAviso = false ∧
    transportadorResponsablePerdidaODanoArt999 true false = true ∧
    transportadorResponsablePerdidaODanoArt999 true true = false ∧
    transportadorResponsablePorIncendioArt1000 true false = true ∧
    transportadorResponsablePorIncendioArt1000 false false = false ∧
    procedeInvestigacionIncendioArt1001 true true = true ∧
    transportadorResponsableAnimalesVivosArt1002 true true false = false ∧
    transportadorResponsableAnimalesVivosArt1002 true true true = true ∧
    transportadorResponsableEnSalvamentoArt1003 true false = false ∧
    transportadorResponsableEnSalvamentoArt1003 true true = true ∧
    montoImputableATransportadorConcurrenciaArt1004 ⟨1000⟩ ⟨400⟩ true = ⟨600⟩ ∧
    limiteResponsabilidadRetrasoArt1006 true ⟨10000⟩ ⟨30000⟩ = ⟨25000⟩ ∧
    limiteResponsabilidadRetrasoArt1006 true ⟨10000⟩ ⟨20000⟩ = ⟨20000⟩ ∧
    limiteResponsabilidadRetrasoArt1006 false ⟨10000⟩ ⟨30000⟩ = ⟨0⟩ ∧
    dependienteInvocaLimitesArt1008 true = true ∧
    reclamacionAcumuladaDentroDeTopeArt1009 ⟨999⟩ ⟨1000⟩ = true ∧
    reclamacionAcumuladaDentroDeTopeArt1009 ⟨1000⟩ ⟨1000⟩ = true ∧
    reclamacionAcumuladaDentroDeTopeArt1009 ⟨1001⟩ ⟨1000⟩ = false ∧
    pierdeBeneficioLimitacionArt1010 false true = true ∧
    pierdeBeneficioLimitacionArt1010 false false = false := by
  decide

example :
    cargaSobreCubiertaAutorizadaArt1011 false true = true ∧
    cargaSobreCubiertaAutorizadaArt1011 false false = false ∧
    constanciaCubiertaEnConocimientoArt1012 true = true ∧
    presuncionDoloPorCubiertaIndebidaArt1013 true = true ∧
    responsabilidadSolidariaPorteadorEfectivoArt1014 true = true ∧
    acuerdoEspecialObligaAEfectivoArt1016 true = true ∧
    acuerdoEspecialObligaAEfectivoArt1016 false = false ∧
    topeGlobalPorteadorYEfectivoCumplidoArt1017 ⟨500⟩ ⟨500⟩ = true ∧
    primerTransportadorExoneradoTramoNominalArt1019 true true true = true ∧
    primerTransportadorExoneradoTramoNominalArt1019 true true false = false ∧
    cargadorRespondePorDanoArt1020 true = true ∧
    indemnizableDescargaMercanciaPeligrosaArt1021 false false false false = false ∧
    indemnizableDescargaMercanciaPeligrosaArt1021 false true false false = true ∧
    emisionConocimientoValidaArt1022 2 true true = false ∧
    emisionConocimientoValidaArt1022 3 true true = true ∧
    emisionConocimientoValidaArt1022 4 true true = false ∧
    conocimientoEmbarqueCompletoArt1023 ⟨true, true, true, true, true⟩ = true ∧
    admitePruebaEnContrarioConocimientoArt1024 false false = true ∧
    admitePruebaEnContrarioConocimientoArt1024 false true = false ∧
    presuncionBuenEstadoAparenteArt1025 false = true ∧
    debeDevolverReciboProvisionalArt1026 true = true ∧
    accionConocimientoAdmisibleArt1027 true true = true ∧
    fleteMaritimoExigibleArt1028 true false = true ∧
    debePagarGastosYDemorasCargaArt1029 true = true ∧
    cargadorIndemnizaInexactitudDatosArt1030 true = true ∧
    avisoPerdidaODanoOportunoArt1031 false false ⟨2⟩ = true ∧
    avisoPerdidaODanoOportunoArt1031 false false ⟨3⟩ = true ∧
    avisoPerdidaODanoOportunoArt1031 false false ⟨4⟩ = false ∧
    avisoPerdidaODanoOportunoArt1031 false true ⟨7⟩ = true ∧
    avisoPerdidaODanoOportunoArt1031 false true ⟨8⟩ = true ∧
    avisoPerdidaODanoOportunoArt1031 false true ⟨9⟩ = false := by
  decide

example :
    accesoInspeccionYRegistrosExigibleArt1032 true = true ∧
    avisoARepresentanteValidoArt1033 true = true ∧
    avisoTransportadorEnPlazoArt1034 ⟨19⟩ = true ∧
    avisoTransportadorEnPlazoArt1034 ⟨20⟩ = true ∧
    avisoTransportadorEnPlazoArt1034 ⟨21⟩ = false ∧
    tribunalCompetenteTransporteArt1035 .puertoCargaODescarga = true ∧
    tribunalCompetenteTransporteArt1035 .fueroSinConexionTerritorialNiPacto = false ∧
    competenteJuezPuertoEmbargoArt1036 true = true ∧
    procedeArbitrajeTransporteArt1037 true true = true ∧
    esContratoPasajeAcuaticoArt1038 true true = true ∧
    esEquipajeDeCamaroteArt1039 .equipajeDeCamaroteOVehiculo = true ∧
    esEquipajeDeCamaroteArt1039 .equipajeEntregadoEnCustodia = false ∧
    enPeriodoContratoPasajeArt1041 true false false = true ∧
    puedeLimitarResponsabilidadPasajeArt1042 true true = true ∧
    puedeLimitarResponsabilidadPasajeArt1042 true false = false ∧
    cesionBoletoPasajePermitidaArt1042 true false false = false ∧
    cesionBoletoPasajePermitidaArt1042 false false false = true ∧
    sustitucionNavePasajePermitidaArt1043 true true true = true ∧
    pasajeroDerechoIndemnizacionCancelacionArt1044 true false = true ∧
    pasajeroDerechoIndemnizacionCancelacionArt1044 true true = false ∧
    derechosPasajeroPorAtrasoArt1045 true false = (true, true) ∧
    importeExigiblePasajeroAusenteArt1046 ⟨12000⟩ ⟨2000⟩ = ⟨10000⟩ ∧
    montoPagoPorDesistimientoArt1047 false ⟨0⟩ ⟨10000⟩ = ⟨5000⟩ ∧
    efectoInterrupcionViajePasajeArt1048 true true false true = .pagoProporcionalAlTrayectoSinIndemnizacion ∧
    transportadorRespondePasajeroArt1049 true true = true ∧
    presumeCulpaTransportadorPasajeArt1050 true false false = true ∧
    presumeCulpaTransportadorPasajeArt1050 true false true = false ∧
    transportadorRespondePorEfectivoPasajeArt1051 true = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque10
