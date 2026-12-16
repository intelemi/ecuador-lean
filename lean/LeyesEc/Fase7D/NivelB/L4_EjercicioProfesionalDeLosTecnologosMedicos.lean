import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLosTecnologosMedicos

Formalización pura en Lean 4.36.0 (sin Mathlib, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Ejercicio Profesional de los Tecnólogos Médicos**
(R.O. Segundo Suplemento 643, 28-02-1995; 13/13 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 2: ejercicio subordinado/adecuado al diagnóstico y referencias de médicos, odontólogos
    y doctores en bioquímica y farmacia.
  - Art. 5: concursos públicos de oposición y merecimientos con intervención de un representante
    del Colegio Provincial de Tecnólogos Médicos.
  - Art. 6: declarado inconstitucional (`estado = "inconstitucional"`), clasificado `.no_operativa`.
  - Arts. 8–10: remuneración básica + beneficios adicionales; régimen público (ley de servicio civil)
    vs privado (comisión sectorial CT); honorarios de libre ejercicio según arancel del Ministerio de Trabajo.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLosTecnologosMedicos

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (13/13 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-ejercicio-profesional-de-los-tecnologos-medicos"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 13
  , fechaVigenciaDesde := 19950228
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive OrganoFederacionArt4 where
  | asambleaNacional
  | consejoDirectivoNacional
  | comiteEjecutivoNacional
  | colegiosProvinciales
  | tribunalesHonor
  | comisionesCientificas
  deriving DecidableEq, Repr, BEq

inductive SectorLaboralTecnologoArt9 where
  | sectorPublico
  | sectorPrivado
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt7RiesgosJornadaEspecial : FormalisationBoundary :=
  { unidadId := "art-7"
  , conceptoIndeterminado :=
      "Riesgos provenientes de las actividades en cada especialización para establecer jornadas especiales"
  , motivoAbstencion :=
      "La determinación técnica de niveles de riesgo por especialidad corresponde a las comisiones sectoriales y de trabajo del Código del Trabajo."
  , autoridadInterprete :=
      "Comisiones sectoriales y comisiones de trabajo establecidas en el Código del Trabajo"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def ejercicioGarantizadoArt1 (tituloNacionalSuperior tituloExtranjeroRevalidado : Bool) : Bool :=
  tituloNacionalSuperior || tituloExtranjeroRevalidado

def actuacionAdecuadaADiagnosticoArt2 (conDiagnosticoYReferenciaProfesionalAutorizado : Bool) : Bool :=
  conDiagnosticoYReferenciaProfesionalAutorizado

def entidadFederacionValidaArt3 (derechoPrivado sedeCapital jurisdiccionNacional : Bool) : Bool :=
  derechoPrivado && sedeCapital && jurisdiccionNacional

def esOrganoFederacionArt4 (o : OrganoFederacionArt4) : Bool :=
  match o with
  | .asambleaNacional => true
  | .consejoDirectivoNacional => true
  | .comiteEjecutivoNacional => true
  | .colegiosProvinciales => true
  | .tribunalesHonor => true
  | .comisionesCientificas => true

def concursoPublicoValidoArt5
    (concursoOposicionMerecimientos intervieneRepresentanteColegioProvincial : Bool) : Bool :=
  concursoOposicionMerecimientos && intervieneRepresentanteColegioProvincial

def procedeJornadaEspecialArt7 (riesgoAcreditadoPorComisionSectorial : Bool) : Bool :=
  riesgoAcreditadoPorComisionSectorial

def remuneracionTotalArt8 (sueldoBasico beneficiosAdicionalesLegales : CentavosUSD) : CentavosUSD :=
  ⟨sueldoBasico.valor + beneficiosAdicionalesLegales.valor⟩

def regimenSalarialAplicableArt9 (s : SectorLaboralTecnologoArt9)
    (conformeLeyServicioPublico conformeComisionSectorialCT : Bool) : Bool :=
  match s with
  | .sectorPublico => conformeLeyServicioPublico
  | .sectorPrivado => conformeComisionSectorialCT

def honorarioLibreEjercicioValidoArt10 (conformeArancelMinisterioTrabajo : Bool) : Bool :=
  conformeArancelMinisterioTrabajo

def estatutoVigenteTransitorioDT1 (reglamentoExpedido nuevosEstatutosAprobados : Bool) : Bool :=
  !(reglamentoExpedido && nuevosEstatutosAprobados)

def mandatoReglamentoPresidencialDT2 (expedidoEnPlazoConstitucional : Bool) : Bool :=
  expedidoEnPlazoConstitucional

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacion.valor ≤ fechaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 13/13
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Garantía de ejercicio profesional para titulados en el país o con título extranjero revalidado/reconocido."
    , funcionesAsociadas := ["ejercicioGarantizadoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Perfil profesional en prevención, diagnóstico, tratamiento y rehabilitación, sujeto a diagnóstico y referencias de médicos, odontólogos o bioquímicos."
    , funcionesAsociadas := ["actuacionAdecuadaADiagnosticoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Creación de la Federación Ecuatoriana de Tecnólogos Médicos como entidad de derecho privado con sede en la Capital y alcance nacional."
    , funcionesAsociadas := ["entidadFederacionValidaArt3"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Enumeración taxativa de los seis órganos de la Federación Ecuatoriana de Tecnólogos Médicos."
    , funcionesAsociadas := ["esOrganoFederacionArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Carácter complementario de plazas institucionales y provisión mediante concurso público con delegado del Colegio Provincial."
    , funcionesAsociadas := ["concursoPublicoValidoArt5"] }
  , { unidadId := "art-6"
    , categoria := .no_operativa
    , resumen := "Artículo declarado inconstitucional en el corpus oficial; sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Análisis de riesgos por comisiones sectoriales y de trabajo del Código del Trabajo para jornadas especiales."
    , funcionesAsociadas := ["procedeJornadaEspecialArt7", "fronteraArt7RiesgosJornadaEspecial"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Integración de la remuneración por sueldo básico más beneficios económicos adicionales legales o colectivos."
    , funcionesAsociadas := ["remuneracionTotalArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Regulación salarial diferenciada para sector público (servicio civil) y privado (comisiones sectoriales CT)."
    , funcionesAsociadas := ["regimenSalarialAplicableArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Determinación de honorarios en libre ejercicio conforme al arancel aprobado por el Ministerio de Trabajo."
    , funcionesAsociadas := ["honorarioLibreEjercicioValidoArt10"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Ultraactividad de las normas estatutarias gremiales mientras se dictan el reglamento y nuevos estatutos."
    , funcionesAsociadas := ["estatutoVigenteTransitorioDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Mandato al Presidente de la República para dictar el Reglamento dentro del plazo constitucional."
    , funcionesAsociadas := ["mandatoReglamentoPresidencialDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_sin_referencia_profesional_invalido_art2 :
    actuacionAdecuadaADiagnosticoArt2 false = false := by
  rfl

theorem thm_concurso_sin_colegio_provincial_invalido_art5 :
    ∀ (c : Bool), concursoPublicoValidoArt5 c false = false := by
  intro c
  unfold concursoPublicoValidoArt5
  simp

theorem thm_remuneracion_no_menor_a_basico_art8 :
    ∀ (b a : CentavosUSD),
      b.valor ≤ (remuneracionTotalArt8 b a).valor := by
  intro b a
  unfold remuneracionTotalArt8
  dsimp
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas
-- ============================================================================

example :
    ejercicioGarantizadoArt1 true false = true ∧
    ejercicioGarantizadoArt1 false false = false ∧
    actuacionAdecuadaADiagnosticoArt2 true = true ∧
    entidadFederacionValidaArt3 true true true = true ∧
    esOrganoFederacionArt4 .tribunalesHonor = true ∧
    concursoPublicoValidoArt5 true true = true ∧
    procedeJornadaEspecialArt7 true = true ∧
    remuneracionTotalArt8 ⟨46000⟩ ⟨5000⟩ = ⟨51000⟩ ∧
    regimenSalarialAplicableArt9 .sectorPublico true false = true ∧
    regimenSalarialAplicableArt9 .sectorPrivado false true = true ∧
    honorarioLibreEjercicioValidoArt10 true = true ∧
    estatutoVigenteTransitorioDT1 false true = true ∧
    estatutoVigenteTransitorioDT1 true true = false ∧
    mandatoReglamentoPresidencialDT2 true = true ∧
    leyVigenteDesdeRO true ⟨10⟩ ⟨10⟩ = true ∧
    leyVigenteDesdeRO true ⟨9⟩ ⟨10⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLosTecnologosMedicos
