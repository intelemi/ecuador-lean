import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_PromocionYAuspicioDeLosEncuentrosSobreLiteraturaEc

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Promoción y Auspicio de los Encuentros sobre Literatura Ecuatoriana**
(R.O. 993, 22-07-1996; 4/4 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 4 unidades oficiales (`art-1` a `art-3`, `disposicion-final-unica`).
- Modela la organización trienal (`3` años) del Encuentro por la Universidad de Cuenca - Facultad de Filosofía, Letras
  y Ciencias de la Educación (Art. 1), el incremento presupuestario anual adicional e independiente del `1 %` (`100` bps)
  sin afectar a otras universidades (Art. 2), la afectación íntegra (`100 %`) en cuenta especial a los encuentros (Art. 3)
  y la vigencia y prevalencia especial desde el R.O. (DF Única).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_PromocionYAuspicioDeLosEncuentrosSobreLiteraturaEc

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (4/4 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-promocion-y-auspicio-de-los-encuentros-sobre-literatura-ec"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 4
  , fechaVigenciaDesde := 19960722
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio universitario y presupuestario
-- ============================================================================

inductive DependenciaOrganizadora where
  | facultadFilosofiaLetrasUCuenca
  | otraDependencia
  deriving DecidableEq, Repr, BEq

inductive DestinoCuentaEspecial where
  | encuentrosLiteraturaEcuatoriana
  | otroGastoUniversitario
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Organización cada 3 años por Universidad de Cuenca (Facultad de Filosofía, Letras y Ciencias de la Educación)
def periodicidadEncuentroAniosArt1 : Anios := ⟨3⟩

def encuentroLiteraturaValidoArt1
    (org : DependenciaOrganizadora) (aniosEntreEdiciones : Anios) : Bool :=
  (org == .facultadFilosofiaLetrasUCuenca) &&
  decide (aniosEntreEdiciones.valor = periodicidadEncuentroAniosArt1.valor)

-- Art. 2: Incremento anual del 1 % (100 bps) del presupuesto total, sin afectar a otras universidades
def tasaIncrementoPresupuestarioBpsArt2 : PuntosBase := ⟨100⟩ -- 1 %

def calcularIncrementoAnualPresupuestoArt2 (presupuestoTotalCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase presupuestoTotalCentavos.valor tasaIncrementoPresupuestarioBpsArt2⟩

def incrementoPresupuestarioValidoArt2
    (esAdicionalEIndependiente afectaOtrasUniversidades : Bool) : Bool :=
  esAdicionalEIndependiente && !afectaOtrasUniversidades

-- Art. 3: Cuenta especial destinada en su totalidad a financiar los encuentros del Art. 1
def asignacionCuentaEspecialValidaArt3
    (mantieneEnCuentaEspecial : Bool) (destino : DestinoCuentaEspecial) : Bool :=
  mantieneEnCuentaEspecial && (destino == .encuentrosLiteraturaEcuatoriana)

-- Disposición Final Única: Vigencia desde publicación en R.O. y prevalencia sobre leyes que se opongan
def leyVigenteYPrevalenteDFU
    (publicadaEnRO _existeNormaOpuesta : Bool) (fechaActual fechaPublicacionRO : Dias) : Bool :=
  publicadaEnRO &&
  decide (fechaPublicacionRO.valor ≤ fechaActual.valor) &&
  true

-- ============================================================================
-- 4. Clasificación exhaustiva 4/4
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Organización trienal (cada 3 años) del Encuentro sobre Literatura Ecuatoriana por la Facultad de Filosofía de la U. de Cuenca."
    , funcionesAsociadas := ["periodicidadEncuentroAniosArt1", "encuentroLiteraturaValidoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Incremento presupuestario anual adicional del 1 % para la Universidad de Cuenca sin afectar a las demás universidades."
    , funcionesAsociadas := ["tasaIncrementoPresupuestarioBpsArt2", "calcularIncrementoAnualPresupuestoArt2", "incrementoPresupuestarioValidoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Mantenimiento en cuenta especial destinada íntegramente a financiar los encuentros del Art. 1."
    , funcionesAsociadas := ["asignacionCuentaEspecialValidaArt3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia a partir de la publicación en el Registro Oficial y prevalencia sobre leyes que se opongan."
    , funcionesAsociadas := ["leyVigenteYPrevalenteDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_periodicidad_exacta_tres_anios :
    ∀ (org : DependenciaOrganizadora) (a : Anios),
      encuentroLiteraturaValidoArt1 org a = true →
      org = .facultadFilosofiaLetrasUCuenca ∧ a.valor = 3 := by
  intro org a h
  cases org with
  | facultadFilosofiaLetrasUCuenca =>
    unfold encuentroLiteraturaValidoArt1 periodicidadEncuentroAniosArt1 at h
    have hc : (DependenciaOrganizadora.facultadFilosofiaLetrasUCuenca == DependenciaOrganizadora.facultadFilosofiaLetrasUCuenca) = true := rfl
    simp [hc] at h
    exact ⟨rfl, h⟩
  | otraDependencia =>
    unfold encuentroLiteraturaValidoArt1 periodicidadEncuentroAniosArt1 at h
    have hc : (DependenciaOrganizadora.otraDependencia == DependenciaOrganizadora.facultadFilosofiaLetrasUCuenca) = false := rfl
    simp [hc] at h

theorem thm_incremento_1pct_monotono :
    ∀ (p1 p2 : CentavosUSD),
      p1.valor ≤ p2.valor →
      (calcularIncrementoAnualPresupuestoArt2 p1).valor ≤
      (calcularIncrementoAnualPresupuestoArt2 p2).valor := by
  intro p1 p2 h
  exact aplicarPuntosBase_monotono p1.valor p2.valor tasaIncrementoPresupuestarioBpsArt2 h

theorem thm_desvio_cuenta_especial_prohibido_art3 :
    ∀ (mant : Bool),
      asignacionCuentaEspecialValidaArt3 mant .otroGastoUniversitario = false := by
  intro mant
  cases mant <;> rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    encuentroLiteraturaValidoArt1 .facultadFilosofiaLetrasUCuenca ⟨2⟩ = false ∧
    encuentroLiteraturaValidoArt1 .facultadFilosofiaLetrasUCuenca ⟨3⟩ = true ∧
    encuentroLiteraturaValidoArt1 .facultadFilosofiaLetrasUCuenca ⟨4⟩ = false ∧
    calcularIncrementoAnualPresupuestoArt2 ⟨9999⟩ = ⟨99⟩ ∧
    calcularIncrementoAnualPresupuestoArt2 ⟨10000⟩ = ⟨100⟩ ∧
    calcularIncrementoAnualPresupuestoArt2 ⟨10100⟩ = ⟨101⟩ ∧
    incrementoPresupuestarioValidoArt2 true false = true ∧
    incrementoPresupuestarioValidoArt2 true true = false ∧
    asignacionCuentaEspecialValidaArt3 true .encuentrosLiteraturaEcuatoriana = true ∧
    asignacionCuentaEspecialValidaArt3 true .otroGastoUniversitario = false ∧
    leyVigenteYPrevalenteDFU true true ⟨9⟩ ⟨10⟩ = false ∧
    leyVigenteYPrevalenteDFU true true ⟨10⟩ ⟨10⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_PromocionYAuspicioDeLosEncuentrosSobreLiteraturaEc
