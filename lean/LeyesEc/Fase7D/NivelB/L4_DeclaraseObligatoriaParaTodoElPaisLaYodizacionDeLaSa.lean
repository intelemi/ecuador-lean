import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_DeclaraseObligatoriaParaTodoElPaisLaYodizacionDeLaSa

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la ley **Declárase Obligatoria para Todo el País la Yodización de la Sal para Consumo Humano**
(R.O. 57, 20-11-1968; 5/5 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 5 unidades oficiales (`art-1` a `art-5`).
- Modela la obligatoriedad nacional de yodización de sal para consumo humano (Art. 1),
  el plazo de transición de 1 año (`365` días) desde la publicación en el R.O., la exclusividad de expendio
  de sal yodada y la congelación/prohibición de alza de precios por aplicación de la Ley (Art. 2),
  el régimen sancionador y competencia de juzgamiento bajo el Código Sanitario (Art. 3),
  la prevalencia especial (Art. 4) y la vigencia desde el R.O. (Art. 5).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_DeclaraseObligatoriaParaTodoElPaisLaYodizacionDeLaSa

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (5/5 unidades)
-- ============================================================================

def slugNorma : String :=
  "declarase-obligatoria-para-todo-el-pais-la-yodizacion-de-la-sal-p"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 5
  , fechaVigenciaDesde := 19681120
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  ]

-- ============================================================================
-- 2. Tipos de dominio sanitario y sancionador
-- ============================================================================

inductive DestinoSal where
  | consumoHumano
  | usoIndustrialNoAlimentario
  deriving DecidableEq, Repr, BEq

inductive TipoProductorSal where
  | refineria
  | cooperativa
  | otroProductor
  deriving DecidableEq, Repr, BEq

inductive ResultadoCumplimientoSal where
  | permitidoPeriodoTransicion
  | conformeSalYodadaPrecioEstable
  | infraccionSinYodizacion
  | infraccionAlzaPrecio
  deriving DecidableEq, Repr, BEq

inductive RegimenAplicableYodizacion where
  | leyEspecialYodizacion
  | normaGeneralOpuesta
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Obligatoriedad nacional de yodización de la sal para consumo humano
def requiereYodizacionObligatoriaArt1 (destino : DestinoSal) : Bool :=
  destino == .consumoHumano

-- Art. 2: Plazo de 1 año (365 días) desde R.O.; expendio exclusivo de sal yodada y prohibición de subir precios
def plazoTransicionYodizacionDiasArt2 : Dias := ⟨365⟩

def evaluarExpendioSalArt2
    (_productor : TipoProductorSal) (destino : DestinoSal)
    (diasDesdePublicacionRO : Dias)
    (salEsYodada cumpleNormaTecnica : Bool)
    (precioExpendio precioAnterior : CentavosUSD) : ResultadoCumplimientoSal :=
  if destino != .consumoHumano then
    .conformeSalYodadaPrecioEstable
  else if precioExpendio.valor > precioAnterior.valor then
    .infraccionAlzaPrecio
  else if diasDesdePublicacionRO.valor < plazoTransicionYodizacionDiasArt2.valor then
    .permitidoPeriodoTransicion
  else if salEsYodada && cumpleNormaTecnica then
    .conformeSalYodadaPrecioEstable
  else
    .infraccionSinYodizacion

-- Art. 3: Sanciones según Código Sanitario y juzgamiento por autoridades sanitarias
def procedeSancionSanitariaArt3 (res : ResultadoCumplimientoSal) (autoridadCodigoSanitario : Bool) : Bool :=
  autoridadCodigoSanitario &&
  (match res with
   | .infraccionSinYodizacion => true
   | .infraccionAlzaPrecio => true
   | _ => false)

-- Art. 4: Prevalencia como ley especial sobre otras que se le opongan
def normaPrevalenteArt4 (_existeOposicion : Bool) : RegimenAplicableYodizacion :=
  .leyEspecialYodizacion

def prevaleceSobreNormaOpuestaArt4 (esNormaOpuesta : Bool) : Bool :=
  esNormaOpuesta

-- Art. 5: Vigencia a partir de su publicación en el Registro Oficial
def leyVigenteDesdeROArt5 (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRO.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 5/5
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Declaración obligatoria en todo el país de la yodización de la sal para consumo humano."
    , funcionesAsociadas := ["requiereYodizacionObligatoriaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año desde el R.O. para oferta exclusiva de sal yodada por refinerías, cooperativas y productores, sin aumentar precios."
    , funcionesAsociadas := ["plazoTransicionYodizacionDiasArt2", "evaluarExpendioSalArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Sanción de infracciones conforme al Código Sanitario y juzgamiento por sus autoridades sanitarias."
    , funcionesAsociadas := ["procedeSancionSanitariaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Prevalencia de la Ley por su carácter de especial sobre otras disposiciones que se le opongan."
    , funcionesAsociadas := ["normaPrevalenteArt4", "prevaleceSobreNormaOpuestaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeROArt5"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_alza_precio_siempre_sancionable_consumo_humano :
    ∀ (p : TipoProductorSal) (d : Dias) (yod tec : Bool) (pNew pOld : CentavosUSD),
      pOld.valor < pNew.valor →
      evaluarExpendioSalArt2 p .consumoHumano d yod tec pNew pOld = .infraccionAlzaPrecio := by
  intro p d yod tec pNew pOld h
  unfold evaluarExpendioSalArt2
  have hc : (DestinoSal.consumoHumano != DestinoSal.consumoHumano) = false := rfl
  simp [hc, h]

theorem thm_tras_un_anio_sin_yodo_es_infraccion :
    ∀ (p : TipoProductorSal) (d : Dias) (tec : Bool) (pNew pOld : CentavosUSD),
      365 ≤ d.valor →
      pNew.valor ≤ pOld.valor →
      evaluarExpendioSalArt2 p .consumoHumano d false tec pNew pOld = .infraccionSinYodizacion := by
  intro p d tec pNew pOld hd hp
  unfold evaluarExpendioSalArt2 plazoTransicionYodizacionDiasArt2
  have hc : (DestinoSal.consumoHumano != DestinoSal.consumoHumano) = false := rfl
  have hnotp : ¬(pNew.valor > pOld.valor) := Nat.not_lt.mpr hp
  have hnotd : ¬(d.valor < 365) := Nat.not_lt.mpr hd
  simp [hc, hnotp, hnotd]

theorem thm_prevalencia_especial_art4 :
    ∀ (op : Bool), normaPrevalenteArt4 op = .leyEspecialYodizacion := by
  intro op
  cases op <;> rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    requiereYodizacionObligatoriaArt1 .consumoHumano = true ∧
    requiereYodizacionObligatoriaArt1 .usoIndustrialNoAlimentario = false ∧
    evaluarExpendioSalArt2 .refineria .consumoHumano ⟨364⟩ false false ⟨50⟩ ⟨50⟩ = .permitidoPeriodoTransicion ∧
    evaluarExpendioSalArt2 .cooperativa .consumoHumano ⟨365⟩ false false ⟨50⟩ ⟨50⟩ = .infraccionSinYodizacion ∧
    evaluarExpendioSalArt2 .otroProductor .consumoHumano ⟨366⟩ false false ⟨50⟩ ⟨50⟩ = .infraccionSinYodizacion ∧
    evaluarExpendioSalArt2 .refineria .consumoHumano ⟨365⟩ true true ⟨50⟩ ⟨50⟩ = .conformeSalYodadaPrecioEstable ∧
    evaluarExpendioSalArt2 .refineria .consumoHumano ⟨365⟩ true true ⟨51⟩ ⟨50⟩ = .infraccionAlzaPrecio ∧
    procedeSancionSanitariaArt3 .infraccionSinYodizacion true = true ∧
    procedeSancionSanitariaArt3 .conformeSalYodadaPrecioEstable true = false ∧
    prevaleceSobreNormaOpuestaArt4 true = true ∧
    leyVigenteDesdeROArt5 true ⟨9⟩ ⟨10⟩ = false ∧
    leyVigenteDesdeROArt5 true ⟨10⟩ ⟨10⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_DeclaraseObligatoriaParaTodoElPaisLaYodizacionDeLaSa
