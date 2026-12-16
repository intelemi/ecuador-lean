import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLosMedicosAnestesiologos

Formalización pura en Lean 4.36.0 (sin Mathlib, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Ejercicio Profesional de los Médicos Anestesiólogos**
(R.O. 676, 03-10-2002; 13/13 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 3 y Art. 10: ejercicio reservado al médico especialista; prohibida la aplicación
    simultánea de anestesia y cirugía por el mismo médico salvo urgencia en centro con `1` solo médico.
  - Art. 11: excepciones para médicos no especialistas en urgencia o limitación geográfica sin
    especialista, médicos en año rural en urgencia, y odontólogos/médicos en anestesia local/regional
    ordinaria sin riesgo grave.
  - Disposición Transitoria Única: plazo de `1` año desde la vigencia para registrar títulos previos.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLosMedicosAnestesiologos

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (13/13 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-ejercicio-profesional-de-los-medicos-anestesiologos"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 13
  , fechaVigenciaDesde := 20021003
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
  , "art-8"
  , "art-9"
  , "art-10"
  , "art-11"
  , "art-12"
  , "disposicion-transitoria-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive AmbitoAnestesiologiaArt2 where
  | induccionYEvaluacionPerioperatoria
  | proteccionOrganosVitales
  | dolorPostoperatorioOCronico
  | resucitacionCardiopulmonar
  deriving DecidableEq, Repr, BEq

inductive ModalidadEjercicioArt7 where
  | institucionalizado
  | independiente
  deriving DecidableEq, Repr, BEq

inductive PerfilNoEspecialistaArt11 where
  | medicoGeneralUrgenciaOLimitacionGeografica
  | medicoRuralEnUrgencia
  | medicoUOdontologoAnestesiaLocalRegional
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt11RiesgoGraveYAccesoGeografico : FormalisationBoundary :=
  { unidadId := "art-11"
  , conceptoIndeterminado :=
      "Limitaciones de acceso geográfico sin disponibilidad de especialista y ausencia de riesgo grave para la salud del paciente"
  , motivoAbstencion :=
      "La evaluación clínica del riesgo grave del procedimiento anestésico local/regional y la imposibilidad geográfica dependen de las circunstancias clínicas y territoriales del caso."
  , autoridadInterprete :=
      "Colegios de Médicos, Sociedad Ecuatoriana de Anestesiología y autoridad sanitaria competente"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def observaParametrosPracticaArt1 (observaParametrosExigidos : Bool) : Bool :=
  observaParametrosExigidos

def actividadEsAnestesiologiaArt2 (a : AmbitoAnestesiologiaArt2) : Bool :=
  match a with
  | .induccionYEvaluacionPerioperatoria => true
  | .proteccionOrganosVitales => true
  | .dolorPostoperatorioOCronico => true
  | .resucitacionCardiopulmonar => true

def habilitadoEjercicioEspecialistaArt3 (esEspecialistaAnestesiologia : Bool) : Bool :=
  esEspecialistaAnestesiologia

def tituloHabilitanteArt4 (tituloNacionalConEspecialidad tituloExtranjeroRevalidado : Bool) : Bool :=
  tituloNacionalConEspecialidad || tituloExtranjeroRevalidado

def tituloReconocidoLegalmenteArt5 (inscritoColegioMedico registradoMSP : Bool) : Bool :=
  inscritoColegioMedico && registradoMSP

def cumpleDerechosAnestesiologoArt6
    (calificadoSegunTitulo justaRemuneracion accesoDireccion elementosSeguridad : Bool) : Bool :=
  calificadoSegunTitulo && justaRemuneracion && accesoDireccion && elementosSeguridad

def honorariosValidosModalidadArt7 (m : ModalidadEjercicioArt7)
    (enRelacionDependencia baseTarifasSEA acuerdoPaciente : Bool) : Bool :=
  match m with
  | .institucionalizado => enRelacionDependencia
  | .independiente => baseTarifasSEA && acuerdoPaciente

def institucionCumpleDotacionYDireccionArt8
    (anestesiologosRegistrados directorAreaEcuatorianoEspecialista : Bool) : Bool :=
  anestesiologosRegistrados && directorAreaEcuatorianoEspecialista

def nombramientoPublicoValidoArt9 (concursoMerecimientosYOposicion : Bool) : Bool :=
  concursoMerecimientosYOposicion

def maxMedicosCentroExcepcionSimultaneaArt10 : Nat := 1

def puedeAplicarAnestesiaYCirugiaSimultaneaArt10
    (esUrgencia : Bool) (medicosDisponiblesEnCentro : Nat) : Bool :=
  esUrgencia && decide (medicosDisponiblesEnCentro == maxMedicosCentroExcepcionSimultaneaArt10)

def excepcionNoEspecialistaValidaArt11 (perfil : PerfilNoEspecialistaArt11)
    (sinEspecialistaDisponible esUrgencia implicaRiesgoGrave : Bool) : Bool :=
  match perfil with
  | .medicoGeneralUrgenciaOLimitacionGeografica => sinEspecialistaDisponible
  | .medicoRuralEnUrgencia => esUrgencia
  | .medicoUOdontologoAnestesiaLocalRegional => !implicaRiesgoGrave

def vigilanciaYDenunciaCumplidaArt12 (vigilaCumplimiento denunciaEjercicioIlegal : Bool) : Bool :=
  vigilaCumplimiento && denunciaEjercicioIlegal

def plazoRegistroPrevioAniosDTU : Anios := ⟨1⟩

def registroTransitorioEnPlazoDTU (aniosDesdeVigencia : Anios) (publicadaEnRO : Bool) : Bool :=
  publicadaEnRO && decide (aniosDesdeVigencia.valor ≤ plazoRegistroPrevioAniosDTU.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 13/13
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Carácter de acto médico de la Anestesiología y obligación de observar los parámetros exigidos para la práctica anestésica."
    , funcionesAsociadas := ["observaParametrosPracticaArt1"] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Definición legal de la Anestesiología y sus cuatro ámbitos clínicos (perioperatorio, órganos vitales, dolor y RCP)."
    , funcionesAsociadas := ["actividadEsAnestesiologiaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Autorización y responsabilidad exclusiva del médico especializado en Anestesiología."
    , funcionesAsociadas := ["habilitadoEjercicioEspecialistaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Requisitos de título nacional con especialidad o título extranjero revalidado conforme a la Ley de Educación Superior."
    , funcionesAsociadas := ["tituloHabilitanteArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Reconocimiento de títulos condicionado a inscripción en el Colegio Médico y registro en el Ministerio de Salud Pública."
    , funcionesAsociadas := ["tituloReconocidoLegalmenteArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Derechos laborales y profesionales del anestesiólogo (calificación, justa remuneración, cargos directivos y seguridad)."
    , funcionesAsociadas := ["cumpleDerechosAnestesiologoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Modalidades de ejercicio institucionalizado e independiente (tarifas SEA y acuerdo con paciente)."
    , funcionesAsociadas := ["honorariosValidosModalidadArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Obligación institucional de contar con anestesiólogos registrados y reserva de cargos directivos a especialistas ecuatorianos."
    , funcionesAsociadas := ["institucionCumpleDotacionYDireccionArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Provisión de cargos públicos mediante concurso público de merecimientos y oposición."
    , funcionesAsociadas := ["nombramientoPublicoValidoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de anestesia y cirugía simultánea por el mismo médico, derrotada solo por urgencia en centro con 1 médico."
    , funcionesAsociadas := ["puedeAplicarAnestesiaYCirugiaSimultaneaArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Excepciones habilitantes para médicos no especialistas, médicos rurales y odontólogos (anestesia local/regional sin riesgo grave)."
    , funcionesAsociadas := ["excepcionNoEspecialistaValidaArt11", "fronteraArt11RiesgoGraveYAccesoGeografico"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Vigilancia gremial y obligación de denunciar el ejercicio ilegal de la Anestesiología."
    , funcionesAsociadas := ["vigilanciaYDenunciaCumplidaArt12"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año para registro de títulos previos y entrada en vigencia desde publicación en el Registro Oficial."
    , funcionesAsociadas := ["registroTransitorioEnPlazoDTU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_simultaneidad_imposible_con_dos_o_mas_medicos_art10 :
    ∀ (u : Bool) (n : Nat),
      n ≠ 1 → puedeAplicarAnestesiaYCirugiaSimultaneaArt10 u n = false := by
  intro u n hn
  unfold puedeAplicarAnestesiaYCirugiaSimultaneaArt10 maxMedicosCentroExcepcionSimultaneaArt10
  simp [hn]

theorem thm_riesgo_grave_impide_anestesia_local_art11 :
    ∀ (s u : Bool),
      excepcionNoEspecialistaValidaArt11 .medicoUOdontologoAnestesiaLocalRegional s u true = false := by
  intro s u
  rfl

theorem thm_sin_registro_msp_titulo_no_reconocido_art5 :
    ∀ (col : Bool),
      tituloReconocidoLegalmenteArt5 col false = false := by
  intro col
  unfold tituloReconocidoLegalmenteArt5
  simp

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    observaParametrosPracticaArt1 true = true ∧
    actividadEsAnestesiologiaArt2 .resucitacionCardiopulmonar = true ∧
    habilitadoEjercicioEspecialistaArt3 true = true ∧
    tituloHabilitanteArt4 true false = true ∧
    tituloReconocidoLegalmenteArt5 true true = true ∧
    cumpleDerechosAnestesiologoArt6 true true true true = true ∧
    honorariosValidosModalidadArt7 .independiente false true true = true ∧
    institucionCumpleDotacionYDireccionArt8 true true = true ∧
    nombramientoPublicoValidoArt9 true = true ∧
    -- Art. 10: 1 médico (0 / 1 / 2)
    puedeAplicarAnestesiaYCirugiaSimultaneaArt10 true 0 = false ∧
    puedeAplicarAnestesiaYCirugiaSimultaneaArt10 true 1 = true ∧
    puedeAplicarAnestesiaYCirugiaSimultaneaArt10 true 2 = false ∧
    -- Art. 11 y Art. 12
    excepcionNoEspecialistaValidaArt11 .medicoUOdontologoAnestesiaLocalRegional false false false = true ∧
    excepcionNoEspecialistaValidaArt11 .medicoUOdontologoAnestesiaLocalRegional false false true = false ∧
    vigilanciaYDenunciaCumplidaArt12 true true = true ∧
    -- DTU: 1 año (0 / 1 / 2)
    registroTransitorioEnPlazoDTU ⟨0⟩ true = true ∧
    registroTransitorioEnPlazoDTU ⟨1⟩ true = true ∧
    registroTransitorioEnPlazoDTU ⟨2⟩ true = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLosMedicosAnestesiologos
