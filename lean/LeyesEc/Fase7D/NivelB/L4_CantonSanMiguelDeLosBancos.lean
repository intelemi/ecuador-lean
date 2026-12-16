import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CantonSanMiguelDeLosBancos

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Creación del Cantón San Miguel de los Bancos**
(Registro Oficial No. 622 de 14 de marzo de 1991; 10/10 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CantonSanMiguelDeLosBancos

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (10/10 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-canton-san-miguel-de-los-bancos"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 10
  , fechaVigenciaDesde := 19910314
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-5-innum-1"
  , "art-5-innum-2"
  , "art-5-innum-3"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ParroquiaCantonArt2 where
  | sanMiguelDeLosBancos
  | mindo
  | pedroVicenteMaldonado
  | creadaPosteriormente
  deriving DecidableEq, Repr, BEq

inductive LinderoCardinalArt3 where
  | norteRioGuayllabambaPachijalTandayapa
  | esteTandayapaCerroElCastilloMindoVerdeChico
  | surCordilleraNambilloSaloyaMulauteBlanco
  | oesteRioBlancoIngaSaladoGuayllabamba
  deriving DecidableEq, Repr, BEq

inductive CriterioLinderoArt4 where
  | accidenteGeografico
  | coordenadaGeografica
  deriving DecidableEq, Repr, BEq

inductive RecintoExcluidoArt5Innum2 where
  | valleHermoso
  | cristobalColon
  | florDelValle
  | elTriunfo
  | chiguilpe
  | sanVicente
  | coopSantaMarianitaDeJesus
  | elSabalo
  | elDescanso
  | coop4DeFebrero
  | nuevaEsperanza
  | elCristal
  deriving DecidableEq, Repr, BEq

inductive SectorIntegradoArt5Innum3 where
  | veintinueveDeSeptiembre
  | cuatroDeNoviembre
  | buenaEsperanza
  | coopGrupoCatorce
  | diezDeAgosto
  | coopRioCaoni
  deriving DecidableEq, Repr, BEq

inductive AutoridadTransitoriaDT2 where
  | concejoQuitoYProvinciaPichincha
  | autoridadesElectasSanMiguelBancos
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def provinciaPertenenciaArt1 : String := "Pichincha"

def cabeceraCantonalArt1 (parroquia : ParroquiaCantonArt2) : Bool :=
  match parroquia with
  | .sanMiguelDeLosBancos => true
  | _ => false

def perteneceJurisdiccionCantonalArt2 (_p : ParroquiaCantonArt2) : Bool :=
  true

def linderoValidoArt3 (_l : LinderoCardinalArt3) (enPerimetroCerrado : Bool) : Bool :=
  enPerimetroCerrado

def criterioPrevalenteLinderoArt4 (existeAccidenteGeografico : Bool) : CriterioLinderoArt4 :=
  if existeAccidenteGeografico then .accidenteGeografico else .coordenadaGeografica

def derechoAsignacionesCantonalesArt5 (esCantonCreado : Bool) (_asignacionEspecial : Bool) : Bool :=
  esCantonCreado

def pasaASantoDomingoValleHermosoArt5Innum1
    (dentroPoligono17Puntos : Bool) (esSectorValleHermoso : Bool) : Bool :=
  dentroPoligono17Puntos && esSectorValleHermoso

def excluidoSanMiguelPasaSantoDomingoArt5Innum2 (_r : RecintoExcluidoArt5Innum2) : Bool :=
  true

def mantieneIntegracionCantonalArt5Innum3
    (_s : SectorIntegradoArt5Innum3) (conformeLeyCreacion : Bool) : Bool :=
  conformeLeyCreacion

def plazoConvocatoriaEleccionesDT1 : Dias := ⟨90⟩

def convocatoriaEleccionesEnPlazoDT1 (diasDesdeVigencia : Dias) (esTSE : Bool) : Bool :=
  esTSE && decide (diasDesdeVigencia.valor ≤ plazoConvocatoriaEleccionesDT1.valor)

def autoridadCompetenteGestionDT2 (autoridadesNuevasPosesionadas : Bool) : AutoridadTransitoriaDT2 :=
  if autoridadesNuevasPosesionadas then .autoridadesElectasSanMiguelBancos
  else .concejoQuitoYProvinciaPichincha

-- ============================================================================
-- 4. Clasificación exhaustiva 10/10
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del cantón San Miguel de los Bancos en Pichincha con cabecera cantonal en la parroquia homónima."
    , funcionesAsociadas := ["provinciaPertenenciaArt1", "cabeceraCantonalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción político-administrativa integrada por San Miguel de los Bancos, Mindo, Pedro Vicente Maldonado y las que se crearen."
    , funcionesAsociadas := ["perteneceJurisdiccionCantonalArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Delimitación geográfica cardinal Norte, Este, Sur y Oeste del cantón."
    , funcionesAsociadas := ["linderoValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Regla de prevalencia de accidentes geográficos sobre coordenadas, salvo cuando la coordenada sea única referencia."
    , funcionesAsociadas := ["criterioPrevalenteLinderoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Derecho del nuevo cantón a asignaciones legales ordinarias y especiales."
    , funcionesAsociadas := ["derechoAsignacionesCantonalesArt5"] }
  , { unidadId := "art-5-innum-1"
    , categoria := .regla_determinista
    , resumen := "Agregación parcial del sector Valle Hermoso al cantón Santo Domingo de los Colorados dentro de polígono de 17 puntos."
    , funcionesAsociadas := ["pasaASantoDomingoValleHermosoArt5Innum1"] }
  , { unidadId := "art-5-innum-2"
    , categoria := .regla_determinista
    , resumen := "Exclusión de doce recintos nominales que pasan a pertenecer al cantón Santo Domingo de los Colorados."
    , funcionesAsociadas := ["excluidoSanMiguelPasaSantoDomingoArt5Innum2"] }
  , { unidadId := "art-5-innum-3"
    , categoria := .regla_determinista
    , resumen := "Continuidad de seis sectores/recintos integrados a San Miguel de los Bancos y Puerto Quito conforme a sus leyes de creación."
    , funcionesAsociadas := ["mantieneIntegracionCantonalArt5Innum3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Convocatoria a elecciones cantonales por el Tribunal Supremo Electoral en el plazo de 90 días desde la vigencia."
    , funcionesAsociadas := ["plazoConvocatoriaEleccionesDT1", "convocatoriaEleccionesEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad administrativa, fiscal y municipal a cargo de Quito y Pichincha hasta la posesión de autoridades propias."
    , funcionesAsociadas := ["autoridadCompetenteGestionDT2"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_accidente_prevalece_art4 :
    criterioPrevalenteLinderoArt4 true = .accidenteGeografico := by
  rfl

theorem thm_todos_recintos_innum2_excluidos :
    ∀ (r : RecintoExcluidoArt5Innum2),
      excluidoSanMiguelPasaSantoDomingoArt5Innum2 r = true := by
  intro r
  rfl

theorem thm_elecciones_fuera_plazo_90_rechazadas_dt1 :
    ∀ (d : Dias) (esTSE : Bool),
      d.valor > 90 →
      convocatoriaEleccionesEnPlazoDT1 d esTSE = false := by
  intro d esTSE hd
  unfold convocatoriaEleccionesEnPlazoDT1 plazoConvocatoriaEleccionesDT1
  cases esTSE <;> simp
  omega

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    provinciaPertenenciaArt1 = "Pichincha" ∧
    cabeceraCantonalArt1 .sanMiguelDeLosBancos = true ∧
    cabeceraCantonalArt1 .mindo = false ∧
    perteneceJurisdiccionCantonalArt2 .pedroVicenteMaldonado = true ∧
    linderoValidoArt3 .norteRioGuayllabambaPachijalTandayapa true = true ∧
    criterioPrevalenteLinderoArt4 true = .accidenteGeografico ∧
    criterioPrevalenteLinderoArt4 false = .coordenadaGeografica ∧
    derechoAsignacionesCantonalesArt5 true true = true ∧
    pasaASantoDomingoValleHermosoArt5Innum1 true true = true ∧
    excluidoSanMiguelPasaSantoDomingoArt5Innum2 .valleHermoso = true ∧
    mantieneIntegracionCantonalArt5Innum3 .coopRioCaoni true = true ∧
    -- Frontera exacta 90 días: 89 / 90 / 91
    convocatoriaEleccionesEnPlazoDT1 ⟨89⟩ true = true ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨90⟩ true = true ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨91⟩ true = false ∧
    convocatoriaEleccionesEnPlazoDT1 ⟨90⟩ false = false ∧
    autoridadCompetenteGestionDT2 false = .concejoQuitoYProvinciaPichincha ∧
    autoridadCompetenteGestionDT2 true = .autoridadesElectasSanMiguelBancos := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CantonSanMiguelDeLosBancos
