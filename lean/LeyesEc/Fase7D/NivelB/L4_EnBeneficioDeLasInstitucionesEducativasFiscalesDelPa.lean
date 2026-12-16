import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EnBeneficioDeLasInstitucionesEducativasFiscalesDelPa

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley en Beneficio de las Instituciones Educativas Fiscales del País**
(R.O. 852, Segundo Suplemento, 29 de diciembre de 1995; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EnBeneficioDeLasInstitucionesEducativasFiscalesDelPa

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-en-beneficio-de-las-instituciones-educativas-fiscales-del-pai"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19951229
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive EstadoBienMuebleArt1 where
  | declaradoObsoleto
  | dejadoDeUtilizarse
  | enUsoActivo
  deriving DecidableEq, Repr, BEq

inductive TipoBienArt3 where
  | vehiculo
  | maquina
  | equipoElectricoOElectronico
  | herramienta
  | otroBienEducativoUtil
  deriving DecidableEq, Repr, BEq

inductive DestinatarioEntregaArt3 where
  | institucionUrbanoMarginalORural
  | colegioTecnicoFiscal
  | institucionUrbanaConsolidada
  | entidadPrivada
  deriving DecidableEq, Repr, BEq

inductive NormaAfectadaArt5 where
  | ley60RO427Abril1981
  | otraNormaVigente
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

-- Art. 1: remisión anual de lista de bienes muebles obsoletos o sin uso
def debeRemitirseListaAnualArt1
    (entidadArt383LOAFYC : Bool) (estado : EstadoBienMuebleArt1) (frecuenciaAnual : Bool) : Bool :=
  entidadArt383LOAFYC &&
  frecuenciaAnual &&
  match estado with
  | .declaradoObsoleto | .dejadoDeUtilizarse => true
  | .enUsoActivo => false

-- Art. 2: selección y transferencia directa y gratuita al Ministerio de Educación
def procedeTransferenciaGratuitaArt2
    (seleccionadoPorMinisterio utilidadEducativaFiscal esDirectaYGratuita : Bool) : Bool :=
  seleccionadoPorMinisterio && utilidadEducativaFiscal && esDirectaYGratuita

-- Art. 3: distribución con preferencia urbano-marginal/rural; vehículos/máquinas/equipos/herramientas a colegios técnicos
def distribucionAdecuadaArt3 (bien : TipoBienArt3) (dest : DestinatarioEntregaArt3) : Bool :=
  match bien with
  | .vehiculo | .maquina | .equipoElectricoOElectronico | .herramienta =>
    dest == .colegioTecnicoFiscal
  | .otroBienEducativoUtil =>
    match dest with
    | .institucionUrbanoMarginalORural | .colegioTecnicoFiscal | .institucionUrbanaConsolidada => true
    | .entidadPrivada => false

-- Art. 4: no contabilización dentro del porcentaje constitucional asignado a educación
def seContabilizaEnPorcentajeEducacionArt4 (_valorBienCentavos : CentavosUSD) : Bool :=
  false

-- Art. 5: derogación expresa de la Ley No. 60 (R.O. 427 de abril de 1981)
def sigueVigenteTrasArt5 (norma : NormaAfectadaArt5) : Bool :=
  match norma with
  | .ley60RO427Abril1981 => false
  | .otraNormaVigente => true

-- Disposición Final Única: vigencia desde publicación R.O. (29-12-1995) y prevalencia
def fechaVigenciaRODFU : Nat := 19951229

def vigenteYPrevalenteDFU (fechaConsulta : Nat) (conEnfoquePrevalencia : Bool) : Bool :=
  decide (fechaVigenciaRODFU ≤ fechaConsulta) && conEnfoquePrevalencia

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Obliga a las entidades del sector público (Art. 383 LOAFYC) a remitir anualmente al Ministerio de Educación la lista de bienes muebles obsoletos o sin uso."
    , funcionesAsociadas := ["debeRemitirseListaAnualArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Autoriza al Ministerio de Educación seleccionar bienes útiles para instituciones educativas fiscales con transferencia directa y gratuita."
    , funcionesAsociadas := ["procedeTransferenciaGratuitaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Ordena entregar los bienes con preferencia a sectores urbano-marginales y rurales, destinando vehículos, máquinas, equipos y herramientas a colegios técnicos fiscales."
    , funcionesAsociadas := ["distribucionAdecuadaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Excluye el valor de los bienes transferidos del cómputo del porcentaje constitucional correspondiente al sector educación."
    , funcionesAsociadas := ["seContabilizaEnPorcentajeEducacionArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Deroga expresamente la Ley No. 60 publicada en el Registro Oficial No. 427 de abril de 1981."
    , funcionesAsociadas := ["sigueVigenteTrasArt5"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Dispone la vigencia de la Ley desde su publicación en el Registro Oficial (29-12-1995) y su prevalencia sobre las normas opuestas."
    , funcionesAsociadas := ["fechaVigenciaRODFU", "vigenteYPrevalenteDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_bienes_activos_excluidos_art1 :
    ∀ (ent an : Bool), debeRemitirseListaAnualArt1 ent .enUsoActivo an = false := by
  intro ent an
  cases ent <;> cases an <;> rfl

theorem thm_equipos_tecnicos_solo_colegios_tecnicos_art3 :
    ∀ (d : DestinatarioEntregaArt3),
      d ≠ .colegioTecnicoFiscal →
      distribucionAdecuadaArt3 .maquina d = false ∧
      distribucionAdecuadaArt3 .vehiculo d = false := by
  intro d hd
  cases d with
  | colegioTecnicoFiscal => exact False.elim (hd rfl)
  | institucionUrbanoMarginalORural => exact ⟨rfl, rfl⟩
  | institucionUrbanaConsolidada => exact ⟨rfl, rfl⟩
  | entidadPrivada => exact ⟨rfl, rfl⟩

theorem thm_valores_no_contabilizados_art4 :
    ∀ (v : CentavosUSD), seContabilizaEnPorcentajeEducacionArt4 v = false := by
  intro v
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    debeRemitirseListaAnualArt1 true .declaradoObsoleto true = true ∧
    procedeTransferenciaGratuitaArt2 true true true = true ∧
    distribucionAdecuadaArt3 .herramienta .colegioTecnicoFiscal = true ∧
    distribucionAdecuadaArt3 .otroBienEducativoUtil .institucionUrbanoMarginalORural = true ∧
    distribucionAdecuadaArt3 .otroBienEducativoUtil .entidadPrivada = false ∧
    seContabilizaEnPorcentajeEducacionArt4 ⟨100000⟩ = false ∧
    sigueVigenteTrasArt5 .ley60RO427Abril1981 = false ∧
    sigueVigenteTrasArt5 .otraNormaVigente = true ∧
    -- DFU fronteras exactas: 19951228 / 19951229 / 19951230
    vigenteYPrevalenteDFU 19951228 true = false ∧
    vigenteYPrevalenteDFU 19951229 true = true ∧
    vigenteYPrevalenteDFU 19951230 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EnBeneficioDeLasInstitucionesEducativasFiscalesDelPa
