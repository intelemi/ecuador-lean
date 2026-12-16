import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonPallatanga

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Pallatanga**
(R.O. 434, 13 de mayo de 1986; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-pallatanga`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonPallatanga

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-pallatanga"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19860513
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaArt1 where
  | chimborazo
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive AutoridadTransitoriaDT2 where
  | cantonColtaYProvinciaChimborazo
  | autoridadesPropiasPallatanga
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def asignacionUnicaSucresArt4 : Nat := 30000000
def plazoConvocatoriaEleccionesDiasDT1 : Dias := ⟨90⟩
def fechaPromulgacionRODFU : Nat := 19860513

/-- Art. 1: creación del cantón Pallatanga en Chimborazo con cabecera en la parroquia homónima. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraParroquiaPallatanga : Bool) : Bool :=
  match prov with
  | .chimborazo => cabeceraParroquiaPallatanga
  | .otraProvincia => false

/-- Art. 2: competencia del Concejo, una vez constituido el cantón, para crear las parroquias necesarias conforme a la ley. -/
def puedeConcejoCrearParroquiasArt2 (cantonConstituido : Bool) (conformeALey : Bool) : Bool :=
  cantonConstituido && conformeALey

/-- Art. 3: límites cardinales (ríos Chimbo, Pindorata y Maguaso/Citado). -/
def linderoCardinalValidoArt3 (p : PuntoCardinalArt3) (enLimiteFluvial : Bool) : Bool :=
  match p with
  | .norte | .este | .sur | .oeste => enLimiteFluvial

/-- Art. 4: asignación única de 30.000.000 sucres del Fondo Nacional de Participaciones sin perjuicio de fondos petroleros (Decreto 1979). -/
def montoAsignacionUnicaSucresArt4 (esMunicipioPallatanga : Bool) (mantieneFondosPetroleros1979 : Bool) : Nat :=
  if esMunicipioPallatanga && mantieneFondosPetroleros1979 then asignacionUnicaSucresArt4 else 0

/-- Disposición Transitoria Primera: convocatoria electoral de concejales por el TSE en plazo máximo de 90 días desde vigencia. -/
def convocatoriaTSEEnPlazoDT1 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoConvocatoriaEleccionesDiasDT1.valor)

/-- Disposición Transitoria Segunda: continuidad administrativa, fiscal y municipal por Cantón Colta y Provincia de Chimborazo hasta ejercicio oficial. -/
def atencionGestionMunicipalDT2 (autoridadesEnEjercicio : Bool) : AutoridadTransitoriaDT2 :=
  if autoridadesEnEjercicio then .autoridadesPropiasPallatanga else .cantonColtaYProvinciaChimborazo

/-- Disposición Final Única: vigencia desde promulgación en Registro Oficial (1986-05-13). -/
def leyVigenteDesdeRODFU (promulgadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  promulgadaEnRO && decide (fechaPromulgacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Pallatanga en la provincia del Chimborazo con cabecera en la parroquia homónima."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Competencia del Concejo Municipal, una vez constituido el cantón, para crear las parroquias necesarias conforme a la ley."
    , funcionesAsociadas := ["puedeConcejoCrearParroquiasArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales cardinales del cantón Pallatanga por los ríos Chimbo, Pindorata y Maguaso o Citado."
    , funcionesAsociadas := ["linderoCardinalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Asignación única de 30.000.000 sucres del Fondo Nacional de Participaciones sin perjuicio de fondos petroleros (Decreto 1979)."
    , funcionesAsociadas := ["montoAsignacionUnicaSucresArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Convocatoria de concejales por el TSE en el plazo de 90 días contados desde la vigencia de la ley."
    , funcionesAsociadas := ["convocatoriaTSEEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad administrativa, fiscal y municipal por el cantón Colta y la provincia del Chimborazo hasta ejercicio oficial."
    , funcionesAsociadas := ["atencionGestionMunicipalDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su promulgación en el Registro Oficial (13 de mayo de 1986)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_asignacion_pallatanga_exacta_art4 :
    montoAsignacionUnicaSucresArt4 true true = 30000000 := by
  rfl

theorem thm_plazo_90_dias_dt1 :
    ∀ (d : Dias), d.valor > 90 → convocatoriaTSEEnPlazoDT1 d = false := by
  intro d hd
  unfold convocatoriaTSEEnPlazoDT1 plazoConvocatoriaEleccionesDiasDT1
  have hnot : ¬ (d.valor ≤ 90) := by omega
  simp [hnot]

theorem thm_antes_ro_no_vigente_dfu :
    ∀ (f : Nat), f < fechaPromulgacionRODFU → leyVigenteDesdeRODFU true f = false := by
  intro f hf
  unfold leyVigenteDesdeRODFU
  have hnot : ¬ (fechaPromulgacionRODFU ≤ f) := by omega
  simp [hnot]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) y casos por unidad
-- ============================================================================

example :
    creacionCantonValidaArt1 .chimborazo true = true ∧
    creacionCantonValidaArt1 .otraProvincia true = false ∧
    puedeConcejoCrearParroquiasArt2 true true = true ∧
    puedeConcejoCrearParroquiasArt2 false true = false ∧
    linderoCardinalValidoArt3 .norte true = true ∧
    linderoCardinalValidoArt3 .oeste false = false ∧
    montoAsignacionUnicaSucresArt4 true true = 30000000 ∧
    (montoAsignacionUnicaSucresArt4 true true == 29999999) = false ∧
    (montoAsignacionUnicaSucresArt4 true true == 30000001) = false ∧
    convocatoriaTSEEnPlazoDT1 ⟨89⟩ = true ∧
    convocatoriaTSEEnPlazoDT1 ⟨90⟩ = true ∧
    convocatoriaTSEEnPlazoDT1 ⟨91⟩ = false ∧
    atencionGestionMunicipalDT2 false = .cantonColtaYProvinciaChimborazo ∧
    atencionGestionMunicipalDT2 true = .autoridadesPropiasPallatanga ∧
    leyVigenteDesdeRODFU true 19860512 = false ∧
    leyVigenteDesdeRODFU true 19860513 = true ∧
    leyVigenteDesdeRODFU true 19860514 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonPallatanga
