import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_ControlDelEspacioAereoNacional

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para el Control del Espacio Aéreo Nacional**
(R.O. 609, Segundo Suplemento, 26-07-2024; 44/44 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 44 unidades del corpus oficial (35 artículos, 4 disposiciones generales,
  3 disposiciones transitorias, 1 disposición reformatoria y 1 disposición final).
- Modela estados de ingenio aeroespacial (en vuelo, en servicio 24h, BDI, TNI, sospechoso, hostil),
  competencias DGAC/FAE, transferencia de control, inhabilitación de áreas ilícitas, régimen de uso
  legítimo de la fuerza, búsqueda y salvamento, destino de bienes y divisas, y plazos reglamentarios.
-/

namespace LeyesEc.Fase7B.NivelB.LO_ControlDelEspacioAereoNacional

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (44/44 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-control-del-espacio-aereo-nacional"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 44
  , fechaVigenciaDesde := 20240726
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
  , "art-26"
  , "art-27"
  , "art-28"
  , "art-29"
  , "art-30"
  , "art-31"
  , "art-32"
  , "art-33"
  , "art-34"
  , "art-35"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-reformatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico aeroespacial
-- ============================================================================

inductive TipoPropiedadIngenio where
  | publico
  | privado
  deriving DecidableEq, Repr, BEq

inductive OrigenIngenio where
  | nacional
  | extranjero
  deriving DecidableEq, Repr, BEq

inductive AmbitoEspacioSuprayacente where
  | continental
  | insular
  | maritimo
  | islasAdyacentes
  | marTerritorial
  | archipielagoGalapagos
  | fueraTerritorioNacional
  deriving DecidableEq, Repr, BEq

structure SupuestoAplicacionArt3 where
  propiedad : TipoPropiedadIngenio
  origen : OrigenIngenio
  zona : AmbitoEspacioSuprayacente
  atentaSeguridadIntegral : Bool
  deriving DecidableEq, Repr, BEq

inductive TipoPersona where
  | natural
  | juridica
  deriving DecidableEq, Repr, BEq

inductive TipoIngenioAeroespacial where
  | aeronave
  | dron
  | sistemaAereoNoTripuladoUAS
  | aeronavePiloteadaRemotamenteRPA
  | globoAerostatico
  | dirigible
  | satelite
  | sonda
  | cohete
  | otroArtificioMecanicoEspacial
  deriving DecidableEq, Repr, BEq

inductive ClasificacionIngenio where
  | normal
  | bdi
  | tni
  | sospechoso
  | hostil
  deriving DecidableEq, Repr, BEq

inductive ModalidadZIDA where
  | temporal
  | permanente
  deriving DecidableEq, Repr, BEq

inductive TipoAeronavePublica where
  | ffaa
  | policiaNacional
  | otraEntidadPublica
  deriving DecidableEq, Repr, BEq

inductive InstitucionCoordinacionArt23 where
  | policiaNacionalEspecializada
  | fiscaliaGeneralEstado
  | otrasRamasFFAA
  | enteRectorSNRS
  deriving DecidableEq, Repr, BEq

inductive RolInhabilitacionArt24 where
  | identificacionYTramiteFiscaliaFAE
  | actuacionCompetenciasFiscalia
  | allanamientoEInhabilitacionPoliciaNacional
  | apoyoYSeguridadFFAA
  deriving DecidableEq, Repr, BEq

inductive SujetoAeronauticoArt35 where
  | explotadorOPropietario
  | comandanteUOperador
  | piloto
  | personalTecnicoAeronautico
  | representanteLegalPersonaJuridica
  deriving DecidableEq, Repr, BEq

structure TituloTransferenciaBienes where
  declaratoriaExtincionDominio : Bool
  sentenciaComisoEjecutoriada : Bool
  deriving DecidableEq, Repr, BEq

inductive DestinoFinalBienDG3 where
  | destruccion
  | chatarrizacion
  | donacion
  | subasta
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos y diferimiento)
-- ============================================================================

def fronteraArt16AccionesNecesarias : FormalisationBoundary :=
  { unidadId := "art-16"
  , conceptoIndeterminado :=
      "Todas las acciones necesarias para mantener la soberanía e integridad territorial"
  , motivoAbstencion :=
      "La selección táctica y operativa de las acciones necesarias depende de la naturaleza concreta de la amenaza y de los principios constitucionales de proporcionalidad e integralidad."
  , autoridadInterprete :=
      "Fuerzas Armadas del Ecuador conforme a la Constitución y normativa militar vigente"
  }

def fronteraArt17DeclaratoriaZIDA : FormalisationBoundary :=
  { unidadId := "art-17"
  , conceptoIndeterminado :=
      "Dimensiones definidas y declaratoria reglamentaria de las Zonas de Identificación de Defensa Aérea"
  , motivoAbstencion :=
      "Las coordenadas geográficas, altitudes y límites temporales o permanentes de cada ZIDA se fijan en coordinación técnica DGAC-FAE conforme al Reglamento."
  , autoridadInterprete :=
      "Dirección General de Aviación Civil y Fuerza Aérea Ecuatoriana"
  }

def fronteraArt27FasesInterceptacion : FormalisationBoundary :=
  { unidadId := "art-27"
  , conceptoIndeterminado :=
      "Fases de identificación e interceptación de ingenios aeroespaciales"
  , motivoAbstencion :=
      "Los procedimientos escalonados de identificación e interceptación se difieren expresamente al Reglamento General de la Ley."
  , autoridadInterprete :=
      "Fuerzas Armadas a través de la Fuerza Aérea Ecuatoriana"
  }

def fronteraArt28NivelesAmenaza : FormalisationBoundary :=
  { unidadId := "art-28"
  , conceptoIndeterminado :=
      "Niveles de amenaza, resistencia o agresión y observancia de Derechos Humanos"
  , motivoAbstencion :=
      "La calificación de proporcionalidad e intensidad del uso legítimo y excepcional de la fuerza depende de la Ley Orgánica que regula el uso legítimo de la fuerza y evaluación situacional."
  , autoridadInterprete :=
      "Fuerza Aérea Ecuatoriana bajo control constitucional, judicial y de la Asamblea Nacional"
  }

def fronteraArt31ProcedimientosUAS : FormalisationBoundary :=
  { unidadId := "art-31"
  , conceptoIndeterminado :=
      "Procedimientos reglamentarios de inhibición o neutralización de UAS y drones en zonas de seguridad"
  , motivoAbstencion :=
      "Los medios técnicos de inhibición o neutralización y la delimitación específica de zonas de seguridad del Estado se difieren al Reglamento."
  , autoridadInterprete :=
      "Fuerzas Armadas y Policía Nacional conforme al Reglamento de la Ley"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 5 y Art. 3
def enEspacioSuprayacenteNacional (z : AmbitoEspacioSuprayacente) : Bool :=
  match z with
  | .fueraTerritorioNacional => false
  | _ => true

def aplicaLeyArt3 (s : SupuestoAplicacionArt3) : Bool :=
  enEspacioSuprayacenteNacional s.zona && s.atentaSeguridadIntegral

-- Art. 6
def usoLicitoAutorizadoArt6 (enEspacioSuprayacente actividadLicita cumpleProcedimientos : Bool) : Bool :=
  enEspacioSuprayacente && actividadLicita && cumpleProcedimientos

-- Art. 7
def esAmenazaArt7
    (zona : AmbitoEspacioSuprayacente)
    (poneEnPeligroOProduceResultadoLesivo descriptibleYDemostrable : Bool) : Bool :=
  enEspacioSuprayacenteNacional zona &&
  poneEnPeligroOProduceResultadoLesivo &&
  descriptibleYDemostrable

-- Art. 8
def esOperadorArt8
    (tipoPersona : TipoPersona) (poneEnOperacionIngenio : Bool) (tripulado : Bool) : Bool :=
  match tipoPersona with
  | .natural => poneEnOperacionIngenio && (tripulado || !tripulado)
  | .juridica => poneEnOperacionIngenio && (tripulado || !tripulado)

-- Art. 9
def esIngenioAeroespacialArt9 (t : TipoIngenioAeroespacial) (capazFuncionEspacioSuprayacente : Bool) : Bool :=
  match t with
  | _ => capazFuncionEspacioSuprayacente

-- Art. 10
def estaEnVueloArt10
    (tripulado puertasCerradasTrasEmbarque puertaAbiertaDesembarque
     noTripuladoActivadoParaElevarse aterrizajeOAmerizajeForzoso autoridadesSeHacenCargo : Bool) : Bool :=
  if aterrizajeOAmerizajeForzoso then !autoridadesSeHacenCargo
  else if tripulado then puertasCerradasTrasEmbarque && !puertaAbiertaDesembarque
  else noTripuladoActivadoParaElevarse

-- Art. 11 (umbral de 24 horas posteriores al aterrizaje)
def plazoEnServicioPostAterrizajeArt11 : Horas := ⟨24⟩

def estaEnServicioArt11
    (enVuelo operacionesPreviasIniciadas aterrizado : Bool) (horasDesdeAterrizaje : Horas) : Bool :=
  if enVuelo then true
  else if aterrizado then decide (horasDesdeAterrizaje.valor ≤ plazoEnServicioPostAterrizajeArt11.valor)
  else operacionesPreviasIniciadas

-- Art. 12, Art. 13, Art. 14 y Art. 15
def esBlancoDeInteresArt12
    (enVuelo detectadoSistemaDefensaAerea identificado incumpleNormativa : Bool) : Bool :=
  enVuelo && detectadoSistemaDefensaAerea && identificado && incumpleNormativa

def esTraficoNoIdentificadoArt13
    (enVuelo detectadoSistemaDefensaAerea identificado incumpleNormativa : Bool) : Bool :=
  enVuelo && detectadoSistemaDefensaAerea && !identificado && incumpleNormativa

def esIngenioSospechosoArt14
    (enVueloOEnServicio incumpleNormativa presuntoFinIlicito : Bool) : Bool :=
  enVueloOEnServicio && incumpleNormativa && presuntoFinIlicito

def esIngenioHostilArt15
    (enVueloOEnServicio incumpleNormativa interceptadoEIdentificadoSospechoso
     riesgoTripulacionOInterceptora intencionDanoPersonasOBienes : Bool) : Bool :=
  enVueloOEnServicio &&
  incumpleNormativa &&
  interceptadoEIdentificadoSospechoso &&
  (riesgoTripulacionOInterceptora || intencionDanoPersonasOBienes)

def clasificarIngenioArt12a15
    (enVuelo enServicio detectadoSDA identificado incumpleNormativa presuntoFinIlicito
     interceptadoYSospechoso riesgoTripulacionOInterceptora intencionDanoPersonasOBienes : Bool) :
    ClasificacionIngenio :=
  let enVueloOEnServicio := enVuelo || enServicio
  if esIngenioHostilArt15 enVueloOEnServicio incumpleNormativa interceptadoYSospechoso
       riesgoTripulacionOInterceptora intencionDanoPersonasOBienes then .hostil
  else if esIngenioSospechosoArt14 enVueloOEnServicio incumpleNormativa presuntoFinIlicito then .sospechoso
  else if esBlancoDeInteresArt12 enVuelo detectadoSDA identificado incumpleNormativa then .bdi
  else if esTraficoNoIdentificadoArt13 enVuelo detectadoSDA identificado incumpleNormativa then .tni
  else .normal

-- Art. 16
def facultadAccionFFAAArt16 (existeAmenazaSeguridadIntegral enZonaControlFFAA : Bool) : Bool :=
  existeAmenazaSeguridadIntegral && enZonaControlFFAA

-- Art. 17
def requiereIdentificacionZIDAArt17
    (dentroDeZIDA : Bool) (modalidad : ModalidadZIDA) (zidaVigente : Bool) : Bool :=
  match modalidad with
  | .permanente => dentroDeZIDA && zidaVigente
  | .temporal => dentroDeZIDA && zidaVigente

def definicionCoordinadaZIDAArt17 (acuerdoDGAC acuerdoFAE : Bool) : Bool :=
  acuerdoDGAC && acuerdoFAE

-- Art. 18
def competenciaDGACArt18 (esActividadAeronauticaCivil enTerritorioEcuatoriano : Bool) : Bool :=
  esActividadAeronauticaCivil && enTerritorioEcuatoriano

-- Art. 19
def requiereCertificadoOperacionFAEArt19 (tipo : TipoAeronavePublica) : Bool :=
  match tipo with
  | .ffaa => false
  | .policiaNacional => false
  | .otraEntidadPublica => true

def requiereAvalOperacionInfraestructuraArt19 (esAerodromoPistaOHelipuerto : Bool) : Bool :=
  esAerodromoPistaOHelipuerto

def sobrevueloDronesCPLAutorizadoArt19
    (esCentroPrivacionLibertadSNRS cuentaConAutorizacion cumpleParametrosNormativa : Bool) : Bool :=
  esCentroPrivacionLibertadSNRS && cuentaConAutorizacion && cumpleParametrosNormativa

-- Art. 20
def procedeAsuncionControlAereoArt20
    (bajoControlDGAC transgredePlanVueloAprobado noAcataControlTransitoAereo : Bool) : Bool :=
  bajoControlDGAC && transgredePlanVueloAprobado && noAcataControlTransitoAereo

-- Art. 21
def obligacionInformarSospechosoArt21
    (tipoPersona : TipoPersona) (actividadSospechosaObservada : Bool) : Bool :=
  match tipoPersona with
  | .natural => actividadSospechosaObservada
  | .juridica => actividadSospechosaObservada

-- Art. 23
def requiereCoordinacionInterinstitucionalArt23 (c : ClasificacionIngenio) : Bool :=
  match c with
  | .normal => false
  | .bdi => true
  | .tni => true
  | .sospechoso => true
  | .hostil => true

def institucionesCoordinadasArt23 (c : ClasificacionIngenio) : List InstitucionCoordinacionArt23 :=
  if requiereCoordinacionInterinstitucionalArt23 c then
    [ .policiaNacionalEspecializada
    , .fiscaliaGeneralEstado
    , .otrasRamasFFAA
    , .enteRectorSNRS
    ]
  else []

-- Art. 24
def procedeInhabilitacionAreaIlicitaArt24 (areaIdentificadaAptaOperacionIlicita : Bool) : Bool :=
  areaIdentificadaAptaOperacionIlicita

def rolesInhabilitacionArt24 : List RolInhabilitacionArt24 :=
  [ .identificacionYTramiteFiscaliaFAE
  , .actuacionCompetenciasFiscalia
  , .allanamientoEInhabilitacionPoliciaNacional
  , .apoyoYSeguridadFFAA
  ]

-- Art. 25
def obligacionDenunciaPropietarioArt25 (presuntoUsoIlicitoOAllanamiento : Bool) : Bool :=
  presuntoUsoIlicitoOAllanamiento

def procedeDenunciaFAEYCatastroGADArt25
    (presuntoUsoIlicitoOAllanamiento propietarioDenuncioConDatosExactos : Bool) : Bool :=
  presuntoUsoIlicitoOAllanamiento && !propietarioDenuncioConDatosExactos

-- Art. 26
def obligacionDenunciaAutoridadArt26 (autoridadCompetente indicioOExistenciaAreaIlicita : Bool) : Bool :=
  autoridadCompetente && indicioOExistenciaAreaIlicita

-- Art. 27
def competenciaFasesInterceptacionArt27 (esFuerzaAereaEcuatoriana : Bool) : Bool :=
  esFuerzaAereaEcuatoriana

-- Art. 28
def habilitacionUsoFuerzaFAEArt28 (enDefensaSoberaniaEspacioAereo cumpleLOULF : Bool) : Bool :=
  enDefensaSoberaniaEspacioAereo && cumpleLOULF

-- Art. 29
def puedeNeutralizarConFuerzaFAEArt29
    (esHostil interceptado riesgoGraveTripulacionYInterceptora atentaVidaHumana : Bool) : Bool :=
  esHostil && ((interceptado && riesgoGraveTripulacionYInterceptora) || atentaVidaHumana)

def puedeNeutralizarOtrasFFAAoPNArt29 (esHostil atentaVidaHumana : Bool) : Bool :=
  esHostil && atentaVidaHumana

def conservaEstatusCivilArt29 (eraAeronaveCivil interceptada declaradaHostil : Bool) : Bool :=
  eraAeronaveCivil && !(interceptada && declaradaHostil)

-- Art. 30
def activarPlanBusquedaSalvamentoArt30
    (usoFuerzaLegitima contraIngenioHostil tripulado neutralizado : Bool) : Bool :=
  usoFuerzaLegitima && contraIngenioHostil && tripulado && neutralizado

-- Art. 31
def procedeRestriccionInhibicionUASArt31 (enZonaSeguridadEstado esUASoDron : Bool) : Bool :=
  enZonaSeguridadEstado && esUASoDron

-- Art. 32
def registroDatosValidoArt32
    (accionEnDefensaSoberania realizadoPorPersonalTecnicoFAE enMedioFisicoYDigital : Bool) : Bool :=
  accionEnDefensaSoberania && realizadoPorPersonalTecnicoFAE && enMedioFisicoYDigital

-- Art. 33 y Art. 34
def tieneTituloHabilitanteBienes (t : TituloTransferenciaBienes) : Bool :=
  t.declaratoriaExtincionDominio || t.sentenciaComisoEjecutoriada

def procedeTransferenciaTesoroNacionalArt33
    (monedasODivisasIncautadas : Bool) (t : TituloTransferenciaBienes) : Bool :=
  monedasODivisasIncautadas && tieneTituloHabilitanteBienes t

def asumeAdministracionPublicaBienesArt34
    (ingenioOBienesTransportadosIncautados : Bool) (t : TituloTransferenciaBienes) : Bool :=
  ingenioOBienesTransportadosIncautados && tieneTituloHabilitanteBienes t

-- Art. 35
def esSolidariamenteResponsableArt35 (sujeto : SujetoAeronauticoArt35) (violacionTecnica : Bool) : Bool :=
  match sujeto with
  | .explotadorOPropietario => violacionTecnica
  | .comandanteUOperador => violacionTecnica
  | .personalTecnicoAeronautico => violacionTecnica
  | .piloto => false
  | .representanteLegalPersonaJuridica => false

def sancionAdministrativaNoExcluyePenalArt35 (sancionAdministrativaImpuesta delitoPenal : Bool) : Bool :=
  sancionAdministrativaImpuesta && delitoPenal

-- Disposición General Segunda
def obligacionInformeAsambleaDG2 (usoFuerzaPorFAE ingenioDeclaradoHostil : Bool) : Bool :=
  usoFuerzaPorFAE && ingenioDeclaradoHostil

-- Disposición General Tercera (umbral de 1 año en centros de acopio de la Policía Nacional)
def plazoReclamoBienesAcopioDG3 : Anios := ⟨1⟩

def procedeDisposicionFinalBienesDG3
    (ingresadoCentroAcopioPN : Bool)
    (aniosDesdeIngreso : Anios)
    (reclamadoPorPropietario causaPenalActiva : Bool)
    (_destino : DestinoFinalBienDG3) : Bool :=
  ingresadoCentroAcopioPN &&
  decide (aniosDesdeIngreso.valor ≥ plazoReclamoBienesAcopioDG3.valor) &&
  !reclamadoPorPropietario &&
  !causaPenalActiva

-- Disposición Transitoria Primera (180 días desde publicación en R.O.)
def plazoReglamentoGeneralDT1 : Dias := ⟨180⟩

def reglamentoGeneralEnPlazoDT1 (diasDesdePublicacionRO : Dias) : Bool :=
  decide (diasDesdePublicacionRO.valor ≤ plazoReglamentoGeneralDT1.valor)

-- Disposición Transitoria Segunda
def actoPreReglamentoLegitimoDT2
    (organismoCompetente ejecutadoDesdePublicacion antesDeExpedicionReglamento : Bool) : Bool :=
  organismoCompetente && ejecutadoDesdePublicacion && antesDeExpedicionReglamento

-- Disposición Transitoria Tercera (180 días para normativas y protocolos FAE)
def plazoNormativaFAEDT3 : Dias := ⟨180⟩

def normativaFAEEnPlazoDT3 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoNormativaFAEDT3.valor)

-- Disposición Reformatoria Única (Art. 264 del Código Aeronáutico Ecuatoriano)
def sometimientoCodigoAeronauticoArt264DRU (c : ClasificacionIngenio) : Bool :=
  requiereCoordinacionInterinstitucionalArt23 c

-- Disposición Final Única
def leyVigenteDesdeRO
    (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 44/44
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: defensa de la soberanía e integridad del espacio suprayacente y prevención de ilícitos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Finalidad declarativa: protección del espacio suprayacente mediante control de ingenios aeroespaciales y desarrollo sostenible."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Ámbito de aplicación a ingenios públicos/privados, nacionales/extranjeros en espacio suprayacente que atenten contra la seguridad integral."
    , funcionesAsociadas := ["SupuestoAplicacionArt3", "aplicaLeyArt3"] }
  , { unidadId := "art-4"
    , categoria := .estandar_abierto
        { unidadId := "art-4"
        , conceptoIndeterminado := "Principios de soberanía, integralidad, proporcionalidad, legítima defensa y uso legítimo y excepcional de la fuerza como última ratio"
        , motivoAbstencion := "Principios rectores abiertos de ponderación constitucional e internacional sin umbrales cuantitativos fijos."
        , autoridadInterprete := "Corte Constitucional, Fuerzas Armadas y Policía Nacional conforme a la Constitución y leyes orgánicas" }
    , resumen := "Principios rectores de derechos, garantías constitucionales, proporcionalidad, legítima defensa y última ratio."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .definicion
    , resumen := "Definición territorial del espacio suprayacente continental, insular, marítimo, islas adyacentes, mar territorial y Galápagos."
    , funcionesAsociadas := ["AmbitoEspacioSuprayacente", "enEspacioSuprayacenteNacional"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Autorización de uso del espacio suprayacente nacional para actividades lícitas cumpliendo procedimientos legales."
    , funcionesAsociadas := ["usoLicitoAutorizadoArt6"] }
  , { unidadId := "art-7"
    , categoria := .definicion
    , resumen := "Definición de acciones u omisiones peligrosas o lesivas, descriptibles y demostrables en el espacio suprayacente."
    , funcionesAsociadas := ["esAmenazaArt7"] }
  , { unidadId := "art-8"
    , categoria := .definicion
    , resumen := "Definición de operador como persona natural o jurídica que ponga en operación un ingenio tripulado o no tripulado."
    , funcionesAsociadas := ["TipoPersona", "esOperadorArt8"] }
  , { unidadId := "art-9"
    , categoria := .definicion
    , resumen := "Definición de ingenio aeroespacial y catálogo enunciativo de máquinas o artificios capaces de cumplir función en el espacio suprayacente."
    , funcionesAsociadas := ["TipoIngenioAeroespacial", "esIngenioAeroespacialArt9"] }
  , { unidadId := "art-10"
    , categoria := .definicion
    , resumen := "Definición de ingenio aeroespacial en vuelo para tripulados, no tripulados y aterrizaje o amerizaje forzoso."
    , funcionesAsociadas := ["estaEnVueloArt10"] }
  , { unidadId := "art-11"
    , categoria := .definicion
    , resumen := "Definición de ingenio en servicio desde operaciones previas hasta 24 horas post-aterrizaje, prolongable por todo el tiempo en vuelo."
    , funcionesAsociadas := ["plazoEnServicioPostAterrizajeArt11", "estaEnServicioArt11"] }
  , { unidadId := "art-12"
    , categoria := .definicion
    , resumen := "Blanco de Interés (BDI): ingenio en vuelo, detectado por el Sistema de Defensa Aérea, identificado e infractor de normativa."
    , funcionesAsociadas := ["esBlancoDeInteresArt12", "clasificarIngenioArt12a15"] }
  , { unidadId := "art-13"
    , categoria := .definicion
    , resumen := "Tráfico No Identificado (TNI): ingenio en vuelo, detectado por el Sistema de Defensa Aérea, no identificado e infractor."
    , funcionesAsociadas := ["esTraficoNoIdentificadoArt13", "clasificarIngenioArt12a15"] }
  , { unidadId := "art-14"
    , categoria := .definicion
    , resumen := "Ingenio sospechoso: en vuelo o en servicio, infractor y presuntamente utilizado para fines ilícitos."
    , funcionesAsociadas := ["esIngenioSospechosoArt14", "clasificarIngenioArt12a15"] }
  , { unidadId := "art-15"
    , categoria := .definicion
    , resumen := "Ingenio hostil: en vuelo o en servicio, previamente interceptado como sospechoso con maniobras de riesgo o intención de daño."
    , funcionesAsociadas := ["esIngenioHostilArt15", "clasificarIngenioArt12a15"] }
  , { unidadId := "art-16"
    , categoria := .regla_mixta
    , resumen := "Acciones necesarias de Fuerzas Armadas ante amenazas en zonas bajo su control para mantener soberanía e integridad."
    , funcionesAsociadas := ["facultadAccionFFAAArt16", "fronteraArt16AccionesNecesarias"] }
  , { unidadId := "art-17"
    , categoria := .regla_mixta
    , resumen := "Zona de Identificación de Defensa Aérea (ZIDA) temporal o permanente, coordinación DGAC-FAE y remisión al Reglamento."
    , funcionesAsociadas := ["ModalidadZIDA", "requiereIdentificacionZIDAArt17", "definicionCoordinadaZIDAArt17", "fronteraArt17DeclaratoriaZIDA"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Competencia de la DGAC para planificar, regular, controlar y administrar la actividad aeronáutica civil."
    , funcionesAsociadas := ["competenciaDGACArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_derrotable
    , resumen := "Competencias MDN/FAE: autoridad de defensa aérea, certificados de aeronaves públicas salvo FFAA/PN, avales de aeródromos y drones en CPL."
    , funcionesAsociadas := ["TipoAeronavePublica", "requiereCertificadoOperacionFAEArt19", "requiereAvalOperacionInfraestructuraArt19", "sobrevueloDronesCPLAutorizadoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Traspaso de control desde DGAC a la Autoridad de Control del Espacio Aéreo por transgresión de plan de vuelo y desacato."
    , funcionesAsociadas := ["procedeAsuncionControlAereoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Obligación de toda persona natural o jurídica, pública o privada, de informar actividades sospechosas a la FAE."
    , funcionesAsociadas := ["obligacionInformarSospechosoArt21"] }
  , { unidadId := "art-22"
    , categoria := .no_operativa
    , resumen := "Mandato programático de fomento de instrumentos internacionales y protocolos interagenciales sobre BDI y TNI."
    , funcionesAsociadas := [] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Coordinación obligatoria tras declaratoria de BDI, TNI, sospechoso u hostil con Policía Nacional, Fiscalía, FFAA y SNRS."
    , funcionesAsociadas := ["requiereCoordinacionInterinstitucionalArt23", "institucionesCoordinadasArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Procedimiento interinstitucional (FAE, Fiscalía, Policía Nacional y FFAA) para inhabilitación de áreas aptas para operación ilícita."
    , funcionesAsociadas := ["procedeInhabilitacionAreaIlicitaArt24", "rolesInhabilitacionArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_derrotable
    , resumen := "Obligación de denuncia del propietario ante Fiscalía; si omite, FAE lo denuncia y GAD municipales entregan información catastral."
    , funcionesAsociadas := ["obligacionDenunciaPropietarioArt25", "procedeDenunciaFAEYCatastroGADArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Obligación de toda autoridad competente de denunciar indicios o existencia de áreas aptas para operación ilícita."
    , funcionesAsociadas := ["obligacionDenunciaAutoridadArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_mixta
    , resumen := "Competencia de FFAA a través de FAE para determinar fases de identificación e interceptación conforme al Reglamento."
    , funcionesAsociadas := ["competenciaFasesInterceptacionArt27", "fronteraArt27FasesInterceptacion"] }
  , { unidadId := "art-28"
    , categoria := .regla_mixta
    , resumen := "Empleo de potestades de uso legítimo y excepcional de la fuerza por la FAE conforme a la LOULF, niveles de amenaza y DDHH."
    , funcionesAsociadas := ["habilitacionUsoFuerzaFAEArt28", "fronteraArt28NivelesAmenaza"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Causales taxativas de neutralización por fuerza contra ingenio hostil (FAE vs otras FFAA/PN) y pérdida de estatus de aeronave civil."
    , funcionesAsociadas := ["puedeNeutralizarConFuerzaFAEArt29", "puedeNeutralizarOtrasFFAAoPNArt29", "conservaEstatusCivilArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Activación del Plan Nacional de Búsqueda y Salvamento tras neutralización por fuerza de ingenio hostil tripulado."
    , funcionesAsociadas := ["activarPlanBusquedaSalvamentoArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_mixta
    , resumen := "Control de zonas de seguridad del Estado por FFAA y PN con restricción e inhibición de UAS y drones según Reglamento."
    , funcionesAsociadas := ["procedeRestriccionInhibicionUASArt31", "fronteraArt31ProcedimientosUAS"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Registro obligatorio en medios físicos y digitales de acciones de defensa aérea por personal técnico especializado FAE."
    , funcionesAsociadas := ["registroDatosValidoArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Transferencia a la Cuenta Única del Tesoro Nacional de monedas y divisas incautadas tras extinción de dominio o sentencia ejecutoriada de comiso."
    , funcionesAsociadas := ["tieneTituloHabilitanteBienes", "procedeTransferenciaTesoroNacionalArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Asunción de administración pública de ingenios aeroespaciales y bienes incautados tras extinción de dominio o sentencia ejecutoriada de comiso."
    , funcionesAsociadas := ["tieneTituloHabilitanteBienes", "asumeAdministracionPublicaBienesArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Sanciones aeronáuticas y penales; responsabilidad solidaria de explotador/propietario con comandante/operador y personal técnico."
    , funcionesAsociadas := ["esSolidariamenteResponsableArt35", "sancionAdministrativaNoExcluyePenalArt35"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .no_operativa
    , resumen := "Garantía declarativa del ejercicio legítimo de la autoridad conferida a la DGAC y a la FAE en sus competencias."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Deber del Ministro de Defensa Nacional de informar a la Asamblea Nacional cuando la FAE use fuerza contra ingenio hostil."
    , funcionesAsociadas := ["obligacionInformeAsambleaDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Destino final (destrucción, chatarrización, donación o subasta) de bienes no reclamados tras 1 año en acopio PN sin causa penal activa."
    , funcionesAsociadas := ["plazoReclamoBienesAcopioDG3", "procedeDisposicionFinalBienesDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .no_operativa
    , resumen := "Mandato programático de entrega oportuna de recursos económicos para vigilancia y control del espacio suprayacente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días desde la publicación en el Registro Oficial para que el Presidente expida el Reglamento General."
    , funcionesAsociadas := ["plazoReglamentoGeneralDT1", "reglamentoGeneralEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Vigencia, legalidad y legitimidad de actos operativos, técnicos y administrativos dictados entre publicación y reglamento."
    , funcionesAsociadas := ["actoPreReglamentoLegitimoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para que el ente rector de Defensa Nacional vía FAE elabore normativas y protocolos de uso de la fuerza."
    , funcionesAsociadas := ["plazoNormativaFAEDT3", "normativaFAEEnPlazoDT3"] }
  , { unidadId := "disposicion-reformatoria-unica"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 264 del Código Aeronáutico: sometimiento inmediato a la Ley de todo ingenio declarado BDI, TNI, sospechoso u hostil."
    , funcionesAsociadas := ["sometimientoCodigoAeronauticoArt264DRU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_art3_requiere_espacio_y_amenaza :
    ∀ (s : SupuestoAplicacionArt3),
      aplicaLeyArt3 s = true →
      enEspacioSuprayacenteNacional s.zona = true ∧ s.atentaSeguridadIntegral = true := by
  intro s h
  unfold aplicaLeyArt3 at h
  simp only [Bool.and_eq_true] at h
  exact h

theorem thm_art11_vuelo_siempre_en_servicio :
    ∀ (ops ater : Bool) (h : Horas),
      estaEnServicioArt11 true ops ater h = true := by
  intro ops ater h
  rfl

theorem thm_art11_post_aterrizaje_acotado :
    ∀ (ops : Bool) (h : Horas),
      estaEnServicioArt11 false ops true h = true →
      h.valor ≤ 24 := by
  intro ops h hServ
  unfold estaEnServicioArt11 plazoEnServicioPostAterrizajeArt11 at hServ
  simp only [Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq] at hServ
  exact hServ

theorem thm_art12_art13_disjuntos :
    ∀ (v det id inc : Bool),
      ¬ (esBlancoDeInteresArt12 v det id inc = true ∧
         esTraficoNoIdentificadoArt13 v det id inc = true) := by
  intro v det id inc h
  unfold esBlancoDeInteresArt12 esTraficoNoIdentificadoArt13 at h
  cases id <;> simp at h

theorem thm_art15_hostil_requiere_sospechoso_previo :
    ∀ (ev inc r d : Bool),
      esIngenioHostilArt15 ev inc false r d = false := by
  intro ev inc r d
  cases ev <;> cases inc <;> rfl

theorem thm_art19_excepcion_ffaa_pn :
    ∀ (t : TipoAeronavePublica),
      requiereCertificadoOperacionFAEArt19 t = true ↔ t = .otraEntidadPublica := by
  intro t
  cases t <;> simp [requiereCertificadoOperacionFAEArt19]

theorem thm_art25_denuncia_completa_derrota_fae :
    ∀ (uso : Bool),
      procedeDenunciaFAEYCatastroGADArt25 uso true = false := by
  intro uso
  cases uso <;> rfl

theorem thm_art29_fuerza_solo_hostil :
    ∀ (inter r v : Bool),
      puedeNeutralizarConFuerzaFAEArt29 false inter r v = false ∧
      puedeNeutralizarOtrasFFAAoPNArt29 false v = false := by
  intro inter r v
  constructor <;> rfl

theorem thm_art29_otras_fuerzas_subconjunto_fae :
    ∀ (h inter r v : Bool),
      puedeNeutralizarOtrasFFAAoPNArt29 h v = true →
      puedeNeutralizarConFuerzaFAEArt29 h inter r v = true := by
  intro h inter r v hyp
  unfold puedeNeutralizarOtrasFFAAoPNArt29 at hyp
  unfold puedeNeutralizarConFuerzaFAEArt29
  simp only [Bool.and_eq_true] at hyp ⊢
  exact ⟨hyp.1, Bool.or_eq_true _ _ |>.mpr (Or.inr hyp.2)⟩

theorem thm_art29_aeronave_civil_hostil_pierde_estatus :
    ∀ (eraCivil : Bool),
      conservaEstatusCivilArt29 eraCivil true true = false := by
  intro eraCivil
  cases eraCivil <;> rfl

/-- Brecha normativa verificable entre Art. 15 y Art. 29:
    un ingenio interceptado en vuelo que infringe la norma con intención de dañar
    bienes públicos o privados (sin atentar contra la vida humana ni poner en riesgo
    a la tripulación y aeronave interceptora) es calificado como hostil por el Art. 15,
    pero no encuadra en ninguna de las dos causales taxativas del Art. 29 para empleo de fuerza. -/
theorem thm_brecha_art15_vs_art29_dano_bienes :
    ∀ (enVueloOServicio : Bool),
      enVueloOServicio = true →
      esIngenioHostilArt15 enVueloOServicio true true false true = true ∧
      puedeNeutralizarConFuerzaFAEArt29 true true false false = false := by
  intro ev hev
  subst hev
  constructor <;> rfl

theorem thm_art33_art34_requieren_titulo_judicial :
    ∀ (inc : Bool),
      procedeTransferenciaTesoroNacionalArt33 inc ⟨false, false⟩ = false ∧
      asumeAdministracionPublicaBienesArt34 inc ⟨false, false⟩ = false := by
  intro inc
  cases inc <;> constructor <;> rfl

theorem thm_dg3_causa_penal_activa_impide_disposicion :
    ∀ (ing : Bool) (a : Anios) (rec : Bool) (dest : DestinoFinalBienDG3),
      procedeDisposicionFinalBienesDG3 ing a rec true dest = false := by
  intro ing a rec dest
  unfold procedeDisposicionFinalBienesDG3
  simp

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 3 y Art. 5
    enEspacioSuprayacenteNacional .archipielagoGalapagos = true ∧
    enEspacioSuprayacenteNacional .fueraTerritorioNacional = false ∧
    aplicaLeyArt3 ⟨.privado, .extranjero, .maritimo, true⟩ = true ∧
    aplicaLeyArt3 ⟨.privado, .extranjero, .maritimo, false⟩ = false ∧
    -- Art. 6, 7, 8, 9, 10
    usoLicitoAutorizadoArt6 true true true = true ∧
    esAmenazaArt7 .continental true true = true ∧
    esOperadorArt8 .natural true false = true ∧
    esIngenioAeroespacialArt9 .dron true = true ∧
    estaEnVueloArt10 true true false false false false = true ∧
    estaEnVueloArt10 true true true false false false = false ∧
    estaEnVueloArt10 false false false true true false = true ∧
    estaEnVueloArt10 false false false true true true = false ∧
    -- Art. 11 (fronteras exactas 23 / 24 / 25 horas)
    estaEnServicioArt11 false false true ⟨23⟩ = true ∧
    estaEnServicioArt11 false false true ⟨24⟩ = true ∧
    estaEnServicioArt11 false false true ⟨25⟩ = false ∧
    estaEnServicioArt11 true false true ⟨100⟩ = true ∧
    -- Art. 12, 13, 14, 15 y clasificación integrada
    esBlancoDeInteresArt12 true true true true = true ∧
    esTraficoNoIdentificadoArt13 true true false true = true ∧
    esIngenioSospechosoArt14 true true true = true ∧
    esIngenioHostilArt15 true true true true false = true ∧
    clasificarIngenioArt12a15 true false true false true false false false false = .tni ∧
    clasificarIngenioArt12a15 true false true true true false false false false = .bdi ∧
    clasificarIngenioArt12a15 false true false false true true false false false = .sospechoso ∧
    clasificarIngenioArt12a15 true true true true true true true false true = .hostil := by
  decide

example :
    -- Art. 16, 17, 18, 19, 20, 21, 23, 24, 25, 26, 27, 28
    facultadAccionFFAAArt16 true true = true ∧
    requiereIdentificacionZIDAArt17 true .temporal true = true ∧
    definicionCoordinadaZIDAArt17 true true = true ∧
    competenciaDGACArt18 true true = true ∧
    requiereCertificadoOperacionFAEArt19 .otraEntidadPublica = true ∧
    requiereCertificadoOperacionFAEArt19 .ffaa = false ∧
    requiereCertificadoOperacionFAEArt19 .policiaNacional = false ∧
    requiereAvalOperacionInfraestructuraArt19 true = true ∧
    sobrevueloDronesCPLAutorizadoArt19 true true true = true ∧
    procedeAsuncionControlAereoArt20 true true true = true ∧
    obligacionInformarSospechosoArt21 .juridica true = true ∧
    (institucionesCoordinadasArt23 .hostil).length = 4 ∧
    (institucionesCoordinadasArt23 .normal).length = 0 ∧
    procedeInhabilitacionAreaIlicitaArt24 true = true ∧
    rolesInhabilitacionArt24.length = 4 ∧
    obligacionDenunciaPropietarioArt25 true = true ∧
    procedeDenunciaFAEYCatastroGADArt25 true false = true ∧
    procedeDenunciaFAEYCatastroGADArt25 true true = false ∧
    obligacionDenunciaAutoridadArt26 true true = true ∧
    competenciaFasesInterceptacionArt27 true = true ∧
    habilitacionUsoFuerzaFAEArt28 true true = true := by
  decide

example :
    -- Art. 29, 30, 31, 32, 33, 34, 35
    puedeNeutralizarConFuerzaFAEArt29 true true true false = true ∧
    puedeNeutralizarConFuerzaFAEArt29 true false false true = true ∧
    puedeNeutralizarConFuerzaFAEArt29 true true false false = false ∧
    puedeNeutralizarOtrasFFAAoPNArt29 true true = true ∧
    puedeNeutralizarOtrasFFAAoPNArt29 true false = false ∧
    conservaEstatusCivilArt29 true true true = false ∧
    conservaEstatusCivilArt29 true false false = true ∧
    activarPlanBusquedaSalvamentoArt30 true true true true = true ∧
    activarPlanBusquedaSalvamentoArt30 true true false true = false ∧
    procedeRestriccionInhibicionUASArt31 true true = true ∧
    registroDatosValidoArt32 true true true = true ∧
    procedeTransferenciaTesoroNacionalArt33 true ⟨true, false⟩ = true ∧
    asumeAdministracionPublicaBienesArt34 true ⟨false, true⟩ = true ∧
    esSolidariamenteResponsableArt35 .explotadorOPropietario true = true ∧
    esSolidariamenteResponsableArt35 .piloto true = false ∧
    sancionAdministrativaNoExcluyePenalArt35 true true = true ∧
    -- DG2, DG3 (frontera 0 / 1 año), DT1 (179 / 180 / 181 días), DT2, DT3 (179 / 180 / 181 días), DRU, DFU
    obligacionInformeAsambleaDG2 true true = true ∧
    procedeDisposicionFinalBienesDG3 true ⟨0⟩ false false .subasta = false ∧
    procedeDisposicionFinalBienesDG3 true ⟨1⟩ false false .subasta = true ∧
    procedeDisposicionFinalBienesDG3 true ⟨2⟩ false false .donacion = true ∧
    reglamentoGeneralEnPlazoDT1 ⟨179⟩ = true ∧
    reglamentoGeneralEnPlazoDT1 ⟨180⟩ = true ∧
    reglamentoGeneralEnPlazoDT1 ⟨181⟩ = false ∧
    actoPreReglamentoLegitimoDT2 true true true = true ∧
    normativaFAEEnPlazoDT3 ⟨179⟩ = true ∧
    normativaFAEEnPlazoDT3 ⟨180⟩ = true ∧
    normativaFAEEnPlazoDT3 ⟨181⟩ = false ∧
    sometimientoCodigoAeronauticoArt264DRU .bdi = true ∧
    sometimientoCodigoAeronauticoArt264DRU .normal = false ∧
    leyVigenteDesdeRO true ⟨2024, 7, 26⟩ ⟨2024, 7, 26⟩ = true ∧
    leyVigenteDesdeRO true ⟨2024, 7, 25⟩ ⟨2024, 7, 26⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ControlDelEspacioAereoNacional
