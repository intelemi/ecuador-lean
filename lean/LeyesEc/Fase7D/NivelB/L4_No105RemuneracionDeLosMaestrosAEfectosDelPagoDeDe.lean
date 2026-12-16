import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_No105RemuneracionDeLosMaestrosAEfectosDelPagoDeDe

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley No. 105 (Remuneración de los Maestros a efectos del pago de decimotercero y cuarto sueldos y derecho a éstos de los servidores públicos)**
(R.O. 361, 04-11-1982; 5/5 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 5 unidades oficiales (`art-1` a `art-3`, `disposicion-transitoria-unica`, `disposicion-final-unica`).
- Modela la base de cálculo del 13º y 14º sueldos de docentes sobre sueldo básico más funcional (Art. 1),
  el derecho de los servidores del servicio civil a 13º y 14º sueldos bajo el Art. 94 (95) del Código del Trabajo (Art. 2),
  la derogatoria expresa de los Decretos Supremos 2555 y 2719 (Art. 3), la excepción presupuestaria de 1982
  por encima del límite del 10 % de la LOAFYC (DT Única) y la vigencia desde la promulgación (DF Única).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_No105RemuneracionDeLosMaestrosAEfectosDelPagoDeDe

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (5/5 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-no-105-remuneracion-de-los-maestros-a-efectos-del-pago-de-de"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 5
  , fechaVigenciaDesde := 19821104
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio magisterial, servicio civil y presupuestario
-- ============================================================================

inductive SectorProfesor where
  | fiscal
  | municipal
  | particular
  deriving DecidableEq, Repr, BEq

inductive DecretoSupremoDerogado where
  | ds2555_1964
  | ds2719_1965
  | otroDecretoVigente
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Cálculo de 13º y 14º sueldos de profesores sobre remuneración total (sueldo básico + funcional)
def baseCalculoDecimosProfesorArt1
    (_sector : SectorProfesor) (sueldoBasico sueldoFuncional : CentavosUSD) : CentavosUSD :=
  ⟨sueldoBasico.valor + sueldoFuncional.valor⟩

-- Art. 2: Servidores del servicio civil tienen derecho a 13º y 14º sueldos computados según Art. 94 (95) CT
def articuloCodigoTrabajoReferidoArt2 : Nat := 94

def tieneDerechoDecimosServidorCivilArt2
    (ocupaPuestoServicioCivil : Bool) (articuloComputoCT : Nat) : Bool :=
  ocupaPuestoServicioCivil &&
  (decide (articuloComputoCT = articuloCodigoTrabajoReferidoArt2) || decide (articuloComputoCT = 95))

-- Art. 3: Derogatoria expresa de Decretos Supremos 2555 (1964) y 2719 (1965)
def decretoVigenteTrasArt3 (ds : DecretoSupremoDerogado) : Bool :=
  match ds with
  | .ds2555_1964 => false
  | .ds2719_1965 => false
  | .otroDecretoVigente => true

-- Disposición Transitoria Única: En 1982 el Ministerio de Finanzas puede superar el tope de 10 % LOAFYC
def anioExcepcionPresupuestariaDTU : Nat := 1982
def topeGeneralLOAFYCBpsDTU : PuntosBase := ⟨1000⟩ -- 10 %

def incrementoPresupuestarioPermitidoDTU
    (anio : Nat) (porcentajeIncrementoBps : PuntosBase) (necesarioParaCumplirLey : Bool) : Bool :=
  if !necesarioParaCumplirLey then
    decide (porcentajeIncrementoBps.valor ≤ topeGeneralLOAFYCBpsDTU.valor)
  else if anio == anioExcepcionPresupuestariaDTU then
    true
  else
    decide (porcentajeIncrementoBps.valor ≤ topeGeneralLOAFYCBpsDTU.valor)

-- Disposición Final Única: Vigencia a partir de la fecha de promulgación
def leyVigenteDesdePromulgacionDFU (promulgada : Bool) (fechaActual fechaPromulgacion : Dias) : Bool :=
  promulgada && decide (fechaPromulgacion.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 5/5
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Cálculo de decimotercero y decimocuarto sueldos para profesores fiscales, municipales y particulares sobre sueldo básico más funcional."
    , funcionesAsociadas := ["baseCalculoDecimosProfesorArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Derecho de los servidores de servicio civil a decimotercero y decimocuarto sueldos computados conforme al Art. 94 (95) del Código del Trabajo."
    , funcionesAsociadas := ["articuloCodigoTrabajoReferidoArt2", "tieneDerechoDecimosServidorCivilArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa de los Decretos Supremos No. 2555 de 1964 y No. 2719 de 1965."
    , funcionesAsociadas := ["decretoVigenteTrasArt3"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Autorización excepcional al Ministerio de Finanzas en 1982 para incrementar el PGE por encima del 10 % previsto en la LOAFYC."
    , funcionesAsociadas := ["anioExcepcionPresupuestariaDTU", "topeGeneralLOAFYCBpsDTU", "incrementoPresupuestarioPermitidoDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia del Decreto a partir de la fecha de su promulgación."
    , funcionesAsociadas := ["leyVigenteDesdePromulgacionDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_base_calculo_incluye_basico_y_funcional :
    ∀ (s : SectorProfesor) (b f : CentavosUSD),
      (baseCalculoDecimosProfesorArt1 s b f).valor = b.valor + f.valor := by
  intro s b f
  rfl

theorem thm_excepcion_1982_permite_superar_tope_10pct :
    ∀ (bps : PuntosBase),
      incrementoPresupuestarioPermitidoDTU 1982 bps true = true := by
  intro bps
  rfl

theorem thm_otro_anio_sujeto_a_tope_10pct :
    ∀ (bps : PuntosBase),
      incrementoPresupuestarioPermitidoDTU 1983 bps true = true ↔ bps.valor ≤ 1000 := by
  intro bps
  unfold incrementoPresupuestarioPermitidoDTU anioExcepcionPresupuestariaDTU topeGeneralLOAFYCBpsDTU
  simp

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    baseCalculoDecimosProfesorArt1 .fiscal ⟨40000⟩ ⟨15000⟩ = ⟨55000⟩ ∧
    tieneDerechoDecimosServidorCivilArt2 true 93 = false ∧
    tieneDerechoDecimosServidorCivilArt2 true 94 = true ∧
    tieneDerechoDecimosServidorCivilArt2 true 95 = true ∧
    tieneDerechoDecimosServidorCivilArt2 true 96 = false ∧
    decretoVigenteTrasArt3 .ds2555_1964 = false ∧
    decretoVigenteTrasArt3 .ds2719_1965 = false ∧
    decretoVigenteTrasArt3 .otroDecretoVigente = true ∧
    incrementoPresupuestarioPermitidoDTU 1981 ⟨1001⟩ true = false ∧
    incrementoPresupuestarioPermitidoDTU 1982 ⟨1500⟩ true = true ∧
    incrementoPresupuestarioPermitidoDTU 1983 ⟨999⟩ true = true ∧
    incrementoPresupuestarioPermitidoDTU 1983 ⟨1000⟩ true = true ∧
    incrementoPresupuestarioPermitidoDTU 1983 ⟨1001⟩ true = false ∧
    leyVigenteDesdePromulgacionDFU true ⟨9⟩ ⟨10⟩ = false ∧
    leyVigenteDesdePromulgacionDFU true ⟨10⟩ ⟨10⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_No105RemuneracionDeLosMaestrosAEfectosDelPagoDeDe
