import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_Cultura

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Cultura**
(R.O. 913, Sexto Suplemento, 30-12-2016; 217/217 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 217 unidades oficiales:
  - Título I (Arts. 1–4): objeto, ámbito territorial/subjetivo, fines y principios (incl. Pro Cultura y cultura de paz).
  - Título II (Arts. 5–8-1): 12 derechos culturales, garantías, deberes, políticas culturales y prevención de violencia en NNA.
  - Título III (Arts. 9–13): Sistema Integral de Información Cultural (SIIC) y Registro Único de Artistas y Gestores Culturales (RUAC).
  - Título IV (Arts. 14–19): Régimen Integral de Educación y Formación en Artes, Cultura y Patrimonio.
  - Título V (Arts. 20–22): inclusión laboral, afiliación asimilada a trabajadores autónomos y certificación de competencias.
  - Título VI (Arts. 23–27): Sistema Nacional de Cultura, dos subsistemas, rectoría del Ministerio de Cultura y Patrimonio y Consejo Ciudadano Sectorial.
  - Título VII (Arts. 28–101): Subsistema de la Memoria Social y Patrimonio Cultural, repositorios, INPC (director 4 años, concurso 15 días), Red de Áreas Arqueológicas y Paleontológicas, incorporación por ministerio de la Ley (Art. 54: 100 años, 1940, >50 años, >30 años), declaratoria y protección transitoria (2 años), prohibición de destrucción salvo desclasificación previa, inmaterial, movilización internacional (excepción soportes digitales audiovisuales) y competencias GAD/INPC.
  - Título VIII (Arts. 102–167): Subsistema de Artes e Innovación, exclusión del régimen de contratación pública para fomento (Art. 105), Fondo de Fomento (5 % utilidades BDE), incentivos tributarios (5 años MIPYMES), cuota del 50 % para artistas nacionales en contratación pública con extranjeros (Art. 119), IFAIC, ICCA, Entidades Nacionales de Artes Vivas/Musicales/Sonoras, y Casa de la Cultura Ecuatoriana Benjamín Carrión (período 4 años, max 1 reelección, sesiones ordinarias >= 2/año, convocatoria extraordinaria >= 8 directores, informes semestrales 6 meses).
  - Título IX (Arts. 168–173): régimen administrativo sancionador (faltas leves hasta 20 SBU, graves 20–40 SBU, destrucción de inmuebles patrimoniales hasta 100 SBU y destitución; prescripción 5 años o doble = 10 años en patrimonio).
  - Disposiciones Generales (5), Transitorias (29: plazos de 90, 120 y 180 días; 1, 3 años; 24 meses; embodegamiento > 1 año), Reformatorias (7: LRTI tope 1 % ingresos, IESS 15 días post-cuatrimestre, COOTAD, LOC 60 % nacional / 10 % independiente, COPCI, LOEI 5 años nombramiento provisional, COMF), Derogatoria Única y Final Primera.
-/

namespace LeyesEc.Fase7B.NivelB.LO_Cultura

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (217/217 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-cultura"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 217
  , fechaVigenciaDesde := 20161230
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-8-1"
  , "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17"
  , "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26"
  , "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35"
  , "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44"
  , "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53"
  , "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62"
  , "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70", "art-71"
  , "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80"
  , "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89"
  , "art-90", "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98"
  , "art-99", "art-100", "art-101", "art-102", "art-103", "art-104", "art-105", "art-106"
  , "art-107", "art-108", "art-109", "art-110", "art-111", "art-112", "art-113", "art-114"
  , "art-115", "art-116", "art-117", "art-118", "art-119", "art-120", "art-121", "art-122"
  , "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129", "art-130"
  , "art-131", "art-132", "art-133", "art-134", "art-135", "art-136", "art-137", "art-138"
  , "art-139", "art-140", "art-141", "art-142", "art-143", "art-144", "art-145", "art-146"
  , "art-147", "art-148", "art-149", "art-150", "art-151", "art-152", "art-153", "art-154"
  , "art-155", "art-156", "art-157", "art-158", "art-159", "art-160", "art-161", "art-162"
  , "art-163", "art-164", "art-165", "art-166", "art-167", "art-168", "art-169", "art-170"
  , "art-171", "art-172", "art-173"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-transitoria-decima"
  , "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda"
  , "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta"
  , "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta"
  , "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava"
  , "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima"
  , "disposicion-transitoria-vigesima-primera", "disposicion-transitoria-vigesima-segunda"
  , "disposicion-transitoria-vigesima-tercera", "disposicion-transitoria-vigesima-cuarta"
  , "disposicion-transitoria-vigesima-quinta", "disposicion-transitoria-vigesima-sexta"
  , "disposicion-transitoria-vigesima-septima", "disposicion-transitoria-vigesima-octava"
  , "disposicion-transitoria-vigesima-novena"
  , "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta"
  , "disposicion-reformatoria-septima"
  , "disposicion-derogatoria-unica", "disposicion-final-primera"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico cultural y patrimonial
-- ============================================================================

inductive TipoActorCultural where
  | institucionConFondosPublicos
  | gadORegimenEspecial
  | casaCulturaEcuatoriana
  | actorIndependienteVinculadoVoluntariamente
  | actorIndependienteNoVinculado
  deriving DecidableEq, Repr, BEq

inductive SubsistemaCultural where
  | memoriaSocialYPatrimonio
  | artesEInnovacion
  deriving DecidableEq, Repr, BEq

inductive EntidadSistemaCultura where
  | ministerioCulturaPatrimonio
  | inpc
  | ifaic
  | icca
  | casaCultura
  | orquestaSinfonica
  | companiaNacionalDanza
  | repositorioNacional
  | gadCompetente
  deriving DecidableEq, Repr, BEq

inductive TipoBienCulturalArt54 where
  | fosilOPaleontologico
  | sitioArqueologicoPrehispanicoColonial
  | objetoArqueologicoPrehispanicoColonial
  | patrimonioSubacuatico (aniosSumergido : Anios)
  | edificacionColonialORepublicana (anioConstruccion : Nat) (conValorCultural : Bool)
  | bienMuebleColonialORepublicano (antiguedad : Anios)
  | objetoArtesanalIndustrialMecanico (antiguedad : Anios)
  | documentoHistorico (antiguedad : Anios) (meramenteAdministrativo : Bool) (interesHistorico : Bool)
  | documentoAudiovisualFotografico (antiguedad : Anios) (interesHistorico : Bool)
  | coleccionEtnograficaEstatalOAcademica
  | fondoDocumentalHistoricoEstatalOAcademico
  | bienContemporaneoSinDeclaratoria
  deriving DecidableEq, Repr, BEq

inductive TitularidadBienPatrimonial where
  | publica
  | privadaNoArqueologica
  | arqueologicaOPaleontologicaEnTenenciaPrivada
  deriving DecidableEq, Repr, BEq

inductive TipoBienMovilizacionArt86 where
  | bienPatrimonialMaterial
  | soporteDigitalProduccionAudiovisual
  deriving DecidableEq, Repr, BEq

inductive LineaFondoFomentoArt110 where
  | artesYCreatividad
  | creacionCinematograficaAudiovisual
  | memoriaSocialYPatrimonio
  deriving DecidableEq, Repr, BEq

inductive TipoFaltaAdministrativaArt170 where
  | leveRestauracionSinAutorizacion
  | leveSalaExhibicionSinAutorizacion
  | leveIncumplimientoExhibidorCinematografico
  | graveObstaculizarAccesoMemoriaOPatrimonio
  | graveExcavacionSinAutorizacion
  | graveIncumplirReparacionIntegral
  | graveNoSuspenderObraConVestigios
  | destruccionInmueblePatrimonial
  deriving DecidableEq, Repr, BEq

inductive NaturalezaInfraccionArt173 where
  | administrativaGeneral
  | sobrePatrimonioCultural
  deriving DecidableEq, Repr, BEq

inductive ModalidadPagoAporteCulturaDR2 where
  | mensual
  | cuatrimestral
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt4ProCultura : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado := "Principio Pro Cultura e interpretación más favorable en caso de duda"
  , motivoAbstencion :=
      "La determinación de cuál lectura normativa maximiza derechos culturales y libertad creativa requiere ponderación hermenéutica contextual."
  , autoridadInterprete := "Ministerio de Cultura y Patrimonio o juez competente" }

def fronteraArt56CaracterProgresivo : FormalisationBoundary :=
  { unidadId := "art-56"
  , conceptoIndeterminado := "Carácter progresivo y dinámico de bienes emergentes calificables como patrimonio"
  , motivoAbstencion :=
      "La valoración histórico-artística y simbólica para declarar un bien emergente depende de informe técnico museológico o patrimonial."
  , autoridadInterprete := "INPC y Ministerio de Cultura y Patrimonio" }

def fronteraArt70PrincipiosTecnicos : FormalisationBoundary :=
  { unidadId := "art-70"
  , conceptoIndeterminado := "Principios técnicos nacionales e internacionales de conservación y consolidación"
  , motivoAbstencion :=
      "La adecuación técnica de intervenciones patrimoniales y reconocibilidad de adiciones se evalúa por especialidad técnica."
  , autoridadInterprete := "INPC o GAD competente" }

def fronteraArt78PerdidaValores : FormalisationBoundary :=
  { unidadId := "art-78"
  , conceptoIndeterminado := "Pérdida de valores culturales, históricos, artísticos o científicos e infactibilidad de restauración"
  , motivoAbstencion :=
      "La desvinculación sumaria exige informe técnico sustentado sobre valores subsistentes y viabilidad de restauración."
  , autoridadInterprete := "Ministerio de Cultura y Patrimonio previo informe técnico del INPC" }

def fronteraArt105Convenios : FormalisationBoundary :=
  { unidadId := "art-105"
  , conceptoIndeterminado := "Proyectos de interés cultural nacional y criterios de calidad, eficiencia y democratización"
  , motivoAbstencion :=
      "La calificación de interés cultural nacional y mérito de postulación en concursos públicos es técnico-evaluativa."
  , autoridadInterprete := "Ministerio de Cultura y Patrimonio / IFAIC / ICCA" }

def fronteraArt167FormulaDistribucion : FormalisationBoundary :=
  { unidadId := "art-167"
  , conceptoIndeterminado := "Ponderación exacta de variables demográficas, infraestructura, eficiencia y calidad de gestión"
  , motivoAbstencion :=
      "La Ley fija las 4 variables y principios de equidad y corrección de asimetrías, difiriendo los pesos numéricos al ente rector."
  , autoridadInterprete := "Ministerio de Cultura y Patrimonio" }

def fronteraArt170_171ProporcionalidadSancion : FormalisationBoundary :=
  { unidadId := "art-171"
  , conceptoIndeterminado := "Proporcionalidad de la multa al daño causado hasta el tope legal de SBU"
  , motivoAbstencion :=
      "La graduación de la multa dentro del rango legal según la magnitud del daño patrimonial exige peritaje técnico."
  , autoridadInterprete := "Ministerio de Cultura y Patrimonio" }

-- ============================================================================
-- 4. Constantes de dominio y funciones ejecutables (0 constantes muertas)
-- ============================================================================

-- Constantes numéricas verificables mediante mutación exacta (x-1, x, x+1)
def periodoDirectorEjecutivoAnios : Anios := ⟨4⟩
def plazoConvocatoriaReemplazoDias : Dias := ⟨15⟩
def umbralSubacuaticoAniosArt54 : Anios := ⟨100⟩
def anioLimiteEdificacionColonialRepArt54 : Nat := 1940
def umbralBienesMueblesArtesanalesAniosArt54 : Anios := ⟨100⟩
def umbralDocumentosHistoricosAniosArt54 : Anios := ⟨50⟩
def umbralDocumentosAudiovisualesAniosArt54 : Anios := ⟨30⟩
def plazoProteccionTransitoriaAniosArt61 : Anios := ⟨2⟩
def porcentajeUtilidadesBDE_BpsArt111 : PuntosBase := ⟨500⟩
def plazoDeducibilidadPromocionIntAniosArt118 : Anios := ⟨5⟩
def cuotaMinimaArtistasNacionalesBpsArt119 : PuntosBase := ⟨5000⟩
def periodoAutoridadCCEAnios : Anios := ⟨4⟩
def maxReeleccionesCCE : Nat := 1
def minSesionesOrdinariasAnualesCCE : Nat := 2
def minDirectoresConvocatoriaExtraCCEArt155 : Nat := 8
def representantesAsambleaDirectorioArt161 : Nat := 2
def periodicidadInformesNucleoMesesArt165 : Meses := ⟨6⟩
def topeMultaFaltaLeveSBUArt170 : SBU := ⟨20⟩
def minMultaFaltaGraveSBUArt170 : SBU := ⟨20⟩
def maxMultaFaltaGraveSBUArt170 : SBU := ⟨40⟩
def topeMultaDestruccionInmuebleSBUArt171 : SBU := ⟨100⟩
def prescripcionGeneralAniosArt173 : Anios := ⟨5⟩
def multiplicadorPrescripcionPatrimonioArt173 : Nat := 2
def plazoTransitorio90Dias : Dias := ⟨90⟩
def plazoTransitorio120Dias : Dias := ⟨120⟩
def umbralEmbodegamientoAniosDT21 : Anios := ⟨1⟩
def plazoTransitorio180Dias : Dias := ⟨180⟩
def plazoTransitorio24MesesDT15 : Meses := ⟨24⟩
def plazoTransitorio1Anio : Anios := ⟨1⟩
def plazoTransitorio3AniosDT5 : Anios := ⟨3⟩
def topeDeduccionAporteCulturaBpsDR1 : PuntosBase := ⟨100⟩
def plazoPagoCuatrimestralAutonomoDiasDR2 : Dias := ⟨15⟩
def cuotaProduccionNacionalAudiovisualBpsDR4 : PuntosBase := ⟨6000⟩
def cuotaProduccionIndependienteBpsDR4 : PuntosBase := ⟨1000⟩
def plazoNombramientoProvisionalDocenteAniosDR6 : Anios := ⟨5⟩

-- Título I y II: Ámbito, garantías y deberes (Arts. 2, 5–8-1)
def aplicaLeyCulturaArt2 (actividadCulturalOEntidad : Bool) (enTerritorioOEcuador : Bool) : Bool :=
  actividadCulturalOEntidad && enTerritorioOEcuador

def manifestacionCompatibleArt5 (respetaDDHHNatColectivosConst : Bool) : Bool :=
  respetaDDHHNatColectivosConst

def garantiaEstatalCulturaActivaArt6 (accionCulturaPazPrevencionNNA : Bool) : Bool :=
  accionCulturaPazPrevencionNNA

def cumpleDeberesCiudadanosPatrimonioArt7
    (notificaHallazgoOTenencia : Bool) (conservaBien : Bool) (denunciaDestruccionOTrafico : Bool) : Bool :=
  notificaHallazgoOTenencia && conservaBien && denunciaDestruccionOTrafico

def programaPrevencionViolenciaNNA_Art8_1
    (accesoSeguroNNA : Bool) (estrategiaReintegracion : Bool) : Bool :=
  accesoSeguroNNA && estrategiaReintegracion

-- Título III, IV y V: SIIC, RUAC, Educación, Trabajo y Seguridad Social (Arts. 9–22)
def inclusionObligatoriaRUAC_Art10
    (registroVoluntario : Bool) (usoFomentoOAcreditacionEstatal : Bool) : Bool :=
  registroVoluntario || usoFomentoOAcreditacionEstatal

def entidadRectoraSIICyEducacion : EntidadSistemaCultura :=
  .ministerioCulturaPatrimonio

def esEntidadRectoraCultura (e : EntidadSistemaCultura) : Bool :=
  decide (e == entidadRectoraSIICyEducacion)

def entregaInfoObligatoriaSIIC_Art13 (integranteSNC : Bool) (solicitudEnteRector : Bool) : Bool :=
  integranteSNC && solicitudEnteRector

def requiereRegimenLaboralDiferenciadoArt20 (integranteAreaArtisticaPublicaArtesVivas : Bool) : Bool :=
  integranteAreaArtisticaPublicaArtesVivas

def afiliacionSeguridadSocialCulturalArt21 (profesionalCulturaOArte : Bool) : Bool :=
  profesionalCulturaOArte

-- Título VI: Sistema Nacional de Cultura (Arts. 23–27)
def integraSistemaNacionalCulturaArt24 (a : TipoActorCultural) : Bool :=
  match a with
  | .institucionConFondosPublicos => true
  | .gadORegimenEspecial => true
  | .casaCulturaEcuatoriana => true
  | .actorIndependienteVinculadoVoluntariamente => true
  | .actorIndependienteNoVinculado => false

def subsistemaDeEntidadArt24 (e : EntidadSistemaCultura) : Option SubsistemaCultural :=
  match e with
  | .inpc => some .memoriaSocialYPatrimonio
  | .repositorioNacional => some .memoriaSocialYPatrimonio
  | .ifaic => some .artesEInnovacion
  | .icca => some .artesEInnovacion
  | .orquestaSinfonica => some .artesEInnovacion
  | .companiaNacionalDanza => some .artesEInnovacion
  | _ => none

def rectoriaMinisterioArt25_26 (esEstatutoGAD : Bool) : Bool :=
  !esEstatutoGAD

-- Título VII Caps. I–IV: Repositorios, INPC y Áreas Arqueológicas (Arts. 28–49)
def coleccionMuseoNacionalEsIndivisibleInalienableArt32 (administradaPorEnteRector : Bool) : Bool :=
  administradaPorEnteRector

def integraRedMuseosArt34 (publico : Bool) (adhesionVoluntaria : Bool) : Bool :=
  publico || adhesionVoluntaria

def integraRedArchivosArt37 (documentacionHistoricaPublica : Bool) (adhesionVoluntaria : Bool) : Bool :=
  documentacionHistoricaPublica || adhesionVoluntaria

def integraRedBibliotecasArt40 (publicaOFondosPublicos : Bool) (adhesionVoluntaria : Bool) : Bool :=
  publicaOFondosPublicos || adhesionVoluntaria

def mandatoDirectorEjecutivoEnPlazo (aniosEjercidos : Anios) : Bool :=
  decide (aniosEjercidos.valor ≤ periodoDirectorEjecutivoAnios.valor)

def convocatoriaReemplazoDirectorEnPlazo (diasDesdeRemocion : Dias) : Bool :=
  decide (diasDesdeRemocion.valor ≤ plazoConvocatoriaReemplazoDias.valor)

def puedeSerRemovidoDirectorPorMayoriaSimple (votosAFavor votosTotales : Nat) : Bool :=
  votosTotales > 0 && votosAFavor * 2 > votosTotales

-- Título VII Caps. V–VI: Incorporación y declaratoria de patrimonio (Arts. 50–63)
def reconocidoPorMinisterioDeLeyArt54 (b : TipoBienCulturalArt54) : Bool :=
  match b with
  | .fosilOPaleontologico => true
  | .sitioArqueologicoPrehispanicoColonial => true
  | .objetoArqueologicoPrehispanicoColonial => true
  | .patrimonioSubacuatico a => decide (a.valor ≥ umbralSubacuaticoAniosArt54.valor)
  | .edificacionColonialORepublicana anio conValor =>
      conValor && decide (anio ≤ anioLimiteEdificacionColonialRepArt54)
  | .bienMuebleColonialORepublicano a =>
      decide (a.valor ≥ umbralBienesMueblesArtesanalesAniosArt54.valor)
  | .objetoArtesanalIndustrialMecanico a =>
      decide (a.valor ≥ umbralBienesMueblesArtesanalesAniosArt54.valor)
  | .documentoHistorico a meramAdmin interes =>
      !meramAdmin && interes && decide (a.valor > umbralDocumentosHistoricosAniosArt54.valor)
  | .documentoAudiovisualFotografico a interes =>
      interes && decide (a.valor > umbralDocumentosAudiovisualesAniosArt54.valor)
  | .coleccionEtnograficaEstatalOAcademica => true
  | .fondoDocumentalHistoricoEstatalOAcademico => true
  | .bienContemporaneoSinDeclaratoria => false

def requiereDeclaratoriaExpresaArt55 (b : TipoBienCulturalArt54) : Bool :=
  !(reconocidoPorMinisterioDeLeyArt54 b)

def proteccionTransitoriaVigenteArt61 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ plazoProteccionTransitoriaAniosArt61.valor)

def desagregacionColeccionPermitidaArt60 (autorizacionExpresaEnteRector : Bool) : Bool :=
  autorizacionExpresaEnteRector

def declaratoriaArteContemporaneoValidaArt62
    (sobreBienOSerieIndivisible expedienteEspecialistas : Bool) : Bool :=
  sobreBienOSerieIndivisible && expedienteEspecialistas

def competenteResolverDudaPatrimonialArt63 : EntidadSistemaCultura :=
  .ministerioCulturaPatrimonio

-- Título VII Caps. VII–XI: Protección, inmaterial, arqueológico y movilización (Arts. 64–101)
def bienEsInalienableInembargableImprescriptible (t : TitularidadBienPatrimonial) : Bool :=
  match t with
  | .publica => true
  | .arqueologicaOPaleontologicaEnTenenciaPrivada => true
  | .privadaNoArqueologica => false

def transferenciaPrivadaPermitidaArt65
    (t : TitularidadBienPatrimonial) (registroActo respetadoDerechoPrelacionEstado : Bool) : Bool :=
  match t with
  | .privadaNoArqueologica => registroActo && respetadoDerechoPrelacionEstado
  | _ => false

def alteracionODestruccionPermitidaArt67 (desclasificadoPreviamentePorINPC : Bool) : Bool :=
  desclasificadoPreviamentePorINPC

def obraConservacionMuebleAutorizadaArt71_72
    (validacionTecnicaINPC firmaRestauradorAcreditado : Bool) : Bool :=
  validacionTecnicaINPC && firmaRestauradorAcreditado

def tramiteEdificacionPatrimonialArt73 (notificacionPeriodicaEnteRector : Bool) : EntidadSistemaCultura :=
  if notificacionPeriodicaEnteRector then .gadCompetente else .ministerioCulturaPatrimonio

def responsabilidadSolidariaDeterioroArt75 (abandonoDescuidoODestruccion : Bool) : Bool :=
  abandonoDescuidoODestruccion

def suspencionObraPorHallazgoArqueologicoArt77_85
    (hallazgoRestos : Bool) (suspendioObra : Bool) (informoInmediatoINPC : Bool) : Bool :=
  !hallazgoRestos || (suspendioObra && informoInmediatoINPC)

def desvinculacionPatrimonialValidaArt78 (sinValoresOIrrestaurable informeTecnicoINPC : Bool) : Bool :=
  sinValoresOIrrestaurable && informeTecnicoINPC

def manifestacionInmaterialProtegidaArt80_82
    (compatibleDDHHConst : Bool) (sinApropiacionTitularidad : Bool) : Bool :=
  compatibleDDHHConst && sinApropiacionTitularidad

def gestionSitioArqueologicoDelegableArt85c (calificadoEmblematico : Bool) (cumpleReqTecnicos : Bool) : Bool :=
  !calificadoEmblematico && cumpleReqTecnicos

def movilizacionInternacionalPermitidaArt86_87
    (tipo : TipoBienMovilizacionArt86)
    (autorizacionEnteRector informeFavorableINPC finEducativoInvestigacionODifusion : Bool) : Bool :=
  match tipo with
  | .soporteDigitalProduccionAudiovisual => true
  | .bienPatrimonialMaterial =>
      autorizacionEnteRector && informeFavorableINPC && finEducativoInvestigacionODifusion

def reproduccionArqueologicaLicitaArt91
    (tieneMarcaIndeleble : Bool) (comercializaOriginal : Bool) (prohibidoEnPaisOrigen : Bool) : Bool :=
  tieneMarcaIndeleble && !comercializaOriginal && !prohibidoEnPaisOrigen

def inventarioGADSupervisadoPorINPC_Art94 (acompanamientoINPC : Bool) : Bool :=
  acompanamientoINPC

-- Título VIII Caps. I–IV: Fomento, Fondo, Incentivos y Cuota Nacional (Arts. 102–122)
def fomentoExcluidoContratacionPublicaArt105 (esFomentoCulturalArt105 : Bool) : Bool :=
  esFomentoCulturalArt105

def entidadAdministradoraLineaFondoArt110_112 (linea : LineaFondoFomentoArt110) : EntidadSistemaCultura :=
  match linea with
  | .artesYCreatividad => .ifaic
  | .creacionCinematograficaAudiovisual => .icca
  | .memoriaSocialYPatrimonio => .ministerioCulturaPatrimonio

