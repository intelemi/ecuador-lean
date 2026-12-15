import LeyesEc.Basic

/-!
# LeyesEc.Jerarquia — Pirámide de Kelsen exacta del Ecuador (Art. 425 CRE)

Formalización pura en Lean 4.36.0 (sin Mathlib, pruebas completas verificadas por el kernel sin axiomas personalizados) de:
1. Los **9 peldaños exactos** del Art. 425 de la Constitución de la República del Ecuador.
2. La clasificación tipada de cuerpos normativos (`TipoCuerpoNormativo`), incluyendo
   explicitación de **Códigos Orgánicos** (peldaño 3) frente a **Códigos Ordinarios** (peldaño 4),
   **Tratados de DDHH** (bloque de constitucionalidad Art. 424 inc. 2), **Decisiones CAN**,
   **Reglamentos Generales**, **Ordenanzas distritales/provinciales/cantonales**, **Resoluciones
   de reguladores**, **Sentencias de la Corte Constitucional** (Art. 436) y **Resoluciones CNJ**.
3. Puente formal probado en kernel con `LeyesEc.Basic.TipoNorma` y `jerarquiaEsperada`.
4. Reglas formales de validez y resolución de antinomias:
   - Efecto vinculante, expulsión y modulación de sentencias de la Corte Constitucional (Art. 436 CRE).
   - Reserva de ley y reserva tributaria (Arts. 132, 133 y 301 CRE).
   - Principio de competencia (Art. 425 inc. 3 + Arts. 261–267 CRE).
   - Bloque de constitucionalidad y principio pro-persona (Art. 424 inc. 2 CRE).
   - Preeminencia comunitaria andina (CAN) subordinada a la supremacía constitucional y DDHH.
   - `lex superior` (*ultra vires*), `lex specialis` y `lex posterior`.
-/

namespace LeyesEc.Jerarquia

open LeyesEc

-- ============================================================================
-- 1. Los 9 peldaños exactos del Art. 425 CRE
-- ============================================================================

/-- Orden jerárquico exacto del Art. 425 inc. 1 de la Constitución del Ecuador. -/
inductive Peldano425 where
  | constitucion
  | tratadoConvenioInternacional
  | leyOrganica
  | leyOrdinaria
  | normaRegionalOrdenanzaDistrital
  | decretoReglamento
  | ordenanza
  | acuerdoResolucion
  | actoDecisionPoderPublico
  deriving DecidableEq, Repr, BEq

/-- Posición numérica (1 = máxima supremacía, 9 = nivel inferior) según Art. 425 CRE. -/
def rangoPeldano : Peldano425 → Nat
  | .constitucion => 1
  | .tratadoConvenioInternacional => 2
  | .leyOrganica => 3
  | .leyOrdinaria => 4
  | .normaRegionalOrdenanzaDistrital => 5
  | .decretoReglamento => 6
  | .ordenanza => 7
  | .acuerdoResolucion => 8
  | .actoDecisionPoderPublico => 9

/-- Lista canónica ordenada de los 9 peldaños del Art. 425 CRE. -/
def todosLosPeldanos425 : List Peldano425 := [
  .constitucion,
  .tratadoConvenioInternacional,
  .leyOrganica,
  .leyOrdinaria,
  .normaRegionalOrdenanzaDistrital,
  .decretoReglamento,
  .ordenanza,
  .acuerdoResolucion,
  .actoDecisionPoderPublico
]

/-- Relación estricta de supremacía jerárquica abstracta (`a` está por encima de `b`). -/
def peldanoEstrictoSuperior (a b : Peldano425) : Bool :=
  Nat.blt (rangoPeldano a) (rangoPeldano b)

/-- Relación no estricta de jerarquía abstracta (`a` es superior o igual a `b`). -/
def peldanoSuperiorOIgual (a b : Peldano425) : Bool :=
  Nat.ble (rangoPeldano a) (rangoPeldano b)

-- ============================================================================
-- 2. Tipología completa de cuerpos normativos (Códigos, Leyes, Tratados, GADs, CC)
-- ============================================================================

/-- Tipología fina de cuerpos normativos vigentes en el ordenamiento jurídico ecuatoriano. -/
inductive TipoCuerpoNormativo where
  | constitucion
  | tratadoDDHH
  | decisionCAN
  | tratadoInternacional
  | codigoOrganico
  | leyOrganica
  | codigoOrdinario
  | leyOrdinaria
  | decretoLey
  | normaRegional
  | codigoMunicipalDistrital
  | ordenanzaDistrital
  | reglamentoGeneral
  | decretoEjecutivo
  | ordenanzaProvincial
  | ordenanzaCantonal
  | acuerdoMinisterial
  | resolucionRegulador
  | sentenciaCC
  | resolucionCNJ
  | actoAdministrativo
  deriving DecidableEq, Repr, BEq

/-- Asignación canónica de cada `TipoCuerpoNormativo` a su peldaño del Art. 425 CRE.
    Nota: `sentenciaCC` se ubica en peldaño 1 por efecto vinculante y control de constitucionalidad
    (Art. 436 CRE); `codigoOrganico` ocupa peldaño 3 (ley orgánica) y `codigoOrdinario` peldaño 4. -/
def peldanoDeTipo : TipoCuerpoNormativo → Peldano425
  | .constitucion => .constitucion
  | .sentenciaCC => .constitucion
  | .tratadoDDHH => .tratadoConvenioInternacional
  | .decisionCAN => .tratadoConvenioInternacional
  | .tratadoInternacional => .tratadoConvenioInternacional
  | .codigoOrganico => .leyOrganica
  | .leyOrganica => .leyOrganica
  | .codigoOrdinario => .leyOrdinaria
  | .leyOrdinaria => .leyOrdinaria
  | .decretoLey => .leyOrdinaria
  | .normaRegional => .normaRegionalOrdenanzaDistrital
  | .codigoMunicipalDistrital => .normaRegionalOrdenanzaDistrital
  | .ordenanzaDistrital => .normaRegionalOrdenanzaDistrital
  | .reglamentoGeneral => .decretoReglamento
  | .decretoEjecutivo => .decretoReglamento
  | .ordenanzaProvincial => .ordenanza
  | .ordenanzaCantonal => .ordenanza
  | .acuerdoMinisterial => .acuerdoResolucion
  | .resolucionRegulador => .acuerdoResolucion
  | .resolucionCNJ => .acuerdoResolucion
  | .actoAdministrativo => .actoDecisionPoderPublico

/-- Puente tipado desde `LeyesEc.Basic.TipoNorma` (usado en `corpus/normas.jsonl`)
    hacia `TipoCuerpoNormativo`. -/
def tipoCuerpoDesdeCorpus : TipoNorma → TipoCuerpoNormativo
  | .constitucion => .constitucion
  | .codigoOrganico => .codigoOrganico
  | .leyOrganica => .leyOrganica
  | .codigo => .codigoOrdinario
  | .leyOrdinaria => .leyOrdinaria
  | .decretoLey => .decretoLey

/-- Jerarquía estricta abstracta entre dos tipos de cuerpos normativos. -/
def tipoPrevaleceAbstracto (a b : TipoCuerpoNormativo) : Bool :=
  peldanoEstrictoSuperior (peldanoDeTipo a) (peldanoDeTipo b)

/-- Verdadero si el tipo de cuerpo tiene rango de ley (orgánica, ordinaria o decreto-ley) o superior. -/
def tieneRangoLegalOSuperior (t : TipoCuerpoNormativo) : Bool :=
  Nat.ble (rangoPeldano (peldanoDeTipo t)) 4

/-- Verdadero si el tipo de cuerpo tiene rango de ley orgánica (peldaño 3) o constitucional (peldaño 1). -/
def tieneRangoOrganicoOConstitucional (t : TipoCuerpoNormativo) : Bool :=
  match peldanoDeTipo t with
  | .constitucion => true
  | .leyOrganica => true
  | _ => false

-- ============================================================================
-- 3. Principio de competencia (Art. 425 inc. 3 + Arts. 261–267 CRE)
-- ============================================================================

/-- Nivel territorial o constitucional de competencia normativa. -/
inductive NivelCompetencia where
  | centralExclusiva
  | regionalExclusiva
  | provincialExclusiva
  | cantonalExclusiva
  | parroquialExclusiva
  | autonomiaConstitucional
  | concurrente
  deriving DecidableEq, Repr, BEq

/-- Materias competenciales constitucionales (Arts. 261–267, 217 y 436 CRE). -/
inductive MateriaCompetencial where
  | defensaSeguridadNacional        -- Art. 261 num. 1
  | relacionesInternacionales       -- Art. 261 num. 2
  | politicaEconomicaTributaria     -- Art. 261 num. 5
  | planificacionNacional           -- Art. 261 num. 4
  | endeudamientoPublico            -- Art. 261 num. 5
  | sectoresEstrategicos            -- Art. 261 num. 11 y Art. 313
  | areasProtegidasRecursos         -- Art. 261 num. 7
  | regimenLaboralSeguridadSocial   -- Art. 261 num. 6 / Art. 325-367
  | derechoPenalProcesalCivil       -- Art. 132 num. 2 / Art. 261
  | planificacionCuencasRegional    -- Art. 262
  | vialidadRiegoProvincial         -- Art. 263
  | usoSueloTransitoAguaCantonal    -- Art. 264
  | infraestructuraParroquialRural  -- Art. 267
  | controlConstitucional           -- Art. 429 y Art. 436
  | jurisdiccionElectoral           -- Art. 217-221
  | gestionConcurrenteDesarrollo    -- Art. 260
  deriving DecidableEq, Repr, BEq

/-- Nivel titular exclusivo de cada materia competencial según la Constitución. -/
def titularCompetencia : MateriaCompetencial → NivelCompetencia
  | .defensaSeguridadNacional => .centralExclusiva
  | .relacionesInternacionales => .centralExclusiva
  | .politicaEconomicaTributaria => .centralExclusiva
  | .planificacionNacional => .centralExclusiva
  | .endeudamientoPublico => .centralExclusiva
  | .sectoresEstrategicos => .centralExclusiva
  | .areasProtegidasRecursos => .centralExclusiva
  | .regimenLaboralSeguridadSocial => .centralExclusiva
  | .derechoPenalProcesalCivil => .centralExclusiva
  | .planificacionCuencasRegional => .regionalExclusiva
  | .vialidadRiegoProvincial => .provincialExclusiva
  | .usoSueloTransitoAguaCantonal => .cantonalExclusiva
  | .infraestructuraParroquialRural => .parroquialExclusiva
  | .controlConstitucional => .autonomiaConstitucional
  | .jurisdiccionElectoral => .autonomiaConstitucional
  | .gestionConcurrenteDesarrollo => .concurrente

/-- Verifica si un emisor de `nivelEmisor` es competente en la materia `m`.
    Las materias concurrentes admiten actuación coordinada de los distintos niveles;
    las materias exclusivas solo admiten al nivel titular (salvo reforma constitucional). -/
def esCompetentePara (nivelEmisor : NivelCompetencia) (m : MateriaCompetencial) : Bool :=
  let tit := titularCompetencia m
  tit == .concurrente || nivelEmisor == tit

-- ============================================================================
-- 4. Reserva de ley (Arts. 132, 133 y 301 CRE)
-- ============================================================================

/-- Materias sometidas a reserva constitucional de ley. -/
inductive MateriaReservaLey where
  | ninguna
  | derechosGarantiasConstitucionales  -- Art. 132 num. 1 y Art. 133 num. 2
  | tipificacionInfraccionesSanciones  -- Art. 132 num. 2
  | creacionModificacionImpuestos      -- Art. 132 num. 3 y Art. 301
  | atribucionesDeberesOrganismos      -- Art. 132 num. 4
  | organizacionGads                   -- Art. 133 num. 3
  | leyOrganicaArt133                  -- Art. 133 nums. 1–4
  | tasasContribucionesEspecialesGAD   -- Art. 301 inc. 2 (acto normativo órgano competente)
  deriving DecidableEq, Repr, BEq

/-- Verifica si un cuerpo de tipo `t` (y con `iniciativaEjecutiva` para impuestos Art. 301)
    respeta la reserva constitucional de ley para la materia `r`. -/
def cumpleReservaLey (t : TipoCuerpoNormativo) (r : MateriaReservaLey) (iniciativaEjecutiva : Bool) : Bool :=
  match r with
  | .ninguna => true
  | .derechosGarantiasConstitucionales =>
    tieneRangoOrganicoOConstitucional t || t == .tratadoDDHH
  | .leyOrganicaArt133 =>
    tieneRangoOrganicoOConstitucional t
  | .organizacionGads =>
    tieneRangoOrganicoOConstitucional t
  | .tipificacionInfraccionesSanciones =>
    tieneRangoLegalOSuperior t
  | .atribucionesDeberesOrganismos =>
    tieneRangoLegalOSuperior t
  | .creacionModificacionImpuestos =>
    match t with
    | .constitucion => true
    | .codigoOrganico | .leyOrganica | .codigoOrdinario | .leyOrdinaria | .decretoLey =>
      iniciativaEjecutiva
    | _ => false
  | .tasasContribucionesEspecialesGAD =>
    match t with
    | .constitucion | .codigoOrganico | .leyOrganica | .codigoOrdinario | .leyOrdinaria
    | .codigoMunicipalDistrital | .normaRegional | .ordenanzaDistrital | .ordenanzaProvincial | .ordenanzaCantonal => true
    | _ => false

-- ============================================================================
-- 5. Control de constitucionalidad (Art. 436 CRE) y resolución de antinomias
-- ============================================================================

/-- Estado de una norma frente a sentencias vinculantes de la Corte Constitucional (Art. 436 CRE). -/
inductive EfectoSentenciaCC where
  | ninguno
  | expulsionInconstitucional
  | modulacionVinculante
  | precedenteObligatorio
  deriving DecidableEq, Repr, BEq

/-- Intervalo bitemporal estricto (`tiempo_validez` y `tiempo_conocimiento`) en formato ordinal `YYYYMMDD`.
    - `validezDesde` / `validezHasta`: vigencia jurídica real en el ordenamiento ecuatoriano (`none` = vigente).
    - `conocidoDesde` / `conocidoHasta`: ventana en la que el sistema registra/verifica el dato desde fuente oficial. -/
structure IntervaloBitemporal where
  validezDesde : Nat
  validezHasta : Option Nat := none
  conocidoDesde : Nat
  conocidoHasta : Option Nat := none
  fuenteConocimiento : String
  deriving DecidableEq, Repr, BEq

/-- Verifica que un intervalo bitemporal tiene fechas positivas, no invertidas y fuente declarada. -/
def intervaloBitemporalValido (bt : IntervaloBitemporal) : Bool :=
  Nat.blt 0 bt.validezDesde &&
  Nat.blt 0 bt.conocidoDesde &&
  !bt.fuenteConocimiento.isEmpty &&
  (match bt.validezHasta with
    | none => true
    | some vh => Nat.ble bt.validezDesde vh) &&
  (match bt.conocidoHasta with
    | none => true
    | some ch => Nat.ble bt.conocidoDesde ch)

/-- Verdadero si la entidad o norma está jurídicamente vigente en la fecha ordinal `fechaValidez`. -/
def vigenteEnFecha (bt : IntervaloBitemporal) (fechaValidez : Nat) : Bool :=
  Nat.ble bt.validezDesde fechaValidez &&
  (match bt.validezHasta with
    | none => true
    | some vh => Nat.ble fechaValidez vh)

/-- Verdadero si el registro consta en el conocimiento verificado del repositorio en `fechaConocimiento`. -/
def conocidoEnFecha (bt : IntervaloBitemporal) (fechaConocimiento : Nat) : Bool :=
  Nat.ble bt.conocidoDesde fechaConocimiento &&
  (match bt.conocidoHasta with
    | none => true
    | some ch => Nat.ble fechaConocimiento ch)

/-- Consulta bitemporal completa: validez jurídica en `fechaValidez` según conocimiento en `fechaConocimiento`. -/
def activoBitemporalEn (bt : IntervaloBitemporal) (fechaValidez fechaConocimiento : Nat) : Bool :=
  intervaloBitemporalValido bt &&
  vigenteEnFecha bt fechaValidez &&
  conocidoEnFecha bt fechaConocimiento

/-- Norma formal tipada para análisis de validez y resolución de antinomias. -/
structure NormaFormal where
  id : String
  tipo : TipoCuerpoNormativo
  nivelEmisor : NivelCompetencia
  materia : MateriaCompetencial
  reserva : MateriaReservaLey
  iniciativaEjecutiva : Bool := true
  esDDHHMasFavorable : Bool := false
  esSupranacionalCAN : Bool := false
  efectoCC : EfectoSentenciaCC := .ninguno
  fechaVigenciaOrd : Nat := 20081020
  gradoEspecialidad : Nat := 0
  bitemporal : IntervaloBitemporal := {
    validezDesde := 20081020
    conocidoDesde := 20261215
    fuenteConocimiento := "registro-oficial"
  }
  deriving DecidableEq, Repr, BEq

/-- Causa de invalidez constitucional o competencial de una norma. -/
inductive CausaInvalidez where
  | valida
  | expulsadaPorCC
  | violaReservaDeLey
  | incompetenciaTerritorialOOrganica
  deriving DecidableEq, Repr, BEq

/-- Evalúa la validez estructural de `n` bajo Arts. 132, 301, 424, 425 y 436 CRE. -/
def diagnosticarValidez (n : NormaFormal) : CausaInvalidez :=
  if n.efectoCC == .expulsionInconstitucional then
    .expulsadaPorCC
  else if !cumpleReservaLey n.tipo n.reserva n.iniciativaEjecutiva then
    .violaReservaDeLey
  else if n.tipo != .constitucion && n.tipo != .sentenciaCC && !esCompetentePara n.nivelEmisor n.materia then
    .incompetenciaTerritorialOOrganica
  else
    .valida

/-- Verdadero si la norma no presenta vicios de expulsión CC, reserva de ley ni incompetencia. -/
def esNormaValida (n : NormaFormal) : Bool :=
  diagnosticarValidez n == .valida

/-- Criterio jurídico determinante que resuelve una antinomia normativa. -/
inductive CriterioAntinomia where
  | expulsionCorteConstitucional
  | invalidezReservaDeLey
  | principioCompetencia
  | bloqueConstitucionalidadDDHH
  | preeminenciaComunitariaCAN
  | lexSuperior
  | lexSpecialis
  | lexPosterior
  deriving DecidableEq, Repr, BEq

/-- Resultado formal de la resolución de una antinomia entre dos normas `a` y `b`. -/
inductive ResolucionAntinomia where
  | prevaleceA (criterio : CriterioAntinomia)
  | prevaleceB (criterio : CriterioAntinomia)
  | ambasInvalidas (causaA causaB : CausaInvalidez)
  | empateIrresoluble
  deriving DecidableEq, Repr, BEq

/-- Convierte la causa de invalidez de la norma derrotada en criterio de antinomia. -/
def criterioPorInvalidez : CausaInvalidez → CriterioAntinomia
  | .expulsadaPorCC => .expulsionCorteConstitucional
  | .violaReservaDeLey => .invalidezReservaDeLey
  | .incompetenciaTerritorialOOrganica => .principioCompetencia
  | .valida => .lexSuperior

/-- Motor formal de resolución de antinomias del ordenamiento ecuatoriano:
    1. Filtro de validez (expulsión CC Art. 436, reserva de ley Arts. 132/301, competencia Art. 425 inc. 3).
    2. Bloque de constitucionalidad / tratados DDHH más favorables (Art. 424 inc. 2 CRE).
    3. Supremacía constitucional y sentencias vinculantes de la CC (Arts. 424 y 436 CRE).
    4. Preeminencia comunitaria andina (CAN) sobre normativa infraconstitucional.
    5. `lex superior` estricta según los 9 peldaños del Art. 425 CRE.
    6. `lex specialis` (a igual peldaño).
    7. `lex posterior` (a igual peldaño y especialidad). -/
def resolverAntinomia (a b : NormaFormal) : ResolucionAntinomia :=
  let va := diagnosticarValidez a
  let vb := diagnosticarValidez b
  match va, vb with
  | .valida, .valida =>
    -- 2. Bloque de constitucionalidad: tratado DDHH más favorable (Art. 424 inc. 2 CRE)
    let aDDHH := a.tipo == .tratadoDDHH && a.esDDHHMasFavorable
    let bDDHH := b.tipo == .tratadoDDHH && b.esDDHHMasFavorable
    if aDDHH && !bDDHH then
      .prevaleceA .bloqueConstitucionalidadDDHH
    else if bDDHH && !aDDHH then
      .prevaleceB .bloqueConstitucionalidadDDHH
    -- 3. Supremacía constitucional y sentencias CC (peldaño 1)
    else if peldanoDeTipo a.tipo == .constitucion && peldanoDeTipo b.tipo != .constitucion then
      .prevaleceA .lexSuperior
    else if peldanoDeTipo b.tipo == .constitucion && peldanoDeTipo a.tipo != .constitucion then
      .prevaleceB .lexSuperior
    -- 4. Preeminencia comunitaria CAN frente a normas infraconstitucionales no-CAN
    else if a.tipo == .decisionCAN && a.esSupranacionalCAN && !(b.tipo == .decisionCAN && b.esSupranacionalCAN) then
      .prevaleceA .preeminenciaComunitariaCAN
    else if b.tipo == .decisionCAN && b.esSupranacionalCAN && !(a.tipo == .decisionCAN && a.esSupranacionalCAN) then
      .prevaleceB .preeminenciaComunitariaCAN
    -- 5. Lex superior estricta (9 peldaños Art. 425 CRE)
    else if tipoPrevaleceAbstracto a.tipo b.tipo then
      .prevaleceA .lexSuperior
    else if tipoPrevaleceAbstracto b.tipo a.tipo then
      .prevaleceB .lexSuperior
    -- 6. Lex specialis (a igual peldaño)
    else if Nat.blt b.gradoEspecialidad a.gradoEspecialidad then
      .prevaleceA .lexSpecialis
    else if Nat.blt a.gradoEspecialidad b.gradoEspecialidad then
      .prevaleceB .lexSpecialis
    -- 7. Lex posterior (a igual peldaño y especialidad)
    else if Nat.blt b.fechaVigenciaOrd a.fechaVigenciaOrd then
      .prevaleceA .lexPosterior
    else if Nat.blt a.fechaVigenciaOrd b.fechaVigenciaOrd then
      .prevaleceB .lexPosterior
    else
      .empateIrresoluble
  | .valida, cb => .prevaleceA (criterioPorInvalidez cb)
  | ca, .valida => .prevaleceB (criterioPorInvalidez ca)
  | ca, cb => .ambasInvalidas ca cb

-- ============================================================================
-- 6. Teoremas verificados en el kernel de Lean 4
-- ============================================================================

theorem peldanos425_son_nueve :
    todosLosPeldanos425.length = 9 := by
  decide +kernel

theorem peldanos425_rangos_exactos_1_a_9 :
    todosLosPeldanos425.map rangoPeldano = [1, 2, 3, 4, 5, 6, 7, 8, 9] := by
  decide +kernel

theorem peldanoEstrictoSuperior_irrefl (p : Peldano425) :
    peldanoEstrictoSuperior p p = false := by
  cases p <;> decide +kernel

theorem peldanoEstrictoSuperior_asym (a b : Peldano425) :
    peldanoEstrictoSuperior a b = true → peldanoEstrictoSuperior b a = false := by
  cases a <;> cases b <;> decide +kernel

theorem peldanoEstrictoSuperior_trans (a b c : Peldano425) :
    peldanoEstrictoSuperior a b = true →
    peldanoEstrictoSuperior b c = true →
    peldanoEstrictoSuperior a c = true := by
  cases a <;> cases b <;> cases c <;> decide +kernel

theorem peldanoSuperiorOIgual_refl (p : Peldano425) :
    peldanoSuperiorOIgual p p = true := by
  cases p <;> decide +kernel

theorem constitucion_es_peldano_supremo (p : Peldano425) :
    peldanoSuperiorOIgual .constitucion p = true := by
  cases p <;> decide +kernel

theorem codigoOrganico_es_leyOrganica :
    peldanoDeTipo .codigoOrganico = .leyOrganica := by
  decide +kernel

theorem codigoOrdinario_es_leyOrdinaria :
    peldanoDeTipo .codigoOrdinario = .leyOrdinaria := by
  decide +kernel

theorem codigoOrganico_prevalece_sobre_codigoOrdinario :
    tipoPrevaleceAbstracto .codigoOrganico .codigoOrdinario = true := by
  decide +kernel

theorem codigoOrganico_prevalece_sobre_leyOrdinaria :
    tipoPrevaleceAbstracto .codigoOrganico .leyOrdinaria = true := by
  decide +kernel

theorem leyOrganica_prevalece_sobre_reglamentoGeneral :
    tipoPrevaleceAbstracto .leyOrganica .reglamentoGeneral = true := by
  decide +kernel

theorem reglamentoGeneral_prevalece_sobre_ordenanzaCantonal :
    tipoPrevaleceAbstracto .reglamentoGeneral .ordenanzaCantonal = true := by
  decide +kernel

theorem ordenanzaDistrital_prevalece_sobre_reglamentoGeneral :
    tipoPrevaleceAbstracto .ordenanzaDistrital .reglamentoGeneral = true := by
  decide +kernel

theorem puente_corpus_art425_exacto (t : TipoNorma) :
    rangoPeldano (peldanoDeTipo (tipoCuerpoDesdeCorpus t)) = jerarquiaEsperada t := by
  cases t <;> decide +kernel

theorem reglamento_viola_reserva_tributaria_impuestos (ini : Bool) :
    cumpleReservaLey .reglamentoGeneral .creacionModificacionImpuestos ini = false := by
  cases ini <;> decide +kernel

theorem ordenanza_viola_reserva_impuestos_nacionales (ini : Bool) :
    cumpleReservaLey .ordenanzaCantonal .creacionModificacionImpuestos ini = false := by
  cases ini <;> decide +kernel

