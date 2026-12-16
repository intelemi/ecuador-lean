import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ComisionDeControlCivicoDeLaCorrupcion

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de la Comisión de Control Cívico de la Corrupción**
(R.O. 253, 12-08-1999; 26/26 unidades).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 3: `7` miembros principales e igual número de suplentes; período de `4` años con `1` reelección posible.
  - Art. 4: convocatoria del TSE a colegios electorales con `30` días de anticipación.
  - Art. 5: requisitos de miembro, incluyendo ser ecuatoriano mayor de `30` años (`edad > 30`).
  - Art. 7: presentación del plan nacional dentro de `120` días de iniciadas actividades; respuesta obligatoria a requerimientos en plazo de `20` días.
  - Art. 8: prohibición de conflicto de intereses hasta el `4`.º grado de consanguinidad y `2`.º grado de afinidad.
  - Art. 10: Presidente de la Comisión dura `2` años, elegido por mayoría.
  - Art. 15: destitución por culpa grave calificada por al menos `2/3` de los miembros de la Comisión.
  - Art. 19–21: procedimiento sancionatorio interno: `15` días de término para contestación, convocatoria dentro de `3` días hábiles siguientes, `15` días para pruebas, `10` días para valoración y máximo `10` días para resolución.
  - DT1: convocatoria a colegios electorales dentro de `60` días posteriores a vigencia.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ComisionDeControlCivicoDeLaCorrupcion

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (26/26 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-la-comision-de-control-civico-de-la-corrupcion"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 26
  , fechaVigenciaDesde := 19990812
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
  , "art-17"
  , "art-18"
  , "art-19"
  , "art-20"
  , "art-21"
  , "art-22"
  , "art-23"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ColegioElectoralArt4 where
  | conuepUniversidades
  | gremiosProfesionales
  | mediosYPeriodistas
  | camarasProduccion
  | centralesSindicalesIndigenasCampesinos
  | organizacionesMujeres
  | derechosHumanosYConsumidores
  deriving DecidableEq, Repr, BEq

inductive OrganoCCCCArt6 where
  | pleno
  | presidencia
  | vicepresidencia
  | delegacionesTerritoriales
  | direccionEjecutiva
  deriving DecidableEq, Repr, BEq

inductive CausalDestitucionArt15 where
  | autoAperturaOSentenciaPenalDolosa
  | violacionReservaInvestigaciones
  | culpaGraveCalificada
  | noExcusarseConflictoIntereses
  | obstaculizarInvestigaciones
  | denunciaInternaMaliciosaOTemeraria
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt5Probidad : FormalisationBoundary :=
  { unidadId := "art-5"
  , conceptoIndeterminado := "Gozar de reconocida honestidad y probidad"
  , motivoAbstencion :=
      "La evaluación de reconocida honestidad y probidad de candidatos corresponde a la valoración cívica mediante objeciones ciudadanas y colegios electorales."
  , autoridadInterprete := "Colegios Electorales y ciudadanía en etapa de impugnación"
  }

def fronteraArt15CulpaGrave : FormalisationBoundary :=
  { unidadId := "art-15"
  , conceptoIndeterminado := "Culpa grave en el ejercicio de sus funciones y denuncia maliciosa o temeraria"
  , motivoAbstencion :=
      "La calificación de culpa grave o temeridad requiere apreciación del Pleno de la Comisión con mayoría calificada de al menos dos terceras partes."
  , autoridadInterprete := "Pleno de la Comisión de Control Cívico de la Corrupción"
  }

-- ============================================================================
-- 4. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1, 2, 3, 4
def sedeCCCCQuitoArt1 (ciudad : String) (actuaPorCiudadania : Bool) : Bool :=
  ciudad == "Quito" && actuaPorCiudadania

def remiteIndiciosPenalesArt2 (hayIndiciosPenales : Bool) : Bool :=
  hayIndiciosPenales

def numeroMiembrosCCCCArt3 : Nat := 7
def aniosPeriodoMiembroArt3 : Anios := ⟨4⟩
def maxReeleccionesMiembroArt3 : Nat := 1

def integracionYReeleccionValidaArt3
    (principales suplentes reelecciones : Nat) (aniosPeriodo : Anios) : Bool :=
  decide (principales == numeroMiembrosCCCCArt3) &&
  decide (suplentes == numeroMiembrosCCCCArt3) &&
  decide (aniosPeriodo.valor == aniosPeriodoMiembroArt3.valor) &&
  decide (reelecciones ≤ maxReeleccionesMiembroArt3)

def diasAnticipacionConvocatoriaTSEArt4 : Dias := ⟨30⟩

def convocatoriaColegioValidaArt4
    (_colegio : ColegioElectoralArt4)
    (esDirigenteAuspiciante : Bool)
    (diasAnticipacion : Dias) : Bool :=
  !esDirigenteAuspiciante && decide (diasAnticipacion.valor ≥ diasAnticipacionConvocatoriaTSEArt4.valor)

-- Art. 5, 6
def edadMinimaStrictaMiembroArt5 : Anios := ⟨30⟩

def cumpleRequisitosMiembroArt5
    (ecuatoriano : Bool)
    (edad : Anios)
    (sinImpedimentoLegal reconocidaProbidad sinFuncionPartidista : Bool) : Bool :=
  ecuatoriano &&
  decide (edad.valor > edadMinimaStrictaMiembroArt5.valor) &&
  sinImpedimentoLegal &&
  reconocidaProbidad &&
  sinFuncionPartidista

def esOrganoCCCCArt6 (o : OrganoCCCCArt6) : Bool :=
  match o with
  | .pleno | .presidencia | .vicepresidencia | .delegacionesTerritoriales | .direccionEjecutiva => true

-- Art. 7, 8, 9
def plazoPlanNacionalDiasArt7 : Dias := ⟨120⟩
def plazoEntregaInformacionDiasArt7 : Dias := ⟨20⟩

def planNacionalEnPlazoArt7 (diasDesdeInicio : Dias) : Bool :=
  decide (diasDesdeInicio.valor ≤ plazoPlanNacionalDiasArt7.valor)

def entregaInformacionEnPlazoArt7 (diasRespuesta : Dias) : Bool :=
  decide (diasRespuesta.valor ≤ plazoEntregaInformacionDiasArt7.valor)

def maxGradoConsanguinidadArt8 : Nat := 4
def maxGradoAfinidadArt8 : Nat := 2

def existeImpedimentoParentescoArt8 (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  (gradoConsanguinidad > 0 && decide (gradoConsanguinidad ≤ maxGradoConsanguinidadArt8)) ||
  (gradoAfinidad > 0 && decide (gradoAfinidad ≤ maxGradoAfinidadArt8))

def tieneFueroCorteSupremaArt9 (esMiembroCCCC : Bool) : Bool :=
  esMiembroCCCC

-- Art. 10, 11, 12, 13, 14
def aniosPeriodoPresidenteArt10 : Anios := ⟨2⟩

def eleccionPresidenteValidaArt10 (votosAFavor totalMiembros : Nat) (periodo : Anios) : Bool :=
  decide (votosAFavor * 2 > totalMiembros) && decide (periodo.valor == aniosPeriodoPresidenteArt10.valor)

def deberRepresentacionEInformeArt11 (presentaInformeAnual : Bool) : Bool :=
  presentaInformeAnual

def reemplazoVicepresidenteArt12 (ausenciaDefinitiva designaNuevoVice : Bool) : Bool :=
  if ausenciaDefinitiva then designaNuevoVice else true

def cumpleRequisitosDirectorEjecutivoArt13 (cumpleArt5 tieneTituloUniversitario : Bool) : Bool :=
  cumpleArt5 && tieneTituloUniversitario

def atribucionDirectorEjecutivoArt14 (elaboraProforma gestionAdminFinanciera : Bool) : Bool :=
  elaboraProforma && gestionAdminFinanciera

-- Art. 15, 16, 17, 18
def procedeDestitucionArt15
    (c : CausalDestitucionArt15) (votosCulpaGrave totalMiembros : Nat) : Bool :=
  match c with
  | .culpaGraveCalificada => totalMiembros > 0 && decide (votosCulpaGrave * 3 ≥ totalMiembros * 2)
  | .autoAperturaOSentenciaPenalDolosa => true
  | .violacionReservaInvestigaciones => true
  | .noExcusarseConflictoIntereses => true
  | .obstaculizarInvestigaciones => true
  | .denunciaInternaMaliciosaOTemeraria => true

def conllevaSuspensionInmediataArt16 (c : CausalDestitucionArt15) : Bool :=
  match c with
  | .violacionReservaInvestigaciones => true
  | .culpaGraveCalificada => true
  | .noExcusarseConflictoIntereses => true
  | .obstaculizarInvestigaciones => true
  | .autoAperturaOSentenciaPenalDolosa => false
  | .denunciaInternaMaliciosaOTemeraria => false

def inicioProcesoSancionatorioArt17 (deOficio porDenuncia : Bool) : Bool :=
  deOficio || porDenuncia

def denunciaAdmisibleArt18
    (reconocidaAntePresidente porEscritoFundamentada mantieneReserva : Bool) : Bool :=
  reconocidaAntePresidente && porEscritoFundamentada && mantieneReserva

-- Art. 19, 20, 21, 22, 23 y Disposiciones
def terminoContestacionDiasArt19 : Dias := ⟨15⟩
def diasConvocatoriaPruebaArt20 : Dias := ⟨3⟩
def terminoPruebaDiasArt20 : Dias := ⟨15⟩
def terminoValoracionDiasArt21 : Dias := ⟨10⟩
def terminoResolucionDiasArt21 : Dias := ⟨10⟩

def contestacionEnTerminoArt19 (diasDesdeCitacion : Dias) : Bool :=
  decide (diasDesdeCitacion.valor ≤ terminoContestacionDiasArt19.valor)

def etapaPruebaEnTerminosArt20 (diasConvocatoria diasActuacionPrueba : Dias) : Bool :=
  decide (diasConvocatoria.valor ≤ diasConvocatoriaPruebaArt20.valor) &&
  decide (diasActuacionPrueba.valor ≤ terminoPruebaDiasArt20.valor)

def valoracionYResolucionEnTerminosArt21 (diasValoracion diasResolucion : Dias) : Bool :=
  decide (diasValoracion.valor ≤ terminoValoracionDiasArt21.valor) &&
  decide (diasResolucion.valor ≤ terminoResolucionDiasArt21.valor)

def resolucionAdoptadaPorMayoriaArt22 (votosAFavor totalMiembros : Nat) (unaSolaSesion : Bool) : Bool :=
  unaSolaSesion && decide (votosAFavor * 2 > totalMiembros)

def financiamientoEnPGEArt23 (constaEnPresupuestoGeneral : Bool) : Bool :=
  constaEnPresupuestoGeneral

def plazoConvocatoriaInicialTSEDiasDT1 : Dias := ⟨60⟩

def convocatoriaInicialEnPlazoDT1 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoConvocatoriaInicialTSEDiasDT1.valor)

def continuidadMiembrosDesignadosDT2 (hastaReemplazoConformeLey : Bool) : Bool :=
  hastaReemplazoConformeLey

def reglamentoPorPresidenteDFU (expedidoPorPresidente : Bool) : Bool :=
  expedidoPorPresidente

-- ============================================================================
-- 5. Clasificación exhaustiva 26/26
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Naturaleza jurídica pública autónoma, sede en Quito y representación ciudadana de la CCCC."
    , funcionesAsociadas := ["sedeCCCCQuitoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Prevención e investigación de corrupción y remisión de indicios penales a Fiscalía, CGE o jueces."
    , funcionesAsociadas := ["remiteIndiciosPenalesArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Integración de 7 miembros principales y 7 suplentes, período de 4 años y una reelección."
    , funcionesAsociadas := ["integracionYReeleccionValidaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_derrotable
    , resumen := "Designación por 7 colegios electorales convocados con 30 días de anticipación, excluyendo dirigentes salvo separación."
    , funcionesAsociadas := ["convocatoriaColegioValidaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Requisitos de elegibilidad: ecuatoriano, mayor de 30 años, sin impedimento, probidad y no militancia partidista."
    , funcionesAsociadas := ["cumpleRequisitosMiembroArt5", "fronteraArt5Probidad"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Órganos constitutivos de la Comisión de Control Cívico de la Corrupción."
    , funcionesAsociadas := ["esOrganoCCCCArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de la CCCC: plan nacional en 120 días y entrega obligatoria de información en 20 días."
    , funcionesAsociadas := ["planNacionalEnPlazoArt7", "entregaInformacionEnPlazoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Obligaciones de declaración patrimonial, reserva absoluta y excusa hasta 4.º grado consanguinidad y 2.º afinidad."
    , funcionesAsociadas := ["existeImpedimentoParentescoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Fuero de Corte Suprema para los miembros de la Comisión."
    , funcionesAsociadas := ["tieneFueroCorteSupremaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Elección por mayoría del Presidente por período de 2 años reelegible."
    , funcionesAsociadas := ["eleccionPresidenteValidaArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Presidente e informe anual a la ciudadanía vía Congreso Nacional."
    , funcionesAsociadas := ["deberRepresentacionEInformeArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Elección y régimen de reemplazo temporal o definitivo del Vicepresidente."
    , funcionesAsociadas := ["reemplazoVicepresidenteArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Nombramiento y requisitos (Art. 5 + título universitario) del Director Ejecutivo de libre remoción."
    , funcionesAsociadas := ["cumpleRequisitosDirectorEjecutivoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Funciones administrativas, financieras y presupuestarias del Director Ejecutivo."
    , funcionesAsociadas := ["atribucionDirectorEjecutivoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Causales taxativas de destitución de miembros; culpa grave requiere calificación de al menos 2/3."
    , funcionesAsociadas := ["procedeDestitucionArt15", "fronteraArt15CulpaGrave"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Suspensión inmediata en el cargo durante juzgamiento por causales b), c), d) y e) del Art. 15."
    , funcionesAsociadas := ["conllevaSuspensionInmediataArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Inicio de oficio o por denuncia del procedimiento de investigación contra un miembro."
    , funcionesAsociadas := ["inicioProcesoSancionatorioArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Formalización escrita, reconocimiento ante Presidente y reserva en denuncias internas o ciudadanas."
    , funcionesAsociadas := ["denunciaAdmisibleArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Archivo motivado o calificación y citación con término de 15 días para contestar."
    , funcionesAsociadas := ["contestacionEnTerminoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Convocatoria dentro de 3 días hábiles siguientes y término probatorio de 15 días."
    , funcionesAsociadas := ["etapaPruebaEnTerminosArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Término de 10 días para valoración de pruebas y máximo 10 días para resolver."
    , funcionesAsociadas := ["valoracionYResolucionEnTerminosArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Adopción de resoluciones por mayoría en una sola sesión, impugnable solo ante Corte Constitucional."
    , funcionesAsociadas := ["resolucionAdoptadaPorMayoriaArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Financiamiento de la Comisión con cargo al Presupuesto General del Estado."
    , funcionesAsociadas := ["financiamientoEnPGEArt23"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días desde la vigencia para que el TSE convoque a colegios electorales."
    , funcionesAsociadas := ["convocatoriaInicialEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad en funciones de miembros designados hasta su reemplazo legal."
    , funcionesAsociadas := ["continuidadMiembrosDesignadosDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Competencia del Presidente de la República para dictar el Reglamento de aplicación."
    , funcionesAsociadas := ["reglamentoPorPresidenteDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_edad_30_o_menor_inelegible_art5 :
    ∀ (e : Anios),
      e.valor ≤ 30 →
      cumpleRequisitosMiembroArt5 true e true true true = false := by
  intro e he
  unfold cumpleRequisitosMiembroArt5 edadMinimaStrictaMiembroArt5
  have h : ¬ (e.valor > 30) := by omega
  simp [h]

theorem thm_causal_a_o_f_no_suspende_art16 :
    conllevaSuspensionInmediataArt16 .autoAperturaOSentenciaPenalDolosa = false ∧
    conllevaSuspensionInmediataArt16 .denunciaInternaMaliciosaOTemeraria = false := by
  exact ⟨rfl, rfl⟩

theorem thm_cuarto_consanguinidad_impedido_art8 :
    ∀ (af : Nat), existeImpedimentoParentescoArt8 4 af = true := by
  intro af
  rfl

theorem thm_culpa_grave_sin_dos_tercios_improcedente_art15 :
    ∀ (votos total : Nat),
      votos * 3 < total * 2 →
      procedeDestitucionArt15 .culpaGraveCalificada votos total = false := by
  intro votos total hv
  unfold procedeDestitucionArt15
  cases total with
  | zero => simp
  | succ k =>
    have h : ¬ (votos * 3 ≥ (k + 1) * 2) := by omega
    simp [h]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    sedeCCCCQuitoArt1 "Quito" true = true ∧
    remiteIndiciosPenalesArt2 true = true ∧
    -- Art. 3 fronteras: 6/7/8 miembros, 3/4/5 años, 0/1/2 reelecciones
    integracionYReeleccionValidaArt3 6 7 1 ⟨4⟩ = false ∧
    integracionYReeleccionValidaArt3 7 7 1 ⟨4⟩ = true ∧
    integracionYReeleccionValidaArt3 8 7 1 ⟨4⟩ = false ∧
    integracionYReeleccionValidaArt3 7 7 1 ⟨3⟩ = false ∧
    integracionYReeleccionValidaArt3 7 7 1 ⟨5⟩ = false ∧
    integracionYReeleccionValidaArt3 7 7 2 ⟨4⟩ = false ∧
    -- Art. 4 frontera: 29/30/31 días
    convocatoriaColegioValidaArt4 .conuepUniversidades false ⟨29⟩ = false ∧
    convocatoriaColegioValidaArt4 .conuepUniversidades false ⟨30⟩ = true ∧
    convocatoriaColegioValidaArt4 .conuepUniversidades false ⟨31⟩ = true ∧
    -- Art. 5 frontera estricta > 30: 29/30/31 años
    cumpleRequisitosMiembroArt5 true ⟨29⟩ true true true = false ∧
    cumpleRequisitosMiembroArt5 true ⟨30⟩ true true true = false ∧
    cumpleRequisitosMiembroArt5 true ⟨31⟩ true true true = true ∧
    esOrganoCCCCArt6 .pleno = true ∧
    -- Art. 7 fronteras: 119/120/121 días y 19/20/21 días
    planNacionalEnPlazoArt7 ⟨119⟩ = true ∧
    planNacionalEnPlazoArt7 ⟨120⟩ = true ∧
    planNacionalEnPlazoArt7 ⟨121⟩ = false ∧
    entregaInformacionEnPlazoArt7 ⟨19⟩ = true ∧
    entregaInformacionEnPlazoArt7 ⟨20⟩ = true ∧
    entregaInformacionEnPlazoArt7 ⟨21⟩ = false ∧
    -- Art. 8 fronteras: consanguinidad 3/4/5, afinidad 1/2/3
    existeImpedimentoParentescoArt8 3 0 = true ∧
    existeImpedimentoParentescoArt8 4 0 = true ∧
    existeImpedimentoParentescoArt8 5 0 = false ∧
    existeImpedimentoParentescoArt8 0 1 = true ∧
    existeImpedimentoParentescoArt8 0 2 = true ∧
    existeImpedimentoParentescoArt8 0 3 = false ∧
    tieneFueroCorteSupremaArt9 true = true ∧
    -- Art. 10 fronteras: 1/2/3 años y mayoría (sobre 7 -> 3/4)
    eleccionPresidenteValidaArt10 3 7 ⟨2⟩ = false ∧
    eleccionPresidenteValidaArt10 4 7 ⟨2⟩ = true ∧
    eleccionPresidenteValidaArt10 4 7 ⟨1⟩ = false ∧
    eleccionPresidenteValidaArt10 4 7 ⟨3⟩ = false ∧
    deberRepresentacionEInformeArt11 true = true ∧
    reemplazoVicepresidenteArt12 true true = true ∧
    cumpleRequisitosDirectorEjecutivoArt13 true true = true ∧
    atribucionDirectorEjecutivoArt14 true true = true ∧
    -- Art. 15..23 fronteras: culpa grave 2/3 (sobre 6 -> 3/4), plazos 14/15/16, 2/3/4, 9/10/11
    procedeDestitucionArt15 .culpaGraveCalificada 3 6 = false ∧
    procedeDestitucionArt15 .culpaGraveCalificada 4 6 = true ∧
    conllevaSuspensionInmediataArt16 .culpaGraveCalificada = true ∧
    inicioProcesoSancionatorioArt17 true false = true ∧
    denunciaAdmisibleArt18 true true true = true ∧
    contestacionEnTerminoArt19 ⟨14⟩ = true ∧
    contestacionEnTerminoArt19 ⟨15⟩ = true ∧
    contestacionEnTerminoArt19 ⟨16⟩ = false ∧
    etapaPruebaEnTerminosArt20 ⟨2⟩ ⟨15⟩ = true ∧
    etapaPruebaEnTerminosArt20 ⟨3⟩ ⟨15⟩ = true ∧
    etapaPruebaEnTerminosArt20 ⟨4⟩ ⟨15⟩ = false ∧
    etapaPruebaEnTerminosArt20 ⟨3⟩ ⟨14⟩ = true ∧
    etapaPruebaEnTerminosArt20 ⟨3⟩ ⟨16⟩ = false ∧
    valoracionYResolucionEnTerminosArt21 ⟨9⟩ ⟨10⟩ = true ∧
    valoracionYResolucionEnTerminosArt21 ⟨10⟩ ⟨10⟩ = true ∧
    valoracionYResolucionEnTerminosArt21 ⟨11⟩ ⟨10⟩ = false ∧
    valoracionYResolucionEnTerminosArt21 ⟨10⟩ ⟨9⟩ = true ∧
    valoracionYResolucionEnTerminosArt21 ⟨10⟩ ⟨11⟩ = false ∧
    resolucionAdoptadaPorMayoriaArt22 4 7 true = true ∧
    financiamientoEnPGEArt23 true = true ∧
    -- Disposiciones: DT1 (59/60/61 días), DT2, DFU
    convocatoriaInicialEnPlazoDT1 ⟨59⟩ = true ∧
    convocatoriaInicialEnPlazoDT1 ⟨60⟩ = true ∧
    convocatoriaInicialEnPlazoDT1 ⟨61⟩ = false ∧
    continuidadMiembrosDesignadosDT2 true = true ∧
    reglamentoPorPresidenteDFU true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ComisionDeControlCivicoDeLaCorrupcion
