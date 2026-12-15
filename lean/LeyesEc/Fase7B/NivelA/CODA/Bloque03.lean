import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.CODA.Bloque03

Formalización granular integral de las 94 unidades del Bloque03 del
**Código Orgánico del Ambiente (CODA)** (`codigo-organico-del-ambiente`):
- Sistema Único de Manejo Ambiental (SUMA), planificación de reparación de pasivos, acreditación de GAD, competencias exclusivas de la AAN y reglas territoriales/por promotor (Arts. 164–171)
- Regularización ambiental, catálogo de actividades, certificado de intersección SUIA, modificaciones, responsabilidad solidaria, PMA, seguro o garantía financiera con exención pública 2/3, cierre/abandono, suspensión con levantamiento en 10 días y revocatoria por 2 reiteraciones (Arts. 172–189)
- Calidad ambiental (aire, paisaje, olores, ruido, radiaciones, aguas residuales, suelos, sedimentos) y control/seguimiento (inspecciones sin preaviso, auditorías con silencio positivo, monitoreo, laboratorios acreditados, muestreo) (Arts. 190–210)
- Gestión integral de sustancias químicas (autorizaciones, aduanas, certidumbre científica, solidaridad, REP/PGI, prohibición de COP y tráfico ilícito) (Arts. 211–223)
- Gestión integral de residuos y desechos no peligrosos, peligrosos y especiales (jerarquización, prohibición de importación y excepciones, responsabilidad extendida, tráfico ilícito) y producción/consumo sostenible (Arts. 224–246)
- Cambio Climático: ENCC/NDC, Comité Interinstitucional de Cambio Climático (CICC) con voto dirimente AAN y voto de GAD en competencias concurrentes, financiamiento climático, mercados de carbono y enfoques de no mercado, salvaguardas, iniciativas de mitigación en uso del suelo/REDD+ y Registro Nacional de Cambio Climático (Arts. 247–254).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.CODA.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-del-ambiente"
def codigoPadre : String := "CODA"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-164", "art-165", "art-166", "art-167", "art-168", "art-169", "art-170", "art-171"
  , "art-172", "art-173", "art-174", "art-175", "art-176", "art-177", "art-178", "art-180"
  , "art-181", "art-182", "art-183", "art-185", "art-186", "art-187", "art-188", "art-189"
  , "art-190", "art-191", "art-192", "art-193", "art-194", "art-195", "art-196", "art-197"
  , "art-198", "art-199", "art-200", "art-201", "art-202", "art-203", "art-204", "art-205"
  , "art-206", "art-207", "art-208", "art-209", "art-210", "art-211", "art-212", "art-213"
  , "art-214", "art-215", "art-216", "art-217", "art-218", "art-219", "art-220", "art-221"
  , "art-222", "art-223", "art-224", "art-225", "art-226", "art-227", "art-228", "art-229"
  , "art-230", "art-231", "art-232", "art-233", "art-234", "art-235", "art-236", "art-237"
  , "art-238", "art-239", "art-240", "art-241", "art-242", "art-243", "art-244", "art-245"
  , "art-246", "art-247", "art-248", "art-249", "art-250", "art-251", "art-251-1", "art-251-2"
  , "art-252", "art-253", "art-253-1", "art-253-2", "art-253-3", "art-254"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Autoridades ambientales del Sistema Único de Manejo Ambiental (Arts. 165–169). -/
inductive AutoridadAmbientalResolutiva where
  | autoridadAmbientalNacional
  | gadProvincialAcreditado
  | gadMunicipalOMetropolitanoAcreditado
  | gadMasCercanoAcreditado
  deriving DecidableEq, Repr, BEq

/-- Art. 166 CODA: supuestos de competencia exclusiva de la Autoridad Ambiental Nacional. -/
inductive SupuestoCompetenciaExclusivaAANArt166 where
  | granMagnitudInteresNacionalOAltoImpacto
  | snapZonaIntangibleOPatrimonioForestal
  | sectorEstrategicoConstitucional
  | promovidoPorGADProvincial
  | sinAutoridadAmbientalAcreditada
  deriving DecidableEq, Repr, BEq

/-- Art. 167 CODA: promotor público o empresa mixta con participación estatal. -/
inductive PromotorProyectoPublicoArt167 where
  | juntaParroquial
  | gadMunicipalOMetropolitano
  | gadProvincial
  deriving DecidableEq, Repr, BEq

/-- Art. 168 CODA: alcance territorial de un proyecto para determinar autoridad competente. -/
inductive AlcanceTerritorialProyectoArt168 where
  | cantonal
  | zonaNoDelimitada
  | masDeUnaCircunscripcionMunicipal
  | masDeUnaMunicipalYProvincial
  | masDeUnaCircunscripcionProvincial
  deriving DecidableEq, Repr, BEq

/-- Art. 171 CODA: causales de suspensión motivada de acreditación ambiental de GAD. -/
inductive CausalSuspensionAcreditacionArt171 where
  | incumplimientoRequisitosMinimos
  | noConformidadesMayoresReiterativas
  | incumplimientoPlanDeAccion
  | causalAdicionalAAN
  deriving DecidableEq, Repr, BEq

/-- Art. 172 CODA: clasificación del impacto ambiental en el SUIA. -/
inductive NivelImpactoArt172 where
  | noSignificativo
  | bajo
  | mediano
  | alto
  deriving DecidableEq, Repr, BEq

inductive TipoPermisoSUIAArt172 where
  | sinRegularizacionGuiaBuenasPracticas
  | registroConPlanManejoEspecifico
  | licenciaConEstudioImpactoAmbiental
  deriving DecidableEq, Repr, BEq

/-- Art. 176 CODA: resultado procedimental ante modificación o ampliación de proyecto autorizado. -/
inductive ViaModificacionProyectoArt176 where
  | nuevaRegularizacionCompleta
  | estudioComplementario
  | tramiteBajoImpactoNormaSecundaria
  deriving DecidableEq, Repr, BEq

/-- Art. 201 CODA: siete mecanismos de control y seguimiento ambiental. -/
inductive MecanismoControlAmbientalArt201 where
  | monitoreos
  | muestreos
  | inspecciones
  | informesAmbientalesCumplimiento
  | auditoriasAmbientales
  | vigilanciaCiudadanaOComunitaria
  | otroMecanismoAutoridadCompetente
  deriving DecidableEq, Repr, BEq

/-- Art. 204 CODA: objetivos de las auditorías ambientales. -/
inductive ObjetivoAuditoriaAmbientalArt204 where
  | verificarCumplimientoPMAyNormativa
  | determinarNuevosRiesgosImpactosODanos
  deriving DecidableEq, Repr, BEq

/-- Art. 207 CODA: pronunciamiento de la Autoridad Ambiental Competente sobre la auditoría. -/
inductive EstadoRevisionAuditoriaArt207 where
  | aprobadaExpresamente
  | observada
  | rechazada
  | aprobadaPorSilencioPositivo
  | enRevisionEnPlazo
  deriving DecidableEq, Repr, BEq

/-- Art. 209 CODA: prelación de laboratorios acreditados para análisis de muestras. -/
inductive TipoLaboratorioAnalisisArt209 where
  | acreditadoSAENacional
  | designadoLeySistemaEcuatorianoCalidad
  | acreditadoInternacional
  deriving DecidableEq, Repr, BEq

/-- Art. 212 CODA: fases de la gestión de sustancias químicas. -/
inductive FaseSustanciaQuimicaArt212 where
  | abastecimiento
  | almacenamiento
  | transporte
  | uso
  | exportacion
  | otraDeterminadaPorAAN
  deriving DecidableEq, Repr, BEq

/-- Art. 226 CODA: jerarquización prioritaria en la gestión de residuos y desechos. -/
inductive NivelJerarquiaResiduosArt226 where
  | prevencion
  | minimizacionEnFuente
  | aprovechamientoOValorizacion
  | eliminacion
  | disposicionFinal
  deriving DecidableEq, Repr, BEq

/-- Art. 231 CODA: actores responsables en la gestión integral de residuos sólidos no peligrosos. -/
inductive ActorResiduosNoPeligrososArt231 where
  | autoridadAmbientalNacional
  | gadMunicipalOMetropolitano
  | generadorResiduos
  | gestorResiduosNoPeligrosos
  | actorAprovechamientoYValorizacion
  deriving DecidableEq, Repr, BEq

/-- Art. 241 CODA: circunstancias de tráfico ilícito transfronterizo de residuos peligrosos/especiales. -/
inductive SupuestoTraficoIlicitoResiduosArt241 where
  | sinAutorizacionOIncumpliendola
  | sinConsentimientoEstadoImportadorOTransito
  | falsasDeclaracionesFraudeOInfoErronea
  | eliminacionDeliberadaContraviniendoCodigo
  deriving DecidableEq, Repr, BEq

/-- Art. 251.1 CODA: integrantes del Comité Interinstitucional de Cambio Climático (CICC). -/
inductive MiembroCICCArt251_1 where
  | autoridadAmbientalNacionalPresidente
  | ministerioSectorialNacional
  | representanteGADProvincial
  | representanteGADMunicipalOMetropolitano
  | representanteGADParroquialRural
  | invitadoEspecializado
  deriving DecidableEq, Repr, BEq

/-- Art. 251.2 CODA: atribuciones del Comité Interinstitucional de Cambio Climático. -/
inductive AtribucionCICCArt251_2 where
  | coordinarPoliticaNacionalCambioClimatico
  | articularTransversalmenteAdaptacionYMitigacion
  | conocerValidarOProbarInstrumentosClimaticos
  | coordinarCompromisosInternacionales
  | promoverIntercambioInformacionClimatica
  | recomendarCriteriosFinanciamientoYCarbono
  | coordinarPerdidasYDanosYRiesgosClimaticos
  | promoverSalvaguardasYParticipacion
  | conformarSubcomitesTecnicosSectoriales
  | demasAtribucionesReglamentarias
  deriving DecidableEq, Repr, BEq

/-- Art. 253.1 CODA: cuatro instrumentos de cooperación climática y mecanismos de carbono. -/
inductive InstrumentoCarbonoArt253_1 where
  | mercadoCarbonoReguladoArt6París
  | mercadoCarbonoVoluntarioONoRegulado
  | enfoqueCooperativoITMOyNDC
  | enfoqueNoMercadoFinanciamientoYPagosResultados
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Funciones ejecutables puras y totales por artículo/subgrupo
-- ============================================================================

/-- Art. 164 CODA: inclusión obligatoria de prevención, reparación de pasivos e inventario en SUIA. -/
def planificacionAmbientalGADCompletaArt164
    (incluyeReparacionPasivos llevaInventarioActualizadoSUIA : Bool) : Bool :=
  incluyeReparacionPasivos && llevaInventarioActualizadoSUIA

/-- Art. 165 CODA: ejercicio de competencias ambientales por GAD sujeto a acreditación de la AAN. -/
def gadHabilitadoCompetenciaAmbientalArt165
    (cuentaConAcreditacionVigenteAAN : Bool) : Bool :=
  cuentaConAcreditacionVigenteAAN

/-- Art. 166 CODA: competencia exclusiva de la AAN salvo área de plantación/sistema agroforestal. -/
def competenciaExclusivaAANArt166
    (sup : SupuestoCompetenciaExclusivaAANArt166) (esPlantacionOSistemaAgroforestal : Bool) : Bool :=
  match sup with
  | .snapZonaIntangibleOPatrimonioForestal => !esPlantacionOSistemaAgroforestal
  | _ => true

/-- Art. 167 CODA: determinación de autoridad ambiental según promotor público o empresa mixta. -/
def determinarAutoridadPorPromotorArt167
    (prom : PromotorProyectoPublicoArt167)
    (municipalAcreditado provincialAcreditado : Bool) : AutoridadAmbientalResolutiva :=
  match prom with
  | .juntaParroquial =>
      if municipalAcreditado then .gadMunicipalOMetropolitanoAcreditado
      else if provincialAcreditado then .gadProvincialAcreditado
      else .autoridadAmbientalNacional
  | .gadMunicipalOMetropolitano =>
      if provincialAcreditado then .gadProvincialAcreditado
      else .autoridadAmbientalNacional
  | .gadProvincial => .autoridadAmbientalNacional

/-- Art. 168 CODA: determinación de autoridad competente según alcance territorial. -/
def determinarAutoridadTerritorialArt168
    (alcance : AlcanceTerritorialProyectoArt168)
    (municipalAcreditado provincialAcreditado masCercanaAcreditada : Bool) : AutoridadAmbientalResolutiva :=
  match alcance with
  | .cantonal =>
      if municipalAcreditado then .gadMunicipalOMetropolitanoAcreditado
      else if provincialAcreditado then .gadProvincialAcreditado
      else .autoridadAmbientalNacional
  | .zonaNoDelimitada =>
      if masCercanaAcreditada then .gadMasCercanoAcreditado
      else .autoridadAmbientalNacional
  | .masDeUnaCircunscripcionMunicipal =>
      if provincialAcreditado then .gadProvincialAcreditado
      else .autoridadAmbientalNacional
  | .masDeUnaMunicipalYProvincial => .autoridadAmbientalNacional
  | .masDeUnaCircunscripcionProvincial => .autoridadAmbientalNacional

/-- Art. 169 CODA: resolución de conflicto de competencias ambientales. -/
def dirimenteConflictoCompetenciaArt169
    (conflictoInvolucraAAN determinablePorActividadTerritorioTiempo : Bool) : String :=
  if conflictoInvolucraAAN then "organismo-tecnico-sistema-nacional-competencias"
  else if determinablePorActividadTerritorioTiempo then "reglas-actividad-territorio-tiempo"
  else "autoridad-ambiental-nacional"

/-- Art. 170 CODA: tres condiciones obligatorias para acreditar a un GAD ante el SUMA. -/
def gadCumpleRequisitosAcreditacionArt170
    (recursosPropiosSuficientes personalCapacitado manejaSUIA : Bool) : Bool :=
  recursosPropiosSuficientes && personalCapacitado && manejaSUIA

/-- Art. 171 CODA: procedencia de la suspensión motivada de la acreditación del GAD. -/
def procedeSuspensionAcreditacionGADArt171
    (causal : Option CausalSuspensionAcreditacionArt171) (resolucionMotivadaAAN : Bool) : Bool :=
  causal.isSome && resolucionMotivadaAAN

/-- Art. 172 CODA: determinación automática del permiso ambiental en el SUIA según nivel de impacto. -/
def clasificarPermisoSUIABaseArt172 (n : NivelImpactoArt172) : TipoPermisoSUIAArt172 :=
  match n with
  | .noSignificativo => .sinRegularizacionGuiaBuenasPracticas
  | .bajo => .registroConPlanManejoEspecifico
  | .mediano => .licenciaConEstudioImpactoAmbiental
  | .alto => .licenciaConEstudioImpactoAmbiental

/-- Art. 173 CODA: deber del operador de prevenir, evitar, reducir, eliminar y restaurar. -/
def deberOperadorPrevencionYRestauracionArt173
    (previeneYReduceImpactos restauraSiHayAfectacion : Bool) : Bool :=
  previeneYReduceImpactos && restauraSiHayAfectacion

/-- Art. 174 CODA: sujeción del catálogo de actividades y permisos a criterios técnicos AAN. -/
def catalogoActividadesActualizableArt174
    (criteriosTecnicosAAN normativaSecundariaVigente : Bool) : Bool :=
  criteriosTecnicosAAN && normativaSecundariaVigente

/-- Art. 175 CODA: certificado de intersección en el SUIA y coordinación en zonas intangibles. -/
def certificadoInterseccionSUIAValidoArt175
    (obtenidoEnSUIA intersectaZonaIntangible coordinadoConAutoridadCompetente : Bool) : Bool :=
  obtenidoEnSUIA && (!intersectaZonaIntangible || coordinadoConAutoridadCompetente)

/-- Art. 176 CODA: régimen aplicable a modificaciones o ampliaciones de proyectos autorizados. -/
def procedimientoModificacionProyectoArt176
    (constituyeNuevoProyecto impactosMediosAltosNoIncluidos : Bool)
    (areaNueva areaAprobada : Nat)
    (otroSector cambiaObjetoPrincipal : Bool) : ViaModificacionProyectoArt176 :=
  if constituyeNuevoProyecto || impactosMediosAltosNoIncluidos || areaNueva > areaAprobada || otroSector then
    .nuevaRegularizacionCompleta
  else if !cambiaObjetoPrincipal then
    .estudioComplementario
  else
    .tramiteBajoImpactoNormaSecundaria

/-- Art. 177 CODA: incorporación inmediata al SUIA y acceso público a autorizaciones AAN. -/
def publicidadYRegistroAutorizacionArt177
    (incorporadaInmediatamenteSUIA accesoPublicoHabilitado : Bool) : Bool :=
  incorporadaInmediatamenteSUIA && accesoPublicoHabilitado

/-- Art. 178 CODA: exención de regularización en impacto no significativo y PMA específico en bajo impacto. -/
def obligacionRegularizacionPorImpactoArt178
    (impacto : NivelImpactoArt172) (tienePlanManejoEspecifico : Bool) : Bool :=
  match impacto with
  | .noSignificativo => true
  | .bajo => tienePlanManejoEspecifico
  | _ => tienePlanManejoEspecifico

/-- Art. 180 CODA: responsabilidad solidaria operador-consultor y acreditación/registro SUIA del consultor. -/
def responsabilidadSolidariaConsultorYOperadorArt180
    (consultorAcreditadoYRegistradoSUIA veracidadExactitudContenido : Bool) : Bool :=
  consultorAcreditadoYRegistradoSUIA && veracidadExactitudContenido

/-- Art. 181 CODA: contenido obligatorio del Plan de Manejo Ambiental (PMA). -/
def planManejoAmbientalCompletoArt181
    (tieneSubplanes cronogramaYPresupuesto responsablesYVerificacion : Bool) : Bool :=
  tieneSubplanes && cronogramaYPresupuesto && responsablesYVerificacion

/-- Art. 182 CODA: facultad de la AAC de exigir modificaciones motivadas al PMA. -/
def requerimientoModificacionPMAValidoArt182
    (razonesTecnicasSuficientesYMoticadas aprobadoPorAAC : Bool) : Bool :=
  razonesTecnicasSuficientesYMoticadas && aprobadoPorAAC

/-- Art. 183 CODA: seguro o garantía financiera obligatoria para proyectos con EsIA, con exención
    para entidades públicas o empresas con capital público de al menos `2/3` del capital suscrito. -/
def numeradorParticipacionPublicaArt183 : Nat := 2
def denominadorParticipacionPublicaArt183 : Nat := 3

def exentoGarantiaFinancieraArt183
    (esEntidadSectorPublico : Bool) (capitalPublicoSuscrito capitalTotalSuscrito : Nat) : Bool :=
  esEntidadSectorPublico ||
  (capitalTotalSuscrito > 0 &&
   capitalPublicoSuscrito * denominadorParticipacionPublicaArt183 ≥
     capitalTotalSuscrito * numeradorParticipacionPublicaArt183)

def garantiaFinancieraEsIAValidaArt183
    (requiereEsIA esEntidadPublica : Bool)
    (capitalPublicoSuscrito capitalTotalSuscrito : Nat)
    (polizaVigenteHastaCese : Bool) : Bool :=
  !requiereEsIA ||
  exentoGarantiaFinancieraArt183 esEntidadPublica capitalPublicoSuscrito capitalTotalSuscrito ||
  polizaVigenteHastaCese

/-- Art. 185 CODA: pago de servicios administrativos, verificación, notificación y registro público SUIA. -/
def emisionYRegistroAutorizacionArt185
    (pagosRealizados requisitosVerificados notificadaYRegistradaSUIA : Bool) : Bool :=
  pagosRealizados && requisitosVerificados && notificadaYRegistradaSUIA

/-- Art. 186 CODA: aprobación de plan de cierre y abandono previo control en sitio de la AAC. -/
def aprobacionCierreYAbandonoArt186
    (ejecutadoPlanCierreYRestauracion auditoriaPresentada controlPrevioAAC : Bool) : Bool :=
  ejecutadoPlanCierreYRestauracion && auditoriaPresentada && controlPrevioAAC

/-- Art. 187 CODA: suspensión inmediata ante no conformidades con afectación ambiental y
    levantamiento previa inspección y aprobación en un plazo máximo de `10` días. -/
def plazoLevantamientoSuspensionDiasArt187 : Dias := ⟨10⟩

def levantamientoSuspensionEnPlazoArt187
    (informeSubsanacionConEvidencias inspeccionYAprobacionAAC : Bool)
    (diasTramite : Dias) : Bool :=
  informeSubsanacionConEvidencias && inspeccionYAprobacionAAC &&
  decide (diasTramite.valor ≤ plazoLevantamientoSuspensionDiasArt187.valor)

/-- Art. 188 CODA: revocatoria del permiso ambiental por `2` reiteraciones de no conformidades
    mayores sin correctivos en plazo. -/
def umbralNoConformidadesRevocatoriaArt188 : Nat := 2

def procedeRevocatoriaPermisoArt188
    (reiteracionesNoConformidadesMayores : Nat) (adoptaronCorrectivosEnPlazo : Bool) : Bool :=
  !adoptaronCorrectivosEnPlazo &&
  decide (reiteracionesNoConformidadesMayores ≥ umbralNoConformidadesRevocatoriaArt188)

/-- Art. 189 CODA: tras revocatoria solo se permiten actividades de cierre/abandono y reparación
    integral hasta completar un nuevo proceso de regularización con EsIA de remediación. -/
def actividadPermitidaTrasRevocatoriaArt189
    (esCierreAbandonoOReparacionIntegral completadaNuevaRegularizacionConEsIA : Bool) : Bool :=
  esCierreAbandonoOReparacionIntegral || completadaNuevaRegularizacionConEsIA

/-- Art. 191 CODA: monitoreo periódico de calidad de aire, agua y suelo conforme normas técnicas. -/
def monitoreoCalidadAmbientalArt191
    (monitoreaAireAguaSuelo conformeNormasTecnicas : Bool) : Bool :=
  monitoreaAireAguaSuelo && conformeNormasTecnicas

/-- Art. 193 CODA: evaluaciones adicionales para fuentes de olores ofensivos o contaminantes peligrosos. -/
def evaluacionAdicionalEmisionesPeligrosasArt193
    (emiteOloresOContaminantesPeligrosos cumpleEvaluacionAdicional : Bool) : Bool :=
  !emiteOloresOContaminantesPeligrosos || cumpleEvaluacionAdicional

/-- Art. 194 CODA: control de contaminación acústica y vibraciones según uso de suelo y PDOT. -/
def controlContaminacionAcusticaArt194
    (respetaNivelMaximoRuidoYVibraciones difundeInfoAlPublico : Bool) : Bool :=
  respetaNivelMaximoRuidoYVibraciones && difundeInfoAlPublico

/-- Art. 195 CODA: control técnico de radiaciones ionizantes y no ionizantes. -/
def controlRadiacionesReguladoArt195 (cumpleNormaTecnicaRadiaciones : Bool) : Bool :=
  cumpleNormaTecnicaRadiaciones

/-- Art. 196 CODA: alcantarillado municipal, tratamiento de aguas residuales y requisitos de reúso o descarga. -/
def gestionAguasResidualesValidaArt196
    (conectadoAlcantarillado paraReutilizacion cumpleNivelesYSalubridad aprobacionDescargaSinPerjuicio : Bool) : Bool :=
  if conectadoAlcantarillado then true
  else if paraReutilizacion then cumpleNivelesYSalubridad
  else aprobacionDescargaSinPerjuicio

/-- Art. 197 CODA: restricción de actividades erosivas o que afecten estabilidad del suelo. -/
def actividadSueloVulnerableReguladaArt197
    (zonaAltaPendienteOBordeHidrico provocaErosionOInestabilidad cuentaRestriccionYControl : Bool) : Bool :=
  !(zonaAltaPendienteOBordeHidrico || provocaErosionOInestabilidad) || cuentaRestriccionYControl

/-- Art. 198 CODA: monitoreo y seguimiento mediante análisis de sedimentos. -/
def monitoreoSedimentosConformeArt198 (conformeNormasTecnicas : Bool) : Bool :=
  conformeNormasTecnicas

/-- Art. 200 CODA: control universal y sanción por omisión de regularización sin perjuicio de reparación. -/
def sujetoAControlYSancionSinRegularizarArt200
    (requiereRegularizacion cuentaAutorizacionAmbiental : Bool) : Bool :=
  requiereRegularizacion && !cuentaAutorizacionAmbiental

/-- Art. 202 CODA: admisibilidad de denuncia y apoyo ciudadano/comunitario en control ambiental. -/
def denunciaCiudadanaAdmisibleArt202 (conocimientoIncumplimientoAmbiental : Bool) : Bool :=
  conocimientoIncumplimientoAmbiental

/-- Art. 203 CODA: inspecciones sin notificación previa y deber del operador de dar facilidades. -/
def inspeccionSinPreavisoValidaArt203
    (operadorPrestaFacilidades necesitaFuerzaPublica auxilioFuerzaPublica : Bool) : Bool :=
  operadorPrestaFacilidades && (!necesitaFuerzaPublica || auxilioFuerzaPublica)

/-- Art. 205 CODA: verificación e inspecciones aleatorias sobre auditorías ambientales. -/
def verificacionAuditoriaAmbientalArt205
    (presentadaCuandoSolicitada sujetaAInspeccionAleatoria : Bool) : Bool :=
  presentadaCuandoSolicitada && sujetaAInspeccionAleatoria

/-- Art. 206 CODA: independencia del auditor ambiental (no elaboró estudios ni auditoría inmediata
    anterior, verificación in situ y no dependencia laboral con AAC). -/
def auditorAmbientalHabilitadoArt206
    (mismoConsultorEstudioOAnterior servidorDependienteAAC verificacionInSitu : Bool) : Bool :=
  !mismoConsultorEstudioOAnterior && !servidorDependienteAAC && verificacionInSitu

/-- Art. 207 CODA: informe sobre auditoría ambiental y aprobación inmediata por silencio positivo
    cuando la AAC incumple el plazo reglamentario. -/
def resultadoRevisionAuditoriaArt207
    (plazoReglamentarioIncumplidoPorAAC : Bool)
    (informeEmitido : Option EstadoRevisionAuditoriaArt207) :
    EstadoRevisionAuditoriaArt207 :=
  if plazoReglamentarioIncumplidoPorAAC then .aprobadaPorSilencioPositivo
  else match informeEmitido with
    | some st => st
    | none => .enRevisionEnPlazo

/-- Art. 208 CODA: monitoreo por el operador a su costo y carácter público en SUIA/Agua. -/
def monitoreoOperadorYPublicidadArt208
    (costeAsumidoPorOperador incorporadoASUIAYAgua : Bool) : Bool :=
  costeAsumidoPorOperador && incorporadoASUIAYAgua

/-- Art. 209 CODA: prelación obligatoria de laboratorios acreditados ante el SAE, designación
    nacional o acreditación internacional en última instancia. -/
def laboratorioAnalisisHabilitadoArt209
    (lab : TipoLaboratorioAnalisisArt209)
    (existenAcreditadosSAEPais existenDesignadosNacional : Bool) : Bool :=
  match lab with
  | .acreditadoSAENacional => true
  | .designadoLeySistemaEcuatorianoCalidad => !existenAcreditadosSAEPais
  | .acreditadoInternacional => !existenAcreditadosSAEPais && !existenDesignadosNacional

/-- Art. 210 CODA: toma de muestras con informe al operador; de oficio o denuncia no requiere representante. -/
def tomaMuestrasValidaArt210
    (deOficioODenuncia presenteRepresentanteOperador presenteAACyLabAcreditado resultadosInformados : Bool) : Bool :=
  presenteAACyLabAcreditado && resultadosInformados && (deOficioODenuncia || presenteRepresentanteOperador)

/-- Art. 211 CODA: rectoría AAN sobre sustancias químicas y entrega obligatoria de información. -/
def gestionSustanciasQuimicasRectoriaArt211
    (informaTenenciaYMovimiento enfoqueTransectorialSUMA : Bool) : Bool :=
  informaTenenciaYMovimiento && enfoqueTransectorialSUMA

/-- Art. 213 CODA: autorización obligatoria en aduana y reporte de suspensión/revocatoria. -/
def tramiteAduaneroSustanciaQuimicaHabilitadoArt213
    (esPeligrosaORestringida presentaAutorizacionAmbiental : Bool) : Bool :=
  !esPeligrosaORestringida || presentaAutorizacionAmbiental

/-- Art. 214 CODA: publicación, actualización y priorización de listados de sustancias peligrosas. -/
def listadoPublicoSustanciasQuimicasArt214
    (publicadoYActualizado priorizaPeligrosasYRestringidas : Bool) : Bool :=
  publicadoYActualizado && priorizaPeligrosasYRestringidas

/-- Art. 215 CODA: restricción o prohibición ante certidumbre técnica y científica de efecto adverso. -/
def restriccionSustanciaPorCertidumbreArt215
    (certidumbreCientificaEfectoAdverso analisisSustitucionSegura : Bool) : Bool :=
  certidumbreCientificaEfectoAdverso && analisisSustitucionSegura

/-- Art. 216 CODA: responsabilidad solidaria en cadena química y por omitir verificar autorización vigente. -/
def responsableSolidarioIncidenteQuimicoArt216
    (esImportadorExportadorFabricanteOCargador esTenedorOPoseedorPeligrosa omitioVerificarAutorizacion : Bool) : Bool :=
  esImportadorExportadorFabricanteOCargador || esTenedorOPoseedorPeligrosa || omitioVerificarAutorizacion

/-- Art. 217 CODA: Responsabilidad Extendida del Productor (REP) y Programa de Gestión Integral (PGI). -/
def cumpleREPSustanciasQuimicasArt217
    (sujetaAREP cuentaPGIAprobadoAAN : Bool) : Bool :=
  !sujetaAREP || cuentaPGIAprobadoAAN

/-- Art. 218 CODA: deber de importadores y fabricantes nacionales de informar riesgos en ciclo de vida. -/
def infoCicloVidaQuimicoDisponibleArt218
    (informacionSeguridadYRiesgosPublica : Bool) : Bool :=
  informacionSeguridadYRiesgosPublica

/-- Art. 219 CODA: autorización de manejo y prohibición absoluta de contacto con alimentos, medicina y vestimenta. -/
def manejoYNoContactoSustanciaPeligrosaArt219
    (cuentaAutorizacionAdmin contactoAlimentoMedicinaVestimenta : Bool) : Bool :=
  cuentaAutorizacionAdmin && !contactoAlimentoMedicinaVestimenta

/-- Art. 220 CODA: gestión, importación y exportación de mezclas con sustancias químicas peligrosas. -/
def gestionMezclaQuimicaPeligrosaArt220 (cumpleManejoAmbientalAdecuado : Bool) : Bool :=
  cumpleManejoAmbientalAdecuado

