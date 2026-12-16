import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_DonantesVoluntariosDeSangre

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Donantes Voluntarios de Sangre**
(R.O. 776, 29-06-1984; 5/5 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 5 unidades oficiales (`art-1` a `art-5`).
- Modela la institución obligatoria de grupos de donantes en educación superior y media y la edad mínima de 17 años
  con buena salud y antecedentes médicos favorables (Art. 1), los responsables de motivación y ejecución (Art. 2),
  el registro en Bancos de Sangre (Art. 3), la remisión de nóminas por los Rectores (Art. 4) y la vigencia desde el R.O. (Art. 5).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_DonantesVoluntariosDeSangre

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (5/5 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-donantes-voluntarios-de-sangre"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 5
  , fechaVigenciaDesde := 19840629
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  ]

-- ============================================================================
-- 2. Tipos de dominio educativo y sanitario
-- ============================================================================

inductive NivelEstablecimientoEducativo where
  | educacionSuperiorOficial
  | educacionSuperiorParticular
  | educacionMediaOficial
  | educacionMediaParticular
  | educacionBasicaInicial
  deriving DecidableEq, Repr, BEq

inductive ActorEjecutorDonacion where
  | directorProvincialEducacion
  | rectorUniversidadOPolitecnica
  | rectorColegio
  | profesor
  | padreDeFamilia
  | medicoEnfermeraTrabajadoraSocialPlantel
  | terceroAjeno
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Grupos de donantes en Educación Superior y Media; edad mínima 17 años y buena salud
def edadMinimaDonanteArt1 : Anios := ⟨17⟩

def debeInstituirGrupoDonantesArt1 (nivel : NivelEstablecimientoEducativo) : Bool :=
  match nivel with
  | .educacionBasicaInicial => false
  | _ => true

def puedeSerDonanteVoluntarioArt1
    (edad : Anios) (buenaSaludActual antecedentesMedicosAptos : Bool) : Bool :=
  decide (edadMinimaDonanteArt1.valor ≤ edad.valor) &&
  buenaSaludActual &&
  antecedentesMedicosAptos

-- Art. 2: Encargados de motivación, planificación y ejecución en educación comunitaria y participativa
def esEncargadoEjecucionDonacionArt2 (actor : ActorEjecutorDonacion) (siLoHubiereEnPlantel : Bool) : Bool :=
  match actor with
  | .terceroAjeno => false
  | .medicoEnfermeraTrabajadoraSocialPlantel => siLoHubiereEnPlantel
  | _ => true

-- Art. 3: Registro de Donantes Voluntarios de Sangre en Bancos de Sangre
def registroBancoSangreHabilitadoArt3 (esBancoDeSangre registroInstituido : Bool) : Bool :=
  esBancoDeSangre && registroInstituido

-- Art. 4: Remisión de nóminas por Rectores a los Bancos de Sangre para incorporación al registro
def procedeIncorporacionARegistroArt4
    (remitidoPorRector : Bool) (nivel : NivelEstablecimientoEducativo) : Bool :=
  remitidoPorRector && debeInstituirGrupoDonantesArt1 nivel

-- Art. 5: Vigencia a partir de la fecha de publicación en el Registro Oficial
def leyVigenteDesdeROArt5 (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacionRO.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 5/5
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Institución obligatoria de grupos de donantes voluntarios en educación superior y media; aptitud desde 17 años y buena salud."
    , funcionesAsociadas := ["edadMinimaDonanteArt1", "debeInstituirGrupoDonantesArt1", "puedeSerDonanteVoluntarioArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Asignación de motivación, planificación y ejecución a autoridades educativas, docentes, padres y personal de salud del plantel."
    , funcionesAsociadas := ["esEncargadoEjecucionDonacionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Obligación de los Bancos de Sangre de establecer el registro de Donantes Voluntarios de Sangre."
    , funcionesAsociadas := ["registroBancoSangreHabilitadoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Deber de los Rectores de universidades, politécnicas y colegios de remitir las nóminas al registro de los Bancos de Sangre."
    , funcionesAsociadas := ["procedeIncorporacionARegistroArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeROArt5"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_menor_17_no_habilitado_donante_art1 :
    ∀ (edad : Anios) (salud ant : Bool),
      edad.valor < 17 →
      puedeSerDonanteVoluntarioArt1 edad salud ant = false := by
  intro edad salud ant h
  unfold puedeSerDonanteVoluntarioArt1 edadMinimaDonanteArt1
  have hn : ¬(17 ≤ edad.valor) := Nat.not_le.mpr h
  simp [hn]

theorem thm_sin_buena_salud_no_dona_art1 :
    ∀ (edad : Anios) (ant : Bool),
      puedeSerDonanteVoluntarioArt1 edad false ant = false := by
  intro edad ant
  unfold puedeSerDonanteVoluntarioArt1
  simp

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    debeInstituirGrupoDonantesArt1 .educacionSuperiorOficial = true ∧
    debeInstituirGrupoDonantesArt1 .educacionMediaParticular = true ∧
    debeInstituirGrupoDonantesArt1 .educacionBasicaInicial = false ∧
    puedeSerDonanteVoluntarioArt1 ⟨16⟩ true true = false ∧
    puedeSerDonanteVoluntarioArt1 ⟨17⟩ true true = true ∧
    puedeSerDonanteVoluntarioArt1 ⟨18⟩ true true = true ∧
    esEncargadoEjecucionDonacionArt2 .rectorUniversidadOPolitecnica false = true ∧
    esEncargadoEjecucionDonacionArt2 .medicoEnfermeraTrabajadoraSocialPlantel false = false ∧
    esEncargadoEjecucionDonacionArt2 .medicoEnfermeraTrabajadoraSocialPlantel true = true ∧
    registroBancoSangreHabilitadoArt3 true true = true ∧
    procedeIncorporacionARegistroArt4 true .educacionMediaOficial = true ∧
    procedeIncorporacionARegistroArt4 true .educacionBasicaInicial = false ∧
    leyVigenteDesdeROArt5 true ⟨9⟩ ⟨10⟩ = false ∧
    leyVigenteDesdeROArt5 true ⟨10⟩ ⟨10⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_DonantesVoluntariosDeSangre
