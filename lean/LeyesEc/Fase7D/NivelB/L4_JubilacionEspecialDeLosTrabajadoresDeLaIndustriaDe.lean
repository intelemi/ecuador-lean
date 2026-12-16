import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_JubilacionEspecialDeLosTrabajadoresDeLaIndustriaDe

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Jubilación Especial de los Trabajadores de la Industria del Cemento**
(R.O. 153, 21-03-1989; 7/7 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Arts. 1, 2, 3, 6 y Disposición Final Única constan en el corpus oficial con `estado = "inconstitucional"` y se clasifican como `.no_operativa`.
  - Arts. 4 y 5 constan con `estado = "modulado"`; se formalizan el incremento ex-fábrica de 2 centavos por kilo de cemento y el rol de agente de retención con remisión mensual al IESS, explicitando su condición modulada.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_JubilacionEspecialDeLosTrabajadoresDeLaIndustriaDe

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-jubilacion-especial-de-los-trabajadores-de-la-industria-de"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19890321
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Fronteras de modulación constitucional (Arts. 4 y 5)
-- ============================================================================

def fronteraModulacionCementoArt4y5 : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Efecto modulado de la contribución ex-fábrica al cemento tras la declaratoria de inconstitucionalidad parcial de la Ley"
  , motivoAbstencion :=
      "Los artículos 4 y 5 constan con estado modulado en el corpus consolidado; su exigibilidad concreta depende del régimen constitucional y de seguridad social aplicable."
  , autoridadInterprete :=
      "Corte Constitucional del Ecuador e Instituto Ecuatoriano de Seguridad Social"
  }

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 4 (modulado): Incremento de 2 centavos en el precio ex-fábrica por cada kilo de cemento
def incrementoCentavosPorKiloArt4 : CentavosUSD := ⟨2⟩

def calcularIncrementoExFabricaCentavosArt4 (kilosCemento : Nat) (modulacionHabilita : Bool) : CentavosUSD :=
  if modulacionHabilita then ⟨kilosCemento * incrementoCentavosPorKiloArt4.valor⟩
  else ⟨0⟩

-- Art. 5 (modulado): Empresas cementeras como agentes de retención, remisión mensual (1 mes) total al IESS
def periodoRemisionMesesArt5 : Meses := ⟨1⟩

def remisionMensualIESSValidaArt5 (esEmpresaCementera : Bool) (remitioTotalidad : Bool) (mesesDemora : Meses) : Bool :=
  esEmpresaCementera && remitioTotalidad && decide (mesesDemora.valor ≤ periodoRemisionMesesArt5.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Artículo declarado inconstitucional en el corpus oficial sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Artículo declarado inconstitucional en el corpus oficial sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Artículo declarado inconstitucional en el corpus oficial sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Disposición modulada: incremento de 2 centavos por kilo de cemento en precio ex-fábrica destinado a financiar la jubilación especial."
    , funcionesAsociadas := ["incrementoCentavosPorKiloArt4", "calcularIncrementoExFabricaCentavosArt4", "fronteraModulacionCementoArt4y5"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Disposición modulada: obligación de las empresas cementeras de retener el incremento del Art. 4 y remitir mensualmente la totalidad al IESS."
    , funcionesAsociadas := ["periodoRemisionMesesArt5", "remisionMensualIESSValidaArt5", "fronteraModulacionCementoArt4y5"] }
  , { unidadId := "art-6"
    , categoria := .no_operativa
    , resumen := "Artículo declarado inconstitucional en el corpus oficial sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .no_operativa
    , resumen := "Disposición final declarada inconstitucional en el corpus oficial sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_incremento_nulo_si_modulacion_no_habilita_art4 :
    ∀ (k : Nat),
      calcularIncrementoExFabricaCentavosArt4 k false = ⟨0⟩ := by
  intro k
  rfl

theorem thm_remision_tardia_invalida_art5 :
    ∀ (emp tot : Bool) (m : Meses),
      m.valor > 1 →
      remisionMensualIESSValidaArt5 emp tot m = false := by
  intro emp tot m hm
  unfold remisionMensualIESSValidaArt5 periodoRemisionMesesArt5
  cases emp <;> cases tot <;> simp [Nat.not_le_of_gt hm]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 4 (incremento 2 centavos/kilo -> para 10 kilos: 20, distinto de 10 y 30)
    calcularIncrementoExFabricaCentavosArt4 10 true = ⟨20⟩ ∧
    calcularIncrementoExFabricaCentavosArt4 10 true ≠ ⟨10⟩ ∧
    calcularIncrementoExFabricaCentavosArt4 10 true ≠ ⟨30⟩ ∧
    calcularIncrementoExFabricaCentavosArt4 10 false = ⟨0⟩ ∧
    -- Art. 5 (remisión mensual <= 1 mes: 0/1/2)
    remisionMensualIESSValidaArt5 true true ⟨0⟩ = true ∧
    remisionMensualIESSValidaArt5 true true ⟨1⟩ = true ∧
    remisionMensualIESSValidaArt5 true true ⟨2⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_JubilacionEspecialDeLosTrabajadoresDeLaIndustriaDe
