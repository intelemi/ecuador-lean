import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COESC.Bloque01

Formalización granular integral de las 89 unidades del Bloque01 del
**Código Orgánico de la Economía Social de los Conocimientos, Creatividad e Innovación (COESC)**
(`codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion`):
- Título Preliminar: Fines y principios de la economía social de los conocimientos (Arts. 3–4)
- Libro I: Sistema Nacional de Ciencia, Tecnología, Innovación y Saberes Ancestrales,
  SENESCYT, autoridad competente de derechos intelectuales (SENADI, requisitos 5 y 3 años),
  comités consultivos, comités de ética, espacios del conocimiento (ZEDES, parques, IPI
  con período de 5 años y PhD), SNI, becas, créditos educativos, ayudas económicas,
  régimen especial de facilidades de pago (tablas exactas de garantías Art. 32.2 y plazos
  hasta 240/360 meses Art. 32.4), cualificaciones profesionales y acceso digital (Arts. 5–40)
- Libro II: Investigación responsable, acreditación de investigadores (5 años, maestría/especialidad),
  Carrera del Investigador, financiamiento, contratación especial, ética, biodiversidad y
  recursos genéticos (Banco Nacional, participación estatal >= paritaria), innovación social
  (aceleración 2 años de renta, hábitat, desagregación y monitoreo) (Arts. 42–84)
- Libro III (Título I, Cap. I inicial): Principios generales de derechos intelectuales y
  tipología de bienes de propiedad intelectual (Arts. 85–90).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COESC.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion"
def codigoPadre : String := "COESC"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18"
  , "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26"
  , "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-32-1", "art-32-2"
  , "art-32-3", "art-32-4", "art-32-5", "art-32-6", "art-33", "art-34", "art-35", "art-36"
  , "art-37", "art-38", "art-39", "art-40", "art-42", "art-43", "art-44", "art-45"
  , "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53"
  , "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61"
  , "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70"
  , "art-71", "art-72", "art-73", "art-74", "art-76", "art-77", "art-78", "art-79"
  , "art-80", "art-82", "art-83", "art-84", "art-85", "art-86", "art-88", "art-89"
  , "art-90"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Art. 6 COESC: cinco categorías institucionales que integran el Sistema Nacional de CTISA. -/
inductive IntegranteSistemaCTISAArt6 where
  | organismoRectorYControl
  | autoridadDerechosIntelectuales
  | organismoConsultivoPlanificacion
  | actorGeneradorGestorConocimiento
  | organismoAseguradorEtica
  deriving DecidableEq, Repr, BEq

/-- Art. 8 COESC: atribuciones clave de la entidad rectora (SENESCYT). -/
inductive AtribucionEntidadRectoraArt8 where
  | politicaPublicaNacional
  | normativaObligatoriaSistema
  | dictamenPrevioZEDES
  | permisosInvestigacionBiodiversidad
  | designarTitularAutoridadDI
  | lineasPrevencionReclutamientoNNA
  deriving DecidableEq, Repr, BEq

/-- Art. 11 COESC: atribuciones de la autoridad competente en materia de derechos intelectuales. -/
inductive AtribucionAutoridadDIArt11 where
  | protegerYAdministrarRegistros
  | sustanciarPropiedadIndustrialYDI
  | sustanciarObtencionesVegetales
  | tramitarOposicionesYRecursos
  | observanciaAdministrativa
  | monitorearConocimientosTradicionales
  | alertarDuplicidadParaEPSYArtesanos
  | controlarCesionesForzosasSupermercados
  | aprobarTarifasArt251
  deriving DecidableEq, Repr, BEq

/-- Art. 13 COESC: funciones de los Comités Regionales Consultivos. -/
inductive FuncionComiteRegionalArt13 where
  | proponerPoliticasRegionales
  | proponerArticulacionEjecutiva
  | proponerArticulacionSectoresYPueblos
  | formularDirectricesPlanNacional
  deriving DecidableEq, Repr, BEq

/-- Art. 16 COESC: sanciones por inobservancia de protocolos éticos y del Código Ético Nacional. -/
inductive SancionEticaInvestigacionArt16 where
  | amonestacion
  | accionesCorrectivas
  | perdidaTotalOParcialBeneficios
  | suspensionAcreditacion
  | revocatoriaAcreditacion
  deriving DecidableEq, Repr, BEq

/-- Art. 18 COESC: espacios para el desarrollo del conocimiento y ecosistemas de innovación. -/
inductive TipoEspacioConocimientoArt18 where
  | zonaEspecialDesarrolloTecnologico
  | territorioInvestigacionYConocimiento
  | parqueCientificoTecnologico
  | parqueTecnoIndustrial
  | centroTransferenciaTecnologia
  | espacioEspontaneo
  deriving DecidableEq, Repr, BEq

/-- Art. 24 COESC: áreas estratégicas garantizadas de los Institutos Públicos de Investigación. -/
inductive AreaIPIArt24 where
  | saludPublica
  | biodiversidad
  | investigacionAgropecuaria
  | pesca
  | geologiaMineriaMetalurgia
  | eficienciaEnergeticaYRenovable
  | oceanografia
  | estudioEspacio
  | estudioPolarAntartico
  | cartografiaYGeografia
  | meteorologiaEHidrologia
  | estadisticasYCensos
  | patrimonioCultural
  deriving DecidableEq, Repr, BEq

/-- Art. 32.2 COESC: garantías requeridas según monto de capital para facilidades de pago. -/
inductive GarantiaFacilidadPagoArt32_2 where
  | sinGarantiaPorMontoCero
  | unaGarantiaPersonal
  | dosGarantiasPersonales
  | unaGarantiaReal
  deriving DecidableEq, Repr, BEq

/-- Art. 32.3 COESC: efectos jurídicos de la resolución que concede facilidades de pago. -/
structure EfectosConcesionFacilidadesArt32_3 where
  cobroEnCuotasPeriodicas : Bool
  sancionesSuspendidas : Bool
  inhabilidadesSuspendidas : Bool
  medidasCautelaresSuspendidas : Bool
  deriving DecidableEq, Repr, BEq

/-- Art. 52 COESC: régimen jurídico aplicable al personal vinculado a actividades de investigación. -/
inductive RegimenPersonalInvestigacionArt52 where
  | carreraInvestigadorCientifico
  | normativaPublicaGeneralSector
  | regimenLOESPersonalAcademico
  | codigoTrabajoOCivilPrivado
  deriving DecidableEq, Repr, BEq

/-- Art. 67 COESC: seis ámbitos mínimos del Código Ético Nacional. -/
inductive AmbitoCodigoEticoArt67 where
  | respetoVidaYBiodiversidad
  | consentimientoInformadoPersonas
  | consentimientoPrevioLibreInformadoPueblos
  | proteccionDerechosParticipes
  | proteccionDatosPersonales
  | respetoAnimalesExperimentacion
  deriving DecidableEq, Repr, BEq

/-- Art. 86 COESC: siete modalidades de titularidad de la propiedad intelectual. -/
inductive ModalidadPropiedadIntelectualArt86 where
  | publica
  | privada
  | comunitaria
  | estatal
  | asociativa
  | cooperativa
  | mixta
  deriving DecidableEq, Repr, BEq

/-- Art. 89 COESC: grandes ramas de la propiedad intelectual. -/
inductive RamaPropiedadIntelectualArt89 where
  | derechosAutorYConexos
  | propiedadIndustrial
  | obtencionesVegetales
  deriving DecidableEq, Repr, BEq

/-- Art. 90 COESC: tipología legal de cuatro categorías de bienes en propiedad intelectual. -/
inductive TipologiaBienPIArt90 where
  | bienesDerechosFundamentales
  | bienesSectoresEstrategicos
  | bienesBiodiversidadYConocimientosTradicionales
  | demasBienes
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes numéricas y funciones ejecutables puras
-- ============================================================================

/-- Art. 5 COESC: coordinación ejecutiva de política pública por SENESCYT. -/
def coordinacionPoliticaSistemaArt5 (coordinadoPorSENESCYT : Bool) : Bool :=
  coordinadoPorSENESCYT

/-- Art. 7 COESC: atribuciones rectoras, sancionatorias, coactivas y coordinación ancestral de SENESCYT. -/
def atribucionRectoraSENESCYTArt7
    (involucraConocimientosTradicionales coordinoConComunidadesPueblos : Bool) : Bool :=
  !involucraConocimientosTradicionales || coordinoConComunidadesPueblos

/-- Art. 8 num. 18 COESC: dictamen vinculante previo de SENESCYT para constituir ZEDES tecnológicas. -/
def dictamenPrevioZEDESValidoArt8 (cuentaDictamenVinculantePrevio : Bool) : Bool :=
  cuentaDictamenVinculantePrevio

/-- Art. 9 COESC: Plan Nacional elaborado por Comité Nacional con SENESCYT y aprobado por CNP. -/
def aprobacionPlanNacionalConocimientosArt9
    (elaboradoPorComiteYRecto aprobadoPorConsejoNacionalPlanificacion : Bool) : Bool :=
  elaboradoPorComiteYRecto && aprobadoPorConsejoNacionalPlanificacion

/-- Art. 10 COESC: mínimos legales para designación del titular de la autoridad de DI:
    título de cuarto nivel, ≥ 5 años en gestión o docencia universitaria afín y
    ≥ 3 años en nivel jerárquico superior público o equivalente privado. -/
def minExperienciaGestionDocenciaTitularDIArt10 : Anios := ⟨5⟩
def minExperienciaJerarquicoSuperiorTitularDIArt10 : Anios := ⟨3⟩

def requisitosTitularAutoridadDIArt10
    (tieneTituloCuartoNivelAfin : Bool)
    (aniosGestionODocenciaAfin aniosNivelJerarquicoSuperior : Anios) : Bool :=
  tieneTituloCuartoNivelAfin &&
  decide (aniosGestionODocenciaAfin.valor ≥ minExperienciaGestionDocenciaTitularDIArt10.valor) &&
  decide (aniosNivelJerarquicoSuperior.valor ≥ minExperienciaJerarquicoSuperiorTitularDIArt10.valor)

/-- Art. 11 num. 11 y 12 COESC: prohibición de obligar a proveedores EPS, artesanos, pequeños
    productores, microempresas o emprendimientos a ceder o enajenar DI a supermercados. -/
def exigenciaSupermercadoProveedorValidaArt11
    (esProveedorVulnerableOEPSEmprendimiento obligaCederOEnajenarDI : Bool) : Bool :=
  !(esProveedorVulnerableOEPSEmprendimiento && obligaCederOEnajenarDI)

/-- Art. 12 COESC: validez del órgano consultivo horizontal con participación multiactoral. -/
def organoConsultivoNacionalValidoArt12
    (incluyeAcademiaYSocioProductivo incluyeEstadoCulturaPueblosSociedad : Bool) : Bool :=
  incluyeAcademiaYSocioProductivo && incluyeEstadoCulturaPueblosSociedad

/-- Art. 13 COESC: actuación del Comité Regional Consultivo dentro de sus cuatro competencias. -/
def funcionComiteRegionalValidaArt13 (f : FuncionComiteRegionalArt13) (enAmbitoRegional : Bool) : Bool :=
  match f with
  | .proponerPoliticasRegionales => enAmbitoRegional
  | .proponerArticulacionEjecutiva => enAmbitoRegional
  | .proponerArticulacionSectoresYPueblos => enAmbitoRegional
  | .formularDirectricesPlanNacional => enAmbitoRegional

/-- Art. 14 COESC: entidad de investigación científica requiere acreditación según normativa rectora. -/
def entidadInvestigacionAcreditadaArt14 (acreditadaPorSENESCYT realizaInvestigacionODesarrollo : Bool) : Bool :=
  acreditadaPorSENESCYT && realizaInvestigacionODesarrollo

/-- Art. 15 COESC: academia de ciencias como persona jurídica privada sin fines de lucro reconocida. -/
def academiaCienciasValidaArt15 (esPrivadaSinFinesLucro promueveCienciaYVinculacion : Bool) : Bool :=
  esPrivadaSinFinesLucro && promueveCienciaYVinculacion

/-- Art. 16 COESC: competencia de la Comisión Nacional de Ética en investigación; excepción de
    Comités de Ética en Investigación en Seres Humanos bajo competencia exclusiva del MSP. -/
def competenciaComisionEticaArt16
    (esComiteInvestigacionSeresHumanos sancionProporcionalAGravedad : Bool) : Bool :=
  !esComiteInvestigacionSeresHumanos && sancionProporcionalAGravedad

/-- Art. 17 COESC: órgano institucional de ética aprueba protocolos y dirime conflictos internos,
    remitiendo investigaciones en seres humanos a normativa específica de la materia. -/
def organoInstitucionalEticaValidoArt17
    (expidioPoliticaYProtocolos cumpleNormaSeresHumanosSiAplica : Bool) : Bool :=
  expidioPoliticaYProtocolos && cumpleNormaSeresHumanosSiAplica

/-- Art. 18 COESC: espacios espontáneos para desarrollo del conocimiento requieren acreditación
    para poder acceder a financiamiento de fondos estatales. -/
def espacioEspontaneoAptoFondosArt18
    (tipo : TipoEspacioConocimientoArt18) (acreditadoBajoCOESC : Bool) : Bool :=
  match tipo with
  | .espacioEspontaneo => acreditadoBajoCOESC
  | _ => true

/-- Art. 19 COESC: ZEDES tecnológicas normadas por SENESCYT en coordinación productiva bajo COPCI. -/
def zedeTecnologicaValidaArt19
    (marcoCOPCI actividadesCientificasOTransferencia normadaPorSENESCYT : Bool) : Bool :=
  marcoCOPCI && actividadesCientificasOTransferencia && normadaPorSENESCYT

/-- Art. 20 COESC: territorios de investigación y conocimiento como sector privativo y estratégico
    del Estado, creados por Ley tras cumplir requisitos reglamentarios de SENESCYT. -/
def territorioInvestigacionValidoArt20
    (creadoPorLey cumplioRequisitosReglamentoSENESCYT : Bool) : Bool :=
  creadoPorLey && cumplioRequisitosReglamentoSENESCYT

/-- Art. 21 COESC: parque científico-tecnológico cumple soporte técnico, financiero e I+D+i. -/
def parqueCientificoTecnologicoValidoArt21
    (tieneTalentoInfraestructuraYFinanzas orientadoEmprendimientoTecnologico : Bool) : Bool :=
  tieneTalentoInfraestructuraYFinanzas && orientadoEmprendimientoTecnologico

/-- Art. 22 COESC: parque tecno-industrial orientado a manufactura intensiva en conocimiento. -/
def parqueTecnoIndustrialValidoArt22
    (tieneInfraestructuraYFinanzas manufacturaIntensivaConocimiento : Bool) : Bool :=
  tieneInfraestructuraYFinanzas && manufacturaIntensivaConocimiento

/-- Art. 23 COESC: centro de transferencia de tecnología orientado a aprovechamiento y prototipos. -/
def centroTransferenciaTecnologiaValidoArt23
    (creadoPorCentroIPIoIES orientadoDesagregacionYPrototipos : Bool) : Bool :=
  creadoPorCentroIPIoIES && orientadoDesagregacionYPrototipos

/-- Art. 24 COESC: instituto público de investigación con autonomía administrativa/financiera y
    funcionamiento permanente en áreas estratégicas. -/
def institutoPublicoInvestigacionValidoArt24
    (_area : AreaIPIArt24) (tieneAutonomiaAdminFinanciera estructuraInvestigacion : Bool) : Bool :=
  tieneAutonomiaAdminFinanciera && estructuraInvestigacion

/-- Art. 25 COESC: Director Ejecutivo de IPI designado por período de `5` años (reelegible),
    con PhD, acreditado por SENESCYT, experiencia I+D, dirección de proyectos y publicaciones o patentes. -/
def periodoDirectorIPIAniosArt25 : Anios := ⟨5⟩

def requisitosDirectorEjecutivoIPIArt25
    (aniosPeriodoDesignacion : Anios)
    (tienePhD acreditadoSENESCYT experienciaID dirigioProyectos tienePublicacionOPatente : Bool) : Bool :=
  decide (aniosPeriodoDesignacion.valor ≤ periodoDirectorIPIAniosArt25.valor) &&
  decide (aniosPeriodoDesignacion.valor > 0) &&
  acreditadoSENESCYT && tienePhD && experienciaID && dirigioProyectos && tienePublicacionOPatente

/-- Art. 26 COESC: articulación del Sistema Nacional de Información CTI con SNI y ente estadístico. -/
def sistemaInformacionCTICoordinadoArt26 (articuladoSNI coordinadoEstadisticas : Bool) : Bool :=
  articuladoSNI && coordinadoEstadisticas

/-- Art. 27 COESC: actores acreditados obligados a entregar información; su incumplimiento excluye
    del acceso a incentivos y beneficios del Código. -/
def actorAptoIncentivosPorInformacionArt27
    (actorAcreditado suministroInformacionRequerida : Bool) : Bool :=
  actorAcreditado && suministroInformacionRequerida

/-- Art. 30 COESC: becas; garantías no pueden ser barrera; ingreso por política de cuotas SNNA
    impide exigir requisitos adicionales a los del SNNA. -/
def programaBecaValidoArt30
    (usaRecursosPublicos cumpleReglamentoSENESCYT garantiaEsBarrera
     beneficiarioCuotasSNNA exigeRequisitosAdicionalesSNNA : Bool) : Bool :=
  (!usaRecursosPublicos || cumpleReglamentoSENESCYT) &&
  !garantiaEsBarrera &&
  !(beneficiarioCuotasSNNA && exigeRequisitosAdicionalesSNNA)

/-- Art. 31 COESC: crédito educativo reembolsable con condiciones preferentes en tasa, gracia y plazo. -/
def creditoEducativoPreferenteArt31 (tasaPreferente graciaPreferente plazoPreferente : Bool) : Bool :=
  tasaPreferente && graciaPreferente && plazoPreferente

/-- Art. 32 COESC: ayuda económica no reembolsable para vulnerabilidad o víctimas de reclutamiento;
    garantías nunca pueden ser barrera. -/
def ayudaEconomicaValidaArt32
    (personaEnVulnerabilidadOVictima usaRecursosPublicos cumpleReglamentoSENESCYT
     garantiaEsBarrera : Bool) : Bool :=
  personaEnVulnerabilidadOVictima &&
  (!usaRecursosPublicos || cumpleReglamentoSENESCYT) &&
  !garantiaEsBarrera

/-- Art. 32.1 COESC: aplicabilidad del régimen especial de facilidades de pago sobre cartera vencida
    o sanciones de créditos, ayudas y becas de IECE/IFTH/SENESCYT/IES públicas. -/
def aplicaRegimenEspecialFacilidadesArt32_1
    (esCarteraVencidaOSancionOIndebido acreedorEsIECE_IFTH_SENESCYT_IESoFinanciera : Bool) : Bool :=
  esCarteraVencidaOSancionOIndebido && acreedorEsIECE_IFTH_SENESCYT_IESoFinanciera

/-- Art. 32.2 COESC: tabla de garantías por monto de capital (`$0,01–$20.000` -> 1 personal;
    `$20.000,01–$50.000` -> 2 personales; `$50.000,01+` -> 1 real) y prohibición de exigir
    requisitos adicionales fuera de ley o normativa secundaria. -/
def umbralGarantia1CentavosArt32_2 : CentavosUSD := ⟨2000000⟩
def umbralGarantia2CentavosArt32_2 : CentavosUSD := ⟨5000000⟩

def garantiaRequeridaBaseArt32_2 (capital : CentavosUSD) : GarantiaFacilidadPagoArt32_2 :=
  if capital.valor == 0 then .sinGarantiaPorMontoCero
  else if capital.valor ≤ umbralGarantia1CentavosArt32_2.valor then .unaGarantiaPersonal
  else if capital.valor ≤ umbralGarantia2CentavosArt32_2.valor then .dosGarantiasPersonales
  else .unaGarantiaReal

def solicitudFacilidadesValidaArt32_2
    (capital : CentavosUSD) (garantiaPresentada : GarantiaFacilidadPagoArt32_2)
    (identificaObligacionesYMeses exigeRequisitosExtra : Bool) : Bool :=
  capital.valor > 0 &&
  identificaObligacionesYMeses &&
  !exigeRequisitosExtra &&
  (garantiaPresentada == garantiaRequeridaBaseArt32_2 capital)

/-- Art. 32.3 COESC: concedidas las facilidades de pago se suspenden sanciones, inhabilidades
    y medidas cautelares de la coactiva. -/
def efectosConcesionFacilidadesArt32_3 (facilidadesConcedidas : Bool) : EfectosConcesionFacilidadesArt32_3 :=
  { cobroEnCuotasPeriodicas := facilidadesConcedidas
  , sancionesSuspendidas := facilidadesConcedidas
  , inhabilidadesSuspendidas := facilidadesConcedidas
  , medidasCautelaresSuspendidas := facilidadesConcedidas
  }

/-- Art. 32.4 COESC: tabla exacta de 12 estratos de plazo en meses y régimen especial para
    personas con discapacidad, enfermedad catastrófica, rara, huérfana o sustituto. -/
def estratoTiempoConvenioArt32_4 (montoAdeudado : CentavosUSD) : Nat :=
  let c := montoAdeudado.valor
  if c == 0 then 0
  else if c ≤ 200000 then 1
  else if c ≤ 500000 then 2
  else if c ≤ 1000000 then 3
  else if c ≤ 2000000 then 4
  else if c ≤ 2500000 then 5
  else if c ≤ 3000000 then 6
  else if c ≤ 3500000 then 7
  else if c ≤ 4000000 then 8
  else if c ≤ 4500000 then 9
  else if c ≤ 5000000 then 10
  else if c ≤ 5500000 then 11
  else 12

def mesesPorEstratoArt32_4 : Nat → Meses
  | 1 => ⟨18⟩
  | 2 => ⟨27⟩
  | 3 => ⟨36⟩
  | 4 => ⟨54⟩
  | 5 => ⟨72⟩
  | 6 => ⟨90⟩
  | 7 => ⟨108⟩
  | 8 => ⟨126⟩
  | 9 => ⟨144⟩
  | 10 => ⟨162⟩
  | 11 => ⟨180⟩
  | 12 => ⟨240⟩
  | _ => ⟨0⟩

def plazoMaximoConvenioMesesArt32_4
    (montoAdeudado : CentavosUSD) (esVulnerableOSustituto : Bool) : Meses :=
  let est := estratoTiempoConvenioArt32_4 montoAdeudado
  if est == 0 then ⟨0⟩
  else if !esVulnerableOSustituto then mesesPorEstratoArt32_4 est
  else if est == 12 then ⟨360⟩
  else mesesPorEstratoArt32_4 (est + 1)

def garantiaRequeridaConVulnerabilidadArt32_4
    (montoAdeudado : CentavosUSD) (esVulnerableOSustituto : Bool) : GarantiaFacilidadPagoArt32_2 :=
  let base := garantiaRequeridaBaseArt32_2 montoAdeudado
  if !esVulnerableOSustituto then base
  else if estratoTiempoConvenioArt32_4 montoAdeudado == 12 then base
  else match base with
    | .sinGarantiaPorMontoCero => .sinGarantiaPorMontoCero
    | .unaGarantiaPersonal => .unaGarantiaPersonal
    | .dosGarantiasPersonales => .unaGarantiaPersonal
    | .unaGarantiaReal => .dosGarantiasPersonales

/-- Art. 32.5 COESC: liquidación de becas y ayudas económicas exige únicamente título registrado
    en SENESCYT o documento de cumplimiento de objeto cuando no conduce a título registrable. -/
def requisitosLiquidacionBecaValidosArt32_5
    (programaConduceATitulo tieneTituloRegistrado tieneDocumentoCumplimiento exigeOtrosRequisitos : Bool) : Bool :=
  !exigeOtrosRequisitos &&
  (if programaConduceATitulo then tieneTituloRegistrado else tieneDocumentoCumplimiento)

/-- Art. 33 COESC: participación práctica estudiantil en entidades receptoras certificadas sin
    relación de dependencia laboral y con régimen diferenciado de seguridad social IESS. -/
def vinculacionPracticaSinDependenciaArt33
    (entidadCertificada tieneTutorAcreditado declaraDependenciaLaboral : Bool) : Bool :=
  entidadCertificada && tieneTutorAcreditado && !declaraDependenciaLaboral

/-- Art. 37 COESC: certificación de cualificaciones profesionales por entidad acreditada con
    notificación de nómina al registro público. -/
def certificacionCualificacionValidaArt37
    (entidadAcreditadaSEC evaluacionAprobada notificadaARegistroPublico : Bool) : Bool :=
  entidadAcreditadaSEC && evaluacionAprobada && notificadaARegistroPublico

/-- Art. 38 COESC: seguimiento y evaluación del impacto del Catálogo Nacional articulado. -/
def seguimientoCatalogoCualificacionesArt38
    (implementadoPorRector articuladoConSocioProductivo : Bool) : Bool :=
  implementadoPorRector && articuladoConSocioProductivo

/-- Art. 39 COESC: garantía de entornos digitales con neutralidad de red, acceso libre y privacidad. -/
def entornoDigitalConformeArt39
    (respetaNeutralidadRed accesoLibreSinRestriccion protegePrivacidad : Bool) : Bool :=
  respetaNeutralidadRed && accesoLibreSinRestriccion && protegePrivacidad

/-- Art. 40 COESC: obligación de WiFi inalámbrico libre y gratuito en sedes/extensiones de IES
    y en espacios públicos de concurrencia masiva de ocio/entretenimiento de los GAD. -/
def obligacionInternetGratuitoArt40
    (esSedeExtensionIES esEspacioPublicoMasivoGAD ofreceWifiLibreYGratuito : Bool) : Bool :=
  !(esSedeExtensionIES || esEspacioPublicoMasivoGAD) || ofreceWifiLibreYGratuito

/-- Art. 43 COESC: parámetros de la investigación responsable y corresponsabilidad proporcional. -/
def investigacionResponsableValidaArt43
    (respetaDerechosPersonasPueblosNaturaleza garantizaIntegridadYDignidad
     cumpleRegulacionCOESC : Bool) : Bool :=
  respetaDerechosPersonasPueblosNaturaleza && garantizaIntegridadYDignidad && cumpleRegulacionCOESC

/-- Art. 44 COESC: registro de actores de I+D ante SENESCYT para acceder a beneficios del Código. -/
def registroActorInvestigacionArt44 (registradoEnSENESCYT : Bool) : Bool :=
  registradoEnSENESCYT

/-- Art. 45 COESC: requisito indispensable de registro (y acreditación cuando sea obligatoria)
    para permisos en áreas prioritarias definidas por SENESCYT. -/
def habilitadoPermisoAreaPrioritariaArt45
    (esAreaPrioritaria registradoEnSENESCYT requiereAcreditacionObligatoria estaAcreditado : Bool) : Bool :=
  !esAreaPrioritaria ||
  (registradoEnSENESCYT && (!requiereAcreditacionObligatoria || estaAcreditado))

/-- Art. 46 COESC: acreditación de entidades y laboratorios ante SENESCYT para beneficios/incentivos. -/
def laboratorioAptoIncentivosArt46 (acreditadoAnteSENESCYT : Bool) : Bool :=
  acreditadoAnteSENESCYT

/-- Art. 47 COESC: cumplimiento de normas técnicas de seguridad para vida humana y naturaleza. -/
def cumpleSeguridadInvestigacionArt47 (cumpleInstrumentosSeguridadSENESCYT : Bool) : Bool :=
  cumpleInstrumentosSeguridadSENESCYT

/-- Art. 48 COESC: acreditación de investigador científico vigente por `5` años (renovable). -/
def duracionAcreditacionInvestigadorAniosArt48 : Anios := ⟨5⟩

def acreditacionInvestigadorVigenteArt48
    (aniosDesdeEmisionORenovacion : Anios) (acreditacionSuspendidaOPerdida : Bool) : Bool :=
  !acreditacionSuspendidaOPerdida &&
  decide (aniosDesdeEmisionORenovacion.valor ≤ duracionAcreditacionInvestigadorAniosArt48.valor)

/-- Art. 49 COESC: parámetros mínimos para acreditar investigador científico (título de maestría o
    especialidad médica, obra/artículo indexado/invención y experiencia en investigación). -/
def cumpleParametrosAcreditacionInvestigadorArt49
    (tieneMaestriaOEspecialidadMedicaRegistrada
     tieneObraRelevanciaArticuloIndexadoOInvencion
     tieneExperienciaInvestigacion : Bool) : Bool :=
  tieneMaestriaOEspecialidadMedicaRegistrada &&
  tieneObraRelevanciaArticuloIndexadoOInvencion &&
  tieneExperienciaInvestigacion

/-- Art. 50 COESC: procedimiento sancionatorio por suspensión/pérdida según reglamento SENESCYT. -/
def procedimientoSancionAcreditacionArt50
    (causalTipificadaEnReglamento debidoProcesoCumplido : Bool) : Bool :=
  causalTipificadaEnReglamento && debidoProcesoCumplido

/-- Art. 51 COESC: categorización de investigadores acreditados según formación, producción y méritos. -/
def categorizacionInvestigadorArt51
    (estaAcreditado evaluadoFormacionProduccionMeritos : Bool) : Bool :=
  estaAcreditado && evaluadoFormacionProduccionMeritos

/-- Art. 52 COESC: determinación del régimen jurídico aplicable según tipo de entidad y función. -/
def regimenAplicablePersonalArt52
    (esIES esEntidadPrivadaTotal esInvestigadorOAuxiliarTecnico : Bool) : RegimenPersonalInvestigacionArt52 :=
  if esIES then .regimenLOESPersonalAcademico
  else if esEntidadPrivadaTotal then .codigoTrabajoOCivilPrivado
  else if esInvestigadorOAuxiliarTecnico then .carreraInvestigadorCientifico
  else .normativaPublicaGeneralSector

/-- Art. 53 COESC: requisitos mínimos de ingreso a la Carrera del Investigador. -/
def requisitosIngresoCarreraInvestigadorArt53
    (acreditadoSENESCYT cumpleArt5LOSEPyArt3RG cumpleReglamentoCarrera : Bool) : Bool :=
  acreditadoSENESCYT && cumpleArt5LOSEPyArt3RG && cumpleReglamentoCarrera

/-- Art. 54 COESC: evaluación y promoción en la Carrera del Investigador excluye aplicación de LOSEP. -/
def evaluacionPromocionAplicaLOSEPArt54 (_enCarreraInvestigador : Bool) : Bool :=
  false

/-- Art. 55 COESC: régimen disciplinario de investigadores en Carrera aplica sanciones LOSEP y ética. -/
def regimenDisciplinarioInvestigadorArt55
    (cometioFalta sigueSancionesLOSEPYCodigoEtica : Bool) : Bool :=
  !cometioFalta || sigueSancionesLOSEPYCodigoEtica

/-- Art. 56 COESC: régimen de licencias, comisiones y permisos propiciando movilidad nacional/exterior. -/
def movilidadLicenciaInvestigadorArt56
    (conformeReglamentoCarrera permiteMovilidadCientifica : Bool) : Bool :=
  conformeReglamentoCarrera && permiteMovilidadCientifica

/-- Art. 57 COESC: contratos ocasionales para investigadores fuera de Carrera exceptúan límite de
    tiempo del Art. 58 LOSEP cuando son para proyectos de investigación científica. -/
def contratoOcasionalInvestigacionPermitidoArt57
    (paraProyectoInvestigacionCientifica superaLimiteTiempoArt58LOSEP : Bool) : Bool :=
  paraProyectoInvestigacionCientifica || !superaLimiteTiempoArt58LOSEP

/-- Art. 58 COESC: investigadores públicos no IES pueden percibir ingresos adicionales en proyectos
    financiados con fondos externos al presupuesto institucional bajo régimen académico LOES. -/
def ingresosAdicionalesInvestigadorPermitidosArt58
    (fondosExternosAlPresupuesto bajoRegimenPersonalAcademicoIES : Bool) : Bool :=
  fondosExternosAlPresupuesto && bajoRegimenPersonalAcademicoIES

/-- Art. 59 COESC: cesación de funciones de investigadores públicos según Arts. 47 y 48 LOSEP y reglamento. -/
def cesacionInvestigadorProcedeArt59
    (esEntidadPrivadaTotal cumpleCausalLOSEP47_48OReglamento cumpleCausalTrabajoCivil : Bool) : Bool :=
  if esEntidadPrivadaTotal then cumpleCausalTrabajoCivil
  else cumpleCausalLOSEP47_48OReglamento

/-- Art. 60 COESC: asignación de financiamiento no reembolsable con cuota afirmativa y sin barreras. -/
def financiamientoNoReembolsableValidoArt60
    (orientadoDerechosONaturaleza garantiaConstituyeBarrera : Bool) : Bool :=
  orientadoDerechosONaturaleza && !garantiaConstituyeBarrera

/-- Art. 61 COESC: líneas de investigación definidas por SENESCYT son obligatorias cuando financia
    la entidad rectora y referenciales para otros actores. -/
def cumpleLineasInvestigacionArt61
    (financiadoPorEntidadRectora alineadoALineasSENESCYT : Bool) : Bool :=
  !financiadoPorEntidadRectora || alineadoALineasSENESCYT

/-- Art. 63 COESC: recuperación de fondos mal utilizados debe ser proporcional sin paralizar proyectos. -/
def recuperacionFondosProporcionalArt63
    (mecanismoProporcional afectaDesarrolloProyecto : Bool) : Bool :=
  mecanismoProporcional && !afectaDesarrolloProyecto

/-- Art. 64 COESC: propiedad de bienes adquiridos con fondos públicos, sujeción de particulares al
    control de bienes públicos e inventario obligatorio en SNI. -/
def regimenBienesFondosPublicosArt64
    (esParticular someteControlBienesPublicos inventariadoEnSNI : Bool) : Bool :=
  inventariadoEnSNI && (!esParticular || someteControlBienesPublicos)

/-- Art. 65 COESC: uso compartido de infraestructura y equipamiento de laboratorios registrados. -/
def usoCompartidoLaboratorioValidoArt65
    (laboratorioRegistrado usuarioRegistradoOAcreditado cuentaPlanificacion : Bool) : Bool :=
  laboratorioRegistrado && usuarioRegistradoOAcreditado && cuentaPlanificacion

/-- Art. 66 COESC: régimen especial de contratación directa en investigación (resolución motivada,
    publicación posterior LOSNCP, tarjeta corporativa hasta ínfima cuantía). -/
def contratacionInvestigacionValidaArt66
    (tieneResolucionMotivadaMaximaAutoridad relacionDirectaInvestigacion publicadoPosteriorLOSNCP
     usaTarjetaCorporativa superaInfimaCuantia : Bool) : Bool :=
  tieneResolucionMotivadaMaximaAutoridad &&
  relacionDirectaInvestigacion &&
  publicadoPosteriorLOSNCP &&
  (!usaTarjetaCorporativa || !superaInfimaCuantia)

/-- Art. 67 COESC: cobertura de los seis ámbitos mínimos obligatorios del Código Ético Nacional. -/
def codigoEticoCompletoArt67 (ambitosCubiertos : List AmbitoCodigoEticoArt67) : Bool :=
  [ AmbitoCodigoEticoArt67.respetoVidaYBiodiversidad
  , AmbitoCodigoEticoArt67.consentimientoInformadoPersonas
  , AmbitoCodigoEticoArt67.consentimientoPrevioLibreInformadoPueblos
  , AmbitoCodigoEticoArt67.proteccionDerechosParticipes
  , AmbitoCodigoEticoArt67.proteccionDatosPersonales
  , AmbitoCodigoEticoArt67.respetoAnimalesExperimentacion
  ].all (fun a => ambitosCubiertos.contains a)

/-- Art. 68 COESC: prohibición de recolectar, capturar, cazar, pescar, manipular o movilizar
    recurso biológico sin permiso, salvo movilización como práctica tradicional por legítimos poseedores. -/
def investigacionBiodiversidadLicitaArt68
    (tieneAutorizacionSENESCYT esMovilizacionPracticaTradicionalPorPoseedores : Bool) : Bool :=
  tieneAutorizacionSENESCYT || esMovilizacionPracticaTradicionalPorPoseedores

/-- Art. 69 COESC: acceso comercial a recursos genéticos requiere autorización previa, negociación por
    instituto público de biodiversidad y nuevo proceso para productos no contemplados. -/
def accesoComercialGeneticoValidoArt69
    (autorizacionPrevia negociadoPorInstitutoBiodiversidad productoNuevoSinNegociacion : Bool) : Bool :=
  autorizacionPrevia && negociadoPorInstitutoBiodiversidad && !productoNuevoSinNegociacion

/-- Art. 70 COESC: impedimento de aprovechamiento, patentamiento y comercialización de invenciones
    consistentes en recursos genéticos endémicos o desarrolladas a partir de éstos. -/
def proteccionGeneticaEndemicaArt70 (invencionSobreGeneticoEndemico permitePatentamiento : Bool) : Bool :=
  !(invencionSobreGeneticoEndemico && permitePatentamiento)

/-- Art. 71 COESC: obligación de depositar duplicado de muestra recolectada en Banco Nacional. -/
def depositoDuplicadoBancoGeneticoArt71
    (tieneAutorizacionYContrato depositoDuplicadoEnBanco : Bool) : Bool :=
  tieneAutorizacionYContrato && depositoDuplicadoEnBanco

/-- Art. 72 COESC: sistema simplificado COMEX de importación/exportación de especímenes científicos
    garantizando ausencia de muerte, daño o pérdida del material biológico. -/
def importacionEspecimenesCientificosValidaArt72
    (finInvestigativoOPedagogico cumpleTransporteSinDano : Bool) : Bool :=
  finInvestigativoOPedagogico && cumpleTransporteSinDano

/-- Art. 73 COESC: Estado participa al menos en igual proporción (`estado >= privado`) sobre
    beneficios de recurso genético; los beneficios de componente intangible pertenecen
    exclusivamente a sus legítimos poseedores. -/
def participacionBeneficiosGeneticosValidaArt73
    (participacionEstadoBps participacionPrivadoBps : PuntosBase)
    (incluyeComponenteIntangible intangibleAsignadoAPoseedores : Bool) : Bool :=
  decide (participacionEstadoBps.valor ≥ participacionPrivadoBps.valor) &&
  (!incluyeComponenteIntangible || intangibleAsignadoAPoseedores)

/-- Art. 77 COESC: resultados de innovación social financiados con fondos públicos o incentivos
    tributarios deben incorporarse al Sistema Nacional de Información. -/
def registroInnovacionSocialSNIArt77
    (financiadoPublicoOIncentivoTributario incorporadoEnSNI : Bool) : Bool :=
  !financiadoPublicoOIncentivoTributario || incorporadoEnSNI

/-- Art. 78 COESC: servicios especializados de incubación para emprendimientos innovadores. -/
def servicioIncubacionValidoArt78 (esEmprendimientoInnovador generaValorAgregado : Bool) : Bool :=
  esEmprendimientoInnovador && generaValorAgregado

/-- Art. 79 COESC: aceleración de empresas innovadoras requiere haber generado ingresos gravables
    con impuesto a la renta durante los últimos `2` años y alto potencial de crecimiento. -/
def aniosIngresosAceleracionArt79 : Anios := ⟨2⟩

def empresaAptaAceleracionArt79
    (aniosIngresosGravablesIR : Anios) (altoPotencialCrecimiento : Bool) : Bool :=
  decide (aniosIngresosGravablesIR.valor ≥ aniosIngresosAceleracionArt79.valor) &&
  altoPotencialCrecimiento

/-- Art. 80 COESC: hábitat de empresas innovadoras con producción en serie, alto valor agregado y
    inserción en mercados exteriores. -/
def empresaAptaHabitatArt80
    (produccionEnSerie altoValorAgregado buscaMercadosExteriores : Bool) : Bool :=
  produccionEnSerie && altoValorAgregado && buscaMercadosExteriores

/-- Art. 82 COESC: acreditación de incubadoras/aceleradoras/hábitat/transferencia para incentivos. -/
def entidadInnovacionAptaIncentivosArt82 (entidadAcreditada : Bool) : Bool :=
  entidadAcreditada

/-- Art. 83 COESC: desagregación tecnológica exige desglose técnico y otorga preferencia contractual. -/
def desagregacionTecnologicaValidaArt83 (desglosaComponentes incorporaValorEcuatoriano : Bool) : Bool :=
  desglosaComponentes && incorporaValorEcuatoriano

/-- Art. 84 COESC: monitoreo tecnológico incorpora resultados en el SNI. -/
def monitoreoTecnologicoIncorporadoArt84 (incorporadoAlSNI : Bool) : Bool :=
  incorporadoAlSNI

/-- Art. 85 COESC: protección de derechos intelectuales conforme Constitución, tratados y COESC,
    garantizando protección contra competencia desleal a otras modalidades. -/
def proteccionDerechosIntelectualesArt85
    (conformeConstitucionTratadosYCOESC garantizaContraCompetenciaDesleal : Bool) : Bool :=
  conformeConstitucionTratadosYCOESC && garantizaContraCompetenciaDesleal

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % (0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-3", categoria := .no_operativa, resumen := "Enumera los once fines programáticos y de política pública del COESC.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .estandar_abierto { unidadId := "art-4", conceptoIndeterminado := "Equilibrio entre titulares y usuarios y proporcionalidad en afectaciones investigativas", motivoAbstencion := "Diecinueve principios rectores de interpretación y ponderación cualitativa sin umbral determinista en el texto.", autoridadInterprete := "SENESCYT, SENADI y Corte Constitucional" }, resumen := "Estándar abierto sobre principios de aplicación, equilibrio y ponderación de derechos.", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .definicion, resumen := "Define el Sistema Nacional de Ciencia, Tecnología, Innovación y Saberes Ancestrales y su coordinación ejecutiva.", funcionesAsociadas := ["coordinacionPoliticaSistemaArt5"] }
  , { unidadId := "art-6", categoria := .definicion, resumen := "Enumera las cinco categorías institucionales y actores integrantes del Sistema Nacional CTISA.", funcionesAsociadas := ["IntegranteSistemaCTISAArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Asigna a SENESCYT rectoría, potestad regulatoria, sancionatoria, coactiva y coordinación con pueblos.", funcionesAsociadas := ["atribucionRectoraSENESCYTArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Establece treinta y un atribuciones y deberes de la entidad rectora, incluido dictamen previo ZEDES.", funcionesAsociadas := ["AtribucionEntidadRectoraArt8", "dictamenPrevioZEDESValidoArt8"] }
  , { unidadId := "art-9", categoria := .definicion, resumen := "Define el Plan Nacional de la Economía Social de los Conocimientos y su órgano elaborador y aprobador.", funcionesAsociadas := ["aprobacionPlanNacionalConocimientosArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Crea la autoridad técnica de derechos intelectuales y exige cuarto nivel, >= 5 y >= 3 años de experiencia.", funcionesAsociadas := ["minExperienciaGestionDocenciaTitularDIArt10", "minExperienciaJerarquicoSuperiorTitularDIArt10", "requisitosTitularAutoridadDIArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Dieciséis atribuciones de la autoridad de DI, control de duplicidad EPS/artesanos y veto a cesión forzosa en supermercados.", funcionesAsociadas := ["AtribucionAutoridadDIArt11", "exigenciaSupermercadoProveedorValidaArt11"] }
  , { unidadId := "art-12", categoria := .definicion, resumen := "Define naturaleza, integración multiactoral y finalidad del Comité Nacional Consultivo.", funcionesAsociadas := ["organoConsultivoNacionalValidoArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Fija las cuatro competencias regionales de los Comités Regionales Consultivos de Planificación.", funcionesAsociadas := ["FuncionComiteRegionalArt13", "funcionComiteRegionalValidaArt13"] }
  , { unidadId := "art-14", categoria := .definicion, resumen := "Define a las entidades de investigación científica acreditadas conforme a normativa rectora.", funcionesAsociadas := ["entidadInvestigacionAcreditadaArt14"] }
  , { unidadId := "art-15", categoria := .definicion, resumen := "Define a las academias de ciencias como personas jurídicas privadas sin fines de lucro.", funcionesAsociadas := ["academiaCienciasValidaArt15"] }
  , { unidadId := "art-16", categoria := .regla_derrotable, resumen := "Atribuciones y sanciones de la Comisión Nacional de Ética, con excepción de comités en seres humanos (MSP).", funcionesAsociadas := ["SancionEticaInvestigacionArt16", "competenciaComisionEticaArt16"] }
  , { unidadId := "art-17", categoria := .regla_derrotable, resumen := "Obligación de política ética institucional y comité dirimente, sujeta a norma especial en seres humanos.", funcionesAsociadas := ["organoInstitucionalEticaValidoArt17"] }
  , { unidadId := "art-18", categoria := .regla_derrotable, resumen := "Clasifica seis espacios del conocimiento y exige acreditación a los espontáneos para fondos estatales.", funcionesAsociadas := ["TipoEspacioConocimientoArt18", "espacioEspontaneoAptoFondosArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Regula constitución de ZEDES tecnológicas en marco del COPCI bajo norma rectora y productiva.", funcionesAsociadas := ["zedeTecnologicaValidaArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Declara sector privativo y estratégico del Estado a territorios de investigación creados por Ley.", funcionesAsociadas := ["territorioInvestigacionValidoArt20"] }
  , { unidadId := "art-21", categoria := .definicion, resumen := "Define a los parques científico-tecnológicos y sus elementos de soporte para emprendimientos.", funcionesAsociadas := ["parqueCientificoTecnologicoValidoArt21"] }
  , { unidadId := "art-22", categoria := .definicion, resumen := "Define a los parques tecno-industriales para manufactura intensiva en conocimiento.", funcionesAsociadas := ["parqueTecnoIndustrialValidoArt22"] }
  , { unidadId := "art-23", categoria := .definicion, resumen := "Define a los centros de transferencia de tecnología para aprovechamiento práctico y prototipos.", funcionesAsociadas := ["centroTransferenciaTecnologiaValidoArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Garantiza autonomía y funcionamiento permanente de Institutos Públicos de Investigación en 13 áreas.", funcionesAsociadas := ["AreaIPIArt24", "institutoPublicoInvestigacionValidoArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Director Ejecutivo de IPI por período de 5 años reelegible, con PhD, acreditación y publicaciones o patentes.", funcionesAsociadas := ["periodoDirectorIPIAniosArt25", "requisitosDirectorEjecutivoIPIArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Regula el Sistema Nacional de Información CTI y su articulación con SNI y ente estadístico.", funcionesAsociadas := ["sistemaInformacionCTICoordinadoArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Obligación de actores acreditados de suministrar información so pena de exclusión de incentivos.", funcionesAsociadas := ["actorAptoIncentivosPorInformacionArt27"] }
  , { unidadId := "art-28", categoria := .no_operativa, resumen := "Mandato programático a SENESCYT para formular política de fortalecimiento del talento humano.", funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .no_operativa, resumen := "Declaración de prioridad estatal de formación continua mediante becas, ayudas y créditos.", funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .regla_derrotable, resumen := "Regula becas, prohíbe garantías como barrera y veta requisitos extra a beneficiarios de cuotas SNNA.", funcionesAsociadas := ["programaBecaValidoArt30"] }
  , { unidadId := "art-31", categoria := .definicion, resumen := "Define crédito educativo reembolsable con tasa, gracia y plazo preferentes.", funcionesAsociadas := ["creditoEducativoPreferenteArt31"] }
  , { unidadId := "art-32", categoria := .regla_derrotable, resumen := "Regula ayudas económicas no reembolsables para vulnerabilidad o víctimas de reclutamiento sin barreras.", funcionesAsociadas := ["ayudaEconomicaValidaArt32"] }
  , { unidadId := "art-32-1", categoria := .regla_determinista, resumen := "Establece régimen especial de facilidades de pago para cartera vencida y sanciones IECE/IFTH/SENESCYT.", funcionesAsociadas := ["aplicaRegimenEspecialFacilidadesArt32_1"] }
  , { unidadId := "art-32-2", categoria := .regla_determinista, resumen := "Fija tabla exacta de garantías (<= $20k 1 personal; <= $50k 2 personales; > $50k 1 real) sin requisitos extra.", funcionesAsociadas := ["GarantiaFacilidadPagoArt32_2", "umbralGarantia1CentavosArt32_2", "umbralGarantia2CentavosArt32_2", "garantiaRequeridaBaseArt32_2", "solicitudFacilidadesValidaArt32_2"] }
  , { unidadId := "art-32-3", categoria := .regla_determinista, resumen := "Dispone pago en cuotas y suspensión inmediata de sanciones, inhabilidades y medidas cautelares coactivas.", funcionesAsociadas := ["EfectosConcesionFacilidadesArt32_3", "efectosConcesionFacilidadesArt32_3"] }
  , { unidadId := "art-32-4", categoria := .regla_derrotable, resumen := "Fija tabla de 12 tramos de plazo (18 a 240 meses) y estrato más favorable (hasta 360 meses) para vulnerables.", funcionesAsociadas := ["estratoTiempoConvenioArt32_4", "mesesPorEstratoArt32_4", "plazoMaximoConvenioMesesArt32_4", "garantiaRequeridaConVulnerabilidadArt32_4"] }
  , { unidadId := "art-32-5", categoria := .regla_derrotable, resumen := "Limita requisitos de liquidación de becas al título registrado en SENESCYT o documento de cumplimiento.", funcionesAsociadas := ["requisitosLiquidacionBecaValidosArt32_5"] }
  , { unidadId := "art-32-6", categoria := .no_operativa, resumen := "Cláusula de remisión supletoria pura al Código Orgánico Administrativo sobre facilidades de pago.", funcionesAsociadas := [] }
  , { unidadId := "art-33", categoria := .regla_mixta, resumen := "Prácticas estudiantiles en receptoras certificadas sin dependencia laboral y con compensación justa.", funcionesAsociadas := ["vinculacionPracticaSinDependenciaArt33"] }
  , { unidadId := "art-34", categoria := .definicion, resumen := "Define al Sistema Nacional de Cualificaciones y Certificación Profesional.", funcionesAsociadas := [] }
  , { unidadId := "art-35", categoria := .definicion, resumen := "Define al Plan Nacional de Cualificaciones Profesionales.", funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .definicion, resumen := "Define el Catálogo Nacional de Cualificaciones Profesionales y su estructura referencial.", funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Regula certificación de cualificaciones por entidades acreditadas, registro público y homologación.", funcionesAsociadas := ["certificacionCualificacionValidaArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Asigna seguimiento y evaluación de resultados del Catálogo Nacional articulado con sectores productivos.", funcionesAsociadas := ["seguimientoCatalogoCualificacionesArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Consagra derecho al acceso digital bajo neutralidad de red, tecnologías libres y privacidad.", funcionesAsociadas := ["entornoDigitalConformeArt39"] }
  , { unidadId := "art-40", categoria := .regla_mixta, resumen := "Impone WiFi libre y gratuito en IES y espacios masivos de GAD, junto a precio equitativo del servicio.", funcionesAsociadas := ["obligacionInternetGratuitoArt40"] }
  , { unidadId := "art-42", categoria := .definicion, resumen := "Define el ejercicio de la investigación responsable orientado a productividad, derechos y naturaleza.", funcionesAsociadas := [] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Fija los cuatro parámetros obligatorios de la investigación responsable y corresponsabilidad.", funcionesAsociadas := ["investigacionResponsableValidaArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Regula el registro de actores de investigación ante SENESCYT para acceder a beneficios.", funcionesAsociadas := ["registroActorInvestigacionArt44"] }
  , { unidadId := "art-45", categoria := .regla_derrotable, resumen := "Exige registro y acreditación cuando sea obligatoria para permisos en áreas prioritarias.", funcionesAsociadas := ["habilitadoPermisoAreaPrioritariaArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Exige acreditación de entidades y laboratorios ante SENESCYT para acceder a incentivos.", funcionesAsociadas := ["laboratorioAptoIncentivosArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Asigna a SENESCYT la emisión de normas obligatorias de seguridad en investigación científica.", funcionesAsociadas := ["cumpleSeguridadInvestigacionArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Acreditación de investigador científico por 5 años renovables como requisito de carrera e incentivos.", funcionesAsociadas := ["duracionAcreditacionInvestigadorAniosArt48", "acreditacionInvestigadorVigenteArt48"] }
  , { unidadId := "art-49", categoria := .regla_mixta, resumen := "Parámetros mínimos de acreditación de investigador (maestría/especialidad, publicación/invención, experiencia).", funcionesAsociadas := ["cumpleParametrosAcreditacionInvestigadorArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Remite causales y procedimiento sancionatorio de suspensión/pérdida de acreditación a reglamento SENESCYT.", funcionesAsociadas := ["procedimientoSancionAcreditacionArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Ordena la categorización de investigadores acreditados por formación, producción científica y méritos.", funcionesAsociadas := ["categorizacionInvestigadorArt51"] }
  , { unidadId := "art-52", categoria := .regla_derrotable, resumen := "Delimita Carrera del Investigador, excluye auxiliar administrativo/profesional y remite IES a LOES.", funcionesAsociadas := ["RegimenPersonalInvestigacionArt52", "regimenAplicablePersonalArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Establece los tres requisitos mínimos para ingreso a la Carrera del Investigador.", funcionesAsociadas := ["requisitosIngresoCarreraInvestigadorArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Sujeta evaluación y promoción de investigadores de carrera a su Reglamento propio, excluyendo LOSEP.", funcionesAsociadas := ["evaluacionPromocionAplicaLOSEPArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Aplica sanciones de LOSEP, RG-LOSEP y códigos de ética a investigadores en Carrera.", funcionesAsociadas := ["regimenDisciplinarioInvestigadorArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Establece régimen de licencias, comisiones y movilidad científica nacional e internacional.", funcionesAsociadas := ["movilidadLicenciaInvestigadorArt56"] }
  , { unidadId := "art-57", categoria := .regla_derrotable, resumen := "Autoriza contratos ocasionales Art. 58 LOSEP exceptuando límite temporal para proyectos científicos.", funcionesAsociadas := ["contratoOcasionalInvestigacionPermitidoArt57"] }
  , { unidadId := "art-58", categoria := .regla_derrotable, resumen := "Fija remuneración pública y habilita ingresos adicionales por proyectos con fondos externos.", funcionesAsociadas := ["ingresosAdicionalesInvestigadorPermitidosArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Establece causales de cesación de investigadores públicos (Arts. 47 y 48 LOSEP) y régimen privado.", funcionesAsociadas := ["cesacionInvestigadorProcedeArt59"] }
  , { unidadId := "art-60", categoria := .regla_derrotable, resumen := "Regula fondos concursables no reembolsables, acción afirmativa y prohibición de garantías barrera.", funcionesAsociadas := ["financiamientoNoReembolsableValidoArt60"] }
  , { unidadId := "art-61", categoria := .regla_derrotable, resumen := "Declara obligatorias las líneas de investigación SENESCYT para proyectos financiados por entidad rectora.", funcionesAsociadas := ["cumpleLineasInvestigacionArt61"] }
  , { unidadId := "art-63", categoria := .regla_mixta, resumen := "Regula recuperación proporcional de fondos mal empleados sin afectar proyectos y otorga coactiva.", funcionesAsociadas := ["recuperacionFondosProporcionalArt63"] }
  , { unidadId := "art-64", categoria := .regla_derrotable, resumen := "Atribuye propiedad de bienes financiados al ejecutor, sujeta a particulares a control público e inventario SNI.", funcionesAsociadas := ["regimenBienesFondosPublicosArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Obliga a compartir infraestructura y equipamiento de laboratorios registrados con otros actores.", funcionesAsociadas := ["usoCompartidoLaboratorioValidoArt65"] }
  , { unidadId := "art-66", categoria := .regla_derrotable, resumen := "Habilita contratación directa especial en investigación y pago con tarjeta corporativa hasta ínfima cuantía.", funcionesAsociadas := ["contratacionInvestigacionValidaArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Fija los seis ámbitos mínimos obligatorios del Código Ético Nacional.", funcionesAsociadas := ["AmbitoCodigoEticoArt67", "codigoEticoCompletoArt67"] }
  , { unidadId := "art-68", categoria := .regla_derrotable, resumen := "Exige autorización para investigar biodiversidad y prohíbe movilización sin permiso salvo práctica tradicional.", funcionesAsociadas := ["investigacionBiodiversidadLicitaArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Exige autorización previa y negociación por instituto público de biodiversidad para acceso comercial genético.", funcionesAsociadas := ["accesoComercialGeneticoValidoArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Ordena impedir aprovechamiento, patentamiento y comercialización de invenciones sobre genética endémica.", funcionesAsociadas := ["proteccionGeneticaEndemicaArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Crea el Banco Nacional de Recursos Genéticos y exige depositar duplicado de toda muestra recolectada.", funcionesAsociadas := ["depositoDuplicadoBancoGeneticoArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista, resumen := "Instituye sistema simplificado COMEX de importación/exportación de especímenes científicos sin daño biológico.", funcionesAsociadas := ["importacionEspecimenesCientificosValidaArt72"] }
  , { unidadId := "art-73", categoria := .regla_derrotable, resumen := "Garantiza participación estatal >= paritaria en beneficios genéticos y reserva intangibles a poseedores.", funcionesAsociadas := ["participacionBeneficiosGeneticosValidaArt73"] }
  , { unidadId := "art-74", categoria := .definicion, resumen := "Define la innovación social, sus ecosistemas y la integración de sistemas nacionales.", funcionesAsociadas := [] }
  , { unidadId := "art-76", categoria := .definicion, resumen := "Define al emprendimiento innovador basado en conocimiento científico o creativo.", funcionesAsociadas := [] }
  , { unidadId := "art-77", categoria := .regla_derrotable, resumen := "Define proceso de innovación social y ordena registro en SNI si recibe fondos públicos o incentivos.", funcionesAsociadas := ["registroInnovacionSocialSNIArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Regula prestación de servicios especializados de incubación para emprendimientos innovadores.", funcionesAsociadas := ["servicioIncubacionValidoArt78"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Limita aceleración a empresas innovadoras con >= 2 años de ingresos gravables IR y alto crecimiento.", funcionesAsociadas := ["aniosIngresosAceleracionArt79", "empresaAptaAceleracionArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Regula fase de hábitat para empresas con producción en serie, alto valor agregado y salida exterior.", funcionesAsociadas := ["empresaAptaHabitatArt80"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Define acreditación de entidades de incubación, aceleración, hábitat y transferencia para incentivos.", funcionesAsociadas := ["entidadInnovacionAptaIncentivosArt82"] }
  , { unidadId := "art-83", categoria := .definicion, resumen := "Define desagregación tecnológica y remite exigibilidad y preferencias en contratación pública.", funcionesAsociadas := ["desagregacionTecnologicaValidaArt83"] }
  , { unidadId := "art-84", categoria := .definicion, resumen := "Define monitoreo tecnológico y ordena incorporar resultados al SNI.", funcionesAsociadas := ["monitoreoTecnologicoIncorporadoArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Protege derechos intelectuales en todas sus formas y garantiza tutela contra competencia desleal.", funcionesAsociadas := ["proteccionDerechosIntelectualesArt85"] }
  , { unidadId := "art-86", categoria := .definicion, resumen := "Caracteriza la propiedad intelectual como excepción al dominio público y enumera sus siete titularidades.", funcionesAsociadas := ["ModalidadPropiedadIntelectualArt86"] }
  , { unidadId := "art-88", categoria := .no_operativa, resumen := "Enunciado declarativo sobre función instrumental de la propiedad intelectual en la innovación social.", funcionesAsociadas := [] }
  , { unidadId := "art-89", categoria := .definicion, resumen := "Delimita el contenido principal de la propiedad intelectual en tres ramas.", funcionesAsociadas := ["RamaPropiedadIntelectualArt89"] }
  , { unidadId := "art-90", categoria := .definicion, resumen := "Establece tipología de cuatro categorías de bienes en función de derechos de propiedad intelectual.", funcionesAsociadas := ["TipologiaBienPIArt90"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coesc_b1_titular_di_exige_5_y_3_anios_art10 :
    ∀ (t : Bool) (a1 a2 : Anios),
      a1.valor < 5 ∨ a2.valor < 3 →
      requisitosTitularAutoridadDIArt10 t a1 a2 = false := by
  intro t a1 a2 h
  unfold requisitosTitularAutoridadDIArt10 minExperienciaGestionDocenciaTitularDIArt10
    minExperienciaJerarquicoSuperiorTitularDIArt10
  cases t <;> cases h with
  | inl h1 =>
    have : ¬(a1.valor ≥ 5) := by omega
    simp [this]
  | inr h2 =>
    have : ¬(a2.valor ≥ 3) := by omega
    simp [this]

theorem thm_coesc_b1_incumplimiento_info_excluye_incentivos_art27 :
    ∀ (a : Bool),
      actorAptoIncentivosPorInformacionArt27 a false = false := by
  intro a
  cases a <;> rfl

theorem thm_coesc_b1_facilidades_suspenden_coactiva_art32_3 :
    (efectosConcesionFacilidadesArt32_3 true).sancionesSuspendidas = true ∧
    (efectosConcesionFacilidadesArt32_3 true).inhabilidadesSuspendidas = true ∧
    (efectosConcesionFacilidadesArt32_3 true).medidasCautelaresSuspendidas = true := by
  exact ⟨rfl, rfl, rfl⟩

theorem thm_coesc_b1_vulnerable_ultimo_estrato_360_meses_art32_4 :
    ∀ (m : CentavosUSD),
      m.valor > 5500000 →
      plazoMaximoConvenioMesesArt32_4 m true = ⟨360⟩ ∧
      plazoMaximoConvenioMesesArt32_4 m false = ⟨240⟩ := by
  intro m hm
  unfold plazoMaximoConvenioMesesArt32_4 estratoTiempoConvenioArt32_4
  have h0 : ¬(m.valor = 0) := by omega
  have h1 : ¬(m.valor ≤ 200000) := by omega
  have h2 : ¬(m.valor ≤ 500000) := by omega
  have h3 : ¬(m.valor ≤ 1000000) := by omega
  have h4 : ¬(m.valor ≤ 2000000) := by omega
  have h5 : ¬(m.valor ≤ 2500000) := by omega
  have h6 : ¬(m.valor ≤ 3000000) := by omega
  have h7 : ¬(m.valor ≤ 3500000) := by omega
  have h8 : ¬(m.valor ≤ 4000000) := by omega
  have h9 : ¬(m.valor ≤ 4500000) := by omega
  have h10 : ¬(m.valor ≤ 5000000) := by omega
  have h11 : ¬(m.valor ≤ 5500000) := by omega
  simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, mesesPorEstratoArt32_4]

theorem thm_coesc_b1_practica_estudiantil_sin_dependencia_art33 :
    ∀ (e t : Bool),
      vinculacionPracticaSinDependenciaArt33 e t true = false := by
  intro e t
  cases e <;> cases t <;> rfl

theorem thm_coesc_b1_acreditacion_investigador_vence_tras_5_anios_art48 :
    ∀ (a : Anios) (s : Bool),
      a.valor > 5 →
      acreditacionInvestigadorVigenteArt48 a s = false := by
  intro a s ha
  unfold acreditacionInvestigadorVigenteArt48 duracionAcreditacionInvestigadorAniosArt48
  have h : ¬(a.valor ≤ 5) := by omega
  cases s <;> simp [h]

theorem thm_coesc_b1_carrera_investigador_excluye_losep_art54 :
    ∀ (c : Bool),
      evaluacionPromocionAplicaLOSEPArt54 c = false := by
  intro c
  rfl

theorem thm_coesc_b1_biodiversidad_sin_permiso_solo_tradicional_art68 :
    ∀ (p : Bool),
      investigacionBiodiversidadLicitaArt68 false false = false ∧
      investigacionBiodiversidadLicitaArt68 p true = true := by
  intro p
  cases p <;> exact ⟨rfl, rfl⟩

theorem thm_coesc_b1_intangibles_geneticos_exclusivos_poseedores_art73 :
    ∀ (pe pp : PuntosBase),
      participacionBeneficiosGeneticosValidaArt73 pe pp true false = false := by
  intro pe pp
  unfold participacionBeneficiosGeneticosValidaArt73
  simp

theorem thm_coesc_b1_aceleracion_exige_minimo_dos_anios_renta_art79 :
    ∀ (a : Anios) (p : Bool),
      a.valor < 2 →
      empresaAptaAceleracionArt79 a p = false := by
  intro a p ha
  unfold empresaAptaAceleracionArt79 aniosIngresosAceleracionArt79
  have h : ¬(a.valor ≥ 2) := by omega
  cases p <;> simp [h]

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    coordinacionPoliticaSistemaArt5 true = true ∧
    coordinacionPoliticaSistemaArt5 false = false ∧
    atribucionRectoraSENESCYTArt7 true false = false ∧
    atribucionRectoraSENESCYTArt7 true true = true ∧
    dictamenPrevioZEDESValidoArt8 true = true ∧
    dictamenPrevioZEDESValidoArt8 false = false ∧
    aprobacionPlanNacionalConocimientosArt9 true true = true ∧
    aprobacionPlanNacionalConocimientosArt9 true false = false ∧
    -- Art. 10 fronteras 5 años (4,5,6) y 3 años (2,3,4)
    requisitosTitularAutoridadDIArt10 true ⟨4⟩ ⟨3⟩ = false ∧
    requisitosTitularAutoridadDIArt10 true ⟨5⟩ ⟨3⟩ = true ∧
    requisitosTitularAutoridadDIArt10 true ⟨6⟩ ⟨3⟩ = true ∧
    requisitosTitularAutoridadDIArt10 true ⟨5⟩ ⟨2⟩ = false ∧
    requisitosTitularAutoridadDIArt10 true ⟨5⟩ ⟨4⟩ = true ∧
    exigenciaSupermercadoProveedorValidaArt11 true true = false ∧
    exigenciaSupermercadoProveedorValidaArt11 true false = true ∧
    organoConsultivoNacionalValidoArt12 true true = true ∧
    organoConsultivoNacionalValidoArt12 false true = false ∧
    funcionComiteRegionalValidaArt13 .proponerPoliticasRegionales true = true ∧
    funcionComiteRegionalValidaArt13 .formularDirectricesPlanNacional false = false ∧
    entidadInvestigacionAcreditadaArt14 true true = true ∧
    entidadInvestigacionAcreditadaArt14 false true = false ∧
    academiaCienciasValidaArt15 true true = true ∧
    academiaCienciasValidaArt15 false true = false ∧
    competenciaComisionEticaArt16 false true = true ∧
    competenciaComisionEticaArt16 true true = false ∧
    organoInstitucionalEticaValidoArt17 true true = true ∧
    organoInstitucionalEticaValidoArt17 true false = false ∧
    espacioEspontaneoAptoFondosArt18 .espacioEspontaneo false = false ∧
    espacioEspontaneoAptoFondosArt18 .espacioEspontaneo true = true ∧
    espacioEspontaneoAptoFondosArt18 .parqueCientificoTecnologico false = true ∧
    zedeTecnologicaValidaArt19 true true true = true ∧
    zedeTecnologicaValidaArt19 true false true = false ∧
    territorioInvestigacionValidoArt20 true true = true ∧
    territorioInvestigacionValidoArt20 false true = false ∧
    parqueCientificoTecnologicoValidoArt21 true true = true ∧
    parqueCientificoTecnologicoValidoArt21 true false = false ∧
    parqueTecnoIndustrialValidoArt22 true true = true ∧
    parqueTecnoIndustrialValidoArt22 false true = false ∧
    centroTransferenciaTecnologiaValidoArt23 true true = true ∧
    centroTransferenciaTecnologiaValidoArt23 true false = false ∧
    institutoPublicoInvestigacionValidoArt24 .biodiversidad true true = true ∧
    institutoPublicoInvestigacionValidoArt24 .saludPublica false true = false ∧
    -- Art. 25 fronteras 5 años (4,5,6) y 0/1
    requisitosDirectorEjecutivoIPIArt25 ⟨0⟩ true true true true true = false ∧
    requisitosDirectorEjecutivoIPIArt25 ⟨1⟩ true true true true true = true ∧
    requisitosDirectorEjecutivoIPIArt25 ⟨4⟩ true true true true true = true ∧
    requisitosDirectorEjecutivoIPIArt25 ⟨5⟩ true true true true true = true ∧
    requisitosDirectorEjecutivoIPIArt25 ⟨6⟩ true true true true true = false ∧
    sistemaInformacionCTICoordinadoArt26 true true = true ∧
    sistemaInformacionCTICoordinadoArt26 true false = false ∧
    actorAptoIncentivosPorInformacionArt27 true true = true ∧
    actorAptoIncentivosPorInformacionArt27 true false = false := by
  decide

example :
    programaBecaValidoArt30 true true false true false = true ∧
    programaBecaValidoArt30 true true false true true = false ∧
    programaBecaValidoArt30 true true true false false = false ∧
    creditoEducativoPreferenteArt31 true true true = true ∧
    creditoEducativoPreferenteArt31 true false true = false ∧
    ayudaEconomicaValidaArt32 true true true false = true ∧
    ayudaEconomicaValidaArt32 true true true true = false ∧
    aplicaRegimenEspecialFacilidadesArt32_1 true true = true ∧
    aplicaRegimenEspecialFacilidadesArt32_1 false true = false ∧
    -- Art. 32.2 fronteras exactas de garantías: 0, 1, 2000000, 2000001, 5000000, 5000001
    garantiaRequeridaBaseArt32_2 ⟨0⟩ = .sinGarantiaPorMontoCero ∧
    garantiaRequeridaBaseArt32_2 ⟨1⟩ = .unaGarantiaPersonal ∧
    garantiaRequeridaBaseArt32_2 ⟨1999999⟩ = .unaGarantiaPersonal ∧
    garantiaRequeridaBaseArt32_2 ⟨2000000⟩ = .unaGarantiaPersonal ∧
    garantiaRequeridaBaseArt32_2 ⟨2000001⟩ = .dosGarantiasPersonales ∧
    garantiaRequeridaBaseArt32_2 ⟨4999999⟩ = .dosGarantiasPersonales ∧
    garantiaRequeridaBaseArt32_2 ⟨5000000⟩ = .dosGarantiasPersonales ∧
    garantiaRequeridaBaseArt32_2 ⟨5000001⟩ = .unaGarantiaReal ∧
    solicitudFacilidadesValidaArt32_2 ⟨2000000⟩ .unaGarantiaPersonal true false = true ∧
    solicitudFacilidadesValidaArt32_2 ⟨2000001⟩ .unaGarantiaPersonal true false = false ∧
    solicitudFacilidadesValidaArt32_2 ⟨2000001⟩ .dosGarantiasPersonales true false = true ∧
    solicitudFacilidadesValidaArt32_2 ⟨0⟩ .sinGarantiaPorMontoCero true false = false ∧
    efectosConcesionFacilidadesArt32_3 true = ⟨true, true, true, true⟩ ∧
    efectosConcesionFacilidadesArt32_3 false = ⟨false, false, false, false⟩ ∧
    requisitosLiquidacionBecaValidosArt32_5 true true false false = true ∧
    requisitosLiquidacionBecaValidosArt32_5 true false false false = false ∧
    requisitosLiquidacionBecaValidosArt32_5 false false true false = true ∧
    requisitosLiquidacionBecaValidosArt32_5 false false true true = false := by
  decide

example :
    -- Art. 32.4 todas las fronteras x-1, x, x+1 de los 12 estratos y vulnerabilidad
    plazoMaximoConvenioMesesArt32_4 ⟨0⟩ false = ⟨0⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨1⟩ false = ⟨18⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨199999⟩ false = ⟨18⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨200000⟩ false = ⟨18⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨200001⟩ false = ⟨27⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨499999⟩ false = ⟨27⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨500000⟩ false = ⟨27⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨500001⟩ false = ⟨36⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨999999⟩ false = ⟨36⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨1000000⟩ false = ⟨36⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨1000001⟩ false = ⟨54⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨1999999⟩ false = ⟨54⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨2000000⟩ false = ⟨54⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨2000001⟩ false = ⟨72⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨2499999⟩ false = ⟨72⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨2500000⟩ false = ⟨72⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨2500001⟩ false = ⟨90⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨2999999⟩ false = ⟨90⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨3000000⟩ false = ⟨90⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨3000001⟩ false = ⟨108⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨3499999⟩ false = ⟨108⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨3500000⟩ false = ⟨108⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨3500001⟩ false = ⟨126⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨3999999⟩ false = ⟨126⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨4000000⟩ false = ⟨126⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨4000001⟩ false = ⟨144⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨4499999⟩ false = ⟨144⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨4500000⟩ false = ⟨144⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨4500001⟩ false = ⟨162⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨4999999⟩ false = ⟨162⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨5000000⟩ false = ⟨162⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨5000001⟩ false = ⟨180⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨5499999⟩ false = ⟨180⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨5500000⟩ false = ⟨180⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨5500001⟩ false = ⟨240⟩ ∧
    -- Vulnerables / sustitutos: estrato siguiente y 360 meses en el último
    plazoMaximoConvenioMesesArt32_4 ⟨200000⟩ true = ⟨27⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨5500000⟩ true = ⟨240⟩ ∧
    plazoMaximoConvenioMesesArt32_4 ⟨5500001⟩ true = ⟨360⟩ ∧
    garantiaRequeridaConVulnerabilidadArt32_4 ⟨2000001⟩ true = .unaGarantiaPersonal ∧
    garantiaRequeridaConVulnerabilidadArt32_4 ⟨5000001⟩ true = .dosGarantiasPersonales ∧
    garantiaRequeridaConVulnerabilidadArt32_4 ⟨5500001⟩ true = .unaGarantiaReal := by
  decide

example :
    vinculacionPracticaSinDependenciaArt33 true true false = true ∧
    vinculacionPracticaSinDependenciaArt33 true true true = false ∧
    certificacionCualificacionValidaArt37 true true true = true ∧
    certificacionCualificacionValidaArt37 true true false = false ∧
    seguimientoCatalogoCualificacionesArt38 true true = true ∧
    seguimientoCatalogoCualificacionesArt38 false true = false ∧
    entornoDigitalConformeArt39 true true true = true ∧
    entornoDigitalConformeArt39 true false true = false ∧
    obligacionInternetGratuitoArt40 true false false = false ∧
    obligacionInternetGratuitoArt40 true false true = true ∧
    obligacionInternetGratuitoArt40 false true false = false ∧
    investigacionResponsableValidaArt43 true true true = true ∧
    investigacionResponsableValidaArt43 true false true = false ∧
    registroActorInvestigacionArt44 true = true ∧
    registroActorInvestigacionArt44 false = false ∧
    habilitadoPermisoAreaPrioritariaArt45 true true true false = false ∧
    habilitadoPermisoAreaPrioritariaArt45 true true true true = true ∧
    laboratorioAptoIncentivosArt46 true = true ∧
    laboratorioAptoIncentivosArt46 false = false ∧
    cumpleSeguridadInvestigacionArt47 true = true ∧
    cumpleSeguridadInvestigacionArt47 false = false ∧
    -- Art. 48 fronteras 5 años (4, 5, 6)
    acreditacionInvestigadorVigenteArt48 ⟨4⟩ false = true ∧
    acreditacionInvestigadorVigenteArt48 ⟨5⟩ false = true ∧
    acreditacionInvestigadorVigenteArt48 ⟨6⟩ false = false ∧
    acreditacionInvestigadorVigenteArt48 ⟨3⟩ true = false ∧
    cumpleParametrosAcreditacionInvestigadorArt49 true true true = true ∧
    cumpleParametrosAcreditacionInvestigadorArt49 false true true = false ∧
    procedimientoSancionAcreditacionArt50 true true = true ∧
    procedimientoSancionAcreditacionArt50 false true = false ∧
    categorizacionInvestigadorArt51 true true = true ∧
    categorizacionInvestigadorArt51 false true = false ∧
    regimenAplicablePersonalArt52 true false true = .regimenLOESPersonalAcademico ∧
    regimenAplicablePersonalArt52 false false true = .carreraInvestigadorCientifico ∧
    regimenAplicablePersonalArt52 false false false = .normativaPublicaGeneralSector ∧
    requisitosIngresoCarreraInvestigadorArt53 true true true = true ∧
    requisitosIngresoCarreraInvestigadorArt53 true false true = false ∧
    evaluacionPromocionAplicaLOSEPArt54 true = false ∧
    regimenDisciplinarioInvestigadorArt55 true true = true ∧
    regimenDisciplinarioInvestigadorArt55 true false = false ∧
    movilidadLicenciaInvestigadorArt56 true true = true ∧
    movilidadLicenciaInvestigadorArt56 true false = false := by
  decide

example :
    contratoOcasionalInvestigacionPermitidoArt57 true true = true ∧
    contratoOcasionalInvestigacionPermitidoArt57 false true = false ∧
    ingresosAdicionalesInvestigadorPermitidosArt58 true true = true ∧
    ingresosAdicionalesInvestigadorPermitidosArt58 false true = false ∧
    cesacionInvestigadorProcedeArt59 false true false = true ∧
    cesacionInvestigadorProcedeArt59 false false true = false ∧
    financiamientoNoReembolsableValidoArt60 true false = true ∧
    financiamientoNoReembolsableValidoArt60 true true = false ∧
    cumpleLineasInvestigacionArt61 true false = false ∧
    cumpleLineasInvestigacionArt61 false false = true ∧
    recuperacionFondosProporcionalArt63 true false = true ∧
    recuperacionFondosProporcionalArt63 true true = false ∧
    regimenBienesFondosPublicosArt64 true false true = false ∧
    regimenBienesFondosPublicosArt64 true true true = true ∧
    usoCompartidoLaboratorioValidoArt65 true true true = true ∧
    usoCompartidoLaboratorioValidoArt65 true false true = false ∧
    contratacionInvestigacionValidaArt66 true true true true false = true ∧
    contratacionInvestigacionValidaArt66 true true true true true = false ∧
    codigoEticoCompletoArt67
      [ .respetoVidaYBiodiversidad, .consentimientoInformadoPersonas
      , .consentimientoPrevioLibreInformadoPueblos, .proteccionDerechosParticipes
      , .proteccionDatosPersonales, .respetoAnimalesExperimentacion ] = true ∧
    codigoEticoCompletoArt67 [.respetoVidaYBiodiversidad] = false ∧
    investigacionBiodiversidadLicitaArt68 false false = false ∧
    investigacionBiodiversidadLicitaArt68 false true = true ∧
    accesoComercialGeneticoValidoArt69 true true false = true ∧
    accesoComercialGeneticoValidoArt69 true true true = false ∧
    proteccionGeneticaEndemicaArt70 true true = false ∧
    proteccionGeneticaEndemicaArt70 true false = true ∧
    depositoDuplicadoBancoGeneticoArt71 true true = true ∧
    depositoDuplicadoBancoGeneticoArt71 true false = false ∧
    importacionEspecimenesCientificosValidaArt72 true true = true ∧
    importacionEspecimenesCientificosValidaArt72 true false = false ∧
    participacionBeneficiosGeneticosValidaArt73 ⟨5000⟩ ⟨5000⟩ true true = true ∧
    participacionBeneficiosGeneticosValidaArt73 ⟨4999⟩ ⟨5000⟩ true true = false ∧
    participacionBeneficiosGeneticosValidaArt73 ⟨6000⟩ ⟨4000⟩ true false = false ∧
    registroInnovacionSocialSNIArt77 true false = false ∧
    registroInnovacionSocialSNIArt77 true true = true ∧
    servicioIncubacionValidoArt78 true true = true ∧
    servicioIncubacionValidoArt78 false true = false ∧
    -- Art. 79 fronteras 2 años (1, 2, 3)
    empresaAptaAceleracionArt79 ⟨1⟩ true = false ∧
    empresaAptaAceleracionArt79 ⟨2⟩ true = true ∧
    empresaAptaAceleracionArt79 ⟨3⟩ true = true ∧
    empresaAptaHabitatArt80 true true true = true ∧
    empresaAptaHabitatArt80 true false true = false ∧
    entidadInnovacionAptaIncentivosArt82 true = true ∧
    entidadInnovacionAptaIncentivosArt82 false = false ∧
    desagregacionTecnologicaValidaArt83 true true = true ∧
    desagregacionTecnologicaValidaArt83 false true = false ∧
    monitoreoTecnologicoIncorporadoArt84 true = true ∧
    monitoreoTecnologicoIncorporadoArt84 false = false ∧
    proteccionDerechosIntelectualesArt85 true true = true ∧
    proteccionDerechosIntelectualesArt85 true false = false := by
  decide

end LeyesEc.Fase7B.NivelA.COESC.Bloque01
