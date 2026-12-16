import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque01

Formalización granular integral de las 105 unidades del Bloque01 del
**Código de Comercio** (`codigo-de-comercio`):
- Disposiciones preliminares: principios, operaciones ocasionales, analogía/supletoriedad y costumbre mercantil (Arts. 3–6)
- Actividad mercantil, actos de comercio, mercaderías, exclusiones y deberes del comerciante (Arts. 7–9, 11–13)
- Empresa, establecimiento de comercio, enajenación, matrices y filiales (Arts. 14–21)
- Registro Mercantil, contabilidad, exhibición, valor probatorio y conservación 7 años (Arts. 22–38)
- Capacidad mercantil, sociedad conyugal, NNA emancipados y peculio profesional (Arts. 39–47)
- Mandato mercantil, apoderados generales/especiales y dependientes de comercio (Arts. 48–73)
- Comercio electrónico, contratos inteligentes y teoría general de títulos valores (Arts. 74–108).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-de-comercio"
def codigoPadre : String := "CodigoComercio"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-11"
  , "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19"
  , "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27"
  , "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35"
  , "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43"
  , "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51"
  , "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59"
  , "art-60", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67"
  , "art-68", "art-69", "art-70", "art-71", "art-72", "art-73", "art-74", "art-75"
  , "art-76", "art-77", "art-78", "art-79", "art-80", "art-81", "art-82", "art-83"
  , "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90", "art-91"
  , "art-92", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99"
  , "art-100", "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107"
  , "art-108"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive PrincipioMercantilArt3 where
  | libertadActividadComercial
  | transparencia
  | buenaFe
  | licitudActividadComercial
  | responsabilidadSocialYAmbiental
  | comercioJusto
  | equidadGenero
  | solidaridad
  | identidadCultural
  | respetoDerechosConsumidor
  deriving DecidableEq, Repr, BEq

inductive FuenteSupletoriaArt5 where
  | normaExpresaCodigoComercio
  | analogiaCodigoComercio
  | codigoCivil
  deriving DecidableEq, Repr, BEq

inductive CategoriaActoComercioArt8 where
  | compraventaPermutaMueblesEnajenar
  | arrendamientoSubarrendamientoMuebles
  | operacionEstablecimientoComercio
  | sociedadMercantilYParticipaciones
  | produccionManufacturaCirculacion
  | transporteBienesYPersonas
  | operacionesCOMF
  | representacionComercialTerceros
  | almacenesTiendasEstablecimientos
  | sitiosFisicosOVirtuales
  | contratoSeguro
  | letraCambioPagareLibranza
  | depositoMercaderiasTenenciaOnerosa
  | interrelacionTransporteUsuarios
  | operacionLogistica
  | prendaYGarantias
  | operacionesCredito
  | colaboracionEmpresarialMercantil
  | otrosActosCodigoOAccesorios
  deriving DecidableEq, Repr, BEq

inductive CausalExclusionComercianteArt11 where
  | profesionLiberalOIntelectualArtistica
  | artesano
  | retiroDefinitivoActividadComercial
  deriving DecidableEq, Repr, BEq

inductive ElementoIntegranteEmpresaArt15 where
  | nombreODenominacion
  | signosDistintivosEImagen
  | activosOperativos
  | conocimientoEmpleado
  | carteraClientes
  | derechosObligacionesNoPersonalísimos
  | relacionesJuridicasYDeHecho
  | establecimientosComercio
  deriving DecidableEq, Repr, BEq

inductive ElementoEstablecimientoArt16 where
  | inmuebleInstalacionesYContratosOcupacion
  | inventarioExistencia
  | mobiliarioYContratosUso
  deriving DecidableEq, Repr, BEq

inductive RolSocietarioArt21 where
  | matrizOPrincipal
  | filial
  | independiente
  deriving DecidableEq, Repr, BEq

inductive ResultadoProbatorioContableArt30 where
  | valorAFavorYContraDueno
  | decididoPorLibrosContraparte
  | meritoDemasPruebas
  | feSoloContraDuenoIndivisible
  deriving DecidableEq, Repr, BEq

inductive RegimenCapacidadMenorArt42 where
  | propioConLimitesEdadMinima
  | medianteRepresentanteLegalOGuardador
  deriving DecidableEq, Repr, BEq

inductive ModalidadRepresentacionArt48 where
  | ejercicioPersonal
  | apoderadoVoluntarioGeneral
  | apoderadoVoluntarioEspecial
  deriving DecidableEq, Repr, BEq

inductive RolRelacionDependenciaArt60 where
  | principal
  | dependienteComercio
  deriving DecidableEq, Repr, BEq

inductive PrincipioComercioElectronicoArt75 where
  | neutralidadTecnologica
  | autonomiaVoluntad
  | compatibilidadInternacional
  | equivalenciaFuncional
  deriving DecidableEq, Repr, BEq

inductive SoporteTituloValorArt78 where
  | fisico
  | desmaterializado
  | electronico
  deriving DecidableEq, Repr, BEq

inductive ModalidadCirculacionTituloArt103 where
  | nominativo
  | aLaOrden
  | alPortador
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 3 CCom: catálogo de principios rectores del Código de Comercio. -/
def esPrincipioRectorArt3 (_p : PrincipioMercantilArt3) : Bool := true

/-- Art. 4 CCom: operaciones mercantiles ocasionales no otorgan calidad de comerciante,
    pero sujetan al ejecutante a las normas del Código respecto de dichas operaciones. -/
def calificaComoComerciantePorOcasionalArt4 (esHabitual : Bool) : Bool := esHabitual

def sujetaACodigoPorOperacionOcasionalArt4 (ejecutaOperacionMercantilOcasional : Bool) : Bool :=
  ejecutaOperacionMercantilOcasional

/-- Art. 5 CCom: prelación de fuentes (norma expresa, analogía mercantil, Código Civil). -/
def fuenteAplicableCasoMercantilArt5 (existeReglaExpresaCCom existeCasoAnalogoCCom : Bool) :
    FuenteSupletoriaArt5 :=
  if existeReglaExpresaCCom then .normaExpresaCodigoComercio
  else if existeCasoAnalogoCCom then .analogiaCodigoComercio
  else .codigoCivil

/-- Art. 6 CCom: costumbre mercantil requiere `5` años de observancia, prueba por quien invoca;
    con testigos exige mínimo `5` comerciantes inscritos, y con sentencias exige `2` decisiones
    definitivas expedidas dentro de los `5` años anteriores. -/
def plazoMinimoCostumbreAniosArt6 : Anios := ⟨5⟩
def minTestigosComerciantesCostumbreArt6 : Nat := 5
def minDecisionesJudicialesCostumbreArt6 : Nat := 2
def ventanaDecisionesJudicialesAniosArt6 : Anios := ⟨5⟩

def costumbreMercantilValidaArt6
    (uniformePublicaGeneral : Bool) (aniosObservancia : Nat)
    (porTestigos : Bool) (numTestigosComerciantesIdoneos : Nat)
    (porSentencias : Bool) (numDecisionesDefinitivas maxAntiguedadAnios : Nat) : Bool :=
  let base :=
    uniformePublicaGeneral &&
    aniosObservancia ≥ plazoMinimoCostumbreAniosArt6.valor
  let prueba :=
    (porTestigos && numTestigosComerciantesIdoneos ≥ minTestigosComerciantesCostumbreArt6) ||
    (porSentencias && numDecisionesDefinitivas ≥ minDecisionesJudicialesCostumbreArt6 &&
      maxAntiguedadAnios ≤ ventanaDecisionesJudicialesAniosArt6.valor)
  base && prueba

/-- Art. 7 CCom: definición operativa de actividad mercantil. -/
def esActividadMercantilArt7
    (desarrolloHabitualConSentidoEconomico intervieneComercianteConBeneficioEconomico : Bool) : Bool :=
  desarrolloHabitualConSentidoEconomico || intervieneComercianteConBeneficioEconomico

/-- Art. 8 CCom: calificación legal de actos de comercio. -/
def esActoDeComercioArt8 (_c : CategoriaActoComercioArt8) : Bool := true

/-- Art. 9 CCom: mercadería como bien mueble material o inmaterial objeto de actos mercantiles. -/
def esMercaderiaArt9 (esBienMueble objetoActoMercantil : Bool) : Bool :=
  esBienMueble && objetoActoMercantil

/-- Art. 11 CCom: exclusión de la calidad de comerciante o empresario. -/
def esExcluidoDeCalidadComercianteArt11 (_c : CausalExclusionComercianteArt11) : Bool := true

/-- Art. 12 CCom: presunción legal de ejercicio del comercio. -/
def sePresumeEjerceComercioArt12 (tieneEstablecimientoAbierto seAnunciaOOfertaAlPublico : Bool) : Bool :=
  tieneEstablecimientoAbierto || seAnunciaOOfertaAlPublico

/-- Art. 13 CCom: deberes del comerciante; falta de RUC no resta naturaleza mercantil al acto. -/
def cumpleDeberesComercianteArt13
    (llevaContabilidadOCuenta llevaCorrespondencia tieneRUC tienePermisos conservaInfo
      sinCompetenciaDesleal sinInfraccionConsumidor : Bool) : Bool :=
  llevaContabilidadOCuenta && llevaCorrespondencia && tieneRUC && tienePermisos &&
  conservaInfo && sinCompetenciaDesleal && sinInfraccionConsumidor

def actoMantieneNaturalezaSinRUCArt13 (reuneRequisitosCodigo : Bool) : Bool :=
  reuneRequisitosCodigo

/-- Art. 14 CCom: unidad económica empresa y vinculación con establecimientos de comercio. -/
def establecimientoIntegradoAEmpresaArt14
    (organizadoPorEmpresarioEnLugarDeterminado paraFinesEmpresa : Bool) : Bool :=
  organizadoPorEmpresarioEnLugarDeterminado && paraFinesEmpresa

/-- Art. 15 CCom: pertenencia de elementos a la empresa (excluye contratos personalísimos). -/
def integraEmpresaArt15 (el : ElementoIntegranteEmpresaArt15) (contratoPersonalísimoTitular : Bool) : Bool :=
  match el with
  | .derechosObligacionesNoPersonalísimos => !contratoPersonalísimoTitular
  | _ => true

/-- Art. 16 CCom: elementos constitutivos del establecimiento de comercio. -/
def integraEstablecimientoComercioArt16 (_el : ElementoEstablecimientoArt16) : Bool := true

/-- Art. 17 CCom: operaciones válidas sobre establecimientos de comercio. -/
def operacionSobreEstablecimientoPermitidaArt17
    (transfiereLimitaOModificaPropiedadOAdmin : Bool) : Bool :=
  transfiereLimitaOModificaPropiedadOAdmin

/-- Art. 18 CCom: valoración y transferencia de empresa según método convenido salvo norma contraria. -/
def metodoValoracionEmpresaValidoArt18 (convenidoPorPartes prohibidoPorLey : Bool) : Bool :=
  convenidoPorPartes && !prohibidoPorLey

/-- Art. 19 CCom: enajenación y valoración independiente de bienes de la empresa. -/
def enajenacionBienIndependientePermitidaArt19 (esPropiedadComercianteOImp : Bool) : Bool :=
  esPropiedadComercianteOImp

/-- Art. 20 CCom: fraccionamiento y enajenación independiente de líneas de negocio o segmentos. -/
def fraccionamientoYEnajenacionSegmentoPermitidoArt20 (variasActividadesMercantiles : Bool) : Bool :=
  variasActividadesMercantiles

/-- Art. 21 CCom: identificación de empresas matrices y filiales. -/
def clasificarRelacionSocietariaArt21
    (ejerceControlEconomicoFinancieroAdmin esControlada : Bool) : RolSocietarioArt21 :=
  if ejerceControlEconomicoFinancieroAdmin then .matrizOPrincipal
  else if esControlada then .filial
  else .independiente

/-- Art. 22 CCom: inscripción en Libro de Sujetos Mercantiles; literal f) exige declarar pasivos
    con entidades con jurisdicción coactiva que sobrepasen el `10 %` (`1000` bps) del capital. -/
def umbralPasivoCoactivoBpsArt22 : PuntosBase := ⟨1000⟩

def pasivoCoactivoRequiereInscripcionArt22 (capitalDeclaradoCentavos pasivoCoactivoCentavos : CentavosUSD) : Bool :=
  capitalDeclaradoCentavos.valor > 0 &&
  decide (pasivoCoactivoCentavos.valor * 10000 > capitalDeclaradoCentavos.valor * umbralPasivoCoactivoBpsArt22.valor)

/-- Art. 23 CCom: comunicación de modificaciones en `30` días; si no, inoponible a terceros. -/
def plazoNotificacionModificacionDiasArt23 : Dias := ⟨30⟩

def modificacionSujetoOponibleArt23 (diasDesdeHecho : Dias) (inscrita : Bool) : Bool :=
  inscrita && decide (diasDesdeHecho.valor ≤ plazoNotificacionModificacionDiasArt23.valor)

/-- Art. 24 CCom: actos y objetos mercantiles sujetos a inscripción obligatoria. -/
def actoSujetoInscripcionObjetosArt24
    (esSucursalOGravamen transferenciaTotalActivosOCreditos involucraEmpresaEnCapitulacionOSucesion
      derechosMenorOIncapazSobreEmpresa : Bool) : Bool :=
  esSucursalOGravamen || transferenciaTotalActivosOCreditos ||
  involucraEmpresaEnCapitulacionOSucesion || derechosMenorOIncapazSobreEmpresa

/-- Art. 25 CCom: registro de actos del Art. 24 dentro de `30` días desde generación del acto. -/
def plazoRegistroActosObjetosDiasArt25 : Dias := ⟨30⟩

def registroActoObjetoEnPlazoArt25 (diasDesdeGeneracion : Dias) : Bool :=
  decide (diasDesdeGeneracion.valor ≤ plazoRegistroActosObjetosDiasArt25.valor)

/-- Art. 26 CCom: inoponibilidad de acto no inscrito salvo conocimiento privado del tercero;
    falta o tardía inscripción genera indemnización si causa daño. -/
def actoNoInscritoOponibleArt26 (inscrito conocimientoPrivadoTercero : Bool) : Bool :=
  inscrito || conocimientoPrivadoTercero

def generaResponsabilidadDaniosRegistroArt26 (faltaOTardiaInscripcion causoDanioTercero : Bool) : Bool :=
  faltaOTardiaInscripcion && causoDanioTercero

/-- Art. 27 CCom: certificación de datos públicos libre; copias soporte en proceso requieren autorización. -/
def solicitudInfoRegistroMercantilProcedeArt27
    (esCertificacionDatosPublicos autorizadoPorPartesEnProceso : Bool) : Bool :=
  esCertificacionDatosPublicos || autorizadoPorPartesEnProceso

/-- Art. 28 CCom: obligación general de llevar contabilidad conforme al ordenamiento jurídico. -/
def obligadoLlevarContabilidadArt28 (esComerciante : Bool) : Bool := esComerciante

/-- Art. 29 CCom: exhibición contable parcial previa y determinada (rubros controvertidos);
    confidencialidad obligatoria para peritos. -/
def exhibicionContableParcialValidaArt29
    (relacionConAsunto identificoRubrosControvertidos peritoGuardaConfidencialidad : Bool) : Bool :=
  relacionConAsunto && identificoRubrosControvertidos && peritoGuardaConfidencialidad

/-- Art. 30 CCom: valor probatorio de la contabilidad entre comerciantes y frente a no comerciantes. -/
def valorProbatorioContabilidadArt30
    (contraparteEsComerciante duenoCumpleNormas contraparteCumpleNormas : Bool) :
    ResultadoProbatorioContableArt30 :=
  if !contraparteEsComerciante then .feSoloContraDuenoIndivisible
  else if duenoCumpleNormas then .valorAFavorYContraDueno
  else if contraparteCumpleNormas then .decididoPorLibrosContraparte
  else .meritoDemasPruebas

/-- Art. 31 CCom: prohibición de prueba contra asientos contables propios del comerciante. -/
def admitePruebaContraPropiosAsientosArt31 (esTerceroDistintoComerciante : Bool) : Bool :=
  esTerceroDistintoComerciante

/-- Art. 32 CCom: prohibición de inspección general salvo causales legales taxativas. -/
def exhibicionGeneralContabilidadPermitidaArt32
    (sucesionUniversal comunidadBienes liquidacionSociedad quiebra indiciosAbusoPersonalidadJuridica
      casoExpresoLey : Bool) : Bool :=
  sucesionUniversal || comunidadBienes || liquidacionSociedad || quiebra ||
  indiciosAbusoPersonalidadJuridica || casoExpresoLey

/-- Art. 33 CCom: no traslado forzoso fuera de oficina; examen por juez local en presencia del titular. -/
def diligenciaExamenContableValidaArt33
    (sinTrasladoForzosoFueraOficina enPresenciaComercianteORepresentante : Bool) : Bool :=
  sinTrasladoForzosoFueraOficina && enPresenciaComercianteORepresentante

/-- Art. 34 CCom: negativa injustificada a exhibir libros habilita juramento deferido o libros del solicitante. -/
def procedeDecisionPorNegativaExhibicionArt34
    (contraparteOfreceEstarPorLibros negativaExhibir tieneCausaSuficiente : Bool) : Bool :=
  contraparteOfreceEstarPorLibros && negativaExhibir && !tieneCausaSuficiente

/-- Art. 35 CCom: conservación de libros y soportes hasta fin de liquidación y `7` años después;
    válido archivo en microfilm o discos ópticos. -/
def aniosConservacionPostLiquidacionArt35 : Anios := ⟨7⟩

def cumpleConservacionContableArt35 (liquidacionTerminada : Bool) (aniosDesdeFinLiquidacion : Anios) : Bool :=
  !liquidacionTerminada || decide (aniosDesdeFinLiquidacion.valor ≥ aniosConservacionPostLiquidacionArt35.valor)

/-- Art. 36 CCom: asientos de encargados de contabilidad tienen igual valor que los del titular. -/
def asientoEncargadoTieneIgualValorArt36 (realizadoPorEncargadoContabilidad : Bool) : Bool :=
  realizadoPorEncargadoContabilidad

/-- Art. 37 CCom: deber de respaldo de instrumentos públicos/privados y correos electrónicos. -/
def cumpleRespaldoDocumentalYCorreoArt37 (respaldaInstrumentos respaldaCorreosElectronicos : Bool) : Bool :=
  respaldaInstrumentos && respaldaCorreosElectronicos

/-- Art. 38 CCom: información y recomendaciones de profesionales asistentes sujetas a sigilo legal. -/
def protegidoPorSigiloProfesionalArt38 (asistenciaProfesionalAlComerciante : Bool) : Bool :=
  asistenciaProfesionalAlComerciante

/-- Art. 39 CCom: capacidad para ejercer actividad mercantil según Código Civil y requisitos especiales. -/
def puedeEjercerActividadMercantilArt39
    (capazContratarCodigoCivil cumpleRequisitosAdicionalesActividad : Bool) : Bool :=
  capazContratarCodigoCivil && cumpleRequisitosAdicionalesActividad

/-- Art. 40 CCom: prohibición de comerciar a servidores públicos prohibidos y quebrados/insolventes no rehabilitados. -/
def prohibidoEjercerComercioArt40
    (servidorPublicoProhibido quebradoOInsolvente rehabilitado : Bool) : Bool :=
  servidorPublicoProhibido || (quebradoOInsolvente && !rehabilitado)

/-- Art. 41 CCom: incapaces comunes carecen de capacidad mercantil salvo excepciones legales. -/
def tieneCapacidadMercantilConExcepcionesArt41 (capazLeyComun excepcionLegalAplicable : Bool) : Bool :=
  capazLeyComun || excepcionLegalAplicable

/-- Art. 42 CCom: régimen de capacidad de NNA emancipados vs no emancipados/bajo guarda. -/
def regimenEjercicioMercantilMenorArt42 (esEmancipado : Bool) : RegimenCapacidadMenorArt42 :=
  if esEmancipado then .propioConLimitesEdadMinima
  else .medianteRepresentanteLegalOGuardador

/-- Art. 43 CCom: responsabilidad patrimonial universal del comerciante salvo bienes inembargables. -/
def bienEjecutablePorDeudaMercantilArt43 (esInembargable : Bool) : Bool := !esInembargable

/-- Art. 44 CCom: obligación de la sociedad conyugal salvo disolución o capitulaciones excluyentes o Art. 181 inc. 1 CC. -/
def obligaSociedadConyugalArt44
    (existeDisolucionOCapitulacionExcluyente esActoArt181Inciso1CC : Bool) : Bool :=
  !existeDisolucionOCapitulacionExcluyente && !esActoArt181Inciso1CC

/-- Art. 45 CCom: NNA emancipado con edad mínima laboral requiere autorización expresa de tutor registrada
    o ejercicio público sin protesta previa del tutor. -/
def nnaEmancipadoAutorizadoComerciarArt45
    (cumpleEdadMinimaLaboral autorizacionExpresaRegistrada ejercicioPublico protestaPreviaTutor : Bool) :
    Bool :=
  cumpleEdadMinimaLaboral &&
  (autorizacionExpresaRegistrada || (ejercicioPublico && !protestaPreviaTutor))

/-- Art. 46 CCom: NNA emancipado autorizado para trabajar es plenamente capaz para comercio, juicio e hipoteca/venta. -/
def nnaEmancipadoCapazComercioYInmueblesArt46
    (emancipado autorizadoTrabajar cumpleSolemnidadesCCInmuebles : Bool) : Bool :=
  emancipado && autorizadoTrabajar && cumpleSolemnidadesCCInmuebles

/-- Art. 47 CCom: obligación del NNA que administra peculio profesional limitada al monto de dicho peculio. -/
def montoMaximoObligacionPeculioArt47
    (administraPeculioConAutorizacion : Bool) (montoDeudaCentavos montoPeculioCentavos : CentavosUSD) :
    CentavosUSD :=
  if administraPeculioConAutorizacion then ⟨Nat.min montoDeudaCentavos.valor montoPeculioCentavos.valor⟩
  else ⟨0⟩

/-- Art. 48 CCom: ejercicio empresarial individual personal o mediante apoderados voluntarios. -/
def modalidadEjercicioValidaArt48 (_m : ModalidadRepresentacionArt48) : Bool := true

/-- Art. 49 CCom: actuación de incapaces únicamente a través de representantes legales señalados. -/
def actuacionIncapazValidaArt49 (actuaPorRepresentanteCodigo : Bool) : Bool :=
  actuaPorRepresentanteCodigo

/-- Art. 50 CCom: mandato mercantil regulado por capítulo específico y supletoriamente por Código Civil. -/
def aplicaCodigoCivilSupletorioMandatoArt50 (previstoEnCapituloMercantil : Bool) : Bool :=
  !previstoEnCapituloMercantil

/-- Art. 51 CCom: mandato general o especial por escritura pública e inscrito en Libro de Sujetos Mercantiles. -/
def mandatoMercantilFormalizadoArt51 (escrituraPublica inscritoLibroSujetosMercantiles : Bool) : Bool :=
  escrituraPublica && inscritoLibroSujetosMercantiles

/-- Art. 52 CCom: mandato aparente en establecimiento reputa acto del comerciante salvo mala fe del destinatario. -/
def actoAparenteEnEstablecimientoObligaArt52
    (aparienciaODadoAConocer destinatarioConociaFaltaPoder : Bool) : Bool :=
  aparienciaODadoAConocer && !destinatarioConociaFaltaPoder

/-- Art. 53 CCom: negocio en manifiesta contraposición de intereses perceptible con mediana diligencia es rescindible. -/
def negocioContraposicionInteresesRescindibleArt53
    (manifiestaContraposicion perceptibleMedianaDiligencia : Bool) : Bool :=
  manifiestaContraposicion && perceptibleMedianaDiligencia

/-- Art. 54 CCom: prohibición de autocontratación salvo autorización expresa; su infracción es rescindible. -/
def autocontratoMercantilValidoArt54 (esAutocontrato tieneAutorizacionExpresa : Bool) : Bool :=
  !esAutocontrato || tieneAutorizacionExpresa

/-- Art. 55 CCom: facultades del apoderado general (giro ordinario; gravar/enajenar activos exige poder especial;
    limitaciones inoponibles a terceros de buena fe). -/
def actoApoderadoGeneralValidoArt55
    (dentroGiroOrdinario esGravarOEnajenarActivos tienePoderEspecial terceroBuenaFe : Bool) : Bool :=
  if esGravarOEnajenarActivos then tienePoderEspecial
  else dentroGiroOrdinario || terceroBuenaFe

/-- Art. 56 CCom: apoderado general dentro de poder o notoriamente integrado en giro obliga al empresario. -/
def actoApoderadoGeneralObligaEmpresarioArt56
    (actuaEnAmbitoPoder notoriamenteIntegradoEnGiro : Bool) : Bool :=
  actuaEnAmbitoPoder || notoriamenteIntegradoEnGiro

/-- Art. 57 CCom: modificación/revocación de poder general inoponible si no se anota, salvo conocimiento previo. -/
def revocacionPoderGeneralOponibleArt57 (anotadaEnRegistro terceroConociaAlPerfeccionarse : Bool) : Bool :=
  anotadaEnRegistro || terceroConociaAlPerfeccionarse

/-- Art. 58 CCom: apoderado especial sujeto estrictamente a las instrucciones conferidas. -/
def apoderadoEspecialCumpleMandatoArt58 (actuaDentroInstruccionesConferidas : Bool) : Bool :=
  actuaDentroInstruccionesConferidas

/-- Art. 59 CCom: definición de auxiliares del comerciante (subalternos en dependencia laboral y dirección). -/
def esAuxiliarComercianteArt59 (empleadoSubalterno bajoDependenciaYDireccion : Bool) : Bool :=
  empleadoSubalterno && bajoDependenciaYDireccion

/-- Art. 60 CCom: clasificación terminológica entre principal y dependiente de comercio. -/
def identificarRolDependenciaArt60 (esEmpleadoSubalterno : Bool) : RolRelacionDependenciaArt60 :=
  if esEmpleadoSubalterno then .dependienteComercio else .principal

/-- Art. 61 CCom: requisitos legales de aptitud del dependiente. -/
def dependienteAptoArt61
    (capazObligarse cumpleRequisitosAdicionales tieneProhibicionOIncompatibilidad : Bool) : Bool :=
  capazObligarse && cumpleRequisitosAdicionales && !tieneProhibicionOIncompatibilidad

/-- Art. 62 CCom: régimen laboral del dependiente y derecho a indemnización por pérdidas y gastos extraordinarios. -/
def tieneDerechoIndemnizacionGastoExtraArt62 (consecuenciaInmediataServicio : Bool) : Bool :=
  consecuenciaInmediataServicio

/-- Art. 63 CCom: dependientes que alternan con terceros o apariencia pública sin protesta obligan al principal. -/
def actuacionDependienteObligaPrincipalArt63
    (enEstablecimientoOAlternaPublicamente huboReclamacionPrincipal indicoObrarPorPoderFuera : Bool) :
    Bool :=
  !huboReclamacionPrincipal && (enEstablecimientoOAlternaPublicamente || indicoObrarPorPoderFuera)

/-- Art. 64 CCom: autorización para correspondencia, títulos valores, cauciones o dependiente viajero exige escritura pública. -/
def autorizacionDependienteFormalmenteValidaArt64
    (suscribeTitulosCaucionesOViajero otorgadaEscrituraPublica comunicadaATerceros : Bool) : Bool :=
  if suscribeTitulosCaucionesOViajero then otorgadaEscrituraPublica
  else comunicadaATerceros

/-- Art. 65 CCom: facultad de cobro de dependientes al por menor, al por mayor contado en almacén, o con firma autorizada. -/
def dependienteAutorizadoCobrarArt65
    (ventaPorMenor ventaPorMayorContadoEnAlmacen firmaPrincipalOAutorizado : Bool) : Bool :=
  ventaPorMenor || ventaPorMayorContadoEnAlmacen || firmaPrincipalOAutorizado

/-- Art. 66 CCom: facultad de conferir poderes generales o especiales a dependientes. -/
def poderConferidoADependientePermitidoArt66 (conferidoPorEmpresario : Bool) : Bool :=
  conferidoPorEmpresario

/-- Art. 67 CCom: violación de instrucciones o abuso de confianza del dependiente no exonera al principal. -/
def principalObligadoPeseAAbusoDependienteArt67 (dependienteCelebroContrato : Bool) : Bool :=
  dependienteCelebroContrato

/-- Art. 68 CCom: responsabilidad personal del dependiente salvo las cinco presunciones legales de obrar por principal. -/
def dependienteObligadoPersonalmenteArt68
    (expresoPoder giroOrdinario ordenPrincipal ratificado provechoPrincipal dentroEstablecimiento : Bool) :
    Bool :=
  !(expresoPoder || giroOrdinario || ordenPrincipal || ratificado || provechoPrincipal || dentroEstablecimiento)

/-- Art. 69 CCom: prohibición de delegar sin consentimiento; principal queda obligado si hay provecho o acto en local. -/
def delegacionDependienteObligaPrincipalArt69
    (consentimientoPrincipal provechoPrincipal actoEnEstablecimiento : Bool) : Bool :=
  consentimientoPrincipal || provechoPrincipal || actoEnEstablecimiento

/-- Art. 70 CCom: prohibición de tráfico por cuenta propia en mismo género sin autorización expresa;
    utilidades para el principal y pérdidas para el dependiente. -/
def utilidadesTraficoDependientePertenecenAPrincipalArt70
    (mismoGenero autorizadoExpresamente : Bool) : Bool :=
  mismoGenero && !autorizadoExpresamente

/-- Art. 71 CCom: revocación de poder especial del dependiente solo oponible si revocada en misma forma y comunicada. -/
def revocacionPoderDependienteOponibleArt71
    (revocadaMismaForma dadaAConocerDebidamente : Bool) : Bool :=
  revocadaMismaForma && dadaAConocerDebidamente

/-- Art. 72 CCom: causales mercantiles específicas de extinción del mandato de dependientes. -/
def mandatoDependienteExtinguidoArt72
    (inhabilitacionAbsoluta enajenacionEstablecimiento perdioCondicion causalCivil : Bool) : Bool :=
  inhabilitacionAbsoluta || enajenacionEstablecimiento || perdioCondicion || causalCivil

/-- Art. 73 CCom: multas por infracciones del dependiente ejecutables sobre bienes de la empresa con repetición. -/
def multaEjecutableSobreEmpresaConRepeticionArt73 (infraccionEnGestionesEmpleo : Bool) : Bool :=
  infraccionEnGestionesEmpleo

/-- Art. 74 CCom: definición de comercio electrónico. -/
def esComercioElectronicoArt74 (transaccionBienesOServicios porMediosElectronicos : Bool) : Bool :=
  transaccionBienesOServicios && porMediosElectronicos

/-- Art. 75 CCom: principios de interpretación de comercio electrónico. -/
def esPrincipioComercioElectronicoArt75 (_p : PrincipioComercioElectronicoArt75) : Bool := true

/-- Art. 76 CCom: definición de contrato comercial de servicios electrónicos. -/
def esContratoServiciosElectronicosArt76
    (habilitaPlataformaElectronica permiteTransaccionMercantilOServicio : Bool) : Bool :=
  habilitaPlataformaElectronica && permiteTransaccionMercantilOServicio

/-- Art. 77 CCom: contratos inteligentes (ejecución automática sin valoración humana y responsabilidad de controladores). -/
def contratoInteligenteEjecutaAutomaticamenteArt77
    (condicionPreprogramadaDisparada sinValoracionHumana : Bool) : Bool :=
  condicionPreprogramadaDisparada && sinValoracionHumana

/-- Art. 78 CCom: títulos valores físicos, desmaterializados o electrónicos producen efectos si cumplen menciones legales. -/
def tituloValorProduceEfectosArt78 (_s : SoporteTituloValorArt78) (contieneMencionesYRequisitosLey : Bool) : Bool :=
  contieneMencionesYRequisitosLey

/-- Art. 79 CCom: obligación conforme al tenor literal del título salvo salvedades compatibles con su esencia. -/
def obligadoConformeTenorLiteralArt79 (firmoTitulo salvedadCompatibleEsencia : Bool) : Bool :=
  firmoTitulo && !salvedadCompatibleEsencia

/-- Art. 80 CCom: intereses en títulos valores (tope tasa legal BCE, mora = `1.1`x tasa legal = `11/10`,
    y firma/signo mecánico protocolizado). -/
def factorMoraDecimasArt80 : Nat := 11

def tasaMaximaMoraBpsArt80 (tasaMaximaLegalBps : PuntosBase) : PuntosBase :=
  ⟨(tasaMaximaLegalBps.valor * factorMoraDecimasArt80) / 10⟩

def tituloValorCumpleRequisitosArt80
    (mencionaDerechoYValor tieneFirmaOSignoProtocolizado : Bool)
    (tasaPactadaBps tasaMaximaLegalBps : PuntosBase) : Bool :=
  mencionaDerechoYValor && tieneFirmaOSignoProtocolizado &&
  decide (tasaPactadaBps.valor ≤ tasaMaximaLegalBps.valor)

/-- Art. 81 CCom: determinación del lugar de cumplimiento del título valor. -/
def lugarCumplimientoDeterminableArt81
    (senalaLugar tieneDomicilioCreador esRepresentativoMercaderiasEntrega : Bool) : Bool :=
  senalaLugar || tieneDomicilioCreador || esRepresentativoMercaderiasEntrega

/-- Art. 82 CCom: llenado válido de espacios en blanco del título valor. -/
def llenadoEspaciosBlancoValidoArt82
    (conformeInstruccionesSuscriptor sinInstruccionesNoAlteraNaturaleza : Bool) : Bool :=
  conformeInstruccionesSuscriptor || sinInstruccionesNoAlteraNaturaleza

/-- Art. 83 CCom: monto en palabras prevalece sobre cifras; múltiples cifras en ambos invalida título. -/
def importeTituloValidoYPrevalenteCentavosArt83
    (multiplesCifrasEnNumerosYPalabras : Bool) (montoPalabrasCentavos : CentavosUSD) : CentavosUSD :=
  if multiplesCifrasEnNumerosYPalabras then ⟨0⟩ else montoPalabrasCentavos

/-- Art. 84 CCom: exhibición del título físico, certificado de registro o soporte electrónico. -/
def ejercicioDerechoTituloValidoArt84
    (_s : SoporteTituloValorArt78) (exhibeDocumentoOCertificacion pagoParcialAnotado : Bool) : Bool :=
  exhibeDocumentoOCertificacion && pagoParcialAnotado

/-- Art. 85 CCom: eficacia desde entrega al tenedor (salvo custodia o transporte); presunción por posesión distinta. -/
def tituloValorEficazArt85 (cumpleRequisitos entregadoATenedor entregaSoloCustodiaOTransporte : Bool) : Bool :=
  cumpleRequisitos && entregadoATenedor && !entregaSoloCustodiaOTransporte

/-- Art. 86 CCom: definición de tenedor o poseedor legítimo conforme a la ley. -/
def esTenedorLegitimoArt86 (poseeConformeALey : Bool) : Bool := poseeConformeALey

/-- Art. 87 CCom: independencia de las obligaciones de cada suscriptor del título valor. -/
def suscriptorValidoObligadoPeseAOtroInvalidoArt87 (firmaPropiaValida : Bool) : Bool :=
  firmaPropiaValida

/-- Art. 88 CCom: solidaridad de múltiples suscriptores y limitación expresa de responsabilidad de cedentes. -/
def obligadoSolidariamenteTituloArt88 (esSuscriptorOCedente cedenteLimitoConLeyenda : Bool) : Bool :=
  esSuscriptorOCedente && !cedenteLimitoConLeyenda

/-- Art. 89 CCom: transferencia del título comprende derecho principal y derechos accesorios. -/
def transferenciaIncluyeAccesoriosArt89 (tituloTransferidoValidamente : Bool) : Bool :=
  tituloTransferidoValidamente

/-- Art. 90 CCom: reivindicación, secuestro o gravamen requiere comprensión material del título. -/
def gravamenSobreTituloSurteEfectoArt90 (comprendeTituloMaterialmente : Bool) : Bool :=
  comprendeTituloMaterialmente

/-- Art. 91 CCom: fianza regida por Código Civil salvo regla específica de aval cambiario. -/
def aplicaReglaAvalEspecialArt91 (leyDisponeEfectosAval : Bool) : Bool := leyDisponeEfectosAval

/-- Art. 92 CCom: formalidades de fianza o aval y sola firma interpretada como aval solidario. -/
def avalTituloValidoArt92
    (enTituloAdheridoOElectronico enEscritoSeparadoConId llevaFirma formulaAvalOSolaFirma : Bool) : Bool :=
  (enTituloAdheridoOElectronico || enEscritoSeparadoConId) && llevaFirma && formulaAvalOSolaFirma

/-- Art. 93 CCom: alcance cuantitativo del aval (monto mencionado o importe total del título). -/
def montoGarantizadoAvalArt93
    (mencionaCantidad : Bool) (montoMencionadoCentavos importeTotalTituloCentavos : CentavosUSD) :
    CentavosUSD :=
  if mencionaCantidad then montoMencionadoCentavos else importeTotalTituloCentavos

/-- Art. 94 CCom: obligación del avalista válida aun cuando no lo sea la del avalado. -/
def obligacionAvalistaValidaArt94 (avalValidoFormalmente : Bool) : Bool := avalValidoFormalmente

/-- Art. 95 CCom: aval sin indicación de avalado en título multiemisor garantiza solidariamente a todos. -/
def avalGarantizaATodasLasPartesArt95 (multiplesEmisores indicaPersonaAvalada : Bool) : Bool :=
  multiplesEmisores && !indicaPersonaAvalada

/-- Art. 96 CCom: avalista que paga adquiere derechos del título contra avalado y responsables anteriores. -/
def avalistaAdquiereDerechosTituloArt96 (avalistaPago : Bool) : Bool := avalistaPago

/-- Art. 97 CCom: representación al suscribir títulos y representación aparente por hechos u omisiones graves. -/
def suscripcionRepresentanteVinculaRepresentadoArt97
    (tienePoderEscritoYAludioCalidad aparienciaPorHechosUOmisionesGraves : Bool) : Bool :=
  tienePoderEscritoYAludioCalidad || aparienciaPorHechosUOmisionesGraves

/-- Art. 98 CCom: representantes legales y apoderados inscritos reputados autorizados para suscribir títulos. -/
def representanteInscritoAutorizadoArt98 (nombramientoOMandatoInscrito : Bool) : Bool :=
  nombramientoOMandatoInscrito

/-- Art. 99 CCom: suscriptor sin poder queda obligado personalmente; ratificación expresa/tácita transfiere obligación. -/
def suscriptorSinPoderObligadoPersonalmenteArt99
    (careciaPoder huboRatificacionExpresaOTacita : Bool) : Bool :=
  careciaPoder && !huboRatificacionExpresaOTacita

/-- Art. 100 CCom: título representativo de mercaderías otorga disposición exclusiva y acción de reembolso. -/
def tenedorMercaderiasTieneAccionDirectaORegresoArt100
    (esTenedorLegitimo rechazoOIncumplimientoEntrega : Bool) : Bool :=
  esTenedorLegitimo && rechazoOIncumplimientoEntrega

/-- Art. 101 CCom: títulos creados en el extranjero valen si cumplen requisitos mínimos de ley de creación. -/
def tituloExtranjeroValidoArt101 (cumpleMinimosLeyCreacion : Bool) : Bool :=
  cumpleMinimosLeyCreacion

/-- Art. 102 CCom: exclusión de normas generales cuando la ley establece efectos específicos o diferentes. -/
def aplicaNormasGeneralesTituloArt102 (leyEstableceEfectosDiferentes : Bool) : Bool :=
  !leyEstableceEfectosDiferentes

/-- Art. 103 CCom: título valor nominativo exige mención del beneficiario en texto del documento. -/
def esTituloNominativoArt103 (m : ModalidadCirculacionTituloArt103) (mencionaBeneficiarioEnTexto : Bool) : Bool :=
  match m with
  | .nominativo => mencionaBeneficiarioEnTexto
  | _ => false

/-- Art. 104 CCom: título a la orden pagadero al primer tomador o último adquirente en cadena regular. -/
def esTenedorLegitimoTituloALaOrdenArt104 (esPrimerTomadorOUltimoAdquirente : Bool) : Bool :=
  esPrimerTomadorOUltimoAdquirente

/-- Art. 105 CCom: cláusulas que configuran título a la orden. -/
def esTituloALaOrdenArt105
    (aFavorPersonaDeterminada tieneClausulaALaOrdenEndosoNegociableODenominacion : Bool) : Bool :=
  aFavorPersonaDeterminada && tieneClausulaALaOrdenEndosoNegociableODenominacion

/-- Art. 106 CCom: transferencia de título a la orden sin endoso permite accionar por relación jurídica o enriquecimiento. -/
def procedeAccionSinEndosoArt106 (relacionJuridicaConTransferente enriquecimientoSinCausa : Bool) : Bool :=
  relacionJuridicaConTransferente || enriquecimientoSinCausa

/-- Art. 107 CCom: derecho de repetición del endosante que paga contra previos sin cláusula exoneratoria y emisor. -/
def endosanteQuePagaPuedeRepetirArt107
    (contraEndosanteSinExoneracion serieIninterrumpidaContraEmisor : Bool) : Bool :=
  contraEndosanteSinExoneracion || serieIninterrumpidaContraEmisor

/-- Art. 108 CCom: endoso de títulos a la orden regulado por normas de letra de cambio o pagaré. -/
def formaEndosoTituloALaOrdenValidaArt108 (cumpleReglasEndosoLetraOPagare : Bool) : Bool :=
  cumpleReglasEndosoLetraOPagare

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque01 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-3", categoria := .definicion, resumen := "Principios rectores del Código de Comercio (libertad, buena fe, transparencia, licitud, comercio justo y otros).", funcionesAsociadas := ["PrincipioMercantilArt3", "esPrincipioRectorArt3"] }
  , { unidadId := "art-4", categoria := .regla_determinista, resumen := "Operaciones mercantiles ocasionales sujetan al Código sin conferir calidad de comerciante.", funcionesAsociadas := ["calificaComoComerciantePorOcasionalArt4", "sujetaACodigoPorOperacionOcasionalArt4"] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Regla de analogía interna, supletoriedad del Código Civil y carácter supletorio mercantil.", funcionesAsociadas := ["FuenteSupletoriaArt5", "fuenteAplicableCasoMercantilArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Requisitos de la costumbre mercantil (5 años de observancia; prueba por 5 comerciantes o 2 sentencias en 5 años).", funcionesAsociadas := ["plazoMinimoCostumbreAniosArt6", "minTestigosComerciantesCostumbreArt6", "minDecisionesJudicialesCostumbreArt6", "ventanaDecisionesJudicialesAniosArt6", "costumbreMercantilValidaArt6"] }
  , { unidadId := "art-7", categoria := .definicion, resumen := "Definición de actividades mercantiles por habitualidad económica o intervención de comerciante con fin de beneficio.", funcionesAsociadas := ["esActividadMercantilArt7"] }
  , { unidadId := "art-8", categoria := .definicion, resumen := "Enumeración legal de los actos de comercio y cláusula de conexidad.", funcionesAsociadas := ["CategoriaActoComercioArt8", "esActoDeComercioArt8"] }
  , { unidadId := "art-9", categoria := .definicion, resumen := "Definición de mercadería o mercancía como bien mueble material o inmaterial objeto de acto mercantil.", funcionesAsociadas := ["esMercaderiaArt9"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Exclusión de calidad de comerciante para profesiones liberales, artesanos y retirados definitivamente.", funcionesAsociadas := ["CausalExclusionComercianteArt11", "esExcluidoDeCalidadComercianteArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Presunción legal de ejercicio del comercio por establecimiento abierto o anuncio público.", funcionesAsociadas := ["sePresumeEjerceComercioArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Deberes específicos de los comerciantes; falta de RUC no priva de naturaleza mercantil al acto.", funcionesAsociadas := ["cumpleDeberesComercianteArt13", "actoMantieneNaturalezaSinRUCArt13"] }
  , { unidadId := "art-14", categoria := .definicion, resumen := "Definición de empresa y establecimiento de comercio y su relación múltiple.", funcionesAsociadas := ["establecimientoIntegradoAEmpresaArt14"] }
  , { unidadId := "art-15", categoria := .definicion, resumen := "Elementos integrantes de la empresa salvo contratos personalísimos.", funcionesAsociadas := ["ElementoIntegranteEmpresaArt15", "integraEmpresaArt15"] }
  , { unidadId := "art-16", categoria := .definicion, resumen := "Elementos que comprende el establecimiento de comercio.", funcionesAsociadas := ["ElementoEstablecimientoArt16", "integraEstablecimientoComercioArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Operaciones de arrendamiento, usufructo, anticresis u otras sobre establecimientos de comercio.", funcionesAsociadas := ["operacionSobreEstablecimientoPermitidaArt17"] }
  , { unidadId := "art-18", categoria := .regla_derrotable, resumen := "Valoración económica y transferencia de empresa por método convenido salvo norma legal en contrario.", funcionesAsociadas := ["metodoValoracionEmpresaValidoArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Enajenación y valoración independiente de cada bien tangible o intangible de la empresa.", funcionesAsociadas := ["enajenacionBienIndependientePermitidaArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Fraccionamiento y enajenación independiente de líneas de negocio o segmentos empresariales.", funcionesAsociadas := ["fraccionamientoYEnajenacionSegmentoPermitidoArt20"] }
  , { unidadId := "art-21", categoria := .definicion, resumen := "Definición de empresa matriz o principal y filial según control económico, financiero y administrativo.", funcionesAsociadas := ["RolSocietarioArt21", "clasificarRelacionSocietariaArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Inscripción en Libro de Sujetos Mercantiles y umbral del 10 % en pasivos con entidades coactivas.", funcionesAsociadas := ["umbralPasivoCoactivoBpsArt22", "pasivoCoactivoRequiereInscripcionArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Plazo de 30 días para comunicar modificaciones registrales bajo sanción de inoponibilidad.", funcionesAsociadas := ["plazoNotificacionModificacionDiasArt23", "modificacionSujetoOponibleArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Actos y objetos mercantiles sujetos a inscripción obligatoria en el Registro Mercantil.", funcionesAsociadas := ["actoSujetoInscripcionObjetosArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Plazo de 30 días desde la generación del acto para inscribir actos y objetos mercantiles.", funcionesAsociadas := ["plazoRegistroActosObjetosDiasArt25", "registroActoObjetoEnPlazoArt25"] }
  , { unidadId := "art-26", categoria := .regla_derrotable, resumen := "Inoponibilidad de actos no inscritos salvo conocimiento privado y responsabilidad por daños.", funcionesAsociadas := ["actoNoInscritoOponibleArt26", "generaResponsabilidadDaniosRegistroArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Acceso público a certificaciones registrales y autorización de partes para copias soporte en proceso.", funcionesAsociadas := ["solicitudInfoRegistroMercantilProcedeArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Obligación general de los comerciantes de llevar contabilidad conforme al ordenamiento.", funcionesAsociadas := ["obligadoLlevarContabilidadArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Exhibición contable parcial sobre rubros controvertidos, capturas digitales y sigilo de peritos.", funcionesAsociadas := ["exhibicionContableParcialValidaArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Valor probatorio de libros contables entre comerciantes y principio de indivisibilidad frente a no comerciantes.", funcionesAsociadas := ["ResultadoProbatorioContableArt30", "valorProbatorioContabilidadArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Fe de los libros contra el comerciante que los lleva sin prueba en contrario.", funcionesAsociadas := ["admitePruebaContraPropiosAsientosArt31"] }
  , { unidadId := "art-32", categoria := .regla_derrotable, resumen := "Prohibición de inspección general de contabilidad salvo casos taxativos de ley.", funcionesAsociadas := ["exhibicionGeneralContabilidadPermitidaArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Prohibición de traslado forzoso de contabilidad fuera de oficina y examen en presencia del titular.", funcionesAsociadas := ["diligenciaExamenContableValidaArt33"] }
  , { unidadId := "art-34", categoria := .regla_derrotable, resumen := "Efectos de negativa injustificada a exhibir libros contables ofrecidos por la contraparte.", funcionesAsociadas := ["procedeDecisionPorNegativaExhibicionArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Conservación obligatoria de libros contables y comprobantes hasta 7 años después de la liquidación.", funcionesAsociadas := ["aniosConservacionPostLiquidacionArt35", "cumpleConservacionContableArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Equivalencia probatoria de registros contables asentados por encargados respecto de titulares.", funcionesAsociadas := ["asientoEncargadoTieneIgualValorArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Deber de resguardo de documentos públicos/privados y correos electrónicos sobre actos jurídicos.", funcionesAsociadas := ["cumpleRespaldoDocumentalYCorreoArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Sigilo profesional sobre informaciones y recomendaciones de profesionales asistentes.", funcionesAsociadas := ["protegidoPorSigiloProfesionalArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Capacidad general mercantil vinculada a la capacidad civil y requisitos legales especiales.", funcionesAsociadas := ["puedeEjercerActividadMercantilArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Inhabilidad mercantil de servidores públicos prohibidos y quebrados/insolventes no rehabilitados.", funcionesAsociadas := ["prohibidoEjercerComercioArt40"] }
  , { unidadId := "art-41", categoria := .regla_derrotable, resumen := "Incapacidad mercantil de incapaces civiles salvo excepciones legales expresas.", funcionesAsociadas := ["tieneCapacidadMercantilConExcepcionesArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Capacidad de NNA emancipados y representación legal/guarda de no emancipados con intereses empresariales.", funcionesAsociadas := ["RegimenCapacidadMenorArt42", "regimenEjercicioMercantilMenorArt42"] }
  , { unidadId := "art-43", categoria := .regla_derrotable, resumen := "Responsabilidad patrimonial universal del comerciante salvo bienes inembargables.", funcionesAsociadas := ["bienEjecutablePorDeudaMercantilArt43"] }
  , { unidadId := "art-44", categoria := .regla_derrotable, resumen := "Responsabilidad de la sociedad conyugal salvo disolución, capitulaciones o Art. 181 inc. 1 CC.", funcionesAsociadas := ["obligaSociedadConyugalArt44"] }
  , { unidadId := "art-45", categoria := .regla_derrotable, resumen := "Autorización expresa registrada o tácita sin protesta del tutor para comercio de NNA emancipado.", funcionesAsociadas := ["nnaEmancipadoAutorizadoComerciarArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Plena capacidad mercantil, procesal e inmobiliaria del NNA emancipado autorizado a trabajar.", funcionesAsociadas := ["nnaEmancipadoCapazComercioYInmueblesArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Limitación de responsabilidad mercantil del NNA al monto de su peculio profesional.", funcionesAsociadas := ["montoMaximoObligacionPeculioArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Ejercicio empresarial individual por sí mismo o por apoderados voluntarios generales o especiales.", funcionesAsociadas := ["ModalidadRepresentacionArt48", "modalidadEjercicioValidaArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Actuación necesaria de incapaces mediante representantes determinados por el Código.", funcionesAsociadas := ["actuacionIncapazValidaArt49"] }
  , { unidadId := "art-50", categoria := .definicion, resumen := "Definición de mandato mercantil y aplicación supletoria del Código Civil.", funcionesAsociadas := ["aplicaCodigoCivilSupletorioMandatoArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Solemnidad de escritura pública e inscripción registral del mandato mercantil.", funcionesAsociadas := ["mandatoMercantilFormalizadoArt51"] }
  , { unidadId := "art-52", categoria := .regla_derrotable, resumen := "Eficacia del mandato aparente en el establecimiento salvo conocimiento de falta de poder.", funcionesAsociadas := ["actoAparenteEnEstablecimientoObligaArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Rescisión e indemnización por negocios del representante en manifiesta contraposición de intereses.", funcionesAsociadas := ["negocioContraposicionInteresesRescindibleArt53"] }
  , { unidadId := "art-54", categoria := .regla_derrotable, resumen := "Prohibición de autocontratación del representante mercantil salvo autorización expresa.", funcionesAsociadas := ["autocontratoMercantilValidoArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Facultades del apoderado general en el giro ordinario y poder especial para gravar/enajenar activos.", funcionesAsociadas := ["actoApoderadoGeneralValidoArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Obligación directa del empresario por actos del apoderado general integrados al giro.", funcionesAsociadas := ["actoApoderadoGeneralObligaEmpresarioArt56"] }
  , { unidadId := "art-57", categoria := .regla_derrotable, resumen := "Inoponibilidad de modificación o revocación no anotada del poder general salvo conocimiento.", funcionesAsociadas := ["revocacionPoderGeneralOponibleArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Designación de apoderados especiales sujetos a las instrucciones conferidas.", funcionesAsociadas := ["apoderadoEspecialCumpleMandatoArt58"] }
  , { unidadId := "art-59", categoria := .definicion, resumen := "Definición de auxiliares del comerciante en relación de dependencia laboral.", funcionesAsociadas := ["esAuxiliarComercianteArt59"] }
  , { unidadId := "art-60", categoria := .definicion, resumen := "Denominación legal de dependientes de comercio y principal.", funcionesAsociadas := ["RolRelacionDependenciaArt60", "identificarRolDependenciaArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Requisitos de capacidad y ausencia de incompatibilidades de los dependientes.", funcionesAsociadas := ["dependienteAptoArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Sujeción laboral al Código del Trabajo y reembolso de pérdidas y gastos extraordinarios del servicio.", funcionesAsociadas := ["tieneDerechoIndemnizacionGastoExtraArt62"] }
  , { unidadId := "art-63", categoria := .regla_derrotable, resumen := "Vinculación al principal por dependientes o apariencia pública sin protesta del principal.", funcionesAsociadas := ["actuacionDependienteObligaPrincipalArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Exigencia de escritura pública para suscribir títulos, cauciones o actuar como dependiente viajero.", funcionesAsociadas := ["autorizacionDependienteFormalmenteValidaArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Facultad de cobro de dependientes al por menor y al por mayor al contado en almacén.", funcionesAsociadas := ["dependienteAutorizadoCobrarArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Facultad del empresario de conferir poderes generales o especiales a sus dependientes.", funcionesAsociadas := ["poderConferidoADependientePermitidoArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "No exoneración del principal por violación de instrucciones o abuso de confianza del dependiente.", funcionesAsociadas := ["principalObligadoPeseAAbusoDependienteArt67"] }
  , { unidadId := "art-68", categoria := .regla_derrotable, resumen := "Obligación personal del dependiente que omite poder salvo las cinco presunciones de cuenta ajena.", funcionesAsociadas := ["dependienteObligadoPersonalmenteArt68"] }
  , { unidadId := "art-69", categoria := .regla_derrotable, resumen := "Prohibición de delegación del dependiente y vinculación del principal por provecho o local.", funcionesAsociadas := ["delegacionDependienteObligaPrincipalArt69"] }
  , { unidadId := "art-70", categoria := .regla_derrotable, resumen := "Prohibición de tráfico por cuenta propia en mismo ramo y apropiación de utilidades por el principal.", funcionesAsociadas := ["utilidadesTraficoDependientePertenecenAPrincipalArt70"] }
  , { unidadId := "art-71", categoria := .regla_derrotable, resumen := "Inoponibilidad de revocación de poder especial de dependiente sin igual solemnidad y publicidad.", funcionesAsociadas := ["revocacionPoderDependienteOponibleArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista, resumen := "Causales específicas de extinción del mandato de dependientes.", funcionesAsociadas := ["mandatoDependienteExtinguidoArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Ejecución de multas del dependiente sobre bienes de la empresa con derecho de repetición.", funcionesAsociadas := ["multaEjecutableSobreEmpresaConRepeticionArt73"] }
  , { unidadId := "art-74", categoria := .definicion, resumen := "Definición legal de comercio electrónico.", funcionesAsociadas := ["esComercioElectronicoArt74"] }
  , { unidadId := "art-75", categoria := .definicion, resumen := "Principios de neutralidad tecnológica, autonomía, compatibilidad internacional y equivalencia funcional.", funcionesAsociadas := ["PrincipioComercioElectronicoArt75", "esPrincipioComercioElectronicoArt75"] }
  , { unidadId := "art-76", categoria := .definicion, resumen := "Definición de contrato comercial de servicios electrónicos.", funcionesAsociadas := ["esContratoServiciosElectronicosArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Contratos inteligentes, ejecución automática sin valoración humana y responsabilidad de controladores.", funcionesAsociadas := ["contratoInteligenteEjecutaAutomaticamenteArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Definición y eficacia de títulos valores físicos, desmaterializados o electrónicos.", funcionesAsociadas := ["SoporteTituloValorArt78", "tituloValorProduceEfectosArt78"] }
  , { unidadId := "art-79", categoria := .regla_derrotable, resumen := "Obligación literal del suscriptor de título valor salvo salvedades compatibles con su esencia.", funcionesAsociadas := ["obligadoConformeTenorLiteralArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Requisitos de títulos valores, tope de tasa legal BCE y recargo moratorio de 1.1 veces.", funcionesAsociadas := ["factorMoraDecimasArt80", "tasaMaximaMoraBpsArt80", "tituloValorCumpleRequisitosArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Reglas supletorias de lugar de cumplimiento de los títulos valores.", funcionesAsociadas := ["lugarCumplimientoDeterminableArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Llenado de espacios en blanco conforme a instrucciones o sin alterar naturaleza del título.", funcionesAsociadas := ["llenadoEspaciosBlancoValidoArt82"] }
  , { unidadId := "art-83", categoria := .regla_determinista, resumen := "Prevalencia de suma en palabras e invalidez del título ante múltiples cifras divergentes.", funcionesAsociadas := ["importeTituloValidoYPrevalenteCentavosArt83"] }
  , { unidadId := "art-84", categoria := .regla_determinista, resumen := "Exhibición obligatoria, pagos parciales, certificados desmaterializados y equivalencia electrónica.", funcionesAsociadas := ["ejercicioDerechoTituloValidoArt84"] }
  , { unidadId := "art-85", categoria := .regla_derrotable, resumen := "Eficacia del título valor desde la entrega al tenedor salvo custodia o transporte.", funcionesAsociadas := ["tituloValorEficazArt85"] }
  , { unidadId := "art-86", categoria := .definicion, resumen := "Definición de tenedor o poseedor legítimo conforme a la ley.", funcionesAsociadas := ["esTenedorLegitimoArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Autonomía e independencia de las obligaciones de cada signatario de un título valor.", funcionesAsociadas := ["suscriptorValidoObligadoPeseAOtroInvalidoArt87"] }
  , { unidadId := "art-88", categoria := .regla_derrotable, resumen := "Solidaridad de múltiples suscriptores y limitación expresa de responsabilidad de cedentes.", funcionesAsociadas := ["obligadoSolidariamenteTituloArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Transferencia del título incluye el derecho principal y todos sus accesorios.", funcionesAsociadas := ["transferenciaIncluyeAccesoriosArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Ineficacia de reivindicación, secuestro o gravamen que no comprenda materialmente el título.", funcionesAsociadas := ["gravamenSobreTituloSurteEfectoArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Régimen civil de la fianza salvo disposiciones especiales sobre aval cambiario.", funcionesAsociadas := ["aplicaReglaAvalEspecialArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Formalidades de la fianza/aval y presunción de aval solidario por sola firma.", funcionesAsociadas := ["avalTituloValidoArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Presunción de aval por el importe total del título a falta de indicación cuantitativa.", funcionesAsociadas := ["montoGarantizadoAvalArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Autonomía y validez de la obligación del avalista frente a invalidez de la avalada.", funcionesAsociadas := ["obligacionAvalistaValidaArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Aval sin indicación de persona avalada garantiza solidariamente a todos los emisores.", funcionesAsociadas := ["avalGarantizaATodasLasPartesArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Subrogación del avalista pagador en los derechos derivados del título.", funcionesAsociadas := ["avalistaAdquiereDerechosTituloArt96"] }
  , { unidadId := "art-97", categoria := .regla_derrotable, resumen := "Representación para suscribir títulos valores y apariencia por hechos u omisiones graves.", funcionesAsociadas := ["suscripcionRepresentanteVinculaRepresentadoArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Presunción de autorización para títulos de representantes legales y apoderados inscritos.", funcionesAsociadas := ["representanteInscritoAutorizadoArt98"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Responsabilidad personal del suscriptor sin poder salvo ratificación expresa o tácita.", funcionesAsociadas := ["suscriptorSinPoderObligadoPersonalmenteArt99"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Disposición exclusiva de mercaderías y acción directa o de regreso en títulos representativos.", funcionesAsociadas := ["tenedorMercaderiasTieneAccionDirectaORegresoArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Reconocimiento de títulos creados en el extranjero según requisitos mínimos de origen.", funcionesAsociadas := ["tituloExtranjeroValidoArt101"] }
  , { unidadId := "art-102", categoria := .regla_derrotable, resumen := "Carácter residual de las normas generales frente a títulos con efectos específicos.", funcionesAsociadas := ["aplicaNormasGeneralesTituloArt102"] }
  , { unidadId := "art-103", categoria := .definicion, resumen := "Definición de título valor nominativo por exigencia textual del beneficiario.", funcionesAsociadas := ["ModalidadCirculacionTituloArt103", "esTituloNominativoArt103"] }
  , { unidadId := "art-104", categoria := .definicion, resumen := "Definición de título valor a la orden y legitimación del primer tomador o último adquirente.", funcionesAsociadas := ["esTenedorLegitimoTituloALaOrdenArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Cláusulas y menciones que califican a un título valor como a la orden.", funcionesAsociadas := ["esTituloALaOrdenArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Ejercicio de derechos en título a la orden transferido sin endoso vía relación jurídica o enriquecimiento.", funcionesAsociadas := ["procedeAccionSinEndosoArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "Repetición del endosante pagador contra endosantes previos y emisor con serie ininterrumpida.", funcionesAsociadas := ["endosanteQuePagaPuedeRepetirArt107"] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Aplicación del régimen de endoso de letra de cambio o pagaré a los títulos a la orden.", funcionesAsociadas := ["formaEndosoTituloALaOrdenValidaArt108"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ccom_b1_peculio_acotado_por_monto_peculio_art47 :
    ∀ (deuda peculio : CentavosUSD),
      (montoMaximoObligacionPeculioArt47 true deuda peculio).valor ≤ peculio.valor := by
  intro deuda peculio
  unfold montoMaximoObligacionPeculioArt47
  exact Nat.min_le_right _ _

theorem thm_ccom_b1_conservacion_contable_exige_7_anios_post_liquidacion_art35 :
    ∀ (a : Anios),
      a.valor < 7 →
      cumpleConservacionContableArt35 true a = false := by
  intro a ha
  unfold cumpleConservacionContableArt35 aniosConservacionPostLiquidacionArt35
  simp only [Bool.not_true, Bool.false_or, decide_eq_false_iff_not]
  omega

theorem thm_ccom_b1_notificacion_modificacion_inoponible_sin_inscripcion_art23 :
    ∀ (d : Dias),
      modificacionSujetoOponibleArt23 d false = false := by
  intro d
  rfl

theorem thm_ccom_b1_registro_acto_objeto_fuera_plazo_30_dias_art25 :
    ∀ (d : Dias),
      d.valor > 30 →
      registroActoObjetoEnPlazoArt25 d = false := by
  intro d hd
  unfold registroActoObjetoEnPlazoArt25 plazoRegistroActosObjetosDiasArt25
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_ccom_b1_mora_titulo_valor_es_11_decimas_art80 :
    ∀ (tasa : PuntosBase),
      (tasaMaximaMoraBpsArt80 tasa).valor = (tasa.valor * 11) / 10 := by
  intro tasa
  rfl

theorem thm_ccom_b1_multiples_cifras_invalidan_importe_art83 :
    ∀ (m : CentavosUSD),
      importeTituloValidoYPrevalenteCentavosArt83 true m = ⟨0⟩ := by
  intro m
  rfl

theorem thm_ccom_b1_aval_sin_mencion_cubre_total_art93 :
    ∀ (m total : CentavosUSD),
      montoGarantizadoAvalArt93 false m total = total := by
  intro m total
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    esPrincipioRectorArt3 .buenaFe = true ∧
    calificaComoComerciantePorOcasionalArt4 false = false ∧
    sujetaACodigoPorOperacionOcasionalArt4 true = true ∧
    fuenteAplicableCasoMercantilArt5 false false = .codigoCivil ∧
    fuenteAplicableCasoMercantilArt5 false true = .analogiaCodigoComercio ∧
    costumbreMercantilValidaArt6 true 4 true 5 false 0 0 = false ∧
    costumbreMercantilValidaArt6 true 5 true 4 false 0 0 = false ∧
    costumbreMercantilValidaArt6 true 5 true 5 false 0 0 = true ∧
    costumbreMercantilValidaArt6 true 6 true 6 false 0 0 = true ∧
    costumbreMercantilValidaArt6 true 5 false 0 true 1 5 = false ∧
    costumbreMercantilValidaArt6 true 5 false 0 true 2 5 = true ∧
    costumbreMercantilValidaArt6 true 5 false 0 true 2 6 = false ∧
    costumbreMercantilValidaArt6 true 5 false 0 true 3 4 = true ∧
    esActividadMercantilArt7 true false = true ∧
    esActoDeComercioArt8 .contratoSeguro = true ∧
    esMercaderiaArt9 true true = true ∧
    esExcluidoDeCalidadComercianteArt11 .artesano = true ∧
    sePresumeEjerceComercioArt12 false true = true ∧
    cumpleDeberesComercianteArt13 true true true true true true true = true ∧
    actoMantieneNaturalezaSinRUCArt13 true = true ∧
    establecimientoIntegradoAEmpresaArt14 true true = true ∧
    integraEmpresaArt15 .derechosObligacionesNoPersonalísimos true = false ∧
    integraEstablecimientoComercioArt16 .inventarioExistencia = true ∧
    operacionSobreEstablecimientoPermitidaArt17 true = true ∧
    metodoValoracionEmpresaValidoArt18 true false = true ∧
    enajenacionBienIndependientePermitidaArt19 true = true ∧
    fraccionamientoYEnajenacionSegmentoPermitidoArt20 true = true ∧
    clasificarRelacionSocietariaArt21 true false = .matrizOPrincipal := by
  decide

example :
    pasivoCoactivoRequiereInscripcionArt22 ⟨10000⟩ ⟨999⟩ = false ∧
    pasivoCoactivoRequiereInscripcionArt22 ⟨10000⟩ ⟨1000⟩ = false ∧
    pasivoCoactivoRequiereInscripcionArt22 ⟨10000⟩ ⟨1001⟩ = true ∧
    modificacionSujetoOponibleArt23 ⟨29⟩ true = true ∧
    modificacionSujetoOponibleArt23 ⟨30⟩ true = true ∧
    modificacionSujetoOponibleArt23 ⟨31⟩ true = false ∧
    actoSujetoInscripcionObjetosArt24 true false false false = true ∧
    registroActoObjetoEnPlazoArt25 ⟨29⟩ = true ∧
    registroActoObjetoEnPlazoArt25 ⟨30⟩ = true ∧
    registroActoObjetoEnPlazoArt25 ⟨31⟩ = false ∧
    actoNoInscritoOponibleArt26 false true = true ∧
    generaResponsabilidadDaniosRegistroArt26 true true = true ∧
    solicitudInfoRegistroMercantilProcedeArt27 true false = true ∧
    obligadoLlevarContabilidadArt28 true = true ∧
    exhibicionContableParcialValidaArt29 true true true = true ∧
    valorProbatorioContabilidadArt30 true false true = .decididoPorLibrosContraparte ∧
    admitePruebaContraPropiosAsientosArt31 false = false ∧
    exhibicionGeneralContabilidadPermitidaArt32 false false false true false false = true ∧
    diligenciaExamenContableValidaArt33 true true = true ∧
    procedeDecisionPorNegativaExhibicionArt34 true true false = true ∧
    cumpleConservacionContableArt35 true ⟨6⟩ = false ∧
    cumpleConservacionContableArt35 true ⟨7⟩ = true ∧
    cumpleConservacionContableArt35 true ⟨8⟩ = true ∧
    asientoEncargadoTieneIgualValorArt36 true = true ∧
    cumpleRespaldoDocumentalYCorreoArt37 true true = true ∧
    protegidoPorSigiloProfesionalArt38 true = true ∧
    puedeEjercerActividadMercantilArt39 true true = true ∧
    prohibidoEjercerComercioArt40 false true false = true := by
  decide

example :
    tieneCapacidadMercantilConExcepcionesArt41 false true = true ∧
    regimenEjercicioMercantilMenorArt42 true = .propioConLimitesEdadMinima ∧
    bienEjecutablePorDeudaMercantilArt43 false = true ∧
    obligaSociedadConyugalArt44 false false = true ∧
    obligaSociedadConyugalArt44 false true = false ∧
    nnaEmancipadoAutorizadoComerciarArt45 true false true false = true ∧
    nnaEmancipadoCapazComercioYInmueblesArt46 true true true = true ∧
    montoMaximoObligacionPeculioArt47 true ⟨5000⟩ ⟨3000⟩ = ⟨3000⟩ ∧
    modalidadEjercicioValidaArt48 .apoderadoVoluntarioGeneral = true ∧
    actuacionIncapazValidaArt49 true = true ∧
    aplicaCodigoCivilSupletorioMandatoArt50 false = true ∧
    mandatoMercantilFormalizadoArt51 true true = true ∧
    actoAparenteEnEstablecimientoObligaArt52 true false = true ∧
    negocioContraposicionInteresesRescindibleArt53 true true = true ∧
    autocontratoMercantilValidoArt54 true false = false ∧
    actoApoderadoGeneralValidoArt55 true true false false = false ∧
    actoApoderadoGeneralObligaEmpresarioArt56 false true = true ∧
    revocacionPoderGeneralOponibleArt57 false true = true ∧
    apoderadoEspecialCumpleMandatoArt58 true = true ∧
    esAuxiliarComercianteArt59 true true = true ∧
    identificarRolDependenciaArt60 true = .dependienteComercio ∧
    dependienteAptoArt61 true true false = true ∧
    tieneDerechoIndemnizacionGastoExtraArt62 true = true ∧
    actuacionDependienteObligaPrincipalArt63 true false false = true ∧
    autorizacionDependienteFormalmenteValidaArt64 true false true = false ∧
    dependienteAutorizadoCobrarArt65 false true false = true ∧
    poderConferidoADependientePermitidoArt66 true = true ∧
    principalObligadoPeseAAbusoDependienteArt67 true = true := by
  decide

example :
    dependienteObligadoPersonalmenteArt68 false false false false false false = true ∧
    delegacionDependienteObligaPrincipalArt69 false true false = true ∧
    utilidadesTraficoDependientePertenecenAPrincipalArt70 true false = true ∧
    revocacionPoderDependienteOponibleArt71 true true = true ∧
    mandatoDependienteExtinguidoArt72 false true false false = true ∧
    multaEjecutableSobreEmpresaConRepeticionArt73 true = true ∧
    esComercioElectronicoArt74 true true = true ∧
    esPrincipioComercioElectronicoArt75 .equivalenciaFuncional = true ∧
    esContratoServiciosElectronicosArt76 true true = true ∧
    contratoInteligenteEjecutaAutomaticamenteArt77 true true = true ∧
    tituloValorProduceEfectosArt78 .electronico true = true ∧
    obligadoConformeTenorLiteralArt79 true false = true ∧
    tasaMaximaMoraBpsArt80 ⟨1000⟩ = ⟨1100⟩ ∧
    tituloValorCumpleRequisitosArt80 true true ⟨800⟩ ⟨1000⟩ = true ∧
    lugarCumplimientoDeterminableArt81 false true false = true ∧
    llenadoEspaciosBlancoValidoArt82 false true = true ∧
    importeTituloValidoYPrevalenteCentavosArt83 false ⟨25000⟩ = ⟨25000⟩ ∧
    ejercicioDerechoTituloValidoArt84 .desmaterializado true true = true ∧
    tituloValorEficazArt85 true true false = true ∧
    esTenedorLegitimoArt86 true = true ∧
    suscriptorValidoObligadoPeseAOtroInvalidoArt87 true = true ∧
    obligadoSolidariamenteTituloArt88 true false = true ∧
    transferenciaIncluyeAccesoriosArt89 true = true ∧
    gravamenSobreTituloSurteEfectoArt90 true = true ∧
    aplicaReglaAvalEspecialArt91 true = true ∧
    avalTituloValidoArt92 true false true true = true ∧
    montoGarantizadoAvalArt93 true ⟨12000⟩ ⟨50000⟩ = ⟨12000⟩ ∧
    obligacionAvalistaValidaArt94 true = true ∧
    avalGarantizaATodasLasPartesArt95 true false = true ∧
    avalistaAdquiereDerechosTituloArt96 true = true ∧
    suscripcionRepresentanteVinculaRepresentadoArt97 false true = true ∧
    representanteInscritoAutorizadoArt98 true = true ∧
    suscriptorSinPoderObligadoPersonalmenteArt99 true false = true ∧
    tenedorMercaderiasTieneAccionDirectaORegresoArt100 true true = true ∧
    tituloExtranjeroValidoArt101 true = true ∧
    aplicaNormasGeneralesTituloArt102 false = true ∧
    esTituloNominativoArt103 .nominativo true = true ∧
    esTenedorLegitimoTituloALaOrdenArt104 true = true ∧
    esTituloALaOrdenArt105 true true = true ∧
    procedeAccionSinEndosoArt106 false true = true ∧
    endosanteQuePagaPuedeRepetirArt107 true false = true ∧
    formaEndosoTituloALaOrdenValidaArt108 true = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque01
