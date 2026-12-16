import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_DefensaProfesionalDeOdontologosYMecanicosDentales

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Defensa Profesional de Odontólogos y Mecánicos Dentales**
(Suplemento del Registro Oficial No. 356 de 6 de noviembre de 1961; 7/7 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_DefensaProfesionalDeOdontologosYMecanicosDentales

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-defensa-profesional-de-odontologos-y-mecanicos-dentales"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19611106
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-5"
  , "art-6"
  , "art-7"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive OrigenTituloOdontologia where
  | universidadEcuatoriana
  | universidadExtranjeraRevalidado
  | universidadExtranjeraSinRevalidar
  | sinTitulo
  deriving DecidableEq, Repr, BEq

inductive LaborMecanicoDental where
  | trabajoMecanicoLaboratorio
  | atencionClinicaPaciente
  | atencionQuirurgicaPaciente
  deriving DecidableEq, Repr, BEq

inductive SancionOdontologoArt5 where
  | ninguna
  | suspensionTemporal (meses : Meses)
  | suspensionDefinitiva
  deriving DecidableEq, Repr, BEq

inductive AutoridadSancionadoraArt7 where
  | subdirectorInspectorZonaLitoral
  | inspectorTecnicoZonaCorrespondiente
  | otraAutoridadIncompetente
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Título nacional o extranjero legalmente revalidado en universidad ecuatoriana
def habilitadoEjercerOdontologiaArt1 (t : OrigenTituloOdontologia) : Bool :=
  match t with
  | .universidadEcuatoriana => true
  | .universidadExtranjeraRevalidado => true
  | .universidadExtranjeraSinRevalidar => false
  | .sinTitulo => false

-- Art. 2: Trabajos mecánicos de laboratorio permitidos; prohibida atención clínica o quirúrgica
def laborMecanicoPermitidaArt2 (confiadoPorOdontologo : Bool) (labor : LaborMecanicoDental) : Bool :=
  if !confiadoPorOdontologo then false
  else
    match labor with
    | .trabajoMecanicoLaboratorio => true
    | .atencionClinicaPaciente => false
    | .atencionQuirurgicaPaciente => false

-- Art. 3: Certificado de capacidad otorgado por Dirección General de Sanidad
def habilitadoMecanicoDentalArt3 (tieneCertificadoDireccionSanidad : Bool) : Bool :=
  tieneCertificadoDireccionSanidad

-- Art. 5: Amparo de ejercicio clandestino -> suspensión hasta 1 año (12 meses); reincidencia -> definitiva;
-- apelación ante Ministro de Previsión Social y Trabajo sin recurso ulterior
def maxSuspensionOdontologoMesesArt5 : Meses := ⟨12⟩

def sancionOdontologoAmparoArt5 (transgresion reincidente : Bool) (mesesPropuestos : Meses) : SancionOdontologoArt5 :=
  if !transgresion then .ninguna
  else if reincidente then .suspensionDefinitiva
  else
    let tope := min mesesPropuestos.valor maxSuspensionOdontologoMesesArt5.valor
    .suspensionTemporal ⟨tope⟩

def admiteRecursoTrasFalloMinistroArt5 (_apelacionResuelta : Bool) : Bool :=
  false

-- Art. 6: Mecánico dental transgresor -> multa 200 a 1000 sucres + cancelación certificado previa clausura;
-- reincidencia -> comiso de equipos e implementos
def multaMinSucresArt6 : Nat := 200
def multaMaxSucresArt6 : Nat := 1000

def multaEnRangoMecanicoArt6 (multaSucres : Nat) : Bool :=
  decide (multaMinSucresArt6 ≤ multaSucres && multaSucres ≤ multaMaxSucresArt6)

def procedeComisoEquiposArt6 (transgresion reincidente : Bool) : Bool :=
  transgresion && reincidente

-- Art. 7: Ejercicio ilegal odontología/mecánica dental -> trámite contravenciones de 4a clase;
-- competencia de Subdirector Inspector Técnico Zona Litoral o Inspectores Técnicos; apelación ante Director General
def claseContravencionTramiteArt7 : Nat := 4

def procedimientoSancionValidoArt7 (aut : AutoridadSancionadoraArt7) (claseTramite : Nat) : Bool :=
  let competente := match aut with
    | .subdirectorInspectorZonaLitoral => true
    | .inspectorTecnicoZonaCorrespondiente => true
    | .otraAutoridadIncompetente => false
  competente && decide (claseTramite == claseContravencionTramiteArt7)

def procedeApelacionDirectorGeneralArt7 (hayFalloInspector : Bool) : Bool :=
  hayFalloInspector

-- Disposición Final Única: publicación de la codificación en R.O. (1961-11-06)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨1961, 11, 6⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Prohibición de ejercer la Odontología sin título nacional o título extranjero revalidado legalmente en universidad ecuatoriana."
    , funcionesAsociadas := ["habilitadoEjercerOdontologiaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Autorización para confiar trabajos mecánicos de laboratorio a mecánicos dentales, prohibiendo en todo caso la atención clínica o quirúrgica."
    , funcionesAsociadas := ["laborMecanicoPermitidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Requisito de certificado de capacidad otorgado por la Dirección General de Sanidad para ejercer como mecánico dental."
    , funcionesAsociadas := ["habilitadoMecanicoDentalArt3"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Sanción al odontólogo que ampare ejercicio clandestino: suspensión hasta por 1 año (12 meses), suspensión definitiva en reincidencia y apelación en única instancia ante el Ministro."
    , funcionesAsociadas := ["maxSuspensionOdontologoMesesArt5", "sancionOdontologoAmparoArt5", "admiteRecursoTrasFalloMinistroArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Sanción a mecánicos dentales transgresores: multa de 200 a 1000 sucres, clausura y cancelación del certificado; comiso de equipos en caso de reincidencia."
    , funcionesAsociadas := ["multaMinSucresArt6", "multaMaxSucresArt6", "multaEnRangoMecanicoArt6", "procedeComisoEquiposArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Sanciones al ejercicio ilegal por Inspectores Técnicos de Sanidad bajo trámite de contravenciones de cuarta clase y apelación ante el Director General."
    , funcionesAsociadas := ["claseContravencionTramiteArt7", "procedeApelacionDirectorGeneralArt7", "procedimientoSancionValidoArt7"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Orden de publicación de la codificación en el Registro Oficial conforme al Art. 137 de la Ley de Régimen Administrativo (06-11-1961)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_mecanico_nunca_atencion_clinica_o_quirurgica_art2 :
    ∀ (b : Bool),
      laborMecanicoPermitidaArt2 b .atencionClinicaPaciente = false ∧
      laborMecanicoPermitidaArt2 b .atencionQuirurgicaPaciente = false := by
  intro b
  cases b <;> exact ⟨rfl, rfl⟩

theorem thm_suspension_temporal_acotada_12_meses_art5 :
    ∀ (m mOut : Meses),
      sancionOdontologoAmparoArt5 true false m = .suspensionTemporal mOut →
      mOut.valor ≤ 12 := by
  intro m mOut h
  unfold sancionOdontologoAmparoArt5 maxSuspensionOdontologoMesesArt5 at h
  simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte] at h
  cases h
  exact Nat.min_le_right m.valor 12

theorem thm_reincidencia_odontologo_siempre_definitiva_art5 :
    ∀ (m : Meses),
      sancionOdontologoAmparoArt5 true true m = .suspensionDefinitiva := by
  intro m
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    habilitadoEjercerOdontologiaArt1 .universidadEcuatoriana = true ∧
    habilitadoEjercerOdontologiaArt1 .universidadExtranjeraRevalidado = true ∧
    habilitadoEjercerOdontologiaArt1 .universidadExtranjeraSinRevalidar = false ∧
    laborMecanicoPermitidaArt2 true .trabajoMecanicoLaboratorio = true ∧
    laborMecanicoPermitidaArt2 true .atencionClinicaPaciente = false ∧
    habilitadoMecanicoDentalArt3 true = true ∧
    -- Art. 5 frontera 11/12/13 meses
    sancionOdontologoAmparoArt5 true false ⟨11⟩ = .suspensionTemporal ⟨11⟩ ∧
    sancionOdontologoAmparoArt5 true false ⟨12⟩ = .suspensionTemporal ⟨12⟩ ∧
    sancionOdontologoAmparoArt5 true false ⟨13⟩ = .suspensionTemporal ⟨12⟩ ∧
    sancionOdontologoAmparoArt5 true true ⟨6⟩ = .suspensionDefinitiva ∧
    admiteRecursoTrasFalloMinistroArt5 true = false ∧
    -- Art. 6 fronteras 199/200/201 y 999/1000/1001 sucres
    multaEnRangoMecanicoArt6 199 = false ∧
    multaEnRangoMecanicoArt6 200 = true ∧
    multaEnRangoMecanicoArt6 201 = true ∧
    multaEnRangoMecanicoArt6 999 = true ∧
    multaEnRangoMecanicoArt6 1000 = true ∧
    multaEnRangoMecanicoArt6 1001 = false ∧
    procedeComisoEquiposArt6 true true = true ∧
    -- Art. 7 fronteras clase 3/4/5
    procedimientoSancionValidoArt7 .subdirectorInspectorZonaLitoral 3 = false ∧
    procedimientoSancionValidoArt7 .subdirectorInspectorZonaLitoral 4 = true ∧
    procedimientoSancionValidoArt7 .subdirectorInspectorZonaLitoral 5 = false ∧
    procedeApelacionDirectorGeneralArt7 true = true ∧
    -- DFU
    leyVigenteEnFechaDFU ⟨1961, 11, 5⟩ = false ∧
    leyVigenteEnFechaDFU ⟨1961, 11, 6⟩ = true ∧
    leyVigenteEnFechaDFU ⟨1961, 11, 7⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_DefensaProfesionalDeOdontologosYMecanicosDentales
