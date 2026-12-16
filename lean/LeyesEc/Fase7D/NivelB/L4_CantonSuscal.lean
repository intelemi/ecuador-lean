import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonSuscal

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Suscal**
(R.O. 30, 20 de septiembre de 1996; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonSuscal

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-suscal"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19960920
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
  | canar
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ReferenciaParroquialArt2 where
  | jurisdiccionPreviaParroquiaSuscal
  | otroAmbito
  deriving DecidableEq, Repr, BEq

inductive FuenteLimitesArt3 where
  | limitesPreviosParroquiaSuscal
  | otraDelimitacion
  deriving DecidableEq, Repr, BEq

inductive TipoRecursoArt4 where
  | leyGeneralVigenteCantones
  | leyEspecialVigenteCantones
  | ajenoCalidadCanton
  deriving DecidableEq, Repr, BEq

inductive EnteAdministradorDT1 where
  | municipioCanar
  | municipioSuscal
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

def cabeceraCantonalArt1 : String := "Suscal"

def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabecera : String) : Bool :=
  prov == .canar && cabecera == cabeceraCantonalArt1

def jurisdiccionValidaArt2 (ref : ReferenciaParroquialArt2) : Bool :=
  match ref with
  | .jurisdiccionPreviaParroquiaSuscal => true
  | .otroAmbito => false

def limiteCantonalValidoArt3 (fuente : FuenteLimitesArt3) : Bool :=
  match fuente with
  | .limitesPreviosParroquiaSuscal => true
  | .otraDelimitacion => false

def percibeRecursosArt4 (tipo : TipoRecursoArt4) (enCalidadDeCanton : Bool) : Bool :=
  enCalidadDeCanton &&
  match tipo with
  | .leyGeneralVigenteCantones | .leyEspecialVigenteCantones => true
  | .ajenoCalidadCanton => false

def administradorProvisionalDT1 (autoridadesElegidas : Bool) : EnteAdministradorDT1 :=
  if autoridadesElegidas then .municipioSuscal else .municipioCanar

def plazoMaximoConvocatoriaDT2 : Dias := ⟨90⟩

def convocatoriaEnPlazoDT2 (esTSE : Bool) (diasDesdePublicacion : Dias) : Bool :=
  esTSE && decide (diasDesdePublicacion.valor ≤ plazoMaximoConvocatoriaDT2.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el cantón Suscal en la jurisdicción de la provincia del Cañar con cabecera cantonal en Suscal."
    , funcionesAsociadas := ["cabeceraCantonalArt1", "creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Asigna al cantón Suscal la jurisdicción político-administrativa que le correspondía como parroquia."
    , funcionesAsociadas := ["jurisdiccionValidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Remite los límites del cantón Suscal a los que le correspondían como parroquia."
    , funcionesAsociadas := ["limiteCantonalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Reconoce al cantón Suscal los recursos económicos y financieros de leyes generales y especiales vigentes."
    , funcionesAsociadas := ["percibeRecursosArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Mantiene la administración a cargo del Ilustre Municipio de Cañar hasta que se efectúen las elecciones de autoridades."
    , funcionesAsociadas := ["administradorProvisionalDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Ordena al Tribunal Supremo Electoral convocar a elecciones del Concejo Cantonal de Suscal en un plazo máximo de 90 días desde la publicación."
    , funcionesAsociadas := ["plazoMaximoConvocatoriaDT2", "convocatoriaEnPlazoDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_administracion_canar_hasta_eleccion_dt1 :
    administradorProvisionalDT1 false = .municipioCanar ∧
    administradorProvisionalDT1 true = .municipioSuscal := by
  exact ⟨rfl, rfl⟩

theorem thm_plazo_maximo_90_dias_dt2 :
    ∀ (d : Dias), d.valor > 90 → convocatoriaEnPlazoDT2 true d = false := by
  intro d hd
  unfold convocatoriaEnPlazoDT2 plazoMaximoConvocatoriaDT2
  simp [Nat.not_le_of_gt hd]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    creacionCantonValidaArt1 .canar "Suscal" = true ∧
    jurisdiccionValidaArt2 .jurisdiccionPreviaParroquiaSuscal = true ∧
    jurisdiccionValidaArt2 .otroAmbito = false ∧
    limiteCantonalValidoArt3 .limitesPreviosParroquiaSuscal = true ∧
    limiteCantonalValidoArt3 .otraDelimitacion = false ∧
    percibeRecursosArt4 .leyGeneralVigenteCantones true = true ∧
    administradorProvisionalDT1 false = .municipioCanar ∧
    -- DT2 fronteras exactas: 89 / 90 / 91 días
    convocatoriaEnPlazoDT2 true ⟨89⟩ = true ∧
    convocatoriaEnPlazoDT2 true ⟨90⟩ = true ∧
    convocatoriaEnPlazoDT2 true ⟨91⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonSuscal
