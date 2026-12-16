import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonBolivarLccBolivar

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Bolívar**
(R.O. 318, 20-10-1985; 5/5 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 5 unidades oficiales (`art-1` a `art-5`).
- Modela la creación del Cantón Bolívar en la Provincia del Carchi con cabecera en la parroquia Bolívar (Art. 1),
  sus parroquias integrantes (Art. 2), sus linderos cardinales (Art. 3), el aporte extraordinario de S/. 20'000.000
  con cargo al Fondo Nacional de Participaciones (Art. 4) y la vigencia desde la promulgación en el R.O. (Art. 5).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonBolivarLccBolivar

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (5/5 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-bolivar-lcc-bolivar"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 5
  , fechaVigenciaDesde := 19851020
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
-- 2. Tipos de dominio territorial y presupuestario
-- ============================================================================

inductive ProvinciaBolivar where
  | carchi
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaBolivar where
  | bolivar
  | losAndes
  | garciaMoreno
  | monteolivo
  | sanVicenteDePusir
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinal where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive LimiteBolivar where
  | quebradaAperreaderoCeruntalCuesaquita
  | quebradaCuesaquitaTupulaCordilleraLosAndes
  | quebradaEspejoCalderaChota
  | rioElAngelHastaAperreadero
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación del Cantón Bolívar en la Provincia del Carchi; cabecera: parroquia Bolívar
def perteneceAProvinciaBolivarArt1 (prov : ProvinciaBolivar) : Bool :=
  prov == .carchi

def esCabeceraCantonalBolivarArt1 (p : ParroquiaBolivar) : Bool :=
  p == .bolivar

-- Art. 2: Parroquias integrantes (Los Andes, García Moreno, Monteolivo, San Vicente de Pusir y cabecera Bolívar)
def integraCantonBolivarArt2 (p : ParroquiaBolivar) : Bool :=
  match p with
  | .bolivar => true
  | .losAndes => true
  | .garciaMoreno => true
  | .monteolivo => true
  | .sanVicenteDePusir => true
  | .otraParroquia => false

-- Art. 3: Límites geográficos cardinales del Cantón Bolívar
def limiteCardinalBolivarArt3 (dir : PuntoCardinal) : LimiteBolivar :=
  match dir with
  | .norte => .quebradaAperreaderoCeruntalCuesaquita
  | .este => .quebradaCuesaquitaTupulaCordilleraLosAndes
  | .sur => .quebradaEspejoCalderaChota
  | .oeste => .rioElAngelHastaAperreadero

def verificaLimiteBolivarArt3 (dir : PuntoCardinal) (lim : LimiteBolivar) : Bool :=
  limiteCardinalBolivarArt3 dir == lim

-- Art. 4: Aporte extraordinario de S/. 20'000.000,00 del Fondo Nacional de Participaciones
def aporteExtraordinarioSucresBolivarArt4 : Nat := 20000000

def asignacionTotalBolivarArt4
    (esMunicipioBolivar conCargoFondoParticipaciones : Bool)
    (asignacionDecreto1979Sucres : Nat) : Nat :=
  if esMunicipioBolivar && conCargoFondoParticipaciones then
    asignacionDecreto1979Sucres + aporteExtraordinarioSucresBolivarArt4
  else
    0

def cumpleAporteExtraordinarioBolivarArt4 (montoSucres : Nat) : Bool :=
  decide (aporteExtraordinarioSucresBolivarArt4 ≤ montoSucres)

-- Art. 5: Vigencia a partir de la promulgación en el Registro Oficial
def leyVigenteDesdeROArt5 (promulgadaEnRO : Bool) (fechaActual fechaPromulgacionRO : Dias) : Bool :=
  promulgadaEnRO && decide (fechaPromulgacionRO.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 5/5
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del Cantón Bolívar en la Provincia del Carchi con cabecera cantonal en la parroquia Bolívar."
    , funcionesAsociadas := ["perteneceAProvinciaBolivarArt1", "esCabeceraCantonalBolivarArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Integración territorial con las parroquias Los Andes, García Moreno, Monteolivo y San Vicente de Pusir."
    , funcionesAsociadas := ["integraCantonBolivarArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Delimitación cardinal al Norte, Este, Sur y Oeste del Cantón Bolívar."
    , funcionesAsociadas := ["limiteCardinalBolivarArt3", "verificaLimiteBolivarArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Aporte extraordinario de S/. 20'000.000,00 del Fondo Nacional de Participaciones, adicional al Decreto de 19-11-1979."
    , funcionesAsociadas := ["aporteExtraordinarioSucresBolivarArt4", "asignacionTotalBolivarArt4", "cumpleAporteExtraordinarioBolivarArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la promulgación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeROArt5"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_cabecera_integra_canton_bolivar :
    ∀ (p : ParroquiaBolivar),
      esCabeceraCantonalBolivarArt1 p = true →
      integraCantonBolivarArt2 p = true := by
  intro p hp
  cases p <;> revert hp <;> decide

theorem thm_aporte_bolivar_veinte_millones :
    ∀ (base : Nat),
      asignacionTotalBolivarArt4 true true base = base + 20000000 := by
  intro base
  rfl

theorem thm_cumple_aporte_bolivar_iff :
    ∀ (m : Nat),
      cumpleAporteExtraordinarioBolivarArt4 m = true ↔ 20000000 ≤ m := by
  intro m
  unfold cumpleAporteExtraordinarioBolivarArt4 aporteExtraordinarioSucresBolivarArt4
  simp

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    perteneceAProvinciaBolivarArt1 .carchi = true ∧
    perteneceAProvinciaBolivarArt1 .otraProvincia = false ∧
    esCabeceraCantonalBolivarArt1 .bolivar = true ∧
    integraCantonBolivarArt2 .monteolivo = true ∧
    integraCantonBolivarArt2 .sanVicenteDePusir = true ∧
    integraCantonBolivarArt2 .otraParroquia = false ∧
    verificaLimiteBolivarArt3 .norte .quebradaAperreaderoCeruntalCuesaquita = true ∧
    verificaLimiteBolivarArt3 .oeste .rioElAngelHastaAperreadero = true ∧
    verificaLimiteBolivarArt3 .sur .rioElAngelHastaAperreadero = false ∧
    asignacionTotalBolivarArt4 true true 5000000 = 25000000 ∧
    cumpleAporteExtraordinarioBolivarArt4 19999999 = false ∧
    cumpleAporteExtraordinarioBolivarArt4 20000000 = true ∧
    cumpleAporteExtraordinarioBolivarArt4 20000001 = true ∧
    leyVigenteDesdeROArt5 true ⟨9⟩ ⟨10⟩ = false ∧
    leyVigenteDesdeROArt5 true ⟨10⟩ ⟨10⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonBolivarLccBolivar
