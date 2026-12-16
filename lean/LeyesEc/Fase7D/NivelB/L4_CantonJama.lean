import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonJama

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Jama**
(R.O. 280, 20 de marzo de 1998, Ley No. 70; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-jama`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonJama

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-jama"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19980320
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
  | manabi
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive TerritorioArt2 where
  | parroquiaJamaYRecintos
  | nuevoTerritorioCreado
  | territorioAjeno
  deriving DecidableEq, Repr, BEq

inductive PuntoCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive MunicipioEncargadoDT1 where
  | municipioSucre
  | municipioJama
  deriving DecidableEq, Repr, BEq

inductive CantonComprendidoDT2 where
  | jama
  | jaramijo
  | carlosJulioArosemenaTola
  | cuyabeno
  | otroCanton
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def numeroAlcaldesPorCantonDT2 : Nat := 1
def numeroConcejalesPorCantonDT2 : Nat := 5
def fechaFinMandatoAlcaldeDT2 : Nat := 20000810
def anioRenovacionConcejalesDT2 : Nat := 2002
def fechaPublicacionRODFU : Nat := 19980320

/-- Art. 1: creación del cantón Jama en la provincia de Manabí con cabecera en la población homónima. -/
def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabeceraPoblacionJama : Bool) : Bool :=
  match prov with
  | .manabi => cabeceraPoblacionJama
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre parroquia Jama, sus recintos y los demás que se crearen. -/
def enJurisdiccionCantonArt2 (t : TerritorioArt2) : Bool :=
  match t with
  | .parroquiaJamaYRecintos | .nuevoTerritorioCreado => true
  | .territorioAjeno => false

/-- Art. 3: límites cardinales en la provincia de Manabí (Estero Tabuga, Océano Pacífico, línea de costa). -/
def linderoCardinalValidoArt3 (p : PuntoCardinalArt3) (enPoligonoCostero : Bool) : Bool :=
  match p with
  | .norte | .este | .sur | .oeste => enPoligonoCostero

/-- Art. 4: percepción de asignaciones legales y especiales asignadas al cantón Jama. -/
def percibeAsignacionesCantonalesArt4 (generalDeLey : Bool) (especialAsignada : Bool) : Bool :=
  generalDeLey || especialAsignada

/-- Disposición Transitoria Primera: administración provisional por la I. Municipalidad del cantón Sucre hasta elección de dignidades. -/
def municipioAdministradorDT1 (dignidadesElectas : Bool) : MunicipioEncargadoDT1 :=
  if dignidadesElectas then .municipioJama else .municipioSucre

/-- Disposición Transitoria Segunda: elección de 1 alcalde (hasta 10-ago-2000) y 5 concejales con suplentes (hasta 2002). -/
def conformacionElectoralValidaDT2
    (c : CantonComprendidoDT2) (alcaldes concejales : Nat)
    (fechaFinAlcalde : Nat) (anioFinConcejales : Nat) : Bool :=
  match c with
  | .jama | .jaramijo | .carlosJulioArosemenaTola | .cuyabeno =>
      decide (alcaldes == numeroAlcaldesPorCantonDT2) &&
      decide (concejales == numeroConcejalesPorCantonDT2) &&
      decide (fechaFinAlcalde == fechaFinMandatoAlcaldeDT2) &&
      decide (anioFinConcejales == anioRenovacionConcejalesDT2)
  | .otroCanton => false

/-- Disposición Final Única: vigencia desde publicación en Registro Oficial (1998-03-20). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Jama en la provincia de Manabí con cabecera en la población del mismo nombre."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa sobre la parroquia Jama, sus recintos y los demás que se crearen."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales cardinales del cantón Jama desde el estero Tabuga y la línea de costa del Océano Pacífico."
    , funcionesAsociadas := ["linderoCardinalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de asignaciones legales correspondientes al cantón Jama y las especiales que se le asigne."
    , funcionesAsociadas := ["percibeAsignacionesCantonalesArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria del cantón por la I. Municipalidad de Sucre hasta elección de dignidades de Jama."
    , funcionesAsociadas := ["municipioAdministradorDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Elección de 1 alcalde (hasta el 10 de agosto de 2000) y 5 concejales con suplentes (hasta 2002) para Jama, Jaramijó, Arosemena Tola y Cuyabeno."
    , funcionesAsociadas := ["conformacionElectoralValidaDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (20 de marzo de 1998)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_solo_manabi_art1 :
    ∀ (cab : Bool), creacionCantonValidaArt1 .otraProvincia cab = false := by
  intro cab
  rfl

theorem thm_concejales_deben_ser_5_dt2 :
    ∀ (c : CantonComprendidoDT2) (al co ff aa : Nat),
      co ≠ 5 → conformacionElectoralValidaDT2 c al co ff aa = false := by
  intro c al co ff aa hco
  cases c with
  | jama | jaramijo | carlosJulioArosemenaTola | cuyabeno =>
      unfold conformacionElectoralValidaDT2 numeroConcejalesPorCantonDT2
      simp [hco]
  | otroCanton => rfl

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
    creacionCantonValidaArt1 .manabi true = true ∧
    creacionCantonValidaArt1 .manabi false = false ∧
    enJurisdiccionCantonArt2 .parroquiaJamaYRecintos = true ∧
    enJurisdiccionCantonArt2 .territorioAjeno = false ∧
    linderoCardinalValidoArt3 .oeste true = true ∧
    linderoCardinalValidoArt3 .sur false = false ∧
    percibeAsignacionesCantonalesArt4 true false = true ∧
    percibeAsignacionesCantonalesArt4 false false = false ∧
    municipioAdministradorDT1 false = .municipioSucre ∧
    municipioAdministradorDT1 true = .municipioJama ∧
    -- Fronteras DT2: 1 alcalde, 5 concejales, 20000810, 2002
    conformacionElectoralValidaDT2 .jama 1 5 20000810 2002 = true ∧
    conformacionElectoralValidaDT2 .jama 2 5 20000810 2002 = false ∧
    conformacionElectoralValidaDT2 .jama 1 4 20000810 2002 = false ∧
    conformacionElectoralValidaDT2 .jama 1 6 20000810 2002 = false ∧
    conformacionElectoralValidaDT2 .jama 1 5 20000809 2002 = false ∧
    conformacionElectoralValidaDT2 .jama 1 5 20000811 2002 = false ∧
    conformacionElectoralValidaDT2 .jama 1 5 20000810 2001 = false ∧
    conformacionElectoralValidaDT2 .jama 1 5 20000810 2003 = false ∧
    -- Fronteras DFU: 19980319 / 19980320 / 19980321
    leyVigenteDesdeRODFU true 19980319 = false ∧
    leyVigenteDesdeRODFU true 19980320 = true ∧
    leyVigenteDesdeRODFU true 19980321 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonJama
