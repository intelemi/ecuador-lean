import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_RecursosHidricosUsosYAprovechamientoDel

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Recursos Hídricos, Usos y Aprovechamiento del Agua**
(R.O. 305, Segundo Suplemento, 06-08-2014; 191/191 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 191 unidades oficiales (Arts. 1–163, 3 Disposiciones Generales,
  11 Disposiciones Transitorias, 13 Disposiciones Derogatorias y Disposición Final Única).
- Modela prohibición de privatización y excepción de subprocesos máx 10 años (Arts. 6–7),
  Sistema Nacional Estratégico del Agua, Consejo Intercultural (sesiones cada 6 meses, período 2 años) y ARCA (Arts. 15–23),
  alcantarillado pluvial/sanitario sin interconexión (Art. 37), gestión comunitaria y quórum rural ≥ 60 % (Arts. 43–56),
  cantidad mínima vital gratuita (Arts. 59, 140), intangibilidad del caudal ecológico (Art. 77),
  prelación constitucional y plazos máximos de autorizaciones 20/10/10/2 años (Arts. 86–87),
  servidumbres y extinción > 1 año (Arts. 98–104), agua envasada con triple autorización (Art. 105),
  procedimiento 3+3+3 meses y aprobación de obras 60 días (Arts. 125, 132), exención de riego comunitario < 5 L/s (Art. 141),
  régimen sancionador 1–10 / 11–50 / 51–150 SBU, reincidencia 1 año y recargo de remediación ≤ 20 % (Arts. 148–163),
  y plazos transitorios (360d, 180d, 90d, 30d, 18m, 1+1 años, 2 años, 5 años, 20 % anual).
-/

namespace LeyesEc.Fase7B.NivelB.LO_RecursosHidricosUsosYAprovechamientoDel

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (191/191 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-recursos-hidricos-usos-y-aprovechamiento-del-agua"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 191
  , fechaVigenciaDesde := 20140806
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
  , "art-161", "art-162", "art-163"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera"
  , "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera"
  , "disposicion-derogatoria-cuarta", "disposicion-derogatoria-quinta", "disposicion-derogatoria-sexta"
  , "disposicion-derogatoria-septima", "disposicion-derogatoria-octava", "disposicion-derogatoria-novena"
  , "disposicion-derogatoria-decima", "disposicion-derogatoria-decima-primera"
  , "disposicion-derogatoria-decima-segunda", "disposicion-derogatoria-decima-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico hídrico
-- ============================================================================

inductive TipoGestionAgua where
  | publica
  | comunitaria
  | privadaConFinLucro
  | privadaExcepcionalSubproceso
  | economiaPopularSolidariaExcepcional
  deriving DecidableEq, Repr, BEq

inductive DestinoAguaPrelacion where
  | consumoHumano
  | riegoSoberaniaAlimentaria
  | caudalEcologico
  | actividadesProductivas
  deriving DecidableEq, Repr, BEq

inductive TipoAutorizacionHidrica where
  | consumoHumano
  | riegoSoberaniaAlimentaria
  | actividadProductiva
  | ocasionalRemanente
  deriving DecidableEq, Repr, BEq

inductive ActividadProductivaAgua where
  | riegoExportacionOAgroindustria
  | turismo
  | hidroelectricidadOHidrotermica
  | sectoresEstrategicosEIndustriales
  | balneoterapiaYEnvasado
  | otraProductiva
  deriving DecidableEq, Repr, BEq

inductive AutoridadHidrica where
  | autoridadUnicaAgua
  | arca
  | autoridadAmbientalNacional
  | autoridadNacionalSalud
  | gadMunicipal
  | gadProvincial
  | gadParroquial
  | juezCivil
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionHidrica where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive TipoMedidaSobreAutorizacion where
  | ninguna
  | suspensionTemporal
  | reversionOCancelacion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt4Principios : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Gestión sostenible, sustentable, equitativa, integrada y participativa del agua"
  , motivoAbstencion :=
      "Principios rectores abiertos de ponderación ecosistémica e intergeneracional."
  , autoridadInterprete :=
      "Autoridad Única del Agua y Consejo Intercultural y Plurinacional del Agua"
  }

def fronteraArt59CantidadVital : FormalisationBoundary :=
  { unidadId := "art-59"
  , conceptoIndeterminado :=
      "Cuantificación específica de la cantidad mínima vital de agua por persona"
  , motivoAbstencion :=
      "La Ley difiere la fijación volumétrica exacta de la cantidad mínima vital a la Autoridad Única del Agua conforme directrices nacionales e internacionales."
  , autoridadInterprete :=
      "Autoridad Única del Agua"
  }

def fronteraArt76CaudalEcologico : FormalisationBoundary :=
  { unidadId := "art-76"
  , conceptoIndeterminado :=
      "Parámetros y metodologías técnicas para determinar el caudal ecológico por cuerpo de agua"
  , motivoAbstencion :=
      "La determinación hidrológica del caudal ecológico depende de características ecosistémicas específicas y normativa técnica secundaria."
  , autoridadInterprete :=
      "Autoridad Única del Agua en coordinación con la Autoridad Ambiental Nacional"
  }

def fronteraArt126UtilidadSocial : FormalisationBoundary :=
  { unidadId := "art-126"
  , conceptoIndeterminado :=
      "Mejor utilidad social, económica o ambiental entre solicitudes concurrentes de igual prelación"
  , motivoAbstencion :=
      "Ponderación motivada cualitativa entre proyectos del mismo peldaño de prelación."
  , autoridadInterprete :=
      "Autoridad Única del Agua"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Arts. 1, 2, 4, 5, 6, 7, 8
def esBienDominioPublicoHidricoArt1 (incluidoEnCicloHidrologico : Bool) : Bool :=
  incluidoEnCicloHidrologico

def aplicaLeyRecursosHidricosArt2 (enTerritorioNacional : Bool) : Bool :=
  enTerritorioNacional

def propiedadPrivadaAguaPermitidaArt4 (esAguaDominioPublico : Bool) : Bool :=
  !esAguaDominioPublico

def autoridadRectoraAguaArt5 : AutoridadHidrica :=
  .autoridadUnicaAgua

def plazoMaximoExcepcionSubprocesosArt7 : Anios := ⟨10⟩

def participacionExcepcionalDentroDeTopeArt7 (plazoAnios : Anios) : Bool :=
  decide (plazoAnios.valor ≤ plazoMaximoExcepcionSubprocesosArt7.valor)

def participacionPermitidaArt6_7
    (gestion : TipoGestionAgua)
    (enEmergencia : Bool)
    (faltaCapacidadTecnicaOFinanciera previaAuditoria : Bool)
    (plazoAnios : Anios) : Bool :=
  match gestion with
  | .publica => true
  | .comunitaria => true
  | .privadaConFinLucro => false
  | .privadaExcepcionalSubproceso =>
    enEmergencia ||
    (faltaCapacidadTecnicaOFinanciera && previaAuditoria && participacionExcepcionalDentroDeTopeArt7 plazoAnios)
  | .economiaPopularSolidariaExcepcional =>
    enEmergencia ||
    (faltaCapacidadTecnicaOFinanciera && previaAuditoria && participacionExcepcionalDentroDeTopeArt7 plazoAnios)

def autorizacionPerpetuaPermitidaArt6 : Bool := false

def delimitacionCuencaIncluyeSubterraneaArt8 (fluyeHaciaCuencaSuperficial : Bool) : Bool :=
  fluyeHaciaCuencaSuperficial

-- Arts. 10-24 (Dominio hídrico, SNEA, Consejo Intercultural, ARCA, Registro)
def intervencionInfraestructuraEmergenciaArt11 (estadoExcepcionOEmergencia : Bool) : Bool :=
  estadoExcepcionOEmergencia

def requiereAutorizacionZonaProteccionArt13 (dentroZonaProteccionHidrica : Bool) : Bool :=
  dentroZonaProteccionHidrica

def periodoConsejoInterculturalAniosArt19 : Anios := ⟨2⟩
def maxMesesEntreSesionesConsejoArt19 : Meses := ⟨6⟩

def consejoInterculturalCumpleArt19
    (duracionMandatoAnios : Anios) (mesesDesdeUltimaSesion : Meses) (paridadGenero : Bool) : Bool :=
  decide (duracionMandatoAnios.valor ≤ periodoConsejoInterculturalAniosArt19.valor) &&
  decide (mesesDesdeUltimaSesion.valor ≤ maxMesesEntreSesionesConsejoArt19.valor) &&
  paridadGenero

def requiereInformeVinculanteARCA_Art23 (esAutorizacionUsoOAprovechamiento : Bool) : Bool :=
  esAutorizacionUsoOAprovechamiento

def requiereInscripcionRegistroAguaArt24 (tieneLocalizacionCoordenadas : Bool) : Bool :=
  tieneLocalizacionCoordenadas

-- Arts. 28-42 (Planificación, trasvases, servicios públicos, alcantarillado)
def trasvaseEntreCuencasPermitidoArt31
    (enPlanificacionHidrica noAfectaConsumoNiRiego licenciaAmbiental coordinadoGAD : Bool) : Bool :=
  enPlanificacionHidrica && noAfectaConsumoNiRiego && licenciaAmbiental && coordinadoGAD

def gestionAguaAdmisibleArt32 (g : TipoGestionAgua) : Bool :=
  match g with
  | .publica => true
  | .comunitaria => true
  | _ => false

def interconexionAlcantarilladoPluvialSanitarioPermitidaArt37 : Bool := false

def autorizacionAguasResidualesPermitidaArt38
    (obstruyeSaneamientoPublico incumpleParametros : Bool) : Bool :=
  !(obstruyeSaneamientoPublico || incumpleParametros)

def propiedadSistemaRiegoPublicoTransferibleArt41 : Bool := false

-- Arts. 43-56 (Gestión comunitaria y quórum 60 %)
def quorumMinimoJuntaRuralBpsArt46 : PuntosBase := ⟨6000⟩

def puedeConstituirseJuntaAguaPotableArt43_46
    (gadMunicipalCubreTodaJurisdiccion esLocalidadRural : Bool)
    (jefesFamiliaSuscriben totalJefesFamilia : Nat) : Bool :=
  !gadMunicipalCubreTodaJurisdiccion &&
  esLocalidadRural &&
  totalJefesFamilia > 0 &&
  decide (jefesFamiliaSuscriben * 10000 ≥ totalJefesFamilia * quorumMinimoJuntaRuralBpsArt46.valor)

def autoridadInterventoraJuntaArt51 (delegadoAParroquial : Bool) : AutoridadHidrica :=
  if delegadoAParroquial then .gadParroquial else .gadMunicipal

def practicaConsuetudinariaAplicableATerceroArt53
    (perteneceAComunidad pertinenciaReconocidaAUA consentimientoTercero limitaLibreConsumoHumano : Bool) : Bool :=
  !limitaLibreConsumoHumano &&
  (perteneceAComunidad || (pertinenciaReconocidaAUA && consentimientoTercero))

-- Arts. 57-85 (Derecho humano al agua, caudal ecológico, vertidos, no regresividad)
def tarifaAguaCrudaConsumoHumanoAplicaArt59_140 (volumenEntregadoLitros cantidadMinimaVitalLitros : Nat) : Bool :=
  decide (volumenEntregadoLitros > cantidadMinimaVitalLitros)

def libreAccesoConsumoHumanoArt60 (sinDesvioCauce sinVertidos sinAfectacionCalidadNiTerceros : Bool) : Bool :=
  sinDesvioCauce && sinVertidos && sinAfectacionCalidadNiTerceros

def almacenamientoAguaLluviaPermitidoArt63 (dentroDeVolumenReglamentario sinPerjuicioTerceros : Bool) : Bool :=
  dentroDeVolumenReglamentario && sinPerjuicioTerceros

def indemnizacionDanoHidricoPorEstadoArt66 (esInstitucionEstatal : Bool) : Bool :=
  esInstitucionEstatal -- se concreta en obras; en particulares es monetaria + recuperación ecológica

def caudalEcologicoAutorizableArt77
    (afectaCalidadOCantidad estadoExcepcionParaConsumoHumano : Bool) : Bool :=
  !afectaCalidadOCantidad || estadoExcepcionParaConsumoHumano

def areaProteccionHidricaIntegraSNAP_Art78 (informeAmbiental declaradoInteresPublico : Bool) : Bool :=
  informeAmbiental && declaradoInteresPublico

def vertidoPermitidoArt80_81 (tieneTratamientoPrevio permisoAmbientalOAutorizacionGAD : Bool) : Bool :=
  tieneTratamientoPrevio && permisoAmbientalOAutorizacionGAD

def medidaRegresivaAguaPermitidaArt85 (restringeOEmpeoraAcceso : Bool) : Bool :=
  !restringeOEmpeoraAcceso

-- Arts. 86-97 (Prelación constitucional, plazos máximos 20/10/10/2, intransferibilidad)
def rangoPrelacionArt86 (d : DestinoAguaPrelacion) : Nat :=
  match d with
  | .consumoHumano => 1
  | .riegoSoberaniaAlimentaria => 2
  | .caudalEcologico => 3
  | .actividadesProductivas => 4

def tienePrelacionSobreArt86 (a b : DestinoAguaPrelacion) : Bool :=
  decide (rangoPrelacionArt86 a < rangoPrelacionArt86 b)

def plazoConsumoHumanoAniosArt87 : Anios := ⟨20⟩
def plazoRiegoSoberaniaAniosArt87 : Anios := ⟨10⟩
def plazoProductivoAniosArt87 : Anios := ⟨10⟩
def plazoOcasionalAniosArt87 : Anios := ⟨2⟩

def plazoMaximoAutorizacionAniosArt87 (t : TipoAutorizacionHidrica) : Anios :=
  match t with
  | .consumoHumano => plazoConsumoHumanoAniosArt87
  | .riegoSoberaniaAlimentaria => plazoRiegoSoberaniaAniosArt87
  | .actividadProductiva => plazoProductivoAniosArt87
  | .ocasionalRemanente => plazoOcasionalAniosArt87

def autorizacionHidricaValidaArt87
    (t : TipoAutorizacionHidrica) (plazoOtorgado : Anios) (esRenovacion : Bool) : Bool :=
  decide (0 < plazoOtorgado.valor && plazoOtorgado.valor ≤ (plazoMaximoAutorizacionAniosArt87 t).valor) &&
  (match t with
   | .ocasionalRemanente => !esRenovacion
   | _ => true)

def eventoRecreacionalRequiereAutorizacionArt91 (esUsoConsuntivo : Bool) : Bool :=
  esUsoConsuntivo

def prioridadProductivaPorDefectoArt94 (a : ActividadProductivaAgua) : Nat :=
  match a with
  | .riegoExportacionOAgroindustria => 1
  | .turismo => 2
  | .hidroelectricidadOHidrotermica => 3
  | .sectoresEstrategicosEIndustriales => 4
  | .balneoterapiaYEnvasado => 5
  | .otraProductiva => 6

def transferenciaAutorizacionValidaArt96
    (sucesionPorMuerte mantieneDestino autorizadoPorAUA : Bool) : Bool :=
  sucesionPorMuerte && mantieneDestino && autorizadoPorAUA

def entregaProporcionalEnEscasezArt97 (volumenDisponible volumenTotalSolicitado volumenUsuario : Nat) : Nat :=
  if volumenTotalSolicitado == 0 then 0
  else (volumenDisponible * volumenUsuario) / volumenTotalSolicitado

-- Arts. 98-104 (Servidumbres y extinción > 1 año)
def aniosInactividadExtincionServidumbreArt102 : Anios := ⟨1⟩

def servidumbreHidricaExtinguidaArt102
    (faltaObrasEnPlazo : Bool)
    (aniosSinUsoInjustificado : Anios)
    (cumplidoObjeto distintoUso finPlazoTemporal : Bool) : Bool :=
  faltaObrasEnPlazo ||
  decide (aniosSinUsoInjustificado.valor > aniosInactividadExtincionServidumbreArt102.valor) ||
  cumplidoObjeto ||
  distintoUso ||
  finPlazoTemporal

def usoDomesticoPredioSirvientePermitidoArt101 (sinDesvio sinContaminacion sinAfectarTerceros : Bool) : Bool :=
  sinDesvio && sinContaminacion && sinAfectarTerceros

def competenteIndemnizacionServidumbreArt104 : AutoridadHidrica := .juezCivil

-- Arts. 105-122 (Aprovechamientos específicos y subterráneas)
def envasadoAguaSistemaPublicoPermitidoArt105
    (autorizacionAUA autorizacionSanitaria autorizacionGADMunicipal tratamientoCertificado : Bool) : Bool :=
  autorizacionAUA && autorizacionSanitaria && autorizacionGADMunicipal && tratamientoCertificado

def acuiculturaEnManglarPermitidaArt109 (cumpleRegularizacionReglamentaria : Bool) : Bool :=
  cumpleRegularizacionReglamentaria

def aprovechamientoMineroValidoArt110_112
    (autorizacionProductiva autorizacionConsumoCampamentos devuelveCaucePrevioTratamiento : Bool) : Bool :=
  autorizacionProductiva && autorizacionConsumoCampamentos && devuelveCaucePrevioTratamiento

def autorizacionSubterraneaValidaArt117_121
    (licenciaExploracion noPerjudicaAcuifero sinInterferenciaPozos notificaAlumbramiento : Bool) : Bool :=
  licenciaExploracion && noPerjudicaAcuifero && sinInterferenciaPozos && notificaAlumbramiento

-- Arts. 123-134 (Procedimiento 3+3+3 meses, 60 días obras, reversión comunitaria)
def plazoPronunciamientoMesesArt125 : Meses := ⟨3⟩

def pronunciamientoSolicitudEnPlazoArt125
    (mesesTranscurridos : Meses) (hayOposicion entregaProyectos : Bool) : Bool :=
  let tope :=
    plazoPronunciamientoMesesArt125.valor +
    (if hayOposicion then plazoPronunciamientoMesesArt125.valor else 0) +
    (if entregaProyectos then plazoPronunciamientoMesesArt125.valor else 0)
  decide (mesesTranscurridos.valor ≤ tope)

def medidaSobreRiegoComunitarioArt130
    (esSistemaComunitarioSoberaniaAlimentaria subsanadaCausa : Bool) : TipoMedidaSobreAutorizacion :=
  if esSistemaComunitarioSoberaniaAlimentaria then
    if subsanadaCausa then .ninguna else .suspensionTemporal
  else .reversionOCancelacion

def plazoAprobacionObrasDiasArt132 : Dias := ⟨60⟩

def aprobacionObrasHidraulicasEnPlazoArt132
    (cumpleDisenoYTech : Bool) (diasDesdePresentacion : Dias) : Bool :=
  cumpleDisenoYTech && decide (diasDesdePresentacion.valor ≤ plazoAprobacionObrasDiasArt132.valor)

def viaJurisdiccionalHabilitadaArt134 (agotadoTramiteAdminYMASC subsistenDivergencias : Bool) : Bool :=
  agotadoTramiteAdminYMASC && subsistenDivergencias

-- Arts. 135-147 (Tarifas y exención riego < 5 L/s)
def umbralCaudalExentoRiegoLPS_Art141 : Nat := 5

def exentoTarifaVolumetricaRiegoArt141
    (esComunitarioDerechosColectivos esPrestadorComunitario vinculadaSoberaniaAlimentaria : Bool)
    (caudalLitrosPorSegundo : Nat) : Bool :=
  esComunitarioDerechosColectivos ||
  (esPrestadorComunitario && vinculadaSoberaniaAlimentaria &&
   decide (caudalLitrosPorSegundo < umbralCaudalExentoRiegoLPS_Art141))

def competenteTarifaVertidosArt145 : AutoridadHidrica := .autoridadAmbientalNacional

def tieneCoactivaHidricaArt147 (aut : AutoridadHidrica) : Bool :=
  match aut with
  | .autoridadUnicaAgua => true
  | .autoridadAmbientalNacional => true
  | .gadMunicipal => true
  | .gadProvincial => true
  | _ => false

-- Arts. 148-163 (Sanciones, reincidencia 1 año, concurrencia, remediación +20 %, escalas SBU)
def requiereResolucionFirmeAmbientalOSaludArt149 (infraccionAmbientalOSalud : Bool) : Bool :=
  infraccionAmbientalOSalud

def periodoReincidenciaAniosArt152 : Anios := ⟨1⟩

def esReincidenteHidricoArt152 (mismaClaseInfraccion : Bool) (aniosDesdePrimera : Anios) : Bool :=
  mismaClaseInfraccion && decide (aniosDesdePrimera.valor ≤ periodoReincidenciaAniosArt152.valor)

def pesoGravedadHidrica (g : GravedadInfraccionHidrica) : Nat :=
  match g with
  | .leve => 1
  | .grave => 2
  | .muyGrave => 3

def gravedadConcurrenciaArt160 (g1 g2 : GravedadInfraccionHidrica) : GravedadInfraccionHidrica :=
  if pesoGravedadHidrica g1 ≥ pesoGravedadHidrica g2 then g1 else g2

def recargoMaximoRemediacionBpsArt161 : PuntosBase := ⟨2000⟩

def valorRepeticionRemediacionArt161
    (valorTotalAsumido : CentavosUSD) (recargoAplicadoBps : PuntosBase) : CentavosUSD :=
  let bpsEfectivo : PuntosBase := ⟨min recargoAplicadoBps.valor recargoMaximoRemediacionBpsArt161.valor⟩
  ⟨valorTotalAsumido.valor + aplicarPuntosBase valorTotalAsumido.valor bpsEfectivo⟩

def recargoRemediacionValidoArt161 (recargoAplicadoBps : PuntosBase) : Bool :=
  decide (recargoAplicadoBps.valor ≤ recargoMaximoRemediacionBpsArt161.valor)

def rangoMultaSBUHidricaArt162 (g : GravedadInfraccionHidrica) : Nat × Nat :=
  match g with
  | .leve => (1, 10)
  | .grave => (11, 50)
  | .muyGrave => (51, 150)

def multaHidricaValidaArt162 (g : GravedadInfraccionHidrica) (multa : SBU) : Bool :=
  let r := rangoMultaSBUHidricaArt162 g
  decide (r.1 ≤ multa.cantidad) && decide (multa.cantidad ≤ r.2)

def eximeResponsabilidadPorCaducidadArt163 : Bool := false

-- Disposiciones Transitorias y Final
def plazoRevisionConcesionesDT1 : Dias := ⟨360⟩
def plazoExpedientesCancelacionDT1 : Dias := ⟨180⟩

def revisionConcesionesEnPlazoDT1 (diasRevision diasExpediente : Dias) : Bool :=
  decide (diasRevision.valor ≤ plazoRevisionConcesionesDT1.valor) &&
  decide (diasExpediente.valor ≤ plazoExpedientesCancelacionDT1.valor)

def plazoMaximoSustitucionConcesionesAniosDT2 : Anios := ⟨2⟩

def sustitucionConcesionEnPlazoDT2 (aniosDesdePublicacion : Anios) (tarifasAlDia : Bool) : Bool :=
  tarifasAlDia && decide (aniosDesdePublicacion.valor ≤ plazoMaximoSustitucionConcesionesAniosDT2.valor)

def plazoSolicitudRegularizacionDT3 : Dias := ⟨90⟩

def solicitudRegularizacionEnPlazoDT3 (diasDesdeVigencia : Dias) (aniosResolucion : Anios) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoSolicitudRegularizacionDT3.valor) &&
  decide (aniosResolucion.valor ≤ plazoMaximoSustitucionConcesionesAniosDT2.valor)

def plazoInventarioSubterraneasAniosDT4 : Anios := ⟨5⟩
def avanceAnualInventarioBpsDT4 : PuntosBase := ⟨2000⟩

def inventarioHidricoAlDiaDT4 (aniosTranscurridos : Anios) (porcentajeAvanceBps : PuntosBase) : Bool :=
  decide (aniosTranscurridos.valor ≤ plazoInventarioSubterraneasAniosDT4.valor) &&
  decide (porcentajeAvanceBps.valor ≥ aniosTranscurridos.valor * avanceAnualInventarioBpsDT4.valor)

def umbralAbandonoMesesDT6 : Meses := ⟨18⟩
def plazoResolucionAbandonoDT6 : Dias := ⟨180⟩

def procedeAbandonoProcesoDT6 (mesesSinImpulso : Meses) (diasResolucion : Dias) : Bool :=
  decide (mesesSinImpulso.valor > umbralAbandonoMesesDT6.valor) &&
  decide (diasResolucion.valor ≤ plazoResolucionAbandonoDT6.valor)

def plazoNuevaSolicitudDT7 : Dias := ⟨30⟩
def plazoResolucionDT7 : Dias := ⟨180⟩

def tramiteConcesionPerpetuaEnPlazoDT7 (diasNuevaSolicitud diasResolucionAUA : Dias) : Bool :=
  decide (diasNuevaSolicitud.valor ≤ plazoNuevaSolicitudDT7.valor) &&
  decide (diasResolucionAUA.valor ≤ plazoResolucionDT7.valor)

def plazoDelimitacionAniosDT9_11 : Anios := ⟨2⟩

def cumplePlazoDelimitacionDT9_11 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ plazoDelimitacionAniosDT9_11.valor)

def leyVigenteDesdeRO_DFU (publicadaEnRO : Bool) (fechaActual fechaPub : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPub fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 191/191
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .regla_determinista, resumen := "Naturaleza de patrimonio natural estratégico inalienable, imprescriptible e inembargable del agua.", funcionesAsociadas := ["esBienDominioPublicoHidricoArt1"] }
  , { unidadId := "art-2", categoria := .regla_determinista, resumen := "Ámbito de aplicación territorial obligatorio sobre personas nacionales y extranjeras.", funcionesAsociadas := ["aplicaLeyRecursosHidricosArt2"] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Objeto declarativo de garantizar el derecho humano al agua, buen vivir y derechos de la naturaleza.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .regla_mixta, resumen := "Principios de ciclo hidrológico, prohibición de propiedad privada, derecho humano y gestión pública/comunitaria.", funcionesAsociadas := ["propiedadPrivadaAguaPermitidaArt4", "fronteraArt4Principios"] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Control exclusivo estatal del agua como sector estratégico a través de la Autoridad Única del Agua.", funcionesAsociadas := ["autoridadRectoraAguaArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Prohibición absoluta de privatización, delegación privada, mercantilización y autorizaciones perpetuas.", funcionesAsociadas := ["participacionPermitidaArt6_7", "autorizacionPerpetuaPermitidaArt6"] }
  , { unidadId := "art-7", categoria := .regla_derrotable, resumen := "Exclusividad pública/comunitaria, derrotable por emergencia o subprocesos hasta 10 años previa auditoría.", funcionesAsociadas := ["participacionPermitidaArt6_7", "plazoMaximoExcepcionSubprocesosArt7", "participacionExcepcionalDentroDeTopeArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Gestión integrada por cuenca hidrográfica incluyendo proyección de aguas subterráneas.", funcionesAsociadas := ["delimitacionCuencaIncluyeSubterraneaArt8"] }
  , { unidadId := "art-9", categoria := .estandar_abierto { unidadId := "art-9", conceptoIndeterminado := "Asignación equitativa y solidaria del presupuesto público para políticas y servicios hídricos", motivoAbstencion := "Distribución presupuestaria sin porcentaje numérico cerrado en la Ley.", autoridadInterprete := "Función Ejecutiva y Autoridad Única del Agua" }, resumen := "Asignación presupuestaria equitativa y solidaria.", funcionesAsociadas := [] }
  , { unidadId := "art-10", categoria := .definicion, resumen := "Elementos naturales y obras públicas que integran el dominio hídrico público.", funcionesAsociadas := ["esBienDominioPublicoHidricoArt1"] }
  , { unidadId := "art-11", categoria := .definicion, resumen := "Definición de obras hidráulicas e intervención estatal excepcional en emergencia o excepción.", funcionesAsociadas := ["intervencionInfraestructuraEmergenciaArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Corresponsabilidad estatal, comunitaria y de propietarios en conservación de fuentes de agua.", funcionesAsociadas := ["requiereAutorizacionZonaProteccionArt13"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Servidumbres de uso público, zonas de protección hídrica y zonas de restricción en acuíferos.", funcionesAsociadas := ["requiereAutorizacionZonaProteccionArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Regulación de actividades en áreas de protección hídrica con base en estudios de impacto ambiental.", funcionesAsociadas := ["requiereAutorizacionZonaProteccionArt13"] }
  , { unidadId := "art-15", categoria := .definicion, resumen := "Creación e integración de los seis componentes del Sistema Nacional Estratégico del Agua.", funcionesAsociadas := ["autoridadRectoraAguaArt5"] }
  , { unidadId := "art-16", categoria := .no_operativa, resumen := "Objetivos programáticos de articulación del Sistema Nacional Estratégico del Agua.", funcionesAsociadas := [] }
  , { unidadId := "art-17", categoria := .definicion, resumen := "Naturaleza jurídica, rango ministerial y desconcentración territorial de la Autoridad Única del Agua.", funcionesAsociadas := ["autoridadRectoraAguaArt5"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Veintitrés competencias de rectoría, planificación, delimitación y autorización de la Autoridad Única del Agua.", funcionesAsociadas := ["autoridadRectoraAguaArt5"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Consejo Intercultural y Plurinacional del Agua: paridad, mandato de 2 años y reunión mínima semestral (6 meses).", funcionesAsociadas := ["periodoConsejoInterculturalAniosArt19", "maxMesesEntreSesionesConsejoArt19", "consejoInterculturalCumpleArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Atribuciones de control social, política pública y resolución de controversias del Consejo Intercultural.", funcionesAsociadas := ["consejoInterculturalCumpleArt19"] }
  , { unidadId := "art-21", categoria := .definicion, resumen := "Creación, naturaleza jurídica y competencias generales de regulación y control de la ARCA.", funcionesAsociadas := ["requiereInformeVinculanteARCA_Art23"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Integración tripartita del Directorio y nombramiento del Director Ejecutivo de la ARCA.", funcionesAsociadas := ["requiereInformeVinculanteARCA_Art23"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Competencias técnicas y sancionadoras de la ARCA, incluido informe previo vinculante para autorizaciones.", funcionesAsociadas := ["requiereInformeVinculanteARCA_Art23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Registro Público del Agua administrado por la AUA e inscripción obligatoria de once categorías de actos.", funcionesAsociadas := ["requiereInscripcionRegistroAguaArt24"] }
  , { unidadId := "art-25", categoria := .definicion, resumen := "Naturaleza consultiva y conformación territorial de los Consejos de Cuenca.", funcionesAsociadas := ["delimitacionCuencaIncluyeSubterraneaArt8"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Ocho funciones de planificación, consulta y monitoreo presupuestario de los Consejos de Cuenca.", funcionesAsociadas := ["delimitacionCuencaIncluyeSubterraneaArt8"] }
  , { unidadId := "art-27", categoria := .definicion, resumen := "Organizaciones de usuarios de cuenca y acreditación mediante autorización vigente.", funcionesAsociadas := ["requiereInscripcionRegistroAguaArt24"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Carácter vinculante de la planificación hídrica nacional y por cuenca sobre GAD, comunidades y usuarios.", funcionesAsociadas := ["trasvaseEntreCuencasPermitidoArt31"] }
  , { unidadId := "art-29", categoria := .definicion, resumen := "Contenido obligatorio del Plan Nacional de Recursos Hídricos y Planes por Cuenca Hidrográfica.", funcionesAsociadas := ["trasvaseEntreCuencasPermitidoArt31"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Procedimiento participativo de formulación y aprobación de los planes hídricos.", funcionesAsociadas := ["trasvaseEntreCuencasPermitidoArt31"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Requisitos estrictos de planificación, no afectación, licencia ambiental y coordinación GAD para trasvases.", funcionesAsociadas := ["trasvaseEntreCuencasPermitidoArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Exclusividad de la gestión pública y comunitaria del agua.", funcionesAsociadas := ["gestionAguaAdmisibleArt32"] }
  , { unidadId := "art-33", categoria := .definicion, resumen := "Alcance de la gestión pública de los recursos hídricos.", funcionesAsociadas := ["gestionAguaAdmisibleArt32"] }
  , { unidadId := "art-34", categoria := .definicion, resumen := "Definición de cuenca hidrográfica y atribución de aguas subterráneas de recarga.", funcionesAsociadas := ["delimitacionCuencaIncluyeSubterraneaArt8"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Principios operativos de gestión por cuenca, ordenamiento territorial, exclusividad y calidad.", funcionesAsociadas := ["gestionAguaAdmisibleArt32"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Obligaciones institucionales del Estado en la gestión integrada por cuenca.", funcionesAsociadas := ["gestionAguaAdmisibleArt32"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Servicios públicos básicos de agua potable y saneamiento, y prohibición de interconexión pluvial-sanitaria.", funcionesAsociadas := ["interconexionAlcantarilladoPluvialSanitarioPermitidaArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Prohibición de autorizar aguas residuales cuando obstruyan saneamiento o incumplan parámetros.", funcionesAsociadas := ["autorizacionAguasResidualesPermitidaArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Régimen del servicio público de riego y drenaje y competencia territorial GAD provincial.", funcionesAsociadas := ["propiedadSistemaRiegoPublicoTransferibleArt41"] }
  , { unidadId := "art-40", categoria := .no_operativa, resumen := "Principios y objetivos programáticos del riego y drenaje.", funcionesAsociadas := [] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Intransferibilidad absoluta de infraestructura pública de riego y drenaje y corresponsabilidad.", funcionesAsociadas := ["propiedadSistemaRiegoPublicoTransferibleArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Sujeción de GADs a directrices hídricas nacionales y deber de complementariedad.", funcionesAsociadas := ["interconexionAlcantarilladoPluvialSanitarioPermitidaArt37"] }
  , { unidadId := "art-43", categoria := .regla_derrotable, resumen := "Naturaleza de juntas de agua potable y prohibición de constituirlas donde GAD municipal cubre todo el cantón.", funcionesAsociadas := ["puedeConstituirseJuntaAguaPotableArt43_46"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Deberes y atribuciones de las juntas administradoras de agua potable comunitarias.", funcionesAsociadas := ["puedeConstituirseJuntaAguaPotableArt43_46"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Exclusividad de juntas de agua potable y riego en gestión comunitaria y deber de registro.", funcionesAsociadas := ["puedeConstituirseJuntaAguaPotableArt43_46"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Constitución rural de juntas administradoras de agua potable con suscripción de al menos 60 % de jefes de familia.", funcionesAsociadas := ["quorumMinimoJuntaRuralBpsArt46", "puedeConstituirseJuntaAguaPotableArt43_46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Naturaleza sin fines de lucro y atribuciones de las juntas de riego.", funcionesAsociadas := ["propiedadSistemaRiegoPublicoTransferibleArt41"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Reconocimiento de formas colectivas tradicionales y autonomía financiera, administrativa y de gestión.", funcionesAsociadas := ["practicaConsuetudinariaAplicableATerceroArt53"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Autonomía organizativa y administración propia de tarifas por sistemas comunitarios.", funcionesAsociadas := ["practicaConsuetudinariaAplicableATerceroArt53"] }
  , { unidadId := "art-50", categoria := .no_operativa, resumen := "Deber general de fortalecimiento técnico y capacitación a prestadores públicos y comunitarios.", funcionesAsociadas := [] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Plan de mejora y eventual intervención municipal o parroquial de juntas de agua potable incumplidoras.", funcionesAsociadas := ["autoridadInterventoraJuntaArt51"] }
  , { unidadId := "art-52", categoria := .regla_derrotable, resumen := "Obligatoriedad interna y registro de prácticas consuetudinarias, sin limitar libre consumo humano.", funcionesAsociadas := ["practicaConsuetudinariaAplicableATerceroArt53"] }
  , { unidadId := "art-53", categoria := .regla_derrotable, resumen := "Oponibilidad excepcional de prácticas consuetudinarias ante terceros previa pertinencia AUA y consentimiento.", funcionesAsociadas := ["practicaConsuetudinariaAplicableATerceroArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Gestión comunitaria integrada de consumo humano y riego.", funcionesAsociadas := ["gestionAguaAdmisibleArt32"] }
  , { unidadId := "art-55", categoria := .definicion, resumen := "Calificación de sistemas comunitarios como patrimonio comunitario, cultural y etnográfico.", funcionesAsociadas := ["gestionAguaAdmisibleArt32"] }
  , { unidadId := "art-56", categoria := .no_operativa, resumen := "Promoción de iniciativas comunitarias y alianzas público-comunitarias.", funcionesAsociadas := [] }
  , { unidadId := "art-57", categoria := .definicion, resumen := "Definición y caracteres fundamentales e irrenunciables del derecho humano al agua.", funcionesAsociadas := ["libreAccesoConsumoHumanoArt60"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Exigibilidad prioritaria del derecho humano al agua y sanción a autoridades incumplidoras.", funcionesAsociadas := ["libreAccesoConsumoHumanoArt60"] }
  , { unidadId := "art-59", categoria := .regla_mixta, resumen := "Gratuidad de cantidad mínima vital de agua cruda, tarifa sobre excedente y estándar abierto de cuantificación.", funcionesAsociadas := ["tarifaAguaCrudaConsumoHumanoAplicaArt59_140", "fronteraArt59CantidadVital"] }
  , { unidadId := "art-60", categoria := .regla_derrotable, resumen := "Libre acceso y uso para consumo humano condicionado a no desvío, no vertido ni perjuicio a terceros.", funcionesAsociadas := ["libreAccesoConsumoHumanoArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Prohibición de toda discriminación y adopción de medidas de acción afirmativa en derecho al agua.", funcionesAsociadas := ["medidaRegresivaAguaPermitidaArt85"] }
  , { unidadId := "art-62", categoria := .estandar_abierto { unidadId := "art-62", conceptoIndeterminado := "Perspectiva de género e igualdad material en políticas hídricas y participación", motivoAbstencion := "Mandato programático de enfoque de género sin parámetros numéricos fijos.", autoridadInterprete := "Autoridad Única del Agua y GADs" }, resumen := "Incorporación de perspectiva de género en gestión y acceso al agua.", funcionesAsociadas := [] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Almacenamiento libre de agua lluvia para uso doméstico y soberanía alimentaria dentro de volumen reglamentario.", funcionesAsociadas := ["almacenamientoAguaLluviaPermitidoArt63"] }
  , { unidadId := "art-64", categoria := .definicion, resumen := "Derechos de la naturaleza respecto a fuentes, caudal ecológico, ciclo hidrológico y restauración.", funcionesAsociadas := ["caudalEcologicoAutorizableArt77"] }
  , { unidadId := "art-65", categoria := .no_operativa, resumen := "Remisión reglamentaria de gestión ecosistémica sustentable.", funcionesAsociadas := [] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Independencia de restauración frente a indemnización e inversión obligatoria en recuperación (obras si es Estado).", funcionesAsociadas := ["indemnizacionDanoHidricoPorEstadoArt66"] }
  , { unidadId := "art-67", categoria := .definicion, resumen := "Distinción entre usuarios (con autorización) y consumidores y su igualdad de derechos.", funcionesAsociadas := ["requiereInscripcionRegistroAguaArt24"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Consulta previa obligatoria en consejos de cuenca y contribución proporcional económica o en trabajo comunitario.", funcionesAsociadas := ["consejoInterculturalCumpleArt19"] }
  , { unidadId := "art-69", categoria := .no_operativa, resumen := "Deber de fortalecimiento organizativo y educación hídrica a usuarios y consumidores.", funcionesAsociadas := [] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Sujeción de autorizaciones de agua a veeduría ciudadana conforme LOPCCS.", funcionesAsociadas := ["requiereInscripcionRegistroAguaArt24"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Catálogo de nueve derechos colectivos sobre el agua de comunas, comunidades, pueblos y nacionalidades.", funcionesAsociadas := ["practicaConsuetudinariaAplicableATerceroArt53"] }
  , { unidadId := "art-72", categoria := .regla_derrotable, resumen := "Articulación de políticas en territorios colectivos sin menoscabo de atribuciones estatales.", funcionesAsociadas := ["practicaConsuetudinariaAplicableATerceroArt53"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Participación de pueblos y nacionalidades en planificación integral y consejos de cuenca.", funcionesAsociadas := ["consejoInterculturalCumpleArt19"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Garantía de formas tradicionales de gestión, reparto interno y distribución de caudales autorizados.", funcionesAsociadas := ["practicaConsuetudinariaAplicableATerceroArt53"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Competencia subsidiaria de la AUA en controversias entre comunidades y terceros no resueltas por acuerdo.", funcionesAsociadas := ["practicaConsuetudinariaAplicableATerceroArt53"] }
  , { unidadId := "art-76", categoria := .regla_mixta, resumen := "Definición de caudal ecológico y exigencia obligatoria en toda resolución de autorización.", funcionesAsociadas := ["caudalEcologicoAutorizableArt77", "fronteraArt76CaudalEcologico"] }
  , { unidadId := "art-77", categoria := .regla_derrotable, resumen := "Intangibilidad del caudal ecológico y prohibición de uso productivo salvo inocuidad o consumo humano en estado de excepción.", funcionesAsociadas := ["caudalEcologicoAutorizableArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Definición, delimitación e integración de áreas de protección hídrica al Sistema Nacional de Áreas Protegidas.", funcionesAsociadas := ["areaProteccionHidricaIntegraSNAP_Art78"] }
  , { unidadId := "art-79", categoria := .no_operativa, resumen := "Objetivos de coordinación interinstitucional contra la contaminación del agua.", funcionesAsociadas := [] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Prohibición de vertidos directos o indirectos sin tratamiento y responsabilidad municipal de aguas servidas.", funcionesAsociadas := ["vertidoPermitidoArt80_81"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Autorización de descargas incluida en permisos ambientales y autorización administrativa GAD.", funcionesAsociadas := ["vertidoPermitidoArt80_81"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Derecho ciudadano y comunitario a veedurías sobre calidad del agua y control de contaminación.", funcionesAsociadas := ["vertidoPermitidoArt80_81"] }
  , { unidadId := "art-83", categoria := .no_operativa, resumen := "Directrices de políticas públicas estatales de conservación, riego y cambio climático.", funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .no_operativa, resumen := "Obligaciones generales de corresponsabilidad en conservación, eficiencia e investigación hídrica.", funcionesAsociadas := [] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Prohibición constitucional de regresividad en políticas o medidas sobre el derecho humano al agua.", funcionesAsociadas := ["medidaRegresivaAguaPermitidaArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Orden constitucional de prelación: consumo humano, riego soberanía alimentaria, caudal ecológico y actividades productivas.", funcionesAsociadas := ["rangoPrelacionArt86", "tienePrelacionSobreArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Clasificación y plazos máximos de autorizaciones: 20 años consumo humano, 10 riego, 10 productivo, 2 ocasional no renovable.", funcionesAsociadas := ["plazoConsumoHumanoAniosArt87", "plazoRiegoSoberaniaAniosArt87", "plazoProductivoAniosArt87", "plazoOcasionalAniosArt87", "plazoMaximoAutorizacionAniosArt87", "autorizacionHidricaValidaArt87"] }
  , { unidadId := "art-88", categoria := .definicion, resumen := "Definición legal de uso del agua para necesidades indispensables y soberanía alimentaria.", funcionesAsociadas := ["tienePrelacionSobreArt86"] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Exclusividad de captación, tratamiento, conducción y utilización conferida por la autorización de uso.", funcionesAsociadas := ["autorizacionHidricaValidaArt87"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Cinco condiciones previas obligatorias para otorgar autorizaciones de uso del agua.", funcionesAsociadas := ["tienePrelacionSobreArt86", "autorizacionHidricaValidaArt87"] }
  , { unidadId := "art-91", categoria := .regla_derrotable, resumen := "Exención de autorización previa para eventos recreacionales y competencias acuáticas no consuntivas.", funcionesAsociadas := ["eventoRecreacionalRequiereAutorizacionArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Protección e Inventario Nacional participativo de lugares sagrados y rituales del agua.", funcionesAsociadas := ["practicaConsuetudinariaAplicableATerceroArt53"] }
  , { unidadId := "art-93", categoria := .definicion, resumen := "Definición de aprovechamiento productivo del agua y obligación de instalar medidores de flujo.", funcionesAsociadas := ["autorizacionHidricaValidaArt87"] }
  , { unidadId := "art-94", categoria := .regla_derrotable, resumen := "Orden de prioridad entre seis categorías de aprovechamiento productivo, modificable motivadamente por cuenca.", funcionesAsociadas := ["prioridadProductivaPorDefectoArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Cinco condiciones subordinantes para el otorgamiento de autorizaciones de aprovechamiento productivo.", funcionesAsociadas := ["prioridadProductivaPorDefectoArt94"] }
  , { unidadId := "art-96", categoria := .regla_derrotable, resumen := "Intransferibilidad de autorizaciones de agua, con única excepción de sucesión por causa de muerte.", funcionesAsociadas := ["transferenciaAutorizacionValidaArt96"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Entrega proporcional al volumen disponible en casos de escasez respetando la prelación legal.", funcionesAsociadas := ["entregaProporcionalEnEscasezArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Servidumbres naturales y forzosas de acueducto, indemnización, preferencia estatal y subsistencia tras fraccionamiento.", funcionesAsociadas := ["servidumbreHidricaExtinguidaArt102"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Derecho del propietario del predio a remediación de filtraciones o derrames.", funcionesAsociadas := ["servidumbreHidricaExtinguidaArt102"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Prohibiciones de construcción, pastoreo y forestación en franjas laterales y zonas de protección de acueductos.", funcionesAsociadas := ["usoDomesticoPredioSirvientePermitidoArt101"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Uso doméstico limitado permitido al titular del predio sirviente sin desvío, contaminación ni perjuicio.", funcionesAsociadas := ["usoDomesticoPredioSirvientePermitidoArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Cinco causales de extinción de servidumbres, incluida falta injustificada de uso por más de 1 año.", funcionesAsociadas := ["aniosInactividadExtincionServidumbreArt102", "servidumbreHidricaExtinguidaArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Reversión de bienes al dominio exclusivo del predio sirviente tras extinción de servidumbre.", funcionesAsociadas := ["servidumbreHidricaExtinguidaArt102"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Competencia del juez de lo civil para tramitar indemnizaciones por constitución de servidumbres.", funcionesAsociadas := ["competenteIndemnizacionServidumbreArt104"] }
  , { unidadId := "art-105", categoria := .regla_derrotable, resumen := "Régimen de agua envasada, preferencia comunitaria y prohibición de envasar agua de red salvo triple autorización.", funcionesAsociadas := ["envasadoAguaSistemaPublicoPermitidoArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Preferencia para proyectos nacionales de generación hidroeléctrica dentro del orden de prelación.", funcionesAsociadas := ["prioridadProductivaPorDefectoArt94"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "Autorizaciones industriales, extracción comercial de sal marina y obligación de tratamiento previo a descarga.", funcionesAsociadas := ["vertidoPermitidoArt80_81"] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Informes AUA y pago de tarifas en acuicultura no perteneciente a soberanía alimentaria.", funcionesAsociadas := ["autorizacionHidricaValidaArt87"] }
  , { unidadId := "art-109", categoria := .regla_derrotable, resumen := "Prohibición de aprovechamiento productivo en manglares salvo regularización reglamentaria acuícola.", funcionesAsociadas := ["acuiculturaEnManglarPermitidaArt109"] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Autorización productiva y de consumo en campamentos en minería con estricta sujeción a prelación constitucional.", funcionesAsociadas := ["aprovechamientoMineroValidoArt110_112"] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "Monitoreo coordinado AUA y Autoridad Ambiental sobre licencias ambientales mineras.", funcionesAsociadas := ["aprovechamientoMineroValidoArt110_112"] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Obligación minera de devolver el agua tratada al cauce sin afectar acuíferos ni fuentes humanas o de riego.", funcionesAsociadas := ["aprovechamientoMineroValidoArt110_112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "Autorización productiva y de consumo en campamentos para actividades hidrocarburíferas.", funcionesAsociadas := ["aprovechamientoMineroValidoArt110_112"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Permiso ambiental previo obligatorio para disposición por inyección protegiendo acuíferos y fuentes.", funcionesAsociadas := ["vertidoPermitidoArt80_81"] }
  , { unidadId := "art-115", categoria := .regla_determinista, resumen := "Autorización productiva de agua en actividades turísticas recreacionales permanentes.", funcionesAsociadas := ["prioridadProductivaPorDefectoArt94"] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "Aprovechamiento de aguas termales con derecho preferente comunitario/EPS y control ambiental de vertidos.", funcionesAsociadas := ["vertidoPermitidoArt80_81"] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "Licencia de exploración y condiciones de no afectación ni interferencia para aguas subterráneas.", funcionesAsociadas := ["autorizacionSubterraneaValidaArt117_121"] }
  , { unidadId := "art-118", categoria := .regla_determinista, resumen := "Corresponsabilidad estatal, comunitaria y de usuarios en protección de aguas subterráneas.", funcionesAsociadas := ["autorizacionSubterraneaValidaArt117_121"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Licencias subterráneas en predios de terceros para consumo humano/riego y reposición de acuífero.", funcionesAsociadas := ["autorizacionSubterraneaValidaArt117_121"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Facultad de inspección y modificación obligatoria de sistemas de alumbramiento subterráneo.", funcionesAsociadas := ["autorizacionSubterraneaValidaArt117_121"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Notificación inmediata y entrega de datos por alumbramiento fortuito de aguas subterráneas.", funcionesAsociadas := ["autorizacionSubterraneaValidaArt117_121"] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "Otorgamiento de autorizaciones productivas subterráneas basado en estudios técnicos.", funcionesAsociadas := ["autorizacionSubterraneaValidaArt117_121"] }
  , { unidadId := "art-123", categoria := .regla_determinista, resumen := "Competencia desconcentrada de primera instancia de la AUA en peticiones, registro y mediación.", funcionesAsociadas := ["autoridadRectoraAguaArt5"] }
  , { unidadId := "art-124", categoria := .no_operativa, resumen := "Remisión supletoria histórica al Estatuto del Régimen Jurídico Administrativo de la Función Ejecutiva.", funcionesAsociadas := [] }
  , { unidadId := "art-125", categoria := .regla_determinista, resumen := "Trámite de solicitudes y plazos de 3 meses base + 3 por oposición + 3 desde entrega de proyectos.", funcionesAsociadas := ["plazoPronunciamientoMesesArt125", "pronunciamientoSolicitudEnPlazoArt125"] }
  , { unidadId := "art-126", categoria := .regla_mixta, resumen := "Principios de publicidad y competencia en solicitudes, decisión por prelación y estándar de utilidad social.", funcionesAsociadas := ["tienePrelacionSobreArt86", "fronteraArt126UtilidadSocial"] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Requisitos de renovación y modificación de caudal autorizado sujeto a disponibilidad y prelación.", funcionesAsociadas := ["autorizacionHidricaValidaArt87"] }
  , { unidadId := "art-128", categoria := .regla_determinista, resumen := "Causales de suspensión y reversión de oficio de autorizaciones por la AUA previa audiencia.", funcionesAsociadas := ["medidaSobreRiegoComunitarioArt130"] }
  , { unidadId := "art-129", categoria := .regla_determinista, resumen := "Definición de acaparamiento, determinación técnica y cancelación con reasignación.", funcionesAsociadas := ["medidaSobreRiegoComunitarioArt130"] }
  , { unidadId := "art-130", categoria := .regla_derrotable, resumen := "Reasignación equitativa de caudales revertidos y prohibición de revertir riego comunitario (solo suspensión temporal).", funcionesAsociadas := ["medidaSobreRiegoComunitarioArt130"] }
  , { unidadId := "art-131", categoria := .regla_determinista, resumen := "Control de autorizaciones a cargo de la Agencia de Regulación y Control del Agua.", funcionesAsociadas := ["requiereInformeVinculanteARCA_Art23"] }
  , { unidadId := "art-132", categoria := .regla_determinista, resumen := "Deber de construir obras de medición/control, aprobación en 60 días y notificación por no uso.", funcionesAsociadas := ["plazoAprobacionObrasDiasArt132", "aprobacionObrasHidraulicasEnPlazoArt132"] }
  , { unidadId := "art-133", categoria := .regla_determinista, resumen := "Tramitación administrativa especializada de resolución alternativa de conflictos entre titulares.", funcionesAsociadas := ["viaJurisdiccionalHabilitadaArt134"] }
  , { unidadId := "art-134", categoria := .regla_determinista, resumen := "Mediación/arbitraje, inscripción de acuerdos y laudos en registro público y acceso residual a vía judicial.", funcionesAsociadas := ["viaJurisdiccionalHabilitadaArt134"] }
  , { unidadId := "art-135", categoria := .definicion, resumen := "Definición de tarifa hídrica y competencias regulatorias de AUA/ARCA y prestadores.", funcionesAsociadas := ["exentoTarifaVolumetricaRiegoArt141"] }
  , { unidadId := "art-136", categoria := .estandar_abierto { unidadId := "art-136", conceptoIndeterminado := "Principios de solidaridad, equidad, sostenibilidad y periodicidad tarifaria", motivoAbstencion := "Principios tarifarios abiertos desarrollados mediante estudios técnicos y actuariales.", autoridadInterprete := "Autoridad Única del Agua y ARCA" }, resumen := "Principios rectores de fijación tarifaria.", funcionesAsociadas := [] }
  , { unidadId := "art-137", categoria := .regla_determinista, resumen := "Componente obligatorio en tarifas de AUA y GAD para conservación del dominio hídrico público.", funcionesAsociadas := ["requiereAutorizacionZonaProteccionArt13"] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Criterios de diferenciación volumétrica, revisión periódica y mantenimiento multipropósito en agua cruda.", funcionesAsociadas := ["tarifaAguaCrudaConsumoHumanoAplicaArt59_140"] }
  , { unidadId := "art-139", categoria := .regla_determinista, resumen := "Criterios de costos y diferenciación socioeconómica y por discapacidad en tarifas de servicios públicos.", funcionesAsociadas := ["interconexionAlcantarilladoPluvialSanitarioPermitidaArt37"] }
  , { unidadId := "art-140", categoria := .regla_determinista, resumen := "Exención tarifaria total para cantidad mínima vital de agua cruda potable y cobro sobre el excedente.", funcionesAsociadas := ["tarifaAguaCrudaConsumoHumanoAplicaArt59_140"] }
  , { unidadId := "art-141", categoria := .regla_derrotable, resumen := "Tarifa volumétrica de riego y exención para sistemas comunitarios colectivos y caudales < 5 L/s.", funcionesAsociadas := ["umbralCaudalExentoRiegoLPS_Art141", "exentoTarifaVolumetricaRiegoArt141"] }
  , { unidadId := "art-142", categoria := .estandar_abierto { unidadId := "art-142", conceptoIndeterminado := "Ponderación de volumen, eficiencia, conservación y generación de empleo en tarifas productivas", motivoAbstencion := "La fórmula ponderada exacta de tarifa productiva se remite al Reglamento y estudios técnicos.", autoridadInterprete := "Autoridad Única del Agua y ARCA" }, resumen := "Criterios de tarifas por aprovechamiento productivo.", funcionesAsociadas := [] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Fijación de tarifa hidroeléctrica e hidrotérmica por AUA sobre regulaciones ARCA.", funcionesAsociadas := ["requiereInformeVinculanteARCA_Art23"] }
  , { unidadId := "art-144", categoria := .regla_determinista, resumen := "Tarifa diferenciada para economía popular y solidaria según capacidad y productividad.", funcionesAsociadas := ["requiereInformeVinculanteARCA_Art23"] }
  , { unidadId := "art-145", categoria := .regla_determinista, resumen := "Tarifa anual por autorización de vertidos fijada, controlada y recaudada por Autoridad Ambiental Nacional.", funcionesAsociadas := ["competenteTarifaVertidosArt145"] }
  , { unidadId := "art-146", categoria := .regla_determinista, resumen := "Inversión directa en infraestructura productiva y eventual concurrencia estatal según PND.", funcionesAsociadas := ["propiedadSistemaRiegoPublicoTransferibleArt41"] }
  , { unidadId := "art-147", categoria := .regla_determinista, resumen := "Jurisdicción coactiva de AUA, Autoridad Ambiental y prestadores públicos para cobro tarifario.", funcionesAsociadas := ["tieneCoactivaHidricaArt147"] }
  , { unidadId := "art-148", categoria := .no_operativa, resumen := "Norma de remisión capitular sobre procedimiento administrativo sancionador.", funcionesAsociadas := [] }
  , { unidadId := "art-149", categoria := .regla_determinista, resumen := "Competencia sancionadora AUA/ARCA y prejudicialidad de resolución firme Ambiental/Salud.", funcionesAsociadas := ["requiereResolucionFirmeAmbientalOSaludArt149"] }
  , { unidadId := "art-150", categoria := .definicion, resumen := "Clasificación tripartita de infracciones administrativas en leves, graves y muy graves.", funcionesAsociadas := ["multaHidricaValidaArt162"] }
  , { unidadId := "art-151", categoria := .definicion, resumen := "Tipificación de 2 infracciones leves, 3 graves y 13 muy graves en materia de recursos hídricos.", funcionesAsociadas := ["rangoMultaSBUHidricaArt162", "multaHidricaValidaArt162"] }
  , { unidadId := "art-152", categoria := .regla_determinista, resumen := "Reincidencia agravante por reiteración de la misma clase dentro de 1 año desde la primera infracción.", funcionesAsociadas := ["periodoReincidenciaAniosArt152", "esReincidenteHidricoArt152"] }
  , { unidadId := "art-153", categoria := .regla_determinista, resumen := "Inicio del procedimiento sancionatorio por denuncia pública o de oficio por la AUA.", funcionesAsociadas := ["requiereResolucionFirmeAmbientalOSaludArt149"] }
  , { unidadId := "art-154", categoria := .regla_determinista, resumen := "Garantías de debido proceso, citación, prueba y resolución motivada.", funcionesAsociadas := ["requiereResolucionFirmeAmbientalOSaludArt149"] }
  , { unidadId := "art-155", categoria := .regla_determinista, resumen := "Facultad de adoptar medidas preventivas en el procedimiento sancionador.", funcionesAsociadas := ["gravedadConcurrenciaArt160"] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Responsabilidad sancionatoria del funcionario por inatención oportuna de denuncias.", funcionesAsociadas := ["requiereResolucionFirmeAmbientalOSaludArt149"] }
  , { unidadId := "art-157", categoria := .regla_determinista, resumen := "Resolución motivada, recursos administrativos ERJAFE e inscripción obligatoria en Registro del Agua.", funcionesAsociadas := ["requiereInscripcionRegistroAguaArt24"] }
  , { unidadId := "art-158", categoria := .definicion, resumen := "Formas de terminación del procedimiento sancionatorio: resolución, desistimiento y abandono.", funcionesAsociadas := ["procedeAbandonoProcesoDT6"] }
  , { unidadId := "art-159", categoria := .regla_determinista, resumen := "Obligación de la AUA de accionar civilmente por daños y denunciar ante Fiscalía.", funcionesAsociadas := ["competenteIndemnizacionServidumbreArt104"] }
  , { unidadId := "art-160", categoria := .regla_determinista, resumen := "Catálogo de sanciones, medida cautelar de suspensión y absorción por la infracción más grave en concurrencia.", funcionesAsociadas := ["pesoGravedadHidrica", "gravedadConcurrenciaArt160"] }
  , { unidadId := "art-161", categoria := .regla_determinista, resumen := "Remediación obligatoria y repetición subsidiaria por AUA con recargo de hasta el 20 %.", funcionesAsociadas := ["recargoMaximoRemediacionBpsArt161", "valorRepeticionRemediacionArt161", "recargoRemediacionValidoArt161"] }
  , { unidadId := "art-162", categoria := .regla_determinista, resumen := "Escala de multas: 1–10 SBU leves, 11–50 SBU graves y 51–150 SBU muy graves.", funcionesAsociadas := ["rangoMultaSBUHidricaArt162", "multaHidricaValidaArt162"] }
  , { unidadId := "art-163", categoria := .regla_determinista, resumen := "Subsistencia de responsabilidad por afectación pese a inactividad o caducidad de la autorización.", funcionesAsociadas := ["eximeResponsabilidadPorCaducidadArt163"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Competencia de GAD provinciales en riego y drenaje agrícola bajo parámetros AUA.", funcionesAsociadas := ["propiedadSistemaRiegoPublicoTransferibleArt41"] }
  , { unidadId := "disposicion-general-segunda", categoria := .no_operativa, resumen := "Mandato a la AUA para expedir parámetros técnicos de infracciones, sanciones y multas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Asignación presupuestaria anual en todos los niveles de gobierno para restauración de cuencas y sistemas comunitarios.", funcionesAsociadas := ["gestionAguaAdmisibleArt32"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Revisión de concesiones por acaparamiento en 360 días y expedientes de cancelación/caducidad en 180 días adicionales.", funcionesAsociadas := ["plazoRevisionConcesionesDT1", "plazoExpedientesCancelacionDT1", "revisionConcesionesEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Sustitución de concesiones previas por autorizaciones en 1 año prorrogable por 1 más previo pago de tarifas.", funcionesAsociadas := ["plazoMaximoSustitucionConcesionesAniosDT2", "sustitucionConcesionEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Regularización excepcional de usos informales en 1+1 años previa solicitud dentro de 90 días.", funcionesAsociadas := ["plazoSolicitudRegularizacionDT3", "solicitudRegularizacionEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Inventario nacional de aguas superficiales en 2 años y subterráneas en 5 años con avance de 20 % anual.", funcionesAsociadas := ["plazoInventarioSubterraneasAniosDT4", "avanceAnualInventarioBpsDT4", "inventarioHidricoAlDiaDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .no_operativa, resumen := "Mandato programático a GADs para cobertura total de agua potable y saneamiento según PND.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Resolución en 180 días y declaratoria de abandono de procesos sin impulso por más de 18 meses.", funcionesAsociadas := ["umbralAbandonoMesesDT6", "plazoResolucionAbandonoDT6", "procedeAbandonoProcesoDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Cancelación de concesiones perpetuas/vida útil, nueva solicitud en 30 días y resolución en 180 días.", funcionesAsociadas := ["plazoNuevaSolicitudDT7", "plazoResolucionDT7", "tramiteConcesionPerpetuaEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Cancelación en 180 días de concesiones de aguas termales en tierras comunitarias sin título o acuerdo.", funcionesAsociadas := ["plazoExpedientesCancelacionDT1", "revisionConcesionesEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Delimitación de zonas de protección y restricción para consumo humano y riego en 2 años.", funcionesAsociadas := ["plazoDelimitacionAniosDT9_11", "cumplePlazoDelimitacionDT9_11"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Identificación y delimitación mediante resolución de tierras con fuentes y zonas de recarga en 2 años.", funcionesAsociadas := ["plazoDelimitacionAniosDT9_11", "cumplePlazoDelimitacionDT9_11"] }
  , { unidadId := "disposicion-transitoria-decima-primera", categoria := .regla_determinista, resumen := "Inventario evaluativo de juntas de agua potable y riego en hasta 2 años.", funcionesAsociadas := ["plazoDelimitacionAniosDT9_11", "cumplePlazoDelimitacionDT9_11"] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa, resumen := "Derogatoria del Decreto de Creación del CREA (1958).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa, resumen := "Derogatoria de la Ley de Creación del IEOS (1965).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-tercera", categoria := .no_operativa, resumen := "Derogatoria de la Ley de Creación de CEDEGE (1965).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-cuarta", categoria := .no_operativa, resumen := "Derogatoria de la Ley de Creación del INERHI (1966).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-quinta", categoria := .no_operativa, resumen := "Derogatoria de la Ley de Juntas Administradoras de Agua Potable y Alcantarillado (1979).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-sexta", categoria := .no_operativa, resumen := "Derogatoria de la Ley de Creación de CEDEM (2002).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-septima", categoria := .no_operativa, resumen := "Derogatoria de la Ley de Desarrollo Hídrico de Manabí (2002).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-octava", categoria := .no_operativa, resumen := "Derogatoria del TULS de CEDEGE (2003).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-novena", categoria := .no_operativa, resumen := "Derogatoria de la Codificación de la Ley de Aguas (2004) y su Reglamento.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-decima", categoria := .no_operativa, resumen := "Derogatoria de la Ley del Consejo de Gestión de Aguas de la Cuenca del Paute (2005).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-decima-primera", categoria := .no_operativa, resumen := "Derogatoria de la Ley Reformatoria a la Ley 075 de EAPAM Manta (1994).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-decima-segunda", categoria := .no_operativa, resumen := "Derogatoria de la Ley de Creación de EMAPA Regional La Estancilla (2000).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-decima-tercera", categoria := .no_operativa, resumen := "Derogatoria del Título XIII Libro II del TULSMA y cláusula derogatoria general.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista, resumen := "Entrada en vigencia de la Ley desde su promulgación en el Registro Oficial.", funcionesAsociadas := ["leyVigenteDesdeRO_DFU"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_privatizacion_agua_siempre_prohibida_art6 :
    ∀ (emerg falta aud : Bool) (p : Anios),
      participacionPermitidaArt6_7 .privadaConFinLucro emerg falta aud p = false ∧
      autorizacionPerpetuaPermitidaArt6 = false := by
  intro emerg falta aud p
  exact ⟨rfl, rfl⟩

theorem thm_prelacion_consumo_humano_estricta_art86 :
    ∀ (d : DestinoAguaPrelacion),
      d ≠ .consumoHumano →
      tienePrelacionSobreArt86 .consumoHumano d = true := by
  intro d hd
  cases d <;> simp only [tienePrelacionSobreArt86, rangoPrelacionArt86] at hd ⊢ <;> first | exact False.elim (hd rfl) | decide

/-- Tensión normativa formalizada (Art. 77 vs Art. 86):
    el riego de soberanía alimentaria tiene prelación 2 sobre el caudal ecológico (prelación 3) en Art. 86,
    pero el Art. 77 prohíbe autorizar uso del caudal ecológico que afecte cantidad/calidad salvo consumo humano en excepción. -/
theorem thm_tension_riego_art86_vs_caudal_ecologico_art77 :
    tienePrelacionSobreArt86 .riegoSoberaniaAlimentaria .caudalEcologico = true ∧
    caudalEcologicoAutorizableArt77 true false = false := by
  decide

theorem thm_plazo_ocasional_no_renovable_y_acotado_art87 :
    ∀ (p : Anios) (ren : Bool),
      autorizacionHidricaValidaArt87 .ocasionalRemanente p ren = true →
      p.valor ≤ 2 ∧ ren = false := by
  intro p ren h
  unfold autorizacionHidricaValidaArt87 plazoMaximoAutorizacionAniosArt87 plazoOcasionalAniosArt87 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at h
  exact ⟨h.1.2, h.2⟩

theorem thm_riego_comunitario_nunca_revertido_art130 :
    ∀ (subsanada : Bool),
      medidaSobreRiegoComunitarioArt130 true subsanada ≠ .reversionOCancelacion := by
  intro subsanada
  cases subsanada <;> decide

theorem thm_concurrencia_sancionadora_conmutativa_e_idempotente_art160 :
    ∀ (g1 g2 : GravedadInfraccionHidrica),
      gravedadConcurrenciaArt160 g1 g2 = gravedadConcurrenciaArt160 g2 g1 ∧
      gravedadConcurrenciaArt160 g1 g1 = g1 := by
  intro g1 g2
  cases g1 <;> cases g2 <;> decide

theorem thm_remediacion_art161_acotada_al_120_por_ciento :
    ∀ (v : CentavosUSD) (bps : PuntosBase),
      v.valor ≤ (valorRepeticionRemediacionArt161 v bps).valor ∧
      (valorRepeticionRemediacionArt161 v bps).valor ≤ v.valor + (v.valor * 2000) / 10000 := by
  intro v bps
  unfold valorRepeticionRemediacionArt161 recargoMaximoRemediacionBpsArt161 aplicarPuntosBase
  dsimp
  have hmin : min bps.valor 2000 ≤ 2000 := Nat.min_le_right _ _
  have hdiv : (v.valor * min bps.valor 2000) / 10000 ≤ (v.valor * 2000) / 10000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left v.valor hmin)
  omega

theorem thm_escalas_sbu_art162_disjuntas_y_particion_continua :
    ∀ (m : SBU),
      (multaHidricaValidaArt162 .leve m = true → multaHidricaValidaArt162 .grave m = false) ∧
      (multaHidricaValidaArt162 .grave m = true → multaHidricaValidaArt162 .muyGrave m = false) ∧
      (1 ≤ m.cantidad ∧ m.cantidad ≤ 150 →
        multaHidricaValidaArt162 .leve m = true ∨
        multaHidricaValidaArt162 .grave m = true ∨
        multaHidricaValidaArt162 .muyGrave m = true) := by
  intro m
  unfold multaHidricaValidaArt162 rangoMultaSBUHidricaArt162
  simp
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Arts. 1-56 (excepción 9/10/11 años; Consejo 1/2/3 años, 5/6/7 meses; junta rural 59/60/61 %)
    esBienDominioPublicoHidricoArt1 true = true ∧
    aplicaLeyRecursosHidricosArt2 true = true ∧
    propiedadPrivadaAguaPermitidaArt4 true = false ∧
    autoridadRectoraAguaArt5 = .autoridadUnicaAgua ∧
    participacionPermitidaArt6_7 .privadaExcepcionalSubproceso false true true ⟨9⟩ = true ∧
    participacionPermitidaArt6_7 .privadaExcepcionalSubproceso false true true ⟨10⟩ = true ∧
    participacionPermitidaArt6_7 .privadaExcepcionalSubproceso false true true ⟨11⟩ = false ∧
    participacionExcepcionalDentroDeTopeArt7 ⟨9⟩ = true ∧
    participacionExcepcionalDentroDeTopeArt7 ⟨10⟩ = true ∧
    participacionExcepcionalDentroDeTopeArt7 ⟨11⟩ = false ∧
    delimitacionCuencaIncluyeSubterraneaArt8 true = true ∧
    intervencionInfraestructuraEmergenciaArt11 true = true ∧
    requiereAutorizacionZonaProteccionArt13 true = true ∧
    consejoInterculturalCumpleArt19 ⟨1⟩ ⟨6⟩ true = true ∧
    consejoInterculturalCumpleArt19 ⟨2⟩ ⟨6⟩ true = true ∧
    consejoInterculturalCumpleArt19 ⟨3⟩ ⟨6⟩ true = false ∧
    consejoInterculturalCumpleArt19 ⟨2⟩ ⟨5⟩ true = true ∧
    consejoInterculturalCumpleArt19 ⟨2⟩ ⟨7⟩ true = false ∧
    requiereInformeVinculanteARCA_Art23 true = true ∧
    requiereInscripcionRegistroAguaArt24 true = true ∧
    trasvaseEntreCuencasPermitidoArt31 true true true true = true ∧
    gestionAguaAdmisibleArt32 .comunitaria = true ∧
    interconexionAlcantarilladoPluvialSanitarioPermitidaArt37 = false ∧
    autorizacionAguasResidualesPermitidaArt38 false false = true ∧
    propiedadSistemaRiegoPublicoTransferibleArt41 = false ∧
    puedeConstituirseJuntaAguaPotableArt43_46 false true 5999 10000 = false ∧
    puedeConstituirseJuntaAguaPotableArt43_46 false true 6000 10000 = true ∧
    puedeConstituirseJuntaAguaPotableArt43_46 false true 6001 10000 = true ∧
    autoridadInterventoraJuntaArt51 true = .gadParroquial ∧
    practicaConsuetudinariaAplicableATerceroArt53 false true true false = true := by
  decide

example :
    -- Arts. 57-105 (plazos 19/20/21, 9/10/11, 1/2/3 años; servidumbre 0/1/2 años)
    tarifaAguaCrudaConsumoHumanoAplicaArt59_140 101 100 = true ∧
    libreAccesoConsumoHumanoArt60 true true true = true ∧
    almacenamientoAguaLluviaPermitidoArt63 true true = true ∧
    indemnizacionDanoHidricoPorEstadoArt66 true = true ∧
    areaProteccionHidricaIntegraSNAP_Art78 true true = true ∧
    vertidoPermitidoArt80_81 true true = true ∧
    medidaRegresivaAguaPermitidaArt85 true = false ∧
    autorizacionHidricaValidaArt87 .consumoHumano ⟨19⟩ true = true ∧
    autorizacionHidricaValidaArt87 .consumoHumano ⟨20⟩ true = true ∧
    autorizacionHidricaValidaArt87 .consumoHumano ⟨21⟩ true = false ∧
    autorizacionHidricaValidaArt87 .riegoSoberaniaAlimentaria ⟨9⟩ true = true ∧
    autorizacionHidricaValidaArt87 .riegoSoberaniaAlimentaria ⟨10⟩ true = true ∧
    autorizacionHidricaValidaArt87 .riegoSoberaniaAlimentaria ⟨11⟩ true = false ∧
    autorizacionHidricaValidaArt87 .actividadProductiva ⟨9⟩ true = true ∧
    autorizacionHidricaValidaArt87 .actividadProductiva ⟨10⟩ true = true ∧
    autorizacionHidricaValidaArt87 .actividadProductiva ⟨11⟩ true = false ∧
    autorizacionHidricaValidaArt87 .ocasionalRemanente ⟨1⟩ false = true ∧
    autorizacionHidricaValidaArt87 .ocasionalRemanente ⟨2⟩ false = true ∧
    autorizacionHidricaValidaArt87 .ocasionalRemanente ⟨3⟩ false = false ∧
    eventoRecreacionalRequiereAutorizacionArt91 false = false ∧
    rangoPrelacionArt86 .consumoHumano = 1 ∧
    rangoPrelacionArt86 .riegoSoberaniaAlimentaria = 2 ∧
    rangoPrelacionArt86 .caudalEcologico = 3 ∧
    rangoPrelacionArt86 .actividadesProductivas = 4 ∧
    prioridadProductivaPorDefectoArt94 .riegoExportacionOAgroindustria = 1 ∧
    prioridadProductivaPorDefectoArt94 .turismo = 2 ∧
    prioridadProductivaPorDefectoArt94 .hidroelectricidadOHidrotermica = 3 ∧
    prioridadProductivaPorDefectoArt94 .sectoresEstrategicosEIndustriales = 4 ∧
    prioridadProductivaPorDefectoArt94 .balneoterapiaYEnvasado = 5 ∧
    prioridadProductivaPorDefectoArt94 .otraProductiva = 6 ∧
    transferenciaAutorizacionValidaArt96 true true true = true ∧
    entregaProporcionalEnEscasezArt97 500 1000 200 = 100 ∧
    servidumbreHidricaExtinguidaArt102 false ⟨0⟩ false false false = false ∧
    servidumbreHidricaExtinguidaArt102 false ⟨1⟩ false false false = false ∧
    servidumbreHidricaExtinguidaArt102 false ⟨2⟩ false false false = true ∧
    usoDomesticoPredioSirvientePermitidoArt101 true true true = true ∧
    competenteIndemnizacionServidumbreArt104 = .juezCivil ∧
    envasadoAguaSistemaPublicoPermitidoArt105 true true true true = true := by
  decide

example :
    -- Arts. 109-163 (3/6/9 meses; 59/60/61 días; <5 L/s (4/5/6); reincidencia 1/2; recargo 2000 bps; SBU 1..10, 11..50, 51..150)
    acuiculturaEnManglarPermitidaArt109 true = true ∧
    aprovechamientoMineroValidoArt110_112 true true true = true ∧
    autorizacionSubterraneaValidaArt117_121 true true true true = true ∧
    pronunciamientoSolicitudEnPlazoArt125 ⟨2⟩ false false = true ∧
    pronunciamientoSolicitudEnPlazoArt125 ⟨3⟩ false false = true ∧
    pronunciamientoSolicitudEnPlazoArt125 ⟨4⟩ false false = false ∧
    pronunciamientoSolicitudEnPlazoArt125 ⟨6⟩ true false = true ∧
    pronunciamientoSolicitudEnPlazoArt125 ⟨9⟩ true true = true ∧
    pronunciamientoSolicitudEnPlazoArt125 ⟨10⟩ true true = false ∧
    aprobacionObrasHidraulicasEnPlazoArt132 true ⟨59⟩ = true ∧
    aprobacionObrasHidraulicasEnPlazoArt132 true ⟨60⟩ = true ∧
    aprobacionObrasHidraulicasEnPlazoArt132 true ⟨61⟩ = false ∧
    viaJurisdiccionalHabilitadaArt134 true true = true ∧
    exentoTarifaVolumetricaRiegoArt141 false true true 4 = true ∧
    exentoTarifaVolumetricaRiegoArt141 false true true 5 = false ∧
    exentoTarifaVolumetricaRiegoArt141 false true true 6 = false ∧
    competenteTarifaVertidosArt145 = .autoridadAmbientalNacional ∧
    tieneCoactivaHidricaArt147 .autoridadUnicaAgua = true ∧
    requiereResolucionFirmeAmbientalOSaludArt149 true = true ∧
    pesoGravedadHidrica .leve = 1 ∧
    pesoGravedadHidrica .grave = 2 ∧
    pesoGravedadHidrica .muyGrave = 3 ∧
    esReincidenteHidricoArt152 true ⟨1⟩ = true ∧
    esReincidenteHidricoArt152 true ⟨2⟩ = false ∧
    valorRepeticionRemediacionArt161 ⟨10000⟩ ⟨2500⟩ = ⟨12000⟩ ∧
    recargoRemediacionValidoArt161 ⟨1999⟩ = true ∧
    recargoRemediacionValidoArt161 ⟨2000⟩ = true ∧
    recargoRemediacionValidoArt161 ⟨2001⟩ = false ∧
    multaHidricaValidaArt162 .leve ⟨0⟩ = false ∧
    multaHidricaValidaArt162 .leve ⟨1⟩ = true ∧
    multaHidricaValidaArt162 .leve ⟨10⟩ = true ∧
    multaHidricaValidaArt162 .leve ⟨11⟩ = false ∧
    multaHidricaValidaArt162 .grave ⟨10⟩ = false ∧
    multaHidricaValidaArt162 .grave ⟨11⟩ = true ∧
    multaHidricaValidaArt162 .grave ⟨50⟩ = true ∧
    multaHidricaValidaArt162 .grave ⟨51⟩ = false ∧
    multaHidricaValidaArt162 .muyGrave ⟨50⟩ = false ∧
    multaHidricaValidaArt162 .muyGrave ⟨51⟩ = true ∧
    multaHidricaValidaArt162 .muyGrave ⟨150⟩ = true ∧
    multaHidricaValidaArt162 .muyGrave ⟨151⟩ = false ∧
    eximeResponsabilidadPorCaducidadArt163 = false := by
  decide

example :
    -- Disposiciones Transitorias y Final (360d, 180d, 90d, 30d, 18m, 2a, 5a, 2000 bps)
    revisionConcesionesEnPlazoDT1 ⟨359⟩ ⟨179⟩ = true ∧
    revisionConcesionesEnPlazoDT1 ⟨360⟩ ⟨180⟩ = true ∧
    revisionConcesionesEnPlazoDT1 ⟨361⟩ ⟨180⟩ = false ∧
    revisionConcesionesEnPlazoDT1 ⟨360⟩ ⟨181⟩ = false ∧
    sustitucionConcesionEnPlazoDT2 ⟨1⟩ true = true ∧
    sustitucionConcesionEnPlazoDT2 ⟨2⟩ true = true ∧
    sustitucionConcesionEnPlazoDT2 ⟨3⟩ true = false ∧
    solicitudRegularizacionEnPlazoDT3 ⟨89⟩ ⟨2⟩ = true ∧
    solicitudRegularizacionEnPlazoDT3 ⟨90⟩ ⟨2⟩ = true ∧
    solicitudRegularizacionEnPlazoDT3 ⟨91⟩ ⟨2⟩ = false ∧
    inventarioHidricoAlDiaDT4 ⟨4⟩ ⟨8000⟩ = true ∧
    inventarioHidricoAlDiaDT4 ⟨5⟩ ⟨10000⟩ = true ∧
    inventarioHidricoAlDiaDT4 ⟨6⟩ ⟨12000⟩ = false ∧
    inventarioHidricoAlDiaDT4 ⟨1⟩ ⟨1999⟩ = false ∧
    inventarioHidricoAlDiaDT4 ⟨1⟩ ⟨2000⟩ = true ∧
    inventarioHidricoAlDiaDT4 ⟨1⟩ ⟨2001⟩ = true ∧
    procedeAbandonoProcesoDT6 ⟨17⟩ ⟨180⟩ = false ∧
    procedeAbandonoProcesoDT6 ⟨18⟩ ⟨180⟩ = false ∧
    procedeAbandonoProcesoDT6 ⟨19⟩ ⟨179⟩ = true ∧
    procedeAbandonoProcesoDT6 ⟨19⟩ ⟨180⟩ = true ∧
    procedeAbandonoProcesoDT6 ⟨19⟩ ⟨181⟩ = false ∧
    tramiteConcesionPerpetuaEnPlazoDT7 ⟨29⟩ ⟨179⟩ = true ∧
    tramiteConcesionPerpetuaEnPlazoDT7 ⟨30⟩ ⟨180⟩ = true ∧
    tramiteConcesionPerpetuaEnPlazoDT7 ⟨31⟩ ⟨180⟩ = false ∧
    tramiteConcesionPerpetuaEnPlazoDT7 ⟨30⟩ ⟨181⟩ = false ∧
    cumplePlazoDelimitacionDT9_11 ⟨1⟩ = true ∧
    cumplePlazoDelimitacionDT9_11 ⟨2⟩ = true ∧
    cumplePlazoDelimitacionDT9_11 ⟨3⟩ = false ∧
    leyVigenteDesdeRO_DFU true ⟨2014, 8, 6⟩ ⟨2014, 8, 6⟩ = true ∧
    leyVigenteDesdeRO_DFU true ⟨2014, 8, 5⟩ ⟨2014, 8, 6⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_RecursosHidricosUsosYAprovechamientoDel
