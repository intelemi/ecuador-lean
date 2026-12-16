import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque12

Formalización granular integral de las 105 unidades del Bloque12 del
**Código de Comercio del Ecuador** (`codigo-de-comercio`, Arts. 1157–1261):
- Libro VII, Título II, Cap. VIII (cont.): reparto entre rescatadores, salvamento de vidas,
  fianzas, pago provisional y competencia ordinaria/arbitral (Arts. 1157–1167)
- Cap. IX: Seguros marítimos: ámbito, interés asegurable, valor asegurable, obligaciones,
  acción de avería y abandono (aviso en 3 meses), pérdida total real/constructiva y seguro
  de responsabilidad (Arts. 1168–1209)
- Cap. X: Prescripción en actividad marítima (6 meses, 1 año, 12 meses, 2 años, 3 años,
  cómputo especial y suspensión escrita, Arts. 1210–1215)
- Título III: Contrato de transporte aéreo: disposiciones generales, transporte de pasajeros y
  equipaje (talón en 2 ejemplares), transporte de cosas y mercancías (carta de porte en 3
  ejemplares, depósito 1 mes, reclamo 8 días), y arrendamiento de aeronaves (leasing financiero/
  operativo, Dry Lease y Wet Lease, Arts. 1216–1261).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque12

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-de-comercio"
def codigoPadre : String := "CodigoComercio"
def bloqueId : String := "Bloque12"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-1157", "art-1158", "art-1159", "art-1160", "art-1161", "art-1162", "art-1163", "art-1164"
  , "art-1165", "art-1166", "art-1167", "art-1168", "art-1169", "art-1170", "art-1171", "art-1172"
  , "art-1173", "art-1174", "art-1175", "art-1176", "art-1177", "art-1178", "art-1179", "art-1180"
  , "art-1181", "art-1182", "art-1183", "art-1184", "art-1185", "art-1186", "art-1187", "art-1188"
  , "art-1189", "art-1190", "art-1191", "art-1192", "art-1193", "art-1194", "art-1195", "art-1196"
  , "art-1197", "art-1198", "art-1199", "art-1200", "art-1201", "art-1202", "art-1203", "art-1204"
  , "art-1205", "art-1206", "art-1207", "art-1208", "art-1209", "art-1210", "art-1211", "art-1212"
  , "art-1213", "art-1214", "art-1215", "art-1216", "art-1217", "art-1218", "art-1219", "art-1220"
  , "art-1221", "art-1222", "art-1223", "art-1224", "art-1225", "art-1226", "art-1227", "art-1228"
  , "art-1229", "art-1230", "art-1231", "art-1232", "art-1233", "art-1234", "art-1235", "art-1236"
  , "art-1237", "art-1238", "art-1239", "art-1240", "art-1241", "art-1242", "art-1243", "art-1244"
  , "art-1245", "art-1246", "art-1247", "art-1248", "art-1249", "art-1250", "art-1251", "art-1252"
  , "art-1253", "art-1254", "art-1255", "art-1256", "art-1257", "art-1258", "art-1259", "art-1260"
  , "art-1261"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive LeyRepartoInternoRescateArt1157 where
  | leyPabellonNaveRescatadora
  | leyContratoDependientes
  deriving DecidableEq, Repr, BEq

inductive ForoSalvamentoArt1166 where
  | domicilioDemandado
  | puertoOLugarLlegadaSalvados
  | lugarConstitucionGarantia
  | lugarRetencionOArraigoBienes
  | lugarPrestacionServicios
  deriving DecidableEq, Repr, BEq

inductive ObjetoSeguroMaritimoArt1170 where
  | naveOArtefactoNaval
  | mercanciasOBienes
  | fleteYDesembolsosExpedicion
  | responsabilidadTerceros
  | danosAmbientales
  deriving DecidableEq, Repr, BEq

inductive RiesgoMaritimoDefectoArt1172 where
  | condicionesTiempo
  | incendio
  | piratasYLadrones
  | capturaYApresamiento
  | naufragioVaramientoAbordaje
  | cambioForzadoRuta
  | requisamientoORetencionOPresalia
  | otroCasoFortuitoMaritimo
  deriving DecidableEq, Repr, BEq

inductive AccionSiniestroMaritimoArt1185 where
  | accionAveria
  | accionAbandono
  deriving DecidableEq, Repr, BEq

inductive TipoPerdidaSeguroArt1193 where
  | perdidaTotal
  | perdidaParcial
  deriving DecidableEq, Repr, BEq

inductive TipoAccionPrescripcionEspecialArt1214 where
  | repeticionTransporteMaritimo
  | pasajeLesionesOEquipaje
  | pasajeMuertePosteriorDesembarco
  | resolucionContratoPasaje
  | abordajeSinRecalarEnEcuador
  deriving DecidableEq, Repr, BEq

inductive FuenteTransporteAereoArt1225 where
  | normasAndinasOTratados
  | leyesEspecialesAeronauticas
  | codigoComercioYReglamentos
  | supletorioMaritimoOTerrestre
  deriving DecidableEq, Repr, BEq

structure BoletoPasajeAereoArt1226 where
  numeroOrdenLugarYFecha : Bool
  datosTransportadorYPasajero : Bool
  partidaEscalasYDestino : Bool
  tarifaYTasas : Bool
  fechaYHoraInicio : Bool
  pesoOPiezasEquipaje : Bool
  deriving DecidableEq, Repr, BEq

inductive OpcionInterrupcionImputableArt1232 where
  | reembolsoInmediatoProporcional
  | continuacionSegunDemora
  | continuacionOtroTransportadorMismasCondiciones
  | retornoPuntoPartidaConReembolso
  deriving DecidableEq, Repr, BEq

structure TalonEquipajeArt1236 where
  numeroBoletoPasaje : Bool
  lugarYFechaPartidaDestino : Bool
  pesoYCantidadBultos : Bool
  valorDeclaradoSiHubo : Bool
  indicacionEntregaContraTalon : Bool
  deriving DecidableEq, Repr, BEq

structure CartaPorteAereaArt1240 where
  lugarYFechaEmision : Bool
  puntosPartidaYDestino : Bool
  datosRemitenteTransportadorDestinatario : Bool
  embalajeMarcasYNumeracion : Bool
  pesoVolumenDimensiones : Bool
  estadoAparenteMercanciaYEmbalaje : Bool
  precioYPago : Bool
  valorDeclaradoSiHubo : Bool
  documentosAdjuntos : Bool
  plazoIniciacionYRutaSiConvenido : Bool
  deriving DecidableEq, Repr, BEq

inductive ModalidadCartaPorteArt1244 where
  | alPortador
  | aLaOrden
  | nominativa
  deriving DecidableEq, Repr, BEq

inductive ClaseArrendamientoAeronaveArt1255 where
  | leasingFinanciero
  | leasingOperativo
  deriving DecidableEq, Repr, BEq

inductive ModalidadArrendamientoAeronaveArt1256 where
  | dryLease
  | wetLease
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras (Salvamento cont. y Seguros Marítimos, Arts. 1157–1209)
-- ============================================================================

/-- Art. 1157 CCom: ley aplicable al reparto interno entre propietario, capitán y dependientes. -/
def leyRepartoInternoArt1157 (efectuadoDesdeNave : Bool) : LeyRepartoInternoRescateArt1157 :=
  if efectuadoDesdeNave then .leyPabellonNaveRescatadora
  else .leyContratoDependientes

/-- Art. 1158 CCom: las personas rescatadas no deben remuneración; el salvador de vidas tiene
    derecho a parte equitativa de la remuneración por nave/bienes o prevención ambiental. -/
def personaRescatadaDebeRemuneracionArt1158 (_esVidaRescatada : Bool) : Bool :=
  false

def salvadorVidasTieneDerechoParteArt1158
    (intervinoEnAccidenteConAsistenciaBienesOAmbiental : Bool) : Bool :=
  intervinoEnAccidenteConAsistenciaBienesOAmbiental

/-- Art. 1159 CCom: obligación de pago solo si servicios exceden razonablemente contrato previo. -/
def procedePagoExcedenteContratoArt1159 (excedeRazonablementeContrato : Bool) : Bool :=
  excedeRazonablementeContrato

/-- Art. 1160 CCom: privación total o parcial del pago por culpa/negligencia o fraude/ilícito. -/
def privacionPagoRescatadorArt1160
    (necesidadODificultadPorCulpaRescatador fraudeOConductaIlicita : Bool) : Bool :=
  necesidadODificultadPorCulpaRescatador || fraudeOConductaIlicita

/-- Art. 1161 CCom: ausencia de pago ante prohibición expresa y razonable de propietario/capitán. -/
def generaPagoPeseProhibicionArt1161 (prohibicionExpresaYRazonable : Bool) : Bool :=
  !prohibicionExpresaYRazonable

/-- Art. 1162 CCom: pérdida del derecho de retención del salvador cuando existe fianza suficiente. -/
def puedeEjercerRetencionSalvadorArt1162
    (tienePrivilegio fianzaSuficienteOfrecidaOConstituida : Bool) : Bool :=
  tienePrivilegio && !fianzaSuficienteOfrecidaOConstituida

/-- Art. 1163 CCom: deber de todo responsable de constituir fianza suficiente a petición del rescatador. -/
def obligadoConstituirFianzaArt1163
    (peticionRescatador esResponsableDePago : Bool) : Bool :=
  peticionRescatador && esResponsableDePago

/-- Art. 1164 CCom: prohibición de retirar nave o bienes del primer puerto sin fianza o venia. -/
def autorizadoRetirarBienesSalvadosArt1164
    (consentimientoRescatador fianzaSuficienteConstituida : Bool) : Bool :=
  consentimientoRescatador || fianzaSuficienteConstituida

/-- Art. 1165 CCom: reducción proporcional de la fianza tras pago provisional ordenado por tribunal. -/
def fianzaReducidaTrasPagoProvisionalArt1165
    (fianzaInicial pagoProvisionalOrdenado : CentavosUSD) : CentavosUSD :=
  ⟨fianzaInicial.valor - pagoProvisionalOrdenado.valor⟩

/-- Art. 1166 CCom: cinco foros judiciales ordinarios competentes a elección del demandante. -/
def foroCompetenteSalvamentoArt1166 (eleccion : ForoSalvamentoArt1166) : Bool :=
  match eleccion with
  | .domicilioDemandado => true
  | .puertoOLugarLlegadaSalvados => true
  | .lugarConstitucionGarantia => true
  | .lugarRetencionOArraigoBienes => true
  | .lugarPrestacionServicios => true

/-- Art. 1167 CCom: competencia para designar árbitro cuando falta designación en arbitraje pactado. -/
def tribunalDesignaArbitroSalvamentoArt1167
    (convenioArbitral requiereDesignacionArbitro : Bool) (foro : ForoSalvamentoArt1166) : Bool :=
  convenioArbitral && requiereDesignacionArbitro && foroCompetenteSalvamentoArt1166 foro

/-- Art. 1168 CCom: aplicación especial del Cap. IX y supletoria del Libro VI sobre seguros. -/
def aplicaRegimenSeguroMaritimoArt1168
    (reguladoEnCapituloIX reguladoEnLibroVI : Bool) : Bool :=
  reguladoEnCapituloIX || reguladoEnLibroVI

/-- Art. 1169 CCom: carácter dispositivo del Cap. IX salvo norma expresamente imperativa. -/
def prevaleceEstipulacionSeguroMaritimoArt1169
    (existeEstipulacionPartes normaExpresamenteImperativa : Bool) : Bool :=
  existeEstipulacionPartes && !normaExpresamenteImperativa

/-- Art. 1170 CCom: objetos susceptibles de seguro marítimo. -/
def objetoAsegurableMaritimoArt1170 (obj : ObjetoSeguroMaritimoArt1170) : Bool :=
  match obj with
  | .naveOArtefactoNaval => true
  | .mercanciasOBienes => true
  | .fleteYDesembolsosExpedicion => true
  | .responsabilidadTerceros => true
  | .danosAmbientales => true

/-- Art. 1171 CCom: objeto indemnizatorio de pérdida o daño por riesgos de travesía marítima o interior. -/
def cubreRiesgoTravesiaMaritimaArt1171
    (esTravesiaMaritimaFluvialLacustreOCanal incluyeTramoComplementario : Bool) : Bool :=
  esTravesiaMaritimaFluvialLacustreOCanal || incluyeTramoComplementario

/-- Art. 1172 CCom: riesgos incluidos por defecto en el seguro marítimo salvo estipulación contraria. -/
def riesgoCubiertoPorDefectoArt1172
    (estipulacionEnContrario : Bool) (_riesgo : RiesgoMaritimoDefectoArt1172) : Bool :=
  !estipulacionEnContrario

/-- Art. 1173 CCom: validez de agregar riesgos en puerto, dique, depósitos o tramos conexos. -/
def riesgoAdicionalPactadoValidoArt1173
    (acuerdoPartes enPuertoDiqueDepositoOTransito : Bool) : Bool :=
  acuerdoPartes && enPuertoDiqueDepositoOTransito

/-- Art. 1174 CCom: interés asegurable por afectación patrimonial o relación legal/de tenencia. -/
def tieneInteresAsegurableMaritimoArt1174
    (interesEconomicoPatrimonial relacionLegalOTenenciaConRiesgo : Bool) : Bool :=
  interesEconomicoPatrimonial || relacionLegalOTenenciaConRiesgo

/-- Art. 1175 CCom: deber de justificar interés asegurable en todo momento y al tiempo del siniestro. -/
def interesAsegurableJustificadoArt1175 (justificadoAlOcurrirSiniestro : Bool) : Bool :=
  justificadoAlOcurrirSiniestro

/-- Art. 1176 CCom: nulidad absoluta del seguro contratado con conocimiento previo de siniestro o
    cesación de riesgos. -/
def contratoSeguroPosteriorEsValidoArt1176
    (contratadoTrasCesacionRiesgos aseguradoConociaSiniestro aseguradorConociaCesacion : Bool) : Bool :=
  !(contratadoTrasCesacionRiesgos && (aseguradoConociaSiniestro || aseguradorConociaCesacion))

/-- Art. 1177 CCom: cesión o transferencia del beneficio del seguro conforme a cesión mercantil. -/
def cesionSeguroValidaArt1177 (cumpleNormasCesionCreditoMercantil : Bool) : Bool :=
  cumpleNormasCesionCreditoMercantil

/-- Art. 1178 CCom: valor consignado en póliza de nave se reputa verdadero salvo fraude o cálculo
    de pérdida total constructiva. -/
def valorPolizaNaveVinculanteArt1178
    (consignadoEnPoliza huboFraude paraCalculoPerdidaTotalConstructiva : Bool) : Bool :=
  consignadoEnPoliza && !huboFraude && !paraCalculoPerdidaTotalConstructiva

/-- Art. 1179 CCom: seguro sin valor pactado cubre hasta valor real e indemniza a prorrata salvo
    pacto de primer riesgo. -/
def indemnizacionSeguroSinValorPactadoArt1179
    (montoDano sumaAsegurada valorRealObjeto : Nat) (pactoSinProrrata : Bool) : Nat :=
  let base := Nat.min montoDano valorRealObjeto
  if valorRealObjeto == 0 then 0
  else if pactoSinProrrata || sumaAsegurada ≥ valorRealObjeto then Nat.min base sumaAsegurada
  else (base * sumaAsegurada) / valorRealObjeto

/-- Art. 1180 CCom: tope de suma asegurada en transporte de cosas incluyendo valor esperado sano. -/
def topeSumaAseguradaTransporteArt1180
    (valorOrigenCostosYPrima valorVentaSanaDestino : CentavosUSD) : CentavosUSD :=
  ⟨Nat.max valorOrigenCostosYPrima.valor valorVentaSanaDestino.valor⟩

/-- Art. 1181 CCom: requisitos de certificado sobre mercancías (manifiesto) y seguro de nave por no dueño. -/
def certificadoSeguroValidoArt1181
    (esSeguroMercancias acompanoManifiestoCarga consignoInteresYFechaHora : Bool) : Bool :=
  if esSeguroMercancias then acompanoManifiestoCarga && consignoInteresYFechaHora
  else consignoInteresYFechaHora

/-- Art. 1182 CCom: incorporación de formularios por mención e interpretación de duda a favor del asegurado. -/
def clausulaFormularioIncorporadaArt1182 (mencionEnPoliza : Bool) : Bool :=
  mencionEnPoliza

def interpretarDudaAFavorAseguradoArt1182 (existeDudaInterpretativa : Bool) : Bool :=
  existeDudaInterpretativa

/-- Art. 1183 CCom: deber de declaración completa y verdadera de riesgos conocidos antes del contrato. -/
def declaracionRiesgosValidaArt1183
    (completaYVerdadera ocultoCircunstanciaCursoOrdinario : Bool) : Bool :=
  completaYVerdadera && !ocultoCircunstanciaCursoOrdinario

/-- Art. 1184 CCom: cuatro requisitos probatorios para obtener indemnización del siniestro. -/
def justificacionSiniestroCompletaArt1184
    (acontecimientoYOrigenPresunto embarqueSiAplica contratoSeguro perdidaODeterioro : Bool) : Bool :=
  acontecimientoYOrigenPresunto && embarqueSiAplica && contratoSeguro && perdidaODeterioro

/-- Art. 1185 CCom: procedencia de acción de avería o acción de abandono según autorización legal/contractual. -/
def accionSiniestroProcedenteArt1185
    (accion : AccionSiniestroMaritimoArt1185) (autorizadoAbandonoPorLeyOContrato : Bool) : Bool :=
  match accion with
  | .accionAveria => true
  | .accionAbandono => autorizadoAbandonoPorLeyOContrato

/-- Art. 1186 CCom: acumulación conjunta de abandono y avería si esta última es subsidiaria. -/
def acumulacionAbandonoYAveriaValidaArt1186 (averiaInterpuestaSubsidiariamente : Bool) : Bool :=
  averiaInterpuestaSubsidiariamente

/-- Art. 1187 CCom: indemnización de gastos de evitación hasta el límite del valor de daños evitados. -/
def gastosEvitacionIndemnizablesArt1187
    (gastoIncurrido valorDanosEvitados : CentavosUSD) (danoEvitadoCubiertoPorPoliza : Bool) :
    CentavosUSD :=
  if danoEvitadoCubiertoPorPoliza then ⟨Nat.min gastoIncurrido.valor valorDanosEvitados.valor⟩
  else ⟨0⟩

/-- Art. 1188 CCom: cobertura de culpa/dolo de capitán o tripulación, excluyendo daño al casco por
    dolo del capitán salvo estipulación expresa. -/
def cubreCulpaODoloTripulacionArt1188
    (esDanoAlCascoPorDoloCapitan estipulacionExpresa : Bool) : Bool :=
  if esDanoAlCascoPorDoloCapitan then estipulacionExpresa else true

/-- Art. 1189 CCom: exclusión de pérdidas por demora salvo estipulación expresa. -/
def cubrePerdidaPorDemoraArt1189 (estipulacionExpresaDemora : Bool) : Bool :=
  estipulacionExpresaDemora

/-- Art. 1190 CCom: exclusión por defecto de filtración ordinaria, rotura normal y vicio propio. -/
def cubreVicioPropioOFiltracionArt1190 (pactoEnContrario : Bool) : Bool :=
  pactoEnContrario

/-- Art. 1191 CCom: concurrencia de causas cubiertas y no cubiertas. -/
def aseguradorRespondeCausasMultiplesArt1191
    (causaPrincipalCubierta causasSimultaneasOIndeterminadasConRiesgoCubierto : Bool) : Bool :=
  causaPrincipalCubierta || causasSimultaneasOIndeterminadasConRiesgoCubierto

/-- Art. 1192 CCom: carga de la prueba en el asegurador cuando invoca riesgo excluido. -/
def cargaPruebaExcepcionPolizaArt1192 (esAsegurador proboRiesgoNoComprendido : Bool) : Bool :=
  esAsegurador && proboRiesgoNoComprendido

/-- Art. 1193 CCom: clasificación residual de toda pérdida no total como pérdida parcial. -/
def clasificarPerdidaArt1193 (esPerdidaTotal : Bool) : TipoPerdidaSeguroArt1193 :=
  if esPerdidaTotal then .perdidaTotal else .perdidaParcial

/-- Art. 1194 CCom: pérdida total real o efectiva frente a destrucción, inutilización o privación. -/
def esPerdidaTotalRealArt1194
    (destruidoTotalmente perdidaDefinitivaAptitud privadoIrremediablemente : Bool) : Bool :=
  destruidoTotalmente || perdidaDefinitivaAptitud || privadoIrremediablemente

/-- Art. 1195 CCom: presunción de pérdida total efectiva por falta de noticias tras plazo estipulado. -/
def presuncionPerdidaPorFaltaNoticiasArt1195
    (transcurrioPlazoRazonableEstipulado sinNoticiasNave : Bool) : Bool :=
  transcurrioPlazoRazonableEstipulado && sinNoticiasNave

/-- Art. 1196 CCom: pérdida total constructiva cuando costo de rescate, reparación o reexpedición
    excede el valor de la nave o mercancías recuperadas/reparadas/en destino. -/
def esPerdidaTotalConstructivaArt1196
    (costoRescateOReparacionOReexpedicion valorResultante : CentavosUSD)
    (perdidaEfectivaInevitable : Bool) : Bool :=
  perdidaEfectivaInevitable ||
  decide (costoRescateOReparacionOReexpedicion.valor > valorResultante.valor)

/-- Art. 1197 CCom: seguro contra pérdida total cubre tanto constructiva como real salvo pacto. -/
def cubrePerdidaTotalConstructivaYRealArt1197 (estipulacionEnContrario : Bool) : Bool :=
  !estipulacionEnContrario

/-- Art. 1198 CCom: límite por valor asegurado y absorción de daño parcial no reparado por pérdida total. -/
def indemnizacionMaximaConsecutivaArt1198
    (valorAsegurado danoParcialNoReparado : CentavosUSD) (siguioPerdidaTotal : Bool) : CentavosUSD :=
  if siguioPerdidaTotal then valorAsegurado
  else ⟨Nat.min valorAsegurado.valor danoParcialNoReparado.valor⟩

/-- Art. 1199 CCom: requisito de aviso de abandono para reclamar pérdida total. -/
def puedeReclamarPerdidaTotalArt1199 (comunicoIntencionAbandono : Bool) : Bool :=
  comunicoIntencionAbandono

/-- Art. 1200 CCom: plazo de `3` meses desde conocimiento efectivo para avisar por escrito abandono
    incondicional en pérdida total constructiva. -/
def plazoAvisoAbandonoMesesArt1200 : Meses := ⟨3⟩

def avisoAbandonoEnPlazoArt1200
    (porEscritoEIncondicional : Bool) (mesesDesdeConocimientoEfectivo : Meses) : Bool :=
  porEscritoEIncondicional &&
  decide (mesesDesdeConocimientoEfectivo.valor ≤ plazoAvisoAbandonoMesesArt1200.valor)

/-- Art. 1201 CCom: exención de aviso de abandono cuando el accidente imposibilita medidas de rescate. -/
def exentoAvisoAbandonoArt1201 (imposibilitaMedidasRescateOMitigacion : Bool) : Bool :=
  imposibilitaMedidasRescateOMitigacion

/-- Art. 1202 CCom: interrupción de la prescripción mediante aviso de abandono. -/
def interrumpePrescripcionPorAbandonoArt1202 (avisoAbandonoEmitido : Bool) : Bool :=
  avisoAbandonoEmitido

/-- Art. 1203 CCom: aceptación expresa o tácita del abandono con retroactividad al aviso/demanda. -/
def efectoAceptacionAbandonoArt1203
    (aceptacionExpresa aceptacionTacita : Bool) : Bool :=
  aceptacionExpresa || aceptacionTacita

/-- Art. 1204 CCom: irrevocabilidad de la aceptación del abandono y reconocimiento del monto total. -/
def abandonoAceptadoEsIrrevocableArt1204 (abandonoAceptado : Bool) : Bool :=
  abandonoAceptado

/-- Art. 1205 CCom: transferencia legal de derechos y obligaciones tras aceptación o sentencia firme. -/
def transfierePropiedadPorAbandonoArt1205
    (abandonoAceptadoOSentenciaFirme rechazoPropiedadAntesAceptacion : Bool) : Bool :=
  abandonoAceptadoOSentenciaFirme && !rechazoPropiedadAntesAceptacion

/-- Art. 1206 CCom: afectación privilegiada de la cosa abandonada salvo créditos sobre la nave. -/
def prelacionPrivilegioAbandonoArt1206 (esCreditoPrivilegiadoSobreNave : Bool) : Bool :=
  !esCreditoPrivilegiadoSobreNave

/-- Art. 1207 CCom: reembolso en seguro de responsabilidad exige pago previo al tercero, aviso y defensa. -/
def reembolsoSeguroResponsabilidadProcedeArt1207
    (pagoIndemnizacionATercero pusoEnConocimientoAsegurador adoptoMedidasDefensa : Bool) : Bool :=
  pagoIndemnizacionATercero && pusoEnConocimientoAsegurador && adoptoMedidasDefensa

/-- Art. 1208 CCom: acción directa por garantía y subsidiariedad frente a póliza del casco en abordaje. -/
def procedeAccionDirectaTerceroArt1208
    (garantiaOtorgadaAFavorTercero constituyoFondoLimitacion : Bool) : Bool :=
  garantiaOtorgadaAFavorTercero && !constituyoFondoLimitacion

/-- Art. 1209 CCom: límite de cobertura por evento en seguro de responsabilidad. -/
def limitePorEventoResponsabilidadArt1209
    (montoEvento sumaCubiertaPorAsegurador : CentavosUSD) : CentavosUSD :=
  ⟨Nat.min montoEvento.valor sumaCubiertaPorAsegurador.valor⟩

-- ============================================================================
-- 3. Reglas ejecutables puras (Prescripción Marítima, Arts. 1210–1215)
-- ============================================================================

/-- Art. 1210 CCom: prescripción de `1` año para cobro de pasaje, flete y accesorios. -/
def plazoPrescripcionPasajeYFleteAniosArt1210 : Anios := ⟨1⟩

def accionPasajeYFleteVigenteArt1210 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ plazoPrescripcionPasajeYFleteAniosArt1210.valor)

/-- Art. 1211 CCom: prescripción de `6` meses para solicitar declaración de avería gruesa. -/
def plazoPrescripcionDeclaracionAveriaMesesArt1211 : Meses := ⟨6⟩

def accionDeclaracionAveriaVigenteArt1211 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ plazoPrescripcionDeclaracionAveriaMesesArt1211.valor)

/-- Art. 1212 CCom: prescripción de `1` año para cobro de contribución y reclamos bajo conocimiento. -/
def plazoPrescripcionContribucionYConocimientoAniosArt1212 : Anios := ⟨1⟩

def accionContribucionOViaMarVigenteArt1212 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ plazoPrescripcionContribucionYConocimientoAniosArt1212.valor)

/-- Art. 1213 CCom: prescripción residual de `2` años para acciones del capítulo sin plazo especial. -/
def plazoPrescripcionGeneralMaritimaAniosArt1213 : Anios := ⟨2⟩

def accionGeneralMaritimaVigenteArt1213 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ plazoPrescripcionGeneralMaritimaAniosArt1213.valor)

/-- Art. 1214 CCom: reglas especiales de cómputo: `12` meses en repetición marítima y resolución de
    pasaje, `2` años en pasaje (tope `3` años desde desembarco por muerte) y `3` años en abordaje
    sin recalar en Ecuador. -/
def plazoRepeticionMaritimaMesesArt1214 : Meses := ⟨12⟩
def plazoPrescripcionPasajeAniosArt1214 : Anios := ⟨2⟩
def topeMuertePosteriorDesembarcoAniosArt1214 : Anios := ⟨3⟩
def plazoResolucionPasajeMesesArt1214 : Meses := ⟨12⟩
def plazoAbordajeSinRecalarAniosArt1214 : Anios := ⟨3⟩

def accionPrescripcionEspecialVigenteArt1214
    (tipo : TipoAccionPrescripcionEspecialArt1214) (valorTiempo : Nat) : Bool :=
  match tipo with
  | .repeticionTransporteMaritimo => decide (valorTiempo ≤ plazoRepeticionMaritimaMesesArt1214.valor)
  | .pasajeLesionesOEquipaje => decide (valorTiempo ≤ plazoPrescripcionPasajeAniosArt1214.valor)
  | .pasajeMuertePosteriorDesembarco => decide (valorTiempo ≤ topeMuertePosteriorDesembarcoAniosArt1214.valor)
  | .resolucionContratoPasaje => decide (valorTiempo ≤ plazoResolucionPasajeMesesArt1214.valor)
  | .abordajeSinRecalarEnEcuador => decide (valorTiempo ≤ plazoAbordajeSinRecalarAniosArt1214.valor)

/-- Art. 1215 CCom: suspensión sucesiva del plazo de prescripción por declaración escrita. -/
def prescripcionSuspendidaPorDeclaracionArt1215
    (declaracionEscritaFavorecido : Bool) : Bool :=
  declaracionEscritaFavorecido

-- ============================================================================
-- 4. Reglas ejecutables puras (Transporte Aéreo y Arrendamiento, Arts. 1216–1261)
-- ============================================================================

/-- Art. 1216 CCom: definición de contrato de transporte aéreo por precio, alquiler o flete. -/
def esContratoTransporteAereoArt1216
    (conduccionPorViaAerea porPrecioAlquilerOFlete : Bool) : Bool :=
  conduccionPorViaAerea && porPrecioAlquilerOFlete

/-- Art. 1217 CCom: consideración como contrato único del transporte aéreo sucesivo pactado. -/
def transporteSucesivoEsContratoUnicoArt1217 (convenidoPorPartes : Bool) : Bool :=
  convenidoPorPartes

/-- Art. 1218 CCom: definición de empresa de transporte aéreo con concesión o permiso vigente. -/
def esEmpresaTransporteAereoArt1218
    (esPersonaJuridica tieneConcesionOPermisoAutoridad : Bool) : Bool :=
  esPersonaJuridica && tieneConcesionOPermisoAutoridad

/-- Art. 1219 CCom: reputación de transportador con independencia de propiedad sobre la aeronave. -/
def reputadoTransportadorAereoArt1219 (cumpleArt1218 _esPropietarioAeronave : Bool) : Bool :=
  cumpleArt1218

/-- Art. 1220 CCom: determinación del último porteador en transporte aéreo sucesivo. -/
def esUltimoPorteadorAereoArt1220
    (realizaEtapaFinalConsignada terminoEfectivamenteEnSuEtapa : Bool) : Bool :=
  realizaEtapaFinalConsignada || terminoEfectivamenteEnSuEtapa

/-- Art. 1221 CCom: propietario de aeronave según matrícula en el registro aeronáutico nacional. -/
def esPropietarioAeronaveArt1221 (matriculadaASuNombreEnRegistroNacional : Bool) : Bool :=
  matriculadaASuNombreEnRegistroNacional

/-- Art. 1222 CCom: transporte aéreo interno aunque realice aterrizaje fortuito extranjero. -/
def esTransporteAereoInternoArt1222
    (partidaEnEcuador destinoEnEcuador _aterrizajeFortuitoExtranjero : Bool) : Bool :=
  partidaEnEcuador && destinoEnEcuador

/-- Art. 1223 CCom: criterios de calificación del transporte aéreo internacional. -/
def esTransporteAereoInternacionalArt1223
    (dosEstadosDistintos escalaExtranjeraPrevista matriculaOtroEstado : Bool) : Bool :=
  dosEstadosDistintos || escalaExtranjeraPrevista || matriculaOtroEstado

/-- Art. 1224 CCom: prohibición de embarcar pasajeros internacionales sin visas o autorización. -/
def puedeEmbarcarPasajeroInternacionalArt1224
    (autorizadoDesembarcarDestino tieneVisaTransitoSiExigida : Bool) : Bool :=
  autorizadoDesembarcarDestino && tieneVisaTransitoSiExigida

/-- Art. 1225 CCom: jerarquía normativa del transporte aéreo internacional e interno. -/
def jerarquiaTransporteAereoArt1225
    (esInternacional hayNormaAndinaOTratado hayLeyAeronauticaEspecial hayNormaCCom : Bool) :
    FuenteTransporteAereoArt1225 :=
  if esInternacional && hayNormaAndinaOTratado then .normasAndinasOTratados
  else if hayLeyAeronauticaEspecial then .leyesEspecialesAeronauticas
  else if hayNormaCCom then .codigoComercioYReglamentos
  else .supletorioMaritimoOTerrestre

/-- Art. 1226 CCom: requisitos mínimos del boleto de pasaje aéreo físico o electrónico. -/
def boletoAereoCompletoArt1226 (b : BoletoPasajeAereoArt1226) : Bool :=
  b.numeroOrdenLugarYFecha &&
  b.datosTransportadorYPasajero &&
  b.partidaEscalasYDestino &&
  b.tarifaYTasas &&
  b.fechaYHoraInicio &&
  b.pesoOPiezasEquipaje

/-- Art. 1227 CCom: suficiencia probatoria del boleto de pasaje físico o electrónico. -/
def boletoEsPruebaSuficienteArt1227 (boletoEmitidoFisicoOElectronico : Bool) : Bool :=
  boletoEmitidoFisicoOElectronico

/-- Art. 1228 CCom: pérdida de exclusión o limitación si se acepta pasajero sin contrato o boleto. -/
def transportadorConservaLimitacionSinBoletoArt1228
    (contratoExpresoYBoletoDeterminable : Bool) : Bool :=
  contratoExpresoYBoletoDeterminable

/-- Art. 1229 CCom: suspensión/interrupción por caso fortuito/fuerza mayor o meteorología. -/
def obligaReencaminarYHospedarCasoFortuitoArt1229
    (viajeYaIniciado optoPorReembolsoProporcional : Bool) : Bool :=
  viajeYaIniciado && !optoPorReembolsoProporcional

/-- Art. 1230 CCom: devolución del precio e indemnizaciones por no realización imputable al transportador. -/
def derechoDevolucionPorNoViajeArt1230 (viajeNoRealizado : Bool) : Bool :=
  viajeNoRealizado

/-- Art. 1231 CCom: facultad de exclusión de pasajero por enfermedad o peligro/perturbación reglamentaria. -/
def puedeExcluirPasajeroAereoArt1231
    (enfermedadOCausalReglamentaria peligroOPerturbacion : Bool) : Bool :=
  enfermedadOCausalReglamentaria && peligroOPerturbacion

/-- Art. 1232 CCom: deber de manutención/alojamiento y opciones en interrupción imputable al transportador. -/
def opcionInterrupcionValidaArt1232
    (manutencionYAlojamientoCubiertos : Bool) (_op : OpcionInterrupcionImputableArt1232) : Bool :=
  manutencionYAlojamientoCubiertos

/-- Art. 1233 CCom: transporte de equipaje incluido dentro de límites de peso y volumen pactados. -/
def equipajeIncluidoEnBoletoArt1233 (dentroLimitesPesoYVolumen : Bool) : Bool :=
  dentroLimitesPesoYVolumen

/-- Art. 1234 CCom: responsabilidad limitada al equipaje entregado para custodia. -/
def responsableEquipajeAereoArt1234 (entregadoParaCustodia : Bool) : Bool :=
  entregadoParaCustodia

/-- Art. 1235 CCom: expedición de talón de equipaje en `2` ejemplares, excluyendo objetos personales. -/
def ejemplaresTalonEquipajeArt1235 : Nat := 2

def talonEquipajeEmitidoCorrectamenteArt1235
    (ejemplaresEmitidos : Nat) (excluyeObjetosPersonalesEnCustodiaPasajero : Bool) : Bool :=
  decide (ejemplaresEmitidos == ejemplaresTalonEquipajeArt1235) &&
  excluyeObjetosPersonalesEnCustodiaPasajero

/-- Art. 1236 CCom: cinco requisitos obligatorios del talón de equipaje. -/
def talonEquipajeCompletoArt1236 (t : TalonEquipajeArt1236) : Bool :=
  t.numeroBoletoPasaje &&
  t.lugarYFechaPartidaDestino &&
  t.pesoYCantidadBultos &&
  t.valorDeclaradoSiHubo &&
  t.indicacionEntregaContraTalon

/-- Art. 1237 CCom: recepción sin protesta extingue reclamo salvo convenios internacionales. -/
def recepcionSinProtestaExtingueReclamoArt1237
    (recibidoSinProtesta amparadoPorConvenioInternacional : Bool) : Bool :=
  recibidoSinProtesta && !amparadoPorConvenioInternacional

/-- Art. 1238 CCom: pérdida de limitación de responsabilidad por aceptar equipaje sin talón completo. -/
def transportadorLimitaSinTalonArt1238 (talonExpedidoConEspecificaciones : Bool) : Bool :=
  talonExpedidoConEspecificaciones

/-- Art. 1239 CCom: perfeccionamiento por entrega de cosas y expedición de carta de porte en `3` ejemplares. -/
def ejemplaresCartaPorteAereaArt1239 : Nat := 3

def cartaPorteEmitidaValidaArt1239
    (mercanciaEntregada ejemplaresEmitidos : Nat) : Bool :=
  mercanciaEntregada == 1 && decide (ejemplaresEmitidos == ejemplaresCartaPorteAereaArt1239)

/-- Art. 1240 CCom: diez especificaciones mínimas de la carta de porte aéreo. -/
def cartaPorteAereaCompletaArt1240 (c : CartaPorteAereaArt1240) : Bool :=
  c.lugarYFechaEmision &&
  c.puntosPartidaYDestino &&
  c.datosRemitenteTransportadorDestinatario &&
  c.embalajeMarcasYNumeracion &&
  c.pesoVolumenDimensiones &&
  c.estadoAparenteMercanciaYEmbalaje &&
  c.precioYPago &&
  c.valorDeclaradoSiHubo &&
  c.documentosAdjuntos &&
  c.plazoIniciacionYRutaSiConvenido

/-- Art. 1241 CCom: pérdida de exclusiones/limitaciones si faltan indicaciones en carta de porte. -/
def conservaLimitacionSinIndicacionesCartaArt1241 (contieneIndicacionesArt1240 : Bool) : Bool :=
  contieneIndicacionesArt1240

/-- Art. 1242 CCom: responsabilidad indemnizatoria del remitente por declaraciones inexactas. -/
def remitenteRespondeInexactitudArt1242 (declaracionInexactaOIncompleta : Bool) : Bool :=
  declaracionInexactaOIncompleta

/-- Art. 1243 CCom: entrega contra carta de porte (o garantía si extraviada) tras requisitos aduaneros. -/
def entregaMercanciaAereaProcedeArt1243
    (requisitosAduanerosYSanitariosCumplidos presentoCartaPorte garantizoSiExtravio : Bool) : Bool :=
  requisitosAduanerosYSanitariosCumplidos && (presentoCartaPorte || garantizoSiExtravio)

/-- Art. 1244 CCom: modalidades válidas de emisión de la carta de porte aéreo. -/
def modalidadCartaPorteValidaArt1244 (m : ModalidadCartaPorteArt1244) : Bool :=
  match m with
  | .alPortador => true
  | .aLaOrden => true
  | .nominativa => true

/-- Art. 1245 CCom: obligación de reencaminar carga por otra empresa ante caso fortuito/fuerza mayor. -/
def obligadoReencaminarCargaFuerzaMayorArt1245
    (imposibleSeguirItinerarioPorFuerzaMayor : Bool) : Bool :=
  imposibleSeguirItinerarioPorFuerzaMayor

/-- Art. 1246 CCom: exención por retraso o reducción de carga comercial por fuerza mayor o clima. -/
def exentoResponsabilidadCargaMeteorologiaArt1246
    (casoFortuitoFuerzaMayorORazonMeteorologicaComprobada : Bool) : Bool :=
  casoFortuitoFuerzaMayorORazonMeteorologicaComprobada

/-- Art. 1247 CCom: presunción de pérdida tras vencer plazo fijado por autoridad aeronáutica. -/
def mercanciaConsideradaPerdidaArt1247
    (entregadaADestinatario vencioPlazoAutoridadAeronautica : Bool) : Bool :=
  !entregadaADestinatario && vencioPlazoAutoridadAeronautica

/-- Art. 1248 CCom: responsabilidad por custodia y echazón necesaria salvo naturaleza/vicio propio. -/
def responsableCustodiaCargaAereaArt1248
    (causaExclusivaVicioONaturalezaPropia : Bool) : Bool :=
  !causaExclusivaVicioONaturalezaPropia

/-- Art. 1249 CCom: depósito remunerado por `1` mes ante imposibilidad de entrega (reducible si
    perecedera) y subasta pública previo aviso al expedidor. -/
def plazoDepositoRemuneradoMesesArt1249 : Meses := ⟨1⟩

def puedeSubastarCargaNoEntregadaArt1249
    (imposibleEntregaYComunicoExpedidor esPerecedera : Bool) (mesesDeposito : Meses) : Bool :=
  imposibleEntregaYComunicoExpedidor &&
  (esPerecedera || decide (mesesDeposito.valor ≥ plazoDepositoRemuneradoMesesArt1249.valor))

/-- Art. 1250 CCom: solidaridad de empresas en transporte aéreo combinado. -/
def responsabilidadSolidariaCombinadoArt1250 (transporteAereoCombinado : Bool) : Bool :=
  transporteAereoCombinado

/-- Art. 1251 CCom: formalización de reclamo dentro de `8` días tras protesta o extinción de acción. -/
def plazoFormalizacionReclamoDiasArt1251 : Dias := ⟨8⟩

def reclamoCargaEnPlazoArt1251
    (constoProtestaEnTalon : Bool) (diasDesdeRecepcion : Dias) : Bool :=
  constoProtestaEnTalon && decide (diasDesdeRecepcion.valor ≤ plazoFormalizacionReclamoDiasArt1251.valor)

/-- Art. 1252 CCom: derecho de disposición del remitente asumiendo gastos ocasionados. -/
def puedeDisponerCargaAereaArt1252
    (contratoSuscrito remitenteAsumeGastos : Bool) : Bool :=
  contratoSuscrito && remitenteAsumeGastos

/-- Art. 1253 CCom: exclusión de cosas o mercancías que constituyan peligro evidente aeronáutico. -/
def puedeExcluirCargaPeligrosaArt1253
    (malEstadoOAcondicionamientoDeficienteOGrave peligroEvidenteAeronavegacion : Bool) : Bool :=
  malEstadoOAcondicionamientoDeficienteOGrave && peligroEvidenteAeronavegacion

/-- Art. 1254 CCom: definición de contrato de arrendamiento de aeronaves. -/
def esArrendamientoAeronaveArt1254
    (transfiereUsoYGoceAeronave precioCierto destinoActividadAeronautica : Bool) : Bool :=
  transfiereUsoYGoceAeronave && precioCierto && destinoActividadAeronautica

/-- Art. 1255 CCom: distinción entre leasing financiero (con opción de compra) y operativo (sin opción). -/
def incluyeOpcionCompraArt1255 (clase : ClaseArrendamientoAeronaveArt1255) : Bool :=
  match clase with
  | .leasingFinanciero => true
  | .leasingOperativo => false

/-- Art. 1256 CCom: modalidades Dry Lease (control operacional en arrendatario) y Wet Lease
    (referido como Weet Lease en el texto legal; control operacional en arrendador). -/
def controlOperacionalEnArrendatarioArt1256
    (modalidad : ModalidadArrendamientoAeronaveArt1256) : Bool :=
  match modalidad with
  | .dryLease => true
  | .wetLease => false

/-- Art. 1257 CCom: legitimación para dar aeronaves en arrendamiento salvo restricción contractual. -/
def puedeArrendarAeronaveArt1257
    (propietarioUsufructuarioOTituloLegitimo restriccionContractual : Bool) : Bool :=
  propietarioUsufructuarioOTituloLegitimo && !restriccionContractual

/-- Art. 1258 CCom: obligaciones del arrendador de entregar y mantener aeronave salvo pacto/culpa. -/
def cumpleObligacionesArrendadorArt1258
    (entregoEnTiempoLugarConDocumentos mantuvoEnUsoNormalOPactoOCulpaArrendatario : Bool) : Bool :=
  entregoEnTiempoLugarConDocumentos && mantuvoEnUsoNormalOPactoOCulpaArrendatario

/-- Art. 1259 CCom: obligaciones del arrendatario (diligencia/uso exclusivo, canon y devolución). -/
def cumpleObligacionesArrendatarioArt1259
    (cuidoYUsoExclusivo pagoCanonEnPlazo devolvioEnEstadoSalvoUsoTiempoOFuerzaMayor : Bool) : Bool :=
  cuidoYUsoExclusivo && pagoCanonEnPlazo && devolvioEnEstadoSalvoUsoTiempoOFuerzaMayor

/-- Art. 1260 CCom: prohibición de cesión o subarriendo sin consentimiento expreso y prohibición
    absoluta de cesión o subarriendo parcial. -/
def cesionOSubarriendoAeronaveValidoArt1260
    (consentimientoExpresoArrendador esParcial : Bool) : Bool :=
  consentimientoExpresoArrendador && !esParcial

/-- Art. 1261 CCom: transferencia de la condición de explotador del arrendador al arrendatario. -/
def transfiereCondicionExplotadorArt1261 (arrendamientoAeronaveVigente : Bool) : Bool :=
  arrendamientoAeronaveVigente

