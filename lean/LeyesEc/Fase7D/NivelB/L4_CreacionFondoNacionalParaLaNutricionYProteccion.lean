import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionFondoNacionalParaLaNutricionYProteccion

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Fondo Nacional para la Nutrición y Protección de la Población Infantil Ecuatoriana**
(R.O. 132, 20 de febrero de 1989; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 1 conserva vigente el literal c) (asignaciones presupuestarias, préstamos internos/externos y donaciones),
    habiendo sido derogados los literales a) y b) por Ley 51 (R.O. 349, 31-12-1993) y Ley 04 (R.O. 396, 10-03-1994).
  - Art. 5 regula la prohibición de traslado al productor y máximas sanciones respecto del impuesto del Art. 1 lit. a),
    regla derrotable cuya aplicabilidad tributaria depende de la vigencia de dicho literal a).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionFondoNacionalParaLaNutricionYProteccion

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19890220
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

inductive FuenteRecursoFondoArt1 where
  | literalADerogado
  | literalBDerogado
  | asignacionPresupuestaria
  | prestamoInternoOExterno
  | donacionAsignada
  deriving DecidableEq, Repr, BEq

inductive DestinoFinanciamientoArt2 where
  | nutricionYProteccionInfantil
  | etapaPrenatal
  | otroDestinoAjeno
  deriving DecidableEq, Repr, BEq

inductive SancionExportadorArt5 where
  | sinInfraccion
  | maximaSancionConRetiroCupoYPermiso
  | inaplicablePorDerogatoriaLitA
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

-- Art. 1: solo literal c) vigente
def fuenteRecursoVigenteArt1 (f : FuenteRecursoFondoArt1) : Bool :=
  match f with
  | .literalADerogado | .literalBDerogado => false
  | .asignacionPresupuestaria | .prestamoInternoOExterno | .donacionAsignada => true

-- Art. 2: recaudación BCE, acreditación diaria y destino exclusivo
def acreditacionYDestinoValidoArt2
    (recaudadoPorBCE acreditadoDiariamente : Bool) (destino : DestinoFinanciamientoArt2) : Bool :=
  recaudadoPorBCE &&
  acreditadoDiariamente &&
  match destino with
  | .nutricionYProteccionInfantil | .etapaPrenatal => true
  | .otroDestinoAjeno => false

-- Art. 3: formulación, aprobación y ejecución por ministerios del Frente Social
def gestionPlanAnualValidaArt3 (sonMinisteriosFrenteSocial incluyePresupuestoAnual : Bool) : Bool :=
  sonMinisteriosFrenteSocial && incluyePresupuestoAnual

-- Art. 4: reglamento presidencial en plazo no mayor a 90 días
def plazoMaximoReglamentoDiasArt4 : Dias := ⟨90⟩

def reglamentoEnPlazoArt4 (esPresidente : Bool) (diasDesdeVigencia : Dias) : Bool :=
  esPresidente && decide (diasDesdeVigencia.valor ≤ plazoMaximoReglamentoDiasArt4.valor)

-- Art. 5: no traslado al productor del impuesto del Art. 1 lit. a) (derrotado por derogatoria de lit. a)
def evaluarTrasladoImpuestoArt5
    (impuestoLitAVigente exportaNoPetrolero trasladaAlProductor : Bool) : SancionExportadorArt5 :=
  if !impuestoLitAVigente then .inaplicablePorDerogatoriaLitA
  else if exportaNoPetrolero && trasladaAlProductor then .maximaSancionConRetiroCupoYPermiso
  else .sinInfraccion

-- Disposición Final Única: vigencia desde publicación R.O. (20-02-1989) y derogatoria opuestas
def fechaPublicacionRODFU : Nat := 19890220

def normaVigenteYPrevalenteDFU (fechaConsulta : Nat) (esDisposicionOpuesta : Bool) : Bool :=
  decide (fechaPublicacionRODFU ≤ fechaConsulta) && !esDisposicionOpuesta

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el Fondo Nacional para la Nutrición y Protección de la Población Infantil Ecuatoriana con recursos vigentes del literal c) (asignaciones, préstamos y donaciones) tras derogarse literales a) y b)."
    , funcionesAsociadas := ["fuenteRecursoVigenteArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Dispone la recaudación y acreditación diaria por el BCE para financiar exclusivamente planes de nutrición y protección infantil incluida la etapa prenatal."
    , funcionesAsociadas := ["acreditacionYDestinoValidoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Asigna a los ministerios del Frente Social formular, aprobar y ejecutar los planes, programas y presupuestos anuales."
    , funcionesAsociadas := ["gestionPlanAnualValidaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Establece un plazo no mayor a 90 días para que el Presidente de la República dicte el reglamento de aplicación."
    , funcionesAsociadas := ["plazoMaximoReglamentoDiasArt4", "reglamentoEnPlazoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Prohíbe trasladar al productor el impuesto del Art. 1 lit. a) bajo máximas sanciones (cupo y permiso de exportación), derrotada por la derogatoria del literal a)."
    , funcionesAsociadas := ["evaluarTrasladoImpuestoArt5"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Deroga disposiciones opuestas y dispone la vigencia desde su publicación en el Registro Oficial (20-02-1989)."
    , funcionesAsociadas := ["fechaPublicacionRODFU", "normaVigenteYPrevalenteDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_literales_derogados_no_vigentes_art1 :
    fuenteRecursoVigenteArt1 .literalADerogado = false ∧
    fuenteRecursoVigenteArt1 .literalBDerogado = false := by
  exact ⟨rfl, rfl⟩

theorem thm_plazo_reglamento_max_90_art4 :
    ∀ (d : Dias), d.valor > 90 → reglamentoEnPlazoArt4 true d = false := by
  intro d hd
  unfold reglamentoEnPlazoArt4 plazoMaximoReglamentoDiasArt4
  simp [Nat.not_le_of_gt hd]

theorem thm_art5_inaplicable_si_lit_a_derogado :
    ∀ (exp tras : Bool),
      evaluarTrasladoImpuestoArt5 false exp tras = .inaplicablePorDerogatoriaLitA := by
  intro exp tras
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    fuenteRecursoVigenteArt1 .asignacionPresupuestaria = true ∧
    fuenteRecursoVigenteArt1 .donacionAsignada = true ∧
    acreditacionYDestinoValidoArt2 true true .etapaPrenatal = true ∧
    acreditacionYDestinoValidoArt2 true true .otroDestinoAjeno = false ∧
    gestionPlanAnualValidaArt3 true true = true ∧
    -- Art. 4 fronteras exactas: 89 / 90 / 91 días
    reglamentoEnPlazoArt4 true ⟨89⟩ = true ∧
    reglamentoEnPlazoArt4 true ⟨90⟩ = true ∧
    reglamentoEnPlazoArt4 true ⟨91⟩ = false ∧
    -- Art. 5
    evaluarTrasladoImpuestoArt5 false true true = .inaplicablePorDerogatoriaLitA ∧
    evaluarTrasladoImpuestoArt5 true true true = .maximaSancionConRetiroCupoYPermiso ∧
    -- DFU fronteras exactas: 19890219 / 19890220 / 19890221
    normaVigenteYPrevalenteDFU 19890219 false = false ∧
    normaVigenteYPrevalenteDFU 19890220 false = true ∧
    normaVigenteYPrevalenteDFU 19890221 false = true ∧
    normaVigenteYPrevalenteDFU 19890220 true = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionFondoNacionalParaLaNutricionYProteccion
