import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonSanJuanBosco

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón San Juan Bosco**
(R.O. 968, 30 de junio de 1992; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonSanJuanBosco

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-san-juan-bosco"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19920630
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaArt1 where
  | moronaSantiago
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaArt2 where
  | sanJuanBosco
  | panDeAzucar
  | sanCarlosDeLimon
  | otraParroquia
  deriving DecidableEq, Repr, BEq

inductive SectorCardinalArt3 where
  | norte
  | esteInternacional
  | oeste
  | sur
  deriving DecidableEq, Repr, BEq

inductive TipoAsignacionArt4 where
  | legalGeneralCantones
  | especialCorrespondiente
  | ajenaCanton
  deriving DecidableEq, Repr, BEq

inductive EnteAdministradorDT1 where
  | municipioLimonIndanza
  | municipioSanJuanBosco
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

def cabeceraCantonalArt1 : String := "San Juan Bosco"

def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabecera : String) : Bool :=
  prov == .moronaSantiago && cabecera == cabeceraCantonalArt1

def parroquiaEnJurisdiccionArt2 (parr : ParroquiaArt2) : Bool :=
  match parr with
  | .sanJuanBosco | .panDeAzucar | .sanCarlosDeLimon => true
  | .otraParroquia => false

def totalPuntosLinderacionArt3 : Nat := 19
def escalaCartograficaIGMArt3 : Nat := 50000

def puntoLinderoValidoArt3 (sector : SectorCardinalArt3) (punto : Nat) : Bool :=
  match sector with
  | .esteInternacional => true
  | .norte | .oeste | .sur =>
    decide (1 ≤ punto && punto ≤ totalPuntosLinderacionArt3)

def procedeRatificacionCELIRArt3 (cartasIGMPublicadas : Bool) (escalaDenominador : Nat) : Bool :=
  cartasIGMPublicadas && escalaDenominador == escalaCartograficaIGMArt3

def percibeAsignacionArt4 (tipo : TipoAsignacionArt4) (cantonVigente : Bool) : Bool :=
  cantonVigente &&
  match tipo with
  | .legalGeneralCantones | .especialCorrespondiente => true
  | .ajenaCanton => false

def administradorProvisionalDT1 (autoridadesElegidas : Bool) : EnteAdministradorDT1 :=
  if autoridadesElegidas then .municipioSanJuanBosco else .municipioLimonIndanza

def convocatoriaEleccionesValidaDT2 (esTSE : Bool) (enTiempoLegal : Bool) : Bool :=
  esTSE && enTiempoLegal

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el cantón San Juan Bosco en la provincia de Morona Santiago con cabecera cantonal homónima."
    , funcionesAsociadas := ["cabeceraCantonalArt1", "creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Fija la jurisdicción sobre las parroquias San Juan Bosco, Pan de Azúcar y San Carlos de Limón."
    , funcionesAsociadas := ["parroquiaEnJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Delimita Norte, Este internacional, Oeste y Sur (19 puntos) y sujeta la ratificación o rectificación de la CELIR a la publicación de cartas oficiales del IGM escala 1:50.000."
    , funcionesAsociadas := ["totalPuntosLinderacionArt3", "escalaCartograficaIGMArt3", "puntoLinderoValidoArt3", "procedeRatificacionCELIRArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Reconoce al cantón San Juan Bosco las asignaciones legales generales de los cantones y las especiales correspondientes."
    , funcionesAsociadas := ["percibeAsignacionArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Mantiene la administración parroquial en el Municipio de Limón Indanza hasta que se elijan las autoridades de San Juan Bosco."
    , funcionesAsociadas := ["administradorProvisionalDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Asigna al Tribunal Supremo Electoral convocar a elecciones para Presidente del Concejo y Concejales en el tiempo legal."
    , funcionesAsociadas := ["convocatoriaEleccionesValidaDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_celir_requiere_cartas_igm_50000_art3 :
    ∀ (esc : Nat), esc ≠ 50000 → procedeRatificacionCELIRArt3 true esc = false := by
  intro esc hesc
  unfold procedeRatificacionCELIRArt3 escalaCartograficaIGMArt3
  simp [hesc]

theorem thm_administracion_limon_indanza_hasta_eleccion_dt1 :
    administradorProvisionalDT1 false = .municipioLimonIndanza ∧
    administradorProvisionalDT1 true = .municipioSanJuanBosco := by
  exact ⟨rfl, rfl⟩

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    creacionCantonValidaArt1 .moronaSantiago "San Juan Bosco" = true ∧
    parroquiaEnJurisdiccionArt2 .sanCarlosDeLimon = true ∧
    parroquiaEnJurisdiccionArt2 .otraParroquia = false ∧
    -- Art. 3 fronteras exactas: puntos 0/1/2, 18/19/20 y escala 49999/50000/50001
    puntoLinderoValidoArt3 .norte 0 = false ∧
    puntoLinderoValidoArt3 .norte 1 = true ∧
    puntoLinderoValidoArt3 .oeste 2 = true ∧
    puntoLinderoValidoArt3 .sur 18 = true ∧
    puntoLinderoValidoArt3 .sur 19 = true ∧
    puntoLinderoValidoArt3 .sur 20 = false ∧
    procedeRatificacionCELIRArt3 true 49999 = false ∧
    procedeRatificacionCELIRArt3 true 50000 = true ∧
    procedeRatificacionCELIRArt3 true 50001 = false ∧
    percibeAsignacionArt4 .legalGeneralCantones true = true ∧
    administradorProvisionalDT1 false = .municipioLimonIndanza ∧
    convocatoriaEleccionesValidaDT2 true true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonSanJuanBosco
