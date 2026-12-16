import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque12

Formalización granular integral de las 110 unidades del Bloque12 del
**Código Civil** (`codigo-civil`, `art-1214` a `art-1323`):
- Libro III, Título V, Parágrafos 3o–4o: legítima efectiva, imputación de legados y
  donaciones a legítima y mejoras, pacto sobre cuarta de mejoras y frutos (Arts. 1214–1229);
  desheredamiento, plazo de 4 años para reclamo y registro no operativo del Art. 1231
  declarado inconstitucional (Arts. 1230–1234).
- Libro III, Título VI: revocación del testamento y acción de reforma de 4 años (Arts. 1235–1244).
- Libro III, Título VII: apertura de sucesión, guarda y sellos, aceptación y repudiación
  (plazo de 40 días / 1 año, lesión grave > 50 %, umbral de USD 800 para incapaces),
  herencia yacente a los 15 días, beneficio de inventario y petición de herencia
  (15 años / 5 años putativo) (Arts. 1245–1292).
- Libro III, Título VIII: ejecutores testamentarios o albaceas, ampliación por 1 vez,
  carteles en 3 parajes, responsabilidad por culpa leve y remuneración supletoria del 4 %
  con tope de la cuarta de libre disposición (Arts. 1293–1323).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque12

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-civil"
def codigoPadre : String := "CodigoCivil"
def bloqueId : String := "Bloque12"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-1214", "art-1215", "art-1216", "art-1217", "art-1218", "art-1219", "art-1220", "art-1221"
  , "art-1222", "art-1223", "art-1224", "art-1225", "art-1226", "art-1227", "art-1228", "art-1229"
  , "art-1230", "art-1231", "art-1232", "art-1233", "art-1234", "art-1235", "art-1236", "art-1237"
  , "art-1238", "art-1239", "art-1240", "art-1241", "art-1242", "art-1243", "art-1244", "art-1245"
  , "art-1246", "art-1247", "art-1248", "art-1249", "art-1250", "art-1251", "art-1252", "art-1253"
  , "art-1254", "art-1255", "art-1256", "art-1257", "art-1258", "art-1259", "art-1260", "art-1261"
  , "art-1262", "art-1263", "art-1264", "art-1265", "art-1266", "art-1267", "art-1268", "art-1269"
  , "art-1270", "art-1271", "art-1272", "art-1273", "art-1274", "art-1275", "art-1276", "art-1277"
  , "art-1278", "art-1279", "art-1280", "art-1281", "art-1282", "art-1283", "art-1284", "art-1285"
  , "art-1286", "art-1287", "art-1288", "art-1289", "art-1290", "art-1291", "art-1292", "art-1293"
  , "art-1294", "art-1295", "art-1296", "art-1297", "art-1298", "art-1299", "art-1300", "art-1301"
  , "art-1302", "art-1303", "art-1304", "art-1305", "art-1306", "art-1307", "art-1308", "art-1309"
  , "art-1310", "art-1311", "art-1312", "art-1313", "art-1314", "art-1315", "art-1316", "art-1317"
  , "art-1318", "art-1319", "art-1320", "art-1321", "art-1322", "art-1323"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive EfectoDonacionLegitimaFaltanteArt1223 where
  | resueltaTotalmente
  | imputadaARepresentantesArt1026
  | validaParaDonatario
  deriving DecidableEq, Repr, BEq

inductive DestinoImputacionDesembolsoArt1226 where
  | imputadoALegitima
  | imputadoACuotaMejoraYRestoMejora
  | consideradoMejoraExpresa
  deriving DecidableEq, Repr, BEq

inductive FormaAceptacionHerenciaArt1264 where
  | expresaPorTitulo
  | tacitaPorActoNecesario
  | ningunaAun
  deriving DecidableEq, Repr, BEq

inductive ResponsabilidadHerederoInventarioArt1268 where
  | ilimitadaAProrrata
  | limitadaBeneficioInventario
  deriving DecidableEq, Repr, BEq

inductive LegitimadoInventarioArt1278 where
  | albacea
  | curadorHerenciaYacente
  | herederoPresunto
  | conyugeSobreviviente
  | legatario
  | socioComercio
  | fideicomisario
  | acreedorConTitulo
  deriving DecidableEq, Repr, BEq

inductive SancionRemocionAlbaceaArt1321 where
  | sinRemocion
  | removidoPorCulpaGrave
  | removidoEIndignoConRestitucionPorDolo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 1214–1323, sin Art. 1231)
-- ============================================================================

/-- Art. 1214 CC: acrecimiento a legítimas rigorosas para formar legítimas efectivas,
    sin aprovechar al cónyuge sobreviviente. -/
def legitimaEfectivaArt1214
    (legitimaRigorosa porcionNoDispuestaOSinEfecto : CentavosUSD) (esConyugeSobreviviente : Bool) : CentavosUSD :=
  if esConyugeSobreviviente then legitimaRigorosa
  else ⟨legitimaRigorosa.valor + porcionNoDispuestaOSinEfecto.valor⟩

/-- Art. 1215 CC: prohibición absoluta de condición, plazo, modo o gravamen sobre la legítima rigorosa. -/
def gravamenSobreAsignacionValidoArt1215
    (recaeSobreLegitimaRigorosa esDonacionEntreVivos cumpleReglaArt1218 : Bool) : Bool :=
  !recaeSobreLegitimaRigorosa && !esDonacionEntreVivos && cumpleReglaArt1218

/-- Art. 1216 CC: exceso de lo dado por legítimas sobre la mitad del acervo imaginario se imputa
    a la cuarta de mejoras, dividiéndose por partes iguales entre legitimarios. -/
def excesoLegitimaImputableAMejorasArt1216
    (dadoPorLegitimas mitadAcervoImaginario : CentavosUSD) : CentavosUSD :=
  ⟨dadoPorLegitimas.valor - mitadAcervoImaginario.valor⟩

/-- Art. 1217 CC: si las mejoras y el exceso no caben en la cuarta de mejoras, el sobrante se imputa
    preferentemente a la cuarta de libre disposición. -/
def excesoMejorasALibreDisposicionArt1217
    (totalMejorasMasExceso cuartaDeMejoras : CentavosUSD) : CentavosUSD :=
  ⟨totalMejorasMasExceso.valor - cuartaDeMejoras.valor⟩

/-- Art. 1218 CC: libertad de distribución de cuarta de mejoras entre descendientes del Art. 1026
    y límite subjetivo de gravámenes a favor de esos mismos descendientes. -/
def asignacionYGravamenMejoraValidosArt1218
    (asignatarioEsDescendienteArt1026 beneficiarioGravamenEsDescendienteArt1026 : Bool) : Bool :=
  asignatarioEsDescendienteArt1026 && beneficiarioGravamenEsDescendienteArt1026

/-- Art. 1219 CC: rebaja a prorrata de legítimas y mejoras cuando no hay cómo completarlas. -/
def montoRebajadoProrrataArt1219
    (montoOriginal caudalDisponible sumaLegitimasYMejoras : CentavosUSD) : CentavosUSD :=
  if sumaLegitimasYMejoras.valor == 0 then ⟨0⟩
  else if caudalDisponible.valor ≥ sumaLegitimasYMejoras.valor then montoOriginal
  else ⟨(montoOriginal.valor * caudalDisponible.valor) / sumaLegitimasYMejoras.valor⟩

/-- Art. 1220 CC: el deudor de legítima puede señalar especies de pago, sin delegar ni tasar valores. -/
def senalamientoEspeciesLegitimaValidoArt1220
    (delegadoATercero incluyeTasacionUnilateral : Bool) : Bool :=
  !delegadoATercero && !incluyeTasacionUnilateral

/-- Art. 1221 CC: imputación de legados y donaciones a legítima salvo título expreso de mejora,
    excluyendo gastos de educación, presentes matrimoniales y regalos de costumbre. -/
def montoImputableALegitimaArt1221
    (valorAsignacion : CentavosUSD)
    (tituloExpresoMejora esGastoEducacionOContumbreMatrimonio : Bool) : CentavosUSD :=
  if tituloExpresoMejora || esGastoEducacionOContumbreMatrimonio then ⟨0⟩
  else valorAsignacion

/-- Art. 1222 CC: la acumulación de donaciones irrevocables no aprovecha a acreedores hereditarios
    ni a asignatarios a otro título que legítima o mejora. -/
def aprovechaAcumulacionArt1222 (esAsignatarioLegitimaOMejora : Bool) : Bool :=
  esAsignatarioLegitimaOMejora

/-- Art. 1223 CC: resolución de donación a título de legítima si faltó calidad de legitimario,
    salvo imputación a sus representantes del Art. 1026. -/
def efectoDonacionALegitimaArt1223
    (fueYConservoCalidadLegitimario faltandoTieneRepresentantesArt1026 : Bool) :
    EfectoDonacionLegitimaFaltanteArt1223 :=
  if fueYConservoCalidadLegitimario then .validaParaDonatario
  else if faltandoTieneRepresentantesArt1026 then .imputadaARepresentantesArt1026
  else .resueltaTotalmente

/-- Art. 1224 CC: resolución de donación a título de mejora hecha a quien no era o faltó del Art. 1026. -/
def seResuelveDonacionMejoraArt1224 (esYSubsisteDescendienteArt1026 : Bool) : Bool :=
  !esYSubsisteDescendienteArt1026

/-- Art. 1225 CC: no imputación a legítima de asignaciones hechas a otra persona salvo Art. 1223 inc. 3. -/
def imputablePorTerceroALegitimaArt1225 (casoRepresentacionArt1223Inc3 : Bool) : Bool :=
  casoRepresentacionArt1223Inc3

/-- Art. 1226 CC: imputación de desembolsos útiles para deudas de descendiente Art. 1026. -/
def imputacionDesembolsoDeudasArt1226
    (fueUtilPagoDeudas declaracionExpresaNoImputarALegitima tieneAsignacionDeMejora : Bool) :
    Option DestinoImputacionDesembolsoArt1226 :=
  if !fueUtilPagoDeudas then none
  else if !declaracionExpresaNoImputarALegitima then some .imputadoALegitima
  else if tieneAsignacionDeMejora then some .imputadoACuotaMejoraYRestoMejora
  else some .consideradoMejoraExpresa

/-- Art. 1227 CC: validez exclusiva del pacto por escritura pública entre vivos de no disponer de
    la cuarta de mejoras con descendiente legitimario; nulidad de todo otro pacto de sucesión futura. -/
def pactoSucesionFuturaValidoArt1227
    (escrituraPublicaEntreVivos soloPromesaNoDisponerCuartaMejoras conLegitimarioArt1026 : Bool) : Bool :=
  escrituraPublicaEntreVivos && soloPromesaNoDisponerCuartaMejoras && conLegitimarioArt1026

/-- Art. 1228 CC: pertenencia de frutos de cosas donadas en vida a título de legítima o mejora. -/
def frutosDonacionPertenecenDesdeEntregaArt1228
    (cosasEntregadasAlDonatario donacionIrrevocableAutenticaPropiedadYUsufructo : Bool) : Bool :=
  cosasEntregadasAlDonatario || donacionIrrevocableAutenticaPropiedadYUsufructo

/-- Art. 1229 CC: liquidación de especie donada imputable a legítima o mejora según exceda o no el cupo. -/
def debeRestituirOCompensarSaldoArt1229
    (cupoDefinitivo valorEspeciesDonadas : CentavosUSD) : Bool × CentavosUSD :=
  if cupoDefinitivo.valor ≥ valorEspeciesDonadas.valor then
    (false, ⟨cupoDefinitivo.valor - valorEspeciesDonadas.valor⟩)
  else
    (true, ⟨valorEspeciesDonadas.valor - cupoDefinitivo.valor⟩)

/-- Art. 1230 CC: validez formal del desheredamiento supeditada a reglas del Título. -/
def desheredamientoConformeTituloArt1230
    (enTestamento privaLegitimaTotalOParcial cumpleReglasTitulo : Bool) : Bool :=
  enTestamento && privaLegitimaTotalOParcial && cumpleReglasTitulo

/-- Art. 1232 CC: exigencia de expresión específica y prueba judicial del desheredamiento,
    salvo inacción del desheredado durante `4` años desde apertura o cese de incapacidad. -/
def plazoReclamoLegitimaAniosArt1232 : Anios := ⟨4⟩

def desheredamientoExigePruebaJudicialArt1232
    (expresadaEspecificamenteEnTestamento : Bool) (aniosSinReclamoDesdeAperturaOCese : Anios) : Bool :=
  expresadaEspecificamenteEnTestamento &&
  decide (aniosSinReclamoDesdeAperturaOCese.valor ≤ plazoReclamoLegitimaAniosArt1232.valor)

/-- Art. 1233 CC: extensión de efectos del desheredamiento, sin alcanzar alimentos necesarios salvo
    injuria calumniosa. -/
def desheredamientoAfectaAlimentosNecesariosArt1233
    (esInjuriaCalumniosa limitacionExpresaTestador : Bool) : Bool :=
  esInjuriaCalumniosa && !limitacionExpresaTestador

/-- Art. 1234 CC: revocación del desheredamiento requiere acto testamentario expreso; la reconciliación
    no produce revocación tácita. -/
def desheredamientoRevocadoArt1234 (revocacionTestamentariaExpresa : Bool) : Bool :=
  revocacionTestamentariaExpresa

/-- Art. 1235 CC: testamento válido solo se invalida por revocación del testador o caducidad de
    testamentos privilegiados. -/
def testamentoPierdeValidezArt1235 (revocadoPorTestador testamentoPrivilegiadoCaducado : Bool) : Bool :=
  revocadoPorTestador || testamentoPrivilegiadoCaducado

/-- Art. 1236 CC: revocación de testamento solemne por privilegiado caduca con éste y subsiste el anterior. -/
def revocacionSubsisteArt1236 (hechaPorPrivilegiado privilegiadoCaduco : Bool) : Bool :=
  !(hechaPorPrivilegiado && privilegiadoCaduco)

/-- Art. 1237 CC: revocación del testamento revocatorio no revive el primer testamento salvo voluntad contraria. -/
def revivePrimerTestamentoArt1237 (voluntadContrariaExpresaTestador : Bool) : Bool :=
  voluntadContrariaExpresaTestador

/-- Art. 1238 CC: subsistencia de disposiciones compatibles de testamentos anteriores no revocados expresamente. -/
def disposicionAnteriorSubsisteArt1238
    (revocacionExpresa incompatibleOContrariaAPosterior : Bool) : Bool :=
  !revocacionExpresa && !incompatibleOContrariaAPosterior

/-- Art. 1239 CC: prescripción de la acción de reforma de testamento en `4` años desde conocimiento o
    toma de administración de bienes. -/
def plazoAccionReformaAniosArt1239 : Anios := ⟨4⟩

def accionReformaEnPlazoArt1239 (aniosDesdeConocimientoOTomaAdmin : Anios) : Bool :=
  decide (aniosDesdeConocimientoOTomaAdmin.valor ≤ plazoAccionReformaAniosArt1239.valor)

/-- Art. 1240 CC: objeto de la acción de reforma (legítima y subsistencia de donaciones si desheredado indebido). -/
def donacionesSubsistenPorReformaArt1240 (indebidamenteDesheredado : Bool) : Bool :=
  indebidamenteDesheredado

/-- Art. 1241 CC: legitimario preterido (pasado en silencio) se entiende instituido en su legítima y
    conserva donaciones revocables no revocadas. -/
def efectosPretericionArt1241 (pasadoEnSilencio tieneDonacionRevocableNoRevocada : Bool) : Bool × Bool :=
  (pasadoEnSilencio, pasadoEnSilencio && tieneDonacionRevocableNoRevocada)

/-- Art. 1242 CC: legitimarios del mismo orden y grado contribuyen a integrar la legítima reclamada. -/
def obligadoContribuirIntegracionArt1242 (mismoOrdenYGradoQueDemandante : Bool) : Bool :=
  mismoOrdenYGradoQueDemandante

/-- Art. 1243 CC: acción de reforma por disposición de cuarta de mejoras fuera de descendientes Art. 1026. -/
def procedeReformaCuartaMejorasArt1243
    (tieneDescendientesArt1026 dispusoCuartaMejorasAFavorDeOtros : Bool) : Bool :=
  tieneDescendientesArt1026 && dispusoCuartaMejorasAFavorDeOtros

/-- Art. 1244 CC: acción de reforma del cónyuge sobreviviente para integrar porción conyugal. -/
def procedeReformaPorcionConyugalArt1244 (porcionConyugalMenoscabada : Bool) : Bool :=
  porcionConyugalMenoscabada

/-- Art. 1245 CC: guarda bajo llave y sello hasta inventario solemne (excluye muebles domésticos cotidianos). -/
def sujetoALlaveYSelloArt1245 (esMuebleDomesticoUsoCotidiano : Bool) : Bool :=
  !esMuebleDomesticoUsoCotidiano

/-- Art. 1246 CC: procedencia de exhortos cuando existen bienes sucesorios en diversos cantones. -/
def procedeExhortoGuardaSellosArt1246 (bienesEnDiversosCantones : Bool) : Bool :=
  bienesEnDiversosCantones

/-- Art. 1247 CC: imputación de costas de guarda, sellos e inventarios a toda la sucesión o parte específica. -/
def costoGravaTodaSucesionArt1247 (recaeDeterminadamenteSobreUnaParte : Bool) : Bool :=
  !recaeDeterminadamenteSobreUnaParte

/-- Art. 1248 CC: capacidad para aceptar o repudiar; incapaces requieren representante o consentimiento. -/
def aceptacionORepudiacionCapazArt1248
    (tieneLibreAdminBienes medianteOConsentimientoRepresentante : Bool) : Bool :=
  tieneLibreAdminBienes || medianteOConsentimientoRepresentante

/-- Art. 1249 CC: oportunidad de aceptación (solo tras delación) y repudiación (tras muerte); nulidad
    de permiso anticipado para testar sin legítima. -/
def actoOportunoDelacionArt1249
    (esAceptacion asignacionDeferida muerteCausanteOcurrida esPermisoSinLegitima : Bool) : Bool :=
  if esPermisoSinLegitima then false
  else if esAceptacion then asignacionDeferida
  else muerteCausanteOcurrida

/-- Art. 1250 CC: prohibición de aceptar o repudiar bajo condición o a plazo. -/
def aceptacionORepudiacionPuraValidaArt1250 (tieneCondicion tienePlazo : Bool) : Bool :=
  !tieneCondicion && !tienePlazo

/-- Art. 1251 CC: prohibición de aceptación/repudiación parcial salvo coherederos por transmisión Art. 999. -/
def aceptacionParcialValidaArt1251 (esHerederoPorTransmisionArt999 aceptaSuCuotaCompleta : Bool) : Bool :=
  esHerederoPorTransmisionArt999 && aceptaSuCuotaCompleta

/-- Art. 1252 CC: regla de repudiar asignación gravada aceptando otra no gravada. -/
def repudiarGravadaYAceptarOtraValidaArt1252
    (delacionSeparadaPorAcrecimientoTransmisionOSustitucion facultadExpresaRepudiarSeparado : Bool) : Bool :=
  delacionSeparadaPorAcrecimientoTransmisionOSustitucion || facultadExpresaRepudiarSeparado

/-- Art. 1253 CC: enajenación o transferencia del objeto deferido o derecho de suceder implica aceptación. -/
def actoImplicaAceptacionPorTransferenciaArt1253 (vendeDonaOTransfiereObjetoODerechoDeferido : Bool) : Bool :=
  vendeDonaOTransfiereObjetoODerechoDeferido

/-- Art. 1254 CC: sustracción de efectos sucesorios: heredero pierde repudiación y parte; legatario pierde
    derechos y restituye el duplo (`2x`) si no tiene dominio. -/
def factorDuploRestitucionLegatarioArt1254 : Nat := 2

def restitucionPorSustraccionLegatarioArt1254
    (valorObjetoSustraccion : CentavosUSD) (teniaDominio : Bool) : CentavosUSD :=
  if teniaDominio then ⟨0⟩
  else ⟨valorObjetoSustraccion.valor * factorDuploRestitucionLegatarioArt1254⟩

/-- Art. 1255 CC: plazo de `40` días tras demanda para declarar aceptación o repudiación, prorrogable
    hasta `1` año por motivo grave. -/
def plazoBaseDeclaracionDiasArt1255 : Dias := ⟨40⟩
def maxProrrogaDeclaracionAniosArt1255 : Anios := ⟨1⟩

def declaracionAsignatarioEnPlazoArt1255
    (diasTranscurridos : Dias) (tieneProrrogaJudicial : Bool) (aniosProrrogaConcedida : Anios) : Bool :=
  if !tieneProrrogaJudicial then decide (diasTranscurridos.valor ≤ plazoBaseDeclaracionDiasArt1255.valor)
  else decide (aniosProrrogaConcedida.valor ≤ maxProrrogaDeclaracionAniosArt1255.valor)

/-- Art. 1256 CC: constitución en mora de declarar implica repudiación presunta. -/
def moraEquivaleARepudiacionArt1256 (constituidoEnMoraDeDeclarar : Bool) : Bool :=
  constituidoEnMoraDeDeclarar

/-- Art. 1257 CC: rescisión de aceptación por fuerza, dolo o lesión grave (disminución superior a `1/2`). -/
def divisorMitadLesionGraveArt1257 : Nat := 2

def esLesionGraveAceptacionArt1257 (disminucionValor valorTotalAsignacion : CentavosUSD) : Bool :=
  decide (disminucionValor.valor * divisorMitadLesionGraveArt1257 > valorTotalAsignacion.valor)

def rescisionAceptacionProcedeArt1257
    (fuerzaODolo lesionGravePorDisposicionDesconocida : Bool) : Bool :=
  fuerzaODolo || lesionGravePorDisposicionDesconocida

/-- Art. 1258 CC: la repudiación no se presume de derecho sino en los casos previstos por la ley. -/
def repudiacionPresumidaAdmisibleArt1258 (casoPrevistoExpresamentePorLey : Bool) : Bool :=
  casoPrevistoExpresamentePorLey

/-- Art. 1259 CC: incapaces requieren autorización judicial con conocimiento de causa para repudiar
    asignación universal, inmuebles o muebles de valor superior a USD `800`. -/
def umbralMueblesRepudiacionUSDArt1259 : DolaresUSD := ⟨800⟩

def repudiacionIncapazValidaArt1259
    (esUniversalOInmueble : Bool) (valorMueblesUSD : DolaresUSD) (autorizacionJudicialConCausa : Bool) : Bool :=
  let requiereAutorizacion :=
    esUniversalOInmueble || (valorMueblesUSD.valor > umbralMueblesRepudiacionUSDArt1259.valor)
  !requiereAutorizacion || autorizacionJudicialConCausa

/-- Art. 1260 CC: rescisión de repudiación únicamente por fuerza o dolo contra el repudiante o representante. -/
def rescisionRepudiacionProcedeArt1260 (inducidoPorFuerzaODolo : Bool) : Bool :=
  inducidoPorFuerzaODolo

/-- Art. 1261 CC: autorización a acreedores para aceptar por el deudor repudiante hasta el monto de créditos. -/
def montoAceptacionAcreedoresArt1261
    (enPerjuicioAcreedores : Bool) (valorAsignacionRepudiada sumaCreditos : CentavosUSD) : CentavosUSD :=
  if !enPerjuicioAcreedores then ⟨0⟩
  else ⟨Nat.min valorAsignacionRepudiada.valor sumaCreditos.valor⟩

/-- Art. 1262 CC: retroactividad de la aceptación o repudiación al momento de la delación. -/
def efectosRetroactivosADelacionArt1262 (esHerenciaOLegadoEspecie : Bool) : Bool :=
  esHerenciaOLegadoEspecie

/-- Art. 1263 CC: declaración de herencia yacente si en `15` días desde la apertura no hay aceptación ni
    albacea tenedor que haya aceptado. -/
def plazoHerenciaYacenteDiasArt1263 : Dias := ⟨15⟩

def procedeDeclararHerenciaYacenteArt1263
    (diasDesdeApertura : Dias) (existeAceptacion existeAlbaceaTenedorAceptado : Bool) : Bool :=
  decide (diasDesdeApertura.valor > plazoHerenciaYacenteDiasArt1263.valor) &&
  !existeAceptacion && !existeAlbaceaTenedorAceptado

/-- Art. 1264 CC: calificación de aceptación expresa o tácita de la herencia. -/
def calificarAceptacionHerenciaArt1264 (tomaTituloHeredero actoNecesarioDeHeredero : Bool) :
    FormaAceptacionHerenciaArt1264 :=
  if tomaTituloHeredero then .expresaPorTitulo
  else if actoNecesarioDeHeredero then .tacitaPorActoNecesario
  else .ningunaAun

/-- Art. 1265 CC: toma de título de heredero en escritura pública/privada o acto de trámite judicial. -/
def tomaTituloDeHerederoArt1265 (enEscrituraObligandoseComoHeredero enActoTramiteJudicial : Bool) : Bool :=
  enEscrituraObligandoseComoHeredero || enActoTramiteJudicial

/-- Art. 1266 CC: actos conservativos, de inspección y administración urgente no implican aceptación. -/
def actoConservativoSuponeAceptacionArt1266 (_esSoloConservativoOUrgente : Bool) : Bool := false

/-- Art. 1267 CC: enajenación de efecto hereditario constituye acto de heredero salvo autorización judicial
    con protesta expresa. -/
def enajenacionEsActoDeHerederoArt1267 (autorizacionJudicialVoluntariaConProtesta : Bool) : Bool :=
  !autorizacionJudicialVoluntariaConProtesta

/-- Art. 1268 CC: efecto del inventario solemne previo frente a la responsabilidad por obligaciones. -/
def responsabilidadPorActoHerederoArt1268 (precedioInventarioSolemne : Bool) :
    ResponsabilidadHerederoInventarioArt1268 :=
  if precedioInventarioSolemne then .limitadaBeneficioInventario
  else .ilimitadaAProrrata

/-- Art. 1269 CC: oponibilidad erga omnes respecto de acreedores de la declaración judicial de heredero. -/
def calidadHerederoOponibleADemasAcreedoresArt1269 (declaradoJudicialmenteAInstanciaDeAcreedor : Bool) : Bool :=
  declaradoJudicialmenteAInstanciaDeAcreedor

/-- Art. 1270 CC: tope de responsabilidad del heredero beneficiario hasta el valor total de bienes heredados. -/
def limiteResponsabilidadBeneficioArt1270
    (deudasTotales valorBienesHeredados : CentavosUSD) : CentavosUSD :=
  ⟨Nat.min deudasTotales.valor valorBienesHeredados.valor⟩

/-- Art. 1271 CC: prevalencia del beneficio de inventario cuando existe desacuerdo entre coherederos. -/
def todosObligadosABeneficioInventarioArt1271 (algunCoherederoQuiereBeneficio : Bool) : Bool :=
  algunCoherederoQuiereBeneficio

/-- Art. 1272 CC: nulidad de cláusula testamentaria que prohíba aceptar con beneficio de inventario. -/
def prohibicionTestadorBeneficioValidaArt1272 (_testadorProhibeBeneficio : Bool) : Bool := false

/-- Art. 1273 CC: aceptación obligatoria con beneficio de inventario para Estado, entidades públicas e incapaces. -/
def requiereBeneficioObligatorioArt1273 (esEstadoOCorporacionPublica esIncapaz : Bool) : Bool :=
  esEstadoOCorporacionPublica || esIncapaz

/-- Art. 1274 CC: los herederos fiduciarios están obligados a aceptar con beneficio de inventario. -/
def fiduciarioObligadoABeneficioArt1274 (esHerederoFiduciario : Bool) : Bool :=
  esHerederoFiduciario

/-- Art. 1275 CC: conservación de facultad de aceptar con beneficio mientras no haya acto de heredero. -/
def conservaFacultadBeneficioArt1275 (hizoActoDeHeredero : Bool) : Bool :=
  !hizoActoDeHeredero

/-- Art. 1277 CC: inclusión en el inventario de bienes sociales cuando la sociedad continúa con herederos. -/
def incluirBienesSocialesEnInventarioArt1277 (clausulaContinuacionConHerederos : Bool) : Bool :=
  clausulaContinuacionConHerederos

/-- Art. 1278 CC: legitimación activa para asistir y reclamar contra el inventario solemne. -/
def legitimadoParaAsistirYReclamarInventarioArt1278 (_rol : LegitimadoInventarioArt1278) : Bool := true

/-- Art. 1279 CC: pérdida del beneficio de inventario por omisión dolosa de bienes o suposición de deudas. -/
def pierdeBeneficioPorMalaFeArt1279 (omitioBienesMalaFe supusoDeudasInexistentes : Bool) : Bool :=
  omitioBienesMalaFe || supusoDeudasInexistentes

/-- Art. 1280 CC: extensión de la responsabilidad del heredero beneficiario a bienes sobrevenidos. -/
def responsablePorBienesSobrevenidosArt1280 (bienesSobrevenidosAgregadosAlInventario : Bool) : Bool :=
  bienesSobrevenidosAgregadosAlInventario

/-- Art. 1281 CC: responsabilidad por créditos como cobrados salvo descargo sin culpa entregando títulos. -/
def exoneradoCreditoNoCobradoArt1281 (justificoFaltaCulpa pusoTitulosADisposicion : Bool) : Bool :=
  justificoFaltaCulpa && pusoTitulosADisposicion

/-- Art. 1282 CC: prohibición de confusión entre créditos/deudas del heredero beneficiario y la sucesión. -/
def seConfundenDeudasYCreditosBeneficiarioArt1282 (_esBeneficiario : Bool) : Bool := false

/-- Art. 1283 CC: responsabilidad hasta culpa leve en especies debidas y valor tasado de otros bienes. -/
def responsablePorDeterioroBeneficiarioArt1283 (incurrioEnCulpaLeveOLeveMayor : Bool) : Bool :=
  incurrioEnCulpaLeveOLeveMayor

/-- Art. 1284 CC: exoneración mediante abandono de bienes y aprobación de cuenta de administración. -/
def exoneradoPorAbandonoArt1284 (abandonoBienesYSaldo cuentaAprobadaPorAcreedoresOJuez : Bool) : Bool :=
  abandonoBienesYSaldo && cuentaAprobadaPorAcreedoresOJuez

/-- Art. 1285 CC: liberación ulterior tras consumirse los bienes en pago y aprobarse cuenta documentada. -/
def liberadoPorConsumoYAprobacionCuentaArt1285 (bienesConsumidosEnPagos cuentaAprobada : Bool) : Bool :=
  bienesConsumidosEnPagos && cuentaAprobada

/-- Art. 1286 CC: procedencia de excepción de bienes consumidos mediante prueba de cuenta documentada. -/
def excepcionBienesConsumidosProbadaArt1286 (presentaCuentaExactaYDocumentada : Bool) : Bool :=
  presentaCuentaExactaYDocumentada

/-- Art. 1287 CC: acción de petición de herencia contra ocupante en calidad de heredero. -/
def procedePeticionHerenciaArt1287 (actorPruebaDerechoHereditario demandadoOcupaComoHeredero : Bool) : Bool :=
  actorPruebaDerechoHereditario && demandadoOcupaComoHeredero

/-- Art. 1288 CC: extensión de la petición de herencia a los aumentos posteriores de la herencia. -/
def peticionIncluyeAumentosPosterioresArt1288 (huboAumentosPosteriores : Bool) : Bool :=
  huboAumentosPosteriores

/-- Art. 1290 CC: indemnización por enajenaciones o deterioros según buena o mala fe del ocupante. -/
def montoIndemnizacionOcupanteArt1290
    (ocupoDeMalaFe : Bool) (importeTotalEnajenacionesYDeterioros provechoEnriquecimiento : CentavosUSD) :
    CentavosUSD :=
  if ocupoDeMalaFe then importeTotalEnajenacionesYDeterioros
  else provechoEnriquecimiento

/-- Art. 1291 CC: acción reivindicatoria contra terceros poseedores no prescritos más complemento. -/
def procedeReivindicatoriaContraTercerosArt1291 (cosaReivindicable tercerPoseedorNoPrescribio : Bool) : Bool :=
  cosaReivindicable && tercerPoseedorNoPrescribio

/-- Art. 1292 CC: prescripción de la petición de herencia en `15` años, o `5` años para heredero putativo. -/
def plazoPeticionHerenciaAniosArt1292 : Anios := ⟨15⟩
def plazoPutativoHerenciaAniosArt1292 : Anios := ⟨5⟩

