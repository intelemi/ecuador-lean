import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque04

Formalización granular integral de las 105 unidades del Bloque04 de la
**Ley de Compañías** (`ley-de-companias`, `art-271-1` a `art-317-innum-51`):
- Administración, Directorio en emisores (15 % doble votación minoritarios, 5 % reporte),
  acciones sociales, derivadas e individuales de responsabilidad (1 mes, 5 años prescripción),
  costas y multa temeraria (5 % patrimonio / 12 SBU, 15 días reembolso), pólizas y exoneración
  estatutaria (Arts. 271.1–273)
- Comisarios: inhabilidades (4to consanguinidad, 2do afinidad), prohibiciones, denuncia (20 % capital),
  multa hasta 12 SMVG (Arts. 274–288)
- Balances, contabilidad, plazos de entrega (3 meses, 15 días comisarios, 5/21 días accionistas),
  dividendos (90 días, prescripción 5 años), peritaje (1 mes caducidad) y rectificaciones (30 días)
  (Arts. 289–300-innum-1)
- Compañía en comandita por acciones (10 % aporte comanditados, veto mitad más uno, 25 % supletorio,
  2 años extranjera) y compañía de economía mixta (presidencia pública > 50 %) (Arts. 301–317)
- Sociedad por acciones simplificada (SAS): disposiciones generales, constitución (10 días subsanación),
  capital y acciones (24 meses, USD 1 nominal, 30 días preferencia) y organización orgánica
  (5 días convocatoria/inspección, 10–30 días 2da conv., 30 días actas/nombramiento/reemplazo/renuncia,
  15 días renuncia sin acta, 3 SBU multa, autocontratación 51 %, comisión de vigilancia 3 miembros)
  (Arts. 317-innum-1 a 317-innum-51).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque04

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-companias"
def codigoPadre : String := "LeyCompanias"
def bloqueId : String := "Bloque04"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-271-1", "art-271-2", "art-271-3", "art-272", "art-272-1", "art-272-2", "art-272-3"
  , "art-272-4", "art-272-5", "art-272-6", "art-272-7", "art-272-8", "art-272-9", "art-272-10"
  , "art-272-11", "art-272-12", "art-272-13", "art-272-14", "art-273", "art-274", "art-275"
  , "art-280", "art-284", "art-285", "art-288", "art-289", "art-290", "art-291", "art-292"
  , "art-293", "art-294", "art-295", "art-296", "art-298", "art-299", "art-300", "art-300-innum-1"
  , "art-301", "art-302", "art-303", "art-304", "art-305", "art-306", "art-307", "art-308"
  , "art-309", "art-310", "art-311", "art-312", "art-313", "art-314", "art-315", "art-316"
  , "art-317", "art-317-innum-1", "art-317-innum-2", "art-317-innum-3", "art-317-innum-4"
  , "art-317-innum-5", "art-317-innum-6", "art-317-innum-7", "art-317-innum-8", "art-317-innum-9"
  , "art-317-innum-10", "art-317-innum-11", "art-317-innum-12", "art-317-innum-13", "art-317-innum-14"
  , "art-317-innum-15", "art-317-innum-16", "art-317-innum-17", "art-317-innum-18", "art-317-innum-19"
  , "art-317-innum-20", "art-317-innum-21", "art-317-innum-22", "art-317-innum-23", "art-317-innum-24"
  , "art-317-innum-25", "art-317-innum-26", "art-317-innum-27", "art-317-innum-28", "art-317-innum-29"
  , "art-317-innum-30", "art-317-innum-31", "art-317-innum-32", "art-317-innum-33", "art-317-innum-34"
  , "art-317-innum-35", "art-317-innum-36", "art-317-innum-37", "art-317-innum-38", "art-317-innum-39"
  , "art-317-innum-40", "art-317-innum-41", "art-317-innum-42", "art-317-innum-43", "art-317-innum-44"
  , "art-317-innum-45", "art-317-innum-46", "art-317-innum-47", "art-317-innum-48", "art-317-innum-49"
  , "art-317-innum-50", "art-317-innum-51"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive CausalExclusionComanditaArt305 where
  | abusoFirmaOCapitalO_FraudeOAusenciaInjustificada
  | injerenciaNoAutorizadaEnAdministracion
  | quiebraSocio
  | moraEnPagoCuotaSocial
  | incumplimientoGraveObligacionesSociales
  deriving DecidableEq, Repr, BEq

inductive ModalidadAportePublicoMixtaArt310 where
  | dinero
  | equiposOInstrumentosAgricolasOIndustriales
  | bienesMueblesOInmuebles
  | efectosPublicosYNegociables
  | concesionServicioPublicoTiempoDeterminado
  deriving DecidableEq, Repr, BEq

structure RequisitosConstitucionSASArt317Innum8 where
  lugarYFecha : Bool
  identificacionYCorreoAccionistas : Bool
  denominacionConSAS : Bool
  domicilioCantonal : Bool
  capitalYAcciones : Bool
  formaSuscripcionYPago : Bool
  administracionYRepLegal : Bool
  reglasJuntaYReparto : Bool
  declaracionVeracidadYLicitudFondos : Bool
  certificadoSiExtranjera : Bool
  deriving DecidableEq, Repr, BEq

inductive ClaseAccionSASArt317Innum21 where
  | ordinaria
  | preferida
  | privilegiada
  | dividendoFijoAnual
  deriving DecidableEq, Repr, BEq

inductive ExcepcionAutocontratacionSASArt317Innum50 where
  | ningunaExcepcion
  | nuevaSociedadConSAS
  | mutuoSinInteresesODeposito
  | suscripcionAumentoCapital
  | readquisicionLegalAcciones
  | comodatoOGratuitoEnBeneficioSAS
  | serviciosMercadoSinBeneficioEspecial
  | bienesOServiciosMercadoSinBeneficioEspecial
  | aprobacionUnanimeOAutorizadaEstatuto
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 271.1 – 300-innum-1)
-- ============================================================================

/-- Art. 271.1: El representante legal de la compañía no puede ser Presidente o representante del Directorio. -/
def presidenteDirectorioValidoArt271_1 (existeDirectorio esRepresentanteLegalCompania : Bool) : Bool :=
  !existeDirectorio || !esRepresentanteLegalCompania

/-- Art. 271.2: Segunda convocatoria para directores independientes en emisores exige doble votación:
    resolución de junta general y aprobación ≥ `15 %` (`1500` bps) de minoritarios presentes o representados;
    la junta general no sustituye al directorio salvo excepción estatutaria expresa. -/
def umbralMinoriaSegundaConvDirectorIndepBpsArt271_2 : PuntosBase := ⟨1500⟩

def designacionDirectorIndepSegundaConvArt271_2
    (aprobacionJuntaGeneral : Bool) (minoritariosPresentes minoritariosAFavor : Nat) : Bool :=
  aprobacionJuntaGeneral &&
  minoritariosPresentes > 0 &&
  decide (minoritariosAFavor * 10000 ≥ minoritariosPresentes * umbralMinoriaSegundaConvDirectorIndepBpsArt271_2.valor)

def juntaPuedeSustituirDirectorioArt271_2 (excepcionEstatutariaExpresa : Bool) : Bool :=
  excepcionEstatutariaExpresa

/-- Art. 271.3: Informe anual del directorio en emisores detalla participaciones ≥ `5 %` (`500` bps) en otras compañías. -/
def umbralParticipacionOtrasCompaniasBpsArt271_3 : PuntosBase := ⟨500⟩

def debeReportarParticipacionDirectorArt271_3
    (cotizaEnBolsa tieneDirectorio : Bool) (participacionOtraCiaBps : PuntosBase) : Bool :=
  cotizaEnBolsa && tieneDirectorio &&
  decide (participacionOtraCiaBps.valor ≥ umbralParticipacionOtrasCompaniasBpsArt271_3.valor)

def informeAnualDirectorioCompletoArt271_3
    (cotizaEnBolsa infoEmpleo otrosDirectorios reporteParticipacion remuneraciones conflictosIntereses : Bool) : Bool :=
  !cotizaEnBolsa ||
  (infoEmpleo && otrosDirectorios && reporteParticipacion && remuneraciones && conflictosIntereses)

/-- Art. 272: Acción social de responsabilidad: plazo subsidiario de `1` mes para cualquier accionista tras acuerdo;
    acción directa sin junta por deber de lealtad; transacción/mediación sin oposición de accionistas. -/
def plazoPresentacionAccionSocialMesesArt272 : Meses := ⟨1⟩

def accionSocialResponsabilidadProcedeArt272
    (acuerdoJunta infraccionLealtad : Bool) (mesesTranscurridosSinDemanda : Meses) (esAccionista : Bool) : Bool :=
  (acuerdoJunta && (!esAccionista || decide (mesesTranscurridosSinDemanda.valor ≥ plazoPresentacionAccionSocialMesesArt272.valor))) ||
  (infraccionLealtad && esAccionista)

def transaccionOMediacionValidaArt272 (oposicionAlgunAccionista : Bool) : Bool :=
  !oposicionAlgunAccionista

/-- Art. 272.1: Acción derivada contra accionista por conflicto de interés si administrador no entabla en `1` mes. -/
def plazoAdministradorAccionDerivadaMesesArt272_1 : Meses := ⟨1⟩

def accionDerivadaContraAccionistaProcedeArt272_1
    (esAccionistaSolicitante solicitoAAdministrador : Bool) (mesesSinDemandaAdmin : Meses) : Bool :=
  esAccionistaSolicitante && solicitoAAdministrador &&
  decide (mesesSinDemandaAdmin.valor ≥ plazoAdministradorAccionDerivadaMesesArt272_1.valor)

/-- Art. 272.2: Competencia del Juez de lo Civil del domicilio del demandado en procedimiento sumario y
    prescripción de `5` años. -/
def plazoPrescripcionAccionResponsabilidadAniosArt272_2 : Anios := ⟨5⟩

def accionResponsabilidadSocietariaEnPlazoArt272_2
    (juezCivilDomicilioProcedimientoSumario : Bool) (aniosDesdeEjercicio : Anios) : Bool :=
  juezCivilDomicilioProcedimientoSumario &&
  decide (aniosDesdeEjercicio.valor ≤ plazoPrescripcionAccionResponsabilidadAniosArt272_2.valor)

/-- Art. 272.3: Legitimación activa en acción derivada y carga dinámica de la prueba. -/
def legitimadoAccionDerivadaArt272_3 (eraAccionistaAlOcurrirHechos adquisicionPosteriorValida : Bool) : Bool :=
  eraAccionistaAlOcurrirHechos || adquisicionPosteriorValida

def desplazamientoCargaPruebaProcedeArt272_3
    (solicitudParte dificultadProbatoriaActor mejorPosicionDemandado : Bool) : Bool :=
  solicitudParte && dificultadProbatoriaActor && mejorPosicionDemandado

/-- Art. 272.4: Excepción de litispendencia si la sociedad inició acción social con pretensiones similares. -/
def procedeLitispendenciaAccionDerivadaArt272_4 (sociedadInicioAccionPrevia pretensionesSimilares : Bool) : Bool :=
  sociedadInicioAccionPrevia && pretensionesSimilares

/-- Art. 272.5: Todos los procesos societarios se tramitan en procedimiento sumario salvo disposición en contrario. -/
def procesoSocietarioEnProcedimientoSumarioArt272_5 (excepcionLegalExpresa : Bool) : Bool :=
  !excepcionLegalExpresa

/-- Art. 272.6: El ejercicio de acción social o derivada no obsta acciones de nulidad u otras legales. -/
def compatibilidadOtrasAccionesSocietariasArt272_6 (accionNulidadPorLealtadOConflicto : Bool) : Bool :=
  accionNulidadPorLealtadOConflicto

/-- Art. 272.7: Acción individual de perjuicio directo en procedimiento sumario si no se inició derivada. -/
def accionIndividualPerjuicioDirectoProcedeArt272_7
    (perjuicioDirecto iniciadaPorAccionDerivada procedimientoSumario : Bool) : Bool :=
  perjuicioDirecto && !iniciadaPorAccionDerivada && procedimientoSumario

/-- Art. 272.8: Administrador de hecho/oculto obliga a compañía frente a terceros de buena fe; acción derivada
    si administrador no acciona en `1` mes; declaratoria exclusiva por sentencia judicial o laudo arbitral. -/
def plazoAdminAccionAbusoVotoMesesArt272_8 : Meses := ⟨1⟩

def companiaObligadaPorAdminHechoArt272_8 (terceroConociaONoPodiaIgnorar : Bool) : Bool :=
  !terceroConociaONoPodiaIgnorar

def accionDerivadaAbusoVotoProcedeArt272_8
    (solicitoAdmin : Bool) (mesesSinAccionAdmin : Meses) (declaradoPorSentenciaOLaudo : Bool) : Bool :=
  solicitoAdmin &&
  decide (mesesSinAccionAdmin.valor ≥ plazoAdminAccionAbusoVotoMesesArt272_8.valor) &&
  declaradoPorSentenciaOLaudo

/-- Art. 272.9: Multa al demandante temerario hasta `5 %` (`500` bps) del patrimonio o `12` SBU si patrimonio negativo. -/
def topeMultaTemeridadPatrimonioBpsArt272_9 : PuntosBase := ⟨500⟩
def topeMultaTemeridadNegativoSBUArt272_9 : SBU := ⟨12⟩

def multaTemeridadEnTopeCentavosArt272_9
    (procesoAbusivoOTemerario patrimonioNegativo : Bool)
    (patrimonioCentavos sbuCentavos multaCentavos : CentavosUSD) : Bool :=
  if !procesoAbusivoOTemerario then multaCentavos.valor == 0
  else if patrimonioNegativo then
    decide (multaCentavos.valor ≤ topeMultaTemeridadNegativoSBUArt272_9.cantidad * sbuCentavos.valor)
  else
    decide (multaCentavos.valor * 10000 ≤ patrimonioCentavos.valor * topeMultaTemeridadPatrimonioBpsArt272_9.valor)

/-- Art. 272.10: Plazo de `15` días para reembolsar gastos de defensa; si incumple, subrogación de compañía. -/
def plazoReembolsoGastosDefensaDiasArt272_10 : Dias := ⟨15⟩

def subrogacionCompaniaPorGastosDefensaArt272_10
    (ordenJudicialReembolso : Bool) (diasTranscurridos : Dias) (pagoDemandante : Bool) : Bool :=
  ordenJudicialReembolso &&
  !pagoDemandante &&
  decide (diasTranscurridos.valor > plazoReembolsoGastosDefensaDiasArt272_10.valor)

/-- Art. 272.11: Pólizas de seguros para administradores (sin voto de relacionados) o accionistas (totalidad capital). -/
def aprobacionPolizaSeguroValidaArt272_11
    (enBeneficioAccionistas aprobacionJuntaSinRelacionados aprobacionTotalidadCapital : Bool) : Bool :=
  if enBeneficioAccionistas then aprobacionTotalidadCapital
  else aprobacionJuntaSinRelacionados

/-- Art. 272.12: Reembolso estatutario de gastos de defensa si decisión favorable en firme y sin dolo/mala fe/beneficio indebido. -/
def reembolsoGastosDefensaPermitidoArt272_12
    (estatutoAutoriza decisionFavorableEnFirme doloOMalaFeOIndebido : Bool) : Bool :=
  estatutoAutoriza && decisionFavorableEnFirme && !doloOMalaFeOIndebido

/-- Art. 272.13: Reembolso estatutario de gastos de defensa al accionista demandante vencedor en acción derivada. -/
def reembolsoAccionistaDerivadoProcedeArt272_13 (estatutoAutoriza sentenciaFavorable : Bool) : Bool :=
  estatutoAutoriza && sentenciaFavorable

/-- Art. 272.14: Exoneración estatutaria de responsabilidad en compañías no inscritas en Catastro de Valores
    ni financieras/valores/seguros, con 5 exclusiones irrenunciables y voto exclusivo de no relacionados. -/
def exoneracionResponsabilidadAdminValidaArt272_14
    (inscritaMercadoValores actividadFinancieraValoresSeguros aprobadaPorNoRelacionados
     beneficioIndebido dolo infraccionLealtad repartoIlegalUtilidades delitoCOIP : Bool) : Bool :=
  !inscritaMercadoValores &&
  !actividadFinancieraValoresSeguros &&
  aprobadaPorNoRelacionados &&
  !beneficioIndebido && !dolo && !infraccionLealtad && !repartoIlegalUtilidades && !delitoCOIP

/-- Art. 273: Agentes por compañías extranjeras sin aprobación necesaria quedan personalmente obligados. -/
def agenteExtranjeraResponsablePersonalArt273 (tieneAprobacionNecesaria : Bool) : Bool :=
  !tieneAprobacionNecesaria

/-- Art. 274: Régimen de comisarios solo aplica si el estatuto social acordó su existencia. -/
def regimenComisariosAplicaArt274 (estatutoAcordoComisarios : Bool) : Bool :=
  estatutoAcordoComisarios

/-- Art. 275: Inhabilidades para comisario, incluyendo `4`to grado consanguinidad y `2`do grado afinidad. -/
def maxGradoConsanguinidadComisarioArt275 : Nat := 4
def maxGradoAfinidadComisarioArt275 : Nat := 2

def inhabilitadoParaComisarioArt275
    (inhabilitadoComercio empleadoORetribuidoNoAccionista esConyugeAdmin : Bool)
    (gradoConsangAdmin gradoAfinAdmin : Nat)
    (dependienteAdmin domiciliadoEnPais : Bool) : Bool :=
  let consangInhabil := gradoConsangAdmin ≥ 1 && gradoConsangAdmin ≤ maxGradoConsanguinidadComisarioArt275
  let afinInhabil := gradoAfinAdmin ≥ 1 && gradoAfinAdmin ≤ maxGradoAfinidadComisarioArt275
  inhabilitadoComercio || empleadoORetribuidoNoAccionista || esConyugeAdmin ||
  consangInhabil || afinInhabil || dependienteAdmin || !domiciliadoEnPais

/-- Art. 280: Prohibiciones al comisario (administrar, delegar, representar en junta). -/
def actuacionComisarioPermitidaArt280 (enOrganoAdmin delegaCargo representaAccionistaEnJunta : Bool) : Bool :=
  !enOrganoAdmin && !delegaCargo && !representaAccionistaEnJunta

/-- Art. 284: Denuncia por negligencia de comisarios requiere al menos quinta parte (`20 %` = `2000` bps) del capital pagado. -/
def umbralDenunciaComisariosBpsArt284 : PuntosBase := ⟨2000⟩

def legitimadoDenunciarComisariosArt284 (capitalPagadoTotal capitalDenunciantes : CentavosUSD) : Bool :=
  capitalPagadoTotal.valor > 0 &&
  decide (capitalDenunciantes.valor * 10000 ≥ capitalPagadoTotal.valor * umbralDenunciaComisariosBpsArt284.valor)

/-- Art. 288: Sanción de multa por omisión o negligencia del comisario hasta `12` SMVG. -/
def topeMultaComisarioSMVGArt288 : Nat := 12

def multaOmisionComisarioValidaArt288 (omisionONegligencia : Bool) (multaSMVG : Nat) : Bool :=
  if !omisionONegligencia then multaSMVG == 0
  else decide (multaSMVG ≤ topeMultaComisarioSMVGArt288)

/-- Art. 289: Elaboración de balance general, pérdidas y ganancias y propuesta de beneficios en máximo `3` meses. -/
def plazoElaboracionBalancesMesesArt289 : Meses := ⟨3⟩

def balancesElaboradosEnPlazoArt289 (mesesDesdeCierre : Meses) (tieneBalancePyGPropuestaMemoria : Bool) : Bool :=
  tieneBalancePyGPropuestaMemoria && decide (mesesDesdeCierre.valor ≤ plazoElaboracionBalancesMesesArt289.valor)

/-- Art. 290: Contabilidad en idioma castellano y en domicilio principal salvo autorización en territorio nacional. -/
def contabilidadUbicacionEIdiomaValidosArt290
    (enCastellano enDomicilioPrincipal enTerritorioNacional autorizacionSuperintendencia : Bool) : Bool :=
  enCastellano && enTerritorioNacional && (enDomicilioPrincipal || autorizacionSuperintendencia)

/-- Art. 291: Informe especial de comisarios dentro de `15` días desde entrega de balance y anexos. -/
def plazoInformeEspecialComisariosDiasArt291 : Dias := ⟨15⟩

def informeEspecialComisariosEnPlazoArt291 (diasDesdeEntrega : Dias) : Bool :=
  decide (diasDesdeEntrega.valor ≤ plazoInformeEspecialComisariosDiasArt291.valor)

/-- Art. 292: Estados financieros a disposición al menos `5` días antes (`21` días si cotiza en bolsa);
    la falta de convenio de confidencialidad no autoriza negar el acceso. -/
def antelacionInfoJuntaGeneralDiasArt292 : Dias := ⟨5⟩
def antelacionInfoJuntaBolsaDiasArt292 : Dias := ⟨21⟩

def accesoInfoEstadosFinancierosValidoArt292
    (cotizaEnBolsa : Bool) (diasAnticipacion : Dias) (disponibleEnOficinaOEnlaceWeb : Bool) : Bool :=
  let minDias := if cotizaEnBolsa then antelacionInfoJuntaBolsaDiasArt292.valor else antelacionInfoJuntaGeneralDiasArt292.valor
  disponibleEnOficinaOEnlaceWeb && decide (diasAnticipacion.valor ≥ minDias)

def puedeNegarAccesoPorFaltaConfidencialidadArt292 (tieneConvenioConfidencialidad : Bool) : Bool :=
  let _ := tieneConvenioConfidencialidad
  false

/-- Art. 293: Conformidad contable con leyes y normas/reglamentos de la Superintendencia. -/
def conformidadContableValidaArt293 (cumpleLeyesYNormasSuperintendencia : Bool) : Bool :=
  cumpleLeyesYNormasSuperintendencia

/-- Art. 294: Principios contables obligatorios determinados por resolución del Superintendente. -/
def principiosContablesObligatoriosArt294 (emitidoPorResolucionSuperintendente : Bool) : Bool :=
  emitidoPorResolucionSuperintendente

/-- Art. 295: Formularios y reglamentación de balances expedidos por la Superintendencia. -/
def formularioBalanceSuperintendenciaValidoArt295 (aprobadoPorSuperintendencia : Bool) : Bool :=
  aprobadoPorSuperintendencia

/-- Art. 296: Publicación del balance anual aprobada por junta general cuando lo ordene la Superintendencia. -/
def publicacionBalanceOrdenadaValidaArt296 (aprobadoPorJunta ordenSuperintendencia : Bool) : Bool :=
  aprobadoPorJunta && ordenSuperintendencia

/-- Art. 298: Dividendos solo sobre beneficios reales o reservas libres; entrega en `90` días salvo pacto;
    prescripción de cobro en `5` años. -/
def plazoEntregaDividendosDiasArt298 : Dias := ⟨90⟩
def prescripcionDividendosVencidosAniosArt298 : Anios := ⟨5⟩

def pagoDividendosValidoArt298
    (beneficiosRealesOReservasLibres : Bool) (diasDesdeAcuerdo : Dias) (pactoPlazoDistinto : Bool) : Bool :=
  beneficiosRealesOReservasLibres &&
  (pactoPlazoDistinto || decide (diasDesdeAcuerdo.valor ≤ plazoEntregaDividendosDiasArt298.valor))

def accionCobroDividendosVencidosEnPlazoArt298 (aniosDesdeVencimiento : Anios) : Bool :=
  decide (aniosDesdeVencimiento.valor ≤ prescripcionDividendosVencidosAniosArt298.valor)

/-- Art. 299: Solicitud de peritaje del balance por accionista dentro de `1` mes de caducidad desde entrega. -/
def plazoCaducidadPeritajeBalanceMesesArt299 : Meses := ⟨1⟩

def solicitudPeritajeBalanceEnPlazoArt299 (mesesDesdeEntrega : Meses) : Bool :=
  decide (mesesDesdeEntrega.valor ≤ plazoCaducidadPeritajeBalanceMesesArt299.valor)

/-- Art. 300: Plazo de hasta `30` días para rectificaciones o descargos ante observaciones de Superintendencia,
    ampliable a solicitud fundamentada. -/
def plazoRectificacionBalancesDiasArt300 : Dias := ⟨30⟩

def rectificacionBalancesEnPlazoArt300 (diasTranscurridos : Dias) (ampliacionFundamentadaOtorgada : Bool) : Bool :=
  ampliacionFundamentadaOtorgada || decide (diasTranscurridos.valor ≤ plazoRectificacionBalancesDiasArt300.valor)

/-- Art. 300-innum-1: Sociedades anónimas de capital único o mayoritariamente público se sujetan a esta sección
    exclusivamente en asuntos societarios (LOEP para lo demás). -/
def aplicaSeccionSASectorPublicoArt300Innum1 (capitalPublicoUnicoOMayoritario asuntoEsSocietario : Bool) : Bool :=
  capitalPublicoUnicoOMayoritario && asuntoEsSocietario

-- ============================================================================
-- 3. Reglas ejecutables: Comandita por acciones y Economía mixta (Arts. 301 – 317)
-- ============================================================================

/-- Art. 301: En comandita por acciones, al menos `10 %` (`1000` bps) del capital aportado por comanditados
    (solo personas naturales); acciones nominativas de igual valor nominal. -/
def aporteMinimoComanditadosBpsArt301 : PuntosBase := ⟨1000⟩

def constitucionComanditaAccionesValidaArt301
    (capitalTotal aporteComanditados : CentavosUSD)
    (todosComanditadosPersonasNaturales accionesNominativasIguales : Bool) : Bool :=
  capitalTotal.valor > 0 &&
  todosComanditadosPersonasNaturales &&
  accionesNominativasIguales &&
  decide (aporteComanditados.valor * 10000 ≥ capitalTotal.valor * aporteMinimoComanditadosBpsArt301.valor)

/-- Art. 302: Exclusión o separación del socio comanditado no disuelve la compañía salvo pacto expreso. -/
def disuelvePorExclusionComanditadoArt302 (pactoExpresoDisolucion : Bool) : Bool :=
  pactoExpresoDisolucion

/-- Art. 303: Razón social de comandita por acciones con nombres de comanditados y mención "compañía en comandita". -/
def razonSocialComanditaAccionesValidaArt303 (incluyeNombreComanditado incluyeIndicadorComandita : Bool) : Bool :=
  incluyeNombreComanditado && incluyeIndicadorComandita

/-- Art. 304: Participación adicional del comanditado administrador: pactada o supletoriamente `25 %` (`2500` bps). -/
def cuartaParteUtilidadesSupletoriaBpsArt304 : PuntosBase := ⟨2500⟩

def participacionAdicionalAdminComanditadoCentavosArt304
    (tienePactoContrato : Bool) (pactoCentavos utilidadesDistribuidas : CentavosUSD) : CentavosUSD :=
  if tienePactoContrato then pactoCentavos
  else ⟨aplicarPuntosBase utilidadesDistribuidas.valor cuartaParteUtilidadesSupletoriaBpsArt304⟩

/-- Art. 305: Causales taxativas de exclusión de socios y subsistencia de indemnización por daños. -/
def procedeExclusionComanditaArt305 (causal : CausalExclusionComanditaArt305) (eximeDanos : Bool) : Bool :=
  match causal with
  | .abusoFirmaOCapitalO_FraudeOAusenciaInjustificada => !eximeDanos
  | .injerenciaNoAutorizadaEnAdministracion => !eximeDanos
  | .quiebraSocio => !eximeDanos
  | .moraEnPagoCuotaSocial => !eximeDanos
  | .incumplimientoGraveObligacionesSociales => !eximeDanos

