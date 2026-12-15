import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_AviacionCivil

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Aviación Civil**
(R.O. No. 382, Sexto Suplemento, de 02-10-2026; 235/235 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 235 unidades oficiales (Arts. 1–215, 5 Disposiciones Generales,
  1 Disposición Reformatoria, 7 Disposiciones Transitorias, 5 Disposiciones Derogatorias y 2 Disposiciones Finales).
- Modela ámbito y exclusión de aeronaves de Estado (Art. 2), soberanía del espacio aéreo (Art. 4),
  competencias del ente rector y DGAC (Arts. 7–12, incl. requisito de 10 años de experiencia del DGAC),
  Comités de Facilitación y Seguridad (Arts. 13–16), SAR y declaratoria de aeronave desaparecida a los 45 días (Arts. 17–22),
  tasas, exenciones, agentes de percepción (10 primeros días) y mora ≥ 30 días (Arts. 23–36),
  matrícula, Registro Aeronáutico Nacional y tránsito aéreo (Arts. 37–69), UAS/drones (Arts. 70–71),
  personal aeronáutico y autoridad temporal del comandante (Arts. 72–91), servicios aéreos,
  plazo de constitución 3–6 meses (Art. 113), protección al pasajero y descuento 50 % (Arts. 124–129),
  aeródromos y servidumbres (Arts. 130–148), navegación aérea y delegación hasta el doble del plazo (Arts. 149–155),
  régimen sancionador por actor y gravedad (Arts. 156–189, incl. prescripción 1/3/5 años, caducidad 1 año,
  reincidencia 1 año, flagrancia 10 días y suspensión preventiva 1 día), Junta Investigadora de Accidentes (Arts. 190–215),
  reducción anual de contribución de combustible desde 2024 (DR Única), transitorias y finales.
-/

namespace LeyesEc.Fase7B.NivelB.LO_AviacionCivil

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (235/235 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-aviacion-civil"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 235
  , fechaVigenciaDesde := 20261002
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"
  , "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40"
  , "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50"
  , "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60"
  , "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70"
  , "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80"
  , "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90"
  , "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100"
  , "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110"
  , "art-111", "art-112", "art-113", "art-114", "art-115", "art-116", "art-117", "art-118", "art-119", "art-120"
  , "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129", "art-130"
  , "art-131", "art-132", "art-133", "art-134", "art-135", "art-136", "art-137", "art-138", "art-139", "art-140"
  , "art-141", "art-142", "art-143", "art-144", "art-145", "art-146", "art-147", "art-148", "art-149", "art-150"
  , "art-151", "art-152", "art-153", "art-154", "art-155", "art-156", "art-157", "art-158", "art-159", "art-160"
  , "art-161", "art-162", "art-163", "art-164", "art-165", "art-166", "art-167", "art-168", "art-169", "art-170"
  , "art-171", "art-172", "art-173", "art-174", "art-175", "art-176", "art-177", "art-178", "art-179", "art-180"
  , "art-181", "art-182", "art-183", "art-184", "art-185", "art-186", "art-187", "art-188", "art-189", "art-190"
  , "art-191", "art-192", "art-193", "art-194", "art-195", "art-196", "art-197", "art-198", "art-199", "art-200"
  , "art-201", "art-202", "art-203", "art-204", "art-205", "art-206", "art-207", "art-208", "art-209", "art-210"
  , "art-211", "art-212", "art-213", "art-214", "art-215"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-reformatoria-unica"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera"
  , "disposicion-derogatoria-cuarta", "disposicion-derogatoria-quinta"
  , "disposicion-final-primera", "disposicion-final-segunda"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico aeronáutico
-- ============================================================================

inductive CategoriaAeronave where
  | civil
  | estadoMilitar
  | estadoAduanas
  | estadoPolicia
  deriving DecidableEq, Repr, BEq

inductive ServicioAeronave where
  | privadoNoComercial
  | comercialTransporte
  | trabajoAereo
  | funcionPublicaEstado
  deriving DecidableEq, Repr, BEq

inductive TipoActividadAeronautica where
  | operacionAeronavesCiviles
  | navegacionAerea
  | infraestructuraAeroportuaria
  | actividadConexa
  | servicioEscala
  deriving DecidableEq, Repr, BEq

inductive OperadorAerodromo where
  | dgacDirectoODelegado
  | gadAutorizado
  | privado
  | militarOPolicial
  deriving DecidableEq, Repr, BEq

inductive AutoridadAeronautica where
  | enteRectorTransporteAereo
  | dgac
  | gadMunicipalOPrefectura
  | juntaInvestigadoraAccidentes
  | enteRectorAmbiente
  | fuerzasArmadas
  | policiaNacional
  | senae
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccion where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive SujetoInfractorAeronautico where
  | explotadorAereoOProveedor
  | comandanteAeronave
  | miembroTripulacion
  | personalTecnicoTierra
  | seguridadAviacionGeneral
  | atencionEnTierra
  deriving DecidableEq, Repr, BEq

inductive TipoSancionAeronautica where
  | multaSBU (cantidad : SBU)
  | suspensionTemporal (meses : Meses)
  | suspensionDefinitiva
  deriving DecidableEq, Repr, BEq

inductive CausalExencionTasas where
  | ninguna
  | estadoConReciprocidadNoComercial
  | propiedadDGAC
  | aeroclubOEscuelaNoComercial
  | vueloPruebaOEntrenamientoAutorizado
  | aterrizajeEmergenciaOPrecaucion
  | operacionSAR
  | misionReligiosaCulturalSanitariaNoComercial
  | asistenciaHumanitariaEmergencia
  | inspeccionRadioayudasDGAC
  deriving DecidableEq, Repr, BEq

inductive CausalCancelacionMatricula where
  | destruccionODeterioroPermanente
  | declaradaAbandonadaOPerdida
  | perdidaRequisitosPropietario
  | reexportadaYMatriculadaOtroEstado
  | pedidoPropietarioOArrendatario
  | otraCausalLegal
  deriving DecidableEq, Repr, BEq

inductive AmbitoJurisdiccionAeronautica where
  | territorioOEspacioNacional
  | aeronavePrivadaEcSobreAltaMar
  | aeronavePrivadaEcSobreExtranjero (lesionaOrdenPublicoODanosSuperficie : Bool)
  | aeronaveExtranjeraPrimerAterrizajeEc (procedeExtradicion : Bool)
  | aeronaveExtranjeraSobreOtroEstadoSinAterrizajeEc
  deriving DecidableEq, Repr, BEq

inductive TipoAccidenteInvestigacion where
  | accidenteOIncidenteGraveEnEcuador
  | matriculaEcEnEstadoNoContratante
  | matriculaEcEnLugarIndeterminado
  | delegadaPorOtroEstadoContratante
  | exclusivoMilitarPolicialOAduanero
  deriving DecidableEq, Repr, BEq

inductive TipoNormaSucesionTransitoria where
  | normativaAnteriorAlInicio
  | presenteLeyMasFavorable
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt3Principios : FormalisationBoundary :=
  { unidadId := "art-3"
  , conceptoIndeterminado :=
      "Principios de seguridad jurídica, eficiencia, juridicidad, transparencia y desarrollo sostenible"
  , motivoAbstencion :=
      "Principios hermenéuticos abiertos de ponderación administrativa y cumplimiento progresivo de estándares OACI."
  , autoridadInterprete :=
      "Ente rector del transporte aéreo y Dirección General de Aviación Civil"
  }

def fronteraArt124MedidasRazonables : FormalisationBoundary :=
  { unidadId := "art-124"
  , conceptoIndeterminado :=
      "Adopción de todas las medidas que eran razonablemente necesarias para evitar el retraso o imposibilidad de adoptarlas"
  , motivoAbstencion :=
      "La razonabilidad de las medidas preventivas en casos fortuitos o fuerza mayor depende de valoración probatoria casuística."
  , autoridadInterprete :=
      "Dirección General de Aviación Civil o autoridad judicial competente"
  }

def fronteraArt181Proporcionalidad : FormalisationBoundary :=
  { unidadId := "art-181"
  , conceptoIndeterminado :=
      "Graduación de la sanción dentro de cada rango legal según atenuantes y agravantes"
  , motivoAbstencion :=
      "La ponderación exacta entre el mínimo y máximo de cada escala sancionadora depende de la evaluación motivada de atenuantes y agravantes en el expediente."
  , autoridadInterprete :=
      "Director General de Aviación Civil o autoridad sancionadora delegada (COA)"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Arts. 2, 4, 5, 6
def aplicaLeyAviacionArt2
    (cat : CategoriaAeronave) (enTerritorioOEspacioEc : Bool) (coordinacionSeguridad : Bool) : Bool :=
  enTerritorioOEspacioEc &&
  match cat with
  | .civil => true
  | _ => coordinacionSeguridad

def ejerceSoberaniaEspacioAereoArt4 (sobreTerritorioContinentalInsularMaritimo : Bool) : Bool :=
  sobreTerritorioContinentalInsularMaritimo

def esSectorEstrategicoAeronauticoArt5 (act : TipoActividadAeronautica) : Bool :=
  match act with
  | .operacionAeronavesCiviles => true
  | .navegacionAerea => true
  | .infraestructuraAeroportuaria => true
  | _ => false

def rutaFrecuenciaExplotableConPermisoArt5
    (propiedadEstatal : Bool) (tienePermisoOperacion : Bool) : Bool :=
  propiedadEstatal && tienePermisoOperacion

def competentePESO_Art6 (aut : AutoridadAeronautica) : Bool :=
  aut == .dgac

-- Arts. 7, 8, 9, 10, 11, 12
def competenteAprobarTasasAeroportuariasArt8 (op : OperadorAerodromo) : AutoridadAeronautica :=
  match op with
  | .dgacDirectoODelegado => .enteRectorTransporteAereo
  | .gadAutorizado => .gadMunicipalOPrefectura
  | .privado => .dgac
  | .militarOPolicial => .fuerzasArmadas

def prohibirInicioOContinuacionVueloArt10_2d
    (aeronavegable licenciaValida certMedicoVigente seguroVigente sinPeligroInminente : Bool) : Bool :=
  !(aeronavegable && licenciaValida && certMedicoVigente && seguroVigente && sinPeligroInminente)

def divulgacionDatosSeguridadPermitidaArt10_3i
    (negligenciaGraveDoloOCriminal justiciaSuperaPerjuicioFuturo : Bool) : Bool :=
  negligenciaGraveDoloOCriminal || justiciaSuperaPerjuicioFuturo

def exencionTemporalReglamentoValidaArt10_4a
    (situacionExcepcional temporal noAfectaSeguridad : Bool) : Bool :=
  situacionExcepcional && temporal && noAfectaSeguridad

def convalidacionOACIValidaArt10_7
    (estadoSignatarioOACI cumpleObligacionesOACI nivelEquivalenteOACI : Bool) : Bool :=
  estadoSignatarioOACI && cumpleObligacionesOACI && nivelEquivalenteOACI

def competentePeligroAviarioArt10_16g (dentroDeAerodromo : Bool) : AutoridadAeronautica :=
  if dentroDeAerodromo then .dgac else .enteRectorAmbiente

def experienciaMinimaDGAC_Art11 : Anios := ⟨10⟩

def elegibleDirectorGeneralArt11
    (ecuatoriano tituloTercerNivel : Bool)
    (aniosExperiencia : Anios)
    (conflictoInteresAerolinea : Bool) : Bool :=
  ecuatoriano &&
  tituloTercerNivel &&
  decide (aniosExperiencia.valor ≥ experienciaMinimaDGAC_Art11.valor) &&
  !conflictoInteresAerolinea

def delegacionVigilanciaDGACValidaArt12 (entidadCalificada sujetaARevisionDGAC : Bool) : Bool :=
  entidadCalificada && sujetaARevisionDGAC

-- Arts. 13-16
def tieneVotoEnComiteAeronauticoArt14_16 (esSecretarioGeneral : Bool) : Bool :=
  !esSecretarioGeneral

-- Arts. 17-22 (SAR y declaratoria de desaparición a 45 días)
def obligadoAsistenciaSAR_Art19_20
    (peligroGravePropio yaPrestadaPorOtros aseguradoEnMejoresCondiciones : Bool) : Bool :=
  !(peligroGravePropio || yaPrestadaPorOtros || aseguradoEnMejoresCondiciones)

def responsableCostosSARPorCulpaArt21 (imprudenciaImpericiaNegligenciaComprobada : Bool) : Bool :=
  imprudenciaImpericiaNegligenciaComprobada

def diasDeclaracionDesaparicionArt22 : Dias := ⟨45⟩

def puedeDeclararAeronaveDesaparecidaArt22
    (aeronavePerdida noEncontradaEnBusqueda : Bool) (diasDesdeUltimaNoticia : Dias) : Bool :=
  aeronavePerdida &&
  noEncontradaEnBusqueda &&
  decide (diasDesdeUltimaNoticia.valor ≥ diasDeclaracionDesaparicionArt22.valor)

-- Arts. 24-36 (Tasas, exenciones, recaudación 10 días, mora ≥ 30 días)
def fijacionTasaAereaValidaArt24
    (respaldadaEnEstudiosCosto publicadaEnMedioOficial : Bool) : Bool :=
  respaldadaEnEstudiosCosto && publicadaEnMedioOficial

def exentoTasasAeronauticasArt25_26
    (causal : CausalExencionTasas) (realizaServicioComercial : Bool) : Bool :=
  match causal with
  | .ninguna => false
  | .estadoConReciprocidadNoComercial => !realizaServicioComercial
  | .aeroclubOEscuelaNoComercial => !realizaServicioComercial
  | .misionReligiosaCulturalSanitariaNoComercial => !realizaServicioComercial
  | _ => true

def plazoTransferenciaAgentePercepcionArt29 : Dias := ⟨10⟩

def transferenciaAgenteEnPlazoArt29 (diaDelMesSiguiente : Dias) : Bool :=
  decide (1 ≤ diaDelMesSiguiente.valor && diaDelMesSiguiente.valor ≤ plazoTransferenciaAgentePercepcionArt29.valor)

def umbralMoraInteresMaximoArt30 : Dias := ⟨30⟩

def causaInteresMaximoYSuspensionArt30
    (diasMora : Dias) (declaracionInconsistente : Bool) : Bool :=
  decide (diasMora.valor ≥ umbralMoraInteresMaximoArt30.valor) || declaracionInconsistente

def sujetoATasaOCanonArt33_36 (esAeronaveCivilComercialOAutorizada : Bool) : Bool :=
  esAeronaveCivilComercialOAutorizada

-- Arts. 37-50 (Aeronaves y Registro Aeronáutico Nacional)
def clasificarAeronaveArt37 (destino : ServicioAeronave) : CategoriaAeronave :=
  match destino with
  | .funcionPublicaEstado => .estadoMilitar
  | _ => .civil

def matriculaConfiereNacionalidadArt38
    (otorgadaMatriculaEc inscritaRAN : Bool) : Bool :=
  otorgadaMatriculaEc && inscritaRAN

def exportacionAeronavePermitidaArt41 (matriculaEc autorizacionPreviaDGAC : Bool) : Bool :=
  !matriculaEc || autorizacionPreviaDGAC

def actoAeronaveEficazFrenteATercerosArt43_45
    (constaEnInstrumentoAutenticado inscritoEnRAN : Bool) : Bool :=
  constaEnInstrumentoAutenticado && inscritoEnRAN

def propietarioHabilitadoInscripcionArt48
    (ecuatoriano extranjeroDomiciliadoAprobadoSCVS usoPropioOAutorizado : Bool) : Bool :=
  (ecuatoriano || extranjeroDomiciliadoAprobadoSCVS) && usoPropioOAutorizado

def procedeCancelacionMatriculaArt49
    (causal : CausalCancelacionMatricula) (enProcesoCoactivoDGAC : Bool) : Bool :=
  match causal with
  | .pedidoPropietarioOArrendatario => !enProcesoCoactivoDGAC
  | _ => true

-- Arts. 51-69 (Tránsito de aeronaves y documentación)
def transitoAeronavePermitidoArt51_53
    (cumpleRequisitosOACI restriccionExcepcionalVigente : Bool) : Bool :=
  cumpleRequisitosOACI && !restriccionExcepcionalVigente

def pilotoAptoSinAlcoholSustanciasArt54 (bajoEfectoAlcoholOSustancias : Bool) : Bool :=
  !bajoEfectoAlcoholOSustancias

def ingresoOSalidaPaisValidoArt55 (aerodromoInternacionalHabilitado esEmergencia : Bool) : Bool :=
  aerodromoInternacionalHabilitado || esEmergencia

def operacionEnAerodromoValidaArt56_57
    (aerodromoHabilitado autorizacionEspecial emergenciaManifiesta misionNoComercialOSanidadAutorizada : Bool) : Bool :=
  aerodromoHabilitado || autorizacionEspecial || emergenciaManifiesta || misionNoComercialOSanidadAutorizada

def desplazamientoPostEmergenciaPermitidoArt58
    (comunicadoAAutoridad autorizacionDGAC : Bool) : Bool :=
  comunicadoAAutoridad && autorizacionDGAC

def arrojarObjetosPermitidoArt61 (puedeCausarDanos peligroGrave : Bool) : Bool :=
  !puedeCausarDanos || peligroGrave

def transporteMercanciasPeligrosasPermitidoArt62
    (esMercanciaPeligrosa autorizacionEspecificaDGAC : Bool) : Bool :=
  !esMercanciaPeligrosa || autorizacionEspecificaDGAC

def transporteSanitarioPermitidoArt63 (autorizacionSanitariaRequisitos : Bool) : Bool :=
  autorizacionSanitariaRequisitos

def fotografiaAereaPermitidaArt64 (zonaProhibidaRestringidaOPeligrosa : Bool) : Bool :=
  !zonaProhibidaRestringidaOPeligrosa

def vueloAcrobaticoPermitidoArt65
    (sobreZonaPobladaOAerodromo autorizacionExpresaDGAC : Bool) : Bool :=
  !sobreZonaPobladaOAerodromo || autorizacionExpresaDGAC

def aeronavePublicaSujetaATransitoCivilArt68
    (enAeroviaOZonaControlCivil fueraJurisdiccionMilitar : Bool) : Bool :=
  enAeroviaOZonaControlCivil || fueraJurisdiccionMilitar

def documentacionABordoCompletaArt69
    (certAeronavegabilidad licencias libroABordo radio manifiesto copiaAOC especOp certRuido : Bool) : Bool :=
  certAeronavegabilidad && licencias && libroABordo && radio && manifiesto && copiaAOC && especOp && certRuido

-- Arts. 70-71 (Aeronaves no tripuladas / UAS)
def competenciaRegulacionUAS_Art70 (pertenecienteFFAA_Policia_SENAE : Bool) : Bool :=
  !pertenecienteFFAA_Policia_SENAE

def nacionalizacionUASPermitidaArt71 (homologacionAutorizacionORegistroDGAC : Bool) : Bool :=
  homologacionAutorizacionORegistroDGAC

-- Arts. 72-91 (Personal aeronáutico y comandante)
def personalTecnicoHabilitadoArt73 (licenciaDGAC certMedicoAcreditado : Bool) : Bool :=
  licenciaDGAC && certMedicoAcreditado

def autoridadDisciplinariaComandanteActivaArt84_86
    (desdeBriefing hastaFinDesembarque periodoMayorJustificado : Bool) : Bool :=
  (desdeBriefing && hastaFinDesembarque) || periodoMayorJustificado

def atribucionComandanteValidaArt87_88
    (esComandanteDesignadoOOtraSucesionReglamentaria razonSeguridadOEmergencia : Bool) : Bool :=
  esComandanteDesignadoOOtraSucesionReglamentaria && razonSeguridadOEmergencia

-- Arts. 92-104 (Servicios aéreos, Galápagos, cabina, tarifas)
def servicioAereoGalapagosValidoArt92
    (enTerritorioInsular informeFavorableConsejoGalapagos permisoVigente : Bool) : Bool :=
  permisoVigente && (!enTerritorioInsular || informeFavorableConsejoGalapagos)

def permisoExtranjeroValidoArt93 (conTratadoRatificado reciprocidadFlexible : Bool) : Bool :=
  conTratadoRatificado || reciprocidadFlexible

def explotadorEfectivoPresuntoArt94 (inscritoEnRAN : Bool) : Bool :=
  inscritoEnRAN

def accesoCabinaPermitidoArt101
    (esMiembroTripulacion autorizadoDGAC funcionarioDGACEnMision : Bool) : Bool :=
  esMiembroTripulacion || autorizadoDGAC || funcionarioDGACEnMision

def registroTarifasYComisionesValidoArt104
    (registradoEnDGAC incluyeRangoComisionesAnual : Bool) : Bool :=
  registradoEnDGAC && incluyeRangoComisionesAnual

-- Arts. 105-123 (Permisos de operación, plazo constitución 3-6 meses)
def permisoOperacionRequeridoArt111_112 (permisoDGAC autorizacionTecnica : Bool) : Bool :=
  permisoDGAC && autorizacionTecnica

def plazoMinConstitucionMesesArt113 : Meses := ⟨3⟩
def plazoMaxConstitucionMesesArt113 : Meses := ⟨6⟩

def plazoConstitucionPersonaNaturalValidoArt113 (plazoSenalado : Meses) : Bool :=
  decide (plazoMinConstitucionMesesArt113.valor ≤ plazoSenalado.valor &&
          plazoSenalado.valor ≤ plazoMaxConstitucionMesesArt113.valor)

def permisoOperacionValidoArt115_120
    (noTransferidoSinAutorizacion noExclusivo unSoloServicioPorPermiso garantiaRendida seguroVigente : Bool) : Bool :=
  noTransferidoSinAutorizacion && noExclusivo && unSoloServicioPorPermiso && garantiaRendida && seguroVigente

-- Arts. 124-129 (Protección a pasajeros, 50% descuento)
def exoneradoRetrasoFuerzaMayorArt124
    (casoFortuitoComprobado proboMedidasRazonables devolvioBoleto : Bool) : Bool :=
  casoFortuitoComprobado && proboMedidasRazonables && devolvioBoleto

def cubreHospedajeAlimentacionInterrupcionArt125 (imputableAlExplotador : Bool) : Bool :=
  imputableAlExplotador

def reembolsoImputableTransportadorArt126 (imputableTransportador : Bool) : Bool :=
  imputableTransportador

def descuentoTarifaPreferencialBpsArt127 : PuntosBase := ⟨5000⟩

def tarifaPreferencialCentavosArt127 (tarifaBase : CentavosUSD) : CentavosUSD :=
  ⟨tarifaBase.valor - aplicarPuntosBase tarifaBase.valor descuentoTarifaPreferencialBpsArt127⟩

def accesoDescuentoDigitalValidoArt127
    (adultoMayorOPersonaDiscapacidad canalDigitalHabilitado verificacionElectronica : Bool) : Bool :=
  adultoMayorOPersonaDiscapacidad && canalDigitalHabilitado && verificacionElectronica

def indemnizacionEquipajeArt128 (montoDeclarado : CentavosUSD) (entregadoEnCustodia : Bool) : CentavosUSD :=
  if entregadoEnCustodia then montoDeclarado else ⟨0⟩

-- Arts. 130-148 (Aeródromos y servidumbres)
def usoGratuitoAerodromoArt133 (esAeronavePublicaODGAC : Bool) : Bool :=
  esAeronavePublicaODGAC

def aterrizajeEnAerodromoMilitarPermitidoArt139
    (permisoEspecial esEmergenciaComprobada : Bool) : Bool :=
  permisoEspecial || esEmergenciaComprobada

def permisoObraZonaProteccionValidoArt142 (autorizacionPreviaDGAC : Bool) : Bool :=
  autorizacionPreviaDGAC

def indemnizacionDestruccionObstaculoArt143 (construidoConTransgresion : Bool) : Bool :=
  !construidoConTransgresion

def responsableCostoSenalPeligroArt146 (op : OperadorAerodromo) : AutoridadAeronautica :=
  match op with
  | .privado => .gadMunicipalOPrefectura -- asumido por propietario privado fuera del Estado; se modela por Bool en helper siguiente
  | _ => .dgac

def costoSenalPeligroACargoPropietarioArt146 (esAerodromoParticular : Bool) : Bool :=
  esAerodromoParticular

def competenciaPlanificacionAeroportuariaArt148 (op : OperadorAerodromo) : AutoridadAeronautica :=
  match op with
  | .gadAutorizado => .gadMunicipalOPrefectura
  | _ => .dgac

-- Arts. 149-155 (Navegación aérea y delegación)
def tarifaNavegacionUniformeArt151 (condicionesUniformesNacEInt : Bool) : Bool :=
  condicionesUniformesNacEInt

def delegacionExcepcionalValidaArt152
    (causalExcepcionalidad estudioTecnicoEconJuridico dictamenFinanzasPublicas concursoPublico : Bool) : Bool :=
  causalExcepcionalidad && estudioTecnicoEconJuridico && dictamenFinanzasPublicas && concursoPublico

def factorMaximoAmpliacionPlazoArt153 : Nat := 2

def renegociacionPlazoValidaArt153
    (plazoInicialAnios nuevoPlazoAnios : Anios)
    (preservaEquilibrio dictamenSostenibilidad noEludeConcurso : Bool) : Bool :=
  preservaEquilibrio &&
  dictamenSostenibilidad &&
  noEludeConcurso &&
  decide (nuevoPlazoAnios.valor ≤ factorMaximoAmpliacionPlazoArt153 * plazoInicialAnios.valor)

-- Arts. 156-189 (Infracciones, escalas SBU, prescripción 1/3/5, caducidad 1, reincidencia 1, flagrancia 10d, 1d)
def rangoMultaSBUArt161_174
    (sujeto : SujetoInfractorAeronautico) (grav : GravedadInfraccion) : Option (Nat × Nat) :=
  match sujeto, grav with
  | .explotadorAereoOProveedor, .leve => some (3, 6)
  | .explotadorAereoOProveedor, .grave => some (11, 20)
  | .explotadorAereoOProveedor, .muyGrave => some (21, 30)
  | .comandanteAeronave, .leve => some (1, 5)
  | .comandanteAeronave, .grave => some (6, 20)
  | .comandanteAeronave, .muyGrave => none
  | .miembroTripulacion, .leve => some (1, 5)
  | .miembroTripulacion, .grave => some (6, 22)
  | .miembroTripulacion, .muyGrave => none
  | .personalTecnicoTierra, .leve => some (2, 6)
  | .personalTecnicoTierra, .grave => some (4, 11)
  | .personalTecnicoTierra, .muyGrave => none
  | .seguridadAviacionGeneral, _ => some (4, 11)
  | .atencionEnTierra, _ => some (4, 11)

def rangoSuspensionMesesArt161_172
    (sujeto : SujetoInfractorAeronautico) (grav : GravedadInfraccion) : Option (Nat × Nat) :=
  match sujeto, grav with
  | .explotadorAereoOProveedor, .grave => some (1, 3)
  | .explotadorAereoOProveedor, .muyGrave => some (3, 6)
  | .comandanteAeronave, .grave => some (1, 6)
  | .comandanteAeronave, .muyGrave => some (6, 12)
  | .miembroTripulacion, .grave => some (1, 6)
  | .miembroTripulacion, .muyGrave => some (6, 12)
  | .personalTecnicoTierra, .grave => some (1, 6)
  | .personalTecnicoTierra, .muyGrave => some (6, 12)
  | _, _ => none

def sancionDentroDeEscalaArt160_174
    (sujeto : SujetoInfractorAeronautico)
    (grav : GravedadInfraccion)
    (sancion : TipoSancionAeronautica) : Bool :=
  match sancion with
  | .multaSBU m =>
    match rangoMultaSBUArt161_174 sujeto grav with
    | some (lo, hi) => decide (lo ≤ m.cantidad && m.cantidad ≤ hi)
    | none => false
  | .suspensionTemporal mes =>
    match rangoSuspensionMesesArt161_172 sujeto grav with
    | some (lo, hi) => decide (lo ≤ mes.valor && mes.valor ≤ hi)
    | none => false
  | .suspensionDefinitiva => false

def accesoPreembarquePermitidoArt175 (aceptaInspeccionSeguridad : Bool) : Bool :=
  aceptaInspeccionSeguridad

def prescripcionLeveAniosArt178 : Anios := ⟨1⟩
def prescripcionGraveAniosArt178 : Anios := ⟨3⟩
def prescripcionMuyGraveAniosArt178 : Anios := ⟨5⟩

def plazoPrescripcionSancionadorArt178 (grav : GravedadInfraccion) : Anios :=
  match grav with
  | .leve => prescripcionLeveAniosArt178
  | .grave => prescripcionGraveAniosArt178
  | .muyGrave => prescripcionMuyGraveAniosArt178

def potestadSancionadoraPrescritaArt178
    (grav : GravedadInfraccion) (aniosDesdeCometimiento : Anios) : Bool :=
  decide (aniosDesdeCometimiento.valor ≥ (plazoPrescripcionSancionadorArt178 grav).valor)

def plazoCaducidadProcedimientoAniosArt179 : Anios := ⟨1⟩

def procedimientoSancionadorCaducadoArt179 (aniosDesdeInicio : Anios) (notificadaResolucion : Bool) : Bool :=
  !notificadaResolucion && decide (aniosDesdeInicio.valor ≥ plazoCaducidadProcedimientoAniosArt179.valor)

def ventanaReincidenciaAniosArt180 : Anios := ⟨1⟩

def esReincidenteArt180
    (mismaInfraccionEnFirme : Bool) (aniosDesdeResolucionAnterior : Anios) : Bool :=
  mismaInfraccionEnFirme && decide (aniosDesdeResolucionAnterior.valor ≤ ventanaReincidenciaAniosArt180.valor)

def sancionConReincidenciaArt180
    (sujeto : SujetoInfractorAeronautico)
    (grav : GravedadInfraccion)
    (reincidente : Bool)
    (sancionPreviaEsSuspension : Bool) : Option TipoSancionAeronautica :=
  if !reincidente then none
  else if grav == .muyGrave then some .suspensionDefinitiva
  else if sancionPreviaEsSuspension then
    match rangoSuspensionMesesArt161_172 sujeto grav with
    | some (_, hi) => some (.suspensionTemporal ⟨hi⟩)
    | none =>
      match rangoMultaSBUArt161_174 sujeto grav with
      | some (_, hi) => some (.multaSBU ⟨hi⟩)
      | none => none
  else
    match rangoMultaSBUArt161_174 sujeto grav with
    | some (_, hi) => some (.multaSBU ⟨hi⟩)
    | none => none

def terminoRatificacionMedidaProvisionalArt183 : Dias := ⟨10⟩

def medidaProvisionalVigenteArt183
    (diasDesdeAdopcion : Dias) (inicioPAS pronuncioExpreso : Bool) : Bool :=
  inicioPAS && pronuncioExpreso && decide (diasDesdeAdopcion.valor ≤ terminoRatificacionMedidaProvisionalArt183.valor)

def responsabilidadSolidariaExplotadorArt184 (infraccionComandanteOTecnico : Bool) : Bool :=
  infraccionComandanteOTecnico

def terminoInicioSuspensionPreventivaArt185 : Dias := ⟨1⟩

def suspensionPreventivaRegularizadaArt185 (diasHastaInicioInvestigacion : Dias) : Bool :=
  decide (diasHastaInicioInvestigacion.valor ≤ terminoInicioSuspensionPreventivaArt185.valor)

def jurisdiccionEcuatorianaAplicaArt187 (amb : AmbitoJurisdiccionAeronautica) : Bool :=
  match amb with
  | .territorioOEspacioNacional => true
  | .aeronavePrivadaEcSobreAltaMar => true
  | .aeronavePrivadaEcSobreExtranjero lesiona => !lesiona
  | .aeronaveExtranjeraPrimerAterrizajeEc extradicion => !extradicion
  | .aeronaveExtranjeraSobreOtroEstadoSinAterrizajeEc => false

-- Arts. 190-215 (Junta Investigadora de Accidentes)
def competenteInvestigarJIA_Art191_215 (tipo : TipoAccidenteInvestigacion) : AutoridadAeronautica :=
  match tipo with
  | .exclusivoMilitarPolicialOAduanero => .fuerzasArmadas
  | _ => .juntaInvestigadoraAccidentes

def plazoInformeFinalJIAMesesArt192 : Meses := ⟨12⟩
def periodicidadInformesAvanceJIAMesesArt192 : Meses := ⟨6⟩

def publicacionInformeFinalEnPlazoArt192 (mesesDesdeSuceso : Meses) : Bool :=
  decide (mesesDesdeSuceso.valor ≤ plazoInformeFinalJIAMesesArt192.valor)

def informesAvanceSemestralesAlDiaArt192 (mesesSinAvance : Meses) (informeFinalPublicado : Bool) : Bool :=
  informeFinalPublicado || decide (mesesSinAvance.valor ≤ periodicidadInformesAvanceJIAMesesArt192.valor)

def minimoInvestigadoresJIA_Art194 : Nat := 6

def composicionJIAValidaArt194
    (investigadoresEspecializados : Nat)
    (acreditanExperienciaYCurso sinConflictoInteres : Bool) : Bool :=
  decide (investigadoresEspecializados ≥ minimoInvestigadoresJIA_Art194) &&
  acreditanExperienciaYCurso &&
  sinConflictoInteres

def admisibleInformeJIAEnProcesoCulpaArt200_208 (paraAtribuirCulpaOResponsabilidad : Bool) : Bool :=
  !paraAtribuirCulpaOResponsabilidad

def remocionRestosPermitidaArt211 (autorizadoPorInvestigadorACargo : Bool) : Bool :=
  autorizadoPorInvestigadorACargo

def informacionReservadaJIA_Art213_214 (paraFinesDistintosAInvestigacion : Bool) : Bool :=
  paraFinesDistintosAInvestigacion

-- Disposición Reformatoria Única (combustibles internacionales desde 2024)
def anioInicioReduccionCombustibleDR : Nat := 2024
def tasaBaseCombustibleBpsDR : PuntosBase := ⟨500⟩
def reduccionAnualCombustibleBpsDR : PuntosBase := ⟨100⟩

def tasaCombustibleAviacionInternacionalBpsDR
    (anio : Nat) (adquiridoConDescuentoEjecutivo : Bool) : PuntosBase :=
  if adquiridoConDescuentoEjecutivo then tasaBaseCombustibleBpsDR
  else if anio < anioInicioReduccionCombustibleDR then ⟨0⟩
  else
    let aniosTranscurridos := anio - anioInicioReduccionCombustibleDR
    let reduccion := aniosTranscurridos * reduccionAnualCombustibleBpsDR.valor
    ⟨tasaBaseCombustibleBpsDR.valor - reduccion⟩

-- Disposiciones Transitorias y Finales
def plazoAdecuacionTitulosDT1 : Dias := ⟨180⟩

def adecuacionTitulosEnPlazoDT1 (diasDesdeReglamento : Dias) : Bool :=
  decide (diasDesdeReglamento.valor ≤ plazoAdecuacionTitulosDT1.valor)

def normaAplicableTransitoriaDT2 (presenteLeyMasFavorable : Bool) : TipoNormaSucesionTransitoria :=
  if presenteLeyMasFavorable then .presenteLeyMasFavorable else .normativaAnteriorAlInicio

def plazoTecnologiaPreferencialDT5 : Meses := ⟨6⟩

def implementacionTecnologicaEnPlazoDT5 (mesesDesdeVigencia : Meses) : Bool :=
  decide (mesesDesdeVigencia.valor ≤ plazoTecnologiaPreferencialDT5.valor)

def plazoRenegociacionConcesionesDT6 : Anios := ⟨5⟩

def renegociacionDT6Valida
    (aniosDesdePublicacion : Anios)
    (plazoInicial nuevoPlazo : Anios)
    (informesSustentados dictamenFinanzas preservaEquilibrio : Bool) : Bool :=
  decide (aniosDesdePublicacion.valor ≤ plazoRenegociacionConcesionesDT6.valor) &&
  informesSustentados &&
  dictamenFinanzas &&
  preservaEquilibrio &&
  decide (nuevoPlazo.valor ≤ factorMaximoAmpliacionPlazoArt153 * plazoInicial.valor)

def plazoReglamentoDF1 : Dias := ⟨180⟩

def reglamentoGeneralEnPlazoDF1 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoDF1.valor)

def plazoReglamentosDGAC_DF2 : Dias := ⟨90⟩

def reglamentoDGACEnPlazoDF2 (diasDesdeReglamentoGeneral : Dias) : Bool :=
  decide (diasDesdeReglamentoGeneral.valor ≤ plazoReglamentosDGAC_DF2.valor)

def leyVigenteDesdeRO_DF2 (publicadaEnRO : Bool) (fechaActual fechaPub : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPub fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 235/235
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Objeto declarativo de regulación, control y sanción de la aviación civil.", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_derrotable, resumen := "Ámbito obligatorio nacional y exclusión de aeronaves de Estado salvo coordinación de seguridad.", funcionesAsociadas := ["aplicaLeyAviacionArt2"] }
  , { unidadId := "art-3", categoria := .estandar_abierto { unidadId := "art-3", conceptoIndeterminado := "Finalidades y principios de seguridad jurídica, eficiencia, juridicidad y transparencia", motivoAbstencion := "Principios hermenéuticos abiertos de ponderación administrativa y cumplimiento progresivo OACI.", autoridadInterprete := "Ente rector del transporte aéreo y DGAC" }, resumen := "Finalidades de seguridad, sostenibilidad, derechos de usuarios y principios COA.", funcionesAsociadas := ["fronteraArt3Principios"] }
  , { unidadId := "art-4", categoria := .regla_determinista, resumen := "Soberanía plena y exclusiva sobre el espacio aéreo suprayacente.", funcionesAsociadas := ["ejerceSoberaniaEspacioAereoArt4"] }
  , { unidadId := "art-5", categoria := .definicion, resumen := "Definición de actividades aeronáuticas, aeroportuarias, sector estratégico y propiedad estatal de rutas.", funcionesAsociadas := ["esSectorEstrategicoAeronauticoArt5", "rutaFrecuenciaExplotableConPermisoArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Atribución estatal exclusiva a través de la DGAC sobre el Programa Estatal de Seguridad Operacional.", funcionesAsociadas := ["competentePESO_Art6"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Rectoría de la política aeronáutica por el ente rector del transporte aéreo.", funcionesAsociadas := ["competenteAprobarTasasAeroportuariasArt8"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Atribuciones del ente rector, incluyendo aprobación de tasas DGAC vs GAD.", funcionesAsociadas := ["competenteAprobarTasasAeroportuariasArt8"] }
  , { unidadId := "art-9", categoria := .definicion, resumen := "Naturaleza jurídica, personería, autonomía y domicilio de la DGAC.", funcionesAsociadas := ["competentePESO_Art6"] }
  , { unidadId := "art-10", categoria := .regla_mixta, resumen := "Atribuciones generales, regulación, prohibición de vuelos, datos reservados, exenciones, navegación, seguridad, convalidación OACI, inspección, matrícula, aeródromos y peligro aviario.", funcionesAsociadas := ["prohibirInicioOContinuacionVueloArt10_2d", "divulgacionDatosSeguridadPermitidaArt10_3i", "exencionTemporalReglamentoValidaArt10_4a", "convalidacionOACIValidaArt10_7", "competentePeligroAviarioArt10_16g"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Designación, fuero, requisitos (ecuatoriano, 3er nivel, >= 10 años experiencia) e incompatibilidades del Director General DGAC.", funcionesAsociadas := ["experienciaMinimaDGAC_Art11", "elegibleDirectorGeneralArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Atribuciones del Director General de Aviación Civil y delegación sujeta a supervisión.", funcionesAsociadas := ["delegacionVigilanciaDGACValidaArt12"] }
  , { unidadId := "art-13", categoria := .definicion, resumen := "Naturaleza y finalidad del Comité Nacional de Facilitación del Transporte Aéreo.", funcionesAsociadas := ["tieneVotoEnComiteAeronauticoArt14_16"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Integración y régimen de voz/voto (secretario solo voz informativa) del Comité de Facilitación.", funcionesAsociadas := ["tieneVotoEnComiteAeronauticoArt14_16"] }
  , { unidadId := "art-15", categoria := .definicion, resumen := "Naturaleza y finalidad del Comité Nacional de Seguridad de la Aviación Civil.", funcionesAsociadas := ["tieneVotoEnComiteAeronauticoArt14_16"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Integración y régimen de voz/voto del Comité Nacional de Seguridad de la Aviación Civil.", funcionesAsociadas := ["tieneVotoEnComiteAeronauticoArt14_16"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Interés público de operaciones SAR, participación obligatoria y regla de asunción de costos.", funcionesAsociadas := ["obligadoAsistenciaSAR_Art19_20"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Dirección, coordinación interinstitucional y finalización de operaciones SAR por la DGAC.", funcionesAsociadas := ["obligadoAsistenciaSAR_Art19_20"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Deber de asistencia inmediata en situaciones de peligro aeronáutico.", funcionesAsociadas := ["obligadoAsistenciaSAR_Art19_20"] }
  , { unidadId := "art-20", categoria := .regla_derrotable, resumen := "Tres causales eximentes del deber de asistencia SAR.", funcionesAsociadas := ["obligadoAsistenciaSAR_Art19_20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Responsabilidad por daños y perjuicios por movilización SAR causada por culpa o transgresión.", funcionesAsociadas := ["responsableCostosSARPorCulpaArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Declaratoria administrativa de aeronave desaparecida a los 45 días calendario desde última noticia.", funcionesAsociadas := ["diasDeclaracionDesaparicionArt22", "puedeDeclararAeronaveDesaparecidaArt22"] }
  , { unidadId := "art-23", categoria := .definicion, resumen := "Integración del patrimonio y recursos de la DGAC.", funcionesAsociadas := ["fijacionTasaAereaValidaArt24"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Tasas aéreas, competencia normativa de fijación (ente rector o GAD) y sustento técnico-financiero.", funcionesAsociadas := ["fijacionTasaAereaValidaArt24"] }
  , { unidadId := "art-25", categoria := .regla_derrotable, resumen := "Ocho supuestos de exención de tasas por servicios aeronáuticos y aeroportuarios.", funcionesAsociadas := ["exentoTasasAeronauticasArt25_26"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Exención de tasas a la DGAC en inspección y certificación de radioayudas.", funcionesAsociadas := ["exentoTasasAeronauticasArt25_26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Recaudación directa o mediante agentes de percepción por la DGAC.", funcionesAsociadas := ["transferenciaAgenteEnPlazoArt29"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Designación excepcional de agentes de percepción.", funcionesAsociadas := ["transferenciaAgenteEnPlazoArt29"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Plazo de pago y deber de agentes de percepción de transferir dentro de los 10 primeros días del mes siguiente.", funcionesAsociadas := ["plazoTransferenciaAgentePercepcionArt29", "transferenciaAgenteEnPlazoArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Mora >= 30 días o declaración inconsistente causa interés máximo convencional y ejecución de caución/suspensión.", funcionesAsociadas := ["umbralMoraInteresMaximoArt30", "causaInteresMaximoYSuspensionArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Obligación de registro de documentos de comercialización y operación ante la DGAC.", funcionesAsociadas := ["registroTarifasYComisionesValidoArt104"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Responsabilidad administrativa, civil y penal del servidor recaudador incumplidor.", funcionesAsociadas := ["transferenciaAgenteEnPlazoArt29"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Cobro de tasas de aterrizaje a aeronaves civiles aerocomerciales.", funcionesAsociadas := ["sujetoATasaOCanonArt33_36"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Pago por instalaciones y servicios de protección al vuelo.", funcionesAsociadas := ["sujetoATasaOCanonArt33_36"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Pago por servicios de estacionamiento o albergue en aeródromos.", funcionesAsociadas := ["sujetoATasaOCanonArt33_36"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Canon mensual de arrendamiento por uso de infraestructura y espacios DGAC.", funcionesAsociadas := ["sujetoATasaOCanonArt33_36"] }
  , { unidadId := "art-37", categoria := .definicion, resumen := "Clasificación de aeronaves en públicas y privadas según el servicio destinado.", funcionesAsociadas := ["clasificarAeronaveArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Otorgamiento de matrícula ecuatoriana, nacionalidad y cancelación de matrícula anterior.", funcionesAsociadas := ["matriculaConfiereNacionalidadArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Exhibición obligatoria de marcas de nacionalidad y matrícula en aeronaves privadas.", funcionesAsociadas := ["matriculaConfiereNacionalidadArt38"] }
  , { unidadId := "art-40", categoria := .estandar_abierto { unidadId := "art-40", conceptoIndeterminado := "Tecnologías y combustibles más amigables y mitigación de impacto ambiental", motivoAbstencion := "Estándares técnicos ambientales diferidos a regulaciones específicas DGAC y normas internacionales.", autoridadInterprete := "Dirección General de Aviación Civil y Autoridad Ambiental" }, resumen := "Sujeción a normas ambientales atmosféricas y acústicas.", funcionesAsociadas := [] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Autorización previa DGAC para exportación de aeronave con matrícula ecuatoriana.", funcionesAsociadas := ["exportacionAeronavePermitidaArt41"] }
  , { unidadId := "art-42", categoria := .definicion, resumen := "Naturaleza de bienes muebles sujetos a registro de las aeronaves.", funcionesAsociadas := ["actoAeronaveEficazFrenteATercerosArt43_45"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Solemnidad de instrumento público o privado reconocido/autenticado en actos sobre aeronaves.", funcionesAsociadas := ["actoAeronaveEficazFrenteATercerosArt43_45"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Perfeccionamiento y oponibilidad mediante inscripción en el Registro Aeronáutico Nacional.", funcionesAsociadas := ["actoAeronaveEficazFrenteATercerosArt43_45"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Validez e inscripción en RAN de actos otorgados en el extranjero.", funcionesAsociadas := ["actoAeronaveEficazFrenteATercerosArt43_45"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Administración del Registro Aeronáutico Nacional por la DGAC.", funcionesAsociadas := ["actoAeronaveEficazFrenteATercerosArt43_45"] }
  , { unidadId := "art-47", categoria := .definicion, resumen := "Catálogo de actos, títulos, gravámenes y UAS inscribibles en el RAN.", funcionesAsociadas := ["actoAeronaveEficazFrenteATercerosArt43_45"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Requisitos subjetivos de propiedad para inscripción de aeronaves en el RAN.", funcionesAsociadas := ["propietarioHabilitadoInscripcionArt48"] }
  , { unidadId := "art-49", categoria := .regla_derrotable, resumen := "Causales de cancelación de inscripción de aeronave, salvo proceso coactivo en DGAC.", funcionesAsociadas := ["procedeCancelacionMatriculaArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Eficacia de actos extranjeros sobre aeronaves no matriculadas en Ecuador previa autenticación e inscripción.", funcionesAsociadas := ["actoAeronaveEficazFrenteATercerosArt43_45"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Libertad de tránsito de aeronaves privadas sujeta a la Ley y Anexos OACI.", funcionesAsociadas := ["transitoAeronavePermitidoArt51_53"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Límite a propiedad inmueble frente al sobrevuelo e indemnización por daños en superficie.", funcionesAsociadas := ["transitoAeronavePermitidoArt51_53"] }
  , { unidadId := "art-53", categoria := .regla_derrotable, resumen := "Prohibición o restricción excepcional e inmediata del tránsito aéreo sin indemnización.", funcionesAsociadas := ["transitoAeronavePermitidoArt51_53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Obediencia de normas y órdenes de aterrizaje, y prohibición de pilotar o transportar bajo alcohol/sustancias.", funcionesAsociadas := ["pilotoAptoSinAlcoholSustanciasArt54"] }
  , { unidadId := "art-55", categoria := .regla_derrotable, resumen := "Ingreso/salida por aeródromos internacionales habilitados salvo emergencia.", funcionesAsociadas := ["ingresoOSalidaPaisValidoArt55"] }
  , { unidadId := "art-56", categoria := .regla_derrotable, resumen := "Despegue/aterrizaje en aeródromos habilitados salvo autorización especial o emergencia manifiesta.", funcionesAsociadas := ["operacionEnAerodromoValidaArt56_57"] }
  , { unidadId := "art-57", categoria := .regla_derrotable, resumen := "Dispensa expresa para aeronaves en misión no comercial y de sanidad.", funcionesAsociadas := ["operacionEnAerodromoValidaArt56_57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Aviso inmediato de aterrizaje de emergencia y prohibición de desplazamiento sin autorización DGAC.", funcionesAsociadas := ["desplazamientoPostEmergenciaPermitidoArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Obligación de equipos adecuados de comunicación conforme exigencias DGAC.", funcionesAsociadas := ["documentacionABordoCompletaArt69"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Sujeción del tránsito interno a condiciones establecidas por la DGAC.", funcionesAsociadas := ["transitoAeronavePermitidoArt51_53"] }
  , { unidadId := "art-61", categoria := .regla_derrotable, resumen := "Prohibición de arrojar objetos dañinos desde aeronaves salvo peligro grave.", funcionesAsociadas := ["arrojarObjetosPermitidoArt61"] }
  , { unidadId := "art-62", categoria := .regla_derrotable, resumen := "Prohibición de transporte de mercancías peligrosas salvo autorización específica DGAC.", funcionesAsociadas := ["transporteMercanciasPeligrosasPermitidoArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Requisitos y autorizaciones sanitarias para transporte de cadáveres o personas con enfermedades transmisibles.", funcionesAsociadas := ["transporteSanitarioPermitidoArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Prohibición de tomar fotografías de zonas prohibidas, restringidas o peligrosas.", funcionesAsociadas := ["fotografiaAereaPermitidaArt64"] }
  , { unidadId := "art-65", categoria := .regla_derrotable, resumen := "Prohibición de vuelos acrobáticos/peligrosos sobre zonas pobladas o aeródromos salvo autorización DGAC.", funcionesAsociadas := ["vueloAcrobaticoPermitidoArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Evitación de retardos innecesarios sin perjuicio de facultades de inspección y control.", funcionesAsociadas := ["transitoAeronavePermitidoArt51_53"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Publicación de planos, mapas y cartas aeronáuticas por la DGAC.", funcionesAsociadas := ["transitoAeronavePermitidoArt51_53"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Sujeción de aeronaves públicas y militares a reglas de tránsito civil en aerovías y aeródromos públicos.", funcionesAsociadas := ["aeronavePublicaSujetaATransitoCivilArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Ocho documentos obligatorios a bordo y exclusividad DGAC en certificados de aeronavegabilidad.", funcionesAsociadas := ["documentacionABordoCompletaArt69"] }
  , { unidadId := "art-70", categoria := .regla_derrotable, resumen := "Competencia DGAC sobre sistemas de aeronaves no tripuladas salvo FFAA, Policía y SENAE.", funcionesAsociadas := ["competenciaRegulacionUAS_Art70"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Control interinstitucional UAS y prohibición aduanera de nacionalización/liberación sin título DGAC.", funcionesAsociadas := ["nacionalizacionUASPermitidaArt71"] }
  , { unidadId := "art-72", categoria := .definicion, resumen := "Definición de personal técnico aeronáutico (tripulación y personal de tierra).", funcionesAsociadas := ["personalTecnicoHabilitadoArt73"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Exigencia de licencia DGAC y certificado médico aeronáutico acreditado.", funcionesAsociadas := ["personalTecnicoHabilitadoArt73"] }
  , { unidadId := "art-74", categoria := .definicion, resumen := "Integración de la tripulación (comandante, pilotos, navegantes, mecánicos, cabina).", funcionesAsociadas := ["personalTecnicoHabilitadoArt73"] }
  , { unidadId := "art-75", categoria := .definicion, resumen := "Definición de tripulación de vuelo.", funcionesAsociadas := ["personalTecnicoHabilitadoArt73"] }
  , { unidadId := "art-76", categoria := .definicion, resumen := "Definición de tripulantes de cabina.", funcionesAsociadas := ["personalTecnicoHabilitadoArt73"] }
  , { unidadId := "art-77", categoria := .definicion, resumen := "Definición de personal de tierra.", funcionesAsociadas := ["personalTecnicoHabilitadoArt73"] }
  , { unidadId := "art-78", categoria := .estandar_abierto { unidadId := "art-78", conceptoIndeterminado := "Categorías, condiciones psicofísicas, experiencia, exámenes y vigencia de licencias aeronáuticas", motivoAbstencion := "Parámetros técnicos detallados diferidos a la normativa secundaria de la autoridad aeronáutica civil.", autoridadInterprete := "Dirección General de Aviación Civil" }, resumen := "Remisión reglamentaria de requisitos y vigencia de licencias aeronáuticas.", funcionesAsociadas := [] }
  , { unidadId := "art-79", categoria := .estandar_abierto { unidadId := "art-79", conceptoIndeterminado := "Priorización de contratación de personal técnico aeronáutico ecuatoriano", motivoAbstencion := "Mandato de priorización sin cuota porcentual fija en la Ley.", autoridadInterprete := "Dirección General de Aviación Civil y Autoridad del Trabajo" }, resumen := "Priorización de contratación de personal técnico ecuatoriano.", funcionesAsociadas := [] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Ejercicio del mando por el piloto al mando y constancia documental a bordo.", funcionesAsociadas := ["atribucionComandanteValidaArt87_88"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Designación del comandante por el explotador y reglas de sucesión jerárquica.", funcionesAsociadas := ["atribucionComandanteValidaArt87_88"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Obligaciones pre-vuelo, meteorológicas, de estiba, seguridad y emergencia del piloto al mando y tripulación.", funcionesAsociadas := ["atribucionComandanteValidaArt87_88"] }
  , { unidadId := "art-83", categoria := .regla_determinista, resumen := "Potestad disciplinaria y autoridad del comandante a bordo.", funcionesAsociadas := ["autoridadDisciplinariaComandanteActivaArt84_86"] }
  , { unidadId := "art-84", categoria := .regla_determinista, resumen := "Inicio (briefing) y cese (fin desembarque) de autoridad disciplinaria sobre la tripulación.", funcionesAsociadas := ["autoridadDisciplinariaComandanteActivaArt84_86"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Ámbito temporal de autoridad del comandante sobre los pasajeros (ingreso a desembarque total).", funcionesAsociadas := ["autoridadDisciplinariaComandanteActivaArt84_86"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Ámbito temporal de potestad del comandante sobre la aeronave y la carga.", funcionesAsociadas := ["autoridadDisciplinariaComandanteActivaArt84_86"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Atribuciones operativas, registrales, disciplinarias y de ruta del comandante.", funcionesAsociadas := ["atribucionComandanteValidaArt87_88"] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Facultad del comandante para medidas y gastos necesarios de seguridad sin mandato especial.", funcionesAsociadas := ["atribucionComandanteValidaArt87_88"] }
  , { unidadId := "art-89", categoria := .no_operativa, resumen := "Remisión reglamentaria de responsabilidades específicas conforme al Convenio de Chicago.", funcionesAsociadas := [] }
  , { unidadId := "art-90", categoria := .estandar_abierto { unidadId := "art-90", conceptoIndeterminado := "Estándares nacionales e internacionales de seguridad operacional y de aviación para personal DGAC", motivoAbstencion := "Estándares técnicos abiertos sujetos a normativa técnica y OACI.", autoridadInterprete := "Dirección General de Aviación Civil" }, resumen := "Cumplimiento de estándares por personal aeronáutico DGAC.", funcionesAsociadas := [] }
  , { unidadId := "art-91", categoria := .no_operativa, resumen := "Deber institucional de implementar programas y planes de instrucción.", funcionesAsociadas := [] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Sujetos habilitados para servicios aéreos y exigencia de informe favorable del Consejo de Gobierno de Galápagos.", funcionesAsociadas := ["servicioAereoGalapagosValidoArt92"] }
  , { unidadId := "art-93", categoria := .regla_derrotable, resumen := "Sujeción a tratados internacionales y principio de reciprocidad flexible a falta de tratado.", funcionesAsociadas := ["permisoExtranjeroValidoArt93"] }
  , { unidadId := "art-94", categoria := .definicion, resumen := "Definición de explotador de aeronave y presunción iuris tantum sobre el propietario no inscrito.", funcionesAsociadas := ["explotadorEfectivoPresuntoArt94"] }
  , { unidadId := "art-95", categoria := .regla_derrotable, resumen := "Otorgamiento de permisos a personas jurídicas, con excepción de personas naturales bajo compromiso de constitución.", funcionesAsociadas := ["plazoConstitucionPersonaNaturalValidoArt113"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Comunicación y permiso previo obligatorio para agencias o venta de pasajes de aerolíneas sin operación directa.", funcionesAsociadas := ["permisoOperacionRequeridoArt111_112"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Operación conforme a limitaciones de certificado de operación, aeronavegabilidad y manual de vuelo.", funcionesAsociadas := ["permisoOperacionRequeridoArt111_112"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Limitación de uso al fin específico de la matrícula y permiso de operación.", funcionesAsociadas := ["permisoOperacionRequeridoArt111_112"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Autorización previa DGAC para uso distinto al de la categoría de matrícula.", funcionesAsociadas := ["permisoOperacionRequeridoArt111_112"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Dotación obligatoria de equipos de operación y seguridad según normativa secundaria.", funcionesAsociadas := ["permisoOperacionRequeridoArt111_112"] }
  , { unidadId := "art-101", categoria := .regla_derrotable, resumen := "Prohibición de ingreso de pasajeros a cabina de mando salvo autorizados o funcionarios DGAC.", funcionesAsociadas := ["accesoCabinaPermitidoArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Condiciones de seguridad para transporte nacional e internacional de animales.", funcionesAsociadas := ["transporteSanitarioPermitidoArt63"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Obligación de entrega de informes y datos estadísticos de tráfico a la DGAC.", funcionesAsociadas := ["registroTarifasYComisionesValidoArt104"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Registro obligatorio de tarifas aéreas y rango anual de comisiones de agencias de viaje.", funcionesAsociadas := ["registroTarifasYComisionesValidoArt104"] }
  , { unidadId := "art-105", categoria := .definicion, resumen := "Clasificación general de los servicios aéreos.", funcionesAsociadas := ["clasificarAeronaveArt37"] }
  , { unidadId := "art-106", categoria := .definicion, resumen := "Distinción entre servicio de transporte aéreo doméstico e internacional.", funcionesAsociadas := ["tarifaNavegacionUniformeArt151"] }
  , { unidadId := "art-107", categoria := .definicion, resumen := "Distinción entre transporte aéreo regular y no regular.", funcionesAsociadas := ["permisoOperacionRequeridoArt111_112"] }
  , { unidadId := "art-108", categoria := .regla_derrotable, resumen := "Servicios de trabajos aéreos y autorización excepcional de matrícula extranjera.", funcionesAsociadas := ["permisoOperacionRequeridoArt111_112"] }
  , { unidadId := "art-109", categoria := .definicion, resumen := "Definición y enumeración de actividades conexas.", funcionesAsociadas := ["esSectorEstrategicoAeronauticoArt5"] }
  , { unidadId := "art-110", categoria := .definicion, resumen := "Definición de servicios de escala autorizados por la autoridad aeronáutica.", funcionesAsociadas := ["permisoOperacionRequeridoArt111_112"] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "Exigencia de permiso de operación otorgado por el Director General DGAC o delegado.", funcionesAsociadas := ["permisoOperacionRequeridoArt111_112"] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Prohibición de inicio de operaciones sin autorización técnica expedida o validada por la DGAC.", funcionesAsociadas := ["permisoOperacionRequeridoArt111_112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "Constitución societaria o domiciliación y rango de 3 a 6 meses para personas naturales.", funcionesAsociadas := ["plazoMinConstitucionMesesArt113", "plazoMaxConstitucionMesesArt113", "plazoConstitucionPersonaNaturalValidoArt113"] }
  , { unidadId := "art-114", categoria := .estandar_abierto { unidadId := "art-114", conceptoIndeterminado := "Plazo de duración del permiso según conveniencia nacional e interés público", motivoAbstencion := "La duración de permisos se remite a normativa secundaria ponderando conveniencia nacional e interés público.", autoridadInterprete := "Dirección General de Aviación Civil" }, resumen := "Remisión reglamentaria de duración de permisos según interés público.", funcionesAsociadas := [] }
  , { unidadId := "art-115", categoria := .regla_derrotable, resumen := "Intransferibilidad y no negociabilidad del permiso salvo autorización DGAC.", funcionesAsociadas := ["permisoOperacionValidoArt115_120"] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "Prohibición de otorgamiento exclusivo de permisos de operación.", funcionesAsociadas := ["permisoOperacionValidoArt115_120"] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "Sujeción de modificaciones que incrementen derechos a requisitos de otorgamiento.", funcionesAsociadas := ["permisoOperacionValidoArt115_120"] }
  , { unidadId := "art-118", categoria := .regla_determinista, resumen := "Movilización o requisición excepcional por seguridad pública y del Estado con compensación.", funcionesAsociadas := ["transitoAeronavePermitidoArt51_53"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Obligación de mantener seguros vigentes de tripulantes, pasajeros, carga, equipaje y terceros.", funcionesAsociadas := ["permisoOperacionValidoArt115_120"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Prohibición de otorgar un permiso de operación conjunto para dos o más servicios.", funcionesAsociadas := ["permisoOperacionValidoArt115_120"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Obligación de rendir garantía suficiente a favor de la DGAC.", funcionesAsociadas := ["permisoOperacionValidoArt115_120"] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "Obligación de cumplimiento de condiciones del permiso y normativa aeronáutica.", funcionesAsociadas := ["permisoOperacionValidoArt115_120"] }
  , { unidadId := "art-123", categoria := .no_operativa, resumen := "Remisión reglamentaria sobre contenido de permisos de operación.", funcionesAsociadas := [] }
  , { unidadId := "art-124", categoria := .regla_mixta, resumen := "Derechos del pasajero por suspensión/retraso de fuerza mayor y exoneración condicionada a medidas razonables.", funcionesAsociadas := ["exoneradoRetrasoFuerzaMayorArt124", "fronteraArt124MedidasRazonables"] }
  , { unidadId := "art-125", categoria := .regla_determinista, resumen := "Obligación de transporte o reembolso proporcional en interrupción y hospedaje/alimentación solo si imputable.", funcionesAsociadas := ["cubreHospedajeAlimentacionInterrupcionArt125"] }
  , { unidadId := "art-126", categoria := .regla_determinista, resumen := "Reembolso o nuevo boleto por causa imputable al transportador.", funcionesAsociadas := ["reembolsoImputableTransportadorArt126"] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Descuento del 50 % para adultos mayores y personas con discapacidad mediante canales digitales.", funcionesAsociadas := ["descuentoTarifaPreferencialBpsArt127", "tarifaPreferencialCentavosArt127", "accesoDescuentoDigitalValidoArt127"] }
  , { unidadId := "art-128", categoria := .regla_determinista, resumen := "Responsabilidad por pérdida, sustracción o deterioro de equipaje facturado hasta el monto declarado.", funcionesAsociadas := ["indemnizacionEquipajeArt128"] }
  , { unidadId := "art-129", categoria := .regla_determinista, resumen := "Deber de informar cambios de ruta y escalas previstas.", funcionesAsociadas := ["reembolsoImputableTransportadorArt126"] }
  , { unidadId := "art-130", categoria := .definicion, resumen := "Definición legal de aeródromo.", funcionesAsociadas := ["competenciaPlanificacionAeroportuariaArt148"] }
  , { unidadId := "art-131", categoria := .definicion, resumen := "Clasificación de aeródromos en públicos, privados, policiales y militares.", funcionesAsociadas := ["competenciaPlanificacionAeroportuariaArt148"] }
  , { unidadId := "art-132", categoria := .definicion, resumen := "Definición de aeródromos internacionales designados por la DGAC.", funcionesAsociadas := ["ingresoOSalidaPaisValidoArt55"] }
  , { unidadId := "art-133", categoria := .regla_determinista, resumen := "Habilitación obligatoria de aeródromos por DGAC y uso gratuito por aeronaves públicas y DGAC.", funcionesAsociadas := ["usoGratuitoAerodromoArt133"] }
  , { unidadId := "art-134", categoria := .estandar_abierto { unidadId := "art-134", conceptoIndeterminado := "Negativa o revocatoria de autorización de aeródromo por razones de interés público", motivoAbstencion := "La apreciación del interés público para denegar o revocar autorizaciones aeroportuarias requiere motivación discrecional reglada.", autoridadInterprete := "Dirección General de Aviación Civil" }, resumen := "Autorización de construcción y operación de aeródromos y revocatoria por interés público.", funcionesAsociadas := [] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Autorización DGAC requerida para modificar características de aeródromos.", funcionesAsociadas := ["competenciaPlanificacionAeroportuariaArt148"] }
  , { unidadId := "art-136", categoria := .regla_determinista, resumen := "Administración y mantenimiento de aeródromos privados por sus propietarios.", funcionesAsociadas := ["costoSenalPeligroACargoPropietarioArt146"] }
  , { unidadId := "art-137", categoria := .regla_determinista, resumen := "Administración y operación de aeródromos de uso público por la DGAC.", funcionesAsociadas := ["competenciaPlanificacionAeroportuariaArt148"] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Apertura de aeródromo público mediante resolución motivada previa verificación técnica.", funcionesAsociadas := ["competenciaPlanificacionAeroportuariaArt148"] }
  , { unidadId := "art-139", categoria := .regla_derrotable, resumen := "Prohibición de aterrizaje privado en aeródromos militares salvo permiso especial o emergencia.", funcionesAsociadas := ["aterrizajeEnAerodromoMilitarPermitidoArt139"] }
  , { unidadId := "art-140", categoria := .definicion, resumen := "Definición de servidumbres aeronáuticas.", funcionesAsociadas := ["permisoObraZonaProteccionValidoArt142"] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Prohibición de obstáculos en zona de protección y seguridad de aeródromos.", funcionesAsociadas := ["permisoObraZonaProteccionValidoArt142"] }
  , { unidadId := "art-142", categoria := .regla_determinista, resumen := "Prohibición municipal de otorgar permisos de construcción sin autorización previa DGAC.", funcionesAsociadas := ["permisoObraZonaProteccionValidoArt142"] }
  , { unidadId := "art-143", categoria := .regla_derrotable, resumen := "Destrucción de obstáculos con indemnización, excepto obras realizadas en transgresión.", funcionesAsociadas := ["indemnizacionDestruccionObstaculoArt143"] }
  , { unidadId := "art-144", categoria := .definicion, resumen := "Inclusión de líneas eléctricas, torres de radio, radar y telecomunicaciones en servidumbres.", funcionesAsociadas := ["permisoObraZonaProteccionValidoArt142"] }
  , { unidadId := "art-145", categoria := .regla_determinista, resumen := "Facultad de declaratoria de utilidad pública y expropiación por la DGAC.", funcionesAsociadas := ["competenciaPlanificacionAeroportuariaArt148"] }
  , { unidadId := "art-146", categoria := .regla_derrotable, resumen := "Colocación de señales de peligro a cargo de la DGAC, salvo aeródromos particulares a cargo del propietario.", funcionesAsociadas := ["responsableCostoSenalPeligroArt146", "costoSenalPeligroACargoPropietarioArt146"] }
  , { unidadId := "art-147", categoria := .regla_determinista, resumen := "Cancelación o restricción de operaciones civiles por seguridad o emergencia nacional.", funcionesAsociadas := ["transitoAeronavePermitidoArt51_53"] }
  , { unidadId := "art-148", categoria := .regla_determinista, resumen := "Distribución de competencias aeroportuarias entre DGAC y GAD autorizados.", funcionesAsociadas := ["competenciaPlanificacionAeroportuariaArt148"] }
  , { unidadId := "art-149", categoria := .definicion, resumen := "Definición y clasificación de los 8 Servicios de Navegación Aérea.", funcionesAsociadas := ["tarifaNavegacionUniformeArt151"] }
  , { unidadId := "art-150", categoria := .regla_derrotable, resumen := "Atribución estatal DGAC y delegación excepcional de navegación aérea bajo vigilancia.", funcionesAsociadas := ["delegacionExcepcionalValidaArt152"] }
  , { unidadId := "art-151", categoria := .regla_determinista, resumen := "Principio de uniformidad de bases, condiciones y tarifas en servicios de navegación aérea.", funcionesAsociadas := ["tarifaNavegacionUniformeArt151"] }
  , { unidadId := "art-152", categoria := .regla_determinista, resumen := "Delegación excepcional por concurso público, 3 causales, estudios y dictamen de finanzas públicas.", funcionesAsociadas := ["delegacionExcepcionalValidaArt152"] }
  , { unidadId := "art-153", categoria := .regla_determinista, resumen := "Renegociación contractual con dictamen fiscal, equilibrio y límite máximo del doble del plazo inicial.", funcionesAsociadas := ["factorMaximoAmpliacionPlazoArt153", "renegociacionPlazoValidaArt153"] }
  , { unidadId := "art-154", categoria := .regla_determinista, resumen := "Ejercicio concurrente de gestión aeroportuaria por distintos niveles de gobierno.", funcionesAsociadas := ["competenciaPlanificacionAeroportuariaArt148"] }
  , { unidadId := "art-155", categoria := .regla_determinista, resumen := "Facultad ejecutiva para constituir empresas públicas aeronáuticas y aeroportuarias.", funcionesAsociadas := ["delegacionExcepcionalValidaArt152"] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Actuaciones previas de investigación e inspección antes del procedimiento sancionador.", funcionesAsociadas := ["sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-157", categoria := .regla_determinista, resumen := "Competencia sancionadora del Director General DGAC o delegado y clasificación tripartita.", funcionesAsociadas := ["sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-158", categoria := .regla_determinista, resumen := "Medidas correctivas y restitución al estado anterior en resoluciones sancionadoras.", funcionesAsociadas := ["sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-159", categoria := .no_operativa, resumen := "Remisión al Reglamento General y COA para competencias sancionadoras internas.", funcionesAsociadas := [] }
  , { unidadId := "art-160", categoria := .definicion, resumen := "Definición de infracción aeronáutica y catálogo de sanciones (multa o suspensión).", funcionesAsociadas := ["sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-161", categoria := .regla_determinista, resumen := "Veinte infracciones leves de explotadores/proveedores sancionadas con 3 a 6 SBU.", funcionesAsociadas := ["rangoMultaSBUArt161_174", "sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-162", categoria := .regla_determinista, resumen := "Cincuenta y cuatro infracciones graves de explotadores sancionadas con 11 a 20 SBU o suspensión hasta 3 meses.", funcionesAsociadas := ["rangoMultaSBUArt161_174", "rangoSuspensionMesesArt161_172", "sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-163", categoria := .regla_determinista, resumen := "Veintisiete infracciones muy graves de explotadores sancionadas con 21 a 30 SBU o suspensión de 3 a 6 meses.", funcionesAsociadas := ["rangoMultaSBUArt161_174", "rangoSuspensionMesesArt161_172", "sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-164", categoria := .regla_determinista, resumen := "Infracciones leves del comandante sancionadas con 1 a 5 SBU.", funcionesAsociadas := ["rangoMultaSBUArt161_174", "sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Dieciséis infracciones graves del comandante sancionadas con 6 a 20 SBU o suspensión hasta 6 meses.", funcionesAsociadas := ["rangoMultaSBUArt161_174", "rangoSuspensionMesesArt161_172", "sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Diez infracciones muy graves del comandante sancionadas con suspensión de licencia de 6 a 12 meses.", funcionesAsociadas := ["rangoSuspensionMesesArt161_172", "sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-167", categoria := .regla_determinista, resumen := "Cinco infracciones leves de miembros de tripulación sancionadas con 1 a 5 SBU.", funcionesAsociadas := ["rangoMultaSBUArt161_174", "sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Cuatro infracciones graves de miembros de tripulación sancionadas con 6 a 22 SBU o suspensión hasta 6 meses.", funcionesAsociadas := ["rangoMultaSBUArt161_174", "rangoSuspensionMesesArt161_172", "sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-169", categoria := .regla_determinista, resumen := "Dos infracciones muy graves de miembros de tripulación sancionadas con suspensión de 6 a 12 meses.", funcionesAsociadas := ["rangoSuspensionMesesArt161_172", "sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-170", categoria := .regla_determinista, resumen := "Cinco infracciones leves del personal técnico de tierra sancionadas con 2 a 6 SBU.", funcionesAsociadas := ["rangoMultaSBUArt161_174", "sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-171", categoria := .regla_determinista, resumen := "Doce infracciones graves del personal técnico de tierra sancionadas con 4 a 11 SBU o suspensión hasta 6 meses.", funcionesAsociadas := ["rangoMultaSBUArt161_174", "rangoSuspensionMesesArt161_172", "sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-172", categoria := .regla_determinista, resumen := "Nueve infracciones muy graves del personal técnico de tierra sancionadas con suspensión de 6 a 12 meses.", funcionesAsociadas := ["rangoSuspensionMesesArt161_172", "sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-173", categoria := .regla_determinista, resumen := "Infracciones contra seguridad de la aviación civil sancionadas con 4 a 11 SBU.", funcionesAsociadas := ["rangoMultaSBUArt161_174", "sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-174", categoria := .regla_determinista, resumen := "Infracciones de prestadores de servicios de atención en tierra sancionadas con 4 a 11 SBU.", funcionesAsociadas := ["rangoMultaSBUArt161_174", "sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-175", categoria := .regla_determinista, resumen := "Inspección obligatoria de pasajeros y equipaje; negativa impide embarque.", funcionesAsociadas := ["accesoPreembarquePermitidoArt175"] }
  , { unidadId := "art-176", categoria := .regla_determinista, resumen := "Concurrencia de sanciones económicas sin perjuicio de acción civil o penal.", funcionesAsociadas := ["sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Competencia para medidas cautelares provisionales de seguridad conforme COA.", funcionesAsociadas := ["medidaProvisionalVigenteArt183"] }
  , { unidadId := "art-178", categoria := .regla_determinista, resumen := "Prescripción de la potestad sancionadora: 1 año leves, 3 años graves y 5 años muy graves.", funcionesAsociadas := ["prescripcionLeveAniosArt178", "prescripcionGraveAniosArt178", "prescripcionMuyGraveAniosArt178", "plazoPrescripcionSancionadorArt178", "potestadSancionadoraPrescritaArt178"] }
  , { unidadId := "art-179", categoria := .regla_determinista, resumen := "Caducidad del procedimiento administrativo sancionador al año sin expedición y notificación de resolución.", funcionesAsociadas := ["plazoCaducidadProcedimientoAniosArt179", "procedimientoSancionadorCaducadoArt179"] }
  , { unidadId := "art-180", categoria := .regla_determinista, resumen := "Reincidencia dentro de 1 año: máximo de sanción o suspensión definitiva en muy graves.", funcionesAsociadas := ["ventanaReincidenciaAniosArt180", "esReincidenteArt180", "sancionConReincidenciaArt180"] }
  , { unidadId := "art-181", categoria := .estandar_abierto { unidadId := "art-181", conceptoIndeterminado := "Principio de proporcionalidad conforme a atenuantes y agravantes existentes", motivoAbstencion := "Ponderación cualitativa de atenuantes y agravantes dentro de los mínimos y máximos legales.", autoridadInterprete := "Director General de Aviación Civil o autoridad sancionadora delegada" }, resumen := "Aplicación del principio de proporcionalidad en la graduación sancionadora.", funcionesAsociadas := ["fronteraArt181Proporcionalidad"] }
  , { unidadId := "art-182", categoria := .regla_determinista, resumen := "Acumulación de procedimientos administrativos según su gravedad.", funcionesAsociadas := ["sancionDentroDeEscalaArt160_174"] }
  , { unidadId := "art-183", categoria := .regla_determinista, resumen := "Medidas provisionales en flagrancia sujetas a ratificación en acto de inicio dentro del término de 10 días.", funcionesAsociadas := ["terminoRatificacionMedidaProvisionalArt183", "medidaProvisionalVigenteArt183"] }
  , { unidadId := "art-184", categoria := .regla_determinista, resumen := "Responsabilidad solidaria del explotador con el comandante y personal técnico aeronáutico.", funcionesAsociadas := ["responsabilidadSolidariaExplotadorArt184"] }
  , { unidadId := "art-185", categoria := .regla_determinista, resumen := "Suspensión preventiva excepcional con obligación de iniciar procedimientos en el término de 1 día.", funcionesAsociadas := ["terminoInicioSuspensionPreventivaArt185", "suspensionPreventivaRegularizadaArt185"] }
  , { unidadId := "art-186", categoria := .no_operativa, resumen := "Remisión procedimental al Código Orgánico Administrativo y Reglamento.", funcionesAsociadas := [] }
  , { unidadId := "art-187", categoria := .regla_derrotable, resumen := "Aplicación espacial de la ley ecuatoriana a hechos en aeronaves nacionales y extranjeras.", funcionesAsociadas := ["jurisdiccionEcuatorianaAplicaArt187"] }
  , { unidadId := "art-188", categoria := .regla_determinista, resumen := "Potestad coactiva de la DGAC y requisitos de título de crédito.", funcionesAsociadas := ["causaInteresMaximoYSuspensionArt30"] }
  , { unidadId := "art-189", categoria := .regla_determinista, resumen := "Titularidad y delegación de la potestad coactiva del Director General DGAC.", funcionesAsociadas := ["causaInteresMaximoYSuspensionArt30"] }
  , { unidadId := "art-190", categoria := .regla_determinista, resumen := "Naturaleza, sede e independencia de la Junta Investigadora de Accidentes.", funcionesAsociadas := ["competenteInvestigarJIA_Art191_215"] }
  , { unidadId := "art-191", categoria := .regla_determinista, resumen := "Competencia de la JIA en territorio ecuatoriano y casos extraterritoriales de matrícula nacional.", funcionesAsociadas := ["competenteInvestigarJIA_Art191_215"] }
  , { unidadId := "art-192", categoria := .regla_determinista, resumen := "Misión preventiva, independencia de conclusiones, informe final en 12 meses e informes semestrales.", funcionesAsociadas := ["plazoInformeFinalJIAMesesArt192", "periodicidadInformesAvanceJIAMesesArt192", "publicacionInformeFinalEnPlazoArt192", "informesAvanceSemestralesAlDiaArt192"] }
  , { unidadId := "art-193", categoria := .regla_determinista, resumen := "Objeto exclusivamente preventivo de la investigación y separación de procesos judiciales/administrativos.", funcionesAsociadas := ["admisibleInformeJIAEnProcesoCulpaArt200_208"] }
  , { unidadId := "art-194", categoria := .regla_determinista, resumen := "Integración de JIA (Presidente y al menos 6 investigadores), capacitación e incompatibilidades.", funcionesAsociadas := ["minimoInvestigadoresJIA_Art194", "composicionJIAValidaArt194"] }
  , { unidadId := "art-195", categoria := .regla_determinista, resumen := "Deber de colaboración informativa, operativa y logística de DGAC y entidades estatales con JIA.", funcionesAsociadas := ["competenteInvestigarJIA_Art191_215"] }
  , { unidadId := "art-196", categoria := .regla_determinista, resumen := "Atribuciones investigativas, cooperación internacional y emisión de recomendaciones de la JIA.", funcionesAsociadas := ["competenteInvestigarJIA_Art191_215"] }
  , { unidadId := "art-197", categoria := .regla_determinista, resumen := "Designación, requisitos e incompatibilidades de la o el Presidente de la JIA.", funcionesAsociadas := ["composicionJIAValidaArt194"] }
  , { unidadId := "art-198", categoria := .regla_determinista, resumen := "Funciones principales de la o el Presidente de la JIA.", funcionesAsociadas := ["composicionJIAValidaArt194"] }
  , { unidadId := "art-199", categoria := .regla_determinista, resumen := "Atribuciones de acceso irrestricto a sitio, registradores, muestras y testigos de los investigadores.", funcionesAsociadas := ["remocionRestosPermitidaArt211"] }
  , { unidadId := "art-200", categoria := .regla_determinista, resumen := "Prohibición a funcionarios e investigadores JIA de emitir opiniones sobre culpa o actuar como peritos.", funcionesAsociadas := ["admisibleInformeJIAEnProcesoCulpaArt200_208"] }
  , { unidadId := "art-201", categoria := .regla_determinista, resumen := "Deber inmediato de notificar accidentes, incidentes o restos de aeronaves.", funcionesAsociadas := ["competenteInvestigarJIA_Art191_215"] }
  , { unidadId := "art-202", categoria := .regla_determinista, resumen := "Obligación de autoridades de comunicar de inmediato a JIA y asegurar el sitio.", funcionesAsociadas := ["remocionRestosPermitidaArt211"] }
  , { unidadId := "art-203", categoria := .regla_determinista, resumen := "Deber de notificación inmediata por accidentes o incidentes de aeronaves ecuatorianas en el exterior.", funcionesAsociadas := ["competenteInvestigarJIA_Art191_215"] }
  , { unidadId := "art-204", categoria := .regla_determinista, resumen := "Deber ciudadano y empresarial de declarar y entregar información a la JIA.", funcionesAsociadas := ["competenteInvestigarJIA_Art191_215"] }
  , { unidadId := "art-205", categoria := .regla_determinista, resumen := "Obligación de destinatarios de informar adopción de acciones correctivas a recomendaciones JIA.", funcionesAsociadas := ["competenteInvestigarJIA_Art191_215"] }
  , { unidadId := "art-206", categoria := .regla_determinista, resumen := "Asignación de costos de envío y pruebas técnicas al explotador y gastos logísticos a JIA.", funcionesAsociadas := ["competenteInvestigarJIA_Art191_215"] }
  , { unidadId := "art-207", categoria := .regla_determinista, resumen := "Gestión de asistencia internacional por Presidencia en accidentes de gran magnitud.", funcionesAsociadas := ["competenteInvestigarJIA_Art191_215"] }
  , { unidadId := "art-208", categoria := .regla_determinista, resumen := "Inadmisibilidad probatoria del informe final JIA para atribuir culpa o responsabilidad.", funcionesAsociadas := ["admisibleInformeJIAEnProcesoCulpaArt200_208"] }
  , { unidadId := "art-209", categoria := .no_operativa, resumen := "Remisión a convenios internacionales para accidentes en territorio o aguas extranjeras/internacionales.", funcionesAsociadas := [] }
  , { unidadId := "art-210", categoria := .regla_determinista, resumen := "Competencia JIA en accidentes civiles dentro de áreas militares/policiales/aduaneras o mixtos.", funcionesAsociadas := ["competenteInvestigarJIA_Art191_215"] }
  , { unidadId := "art-211", categoria := .regla_determinista, resumen := "Deber de preservar restos y prohibición de remoción sin autorización del investigador a cargo.", funcionesAsociadas := ["remocionRestosPermitidaArt211"] }
  , { unidadId := "art-212", categoria := .regla_determinista, resumen := "Resguardo y entrega obligatoria de documentación a la JIA.", funcionesAsociadas := ["informacionReservadaJIA_Art213_214"] }
  , { unidadId := "art-213", categoria := .regla_determinista, resumen := "Reserva legal de grabaciones de cabina, declaraciones y registros de investigación JIA.", funcionesAsociadas := ["informacionReservadaJIA_Art213_214"] }
  , { unidadId := "art-214", categoria := .regla_determinista, resumen := "Deber de protección y no divulgación de información reservada por la JIA.", funcionesAsociadas := ["informacionReservadaJIA_Art213_214"] }
  , { unidadId := "art-215", categoria := .regla_determinista, resumen := "Competencia militar, policial o aduanera en accidentes exclusivos de aeronaves de Estado.", funcionesAsociadas := ["competenteInvestigarJIA_Art191_215"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Aprobaciones de telecomunicaciones requeridas para instalaciones DGAC.", funcionesAsociadas := ["competentePESO_Art6"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Deber de explotadores de suministrar información en sistemas avalados por la DGAC.", funcionesAsociadas := ["registroTarifasYComisionesValidoArt104"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Acuerdos de gestión concurrente con GAD facultados sin transferencia de competencia exclusiva.", funcionesAsociadas := ["competenciaPlanificacionAeroportuariaArt148"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista, resumen := "Implementación de sistema interoperable API-PNR conforme estándares OACI/OMA.", funcionesAsociadas := ["transitoAeronavePermitidoArt51_53"] }
  , { unidadId := "disposicion-general-quinta", categoria := .definicion, resumen := "Alcance de normativa secundaria DGAC y su armonización con Anexos OACI.", funcionesAsociadas := ["convalidacionOACIValidaArt10_7"] }
  , { unidadId := "disposicion-reformatoria-unica", categoria := .regla_determinista, resumen := "Reducción anual de 1 punto porcentual desde 2024 sobre el 5 % de combustible internacional, salvo descuento ejecutivo.", funcionesAsociadas := ["anioInicioReduccionCombustibleDR", "tasaBaseCombustibleBpsDR", "reduccionAnualCombustibleBpsDR", "tasaCombustibleAviacionInternacionalBpsDR"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Vigencia de títulos previos y término de 180 días desde el Reglamento para adecuación.", funcionesAsociadas := ["plazoAdecuacionTitulosDT1", "adecuacionTitulosEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_derrotable, resumen := "Ultractividad de normativa de inicio en trámites en curso salvo favorabilidad de esta Ley.", funcionesAsociadas := ["normaAplicableTransitoriaDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Continuidad y validez de contratos de concesión/delegación vigentes.", funcionesAsociadas := ["renegociacionDT6Valida"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Migración y adecuación de registros y bases de datos en plazos de Disposiciones Finales.", funcionesAsociadas := ["reglamentoGeneralEnPlazoDF1", "reglamentoDGACEnPlazoDF2"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Plazo de 6 meses para habilitar facilidades tecnológicas de tarifa preferencial.", funcionesAsociadas := ["plazoTecnologiaPreferencialDT5", "implementacionTecnologicaEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Renegociación de delegaciones vigentes en máximo 5 años sin exceder el doble del plazo inicial.", funcionesAsociadas := ["plazoRenegociacionConcesionesDT6", "renegociacionDT6Valida"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Asunción por DGAC de trámites y expedientes del extinguido Consejo Nacional de Aviación Civil.", funcionesAsociadas := ["normaAplicableTransitoriaDT2"] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa, resumen := "Derogatoria de la Codificación del Código Aeronáutico (2007).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa, resumen := "Derogatoria de la Codificación de la Ley de Aviación Civil (2007).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-tercera", categoria := .no_operativa, resumen := "Derogatoria de la Ley Reformatoria sobre Investigación de Accidentes (2019).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-cuarta", categoria := .no_operativa, resumen := "Derogatoria del párrafo segundo del Art. 1 de la Ley de Defensa Profesional de Tripulantes Aéreos.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-quinta", categoria := .no_operativa, resumen := "Cláusula derogatoria general de normas opuestas de igual o inferior jerarquía.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-primera", categoria := .regla_determinista, resumen := "Término de 180 días para que el Presidente expida el Reglamento General.", funcionesAsociadas := ["plazoReglamentoDF1", "reglamentoGeneralEnPlazoDF1"] }
  , { unidadId := "disposicion-final-segunda", categoria := .regla_determinista, resumen := "Término de 90 días a la DGAC post-Reglamento y vigencia desde publicación en el Registro Oficial.", funcionesAsociadas := ["plazoReglamentosDGAC_DF2", "reglamentoDGACEnPlazoDF2", "leyVigenteDesdeRO_DF2"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_aeronave_civil_siempre_cubierta_en_espacio_ec :
    ∀ (coord : Bool),
      aplicaLeyAviacionArt2 .civil true coord = true ∧
      aplicaLeyAviacionArt2 .estadoMilitar true false = false := by
  intro coord
  exact ⟨rfl, rfl⟩

theorem thm_desaparicion_art22_requiere_45_dias :
    ∀ (p b : Bool) (d : Dias),
      puedeDeclararAeronaveDesaparecidaArt22 p b d = true →
      d.valor ≥ 45 ∧ p = true ∧ b = true := by
  intro p b d h
  unfold puedeDeclararAeronaveDesaparecidaArt22 diasDeclaracionDesaparicionArt22 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.2, h.1.1, h.1.2⟩

theorem thm_descuento_art127_mitad_exacta :
    ∀ (t : CentavosUSD),
      (tarifaPreferencialCentavosArt127 t).valor ≤ t.valor ∧
      2 * (tarifaPreferencialCentavosArt127 t).valor ≥ t.valor := by
  intro t
  unfold tarifaPreferencialCentavosArt127 descuentoTarifaPreferencialBpsArt127 aplicarPuntosBase
  dsimp
  omega

theorem thm_comandante_y_tripulacion_muy_grave_sin_multa :
    ∀ (m : SBU),
      sancionDentroDeEscalaArt160_174 .comandanteAeronave .muyGrave (.multaSBU m) = false ∧
      sancionDentroDeEscalaArt160_174 .miembroTripulacion .muyGrave (.multaSBU m) = false ∧
      sancionDentroDeEscalaArt160_174 .personalTecnicoTierra .muyGrave (.multaSBU m) = false := by
  intro m
  exact ⟨rfl, rfl, rfl⟩

/-- Anomalía normativa (Arts. 170 vs 171): para personal técnico de tierra,
    la multa leve [2, 6] SBU y la grave [4, 11] SBU se superponen en {4, 5, 6} SBU. -/
theorem thm_anomalia_solapamiento_tierra_4_a_6_sbu :
    ∀ (m : SBU),
      4 ≤ m.cantidad → m.cantidad ≤ 6 →
      sancionDentroDeEscalaArt160_174 .personalTecnicoTierra .leve (.multaSBU m) = true ∧
      sancionDentroDeEscalaArt160_174 .personalTecnicoTierra .grave (.multaSBU m) = true := by
  intro m hlo hhi
  simp [sancionDentroDeEscalaArt160_174, rangoMultaSBUArt161_174]
  omega

/-- Anomalía normativa (Arts. 161 vs 162): para explotadores aéreos,
    entre el máximo leve (6 SBU) y el mínimo grave (11 SBU) existe una brecha [7, 10] SBU sin sanción válida. -/
theorem thm_anomalia_brecha_explotador_7_a_10_sbu :
    ∀ (m : SBU) (g : GravedadInfraccion),
      7 ≤ m.cantidad → m.cantidad ≤ 10 →
      sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor g (.multaSBU m) = false := by
  intro m g hlo hhi
  cases g <;> simp [sancionDentroDeEscalaArt160_174, rangoMultaSBUArt161_174] <;> omega

theorem thm_prescripcion_monotona_por_gravedad :
    (plazoPrescripcionSancionadorArt178 .leve).valor < (plazoPrescripcionSancionadorArt178 .grave).valor ∧
    (plazoPrescripcionSancionadorArt178 .grave).valor < (plazoPrescripcionSancionadorArt178 .muyGrave).valor := by
  decide

theorem thm_reincidencia_muy_grave_siempre_suspension_definitiva :
    ∀ (s : SujetoInfractorAeronautico) (prevSusp : Bool),
      sancionConReincidenciaArt180 s .muyGrave true prevSusp = some .suspensionDefinitiva := by
  intro s prevSusp
  rfl

theorem thm_informe_jia_nunca_admisible_para_culpa :
    admisibleInformeJIAEnProcesoCulpaArt200_208 true = false ∧
    admisibleInformeJIAEnProcesoCulpaArt200_208 false = true := by
  exact ⟨rfl, rfl⟩

theorem thm_combustible_internacional_acotado_y_extinguido_desde_2029 :
    ∀ (anio : Nat),
      (tasaCombustibleAviacionInternacionalBpsDR anio false).valor ≤ 500 ∧
      (anio ≥ 2029 → (tasaCombustibleAviacionInternacionalBpsDR anio false).valor = 0) := by
  intro anio
  unfold tasaCombustibleAviacionInternacionalBpsDR anioInicioReduccionCombustibleDR
    tasaBaseCombustibleBpsDR reduccionAnualCombustibleBpsDR
  refine ⟨?_, ?_⟩
  · by_cases hlt : anio < 2024 <;> simp [hlt] <;> omega
  · intro h
    have hge : ¬ (anio < 2024) := by omega
    simp [hge]
    omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2-12 (DGAC 9/10/11 años)
    aplicaLeyAviacionArt2 .civil true false = true ∧
    ejerceSoberaniaEspacioAereoArt4 true = true ∧
    esSectorEstrategicoAeronauticoArt5 .navegacionAerea = true ∧
    rutaFrecuenciaExplotableConPermisoArt5 true true = true ∧
    competentePESO_Art6 .dgac = true ∧
    competenteAprobarTasasAeroportuariasArt8 .gadAutorizado = .gadMunicipalOPrefectura ∧
    prohibirInicioOContinuacionVueloArt10_2d true true true true false = true ∧
    divulgacionDatosSeguridadPermitidaArt10_3i true false = true ∧
    exencionTemporalReglamentoValidaArt10_4a true true true = true ∧
    convalidacionOACIValidaArt10_7 true true true = true ∧
    competentePeligroAviarioArt10_16g false = .enteRectorAmbiente ∧
    elegibleDirectorGeneralArt11 true true ⟨9⟩ false = false ∧
    elegibleDirectorGeneralArt11 true true ⟨10⟩ false = true ∧
    elegibleDirectorGeneralArt11 true true ⟨11⟩ false = true ∧
    delegacionVigilanciaDGACValidaArt12 true true = true ∧
    tieneVotoEnComiteAeronauticoArt14_16 true = false ∧
    -- Art. 17-36 (SAR 44/45/46 días; percepción 0/1/10/11; mora 29/30/31)
    obligadoAsistenciaSAR_Art19_20 false false false = true ∧
    responsableCostosSARPorCulpaArt21 true = true ∧
    puedeDeclararAeronaveDesaparecidaArt22 true true ⟨44⟩ = false ∧
    puedeDeclararAeronaveDesaparecidaArt22 true true ⟨45⟩ = true ∧
    puedeDeclararAeronaveDesaparecidaArt22 true true ⟨46⟩ = true ∧
    fijacionTasaAereaValidaArt24 true true = true ∧
    exentoTasasAeronauticasArt25_26 .estadoConReciprocidadNoComercial false = true ∧
    exentoTasasAeronauticasArt25_26 .estadoConReciprocidadNoComercial true = false ∧
    transferenciaAgenteEnPlazoArt29 ⟨0⟩ = false ∧
    transferenciaAgenteEnPlazoArt29 ⟨1⟩ = true ∧
    transferenciaAgenteEnPlazoArt29 ⟨9⟩ = true ∧
    transferenciaAgenteEnPlazoArt29 ⟨10⟩ = true ∧
    transferenciaAgenteEnPlazoArt29 ⟨11⟩ = false ∧
    causaInteresMaximoYSuspensionArt30 ⟨29⟩ false = false ∧
    causaInteresMaximoYSuspensionArt30 ⟨30⟩ false = true ∧
    causaInteresMaximoYSuspensionArt30 ⟨31⟩ false = true ∧
    sujetoATasaOCanonArt33_36 true = true := by
  decide

example :
    -- Art. 37-113 (constitución 2/3/4/5/6/7 meses)
    clasificarAeronaveArt37 .funcionPublicaEstado = .estadoMilitar ∧
    matriculaConfiereNacionalidadArt38 true true = true ∧
    exportacionAeronavePermitidaArt41 true false = false ∧
    actoAeronaveEficazFrenteATercerosArt43_45 true true = true ∧
    propietarioHabilitadoInscripcionArt48 true false true = true ∧
    procedeCancelacionMatriculaArt49 .pedidoPropietarioOArrendatario true = false ∧
    transitoAeronavePermitidoArt51_53 true false = true ∧
    pilotoAptoSinAlcoholSustanciasArt54 false = true ∧
    ingresoOSalidaPaisValidoArt55 false true = true ∧
    operacionEnAerodromoValidaArt56_57 false false false true = true ∧
    desplazamientoPostEmergenciaPermitidoArt58 true true = true ∧
    arrojarObjetosPermitidoArt61 true true = true ∧
    transporteMercanciasPeligrosasPermitidoArt62 true false = false ∧
    transporteSanitarioPermitidoArt63 true = true ∧
    fotografiaAereaPermitidaArt64 true = false ∧
    vueloAcrobaticoPermitidoArt65 true false = false ∧
    aeronavePublicaSujetaATransitoCivilArt68 true false = true ∧
    documentacionABordoCompletaArt69 true true true true true true true true = true ∧
    competenciaRegulacionUAS_Art70 true = false ∧
    nacionalizacionUASPermitidaArt71 true = true ∧
    personalTecnicoHabilitadoArt73 true true = true ∧
    autoridadDisciplinariaComandanteActivaArt84_86 true true false = true ∧
    atribucionComandanteValidaArt87_88 true true = true ∧
    servicioAereoGalapagosValidoArt92 true true true = true ∧
    permisoExtranjeroValidoArt93 false true = true ∧
    explotadorEfectivoPresuntoArt94 true = true ∧
    accesoCabinaPermitidoArt101 false false true = true ∧
    registroTarifasYComisionesValidoArt104 true true = true ∧
    permisoOperacionRequeridoArt111_112 true true = true ∧
    plazoConstitucionPersonaNaturalValidoArt113 ⟨2⟩ = false ∧
    plazoConstitucionPersonaNaturalValidoArt113 ⟨3⟩ = true ∧
    plazoConstitucionPersonaNaturalValidoArt113 ⟨6⟩ = true ∧
    plazoConstitucionPersonaNaturalValidoArt113 ⟨7⟩ = false ∧
    permisoOperacionValidoArt115_120 true true true true true = true := by
  decide

example :
    -- Art. 124-155 (descuento 50 %, doble plazo 2x)
    exoneradoRetrasoFuerzaMayorArt124 true true true = true ∧
    cubreHospedajeAlimentacionInterrupcionArt125 true = true ∧
    reembolsoImputableTransportadorArt126 true = true ∧
    tarifaPreferencialCentavosArt127 ⟨10000⟩ = ⟨5000⟩ ∧
    accesoDescuentoDigitalValidoArt127 true true true = true ∧
    indemnizacionEquipajeArt128 ⟨50000⟩ true = ⟨50000⟩ ∧
    usoGratuitoAerodromoArt133 true = true ∧
    aterrizajeEnAerodromoMilitarPermitidoArt139 false true = true ∧
    permisoObraZonaProteccionValidoArt142 true = true ∧
    indemnizacionDestruccionObstaculoArt143 true = false ∧
    responsableCostoSenalPeligroArt146 .privado = .gadMunicipalOPrefectura ∧
    costoSenalPeligroACargoPropietarioArt146 true = true ∧
    competenciaPlanificacionAeroportuariaArt148 .dgacDirectoODelegado = .dgac ∧
    tarifaNavegacionUniformeArt151 true = true ∧
    delegacionExcepcionalValidaArt152 true true true true = true ∧
    renegociacionPlazoValidaArt153 ⟨10⟩ ⟨19⟩ true true true = true ∧
    renegociacionPlazoValidaArt153 ⟨10⟩ ⟨20⟩ true true true = true ∧
    renegociacionPlazoValidaArt153 ⟨10⟩ ⟨21⟩ true true true = false := by
  decide

example :
    -- Art. 161-174 (fronteras exactas de TODAS las escalas SBU y meses de suspensión)
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .leve (.multaSBU ⟨2⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .leve (.multaSBU ⟨3⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .leve (.multaSBU ⟨6⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .leve (.multaSBU ⟨7⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .grave (.multaSBU ⟨10⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .grave (.multaSBU ⟨11⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .grave (.multaSBU ⟨20⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .grave (.multaSBU ⟨21⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .grave (.suspensionTemporal ⟨0⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .grave (.suspensionTemporal ⟨1⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .grave (.suspensionTemporal ⟨3⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .grave (.suspensionTemporal ⟨4⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .muyGrave (.multaSBU ⟨20⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .muyGrave (.multaSBU ⟨21⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .muyGrave (.multaSBU ⟨30⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .muyGrave (.multaSBU ⟨31⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .muyGrave (.suspensionTemporal ⟨2⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .muyGrave (.suspensionTemporal ⟨3⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .muyGrave (.suspensionTemporal ⟨6⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .explotadorAereoOProveedor .muyGrave (.suspensionTemporal ⟨7⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .comandanteAeronave .leve (.multaSBU ⟨0⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .comandanteAeronave .leve (.multaSBU ⟨1⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .comandanteAeronave .leve (.multaSBU ⟨5⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .comandanteAeronave .leve (.multaSBU ⟨6⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .comandanteAeronave .grave (.multaSBU ⟨5⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .comandanteAeronave .grave (.multaSBU ⟨6⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .comandanteAeronave .grave (.multaSBU ⟨20⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .comandanteAeronave .grave (.multaSBU ⟨21⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .comandanteAeronave .grave (.suspensionTemporal ⟨1⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .comandanteAeronave .grave (.suspensionTemporal ⟨6⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .comandanteAeronave .grave (.suspensionTemporal ⟨7⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .comandanteAeronave .muyGrave (.suspensionTemporal ⟨5⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .comandanteAeronave .muyGrave (.suspensionTemporal ⟨6⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .comandanteAeronave .muyGrave (.suspensionTemporal ⟨12⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .comandanteAeronave .muyGrave (.suspensionTemporal ⟨13⟩) = false := by
  decide

example :
    -- Art. 167-174 (tripulación, tierra y otras)
    sancionDentroDeEscalaArt160_174 .miembroTripulacion .leve (.multaSBU ⟨1⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .miembroTripulacion .leve (.multaSBU ⟨5⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .miembroTripulacion .leve (.multaSBU ⟨6⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .miembroTripulacion .grave (.multaSBU ⟨5⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .miembroTripulacion .grave (.multaSBU ⟨6⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .miembroTripulacion .grave (.multaSBU ⟨22⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .miembroTripulacion .grave (.multaSBU ⟨23⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .miembroTripulacion .grave (.suspensionTemporal ⟨6⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .miembroTripulacion .grave (.suspensionTemporal ⟨7⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .miembroTripulacion .muyGrave (.suspensionTemporal ⟨5⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .miembroTripulacion .muyGrave (.suspensionTemporal ⟨6⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .miembroTripulacion .muyGrave (.suspensionTemporal ⟨12⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .miembroTripulacion .muyGrave (.suspensionTemporal ⟨13⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .personalTecnicoTierra .leve (.multaSBU ⟨1⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .personalTecnicoTierra .leve (.multaSBU ⟨2⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .personalTecnicoTierra .leve (.multaSBU ⟨6⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .personalTecnicoTierra .leve (.multaSBU ⟨7⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .personalTecnicoTierra .grave (.multaSBU ⟨3⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .personalTecnicoTierra .grave (.multaSBU ⟨4⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .personalTecnicoTierra .grave (.multaSBU ⟨11⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .personalTecnicoTierra .grave (.multaSBU ⟨12⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .personalTecnicoTierra .grave (.suspensionTemporal ⟨6⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .personalTecnicoTierra .grave (.suspensionTemporal ⟨7⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .personalTecnicoTierra .muyGrave (.suspensionTemporal ⟨5⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .personalTecnicoTierra .muyGrave (.suspensionTemporal ⟨6⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .personalTecnicoTierra .muyGrave (.suspensionTemporal ⟨12⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .personalTecnicoTierra .muyGrave (.suspensionTemporal ⟨13⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .seguridadAviacionGeneral .leve (.multaSBU ⟨3⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .seguridadAviacionGeneral .leve (.multaSBU ⟨4⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .seguridadAviacionGeneral .leve (.multaSBU ⟨11⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .seguridadAviacionGeneral .leve (.multaSBU ⟨12⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .atencionEnTierra .leve (.multaSBU ⟨3⟩) = false ∧
    sancionDentroDeEscalaArt160_174 .atencionEnTierra .leve (.multaSBU ⟨4⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .atencionEnTierra .leve (.multaSBU ⟨11⟩) = true ∧
    sancionDentroDeEscalaArt160_174 .atencionEnTierra .leve (.multaSBU ⟨12⟩) = false := by
  decide

example :
    -- Art. 175-215, DR, DT, DF (fronteras exactas de prescripción, caducidad, reincidencia, flagrancia, JIA, combustible, transitorias)
    accesoPreembarquePermitidoArt175 false = false ∧
    potestadSancionadoraPrescritaArt178 .leve ⟨0⟩ = false ∧
    potestadSancionadoraPrescritaArt178 .leve ⟨1⟩ = true ∧
    potestadSancionadoraPrescritaArt178 .leve ⟨2⟩ = true ∧
    potestadSancionadoraPrescritaArt178 .grave ⟨2⟩ = false ∧
    potestadSancionadoraPrescritaArt178 .grave ⟨3⟩ = true ∧
    potestadSancionadoraPrescritaArt178 .grave ⟨4⟩ = true ∧
    potestadSancionadoraPrescritaArt178 .muyGrave ⟨4⟩ = false ∧
    potestadSancionadoraPrescritaArt178 .muyGrave ⟨5⟩ = true ∧
    potestadSancionadoraPrescritaArt178 .muyGrave ⟨6⟩ = true ∧
    procedimientoSancionadorCaducadoArt179 ⟨0⟩ false = false ∧
    procedimientoSancionadorCaducadoArt179 ⟨1⟩ false = true ∧
    procedimientoSancionadorCaducadoArt179 ⟨2⟩ false = true ∧
    esReincidenteArt180 true ⟨1⟩ = true ∧
    esReincidenteArt180 true ⟨2⟩ = false ∧
    sancionConReincidenciaArt180 .explotadorAereoOProveedor .grave true false = some (.multaSBU ⟨20⟩) ∧
    medidaProvisionalVigenteArt183 ⟨9⟩ true true = true ∧
    medidaProvisionalVigenteArt183 ⟨10⟩ true true = true ∧
    medidaProvisionalVigenteArt183 ⟨11⟩ true true = false ∧
    responsabilidadSolidariaExplotadorArt184 true = true ∧
    suspensionPreventivaRegularizadaArt185 ⟨1⟩ = true ∧
    suspensionPreventivaRegularizadaArt185 ⟨2⟩ = false ∧
    jurisdiccionEcuatorianaAplicaArt187 (.aeronavePrivadaEcSobreExtranjero false) = true ∧
    competenteInvestigarJIA_Art191_215 .exclusivoMilitarPolicialOAduanero = .fuerzasArmadas ∧
    publicacionInformeFinalEnPlazoArt192 ⟨11⟩ = true ∧
    publicacionInformeFinalEnPlazoArt192 ⟨12⟩ = true ∧
    publicacionInformeFinalEnPlazoArt192 ⟨13⟩ = false ∧
    informesAvanceSemestralesAlDiaArt192 ⟨5⟩ false = true ∧
    informesAvanceSemestralesAlDiaArt192 ⟨6⟩ false = true ∧
    informesAvanceSemestralesAlDiaArt192 ⟨7⟩ false = false ∧
    composicionJIAValidaArt194 5 true true = false ∧
    composicionJIAValidaArt194 6 true true = true ∧
    composicionJIAValidaArt194 7 true true = true ∧
    remocionRestosPermitidaArt211 true = true ∧
    informacionReservadaJIA_Art213_214 true = true ∧
    tasaCombustibleAviacionInternacionalBpsDR 2023 false = ⟨0⟩ ∧
    tasaCombustibleAviacionInternacionalBpsDR 2024 false = ⟨500⟩ ∧
    tasaCombustibleAviacionInternacionalBpsDR 2025 false = ⟨400⟩ ∧
    tasaCombustibleAviacionInternacionalBpsDR 2025 true = ⟨500⟩ ∧
    adecuacionTitulosEnPlazoDT1 ⟨179⟩ = true ∧
    adecuacionTitulosEnPlazoDT1 ⟨180⟩ = true ∧
    adecuacionTitulosEnPlazoDT1 ⟨181⟩ = false ∧
    normaAplicableTransitoriaDT2 true = .presenteLeyMasFavorable ∧
    implementacionTecnologicaEnPlazoDT5 ⟨5⟩ = true ∧
    implementacionTecnologicaEnPlazoDT5 ⟨6⟩ = true ∧
    implementacionTecnologicaEnPlazoDT5 ⟨7⟩ = false ∧
    renegociacionDT6Valida ⟨4⟩ ⟨10⟩ ⟨20⟩ true true true = true ∧
    renegociacionDT6Valida ⟨5⟩ ⟨10⟩ ⟨20⟩ true true true = true ∧
    renegociacionDT6Valida ⟨6⟩ ⟨10⟩ ⟨20⟩ true true true = false ∧
    reglamentoGeneralEnPlazoDF1 ⟨179⟩ = true ∧
    reglamentoGeneralEnPlazoDF1 ⟨180⟩ = true ∧
    reglamentoGeneralEnPlazoDF1 ⟨181⟩ = false ∧
    reglamentoDGACEnPlazoDF2 ⟨89⟩ = true ∧
    reglamentoDGACEnPlazoDF2 ⟨90⟩ = true ∧
    reglamentoDGACEnPlazoDF2 ⟨91⟩ = false ∧
    leyVigenteDesdeRO_DF2 true ⟨2026, 10, 2⟩ ⟨2026, 10, 2⟩ = true ∧
    leyVigenteDesdeRO_DF2 true ⟨2026, 10, 1⟩ ⟨2026, 10, 2⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_AviacionCivil
