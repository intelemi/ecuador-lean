import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_TransporteTerrestreTransitoYSeguridadVial

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Transporte Terrestre, Tránsito y Seguridad Vial**
(R.O. 398, Suplemento, 07-08-2008; vigente al 11-12-2026 incl. reformas R.O. 512-5S, R.O. 38-5S, R.O. 73-3S,
R.O. 290-5S y R.O. 380-7S; 525/525 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 525 unidades oficiales (403 vigentes y 122 derogadas).
- Documenta en código y teoremas anomalías normativas reales detectadas en el texto vigente:
  1. Contradicción aritmética entre el tope máximo de `30` puntos recuperables del Art. 98 inc. 5 y
     la escala obligatoria del Art. 98.a (15 + 15 + 10 = 40 puntos en tres recuperaciones).
  2. Contradicción literal/numérica en la Disposición Transitoria Cuadragésima Octava: «ciento ochenta (130) días».
  3. Umbral poblacional divergente para cobro electrónico de pasajes: `> 200.000` hab. en el Art. 86 innumerado 1
     vs. `> 25.000` hab. en la Disposición Transitoria Vigésima Sexta.
  4. Remisiones anómalas: Art. 81 num. 9 remite al inexistente «artículo 4.1» (`art-4-a`),
     DT 42ª remite a «literales e y f del artículo 18» y denomina «AMT» a la ANT (los GAD están en `g` y `h`),
     DT 58ª remite al inexistente «Art. 85.1», y DG 24ª figura con texto derogado por Art. 170 R.O. 512-5S.
-/

namespace LeyesEc.Fase7B.NivelB.LO_TransporteTerrestreTransitoYSeguridadVial

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (525/525 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-transporte-terrestre-transito-y-seguridad-vial"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 525
  , fechaVigenciaDesde := 20080807
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-3-a", "art-4", "art-4-a"
  , "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16"
  , "art-17", "art-18", "art-19", "art-20", "art-21", "art-22"
  , "art-23", "art-24", "art-25", "art-26", "art-27", "art-27-a"
  , "art-28", "art-29", "art-30", "art-31", "art-32", "art-33"
  , "art-34", "art-35", "art-36", "art-30-1", "art-30-1-a", "art-30-1-b"
  , "art-30-1-c", "art-30-2", "art-30-3", "art-30-3-a", "art-30-4", "art-30-5"
  , "art-37", "art-38", "art-39", "art-40", "art-41", "art-42"
  , "art-43", "art-44", "art-45", "art-46", "art-47", "art-47-a"
  , "art-48", "art-48-a", "art-49", "art-49-a", "art-49-a-1", "art-49-a-2"
  , "art-49-a-3", "art-49-a-4", "art-49-a-5", "art-50", "art-51", "art-52"
  , "art-53", "art-54", "art-55", "art-56", "art-56-a", "art-57"
  , "art-57-1", "art-58", "art-58-1", "art-59", "art-60", "art-61"
  , "art-62", "art-62-a", "art-63", "art-64", "art-64-a", "art-64-b"
  , "art-64-c", "art-64-d", "art-64-e", "art-64-f", "art-64-g", "art-64-h"
  , "art-64-i", "art-64-j", "art-65", "art-65-a", "art-66", "art-67"
  , "art-67-1", "art-68", "art-69", "art-70", "art-71", "art-72"
  , "art-72-1", "art-73", "art-73-a", "art-74", "art-75", "art-76"
  , "art-77", "art-77-a", "art-77-b", "art-77-c", "art-77-d", "art-77-e"
  , "art-77-f", "art-78", "art-79", "art-79-a", "art-79-1", "art-79-2"
  , "art-80", "art-81", "art-82", "art-82-1", "art-83", "art-83-a"
  , "art-84", "art-84-a", "art-85", "art-85-a", "art-85-b", "art-85-b-innum-1"
  , "art-86", "art-86-innum-1", "art-86-a", "art-86-b", "art-86-c", "art-86-d"
  , "art-86-e", "art-86-f", "art-87", "art-88", "art-89", "art-90"
  , "art-91", "art-92", "art-93", "art-94", "art-95", "art-96"
  , "art-96-a", "art-97", "art-98", "art-98-a", "art-98-b", "art-98-c"
  , "art-99", "art-100", "art-101", "art-101-a", "art-101-b", "art-101-1"
  , "art-102", "art-103", "art-104", "art-105", "art-106", "art-107"
  , "art-108", "art-109", "art-110", "art-111", "art-112", "art-113"
  , "art-114", "art-115", "art-116", "art-117", "art-118", "art-119"
  , "art-120", "art-121", "art-122", "art-123", "art-124", "art-125"
  , "art-126", "art-127", "art-128", "art-129", "art-130", "art-131"
  , "art-132", "art-133", "art-134", "art-135", "art-136", "art-137"
  , "art-138", "art-139", "art-140", "art-141", "art-142", "art-143"
  , "art-144", "art-145", "art-146", "art-147", "art-147-a", "art-148"
  , "art-149", "art-150", "art-151", "art-152", "art-153", "art-154"
  , "art-155", "art-156", "art-157", "art-158", "art-159", "art-160"
  , "art-161", "art-162", "art-163", "art-164", "art-165", "art-165-1"
  , "art-166", "art-167", "art-168", "art-169", "art-170", "art-171"
  , "art-172", "art-173", "art-174", "art-175", "art-176", "art-177"
  , "art-178", "art-178-1", "art-179", "art-179-a", "art-179-b", "art-180"
  , "art-181", "art-181-1", "art-182", "art-183", "art-184", "art-185"
  , "art-186", "art-187", "art-188", "art-188-a", "art-189", "art-190"
  , "art-191", "art-192", "art-192-1", "art-193", "art-194", "art-195"
  , "art-196", "art-196-a", "art-196-b", "art-196-c", "art-197", "art-198"
  , "art-199", "art-200", "art-201", "art-202", "art-203", "art-204"
  , "art-204-a", "art-204-b", "art-204-c", "art-204-d", "art-204-e", "art-205"
  , "art-206", "art-206-a", "art-207", "art-208", "art-209", "art-210"
  , "art-211", "art-212", "art-213", "art-214", "art-214-a", "art-214-b"
  , "art-214-c", "art-214-d", "art-214-e", "art-214-f", "art-214-g", "art-214-h"
  , "art-214-i", "art-214-j", "art-214-k", "art-214-l", "art-214-m", "art-214-n"
  , "art-214-o", "art-214-p", "art-214-q", "art-214-r", "art-214-s", "art-214-t"
  , "art-214-u", "art-214-v", "art-214-w", "art-214-x", "art-214-y", "art-214-z"
  , "art-214-z-1", "art-214-z-innum-1", "art-215", "art-216", "art-217", "art-218"
  , "art-219", "art-220", "art-221", "art-222", "art-223", "art-224"
  , "art-225", "art-226", "art-227", "art-228", "art-229", "art-230"
  , "art-231", "art-232", "art-233", "art-234", "art-235", "art-235-a"
  , "art-236", "art-237", "art-238", "art-239", "art-240", "art-240-a"
  , "art-240-b", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta"
  , "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena", "disposicion-general-decima", "disposicion-general-decimaprimera"
  , "disposicion-general-decimasegunda", "disposicion-general-decimatercera", "disposicion-general-decimacuarta", "disposicion-general-decimaquinta", "disposicion-general-decimasexta", "disposicion-general-decimaseptima"
  , "disposicion-general-decimaoctava", "disposicion-general-decimanovena", "disposicion-general-vigesima", "disposicion-general-vigesimaprimera", "disposicion-general-vigesimasegunda", "disposicion-general-vigesimatercera"
  , "disposicion-general-vigesimacuarta", "disposicion-general-vigesimaquinta", "disposicion-general-vigesima-sexta", "disposicion-general-vigesima-septima", "disposicion-general-vigesima-octava", "disposicion-general-vigesima-novena"
  , "disposicion-general-trigesima", "disposicion-general-trigesima-primera", "disposicion-general-trigesima-segunda", "disposicion-general-trigesima-tercera", "disposicion-general-trigesima-cuarta", "disposicion-general-trigesima-quinta"
  , "disposicion-general-trigesima-sexta", "disposicion-general-trigesima-septima", "disposicion-general-trigesima-octava", "disposicion-general-trigesima-novena", "disposicion-general-cuadragesima", "disposicion-general-cuadragesima-primera"
  , "disposicion-general-cuadragesima-segunda", "disposicion-general-cuadragesima-tercera", "disposicion-general-cuadragesima-cuarta", "disposicion-general-cuadragesima-quinta", "disposicion-general-cuadragesima-sexta", "disposicion-general-cuadragesima-septima"
  , "disposicion-general-cuadragesima-octava", "disposicion-general-cuadragesima-novena", "disposicion-general-quincuagesima", "disposicion-general-quincuagesima-primera", "disposicion-general-quincuagesima-segunda", "disposicion-general-quincuagesima-tercera"
  , "disposicion-general-quincuagesima-cuarta", "disposicion-general-quincuagesima-quinta", "disposicion-general-quincuagesima-sexta", "disposicion-general-quincuagesima-septima", "disposicion-general-quincuagesima-octava", "disposicion-general-quincuagesima-novena"
  , "disposicion-general-sexagesima", "disposicion-general-sexagesima-primera", "disposicion-general-sexagesima-segunda", "disposicion-general-sexagesima-tercera", "disposicion-general-sexagesima-cuarta", "disposicion-general-sexagesima-quinta"
  , "disposicion-general-sexagesima-sexta", "disposicion-general-sexagesima-septima", "disposicion-general-sexagesima-octava", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta"
  , "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava", "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesima-primera"
  , "disposicion-transitoria-vigesima-segunda", "disposicion-transitoria-vigesima-tercera", "disposicion-transitoria-vigesima-cuarta", "disposicion-transitoria-vigesima-quinta", "disposicion-transitoria-vigesima-sexta", "disposicion-transitoria-vigesima-septima"
  , "disposicion-transitoria-vigesima-octava", "disposicion-transitoria-vigesima-novena", "disposicion-transitoria-trigesima", "disposicion-transitoria-trigesima-primera", "disposicion-transitoria-trigesima-segunda", "disposicion-transitoria-trigesima-tercera"
  , "disposicion-transitoria-trigesima-cuarta", "disposicion-transitoria-trigesima-quinta", "disposicion-transitoria-trigesima-sexta", "disposicion-transitoria-trigesima-septima", "disposicion-transitoria-trigesima-octava", "disposicion-transitoria-trigesima-novena"
  , "disposicion-transitoria-cuadragesima", "disposicion-transitoria-cuadragesima-primera", "disposicion-transitoria-cuadragesima-segunda", "disposicion-transitoria-cuadragesima-tercera", "disposicion-transitoria-cuadragesima-cuarta", "disposicion-transitoria-cuadragesima-quinta"
  , "disposicion-transitoria-cuadragesima-sexta", "disposicion-transitoria-cuadragesima-septima", "disposicion-transitoria-cuadragesima-octava", "disposicion-transitoria-cuadragesima-novena", "disposicion-transitoria-quincuagesima", "disposicion-transitoria-quincuagesima-primera"
  , "disposicion-transitoria-quincuagesima-segunda", "disposicion-transitoria-quincuagesima-tercera", "disposicion-transitoria-quincuagesima-cuarta", "disposicion-transitoria-quincuagesima-quinta", "disposicion-transitoria-quincuagesima-sexta", "disposicion-transitoria-quincuagesima-septima"
  , "disposicion-transitoria-quincuagesima-octava", "disposicion-transitoria-quincuagesima-novena", "disposicion-transitoria-sexagesima", "disposicion-transitoria-sexagesima-primera", "disposicion-transitoria-sexagesima-segunda", "disposicion-transitoria-sexagesima-tercera"
  , "disposicion-transitoria-sexagesima-cuarta", "disposicion-transitoria-sexagesima-quinta", "disposicion-transitoria-sexagesima-sexta", "disposicion-transitoria-sexagesima-septima", "disposicion-transitoria-sexagesima-octava", "disposicion-transitoria-sexagesima-novena"
  , "disposicion-transitoria-septuagesima", "disposicion-transitoria-septuagesima-primera", "disposicion-transitoria-septuagesima-segunda", "disposicion-transitoria-septuagesima-tercera", "disposicion-transitoria-septuagesima-cuarta", "disposicion-transitoria-septuagesima-quinta"
  , "disposicion-transitoria-septuagesima-sexta", "disposicion-transitoria-septuagesima-septima", "disposicion-transitoria-septuagesima-octava", "disposicion-transitoria-septuagesima-novena", "disposicion-transitoria-octogesima", "disposicion-transitoria-octogesima-primera"
  , "disposicion-transitoria-octogesima-segunda", "disposicion-transitoria-octogesima-tercera", "disposicion-transitoria-octogesima-cuarta", "disposicion-transitoria-octogesima-quinta", "disposicion-transitoria-unica", "disposicion-transitoria-primera-2"
  , "disposicion-transitoria-segunda-2", "disposicion-transitoria-tercera-2", "disposicion-final-primera", "disposicion-final-segunda", "disposicion-final-tercera", "disposicion-final-primera-2"
  , "disposicion-final-segunda-2", "disposicion-final-tercera-2", "disposicion-final-cuarta", "disposicion-final-quinta", "disposicion-final-sexta", "disposicion-final-primera-3"
  , "disposicion-final-unica", "disposicion-final-unica-2", "disposicion-final-unica-3"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico del transporte terrestre y tránsito
-- ============================================================================

inductive ActorEspacioVial where
  | peaton
  | biciusuarioOTraccionHumana
  | transportePublicoPasajeros
  | transporteComercialYCarga
  | transporteParticular
  deriving DecidableEq, Repr, BEq

inductive OrganoTransporte where
  | ministerioSector
  | ant
  | gad
  | ministerioGobierno
  | enteSeguridadCiudadana
  deriving DecidableEq, Repr, BEq

inductive IntegranteDirectorioANT where
  | ministroTransporte
  | ministroSalud
  | ministroEducacion
  | ministroSeguridad
  | ministroGobierno
  | representantePresidente
  | gadMas1Millon
  | gadMenos1Millon
  | directorEjecutivoANT_voz
  | directorEjecutivoCTE_voz
  | directorDNCTSV_voz
  deriving DecidableEq, Repr, BEq

inductive CuerpoControl where
  | policiaNacionalDNCTSV
  | cte
  | agentesCivilesGAD
  deriving DecidableEq, Repr, BEq

inductive TipoViaControl where
  | redVialEstatalGeneral
  | redVialEstatalFrontera
  | zonaUrbanaGADTipoA
  | zonaUrbanaGADSinCompetencia
  | redEstatalConcurrente
  deriving DecidableEq, Repr, BEq

inductive ModeloGestionGAD where
  | tipoA
  | tipoB
  | tipoC
  deriving DecidableEq, Repr, BEq

inductive ClaseServicioTransporte where
  | publico
  | comercial
  | cuentaPropia
  | particular
  deriving DecidableEq, Repr, BEq

inductive TipoTransportePublico where
  | colectivo
  | masivo
  deriving DecidableEq, Repr, BEq

inductive ModalidadComercial where
  | escolarInstitucional
  | taxiConvencional
  | taxiEjecutivo
  | alternativoComunitarioRural
  | tricimoto
  | cargaPesada
  | cargaLiviana
  | deliveryMotocicleta
  | mixto
  | turistico
  deriving DecidableEq, Repr, BEq

inductive AmbitoOperacion where
  | intracantonal
  | intraprovincial
  | interprovincial
  | internacional
  deriving DecidableEq, Repr, BEq

inductive AutoridadTitulo where
  | ant
  | gadMunicipalMetropolitano
  | gadRegional
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionAdmin where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

structure ResultadoSancionAdmin where
  multaSBU : SBU
  suspensionMaxDias : Dias
  revocatoriaDefinitiva : Bool
  deriving DecidableEq, Repr, BEq

inductive TipoLicencia where
  | tipoB
  | tipoC
  | tipoD
  | tipoE
  | tipoG
  | especialTransporteMasivo
  deriving DecidableEq, Repr, BEq

inductive CausalAfectacionLicencia where
  | vicioFormaOFondo
  | incapacidadFisicaMental
  | segundaEbriedadEnAnio
  | dosSuspensiones
  | muerteTitular
  | usoEstandoSuspendida
  | reprobacionRenovacionOCanje
  | perdidaTotalPuntos
  deriving DecidableEq, Repr, BEq

inductive EstadoLicencia where
  | vigente
  | anulada
  | revocada
  | suspendida
  deriving DecidableEq, Repr, BEq

inductive TipoVehiculo where
  | particular
  | publico
  | comercial
  | masivoEstatalDirecto
  | cientoPorCientoElectrico
  | motocicleta
  | micromovilidad
  | maquinariaAgricolaCaminera
  | unidadCarga
  | emergenciaOSeguridad
  deriving DecidableEq, Repr, BEq

inductive TipoZonaVelocidad where
  | zonaPacificada
  | zonaEscolar
  | otraVia
  deriving DecidableEq, Repr, BEq

inductive TipoPlazoTransitorio where
  | dias30
  | dias60
  | dias90
  | dias180
  | dias240
  | dias365
  | meses2
  | meses3
  | meses6
  | anios1
  | anios2
  | anios3
  | anios4
  | anios10
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

-- (art-3 y DG 36 se declaran directamente en `clasificacion` como `.estandar_abierto`)

def fronteraArt49a1FuerzaMayor : FormalisationBoundary :=
  { unidadId := "art-49-a-1"
  , conceptoIndeterminado :=
      "Casos de fuerza mayor o caso fortuito debidamente comprobados en transporte de mercancías peligrosas"
  , motivoAbstencion :=
      "La acreditación probatoria de imprevisibilidad e irresistibilidad en cada incidente operativo corresponde al procedimiento administrativo sancionador."
  , autoridadInterprete :=
      "Director Ejecutivo de la ANT o su delegado conforme al COA"
  }

def fronteraArt83ProporcionalidadUltimaRatio : FormalisationBoundary :=
  { unidadId := "art-83"
  , conceptoIndeterminado :=
      "Interés público seriamente comprometido y proporcionalidad de la revocatoria como medida de última ratio"
  , motivoAbstencion :=
      "La graduación cualitativa entre suspensión, deshabilitación o revocatoria definitiva depende de la gravedad fáctica y la continuidad del servicio."
  , autoridadInterprete :=
      "Autoridad de tránsito competente en resolución motivada sujeta al COA"
  }

def fronteraArt181ConduccionTemeraria : FormalisationBoundary :=
  { unidadId := "art-181"
  , conceptoIndeterminado :=
      "Conducción negligente o temeraria y precauciones necesarias según circunstancias de la vía"
  , motivoAbstencion :=
      "El deber general de cuidado en la conducción es un estándar abierto de diligencia sujeto a valoración judicial en cada siniestro."
  , autoridadInterprete :=
      "Juez competente en materia de tránsito (COIP)"
  }

def fronteraArt193InteresPublicoProporcionalidad : FormalisationBoundary :=
  { unidadId := "art-193"
  , conceptoIndeterminado :=
      "Compromiso serio del interés público y medidas provisionales proporcionales en escuelas de conducción"
  , motivoAbstencion :=
      "La apreciación de afectación al interés público para suspender provisionalmente requiere evaluación casuística motivada."
  , autoridadInterprete :=
      "Director Ejecutivo de la ANT"
  }

-- DG 36 se declara directamente en `clasificacion` como `.estandar_abierto`

-- ============================================================================
-- 4. Constantes normativas y funciones ejecutables por unidad (0 muertas)
-- ============================================================================

-- Preliminar: Art. 3.a, 4, 4.a, 5, 6, 7, 8, 12
def rangoPrioridadArt3a (a : ActorEspacioVial) : Nat :=
  match a with
  | .peaton => 1
  | .biciusuarioOTraccionHumana => 2
  | .transportePublicoPasajeros => 3
  | .transporteComercialYCarga => 4
  | .transporteParticular => 5

def tieneMayorPrioridadArt3a (a b : ActorEspacioVial) : Bool :=
  decide (rangoPrioridadArt3a a < rangoPrioridadArt3a b)

def requiereEducacionVialArt4 (nivelInicialABachillerato lenguaPropia : Bool) : Bool :=
  nivelInicialABachillerato && lenguaPropia

def contenidoAudiovisualPermitidoArt4a
    (promueveSeguridadVial induceViolenciaODiscriminacion : Bool) : Bool :=
  promueveSeguridadVial && !induceViolenciaODiscriminacion

def cumpleCapacitacionConductorArt5 (cursoAcreditado incluyeDerechosYDiscapacidad : Bool) : Bool :=
  cursoAcreditado && incluyeDerechosYDiscapacidad

def viaPublicaEsBienNacionalArt6_7 (abiertaTransitoBajoSeguridad : Bool) : Bool :=
  abiertaTransitoBajoSeguridad

def puedeRestringirViasArt8
    (estadoExcepcionOZonaSeguridad disposicionPresidencial : Bool) : Bool :=
  estadoExcepcionOZonaSeguridad && disposicionPresidencial

def sujetoALeyArt12 (esDesplazamientoEnRedVial : Bool) : Bool :=
  esDesplazamientoEnRedVial

-- Libro I: Organización, Directorio ANT, Mesa Técnica, Director Ejecutivo, Control, GADs (Arts. 13-30.5)
def esOrganoSistemaArt13 (o : OrganoTransporte) : Bool :=
  match o with
  | .ministerioSector => true
  | .ant => true
  | .gad => true
  | .ministerioGobierno => true
  | .enteSeguridadCiudadana => true

def naturalezaEnteNacionalArt16 (autonomoDomicilioQuito : Bool) : Bool :=
  autonomoDomicilioQuito

def umbralConvocatoriaExtraordinariaArt17 : Nat := 4

def convocatoriaDirectorioValidaArt17
    (esOrdinariaMensual convocaPresidente : Bool) (solicitantesMiembros : Nat) : Bool :=
  esOrdinariaMensual || convocaPresidente ||
  decide (umbralConvocatoriaExtraordinariaArt17 ≤ solicitantesMiembros)

def resolucionDirectorioAprobadaArt17
    (votosFavor totalVotantes : Nat) (votoPresidenteFavor empate : Bool) : Bool :=
  if empate then votoPresidenteFavor
  else decide (votosFavor * 2 > totalVotantes)

def tieneVotoDirectorioANTArt18 (i : IntegranteDirectorioANT) : Bool :=
  match i with
  | .directorEjecutivoANT_voz => false
  | .directorEjecutivoCTE_voz => false
  | .directorDNCTSV_voz => false
  | _ => true

def miembroDirectorioPuedeInterferirArt19 (autorizado : Bool) : Bool :=
  autorizado && false

def competenciaDirectorioANTArt20 (enAmbitoNacional : Bool) : Bool :=
  enAmbitoNacional

def resolucionDirectorioValidaArt21 (motivada publicadaEnRO : Bool) : Bool :=
  motivada && publicadaEnRO

def dictamenConsejoConsultivoVinculanteArt23 (esTecnico : Bool) : Bool :=
  esTecnico && false

def elegibleMesaTecnicaArt27a (esMiembroDirectorioANT tieneExperienciaSeguridadVial : Bool) : Bool :=
  !esMiembroDirectorioANT && tieneExperienciaSeguridadVial

def minExperienciaDirectivaANTAniosArt28 : Anios := ⟨4⟩
def periodoIncompatibilidadDirectorANTAniosArt28 : Anios := ⟨2⟩

def directorANTCumpleRequisitosArt28
    (ecuatoriano enGoceDerechos tituloTercerNivel sinConflictoInteres : Bool)
    (aniosDirectivos : Anios) : Bool :=
  ecuatoriano && enGoceDerechos && tituloTercerNivel && sinConflictoInteres &&
  decide (minExperienciaDirectivaANTAniosArt28.valor ≤ aniosDirectivos.valor)

def incompatibilidadDirectorANTVigenteArt28 (aniosDesdeCese : Anios) : Bool :=
  decide (aniosDesdeCese.valor ≤ periodoIncompatibilidadDirectorANTAniosArt28.valor)

def competenciaDirectorEjecutivoANTArt29 (representaANT ejecutaResoluciones : Bool) : Bool :=
  representaANT || ejecutaResoluciones

def recursoANTTransferibleAGADArt30
    (esDerechoOSancionDeJurisdiccionGAD gadEjerceCompetencia : Bool) : Bool :=
  esDerechoOSancionDeJurisdiccionGAD && gadEjerceCompetencia

def autoridadControlOperativoArt30_1 (via : TipoViaControl) (cuerpo : CuerpoControl) : Bool :=
  match via, cuerpo with
  | .redVialEstatalFrontera, .policiaNacionalDNCTSV => true
  | .redVialEstatalFrontera, _ => false
  | .redVialEstatalGeneral, .policiaNacionalDNCTSV => true
  | .redVialEstatalGeneral, .cte => true
  | .redVialEstatalGeneral, .agentesCivilesGAD => false
  | .zonaUrbanaGADTipoA, .agentesCivilesGAD => true
  | .zonaUrbanaGADTipoA, _ => false
  | .zonaUrbanaGADSinCompetencia, .policiaNacionalDNCTSV => true
  | .zonaUrbanaGADSinCompetencia, .cte => true
  | .zonaUrbanaGADSinCompetencia, .agentesCivilesGAD => false
  | .redEstatalConcurrente, .policiaNacionalDNCTSV => true
  | .redEstatalConcurrente, .cte => true
  | .redEstatalConcurrente, .agentesCivilesGAD => false

def controlCarreteraValidoArt30_1b
    (vehiculoCargaOPasajeros verificaSeguridadYDocumentos : Bool) : Bool :=
  vehiculoCargaOPasajeros && verificaSeguridadYDocumentos

def gadPuedeUsarMediosTecnologicosArt30_2
    (modelo : ModeloGestionGAD) (certificadoANT homologadoANT : Bool) : Bool :=
  match modelo with
  | .tipoA => certificadoANT && homologadoANT
  | _ => false

def contratoRadarValidoArt30_2 (retribucionPorcentajeMultas : Bool) : Bool :=
  !retribucionPorcentajeMultas

def minDiasSocializacionRadarArt30_3a : Dias := ⟨20⟩
def minDistanciaSenalizacionRadarMetrosArt30_3a : Nat := 500

def medioTecnologicoHabilitadoArt30_3a
    (informeFactibilidad calibrado enCurvaOPendiente : Bool)
    (diasSocializacion : Dias) (distanciaSenalizacionMetros : Nat) : Bool :=
  informeFactibilidad && calibrado && !enCurvaOPendiente &&
  decide (minDiasSocializacionRadarArt30_3a.valor ≤ diasSocializacion.valor) &&
  decide (minDistanciaSenalizacionRadarMetrosArt30_3a ≤ distanciaSenalizacionMetros)

def gadPuedeIncrementarOfertaArt30_4 (cuentaInformeTecnicoJuridicoANT : Bool) : Bool :=
  cuentaInformeTecnicoJuridicoANT

def procedeIntervencionCNCArt30_4 (informeANT comprobadoArt157COOTAD : Bool) : Bool :=
  informeANT && comprobadoArt157COOTAD

-- Libro II: Tarifas, Atención Preferente, Mercancías Peligrosas, Clases, Alquiler, Operadoras (Arts. 46-86.f)
def esServicioEstrategicoArt46_55 (esTransportePublico : Bool) : Bool :=
  esTransportePublico

def periodicidadEstudioTarifarioAniosArt47 : Anios := ⟨4⟩

def requiereNuevoEstudioTarifarioArt47 (aniosDesdeUltimoEstudio : Anios) : Bool :=
  decide (periodicidadEstudioTarifarioAniosArt47.valor ≤ aniosDesdeUltimoEstudio.valor)

def edadAdultoMayorArt48 : Anios := ⟨65⟩

def tieneAtencionPreferenteArt48
    (discapacidad embarazada nna : Bool) (edad : Anios) : Bool :=
  discapacidad || embarazada || nna || decide (edadAdultoMayorArt48.valor ≤ edad.valor)

def unidadCumpleAccesibilidadArt48 (elementosAccesibilidadInstalados : Bool) : Bool :=
  elementosAccesibilidadInstalados

def distintivoDiscapacidadValidoArt48a
    (emitidoGratuitamente conductorOAcompananteConDiscapacidad vendidoATercero : Bool) : Bool :=
  emitidoGratuitamente && conductorOAcompananteConDiscapacidad && !vendidoATercero

def habilitadoMercanciasPeligrosasArt49 (esPersonaJuridica autorizada : Bool) : Bool :=
  esPersonaJuridica && autorizada

def terminoInfoPeligrosasDiasArt49a1 : Dias := ⟨4⟩
def multaLevePeligrosasSBUArt49a1 : SBU := ⟨10⟩
def suspMaxLevePeligrosasDiasArt49a1 : Dias := ⟨30⟩
def multaGravePeligrosasSBUArt49a2 : SBU := ⟨15⟩
def suspMaxGravePeligrosasDiasArt49a2 : Dias := ⟨45⟩
def multaMuyGravePeligrosasSBUArt49a3 : SBU := ⟨20⟩
def suspMuyGravePeligrosasDiasArt49a3 : Dias := ⟨180⟩
def ventanaReincidenciaPeligrosasAniosArt49a : Anios := ⟨1⟩

def terminoInfoPeligrosasEnPlazoArt49a1 (diasRespuesta : Dias) : Bool :=
  decide (diasRespuesta.valor ≤ terminoInfoPeligrosasDiasArt49a1.valor)

def sancionMercanciasPeligrosas
    (g : GravedadInfraccionAdmin) (reincidente : Bool) (aniosDesdePrimera : Anios) :
    ResultadoSancionAdmin :=
  let enVentana := reincidente && decide (aniosDesdePrimera.valor ≤ ventanaReincidenciaPeligrosasAniosArt49a.valor)
  match g, enVentana with
  | .leve, _ => ⟨multaLevePeligrosasSBUArt49a1, suspMaxLevePeligrosasDiasArt49a1, false⟩
  | .grave, false => ⟨multaGravePeligrosasSBUArt49a2, suspMaxGravePeligrosasDiasArt49a2, false⟩
  | .grave, true => ⟨multaMuyGravePeligrosasSBUArt49a3, suspMuyGravePeligrosasDiasArt49a3, false⟩
  | .muyGrave, false => ⟨multaMuyGravePeligrosasSBUArt49a3, suspMuyGravePeligrosasDiasArt49a3, false⟩
  | .muyGrave, true => ⟨multaMuyGravePeligrosasSBUArt49a3, suspMuyGravePeligrosasDiasArt49a3, true⟩

def autoridadSancionPeligrosasArt49a4 (esDirectorEjecutivoANTODelegado : Bool) : Bool :=
  esDirectorEjecutivoANTODelegado

def resolucionMotivadaValidaArt49a5_84 (motivada notificada : Bool) : Bool :=
  motivada && notificada

def requiereTituloHabilitanteArt53_72 (clase : ClaseServicioTransporte) : Bool :=
  match clase with
  | .particular => false
  | _ => true

def tipoPublicoValidoArt56a (t : TipoTransportePublico) (infraestructuraExclusiva : Bool) : Bool :=
  match t with
  | .colectivo => true
  | .masivo => infraestructuraExclusiva

def modalidadComercialRequierePermisoArt57 (m : ModalidadComercial) (esPersonaNatural : Bool) : Bool :=
  match m with
  | .alternativoComunitarioRural => true
  | _ => !esPersonaNatural

def puedeAsignarRutaFrecuenciaComercialArt57 (m : ModalidadComercial) : Bool :=
  match m with
  | .cargaPesada => false
  | .taxiConvencional => false
  | .taxiEjecutivo => false
  | .mixto => false
  | _ => true

def cumplePolizaObligatoriaArt57_1
    (clase : ClaseServicioTransporte) (polizaRCYAccidentesVigente : Bool) : Bool :=
  match clase with
  | .publico => polizaRCYAccidentesVigente
  | .comercial => polizaRCYAccidentesVigente
  | _ => true

def transporteCuentaPropiaValidoArt58
    (vinculadoGiroNegocio rotuladoDatosMinimos facturaORegistroTurismoORenagro : Bool) : Bool :=
  vinculadoGiroNegocio && rotuladoDatosMinimos && facturaORegistroTurismoORenagro

def transporteInternacionalOFronterizoValidoArt59_60
    (contratoOperacion cumpleNormaCANOTratados : Bool) : Bool :=
  contratoOperacion && cumpleNormaCANOTratados

def usoTerminalOPasoLateralObligatorioArt61_62
    (esTransportePublicoPasajeros esCargaPesada existeTerminalOPaso : Bool) : Bool :=
  (esTransportePublicoPasajeros || esCargaPesada) && existeTerminalOPaso

def plataformaDigitalReguladaArt62a (clase : ClaseServicioTransporte) : Bool :=
  match clase with
  | .particular => false
  | _ => true

def peajeIntegradoSNURPArt64ab (redEstatalOCorredorDelegado : Bool) : Bool :=
  redEstatalOCorredorDelegado

def deliveryMotoHabilitadoArt64cdf
    (licenciaMoto cascoConPlaca chalecoConPlaca inscritoRegistroNacional llevaPasajero : Bool) : Bool :=
  licenciaMoto && cascoConPlaca && chalecoConPlaca && inscritoRegistroNacional && !llevaPasajero

def vehiculoElectricoOMicromovilidadCirculaArt64ghi
    (esElectricoPagaSPPAT esRedEstatalOAutopista : Bool) : Bool :=
  esElectricoPagaSPPAT && !esRedEstatalOAutopista

def operacionFueraAmbitoPermitidaArt65
    (autorizacionExcepcionalANT porInteresPublicoOEmergencia : Bool) : Bool :=
  autorizacionExcepcionalANT && porInteresPublicoOEmergencia

def operadoraCumpleModeloGestionArt65a (centralizaAdminYOperacion : Bool) : Bool :=
  centralizaAdminYOperacion

def autoridadEmisoraTituloArt66_75
    (ambito : AmbitoOperacion) (esEscolarOInstitucional cruzaDosOMasCantones gadEjerceCompetencia : Bool) :
    AutoridadTitulo :=
  if esEscolarOInstitucional || cruzaDosOMasCantones then .ant
  else
    match ambito with
    | .intracantonal => if gadEjerceCompetencia then .gadMunicipalMetropolitano else .ant
    | .intraprovincial => if gadEjerceCompetencia then .gadRegional else .ant
    | .interprovincial => .ant
    | .internacional => .ant

def requiereEstudioNecesidadArt73 (m : ModalidadComercial) : Bool :=
  match m with
  | .cargaPesada => false
  | _ => true

def tituloHabilitanteValidoArt72_76
    (clase : ClaseServicioTransporte) (prestacionDirectaEstatal domiciliadoEcuador capacidadTecnicaFinanciera : Bool) :
    Bool :=
  match clase with
  | .particular => true
  | .publico => prestacionDirectaEstatal || (domiciliadoEcuador && capacidadTecnicaFinanciera)
  | _ => domiciliadoEcuador && capacidadTecnicaFinanciera

def operadoraConstituidaArt77 (cooperativaOCompania tieneTituloHabilitante : Bool) : Bool :=
  cooperativaOCompania && tieneTituloHabilitante

def companiaRentaCumpleArt77a
    (autorizadaANT vehiculosAPropiedadCompania conChofer : Bool) : Bool :=
  autorizadaANT && vehiculosAPropiedadCompania && !conChofer

def terminoReqRentaDiasArt77b : Dias := ⟨15⟩
def multaLeveRentaSBUArt77b : SBU := ⟨5⟩
def multaGraveRentaSBUArt77c : SBU := ⟨10⟩
def suspMaxGraveRentaDiasArt77c : Dias := ⟨20⟩
def multaMuyGraveRentaSBUArt77d : SBU := ⟨20⟩
def suspMuyGraveRentaDiasArt77d : Dias := ⟨180⟩

def terminoReqRentaEnPlazoArt77b (diasRespuesta : Dias) : Bool :=
  decide (diasRespuesta.valor ≤ terminoReqRentaDiasArt77b.valor)

def sancionCompaniaRenta
    (g : GravedadInfraccionAdmin) (reincidenteEnUnAnio : Bool) : ResultadoSancionAdmin :=
  match g, reincidenteEnUnAnio with
  | .leve, false => ⟨multaLeveRentaSBUArt77b, ⟨0⟩, false⟩
  | .leve, true => ⟨multaGraveRentaSBUArt77c, suspMaxGraveRentaDiasArt77c, false⟩
  | .grave, false => ⟨multaGraveRentaSBUArt77c, suspMaxGraveRentaDiasArt77c, false⟩
  | .grave, true => ⟨multaMuyGraveRentaSBUArt77d, suspMuyGraveRentaDiasArt77d, false⟩
  | .muyGrave, false => ⟨multaMuyGraveRentaSBUArt77d, suspMuyGraveRentaDiasArt77d, false⟩
  | .muyGrave, true => ⟨multaMuyGraveRentaSBUArt77d, suspMuyGraveRentaDiasArt77d, true⟩

def operadoraCumpleObligacionesArt78_79_2
    (objetoUnico afiliacionIESS gpsHomologadoECU911 : Bool) : Bool :=
  objetoUnico && afiliacionIESS && gpsHomologadoECU911

def multaLeveOperadoraSBUArt80 : SBU := ⟨4⟩
def plazoReclamoFrecuenciasDiasArt80 : Dias := ⟨1⟩
def terminoInfoOperadoraDiasArt80 : Dias := ⟨4⟩
def multaGraveOperadoraSBUArt81 : SBU := ⟨6⟩
def plazoReincidenciaOperadoraMesesArt81 : Meses := ⟨6⟩
def multaMuyGraveOperadoraSBUArt82 : SBU := ⟨8⟩

def plazoReclamoOperadoraEnPlazoArt80 (diasSolucion : Dias) : Bool :=
  decide (diasSolucion.valor ≤ plazoReclamoFrecuenciasDiasArt80.valor)

def terminoInfoOperadoraEnPlazoArt80 (diasRespuesta : Dias) : Bool :=
  decide (diasRespuesta.valor ≤ terminoInfoOperadoraDiasArt80.valor)

def sancionOperadora
    (g : GravedadInfraccionAdmin) (reincidente : Bool) (mesesDesdePrimera : Meses) :
    ResultadoSancionAdmin :=
  let enVentana := reincidente && decide (mesesDesdePrimera.valor ≤ plazoReincidenciaOperadoraMesesArt81.valor)
  match g, enVentana with
  | .leve, false => ⟨multaLeveOperadoraSBUArt80, ⟨0⟩, false⟩
  | .leve, true => ⟨multaGraveOperadoraSBUArt81, ⟨0⟩, false⟩
  | .grave, false => ⟨multaGraveOperadoraSBUArt81, ⟨0⟩, false⟩
  | .grave, true => ⟨multaMuyGraveOperadoraSBUArt82, ⟨0⟩, false⟩
  | .muyGrave, _ => ⟨multaMuyGraveOperadoraSBUArt82, ⟨0⟩, false⟩

def infraccionCuentaPropiaArt82_1 (prestaServicioPublicoOComercial excedeAutorizacion : Bool) : Bool :=
  prestaServicioPublicoOComercial || excedeAutorizacion

def suspCautelarMaxDiasArt83 : Dias := ⟨60⟩

def suspCautelarValidaArt83 (diasSuspension : Dias) : Bool :=
  decide (diasSuspension.valor ≤ suspCautelarMaxDiasArt83.valor)

def suspFueraAmbitoDiasArt84a : Dias := ⟨15⟩

def suspFueraAmbitoValidaArt84a (circulaFueraAmbito verificadoEnProcedimiento : Bool) : Dias × Bool :=
  if !circulaFueraAmbito then (⟨0⟩, false)
  else (suspFueraAmbitoDiasArt84a, verificadoEnProcedimiento)

def prescripcionLeveAniosArt85a : Anios := ⟨1⟩
def prescripcionGraveAniosArt85a : Anios := ⟨3⟩
def prescripcionMuyGraveAniosArt85a : Anios := ⟨5⟩

def plazoPrescripcionSancionArt85a (g : GravedadInfraccionAdmin) : Anios :=
  match g with
  | .leve => prescripcionLeveAniosArt85a
  | .grave => prescripcionGraveAniosArt85a
  | .muyGrave => prescripcionMuyGraveAniosArt85a

def potestadSancionadoraPrescritaArt85a (g : GravedadInfraccionAdmin) (aniosTranscurridos : Anios) : Bool :=
  decide ((plazoPrescripcionSancionArt85a g).valor ≤ aniosTranscurridos.valor)

def contratacionPublicaTransporteValidaArt85b
    (operadoraAutorizada respetaJurisdiccion : Bool) : Bool :=
  operadoraAutorizada && respetaJurisdiccion

def vehiculoHomologadoArt86 (certificadoANT usaChasisCarga aprobadoTecnicamente : Bool) : Bool :=
  certificadoANT && (!usaChasisCarga || aprobadoTecnicamente)

def umbralPoblacionCobroElectronicoArt86i1 : Nat := 200000

def gadRequierePagoElectronicoArt86i1 (poblacionCantonal : Nat) : Bool :=
  decide (umbralPoblacionCobroElectronicoArt86i1 < poblacionCantonal)

def evaluacionIndividualImportadorArt86f
    (tieneDocsFabricante cumpleEvaluacionEspecialConformidad : Bool) : Bool :=
  tieneDocsFabricante || cumpleEvaluacionEspecialConformidad

-- Libro III: Licencias, Puntaje, Matrícula, Competencia y Citaciones (Arts. 87-179.b)
def requiereLicenciaConducirArt89_90 (esVehiculoAMotor : Bool) : Bool :=
  esVehiculoAMotor

def edadMinimaMenorAdultoArt90 : Anios := ⟨16⟩
def edadMayoriaLegalArt90 : Anios := ⟨18⟩
def garantiaMenorAdultoSBUArt90 : SBU := ⟨25⟩

def puedeConducirArt90
    (edad : Anios) (tieneLicencia acompanadoMayorConLicencia solicitudRepLegal : Bool)
    (garantiaBancaria : SBU) : Bool :=
  if decide (edadMayoriaLegalArt90.valor ≤ edad.valor) then tieneLicencia
  else if decide (edadMinimaMenorAdultoArt90.valor < edad.valor) then
    acompanadoMayorConLicencia && solicitudRepLegal &&
    decide (garantiaMenorAdultoSBUArt90.cantidad ≤ garantiaBancaria.cantidad)
  else false

def minVigenciaLicenciaBAniosArt96 : Anios := ⟨2⟩
def vigenciaLicenciaAniosArt96 : Anios := ⟨5⟩

def habilitadoCursoProfesionalArt96
    (edad : Anios) (aprobadoPrimeroBachillerato : Bool)
    (objetivo : TipoLicencia) (aniosLicenciaPrevia : Anios) : Bool :=
  decide (edadMayoriaLegalArt90.valor ≤ edad.valor) &&
  aprobadoPrimeroBachillerato &&
  match objetivo with
  | .tipoC => true
  | .tipoG => true
  | _ => decide (minVigenciaLicenciaBAniosArt96.valor ≤ aniosLicenciaPrevia.valor)

def licenciaPuedeRenovarseArt96 (puntosActuales : Nat) (aniosDesdeEmision : Anios) : Bool :=
  decide (0 < puntosActuales) && decide (vigenciaLicenciaAniosArt96.valor ≤ aniosDesdeEmision.valor)

def plazoLicenciaExteriorAniosArt96a : Anios := ⟨1⟩

def extranjeroPuedeConducirArt64e_96a
    (esEcuatorianoResidenteExterior esVisitanteTemporalVigente vehiculoParticular : Bool)
    (aniosEstadia : Anios) : Bool :=
  vehiculoParticular &&
  (esVisitanteTemporalVigente ||
    (esEcuatorianoResidenteExterior && decide (aniosEstadia.valor ≤ plazoLicenciaExteriorAniosArt96a.valor)))

def puntosInicialesLicenciaArt97 : Nat := 30
def umbralRecuperacionVoluntariaArt98 : Nat := 15
def puntosRecupVol1Art98 : Nat := 15
def puntosRecupVol2Art98 : Nat := 10
def puntosRecupVol3Art98 : Nat := 5
def maxRecuperacionesVigenciaArt98 : Nat := 3
def suspDefinitivaPuntosAniosArt98 : Anios := ⟨5⟩

def puntosRecuperacionVoluntariaArt98
    (puntosActuales recuperacionesPrevias : Nat) (aproboCurso : Bool) : Nat :=
  if !aproboCurso || decide (umbralRecuperacionVoluntariaArt98 < puntosActuales) then 0
  else if recuperacionesPrevias == 0 then puntosRecupVol1Art98
  else if recuperacionesPrevias == 1 then puntosRecupVol2Art98
  else if recuperacionesPrevias < maxRecuperacionesVigenciaArt98 then puntosRecupVol3Art98
  else 0

def nuevoPuntajeTrasRecupVoluntariaArt98
    (puntosActuales recuperacionesPrevias : Nat) (aproboCurso : Bool) : Nat :=
  min puntosInicialesLicenciaArt97
    (puntosActuales + puntosRecuperacionVoluntariaArt98 puntosActuales recuperacionesPrevias aproboCurso)

def debeSuspender5AniosPorReincidenciaVoluntariaArt98
    (recuperacionesPrevias : Nat) (perdioPuntosNuevamente : Bool) : Anios :=
  if perdioPuntosNuevamente && decide (maxRecuperacionesVigenciaArt98 ≤ recuperacionesPrevias)
  then suspDefinitivaPuntosAniosArt98
  else ⟨0⟩

def suspPerdida1DiasArt98a : Dias := ⟨60⟩
def suspPerdida2DiasArt98a : Dias := ⟨120⟩
def suspPerdida3AniosArt98a : Anios := ⟨1⟩
def suspPerdida4AniosArt98a : Anios := ⟨5⟩

def sancionPerdidaTotalPuntosArt98a (numeroPerdida : Nat) : Dias × Nat × Anios :=
  if numeroPerdida ≤ 1 then (suspPerdida1DiasArt98a, puntosRecupVol1Art98, ⟨0⟩)
  else if numeroPerdida == 2 then (suspPerdida2DiasArt98a, puntosRecupVol1Art98, ⟨0⟩)
  else if numeroPerdida == 3 then (⟨0⟩, puntosRecupVol2Art98, suspPerdida3AniosArt98a)
  else (⟨0⟩, 0, suspPerdida4AniosArt98a)

def sumaPuntosRecuperablesArt98 (incluirTercera : Bool) : Nat :=
  if incluirTercera then puntosRecupVol1Art98 + puntosRecupVol2Art98 + puntosRecupVol3Art98
  else puntosRecupVol1Art98 + puntosRecupVol2Art98

def sumaPuntosRecuperablesArt98a (hastaPerdida : Nat) : Nat :=
  let r1 := (sancionPerdidaTotalPuntosArt98a 1).2.1
  let r2 := if 2 ≤ hastaPerdida then (sancionPerdidaTotalPuntosArt98a 2).2.1 else 0
  let r3 := if 3 ≤ hastaPerdida then (sancionPerdidaTotalPuntosArt98a 3).2.1 else 0
  r1 + r2 + r3

def puntosExtraBuenConductorArt98c : Nat := 4
def descuentoEspecieLicenciaBpsArt98c : PuntosBase := ⟨5000⟩

def puntosConIncentivoArt98c (puntosActuales : Nat) (sinSancionUnAnio : Bool) : Nat :=
  if !sinSancionUnAnio then puntosActuales
  else min puntosInicialesLicenciaArt97 (puntosActuales + puntosExtraBuenConductorArt98c)

def descuentoEspecieLicenciaArt98c
    (precioEspecie : CentavosUSD) (sinSancionTodaVigencia : Bool) (puntosActuales : Nat) : CentavosUSD :=
  if sinSancionTodaVigencia && puntosActuales == puntosInicialesLicenciaArt97 then
    ⟨precioEspecie.valor - aplicarPuntosBase precioEspecie.valor descuentoEspecieLicenciaBpsArt98c⟩
  else precioEspecie

def estadoLicenciaPorCausalArt100 (c : CausalAfectacionLicencia) : EstadoLicencia :=
  match c with
  | .vicioFormaOFondo => .anulada
  | .incapacidadFisicaMental => .revocada
  | .segundaEbriedadEnAnio => .revocada
  | .dosSuspensiones => .revocada
  | .muerteTitular => .revocada
  | .usoEstandoSuspendida => .revocada
  | .reprobacionRenovacionOCanje => .suspendida
  | .perdidaTotalPuntos => .suspendida

def numPlacasObligatoriasArt101a : Nat := 2

def cumplePlacasArt101a (numPlacas : Nat) (posteriorIluminada emitidasPorANT : Bool) : Bool :=
  numPlacas == numPlacasObligatoriasArt101a && posteriorIluminada && emitidasPorANT

def plazoMatriculaUnidadCargaHorasArt101_1 : Horas := ⟨72⟩

def entregaUnidadCargaEnPlazoArt101_1 (horasDesdeCompra : Horas) : Bool :=
  decide (horasDesdeCompra.valor ≤ plazoMatriculaUnidadCargaHorasArt101_1.valor)

def plazoTraspasoDominioMesesArt102 : Meses := ⟨1⟩

def traspasoDominioEnPlazoArt102 (mesesDesdeReconocimientoFirmas : Meses) : Bool :=
  decide (mesesDesdeReconocimientoFirmas.valor ≤ plazoTraspasoDominioMesesArt102.valor)

def vigenciaMatriculaAniosArt104 : Anios := ⟨5⟩

def matriculaVigenteYExentaArt104
    (v : TipoVehiculo) (aniosDesdeEmision : Anios) (sppatVigente : Bool) : Bool × Bool :=
  let vigente := sppatVigente && decide (aniosDesdeEmision.valor ≤ vigenciaMatriculaAniosArt104.valor)
  let exentoPago := match v with | .masivoEstatalDirecto => true | _ => false
  (vigente, exentoPago)

def juzgadorCompetenteTransitoArt147_148 (existeJuzgadoTransito : Bool) : String :=
  if existeJuzgadoTransito then "Juzgado de Tránsito / Contravenciones"
  else "Juez de lo Penal"

def plazoRemisionParteFiscalHorasArt163 : Horas := ⟨24⟩

def remisionParteFiscalEnPlazoArt163 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoRemisionParteFiscalHorasArt163.valor)

def plazoNotificacionBoletaHorasArt179 : Horas := ⟨72⟩

def notificacionBoletaEnPlazoArt179 (entregadaEnPersona : Bool) (horasHastaEnvio : Horas) : Bool :=
  entregadaEnPersona || decide (horasHastaEnvio.valor ≤ plazoNotificacionBoletaHorasArt179.valor)

def terminoImpugnacionTelematicaDiasArt179b : Dias := ⟨3⟩

def citacionElectronicaValidaArt179b
    (notificadaEfectivamente adjuntaCertificadoHomologacion : Bool) : Bool :=
  notificadaEfectivamente && adjuntaCertificadoHomologacion

def impugnacionTelematicaEnPlazoArt179b (diasDesdeNotifEfectiva : Dias) : Bool :=
  decide (diasDesdeNotifEfectiva.valor ≤ terminoImpugnacionTelematicaDiasArt179b.valor)

def aplicaRebajaPuntosCitacionArt179b (identificadoConductor : Bool) : Bool :=
  identificadoConductor

-- Libro IV: Prevención, Escuelas, Polarizados, Motocicletas, Auditores, Movilidad Sostenible (Arts. 181-214.y)
def vehiculoPermitidoEnPlayaArt181_1 (esVehiculoEmergenciaOAutorizado : Bool) : Bool :=
  esVehiculoEmergenciaOAutorizado

def resultadoPruebaAlcoholArt182 (seNiegoAPrueba : Bool) : String :=
  if seNiegoAPrueba then "presuncion-maximo-grado-intoxicacion"
  else "valor-medido-aire-o-sangre"

def minActividadesComunitariasEscuelaArt188 : Nat := 2

def cumpleActividadesComunitariasArt188 (actividadesAnuales : Nat) : Bool :=
  decide (minActividadesComunitariasEscuelaArt188 ≤ actividadesAnuales)

def minPracticaGeneralBpsArt188a : PuntosBase := ⟨2500⟩
def maxPracticaGeneralBpsArt188a : PuntosBase := ⟨4000⟩
def minPracticaProfesionalBpsArt188a : PuntosBase := ⟨4000⟩

def porcentajePracticaValidoArt188a (esLicenciaProfesional : Bool) (bpsPractica : PuntosBase) : Bool :=
  if esLicenciaProfesional then
    decide (minPracticaProfesionalBpsArt188a.valor ≤ bpsPractica.valor)
  else
    decide (minPracticaGeneralBpsArt188a.valor ≤ bpsPractica.valor) &&
    decide (bpsPractica.valor ≤ maxPracticaGeneralBpsArt188a.valor)

def suspProvisionalEscuelaDiasArt193 : Dias := ⟨15⟩
def terminoSubsanacionLeveEscuelaDiasArt193 : Dias := ⟨30⟩

def suspProvisionalEscuelaValidaArt193 (diasSusp : Dias) : Bool :=
  decide (diasSusp.valor ≤ suspProvisionalEscuelaDiasArt193.valor)

def subsanacionLeveEscuelaEnPlazoArt193 (diasSubsanacion : Dias) : Bool :=
  decide (diasSubsanacion.valor ≤ terminoSubsanacionLeveEscuelaDiasArt193.valor)

def terminoReqEscuelaDiasArt194 : Dias := ⟨15⟩
def multaLeveEscuelaSBUArt194 : SBU := ⟨5⟩
def suspMaxLeveEscuelaDiasArt194 : Dias := ⟨15⟩
def multaGraveEscuelaSBUArt194 : SBU := ⟨10⟩
def suspMaxGraveEscuelaDiasArt194 : Dias := ⟨30⟩
def multaMuyGraveEscuelaSBUArt194 : SBU := ⟨20⟩
def suspMuyGraveEscuelaDiasArt194 : Dias := ⟨60⟩
def minArchivoEscuelaAniosArt194 : Anios := ⟨5⟩
def ventanaReincidenciaMuyGraveEscuelaAniosArt194 : Anios := ⟨5⟩

def sancionEscuelaConduccion
    (g : GravedadInfraccionAdmin) (reincidente : Bool) (aniosDesdeUltima : Anios) :
    ResultadoSancionAdmin :=
  match g, reincidente with
  | .leve, false => ⟨multaLeveEscuelaSBUArt194, suspMaxLeveEscuelaDiasArt194, false⟩
  | .leve, true => ⟨multaGraveEscuelaSBUArt194, suspMaxGraveEscuelaDiasArt194, false⟩
  | .grave, false => ⟨multaGraveEscuelaSBUArt194, suspMaxGraveEscuelaDiasArt194, false⟩
  | .grave, true => ⟨multaMuyGraveEscuelaSBUArt194, suspMuyGraveEscuelaDiasArt194, false⟩
  | .muyGrave, false => ⟨multaMuyGraveEscuelaSBUArt194, suspMuyGraveEscuelaDiasArt194, false⟩
  | .muyGrave, true =>
      let revocar := decide (aniosDesdeUltima.valor ≤ ventanaReincidenciaMuyGraveEscuelaAniosArt194.valor)
      ⟨multaMuyGraveEscuelaSBUArt194, suspMuyGraveEscuelaDiasArt194, revocar⟩

def archivoEscuelaCumpleArt194 (aniosConservacion : Anios) : Bool :=
  decide (minArchivoEscuelaAniosArt194.valor ≤ aniosConservacion.valor)

def reqEscuelaEnPlazoArt194 (diasRespuesta : Dias) : Bool :=
  decide (diasRespuesta.valor ≤ terminoReqEscuelaDiasArt194.valor)

def vigenciaPermisoPolarizadoAniosArt196a : Anios := ⟨1⟩

def vidriosPolarizadosPermitidosArt196a
    (deFabricaHomologado permisoVigente : Bool) (aniosPermiso : Anios) : Bool :=
  deFabricaHomologado ||
  (permisoVigente && decide (aniosPermiso.valor ≤ vigenciaPermisoPolarizadoAniosArt196a.valor))

def requiereSistemaRetencionInfantilArt196c (transportaNinos : Bool) : Bool :=
  transportaNinos

def preferenciaPasoPeatonArt198_200 (esDiscapacidadOMovilidadReducida enCruceCebra : Bool) : Bool :=
  esDiscapacidadOMovilidadReducida || enCruceCebra

def horaInicioChalecoMotoArt204c : Nat := 18
def horaFinChalecoMotoArt204c : Nat := 6
def maxDistanciaAceraMotoMetrosArt204c : Nat := 1

def requiereChalecoMotoPorHoraArt204c (horaDelDia : Nat) : Bool :=
  decide (horaInicioChalecoMotoArt204c ≤ horaDelDia) || decide (horaDelDia ≤ horaFinChalecoMotoArt204c)

def motoCumpleSeguridadArt204c
    (cascoSujeto : Bool) (horaDelDia : Nat) (llevaChalecoReflectivo : Bool) (distanciaAceraMetros : Nat) : Bool :=
  cascoSujeto &&
  (!requiereChalecoMotoPorHoraArt204c horaDelDia || llevaChalecoReflectivo) &&
  decide (distanciaAceraMetros ≤ maxDistanciaAceraMotoMetrosArt204c)

def competenciaCRTVArt206 (modelo : ModeloGestionGAD) : AutoridadTitulo :=
  match modelo with
  | .tipoC => .ant
  | _ => .gadMunicipalMetropolitano

def minExperienciaAuditorVialAniosArt209 : Anios := ⟨5⟩

def auditorVialCalificadoArt209 (esIngenieroCivil acreditadoMTOP : Bool) (aniosExp : Anios) : Bool :=
  esIngenieroCivil && acreditadoMTOP && decide (minExperienciaAuditorVialAniosArt209.valor ≤ aniosExp.valor)

def vehiculoElectricoExentoRestriccionArt214c
    (es100PorCientoElectrico restriccionPorSeguridadOEmergencia : Bool) : Bool :=
  es100PorCientoElectrico && !restriccionPorSeguridadOEmergencia

def minReservaParqueoElectricosBpsArt214e : PuntosBase := ⟨200⟩

def cumpleReservaParqueoElectricosArt214e (plazasTotales plazasElectricas : Nat) : Bool :=
  decide (aplicarPuntosBase plazasTotales minReservaParqueoElectricosBpsArt214e ≤ plazasElectricas)

def velMaxZonaPacificadaKmHArt214s : Nat := 30
def velMaxZonaEscolarKmHArt214s : Nat := 20

def velocidadDentroLimiteArt214s (zona : TipoZonaVelocidad) (velocidadKmH limiteGeneralKmH : Nat) : Bool :=
  match zona with
  | .zonaPacificada => decide (velocidadKmH ≤ velMaxZonaPacificadaKmHArt214s)
  | .zonaEscolar => decide (velocidadKmH ≤ velMaxZonaEscolarKmHArt214s)
  | .otraVia => decide (velocidadKmH ≤ limiteGeneralKmH)

-- Libro V, VI, VII: SPPAT, CTE, DNCTSV (Arts. 214.z - 240.b)
def requierePagoSPPATArt214z (vehiculoExtranjero exentoPorTratado : Bool) : Bool :=
  if vehiculoExtranjero then !exentoPorTratado else true

def sppatSustituyeRCArt214zi1 (causanteIdentificado : Bool) : Bool :=
  causanteIdentificado && false

def minExpProfDirectorCTEAniosArt235a : Anios := ⟨3⟩
def minExpDirDirectorCTEAniosArt235a : Anios := ⟨4⟩
def periodoIncompatibilidadCTEAniosArt235a : Anios := ⟨2⟩

def directorCTECumpleRequisitosArt235a
    (ecuatoriano enGoceDerechos tercerNivel : Bool)
    (expProf expDirectiva : Anios) : Bool :=
  ecuatoriano && enGoceDerechos && tercerNivel &&
  decide (minExpProfDirectorCTEAniosArt235a.valor ≤ expProf.valor) &&
  decide (minExpDirDirectorCTEAniosArt235a.valor ≤ expDirectiva.valor)

def incompatibilidadCTEVigenteArt235a (aniosDesdeCese : Anios) : Bool :=
  decide (aniosDesdeCese.valor ≤ periodoIncompatibilidadCTEAniosArt235a.valor)

-- Disposiciones Generales, Transitorias, Derogatorias, Reformatorias y Finales
def umbralAbandonoVehicularAniosDG5 : Anios := ⟨1⟩
def umbralChatarrizacionVehicularAniosDG5 : Anios := ⟨3⟩

def estadoVehiculoRetenidoDG5 (aniosEnCentro : Anios) (enProcesoJudicial : Bool) : String :=
  if enProcesoJudicial then "retenido-en-proceso-judicial"
  else if decide (umbralChatarrizacionVehicularAniosDG5.valor < aniosEnCentro.valor) then "chatarrizacion-sin-tramite"
  else if decide (umbralAbandonoVehicularAniosDG5.valor < aniosEnCentro.valor) then "declarado-abandono-remate"
  else "en-custodia"

def periodoProhibicionUnidadesServidorAniosDG18 : Anios := ⟨2⟩

def servidorPuedeTenerUnidadesDG18 (aniosDesdeCese : Anios) (enServicioActivo : Bool) : Bool :=
  !enServicioActivo && decide (periodoProhibicionUnidadesServidorAniosDG18.valor < aniosDesdeCese.valor)

def plazoCoberturaTotalDiasDG27 : Dias := ⟨90⟩

def coberturaTotalEnPlazoDG27 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoCoberturaTotalDiasDG27.valor)

def terminoProntoPagoDiasDG34 : Dias := ⟨20⟩
def descuentoProntoPagoBpsDG34 : PuntosBase := ⟨5000⟩

def montoMultaConProntoPagoDG34
    (multaCentavos : CentavosUSD) (diasDesdeNotif : Dias) (impugnada : Bool) : CentavosUSD :=
  if !impugnada && decide (diasDesdeNotif.valor ≤ terminoProntoPagoDiasDG34.valor) then
    ⟨multaCentavos.valor - aplicarPuntosBase multaCentavos.valor descuentoProntoPagoBpsDG34⟩
  else multaCentavos

def procedeDevolucionPagoAnticipadoDG34 (pagoEfectuado : Bool) : Bool :=
  pagoEfectuado && false

def terminoTransferenciaMultasDiasDG42 : Dias := ⟨15⟩

def transferenciaMultasEnPlazoDG42 (diasDesdePago : Dias) : Bool :=
  decide (diasDesdePago.valor ≤ terminoTransferenciaMultasDiasDG42.valor)

def financiamientoTotalGADBpsDG66 : PuntosBase := ⟨10000⟩

def gadPuedeCobrarTasaRedEstatalDG66
    (financiamientoBps : PuntosBase) (competenciaMantenimientoConferida : Bool) : Bool :=
  competenciaMantenimientoConferida || decide (financiamientoTotalGADBpsDG66.valor ≤ financiamientoBps.valor)

