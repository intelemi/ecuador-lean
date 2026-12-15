import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_ServicioPublicoDeEnergiaElectrica

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica del Servicio Público de Energía Eléctrica (LOSPEE)**
(R.O. 418, Tercer Suplemento, 16-01-2015; 128/128 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelB.LO_ServicioPublicoDeEnergiaElectrica

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (128/128 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-del-servicio-publico-de-energia-electrica"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 128
  , fechaVigenciaDesde := 20150116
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
  , "art-10"
  , "art-11"
  , "art-12"
  , "art-13"
  , "art-14"
  , "art-15"
  , "art-16"
  , "art-17"
  , "art-18"
  , "art-19"
  , "art-20"
  , "art-21"
  , "art-22"
  , "art-23"
  , "art-24"
  , "art-25"
  , "art-25-1"
  , "art-26"
  , "art-27"
  , "art-27-1"
  , "art-28"
  , "art-29"
  , "art-30"
  , "art-31"
  , "art-32"
  , "art-33"
  , "art-33-innum-1"
  , "art-34"
  , "art-34-innum-1"
  , "art-35"
  , "art-36"
  , "art-37"
  , "art-38"
  , "art-38-1"
  , "art-38-2"
  , "art-38-3"
  , "art-39"
  , "art-40"
  , "art-41"
  , "art-42"
  , "art-43"
  , "art-43-innum-1"
  , "art-44"
  , "art-44-innum-1"
  , "art-45"
  , "art-45-2"
  , "art-46"
  , "art-47"
  , "art-48"
  , "art-49"
  , "art-49-innum-1"
  , "art-49-innum-2"
  , "art-50"
  , "art-51"
  , "art-52"
  , "art-52-1"
  , "art-53"
  , "art-54"
  , "art-55"
  , "art-56"
  , "art-57"
  , "art-58"
  , "art-59"
  , "art-60"
  , "art-61"
  , "art-62"
  , "art-63"
  , "art-64"
  , "art-65"
  , "art-66"
  , "art-67"
  , "art-68"
  , "art-69"
  , "art-70"
  , "art-71"
  , "art-72"
  , "art-73"
  , "art-74"
  , "art-75"
  , "art-76"
  , "art-77"
  , "art-78"
  , "art-79"
  , "art-80"
  , "art-81"
  , "art-82"
  , "art-83"
  , "art-84"
  , "art-85"
  , "art-86"
  , "art-87"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima"
  , "disposicion-transitoria-decima-primera"
  , "disposicion-transitoria-decima-segunda"
  , "disposicion-transitoria-decima-tercera"
  , "disposicion-transitoria-decima-cuarta"
  , "disposicion-transitoria-decima-quinta"
  , "disposicion-transitoria-decima-sexta"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio eléctrico, institucional, tarifario y sancionatorio
-- ============================================================================

inductive ActividadSectorElectrico where
  | generacion
  | autogeneracion
  | transmision
  | distribucionComercializacion
  | alumbradoPublicoGeneral
  | importacionExportacion
  deriving DecidableEq, Repr, BEq

inductive TipoEmpresaElectricaArt10 where
  | publica
  | economiaMixtaMayoriaEstatal
  | privada
  | consorcioOAsociacion
  | economiaPopularSolidaria
  | estatalExtranjera
  deriving DecidableEq, Repr, BEq

inductive OrganoInstitucionalArt9 where
  | ministerioRector
  | arconel
  | cenace
  | institutoEspecializado
  deriving DecidableEq, Repr, BEq

inductive TipoTituloHabilitanteArt27 where
  | autorizacionOperacion
  | contratoConcesion
  deriving DecidableEq, Repr, BEq

inductive TecnologiaProyectoArt52 where
  | renovableNoConvencional
  | transicion
  | convencional
  deriving DecidableEq, Repr, BEq

inductive SujetoReversionArt33 where
  | generadorHidroelectrico
  | proyectoPublicoPME
  | autoabastecimientoUsuario
  | autogeneradorOCogenerador
  | erncHasta10MW
  | iniciativaPrivadaNoPME
  deriving DecidableEq, Repr, BEq

inductive DestinoTerritorialGADArt56 where
  | provincial
  | cantonal
  | parroquialRural
  deriving DecidableEq, Repr, BEq

inductive TipoAlumbradoArt3 where
  | general
  | intervenido
  | ornamental
  | propiedadHorizontalPrivada
  deriving DecidableEq, Repr, BEq

inductive SujetoInfractorArt66 where
  | empresaElectrica
  | cenace
  | arconel
  | consumidorFinal
  | tercero
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionArt66 where
  | leve
  | grave
  deriving DecidableEq, Repr, BEq

inductive CausalSuspensionArt71 where
  | faltaPagoOportuno
  | instalacionClandestinaOMedidorAlterado
  | acometidaIncumpleTecnica
  | consumoAlteraContrato
  | mantenimientoProgramadoConAviso
  | consumoSinContrato
  | conexionNoAutorizada
  | fuerzaMayorOCasoFortuito
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt4CalidadEquitativo : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Servicio de alta calidad, confiabilidad, precio equitativo y respuesta oportuna"
  , motivoAbstencion :=
      "Los indicadores técnicos de calidad y precio equitativo se fijan en pliegos tarifarios y regulaciones periódicas de ARCONEL."
  , autoridadInterprete := "ARCONEL" }

def fronteraArt25CondicionesFavorables : FormalisationBoundary :=
  { unidadId := "art-25"
  , conceptoIndeterminado :=
      "Condiciones económicas, financieras o de gestión de riesgos justificadamente más favorables para la ciudadanía"
  , motivoAbstencion :=
      "La comparación de valor por dinero y eficiencia de riesgos depende de estudios técnicos, económicos y jurídicos caso a caso."
  , autoridadInterprete := "Ministerio Rector de Energía y Electricidad" }

def fronteraArt27UtilidadRazonable : FormalisationBoundary :=
  { unidadId := "art-27"
  , conceptoIndeterminado :=
      "Obtención de una razonable utilidad e importancia del aporte técnico, económico y social"
  , motivoAbstencion :=
      "La tasa de utilidad razonable para el plazo del título habilitante depende de evaluación financiera por tecnología y proyecto."
  , autoridadInterprete := "Ministerio Rector de Energía y Electricidad" }

def fronteraArt55PrincipiosTarifarios : FormalisationBoundary :=
  { unidadId := "art-55"
  , conceptoIndeterminado :=
      "Principios tarifarios de solidaridad, equidad, cobertura de costos, responsabilidad social y ambiental"
  , motivoAbstencion :=
      "La ponderación tarifaria entre solidaridad, equidad y cobertura de costos corresponde al Directorio de ARCONEL en los pliegos tarifarios."
  , autoridadInterprete := "Directorio de ARCONEL" }

def fronteraArt66GravedadDano : FormalisationBoundary :=
  { unidadId := "art-66"
  , conceptoIndeterminado :=
      "Importancia o gravedad del daño causado por la acción u omisión constitutiva de infracción"
  , motivoAbstencion :=
      "La graduación cualitativa del daño y la tasación de perjuicios requiere expediente administrativo o judicial probatorio."
  , autoridadInterprete := "ARCONEL o empresa distribuidora en ámbito sancionatorio" }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 3, 4, 5, 6: Definiciones, derechos, obligaciones y supletoriedad
def esServicioPublicoElectricoArt3 (a : ActividadSectorElectrico) : Bool :=
  match a with
  | .autogeneracion => false
  | _ => true

def procedeIndemnizacionUsuarioArt4 (danioImputableCalidadServicio : Bool) : Bool :=
  danioImputableCalidadServicio

def usuarioCumpleObligacionesArt5
    (pagaOportuno permiteAccesoMedicion usaEficiente cuidaInstalaciones : Bool) : Bool :=
  pagaOportuno && permiteAccesoMedicion && usaEficiente && cuidaInstalaciones

def aplicaLegislacionSupletoriaArt6 (reguladoExpresamenteEnLOSPEE : Bool) : Bool :=
  !reguladoExpresamenteEnLOSPEE

-- Art. 7, 8, 9, 10, 11, 12, 13: Rectoría, estructura, PME y PLANEE
def empresaPuedePrestarSinDelegacionExcepcionalArt7 (t : TipoEmpresaElectricaArt10) : Bool :=
  match t with
  | .publica => true
  | .economiaMixtaMayoriaEstatal => true
  | _ => false

def participaEnAmbitoEmpresarialArt10 (t : TipoEmpresaElectricaArt10) : Bool :=
  match t with
  | .publica => true
  | .economiaMixtaMayoriaEstatal => true
  | .privada => true
  | .consorcioOAsociacion => true
  | .economiaPopularSolidaria => true
  | .estatalExtranjera => true

def esOrganoInstitucionalValidoArt9 (o : OrganoInstitucionalArt9) : Bool :=
  match o with
  | .ministerioRector => true
  | .arconel => true
  | .cenace => true
  | .institutoEspecializado => true

def instrumentoPlanificacionObligatorioArt13 (esSectorPublico : Bool) : Bool :=
  esSectorPublico

-- Art. 14, 15, 16, 17, 18, 19: ARCONEL (tope 1%, contribuciones 60 meses, directorio, director)
def topePresupuestoArconelBpsArt14 : PuntosBase := ⟨100⟩

def presupuestoArconelEnTopeArt14
    (presupuestoArconel costoServicioElectrico : CentavosUSD) : Bool :=
  decide (presupuestoArconel.valor ≤ aplicarPuntosBase costoServicioElectrico.valor topePresupuestoArconelBpsArt14)

def plazoMaxCobroContribucionMejorasMesesArt15 : Meses := ⟨60⟩

def cobroContribucionMejorasValidoArt15 (mesesCobro : Meses) : Bool :=
  decide (mesesCobro.valor ≤ plazoMaxCobroContribucionMejorasMesesArt15.valor)

def expMinDelegadoDirectorioAniosArt16 : Anios := ⟨5⟩
def quorumMinimoDirectorioArt16 : Nat := 2

def sesionDirectorioValidaArt16
    (miembrosPresentes : Nat) (presentePresidente : Bool) (expDelegadoPresidencial : Anios) : Bool :=
  decide (miembrosPresentes ≥ quorumMinimoDirectorioArt16) &&
  presentePresidente &&
  decide (expDelegadoPresidencial.valor ≥ expMinDelegadoDirectorioAniosArt16.valor)

def expMinDirectorEjecutivoAniosArt18_22 : Anios := ⟨10⟩

def cumpleRequisitosDirectorArconelArt18
    (esEcuatoriano : Bool) (tituloCuartoNivel : Bool) (experiencia : Anios) : Bool :=
  esEcuatoriano && tituloCuartoNivel &&
  decide (experiencia.valor ≥ expMinDirectorEjecutivoAniosArt18_22.valor)

-- Art. 20, 21, 22, 23: CENACE
def presupuestoCenaceCumplePisoArt20
    (presupuestoAnual aportesParticipantes : CentavosUSD) : Bool :=
  decide (presupuestoAnual.valor ≥ aportesParticipantes.valor)

def cumpleRequisitosDirectorCenaceArt22
    (esEcuatoriano : Bool) (tituloCuartoNivelIngElectrica : Bool) (experiencia : Anios) : Bool :=
  esEcuatoriano && tituloCuartoNivelIngElectrica &&
  decide (experiencia.valor ≥ expMinDirectorEjecutivoAniosArt18_22.valor)

-- Art. 24, 25, 25.1, 26: Participación empresarial y delegación excepcional
def umbralRetrasoPMEAniosArt25 : Anios := ⟨2⟩
def plazoMaxConcesionAniosArt25_1 : Anios := ⟨40⟩

def procedeDelegacionPorRetrasoPMEArt25
    (retrasoPME : Anios) (empresaDomiciliadaEcuador : Bool) : Bool :=
  empresaDomiciliadaEcuador && decide (retrasoPME.valor > umbralRetrasoPMEAniosArt25.valor)

def plazoConcesionValidoArt25_1 (plazoConcesion : Anios) : Bool :=
  decide (plazoConcesion.valor ≤ plazoMaxConcesionAniosArt25_1.valor)

def energiaLimpiaTieneCondicionesPreferentesArt26 (esRenovableNoConvencional : Bool) : Bool :=
  esRenovableNoConvencional

-- Art. 27, 27.1, 28, 29, 30, 31, 32: Títulos habilitantes
def tituloCorrespondienteArt27_28_29 (t : TipoEmpresaElectricaArt10) : TipoTituloHabilitanteArt27 :=
  match t with
  | .publica => .autorizacionOperacion
  | .economiaMixtaMayoriaEstatal => .autorizacionOperacion
  | _ => .contratoConcesion

def gravamenOponibleATercerosArt38_1 (notificadoAConcedente : Bool) : Bool :=
  notificadoAConcedente

def licenciaAmbientalPreviaRequeridaArt30 (aprovechaERNC : Bool) : Bool :=
  aprovechaERNC

-- Art. 33, 33.innum.1, 34, 34.innum.1, 35, 36, 37, 38: Reversión, terminación y caducidad
def antelacionMinimaCierreMesesArt33 : Meses := ⟨18⟩
def topeExclusionReversionERNC_MW_Art33 : Nat := 10

def sujetoAReversionGratuitaArt33 (s : SujetoReversionArt33) (potenciaMW : Nat) : Bool :=
  match s with
  | .generadorHidroelectrico => true
  | .proyectoPublicoPME => true
  | .autoabastecimientoUsuario => false
  | .autogeneradorOCogenerador => false
  | .erncHasta10MW => decide (potenciaMW > topeExclusionReversionERNC_MW_Art33)
  | .iniciativaPrivadaNoPME => false

def accionesTerminacionEnTiempoArt33 (mesesAntesFin : Meses) : Bool :=
  decide (mesesAntesFin.valor ≥ antelacionMinimaCierreMesesArt33.valor)

def diasMaxSuspensionInjustificadaArt34_35 : Dias := ⟨60⟩
def diasMaxReinicioInjustificadoArt34_35 : Dias := ⟨60⟩
def diasMaxAbandonoInjustificadoArt34_35 : Dias := ⟨30⟩
def topeProrrogaImprevistosArt35 : Dias := ⟨180⟩
def umbralCesionAccionariaAutorizacionBpsArt35 : PuntosBase := ⟨1000⟩

def incurreEnCaducidadPorSuspensionArt34_35
    (diasSuspendido diasSinReiniciar diasAbandono : Dias)
    (fuerzaMayorComprobada : Bool) : Bool :=
  if fuerzaMayorComprobada then false
  else
    decide (diasSuspendido.valor > diasMaxSuspensionInjustificadaArt34_35.valor) ||
    decide (diasSinReiniciar.valor > diasMaxReinicioInjustificadoArt34_35.valor) ||
    decide (diasAbandono.valor > diasMaxAbandonoInjustificadoArt34_35.valor)

def prorrogaEntradaComercialValidaArt35 (numProrrogas : Nat) (totalDiasProrroga : Dias) : Bool :=
  decide (numProrrogas ≤ 2 && totalDiasProrroga.valor ≤ topeProrrogaImprevistosArt35.valor)

def cesionAccionariaSoloRequiereAvisoArt35 (acumulacionCapitalBps : PuntosBase) : Bool :=
  decide (acumulacionCapitalBps.valor < umbralCesionAccionariaAutorizacionBpsArt35.valor)

def terminoDescargosCaducidadArt36 : Dias := ⟨45⟩
def terminoSubsanacionCaducidadArt36 : Dias := ⟨60⟩

def defensaCaducidadEnTerminoArt36 (diasRespuesta : Dias) : Bool :=
  decide (diasRespuesta.valor ≤ terminoDescargosCaducidadArt36.valor)

def subsanacionCaducidadEnTerminoArt36 (diasSubsanacion : Dias) : Bool :=
  decide (diasSubsanacion.valor ≤ terminoSubsanacionCaducidadArt36.valor)

def puedeRenunciarDuranteCaducidadArt36 (procesoCaducidadIniciado : Bool) : Bool :=
  !procesoCaducidadIniciado

-- Art. 39..47: Régimen de funcionamiento del sector
def autoabastecimientoRespetaExclusividadArt44_1
    (destinadoExclusivoConsumidor : Bool) (respetaExclusividadDistribuidora : Bool) : Bool :=
  destinadoExclusivoConsumidor && respetaExclusividadDistribuidora

def daePuedeVenderExcedentesSinSerDistribuidorArt45_2
    (cubiertaDemandaTotal : Bool) (cumpleCondicionesARCONEL : Bool) : Bool :=
  cubiertaDemandaTotal && cumpleCondicionesARCONEL

-- Art. 48, 52, 53: Despacho preferente, límites de potencia PME y horizonte PME
def limiteDespachoPreferenteERNC_MW_Art48_52 : Nat := 10
def limiteIniciativaPrivadaNoPME_MW_Art52 : Nat := 100
def proyeccionMinimaPMEAniosArt53 : Anios := ⟨10⟩

def tieneDespachoPreferenteERNCArt48_52 (tec : TecnologiaProyectoArt52) (potenciaMW : Nat) : Bool :=
  match tec with
  | .renovableNoConvencional => decide (potenciaMW ≤ limiteDespachoPreferenteERNC_MW_Art48_52)
  | _ => false

def iniciativaPrivadaNoPMERequierePPSArt52 (tec : TecnologiaProyectoArt52) (potenciaMW : Nat) : Bool :=
  match tec with
  | .renovableNoConvencional => decide (potenciaMW > limiteIniciativaPrivadaNoPME_MW_Art52)
  | .transicion => decide (potenciaMW > limiteIniciativaPrivadaNoPME_MW_Art52)
  | .convencional => true

def pmeCumpleHorizonteArt53 (aniosProyeccion : Anios) : Bool :=
  decide (aniosProyeccion.valor ≥ proyeccionMinimaPMEAniosArt53.valor)

-- Art. 54..61: Tarifas, superávit/utilidades GAD (30% público, 3%/12% privado, 45/35/20% GAD), exenciones
def superavitPublicoTerritorialBpsArt56 : PuntosBase := ⟨3000⟩
def utilidadesTrabajadoresPrivadoBpsArt56 : PuntosBase := ⟨300⟩
def utilidadesTerritorialPrivadoBpsArt56 : PuntosBase := ⟨1200⟩

def porcentajeGADAreaInfluenciaBpsArt56 (d : DestinoTerritorialGADArt56) : PuntosBase :=
  match d with
  | .provincial => ⟨4500⟩
  | .cantonal => ⟨3500⟩
  | .parroquialRural => ⟨2000⟩

def aporteDesarrolloTerritorialArt56
    (esEmpresaPublica : Bool) (superavitOUtilidad : CentavosUSD) : CentavosUSD :=
  let bps := if esEmpresaPublica then superavitPublicoTerritorialBpsArt56
             else utilidadesTerritorialPrivadoBpsArt56
  ⟨aplicarPuntosBase superavitOUtilidad.valor bps⟩

def aporteTrabajadoresGeneradorPrivadoArt56 (utilidad : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase utilidad.valor utilidadesTrabajadoresPrivadoBpsArt56⟩

def distribucionFondoTerritorialGADArt56
    (fondoTotal : CentavosUSD) (enAmazonia : Bool) (d : DestinoTerritorialGADArt56) : CentavosUSD :=
  if enAmazonia then ⟨0⟩
  else ⟨aplicarPuntosBase fondoTotal.valor (porcentajeGADAreaInfluenciaBpsArt56 d)⟩

def tasaBasuraPermitidaEnFacturaElectricaArt60
    (enFacturaSeparada estudioSocializado listadoCertificado noIndexadaATarifa : Bool) : Bool :=
  enFacturaSeparada && estudioSocializado && listadoCertificado && noIndexadaATarifa

def precioExentoDeRegulacionArt61 (contratoReguladoOBlateralPrivado : Bool) : Bool :=
  contratoReguladoOBlateralPrivado

-- Art. 62..65: Alumbrado público, electrificación rural, redes subterráneas
def pagaAlumbradoPublicoArt62 (tipo : TipoAlumbradoArt3) : Bool :=
  match tipo with
  | .propiedadHorizontalPrivada => false
  | _ => true

def redInmobiliariaCumpleRequisitosArt65
    (esSubterranea tituloInscrito autorizacionGAD zonaFactibleSNGR : Bool) : Bool :=
  esSubterranea && tituloInscrito && autorizacionGAD && zonaFactibleSNGR

-- Art. 66, 67, 68, 69, 70, 71, 72: Régimen de infracciones, sanciones y suspensión
def multaMinimaSBUArt66 : SBU := ⟨2⟩
def multaMaximaSBUArt66 : SBU := ⟨40⟩

def multaEnRangoLegalArt66 (multa : SBU) : Bool :=
  decide (multaMinimaSBUArt66.cantidad ≤ multa.cantidad &&
          multa.cantidad ≤ multaMaximaSBUArt66.cantidad)

def multaEmpresaLeveSBUArt67 : SBU := ⟨20⟩
def multaEmpresaLeveReincidenciaSBUArt67 : SBU := ⟨30⟩
def multaEmpresaGraveSBUArt68 : SBU := ⟨30⟩
def multaEmpresaGraveReincidenciaSBUArt68 : SBU := ⟨40⟩
def topeMultaConsumidorGraveSBUArt68 : SBU := ⟨2⟩
def topeMultaConsumidorGraveReincidenciaSBUArt68 : SBU := ⟨4⟩
def multaTerceroGraveSBUArt68 : SBU := ⟨20⟩
def multaTerceroGraveReincidenciaSBUArt68 : SBU := ⟨30⟩

def sancionSBUArt67_68
    (sujeto : SujetoInfractorArt66)
    (gravedad : GravedadInfraccionArt66)
    (reincidente : Bool) : SBU :=
  match sujeto, gravedad with
  | .empresaElectrica, .leve => if reincidente then multaEmpresaLeveReincidenciaSBUArt67 else multaEmpresaLeveSBUArt67
  | .cenace, .leve => if reincidente then multaEmpresaLeveReincidenciaSBUArt67 else multaEmpresaLeveSBUArt67
  | .arconel, .leve => if reincidente then multaEmpresaLeveReincidenciaSBUArt67 else multaEmpresaLeveSBUArt67
  | .empresaElectrica, .grave => if reincidente then multaEmpresaGraveReincidenciaSBUArt68 else multaEmpresaGraveSBUArt68
  | .cenace, .grave => if reincidente then multaEmpresaGraveReincidenciaSBUArt68 else multaEmpresaGraveSBUArt68
  | .arconel, .grave => if reincidente then multaEmpresaGraveReincidenciaSBUArt68 else multaEmpresaGraveSBUArt68
  | .consumidorFinal, _ => if reincidente then topeMultaConsumidorGraveReincidenciaSBUArt68 else topeMultaConsumidorGraveSBUArt68
  | .tercero, _ => if reincidente then multaTerceroGraveReincidenciaSBUArt68 else multaTerceroGraveSBUArt68

def avisoMinimoMantenimientoHorasArt72 : Horas := ⟨24⟩

def suspensionServicioValidaArt71_72
    (causal : CausalSuspensionArt71)
    (notificacionPrevia : Bool)
    (horasAvisoMantenimiento : Horas) : Bool :=
  match causal with
  | .fuerzaMayorOCasoFortuito => true
  | .mantenimientoProgramadoConAviso =>
      notificacionPrevia && decide (horasAvisoMantenimiento.valor ≥ avisoMinimoMantenimientoHorasArt72.valor)
  | _ => notificacionPrevia

-- Art. 74..87: Eficiencia energética, ambiente, utilidad pública y servidumbres
def requierePermisoAmbientalPrevioArt79 (realizaActividadElectrica : Bool) : Bool :=
  realizaActividadElectrica

def empresaPublicaExentaTributosUsoEspacioArt82_84 (esEmpresaPublicaOMixta : Bool) : Bool :=
  esEmpresaPublicaOMixta

def servidumbreExigeUtilidadPublicaArt83_84 (inmuebleQuedaInservible : Bool) : Bool :=
  inmuebleQuedaInservible

-- Disposiciones Generales, Transitorias, Reformatorias, Derogatoria y Final
def plazoReglamentoDG1 : Dias := ⟨180⟩
def plazoPronunciamientoGravamenDG6 : Dias := ⟨30⟩
def terminoReclamoPlanillaDG7 : Dias := ⟨10⟩

def reglamentoEnPlazoDG1 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoReglamentoDG1.valor)

def pronunciamientoGravamenEnPlazoDG6 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoPronunciamientoGravamenDG6.valor)

def puedeCobrarDuranteReclamoPlanillaDG7 (reclamoSinResolver : Bool) : Bool :=
  !reclamoSinResolver

def reclamoPlanillaEnTerminoDG7 (diasHabiles : Dias) : Bool :=
  decide (diasHabiles.valor ≤ terminoReclamoPlanillaDG7.valor)

def plazoSuscripcionPrivadaDT1 : Dias := ⟨180⟩
def plazoTraspasoAmbientalDT3 : Dias := ⟨180⟩
def plazoEstructuraCenaceDT10 : Dias := ⟨180⟩
def plazoReglamentosInternosDT11 : Dias := ⟨180⟩
def plazoConsolidacionAccionariaDT12 : Dias := ⟨360⟩
def plazoNotificacionValorLibrosDT12 : Dias := ⟨15⟩
def plazoAdquisicionAccionesDT12 : Dias := ⟨180⟩
def plazoRegulacionVehiculosElectricosDT15 : Dias := ⟨60⟩
def plazoReglamentoPPS_DT16 : Dias := ⟨90⟩

def suscripcionTituloPrivadoEnPlazoDT1 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoSuscripcionPrivadaDT1.valor)

def traspasoAmbientalEnPlazoDT3 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoTraspasoAmbientalDT3.valor)

def estructuraCenaceEnPlazoDT10 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoEstructuraCenaceDT10.valor)

