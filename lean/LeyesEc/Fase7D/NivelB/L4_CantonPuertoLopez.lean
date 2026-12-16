import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonPuertoLopez

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Cantón Puerto López**
(R.O. 516, 31 de agosto de 1994; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonPuertoLopez

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-puerto-lopez"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19940831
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
  | manabi
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive ParroquiaArt2 where
  | puertoLopez
  | machalilla
  | futuraCreada
  | ajenaJurisdiccion
  deriving DecidableEq, Repr, BEq

inductive SectorCardinalArt3 where
  | norte
  | este
  | sur
  | oeste
  deriving DecidableEq, Repr, BEq

inductive FuenteRentasArt4 where
  | cuentaProgramaDesarrolloManabi
  | fondoDesarrolloSeccional
  | fuenteAjena
  deriving DecidableEq, Repr, BEq

inductive EnteAdministradorDT1 where
  | municipalidadJipijapa
  | municipioPuertoLopez
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

def cabeceraCantonalArt1 : String := "Puerto López"

def creacionCantonValidaArt1 (prov : ProvinciaArt1) (cabecera : String) : Bool :=
  prov == .manabi && cabecera == cabeceraCantonalArt1

def parroquiaEnJurisdiccionArt2 (parr : ParroquiaArt2) : Bool :=
  match parr with
  | .puertoLopez | .machalilla | .futuraCreada => true
  | .ajenaJurisdiccion => false

def totalPuntosLinderacionArt3 : Nat := 22

def puntoLinderoValidoArt3 (sector : SectorCardinalArt3) (punto : Nat) : Bool :=
  match sector with
  | .norte | .este | .sur | .oeste =>
    decide (1 ≤ punto && punto ≤ totalPuntosLinderacionArt3)

def distribucionRecursosArt4
    (esMinisterioFinanzas : Bool) (fuente : FuenteRentasArt4) : Bool :=
  match fuente with
  | .cuentaProgramaDesarrolloManabi => esMinisterioFinanzas
  | .fondoDesarrolloSeccional => true
  | .fuenteAjena => false

def administradorProvisionalDT1 (eleccionesEfectuadas : Bool) : EnteAdministradorDT1 :=
  if eleccionesEfectuadas then .municipioPuertoLopez else .municipalidadJipijapa

def diasEsperaConvocatoriaDT2 : Dias := ⟨90⟩

def habilitadaConvocatoriaEleccionesDT2 (esTSE : Bool) (diasDesdePublicacion : Dias) : Bool :=
  esTSE && decide (diasDesdePublicacion.valor ≥ diasEsperaConvocatoriaDT2.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Crea el cantón Puerto López en la provincia de Manabí con cabecera cantonal en la ciudad de Puerto López."
    , funcionesAsociadas := ["cabeceraCantonalArt1", "creacionCantonValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Integra la jurisdicción político-administrativa con las parroquias Puerto López, Machalilla y las que posteriormente se crearen."
    , funcionesAsociadas := ["parroquiaEnJurisdiccionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Delimita los sectores Norte, Este, Sur y Oeste del cantón Puerto López mediante 22 puntos geográficos."
    , funcionesAsociadas := ["totalPuntosLinderacionArt3", "puntoLinderoValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Asigna la distribución ministerial de recursos de la Cuenta Programa de Desarrollo Integral de Manabí y las rentas del Fondo de Desarrollo Seccional."
    , funcionesAsociadas := ["distribucionRecursosArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Mantiene la administración provisional a cargo de la Municipalidad de Jipijapa mientras no se efectúen las elecciones."
    , funcionesAsociadas := ["administradorProvisionalDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Dispone que el Tribunal Supremo Electoral convoque a elecciones del nuevo consejo cantonal a partir de 90 días desde la publicación en el Registro Oficial."
    , funcionesAsociadas := ["diasEsperaConvocatoriaDT2", "habilitadaConvocatoriaEleccionesDT2"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_administracion_jipijapa_hasta_eleccion_dt1 :
    administradorProvisionalDT1 false = .municipalidadJipijapa ∧
    administradorProvisionalDT1 true = .municipioPuertoLopez := by
  exact ⟨rfl, rfl⟩

theorem thm_convocatoria_desde_90_dias_dt2 :
    ∀ (d : Dias), d.valor < 90 → habilitadaConvocatoriaEleccionesDT2 true d = false := by
  intro d hd
  unfold habilitadaConvocatoriaEleccionesDT2 diasEsperaConvocatoriaDT2
  simp [Nat.not_le_of_gt hd]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    creacionCantonValidaArt1 .manabi "Puerto López" = true ∧
    parroquiaEnJurisdiccionArt2 .machalilla = true ∧
    parroquiaEnJurisdiccionArt2 .ajenaJurisdiccion = false ∧
    -- Art. 3 fronteras exactas: 0/1/2 y 21/22/23
    puntoLinderoValidoArt3 .norte 0 = false ∧
    puntoLinderoValidoArt3 .norte 1 = true ∧
    puntoLinderoValidoArt3 .este 2 = true ∧
    puntoLinderoValidoArt3 .sur 21 = true ∧
    puntoLinderoValidoArt3 .oeste 22 = true ∧
    puntoLinderoValidoArt3 .oeste 23 = false ∧
    distribucionRecursosArt4 true .cuentaProgramaDesarrolloManabi = true ∧
    distribucionRecursosArt4 false .cuentaProgramaDesarrolloManabi = false ∧
    distribucionRecursosArt4 false .fondoDesarrolloSeccional = true ∧
    administradorProvisionalDT1 false = .municipalidadJipijapa ∧
    -- DT2 fronteras exactas: 89/90/91 días
    habilitadaConvocatoriaEleccionesDT2 true ⟨89⟩ = false ∧
    habilitadaConvocatoriaEleccionesDT2 true ⟨90⟩ = true ∧
    habilitadaConvocatoriaEleccionesDT2 true ⟨91⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonPuertoLopez
