import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_FinanciamientoDeLasCentralesSindicales

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Financiamiento de las Centrales Sindicales**
(R.O. 804, 09-08-1984; 3/3 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 3 unidades oficiales (`art-1` a `art-3`).
- Modela la cuota obligatoria adicional del 0.5 % (`50` bps) de la remuneración para trabajadores de instituciones con
  organizaciones afiliadas a confederaciones nacionales de trabajadores (adicional al Art. 443 num. 7 CT),
  la fiscalización anual del Ministerio del Trabajo y el informe público anual a los afiliados (Art. 1),
  el descuento obligatorio por empleadores públicos o privados y entrega mediante cheque cruzado a la orden
  de la confederación nacional respectiva (Art. 2), y la vigencia desde la promulgación (Art. 3).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_FinanciamientoDeLasCentralesSindicales

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (3/3 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-financiamiento-de-las-centrales-sindicales"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 3
  , fechaVigenciaDesde := 19840809
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  ]

-- ============================================================================
-- 2. Tipos de dominio sindical y laboral
-- ============================================================================

inductive SectorEmpleador where
  | publico
  | privado
  deriving DecidableEq, Repr, BEq

inductive FormaEntregaDescuento where
  | chequeCruzadoOrdenConfederacionNacional
  | efectivoUOtroMedio
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Cuota adicional 0.5 % (50 bps) de remuneración; fiscalización Ministerio del Trabajo e informe anual
def tasaCuotaAdicionalSindicalBpsArt1 : PuntosBase := ⟨50⟩ -- 0.5 %

def calcularCuotaAdicionalSindicalArt1
    (organizacionAfiliadaAConfederacion : Bool) (remuneracionCentavos : CentavosUSD) : CentavosUSD :=
  if organizacionAfiliadaAConfederacion then
    ⟨aplicarPuntosBase remuneracionCentavos.valor tasaCuotaAdicionalSindicalBpsArt1⟩
  else
    ⟨0⟩

def controlTransparenciaAnualValidoArt1
    (fiscalizadoAnualmenteMinTrabajo informePublicoAnualAfiliados : Bool) : Bool :=
  fiscalizadoAnualmenteMinTrabajo && informePublicoAnualAfiliados

-- Art. 2: Descuento obligatorio por empleador público o privado y entrega por cheque cruzado al representante legal
def retencionYEntregaEmpleadorValidaArt2
    (_sector : SectorEmpleador) (descuentoAplicado entregadoARepresentanteLegal : Bool)
    (forma : FormaEntregaDescuento) : Bool :=
  descuentoAplicado &&
  entregadoARepresentanteLegal &&
  (forma == .chequeCruzadoOrdenConfederacionNacional)

-- Art. 3: Vigencia a partir de la fecha de su promulgación
def leyVigenteDesdePromulgacionArt3 (promulgada : Bool) (fechaActual fechaPromulgacion : Dias) : Bool :=
  promulgada && decide (fechaPromulgacion.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 3/3
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Cuota obligatoria adicional del 0.5 % de remuneración para confederaciones nacionales, fiscalización anual del Ministerio del Trabajo e informe anual."
    , funcionesAsociadas := ["tasaCuotaAdicionalSindicalBpsArt1", "calcularCuotaAdicionalSindicalArt1", "controlTransparenciaAnualValidoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Obligación de empleadores públicos y privados de descontar la cuota y entregarla mediante cheque cruzado a la orden de la confederación."
    , funcionesAsociadas := ["retencionYEntregaEmpleadorValidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la fecha de promulgación de la Ley."
    , funcionesAsociadas := ["leyVigenteDesdePromulgacionArt3"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_cuota_sindical_monotona_art1 :
    ∀ (r1 r2 : CentavosUSD),
      r1.valor ≤ r2.valor →
      (calcularCuotaAdicionalSindicalArt1 true r1).valor ≤
      (calcularCuotaAdicionalSindicalArt1 true r2).valor := by
  intro r1 r2 h
  exact aplicarPuntosBase_monotono r1.valor r2.valor tasaCuotaAdicionalSindicalBpsArt1 h

theorem thm_sin_afiliacion_confederacion_cuota_cero_art1 :
    ∀ (r : CentavosUSD),
      calcularCuotaAdicionalSindicalArt1 false r = ⟨0⟩ := by
  intro r
  rfl

theorem thm_entrega_sin_cheque_cruzado_invalida_art2 :
    ∀ (s : SectorEmpleador) (d e : Bool),
      retencionYEntregaEmpleadorValidaArt2 s d e .efectivoUOtroMedio = false := by
  intro s d e
  unfold retencionYEntregaEmpleadorValidaArt2
  have hc : (FormaEntregaDescuento.efectivoUOtroMedio == FormaEntregaDescuento.chequeCruzadoOrdenConfederacionNacional) = false := rfl
  simp [hc]

-- ============================================================================
-- 6. Pruebas de fronteras exactas
-- ============================================================================

example :
    -- Tasa 0.5% = 50 bps sobre 10000 centavos = 50 centavos
    calcularCuotaAdicionalSindicalArt1 true ⟨10000⟩ = ⟨50⟩ ∧
    calcularCuotaAdicionalSindicalArt1 true ⟨19999⟩ = ⟨99⟩ ∧
    calcularCuotaAdicionalSindicalArt1 false ⟨10000⟩ = ⟨0⟩ ∧
    controlTransparenciaAnualValidoArt1 true true = true ∧
    controlTransparenciaAnualValidoArt1 true false = false ∧
    retencionYEntregaEmpleadorValidaArt2 .publico true true .chequeCruzadoOrdenConfederacionNacional = true ∧
    retencionYEntregaEmpleadorValidaArt2 .privado true true .chequeCruzadoOrdenConfederacionNacional = true ∧
    retencionYEntregaEmpleadorValidaArt2 .privado true true .efectivoUOtroMedio = false ∧
    leyVigenteDesdePromulgacionArt3 true ⟨9⟩ ⟨10⟩ = false ∧
    leyVigenteDesdePromulgacionArt3 true ⟨10⟩ ⟨10⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_FinanciamientoDeLasCentralesSindicales