/-- Art. 221 CODA: prohibición de abastecer sustancias químicas a quien carece de autorización obligatoria. -/
def abastecimientoSustanciaQuimicaPermitidoArt221
    (receptorRequiereAutorizacion receptorTieneAutorizacion : Bool) : Bool :=
  !receptorRequiereAutorizacion || receptorTieneAutorizacion

/-- Art. 222 CODA: prohibición de importar contaminantes orgánicos persistentes (COP) y sustancias
    prohibidas por tratados, salvo excepción reglamentaria de laboratorio (estándares analíticos). -/
def importacionCOPPermitidaArt222
    (esEstandarAnaliticoLaboratorio cumpleNormaSecundaria : Bool) : Bool :=
  esEstandarAnaliticoLaboratorio && cumpleNormaSecundaria

/-- Art. 223 CODA: ilicitud de todo movimiento nacional o internacional sin autorizaciones. -/
def movimientoSustanciaQuimicaLicitoArt223 (cuentaAutorizacionesRespectivas : Bool) : Bool :=
  cuentaAutorizacionesRespectivas

/-- Art. 225 CODA: cumplimiento obligatorio de las políticas generales de gestión integral de residuos. -/
def politicaResiduosCumplidaArt225
    (priorizaProximidadFuente minimizaRiesgos aplicaResponsabilidadCompartida : Bool) : Bool :=
  priorizaProximidadFuente && minimizaRiesgos && aplicaResponsabilidadCompartida

/-- Art. 226 CODA: jerarquización de residuos y restricción estricta de la disposición final. -/
def disposicionFinalPermitidaArt226
    (nivel : NivelJerarquiaResiduosArt226)
    (aprovechableOTraetableOEliminableAmbientalmente : Bool) : Bool :=
  match nivel with
  | .disposicionFinal => !aprovechableOTraetableOEliminableAmbientalmente
  | _ => true

/-- Art. 227 CODA: prohibición general de importar residuos y triple condición para no peligrosos/especiales. -/
def importacionResiduosPermitidaArt227
    (esNoPeligrosoOEspecial soloFinAprovechamiento capacidadTecnicaAmbiental agotadaDisponibilidadNacional : Bool) : Bool :=
  esNoPeligrosoOEspecial && soloFinAprovechamiento && capacidadTecnicaAmbiental && agotadaDisponibilidadNacional

/-- Art. 230 CODA: obligación municipal/metropolitana de proveer infraestructura técnica de residuos. -/
def infraestructuraResiduosMunicipalArt230
    (proveeInfraestructuraTecnica conformeLineamientosAAN : Bool) : Bool :=
  proveeInfraestructuraTecnica && conformeLineamientosAAN

/-- Art. 231 CODA: verificación de cumplimiento por actor en residuos sólidos no peligrosos. -/
def responsabilidadActorResiduosArt231
    (actor : ActorResiduosNoPeligrososArt231) (cumpleDeberEspecificoYJerarquia : Bool) : Bool :=
  match actor with
  | .gadMunicipalOMetropolitano => cumpleDeberEspecificoYJerarquia
  | _ => cumpleDeberEspecificoYJerarquia

/-- Art. 233 CODA: REP sobre residuos no peligrosos, peligrosos y especiales y aprobación PGI. -/
def cumpleREPResiduosArt233
    (productoReguladoREP cuentaPGIAprobadoAAN : Bool) : Bool :=
  !productoReguladoREP || cuentaPGIAprobadoAAN

/-- Art. 234 CODA: movimiento transfronterizo de residuos sólidos no peligrosos sujeto a norma AAN. -/
def movimientoTransfronterizoNoPeligrosoValidoArt234 (conformeNormaEspecificaAAN : Bool) : Bool :=
  conformeNormaEspecificaAAN

/-- Art. 235 CODA: gestión de residuos peligrosos y especiales bajo políticas AAN y convenios internacionales. -/
def gestionResiduoPeligrosoConformeConveniosArt235
    (cumpleLineamientosAAN cumpleConveniosRatificados : Bool) : Bool :=
  cumpleLineamientosAAN && cumpleConveniosRatificados

/-- Art. 237 CODA: autorización administrativa obligatoria para generador, gestor y transferencia entre fases. -/
def transferenciaResiduoPeligrosoValidaArt237
    (generadorAutorizado gestorAutorizado autorizacionVigente : Bool) : Bool :=
  generadorAutorizado && gestorAutorizado && autorizacionVigente

/-- Art. 238 CODA: responsabilidad del generador hasta disposición final y solidaria con contratistas/receptores. -/
def responsableSolidarioResiduosPeligrososArt238
    (esGenerador esContratistaIncidente omitioVerificarAutorizacion : Bool) : Bool :=
  esGenerador || esContratistaIncidente || omitioVerificarAutorizacion

/-- Art. 239 CODA: rutas municipales habilitadas y regulación transfronteriza de residuos peligrosos. -/
def transporteYRutaResiduoPeligrosoValidoArt239
    (rutaHabilitadaPorGAD cumpleRequerimientosTecnicosYTransfronterizos : Bool) : Bool :=
  rutaHabilitadaPorGAD && cumpleRequerimientosTecnicosYTransfronterizos

/-- Art. 240 CODA: presentación previa obligatoria de PGI y justificación técnica para importar residuos especiales. -/
def importacionResiduosEspecialesPGIArt240
    (presentoPGIPrevio justificacionTecnicaAprobada : Bool) : Bool :=
  presentoPGIPrevio && justificacionTecnicaAprobada

/-- Art. 241 CODA: tipificación de tráfico ilícito transfronterizo de residuos peligrosos y especiales. -/
def esTraficoIlicitoResiduosArt241
    (sup : Option SupuestoTraficoIlicitoResiduosArt241) : Bool :=
  sup.isSome

/-- Art. 242 CODA: devolución al origen y cobertura de costos por el exportador o generador en tráfico ilícito. -/
def devolucionTraficoIlicitoACostoInfractorArt242
    (determinadoTraficoIlicito devueltoOrigenACostoExportadorOGenerador : Bool) : Bool :=
  !determinadoTraficoIlicito || devueltoOrigenACostoExportadorOGenerador

/-- Art. 243 CODA: otorgamiento de certificaciones o sellos verdes tras evaluación, seguimiento y monitoreo. -/
def selloVerdeOtorgableArt243
    (cumpleNormaYProduccionLimpia evaluacionSeguimientoMonitoreo : Bool) : Bool :=
  cumpleNormaYProduccionLimpia && evaluacionSeguimientoMonitoreo

/-- Art. 245 CODA: obligaciones de producción más limpia, eficiencia energética y minimización. -/
def obligacionesProduccionLimpiaCumplidasArt245
    (incorporaNormasPrevencion optimizaEnergiaYMaterias minimizaCargasYDesechos : Bool) : Bool :=
  incorporaNormasPrevencion && optimizaEnergiaYMaterias && minimizaCargasYDesechos

/-- Art. 246 CODA: armonización e implementación de criterios ambientales en compras públicas. -/
def compraPublicaSustentableArt246 (incorporaCriteriosAmbientales : Bool) : Bool :=
  incorporaCriteriosAmbientales

/-- Art. 249 CODA: priorización de grupos vulnerables, pobreza y ecosistemas en medidas climáticas. -/
def medidaClimaticaPriorizaVulnerablesArt249
    (priorizaGruposAtencionPrioritariaYVulnerables : Bool) : Bool :=
  priorizaGruposAtencionPrioritariaYVulnerables

/-- Art. 250 CODA: vigencia definida y actualización de instrumentos de gestión climática (ENCC, NDC). -/
def instrumentoClimaticoVigenteArt250
    (tienePeriodoDefinido requiereActualizacionPorTemporalidadOCiencia fueActualizado : Bool) : Bool :=
  tienePeriodoDefinido && (!requiereActualizacionPorTemporalidadOCiencia || fueActualizado)

/-- Art. 251 CODA: participación obligatoria y entrega oportuna de información al CICC y AAN. -/
def entidadPriorizadaEntregaInfoCICCArt251
    (esEntidadPriorizada entregoInfoOportunamente : Bool) : Bool :=
  !esEntidadPriorizada || entregoInfoOportunamente

/-- Art. 251.1 CODA: derecho a voto en el CICC (AAN con voto dirimente; GAD con voz territorial
    y voto únicamente en decisiones con competencias concurrentes). -/
def miembroCICCTieneVotoArt251_1
    (m : MiembroCICCArt251_1) (involucraCompetenciasConcurrentesGAD : Bool) : Bool :=
  match m with
  | .autoridadAmbientalNacionalPresidente => true
  | .ministerioSectorialNacional => true
  | .representanteGADProvincial => involucraCompetenciasConcurrentesGAD
  | .representanteGADMunicipalOMetropolitano => involucraCompetenciasConcurrentesGAD
  | .representanteGADParroquialRural => involucraCompetenciasConcurrentesGAD
  | .invitadoEspecializado => false

def presidenteTieneVotoDirimenteArt251_1 (m : MiembroCICCArt251_1) : Bool :=
  m == .autoridadAmbientalNacionalPresidente

/-- Art. 252 CODA: incorporación obligatoria de criterios de mitigación y adaptación en planificación y POT. -/
def planificacionIncorporaCambioClimaticoArt252
    (incorporaMitigacionYAdaptacion conformeNormasTecnicasAAN : Bool) : Bool :=
  incorporaMitigacionYAdaptacion && conformeNormasTecnicasAAN

/-- Art. 253 CODA: gestión de financiamiento climático bajo transparencia, trazabilidad, auditoría y control. -/
def gestionFinanciamientoClimaticoValidaArt253
    (transparenciaYTrazabilidad rendicionCuentasYControl : Bool) : Bool :=
  transparenciaYTrazabilidad && rendicionCuentasYControl

/-- Art. 253.1 CODA: autorización y prevención de doble contabilidad en instrumentos climáticos y de carbono. -/
def instrumentoCarbonoAutorizadoArt253_1
    (inst : InstrumentoCarbonoArt253_1)
    (compatibleNDC previeneDobleContabilidad cumpleSalvaguardas : Bool) : Bool :=
  match inst with
  | .enfoqueNoMercadoFinanciamientoYPagosResultados => cumpleSalvaguardas
  | _ => compatibleNDC && previeneDobleContabilidad && cumpleSalvaguardas

/-- Art. 253.2 CODA: salvaguardas climáticas obligatorias sin sustituir consulta previa o consentimiento. -/
def iniciativaClimaticaCumpleSalvaguardasArt253_2
    (cumpleSalvaguardasSocialesAmbientales afectaDerechosColectivos realizoConsultaOConsentimiento : Bool) : Bool :=
  cumpleSalvaguardasSocialesAmbientales && (!afectaDerechosColectivos || realizoConsultaOConsentimiento)

/-- Art. 253.3 CODA: iniciativas REDD+/uso del suelo/carbono azul sin apropiación de servicios ambientales
    y nulidad de validación estatal por instrumento privado aislado. -/
def iniciativaMitigacionSueloValidaArt253_3
    (registradaYAutorizadaAAN sinApropiacionServiciosNiCarbono cumpleSalvaguardasArt253_2 : Bool) : Bool :=
  registradaYAutorizadaAAN && sinApropiacionServiciosNiCarbono && cumpleSalvaguardasArt253_2

def certificadoPrivadoSoloValidaEstatalmenteArt253_3
    (cumplioRequisitosPreviosAnteAAN : Bool) : Bool :=
  cumplioRequisitosPreviosAnteAAN

/-- Art. 254 CODA: publicidad de la información del Registro Nacional de Cambio Climático salvo
    confidencialidad, seguridad, protección de datos personales o secreto comercial legítimo. -/
def infoRNCCAccesoPublicoPermitidoArt254
    (protegidaPorConfidencialidadSeguridadDatosOSecreto : Bool) : Bool :=
  !protegidaPorConfidencialidadSeguridadDatosOSecreto

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque03 (94/94 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-164", categoria := .regla_determinista, resumen := "Planificación obligatoria de prevención, reparación de pasivos e inventario en SUIA.", funcionesAsociadas := ["planificacionAmbientalGADCompletaArt164"] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Ejercicio de competencias ambientales de los GAD mediante acreditación de la AAN.", funcionesAsociadas := ["gadHabilitadoCompetenciaAmbientalArt165"] }
  , { unidadId := "art-166", categoria := .regla_derrotable, resumen := "Competencia exclusiva de la AAN con excepción de plantaciones y agroforestería productiva.", funcionesAsociadas := ["competenciaExclusivaAANArt166"] }
  , { unidadId := "art-167", categoria := .regla_determinista, resumen := "Reglas de competencia ambiental según nivel de gobierno promotor o empresa mixta.", funcionesAsociadas := ["determinarAutoridadPorPromotorArt167"] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Reglas territoriales de regulación ambiental según circunscripción y acreditación.", funcionesAsociadas := ["determinarAutoridadTerritorialArt168"] }
  , { unidadId := "art-169", categoria := .regla_determinista, resumen := "Criterios de resolución de conflictos de competencia entre autoridades acreditadas y AAN.", funcionesAsociadas := ["dirimenteConflictoCompetenciaArt169"] }
  , { unidadId := "art-170", categoria := .regla_determinista, resumen := "Tres condiciones obligatorias para acreditación de GAD ante el SUMA.", funcionesAsociadas := ["gadCumpleRequisitosAcreditacionArt170"] }
  , { unidadId := "art-171", categoria := .regla_derrotable, resumen := "Causales y motivación de suspensión de acreditación ambiental de GAD.", funcionesAsociadas := ["procedeSuspensionAcreditacionGADArt171"] }
  , { unidadId := "art-172", categoria := .regla_determinista, resumen := "Categorización de impacto en cuatro niveles y determinación automática en SUIA.", funcionesAsociadas := ["clasificarPermisoSUIABaseArt172"] }
  , { unidadId := "art-173", categoria := .regla_determinista, resumen := "Deber del operador de prevenir, evitar, reducir, eliminar impactos y restaurar afectaciones.", funcionesAsociadas := ["deberOperadorPrevencionYRestauracionArt173"] }
  , { unidadId := "art-174", categoria := .regla_determinista, resumen := "Catálogo de actividades actualizado por AAN según criterios técnicos.", funcionesAsociadas := ["catalogoActividadesActualizableArt174"] }
  , { unidadId := "art-175", categoria := .regla_determinista, resumen := "Certificado de intersección SUIA y coordinación obligatoria en zonas intangibles.", funcionesAsociadas := ["certificadoInterseccionSUIAValidoArt175"] }
  , { unidadId := "art-176", categoria := .regla_mixta, resumen := "Nueva regularización o estudio complementario por modificación o ampliación de proyecto.", funcionesAsociadas := ["procedimientoModificacionProyectoArt176"] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Incorporación inmediata de autorizaciones al SUIA y acceso público.", funcionesAsociadas := ["publicidadYRegistroAutorizacionArt177"] }
  , { unidadId := "art-178", categoria := .regla_determinista, resumen := "Exención de regularización en impacto no significativo y PMA específico en bajo impacto.", funcionesAsociadas := ["obligacionRegularizacionPorImpactoArt178"] }
  , { unidadId := "art-180", categoria := .regla_determinista, resumen := "Responsabilidad solidaria por veracidad de EsIA/PMA/auditoría y acreditación de consultores.", funcionesAsociadas := ["responsabilidadSolidariaConsultorYOperadorArt180"] }
  , { unidadId := "art-181", categoria := .regla_determinista, resumen := "Contenido obligatorio y carácter vinculante del Plan de Manejo Ambiental.", funcionesAsociadas := ["planManejoAmbientalCompletoArt181"] }
  , { unidadId := "art-182", categoria := .regla_derrotable, resumen := "Potestad motivada de la AAC de requerir modificaciones y actualizaciones al PMA.", funcionesAsociadas := ["requerimientoModificacionPMAValidoArt182"] }
  , { unidadId := "art-183", categoria := .regla_derrotable, resumen := "Seguro o garantía financiera en EsIA con exención pública por participación de 2/3.", funcionesAsociadas := ["numeradorParticipacionPublicaArt183", "denominadorParticipacionPublicaArt183", "exentoGarantiaFinancieraArt183", "garantiaFinancieraEsIAValidaArt183"] }
  , { unidadId := "art-185", categoria := .regla_determinista, resumen := "Pago por servicios administrativos, emisión, notificación y registro público en SUIA.", funcionesAsociadas := ["emisionYRegistroAutorizacionArt185"] }
  , { unidadId := "art-186", categoria := .regla_determinista, resumen := "Ejecución y control previo de planes de cierre, abandono y restauración.", funcionesAsociadas := ["aprobacionCierreYAbandonoArt186"] }
  , { unidadId := "art-187", categoria := .regla_determinista, resumen := "Suspensión inmediata por afectación ambiental y plazo máximo de 10 días para levantamiento.", funcionesAsociadas := ["plazoLevantamientoSuspensionDiasArt187", "levantamientoSuspensionEnPlazoArt187"] }
  , { unidadId := "art-188", categoria := .regla_determinista, resumen := "Revocatoria del permiso ambiental por 2 reiteraciones de no conformidades mayores.", funcionesAsociadas := ["umbralNoConformidadesRevocatoriaArt188", "procedeRevocatoriaPermisoArt188"] }
  , { unidadId := "art-189", categoria := .regla_derrotable, resumen := "Prohibición de operar tras revocatoria salvo cierre/reparación hasta nueva regularización.", funcionesAsociadas := ["actividadPermitidaTrasRevocatoriaArt189"] }
  , { unidadId := "art-190", categoria := .estandar_abierto { unidadId := "art-190", conceptoIndeterminado := "Protección de dinámicas poblacionales, ciclos vitales, estructura y procesos evolutivos sin impedir restauración", motivoAbstencion := "Estándar ecológico cualitativo dependiente de la capacidad de resiliencia de cada ecosistema.", autoridadInterprete := "Autoridad Ambiental Nacional" }, resumen := "Estándar abierto sobre conservación de dinámicas ecosistémicas y ciclos vitales.", funcionesAsociadas := [] }
  , { unidadId := "art-191", categoria := .regla_determinista, resumen := "Monitoreo periódico de calidad del aire, agua y suelo e investigación de contaminación.", funcionesAsociadas := ["monitoreoCalidadAmbientalArt191"] }
  , { unidadId := "art-192", categoria := .estandar_abierto { unidadId := "art-192", conceptoIndeterminado := "Armonía de obras civiles con el entorno y minimización de impactos visuales o al paisaje", motivoAbstencion := "Estándar estético y paisajístico cualitativo sin parámetro métrico uniforme en la ley.", autoridadInterprete := "Gobiernos Autónomos Descentralizados Competentes" }, resumen := "Estándar abierto de control paisajístico y armonía visual de obras civiles.", funcionesAsociadas := [] }
  , { unidadId := "art-193", categoria := .regla_determinista, resumen := "Evaluaciones adicionales obligatorias para fuentes de olores ofensivos o contaminantes peligrosos.", funcionesAsociadas := ["evaluacionAdicionalEmisionesPeligrosasArt193"] }
  , { unidadId := "art-194", categoria := .regla_determinista, resumen := "Control técnico y difusión pública de contaminación por ruido y vibraciones.", funcionesAsociadas := ["controlContaminacionAcusticaArt194"] }
  , { unidadId := "art-195", categoria := .regla_determinista, resumen := "Control técnico de contaminación por radiaciones ionizantes y no ionizantes.", funcionesAsociadas := ["controlRadiacionesReguladoArt195"] }
  , { unidadId := "art-196", categoria := .regla_derrotable, resumen := "Alcantarillado municipal, tratamiento de aguas residuales y condiciones de reúso o descarga.", funcionesAsociadas := ["gestionAguasResidualesValidaArt196"] }
  , { unidadId := "art-197", categoria := .regla_derrotable, resumen := "Regulación y restricción de actividades erosivas en altas pendientes y bordes hídricos.", funcionesAsociadas := ["actividadSueloVulnerableReguladaArt197"] }
  , { unidadId := "art-198", categoria := .regla_determinista, resumen := "Seguimiento y monitoreo de la calidad ambiental mediante análisis de sedimentos.", funcionesAsociadas := ["monitoreoSedimentosConformeArt198"] }
  , { unidadId := "art-199", categoria := .no_operativa, resumen := "Objeto declarativo de las acciones de control y seguimiento de la calidad ambiental.", funcionesAsociadas := [] }
  , { unidadId := "art-200", categoria := .regla_determinista, resumen := "Control universal de actividades y sanción por omisión de regularización sin eximir reparación.", funcionesAsociadas := ["sujetoAControlYSancionSinRegularizarArt200"] }
  , { unidadId := "art-201", categoria := .definicion, resumen := "Catálogo de los siete mecanismos de control y seguimiento ambiental.", funcionesAsociadas := ["MecanismoControlAmbientalArt201"] }
  , { unidadId := "art-202", categoria := .regla_determinista, resumen := "Participación ciudadana y facultad universal de denunciar incumplimientos ambientales.", funcionesAsociadas := ["denunciaCiudadanaAdmisibleArt202"] }
  , { unidadId := "art-203", categoria := .regla_determinista, resumen := "Inspecciones sin notificación previa, apoyo de Fuerza Pública y deber de colaboración.", funcionesAsociadas := ["inspeccionSinPreavisoValidaArt203"] }
  , { unidadId := "art-204", categoria := .definicion, resumen := "Definición de los dos objetivos de las auditorías ambientales.", funcionesAsociadas := ["ObjetivoAuditoriaAmbientalArt204"] }
  , { unidadId := "art-205", categoria := .regla_determinista, resumen := "Presentación de auditorías ambientales e inspecciones aleatorias de verificación.", funcionesAsociadas := ["verificacionAuditoriaAmbientalArt205"] }
  , { unidadId := "art-206", categoria := .regla_determinista, resumen := "Prohibición de conflicto de interés en consultores y servidores de la AAC para auditorías.", funcionesAsociadas := ["auditorAmbientalHabilitadoArt206"] }
  , { unidadId := "art-207", categoria := .regla_determinista, resumen := "Revisión de auditoría ambiental y aprobación inmediata por silencio positivo ante mora de la AAC.", funcionesAsociadas := ["resultadoRevisionAuditoriaArt207"] }
  , { unidadId := "art-208", categoria := .regla_determinista, resumen := "Monitoreo de emisiones/descargas a costo del operador y publicidad en SUIA y Agua.", funcionesAsociadas := ["monitoreoOperadorYPublicidadArt208"] }
  , { unidadId := "art-209", categoria := .regla_derrotable, resumen := "Prelación de laboratorios acreditados ante el SAE, designación nacional o acreditación internacional.", funcionesAsociadas := ["laboratorioAnalisisHabilitadoArt209"] }
  , { unidadId := "art-210", categoria := .regla_derrotable, resumen := "Requisitos de muestreo e informe al operador, con excepción de presencia en oficio o denuncia.", funcionesAsociadas := ["tomaMuestrasValidaArt210"] }
  , { unidadId := "art-211", categoria := .regla_determinista, resumen := "Rectoría de sustancias químicas, priorización de restringidas y entrega obligatoria de información.", funcionesAsociadas := ["gestionSustanciasQuimicasRectoriaArt211"] }
  , { unidadId := "art-212", categoria := .definicion, resumen := "Definición de las seis fases de gestión de sustancias químicas.", funcionesAsociadas := ["FaseSustanciaQuimicaArt212"] }
  , { unidadId := "art-213", categoria := .regla_determinista, resumen := "Autorización obligatoria de sustancias químicas y prohibición de trámite aduanero sin ella.", funcionesAsociadas := ["tramiteAduaneroSustanciaQuimicaHabilitadoArt213"] }
  , { unidadId := "art-214", categoria := .regla_determinista, resumen := "Publicación y actualización de listados nacionales priorizando sustancias peligrosas y restringidas.", funcionesAsociadas := ["listadoPublicoSustanciasQuimicasArt214"] }
  , { unidadId := "art-215", categoria := .regla_derrotable, resumen := "Restricción o prohibición de sustancia química ante certidumbre científica de daño y análisis de sustitución.", funcionesAsociadas := ["restriccionSustanciaPorCertidumbreArt215"] }
  , { unidadId := "art-216", categoria := .regla_determinista, resumen := "Responsabilidad solidaria de actores de cadena química y por omitir verificar autorización.", funcionesAsociadas := ["responsableSolidarioIncidenteQuimicoArt216"] }
  , { unidadId := "art-217", categoria := .regla_determinista, resumen := "Responsabilidad Extendida del Productor (REP) y PGI para sustancias químicas.", funcionesAsociadas := ["cumpleREPSustanciasQuimicasArt217"] }
  , { unidadId := "art-218", categoria := .regla_determinista, resumen := "Publicidad obligatoria de información de seguridad y riesgos durante todo el ciclo de vida.", funcionesAsociadas := ["infoCicloVidaQuimicoDisponibleArt218"] }
  , { unidadId := "art-219", categoria := .regla_determinista, resumen := "Autorización de sustancias peligrosas y prohibición de contacto con alimentos, medicina y vestimenta.", funcionesAsociadas := ["manejoYNoContactoSustanciaPeligrosaArt219"] }
  , { unidadId := "art-220", categoria := .regla_determinista, resumen := "Regulación ambiental de mezclas, productos y materiales con sustancias químicas peligrosas.", funcionesAsociadas := ["gestionMezclaQuimicaPeligrosaArt220"] }
  , { unidadId := "art-221", categoria := .regla_determinista, resumen := "Prohibición de abastecer sustancias químicas a quien requiera autorización y carezca de ella.", funcionesAsociadas := ["abastecimientoSustanciaQuimicaPermitidoArt221"] }
  , { unidadId := "art-222", categoria := .regla_derrotable, resumen := "Prohibición de importar contaminantes orgánicos persistentes (COP) salvo estándar analítico.", funcionesAsociadas := ["importacionCOPPermitidaArt222"] }
  , { unidadId := "art-223", categoria := .regla_determinista, resumen := "Ilicitud de movimiento nacional o internacional de sustancias químicas sin autorizaciones.", funcionesAsociadas := ["movimientoSustanciaQuimicaLicitoArt223"] }
  , { unidadId := "art-224", categoria := .no_operativa, resumen := "Declaración de tutela estatal de la gestión integral de residuos y desechos bajo el SUMA.", funcionesAsociadas := [] }
  , { unidadId := "art-225", categoria := .regla_determinista, resumen := "Doce políticas generales obligatorias de gestión integral de residuos y desechos.", funcionesAsociadas := ["politicaResiduosCumplidaArt225"] }
  , { unidadId := "art-226", categoria := .regla_derrotable, resumen := "Jerarquización en cinco niveles y restricción de disposición final solo a lo no aprovechable.", funcionesAsociadas := ["disposicionFinalPermitidaArt226"] }
  , { unidadId := "art-227", categoria := .regla_derrotable, resumen := "Prohibición general de importar residuos salvo triple condición para no peligrosos y especiales.", funcionesAsociadas := ["importacionResiduosPermitidaArt227"] }
  , { unidadId := "art-228", categoria := .no_operativa, resumen := "Alineamiento programático de gestión de residuos sólidos no peligrosos a la política nacional.", funcionesAsociadas := [] }
  , { unidadId := "art-229", categoria := .no_operativa, resumen := "Principio preventivo y remisión de fases de residuos sólidos no peligrosos a la AAN.", funcionesAsociadas := [] }
  , { unidadId := "art-230", categoria := .regla_determinista, resumen := "Obligación de los GAD municipales/metropolitanos de proveer infraestructura de residuos.", funcionesAsociadas := ["infraestructuraResiduosMunicipalArt230"] }
  , { unidadId := "art-231", categoria := .regla_determinista, resumen := "Distribución de responsabilidades de cinco actores en residuos sólidos no peligrosos.", funcionesAsociadas := ["responsabilidadActorResiduosArt231"] }
  , { unidadId := "art-232", categoria := .no_operativa, resumen := "Promoción de formalización y asociación de recicladores en la economía popular y solidaria.", funcionesAsociadas := [] }
  , { unidadId := "art-233", categoria := .regla_determinista, resumen := "Aplicación de REP y aprobación de PGI sobre residuos no peligrosos, peligrosos y especiales.", funcionesAsociadas := ["cumpleREPResiduosArt233"] }
  , { unidadId := "art-234", categoria := .regla_determinista, resumen := "Regulación específica AAN sobre movimiento transfronterizo de residuos sólidos no peligrosos.", funcionesAsociadas := ["movimientoTransfronterizoNoPeligrosoValidoArt234"] }
  , { unidadId := "art-235", categoria := .regla_determinista, resumen := "Rectoría de AAN y cumplimiento de convenios internacionales en residuos peligrosos y especiales.", funcionesAsociadas := ["gestionResiduoPeligrosoConformeConveniosArt235"] }
  , { unidadId := "art-236", categoria := .no_operativa, resumen := "Remisión de definición de fases de residuos peligrosos y especiales a la AAN.", funcionesAsociadas := [] }
  , { unidadId := "art-237", categoria := .regla_determinista, resumen := "Autorización administrativa obligatoria para generadores, gestores y transferencia entre fases.", funcionesAsociadas := ["transferenciaResiduoPeligrosoValidaArt237"] }
  , { unidadId := "art-238", categoria := .regla_determinista, resumen := "Responsabilidad integral del generador y solidaria con contratistas y por omitir verificación.", funcionesAsociadas := ["responsableSolidarioResiduosPeligrososArt238"] }
  , { unidadId := "art-239", categoria := .regla_determinista, resumen := "Definición municipal de rutas de transporte de residuos peligrosos y control transfronterizo.", funcionesAsociadas := ["transporteYRutaResiduoPeligrosoValidoArt239"] }
  , { unidadId := "art-240", categoria := .regla_determinista, resumen := "Presentación previa obligatoria de PGI y justificación técnica para importar residuos especiales.", funcionesAsociadas := ["importacionResiduosEspecialesPGIArt240"] }
  , { unidadId := "art-241", categoria := .regla_determinista, resumen := "Cuatro causales de tráfico ilícito transfronterizo de residuos peligrosos y especiales.", funcionesAsociadas := ["esTraficoIlicitoResiduosArt241"] }
  , { unidadId := "art-242", categoria := .regla_determinista, resumen := "Combate interinstitucional y devolución al origen a costo del exportador o generador.", funcionesAsociadas := ["devolucionTraficoIlicitoACostoInfractorArt242"] }
  , { unidadId := "art-243", categoria := .regla_determinista, resumen := "Reconocimiento de producción más limpia mediante certificaciones o sellos verdes.", funcionesAsociadas := ["selloVerdeOtorgableArt243"] }
  , { unidadId := "art-244", categoria := .no_operativa, resumen := "Mandato programático de tecnologías limpias y buenas prácticas en el sector público.", funcionesAsociadas := [] }
  , { unidadId := "art-245", categoria := .regla_determinista, resumen := "Diez obligaciones de producción más limpia, eficiencia energética y minimización de desechos.", funcionesAsociadas := ["obligacionesProduccionLimpiaCumplidasArt245"] }
  , { unidadId := "art-246", categoria := .regla_determinista, resumen := "Incorporación obligatoria de criterios ambientales en procedimientos de compras públicas.", funcionesAsociadas := ["compraPublicaSustentableArt246"] }
  , { unidadId := "art-247", categoria := .no_operativa, resumen := "Objeto del Libro Cuarto sobre Cambio Climático y responsabilidades comunes pero diferenciadas.", funcionesAsociadas := [] }
  , { unidadId := "art-248", categoria := .no_operativa, resumen := "Doce fines teleológicos del Estado en materia de cambio climático.", funcionesAsociadas := [] }
  , { unidadId := "art-249", categoria := .regla_determinista, resumen := "Priorización obligatoria de grupos vulnerables y en situación de riesgo en acciones climáticas.", funcionesAsociadas := ["medidaClimaticaPriorizaVulnerablesArt249"] }
  , { unidadId := "art-250", categoria := .regla_determinista, resumen := "Temporalidad definida y actualización periódica de ENCC, NDC e instrumentos climáticos.", funcionesAsociadas := ["instrumentoClimaticoVigenteArt250"] }
  , { unidadId := "art-251", categoria := .regla_determinista, resumen := "Institución del Comité Interinstitucional de Cambio Climático y entrega obligatoria de información.", funcionesAsociadas := ["entidadPriorizadaEntregaInfoCICCArt251"] }
  , { unidadId := "art-251-1", categoria := .regla_derrotable, resumen := "Conformación del CICC, voto dirimente de la AAN y régimen de voz y voto de los GAD.", funcionesAsociadas := ["miembroCICCTieneVotoArt251_1", "presidenteTieneVotoDirimenteArt251_1"] }
  , { unidadId := "art-251-2", categoria := .definicion, resumen := "Catálogo de diez atribuciones del Comité Interinstitucional de Cambio Climático.", funcionesAsociadas := ["AtribucionCICCArt251_2"] }
  , { unidadId := "art-252", categoria := .regla_determinista, resumen := "Incorporación obligatoria de criterios de mitigación y adaptación en planificación y POT.", funcionesAsociadas := ["planificacionIncorporaCambioClimaticoArt252"] }
  , { unidadId := "art-253", categoria := .regla_determinista, resumen := "Financiamiento climático bajo principios de transparencia, trazabilidad, auditoría y control.", funcionesAsociadas := ["gestionFinanciamientoClimaticoValidaArt253"] }
  , { unidadId := "art-253-1", categoria := .regla_determinista, resumen := "Mercados de carbono regulados/voluntarios, enfoques cooperativos y de no mercado con prevención de doble contabilidad.", funcionesAsociadas := ["instrumentoCarbonoAutorizadoArt253_1"] }
  , { unidadId := "art-253-2", categoria := .regla_derrotable, resumen := "Salvaguardas ambientales y sociales sin sustituir consulta previa, libre e informada o consentimiento.", funcionesAsociadas := ["iniciativaClimaticaCumpleSalvaguardasArt253_2"] }
  , { unidadId := "art-253-3", categoria := .regla_derrotable, resumen := "Iniciativas REDD+ y carbono azul sin apropiación de servicios ambientales ni validación privada aislada.", funcionesAsociadas := ["iniciativaMitigacionSueloValidaArt253_3", "certificadoPrivadoSoloValidaEstatalmenteArt253_3"] }
  , { unidadId := "art-254", categoria := .regla_derrotable, resumen := "Registro Nacional de Cambio Climático público con excepciones constitucionales de reserva.", funcionesAsociadas := ["infoRNCCAccesoPublicoPermitidoArt254"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coda_b3_levantamiento_suspension_supera_10_dias_invalido_art187 :
    ∀ (d : Dias) (inf insp : Bool),
      d.valor > 10 →
      levantamientoSuspensionEnPlazoArt187 inf insp d = false := by
  intro d inf insp hd
  unfold levantamientoSuspensionEnPlazoArt187 plazoLevantamientoSuspensionDiasArt187
  cases inf <;> cases insp
  · rfl
  · rfl
  · rfl
  · simp only [Bool.true_and, decide_eq_false_iff_not, Nat.not_le]
    exact hd

theorem thm_coda_b3_revocatoria_desde_dos_reiteraciones_sin_correctivos_art188 :
    ∀ (n : Nat),
      n ≥ 2 →
      procedeRevocatoriaPermisoArt188 n false = true := by
  intro n hn
  unfold procedeRevocatoriaPermisoArt188 umbralNoConformidadesRevocatoriaArt188
  simp only [Bool.not_false, Bool.true_and, decide_eq_true_eq]
  exact hn

theorem thm_coda_b3_entidad_publica_siempre_exenta_garantia_art183 :
    ∀ (req : Bool) (cp ct : Nat) (pol : Bool),
      garantiaFinancieraEsIAValidaArt183 req true cp ct pol = true := by
  intro req cp ct pol
  unfold garantiaFinancieraEsIAValidaArt183 exentoGarantiaFinancieraArt183
  cases req <;> simp

theorem thm_coda_b3_exencion_garantia_empresa_publica_dos_tercios_art183 :
    ∀ (cp ct : Nat),
      ct > 0 →
      cp * 3 ≥ ct * 2 →
      exentoGarantiaFinancieraArt183 false cp ct = true := by
  intro cp ct hct hratio
  unfold exentoGarantiaFinancieraArt183 numeradorParticipacionPublicaArt183 denominadorParticipacionPublicaArt183
  simp only [Bool.false_or, Bool.and_eq_true, decide_eq_true_eq]
  exact ⟨hct, hratio⟩

theorem thm_coda_b3_contacto_sustancia_peligrosa_con_alimentos_prohibido_art219 :
    ∀ (aut : Bool),
      manejoYNoContactoSustanciaPeligrosaArt219 aut true = false := by
  intro aut
  cases aut <;> rfl

theorem thm_coda_b3_importacion_residuos_prohibida_si_no_son_especiales_art227 :
    ∀ (apr cap ago : Bool),
      importacionResiduosPermitidaArt227 false apr cap ago = false := by
  intro apr cap ago
  rfl

theorem thm_coda_b3_auditor_dependiente_aac_inhabilitado_art206 :
    ∀ (mismo insitu : Bool),
      auditorAmbientalHabilitadoArt206 mismo true insitu = false := by
  intro mismo insitu
  cases mismo <;> rfl

theorem thm_coda_b3_silencio_positivo_auditoria_prevalece_art207 :
    ∀ (inf : Option EstadoRevisionAuditoriaArt207),
      resultadoRevisionAuditoriaArt207 true inf = .aprobadaPorSilencioPositivo := by
  intro inf
  rfl

theorem thm_coda_b3_certificado_privado_aislado_no_valida_carbono_art253_3 :
    certificadoPrivadoSoloValidaEstatalmenteArt253_3 false = false := by
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    planificacionAmbientalGADCompletaArt164 true true = true ∧
    planificacionAmbientalGADCompletaArt164 true false = false ∧
    gadHabilitadoCompetenciaAmbientalArt165 true = true ∧
    gadHabilitadoCompetenciaAmbientalArt165 false = false ∧
    competenciaExclusivaAANArt166 .snapZonaIntangibleOPatrimonioForestal false = true ∧
    competenciaExclusivaAANArt166 .snapZonaIntangibleOPatrimonioForestal true = false ∧
    determinarAutoridadPorPromotorArt167 .juntaParroquial true true = .gadMunicipalOMetropolitanoAcreditado ∧
    determinarAutoridadPorPromotorArt167 .juntaParroquial false false = .autoridadAmbientalNacional ∧
    determinarAutoridadPorPromotorArt167 .gadProvincial true true = .autoridadAmbientalNacional ∧
    determinarAutoridadTerritorialArt168 .cantonal false true false = .gadProvincialAcreditado ∧
    determinarAutoridadTerritorialArt168 .masDeUnaCircunscripcionProvincial true true true = .autoridadAmbientalNacional ∧
    dirimenteConflictoCompetenciaArt169 true false = "organismo-tecnico-sistema-nacional-competencias" ∧
    dirimenteConflictoCompetenciaArt169 false false = "autoridad-ambiental-nacional" ∧
    gadCumpleRequisitosAcreditacionArt170 true true true = true ∧
    gadCumpleRequisitosAcreditacionArt170 true false true = false ∧
    procedeSuspensionAcreditacionGADArt171 (some .incumplimientoPlanDeAccion) true = true ∧
    procedeSuspensionAcreditacionGADArt171 none true = false ∧
    clasificarPermisoSUIABaseArt172 .noSignificativo = .sinRegularizacionGuiaBuenasPracticas ∧
    clasificarPermisoSUIABaseArt172 .alto = .licenciaConEstudioImpactoAmbiental ∧
    deberOperadorPrevencionYRestauracionArt173 true true = true ∧
    deberOperadorPrevencionYRestauracionArt173 true false = false ∧
    catalogoActividadesActualizableArt174 true true = true ∧
    catalogoActividadesActualizableArt174 false true = false ∧
    certificadoInterseccionSUIAValidoArt175 true true true = true ∧
    certificadoInterseccionSUIAValidoArt175 true true false = false := by
  decide

example :
    procedimientoModificacionProyectoArt176 false false 10 10 false false = .estudioComplementario ∧
    procedimientoModificacionProyectoArt176 false false 11 10 false false = .nuevaRegularizacionCompleta ∧
    publicidadYRegistroAutorizacionArt177 true true = true ∧
    publicidadYRegistroAutorizacionArt177 true false = false ∧
    obligacionRegularizacionPorImpactoArt178 .noSignificativo false = true ∧
    obligacionRegularizacionPorImpactoArt178 .bajo false = false ∧
    responsabilidadSolidariaConsultorYOperadorArt180 true true = true ∧
    responsabilidadSolidariaConsultorYOperadorArt180 false true = false ∧
    planManejoAmbientalCompletoArt181 true true true = true ∧
    planManejoAmbientalCompletoArt181 true false true = false ∧
    requerimientoModificacionPMAValidoArt182 true true = true ∧
    requerimientoModificacionPMAValidoArt182 true false = false ∧
    exentoGarantiaFinancieraArt183 false 1 3 = false ∧
    exentoGarantiaFinancieraArt183 false 2 3 = true ∧
    exentoGarantiaFinancieraArt183 false 3 3 = true ∧
    exentoGarantiaFinancieraArt183 false 3 5 = false ∧
    exentoGarantiaFinancieraArt183 false 4 6 = true ∧
    exentoGarantiaFinancieraArt183 false 7 10 = true ∧
    exentoGarantiaFinancieraArt183 false 2 0 = false ∧
    garantiaFinancieraEsIAValidaArt183 true false 1 3 false = false ∧
    garantiaFinancieraEsIAValidaArt183 true false 2 3 false = true ∧
    garantiaFinancieraEsIAValidaArt183 true false 1 3 true = true := by
  decide

example :
    emisionYRegistroAutorizacionArt185 true true true = true ∧
    emisionYRegistroAutorizacionArt185 true false true = false ∧
    aprobacionCierreYAbandonoArt186 true true true = true ∧
    aprobacionCierreYAbandonoArt186 true true false = false ∧
    levantamientoSuspensionEnPlazoArt187 true true ⟨9⟩ = true ∧
    levantamientoSuspensionEnPlazoArt187 true true ⟨10⟩ = true ∧
    levantamientoSuspensionEnPlazoArt187 true true ⟨11⟩ = false ∧
    procedeRevocatoriaPermisoArt188 1 false = false ∧
    procedeRevocatoriaPermisoArt188 2 false = true ∧
    procedeRevocatoriaPermisoArt188 3 false = true ∧
    procedeRevocatoriaPermisoArt188 2 true = false ∧
    actividadPermitidaTrasRevocatoriaArt189 true false = true ∧
    actividadPermitidaTrasRevocatoriaArt189 false false = false ∧
    monitoreoCalidadAmbientalArt191 true true = true ∧
    monitoreoCalidadAmbientalArt191 true false = false ∧
    evaluacionAdicionalEmisionesPeligrosasArt193 true true = true ∧
    evaluacionAdicionalEmisionesPeligrosasArt193 true false = false ∧
    controlContaminacionAcusticaArt194 true true = true ∧
    controlContaminacionAcusticaArt194 false true = false ∧
    controlRadiacionesReguladoArt195 true = true ∧
    controlRadiacionesReguladoArt195 false = false ∧
    gestionAguasResidualesValidaArt196 false true true false = true ∧
    gestionAguasResidualesValidaArt196 false true false false = false ∧
    actividadSueloVulnerableReguladaArt197 true false false = false ∧
    actividadSueloVulnerableReguladaArt197 true false true = true ∧
    monitoreoSedimentosConformeArt198 true = true ∧
    monitoreoSedimentosConformeArt198 false = false := by
  decide

example :
    sujetoAControlYSancionSinRegularizarArt200 true false = true ∧
    sujetoAControlYSancionSinRegularizarArt200 true true = false ∧
    denunciaCiudadanaAdmisibleArt202 true = true ∧
    denunciaCiudadanaAdmisibleArt202 false = false ∧
    inspeccionSinPreavisoValidaArt203 true true true = true ∧
    inspeccionSinPreavisoValidaArt203 true true false = false ∧
    verificacionAuditoriaAmbientalArt205 true true = true ∧
    verificacionAuditoriaAmbientalArt205 false true = false ∧
    auditorAmbientalHabilitadoArt206 false false true = true ∧
    auditorAmbientalHabilitadoArt206 true false true = false ∧
    resultadoRevisionAuditoriaArt207 false (some .observada) = .observada ∧
    resultadoRevisionAuditoriaArt207 true (some .rechazada) = .aprobadaPorSilencioPositivo ∧
    monitoreoOperadorYPublicidadArt208 true true = true ∧
    monitoreoOperadorYPublicidadArt208 true false = false ∧
    laboratorioAnalisisHabilitadoArt209 .acreditadoInternacional true true = false ∧
    laboratorioAnalisisHabilitadoArt209 .acreditadoInternacional false false = true ∧
    tomaMuestrasValidaArt210 true false true true = true ∧
    tomaMuestrasValidaArt210 false false true true = false ∧
    gestionSustanciasQuimicasRectoriaArt211 true true = true ∧
    gestionSustanciasQuimicasRectoriaArt211 true false = false ∧
    tramiteAduaneroSustanciaQuimicaHabilitadoArt213 true true = true ∧
    tramiteAduaneroSustanciaQuimicaHabilitadoArt213 true false = false ∧
    listadoPublicoSustanciasQuimicasArt214 true true = true ∧
    listadoPublicoSustanciasQuimicasArt214 false true = false ∧
    restriccionSustanciaPorCertidumbreArt215 true true = true ∧
    restriccionSustanciaPorCertidumbreArt215 true false = false ∧
    responsableSolidarioIncidenteQuimicoArt216 false false true = true ∧
    responsableSolidarioIncidenteQuimicoArt216 false false false = false := by
  decide

example :
    cumpleREPSustanciasQuimicasArt217 true true = true ∧
    cumpleREPSustanciasQuimicasArt217 true false = false ∧
    infoCicloVidaQuimicoDisponibleArt218 true = true ∧
    infoCicloVidaQuimicoDisponibleArt218 false = false ∧
    manejoYNoContactoSustanciaPeligrosaArt219 true false = true ∧
    manejoYNoContactoSustanciaPeligrosaArt219 true true = false ∧
    gestionMezclaQuimicaPeligrosaArt220 true = true ∧
    gestionMezclaQuimicaPeligrosaArt220 false = false ∧
    abastecimientoSustanciaQuimicaPermitidoArt221 true true = true ∧
    abastecimientoSustanciaQuimicaPermitidoArt221 true false = false ∧
    importacionCOPPermitidaArt222 true true = true ∧
    importacionCOPPermitidaArt222 false true = false ∧
    movimientoSustanciaQuimicaLicitoArt223 true = true ∧
    movimientoSustanciaQuimicaLicitoArt223 false = false ∧
    politicaResiduosCumplidaArt225 true true true = true ∧
    politicaResiduosCumplidaArt225 true false true = false ∧
    disposicionFinalPermitidaArt226 .disposicionFinal false = true ∧
    disposicionFinalPermitidaArt226 .disposicionFinal true = false ∧
    importacionResiduosPermitidaArt227 true true true true = true ∧
    importacionResiduosPermitidaArt227 true true true false = false ∧
    infraestructuraResiduosMunicipalArt230 true true = true ∧
    infraestructuraResiduosMunicipalArt230 false true = false ∧
    responsabilidadActorResiduosArt231 .gadMunicipalOMetropolitano true = true ∧
    responsabilidadActorResiduosArt231 .generadorResiduos false = false ∧
    cumpleREPResiduosArt233 true true = true ∧
    cumpleREPResiduosArt233 true false = false ∧
    movimientoTransfronterizoNoPeligrosoValidoArt234 true = true ∧
    movimientoTransfronterizoNoPeligrosoValidoArt234 false = false := by
  decide

example :
    gestionResiduoPeligrosoConformeConveniosArt235 true true = true ∧
    gestionResiduoPeligrosoConformeConveniosArt235 true false = false ∧
    transferenciaResiduoPeligrosoValidaArt237 true true true = true ∧
    transferenciaResiduoPeligrosoValidaArt237 true false true = false ∧
    responsableSolidarioResiduosPeligrososArt238 false false true = true ∧
    responsableSolidarioResiduosPeligrososArt238 false false false = false ∧
    transporteYRutaResiduoPeligrosoValidoArt239 true true = true ∧
    transporteYRutaResiduoPeligrosoValidoArt239 false true = false ∧
    importacionResiduosEspecialesPGIArt240 true true = true ∧
    importacionResiduosEspecialesPGIArt240 true false = false ∧
    esTraficoIlicitoResiduosArt241 (some .sinAutorizacionOIncumpliendola) = true ∧
    esTraficoIlicitoResiduosArt241 none = false ∧
    devolucionTraficoIlicitoACostoInfractorArt242 true true = true ∧
    devolucionTraficoIlicitoACostoInfractorArt242 true false = false ∧
    selloVerdeOtorgableArt243 true true = true ∧
    selloVerdeOtorgableArt243 true false = false ∧
    obligacionesProduccionLimpiaCumplidasArt245 true true true = true ∧
    obligacionesProduccionLimpiaCumplidasArt245 true false true = false ∧
    compraPublicaSustentableArt246 true = true ∧
    compraPublicaSustentableArt246 false = false ∧
    medidaClimaticaPriorizaVulnerablesArt249 true = true ∧
    medidaClimaticaPriorizaVulnerablesArt249 false = false ∧
    instrumentoClimaticoVigenteArt250 true true true = true ∧
    instrumentoClimaticoVigenteArt250 true true false = false ∧
    entidadPriorizadaEntregaInfoCICCArt251 true true = true ∧
    entidadPriorizadaEntregaInfoCICCArt251 true false = false ∧
    miembroCICCTieneVotoArt251_1 .representanteGADProvincial true = true ∧
    miembroCICCTieneVotoArt251_1 .representanteGADProvincial false = false ∧
    miembroCICCTieneVotoArt251_1 .invitadoEspecializado true = false ∧
    presidenteTieneVotoDirimenteArt251_1 .autoridadAmbientalNacionalPresidente = true ∧
    presidenteTieneVotoDirimenteArt251_1 .ministerioSectorialNacional = false ∧
    planificacionIncorporaCambioClimaticoArt252 true true = true ∧
    planificacionIncorporaCambioClimaticoArt252 true false = false ∧
    gestionFinanciamientoClimaticoValidaArt253 true true = true ∧
    gestionFinanciamientoClimaticoValidaArt253 false true = false ∧
    instrumentoCarbonoAutorizadoArt253_1 .mercadoCarbonoReguladoArt6París true true true = true ∧
    instrumentoCarbonoAutorizadoArt253_1 .mercadoCarbonoReguladoArt6París true false true = false ∧
    iniciativaClimaticaCumpleSalvaguardasArt253_2 true true true = true ∧
    iniciativaClimaticaCumpleSalvaguardasArt253_2 true true false = false ∧
    iniciativaMitigacionSueloValidaArt253_3 true true true = true ∧
    iniciativaMitigacionSueloValidaArt253_3 true false true = false ∧
    certificadoPrivadoSoloValidaEstatalmenteArt253_3 true = true ∧
    certificadoPrivadoSoloValidaEstatalmenteArt253_3 false = false ∧
    infoRNCCAccesoPublicoPermitidoArt254 false = true ∧
    infoRNCCAccesoPublicoPermitidoArt254 true = false := by
  decide

end LeyesEc.Fase7B.NivelA.CODA.Bloque03
