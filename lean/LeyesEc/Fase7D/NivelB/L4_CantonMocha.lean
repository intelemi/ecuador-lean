import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonMocha

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Mocha**
(13 de mayo de 1986; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-mocha`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonMocha

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-mocha"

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
  | tungurahua
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive TerritorioArt2 where
  | cabeceraCantonalMocha
  | nuevaParroquiaCreada
  | territorioAjeno
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive AutoridadTransitoriaDT2 where
  | provinciaTungurahuaYCantonAmbato
  | autoridadesPropiasMocha
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def asignacionUnicaSucresArt4 : Nat := 30000000
def plazoConvocatoriaEleccionesDiasDT1 : Dias := ⟨90⟩
def fechaPublicacionRODFU : Nat := 19860513

/-- Art. 1: creación del cantón Mocha en Tungurahua con cabecera cantonal en Mocha. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraMocha : Bool) : Bool :=
  match prov with
  | .tungurahua => cabeceraMocha
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre cabecera cantonal y parroquias que se crearen. -/
def enJurisdiccionCantonArt2 (t : TerritorioArt2) : Bool :=
  match t with
  | .cabeceraCantonalMocha | .nuevaParroquiaCreada => true
  | .territorioAjeno => false

/-- Art. 3: límites cardinales (Camino Real, Río Mocha, Loma Haucacan, Nevado Carihuairazo). -/
def linderoCardinalValidoArt3 (p : PuntoCardinalArt3) (enPoligonoOficial : Bool) : Bool :=
  match p with
  | .norte | .este | .sur | .oeste => enPoligonoOficial

/-- Art. 4: asignación por esta sola vez de 30.000.000 sucres del Fondo Nacional de Participaciones sin perjuicio de fondos petroleros (Decreto 1979). -/
def montoAsignacionUnicaSucresArt4 (esMunicipioMocha : Bool) (mantieneFondosPetroleros1979 : Bool) : Nat :=
  if esMunicipioMocha && mantieneFondosPetroleros1979 then asignacionUnicaSucresArt4 else 0

/-- Disposición Transitoria Primera: convocatoria electoral de concejales por el TSE en plazo máximo de 90 días desde vigencia. -/
def convocatoriaTSEEnPlazoDT1 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoConvocatoriaEleccionesDiasDT1.valor)

/-- Disposición Transitoria Segunda: continuidad administrativa, fiscal y municipal por Tungurahua y Ambato hasta ejercicio oficial. -/
def atencionGestionMunicipalDT2 (autoridadesEnEjercicio : Bool) : AutoridadTransitoriaDT2 :=
  if autoridadesEnEjercicio then .autoridadesPropiasMocha else .provinciaTungurahuaYCantonAmbato

/-- Disposición Final Única: vigencia desde publicación en Registro Oficial (1986-05-13). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Mocha en la provincia del Tungurahua con cabecera cantonal en Mocha."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa integrada por la cabecera cantonal y las parroquias que se crearen."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales cardinales por Camino Real, Río Mocha, Loma Haucacan y borde del Nevado Carihuairazo."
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
    , resumen := "Continuidad de gestiones administrativas, fiscales y municipales atendida por Tungurahua y Ambato hasta posesión oficial."
    , funcionesAsociadas := ["atencionGestionMunicipalDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (13 de mayo de 1986)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_asignacion_mocha_exacta_art4 :
    montoAsignacionUnicaSucresArt4 true true = 30000000 := by
  rfl

theorem thm_plazo_90_dias_dt1 :
    ∀ (d : Dias), d.valor > 90 → convocatoriaTSEEnPlazoDT1 d = false := by
  intro d hd
  unfold convocatoriaTSEEnPlazoDT1 plazoConvocatoriaEleccionesDiasDT1
  have hnot : ¬ (d.valor ≤ 90) := by omega
  simp [hnot]

theorem thm_antes_ro_no_vigente_dfu :
    ∀ (f : Nat), f < fechaPublicacionRODFU → leyVigenteDesdeRODFU true f = false := by
  intro f hf
  unfold leyVigenteDesdeRODFU
  have hnot : ¬ (fechaPublicacionRODFU ≤ f) := by omega
  simp [hnot]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) y casos por unidad
-- ============================================================================

example :
    creacionCantonValidaArt1 .tungurahua true = true ∧
    creacionCantonValidaArt1 .otraProvincia true = false ∧
    enJurisdiccionCantonArt2 .cabeceraCantonalMocha = true ∧
    enJurisdiccionCantonArt2 .territorioAjeno = false ∧
    linderoCardinalValidoArt3 .oeste true = true ∧
    linderoCardinalValidoArt3 .norte false = false ∧
    montoAsignacionUnicaSucresArt4 true true = 30000000 ∧
    (montoAsignacionUnicaSucresArt4 true true == 29999999) = false ∧
    (montoAsignacionUnicaSucresArt4 true true == 30000001) = false ∧
    convocatoriaTSEEnPlazoDT1 ⟨89⟩ = true ∧
    convocatoriaTSEEnPlazoDT1 ⟨90⟩ = true ∧
    convocatoriaTSEEnPlazoDT1 ⟨91⟩ = false ∧
    atencionGestionMunicipalDT2 false = .provinciaTungurahuaYCantonAmbato ∧
    atencionGestionMunicipalDT2 true = .autoridadesPropiasMocha ∧
    leyVigenteDesdeRODFU true 19860512 = false ∧
    leyVigenteDesdeRODFU true 19860513 = true ∧
    leyVigenteDesdeRODFU true 19860514 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonMocha
