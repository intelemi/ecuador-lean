import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_SustitutivaALaLeyDeEjercicioProfesionalDeLosEconomis

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley Sustitutiva a la Ley de Ejercicio Profesional de los Economistas y Doctores en
Ciencias Económicas**
(R.O. No. 363, 17 de julio de 1998; última reforma 14-05-2008; 16/16 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 4 y Art. 5 figuran con `estado = "modulado"` en el corpus oficial (modulación constitucional
    respecto a la colegiación obligatoria para el ejercicio profesional).
  - Art. 7 sanciona con nulidad el concurso público sin participación del delegado gremial.
  - Art. 10 fija retención del `1 %` (`100` bps) sobre honorarios para financiar el Colegio respectivo.
  - Disposición Transitoria Tercera fija `90` días desde la publicación en R.O. para aprobar estatutos.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_SustitutivaALaLeyDeEjercicioProfesionalDeLosEconomis

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (16/16 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-sustitutiva-a-la-ley-de-ejercicio-profesional-de-los-economis"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 16
  , fechaVigenciaDesde := 19980717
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TituloEconomistaArt1 where
  | doctorCienciasEconomicasNacional
  | economistaNacional
  | tituloExteriorRevalidado
  | otroTituloSinRevalidacion
  deriving DecidableEq, Repr, BEq

inductive OrganismoFederacionArt3 where
  | asambleaNacional
  | comiteEjecutivoNacional
  | colegiosEconomistas
  | tribunalesHonorProvinciales
  deriving DecidableEq, Repr, BEq

inductive ActividadEconomistaArt4 where
  | estudiosYConsultoria
  | planificacionEconomica
  | proyectosInversion
  | misionesDiplomaticasEconomicas
  | comitesContratacionPublica
  | consejeriaEmbajadas
  | comitesYConsejosColegiados
  | asesoriaODireccionOrganismosEconomicos
  | asesoriaCompanias
  | peritajesYSindicatura
  | auditoriaEInterventoriaFinanciera
  | docenciaUniversitaria
  | otrasCienciasEconomicas
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de modulación / estándar abierto
-- ============================================================================

def fronteraArt4ModulacionColegiacion : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado := "Alcance modulado del requisito de afiliación a un Colegio para ejercer actividades económicas"
  , motivoAbstencion := "El artículo tiene estado modulado respecto a la exigibilidad de colegiación obligatoria bajo libertad de asociación."
  , autoridadInterprete := "Corte Constitucional del Ecuador"
  }

def fronteraArt5ModulacionAfiliacion : FormalisationBoundary :=
  { unidadId := "art-5"
  , conceptoIndeterminado := "Obligatoriedad de afiliación gremial provincial para ejercer la profesión"
  , motivoAbstencion := "El artículo registra estado modulado por incompatibilidad constitucional de la colegiación forzosa."
  , autoridadInterprete := "Corte Constitucional del Ecuador"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

def esEconomistaAmparadoArt1 (t : TituloEconomistaArt1) : Bool :=
  match t with
  | .otroTituloSinRevalidacion => false
  | _ => true

def naturalezaFederacionArt2 (derechoPrivado sinFinesLucro jurisdiccionNacional : Bool) : Bool :=
  derechoPrivado && sinFinesLucro && jurisdiccionNacional

def esOrganismoFederacionArt3 (o : OrganismoFederacionArt3) : Bool :=
  match o with
  | .asambleaNacional => true
  | .comiteEjecutivoNacional => true
  | .colegiosEconomistas => true
  | .tribunalesHonorProvinciales => true

def campoAccionHabilitadoArt4 (t : TituloEconomistaArt1) (_act : ActividadEconomistaArt4) : Bool :=
  esEconomistaAmparadoArt1 t

def colegioAfiliacionCorrespondienteArt5 (existeColegioEnProvincia : Bool) : String :=
  if existeColegioEnProvincia then "colegio-provincial-propio"
  else "colegio-provincia-mas-cercana"

def contratacionPermitidaArt6 (poseeTituloSuperiorEconomia : Bool) : Bool :=
  poseeTituloSuperiorEconomia

def concursoPublicoValidoArt7 (porTitulosYMerecimientos participoDelegadoGremial : Bool) : Bool :=
  porTitulosYMerecimientos && participoDelegadoGremial

def ascensosSegunEscalafonArt8 (cumpleLeyEscalafon : Bool) : Bool :=
  cumpleLeyEscalafon

def legitimadoDenunciaEjercicioIlegalArt9 (esFederacionOColegioProvincial : Bool) : Bool :=
  esFederacionOColegioProvincial

def tasaRetencionHonorariosBpsArt10 : PuntosBase := ⟨100⟩

def retencionColegioArt10 (honorariosPagados : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase honorariosPagados.valor tasaRetencionHonorariosBpsArt10⟩

def honorarioProfesionalValidoArt11 (honorarioPactado arancelMinimoPresidencial : CentavosUSD) : Bool :=
  decide (honorarioPactado.valor ≥ arancelMinimoPresidencial.valor)

def sueldoTransitorioDT2 (leyEscalafonVigente cubrePresupuestoInstitucional : Bool) : Bool :=
  if leyEscalafonVigente then true else cubrePresupuestoInstitucional

def plazoEstatutosDT3 : Dias := ⟨90⟩

def estatutosEnPlazoDT3 (diasDesdeRO : Dias) (aprobadoPorMinistro : Bool) : Bool :=
  aprobadoPorMinistro && decide (diasDesdeRO.valor ≤ plazoEstatutosDT3.valor)

def reglamentoEnPlazoConstitucionalDT4 (expedidoDentroPlazoConstitucional : Bool) : Bool :=
  expedidoDentroPlazoConstitucional

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 16/16
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Ámbito y definición de títulos de Doctor en Ciencias Económicas y Economista nacionales o revalidados."
    , funcionesAsociadas := ["esEconomistaAmparadoArt1"] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Naturaleza jurídica de derecho privado, sin fines de lucro y alcance nacional de la Federación."
    , funcionesAsociadas := ["naturalezaFederacionArt2"] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Cuatro organismos constitutivos de la Federación Nacional de Economistas."
    , funcionesAsociadas := ["esOrganismoFederacionArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Trece ámbitos de acción profesional en ciencias económicas (norma modulada respecto a colegiación)."
    , funcionesAsociadas := ["campoAccionHabilitadoArt4", "fronteraArt4ModulacionColegiacion"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Regla de afiliación a colegio provincial o más cercano (norma modulada respecto a obligatoriedad)."
    , funcionesAsociadas := ["colegioAfiliacionCorrespondienteArt5", "fronteraArt5ModulacionAfiliacion"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Prohibición en sectores público y privado de contratar sin título superior en economía para funciones del Art. 4."
    , funcionesAsociadas := ["contratacionPermitidaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Concurso público de títulos y merecimientos, nulo si no participa delegado del Colegio o Federación."
    , funcionesAsociadas := ["concursoPublicoValidoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Remisión de ascensos y promociones a la Ley de Escalafón y Sueldos."
    , funcionesAsociadas := ["ascensosSegunEscalafonArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Facultad de vigilancia y denuncia del ejercicio ilegal por la Federación o colegios provinciales."
    , funcionesAsociadas := ["legitimadoDenunciaEjercicioIlegalArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Sueldo sujeto a escalafón y retención del 1 % sobre honorarios para financiar al Colegio respectivo."
    , funcionesAsociadas := ["retencionColegioArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Honorarios convencionales en libre ejercicio con piso mínimo en el Arancel aprobado por el Presidente."
    , funcionesAsociadas := ["honorarioProfesionalValidoArt11"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .no_operativa
    , resumen := "Derogatoria expresa de la Ley de Ejercicio Profesional de 1974 (R.O. 674)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Regulación presupuestaria transitoria de sueldos hasta la vigencia de la Ley de Escalafón."
    , funcionesAsociadas := ["sueldoTransitorioDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde publicación en R.O. para elaborar estatutos y someterlos a aprobación ministerial."
    , funcionesAsociadas := ["estatutosEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Mandato de expedición del Reglamento dentro del plazo constitucional."
    , funcionesAsociadas := ["reglamentoEnPlazoConstitucionalDT4"] }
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

theorem thm_ausencia_delegado_anula_concurso_art7 :
    ∀ (mer : Bool), concursoPublicoValidoArt7 mer false = false := by
  intro mer
  cases mer <;> rfl

theorem thm_retencion_1_pct_honorarios_art10 :
    ∀ (h : CentavosUSD), (retencionColegioArt10 h).valor = h.valor / 100 := by
  intro h
  unfold retencionColegioArt10 aplicarPuntosBase tasaRetencionHonorariosBpsArt10
  dsimp only
  rw [show (10000 : Nat) = 100 * 100 from rfl]
  exact Nat.mul_div_mul_right h.valor 100 (by decide)

theorem thm_estatutos_fuera_90_dias_extemporaneo_dt3 :
    ∀ (d : Dias) (ap : Bool), d.valor > 90 → estatutosEnPlazoDT3 d ap = false := by
  intro d ap hd
  unfold estatutosEnPlazoDT3 plazoEstatutosDT3
  have hFalse : decide (d.valor ≤ 90) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  rw [hFalse, Bool.and_false]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esEconomistaAmparadoArt1 .economistaNacional = true ∧
    esEconomistaAmparadoArt1 .otroTituloSinRevalidacion = false ∧
    naturalezaFederacionArt2 true true true = true ∧
    esOrganismoFederacionArt3 .tribunalesHonorProvinciales = true ∧
    campoAccionHabilitadoArt4 .doctorCienciasEconomicasNacional .peritajesYSindicatura = true ∧
    colegioAfiliacionCorrespondienteArt5 true = "colegio-provincial-propio" ∧
    colegioAfiliacionCorrespondienteArt5 false = "colegio-provincia-mas-cercana" ∧
    contratacionPermitidaArt6 true = true ∧
    contratacionPermitidaArt6 false = false ∧
    concursoPublicoValidoArt7 true true = true ∧
    concursoPublicoValidoArt7 true false = false ∧
    ascensosSegunEscalafonArt8 true = true ∧
    legitimadoDenunciaEjercicioIlegalArt9 true = true ∧
    retencionColegioArt10 ⟨99⟩ = ⟨0⟩ ∧
    retencionColegioArt10 ⟨100⟩ = ⟨1⟩ ∧
    retencionColegioArt10 ⟨10000⟩ = ⟨100⟩ ∧
    honorarioProfesionalValidoArt11 ⟨999⟩ ⟨1000⟩ = false ∧
    honorarioProfesionalValidoArt11 ⟨1000⟩ ⟨1000⟩ = true ∧
    honorarioProfesionalValidoArt11 ⟨1001⟩ ⟨1000⟩ = true ∧
    sueldoTransitorioDT2 false true = true ∧
    estatutosEnPlazoDT3 ⟨89⟩ true = true ∧
    estatutosEnPlazoDT3 ⟨90⟩ true = true ∧
    estatutosEnPlazoDT3 ⟨91⟩ true = false ∧
    reglamentoEnPlazoConstitucionalDT4 true = true ∧
    leyVigenteDesdeRO true ⟨1998, 7, 17⟩ ⟨1998, 7, 17⟩ = true ∧
    leyVigenteDesdeRO true ⟨1998, 7, 16⟩ ⟨1998, 7, 17⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_SustitutivaALaLeyDeEjercicioProfesionalDeLosEconomis
