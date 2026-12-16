import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonGuachapala

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Guachapala**
(R.O. S. 623, 31 de enero de 1995; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonGuachapala

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-guachapala"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19950131
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ParroquiaGuachapala where
  | guachapalaCabecera
  | parroquiaNuevaCreada
  deriving DecidableEq, Repr, BEq

inductive RumboCardinal where
  | norte
  | esteYSur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive AutoridadTransitoriaGuachapala where
  | municipioGuachapalaElecto
  | municipioPauteYPrefecturaAzuay
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Creación en Provincia del Azuay, cabecera Guachapala
def esCabeceraCantonalAzuayArt1 (p : ParroquiaGuachapala) (enAzuay : Bool) : Bool :=
  match p with
  | .guachapalaCabecera => enAzuay
  | .parroquiaNuevaCreada => false

-- Art. 2: Jurisdicción abarca la cabecera cantonal y las parroquias que se crearen
def integraJurisdiccionGuachapalaArt2 (p : ParroquiaGuachapala) (creadaLegalmente : Bool) : Bool :=
  match p with
  | .guachapalaCabecera => true
  | .parroquiaNuevaCreada => creadaLegalmente

-- Art. 3: Límites cardinales y franja paralela a la margen derecha del río Paute a 200 m
def distanciaParalelaPauteMetrosArt3 : Nat := 200

def descripcionLinderoArt3 : RumboCardinal → String
  | .norte => "Puente Chicty sobre el río Paute aguas arriba hasta afluencia del río Collay"
  | .esteYSur => "Río Collay, quebrada Tabla Huaycu, carretera Las Palmas-Guachapala, loma Nuñurcu, cerro Lullo y cordillera de Soldados"
  | .oeste => "Ramal Aglián-Minas, loma Humaurcu, sendero Parig-Maras y paralela a 200 m de la margen derecha del río Paute hasta puente Chicty"

def sobreParalelaMargenDerechaPauteArt3 (distanciaMetros : Nat) : Bool :=
  decide (distanciaMetros == distanciaParalelaPauteMetrosArt3)

-- Art. 4: Asignaciones legales y especiales que se crearen
def percibeAsignacionesCantonArt4 (asignacionLegal asignacionEspecial : Bool) : Bool :=
  asignacionLegal || asignacionEspecial

-- Disposición Transitoria Única: administración transitoria por Municipio de Paute en coordinación con Prefectura del Azuay
def autoridadAdministracionTransitoriaDTU (dignidadesElectas : Bool) : AutoridadTransitoriaGuachapala :=
  if dignidadesElectas then .municipioGuachapalaElecto
  else .municipioPauteYPrefecturaAzuay

-- Disposición Final Única: vigencia desde publicación en R.O. (1995-01-31)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨1995, 1, 31⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del cantón Guachapala en la provincia del Azuay con cabecera cantonal en Guachapala."
    , funcionesAsociadas := ["esCabeceraCantonalAzuayArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa comprendida por la cabecera cantonal y las parroquias que se crearen."
    , funcionesAsociadas := ["integraJurisdiccionGuachapalaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Límites territoriales del cantón Guachapala al Norte, Este, Sur y Oeste, incluyendo la paralela a 200 m de la margen derecha del río Paute."
    , funcionesAsociadas := ["distanciaParalelaPauteMetrosArt3", "descripcionLinderoArt3", "sobreParalelaMargenDerechaPauteArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Percepción de las asignaciones legales correspondientes y las especiales que se crearen."
    , funcionesAsociadas := ["percibeAsignacionesCantonArt4"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Administración transitoria a cargo del Municipio de Paute en coordinación con la Prefectura del Azuay hasta elección de dignidades."
    , funcionesAsociadas := ["autoridadAdministracionTransitoriaDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (31 de enero de 1995)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_cabecera_siempre_en_jurisdiccion_art2 :
    ∀ (b : Bool),
      integraJurisdiccionGuachapalaArt2 .guachapalaCabecera b = true := by
  intro b
  rfl

theorem thm_transicion_paute_azuay_antes_elecciones_dtu :
    autoridadAdministracionTransitoriaDTU false = .municipioPauteYPrefecturaAzuay ∧
    autoridadAdministracionTransitoriaDTU true = .municipioGuachapalaElecto := by
  exact ⟨rfl, rfl⟩

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esCabeceraCantonalAzuayArt1 .guachapalaCabecera true = true ∧
    integraJurisdiccionGuachapalaArt2 .parroquiaNuevaCreada false = false ∧
    integraJurisdiccionGuachapalaArt2 .parroquiaNuevaCreada true = true ∧
    (descripcionLinderoArt3 .oeste).length > 0 ∧
    -- Art. 3 frontera 199/200/201 metros
    sobreParalelaMargenDerechaPauteArt3 199 = false ∧
    sobreParalelaMargenDerechaPauteArt3 200 = true ∧
    sobreParalelaMargenDerechaPauteArt3 201 = false ∧
    percibeAsignacionesCantonArt4 true false = true ∧
    autoridadAdministracionTransitoriaDTU false = .municipioPauteYPrefecturaAzuay ∧
    leyVigenteEnFechaDFU ⟨1995, 1, 30⟩ = false ∧
    leyVigenteEnFechaDFU ⟨1995, 1, 31⟩ = true ∧
    leyVigenteEnFechaDFU ⟨1995, 2, 1⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonGuachapala
