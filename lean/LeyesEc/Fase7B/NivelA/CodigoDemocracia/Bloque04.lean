import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.CodigoDemocracia.Bloque04

Formalización granular integral de las 104 unidades del Bloque04 de la
**Ley Orgánica Electoral y de Organizaciones Políticas (Código de la Democracia)**
(`ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador`):
- Título V: Organizaciones Políticas, Capítulos II–VI (Arts. 318–393):
  - Inscripción de partidos (1.5 % afiliados, 60 %/40 %, 1/2 provincias con 2 de las 3 más pobladas)
    y movimientos (1.5 % adherentes, 10 % permanentes), alianzas (15d) y fusiones (Arts. 318–326)
  - Extinción y cancelación (5 %, 3 asambleístas, 8 % alcaldías, 10 % cantones, 180d alianza,
    caída < 50 % afiliados, corte 120d) y plazos de inscripción (10d, 90d, 1 año) (Arts. 327–329)
  - Derechos, obligaciones (50 % formación, 30 % funcionamiento, 25 % jóvenes), afiliados,
    consulta interna 10 %/50 %, incompatibilidades y democracia interna (15d dentro de 60d,
    primarias 0.5 %, 16 años, 5 años residencia, padrones 45d/30d, gasto interno 15 %) (Arts. 330–352.1)
  - Financiamiento público y privado (Fondo Partidario 0.3 ‰, reparto 50/35/15 %, alianza +20 %,
    tope privado 200 canastas / 10 %, conservación 7 años, auditoría 3 años, rebaja IR 50 % en
    alianza ≥ 2 procesos, informes 90d) (Arts. 353–369)
  - Conflictividad interna, sanciones (10–100 SBU, 24m, 2x/5x, 5 años), contencioso interno
    (15d estatuto, 24h/24h/24h/48h), consejos consultivos y derecho a la oposición (Arts. 370–393)
- Disposiciones Generales (1.ª, 3.ª–14.ª: 15d firmas, 48h/3d/7d escrutinios, 4 elecciones pasivo,
  jóvenes 18–29 años, umbral USD 10.000 origen lícito) y Transitorias (6.ª y 1.ª–10.ª de reforma 2020).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.CodigoDemocracia.Bloque04

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador"
def codigoPadre : String := "CodigoDemocracia"
def bloqueId : String := "Bloque04"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-318", "art-319", "art-320", "art-321", "art-322", "art-323", "art-324", "art-325"
  , "art-326", "art-327", "art-327-1", "art-328", "art-329", "art-330", "art-331", "art-332"
  , "art-333", "art-334", "art-335", "art-336", "art-337", "art-338", "art-339", "art-340"
  , "art-341", "art-342", "art-343", "art-344", "art-345", "art-346", "art-347", "art-348"
  , "art-349", "art-351", "art-352", "art-352-1", "art-353", "art-354", "art-355", "art-356"
  , "art-357", "art-358", "art-359", "art-360", "art-361", "art-362", "art-363", "art-363-1"
  , "art-364", "art-365", "art-366", "art-367", "art-368", "art-369", "art-370", "art-371"
  , "art-372", "art-373", "art-374", "art-375", "art-376", "art-377", "art-378", "art-378-1"
  , "art-379", "art-380", "art-381", "art-382", "art-383", "art-384", "art-384-1", "art-385"
  , "art-386", "art-387", "art-388", "art-389", "art-390", "art-391", "art-392", "art-393"
  , "disposicion-general-primera", "disposicion-general-tercera", "disposicion-general-cuarta"
  , "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima"
  , "disposicion-general-octava", "disposicion-general-novena", "disposicion-general-decima"
  , "disposicion-general-decima-primera", "disposicion-general-decima-segunda"
  , "disposicion-general-decima-tercera", "disposicion-general-decima-cuarta"
  , "disposicion-transitoria-sexta", "disposicion-transitoria-primera-2"
  , "disposicion-transitoria-segunda-2", "disposicion-transitoria-tercera-2"
  , "disposicion-transitoria-cuarta-2", "disposicion-transitoria-quinta-2"
  , "disposicion-transitoria-sexta-2", "disposicion-transitoria-septima-2"
  , "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ModalidadFusionArt326 where
  | creaNuevaOrganizacion
  | absorbeOrganizacionVigente
  deriving DecidableEq, Repr, BEq

inductive CausalCancelacionOrgArt327 where
  | acuerdoFusion
  | disolucionVoluntaria
  | incumplimientoUmbralNacional
  | incumplimientoUmbralLocal
  | finAlianzaSinProrroga
  | violacionFinanciamientoFirme
  | disminucionAfiliadosBajoMitad
  | sancionLegal
  deriving DecidableEq, Repr, BEq

inductive DestinoPatrimonioExtincionArt327 where
  | nuevaOrganizacionFusion
  | fondoPartidarioPermanente
  deriving DecidableEq, Repr, BEq

inductive CargoIncompatibilidadAfiliacionArt340 where
  | fuerzasArmadasOPolicia
  | juezCorteConstitucional
  | juezFuncionJudicial
  | consejeroCNEOTCEOCPCCS
  | fiscalGeneralODistritalOAgente
  | ciudadanoSinCargoIncompatible
  deriving DecidableEq, Repr, BEq

inductive CausaPerdidaAfiliacionArt342 where
  | desafiliacionORenuncia
  | expulsion
  | extincionOrganizacion
  deriving DecidableEq, Repr, BEq

inductive ModalidadEleccionInternaArt348 where
  | primariasAbiertas
  | primariasCerradas
  | eleccionesRepresentativas
  | formasTradicionalesAncestrales
  deriving DecidableEq, Repr, BEq

inductive FuenteFinanciamientoArt360 where
  | aportePermitidoPersonaNaturalOJuridica
  | prestamoFuncionamientoOrdinario
  | empresaEstatal
  | concesionarioObraOServicioPublico
  | congregacionReligiosa
  | contratistaEstado
  | entidadOEstadoExtranjero
  deriving DecidableEq, Repr, BEq

structure RepartoFondoPartidarioArt355 where
  partesIguales : Nat
  proporcionalVotos : Nat
  institutoInvestigacion : Nat
  deriving DecidableEq, Repr, BEq

inductive EtapaSistemaInterconexionDT2_2 where
  | planOperativoAsamblea
  | ejecucionPlan
  | operatividadPlena
  deriving DecidableEq, Repr, BEq

inductive EtapaProgresivaMujeresDT3_2 where
  | generalesInmediatasNacionales
  | seccionalesInmediatas
  | eleccionesSubsiguientes
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes normativas y funciones ejecutables puras
-- ============================================================================

/-- Art. 318: toda modificación de documentos de inscripción requiere registro ante el CNE. -/
def modificacionDocumentosValidaArt318 (registradaAnteCNE : Bool) : Bool :=
  registradaAnteCNE

/-- Art. 319: al menos la mitad de provincias y mínimo `2` de las `3` de mayor población. -/
def minDirectivasMayorPoblacionArt319 : Nat := 2

def directivasPartidoValidasArt319
    (directivasProvinciales totalProvincias enTresMayorPoblacion : Nat) : Bool :=
  totalProvincias > 0 &&
  decide (directivasProvinciales * 2 ≥ totalProvincias) &&
  decide (enTresMayorPoblacion ≥ minDirectivasMayorPoblacionArt319)

/-- Art. 320: afiliados ≥ `1.5 %` (`150` bps) del registro; tope `60 %` (`6000` bps) provincias
    más pobladas y mínimo `40 %` (`4000` bps) de provincias restantes. -/
def bpsAfiliadosMinPartidoArt320 : PuntosBase := ⟨150⟩
def bpsMaxProvinciasPobladasArt320 : PuntosBase := ⟨6000⟩
def bpsMinProvinciasRestantesArt320 : PuntosBase := ⟨4000⟩

def registroAfiliadosPartidoValidoArt320
    (registroElectoral totalAfiliados afiliadosMayorPob afiliadosRestantes : Nat)
    (fichaCompleta verificadoCNE : Bool) : Bool :=
  fichaCompleta && verificadoCNE &&
  decide (afiliadosMayorPob + afiliadosRestantes ≤ totalAfiliados) &&
  decide (totalAfiliados ≥ aplicarPuntosBase registroElectoral bpsAfiliadosMinPartidoArt320) &&
  decide (afiliadosMayorPob ≤ aplicarPuntosBase totalAfiliados bpsMaxProvinciasPobladasArt320) &&
  decide (afiliadosRestantes ≥ aplicarPuntosBase totalAfiliados bpsMinProvinciasRestantesArt320)

/-- Art. 321: contenido mínimo del estatuto y límite de `1` reelección de directivos. -/
def maxReeleccionesDirectivoArt321 : Nat := 1

def estatutoPartidoValidoArt321
    (tieneSeisContenidosMinimos contravieneConstitucionOLey : Bool)
    (reeleccionesDirectivo : Nat) : Bool :=
  tieneSeisContenidosMinimos && !contravieneConstitucionOLey &&
  decide (reeleccionesDirectivo ≤ maxReeleccionesDirectivoArt321)

/-- Art. 322: adherentes ≥ `1.5 %` (`150` bps) y adherentes permanentes ≥ `10 %` (`1000` bps). -/
def bpsAdherentesMinMovimientoArt322 : PuntosBase := ⟨150⟩
def bpsAdherentesPermanentesMinArt322 : PuntosBase := ⟨1000⟩

def inscripcionMovimientoValidaArt322
    (registroJurisdiccion totalAdherentes adherentesPermanentes : Nat)
    (firmaYHuella verificadoCNE : Bool) : Bool :=
  firmaYHuella && verificadoCNE &&
  decide (totalAdherentes ≥ aplicarPuntosBase registroJurisdiccion bpsAdherentesMinMovimientoArt322) &&
  decide (adherentesPermanentes ≥ aplicarPuntosBase totalAdherentes bpsAdherentesPermanentesMinArt322)

/-- Art. 323: contenido mínimo del régimen orgánico y límite de `1` reelección de directivos. -/
def maxReeleccionesDirectivoArt323 : Nat := 1

def regimenOrganicoValidoArt323
    (tieneSeisContenidosMinimos : Bool) (reeleccionesDirectivo : Nat) : Bool :=
  tieneSeisContenidosMinimos && decide (reeleccionesDirectivo ≤ maxReeleccionesDirectivoArt323)

/-- Art. 324: movimiento con `5 %` (`500` bps) en `2` elecciones pluripersonales consecutivas
    adquiere derechos/obligaciones de partido salvo incumplimiento de requisitos de inscripción. -/
def bpsEquiparacionMovimientoArt324 : PuntosBase := ⟨500⟩
def eleccionesConsecutivasEquiparacionArt324 : Nat := 2

def movimientoEquiparadoPartidoArt324
    (votosEleccion1 totalEleccion1 votosEleccion2 totalEleccion2 eleccionesConsecutivas : Nat)
    (incumpleRequisitosInscripcion : Bool) : Bool :=
  !incumpleRequisitosInscripcion &&
  decide (eleccionesConsecutivas ≥ eleccionesConsecutivasEquiparacionArt324) &&
  decide (votosEleccion1 ≥ aplicarPuntosBase totalEleccion1 bpsEquiparacionMovimientoArt324) &&
  decide (votosEleccion2 ≥ aplicarPuntosBase totalEleccion2 bpsEquiparacionMovimientoArt324)

/-- Art. 325: alianzas entre ≥ `2` organizaciones, registro hasta `15` días antes del inicio
    de inscripción de candidaturas y sin prórroga tácita. -/
def minOrgsAlianzaArt325 : Nat := 2
def diasMinRegistroAlianzaArt325 : Dias := ⟨15⟩

def alianzaValidaArt325
    (numOrgs : Nat) (diasAntesInicioInscripcion : Dias)
    (acuerdoCompleto procesoExpreso : Bool) : Bool :=
  acuerdoCompleto && procesoExpreso &&
  decide (numOrgs ≥ minOrgsAlianzaArt325) &&
  decide (diasAntesInicioInscripcion.valor ≥ diasMinRegistroAlianzaArt325.valor)

/-- Art. 326: fusión de ≥ `2` organizaciones políticas (exenta de fichas si crea nueva org). -/
def minOrgsFusionArt326 : Nat := 2

def fusionOrganizacionesValidaArt326
    (modalidad : ModalidadFusionArt326) (numOrgs : Nat)
    (acuerdosAprobados cumpleRequisitosSinFichas precisaAbsorbente : Bool) : Bool :=
  acuerdosAprobados &&
  decide (numOrgs ≥ minOrgsFusionArt326) &&
  match modalidad with
  | .creaNuevaOrganizacion => cumpleRequisitosSinFichas
  | .absorbeOrganizacionVigente => precisaAbsorbente

/-- Art. 327: causales de cancelación, umbrales (`5 %`, `3` asambleístas, `8 %` alcaldías,
    `10 %` cantones), `180`d prórroga de alianza, `< 50 %` afiliados, corte `120`d pre-convocatoria. -/
def bpsUmbralVotosArt327 : PuntosBase := ⟨500⟩
def minAsambleistasArt327 : Nat := 3
def bpsUmbralAlcaldiasArt327 : PuntosBase := ⟨800⟩
def bpsUmbralCantonesConcejalArt327 : PuntosBase := ⟨1000⟩
def plazoProrrogaAlianzaDiasArt327 : Dias := ⟨180⟩
def bpsMinAfiliadosSupervivenciaArt327 : PuntosBase := ⟨5000⟩
def diasCorteCancelacionPrevioArt327 : Dias := ⟨120⟩

def umbralNacionalCumplidoArt327
    (votosOrg totalVotos asambleistas alcaldiasOrg totalAlcaldias cantonesConConcejal totalCantones : Nat) : Bool :=
  decide (votosOrg ≥ aplicarPuntosBase totalVotos bpsUmbralVotosArt327) ||
  decide (asambleistas ≥ minAsambleistasArt327) ||
  decide (alcaldiasOrg ≥ aplicarPuntosBase totalAlcaldias bpsUmbralAlcaldiasArt327) ||
  decide (cantonesConConcejal ≥ aplicarPuntosBase totalCantones bpsUmbralCantonesConcejalArt327)

def cancelacionEnVentanaArt327 (diasAntesConvocatoria : Dias) : Bool :=
  decide (diasAntesConvocatoria.valor ≥ diasCorteCancelacionPrevioArt327.valor)

def liquidacionYDestinoArt327 (c : CausalCancelacionOrgArt327) : Bool × DestinoPatrimonioExtincionArt327 :=
  match c with
  | .acuerdoFusion => (false, .nuevaOrganizacionFusion)
  | .disolucionVoluntaria => (false, .fondoPartidarioPermanente)
  | _ => (true, .fondoPartidarioPermanente)

def alianzaVigentePostProcesoArt327 (diasDesdeFinProceso : Dias) (comunicoProrroga : Bool) : Bool :=
  comunicoProrroga && decide (diasDesdeFinProceso.valor ≤ plazoProrrogaAlianzaDiasArt327.valor)

def mantieneAfiliadosSupervivenciaArt327 (afiliadosActuales minimoLegalInscripcion : Nat) : Bool :=
  decide (afiliadosActuales ≥ aplicarPuntosBase minimoLegalInscripcion bpsMinAfiliadosSupervivenciaArt327)

/-- Art. 327.1: designación de liquidador por CNE en causales 3, 4, 6, 7 y 8 (y por la org en 1 y 2). -/
def cneDesignaLiquidadorArt327_1 (c : CausalCancelacionOrgArt327) : Bool :=
  match c with
  | .acuerdoFusion | .disolucionVoluntaria | .finAlianzaSinProrroga => false
  | _ => true

/-- Art. 328: resolución CNE en `10` días; inscripción hasta `90` días antes de convocatoria;
    subsanación dentro de `1` año siguiente a la notificación. -/
def plazoResolucionInscripcionDiasArt328 : Dias := ⟨10⟩
def diasMinPrevioConvocatoriaArt328 : Dias := ⟨90⟩
def plazoSubsanacionAniosArt328 : Anios := ⟨1⟩

def inscripcionEnPlazosArt328
    (diasTramiteCNE diasAntesConvocatoria : Dias)
    (denegada : Bool) (aniosParaSubsanar : Anios) : Bool :=
  decide (diasTramiteCNE.valor ≤ plazoResolucionInscripcionDiasArt328.valor) &&
  decide (diasAntesConvocatoria.valor ≥ diasMinPrevioConvocatoriaArt328.valor) &&
  (!denegada || decide (aniosParaSubsanar.valor ≤ plazoSubsanacionAniosArt328.valor))

/-- Art. 329: contra resoluciones del CNE sobre inscripción procede recurso subjetivo ante TCE. -/
def procedeRecursoSubjetivoInscripcionArt329 (esResolucionCNEInscripcion : Bool) : Bool :=
  esResolucionCNEInscripcion

/-- Art. 330: derechos garantizados; bancada ≥ `10 %` (`1000` bps) de la Asamblea; prohibido
    concentraciones junto a hospitales y eventos con artistas internacionales en período electoral. -/
def bpsMinBancadaAsambleaArt330 : PuntosBase := ⟨1000⟩

def actividadPoliticaPermitidaArt330
    (asambleistas totalAsamblea : Nat) (formaBancadaSolo enViaPublica tienePermiso cercaHospital artistaInternacionalEnPeriodo : Bool) : Bool :=
  (!formaBancadaSolo || decide (asambleistas ≥ aplicarPuntosBase totalAsamblea bpsMinBancadaAsambleaArt330)) &&
  (!enViaPublica || tienePermiso) &&
  !cercaHospital && !artistaInternacionalEnPeriodo

/-- Art. 331: obligaciones; juventud ≥ `25 %` (`2500` bps) en instancias directivas; denuncia TCE
    tras agotar instancia interna. -/
def bpsMinJovenesDirectivaArt331 : PuntosBase := ⟨2500⟩

def cumpleObligacionDirectivaJovenesArt331
    (jovenesDirectiva totalDirectivos : Nat) (cumpleOtrasObligaciones : Bool) : Bool :=
  cumpleOtrasObligaciones &&
  decide (jovenesDirectiva ≥ aplicarPuntosBase totalDirectivos bpsMinJovenesDirectivaArt331)

/-- Art. 332: estructura nacional de partidos políticos (`≥ 50 %` provincias, `≥ 2` de `3` más pobladas). -/
def bpsMinProvinciasPartidoArt332 : PuntosBase := ⟨5000⟩
def minMayorPoblacionArt332 : Nat := 2

def estructuraPartidoValidaArt332
    (provinciasConEstructura totalProvincias enTresMayorPob : Nat)
    (tieneCincoOrganosMinimos : Bool) : Bool :=
  tieneCincoOrganosMinimos &&
  decide (provinciasConEstructura ≥ aplicarPuntosBase totalProvincias bpsMinProvinciasPartidoArt332) &&
  decide (enTresMayorPob ≥ minMayorPoblacionArt332)

/-- Art. 333: estructura obligatoria del movimiento político. -/
def estructuraMovimientoValidaArt333
    (maximaAutoridad repLegal respEconomico defensoria consejoDisciplina : Bool) : Bool :=
  maximaAutoridad && repLegal && respEconomico && defensoria && consejoDisciplina

/-- Art. 334: afiliación o adhesión permanente requiere goce de sufragio, requisitos internos
    y no pertenecer a otra organización. -/
def puedeAfiliarseOAdherirArt334
    (tieneDerechoSufragio cumpleEstatuto declaraNoPertenenciaAOtra : Bool) : Bool :=
  tieneDerechoSufragio && cumpleEstatuto && declaraNoPertenenciaAOtra

/-- Art. 335: calidad adquirida con inscripción en registro y remisión inmediata al CNE. -/
def registroAfiliadoValidoArt335
    (inscritoEnRegistro remitidoInmediatoCNE : Bool) : Bool :=
  inscritoEnRegistro && remitidoInmediatoCNE

/-- Art. 336: prohibición de postular por otra org salvo renuncia `90`d antes o autorización expresa;
    nunca más de `1` lista. -/
def diasRenunciaPreviaCandidaturaArt336 : Dias := ⟨90⟩
def maxListasCandidatoArt336 : Nat := 1

def puedePostularPorOtraOrgArt336
    (diasDesdeRenuncia : Dias) (autorizacionExpresa : Bool) (numListas : Nat) : Bool :=
  decide (numListas ≤ maxListasCandidatoArt336) &&
  (decide (diasDesdeRenuncia.valor ≥ diasRenunciaPreviaCandidaturaArt336.valor) || autorizacionExpresa)

/-- Art. 337: ejercicio íntegro de derechos de afiliados y adherentes permanentes. -/
def derechosAfiliadoReconocidosArt337
    (elegirYSerElegido capacitacion peticiones impugnacion : Bool) : Bool :=
  elegirYSerElegido && capacitacion && peticiones && impugnacion

/-- Art. 338: consulta interna o revocatoria: apoyo ≥ `10 %` (`1000` bps), `1` sola vez (`0` previas),
    transcurrido ≥ `50 %` (`5000` bps) del período, aprobación mayoría absoluta (`votosAFavor * 2 > total`). -/
def bpsApoyoConsultaInternaArt338 : PuntosBase := ⟨1000⟩
def maxPropuestasRevocatoriaArt338 : Nat := 1
def bpsMinPeriodoTranscurridoArt338 : PuntosBase := ⟨5000⟩

def consultaInternaValidaYAprobadaArt338
    (apoyos totalRegistrados propuestasRealizadas periodoTranscurrido periodoTotal votosAFavor votosValidos : Nat) : Bool :=
  decide (apoyos ≥ aplicarPuntosBase totalRegistrados bpsApoyoConsultaInternaArt338) &&
  decide (propuestasRealizadas ≤ maxPropuestasRevocatoriaArt338) &&
  decide (periodoTranscurrido ≥ aplicarPuntosBase periodoTotal bpsMinPeriodoTranscurridoArt338) &&
  decide (votosAFavor * 2 > votosValidos)

/-- Art. 339: cinco deberes básicos de afiliados y adherentes permanentes. -/
def cumpleDeberesAfiliadoArt339
    (compartePrincipios respetaNormas acataAcuerdos abonaCuotas participaFormacion : Bool) : Bool :=
  compartePrincipios && respetaNormas && acataAcuerdos && abonaCuotas && participaFormacion

/-- Art. 340: prohibición de afiliación o adhesión permanente para FFAA, Policía, jueces,
    autoridades electorales, CPCCS y Fiscalía durante el ejercicio del cargo. -/
def puedeMantenerAfiliacionEnCargoArt340
    (cargo : CargoIncompatibilidadAfiliacionArt340) (desafiliadoPrevioAlCargo : Bool) : Bool :=
  match cargo with
  | .ciudadanoSinCargoIncompatible => true
  | _ => desafiliadoPrevioAlCargo

/-- Art. 341: prohibición de afiliación simultánea; renuncia libre sin expresión de causa. -/
def afiliacionUnicaValidaArt341
    (afiliadoAOtra renuncioExpresamenteAnterior : Bool) : Bool :=
  !afiliadoAOtra || renuncioExpresamenteAnterior

/-- Art. 342: causales taxativas de pérdida de la calidad de afiliado o adherente permanente. -/
def causaPerdidaAfiliacionValidaArt342 (_c : CausaPerdidaAfiliacionArt342) : Bool :=
  true

/-- Art. 343: estructura y funcionamiento democrático con alternabilidad y paridad en directivas. -/
def directivaDemocraticaYParitariaArt343
    (alternabilidad paridadMujeresHombres : Bool) : Bool :=
  alternabilidad && paridadMujeresHombres

/-- Art. 344: órgano electoral central con mínimo `3` miembros y doble instancia antes del TCE. -/
def minMiembrosOrganoElectoralInternoArt344 : Nat := 3

def organoElectoralInternoValidoArt344
    (numMiembros : Nat) (agotoSegundaInstanciaInterna : Bool) : Bool :=
  decide (numMiembros ≥ minMiembrosOrganoElectoralInternoArt344) && agotoSegundaInstanciaInterna

/-- Art. 345: democracia interna en ventana de `15` días que inicia `60` días antes del cierre;
    solicitud de asistencia/auditoría con ≥ `10 %` (`1000` bps) de afiliados. -/
def duracionVentanaDemocraciaDiasArt345 : Dias := ⟨15⟩
def inicioPrevioCierreDiasArt345 : Dias := ⟨60⟩
def bpsMinSolicitudAuditoriaArt345 : PuntosBase := ⟨1000⟩

def democraciaInternaEnPlazoArt345
    (diasAntesCierreInscripciones : Dias) (apoyosAuditoria totalAfiliados : Nat) (pideAuditoria : Bool) : Bool :=
  decide (diasAntesCierreInscripciones.valor ≤ inicioPrevioCierreDiasArt345.valor) &&
  decide (diasAntesCierreInscripciones.valor + duracionVentanaDemocraciaDiasArt345.valor ≥ inicioPrevioCierreDiasArt345.valor) &&
  (!pideAuditoria || decide (apoyosAuditoria ≥ aplicarPuntosBase totalAfiliados bpsMinSolicitudAuditoriaArt345))

/-- Art. 346: porcentaje máximo de invitados y ubicación definida previa o en la convocatoria. -/
def postulacionInvitadosValidaArt346
    (invitados totalLista bpsMaxEstatuto : Nat) (ubicacionDefinidaEnConvocatoria : Bool) : Bool :=
  ubicacionDefinidaEnConvocatoria &&
  decide (invitados ≤ aplicarPuntosBase totalLista ⟨bpsMaxEstatuto⟩)

/-- Art. 347: cinco deberes de precandidatos, publicación web y prohibición de ataques personales. -/
def precandidaturaInternaValidaArt347
    (cincoRequisitos webPublicados ataquesPersonales : Bool) : Bool :=
  cincoRequisitos && webPublicados && !ataquesPersonales

/-- Art. 348: elecciones representativas ≥ `0.5 %` (`50` bps); primarias abiertas > `16` años
    y extranjeros ≥ `5` años residencia; padrones `45` días antes y cierre `30` días antes. -/
def bpsMinRepresentativasArt348 : PuntosBase := ⟨50⟩
def edadMinimaPrimariaAbiertaArt348 : Anios := ⟨16⟩
def residenciaMinExtranjerosAniosArt348 : Anios := ⟨5⟩
def diasPublicacionPadronArt348 : Dias := ⟨45⟩
def diasCierrePadronArt348 : Dias := ⟨30⟩

def sufragioPrimariasAbiertasHabilitadoArt348
    (edad : Anios) (esExtranjero : Bool) (aniosResidencia : Anios)
    (enPadron presentaDocumento : Bool) : Bool :=
  enPadron && presentaDocumento &&
  decide (edad.valor > edadMinimaPrimariaAbiertaArt348.valor) &&
  (!esExtranjero || decide (aniosResidencia.valor ≥ residenciaMinExtranjerosAniosArt348.valor))

def eleccionInternaModalidadValidaArt348
    (modalidad : ModalidadEleccionInternaArt348)
    (representados totalAfiliados : Nat)
    (diasPubPrevios diasCierrePrevios : Dias) : Bool :=
  decide (diasPubPrevios.valor ≥ diasPublicacionPadronArt348.valor) &&
  decide (diasCierrePrevios.valor ≥ diasCierrePadronArt348.valor) &&
  match modalidad with
  | .eleccionesRepresentativas => decide (representados ≥ aplicarPuntosBase totalAfiliados bpsMinRepresentativasArt348)
  | _ => true

/-- Art. 349: renovación de autoridades al menos cada `4` años y reelección consecutiva `1` sola vez. -/
def maxAniosEntreEleccionesArt349 : Anios := ⟨4⟩
def maxReeleccionesConsecutivasArt349 : Nat := 1

def renovacionAutoridadesValidaArt349
    (aniosTranscurridos : Anios) (reeleccionesConsecutivas : Nat) : Bool :=
  decide (aniosTranscurridos.valor ≤ maxAniosEntreEleccionesArt349.valor) &&
  decide (reeleccionesConsecutivas ≤ maxReeleccionesConsecutivasArt349)

/-- Art. 351: delegados en elecciones representativas elegidos por voto libre, universal, igual y secreto. -/
def delegadosRepresentativosValidosArt351 (votoLibreUniversalIgualSecreto : Bool) : Bool :=
  votoLibreUniversalIgualSecreto

/-- Art. 352: gasto de campaña interna ≤ `15 %` (`1500` bps) del máximo; excedente se imputa. -/
def bpsTopeGastoInternoArt352 : PuntosBase := ⟨1500⟩

def gastoCampanaInternaSinExcedenteArt352 (gastoInterno montoMaxDignidad : Nat) : Bool × Nat :=
  let tope := aplicarPuntosBase montoMaxDignidad bpsTopeGastoInternoArt352
  if gastoInterno ≤ tope then (true, 0)
  else (false, gastoInterno - tope)

/-- Art. 353: aportes en dinero exclusivamente vía Sistema Financiero Nacional en cuenta única CNE. -/
def aporteDineroValidoArt353 (viaSistemaFinanciero cuentaUnicaCNE formularioEnLinea : Bool) : Bool :=
  viaSistemaFinanciero && cuentaUnicaCNE && formularioEnLinea

/-- Art. 354: propiedad de bienes adquiridos pertenece a la org y consta en registro contable. -/
def bienOrgRegistradoArt354 (propiedadOrg enRegistroContable : Bool) : Bool :=
  propiedadOrg && enRegistroContable

/-- Art. 355: Fondo Partidario Permanente: `0.3 ‰` (`3` bps) PGE; reparto `50 %` / `35 %` / `15 %`;
    alianza `+20 %` (`2000` bps); destino `≥ 50 %` formación y `≤ 30 %` funcionamiento; prohibición de
    inversiones financieras (suspensión `2` años). -/
def bpsFondoPartidarioPGEArt355 : PuntosBase := ⟨3⟩
def bpsBonoAlianzaArt355 : PuntosBase := ⟨2000⟩
def bpsRepartoIgualitarioArt355 : PuntosBase := ⟨5000⟩
def bpsRepartoProporcionalArt355 : PuntosBase := ⟨3500⟩
def bpsRepartoInstitutoArt355 : PuntosBase := ⟨1500⟩
def bpsMinFormacionFondoArt355 : PuntosBase := ⟨5000⟩
def bpsMaxFuncionamientoFondoArt355 : PuntosBase := ⟨3000⟩
def suspensionInversionProhibidaAniosArt355 : Anios := ⟨2⟩

def calcularMontoFondoYRepartoArt355 (egresosFiscalesPGE : Nat) : Nat × RepartoFondoPartidarioArt355 :=
  let total := aplicarPuntosBase egresosFiscalesPGE bpsFondoPartidarioPGEArt355
  (total,
    { partesIguales := aplicarPuntosBase total bpsRepartoIgualitarioArt355
    , proporcionalVotos := aplicarPuntosBase total bpsRepartoProporcionalArt355
    , institutoInvestigacion := aplicarPuntosBase total bpsRepartoInstitutoArt355
    })

def bonoAlianzaFondoArt355 (asignacionBase : Nat) (esAlianzaConRequisito : Bool) : Nat :=
  if esAlianzaConRequisito then asignacionBase + aplicarPuntosBase asignacionBase bpsBonoAlianzaArt355
  else asignacionBase

def usoFondoPartidarioValidoArt355
    (montoRecibido montoFormacion montoFuncionamiento : Nat) (hizoInversionFinanciera : Bool) : Bool × Anios :=
  let valido := !hizoInversionFinanciera &&
    decide (montoFormacion ≥ aplicarPuntosBase montoRecibido bpsMinFormacionFondoArt355) &&
    decide (montoFuncionamiento ≤ aplicarPuntosBase montoRecibido bpsMaxFuncionamientoFondoArt355)
  (valido, if hizoInversionFinanciera then suspensionInversionProhibidaAniosArt355 else ⟨0⟩)

/-- Art. 356: entrega de fondo condicionada a documentación contable previa y cero deudas con el Estado. -/
def habilitadoEntregaFondoArt356 (presentoContabilidadUltimoEjercicio sinObligacionesPendientesEstado : Bool) : Bool :=
  presentoContabilidadUltimoEjercicio && sinObligacionesPendientesEstado

/-- Art. 357: movimiento con `5 %` en `2` elecciones sucesivas tiene `1` año para completar requisitos. -/
def plazoCompletarRequisitosPartidoAniosArt357 : Anios := ⟨1⟩

def movimientoMantieneFondoArt357 (aniosTranscurridos : Anios) (completoRequisitos : Bool) : Bool :=
  completoRequisitos && decide (aniosTranscurridos.valor ≤ plazoCompletarRequisitosPartidoAniosArt357.valor)

/-- Art. 358: prohibición absoluta de contratación privada de publicidad en medios o vallas. -/
def publicidadElectoralPermitidaArt358 (financiadaPorCNE contratacionPrivadaMediosOVallas : Bool) : Bool :=
  financiadaPorCNE && !contratacionPrivadaMediosOVallas

/-- Art. 359: prohibido aporte anónimo; tope anual `200` canastas básicas y `10 %` (`1000` bps) del presupuesto. -/
def maxCanastasBasicasAporteArt359 : Nat := 200
def bpsMaxPresupuestoAporteArt359 : PuntosBase := ⟨1000⟩

def contribucionPrivadaValidaArt359
    (montoAporte valorCanastaBasica presupuestoAnualOrg : Nat) (esAnonima registradaYPublicada : Bool) : Bool :=
  !esAnonima && registradaYPublicada &&
  decide (montoAporte ≤ maxCanastasBasicasAporteArt359 * valorCanastaBasica) &&
  decide (montoAporte ≤ aplicarPuntosBase presupuestoAnualOrg bpsMaxPresupuestoAporteArt359)

/-- Art. 360: prohibición de préstamos ordinarios y fuentes prohibidas. -/
def fuenteFinanciamientoPermitidaArt360 (f : FuenteFinanciamientoArt360) (prohibidaArt219 : Bool) : Bool :=
  !prohibidaArt219 &&
  match f with
  | .aportePermitidoPersonaNaturalOJuridica => true
  | _ => false

/-- Art. 361: competencia exclusiva y responsabilidad solidaria de representante/procurador y resp. económico. -/
def gastoOrganizacionAutorizadoArt361 (esRepresentanteOProcurador esResponsableEconomico : Bool) : Bool :=
  esRepresentanteOProcurador && esResponsableEconomico

/-- Art. 362: cuenta bancaria única, contador público autorizado y conservación por `7` años. -/
def aniosConservacionLibrosArt362 : Anios := ⟨7⟩

def gestionContableValidaArt362
    (cuentaUnica firmadaCPA : Bool) (aniosConservacion : Anios) (presentoInformeAnual : Bool) : Bool :=
  cuentaUnica && firmadaCPA && presentoInformeAnual &&
  decide (aniosConservacion.valor ≥ aniosConservacionLibrosArt362.valor)

/-- Art. 363: designación de responsable económico, jefe de campaña y procurador común en campaña. -/
def equipoCampanaCompletoArt363 (respEconomico jefeCampana esAlianza procuradorComun : Bool) : Bool :=
  respEconomico && jefeCampana && (!esAlianza || procuradorComun)

/-- Art. 363.1: auditoría cada `3` años con alternancia y conservación `7` años; retención si no justifica. -/
def frecuenciaAuditoriaAniosArt363_1 : Anios := ⟨3⟩
def aniosConservacionRespaldosArt363_1 : Anios := ⟨7⟩

def controlAuditoriaValidoArt363_1
    (aniosDesdeUltimaAuditoria aniosConservacion : Anios)
    (auditorAlternado justificaTotalidadFondo : Bool) : Bool :=
  auditorAlternado && justificaTotalidadFondo &&
  decide (aniosDesdeUltimaAuditoria.valor ≤ frecuenciaAuditoriaAniosArt363_1.valor) &&
  decide (aniosConservacion.valor ≥ aniosConservacionRespaldosArt363_1.valor)

/-- Art. 364: exención impuestos prediales/transferencias solo para fines políticos; rebaja `50 %` (`5000` bps)
    IR para alianzas con duración ≥ `2` procesos electorales continuos. -/
def minProcesosAlianzaRebajaIRArt364 : Nat := 2
def bpsRebajaImpuestoRentaArt364 : PuntosBase := ⟨5000⟩

def beneficioTributarioOrgArt364
    (impuestoRentaBase procesosAlianzaContinuos : Nat) (bienParaFinesPoliticos esInversion : Bool) : Bool × Nat :=
  let exentoPredial := bienParaFinesPoliticos && !esInversion
  let rebaja := if procesosAlianzaContinuos ≥ minProcesosAlianzaRebajaIRArt364
    then aplicarPuntosBase impuestoRentaBase bpsRebajaImpuestoRentaArt364
    else 0
  (exentoPredial, rebaja)

/-- Art. 365: sistema de control interno obligatorio. -/
def controlInternoValidoArt365 (tieneSistemaControlInterno : Bool) : Bool :=
  tieneSistemaControlInterno

/-- Art. 366: control financiero de organizaciones políticas corresponde al CNE. -/
def controlFinancieroCompetenciaCNEArt366 (ejecutadoPorCNE : Bool) : Bool :=
  ejecutadoPorCNE

/-- Art. 367: informe económico post-electoral dentro de `90` días al CNE con copia a Antilavado. -/
def plazoInformeElectoralDiasArt367 : Dias := ⟨90⟩

def informeElectoralEnPlazoArt367 (diasDesdeFinProceso : Dias) (copiaAntilavado : Bool) : Bool :=
  copiaAntilavado && decide (diasDesdeFinProceso.valor ≤ plazoInformeElectoralDiasArt367.valor)

/-- Art. 368: informe económico anual dentro de `90` días desde cierre del ejercicio anual. -/
def plazoInformeAnualDiasArt368 : Dias := ⟨90⟩

def informeAnualEnPlazoArt368 (diasDesdeCierreAnual : Dias) (registradoEnSistemaContable : Bool) : Bool :=
  registradoEnSistemaContable && decide (diasDesdeCierreAnual.valor ≤ plazoInformeAnualDiasArt368.valor)

/-- Art. 369: control de CNE sobre campañas primarias y publicación de dictámenes en web. -/
def fiscalizacionPrimariasValidaArt369 (publicadoWeb remitePresuncionesIrregularidad : Bool) : Bool :=
  publicadoWeb && remitePresuncionesIrregularidad

/-- Art. 371: agotamiento obligatorio de instancias internas antes de recurrir al TCE. -/
def accesoTCEAsuntoInternoValidoArt371 (agotoRecursosInternos : Bool) : Bool :=
  agotoRecursosInternos

/-- Art. 372: intervención de autoridades en asuntos internos solo por Constitución, Ley o petición de parte. -/
def intervencionAsuntoInternoPermitidaArt372 (habilitadaPorLeyOPeticionParte : Bool) : Bool :=
  habilitadaPorLeyOPeticionParte

/-- Art. 373: defensoría permanente de afiliados o adherentes designada por máximo órgano. -/
def defensoriaInternaValidaArt373 (organoPermanente designadaPorMaxOrgano : Bool) : Bool :=
  organoPermanente && designadaPorMaxOrgano

/-- Art. 374: multas TCE `10` a `100` SBU, suspensión hasta `24` meses, cierre centro capacitación `12` meses,
    mora SRI > `2` años impide recibir recursos del Estado. -/
def multaMinOrgSBUArt374 : SBU := ⟨10⟩
def multaMaxOrgSBUArt374 : SBU := ⟨100⟩
def suspensionMaxMesesArt374 : Meses := ⟨24⟩
def cierreCentroCapacitacionMesesArt374 : Meses := ⟨12⟩
def moraMaximaSRISinSancionAniosArt374 : Anios := ⟨2⟩

def sancionTCEOrgValidaArt374
    (multa : SBU) (suspension : Meses) (mesesCierreCentro : Meses) (aniosMoraSRI : Anios) (recibeFondosEstado : Bool) : Bool :=
  decide (multa.cantidad ≥ multaMinOrgSBUArt374.cantidad) &&
  decide (multa.cantidad ≤ multaMaxOrgSBUArt374.cantidad) &&
  decide (suspension.valor ≤ suspensionMaxMesesArt374.valor) &&
  (!recibeFondosEstado || decide (aniosMoraSRI.valor ≤ moraMaximaSRISinSancionAniosArt374.valor)) &&
  decide (mesesCierreCentro.valor ≥ 0)

def causalCierreCentroCapacitacionArt374 (mesesCerrado : Meses) (justificado : Bool) : Bool :=
  !justificado && decide (mesesCerrado.valor ≥ cierreCentroCapacitacionMesesArt374.valor)

/-- Art. 375: omisión de informe por `2` años consecutivos -> suspensión hasta `12` meses; si no regulariza
    en `12` meses -> cancelación del registro. -/
def aniosOmisionInformeSuspensionArt375 : Anios := ⟨2⟩
def plazoSuspensionRegularizacionMesesArt375 : Meses := ⟨12⟩

def efectoOmisionInformeArt375
    (aniosConsecutivosOmitidos : Anios) (mesesTranscurridos : Meses) (regularizoInforme : Bool) : Bool × Bool :=
  let suspendida := decide (aniosConsecutivosOmitidos.valor ≥ aniosOmisionInformeSuspensionArt375.valor) && !regularizoInforme
  let cancelada := suspendida && decide (mesesTranscurridos.valor > plazoSuspensionRegularizacionMesesArt375.valor)
  (suspendida, cancelada)

/-- Art. 376: multa `2x` contribución ilegal; multa `2x` a `5x` por ingresos omitidos. -/
def factorMultaIlegalArt376 : Nat := 2
def factorMinOmitidoArt376 : Nat := 2
def factorMaxOmitidoArt376 : Nat := 5

def multaFinanciamientoArt376 (montoIlegal montoOmitido multaAplicadaOmitido : Nat) : Nat × Bool :=
  let multaIlegal := montoIlegal * factorMultaIlegalArt376
  let rangoOmitidoOk := decide (multaAplicadaOmitido ≥ montoOmitido * factorMinOmitidoArt376) &&
                        decide (multaAplicadaOmitido ≤ montoOmitido * factorMaxOmitidoArt376)
  (multaIlegal, rangoOmitidoOk)

/-- Art. 377: suspensión de financiamiento público anual hasta `2` años por uso de cuentas distintas. -/
def maxSuspensionCuentasDistintasAniosArt377 : Anios := ⟨2⟩

def suspensionCuentaDistintaValidaArt377 (aniosSuspension : Anios) : Bool :=
  decide (aniosSuspension.valor ≤ maxSuspensionCuentasDistintasAniosArt377.valor)

/-- Art. 378: destitución e inhabilitación electoral hasta `5` años por cuentas distintas. -/
def maxInhabilitacionDirectivoAniosArt378 : Anios := ⟨5⟩

def inhabilitacionDirectivoValidaArt378 (destituido : Bool) (aniosInhabilitacion : Anios) : Bool :=
  destituido && decide (aniosInhabilitacion.valor ≤ maxInhabilitacionDirectivoAniosArt378.valor)

/-- Art. 378.1: legalización fraudulenta implica pérdida de condición y devolución del `100 %` del fondo. -/
def bpsDevolucionFraudeArt378_1 : PuntosBase := ⟨10000⟩

def devolucionFraudeArt378_1 (montoFondoEntregado : Nat) (legalizacionFraudulenta : Bool) : Nat :=
  if legalizacionFraudulenta then aplicarPuntosBase montoFondoEntregado bpsDevolucionFraudeArt378_1
  else 0

/-- Art. 379: sanciones internas tipificadas, proceso oral y garantía irrestricta de defensa. -/
def sancionAfiliadoValidaArt379 (tipificadaEnNormaInterna procesoOral respetaDefensa : Bool) : Bool :=
  tipificadaEnNormaInterna && procesoOral && respetaDefensa

/-- Art. 380: impugnación de estatuto o régimen orgánico dentro de `15` días por afiliados/adherentes. -/
def plazoImpugnacionEstatutoDiasArt380 : Dias := ⟨15⟩

def impugnacionEstatutoValidaArt380 (esAfiliadoOAdherente : Bool) (diasDesdePresentacionCNE : Dias) : Bool :=
  esAfiliadoOAdherente && decide (diasDesdePresentacionCNE.valor ≤ plazoImpugnacionEstatutoDiasArt380.valor)

/-- Art. 381: notificación `24`h, apelación interna `24`h, resolución consejo `24`h, notificación `24`h,
    apelación ante TCE `48`h. -/
def plazoHorasNotificacionYApelacionInternaArt381 : Horas := ⟨24⟩
def plazoHorasApelacionTCEArt381 : Horas := ⟨48⟩

def tramiteContenciosoInternoEnPlazoArt381
    (hNotif1 hApel1 hResConsejo hNotif2 hApelTCE : Horas) (recursosFundados : Bool) : Bool :=
  recursosFundados &&
  decide (hNotif1.valor ≤ plazoHorasNotificacionYApelacionInternaArt381.valor) &&
  decide (hApel1.valor ≤ plazoHorasNotificacionYApelacionInternaArt381.valor) &&
  decide (hResConsejo.valor ≤ plazoHorasNotificacionYApelacionInternaArt381.valor) &&
  decide (hNotif2.valor ≤ plazoHorasNotificacionYApelacionInternaArt381.valor) &&
  decide (hApelTCE.valor ≤ plazoHorasApelacionTCEArt381.valor)

/-- Art. 382: procedimiento interno sumario y oral, prueba ofrecida al inicio y patrocinio garantizado. -/
def procedimientoContenciosoOralValidoArt382
    (sumarioYOral pruebaOfrecidaEnPrimeraPresentacion patrocinioDefensoriaOAbogado : Bool) : Bool :=
  sumarioYOral && pruebaOfrecidaEnPrimeraPresentacion && patrocinioDefensoriaOAbogado

/-- Art. 384: supletoriedad de Derecho Administrativo y aplicación de inmediación, concentración y celeridad. -/
def aplicaSupletoriedadYPrincipiosArt384 (inmediacion concentracion celeridad : Bool) : Bool :=
  inmediacion && concentracion && celeridad

/-- Art. 384.1: consejos consultivos convocados por CNE al menos `1` vez al inicio de cada proceso electoral. -/
def minConvocatoriasConsejoConsultivoArt384_1 : Nat := 1

def consejoConsultivoConvocadoArt384_1 (convocatoriasInicioProceso : Nat) : Bool :=
  decide (convocatoriasInicioProceso ≥ minConvocatoriasConsejoConsultivoArt384_1)

/-- Art. 385: declaratoria de oposición adoptada conforme a estatuto o régimen orgánico. -/
def declaratoriaOposicionValidaArt385 (registradaEnCNE decididaSegunEstatuto : Bool) : Bool :=
  registradaEnCNE && decididaSegunEstatuto

/-- Art. 387: prohibición de persecución, retaliación u hostilización a opositores y servidores. -/
def medidaContraOpositorLicitaArt387 (esPersecucionORetaliacion hostilizaServidor : Bool) : Bool :=
  !esPersecucionORetaliacion && !hostilizaServidor

/-- Art. 388: voceros y representantes de oposición gozan de fuero de Corte Provincial salvo fuero especial. -/
def fueroOposicionEsCorteProvincialArt388 (esVoceroORepresentanteDesignado tieneOtroFueroEspecial : Bool) : Bool :=
  esVoceroORepresentanteDesignado && !tieneOtroFueroEspecial

/-- Art. 389: prohibición absoluta a la oposición de formar cuerpos armados o incitar a FFAA/Policía. -/
def conductaOposicionLicitaArt389 (formaCuerpoArmado incitaFFAAOPolicia : Bool) : Bool :=
  !formaCuerpoArmado && !incitaFFAAOPolicia

/-- Art. 390: oposición puede solicitar información, comparecencias y convocatoria a juicio político. -/
def controlPoliticoOposicionPermitidoArt390 (conformeNormaLegislativaOLocal : Bool) : Bool :=
  conformeNormaLegislativaOLocal

/-- Art. 391: Rondas de Diálogo con igualdad de tiempo y delegado presidencial al menos Ministro. -/
def rondaDialogoValidaArt391 (presidenteDirecto delegadoEsAlMenosMinistro igualdadTiempo : Bool) : Bool :=
  (presidenteDirecto || delegadoEsAlMenosMinistro) && igualdadTiempo

/-- Art. 392: exposición obligatoria de todos los sujetos políticos representados por sus portavoces. -/
def exposicionRondaDialogoCompletaArt392 (todosPortavocesExpusieron : Bool) : Bool :=
  todosPortavocesExpusieron

/-- Art. 393: deber del Presidente o máxima autoridad local de convocar a Rondas de Diálogo. -/
def convocatoriaRondaDialogoValidaArt393 (convocoAVocerosOposicion : Bool) : Bool :=
  convocoAVocerosOposicion

/-- Disposición General Primera: informe técnico de validez de firmas al CNE en `15` días. -/
def plazoInformeFirmasIniciativaDiasDG1 : Dias := ⟨15⟩

def informeFirmasEnPlazoDG1 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoInformeFirmasIniciativaDiasDG1.valor)

/-- Disposición General Tercera: impugnación acta JRV en audiencia; acta numérica `48`h ante CNE;
    apelación `3`d ante TCE; resolución TCE en `7`d. -/
def plazoImpugnacionActaNumericaHorasDG3 : Horas := ⟨48⟩
def plazoApelacionTCEDiasDG3 : Dias := ⟨3⟩
def plazoResolucionTCEDiasDG3 : Dias := ⟨7⟩

def impugnacionEscrutinioEnPlazoDG3
    (enAudienciaEscrutinioJRV tieneInconsistenciaNumerica : Bool)
    (horasImpugnacionCNE : Horas) (diasApelacionTCE diasResolucionTCE : Dias) : Bool :=
  enAudienciaEscrutinioJRV && tieneInconsistenciaNumerica &&
  decide (horasImpugnacionCNE.valor ≤ plazoImpugnacionActaNumericaHorasDG3.valor) &&
  decide (diasApelacionTCE.valor ≤ plazoApelacionTCEDiasDG3.valor) &&
  decide (diasResolucionTCE.valor ≤ plazoResolucionTCEDiasDG3.valor)

/-- Disposición General Quinta: exención Art. 58 LOSEP en período electoral con informe posterior. -/
def contratacionElectoralValidaDG5 (enPeriodoElectoralDeclarado presentoInformeMinisterio : Bool) : Bool :=
  enPeriodoElectoralDeclarado && presentoInformeMinisterio

/-- Disposición General Sexta: normas de campaña, gasto y sanciones aplican a democracia directa. -/
def aplicaRegimenCampanaDemocraciaDirectaDG6 (esProcesoDemocraciaDirecta : Bool) : Bool :=
  esProcesoDemocraciaDirecta

/-- Disposición General Octava: prohibido aplicar reformas electorales que entren en vigencia en
    el `1` año anterior a la elección. -/
def aniosProhibicionReformaPreviaDG8 : Anios := ⟨1⟩

def reformaElectoralAplicableEnEleccionDG8 (aniosAntesDeEleccion : Anios) : Bool :=
  decide (aniosAntesDeEleccion.valor > aniosProhibicionReformaPreviaDG8.valor)

/-- Disposición General Novena: Registro Electoral Pasivo tras `4` elecciones sin votar ni trámites
    (salvo voto facultativo). -/
def eleccionesSinVotoPasivoDG9 : Nat := 4

def pasaARegistroElectoralPasivoDG9
    (eleccionesSinVotar : Nat) (realizoTramiteCNE votoFacultativo : Bool) : Bool :=
  !votoFacultativo && !realizoTramiteCNE &&
  decide (eleccionesSinVotar ≥ eleccionesSinVotoPasivoDG9)

/-- Disposición General Décima: jóvenes entre `18` y `29` años de edad. -/
def edadMinJovenDG10 : Anios := ⟨18⟩
def edadMaxJovenDG10 : Anios := ⟨29⟩

def esJovenElectoralDG10 (edad : Anios) : Bool :=
  decide (edad.valor ≥ edadMinJovenDG10.valor) && decide (edad.valor ≤ edadMaxJovenDG10.valor)

/-- Disposición General Décima Primera: todo aporte > USD `10.000` requiere formulario de origen lícito. -/
def umbralOrigenLicitoUSDDG11 : DolaresUSD := ⟨10000⟩

def aporteRequiereOrigenLicitoDG11 (monto : DolaresUSD) (fraccionado : Bool) : Bool :=
  fraccionado || decide (monto.valor > umbralOrigenLicitoUSDDG11.valor)

/-- Disposición General Décima Segunda: unidad complementaria antilavado y reporte UAFE. -/
def cumpleControlAntilavadoDG12 (unidadAntilavadoCreada reportaAUAFE : Bool) : Bool :=
  unidadAntilavadoCreada && reportaAUAFE

/-- Disposición General Décima Tercera: procesos iniciados concluyen con ley vigente al ocurrir hechos. -/
def aplicaLeyVigenteAlHechoDG13 (procesoIniciadoAntesReforma : Bool) : Bool :=
  procesoIniciadoAntesReforma

/-- Disposición General Décima Cuarta: herramienta tecnológica cero papeles obligatoria en bancos. -/
def institucionFinancieraCumpleHerramientaDG14 (incorporoHerramientaCNE : Bool) : Bool :=
  incorporoHerramientaCNE

/-- Disposición Transitoria Primera (2020): Sistema de Interconexión de Datos en `120` días. -/
def plazoSistemaInterconexionDiasDT1_2 : Dias := ⟨120⟩

def sistemaInterconexionEnPlazoDT1_2 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoSistemaInterconexionDiasDT1_2.valor)

/-- Disposición Transitoria Segunda (2020): Plan en `18` meses, ejecución en `3` años, pleno en `5` años. -/
def plazoPlanOperativoMesesDT2_2 : Meses := ⟨18⟩
def plazoEjecucionPlanAniosDT2_2 : Anios := ⟨3⟩
def plazoSistemaPlenoAniosDT2_2 : Anios := ⟨5⟩

def etapaInterconexionEnPlazoDT2_2
    (etapa : EtapaSistemaInterconexionDT2_2) (meses : Meses) (anios : Anios) : Bool :=
  match etapa with
  | .planOperativoAsamblea => decide (meses.valor ≤ plazoPlanOperativoMesesDT2_2.valor)
  | .ejecucionPlan => decide (anios.valor ≤ plazoEjecucionPlanAniosDT2_2.valor)
  | .operatividadPlena => decide (anios.valor ≤ plazoSistemaPlenoAniosDT2_2.valor)

/-- Disposición Transitoria Tercera (2020): encabezamiento progresivo de mujeres `15 %` / `30 %` / `50 %`. -/
def bpsEncabezamientoNacionalesDT3_2 : PuntosBase := ⟨1500⟩
def bpsEncabezamientoSeccionalesDT3_2 : PuntosBase := ⟨3000⟩
def bpsEncabezamientoPlenoDT3_2 : PuntosBase := ⟨5000⟩

def cumpleEncabezamientoProgresivoDT3_2
    (etapa : EtapaProgresivaMujeresDT3_2) (listasMujeres totalListas : Nat) : Bool :=
  let bps := match etapa with
    | .generalesInmediatasNacionales => bpsEncabezamientoNacionalesDT3_2
    | .seccionalesInmediatas => bpsEncabezamientoSeccionalesDT3_2
    | .eleccionesSubsiguientes => bpsEncabezamientoPlenoDT3_2
  decide (listasMujeres ≥ aplicarPuntosBase totalListas bps)

/-- Disposición Transitoria Cuarta (2020): conformación paritaria de estructuras de jóvenes en `1` año. -/
def plazoEstructurasJovenesAniosDT4_2 : Anios := ⟨1⟩

def estructuraJovenesEnPlazoDT4_2 (aniosTranscurridos : Anios) (paritaria : Bool) : Bool :=
  paritaria && decide (aniosTranscurridos.valor ≤ plazoEstructurasJovenesAniosDT4_2.valor)

/-- Disposición Transitoria Quinta (2020): auditoría independiente al registro electoral en `120` días. -/
def plazoAuditoriaRegistroDiasDT5_2 : Dias := ⟨120⟩

def auditoriaRegistroEnPlazoDT5_2 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoAuditoriaRegistroDiasDT5_2.valor)

/-- Disposición Transitoria Sexta (2020): auditoría internacional de conteo de votos en `180` días. -/
def plazoAuditoriaConteoDiasDT6_2 : Dias := ⟨180⟩

def auditoriaConteoEnPlazoDT6_2 (diasTranscurridos : Dias) (avalInternacional : Bool) : Bool :=
  avalInternacional && decide (diasTranscurridos.valor ≤ plazoAuditoriaConteoDiasDT6_2.valor)

/-- Disposición Transitoria Séptima (2020): auditoría del sistema de validación de firmas en `120` días. -/
def plazoAuditoriaFirmasDiasDT7_2 : Dias := ⟨120⟩

def auditoriaFirmasEnPlazoDT7_2 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoAuditoriaFirmasDiasDT7_2.valor)

/-- Disposición Transitoria Octava (2020): unidad especializada de gasto electoral en CGE en `120` días. -/
def plazoUnidadContraloriaDiasDT8 : Dias := ⟨120⟩

def unidadContraloriaEnPlazoDT8 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoUnidadContraloriaDiasDT8.valor)

/-- Disposición Transitoria Novena (2020): pilotos de voto electrónico, telemático y por correspondencia. -/
def pilotoVotoExteriorValidoDT9 (cadenaCustodiaSecreta disponibleEscrutinio : Bool) : Bool :=
  cadenaCustodiaSecreta && disponibleEscrutinio

/-- Disposición Transitoria Décima (2020): creación de la unidad complementaria antilavado en `180` días. -/
def plazoUnidadAntilavadoDiasDT10 : Dias := ⟨180⟩

def unidadAntilavadoEnPlazoDT10 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoUnidadAntilavadoDiasDT10.valor)

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % del Bloque04 (104/104 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-318", categoria := .regla_determinista, resumen := "Registro obligatorio ante CNE de toda modificación a documentos de inscripción.", funcionesAsociadas := ["modificacionDocumentosValidaArt318"] }
  , { unidadId := "art-319", categoria := .regla_determinista, resumen := "Directivas provinciales en al menos la mitad de provincias incluyendo 2 de las 3 más pobladas.", funcionesAsociadas := ["directivasPartidoValidasArt319"] }
  , { unidadId := "art-320", categoria := .regla_determinista, resumen := "Afiliados ≥ 1.5 % del registro electoral con distribución máxima 60 % y mínima 40 %.", funcionesAsociadas := ["registroAfiliadosPartidoValidoArt320"] }
  , { unidadId := "art-321", categoria := .regla_determinista, resumen := "Contenido mínimo de 6 elementos del estatuto del partido y máximo 1 reelección directiva.", funcionesAsociadas := ["estatutoPartidoValidoArt321"] }
  , { unidadId := "art-322", categoria := .regla_determinista, resumen := "Adherentes ≥ 1.5 % del registro jurisdiccional y adherentes permanentes ≥ 10 %.", funcionesAsociadas := ["inscripcionMovimientoValidaArt322"] }
  , { unidadId := "art-323", categoria := .regla_determinista, resumen := "Contenido mínimo de 6 elementos del régimen orgánico y máximo 1 reelección directiva.", funcionesAsociadas := ["regimenOrganicoValidoArt323"] }
  , { unidadId := "art-324", categoria := .regla_derrotable, resumen := "Equiparación de movimiento a partido con 5 % en 2 elecciones pluripersonales consecutivas.", funcionesAsociadas := ["movimientoEquiparadoPartidoArt324"] }
  , { unidadId := "art-325", categoria := .regla_determinista, resumen := "Alianzas entre 2 o más organizaciones registradas hasta 15 días antes de inscripciones.", funcionesAsociadas := ["alianzaValidaArt325"] }
  , { unidadId := "art-326", categoria := .regla_determinista, resumen := "Fusión de organizaciones políticas por creación de nueva org o absorción vigente.", funcionesAsociadas := ["ModalidadFusionArt326", "fusionOrganizacionesValidaArt326"] }
  , { unidadId := "art-327", categoria := .regla_mixta, resumen := "Cancelación de inscripción (5 %, 3 asambleístas, 8 % alcaldías, 10 % cantones, 180d alianza, < 50 % afiliados, 120d).", funcionesAsociadas := ["CausalCancelacionOrgArt327", "umbralNacionalCumplidoArt327", "cancelacionEnVentanaArt327", "liquidacionYDestinoArt327", "alianzaVigentePostProcesoArt327", "mantieneAfiliadosSupervivenciaArt327"] }
  , { unidadId := "art-327-1", categoria := .regla_determinista, resumen := "Designación de liquidador por CNE en causales 3, 4, 6, 7 y 8 del Art. 327.", funcionesAsociadas := ["cneDesignaLiquidadorArt327_1"] }
  , { unidadId := "art-328", categoria := .regla_determinista, resumen := "Plazo de 10d para resolución CNE, 90d previos a convocatoria y 1 año para subsanar.", funcionesAsociadas := ["inscripcionEnPlazosArt328"] }
  , { unidadId := "art-329", categoria := .regla_determinista, resumen := "Procedencia del recurso subjetivo contencioso electoral ante TCE sobre inscripciones.", funcionesAsociadas := ["procedeRecursoSubjetivoInscripcionArt329"] }
  , { unidadId := "art-330", categoria := .regla_derrotable, resumen := "Derechos políticos, bancada mínima 10 % y prohibición de hospitales y artistas internacionales.", funcionesAsociadas := ["actividadPoliticaPermitidaArt330"] }
  , { unidadId := "art-331", categoria := .regla_mixta, resumen := "17 obligaciones de organizaciones políticas incluyendo 25 % jóvenes en directivas.", funcionesAsociadas := ["cumpleObligacionDirectivaJovenesArt331"] }
  , { unidadId := "art-332", categoria := .regla_determinista, resumen := "Estructura nacional de partidos en al menos 50 % de provincias y 2 de 3 más pobladas.", funcionesAsociadas := ["estructuraPartidoValidaArt332"] }
  , { unidadId := "art-333", categoria := .regla_determinista, resumen := "Estructura mínima obligatoria de movimientos políticos.", funcionesAsociadas := ["estructuraMovimientoValidaArt333"] }
  , { unidadId := "art-334", categoria := .regla_determinista, resumen := "Requisitos de afiliación voluntaria y adhesión permanente.", funcionesAsociadas := ["puedeAfiliarseOAdherirArt334"] }
  , { unidadId := "art-335", categoria := .regla_determinista, resumen := "Adquisición de calidad por inscripción en registro y remisión inmediata al CNE.", funcionesAsociadas := ["registroAfiliadoValidoArt335"] }
  , { unidadId := "art-336", categoria := .regla_derrotable, resumen := "Prohibición de postular por otra org salvo renuncia 90d antes o autorización expresa.", funcionesAsociadas := ["puedePostularPorOtraOrgArt336"] }
  , { unidadId := "art-337", categoria := .regla_determinista, resumen := "Derechos estatutarios, participativos y de impugnación de afiliados y adherentes.", funcionesAsociadas := ["derechosAfiliadoReconocidosArt337"] }
  , { unidadId := "art-338", categoria := .regla_determinista, resumen := "Consulta interna/revocatoria: apoyo 10 %, una vez, mitad del período, mayoría absoluta.", funcionesAsociadas := ["consultaInternaValidaYAprobadaArt338"] }
  , { unidadId := "art-339", categoria := .regla_determinista, resumen := "Cinco deberes obligatorios de afiliados y adherentes permanentes.", funcionesAsociadas := ["cumpleDeberesAfiliadoArt339"] }
  , { unidadId := "art-340", categoria := .regla_determinista, resumen := "Incompatibilidad absoluta de afiliación para FFAA, Policía, jueces y órganos electorales.", funcionesAsociadas := ["CargoIncompatibilidadAfiliacionArt340", "puedeMantenerAfiliacionEnCargoArt340"] }
  , { unidadId := "art-341", categoria := .regla_determinista, resumen := "Prohibición de doble afiliación y renuncia libre sin expresión de causa.", funcionesAsociadas := ["afiliacionUnicaValidaArt341"] }
  , { unidadId := "art-342", categoria := .definicion, resumen := "Causales de pérdida de la calidad de afiliado o adherente permanente.", funcionesAsociadas := ["CausaPerdidaAfiliacionArt342", "causaPerdidaAfiliacionValidaArt342"] }
  , { unidadId := "art-343", categoria := .regla_determinista, resumen := "Democracia interna, alternabilidad y paridad entre mujeres y hombres en directivas.", funcionesAsociadas := ["directivaDemocraticaYParitariaArt343"] }
  , { unidadId := "art-344", categoria := .regla_determinista, resumen := "Órgano electoral central con mínimo 3 miembros y doble instancia antes de TCE.", funcionesAsociadas := ["organoElectoralInternoValidoArt344"] }
  , { unidadId := "art-345", categoria := .regla_mixta, resumen := "Ventana de democracia interna de 15d dentro de 60d previos y auditoría con 10 %.", funcionesAsociadas := ["democraciaInternaEnPlazoArt345"] }
  , { unidadId := "art-346", categoria := .regla_determinista, resumen := "Tope estatutario de invitados y definición previa de ubicación en listas.", funcionesAsociadas := ["postulacionInvitadosValidaArt346"] }
  , { unidadId := "art-347", categoria := .regla_determinista, resumen := "Requisitos de precandidatos internos, publicación web y veto a ataques personales.", funcionesAsociadas := ["precandidaturaInternaValidaArt347"] }
  , { unidadId := "art-348", categoria := .regla_mixta, resumen := "Modalidades de elección interna (0.5 % representativas, > 16 años, 5 años residencia, padrones 45d/30d).", funcionesAsociadas := ["ModalidadEleccionInternaArt348", "sufragioPrimariasAbiertasHabilitadoArt348", "eleccionInternaModalidadValidaArt348"] }
  , { unidadId := "art-349", categoria := .regla_determinista, resumen := "Elección de autoridades al menos cada 4 años y una sola reelección consecutiva.", funcionesAsociadas := ["renovacionAutoridadesValidaArt349"] }
  , { unidadId := "art-351", categoria := .regla_determinista, resumen := "Elección de delegados internos por voto libre, universal, igual y secreto.", funcionesAsociadas := ["delegadosRepresentativosValidosArt351"] }
  , { unidadId := "art-352", categoria := .regla_determinista, resumen := "Funciones del órgano electoral central y tope de gasto interno del 15 % con imputación.", funcionesAsociadas := ["gastoCampanaInternaSinExcedenteArt352"] }
  , { unidadId := "art-352-1", categoria := .definicion, resumen := "Definición de precandidata o precandidato seleccionado en democracia interna.", funcionesAsociadas := [] }
  , { unidadId := "art-353", categoria := .regla_determinista, resumen := "Aportes en dinero únicamente vía Sistema Financiero Nacional en cuenta única CNE.", funcionesAsociadas := ["aporteDineroValidoArt353"] }
  , { unidadId := "art-354", categoria := .regla_determinista, resumen := "Propiedad de bienes adquiridos y su incorporación al registro contable.", funcionesAsociadas := ["bienOrgRegistradoArt354"] }
  , { unidadId := "art-355", categoria := .regla_mixta, resumen := "Fondo Partidario Permanente (0.3 por mil PGE, 50/35/15 %, +20 % alianza, 50 %/30 %, 2 años suspensión).", funcionesAsociadas := ["calcularMontoFondoYRepartoArt355", "bonoAlianzaFondoArt355", "usoFondoPartidarioValidoArt355"] }
  , { unidadId := "art-356", categoria := .regla_determinista, resumen := "Entrega del Fondo Partidario condicionada a contabilidad previa y cero deudas estatales.", funcionesAsociadas := ["habilitadoEntregaFondoArt356"] }
  , { unidadId := "art-357", categoria := .regla_determinista, resumen := "Plazo de 1 año para completar requisitos de partido tras obtener 5 % en 2 elecciones.", funcionesAsociadas := ["movimientoMantieneFondoArt357"] }
  , { unidadId := "art-358", categoria := .regla_determinista, resumen := "Financiamiento estatal exclusivo de propaganda electoral y prohibición de contratación privada.", funcionesAsociadas := ["publicidadElectoralPermitidaArt358"] }
  , { unidadId := "art-359", categoria := .regla_determinista, resumen := "Tope de aporte privado de 200 canastas básicas y 10 % del presupuesto anual; cero anónimos.", funcionesAsociadas := ["contribucionPrivadaValidaArt359"] }
  , { unidadId := "art-360", categoria := .regla_determinista, resumen := "Fuentes de financiamiento prohibidas y prohibición de préstamos ordinarios.", funcionesAsociadas := ["FuenteFinanciamientoArt360", "fuenteFinanciamientoPermitidaArt360"] }
  , { unidadId := "art-361", categoria := .regla_determinista, resumen := "Competencia exclusiva y responsabilidad solidaria sobre recepción y gasto de fondos.", funcionesAsociadas := ["gastoOrganizacionAutorizadoArt361"] }
  , { unidadId := "art-362", categoria := .regla_determinista, resumen := "Cuenta bancaria única, firma de CPA y conservación de respaldos por 7 años.", funcionesAsociadas := ["gestionContableValidaArt362"] }
  , { unidadId := "art-363", categoria := .regla_determinista, resumen := "Designación obligatoria de responsable económico, jefe de campaña y procurador común.", funcionesAsociadas := ["equipoCampanaCompletoArt363"] }
  , { unidadId := "art-363-1", categoria := .regla_determinista, resumen := "Auditoría contable cada 3 años con alternancia, conservación 7 años y revisión UAFE.", funcionesAsociadas := ["controlAuditoriaValidoArt363_1"] }
  , { unidadId := "art-364", categoria := .regla_derrotable, resumen := "Exención predial política y rebaja del 50 % IR en alianzas ≥ 2 procesos continuos.", funcionesAsociadas := ["beneficioTributarioOrgArt364"] }
  , { unidadId := "art-365", categoria := .regla_determinista, resumen := "Obligación de sistema de control interno económico-contable.", funcionesAsociadas := ["controlInternoValidoArt365"] }
  , { unidadId := "art-366", categoria := .regla_determinista, resumen := "Control financiero de organizaciones políticas atribuido al CNE.", funcionesAsociadas := ["controlFinancieroCompetenciaCNEArt366"] }
  , { unidadId := "art-367", categoria := .regla_determinista, resumen := "Informe económico post-electoral en 90 días al CNE con copia a Antilavado.", funcionesAsociadas := ["informeElectoralEnPlazoArt367"] }
  , { unidadId := "art-368", categoria := .regla_determinista, resumen := "Informe económico anual en 90 días desde cierre de ejercicio en sistema contable.", funcionesAsociadas := ["informeAnualEnPlazoArt368"] }
  , { unidadId := "art-369", categoria := .regla_determinista, resumen := "Fiscalización CNE de campañas primarias y publicación web de dictámenes.", funcionesAsociadas := ["fiscalizacionPrimariasValidaArt369"] }
  , { unidadId := "art-370", categoria := .definicion, resumen := "Definición de asuntos internos y competencia de resolución por órganos estatutarios.", funcionesAsociadas := [] }
  , { unidadId := "art-371", categoria := .regla_determinista, resumen := "Agotamiento obligatorio de recursos internos antes de acudir al TCE.", funcionesAsociadas := ["accesoTCEAsuntoInternoValidoArt371"] }
  , { unidadId := "art-372", categoria := .regla_determinista, resumen := "Límite de intervención de autoridades en asuntos internos.", funcionesAsociadas := ["intervencionAsuntoInternoPermitidaArt372"] }
  , { unidadId := "art-373", categoria := .regla_determinista, resumen := "Defensoría permanente de afiliados y adherentes designada por máximo órgano.", funcionesAsociadas := ["defensoriaInternaValidaArt373"] }
  , { unidadId := "art-374", categoria := .regla_mixta, resumen := "Sanciones TCE: multas 10–100 SBU, suspensión hasta 24m, cierre 12m, mora SRI > 2 años.", funcionesAsociadas := ["sancionTCEOrgValidaArt374", "causalCierreCentroCapacitacionArt374"] }
  , { unidadId := "art-375", categoria := .regla_determinista, resumen := "Suspensión hasta 12m por omitir informe 2 años consecutivos y cancelación si no regulariza.", funcionesAsociadas := ["efectoOmisionInformeArt375"] }
  , { unidadId := "art-376", categoria := .regla_mixta, resumen := "Multa 2x contribución ilegal y multa de 2x a 5x valor de ingresos omitidos.", funcionesAsociadas := ["multaFinanciamientoArt376"] }
  , { unidadId := "art-377", categoria := .regla_determinista, resumen := "Suspensión de financiamiento público hasta 2 años por depósito en cuentas distintas.", funcionesAsociadas := ["suspensionCuentaDistintaValidaArt377"] }
  , { unidadId := "art-378", categoria := .regla_determinista, resumen := "Destitución e inhabilitación electoral hasta 5 años por cuentas distintas.", funcionesAsociadas := ["inhabilitacionDirectivoValidaArt378"] }
  , { unidadId := "art-378-1", categoria := .regla_determinista, resumen := "Pérdida de condición y devolución del 100 % del fondo por legalización fraudulenta.", funcionesAsociadas := ["devolucionFraudeArt378_1"] }
  , { unidadId := "art-379", categoria := .regla_determinista, resumen := "Tipicidad interna de sanciones a afiliados, proceso oral y garantía de defensa.", funcionesAsociadas := ["sancionAfiliadoValidaArt379"] }
  , { unidadId := "art-380", categoria := .regla_determinista, resumen := "Impugnación de estatuto o régimen orgánico dentro de 15 días ante CNE.", funcionesAsociadas := ["impugnacionEstatutoValidaArt380"] }
  , { unidadId := "art-381", categoria := .regla_determinista, resumen := "Plazos del contencioso interno: 24h notificación/apelación/resolución y 48h ante TCE.", funcionesAsociadas := ["tramiteContenciosoInternoEnPlazoArt381"] }
  , { unidadId := "art-382", categoria := .regla_determinista, resumen := "Procedimiento contencioso interno sumario y oral con patrocinio.", funcionesAsociadas := ["procedimientoContenciosoOralValidoArt382"] }
  , { unidadId := "art-383", categoria := .no_operativa, resumen := "Remisión general a trámite, admisibilidad y plazos de recursos ante TCE en Ley Electoral.", funcionesAsociadas := [] }
  , { unidadId := "art-384", categoria := .regla_determinista, resumen := "Supletoriedad administrativa y deber de inmediación, concentración y celeridad.", funcionesAsociadas := ["aplicaSupletoriedadYPrincipiosArt384"] }
  , { unidadId := "art-384-1", categoria := .regla_determinista, resumen := "Consejos consultivos convocados por CNE al menos 1 vez al inicio de cada proceso.", funcionesAsociadas := ["consejoConsultivoConvocadoArt384_1"] }
  , { unidadId := "art-385", categoria := .regla_determinista, resumen := "Derecho y declaratoria formal de oposición política conforme al estatuto.", funcionesAsociadas := ["declaratoriaOposicionValidaArt385"] }
  , { unidadId := "art-386", categoria := .no_operativa, resumen := "Disposición declarativa sobre objetivo democrático y pluralista de la oposición.", funcionesAsociadas := [] }
  , { unidadId := "art-387", categoria := .regla_determinista, resumen := "Prohibición de persecución, retaliación u hostilización en el ejercicio de oposición.", funcionesAsociadas := ["medidaContraOpositorLicitaArt387"] }
  , { unidadId := "art-388", categoria := .regla_derrotable, resumen := "Fuero de Corte Provincial para voceros de oposición salvo fuero especial.", funcionesAsociadas := ["fueroOposicionEsCorteProvincialArt388"] }
  , { unidadId := "art-389", categoria := .regla_determinista, resumen := "Prohibición de formación de cuerpos armados o incitación a Fuerza Pública.", funcionesAsociadas := ["conductaOposicionLicitaArt389"] }
  , { unidadId := "art-390", categoria := .regla_determinista, resumen := "Facultades de control político de la oposición ante Asamblea y GAD.", funcionesAsociadas := ["controlPoliticoOposicionPermitidoArt390"] }
  , { unidadId := "art-391", categoria := .regla_determinista, resumen := "Rondas de Diálogo con igualdad de tiempo y delegado presidencial al menos Ministro.", funcionesAsociadas := ["rondaDialogoValidaArt391"] }
  , { unidadId := "art-392", categoria := .regla_determinista, resumen := "Exposición obligatoria de todos los sujetos políticos representados en Rondas de Diálogo.", funcionesAsociadas := ["exposicionRondaDialogoCompletaArt392"] }
  , { unidadId := "art-393", categoria := .regla_determinista, resumen := "Obligación de convocar a voceros de oposición a Rondas de Diálogo.", funcionesAsociadas := ["convocatoriaRondaDialogoValidaArt393"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Plazo de 15 días al CNE para informe de validez de firmas de iniciativa ciudadana.", funcionesAsociadas := ["informeFirmasEnPlazoDG1"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Impugnación de actas JRV en audiencia, numérica en 48h CNE, 3d TCE y 7d resolución.", funcionesAsociadas := ["impugnacionEscrutinioEnPlazoDG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .no_operativa, resumen := "Norma interpretativa de nomenclatura de juntas electorales territoriales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_derrotable, resumen := "Exención de límites Art. 58 LOSEP en período electoral e informe al Ministerio.", funcionesAsociadas := ["contratacionElectoralValidaDG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista, resumen := "Extensión del régimen de campaña, límites de gasto y sanciones a democracia directa.", funcionesAsociadas := ["aplicaRegimenCampanaDemocraciaDirectaDG6"] }
  , { unidadId := "disposicion-general-septima", categoria := .definicion, resumen := "Definición de sujetos políticos en consulta popular, referéndum y revocatoria.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista, resumen := "Ciclo del Periodo Electoral y veto de reformas legales durante el año previo a elección.", funcionesAsociadas := ["reformaElectoralAplicableEnEleccionDG8"] }
  , { unidadId := "disposicion-general-novena", categoria := .regla_derrotable, resumen := "Registro Electoral Pasivo tras 4 elecciones sin votar ni trámites salvo voto facultativo.", funcionesAsociadas := ["pasaARegistroElectoralPasivoDG9"] }
  , { unidadId := "disposicion-general-decima", categoria := .definicion, resumen := "Definición legal de jóvenes entre 18 y 29 años de edad.", funcionesAsociadas := ["esJovenElectoralDG10"] }
  , { unidadId := "disposicion-general-decima-primera", categoria := .regla_determinista, resumen := "Formulario de origen lícito obligatorio para aportes superiores a USD 10.000.", funcionesAsociadas := ["aporteRequiereOrigenLicitoDG11"] }
  , { unidadId := "disposicion-general-decima-segunda", categoria := .regla_determinista, resumen := "Unidad complementaria antilavado en CNE y reporte obligatorio ante UAFE.", funcionesAsociadas := ["cumpleControlAntilavadoDG12"] }
  , { unidadId := "disposicion-general-decima-tercera", categoria := .regla_determinista, resumen := "Ultraactividad procedimental para procesos iniciados bajo hechos previos.", funcionesAsociadas := ["aplicaLeyVigenteAlHechoDG13"] }
  , { unidadId := "disposicion-general-decima-cuarta", categoria := .regla_determinista, resumen := "Herramienta tecnológica cero papeles obligatoria en instituciones financieras.", funcionesAsociadas := ["institucionFinancieraCumpleHerramientaDG14"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .no_operativa, resumen := "Disposición transitoria histórica de reparto del Fondo Partidario tras proceso 2009.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera-2", categoria := .regla_determinista, resumen := "Creación del Sistema de Interconexión de Datos en plazo de 120 días.", funcionesAsociadas := ["sistemaInterconexionEnPlazoDT1_2"] }
  , { unidadId := "disposicion-transitoria-segunda-2", categoria := .regla_determinista, resumen := "Fases de interconexión de datos: 18 meses plan, 3 años ejecución, 5 años pleno.", funcionesAsociadas := ["EtapaSistemaInterconexionDT2_2", "etapaInterconexionEnPlazoDT2_2"] }
  , { unidadId := "disposicion-transitoria-tercera-2", categoria := .regla_determinista, resumen := "Progresividad de encabezamiento de mujeres en listas: 15 %, 30 % y 50 %.", funcionesAsociadas := ["EtapaProgresivaMujeresDT3_2", "cumpleEncabezamientoProgresivoDT3_2"] }
  , { unidadId := "disposicion-transitoria-cuarta-2", categoria := .regla_determinista, resumen := "Plazo de 1 año para conformar estructuras paritarias de jóvenes.", funcionesAsociadas := ["estructuraJovenesEnPlazoDT4_2"] }
  , { unidadId := "disposicion-transitoria-quinta-2", categoria := .regla_determinista, resumen := "Plazo de 120 días para auditoría independiente del registro electoral.", funcionesAsociadas := ["auditoriaRegistroEnPlazoDT5_2"] }
  , { unidadId := "disposicion-transitoria-sexta-2", categoria := .regla_determinista, resumen := "Plazo de 180 días para auditoría internacional al sistema de conteo de votos.", funcionesAsociadas := ["auditoriaConteoEnPlazoDT6_2"] }
  , { unidadId := "disposicion-transitoria-septima-2", categoria := .regla_determinista, resumen := "Plazo de 120 días para auditoría al sistema de validación de firmas.", funcionesAsociadas := ["auditoriaFirmasEnPlazoDT7_2"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Plazo de 120 días a la Contraloría para crear unidad de gasto electoral.", funcionesAsociadas := ["unidadContraloriaEnPlazoDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Pilotos de voto electrónico, telemático y postal en el exterior con cadena de custodia.", funcionesAsociadas := ["pilotoVotoExteriorValidoDT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Plazo de 180 días para crear la unidad complementaria antilavado.", funcionesAsociadas := ["unidadAntilavadoEnPlazoDT10"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cd_b4_cargo_incompatible_sin_desafiliacion_prohibido_art340 :
    ∀ (c : CargoIncompatibilidadAfiliacionArt340),
      c ≠ .ciudadanoSinCargoIncompatible →
      puedeMantenerAfiliacionEnCargoArt340 c false = false := by
  intro c hc
  cases c <;> simp_all [puedeMantenerAfiliacionEnCargoArt340]

theorem thm_cd_b4_contratacion_privada_publicidad_siempre_prohibida_art358 :
    ∀ (finCNE : Bool),
      publicidadElectoralPermitidaArt358 finCNE true = false := by
  intro finCNE
  cases finCNE <;> rfl

theorem thm_cd_b4_oposicion_cuerpos_armados_siempre_prohibido_art389 :
    ∀ (incita : Bool),
      conductaOposicionLicitaArt389 true incita = false := by
  intro incita
  rfl

theorem thm_cd_b4_inversion_financiera_fondo_acarrea_suspension_2_anios_art355 :
    ∀ (rec form func : Nat),
      usoFondoPartidarioValidoArt355 rec form func true = (false, ⟨2⟩) := by
  intro rec form func
  rfl

theorem thm_cd_b4_aporte_anonimo_siempre_invalido_art359 :
    ∀ (monto canasta pres : Nat) (pub : Bool),
      contribucionPrivadaValidaArt359 monto canasta pres true pub = false := by
  intro monto canasta pres pub
  rfl

theorem thm_cd_b4_devolucion_fraude_sin_fraude_cero_y_con_fraude_100_art378_1 :
    ∀ (monto : Nat),
      devolucionFraudeArt378_1 monto false = 0 ∧
      devolucionFraudeArt378_1 monto true = monto := by
  intro monto
  constructor
  · rfl
  · unfold devolucionFraudeArt378_1 bpsDevolucionFraudeArt378_1 aplicarPuntosBase
    simp

theorem thm_cd_b4_registro_pasivo_excluye_voto_facultativo_dg9 :
    ∀ (n : Nat) (tramite : Bool),
      pasaARegistroElectoralPasivoDG9 n tramite true = false := by
  intro n tramite
  rfl

theorem thm_cd_b4_joven_fuera_de_18_a_29_falso_dg10 :
    ∀ (e : Anios),
      e.valor < 18 ∨ e.valor > 29 →
      esJovenElectoralDG10 e = false := by
  intro e he
  unfold esJovenElectoralDG10 edadMinJovenDG10 edadMaxJovenDG10
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    modificacionDocumentosValidaArt318 true = true ∧
    modificacionDocumentosValidaArt318 false = false ∧
    directivasPartidoValidasArt319 12 24 1 = false ∧
    directivasPartidoValidasArt319 12 24 2 = true ∧
    directivasPartidoValidasArt319 12 24 3 = true ∧
    directivasPartidoValidasArt319 11 24 2 = false ∧
    registroAfiliadosPartidoValidoArt320 10000 149 89 60 true true = false ∧
    registroAfiliadosPartidoValidoArt320 10000 150 90 60 true true = true ∧
    registroAfiliadosPartidoValidoArt320 10000 150 91 59 true true = false ∧
    registroAfiliadosPartidoValidoArt320 10000 151 90 61 true true = true ∧
    registroAfiliadosPartidoValidoArt320 10000 10000 6000 4000 true true = true ∧
    registroAfiliadosPartidoValidoArt320 10000 10000 6000 3999 true true = false ∧
    registroAfiliadosPartidoValidoArt320 10000 10000 6001 3999 true true = false ∧
    registroAfiliadosPartidoValidoArt320 10000 10000 6001 4000 true true = false ∧
    registroAfiliadosPartidoValidoArt320 10000 10001 6001 4000 true true = false ∧
    registroAfiliadosPartidoValidoArt320 10000 10000 5999 4000 true true = true ∧
    estatutoPartidoValidoArt321 true false 0 = true ∧
    estatutoPartidoValidoArt321 true false 1 = true ∧
    estatutoPartidoValidoArt321 true false 2 = false ∧
    inscripcionMovimientoValidaArt322 10000 149 15 true true = false ∧
    inscripcionMovimientoValidaArt322 10000 150 14 true true = false ∧
    inscripcionMovimientoValidaArt322 10000 150 15 true true = true ∧
    inscripcionMovimientoValidaArt322 10000 151 16 true true = true ∧
    inscripcionMovimientoValidaArt322 10000 10000 999 true true = false ∧
    inscripcionMovimientoValidaArt322 10000 10000 1000 true true = true ∧
    regimenOrganicoValidoArt323 true 0 = true ∧
    regimenOrganicoValidoArt323 true 1 = true ∧
    regimenOrganicoValidoArt323 true 2 = false ∧
    movimientoEquiparadoPartidoArt324 499 10000 500 10000 2 false = false ∧
    movimientoEquiparadoPartidoArt324 500 10000 500 10000 1 false = false ∧
    movimientoEquiparadoPartidoArt324 500 10000 500 10000 2 false = true ∧
    movimientoEquiparadoPartidoArt324 501 10000 501 10000 3 false = true ∧
    alianzaValidaArt325 1 ⟨15⟩ true true = false ∧
    alianzaValidaArt325 2 ⟨14⟩ true true = false ∧
    alianzaValidaArt325 2 ⟨15⟩ true true = true ∧
    alianzaValidaArt325 3 ⟨16⟩ true true = true ∧
    fusionOrganizacionesValidaArt326 .creaNuevaOrganizacion 1 true true false = false ∧
    fusionOrganizacionesValidaArt326 .creaNuevaOrganizacion 2 true true false = true ∧
    fusionOrganizacionesValidaArt326 .absorbeOrganizacionVigente 3 true false true = true := by
  decide

example :
    umbralNacionalCumplidoArt327 499 10000 2 7 100 9 100 = false ∧
    umbralNacionalCumplidoArt327 500 10000 2 7 100 9 100 = true ∧
    umbralNacionalCumplidoArt327 501 10000 2 7 100 9 100 = true ∧
    umbralNacionalCumplidoArt327 0 10000 3 0 100 0 100 = true ∧
    umbralNacionalCumplidoArt327 0 10000 0 8 100 0 100 = true ∧
    umbralNacionalCumplidoArt327 0 10000 0 799 10000 0 10000 = false ∧
    umbralNacionalCumplidoArt327 0 10000 0 800 10000 0 10000 = true ∧
    umbralNacionalCumplidoArt327 0 10000 0 0 100 10 100 = true ∧
    umbralNacionalCumplidoArt327 0 10000 0 0 10000 999 10000 = false ∧
    umbralNacionalCumplidoArt327 0 10000 0 0 10000 1000 10000 = true ∧
    cancelacionEnVentanaArt327 ⟨119⟩ = false ∧
    cancelacionEnVentanaArt327 ⟨120⟩ = true ∧
    cancelacionEnVentanaArt327 ⟨121⟩ = true ∧
    liquidacionYDestinoArt327 .acuerdoFusion = (false, .nuevaOrganizacionFusion) ∧
    liquidacionYDestinoArt327 .incumplimientoUmbralNacional = (true, .fondoPartidarioPermanente) ∧
    alianzaVigentePostProcesoArt327 ⟨179⟩ true = true ∧
    alianzaVigentePostProcesoArt327 ⟨180⟩ true = true ∧
    alianzaVigentePostProcesoArt327 ⟨181⟩ true = false ∧
    mantieneAfiliadosSupervivenciaArt327 4999 10000 = false ∧
    mantieneAfiliadosSupervivenciaArt327 5000 10000 = true ∧
    mantieneAfiliadosSupervivenciaArt327 5001 10000 = true ∧
    cneDesignaLiquidadorArt327_1 .finAlianzaSinProrroga = false ∧
    cneDesignaLiquidadorArt327_1 .sancionLegal = true ∧
    inscripcionEnPlazosArt328 ⟨9⟩ ⟨91⟩ true ⟨0⟩ = true ∧
    inscripcionEnPlazosArt328 ⟨10⟩ ⟨90⟩ true ⟨1⟩ = true ∧
    inscripcionEnPlazosArt328 ⟨11⟩ ⟨90⟩ true ⟨1⟩ = false ∧
    inscripcionEnPlazosArt328 ⟨10⟩ ⟨89⟩ true ⟨1⟩ = false ∧
    inscripcionEnPlazosArt328 ⟨10⟩ ⟨90⟩ true ⟨2⟩ = false ∧
    procedeRecursoSubjetivoInscripcionArt329 true = true ∧
    procedeRecursoSubjetivoInscripcionArt329 false = false ∧
    actividadPoliticaPermitidaArt330 999 10000 true false false false false = false ∧
    actividadPoliticaPermitidaArt330 1000 10000 true false false false false = true ∧
    actividadPoliticaPermitidaArt330 1001 10000 true false false false false = true ∧
    cumpleObligacionDirectivaJovenesArt331 2499 10000 true = false ∧
    cumpleObligacionDirectivaJovenesArt331 2500 10000 true = true ∧
    cumpleObligacionDirectivaJovenesArt331 2501 10000 true = true ∧
    estructuraPartidoValidaArt332 4999 10000 2 true = false ∧
    estructuraPartidoValidaArt332 5000 10000 1 true = false ∧
    estructuraPartidoValidaArt332 5000 10000 2 true = true ∧
    estructuraPartidoValidaArt332 5001 10000 3 true = true ∧
    estructuraMovimientoValidaArt333 true true true true true = true ∧
    estructuraMovimientoValidaArt333 true true true true false = false ∧
    puedeAfiliarseOAdherirArt334 true true true = true ∧
    puedeAfiliarseOAdherirArt334 false true true = false ∧
    registroAfiliadoValidoArt335 true true = true ∧
    registroAfiliadoValidoArt335 true false = false := by
  decide

example :
    puedePostularPorOtraOrgArt336 ⟨89⟩ false 1 = false ∧
    puedePostularPorOtraOrgArt336 ⟨90⟩ false 1 = true ∧
    puedePostularPorOtraOrgArt336 ⟨91⟩ false 1 = true ∧
    puedePostularPorOtraOrgArt336 ⟨90⟩ false 0 = true ∧
    puedePostularPorOtraOrgArt336 ⟨90⟩ false 2 = false ∧
    derechosAfiliadoReconocidosArt337 true true true true = true ∧
    derechosAfiliadoReconocidosArt337 true true true false = false ∧
    consultaInternaValidaYAprobadaArt338 999 10000 1 5000 10000 51 100 = false ∧
    consultaInternaValidaYAprobadaArt338 1000 10000 0 5000 10000 51 100 = true ∧
    consultaInternaValidaYAprobadaArt338 1000 10000 1 5000 10000 51 100 = true ∧
    consultaInternaValidaYAprobadaArt338 1000 10000 2 5000 10000 51 100 = false ∧
    consultaInternaValidaYAprobadaArt338 1000 10000 1 4999 10000 51 100 = false ∧
    consultaInternaValidaYAprobadaArt338 1000 10000 1 5001 10000 51 100 = true ∧
    cumpleDeberesAfiliadoArt339 true true true true true = true ∧
    cumpleDeberesAfiliadoArt339 true true false true true = false ∧
    puedeMantenerAfiliacionEnCargoArt340 .juezFuncionJudicial false = false ∧
    puedeMantenerAfiliacionEnCargoArt340 .ciudadanoSinCargoIncompatible false = true ∧
    afiliacionUnicaValidaArt341 true false = false ∧
    afiliacionUnicaValidaArt341 true true = true ∧
    causaPerdidaAfiliacionValidaArt342 .expulsion = true ∧
    directivaDemocraticaYParitariaArt343 true true = true ∧
    directivaDemocraticaYParitariaArt343 false true = false ∧
    organoElectoralInternoValidoArt344 2 true = false ∧
    organoElectoralInternoValidoArt344 3 true = true ∧
    organoElectoralInternoValidoArt344 4 true = true ∧
    democraciaInternaEnPlazoArt345 ⟨44⟩ 10 100 true = false ∧
    democraciaInternaEnPlazoArt345 ⟨45⟩ 10 100 true = true ∧
    democraciaInternaEnPlazoArt345 ⟨60⟩ 10 100 true = true ∧
    democraciaInternaEnPlazoArt345 ⟨61⟩ 10 100 true = false ∧
    democraciaInternaEnPlazoArt345 ⟨50⟩ 999 10000 true = false ∧
    democraciaInternaEnPlazoArt345 ⟨50⟩ 1000 10000 true = true ∧
    democraciaInternaEnPlazoArt345 ⟨50⟩ 1001 10000 true = true ∧
    postulacionInvitadosValidaArt346 10 100 1000 true = true ∧
    postulacionInvitadosValidaArt346 11 100 1000 true = false ∧
    precandidaturaInternaValidaArt347 true true false = true ∧
    precandidaturaInternaValidaArt347 true true true = false ∧
    sufragioPrimariasAbiertasHabilitadoArt348 ⟨15⟩ true ⟨5⟩ true true = false ∧
    sufragioPrimariasAbiertasHabilitadoArt348 ⟨16⟩ true ⟨5⟩ true true = false ∧
    sufragioPrimariasAbiertasHabilitadoArt348 ⟨17⟩ true ⟨4⟩ true true = false ∧
    sufragioPrimariasAbiertasHabilitadoArt348 ⟨17⟩ true ⟨5⟩ true true = true ∧
    sufragioPrimariasAbiertasHabilitadoArt348 ⟨18⟩ true ⟨6⟩ true true = true ∧
    eleccionInternaModalidadValidaArt348 .eleccionesRepresentativas 49 10000 ⟨45⟩ ⟨30⟩ = false ∧
    eleccionInternaModalidadValidaArt348 .eleccionesRepresentativas 50 10000 ⟨45⟩ ⟨30⟩ = true ∧
    eleccionInternaModalidadValidaArt348 .eleccionesRepresentativas 51 10000 ⟨44⟩ ⟨30⟩ = false ∧
    eleccionInternaModalidadValidaArt348 .eleccionesRepresentativas 51 10000 ⟨45⟩ ⟨29⟩ = false ∧
    eleccionInternaModalidadValidaArt348 .eleccionesRepresentativas 51 10000 ⟨46⟩ ⟨31⟩ = true ∧
    renovacionAutoridadesValidaArt349 ⟨3⟩ 0 = true ∧
    renovacionAutoridadesValidaArt349 ⟨4⟩ 1 = true ∧
    renovacionAutoridadesValidaArt349 ⟨5⟩ 1 = false ∧
    renovacionAutoridadesValidaArt349 ⟨4⟩ 2 = false ∧
    delegadosRepresentativosValidosArt351 true = true ∧
    delegadosRepresentativosValidosArt351 false = false ∧
    gastoCampanaInternaSinExcedenteArt352 1499 10000 = (true, 0) ∧
    gastoCampanaInternaSinExcedenteArt352 1500 10000 = (true, 0) ∧
    gastoCampanaInternaSinExcedenteArt352 1501 10000 = (false, 1) := by
  decide

example :
    aporteDineroValidoArt353 true true true = true ∧
    aporteDineroValidoArt353 true false true = false ∧
    bienOrgRegistradoArt354 true true = true ∧
    bienOrgRegistradoArt354 false true = false ∧
    calcularMontoFondoYRepartoArt355 100000000 = (30000, ⟨15000, 10500, 4500⟩) ∧
    bonoAlianzaFondoArt355 10000 true = 12000 ∧
    bonoAlianzaFondoArt355 10000 false = 10000 ∧
    usoFondoPartidarioValidoArt355 10000 4999 3000 false = (false, ⟨0⟩) ∧
    usoFondoPartidarioValidoArt355 10000 5000 3000 false = (true, ⟨0⟩) ∧
    usoFondoPartidarioValidoArt355 10000 5001 3001 false = (false, ⟨0⟩) ∧
    usoFondoPartidarioValidoArt355 10000 5000 2999 false = (true, ⟨0⟩) ∧
    usoFondoPartidarioValidoArt355 10000 5000 3000 true = (false, ⟨2⟩) ∧
    habilitadoEntregaFondoArt356 true true = true ∧
    habilitadoEntregaFondoArt356 true false = false ∧
    movimientoMantieneFondoArt357 ⟨0⟩ true = true ∧
    movimientoMantieneFondoArt357 ⟨1⟩ true = true ∧
    movimientoMantieneFondoArt357 ⟨2⟩ true = false ∧
    publicidadElectoralPermitidaArt358 true false = true ∧
    publicidadElectoralPermitidaArt358 true true = false ∧
    contribucionPrivadaValidaArt359 199 1 10000 false true = true ∧
    contribucionPrivadaValidaArt359 200 1 10000 false true = true ∧
    contribucionPrivadaValidaArt359 201 1 10000 false true = false ∧
    contribucionPrivadaValidaArt359 999 10 10000 false true = true ∧
    contribucionPrivadaValidaArt359 1000 10 10000 false true = true ∧
    contribucionPrivadaValidaArt359 1001 10 10000 false true = false ∧
    fuenteFinanciamientoPermitidaArt360 .aportePermitidoPersonaNaturalOJuridica false = true ∧
    fuenteFinanciamientoPermitidaArt360 .empresaEstatal false = false ∧
    gastoOrganizacionAutorizadoArt361 true true = true ∧
    gastoOrganizacionAutorizadoArt361 false true = false ∧
    gestionContableValidaArt362 true true ⟨6⟩ true = false ∧
    gestionContableValidaArt362 true true ⟨7⟩ true = true ∧
    gestionContableValidaArt362 true true ⟨8⟩ true = true ∧
    equipoCampanaCompletoArt363 true true true true = true ∧
    equipoCampanaCompletoArt363 true true true false = false ∧
    controlAuditoriaValidoArt363_1 ⟨2⟩ ⟨6⟩ true true = false ∧
    controlAuditoriaValidoArt363_1 ⟨3⟩ ⟨7⟩ true true = true ∧
    controlAuditoriaValidoArt363_1 ⟨4⟩ ⟨7⟩ true true = false ∧
    controlAuditoriaValidoArt363_1 ⟨3⟩ ⟨8⟩ true true = true ∧
    beneficioTributarioOrgArt364 10000 1 true false = (true, 0) ∧
    beneficioTributarioOrgArt364 10000 2 true false = (true, 5000) ∧
    beneficioTributarioOrgArt364 10000 3 true true = (false, 5000) ∧
    controlInternoValidoArt365 true = true ∧
    controlInternoValidoArt365 false = false ∧
    controlFinancieroCompetenciaCNEArt366 true = true ∧
    controlFinancieroCompetenciaCNEArt366 false = false ∧
    informeElectoralEnPlazoArt367 ⟨89⟩ true = true ∧
    informeElectoralEnPlazoArt367 ⟨90⟩ true = true ∧
    informeElectoralEnPlazoArt367 ⟨91⟩ true = false ∧
    informeAnualEnPlazoArt368 ⟨89⟩ true = true ∧
    informeAnualEnPlazoArt368 ⟨90⟩ true = true ∧
    informeAnualEnPlazoArt368 ⟨91⟩ true = false ∧
    fiscalizacionPrimariasValidaArt369 true true = true ∧
    fiscalizacionPrimariasValidaArt369 true false = false := by
  decide

example :
    accesoTCEAsuntoInternoValidoArt371 true = true ∧
    accesoTCEAsuntoInternoValidoArt371 false = false ∧
    intervencionAsuntoInternoPermitidaArt372 true = true ∧
    intervencionAsuntoInternoPermitidaArt372 false = false ∧
    defensoriaInternaValidaArt373 true true = true ∧
    defensoriaInternaValidaArt373 true false = false ∧
    sancionTCEOrgValidaArt374 ⟨9⟩ ⟨24⟩ ⟨12⟩ ⟨2⟩ true = false ∧
    sancionTCEOrgValidaArt374 ⟨10⟩ ⟨24⟩ ⟨12⟩ ⟨2⟩ true = true ∧
    sancionTCEOrgValidaArt374 ⟨11⟩ ⟨23⟩ ⟨12⟩ ⟨1⟩ true = true ∧
    sancionTCEOrgValidaArt374 ⟨99⟩ ⟨24⟩ ⟨12⟩ ⟨2⟩ true = true ∧
    sancionTCEOrgValidaArt374 ⟨100⟩ ⟨24⟩ ⟨12⟩ ⟨2⟩ true = true ∧
    sancionTCEOrgValidaArt374 ⟨101⟩ ⟨24⟩ ⟨12⟩ ⟨2⟩ true = false ∧
    sancionTCEOrgValidaArt374 ⟨50⟩ ⟨25⟩ ⟨12⟩ ⟨2⟩ true = false ∧
    sancionTCEOrgValidaArt374 ⟨50⟩ ⟨24⟩ ⟨12⟩ ⟨3⟩ true = false ∧
    causalCierreCentroCapacitacionArt374 ⟨11⟩ false = false ∧
    causalCierreCentroCapacitacionArt374 ⟨12⟩ false = true ∧
    causalCierreCentroCapacitacionArt374 ⟨13⟩ false = true ∧
    efectoOmisionInformeArt375 ⟨1⟩ ⟨13⟩ false = (false, false) ∧
    efectoOmisionInformeArt375 ⟨2⟩ ⟨11⟩ false = (true, false) ∧
    efectoOmisionInformeArt375 ⟨2⟩ ⟨12⟩ false = (true, false) ∧
    efectoOmisionInformeArt375 ⟨2⟩ ⟨13⟩ false = (true, true) ∧
    efectoOmisionInformeArt375 ⟨3⟩ ⟨12⟩ false = (true, false) ∧
    multaFinanciamientoArt376 100 100 199 = (200, false) ∧
    multaFinanciamientoArt376 100 100 200 = (200, true) ∧
    multaFinanciamientoArt376 100 100 201 = (200, true) ∧
    multaFinanciamientoArt376 100 100 499 = (200, true) ∧
    multaFinanciamientoArt376 100 100 500 = (200, true) ∧
    multaFinanciamientoArt376 100 100 501 = (200, false) ∧
    suspensionCuentaDistintaValidaArt377 ⟨1⟩ = true ∧
    suspensionCuentaDistintaValidaArt377 ⟨2⟩ = true ∧
    suspensionCuentaDistintaValidaArt377 ⟨3⟩ = false ∧
    inhabilitacionDirectivoValidaArt378 true ⟨4⟩ = true ∧
    inhabilitacionDirectivoValidaArt378 true ⟨5⟩ = true ∧
    inhabilitacionDirectivoValidaArt378 true ⟨6⟩ = false ∧
    devolucionFraudeArt378_1 10000 true = 10000 ∧
    devolucionFraudeArt378_1 10000 false = 0 ∧
    sancionAfiliadoValidaArt379 true true true = true ∧
    sancionAfiliadoValidaArt379 true false true = false ∧
    impugnacionEstatutoValidaArt380 true ⟨14⟩ = true ∧
    impugnacionEstatutoValidaArt380 true ⟨15⟩ = true ∧
    impugnacionEstatutoValidaArt380 true ⟨16⟩ = false ∧
    tramiteContenciosoInternoEnPlazoArt381 ⟨23⟩ ⟨24⟩ ⟨24⟩ ⟨24⟩ ⟨47⟩ true = true ∧
    tramiteContenciosoInternoEnPlazoArt381 ⟨24⟩ ⟨24⟩ ⟨24⟩ ⟨24⟩ ⟨48⟩ true = true ∧
    tramiteContenciosoInternoEnPlazoArt381 ⟨25⟩ ⟨24⟩ ⟨24⟩ ⟨24⟩ ⟨48⟩ true = false ∧
    tramiteContenciosoInternoEnPlazoArt381 ⟨24⟩ ⟨24⟩ ⟨24⟩ ⟨24⟩ ⟨49⟩ true = false ∧
    procedimientoContenciosoOralValidoArt382 true true true = true ∧
    procedimientoContenciosoOralValidoArt382 false true true = false := by
  decide

example :
    aplicaSupletoriedadYPrincipiosArt384 true true true = true ∧
    aplicaSupletoriedadYPrincipiosArt384 true false true = false ∧
    consejoConsultivoConvocadoArt384_1 0 = false ∧
    consejoConsultivoConvocadoArt384_1 1 = true ∧
    consejoConsultivoConvocadoArt384_1 2 = true ∧
    declaratoriaOposicionValidaArt385 true true = true ∧
    declaratoriaOposicionValidaArt385 true false = false := by
  decide

example :
    medidaContraOpositorLicitaArt387 false false = true ∧
    medidaContraOpositorLicitaArt387 true false = false ∧
    fueroOposicionEsCorteProvincialArt388 true false = true ∧
    fueroOposicionEsCorteProvincialArt388 true true = false ∧
    conductaOposicionLicitaArt389 false false = true ∧
    conductaOposicionLicitaArt389 false true = false ∧
    controlPoliticoOposicionPermitidoArt390 true = true ∧
    controlPoliticoOposicionPermitidoArt390 false = false ∧
    rondaDialogoValidaArt391 false true true = true ∧
    rondaDialogoValidaArt391 false false true = false ∧
    exposicionRondaDialogoCompletaArt392 true = true ∧
    exposicionRondaDialogoCompletaArt392 false = false ∧
    convocatoriaRondaDialogoValidaArt393 true = true ∧
    convocatoriaRondaDialogoValidaArt393 false = false ∧
    informeFirmasEnPlazoDG1 ⟨14⟩ = true ∧
    informeFirmasEnPlazoDG1 ⟨15⟩ = true ∧
    informeFirmasEnPlazoDG1 ⟨16⟩ = false ∧
    impugnacionEscrutinioEnPlazoDG3 true true ⟨47⟩ ⟨2⟩ ⟨6⟩ = true ∧
    impugnacionEscrutinioEnPlazoDG3 true true ⟨48⟩ ⟨3⟩ ⟨7⟩ = true ∧
    impugnacionEscrutinioEnPlazoDG3 true true ⟨49⟩ ⟨3⟩ ⟨7⟩ = false ∧
    impugnacionEscrutinioEnPlazoDG3 true true ⟨48⟩ ⟨4⟩ ⟨7⟩ = false ∧
    impugnacionEscrutinioEnPlazoDG3 true true ⟨48⟩ ⟨3⟩ ⟨8⟩ = false ∧
    contratacionElectoralValidaDG5 true true = true ∧
    contratacionElectoralValidaDG5 false true = false ∧
    aplicaRegimenCampanaDemocraciaDirectaDG6 true = true ∧
    aplicaRegimenCampanaDemocraciaDirectaDG6 false = false ∧
    reformaElectoralAplicableEnEleccionDG8 ⟨0⟩ = false ∧
    reformaElectoralAplicableEnEleccionDG8 ⟨1⟩ = false ∧
    reformaElectoralAplicableEnEleccionDG8 ⟨2⟩ = true ∧
    pasaARegistroElectoralPasivoDG9 3 false false = false ∧
    pasaARegistroElectoralPasivoDG9 4 false false = true ∧
    pasaARegistroElectoralPasivoDG9 5 false false = true ∧
    esJovenElectoralDG10 ⟨17⟩ = false ∧
    esJovenElectoralDG10 ⟨18⟩ = true ∧
    esJovenElectoralDG10 ⟨19⟩ = true ∧
    esJovenElectoralDG10 ⟨28⟩ = true ∧
    esJovenElectoralDG10 ⟨29⟩ = true ∧
    esJovenElectoralDG10 ⟨30⟩ = false ∧
    aporteRequiereOrigenLicitoDG11 ⟨9999⟩ false = false ∧
    aporteRequiereOrigenLicitoDG11 ⟨10000⟩ false = false ∧
    aporteRequiereOrigenLicitoDG11 ⟨10001⟩ false = true ∧
    cumpleControlAntilavadoDG12 true true = true ∧
    cumpleControlAntilavadoDG12 true false = false ∧
    aplicaLeyVigenteAlHechoDG13 true = true ∧
    aplicaLeyVigenteAlHechoDG13 false = false ∧
    institucionFinancieraCumpleHerramientaDG14 true = true ∧
    institucionFinancieraCumpleHerramientaDG14 false = false := by
  decide

example :
    sistemaInterconexionEnPlazoDT1_2 ⟨119⟩ = true ∧
    sistemaInterconexionEnPlazoDT1_2 ⟨120⟩ = true ∧
    sistemaInterconexionEnPlazoDT1_2 ⟨121⟩ = false ∧
    etapaInterconexionEnPlazoDT2_2 .planOperativoAsamblea ⟨17⟩ ⟨0⟩ = true ∧
    etapaInterconexionEnPlazoDT2_2 .planOperativoAsamblea ⟨18⟩ ⟨0⟩ = true ∧
    etapaInterconexionEnPlazoDT2_2 .planOperativoAsamblea ⟨19⟩ ⟨0⟩ = false ∧
    etapaInterconexionEnPlazoDT2_2 .ejecucionPlan ⟨0⟩ ⟨2⟩ = true ∧
    etapaInterconexionEnPlazoDT2_2 .ejecucionPlan ⟨0⟩ ⟨3⟩ = true ∧
    etapaInterconexionEnPlazoDT2_2 .ejecucionPlan ⟨0⟩ ⟨4⟩ = false ∧
    etapaInterconexionEnPlazoDT2_2 .operatividadPlena ⟨0⟩ ⟨4⟩ = true ∧
    etapaInterconexionEnPlazoDT2_2 .operatividadPlena ⟨0⟩ ⟨5⟩ = true ∧
    etapaInterconexionEnPlazoDT2_2 .operatividadPlena ⟨0⟩ ⟨6⟩ = false ∧
    cumpleEncabezamientoProgresivoDT3_2 .generalesInmediatasNacionales 1499 10000 = false ∧
    cumpleEncabezamientoProgresivoDT3_2 .generalesInmediatasNacionales 1500 10000 = true ∧
    cumpleEncabezamientoProgresivoDT3_2 .generalesInmediatasNacionales 1501 10000 = true ∧
    cumpleEncabezamientoProgresivoDT3_2 .seccionalesInmediatas 2999 10000 = false ∧
    cumpleEncabezamientoProgresivoDT3_2 .seccionalesInmediatas 3000 10000 = true ∧
    cumpleEncabezamientoProgresivoDT3_2 .seccionalesInmediatas 3001 10000 = true ∧
    cumpleEncabezamientoProgresivoDT3_2 .eleccionesSubsiguientes 4999 10000 = false ∧
    cumpleEncabezamientoProgresivoDT3_2 .eleccionesSubsiguientes 5000 10000 = true ∧
    cumpleEncabezamientoProgresivoDT3_2 .eleccionesSubsiguientes 5001 10000 = true ∧
    estructuraJovenesEnPlazoDT4_2 ⟨0⟩ true = true ∧
    estructuraJovenesEnPlazoDT4_2 ⟨1⟩ true = true ∧
    estructuraJovenesEnPlazoDT4_2 ⟨2⟩ true = false ∧
    auditoriaRegistroEnPlazoDT5_2 ⟨119⟩ = true ∧
    auditoriaRegistroEnPlazoDT5_2 ⟨120⟩ = true ∧
    auditoriaRegistroEnPlazoDT5_2 ⟨121⟩ = false ∧
    auditoriaConteoEnPlazoDT6_2 ⟨179⟩ true = true ∧
    auditoriaConteoEnPlazoDT6_2 ⟨180⟩ true = true ∧
    auditoriaConteoEnPlazoDT6_2 ⟨181⟩ true = false ∧
    auditoriaFirmasEnPlazoDT7_2 ⟨119⟩ = true ∧
    auditoriaFirmasEnPlazoDT7_2 ⟨120⟩ = true ∧
    auditoriaFirmasEnPlazoDT7_2 ⟨121⟩ = false ∧
    unidadContraloriaEnPlazoDT8 ⟨119⟩ = true ∧
    unidadContraloriaEnPlazoDT8 ⟨120⟩ = true ∧
    unidadContraloriaEnPlazoDT8 ⟨121⟩ = false ∧
    pilotoVotoExteriorValidoDT9 true true = true ∧
    pilotoVotoExteriorValidoDT9 true false = false ∧
    unidadAntilavadoEnPlazoDT10 ⟨179⟩ = true ∧
    unidadAntilavadoEnPlazoDT10 ⟨180⟩ = true ∧
    unidadAntilavadoEnPlazoDT10 ⟨181⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelA.CodigoDemocracia.Bloque04
