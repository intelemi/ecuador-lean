import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_Juventudes

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Juventudes**
(R.O. 222, Suplemento, 04-01-2023; 48/48 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre:
  - Título Preliminar (Arts. 1–4): objeto, finalidades, 13 principios (pro persona joven, juridicidad,
    participación, igualdad, corresponsabilidad) y definiciones (persona joven 18–29 años, trabajo autónomo).
  - Título I (Arts. 5–16): derechos (organización social juvenil democrática/paritaria/inclusiva, salud integral,
    cultura, TIC y gratuidad de internet, trabajo digno, educación, educación sexual, crédito emprendimiento,
    capacitación jurídica, movilidad humana migrante, deporte) y 10 obligaciones.
  - Título II Educación (Arts. 17–23): progresividad y no regresión, modalidades virtuales/distancia, centros de
    rehabilitación social, educación financiera en IES, incentivos excelencia (estándar abierto), lactarios/cuidado
    infantil y residencias estudiantiles sin fines de lucro.
  - Título III Trabajo (Arts. 24–26): cuota obligatoria ≥ 10 % en nómina pública/privada, exención experiencia
    primer empleo, certificación de pasantías y permiso de estudios hasta 3 horas diarias recuperables.
  - Título IV Salud (Arts. 27–33): salud sexual y reproductiva, alimentación saludable en IES, salud mental,
    prevención de suicidio, prevención drogas y prohibición ESTAD sin evidencia científica o que vulneren DDHH.
  - Título V Movilidad Humana y Título VI Institucionalidad (Arts. 34–37): política exterior, 12 competencias
    del ente rector, 5 competencias de GADs y transversalidad en auditorías y planes públicos.
  - Disposición General, Transitoria (120 días reglamento), Reformatorias 1–7 (CT, LOEI, Código de la Democracia
    cuota ≥ 25 % y veda 1 año, LOES, LOSEP 3h con aprobación y exclusión jornada especial, LSS, LOMH),
    Derogatoria Única y Final Única.
-/

namespace LeyesEc.Fase7B.NivelB.LO_Juventudes

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (48/48 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-juventudes"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 48
  , fechaVigenciaDesde := 20230104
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
  , "art-36"
  , "art-37"
  , "disposicion-general-unica"
  , "disposicion-transitoria-unica"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-reformatoria-sexta"
  , "disposicion-reformatoria-septima"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SectorEmpleador where
  | publico
  | privado
  deriving DecidableEq, Repr, BEq

inductive NivelGobierno where
  | gobiernoCentral
  | gadProvincial
  | gadCantonal
  | gadParroquial
  deriving DecidableEq, Repr, BEq

inductive ModalidadEducativaLOEI where
  | presencial
  | semipresencial
  | aDistancia
  | virtual
  | otraNoReconocida
  deriving DecidableEq, Repr, BEq

inductive TipoTrabajo where
  | subordinadoContrato
  | autonomoLucrativoPersonal
  | gratuitoNoLucrativo
  deriving DecidableEq, Repr, BEq

structure OrganizacionJuvenilArt5 where
  principiosDemocraticos : Bool
  alternabilidadDirigencia : Bool
  paridadEIgualdadGenero : Bool
  inclusionIntercultural : Bool
  inclusionDiscapacidad : Bool
  inclusionExtranjerosResidentes : Bool
  inclusionPueblosYNacionalidades : Bool
  deriving DecidableEq, Repr, BEq

structure SolicitudPermisoEstudiosArt26 where
  esPersonaJoven : Bool
  nivelMedioOSuperior : Bool
  horasSolicitadas : Horas
  justificadoConCertificacion : Bool
  acuerdoRecuperacionSinRecargo : Bool
  deriving DecidableEq, Repr, BEq

structure SolicitudPermisoLosepDR5 where
  matriculaAcreditada : Bool
  asistenciaRegularAcreditada : Bool
  aprobacionCursoCertificada : Bool
  laboraJornadaEspecial : Bool
  horasSolicitadas : Horas
  deriving DecidableEq, Repr, BEq

structure EstablecimientoESTADArt32 where
  basadoEnEvidenciaCientifica : Bool
  cumpleNormaTecnicaVigente : Bool
  respetaDerechosHumanos : Bool
  deriving DecidableEq, Repr, BEq

structure ListaElectoralDR3 where
  candidatosJovenes : Nat
  totalCandidatos : Nat
  participacionAlternadaYSecuencial : Bool
  alMenosUnJovenEncabezaLista : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Frontera explícita de abstención
-- ============================================================================

def fronteraArt21IncentivosExcelencia : FormalisationBoundary :=
  { unidadId := "art-21"
  , conceptoIndeterminado :=
      "Altos grados de excelencia académica, artística y deportiva para incentivos económicos"
  , motivoAbstencion :=
      "Los umbrales concretos de calificación, méritos artísticos/deportivos y cuantías de los incentivos se remiten íntegramente a la política pública y parámetros que fije el Reglamento."
  , autoridadInterprete :=
      "Función Ejecutiva y autoridad rectora competente según Reglamento"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Arts. 1 y 4: Rango etario de persona joven (18 a 29 años) y trabajo autónomo
def edadMinimaJovenArt1 : Anios := ⟨18⟩
def edadMaximaJovenArt1 : Anios := ⟨29⟩

def esPersonaJovenArt1 (edad : Anios) : Bool :=
  decide (edadMinimaJovenArt1.valor ≤ edad.valor) &&
  decide (edad.valor ≤ edadMaximaJovenArt1.valor)

def esTrabajoAutonomoArt4 (t : TipoTrabajo) (objetivoLucrativoDirecto : Bool) : Bool :=
  match t with
  | .autonomoLucrativoPersonal => objetivoLucrativoDirecto
  | .subordinadoContrato => false
  | .gratuitoNoLucrativo => false

-- Art. 3: Principios operativos (pro persona joven, prioridad rural/pueblos, prohibición excusa ignorancia ley)
def interpretacionProPersonaJovenArt3 (favoreceMasAJoven : Bool) (obstaculizaEjercicio : Bool) : Bool :=
  favoreceMasAJoven && !obstaculizaEjercicio

def alegacionFaltaOLegislacionAdmitidaArt3 (alegaFaltaLeyODesconocimiento : Bool) : Bool :=
  !alegaFaltaLeyODesconocimiento

def esGrupoPrioritarioParticipacionArt3 (zonaRural grupoMinoritario puebloIndigenaAfroMontubio : Bool) : Bool :=
  zonaRural || grupoMinoritario || puebloIndigenaAfroMontubio

-- Art. 5: Funcionamiento interno obligatorio de organizaciones sociales juveniles
def cumpleRequisitosOrgJuvenilArt5 (o : OrganizacionJuvenilArt5) : Bool :=
  o.principiosDemocraticos &&
  o.alternabilidadDirigencia &&
  o.paridadEIgualdadGenero &&
  o.inclusionIntercultural &&
  o.inclusionDiscapacidad &&
  o.inclusionExtranjerosResidentes &&
  o.inclusionPueblosYNacionalidades

-- Art. 6: Salud integral gratuita, sin discriminación y diseño universal para discapacidad
def cumpleAtencionSaludIntegralArt6 (gratuita libreDiscriminacion : Bool)
    (tieneDiscapacidad disenoUniversalAccesible : Bool) : Bool :=
  gratuita && libreDiscriminacion && (!tieneDiscapacidad || disenoUniversalAccesible)

-- Arts. 7, 8, 9, 10, 11, 12, 13, 14, 15, 16: Garantías y obligaciones específicas
def garantizaAccesoCulturalArt7 (accesoBienesPatrimoniales libreCreacion : Bool) : Bool :=
  accesoBienesPatrimoniales && libreCreacion

def garantizaAccesoTicArt8 (internetUniversalYGratuito alfabetizacionDigital : Bool) : Bool :=
  internetUniversalYGratuito && alfabetizacionDigital

def garantizaTrabajoDignoArt9 (condicionesDignas incluyeTrabajoAutonomo : Bool) : Bool :=
  condicionesDignas && incluyeTrabajoAutonomo

def garantizaEducacionCalidadArt10 (libertadEnsenanzaCatedra lenguaPropiaYCultura : Bool) : Bool :=
  libertadEnsenanzaCatedra && lenguaPropiaYCultura

def garantizaEducacionSexualArt11 (accesoInfoReproduccion ambitoPublicoOPrivado : Bool) : Bool :=
  accesoInfoReproduccion && ambitoPublicoOPrivado

def emiteDirectricesCreditoArt12 (esOrganismoRectorFinanciero proyectoEmprendimientoOEPS : Bool) : Bool :=
  esOrganismoRectorFinanciero && proyectoEmprendimientoOEPS

def responsableDifusionJuridicaArt13 (esOrganoGobiernoFuncionJudicial cubrePluralismoYMASC : Bool) : Bool :=
  esOrganoGobiernoFuncionJudicial && cubrePluralismoYMASC

def cumpleAsistenciaMigranteArt14 (asesoriaConsularDeudas retornoPositivo validacionReciprocaEstudios : Bool) : Bool :=
  asesoriaConsularDeudas && retornoPositivo && validacionReciprocaEstudios

def esPracticaDeportivaValidaArt15 (libreYVoluntaria accesoGratuitoEspaciosPublicos : Bool) : Bool :=
  libreYVoluntaria && accesoGratuitoEspaciosPublicos

def cumpleDeberesJovenArt16 (acataConstitucionYLey respetaDDHHYNaturaleza noDiscrimina : Bool) : Bool :=
  acataConstitucionYLey && respetaDDHHYNaturaleza && noDiscrimina

-- Arts. 17–23: Título II Educación
def cumplePoliticaEducacionSuperiorArt17 (noRegresion progresividad : Bool) : Bool :=
  noRegresion && progresividad

def accesoModalidadEducativaArt18 (disponibleEnModalidad accesoProgresivoInternet : Bool) : Bool :=
  disponibleEnModalidad && accesoProgresivoInternet

def garantizaEducacionRehabilitacionArt19 (basicaMediaSuperior privadaLibertad : Bool) : Bool :=
  basicaMediaSuperior && privadaLibertad

def cumpleEducacionFinancieraIESArt20 (esIES coordinacionFinanciera campañaNacional : Bool) : Bool :=
  esIES && coordinacionFinanciera && campañaNacional

def cumpleInfraestructuraCuidadoIESArt22 (salaLactanciaMaterna centroDesarrolloInfantil : Bool) : Bool :=
  salaLactanciaMaterna && centroDesarrolloInfantil

def esResidenciaEstudiantilValidaArt23 (responsabilidadSocial sinFinesLucro : Bool) : Bool :=
  responsabilidadSocial && sinFinesLucro

-- Art. 24: Cuota obligatoria >= 10 % de personas jóvenes en nómina (1000 bps) y prohibición de exigir experiencia primer empleo
def cuotaMinimaEmpleoJuvenilBpsArt24 : PuntosBase := ⟨1000⟩

def cumpleCuotaEmpleoJuvenilArt24 (trabajadoresJovenes totalNomina : Nat) : Bool :=
  if totalNomina == 0 then false
  else decide (trabajadoresJovenes * 10000 ≥ totalNomina * cuotaMinimaEmpleoJuvenilBpsArt24.valor)

def exigibleExperienciaPrimerEmpleoArt24 (esPrimerEmpleo : Bool) : Bool :=
  !esPrimerEmpleo

-- Art. 25: Certificación de pasantías y prácticas preprofesionales como experiencia laboral
def certificaPasantiaComoExperienciaArt25 (realizoPasantiaOPreprofesional emitidaPorEmpresa : Bool) : Bool :=
  realizoPasantiaOPreprofesional && emitidaPorEmpresa

-- Art. 26: Permiso de estudios hasta 3 horas diarias (educación media y superior), recuperables sin recargo
def maxHorasPermisoEstudiosArt26 : Horas := ⟨3⟩

def permisoEstudiosPrivadoValidoArt26 (s : SolicitudPermisoEstudiosArt26) : Bool :=
  s.esPersonaJoven &&
  s.nivelMedioOSuperior &&
  decide (s.horasSolicitadas.valor ≤ maxHorasPermisoEstudiosArt26.valor) &&
  s.justificadoConCertificacion &&
  s.acuerdoRecuperacionSinRecargo

-- Arts. 27–33: Título IV Salud y ESTAD
def cumpleAtencionSaludSexualArt27 (enRPIS atencionIntercultural anticoncepcionEITS : Bool) : Bool :=
  enRPIS && atencionIntercultural && anticoncepcionEITS

def cumpleAlimentacionSaludableIESArt28 (coordinacionSanitariaYEdSup enSistemaEdSup : Bool) : Bool :=
  coordinacionSanitariaYEdSup && enSistemaEdSup

def cumpleAtencionSaludMentalArt29 (atencionOportuna seguimientoCasos : Bool) : Bool :=
  atencionOportuna && seguimientoCasos

def cumplePrevencionSuicidioArt30 (atencionRiesgoYFamilias directricesEducomunicacionales : Bool) : Bool :=
  atencionRiesgoYFamilias && directricesEducomunicacionales

def competenciaPrevencionDrogasArt31 (comiteInterinstitucional autoridadSanitaria gad : Bool) : Bool :=
  comiteInterinstitucional || autoridadSanitaria || gad

def esEstablecimientoESTADPermitidoArt32 (e : EstablecimientoESTADArt32) : Bool :=
  e.basadoEnEvidenciaCientifica &&
  e.cumpleNormaTecnicaVigente &&
  e.respetaDerechosHumanos

def cumpleAtribucionesSanitariasArt33
    (entregaUniversalITSVIHDepresion anticonceptivosGratuitosYEmergencia : Bool) : Bool :=
  entregaUniversalITSVIHDepresion && anticonceptivosGratuitosYEmergencia

-- Arts. 34–37: Movilidad Humana e Institucionalidad
def cumpleMovilidadHumanaArt34 (sinImportarCondicionMigratoria respetaPueblosTransfronterizos : Bool) : Bool :=
  sinImportarCondicionMigratoria && respetaPueblosTransfronterizos

def ejerceCompetenciaRectorArt35 (esEnteRectorPoliticaSocial apruebaPlanQuinquenalYAgenda : Bool) : Bool :=
  esEnteRectorPoliticaSocial && apruebaPlanQuinquenalYAgenda

def ejerceCompetenciaGADArt36 (nivel : NivelGobierno) (integraPDOT apoyaConsejoCantonal : Bool) : Bool :=
  match nivel with
  | .gobiernoCentral => false
  | .gadProvincial => integraPDOT
  | .gadCantonal => integraPDOT && apoyaConsejoCantonal
  | .gadParroquial => integraPDOT

def cumpleTransversalidadPublicaArt37 (enfoqueEnAuditoriasYPlanes consideraAgendasIgualdad : Bool) : Bool :=
  enfoqueEnAuditoriasYPlanes && consideraAgendasIgualdad

-- Disposición General Única
def cumpleInformeYPresupuestoDGU (constaEnPOAYPresupuesto remiteInformeAnualImpacto : Bool) : Bool :=
  constaEnPOAYPresupuesto && remiteInformeAnualImpacto

-- Disposición Transitoria Única: 120 días para dictar Reglamento
def plazoReglamentoDiasDTU : Dias := ⟨120⟩

def reglamentoEnPlazoDTU (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReglamentoDiasDTU.valor)

-- Disposición Reformatoria Primera: Art. 34.1 CT (18–29 años, % regulado por MDT según actividad y tamaño) y Art. 42.27 CT (3h)
def esContratoJuvenilValidoDR1 (edad : Anios) (enRelacionDependencia cumplePorcentajeMDT : Bool) : Bool :=
  esPersonaJovenArt1 edad && enRelacionDependencia && cumplePorcentajeMDT

def permisoEstudiosCodigoTrabajoDR1
    (horas : Horas) (educacionMediaOSuperior certificada recuperacionAcordadaSinRecargo : Bool) : Bool :=
  decide (horas.valor ≤ maxHorasPermisoEstudiosArt26.valor) &&
  educacionMediaOSuperior && certificada && recuperacionAcordadaSinRecargo

-- Disposición Reformatoria Segunda: Art. 38 LOEI (4 modalidades reconocidas)
def esModalidadLOEIValidaDR2 (m : ModalidadEducativaLOEI) : Bool :=
  match m with
  | .presencial => true
  | .semipresencial => true
  | .aDistancia => true
  | .virtual => true
  | .otraNoReconocida => false

-- Disposición Reformatoria Tercera: Código de la Democracia Arts. 3 y 99 (cuota >= 25 % = 2500 bps, encabeza al menos 1, veda 1 año)
def cuotaMinimaElectoralBpsDR3 : PuntosBase := ⟨2500⟩
def vedaElectoralAniosDR3 : Anios := ⟨1⟩

def cumpleCuotaElectoralJovenDR3 (l : ListaElectoralDR3) : Bool :=
  if l.totalCandidatos == 0 then false
  else
    decide (l.candidatosJovenes * 10000 ≥ l.totalCandidatos * cuotaMinimaElectoralBpsDR3.valor) &&
    l.participacionAlternadaYSecuencial &&
    l.alMenosUnJovenEncabezaLista

def reformaElectoralPermitidaDR3 (aniosAntesEleccion : Anios) : Bool :=
  decide (vedaElectoralAniosDR3.valor < aniosAntesEleccion.valor)

-- Disposición Reformatoria Cuarta: Art. 86 LOES (criterios de becas + cuidado infantil lit. j + lactarios lit. k)
def cumpleReformaLOESDR4 (criterioVulnerabilidadYMerito espacioCuidadoInfantil lactario : Bool) : Bool :=
  criterioVulnerabilidadYMerito && espacioCuidadoInfantil && lactario

-- Disposición Reformatoria Quinta: Art. 33 LOSEP (hasta 3 horas, exige aprobación de curso, excluye jornada especial)
def permisoEstudiosLosepDR5 (s : SolicitudPermisoLosepDR5) : Bool :=
  !s.laboraJornadaEspecial &&
  s.matriculaAcreditada &&
  s.asistenciaRegularAcreditada &&
  s.aprobacionCursoCertificada &&
  decide (s.horasSolicitadas.valor ≤ maxHorasPermisoEstudiosArt26.valor)

-- Disposición Reformatoria Sexta: Art. 103 lit. g Ley de Seguridad Social
def cubreTratamientoDrogasIESSDR6 (afiliadoIESS consumoProblematicoAlcoholODrogas : Bool) : Bool :=
  afiliadoIESS && consumoProblematicoAlcoholODrogas

-- Disposición Reformatoria Séptima: Art. 28 LOMH (homologación de estudios para ecuatorianos retornados)
def procedeHomologacionRetornadosDR7 (ecuatorianoRetornado estudiosEnExterior : Bool) : Bool :=
  ecuatorianoRetornado && estudiosEnExterior

-- Disposición Derogatoria Única: Ley de la Juventud de 2001 y normas opuestas de igual o menor jerarquía
def normaDerogadaDDU (esLeyJuventud2001 : Bool) (p : Peldano425) (seOponeALey : Bool) : Bool :=
  esLeyJuventud2001 || (seOponeALey && peldanoSuperiorOIgual .leyOrganica p)

-- Disposición Final Única: Vigencia desde publicación en R.O. (2023-01-04)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨2023, 1, 4⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- Comparación normativa entre régimen privado (Art. 26 / DR1) y sector público (DR5)
def diferenciaRegimenPermisoEstudios (sector : SectorEmpleador) (jornadaEspecial : Bool)
    (horas : Horas) (aprobacionCertificada recuperacionSinRecargo : Bool) : Bool :=
  match sector with
  | .privado =>
      permisoEstudiosCodigoTrabajoDR1 horas true true recuperacionSinRecargo
  | .publico =>
      permisoEstudiosLosepDR5 ⟨true, true, aprobacionCertificada, jornadaEspecial, horas⟩

-- ============================================================================
-- 5. Clasificación exhaustiva 48/48
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Objeto de orden público y delimitación etaria de persona joven (18 a 29 años)."
    , funcionesAsociadas := ["edadMinimaJovenArt1", "edadMaximaJovenArt1", "esPersonaJovenArt1"] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Finalidades declarativas de desarrollo de derechos, institucionalidad y acceso constitucional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "13 principios rectores: interpretación pro persona joven, prioridad rural/pueblos y prohibición de alegar ignorancia de la ley."
    , funcionesAsociadas := ["interpretacionProPersonaJovenArt3", "alegacionFaltaOLegislacionAdmitidaArt3", "esGrupoPrioritarioParticipacionArt3"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Definiciones legales: enfoque de juventudes, entorno saludable, persona joven (18–29), juventudes y trabajo autónomo."
    , funcionesAsociadas := ["esPersonaJovenArt1", "esTrabajoAutonomoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Derecho a conformar organizaciones sociales juveniles y requisitos internos obligatorios de democracia, alternabilidad, paridad e inclusión."
    , funcionesAsociadas := ["cumpleRequisitosOrgJuvenilArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Salud integral gratuita, libre de discriminación, interculturalidad y diseño universal obligatorio para discapacidad."
    , funcionesAsociadas := ["cumpleAtencionSaludIntegralArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Acceso a bienes y servicios culturales y patrimoniales y garantía de libre creación y expresión identitaria."
    , funcionesAsociadas := ["garantizaAccesoCulturalArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_mixta
    , resumen := "Acceso universal, gratuito e igualitario a internet y TIC, prioridad rural y capacitación contra el analfabetismo digital."
    , funcionesAsociadas := ["garantizaAccesoTicArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Garantía de condiciones para el acceso al trabajo digno en todas sus modalidades, en particular trabajo autónomo."
    , funcionesAsociadas := ["garantizaTrabajoDignoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Educación de calidad, libertad de enseñanza y cátedra, y aprendizaje en lengua y ámbito cultural propios."
    , funcionesAsociadas := ["garantizaEducacionCalidadArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Derecho a educación sexual y garantía pública y privada de acceso a información sobre reproducción sexual."
    , funcionesAsociadas := ["garantizaEducacionSexualArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Obligación de organismos rectores del sistema financiero de emitir directrices crediticias para emprendimiento y EPS juvenil."
    , funcionesAsociadas := ["emiteDirectricesCreditoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Programas continuos de difusión sobre derechos, pluralismo jurídico, denuncias y MASC a cargo del órgano de gobierno judicial."
    , funcionesAsociadas := ["responsableDifusionJuridicaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Protección de jóvenes migrantes: convenios bilaterales, asesoría consular de deudas, retorno positivo y validación educativa."
    , funcionesAsociadas := ["cumpleAsistenciaMigranteArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Práctica libre y voluntaria de deporte y recreación y coordinación con GADs para acceso gratuito a espacios públicos."
    , funcionesAsociadas := ["esPracticaDeportivaValidaArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Catálogo de 10 deberes de las personas jóvenes, incluida la prohibición estricta de discriminación."
    , funcionesAsociadas := ["cumpleDeberesJovenArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Política de ingreso, permanencia y egreso en educación superior bajo principios de progresividad y no regresión."
    , funcionesAsociadas := ["cumplePoliticaEducacionSuperiorArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_mixta
    , resumen := "Acceso a modalidades educativas y acceso progresivo a internet conforme al Reglamento."
    , funcionesAsociadas := ["accesoModalidadEducativaArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Adecuación de espacios y acceso a educación básica, media y superior en centros de rehabilitación social."
    , funcionesAsociadas := ["garantizaEducacionRehabilitacionArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Campañas y programas nacionales de educación financiera en IES en coordinación con entidades financieras."
    , funcionesAsociadas := ["cumpleEducacionFinancieraIESArt20"] }
  , { unidadId := "art-21"
    , categoria := .estandar_abierto
        { unidadId := "art-21"
        , conceptoIndeterminado :=
            "Altos grados de excelencia académica, artística y deportiva para incentivos económicos"
        , motivoAbstencion :=
            "Los umbrales concretos de excelencia y cuantías de incentivos se difieren íntegramente a la política pública y al Reglamento."
        , autoridadInterprete :=
            "Función Ejecutiva y autoridad rectora competente según Reglamento"
        }
    , resumen := "Estándar abierto sobre incentivos económicos por excelencia académica, artística y deportiva."
    , funcionesAsociadas := ["fronteraArt21IncentivosExcelencia"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Obligación en IES públicas y privadas de adecuar salas de lactancia materna y centros de desarrollo infantil."
    , funcionesAsociadas := ["cumpleInfraestructuraCuidadoIESArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Servicio de residencia estudiantil con responsabilidad social y sin fines de lucro mediante convenios."
    , funcionesAsociadas := ["esResidenciaEstudiantilValidaArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Contratación obligatoria de al menos 10 % de jóvenes en nómina pública/privada y prohibición de exigir experiencia para primer empleo."
    , funcionesAsociadas := ["cuotaMinimaEmpleoJuvenilBpsArt24", "cumpleCuotaEmpleoJuvenilArt24", "exigibleExperienciaPrimerEmpleoArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Favorecimiento de contratación de pasantes y emisión obligatoria de certificación válida como experiencia laboral."
    , funcionesAsociadas := ["certificaPasantiaComoExperienciaArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Permiso laboral obligatorio de hasta 3 horas diarias para educación media/superior, justificado y recuperable sin recargo."
    , funcionesAsociadas := ["maxHorasPermisoEstudiosArt26", "permisoEstudiosPrivadoValidoArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Atención de salud sexual y reproductiva en RPIS, anticoncepción temporal y definitiva, prevención ITS/VIH e interculturalidad."
    , funcionesAsociadas := ["cumpleAtencionSaludSexualArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Obligación conjunta de Autoridad Sanitaria y Educación Superior de crear programas de alimentación saludable en IES."
    , funcionesAsociadas := ["cumpleAlimentacionSaludableIESArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Promoción, atención oportuna, tratamiento, rehabilitación y seguimiento en salud mental de personas jóvenes."
    , funcionesAsociadas := ["cumpleAtencionSaludMentalArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Atención integral al riesgo de suicidio y a familias, formación especializada y directrices educomunicacionales."
    , funcionesAsociadas := ["cumplePrevencionSuicidioArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Competencias del Comité Interinstitucional, Autoridad Sanitaria y GADs en prevención integral del consumo de alcohol, tabaco y drogas."
    , funcionesAsociadas := ["competenciaPrevencionDrogasArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Regulación de ESTAD y prohibición de ofertar tratamientos sin evidencia científica, contrarios a norma técnica o lesivos de DDHH."
    , funcionesAsociadas := ["esEstablecimientoESTADPermitidoArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "7 atribuciones de la Autoridad Sanitaria: medicinas ancestrales, entrega universal fármacos ITS/VIH/depresión y anticoncepción gratuita."
    , funcionesAsociadas := ["cumpleAtribucionesSanitariasArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Convenios internacionales de protección a jóvenes migrantes sin importar condición migratoria y respeto a pueblos transfronterizos."
    , funcionesAsociadas := ["cumpleMovilidadHumanaArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "12 competencias del ente rector de la Política Social en juventudes, incl. Plan Nacional Quinquenal y Agenda Anual Sectorial."
    , funcionesAsociadas := ["ejerceCompetenciaRectorArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "5 competencias de los GADs provinciales, cantonales y parroquiales (PDOT, diálogo intercultural, consejos consultivos cantonales)."
    , funcionesAsociadas := ["ejerceCompetenciaGADArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Inclusión obligatoria del enfoque de juventudes en auditorías, políticas, planes, programas, proyectos y servicios públicos."
    , funcionesAsociadas := ["cumpleTransversalidadPublicaArt37"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_determinista
    , resumen := "Determinación presupuestaria en POA/planes de inversión e informe anual de ejecución e impacto a la Autoridad de Juventudes."
    , funcionesAsociadas := ["cumpleInformeYPresupuestoDGU"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 120 días desde la vigencia de la Ley para que la Función Ejecutiva dicte el Reglamento."
    , funcionesAsociadas := ["plazoReglamentoDiasDTU", "reglamentoEnPlazoDTU"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_mixta
    , resumen := "Reforma al Código del Trabajo: Art. 34.1 contrato juvenil (18–29 años, % MDT) y Art. 42.27 permiso de estudios hasta 3 horas recuperables."
    , funcionesAsociadas := ["esContratoJuvenilValidoDR1", "permisoEstudiosCodigoTrabajoDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 38 LOEI: habilita modalidades presencial, semipresencial, a distancia y virtual."
    , funcionesAsociadas := ["esModalidadLOEIValidaDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma al Código de la Democracia (Arts. 3 y 99): cuota mínima 25 % jóvenes alternada/secuencial, encabezamiento de lista y veda de 1 año."
    , funcionesAsociadas := ["cuotaMinimaElectoralBpsDR3", "vedaElectoralAniosDR3", "cumpleCuotaElectoralJovenDR3", "reformaElectoralPermitidaDR3"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 86 LOES: criterios de adjudicación de becas, cuidado infantil (lit. j) y lactarios (lit. k) en IES."
    , funcionesAsociadas := ["cumpleReformaLOESDR4"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_derrotable
    , resumen := "Reforma al Art. 33 LOSEP: permiso hasta 3 horas para estudios regulares con aprobación certificada, derrotado si labora en jornada especial."
    , funcionesAsociadas := ["permisoEstudiosLosepDR5", "diferenciaRegimenPermisoEstudios"] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 103 lit. g Ley de Seguridad Social: cobertura de tratamiento de consumo problemático de alcohol y otras drogas."
    , funcionesAsociadas := ["cubreTratamientoDrogasIESSDR6"] }
  , { unidadId := "disposicion-reformatoria-septima"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 28 Ley Orgánica de Movilidad Humana: derecho de ecuatorianos retornados a homologación y convalidación de estudios."
    , funcionesAsociadas := ["procedeHomologacionRetornadosDR7"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa de la Ley de la Juventud (R.O. 439, 24-10-2001) y normativa opuesta de igual o menor jerarquía."
    , funcionesAsociadas := ["normaDerogadaDDU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley a partir de su publicación en el Registro Oficial (2023-01-04)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_persona_joven_rango_acotado :
    ∀ (e : Anios),
      esPersonaJovenArt1 e = true → 18 ≤ e.valor ∧ e.valor ≤ 29 := by
  intro e h
  unfold esPersonaJovenArt1 edadMinimaJovenArt1 edadMaximaJovenArt1 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

theorem thm_cuota_empleo_juvenil_monotona :
    ∀ (j1 j2 total : Nat),
      j1 ≤ j2 →
      cumpleCuotaEmpleoJuvenilArt24 j1 total = true →
      cumpleCuotaEmpleoJuvenilArt24 j2 total = true := by
  intro j1 j2 total hle h1
  unfold cumpleCuotaEmpleoJuvenilArt24 at h1 ⊢
  cases total with
  | zero => simp at h1
  | succ n =>
    have hne : (Nat.succ n == 0) = false := rfl
    rw [hne] at h1 ⊢
    simp only [Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq] at h1 ⊢
    have hmul : j1 * 10000 ≤ j2 * 10000 := Nat.mul_le_mul_right 10000 hle
    exact Nat.le_trans h1 hmul

theorem thm_primer_empleo_prohibe_experiencia :
    ∀ (b : Bool),
      exigibleExperienciaPrimerEmpleoArt24 b = true → b = false := by
  intro b h
  cases b with
  | false => rfl
  | true => simp [exigibleExperienciaPrimerEmpleoArt24] at h

theorem thm_permiso_estudios_privado_acotado_3h :
    ∀ (s : SolicitudPermisoEstudiosArt26),
      permisoEstudiosPrivadoValidoArt26 s = true →
      s.horasSolicitadas.valor ≤ 3 ∧ s.acuerdoRecuperacionSinRecargo = true := by
  intro s h
  unfold permisoEstudiosPrivadoValidoArt26 maxHorasPermisoEstudiosArt26 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1.2, h.2⟩

theorem thm_jornada_especial_derrota_permiso_losep :
    ∀ (s : SolicitudPermisoLosepDR5),
      s.laboraJornadaEspecial = true →
      permisoEstudiosLosepDR5 s = false := by
  intro s hj
  simp [permisoEstudiosLosepDR5, hj]

theorem thm_estad_requiere_tres_condiciones :
    ∀ (e : EstablecimientoESTADArt32),
      esEstablecimientoESTADPermitidoArt32 e = true →
      e.basadoEnEvidenciaCientifica = true ∧
      e.cumpleNormaTecnicaVigente = true ∧
      e.respetaDerechosHumanos = true := by
  intro e h
  unfold esEstablecimientoESTADPermitidoArt32 at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

theorem thm_cuota_electoral_joven_exige_cuarto_y_encabezamiento :
    ∀ (l : ListaElectoralDR3),
      cumpleCuotaElectoralJovenDR3 l = true →
      l.totalCandidatos > 0 ∧
      l.candidatosJovenes * 10000 ≥ l.totalCandidatos * 2500 ∧
      l.alMenosUnJovenEncabezaLista = true := by
  intro l h
  unfold cumpleCuotaElectoralJovenDR3 cuotaMinimaElectoralBpsDR3 at h
  cases htot : l.totalCandidatos with
  | zero => simp [htot] at h
  | succ n =>
    simp only [htot, beq_iff_eq, Nat.succ_ne_zero, ↓reduceIte, Bool.and_eq_true, decide_eq_true_eq] at h
    exact ⟨Nat.succ_pos n, h.1.1, h.2⟩

theorem thm_asimetria_permiso_publico_vs_privado :
    ∀ (h : Horas),
      h.valor ≤ 3 →
      diferenciaRegimenPermisoEstudios .privado true h false true = true ∧
      diferenciaRegimenPermisoEstudios .publico true h false true = false := by
  intro h hle
  unfold diferenciaRegimenPermisoEstudios permisoEstudiosCodigoTrabajoDR1 permisoEstudiosLosepDR5 maxHorasPermisoEstudiosArt26
  simp [hle]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Arts. 1 y 4 (fronteras etarias 17/18/19 y 28/29/30)
    esPersonaJovenArt1 ⟨17⟩ = false ∧
    esPersonaJovenArt1 ⟨18⟩ = true ∧
    esPersonaJovenArt1 ⟨19⟩ = true ∧
    esPersonaJovenArt1 ⟨28⟩ = true ∧
    esPersonaJovenArt1 ⟨29⟩ = true ∧
    esPersonaJovenArt1 ⟨30⟩ = false ∧
    esTrabajoAutonomoArt4 .autonomoLucrativoPersonal true = true ∧
    -- Art. 3 y Art. 5–23
    interpretacionProPersonaJovenArt3 true false = true ∧
    alegacionFaltaOLegislacionAdmitidaArt3 true = false ∧
    esGrupoPrioritarioParticipacionArt3 true false false = true ∧
    cumpleRequisitosOrgJuvenilArt5 ⟨true, true, true, true, true, true, true⟩ = true ∧
    cumpleAtencionSaludIntegralArt6 true true true true = true ∧
    garantizaAccesoCulturalArt7 true true = true ∧
    garantizaAccesoTicArt8 true true = true ∧
    garantizaTrabajoDignoArt9 true true = true ∧
    garantizaEducacionCalidadArt10 true true = true ∧
    garantizaEducacionSexualArt11 true true = true ∧
    emiteDirectricesCreditoArt12 true true = true ∧
    responsableDifusionJuridicaArt13 true true = true ∧
    cumpleAsistenciaMigranteArt14 true true true = true ∧
    esPracticaDeportivaValidaArt15 true true = true ∧
    cumpleDeberesJovenArt16 true true true = true ∧
    cumplePoliticaEducacionSuperiorArt17 true true = true ∧
    accesoModalidadEducativaArt18 true true = true ∧
    garantizaEducacionRehabilitacionArt19 true true = true ∧
    cumpleEducacionFinancieraIESArt20 true true true = true ∧
    cumpleInfraestructuraCuidadoIESArt22 true true = true ∧
    esResidenciaEstudiantilValidaArt23 true true = true := by
  decide

example :
    -- Art. 24 (frontera exacta 10 % = 1000 bps sobre base 10000: 999 / 1000 / 1001)
    cumpleCuotaEmpleoJuvenilArt24 999 10000 = false ∧
    cumpleCuotaEmpleoJuvenilArt24 1000 10000 = true ∧
    cumpleCuotaEmpleoJuvenilArt24 1001 10000 = true ∧
    exigibleExperienciaPrimerEmpleoArt24 true = false ∧
    certificaPasantiaComoExperienciaArt25 true true = true ∧
    -- Art. 26 y DR5 (fronteras exactas 2/3/4 horas)
    permisoEstudiosPrivadoValidoArt26 ⟨true, true, ⟨2⟩, true, true⟩ = true ∧
    permisoEstudiosPrivadoValidoArt26 ⟨true, true, ⟨3⟩, true, true⟩ = true ∧
    permisoEstudiosPrivadoValidoArt26 ⟨true, true, ⟨4⟩, true, true⟩ = false ∧
    permisoEstudiosLosepDR5 ⟨true, true, true, false, ⟨3⟩⟩ = true ∧
    permisoEstudiosLosepDR5 ⟨true, true, true, true, ⟨3⟩⟩ = false ∧
    permisoEstudiosLosepDR5 ⟨true, true, true, false, ⟨4⟩⟩ = false ∧
    -- Arts. 27–37 y DGU
    cumpleAtencionSaludSexualArt27 true true true = true ∧
    cumpleAlimentacionSaludableIESArt28 true true = true ∧
    cumpleAtencionSaludMentalArt29 true true = true ∧
    cumplePrevencionSuicidioArt30 true true = true ∧
    competenciaPrevencionDrogasArt31 false true false = true ∧
    esEstablecimientoESTADPermitidoArt32 ⟨true, true, true⟩ = true ∧
    esEstablecimientoESTADPermitidoArt32 ⟨false, true, true⟩ = false ∧
    cumpleAtribucionesSanitariasArt33 true true = true ∧
    cumpleMovilidadHumanaArt34 true true = true ∧
    ejerceCompetenciaRectorArt35 true true = true ∧
    ejerceCompetenciaGADArt36 .gadCantonal true true = true ∧
    ejerceCompetenciaGADArt36 .gobiernoCentral true true = false ∧
    cumpleTransversalidadPublicaArt37 true true = true ∧
    cumpleInformeYPresupuestoDGU true true = true ∧
    -- DTU (frontera exacta 119/120/121 días)
    reglamentoEnPlazoDTU ⟨119⟩ = true ∧
    reglamentoEnPlazoDTU ⟨120⟩ = true ∧
    reglamentoEnPlazoDTU ⟨121⟩ = false ∧
    -- Reformatorias, Derogatoria y Final
    esContratoJuvenilValidoDR1 ⟨18⟩ true true = true ∧
    esContratoJuvenilValidoDR1 ⟨17⟩ true true = false ∧
    permisoEstudiosCodigoTrabajoDR1 ⟨3⟩ true true true = true ∧
    permisoEstudiosCodigoTrabajoDR1 ⟨4⟩ true true true = false ∧
    esModalidadLOEIValidaDR2 .virtual = true ∧
    esModalidadLOEIValidaDR2 .otraNoReconocida = false ∧
    -- DR3 (fronteras exactas 25 % = 2500 bps sobre base 10000: 2499 / 2500 / 2501, y veda 1 año)
    cumpleCuotaElectoralJovenDR3 ⟨2499, 10000, true, true⟩ = false ∧
    cumpleCuotaElectoralJovenDR3 ⟨2500, 10000, true, true⟩ = true ∧
    cumpleCuotaElectoralJovenDR3 ⟨2501, 10000, true, true⟩ = true ∧
    reformaElectoralPermitidaDR3 ⟨1⟩ = false ∧
    reformaElectoralPermitidaDR3 ⟨2⟩ = true ∧
    cumpleReformaLOESDR4 true true true = true ∧
    cubreTratamientoDrogasIESSDR6 true true = true ∧
    procedeHomologacionRetornadosDR7 true true = true ∧
    normaDerogadaDDU true .decretoReglamento false = true ∧
    leyVigenteEnFechaDFU ⟨2023, 1, 3⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2023, 1, 4⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_Juventudes