theorem ordenanza_puede_crear_tasas_gad (ini : Bool) :
    cumpleReservaLey .ordenanzaCantonal .tasasContribucionesEspecialesGAD ini = true := by
  cases ini <;> decide +kernel

theorem ley_sin_iniciativa_ejecutiva_viola_art301 :
    cumpleReservaLey .leyOrdinaria .creacionModificacionImpuestos false = false := by
  decide +kernel

theorem reglamento_viola_reserva_infracciones_sanciones :
    cumpleReservaLey .reglamentoGeneral .tipificacionInfraccionesSanciones true = false := by
  decide +kernel

theorem resolucionRegulador_viola_reserva_derechos :
    cumpleReservaLey .resolucionRegulador .derechosGarantiasConstitucionales true = false := by
  decide +kernel

theorem expulsionCC_invalida_cualquier_norma (n : NormaFormal)
    (h : n.efectoCC = .expulsionInconstitucional) :
    diagnosticarValidez n = .expulsadaPorCC ∧ esNormaValida n = false := by
  have heq : (EfectoSentenciaCC.expulsionInconstitucional == EfectoSentenciaCC.expulsionInconstitucional) = true := rfl
  have hneq : (CausaInvalidez.expulsadaPorCC == CausaInvalidez.valida) = false := rfl
  simp [diagnosticarValidez, esNormaValida, h, heq, hneq]

theorem antinomia_codigoOrganico_vence_codigoOrdinario :
    let co : NormaFormal := {
      id := "COIP", tipo := .codigoOrganico, nivelEmisor := .centralExclusiva,
      materia := .derechoPenalProcesalCivil, reserva := .tipificacionInfraccionesSanciones
    }
    let cc : NormaFormal := {
      id := "CC", tipo := .codigoOrdinario, nivelEmisor := .centralExclusiva,
      materia := .derechoPenalProcesalCivil, reserva := .tipificacionInfraccionesSanciones
    }
    resolverAntinomia co cc = .prevaleceA .lexSuperior := by
  decide +kernel

theorem antinomia_ultra_vires_reglamento_derrotado_por_ley :
    let ley : NormaFormal := {
      id := "LOSNCP", tipo := .leyOrganica, nivelEmisor := .centralExclusiva,
      materia := .politicaEconomicaTributaria,
      reserva := .tipificacionInfraccionesSanciones
    }
    let reg : NormaFormal := {
      id := "RGLOSNCP", tipo := .reglamentoGeneral, nivelEmisor := .centralExclusiva,
      materia := .politicaEconomicaTributaria,
      reserva := .tipificacionInfraccionesSanciones
    }
    resolverAntinomia ley reg = .prevaleceA .invalidezReservaDeLey := by
  decide +kernel

theorem antinomia_principio_competencia_vence_rango_abstracto :
    let regCentral : NormaFormal := {
      id := "DE-INVASIVO", tipo := .decretoEjecutivo, nivelEmisor := .centralExclusiva,
      materia := .usoSueloTransitoAguaCantonal, reserva := .ninguna
    }
    let ordCantonal : NormaFormal := {
      id := "ORD-SD", tipo := .ordenanzaCantonal, nivelEmisor := .cantonalExclusiva,
      materia := .usoSueloTransitoAguaCantonal, reserva := .ninguna
    }
    resolverAntinomia regCentral ordCantonal = .prevaleceB .principioCompetencia := by
  decide +kernel

theorem antinomia_ddhh_mas_favorable_art424_prevalece :
    let cadh : NormaFormal := {
      id := "CADH", tipo := .tratadoDDHH, nivelEmisor := .centralExclusiva,
      materia := .relacionesInternacionales, reserva := .derechosGarantiasConstitucionales,
      esDDHHMasFavorable := true
    }
    let ley : NormaFormal := {
      id := "LEY-RESTR", tipo := .leyOrganica, nivelEmisor := .centralExclusiva,
      materia := .relacionesInternacionales, reserva := .derechosGarantiasConstitucionales
    }
    resolverAntinomia cadh ley = .prevaleceA .bloqueConstitucionalidadDDHH := by
  decide +kernel

theorem antinomia_decisionCAN_prevalece_sobre_leyOrdinaria :
    let can : NormaFormal := {
      id := "DEC-CAN-486", tipo := .decisionCAN, nivelEmisor := .centralExclusiva,
      materia := .relacionesInternacionales, reserva := .ninguna,
      esSupranacionalCAN := true
    }
    let ley : NormaFormal := {
      id := "LEY-ORD", tipo := .leyOrdinaria, nivelEmisor := .centralExclusiva,
      materia := .relacionesInternacionales, reserva := .ninguna
    }
    resolverAntinomia can ley = .prevaleceA .preeminenciaComunitariaCAN := by
  decide +kernel

theorem antinomia_expulsionCC_derrota_ley_organica :
    let leyExpulsada : NormaFormal := {
      id := "LEY-EXPULSADA", tipo := .leyOrganica, nivelEmisor := .centralExclusiva,
      materia := .planificacionNacional, reserva := .ninguna,
      efectoCC := .expulsionInconstitucional
    }
    let leyValida : NormaFormal := {
      id := "LEY-VALIDA", tipo := .leyOrdinaria, nivelEmisor := .centralExclusiva,
      materia := .planificacionNacional, reserva := .ninguna
    }
    resolverAntinomia leyExpulsada leyValida = .prevaleceB .expulsionCorteConstitucional := by
  decide +kernel

theorem antinomia_lex_specialis_a_igual_peldano :
    let gen : NormaFormal := {
      id := "LEY-GEN", tipo := .leyOrdinaria, nivelEmisor := .centralExclusiva,
      materia := .gestionConcurrenteDesarrollo, reserva := .ninguna,
      gradoEspecialidad := 1, fechaVigenciaOrd := 20250101
    }
    let esp : NormaFormal := {
      id := "LEY-ESP", tipo := .leyOrdinaria, nivelEmisor := .centralExclusiva,
      materia := .gestionConcurrenteDesarrollo, reserva := .ninguna,
      gradoEspecialidad := 3, fechaVigenciaOrd := 20200101
    }
    resolverAntinomia gen esp = .prevaleceB .lexSpecialis := by
  decide +kernel

theorem antinomia_lex_posterior_a_igual_peldano_y_especialidad :
    let ant : NormaFormal := {
      id := "LEY-2015", tipo := .leyOrdinaria, nivelEmisor := .centralExclusiva,
      materia := .gestionConcurrenteDesarrollo, reserva := .ninguna,
      gradoEspecialidad := 2, fechaVigenciaOrd := 20150101
    }
    let post : NormaFormal := {
      id := "LEY-2024", tipo := .leyOrdinaria, nivelEmisor := .centralExclusiva,
      materia := .gestionConcurrenteDesarrollo, reserva := .ninguna,
      gradoEspecialidad := 2, fechaVigenciaOrd := 20240601
    }
    resolverAntinomia ant post = .prevaleceB .lexPosterior := by
  decide +kernel

theorem bitemporal_norma_vigente_abierta_activa :
    let bt : IntervaloBitemporal := {
      validezDesde := 20081020, validezHasta := none,
      conocidoDesde := 20261215, conocidoHasta := none,
      fuenteConocimiento := "registro-oficial"
    }
    intervaloBitemporalValido bt = true ∧
    activoBitemporalEn bt 20261215 20261215 = true ∧
    activoBitemporalEn bt 20081019 20261215 = false := by
  decide +kernel

theorem bitemporal_norma_derogada_no_vigente_despues_de_hasta :
    let bt : IntervaloBitemporal := {
      validezDesde := 19961010, validezHasta := some 20150116,
      conocidoDesde := 20261215, conocidoHasta := none,
      fuenteConocimiento := "registro-oficial"
    }
    intervaloBitemporalValido bt = true ∧
    activoBitemporalEn bt 20140101 20261215 = true ∧
    activoBitemporalEn bt 20160101 20261215 = false := by
  decide +kernel

theorem bitemporal_intervalo_invertido_invalido :
    let bt : IntervaloBitemporal := {
      validezDesde := 20250101, validezHasta := some 20200101,
      conocidoDesde := 20261215, conocidoHasta := none,
      fuenteConocimiento := "registro-oficial"
    }
    intervaloBitemporalValido bt = false ∧
    activoBitemporalEn bt 20220101 20261215 = false := by
  decide +kernel

theorem bitemporal_conocimiento_anterior_no_activo :
    let bt : IntervaloBitemporal := {
      validezDesde := 20081020, validezHasta := none,
      conocidoDesde := 20261215, conocidoHasta := none,
      fuenteConocimiento := "registro-oficial"
    }
    vigenteEnFecha bt 20260101 = true ∧
    conocidoEnFecha bt 20260101 = false ∧
    activoBitemporalEn bt 20260101 20260101 = false := by
  decide +kernel

end LeyesEc.Jerarquia
