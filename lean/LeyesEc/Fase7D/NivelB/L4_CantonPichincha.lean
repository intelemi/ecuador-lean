import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonPichincha

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Pichincha**
(R.O. 434, 13-05-1986; 5/5 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 5 unidades oficiales (`art-1` a `art-3`, `disposicion-transitoria-primera`, `disposicion-transitoria-segunda`).
- Modela la creación del Cantón Pichincha en Manabí con cabecera en Pichincha (Art. 1),
  sus límites cardinales con cota 425 m en el cerro sin nombre al sur (Art. 2),
  el aporte único de 30'000.000 sucres del Fondo Nacional de Participaciones sin perjuicio de fondos petroleros (Art. 3),
  el plazo de 90 días para convocatoria a elecciones por el TSE (DT 1ª) y la continuidad administrativa transitoria
  a cargo de las autoridades de Manabí / Cantón Bolívar (DT 2ª).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonPichincha

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (5/5 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-pichincha"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 5
  , fechaVigenciaDesde := 19860513
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  ]

-- ============================================================================
-- 2. Tipos de dominio territorial, fiscal y transitorio
-- ============================================================================

inductive ProvinciaPichinchaCanton where
  | manabi
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive CabeceraPichinchaCanton where
  | pichincha
  | otraLocalidad
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinal where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive LimitePichinchaCanton where
  | esteroAmaliaRioDaule
  | rioDauleOesteDeOroHastaTigre
  | rioTigreCerroCota425
  | cerroCota425CordilleraAtravesadaEsteroAmalia
  deriving DecidableEq, Repr, BEq

inductive AutoridadGestoraTransitoria where
  | provinciaManabiCantonBolivar
  | nuevasAutoridadesCantonPichincha
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación del Cantón Pichincha en Manabí; cabecera cantonal: Pichincha
def perteneceAProvinciaManabiArt1 (prov : ProvinciaPichinchaCanton) : Bool :=
  prov == .manabi

def esCabeceraPichinchaArt1 (c : CabeceraPichinchaCanton) : Bool :=
  c == .pichincha

-- Art. 2: Límites cardinales (cota 425 m en cerro sin nombre al sur)
def cotaCerroSurMetrosArt2 : Nat := 425

def limiteCardinalPichinchaArt2 (dir : PuntoCardinal) : LimitePichinchaCanton :=
  match dir with
  | .norte => .esteroAmaliaRioDaule
  | .este => .rioDauleOesteDeOroHastaTigre
  | .sur => .rioTigreCerroCota425
  | .oeste => .cerroCota425CordilleraAtravesadaEsteroAmalia

def verificaCotaVerticeSurArt2 (cotaMetros : Nat) : Bool :=
  decide (cotaMetros = cotaCerroSurMetrosArt2)

-- Art. 3: Aporte por esta sola vez de 30'000.000 sucres (sin perjuicio de fondos petroleros DL 19-11-1979)
def aporteUnicoSucresPichinchaArt3 : Nat := 30000000

def asignacionUnicaTotalPichinchaArt3
    (esMunicipioPichincha primeraVez : Bool)
    (fondosPetrolerosSucres : Nat) : Nat :=
  if esMunicipioPichincha && primeraVez then
    fondosPetrolerosSucres + aporteUnicoSucresPichinchaArt3
  else
    fondosPetrolerosSucres

-- Disposición Transitoria Primera: TSE convoca elecciones de concejales en plazo de 90 días
def plazoConvocatoriaEleccionesDT1 : Dias := ⟨90⟩

def convocatoriaEnPlazoDT1 (convocaTSE : Bool) (diasDesdeVigencia : Dias) : Bool :=
  convocaTSE && decide (diasDesdeVigencia.valor ≤ plazoConvocatoriaEleccionesDT1.valor)

-- Disposición Transitoria Segunda: Continuidad administrativa, fiscal y municipal por Manabí / Bolívar
def gestorTransitorioDT2 (autoridadesPosesionadas : Bool) : AutoridadGestoraTransitoria :=
  if autoridadesPosesionadas then
    .nuevasAutoridadesCantonPichincha
  else
    .provinciaManabiCantonBolivar

-- ============================================================================
-- 4. Clasificación exhaustiva 5/5
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del Cantón Pichincha en la Provincia de Manabí con cabecera cantonal en Pichincha."
    , funcionesAsociadas := ["perteneceAProvinciaManabiArt1", "esCabeceraPichinchaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Límites cardinales Norte, Este, Sur y Oeste del Cantón Pichincha, incluyendo cerro de cota 425 m."
    , funcionesAsociadas := ["cotaCerroSurMetrosArt2", "limiteCardinalPichinchaArt2", "verificaCotaVerticeSurArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Aporte único de 30'000.000 de sucres del Fondo Nacional de Participaciones sin perjuicio de fondos petroleros."
    , funcionesAsociadas := ["aporteUnicoSucresPichinchaArt3", "asignacionUnicaTotalPichinchaArt3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Convocatoria de elecciones de Concejales por el TSE en el plazo de 90 días desde la vigencia."
    , funcionesAsociadas := ["plazoConvocatoriaEleccionesDT1", "convocatoriaEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad de actividades administrativas, fiscales y municipales por autoridades de Manabí / Cantón Bolívar."
    , funcionesAsociadas := ["gestorTransitorioDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_convocatoria_pichincha_max_90_dias :
    ∀ (tse : Bool) (d : Dias),
      convocatoriaEnPlazoDT1 tse d = true →
      tse = true ∧ d.valor ≤ 90 := by
  intro tse d h
  unfold convocatoriaEnPlazoDT1 plazoConvocatoriaEleccionesDT1 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

theorem thm_aporte_unico_conserva_fondos_petroleros :
    ∀ (petroleros : Nat),
      asignacionUnicaTotalPichinchaArt3 true true petroleros = petroleros + 30000000 := by
  intro petroleros
  rfl

theorem thm_cota_sur_exacta_425 :
    ∀ (c : Nat),
      verificaCotaVerticeSurArt2 c = true ↔ c = 425 := by
  intro c
  unfold verificaCotaVerticeSurArt2 cotaCerroSurMetrosArt2
  simp

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    perteneceAProvinciaManabiArt1 .manabi = true ∧
    perteneceAProvinciaManabiArt1 .otraProvincia = false ∧
    esCabeceraPichinchaArt1 .pichincha = true ∧
    esCabeceraPichinchaArt1 .otraLocalidad = false ∧
    limiteCardinalPichinchaArt2 .norte = .esteroAmaliaRioDaule ∧
    verificaCotaVerticeSurArt2 424 = false ∧
    verificaCotaVerticeSurArt2 425 = true ∧
    verificaCotaVerticeSurArt2 426 = false ∧
    asignacionUnicaTotalPichinchaArt3 true true 5000000 = 35000000 ∧
    asignacionUnicaTotalPichinchaArt3 true false 5000000 = 5000000 ∧
    convocatoriaEnPlazoDT1 true ⟨89⟩ = true ∧
    convocatoriaEnPlazoDT1 true ⟨90⟩ = true ∧
    convocatoriaEnPlazoDT1 true ⟨91⟩ = false ∧
    gestorTransitorioDT2 false = .provinciaManabiCantonBolivar ∧
    gestorTransitorioDT2 true = .nuevasAutoridadesCantonPichincha := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonPichincha
