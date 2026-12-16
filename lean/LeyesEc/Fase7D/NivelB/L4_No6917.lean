import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_No6917

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley del Impuesto Adicional del Uno por Mil sobre los Predios Urbanos para el Fondo Nacional de Medicina Rural y para Construcción y Equipamiento de Hospitales (Ley No. 69-17)**
(R.O. 172, 06-05-1969; 4/4 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 4 unidades oficiales (`art-1` a `art-4`).
- Modela el impuesto adicional del 1 por mil (`10` bps) sobre predios urbanos cuyo avalúo catastral sea de `200.000` sucres
  en adelante y su distribución del `75 %` (`7500` bps) a medicina rural y `25 %` (`2500` bps) a construcción y equipamiento
  de hospitales con presupuestos aprobados por CONADE (Art. 1), la entrega trimestral por tesoreros municipales al BCE
  dentro de los `10` primeros días del trimestre subsiguiente bajo manejo del MSP (Art. 2),
  la cobertura nacional obligatoria del Plan de Medicina Rural en todas las provincias y áreas marginadas (Art. 3),
  y la vigencia desde la promulgación en el R.O. (Art. 4).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_No6917

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (4/4 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-no-69-17"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 4
  , fechaVigenciaDesde := 19690506
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  ]

-- ============================================================================
-- 2. Tipos de dominio tributario y sanitario rural
-- ============================================================================

inductive TipoInmueblePredial where
  | predioUrbanoEdificioOTerreno
  | predioRural
  deriving DecidableEq, Repr, BEq

structure DistribucionFondoMedicinaRural where
  paraMedicinaRural : Nat
  paraHospitales : Nat
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: 1 por mil (10 bps) desde 200.000 sucres; distribución 75 % medicina rural / 25 % hospitales
def avaluoMinimoGravadoSucresArt1 : Nat := 200000
def tasaUnoPorMilBpsArt1 : PuntosBase := ⟨10⟩
def porcentajeMedicinaRuralBpsArt1 : PuntosBase := ⟨7500⟩
def porcentajeHospitalesBpsArt1 : PuntosBase := ⟨2500⟩

def calcularImpuestoUnoPorMilArt1
    (tipo : TipoInmueblePredial) (avaluoCatastralSucres : Nat) : Nat :=
  match tipo with
  | .predioRural => 0
  | .predioUrbanoEdificioOTerreno =>
    if avaluoCatastralSucres ≥ avaluoMinimoGravadoSucresArt1 then
      aplicarPuntosBase avaluoCatastralSucres tasaUnoPorMilBpsArt1
    else
      0

def distribuirRecaudacionArt1
    (recaudacionTotal : Nat) (aprobadoPorCONADE : Bool) : DistribucionFondoMedicinaRural :=
  if !aprobadoPorCONADE then
    ⟨0, 0⟩
  else
    ⟨ aplicarPuntosBase recaudacionTotal porcentajeMedicinaRuralBpsArt1
    , aplicarPuntosBase recaudacionTotal porcentajeHospitalesBpsArt1 ⟩

-- Art. 2: Entrega trimestral por tesoreros municipales al BCE dentro de 10 primeros días del trimestre subsiguiente
def diasLimiteEntregaTrimestralArt2 : Dias := ⟨10⟩

def entregaTrimestralValidaArt2
    (entregadoPorTesoreroMunicipal acreditadoEnCuentaBCE manejadoPorMSP : Bool)
    (diaTrimestreSubsiguiente : Dias) : Bool :=
  entregadoPorTesoreroMunicipal &&
  acreditadoEnCuentaBCE &&
  manejadoPorMSP &&
  decide (1 ≤ diaTrimestreSubsiguiente.valor && diaTrimestreSubsiguiente.valor ≤ diasLimiteEntregaTrimestralArt2.valor)

-- Art. 3: Plan de Medicina Rural de ejecución nacional, áreas marginadas y todas las provincias
def planMedicinaRuralValidoArt3
    (incluyeAreasMarginadas abarcaTodasLasProvincias : Bool) : Bool :=
  incluyeAreasMarginadas && abarcaTodasLasProvincias

-- Art. 4: Vigencia desde promulgación en el Registro Oficial
def leyVigenteDesdeROArt4 (promulgadaEnRO : Bool) (fechaActual fechaPromulgacionRO : Dias) : Bool :=
  promulgadaEnRO && decide (fechaPromulgacionRO.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 4/4
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Impuesto adicional del 1‰ sobre inmuebles urbanos de avalúo ≥ 200.000 sucres, distribuido 75 % a medicina rural y 25 % a hospitales con aprobación CONADE."
    , funcionesAsociadas := ["avaluoMinimoGravadoSucresArt1", "tasaUnoPorMilBpsArt1", "porcentajeMedicinaRuralBpsArt1", "porcentajeHospitalesBpsArt1", "calcularImpuestoUnoPorMilArt1", "distribuirRecaudacionArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Entrega trimestral por tesoreros municipales al BCE dentro de los 10 primeros días del trimestre subsiguiente en cuenta manejada por el MSP."
    , funcionesAsociadas := ["diasLimiteEntregaTrimestralArt2", "entregaTrimestralValidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Plan de Medicina Rural de ejecución nacional que incluya áreas marginadas y abarque todas las provincias de la República."
    , funcionesAsociadas := ["planMedicinaRuralValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde la fecha de promulgación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeROArt4"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_predio_urbano_bajo_200000_exento_art1 :
    ∀ (av : Nat),
      av < 200000 →
      calcularImpuestoUnoPorMilArt1 .predioUrbanoEdificioOTerreno av = 0 := by
  intro av hav
  unfold calcularImpuestoUnoPorMilArt1 avaluoMinimoGravadoSucresArt1
  have hn : ¬(av ≥ 200000) := Nat.not_le.mpr hav
  simp [hn]

theorem thm_distribucion_75_25_no_excede_total_art1 :
    ∀ (rec : Nat),
      (distribuirRecaudacionArt1 rec true).paraMedicinaRural +
      (distribuirRecaudacionArt1 rec true).paraHospitales ≤ rec := by
  intro rec
  unfold distribuirRecaudacionArt1 aplicarPuntosBase porcentajeMedicinaRuralBpsArt1 porcentajeHospitalesBpsArt1
  dsimp
  omega

theorem thm_entrega_tras_dia_10_extemporanea_art2 :
    ∀ (d : Dias),
      10 < d.valor →
      entregaTrimestralValidaArt2 true true true d = false := by
  intro d hd
  unfold entregaTrimestralValidaArt2 diasLimiteEntregaTrimestralArt2
  have hn : ¬(d.valor ≤ 10) := Nat.not_le.mpr hd
  simp [hn]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Frontera avalúo 199999 / 200000 / 200001 y tasa 1‰ (200000 -> 200)
    calcularImpuestoUnoPorMilArt1 .predioUrbanoEdificioOTerreno 199999 = 0 ∧
    calcularImpuestoUnoPorMilArt1 .predioUrbanoEdificioOTerreno 200000 = 200 ∧
    calcularImpuestoUnoPorMilArt1 .predioUrbanoEdificioOTerreno 201000 = 201 ∧
    calcularImpuestoUnoPorMilArt1 .predioRural 500000 = 0 ∧
    -- Distribución 75% / 25%
    distribuirRecaudacionArt1 10000 true = ⟨7500, 2500⟩ ∧
    distribuirRecaudacionArt1 10000 false = ⟨0, 0⟩ ∧
    -- Frontera días 0/1/9/10/11
    entregaTrimestralValidaArt2 true true true ⟨0⟩ = false ∧
    entregaTrimestralValidaArt2 true true true ⟨1⟩ = true ∧
    entregaTrimestralValidaArt2 true true true ⟨9⟩ = true ∧
    entregaTrimestralValidaArt2 true true true ⟨10⟩ = true ∧
    entregaTrimestralValidaArt2 true true true ⟨11⟩ = false ∧
    -- Art. 3 y 4
    planMedicinaRuralValidoArt3 true true = true ∧
    planMedicinaRuralValidoArt3 true false = false ∧
    leyVigenteDesdeROArt4 true ⟨9⟩ ⟨10⟩ = false ∧
    leyVigenteDesdeROArt4 true ⟨10⟩ ⟨10⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_No6917
