import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CamaraNacionalDePesqueria

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de la Cámara Nacional de Pesquería**
(R.O. 239, 24 DE DICIEMBRE DE 2003; 8/8 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CamaraNacionalDePesqueria

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (8/8 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-la-camara-nacional-de-pesqueria"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 8
  , fechaVigenciaDesde := 20031224
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "disposicion-final-unica"
  , "anexo-objecion-parcial"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive PuertoOficinaArt1 where
  | guayaquilMatriz
  | mantaDescentralizada
  | puertoBolivarDescentralizada
  | esmeraldasDescentralizada
  | otroPuertoJustificado
  deriving DecidableEq, Repr, BEq

inductive FuenteRecursoCamaraArt3 where
  | cuotasAnualesAfiliados
  | aportesPublicosOPrivadosPesqueros
  | donacionesHerenciasLegados
  | otrosIngresosActividades
  deriving DecidableEq, Repr, BEq

inductive GremioExentoAfiliacionObligatoriaArt4 where
  | camaraNacionalAcuacultura
  | asociacionAtunerosEcuador
  | fenacopec
  | asociacionArmadoresArrastreros
  | asociacionArmadoresArtesanales
  | asociacionComerciantesPescadosMariscos
  | ninguno
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def domicilioPrincipalArt1 : String := "Guayaquil"

def institucionValidaArt1 (_p : PuertoOficinaArt1) (sinFinesLucro estatutosAprobadosMICIP : Bool) : Bool :=
  sinFinesLucro && estatutosAprobadosMICIP

def cumpleObjetivoEstrategicoArt2 (tecnologiasLimpiasNoContaminantes evitaPescaReservasNaturales : Bool) : Bool :=
  tecnologiasLimpiasNoContaminantes && evitaPescaReservasNaturales

def esRecursoValidoCamaraArt3 (_f : FuenteRecursoCamaraArt3) : Bool :=
  true

def requiereAfiliacionParaEjercerArt4 (g : GremioExentoAfiliacionObligatoriaArt4) : Bool :=
  match g with
  | .ninguno => false
  | _ => false

def puedeAfiliarseVoluntariamenteArt4 (ejerceActividadPesquera : Bool)
    (_g : GremioExentoAfiliacionObligatoriaArt4) : Bool :=
  ejerceActividadPesquera

def gozaBeneficiosAfiliadoArt5 (esAfiliadoVigente : Bool) : Bool :=
  esAfiliadoVigente

def duracionMandatoPresidenteAniosArt6 : Anios := ⟨2⟩
def plazoConvocatoriaEleccionDirectorioDiasArt6 : Dias := ⟨60⟩

def mandatoPresidenteValidoArt6 (aniosPeriodo : Anios) (elegidoPorDirectorio _esReelegido : Bool) : Bool :=
  elegidoPorDirectorio &&
  decide (aniosPeriodo.valor ≤ duracionMandatoPresidenteAniosArt6.valor)

def convocatoriaDirectorioEnPlazoArt6 (diasDesdeVigencia : Dias) (esMinistroComercioPesca : Bool) : Bool :=
  esMinistroComercioPesca &&
  decide (diasDesdeVigencia.valor ≤ plazoConvocatoriaEleccionDirectorioDiasArt6.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 8/8
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Naturaleza privada sin fines de lucro de la Cámara, domicilio principal en Guayaquil y oficinas en Manta, Puerto Bolívar y Esmeraldas."
    , funcionesAsociadas := ["domicilioPrincipalArt1", "institucionValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Objetivos de desarrollo pesquero, tecnologías limpias no contaminantes y abstención de pesca en reservas naturales."
    , funcionesAsociadas := ["cumpleObjetivoEstrategicoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Recursos patrimoniales de cuotas anuales, aportes, donaciones, herencias, legados y otros ingresos."
    , funcionesAsociadas := ["esRecursoValidoCamaraArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Afiliación voluntaria sin obligatoriedad gremial para ejercer actividades pesqueras."
    , funcionesAsociadas := ["requiereAfiliacionParaEjercerArt4", "puedeAfiliarseVoluntariamenteArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Beneficios de asistencia técnica, información de precios, asesoría ecológica y representación."
    , funcionesAsociadas := ["gozaBeneficiosAfiliadoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Gobierno por Junta General, Directorio Nacional y Presidente (período de 2 años reelegible); convocatoria ministerial en 60 días."
    , funcionesAsociadas := ["duracionMandatoPresidenteAniosArt6", "plazoConvocatoriaEleccionDirectorioDiasArt6", "mandatoPresidenteValidoArt6", "convocatoriaDirectorioEnPlazoArt6"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  , { unidadId := "anexo-objecion-parcial"
    , categoria := .no_operativa
    , resumen := "Texto histórico de objeción parcial presidencial sobre sede en Guayaquil y oficinas descentralizadas, ya consolidado en el artículo 1."
    , funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_afiliacion_no_obligatoria_art4 :
    ∀ (g : GremioExentoAfiliacionObligatoriaArt4),
      requiereAfiliacionParaEjercerArt4 g = false := by
  intro g
  cases g <;> rfl

theorem thm_convocatoria_fuera_60_dias_incumple_art6 :
    ∀ (d : Dias) (m : Bool),
      d.valor > 60 →
      convocatoriaDirectorioEnPlazoArt6 d m = false := by
  intro d m hd
  unfold convocatoriaDirectorioEnPlazoArt6 plazoConvocatoriaEleccionDirectorioDiasArt6
  cases m <;> simp
  omega

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    domicilioPrincipalArt1 = "Guayaquil" ∧
    institucionValidaArt1 .mantaDescentralizada true true = true ∧
    cumpleObjetivoEstrategicoArt2 true true = true ∧
    esRecursoValidoCamaraArt3 .cuotasAnualesAfiliados = true ∧
    requiereAfiliacionParaEjercerArt4 .fenacopec = false ∧
    puedeAfiliarseVoluntariamenteArt4 true .camaraNacionalAcuacultura = true ∧
    gozaBeneficiosAfiliadoArt5 true = true ∧
    -- Frontera exacta 2 años período Presidente Art. 6: 1 / 2 / 3
    mandatoPresidenteValidoArt6 ⟨1⟩ true true = true ∧
    mandatoPresidenteValidoArt6 ⟨2⟩ true true = true ∧
    mandatoPresidenteValidoArt6 ⟨3⟩ true true = false ∧
    -- Frontera exacta 60 días convocatoria Art. 6: 59 / 60 / 61
    convocatoriaDirectorioEnPlazoArt6 ⟨59⟩ true = true ∧
    convocatoriaDirectorioEnPlazoArt6 ⟨60⟩ true = true ∧
    convocatoriaDirectorioEnPlazoArt6 ⟨61⟩ true = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CamaraNacionalDePesqueria
