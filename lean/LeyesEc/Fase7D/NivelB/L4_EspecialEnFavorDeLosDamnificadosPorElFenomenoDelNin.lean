import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EspecialEnFavorDeLosDamnificadosPorElFenomenoDelNin

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Especial en Favor de los Damnificados por el Fenómeno del Niño**
(R.O. 279, 19-03-1998; 4/4 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 4 unidades oficiales (`art-1` a `art-3`, `disposicion-final-unica`).
- Modela la desaduanización excepcional a nombre de la Dirección Nacional de Defensa Civil en un término no mayor
  a 8 días para mercadería de donación detenida en aduanas (decomiso o abandono) y la prohibición de comercialización
  interna o reexportación (Art. 1), el remate inmediato de bienes no susceptibles de uso personal para adquirir alimentos
  y medicinas (Art. 2), la aplicación ante ingreso fraudulento durante el Decreto de Emergencia Nacional (Art. 3)
  y la vigencia desde la promulgación (DF Única).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EspecialEnFavorDeLosDamnificadosPorElFenomenoDelNin

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (4/4 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 4
  , fechaVigenciaDesde := 19980319
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio aduanero y de emergencia
-- ============================================================================

inductive EstadoAduaneroMercaderia where
  | decomisoAdministrativoOJudicial
  | abandonoExpresoOTacito
  | otroRegimenNormal
  deriving DecidableEq, Repr, BEq

inductive DestinoMercaderiaDonada where
  | distribucionPoblacionAfectada
  | comercializacionMercadoInterno
  | reexportacionExterior
  deriving DecidableEq, Repr, BEq

inductive DestinoFondosRemate where
  | alimentosYMedicinasAfectados
  | otroGasto
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Desaduanización excepcional en término ≤ 8 días para Defensa Civil; prohibida venta/reexportación
def terminoMaximoDesaduanizacionDiasArt1 : Dias := ⟨8⟩

def procedeDesaduanizacionExcepcionalArt1
    (esDonacionDamnificadosNino : Bool)
    (estado : EstadoAduaneroMercaderia)
    (diasDesdeVigencia : Dias)
    (destino : DestinoMercaderiaDonada) : Bool :=
  esDonacionDamnificadosNino &&
  (estado != .otroRegimenNormal) &&
  decide (diasDesdeVigencia.valor ≤ terminoMaximoDesaduanizacionDiasArt1.valor) &&
  (destino == .distribucionPoblacionAfectada)

-- Art. 2: Remate inmediato por Defensa Civil si no es de uso personal; destino exclusivo alimentos y medicinas
def remateYCompraValidosArt2
    (susceptibleUsoPersonal : Bool) (rematadaPorDefensaCivil : Bool)
    (destinoFondos : DestinoFondosRemate) : Bool :=
  !susceptibleUsoPersonal &&
  rematadaPorDefensaCivil &&
  (destinoFondos == .alimentosYMedicinasAfectados)

-- Art. 3: Aplicación en casos de ingreso fraudulento mientras esté vigente el Decreto de Emergencia Nacional
def aplicaPorIngresoFraudulentoArt3
    (detectadoIngresoFraudulento decretoEmergenciaVigente : Bool) : Bool :=
  detectadoIngresoFraudulento && decretoEmergenciaVigente

-- Disposición Final Única: Vigencia desde su promulgación
def leyVigenteDesdePromulgacionDFU (promulgada : Bool) (fechaActual fechaPromulgacion : Dias) : Bool :=
  promulgada && decide (fechaPromulgacion.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 4/4
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Desaduanización excepcional en ≤ 8 días a nombre de Defensa Civil de donaciones en decomiso o abandono; prohibida comercialización o reexportación."
    , funcionesAsociadas := ["terminoMaximoDesaduanizacionDiasArt1", "procedeDesaduanizacionExcepcionalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Remate inmediato por Defensa Civil de mercadería no apta para uso personal, destinando el producto a alimentos y medicinas."
    , funcionesAsociadas := ["remateYCompraValidosArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Extensión de la Ley ante detección de ingreso fraudulento de supuestas donaciones durante la vigencia de la Emergencia Nacional."
    , funcionesAsociadas := ["aplicaPorIngresoFraudulentoArt3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley desde su promulgación."
    , funcionesAsociadas := ["leyVigenteDesdePromulgacionDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_prohibida_comercializacion_o_reexportacion_art1 :
    ∀ (est : EstadoAduaneroMercaderia) (d : Dias) (dest : DestinoMercaderiaDonada),
      dest ≠ .distribucionPoblacionAfectada →
      procedeDesaduanizacionExcepcionalArt1 true est d dest = false := by
  intro est d dest hdest
  cases dest with
  | distribucionPoblacionAfectada => exact False.elim (hdest rfl)
  | comercializacionMercadoInterno =>
    unfold procedeDesaduanizacionExcepcionalArt1
    have hc : (DestinoMercaderiaDonada.comercializacionMercadoInterno == DestinoMercaderiaDonada.distribucionPoblacionAfectada) = false := rfl
    simp [hc]
  | reexportacionExterior =>
    unfold procedeDesaduanizacionExcepcionalArt1
    have hc : (DestinoMercaderiaDonada.reexportacionExterior == DestinoMercaderiaDonada.distribucionPoblacionAfectada) = false := rfl
    simp [hc]

theorem thm_fuera_de_8_dias_no_procede_desaduanizacion_art1 :
    ∀ (est : EstadoAduaneroMercaderia) (d : Dias),
      8 < d.valor →
      procedeDesaduanizacionExcepcionalArt1 true est d .distribucionPoblacionAfectada = false := by
  intro est d hd
  unfold procedeDesaduanizacionExcepcionalArt1 terminoMaximoDesaduanizacionDiasArt1
  have hn : ¬(d.valor ≤ 8) := Nat.not_le.mpr hd
  simp [hn]

theorem thm_sin_emergencia_vigente_no_aplica_art3 :
    ∀ (fraud : Bool),
      aplicaPorIngresoFraudulentoArt3 fraud false = false := by
  intro fraud
  cases fraud <;> rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    procedeDesaduanizacionExcepcionalArt1 true .decomisoAdministrativoOJudicial ⟨7⟩ .distribucionPoblacionAfectada = true ∧
    procedeDesaduanizacionExcepcionalArt1 true .abandonoExpresoOTacito ⟨8⟩ .distribucionPoblacionAfectada = true ∧
    procedeDesaduanizacionExcepcionalArt1 true .abandonoExpresoOTacito ⟨9⟩ .distribucionPoblacionAfectada = false ∧
    procedeDesaduanizacionExcepcionalArt1 true .decomisoAdministrativoOJudicial ⟨5⟩ .comercializacionMercadoInterno = false ∧
    remateYCompraValidosArt2 false true .alimentosYMedicinasAfectados = true ∧
    remateYCompraValidosArt2 true true .alimentosYMedicinasAfectados = false ∧
    remateYCompraValidosArt2 false true .otroGasto = false ∧
    aplicaPorIngresoFraudulentoArt3 true true = true ∧
    aplicaPorIngresoFraudulentoArt3 true false = false ∧
    leyVigenteDesdePromulgacionDFU true ⟨9⟩ ⟨10⟩ = false ∧
    leyVigenteDesdePromulgacionDFU true ⟨10⟩ ⟨10⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EspecialEnFavorDeLosDamnificadosPorElFenomenoDelNin