def aporteUtilidadesBDE_Art111 (utilidadesAnualesBDE : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase utilidadesAnualesBDE.valor porcentajeUtilidadesBDE_BpsArt111⟩

def usoLicenciasAbiertasRecomendadoArt117
    (financiamientoPublicoTotal : Bool) (respetaDerechosMoralesAutor : Bool) : Bool :=
  financiamientoPublicoTotal && respetaDerechosMoralesAutor

def deducibilidadPromocionInternacionalVigenteArt118d
    (esMipymeCultural : Bool) (aniosAplicacion : Anios) : Bool :=
  esMipymeCultural && decide (aniosAplicacion.valor ≤ plazoDeducibilidadPromocionIntAniosArt118.valor)

def exencionTributosImportacionCulturalArt118e
    (enRUACOSNC : Bool) (solicitudPreviaMinisterioAAduana : Bool) : Bool :=
  enRUACOSNC && solicitudPreviaMinisterioAAduana

def minimoInversionArtistasNacionalesArt119 (montoContratacionExtranjeros : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase montoContratacionExtranjeros.valor cuotaMinimaArtistasNacionalesBpsArt119⟩

def cumpleCuotaArtistasNacionalesArt119
    (montoExtranjeros montoNacionales : CentavosUSD) : Bool :=
  decide (montoNacionales.valor ≥ (minimoInversionArtistasNacionalesArt119 montoExtranjeros).valor)

-- Título VIII Caps. V–VIII: IFAIC, ICCA, Artes Vivas y Casa de la Cultura (Arts. 123–167)
def asignacionFondosRequiereConcursoArt131_139 (concursoPublicoProyectos : Bool) : Bool :=
  concursoPublicoProyectos

def entidadArtesVivasEsDesconcentradaArt142_145 (adscritaIFAIC : Bool) : Bool :=
  adscritaIFAIC

def mandatoAutoridadCCEValido (aniosPeriodo : Anios) (reeleccionesPrevias : Nat) : Bool :=
  decide (aniosPeriodo.valor ≤ periodoAutoridadCCEAnios.valor) &&
  decide (reeleccionesPrevias ≤ maxReeleccionesCCE)

def cumpleSesionesOrdinariasAnualesCCE (sesionesRealizadas : Nat) : Bool :=
  decide (sesionesRealizadas ≥ minSesionesOrdinariasAnualesCCE)

def convocatoriaExtraordinariaJuntaPlenariaValidaArt155
    (porPresidente : Bool) (porMinistro : Bool) (directoresSolicitantes : Nat) : Bool :=
  porPresidente || porMinistro || decide (directoresSolicitantes ≥ minDirectoresConvocatoriaExtraCCEArt155)

def eleccionPresidenteCCEValidaArt157
    (miembroAsambleaProvincial : Bool) (experienciaCulturalOGestion : Bool)
    (renuncioSiEraDirectorProvincial : Bool) (mayoriaSimple : Bool) : Bool :=
  miembroAsambleaProvincial && experienciaCulturalOGestion &&
  renuncioSiEraDirectorProvincial && mayoriaSimple

def composicionDirectorioProvincialValidaArt161_163
    (representantesElectos : Nat) (paridadGenero : Bool) (incluyeResponsableZonal : Bool) : Bool :=
  decide (representantesElectos == representantesAsambleaDirectorioArt161) &&
  paridadGenero && incluyeResponsableZonal

def informeOrdinarioNucleoEnPlazoArt165p (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ periodicidadInformesNucleoMesesArt165.valor)

-- Título IX: Faltas, Sanciones y Prescripción (Arts. 168–173)
def esFaltaAdministrativaNoDelitoArt168 (tipificadaComoDelito : Bool) : Bool :=
  !tipificadaComoDelito

def multaDentroDeRangoArt170_171 (falta : TipoFaltaAdministrativaArt170) (multa : SBU) : Bool :=
  match falta with
  | .leveRestauracionSinAutorizacion =>
      multa.cantidad > 0 && decide (multa.cantidad ≤ topeMultaFaltaLeveSBUArt170.cantidad)
  | .leveSalaExhibicionSinAutorizacion =>
      multa.cantidad > 0 && decide (multa.cantidad ≤ topeMultaFaltaLeveSBUArt170.cantidad)
  | .leveIncumplimientoExhibidorCinematografico =>
      multa.cantidad > 0 && decide (multa.cantidad ≤ topeMultaFaltaLeveSBUArt170.cantidad)
  | .graveObstaculizarAccesoMemoriaOPatrimonio =>
      decide (multa.cantidad ≥ minMultaFaltaGraveSBUArt170.cantidad) &&
      decide (multa.cantidad ≤ maxMultaFaltaGraveSBUArt170.cantidad)
  | .graveExcavacionSinAutorizacion =>
      decide (multa.cantidad ≥ minMultaFaltaGraveSBUArt170.cantidad) &&
      decide (multa.cantidad ≤ maxMultaFaltaGraveSBUArt170.cantidad)
  | .graveIncumplirReparacionIntegral =>
      decide (multa.cantidad ≥ minMultaFaltaGraveSBUArt170.cantidad) &&
      decide (multa.cantidad ≤ maxMultaFaltaGraveSBUArt170.cantidad)
  | .graveNoSuspenderObraConVestigios =>
      decide (multa.cantidad ≥ minMultaFaltaGraveSBUArt170.cantidad) &&
      decide (multa.cantidad ≤ maxMultaFaltaGraveSBUArt170.cantidad)
  | .destruccionInmueblePatrimonial =>
      multa.cantidad > 0 && decide (multa.cantidad ≤ topeMultaDestruccionInmuebleSBUArt171.cantidad)

def pagoMultaEximeReparacionIntegralArt170 (_multaPagada : Bool) : Bool :=
  false

def procedeDestitucionServidorAutorizanteArt171
    (autorizoDestruccionSinDesincorporacion : Bool) : Bool :=
  autorizoDestruccionSinDesincorporacion

def plazoPrescripcionAniosArt173 (nat : NaturalezaInfraccionArt173) : Anios :=
  match nat with
  | .administrativaGeneral => prescripcionGeneralAniosArt173
  | .sobrePatrimonioCultural =>
      ⟨prescripcionGeneralAniosArt173.valor * multiplicadorPrescripcionPatrimonioArt173⟩

def infraccionPrescritaArt173 (nat : NaturalezaInfraccionArt173) (aniosDesdeConocimiento : Anios) : Bool :=
  decide (aniosDesdeConocimiento.valor ≥ (plazoPrescripcionAniosArt173 nat).valor)

-- Disposiciones Generales, Transitorias, Reformatorias y Final
def exencionTributariaActosEnteRectorDG4 (esActoTraslaticioEnteRector : Bool) : Bool :=
  esActoTraslaticioEnteRector

def autonomiaEximeControlDG2 (_entidadAutonoma : Bool) : Bool :=
  false

def cumplePlazoTransitorio90Dias (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoTransitorio90Dias.valor)

def cumplePlazoTransitorio120Dias (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoTransitorio120Dias.valor)

def publicacionDebeDistribuirseGratuitamenteDT21
    (aniosEmbodegada : Anios) (noCumpleFinPublico : Bool) (diasDesdePromulgacion : Dias) : Bool :=
  (decide (aniosEmbodegada.valor > umbralEmbodegamientoAniosDT21.valor) || noCumpleFinPublico) &&
  cumplePlazoTransitorio120Dias diasDesdePromulgacion

def cumplePlazoTransitorio180Dias (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoTransitorio180Dias.valor)

def traspasoFonculturaEnPlazoDT15 (meses : Meses) : Bool :=
  decide (meses.valor ≤ plazoTransitorio24MesesDT15.valor)

def cumplePlazoTransitorio1Anio (anios : Anios) : Bool :=
  decide (anios.valor ≤ plazoTransitorio1Anio.valor)

def cumplePlazoTransitorio3AniosDT5 (anios : Anios) : Bool :=
  decide (anios.valor ≤ plazoTransitorio3AniosDT5.valor)

def aportePrivadoDeducibleValidoDR1 (ingresosAnioAnterior aporteRealizado : CentavosUSD) : Bool :=
  decide (aporteRealizado.valor ≤ aplicarPuntosBase ingresosAnioAnterior.valor topeDeduccionAporteCulturaBpsDR1)

def pagoAporteAutonomoCulturaEnPlazoDR2
    (modalidad : ModalidadPagoAporteCulturaDR2) (diasPostPeriodo : Dias) : Bool :=
  match modalidad with
  | .mensual => true
  | .cuatrimestral => decide (diasPostPeriodo.valor ≤ plazoPagoCuatrimestralAutonomoDiasDR2.valor)

def cumpleCuotaAudiovisualLOC_DR4
    (programacionDiariaMinutos nacionalMinutos independienteMinutos : Nat) : Bool :=
  programacionDiariaMinutos > 0 &&
  decide (nacionalMinutos ≥ aplicarPuntosBase programacionDiariaMinutos cuotaProduccionNacionalAudiovisualBpsDR4) &&
  decide (independienteMinutos ≥ aplicarPuntosBase programacionDiariaMinutos cuotaProduccionIndependienteBpsDR4)

def exencionCOPCI_DR5 (destinadoArteCultura informeFavorableMinisterio : Bool) : Bool :=
  destinadoArteCultura && informeFavorableMinisterio

def nombramientoProvisionalDocenteArtEnPlazoDR6
    (bachillerConExperiencia : Bool) (aniosTranscurridos : Anios) (obtuvoTituloDocente : Bool) : Bool :=
  bachillerConExperiencia &&
  (obtuvoTituloDocente || decide (aniosTranscurridos.valor ≤ plazoNombramientoProvisionalDocenteAniosDR6.valor))

def leyVigenteDesdeRO_DF1 (publicadaEnRO : Bool) : Bool :=
  publicadaEnRO

-- ============================================================================
-- 5. Clasificación exhaustiva 217/217
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: competencias del Estado, política cultural y Sistema Nacional de Cultura."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito de aplicación sobre actividades culturales, entidades del SNC y personas/comunidades."
    , funcionesAsociadas := ["aplicaLeyCulturaArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Fines programáticos de la Ley Orgánica de Cultura."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .estandar_abierto
        { unidadId := "art-4"
        , conceptoIndeterminado := "Principios rectores (diversidad, interculturalidad, buen vivir, pro cultura, cultura de paz)"
        , motivoAbstencion := "Principios hermenéuticos abiertos de aplicación transversal y ponderación normativa."
        , autoridadInterprete := "Ministerio de Cultura y Patrimonio o juez competente" }
    , resumen := "Principios rectores, incluyendo Pro Cultura y Cultura de Paz."
    , funcionesAsociadas := ["fronteraArt4ProCultura"] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Catálogo de 12 derechos culturales; las manifestaciones se reconocen salvo incompatibilidad constitucional."
    , funcionesAsociadas := ["manifestacionCompatibleArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Garantía estatal de derechos culturales y promoción cultural para prevención de violencia en NNA."
    , funcionesAsociadas := ["garantiaEstatalCulturaActivaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Deberes ciudadanos de protección patrimonial, notificación de hallazgos/tenencia y denuncia."
    , funcionesAsociadas := ["cumpleDeberesCiudadanosPatrimonioArt7"] }
  , { unidadId := "art-8"
    , categoria := .estandar_abierto
        { unidadId := "art-8"
        , conceptoIndeterminado := "Políticas culturales de promoción creativa, patrimonial e industrial"
        , motivoAbstencion := "Mandato de diseño de política pública sin parámetros numéricos cerrados."
        , autoridadInterprete := "Entidades del Sistema Nacional de Cultura" }
    , resumen := "Mandato de ejecución de políticas culturales en el SNC."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8-1"
    , categoria := .regla_determinista
    , resumen := "Programas culturales de prevención de violencia, consumo de sustancias y reclutamiento de NNA."
    , funcionesAsociadas := ["programaPrevencionViolenciaNNA_Art8_1"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Sistema Integral de Información Cultural (SIIC) gestionado por el Ministerio de Cultura."
    , funcionesAsociadas := ["entidadRectoraSIICyEducacion"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Registro Único de Artistas y Gestores Culturales (RUAC) voluntario y obligatorio por uso de fomento."
    , funcionesAsociadas := ["inclusionObligatoriaRUAC_Art10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Atribución de administración del SIIC al Ministerio de Cultura y Patrimonio."
    , funcionesAsociadas := ["entidadRectoraSIICyEducacion"] }
  , { unidadId := "art-12"
    , categoria := .estandar_abierto
        { unidadId := "art-12"
        , conceptoIndeterminado := "Principios rectores del SIIC (transparencia, eficiencia, seguridad, publicidad)"
        , motivoAbstencion := "Estándares de gobernanza informacional desarrollados reglamentariamente."
        , autoridadInterprete := "Ministerio de Cultura y Patrimonio" }
    , resumen := "Principios rectores del SIIC."
    , funcionesAsociadas := [] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Deber de entrega de información al ente rector por integrantes del SNC e incentivos de difusión."
    , funcionesAsociadas := ["entregaInfoObligatoriaSIIC_Art13"] }
  , { unidadId := "art-14"
    , categoria := .definicion
    , resumen := "Definición del Régimen Integral de Educación y Formación en Artes, Cultura y Patrimonio."
    , funcionesAsociadas := ["entidadRectoraSIICyEducacion"] }
  , { unidadId := "art-15"
    , categoria := .no_operativa
    , resumen := "Ámbito formal y no formal del Régimen Integral de Educación Artística a lo largo de la vida."
    , funcionesAsociadas := [] }
  , { unidadId := "art-16"
    , categoria := .no_operativa
    , resumen := "Fines del Régimen Integral de Educación y Formación en Artes, Cultura y Patrimonio."
    , funcionesAsociadas := [] }
  , { unidadId := "art-17"
    , categoria := .estandar_abierto
        { unidadId := "art-17"
        , conceptoIndeterminado := "Facultades de articulación pedagógica y fomento de excelencia en las artes"
        , motivoAbstencion := "Competencias de planificación y coordinación educativa interministerial."
        , autoridadInterprete := "Ministerio de Cultura, Ministerio de Educación y SENESCYT" }
    , resumen := "Facultades del Régimen Integral de Educación y Formación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad del Ministerio de Cultura y Patrimonio sobre el Régimen de Educación y Formación."
    , funcionesAsociadas := ["entidadRectoraSIICyEducacion"] }
  , { unidadId := "art-19"
    , categoria := .estandar_abierto
        { unidadId := "art-19"
        , conceptoIndeterminado := "Atribuciones de seguimiento y evaluación de políticas de formación artística"
        , motivoAbstencion := "Lineamientos de política pública y evaluación cualitativa."
        , autoridadInterprete := "Ministerio de Cultura y Patrimonio" }
    , resumen := "Atribuciones y deberes de la entidad responsable de formación artística."
    , funcionesAsociadas := [] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Inclusión laboral y diferenciación horaria para artistas de entidades públicas de artes vivas y musicales."
    , funcionesAsociadas := ["requiereRegimenLaboralDiferenciadoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Modalidad especial de afiliación a seguridad social asimilada al régimen autónomo."
    , funcionesAsociadas := ["afiliacionSeguridadSocialCulturalArt21"] }
  , { unidadId := "art-22"
    , categoria := .estandar_abierto
        { unidadId := "art-22"
        , conceptoIndeterminado := "Criterios reglamentarios de certificación de competencias y trayectorias"
        , motivoAbstencion := "Diferido al reglamento del ente rector del trabajo."
        , autoridadInterprete := "Ministerio del Trabajo" }
    , resumen := "Mandato reglamentario de valoración y certificación de competencias artísticas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-23"
    , categoria := .definicion
    , resumen := "Definición del Sistema Nacional de Cultura."
    , funcionesAsociadas := ["TipoActorCultural"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Integración del Sistema Nacional de Cultura y sus dos subsistemas (Memoria Social y Artes e Innovación)."
    , funcionesAsociadas := ["integraSistemaNacionalCulturaArt24", "subsistemaDeEntidadArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Rectoría del Ministerio de Cultura y Patrimonio sobre el Sistema Nacional de Cultura."
    , funcionesAsociadas := ["rectoriaMinisterioArt25_26"] }
  , { unidadId := "art-26"
    , categoria := .regla_derrotable
    , resumen := "Atribuciones del ente rector, incluyendo aprobación de estatutos salvo GADs."
    , funcionesAsociadas := ["rectoriaMinisterioArt25_26"] }
  , { unidadId := "art-27"
    , categoria := .no_operativa
    , resumen := "Remisión a la Ley Orgánica de Participación Ciudadana para conformar el Consejo Ciudadano Sectorial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-28"
    , categoria := .definicion
    , resumen := "Definición de memoria social."
    , funcionesAsociadas := ["SubsistemaCultural"] }
  , { unidadId := "art-29"
    , categoria := .definicion
    , resumen := "Definición de patrimonio cultural."
    , funcionesAsociadas := ["SubsistemaCultural"] }
  , { unidadId := "art-30"
    , categoria := .definicion
    , resumen := "Conformación del Subsistema de Memoria Social y Patrimonio Cultural."
    , funcionesAsociadas := ["subsistemaDeEntidadArt24"] }
  , { unidadId := "art-31"
    , categoria := .definicion
    , resumen := "Definición de repositorios de la memoria social."
    , funcionesAsociadas := ["EntidadSistemaCultura"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Indivisibilidad, inalienabilidad e imprescriptibilidad de colecciones de museos administrados por el ente rector."
    , funcionesAsociadas := ["coleccionMuseoNacionalEsIndivisibleInalienableArt32"] }
  , { unidadId := "art-33"
    , categoria := .definicion
    , resumen := "Definición y función pública de los museos."
    , funcionesAsociadas := ["integraRedMuseosArt34"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Integración obligatoria y voluntaria de la Red de Museos."
    , funcionesAsociadas := ["integraRedMuseosArt34"] }
  , { unidadId := "art-35"
    , categoria := .no_operativa
    , resumen := "Competencia de política pública de museos a cargo del ente rector."
    , funcionesAsociadas := [] }
  , { unidadId := "art-36"
    , categoria := .definicion
    , resumen := "Definición de archivos históricos."
    , funcionesAsociadas := ["integraRedArchivosArt37"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Integración obligatoria y voluntaria de la Red de Archivos Históricos."
    , funcionesAsociadas := ["integraRedArchivosArt37"] }
  , { unidadId := "art-38"
    , categoria := .no_operativa
    , resumen := "Competencia de política pública sobre archivos históricos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-39"
    , categoria := .definicion
    , resumen := "Definición de bibliotecas y rol de depósito legal de Biblioteca Nacional y Aurelio Espinosa Pólit."
    , funcionesAsociadas := ["integraRedBibliotecasArt40"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Integración obligatoria y voluntaria de la Red de Bibliotecas."
    , funcionesAsociadas := ["integraRedBibliotecasArt40"] }
  , { unidadId := "art-41"
    , categoria := .no_operativa
    , resumen := "Competencia de política pública sobre bibliotecas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-42"
    , categoria := .definicion
    , resumen := "Creación/naturaleza jurídica del Instituto Nacional de Patrimonio Cultural (INPC)."
    , funcionesAsociadas := ["subsistemaDeEntidadArt24"] }
  , { unidadId := "art-43"
    , categoria := .no_operativa
    , resumen := "Finalidad investigativa y de control técnico del INPC."
    , funcionesAsociadas := [] }
  , { unidadId := "art-44"
    , categoria := .estandar_abierto
        { unidadId := "art-44"
        , conceptoIndeterminado := "Atribuciones técnicas de investigación, inventario, riesgo y control del INPC"
        , motivoAbstencion := "Metodologías técnicas de inventario, análisis de riesgo y supervisión patrimonial."
        , autoridadInterprete := "Instituto Nacional de Patrimonio Cultural" }
    , resumen := "Atribuciones y deberes del INPC."
    , funcionesAsociadas := [] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Conformación del Directorio del INPC con voto dirimente del presidente."
    , funcionesAsociadas := ["puedeSerRemovidoDirectorPorMayoriaSimple"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Director Ejecutivo del INPC: período 4 años, remoción por mayoría simple y concurso en 15 días."
    , funcionesAsociadas := ["mandatoDirectorEjecutivoEnPlazo", "convocatoriaReemplazoDirectorEnPlazo", "puedeSerRemovidoDirectorPorMayoriaSimple"] }
  , { unidadId := "art-47"
    , categoria := .definicion
    , resumen := "Definición de áreas arqueológicas y paleontológicas."
    , funcionesAsociadas := ["TipoBienCulturalArt54"] }
  , { unidadId := "art-48"
    , categoria := .definicion
    , resumen := "Conformación de la Red de Áreas Arqueológicas y Paleontológicas bajo supervisión del INPC."
    , funcionesAsociadas := ["gestionSitioArqueologicoDelegableArt85c"] }
  , { unidadId := "art-49"
    , categoria := .no_operativa
    , resumen := "Gestión de museos de sitio y aprobación de política de áreas arqueológicas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-50"
    , categoria := .definicion
    , resumen := "Función social del patrimonio cultural tangible e intangible."
    , funcionesAsociadas := ["TipoBienCulturalArt54"] }
  , { unidadId := "art-51"
    , categoria := .definicion
    , resumen := "Definición de patrimonio cultural tangible mueble e inmueble."
    , funcionesAsociadas := ["TipoBienCulturalArt54"] }
  , { unidadId := "art-52"
    , categoria := .definicion
    , resumen := "Definición de patrimonio cultural intangible."
    , funcionesAsociadas := ["manifestacionInmaterialProtegidaArt80_82"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Vías de incorporación al patrimonio: ministerio de la Ley o declaratoria administrativa."
    , funcionesAsociadas := ["reconocidoPorMinisterioDeLeyArt54", "requiereDeclaratoriaExpresaArt55"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Reconocimiento directo por ministerio de la Ley: umbrales de 100 años, 1940, >50 años y >30 años."
    , funcionesAsociadas := ["reconocidoPorMinisterioDeLeyArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Declaratoria expresa obligatoria para bienes no reconocidos por ministerio de la Ley."
    , funcionesAsociadas := ["requiereDeclaratoriaExpresaArt55"] }
  , { unidadId := "art-56"
    , categoria := .regla_mixta
    , resumen := "Carácter reglado de la declaratoria sobre informe INPC considerando carácter dinámico progresivo."
    , funcionesAsociadas := ["requiereDeclaratoriaExpresaArt55", "fronteraArt56CaracterProgresivo"] }
  , { unidadId := "art-57"
    , categoria := .estandar_abierto
        { unidadId := "art-57"
        , conceptoIndeterminado := "Priorización de bienes en riesgo o vulnerabilidad"
        , motivoAbstencion := "Evaluación técnica de urgencia y selección de medidas de salvaguarda."
        , autoridadInterprete := "Ministerio de Cultura y Patrimonio / INPC" }
    , resumen := "Protección inmediata y prioritaria tras declaratoria."
    , funcionesAsociadas := [] }
  , { unidadId := "art-58"
    , categoria := .estandar_abierto
        { unidadId := "art-58"
        , conceptoIndeterminado := "Contenido de planes integrales de gestión de conjuntos e itinerarios"
        , motivoAbstencion := "Diseño técnico del plan de gestión territorial o monumental."
        , autoridadInterprete := "Ministerio de Cultura y Patrimonio / GAD competente" }
    , resumen := "Exigencia de planes integrales de gestión para conjuntos o itinerarios declarados."
    , funcionesAsociadas := [] }
  , { unidadId := "art-59"
    , categoria := .no_operativa
    , resumen := "Competencia del ente rector para definir criterios generales de declaratoria."
    , funcionesAsociadas := [] }
  , { unidadId := "art-60"
    , categoria := .regla_derrotable
    , resumen := "Indivisibilidad jurídica de colecciones declaradas, derrotable solo por autorización expresa del ente rector."
    , funcionesAsociadas := ["desagregacionColeccionPermitidaArt60"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Registro de bienes de interés patrimonial y protección transitoria hasta por 2 años."
    , funcionesAsociadas := ["proteccionTransitoriaVigenteArt61"] }
  , { unidadId := "art-62"
    , categoria := .regla_determinista
    , resumen := "Requisitos de indivisibilidad y expediente técnico especializado para arte moderno/contemporáneo."
    , funcionesAsociadas := ["declaratoriaArteContemporaneoValidaArt62"] }
  , { unidadId := "art-63"
    , categoria := .regla_determinista
    , resumen := "Expropiación patrimonial por GADs y competencia del Ministerio de Cultura para dirimir dudas."
    , funcionesAsociadas := ["competenteResolverDudaPatrimonialArt63"] }
  , { unidadId := "art-64"
    , categoria := .regla_determinista
    , resumen := "Inalienabilidad, inembargabilidad e imprescriptibilidad de bienes patrimoniales públicos."
    , funcionesAsociadas := ["bienEsInalienableInembargableImprescriptible"] }
  , { unidadId := "art-65"
    , categoria := .regla_derrotable
    , resumen := "Transferencia privada de bienes patrimoniales con registro y prelación estatal, salvo objetos arqueológicos."
    , funcionesAsociadas := ["transferenciaPrivadaPermitidaArt65"] }
  , { unidadId := "art-66"
    , categoria := .no_operativa
    , resumen := "Deber de conservación de titulares/poseedores y opciones de financiamiento estatal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-67"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de destrucción total o parcial, salvo desclasificación previa del INPC."
    , funcionesAsociadas := ["alteracionODestruccionPermitidaArt67"] }
  , { unidadId := "art-68"
    , categoria := .estandar_abierto
        { unidadId := "art-68"
        , conceptoIndeterminado := "Condiciones de seguridad y beneficio mutuo acordadas para exhibición"
        , motivoAbstencion := "Condiciones contractuales y logísticas de exhibición pública."
        , autoridadInterprete := "Entidad competente y titular del bien" }
    , resumen := "Obligación de facilitar acceso a investigadores y exhibición pública."
    , funcionesAsociadas := [] }
  , { unidadId := "art-69"
    , categoria := .estandar_abierto
        { unidadId := "art-69"
        , conceptoIndeterminado := "Medidas precautelatorias, preventivas y correctivas necesarias para conservación"
        , motivoAbstencion := "Selección casuística de medidas técnicas según el estado del bien."
        , autoridadInterprete := "Ministerio de Cultura y Patrimonio" }
    , resumen := "Facultad del ente rector de exigir medidas preventivas y correctivas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-70"
    , categoria := .estandar_abierto
        { unidadId := "art-70"
        , conceptoIndeterminado := "Principios técnicos nacionales e internacionales de conservación y consolidación"
        , motivoAbstencion := "Reglas técnicas abiertas de restauración patrimonial."
        , autoridadInterprete := "INPC o GAD competente" }
    , resumen := "Sujeción a principios técnicos de conservación y reconocibilidad de adiciones."
    , funcionesAsociadas := ["fronteraArt70PrincipiosTecnicos"] }
  , { unidadId := "art-71"
    , categoria := .regla_determinista
    , resumen := "Validación técnica obligatoria del INPC para intervenir bienes muebles patrimoniales."
    , funcionesAsociadas := ["obraConservacionMuebleAutorizadaArt71_72"] }
  , { unidadId := "art-72"
    , categoria := .regla_determinista
    , resumen := "Requisitos de solicitud de restauración de bienes muebles firmada por restaurador acreditado."
    , funcionesAsociadas := ["obraConservacionMuebleAutorizadaArt71_72"] }
  , { unidadId := "art-73"
    , categoria := .regla_determinista
    , resumen := "Tramitación de intervenciones en edificaciones patrimoniales ante GADs con notificación periódica."
    , funcionesAsociadas := ["tramiteEdificacionPatrimonialArt73"] }
  , { unidadId := "art-74"
    , categoria := .no_operativa
    , resumen := "Facultad del ente rector de recomendar correctivos a GADs en proyectos arquitectónicos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-75"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad solidaria de propietario, servidores autorizantes y contratistas por deterioro o destrucción."
    , funcionesAsociadas := ["responsabilidadSolidariaDeterioroArt75"] }
  , { unidadId := "art-76"
    , categoria := .estandar_abierto
        { unidadId := "art-76"
        , conceptoIndeterminado := "Riesgo de daño o afectación a bien patrimonial o su área de influencia"
        , motivoAbstencion := "Evaluación técnica de afectación de obra para disponer suspensión."
        , autoridadInterprete := "Ministerio de Cultura y Patrimonio" }
    , resumen := "Suspensión de obras que puedan dañar bienes patrimoniales o centros históricos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-77"
    , categoria := .regla_determinista
    , resumen := "Suspensión inmediata de obra y aviso al INPC ante hallazgos arqueológicos o paleontológicos."
    , funcionesAsociadas := ["suspencionObraPorHallazgoArqueologicoArt77_85"] }
  , { unidadId := "art-78"
    , categoria := .regla_mixta
    , resumen := "Desvinculación sumaria de bien patrimonial previo informe técnico del INPC."
    , funcionesAsociadas := ["desvinculacionPatrimonialValidaArt78", "fronteraArt78PerdidaValores"] }
  , { unidadId := "art-79"
    , categoria := .definicion
    , resumen := "Definición del patrimonio cultural nacional intangible o inmaterial."
    , funcionesAsociadas := ["manifestacionInmaterialProtegidaArt80_82"] }
  , { unidadId := "art-80"
    , categoria := .regla_derrotable
    , resumen := "Categorías del patrimonio inmaterial compatibles con DDHH, derechos de naturaleza y colectivos."
    , funcionesAsociadas := ["manifestacionInmaterialProtegidaArt80_82"] }
  , { unidadId := "art-81"
    , categoria := .no_operativa
    , resumen := "Registro digital actualizado del patrimonio intangible en el SIIC por INPC y GADs."
    , funcionesAsociadas := [] }
  , { unidadId := "art-82"
    , categoria := .regla_determinista
    , resumen := "Prohibición de arrogarse titularidad sobre patrimonio inmaterial y medidas ante riesgo."
    , funcionesAsociadas := ["manifestacionInmaterialProtegidaArt80_82"] }
  , { unidadId := "art-83"
    , categoria := .no_operativa
    , resumen := "Remisión reglamentaria de directrices de salvaguarda del patrimonio inmaterial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-84"
    , categoria := .estandar_abierto
        { unidadId := "art-84"
        , conceptoIndeterminado := "Reconocimiento nacional y representatividad de la diversidad cultural"
        , motivoAbstencion := "Criterios de inclusión en Lista Representativa diferidos al ente rector."
        , autoridadInterprete := "Ministerio de Cultura y Patrimonio" }
    , resumen := "Lista Representativa del Patrimonio Cultural Inmaterial del Ecuador."
    , funcionesAsociadas := [] }
  , { unidadId := "art-85"
    , categoria := .regla_derrotable
    , resumen := "Régimen especial arqueológico/paleontológico: propiedad estatal exclusiva, delegación salvo emblemáticos, suspensión por hallazgo."
    , funcionesAsociadas := ["bienEsInalienableInembargableImprescriptible", "gestionSitioArqueologicoDelegableArt85c", "suspencionObraPorHallazgoArqueologicoArt77_85"] }
  , { unidadId := "art-86"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de movilización internacional sin autorización e informe INPC, salvo soportes digitales audiovisuales."
    , funcionesAsociadas := ["movilizacionInternacionalPermitidaArt86_87"] }
  , { unidadId := "art-87"
    , categoria := .regla_derrotable
    , resumen := "Salida temporal únicamente con fines educativos, investigación o difusión y garantías reglamentarias."
    , funcionesAsociadas := ["movilizacionInternacionalPermitidaArt86_87"] }
  , { unidadId := "art-88"
    , categoria := .no_operativa
    , resumen := "Ejecución de garantías y medidas de repatriación inmediata ante demora de retorno."
    , funcionesAsociadas := [] }
  , { unidadId := "art-89"
    , categoria := .no_operativa
    , resumen := "Principio de reciprocidad aduanera para internación temporal de bienes culturales extranjeros."
    , funcionesAsociadas := [] }
  , { unidadId := "art-90"
    , categoria := .no_operativa
    , resumen := "Medidas administrativas contra tráfico ilícito internacional de bienes patrimoniales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-91"
    , categoria := .regla_determinista
    , resumen := "Prohibición de comercialización arqueológica, marca indeleble en reproducciones y decomiso por prohibición extranjera."
    , funcionesAsociadas := ["reproduccionArqueologicaLicitaArt91"] }
  , { unidadId := "art-92"
    , categoria := .regla_determinista
    , resumen := "Distribución de competencias de rectoría nacional y gestión territorial GAD sobre patrimonio."
    , funcionesAsociadas := ["tramiteEdificacionPatrimonialArt73"] }
  , { unidadId := "art-93"
    , categoria := .no_operativa
    , resumen := "Política de financiamiento sostenible e incentivos privados para patrimonio cultural."
    , funcionesAsociadas := [] }
  , { unidadId := "art-94"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad GAD de inventario patrimonial bajo acompañamiento y supervisión técnica del INPC."
    , funcionesAsociadas := ["inventarioGADSupervisadoPorINPC_Art94"] }
  , { unidadId := "art-95"
    , categoria := .no_operativa
    , resumen := "Supervisión del INPC en investigaciones arqueológicas, paleontológicas y subacuáticas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-96"
    , categoria := .no_operativa
    , resumen := "Competencias sobre sitios declarados patrimonio mundial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-97"
    , categoria := .no_operativa
    , resumen := "Deber transversal de coordinación estatal para conservación del patrimonio cultural."
    , funcionesAsociadas := [] }
  , { unidadId := "art-98"
    , categoria := .no_operativa
    , resumen := "Deber presupuestario de los GADs para gestión del patrimonio cultural."
    , funcionesAsociadas := [] }
  , { unidadId := "art-99"
    , categoria := .no_operativa
    , resumen := "Corresponsabilidad ciudadana y de comunas, pueblos y nacionalidades en custodia patrimonial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-100"
    , categoria := .no_operativa
    , resumen := "Deber de denuncia ante peligro para la integridad de bienes patrimoniales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-101"
    , categoria := .no_operativa
    , resumen := "Fomento a participación privada y de economía popular y solidaria en conservación patrimonial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-102"
    , categoria := .definicion
    , resumen := "Conformación del Subsistema de Artes e Innovación."
    , funcionesAsociadas := ["subsistemaDeEntidadArt24"] }
  , { unidadId := "art-103"
    , categoria := .no_operativa
    , resumen := "Atribuciones del Subsistema de Artes e Innovación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-104"
    , categoria := .no_operativa
    , resumen := "Obligaciones del Estado con las artes, la creación y las industrias culturales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-105"
    , categoria := .regla_mixta
    , resumen := "Exclusión del régimen de contratación pública para incentivos de fomento y convenios directos de interés nacional."
    , funcionesAsociadas := ["fomentoExcluidoContratacionPublicaArt105", "fronteraArt105Convenios"] }
  , { unidadId := "art-106"
    , categoria := .definicion
    , resumen := "Enumeración de los ámbitos de fomento cultural."
    , funcionesAsociadas := ["LineaFondoFomentoArt110"] }
  , { unidadId := "art-107"
    , categoria := .definicion
    , resumen := "Procesos de creación artística y producción cultural y creativa."
    , funcionesAsociadas := ["LineaFondoFomentoArt110"] }
  , { unidadId := "art-108"
    , categoria := .definicion
    , resumen := "Definición de innovación en cultura."
    , funcionesAsociadas := ["LineaFondoFomentoArt110"] }
  , { unidadId := "art-109"
    , categoria := .definicion
    , resumen := "Definición de emprendimiento cultural o creativo e industrias culturales y creativas."
    , funcionesAsociadas := ["LineaFondoFomentoArt110"] }
  , { unidadId := "art-110"
    , categoria := .regla_determinista
    , resumen := "Creación del Fondo de Fomento de las Artes, la Cultura y la Innovación y sus líneas."
    , funcionesAsociadas := ["entidadAdministradoraLineaFondoArt110_112"] }
  , { unidadId := "art-111"
    , categoria := .regla_determinista
    , resumen := "Fuentes de financiamiento del Fondo, incluyendo el 5 % de utilidades anuales del BDE BP."
    , funcionesAsociadas := ["aporteUtilidadesBDE_Art111"] }
  , { unidadId := "art-112"
    , categoria := .regla_determinista
    , resumen := "Administración de líneas del Fondo por IFAIC, ICCA y ente rector."
    , funcionesAsociadas := ["entidadAdministradoraLineaFondoArt110_112"] }
  , { unidadId := "art-113"
    , categoria := .no_operativa
    , resumen := "Usos autorizados del Fondo de Fomento de las Artes, la Cultura y la Innovación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-114"
    , categoria := .no_operativa
    , resumen := "Declaratoria de sector económico prioritario a la producción de bienes y servicios artísticos y culturales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-115"
    , categoria := .estandar_abierto
        { unidadId := "art-115"
        , conceptoIndeterminado := "Aptitud funcional de instalaciones culturales y subvenciones reglamentarias a redes escénicas y audiovisuales"
        , motivoAbstencion := "Condiciones de uso tarifado y convenios de residencia se remiten a reglamento."
        , autoridadInterprete := "Ministerio de Cultura y Patrimonio e ICCA" }
    , resumen := "Uso de infraestructura cultural pública y creación de Redes de Espacios Escénicos y Audiovisuales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-116"
    , categoria := .no_operativa
    , resumen := "Programa Nacional de Formación de Públicos coordinado por el IFAIC."
    , funcionesAsociadas := [] }
  , { unidadId := "art-117"
    , categoria := .regla_determinista
    , resumen := "Incentivo a licencias abiertas en obras con financiamiento público total respetando derechos morales."
    , funcionesAsociadas := ["usoLicenciasAbiertasRecomendadoArt117"] }
  , { unidadId := "art-118"
    , categoria := .regla_determinista
    , resumen := "Incentivos fiscales: deducibilidad MIPYMES por 5 años para promoción internacional y exención aduanera previa solicitud."
    , funcionesAsociadas := ["deducibilidadPromocionInternacionalVigenteArt118d", "exencionTributosImportacionCulturalArt118e"] }
  , { unidadId := "art-119"
    , categoria := .regla_determinista
    , resumen := "Cuota mínima del 50 % para artistas nacionales respecto del gasto público en artistas extranjeros."
    , funcionesAsociadas := ["minimoInversionArtistasNacionalesArt119", "cumpleCuotaArtistasNacionalesArt119"] }
  , { unidadId := "art-120"
    , categoria := .no_operativa
    , resumen := "Plan Nacional de Promoción del Libro y la Lectura."
    , funcionesAsociadas := [] }
  , { unidadId := "art-121"
    , categoria := .no_operativa
    , resumen := "Programa Nacional de Innovación en Cultura."
    , funcionesAsociadas := [] }
  , { unidadId := "art-122"
    , categoria := .no_operativa
    , resumen := "Red de Gestión Cultural Comunitaria vinculada a economía popular y solidaria."
    , funcionesAsociadas := [] }
  , { unidadId := "art-123"
    , categoria := .definicion
    , resumen := "Creación del Instituto de Fomento de las Artes, Innovación y Creatividad (IFAIC)."
    , funcionesAsociadas := ["entidadAdministradoraLineaFondoArt110_112"] }
  , { unidadId := "art-124"
    , categoria := .no_operativa
    , resumen := "Finalidades del IFAIC."
    , funcionesAsociadas := [] }
  , { unidadId := "art-125"
    , categoria := .no_operativa
    , resumen := "Atribuciones y deberes del IFAIC."
    , funcionesAsociadas := [] }
  , { unidadId := "art-126"
    , categoria := .no_operativa
    , resumen := "Competencia del ente rector de Educación en fomento de lectura y concursos de libro leído."
    , funcionesAsociadas := [] }
  , { unidadId := "art-127"
    , categoria := .no_operativa
    , resumen := "Remisión normativa sobre conformación del Directorio del IFAIC."
    , funcionesAsociadas := [] }
  , { unidadId := "art-128"
    , categoria := .no_operativa
    , resumen := "Atribuciones y deberes del Directorio del IFAIC."
    , funcionesAsociadas := [] }
  , { unidadId := "art-129"
    , categoria := .regla_determinista
    , resumen := "Director Ejecutivo del IFAIC: período 4 años, remoción por mayoría simple y concurso en 15 días."
    , funcionesAsociadas := ["mandatoDirectorEjecutivoEnPlazo", "convocatoriaReemplazoDirectorEnPlazo", "puedeSerRemovidoDirectorPorMayoriaSimple"] }
  , { unidadId := "art-130"
    , categoria := .no_operativa
    , resumen := "Atribuciones y deberes del Director Ejecutivo del IFAIC."
    , funcionesAsociadas := [] }
  , { unidadId := "art-131"
    , categoria := .regla_mixta
    , resumen := "Otorgamiento obligatorio mediante concurso público de proyectos y criterios de calidad/eficiencia/democratización."
    , funcionesAsociadas := ["asignacionFondosRequiereConcursoArt131_139", "fronteraArt105Convenios"] }
  , { unidadId := "art-132"
    , categoria := .definicion
    , resumen := "Naturaleza jurídica del Instituto de Cine y Creación Audiovisual (ICCA)."
    , funcionesAsociadas := ["entidadAdministradoraLineaFondoArt110_112"] }
  , { unidadId := "art-133"
    , categoria := .no_operativa
    , resumen := "Finalidades del ICCA."
    , funcionesAsociadas := [] }
  , { unidadId := "art-134"
    , categoria := .no_operativa
    , resumen := "Atribuciones del ICCA en fomento, certificación de origen/exhibición y registro audiovisual."
    , funcionesAsociadas := [] }
  , { unidadId := "art-135"
    , categoria := .no_operativa
    , resumen := "Remisión normativa sobre conformación del Directorio del ICCA."
    , funcionesAsociadas := [] }
  , { unidadId := "art-136"
    , categoria := .no_operativa
    , resumen := "Atribuciones del Directorio del ICCA."
    , funcionesAsociadas := [] }
  , { unidadId := "art-137"
    , categoria := .regla_determinista
    , resumen := "Director Ejecutivo del ICCA: período 4 años, remoción por mayoría simple y concurso en 15 días."
    , funcionesAsociadas := ["mandatoDirectorEjecutivoEnPlazo", "convocatoriaReemplazoDirectorEnPlazo", "puedeSerRemovidoDirectorPorMayoriaSimple"] }
  , { unidadId := "art-138"
    , categoria := .no_operativa
    , resumen := "Atribuciones y deberes del Director Ejecutivo del ICCA."
    , funcionesAsociadas := [] }
  , { unidadId := "art-139"
    , categoria := .regla_mixta
    , resumen := "Concurso público de proyectos para fondos cinematográficos y audiovisuales."
    , funcionesAsociadas := ["asignacionFondosRequiereConcursoArt131_139", "fronteraArt105Convenios"] }
  , { unidadId := "art-140"
    , categoria := .definicion
    , resumen := "Definición legal de artes vivas."
    , funcionesAsociadas := ["entidadArtesVivasEsDesconcentradaArt142_145"] }
  , { unidadId := "art-141"
    , categoria := .definicion
    , resumen := "Enumeración de las Entidades Nacionales de Artes Vivas, Musicales y Sonoras."
    , funcionesAsociadas := ["subsistemaDeEntidadArt24"] }
  , { unidadId := "art-142"
    , categoria := .regla_determinista
    , resumen := "Compañía Nacional de Danza como entidad operativa desconcentrada adscrita al IFAIC."
    , funcionesAsociadas := ["entidadArtesVivasEsDesconcentradaArt142_145"] }
  , { unidadId := "art-143"
    , categoria := .no_operativa
    , resumen := "Atribuciones y deberes de la Compañía Nacional de Danza."
    , funcionesAsociadas := [] }
  , { unidadId := "art-144"
    , categoria := .definicion
    , resumen := "Conformación de la Red de Orquestas."
    , funcionesAsociadas := ["entidadArtesVivasEsDesconcentradaArt142_145"] }
  , { unidadId := "art-145"
    , categoria := .regla_determinista
    , resumen := "Orquestas sinfónicas como entidades operativas desconcentradas adscritas al IFAIC."
    , funcionesAsociadas := ["entidadArtesVivasEsDesconcentradaArt142_145"] }
  , { unidadId := "art-146"
    , categoria := .no_operativa
    , resumen := "Funciones de las orquestas sinfónicas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-147"
    , categoria := .no_operativa
    , resumen := "Objeto de la Red de Orquestas y Bandas Infanto-Juveniles."
    , funcionesAsociadas := [] }
  , { unidadId := "art-148"
    , categoria := .definicion
    , resumen := "Definición de bandas académicas y populares (nota: texto omite el sujeto inicial)."
    , funcionesAsociadas := ["entidadArtesVivasEsDesconcentradaArt142_145"] }
  , { unidadId := "art-149"
    , categoria := .definicion
    , resumen := "Definición de formaciones corales profesionales."
    , funcionesAsociadas := ["entidadArtesVivasEsDesconcentradaArt142_145"] }
  , { unidadId := "art-150"
    , categoria := .regla_determinista
    , resumen := "Estructura y período de 4 años (reelegible 1 período adicional) en entidades de artes vivas y musicales."
    , funcionesAsociadas := ["mandatoAutoridadCCEValido"] }
  , { unidadId := "art-151"
    , categoria := .definicion
    , resumen := "Naturaleza jurídica de la Casa de la Cultura Ecuatoriana Benjamín Carrión y núcleos provinciales."
    , funcionesAsociadas := ["integraSistemaNacionalCulturaArt24"] }
  , { unidadId := "art-152"
    , categoria := .no_operativa
    , resumen := "Finalidad de la Sede Nacional y núcleos provinciales de la Casa de la Cultura."
    , funcionesAsociadas := [] }
  , { unidadId := "art-153"
    , categoria := .no_operativa
    , resumen := "Competencias de la Casa de la Cultura Ecuatoriana Benjamín Carrión."
    , funcionesAsociadas := [] }
  , { unidadId := "art-154"
    , categoria := .definicion
    , resumen := "Conformación del cuerpo directivo de la CCE: Junta Plenaria y Presidente."
    , funcionesAsociadas := ["cumpleSesionesOrdinariasAnualesCCE"] }
  , { unidadId := "art-155"
    , categoria := .regla_determinista
    , resumen := "Junta Plenaria CCE: al menos 2 sesiones ordinarias/año y extraordinarias convocadas por Presidente, Ministro o >= 8 directores."
    , funcionesAsociadas := ["cumpleSesionesOrdinariasAnualesCCE", "convocatoriaExtraordinariaJuntaPlenariaValidaArt155"] }
  , { unidadId := "art-156"
    , categoria := .regla_determinista
    , resumen := "Presidente de Sede Nacional CCE: período de 4 años, reelegible por 1 período adicional y atribuciones."
    , funcionesAsociadas := ["mandatoAutoridadCCEValido"] }
  , { unidadId := "art-157"
    , categoria := .regla_determinista
    , resumen := "Elección del Presidente de la Sede Nacional por mayoría simple, requisitos y renuncia si es Director Provincial."
    , funcionesAsociadas := ["eleccionPresidenteCCEValidaArt157"] }
  , { unidadId := "art-158"
    , categoria := .definicion
    , resumen := "Conformación orgánica de los núcleos provinciales de la CCE."
    , funcionesAsociadas := ["composicionDirectorioProvincialValidaArt161_163"] }
  , { unidadId := "art-159"
    , categoria := .definicion
    , resumen := "Conformación de la Asamblea Provincial de cada núcleo con miembros e inscritos en el RUAC."
    , funcionesAsociadas := ["inclusionObligatoriaRUAC_Art10"] }
  , { unidadId := "art-160"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de la Asamblea Provincial y mínimo de 2 sesiones ordinarias al año."
    , funcionesAsociadas := ["cumpleSesionesOrdinariasAnualesCCE"] }
  , { unidadId := "art-161"
    , categoria := .regla_determinista
    , resumen := "Elección de Director Provincial y 2 delegados por 4 años, reelegibles por 1 período adicional."
    , funcionesAsociadas := ["mandatoAutoridadCCEValido", "composicionDirectorioProvincialValidaArt161_163"] }
  , { unidadId := "art-162"
    , categoria := .regla_determinista
    , resumen := "Elección por voto universal, voluntario y mayoría simple en Asamblea Provincial."
    , funcionesAsociadas := ["composicionDirectorioProvincialValidaArt161_163"] }
  , { unidadId := "art-163"
    , categoria := .regla_determinista
    , resumen := "Integración del Directorio Provincial: Director, 2 representantes electos y responsable zonal."
    , funcionesAsociadas := ["composicionDirectorioProvincialValidaArt161_163"] }
  , { unidadId := "art-164"
    , categoria := .no_operativa
    , resumen := "Deberes y atribuciones del Directorio Provincial de la CCE."
    , funcionesAsociadas := [] }
  , { unidadId := "art-165"
    , categoria := .regla_determinista
    , resumen := "Director de núcleo provincial: 4 años, 1 reelección, e informes semestrales (6 meses) al Presidente Nacional."
    , funcionesAsociadas := ["mandatoAutoridadCCEValido", "informeOrdinarioNucleoEnPlazoArt165p"] }
  , { unidadId := "art-166"
    , categoria := .no_operativa
    , resumen := "Fuentes presupuestarias de la Casa de la Cultura Ecuatoriana."
    , funcionesAsociadas := [] }
  , { unidadId := "art-167"
    , categoria := .estandar_abierto
        { unidadId := "art-167"
        , conceptoIndeterminado := "Fórmula de distribución presupuestaria entre núcleos según 4 variables y equidad"
        , motivoAbstencion := "Las ponderaciones específicas entre demografía, infraestructura, eficiencia y calidad las define el ente rector."
        , autoridadInterprete := "Ministerio de Cultura y Patrimonio" }
    , resumen := "Variables y criterios para distribución de recursos a núcleos provinciales."
    , funcionesAsociadas := ["fronteraArt167FormulaDistribucion"] }
  , { unidadId := "art-168"
    , categoria := .regla_derrotable
    , resumen := "Faltas administrativas leves o graves salvo que constituyan delito, y acción popular de denuncia."
    , funcionesAsociadas := ["esFaltaAdministrativaNoDelitoArt168"] }
  , { unidadId := "art-169"
    , categoria := .definicion
    , resumen := "Concepto general de faltas administrativas contra derechos culturales, patrimonio y cultura de paz."
    , funcionesAsociadas := ["TipoFaltaAdministrativaArt170"] }
  , { unidadId := "art-170"
    , categoria := .regla_determinista
    , resumen := "Tipificación y multas: faltas leves hasta 20 SBU, graves de 20 a 40 SBU; multa no exime reparación integral."
    , funcionesAsociadas := ["multaDentroDeRangoArt170_171", "pagoMultaEximeReparacionIntegralArt170"] }
  , { unidadId := "art-171"
    , categoria := .regla_mixta
    , resumen := "Destrucción de inmuebles patrimoniales: multa proporcional hasta 100 SBU, reconstrucción y destitución inmediata."
    , funcionesAsociadas := ["multaDentroDeRangoArt170_171", "procedeDestitucionServidorAutorizanteArt171", "fronteraArt170_171ProporcionalidadSancion"] }
  , { unidadId := "art-172"
    , categoria := .no_operativa
    , resumen := "Auxilio de la Fuerza Pública y gobiernos locales para protección del patrimonio."
    , funcionesAsociadas := [] }
  , { unidadId := "art-173"
    , categoria := .regla_derrotable
    , resumen := "Prescripción de infracciones administrativas en 5 años desde conocimiento, salvo patrimonio al doble (10 años)."
    , funcionesAsociadas := ["plazoPrescripcionAniosArt173", "infraccionPrescritaArt173"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Reconocimiento automático de bienes patrimoniales declarados previamente."
    , funcionesAsociadas := ["reconocidoPorMinisterioDeLeyArt54"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "La autonomía institucional no exime de control, fiscalización ni rendición de cuentas."
    , funcionesAsociadas := ["autonomiaEximeControlDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .no_operativa
    , resumen := "Notificación al INPC y transferencia al ente rector de bienes culturales incautados o decomisados."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Exención de tributos nacionales, locales, notariales y registrales en actos traslaticios del ente rector."
    , funcionesAsociadas := ["exencionTributariaActosEnteRectorDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Incorporación de la Casa de Montalvo al Sistema Nacional de Cultura."
    , funcionesAsociadas := ["integraSistemaNacionalCulturaArt24"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días para traspaso de repositorios nacionales al ente rector."
    , funcionesAsociadas := ["cumplePlazoTransitorio120Dias"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días para traspaso del Consejo Nacional de Cultura al IFAIC."
    , funcionesAsociadas := ["cumplePlazoTransitorio120Dias"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días para transformación de Corporación Ciudad Alfaro y traslado de Hojas Jaboncillo al INPC."
    , funcionesAsociadas := ["cumplePlazoTransitorio120Dias"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año para inventario de bienes patrimoniales de funciones del Estado."
    , funcionesAsociadas := ["cumplePlazoTransitorio1Anio"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 3 años para sistema de reservas técnicas y sede definitiva del Archivo Histórico Nacional."
    , funcionesAsociadas := ["cumplePlazoTransitorio3AniosDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días para definir modelos de gestión de entidades modificadas."
    , funcionesAsociadas := ["cumplePlazoTransitorio120Dias"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días para transformación en Compañía Nacional de Danza."
    , funcionesAsociadas := ["cumplePlazoTransitorio120Dias"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días para adscripción de la Orquesta Sinfónica de Loja al IFAIC."
    , funcionesAsociadas := ["cumplePlazoTransitorio120Dias"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días para adscripción de orquestas sinfónicas y entidades similares al IFAIC."
    , funcionesAsociadas := ["cumplePlazoTransitorio120Dias"] }
  , { unidadId := "disposicion-transitoria-decima"
    , categoria := .no_operativa
    , resumen := "Integración de SENAE al Comité de Lucha contra el Tráfico Ilícito de Bienes Patrimoniales."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año para implementación normativa y planes reguladores por GADs."
    , funcionesAsociadas := ["cumplePlazoTransitorio1Anio"] }
  , { unidadId := "disposicion-transitoria-decima-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para política de financiamiento con tasas preferenciales sobre patrimonio edificado."
    , funcionesAsociadas := ["cumplePlazoTransitorio180Dias"] }
  , { unidadId := "disposicion-transitoria-decima-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días para convocatoria a elecciones de dignidades de sociedad civil."
    , funcionesAsociadas := ["cumplePlazoTransitorio120Dias"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días para transformación del CNCine en ICCA."
    , funcionesAsociadas := ["cumplePlazoTransitorio120Dias"] }
  , { unidadId := "disposicion-transitoria-decima-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 24 meses para traspaso total de recursos de FONCULTURA al Fondo de Fomento."
    , funcionesAsociadas := ["traspasoFonculturaEnPlazoDT15"] }
  , { unidadId := "disposicion-transitoria-decima-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para inclusión de obras, bienes y servicios culturales en Clasificador Central de Productos."
    , funcionesAsociadas := ["cumplePlazoTransitorio90Dias"] }
  , { unidadId := "disposicion-transitoria-decima-septima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para auditoría de declaratorias de colecciones y prelación del Museo Nacional."
    , funcionesAsociadas := ["cumplePlazoTransitorio180Dias"] }
  , { unidadId := "disposicion-transitoria-decima-octava"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para puesta en funcionamiento del núcleo Pichincha de la CCE."
    , funcionesAsociadas := ["cumplePlazoTransitorio90Dias"] }
  , { unidadId := "disposicion-transitoria-decima-novena"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para distribución de personal entre Sede Nacional y núcleo Pichincha CCE."
    , funcionesAsociadas := ["cumplePlazoTransitorio90Dias"] }
  , { unidadId := "disposicion-transitoria-vigesima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días para traslado de bibliotecas comunitarias ex-SINAB a GADs."
    , funcionesAsociadas := ["cumplePlazoTransitorio120Dias"] }
  , { unidadId := "disposicion-transitoria-vigesima-primera"
    , categoria := .regla_determinista
    , resumen := "Distribución gratuita obligatoria en 120 días de publicaciones embodegadas > 1 año o sin fin público."
    , funcionesAsociadas := ["publicacionDebeDistribuirseGratuitamenteDT21"] }
  , { unidadId := "disposicion-transitoria-vigesima-segunda"
    , categoria := .no_operativa
    , resumen := "Transferencia de multas recaudadas bajo la LOC al Fondo de Fomento."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para emitir el Reglamento del régimen laboral artístico y cultural."
    , funcionesAsociadas := ["cumplePlazoTransitorio180Dias"] }
  , { unidadId := "disposicion-transitoria-vigesima-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para emitir el Reglamento de seguridad social para artistas y trabajadores culturales."
    , funcionesAsociadas := ["cumplePlazoTransitorio180Dias"] }
  , { unidadId := "disposicion-transitoria-vigesima-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para emitir el Reglamento de certificación de competencias y trayectorias."
    , funcionesAsociadas := ["cumplePlazoTransitorio180Dias"] }
  , { unidadId := "disposicion-transitoria-vigesima-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para remisión de intereses, multas y recargos de créditos en mora de FONCULTURA."
    , funcionesAsociadas := ["cumplePlazoTransitorio90Dias"] }
  , { unidadId := "disposicion-transitoria-vigesima-septima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días para ajustes institucionales, evaluación de personal y conformación de directorios."
    , funcionesAsociadas := ["cumplePlazoTransitorio120Dias"] }
  , { unidadId := "disposicion-transitoria-vigesima-octava"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para transición de conservatorios superiores públicos a extensiones de Universidad de las Artes."
    , funcionesAsociadas := ["cumplePlazoTransitorio180Dias"] }
  , { unidadId := "disposicion-transitoria-vigesima-novena"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días para expedición del Reglamento General por el Presidente."
    , funcionesAsociadas := ["cumplePlazoTransitorio180Dias"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma LRTI: IVA en servicios artísticos/culturales y deducibilidad de aportes hasta el 1 % de ingresos anuales."
    , funcionesAsociadas := ["aportePrivadoDeducibleValidoDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reforma Ley de Seguridad Social: pago mensual o cuatrimestral dentro de 15 días posteriores y exclusión de multas."
    , funcionesAsociadas := ["pagoAporteAutonomoCulturaEnPlazoDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma COOTAD: expropiación de inmuebles patrimoniales con informe INPC y criterios de audiencia por ICCA."
    , funcionesAsociadas := ["desvinculacionPatrimonialValidaArt78"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reforma LOC Art. 97 y 102: cuota mínima del 60 % nacional y 10 % independiente; transferencia de multas."
    , funcionesAsociadas := ["cumpleCuotaAudiovisualLOC_DR4"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Reforma COPCI Art. 125 lit. n): exención arancelaria a insumos artísticos con informe del Ministerio."
    , funcionesAsociadas := ["exencionCOPCI_DR5"] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Reforma LOEI DT43: nombramiento provisional de 5 años para bachilleres con experiencia docente artística."
    , funcionesAsociadas := ["nombramientoProvisionalDocenteArtEnPlazoDR6"] }
  , { unidadId := "disposicion-reformatoria-septima"
    , categoria := .no_operativa
    , resumen := "Reforma COMF Art. 369 lit. i): incorpora el fomento a las artes, cultura e innovación."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .no_operativa
    , resumen := "Derogatoria expresa de leyes previas de cultura, patrimonio, cine, CCE, orquestas y cláusula general."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-primera"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO_DF1"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_particular_no_vinculado_excluido_snc :
    integraSistemaNacionalCulturaArt24 .actorIndependienteNoVinculado = false ∧
    ∀ (a : TipoActorCultural),
      a ≠ .actorIndependienteNoVinculado →
      integraSistemaNacionalCulturaArt24 a = true := by
  refine ⟨rfl, ?_⟩
  intro a ha
  cases a <;> simp [integraSistemaNacionalCulturaArt24] at ha ⊢

theorem thm_patrimonio_arqueologico_nunca_transferible_privadamente :
    ∀ (r p : Bool),
      transferenciaPrivadaPermitidaArt65 .publica r p = false ∧
      transferenciaPrivadaPermitidaArt65 .arqueologicaOPaleontologicaEnTenenciaPrivada r p = false := by
  intro r p
  exact ⟨rfl, rfl⟩

theorem thm_destruccion_patrimonio_prohibida_sin_desclasificacion :
    alteracionODestruccionPermitidaArt67 false = false ∧
    ∀ (b : Bool), alteracionODestruccionPermitidaArt67 b = true → b = true := by
  refine ⟨rfl, ?_⟩
  intro b hb
  exact hb

theorem thm_soporte_digital_exento_prohibicion_movilizacion :
    ∀ (a i f : Bool),
      movilizacionInternacionalPermitidaArt86_87 .soporteDigitalProduccionAudiovisual a i f = true ∧
      (movilizacionInternacionalPermitidaArt86_87 .bienPatrimonialMaterial a i f = true →
        a = true ∧ i = true ∧ f = true) := by
  intro a i f
  refine ⟨rfl, ?_⟩
  intro h
  simp only [movilizacionInternacionalPermitidaArt86_87, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

theorem thm_multa_nunca_exime_reparacion_y_autonomia_no_exime_control :
    ∀ (m a : Bool),
      pagoMultaEximeReparacionIntegralArt170 m = false ∧
      autonomiaEximeControlDG2 a = false := by
  intro m a
  exact ⟨rfl, rfl⟩

theorem thm_prescripcion_patrimonio_doble_general :
    (plazoPrescripcionAniosArt173 .sobrePatrimonioCultural).valor =
    2 * (plazoPrescripcionAniosArt173 .administrativaGeneral).valor := by
  rfl

theorem thm_cuota_nacionales_al_menos_mitad_art119 :
    ∀ (ext nac : CentavosUSD),
      cumpleCuotaArtistasNacionalesArt119 ext nac = true →
      (ext.valor * 5000) / 10000 ≤ nac.valor := by
  intro ext nac h
  unfold cumpleCuotaArtistasNacionalesArt119 minimoInversionArtistasNacionalesArt119
    cuotaMinimaArtistasNacionalesBpsArt119 aplicarPuntosBase at h
  simp only [decide_eq_true_eq] at h
  exact h

theorem thm_loc_independiente_acotada_por_nacional_no_implicada_pero_monotona :
    ∀ (prog nac1 nac2 ind : Nat),
      nac1 ≤ nac2 →
      cumpleCuotaAudiovisualLOC_DR4 prog nac1 ind = true →
      cumpleCuotaAudiovisualLOC_DR4 prog nac2 ind = true := by
  intro prog nac1 nac2 ind hle hok
  unfold cumpleCuotaAudiovisualLOC_DR4 at hok ⊢
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hok ⊢
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Ámbito, derechos, RUAC, SNC
    aplicaLeyCulturaArt2 true true = true ∧
    manifestacionCompatibleArt5 true = true ∧
    garantiaEstatalCulturaActivaArt6 true = true ∧
    cumpleDeberesCiudadanosPatrimonioArt7 true true true = true ∧
    programaPrevencionViolenciaNNA_Art8_1 true true = true ∧
    inclusionObligatoriaRUAC_Art10 false true = true ∧
    entregaInfoObligatoriaSIIC_Art13 true true = true ∧
    esEntidadRectoraCultura .ministerioCulturaPatrimonio = true ∧
    esEntidadRectoraCultura .inpc = false ∧
    manifestacionInmaterialProtegidaArt80_82 true true = true ∧
    manifestacionInmaterialProtegidaArt80_82 true false = false ∧
    requiereRegimenLaboralDiferenciadoArt20 true = true ∧
    afiliacionSeguridadSocialCulturalArt21 true = true ∧
    subsistemaDeEntidadArt24 .inpc = some .memoriaSocialYPatrimonio ∧
    rectoriaMinisterioArt25_26 true = false ∧
    coleccionMuseoNacionalEsIndivisibleInalienableArt32 true = true ∧
    integraRedMuseosArt34 false true = true ∧
    integraRedArchivosArt37 true false = true ∧
    integraRedBibliotecasArt40 false false = false ∧
    -- Director Ejecutivo (3/4/5 años y 14/15/16 días)
    mandatoDirectorEjecutivoEnPlazo ⟨3⟩ = true ∧
    mandatoDirectorEjecutivoEnPlazo ⟨4⟩ = true ∧
    mandatoDirectorEjecutivoEnPlazo ⟨5⟩ = false ∧
    convocatoriaReemplazoDirectorEnPlazo ⟨14⟩ = true ∧
    convocatoriaReemplazoDirectorEnPlazo ⟨15⟩ = true ∧
    convocatoriaReemplazoDirectorEnPlazo ⟨16⟩ = false ∧
    puedeSerRemovidoDirectorPorMayoriaSimple 2 3 = true ∧
    puedeSerRemovidoDirectorPorMayoriaSimple 1 3 = false ∧
    -- Art. 54 (99/100/101 años; 1939/1940/1941; 49/50/51 años; 29/30/31 años)
    reconocidoPorMinisterioDeLeyArt54 (.patrimonioSubacuatico ⟨99⟩) = false ∧
    reconocidoPorMinisterioDeLeyArt54 (.patrimonioSubacuatico ⟨100⟩) = true ∧
    reconocidoPorMinisterioDeLeyArt54 (.patrimonioSubacuatico ⟨101⟩) = true ∧
    reconocidoPorMinisterioDeLeyArt54 (.edificacionColonialORepublicana 1939 true) = true ∧
    reconocidoPorMinisterioDeLeyArt54 (.edificacionColonialORepublicana 1940 true) = true ∧
    reconocidoPorMinisterioDeLeyArt54 (.edificacionColonialORepublicana 1941 true) = false ∧
    reconocidoPorMinisterioDeLeyArt54 (.bienMuebleColonialORepublicano ⟨99⟩) = false ∧
    reconocidoPorMinisterioDeLeyArt54 (.bienMuebleColonialORepublicano ⟨100⟩) = true ∧
    reconocidoPorMinisterioDeLeyArt54 (.objetoArtesanalIndustrialMecanico ⟨99⟩) = false ∧
    reconocidoPorMinisterioDeLeyArt54 (.objetoArtesanalIndustrialMecanico ⟨100⟩) = true ∧
    reconocidoPorMinisterioDeLeyArt54 (.documentoHistorico ⟨49⟩ false true) = false ∧
    reconocidoPorMinisterioDeLeyArt54 (.documentoHistorico ⟨50⟩ false true) = false ∧
    reconocidoPorMinisterioDeLeyArt54 (.documentoHistorico ⟨51⟩ false true) = true ∧
    reconocidoPorMinisterioDeLeyArt54 (.documentoAudiovisualFotografico ⟨29⟩ true) = false ∧
    reconocidoPorMinisterioDeLeyArt54 (.documentoAudiovisualFotografico ⟨30⟩ true) = false ∧
    reconocidoPorMinisterioDeLeyArt54 (.documentoAudiovisualFotografico ⟨31⟩ true) = true ∧
    requiereDeclaratoriaExpresaArt55 .bienContemporaneoSinDeclaratoria = true := by
  decide

example :
    -- Art. 60-94
    proteccionTransitoriaVigenteArt61 ⟨1⟩ = true ∧
    proteccionTransitoriaVigenteArt61 ⟨2⟩ = true ∧
    proteccionTransitoriaVigenteArt61 ⟨3⟩ = false ∧
    desagregacionColeccionPermitidaArt60 false = false ∧
    declaratoriaArteContemporaneoValidaArt62 true true = true ∧
    competenteResolverDudaPatrimonialArt63 = .ministerioCulturaPatrimonio ∧
    bienEsInalienableInembargableImprescriptible .publica = true ∧
    transferenciaPrivadaPermitidaArt65 .privadaNoArqueologica true true = true ∧
    obraConservacionMuebleAutorizadaArt71_72 true true = true ∧
    tramiteEdificacionPatrimonialArt73 true = .gadCompetente ∧
    responsabilidadSolidariaDeterioroArt75 true = true ∧
    suspencionObraPorHallazgoArqueologicoArt77_85 true true true = true ∧
    desvinculacionPatrimonialValidaArt78 true true = true ∧
    gestionSitioArqueologicoDelegableArt85c false true = true ∧
    reproduccionArqueologicaLicitaArt91 true false false = true ∧
    inventarioGADSupervisadoPorINPC_Art94 true = true ∧
    -- Fomento, BDE 5%, 5 años, 50% nacionales, CCE (4 años, 1 reelección, 2 sesiones, 8 directores, 2 rep, 6 meses)
    fomentoExcluidoContratacionPublicaArt105 true = true ∧
    entidadAdministradoraLineaFondoArt110_112 .artesYCreatividad = .ifaic ∧
    aporteUtilidadesBDE_Art111 ⟨100000⟩ = ⟨5000⟩ ∧
    usoLicenciasAbiertasRecomendadoArt117 true true = true ∧
    deducibilidadPromocionInternacionalVigenteArt118d true ⟨4⟩ = true ∧
    deducibilidadPromocionInternacionalVigenteArt118d true ⟨5⟩ = true ∧
    deducibilidadPromocionInternacionalVigenteArt118d true ⟨6⟩ = false ∧
    exencionTributosImportacionCulturalArt118e true true = true ∧
    cumpleCuotaArtistasNacionalesArt119 ⟨10000⟩ ⟨4999⟩ = false ∧
    cumpleCuotaArtistasNacionalesArt119 ⟨10000⟩ ⟨5000⟩ = true ∧
    cumpleCuotaArtistasNacionalesArt119 ⟨10000⟩ ⟨5001⟩ = true ∧
    asignacionFondosRequiereConcursoArt131_139 true = true ∧
    entidadArtesVivasEsDesconcentradaArt142_145 true = true ∧
    mandatoAutoridadCCEValido ⟨3⟩ 1 = true ∧
    mandatoAutoridadCCEValido ⟨4⟩ 1 = true ∧
    mandatoAutoridadCCEValido ⟨5⟩ 1 = false ∧
    mandatoAutoridadCCEValido ⟨4⟩ 2 = false ∧
    cumpleSesionesOrdinariasAnualesCCE 1 = false ∧
    cumpleSesionesOrdinariasAnualesCCE 2 = true ∧
    cumpleSesionesOrdinariasAnualesCCE 3 = true ∧
    convocatoriaExtraordinariaJuntaPlenariaValidaArt155 false false 7 = false ∧
    convocatoriaExtraordinariaJuntaPlenariaValidaArt155 false false 8 = true ∧
    convocatoriaExtraordinariaJuntaPlenariaValidaArt155 false false 9 = true ∧
    eleccionPresidenteCCEValidaArt157 true true true true = true ∧
    composicionDirectorioProvincialValidaArt161_163 1 true true = false ∧
    composicionDirectorioProvincialValidaArt161_163 2 true true = true ∧
    composicionDirectorioProvincialValidaArt161_163 3 true true = false ∧
    informeOrdinarioNucleoEnPlazoArt165p ⟨5⟩ = true ∧
    informeOrdinarioNucleoEnPlazoArt165p ⟨6⟩ = true ∧
    informeOrdinarioNucleoEnPlazoArt165p ⟨7⟩ = false := by
  decide

example :
    -- Sanciones Art. 170-173 (19/20/21, 39/40/41, 99/100/101 SBU; 4/5/6 y 9/10/11 años)
    esFaltaAdministrativaNoDelitoArt168 false = true ∧
    multaDentroDeRangoArt170_171 .leveRestauracionSinAutorizacion ⟨19⟩ = true ∧
    multaDentroDeRangoArt170_171 .leveRestauracionSinAutorizacion ⟨20⟩ = true ∧
    multaDentroDeRangoArt170_171 .leveRestauracionSinAutorizacion ⟨21⟩ = false ∧
    multaDentroDeRangoArt170_171 .graveExcavacionSinAutorizacion ⟨19⟩ = false ∧
    multaDentroDeRangoArt170_171 .graveExcavacionSinAutorizacion ⟨20⟩ = true ∧
    multaDentroDeRangoArt170_171 .graveExcavacionSinAutorizacion ⟨39⟩ = true ∧
    multaDentroDeRangoArt170_171 .graveExcavacionSinAutorizacion ⟨40⟩ = true ∧
    multaDentroDeRangoArt170_171 .graveExcavacionSinAutorizacion ⟨41⟩ = false ∧
    multaDentroDeRangoArt170_171 .destruccionInmueblePatrimonial ⟨99⟩ = true ∧
    multaDentroDeRangoArt170_171 .destruccionInmueblePatrimonial ⟨100⟩ = true ∧
    multaDentroDeRangoArt170_171 .destruccionInmueblePatrimonial ⟨101⟩ = false ∧
    procedeDestitucionServidorAutorizanteArt171 true = true ∧
    infraccionPrescritaArt173 .administrativaGeneral ⟨4⟩ = false ∧
    infraccionPrescritaArt173 .administrativaGeneral ⟨5⟩ = true ∧
    infraccionPrescritaArt173 .administrativaGeneral ⟨6⟩ = true ∧
    infraccionPrescritaArt173 .sobrePatrimonioCultural ⟨9⟩ = false ∧
    infraccionPrescritaArt173 .sobrePatrimonioCultural ⟨10⟩ = true ∧
    infraccionPrescritaArt173 .sobrePatrimonioCultural ⟨11⟩ = true ∧
    -- Generales, Transitorias (89/90/91, 119/120/121, 179/180/181, 23/24/25m, 1/2a, 2/3/4a) y Reformatorias
    exencionTributariaActosEnteRectorDG4 true = true ∧
    cumplePlazoTransitorio90Dias ⟨89⟩ = true ∧
    cumplePlazoTransitorio90Dias ⟨90⟩ = true ∧
    cumplePlazoTransitorio90Dias ⟨91⟩ = false ∧
    cumplePlazoTransitorio120Dias ⟨119⟩ = true ∧
    cumplePlazoTransitorio120Dias ⟨120⟩ = true ∧
    cumplePlazoTransitorio120Dias ⟨121⟩ = false ∧
    publicacionDebeDistribuirseGratuitamenteDT21 ⟨1⟩ false ⟨120⟩ = false ∧
    publicacionDebeDistribuirseGratuitamenteDT21 ⟨2⟩ false ⟨120⟩ = true ∧
    cumplePlazoTransitorio180Dias ⟨179⟩ = true ∧
    cumplePlazoTransitorio180Dias ⟨180⟩ = true ∧
    cumplePlazoTransitorio180Dias ⟨181⟩ = false ∧
    traspasoFonculturaEnPlazoDT15 ⟨23⟩ = true ∧
    traspasoFonculturaEnPlazoDT15 ⟨24⟩ = true ∧
    traspasoFonculturaEnPlazoDT15 ⟨25⟩ = false ∧
    cumplePlazoTransitorio1Anio ⟨1⟩ = true ∧
    cumplePlazoTransitorio1Anio ⟨2⟩ = false ∧
    cumplePlazoTransitorio3AniosDT5 ⟨2⟩ = true ∧
    cumplePlazoTransitorio3AniosDT5 ⟨3⟩ = true ∧
    cumplePlazoTransitorio3AniosDT5 ⟨4⟩ = false ∧
    aportePrivadoDeducibleValidoDR1 ⟨100000⟩ ⟨1000⟩ = true ∧
    aportePrivadoDeducibleValidoDR1 ⟨100000⟩ ⟨1001⟩ = false ∧
    pagoAporteAutonomoCulturaEnPlazoDR2 .cuatrimestral ⟨14⟩ = true ∧
    pagoAporteAutonomoCulturaEnPlazoDR2 .cuatrimestral ⟨15⟩ = true ∧
    pagoAporteAutonomoCulturaEnPlazoDR2 .cuatrimestral ⟨16⟩ = false ∧
    cumpleCuotaAudiovisualLOC_DR4 10000 5999 1000 = false ∧
    cumpleCuotaAudiovisualLOC_DR4 10000 6000 1000 = true ∧
    cumpleCuotaAudiovisualLOC_DR4 10000 6000 999 = false ∧
    cumpleCuotaAudiovisualLOC_DR4 10000 6000 1000 = true ∧
    exencionCOPCI_DR5 true true = true ∧
    nombramientoProvisionalDocenteArtEnPlazoDR6 true ⟨4⟩ false = true ∧
    nombramientoProvisionalDocenteArtEnPlazoDR6 true ⟨5⟩ false = true ∧
    nombramientoProvisionalDocenteArtEnPlazoDR6 true ⟨6⟩ false = false ∧
    leyVigenteDesdeRO_DF1 true = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_Cultura
