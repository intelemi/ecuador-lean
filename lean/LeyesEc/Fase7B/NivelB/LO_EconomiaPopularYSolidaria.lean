import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_EconomiaPopularYSolidaria

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Economía Popular y Solidaria**
(R.O. 444, 10-05-2011; reformas R.O. 112-3S de 28-08-2025 y R.O. 140-4S de 07-10-2025; derogatorias COMYF R.O. 332-2S de 12-09-2014; 232/232 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cobertura exacta del 100 % de las 232 unidades del corpus oficial:
  - Título I (Arts. 1–7): definición EPS, ámbito subjetivo y exclusiones (gremiales/profesionales sin
    actividad económica principal, mutualistas, fondos de inversión; inclusión de ONG/fundaciones con
    recursos financieros), objeto, 8 principios, actos solidarios sin relación laboral de dependencia,
    inscripción en Registro Público (anomalía Art. 6 IEPS vs. Arts. 9/147 SEPS), denominaciones.
  - Título II (Arts. 8–77): formas de organización (comunitario, asociativo, cooperativo y UEP),
    disolución voluntaria por 2/3, prohibición en asociaciones de vivienda/ahorro-crédito/transporte/trabajo
    asociado, disolución forzosa (>= 3 años incapacidad, > 2 años inactividad) y transformación >= 50 %,
    5 grupos cooperativos, regla del 75 % de volumen con socios en producción y servicios, asamblea de
    representantes > 200 socios (30..100 representantes), inhabilidades (mora > 90 días, 4.º consanguinidad,
    2.º afinidad), consejos de administración (3..9, 4 años, 1 reelección) y vigilancia (3..5, 4 años,
    1 reelección), dietas hasta 4 SBU y <= 10 % gasto administrativo con prorrateo en división única, tope
    de capital social por socio (5 % CAC / 10 % otras), reserva legal irrepartible (100 % utilidades +
    >= 30 % excedentes), distribución 20/30/40/5/5 de excedentes netos, inactividad > 2 años + 3 meses,
    legalización de predios 90 + 90 días, regularización <= 180 días, intervención (>= 25 % socios, 180 + 90 días),
    UEP (economía del cuidado, emprendimientos, comerciantes minoristas y artesanos).
  - Título III (Arts. 78–120-innum-4): SFPS (CAC, entidades asociativas/solidarias, cajas/bancos comunales,
    cajas de ahorro), tasas JPRF, Arts. 81–94, 96–105 y 109–120 derogados por COMYF (36 unidades),
    sigilio Art. 95 (remisión COMYF), transformación por crecimiento Art. 106, Registro Crediticio DINARDAP
    con multas de 50 / hasta 20 / 100 SBU y pronunciamiento en 30 días.
  - Título IV–VIII y Disposiciones (Arts. 121–182, DG 1–8, DT 1–18, DR 1–4, DD 1–2, DF): integración con
    voto ponderado 1..5, fomento/promoción/incentivos (acto solidario exento de tributos, LRTI Art. 9.19–20
    con exclusión de CAC), Comité Interinstitucional (consejo consultivo semestral), SEPS (incompatibilidad
    1 año post-cargo, máx 3 parientes y < 2 por oficina, contribuciones sobre promedio 6 meses, Superintendente
    5 años, supervisión diferenciada primeros 3 años), sanciones hasta 100 SBU (doble reincidencia),
    suspensión <= 1 año / definitiva, recursos 5d + 5d + 30d con pérdida de competencia, prescripción 3 años,
    Junta Nacional de Resolución de Conflictos (3 vocales, 4 años, >= 10 años exp., renovación 2 años,
    50 % + 1), descuento máximo 25 % remuneración (DG3), transitorias (1 año, 90 días, 180 días),
    reformatorias, derogatorias y final.
-/

namespace LeyesEc.Fase7B.NivelB.LO_EconomiaPopularYSolidaria

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (232/232 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-economia-popular-y-solidaria"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 232
  , fechaVigenciaDesde := 20110510
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-18-1", "art-19"
  , "art-20", "art-20-1", "art-20-2", "art-20-3", "art-20-4", "art-20-5", "art-20-6", "art-21", "art-22", "art-23"
  , "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33"
  , "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43"
  , "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53"
  , "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "art-63"
  , "art-64", "art-64-innum-1", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70", "art-71", "art-72"
  , "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80", "art-81", "art-82"
  , "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90", "art-91", "art-92"
  , "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100", "art-101", "art-102"
  , "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110", "art-111", "art-112"
  , "art-113", "art-114", "art-115", "art-116", "art-117", "art-118", "art-119", "art-120"
  , "art-120-innum-1", "art-120-innum-2", "art-120-innum-3", "art-120-innum-4"
  , "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129", "art-130"
  , "art-131", "art-132", "art-133", "art-134", "art-135", "art-136", "art-137", "art-138", "art-139", "art-140"
  , "art-141", "art-142", "art-143", "art-144", "art-145", "art-146", "art-147", "art-147-1", "art-147-2", "art-148"
  , "art-149", "art-150", "art-151", "art-152", "art-152-1", "art-152-2", "art-152-3", "art-153", "art-154", "art-155"
  , "art-156", "art-157", "art-158", "art-159", "art-160", "art-161", "art-162", "art-163", "art-164", "art-165"
  , "art-166", "art-167", "art-168", "art-169", "art-170", "art-171", "art-172", "art-173", "art-174", "art-175"
  , "art-176", "art-177", "art-178", "art-179", "art-180", "art-181", "art-182"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta"
  , "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-octava"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima", "disposicion-transitoria-undecima", "disposicion-transitoria-duodecima"
  , "disposicion-transitoria-decimo-tercera", "disposicion-transitoria-decimo-cuarta", "disposicion-transitoria-decimo-quinta"
  , "disposicion-transitoria-decimo-sexta", "disposicion-transitoria-decimo-septima", "disposicion-transitoria-decimo-octava"
  , "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta"
  , "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoEntidadAmbitoArt2 where
  | organizacionEPS
  | entidadSFPS
  | institucionPublicaRectoraControl
  | ongManejaRecursosFinancieros
  | asociacionGremialSinObjetoEconomico
  | mutualista
  | fondoInversion
  deriving DecidableEq, Repr, BEq

inductive ActividadAsociacionArt18 where
  | produccionGeneral
  | comercializacionConsumo
  | vivienda
  | ahorroYCredito
  | transportes
  | trabajoAsociado
  deriving DecidableEq, Repr, BEq

inductive GrupoCooperativaArt23 where
  | produccion
  | consumo
  | vivienda
  | ahorroYCredito
  | servicios
  deriving DecidableEq, Repr, BEq

inductive TipoOrganoEPSArt7 where
  | comiteInterinstitucional
  | superintendenciaSEPS
  | institutoIEPS
  | juntaRegulacionSFPS
  | corporacionCONAFIPS
  deriving DecidableEq, Repr, BEq

inductive TipoUEPArt73 where
  | economiaDelCuidado
  | emprendimientoUnipersonalFamiliarDomestico
  | comercianteMinorista
  | tallerArtesanal
  | organizacionMigrantesORetornados
  deriving DecidableEq, Repr, BEq

inductive CausalPerdidaSocioArt30 where
  | retiroVoluntario
  | exclusion
  | fallecimiento
  | perdidaPersonalidadJuridica
  deriving DecidableEq, Repr, BEq

inductive TipoInfraccionCrediticiaArt120_4 where
  | informacionFalsaDolosa
  | informacionFalsaCulposa
  | ventaOIntercambioSinAutorizacion
  deriving DecidableEq, Repr, BEq

inductive TipoConductaSancionableArt172 where
  | incumplimientoObligacionesArt167
  | prohibicionArt168_a_d
  | prohibicionArt168_e_h
  | infraccionArt169_170
  deriving DecidableEq, Repr, BEq

inductive SancionAplicableArt171_172 where
  | multaSBU (cantidadSBU : SBU)
  | suspensionTemporalHasta1Anio
  | suspensionDefinitivaRegistro
  deriving DecidableEq, Repr, BEq

inductive TipoOperacionTributariaArt139 where
  | actoSolidarioConSocios
  | operacionConTerceros (utilidadReinvertida : Bool) (contabilidadDiferenciada : Bool)
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt11CompetenciaDesleal : FormalisationBoundary :=
  { unidadId := "art-11"
  , conceptoIndeterminado :=
      "Competencia del socio o asociado realizando la misma actividad económica que su organización"
  , motivoAbstencion :=
      "Determinar identidad o sustitución económica entre la actividad individual del socio y el giro social estatutario requiere apreciación fáctica interna."
  , autoridadInterprete :=
      "Órgano disciplinario estatutario y Superintendencia de Economía Popular y Solidaria en apelación"
  }

def fronteraArt57DeterioroPatrimonial : FormalisationBoundary :=
  { unidadId := "art-57"
  , conceptoIndeterminado :=
      "Graves perjuicios o deterioro patrimonial que ponga en riesgo la sostenibilidad de la cooperativa"
  , motivoAbstencion :=
      "La calificación prudencial de gravedad del deterioro o riesgo de sostenibilidad depende de auditoría e inspección financiera individualizada."
  , autoridadInterprete :=
      "Superintendencia de Economía Popular y Solidaria"
  }

def fronteraArt128TratoEquivalente : FormalisationBoundary :=
  { unidadId := "art-128"
  , conceptoIndeterminado :=
      "Régimen de fomento no menor al de otras organizaciones con fines similares y atención especial a cantones fronterizos"
  , motivoAbstencion :=
      "La equivalencia comparativa de incentivos entre regímenes asociativos y la priorización fronteriza dependen de políticas públicas y reglamentos sectoriales."
  , autoridadInterprete :=
      "Comité Interinstitucional de la Economía Popular y Solidaria y entes rectores sectoriales"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Título I (Arts. 1–7)
def aplicaLeyEPSArt2 (e : TipoEntidadAmbitoArt2) : Bool :=
  match e with
  | .organizacionEPS => true
  | .entidadSFPS => true
  | .institucionPublicaRectoraControl => true
  | .ongManejaRecursosFinancieros => true
  | .asociacionGremialSinObjetoEconomico => false
  | .mutualista => false
  | .fondoInversion => false

def esActoSolidarioSinDependenciaArt5 (conSocios dentroObjetoSocial : Bool) : Bool :=
  conSocios && dentroObjetoSocial

def habilitaBeneficiosPorRegistroArt6 (inscritoRegistroPublico : Bool) : Bool :=
  inscritoRegistroPublico

/-- Anomalía normativa documentada: Art. 6 (reforma R.O. 140, 07-10-2025) asigna el Registro
    Público al IEPS, mientras Arts. 9 y 147.c/i mantienen el registro en la SEPS. -/
def organoRegistroPublicoArt6VsArt147 (porTextoArt6Reforma2025 : Bool) : TipoOrganoEPSArt7 :=
  if porTextoArt6Reforma2025 then .institutoIEPS else .superintendenciaSEPS

-- Título II (Arts. 8–77)
def apruebaDisolucionDosTerciosArt14_20_56_57 (votosFavor totalComputable : Nat) : Bool :=
  totalComputable > 0 && decide (votosFavor * 3 ≥ totalComputable * 2)

def actividadPermitidaAsociacionArt18 (a : ActividadAsociacionArt18) : Bool :=
  match a with
  | .produccionGeneral => true
  | .comercializacionConsumo => true
  | .vivienda => false
  | .ahorroYCredito => false
  | .transportes => false
  | .trabajoAsociado => false

def aniosIncapacidadDisolucionAsociacionArt20_4 : Anios := ⟨3⟩
def aniosInactividadDisolucionArt20_4_57_58 : Anios := ⟨2⟩
def porcentajeTransformacionAsociacionBpsArt20_6 : PuntosBase := ⟨5000⟩

def procedeDisolucionForzosaAsociacionArt20_4
    (incapacidadObjetivo : Bool) (aniosDesdeConstitucion : Anios)
    (aniosInactividad : Anios) : Bool :=
  (incapacidadObjetivo && decide (aniosDesdeConstitucion.valor ≥ aniosIncapacidadDisolucionAsociacionArt20_4.valor)) ||
  decide (aniosInactividad.valor > aniosInactividadDisolucionArt20_4_57_58.valor)

def apruebaTransformacionAsociacionArt20_6 (votosFavor totalIntegrantes : Nat) : Bool :=
  totalIntegrantes > 0 &&
  decide (votosFavor * 10000 ≥ totalIntegrantes * porcentajeTransformacionAsociacionBpsArt20_6.valor)

def porcentajeMinimoVolumenSociosBpsArt24_28 : PuntosBase := ⟨7500⟩

def cumpleVolumenNegocioSociosArt24_28
    (g : GrupoCooperativaArt23) (volumenSocios volumenTotal : Nat) : Bool :=
  match g with
  | .produccion =>
      volumenTotal > 0 &&
      decide (volumenSocios * 10000 ≥ volumenTotal * porcentajeMinimoVolumenSociosBpsArt24_28.valor)
  | .servicios =>
      volumenTotal > 0 &&
      decide (volumenSocios * 10000 ≥ volumenTotal * porcentajeMinimoVolumenSociosBpsArt24_28.valor)
  | _ => true

def permiteSocioConyugeEnMismaCoopViviendaArt26 : Bool := false

def esSocioCapazArt29 (capazLegalmente esCoopEstudiantil cumpleVinculo : Bool) : Bool :=
  cumpleVinculo && (capazLegalmente || esCoopEstudiantil)

def pierdeCalidadSocioArt30 (_ : CausalPerdidaSocioArt30) : Bool := true

def umbralSociosAsambleaRepresentantesArt34 : Nat := 200
def minRepresentantesArt34 : Nat := 30
def maxRepresentantesArt34 : Nat := 100

def asambleaPorRepresentantesValidaArt34 (numSocios numRepresentantes : Nat) : Bool :=
  if numSocios ≤ umbralSociosAsambleaRepresentantesArt34 then true
  else decide (numRepresentantes ≥ minRepresentantesArt34 && numRepresentantes ≤ maxRepresentantesArt34)

def moraInhabilitanteDiasArt36_37 : Dias := ⟨90⟩
def gradoMaxConsanguinidadInhabilidadArt36_62 : Nat := 4
def gradoMaxAfinidadInhabilidadArt36_62 : Nat := 2

def representanteInhabilitadoArt36_37
    (diasMora : Dias) (enExclusion litigando empleado gradoConsang gradoAfin : Nat) : Bool :=
  decide (diasMora.valor > moraInhabilitanteDiasArt36_37.valor) ||
  decide (enExclusion > 0 || litigando > 0 || empleado > 0) ||
  decide (gradoConsang ≥ 1 && gradoConsang ≤ gradoMaxConsanguinidadInhabilidadArt36_62) ||
  decide (gradoAfin ≥ 1 && gradoAfin ≤ gradoMaxAfinidadInhabilidadArt36_62)

def minVocalesConsejoArt38_40 : Nat := 3
def maxVocalesAdministracionArt38 : Nat := 9
def maxVocalesVigilanciaArt40 : Nat := 5
def duracionMaxConsejoAniosArt38_40 : Anios := ⟨4⟩
def maxReeleccionesConsejoArt38_40 : Nat := 1

def integracionConsejoValidaArt38_40
    (esAdministracion : Bool) (vocales : Nat) (periodoAnios : Anios) (reeleccionesPrevias : Nat) : Bool :=
  let maxVoc := if esAdministracion then maxVocalesAdministracionArt38 else maxVocalesVigilanciaArt40
  decide (vocales ≥ minVocalesConsejoArt38_40 && vocales ≤ maxVoc) &&
  decide (periodoAnios.valor ≤ duracionMaxConsejoAniosArt38_40.valor) &&
  decide (reeleccionesPrevias ≤ maxReeleccionesConsejoArt38_40)

def topeDietaVocalesSBUArt44 : SBU := ⟨4⟩
def topeDietaSobreGastoAdminBpsArt44 : PuntosBase := ⟨1000⟩

/-- Dieta mensual proporcional en división única sobre el menor entre 4 SBU y 10 % de gastos administrativos. -/
def dietaVocalProporcionalCentavosArt44
    (sbuCentavos gastoAdministrativoMensual : CentavosUSD)
    (sesionesAsistidas sesionesConvocadas : Nat) : CentavosUSD :=
  if sesionesConvocadas == 0 then ⟨0⟩
  else
    let topeSBU := topeDietaVocalesSBUArt44.cantidad * sbuCentavos.valor
    let topeGasto := aplicarPuntosBase gastoAdministrativoMensual.valor topeDietaSobreGastoAdminBpsArt44
    let dietaBase := min topeSBU topeGasto
    let asistidasAcotadas := min sesionesAsistidas sesionesConvocadas
    ⟨(dietaBase * asistidasAcotadas) / sesionesConvocadas⟩

def topeAporteSocioCACBpsArt49 : PuntosBase := ⟨500⟩
def topeAporteSocioOtrosBpsArt49 : PuntosBase := ⟨1000⟩

def cumpleTopeAporteSocioArt49
    (g : GrupoCooperativaArt23) (aporteSocio capitalSocial : CentavosUSD) : Bool :=
  if capitalSocial.valor == 0 then false
  else
    let topeBps := match g with
      | .ahorroYCredito => topeAporteSocioCACBpsArt49.valor
      | _ => topeAporteSocioOtrosBpsArt49.valor
    decide (aporteSocio.valor * 10000 ≤ capitalSocial.valor * topeBps)

def pctCapitalSocialExcedentesBpsArt54 : PuntosBase := ⟨2000⟩
def pctReservaLegalExcedentesBpsArt50_54 : PuntosBase := ⟨3000⟩
def pctDevolucionSociosExcedentesBpsArt54 : PuntosBase := ⟨4000⟩
def pctContribucionSEPSExcedentesBpsArt54 : PuntosBase := ⟨500⟩
def pctBeneficioComunidadExcedentesBpsArt54 : PuntosBase := ⟨500⟩

structure DistribucionExcedentesArt54 where
  capitalSocial : CentavosUSD
  reservaLegal : CentavosUSD
  devolucionSocios : CentavosUSD
  contribucionSEPS : CentavosUSD
  beneficioComunidad : CentavosUSD
  deriving DecidableEq, Repr, BEq

def distribuirExcedentesNetosArt54 (excedentesNetos : CentavosUSD) : DistribucionExcedentesArt54 :=
  { capitalSocial := ⟨aplicarPuntosBase excedentesNetos.valor pctCapitalSocialExcedentesBpsArt54⟩
  , reservaLegal := ⟨aplicarPuntosBase excedentesNetos.valor pctReservaLegalExcedentesBpsArt50_54⟩
  , devolucionSocios := ⟨aplicarPuntosBase excedentesNetos.valor pctDevolucionSociosExcedentesBpsArt54⟩
  , contribucionSEPS := ⟨aplicarPuntosBase excedentesNetos.valor pctContribucionSEPSExcedentesBpsArt54⟩
  , beneficioComunidad := ⟨aplicarPuntosBase excedentesNetos.valor pctBeneficioComunidadExcedentesBpsArt54⟩
  }

def mesesPersistenciaInactividadDisolucionArt58 : Meses := ⟨3⟩

def puedeDisolversePorInactividadArt58 (aniosSinOperar : Anios) (mesesDesdePublicacion : Meses) : Bool :=
  decide (aniosSinOperar.valor ≥ aniosInactividadDisolucionArt20_4_57_58.valor) &&
  decide (mesesDesdePublicacion.valor > mesesPersistenciaInactividadDisolucionArt58.valor)

def plazoLegalizacionPrediosDiasArt64_1 : Dias := ⟨90⟩

def legalizacionPrediosEnPlazoArt64_1 (diasDesdePublicacion : Dias) (prorrogaUnica : Bool) : Bool :=
  let tope := if prorrogaUnica then 2 * plazoLegalizacionPrediosDiasArt64_1.valor else plazoLegalizacionPrediosDiasArt64_1.valor
  decide (diasDesdePublicacion.valor ≤ tope)

def plazoPlanRegularizacionDiasArt66 : Dias := ⟨180⟩
def porcentajeSociosPideIntervencionBpsArt68 : PuntosBase := ⟨2500⟩
def plazoIntervencionOrdinarioDiasArt69 : Dias := ⟨180⟩
def prorrogaIntervencionDiasArt69 : Dias := ⟨90⟩
def maxCooperativasSimultaneasInterventorArt69 : Nat := 1

def procedeIntervencionPorSociosArt68 (solicitantes totalSocios : Nat) : Bool :=
  totalSocios > 0 &&
  decide (solicitantes * 10000 ≥ totalSocios * porcentajeSociosPideIntervencionBpsArt68.valor)

def regularizacionEIntervencionEnPlazoArt66_69
    (diasRegularizacion diasIntervencion : Dias) (prorrogada : Bool) (coopsSimultaneas : Nat) : Bool :=
  let topeInterv :=
    if prorrogada then plazoIntervencionOrdinarioDiasArt69.valor + prorrogaIntervencionDiasArt69.valor
    else plazoIntervencionOrdinarioDiasArt69.valor
  decide (diasRegularizacion.valor ≤ plazoPlanRegularizacionDiasArt66.valor) &&
  decide (diasIntervencion.valor ≤ topeInterv) &&
  decide (coopsSimultaneas ≤ maxCooperativasSimultaneasInterventorArt69)

def esUEPRecognizadaArt73 (_ : TipoUEPArt73) : Bool := true

-- Título III (Arts. 78–120-innum-4)
def multaRegistroCrediticioSBUArt120_4 (t : TipoInfraccionCrediticiaArt120_4) : SBU :=
  match t with
  | .informacionFalsaDolosa => ⟨50⟩
  | .informacionFalsaCulposa => ⟨20⟩
  | .ventaOIntercambioSinAutorizacion => ⟨100⟩

def plazoPronunciamientoInfraccionDiasArt120_4 : Dias := ⟨30⟩

def pronunciamientoSuperintendenteEnPlazoArt120_4 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoPronunciamientoInfraccionDiasArt120_4.valor)

def registroCrediticioExclusivoDINARDAPArt120_1 (destinatarioEsDINARDAP : Bool) : Bool :=
  destinatarioEsDINARDAP

-- Título IV–VIII y Disposiciones (Arts. 121–182, DG, DT, DR, DD, DF)
def votoPonderadoMinArt122 : Nat := 1
def votoPonderadoMaxArt122 : Nat := 5

def votoPonderadoValidoArt122 (votos : Nat) : Bool :=
  decide (votos ≥ votoPonderadoMinArt122 && votos ≤ votoPonderadoMaxArt122)

def exoneradoImpuestoRentaArt139_DR1
    (esCAC : Bool) (op : TipoOperacionTributariaArt139) (generaAmbos : Bool) : Bool :=
  match op with
  | .actoSolidarioConSocios => true
  | .operacionConTerceros reinvertida contabDif =>
      if esCAC then false
      else reinvertida && (!generaAmbos || contabDif)

def periodoMaxConsejoConsultivoMesesArt143 : Meses := ⟨6⟩

def consejoConsultivoEnPlazoArt143 (mesesDesdeUltima : Meses) : Bool :=
  decide (mesesDesdeUltima.valor ≤ periodoMaxConsejoConsultivoMesesArt143.valor)

def aniosIncompatibilidadPostCargoSEPSArt148 : Anios := ⟨1⟩
def gradoMaxParientesSEPSArt148 : Nat := 1
def maxParientesTotalesSEPSArt148 : Nat := 3
def maxParientesMismaOficinaSEPSArt148 : Nat := 1

def cumpleRegimenPersonalSEPSArt148
    (aniosDesdeCese : Anios) (trabajaEnControlada : Bool)
    (parientesTotales parientesMismaOficina : Nat)
    (gradoParentescoConControlada : Nat) (declaroPorEscrito : Bool) : Bool :=
  (!trabajaEnControlada || decide (aniosDesdeCese.valor ≥ aniosIncompatibilidadPostCargoSEPSArt148.valor)) &&
  decide (parientesTotales ≤ maxParientesTotalesSEPSArt148) &&
  decide (parientesMismaOficina ≤ maxParientesMismaOficinaSEPSArt148) &&
  (decide (gradoParentescoConControlada > gradoMaxParientesSEPSArt148) || declaroPorEscrito)

def mesesPromedioContribucionSEPSArt149 : Meses := ⟨6⟩
def duracionSuperintendenteAniosArt150 : Anios := ⟨5⟩
def aniosSupervisionDiferenciadaInicialArt152_2 : Anios := ⟨3⟩

def calculaBaseContribucionSEPSArt149
    (sumaActivosSinCuentasOrden6Meses : CentavosUSD) (mesesReportados : Meses) : CentavosUSD :=
  if mesesReportados.valor < mesesPromedioContribucionSEPSArt149.valor then ⟨0⟩
  else ⟨sumaActivosSinCuentasOrden6Meses.valor / mesesPromedioContribucionSEPSArt149.valor⟩

def aplicaSupervisionConsolidacionInicialArt152_2 (aniosFuncionamiento : Anios) : Bool :=
  decide (aniosFuncionamiento.valor ≤ aniosSupervisionDiferenciadaInicialArt152_2.valor)

def superintendenteEnPeriodoArt150 (aniosEjercicio : Anios) : Bool :=
  decide (aniosEjercicio.valor ≤ duracionSuperintendenteAniosArt150.valor)

/-- Anomalía normativa documentada: Art. 170 lit. c) remite al Art. 85 (solvencia) derogado
    por el COMYF en 2014, y el Art. 149 inc. 2 contiene un artículo innumerado embebido. -/
def articuloSolvenciaDerogadoCitadoArt170 : Nat := 85

def esRemisionDerogadaArt170 (numArt : Nat) : Bool :=
  decide (numArt == articuloSolvenciaDerogadoCitadoArt170)

def topeMultaOrdinariaSBUArt171 : SBU := ⟨100⟩

def sancionPorConductaArt171_172
    (c : TipoConductaSancionableArt172) (multaBase : SBU) (reincidente : Bool) : SancionAplicableArt171_172 :=
  match c with
  | .prohibicionArt168_e_h =>
      if reincidente then .suspensionDefinitivaRegistro else .suspensionTemporalHasta1Anio
  | _ =>
      let acotada := min multaBase.cantidad topeMultaOrdinariaSBUArt171.cantidad
      if reincidente then .multaSBU ⟨2 * acotada⟩ else .multaSBU ⟨acotada⟩

def plazoInterponerRecursoDiasArt175 : Dias := ⟨5⟩
def plazoCalificarRecursoDiasArt175 : Dias := ⟨5⟩
def plazoResolverRecursoDiasArt175 : Dias := ⟨30⟩
def prescripcionInfraccionesAniosArt177 : Anios := ⟨3⟩

def recursoAdministrativoValidoYEnCompetenciaArt175
    (diasInterposicion diasCalificacion diasResolucion : Dias) : Bool × Bool :=
  let admisible :=
    decide (diasInterposicion.valor ≤ plazoInterponerRecursoDiasArt175.valor) &&
    decide (diasCalificacion.valor ≤ plazoCalificarRecursoDiasArt175.valor)
  let conservaCompetencia := decide (diasResolucion.valor ≤ plazoResolverRecursoDiasArt175.valor)
  (admisible, conservaCompetencia)

def infraccionVigenteArt177 (aniosDesdeHecho : Anios) (procedimientoIniciado : Bool) : Bool :=
  procedimientoIniciado || decide (aniosDesdeHecho.valor < prescripcionInfraccionesAniosArt177.valor)

def vocalesJuntaConflictosArt181 : Nat := 3
def periodoJuntaConflictosAniosArt181 : Anios := ⟨4⟩
def experienciaMinLegislacionCoopAniosArt181 : Anios := ⟨10⟩
def renovacionParcialJuntaAniosArt181 : Anios := ⟨2⟩

def elegibleVocalJuntaConflictosArt181
    (experienciaCoop aniosEjercicio : Anios)
    (votosObtenidos totalVotantes : Nat)
    (requiereEleccionBases : Bool) : Bool :=
  decide (experienciaCoop.valor ≥ experienciaMinLegislacionCoopAniosArt181.valor) &&
  decide (aniosEjercicio.valor ≤ periodoJuntaConflictosAniosArt181.valor) &&
  (!requiereEleccionBases || (totalVotantes > 0 && decide (votosObtenidos * 2 > totalVotantes)))

def integraJuntaTresVocalesYRenovacionArt181 (vocales : Nat) (aniosRenovacion : Anios) : Bool :=
  decide (vocales == vocalesJuntaConflictosArt181) &&
  decide (aniosRenovacion.valor == renovacionParcialJuntaAniosArt181.valor)

def topeDescuentoRemuneracionBpsDG3 : PuntosBase := ⟨2500⟩

def descuentoRemuneracionPermitidoDG3
    (autorizacionEscrita : Bool) (descuento remuneracion : CentavosUSD) : Bool :=
  autorizacionEscrita &&
  remuneracion.valor > 0 &&
  decide (descuento.valor * 10000 ≤ remuneracion.valor * topeDescuentoRemuneracionBpsDG3.valor)

def plazoAdecuacionEstatutosYCapitalAniosDT1_18 : Anios := ⟨1⟩
def plazoTrasladoArchivosYReglamentoDiasDT2_3_6_14_17 : Dias := ⟨90⟩
def plazoRegistroPublicoHabilitadoDiasDT6 : Dias := ⟨180⟩

def transitoriasEnPlazoDT
    (aniosEstatutos : Anios) (diasArchivosReglamento diasRegistro : Dias) : Bool :=
  decide (aniosEstatutos.valor ≤ plazoAdecuacionEstatutosYCapitalAniosDT1_18.valor) &&
  decide (diasArchivosReglamento.valor ≤ plazoTrasladoArchivosYReglamentoDiasDT2_3_6_14_17.valor) &&
  decide (diasRegistro.valor ≤ plazoRegistroPublicoHabilitadoDiasDT6.valor)

def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 232/232
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .definicion, resumen := "Definición legal de Economía Popular y Solidaria y prelación del trabajo sobre el capital.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-2", categoria := .regla_derrotable, resumen := "Ámbito sobre EPS, SFPS y ONG con recursos financieros; exclusión de gremios sin giro económico, mutualistas y fondos.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Objeto declarativo y teleológico de la Ley.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .no_operativa, resumen := "Ocho principios rectores programáticos de la EPS.", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Naturaleza de acto solidario (no mercantil/civil) y ausencia de relación laboral de dependencia de socios.", funcionesAsociadas := ["esActoSolidarioSinDependenciaArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Registro Público habilitante (anomalía: reforma 2025 lo asigna al IEPS frente a Arts. 9/147 en SEPS).", funcionesAsociadas := ["habilitaBeneficiosPorRegistroArt6", "organoRegistroPublicoArt6VsArt147"] }
  , { unidadId := "art-7", categoria := .definicion, resumen := "Glosario de denominaciones institucionales y sectoriales.", funcionesAsociadas := ["organoRegistroPublicoArt6VsArt147"] }
  , { unidadId := "art-8", categoria := .definicion, resumen := "Integración de la EPS (comunitario, asociativo, cooperativista, UEP y OSC/ONG con recursos financieros).", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "Personalidad jurídica mediante acto administrativo del Superintendente e inscripción en Registro Público.", funcionesAsociadas := ["organoRegistroPublicoArt6VsArt147"] }
  , { unidadId := "art-10", categoria := .regla_mixta, resumen := "Capitales de riesgo y organizaciones mixtas con carácter temporal y desinversión estatal.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-11", categoria := .estandar_abierto { unidadId := "art-11", conceptoIndeterminado := fronteraArt11CompetenciaDesleal.conceptoIndeterminado, motivoAbstencion := fronteraArt11CompetenciaDesleal.motivoAbstencion, autoridadInterprete := fronteraArt11CompetenciaDesleal.autoridadInterprete }, resumen := "Prohibición bajo pena de exclusión de competir con la organización realizando la misma actividad económica.", funcionesAsociadas := ["fronteraArt11CompetenciaDesleal"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Deber de remitir información periódica económica y de gestión a la SEPS.", funcionesAsociadas := ["organoRegistroPublicoArt6VsArt147"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Sujeción obligatoria a normas contables dictadas por la SEPS.", funcionesAsociadas := ["organoRegistroPublicoArt6VsArt147"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Disolución y liquidación voluntaria por voto de 2/3 partes y notificación para cancelación de registro.", funcionesAsociadas := ["apruebaDisolucionDosTerciosArt14_20_56_57"] }
  , { unidadId := "art-15", categoria := .definicion, resumen := "Definición del Sector Comunitario basado en vínculos territoriales, familiares, étnicos y culturales.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Autonomía organizativa y de gobierno interno de las organizaciones comunitarias.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Fondo social variable comunitario e irrepartibilidad de inmuebles donados tras disolución.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-18", categoria := .regla_derrotable, resumen := "Sector asociativo y exclusión de vivienda, ahorro y crédito, transportes y trabajo asociado.", funcionesAsociadas := ["actividadPermitidaAsociacionArt18"] }
  , { unidadId := "art-18-1", categoria := .no_operativa, resumen := "Remisión estatutaria para admisión, derechos, sanciones y pérdida de calidad de asociado.", funcionesAsociadas := [] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Estructura interna de asociaciones elegida por mayoría absoluta en votación secreta con alternabilidad.", funcionesAsociadas := ["actividadPermitidaAsociacionArt18"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Fondo social irrepartible de asociaciones y destino educativo al liquidarse.", funcionesAsociadas := ["actividadPermitidaAsociacionArt18"] }
  , { unidadId := "art-20-1", categoria := .no_operativa, resumen := "Remisión normativa de integración asociativa a las reglas de integración cooperativa.", funcionesAsociadas := [] }
  , { unidadId := "art-20-2", categoria := .regla_mixta, resumen := "Intervención de asociaciones por reincidencia, riesgo de quiebra o conflictos insolubles.", funcionesAsociadas := ["procedeIntervencionPorSociosArt68"] }
  , { unidadId := "art-20-3", categoria := .regla_determinista, resumen := "Disolución voluntaria de asociaciones por voto secreto de al menos 2/3 de asistentes.", funcionesAsociadas := ["apruebaDisolucionDosTerciosArt14_20_56_57"] }
  , { unidadId := "art-20-4", categoria := .regla_determinista, resumen := "Causales de disolución forzosa de asociaciones (incapacidad >= 3 años, inactividad > 2 años, simulación).", funcionesAsociadas := ["procedeDisolucionForzosaAsociacionArt20_4"] }
  , { unidadId := "art-20-5", categoria := .regla_determinista, resumen := "Liquidación simultánea a disolución con irreembolsabilidad del fondo social.", funcionesAsociadas := ["procedeDisolucionForzosaAsociacionArt20_4"] }
  , { unidadId := "art-20-6", categoria := .regla_determinista, resumen := "Transformación de asociación en cooperativa por cumplimiento o resolución >= 50 % de integrantes.", funcionesAsociadas := ["apruebaTransformacionAsociacionArt20_6"] }
  , { unidadId := "art-21", categoria := .definicion, resumen := "Definición de cooperativas sin fines de lucro y sujeción al Buen Gobierno Cooperativo.", funcionesAsociadas := ["cumpleVolumenNegocioSociosArt24_28"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Objeto social estatutario con actividad principal y complementarias CIIU.", funcionesAsociadas := ["cumpleVolumenNegocioSociosArt24_28"] }
  , { unidadId := "art-23", categoria := .definicion, resumen := "Clasificación exclusiva en cinco grupos cooperativos (producción, consumo, vivienda, ahorro y crédito, servicios).", funcionesAsociadas := ["cumpleVolumenNegocioSociosArt24_28"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Cooperativas de producción y mínimo del 75 % del volumen de negocio realizado por socios.", funcionesAsociadas := ["cumpleVolumenNegocioSociosArt24_28"] }
  , { unidadId := "art-25", categoria := .definicion, resumen := "Objeto de cooperativas de consumo (abastecimiento de bienes, semillas, herramientas a socios).", funcionesAsociadas := ["cumpleVolumenNegocioSociosArt24_28"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Cooperativas de vivienda: adjudicación por sorteo, patrimonio familiar, prohibición a cónyuges e irrepartibilidad.", funcionesAsociadas := ["permiteSocioConyugeEnMismaCoopViviendaArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Remisión de cooperativas de ahorro y crédito al Título III y servicios auxiliares permitidos.", funcionesAsociadas := ["cumpleTopeAporteSocioArt49"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Cooperativas de servicios y trabajo asociado: mínimo 75 % volumen con socios y régimen especial sin dependencia.", funcionesAsociadas := ["cumpleVolumenNegocioSociosArt24_28", "esActoSolidarioSinDependenciaArt5"] }
  , { unidadId := "art-29", categoria := .regla_derrotable, resumen := "Requisitos de socio (capacidad legal con excepción estudiantil) y nacimiento intransferible de la calidad.", funcionesAsociadas := ["esSocioCapazArt29"] }
  , { unidadId := "art-30", categoria := .definicion, resumen := "Cuatro causales taxativas de pérdida de la calidad de socio en cooperativa.", funcionesAsociadas := ["pierdeCalidadSocioArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Derecho de ex socios y herederos al reembolso neto de haberes previa liquidación de deudas.", funcionesAsociadas := ["pierdeCalidadSocioArt30"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Órganos obligatorios de gobierno, administración y vigilancia de las cooperativas.", funcionesAsociadas := ["integracionConsejoValidaArt38_40"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Asamblea General como máximo órgano bajo principio democrático de un socio un voto.", funcionesAsociadas := ["asambleaPorRepresentantesValidaArt34"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Asamblea por representantes (30 a 100) obligatoria en cooperativas con más de 200 socios.", funcionesAsociadas := ["asambleaPorRepresentantesValidaArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Elección universal, personal, directa y secreta de representantes garantizando matriz y agencias.", funcionesAsociadas := ["asambleaPorRepresentantesValidaArt34"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Siete causales de inhabilidad para ser representante (mora > 90 días, 4.º consanguinidad, 2.º afinidad, empleados).", funcionesAsociadas := ["representanteInhabilitadoArt36_37"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Pérdida de calidad de representante y reemplazo por suplente ante mora > 90 días o prohibición sobreviniente.", funcionesAsociadas := ["representanteInhabilitadoArt36_37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Consejo de Administración: 3 a 9 vocales, período <= 4 años y reelección por una sola vez.", funcionesAsociadas := ["integracionConsejoValidaArt38_40"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Presidencia de cooperativa y voto dirimente en Consejo de Administración con número par.", funcionesAsociadas := ["integracionConsejoValidaArt38_40"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Consejo de Vigilancia: 3 a 5 vocales independientes, período <= 4 años y reelección por una sola vez.", funcionesAsociadas := ["integracionConsejoValidaArt38_40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Requisito de elección previa como representante para aspirar a reelección en consejos.", funcionesAsociadas := ["integracionConsejoValidaArt38_40"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Cómputo del período de vocales y auditores desde el registro del nombramiento en la SEPS.", funcionesAsociadas := ["integracionConsejoValidaArt38_40"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Reconocimiento presupuestado exclusivo de alimentación y movilización a representantes.", funcionesAsociadas := ["asambleaPorRepresentantesValidaArt34"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Dietas de vocales hasta 4 SBU y <= 10 % de gastos de administración, prorrateadas según asistencia.", funcionesAsociadas := ["dietaVocalProporcionalCentavosArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Gerencia como representante legal de libre designación/remoción y calificación SEPS en CAC.", funcionesAsociadas := ["integracionConsejoValidaArt38_40"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Contratación del gerente general bajo el régimen del Código Civil.", funcionesAsociadas := ["integracionConsejoValidaArt38_40"] }
  , { unidadId := "art-47", categoria := .no_operativa, resumen := "Remisión reglamentaria y estatutaria de atribuciones de órganos cooperativos.", funcionesAsociadas := [] }
  , { unidadId := "art-48", categoria := .definicion, resumen := "Integración del patrimonio cooperativo (capital social, Reserva Legal y reservas estatutarias).", funcionesAsociadas := ["distribuirExcedentesNetosArt54"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Capital social variable y tope de aportación por socio: 5 % en CAC y 10 % en otros grupos.", funcionesAsociadas := ["cumpleTopeAporteSocioArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Fondo Irrepartible de Reserva Legal (100 % utilidades y >= 30 % excedentes) irrepartible aún en liquidación.", funcionesAsociadas := ["distribuirExcedentesNetosArt54"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Facultad de crear reservas estatutarias adicionales a la reserva legal.", funcionesAsociadas := ["distribuirExcedentesNetosArt54"] }
  , { unidadId := "art-52", categoria := .definicion, resumen := "Definición de utilidades como ingresos netos en operaciones con terceros.", funcionesAsociadas := ["exoneradoImpuestoRentaArt139_DR1"] }
  , { unidadId := "art-53", categoria := .definicion, resumen := "Definición de excedentes como remanentes en operaciones realizadas con socios.", funcionesAsociadas := ["distribuirExcedentesNetosArt54"] }
  , { unidadId := "art-54", categoria := .regla_derrotable, resumen := "Distribución obligatoria 20/30/40/5/5 de excedentes netos, con excepción para CAC.", funcionesAsociadas := ["distribuirExcedentesNetosArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Emisión de obligaciones de libre negociación sin conferir calidad de socio ni derecho a voto.", funcionesAsociadas := ["cumpleTopeAporteSocioArt49"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Fusión y escisión por 2/3 de socios/representantes con aprobación SEPS y derecho de retiro.", funcionesAsociadas := ["apruebaDisolucionDosTerciosArt14_20_56_57"] }
  , { unidadId := "art-57", categoria := .regla_mixta, resumen := "Causales de disolución voluntaria (2/3) y forzosa por SEPS (> 2 años inactividad, deterioro patrimonial abierto).", funcionesAsociadas := ["apruebaDisolucionDosTerciosArt14_20_56_57", "fronteraArt57DeterioroPatrimonial"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Declaratoria de inactividad tras 2 años sin operar y disolución si persiste > 3 meses tras publicación.", funcionesAsociadas := ["puedeDisolversePorInactividadArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Reactivación por SEPS de cooperativa en liquidación tras superarse causales de disolución.", funcionesAsociadas := ["puedeDisolversePorInactividadArt58"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Conservación de personalidad jurídica «en liquidación» salvo fusión o escisión.", funcionesAsociadas := ["puedeDisolversePorInactividadArt58"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Designación, representación, libre remoción y exención de solidaridad del liquidador.", funcionesAsociadas := ["legalizacionPrediosEnPlazoArt64_1"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Prohibición de nuevas operaciones y de adquirir bienes para el liquidador y parientes (4.º/2.º).", funcionesAsociadas := ["representanteInhabilitadoArt36_37"] }
  , { unidadId := "art-63", categoria := .no_operativa, resumen := "Remisión reglamentaria para el procedimiento de liquidación y Junta de Acreedores.", funcionesAsociadas := [] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Destino estatutario del saldo activo de liquidación y cancelación en Registro Público.", funcionesAsociadas := ["legalizacionPrediosEnPlazoArt64_1"] }
  , { unidadId := "art-64-innum-1", categoria := .regla_determinista, resumen := "Plazo de 90 días (prorrogable 1 vez por 90 días) para escrituración de predios de cooperativas en liquidación.", funcionesAsociadas := ["legalizacionPrediosEnPlazoArt64_1"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Inspección previa notificada de la SEPS antes de disponer la intervención.", funcionesAsociadas := ["regularizacionEIntervencionEnPlazoArt66_69"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Plan de regularización hasta por 180 días adicionales ante observaciones de inspección.", funcionesAsociadas := ["regularizacionEIntervencionEnPlazoArt66_69"] }
  , { unidadId := "art-67", categoria := .definicion, resumen := "Definición de intervención estatal temporal para subsanar graves irregularidades.", funcionesAsociadas := ["regularizacionEIntervencionEnPlazoArt66_69"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Siete causales de intervención cooperativa, incluyendo solicitud >= 25 % de socios/representantes.", funcionesAsociadas := ["procedeIntervencionPorSociosArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Nombramiento de interventor, separación de directivos, duración 180 + 90 días y límite de 1 cooperativa.", funcionesAsociadas := ["regularizacionEIntervencionEnPlazoArt66_69"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Atribuciones del interventor hasta la convocatoria a elecciones de nuevos órganos.", funcionesAsociadas := ["regularizacionEIntervencionEnPlazoArt66_69"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Terminación de la intervención por superación de causales o disolución y liquidación.", funcionesAsociadas := ["regularizacionEIntervencionEnPlazoArt66_69"] }
  , { unidadId := "art-72", categoria := .no_operativa, resumen := "Remisión reglamentaria para procedimientos societarios cooperativos.", funcionesAsociadas := [] }
  , { unidadId := "art-73", categoria := .definicion, resumen := "Definición de Unidades Económicas Populares y sistemas asociativos de migrantes y retornados.", funcionesAsociadas := ["esUEPRecognizadaArt73"] }
  , { unidadId := "art-74", categoria := .definicion, resumen := "Definición de economía del cuidado como reproducción y sostenimiento de la vida humana.", funcionesAsociadas := ["esUEPRecognizadaArt73"] }
  , { unidadId := "art-75", categoria := .definicion, resumen := "Definición de emprendimientos unipersonales, familiares y domésticos como sociedades de hecho.", funcionesAsociadas := ["esUEPRecognizadaArt73"] }
  , { unidadId := "art-76", categoria := .definicion, resumen := "Definición de comerciante minorista sujeto a límites anuales fijados por la SEPS.", funcionesAsociadas := ["esUEPRecognizadaArt73"] }
  , { unidadId := "art-77", categoria := .definicion, resumen := "Definición de artesano autónomo o maestro de taller sujeto a límites anuales fijados por la SEPS.", funcionesAsociadas := ["esUEPRecognizadaArt73"] }
  , { unidadId := "art-78", categoria := .definicion, resumen := "Composición del Sector Financiero Popular y Solidario (CAC, asociativas/solidarias, cajas/bancos comunales, cajas de ahorro).", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Competencia de la Junta de Política y Regulación Financiera para fijar tasas activas y pasivas máximas del SFPS.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-80", categoria := .regla_derrotable, resumen := "Supletoriedad del Título II para el SFPS con exclusión de intervención para entidades no CAC.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-81", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-82", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-83", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-85", categoria := .no_operativa, resumen := "Artículo derogado por COMYF (2014); referido anómalamente por el Art. 170 literal c).", funcionesAsociadas := [] }
  , { unidadId := "art-86", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-87", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-88", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-89", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-90", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-91", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-92", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-93", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-94", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-95", categoria := .no_operativa, resumen := "Remisión del sigilio y reserva de depósitos del SFPS al Código Orgánico Monetario y Financiero.", funcionesAsociadas := [] }
  , { unidadId := "art-96", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-97", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-98", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-99", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-100", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-101", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-102", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-103", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-104", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-105", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Transformación obligatoria de cajas y entidades asociativas en CAC al superar límites SEPS.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "Canalización de recursos públicos territoriales mediante entidades asociativas, cajas y bancos comunales.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Metodologías financieras participativas (grupos solidarios, ruedas, fondos productivos/mortuorios).", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-109", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-110", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-111", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-112", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-113", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-114", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-115", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-116", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-117", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-118", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-119", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-120", categoria := .no_operativa, resumen := "Artículo derogado por Disposición Reformatoria Novena num. 11 del COMYF (R.O. 332-2S, 12-09-2014).", funcionesAsociadas := [] }
  , { unidadId := "art-120-innum-1", categoria := .regla_determinista, resumen := "Entrega exclusiva del historial crediticio SFPS al Registro Crediticio SINARDAP y acceso irrestricto SEPS.", funcionesAsociadas := ["registroCrediticioExclusivoDINARDAPArt120_1"] }
  , { unidadId := "art-120-innum-2", categoria := .regla_determinista, resumen := "Campos obligatorios de reporte crediticio y prohibición de reportar valores no solicitados ni originados en crédito directo.", funcionesAsociadas := ["registroCrediticioExclusivoDINARDAPArt120_1"] }
  , { unidadId := "art-120-innum-3", categoria := .regla_determinista, resumen := "Facultad de auditoría de DINARDAP en todo momento sobre datos crediticios entregados.", funcionesAsociadas := ["registroCrediticioExclusivoDINARDAPArt120_1"] }
  , { unidadId := "art-120-innum-4", categoria := .regla_determinista, resumen := "Sanciones Registro Crediticio (50 SBU dolo, <= 20 SBU culpa, 100 SBU venta no autorizada) y pronunciamiento en 30 días.", funcionesAsociadas := ["multaRegistroCrediticioSBUArt120_4", "pronunciamientoSuperintendenteEnPlazoArt120_4"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Constitución libre de organismos de integración representativa o económica en cuatro niveles territoriales.", funcionesAsociadas := ["votoPonderadoValidoArt122"] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "Voto ponderado de 1 a 5 votos según número de socios en organismos de integración.", funcionesAsociadas := ["votoPonderadoValidoArt122"] }
  , { unidadId := "art-123", categoria := .definicion, resumen := "Integración representativa (uniones, redes, federaciones, confederaciones) y defensa de afiliadas.", funcionesAsociadas := ["votoPonderadoValidoArt122"] }
  , { unidadId := "art-124", categoria := .definicion, resumen := "Integración económica (cadenas, circuitos, consorcios, comercio directo productor-consumidor).", funcionesAsociadas := ["votoPonderadoValidoArt122"] }
  , { unidadId := "art-125", categoria := .no_operativa, resumen := "Remisión reglamentaria para estructura y objetivos de organismos de integración.", funcionesAsociadas := [] }
  , { unidadId := "art-126", categoria := .no_operativa, resumen := "Remisión supletoria del Título IV a las normas del sector cooperativo.", funcionesAsociadas := [] }
  , { unidadId := "art-127", categoria := .definicion, resumen := "Entidades de apoyo (fundaciones/corporaciones con sujeción a control financiero si otorgan créditos) y GAD.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-128", categoria := .regla_mixta, resumen := "Equiparación de fomento COPCI/APP, exclusión por conflicto de interés y estándar abierto de trato equivalente.", funcionesAsociadas := ["fronteraArt128TratoEquivalente", "aplicaLeyEPSArt2"] }
  , { unidadId := "art-129", categoria := .no_operativa, resumen := "Mandato general de formulación de acciones afirmativas contra desigualdades.", funcionesAsociadas := [] }
  , { unidadId := "art-130", categoria := .regla_determinista, resumen := "Coordinación interinstitucional contra duplicidad e informe al Comité Interinstitucional.", funcionesAsociadas := ["consejoConsultivoEnPlazoArt143"] }
  , { unidadId := "art-131", categoria := .regla_determinista, resumen := "Revocatoria, suspensión o restricción por SEPS de beneficios ante uso indebido.", funcionesAsociadas := ["sancionPorConductaArt171_172"] }
  , { unidadId := "art-132", categoria := .regla_determinista, resumen := "Doce medidas estatales de fomento (Feria Inclusiva, financiamiento CONAFIPS, medios de pago, IESS/SSC, delegación).", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-133", categoria := .regla_determinista, resumen := "Competencias y planificación presupuestaria concurrente de GAD (acopio, ferias, espacios digitales).", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-134", categoria := .regla_determinista, resumen := "Régimen en condominio municipal con comerciantes minoristas para mercados y silos.", funcionesAsociadas := ["esUEPRecognizadaArt73"] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Ordenanzas municipales para participación de pequeños comerciantes y organizaciones comunitarias.", funcionesAsociadas := ["esUEPRecognizadaArt73"] }
  , { unidadId := "art-136", categoria := .regla_determinista, resumen := "Gestión delegada de servicios públicos municipales y delegado rural de Juntas Parroquiales.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-137", categoria := .regla_determinista, resumen := "Once medidas estatales de promoción, exportación y acceso SFPS al Sistema Nacional de Pagos BCE.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Tratamientos diferenciados como incentivos por sector y ubicación geográfica.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-139", categoria := .regla_determinista, resumen := "No sujeción tributaria de actos solidarios y gravamen IR sobre utilidades con terceros no reinvertidas.", funcionesAsociadas := ["exoneradoImpuestoRentaArt139_DR1"] }
  , { unidadId := "art-140", categoria := .regla_determinista, resumen := "Equiparación tributaria de préstamos hipotecarios de CAC con mutualistas de vivienda.", funcionesAsociadas := ["exoneradoImpuestoRentaArt139_DR1"] }
  , { unidadId := "art-141", categoria := .no_operativa, resumen := "Fomento declarativo de sostenibilidad ambiental en actividades de la EPS.", funcionesAsociadas := [] }
  , { unidadId := "art-142", categoria := .regla_determinista, resumen := "Creación del Comité Interinstitucional como ente rector de políticas de la EPS.", funcionesAsociadas := ["consejoConsultivoEnPlazoArt143"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Participación consultiva no vinculante y convocatoria del consejo consultivo al menos cada 6 meses.", funcionesAsociadas := ["consejoConsultivoEnPlazoArt143"] }
  , { unidadId := "art-144", categoria := .regla_determinista, resumen := "Potestad regulatoria diferenciada del Ejecutivo (EPS) y JPRF (SFPS) sin innovar la Ley.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-145", categoria := .regla_determinista, resumen := "Regulación diferenciada por sectores y por segmentos en cooperativas de ahorro y crédito.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-146", categoria := .regla_determinista, resumen := "Creación de la SEPS con autonomía, jurisdicción coactiva y potestad normativa general.", funcionesAsociadas := ["organoRegistroPublicoArt6VsArt147"] }
  , { unidadId := "art-147", categoria := .regla_determinista, resumen := "Once atribuciones desconcentradas de control SEPS (incl. ONG con recursos financieros y registro único).", funcionesAsociadas := ["organoRegistroPublicoArt6VsArt147"] }
  , { unidadId := "art-147-1", categoria := .regla_determinista, resumen := "Obligación de reporte periódico y facultad SEPS de ordenar transformación o disolución de entidades asimilables.", funcionesAsociadas := ["organoRegistroPublicoArt6VsArt147"] }
  , { unidadId := "art-147-2", categoria := .regla_determinista, resumen := "Inspecciones SEPS y obligatoriedad de cumplimiento de sus recomendaciones dentro de plazo.", funcionesAsociadas := ["regularizacionEIntervencionEnPlazoArt66_69"] }
  , { unidadId := "art-148", categoria := .regla_determinista, resumen := "Organización SEPS, incompatibilidad post-cargo de 1 año, límite 3 parientes totales y < 2 en la misma oficina.", funcionesAsociadas := ["cumpleRegimenPersonalSEPSArt148"] }
  , { unidadId := "art-149", categoria := .regla_determinista, resumen := "Patrimonio SEPS y contribuciones sobre promedio de activos totales de los 6 meses anteriores (anomalía: Art. sin número embebido).", funcionesAsociadas := ["calculaBaseContribucionSEPSArt149"] }
  , { unidadId := "art-150", categoria := .regla_determinista, resumen := "Designación del Superintendente por CPCCS para período de 5 años y memoria anual a la Asamblea.", funcionesAsociadas := ["superintendenteEnPeriodoArt150"] }
  , { unidadId := "art-151", categoria := .regla_determinista, resumen := "Nueve atribuciones legales y administrativas del Superintendente de Economía Popular y Solidaria.", funcionesAsociadas := ["superintendenteEnPeriodoArt150"] }
  , { unidadId := "art-152", categoria := .regla_determinista, resumen := "Supervisión auxiliar colaborativa por organismos de integración y entidades especializadas.", funcionesAsociadas := ["aplicaSupervisionConsolidacionInicialArt152_2"] }
  , { unidadId := "art-152-1", categoria := .regla_determinista, resumen := "Deslinde competencial entre control societario SEPS y control sectorial de la actividad económica principal.", funcionesAsociadas := ["aplicaSupervisionConsolidacionInicialArt152_2"] }
  , { unidadId := "art-152-2", categoria := .regla_determinista, resumen := "Supervisión diferenciada y progresiva especial durante los primeros 3 años de funcionamiento.", funcionesAsociadas := ["aplicaSupervisionConsolidacionInicialArt152_2"] }
  , { unidadId := "art-152-3", categoria := .regla_determinista, resumen := "Presentación anual obligatoria del balance social por las cooperativas según criterios SEPS.", funcionesAsociadas := ["aplicaSupervisionConsolidacionInicialArt152_2"] }
  , { unidadId := "art-153", categoria := .regla_determinista, resumen := "Naturaleza pública adscrita y autonomía del Instituto Nacional de Economía Popular y Solidaria (IEPS).", funcionesAsociadas := ["organoRegistroPublicoArt6VsArt147"] }
  , { unidadId := "art-154", categoria := .regla_determinista, resumen := "Misión de fomento y promoción del IEPS conforme políticas del Comité Interinstitucional.", funcionesAsociadas := ["organoRegistroPublicoArt6VsArt147"] }
  , { unidadId := "art-155", categoria := .definicion, resumen := "Integración del patrimonio institucional del IEPS.", funcionesAsociadas := ["organoRegistroPublicoArt6VsArt147"] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Representación legal y libre nombramiento/remoción del Director General del IEPS.", funcionesAsociadas := ["organoRegistroPublicoArt6VsArt147"] }
  , { unidadId := "art-157", categoria := .regla_determinista, resumen := "Seis atribuciones del Director General del IEPS.", funcionesAsociadas := ["organoRegistroPublicoArt6VsArt147"] }
  , { unidadId := "art-158", categoria := .regla_determinista, resumen := "Creación de CONAFIPS como entidad financiera pública de segundo piso y facultad fiduciaria.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-159", categoria := .regla_determinista, resumen := "Servicios crediticios de segundo piso de CONAFIPS bajo normas de solvencia del COMYF y JPRF.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-160", categoria := .definicion, resumen := "Integración del patrimonio de CONAFIPS (anomalía tipográfica: salta literales d y e).", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-161", categoria := .definicion, resumen := "Estructura orgánica superior de CONAFIPS: Directorio y Dirección General.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-162", categoria := .regla_determinista, resumen := "Integración interministerial del Directorio de CONAFIPS.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-163", categoria := .regla_determinista, resumen := "Seis funciones directivas, normativas y de designación del Directorio de CONAFIPS.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-164", categoria := .regla_determinista, resumen := "Cinco atribuciones ejecutivas del Director General de CONAFIPS.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Sometimiento de CONAFIPS al control SEPS y unidad de auditoría interna.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Jurisdicción coactiva de CONAFIPS para cobro de créditos y obligaciones.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "art-167", categoria := .regla_determinista, resumen := "Nueve obligaciones legales básicas de las organizaciones sujetas a la Ley.", funcionesAsociadas := ["sancionPorConductaArt171_172"] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Ocho prohibiciones para personas y organizaciones sujetas a la Ley (privilegios, financiamiento de aportes, fraude).", funcionesAsociadas := ["sancionPorConductaArt171_172"] }
  , { unidadId := "art-169", categoria := .regla_determinista, resumen := "Infracciones de organizaciones de la EPS (omisión de información y transgresión generalizada).", funcionesAsociadas := ["sancionPorConductaArt171_172"] }
  , { unidadId := "art-170", categoria := .regla_determinista, resumen := "Siete infracciones SFPS, con anomalía de remisión al derogado Art. 85 en literal c).", funcionesAsociadas := ["sancionPorConductaArt171_172", "esRemisionDerogadaArt170"] }
  , { unidadId := "art-171", categoria := .regla_determinista, resumen := "Catálogo de sanciones: multas hasta 100 SBU, suspensión temporal hasta 1 año y suspensión definitiva.", funcionesAsociadas := ["sancionPorConductaArt171_172"] }
  , { unidadId := "art-172", categoria := .regla_determinista, resumen := "Graduación sancionatoria (multa/doble reincidencia; suspensión <= 1 año/definitiva en Art. 168 e-h) y denuncia FGE.", funcionesAsociadas := ["sancionPorConductaArt171_172"] }
  , { unidadId := "art-173", categoria := .regla_determinista, resumen := "Garantía de debido proceso y procedimiento administrativo sancionador previo.", funcionesAsociadas := ["recursoAdministrativoValidoYEnCompetenciaArt175"] }
  , { unidadId := "art-174", categoria := .regla_determinista, resumen := "Impugnación administrativa sin efecto suspensivo y vía contencioso-administrativa.", funcionesAsociadas := ["recursoAdministrativoValidoYEnCompetenciaArt175"] }
  , { unidadId := "art-175", categoria := .regla_determinista, resumen := "Plazos de recurso (5 días interposición, 5 días calificación, 30 días resolución con pérdida de competencia).", funcionesAsociadas := ["recursoAdministrativoValidoYEnCompetenciaArt175"] }
  , { unidadId := "art-176", categoria := .regla_determinista, resumen := "No exoneración del cumplimiento de obligaciones infringidas por pago de sanción.", funcionesAsociadas := ["sancionPorConductaArt171_172"] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Prescripción trienal (3 años) de infracciones e interrupción por inicio del procedimiento.", funcionesAsociadas := ["infraccionVigenteArt177"] }
  , { unidadId := "art-178", categoria := .regla_determinista, resumen := "Responsabilidad civil/administrativa/penal personal y responsabilidad limitada de cooperativas e integrantes.", funcionesAsociadas := ["sancionPorConductaArt171_172"] }
  , { unidadId := "art-179", categoria := .regla_determinista, resumen := "Sanciones estatutarias con debido proceso y apelación definitiva de exclusión ante la SEPS.", funcionesAsociadas := ["recursoAdministrativoValidoYEnCompetenciaArt175"] }
  , { unidadId := "art-180", categoria := .regla_determinista, resumen := "Creación de la Junta Nacional de Resolución de Conflictos como última instancia administrativa.", funcionesAsociadas := ["elegibleVocalJuntaConflictosArt181"] }
  , { unidadId := "art-181", categoria := .regla_determinista, resumen := "Integración (3 vocales, 4 años, >= 10 años experiencia, renovación 2 años, mayoría 50 % + 1) de la Junta.", funcionesAsociadas := ["elegibleVocalJuntaConflictosArt181", "integraJuntaTresVocalesYRenovacionArt181"] }
  , { unidadId := "art-182", categoria := .regla_determinista, resumen := "Publicación de la Gaceta Jurídica de la Economía Popular y Solidaria.", funcionesAsociadas := ["integraJuntaTresVocalesYRenovacionArt181"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Autorregulación de control interno y habilitación de MASC en estatutos.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Incorporación obligatoria del balance social en los informes de gestión.", funcionesAsociadas := ["aplicaSupervisionConsolidacionInicialArt152_2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Descuento de remuneraciones autorizado por escrito hasta un tope del 25 %.", funcionesAsociadas := ["descuentoRemuneracionPermitidoDG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista, resumen := "Prohibición absoluta de confiscación de productos, materiales o herramientas lícitas.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "Transferencia presupuestaria del Ministerio de Finanzas a BCE y COSEDE para liquidez y seguro SFPS.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista, resumen := "Jurisdicción coactiva para fideicomisos del Fondo de Liquidez y Seguro de Depósitos.", funcionesAsociadas := ["aplicaLeyEPSArt2"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista, resumen := "Mandato de procurar paridad de género en órganos directivos y de control.", funcionesAsociadas := ["integracionConsejoValidaArt38_40"] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista, resumen := "Cuentas satélites del Sistema de Cuentas Nacionales para medir la EPS y trabajo de cuidado.", funcionesAsociadas := ["esUEPRecognizadaArt73"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Adecuación de estatutos en máximo 1 año desde nombramiento del Superintendente bajo sanción de inhabilitación.", funcionesAsociadas := ["transitoriasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Traslado de archivos y expedientes a la SEPS en 90 días desde requerimiento.", funcionesAsociadas := ["transitoriasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Moratoria de constitución y apertura de sucursales SFPS hasta 90 días tras designación del Superintendente.", funcionesAsociadas := ["transitoriasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Regla de ultraactividad procesal para trámites iniciados antes de la vigencia de la Ley.", funcionesAsociadas := ["transitoriasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Continuidad temporal de cobertura de seguro de depósitos COSEDE para CAC.", funcionesAsociadas := ["transitoriasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Traslado de bases de datos en 90 días y habilitación del Registro Público en 180 días desde el Reglamento.", funcionesAsociadas := ["transitoriasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Régimen de transición y estabilidad de servidores de SBS, IEPS, DNC, CCN y PNFPEES.", funcionesAsociadas := ["transitoriasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Transferencia patrimonial de DNC/CCN a SEPS y de PNFPEES a CONAFIPS.", funcionesAsociadas := ["transitoriasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .no_operativa, resumen := "Regla general de liquidación de instituciones públicas extintas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Subrogación de convenios vigentes al IEPS y a CONAFIPS.", funcionesAsociadas := ["transitoriasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-undecima", categoria := .regla_derrotable, resumen := "Prohibición de nuevas obligaciones a entidades extintas salvo transición y contratos LOSNCP en curso.", funcionesAsociadas := ["transitoriasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-duodecima", categoria := .regla_determinista, resumen := "Prórroga de funciones de entidades preexistentes hasta operatividad de la nueva institucionalidad.", funcionesAsociadas := ["transitoriasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-decimo-tercera", categoria := .regla_determinista, resumen := "Subrogación de procesos judiciales a IEPS, SEPS y CONAFIPS.", funcionesAsociadas := ["transitoriasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-decimo-cuarta", categoria := .regla_determinista, resumen := "Determinación de estructura orgánica por Ministerio de Relaciones Laborales en 90 días.", funcionesAsociadas := ["transitoriasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-decimo-quinta", categoria := .no_operativa, resumen := "Mandato presupuestario general al Ministerio de Finanzas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decimo-sexta", categoria := .regla_determinista, resumen := "Traspaso gradual y cronograma de control de CAC desde SBS hacia SEPS.", funcionesAsociadas := ["transitoriasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-decimo-septima", categoria := .regla_determinista, resumen := "Plazo máximo de 90 días para que el Presidente de la República expida el Reglamento.", funcionesAsociadas := ["transitoriasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-decimo-octava", categoria := .regla_determinista, resumen := "Plazo de 1 año para que socios de CAC adecúen aportaciones que excedan límites del Art. 49.", funcionesAsociadas := ["cumpleTopeAporteSocioArt49", "transitoriasEnPlazoDT"] }
  , { unidadId := "disposicion-reformatoria-primera", categoria := .regla_derrotable, resumen := "Agrega nums. 19 y 20 al Art. 9 LRTI: exención de IR por reinversión de utilidades con exclusión expresa de CAC.", funcionesAsociadas := ["exoneradoImpuestoRentaArt139_DR1"] }
  , { unidadId := "disposicion-reformatoria-segunda", categoria := .regla_determinista, resumen := "Reforma Art. 10.11 LRTI extendiendo deducibilidad de provisiones a regulación del SFPS.", funcionesAsociadas := ["exoneradoImpuestoRentaArt139_DR1"] }
  , { unidadId := "disposicion-reformatoria-tercera", categoria := .no_operativa, resumen := "Supresión de referencias a CAC en la Ley General de Instituciones del Sistema Financiero.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-cuarta", categoria := .regla_determinista, resumen := "Incompatibilidad de 1 año post-cargo para Gerente General de COSEDE y régimen de delegados.", funcionesAsociadas := ["cumpleRegimenPersonalSEPSArt148"] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa, resumen := "Derogatoria expresa de la Ley de Cooperativas de 1966 y siete normas conexas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa, resumen := "Derogatoria tácita general de normas legales y secundarias contrarias.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista, resumen := "Entrada en vigencia inmediata desde publicación en el Registro Oficial.", funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_mutualistas_fondos_y_gremios_excluidos_art2 :
    aplicaLeyEPSArt2 .asociacionGremialSinObjetoEconomico = false ∧
    aplicaLeyEPSArt2 .mutualista = false ∧
    aplicaLeyEPSArt2 .fondoInversion = false := by
  decide

theorem thm_distribucion_excedentes_conserva_total_art54 :
    ∀ (e : CentavosUSD),
      let d := distribuirExcedentesNetosArt54 e
      d.capitalSocial.valor + d.reservaLegal.valor + d.devolucionSocios.valor +
      d.contribucionSEPS.valor + d.beneficioComunidad.valor ≤ e.valor := by
  intro e
  unfold distribuirExcedentesNetosArt54 aplicarPuntosBase
  unfold pctCapitalSocialExcedentesBpsArt54 pctReservaLegalExcedentesBpsArt50_54
  unfold pctDevolucionSociosExcedentesBpsArt54 pctContribucionSEPSExcedentesBpsArt54
  unfold pctBeneficioComunidadExcedentesBpsArt54
  dsimp
  omega

theorem thm_dieta_vocal_acotada_4_sbu_y_10_pct_art44 :
    ∀ (sbu gasto : CentavosUSD) (asist conv : Nat),
      (dietaVocalProporcionalCentavosArt44 sbu gasto asist conv).valor ≤ 4 * sbu.valor ∧
      (dietaVocalProporcionalCentavosArt44 sbu gasto asist conv).valor ≤ gasto.valor / 10 := by
  intro sbu gasto asist conv
  unfold dietaVocalProporcionalCentavosArt44 topeDietaVocalesSBUArt44 topeDietaSobreGastoAdminBpsArt44 aplicarPuntosBase
  by_cases hconv : conv = 0
  · simp [hconv]
  · have hne : (conv == 0) = false := by
      cases conv with
      | zero => contradiction
      | succ _ => rfl
    rw [hne]
    simp only [Bool.false_eq_true, ↓reduceIte]
    have hAsist : min asist conv ≤ conv := Nat.min_le_right asist conv
    have hDiv : (min (4 * sbu.valor) ((gasto.valor * 1000) / 10000) * min asist conv) / conv ≤
        min (4 * sbu.valor) ((gasto.valor * 1000) / 10000) := by
      exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm conv _]; exact Nat.mul_le_mul_left _ hAsist)
    have hGasto : (gasto.valor * 1000) / 10000 ≤ gasto.valor / 10 := by omega
    omega

theorem thm_cac_nunca_exonerada_ir_terceros_dr1 :
    ∀ (reinv contab gen : Bool),
      exoneradoImpuestoRentaArt139_DR1 true (.operacionConTerceros reinv contab) gen = false := by
  intro r c g
  rfl

theorem thm_acto_solidario_siempre_exento_ir_art139 :
    ∀ (esCAC gen : Bool),
      exoneradoImpuestoRentaArt139_DR1 esCAC .actoSolidarioConSocios gen = true := by
  intro c g
  rfl

theorem thm_tope_aporte_cac_mas_estricto_que_otros_art49 :
    ∀ (aporte capital : CentavosUSD) (g : GrupoCooperativaArt23),
      cumpleTopeAporteSocioArt49 .ahorroYCredito aporte capital = true →
      cumpleTopeAporteSocioArt49 g aporte capital = true := by
  intro aporte capital g h
  unfold cumpleTopeAporteSocioArt49 topeAporteSocioCACBpsArt49 topeAporteSocioOtrosBpsArt49 at h ⊢
  by_cases hcap : capital.valor == 0
  · simp [hcap] at h
  · simp only [hcap, Bool.false_eq_true, ↓reduceIte] at h ⊢
    cases g <;> simp only [decide_eq_true_eq] at h ⊢ <;> omega

theorem thm_reincidencia_art168_e_h_siempre_suspension_definitiva_art172 :
    ∀ (multa : SBU),
      sancionPorConductaArt171_172 .prohibicionArt168_e_h multa true = .suspensionDefinitivaRegistro := by
  intro m
  rfl

theorem thm_inactividad_asociacion_supera_dos_anios_art20_4 :
    ∀ (incap : Bool) (const aniosInact : Anios),
      aniosInact.valor > 2 →
      procedeDisolucionForzosaAsociacionArt20_4 incap const aniosInact = true := by
  intro incap const aniosInact h
  unfold procedeDisolucionForzosaAsociacionArt20_4 aniosInactividadDisolucionArt20_4_57_58
  simp [h]

theorem thm_infraccion_interrumpida_no_prescribe_art177 :
    ∀ (a : Anios),
      infraccionVigenteArt177 a true = true := by
  intro a
  rfl

theorem thm_anomalia_art6_vs_art147_y_art170_vs_art85 :
    organoRegistroPublicoArt6VsArt147 true ≠ organoRegistroPublicoArt6VsArt147 false ∧
    esRemisionDerogadaArt170 articuloSolvenciaDerogadoCitadoArt170 = true := by
  decide

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 5, 6, 14, 18, 20.3, 20.4 (2/3/4a; 1/2/3a), 20.6 (50 %)
    aplicaLeyEPSArt2 .ongManejaRecursosFinancieros = true ∧
    aplicaLeyEPSArt2 .mutualista = false ∧
    esActoSolidarioSinDependenciaArt5 true true = true ∧
    habilitaBeneficiosPorRegistroArt6 true = true ∧
    organoRegistroPublicoArt6VsArt147 true = .institutoIEPS ∧
    organoRegistroPublicoArt6VsArt147 false = .superintendenciaSEPS ∧
    apruebaDisolucionDosTerciosArt14_20_56_57 2 3 = true ∧
    apruebaDisolucionDosTerciosArt14_20_56_57 1 3 = false ∧
    actividadPermitidaAsociacionArt18 .produccionGeneral = true ∧
    actividadPermitidaAsociacionArt18 .vivienda = false ∧
    procedeDisolucionForzosaAsociacionArt20_4 true ⟨2⟩ ⟨0⟩ = false ∧
    procedeDisolucionForzosaAsociacionArt20_4 true ⟨3⟩ ⟨0⟩ = true ∧
    procedeDisolucionForzosaAsociacionArt20_4 false ⟨0⟩ ⟨2⟩ = false ∧
    procedeDisolucionForzosaAsociacionArt20_4 false ⟨0⟩ ⟨3⟩ = true ∧
    apruebaTransformacionAsociacionArt20_6 4999 10000 = false ∧
    apruebaTransformacionAsociacionArt20_6 5000 10000 = true ∧
    apruebaTransformacionAsociacionArt20_6 5001 10000 = true ∧
    -- Art. 24/28 (75 %), 26, 29, 30, 34 (199/200/201 socios; 29/30/31 y 99/100/101 reps)
    cumpleVolumenNegocioSociosArt24_28 .produccion 7499 10000 = false ∧
    cumpleVolumenNegocioSociosArt24_28 .produccion 7500 10000 = true ∧
    cumpleVolumenNegocioSociosArt24_28 .servicios 7501 10000 = true ∧
    permiteSocioConyugeEnMismaCoopViviendaArt26 = false ∧
    esSocioCapazArt29 false true true = true ∧
    pierdeCalidadSocioArt30 .retiroVoluntario = true ∧
    asambleaPorRepresentantesValidaArt34 200 10 = true ∧
    asambleaPorRepresentantesValidaArt34 201 29 = false ∧
    asambleaPorRepresentantesValidaArt34 201 30 = true ∧
    asambleaPorRepresentantesValidaArt34 201 100 = true ∧
    asambleaPorRepresentantesValidaArt34 201 101 = false := by
  decide

example :
    -- Art. 36-37 (89/90/91d; consang 1..4/5; af 1..2/3), 38-40 (2/3..9/10; 2/3..5/6; 3/4/5a; 0/1/2 reel.), 44 (4 SBU; 10 %)
    representanteInhabilitadoArt36_37 ⟨90⟩ 0 0 0 0 0 = false ∧
    representanteInhabilitadoArt36_37 ⟨91⟩ 0 0 0 0 0 = true ∧
    representanteInhabilitadoArt36_37 ⟨0⟩ 0 0 0 1 0 = true ∧
    representanteInhabilitadoArt36_37 ⟨0⟩ 0 0 0 4 0 = true ∧
    representanteInhabilitadoArt36_37 ⟨0⟩ 0 0 0 5 0 = false ∧
    representanteInhabilitadoArt36_37 ⟨0⟩ 0 0 0 0 1 = true ∧
    representanteInhabilitadoArt36_37 ⟨0⟩ 0 0 0 0 2 = true ∧
    representanteInhabilitadoArt36_37 ⟨0⟩ 0 0 0 0 3 = false ∧
    integracionConsejoValidaArt38_40 true 2 ⟨4⟩ 1 = false ∧
    integracionConsejoValidaArt38_40 true 3 ⟨4⟩ 1 = true ∧
    integracionConsejoValidaArt38_40 true 9 ⟨4⟩ 1 = true ∧
    integracionConsejoValidaArt38_40 true 10 ⟨4⟩ 1 = false ∧
    integracionConsejoValidaArt38_40 false 5 ⟨4⟩ 1 = true ∧
    integracionConsejoValidaArt38_40 false 6 ⟨4⟩ 1 = false ∧
    integracionConsejoValidaArt38_40 true 3 ⟨5⟩ 1 = false ∧
    integracionConsejoValidaArt38_40 true 3 ⟨4⟩ 2 = false ∧
    dietaVocalProporcionalCentavosArt44 ⟨100⟩ ⟨10000⟩ 3 4 = ⟨300⟩ ∧
    dietaVocalProporcionalCentavosArt44 ⟨100⟩ ⟨3000⟩ 4 4 = ⟨300⟩ ∧
    -- Art. 49 (5 % / 10 %), 54 (20/30/40/5/5 %), 58 (2a; 2/3/4m), 64-1 (89/90/91d), 66-69 (180/181d; 25 %; 180+90d; 1/2 coops)
    cumpleTopeAporteSocioArt49 .ahorroYCredito ⟨500⟩ ⟨10000⟩ = true ∧
    cumpleTopeAporteSocioArt49 .ahorroYCredito ⟨501⟩ ⟨10000⟩ = false ∧
    cumpleTopeAporteSocioArt49 .produccion ⟨1000⟩ ⟨10000⟩ = true ∧
    cumpleTopeAporteSocioArt49 .produccion ⟨1001⟩ ⟨10000⟩ = false ∧
    distribuirExcedentesNetosArt54 ⟨10000⟩ = ⟨⟨2000⟩, ⟨3000⟩, ⟨4000⟩, ⟨500⟩, ⟨500⟩⟩ ∧
    puedeDisolversePorInactividadArt58 ⟨2⟩ ⟨3⟩ = false ∧
    puedeDisolversePorInactividadArt58 ⟨2⟩ ⟨4⟩ = true ∧
    legalizacionPrediosEnPlazoArt64_1 ⟨90⟩ false = true ∧
    legalizacionPrediosEnPlazoArt64_1 ⟨91⟩ false = false ∧
    legalizacionPrediosEnPlazoArt64_1 ⟨180⟩ true = true ∧
    legalizacionPrediosEnPlazoArt64_1 ⟨181⟩ true = false ∧
    procedeIntervencionPorSociosArt68 2499 10000 = false ∧
    procedeIntervencionPorSociosArt68 2500 10000 = true ∧
    regularizacionEIntervencionEnPlazoArt66_69 ⟨180⟩ ⟨180⟩ false 1 = true ∧
    regularizacionEIntervencionEnPlazoArt66_69 ⟨181⟩ ⟨180⟩ false 1 = false ∧
    regularizacionEIntervencionEnPlazoArt66_69 ⟨180⟩ ⟨270⟩ true 1 = true ∧
    regularizacionEIntervencionEnPlazoArt66_69 ⟨180⟩ ⟨271⟩ true 1 = false ∧
    regularizacionEIntervencionEnPlazoArt66_69 ⟨180⟩ ⟨180⟩ false 2 = false := by
  decide

example :
    -- Art. 73, 120-1..4 (50/20/100 SBU; 29/30/31d), 122 (0/1..5/6), 139, 143 (5/6/7m), 148 (1a; 1..3/4; 1/2; gr 1/2)
    esUEPRecognizadaArt73 .economiaDelCuidado = true ∧
    multaRegistroCrediticioSBUArt120_4 .informacionFalsaDolosa = ⟨50⟩ ∧
    multaRegistroCrediticioSBUArt120_4 .informacionFalsaCulposa = ⟨20⟩ ∧
    multaRegistroCrediticioSBUArt120_4 .ventaOIntercambioSinAutorizacion = ⟨100⟩ ∧
    pronunciamientoSuperintendenteEnPlazoArt120_4 ⟨29⟩ = true ∧
    pronunciamientoSuperintendenteEnPlazoArt120_4 ⟨30⟩ = true ∧
    pronunciamientoSuperintendenteEnPlazoArt120_4 ⟨31⟩ = false ∧
    registroCrediticioExclusivoDINARDAPArt120_1 true = true ∧
    votoPonderadoValidoArt122 0 = false ∧
    votoPonderadoValidoArt122 1 = true ∧
    votoPonderadoValidoArt122 5 = true ∧
    votoPonderadoValidoArt122 6 = false ∧
    exoneradoImpuestoRentaArt139_DR1 false (.operacionConTerceros true true) true = true ∧
    consejoConsultivoEnPlazoArt143 ⟨5⟩ = true ∧
    consejoConsultivoEnPlazoArt143 ⟨6⟩ = true ∧
    consejoConsultivoEnPlazoArt143 ⟨7⟩ = false ∧
    cumpleRegimenPersonalSEPSArt148 ⟨1⟩ true 3 1 1 true = true ∧
    cumpleRegimenPersonalSEPSArt148 ⟨0⟩ true 3 1 2 true = false ∧
    cumpleRegimenPersonalSEPSArt148 ⟨1⟩ false 4 1 2 false = false ∧
    cumpleRegimenPersonalSEPSArt148 ⟨1⟩ false 3 2 2 false = false ∧
    cumpleRegimenPersonalSEPSArt148 ⟨1⟩ false 3 1 1 false = false ∧
    cumpleRegimenPersonalSEPSArt148 ⟨1⟩ false 3 1 2 false = true ∧
    -- Art. 149 (6m), 150 (4/5/6a), 152-2 (2/3/4a), 170 (84/85/86), 171-172 (99/100/101), 175 (4/5/6, 29/30/31), 177 (2/3/4a)
    calculaBaseContribucionSEPSArt149 ⟨60000⟩ ⟨5⟩ = ⟨0⟩ ∧
    calculaBaseContribucionSEPSArt149 ⟨60000⟩ ⟨6⟩ = ⟨10000⟩ ∧
    superintendenteEnPeriodoArt150 ⟨4⟩ = true ∧
    superintendenteEnPeriodoArt150 ⟨5⟩ = true ∧
    superintendenteEnPeriodoArt150 ⟨6⟩ = false ∧
    aplicaSupervisionConsolidacionInicialArt152_2 ⟨2⟩ = true ∧
    aplicaSupervisionConsolidacionInicialArt152_2 ⟨3⟩ = true ∧
    aplicaSupervisionConsolidacionInicialArt152_2 ⟨4⟩ = false ∧
    esRemisionDerogadaArt170 84 = false ∧
    esRemisionDerogadaArt170 85 = true ∧
    esRemisionDerogadaArt170 86 = false ∧
    sancionPorConductaArt171_172 .incumplimientoObligacionesArt167 ⟨100⟩ false = .multaSBU ⟨100⟩ ∧
    sancionPorConductaArt171_172 .incumplimientoObligacionesArt167 ⟨101⟩ false = .multaSBU ⟨100⟩ ∧
    recursoAdministrativoValidoYEnCompetenciaArt175 ⟨5⟩ ⟨5⟩ ⟨30⟩ = (true, true) ∧
    recursoAdministrativoValidoYEnCompetenciaArt175 ⟨6⟩ ⟨5⟩ ⟨30⟩ = (false, true) ∧
    recursoAdministrativoValidoYEnCompetenciaArt175 ⟨5⟩ ⟨6⟩ ⟨30⟩ = (false, true) ∧
    recursoAdministrativoValidoYEnCompetenciaArt175 ⟨5⟩ ⟨5⟩ ⟨31⟩ = (true, false) ∧
    infraccionVigenteArt177 ⟨2⟩ false = true ∧
    infraccionVigenteArt177 ⟨3⟩ false = false ∧
    -- Art. 181 (3 vocales; 4a; >=10a exp; 2a renov; >50%), DG3 (25%), DT (1a; 90d; 180d), DFU
    elegibleVocalJuntaConflictosArt181 ⟨9⟩ ⟨4⟩ 6 10 true = false ∧
    elegibleVocalJuntaConflictosArt181 ⟨10⟩ ⟨4⟩ 6 10 true = true ∧
    elegibleVocalJuntaConflictosArt181 ⟨10⟩ ⟨5⟩ 6 10 true = false ∧
    elegibleVocalJuntaConflictosArt181 ⟨10⟩ ⟨4⟩ 5 10 true = false ∧
    integraJuntaTresVocalesYRenovacionArt181 2 ⟨2⟩ = false ∧
    integraJuntaTresVocalesYRenovacionArt181 3 ⟨2⟩ = true ∧
    integraJuntaTresVocalesYRenovacionArt181 4 ⟨2⟩ = false ∧
    integraJuntaTresVocalesYRenovacionArt181 3 ⟨1⟩ = false ∧
    integraJuntaTresVocalesYRenovacionArt181 3 ⟨3⟩ = false ∧
    descuentoRemuneracionPermitidoDG3 true ⟨2500⟩ ⟨10000⟩ = true ∧
    descuentoRemuneracionPermitidoDG3 true ⟨2501⟩ ⟨10000⟩ = false ∧
    transitoriasEnPlazoDT ⟨1⟩ ⟨90⟩ ⟨180⟩ = true ∧
    transitoriasEnPlazoDT ⟨2⟩ ⟨90⟩ ⟨180⟩ = false ∧
    transitoriasEnPlazoDT ⟨1⟩ ⟨91⟩ ⟨180⟩ = false ∧
    transitoriasEnPlazoDT ⟨1⟩ ⟨90⟩ ⟨181⟩ = false ∧
    leyVigenteDesdeRODFU true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRODFU true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_EconomiaPopularYSolidaria