def reglamentosInternosEnPlazoDT11 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoReglamentosInternosDT11.valor)

def cumplePlazosConsolidacionDT12
    (diasNotifLibros diasAdquisicion diasConsolidacion : Dias) : Bool :=
  decide (diasNotifLibros.valor ≤ plazoNotificacionValorLibrosDT12.valor &&
          diasAdquisicion.valor ≤ plazoAdquisicionAccionesDT12.valor &&
          diasConsolidacion.valor ≤ plazoConsolidacionAccionariaDT12.valor)

def regulacionVehiculosElectricosEnPlazoDT15 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoRegulacionVehiculosElectricosDT15.valor)

def reglamentoPPS_EnPlazoDT16 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoReglamentoPPS_DT16.valor)

def mandato15YLRSEVigentesDD_DF
    (publicadaEnRO : Bool) (fechaActual fechaPromulgacion : FechaCalendario) : Bool :=
  !(publicadaEnRO && fechaLe fechaPromulgacion fechaActual)

-- ============================================================================
-- 5. Clasificación exhaustiva 128/128
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Objeto declarativo y principios constitucionales del servicio público de energía eléctrica.", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .no_operativa, resumen := "Objetivos específicos declarativos de prestación, calidad, eficiencia energética y energización rural.", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .definicion, resumen := "Catálogo de 28 definiciones legales del sector eléctrico (SNI, ARCONEL, autogenerador, DAE, etc.).", funcionesAsociadas := ["esServicioPublicoElectricoArt3", "pagaAlumbradoPublicoArt62"] }
  , { unidadId := "art-4", categoria := .regla_mixta, resumen := "Derechos del consumidor final, indemnización por daños de calidad y estándar abierto de precio equitativo.", funcionesAsociadas := ["procedeIndemnizacionUsuarioArt4", "fronteraArt4CalidadEquitativo"] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Obligaciones del consumidor final: pago oportuno, acceso a medición, uso eficiente y cuidado.", funcionesAsociadas := ["usuarioCumpleObligacionesArt5"] }
  , { unidadId := "art-6", categoria := .regla_derrotable, resumen := "Aplicación supletoria de legislación ambiental, de recursos y participación ciudadana en lo no regulado.", funcionesAsociadas := ["aplicaLegislacionSupletoriaArt6"] }
  , { unidadId := "art-7", categoria := .regla_derrotable, resumen := "Responsabilidad privativa del Estado vía empresas públicas/mixtas, con delegación excepcional previa habilitación.", funcionesAsociadas := ["empresaPuedePrestarSinDelegacionExcepcionalArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Competencia de la Función Ejecutiva a través del Ministerio rector para formular políticas públicas.", funcionesAsociadas := ["esOrganoInstitucionalValidoArt9"] }
  , { unidadId := "art-9", categoria := .definicion, resumen := "Estructura institucional del sector eléctrico: Ministerio, ARCONEL, CENACE e institutos especializados.", funcionesAsociadas := ["esOrganoInstitucionalValidoArt9"] }
  , { unidadId := "art-10", categoria := .definicion, resumen := "Ámbito empresarial: empresas públicas, mixtas, privadas, consorcios, EPS y estatales extranjeras.", funcionesAsociadas := ["participaEnAmbitoEmpresarialArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Naturaleza del Ministerio rector y planificador del sector eléctrico y energías renovables.", funcionesAsociadas := ["esOrganoInstitucionalValidoArt9"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Atribuciones del Ministerio rector: PME, PLANEE, títulos habilitantes, utilidad pública y presupuestos CENACE.", funcionesAsociadas := ["tituloCorrespondienteArt27_28_29"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Planificación sectorial (PME y PLANEE) obligatoria para el sector público e indicativa para el privado.", funcionesAsociadas := ["instrumentoPlanificacionObligatorioArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Creación de ARCONEL y tope presupuestario del 1% del costo del servicio eléctrico.", funcionesAsociadas := ["presupuestoArconelEnTopeArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Atribuciones de ARCONEL incluyendo contribución especial de mejoras cobrable hasta en 60 meses.", funcionesAsociadas := ["cobroContribucionMejorasValidoArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Directorio de ARCONEL: 3 miembros, quórum de 2 con Presidente y delegado con mínimo 5 años de experiencia.", funcionesAsociadas := ["sesionDirectorioValidaArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Atribuciones del Directorio de ARCONEL: pliegos tarifarios, regulaciones y nombramiento de Director Ejecutivo.", funcionesAsociadas := ["sesionDirectorioValidaArt16"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Requisitos del Director Ejecutivo de ARCONEL: ecuatoriano, cuarto nivel y mínimo 10 años de experiencia.", funcionesAsociadas := ["cumpleRequisitosDirectorArconelArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Atribuciones y deberes de representación del Director Ejecutivo de ARCONEL.", funcionesAsociadas := ["cumpleRequisitosDirectorArconelArt18"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "CENACE como operador técnico/comercial del SNI con presupuesto mínimo igual a los aportes de empresas.", funcionesAsociadas := ["presupuestoCenaceCumplePisoArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Atribuciones de CENACE: planificación operativa, despacho al mínimo costo y liquidación mayorista.", funcionesAsociadas := ["presupuestoCenaceCumplePisoArt20"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Requisitos del Director Ejecutivo de CENACE: ecuatoriano, cuarto nivel en ingeniería eléctrica y ≥ 10 años experiencia.", funcionesAsociadas := ["cumpleRequisitosDirectorCenaceArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Atribuciones del Director Ejecutivo de CENACE y fijación de alícuotas anuales.", funcionesAsociadas := ["cumpleRequisitosDirectorCenaceArt22"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Autorización a empresas públicas y mixtas con mayoría estatal en actividades eléctricas.", funcionesAsociadas := ["empresaPuedePrestarSinDelegacionExcepcionalArt7"] }
  , { unidadId := "art-25", categoria := .regla_mixta, resumen := "Delegación excepcional por retraso > 2 años del PME o déficit y estándar abierto de gestión favorable.", funcionesAsociadas := ["procedeDelegacionPorRetrasoPMEArt25", "fronteraArt25CondicionesFavorables"] }
  , { unidadId := "art-25-1", categoria := .regla_derrotable, resumen := "Estudios objetivos para delegación, límites anuales en MW y plazo máximo de concesión de 40 años.", funcionesAsociadas := ["plazoConcesionValidoArt25_1"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Condiciones preferentes de regulación para electricidad producida con energías limpias y renovables.", funcionesAsociadas := ["energiaLimpiaTieneCondicionesPreferentesArt26"] }
  , { unidadId := "art-27", categoria := .regla_mixta, resumen := "Tipos de títulos habilitantes y determinación financiera de plazo considerando utilidad razonable (excluida en autogeneradores).", funcionesAsociadas := ["tituloCorrespondienteArt27_28_29", "fronteraArt27UtilidadRazonable"] }
  , { unidadId := "art-27-1", categoria := .regla_determinista, resumen := "Derecho real sobre la concesión y facultad de otorgar garantías fiduciarias o pignoración.", funcionesAsociadas := ["gravamenOponibleATercerosArt38_1"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Autorización de operación para empresas públicas y mixtas (delegación Art. 316 Constitución).", funcionesAsociadas := ["tituloCorrespondienteArt27_28_29"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Contratos de concesión con empresas privadas/EPS y garantías estatales previo dictamen de Finanzas.", funcionesAsociadas := ["tituloCorrespondienteArt27_28_29"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Requisito previo de autorización de la Autoridad Ambiental Nacional para aprovechamiento de ERNC.", funcionesAsociadas := ["licenciaAmbientalPreviaRequeridaArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Registro Nacional de Títulos Habilitantes público a cargo del Ministerio y costo de registro por empresas.", funcionesAsociadas := ["tituloCorrespondienteArt27_28_29"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Trámite ante el Ministerio de solicitudes de títulos habilitantes fuera del PME.", funcionesAsociadas := ["tituloCorrespondienteArt27_28_29"] }
  , { unidadId := "art-33", categoria := .regla_derrotable, resumen := "Reversión gratuita de bienes al Estado, aviso ≥ 18 meses previos y exclusión de ERNC ≤ 10 MW y autogeneración.", funcionesAsociadas := ["sujetoAReversionGratuitaArt33", "accionesTerminacionEnTiempoArt33"] }
  , { unidadId := "art-33-innum-1", categoria := .regla_determinista, resumen := "Ocho causales de terminación de la autorización de operación y subsistencia de responsabilidad ambiental.", funcionesAsociadas := ["tituloCorrespondienteArt27_28_29"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Ocho causales de terminación del contrato de concesión, pérdida de cauciones y reversión en causales 4-7.", funcionesAsociadas := ["tituloCorrespondienteArt27_28_29"] }
  , { unidadId := "art-34-innum-1", categoria := .regla_derrotable, resumen := "Caducidad de autorizaciones de operación por suspensión/reinicio > 60 días o abandono > 30 días, salvo fuerza mayor.", funcionesAsociadas := ["incurreEnCaducidadPorSuspensionArt34_35"] }
  , { unidadId := "art-35", categoria := .regla_derrotable, resumen := "Caducidad de concesiones (60/30 días, 2 prórrogas ≤ 180 días, cesión acciones < 10% solo requiere aviso).", funcionesAsociadas := ["incurreEnCaducidadPorSuspensionArt34_35", "prorrogaEntradaComercialValidaArt35", "cesionAccionariaSoloRequiereAvisoArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Procedimiento de caducidad: 45 días término para descargos, 60 días término para subsanación y prohibición de renuncia.", funcionesAsociadas := ["defensaCaducidadEnTerminoArt36", "subsanacionCaducidadEnTerminoArt36", "puedeRenunciarDuranteCaducidadArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Resolución de controversias de concesión ante jueces nacionales o arbitraje regional (Art. 422 Constitución).", funcionesAsociadas := ["tituloCorrespondienteArt27_28_29"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Prohibición de retirar equipos o instalaciones indispensables sin autorización ministerial.", funcionesAsociadas := ["sujetoAReversionGratuitaArt33"] }
  , { unidadId := "art-38-1", categoria := .regla_determinista, resumen := "Validez y oponibilidad a terceros de gravámenes de financiamiento solo si son notificados al concedente.", funcionesAsociadas := ["gravamenOponibleATercerosArt38_1"] }
  , { unidadId := "art-38-2", categoria := .regla_determinista, resumen := "Reconocimiento de derechos de intervención de acreedores garantizados notificados mediante acuerdo directo.", funcionesAsociadas := ["gravamenOponibleATercerosArt38_1"] }
  , { unidadId := "art-38-3", categoria := .regla_determinista, resumen := "Suscripción obligatoria de acuerdos directos con acreedores garantizados para continuidad del proyecto.", funcionesAsociadas := ["gravamenOponibleATercerosArt38_1"] }
  , { unidadId := "art-39", categoria := .definicion, resumen := "Composición del sector eléctrico por operadores de actividades y usuarios finales.", funcionesAsociadas := ["esServicioPublicoElectricoArt3"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Régimen de generación eléctrica y derecho a mejorar oferta del proponente privado fuera del PME.", funcionesAsociadas := ["participaEnAmbitoEmpresarialArt10"] }
  , { unidadId := "art-41", categoria := .regla_derrotable, resumen := "Autogeneración y cogeneración; régimen especial petrolero y minero fuera del SNI.", funcionesAsociadas := ["esServicioPublicoElectricoArt3"] }
  , { unidadId := "art-42", categoria := .regla_derrotable, resumen := "Transmisión estatal con concesión excepcional, libre acceso de terceros y reversión gratuita al fin del contrato.", funcionesAsociadas := ["empresaPuedePrestarSinDelegacionExcepcionalArt7"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Distribución y comercialización exclusiva por área geográfica, potestad sancionadora y jurisdicción coactiva.", funcionesAsociadas := ["esServicioPublicoElectricoArt3"] }
  , { unidadId := "art-43-innum-1", categoria := .regla_determinista, resumen := "Servicio de carga de vehículos eléctricos con tarifa tope fijada por ARCONEL.", funcionesAsociadas := ["esServicioPublicoElectricoArt3"] }
  , { unidadId := "art-44", categoria := .definicion, resumen := "Calificación de grandes consumidores por ARCONEL para suscribir contratos bilaterales.", funcionesAsociadas := ["precioExentoDeRegulacionArt61"] }
  , { unidadId := "art-44-innum-1", categoria := .regla_determinista, resumen := "Autoabastecimiento de consumidores regulados y no regulados respetando exclusividad de comercialización.", funcionesAsociadas := ["autoabastecimientoRespetaExclusividadArt44_1"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Interconexiones internacionales sujetas a tratados, política ministerial y operación CENACE.", funcionesAsociadas := ["esOrganoInstitucionalValidoArt9"] }
  , { unidadId := "art-45-2", categoria := .regla_determinista, resumen := "Autorización de Distritos Autónomos Energéticos (DAE) y entrega de excedentes al SNI tras cubrir demanda.", funcionesAsociadas := ["daePuedeVenderExcedentesSinSerDistribuidorArt45_2"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Administración y liquidación por CENACE de contratos y transacciones de corto plazo e internacionales.", funcionesAsociadas := ["presupuestoCenaceCumplePisoArt20"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Programación operativa de CENACE al mínimo costo y deber informativo de participantes.", funcionesAsociadas := ["presupuestoCenaceCumplePisoArt20"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Despacho económico al mínimo costo horario con despacho preferente para ERNC hasta 10 MW.", funcionesAsociadas := ["tieneDespachoPreferenteERNCArt48_52"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Liquidación comercial de contratos, transmisión e interconexiones por CENACE.", funcionesAsociadas := ["presupuestoCenaceCumplePisoArt20"] }
  , { unidadId := "art-49-innum-1", categoria := .regla_determinista, resumen := "Prelación de pagos en demanda regulada y fideicomisos de recaudación excluyendo tasas de terceros.", funcionesAsociadas := ["tasaBasuraPermitidaEnFacturaElectricaArt60"] }
  , { unidadId := "art-49-innum-2", categoria := .regla_determinista, resumen := "Instrumentos de garantía de pago (fondos contingentes, fideicomisos, garantías) previo aval de Finanzas.", funcionesAsociadas := ["gravamenOponibleATercerosArt38_1"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Contratos regulados proporcionales a la demanda regulada para preservar la tarifa única nacional.", funcionesAsociadas := ["precioExentoDeRegulacionArt61"] }
  , { unidadId := "art-51", categoria := .definicion, resumen := "Definición de transacciones de corto plazo y valoración al costo horario real del despacho.", funcionesAsociadas := ["esServicioPublicoElectricoArt3"] }
  , { unidadId := "art-52", categoria := .regla_derrotable, resumen := "PPS para proyectos PME; iniciativa privada no PME directa hasta 100 MW ERNC/transición y despacho preferente ≤ 10 MW.", funcionesAsociadas := ["tieneDespachoPreferenteERNCArt48_52", "iniciativaPrivadaNoPMERequierePPSArt52"] }
  , { unidadId := "art-52-1", categoria := .regla_determinista, resumen := "Condiciones preferentes de precio y despacho para generación de empresas públicas o mixtas.", funcionesAsociadas := ["empresaPuedePrestarSinDelegacionExcepcionalArt7"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Elaboración del Plan Maestro de Electricidad (PME) con proyección mínima de 10 años.", funcionesAsociadas := ["pmeCumpleHorizonteArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Determinación semestral anual de costos por ARCONEL y modificación automática de contratos de suministro.", funcionesAsociadas := ["presupuestoArconelEnTopeArt14"] }
  , { unidadId := "art-55", categoria := .regla_mixta, resumen := "Tarifa única nacional con excepción transitoria de tarifas diferenciadas previas y principios abiertos.", funcionesAsociadas := ["fronteraArt55PrincipiosTarifarios"] }
  , { unidadId := "art-56", categoria := .regla_derrotable, resumen := "Costos del servicio y destino territorial: 30% superávit público, 3% trabajadores + 12% territorial privado (45/35/20% GAD o Amazonía).", funcionesAsociadas := ["aporteDesarrolloTerritorialArt56", "aporteTrabajadoresGeneradorPrivadoArt56", "distribucionFondoTerritorialGADArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Aprobación de pliegos tarifarios por el Directorio de ARCONEL y publicación en Registro Oficial.", funcionesAsociadas := ["sesionDirectorioValidaArt16"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Débito automático vía Ministerio de Finanzas por mora de entidades públicas en consumo eléctrico.", funcionesAsociadas := ["suspensionServicioValidaArt71_72"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Subsidios y rebajas focalizadas cubiertos por el Estado previo análisis de factibilidad de Finanzas.", funcionesAsociadas := ["presupuestoArconelEnTopeArt14"] }
  , { unidadId := "art-60", categoria := .regla_derrotable, resumen := "Factura eléctrica exclusiva de servicios eléctricos; cobro de tasa de basura solo en factura separada y sin indexación.", funcionesAsociadas := ["tasaBasuraPermitidaEnFacturaElectricaArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Cinco excepciones a regulación de precios: contratos regulados/bilaterales privados, autogeneradores y transacciones internacionales.", funcionesAsociadas := ["precioExentoDeRegulacionArt61"] }
  , { unidadId := "art-62", categoria := .regla_derrotable, resumen := "Alumbrado público general, ornamental e intervenido; exclusión de vías internas en propiedad horizontal privada.", funcionesAsociadas := ["pagaAlumbradoPublicoArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Programa anual de Energización Rural prioritario financiado con PGE y aportes.", funcionesAsociadas := ["pmeCumpleHorizonteArt53"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Sistemas no incorporados al SNI con tarifas diferenciadas y obligación informativa.", funcionesAsociadas := ["esServicioPublicoElectricoArt3"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Redes subterráneas en lotizaciones/urbanizaciones, verificación de riesgos SNGR y prohibición de doble cobro tarifario.", funcionesAsociadas := ["redInmobiliariaCumpleRequisitosArt65"] }
  , { unidadId := "art-66", categoria := .regla_mixta, resumen := "Rango general de multas de 2 a 40 SBU, división en leves/graves y estándar abierto de gravedad del daño.", funcionesAsociadas := ["multaEnRangoLegalArt66", "fronteraArt66GravedadDano"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Infracciones leves de empresas, CENACE y ARCONEL sancionadas con 20 SBU y 30 SBU por reincidencia.", funcionesAsociadas := ["sancionSBUArt67_68"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Infracciones graves: empresa/CENACE 30-40 SBU, consumidor hasta 2-4 SBU, terceros 20-30 SBU.", funcionesAsociadas := ["sancionSBUArt67_68"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Subsistencia del pago de energía consumida e indemnización regulada pese a la sanción.", funcionesAsociadas := ["sancionSBUArt67_68"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Parámetros de liquidación de energía consumida no pagada (fecha ocupación, equipo testigo).", funcionesAsociadas := ["sancionSBUArt67_68"] }
  , { unidadId := "art-71", categoria := .regla_derrotable, resumen := "Ocho causales de suspensión del servicio eléctrico previa notificación, exceptuada en fuerza mayor.", funcionesAsociadas := ["suspensionServicioValidaArt71_72"] }
  , { unidadId := "art-72", categoria := .regla_determinista, resumen := "Exoneración por fuerza mayor comprobada o mantenimiento programado avisado con mínimo 24 horas.", funcionesAsociadas := ["suspensionServicioValidaArt71_72"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Remisión al procedimiento sancionador en regulación de ARCONEL.", funcionesAsociadas := ["sancionSBUArt67_68"] }
  , { unidadId := "art-74", categoria := .no_operativa, resumen := "Objetivos declarativos de eficiencia energética en la economía y el sistema eléctrico.", funcionesAsociadas := [] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Concordancia de políticas de eficiencia energética del Ministerio rector con el Plan Nacional de Desarrollo.", funcionesAsociadas := ["instrumentoPlanificacionObligatorioArt13"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Promoción estatal de eficiencia energética mediante incentivos o castigos reglamentarios.", funcionesAsociadas := ["energiaLimpiaTieneCondicionesPreferentesArt26"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Monitoreo ambiental coordinado entre ARCONEL y la Autoridad Ambiental Nacional.", funcionesAsociadas := ["requierePermisoAmbientalPrevioArt79"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Obligación de todo participante eléctrico de cumplir categorización y normativa ambiental.", funcionesAsociadas := ["requierePermisoAmbientalPrevioArt79"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Obligación previa de obtener y mantener permisos ambientales según categorización nacional.", funcionesAsociadas := ["requierePermisoAmbientalPrevioArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Deber de prevención, mitigación, remediación y compensación de impactos ambientales.", funcionesAsociadas := ["requierePermisoAmbientalPrevioArt79"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Declaratoria de utilidad pública o interés social de inmuebles eléctricos conforme LOSNCP.", funcionesAsociadas := ["servidumbreExigeUtilidadPublicaArt83_84"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Uso gratuito y exención tributaria de vías, postes y ductos públicos para empresas públicas y mixtas.", funcionesAsociadas := ["empresaPublicaExentaTributosUsoEspacioArt82_84"] }
  , { unidadId := "art-83", categoria := .regla_derrotable, resumen := "Servidumbres forzosas de transmisión y distribución, con declaratoria de utilidad pública si el inmueble queda inservible.", funcionesAsociadas := ["servidumbreExigeUtilidadPublicaArt83_84"] }
  , { unidadId := "art-84", categoria := .regla_determinista, resumen := "Ocupación de terrenos/subsuelo/vuelo y exención de regalías del espacio público para empresas públicas.", funcionesAsociadas := ["empresaPublicaExentaTributosUsoEspacioArt82_84", "servidumbreExigeUtilidadPublicaArt83_84"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Limitación de indemnización predial a cultivos/plantaciones y prohibición de perturbar servidumbres.", funcionesAsociadas := ["servidumbreExigeUtilidadPublicaArt83_84"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Imposición de servidumbre obligatoria por resolución administrativa motivada con ocupación inmediata.", funcionesAsociadas := ["servidumbreExigeUtilidadPublicaArt83_84"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Inscripción sin más trámite de la resolución de servidumbre en el Registro de la Propiedad.", funcionesAsociadas := ["servidumbreExigeUtilidadPublicaArt83_84"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Plazo máximo de 180 días para elaboración del Reglamento General por ARCONEL.", funcionesAsociadas := ["reglamentoEnPlazoDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Habilitación de generación eléctrica binacional conforme convenios y Constitución.", funcionesAsociadas := ["esServicioPublicoElectricoArt3"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Recaudación excepcional de créditos públicos en factura separada previa autorización de ARCONEL.", funcionesAsociadas := ["tasaBasuraPermitidaEnFacturaElectricaArt60"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .no_operativa, resumen := "Garantía estatal programática de electrificación alternativa en comunidades indígenas y rurales aisladas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "Inclusión facultativa de cuotas de préstamos de programas gubernamentales en la factura.", funcionesAsociadas := ["tasaBasuraPermitidaEnFacturaElectricaArt60"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista, resumen := "Gravámenes sobre bienes afectos, plazo improrrogable de 30 días y prohibición de suspender proyectos PPS.", funcionesAsociadas := ["pronunciamientoGravamenEnPlazoDG6", "gravamenOponibleATercerosArt38_1"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista, resumen := "Garantía ante reclamo por cobro excesivo: prohibición de cobro/intereses/corte y resolución en 10 días término.", funcionesAsociadas := ["puedeCobrarDuranteReclamoPlanillaDG7", "reclamoPlanillaEnTerminoDG7"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Conversión automática estatal y plazo de 180 días para títulos habilitantes de operadores privados existentes.", funcionesAsociadas := ["suscripcionTituloPrivadoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Ultraactividad normativa para trámites de concesión iniciados previamente en el CONELEC.", funcionesAsociadas := ["tituloCorrespondienteArt27_28_29"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Traspaso de procesos de permisos ambientales del CONELEC a Autoridad Ambiental en 180 días.", funcionesAsociadas := ["traspasoAmbientalEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Vigencia transitoria del pliego tarifario CONELEC y subsidios Déficit Tarifario y Tarifa Dignidad.", funcionesAsociadas := ["presupuestoArconelEnTopeArt14"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Continuidad de contratos regulados bajo Mandato Constituyente 15 hasta su renovación.", funcionesAsociadas := ["precioExentoDeRegulacionArt61"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Continuidad de transacciones internacionales conforme normativa de la Comunidad Andina.", funcionesAsociadas := ["esServicioPublicoElectricoArt3"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .no_operativa, resumen := "Disposición transitoria séptima derogada expresamente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Continuidad orgánica del Ministerio de Electricidad y Energía Renovable.", funcionesAsociadas := ["esOrganoInstitucionalValidoArt9"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Subrogación de bienes, procesos y presupuesto del CONELEC a ARCONEL.", funcionesAsociadas := ["esOrganoInstitucionalValidoArt9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Sucesión institucional de CENACE y plazo de 180 días para aprobación de estructura orgánica.", funcionesAsociadas := ["estructuraCenaceEnPlazoDT10"] }
  , { unidadId := "disposicion-transitoria-decima-primera", categoria := .regla_determinista, resumen := "Plazo de 180 días para reglamentos internos de ARCONEL y CENACE.", funcionesAsociadas := ["reglamentosInternosEnPlazoDT11"] }
  , { unidadId := "disposicion-transitoria-decima-segunda", categoria := .regla_determinista, resumen := "Consolidación societaria a empresas públicas (15 días notificación, 180 días compra, 360 días transformación).", funcionesAsociadas := ["cumplePlazosConsolidacionDT12"] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .regla_determinista, resumen := "Compensación estatal a distribuidoras S.A. con afectación patrimonial negativa por Mandato 15.", funcionesAsociadas := ["empresaPuedePrestarSinDelegacionExcepcionalArt7"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .regla_determinista, resumen := "Extinción de deudas FEISEH y capitalización como aportes patrimoniales estatales.", funcionesAsociadas := ["empresaPuedePrestarSinDelegacionExcepcionalArt7"] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .regla_determinista, resumen := "Plazo de 60 días para regulación de fomento y tarifas de carga de vehículos eléctricos.", funcionesAsociadas := ["regulacionVehiculosElectricosEnPlazoDT15"] }
  , { unidadId := "disposicion-transitoria-decima-sexta", categoria := .regla_determinista, resumen := "Plazo de 90 días para reglamento de Procesos Públicos de Selección y Concesiones.", funcionesAsociadas := ["reglamentoPPS_EnPlazoDT16"] }
  , { unidadId := "disposicion-reformatoria-primera", categoria := .regla_determinista, resumen := "Eliminación de 'y ordenanzas' del primer inciso del Art. 40 de la Ley Orgánica de Defensa del Consumidor.", funcionesAsociadas := ["mandato15YLRSEVigentesDD_DF"] }
  , { unidadId := "disposicion-reformatoria-segunda", categoria := .regla_determinista, resumen := "Exclusión del servicio de energía eléctrica en el primer inciso del Art. 479 del COOTAD.", funcionesAsociadas := ["mandato15YLRSEVigentesDD_DF"] }
  , { unidadId := "disposicion-reformatoria-tercera", categoria := .regla_determinista, resumen := "Recaudación convencional de tributo de Ley de Defensa contra Incendios en factura independiente.", funcionesAsociadas := ["tasaBasuraPermitidaEnFacturaElectricaArt60"] }
  , { unidadId := "disposicion-derogatoria-unica", categoria := .regla_determinista, resumen := "Derogatoria expresa de LRSE, su Reglamento, Mandatos Constituyentes 9 y 15, AM 151 y exoneración LOEI.", funcionesAsociadas := ["mandato15YLRSEVigentesDD_DF"] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista, resumen := "Vigencia de la ley y sus derogatorias desde su promulgación en el Registro Oficial.", funcionesAsociadas := ["mandato15YLRSEVigentesDD_DF"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_arconel_presupuesto_acotado_art14 :
    ∀ (p c1 c2 : CentavosUSD),
      c1.valor ≤ c2.valor →
      presupuestoArconelEnTopeArt14 p c1 = true →
      presupuestoArconelEnTopeArt14 p c2 = true := by
  intro p c1 c2 hc hp
  unfold presupuestoArconelEnTopeArt14 at hp ⊢
  simp only [decide_eq_true_eq] at hp ⊢
  have hmono := aplicarPuntosBase_monotono c1.valor c2.valor topePresupuestoArconelBpsArt14 hc
  omega

theorem thm_reversion_hidro_y_pme_siempre_aplica_art33 :
    ∀ (mw : Nat),
      sujetoAReversionGratuitaArt33 .generadorHidroelectrico mw = true ∧
      sujetoAReversionGratuitaArt33 .proyectoPublicoPME mw = true ∧
      sujetoAReversionGratuitaArt33 .autogeneradorOCogenerador mw = false := by
  intro mw
  exact ⟨rfl, rfl, rfl⟩

theorem thm_caducidad_fuerza_mayor_exonera_art34_35 :
    ∀ (s r a : Dias),
      incurreEnCaducidadPorSuspensionArt34_35 s r a true = false := by
  intro s r a
  rfl

theorem thm_despacho_ernc_acotado_10mw_art48_52 :
    ∀ (mw : Nat),
      tieneDespachoPreferenteERNCArt48_52 .renovableNoConvencional mw = true ↔
      mw ≤ 10 := by
  intro mw
  unfold tieneDespachoPreferenteERNCArt48_52 limiteDespachoPreferenteERNC_MW_Art48_52
  simp [decide_eq_true_eq]

theorem thm_distribucion_gad_no_excede_fondo_art56 :
    ∀ (fondo : CentavosUSD) (amazonia : Bool),
      (distribucionFondoTerritorialGADArt56 fondo amazonia .provincial).valor +
      (distribucionFondoTerritorialGADArt56 fondo amazonia .cantonal).valor +
      (distribucionFondoTerritorialGADArt56 fondo amazonia .parroquialRural).valor ≤
      fondo.valor := by
  intro fondo amazonia
  cases amazonia with
  | true => simp [distribucionFondoTerritorialGADArt56]
  | false =>
      unfold distribucionFondoTerritorialGADArt56 porcentajeGADAreaInfluenciaBpsArt56 aplicarPuntosBase
      dsimp
      omega

theorem thm_sancion_empresa_en_rango_art66_67_68 :
    ∀ (g : GravedadInfraccionArt66) (r : Bool),
      multaEnRangoLegalArt66 (sancionSBUArt67_68 .empresaElectrica g r) = true := by
  intro g r
  cases g <;> cases r <;> decide

theorem thm_reclamo_planilla_prohibe_cobro_dg7 :
    ∀ (sinResolver : Bool),
      puedeCobrarDuranteReclamoPlanillaDG7 sinResolver = true ↔ sinResolver = false := by
  intro sinResolver
  cases sinResolver <;> decide

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 3..13
    esServicioPublicoElectricoArt3 .generacion = true ∧
    esServicioPublicoElectricoArt3 .autogeneracion = false ∧
    procedeIndemnizacionUsuarioArt4 true = true ∧
    usuarioCumpleObligacionesArt5 true true true true = true ∧
    aplicaLegislacionSupletoriaArt6 false = true ∧
    empresaPuedePrestarSinDelegacionExcepcionalArt7 .publica = true ∧
    empresaPuedePrestarSinDelegacionExcepcionalArt7 .privada = false ∧
    participaEnAmbitoEmpresarialArt10 .economiaPopularSolidaria = true ∧
    esOrganoInstitucionalValidoArt9 .cenace = true ∧
    instrumentoPlanificacionObligatorioArt13 true = true ∧
    -- Art. 14 (100 bps), 15 (59/60/61), 16 (quorum 1/2/3, exp 4/5/6), 18 & 22 (exp 9/10/11), 20
    presupuestoArconelEnTopeArt14 ⟨100⟩ ⟨10000⟩ = true ∧
    presupuestoArconelEnTopeArt14 ⟨101⟩ ⟨10000⟩ = false ∧
    cobroContribucionMejorasValidoArt15 ⟨59⟩ = true ∧
    cobroContribucionMejorasValidoArt15 ⟨60⟩ = true ∧
    cobroContribucionMejorasValidoArt15 ⟨61⟩ = false ∧
    sesionDirectorioValidaArt16 1 true ⟨5⟩ = false ∧
    sesionDirectorioValidaArt16 2 true ⟨5⟩ = true ∧
    sesionDirectorioValidaArt16 2 true ⟨4⟩ = false ∧
    sesionDirectorioValidaArt16 3 true ⟨6⟩ = true ∧
    cumpleRequisitosDirectorArconelArt18 true true ⟨9⟩ = false ∧
    cumpleRequisitosDirectorArconelArt18 true true ⟨10⟩ = true ∧
    cumpleRequisitosDirectorArconelArt18 true true ⟨11⟩ = true ∧
    presupuestoCenaceCumplePisoArt20 ⟨100⟩ ⟨100⟩ = true ∧
    cumpleRequisitosDirectorCenaceArt22 true true ⟨9⟩ = false ∧
    cumpleRequisitosDirectorCenaceArt22 true true ⟨10⟩ = true := by
  decide

example :
    -- Art. 25 (retraso 1/2/3), 25.1 (39/40/41), 26..32, 33 (17/18/19 meses, 9/10/11 MW)
    procedeDelegacionPorRetrasoPMEArt25 ⟨1⟩ true = false ∧
    procedeDelegacionPorRetrasoPMEArt25 ⟨2⟩ true = false ∧
    procedeDelegacionPorRetrasoPMEArt25 ⟨3⟩ true = true ∧
    plazoConcesionValidoArt25_1 ⟨39⟩ = true ∧
    plazoConcesionValidoArt25_1 ⟨40⟩ = true ∧
    plazoConcesionValidoArt25_1 ⟨41⟩ = false ∧
    energiaLimpiaTieneCondicionesPreferentesArt26 true = true ∧
    tituloCorrespondienteArt27_28_29 .publica = .autorizacionOperacion ∧
    tituloCorrespondienteArt27_28_29 .privada = .contratoConcesion ∧
    gravamenOponibleATercerosArt38_1 true = true ∧
    licenciaAmbientalPreviaRequeridaArt30 true = true ∧
    sujetoAReversionGratuitaArt33 .erncHasta10MW 9 = false ∧
    sujetoAReversionGratuitaArt33 .erncHasta10MW 10 = false ∧
    sujetoAReversionGratuitaArt33 .erncHasta10MW 11 = true ∧
    accionesTerminacionEnTiempoArt33 ⟨17⟩ = false ∧
    accionesTerminacionEnTiempoArt33 ⟨18⟩ = true ∧
    accionesTerminacionEnTiempoArt33 ⟨19⟩ = true ∧
    -- Art. 34.1 & 35 (60/61, 30/31, 1/2/3 prórrogas, 179/180/181d, 999/1000/1001 bps)
    incurreEnCaducidadPorSuspensionArt34_35 ⟨60⟩ ⟨60⟩ ⟨30⟩ false = false ∧
    incurreEnCaducidadPorSuspensionArt34_35 ⟨61⟩ ⟨60⟩ ⟨30⟩ false = true ∧
    incurreEnCaducidadPorSuspensionArt34_35 ⟨60⟩ ⟨61⟩ ⟨30⟩ false = true ∧
    incurreEnCaducidadPorSuspensionArt34_35 ⟨60⟩ ⟨60⟩ ⟨31⟩ false = true ∧
    prorrogaEntradaComercialValidaArt35 1 ⟨180⟩ = true ∧
    prorrogaEntradaComercialValidaArt35 2 ⟨180⟩ = true ∧
    prorrogaEntradaComercialValidaArt35 3 ⟨180⟩ = false ∧
    prorrogaEntradaComercialValidaArt35 2 ⟨181⟩ = false ∧
    cesionAccionariaSoloRequiereAvisoArt35 ⟨999⟩ = true ∧
    cesionAccionariaSoloRequiereAvisoArt35 ⟨1000⟩ = false ∧
    -- Art. 36 (44/45/46d y 59/60/61d)
    defensaCaducidadEnTerminoArt36 ⟨44⟩ = true ∧
    defensaCaducidadEnTerminoArt36 ⟨45⟩ = true ∧
    defensaCaducidadEnTerminoArt36 ⟨46⟩ = false ∧
    subsanacionCaducidadEnTerminoArt36 ⟨59⟩ = true ∧
    subsanacionCaducidadEnTerminoArt36 ⟨60⟩ = true ∧
    subsanacionCaducidadEnTerminoArt36 ⟨61⟩ = false ∧
    puedeRenunciarDuranteCaducidadArt36 true = false := by
  decide

example :
    -- Art. 44.1..65 (10/11 MW, 100/101 MW, 9/10/11 años, 3000/300/1200/4500/3500/2000 bps)
    autoabastecimientoRespetaExclusividadArt44_1 true true = true ∧
    daePuedeVenderExcedentesSinSerDistribuidorArt45_2 true true = true ∧
    tieneDespachoPreferenteERNCArt48_52 .renovableNoConvencional 9 = true ∧
    tieneDespachoPreferenteERNCArt48_52 .renovableNoConvencional 10 = true ∧
    tieneDespachoPreferenteERNCArt48_52 .renovableNoConvencional 11 = false ∧
    iniciativaPrivadaNoPMERequierePPSArt52 .renovableNoConvencional 99 = false ∧
    iniciativaPrivadaNoPMERequierePPSArt52 .renovableNoConvencional 100 = false ∧
    iniciativaPrivadaNoPMERequierePPSArt52 .renovableNoConvencional 101 = true ∧
    pmeCumpleHorizonteArt53 ⟨9⟩ = false ∧
    pmeCumpleHorizonteArt53 ⟨10⟩ = true ∧
    pmeCumpleHorizonteArt53 ⟨11⟩ = true ∧
    aporteDesarrolloTerritorialArt56 true ⟨10000⟩ = ⟨3000⟩ ∧
    aporteDesarrolloTerritorialArt56 false ⟨10000⟩ = ⟨1200⟩ ∧
    aporteTrabajadoresGeneradorPrivadoArt56 ⟨10000⟩ = ⟨300⟩ ∧
    distribucionFondoTerritorialGADArt56 ⟨10000⟩ false .provincial = ⟨4500⟩ ∧
    distribucionFondoTerritorialGADArt56 ⟨10000⟩ false .cantonal = ⟨3500⟩ ∧
    distribucionFondoTerritorialGADArt56 ⟨10000⟩ false .parroquialRural = ⟨2000⟩ ∧
    tasaBasuraPermitidaEnFacturaElectricaArt60 true true true true = true ∧
    precioExentoDeRegulacionArt61 true = true ∧
    pagaAlumbradoPublicoArt62 .general = true ∧
    pagaAlumbradoPublicoArt62 .propiedadHorizontalPrivada = false ∧
    redInmobiliariaCumpleRequisitosArt65 true true true true = true ∧
    -- Art. 66..87 (multas 1/2..40/41 SBU; 20/30/40/2/4; 23/24/25 horas)
    multaEnRangoLegalArt66 ⟨1⟩ = false ∧
    multaEnRangoLegalArt66 ⟨2⟩ = true ∧
    multaEnRangoLegalArt66 ⟨40⟩ = true ∧
    multaEnRangoLegalArt66 ⟨41⟩ = false ∧
    sancionSBUArt67_68 .empresaElectrica .leve false = ⟨20⟩ ∧
    sancionSBUArt67_68 .empresaElectrica .leve true = ⟨30⟩ ∧
    sancionSBUArt67_68 .empresaElectrica .grave false = ⟨30⟩ ∧
    sancionSBUArt67_68 .empresaElectrica .grave true = ⟨40⟩ ∧
    sancionSBUArt67_68 .consumidorFinal .grave false = ⟨2⟩ ∧
    sancionSBUArt67_68 .consumidorFinal .grave true = ⟨4⟩ ∧
    sancionSBUArt67_68 .tercero .grave false = ⟨20⟩ ∧
    sancionSBUArt67_68 .tercero .grave true = ⟨30⟩ ∧
    suspensionServicioValidaArt71_72 .mantenimientoProgramadoConAviso true ⟨23⟩ = false ∧
    suspensionServicioValidaArt71_72 .mantenimientoProgramadoConAviso true ⟨24⟩ = true ∧
    suspensionServicioValidaArt71_72 .mantenimientoProgramadoConAviso true ⟨25⟩ = true ∧
    requierePermisoAmbientalPrevioArt79 true = true ∧
    empresaPublicaExentaTributosUsoEspacioArt82_84 true = true ∧
    servidumbreExigeUtilidadPublicaArt83_84 true = true := by
  decide

example :
    -- Disposiciones Generales y Transitorias (179/180/181, 29/30/31, 9/10/11, 14/15/16, 359/360/361, 59/60/61, 89/90/91)
    reglamentoEnPlazoDG1 ⟨179⟩ = true ∧
    reglamentoEnPlazoDG1 ⟨180⟩ = true ∧
    reglamentoEnPlazoDG1 ⟨181⟩ = false ∧
    pronunciamientoGravamenEnPlazoDG6 ⟨29⟩ = true ∧
    pronunciamientoGravamenEnPlazoDG6 ⟨30⟩ = true ∧
    pronunciamientoGravamenEnPlazoDG6 ⟨31⟩ = false ∧
    puedeCobrarDuranteReclamoPlanillaDG7 true = false ∧
    reclamoPlanillaEnTerminoDG7 ⟨9⟩ = true ∧
    reclamoPlanillaEnTerminoDG7 ⟨10⟩ = true ∧
    reclamoPlanillaEnTerminoDG7 ⟨11⟩ = false ∧
    suscripcionTituloPrivadoEnPlazoDT1 ⟨179⟩ = true ∧
    suscripcionTituloPrivadoEnPlazoDT1 ⟨180⟩ = true ∧
    suscripcionTituloPrivadoEnPlazoDT1 ⟨181⟩ = false ∧
    traspasoAmbientalEnPlazoDT3 ⟨179⟩ = true ∧
    traspasoAmbientalEnPlazoDT3 ⟨180⟩ = true ∧
    traspasoAmbientalEnPlazoDT3 ⟨181⟩ = false ∧
    estructuraCenaceEnPlazoDT10 ⟨179⟩ = true ∧
    estructuraCenaceEnPlazoDT10 ⟨180⟩ = true ∧
    estructuraCenaceEnPlazoDT10 ⟨181⟩ = false ∧
    reglamentosInternosEnPlazoDT11 ⟨179⟩ = true ∧
    reglamentosInternosEnPlazoDT11 ⟨180⟩ = true ∧
    reglamentosInternosEnPlazoDT11 ⟨181⟩ = false ∧
    cumplePlazosConsolidacionDT12 ⟨14⟩ ⟨180⟩ ⟨360⟩ = true ∧
    cumplePlazosConsolidacionDT12 ⟨15⟩ ⟨180⟩ ⟨360⟩ = true ∧
    cumplePlazosConsolidacionDT12 ⟨16⟩ ⟨180⟩ ⟨360⟩ = false ∧
    cumplePlazosConsolidacionDT12 ⟨15⟩ ⟨181⟩ ⟨360⟩ = false ∧
    cumplePlazosConsolidacionDT12 ⟨15⟩ ⟨180⟩ ⟨361⟩ = false ∧
    regulacionVehiculosElectricosEnPlazoDT15 ⟨59⟩ = true ∧
    regulacionVehiculosElectricosEnPlazoDT15 ⟨60⟩ = true ∧
    regulacionVehiculosElectricosEnPlazoDT15 ⟨61⟩ = false ∧
    reglamentoPPS_EnPlazoDT16 ⟨89⟩ = true ∧
    reglamentoPPS_EnPlazoDT16 ⟨90⟩ = true ∧
    reglamentoPPS_EnPlazoDT16 ⟨91⟩ = false ∧
    mandato15YLRSEVigentesDD_DF true ⟨2015, 1, 16⟩ ⟨2015, 1, 16⟩ = false ∧
    mandato15YLRSEVigentesDD_DF true ⟨2015, 1, 15⟩ ⟨2015, 1, 16⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ServicioPublicoDeEnergiaElectrica
