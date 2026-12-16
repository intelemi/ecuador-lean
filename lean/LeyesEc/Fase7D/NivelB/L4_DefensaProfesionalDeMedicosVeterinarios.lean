import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_DefensaProfesionalDeMedicosVeterinarios

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Defensa Profesional de Médicos Veterinarios**
(R.O. Suplemento 356, 6 de noviembre de 1961; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_DefensaProfesionalDeMedicosVeterinarios

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-defensa-profesional-de-medicos-veterinarios"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 19611106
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

inductive OrigenTituloArt1 where
  | universidadEcuatorianaLegal
  | universidadExtranjeraConRegimenLegal
  | sinTituloValido
  deriving DecidableEq, Repr, BEq

inductive ModalidadTituloArt2 where
  | presencialUniversitario
  | porCorrespondencia
  | honorifico
  deriving DecidableEq, Repr, BEq

inductive ActividadExtranjeroArt3 where
  | ejercicioGeneral
  | docenciaContratada
  | asesoramientoTecnicoContratado
  deriving DecidableEq, Repr, BEq

inductive TipoServicioVeterinarioArt4 where
  | oficial
  | semioficial
  | privado
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

-- Art. 1: habilitación por título nacional o sujeción extranjera
def habilitadoParaEjercerArt1 (origen : OrigenTituloArt1) (cumpleRegimenExtranjero : Bool) : Bool :=
  match origen with
  | .universidadEcuatorianaLegal => true
  | .universidadExtranjeraConRegimenLegal => cumpleRegimenExtranjero
  | .sinTituloValido => false

-- Art. 2: exclusión de títulos por correspondencia y honoríficos
def tituloAceptadoParaEjercicioArt2 (modalidad : ModalidadTituloArt2) : Bool :=
  match modalidad with
  | .presencialUniversitario => true
  | .porCorrespondencia | .honorifico => false

-- Art. 3: excepción al inc. 2 del Art. 1 para docencia o asesoramiento técnico
def exceptuadoRegimenExtranjeroArt3 (act : ActividadExtranjeroArt3) (contratado : Bool) : Bool :=
  contratado &&
  match act with
  | .docenciaContratada | .asesoramientoTecnicoContratado => true
  | .ejercicioGeneral => false

-- Art. 4: jefaturas oficiales o semioficiales reservadas a ecuatorianos, salvo especialistas asesores
def puedeSerJefeServicioArt4
    (servicio : TipoServicioVeterinarioArt4)
    (esEcuatoriano especialistaAsesorContratado : Bool) : Bool :=
  match servicio with
  | .privado => true
  | .oficial | .semioficial => esEcuatoriano || especialistaAsesorContratado

-- Art. 5: servicio obligatorio de cámaras/centros en zonas ganaderas y 1 veterinario por capital provincial
def minimoVeterinariosPorCapitalProvincialArt5 : Nat := 1

def cumpleServiciosVeterinariosObligatoriosArt5
    (zonaGanaderaImportante tieneServicioEntidadAgricola : Bool)
    (veterinariosGratuitosCapital : Nat) : Bool :=
  let okAgricola := if zonaGanaderaImportante then tieneServicioEntidadAgricola else true
  okAgricola && decide (minimoVeterinariosPorCapitalProvincialArt5 ≤ veterinariosGratuitosCapital)

-- Disposición Final Única: codificación Art. 137 Ley de Régimen Administrativo (06-11-1961)
def fechaPublicacionCodificacionDFU : Nat := 19611106

def codificacionVigenteDFU (fechaConsulta : Nat) (usaNuevaEnumeracion : Bool) : Bool :=
  decide (fechaPublicacionCodificacionDFU ≤ fechaConsulta) && usaNuevaEnumeracion

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Exige título de universidad ecuatoriana para ejercer como médico veterinario y sujeta a graduados en el exterior a la ley, tratados y estatutos."
    , funcionesAsociadas := ["habilitadoParaEjercerArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Prohíbe aceptar títulos o diplomas por correspondencia y declara inválidos para el ejercicio profesional los títulos honoríficos."
    , funcionesAsociadas := ["tituloAceptadoParaEjercicioArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_derrotable
    , resumen := "Exceptúa de la sujeción del inciso segundo del Art. 1 a profesionales extranjeros contratados para docencia o asesoramiento técnico."
    , funcionesAsociadas := ["exceptuadoRegimenExtranjeroArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_derrotable
    , resumen := "Reserva la jefatura de servicios veterinarios oficiales o semioficiales a ecuatorianos, salvo médicos extranjeros especialistas contratados como asesores técnicos."
    , funcionesAsociadas := ["puedeSerJefeServicioArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Obliga a cámaras y centros agrícolas en zonas ganaderas a mantener servicio veterinario y al Ministro de Fomento a mantener al menos 1 médico veterinario gratuito por capital provincial."
    , funcionesAsociadas := ["minimoVeterinariosPorCapitalProvincialArt5", "cumpleServiciosVeterinariosObligatoriosArt5"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Dispone la publicación de la codificación en el Registro Oficial conforme al Art. 137 de la Ley de Régimen Administrativo y el uso de su nueva enumeración."
    , funcionesAsociadas := ["fechaPublicacionCodificacionDFU", "codificacionVigenteDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_correspondencia_y_honorificos_invalidos_art2 :
    tituloAceptadoParaEjercicioArt2 .porCorrespondencia = false ∧
    tituloAceptadoParaEjercicioArt2 .honorifico = false := by
  exact ⟨rfl, rfl⟩

theorem thm_cero_veterinarios_incumple_art5 :
    ∀ (zg ts : Bool), cumpleServiciosVeterinariosObligatoriosArt5 zg ts 0 = false := by
  intro zg ts
  unfold cumpleServiciosVeterinariosObligatoriosArt5 minimoVeterinariosPorCapitalProvincialArt5
  cases zg <;> simp

theorem thm_vigencia_codificacion_dfu :
    ∀ (f : Nat), f < fechaPublicacionCodificacionDFU → codificacionVigenteDFU f true = false := by
  intro f hf
  unfold codificacionVigenteDFU
  simp [Nat.not_le_of_gt hf]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    habilitadoParaEjercerArt1 .universidadEcuatorianaLegal false = true ∧
    habilitadoParaEjercerArt1 .universidadExtranjeraConRegimenLegal true = true ∧
    habilitadoParaEjercerArt1 .universidadExtranjeraConRegimenLegal false = false ∧
    tituloAceptadoParaEjercicioArt2 .presencialUniversitario = true ∧
    exceptuadoRegimenExtranjeroArt3 .docenciaContratada true = true ∧
    exceptuadoRegimenExtranjeroArt3 .ejercicioGeneral true = false ∧
    puedeSerJefeServicioArt4 .oficial true false = true ∧
    puedeSerJefeServicioArt4 .oficial false false = false ∧
    puedeSerJefeServicioArt4 .oficial false true = true ∧
    -- Art. 5 fronteras exactas: 0 / 1 / 2 veterinarios por capital provincial
    cumpleServiciosVeterinariosObligatoriosArt5 true true 0 = false ∧
    cumpleServiciosVeterinariosObligatoriosArt5 true true 1 = true ∧
    cumpleServiciosVeterinariosObligatoriosArt5 true true 2 = true ∧
    -- DFU fronteras exactas: 19611105 / 19611106 / 19611107
    codificacionVigenteDFU 19611105 true = false ∧
    codificacionVigenteDFU 19611106 true = true ∧
    codificacionVigenteDFU 19611107 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_DefensaProfesionalDeMedicosVeterinarios
