import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CamarasDeMineriaDelEcuador

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Cámaras de Minería del Ecuador**
(R.O. 132, 20 de febrero de 1989; 8/8 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CamarasDeMineriaDelEcuador

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (8/8 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-camaras-de-mineria-del-ecuador"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 8
  , fechaVigenciaDesde := 19890220
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ViaAfiliacionMineraArt5 where
  | conformaCamaraCantonal
  | afiliacionDirectaCamaraMasCercana
  | noDedicadoActividadMinera
  deriving DecidableEq, Repr, BEq

inductive RepresentanteDirectorioNacionalArt6 where
  | delegadoCamaraCantonal
  | representantePequenosMinerosYArtesanales
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def domicilioCamaraNacionalArt1 : String := "Quito"

def camaraCantonalValidaArt1 (autonomaConPersoneria afiliadaANacional : Bool) : Bool :=
  autonomaConPersoneria && afiliadaANacional

def minimoMiembrosCamaraCantonalArt5 : Nat := 10

def viaAfiliacionCantonalArt5 (numPersonasMineras : Nat) (dedicadosMineria : Bool) : ViaAfiliacionMineraArt5 :=
  if !dedicadosMineria then .noDedicadoActividadMinera
  else if numPersonasMineras ≥ minimoMiembrosCamaraCantonalArt5 then .conformaCamaraCantonal
  else .afiliacionDirectaCamaraMasCercana

def integraDirectorioNacionalArt6 (r : RepresentanteDirectorioNacionalArt6) (elegidoSegunEstatuto : Bool) : Bool :=
  match r with
  | .delegadoCamaraCantonal => true
  | .representantePequenosMinerosYArtesanales => elegidoSegunEstatuto

def plazoOrganizacionEstatutoAniosDTU : Anios := ⟨1⟩

def organizacionEstatutoEnPlazoDTU (aniosDesdeExpedicion : Anios) (esCamaraMineriaQuito : Bool) : Bool :=
  esCamaraMineriaQuito && decide (aniosDesdeExpedicion.valor ≤ plazoOrganizacionEstatutoAniosDTU.valor)

def leyVigenteEspecialPrevalenteDFU (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 8/8
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación de Cámaras Cantonales autónomas con afiliación obligatoria a la Cámara Nacional de Minería domiciliada en Quito."
    , funcionesAsociadas := ["domicilioCamaraNacionalArt1", "camaraCantonalValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Artículo declarado inconstitucional sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Artículo declarado inconstitucional sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .no_operativa
    , resumen := "Artículo con estado inconstitucional en el corpus vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Mínimo de 10 personas dedicadas a minería para conformar cámara cantonal; caso contrario afiliación a la más cercana."
    , funcionesAsociadas := ["minimoMiembrosCamaraCantonalArt5", "viaAfiliacionCantonalArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Integración del Directorio Nacional con representantes cantonales y uno de pequeños mineros y mineros artesanales."
    , funcionesAsociadas := ["integraDirectorioNacionalArt6"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 1 año para que la Cámara de Minería de Quito organice el Estatuto nacional."
    , funcionesAsociadas := ["plazoOrganizacionEstatutoAniosDTU", "organizacionEstatutoEnPlazoDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde publicación en el Registro Oficial y prevalencia especial."
    , funcionesAsociadas := ["leyVigenteEspecialPrevalenteDFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_menos_de_10_afiliacion_cercana_art5 :
    ∀ (n : Nat),
      n < 10 →
      viaAfiliacionCantonalArt5 n true = .afiliacionDirectaCamaraMasCercana := by
  intro n hn
  unfold viaAfiliacionCantonalArt5 minimoMiembrosCamaraCantonalArt5
  have h1 : ¬(n ≥ 10) := by omega
  simp [h1]

theorem thm_estatuto_fuera_1_anio_rechazado_dtu :
    ∀ (a : Anios) (q : Bool),
      a.valor > 1 →
      organizacionEstatutoEnPlazoDTU a q = false := by
  intro a q ha
  unfold organizacionEstatutoEnPlazoDTU plazoOrganizacionEstatutoAniosDTU
  cases q <;> simp
  omega

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    domicilioCamaraNacionalArt1 = "Quito" ∧
    camaraCantonalValidaArt1 true true = true ∧
    camaraCantonalValidaArt1 true false = false ∧
    -- Frontera exacta 10 miembros Art. 5: 9 / 10 / 11
    viaAfiliacionCantonalArt5 9 true = .afiliacionDirectaCamaraMasCercana ∧
    viaAfiliacionCantonalArt5 10 true = .conformaCamaraCantonal ∧
    viaAfiliacionCantonalArt5 11 true = .conformaCamaraCantonal ∧
    viaAfiliacionCantonalArt5 15 false = .noDedicadoActividadMinera ∧
    integraDirectorioNacionalArt6 .delegadoCamaraCantonal false = true ∧
    integraDirectorioNacionalArt6 .representantePequenosMinerosYArtesanales true = true ∧
    integraDirectorioNacionalArt6 .representantePequenosMinerosYArtesanales false = false ∧
    -- Frontera exacta 1 año DTU: 0 / 1 / 2
    organizacionEstatutoEnPlazoDTU ⟨0⟩ true = true ∧
    organizacionEstatutoEnPlazoDTU ⟨1⟩ true = true ∧
    organizacionEstatutoEnPlazoDTU ⟨2⟩ true = false ∧
    leyVigenteEspecialPrevalenteDFU true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteEspecialPrevalenteDFU true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CamarasDeMineriaDelEcuador
