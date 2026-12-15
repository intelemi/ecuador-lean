import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_ReactivacionEconomicaVinculacionSectorProductivoEducacion

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para la Reactivación Económica a Través del Fortalecimiento
de la Vinculación del Sector Económico Productivo con la Educación**
(R.O. 261, Segundo Suplemento, 09-04-2026; 38/38 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelB.LO_ReactivacionEconomicaVinculacionSectorProductivoEducacion

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (38/38 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 38
  , fechaVigenciaDesde := 20260409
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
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
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio educativo, dual y productivo
-- ============================================================================

inductive SujetoAmbitoArt1 where
  | actorSectorProductivoPublicoOPrivado
  | institucionSistemaEducacion
  | institucionEducacionSuperior
  | actorCualificacionesProfesionales
  | actorNoEducativoNiProductivo
  deriving DecidableEq, Repr, BEq

inductive ActorFormacionDualArt3 where
  | entidadReceptoraFormadora
  | institucionEducativa
  | camaraGremioAsociacionSinLucro
  deriving DecidableEq, Repr, BEq

inductive OrigenEstudioArt4 where
  | bachilleratoTecnicoOProductivo
  | certificadoOrganismoEvaluadorAcreditado
  | certificadoSECAP
  | certificadoEntidadNoAcreditada
  deriving DecidableEq, Repr, BEq

inductive DestinoIngresosProduccionArt6 where
  | fortalecimientoAcademicoEInstitucional
  | gastoCorrienteAjenoOPrivado
  deriving DecidableEq, Repr, BEq

inductive MiembroComiteDualArt7 where
  | enteProduccionComercio
  | enteEducacion
  | enteTrabajo
  | presidenteCES
  | repUniversidadesPolitecnicas
  | repInstitutosTecnicosTecnologicos
  | repCamarasProduccion
  | repOrganizacionesFormacionDual
  | repCamarasBinacionalesDual
  deriving DecidableEq, Repr, BEq

inductive GrupoPrioritarioArt16 where
  | zonaRuralOMenorOferta
  | mujeresSectorConBrecha
  | personaConDiscapacidad
  | jovenEnVulnerabilidad
  deriving DecidableEq, Repr, BEq

inductive ExcepcionGratuidadLOES_DR1 where
  | primeraCarrera
  | cambioCarreraConMateriasRevalidadas
  | tecnologicoSuperiorSucesivoMismoCampo
  | homologacionTecnicaTecnologicaMismoCampo
  | segundaCarreraSinExcepcion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt8EstrategiasComite : FormalisationBoundary :=
  { unidadId := "art-8"
  , conceptoIndeterminado :=
      "Alianzas estratégicas, estrategias conjuntas y recomendaciones de pertinencia del Comité"
  , motivoAbstencion :=
      "El contenido sustantivo de alianzas y recomendaciones anuales responde a demanda dinámica del mercado laboral."
  , autoridadInterprete :=
      "Comité Público Privado por la Formación Técnica, Tecnológica y Dual"
  }

def fronteraArt9CriteriosClusteres : FormalisationBoundary :=
  { unidadId := "art-9"
  , conceptoIndeterminado :=
      "Criterios de conformación equilibrada, integridad y conflicto de intereses de los Clústeres Académicos Productivos"
  , motivoAbstencion :=
      "Los indicadores y reglas de equilibrio representativo se difieren a normativa del Consejo de Educación Superior."
  , autoridadInterprete :=
      "Consejo de Educación Superior (CES)"
  }

def fronteraDG1EstandaresPedagogicos : FormalisationBoundary :=
  { unidadId := "disposicion-general-primera"
  , conceptoIndeterminado :=
      "Distribución porcentual de componentes de aprendizaje, cualificación de tutores y estándares pedagógicos duales"
  , motivoAbstencion :=
      "Los porcentajes teórico-prácticos y requisitos de certificación de entornos formativos se difieren al CES y entes rectores."
  , autoridadInterprete :=
      "Consejo de Educación Superior, ente rector de Educación y ente de Cualificaciones Profesionales"
  }

def fronteraDG4ArticulacionSistemas : FormalisationBoundary :=
  { unidadId := "disposicion-general-cuarta"
  , conceptoIndeterminado :=
      "Articulación intersistémica e impulso a acuerdos internacionales de reconocimiento mutuo"
  , motivoAbstencion :=
      "Cláusula abierta de coordinación interinstitucional y política exterior académica sin plazos ni cuantías."
  , autoridadInterprete :=
      "CES, ente rector de Educación y ente de Cualificaciones Profesionales"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Ámbito aplicable
def aplicaLeyVinculacionArt1 (s : SujetoAmbitoArt1) : Bool :=
  match s with
  | .actorNoEducativoNiProductivo => false
  | _ => true

-- Art. 3: Entorno dual real no simulado y actores
def esEntornoDualValidoArt3
    (entornoLaboralReal noSimulado teoriaYPracticaSimultanea : Bool)
    (actor : ActorFormacionDualArt3) : Bool :=
  let actorValido :=
    match actor with
    | .entidadReceptoraFormadora => true
    | .institucionEducativa => true
    | .camaraGremioAsociacionSinLucro => true
  actorValido && entornoLaboralReal && noSimulado && teoriaYPracticaSimultanea

-- Art. 4: Homologación hacia educación superior
def esHomologableSuperiorArt4 (orig : OrigenEstudioArt4) (cumplePertinenciaCES : Bool) : Bool :=
  cumplePertinenciaCES &&
  (match orig with
   | .certificadoEntidadNoAcreditada => false
   | _ => true)

-- Art. 5: Validación profesional por aprendizajes laborales (excepción carreras que comprometen la vida)
def procedeValidacionAprendizajesLaboralesArt5
    (carreraTecnicaTecnologicaODual comprometeVidaHumana cumpleNormativaCES : Bool) : Bool :=
  carreraTecnicaTecnologicaODual && !comprometeVidaHumana && cumpleNormativaCES

-- Art. 6: Producción y comercialización en unidades de producción e institutos públicos
def actividadEconomicaInstitucionPublicaValidaArt6
    (esUnidadProduccionOInstitutoPublico proyectoPedagogicoVinculado aprobadoPorRectorOCES : Bool) : Bool :=
  esUnidadProduccionOInstitutoPublico && proyectoPedagogicoVinculado && aprobadoPorRectorOCES

def destinoIngresosValidoArt6 (d : DestinoIngresosProduccionArt6) : Bool :=
  match d with
  | .fortalecimientoAcademicoEInstitucional => true
  | .gastoCorrienteAjenoOPrivado => false

-- Art. 7 y Art. 8: Comité Público Privado (9 miembros, voto dirimente Producción, Secretaría CES, informe anual)
def totalMiembrosComiteArt7 : Nat := 9
def periodicidadInformeComiteAniosArt8 : Anios := ⟨1⟩

def presideComiteConVotoDirimenteArt7 (m : MiembroComiteDualArt7) : Bool :=
  m == .enteProduccionComercio

def integracionComiteCompletaArt7 (miembrosConVozYVoto : Nat) (secretariaDesignadaPorCES : Bool) : Bool :=
  miembrosConVozYVoto == totalMiembrosComiteArt7 && secretariaDesignadaPorCES

def resolverEmpateComiteArt7 (votosFavor votosContra : Nat) (votoPresidenteProduccionAFavor : Bool) : Bool :=
  if votosFavor > votosContra then true
  else if votosContra > votosFavor then false
  else votoPresidenteProduccionAFavor

def informeComiteEnPlazoArt8 (aniosDesdeAnterior : Anios) : Bool :=
  decide (aniosDesdeAnterior.valor ≤ periodicidadInformeComiteAniosArt8.valor)

-- Art. 9: Clústeres liderados por CES
def lideraClusteresAcademicosArt9 (esCES : Bool) : Bool :=
  esCES

-- Art. 10: Convenio de formación dual (3 planes y doble tutoría)
def convenioFormacionDualValidoArt10
    (planMarco planAprendizajePractico planRotacion tutorEducativo tutorEntidad : Bool) : Bool :=
  planMarco && planAprendizajePractico && planRotacion && tutorEducativo && tutorEntidad

-- Art. 11: Relación exclusivamente pedagógica (sin Código de Trabajo), póliza obligatoria, prohibición tareas ajenas
def generaRelacionLaboralDualArt11 (_esFormacionDualConFinesPedagogicos : Bool) : Bool :=
  false

def cumpleProteccionEstudiantilDualArt11
    (tienePolizaAccidentes prohibeTareasAjenasEnConvenio : Bool) : Bool :=
  tienePolizaAccidentes && prohibeTareasAjenasEnConvenio

-- Art. 12: Registro Nacional de Formación Dual (LOPDP: no datos personales identificables públicos)
def datoPublicableEnRegistroDualArt12
    (esInfoInstitucionalOEstadistica permiteIdentificarDatosPersonales : Bool) : Bool :=
  esInfoInstitucionalOEstadistica && !permiteIdentificarDatosPersonales

-- Art. 13, 14, 15, 16: Incentivos y priorización de grupos
def elegibleIncentivosIESArt13 (esIESConOfertaDual sinImpactoPresupuestarioAdicional : Bool) : Bool :=
  esIESConOfertaDual && sinImpactoPresupuestarioAdicional

def elegibleIncentivosEducacionNoSuperiorArt14 (perteneceASNEoSNCP conOfertaDual : Bool) : Bool :=
  perteneceASNEoSNCP && conOfertaDual

def elegibleIncentivosEntidadReceptoraArt15 (esEntidadReceptoraFormadora : Bool) : Bool :=
  esEntidadReceptoraFormadora

def recibePriorizacionIncentivosArt16 (incorporaGrupo : Option GrupoPrioritarioArt16) : Bool :=
  match incorporaGrupo with
  | some _ => true
  | none => false

-- Disposiciones Generales 2, 3, 5, 6
def aplicaVariableFormulaRecursosDG2 (esIESPublica tieneOfertaDual : Bool) : Bool :=
  esIESPublica && tieneOfertaDual

def convenioAmpliacionCuposGADValidoDG3
    (financiamientoGAD cumpleNormativaCES cumpleArt77LOES : Bool) : Bool :=
  financiamientoGAD && cumpleNormativaCES && cumpleArt77LOES

def coordinacionCapacitacionPublicaDG5 (uathPublica coordinaConSECAP : Bool) : Bool :=
  uathPublica && coordinaConSECAP

def iesPublicaCumpleObligacionesDG6
    (conveniosVigentes enPlanificacionYPresupuesto reportaRendicionCuentas : Bool) : Bool :=
  conveniosVigentes && enPlanificacionYPresupuesto && reportaRendicionCuentas

-- Disposiciones Transitorias 1 a 12
def plazoNormativaComiteMesesDT1 : Meses := ⟨4⟩
def plazoInstalacionComiteDiasDT2 : Dias := ⟨30⟩
def plazoIncentivosTrabajoMesesDT3 : Meses := ⟨6⟩
def plazoNormativaClusteresDiasDT4 : Dias := ⟨60⟩
def plazoIndicadorCACES_DiasDT5 : Dias := ⟨180⟩
def plazoModelosCACES_DiasDT6 : Dias := ⟨180⟩
def carenciaEvaluacionCACESMesesDT7 : Meses := ⟨24⟩
def plazoNormativaSRI_DiasDT8 : Dias := ⟨90⟩
def plazoNormativaJPRM_DiasDT9 : Dias := ⟨90⟩
def plazoLineamientosSERCOP_DiasDT10 : Dias := ⟨90⟩
def plazoRegimenOrientacionMesesDT11 : Meses := ⟨4⟩
def plazoReglamentoDiasDT12 : Dias := ⟨90⟩

def normativaComiteEnPlazoDT1 (m : Meses) : Bool :=
  decide (m.valor ≤ plazoNormativaComiteMesesDT1.valor)

def instalacionComiteEnPlazoDT2 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoInstalacionComiteDiasDT2.valor)

def incentivosTrabajoEnPlazoDT3 (m : Meses) : Bool :=
  decide (m.valor ≤ plazoIncentivosTrabajoMesesDT3.valor)

def normativaClusteresEnPlazoDT4 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoNormativaClusteresDiasDT4.valor)

def indicadorCACESEnPlazoDT5 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoIndicadorCACES_DiasDT5.valor)

def modelosCACESEnPlazoDT6 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoModelosCACES_DiasDT6.valor)

def puedeEvaluarYAcreditarCACES_DT7 (mesesDesdeVigencia : Meses) : Bool :=
  decide (carenciaEvaluacionCACESMesesDT7.valor ≤ mesesDesdeVigencia.valor)

def debeSuspenderEvaluacionEnCursoDT7 (mesesDesdeVigencia : Meses) : Bool :=
  !(puedeEvaluarYAcreditarCACES_DT7 mesesDesdeVigencia)

def normativaSRIEnPlazoDT8 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoNormativaSRI_DiasDT8.valor)

def normativaJPRMEnPlazoDT9 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoNormativaJPRM_DiasDT9.valor)

def lineamientosSERCOPEnPlazoDT10 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoLineamientosSERCOP_DiasDT10.valor)

def regimenOrientacionEnPlazoDT11 (m : Meses) : Bool :=
  decide (m.valor ≤ plazoRegimenOrientacionMesesDT11.valor)

def reglamentoEnPlazoDT12 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoReglamentoDiasDT12.valor)

-- Disposiciones Reformatorias 1 a 3 y Disposición Final Única
def maxCarrerasGratuitasBaseDR1 : Nat := 1

def aplicaGratuidadCarreraDR1
    (carrerasFinanciadasPrevias : Nat) (exc : ExcepcionGratuidadLOES_DR1) : Bool :=
  if carrerasFinanciadasPrevias < maxCarrerasGratuitasBaseDR1 then true
  else
    match exc with
    | .cambioCarreraConMateriasRevalidadas => true
    | .tecnologicoSuperiorSucesivoMismoCampo => true
    | .homologacionTecnicaTecnologicaMismoCampo => true
    | .primeraCarrera => false
    | .segundaCarreraSinExcepcion => false

def acreditacionInternacionalEquivalenteDR1 (agenciaReconocidaPorCACES : Bool) : Bool :=
  agenciaReconocidaPorCACES

def practicasEnCentroEmprendimientoValidasDR2
    (carreraEmprendimientoOInnovacion cumpleNormativaCES : Bool) : Bool :=
  carreraEmprendimientoOInnovacion && cumpleNormativaCES

def gadPuedeCrearOFinanciarIES_DR3
    (cumpleLOESYPlanificacion tieneCertificacionFinanciera : Bool) : Bool :=
  cumpleLOESYPlanificacion && tieneCertificacionFinanciera

def leyVigenteDesdeRO_DFU (publicadaEnRO : Bool) (fechaActual fechaPublicacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacion fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 38/38
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Objeto y ámbito obligatorio para sector productivo público/privado y sistemas educativos/cualificaciones."
    , funcionesAsociadas := ["aplicaLeyVinculacionArt1", "SujetoAmbitoArt1"] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Diez fines declarativos de empleabilidad, reactivación, innovación, equidad y formación dual."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Seis definiciones legales: capacitación profesional, formación dual (entorno real no simulado), entidades receptoras, cámaras, competencias laborales y RAP."
    , funcionesAsociadas := ["esEntornoDualValidoArt3", "ActorFormacionDualArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Homologación hacia educación superior de bachillerato técnico y certificados de OEC acreditados o SECAP."
    , funcionesAsociadas := ["esHomologableSuperiorArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Validación profesional de aprendizajes laborales hacia formación técnica/tecnológica/dual, excepto carreras que comprometen la vida humana."
    , funcionesAsociadas := ["procedeValidacionAprendizajesLaboralesArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_derrotable
    , resumen := "Actividad económica de unidades de producción e institutos públicos vinculada a proyecto pedagógico y reinversión exclusiva."
    , funcionesAsociadas := ["actividadEconomicaInstitucionPublicaValidaArt6", "destinoIngresosValidoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Comité Público Privado de 9 miembros con voto dirimente de Producción y secretaría del CES."
    , funcionesAsociadas := ["presideComiteConVotoDirimenteArt7", "integracionComiteCompletaArt7", "resolverEmpateComiteArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_mixta
    , resumen := "Diez atribuciones del Comité, incluyendo informe público anual, y coordinación estratégica abierta."
    , funcionesAsociadas := ["informeComiteEnPlazoArt8", "fronteraArt8EstrategiasComite"] }
  , { unidadId := "art-9"
    , categoria := .regla_mixta
    , resumen := "Clústeres Académicos Productivos liderados por el CES con criterios reglamentarios de conformación."
    , funcionesAsociadas := ["lideraClusteresAcademicosArt9", "fronteraArt9CriteriosClusteres"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Convenios duales con plan marco, plan práctico, plan de rotación y doble tutoría."
    , funcionesAsociadas := ["convenioFormacionDualValidoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_derrotable
    , resumen := "Relación exclusivamente pedagógica sin vínculo laboral, póliza obligatoria contra accidentes y prohibición de tareas ajenas."
    , funcionesAsociadas := ["generaRelacionLaboralDualArt11", "cumpleProteccionEstudiantilDualArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_derrotable
    , resumen := "Registro Nacional de Formación Dual del CES sujeto a LOPDP: prohíbe publicar datos personales identificables."
    , funcionesAsociadas := ["datoPublicableEnRegistroDualArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_mixta
    , resumen := "Incentivos administrativos y financieros para IES con oferta dual sin impacto presupuestario adicional."
    , funcionesAsociadas := ["elegibleIncentivosIESArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_mixta
    , resumen := "Incentivos para instituciones del SNE y SNCP con oferta de formación dual."
    , funcionesAsociadas := ["elegibleIncentivosEducacionNoSuperiorArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Incentivos para entidades receptoras formadoras (reconocimiento, crédito preferente, becas)."
    , funcionesAsociadas := ["elegibleIncentivosEntidadReceptoraArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_mixta
    , resumen := "Igualdad de oportunidades y priorización de incentivos para zonas rurales, mujeres, discapacidad y jóvenes vulnerables."
    , funcionesAsociadas := ["recibePriorizacionIncentivosArt16", "GrupoPrioritarioArt16"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .estandar_abierto { unidadId := "disposicion-general-primera", conceptoIndeterminado := fronteraDG1EstandaresPedagogicos.conceptoIndeterminado, motivoAbstencion := fronteraDG1EstandaresPedagogicos.motivoAbstencion, autoridadInterprete := fronteraDG1EstandaresPedagogicos.autoridadInterprete }
    , resumen := "Regulación técnica abierta de distribución porcentual dual y estándares pedagógicos."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Incorporación de variable adicional de formación dual en la fórmula de distribución de recursos de IES públicas."
    , funcionesAsociadas := ["aplicaVariableFormulaRecursosDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Convenios IES públicas y GAD para ampliación territorial de cupos financiada por el GAD."
    , funcionesAsociadas := ["convenioAmpliacionCuposGADValidoDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .estandar_abierto { unidadId := "disposicion-general-cuarta", conceptoIndeterminado := fronteraDG4ArticulacionSistemas.conceptoIndeterminado, motivoAbstencion := fronteraDG4ArticulacionSistemas.motivoAbstencion, autoridadInterprete := fronteraDG4ArticulacionSistemas.autoridadInterprete }
    , resumen := "Articulación intersistémica e impulso a acuerdos internacionales de reconocimiento mutuo."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Coordinación de UATH públicas con SECAP bajo normativa del ente rector del Trabajo."
    , funcionesAsociadas := ["coordinacionCapacitacionPublicaDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Tres deberes de IES públicas con formación dual: convenios, planificación/presupuesto y rendición de cuentas."
    , funcionesAsociadas := ["iesPublicaCumpleObligacionesDG6"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 4 meses desde publicación en RO para normativa interna del Comité."
    , funcionesAsociadas := ["normativaComiteEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Término de 30 días para convocatoria a sesión de instalación del Comité."
    , funcionesAsociadas := ["instalacionComiteEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 6 meses para que ente rector del Trabajo implemente incentivos no económicos."
    , funcionesAsociadas := ["incentivosTrabajoEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Término máximo de 60 días para normativa CES de clústeres académicos productivos."
    , funcionesAsociadas := ["normativaClusteresEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Término de 180 días para que CACES incluya indicador de formación dual en evaluación externa."
    , funcionesAsociadas := ["indicadorCACESEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Término de 180 días para modelos de evaluación específica de carreras duales por CACES."
    , funcionesAsociadas := ["modelosCACESEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_derrotable
    , resumen := "Suspensión temporal de evaluación/acreditación CACES y carencia mínima de 24 meses desde vigencia."
    , funcionesAsociadas := ["puedeEvaluarYAcreditarCACES_DT7", "debeSuspenderEvaluacionEnCursoDT7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Término de 90 días para actualización SRI sobre Art. 613 COESCCI."
    , funcionesAsociadas := ["normativaSRIEnPlazoDT8"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Término de 90 días para normativa financiera sobre segmentos de crédito preferente."
    , funcionesAsociadas := ["normativaJPRMEnPlazoDT9"] }
  , { unidadId := "disposicion-transitoria-decima"
    , categoria := .regla_determinista
    , resumen := "Término de 90 días para actualización SERCOP sobre Art. 610 COESCCI."
    , funcionesAsociadas := ["lineamientosSERCOPEnPlazoDT10"] }
  , { unidadId := "disposicion-transitoria-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 4 meses para crear Régimen Nacional de Orientación Vocacional y bolsa nacional de prácticas."
    , funcionesAsociadas := ["regimenOrientacionEnPlazoDT11"] }
  , { unidadId := "disposicion-transitoria-decima-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para expedición del Reglamento General por el Presidente de la República."
    , funcionesAsociadas := ["reglamentoEnPlazoDT12"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Reforma LOES Arts. 80.d (gratuidad 1 carrera con 3 excepciones de movilidad/homologación) y 94 (acreditaciones internacionales)."
    , funcionesAsociadas := ["aplicaGratuidadCarreraDR1", "acreditacionInternacionalEquivalenteDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_mixta
    , resumen := "Reforma Ley de Emprendimiento Art. 23.1: centros de emprendimiento en IES y prácticas preprofesionales."
    , funcionesAsociadas := ["practicasEnCentroEmprendimientoValidasDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_mixta
    , resumen := "Reforma COOTAD DG19: faculta a GAD a financiar infraestructura/becas y promover creación de IES públicas bajo LOES."
    , funcionesAsociadas := ["gadPuedeCrearOFinanciarIES_DR3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigor a partir de la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO_DFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_carreras_comprometen_vida_excluidas_validacion_art5 :
    ∀ (t norm : Bool),
      procedeValidacionAprendizajesLaboralesArt5 t true norm = false := by
  intro t norm
  simp [procedeValidacionAprendizajesLaboralesArt5]

theorem thm_formacion_dual_nunca_genera_relacion_laboral_art11 :
    ∀ (ped : Bool),
      generaRelacionLaboralDualArt11 ped = false := by
  intro ped
  rfl

theorem thm_datos_personales_identificables_no_publicables_art12 :
    ∀ (inst : Bool),
      datoPublicableEnRegistroDualArt12 inst true = false := by
  intro inst
  simp [datoPublicableEnRegistroDualArt12]

theorem thm_carencia_caces_24_meses_suspende_evaluaciones_dt7 :
    ∀ (m : Meses),
      m.valor < 24 →
      puedeEvaluarYAcreditarCACES_DT7 m = false ∧
      debeSuspenderEvaluacionEnCursoDT7 m = true := by
  intro m h
  unfold debeSuspenderEvaluacionEnCursoDT7 puedeEvaluarYAcreditarCACES_DT7 carenciaEvaluacionCACESMesesDT7
  simp only [decide_eq_false_iff_not, Bool.not_eq_true']
  have hnot : ¬ (24 ≤ m.valor) := by omega
  simp [hnot]

theorem thm_plazos_90_dias_dt8_dt9_dt10_dt12_identicos :
    ∀ (d : Dias),
      normativaSRIEnPlazoDT8 d = normativaJPRMEnPlazoDT9 d ∧
      normativaJPRMEnPlazoDT9 d = lineamientosSERCOPEnPlazoDT10 d ∧
      lineamientosSERCOPEnPlazoDT10 d = reglamentoEnPlazoDT12 d := by
  intro d
  exact ⟨rfl, rfl, rfl⟩

theorem thm_gratuidad_primera_carrera_siempre_aplica_dr1 :
    ∀ (exc : ExcepcionGratuidadLOES_DR1),
      aplicaGratuidadCarreraDR1 0 exc = true := by
  intro exc
  rfl

-- ============================================================================
-- 7. Pruebas exhaustivas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 1-16 (fronteras 8/9/10 miembros, 0/1/2 años informe)
    aplicaLeyVinculacionArt1 .institucionEducacionSuperior = true ∧
    aplicaLeyVinculacionArt1 .actorNoEducativoNiProductivo = false ∧
    esEntornoDualValidoArt3 true true true .entidadReceptoraFormadora = true ∧
    esHomologableSuperiorArt4 .certificadoSECAP true = true ∧
    esHomologableSuperiorArt4 .certificadoEntidadNoAcreditada true = false ∧
    procedeValidacionAprendizajesLaboralesArt5 true false true = true ∧
    procedeValidacionAprendizajesLaboralesArt5 true true true = false ∧
    actividadEconomicaInstitucionPublicaValidaArt6 true true true = true ∧
    destinoIngresosValidoArt6 .fortalecimientoAcademicoEInstitucional = true ∧
    presideComiteConVotoDirimenteArt7 .enteProduccionComercio = true ∧
    integracionComiteCompletaArt7 8 true = false ∧
    integracionComiteCompletaArt7 9 true = true ∧
    integracionComiteCompletaArt7 10 true = false ∧
    resolverEmpateComiteArt7 4 4 true = true ∧
    informeComiteEnPlazoArt8 ⟨0⟩ = true ∧
    informeComiteEnPlazoArt8 ⟨1⟩ = true ∧
    informeComiteEnPlazoArt8 ⟨2⟩ = false ∧
    lideraClusteresAcademicosArt9 true = true ∧
    convenioFormacionDualValidoArt10 true true true true true = true ∧
    generaRelacionLaboralDualArt11 true = false ∧
    cumpleProteccionEstudiantilDualArt11 true true = true ∧
    datoPublicableEnRegistroDualArt12 true false = true ∧
    elegibleIncentivosIESArt13 true true = true ∧
    elegibleIncentivosEducacionNoSuperiorArt14 true true = true ∧
    elegibleIncentivosEntidadReceptoraArt15 true = true ∧
    recibePriorizacionIncentivosArt16 (some .mujeresSectorConBrecha) = true ∧
    recibePriorizacionIncentivosArt16 none = false := by
  decide

example :
    -- Generales 2, 3, 5, 6 y Transitorias 1-12 (fronteras x-1, x, x+1)
    aplicaVariableFormulaRecursosDG2 true true = true ∧
    convenioAmpliacionCuposGADValidoDG3 true true true = true ∧
    coordinacionCapacitacionPublicaDG5 true true = true ∧
    iesPublicaCumpleObligacionesDG6 true true true = true ∧
    normativaComiteEnPlazoDT1 ⟨3⟩ = true ∧
    normativaComiteEnPlazoDT1 ⟨4⟩ = true ∧
    normativaComiteEnPlazoDT1 ⟨5⟩ = false ∧
    instalacionComiteEnPlazoDT2 ⟨29⟩ = true ∧
    instalacionComiteEnPlazoDT2 ⟨30⟩ = true ∧
    instalacionComiteEnPlazoDT2 ⟨31⟩ = false ∧
    incentivosTrabajoEnPlazoDT3 ⟨5⟩ = true ∧
    incentivosTrabajoEnPlazoDT3 ⟨6⟩ = true ∧
    incentivosTrabajoEnPlazoDT3 ⟨7⟩ = false ∧
    normativaClusteresEnPlazoDT4 ⟨59⟩ = true ∧
    normativaClusteresEnPlazoDT4 ⟨60⟩ = true ∧
    normativaClusteresEnPlazoDT4 ⟨61⟩ = false ∧
    indicadorCACESEnPlazoDT5 ⟨179⟩ = true ∧
    indicadorCACESEnPlazoDT5 ⟨180⟩ = true ∧
    indicadorCACESEnPlazoDT5 ⟨181⟩ = false ∧
    modelosCACESEnPlazoDT6 ⟨179⟩ = true ∧
    modelosCACESEnPlazoDT6 ⟨180⟩ = true ∧
    modelosCACESEnPlazoDT6 ⟨181⟩ = false ∧
    puedeEvaluarYAcreditarCACES_DT7 ⟨23⟩ = false ∧
    puedeEvaluarYAcreditarCACES_DT7 ⟨24⟩ = true ∧
    puedeEvaluarYAcreditarCACES_DT7 ⟨25⟩ = true ∧
    debeSuspenderEvaluacionEnCursoDT7 ⟨23⟩ = true ∧
    normativaSRIEnPlazoDT8 ⟨89⟩ = true ∧
    normativaSRIEnPlazoDT8 ⟨90⟩ = true ∧
    normativaSRIEnPlazoDT8 ⟨91⟩ = false ∧
    normativaJPRMEnPlazoDT9 ⟨89⟩ = true ∧
    normativaJPRMEnPlazoDT9 ⟨90⟩ = true ∧
    normativaJPRMEnPlazoDT9 ⟨91⟩ = false ∧
    lineamientosSERCOPEnPlazoDT10 ⟨89⟩ = true ∧
    lineamientosSERCOPEnPlazoDT10 ⟨90⟩ = true ∧
    lineamientosSERCOPEnPlazoDT10 ⟨91⟩ = false ∧
    regimenOrientacionEnPlazoDT11 ⟨3⟩ = true ∧
    regimenOrientacionEnPlazoDT11 ⟨4⟩ = true ∧
    regimenOrientacionEnPlazoDT11 ⟨5⟩ = false ∧
    reglamentoEnPlazoDT12 ⟨89⟩ = true ∧
    reglamentoEnPlazoDT12 ⟨90⟩ = true ∧
    reglamentoEnPlazoDT12 ⟨91⟩ = false ∧
    -- Reformatorias 1-3 (frontera 0/1/2) y Final
    aplicaGratuidadCarreraDR1 0 .segundaCarreraSinExcepcion = true ∧
    aplicaGratuidadCarreraDR1 1 .segundaCarreraSinExcepcion = false ∧
    aplicaGratuidadCarreraDR1 1 .tecnologicoSuperiorSucesivoMismoCampo = true ∧
    acreditacionInternacionalEquivalenteDR1 true = true ∧
    practicasEnCentroEmprendimientoValidasDR2 true true = true ∧
    gadPuedeCrearOFinanciarIES_DR3 true true = true ∧
    leyVigenteDesdeRO_DFU true ⟨2026, 4, 9⟩ ⟨2026, 4, 9⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ReactivacionEconomicaVinculacionSectorProductivoEducacion