-- ============================================================================
-- 5. Clasificación 100 % exhaustiva del Bloque12 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-1157", categoria := .regla_determinista, resumen := "Reparto entre rescatadores y ley aplicable al reparto interno según pabellón o contrato.", funcionesAsociadas := ["LeyRepartoInternoRescateArt1157", "leyRepartoInternoArt1157"] }
  , { unidadId := "art-1158", categoria := .regla_mixta, resumen := "Exención de pago por personas rescatadas y derecho a parte equitativa para salvador de vidas.", funcionesAsociadas := ["personaRescatadaDebeRemuneracionArt1158", "salvadorVidasTieneDerechoParteArt1158"] }
  , { unidadId := "art-1159", categoria := .regla_derrotable, resumen := "Inexistencia de obligación de pago salvo servicios que excedan razonablemente contrato previo.", funcionesAsociadas := ["procedePagoExcedenteContratoArt1159"] }
  , { unidadId := "art-1160", categoria := .regla_derrotable, resumen := "Privación total o parcial del pago al rescatador por culpa, negligencia, fraude o ilícito.", funcionesAsociadas := ["privacionPagoRescatadorArt1160"] }
  , { unidadId := "art-1161", categoria := .regla_determinista, resumen := "Exclusión de pago por servicios prestados contra prohibición expresa y razonable.", funcionesAsociadas := ["generaPagoPeseProhibicionArt1161"] }
  , { unidadId := "art-1162", categoria := .regla_derrotable, resumen := "Privilegio marítimo del salvador y cese del derecho de retención ante fianza suficiente.", funcionesAsociadas := ["puedeEjercerRetencionSalvadorArt1162"] }
  , { unidadId := "art-1163", categoria := .regla_determinista, resumen := "Obligación de todo responsable de constituir fianza suficiente a petición del rescatador.", funcionesAsociadas := ["obligadoConstituirFianzaArt1163"] }
  , { unidadId := "art-1164", categoria := .regla_determinista, resumen := "Deber de fianza por carga y prohibición de retirar bienes del primer puerto sin fianza o venia.", funcionesAsociadas := ["autorizadoRetirarBienesSalvadosArt1164"] }
  , { unidadId := "art-1165", categoria := .regla_determinista, resumen := "Pago provisional judicial a cuenta del rescatador y reducción proporcional de fianza.", funcionesAsociadas := ["fianzaReducidaTrasPagoProvisionalArt1165"] }
  , { unidadId := "art-1166", categoria := .regla_determinista, resumen := "Cinco foros ordinarios electivos para el demandante en litigios de salvamento.", funcionesAsociadas := ["ForoSalvamentoArt1166", "foroCompetenteSalvamentoArt1166"] }
  , { unidadId := "art-1167", categoria := .regla_determinista, resumen := "Competencia de los foros del Art. 1166 para designar árbitro en arbitraje de salvamento.", funcionesAsociadas := ["tribunalDesignaArbitroSalvamentoArt1167"] }
  , { unidadId := "art-1168", categoria := .regla_determinista, resumen := "Aplicación especial de reglas de seguros marítimos y supletoriedad del Libro VI.", funcionesAsociadas := ["aplicaRegimenSeguroMaritimoArt1168"] }
  , { unidadId := "art-1169", categoria := .regla_derrotable, resumen := "Carácter dispositivo del capítulo de seguros marítimos salvo norma expresamente imperativa.", funcionesAsociadas := ["prevaleceEstipulacionSeguroMaritimoArt1169"] }
  , { unidadId := "art-1170", categoria := .definicion, resumen := "Objetos asegurables en seguros marítimos: naves, mercancías, flete, responsabilidad y ambiente.", funcionesAsociadas := ["ObjetoSeguroMaritimoArt1170", "objetoAsegurableMaritimoArt1170"] }
  , { unidadId := "art-1171", categoria := .definicion, resumen := "Objeto indemnizatorio por pérdida o daño en travesía marítima, fluvial, lacustre o interior.", funcionesAsociadas := ["cubreRiesgoTravesiaMaritimaArt1171"] }
  , { unidadId := "art-1172", categoria := .regla_derrotable, resumen := "Extensión contractual de travesía y riesgos marítimos incluidos por defecto.", funcionesAsociadas := ["RiesgoMaritimoDefectoArt1172", "riesgoCubiertoPorDefectoArt1172"] }
  , { unidadId := "art-1173", categoria := .regla_determinista, resumen := "Facultad de incorporar riesgos en puerto, dique, depósitos o tramos conexos.", funcionesAsociadas := ["riesgoAdicionalPactadoValidoArt1173"] }
  , { unidadId := "art-1174", categoria := .definicion, resumen := "Definición de interés asegurable marítimo por afectación patrimonial o relación legal.", funcionesAsociadas := ["tieneInteresAsegurableMaritimoArt1174"] }
  , { unidadId := "art-1175", categoria := .regla_determinista, resumen := "Carga del asegurado de justificar interés asegurable especialmente al ocurrir el siniestro.", funcionesAsociadas := ["interesAsegurableJustificadoArt1175"] }
  , { unidadId := "art-1176", categoria := .regla_determinista, resumen := "Nulidad del seguro posterior a cesación de riesgos mediando conocimiento previo.", funcionesAsociadas := ["contratoSeguroPosteriorEsValidoArt1176"] }
  , { unidadId := "art-1177", categoria := .regla_determinista, resumen := "Cesibilidad del beneficio del seguro antes o después del siniestro según crédito mercantil.", funcionesAsociadas := ["cesionSeguroValidaArt1177"] }
  , { unidadId := "art-1178", categoria := .regla_derrotable, resumen := "Carácter vinculante del valor consignado en póliza de nave salvo fraude o cálculo constructivo.", funcionesAsociadas := ["valorPolizaNaveVinculanteArt1178"] }
  , { unidadId := "art-1179", categoria := .regla_mixta, resumen := "Indemnización hasta valor verdadero e infraseguro a prorrata salvo pacto en contrario.", funcionesAsociadas := ["indemnizacionSeguroSinValorPactadoArt1179"] }
  , { unidadId := "art-1180", categoria := .regla_determinista, resumen := "Integración de la suma asegurada en transporte de cosas hasta valor sano en destino.", funcionesAsociadas := ["topeSumaAseguradaTransporteArt1180"] }
  , { unidadId := "art-1181", categoria := .regla_determinista, resumen := "Seguro por cuenta de quien corresponda, manifiesto de carga e interés asegurable en nave.", funcionesAsociadas := ["certificadoSeguroValidoArt1181"] }
  , { unidadId := "art-1182", categoria := .regla_mixta, resumen := "Incorporación por mención de formularios e interpretación contra proferentem a favor del asegurado.", funcionesAsociadas := ["clausulaFormularioIncorporadaArt1182", "interpretarDudaAFavorAseguradoArt1182"] }
  , { unidadId := "art-1183", categoria := .regla_determinista, resumen := "Deber precontractual de declaración completa y verdadera y presunción de conocimiento.", funcionesAsociadas := ["declaracionRiesgosValidaArt1183"] }
  , { unidadId := "art-1184", categoria := .regla_determinista, resumen := "Cuatro elementos probatorios exigidos al asegurado para obtener indemnización del siniestro.", funcionesAsociadas := ["justificacionSiniestroCompletaArt1184"] }
  , { unidadId := "art-1185", categoria := .regla_mixta, resumen := "Opción del asegurado entre acción de avería y acción de abandono cuando proceda.", funcionesAsociadas := ["AccionSiniestroMaritimoArt1185", "accionSiniestroProcedenteArt1185"] }
  , { unidadId := "art-1186", categoria := .regla_determinista, resumen := "Acumulación conjunta de acciones de abandono y avería si ésta se deduce subsidiariamente.", funcionesAsociadas := ["acumulacionAbandonoYAveriaValidaArt1186"] }
  , { unidadId := "art-1187", categoria := .regla_determinista, resumen := "Cobertura de avería gruesa y gastos de evitación hasta el límite de daños evitados.", funcionesAsociadas := ["gastosEvitacionIndemnizablesArt1187"] }
  , { unidadId := "art-1188", categoria := .regla_derrotable, resumen := "Responsabilidad por culpa/dolo de tripulación salvo dolo del capitán sobre el casco.", funcionesAsociadas := ["cubreCulpaODoloTripulacionArt1188"] }
  , { unidadId := "art-1189", categoria := .regla_derrotable, resumen := "Exclusión de pérdidas por demora salvo estipulación expresa.", funcionesAsociadas := ["cubrePerdidaPorDemoraArt1189"] }
  , { unidadId := "art-1190", categoria := .regla_derrotable, resumen := "Exclusión de filtración, rotura ordinaria y vicio propio salvo pacto en contrario.", funcionesAsociadas := ["cubreVicioPropioOFiltracionArt1190"] }
  , { unidadId := "art-1191", categoria := .regla_determinista, resumen := "Concurrencia de causas: cobertura por causa principal o simultaneidad con riesgo asegurado.", funcionesAsociadas := ["aseguradorRespondeCausasMultiplesArt1191"] }
  , { unidadId := "art-1192", categoria := .regla_determinista, resumen := "Carga de la prueba del asegurador respecto de exclusiones o riesgos no comprendidos.", funcionesAsociadas := ["cargaPruebaExcepcionPolizaArt1192"] }
  , { unidadId := "art-1193", categoria := .definicion, resumen := "Clasificación de pérdida total y pérdida parcial como categoría residual.", funcionesAsociadas := ["TipoPerdidaSeguroArt1193", "clasificarPerdidaArt1193"] }
  , { unidadId := "art-1194", categoria := .definicion, resumen := "Definición de pérdida total real o efectiva por destrucción, inutilización o privación.", funcionesAsociadas := ["esPerdidaTotalRealArt1194"] }
  , { unidadId := "art-1195", categoria := .regla_determinista, resumen := "Presunción de pérdida total efectiva por falta de noticias vencido plazo estipulado.", funcionesAsociadas := ["presuncionPerdidaPorFaltaNoticiasArt1195"] }
  , { unidadId := "art-1196", categoria := .regla_mixta, resumen := "Criterios de pérdida total constructiva por inevitabilidad o exceso de costo sobre valor.", funcionesAsociadas := ["esPerdidaTotalConstructivaArt1196"] }
  , { unidadId := "art-1197", categoria := .regla_derrotable, resumen := "Cobertura conjunta de pérdida total real y constructiva salvo pacto contrario.", funcionesAsociadas := ["cubrePerdidaTotalConstructivaYRealArt1197"] }
  , { unidadId := "art-1198", categoria := .regla_derrotable, resumen := "Tope de valor asegurado y absorción de daño parcial no reparado por pérdida total posterior.", funcionesAsociadas := ["indemnizacionMaximaConsecutivaArt1198"] }
  , { unidadId := "art-1199", categoria := .regla_determinista, resumen := "Necesidad de comunicar intención de abandono para reclamar pérdida total.", funcionesAsociadas := ["puedeReclamarPerdidaTotalArt1199"] }
  , { unidadId := "art-1200", categoria := .regla_determinista, resumen := "Plazo de 3 meses para comunicar por escrito abandono incondicional en pérdida constructiva.", funcionesAsociadas := ["plazoAvisoAbandonoMesesArt1200", "avisoAbandonoEnPlazoArt1200"] }
  , { unidadId := "art-1201", categoria := .regla_derrotable, resumen := "Dispensa de aviso de abandono cuando el siniestro imposibilita medidas de rescate.", funcionesAsociadas := ["exentoAvisoAbandonoArt1201"] }
  , { unidadId := "art-1202", categoria := .regla_determinista, resumen := "Interrupción de la prescripción de acciones mediante el aviso de abandono.", funcionesAsociadas := ["interrumpePrescripcionPorAbandonoArt1202"] }
  , { unidadId := "art-1203", categoria := .regla_determinista, resumen := "Aceptación expresa o tácita del abandono con retroactividad a recepción o demanda.", funcionesAsociadas := ["efectoAceptacionAbandonoArt1203"] }
  , { unidadId := "art-1204", categoria := .regla_determinista, resumen := "Irrevocabilidad de aceptación del abandono y reconocimiento del monto total asegurado.", funcionesAsociadas := ["abandonoAceptadoEsIrrevocableArt1204"] }
  , { unidadId := "art-1205", categoria := .regla_mixta, resumen := "Transferencia legal tras abandono aceptado o sentencia y facultad previa de rechazo de propiedad.", funcionesAsociadas := ["transfierePropiedadPorAbandonoArt1205"] }
  , { unidadId := "art-1206", categoria := .regla_determinista, resumen := "Afectación privilegiada de cosa abandonada con salvedad de créditos marítimos sobre nave.", funcionesAsociadas := ["prelacionPrivilegioAbandonoArt1206"] }
  , { unidadId := "art-1207", categoria := .regla_determinista, resumen := "Exigencia de pago previo al tercero, aviso y defensa para reembolso en responsabilidad.", funcionesAsociadas := ["reembolsoSeguroResponsabilidadProcedeArt1207"] }
  , { unidadId := "art-1208", categoria := .regla_derrotable, resumen := "Acción directa por garantía otorgada salvo fondo de limitación y subsidiariedad en abordaje.", funcionesAsociadas := ["procedeAccionDirectaTerceroArt1208"] }
  , { unidadId := "art-1209", categoria := .regla_determinista, resumen := "Límite por evento de la suma cubierta en seguros de responsabilidad.", funcionesAsociadas := ["limitePorEventoResponsabilidadArt1209"] }
  , { unidadId := "art-1210", categoria := .regla_determinista, resumen := "Prescripción anual para acciones de cobro de pasaje, flete y accesorios.", funcionesAsociadas := ["plazoPrescripcionPasajeYFleteAniosArt1210", "accionPasajeYFleteVigenteArt1210"] }
  , { unidadId := "art-1211", categoria := .regla_determinista, resumen := "Prescripción de 6 meses para acción de declaración de avería gruesa o común.", funcionesAsociadas := ["plazoPrescripcionDeclaracionAveriaMesesArt1211", "accionDeclaracionAveriaVigenteArt1211"] }
  , { unidadId := "art-1212", categoria := .regla_determinista, resumen := "Prescripción de 1 año para cobro de contribución de avería gruesa y reclamos bajo conocimiento.", funcionesAsociadas := ["plazoPrescripcionContribucionYConocimientoAniosArt1212", "accionContribucionOViaMarVigenteArt1212"] }
  , { unidadId := "art-1213", categoria := .regla_determinista, resumen := "Prescripción residual de 2 años para las demás acciones marítimas sin plazo especial.", funcionesAsociadas := ["plazoPrescripcionGeneralMaritimaAniosArt1213", "accionGeneralMaritimaVigenteArt1213"] }
  , { unidadId := "art-1214", categoria := .regla_mixta, resumen := "Reglas especiales de cómputo y plazos de 12 meses, 2 años y 3 años en acciones marítimas.", funcionesAsociadas := ["TipoAccionPrescripcionEspecialArt1214", "plazoRepeticionMaritimaMesesArt1214", "plazoPrescripcionPasajeAniosArt1214", "topeMuertePosteriorDesembarcoAniosArt1214", "plazoResolucionPasajeMesesArt1214", "plazoAbordajeSinRecalarAniosArt1214", "accionPrescripcionEspecialVigenteArt1214"] }
  , { unidadId := "art-1215", categoria := .regla_determinista, resumen := "Suspensión sucesiva del plazo de prescripción mediante declaración escrita del favorecido.", funcionesAsociadas := ["prescripcionSuspendidaPorDeclaracionArt1215"] }
  , { unidadId := "art-1216", categoria := .definicion, resumen := "Definición de contrato de transporte aéreo por precio, alquiler o flete.", funcionesAsociadas := ["esContratoTransporteAereoArt1216"] }
  , { unidadId := "art-1217", categoria := .regla_determinista, resumen := "Unidad contractual del transporte aéreo sucesivo cuando así lo convienen las partes.", funcionesAsociadas := ["transporteSucesivoEsContratoUnicoArt1217"] }
  , { unidadId := "art-1218", categoria := .definicion, resumen := "Definición de empresa de transporte aéreo autorizada mediante concesión o permiso.", funcionesAsociadas := ["esEmpresaTransporteAereoArt1218"] }
  , { unidadId := "art-1219", categoria := .regla_determinista, resumen := "Reputación de transportador a toda empresa autorizada con independencia de propiedad.", funcionesAsociadas := ["reputadoTransportadorAereoArt1219"] }
  , { unidadId := "art-1220", categoria := .definicion, resumen := "Identificación del último porteador en transporte aéreo sucesivo o interrumpido.", funcionesAsociadas := ["esUltimoPorteadorAereoArt1220"] }
  , { unidadId := "art-1221", categoria := .definicion, resumen := "Calidad de propietario de aeronave según matrícula en registro aeronáutico nacional.", funcionesAsociadas := ["esPropietarioAeronaveArt1221"] }
  , { unidadId := "art-1222", categoria := .definicion, resumen := "Calificación de transporte aéreo interno pese a aterrizaje fortuito extranjero.", funcionesAsociadas := ["esTransporteAereoInternoArt1222"] }
  , { unidadId := "art-1223", categoria := .definicion, resumen := "Supuestos que califican al transporte aéreo como internacional.", funcionesAsociadas := ["esTransporteAereoInternacionalArt1223"] }
  , { unidadId := "art-1224", categoria := .regla_determinista, resumen := "Prohibición de embarcar pasajeros internacionales sin autorización de desembarco o visas.", funcionesAsociadas := ["puedeEmbarcarPasajeroInternacionalArt1224"] }
  , { unidadId := "art-1225", categoria := .regla_mixta, resumen := "Prelación de fuentes aplicables al transporte aéreo internacional e interno.", funcionesAsociadas := ["FuenteTransporteAereoArt1225", "jerarquiaTransporteAereoArt1225"] }
  , { unidadId := "art-1226", categoria := .regla_determinista, resumen := "Obligación de expedir boleto de pasaje aéreo y seis menciones mínimas.", funcionesAsociadas := ["BoletoPasajeAereoArt1226", "boletoAereoCompletoArt1226"] }
  , { unidadId := "art-1227", categoria := .regla_determinista, resumen := "Obligación de documento probatorio y suficiencia probatoria del boleto físico o electrónico.", funcionesAsociadas := ["boletoEsPruebaSuficienteArt1227"] }
  , { unidadId := "art-1228", categoria := .regla_determinista, resumen := "Pérdida de exclusión y limitación si el transportador acepta pasajero sin contrato o boleto.", funcionesAsociadas := ["transportadorConservaLimitacionSinBoletoArt1228"] }
  , { unidadId := "art-1229", categoria := .regla_mixta, resumen := "Efectos de suspensión e interrupción por caso fortuito, fuerza mayor o clima.", funcionesAsociadas := ["obligaReencaminarYHospedarCasoFortuitoArt1229"] }
  , { unidadId := "art-1230", categoria := .regla_determinista, resumen := "Derecho de devolución del precio e indemnización por no realización del viaje.", funcionesAsociadas := ["derechoDevolucionPorNoViajeArt1230"] }
  , { unidadId := "art-1231", categoria := .regla_determinista, resumen := "Facultad de excluir pasajero por enfermedad o peligro/perturbación reglamentaria.", funcionesAsociadas := ["puedeExcluirPasajeroAereoArt1231"] }
  , { unidadId := "art-1232", categoria := .regla_mixta, resumen := "Manutención, alojamiento y cuatro opciones para el pasajero por interrupción imputable.", funcionesAsociadas := ["OpcionInterrupcionImputableArt1232", "opcionInterrupcionValidaArt1232"] }
  , { unidadId := "art-1233", categoria := .regla_determinista, resumen := "Transporte de equipaje dentro del precio del boleto hasta límites de peso y volumen.", funcionesAsociadas := ["equipajeIncluidoEnBoletoArt1233"] }
  , { unidadId := "art-1234", categoria := .regla_determinista, resumen := "Responsabilidad exclusiva por pérdida, sustracción o deterioro de equipaje custodiado.", funcionesAsociadas := ["responsableEquipajeAereoArt1234"] }
  , { unidadId := "art-1235", categoria := .regla_determinista, resumen := "Expedición de talón de equipaje en 2 ejemplares con exclusión de objetos personales.", funcionesAsociadas := ["ejemplaresTalonEquipajeArt1235", "talonEquipajeEmitidoCorrectamenteArt1235"] }
  , { unidadId := "art-1236", categoria := .regla_determinista, resumen := "Cinco requisitos obligatorios del talón de equipaje aéreo.", funcionesAsociadas := ["TalonEquipajeArt1236", "talonEquipajeCompletoArt1236"] }
  , { unidadId := "art-1237", categoria := .regla_derrotable, resumen := "Recepción sin protesta como renuncia salvo plazos de convenios internacionales.", funcionesAsociadas := ["recepcionSinProtestaExtingueReclamoArt1237"] }
  , { unidadId := "art-1238", categoria := .regla_determinista, resumen := "Pérdida de limitación y presunción a favor del pasajero si falta talón o especificaciones.", funcionesAsociadas := ["transportadorLimitaSinTalonArt1238"] }
  , { unidadId := "art-1239", categoria := .regla_determinista, resumen := "Perfeccionamiento por entrega de mercancías y carta de porte aéreo en 3 ejemplares.", funcionesAsociadas := ["ejemplaresCartaPorteAereaArt1239", "cartaPorteEmitidaValidaArt1239"] }
  , { unidadId := "art-1240", categoria := .regla_determinista, resumen := "Diez especificaciones mínimas de la carta de porte aéreo.", funcionesAsociadas := ["CartaPorteAereaArt1240", "cartaPorteAereaCompletaArt1240"] }
  , { unidadId := "art-1241", categoria := .regla_determinista, resumen := "Validez de carta incompleta contra el transportador con pérdida de exclusiones o límites.", funcionesAsociadas := ["conservaLimitacionSinIndicacionesCartaArt1241"] }
  , { unidadId := "art-1242", categoria := .regla_determinista, resumen := "Responsabilidad del remitente por exactitud de indicaciones e indemnización de daños.", funcionesAsociadas := ["remitenteRespondeInexactitudArt1242"] }
  , { unidadId := "art-1243", categoria := .regla_determinista, resumen := "Valor de prueba plena de carta de porte y entrega o copia con garantía ante extravío.", funcionesAsociadas := ["entregaMercanciaAereaProcedeArt1243"] }
  , { unidadId := "art-1244", categoria := .regla_determinista, resumen := "Modalidades de emisión de carta de porte aéreo: al portador, a la orden o nominativa.", funcionesAsociadas := ["ModalidadCartaPorteArt1244", "modalidadCartaPorteValidaArt1244"] }
  , { unidadId := "art-1245", categoria := .regla_determinista, resumen := "Reencaminamiento por cuenta del transportador ante fuerza mayor que impide itinerario.", funcionesAsociadas := ["obligadoReencaminarCargaFuerzaMayorArt1245"] }
  , { unidadId := "art-1246", categoria := .regla_determinista, resumen := "Exoneración por suspensión, retraso o reducción de carga por fuerza mayor o clima.", funcionesAsociadas := ["exentoResponsabilidadCargaMeteorologiaArt1246"] }
  , { unidadId := "art-1247", categoria := .regla_determinista, resumen := "Entrega inmediata tras llegada y presunción de pérdida vencido plazo reglamentario.", funcionesAsociadas := ["mercanciaConsideradaPerdidaArt1247"] }
  , { unidadId := "art-1248", categoria := .regla_derrotable, resumen := "Deber de custodia y responsabilidad por echazón salvo vicio o naturaleza propia.", funcionesAsociadas := ["responsableCustodiaCargaAereaArt1248"] }
  , { unidadId := "art-1249", categoria := .regla_mixta, resumen := "Depósito remunerado por 1 mes ante imposibilidad de entrega y subasta pública.", funcionesAsociadas := ["plazoDepositoRemuneradoMesesArt1249", "puedeSubastarCargaNoEntregadaArt1249"] }
  , { unidadId := "art-1250", categoria := .regla_determinista, resumen := "Responsabilidad solidaria de empresas participantes en transporte aéreo combinado.", funcionesAsociadas := ["responsabilidadSolidariaCombinadoArt1250"] }
  , { unidadId := "art-1251", categoria := .regla_determinista, resumen := "Presunción de buen estado sin protesto y plazo de 8 días para formalizar reclamo.", funcionesAsociadas := ["plazoFormalizacionReclamoDiasArt1251", "reclamoCargaEnPlazoArt1251"] }
  , { unidadId := "art-1252", categoria := .regla_determinista, resumen := "Derecho de disposición del remitente sobre carga aérea asumiendo gastos.", funcionesAsociadas := ["puedeDisponerCargaAereaArt1252"] }
  , { unidadId := "art-1253", categoria := .regla_determinista, resumen := "Facultad de excluir mercancías que constituyan peligro evidente para aeronavegación.", funcionesAsociadas := ["puedeExcluirCargaPeligrosaArt1253"] }
  , { unidadId := "art-1254", categoria := .definicion, resumen := "Definición de contrato de arrendamiento de aeronaves para actividad aeronáutica.", funcionesAsociadas := ["esArrendamientoAeronaveArt1254"] }
  , { unidadId := "art-1255", categoria := .definicion, resumen := "Clases de arrendamiento de aeronaves: leasing financiero con opción y operativo sin opción.", funcionesAsociadas := ["ClaseArrendamientoAeronaveArt1255", "incluyeOpcionCompraArt1255"] }
  , { unidadId := "art-1256", categoria := .definicion, resumen := "Modalidades Dry Lease (control del arrendatario) y Wet Lease (control del arrendador).", funcionesAsociadas := ["ModalidadArrendamientoAeronaveArt1256", "controlOperacionalEnArrendatarioArt1256"] }
  , { unidadId := "art-1257", categoria := .regla_derrotable, resumen := "Legitimación para arrendar aeronaves por propietario, usufructuario o título legítimo.", funcionesAsociadas := ["puedeArrendarAeronaveArt1257"] }
  , { unidadId := "art-1258", categoria := .regla_derrotable, resumen := "Obligaciones del arrendador de entrega documentada y mantenimiento normal.", funcionesAsociadas := ["cumpleObligacionesArrendadorArt1258"] }
  , { unidadId := "art-1259", categoria := .regla_determinista, resumen := "Obligaciones del arrendatario de cuidado, uso exclusivo, pago de canon y devolución.", funcionesAsociadas := ["cumpleObligacionesArrendatarioArt1259"] }
  , { unidadId := "art-1260", categoria := .regla_determinista, resumen := "Consentimiento expreso para cesión/subarriendo y prohibición absoluta de subarriendo parcial.", funcionesAsociadas := ["cesionOSubarriendoAeronaveValidoArt1260"] }
  , { unidadId := "art-1261", categoria := .regla_determinista, resumen := "Transferencia de la condición de explotador del arrendador al arrendatario.", funcionesAsociadas := ["transfiereCondicionExplotadorArt1261"] }
  ]

-- ============================================================================
-- 6. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ccom_b12_personas_rescatadas_no_deben_remuneracion_art1158 :
    ∀ (b : Bool), personaRescatadaDebeRemuneracionArt1158 b = false := by
  intro b
  rfl

theorem thm_ccom_b12_fianza_excluye_retencion_salvador_art1162 :
    ∀ (priv : Bool), puedeEjercerRetencionSalvadorArt1162 priv true = false := by
  intro priv
  unfold puedeEjercerRetencionSalvadorArt1162
  simp

theorem thm_ccom_b12_nulidad_seguro_con_conocimiento_previo_art1176 :
    ∀ (conAsegurado conAsegurador : Bool),
      (conAsegurado = true ∨ conAsegurador = true) →
      contratoSeguroPosteriorEsValidoArt1176 true conAsegurado conAsegurador = false := by
  intro conAsegurado conAsegurador h
  unfold contratoSeguroPosteriorEsValidoArt1176
  rcases h with rfl | rfl <;> simp

theorem thm_ccom_b12_gastos_evitacion_acotados_por_danos_evitados_art1187 :
    ∀ (gasto evitado : CentavosUSD) (cub : Bool),
      (gastosEvitacionIndemnizablesArt1187 gasto evitado cub).valor ≤ evitado.valor := by
  intro gasto evitado cub
  unfold gastosEvitacionIndemnizablesArt1187
  cases cub
  · simp
  · simp only [↓reduceIte]
    exact Nat.min_le_right _ _

theorem thm_ccom_b12_limite_por_evento_acotado_art1209 :
    ∀ (ev cob : CentavosUSD),
      (limitePorEventoResponsabilidadArt1209 ev cob).valor ≤ cob.valor := by
  intro ev cob
  unfold limitePorEventoResponsabilidadArt1209
  exact Nat.min_le_right _ _

theorem thm_ccom_b12_prohibido_subarriendo_parcial_aeronave_art1260 :
    ∀ (cons : Bool), cesionOSubarriendoAeronaveValidoArt1260 cons true = false := by
  intro cons
  unfold cesionOSubarriendoAeronaveValidoArt1260
  simp

-- ============================================================================
-- 7. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    leyRepartoInternoArt1157 true = .leyPabellonNaveRescatadora ∧
    leyRepartoInternoArt1157 false = .leyContratoDependientes ∧
    personaRescatadaDebeRemuneracionArt1158 true = false ∧
    salvadorVidasTieneDerechoParteArt1158 true = true ∧
    salvadorVidasTieneDerechoParteArt1158 false = false ∧
    procedePagoExcedenteContratoArt1159 true = true ∧
    privacionPagoRescatadorArt1160 true false = true ∧
    generaPagoPeseProhibicionArt1161 true = false ∧
    generaPagoPeseProhibicionArt1161 false = true ∧
    puedeEjercerRetencionSalvadorArt1162 true false = true ∧
    puedeEjercerRetencionSalvadorArt1162 true true = false ∧
    obligadoConstituirFianzaArt1163 true true = true ∧
    autorizadoRetirarBienesSalvadosArt1164 false true = true ∧
    fianzaReducidaTrasPagoProvisionalArt1165 ⟨1000⟩ ⟨400⟩ = ⟨600⟩ ∧
    foroCompetenteSalvamentoArt1166 .domicilioDemandado = true ∧
    foroCompetenteSalvamentoArt1166 .lugarPrestacionServicios = true ∧
    tribunalDesignaArbitroSalvamentoArt1167 true true .lugarConstitucionGarantia = true ∧
    aplicaRegimenSeguroMaritimoArt1168 false true = true ∧
    prevaleceEstipulacionSeguroMaritimoArt1169 true false = true ∧
    prevaleceEstipulacionSeguroMaritimoArt1169 true true = false ∧
    objetoAsegurableMaritimoArt1170 .danosAmbientales = true ∧
    cubreRiesgoTravesiaMaritimaArt1171 true false = true ∧
    riesgoCubiertoPorDefectoArt1172 false .piratasYLadrones = true ∧
    riesgoAdicionalPactadoValidoArt1173 true true = true ∧
    tieneInteresAsegurableMaritimoArt1174 false true = true ∧
    interesAsegurableJustificadoArt1175 true = true ∧
    contratoSeguroPosteriorEsValidoArt1176 true false false = true ∧
    contratoSeguroPosteriorEsValidoArt1176 true true false = false ∧
    cesionSeguroValidaArt1177 true = true ∧
    valorPolizaNaveVinculanteArt1178 true false false = true ∧
    valorPolizaNaveVinculanteArt1178 true true false = false ∧
    indemnizacionSeguroSinValorPactadoArt1179 400 500 1000 false = 200 ∧
    indemnizacionSeguroSinValorPactadoArt1179 400 500 1000 true = 400 ∧
    topeSumaAseguradaTransporteArt1180 ⟨1000⟩ ⟨1200⟩ = ⟨1200⟩ ∧
    certificadoSeguroValidoArt1181 true true true = true := by
  decide

example :
    clausulaFormularioIncorporadaArt1182 true = true ∧
    interpretarDudaAFavorAseguradoArt1182 true = true ∧
    declaracionRiesgosValidaArt1183 true false = true ∧
    justificacionSiniestroCompletaArt1184 true true true true = true ∧
    accionSiniestroProcedenteArt1185 .accionAveria false = true ∧
    accionSiniestroProcedenteArt1185 .accionAbandono false = false ∧
    accionSiniestroProcedenteArt1185 .accionAbandono true = true ∧
    acumulacionAbandonoYAveriaValidaArt1186 true = true ∧
    gastosEvitacionIndemnizablesArt1187 ⟨500⟩ ⟨300⟩ true = ⟨300⟩ ∧
    cubreCulpaODoloTripulacionArt1188 true false = false ∧
    cubreCulpaODoloTripulacionArt1188 false false = true ∧
    cubrePerdidaPorDemoraArt1189 false = false ∧
    cubreVicioPropioOFiltracionArt1190 false = false ∧
    aseguradorRespondeCausasMultiplesArt1191 false true = true ∧
    cargaPruebaExcepcionPolizaArt1192 true true = true ∧
    clasificarPerdidaArt1193 true = .perdidaTotal ∧
    clasificarPerdidaArt1193 false = .perdidaParcial ∧
    esPerdidaTotalRealArt1194 true false false = true ∧
    presuncionPerdidaPorFaltaNoticiasArt1195 true true = true ∧
    esPerdidaTotalConstructivaArt1196 ⟨1001⟩ ⟨1000⟩ false = true ∧
    esPerdidaTotalConstructivaArt1196 ⟨1000⟩ ⟨1000⟩ false = false ∧
    cubrePerdidaTotalConstructivaYRealArt1197 false = true ∧
    indemnizacionMaximaConsecutivaArt1198 ⟨1000⟩ ⟨200⟩ true = ⟨1000⟩ ∧
    puedeReclamarPerdidaTotalArt1199 true = true ∧
    avisoAbandonoEnPlazoArt1200 true ⟨2⟩ = true ∧
    avisoAbandonoEnPlazoArt1200 true ⟨3⟩ = true ∧
    avisoAbandonoEnPlazoArt1200 true ⟨4⟩ = false ∧
    exentoAvisoAbandonoArt1201 true = true ∧
    interrumpePrescripcionPorAbandonoArt1202 true = true ∧
    efectoAceptacionAbandonoArt1203 false true = true ∧
    abandonoAceptadoEsIrrevocableArt1204 true = true ∧
    transfierePropiedadPorAbandonoArt1205 true false = true ∧
    prelacionPrivilegioAbandonoArt1206 false = true ∧
    reembolsoSeguroResponsabilidadProcedeArt1207 true true true = true ∧
    procedeAccionDirectaTerceroArt1208 true false = true ∧
    procedeAccionDirectaTerceroArt1208 true true = false ∧
    limitePorEventoResponsabilidadArt1209 ⟨800⟩ ⟨500⟩ = ⟨500⟩ := by
  decide

example :
    accionPasajeYFleteVigenteArt1210 ⟨0⟩ = true ∧
    accionPasajeYFleteVigenteArt1210 ⟨1⟩ = true ∧
    accionPasajeYFleteVigenteArt1210 ⟨2⟩ = false ∧
    accionDeclaracionAveriaVigenteArt1211 ⟨5⟩ = true ∧
    accionDeclaracionAveriaVigenteArt1211 ⟨6⟩ = true ∧
    accionDeclaracionAveriaVigenteArt1211 ⟨7⟩ = false ∧
    accionContribucionOViaMarVigenteArt1212 ⟨0⟩ = true ∧
    accionContribucionOViaMarVigenteArt1212 ⟨1⟩ = true ∧
    accionContribucionOViaMarVigenteArt1212 ⟨2⟩ = false ∧
    accionGeneralMaritimaVigenteArt1213 ⟨1⟩ = true ∧
    accionGeneralMaritimaVigenteArt1213 ⟨2⟩ = true ∧
    accionGeneralMaritimaVigenteArt1213 ⟨3⟩ = false ∧
    accionPrescripcionEspecialVigenteArt1214 .repeticionTransporteMaritimo 11 = true ∧
    accionPrescripcionEspecialVigenteArt1214 .repeticionTransporteMaritimo 12 = true ∧
    accionPrescripcionEspecialVigenteArt1214 .repeticionTransporteMaritimo 13 = false ∧
    accionPrescripcionEspecialVigenteArt1214 .pasajeLesionesOEquipaje 1 = true ∧
    accionPrescripcionEspecialVigenteArt1214 .pasajeLesionesOEquipaje 2 = true ∧
    accionPrescripcionEspecialVigenteArt1214 .pasajeLesionesOEquipaje 3 = false ∧
    accionPrescripcionEspecialVigenteArt1214 .pasajeMuertePosteriorDesembarco 2 = true ∧
    accionPrescripcionEspecialVigenteArt1214 .pasajeMuertePosteriorDesembarco 3 = true ∧
    accionPrescripcionEspecialVigenteArt1214 .pasajeMuertePosteriorDesembarco 4 = false ∧
    accionPrescripcionEspecialVigenteArt1214 .resolucionContratoPasaje 11 = true ∧
    accionPrescripcionEspecialVigenteArt1214 .resolucionContratoPasaje 12 = true ∧
    accionPrescripcionEspecialVigenteArt1214 .resolucionContratoPasaje 13 = false ∧
    accionPrescripcionEspecialVigenteArt1214 .abordajeSinRecalarEnEcuador 2 = true ∧
    accionPrescripcionEspecialVigenteArt1214 .abordajeSinRecalarEnEcuador 3 = true ∧
    accionPrescripcionEspecialVigenteArt1214 .abordajeSinRecalarEnEcuador 4 = false ∧
    prescripcionSuspendidaPorDeclaracionArt1215 true = true ∧
    prescripcionSuspendidaPorDeclaracionArt1215 false = false := by
  decide

example :
    esContratoTransporteAereoArt1216 true true = true ∧
    transporteSucesivoEsContratoUnicoArt1217 true = true ∧
    esEmpresaTransporteAereoArt1218 true true = true ∧
    reputadoTransportadorAereoArt1219 true false = true ∧
    esUltimoPorteadorAereoArt1220 false true = true ∧
    esPropietarioAeronaveArt1221 true = true ∧
    esTransporteAereoInternoArt1222 true true true = true ∧
    esTransporteAereoInternacionalArt1223 false true false = true ∧
    puedeEmbarcarPasajeroInternacionalArt1224 true true = true ∧
    jerarquiaTransporteAereoArt1225 true true false false = .normasAndinasOTratados ∧
    jerarquiaTransporteAereoArt1225 false false true false = .leyesEspecialesAeronauticas ∧
    boletoAereoCompletoArt1226 ⟨true, true, true, true, true, true⟩ = true ∧
    boletoAereoCompletoArt1226 ⟨true, true, true, false, true, true⟩ = false ∧
    boletoEsPruebaSuficienteArt1227 true = true ∧
    transportadorConservaLimitacionSinBoletoArt1228 false = false ∧
    obligaReencaminarYHospedarCasoFortuitoArt1229 true false = true ∧
    derechoDevolucionPorNoViajeArt1230 true = true ∧
    puedeExcluirPasajeroAereoArt1231 true true = true ∧
    opcionInterrupcionValidaArt1232 true .retornoPuntoPartidaConReembolso = true ∧
    equipajeIncluidoEnBoletoArt1233 true = true ∧
    responsableEquipajeAereoArt1234 true = true ∧
    talonEquipajeEmitidoCorrectamenteArt1235 1 true = false ∧
    talonEquipajeEmitidoCorrectamenteArt1235 2 true = true ∧
    talonEquipajeEmitidoCorrectamenteArt1235 3 true = false ∧
    talonEquipajeCompletoArt1236 ⟨true, true, true, true, true⟩ = true ∧
    recepcionSinProtestaExtingueReclamoArt1237 true false = true ∧
    transportadorLimitaSinTalonArt1238 false = false := by
  decide

example :
    cartaPorteEmitidaValidaArt1239 1 2 = false ∧
    cartaPorteEmitidaValidaArt1239 1 3 = true ∧
    cartaPorteEmitidaValidaArt1239 1 4 = false ∧
    cartaPorteAereaCompletaArt1240 ⟨true, true, true, true, true, true, true, true, true, true⟩ = true ∧
    cartaPorteAereaCompletaArt1240 ⟨true, true, true, true, true, true, true, true, true, false⟩ = false ∧
    conservaLimitacionSinIndicacionesCartaArt1241 false = false ∧
    remitenteRespondeInexactitudArt1242 true = true ∧
    entregaMercanciaAereaProcedeArt1243 true false true = true ∧
    modalidadCartaPorteValidaArt1244 .aLaOrden = true ∧
    obligadoReencaminarCargaFuerzaMayorArt1245 true = true ∧
    exentoResponsabilidadCargaMeteorologiaArt1246 true = true ∧
    mercanciaConsideradaPerdidaArt1247 false true = true ∧
    responsableCustodiaCargaAereaArt1248 false = true ∧
    puedeSubastarCargaNoEntregadaArt1249 true false ⟨0⟩ = false ∧
    puedeSubastarCargaNoEntregadaArt1249 true false ⟨1⟩ = true ∧
    puedeSubastarCargaNoEntregadaArt1249 true false ⟨2⟩ = true ∧
    responsabilidadSolidariaCombinadoArt1250 true = true ∧
    reclamoCargaEnPlazoArt1251 true ⟨7⟩ = true ∧
    reclamoCargaEnPlazoArt1251 true ⟨8⟩ = true ∧
    reclamoCargaEnPlazoArt1251 true ⟨9⟩ = false ∧
    puedeDisponerCargaAereaArt1252 true true = true ∧
    puedeExcluirCargaPeligrosaArt1253 true true = true ∧
    esArrendamientoAeronaveArt1254 true true true = true ∧
    incluyeOpcionCompraArt1255 .leasingFinanciero = true ∧
    incluyeOpcionCompraArt1255 .leasingOperativo = false ∧
    controlOperacionalEnArrendatarioArt1256 .dryLease = true ∧
    controlOperacionalEnArrendatarioArt1256 .wetLease = false ∧
    puedeArrendarAeronaveArt1257 true false = true ∧
    cumpleObligacionesArrendadorArt1258 true true = true ∧
    cumpleObligacionesArrendatarioArt1259 true true true = true ∧
    cesionOSubarriendoAeronaveValidoArt1260 true false = true ∧
    cesionOSubarriendoAeronaveValidoArt1260 true true = false ∧
    transfiereCondicionExplotadorArt1261 true = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque12
