import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_LosCorredoresDeBienesRaices

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos)
de la **Ley de los Corredores de Bienes Raíces**
(R.O. 790, 19-07-1984; 19/19 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 3 exige mayoría de edad (`≥ 18` años), licencia profesional y por lo menos `1` año
    (`12` meses) de actividad en negocio o corretaje de bienes raíces.
  - Art. 8 dispone que cuando intervengan `2` o más corredores profesionales en forma sucesiva
    o simultánea por convenio, los honorarios se dividirán en partes iguales (`total / numCorredores`).
  - Art. 9 y Disposición Transitoria Segunda constan como derogados (`estado = "derogado"`),
    clasificados como `.no_operativa` sin funciones asociadas.
  - Art. 10 exige al menos `10` corredores en la provincia para formar una asociación provincial
    (máximo `1` por provincia).
  - Art. 15 sanciona las infracciones con multa de `1` a `100` salarios mínimos vitales,
    suspensión temporal o prohibición definitiva (acumulables).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_LosCorredoresDeBienesRaices

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (19/19 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-los-corredores-de-bienes-raices"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 19
  , fechaVigenciaDesde := 19840719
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
  , "art-13"
  , "art-14"
  , "art-15"
  , "art-16"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoSujetoContratanteArt12 where
  | institucionSectorPublico
  | personaPrivadaPropiosBienes
  deriving DecidableEq, Repr, BEq

inductive TipoSancionArt15 where
  | multaSMV (cantidadSMV : Nat)
  | suspensionTemporal
  | prohibicionDefinitiva
  | multaYSuspensionTemporal (cantidadSMV : Nat)
  | multaYProhibicionDefinitiva (cantidadSMV : Nat)
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Frontera explícita de abstención
-- ============================================================================

def fronteraArt15GravedadFalta : FormalisationBoundary :=
  { unidadId := "art-15"
  , conceptoIndeterminado := "Gravedad de la falta para dosimetría entre multa (1–100 SMV), suspensión o prohibición"
  , motivoAbstencion :=
      "La graduación judicial entre multa de 1 a 100 salarios mínimos vitales, suspensión temporal o prohibición definitiva depende de la gravedad fáctica de la infracción."
  , autoridadInterprete := "Juez competente"
  }

-- ============================================================================
-- 4. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1 y Art. 2
def esCorredorProfesionalArt1 (cumpleRequisitosLegalesYReglamentarios : Bool) : Bool :=
  cumpleRequisitosLegalesYReglamentarios

def encargoCorretajeValidoArt2 (porEscrito operacionSobreBienesRaices : Bool) : Bool :=
  porEscrito && operacionSobreBienesRaices

-- Art. 3: mayoría de edad (18 años) y mínimo 1 año (12 meses) de actividad
def edadMinimaCorredorArt3 : Anios := ⟨18⟩
def aniosActividadMinimaArt3 : Anios := ⟨1⟩

def cumpleRequisitosCorredorArt3
    (edad aniosActividad : Anios) (habilitadoComercio tieneLicencia cumpleArt77CCom : Bool) : Bool :=
  decide (edad.valor ≥ edadMinimaCorredorArt3.valor) &&
  decide (aniosActividad.valor ≥ aniosActividadMinimaArt3.valor) &&
  habilitadoComercio && tieneLicencia && cumpleArt77CCom

-- Art. 4 y Art. 5
def cumpleDeberesCorredorArt4 (asesoramientoIntegral llevaRegistros respetaCodigoEtica : Bool) : Bool :=
  asesoramientoIntegral && llevaRegistros && respetaCodigoEtica

def incurreEnProhibicionArt5
    (intervieneOtroAgente ejerceCargoPublico vendeSinGarantias certificaSinRegistro declaraSinOrden : Bool) : Bool :=
  intervieneOtroAgente || ejerceCargoPublico || vendeSinGarantias || certificaSinRegistro || declaraSinOrden

-- Art. 6, Art. 7 y Art. 8
def honorarioValidoArt6 (conformeArancelMinisterial convenioConCliente : Bool) : Bool :=
  conformeArancelMinisterial || convenioConCliente

def contratoCorretajeCompletoArt7 (constaPlazo constanHonorarios : Bool) : Bool :=
  constaPlazo && constanHonorarios

def clienteLibrePorVencimientoArt7 (plazoVencido operacionIncumplida incumplimientoImputableCliente : Bool) : Bool :=
  plazoVencido && operacionIncumplida && !incumplimientoImputableCliente

def minimoCorredoresDivisionArt8 : Nat := 2

def honorarioPorCorredorArt8 (honorarioTotal numCorredores : Nat) (convenido : Bool) : Nat :=
  if convenido && numCorredores ≥ minimoCorredoresDivisionArt8 then honorarioTotal / numCorredores
  else honorarioTotal

-- Art. 10 y Art. 11
def minimoCorredoresAsociacionArt10 : Nat := 10
def maxAsociacionesPorProvinciaArt10 : Nat := 1

def puedeFormarAsociacionProvincialArt10
    (numCorredoresProvincia asociacionesExistentes estatutosAprobadosMinisterio : Nat)
    (aprobacionMinisterial : Bool) : Bool :=
  aprobacionMinisterial &&
    decide (numCorredoresProvincia ≥ minimoCorredoresAsociacionArt10) &&
    decide (asociacionesExistentes ≤ maxAsociacionesPorProvinciaArt10) &&
    estatutosAprobadosMinisterio > 0

def codigoEticaAprobadoArt11 (aprobadoPorFederacionNacional : Bool) : Bool :=
  aprobadoPorFederacionNacional

-- Art. 12, Art. 13 y Art. 14
def intervencionCorredorValidaArt12 (sujeto : TipoSujetoContratanteArt12) (usaCorredorAutorizado : Bool) : Bool :=
  match sujeto with
  | .institucionSectorPublico => usaCorredorAutorizado
  | .personaPrivadaPropiosBienes => true

def personaJuridicaCorretajeValidaArt13 (gerenteEsCorredorProfesional : Bool) : Bool :=
  gerenteEsCorredorProfesional

def apoderadoHabilitadoArt14 (tienePoderEspecial : Bool) : Bool :=
  tienePoderEspecial

def responsabilidadSolidariaConjuntaArt14 (corredoresIntervinientes : Nat) : Bool :=
  decide (corredoresIntervinientes ≥ minimoCorredoresDivisionArt8)

-- Art. 15 y Art. 16
def multaMinimaSMVArt15 : Nat := 1
def multaMaximaSMVArt15 : Nat := 100

def multaEnRangoArt15 (smv : Nat) : Bool :=
  decide (multaMinimaSMVArt15 ≤ smv ∧ smv ≤ multaMaximaSMVArt15)

def sancionValidaArt15 (s : TipoSancionArt15) : Bool :=
  match s with
  | .multaSMV m => multaEnRangoArt15 m
  | .suspensionTemporal => true
  | .prohibicionDefinitiva => true
  | .multaYSuspensionTemporal m => multaEnRangoArt15 m
  | .multaYProhibicionDefinitiva m => multaEnRangoArt15 m

def supletoriedadCodigoComercioArt16 (esCorredorProfesional : Bool) : Bool :=
  esCorredorProfesional

-- Disposiciones Transitoria Primera y Final Única
def calificacionAsociacionYApelacionDTP
    (calificadoPorAsociacion nominaEnviadaMinisterio apeloAnteFederacion : Bool) : Bool :=
  (calificadoPorAsociacion && nominaEnviadaMinisterio) || apeloAnteFederacion

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaConsulta fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaConsulta

-- ============================================================================
-- 5. Clasificación exhaustiva 19/19
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Definición de corredores de bienes raíces como personas naturales o jurídicas con requisitos legales."
    , funcionesAsociadas := ["esCorredorProfesionalArt1"] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Definición de función de agente con encargo escrito para ofertar o demandar actos sobre bienes raíces."
    , funcionesAsociadas := ["encargoCorretajeValidoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Requisitos habilitantes: mayoría de edad (18 años), licencia profesional, ≥ 1 año de actividad y Art. 77 Código de Comercio."
    , funcionesAsociadas := ["edadMinimaCorredorArt3", "aniosActividadMinimaArt3", "cumpleRequisitosCorredorArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Deberes y obligaciones: relación contractual escrita, asesoramiento integral, registros y Código de Ética."
    , funcionesAsociadas := ["cumpleDeberesCorredorArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Prohibiciones: cargo público, venta en proyecto sin garantías, certificaciones sin asiento y declaración judicial sin orden."
    , funcionesAsociadas := ["incurreEnProhibicionArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Fijación de honorarios según arancel ministerial sin perjuicio de convenio con el cliente."
    , funcionesAsociadas := ["honorarioValidoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_derrotable
    , resumen := "Constancia obligatoria de plazo y honorarios, y libertad del cliente al vencer el plazo sin culpa suya."
    , funcionesAsociadas := ["contratoCorretajeCompletoArt7", "clienteLibrePorVencimientoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "División en partes iguales de honorarios cuando intervienen dos o más corredores profesionales por convenio."
    , funcionesAsociadas := ["minimoCorredoresDivisionArt8", "honorarioPorCorredorArt8"] }
  , { unidadId := "art-9"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Formación de una asociación provincial con al menos 10 corredores, federación nacional y aprobación ministerial de estatutos."
    , funcionesAsociadas := ["minimoCorredoresAsociacionArt10", "maxAsociacionesPorProvinciaArt10", "puedeFormarAsociacionProvincialArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Competencia de la Federación Nacional para aprobar el Código de Ética del Corredor de Bienes Raíces."
    , funcionesAsociadas := ["codigoEticaAprobadoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Intervención obligatoria de corredor autorizado en el sector público y facultad de actuación directa en el privado."
    , funcionesAsociadas := ["intervencionCorredorValidaArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Exigencia de que el gerente o representante legal de persona jurídica de corretaje sea corredor profesional."
    , funcionesAsociadas := ["personaJuridicaCorretajeValidaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad solidaria de corredores conjuntos y exigencia de poder especial para apoderados."
    , funcionesAsociadas := ["apoderadoHabilitadoArt14", "responsabilidadSolidariaConjuntaArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Sanciones judiciales de multa de 1 a 100 SMV, suspensión temporal o prohibición definitiva acumulables."
    , funcionesAsociadas := ["multaMinimaSMVArt15", "multaMaximaSMVArt15", "multaEnRangoArt15", "sancionValidaArt15", "fronteraArt15GravedadFalta"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Aplicación supletoria de las normas correspondientes del Código de Comercio."
    , funcionesAsociadas := ["supletoriedadCodigoComercioArt16"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Calificación transitoria por asociaciones provinciales, envío de nómina al Ministerio y apelación ante Federación."
    , funcionesAsociadas := ["calificacionAsociacionYApelacionDTP"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .no_operativa
    , resumen := "Disposición transitoria derogada sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la ley a partir de su promulgación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_sector_publico_requiere_corredor_art12 :
    intervencionCorredorValidaArt12 .institucionSectorPublico false = false := by
  rfl

theorem thm_sin_poder_especial_no_actua_art14 :
    apoderadoHabilitadoArt14 false = false := by
  rfl

theorem thm_multa_fuera_rango_invalida_art15 :
    ∀ (m : Nat),
      (m = 0 ∨ m > 100) →
      sancionValidaArt15 (.multaSMV m) = false := by
  intro m hm
  unfold sancionValidaArt15 multaEnRangoArt15 multaMinimaSMVArt15 multaMaximaSMVArt15
  rcases hm with rfl | hgt
  · decide
  · exact decide_eq_false (by omega)

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esCorredorProfesionalArt1 true = true ∧
    encargoCorretajeValidoArt2 true true = true ∧
    -- Art. 3 fronteras 17/18/19 años y 0/1/2 años de actividad
    cumpleRequisitosCorredorArt3 ⟨17⟩ ⟨1⟩ true true true = false ∧
    cumpleRequisitosCorredorArt3 ⟨18⟩ ⟨1⟩ true true true = true ∧
    cumpleRequisitosCorredorArt3 ⟨19⟩ ⟨1⟩ true true true = true ∧
    cumpleRequisitosCorredorArt3 ⟨18⟩ ⟨0⟩ true true true = false ∧
    cumpleRequisitosCorredorArt3 ⟨18⟩ ⟨2⟩ true true true = true ∧
    -- Art. 4 - 8 (frontera 1/2/3 corredores)
    cumpleDeberesCorredorArt4 true true true = true ∧
    incurreEnProhibicionArt5 false true false false false = true ∧
    honorarioValidoArt6 true false = true ∧
    contratoCorretajeCompletoArt7 true true = true ∧
    clienteLibrePorVencimientoArt7 true true false = true ∧
    honorarioPorCorredorArt8 1000 1 true = 1000 ∧
    honorarioPorCorredorArt8 1000 2 true = 500 ∧
    honorarioPorCorredorArt8 1200 3 true = 400 ∧
    -- Art. 10 fronteras 9/10/11 corredores y 0/1/2 asociaciones
    puedeFormarAsociacionProvincialArt10 9 1 1 true = false ∧
    puedeFormarAsociacionProvincialArt10 10 1 1 true = true ∧
    puedeFormarAsociacionProvincialArt10 11 1 1 true = true ∧
    puedeFormarAsociacionProvincialArt10 10 0 1 true = true ∧
    puedeFormarAsociacionProvincialArt10 10 2 1 true = false ∧
    -- Art. 11 - 14
    codigoEticaAprobadoArt11 true = true ∧
    intervencionCorredorValidaArt12 .personaPrivadaPropiosBienes false = true ∧
    personaJuridicaCorretajeValidaArt13 true = true ∧
    apoderadoHabilitadoArt14 true = true ∧
    responsabilidadSolidariaConjuntaArt14 1 = false ∧
    responsabilidadSolidariaConjuntaArt14 2 = true ∧
    -- Art. 15 fronteras 0/1/2 y 99/100/101 SMV
    sancionValidaArt15 (.multaSMV 0) = false ∧
    sancionValidaArt15 (.multaSMV 1) = true ∧
    sancionValidaArt15 (.multaSMV 2) = true ∧
    sancionValidaArt15 (.multaSMV 99) = true ∧
    sancionValidaArt15 (.multaSMV 100) = true ∧
    sancionValidaArt15 (.multaSMV 101) = false ∧
    -- Art. 16 y Disposiciones
    supletoriedadCodigoComercioArt16 true = true ∧
    calificacionAsociacionYApelacionDTP true true false = true ∧
    leyVigenteDesdeRO true ⟨1984, 7, 19⟩ ⟨1984, 7, 19⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_LosCorredoresDeBienesRaices