/-- Art. 306: Derecho de veto: único socio comanditado o la mitad más uno si fueren varios. -/
def ejerceVetoComanditadosArt306 (totalComanditados votanVeto : Nat) : Bool :=
  totalComanditados ≥ 1 && decide (votanVeto ≥ totalComanditados / 2 + 1)

/-- Art. 307: Prohibición de firma social al comanditario y exclusión de comanditaria extranjera tras `2` años
    consecutivos de incumplimiento documental previo acuerdo de junta. -/
def aniosIncumplimientoExclusionExtranjeraArt307 : Anios := ⟨2⟩

def actuacionComanditarioValidaArt307 (usaFirmaSocial : Bool) : Bool :=
  !usaFirmaSocial

def procedeExclusionComanditariaExtranjeraArt307
    (esSociedadExtranjera : Bool) (aniosIncumplimiento : Anios) (acuerdoJunta : Bool) : Bool :=
  esSociedadExtranjera && acuerdoJunta &&
  decide (aniosIncumplimiento.valor ≥ aniosIncumplimientoExclusionExtranjeraArt307.valor)

/-- Art. 308: Compañía de economía mixta exige participación conjunta del sector público y capital privado. -/
def constitucionEconomiaMixtaValidaArt308 (tieneAporteSectorPublico tieneAporteCapitalPrivado : Bool) : Bool :=
  tieneAporteSectorPublico && tieneAporteCapitalPrivado

/-- Art. 309: Objeto habilitado de compañía de economía mixta. -/
def objetoEconomiaMixtaValidoArt309
    (desarrolloAgricolaOIndustrial satisfaccionOrdenColectivo servicioPublico : Bool) : Bool :=
  desarrolloAgricolaOIndustrial || satisfaccionOrdenColectivo || servicioPublico

/-- Art. 310: Modalidades válidas de participación del sector público en economía mixta. -/
def esModalidadAportePublicoValidaArt310 (m : ModalidadAportePublicoMixtaArt310) : Bool :=
  match m with
  | .dinero => true
  | .equiposOInstrumentosAgricolasOIndustriales => true
  | .bienesMueblesOInmuebles => true
  | .efectosPublicosYNegociables => true
  | .concesionServicioPublicoTiempoDeterminado => true

/-- Art. 311: Normas de compañía anónima aplican a economía mixta salvo contradicción con esta sección. -/
def aplicaNormaSAAEconomiaMixtaArt311 (contrariaASeccionMixta : Bool) : Bool :=
  !contrariaASeccionMixta

/-- Art. 312: Representación proporcional en directorio de economía mixta; si aporte público > `50 %` (`5000` bps),
    un director del sector público preside el directorio. -/
def umbralPresidenciaPublicaBpsArt312 : PuntosBase := ⟨5000⟩

def presidenteDirectorioMixtaValidoArt312
    (capitalTotal aportePublico : CentavosUSD) (presidenteEsSectorPublico representacionProporcional : Bool) : Bool :=
  capitalTotal.valor > 0 &&
  representacionProporcional &&
  if aportePublico.valor * 10000 > capitalTotal.valor * umbralPresidenciaPublicaBpsArt312.valor then
    presidenteEsSectorPublico
  else true

/-- Art. 314: El acto constitutivo de economía mixta debe expresar la distribución de utilidades público/privado. -/
def contratoEconomiaMixtaValidoArt314 (expresaDistribucionUtilidadesPublicoPrivado : Bool) : Bool :=
  expresaDistribucionUtilidadesPublicoPrivado

/-- Art. 315: Exoneraciones tributarias de economía mixta no alcanzan impuestos de la LRTI. -/
def exoneracionTributariaMixtaAplicaArt315 (esImpuestoLRTI esActoConstitucionReformaOContratoMixta : Bool) : Bool :=
  !esImpuestoLRTI && esActoConstitucionReformaOContratoMixta

/-- Art. 316: Compra del aporte estatal (conversión en S.A.) o expropiación del capital privado al contado. -/
def transferenciaAporteMixtaValidaArt316 (_esExpropiacionUtilidadPublica valorizacionPrevia pagoEfectivoContado : Bool) : Bool :=
  valorizacionPrevia && pagoEfectivoContado

/-- Art. 317 (modulado): En economía mixta de servicio público, vencido el término el Estado puede asumir
    acciones privadas transformándola en entidad administrativa. -/
def estatizacionServicioPublicoVencidoArt317 (objetoServicioPublico terminoDuracionVencido decisionEstado : Bool) : Bool :=
  objetoServicioPublico && terminoDuracionVencido && decisionEstado

-- ============================================================================
-- 4. Reglas ejecutables: Sociedad por Acciones Simplificada (Arts. 317-innum-1 a 51)
-- ============================================================================

/-- Art. 317-innum-1: La SAS es sociedad de capitales de naturaleza siempre mercantil. -/
def esSociedadMercantilSASArt317Innum1 (actividadCivilOComercial : Bool) : Bool :=
  let _ := actividadCivilOComercial
  true

/-- Art. 317-innum-2: Responsabilidad limitada al aporte salvo desestimación judicial o renuncia escrita expresa. -/
def responsabilidadLimitadaSASArt317Innum2 (desestimacionJudicial renunciaExpresaEscrita : Bool) : Bool :=
  !desestimacionJudicial && !renunciaExpresaEscrita

/-- Art. 317-innum-3: Personalidad jurídica distinta desde la inscripción en Registro de Sociedades. -/
def tienePersonalidadJuridicaSASArt317Innum3 (inscritaEnRegistroSociedades : Bool) : Bool :=
  inscritaEnRegistroSociedades

/-- Art. 317-innum-4: Prohibición de inscribir acciones SAS en Mercado de Valores o negociar en bolsa. -/
def accionSASNegociableEnBolsaArt317Innum4 (esAccionSAS : Bool) : Bool :=
  !esAccionSAS

/-- Art. 317-innum-5: Prohibición a SAS de actividades financieras, mercado de valores, seguros o régimen especial. -/
def objetoActividadSASPermitidoArt317Innum5
    (operacionesFinancieras mercadoValores seguros regimenEspecial : Bool) : Bool :=
  !operacionesFinancieras && !mercadoValores && !seguros && !regimenEspecial

/-- Art. 317-innum-6: Constitución por documento privado o vía electrónica inscrito en Registro de Sociedades. -/
def constitucionFormalSASValidaArt317Innum6
    (documentoPrivadoOViaElectronica requisitosMinimos inscritoEnRegistroSociedades : Bool) : Bool :=
  documentoPrivadoOViaElectronica && requisitosMinimos && inscritoEnRegistroSociedades

/-- Art. 317-innum-7: Trámite de constitución SAS sujeto a presunción de veracidad; falsedad permite negar/archivar. -/
def tramiteConstitucionSASProcedeArt317Innum7 (veracidadComprobada : Bool) : Bool :=
  veracidadComprobada

/-- Art. 317-innum-8: Verificación integral de requisitos mínimos del documento constitutivo SAS. -/
def documentoConstitutivoSASCompletoArt317Innum8 (r : RequisitosConstitucionSASArt317Innum8) : Bool :=
  r.lugarYFecha && r.identificacionYCorreoAccionistas && r.denominacionConSAS && r.domicilioCantonal &&
  r.capitalYAcciones && r.formaSuscripcionYPago && r.administracionYRepLegal && r.reglasJuntaYReparto &&
  r.declaracionVeracidadYLicitudFondos && r.certificadoSiExtranjera

/-- Art. 317-innum-9: Término de `10` días para subsanar observaciones y estabilidad registral de la SAS. -/
def terminoSubsanacionObservacionesSASDiasArt317Innum9 : Dias := ⟨10⟩

def subsanacionConstitucionSASEnTerminoArt317Innum9 (diasTranscurridos : Dias) (subsanado : Bool) : Bool :=
  subsanado && decide (diasTranscurridos.valor ≤ terminoSubsanacionObservacionesSASDiasArt317Innum9.valor)

def revocatoriaAdministrativaInscripcionSASPermitidaArt317Innum9
    (ordenJudicialExpresa falsedadPersistenteSinConvalidacion : Bool) : Bool :=
  ordenJudicialExpresa || falsedadPersistenteSinConvalidacion

/-- Art. 317-innum-10: Principio de existencia de la SAS es la fecha de inscripción en Registro de Sociedades. -/
def principioExistenciaSASValidoArt317Innum10 (fechaInscripcion fechaActo : FechaCalendario) : Bool :=
  fechaLe fechaInscripcion fechaActo

/-- Art. 317-innum-11: Actos societarios ulteriores sujetos a solemnidades de constitución SAS. -/
def actoUlteriorSASValidoArt317Innum11 (cumpleSolemnidadesConstitucion : Bool) : Bool :=
  cumpleSolemnidadesConstitucion

/-- Art. 317-innum-12: Solo actos enumerados en artículo final requieren resolución aprobatoria previa. -/
def requiereAprobacionPreviaSASArt317Innum12 (enListaArticuloFinal : Bool) : Bool :=
  enListaArticuloFinal

/-- Art. 317-innum-13: Responsabilidad solidaria e ilimitada de quienes actúen por SAS en formación (no inscrita). -/
def responsabilidadSolidariaSASEnFormacionArt317Innum13 (inscritaEnRegistroSociedades actoEnNombreSAS : Bool) : Bool :=
  !inscritaEnRegistroSociedades && actoEnNombreSAS

/-- Art. 317-innum-14: Existencia y estatuto de la SAS se prueban con certificación de la Superintendencia. -/
def pruebaExistenciaSASValidaArt317Innum14 (certificacionSuperintendencia : Bool) : Bool :=
  certificacionSuperintendencia

/-- Art. 317-innum-15: Plazo máximo de `24` meses para pago del capital en numerario en SAS. -/
def plazoMaxPagoCapitalSASMesesArt317Innum15 : Meses := ⟨24⟩

def plazoPagoCapitalSASValidoArt317Innum15 (mesesPactados : Meses) : Bool :=
  decide (mesesPactados.valor ≤ plazoMaxPagoCapitalSASMesesArt317Innum15.valor)

/-- Art. 317-innum-16: Depósito de aportes en numerario en cuenta bancaria de la SAS en máximo `24` meses. -/
def plazoMaxDepositoCuentaSASMesesArt317Innum16 : Meses := ⟨24⟩

def depositoAporteNumerarioSASValidoArt317Innum16
    (enCuentaBancariaCompania : Bool) (mesesTranscurridos : Meses) : Bool :=
  enCuentaBancariaCompania &&
  decide (mesesTranscurridos.valor ≤ plazoMaxDepositoCuentaSASMesesArt317Innum16.valor)

/-- Art. 317-innum-17: Valor nominal de acciones SAS = `1` dólar o múltiplos de `1` dólar; sin capital mínimo. -/
def unidadNominalAccionSASDolaresArt317Innum17 : DolaresUSD := ⟨1⟩

def valorNominalAccionSASValidoArt317Innum17 (valorNominalDolares : DolaresUSD) : Bool :=
  decide (valorNominalDolares.valor ≥ unidadNominalAccionSASDolaresArt317Innum17.valor)

/-- Art. 317-innum-18: Aportes en especie en SAS exigen integración del `100 %` (`10000` bps) y avalúo. -/
def integracionAporteEspecieSASBpsArt317Innum18 : PuntosBase := ⟨10000⟩

def aporteEspecieSASValidoArt317Innum18
    (integracionBps : PuntosBase) (avaluadoPorPeritoOFundadoresSinAportante esUnipersonal : Bool) : Bool :=
  decide (integracionBps.valor == integracionAporteEspecieSASBpsArt317Innum18.valor) &&
  (avaluadoPorPeritoOFundadoresSinAportante || esUnipersonal)

/-- Art. 317-innum-20: Aporte de bienes registrables requiere escritura pública e inscripción posterior al Registro de Sociedades. -/
def aporteBienRegistrableSASValidoArt317Innum20
    (requiereEscrituraPublica otorgadoEnEscrituraPublica inscritoTrasRegistroSociedades : Bool) : Bool :=
  !requiereEscrituraPublica || (otorgadoEnEscrituraPublica && inscritoTrasRegistroSociedades)

/-- Art. 317-innum-21: Clases de acciones SAS; reforma de derechos de una clase requiere unanimidad salvo pacto. -/
def esClaseAccionSASValidaArt317Innum21 (c : ClaseAccionSASArt317Innum21) : Bool :=
  match c with
  | .ordinaria => true
  | .preferida => true
  | .privilegiada => true
  | .dividendoFijoAnual => true

def reformaDerechosClaseSASValidaArt317Innum21 (consentimientoUnanimeClase pactoEstatutarioContrario : Bool) : Bool :=
  consentimientoUnanimeClase || pactoEstatutarioContrario

/-- Art. 317-innum-22: Aumento de capital SAS: pago en numerario máximo `24` meses y tributación previa si capitaliza reservas. -/
def plazoMaxPagoAumentoSASMesesArt317Innum22 : Meses := ⟨24⟩

def aumentoCapitalSASValidoArt317Innum22
    (conAplicacionACuentasPatrimoniales tributacionPreviaCumplida : Bool) (mesesPagoNumerario : Meses) : Bool :=
  (!conAplicacionACuentasPatrimoniales || tributacionPreviaCumplida) &&
  decide (mesesPagoNumerario.valor ≤ plazoMaxPagoAumentoSASMesesArt317Innum22.valor)

/-- Art. 317-innum-23: Derecho de preferencia relativo en SAS; plazo supletorio de `30` días desde publicación. -/
def plazoSupletorioPreferenciaSASDiasArt317Innum23 : Dias := ⟨30⟩

def derechoPreferenciaSASVigenteArt317Innum23
    (excluidoEnEstatuto tienePlazoEstatutario cumplePlazoEstatutario : Bool) (diasDesdePublicacion : Dias) : Bool :=
  !excluidoEnEstatuto &&
  if tienePlazoEstatutario then cumplePlazoEstatutario
  else decide (diasDesdePublicacion.valor ≤ plazoSupletorioPreferenciaSASDiasArt317Innum23.valor)

/-- Art. 317-innum-24: Aumento con aplicación a cuentas patrimoniales asigna acciones en estricta prorrata. -/
def asignacionProrrataCuentasPatrimonialesSASArt317Innum24 (esEstrictaProrrata : Bool) : Bool :=
  esEstrictaProrrata

/-- Art. 317-innum-25: Derecho a 1 voto por acción salvo voto singular o múltiple estatutario por serie. -/
def votosPorAccionSASArt317Innum25 (numAcciones multiplicadorEstatutario : Nat) (usaVotoMultipleEstatuto : Bool) : Nat :=
  if usaVotoMultipleEstatuto then numAcciones * multiplicadorEstatutario
  else numAcciones

/-- Art. 317-innum-26: Transferencia por nota de cesión surte efectos frente a SAS y terceros desde inscripción en libro. -/
def transferenciaAccionesSASOponibleArt317Innum26 (notaCesion inscritaLibroAcciones : Bool) : Bool :=
  notaCesion && inscritaLibroAcciones

/-- Art. 317-innum-27: Prohibición estatutaria de transferir acciones debe constar expresamente al dorso del título. -/
def restriccionTransferenciaSASValidaArt317Innum27 (enEstatutoSocial constaAlDorsoTitulo : Bool) : Bool :=
  enEstatutoSocial && constaAlDorsoTitulo

/-- Art. 317-innum-28: Autorización previa para transferir solo rige si está pactada expresamente en el estatuto. -/
def requiereAutorizacionTransferenciaSASArt317Innum28 (pactoEstatutarioExpreso : Bool) : Bool :=
  pactoEstatutarioExpreso

/-- Art. 317-innum-29: Transferencia de acciones en contravención adolece de nulidad relativa. -/
def esNulidadRelativaTransferenciaSASArt317Innum29 (infringeRestriccionOAutorizacion : Bool) : Bool :=
  infringeRestriccionOAutorizacion

/-- Art. 317-innum-30: Exclusión de sociedad accionista por cambio de control requiere mitad más uno de votos presentes
    excluyendo al accionista afectado. -/
def exclusionPorCambioControlSASValidaArt317Innum30
    (acuerdoAsamblea : Bool) (votosTotalesPresentesSinAfectado votosAFavorPresentes : Nat) : Bool :=
  acuerdoAsamblea && votosTotalesPresentesSinAfectado ≥ 1 &&
  decide (votosAFavorPresentes ≥ votosTotalesPresentesSinAfectado / 2 + 1)

/-- Art. 317-innum-31: En SAS unipersonal el accionista único ejerce atribuciones compatibles salvo nombramiento de tercero. -/
def accionistaUnicoEjerceRepresentacionSASArt317Innum31 (esAccionistaUnico nombroTerceroRepLegal : Bool) : Bool :=
  esAccionistaUnico && !nombroTerceroRepLegal

/-- Art. 317-innum-32: Asamblea de SAS puede reunirse dentro o fuera del domicilio principal cumpliendo quórum y convocatoria. -/
def lugarReunionAsambleaSASValidoArt317Innum32 (enDomicilioPrincipal cumpleQuorumYConvocatoria : Bool) : Bool :=
  let _ := enDomicilioPrincipal
  cumpleQuorumYConvocatoria

/-- Art. 317-innum-33: Convocatoria por correo electrónico con al menos `5` días de anticipación; solo puntos convocados
    salvo remoción de administradores. -/
def antelacionMinConvocatoriaSASDiasArt317Innum33 : Dias := ⟨5⟩

def convocatoriaAsambleaSASValidaArt317Innum33
    (diasAnticipacion : Dias) (asuntoEnOrdenDelDia esRemocionAdministrador : Bool) : Bool :=
  decide (diasAnticipacion.valor ≥ antelacionMinConvocatoriaSASDiasArt317Innum33.valor) &&
  (asuntoEnOrdenDelDia || esRemocionAdministrador)

/-- Art. 317-innum-34: Derecho de inspección de accionistas durante los `5` días hábiles previos a la reunión. -/
def diasHabilesInspeccionSASArt317Innum34 : Dias := ⟨5⟩

def inspeccionEstadosFinancierosSASEnPlazoArt317Innum34 (diasHabilesPrevios : Dias) : Bool :=
  decide (diasHabilesPrevios.valor ≥ diasHabilesInspeccionSASArt317Innum34.valor)

/-- Art. 317-innum-35: Segunda reunión de asamblea SAS entre `10` y `30` días hábiles siguientes a la primera. -/
def minDiasHabilesSegundaConvSASArt317Innum35 : Dias := ⟨10⟩
def maxDiasHabilesSegundaConvSASArt317Innum35 : Dias := ⟨30⟩

def fechaSegundaConvocatoriaSASValidaArt317Innum35 (diasHabilesDesdePrimera : Dias) : Bool :=
  decide (diasHabilesDesdePrimera.valor ≥ minDiasHabilesSegundaConvSASArt317Innum35.valor) &&
  decide (diasHabilesDesdePrimera.valor ≤ maxDiasHabilesSegundaConvSASArt317Innum35.valor)

/-- Art. 317-innum-36: Renuncia escrita a convocatoria o asistencia sin inconformidad previa subsana falta de convocatoria. -/
def faltaConvocatoriaSASSubsanadaArt317Innum36 (renunciaEscrita asisteSinInconformidadPrevia : Bool) : Bool :=
  renunciaEscrita || asisteSinInconformidadPrevia

/-- Art. 317-innum-37: Quórum de asamblea SAS: 1ra conv. ≥ mitad del capital con voto; 2da conv. con presentes;
    mayoría decisoria = mitad más uno de acciones con voto presentes. -/
def quorumInstalacionAsambleaSASValidoArt317Innum37
    (esPrimeraConvocatoria : Bool) (capitalVotoTotal capitalPresente : Nat) : Bool :=
  if capitalVotoTotal == 0 then false
  else if esPrimeraConvocatoria then decide (capitalPresente * 2 ≥ capitalVotoTotal)
  else capitalPresente ≥ 1

def resolucionAsambleaSASValidaArt317Innum37 (accionesVotoPresentes votosAFavor : Nat) : Bool :=
  accionesVotoPresentes ≥ 1 && decide (votosAFavor ≥ accionesVotoPresentes / 2 + 1)

/-- Art. 317-innum-38: Supletoriamente, el representante legal preside la asamblea SAS. -/
def presidenciaAsambleaSASValidaArt317Innum38 (esRepresentanteLegal estipulacionOResolucionContraria : Bool) : Bool :=
  esRepresentanteLegal || estipulacionOResolucionContraria

/-- Art. 317-innum-39: Asamblea telemática SAS válida verificando presencia virtual, quórum y votación. -/
def asambleaTelematicaSASValidaArt317Innum39
    (verificadaPresenciaVirtual verificadoQuorum verificadoProcedimientoVoto : Bool) : Bool :=
  verificadaPresenciaVirtual && verificadoQuorum && verificadoProcedimientoVoto

/-- Art. 317-innum-40: Actas de asamblea SAS asentadas dentro de `30` días y suscritas por presidente y secretario. -/
def plazoAsientoActaSASDiasArt317Innum40 : Dias := ⟨30⟩

def actaAsambleaSASValidaArt317Innum40
    (diasHastaAsiento : Dias) (firmadaPresidente firmadaSecretario : Bool) : Bool :=
  firmadaPresidente && firmadaSecretario &&
  decide (diasHastaAsiento.valor ≤ plazoAsientoActaSASDiasArt317Innum40.valor)

/-- Art. 317-innum-41: Asamblea universal SAS requiere todo el capital, unanimidad, correos en telemática o
    firmas de todos en física, y ausencia de oposición por falta de información. -/
def asambleaUniversalSASValidaArt317Innum41
    (todoCapitalPresente aceptacionUnanime esTelematica todosCorreosConfirmatorios
     todosFirmanActaFisica oposicionFaltaInfo : Bool) : Bool :=
  todoCapitalPresente && aceptacionUnanime && !oposicionFaltaInfo &&
  (if esTelematica then todosCorreosConfirmatorios else todosFirmanActaFisica)

/-- Art. 317-innum-42: Acuerdos de accionistas SAS oponibles tras depósito; respuesta a aclaración dentro de `5` días comunes. -/
def plazoRespuestaAclaracionAcuerdoSASDiasArt317Innum42 : Dias := ⟨5⟩

def acuerdoAccionistasSASOponibleArt317Innum42 (depositadoEnOficina designaRepresentante : Bool) : Bool :=
  depositadoEnOficina && designaRepresentante

def respuestaAclaracionAcuerdoSASEnPlazoArt317Innum42 (diasRespuesta : Dias) : Bool :=
  decide (diasRespuesta.valor ≤ plazoRespuestaAclaracionAcuerdoSASDiasArt317Innum42.valor)

/-- Art. 317-innum-43: La SAS no está obligada a tener junta directiva salvo estipulación estatutaria. -/
def requiereJuntaDirectivaSASArt317Innum43 (pactadaEnEstatuto : Bool) : Bool :=
  pactadaEnEstatuto

/-- Art. 317-innum-44: Nombramiento de representante legal SAS inscrito dentro de `30` días; rige desde inscripción. -/
def plazoInscripcionNombramientoSASDiasArt317Innum44 : Dias := ⟨30⟩

def nombramientoRepLegalSASVigenteArt317Innum44
    (inscritoEnRegistroSociedades : Bool) (diasDesdeDesignacion : Dias) : Bool :=
  inscritoEnRegistroSociedades &&
  decide (diasDesdeDesignacion.valor ≤ plazoInscripcionNombramientoSASDiasArt317Innum44.valor)

/-- Art. 317-innum-45: Inscripción de nombramiento en Registro de Sociedades goza de estabilidad salvo orden judicial. -/
def estabilidadNombramientoSASArt317Innum45 (inscritoEnRegistroSociedades ordenJudicialExpresa : Bool) : Bool :=
  inscritoEnRegistroSociedades && !ordenJudicialExpresa

/-- Art. 317-innum-46: Remoción libre de representante legal; si es único, reemplazo inscrito en máximo `30` días;
    multa de hasta `3` SBU por mes de retardo. -/
def plazoInscripcionReemplazoSASDiasArt317Innum46 : Dias := ⟨30⟩
def topeMultaMensualRetardoReemplazoSAS_SBUArt317Innum46 : SBU := ⟨3⟩

def remocionYReemplazoRepLegalSASValidoArt317Innum46
    (esAdminUnico inscritoReemplazo : Bool) (diasDesdeRemocion : Dias) : Bool :=
  if !esAdminUnico then true
  else inscritoReemplazo && decide (diasDesdeRemocion.valor ≤ plazoInscripcionReemplazoSASDiasArt317Innum46.valor)

def multaRetardoReemplazoSASValidaArt317Innum46 (mesesRetardo : Meses) (multaSBU : SBU) : Bool :=
  decide (multaSBU.cantidad ≤ mesesRetardo.valor * topeMultaMensualRetardoReemplazoSAS_SBUArt317Innum46.cantidad)

/-- Art. 317-innum-47: Renuncia de representante legal SAS: si asamblea no se instala en `15` días basta constancia;
    administrador único continúa hasta reemplazo o `30` días tras inscripción de renuncia. -/
def plazoAsambleaRenunciaSASDiasArt317Innum47 : Dias := ⟨15⟩
def plazoCeseAdminUnicoRenunciaSASDiasArt317Innum47 : Dias := ⟨30⟩

def inscripcionRenunciaSinActaSASProcedeArt317Innum47
    (diasDesdeEntregaSinAsamblea : Dias) (constanciaRecepcionSubroganteOAccionista : Bool) : Bool :=
  constanciaRecepcionSubroganteOAccionista &&
  decide (diasDesdeEntregaSinAsamblea.valor > plazoAsambleaRenunciaSASDiasArt317Innum47.valor)

def ceseFuncionesAdminUnicoRenuncianteSASArt317Innum47
    (reemplazadoLegalmente : Bool) (diasDesdeInscripcionRenuncia : Dias) : Bool :=
  reemplazadoLegalmente ||
  decide (diasDesdeInscripcionRenuncia.valor ≥ plazoCeseAdminUnicoRenunciaSASDiasArt317Innum47.valor)

/-- Art. 317-innum-48: En acefalía, cualquier accionista puede pedir a la Superintendencia convocatoria a asamblea. -/
def solicitudConvocatoriaAcefaliaSASProcedeArt317Innum48 (enAcefalia esAccionista : Bool) : Bool :=
  enAcefalia && esAccionista

/-- Art. 317-innum-49: Responsabilidad de administradores y de quienes ejerzan administración de hecho en SAS. -/
def respondeComoAdministradorSASArt317Innum49 (esRepLegalDesignado injerenciaPositivaOAsumeCalidad : Bool) : Bool :=
  esRepLegalDesignado || injerenciaPositivaOAsumeCalidad

/-- Art. 317-innum-50: Autocontratación prohibida salvo 8 excepciones; presunción de derecho en `4`to consanguinidad,
    `2`do afinidad o `51 %` (`5100` bps) de participación. -/
def maxGradoConsangRelacionadoSASArt317Innum50 : Nat := 4
def maxGradoAfinRelacionadoSASArt317Innum50 : Nat := 2
def umbralParticipacionRelevanteSASBpsArt317Innum50 : PuntosBase := ⟨5100⟩

def esOperacionIndirectaPresuntaSASArt317Innum50
    (conyugeOConviviente : Bool) (gradoConsang gradoAfin : Nat)
    (participacionEntidadBps : PuntosBase) (facultadDecisoriaEnEntidad : Bool) : Bool :=
  let consang := gradoConsang ≥ 1 && gradoConsang ≤ maxGradoConsangRelacionadoSASArt317Innum50
  let afin := gradoAfin ≥ 1 && gradoAfin ≤ maxGradoAfinRelacionadoSASArt317Innum50
  let intRel := decide (participacionEntidadBps.valor ≥ umbralParticipacionRelevanteSASBpsArt317Innum50.valor) ||
                facultadDecisoriaEnEntidad
  conyugeOConviviente || consang || afin || intRel

def contratacionAdminConSASPermitidaArt317Innum50
    (directaOIndirecta : Bool) (excepcion : ExcepcionAutocontratacionSASArt317Innum50) : Bool :=
  if !directaOIndirecta then true
  else match excepcion with
    | .ningunaExcepcion => false
    | _ => true

/-- Art. 317-innum-51: Comisión de vigilancia facultativa en SAS integrada por exactamente `3` miembros. -/
def miembrosComisionVigilanciaSASArt317Innum51 : Nat := 3

def comisionVigilanciaSASValidaArt317Innum51 (numMiembros : Nat) : Bool :=
  decide (numMiembros == miembrosComisionVigilanciaSASArt317Innum51)

-- ============================================================================
-- 5. Clasificación exhaustiva 100 % de las 105 unidades de Bloque04
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-271-1", categoria := .regla_determinista, resumen := "Impedimento del representante legal para presidir o representar al Directorio.", funcionesAsociadas := ["presidenteDirectorioValidoArt271_1"] }
  , { unidadId := "art-271-2", categoria := .regla_mixta, resumen := "Directores independientes en emisores (15 % en 2da conv. de minoritarios) y prohibición de sustitución por junta.", funcionesAsociadas := ["umbralMinoriaSegundaConvDirectorIndepBpsArt271_2", "designacionDirectorIndepSegundaConvArt271_2", "juntaPuedeSustituirDirectorioArt271_2"] }
  , { unidadId := "art-271-3", categoria := .regla_determinista, resumen := "Informe anual de gobierno corporativo en emisores con directorio (participaciones >= 5 %).", funcionesAsociadas := ["umbralParticipacionOtrasCompaniasBpsArt271_3", "debeReportarParticipacionDirectorArt271_3", "informeAnualDirectorioCompletoArt271_3"] }
  , { unidadId := "art-272", categoria := .regla_mixta, resumen := "Acción social de responsabilidad (1 mes subsidiario, lealtad directa, transacción unánime).", funcionesAsociadas := ["plazoPresentacionAccionSocialMesesArt272", "accionSocialResponsabilidadProcedeArt272", "transaccionOMediacionValidaArt272"] }
  , { unidadId := "art-272-1", categoria := .regla_determinista, resumen := "Acción derivada contra accionistas por conflicto de interés tras 1 mes de inacción.", funcionesAsociadas := ["plazoAdministradorAccionDerivadaMesesArt272_1", "accionDerivadaContraAccionistaProcedeArt272_1"] }
  , { unidadId := "art-272-2", categoria := .regla_determinista, resumen := "Juez de lo Civil competente, procedimiento sumario y prescripción de 5 años.", funcionesAsociadas := ["plazoPrescripcionAccionResponsabilidadAniosArt272_2", "accionResponsabilidadSocietariaEnPlazoArt272_2"] }
  , { unidadId := "art-272-3", categoria := .regla_derrotable, resumen := "Legitimación del accionista en acción derivada y desplazamiento excepcional de carga probatoria.", funcionesAsociadas := ["legitimadoAccionDerivadaArt272_3", "desplazamientoCargaPruebaProcedeArt272_3"] }
  , { unidadId := "art-272-4", categoria := .regla_determinista, resumen := "Excepción de litispendencia cuando la sociedad inició acción social previa similar.", funcionesAsociadas := ["procedeLitispendenciaAccionDerivadaArt272_4"] }
  , { unidadId := "art-272-5", categoria := .regla_derrotable, resumen := "Tramitación de todos los procesos societarios en procedimiento sumario salvo ley contraria.", funcionesAsociadas := ["procesoSocietarioEnProcedimientoSumarioArt272_5"] }
  , { unidadId := "art-272-6", categoria := .regla_determinista, resumen := "Compatibilidad de acción social y derivada con acciones de nulidad y demás acciones legales.", funcionesAsociadas := ["compatibilidadOtrasAccionesSocietariasArt272_6"] }
  , { unidadId := "art-272-7", categoria := .regla_determinista, resumen := "Acción individual en procedimiento sumario por perjuicios directos sin acción derivada.", funcionesAsociadas := ["accionIndividualPerjuicioDirectoProcedeArt272_7"] }
  , { unidadId := "art-272-8", categoria := .regla_mixta, resumen := "Administradores de hecho/ocultos y abuso de voto en S.A. y Cía. Ltda. (plazo 1 mes).", funcionesAsociadas := ["plazoAdminAccionAbusoVotoMesesArt272_8", "companiaObligadaPorAdminHechoArt272_8", "accionDerivadaAbusoVotoProcedeArt272_8"] }
  , { unidadId := "art-272-9", categoria := .regla_mixta, resumen := "Costas y multa por demanda temeraria (hasta 5 % patrimonio o 12 SBU si negativo).", funcionesAsociadas := ["topeMultaTemeridadPatrimonioBpsArt272_9", "topeMultaTemeridadNegativoSBUArt272_9", "multaTemeridadEnTopeCentavosArt272_9"] }
  , { unidadId := "art-272-10", categoria := .regla_determinista, resumen := "Plazo de 15 días para reembolso de gastos de defensa y subrogación de la compañía.", funcionesAsociadas := ["plazoReembolsoGastosDefensaDiasArt272_10", "subrogacionCompaniaPorGastosDefensaArt272_10"] }
  , { unidadId := "art-272-11", categoria := .regla_determinista, resumen := "Adquisición de pólizas de seguros para administradores y accionistas (100 % capital).", funcionesAsociadas := ["aprobacionPolizaSeguroValidaArt272_11"] }
  , { unidadId := "art-272-12", categoria := .regla_mixta, resumen := "Reembolso estatutario de gastos de defensa ante decisión en firme sin dolo ni mala fe.", funcionesAsociadas := ["reembolsoGastosDefensaPermitidoArt272_12"] }
  , { unidadId := "art-272-13", categoria := .regla_determinista, resumen := "Reembolso de gastos de defensa al accionista vencedor en acción derivada y repetición.", funcionesAsociadas := ["reembolsoAccionistaDerivadoProcedeArt272_13"] }
  , { unidadId := "art-272-14", categoria := .regla_mixta, resumen := "Exoneración estatutaria de responsabilidad salvo emisores, financieras y 5 causales excluidas.", funcionesAsociadas := ["exoneracionResponsabilidadAdminValidaArt272_14"] }
  , { unidadId := "art-273", categoria := .regla_determinista, resumen := "Responsabilidad personal de agentes que actúen por compañías extranjeras sin aprobación.", funcionesAsociadas := ["agenteExtranjeraResponsablePersonalArt273"] }
  , { unidadId := "art-274", categoria := .regla_determinista, resumen := "Carácter estatutario facultativo de comisarios y derecho ilimitado de inspección.", funcionesAsociadas := ["regimenComisariosAplicaArt274"] }
  , { unidadId := "art-275", categoria := .regla_determinista, resumen := "Inhabilidades para ser comisario (4to grado consanguinidad, 2do afinidad, domicilio).", funcionesAsociadas := ["maxGradoConsanguinidadComisarioArt275", "maxGradoAfinidadComisarioArt275", "inhabilitadoParaComisarioArt275"] }
  , { unidadId := "art-280", categoria := .regla_determinista, resumen := "Prohibiciones al comisario: administrar, delegar cargo o representar accionistas.", funcionesAsociadas := ["actuacionComisarioPermitidaArt280"] }
  , { unidadId := "art-284", categoria := .regla_determinista, resumen := "Denuncia de negligencia de comisarios por al menos la quinta parte (20 %) del capital pagado.", funcionesAsociadas := ["umbralDenunciaComisariosBpsArt284", "legitimadoDenunciarComisariosArt284"] }
  , { unidadId := "art-285", categoria := .no_operativa, resumen := "Remisión normativa pura a los Arts. 272 y 265 sobre responsabilidad de comisarios.", funcionesAsociadas := [] }
  , { unidadId := "art-288", categoria := .regla_determinista, resumen := "Deber de informar a Superintendencia y multa por omisión de hasta 12 SMVG.", funcionesAsociadas := ["topeMultaComisarioSMVGArt288", "multaOmisionComisarioValidaArt288"] }
  , { unidadId := "art-289", categoria := .regla_determinista, resumen := "Elaboración anual de balances y memoria dentro del plazo máximo de 3 meses.", funcionesAsociadas := ["plazoElaboracionBalancesMesesArt289", "balancesElaboradosEnPlazoArt289"] }
  , { unidadId := "art-290", categoria := .regla_derrotable, resumen := "Contabilidad en castellano y domicilio principal salvo autorización dentro del país.", funcionesAsociadas := ["contabilidadUbicacionEIdiomaValidosArt290"] }
  , { unidadId := "art-291", categoria := .regla_determinista, resumen := "Informe especial de comisarios dentro de 15 días desde entrega de balances.", funcionesAsociadas := ["plazoInformeEspecialComisariosDiasArt291", "informeEspecialComisariosEnPlazoArt291"] }
  , { unidadId := "art-292", categoria := .regla_mixta, resumen := "Disponibilidad de estados financieros (5 días; 21 días en bolsa) y deber de sigilo.", funcionesAsociadas := ["antelacionInfoJuntaGeneralDiasArt292", "antelacionInfoJuntaBolsaDiasArt292", "accesoInfoEstadosFinancierosValidoArt292", "puedeNegarAccesoPorFaltaConfidencialidadArt292"] }
  , { unidadId := "art-293", categoria := .regla_determinista, resumen := "Conformidad de contabilidad, libros y balances con leyes y normas de Superintendencia.", funcionesAsociadas := ["conformidadContableValidaArt293"] }
  , { unidadId := "art-294", categoria := .regla_determinista, resumen := "Determinación obligatoria de principios contables por resolución del Superintendente.", funcionesAsociadas := ["principiosContablesObligatoriosArt294"] }
  , { unidadId := "art-295", categoria := .regla_determinista, resumen := "Reglamentación y formularios oficiales de balances por la Superintendencia.", funcionesAsociadas := ["formularioBalanceSuperintendenciaValidoArt295"] }
  , { unidadId := "art-296", categoria := .regla_determinista, resumen := "Publicación de balance anual aprobado cuando lo ordene la Superintendencia.", funcionesAsociadas := ["publicacionBalanceOrdenadaValidaArt296"] }
  , { unidadId := "art-298", categoria := .regla_mixta, resumen := "Dividendos de beneficios reales o reservas libres (entrega 90 días; prescripción 5 años).", funcionesAsociadas := ["plazoEntregaDividendosDiasArt298", "prescripcionDividendosVencidosAniosArt298", "pagoDividendosValidoArt298", "accionCobroDividendosVencidosEnPlazoArt298"] }
  , { unidadId := "art-299", categoria := .regla_determinista, resumen := "Peritaje del balance ante Superintendencia con caducidad de 1 mes desde entrega.", funcionesAsociadas := ["plazoCaducidadPeritajeBalanceMesesArt299", "solicitudPeritajeBalanceEnPlazoArt299"] }
  , { unidadId := "art-300", categoria := .regla_derrotable, resumen := "Plazo de hasta 30 días para rectificaciones o descargos contables, ampliable con fundamento.", funcionesAsociadas := ["plazoRectificacionBalancesDiasArt300", "rectificacionBalancesEnPlazoArt300"] }
  , { unidadId := "art-300-innum-1", categoria := .regla_determinista, resumen := "Aplicación de sección societaria a S.A. con capital mayoritario público y sujeción a LOEP.", funcionesAsociadas := ["aplicaSeccionSASectorPublicoArt300Innum1"] }
  , { unidadId := "art-301", categoria := .regla_determinista, resumen := "Comandita por acciones: >= 10 % capital por comanditados personas naturales.", funcionesAsociadas := ["aporteMinimoComanditadosBpsArt301", "constitucionComanditaAccionesValidaArt301"] }
  , { unidadId := "art-302", categoria := .regla_derrotable, resumen := "No disolución por exclusión o separación del socio comanditado salvo pacto expreso.", funcionesAsociadas := ["disuelvePorExclusionComanditadoArt302"] }
  , { unidadId := "art-303", categoria := .regla_determinista, resumen := "Razón social de la compañía en comandita por acciones.", funcionesAsociadas := ["razonSocialComanditaAccionesValidaArt303"] }
  , { unidadId := "art-304", categoria := .regla_derrotable, resumen := "Administración por comanditados y participación supletoria de la cuarta parte (25 %).", funcionesAsociadas := ["cuartaParteUtilidadesSupletoriaBpsArt304", "participacionAdicionalAdminComanditadoCentavosArt304"] }
  , { unidadId := "art-305", categoria := .regla_determinista, resumen := "Causales taxativas de exclusión de socios en comandita por acciones y daños.", funcionesAsociadas := ["CausalExclusionComanditaArt305", "procedeExclusionComanditaArt305"] }
  , { unidadId := "art-306", categoria := .regla_determinista, resumen := "Derecho de veto del socio comanditado único o mitad más uno de comanditados.", funcionesAsociadas := ["ejerceVetoComanditadosArt306"] }
  , { unidadId := "art-307", categoria := .regla_mixta, resumen := "Prohibición de firma social a comanditarios y exclusión extranjera por 2 años sin cumplir deberes.", funcionesAsociadas := ["aniosIncumplimientoExclusionExtranjeraArt307", "actuacionComanditarioValidaArt307", "procedeExclusionComanditariaExtranjeraArt307"] }
  , { unidadId := "art-308", categoria := .regla_determinista, resumen := "Participación conjunta de sector público y capital privado en economía mixta.", funcionesAsociadas := ["constitucionEconomiaMixtaValidaArt308"] }
  , { unidadId := "art-309", categoria := .regla_determinista, resumen := "Finalidades y sectores habilitados para compañías de economía mixta.", funcionesAsociadas := ["objetoEconomiaMixtaValidoArt309"] }
  , { unidadId := "art-310", categoria := .definicion, resumen := "Modalidades de aporte del sector público en compañías de economía mixta.", funcionesAsociadas := ["ModalidadAportePublicoMixtaArt310", "esModalidadAportePublicoValidaArt310"] }
  , { unidadId := "art-311", categoria := .regla_derrotable, resumen := "Aplicación supletoria de normas de S.A. a economía mixta salvo contradicción.", funcionesAsociadas := ["aplicaNormaSAAEconomiaMixtaArt311"] }
  , { unidadId := "art-312", categoria := .regla_determinista, resumen := "Directorio proporcional y presidencia del sector público si aporte excede 50 %.", funcionesAsociadas := ["umbralPresidenciaPublicaBpsArt312", "presidenteDirectorioMixtaValidoArt312"] }
  , { unidadId := "art-313", categoria := .no_operativa, resumen := "Remisión normativa pura a funciones de directorio y gerente de S.A.", funcionesAsociadas := [] }
  , { unidadId := "art-314", categoria := .regla_determinista, resumen := "Expresión obligatoria de distribución de utilidades público/privado al constituirse.", funcionesAsociadas := ["contratoEconomiaMixtaValidoArt314"] }
  , { unidadId := "art-315", categoria := .regla_derrotable, resumen := "Exoneraciones tributarias de economía mixta con exclusión de impuestos de LRTI.", funcionesAsociadas := ["exoneracionTributariaMixtaAplicaArt315"] }
  , { unidadId := "art-316", categoria := .regla_determinista, resumen := "Compra de aporte estatal por sector privado o expropiación al contado previa valorización.", funcionesAsociadas := ["transferenciaAporteMixtaValidaArt316"] }
  , { unidadId := "art-317", categoria := .regla_derrotable, resumen := "Asunción estatal en economía mixta de servicio público vencido el término (estado modulado).", funcionesAsociadas := ["estatizacionServicioPublicoVencidoArt317"] }
  , { unidadId := "art-317-innum-1", categoria := .definicion, resumen := "Naturaleza jurídica siempre mercantil de la sociedad por acciones simplificada (SAS).", funcionesAsociadas := ["esSociedadMercantilSASArt317Innum1"] }
  , { unidadId := "art-317-innum-2", categoria := .regla_derrotable, resumen := "Responsabilidad limitada en SAS salvo desestimación judicial o renuncia expresa escrita.", funcionesAsociadas := ["responsabilidadLimitadaSASArt317Innum2"] }
  , { unidadId := "art-317-innum-3", categoria := .regla_determinista, resumen := "Adquisición de personalidad jurídica distinta de SAS tras inscripción registral.", funcionesAsociadas := ["tienePersonalidadJuridicaSASArt317Innum3"] }
  , { unidadId := "art-317-innum-4", categoria := .regla_determinista, resumen := "Prohibición de inscribir o negociar acciones de SAS en mercado bursátil.", funcionesAsociadas := ["accionSASNegociableEnBolsaArt317Innum4"] }
  , { unidadId := "art-317-innum-5", categoria := .regla_determinista, resumen := "Prohibición a SAS de actividades financieras, valores, seguros o régimen especial.", funcionesAsociadas := ["objetoActividadSASPermitidoArt317Innum5"] }
  , { unidadId := "art-317-innum-6", categoria := .regla_determinista, resumen := "Creación de SAS por documento privado o vía electrónica e inscripción registral.", funcionesAsociadas := ["constitucionFormalSASValidaArt317Innum6"] }
  , { unidadId := "art-317-innum-7", categoria := .regla_derrotable, resumen := "Presunción de veracidad de declaraciones SAS y archivo por falsedad verificada.", funcionesAsociadas := ["tramiteConstitucionSASProcedeArt317Innum7"] }
  , { unidadId := "art-317-innum-8", categoria := .regla_determinista, resumen := "Requisitos mínimos del documento de constitución SAS y tenencia fiduciaria.", funcionesAsociadas := ["RequisitosConstitucionSASArt317Innum8", "documentoConstitutivoSASCompletoArt317Innum8"] }
  , { unidadId := "art-317-innum-9", categoria := .regla_mixta, resumen := "Control de legalidad, término de 10 días para subsanación y estabilidad registral SAS.", funcionesAsociadas := ["terminoSubsanacionObservacionesSASDiasArt317Innum9", "subsanacionConstitucionSASEnTerminoArt317Innum9", "revocatoriaAdministrativaInscripcionSASPermitidaArt317Innum9"] }
  , { unidadId := "art-317-innum-10", categoria := .regla_determinista, resumen := "Fecha de inscripción en Registro de Sociedades como principio de existencia de SAS.", funcionesAsociadas := ["principioExistenciaSASValidoArt317Innum10"] }
  , { unidadId := "art-317-innum-11", categoria := .regla_determinista, resumen := "Sujeción de actos societarios ulteriores SAS a solemnidades de constitución.", funcionesAsociadas := ["actoUlteriorSASValidoArt317Innum11"] }
  , { unidadId := "art-317-innum-12", categoria := .regla_determinista, resumen := "Reserva de resolución aprobatoria previa únicamente para actos enumerados.", funcionesAsociadas := ["requiereAprobacionPreviaSASArt317Innum12"] }
  , { unidadId := "art-317-innum-13", categoria := .regla_determinista, resumen := "Régimen de SAS en formación y responsabilidad solidaria e ilimitada previa a inscripción.", funcionesAsociadas := ["responsabilidadSolidariaSASEnFormacionArt317Innum13"] }
  , { unidadId := "art-317-innum-14", categoria := .regla_determinista, resumen := "Prueba de existencia y estatuto SAS mediante certificación de la Superintendencia.", funcionesAsociadas := ["pruebaExistenciaSASValidaArt317Innum14"] }
  , { unidadId := "art-317-innum-15", categoria := .regla_determinista, resumen := "Plazo máximo de 24 meses para el pago del capital en numerario de SAS.", funcionesAsociadas := ["plazoMaxPagoCapitalSASMesesArt317Innum15", "plazoPagoCapitalSASValidoArt317Innum15"] }
  , { unidadId := "art-317-innum-16", categoria := .regla_determinista, resumen := "Depósito en cuenta bancaria de aportes en numerario por pagar en máximo 24 meses.", funcionesAsociadas := ["plazoMaxDepositoCuentaSASMesesArt317Innum16", "depositoAporteNumerarioSASValidoArt317Innum16"] }
  , { unidadId := "art-317-innum-17", categoria := .regla_determinista, resumen := "Valor nominal mínimo de 1 USD o múltiplos por acción SAS y ausencia de capital mínimo.", funcionesAsociadas := ["unidadNominalAccionSASDolaresArt317Innum17", "valorNominalAccionSASValidoArt317Innum17"] }
  , { unidadId := "art-317-innum-18", categoria := .regla_derrotable, resumen := "Aportes en especie SAS: integración del 100 % al suscribir y avalúo con solidaridad.", funcionesAsociadas := ["integracionAporteEspecieSASBpsArt317Innum18", "aporteEspecieSASValidoArt317Innum18"] }
  , { unidadId := "art-317-innum-19", categoria := .no_operativa, resumen := "Remisión normativa pura sobre transferencias de bienes por aportes SAS.", funcionesAsociadas := [] }
  , { unidadId := "art-317-innum-20", categoria := .regla_determinista, resumen := "Escritura pública e inscripción posterior para aportes de bienes registrables en SAS.", funcionesAsociadas := ["aporteBienRegistrableSASValidoArt317Innum20"] }
  , { unidadId := "art-317-innum-21", categoria := .regla_derrotable, resumen := "Clases de acciones nominativas SAS y consentimiento unánime de clase salvo pacto.", funcionesAsociadas := ["ClaseAccionSASArt317Innum21", "esClaseAccionSASValidaArt317Innum21", "reformaDerechosClaseSASValidaArt317Innum21"] }
  , { unidadId := "art-317-innum-22", categoria := .regla_determinista, resumen := "Aumento de capital SAS (tributación previa en cuentas patrimoniales y máximo 24 meses).", funcionesAsociadas := ["plazoMaxPagoAumentoSASMesesArt317Innum22", "aumentoCapitalSASValidoArt317Innum22"] }
  , { unidadId := "art-317-innum-23", categoria := .regla_derrotable, resumen := "Derecho de preferencia relativo en SAS con plazo supletorio de 30 días desde publicación.", funcionesAsociadas := ["plazoSupletorioPreferenciaSASDiasArt317Innum23", "derechoPreferenciaSASVigenteArt317Innum23"] }
  , { unidadId := "art-317-innum-24", categoria := .regla_determinista, resumen := "Asignación en estricta prorrata en aumentos con cuentas patrimoniales SAS.", funcionesAsociadas := ["asignacionProrrataCuentasPatrimonialesSASArt317Innum24"] }
  , { unidadId := "art-317-innum-25", categoria := .regla_derrotable, resumen := "Un voto por acción supletorio y facultad estatutaria de voto singular o múltiple.", funcionesAsociadas := ["votosPorAccionSASArt317Innum25"] }
  , { unidadId := "art-317-innum-26", categoria := .regla_determinista, resumen := "Transferencia de acciones SAS por nota de cesión e inscripción en Libro de Acciones.", funcionesAsociadas := ["transferenciaAccionesSASOponibleArt317Innum26"] }
  , { unidadId := "art-317-innum-27", categoria := .regla_determinista, resumen := "Prohibición estatutaria de transferencia de acciones SAS y mención al dorso del título.", funcionesAsociadas := ["restriccionTransferenciaSASValidaArt317Innum27"] }
  , { unidadId := "art-317-innum-28", categoria := .regla_derrotable, resumen := "Libre transmisibilidad supletoria de acciones SAS salvo pacto estatutario expreso.", funcionesAsociadas := ["requiereAutorizacionTransferenciaSASArt317Innum28"] }
  , { unidadId := "art-317-innum-29", categoria := .regla_determinista, resumen := "Nulidad relativa de negociaciones o transferencias de acciones SAS en contravención.", funcionesAsociadas := ["esNulidadRelativaTransferenciaSASArt317Innum29"] }
  , { unidadId := "art-317-innum-30", categoria := .regla_determinista, resumen := "Deber de informar cambio de control y exclusión por mitad más uno sin voto afectado.", funcionesAsociadas := ["exclusionPorCambioControlSASValidaArt317Innum30"] }
  , { unidadId := "art-317-innum-31", categoria := .regla_derrotable, resumen := "Libertad orgánica estatutaria y ejercicio de atribuciones por accionista único SAS.", funcionesAsociadas := ["accionistaUnicoEjerceRepresentacionSASArt317Innum31"] }
  , { unidadId := "art-317-innum-32", categoria := .regla_determinista, resumen := "Celebración de asamblea SAS dentro o fuera del domicilio principal cumpliendo requisitos.", funcionesAsociadas := ["lugarReunionAsambleaSASValidoArt317Innum32"] }
  , { unidadId := "art-317-innum-33", categoria := .regla_mixta, resumen := "Convocatoria electrónica SAS con al menos 5 días de anticipación y orden del día.", funcionesAsociadas := ["antelacionMinConvocatoriaSASDiasArt317Innum33", "convocatoriaAsambleaSASValidaArt317Innum33"] }
  , { unidadId := "art-317-innum-34", categoria := .regla_derrotable, resumen := "Derecho de inspección en SAS durante 5 días hábiles previos salvo término mayor.", funcionesAsociadas := ["diasHabilesInspeccionSASArt317Innum34", "inspeccionEstadosFinancierosSASEnPlazoArt317Innum34"] }
  , { unidadId := "art-317-innum-35", categoria := .regla_determinista, resumen := "Segunda convocatoria SAS entre 10 y 30 días hábiles posteriores a la primera reunión.", funcionesAsociadas := ["minDiasHabilesSegundaConvSASArt317Innum35", "maxDiasHabilesSegundaConvSASArt317Innum35", "fechaSegundaConvocatoriaSASValidaArt317Innum35"] }
  , { unidadId := "art-317-innum-36", categoria := .regla_derrotable, resumen := "Renuncia escrita a convocatoria o inspección y convalidación por asistencia tácita.", funcionesAsociadas := ["faltaConvocatoriaSASSubsanadaArt317Innum36"] }
  , { unidadId := "art-317-innum-37", categoria := .regla_derrotable, resumen := "Quórum de instalación (50 % / presentes) y mayoría decisoria (mitad más uno) en SAS.", funcionesAsociadas := ["quorumInstalacionAsambleaSASValidoArt317Innum37", "resolucionAsambleaSASValidaArt317Innum37"] }
  , { unidadId := "art-317-innum-38", categoria := .regla_derrotable, resumen := "Presidencia supletoria de la asamblea SAS por el representante legal.", funcionesAsociadas := ["presidenciaAsambleaSASValidaArt317Innum38"] }
  , { unidadId := "art-317-innum-39", categoria := .regla_determinista, resumen := "Validez de asambleas telemáticas SAS verificando presencia virtual, quórum y voto.", funcionesAsociadas := ["asambleaTelematicaSASValidaArt317Innum39"] }
  , { unidadId := "art-317-innum-40", categoria := .regla_determinista, resumen := "Asiento de actas SAS en 30 días y firmas obligatorias de presidente y secretario.", funcionesAsociadas := ["plazoAsientoActaSASDiasArt317Innum40", "actaAsambleaSASValidaArt317Innum40"] }
  , { unidadId := "art-317-innum-41", categoria := .regla_determinista, resumen := "Asamblea universal SAS (100 % capital, unanimidad, correos en telemática o firmas en física).", funcionesAsociadas := ["asambleaUniversalSASValidaArt317Innum41"] }
  , { unidadId := "art-317-innum-42", categoria := .regla_determinista, resumen := "Oponibilidad de acuerdos de accionistas SAS depositados y respuesta en 5 días comunes.", funcionesAsociadas := ["plazoRespuestaAclaracionAcuerdoSASDiasArt317Innum42", "acuerdoAccionistasSASOponibleArt317Innum42", "respuestaAclaracionAcuerdoSASEnPlazoArt317Innum42"] }
  , { unidadId := "art-317-innum-43", categoria := .regla_derrotable, resumen := "Carácter facultativo de la junta directiva en SAS salvo estipulación estatutaria.", funcionesAsociadas := ["requiereJuntaDirectivaSASArt317Innum43"] }
  , { unidadId := "art-317-innum-44", categoria := .regla_determinista, resumen := "Inscripción de nombramiento de representante legal SAS dentro de 30 días.", funcionesAsociadas := ["plazoInscripcionNombramientoSASDiasArt317Innum44", "nombramientoRepLegalSASVigenteArt317Innum44"] }
  , { unidadId := "art-317-innum-45", categoria := .regla_determinista, resumen := "Control formal de legalidad y estabilidad registral del nombramiento SAS.", funcionesAsociadas := ["estabilidadNombramientoSASArt317Innum45"] }
  , { unidadId := "art-317-innum-46", categoria := .regla_mixta, resumen := "Remoción ad nutum del representante legal SAS (30 días reemplazo, multa hasta 3 SBU/mes).", funcionesAsociadas := ["plazoInscripcionReemplazoSASDiasArt317Innum46", "topeMultaMensualRetardoReemplazoSAS_SBUArt317Innum46", "remocionYReemplazoRepLegalSASValidoArt317Innum46", "multaRetardoReemplazoSASValidaArt317Innum46"] }
  , { unidadId := "art-317-innum-47", categoria := .regla_mixta, resumen := "Renuncia de representante legal SAS (15 días sin acta y cese a los 30 días en admin. único).", funcionesAsociadas := ["plazoAsambleaRenunciaSASDiasArt317Innum47", "plazoCeseAdminUnicoRenunciaSASDiasArt317Innum47", "inscripcionRenunciaSinActaSASProcedeArt317Innum47", "ceseFuncionesAdminUnicoRenuncianteSASArt317Innum47"] }
  , { unidadId := "art-317-innum-48", categoria := .regla_determinista, resumen := "Solicitud de convocatoria a Superintendencia por cualquier accionista ante acefalía SAS.", funcionesAsociadas := ["solicitudConvocatoriaAcefaliaSASProcedeArt317Innum48"] }
  , { unidadId := "art-317-innum-49", categoria := .regla_determinista, resumen := "Equiparación de responsabilidad de administradores designados y administradores de hecho en SAS.", funcionesAsociadas := ["respondeComoAdministradorSASArt317Innum49"] }
  , { unidadId := "art-317-innum-50", categoria := .regla_mixta, resumen := "Prohibición de autocontratación en SAS (4to/2do grado, 51 %) y 8 excepciones taxativas.", funcionesAsociadas := ["ExcepcionAutocontratacionSASArt317Innum50", "maxGradoConsangRelacionadoSASArt317Innum50", "maxGradoAfinRelacionadoSASArt317Innum50", "umbralParticipacionRelevanteSASBpsArt317Innum50", "esOperacionIndirectaPresuntaSASArt317Innum50", "contratacionAdminConSASPermitidaArt317Innum50"] }
  , { unidadId := "art-317-innum-51", categoria := .regla_determinista, resumen := "Comisión de vigilancia facultativa de 3 miembros en la SAS.", funcionesAsociadas := ["miembrosComisionVigilanciaSASArt317Innum51", "comisionVigilanciaSASValidaArt317Innum51"] }
  ]

-- ============================================================================
-- 6. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_lc_b4_prescripcion_responsabilidad_5_anios_art272_2 :
    ∀ (b : Bool) (a : Anios),
      a.valor > 5 →
      accionResponsabilidadSocietariaEnPlazoArt272_2 b a = false := by
  intro b a ha
  unfold accionResponsabilidadSocietariaEnPlazoArt272_2 plazoPrescripcionAccionResponsabilidadAniosArt272_2
  have hf : decide (a.valor ≤ 5) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_lc_b4_accion_sas_prohibida_en_bolsa_art317_innum4 :
    accionSASNegociableEnBolsaArt317Innum4 true = false := by
  rfl

theorem thm_lc_b4_nunca_niega_info_por_falta_confidencialidad_art292 :
    ∀ (c : Bool), puedeNegarAccesoPorFaltaConfidencialidadArt292 c = false := by
  intro c
  rfl

theorem thm_lc_b4_sasl_siempre_mercantil_art317_innum1 :
    ∀ (act : Bool), esSociedadMercantilSASArt317Innum1 act = true := by
  intro act
  rfl

theorem thm_lc_b4_exoneracion_prohibida_en_mercado_valores_o_financieras_art272_14 :
    ∀ (ap b d l r p : Bool),
      exoneracionResponsabilidadAdminValidaArt272_14 true false ap b d l r p = false ∧
      exoneracionResponsabilidadAdminValidaArt272_14 false true ap b d l r p = false := by
  intro ap b d l r p
  unfold exoneracionResponsabilidadAdminValidaArt272_14
  simp

theorem thm_lc_b4_comanditario_no_usa_firma_social_art307 :
    actuacionComanditarioValidaArt307 true = false := by
  rfl

theorem thm_lc_b4_segundo_llamado_sas_acotado_10_a_30_dias_art317_innum35 :
    ∀ (d : Dias),
      fechaSegundaConvocatoriaSASValidaArt317Innum35 d = true →
      10 ≤ d.valor ∧ d.valor ≤ 30 := by
  intro d hd
  unfold fechaSegundaConvocatoriaSASValidaArt317Innum35
    minDiasHabilesSegundaConvSASArt317Innum35 maxDiasHabilesSegundaConvSASArt317Innum35 at hd
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
  exact hd

-- ============================================================================
-- 7. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    presidenteDirectorioValidoArt271_1 true false = true ∧
    presidenteDirectorioValidoArt271_1 true true = false ∧
    designacionDirectorIndepSegundaConvArt271_2 true 10000 1499 = false ∧
    designacionDirectorIndepSegundaConvArt271_2 true 10000 1500 = true ∧
    designacionDirectorIndepSegundaConvArt271_2 true 10000 1501 = true ∧
    juntaPuedeSustituirDirectorioArt271_2 true = true ∧
    juntaPuedeSustituirDirectorioArt271_2 false = false ∧
    debeReportarParticipacionDirectorArt271_3 true true ⟨499⟩ = false ∧
    debeReportarParticipacionDirectorArt271_3 true true ⟨500⟩ = true ∧
    debeReportarParticipacionDirectorArt271_3 true true ⟨501⟩ = true ∧
    informeAnualDirectorioCompletoArt271_3 true true true true true true = true ∧
    informeAnualDirectorioCompletoArt271_3 true true true true false true = false ∧
    accionSocialResponsabilidadProcedeArt272 true false ⟨0⟩ true = false ∧
    accionSocialResponsabilidadProcedeArt272 true false ⟨1⟩ true = true ∧
    accionSocialResponsabilidadProcedeArt272 true false ⟨2⟩ true = true ∧
    transaccionOMediacionValidaArt272 false = true ∧
    transaccionOMediacionValidaArt272 true = false ∧
    accionDerivadaContraAccionistaProcedeArt272_1 true true ⟨0⟩ = false ∧
    accionDerivadaContraAccionistaProcedeArt272_1 true true ⟨1⟩ = true ∧
    accionDerivadaContraAccionistaProcedeArt272_1 true true ⟨2⟩ = true ∧
    accionResponsabilidadSocietariaEnPlazoArt272_2 true ⟨4⟩ = true ∧
    accionResponsabilidadSocietariaEnPlazoArt272_2 true ⟨5⟩ = true ∧
    accionResponsabilidadSocietariaEnPlazoArt272_2 true ⟨6⟩ = false ∧
    legitimadoAccionDerivadaArt272_3 false true = true ∧
    desplazamientoCargaPruebaProcedeArt272_3 true true true = true ∧
    procedeLitispendenciaAccionDerivadaArt272_4 true true = true ∧
    procesoSocietarioEnProcedimientoSumarioArt272_5 false = true ∧
    compatibilidadOtrasAccionesSocietariasArt272_6 true = true ∧
    accionIndividualPerjuicioDirectoProcedeArt272_7 true false true = true := by
  decide

example :
    companiaObligadaPorAdminHechoArt272_8 false = true ∧
    accionDerivadaAbusoVotoProcedeArt272_8 true ⟨0⟩ true = false ∧
    accionDerivadaAbusoVotoProcedeArt272_8 true ⟨1⟩ true = true ∧
    accionDerivadaAbusoVotoProcedeArt272_8 true ⟨2⟩ true = true ∧
    multaTemeridadEnTopeCentavosArt272_9 true false ⟨10000⟩ ⟨46000⟩ ⟨499⟩ = true ∧
    multaTemeridadEnTopeCentavosArt272_9 true false ⟨10000⟩ ⟨46000⟩ ⟨500⟩ = true ∧
    multaTemeridadEnTopeCentavosArt272_9 true false ⟨10000⟩ ⟨46000⟩ ⟨501⟩ = false ∧
    multaTemeridadEnTopeCentavosArt272_9 true true ⟨0⟩ ⟨100⟩ ⟨1199⟩ = true ∧
    multaTemeridadEnTopeCentavosArt272_9 true true ⟨0⟩ ⟨100⟩ ⟨1200⟩ = true ∧
    multaTemeridadEnTopeCentavosArt272_9 true true ⟨0⟩ ⟨100⟩ ⟨1201⟩ = false ∧
    subrogacionCompaniaPorGastosDefensaArt272_10 true ⟨14⟩ false = false ∧
    subrogacionCompaniaPorGastosDefensaArt272_10 true ⟨15⟩ false = false ∧
    subrogacionCompaniaPorGastosDefensaArt272_10 true ⟨16⟩ false = true ∧
    aprobacionPolizaSeguroValidaArt272_11 true false true = true ∧
    aprobacionPolizaSeguroValidaArt272_11 false true false = true ∧
    reembolsoGastosDefensaPermitidoArt272_12 true true false = true ∧
    reembolsoAccionistaDerivadoProcedeArt272_13 true true = true ∧
    exoneracionResponsabilidadAdminValidaArt272_14 false false true false false false false false = true ∧
    agenteExtranjeraResponsablePersonalArt273 false = true ∧
    regimenComisariosAplicaArt274 true = true ∧
    inhabilitadoParaComisarioArt275 false false false 0 0 false true = false ∧
    inhabilitadoParaComisarioArt275 false false false 1 0 false true = true ∧
    inhabilitadoParaComisarioArt275 false false false 4 0 false true = true ∧
    inhabilitadoParaComisarioArt275 false false false 5 0 false true = false ∧
    inhabilitadoParaComisarioArt275 false false false 0 1 false true = true ∧
    inhabilitadoParaComisarioArt275 false false false 0 2 false true = true ∧
    inhabilitadoParaComisarioArt275 false false false 0 3 false true = false ∧
    actuacionComisarioPermitidaArt280 false false false = true ∧
    legitimadoDenunciarComisariosArt284 ⟨10000⟩ ⟨1999⟩ = false ∧
    legitimadoDenunciarComisariosArt284 ⟨10000⟩ ⟨2000⟩ = true ∧
    legitimadoDenunciarComisariosArt284 ⟨10000⟩ ⟨2001⟩ = true ∧
    multaOmisionComisarioValidaArt288 true 11 = true ∧
    multaOmisionComisarioValidaArt288 true 12 = true ∧
    multaOmisionComisarioValidaArt288 true 13 = false := by
  decide

example :
    balancesElaboradosEnPlazoArt289 ⟨2⟩ true = true ∧
    balancesElaboradosEnPlazoArt289 ⟨3⟩ true = true ∧
    balancesElaboradosEnPlazoArt289 ⟨4⟩ true = false ∧
    contabilidadUbicacionEIdiomaValidosArt290 true true true false = true ∧
    informeEspecialComisariosEnPlazoArt291 ⟨14⟩ = true ∧
    informeEspecialComisariosEnPlazoArt291 ⟨15⟩ = true ∧
    informeEspecialComisariosEnPlazoArt291 ⟨16⟩ = false ∧
    accesoInfoEstadosFinancierosValidoArt292 false ⟨4⟩ true = false ∧
    accesoInfoEstadosFinancierosValidoArt292 false ⟨5⟩ true = true ∧
    accesoInfoEstadosFinancierosValidoArt292 false ⟨6⟩ true = true ∧
    accesoInfoEstadosFinancierosValidoArt292 true ⟨20⟩ true = false ∧
    accesoInfoEstadosFinancierosValidoArt292 true ⟨21⟩ true = true ∧
    accesoInfoEstadosFinancierosValidoArt292 true ⟨22⟩ true = true ∧
    puedeNegarAccesoPorFaltaConfidencialidadArt292 false = false ∧
    conformidadContableValidaArt293 true = true ∧
    principiosContablesObligatoriosArt294 true = true ∧
    formularioBalanceSuperintendenciaValidoArt295 true = true ∧
    publicacionBalanceOrdenadaValidaArt296 true true = true ∧
    pagoDividendosValidoArt298 true ⟨89⟩ false = true ∧
    pagoDividendosValidoArt298 true ⟨90⟩ false = true ∧
    pagoDividendosValidoArt298 true ⟨91⟩ false = false ∧
    accionCobroDividendosVencidosEnPlazoArt298 ⟨4⟩ = true ∧
    accionCobroDividendosVencidosEnPlazoArt298 ⟨5⟩ = true ∧
    accionCobroDividendosVencidosEnPlazoArt298 ⟨6⟩ = false ∧
    solicitudPeritajeBalanceEnPlazoArt299 ⟨0⟩ = true ∧
    solicitudPeritajeBalanceEnPlazoArt299 ⟨1⟩ = true ∧
    solicitudPeritajeBalanceEnPlazoArt299 ⟨2⟩ = false ∧
    rectificacionBalancesEnPlazoArt300 ⟨29⟩ false = true ∧
    rectificacionBalancesEnPlazoArt300 ⟨30⟩ false = true ∧
    rectificacionBalancesEnPlazoArt300 ⟨31⟩ false = false ∧
    aplicaSeccionSASectorPublicoArt300Innum1 true true = true := by
  decide

example :
    constitucionComanditaAccionesValidaArt301 ⟨10000⟩ ⟨999⟩ true true = false ∧
    constitucionComanditaAccionesValidaArt301 ⟨10000⟩ ⟨1000⟩ true true = true ∧
    constitucionComanditaAccionesValidaArt301 ⟨10000⟩ ⟨1001⟩ true true = true ∧
    disuelvePorExclusionComanditadoArt302 false = false ∧
    razonSocialComanditaAccionesValidaArt303 true true = true ∧
    participacionAdicionalAdminComanditadoCentavosArt304 false ⟨0⟩ ⟨10000⟩ = ⟨2500⟩ ∧
    procedeExclusionComanditaArt305 .moraEnPagoCuotaSocial false = true ∧
    ejerceVetoComanditadosArt306 0 0 = false ∧
    ejerceVetoComanditadosArt306 1 0 = false ∧
    ejerceVetoComanditadosArt306 1 1 = true ∧
    ejerceVetoComanditadosArt306 2 1 = false ∧
    ejerceVetoComanditadosArt306 2 2 = true ∧
    ejerceVetoComanditadosArt306 3 1 = false ∧
    ejerceVetoComanditadosArt306 3 2 = true ∧
    actuacionComanditarioValidaArt307 false = true ∧
    procedeExclusionComanditariaExtranjeraArt307 true ⟨1⟩ true = false ∧
    procedeExclusionComanditariaExtranjeraArt307 true ⟨2⟩ true = true ∧
    procedeExclusionComanditariaExtranjeraArt307 true ⟨3⟩ true = true ∧
    constitucionEconomiaMixtaValidaArt308 true true = true ∧
    objetoEconomiaMixtaValidoArt309 false false true = true ∧
    esModalidadAportePublicoValidaArt310 .concesionServicioPublicoTiempoDeterminado = true ∧
    aplicaNormaSAAEconomiaMixtaArt311 false = true ∧
    presidenteDirectorioMixtaValidoArt312 ⟨10000⟩ ⟨4999⟩ false true = true ∧
    presidenteDirectorioMixtaValidoArt312 ⟨10000⟩ ⟨5000⟩ false true = true ∧
    presidenteDirectorioMixtaValidoArt312 ⟨10000⟩ ⟨5001⟩ false true = false ∧
    presidenteDirectorioMixtaValidoArt312 ⟨10000⟩ ⟨5001⟩ true true = true ∧
    contratoEconomiaMixtaValidoArt314 true = true ∧
    exoneracionTributariaMixtaAplicaArt315 false true = true ∧
    transferenciaAporteMixtaValidaArt316 true true true = true ∧
    estatizacionServicioPublicoVencidoArt317 true true true = true := by
  decide

example :
    esSociedadMercantilSASArt317Innum1 false = true ∧
    responsabilidadLimitadaSASArt317Innum2 false false = true ∧
    tienePersonalidadJuridicaSASArt317Innum3 true = true ∧
    accionSASNegociableEnBolsaArt317Innum4 true = false ∧
    objetoActividadSASPermitidoArt317Innum5 false false false false = true ∧
    constitucionFormalSASValidaArt317Innum6 true true true = true ∧
    tramiteConstitucionSASProcedeArt317Innum7 true = true ∧
    documentoConstitutivoSASCompletoArt317Innum8 ⟨true, true, true, true, true, true, true, true, true, true⟩ = true ∧
    subsanacionConstitucionSASEnTerminoArt317Innum9 ⟨9⟩ true = true ∧
    subsanacionConstitucionSASEnTerminoArt317Innum9 ⟨10⟩ true = true ∧
    subsanacionConstitucionSASEnTerminoArt317Innum9 ⟨11⟩ true = false ∧
    revocatoriaAdministrativaInscripcionSASPermitidaArt317Innum9 false false = false ∧
    principioExistenciaSASValidoArt317Innum10 ⟨2025, 1, 10⟩ ⟨2025, 1, 10⟩ = true ∧
    actoUlteriorSASValidoArt317Innum11 true = true ∧
    requiereAprobacionPreviaSASArt317Innum12 true = true ∧
    responsabilidadSolidariaSASEnFormacionArt317Innum13 false true = true ∧
    pruebaExistenciaSASValidaArt317Innum14 true = true ∧
    plazoPagoCapitalSASValidoArt317Innum15 ⟨23⟩ = true ∧
    plazoPagoCapitalSASValidoArt317Innum15 ⟨24⟩ = true ∧
    plazoPagoCapitalSASValidoArt317Innum15 ⟨25⟩ = false ∧
    depositoAporteNumerarioSASValidoArt317Innum16 true ⟨23⟩ = true ∧
    depositoAporteNumerarioSASValidoArt317Innum16 true ⟨24⟩ = true ∧
    depositoAporteNumerarioSASValidoArt317Innum16 true ⟨25⟩ = false ∧
    valorNominalAccionSASValidoArt317Innum17 ⟨0⟩ = false ∧
    valorNominalAccionSASValidoArt317Innum17 ⟨1⟩ = true ∧
    valorNominalAccionSASValidoArt317Innum17 ⟨2⟩ = true ∧
    aporteEspecieSASValidoArt317Innum18 ⟨9999⟩ true false = false ∧
    aporteEspecieSASValidoArt317Innum18 ⟨10000⟩ true false = true ∧
    aporteEspecieSASValidoArt317Innum18 ⟨10001⟩ true false = false ∧
    aporteBienRegistrableSASValidoArt317Innum20 true true true = true ∧
    esClaseAccionSASValidaArt317Innum21 .preferida = true ∧
    reformaDerechosClaseSASValidaArt317Innum21 true false = true ∧
    aumentoCapitalSASValidoArt317Innum22 true true ⟨23⟩ = true ∧
    aumentoCapitalSASValidoArt317Innum22 true true ⟨24⟩ = true ∧
    aumentoCapitalSASValidoArt317Innum22 true true ⟨25⟩ = false ∧
    derechoPreferenciaSASVigenteArt317Innum23 false false false ⟨29⟩ = true ∧
    derechoPreferenciaSASVigenteArt317Innum23 false false false ⟨30⟩ = true ∧
    derechoPreferenciaSASVigenteArt317Innum23 false false false ⟨31⟩ = false := by
  decide

example :
    asignacionProrrataCuentasPatrimonialesSASArt317Innum24 true = true ∧
    votosPorAccionSASArt317Innum25 10 3 true = 30 ∧
    transferenciaAccionesSASOponibleArt317Innum26 true true = true ∧
    restriccionTransferenciaSASValidaArt317Innum27 true true = true ∧
    requiereAutorizacionTransferenciaSASArt317Innum28 false = false ∧
    esNulidadRelativaTransferenciaSASArt317Innum29 true = true ∧
    exclusionPorCambioControlSASValidaArt317Innum30 true 0 0 = false ∧
    exclusionPorCambioControlSASValidaArt317Innum30 true 1 0 = false ∧
    exclusionPorCambioControlSASValidaArt317Innum30 true 1 1 = true ∧
    exclusionPorCambioControlSASValidaArt317Innum30 true 2 1 = false ∧
    exclusionPorCambioControlSASValidaArt317Innum30 true 2 2 = true ∧
    accionistaUnicoEjerceRepresentacionSASArt317Innum31 true false = true ∧
    lugarReunionAsambleaSASValidoArt317Innum32 false true = true ∧
    convocatoriaAsambleaSASValidaArt317Innum33 ⟨4⟩ true false = false ∧
    convocatoriaAsambleaSASValidaArt317Innum33 ⟨5⟩ true false = true ∧
    convocatoriaAsambleaSASValidaArt317Innum33 ⟨6⟩ true false = true ∧
    inspeccionEstadosFinancierosSASEnPlazoArt317Innum34 ⟨4⟩ = false ∧
    inspeccionEstadosFinancierosSASEnPlazoArt317Innum34 ⟨5⟩ = true ∧
    inspeccionEstadosFinancierosSASEnPlazoArt317Innum34 ⟨6⟩ = true ∧
    fechaSegundaConvocatoriaSASValidaArt317Innum35 ⟨9⟩ = false ∧
    fechaSegundaConvocatoriaSASValidaArt317Innum35 ⟨10⟩ = true ∧
    fechaSegundaConvocatoriaSASValidaArt317Innum35 ⟨11⟩ = true ∧
    fechaSegundaConvocatoriaSASValidaArt317Innum35 ⟨29⟩ = true ∧
    fechaSegundaConvocatoriaSASValidaArt317Innum35 ⟨30⟩ = true ∧
    fechaSegundaConvocatoriaSASValidaArt317Innum35 ⟨31⟩ = false ∧
    faltaConvocatoriaSASSubsanadaArt317Innum36 false true = true ∧
    quorumInstalacionAsambleaSASValidoArt317Innum37 true 10 4 = false ∧
    quorumInstalacionAsambleaSASValidoArt317Innum37 true 10 5 = true ∧
    quorumInstalacionAsambleaSASValidoArt317Innum37 false 10 0 = false ∧
    quorumInstalacionAsambleaSASValidoArt317Innum37 false 10 1 = true ∧
    quorumInstalacionAsambleaSASValidoArt317Innum37 false 10 2 = true ∧
    resolucionAsambleaSASValidaArt317Innum37 0 0 = false ∧
    resolucionAsambleaSASValidaArt317Innum37 1 0 = false ∧
    resolucionAsambleaSASValidaArt317Innum37 1 1 = true ∧
    resolucionAsambleaSASValidaArt317Innum37 2 1 = false ∧
    resolucionAsambleaSASValidaArt317Innum37 2 2 = true := by
  decide

example :
    presidenciaAsambleaSASValidaArt317Innum38 true false = true ∧
    asambleaTelematicaSASValidaArt317Innum39 true true true = true ∧
    actaAsambleaSASValidaArt317Innum40 ⟨29⟩ true true = true ∧
    actaAsambleaSASValidaArt317Innum40 ⟨30⟩ true true = true ∧
    actaAsambleaSASValidaArt317Innum40 ⟨31⟩ true true = false ∧
    asambleaUniversalSASValidaArt317Innum41 true true true true false false = true ∧
    acuerdoAccionistasSASOponibleArt317Innum42 true true = true ∧
    respuestaAclaracionAcuerdoSASEnPlazoArt317Innum42 ⟨4⟩ = true ∧
    respuestaAclaracionAcuerdoSASEnPlazoArt317Innum42 ⟨5⟩ = true ∧
    respuestaAclaracionAcuerdoSASEnPlazoArt317Innum42 ⟨6⟩ = false ∧
    requiereJuntaDirectivaSASArt317Innum43 false = false ∧
    nombramientoRepLegalSASVigenteArt317Innum44 true ⟨29⟩ = true ∧
    nombramientoRepLegalSASVigenteArt317Innum44 true ⟨30⟩ = true ∧
    nombramientoRepLegalSASVigenteArt317Innum44 true ⟨31⟩ = false ∧
    estabilidadNombramientoSASArt317Innum45 true false = true ∧
    remocionYReemplazoRepLegalSASValidoArt317Innum46 true true ⟨29⟩ = true ∧
    remocionYReemplazoRepLegalSASValidoArt317Innum46 true true ⟨30⟩ = true ∧
    remocionYReemplazoRepLegalSASValidoArt317Innum46 true true ⟨31⟩ = false ∧
    multaRetardoReemplazoSASValidaArt317Innum46 ⟨2⟩ ⟨5⟩ = true ∧
    multaRetardoReemplazoSASValidaArt317Innum46 ⟨2⟩ ⟨6⟩ = true ∧
    multaRetardoReemplazoSASValidaArt317Innum46 ⟨2⟩ ⟨7⟩ = false ∧
    inscripcionRenunciaSinActaSASProcedeArt317Innum47 ⟨14⟩ true = false ∧
    inscripcionRenunciaSinActaSASProcedeArt317Innum47 ⟨15⟩ true = false ∧
    inscripcionRenunciaSinActaSASProcedeArt317Innum47 ⟨16⟩ true = true ∧
    ceseFuncionesAdminUnicoRenuncianteSASArt317Innum47 false ⟨29⟩ = false ∧
    ceseFuncionesAdminUnicoRenuncianteSASArt317Innum47 false ⟨30⟩ = true ∧
    ceseFuncionesAdminUnicoRenuncianteSASArt317Innum47 false ⟨31⟩ = true ∧
    solicitudConvocatoriaAcefaliaSASProcedeArt317Innum48 true true = true ∧
    respondeComoAdministradorSASArt317Innum49 false true = true ∧
    esOperacionIndirectaPresuntaSASArt317Innum50 false 0 0 ⟨5099⟩ false = false ∧
    esOperacionIndirectaPresuntaSASArt317Innum50 false 1 0 ⟨0⟩ false = true ∧
    esOperacionIndirectaPresuntaSASArt317Innum50 false 4 0 ⟨0⟩ false = true ∧
    esOperacionIndirectaPresuntaSASArt317Innum50 false 5 0 ⟨0⟩ false = false ∧
    esOperacionIndirectaPresuntaSASArt317Innum50 false 0 1 ⟨0⟩ false = true ∧
    esOperacionIndirectaPresuntaSASArt317Innum50 false 0 2 ⟨0⟩ false = true ∧
    esOperacionIndirectaPresuntaSASArt317Innum50 false 0 3 ⟨0⟩ false = false ∧
    esOperacionIndirectaPresuntaSASArt317Innum50 false 0 0 ⟨5100⟩ false = true ∧
    esOperacionIndirectaPresuntaSASArt317Innum50 false 0 0 ⟨5101⟩ false = true ∧
    contratacionAdminConSASPermitidaArt317Innum50 true .ningunaExcepcion = false ∧
    contratacionAdminConSASPermitidaArt317Innum50 true .mutuoSinInteresesODeposito = true ∧
    comisionVigilanciaSASValidaArt317Innum51 2 = false ∧
    comisionVigilanciaSASValidaArt317Innum51 3 = true ∧
    comisionVigilanciaSASValidaArt317Innum51 4 = false := by
  decide

end LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque04
