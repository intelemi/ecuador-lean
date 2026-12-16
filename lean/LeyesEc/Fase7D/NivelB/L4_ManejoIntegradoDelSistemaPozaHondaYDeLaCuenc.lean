import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ManejoIntegradoDelSistemaPozaHondaYDeLaCuenc

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley para el Manejo Integrado del Sistema Poza Honda y de la Cuenca del Río Portoviejo**
(R.O. 212, 17 de noviembre de 2003; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ManejoIntegradoDelSistemaPozaHondaYDeLaCuenc

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-para-el-manejo-integrado-del-sistema-poza-honda-y-de-la-cuenc"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 20031117
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProyectoHidricoArt1 where
  | manejoIntegradoCuencaRioPortoviejo
  | sistemaTrasvasePozaHondaSancan
  | otroProyectoAjeno
  deriving DecidableEq, Repr, BEq

inductive EntidadEjecutoraArt2 where
  | corporacionCRM
  | municipioPortoviejoODelegado
  | otraEntidad
  deriving DecidableEq, Repr, BEq

inductive TipoContraparteConvenioArt5 where
  | institucionPublicaNacional
  | institucionPublicaExtranjera
  | entidadPrivadaNacional
  | entidadPrivadaExtranjera
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

-- Art. 1: declaratoria prioritaria y deber de respaldo nacional y seccional
def esPrioritarioConRespaldoEstatalArt1
    (proyecto : ProyectoHidricoArt1) (respaldoNacionalYSeccional : Bool) : Bool :=
  respaldoNacionalYSeccional &&
  match proyecto with
  | .manejoIntegradoCuencaRioPortoviejo | .sistemaTrasvasePozaHondaSancan => true
  | .otroProyectoAjeno => false

-- Art. 2: competencia de ejecución y manejo
def ejecutorAutorizadoArt2 (proyecto : ProyectoHidricoArt1) (ente : EntidadEjecutoraArt2) : Bool :=
  match proyecto, ente with
  | .sistemaTrasvasePozaHondaSancan, .corporacionCRM => true
  | .manejoIntegradoCuencaRioPortoviejo, .municipioPortoviejoODelegado => true
  | _, _ => false

-- Art. 3: deber de coordinación del Municipio de Portoviejo con CRM y municipios beneficiarios
def cumpleCoordinacionCuencaArt3
    (coordinaConCRM coordinaConMunicipiosBeneficiarios : Bool) : Bool :=
  coordinaConCRM && coordinaConMunicipiosBeneficiarios

-- Art. 4: tope de gastos administrativos corrientes = 10 % (1000 bps) de inversiones anuales
def topeGastosAdminBpsArt4 : PuntosBase := ⟨1000⟩

def gastosAdminEnTopeLegalArt4
    (enEtapaEjecucion : Bool) (inversionAnualCentavos gastoAdminCentavos : CentavosUSD) : Bool :=
  if !enEtapaEjecucion then gastoAdminCentavos.valor == 0
  else
    decide (gastoAdminCentavos.valor ≤ aplicarPuntosBase inversionAnualCentavos.valor topeGastosAdminBpsArt4)

-- Art. 5: convenios del Municipio de Portoviejo con sector público o privado, nacional o extranjero
def convenioHabilitadoArt5
    (esMunicipioPortoviejo : Bool) (_contraparte : TipoContraparteConvenioArt5) (objetoEsProyectoCuenca : Bool) : Bool :=
  esMunicipioPortoviejo && objetoEsProyectoCuenca

-- Disposición Final Única: vigencia desde publicación en R.O. (17-11-2003)
def fechaVigenciaRODFU : Nat := 20031117

def leyVigenteEnFechaDFU (fechaConsulta : Nat) : Bool :=
  decide (fechaVigenciaRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Declara prioritarios y de interés nacional los proyectos Cuenca del Río Portoviejo y Trasvase Poza Honda - Sancán con compromiso de respaldo estatal."
    , funcionesAsociadas := ["esPrioritarioConRespaldoEstatalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Asigna el Sistema de Trasvase Poza Honda - Sancán a la CRM y la Cuenca del Río Portoviejo al Municipio de Portoviejo como Unidad Ejecutora."
    , funcionesAsociadas := ["ejecutorAutorizadoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Obliga al Municipio de Portoviejo a coordinar la ejecución del proyecto de la cuenca con la CRM y los municipios beneficiarios."
    , funcionesAsociadas := ["cumpleCoordinacionCuencaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Permite a la Unidad Ejecutora imputar gastos administrativos corrientes hasta por el 10 % de las inversiones anuales durante la ejecución."
    , funcionesAsociadas := ["topeGastosAdminBpsArt4", "gastosAdminEnTopeLegalArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Faculta al Municipio de Portoviejo para suscribir convenios con instituciones públicas y privadas, nacionales y extranjeras, para el proyecto de la cuenca."
    , funcionesAsociadas := ["convenioHabilitadoArt5"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Establece la vigencia de la Ley a partir de su publicación en el Registro Oficial (17-11-2003)."
    , funcionesAsociadas := ["fechaVigenciaRODFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_competencia_exclusiva_art2 :
    ejecutorAutorizadoArt2 .sistemaTrasvasePozaHondaSancan .municipioPortoviejoODelegado = false ∧
    ejecutorAutorizadoArt2 .manejoIntegradoCuencaRioPortoviejo .corporacionCRM = false := by
  exact ⟨rfl, rfl⟩

theorem thm_tope_10_porciento_gastos_art4 :
    ∀ (inv gasto : CentavosUSD),
      gastosAdminEnTopeLegalArt4 true inv gasto = true →
      gasto.valor ≤ (inv.valor * 1000) / 10000 := by
  intro inv gasto h
  unfold gastosAdminEnTopeLegalArt4 at h
  simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq] at h
  exact h

theorem thm_vigencia_desde_publicacion_dfu :
    ∀ (f : Nat), f < fechaVigenciaRODFU → leyVigenteEnFechaDFU f = false := by
  intro f hf
  unfold leyVigenteEnFechaDFU
  simp [Nat.not_le_of_gt hf]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esPrioritarioConRespaldoEstatalArt1 .manejoIntegradoCuencaRioPortoviejo true = true ∧
    ejecutorAutorizadoArt2 .sistemaTrasvasePozaHondaSancan .corporacionCRM = true ∧
    ejecutorAutorizadoArt2 .manejoIntegradoCuencaRioPortoviejo .municipioPortoviejoODelegado = true ∧
    cumpleCoordinacionCuencaArt3 true true = true ∧
    cumpleCoordinacionCuencaArt3 true false = false ∧
    -- Art. 4 fronteras exactas: 10 % de 100000 = 10000 (9999 / 10000 / 10001)
    gastosAdminEnTopeLegalArt4 true ⟨100000⟩ ⟨9999⟩ = true ∧
    gastosAdminEnTopeLegalArt4 true ⟨100000⟩ ⟨10000⟩ = true ∧
    gastosAdminEnTopeLegalArt4 true ⟨100000⟩ ⟨10001⟩ = false ∧
    convenioHabilitadoArt5 true .entidadPrivadaExtranjera true = true ∧
    -- DFU fronteras exactas: 20031116 / 20031117 / 20031118
    leyVigenteEnFechaDFU 20031116 = false ∧
    leyVigenteEnFechaDFU 20031117 = true ∧
    leyVigenteEnFechaDFU 20031118 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ManejoIntegradoDelSistemaPozaHondaYDeLaCuenc
