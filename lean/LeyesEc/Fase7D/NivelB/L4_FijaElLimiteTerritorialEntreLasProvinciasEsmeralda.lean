import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_FijaElLimiteTerritorialEntreLasProvinciasEsmeralda

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley que Fija el Límite Territorial entre las Provincias Esmeraldas e Imbabura en la Zona Denominada Las Golondrinas**
(R.O. 999, Suplemento, 08-05-2017; 7/7 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_FijaElLimiteTerritorialEntreLasProvinciasEsmeralda

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-que-fija-el-limite-territorial-entre-las-provincias-esmeralda"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 20170508
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaLimiteNorte where
  | imbabura
  | esmeraldas
  | pichincha
  deriving DecidableEq, Repr, BEq

inductive CriterioLinderacionArt2 where
  | unidadLinderacion
  | coordenadaGeografica
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Incorporación de Las Golondrinas a la provincia de Imbabura y al cantón Cotacachi
def perteneceJurisdiccionLasGolondrinasArt1 (prov : ProvinciaLimiteNorte) (cantonEsCotacachi : Bool) : Bool :=
  match prov with
  | .imbabura => cantonEsCotacachi
  | .esmeraldas => false
  | .pichincha => false

-- Art. 2: Límite Este-Oeste (río Llurimaguas/Naranjal, divisoria Jordán/Guayllabamba, río Agua Clara,
-- río Guayllabamba) y regla de prevalencia en caso de divergencia
def criterioPrevalenteEnDivergenciaArt2 (unidadEsLaCoordenada : Bool) : CriterioLinderacionArt2 :=
  if unidadEsLaCoordenada then .coordenadaGeografica
  else .unidadLinderacion

def verticeTripartitoResueltoArt2 (resueltoDiferendoEsmeraldasPichincha : Bool) : Bool :=
  resueltoDiferendoEsmeraldasPichincha

-- Disposición Transitoria Primera: traspaso de organismos a Imbabura/Cotacachi, estabilidad y continuidad
def transicionInstitucionalValidaDT1
    (pasoAImbaburaCotacachi transfirioRecursos garantizoEstabilidad garantizoServicios : Bool) : Bool :=
  pasoAImbaburaCotacachi && transfirioRecursos && garantizoEstabilidad && garantizoServicios

-- Disposición Transitoria Segunda: plazo de 60 días para que el INEC entregue información al Ministerio de Finanzas
def plazoInecDiasDT2 : Dias := ⟨60⟩

def entregaInfoInecEnPlazoDT2 (diasDesdePublicacion : Dias) (esINEC : Bool) : Bool :=
  esINEC && decide (diasDesdePublicacion.valor ≤ plazoInecDiasDT2.valor)

-- Disposición Reformatoria Primera: reforma Art. 1 Decreto Legislativo de 13-09-1852 (límite Imbabura con Eloy Alfaro y Quinindé)
def reformaLimiteImbaburaAplicaArt2DR1 (colindaEloyAlfaroOQuinindeConCotacachi : Bool) : Bool :=
  colindaEloyAlfaroOQuinindeConCotacachi

-- Disposición Reformatoria Segunda: reforma Art. 1 Decreto No. 112 de 08-06-1967 (límite Quinindé con Imbabura)
def reformaLimiteQuinindeAplicaArt2DR2 (colindaRosaZarateOMalimpiaConImbabura : Bool) : Bool :=
  colindaRosaZarateOMalimpiaConImbabura

-- Disposición Final Única: vigencia desde publicación en R.O. (2017-05-08)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨2017, 5, 8⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Incorporación de la zona denominada Las Golondrinas a la jurisdicción de la provincia de Imbabura y del cantón Cotacachi."
    , funcionesAsociadas := ["perteneceJurisdiccionLasGolondrinasArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Fijación del límite Este-Oeste entre Esmeraldas e Imbabura (río Llurimaguas/Naranjal, divisoria Jordán-Guayllabamba, río Agua Clara, río Guayllabamba) con prevalencia de accidentes sobre coordenadas salvo cuando la unidad es coordenada."
    , funcionesAsociadas := ["criterioPrevalenteEnDivergenciaArt2", "verticeTripartitoResueltoArt2"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Traspaso de organismos públicos a Imbabura y Cotacachi, transferencia de recursos, estabilidad de servidores públicos y continuidad de servicios."
    , funcionesAsociadas := ["transicionInstitucionalValidaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días desde la publicación para que el INEC proporcione información al Ministerio de Finanzas conforme al Art. 193 COOTAD."
    , funcionesAsociadas := ["plazoInecDiasDT2", "entregaInfoInecEnPlazoDT2"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Incorporación al Art. 1 del Decreto Legislativo de 13-09-1852 fijando el límite de Imbabura con Eloy Alfaro y Quinindé según el Art. 2."
    , funcionesAsociadas := ["reformaLimiteImbaburaAplicaArt2DR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Incorporación al Art. 1 del Decreto No. 112 (creación de Quinindé) fijando su límite con Imbabura en Rosa Zárate y Malimpia según el Art. 2."
    , funcionesAsociadas := ["reformaLimiteQuinindeAplicaArt2DR2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (8 de mayo de 2017)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_esmeraldas_excluida_jurisdiccion_art1 :
    ∀ (cotacachi : Bool),
      perteneceJurisdiccionLasGolondrinasArt1 .esmeraldas cotacachi = false := by
  intro cotacachi
  rfl

theorem thm_inec_fuera_de_60_dias_incumple_dt2 :
    ∀ (d : Dias) (esInec : Bool),
      d.valor > 60 →
      entregaInfoInecEnPlazoDT2 d esInec = false := by
  intro d esInec hd
  unfold entregaInfoInecEnPlazoDT2 plazoInecDiasDT2
  cases esInec with
  | false => rfl
  | true => simp [Nat.not_le_of_gt hd]

theorem thm_estabilidad_o_servicio_faltante_invalida_dt1 :
    ∀ (p t e : Bool),
      transicionInstitucionalValidaDT1 p t e false = false := by
  intro p t e
  cases p <;> cases t <;> cases e <;> rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    perteneceJurisdiccionLasGolondrinasArt1 .imbabura true = true ∧
    perteneceJurisdiccionLasGolondrinasArt1 .esmeraldas true = false ∧
    criterioPrevalenteEnDivergenciaArt2 false = .unidadLinderacion ∧
    criterioPrevalenteEnDivergenciaArt2 true = .coordenadaGeografica ∧
    verticeTripartitoResueltoArt2 true = true ∧
    transicionInstitucionalValidaDT1 true true true true = true ∧
    entregaInfoInecEnPlazoDT2 ⟨59⟩ true = true ∧
    entregaInfoInecEnPlazoDT2 ⟨60⟩ true = true ∧
    entregaInfoInecEnPlazoDT2 ⟨61⟩ true = false ∧
    reformaLimiteImbaburaAplicaArt2DR1 true = true ∧
    reformaLimiteQuinindeAplicaArt2DR2 true = true ∧
    leyVigenteEnFechaDFU ⟨2017, 5, 7⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2017, 5, 8⟩ = true ∧
    leyVigenteEnFechaDFU ⟨2017, 5, 9⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_FijaElLimiteTerritorialEntreLasProvinciasEsmeralda
