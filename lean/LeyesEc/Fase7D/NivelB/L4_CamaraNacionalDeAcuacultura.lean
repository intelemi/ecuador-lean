import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CamaraNacionalDeAcuacultura

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de la Cámara Nacional de Acuacultura**
(R.O. 251, 11-08-1993; 9/9 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CamaraNacionalDeAcuacultura

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (9/9 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-la-camara-nacional-de-acuacultura"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 9
  , fechaVigenciaDesde := 19930811
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "art-7"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ActividadAcuicolaArt2 where
  | criaEspeciesBioacuaticas
  | cultivoEspeciesBioacuaticas
  | procesamientoEspeciesBioacuaticas
  | comercializacionInternaExterna
  | actividadConexaAcuicola
  | actividadAjenaNoBioacuatica
  deriving DecidableEq, Repr, BEq

inductive BeneficioAfiliadoArt4 where
  | asistenciaEducativaYCapacitacion
  | informacionMercadoPreciosCalidad
  | asesoriaRecursosNaturalesEcologia
  | representacionAnteEstadoYExterior
  | certificadoDedicacionNormalActividad
  | otrosSimilares
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def domicilioPrincipalArt1 : String := "Guayaquil"

def caracteristicasCreacionArt1 (personeriaPropia domicilioGuayaquil : Bool) : Bool :=
  personeriaPropia && domicilioGuayaquil

def integraCamaraAcuaculturaArt2 (act : ActividadAcuicolaArt2) : Bool :=
  match act with
  | .actividadAjenaNoBioacuatica => false
  | _ => true

def puedeAfiliarseCamaraArt3 (act : ActividadAcuicolaArt2) (solicitaAfiliacion : Bool) : Bool :=
  integraCamaraAcuaculturaArt2 act && solicitaAfiliacion

def gozaBeneficioAfiliadoArt4 (afiliadoVigente : Bool) (_b : BeneficioAfiliadoArt4) : Bool :=
  afiliadoVigente

def provinciasMinimasFundacionArt5 : Nat := 3

def cumpleFundadoresProvinciasArt5 (numProvinciasRepresentadas : Nat) (existenAcuacultores : Bool) : Bool :=
  existenAcuacultores && decide (numProvinciasRepresentadas ≥ provinciasMinimasFundacionArt5)

def numeroVicepresidentesSubrogantesArt6 : Nat := 2

def gobernanzaValidaArt6 (tieneAsambleaNacional tieneDirectorioProvincial tienePresidente : Bool)
    (numVicepresidentes : Nat) : Bool :=
  tieneAsambleaNacional && tieneDirectorioProvincial && tienePresidente &&
  decide (numVicepresidentes == numeroVicepresidentesSubrogantesArt6)

def equiparadaCamarasProduccionArt7 (esCamaraNacionalAcuacultura : Bool) : Bool :=
  esCamaraNacionalAcuacultura

def plazoAsambleaFundacionalDTU : Dias := ⟨90⟩

def convocatoriaAsambleaEnPlazoDTU (diasDesdeVigencia : Dias) (esCamaraCamaronesGuayas : Bool) : Bool :=
  esCamaraCamaronesGuayas && decide (diasDesdeVigencia.valor ≤ plazoAsambleaFundacionalDTU.valor)

def leyVigenteEspecialPrevalenteDFU (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 9/9
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación de la Cámara Nacional de Acuacultura con personería jurídica propia, domicilio en Guayaquil y filiales."
    , funcionesAsociadas := ["domicilioPrincipalArt1", "caracteristicasCreacionArt1"] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Ámbito subjetivo: personas naturales y jurídicas en cría, cultivo, procesamiento, comercialización bioacuática y conexas."
    , funcionesAsociadas := ["integraCamaraAcuaculturaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Facultad de afiliación a la Cámara para quienes ejerzan las actividades del artículo 2."
    , funcionesAsociadas := ["puedeAfiliarseCamaraArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Derechos y beneficios de los afiliados: capacitación, información de mercado, asesoría ambiental, representación y certificaciones."
    , funcionesAsociadas := ["gozaBeneficioAfiliadoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Requisito fundacional de representación de al menos tres provincias con acuacultores."
    , funcionesAsociadas := ["provinciasMinimasFundacionArt5", "cumpleFundadoresProvinciasArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Estructura orgánica: Asamblea Nacional, Directorio representativo, Presidente representante legal y dos vicepresidentes subrogantes."
    , funcionesAsociadas := ["numeroVicepresidentesSubrogantesArt6", "gobernanzaValidaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Equiparación de derechos y beneficios con las demás cámaras de la producción."
    , funcionesAsociadas := ["equiparadaCamarasProduccionArt7"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que la Cámara de Productores de Camarones del Guayas convoque a Asamblea fundacional."
    , funcionesAsociadas := ["plazoAsambleaFundacionalDTU", "convocatoriaAsambleaEnPlazoDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde publicación en Registro Oficial y prevalencia por carácter de ley especial."
    , funcionesAsociadas := ["leyVigenteEspecialPrevalenteDFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_actividad_ajena_no_afiliable_art3 :
    ∀ (sol : Bool),
      puedeAfiliarseCamaraArt3 .actividadAjenaNoBioacuatica sol = false := by
  intro sol
  rfl

theorem thm_menos_3_provincias_no_conforma_art5 :
    ∀ (p : Nat) (ex : Bool),
      p < 3 →
      cumpleFundadoresProvinciasArt5 p ex = false := by
  intro p ex hp
  unfold cumpleFundadoresProvinciasArt5 provinciasMinimasFundacionArt5
  cases ex <;> simp
  omega

theorem thm_convocatoria_fuera_90_dias_rechazada_dtu :
    ∀ (d : Dias) (cam : Bool),
      d.valor > 90 →
      convocatoriaAsambleaEnPlazoDTU d cam = false := by
  intro d cam hd
  unfold convocatoriaAsambleaEnPlazoDTU plazoAsambleaFundacionalDTU
  cases cam <;> simp
  omega

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    domicilioPrincipalArt1 = "Guayaquil" ∧
    caracteristicasCreacionArt1 true true = true ∧
    integraCamaraAcuaculturaArt2 .cultivoEspeciesBioacuaticas = true ∧
    integraCamaraAcuaculturaArt2 .actividadAjenaNoBioacuatica = false ∧
    puedeAfiliarseCamaraArt3 .procesamientoEspeciesBioacuaticas true = true ∧
    gozaBeneficioAfiliadoArt4 true .certificadoDedicacionNormalActividad = true ∧
    -- Frontera 3 provincias Art. 5: 2 / 3 / 4
    cumpleFundadoresProvinciasArt5 2 true = false ∧
    cumpleFundadoresProvinciasArt5 3 true = true ∧
    cumpleFundadoresProvinciasArt5 4 true = true ∧
    -- Frontera 2 vicepresidentes Art. 6: 1 / 2 / 3
    gobernanzaValidaArt6 true true true 1 = false ∧
    gobernanzaValidaArt6 true true true 2 = true ∧
    gobernanzaValidaArt6 true true true 3 = false ∧
    equiparadaCamarasProduccionArt7 true = true ∧
    -- Frontera 90 días DTU: 89 / 90 / 91
    convocatoriaAsambleaEnPlazoDTU ⟨89⟩ true = true ∧
    convocatoriaAsambleaEnPlazoDTU ⟨90⟩ true = true ∧
    convocatoriaAsambleaEnPlazoDTU ⟨91⟩ true = false ∧
    leyVigenteEspecialPrevalenteDFU true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteEspecialPrevalenteDFU true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CamaraNacionalDeAcuacultura
