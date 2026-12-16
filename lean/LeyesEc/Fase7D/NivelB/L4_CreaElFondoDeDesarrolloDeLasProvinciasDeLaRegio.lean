import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreaElFondoDeDesarrolloDeLasProvinciasDeLaRegio

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley que crea el Fondo de Desarrollo de las Provincias de la Región Amazónica**
(R.O. 676, 3 de mayo de 1991; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 1 fija el tributo de beneficio fiscal en `2.5 %` (`250` bps) para empresas nacionales y `4.5 %` (`450` bps)
    para empresas extranjeras o sus filiales sobre la facturación a Petroecuador o sus filiales por servicios
    prestados en cada provincia amazónica.
  - Art. 3, Art. 3-a y Art. 4 constan en el corpus oficial con `estado = "derogado"` y texto `"(Derogado)"`,
    por lo que se clasifican como `.no_operativa` sin funciones asociadas.
  - Art. 5 fija el carácter especial de la Ley y su vigencia expresa desde el `1 de enero de 1992`.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreaElFondoDeDesarrolloDeLasProvinciasDeLaRegio

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-que-crea-el-fondo-de-desarrollo-de-las-provincias-de-la-regio"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19910503
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-3-a"
  , "art-4"
  , "art-5"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoEmpresaPrestadoraArt1 where
  | nacional
  | extranjeraOFilial
  deriving DecidableEq, Repr, BEq

inductive DestinoDepositoArt2 where
  | cuentaUnicaTesoroNacional
  | otraCuenta
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

-- Art. 1: 2.5 % (250 bps) nacionales, 4.5 % (450 bps) extranjeras o filiales
def tasaEmpresaNacionalBpsArt1 : PuntosBase := ⟨250⟩
def tasaEmpresaExtranjeraBpsArt1 : PuntosBase := ⟨450⟩

def calcularTributoFacturacionArt1
    (empresa : TipoEmpresaPrestadoraArt1)
    (aPetroecuadorOFiliales enProvinciaAmazonica : Bool)
    (facturacionCentavos : CentavosUSD) : Nat :=
  if !(aPetroecuadorOFiliales && enProvinciaAmazonica) then 0
  else
    let bps := match empresa with
      | .nacional => tasaEmpresaNacionalBpsArt1
      | .extranjeraOFilial => tasaEmpresaExtranjeraBpsArt1
    aplicarPuntosBase facturacionCentavos.valor bps

-- Art. 2: depósito mensual en la Cuenta Única del Tesoro Nacional
def depositoRecaudadoValidoArt2 (esMensual : Bool) (destino : DestinoDepositoArt2) : Bool :=
  esMensual && destino == .cuentaUnicaTesoroNacional

-- Art. 5: carácter especial y vigencia desde el 1 de enero de 1992
def fechaInicioVigenciaArt5 : Nat := 19920101

def leyEspecialVigenteEnFechaArt5 (fechaConsulta : Nat) (reconoceCaracterEspecial : Bool) : Bool :=
  decide (fechaInicioVigenciaArt5 ≤ fechaConsulta) && reconoceCaracterEspecial

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Establece el tributo de 2.5 % a empresas nacionales y 4.5 % a empresas extranjeras o filiales sobre la facturación a Petroecuador o sus filiales en provincias amazónicas."
    , funcionesAsociadas := ["tasaEmpresaNacionalBpsArt1", "tasaEmpresaExtranjeraBpsArt1", "calcularTributoFacturacionArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Dispone el depósito mensual de los valores recaudados en la Cuenta Única del Tesoro Nacional."
    , funcionesAsociadas := ["depositoRecaudadoValidoArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Disposición derogada expresamente en el corpus consolidado oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3-a"
    , categoria := .no_operativa
    , resumen := "Disposición derogada expresamente en el corpus consolidado oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .no_operativa
    , resumen := "Disposición derogada expresamente en el corpus consolidado oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Declara el carácter especial de la Ley y fija su entrada en vigencia desde el 1 de enero de 1992."
    , funcionesAsociadas := ["fechaInicioVigenciaArt5", "leyEspecialVigenteEnFechaArt5"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_servicios_fuera_amazonia_o_petroecuador_exentos_art1 :
    ∀ (e : TipoEmpresaPrestadoraArt1) (f : CentavosUSD),
      calcularTributoFacturacionArt1 e false true f = 0 ∧
      calcularTributoFacturacionArt1 e true false f = 0 := by
  intro e f
  exact ⟨rfl, rfl⟩

theorem thm_tasa_extranjera_no_menor_nacional_art1 :
    ∀ (f : CentavosUSD),
      calcularTributoFacturacionArt1 .nacional true true f ≤
      calcularTributoFacturacionArt1 .extranjeraOFilial true true f := by
  intro f
  unfold calcularTributoFacturacionArt1 aplicarPuntosBase tasaEmpresaNacionalBpsArt1 tasaEmpresaExtranjeraBpsArt1
  simp only [Bool.and_self, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left f.valor (by decide : 250 ≤ 450))

theorem thm_vigencia_desde_enero_1992_art5 :
    ∀ (f : Nat), f < fechaInicioVigenciaArt5 → leyEspecialVigenteEnFechaArt5 f true = false := by
  intro f hf
  unfold leyEspecialVigenteEnFechaArt5
  simp [Nat.not_le_of_gt hf]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 1 fronteras exactas: 2.5 % (250 bps) y 4.5 % (450 bps) sobre 10000 = 250 y 450
    calcularTributoFacturacionArt1 .nacional true true ⟨10000⟩ = 250 ∧
    calcularTributoFacturacionArt1 .nacional true true ⟨10000⟩ ≠ 249 ∧
    calcularTributoFacturacionArt1 .nacional true true ⟨10000⟩ ≠ 251 ∧
    calcularTributoFacturacionArt1 .extranjeraOFilial true true ⟨10000⟩ = 450 ∧
    calcularTributoFacturacionArt1 .extranjeraOFilial true true ⟨10000⟩ ≠ 449 ∧
    calcularTributoFacturacionArt1 .extranjeraOFilial true true ⟨10000⟩ ≠ 451 ∧
    -- Art. 2
    depositoRecaudadoValidoArt2 true .cuentaUnicaTesoroNacional = true ∧
    depositoRecaudadoValidoArt2 true .otraCuenta = false ∧
    -- Art. 5 fronteras exactas: 19920100 (x-1) / 19920101 (x) / 19920102 (x+1) y 19911231
    leyEspecialVigenteEnFechaArt5 19911231 true = false ∧
    leyEspecialVigenteEnFechaArt5 19920100 true = false ∧
    leyEspecialVigenteEnFechaArt5 19920101 true = true ∧
    leyEspecialVigenteEnFechaArt5 19920102 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreaElFondoDeDesarrolloDeLasProvinciasDeLaRegio