def peticionHerenciaPrescritaArt1292 (esHerederoPutativoArt719 : Bool) (aniosTranscurridos : Anios) : Bool :=
  let limite := if esHerederoPutativoArt719 then plazoPutativoHerenciaAniosArt1292.valor
                else plazoPeticionHerenciaAniosArt1292.valor
  decide (aniosTranscurridos.valor ≥ limite)

/-- Art. 1293 CC: calificación del ejecutor testamentario o albacea encargado de ejecutar el testamento. -/
def esAlbaceaDesignadoArt1293 (encargadoPorTestadorEjecutarDisposiciones : Bool) : Bool :=
  encargadoPorTestadorEjecutarDisposiciones

/-- Art. 1294 CC: ejecución supletoria por los herederos cuando falta o no fue nombrado albacea. -/
def ejecucionPerteneceAHerederosArt1294 (albaceaNombradoYEnEjercicio : Bool) : Bool :=
  !albaceaNombradoYEnEjercicio

/-- Art. 1295 CC: prohibición de ser albacea al menor de edad y a los incapacitados de Arts. 518 y 519. -/
def capazParaSerAlbaceaArt1295 (esMenorDeEdad inhabilArts518_519 : Bool) : Bool :=
  !esMenorDeEdad && !inhabilArts518_519

/-- Art. 1296 CC: la incapacidad superveniente pone fin al albaceazgo. -/
def terminaAlbaceazgoPorIncapacidadArt1296 (incapacidadSuperveniente : Bool) : Bool :=
  incapacidadSuperveniente

/-- Art. 1297 CC: plazo judicial razonable para comparecer (ampliable por `1` sola vez) y caducidad por mora. -/
def maxAmpliacionesPlazoAlbaceaArt1297 : Nat := 1

def ampliacionYEstadoNombramientoAlbaceaArt1297
    (numAmpliacionesSolicitadas : Nat) (enMoraDeComparecer : Bool) : Bool × Bool :=
  (decide (numAmpliacionesSolicitadas ≤ maxAmpliacionesPlazoAlbaceaArt1297), enMoraDeComparecer)

/-- Art. 1298 CC: rechazo del albaceazgo sin probar inconveniente grave genera indignidad (Art. 1013 inc. 2). -/
def rechazoAlbaceazgoCausaIndignidadArt1298 (rechazoCargo proboInconvenienteGrave : Bool) : Bool :=
  rechazoCargo && !proboInconvenienteGrave

/-- Art. 1299 CC: obligación de evacuar tras aceptar y reducción proporcional de recompensa por dimisión legítima. -/
def dimisionAlbaceaPrivaParteRecompensaArt1299 (dimisionConCausaLegitima : Bool) : Bool :=
  dimisionConCausaLegitima

/-- Art. 1300 CC: el albaceazgo no es transmisible a los herederos del albacea. -/
def albaceazgoTransmisibleAHerederosArt1300 (_fallecioAlbacea : Bool) : Bool := false

/-- Art. 1301 CC: indelegabilidad del albaceazgo salvo facultad expresa; validez de mandatarios subordinados. -/
def delegacionAlbaceazgoPermitidaArt1301
    (facultadExpresaTestador soloMandatariosBajoOrdenes : Bool) : Bool :=
  facultadExpresaTestador || soloMandatariosBajoOrdenes

/-- Art. 1302 CC: responsabilidad solidaria de pluralidad de albaceas salvo exoneración o división de atribuciones. -/
def albaceasSonSolidariosArt1302
    (exoneradosPorTestador atribucionesDivididasPorTestadorOJuez : Bool) : Bool :=
  !exoneradosPorTestador && !atribucionesDivididasPorTestadorOJuez

/-- Art. 1303 CC: facultad judicial de dividir atribuciones en ventaja de la administración. -/
def procedeDivisionJudicialAtribucionesArt1303 (pedidoPorAlbaceaOInteresado ventajaAdministracion : Bool) : Bool :=
  pedidoPorAlbaceaOInteresado && ventajaAdministracion

/-- Art. 1304 CC: actuación de consuno con atribuciones comunes; autorización a obrar por separado
    no exonera solidaridad. -/
def actuacionConsunoRequeridaArt1304 (atribucionesComunes autorizadoObrarSeparadamente : Bool) : Bool :=
  atribucionesComunes && !autorizadoObrarSeparadamente

/-- Art. 1305 CC: deber de inventario solemne salvo dispensa unánime de herederos plenamente capaces. -/
def inventarioSolemneObligatorioAlbaceaArt1305 (todosHerederosCapacesDispensaUnanime : Bool) : Bool :=
  !todosHerederosCapacesDispensaUnanime

/-- Art. 1306 CC: publicidad de apertura y citación a acreedores por periódico o carteles en `3` parajes. -/
def minParajesCartelesArt1306 : Nat := 3

def publicidadAperturaAlbaceaValidaArt1306
    (publicadoEnPeriodicoCanton numParajesCartelesFijados : Nat) : Bool :=
  publicadoEnPeriodicoCanton == 1 || decide (numParajesCartelesFijados ≥ minParajesCartelesArt1306)

/-- Art. 1307 CC: deber del albacea de exigir lote o hijuela suficiente para deudas conocidas. -/
def debeExigirHijuelaDeudasArt1307 (existenDeudasConocidas : Bool) : Bool :=
  existenDeudasConocidas

/-- Art. 1308 CC: responsabilidad por perjuicios derivados de omitir publicidad e hijuela de deudas. -/
def responsablePorOmisionAvisosOHijuelaArt1308 (omitioDiligenciasArts1306_1307 irrogoPerjuicio : Bool) : Bool :=
  omitioDiligenciasArts1306_1307 && irrogoPerjuicio

/-- Art. 1309 CC: pago de deudas por el albacea con intervención de herederos presentes o curador. -/
def pagoDeudasPorAlbaceaValidoArt1309 (intervencionHerederosPresentesOCurador : Bool) : Bool :=
  intervencionHerederosPresentesOCurador

/-- Art. 1310 CC: acción expedita de los acreedores contra herederos si el albacea está en mora. -/
def acreedoresAccionanContraHerederosArt1310 (albaceaEnMoraDePagar : Bool) : Bool :=
  albaceaEnMoraDePagar

/-- Art. 1311 CC: facultad de herederos de pagar directamente legados salvo obra sometida a juicio del albacea. -/
def herederosPuedenPagarLegadoDirectoArt1311 (obraSometidaAJuicioAlbacea : Bool) : Bool :=
  !obraSometidaAJuicioAlbacea

/-- Art. 1312 CC: acción popular para exigir el cumplimiento de legados de beneficencia, piedad o utilidad pública. -/
def procedeAccionPublicaLegadoPioArt1312 (legadoBeneficenciaPiedadOUtilidadPublica : Bool) : Bool :=
  legadoBeneficenciaPiedadOUtilidadPublica

/-- Art. 1313 CC: exigencia de caución a obligados a entregar especies ante temor fundado de pérdida o deterioro. -/
def puedeExigirCaucionEspecieLegadaArt1313 (entregaNoInmediata temorFundadoPerdidaODeterioro : Bool) : Bool :=
  entregaNoInmediata && temorFundadoPerdidaODeterioro

/-- Art. 1314 CC: venta de muebles y subsidiariamente inmuebles para pago de deudas/legados salvo entrega
    de dinero por los herederos. -/
def ventaBienesAlbaceaProcedeArt1314
    (dineroInsuficiente anuenciaHerederosPresentes herederosEntreganDinero : Bool) : Bool :=
  dineroInsuficiente && anuenciaHerederosPresentes && !herederosEntreganDinero

/-- Art. 1316 CC: legitimación procesal limitada del albacea con intervención de herederos o curador. -/
def comparecenciaJudicialAlbaceaValidaArt1316
    (defiendeValidezOEjecutaDisposicion intervencionHerederosOCurador : Bool) : Bool :=
  defiendeValidezOEjecutaDisposicion && intervencionHerederosOCurador

/-- Art. 1317 CC: exención de caución para el albacea tenedor de bienes salvo justo temor (Art. 1318). -/
def albaceaTenedorExentoCaucionArt1317 (existeJustoTemorArt1318 : Bool) : Bool :=
  !existeJustoTemorArt1318

/-- Art. 1318 CC: derecho de herederos, legatarios o fideicomisarios a exigir seguridades por justo temor. -/
def procedeExigirSeguridadesAlbaceaArt1318 (justoTemorSobreSeguridadBienes : Bool) : Bool :=
  justoTemorSobreSeguridadBienes

/-- Art. 1319 CC: prohibición al testador de ampliar facultades o exonerar obligaciones del albacea. -/
def clausulaAmpliacionOExoneracionAlbaceaValidaArt1319 (_clausulaExoneratoria : Bool) : Bool := false

/-- Art. 1320 CC: el albacea responde hasta por culpa leve en el desempeño de su cargo. -/
def albaceaRespondePorCulpaLeveArt1320 (incurrioEnCulpaLeveOGrave : Bool) : Bool :=
  incurrioEnCulpaLeveOGrave

/-- Art. 1321 CC: remoción del albacea por culpa grave o dolo, e indignidad y restitución por dolo. -/
def evaluarRemocionAlbaceaArt1321 (huboDolo huboCulpaGrave : Bool) : SancionRemocionAlbaceaArt1321 :=
  if huboDolo then .removidoEIndignoConRestitucionPorDolo
  else if huboCulpaGrave then .removidoPorCulpaGrave
  else .sinRemocion

/-- Art. 1322 CC: prohibición absoluta de cumplir disposiciones contrarias a la ley bajo nulidad y dolo. -/
def ejecucionDisposicionLegalPermitidaArt1322 (contrariaALasLeyes : Bool) : Bool :=
  !contrariaALasLeyes

/-- Art. 1323 CC: remuneración supletoria del `4 %` (`400` bps) de los bienes administrados, dividida por
    igual entre albaceas, sin exceder la cuarta parte (`1/4`) de libre disposición del acervo total. -/
def porcentajeRemuneracionAlbaceaBpsArt1323 : PuntosBase := ⟨400⟩
def divisorCuartaLibreAlbaceaArt1323 : Nat := 4

def remuneracionTotalAlbaceasArt1323
    (bienesAdministrados acervoTotalBienes : CentavosUSD) : CentavosUSD :=
  let cuatroPorCiento := aplicarPuntosBase bienesAdministrados.valor porcentajeRemuneracionAlbaceaBpsArt1323
  let topeCuarta := acervoTotalBienes.valor / divisorCuartaLibreAlbaceaArt1323
  ⟨Nat.min cuatroPorCiento topeCuarta⟩

def remuneracionIndividualAlbaceaArt1323
    (bienesAdministrados acervoTotalBienes : CentavosUSD) (numAlbaceas : Nat) : CentavosUSD :=
  if numAlbaceas == 0 then ⟨0⟩
  else ⟨(remuneracionTotalAlbaceasArt1323 bienesAdministrados acervoTotalBienes).valor / numAlbaceas⟩

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % de las 110 unidades del Bloque12
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-1214", categoria := .regla_determinista, resumen := "Acrecimiento a legítimas rigorosas para formar legítimas efectivas sin cónyuge.", funcionesAsociadas := ["legitimaEfectivaArt1214"] }
  , { unidadId := "art-1215", categoria := .regla_determinista, resumen := "Inmunidad de la legítima rigorosa frente a condiciones, plazos, modos o gravámenes.", funcionesAsociadas := ["gravamenSobreAsignacionValidoArt1215"] }
  , { unidadId := "art-1216", categoria := .regla_determinista, resumen := "Imputación del exceso de legítimas a la cuarta de mejoras.", funcionesAsociadas := ["excesoLegitimaImputableAMejorasArt1216"] }
  , { unidadId := "art-1217", categoria := .regla_determinista, resumen := "Imputación preferente del sobrante de mejoras a la cuarta de libre disposición.", funcionesAsociadas := ["excesoMejorasALibreDisposicionArt1217"] }
  , { unidadId := "art-1218", categoria := .regla_determinista, resumen := "Distribución de la cuarta de mejoras y límite de gravámenes entre descendientes Art. 1026.", funcionesAsociadas := ["asignacionYGravamenMejoraValidosArt1218"] }
  , { unidadId := "art-1219", categoria := .regla_determinista, resumen := "Rebaja proporcional a prorrata cuando el caudal no alcanza para legítimas y mejoras.", funcionesAsociadas := ["montoRebajadoProrrataArt1219"] }
  , { unidadId := "art-1220", categoria := .regla_determinista, resumen := "Facultad indelegable de señalar especies para pago de legítima sin tasarlas.", funcionesAsociadas := ["senalamientoEspeciesLegitimaValidoArt1220"] }
  , { unidadId := "art-1221", categoria := .regla_derrotable, resumen := "Imputación de legados y donaciones a legítima excluyendo educación y costumbre.", funcionesAsociadas := ["montoImputableALegitimaArt1221"] }
  , { unidadId := "art-1222", categoria := .regla_determinista, resumen := "Inoponibilidad de acumulación de donaciones en provecho de acreedores o terceros.", funcionesAsociadas := ["aprovechaAcumulacionArt1222"] }
  , { unidadId := "art-1223", categoria := .regla_derrotable, resumen := "Resolución de donación a título de legítima e imputación subsidiaria por representación.", funcionesAsociadas := ["EfectoDonacionLegitimaFaltanteArt1223", "efectoDonacionALegitimaArt1223"] }
  , { unidadId := "art-1224", categoria := .regla_determinista, resumen := "Resolución de donación a título de mejora por falta o inexistencia de calidad Art. 1026.", funcionesAsociadas := ["seResuelveDonacionMejoraArt1224"] }
  , { unidadId := "art-1225", categoria := .regla_derrotable, resumen := "No imputación de donaciones hechas a terceros salvo representación del Art. 1223 inc. 3.", funcionesAsociadas := ["imputablePorTerceroALegitimaArt1225"] }
  , { unidadId := "art-1226", categoria := .regla_determinista, resumen := "Imputación de desembolsos útiles para pago de deudas del legitimario.", funcionesAsociadas := ["DestinoImputacionDesembolsoArt1226", "imputacionDesembolsoDeudasArt1226"] }
  , { unidadId := "art-1227", categoria := .regla_derrotable, resumen := "Pacto solemne válido de no disponer de cuarta de mejoras y nulidad de otros sobre sucesión futura.", funcionesAsociadas := ["pactoSucesionFuturaValidoArt1227"] }
  , { unidadId := "art-1228", categoria := .regla_determinista, resumen := "Atribución de frutos de cosas donadas a título de legítima o mejora.", funcionesAsociadas := ["frutosDonacionPertenecenDesdeEntregaArt1228"] }
  , { unidadId := "art-1229", categoria := .regla_determinista, resumen := "Conservación o restitución con compensación de especies donadas imputables.", funcionesAsociadas := ["debeRestituirOCompensarSaldoArt1229"] }
  , { unidadId := "art-1230", categoria := .definicion, resumen := "Definición de desheredamiento testamentario y sujeción a reglas legales.", funcionesAsociadas := ["desheredamientoConformeTituloArt1230"] }
  , { unidadId := "art-1231", categoria := .no_operativa, resumen := "Disposición declarada inconstitucional en el corpus oficial; sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-1232", categoria := .regla_derrotable, resumen := "Expresión específica y prueba judicial del desheredamiento salvo inacción de 4 años.", funcionesAsociadas := ["plazoReclamoLegitimaAniosArt1232", "desheredamientoExigePruebaJudicialArt1232"] }
  , { unidadId := "art-1233", categoria := .regla_derrotable, resumen := "Alcance del desheredamiento sobre asignaciones y donaciones excluyendo alimentos necesarios.", funcionesAsociadas := ["desheredamientoAfectaAlimentosNecesariosArt1233"] }
  , { unidadId := "art-1234", categoria := .regla_determinista, resumen := "Revocación formal del desheredamiento y exclusión de revocación tácita por reconciliación.", funcionesAsociadas := ["desheredamientoRevocadoArt1234"] }
  , { unidadId := "art-1235", categoria := .regla_determinista, resumen := "Invalidación exclusiva del testamento por revocación o caducidad de privilegiado.", funcionesAsociadas := ["testamentoPierdeValidezArt1235"] }
  , { unidadId := "art-1236", categoria := .regla_determinista, resumen := "Revocación de testamento solemne por privilegiado y efecto de su caducidad.", funcionesAsociadas := ["revocacionSubsisteArt1236"] }
  , { unidadId := "art-1237", categoria := .regla_derrotable, resumen := "No reviviscencia automática del primer testamento al revocar el segundo salvo voluntad contraria.", funcionesAsociadas := ["revivePrimerTestamentoArt1237"] }
  , { unidadId := "art-1238", categoria := .regla_determinista, resumen := "Subsistencia de disposiciones compatibles en testamentos sucesivos sin revocación expresa.", funcionesAsociadas := ["disposicionAnteriorSubsisteArt1238"] }
  , { unidadId := "art-1239", categoria := .regla_determinista, resumen := "Prescripción cuadrienal (4 años) de la acción de reforma de testamento.", funcionesAsociadas := ["plazoAccionReformaAniosArt1239", "accionReformaEnPlazoArt1239"] }
  , { unidadId := "art-1240", categoria := .regla_determinista, resumen := "Objeto de la acción de reforma y subsistencia de donaciones por desheredamiento indebido.", funcionesAsociadas := ["donacionesSubsistenPorReformaArt1240"] }
  , { unidadId := "art-1241", categoria := .regla_determinista, resumen := "Efectos de la preterición del legitimario pasado en silencio.", funcionesAsociadas := ["efectosPretericionArt1241"] }
  , { unidadId := "art-1242", categoria := .regla_determinista, resumen := "Contribución de legitimarios del mismo orden y grado en la reforma testamentaria.", funcionesAsociadas := ["obligadoContribuirIntegracionArt1242"] }
  , { unidadId := "art-1243", categoria := .regla_determinista, resumen := "Acción de reforma por disposición indebida de la cuarta de mejoras.", funcionesAsociadas := ["procedeReformaCuartaMejorasArt1243"] }
  , { unidadId := "art-1244", categoria := .regla_determinista, resumen := "Acción de reforma del cónyuge sobreviviente para integrar porción conyugal.", funcionesAsociadas := ["procedeReformaPorcionConyugalArt1244"] }
  , { unidadId := "art-1245", categoria := .regla_determinista, resumen := "Guarda bajo llave y sello hasta inventario solemne excluyendo muebles de uso cotidiano.", funcionesAsociadas := ["sujetoALlaveYSelloArt1245"] }
  , { unidadId := "art-1246", categoria := .regla_determinista, resumen := "Exhortos entre jueces para guarda y sellos de bienes en distintos cantones.", funcionesAsociadas := ["procedeExhortoGuardaSellosArt1246"] }
  , { unidadId := "art-1247", categoria := .regla_determinista, resumen := "Imputación de gastos de guarda, sellos e inventarios a la sucesión o parte específica.", funcionesAsociadas := ["costoGravaTodaSucesionArt1247"] }
  , { unidadId := "art-1248", categoria := .regla_derrotable, resumen := "Libertad de aceptar o repudiar y representación necesaria de incapaces.", funcionesAsociadas := ["aceptacionORepudiacionCapazArt1248"] }
  , { unidadId := "art-1249", categoria := .regla_determinista, resumen := "Oportunidad de delación para aceptar, repudiar tras muerte y nulidad de renuncia anticipada.", funcionesAsociadas := ["actoOportunoDelacionArt1249"] }
  , { unidadId := "art-1250", categoria := .regla_determinista, resumen := "Prohibición de aceptar o repudiar condicionalmente o a plazo.", funcionesAsociadas := ["aceptacionORepudiacionPuraValidaArt1250"] }
  , { unidadId := "art-1251", categoria := .regla_derrotable, resumen := "Indivisibilidad de la aceptación/repudiación salvo herederos por transmisión del Art. 999.", funcionesAsociadas := ["aceptacionParcialValidaArt1251"] }
  , { unidadId := "art-1252", categoria := .regla_derrotable, resumen := "Prohibición de repudiar asignación gravada aceptando otra salvo delación separada o facultad.", funcionesAsociadas := ["repudiarGravadaYAceptarOtraValidaArt1252"] }
  , { unidadId := "art-1253", categoria := .regla_determinista, resumen := "Aceptación tácita por venta, donación o transferencia del derecho sucesorio.", funcionesAsociadas := ["actoImplicaAceptacionPorTransferenciaArt1253"] }
  , { unidadId := "art-1254", categoria := .regla_determinista, resumen := "Sanción por sustracción sucesoria y restitución del duplo por el legatario.", funcionesAsociadas := ["factorDuploRestitucionLegatarioArt1254", "restitucionPorSustraccionLegatarioArt1254"] }
  , { unidadId := "art-1255", categoria := .regla_determinista, resumen := "Plazo de 40 días para deliberar, prorrogable hasta 1 año por causa grave.", funcionesAsociadas := ["plazoBaseDeclaracionDiasArt1255", "maxProrrogaDeclaracionAniosArt1255", "declaracionAsignatarioEnPlazoArt1255"] }
  , { unidadId := "art-1256", categoria := .regla_determinista, resumen := "Presunción legal de repudiación por mora en declarar.", funcionesAsociadas := ["moraEquivaleARepudiacionArt1256"] }
  , { unidadId := "art-1257", categoria := .regla_determinista, resumen := "Rescisión de aceptación por fuerza, dolo o lesión grave superior a la mitad.", funcionesAsociadas := ["divisorMitadLesionGraveArt1257", "esLesionGraveAceptacionArt1257", "rescisionAceptacionProcedeArt1257"] }
  , { unidadId := "art-1258", categoria := .regla_determinista, resumen := "Carácter excepcional y legalmente tasado de las presunciones de repudiación.", funcionesAsociadas := ["repudiacionPresumidaAdmisibleArt1258"] }
  , { unidadId := "art-1259", categoria := .regla_determinista, resumen := "Autorización judicial para repudiar universales, inmuebles o muebles mayores a USD 800 por incapaces.", funcionesAsociadas := ["umbralMueblesRepudiacionUSDArt1259", "repudiacionIncapazValidaArt1259"] }
  , { unidadId := "art-1260", categoria := .regla_determinista, resumen := "Rescisión de la repudiación restringida a fuerza o dolo.", funcionesAsociadas := ["rescisionRepudiacionProcedeArt1260"] }
  , { unidadId := "art-1261", categoria := .regla_determinista, resumen := "Subrogación de acreedores para aceptar por el deudor repudiante hasta sus créditos.", funcionesAsociadas := ["montoAceptacionAcreedoresArt1261"] }
  , { unidadId := "art-1262", categoria := .regla_determinista, resumen := "Retroactividad de efectos de aceptación o repudiación al momento de la delación.", funcionesAsociadas := ["efectosRetroactivosADelacionArt1262"] }
  , { unidadId := "art-1263", categoria := .regla_determinista, resumen := "Declaración de herencia yacente tras 15 días sin aceptación ni albacea tenedor.", funcionesAsociadas := ["plazoHerenciaYacenteDiasArt1263", "procedeDeclararHerenciaYacenteArt1263"] }
  , { unidadId := "art-1264", categoria := .definicion, resumen := "Distinción entre aceptación expresa y tácita de la herencia.", funcionesAsociadas := ["FormaAceptacionHerenciaArt1264", "calificarAceptacionHerenciaArt1264"] }
  , { unidadId := "art-1265", categoria := .definicion, resumen := "Presupuestos formales de toma del título de heredero.", funcionesAsociadas := ["tomaTituloDeHerederoArt1265"] }
  , { unidadId := "art-1266", categoria := .regla_determinista, resumen := "Exclusión de actos puramente conservativos o urgentes como aceptación tácita.", funcionesAsociadas := ["actoConservativoSuponeAceptacionArt1266"] }
  , { unidadId := "art-1267", categoria := .regla_derrotable, resumen := "Enajenación de efectos hereditarios como acto de heredero salvo autorización judicial.", funcionesAsociadas := ["enajenacionEsActoDeHerederoArt1267"] }
  , { unidadId := "art-1268", categoria := .regla_determinista, resumen := "Responsabilidad ilimitada o beneficiaria según existencia de inventario solemne previo.", funcionesAsociadas := ["ResponsabilidadHerederoInventarioArt1268", "responsabilidadPorActoHerederoArt1268"] }
  , { unidadId := "art-1269", categoria := .regla_determinista, resumen := "Oponibilidad general de la declaración judicial de heredero y modo de aceptación.", funcionesAsociadas := ["calidadHerederoOponibleADemasAcreedoresArt1269"] }
  , { unidadId := "art-1270", categoria := .definicion, resumen := "Definición del beneficio de inventario como tope de responsabilidad patrimonial.", funcionesAsociadas := ["limiteResponsabilidadBeneficioArt1270"] }
  , { unidadId := "art-1271", categoria := .regla_determinista, resumen := "Prevalencia del beneficio de inventario ante discrepancia entre coherederos.", funcionesAsociadas := ["todosObligadosABeneficioInventarioArt1271"] }
  , { unidadId := "art-1272", categoria := .regla_determinista, resumen := "Prohibición de orden pública al testador de vedar el beneficio de inventario.", funcionesAsociadas := ["prohibicionTestadorBeneficioValidaArt1272"] }
  , { unidadId := "art-1273", categoria := .regla_determinista, resumen := "Beneficio de inventario obligatorio para Estado, corporaciones públicas e incapaces.", funcionesAsociadas := ["requiereBeneficioObligatorioArt1273"] }
  , { unidadId := "art-1274", categoria := .regla_determinista, resumen := "Obligación de los herederos fiduciarios de aceptar con beneficio de inventario.", funcionesAsociadas := ["fiduciarioObligadoABeneficioArt1274"] }
  , { unidadId := "art-1275", categoria := .regla_determinista, resumen := "Vigencia de la facultad de inventario mientras no medie acto de heredero.", funcionesAsociadas := ["conservaFacultadBeneficioArt1275"] }
  , { unidadId := "art-1276", categoria := .no_operativa, resumen := "Remisión normativa pura sobre solemnidades de inventario al Título de tutores y COGEP.", funcionesAsociadas := [] }
  , { unidadId := "art-1277", categoria := .regla_determinista, resumen := "Inclusión de bienes sociales en el inventario ante continuación de sociedad.", funcionesAsociadas := ["incluirBienesSocialesEnInventarioArt1277"] }
  , { unidadId := "art-1278", categoria := .regla_determinista, resumen := "Enumeración taxativa de legitimados para asistir y observar el inventario.", funcionesAsociadas := ["LegitimadoInventarioArt1278", "legitimadoParaAsistirYReclamarInventarioArt1278"] }
  , { unidadId := "art-1279", categoria := .regla_determinista, resumen := "Pérdida del beneficio de inventario por ocultamiento doloso o deudas supuestas.", funcionesAsociadas := ["pierdeBeneficioPorMalaFeArt1279"] }
  , { unidadId := "art-1280", categoria := .regla_determinista, resumen := "Responsabilidad extendida a bienes sobrevenidos y su inventario complementario.", funcionesAsociadas := ["responsablePorBienesSobrevenidosArt1280"] }
  , { unidadId := "art-1281", categoria := .regla_derrotable, resumen := "Responsabilidad por créditos como cobrados salvo justificación y entrega de títulos.", funcionesAsociadas := ["exoneradoCreditoNoCobradoArt1281"] }
  , { unidadId := "art-1282", categoria := .regla_determinista, resumen := "Separación patrimonial y no confusión de deudas del heredero beneficiario.", funcionesAsociadas := ["seConfundenDeudasYCreditosBeneficiarioArt1282"] }
  , { unidadId := "art-1283", categoria := .regla_determinista, resumen := "Responsabilidad hasta por culpa leve del heredero beneficiario.", funcionesAsociadas := ["responsablePorDeterioroBeneficiarioArt1283"] }
  , { unidadId := "art-1284", categoria := .regla_determinista, resumen := "Exoneración por abandono de bienes y aprobación de cuenta administrativa.", funcionesAsociadas := ["exoneradoPorAbandonoArt1284"] }
  , { unidadId := "art-1285", categoria := .regla_determinista, resumen := "Liberación ulterior tras consumo de bienes y aprobación judicial de cuenta.", funcionesAsociadas := ["liberadoPorConsumoYAprobacionCuentaArt1285"] }
  , { unidadId := "art-1286", categoria := .regla_determinista, resumen := "Prueba de la excepción de bienes consumidos mediante cuenta documentada.", funcionesAsociadas := ["excepcionBienesConsumidosProbadaArt1286"] }
  , { unidadId := "art-1287", categoria := .regla_determinista, resumen := "Procedencia de la acción de petición de herencia contra ocupante como heredero.", funcionesAsociadas := ["procedePeticionHerenciaArt1287"] }
  , { unidadId := "art-1288", categoria := .regla_determinista, resumen := "Extensión objetiva de la petición de herencia a aumentos posteriores.", funcionesAsociadas := ["peticionIncluyeAumentosPosterioresArt1288"] }
  , { unidadId := "art-1289", categoria := .no_operativa, resumen := "Remisión normativa pura a reglas de acción reivindicatoria sobre frutos y mejoras.", funcionesAsociadas := [] }
  , { unidadId := "art-1290", categoria := .regla_determinista, resumen := "Responsabilidad diferenciada del ocupante de buena o mala fe por enajenaciones y deterioros.", funcionesAsociadas := ["montoIndemnizacionOcupanteArt1290"] }
  , { unidadId := "art-1291", categoria := .regla_determinista, resumen := "Acción reivindicatoria contra terceros no prescritos y complemento subsidiario.", funcionesAsociadas := ["procedeReivindicatoriaContraTercerosArt1291"] }
  , { unidadId := "art-1292", categoria := .regla_determinista, resumen := "Prescripción de petición de herencia: 15 años general y 5 años para heredero putativo.", funcionesAsociadas := ["plazoPeticionHerenciaAniosArt1292", "plazoPutativoHerenciaAniosArt1292", "peticionHerenciaPrescritaArt1292"] }
  , { unidadId := "art-1293", categoria := .definicion, resumen := "Definición de albacea o ejecutor testamentario.", funcionesAsociadas := ["esAlbaceaDesignadoArt1293"] }
  , { unidadId := "art-1294", categoria := .regla_determinista, resumen := "Atribución supletoria de ejecución testamentaria a los herederos.", funcionesAsociadas := ["ejecucionPerteneceAHerederosArt1294"] }
  , { unidadId := "art-1295", categoria := .regla_determinista, resumen := "Incapacidades del menor y supuestos de Arts. 518 y 519 para ser albacea.", funcionesAsociadas := ["capazParaSerAlbaceaArt1295"] }
  , { unidadId := "art-1296", categoria := .regla_determinista, resumen := "Terminación del albaceazgo por incapacidad superveniente.", funcionesAsociadas := ["terminaAlbaceazgoPorIncapacidadArt1296"] }
  , { unidadId := "art-1297", categoria := .regla_mixta, resumen := "Plazo judicial razonable ampliable por una sola vez y caducidad por mora del albacea.", funcionesAsociadas := ["maxAmpliacionesPlazoAlbaceaArt1297", "ampliacionYEstadoNombramientoAlbaceaArt1297"] }
  , { unidadId := "art-1298", categoria := .regla_derrotable, resumen := "Indignidad por rechazo injustificado del albaceazgo salvo inconveniente grave.", funcionesAsociadas := ["rechazoAlbaceazgoCausaIndignidadArt1298"] }
  , { unidadId := "art-1299", categoria := .regla_determinista, resumen := "Deber de evacuar tras aceptar y privación proporcional por dimisión legítima.", funcionesAsociadas := ["dimisionAlbaceaPrivaParteRecompensaArt1299"] }
  , { unidadId := "art-1300", categoria := .regla_determinista, resumen := "Intransmisibilidad absoluta del albaceazgo a los herederos.", funcionesAsociadas := ["albaceazgoTransmisibleAHerederosArt1300"] }
  , { unidadId := "art-1301", categoria := .regla_derrotable, resumen := "Indelegabilidad salvo facultad expresa y autorización de mandatarios subordinados.", funcionesAsociadas := ["delegacionAlbaceazgoPermitidaArt1301"] }
  , { unidadId := "art-1302", categoria := .regla_derrotable, resumen := "Responsabilidad solidaria de albaceas plurales salvo exoneración o división.", funcionesAsociadas := ["albaceasSonSolidariosArt1302"] }
  , { unidadId := "art-1303", categoria := .regla_determinista, resumen := "División judicial de atribuciones entre albaceas en ventaja de la administración.", funcionesAsociadas := ["procedeDivisionJudicialAtribucionesArt1303"] }
  , { unidadId := "art-1304", categoria := .regla_derrotable, resumen := "Actuación de consuno con atribuciones comunes sin exonerar solidaridad si obran separados.", funcionesAsociadas := ["actuacionConsunoRequeridaArt1304"] }
  , { unidadId := "art-1305", categoria := .regla_derrotable, resumen := "Deberes de guarda e inventario solemne salvo dispensa unánime de herederos capaces.", funcionesAsociadas := ["inventarioSolemneObligatorioAlbaceaArt1305"] }
  , { unidadId := "art-1306", categoria := .regla_determinista, resumen := "Avisos de apertura y citación a acreedores por periódico o carteles en 3 parajes.", funcionesAsociadas := ["minParajesCartelesArt1306", "publicidadAperturaAlbaceaValidaArt1306"] }
  , { unidadId := "art-1307", categoria := .regla_determinista, resumen := "Obligación de exigir hijuela o lote suficiente para deudas conocidas.", funcionesAsociadas := ["debeExigirHijuelaDeudasArt1307"] }
  , { unidadId := "art-1308", categoria := .regla_determinista, resumen := "Responsabilidad por daños causados a acreedores por omisión de avisos o hijuela.", funcionesAsociadas := ["responsablePorOmisionAvisosOHijuelaArt1308"] }
  , { unidadId := "art-1309", categoria := .regla_determinista, resumen := "Pago de deudas hereditarias con intervención de herederos o curador.", funcionesAsociadas := ["pagoDeudasPorAlbaceaValidoArt1309"] }
  , { unidadId := "art-1310", categoria := .regla_determinista, resumen := "Acción expedita de acreedores contra herederos ante mora del albacea.", funcionesAsociadas := ["acreedoresAccionanContraHerederosArt1310"] }
  , { unidadId := "art-1311", categoria := .regla_derrotable, resumen := "Pago directo de legados por herederos salvo obra sometida a juicio del albacea.", funcionesAsociadas := ["herederosPuedenPagarLegadoDirectoArt1311"] }
  , { unidadId := "art-1312", categoria := .regla_determinista, resumen := "Acción pública para cumplimiento de legados de beneficencia, piedad o utilidad.", funcionesAsociadas := ["procedeAccionPublicaLegadoPioArt1312"] }
  , { unidadId := "art-1313", categoria := .regla_determinista, resumen := "Facultad de exigir caución ante temor fundado de pérdida de especies legadas.", funcionesAsociadas := ["puedeExigirCaucionEspecieLegadaArt1313"] }
  , { unidadId := "art-1314", categoria := .regla_determinista, resumen := "Venta de bienes para deudas o legados con anuencia de herederos y derecho de oposición.", funcionesAsociadas := ["ventaBienesAlbaceaProcedeArt1314"] }
  , { unidadId := "art-1315", categoria := .no_operativa, resumen := "Remisión normativa pura a las prohibiciones de los Arts. 419 y 437.", funcionesAsociadas := [] }
  , { unidadId := "art-1316", categoria := .regla_determinista, resumen := "Comparecencia judicial limitada del albacea con intervención de herederos o curador.", funcionesAsociadas := ["comparecenciaJudicialAlbaceaValidaArt1316"] }
  , { unidadId := "art-1317", categoria := .regla_derrotable, resumen := "Tenencia de bienes por albacea con exención de caución salvo justo temor.", funcionesAsociadas := ["albaceaTenedorExentoCaucionArt1317"] }
  , { unidadId := "art-1318", categoria := .regla_determinista, resumen := "Exigencia de seguridades al albacea tenedor ante justo temor.", funcionesAsociadas := ["procedeExigirSeguridadesAlbaceaArt1318"] }
  , { unidadId := "art-1319", categoria := .regla_determinista, resumen := "Carácter de orden público de facultades y obligaciones del albacea.", funcionesAsociadas := ["clausulaAmpliacionOExoneracionAlbaceaValidaArt1319"] }
  , { unidadId := "art-1320", categoria := .regla_determinista, resumen := "Responsabilidad del albacea hasta por culpa leve.", funcionesAsociadas := ["albaceaRespondePorCulpaLeveArt1320"] }
  , { unidadId := "art-1321", categoria := .regla_determinista, resumen := "Remoción por culpa grave o dolo e indignidad con restitución por dolo.", funcionesAsociadas := ["SancionRemocionAlbaceaArt1321", "evaluarRemocionAlbaceaArt1321"] }
  , { unidadId := "art-1322", categoria := .regla_determinista, resumen := "Prohibición de ejecutar disposiciones ilegales bajo sanción de nulidad y dolo.", funcionesAsociadas := ["ejecucionDisposicionLegalPermitidaArt1322"] }
  , { unidadId := "art-1323", categoria := .regla_determinista, resumen := "Remuneración supletoria del 4 % dividida por igual con tope en la cuarta de libre disposición.", funcionesAsociadas := ["porcentajeRemuneracionAlbaceaBpsArt1323", "divisorCuartaLibreAlbaceaArt1323", "remuneracionTotalAlbaceasArt1323", "remuneracionIndividualAlbaceaArt1323"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cc_b12_legitima_rigorosa_sin_gravamenes_art1215 :
    ∀ (e c : Bool),
      gravamenSobreAsignacionValidoArt1215 true e c = false := by
  intro e c
  rfl

theorem thm_cc_b12_reconciliation_no_revoca_desheredamiento_art1234 :
    desheredamientoRevocadoArt1234 false = false := by
  rfl

theorem thm_cc_b12_albaceazgo_intransmisible_y_testador_no_exonera_art1300_1319 :
    ∀ (b : Bool),
      albaceazgoTransmisibleAHerederosArt1300 b = false ∧
      clausulaAmpliacionOExoneracionAlbaceaValidaArt1319 b = false := by
  intro b
  exact ⟨rfl, rfl⟩

theorem thm_cc_b12_beneficio_inventario_acotado_por_bienes_art1270 :
    ∀ (d v : CentavosUSD),
      (limiteResponsabilidadBeneficioArt1270 d v).valor ≤ v.valor ∧
      (limiteResponsabilidadBeneficioArt1270 d v).valor ≤ d.valor := by
  intro d v
  unfold limiteResponsabilidadBeneficioArt1270
  exact ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩

theorem thm_cc_b12_remuneracion_albacea_acotada_por_cuarta_libre_art1323 :
    ∀ (b a : CentavosUSD),
      (remuneracionTotalAlbaceasArt1323 b a).valor * 4 ≤ a.valor := by
  intro b a
  unfold remuneracionTotalAlbaceasArt1323 divisorCuartaLibreAlbaceaArt1323
  have h1 : (remuneracionTotalAlbaceasArt1323 b a).valor ≤ a.valor / 4 := by
    unfold remuneracionTotalAlbaceasArt1323 divisorCuartaLibreAlbaceaArt1323
    exact Nat.min_le_right _ _
  have h2 : (a.valor / 4) * 4 ≤ a.valor := Nat.div_mul_le_self a.valor 4
  exact Nat.le_trans (Nat.mul_le_mul_right 4 h1) h2

theorem thm_cc_b12_legitima_efectiva_no_disminuye_art1214 :
    ∀ (r p : CentavosUSD) (c : Bool),
      r.valor ≤ (legitimaEfectivaArt1214 r p c).valor := by
  intro r p c
  unfold legitimaEfectivaArt1214
  cases c
  · exact Nat.le_add_right _ _
  · simp

theorem thm_cc_b12_remocion_dolo_incluye_indignidad_art1321 :
    ∀ (g : Bool),
      evaluarRemocionAlbaceaArt1321 true g = .removidoEIndignoConRestitucionPorDolo := by
  intro g
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    legitimaEfectivaArt1214 ⟨1000⟩ ⟨500⟩ false = ⟨1500⟩ ∧
    legitimaEfectivaArt1214 ⟨1000⟩ ⟨500⟩ true = ⟨1000⟩ ∧
    gravamenSobreAsignacionValidoArt1215 false false true = true ∧
    excesoLegitimaImputableAMejorasArt1216 ⟨600⟩ ⟨500⟩ = ⟨100⟩ ∧
    excesoMejorasALibreDisposicionArt1217 ⟨350⟩ ⟨250⟩ = ⟨100⟩ ∧
    asignacionYGravamenMejoraValidosArt1218 true true = true ∧
    asignacionYGravamenMejoraValidosArt1218 true false = false ∧
    montoRebajadoProrrataArt1219 ⟨400⟩ ⟨500⟩ ⟨0⟩ = ⟨0⟩ ∧
    montoRebajadoProrrataArt1219 ⟨400⟩ ⟨1000⟩ ⟨800⟩ = ⟨400⟩ ∧
    montoRebajadoProrrataArt1219 ⟨400⟩ ⟨500⟩ ⟨1000⟩ = ⟨200⟩ ∧
    senalamientoEspeciesLegitimaValidoArt1220 false false = true ∧
    senalamientoEspeciesLegitimaValidoArt1220 true false = false ∧
    montoImputableALegitimaArt1221 ⟨500⟩ false false = ⟨500⟩ ∧
    montoImputableALegitimaArt1221 ⟨500⟩ true false = ⟨0⟩ ∧
    aprovechaAcumulacionArt1222 true = true ∧
    aprovechaAcumulacionArt1222 false = false ∧
    efectoDonacionALegitimaArt1223 true false = .validaParaDonatario ∧
    efectoDonacionALegitimaArt1223 false true = .imputadaARepresentantesArt1026 ∧
    efectoDonacionALegitimaArt1223 false false = .resueltaTotalmente ∧
    seResuelveDonacionMejoraArt1224 false = true ∧
    imputablePorTerceroALegitimaArt1225 false = false ∧
    imputacionDesembolsoDeudasArt1226 false false false = none ∧
    imputacionDesembolsoDeudasArt1226 true false false = some .imputadoALegitima ∧
    imputacionDesembolsoDeudasArt1226 true true true = some .imputadoACuotaMejoraYRestoMejora ∧
    imputacionDesembolsoDeudasArt1226 true true false = some .consideradoMejoraExpresa ∧
    pactoSucesionFuturaValidoArt1227 true true true = true ∧
    pactoSucesionFuturaValidoArt1227 true false true = false ∧
    frutosDonacionPertenecenDesdeEntregaArt1228 false true = true ∧
    debeRestituirOCompensarSaldoArt1229 ⟨600⟩ ⟨400⟩ = (false, ⟨200⟩) ∧
    debeRestituirOCompensarSaldoArt1229 ⟨400⟩ ⟨600⟩ = (true, ⟨200⟩) ∧
    desheredamientoConformeTituloArt1230 true true true = true := by
  decide

example :
    desheredamientoExigePruebaJudicialArt1232 true ⟨3⟩ = true ∧
    desheredamientoExigePruebaJudicialArt1232 true ⟨4⟩ = true ∧
    desheredamientoExigePruebaJudicialArt1232 true ⟨5⟩ = false ∧
    desheredamientoAfectaAlimentosNecesariosArt1233 true false = true ∧
    desheredamientoAfectaAlimentosNecesariosArt1233 false false = false ∧
    desheredamientoRevocadoArt1234 true = true ∧
    testamentoPierdeValidezArt1235 false true = true ∧
    revocacionSubsisteArt1236 true true = false ∧
    revocacionSubsisteArt1236 true false = true ∧
    revivePrimerTestamentoArt1237 false = false ∧
    disposicionAnteriorSubsisteArt1238 false false = true ∧
    accionReformaEnPlazoArt1239 ⟨3⟩ = true ∧
    accionReformaEnPlazoArt1239 ⟨4⟩ = true ∧
    accionReformaEnPlazoArt1239 ⟨5⟩ = false ∧
    donacionesSubsistenPorReformaArt1240 true = true ∧
    efectosPretericionArt1241 true true = (true, true) ∧
    obligadoContribuirIntegracionArt1242 true = true ∧
    procedeReformaCuartaMejorasArt1243 true true = true ∧
    procedeReformaPorcionConyugalArt1244 true = true ∧
    sujetoALlaveYSelloArt1245 true = false ∧
    sujetoALlaveYSelloArt1245 false = true ∧
    procedeExhortoGuardaSellosArt1246 true = true ∧
    costoGravaTodaSucesionArt1247 false = true ∧
    aceptacionORepudiacionCapazArt1248 false true = true ∧
    aceptacionORepudiacionCapazArt1248 false false = false ∧
    actoOportunoDelacionArt1249 true true true true = false ∧
    actoOportunoDelacionArt1249 true false true false = false ∧
    actoOportunoDelacionArt1249 true true true false = true ∧
    actoOportunoDelacionArt1249 false false true false = true ∧
    aceptacionORepudiacionPuraValidaArt1250 false false = true ∧
    aceptacionORepudiacionPuraValidaArt1250 true false = false ∧
    aceptacionParcialValidaArt1251 true true = true ∧
    aceptacionParcialValidaArt1251 false true = false ∧
    repudiarGravadaYAceptarOtraValidaArt1252 false true = true ∧
    actoImplicaAceptacionPorTransferenciaArt1253 true = true := by
  decide

example :
    restitucionPorSustraccionLegatarioArt1254 ⟨150⟩ false = ⟨300⟩ ∧
    restitucionPorSustraccionLegatarioArt1254 ⟨150⟩ true = ⟨0⟩ ∧
    declaracionAsignatarioEnPlazoArt1255 ⟨39⟩ false ⟨0⟩ = true ∧
    declaracionAsignatarioEnPlazoArt1255 ⟨40⟩ false ⟨0⟩ = true ∧
    declaracionAsignatarioEnPlazoArt1255 ⟨41⟩ false ⟨0⟩ = false ∧
    declaracionAsignatarioEnPlazoArt1255 ⟨100⟩ true ⟨1⟩ = true ∧
    declaracionAsignatarioEnPlazoArt1255 ⟨100⟩ true ⟨2⟩ = false ∧
    moraEquivaleARepudiacionArt1256 true = true ∧
    esLesionGraveAceptacionArt1257 ⟨49⟩ ⟨100⟩ = false ∧
    esLesionGraveAceptacionArt1257 ⟨50⟩ ⟨100⟩ = false ∧
    esLesionGraveAceptacionArt1257 ⟨51⟩ ⟨100⟩ = true ∧
    rescisionAceptacionProcedeArt1257 false true = true ∧
    repudiacionPresumidaAdmisibleArt1258 false = false ∧
    repudiacionIncapazValidaArt1259 false ⟨799⟩ false = true ∧
    repudiacionIncapazValidaArt1259 false ⟨800⟩ false = true ∧
    repudiacionIncapazValidaArt1259 false ⟨801⟩ false = false ∧
    repudiacionIncapazValidaArt1259 false ⟨801⟩ true = true ∧
    rescisionRepudiacionProcedeArt1260 true = true ∧
    montoAceptacionAcreedoresArt1261 true ⟨500⟩ ⟨300⟩ = ⟨300⟩ ∧
    montoAceptacionAcreedoresArt1261 false ⟨500⟩ ⟨300⟩ = ⟨0⟩ ∧
    efectosRetroactivosADelacionArt1262 true = true ∧
    procedeDeclararHerenciaYacenteArt1263 ⟨14⟩ false false = false ∧
    procedeDeclararHerenciaYacenteArt1263 ⟨15⟩ false false = false ∧
    procedeDeclararHerenciaYacenteArt1263 ⟨16⟩ false false = true ∧
    procedeDeclararHerenciaYacenteArt1263 ⟨20⟩ true false = false ∧
    calificarAceptacionHerenciaArt1264 true false = .expresaPorTitulo ∧
    calificarAceptacionHerenciaArt1264 false true = .tacitaPorActoNecesario ∧
    calificarAceptacionHerenciaArt1264 false false = .ningunaAun ∧
    tomaTituloDeHerederoArt1265 true false = true ∧
    actoConservativoSuponeAceptacionArt1266 true = false ∧
    enajenacionEsActoDeHerederoArt1267 false = true ∧
    responsabilidadPorActoHerederoArt1268 false = .ilimitadaAProrrata ∧
    responsabilidadPorActoHerederoArt1268 true = .limitadaBeneficioInventario ∧
    calidadHerederoOponibleADemasAcreedoresArt1269 true = true := by
  decide

example :
    limiteResponsabilidadBeneficioArt1270 ⟨800⟩ ⟨500⟩ = ⟨500⟩ ∧
    todosObligadosABeneficioInventarioArt1271 true = true ∧
    prohibicionTestadorBeneficioValidaArt1272 true = false ∧
    requiereBeneficioObligatorioArt1273 true false = true ∧
    fiduciarioObligadoABeneficioArt1274 true = true ∧
    conservaFacultadBeneficioArt1275 false = true ∧
    incluirBienesSocialesEnInventarioArt1277 true = true ∧
    legitimadoParaAsistirYReclamarInventarioArt1278 .acreedorConTitulo = true ∧
    pierdeBeneficioPorMalaFeArt1279 false true = true ∧
    responsablePorBienesSobrevenidosArt1280 true = true ∧
    exoneradoCreditoNoCobradoArt1281 true true = true ∧
    exoneradoCreditoNoCobradoArt1281 true false = false ∧
    seConfundenDeudasYCreditosBeneficiarioArt1282 true = false ∧
    responsablePorDeterioroBeneficiarioArt1283 true = true ∧
    exoneradoPorAbandonoArt1284 true true = true ∧
    liberadoPorConsumoYAprobacionCuentaArt1285 true true = true ∧
    excepcionBienesConsumidosProbadaArt1286 true = true ∧
    procedePeticionHerenciaArt1287 true true = true ∧
    peticionIncluyeAumentosPosterioresArt1288 true = true ∧
    montoIndemnizacionOcupanteArt1290 true ⟨1000⟩ ⟨200⟩ = ⟨1000⟩ ∧
    montoIndemnizacionOcupanteArt1290 false ⟨1000⟩ ⟨200⟩ = ⟨200⟩ ∧
    procedeReivindicatoriaContraTercerosArt1291 true true = true ∧
    peticionHerenciaPrescritaArt1292 false ⟨14⟩ = false ∧
    peticionHerenciaPrescritaArt1292 false ⟨15⟩ = true ∧
    peticionHerenciaPrescritaArt1292 false ⟨16⟩ = true ∧
    peticionHerenciaPrescritaArt1292 true ⟨4⟩ = false ∧
    peticionHerenciaPrescritaArt1292 true ⟨5⟩ = true ∧
    peticionHerenciaPrescritaArt1292 true ⟨6⟩ = true := by
  decide

example :
    esAlbaceaDesignadoArt1293 true = true ∧
    ejecucionPerteneceAHerederosArt1294 false = true ∧
    capazParaSerAlbaceaArt1295 false false = true ∧
    capazParaSerAlbaceaArt1295 true false = false ∧
    terminaAlbaceazgoPorIncapacidadArt1296 true = true ∧
    ampliacionYEstadoNombramientoAlbaceaArt1297 0 false = (true, false) ∧
    ampliacionYEstadoNombramientoAlbaceaArt1297 1 false = (true, false) ∧
    ampliacionYEstadoNombramientoAlbaceaArt1297 2 false = (false, false) ∧
    rechazoAlbaceazgoCausaIndignidadArt1298 true false = true ∧
    rechazoAlbaceazgoCausaIndignidadArt1298 true true = false ∧
    dimisionAlbaceaPrivaParteRecompensaArt1299 true = true ∧
    albaceazgoTransmisibleAHerederosArt1300 true = false ∧
    delegacionAlbaceazgoPermitidaArt1301 false true = true ∧
    albaceasSonSolidariosArt1302 false false = true ∧
    procedeDivisionJudicialAtribucionesArt1303 true true = true ∧
    actuacionConsunoRequeridaArt1304 true false = true ∧
    inventarioSolemneObligatorioAlbaceaArt1305 false = true ∧
    publicidadAperturaAlbaceaValidaArt1306 1 0 = true ∧
    publicidadAperturaAlbaceaValidaArt1306 0 2 = false ∧
    publicidadAperturaAlbaceaValidaArt1306 0 3 = true ∧
    publicidadAperturaAlbaceaValidaArt1306 0 4 = true ∧
    debeExigirHijuelaDeudasArt1307 true = true ∧
    responsablePorOmisionAvisosOHijuelaArt1308 true true = true ∧
    pagoDeudasPorAlbaceaValidoArt1309 true = true ∧
    acreedoresAccionanContraHerederosArt1310 true = true ∧
    herederosPuedenPagarLegadoDirectoArt1311 false = true ∧
    procedeAccionPublicaLegadoPioArt1312 true = true ∧
    puedeExigirCaucionEspecieLegadaArt1313 true true = true ∧
    ventaBienesAlbaceaProcedeArt1314 true true false = true ∧
    comparecenciaJudicialAlbaceaValidaArt1316 true true = true ∧
    albaceaTenedorExentoCaucionArt1317 false = true ∧
    procedeExigirSeguridadesAlbaceaArt1318 true = true ∧
    clausulaAmpliacionOExoneracionAlbaceaValidaArt1319 true = false ∧
    albaceaRespondePorCulpaLeveArt1320 true = true ∧
    evaluarRemocionAlbaceaArt1321 false true = .removidoPorCulpaGrave ∧
    evaluarRemocionAlbaceaArt1321 false false = .sinRemocion ∧
    ejecucionDisposicionLegalPermitidaArt1322 false = true ∧
    remuneracionTotalAlbaceasArt1323 ⟨10000⟩ ⟨4000⟩ = ⟨400⟩ ∧
    remuneracionTotalAlbaceasArt1323 ⟨10000⟩ ⟨1200⟩ = ⟨300⟩ ∧
    remuneracionIndividualAlbaceaArt1323 ⟨10000⟩ ⟨4000⟩ 0 = ⟨0⟩ ∧
    remuneracionIndividualAlbaceaArt1323 ⟨10000⟩ ⟨4000⟩ 2 = ⟨200⟩ := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoCivil.Bloque12
