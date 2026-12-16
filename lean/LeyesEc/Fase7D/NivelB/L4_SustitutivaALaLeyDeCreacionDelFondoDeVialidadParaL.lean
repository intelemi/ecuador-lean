import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_SustitutivaALaLeyDeCreacionDelFondoDeVialidadParaL

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley Sustitutiva a la Ley de Creación del Fondo de Vialidad para la Provincia de Loja, FONDVIAL**
(R.O. 335, 09-06-1998; 8/8 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_SustitutivaALaLeyDeCreacionDelFondoDeVialidadParaL

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (8/8 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-sustitutiva-a-la-ley-de-creacion-del-fondo-de-vialidad-para-l"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 8
  , fechaVigenciaDesde := 19980609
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
  , "disposicion-transitoria-unica"
  ]

-- ============================================================================
-- 2. Funciones ejecutables por unidad normativa
-- ============================================================================

def bpsImpuestoVehiculoUsadoArt1 : PuntosBase := ⟨100⟩
def plazoPagoImpuestoDiasArt1 : Dias := ⟨30⟩

def impuestoCompraVehiculoUsadoArt1 (baseImponible : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase baseImponible.valor bpsImpuestoVehiculoUsadoArt1⟩

def pagoDentroPlazoLegalArt1 (diasDesdeSuscripcionContrato : Dias) : Bool :=
  decide (diasDesdeSuscripcionContrato.valor ≤ plazoPagoImpuestoDiasArt1.valor)

def sujetoActivoEsSRIArt3 (esSRIEnNombreDelEstado : Bool) : Bool :=
  esSRIEnNombreDelEstado

def esSujetoPasivoTributoArt4 (adquirenteVehiculoUsado depositadoEnEntidadAutorizada : Bool) : Bool :=
  adquirenteVehiculoUsado && depositadoEnEntidadAutorizada

def baseImponibleMinimaVehiculoArt5 (valorContrato avaluoMinisterioFinanzas : CentavosUSD) : CentavosUSD :=
  ⟨Nat.max valorContrato.valor avaluoMinisterioFinanzas.valor⟩

def puedeExtenderMatriculaArt6 (esJefaturaTransitoOCTG presentoJustificativoPago1PorCiento : Bool) : Bool :=
  esJefaturaTransitoOCTG && presentoJustificativoPago1PorCiento

def bpsPorcionFideicomisoEquiposDTU : PuntosBase := ⟨5000⟩

def montoFideicomisoEquiposDTU (recaudacionTotalFONDVIAL : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase recaudacionTotalFONDVIAL.valor bpsPorcionFideicomisoEquiposDTU⟩

-- ============================================================================
-- 3. Clasificación exhaustiva 8/8
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Impuesto del 1 % sobre compra de vehículos usados pagadero dentro de 30 días desde la suscripción y depósito en Cuenta Única."
    , funcionesAsociadas := ["bpsImpuestoVehiculoUsadoArt1", "plazoPagoImpuestoDiasArt1", "impuestoCompraVehiculoUsadoArt1", "pagoDentroPlazoLegalArt1"] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Artículo derogado expresamente en el texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Sujeto activo del tributo: el Estado por intermedio del Servicio de Rentas Internas."
    , funcionesAsociadas := ["sujetoActivoEsSRIArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Sujetos pasivos: adquirentes de vehículos usados obligados al depósito dentro del plazo legal."
    , funcionesAsociadas := ["esSujetoPasivoTributoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Piso de base imponible equivalente al avalúo de vehículos motorizados fijado por el Ministerio de Finanzas."
    , funcionesAsociadas := ["baseImponibleMinimaVehiculoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Bloqueo de matrícula vehicular por Jefaturas de Tránsito o CTG sin justificativo de pago del impuesto del 1 %."
    , funcionesAsociadas := ["puedeExtenderMatriculaArt6"] }
  , { unidadId := "art-7"
    , categoria := .no_operativa
    , resumen := "Artículo derogado expresamente en el texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Destinación del 50 % de recaudaciones FONDVIAL a fideicomisos con el BCE para equipos camineros de municipios y Consejo Provincial de Loja."
    , funcionesAsociadas := ["bpsPorcionFideicomisoEquiposDTU", "montoFideicomisoEquiposDTU"] }
  ]

-- ============================================================================
-- 4. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_base_imponible_nunca_menor_al_avaluo_art5 :
    ∀ (vc av : CentavosUSD),
      (baseImponibleMinimaVehiculoArt5 vc av).valor ≥ av.valor := by
  intro vc av
  exact Nat.le_max_right _ _

theorem thm_sin_justificativo_pago_prohibida_matricula_art6 :
    ∀ (j : Bool),
      puedeExtenderMatriculaArt6 j false = false := by
  intro j
  cases j <;> rfl

theorem thm_pago_fuera_30_dias_extemporaneo_art1 :
    ∀ (d : Dias),
      d.valor > 30 →
      pagoDentroPlazoLegalArt1 d = false := by
  intro d hd
  unfold pagoDentroPlazoLegalArt1 plazoPagoImpuestoDiasArt1
  simp [decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 5. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Impuesto 1 % (100 bps sobre 10000 = 100) y plazo 29/30/31 días Art. 1
    impuestoCompraVehiculoUsadoArt1 ⟨10000⟩ = ⟨100⟩ ∧
    pagoDentroPlazoLegalArt1 ⟨29⟩ = true ∧
    pagoDentroPlazoLegalArt1 ⟨30⟩ = true ∧
    pagoDentroPlazoLegalArt1 ⟨31⟩ = false ∧
    sujetoActivoEsSRIArt3 true = true ∧
    esSujetoPasivoTributoArt4 true true = true ∧
    baseImponibleMinimaVehiculoArt5 ⟨8000⟩ ⟨10000⟩ = ⟨10000⟩ ∧
    baseImponibleMinimaVehiculoArt5 ⟨12000⟩ ⟨10000⟩ = ⟨12000⟩ ∧
    puedeExtenderMatriculaArt6 true true = true ∧
    puedeExtenderMatriculaArt6 true false = false ∧
    -- Fideicomiso 50 % (5000 bps sobre 10000 = 5000) DTU
    montoFideicomisoEquiposDTU ⟨10000⟩ = ⟨5000⟩ := by
  decide

end LeyesEc.Fase7D.NivelB.L4_SustitutivaALaLeyDeCreacionDelFondoDeVialidadParaL