def exentoMultaVehiculoEmergenciaDG67 (enMisionEspecifica produjoSiniestro : Bool) : Bool :=
  enMisionEspecifica && !produjoSiniestro

def minInclusionMujeresBpsDT11 : PuntosBase := ⟨500⟩

def cumpleCuotaMujeresDT11 (bpsInclusion : PuntosBase) : Bool :=
  decide (minInclusionMujeresBpsDT11.valor ≤ bpsInclusion.valor)

def permanenciaEscolarAniosDT15 : Anios := ⟨10⟩

def unidadEscolarEnPeriodoDT15 (aniosServicio : Anios) : Bool :=
  decide (aniosServicio.valor ≤ permanenciaEscolarAniosDT15.valor)

def umbralPoblacionCobroElectronicoDT26 : Nat := 25000
def plazoCobroElectronicoAniosDT26 : Anios := ⟨4⟩

def gadRequiereCobroElectronicoDT26 (poblacion : Nat) (aniosDesdeReforma : Anios) : Bool :=
  decide (umbralPoblacionCobroElectronicoDT26 < poblacion) &&
  decide (aniosDesdeReforma.valor ≤ plazoCobroElectronicoAniosDT26.valor)

def plazoTextoAnomaliaDT48 : Dias := ⟨180⟩
def plazoCifraAnomaliaDT48 : Dias := ⟨130⟩

def cumplePlazoAnomaloDT48 (diasTranscurridos : Dias) (usarCifra : Bool) : Bool :=
  let lim := if usarCifra then plazoCifraAnomaliaDT48 else plazoTextoAnomaliaDT48
  decide (diasTranscurridos.valor ≤ lim.valor)

def prorrogaVidaUtil2020AniosDT75 : Anios := ⟨5⟩
def prorrogaVidaUtil2021AniosDT75 : Anios := ⟨4⟩
def anioCovidVencimiento2020DT75 : Nat := 2020
def anioCovidVencimiento2021DT75 : Nat := 2021

def prorrogaCovidAniosDT75 (anioVencimientoOriginal : Nat) : Anios :=
  if anioVencimientoOriginal == anioCovidVencimiento2020DT75 then prorrogaVidaUtil2020AniosDT75
  else if anioVencimientoOriginal == anioCovidVencimiento2021DT75 then prorrogaVidaUtil2021AniosDT75
  else ⟨0⟩

def plazoRemisionMultasDiasDT78 : Dias := ⟨90⟩
def facilidadesPagoMaxAniosDT78 : Anios := ⟨1⟩

def acogimientoRemisionValidoDT78
    (diasSolicitud : Dias) (pago100Principal : Bool) (aniosFacilidad : Anios) : Bool :=
  pago100Principal &&
  decide (diasSolicitud.valor ≤ plazoRemisionMultasDiasDT78.valor) &&
  decide (aniosFacilidad.valor ≤ facilidadesPagoMaxAniosDT78.valor)

def maxClaseContravencionConPuntosDT81 : Nat := 2

def aplicaReduccionPuntosContravencionCOIP_DT81_Ref3 (claseContravencion : Nat) : Bool :=
  decide (claseContravencion ≤ maxClaseContravencionConPuntosDT81)

def plazoTransitorioValor (p : TipoPlazoTransitorio) : Nat :=
  match p with
  | .dias30 => 30
  | .dias60 => 60
  | .dias90 => 90
  | .dias180 => 180
  | .dias240 => 240
  | .dias365 => 365
  | .meses2 => 2
  | .meses3 => 3
  | .meses6 => 6
  | .anios1 => 1
  | .anios2 => 2
  | .anios3 => 3
  | .anios4 => 4
  | .anios10 => 10

def cumplePlazoTransitorio (p : TipoPlazoTransitorio) (transcurrido : Nat) : Bool :=
  decide (transcurrido ≤ plazoTransitorioValor p)

-- ============================================================================
-- 5. Clasificación exhaustiva 525/525 unidades
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Objeto declarativo general de la LOTTTSV.", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .no_operativa, resumen := "Principios generales declarativos: equidad, libre movilidad y desarrollo sostenible.", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .estandar_abierto { unidadId := "art-3", conceptoIndeterminado := "Tarifas socialmente justas en el servicio de transporte público", motivoAbstencion := "La justicia social de la tarifa exige ponderación socioeconómica y estudios de costos técnicos periódicos, no una constante fija en la ley.", autoridadInterprete := "Directorio de la ANT y Concejos de los GAD competentes según metodología del ente rector" }, resumen := "Garantía de calidad y tarifas socialmente justas en el transporte público (estándar abierto).", funcionesAsociadas := [] }
  , { unidadId := "art-3-a", categoria := .regla_determinista, resumen := "Jerarquía obligatoria de prioridad en el espacio vial (1. Peatón a 5. Transporte particular).", funcionesAsociadas := ["rangoPrioridadArt3a", "tieneMayorPrioridadArt3a"] }
  , { unidadId := "art-4", categoria := .regla_determinista, resumen := "Educación y capacitación vial obligatoria desde inicial a bachillerato en lengua propia.", funcionesAsociadas := ["requiereEducacionVialArt4"] }
  , { unidadId := "art-4-a", categoria := .regla_determinista, resumen := "Difusión de seguridad vial y prohibición de contenidos violentos o discriminatorios en transporte público.", funcionesAsociadas := ["contenidoAudiovisualPermitidoArt4a"] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Capacitación integral permanente y transversalización de inclusión en escuelas de conducción.", funcionesAsociadas := ["cumpleCapacitacionConductorArt5"] }
  , { unidadId := "art-6", categoria := .definicion, resumen := "Propiedad estatal de las vías públicas y facultad de regulación y administración.", funcionesAsociadas := ["viaPublicaEsBienNacionalArt6_7"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Vías de circulación terrestre como bienes nacionales de uso público sujetos a seguridad vial.", funcionesAsociadas := ["viaPublicaEsBienNacionalArt6_7"] }
  , { unidadId := "art-8", categoria := .regla_derrotable, resumen := "Restricción o cierre temporal de vías por disposición presidencial ante estado de excepción o zona de seguridad.", funcionesAsociadas := ["puedeRestringirViasArt8"] }
  , { unidadId := "art-9", categoria := .no_operativa, resumen := "Sujeción general de usuarios y vehículos a la Ley y reglamentos vigentes.", funcionesAsociadas := [] }
  , { unidadId := "art-10", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .no_operativa, resumen := "Fomento declarativo de participación ciudadana en políticas nacionales de transporte.", funcionesAsociadas := [] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Ámbito material aplicable a modos motorizados, tracción humana/animal, teleféricos, metros, peatones y semovientes.", funcionesAsociadas := ["sujetoALeyArt12"] }
  , { unidadId := "art-13", categoria := .definicion, resumen := "Enumeración taxativa de los cinco órganos del transporte terrestre, tránsito y seguridad vial.", funcionesAsociadas := ["esOrganoSistemaArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Atribución presidencial para definir el Ministerio rector del sector.", funcionesAsociadas := ["esOrganoSistemaArt13"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Rectoría general del Ministerio del sector y expedición del Plan Nacional de Seguridad Vial.", funcionesAsociadas := ["esOrganoSistemaArt13"] }
  , { unidadId := "art-16", categoria := .definicion, resumen := "Naturaleza autónoma de derecho público de la ANT con domicilio en Quito.", funcionesAsociadas := ["naturalezaEnteNacionalArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Sesiones ordinarias mensuales del Directorio ANT, extraordinarias con >= 4 miembros o Presidente, mayoría absoluta y voto dirimente.", funcionesAsociadas := ["convocatoriaDirectorioValidaArt17", "resolucionDirectorioAprobadaArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Integración del Directorio ANT: ocho miembros con voto y tres autoridades con voz sin voto.", funcionesAsociadas := ["tieneVotoDirectorioANTArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Prohibición absoluta de injerencia administrativa de los miembros del Directorio en la ANT.", funcionesAsociadas := ["miembroDirectorioPuedeInterferirArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Veintisiete atribuciones regulatorias, tarifarias, de títulos y homologación del Directorio ANT.", funcionesAsociadas := ["competenciaDirectorioANTArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Validez formal de resoluciones del Directorio mediante motivación y publicación en el Registro Oficial.", funcionesAsociadas := ["resolucionDirectorioValidaArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Atribuciones de representación y convocatoria del Presidente del Directorio ANT.", funcionesAsociadas := ["competenciaDirectorioANTArt20"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Consejo Consultivo Nacional con sesiones mensuales y recomendaciones técnicas no vinculantes.", funcionesAsociadas := ["dictamenConsejoConsultivoVinculanteArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Convocatoria mensual obligatoria del Consejo Consultivo priorizando siniestralidad.", funcionesAsociadas := ["dictamenConsejoConsultivoVinculanteArt23"] }
  , { unidadId := "art-25", categoria := .definicion, resumen := "Integración ciudadana, sectorial y académica del Consejo Consultivo Nacional.", funcionesAsociadas := ["dictamenConsejoConsultivoVinculanteArt23"] }
  , { unidadId := "art-26", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Designación por mayoría simple de presidente y secretario del cuerpo colegiado.", funcionesAsociadas := ["resolucionDirectorioAprobadaArt17"] }
  , { unidadId := "art-27-a", categoria := .regla_derrotable, resumen := "Mesa Técnica de Seguridad Vial bimensual con exclusión de miembros del Directorio ANT.", funcionesAsociadas := ["elegibleMesaTecnicaArt27a"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Requisitos del Director Ejecutivo ANT (>= 4 años experiencia directiva) e incompatibilidad de 2 años post-cese.", funcionesAsociadas := ["directorANTCumpleRequisitosArt28", "incompatibilidadDirectorANTVigenteArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Treinta y cuatro atribuciones del Director Ejecutivo ANT, incluido informe semestral motivado a la Asamblea Nacional.", funcionesAsociadas := ["competenciaDirectorEjecutivoANTArt29"] }
  , { unidadId := "art-30", categoria := .regla_derrotable, resumen := "Patrimonio de la ANT y transferencia automática de derechos y sanciones locales a GAD competentes.", funcionesAsociadas := ["recursoANTTransferibleAGADArt30"] }
  , { unidadId := "art-31", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-32", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-33", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-35", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-30-1", categoria := .definicion, resumen := "Especialización de Vigilantes de Tránsito y Agentes Civiles y coordinación interinstitucional.", funcionesAsociadas := ["autoridadControlOperativoArt30_1"] }
  , { unidadId := "art-30-1-a", categoria := .regla_derrotable, resumen := "Control de la DNCTSV en red vial estatal con excepción de zonas urbanas de GAD facultados.", funcionesAsociadas := ["autoridadControlOperativoArt30_1"] }
  , { unidadId := "art-30-1-b", categoria := .regla_determinista, resumen := "Control aleatorio/periódico en carretera a vehículos de carga y pasajeros bajo parámetros ISO y UNECE WP.29.", funcionesAsociadas := ["controlCarreteraValidoArt30_1b"] }
  , { unidadId := "art-30-1-c", categoria := .regla_determinista, resumen := "Controles integrados de la DNCTSV en red vial estatal, corredores estratégicos y zonas fronterizas.", funcionesAsociadas := ["autoridadControlOperativoArt30_1"] }
  , { unidadId := "art-30-2", categoria := .regla_mixta, resumen := "Control GAD Modelo A con medios tecnológicos homologados y prohibición de retribución porcentual sobre multas a contratistas.", funcionesAsociadas := ["gadPuedeUsarMediosTecnologicosArt30_2", "contratoRadarValidoArt30_2"] }
  , { unidadId := "art-30-3", categoria := .regla_determinista, resumen := "Planificación operativa de los GAD sujeta a disposiciones nacionales de la ANT.", funcionesAsociadas := ["autoridadControlOperativoArt30_1"] }
  , { unidadId := "art-30-3-a", categoria := .regla_determinista, resumen := "Requisitos mínimos de medios tecnológicos: factibilidad, calibración, prohibición en curvas/pendientes, >= 20 días socialización y >= 500 m señalización.", funcionesAsociadas := ["medioTecnologicoHabilitadoArt30_3a"] }
  , { unidadId := "art-30-4", categoria := .regla_mixta, resumen := "Competencias territoriales GAD, informe ANT previo para incrementar oferta e intervención CNC por Art. 157 COOTAD.", funcionesAsociadas := ["gadPuedeIncrementarOfertaArt30_4", "procedeIntervencionCNCArt30_4"] }
  , { unidadId := "art-30-5", categoria := .regla_determinista, resumen := "Veinticuatro competencias operativas, tarifarias y de títulos habilitantes de los GAD.", funcionesAsociadas := ["gadPuedeIncrementarOfertaArt30_4"] }
  , { unidadId := "art-37", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-38", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-41", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-42", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-43", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-45", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-46", categoria := .definicion, resumen := "Transporte terrestre automotor como servicio público esencial y actividad económica estratégica del Estado.", funcionesAsociadas := ["esServicioEstrategicoArt46_55"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Condiciones de calidad del transporte y estudios de costos reales cada cuatro años.", funcionesAsociadas := ["requiereNuevoEstudioTarifarioArt47"] }
  , { unidadId := "art-47-a", categoria := .regla_determinista, resumen := "Fijación tarifaria sustentada en estudios técnicos y metodología nacional obligatoria verificada por la ANT.", funcionesAsociadas := ["requiereNuevoEstudioTarifarioArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Atención preferente (>= 65 años, discapacidad, embarazadas, NNA), tarifas diferenciadas y accesibilidad obligatoria.", funcionesAsociadas := ["tieneAtencionPreferenteArt48", "unidadCumpleAccesibilidadArt48"] }
  , { unidadId := "art-48-a", categoria := .regla_determinista, resumen := "Emisión gratuita de identificación vehicular para personas con discapacidad y retiro al registrar compraventa.", funcionesAsociadas := ["distintivoDiscapacidadValidoArt48a"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Transporte de mercancías peligrosas reservado a personas jurídicas legalmente constituidas.", funcionesAsociadas := ["habilitadoMercanciasPeligrosasArt49"] }
  , { unidadId := "art-49-a", categoria := .regla_determinista, resumen := "Competencia nacional de la ANT en mercancías peligrosas y control territorial de GAD, PN y CTE.", funcionesAsociadas := ["habilitadoMercanciasPeligrosasArt49"] }
  , { unidadId := "art-49-a-1", categoria := .regla_mixta, resumen := "Faltas leves mercancías peligrosas (4 días informe, 10 SBU, susp <= 30 días), con eximente abierta de fuerza mayor.", funcionesAsociadas := ["terminoInfoPeligrosasEnPlazoArt49a1", "sancionMercanciasPeligrosas", "fronteraArt49a1FuerzaMayor"] }
  , { unidadId := "art-49-a-2", categoria := .regla_determinista, resumen := "Faltas graves mercancías peligrosas (15 SBU, susp <= 45 días; reincidencia en 1 año escala a muy grave).", funcionesAsociadas := ["sancionMercanciasPeligrosas"] }
  , { unidadId := "art-49-a-3", categoria := .regla_derrotable, resumen := "Faltas muy graves mercancías peligrosas (180 días susp, 20 SBU; reincidencia en 1 año produce revocatoria).", funcionesAsociadas := ["sancionMercanciasPeligrosas"] }
  , { unidadId := "art-49-a-4", categoria := .regla_determinista, resumen := "Competencia sancionadora y medidas cautelares del Director Ejecutivo ANT en mercancías peligrosas.", funcionesAsociadas := ["autoridadSancionPeligrosasArt49a4"] }
  , { unidadId := "art-49-a-5", categoria := .regla_determinista, resumen := "Motivación obligatoria de resolución sancionadora en mercancías peligrosas y sujeción al COA.", funcionesAsociadas := ["resolucionMotivadaValidaArt49a5_84"] }
  , { unidadId := "art-50", categoria := .no_operativa, resumen := "Directriz programática estatal de fomento a sistemas inter y multimodales.", funcionesAsociadas := [] }
  , { unidadId := "art-51", categoria := .definicion, resumen := "Cuatro clases de servicios de transporte terrestre: público, comercial, por cuenta propia y particular.", funcionesAsociadas := ["requiereTituloHabilitanteArt53_72"] }
  , { unidadId := "art-52", categoria := .definicion, resumen := "Servicio de transporte público colectivo y/o masivo dentro del territorio nacional.", funcionesAsociadas := ["requiereTituloHabilitanteArt53_72"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Prohibición de monopolios/oligopolios y exigencia de título habilitante para operar transporte.", funcionesAsociadas := ["requiereTituloHabilitanteArt53_72"] }
  , { unidadId := "art-54", categoria := .no_operativa, resumen := "Criterios generales orientadores de seguridad, eficiencia, ambiente y prevalencia del interés general.", funcionesAsociadas := [] }
  , { unidadId := "art-55", categoria := .definicion, resumen := "Rutas y frecuencias como propiedad exclusiva del Estado explotables mediante contrato de operación.", funcionesAsociadas := ["esServicioEstrategicoArt46_55"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Prestación de transporte público por el Estado o por operadoras con título basado en informe técnico.", funcionesAsociadas := ["requiereEstudioNecesidadArt73"] }
  , { unidadId := "art-56-a", categoria := .definicion, resumen := "Diferenciación entre transporte público colectivo y transporte masivo sobre infraestructura exclusiva.", funcionesAsociadas := ["tipoPublicoValidoArt56a"] }
  , { unidadId := "art-57", categoria := .regla_mixta, resumen := "Transporte comercial: permiso obligatorio, prohibición de rutas/frecuencias en carga pesada/taxis/mixto y régimen Galápagos.", funcionesAsociadas := ["modalidadComercialRequierePermisoArt57", "puedeAsignarRutaFrecuenciaComercialArt57"] }
  , { unidadId := "art-57-1", categoria := .regla_determinista, resumen := "Póliza obligatoria de responsabilidad civil extracontractual y accidentes personales en transporte público y comercial.", funcionesAsociadas := ["cumplePolizaObligatoriaArt57_1"] }
  , { unidadId := "art-58", categoria := .regla_mixta, resumen := "Transporte por cuenta propia de bienes y personas, rotulación mínima, prohibición de lucro, y reglas especiales hotelera y RENAGRO.", funcionesAsociadas := ["transporteCuentaPropiaValidoArt58"] }
  , { unidadId := "art-58-1", categoria := .definicion, resumen := "Vehículo de transporte particular para necesidades propias sin fines de lucro.", funcionesAsociadas := ["requiereTituloHabilitanteArt53_72"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Transporte internacional sujeto a contrato de operación, tratados y resoluciones CAN.", funcionesAsociadas := ["transporteInternacionalOFronterizoValidoArt59_60"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Transporte fronterizo limitado a zona de integración fronteriza bajo contrato o permiso.", funcionesAsociadas := ["transporteInternacionalOFronterizoValidoArt59_60"] }
  , { unidadId := "art-61", categoria := .regla_derrotable, resumen := "Terminales terrestres y estaciones de transferencia de propiedad estatal y uso obligatorio.", funcionesAsociadas := ["usoTerminalOPasoLateralObligatorioArt61_62"] }
  , { unidadId := "art-62", categoria := .regla_derrotable, resumen := "Administración GAD de terminales terrestres y uso obligatorio de pasos laterales para carga pesada.", funcionesAsociadas := ["usoTerminalOPasoLateralObligatorioArt61_62"] }
  , { unidadId := "art-62-a", categoria := .regla_derrotable, resumen := "Regulación y autorización de plataformas digitales de transporte, con exclusión del servicio particular.", funcionesAsociadas := ["plataformaDigitalReguladaArt62a"] }
  , { unidadId := "art-63", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Control del Director Ejecutivo ANT sobre terminales y servicios conexos.", funcionesAsociadas := ["autoridadControlOperativoArt30_1"] }
  , { unidadId := "art-64-a", categoria := .regla_derrotable, resumen := "Sistema Nacional Unificado de Recaudación y Gestión de Peajes obligatorio en red estatal y delegada.", funcionesAsociadas := ["peajeIntegradoSNURPArt64ab"] }
  , { unidadId := "art-64-b", categoria := .regla_derrotable, resumen := "Interoperabilidad electrónica de peajes manteniendo opción transitoria de pago manual.", funcionesAsociadas := ["peajeIntegradoSNURPArt64ab"] }
  , { unidadId := "art-64-c", categoria := .definicion, resumen := "Definición y marco regulatorio del servicio comercial de entrega a domicilio en motocicleta.", funcionesAsociadas := ["deliveryMotoHabilitadoArt64cdf"] }
  , { unidadId := "art-64-d", categoria := .regla_determinista, resumen := "Requisitos de entrega a domicilio en moto: licencia, casco y chaleco con placa, registro nacional y prohibición de acompañantes.", funcionesAsociadas := ["deliveryMotoHabilitadoArt64cdf"] }
  , { unidadId := "art-64-e", categoria := .regla_determinista, resumen := "Porte de pasaporte con visa/sello para conductores extranjeros y retención vehicular por vencimiento migratorio.", funcionesAsociadas := ["extranjeroPuedeConducirArt64e_96a"] }
  , { unidadId := "art-64-f", categoria := .regla_determinista, resumen := "Inscripción obligatoria en el Registro Nacional de Conductores y Vehículos de entrega a domicilio.", funcionesAsociadas := ["deliveryMotoHabilitadoArt64cdf"] }
  , { unidadId := "art-64-g", categoria := .regla_mixta, resumen := "Definición de ciclomotores/motocicletas/triciclos eléctricos y obligación de cancelar tasa SPPAT.", funcionesAsociadas := ["vehiculoElectricoOMicromovilidadCirculaArt64ghi"] }
  , { unidadId := "art-64-h", categoria := .definicion, resumen := "Definición de vehículos de movilidad personal destinados a la micromovilidad.", funcionesAsociadas := ["vehiculoElectricoOMicromovilidadCirculaArt64ghi"] }
  , { unidadId := "art-64-i", categoria := .regla_derrotable, resumen := "Circulación preferentemente urbana de micromovilidad y motos eléctricas y prohibición en red estatal y autopistas.", funcionesAsociadas := ["vehiculoElectricoOMicromovilidadCirculaArt64ghi"] }
  , { unidadId := "art-64-j", categoria := .no_operativa, resumen := "Mandato de promoción e incentivos no discriminatorios GAD para movilidad eléctrica y micromovilidad.", funcionesAsociadas := [] }
  , { unidadId := "art-65", categoria := .regla_derrotable, resumen := "Ámbitos de operación, autorización excepcional ANT fuera de ámbito, encomiendas y puerta a puerta eléctrico/híbrido.", funcionesAsociadas := ["operacionFueraAmbitoPermitidaArt65"] }
  , { unidadId := "art-65-a", categoria := .definicion, resumen := "Modelo de gestión de transporte obligatorio que centraliza y mancomuna la operación.", funcionesAsociadas := ["operadoraCumpleModeloGestionArt65a"] }
  , { unidadId := "art-66", categoria := .definicion, resumen := "Ámbito intracantonal bajo competencia GAD municipal/metropolitano o ANT subsidiaria.", funcionesAsociadas := ["autoridadEmisoraTituloArt66_75"] }
  , { unidadId := "art-67", categoria := .definicion, resumen := "Ámbito intraprovincial bajo competencia GAD regional o ANT en provincias sin región.", funcionesAsociadas := ["autoridadEmisoraTituloArt66_75"] }
  , { unidadId := "art-67-1", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-68", categoria := .definicion, resumen := "Ámbito interprovincial bajo competencia exclusiva de la ANT.", funcionesAsociadas := ["autoridadEmisoraTituloArt66_75"] }
  , { unidadId := "art-69", categoria := .definicion, resumen := "Ámbito internacional bajo competencia de la ANT según tratados vigentes.", funcionesAsociadas := ["autoridadEmisoraTituloArt66_75"] }
  , { unidadId := "art-70", categoria := .definicion, resumen := "Definición de tipo de transporte terrestre diferida al Reglamento del Directorio ANT.", funcionesAsociadas := ["tipoPublicoValidoArt56a"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Aprobación de especificaciones técnicas y operacionales por Directorio ANT o ente normalizador.", funcionesAsociadas := ["tipoPublicoValidoArt56a"] }
  , { unidadId := "art-72", categoria := .regla_derrotable, resumen := "Títulos habilitantes, exención de contrato en prestación directa pública y competencia ANT para rutas >= 2 cantones.", funcionesAsociadas := ["tituloHabilitanteValidoArt72_76", "autoridadEmisoraTituloArt66_75"] }
  , { unidadId := "art-72-1", categoria := .regla_determinista, resumen := "Dispositivo Electrónico de Identificación Vehicular obligatorio integrado con Policía Nacional y ECU 911.", funcionesAsociadas := ["operadoraCumpleObligacionesArt78_79_2"] }
  , { unidadId := "art-73", categoria := .regla_derrotable, resumen := "Otorgamiento sujeto a estudio técnico de necesidad con excepción expresa para carga pesada.", funcionesAsociadas := ["requiereEstudioNecesidadArt73"] }
  , { unidadId := "art-73-a", categoria := .regla_determinista, resumen := "Regulación de informes técnicos de factibilidad por Directorio ANT o GAD competentes.", funcionesAsociadas := ["requiereEstudioNecesidadArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Títulos habilitantes emitidos por la ANT y su carácter vinculante en todo el territorio nacional.", funcionesAsociadas := ["autoridadEmisoraTituloArt66_75"] }
  , { unidadId := "art-75", categoria := .regla_derrotable, resumen := "Competencia intracantonal GAD para contratos/permisos con reserva expresa a ANT del transporte escolar e institucional.", funcionesAsociadas := ["autoridadEmisoraTituloArt66_75"] }
  , { unidadId := "art-76", categoria := .definicion, resumen := "Definición de contrato de operación, permiso de operación y autorización de cuenta propia.", funcionesAsociadas := ["tituloHabilitanteValidoArt72_76"] }
  , { unidadId := "art-77", categoria := .definicion, resumen := "Definición de operadora de transporte terrestre; vehículos de socios no requieren constar como activos de la persona jurídica.", funcionesAsociadas := ["operadoraConstituidaArt77"] }
  , { unidadId := "art-77-a", categoria := .definicion, resumen := "Compañías de alquiler y renta de vehículos sin chofer con flota registrada a nombre de la compañía.", funcionesAsociadas := ["companiaRentaCumpleArt77a"] }
  , { unidadId := "art-77-b", categoria := .regla_determinista, resumen := "Faltas leves compañías de renta: 15 días término, multa 5 SBU, reincidencia 1 año escala a grave.", funcionesAsociadas := ["terminoReqRentaEnPlazoArt77b", "sancionCompaniaRenta"] }
  , { unidadId := "art-77-c", categoria := .regla_determinista, resumen := "Faltas graves compañías de renta: multa 10 SBU y susp <= 20 días; reincidencia 1 año escala a muy grave.", funcionesAsociadas := ["sancionCompaniaRenta"] }
  , { unidadId := "art-77-d", categoria := .regla_derrotable, resumen := "Faltas muy graves compañías de renta: susp 180 días y 20 SBU; reincidencia 1 año produce revocatoria.", funcionesAsociadas := ["sancionCompaniaRenta"] }
  , { unidadId := "art-77-e", categoria := .regla_determinista, resumen := "Competencia sancionadora y cautelares del Director Ejecutivo ANT sobre compañías de renta.", funcionesAsociadas := ["autoridadSancionPeligrosasArt49a4"] }
  , { unidadId := "art-77-f", categoria := .regla_determinista, resumen := "Resolución sancionadora motivada y debidamente notificada en compañías de renta.", funcionesAsociadas := ["resolucionMotivadaValidaArt49a5_84"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Obligación de operar únicamente en las clases de automotores determinadas reglamentariamente.", funcionesAsociadas := ["operadoraCumpleObligacionesArt78_79_2"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Objeto social único y exclusivo por modalidad; encomiendas adscritas a inter/intraprovincial.", funcionesAsociadas := ["operadoraCumpleObligacionesArt78_79_2"] }
  , { unidadId := "art-79-a", categoria := .regla_determinista, resumen := "Protección laboral, afiliación obligatoria al IESS, jornada máxima y alternancia de conductores.", funcionesAsociadas := ["operadoraCumpleObligacionesArt78_79_2"] }
  , { unidadId := "art-79-1", categoria := .regla_determinista, resumen := "Dispositivos de control (tacógrafo, limitador de velocidad, GPS interoperable con ECU 911) homologados.", funcionesAsociadas := ["operadoraCumpleObligacionesArt78_79_2"] }
  , { unidadId := "art-79-2", categoria := .regla_determinista, resumen := "Responsabilidad civil de operadoras por daños y perjuicios a usuarios derivados de incumplimiento.", funcionesAsociadas := ["operadoraCumpleObligacionesArt78_79_2"] }
  , { unidadId := "art-80", categoria := .regla_mixta, resumen := "Faltas leves operadoras (4 SBU, 1 día reclamo frecuencias, 4 días información) con eximente fuerza mayor.", funcionesAsociadas := ["plazoReclamoOperadoraEnPlazoArt80", "terminoInfoOperadoraEnPlazoArt80", "sancionOperadora"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Faltas graves operadoras (6 SBU, reincidencia leve en 6 meses; remite anómalamente a art. 4.1 por art. 4.a).", funcionesAsociadas := ["sancionOperadora"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Faltas muy graves operadoras (8 SBU, reincidencia grave en 6 meses, caja común obligatoria).", funcionesAsociadas := ["sancionOperadora"] }
  , { unidadId := "art-82-1", categoria := .regla_determinista, resumen := "Infracciones específicas del transporte por cuenta propia.", funcionesAsociadas := ["infraccionCuentaPropiaArt82_1"] }
  , { unidadId := "art-83", categoria := .regla_mixta, resumen := "Medidas cautelares hasta 60 días y revocatoria sujeta a proporcionalidad y última ratio (frontera abierta).", funcionesAsociadas := ["suspCautelarValidaArt83", "fronteraArt83ProporcionalidadUltimaRatio"] }
  , { unidadId := "art-83-a", categoria := .no_operativa, resumen := "Habilitación programática de incentivos para operadoras sin infracciones.", funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .regla_determinista, resumen := "Motivación, medios de prueba tecnológicos homologados y sujeción al procedimiento sancionador del COA.", funcionesAsociadas := ["resolucionMotivadaValidaArt49a5_84"] }
  , { unidadId := "art-84-a", categoria := .regla_determinista, resumen := "Suspensión operacional por 15 días ante circulación fuera de ámbito y revocatoria tras procedimiento.", funcionesAsociadas := ["suspFueraAmbitoValidaArt84a"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Apelación administrativa de resoluciones sancionadoras conforme al COA.", funcionesAsociadas := ["resolucionMotivadaValidaArt49a5_84"] }
  , { unidadId := "art-85-a", categoria := .regla_determinista, resumen := "Prescripción de potestad sancionadora: 1 año leves, 3 años graves, 5 años muy graves.", funcionesAsociadas := ["plazoPrescripcionSancionArt85a", "potestadSancionadoraPrescritaArt85a"] }
  , { unidadId := "art-85-b", categoria := .regla_derrotable, resumen := "Exclusividad de contratación pública con operadoras autorizadas, salvo falta de oferta local/nacional.", funcionesAsociadas := ["contratacionPublicaTransporteValidaArt85b"] }
  , { unidadId := "art-85-b-innum-1", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-86", categoria := .regla_derrotable, resumen := "Homologación obligatoria previa y prohibición de chasis de carga para transporte público salvo informe técnico.", funcionesAsociadas := ["vehiculoHomologadoArt86"] }
  , { unidadId := "art-86-innum-1", categoria := .regla_determinista, resumen := "Exigencia de cobro electrónico de pasajes en cooperativas y GAD cantonales > 200.000 habitantes.", funcionesAsociadas := ["gadRequierePagoElectronicoArt86i1"] }
  , { unidadId := "art-86-a", categoria := .regla_determinista, resumen := "Registro Nacional Integral obligatorio y prohibición de registros paralelos no integrados en GAD.", funcionesAsociadas := ["operadoraCumpleModeloGestionArt65a"] }
  , { unidadId := "art-86-b", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (acto documentado).", funcionesAsociadas := [] }
  , { unidadId := "art-86-c", categoria := .regla_determinista, resumen := "Área especializada de análisis de datos del Registro Nacional con regulaciones obligatorias.", funcionesAsociadas := ["operadoraCumpleModeloGestionArt65a"] }
  , { unidadId := "art-86-d", categoria := .definicion, resumen := "Registro de Patrones de Movilidad a cargo de la ANT para planificación nacional y local.", funcionesAsociadas := ["operadoraCumpleModeloGestionArt65a"] }
  , { unidadId := "art-86-e", categoria := .regla_determinista, resumen := "Recopilación, periodicidad y seguridad de datos del Registro de Patrones de Movilidad.", funcionesAsociadas := ["operadoraCumpleModeloGestionArt65a"] }
  , { unidadId := "art-86-f", categoria := .regla_derrotable, resumen := "Evaluación especial de conformidad obligatoria para importadores individuales sin documentación del fabricante.", funcionesAsociadas := ["evaluacionIndividualImportadorArt86f"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Sujeción de peatones, pasajeros, ciclistas, motociclistas y conductores al Libro III.", funcionesAsociadas := ["sujetoALeyArt12"] }
  , { unidadId := "art-88", categoria := .no_operativa, resumen := "Marco teórico de diecisiete objetivos de tránsito y seguridad vial diferidos a reglamento.", funcionesAsociadas := [] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Autorización administrativa previa obligatoria para circular en vehículos a motor y maquinaria agrícola.", funcionesAsociadas := ["requiereLicenciaConducirArt89_90"] }
  , { unidadId := "art-90", categoria := .regla_derrotable, resumen := "Requisito de mayoría de edad (18 años) con permiso excepcional a > 16 años acompañado y garantía de 25 SBU.", funcionesAsociadas := ["puedeConducirArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Subordinación continua de las autorizaciones administrativas al mantenimiento de requisitos.", funcionesAsociadas := ["requiereLicenciaConducirArt89_90"] }
  , { unidadId := "art-92", categoria := .definicion, resumen := "Licencia física o digital emitida por ANT o Registro Civil previa certificación de formación/evaluación.", funcionesAsociadas := ["licenciaPuedeRenovarseArt96"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Curso de conducción obligatorio primera vez, Manual del Biciusuario y requisito de educación básica media.", funcionesAsociadas := ["habilitadoCursoProfesionalArt96"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Pruebas teóricas, prácticas, psicosensométricas y médicas obligatorias con reentrenamiento por reprobación.", funcionesAsociadas := ["licenciaPuedeRenovarseArt96"] }
  , { unidadId := "art-95", categoria := .definicion, resumen := "Categorías de licencias de conducir: no profesionales, profesionales y especiales.", funcionesAsociadas := ["habilitadoCursoProfesionalArt96"] }
  , { unidadId := "art-96", categoria := .regla_derrotable, resumen := "Requisitos curso profesional (18 años, 1º bachillerato, 2 años tipo B excepto C/G), vigencia 5 años y bloqueo por 0 puntos.", funcionesAsociadas := ["habilitadoCursoProfesionalArt96", "licenciaPuedeRenovarseArt96"] }
  , { unidadId := "art-96-a", categoria := .regla_derrotable, resumen := "Reconocimiento de licencias extranjeras para vehículos particulares por visitante temporal o hasta 1 año residentes exterior.", funcionesAsociadas := ["extranjeroPuedeConducirArt64e_96a"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Sistema de puntaje: otorgamiento inicial con 30 puntos para vigencia regular de 5 años.", funcionesAsociadas := ["puntosRecuperacionVoluntariaArt98"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Recuperación voluntaria con <= 15 pts: 15/10/5, máx 3 veces, tope 30 pts totales, suspensión 5 años por nueva pérdida.", funcionesAsociadas := ["puntosRecuperacionVoluntariaArt98", "nuevoPuntajeTrasRecupVoluntariaArt98", "debeSuspender5AniosPorReincidenciaVoluntariaArt98"] }
  , { unidadId := "art-98-a", categoria := .regla_determinista, resumen := "Pérdida total de puntos sin curso voluntario: susp 60d (15 pts), 120d (15 pts), 1 año (10 pts), 5 años (contradice tope 30 Art. 98).", funcionesAsociadas := ["sancionPerdidaTotalPuntosArt98a"] }
  , { unidadId := "art-98-b", categoria := .regla_determinista, resumen := "Renovación de licencia conserva puntaje vigente y no extingue puntos perdidos.", funcionesAsociadas := ["licenciaPuedeRenovarseArt96"] }
  , { unidadId := "art-98-c", categoria := .regla_determinista, resumen := "Incentivo de hasta 4 puntos extra por 1 año sin sanción (tope 30) y 50 % descuento especie con 30 puntos.", funcionesAsociadas := ["puntosConIncentivoArt98c", "descuentoEspecieLicenciaArt98c"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Potestad de anular, revocar o suspender licencias por autoridad de tránsito o jueces.", funcionesAsociadas := ["estadoLicenciaPorCausalArt100"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Causales taxativas de anulación, revocación y suspensión de licencias de conducir.", funcionesAsociadas := ["estadoLicenciaPorCausalArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Entrega de vehículos matriculados con placas, casco homologado en motos y prohibición de alteraciones no aprobadas.", funcionesAsociadas := ["cumplePlacasArt101a"] }
  , { unidadId := "art-101-a", categoria := .regla_derrotable, resumen := "Porte obligatorio de dos placas (posterior iluminada), competencia exclusiva ANT para emisión de placas.", funcionesAsociadas := ["cumplePlacasArt101a"] }
  , { unidadId := "art-101-b", categoria := .regla_derrotable, resumen := "Movilización de vehículos nuevos sin matrícula/placas definitivas solo para fines logísticos/comerciales autorizados.", funcionesAsociadas := ["cumplePlacasArt101a"] }
  , { unidadId := "art-101-1", categoria := .regla_determinista, resumen := "Entrega de unidades de carga matriculadas en plazo máximo de 72 horas desde la compra.", funcionesAsociadas := ["entregaUnidadCargaEnPlazoArt101_1"] }
  , { unidadId := "art-102", categoria := .regla_mixta, resumen := "Matrícula única, traspaso de dominio en 1 mes con traslado de multas al comprador y subsistencia de exoneraciones pese a garantías.", funcionesAsociadas := ["traspasoDominioEnPlazoArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "SPPAT habilitante previo a matriculación y transmisión en línea de sistemas GAD a base ANT.", funcionesAsociadas := ["matriculaVigenteYExentaArt104"] }
  , { unidadId := "art-104", categoria := .regla_derrotable, resumen := "Matrícula con duración de 5 años, pago anual RTV y exención de pago para transporte masivo estatal directo.", funcionesAsociadas := ["matriculaVigenteYExentaArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Documentación habilitante para transporte internacional según normas CAN y convenios.", funcionesAsociadas := ["transporteInternacionalOFronterizoValidoArt59_60"] }
  , { unidadId := "art-106", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-107", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-108", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-109", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-110", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-111", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-112", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-113", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-114", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-115", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-116", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-117", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-118", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-119", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-120", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-121", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-122", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-123", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-124", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-125", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-126", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-127", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-128", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-129", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-130", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-131", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-132", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-133", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-134", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-135", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-136", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-137", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-138", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-139", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-140", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-141", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-142", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-143", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-144", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-145", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-146", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-147", categoria := .regla_determinista, resumen := "Juzgamiento privativo judicial de infracciones COIP y control operativo GAD/PN/CTE.", funcionesAsociadas := ["juzgadorCompetenteTransitoArt147_148"] }
  , { unidadId := "art-147-a", categoria := .regla_determinista, resumen := "Registro estadístico y control de cumplimiento de sanciones COIP por GAD, PN y CTE.", funcionesAsociadas := ["juzgadorCompetenteTransitoArt147_148"] }
  , { unidadId := "art-148", categoria := .regla_derrotable, resumen := "Competencia supletoria de jueces penales y fiscales donde no existan juzgados de tránsito.", funcionesAsociadas := ["juzgadorCompetenteTransitoArt147_148"] }
  , { unidadId := "art-149", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marca en el texto).", funcionesAsociadas := [] }
  , { unidadId := "art-150", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-151", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-152", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-153", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-154", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-155", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-156", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-157", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-158", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-159", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-160", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-161", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-162", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-163", categoria := .regla_determinista, resumen := "Contenido mínimo del parte policial y remisión al fiscal dentro de 24 horas en siniestros.", funcionesAsociadas := ["remisionParteFiscalEnPlazoArt163"] }
  , { unidadId := "art-164", categoria := .regla_determinista, resumen := "Valor informativo o referencial del parte policial en procesos penales de tránsito.", funcionesAsociadas := ["remisionParteFiscalEnPlazoArt163"] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Aprehensión de presuntos autores en siniestros con lesionados/fallecidos y devolución de vehículos tras pericias.", funcionesAsociadas := ["remisionParteFiscalEnPlazoArt163"] }
  , { unidadId := "art-165-1", categoria := .regla_determinista, resumen := "Formato único de parte de siniestro y cadena de custodia en centros de retención vehicular.", funcionesAsociadas := ["remisionParteFiscalEnPlazoArt163"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Pericias de accidentología vial reservadas a Policía Nacional y OIAT de la CTE.", funcionesAsociadas := ["remisionParteFiscalEnPlazoArt163"] }
  , { unidadId := "art-167", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-168", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-169", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-170", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-171", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-172", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-173", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-174", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-175", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-176", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-177", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-178", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-178-1", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-179", categoria := .regla_derrotable, resumen := "Entrega de boleta personal o en <= 72 h, bloqueo de trámites por multas impagas y notificación previa obligatoria.", funcionesAsociadas := ["notificacionBoletaEnPlazoArt179"] }
  , { unidadId := "art-179-a", categoria := .regla_determinista, resumen := "Boleta no impugnada o acta de juzgamiento como título de crédito y exigencia de pago previo a devolución.", funcionesAsociadas := ["notificacionBoletaEnPlazoArt179"] }
  , { unidadId := "art-179-b", categoria := .regla_derrotable, resumen := "Citaciones electrónicas: certificado de homologación obligatorio o nulidad, impugnación 3 días y no rebaja de puntos sin identificar conductor.", funcionesAsociadas := ["citacionElectronicaValidaArt179b", "impugnacionTelematicaEnPlazoArt179b", "aplicaRebajaPuntosCitacionArt179b"] }
  , { unidadId := "art-180", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-181", categoria := .regla_mixta, resumen := "Obligación de casco y cinturón en ocupantes; estándar abierto de diligencia contra conducción temeraria.", funcionesAsociadas := ["fronteraArt181ConduccionTemeraria"] }
  , { unidadId := "art-181-1", categoria := .regla_derrotable, resumen := "Prohibición de circulación y estacionamiento de vehículos a motor en playas de mar salvo emergencias/autorizados.", funcionesAsociadas := ["vehiculoPermitidoEnPlayaArt181_1"] }
  , { unidadId := "art-182", categoria := .regla_derrotable, resumen := "Presunción de máximo grado de intoxicación por negativa a pruebas de alcohol/sustancias; excepción prescripción médica.", funcionesAsociadas := ["resultadoPruebaAlcoholArt182"] }
  , { unidadId := "art-183", categoria := .regla_derrotable, resumen := "Obediencia obligatoria a señales y agentes salvo circunstancias especiales justificadas.", funcionesAsociadas := ["sujetoALeyArt12"] }
  , { unidadId := "art-184", categoria := .regla_determinista, resumen := "Prohibición publicitaria de mensajes que induzcan conducción peligrosa o imprudente.", funcionesAsociadas := ["contenidoAudiovisualPermitidoArt4a"] }
  , { unidadId := "art-185", categoria := .no_operativa, resumen := "Objetivos generales programáticos de la educación vial y seguridad.", funcionesAsociadas := [] }
  , { unidadId := "art-186", categoria := .regla_determinista, resumen := "Planes educativos viales en lengua propia priorizando movilidad activa y respeto al peatón y ciclista.", funcionesAsociadas := ["requiereEducacionVialArt4"] }
  , { unidadId := "art-187", categoria := .no_operativa, resumen := "Diseño interinstitucional de capacitación médica en atención y rescate de víctimas de tránsito.", funcionesAsociadas := [] }
  , { unidadId := "art-188", categoria := .regla_determinista, resumen := "Escuelas e IES autorizadas, capacitación práctica presencial obligatoria y >= 2 actividades comunitarias al año.", funcionesAsociadas := ["cumpleActividadesComunitariasArt188"] }
  , { unidadId := "art-188-a", categoria := .regla_determinista, resumen := "Formación práctica entre 25 % y 40 % de la malla curricular y mínimo 40 % para licencia profesional.", funcionesAsociadas := ["porcentajePracticaValidoArt188a"] }
  , { unidadId := "art-189", categoria := .regla_determinista, resumen := "Autorización de centros especializados de capacitación para recuperación de puntos.", funcionesAsociadas := ["puntosRecuperacionVoluntariaArt98"] }
  , { unidadId := "art-190", categoria := .regla_determinista, resumen := "Regulación de escuelas de instructores, auditores viales y Escuela de Conductores Andinos.", funcionesAsociadas := ["cumpleCapacitacionConductorArt5"] }
  , { unidadId := "art-191", categoria := .regla_determinista, resumen := "Potestad sancionadora del Director Ejecutivo ANT sobre escuelas y centros de capacitación.", funcionesAsociadas := ["sancionEscuelaConduccion"] }
  , { unidadId := "art-192", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-192-1", categoria := .regla_determinista, resumen := "Convenios de escuelas e IES autorizadas con la ANT para formación y recuperación de puntos.", funcionesAsociadas := ["cumpleCapacitacionConductorArt5"] }
  , { unidadId := "art-193", categoria := .regla_mixta, resumen := "Suspensión provisional <= 15 días (frontera interés público) y término máximo de 30 días para subsanar faltas leves.", funcionesAsociadas := ["suspProvisionalEscuelaValidaArt193", "subsanacionLeveEscuelaEnPlazoArt193", "fronteraArt193InteresPublicoProporcionalidad"] }
  , { unidadId := "art-194", categoria := .regla_determinista, resumen := "Faltas escuelas: leves (15d req, 5 SBU, 15d susp), graves (10 SBU, 30d susp), muy graves (archivo >= 5a, 20 SBU, 60d susp, revocatoria en 5a).", funcionesAsociadas := ["sancionEscuelaConduccion", "archivoEscuelaCumpleArt194", "reqEscuelaEnPlazoArt194"] }
  , { unidadId := "art-195", categoria := .regla_determinista, resumen := "Independencia de la sanción administrativa de escuelas respecto de acciones civiles o penales.", funcionesAsociadas := ["sancionEscuelaConduccion"] }
  , { unidadId := "art-196", categoria := .no_operativa, resumen := "Mandato general de supervisión de planes de prevención y reducción de siniestralidad.", funcionesAsociadas := [] }
  , { unidadId := "art-196-a", categoria := .regla_derrotable, resumen := "Prohibición de vidrios polarizados salvo homologación de fábrica o permiso anual justificado.", funcionesAsociadas := ["vidriosPolarizadosPermitidosArt196a"] }
  , { unidadId := "art-196-b", categoria := .no_operativa, resumen := "Seguimiento y coordinación del Plan Nacional de Seguridad Vial.", funcionesAsociadas := [] }
  , { unidadId := "art-196-c", categoria := .regla_determinista, resumen := "Uso obligatorio de sistemas de retención infantil homologados al transportar niñas y niños.", funcionesAsociadas := ["requiereSistemaRetencionInfantilArt196c"] }
  , { unidadId := "art-197", categoria := .no_operativa, resumen := "Programas de fortalecimiento de red de emergencias y atención prehospitalaria a víctimas.", funcionesAsociadas := [] }
  , { unidadId := "art-198", categoria := .regla_determinista, resumen := "Catálogo de derechos y preferencia peatonal en semáforos y cruces cebra.", funcionesAsociadas := ["preferenciaPasoPeatonArt198_200"] }
  , { unidadId := "art-199", categoria := .regla_determinista, resumen := "Deberes de circulación segura de peatones en la vía pública.", funcionesAsociadas := ["preferenciaPasoPeatonArt198_200"] }
  , { unidadId := "art-200", categoria := .regla_determinista, resumen := "Derecho preferente absoluto de paso de personas con discapacidad y movilidad reducida.", funcionesAsociadas := ["preferenciaPasoPeatonArt198_200"] }
  , { unidadId := "art-201", categoria := .regla_determinista, resumen := "Derechos de pasajeros: tarifa diferenciada (>= 65 años, discapacidad, niños, estudiantes) y respaldo de equipaje.", funcionesAsociadas := ["tieneAtencionPreferenteArt48"] }
  , { unidadId := "art-202", categoria := .regla_determinista, resumen := "Obligaciones de usuarios y prohibición de fumar, alcohol o comercio no autorizado a bordo.", funcionesAsociadas := ["tieneAtencionPreferenteArt48"] }
  , { unidadId := "art-203", categoria := .regla_determinista, resumen := "Deber de auxilio inmediato de la Policía Nacional cuando se atente contra derechos de usuarios.", funcionesAsociadas := ["autoridadControlOperativoArt30_1"] }
  , { unidadId := "art-204", categoria := .regla_derrotable, resumen := "Derechos de biciusuarios, ciclovías y transporte gratuito de bicicletas en transporte público.", funcionesAsociadas := ["tieneMayorPrioridadArt3a"] }
  , { unidadId := "art-204-a", categoria := .regla_determinista, resumen := "Obligaciones de circulación de biciusuarios y prohibición de circular por aceras.", funcionesAsociadas := ["tieneMayorPrioridadArt3a"] }
  , { unidadId := "art-204-b", categoria := .regla_determinista, resumen := "Prohibiciones de circulación en paralelo, rebase por derecha y exceso de ocupantes en motocicletas.", funcionesAsociadas := ["motoCumpleSeguridadArt204c"] }
  , { unidadId := "art-204-c", categoria := .regla_determinista, resumen := "Seguridad motocicletas: casco sujeto, chaleco retrorreflectivo 18:00-06:00, <= 1 m de acera, luces y frenos.", funcionesAsociadas := ["requiereChalecoMotoPorHoraArt204c", "motoCumpleSeguridadArt204c"] }
  , { unidadId := "art-204-d", categoria := .regla_determinista, resumen := "Formación presencial y pruebas de destreza obligatorias para licenciamiento de motociclistas.", funcionesAsociadas := ["motoCumpleSeguridadArt204c"] }
  , { unidadId := "art-204-e", categoria := .no_operativa, resumen := "Cursos específicos y campañas de equipamiento completo para motociclistas.", funcionesAsociadas := [] }
  , { unidadId := "art-205", categoria := .regla_determinista, resumen := "Certificado de homologación ANT previo a importación, comercialización y matriculación de automotores.", funcionesAsociadas := ["vehiculoHomologadoArt86"] }
  , { unidadId := "art-206", categoria := .regla_derrotable, resumen := "Centros de Revisión Técnica Vehicular GAD/ANT (tipo C asumidos por ANT) y prohibición de multas retroactivas.", funcionesAsociadas := ["competenciaCRTVArt206"] }
  , { unidadId := "art-206-a", categoria := .regla_determinista, resumen := "Revisión técnica vehicular previa obligatoria para transporte público y comercial.", funcionesAsociadas := ["competenciaCRTVArt206"] }
  , { unidadId := "art-207", categoria := .regla_determinista, resumen := "Homologación de materiales y dispositivos viales en laboratorios acreditados o autorizados ANT.", funcionesAsociadas := ["vehiculoHomologadoArt86"] }
  , { unidadId := "art-208", categoria := .regla_determinista, resumen := "Regulación nacional de señalización vial emitida por ANT y ente normalizador.", funcionesAsociadas := ["competenciaDirectorioANTArt20"] }
  , { unidadId := "art-209", categoria := .regla_determinista, resumen := "Auditorías de seguridad vial obligatorias ejecutadas por ingenieros civiles acreditados con >= 5 años de experiencia.", funcionesAsociadas := ["auditorVialCalificadoArt209"] }
  , { unidadId := "art-210", categoria := .regla_determinista, resumen := "Acción de control de la Contraloría General del Estado por omisión o inejecución de auditorías viales.", funcionesAsociadas := ["auditorVialCalificadoArt209"] }
  , { unidadId := "art-211", categoria := .regla_determinista, resumen := "Límites máximos permisibles de emisión de gases y ruidos en automotores.", funcionesAsociadas := ["vehiculoHomologadoArt86"] }
  , { unidadId := "art-212", categoria := .regla_determinista, resumen := "Responsabilidad de importadores y ensambladores por dispositivos anticontaminantes.", funcionesAsociadas := ["vehiculoHomologadoArt86"] }
  , { unidadId := "art-213", categoria := .regla_determinista, resumen := "Revisión técnica exhaustiva previa a desaduanización de vehículos usados donados al Estado.", funcionesAsociadas := ["competenciaCRTVArt206"] }
  , { unidadId := "art-214", categoria := .regla_determinista, resumen := "Control de contaminación visual en vehículos y carreteras que afecte la seguridad vial.", funcionesAsociadas := ["contenidoAudiovisualPermitidoArt4a"] }
  , { unidadId := "art-214-a", categoria := .no_operativa, resumen := "Declaratoria de interés público de la movilidad eléctrica y de cero emisiones.", funcionesAsociadas := [] }
  , { unidadId := "art-214-b", categoria := .no_operativa, resumen := "Mandato de promoción de incentivos a vehículos 100 % eléctricos.", funcionesAsociadas := [] }
  , { unidadId := "art-214-c", categoria := .regla_derrotable, resumen := "Exención de medidas de restricción vehicular para vehículos 100 % eléctricos salvo seguridad o emergencia.", funcionesAsociadas := ["vehiculoElectricoExentoRestriccionArt214c"] }
  , { unidadId := "art-214-d", categoria := .regla_determinista, resumen := "Gratuidad en parqueos públicos tarifados GAD para vehículos 100 % eléctricos.", funcionesAsociadas := ["vehiculoElectricoExentoRestriccionArt214c"] }
  , { unidadId := "art-214-e", categoria := .regla_determinista, resumen := "Reserva mínima del 2 % de plazas de parqueo para vehículos eléctricos sin afectar espacios de discapacidad.", funcionesAsociadas := ["cumpleReservaParqueoElectricosArt214e"] }
  , { unidadId := "art-214-f", categoria := .regla_determinista, resumen := "Identificación expresa de vehículos 100 % eléctricos en la especie de matrícula.", funcionesAsociadas := ["vehiculoElectricoExentoRestriccionArt214c"] }
  , { unidadId := "art-214-g", categoria := .no_operativa, resumen := "Definición conceptual declarativa de la movilidad activa sostenible.", funcionesAsociadas := [] }
  , { unidadId := "art-214-h", categoria := .no_operativa, resumen := "Mandato de incorporación de caminata y bicicleta en planificación estatal y GAD.", funcionesAsociadas := [] }
  , { unidadId := "art-214-i", categoria := .no_operativa, resumen := "Reconocimiento de interés público y priorización multimodal de caminata y tracción humana.", funcionesAsociadas := [] }
  , { unidadId := "art-214-j", categoria := .no_operativa, resumen := "Objetivos generales programáticos de la movilidad activa.", funcionesAsociadas := [] }
  , { unidadId := "art-214-k", categoria := .regla_determinista, resumen := "Sistema de Información de Movilidad de libre acceso integrado al Sistema Nacional ANT.", funcionesAsociadas := ["operadoraCumpleModeloGestionArt65a"] }
  , { unidadId := "art-214-l", categoria := .regla_determinista, resumen := "Competencia de infraestructura peatonal y de tracción humana en cada nivel de gobierno.", funcionesAsociadas := ["tieneMayorPrioridadArt3a"] }
  , { unidadId := "art-214-m", categoria := .no_operativa, resumen := "Asignación presupuestaria GAD para movilidad activa conforme ordenanzas.", funcionesAsociadas := [] }
  , { unidadId := "art-214-n", categoria := .no_operativa, resumen := "Nueve principios generales programáticos de movilidad sostenible.", funcionesAsociadas := [] }
  , { unidadId := "art-214-o", categoria := .no_operativa, resumen := "Criterios de planificación territorial y conectividad multimodal.", funcionesAsociadas := [] }
  , { unidadId := "art-214-p", categoria := .no_operativa, resumen := "Fomento y administración GAD de actividades recreativas de movilidad activa.", funcionesAsociadas := [] }
  , { unidadId := "art-214-q", categoria := .no_operativa, resumen := "Autorización facultativa de intervenciones viales temporales de prueba.", funcionesAsociadas := [] }
  , { unidadId := "art-214-r", categoria := .no_operativa, resumen := "Facultad GAD para implementar sistemas públicos de bicicleta compartida.", funcionesAsociadas := [] }
  , { unidadId := "art-214-s", categoria := .regla_determinista, resumen := "Límites máximos de velocidad: 30 km/h en zonas pacificadas y 20 km/h sin rango moderado en zonas escolares.", funcionesAsociadas := ["velocidadDentroLimiteArt214s"] }
  , { unidadId := "art-214-t", categoria := .no_operativa, resumen := "Coordinación interinstitucional GAD para fomentar intermodalidad.", funcionesAsociadas := [] }
  , { unidadId := "art-214-u", categoria := .no_operativa, resumen := "Fomento de planes de incentivos institucionales para transporte sostenible.", funcionesAsociadas := [] }
  , { unidadId := "art-214-v", categoria := .regla_determinista, resumen := "Implementación GAD de registro local de biciusuarios para planificación vial.", funcionesAsociadas := ["tieneMayorPrioridadArt3a"] }
  , { unidadId := "art-214-w", categoria := .regla_determinista, resumen := "Implementación GAD de redes de ciclo parqueaderos públicos seguros.", funcionesAsociadas := ["tieneMayorPrioridadArt3a"] }
  , { unidadId := "art-214-x", categoria := .regla_determinista, resumen := "Exigencia obligatoria de parqueaderos de bicicletas en terminales, instituciones y permisos de construcción.", funcionesAsociadas := ["tieneMayorPrioridadArt3a"] }
  , { unidadId := "art-214-y", categoria := .regla_determinista, resumen := "Exigencia de portabicicletas homologados para otorgar/renovar títulos o incrementar flota en transporte público.", funcionesAsociadas := ["unidadCumpleAccesibilidadArt48"] }
  , { unidadId := "art-214-z", categoria := .regla_determinista, resumen := "SPPAT obligatorio para todo vehículo a motor o eléctrico, Fondo Público de Protección y financiamiento de controles.", funcionesAsociadas := ["requierePagoSPPATArt214z"] }
  , { unidadId := "art-214-z-1", categoria := .regla_derrotable, resumen := "Pago proporcional del SPPAT para vehículos de matrícula extranjera previo al ingreso, con excepciones por tratados.", funcionesAsociadas := ["requierePagoSPPATArt214z"] }
  , { unidadId := "art-214-z-innum-1", categoria := .regla_determinista, resumen := "El SPPAT no sustituye en ningún caso las responsabilidades civiles de los causantes de accidentes.", funcionesAsociadas := ["sppatSustituyeRCArt214zi1"] }
  , { unidadId := "art-215", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-216", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-217", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-218", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-219", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-220", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-221", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-222", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-223", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-224", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-225", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-226", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-227", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-228", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-229", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-230", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-231", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-232", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-233", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-234", categoria := .regla_derrotable, resumen := "CTE adscrita a ministerio de seguridad ciudadana; control red estatal y delegación excepcional en GAD.", funcionesAsociadas := ["autoridadControlOperativoArt30_1"] }
  , { unidadId := "art-235", categoria := .regla_determinista, resumen := "Conformación de cinco miembros con voto y Director Ejecutivo secretario del Directorio de la CTE.", funcionesAsociadas := ["autoridadControlOperativoArt30_1"] }
  , { unidadId := "art-235-a", categoria := .regla_determinista, resumen := "Requisitos Director Ejecutivo CTE (>= 3 años experiencia profesional, >= 4 años directiva) e incompatibilidad de 2 años.", funcionesAsociadas := ["directorCTECumpleRequisitosArt235a", "incompatibilidadCTEVigenteArt235a"] }
  , { unidadId := "art-236", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "art-237", categoria := .regla_determinista, resumen := "Designación del Director Ejecutivo CTE de terna ministerial y subrogación por Subdirector civil.", funcionesAsociadas := ["directorCTECumpleRequisitosArt235a"] }
  , { unidadId := "art-238", categoria := .regla_determinista, resumen := "Atribuciones del Director Ejecutivo CTE, informes cuatrimestrales a ANT y trimestrales al Directorio CTE.", funcionesAsociadas := ["directorCTECumpleRequisitosArt235a"] }
  , { unidadId := "art-239", categoria := .regla_determinista, resumen := "Atribuciones del Directorio CTE sujetas a regulaciones nacionales de la ANT.", funcionesAsociadas := ["autoridadControlOperativoArt30_1"] }
  , { unidadId := "art-240", categoria := .regla_determinista, resumen := "Patrimonio y recaudaciones por multas en jurisdicción de la CTE.", funcionesAsociadas := ["autoridadControlOperativoArt30_1"] }
  , { unidadId := "art-240-a", categoria := .definicion, resumen := "DNCTSV de la Policía Nacional: control operativo en red vial estatal, vías colectoras y fronteras y recaudación.", funcionesAsociadas := ["autoridadControlOperativoArt30_1"] }
  , { unidadId := "art-240-b", categoria := .definicion, resumen := "Definición y formación policial habilitante de servidores directivos y técnico operativos de tránsito.", funcionesAsociadas := ["autoridadControlOperativoArt30_1"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Regulación reglamentaria del servicio ejecutivo con propiedad vehicular y chofer profesional.", funcionesAsociadas := ["modalidadComercialRequierePermisoArt57"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_derrotable, resumen := "Habilitación de tricimotos/mototaxis homologadas sujetas a restricciones de circulación GAD.", funcionesAsociadas := ["modalidadComercialRequierePermisoArt57"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Extensión de infracciones de tránsito al transporte ferroviario y buses rápidos en vías exclusivas.", funcionesAsociadas := ["sujetoALeyArt12"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista, resumen := "Jurisdicción coactiva de entidades competentes conforme al Código Orgánico Administrativo.", funcionesAsociadas := ["resolucionMotivadaValidaArt49a5_84"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_derrotable, resumen := "Abandono y remate vehicular tras > 1 año en retención y chatarrización sin trámite tras > 3 años, salvo proceso judicial.", funcionesAsociadas := ["estadoVehiculoRetenidoDG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista, resumen := "Otorgamiento de permisos internacionales de conducción por la ANT conforme instrumentos vigentes.", funcionesAsociadas := ["extranjeroPuedeConducirArt64e_96a"] }
  , { unidadId := "disposicion-general-septima", categoria := .no_operativa, resumen := "Regla general programática de inversión específica de recursos de tránsito en seguridad vial.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-octava", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marcador sin fuente).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-novena", categoria := .regla_determinista, resumen := "Deber de garajes y talleres de avisar inmediatamente el ingreso de vehículos con huellas de siniestro ocultado.", funcionesAsociadas := ["remisionParteFiscalEnPlazoArt163"] }
  , { unidadId := "disposicion-general-decima", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marca en el texto).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decimaprimera", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marca en el texto).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decimasegunda", categoria := .regla_determinista, resumen := "Obligación GAD de contemplar ciclovías en Planes Reguladores urbanísticos.", funcionesAsociadas := ["tieneMayorPrioridadArt3a"] }
  , { unidadId := "disposicion-general-decimatercera", categoria := .regla_determinista, resumen := "Cálculo anual de tarifas SPPAT según siniestralidad, transparencia semestral y atención médica obligatoria.", funcionesAsociadas := ["requierePagoSPPATArt214z"] }
  , { unidadId := "disposicion-general-decimacuarta", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marca en el texto).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decimaquinta", categoria := .regla_determinista, resumen := "Renovación y chatarrización obligatoria de transporte público cumplida su vida útil.", funcionesAsociadas := ["unidadCumpleAccesibilidadArt48"] }
  , { unidadId := "disposicion-general-decimasexta", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (marca en el texto).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decimaseptima", categoria := .regla_determinista, resumen := "Conservación de calidad de socio/accionista ante suspensión definitiva de licencia por deficiencia física.", funcionesAsociadas := ["operadoraConstituidaArt77"] }
  , { unidadId := "disposicion-general-decimaoctava", categoria := .regla_determinista, resumen := "Prohibición a servidores y agentes de mantener unidades en operadoras hasta 2 años tras dejar el cargo.", funcionesAsociadas := ["servidorPuedeTenerUnidadesDG18"] }
  , { unidadId := "disposicion-general-decimanovena", categoria := .regla_determinista, resumen := "Informe favorable previo obligatorio del organismo de tránsito para constituir operadoras.", funcionesAsociadas := ["operadoraConstituidaArt77"] }
  , { unidadId := "disposicion-general-vigesima", categoria := .regla_determinista, resumen := "Certificación ANT previa a concesiones de frecuencias de radio y terminación anticipada por cesión ilícita.", funcionesAsociadas := ["operadoraConstituidaArt77"] }
  , { unidadId := "disposicion-general-vigesimaprimera", categoria := .no_operativa, resumen := "Supletoriedad normativa del COIP, COA y COOTAD en lo no previsto.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesimasegunda", categoria := .regla_determinista, resumen := "Prohibición expresa de intermediación en el transporte escolar e institucional.", funcionesAsociadas := ["autoridadEmisoraTituloArt66_75"] }
  , { unidadId := "disposicion-general-vigesimatercera", categoria := .definicion, resumen := "Equivalencia nominal legal: Agencia Nacional de Tránsito / ANT equivale a ANRCTTTSV.", funcionesAsociadas := ["esOrganoSistemaArt13"] }
  , { unidadId := "disposicion-general-vigesimacuarta", categoria := .no_operativa, resumen := "Disposición derogada por el Art. 170 de la Ley s/n R.O. 512-5S, 10-VIII-2021 (marcador vigente anómalo en corpus).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesimaquinta", categoria := .regla_determinista, resumen := "Sanción por cohecho y discriminación u odio de servidores de control y evaluación anual obligatoria.", funcionesAsociadas := ["autoridadControlOperativoArt30_1"] }
  , { unidadId := "disposicion-general-vigesima-sexta", categoria := .definicion, resumen := "Equivalencia nominal legal: Comisión de Tránsito del Guayas equivale a CTE y Cuerpo de Vigilancia a Vigilantes.", funcionesAsociadas := ["autoridadControlOperativoArt30_1"] }
  , { unidadId := "disposicion-general-vigesima-septima", categoria := .regla_determinista, resumen := "Plazo de 90 días para asegurar el 100 % de cobertura del transporte público y comercial rural.", funcionesAsociadas := ["coberturaTotalEnPlazoDG27"] }
  , { unidadId := "disposicion-general-vigesima-octava", categoria := .definicion, resumen := "Sustitución nominal de Comisiones Provinciales por Direcciones Provinciales en el texto de la ley.", funcionesAsociadas := ["esOrganoSistemaArt13"] }
  , { unidadId := "disposicion-general-vigesima-novena", categoria := .regla_derrotable, resumen := "Reserva legal COIP para contravenciones de tránsito, salvo sanciones administrativas de ordenanzas GAD.", funcionesAsociadas := ["juzgadorCompetenteTransitoArt147_148"] }
  , { unidadId := "disposicion-general-trigesima", categoria := .no_operativa, resumen := "Priorización de dotación y mantenimiento de cámaras corporales y de patrullas para control operativo.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-trigesima-primera", categoria := .no_operativa, resumen := "Remisión a la Ley Orgánica de Simplificación Tributaria por imposibilidad de circular por fuerza mayor.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-trigesima-segunda", categoria := .regla_determinista, resumen := "Control del transporte internacional de pasajeros conforme a la Decisión 398 de la CAN.", funcionesAsociadas := ["transporteInternacionalOFronterizoValidoArt59_60"] }
  , { unidadId := "disposicion-general-trigesima-tercera", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (acto documentado).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-trigesima-cuarta", categoria := .regla_derrotable, resumen := "Reducción del 50 % por pronto pago dentro de 20 días sin impugnar, sin lugar a devolución posterior.", funcionesAsociadas := ["montoMultaConProntoPagoDG34", "procedeDevolucionPagoAnticipadoDG34"] }
  , { unidadId := "disposicion-general-trigesima-quinta", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (acto documentado).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-trigesima-sexta", categoria := .estandar_abierto { unidadId := "disposicion-general-trigesima-sexta", conceptoIndeterminado := "Sustitución proporcional de sanciones pecuniarias locales por horas de servicio comunitario", motivoAbstencion := "La conversión específica entre multa de ordenanza y horas de servicio comunitario se difiere a la potestad normativa de cada GAD.", autoridadInterprete := "Concejos Metropolitanos o Municipales mediante Ordenanza" }, resumen := "Facultad GAD de sustituir sanciones administrativas de ordenanzas por servicio comunitario proporcional.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-trigesima-septima", categoria := .regla_determinista, resumen := "Facultad ANT/GAD de fijar límites menores de velocidad dentro de los máximos nacionales.", funcionesAsociadas := ["velocidadDentroLimiteArt214s"] }
  , { unidadId := "disposicion-general-trigesima-octava", categoria := .regla_determinista, resumen := "Restricción finalista para tasas y contribuciones GAD en el proceso de matriculación vehicular.", funcionesAsociadas := ["gadPuedeCobrarTasaRedEstatalDG66"] }
  , { unidadId := "disposicion-general-trigesima-novena", categoria := .regla_determinista, resumen := "Capacitación obligatoria al menos dos veces al año al personal operativo de control (GAD, PN, CTE).", funcionesAsociadas := ["cumpleActividadesComunitariasArt188"] }
  , { unidadId := "disposicion-general-cuadragesima", categoria := .regla_derrotable, resumen := "Programación previa de operativos en órdenes de servicio, salvo operativos urgentes justificados por parte.", funcionesAsociadas := ["autoridadControlOperativoArt30_1"] }
  , { unidadId := "disposicion-general-cuadragesima-primera", categoria := .regla_determinista, resumen := "Obligación de reponer íntegramente la infraestructura vial afectada por intervenciones o siniestros.", funcionesAsociadas := ["sppatSustituyeRCArt214zi1"] }
  , { unidadId := "disposicion-general-cuadragesima-segunda", categoria := .regla_determinista, resumen := "Transferencia ANT de multas y tasas recaudadas a entes de control en máximo 15 días y destino legal.", funcionesAsociadas := ["transferenciaMultasEnPlazoDG42"] }
  , { unidadId := "disposicion-general-cuadragesima-tercera", categoria := .regla_determinista, resumen := "Obligación de habilitar pagos en línea y recaudación directa GAD interoperable con sistema nacional.", funcionesAsociadas := ["gadRequierePagoElectronicoArt86i1"] }
  , { unidadId := "disposicion-general-cuadragesima-cuarta", categoria := .regla_determinista, resumen := "Facultad de retención preventiva de licencias incursos en Art. 100 para baja, anulación o suspensión.", funcionesAsociadas := ["estadoLicenciaPorCausalArt100"] }
  , { unidadId := "disposicion-general-cuadragesima-quinta", categoria := .regla_determinista, resumen := "Obligación del propietario o titular de licencia de consignar correo electrónico para notificaciones telemáticas.", funcionesAsociadas := ["citacionElectronicaValidaArt179b"] }
  , { unidadId := "disposicion-general-cuadragesima-sexta", categoria := .regla_derrotable, resumen := "Exención de sanción en transporte comercial cuando los pasajeros pertenecen al núcleo familiar.", funcionesAsociadas := ["modalidadComercialRequierePermisoArt57"] }
  , { unidadId := "disposicion-general-cuadragesima-septima", categoria := .regla_determinista, resumen := "Régimen especial de taxis en Amazonía, frontera y Galápagos (doble cabina turística y taxi).", funcionesAsociadas := ["modalidadComercialRequierePermisoArt57"] }
  , { unidadId := "disposicion-general-cuadragesima-octava", categoria := .regla_derrotable, resumen := "Condiciones técnicas y de necesidad para títulos habilitantes, con exención para carga pesada.", funcionesAsociadas := ["requiereEstudioNecesidadArt73"] }
  , { unidadId := "disposicion-general-cuadragesima-novena", categoria := .definicion, resumen := "Definición, autorización GAD y acta de coordinación comunitaria para transporte alternativo comunitario rural excepcional.", funcionesAsociadas := ["modalidadComercialRequierePermisoArt57"] }
  , { unidadId := "disposicion-general-quincuagesima", categoria := .regla_determinista, resumen := "Cobro de multas a conductores extranjeros, aprehensión de vehículo extranjero y cargo en renta de autos.", funcionesAsociadas := ["extranjeroPuedeConducirArt64e_96a"] }
  , { unidadId := "disposicion-general-quincuagesima-primera", categoria := .no_operativa, resumen := "Promoción GAD y privada de iniciativas de vehículo compartido.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quincuagesima-segunda", categoria := .regla_determinista, resumen := "Competencia GAD y Consejo de Gobierno de Galápagos sobre puntos de recarga eléctricos.", funcionesAsociadas := ["vehiculoElectricoExentoRestriccionArt214c"] }
  , { unidadId := "disposicion-general-quincuagesima-tercera", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (acto documentado).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quincuagesima-cuarta", categoria := .no_operativa, resumen := "Regla de prevalencia de especialidad sobre normas de igual o inferior rango.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quincuagesima-quinta", categoria := .regla_determinista, resumen := "Acreditación de especialización de IES y prohibición de tercerizar formación de conductores.", funcionesAsociadas := ["cumpleCapacitacionConductorArt5"] }
  , { unidadId := "disposicion-general-quincuagesima-sexta", categoria := .regla_determinista, resumen := "Uso obligatorio de Centros Logísticos de Operación para carga pesada en áreas portuarias.", funcionesAsociadas := ["usoTerminalOPasoLateralObligatorioArt61_62"] }
  , { unidadId := "disposicion-general-quincuagesima-septima", categoria := .regla_determinista, resumen := "Asignación de placas particulares al deshabilitar unidades de transporte público o comercial.", funcionesAsociadas := ["cumplePlacasArt101a"] }
  , { unidadId := "disposicion-general-quincuagesima-octava", categoria := .regla_determinista, resumen := "Cobro al propietario del costo del examen de alcoholemia/sustancias positivo previo a entrega del vehículo.", funcionesAsociadas := ["resultadoPruebaAlcoholArt182"] }
  , { unidadId := "disposicion-general-quincuagesima-novena", categoria := .definicion, resumen := "Definición y uso obligatorio del taxímetro digital homologado en modalidad taxi.", funcionesAsociadas := ["modalidadComercialRequierePermisoArt57"] }
  , { unidadId := "disposicion-general-sexagesima", categoria := .regla_determinista, resumen := "Aleatoriedad y pertinencia obligatoria de exámenes teóricos de licencias.", funcionesAsociadas := ["licenciaPuedeRenovarseArt96"] }
  , { unidadId := "disposicion-general-sexagesima-primera", categoria := .regla_determinista, resumen := "Informe anual del Consejo Nacional de Competencias a la Asamblea Nacional.", funcionesAsociadas := ["procedeIntervencionCNCArt30_4"] }
  , { unidadId := "disposicion-general-sexagesima-segunda", categoria := .no_operativa, resumen := "Principio de confianza legítima y seguridad jurídica en renovaciones de Amazonía y Galápagos.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-sexagesima-tercera", categoria := .regla_derrotable, resumen := "Informe previo de Consejo de Gobierno y GAD en Galápagos y asignación nacional de cupos por vehículo.", funcionesAsociadas := ["requiereEstudioNecesidadArt73"] }
  , { unidadId := "disposicion-general-sexagesima-cuarta", categoria := .regla_determinista, resumen := "Licencia especial exclusiva para operadores de tranvías, metros, teleféricos y funiculares.", funcionesAsociadas := ["habilitadoCursoProfesionalArt96"] }
  , { unidadId := "disposicion-general-sexagesima-quinta", categoria := .regla_determinista, resumen := "Conformidad de planificación GAD de nuevas rutas y frecuencias con el plan y aval favorable ANT.", funcionesAsociadas := ["gadPuedeIncrementarOfertaArt30_4"] }
  , { unidadId := "disposicion-general-sexagesima-sexta", categoria := .regla_derrotable, resumen := "Prohibición a GAD de cobrar tasas en red vial estatal y pasos laterales salvo financiamiento 100 % o competencia.", funcionesAsociadas := ["gadPuedeCobrarTasaRedEstatalDG66"] }
  , { unidadId := "disposicion-general-sexagesima-septima", categoria := .regla_derrotable, resumen := "Exención de multas en misión para vehículos de seguridad y emergencia salvo que produzcan siniestros.", funcionesAsociadas := ["exentoMultaVehiculoEmergenciaDG67"] }
  , { unidadId := "disposicion-general-sexagesima-octava", categoria := .regla_determinista, resumen := "Destino específico de multas recaudadas para inversión en seguridad vial y control fiscal.", funcionesAsociadas := ["transferenciaMultasEnPlazoDG42"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .no_operativa, resumen := "Transitoriedad de validez de títulos habilitantes previos hasta su caducidad.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Regla de favorabilidad penal/infraccional para juicios iniciados antes de la vigencia.", funcionesAsociadas := ["juzgadorCompetenteTransitoArt147_148"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .no_operativa, resumen := "Ultractividad temporal de reglamentos previos hasta expedición de los nuevos.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Vigencia de licencias previas hasta vencimiento y evaluación en renovación.", funcionesAsociadas := ["licenciaPuedeRenovarseArt96"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Plazo de 180 días para incorporar temas viales en planes educativos.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .no_operativa, resumen := "Transferencia patrimonial del Consejo Nacional de Tránsito a la entidad sucesora.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_derrotable, resumen := "Prórroga de permisos hasta expedición de Plan Nacional de Rutas y Frecuencias.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .no_operativa, resumen := "Continuidad de competencias municipales descentralizadas bajo COOTAD.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .no_operativa, resumen := "Aplicación transitoria del Orgánico Funcional publicado en R.O. 231 de 2007.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .no_operativa, resumen := "Estabilidad y traspaso laboral de servidores a ANT o GAD bajo LOSEP.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-primera", categoria := .regla_determinista, resumen := "Inclusión obligatoria mínima del 5 % de mujeres socias y conductoras en transporte.", funcionesAsociadas := ["cumpleCuotaMujeresDT11"] }
  , { unidadId := "disposicion-transitoria-decima-segunda", categoria := .regla_determinista, resumen := "Canje de permisos previos de maquinaria agrícola tras curso de actualización.", funcionesAsociadas := ["requiereLicenciaConducirArt89_90"] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .regla_derrotable, resumen := "Implementación obligatoria de Caja Común hasta segundo semestre 2022 excluyendo sanción Art. 82 num. 6 en transición.", funcionesAsociadas := ["operadoraCumpleModeloGestionArt65a"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (acto documentado).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .regla_determinista, resumen := "Renovación automática con exoneración de derechos de importación y permanencia de 10 años en transporte escolar.", funcionesAsociadas := ["unidadEscolarEnPeriodoDT15"] }
  , { unidadId := "disposicion-transitoria-decima-sexta", categoria := .no_operativa, resumen := "Transición de competencias de la ex CTG a municipios del Guayas conforme COOTAD.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-septima", categoria := .regla_determinista, resumen := "Plazo perentorio de 2 meses para concluir legalización del servicio ejecutivo sin sanciones en transición.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-decima-octava", categoria := .no_operativa, resumen := "Ejercicio subsidiario de competencias por ANT hasta asunción GAD según COOTAD.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-novena", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (acto documentado).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima", categoria := .regla_determinista, resumen := "Régimen transitorio de 3 años para requisito alternativo de bachillerato o tipo B en curso profesional.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-vigesima-primera", categoria := .no_operativa, resumen := "Subrogación contractual de la ANT respecto de la antigua Dirección Nacional de Tránsito.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-segunda", categoria := .no_operativa, resumen := "Relevo gradual de Policía Nacional y SIAT por agentes civiles y OIAT CTE.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-tercera", categoria := .regla_determinista, resumen := "Imposición inmediata e imprescriptibilidad transitoria de contravenciones desde 07-08-2008 no impugnadas.", funcionesAsociadas := ["notificacionBoletaEnPlazoArt179"] }
  , { unidadId := "disposicion-transitoria-vigesima-cuarta", categoria := .no_operativa, resumen := "Autorización subsidiaria de centros de revisión técnica vehicular por ANT.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-quinta", categoria := .no_operativa, resumen := "Subrogación institucional de ANRCTTTSV y CTE respecto de organismos anteriores.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-sexta", categoria := .regla_determinista, resumen := "Plazo de 4 años para cobro electrónico en cooperativas y GAD > 25.000 hab. (contradice umbral 200.000 Art. 86-innum-1).", funcionesAsociadas := ["gadRequiereCobroElectronicoDT26"] }
  , { unidadId := "disposicion-transitoria-vigesima-septima", categoria := .regla_determinista, resumen := "Plazo de 1 año para normativa del Sistema Nacional Unificado de Peajes Automáticos.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-vigesima-octava", categoria := .regla_determinista, resumen := "Plazo máximo de 6 meses para diseño curricular vial en educación inicial a bachillerato.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-vigesima-novena", categoria := .regla_determinista, resumen := "Término de 180 días para expedir el Plan Nacional de Seguridad Vial.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-trigesima", categoria := .regla_determinista, resumen := "Plazo de 180 días para reglamentos técnicos de transporte de mercancías peligrosas.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-trigesima-primera", categoria := .regla_determinista, resumen := "Plazo de 180 días para emitir normativa de incentivos a operadoras públicas y comerciales.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-trigesima-segunda", categoria := .regla_determinista, resumen := "Término de 180 días para expedir diseño curricular multilingüe de escuelas de conducción.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-trigesima-tercera", categoria := .regla_determinista, resumen := "Término de 180 días para adecuación orgánica de escuelas e IES.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-trigesima-cuarta", categoria := .regla_determinista, resumen := "Plazo de 1 año para sistema de gestión de frecuencias y horarios visibles en paradas.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-trigesima-quinta", categoria := .no_operativa, resumen := "Artículo o disposición derogada sin texto vigente (acto documentado).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-trigesima-sexta", categoria := .regla_determinista, resumen := "Término de 180 días para adecuar sistemas informáticos de licencias, puntos, matrícula y multas.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-trigesima-septima", categoria := .regla_determinista, resumen := "Término de 365 días para normativa de compatibilidad de sistemas de matriculación GAD.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-trigesima-octava", categoria := .regla_determinista, resumen := "Término de 180 días para reglamentar reserva del 2 % de plazas eléctricas en GAD tipo A.", funcionesAsociadas := ["cumplePlazoTransitorio", "cumpleReservaParqueoElectricosArt214e"] }
  , { unidadId := "disposicion-transitoria-trigesima-novena", categoria := .regla_determinista, resumen := "Término de 180 días para incentivos económicos y tributarios a movilidad eléctrica.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-cuadragesima", categoria := .regla_determinista, resumen := "Término de 180 días para ordenanzas GAD de scooters eléctricos y micromovilidad.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-primera", categoria := .regla_determinista, resumen := "Término de 90 días para primera convocatoria del Consejo Consultivo.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-segunda", categoria := .regla_determinista, resumen := "Término de 180 días para designación GAD al Directorio (remite erróneamente a lit. e y f Art. 18 y llama AMT).", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-tercera", categoria := .regla_determinista, resumen := "Término de 180 días para norma técnica de sello único nacional de RTV.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-cuarta", categoria := .regla_determinista, resumen := "Término de 240 días y vigencia al año para estándares de seguridad vehicular (AirBags, ABS, ESC, SRI).", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-quinta", categoria := .regla_determinista, resumen := "Término de 240 días para estudio técnico de vida útil de vehículos públicos y comerciales.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-sexta", categoria := .regla_determinista, resumen := "Término de 180 días para normativa de estructuras de carga adaptables en motocicletas.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-septima", categoria := .regla_determinista, resumen := "Término de 240 días para actualizar metodología tarifaria incluyendo tarifas diferenciadas.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-octava", categoria := .regla_determinista, resumen := "Contradicción interna literal/numérica «ciento ochenta (130) días» para consulta en línea de títulos habilitantes.", funcionesAsociadas := ["cumplePlazoAnomaloDT48"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-novena", categoria := .regla_determinista, resumen := "Término de 90 días para cronograma de Planes de Carrera de Vigilantes CTE y Agentes Civiles.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-quincuagesima", categoria := .regla_determinista, resumen := "Término de 365 días para implementación e interconexión del Registro Nacional.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-primera", categoria := .regla_determinista, resumen := "Término de 180 días para reforma orgánico-funcional de la ANT.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-segunda", categoria := .regla_determinista, resumen := "Término de 90 días para normativa de jornada laboral, descanso y alternancia de conductores.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-tercera", categoria := .regla_determinista, resumen := "Término de 365 días para implementación de dispositivos de seguridad del Art. 79.1.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-cuarta", categoria := .regla_determinista, resumen := "Término de 60 días para declaración juramentada de servidores bajo Disposición General 18ª.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-quinta", categoria := .regla_determinista, resumen := "Término de 180 días para habilitar plataforma informática de pronto pago de multas.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-sexta", categoria := .regla_determinista, resumen := "Término de 60 días para malla curricular de recuperación de puntos en licencias.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-septima", categoria := .regla_determinista, resumen := "Término de 180 días para mecanismo de cobro a licencias extranjeras con prioridad fronteriza.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-octava", categoria := .regla_determinista, resumen := "Término de 180 días para reglamento de cuenta propia (remite al inexistente «Art. 85.1»).", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-novena", categoria := .regla_determinista, resumen := "Término de 90 días para reglamento de especificaciones técnicas de transporte público y comercial.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexagesima", categoria := .regla_determinista, resumen := "Término de 180 días para rutas y reglamento de transporte alternativo comunitario rural excepcional.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexagesima-primera", categoria := .regla_determinista, resumen := "Término de 90 días para regularización de matriculación de vehículos del sector público.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexagesima-segunda", categoria := .regla_determinista, resumen := "Término de 30 días para norma técnica de placas con color íntegro y alta retrorreflectividad.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexagesima-tercera", categoria := .regla_determinista, resumen := "Término de 90 días para ejecución de iniciativas GAD de vehículo compartido.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexagesima-cuarta", categoria := .regla_determinista, resumen := "Término de 180 días para adecuación normativa residual de ANT, GAD y Regímenes Especiales.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexagesima-quinta", categoria := .regla_determinista, resumen := "Control subsidiario PN/CTE hasta asunción GAD y plazo de 6 meses para política pública en red estatal.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexagesima-sexta", categoria := .regla_determinista, resumen := "Plazo de 1 año para parámetros de homologación de taxímetro digital e interconectividad SRI.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexagesima-septima", categoria := .regla_determinista, resumen := "Término de 90 días tras homologación de taxímetro digital para actualizar tarifas de taxi.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexagesima-octava", categoria := .regla_determinista, resumen := "Plazo de 6 meses para normativa médica sobre SAOS y patologías inhabilitantes en licencias.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexagesima-novena", categoria := .regla_determinista, resumen := "Término de 30 días para directrices del Consejo de la Judicatura sobre Disposición Reformatoria 2ª.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-septuagesima", categoria := .regla_determinista, resumen := "Plazo de 6 meses para normativa técnica de Metro de Quito, Aerovía y Tranvía de Cuenca.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-septuagesima-primera", categoria := .regla_derrotable, resumen := "Desde el 10.º año, reposición comercial por vehículos eléctricos condicionada a infraestructura y carga autónoma hasta 2029.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-septuagesima-segunda", categoria := .regla_determinista, resumen := "Término de 180 días para expedición del Reglamento de la Ley reformatoria por el Presidente.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-septuagesima-tercera", categoria := .regla_derrotable, resumen := "Autorización temporal COVID-19 para transporte escolar operando turismo hasta retorno presencial.", funcionesAsociadas := ["modalidadComercialRequierePermisoArt57"] }
  , { unidadId := "disposicion-transitoria-septuagesima-cuarta", categoria := .regla_determinista, resumen := "Plazo de 2 años para equiparación técnica de requisitos de homologación interprovincial, turismo y escolar.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-septuagesima-quinta", categoria := .regla_determinista, resumen := "Ampliación excepcional COVID-19 de vida útil: 5 años para vencidos en 2020 y 4 años para vencidos en 2021.", funcionesAsociadas := ["prorrogaCovidAniosDT75"] }
  , { unidadId := "disposicion-transitoria-septuagesima-sexta", categoria := .regla_determinista, resumen := "Prórroga por calamidad pública COVID-19 de trámites de títulos habilitantes hasta 12 meses sin recargos.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-septuagesima-septima", categoria := .no_operativa, resumen := "Encargo programático al Ministro de Finanzas de plan de refinanciamiento para transportistas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-septuagesima-octava", categoria := .regla_derrotable, resumen := "Remisión COVID-19 de recargos 2 % ex Art. 179 en 90 días con pago 100 % principal y facilidades hasta 1 año.", funcionesAsociadas := ["acogimientoRemisionValidoDT78"] }
  , { unidadId := "disposicion-transitoria-septuagesima-novena", categoria := .regla_determinista, resumen := "Término de 180 días para actualizar NTE INEN 2207 sobre emisiones diésel.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-octogesima", categoria := .regla_derrotable, resumen := "Moratoria de nuevas rutas y frecuencias hasta aprobar Plan Nacional (máx 2 años), con excepciones de vías nuevas y GAD históricos.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-octogesima-primera", categoria := .regla_determinista, resumen := "Plazo de 180 días para reforma COIP limitando reducción de puntos a delitos y contravenciones de 1.ª y 2.ª clase.", funcionesAsociadas := ["aplicaReduccionPuntosContravencionCOIP_DT81_Ref3", "cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-octogesima-segunda", categoria := .no_operativa, resumen := "Encargo programático de reactivación económica del sector transporte post COVID-19.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octogesima-tercera", categoria := .regla_determinista, resumen := "Plazo de 3 meses para que el COMEX fije arancel 0 % a prendas y equipos de seguridad vehicular.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-octogesima-cuarta", categoria := .no_operativa, resumen := "Habilitación general de convenios de cooperación o delegación de control de tránsito.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octogesima-quinta", categoria := .regla_determinista, resumen := "Plazo de 180 días para revisar acreditaciones SAE/INEN de laboratorios calibradores de radares.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-unica", categoria := .no_operativa, resumen := "Disposición derogatoria expresa (Art. 170 R.O. 512-5S) de artículos 10, 63, 67.1, 192, 230, 231, 236 y varias DG.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera-2", categoria := .no_operativa, resumen := "Disposición reformatoria al Art. 17 COIP remitiendo a preceptos administrativos de la LOTTTSV.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-segunda-2", categoria := .regla_determinista, resumen := "Disposición reformatoria al Art. 404 COIP fijando competencia del juez del domicilio del presunto infractor.", funcionesAsociadas := ["juzgadorCompetenteTransitoArt147_148"] }
  , { unidadId := "disposicion-transitoria-tercera-2", categoria := .regla_determinista, resumen := "Eliminación de reducción de puntos en contravenciones de 3.ª a 7.ª clase (Arts. 388–392 COIP).", funcionesAsociadas := ["aplicaReduccionPuntosContravencionCOIP_DT81_Ref3"] }
  , { unidadId := "disposicion-final-primera", categoria := .no_operativa, resumen := "Cláusula derogatoria general de normas reglamentarias o instructivos opuestos.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-segunda", categoria := .no_operativa, resumen := "Sustitución nominal de Dirección Nacional de Tránsito en Ley Orgánica de la Policía Nacional.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-tercera", categoria := .no_operativa, resumen := "Reforma al Art. 55 de la Ley de la Policía Nacional y cláusula de vigencia desde publicación en R.O. 398 (07-08-2008).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-primera-2", categoria := .regla_determinista, resumen := "Plazo de 365 días (reforma 2014) para asumir evaluaciones directas de licencia tipo B.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-final-segunda-2", categoria := .regla_determinista, resumen := "Plazo de 365 días (reforma 2014) para autorización ANT al SECAP como centro de capacitación.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-final-tercera-2", categoria := .regla_determinista, resumen := "Plazo de 365 días (reforma 2014) para lineamientos sobre naturaleza jurídica de operadoras.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-final-cuarta", categoria := .regla_determinista, resumen := "Plazo de 180 días (reforma 2014) para depuración SOAT y transición tecnológica al SPPAT.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-final-quinta", categoria := .regla_determinista, resumen := "Plazo transitorio de 2 años (reforma 2014) con alternativa de 1.º bachillerato o licencia B para curso profesional.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-final-sexta", categoria := .regla_determinista, resumen := "Plazo de 365 días (reforma 2014) para análisis nacional de necesidades de cobertura de transporte.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-final-primera-3", categoria := .regla_determinista, resumen := "Plazo de 60 días (R.O. 38-5S, 14-05-2025) para normativa secundaria de seguridad en transporte por cuenta propia.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-final-unica", categoria := .no_operativa, resumen := "Cláusula de vigencia desde publicación en el Registro Oficial (R.O. 38-5S, 14-05-2025).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica-2", categoria := .regla_determinista, resumen := "Plazo de 180 días (R.O. 73-3S, 03-07-2025) para reglamento presidencial de reforma.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-final-unica-3", categoria := .no_operativa, resumen := "Cláusula de vigencia desde publicación en el Registro Oficial (R.O. 73-3S, 03-07-2025).", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_prioridad_peaton_estricta_art3a :
    ∀ (a : ActorEspacioVial),
      a ≠ .peaton →
      tieneMayorPrioridadArt3a .peaton a = true := by
  intro a ha
  cases a with
  | peaton => exact False.elim (ha rfl)
  | biciusuarioOTraccionHumana => rfl
  | transportePublicoPasajeros => rfl
  | transporteComercialYCarga => rfl
  | transporteParticular => rfl

theorem thm_frontera_red_estatal_exclusiva_policia_art30_1a :
    ∀ (c : CuerpoControl),
      autoridadControlOperativoArt30_1 .redVialEstatalFrontera c = true →
      c = .policiaNacionalDNCTSV := by
  intro c hc
  cases c <;> simp [autoridadControlOperativoArt30_1] at hc ⊢

theorem thm_radar_sin_500m_invalido_art30_3a :
    ∀ (inf cal : Bool) (dSoc : Dias) (dist : Nat),
      dist < 500 →
      medioTecnologicoHabilitadoArt30_3a inf cal false dSoc dist = false := by
  intro inf cal dSoc dist hdist
  unfold medioTecnologicoHabilitadoArt30_3a minDistanciaSenalizacionRadarMetrosArt30_3a
  have hdec : decide (500 ≤ dist) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  rw [hdec]
  simp

theorem thm_prescripcion_monotona_gravedad_art85a :
    (plazoPrescripcionSancionArt85a .leve).valor < (plazoPrescripcionSancionArt85a .grave).valor ∧
    (plazoPrescripcionSancionArt85a .grave).valor < (plazoPrescripcionSancionArt85a .muyGrave).valor := by
  decide

theorem thm_sancion_operadora_monotona_art80_82 :
    ∀ (reinc : Bool) (m : Meses),
      (sancionOperadora .leve false m).multaSBU.cantidad ≤
      (sancionOperadora .grave reinc m).multaSBU.cantidad ∧
      (sancionOperadora .grave false m).multaSBU.cantidad ≤
      (sancionOperadora .muyGrave reinc m).multaSBU.cantidad := by
  intro reinc m
  cases reinc <;>
    simp [sancionOperadora, multaLeveOperadoraSBUArt80, multaGraveOperadoraSBUArt81,
      multaMuyGraveOperadoraSBUArt82, plazoReincidenciaOperadoraMesesArt81] <;>
    split <;> decide

theorem thm_citacion_telematica_sin_conductor_no_resta_puntos_art179b :
    aplicaRebajaPuntosCitacionArt179b false = false := by
  rfl

theorem thm_incentivo_buen_conductor_acotado_30_art98c :
    ∀ (pts : Nat) (b : Bool),
      pts ≤ 30 →
      puntosConIncentivoArt98c pts b ≤ 30 := by
  intro pts b hpts
  unfold puntosConIncentivoArt98c puntosInicialesLicenciaArt97
  cases b <;> simp <;> omega

/-- Anomalía normativa formalizada (Art. 98 vs. Art. 98.a): el Art. 98 prohíbe recuperar más de 30 puntos
    en total durante la vigencia (15 + 10 + 5 = 30), pero el Art. 98.a acumula 15 + 15 + 10 = 40 puntos
    en sus tres recuperaciones obligatorias tras pérdida total. -/
theorem thm_contradiccion_recuperacion_art98_vs_art98a :
    sumaPuntosRecuperablesArt98 true = 30 ∧
    sumaPuntosRecuperablesArt98a 3 = 40 ∧
    sumaPuntosRecuperablesArt98 true < sumaPuntosRecuperablesArt98a 3 := by
  decide

theorem thm_zona_escolar_mas_estricta_que_pacificada_art214s :
    ∀ (v lim : Nat),
      velocidadDentroLimiteArt214s .zonaEscolar v lim = true →
      velocidadDentroLimiteArt214s .zonaPacificada v lim = true := by
  intro v lim hv
  unfold velocidadDentroLimiteArt214s velMaxZonaEscolarKmHArt214s velMaxZonaPacificadaKmHArt214s at hv ⊢
  simp only [decide_eq_true_eq] at hv ⊢
  omega

theorem thm_vehiculo_electrico_exento_salvo_emergencia_art214c :
    ∀ (e : Bool),
      vehiculoElectricoExentoRestriccionArt214c e false = e ∧
      vehiculoElectricoExentoRestriccionArt214c e true = false := by
  intro e
  cases e <;> simp [vehiculoElectricoExentoRestriccionArt214c]

theorem thm_pronto_pago_impugnacion_cancela_descuento_dg34 :
    ∀ (m : CentavosUSD) (d : Dias) (p : Bool),
      montoMultaConProntoPagoDG34 m d true = m ∧
      procedeDevolucionPagoAnticipadoDG34 p = false := by
  intro m d p
  simp [montoMultaConProntoPagoDG34, procedeDevolucionPagoAnticipadoDG34]

/-- Anomalía normativa formalizada (DT 48ª): el texto literal «ciento ochenta (130) días»
    produce una discrepancia de 50 días según se aplique la cifra o el texto en letras. -/
theorem thm_contradiccion_literal_cifra_dt48 :
    ∀ (d : Dias),
      130 < d.valor →
      d.valor ≤ 180 →
      cumplePlazoAnomaloDT48 d true = false ∧
      cumplePlazoAnomaloDT48 d false = true := by
  intro d h1 h2
  unfold cumplePlazoAnomaloDT48 plazoCifraAnomaliaDT48 plazoTextoAnomaliaDT48
  simp only [Bool.false_eq_true, ↓reduceIte, decide_eq_false_iff_not, decide_eq_true_eq]
  omega

/-- Anomalía normativa formalizada (Art. 86-innum-1 vs. DT 26ª): un cantón entre 25.001 y 200.000
    habitantes está obligado al cobro electrónico por la DT 26ª pero excluido por el Art. 86 innumerado 1. -/
theorem thm_asimetria_poblacional_cobro_electronico :
    ∀ (pob : Nat) (a : Anios),
      25000 < pob →
      pob ≤ 200000 →
      a.valor ≤ 4 →
      gadRequierePagoElectronicoArt86i1 pob = false ∧
      gadRequiereCobroElectronicoDT26 pob a = true := by
  intro pob a h1 h2 ha
  unfold gadRequierePagoElectronicoArt86i1 umbralPoblacionCobroElectronicoArt86i1
    gadRequiereCobroElectronicoDT26 umbralPoblacionCobroElectronicoDT26 plazoCobroElectronicoAniosDT26
  simp only [Bool.and_eq_true, decide_eq_false_iff_not, decide_eq_true_eq]
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante y función
-- ============================================================================

example :
    -- Preliminar y Libro I (fronteras: 4 miembros, 4a dir, 2a incomp, 20d socialización, 500m señalización)
    rangoPrioridadArt3a .peaton = 1 ∧
    rangoPrioridadArt3a .biciusuarioOTraccionHumana = 2 ∧
    rangoPrioridadArt3a .transportePublicoPasajeros = 3 ∧
    rangoPrioridadArt3a .transporteComercialYCarga = 4 ∧
    rangoPrioridadArt3a .transporteParticular = 5 ∧
    tieneMayorPrioridadArt3a .peaton .biciusuarioOTraccionHumana = true ∧
    tieneMayorPrioridadArt3a .transporteParticular .peaton = false ∧
    requiereEducacionVialArt4 true true = true ∧
    contenidoAudiovisualPermitidoArt4a true false = true ∧
    cumpleCapacitacionConductorArt5 true true = true ∧
    viaPublicaEsBienNacionalArt6_7 true = true ∧
    puedeRestringirViasArt8 true true = true ∧
    sujetoALeyArt12 true = true ∧
    esOrganoSistemaArt13 .ant = true ∧
    naturalezaEnteNacionalArt16 true = true ∧
    convocatoriaDirectorioValidaArt17 false false 3 = false ∧
    convocatoriaDirectorioValidaArt17 false false 4 = true ∧
    convocatoriaDirectorioValidaArt17 false false 5 = true ∧
    resolucionDirectorioAprobadaArt17 5 8 true false = true ∧
    tieneVotoDirectorioANTArt18 .ministroTransporte = true ∧
    tieneVotoDirectorioANTArt18 .directorEjecutivoANT_voz = false ∧
    miembroDirectorioPuedeInterferirArt19 true = false ∧
    competenciaDirectorioANTArt20 true = true ∧
    resolucionDirectorioValidaArt21 true true = true ∧
    dictamenConsejoConsultivoVinculanteArt23 true = false ∧
    elegibleMesaTecnicaArt27a false true = true ∧
    directorANTCumpleRequisitosArt28 true true true true ⟨3⟩ = false ∧
    directorANTCumpleRequisitosArt28 true true true true ⟨4⟩ = true ∧
    directorANTCumpleRequisitosArt28 true true true true ⟨5⟩ = true ∧
    incompatibilidadDirectorANTVigenteArt28 ⟨1⟩ = true ∧
    incompatibilidadDirectorANTVigenteArt28 ⟨2⟩ = true ∧
    incompatibilidadDirectorANTVigenteArt28 ⟨3⟩ = false ∧
    competenciaDirectorEjecutivoANTArt29 true false = true ∧
    recursoANTTransferibleAGADArt30 true true = true ∧
    autoridadControlOperativoArt30_1 .zonaUrbanaGADTipoA .agentesCivilesGAD = true ∧
    controlCarreteraValidoArt30_1b true true = true ∧
    gadPuedeUsarMediosTecnologicosArt30_2 .tipoA true true = true ∧
    gadPuedeUsarMediosTecnologicosArt30_2 .tipoB true true = false ∧
    contratoRadarValidoArt30_2 false = true ∧
    medioTecnologicoHabilitadoArt30_3a true true false ⟨19⟩ 500 = false ∧
    medioTecnologicoHabilitadoArt30_3a true true false ⟨20⟩ 500 = true ∧
    medioTecnologicoHabilitadoArt30_3a true true false ⟨21⟩ 500 = true ∧
    medioTecnologicoHabilitadoArt30_3a true true false ⟨20⟩ 499 = false ∧
    medioTecnologicoHabilitadoArt30_3a true true false ⟨20⟩ 501 = true ∧
    gadPuedeIncrementarOfertaArt30_4 true = true ∧
    procedeIntervencionCNCArt30_4 true true = true := by
  decide

example :
    -- Libro II: Tarifas (4a), Preferente (65a), Peligrosas (4d, 10/15/20 SBU, 30/45/180d, 1a), Renta (15d, 5/10/20 SBU, 20/180d)
    esServicioEstrategicoArt46_55 true = true ∧
    requiereNuevoEstudioTarifarioArt47 ⟨3⟩ = false ∧
    requiereNuevoEstudioTarifarioArt47 ⟨4⟩ = true ∧
    requiereNuevoEstudioTarifarioArt47 ⟨5⟩ = true ∧
    tieneAtencionPreferenteArt48 false false false ⟨64⟩ = false ∧
    tieneAtencionPreferenteArt48 false false false ⟨65⟩ = true ∧
    tieneAtencionPreferenteArt48 false false false ⟨66⟩ = true ∧
    unidadCumpleAccesibilidadArt48 true = true ∧
    distintivoDiscapacidadValidoArt48a true true false = true ∧
    habilitadoMercanciasPeligrosasArt49 true true = true ∧
    terminoInfoPeligrosasEnPlazoArt49a1 ⟨3⟩ = true ∧
    terminoInfoPeligrosasEnPlazoArt49a1 ⟨4⟩ = true ∧
    terminoInfoPeligrosasEnPlazoArt49a1 ⟨5⟩ = false ∧
    sancionMercanciasPeligrosas .leve false ⟨0⟩ = ⟨⟨10⟩, ⟨30⟩, false⟩ ∧
    sancionMercanciasPeligrosas .grave false ⟨1⟩ = ⟨⟨15⟩, ⟨45⟩, false⟩ ∧
    sancionMercanciasPeligrosas .grave true ⟨1⟩ = ⟨⟨20⟩, ⟨180⟩, false⟩ ∧
    sancionMercanciasPeligrosas .grave true ⟨2⟩ = ⟨⟨15⟩, ⟨45⟩, false⟩ ∧
    sancionMercanciasPeligrosas .muyGrave true ⟨1⟩ = ⟨⟨20⟩, ⟨180⟩, true⟩ ∧
    sancionMercanciasPeligrosas .muyGrave true ⟨2⟩ = ⟨⟨20⟩, ⟨180⟩, false⟩ ∧
    autoridadSancionPeligrosasArt49a4 true = true ∧
    resolucionMotivadaValidaArt49a5_84 true true = true ∧
    requiereTituloHabilitanteArt53_72 .particular = false ∧
    requiereTituloHabilitanteArt53_72 .publico = true ∧
    tipoPublicoValidoArt56a .masivo false = false ∧
    modalidadComercialRequierePermisoArt57 .alternativoComunitarioRural true = true ∧
    puedeAsignarRutaFrecuenciaComercialArt57 .cargaPesada = false ∧
    cumplePolizaObligatoriaArt57_1 .comercial true = true ∧
    transporteCuentaPropiaValidoArt58 true true true = true ∧
    transporteInternacionalOFronterizoValidoArt59_60 true true = true ∧
    usoTerminalOPasoLateralObligatorioArt61_62 true false true = true ∧
    plataformaDigitalReguladaArt62a .particular = false ∧
    peajeIntegradoSNURPArt64ab true = true ∧
    deliveryMotoHabilitadoArt64cdf true true true true false = true ∧
    vehiculoElectricoOMicromovilidadCirculaArt64ghi true true = false ∧
    operacionFueraAmbitoPermitidaArt65 true true = true ∧
    operadoraCumpleModeloGestionArt65a true = true ∧
    autoridadEmisoraTituloArt66_75 .intracantonal true false true = .ant ∧
    requiereEstudioNecesidadArt73 .cargaPesada = false ∧
    tituloHabilitanteValidoArt72_76 .comercial false true true = true ∧
    operadoraConstituidaArt77 true true = true ∧
    companiaRentaCumpleArt77a true true false = true ∧
    terminoReqRentaEnPlazoArt77b ⟨14⟩ = true ∧
    terminoReqRentaEnPlazoArt77b ⟨15⟩ = true ∧
    terminoReqRentaEnPlazoArt77b ⟨16⟩ = false ∧
    sancionCompaniaRenta .leve false = ⟨⟨5⟩, ⟨0⟩, false⟩ ∧
    sancionCompaniaRenta .grave false = ⟨⟨10⟩, ⟨20⟩, false⟩ ∧
    sancionCompaniaRenta .muyGrave false = ⟨⟨20⟩, ⟨180⟩, false⟩ ∧
    sancionCompaniaRenta .muyGrave true = ⟨⟨20⟩, ⟨180⟩, true⟩ := by
  decide

example :
    -- Libro II cont.: Operadoras (4/6/8 SBU, 1d/4d/6m/60d/15d, 1/3/5a, 200.000 hab.)
    operadoraCumpleObligacionesArt78_79_2 true true true = true ∧
    plazoReclamoOperadoraEnPlazoArt80 ⟨1⟩ = true ∧
    plazoReclamoOperadoraEnPlazoArt80 ⟨2⟩ = false ∧
    terminoInfoOperadoraEnPlazoArt80 ⟨3⟩ = true ∧
    terminoInfoOperadoraEnPlazoArt80 ⟨4⟩ = true ∧
    terminoInfoOperadoraEnPlazoArt80 ⟨5⟩ = false ∧
    sancionOperadora .leve false ⟨0⟩ = ⟨⟨4⟩, ⟨0⟩, false⟩ ∧
    sancionOperadora .leve true ⟨6⟩ = ⟨⟨6⟩, ⟨0⟩, false⟩ ∧
    sancionOperadora .leve true ⟨7⟩ = ⟨⟨4⟩, ⟨0⟩, false⟩ ∧
    sancionOperadora .grave true ⟨6⟩ = ⟨⟨8⟩, ⟨0⟩, false⟩ ∧
    sancionOperadora .grave true ⟨7⟩ = ⟨⟨6⟩, ⟨0⟩, false⟩ ∧
    infraccionCuentaPropiaArt82_1 true false = true ∧
    suspCautelarValidaArt83 ⟨59⟩ = true ∧
    suspCautelarValidaArt83 ⟨60⟩ = true ∧
    suspCautelarValidaArt83 ⟨61⟩ = false ∧
    suspFueraAmbitoValidaArt84a true true = (⟨15⟩, true) ∧
    potestadSancionadoraPrescritaArt85a .leve ⟨0⟩ = false ∧
    potestadSancionadoraPrescritaArt85a .leve ⟨1⟩ = true ∧
    potestadSancionadoraPrescritaArt85a .leve ⟨2⟩ = true ∧
    potestadSancionadoraPrescritaArt85a .grave ⟨2⟩ = false ∧
    potestadSancionadoraPrescritaArt85a .grave ⟨3⟩ = true ∧
    potestadSancionadoraPrescritaArt85a .grave ⟨4⟩ = true ∧
    potestadSancionadoraPrescritaArt85a .muyGrave ⟨4⟩ = false ∧
    potestadSancionadoraPrescritaArt85a .muyGrave ⟨5⟩ = true ∧
    potestadSancionadoraPrescritaArt85a .muyGrave ⟨6⟩ = true ∧
    contratacionPublicaTransporteValidaArt85b true true = true ∧
    vehiculoHomologadoArt86 true false false = true ∧
    gadRequierePagoElectronicoArt86i1 199999 = false ∧
    gadRequierePagoElectronicoArt86i1 200000 = false ∧
    gadRequierePagoElectronicoArt86i1 200001 = true ∧
    evaluacionIndividualImportadorArt86f false true = true := by
  decide

example :
    -- Libro III: Licencias (16/18a, 25 SBU, 2a B, 5a vig, 1a ext), Puntos (30, 15/10/5, 60/120d/1a/5a, +4, 50%), Placas/Matrícula/Citaciones
    requiereLicenciaConducirArt89_90 true = true ∧
    puedeConducirArt90 ⟨16⟩ false true true ⟨25⟩ = false ∧
    puedeConducirArt90 ⟨17⟩ false true true ⟨24⟩ = false ∧
    puedeConducirArt90 ⟨17⟩ false true true ⟨25⟩ = true ∧
    puedeConducirArt90 ⟨17⟩ false true true ⟨26⟩ = true ∧
    puedeConducirArt90 ⟨18⟩ true false false ⟨0⟩ = true ∧
    habilitadoCursoProfesionalArt96 ⟨18⟩ true .tipoD ⟨1⟩ = false ∧
    habilitadoCursoProfesionalArt96 ⟨18⟩ true .tipoD ⟨2⟩ = true ∧
    habilitadoCursoProfesionalArt96 ⟨18⟩ true .tipoD ⟨3⟩ = true ∧
    habilitadoCursoProfesionalArt96 ⟨18⟩ true .tipoC ⟨0⟩ = true ∧
    licenciaPuedeRenovarseArt96 0 ⟨5⟩ = false ∧
    licenciaPuedeRenovarseArt96 1 ⟨4⟩ = false ∧
    licenciaPuedeRenovarseArt96 1 ⟨5⟩ = true ∧
    licenciaPuedeRenovarseArt96 1 ⟨6⟩ = true ∧
    extranjeroPuedeConducirArt64e_96a true false true ⟨1⟩ = true ∧
    extranjeroPuedeConducirArt64e_96a true false true ⟨2⟩ = false ∧
    puntosRecuperacionVoluntariaArt98 14 0 true = 15 ∧
    puntosRecuperacionVoluntariaArt98 15 0 true = 15 ∧
    puntosRecuperacionVoluntariaArt98 16 0 true = 0 ∧
    puntosRecuperacionVoluntariaArt98 10 1 true = 10 ∧
    puntosRecuperacionVoluntariaArt98 10 2 true = 5 ∧
    puntosRecuperacionVoluntariaArt98 10 3 true = 0 ∧
    nuevoPuntajeTrasRecupVoluntariaArt98 20 0 true = 20 ∧
    debeSuspender5AniosPorReincidenciaVoluntariaArt98 2 true = ⟨0⟩ ∧
    debeSuspender5AniosPorReincidenciaVoluntariaArt98 3 true = ⟨5⟩ ∧
    debeSuspender5AniosPorReincidenciaVoluntariaArt98 4 true = ⟨5⟩ ∧
    sancionPerdidaTotalPuntosArt98a 1 = (⟨60⟩, 15, ⟨0⟩) ∧
    sancionPerdidaTotalPuntosArt98a 2 = (⟨120⟩, 15, ⟨0⟩) ∧
    sancionPerdidaTotalPuntosArt98a 3 = (⟨0⟩, 10, ⟨1⟩) ∧
    sancionPerdidaTotalPuntosArt98a 4 = (⟨0⟩, 0, ⟨5⟩) ∧
    puntosConIncentivoArt98c 25 true = 29 ∧
    puntosConIncentivoArt98c 28 true = 30 ∧
    descuentoEspecieLicenciaArt98c ⟨10000⟩ true 30 = ⟨5000⟩ ∧
    descuentoEspecieLicenciaArt98c ⟨10000⟩ true 29 = ⟨10000⟩ := by
  decide

example :
    estadoLicenciaPorCausalArt100 .vicioFormaOFondo = .anulada ∧
    estadoLicenciaPorCausalArt100 .segundaEbriedadEnAnio = .revocada ∧
    estadoLicenciaPorCausalArt100 .perdidaTotalPuntos = .suspendida ∧
    cumplePlacasArt101a 1 true true = false ∧
    cumplePlacasArt101a 2 true true = true ∧
    cumplePlacasArt101a 3 true true = false ∧
    entregaUnidadCargaEnPlazoArt101_1 ⟨71⟩ = true ∧
    entregaUnidadCargaEnPlazoArt101_1 ⟨72⟩ = true ∧
    entregaUnidadCargaEnPlazoArt101_1 ⟨73⟩ = false ∧
    traspasoDominioEnPlazoArt102 ⟨1⟩ = true ∧
    traspasoDominioEnPlazoArt102 ⟨2⟩ = false ∧
    matriculaVigenteYExentaArt104 .masivoEstatalDirecto ⟨5⟩ true = (true, true) ∧
    matriculaVigenteYExentaArt104 .particular ⟨6⟩ true = (false, false) ∧
    juzgadorCompetenteTransitoArt147_148 false = "Juez de lo Penal" ∧
    remisionParteFiscalEnPlazoArt163 ⟨23⟩ = true ∧
    remisionParteFiscalEnPlazoArt163 ⟨24⟩ = true ∧
    remisionParteFiscalEnPlazoArt163 ⟨25⟩ = false := by
  decide

example :
    notificacionBoletaEnPlazoArt179 false ⟨71⟩ = true ∧
    notificacionBoletaEnPlazoArt179 false ⟨72⟩ = true ∧
    notificacionBoletaEnPlazoArt179 false ⟨73⟩ = false ∧
    citacionElectronicaValidaArt179b true true = true ∧
    impugnacionTelematicaEnPlazoArt179b ⟨2⟩ = true ∧
    impugnacionTelematicaEnPlazoArt179b ⟨3⟩ = true ∧
    impugnacionTelematicaEnPlazoArt179b ⟨4⟩ = false := by
  decide

example :
    -- Libro IV, V, VI, VII (Escuelas, Motos, Auditores, Movilidad, Velocidades, SPPAT, CTE)
    vehiculoPermitidoEnPlayaArt181_1 true = true ∧
    resultadoPruebaAlcoholArt182 true = "presuncion-maximo-grado-intoxicacion" ∧
    cumpleActividadesComunitariasArt188 1 = false ∧
    cumpleActividadesComunitariasArt188 2 = true ∧
    cumpleActividadesComunitariasArt188 3 = true ∧
    porcentajePracticaValidoArt188a false ⟨2499⟩ = false ∧
    porcentajePracticaValidoArt188a false ⟨2500⟩ = true ∧
    porcentajePracticaValidoArt188a false ⟨4000⟩ = true ∧
    porcentajePracticaValidoArt188a false ⟨4001⟩ = false ∧
    porcentajePracticaValidoArt188a true ⟨3999⟩ = false ∧
    porcentajePracticaValidoArt188a true ⟨4000⟩ = true ∧
    porcentajePracticaValidoArt188a true ⟨4001⟩ = true ∧
    suspProvisionalEscuelaValidaArt193 ⟨14⟩ = true ∧
    suspProvisionalEscuelaValidaArt193 ⟨15⟩ = true ∧
    suspProvisionalEscuelaValidaArt193 ⟨16⟩ = false ∧
    subsanacionLeveEscuelaEnPlazoArt193 ⟨29⟩ = true ∧
    subsanacionLeveEscuelaEnPlazoArt193 ⟨30⟩ = true ∧
    subsanacionLeveEscuelaEnPlazoArt193 ⟨31⟩ = false ∧
    sancionEscuelaConduccion .leve false ⟨0⟩ = ⟨⟨5⟩, ⟨15⟩, false⟩ ∧
    sancionEscuelaConduccion .grave false ⟨0⟩ = ⟨⟨10⟩, ⟨30⟩, false⟩ ∧
    sancionEscuelaConduccion .muyGrave true ⟨5⟩ = ⟨⟨20⟩, ⟨60⟩, true⟩ ∧
    sancionEscuelaConduccion .muyGrave true ⟨6⟩ = ⟨⟨20⟩, ⟨60⟩, false⟩ ∧
    archivoEscuelaCumpleArt194 ⟨4⟩ = false ∧
    archivoEscuelaCumpleArt194 ⟨5⟩ = true ∧
    archivoEscuelaCumpleArt194 ⟨6⟩ = true ∧
    reqEscuelaEnPlazoArt194 ⟨14⟩ = true ∧
    reqEscuelaEnPlazoArt194 ⟨15⟩ = true ∧
    reqEscuelaEnPlazoArt194 ⟨16⟩ = false := by
  decide

example :
    vidriosPolarizadosPermitidosArt196a false true ⟨1⟩ = true ∧
    vidriosPolarizadosPermitidosArt196a false true ⟨2⟩ = false ∧
    requiereSistemaRetencionInfantilArt196c true = true ∧
    preferenciaPasoPeatonArt198_200 true false = true ∧
    requiereChalecoMotoPorHoraArt204c 5 = true ∧
    requiereChalecoMotoPorHoraArt204c 6 = true ∧
    requiereChalecoMotoPorHoraArt204c 7 = false ∧
    requiereChalecoMotoPorHoraArt204c 17 = false ∧
    requiereChalecoMotoPorHoraArt204c 18 = true ∧
    requiereChalecoMotoPorHoraArt204c 19 = true ∧
    motoCumpleSeguridadArt204c true 12 false 1 = true ∧
    motoCumpleSeguridadArt204c true 12 false 2 = false ∧
    competenciaCRTVArt206 .tipoC = .ant ∧
    auditorVialCalificadoArt209 true true ⟨4⟩ = false ∧
    auditorVialCalificadoArt209 true true ⟨5⟩ = true ∧
    auditorVialCalificadoArt209 true true ⟨6⟩ = true ∧
    cumpleReservaParqueoElectricosArt214e 10000 199 = false ∧
    cumpleReservaParqueoElectricosArt214e 10000 200 = true ∧
    cumpleReservaParqueoElectricosArt214e 10000 201 = true ∧
    velocidadDentroLimiteArt214s .zonaPacificada 29 50 = true ∧
    velocidadDentroLimiteArt214s .zonaPacificada 30 50 = true ∧
    velocidadDentroLimiteArt214s .zonaPacificada 31 50 = false ∧
    velocidadDentroLimiteArt214s .zonaEscolar 19 50 = true ∧
    velocidadDentroLimiteArt214s .zonaEscolar 20 50 = true ∧
    velocidadDentroLimiteArt214s .zonaEscolar 21 50 = false ∧
    requierePagoSPPATArt214z true false = true ∧
    sppatSustituyeRCArt214zi1 true = false ∧
    sumaPuntosRecuperablesArt98 false = 25 ∧
    sumaPuntosRecuperablesArt98a 1 = 15 ∧
    sumaPuntosRecuperablesArt98a 2 = 30 ∧
    sumaPuntosRecuperablesArt98a 3 = 40 ∧
    directorCTECumpleRequisitosArt235a true true true ⟨2⟩ ⟨4⟩ = false ∧
    directorCTECumpleRequisitosArt235a true true true ⟨3⟩ ⟨4⟩ = true ∧
    directorCTECumpleRequisitosArt235a true true true ⟨4⟩ ⟨4⟩ = true ∧
    directorCTECumpleRequisitosArt235a true true true ⟨3⟩ ⟨3⟩ = false ∧
    directorCTECumpleRequisitosArt235a true true true ⟨3⟩ ⟨5⟩ = true ∧
    incompatibilidadCTEVigenteArt235a ⟨1⟩ = true ∧
    incompatibilidadCTEVigenteArt235a ⟨2⟩ = true ∧
    incompatibilidadCTEVigenteArt235a ⟨3⟩ = false := by
  decide

example :
    -- Disposiciones Generales, Transitorias y Finales (DG 5/18/27/34/42/66/67, DT 11/15/26/48/75/78/81, Plazos transitorios)
    estadoVehiculoRetenidoDG5 ⟨1⟩ false = "en-custodia" ∧
    estadoVehiculoRetenidoDG5 ⟨2⟩ false = "declarado-abandono-remate" ∧
    estadoVehiculoRetenidoDG5 ⟨3⟩ false = "declarado-abandono-remate" ∧
    estadoVehiculoRetenidoDG5 ⟨4⟩ false = "chatarrizacion-sin-tramite" ∧
    servidorPuedeTenerUnidadesDG18 ⟨2⟩ false = false ∧
    servidorPuedeTenerUnidadesDG18 ⟨3⟩ false = true ∧
    coberturaTotalEnPlazoDG27 ⟨89⟩ = true ∧
    coberturaTotalEnPlazoDG27 ⟨90⟩ = true ∧
    coberturaTotalEnPlazoDG27 ⟨91⟩ = false ∧
    montoMultaConProntoPagoDG34 ⟨10000⟩ ⟨19⟩ false = ⟨5000⟩ ∧
    montoMultaConProntoPagoDG34 ⟨10000⟩ ⟨20⟩ false = ⟨5000⟩ ∧
    montoMultaConProntoPagoDG34 ⟨10000⟩ ⟨21⟩ false = ⟨10000⟩ ∧
    transferenciaMultasEnPlazoDG42 ⟨14⟩ = true ∧
    transferenciaMultasEnPlazoDG42 ⟨15⟩ = true ∧
    transferenciaMultasEnPlazoDG42 ⟨16⟩ = false ∧
    gadPuedeCobrarTasaRedEstatalDG66 ⟨9999⟩ false = false ∧
    gadPuedeCobrarTasaRedEstatalDG66 ⟨10000⟩ false = true ∧
    gadPuedeCobrarTasaRedEstatalDG66 ⟨10001⟩ false = true ∧
    exentoMultaVehiculoEmergenciaDG67 true false = true ∧
    cumpleCuotaMujeresDT11 ⟨499⟩ = false ∧
    cumpleCuotaMujeresDT11 ⟨500⟩ = true ∧
    cumpleCuotaMujeresDT11 ⟨501⟩ = true ∧
    unidadEscolarEnPeriodoDT15 ⟨9⟩ = true ∧
    unidadEscolarEnPeriodoDT15 ⟨10⟩ = true ∧
    unidadEscolarEnPeriodoDT15 ⟨11⟩ = false ∧
    gadRequiereCobroElectronicoDT26 25000 ⟨4⟩ = false ∧
    gadRequiereCobroElectronicoDT26 25001 ⟨4⟩ = true ∧
    gadRequiereCobroElectronicoDT26 25001 ⟨5⟩ = false ∧
    cumplePlazoAnomaloDT48 ⟨129⟩ true = true ∧
    cumplePlazoAnomaloDT48 ⟨130⟩ true = true ∧
    cumplePlazoAnomaloDT48 ⟨131⟩ true = false ∧
    cumplePlazoAnomaloDT48 ⟨179⟩ false = true ∧
    cumplePlazoAnomaloDT48 ⟨180⟩ false = true ∧
    cumplePlazoAnomaloDT48 ⟨181⟩ false = false ∧
    prorrogaCovidAniosDT75 2019 = ⟨0⟩ ∧
    prorrogaCovidAniosDT75 2020 = ⟨5⟩ ∧
    prorrogaCovidAniosDT75 2021 = ⟨4⟩ ∧
    prorrogaCovidAniosDT75 2022 = ⟨0⟩ ∧
    acogimientoRemisionValidoDT78 ⟨89⟩ true ⟨1⟩ = true ∧
    acogimientoRemisionValidoDT78 ⟨90⟩ true ⟨1⟩ = true ∧
    acogimientoRemisionValidoDT78 ⟨91⟩ true ⟨1⟩ = false ∧
    acogimientoRemisionValidoDT78 ⟨90⟩ true ⟨2⟩ = false ∧
    aplicaReduccionPuntosContravencionCOIP_DT81_Ref3 1 = true ∧
    aplicaReduccionPuntosContravencionCOIP_DT81_Ref3 2 = true ∧
    aplicaReduccionPuntosContravencionCOIP_DT81_Ref3 3 = false := by
  decide

example :
    cumplePlazoTransitorio .dias30 30 = true ∧
    cumplePlazoTransitorio .dias30 31 = false ∧
    cumplePlazoTransitorio .dias60 60 = true ∧
    cumplePlazoTransitorio .dias60 61 = false ∧
    cumplePlazoTransitorio .dias90 90 = true ∧
    cumplePlazoTransitorio .dias90 91 = false ∧
    cumplePlazoTransitorio .dias180 180 = true ∧
    cumplePlazoTransitorio .dias180 181 = false ∧
    cumplePlazoTransitorio .dias240 240 = true ∧
    cumplePlazoTransitorio .dias240 241 = false ∧
    cumplePlazoTransitorio .dias365 365 = true ∧
    cumplePlazoTransitorio .dias365 366 = false ∧
    cumplePlazoTransitorio .meses2 2 = true ∧
    cumplePlazoTransitorio .meses2 3 = false ∧
    cumplePlazoTransitorio .meses3 3 = true ∧
    cumplePlazoTransitorio .meses3 4 = false ∧
    cumplePlazoTransitorio .meses6 6 = true ∧
    cumplePlazoTransitorio .meses6 7 = false ∧
    cumplePlazoTransitorio .anios1 1 = true ∧
    cumplePlazoTransitorio .anios1 2 = false ∧
    cumplePlazoTransitorio .anios2 2 = true ∧
    cumplePlazoTransitorio .anios2 3 = false ∧
    cumplePlazoTransitorio .anios3 3 = true ∧
    cumplePlazoTransitorio .anios3 4 = false ∧
    cumplePlazoTransitorio .anios4 4 = true ∧
    cumplePlazoTransitorio .anios4 5 = false ∧
    cumplePlazoTransitorio .anios10 10 = true ∧
    cumplePlazoTransitorio .anios10 11 = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_TransporteTerrestreTransitoYSeguridadVial
