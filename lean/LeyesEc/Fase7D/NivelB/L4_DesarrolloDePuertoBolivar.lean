import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_DesarrolloDePuertoBolivar

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Desarrollo de Puerto Bolívar**
(R.O. 419, 18 de diciembre de 2006; 7/7 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_DesarrolloDePuertoBolivar

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-desarrollo-de-puerto-bolivar"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 20061218
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

structure DistribucionElOroArt2 where
  bpsObrasServiciosPublicos : Nat
  bpsMipymes : Nat
  bpsActividadesSostenibles : Nat
  bpsTurismo : Nat
  deriving DecidableEq, Repr, BEq

structure DistribucionMachalaArt2 where
  bpsObrasServiciosPublicos : Nat
  bpsTurismoDentroObras : Nat
  bpsSeguridadIntegralYPescadores : Nat
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Transferencia 70 % ingresos totales APPB (50 % GAD Machala, 50 % GAD Provincial El Oro), cuatrimestral (4 meses)
def bpsTransferenciaTotalAPPBArt1 : PuntosBase := ⟨7000⟩
def bpsRepartoMitadArt1 : PuntosBase := ⟨5000⟩
def periodicidadLiquidacionMesesArt1 : Meses := ⟨4⟩

def montoTransferenciaTotalArt1 (ingresosTotales : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase ingresosTotales.valor bpsTransferenciaTotalAPPBArt1⟩

def montoTransferenciaBeneficiarioArt1 (ingresosTotales : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase (montoTransferenciaTotalArt1 ingresosTotales).valor bpsRepartoMitadArt1⟩

def liquidacionCuatrimestralEnPlazoArt1 (meses : Meses) : Bool :=
  decide (meses.valor == periodicidadLiquidacionMesesArt1.valor)

-- Art. 2: Destino estricto de recursos (El Oro 70/10/10/10; Machala 90 con >=10% turismo + 10 seguridad; 0 gasto corriente)
def bpsElOroObrasArt2 : Nat := 7000
def bpsElOroMipymesArt2 : Nat := 1000
def bpsElOroSostenibleArt2 : Nat := 1000
def bpsElOroTurismoArt2 : Nat := 1000
def bpsMachalaObrasArt2 : Nat := 9000
def bpsMachalaTurismoMinSobreObrasArt2 : Nat := 1000
def bpsMachalaSeguridadArt2 : Nat := 1000

def distribucionElOroValidaArt2 (d : DistribucionElOroArt2) : Bool :=
  decide (
    d.bpsObrasServiciosPublicos == bpsElOroObrasArt2 &&
    d.bpsMipymes == bpsElOroMipymesArt2 &&
    d.bpsActividadesSostenibles == bpsElOroSostenibleArt2 &&
    d.bpsTurismo == bpsElOroTurismoArt2
  )

def turismoSuficienteSobreObrasArt2 (bpsTurismoDentroObras bpsObrasServiciosPublicos : Nat) : Bool :=
  decide (bpsTurismoDentroObras * 10000 ≥ bpsObrasServiciosPublicos * bpsMachalaTurismoMinSobreObrasArt2)

def distribucionMachalaValidaArt2 (d : DistribucionMachalaArt2) : Bool :=
  decide (
    d.bpsObrasServiciosPublicos == bpsMachalaObrasArt2 &&
    d.bpsSeguridadIntegralYPescadores == bpsMachalaSeguridadArt2
  ) && turismoSuficienteSobreObrasArt2 d.bpsTurismoDentroObras d.bpsObrasServiciosPublicos

def usoRecursosPermitidoArt2 (esGastoCorriente exclusivoParroquiaPuertoBolivar : Bool) : Bool :=
  !esGastoCorriente && exclusivoParroquiaPuertoBolivar

-- Art. 3: Control mediante auditorías de la Contraloría General del Estado
def sujetoControlContraloriaArt3 (usaRecursosLey : Bool) : Bool :=
  usaRecursosLey

-- Art. 4: Reglamento presidencial sin perjuicio de aplicación inmediata de la Ley
def leyAplicableInmediatamenteArt4 (_reglamentoExpedido : Bool) : Bool :=
  true

-- Art. 5: Incumplimiento en destino = causal de remoción (Art. 333 lit. d COOTAD)
def incurreEnCausalRemocionArt5 (incumplioDestinoRecursos : Bool) : Bool :=
  incumplioDestinoRecursos

-- Disposición Transitoria Única: inclusión en presupuestos del año 2007
def anioPresupuestoTransitorioDTU : Nat := 2007

def inclusionPresupuestariaObligatoriaDTU (anio : Nat) : Bool :=
  decide (anio ≥ anioPresupuestoTransitorioDTU)

-- Disposición Final Única: vigencia desde publicación en R.O. (2006-12-18)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨2006, 12, 18⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Transferencia directa y cuatrimestral del 70 % de ingresos totales de la Autoridad Portuaria de Puerto Bolívar (50 % GAD Machala y 50 % GAD Provincial El Oro)."
    , funcionesAsociadas := ["bpsTransferenciaTotalAPPBArt1", "bpsRepartoMitadArt1", "periodicidadLiquidacionMesesArt1", "montoTransferenciaTotalArt1", "montoTransferenciaBeneficiarioArt1", "liquidacionCuatrimestralEnPlazoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Reglas porcentuales de inversión para El Oro (70/10/10/10) y Machala (90 % obras con >= 10 % turismo, 10 % seguridad integral y pescadores), prohibiendo gasto corriente y desvío fuera de Puerto Bolívar."
    , funcionesAsociadas := ["distribucionElOroValidaArt2", "turismoSuficienteSobreObrasArt2", "distribucionMachalaValidaArt2", "usoRecursosPermitidoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Control y auditoría del uso de los recursos por la Contraloría General del Estado."
    , funcionesAsociadas := ["sujetoControlContraloriaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Facultad reglamentaria del Presidente de la República sin perjuicio de la aplicación inmediata de la Ley."
    , funcionesAsociadas := ["leyAplicableInmediatamenteArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Causal de remoción de la máxima autoridad seccional (Art. 333 lit. d COOTAD) por incumplimiento en el destino de los recursos."
    , funcionesAsociadas := ["incurreEnCausalRemocionArt5"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Obligación de Machala y El Oro de incluir en sus presupuestos del año 2007 los recursos asignados en el Art. 1."
    , funcionesAsociadas := ["anioPresupuestoTransitorioDTU", "inclusionPresupuestariaObligatoriaDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (18 de diciembre de 2006)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_gasto_corriente_siempre_prohibido_art2 :
    ∀ (excl : Bool),
      usoRecursosPermitidoArt2 true excl = false := by
  intro excl
  rfl

theorem thm_aplicacion_inmediata_independiente_reglamento_art4 :
    ∀ (reg : Bool),
      leyAplicableInmediatamenteArt4 reg = true := by
  intro reg
  rfl

theorem thm_transferencia_beneficiario_acotada_art1 :
    ∀ (ing : CentavosUSD),
      (montoTransferenciaBeneficiarioArt1 ing).valor ≤ (montoTransferenciaTotalArt1 ing).valor := by
  intro ing
  unfold montoTransferenciaBeneficiarioArt1 bpsRepartoMitadArt1 aplicarPuntosBase
  dsimp
  exact Nat.div_le_of_le_mul (by omega)

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 1 (70 %, 50 %, 4 meses)
    montoTransferenciaTotalArt1 ⟨1000000⟩ = ⟨700000⟩ ∧
    montoTransferenciaTotalArt1 ⟨1000000⟩ ≠ ⟨699900⟩ ∧
    montoTransferenciaTotalArt1 ⟨1000000⟩ ≠ ⟨700100⟩ ∧
    montoTransferenciaBeneficiarioArt1 ⟨1000000⟩ = ⟨350000⟩ ∧
    montoTransferenciaBeneficiarioArt1 ⟨1000000⟩ ≠ ⟨349930⟩ ∧
    montoTransferenciaBeneficiarioArt1 ⟨1000000⟩ ≠ ⟨350070⟩ ∧
    liquidacionCuatrimestralEnPlazoArt1 ⟨3⟩ = false ∧
    liquidacionCuatrimestralEnPlazoArt1 ⟨4⟩ = true ∧
    liquidacionCuatrimestralEnPlazoArt1 ⟨5⟩ = false ∧
    -- Art. 2 (El Oro 7000/1000/1000/1000, Machala 9000/900/1000, turismo >= 10 %)
    turismoSuficienteSobreObrasArt2 999 10000 = false ∧
    turismoSuficienteSobreObrasArt2 1000 10000 = true ∧
    turismoSuficienteSobreObrasArt2 1001 10000 = true ∧
    distribucionElOroValidaArt2 ⟨7000, 1000, 1000, 1000⟩ = true ∧
    distribucionElOroValidaArt2 ⟨6999, 1000, 1000, 1000⟩ = false ∧
    distribucionElOroValidaArt2 ⟨7001, 1000, 1000, 1000⟩ = false ∧
    distribucionElOroValidaArt2 ⟨7000, 999, 1000, 1000⟩ = false ∧
    distribucionElOroValidaArt2 ⟨7000, 1001, 1000, 1000⟩ = false ∧
    distribucionElOroValidaArt2 ⟨7000, 1000, 999, 1000⟩ = false ∧
    distribucionElOroValidaArt2 ⟨7000, 1000, 1001, 1000⟩ = false ∧
    distribucionElOroValidaArt2 ⟨7000, 1000, 1000, 999⟩ = false ∧
    distribucionElOroValidaArt2 ⟨7000, 1000, 1000, 1001⟩ = false ∧
    distribucionMachalaValidaArt2 ⟨9000, 900, 1000⟩ = true ∧
    distribucionMachalaValidaArt2 ⟨8999, 900, 1000⟩ = false ∧
    distribucionMachalaValidaArt2 ⟨9001, 900, 1000⟩ = false ∧
    distribucionMachalaValidaArt2 ⟨9000, 899, 1000⟩ = false ∧
    distribucionMachalaValidaArt2 ⟨9000, 900, 999⟩ = false ∧
    distribucionMachalaValidaArt2 ⟨9000, 900, 1001⟩ = false ∧
    usoRecursosPermitidoArt2 false true = true ∧
    -- Art. 3, 4, 5
    sujetoControlContraloriaArt3 true = true ∧
    leyAplicableInmediatamenteArt4 false = true ∧
    incurreEnCausalRemocionArt5 true = true ∧
    -- DTU (2006/2007/2008) y DFU
    inclusionPresupuestariaObligatoriaDTU 2006 = false ∧
    inclusionPresupuestariaObligatoriaDTU 2007 = true ∧
    inclusionPresupuestariaObligatoriaDTU 2008 = true ∧
    leyVigenteEnFechaDFU ⟨2006, 12, 17⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2006, 12, 18⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_DesarrolloDePuertoBolivar
