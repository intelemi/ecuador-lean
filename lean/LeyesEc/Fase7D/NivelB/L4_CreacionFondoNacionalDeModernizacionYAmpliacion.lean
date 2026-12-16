import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionFondoNacionalDeModernizacionYAmpliacion

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Fondo Nacional de Modernización y Ampliación de los Ferrocarriles Ecuatorianos**
(R.O. 231, 12 de julio de 1989; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionFondoNacionalDeModernizacionYAmpliacion

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-fondo-nacional-de-modernizacion-y-ampliacion"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19890712
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ActoPresupuestarioArt2 where
  | presupuestoEspecialInicial
  | reformaOTraspasoEjecucion
  deriving DecidableEq, Repr, BEq

inductive DestinoInversionArt5 where
  | ejecucionObrasFerroviarias
  | adquisicionBienesMaterialesRepuestos
  | gastoCorrienteAjeno
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

-- Art. 1: 50 % (5000 bps) del rendimiento de Ley No. 004 (R.O. 83, 09-12-1988)
def porcentajeFinanciamientoFondoArt1 : PuntosBase := ⟨5000⟩

def montoFinanciamientoFondoArt1 (rendimientoLey004Centavos : CentavosUSD) : Nat :=
  aplicarPuntosBase rendimientoLey004Centavos.valor porcentajeFinanciamientoFondoArt1

-- Art. 2: administración y aprobación de Presupuesto Especial / reformas
def actoPresupuestarioValidoArt2
    (acto : ActoPresupuestarioArt2)
    (propuestoPorConsejo : Bool)
    (aprobadoPorPresidente : Bool)
    (aprobadoPorConsejo : Bool)
    (pedidoGerenteGeneral : Bool) : Bool :=
  match acto with
  | .presupuestoEspecialInicial => propuestoPorConsejo && aprobadoPorPresidente
  | .reformaOTraspasoEjecucion => pedidoGerenteGeneral && aprobadoPorConsejo

-- Art. 3: aprobación previa del CONADE
def ejecucionProyectoHabilitadaArt3 (conCargoAlFondo : Bool) (aprobadoPrevioCONADE : Bool) : Bool :=
  if conCargoAlFondo then aprobadoPrevioCONADE else true

-- Art. 4: depósito del 50 % (5000 bps) en Cuenta Especial del Banco Central del Ecuador
def porcentajeDepositoRecaudacionesArt4 : PuntosBase := ⟨5000⟩

def depositoCuentaEspecialValidoArt4
    (esJefaturaProvincial : Bool)
    (enCuentaEspecialBCE : Bool)
    (rendimientoArt8Centavos depositadoCentavos : CentavosUSD) : Bool :=
  esJefaturaProvincial &&
  enCuentaEspecialBCE &&
  decide (depositadoCentavos.valor == aplicarPuntosBase rendimientoArt8Centavos.valor porcentajeDepositoRecaudacionesArt4)

-- Art. 5: inversión exclusiva e independencia del Presupuesto General del Estado
def inversionYAdministracionValidaArt5
    (destino : DestinoInversionArt5) (independienteDelPGE : Bool) : Bool :=
  independienteDelPGE &&
  match destino with
  | .ejecucionObrasFerroviarias | .adquisicionBienesMaterialesRepuestos => true
  | .gastoCorrienteAjeno => false

-- Art. 6: reglamento en 90 días y vigencia desde publicación R.O. (12-07-1989)
def plazoReglamentoDiasArt6 : Dias := ⟨90⟩
def fechaVigenciaROArt6 : Nat := 19890712

def reglamentoEnPlazoYVigenteArt6
    (esPresidente : Bool) (diasDesdeVigencia : Dias) (fechaConsulta : Nat) : Bool :=
  esPresidente &&
  decide (diasDesdeVigencia.valor ≤ plazoReglamentoDiasArt6.valor) &&
  decide (fechaVigenciaROArt6 ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el Fondo Nacional de Modernización y Ampliación de los Ferrocarriles Ecuatorianos financiado con el 50 % del rendimiento de la Ley No. 004."
    , funcionesAsociadas := ["porcentajeFinanciamientoFondoArt1", "montoFinanciamientoFondoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Asigna la administración al Consejo Nacional de Ferrocarriles con Presupuesto Especial aprobado por el Presidente y reformas aprobadas por el Consejo a pedido del Gerente General."
    , funcionesAsociadas := ["actoPresupuestarioValidoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Exige aprobación previa del CONADE para los proyectos y programas que se ejecuten con cargo al Fondo."
    , funcionesAsociadas := ["ejecucionProyectoHabilitadaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Dispone que las Jefaturas Provinciales de Recaudaciones depositen el 50 % del rendimiento del Art. 8 de la Ley No. 004 en la Cuenta Especial del BCE."
    , funcionesAsociadas := ["porcentajeDepositoRecaudacionesArt4", "depositoCuentaEspecialValidoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Restringe la inversión de recursos a obras, bienes, materiales y repuestos ferroviarios, administrados independientemente del Presupuesto General del Estado."
    , funcionesAsociadas := ["inversionYAdministracionValidaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Fija plazo de 90 días al Presidente para expedir el Reglamento y vigencia desde la publicación en el Registro Oficial (12-07-1989)."
    , funcionesAsociadas := ["plazoReglamentoDiasArt6", "fechaVigenciaROArt6", "reglamentoEnPlazoYVigenteArt6"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_proyectos_con_cargo_fondo_requieren_conade_art3 :
    ejecucionProyectoHabilitadaArt3 true false = false := by
  rfl

theorem thm_gasto_ajeno_siempre_prohibido_art5 :
    ∀ (indep : Bool), inversionYAdministracionValidaArt5 .gastoCorrienteAjeno indep = false := by
  intro indep
  cases indep <;> rfl

theorem thm_plazo_reglamento_y_vigencia_art6 :
    ∀ (d : Dias) (f : Nat),
      (d.valor > 90 ∨ f < fechaVigenciaROArt6) →
      reglamentoEnPlazoYVigenteArt6 true d f = false := by
  intro d f h
  unfold reglamentoEnPlazoYVigenteArt6 plazoReglamentoDiasArt6
  rcases h with hd | hf
  · simp [Nat.not_le_of_gt hd]
  · simp [Nat.not_le_of_gt hf]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 1 frontera 50 % exacto (5000 bps sobre 20000 = 10000)
    montoFinanciamientoFondoArt1 ⟨20000⟩ = 10000 ∧
    montoFinanciamientoFondoArt1 ⟨20000⟩ ≠ 9998 ∧
    montoFinanciamientoFondoArt1 ⟨20000⟩ ≠ 10002 ∧
    -- Art. 2 y Art. 3
    actoPresupuestarioValidoArt2 .presupuestoEspecialInicial true true false false = true ∧
    actoPresupuestarioValidoArt2 .reformaOTraspasoEjecucion false false true true = true ∧
    ejecucionProyectoHabilitadaArt3 true true = true ∧
    -- Art. 4 depósito 50 % exacto en BCE
    depositoCuentaEspecialValidoArt4 true true ⟨20000⟩ ⟨10000⟩ = true ∧
    depositoCuentaEspecialValidoArt4 true true ⟨20000⟩ ⟨9999⟩ = false ∧
    depositoCuentaEspecialValidoArt4 true true ⟨20000⟩ ⟨10001⟩ = false ∧
    -- Art. 5
    inversionYAdministracionValidaArt5 .ejecucionObrasFerroviarias true = true ∧
    -- Art. 6 fronteras exactas: 89/90/91 días y fecha 19890711/19890712/19890713
    reglamentoEnPlazoYVigenteArt6 true ⟨89⟩ 19890712 = true ∧
    reglamentoEnPlazoYVigenteArt6 true ⟨90⟩ 19890712 = true ∧
    reglamentoEnPlazoYVigenteArt6 true ⟨91⟩ 19890712 = false ∧
    reglamentoEnPlazoYVigenteArt6 true ⟨90⟩ 19890711 = false ∧
    reglamentoEnPlazoYVigenteArt6 true ⟨90⟩ 19890713 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionFondoNacionalDeModernizacionYAmpliacion
