import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonCevallosLccCantonCevallos

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Cevallos**
(R.O. 434, 13 de mayo de 1986; 7/7 unidades).

- `slug`: `ley-de-creacion-del-canton-cevallos-lcc-canton-cevallos`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonCevallosLccCantonCevallos

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-cevallos-lcc-canton-cevallos"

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
  | parroquiaCabeceraCevallos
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
  | autoridadesPropiasCevallos
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa (0 muertos)
-- ============================================================================

def asignacionUnicaSucresArt4 : Nat := 30000000
def plazoConvocatoriaEleccionesDiasDT1 : Dias := ⟨90⟩
def fechaPublicacionRODFU : Nat := 19860513

/-- Art. 1: creación del cantón Cevallos en Tungurahua con cabecera en la parroquia homónima. -/
def creacionCantonValidaArt1
    (prov : ProvinciaArt1) (cabeceraParroquiaCevallos : Bool) : Bool :=
  match prov with
  | .tungurahua => cabeceraParroquiaCevallos
  | .otraProvincia => false

/-- Art. 2: jurisdicción político-administrativa sobre cabecera y parroquias que se crearen. -/
def enJurisdiccionCantonArt2 (t : TerritorioArt2) : Bool :=
  match t with
  | .parroquiaCabeceraCevallos | .nuevaParroquiaCreada => true
  | .territorioAjeno => false

/-- Art. 3: linderación cardinal (Camino Real, Quebrada Palagua, Río Pachanlica, Cuatro Esquinas). -/
def linderoCardinalValidoArt3 (p : PuntoCardinalArt3) (trazadoConformeArt3 : Bool) : Bool :=
  match p with
  | .norte | .este | .sur | .oeste => trazadoConformeArt3

/-- Art. 4: asignación única de 30.000.000 sucres del Fondo Nacional de Participaciones sin perjuicio de fondos petroleros de 1979. -/
def montoAsignacionUnicaSucresArt4 (esMunicipioCevallos : Bool) (mantieneFondosPetroleros1979 : Bool) : Nat :=
  if esMunicipioCevallos && mantieneFondosPetroleros1979 then asignacionUnicaSucresArt4 else 0

/-- Disposición Transitoria Primera: convocatoria electoral del TSE en plazo máximo de 90 días desde vigencia. -/
def convocatoriaTSEEnPlazoDT1 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoConvocatoriaEleccionesDiasDT1.valor)

/-- Disposición Transitoria Segunda: continuidad administrativa, fiscal y municipal por Tungurahua y Ambato hasta posesión oficial. -/
def atencionGestionMunicipalDT2 (autoridadesPropiasPosesionadas : Bool) : AutoridadTransitoriaDT2 :=
  if autoridadesPropiasPosesionadas then .autoridadesPropiasCevallos else .provinciaTungurahuaYCantonAmbato

/-- Disposición Final Única: vigencia a partir de publicación en el Registro Oficial (1986-05-13). -/
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaConsulta : Nat) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRODFU ≤ fechaConsulta)

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón Cevallos en la provincia de Tungurahua con cabecera en la parroquia homónima."
    , funcionesAsociadas := ["creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa integrada por la cabecera cantonal y parroquias que se crearen."
    , funcionesAsociadas := ["enJurisdiccionCantonArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales cardinales por Quebrada Palagua, Río Pachanlica, camino Quero-Mocha y Cuatro Esquinas."
    , funcionesAsociadas := ["linderoCardinalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Asignación única de 30.000.000 sucres del Fondo Nacional de Participaciones sin perjuicio de fondos petroleros (Decreto 1979)."
    , funcionesAsociadas := ["montoAsignacionUnicaSucresArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Convocatoria a elecciones de concejales por el TSE en el plazo de 90 días contados desde la vigencia de la ley."
    , funcionesAsociadas := ["convocatoriaTSEEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad administrativa, fiscal y municipal atendida por Tungurahua y Ambato hasta posesión oficial de autoridades."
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

theorem thm_asignacion_cevallos_exacta_art4 :
    montoAsignacionUnicaSucresArt4 true true = 30000000 := by
  rfl

theorem thm_plazo_90_dias_dt1 :
    ∀ (d : Dias),
      d.valor > 90 →
      convocatoriaTSEEnPlazoDT1 d = false := by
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
    enJurisdiccionCantonArt2 .parroquiaCabeceraCevallos = true ∧
    enJurisdiccionCantonArt2 .territorioAjeno = false ∧
    linderoCardinalValidoArt3 .sur true = true ∧
    linderoCardinalValidoArt3 .norte false = false ∧
    montoAsignacionUnicaSucresArt4 true true = 30000000 ∧
    (montoAsignacionUnicaSucresArt4 true true == 29999999) = false ∧
    (montoAsignacionUnicaSucresArt4 true true == 30000001) = false ∧
    convocatoriaTSEEnPlazoDT1 ⟨89⟩ = true ∧
    convocatoriaTSEEnPlazoDT1 ⟨90⟩ = true ∧
    convocatoriaTSEEnPlazoDT1 ⟨91⟩ = false ∧
    atencionGestionMunicipalDT2 false = .provinciaTungurahuaYCantonAmbato ∧
    atencionGestionMunicipalDT2 true = .autoridadesPropiasCevallos ∧
    leyVigenteDesdeRODFU true 19860512 = false ∧
    leyVigenteDesdeRODFU true 19860513 = true ∧
    leyVigenteDesdeRODFU true 19860514 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonCevallosLccCantonCevallos
