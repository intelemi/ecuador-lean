import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionProvinciaDeOrellana

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Creación de la Provincia de Orellana**
(R.O. S. 372, 30 de julio de 1998; 8/8 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionProvinciaDeOrellana

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (8/8 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-de-la-provincia-de-orellana"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 8
  , fechaVigenciaDesde := 19980730
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CantonOrellanaArt1 where
  | franciscoDeOrellana
  | aguarico
  | laJoyaDeLosSachas
  | loreto
  deriving DecidableEq, Repr, BEq

inductive SectorIntegradoArt4 where
  | entreNapoYTiputiniUnoExTena
  | entreTihuacunoWagraniChontalTiguinoExTena
  | entreTiguinoShiripunoCononacoExArajuno
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def cantonPerteneceOrellanaArt1 (_c : CantonOrellanaArt1) : Bool :=
  true

def capitalProvinciaOrellanaArt2 : String := "Francisco de Orellana"

def numeroParroquiasCantonArt3 (c : CantonOrellanaArt1) : Nat :=
  match c with
  | .franciscoDeOrellana => 12
  | .aguarico => 6
  | .laJoyaDeLosSachas => 9
  | .loreto => 6

def dentroLimitesProvinciaArt4 (enPoligono96Puntos : Bool) : Bool :=
  enPoligono96Puntos

def destinoJurisdiccionalSectorArt4 (s : SectorIntegradoArt4) : String :=
  match s with
  | .entreNapoYTiputiniUnoExTena => "Cabecera cantonal de Orellana"
  | .entreTihuacunoWagraniChontalTiguinoExTena => "Parroquia Dayuma"
  | .entreTiguinoShiripunoCononacoExArajuno => "Parroquia Dayuma"

def aporteUnicoConsejoProvincialSucresArt5 : Nat := 5000000000

def financiamientoProvincialOrellanaArt5 (esConsejoProvincialOrellana : Bool)
    (incluyeAsignacionesVigentes : Bool) : Nat :=
  if esConsejoProvincialOrellana && incluyeAsignacionesVigentes then
    aporteUnicoConsejoProvincialSucresArt5
  else 0

def autoridadTransitoriaProvinciaDT1 (autoridadesElectasOrellana : Bool) : String :=
  if autoridadesElectasOrellana then "Autoridades de la Provincia de Orellana"
  else "Autoridades de la Provincia de Napo"

def convocatoriaEleccionesProvincialDT2 (esTSE : Bool) (conformeLeyElecciones : Bool) : Bool :=
  esTSE && conformeLeyElecciones

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 8/8
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación de la Provincia de Orellana integrada por los cantones Orellana, Aguarico, Joya de los Sachas y Loreto."
    , funcionesAsociadas := ["cantonPerteneceOrellanaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Declaratoria de la ciudad de Francisco de Orellana como capital provincial."
    , funcionesAsociadas := ["capitalProvinciaOrellanaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa de los cuatro cantones y sus parroquias (12, 6, 9 y 6)."
    , funcionesAsociadas := ["numeroParroquiasCantonArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Límites provinciales en 96 hitos y adscripción de sectores de Tena y Arajuno a Orellana y parroquia Dayuma."
    , funcionesAsociadas := ["dentroLimitesProvinciaArt4", "destinoJurisdiccionalSectorArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Aporte único de S/. 5.000 millones al Consejo Provincial de Orellana adicional a asignaciones de ley."
    , funcionesAsociadas := ["aporteUnicoConsejoProvincialSucresArt5", "financiamientoProvincialOrellanaArt5"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria a cargo de las autoridades de la provincia de Napo hasta la elección y designación en Orellana."
    , funcionesAsociadas := ["autoridadTransitoriaProvinciaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Convocatoria a elecciones provinciales por el TSE conforme a la Ley de Elecciones."
    , funcionesAsociadas := ["convocatoriaEleccionesProvincialDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_total_parroquias_orellana_art3 :
    numeroParroquiasCantonArt3 .franciscoDeOrellana +
    numeroParroquiasCantonArt3 .aguarico +
    numeroParroquiasCantonArt3 .laJoyaDeLosSachas +
    numeroParroquiasCantonArt3 .loreto = 33 := by
  rfl

theorem thm_sin_autoridades_electas_rige_napo_dt1 :
    autoridadTransitoriaProvinciaDT1 false = "Autoridades de la Provincia de Napo" := by
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas
-- ============================================================================

example :
    cantonPerteneceOrellanaArt1 .aguarico = true ∧
    capitalProvinciaOrellanaArt2 = "Francisco de Orellana" ∧
    numeroParroquiasCantonArt3 .franciscoDeOrellana = 12 ∧
    numeroParroquiasCantonArt3 .aguarico = 6 ∧
    numeroParroquiasCantonArt3 .laJoyaDeLosSachas = 9 ∧
    numeroParroquiasCantonArt3 .loreto = 6 ∧
    dentroLimitesProvinciaArt4 true = true ∧
    destinoJurisdiccionalSectorArt4 .entreTiguinoShiripunoCononacoExArajuno = "Parroquia Dayuma" ∧
    financiamientoProvincialOrellanaArt5 true true = 5000000000 ∧
    financiamientoProvincialOrellanaArt5 false true = 0 ∧
    autoridadTransitoriaProvinciaDT1 false = "Autoridades de la Provincia de Napo" ∧
    autoridadTransitoriaProvinciaDT1 true = "Autoridades de la Provincia de Orellana" ∧
    convocatoriaEleccionesProvincialDT2 true true = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionProvinciaDeOrellana
