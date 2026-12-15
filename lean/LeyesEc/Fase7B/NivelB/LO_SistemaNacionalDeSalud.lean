import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_SistemaNacionalDeSalud

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica del Sistema Nacional de Salud**
(R.O. 670, 25-09-2002; 36/36 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 7 enumera exactamente `17` categorías integrantes del Sistema Nacional de Salud,
    reflejadas en el Art. 18 para la integración plena del CONASA.
  - Art. 8 protege la autonomía financiera de entidades autónomas y privadas, excluyendo
    sus recursos de los fondos de financiamiento del Sistema Nacional de Salud.
  - Art. 25 exige al menos `2` cantones de la misma provincia para constituir un Consejo de
    Salud Mancomunado.
-/

namespace LeyesEc.Fase7B.NivelB.LO_SistemaNacionalDeSalud

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (36/36 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-del-sistema-nacional-de-salud"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 36
  , fechaVigenciaDesde := 20020925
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SectorEntidadSaludArt2 where
  | publica
  | privada
  | autonoma
  | comunitaria
  | ajenaAlSectorSalud
  deriving DecidableEq, Repr, BEq

inductive PrincipioSaludArt4 where
  | equidad
  | calidad
  | eficiencia
  | participacion
  | pluralidad
  | solidaridad
  | universalidad
  | descentralizacion
  | autonomia
  deriving DecidableEq, Repr, BEq

inductive PrestacionPlanIntegralArt5 where
  | prevencion
  | deteccion
  | diagnostico
  | recuperacion
  | rehabilitacion
  | controlRiesgoColectivo
  | promocionSalud
  deriving DecidableEq, Repr, BEq

inductive IntegranteSistemaArt7 where
  | mspYAdscritas
  | otrosMinisteriosSalud
  | iessIssfaIsspol
  | fuerzaPublicaSalud
  | facultadesCienciasMedicas
  | juntaBeneficenciaGuayaquil
  | solca
  | cruzRojaEcuatoriana
  | organismosSeccionales
  | privadasConFinesLucro
  | privadasSinFinesLucro
  | medicinaTradicionalComunitaria
  | organizacionesSaludAmbiental
  | centrosCienciaTecnologiaSalud
  | organizacionesComunitariasDefensa
  | gremiosProfesionalesSalud
  | otrosOrganismosSalud
  deriving DecidableEq, Repr, BEq

inductive NaturalezaJuridicaArt8 where
  | publicaDependienteMSP
  | autonomaSistema
  | derechoPrivadoSistema
  deriving DecidableEq, Repr, BEq

inductive FuncionSistemaSaludArt9 where
  | coordinacion
  | provisionServicios
  | aseguramiento
  | financiamiento
  deriving DecidableEq, Repr, BEq

inductive NivelConsejoArt16 where
  | nacionalCONASA
  | provincialCPS
  | cantonalCCS
  deriving DecidableEq, Repr, BEq

inductive AutoridadPresidenciaConsejo where
  | ministroSaludPublica
  | prefectoProvincial
  | alcaldeCantonal
  | otroFuncionario
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt13EquidadFinanciera : FormalisationBoundary :=
  { unidadId := "art-13"
  , conceptoIndeterminado :=
      "Criterios de equidad, índice poblacional y riesgo epidemiológico para asignación financiera"
  , motivoAbstencion :=
      "La ponderación técnica entre riesgo epidemiológico, vulnerabilidad bio-social y equidad territorial depende de fórmulas paramétricas anuales del CONASA y MSP."
  , autoridadInterprete :=
      "Consejo Nacional de Salud (CONASA) y Ministerio de Salud Pública"
  }

def fronteraArt26IncentivosCarrera : FormalisationBoundary :=
  { unidadId := "art-26"
  , conceptoIndeterminado :=
      "Evaluación de desempeño, ubicación geográfica y manejo de riesgo en la carrera sanitaria"
  , motivoAbstencion :=
      "Los baremos de desempeño y riesgo para incentivos salariales no tienen montos fijos en la ley y se remiten al régimen de carrera sanitaria."
  , autoridadInterprete :=
      "Ministerio de Salud Pública y autoridad laboral del sector público"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2, 3 y 4
def esSectorConstitutivoSistemaArt2 (s : SectorEntidadSaludArt2) : Bool :=
  match s with
  | .ajenaAlSectorSalud => false
  | _ => true

def cumpleObjetivosSistemaArt3
    (accesoEquitativo proteccionRiesgos promocionEstilos coordinacion veeduriaCiudadana : Bool) : Bool :=
  accesoEquitativo && proteccionRiesgos && promocionEstilos && coordinacion && veeduriaCiudadana

def exigePrincipioSistemaArt4 (_p : PrincipioSaludArt4) (observado : Bool) : Bool :=
  observado

-- Art. 5 y Art. 6
def planIntegralCubrePrestacionArt5
    (_p : PrestacionPlanIntegralArt5) (enfoquePluricultural : Bool) : Bool :=
  enfoquePluricultural

def cumpleModeloAtencionArt6
    (enfasisAtencionPrimaria gestionDescentralizadaYParticipativa interrelacionMedicinaTradicional : Bool) : Bool :=
  enfasisAtencionPrimaria && gestionDescentralizadaYParticipativa && interrelacionMedicinaTradicional

-- Art. 7 (17 entidades) y Art. 8
def totalCategoriasIntegrantesArt7 : Nat := 17

def codigoIntegranteArt7 (i : IntegranteSistemaArt7) : Nat :=
  match i with
  | .mspYAdscritas => 1
  | .otrosMinisteriosSalud => 2
  | .iessIssfaIsspol => 3
  | .fuerzaPublicaSalud => 4
  | .facultadesCienciasMedicas => 5
  | .juntaBeneficenciaGuayaquil => 6
  | .solca => 7
  | .cruzRojaEcuatoriana => 8
  | .organismosSeccionales => 9
  | .privadasConFinesLucro => 10
  | .privadasSinFinesLucro => 11
  | .medicinaTradicionalComunitaria => 12
  | .organizacionesSaludAmbiental => 13
  | .centrosCienciaTecnologiaSalud => 14
  | .organizacionesComunitariasDefensa => 15
  | .gremiosProfesionalesSalud => 16
  | .otrosOrganismosSalud => 17

def esIntegranteValidoArt7 (codigo : Nat) : Bool :=
  decide (1 ≤ codigo ∧ codigo ≤ totalCategoriasIntegrantesArt7)

def conservaAutonomiaArt8 (n : NaturalezaJuridicaArt8) : Bool :=
  match n with
  | .publicaDependienteMSP => false
  | .autonomaSistema => true
  | .derechoPrivadoSistema => true

def recursosIntegranFondoSNSArt8 (n : NaturalezaJuridicaArt8) : Bool :=
  !(conservaAutonomiaArt8 n)

-- Art. 9 y Art. 10
def esFuncionDelSistemaArt9 (_f : FuncionSistemaSaludArt9) (descentralizadaYParticipativa : Bool) : Bool :=
  descentralizadaYParticipativa

def competenciaCoordinacionArt10 (esMSP : Bool) (enAmbitoSanitarioNacional : Bool) : Bool :=
  esMSP && enAmbitoSanitarioNacional

-- Art. 11, Art. 12 y Art. 13
def cumpleMecanismosRedArt11
    (protocolosComunes historiaClinicaBasica referenciaContrarreferencia licenciamiento : Bool) : Bool :=
  protocolosComunes && historiaClinicaBasica && referenciaContrarreferencia && licenciamiento

def prioridadInicialAseguramientoArt12
    (esMujerONinoMaternidadGratuita coberturaUniversalObjetivo : Bool) : Bool :=
  esMujerONinoMaternidadGratuita || coberturaUniversalObjetivo

def procedeAsignacionAutomaticaArt13
    (esDireccionProvincialJefaturaOMunicipioSolicitante tienePlanSalud esRecursoCoordinacionMSP : Bool) : Bool :=
  esDireccionProvincialJefaturaOMunicipioSolicitante && tienePlanSalud && !esRecursoCoordinacionMSP

def accedeFondoCatastroficoArt13
    (enfermedadCatastrofica noAsegurado menoresRecursos : Bool) : Bool :=
  enfermedadCatastrofica && noAsegurado && menoresRecursos

-- Art. 14 a Art. 25 (CONASA, CPS, CCS y Mancomunados)
def rolConsejoSaludArt14 (coordinaYConcerta : Bool) : Bool :=
  coordinaYConcerta

def regimenNormativoConsejoArt15 (cumpleLeyEstatutoReglamento : Bool) : Bool :=
  cumpleLeyEstatutoReglamento

def consejoPorNivelArt16 (n : NivelConsejoArt16) : String :=
  match n with
  | .nacionalCONASA => "CONASA"
  | .provincialCPS => "CPS"
  | .cantonalCCS => "CCS"

def resolucionConasaObligatoriaArt17
    (emitidaPorCONASA : Bool) (esIntegranteSistema : Bool) : Bool :=
  emitidaPorCONASA && esIntegranteSistema

def numeroMiembrosConasaArt18 : Nat := 17

def conasaIntegracionCompletaArt18
    (representantesArt7 : Nat) (preside : AutoridadPresidenciaConsejo) : Bool :=
  decide (representantesArt7 = numeroMiembrosConasaArt18) &&
  decide (preside = .ministroSaludPublica)

def competenciaConasaArt19 (esAtribucionLegalOEstatutaria : Bool) : Bool :=
  esAtribucionLegalOEstatutaria

def rolDirectorEjecutivoArt20 (representanteLegalYSecretario : Bool) : Bool :=
  representanteLegalYSecretario

def composicionCPSValidaArt21
    (preside : AutoridadPresidenciaConsejo) (secretariaDirectorProvincial : Bool)
    (tieneRepresentantesCCS : Bool) : Bool :=
  decide (preside == .prefectoProvincial) && secretariaDirectorProvincial && tieneRepresentantesCCS

def competenciaCPSArt22 (planProvincialOApoyoCCS : Bool) : Bool :=
  planProvincialOApoyoCCS

def composicionCCSValidaArt23
    (preside : AutoridadPresidenciaConsejo) (secretariaJefeArea : Bool)
    (participacionParitariaEstadoSociedad : Bool) : Bool :=
  decide (preside == .alcaldeCantonal) && secretariaJefeArea && participacionParitariaEstadoSociedad

def competenciaCCSArt24 (politicaYPlanCantonalYVigilancia : Bool) : Bool :=
  politicaYPlanCantonalYVigilancia

def minimoCantonesMancomunidadArt25 : Nat := 2

def puedeFormarConsejoMancomunadoArt25 (cantonesAsociados : Nat) (mismaProvincia : Bool) : Bool :=
  mismaProvincia && decide (minimoCantonesMancomunidadArt25 ≤ cantonesAsociados)

-- Art. 26 a Art. 30
def evaluaIncentivoCarreraSanitariaArt26
    (evaluacionDesempeno ubicacionGeografica manejoRiesgo : Bool) : Bool :=
  evaluacionDesempeno && ubicacionGeografica && manejoRiesgo

def integraSistemaInformacionArt27 (coordinaConINEC : Bool) : Bool :=
  coordinaConINEC

def medicamentoObligatorioEnSectorArt28 (enCuadroNacionalOMS : Bool) : Bool :=
  enCuadroNacionalOMS

def proyectoInvestigacionAlineadoArt29
    (prioridadNacional enfoquePluricultural : Bool) : Bool :=
  prioridadNacional && enfoquePluricultural

def convenioTransferenciaValidoArt30
    (observaPoliticasYProtocolos cumpleNormativaLaboral coberturaUniversal autocertificacionOperativa : Bool) : Bool :=
  observaPoliticasYProtocolos && cumpleNormativaLaboral && coberturaUniversal && autocertificacionOperativa

-- Disposiciones Transitorias, Generales y Final
def plazoReorganizacionMSPAniosDT1 : Anios := ⟨1⟩

def reorganizacionMSPEnPlazoDT1 (aniosDesdeRO : Anios) : Bool :=
  decide (aniosDesdeRO.valor ≤ plazoReorganizacionMSPAniosDT1.valor)

def plazoFormulacionPlanAniosDT2 : Anios := ⟨1⟩

def formulacionPlanEnPlazoDT2 (aniosDesdeRO : Anios) : Bool :=
  decide (aniosDesdeRO.valor ≤ plazoFormulacionPlanAniosDT2.valor)

def competenciaReglamentoDT3 (esPresidenteRepublica : Bool) : Bool :=
  esPresidenteRepublica

def prevaleceSobreNormaInferiorDG1 (peldañoOtro : Peldano425) : Bool :=
  match peldañoOtro with
  | .constitucion => false
  | .tratadoConvenioInternacional => false
  | .leyOrganica => false
  | _ => true

def subrogaObligacionesConasaPrevioDG2 (contraidaLegalmente : Bool) : Bool :=
  contraidaLegalmente

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 36/36
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: principios y normas generales de organización y funcionamiento del SNS."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Finalidad del SNS y constitución por entidades públicas, privadas, autónomas y comunitarias."
    , funcionesAsociadas := ["esSectorConstitutivoSistemaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Objetivos del SNS: acceso equitativo/universal, protección, entornos saludables, coordinación y veeduría."
    , funcionesAsociadas := ["cumpleObjetivosSistemaArt3"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Definición de los nueve principios rectores del Sistema Nacional de Salud."
    , funcionesAsociadas := ["exigePrincipioSistemaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Plan Integral de Salud obligatorio, universal y pluricultural con prestaciones personales y colectivas."
    , funcionesAsociadas := ["planIntegralCubrePrestacionArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Modelo de atención con énfasis en atención primaria y articulación con medicina tradicional y alternativa."
    , funcionesAsociadas := ["cumpleModeloAtencionArt6"] }
  , { unidadId := "art-7"
    , categoria := .definicion
    , resumen := "Catálogo cerrado de las 17 categorías integrantes del Sistema Nacional de Salud."
    , funcionesAsociadas := ["codigoIntegranteArt7", "esIntegranteValidoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_derrotable
    , resumen := "Garantía de autonomía institucional y exclusión de recursos autónomos/privados de los fondos del SNS."
    , funcionesAsociadas := ["conservaAutonomiaArt8", "recursosIntegranFondoSNSArt8"] }
  , { unidadId := "art-9"
    , categoria := .definicion
    , resumen := "Cuatro funciones articuladoras del SNS: coordinación, provisión, aseguramiento y financiamiento."
    , funcionesAsociadas := ["esFuncionDelSistemaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Competencia de coordinación del Ministerio de Salud Pública en siete ámbitos sectoriales."
    , funcionesAsociadas := ["competenciaCoordinacionArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Provisión plural en redes mediante protocolos comunes, referencia/contrarreferencia, historia clínica y licenciamiento."
    , funcionesAsociadas := ["cumpleMecanismosRedArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Aseguramiento universal iniciando con mujeres/niños de Maternidad Gratuita y ampliación IESS/ISSFA/ISSPOL."
    , funcionesAsociadas := ["prioridadInicialAseguramientoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_mixta
    , resumen := "Asignación automática de recursos (excepto coordinación MSP) y fondos para enfermedades catastróficas."
    , funcionesAsociadas := ["procedeAsignacionAutomaticaArt13", "accedeFondoCatastroficoArt13", "fronteraArt13EquidadFinanciera"] }
  , { unidadId := "art-14"
    , categoria := .definicion
    , resumen := "Naturaleza representativa y concertadora de los Consejos de Salud."
    , funcionesAsociadas := ["rolConsejoSaludArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Sujeción orgánica de los Consejos de Salud a la Ley, Estatuto Constitutivo y Reglamento."
    , funcionesAsociadas := ["regimenNormativoConsejoArt15"] }
  , { unidadId := "art-16"
    , categoria := .definicion
    , resumen := "Estructura territorial de tres niveles: CONASA nacional, CPS provincial y CCS cantonal."
    , funcionesAsociadas := ["consejoPorNivelArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Personería y autonomía del CONASA y fuerza obligatoria de sus resoluciones para todos los integrantes."
    , funcionesAsociadas := ["resolucionConasaObligatoriaArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Integración del CONASA con las 17 entidades del Art. 7 bajo presidencia del Ministro de Salud Pública."
    , funcionesAsociadas := ["conasaIntegracionCompletaArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Catálogo de nueve funciones del Consejo Nacional de Salud."
    , funcionesAsociadas := ["competenciaConasaArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Dirección Ejecutiva del CONASA y representación legal por el Director Ejecutivo."
    , funcionesAsociadas := ["rolDirectorEjecutivoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Conformación del Consejo Provincial de Salud presidido por el Prefecto y secretaría del Director Provincial."
    , funcionesAsociadas := ["composicionCPSValidaArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Funciones del Consejo Provincial de Salud respecto al Plan Integral provincial y apoyo a los CCS."
    , funcionesAsociadas := ["competenciaCPSArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Conformación del Consejo Cantonal de Salud presidido por el Alcalde y participación paritaria."
    , funcionesAsociadas := ["composicionCCSValidaArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Funciones del Consejo Cantonal de Salud en planificación local, red y vigilancia de convenios."
    , funcionesAsociadas := ["competenciaCCSArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Asociación de 2 o más cantones de la misma provincia en Consejo de Salud Mancomunado."
    , funcionesAsociadas := ["puedeFormarConsejoMancomunadoArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_mixta
    , resumen := "Plan nacional de recursos humanos, carrera sanitaria con incentivos y certificación/recertificación."
    , funcionesAsociadas := ["evaluaIncentivoCarreraSanitariaArt26", "fronteraArt26IncentivosCarrera"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Sistema común de información sectorial en coordinación con el INEC."
    , funcionesAsociadas := ["integraSistemaInformacionArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Obligatoriedad sectorial del Cuadro Nacional de Medicamentos Básicos según nomenclatura OMS."
    , funcionesAsociadas := ["medicamentoObligatorioEnSectorArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Política de investigación y tecnología en salud con enfoque pluricultural (MSP, CONASA, FUNDACYT)."
    , funcionesAsociadas := ["proyectoInvestigacionAlineadoArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Cuatro compromisos obligatorios en convenios de transferencia de competencias, incluyendo autocertificación."
    , funcionesAsociadas := ["convenioTransferenciaValidoArt30"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 1 año desde publicación para reorganización del Ministerio de Salud Pública."
    , funcionesAsociadas := ["reorganizacionMSPEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 1 año desde publicación para que el CONASA formule las prestaciones del Plan Integral."
    , funcionesAsociadas := ["formulacionPlanEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Mandato al Presidente de la República para expedir el Reglamento de aplicación."
    , funcionesAsociadas := ["competenciaReglamentoDT3"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Prevalencia jerárquica de la Ley Orgánica del Sistema Nacional de Salud sobre normas inferiores."
    , funcionesAsociadas := ["prevaleceSobreNormaInferiorDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Subrogación legal de derechos y obligaciones del CONASA anterior por el nuevo CONASA."
    , funcionesAsociadas := ["subrogaObligacionesConasaPrevioDG2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_todos_integrantes_art7_en_rango_1_a_17 :
    ∀ (i : IntegranteSistemaArt7),
      esIntegranteValidoArt7 (codigoIntegranteArt7 i) = true := by
  intro i
  cases i <;> decide

theorem thm_autonomia_impide_incorporar_recursos_al_fondo_art8 :
    ∀ (n : NaturalezaJuridicaArt8),
      conservaAutonomiaArt8 n = true ↔ recursosIntegranFondoSNSArt8 n = false := by
  intro n
  cases n <;> decide

theorem thm_coordinacion_msp_excluida_de_asignacion_automatica_art13 :
    ∀ (sol plan : Bool),
      procedeAsignacionAutomaticaArt13 sol plan true = false := by
  intro sol plan
  cases sol <;> cases plan <;> rfl

theorem thm_conasa_exige_17_miembros_y_ministro_art18 :
    ∀ (n : Nat) (p : AutoridadPresidenciaConsejo),
      conasaIntegracionCompletaArt18 n p = true →
      n = 17 ∧ p = .ministroSaludPublica := by
  intro n p h
  unfold conasaIntegracionCompletaArt18 numeroMiembrosConasaArt18 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

theorem thm_mancomunidad_requiere_misma_provincia_y_dos_cantones_art25 :
    ∀ (c : Nat) (misma : Bool),
      puedeFormarConsejoMancomunadoArt25 c misma = true →
      misma = true ∧ 2 ≤ c := by
  intro c misma h
  unfold puedeFormarConsejoMancomunadoArt25 minimoCantonesMancomunidadArt25 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

theorem thm_ley_organica_no_prevalece_sobre_constitucion_ni_organicas_dg1 :
    prevaleceSobreNormaInferiorDG1 .constitucion = false ∧
    prevaleceSobreNormaInferiorDG1 .leyOrganica = false ∧
    prevaleceSobreNormaInferiorDG1 .leyOrdinaria = true := by
  decide

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 - 6
    esSectorConstitutivoSistemaArt2 .publica = true ∧
    esSectorConstitutivoSistemaArt2 .ajenaAlSectorSalud = false ∧
    cumpleObjetivosSistemaArt3 true true true true true = true ∧
    exigePrincipioSistemaArt4 .equidad true = true ∧
    planIntegralCubrePrestacionArt5 .prevencion true = true ∧
    cumpleModeloAtencionArt6 true true true = true ∧
    -- Art. 7 (fronteras 0/1/2 y 16/17/18) y Art. 8
    esIntegranteValidoArt7 0 = false ∧
    esIntegranteValidoArt7 1 = true ∧
    esIntegranteValidoArt7 2 = true ∧
    esIntegranteValidoArt7 16 = true ∧
    esIntegranteValidoArt7 17 = true ∧
    esIntegranteValidoArt7 18 = false ∧
    codigoIntegranteArt7 .mspYAdscritas = 1 ∧
    codigoIntegranteArt7 .otrosMinisteriosSalud = 2 ∧
    codigoIntegranteArt7 .iessIssfaIsspol = 3 ∧
    codigoIntegranteArt7 .fuerzaPublicaSalud = 4 ∧
    codigoIntegranteArt7 .facultadesCienciasMedicas = 5 ∧
    codigoIntegranteArt7 .juntaBeneficenciaGuayaquil = 6 ∧
    codigoIntegranteArt7 .solca = 7 ∧
    codigoIntegranteArt7 .cruzRojaEcuatoriana = 8 ∧
    codigoIntegranteArt7 .organismosSeccionales = 9 ∧
    codigoIntegranteArt7 .privadasConFinesLucro = 10 ∧
    codigoIntegranteArt7 .privadasSinFinesLucro = 11 ∧
    codigoIntegranteArt7 .medicinaTradicionalComunitaria = 12 ∧
    codigoIntegranteArt7 .organizacionesSaludAmbiental = 13 ∧
    codigoIntegranteArt7 .centrosCienciaTecnologiaSalud = 14 ∧
    codigoIntegranteArt7 .organizacionesComunitariasDefensa = 15 ∧
    codigoIntegranteArt7 .gremiosProfesionalesSalud = 16 ∧
    codigoIntegranteArt7 .otrosOrganismosSalud = 17 := by
  decide

example :
    conservaAutonomiaArt8 .derechoPrivadoSistema = true ∧
    recursosIntegranFondoSNSArt8 .publicaDependienteMSP = true ∧
    -- Art. 9 - 17
    esFuncionDelSistemaArt9 .coordinacion true = true ∧
    competenciaCoordinacionArt10 true true = true ∧
    cumpleMecanismosRedArt11 true true true true = true ∧
    prioridadInicialAseguramientoArt12 true false = true ∧
    procedeAsignacionAutomaticaArt13 true true false = true ∧
    accedeFondoCatastroficoArt13 true true true = true ∧
    rolConsejoSaludArt14 true = true ∧
    regimenNormativoConsejoArt15 true = true ∧
    consejoPorNivelArt16 .nacionalCONASA = "CONASA" ∧
    resolucionConasaObligatoriaArt17 true true = true ∧
    -- Art. 18 (fronteras 16/17/18), Art. 19 - 24
    conasaIntegracionCompletaArt18 16 .ministroSaludPublica = false ∧
    conasaIntegracionCompletaArt18 17 .ministroSaludPublica = true ∧
    conasaIntegracionCompletaArt18 18 .ministroSaludPublica = false ∧
    competenciaConasaArt19 true = true ∧
    rolDirectorEjecutivoArt20 true = true ∧
    composicionCPSValidaArt21 .prefectoProvincial true true = true ∧
    competenciaCPSArt22 true = true ∧
    composicionCCSValidaArt23 .alcaldeCantonal true true = true ∧
    competenciaCCSArt24 true = true ∧
    -- Art. 25 (fronteras 1/2/3 cantones) y Art. 26 - 30
    puedeFormarConsejoMancomunadoArt25 1 true = false ∧
    puedeFormarConsejoMancomunadoArt25 2 true = true ∧
    puedeFormarConsejoMancomunadoArt25 3 true = true ∧
    evaluaIncentivoCarreraSanitariaArt26 true true true = true ∧
    integraSistemaInformacionArt27 true = true ∧
    medicamentoObligatorioEnSectorArt28 true = true ∧
    proyectoInvestigacionAlineadoArt29 true true = true ∧
    convenioTransferenciaValidoArt30 true true true true = true ∧
    -- Transitorias (fronteras 1/2), Generales y Final
    reorganizacionMSPEnPlazoDT1 ⟨1⟩ = true ∧
    reorganizacionMSPEnPlazoDT1 ⟨2⟩ = false ∧
    formulacionPlanEnPlazoDT2 ⟨1⟩ = true ∧
    formulacionPlanEnPlazoDT2 ⟨2⟩ = false ∧
    competenciaReglamentoDT3 true = true ∧
    prevaleceSobreNormaInferiorDG1 .ordenanza = true ∧
    subrogaObligacionesConasaPrevioDG2 true = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_SistemaNacionalDeSalud
