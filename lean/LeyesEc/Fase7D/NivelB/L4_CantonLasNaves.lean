import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonLasNaves

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón las Naves**
(R.O. 996, 10 de agosto de 1992; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-las-naves`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonLasNaves

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-las-naves"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19920810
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
  | bolivar
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive TerritorioArt2 where
  | parroquiaLasNaves
  | otroTerritorio
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive MunicipioEncargadoDT1 where
  | municipioGuaranda
  | municipioLasNaves
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def fechaPublicacionRODFU : Nat := 19920810

/-- Art. 1: creación del cantón Las Naves en Bolívar con cabecera en ciudad Las Naves y parroquia urbana Las Mercedes. -/
def creacionCantonValidaArt1
    (prov : ProvinciaArt1) (cabeceraLasNaves : Bool) (parroquiaUrbanaLasMercedes : Bool) : Bool :=
  match prov with
  | .bolivar => cabeceraLasNaves && parroquiaUrbanaLasMercedes
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre el territorio de la parroquia Las Naves. -/
def enJurisdiccionCantonArt2 (t : TerritorioArt2) : Bool :=
  match t with
  | .parroquiaLasNaves => true
  | .otroTerritorio => false

/-- Art. 3: límites cardinales (ríos Umbe, Angamarca, Piñanato, Suquibí y vía Las Mercedes-Quinsaloma). -/
def linderoCardinalValidoArt3 (p : PuntoCardinalArt3) (enPoligonoOficial : Bool) : Bool :=
  match p with
  | .norte | .este | .sur | .oeste => enPoligonoOficial

/-- Art. 4: asignaciones que correspondan en calidad de cantón y especiales por leyes o decretos. -/
def percibeAsignacionesCantonalesArt4 (calidadCantonal : Bool) (especialLeyODecreto : Bool) : Bool :=
  calidadCantonal || especialLeyODecreto

/-- Disposición Transitoria Primera: administración provisional por el Municipio de Guaranda hasta elección de dignidades. -/
def municipioAdministradorDT1 (dignidadesElectas : Bool) : MunicipioEncargadoDT1 :=
  if dignidadesElectas then .municipioLasNaves else .municipioGuaranda

/-- Disposición Transitoria Segunda: fijación por el TSE de fecha de convocatoria para Presidente de Concejo y concejales. -/
def convocatoriaTSEValidaDT2 (fijaFechaTSE : Bool) (paraPresidenteYConcejales : Bool) : Bool :=
  fijaFechaTSE && paraPresidenteYConcejales

/-- Disposición Final Única: vigencia desde publicación en Registro Oficial (1992-08-10). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Las Naves en Bolívar con cabecera en la ciudad Las Naves y parroquia urbana inmediata Las Mercedes."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa sobre el territorio ocupado por la parroquia Las Naves."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales cardinales por ríos Umbe, Angamarca, Piñanato, Suquibí y vía Las Mercedes-Quinsaloma."
    , funcionesAsociadas := ["linderoCardinalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones en calidad de cantón y especiales por leyes o decretos."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria del cantón a cargo del Municipio de Guaranda hasta elección de dignidades."
    , funcionesAsociadas := ["municipioAdministradorDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Fijación por el TSE de la fecha de convocatoria electoral para Presidente de Concejo y concejales de Las Naves."
    , funcionesAsociadas := ["convocatoriaTSEValidaDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (10 de agosto de 1992)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_solo_bolivar_art1 :
    ∀ (c p : Bool), creacionCantonValidaArt1 .otraProvincia c p = false := by
  intro c p
  rfl

theorem thm_guaranda_transitorio_dt1 :
    municipioAdministradorDT1 false = .municipioGuaranda ∧
    municipioAdministradorDT1 true = .municipioLasNaves := by
  decide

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
    creacionCantonValidaArt1 .bolivar true true = true ∧
    creacionCantonValidaArt1 .bolivar true false = false ∧
    enJurisdiccionCantonArt2 .parroquiaLasNaves = true ∧
    enJurisdiccionCantonArt2 .otroTerritorio = false ∧
    linderoCardinalValidoArt3 .norte true = true ∧
    linderoCardinalValidoArt3 .oeste false = false ∧
    percibeAsignacionesCantonalesArt4 true false = true ∧
    percibeAsignacionesCantonalesArt4 false false = false ∧
    municipioAdministradorDT1 false = .municipioGuaranda ∧
    municipioAdministradorDT1 true = .municipioLasNaves ∧
    convocatoriaTSEValidaDT2 true true = true ∧
    convocatoriaTSEValidaDT2 false true = false ∧
    leyVigenteDesdeRODFU true 19920809 = false ∧
    leyVigenteDesdeRODFU true 19920810 = true ∧
    leyVigenteDesdeRODFU true 19920811 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonLasNaves
