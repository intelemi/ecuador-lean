import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COMF.Bloque01

Formalización granular en Lean 4.36.0 puro (sin Mathlib) del
**Código Orgánico Monetario y Financiero (COMF)**, Bloque 01
(Arts. 2 a 91 asignados, `99` unidades normativas).

- Norma: `codigo-organico-monetario-y-financiero`
- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COMF.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-monetario-y-financiero"
def codigoPadre : String := "COMF"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-4", "art-5", "art-6", "art-6-innum-1", "art-7", "art-8"
  , "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16"
  , "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24"
  , "art-25", "art-25-1", "art-25-3", "art-26", "art-26-1", "art-27", "art-27-1"
  , "art-28", "art-29", "art-30", "art-30-1", "art-31", "art-32", "art-33", "art-34"
  , "art-35", "art-36-1", "art-36-2", "art-36-3", "art-37", "art-38", "art-39"
  , "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47"
  , "art-49", "art-50", "art-51", "art-53", "art-53-1", "art-55", "art-55-1"
  , "art-55-2", "art-56", "art-56-1", "art-57", "art-57-1", "art-57-2", "art-57-3"
  , "art-59", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67"
  , "art-68", "art-69", "art-70", "art-71", "art-72", "art-74", "art-75", "art-76"
  , "art-77", "art-78", "art-79", "art-80", "art-81", "art-82", "art-83", "art-84"
  , "art-85", "art-86", "art-87", "art-88", "art-89", "art-90", "art-91"
  ]

-- ============================================================================
-- 1. Constantes de dominio jurídico (plazos, quórums, umbrales, montos)
-- ============================================================================

def gradoConsanguinidadMaxArt7 : Nat := 4
def gradoConsanguinidadSuperArt7 : Nat := 3
def gradoAfinidadMaxArt7 : Nat := 2
def umbralActivosSFNBpsArt7 : PuntosBase := ⟨300⟩
def umbralCapitalPatrimonialBpsArt7 : PuntosBase := ⟨100⟩
def umbralPatrimonialSBUArt7 : SBU := ⟨1000⟩

def plazoPuertaGiratoriaAniosArt8 : Anios := ⟨1⟩
def periodicidadPublicacionCreditosMesesArt8 : Meses := ⟨3⟩

def totalMiembrosJuntaArt13 : Nat := 5
def periodoMiembrosJuntaAniosArt13 : Anios := ⟨4⟩
def terminoAsambleaDesignacionDiasArt13 : Dias := ⟨15⟩
def maxReeleccionesJuntaArt13 : Nat := 1
def permanenciaRenunciaMesesArt13 : Meses := ⟨1⟩
def periodoPresidenteJuntaAniosArt13 : Anios := ⟨2⟩

def expProfesionalMinJuntaAniosArt14 : Anios := ⟨10⟩
def maxCatedraAcreditableAniosArt14 : Anios := ⟨4⟩
def ventanaNoAfiliacionPoliticaMesesArt14 : Meses := ⟨12⟩
def ventanaPropiedadAnteriorAniosArt14 : Anios := ⟨5⟩
def umbralPropiedadAnteriorBpsArt14 : PuntosBase := ⟨600⟩
def umbralPropiedadAnteriorSBUArt14 : SBU := ⟨25⟩
def ventanaCargoDirectivoAnteriorMesesArt14 : Meses := ⟨24⟩
def maxPensionesAdeudadasArt14 : Nat := 2

def inasistenciasConsecutivasRemocionArt15 : Nat := 3
def inasistenciasAnualesRemocionArt15 : Nat := 5

def quorumInstalacionJuntaArt22 : Nat := 3
def quorumVotosResJuntaArt22 : Nat := 3
def maxDiasPublicacionWebUrgenteArt24 : Dias := ⟨2⟩

def capitalMinimoBCEDolaresArt29 : DolaresUSD := ⟨100000000⟩
def plazoJuntaPerdidasBCEDiasArt29 : Dias := ⟨30⟩
def plazoMEFTransferenciaBCEDiasArt29 : Dias := ⟨60⟩

def plazoDestinoUtilidadesBCEDiasArt30_1 : Dias := ⟨30⟩
def aporteMinimoReservaGeneralBpsArt30_1 : PuntosBase := ⟨3000⟩
def topeReservaGeneralBpsCapitalArt30_1 : PuntosBase := ⟨50000⟩

def plazoPresentacionEstadosAnualesMesesArt31 : Meses := ⟨3⟩
def plazoPublicacionEstadosAnualesDiasArt31 : Dias := ⟨30⟩
def plazoPublicacionEstadosMensualesDiasArt31 : Dias := ⟨15⟩
def plazoInformeEconomiaMesesArt32 : Meses := ⟨4⟩
def mesLimitePresupuestoBCEArt34 : Nat := 11
def diasAntelacionProformaBCEArt34 : Dias := ⟨15⟩

def periodoGerenteGeneralBCEAniosArt50 : Anios := ⟨4⟩
def periodoMinAuditorExternoAniosArt57_1 : Anios := ⟨3⟩
def miembrosComiteAuditoriaArt57_2 : Nat := 3
def miembrosJuntaEnComiteAuditoriaArt57_2 : Nat := 1
def expertosContablesComiteArt57_2 : Nat := 2
def escalaMinRemuneracionComiteArt57_2 : Nat := 5

def expMinDirectorAuditoriaAniosArt57_3 : Anios := ⟨10⟩
def periodoDirectorAuditoriaAniosArt57_3 : Anios := ⟨5⟩
def expMinSuperintendenteBancosAniosArt68 : Anios := ⟨10⟩
def plazoCeseReservaLiquidacionAniosArt72 : Anios := ⟨1⟩

def plazoReglaMenorCostoDiasArt80 : Dias := ⟨10⟩
def maxGraciaInversionCOSEDEAniosArt80 : Anios := ⟨2⟩
def maxPlazoInversionCOSEDEAniosArt80 : Anios := ⟨20⟩
def topeExencionCobroCOSEDEDolaresArt80 : DolaresUSD := ⟨5000⟩
def miembrosPlenosDirectorioCOSEDEArt83 : Nat := 3
def delegadosLiquidezCOSEDEArt83 : Nat := 2
def expMinDelegadoCOSEDEAniosArt84 : Anios := ⟨5⟩
def frecuenciaReunionDirectorioCOSEDEMesesArt86 : Meses := ⟨2⟩
def expMinGerenteCOSEDEAniosArt88 : Anios := ⟨5⟩

-- ============================================================================
-- 2. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive SectorSistemaMonetarioFinancieroArt6 where
  | formulacionPoliticaYRegulacion
  | implementacionSupervisionYControl
  | seguridadFinanciera
  | entidadPublicaFinanciera
  | entidadPrivadaFinanciera
  | entidadPopularYSolidaria
  | entidadValoresOSeguros
  | personaAjenaSinActividad
  deriving DecidableEq, Repr, BEq

inductive CargoReguladorArt7 where
  | miembroJPRFM
  | miembroDirectorioCOSEDE
  | superintendenteControl
  | servidorPublicoRegulacionControl
  deriving DecidableEq, Repr, BEq

inductive EntidadCoactivaArt10 where
  | superintendencia
  | cosede
  | bancoCentralEcuador
  | entidadSectorFinancieroPublico
  | entidadPrivadaNoAutorizada
  deriving DecidableEq, Repr, BEq

inductive EstadoDesignacionJuntaArt13 where
  | designadoPorAsamblea
  | designadoPorSilencioPositivo
  | pendienteEnTermino
  | rechazado
  deriving DecidableEq, Repr, BEq

inductive CausalRemocionJuntaArt15 where
  | incumplimientoRequisitos
  | incumplimientoFuncionesOEtica
  | inasistenciaInjustificada
  | conflictoInteresesEjercicio
  | incapacidadPermanenteDeclarada
  | sentenciaEjecutoriadaPrivativaLibertad
  | otraCausaNoTaxativa
  deriving DecidableEq, Repr, BEq

inductive OrigenResultadoBCEArt30 where
  | utilidadOperativaRealizada
  | gananciaRevalorizacionNoRealizada
  | gananciaRevalorizacionRealizadaPosterior
  | perdidaRevaluacionNoRealizada
  deriving DecidableEq, Repr, BEq

inductive TipoTitularCuentaBCEArt36_2 where
  | entidadFinancieraNacional
  | entidadSectorPublico
  | bancoOInstitucionFinancieraExtranjera
  | organismoInternacionalODonante
  | participanteMercadoValoresNoEmisor
  | emisorMercadoValores
  | personaNatural
  deriving DecidableEq, Repr, BEq

inductive EntidadSPNFArt41 where
  | enteRectorFinanzasPublicas
  | entidadSeguridadSocial
  | gobiernoAutonomoDescentralizado
  | cosede
  | otraInstitucionEmpresaSPNF
  deriving DecidableEq, Repr, BEq

inductive OperacionProhibidaBCEArt56 where
  | prestamoOAnticipoSectorPublico
  | garantiaTransaccionSectorPublico
  | condicionPreviaPrestamoTerceroSectorPublico
  | compraValoresPublicosORenovacionCanje
  | operacionContingenteComercioExteriorAutorizada
  | recapitalizacionArt29
  deriving DecidableEq, Repr, BEq

inductive ActividadOperativaBCEArt56_1 where
  | inversionAccionesOParticipaciones
  | donacionOContribucionFinanciera
  | compraBienesConAnimoLucroReventa
  | depositoOCreditoANoAutorizado
  | contribucionCapitalPagadoTercero
  | prestamoOGarantiaPersonaNaturalOJuridica
  | operacionAutorizadaDePoliticaMonetaria
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables puras y totales por artículo
-- ============================================================================

/-- Art. 5: Facultad privativa de la Función Ejecutiva para formular políticas y regulaciones
    monetaria, crediticia, cambiaria, financiera, de seguros y valores sujeta a Arts. 284 y 302 CRE y PND. -/
def facultadPrivativaPoliticaArt5 (esFuncionEjecutiva cumpleArts284y302CRE alineaPND : Bool) : Bool :=
  esFuncionEjecutiva && cumpleArts284y302CRE && alineaPND

/-- Art. 6: Integrantes del sistema monetario/financiero nacional y regímenes de valores y seguros. -/
def integraSistemaMonetarioFinancieroArt6 : SectorSistemaMonetarioFinancieroArt6 → Bool
  | .personaAjenaSinActividad => false
  | _ => true

/-- Art. 7: Evaluador de conflicto de intereses (parentesco hasta 4º consanguinidad / 2º afinidad,
    3º consanguinidad para resoluciones de superintendentes, participación > 3% SFN, y titularidad
    patrimonial >= max(1% capital, 1000 SBU); excluye votaciones de efectos generales). -/
def evaluarConflictoInteresReguladorArt7
    (cargo : CargoReguladorArt7)
    (efectoGeneral : Bool)
    (tieneInteresPatrimonialDirectoOAsesoria : Bool)
    (gradoConsang gradoAfinidad : Nat)
    (participacionActivosSFNBps : PuntosBase)
    (capitalEntidadCentavos valorTitulosCentavos valorUnSBUCentavos : Nat) : Bool :=
  if efectoGeneral then false
  else
    let umbralPatrimonial :=
      max (aplicarPuntosBase capitalEntidadCentavos umbralCapitalPatrimonialBpsArt7)
          (umbralPatrimonialSBUArt7.cantidad * valorUnSBUCentavos)
    let conflictoPatrimonial :=
      tieneInteresPatrimonialDirectoOAsesoria || (valorTitulosCentavos ≥ umbralPatrimonial)
    let conflictoParentesco :=
      match cargo with
      | .superintendenteControl =>
        let maxConsang :=
          if participacionActivosSFNBps.valor > umbralActivosSFNBpsArt7.valor
          then gradoConsanguinidadMaxArt7
          else gradoConsanguinidadSuperArt7
        (gradoConsang ≥ 1 && gradoConsang ≤ maxConsang) ||
        (gradoAfinidad ≥ 1 && gradoAfinidad ≤ gradoAfinidadMaxArt7)
      | _ =>
        (gradoConsang ≥ 1 && gradoConsang ≤ gradoConsanguinidadMaxArt7) ||
        (gradoAfinidad ≥ 1 && gradoAfinidad ≤ gradoAfinidadMaxArt7)
    conflictoPatrimonial || conflictoParentesco

/-- Art. 8: Incompatibilidades, créditos con autorización, publicación trimestral de saldos
    e impedimento de puerta giratoria de 1 año tras cese (salvo trabajadores del Código del Trabajo). -/
def evaluarInhabilidadesYPuertaGiratoriaArt8
    (sujetoCodigoTrabajo esJerarquicoSuperior : Bool)
    (tieneCargoEnEntidadRegulada autorizacionCreditoMaximaAut : Bool)
    (contrataCreditoOGarantia : Bool)
    (periodicidadPublicacionMeses : Meses)
    (aniosDesdeCese : Anios)
    (ejerceDireccionTrasCese : Bool) : Bool :=
  if tieneCargoEnEntidadRegulada then false
  else if contrataCreditoOGarantia && !sujetoCodigoTrabajo && !autorizacionCreditoMaximaAut then false
  else if periodicidadPublicacionMeses.valor > periodicidadPublicacionCreditosMesesArt8.valor then false
  else if !sujetoCodigoTrabajo && esJerarquicoSuperior && ejerceDireccionTrasCese &&
          aniosDesdeCese.valor < plazoPuertaGiratoriaAniosArt8.valor then false
  else true

/-- Art. 9: Deber de coordinación y entrega obligatoria de información trasladando sigilo y reserva. -/
def coordinacionEIntercambioInfoArt9 (solicitudPorRegulador entregaEnPlazo trasladaSigiloYReserva : Bool) : Bool :=
  solicitudPorRegulador && entregaEnPlazo && trasladaSigiloYReserva

/-- Art. 10: Entidades habilitadas para ejercer jurisdicción coactiva con título de crédito legal. -/
def entidadConJurisdiccionCoactivaArt10 (ent : EntidadCoactivaArt10) (poseeTituloCredito : Bool) : Bool :=
  match ent with
  | .entidadPrivadaNoAutorizada => false
  | _ => poseeTituloCredito

/-- Art. 11: Obligación de la Fuerza Pública de prestar auxilio inmediato ante solicitud motivada de superintendencia. -/
def auxilioFuerzaPublicaArt11 (solicitudDirectaYMotivada auxilioInmediato : Bool) : Bool :=
  solicitudDirectaYMotivada && auxilioInmediato

/-- Art. 12: Sujeción a veeduría ciudadana y control social. -/
def sujetoAControlSocialArt12 (permiteVeeduriaCiudadana : Bool) : Bool :=
  permiteVeeduriaCiudadana

/-- Art. 13: Conformación (5 miembros), designación por Asamblea o silencio positivo tras 15 días,
    período 4 años (1 reelección), renuncia con permanencia de 1 mes y presidencia de 2 años. -/
def evaluarJuntaRegulacionArt13
    (numMiembros : Nat)
    (diasTranscurridosAsamblea : Dias)
    (asambleaSePronuncioAprobando : Bool)
    (periodoAnios : Anios)
    (reeleccionesPrevias : Nat)
    (mesesPermanenciaRenuncia : Meses)
    (hayReemplazoLegal : Bool)
    (periodoPresidenteAnios : Anios)
    (ejerceOtroCargoNoDocente : Bool) : EstadoDesignacionJuntaArt13 × Bool :=
  let estado :=
    if asambleaSePronuncioAprobando then .designadoPorAsamblea
    else if diasTranscurridosAsamblea.valor > terminoAsambleaDesignacionDiasArt13.valor then .designadoPorSilencioPositivo
    else .pendienteEnTermino
  let reglaValida :=
    numMiembros == totalMiembrosJuntaArt13 &&
    periodoAnios == periodoMiembrosJuntaAniosArt13 &&
    reeleccionesPrevias ≤ maxReeleccionesJuntaArt13 &&
    (hayReemplazoLegal || mesesPermanenciaRenuncia.valor ≥ permanenciaRenunciaMesesArt13.valor) &&
    periodoPresidenteAnios == periodoPresidenteJuntaAniosArt13 &&
    !ejerceOtroCargoNoDocente
  (estado, reglaValida)

/-- Art. 14: Requisitos cuantitativos y de idoneidad para ser miembro de la JPRFM. -/
def cumpleRequisitosMiembroJuntaArt14
    (ecuatoriano cuartoNivel : Bool)
    (aniosExpDireccion aniosCatedra : Anios)
    (mesesSinAfiliacionPolitica : Meses)
    (sinConflictoInteres : Bool)
    (aniosSinPropiedadProhibida : Anios)
    (propiedadAnteriorBps : PuntosBase)
    (propiedadAnteriorSBU : SBU)
    (mesesSinCargoDirectivoAnterior : Meses)
    (liquidacionForzosaDuranteGestion interdiccionOInsolvencia sentenciaPenal moraFinanciera bienesParaisoFiscal : Bool)
    (pensionesAdeudadas : Nat)
    (declaracionJuramentadaCompleta listasLAVTF contratistaIncumplido contratoEstado funcionarioEnPosesion : Bool) : Bool :=
  let catedraComputable := min aniosCatedra.valor maxCatedraAcreditableAniosArt14.valor
  let expTotal := aniosExpDireccion.valor + catedraComputable
  let sinPropiedadProhibida :=
    aniosSinPropiedadProhibida.valor ≥ ventanaPropiedadAnteriorAniosArt14.valor ||
    (propiedadAnteriorBps.valor < umbralPropiedadAnteriorBpsArt14.valor &&
     propiedadAnteriorSBU.cantidad < umbralPropiedadAnteriorSBUArt14.cantidad)
  ecuatoriano &&
  cuartoNivel &&
  expTotal ≥ expProfesionalMinJuntaAniosArt14.valor &&
  mesesSinAfiliacionPolitica.valor ≥ ventanaNoAfiliacionPoliticaMesesArt14.valor &&
  sinConflictoInteres &&
  sinPropiedadProhibida &&
  mesesSinCargoDirectivoAnterior.valor ≥ ventanaCargoDirectivoAnteriorMesesArt14.valor &&
  !liquidacionForzosaDuranteGestion &&
  !interdiccionOInsolvencia &&
  !sentenciaPenal &&
  !moraFinanciera &&
  !bienesParaisoFiscal &&
  pensionesAdeudadas ≤ maxPensionesAdeudadasArt14 &&
  declaracionJuramentadaCompleta &&
  !listasLAVTF &&
  !contratistaIncumplido &&
  !contratoEstado &&
  !funcionarioEnPosesion

/-- Art. 15: Causales taxativas de remoción y cesación automática por sentencia privativa de libertad.
    Retorna `(procedeRemocion, cesacionAutomatica)`. -/
def causalRemocionMiembroJuntaArt15
    (causal : CausalRemocionJuntaArt15)
    (solicitudPresidenteOUnTercioAsamblea : Bool)
    (inasistenciasConsecutivas inasistenciasAnuales : Nat) : Bool × Bool :=
  match causal with
  | .otraCausaNoTaxativa => (false, false)
  | .sentenciaEjecutoriadaPrivativaLibertad => (true, true)
  | .inasistenciaInjustificada =>
    let superaUmbral :=
      inasistenciasConsecutivas ≥ inasistenciasConsecutivasRemocionArt15 ||
      inasistenciasAnuales ≥ inasistenciasAnualesRemocionArt15
    (solicitudPresidenteOUnTercioAsamblea && superaUmbral, false)
  | _ => (solicitudPresidenteOUnTercioAsamblea, false)

/-- Art. 16: Garantía de debido proceso legislativo (Sección V, Cap. VIII LOFL) en remoción. -/
def debidoProcesoRemocionJuntaArt16 (observaProcedimientoLOFL garantizaDefensa : Bool) : Bool :=
  observaProcedimientoLOFL && garantizaDefensa

/-- Art. 17: Funciones generales de la Junta (rendición de cuentas anual en primer trimestre,
    respaldo técnico-jurídico y acceso irrestricto a información). -/
def ejercicioCompetenciaGeneralJuntaArt17
    (mesRendicionCuentas : Nat)
    (respaldoInformeTecnicoYJuridico : Bool)
    (accesoSinRestriccionReserva : Bool) : Bool :=
  mesRendicionCuentas ≥ 1 && mesRendicionCuentas ≤ 3 &&
  respaldoInformeTecnicoYJuridico &&
  accesoSinRestriccionReserva

/-- Art. 18: Competencias en ámbito financiero, crisis sistémica y prohibición de estatizar deudas privadas. -/
def ejercicioCompetenciaFinancieraJuntaArt18
    (consultaMEFEnCrisis estatizaDeudasPrivadas informeEstabilidadAsamblea : Bool) : Bool :=
  consultaMEFEnCrisis && !estatizaDeudasPrivadas && informeEstabilidadAsamblea

/-- Art. 19: Competencias monetarias y facultad de suspender normas de control incompatibles. -/
def competenciaMonetariaJuntaArt19 (preservaDolarizacion suspendeNormaIncompatible : Bool) : Bool :=
  preservaDolarizacion && suspendeNormaIncompatible

/-- Art. 20: Calificación motivada de información reservada y registro por Secretaría Técnica. -/
def reservaInformacionJuntaArt20 (motivada constaFechaYPeriodoRegistro : Bool) : Bool :=
  motivada && constaFechaYPeriodoRegistro

/-- Art. 21: Integración del Consejo Consultivo (sociedad civil, productivo, SFPS y privado). -/
def integranteConsejoConsultivoArt21 (representaSociedadCivilProductivoOFinanciero : Bool) : Bool :=
  representaSociedadCivilProductivoOFinanciero

/-- Art. 22: Quórum de instalación (3/5), votos afirmativos (3), prohibición de abstención
    y prohibición de remuneración atada a utilidades o ingresos del BCE. Devuelve `(instalada, resolucionValida)`. -/
def sesionYQuorumJuntaArt22
    (presentes votosAfirmativos : Nat)
    (huboAbstencion remuneracionAtadaUtilidadesBCE : Bool) : Bool × Bool :=
  let instalada :=
    presentes ≥ quorumInstalacionJuntaArt22 &&
    presentes ≤ totalMiembrosJuntaArt13
  let resolucionValida :=
    instalada &&
    votosAfirmativos ≥ quorumVotosResJuntaArt22 &&
    votosAfirmativos ≤ presentes &&
    !huboAbstencion &&
    !remuneracionAtadaUtilidadesBCE
  (instalada, resolucionValida)

/-- Art. 23: Fuero de Corte Nacional de Justicia para actos y decisiones administrativas en ejercicio. -/
def fueroCorteNacionalArt23 (actoEnEjercicioFuncionesEspecificas : Bool) : Bool :=
  actoEnEjercicioFuncionesEspecificas

/-- Art. 24: Vigencia de resoluciones (publicación RO o inmediata con publicación web <= 2 días si no es reservada)
    y exigencia de dictamen favorable previo del MEF solo cuando afecte recursos fiscales/financiamiento/garantía. -/
def vigenciaResolucionJuntaArt24
    (publicadaRO rigeDesdeExpedicion esReservada : Bool)
    (diasPublicacionWeb : Dias)
    (afectaRecursosFiscalesOFinanciamientoOGarantia dictamenFavorableMEF : Bool) : Bool :=
  let publicidadValida :=
    if publicadaRO then true
    else if rigeDesdeExpedicion then
      esReservada || diasPublicacionWeb.valor ≤ maxDiasPublicacionWebUrgenteArt24.valor
    else false
  let dictamenValido :=
    !afectaRecursosFiscalesOFinanciamientoOGarantia || dictamenFavorableMEF
  publicidadValida && dictamenValido

/-- Art. 25: Impugnación, modificación y revocatoria conforme al COA. -/
def impugnacionActosJuntaArt25 (conformeProcedimientoCOA : Bool) : Bool :=
  conformeProcedimientoCOA

/-- Art. 25.1: Convocatoria y representación por la Presidencia de la Junta. -/
def atribucionPresidenteJuntaArt25_1 (iniciativaPropiaOMin3MiembrosOGerenteBCE : Bool) : Bool :=
  iniciativaPropiaOMin3MiembrosOGerenteBCE

/-- Art. 25.3: Emisión de informes técnico-jurídicos, análisis de impacto y fe de resoluciones por Secretaría Técnica. -/
def funcionSecretariaTecnicaJuntaArt25_3 (informeTecnicoJuridicoYAnalisisImpacto daFeResolucion : Bool) : Bool :=
  informeTecnicoJuridicoYAnalisisImpacto && daFeResolucion

/-- Art. 26: Naturaleza jurídica del BCE (no cumple funciones de banca pública; instrumentación monetaria exclusiva). -/
def naturalezaBancoCentralArt26 (esBancaPublica instrumentacionExclusiva : Bool) : Bool :=
  !esBancaPublica && instrumentacionExclusiva

/-- Art. 26.1: Capacidad operativa y administración de bienes propios, comodato o donación del BCE. -/
def capacidadOperativaBCEArt26_1 (actoNecesarioParaObjetivo : Bool) : Bool :=
  actoNecesarioParaObjetivo

/-- Art. 27.1: Autonomía institucional y decisiones exclusivamente técnicas del BCE. -/
def autonomiaDecisionesTecnicasBCEArt27_1 (motivacionExclusivamenteTecnica : Bool) : Bool :=
  motivacionExclusivamenteTecnica

/-- Art. 29: Capital mínimo del BCE (>= USD 100 millones), prohibición de reducir capital autorizado,
    pronunciamiento Junta <= 30 días y transferencia déficit por MEF <= 60 días. -/
def reglaCapitalYCoberturaPerdidasBCEArt29
    (capitalDolares : DolaresUSD)
    (reduceCapitalAutorizado : Bool)
    (hayDeficitNoCubiertoPorReserva : Bool)
    (diasPronunciamientoJunta diasTransferenciaMEF : Dias)
    (enEfectivoODeudaMercado : Bool) : Bool :=
  if reduceCapitalAutorizado then false
  else if capitalDolares.valor < capitalMinimoBCEDolaresArt29.valor then false
  else if !hayDeficitNoCubiertoPorReserva then true
  else
    diasPronunciamientoJunta.valor ≤ plazoJuntaPerdidasBCEDiasArt29.valor &&
    diasTransferenciaMEF.valor ≤ plazoMEFTransferenciaBCEDiasArt29.valor &&
    enEfectivoODeudaMercado

/-- Art. 30: Determinación de resultados distribuibles deduciendo revalorización no realizada. -/
def resultadosDistribuiblesBCEArt30 (origen : OrigenResultadoBCEArt30) (monto : Nat) : Nat :=
  match origen with
  | .utilidadOperativaRealizada => monto
  | .gananciaRevalorizacionRealizadaPosterior => monto
  | .gananciaRevalorizacionNoRealizada => 0
  | .perdidaRevaluacionNoRealizada => 0

/-- Art. 30.1: Distribución de utilidades del BCE dentro de 30 días: 1) pérdidas acumuladas,
    2) >= 30% a reserva general hasta alcanzar 500% del capital autorizado y pagado, 3) saldo al PGE. -/
def distribucionUtilidadesBCEArt30_1
    (diasDesdePublicacion : Dias)
    (utilidadDistribuible perdidasAcumuladas capitalAutorizadoPagado reservaGeneralActual : Nat)
    (aporteReservaGeneral saldoPGE otraDistribucion : Nat) : Bool :=
  if otraDistribucion > 0 then false
  else if diasDesdePublicacion.valor > plazoDestinoUtilidadesBCEDiasArt30_1.valor then false
  else
    let trasPerdidas := utilidadDistribuible - min utilidadDistribuible perdidasAcumuladas
    let metaReserva := aplicarPuntosBase capitalAutorizadoPagado topeReservaGeneralBpsCapitalArt30_1
    let faltanteReserva := metaReserva - min metaReserva reservaGeneralActual
    let aporteMinimo := min faltanteReserva (aplicarPuntosBase trasPerdidas aporteMinimoReservaGeneralBpsArt30_1)
    aporteReservaGeneral ≥ aporteMinimo &&
    aporteReservaGeneral ≤ trasPerdidas &&
    saldoPGE == trasPerdidas - aporteReservaGeneral

/-- Art. 31: Plazos de presentación (<= 3 meses) y publicación anual (<= 30 días) y mensual (<= 15 días) del BCE. -/
def plazosEstadosFinancierosBCEArt31
    (mesesPresentacionAnual : Meses)
    (diasPublicacionAnualTrasCertificacion diasPublicacionMensual : Dias)
    (auditadoExternamente : Bool) : Bool :=
  auditadoExternamente &&
  mesesPresentacionAnual.valor ≤ plazoPresentacionEstadosAnualesMesesArt31.valor &&
  diasPublicacionAnualTrasCertificacion.valor ≤ plazoPublicacionEstadosAnualesDiasArt31.valor &&
  diasPublicacionMensual.valor ≤ plazoPublicacionEstadosMensualesDiasArt31.valor

/-- Art. 32: Informe anual de economía del BCE dentro de <= 4 meses tras cierre fiscal. -/
def informeAnualEconomiaBCEArt32 (mesesDesdeCierre : Meses) (aprobadoPorJunta : Bool) : Bool :=
  aprobadoPorJunta && mesesDesdeCierre.valor ≤ plazoInformeEconomiaMesesArt32.valor

/-- Art. 33: Regla de respaldo del 100% en cascada para los cuatro sistemas del balance del BCE.
    Devuelve `(cubreS1, cubreS2, cubreS3, remanenteS4)`. -/
def reglaRespaldoCuatroSistemasBCEArt33 (reservasIntl pasivoS1 pasivoS2 pasivoS3 : Nat) :
    Bool × Bool × Bool × Nat :=
  let cubreS1 := reservasIntl ≥ pasivoS1
  let rem1 := if cubreS1 then reservasIntl - pasivoS1 else 0
  let cubreS2 := cubreS1 && rem1 ≥ pasivoS2
  let rem2 := if cubreS2 then rem1 - pasivoS2 else 0
  let cubreS3 := cubreS2 && rem2 ≥ pasivoS3
  let rem3 := if cubreS3 then rem2 - pasivoS3 else 0
  (cubreS1, cubreS2, cubreS3, rem3)

/-- Art. 34: Presupuesto anual del BCE (aprobación hasta noviembre, proforma >= 15 días antes,
    exclusión de partidas no monetarias de efectivo). -/
def presupuestoAnualBCEArt34
    (mesAprobacion : Nat)
    (diasAntelacionProforma : Dias)
    (excluyePartidasNoMonetarias : Bool) : Bool :=
  mesAprobacion ≥ 1 && mesAprobacion ≤ mesLimitePresupuestoBCEArt34 &&
  diasAntelacionProforma.valor ≥ diasAntelacionProformaBCEArt34.valor &&
  excluyePartidasNoMonetarias

/-- Art. 35: Preferencia legal de los créditos y obligaciones adeudados al BCE. -/
def prelacionCreditosBCEArt35 (acreenciaAFavorBCE : Bool) : Bool :=
  acreenciaAFavorBCE

/-- Art. 36.1: Cobro de comisiones o tarifas del BCE sujeto a resolución JPRM y publicación web. -/
def comisionesYTarifasBCEArt36_1 (resolucionJPRM publicadaEnWeb : Bool) : Bool :=
  resolucionJPRM && publicadaEnWeb

/-- Art. 36.2: Titulares elegibles de cuentas corrientes en el BCE (prohibido para personas naturales y emisores). -/
def titularElegibleCuentaCorrienteBCEArt36_2 : TipoTitularCuentaBCEArt36_2 → Bool
  | .personaNatural => false
  | .emisorMercadoValores => false
  | _ => true

/-- Art. 36.3: Exención tributaria del BCE y no sujeción aduanera de remesas de billetes/monedas y refinación de oro. -/
def exencionTributariaBCEArt36_3 (esRemesaEfectivoORefinacionOro : Bool) : Bool :=
  esRemesaEfectivoORefinacionOro || true

/-- Art. 37: Régimen especial de contratación LOSNCP para operaciones estratégicas del BCE. -/
def regimenEspecialContratacionBCEArt37 (materiaEstrategicaBCE : Bool) : Bool :=
  materiaEstrategicaBCE

/-- Art. 38: Créditos externos del Estado vs líneas contingentes propias de liquidez del BCE. -/
def financiamientoYLineasContingentesBCEArt38
    (esLineaContingentePropia aprobacionComiteDeuda aprobacionJPRFM comprometeRecursosBCE : Bool) : Bool :=
  if esLineaContingentePropia then aprobacionJPRFM
  else aprobacionComiteDeuda && !comprometeRecursosBCE

/-- Art. 39: Representación ante organismos monetarios internacionales y suscripción de aportaciones. -/
def representacionOrganismosInternacionalesBCEArt39 (enRepresentacionEstado : Bool) : Bool :=
  enRepresentacionEstado

/-- Art. 40: Manejo de recursos públicos SPNF en BCE, cuentas recolectoras y prohibición de cuentas con giro
    sin autorización JPRM e informe favorable MEF (sistemas auxiliares no pueden recaudar en cuentas propias). -/
def manejoRecursosPublicosBCEArt40
    (esSistemaAuxiliarEnCuentaPropia esCuentaConGiroNoAutorizada : Bool)
    (autorizacionJPRM informeFavorableMEF : Bool) : Bool :=
  if esSistemaAuxiliarEnCuentaPropia then false
  else if esCuentaConGiroNoAutorizada then autorizacionJPRM && informeFavorableMEF
  else true

/-- Art. 41: Pagos obligatorios por BCE e inversiones financieras SPNF prohibidas salvo autorización MEF o excepción legal. -/
def pagosEInversionesSPNFArt41
    (entidad : EntidadSPNFArt41)
    (pagosViaBCE realizaInversionFinanciera autorizacionExpresaMEF : Bool) : Bool :=
  if !pagosViaBCE then false
  else if !realizaInversionFinanciera then true
  else match entidad with
    | .otraInstitucionEmpresaSPNF => autorizacionExpresaMEF
    | _ => true

/-- Art. 42: Convenios de corresponsalía del BCE con entidades nacionales o del exterior. -/
def convenioCorresponsaliaBCEArt42 (autorizadoPorBCE : Bool) : Bool :=
  autorizadoPorBCE

/-- Art. 43: Reporte periódico de operaciones en divisas distintas del USD al BCE. -/
def reporteOperacionesDivisasArt43 (operaDivisaNoUSD comunicoAlBCEEnPlazo : Bool) : Bool :=
  !operaDivisaNoUSD || comunicoAlBCEEnPlazo

/-- Art. 44: Depósitos en garantía, cauciones o fianzas estatales/judiciales en BCE o corresponsal autorizado. -/
def depositosGarantiaJudicialLegalArt44 (depositadoEnBCEOCorresponsalAutorizado : Bool) : Bool :=
  depositadoEnBCEOCorresponsalAutorizado

/-- Art. 45: Cuentas especiales en Cuenta Corriente Única del Tesoro Nacional (empresas públicas nacionales incluidas). -/
def cuentasEspecialesCUTArt45 (esEmpresaPublicaNacional requerimientoMEF integradaEnCUT : Bool) : Bool :=
  if esEmpresaPublicaNacional then integradaEnCUT
  else !requerimientoMEF || integradaEnCUT

/-- Art. 46: Inembargabilidad e inmunidad soberana de depósitos públicos y COSEDE en BCE (y reciprocidad). -/
def inembargabilidadActivosBCEArt46 (esActivoPublicoOCOSEDE esBancoCentralExtranjeroConReciprocidad : Bool) : Bool :=
  esActivoPublicoOCOSEDE || esBancoCentralExtranjeroConReciprocidad

/-- Art. 47: Estatuto administrativo del BCE aprobado por JPRM. -/
def estatutoAdministrativoBCEArt47 (aprobadoPorJPRM procesadoNormativaRector : Bool) : Bool :=
  aprobadoPorJPRM && procesadoNormativaRector

/-- Art. 49: Competencias del Gerente General como máxima autoridad administrativa del BCE. -/
def competenciaGerenteGeneralBCEArt49 (informaAnualmenteJPRM : Bool) : Bool :=
  informaAnualmenteJPRM

/-- Art. 50: Designación del Gerente General del BCE (4 años, 1 renovación, requisitos de Junta, sin otro cargo público salvo docencia parcial). -/
def designacionYPeriodoGerenteBCEArt50
    (cumpleRequisitosJunta : Bool)
    (periodoAnios : Anios)
    (renovaciones : Nat)
    (otraFuncionPublicaNoDocente : Bool) : Bool :=
  cumpleRequisitosJunta &&
  periodoAnios == periodoGerenteGeneralBCEAniosArt50 &&
  renovaciones ≤ 1 &&
  !otraFuncionPublicaNoDocente

/-- Art. 51: Régimen laboral del personal del BCE (LOSEP o Código del Trabajo). -/
def regimenLaboralBCEArt51 (sujetoLOSEPOCodigoTrabajo : Bool) : Bool :=
  sujetoLOSEPOCodigoTrabajo

/-- Art. 53: Prohibición de directorios privados/SFPS y parentesco 4º consanguinidad / 2º afinidad con miembro JPRM. -/
def inhabilidadesGerenteYServidoresBCEArt53
    (integraDirectorioEntidadPrivadaOSFPS : Bool)
    (gradoConsangConMiembroJPRM gradoAfinidadConMiembroJPRM : Nat)
    (cumpleArt8 : Bool) : Bool :=
  !integraDirectorioEntidadPrivadaOSFPS &&
  !(gradoConsangConMiembroJPRM ≥ 1 && gradoConsangConMiembroJPRM ≤ gradoConsanguinidadMaxArt7) &&
  !(gradoAfinidadConMiembroJPRM ≥ 1 && gradoAfinidadConMiembroJPRM ≤ gradoAfinidadMaxArt7) &&
  cumpleArt8

/-- Art. 53.1: Recopilación y publicación periódica de estadísticas por el BCE y obligación de entrega informativa. -/
def recopilacionYPublicacionEstadisticasBCEArt53_1 (publicaIndicadores entregaInfoRequerida : Bool) : Bool :=
  publicaIndicadores && entregaInfoRequerida

/-- Art. 55: Publicación en web de estadísticas y metodología, salvo confidencialidad y reserva. -/
def publicacionEstadisticasWebBCEArt55 (esConfidencialOReservada publicadaConMetodologia : Bool) : Bool :=
  esConfidencialOReservada || publicadaConMetodologia

/-- Art. 55.2: Prohibición de usar, revelar o difundir información no pública salvo requerimiento de autoridad competente. -/
def prohibicionUsoInfoNoPublicaBCEArt55_2 (requerimientoAutoridadCompetente difundeInfoNoPublica : Bool) : Bool :=
  !difundeInfoNoPublica || requerimientoAutoridadCompetente

/-- Art. 56: Prohibición de financiamiento directo o indirecto del BCE al sector público (salvo excepciones taxativas). -/
def prohibicionFinanciamientoSectorPublicoBCEArt56 : OperacionProhibidaBCEArt56 → Bool
  | .operacionContingenteComercioExteriorAutorizada => true
  | .recapitalizacionArt29 => true
  | _ => false

/-- Art. 56.1: Prohibiciones operativas absolutas del BCE. -/
def prohibicionesOperativasBCEArt56_1 : ActividadOperativaBCEArt56_1 → Bool
  | .operacionAutorizadaDePoliticaMonetaria => true
  | _ => false

/-- Art. 57: Ámbito de control de la Contraloría General del Estado sobre el BCE. -/
def ambitoControlCGEBCEArt57 (recursosGestionAdminOCumplimientoNormativo : Bool) : Bool :=
  recursosGestionAdminOCumplimientoNormativo

/-- Art. 57.1: Auditoría externa anual del BCE con período >= 3 años y remoción solo con causa justificada. -/
def auditoriaExternaBCEArt57_1
    (frecuenciaAnualCumplida : Bool)
    (periodoAuditorAnios : Anios)
    (remocionConCausaJustificadaYComite : Bool) : Bool :=
  frecuenciaAnualCumplida &&
  periodoAuditorAnios.valor ≥ periodoMinAuditorExternoAniosArt57_1.valor &&
  remocionConCausaJustificadaYComite

/-- Art. 57.2: Comité de Auditoría del BCE (3 miembros: 1 de JPRFM + 2 expertos, remuneración >= nivel jerárquico superior 5). -/
def comiteAuditoriaBCEArt57_2
    (totalMiembros miembrosJPRFM expertosContables nivelJerarquicoSuperior : Nat) : Bool :=
  totalMiembros == miembrosComiteAuditoriaArt57_2 &&
  miembrosJPRFM == miembrosJuntaEnComiteAuditoriaArt57_2 &&
  expertosContables == expertosContablesComiteArt57_2 &&
  nivelJerarquicoSuperior ≥ escalaMinRemuneracionComiteArt57_2

/-- Art. 57.3: Director de Auditoría Bancaria (>= 10 años experiencia, período 5 años renovable 1 vez). -/
def directorAuditoriaBancariaBCEArt57_3
    (expAuditoriaAnios periodoAnios : Anios)
    (renovaciones : Nat) : Bool :=
  expAuditoriaAnios.valor ≥ expMinDirectorAuditoriaAniosArt57_3.valor &&
  periodoAnios == periodoDirectorAuditoriaAniosArt57_3 &&
  renovaciones ≤ 1

/-- Art. 61: Presupuesto de la Superintendencia de Bancos integrado al PGE sujeto al COPLAFIP. -/
def presupuestoSuperBancosPGEArt61 (enPGEsujetoCOPLAFIP : Bool) : Bool :=
  enPGEsujetoCOPLAFIP

/-- Art. 62: Atribuciones de la Superintendencia de Bancos e informe anual en primer trimestre (meses 1..3). -/
def atribucionesSuperBancosArt62 (mesInformeAsamblea : Nat) (noAlteraLeyNiRegulacionJunta : Bool) : Bool :=
  mesInformeAsamblea ≥ 1 && mesInformeAsamblea ≤ 3 && noAlteraLeyNiRegulacionJunta

/-- Art. 63: Facultad irrestricta de requerir información y entrevistar directivos, empleados y accionistas. -/
def facultadRequerimientoInfoSuperBancosArt63 (dentroDeCompetencia : Bool) : Bool :=
  dentroDeCompetencia

/-- Art. 64: Establecimiento de intendencias regionales y especializadas conforme estatuto LOSEP. -/
def estructuraRegionalSuperBancosArt64 (estatutoAprobadoSegunLOSEP : Bool) : Bool :=
  estatutoAprobadoSegunLOSEP

/-- Art. 65: Régimen laboral de la Superintendencia de Bancos (LOSEP o Código del Trabajo). -/
def regimenLaboralSuperBancosArt65 (sujetoLOSEPOCodigoTrabajo : Bool) : Bool :=
  sujetoLOSEPOCodigoTrabajo

/-- Art. 66: Fuero de Corte Nacional de Justicia para supervisores y liquidadores de la Superintendencia de Bancos. -/
def fueroSupervisoresSuperBancosArt66 (actoAdministrativoEnFunciones : Bool) : Bool :=
  actoAdministrativoEnFunciones

/-- Art. 67: Dirección y representación legal de la Superintendencia de Bancos por su titular. -/
def direccionSuperBancosArt67 (ejercidaPorSuperintendente : Bool) : Bool :=
  ejercidaPorSuperintendente

/-- Art. 68: Requisitos del Superintendente de Bancos (ecuatoriano, tercer nivel, >= 10 años experiencia, sin conflicto). -/
def requisitosSuperintendenteBancosArt68
    (ecuatoriano tercerNivel : Bool)
    (expAnios : Anios)
    (sinConflictoInteres cumpleServidorPublico : Bool) : Bool :=
  ecuatoriano && tercerNivel &&
  expAnios.valor ≥ expMinSuperintendenteBancosAniosArt68.valor &&
  sinConflictoInteres && cumpleServidorPublico

/-- Art. 69: Funciones del Superintendente de Bancos y delegación de coactiva. -/
def funcionesSuperintendenteBancosArt69 (ejerceODelegaCoactiva : Bool) : Bool :=
  ejerceODelegaCoactiva

/-- Art. 71: Actos de control in situ / extra situ sin reserva oponible, con presunción de legalidad desde notificación. -/
def actosControlSuperBancosArt71 (notificado sinAduccionReservaOponible : Bool) : Bool :=
  notificado && sinAduccionReservaOponible

/-- Art. 72: Reserva de informes de auditoría de Superintendencia de Bancos; cesa tras 1 año desde liquidación
    y no rige ante JPRF, Fiscalía por indicios penales o investigaciones ante Asamblea/Fiscalía/CGE. -/
def reservaInformesAuditoriaSuperBancosArt72
    (enLiquidacion : Bool)
    (aniosDesdeLiquidacion : Anios)
    (requeridoPorJPRF indiciosPenalesFiscalia procesoInvestigacionAsambleaFiscaliaCGE : Bool) : Bool :=
  if requeridoPorJPRF || indiciosPenalesFiscalia || procesoInvestigacionAsambleaFiscaliaCGE then false
  else if enLiquidacion && aniosDesdeLiquidacion.valor > plazoCeseReservaLiquidacionAniosArt72.valor then false
  else true

/-- Art. 74: Competencias de la SEPS (control SFPS, PGE, Arts. 71 y 62 excepto nums. 19 y 28, capital ilimitado). -/
def competenciaSEPSArt74 (esEntidadSFPS aplicaExcepcionNums19y28 : Bool) : Bool :=
  esEntidadSFPS && aplicaExcepcionNums19y28

/-- Art. 75: Régimen laboral de la SEPS (LOSEP o Código del Trabajo). -/
def regimenLaboralSEPSArt75 (sujetoLOSEPOCodigoTrabajo : Bool) : Bool :=
  sujetoLOSEPOCodigoTrabajo

/-- Art. 76: Fuero de Corte Nacional de Justicia para supervisores y liquidadores de la SEPS. -/
def fueroSupervisoresSEPSArt76 (actoAdministrativoEnFunciones : Bool) : Bool :=
  actoAdministrativoEnFunciones

/-- Art. 77: Reserva de informes de auditoría de SEPS; cesa tras 1 año desde liquidación y ante excepciones legales. -/
def reservaInformesAuditoriaSEPSArt77
    (enLiquidacion : Bool)
    (aniosDesdeLiquidacion : Anios)
    (requeridoPorJPRF indiciosPenalesFiscalia procesoInvestigacionAsambleaFiscaliaCGE : Bool) : Bool :=
  if requeridoPorJPRF || indiciosPenalesFiscalia || procesoInvestigacionAsambleaFiscaliaCGE then false
  else if enLiquidacion && aniosDesdeLiquidacion.valor > plazoCeseReservaLiquidacionAniosArt72.valor then false
  else true

/-- Art. 78: Control de la SCVS sobre mercado de valores, seguros y personas jurídicas privadas no financieras
    con operaciones de crédito sobre límites de la JPRF. -/
def competenciaSCVSArt78 (esValoresOSeguros esPrivadaNoFinancieraSobreLimiteCreditoJPRF : Bool) : Bool :=
  esValoresOSeguros || esPrivadaNoFinancieraSobreLimiteCreditoJPRF

/-- Art. 80: Regla del menor costo (<= 10 días), inversión en entidad adquirente (gracia <= 2 años, plazo <= 20 años)
    y exención de cobro o venta de cartera en liquidación forzosa (obligaciones <= USD 5.000 con costo-beneficio negativo). -/
def reglasCOSEDEReglaMenorCostoYPlazosArt80
    (diasDeterminacionMenorCosto : Dias)
    (aniosGraciaInversion aniosPlazoInversion : Anios)
    (montoObligacionLiquidacionDolares : DolaresUSD)
    (costoBeneficioNegativo : Bool) : Bool × Bool :=
  let reglaInversionValida :=
    diasDeterminacionMenorCosto.valor ≤ plazoReglaMenorCostoDiasArt80.valor &&
    aniosGraciaInversion.valor ≤ maxGraciaInversionCOSEDEAniosArt80.valor &&
    aniosPlazoInversion.valor ≤ maxPlazoInversionCOSEDEAniosArt80.valor
  let exentoCobro :=
    montoObligacionLiquidacionDolares.valor ≤ topeExencionCobroCOSEDEDolaresArt80.valor &&
    costoBeneficioNegativo
  (reglaInversionValida, exentoCobro)

/-- Art. 81: Presupuesto de COSEDE en PGE con prohibición absoluta de usar recursos del seguro de depósitos. -/
def presupuestoCOSEDEArt81 (enPGE usaRecursosSeguroDepositos : Bool) : Bool :=
  enPGE && !usaRecursosSeguroDepositos

/-- Art. 82: Estructura administrativa de COSEDE conforme estatuto social y estatuto orgánico LOSEP. -/
def estructuraCOSEDEArt82 (estatutoAprobadoSegunLOSEP : Bool) : Bool :=
  estatutoAprobadoSegunLOSEP

/-- Art. 83: Integración del Directorio de COSEDE (3 miembros plenos; + 2 delegados de sectores en Fondo de Liquidez). -/
def integracionDirectorioCOSEDEArt83
    (miembrosPlenos : Nat)
    (trataFondoLiquidez : Bool)
    (delegadosSectoresFondoLiquidez : Nat) : Bool :=
  miembrosPlenos == miembrosPlenosDirectorioCOSEDEArt83 &&
  (!trataFondoLiquidez || delegadosSectoresFondoLiquidez == delegadosLiquidezCOSEDEArt83)

/-- Art. 84: Requisitos de delegados al Directorio de COSEDE (ecuatoriano, tercer nivel, >= 5 años exp, sin conflicto). -/
def requisitosDelegadoDirectorioCOSEDEArt84
    (ecuatoriano tercerNivel : Bool)
    (expAnios : Anios)
    (sinConflictoInteres cumpleServidorPublico : Bool) : Bool :=
  ecuatoriano && tercerNivel &&
  expAnios.valor ≥ expMinDelegadoCOSEDEAniosArt84.valor &&
  sinConflictoInteres && cumpleServidorPublico

/-- Art. 85: Funciones del Directorio de COSEDE (incluyendo informe semestral <= 6 meses a JPRF). -/
def funcionesDirectorioCOSEDEArt85 (mesesPeriodicidadInforme : Meses) (presupuestoEnviadoMEF : Bool) : Bool :=
  mesesPeriodicidadInforme.valor ≥ 1 && mesesPeriodicidadInforme.valor ≤ 6 && presupuestoEnviadoMEF

/-- Art. 86: Sesiones del Directorio COSEDE (ordinaria cada 2 meses, quórum total 3/3, mayoría simple >= 2, sin abstención). -/
def sesionYQuorumDirectorioCOSEDEArt86
    (mesesEntreOrdinarias miembrosPresentes votosAfirmativos : Nat)
    (huboAbstencion : Bool) : Bool :=
  mesesEntreOrdinarias ≤ frecuenciaReunionDirectorioCOSEDEMesesArt86.valor &&
  miembrosPresentes == miembrosPlenosDirectorioCOSEDEArt83 &&
  votosAfirmativos ≥ 2 &&
  votosAfirmativos ≤ miembrosPresentes &&
  !huboAbstencion

/-- Art. 88: Requisitos e incompatibilidades del Gerente General de COSEDE (cuarto nivel, >= 5 años exp, sin otra actividad remunerada salvo docencia). -/
def requisitosGerenteCOSEDEArt88
    (ecuatoriano cuartoNivel : Bool)
    (expAnios : Anios)
    (sinConflictoInteres cumpleServidorPublico otraActividadNoDocente : Bool) : Bool :=
  ecuatoriano && cuartoNivel &&
  expAnios.valor ≥ expMinGerenteCOSEDEAniosArt88.valor &&
  sinConflictoInteres && cumpleServidorPublico && !otraActividadNoDocente

/-- Art. 89: Deber de reserva y secreto profesional; reserva de informes de préstamos del Fondo de Liquidez. -/
def reservaYSecretoCOSEDEArt89 (esInformePrestamoFondoLiquidez tratadoComoReservado : Bool) : Bool :=
  !esInformePrestamoFondoLiquidez || tratadoComoReservado

/-- Art. 90: Sujeción del Gerente General y servidores de COSEDE a las limitaciones del Art. 8. -/
def sujecionLimitacionesGerenteCOSEDEArt90 (cumpleArt8 : Bool) : Bool :=
  cumpleArt8

/-- Art. 91: Funciones del Gerente General de COSEDE (incluyendo pago seguro depósitos/privados, regla menor costo y coactiva). -/
def funcionesGerenteCOSEDEArt91 (respetaReglaMenorCosto : Bool) : Bool :=
  respetaReglaMenorCosto

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % del Bloque 01 (99/99 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .no_operativa, resumen := "Objeto del Código sobre sistemas monetario, financiero y regímenes de valores y seguros.", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Diez objetivos programáticos del Código Orgánico Monetario y Financiero.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .no_operativa, resumen := "Seis principios inspiradores del Código Orgánico Monetario y Financiero.", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Facultad privativa de la Función Ejecutiva para formular políticas y regulaciones monetarias y financieras.", funcionesAsociadas := ["facultadPrivativaPoliticaArt5"] }
  , { unidadId := "art-6", categoria := .definicion, resumen := "Integración institucional de los sistemas monetario y financiero y regímenes de valores y seguros.", funcionesAsociadas := ["integraSistemaMonetarioFinancieroArt6"] }
  , { unidadId := "art-6-innum-1", categoria := .estandar_abierto { unidadId := "art-6-innum-1", conceptoIndeterminado := "Procurar acoger estándares técnicos internacionales como marco referencial", motivoAbstencion := "Mandato cualitativo discrecional ('procurarán acoger') sin parámetro técnico o umbral cerrado.", autoridadInterprete := "Junta de Política y Regulación Financiera y Monetaria y Superintendencias" }, resumen := "Marco referencial de estándares técnicos internacionales sujeto a jerarquía constitucional.", funcionesAsociadas := [] }
  , { unidadId := "art-7", categoria := .regla_mixta, resumen := "Conflicto de intereses por parentesco (4º/2º y 3º/2º), participación >3% y umbral >= max(1% capital, 1000 SBU).", funcionesAsociadas := ["evaluarConflictoInteresReguladorArt7"] }
  , { unidadId := "art-8", categoria := .regla_derrotable, resumen := "Incompatibilidades, créditos con autorización, publicación trimestral e impedimento post-cargo de 1 año.", funcionesAsociadas := ["evaluarInhabilidadesYPuertaGiratoriaArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "Deber de coordinación e intercambio obligatorio de información trasladando sigilo y reserva.", funcionesAsociadas := ["coordinacionEIntercambioInfoArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Concesión de jurisdicción coactiva delegable a superintendencias, COSEDE, BCE y sector financiero público.", funcionesAsociadas := ["entidadConJurisdiccionCoactivaArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Auxilio inmediato obligatorio de la Fuerza Pública ante solicitud motivada de superintendencias.", funcionesAsociadas := ["auxilioFuerzaPublicaArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Sujeción de entidades de regulación, control y finanzas públicas a veeduría ciudadana y control social.", funcionesAsociadas := ["sujetoAControlSocialArt12"] }
  , { unidadId := "art-13", categoria := .regla_mixta, resumen := "Creación de la JPRFM (5 miembros, 4 años, 15 días designación/silencio positivo, renuncia 1 mes, presidente 2 años).", funcionesAsociadas := ["evaluarJuntaRegulacionArt13"] }
  , { unidadId := "art-14", categoria := .regla_mixta, resumen := "Diecisiete requisitos de designación para miembros de la JPRFM (10 años exp, máx 4 cátedra, 6%/25 SBU, etc.).", funcionesAsociadas := ["cumpleRequisitosMiembroJuntaArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Causales taxativas de remoción (3 consecutivas o 5 anuales) y cesación automática por sentencia penal.", funcionesAsociadas := ["causalRemocionMiembroJuntaArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Garantía de debido proceso en remoción de miembros de la Junta conforme a la LOFL.", funcionesAsociadas := ["debidoProcesoRemocionJuntaArt16"] }
  , { unidadId := "art-17", categoria := .regla_mixta, resumen := "Funciones generales de la JPRFM, informe primer trimestre, respaldo técnico-jurídico y acceso sin reserva.", funcionesAsociadas := ["ejercicioCompetenciaGeneralJuntaArt17"] }
  , { unidadId := "art-18", categoria := .regla_mixta, resumen := "Competencias financieras de la JPRFM, crisis sistémica y prohibición de estatizar deudas privadas.", funcionesAsociadas := ["ejercicioCompetenciaFinancieraJuntaArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Competencias monetarias de la JPRFM y suspensión de normas incompatibles de organismos de control.", funcionesAsociadas := ["competenciaMonetariaJuntaArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Calificación motivada de información reservada y registro por la Secretaría Técnica de la Junta.", funcionesAsociadas := ["reservaInformacionJuntaArt20"] }
  , { unidadId := "art-21", categoria := .definicion, resumen := "Instancia consultiva de retroalimentación de política pública financiera y monetaria.", funcionesAsociadas := ["integranteConsejoConsultivoArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Sesiones, quórum 3/5, prohibición de abstención y prohibición de remuneración atada a utilidades del BCE.", funcionesAsociadas := ["sesionYQuorumJuntaArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Fuero de Corte Nacional de Justicia para miembros JPRFM, Gerente BCE y supervisores monetarios.", funcionesAsociadas := ["fueroCorteNacionalArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Vigencia de resoluciones (RO o web <= 2 días) y dictamen previo favorable del MEF en casos fiscales.", funcionesAsociadas := ["vigenciaResolucionJuntaArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Impugnación, modificación y revocatoria de actos administrativos de la Junta conforme al COA.", funcionesAsociadas := ["impugnacionActosJuntaArt25"] }
  , { unidadId := "art-25-1", categoria := .regla_determinista, resumen := "Funciones del Presidente de la JPRFM y presidencia del Directorio del BCE.", funcionesAsociadas := ["atribucionPresidenteJuntaArt25_1"] }
  , { unidadId := "art-25-3", categoria := .regla_determinista, resumen := "Funciones de la Secretaría Técnica de la JPRFM sobre informes, impacto, actas y fe de resoluciones.", funcionesAsociadas := ["funcionSecretariaTecnicaJuntaArt25_3"] }
  , { unidadId := "art-26", categoria := .definicion, resumen := "Naturaleza jurídica del BCE, exclusión de banca pública e instrumentación monetaria exclusiva.", funcionesAsociadas := ["naturalezaBancoCentralArt26"] }
  , { unidadId := "art-26-1", categoria := .regla_determinista, resumen := "Capacidad de actos, contratos y administración de bienes del Banco Central del Ecuador.", funcionesAsociadas := ["capacidadOperativaBCEArt26_1"] }
  , { unidadId := "art-27", categoria := .estandar_abierto { unidadId := "art-27", conceptoIndeterminado := "Sistema monetario estable y preservación de la integridad de la dolarización", motivoAbstencion := "Mandato teleológico macroeconómico sin parámetros numéricos deterministas en este artículo.", autoridadInterprete := "Junta de Política y Regulación Financiera y Monetaria y Banco Central del Ecuador" }, resumen := "Objetivo constitucional y legal de instrumentación monetaria del Banco Central del Ecuador.", funcionesAsociadas := [] }
  , { unidadId := "art-27-1", categoria := .regla_determinista, resumen := "Autonomía institucional del BCE y decisiones basadas en motivaciones exclusivamente técnicas.", funcionesAsociadas := ["autonomiaDecisionesTecnicasBCEArt27_1"] }
  , { unidadId := "art-28", categoria := .definicion, resumen := "Composición del patrimonio del Banco Central del Ecuador.", funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Capital mínimo USD 100M, prohibición de reducción y plazos (30/60 días) para cubrir déficit patrimonial.", funcionesAsociadas := ["reglaCapitalYCoberturaPerdidasBCEArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Determinación de resultados netos y deducción de ganancias/pérdidas por revalorización no realizada.", funcionesAsociadas := ["resultadosDistribuiblesBCEArt30"] }
  , { unidadId := "art-30-1", categoria := .regla_determinista, resumen := "Orden de destino de utilidades del BCE en <= 30 días (pérdidas, >= 30% reserva hasta 500% capital, PGE).", funcionesAsociadas := ["distribucionUtilidadesBCEArt30_1"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Plazos de presentación (3 meses) y publicación de estados financieros anuales (30 días) y mensuales (15 días).", funcionesAsociadas := ["plazosEstadosFinancierosBCEArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Informe anual de política y estado económico dentro de 4 meses tras cierre fiscal.", funcionesAsociadas := ["informeAnualEconomiaBCEArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Regla de respaldo al 100% en cascada de los cuatro sistemas del balance del Banco Central del Ecuador.", funcionesAsociadas := ["reglaRespaldoCuatroSistemasBCEArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Aprobación presupuestaria anual hasta noviembre (proforma 15 días antes) excluyendo partidas no monetarias.", funcionesAsociadas := ["presupuestoAnualBCEArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Preferencia legal de créditos y obligaciones adeudados al Banco Central del Ecuador.", funcionesAsociadas := ["prelacionCreditosBCEArt35"] }
  , { unidadId := "art-36-1", categoria := .regla_determinista, resumen := "Cobro de comisiones y tarifas del BCE según resoluciones JPRM con publicación web obligatoria.", funcionesAsociadas := ["comisionesYTarifasBCEArt36_1"] }
  , { unidadId := "art-36-2", categoria := .regla_determinista, resumen := "Titulares elegibles de cuentas corrientes en el BCE y prohibición para personas naturales y emisores.", funcionesAsociadas := ["titularElegibleCuentaCorrienteBCEArt36_2"] }
  , { unidadId := "art-36-3", categoria := .regla_determinista, resumen := "Exención tributaria del BCE y no sujeción a importación/exportación de remesas de efectivo y oro.", funcionesAsociadas := ["exencionTributariaBCEArt36_3"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Sometimiento de contrataciones estratégicas del BCE al régimen especial de la LOSNCP.", funcionesAsociadas := ["regimenEspecialContratacionBCEArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Créditos externos del Estado vs líneas contingentes propias del BCE aprobadas por JPRFM.", funcionesAsociadas := ["financiamientoYLineasContingentesBCEArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Representación del Estado por el BCE ante organismos monetarios internacionales.", funcionesAsociadas := ["representacionOrganismosInternacionalesBCEArt39"] }
  , { unidadId := "art-40", categoria := .regla_mixta, resumen := "Depósito obligatorio SPNF en BCE, cuentas recolectoras y prohibición de recaudar en cuentas propias.", funcionesAsociadas := ["manejoRecursosPublicosBCEArt40"] }
  , { unidadId := "art-41", categoria := .regla_derrotable, resumen := "Pagos SPNF por BCE y prohibición de inversiones financieras salvo autorización o excepciones legales.", funcionesAsociadas := ["pagosEInversionesSPNFArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Convenios de corresponsalía del BCE en el país o en el exterior.", funcionesAsociadas := ["convenioCorresponsaliaBCEArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Comunicación obligatoria de operaciones y cuentas en divisas distintas del USD al BCE.", funcionesAsociadas := ["reporteOperacionesDivisasArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Constitución obligatoria en el BCE o corresponsales de depósitos en garantía legales o judiciales.", funcionesAsociadas := ["depositosGarantiaJudicialLegalArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Cuentas especiales en Cuenta Corriente Única del Tesoro Nacional e inclusión de empresas públicas.", funcionesAsociadas := ["cuentasEspecialesCUTArt45"] }
  , { unidadId := "art-46", categoria := .regla_derrotable, resumen := "Inembargabilidad e inmunidad soberana de depósitos públicos y COSEDE en BCE y reciprocidad externa.", funcionesAsociadas := ["inembargabilidadActivosBCEArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Aprobación del estatuto administrativo del BCE por JPRM y procesamiento normativo.", funcionesAsociadas := ["estatutoAdministrativoBCEArt47"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Atribuciones de representación, dirección, resolución y sanción del Gerente General del BCE.", funcionesAsociadas := ["competenciaGerenteGeneralBCEArt49"] }
  , { unidadId := "art-50", categoria := .regla_mixta, resumen := "Designación, período de 4 años renovable una vez, remoción taxativa e incompatibilidad del Gerente General BCE.", funcionesAsociadas := ["designacionYPeriodoGerenteBCEArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Sujeción del personal del BCE a la LOSEP o al Código del Trabajo.", funcionesAsociadas := ["regimenLaboralBCEArt51"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Prohibición de directorios privados y parentesco 4º/2º para Gerente General y servidores del BCE.", funcionesAsociadas := ["inhabilidadesGerenteYServidoresBCEArt53"] }
  , { unidadId := "art-53-1", categoria := .regla_determinista, resumen := "Recopilación, publicación de indicadores y obligación de entrega de información estadística al BCE.", funcionesAsociadas := ["recopilacionYPublicacionEstadisticasBCEArt53_1"] }
  , { unidadId := "art-55", categoria := .regla_derrotable, resumen := "Publicación web de estadísticas y metodología del BCE exceptuando información confidencial o reservada.", funcionesAsociadas := ["publicacionEstadisticasWebBCEArt55"] }
  , { unidadId := "art-55-1", categoria := .no_operativa, resumen := "Mandato programático de investigaciones económicas y de sistemas de pago por el BCE.", funcionesAsociadas := [] }
  , { unidadId := "art-55-2", categoria := .regla_derrotable, resumen := "Prohibición de usar o difundir información no pública salvo requerimiento de autoridad competente.", funcionesAsociadas := ["prohibicionUsoInfoNoPublicaBCEArt55_2"] }
  , { unidadId := "art-56", categoria := .regla_derrotable, resumen := "Prohibición de financiamiento directo o indirecto del BCE al sector público y excepciones taxativas.", funcionesAsociadas := ["prohibicionFinanciamientoSectorPublicoBCEArt56"] }
  , { unidadId := "art-56-1", categoria := .regla_determinista, resumen := "Seis prohibiciones operativas absolutas del Banco Central del Ecuador.", funcionesAsociadas := ["prohibicionesOperativasBCEArt56_1"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Control de la Contraloría General del Estado sobre gestión administrativa y cumplimiento normativo del BCE.", funcionesAsociadas := ["ambitoControlCGEBCEArt57"] }
  , { unidadId := "art-57-1", categoria := .regla_determinista, resumen := "Auditoría externa anual del BCE bajo NIA con período >= 3 años y remoción justificada.", funcionesAsociadas := ["auditoriaExternaBCEArt57_1"] }
  , { unidadId := "art-57-2", categoria := .regla_determinista, resumen := "Comité de Auditoría de 3 miembros (1 JPRFM + 2 expertos) y remuneración >= nivel jerárquico superior 5.", funcionesAsociadas := ["comiteAuditoriaBCEArt57_2"] }
  , { unidadId := "art-57-3", categoria := .regla_determinista, resumen := "Director de Auditoría Bancaria con >= 10 años de experiencia y período de 5 años renovable una vez.", funcionesAsociadas := ["directorAuditoriaBancariaBCEArt57_3"] }
  , { unidadId := "art-59", categoria := .definicion, resumen := "Naturaleza jurídica pública autónoma de la Superintendencia de Bancos.", funcionesAsociadas := [] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Inclusión del presupuesto de la Superintendencia de Bancos en el PGE sujeto al COPLAFIP.", funcionesAsociadas := ["presupuestoSuperBancosPGEArt61"] }
  , { unidadId := "art-62", categoria := .regla_mixta, resumen := "Treinta y seis funciones de la Superintendencia de Bancos e informe anual en el primer trimestre.", funcionesAsociadas := ["atribucionesSuperBancosArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Facultad irrestricta de solicitud de información y acceso a directivos y accionistas por SB.", funcionesAsociadas := ["facultadRequerimientoInfoSuperBancosArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Intendencias regionales y estructura técnica de la Superintendencia de Bancos.", funcionesAsociadas := ["estructuraRegionalSuperBancosArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Régimen laboral de la Superintendencia de Bancos sujeto a LOSEP o Código del Trabajo.", funcionesAsociadas := ["regimenLaboralSuperBancosArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Fuero de Corte Nacional de Justicia para supervisores, administradores temporales y liquidadores de SB.", funcionesAsociadas := ["fueroSupervisoresSuperBancosArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Dirección y representación de la Superintendencia de Bancos por la o el Superintendente.", funcionesAsociadas := ["direccionSuperBancosArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Requisitos del Superintendente de Bancos incluyendo experiencia mínima de 10 años.", funcionesAsociadas := ["requisitosSuperintendenteBancosArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Funciones legales y potestad coactiva delegable del Superintendente de Bancos.", funcionesAsociadas := ["funcionesSuperintendenteBancosArt69"] }
  , { unidadId := "art-70", categoria := .no_operativa, resumen := "Mandato programático de mecanismos de rendición de cuentas de la Superintendencia de Bancos.", funcionesAsociadas := [] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Control in situ y extra situ sin reserva oponible, presunción de legalidad y vigencia desde notificación.", funcionesAsociadas := ["actosControlSuperBancosArt71"] }
  , { unidadId := "art-72", categoria := .regla_derrotable, resumen := "Reserva de informes de auditoría de SB, cese tras 1 año desde liquidación y excepciones de ley.", funcionesAsociadas := ["reservaInformesAuditoriaSuperBancosArt72"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Naturaleza, presupuesto PGE y atribuciones de la Superintendencia de Economía Popular y Solidaria.", funcionesAsociadas := ["competenciaSEPSArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Régimen laboral de la SEPS sujeto a LOSEP o Código del Trabajo.", funcionesAsociadas := ["regimenLaboralSEPSArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Fuero de Corte Nacional de Justicia para supervisores y liquidadores de la SEPS.", funcionesAsociadas := ["fueroSupervisoresSEPSArt76"] }
  , { unidadId := "art-77", categoria := .regla_derrotable, resumen := "Reserva de informes de auditoría de SEPS, cese tras 1 año desde liquidación y excepciones legales.", funcionesAsociadas := ["reservaInformesAuditoriaSEPSArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Vigilancia de SCVS sobre valores, seguros y créditos no financieros por sobre límites de la JPRF.", funcionesAsociadas := ["competenciaSCVSArt78"] }
  , { unidadId := "art-79", categoria := .definicion, resumen := "Naturaleza jurídica pública no financiera y autónoma de la COSEDE.", funcionesAsociadas := [] }
  , { unidadId := "art-80", categoria := .regla_mixta, resumen := "Regla menor costo (<= 10 días), inversiones (<= 2 años gracia, <= 20 años) y tope USD 5.000 de no cobro.", funcionesAsociadas := ["reglasCOSEDEReglaMenorCostoYPlazosArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Presupuesto COSEDE en PGE y prohibición de financiarlo con recursos del seguro de depósitos.", funcionesAsociadas := ["presupuestoCOSEDEArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Estructura administrativa de COSEDE en estatuto social y orgánico por procesos LOSEP.", funcionesAsociadas := ["estructuraCOSEDEArt82"] }
  , { unidadId := "art-83", categoria := .regla_determinista, resumen := "Integración del Directorio COSEDE (3 miembros plenos y +2 delegados en Fondo de Liquidez).", funcionesAsociadas := ["integracionDirectorioCOSEDEArt83"] }
  , { unidadId := "art-84", categoria := .regla_determinista, resumen := "Requisitos de delegados del Directorio COSEDE incluyendo experiencia mínima de 5 años.", funcionesAsociadas := ["requisitosDelegadoDirectorioCOSEDEArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Funciones del Directorio de COSEDE e informe semestral a la Junta.", funcionesAsociadas := ["funcionesDirectorioCOSEDEArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Sesión ordinaria cada 2 meses, quórum total de miembros, mayoría simple y prohibición de abstención.", funcionesAsociadas := ["sesionYQuorumDirectorioCOSEDEArt86"] }
  , { unidadId := "art-87", categoria := .definicion, resumen := "Dirección y representación de COSEDE a cargo del Gerente General.", funcionesAsociadas := [] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Requisitos del Gerente General COSEDE (cuarto nivel, >= 5 años exp) e incompatibilidad laboral.", funcionesAsociadas := ["requisitosGerenteCOSEDEArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Reserva, secreto profesional y reserva de informes de préstamos del Fondo de Liquidez.", funcionesAsociadas := ["reservaYSecretoCOSEDEArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Sometimiento del Gerente General y servidores de COSEDE a las limitaciones del artículo 8.", funcionesAsociadas := ["sujecionLimitacionesGerenteCOSEDEArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Funciones del Gerente General de COSEDE con sujeción a la regla del menor costo y coactiva.", funcionesAsociadas := ["funcionesGerenteCOSEDEArt91"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y pruebas de fronteras exactas
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_art7_efecto_general_excluye_conflicto :
    ∀ (c : CargoReguladorArt7) (dir : Bool) (gc ga cap val sbu : Nat) (part : PuntosBase),
      evaluarConflictoInteresReguladorArt7 c true dir gc ga part cap val sbu = false := by
  intro c dir gc ga cap val sbu part
  rfl

theorem thm_art15_causal_no_taxativa_improcedente :
    ∀ (sol : Bool) (c1 c2 : Nat),
      causalRemocionMiembroJuntaArt15 .otraCausaNoTaxativa sol c1 c2 = (false, false) := by
  intro sol c1 c2
  rfl

theorem thm_art15_sentencia_penal_cesa_automaticamente :
    ∀ (sol : Bool) (c1 c2 : Nat),
      (causalRemocionMiembroJuntaArt15 .sentenciaEjecutoriadaPrivativaLibertad sol c1 c2).2 = true := by
  intro sol c1 c2
  rfl

theorem thm_art22_remuneracion_atada_utilidades_prohibida :
    ∀ (p v : Nat) (abs : Bool),
      (sesionYQuorumJuntaArt22 p v abs true).2 = false := by
  intro p v abs
  unfold sesionYQuorumJuntaArt22
  simp

theorem thm_art29_prohibido_reducir_capital_bce :
    ∀ (cap : DolaresUSD) (defic : Bool) (d1 d2 : Dias) (ef : Bool),
      reglaCapitalYCoberturaPerdidasBCEArt29 cap true defic d1 d2 ef = false := by
  intro cap defic d1 d2 ef
  rfl

theorem thm_art33_cascada_s3_implica_s1_y_s2 :
    ∀ (r s1 s2 s3 : Nat),
      (reglaRespaldoCuatroSistemasBCEArt33 r s1 s2 s3).2.2.1 = true →
      (reglaRespaldoCuatroSistemasBCEArt33 r s1 s2 s3).1 = true ∧
      (reglaRespaldoCuatroSistemasBCEArt33 r s1 s2 s3).2.1 = true := by
  intro r s1 s2 s3 h
  unfold reglaRespaldoCuatroSistemasBCEArt33 at h ⊢
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1.1, h.1⟩

theorem thm_art36_2_persona_natural_sin_cuenta_bce :
    titularElegibleCuentaCorrienteBCEArt36_2 .personaNatural = false := by
  rfl

theorem thm_art56_prohibido_prestamo_y_valores_sector_publico :
    ∀ (op : OperacionProhibidaBCEArt56),
      op ≠ .operacionContingenteComercioExteriorAutorizada →
      op ≠ .recapitalizacionArt29 →
      prohibicionFinanciamientoSectorPublicoBCEArt56 op = false := by
  intro op h1 h2
  cases op <;> simp at h1 h2 <;> rfl

theorem thm_art81_prohibido_financiar_cosede_con_seguro_depositos :
    ∀ (enPGE : Bool),
      presupuestoCOSEDEArt81 enPGE true = false := by
  intro enPGE
  cases enPGE <;> rfl

-- Pruebas de fronteras exactas (x-1, x, x+1) y cobertura del 100 % de funciones ejecutables
example :
    facultadPrivativaPoliticaArt5 true true true = true ∧
    facultadPrivativaPoliticaArt5 false true true = false ∧
    integraSistemaMonetarioFinancieroArt6 .entidadPopularYSolidaria = true ∧
    integraSistemaMonetarioFinancieroArt6 .personaAjenaSinActividad = false ∧
    evaluarConflictoInteresReguladorArt7 .miembroJPRFM false false 1 0 ⟨0⟩ 10000 0 100 = true ∧
    evaluarConflictoInteresReguladorArt7 .miembroJPRFM false false 4 0 ⟨0⟩ 10000 0 100 = true ∧
    evaluarConflictoInteresReguladorArt7 .miembroJPRFM false false 5 0 ⟨0⟩ 10000 0 100 = false ∧
    evaluarConflictoInteresReguladorArt7 .miembroJPRFM false false 0 1 ⟨0⟩ 10000 0 100 = true ∧
    evaluarConflictoInteresReguladorArt7 .miembroJPRFM false false 0 2 ⟨0⟩ 10000 0 100 = true ∧
    evaluarConflictoInteresReguladorArt7 .miembroJPRFM false false 0 3 ⟨0⟩ 10000 0 100 = false ∧
    evaluarConflictoInteresReguladorArt7 .superintendenteControl false false 1 0 ⟨0⟩ 10000 0 100 = true ∧
    evaluarConflictoInteresReguladorArt7 .superintendenteControl false false 0 1 ⟨0⟩ 10000 0 100 = true ∧
    evaluarConflictoInteresReguladorArt7 .superintendenteControl false false 3 0 ⟨300⟩ 10000 0 100 = true ∧
    evaluarConflictoInteresReguladorArt7 .superintendenteControl false false 4 0 ⟨300⟩ 10000 0 100 = false ∧
    evaluarConflictoInteresReguladorArt7 .superintendenteControl false false 4 0 ⟨301⟩ 10000 0 100 = true ∧
    evaluarConflictoInteresReguladorArt7 .miembroJPRFM false false 0 0 ⟨0⟩ 100 99999 100 = false ∧
    evaluarConflictoInteresReguladorArt7 .miembroJPRFM false false 0 0 ⟨0⟩ 100 100000 100 = true ∧
    evaluarConflictoInteresReguladorArt7 .miembroJPRFM false false 0 0 ⟨0⟩ 10000000 99999 100 = false ∧
    evaluarConflictoInteresReguladorArt7 .miembroJPRFM false false 0 0 ⟨0⟩ 10000000 100000 100 = true ∧
    evaluarConflictoInteresReguladorArt7 .miembroJPRFM false false 0 0 ⟨0⟩ 20000000 199999 100 = false ∧
    evaluarConflictoInteresReguladorArt7 .miembroJPRFM false false 0 0 ⟨0⟩ 20000000 200000 100 = true ∧
    evaluarConflictoInteresReguladorArt7 .miembroJPRFM false false 0 0 ⟨0⟩ 20000000 200001 100 = true := by
  decide

example :
    evaluarInhabilidadesYPuertaGiratoriaArt8 false true false true true ⟨3⟩ ⟨0⟩ true = false ∧
    evaluarInhabilidadesYPuertaGiratoriaArt8 false true false true true ⟨3⟩ ⟨1⟩ true = true ∧
    evaluarInhabilidadesYPuertaGiratoriaArt8 false true false true true ⟨3⟩ ⟨2⟩ true = true ∧
    evaluarInhabilidadesYPuertaGiratoriaArt8 false true false true true ⟨4⟩ ⟨2⟩ true = false ∧
    coordinacionEIntercambioInfoArt9 true true true = true ∧
    entidadConJurisdiccionCoactivaArt10 .cosede true = true ∧
    entidadConJurisdiccionCoactivaArt10 .entidadPrivadaNoAutorizada true = false ∧
    auxilioFuerzaPublicaArt11 true true = true ∧
    sujetoAControlSocialArt12 true = true ∧
    evaluarJuntaRegulacionArt13 4 ⟨15⟩ false ⟨4⟩ 1 ⟨1⟩ false ⟨2⟩ false = (.pendienteEnTermino, false) ∧
    evaluarJuntaRegulacionArt13 5 ⟨15⟩ false ⟨4⟩ 1 ⟨1⟩ false ⟨2⟩ false = (.pendienteEnTermino, true) ∧
    evaluarJuntaRegulacionArt13 6 ⟨15⟩ false ⟨4⟩ 1 ⟨1⟩ false ⟨2⟩ false = (.pendienteEnTermino, false) ∧
    evaluarJuntaRegulacionArt13 5 ⟨16⟩ false ⟨4⟩ 1 ⟨1⟩ false ⟨2⟩ false = (.designadoPorSilencioPositivo, true) ∧
    evaluarJuntaRegulacionArt13 5 ⟨15⟩ false ⟨3⟩ 1 ⟨1⟩ false ⟨2⟩ false = (.pendienteEnTermino, false) ∧
    evaluarJuntaRegulacionArt13 5 ⟨15⟩ false ⟨5⟩ 1 ⟨1⟩ false ⟨2⟩ false = (.pendienteEnTermino, false) ∧
    evaluarJuntaRegulacionArt13 5 ⟨15⟩ false ⟨4⟩ 2 ⟨1⟩ false ⟨2⟩ false = (.pendienteEnTermino, false) ∧
    evaluarJuntaRegulacionArt13 5 ⟨15⟩ false ⟨4⟩ 1 ⟨0⟩ false ⟨2⟩ false = (.pendienteEnTermino, false) ∧
    evaluarJuntaRegulacionArt13 5 ⟨15⟩ false ⟨4⟩ 1 ⟨2⟩ false ⟨2⟩ false = (.pendienteEnTermino, true) ∧
    evaluarJuntaRegulacionArt13 5 ⟨15⟩ false ⟨4⟩ 1 ⟨1⟩ false ⟨1⟩ false = (.pendienteEnTermino, false) ∧
    evaluarJuntaRegulacionArt13 5 ⟨15⟩ false ⟨4⟩ 1 ⟨1⟩ false ⟨3⟩ false = (.pendienteEnTermino, false) := by
  decide

example :
    cumpleRequisitosMiembroJuntaArt14 true true ⟨6⟩ ⟨3⟩ ⟨12⟩ true ⟨5⟩ ⟨600⟩ ⟨25⟩ ⟨24⟩ false false false false false 2 true false false false false = false ∧
    cumpleRequisitosMiembroJuntaArt14 true true ⟨6⟩ ⟨4⟩ ⟨12⟩ true ⟨5⟩ ⟨600⟩ ⟨25⟩ ⟨24⟩ false false false false false 2 true false false false false = true ∧
    cumpleRequisitosMiembroJuntaArt14 true true ⟨6⟩ ⟨5⟩ ⟨12⟩ true ⟨5⟩ ⟨600⟩ ⟨25⟩ ⟨24⟩ false false false false false 2 true false false false false = true ∧
    cumpleRequisitosMiembroJuntaArt14 true true ⟨5⟩ ⟨5⟩ ⟨12⟩ true ⟨5⟩ ⟨600⟩ ⟨25⟩ ⟨24⟩ false false false false false 2 true false false false false = false ∧
    cumpleRequisitosMiembroJuntaArt14 true true ⟨6⟩ ⟨4⟩ ⟨11⟩ true ⟨5⟩ ⟨600⟩ ⟨25⟩ ⟨24⟩ false false false false false 2 true false false false false = false ∧
    cumpleRequisitosMiembroJuntaArt14 true true ⟨6⟩ ⟨4⟩ ⟨13⟩ true ⟨5⟩ ⟨600⟩ ⟨25⟩ ⟨24⟩ false false false false false 2 true false false false false = true ∧
    cumpleRequisitosMiembroJuntaArt14 true true ⟨6⟩ ⟨4⟩ ⟨12⟩ true ⟨4⟩ ⟨600⟩ ⟨25⟩ ⟨24⟩ false false false false false 2 true false false false false = false ∧
    cumpleRequisitosMiembroJuntaArt14 true true ⟨6⟩ ⟨4⟩ ⟨12⟩ true ⟨4⟩ ⟨599⟩ ⟨24⟩ ⟨24⟩ false false false false false 2 true false false false false = true ∧
    cumpleRequisitosMiembroJuntaArt14 true true ⟨6⟩ ⟨4⟩ ⟨12⟩ true ⟨4⟩ ⟨600⟩ ⟨24⟩ ⟨24⟩ false false false false false 2 true false false false false = false ∧
    cumpleRequisitosMiembroJuntaArt14 true true ⟨6⟩ ⟨4⟩ ⟨12⟩ true ⟨4⟩ ⟨599⟩ ⟨25⟩ ⟨24⟩ false false false false false 2 true false false false false = false ∧
    cumpleRequisitosMiembroJuntaArt14 true true ⟨6⟩ ⟨4⟩ ⟨12⟩ true ⟨5⟩ ⟨600⟩ ⟨25⟩ ⟨23⟩ false false false false false 2 true false false false false = false ∧
    cumpleRequisitosMiembroJuntaArt14 true true ⟨6⟩ ⟨4⟩ ⟨12⟩ true ⟨5⟩ ⟨600⟩ ⟨25⟩ ⟨25⟩ false false false false false 2 true false false false false = true ∧
    cumpleRequisitosMiembroJuntaArt14 true true ⟨6⟩ ⟨4⟩ ⟨12⟩ true ⟨5⟩ ⟨600⟩ ⟨25⟩ ⟨24⟩ false false false false false 1 true false false false false = true ∧
    cumpleRequisitosMiembroJuntaArt14 true true ⟨6⟩ ⟨4⟩ ⟨12⟩ true ⟨5⟩ ⟨600⟩ ⟨25⟩ ⟨24⟩ false false false false false 3 true false false false false = false := by
  decide

example :
    causalRemocionMiembroJuntaArt15 .inasistenciaInjustificada true 2 4 = (false, false) ∧
    causalRemocionMiembroJuntaArt15 .inasistenciaInjustificada true 3 4 = (true, false) ∧
    causalRemocionMiembroJuntaArt15 .inasistenciaInjustificada true 2 5 = (true, false) ∧
    debidoProcesoRemocionJuntaArt16 true true = true ∧
    ejercicioCompetenciaGeneralJuntaArt17 0 true true = false ∧
    ejercicioCompetenciaGeneralJuntaArt17 1 true true = true ∧
    ejercicioCompetenciaGeneralJuntaArt17 2 true true = true ∧
    ejercicioCompetenciaGeneralJuntaArt17 3 true true = true ∧
    ejercicioCompetenciaGeneralJuntaArt17 4 true true = false ∧
    ejercicioCompetenciaFinancieraJuntaArt18 true false true = true ∧
    competenciaMonetariaJuntaArt19 true true = true ∧
    reservaInformacionJuntaArt20 true true = true ∧
    integranteConsejoConsultivoArt21 true = true ∧
    sesionYQuorumJuntaArt22 2 0 false false = (false, false) ∧
    sesionYQuorumJuntaArt22 3 2 false false = (true, false) ∧
    sesionYQuorumJuntaArt22 3 3 false false = (true, true) ∧
    sesionYQuorumJuntaArt22 5 3 false false = (true, true) ∧
    sesionYQuorumJuntaArt22 6 3 false false = (false, false) ∧
    fueroCorteNacionalArt23 true = true ∧
    vigenciaResolucionJuntaArt24 false true false ⟨1⟩ false false = true ∧
    vigenciaResolucionJuntaArt24 false true false ⟨2⟩ false false = true ∧
    vigenciaResolucionJuntaArt24 false true false ⟨3⟩ false false = false ∧
    impugnacionActosJuntaArt25 true = true ∧
    atribucionPresidenteJuntaArt25_1 true = true ∧
    funcionSecretariaTecnicaJuntaArt25_3 true true = true ∧
    naturalezaBancoCentralArt26 false true = true ∧
    capacidadOperativaBCEArt26_1 true = true ∧
    autonomiaDecisionesTecnicasBCEArt27_1 true = true := by
  decide

example :
    reglaCapitalYCoberturaPerdidasBCEArt29 ⟨99999999⟩ false false ⟨30⟩ ⟨60⟩ true = false ∧
    reglaCapitalYCoberturaPerdidasBCEArt29 ⟨100000000⟩ false true ⟨29⟩ ⟨60⟩ true = true ∧
    reglaCapitalYCoberturaPerdidasBCEArt29 ⟨100000000⟩ false true ⟨30⟩ ⟨60⟩ true = true ∧
    reglaCapitalYCoberturaPerdidasBCEArt29 ⟨100000000⟩ false true ⟨31⟩ ⟨60⟩ true = false ∧
    reglaCapitalYCoberturaPerdidasBCEArt29 ⟨100000000⟩ false true ⟨30⟩ ⟨59⟩ true = true ∧
    reglaCapitalYCoberturaPerdidasBCEArt29 ⟨100000000⟩ false true ⟨30⟩ ⟨61⟩ true = false ∧
    resultadosDistribuiblesBCEArt30 .utilidadOperativaRealizada 500 = 500 ∧
    resultadosDistribuiblesBCEArt30 .gananciaRevalorizacionNoRealizada 500 = 0 ∧
    distribucionUtilidadesBCEArt30_1 ⟨29⟩ 10000 0 10000 0 3000 7000 0 = true ∧
    distribucionUtilidadesBCEArt30_1 ⟨30⟩ 10000 0 10000 0 3000 7000 0 = true ∧
    distribucionUtilidadesBCEArt30_1 ⟨31⟩ 10000 0 10000 0 3000 7000 0 = false ∧
    distribucionUtilidadesBCEArt30_1 ⟨30⟩ 10000 0 10000 0 2999 7001 0 = false ∧
    distribucionUtilidadesBCEArt30_1 ⟨30⟩ 10000 0 10000 49999 3000 7000 0 = true ∧
    distribucionUtilidadesBCEArt30_1 ⟨30⟩ 10000 0 10000 50000 0 10000 0 = true ∧
    distribucionUtilidadesBCEArt30_1 ⟨30⟩ 10000 0 10000 49999 1 9999 0 = true ∧
    distribucionUtilidadesBCEArt30_1 ⟨30⟩ 10000 0 10000 49999 0 10000 0 = false ∧
    plazosEstadosFinancierosBCEArt31 ⟨2⟩ ⟨30⟩ ⟨15⟩ true = true ∧
    plazosEstadosFinancierosBCEArt31 ⟨3⟩ ⟨30⟩ ⟨15⟩ true = true ∧
    plazosEstadosFinancierosBCEArt31 ⟨4⟩ ⟨30⟩ ⟨15⟩ true = false ∧
    plazosEstadosFinancierosBCEArt31 ⟨3⟩ ⟨29⟩ ⟨15⟩ true = true ∧
    plazosEstadosFinancierosBCEArt31 ⟨3⟩ ⟨31⟩ ⟨15⟩ true = false ∧
    plazosEstadosFinancierosBCEArt31 ⟨3⟩ ⟨30⟩ ⟨14⟩ true = true ∧
    plazosEstadosFinancierosBCEArt31 ⟨3⟩ ⟨30⟩ ⟨16⟩ true = false ∧
    informeAnualEconomiaBCEArt32 ⟨3⟩ true = true ∧
    informeAnualEconomiaBCEArt32 ⟨4⟩ true = true ∧
    informeAnualEconomiaBCEArt32 ⟨5⟩ true = false := by
  decide

example :
    reglaRespaldoCuatroSistemasBCEArt33 100 40 30 20 = (true, true, true, 10) ∧
    presupuestoAnualBCEArt34 0 ⟨15⟩ true = false ∧
    presupuestoAnualBCEArt34 1 ⟨15⟩ true = true ∧
    presupuestoAnualBCEArt34 11 ⟨15⟩ true = true ∧
    presupuestoAnualBCEArt34 12 ⟨15⟩ true = false ∧
    presupuestoAnualBCEArt34 11 ⟨14⟩ true = false ∧
    presupuestoAnualBCEArt34 11 ⟨16⟩ true = true ∧
    prelacionCreditosBCEArt35 true = true ∧
    comisionesYTarifasBCEArt36_1 true true = true ∧
    titularElegibleCuentaCorrienteBCEArt36_2 .entidadFinancieraNacional = true ∧
    titularElegibleCuentaCorrienteBCEArt36_2 .emisorMercadoValores = false ∧
    exencionTributariaBCEArt36_3 true = true ∧
    regimenEspecialContratacionBCEArt37 true = true ∧
    financiamientoYLineasContingentesBCEArt38 true false true false = true ∧
    representacionOrganismosInternacionalesBCEArt39 true = true ∧
    manejoRecursosPublicosBCEArt40 false true true true = true ∧
    pagosEInversionesSPNFArt41 .otraInstitucionEmpresaSPNF true true true = true ∧
    convenioCorresponsaliaBCEArt42 true = true ∧
    reporteOperacionesDivisasArt43 true true = true ∧
    depositosGarantiaJudicialLegalArt44 true = true ∧
    cuentasEspecialesCUTArt45 true false true = true ∧
    inembargabilidadActivosBCEArt46 true false = true ∧
    estatutoAdministrativoBCEArt47 true true = true ∧
    competenciaGerenteGeneralBCEArt49 true = true ∧
    designacionYPeriodoGerenteBCEArt50 true ⟨3⟩ 1 false = false ∧
    designacionYPeriodoGerenteBCEArt50 true ⟨4⟩ 1 false = true ∧
    designacionYPeriodoGerenteBCEArt50 true ⟨5⟩ 1 false = false ∧
    designacionYPeriodoGerenteBCEArt50 true ⟨4⟩ 2 false = false ∧
    regimenLaboralBCEArt51 true = true ∧
    inhabilidadesGerenteYServidoresBCEArt53 false 0 0 true = true ∧
    inhabilidadesGerenteYServidoresBCEArt53 false 1 0 true = false ∧
    inhabilidadesGerenteYServidoresBCEArt53 false 4 0 true = false ∧
    inhabilidadesGerenteYServidoresBCEArt53 false 5 0 true = true ∧
    inhabilidadesGerenteYServidoresBCEArt53 false 0 1 true = false ∧
    inhabilidadesGerenteYServidoresBCEArt53 false 0 2 true = false ∧
    inhabilidadesGerenteYServidoresBCEArt53 false 0 3 true = true := by
  decide

example :
    recopilacionYPublicacionEstadisticasBCEArt53_1 true true = true ∧
    publicacionEstadisticasWebBCEArt55 false true = true ∧
    prohibicionUsoInfoNoPublicaBCEArt55_2 true true = true ∧
    prohibicionFinanciamientoSectorPublicoBCEArt56 .recapitalizacionArt29 = true ∧
    prohibicionFinanciamientoSectorPublicoBCEArt56 .prestamoOAnticipoSectorPublico = false ∧
    prohibicionesOperativasBCEArt56_1 .operacionAutorizadaDePoliticaMonetaria = true ∧
    prohibicionesOperativasBCEArt56_1 .inversionAccionesOParticipaciones = false ∧
    ambitoControlCGEBCEArt57 true = true ∧
    auditoriaExternaBCEArt57_1 true ⟨2⟩ true = false ∧
    auditoriaExternaBCEArt57_1 true ⟨3⟩ true = true ∧
    auditoriaExternaBCEArt57_1 true ⟨4⟩ true = true ∧
    comiteAuditoriaBCEArt57_2 2 1 2 5 = false ∧
    comiteAuditoriaBCEArt57_2 3 1 2 5 = true ∧
    comiteAuditoriaBCEArt57_2 4 1 2 5 = false ∧
    comiteAuditoriaBCEArt57_2 3 2 2 5 = false ∧
    comiteAuditoriaBCEArt57_2 3 1 1 5 = false ∧
    comiteAuditoriaBCEArt57_2 3 1 3 5 = false ∧
    comiteAuditoriaBCEArt57_2 3 1 2 4 = false ∧
    comiteAuditoriaBCEArt57_2 3 1 2 6 = true ∧
    directorAuditoriaBancariaBCEArt57_3 ⟨9⟩ ⟨5⟩ 1 = false ∧
    directorAuditoriaBancariaBCEArt57_3 ⟨10⟩ ⟨5⟩ 1 = true ∧
    directorAuditoriaBancariaBCEArt57_3 ⟨11⟩ ⟨5⟩ 1 = true ∧
    directorAuditoriaBancariaBCEArt57_3 ⟨10⟩ ⟨4⟩ 1 = false ∧
    directorAuditoriaBancariaBCEArt57_3 ⟨10⟩ ⟨6⟩ 1 = false ∧
    directorAuditoriaBancariaBCEArt57_3 ⟨10⟩ ⟨5⟩ 2 = false ∧
    presupuestoSuperBancosPGEArt61 true = true ∧
    atribucionesSuperBancosArt62 0 true = false ∧
    atribucionesSuperBancosArt62 1 true = true ∧
    atribucionesSuperBancosArt62 3 true = true ∧
    atribucionesSuperBancosArt62 4 true = false ∧
    facultadRequerimientoInfoSuperBancosArt63 true = true ∧
    estructuraRegionalSuperBancosArt64 true = true ∧
    regimenLaboralSuperBancosArt65 true = true ∧
    fueroSupervisoresSuperBancosArt66 true = true ∧
    direccionSuperBancosArt67 true = true := by
  decide

example :
    requisitosSuperintendenteBancosArt68 true true ⟨9⟩ true true = false ∧
    requisitosSuperintendenteBancosArt68 true true ⟨10⟩ true true = true ∧
    requisitosSuperintendenteBancosArt68 true true ⟨11⟩ true true = true ∧
    funcionesSuperintendenteBancosArt69 true = true ∧
    actosControlSuperBancosArt71 true true = true ∧
    reservaInformesAuditoriaSuperBancosArt72 true ⟨1⟩ false false false = true ∧
    reservaInformesAuditoriaSuperBancosArt72 true ⟨2⟩ false false false = false ∧
    competenciaSEPSArt74 true true = true ∧
    regimenLaboralSEPSArt75 true = true ∧
    fueroSupervisoresSEPSArt76 true = true ∧
    reservaInformesAuditoriaSEPSArt77 true ⟨1⟩ false false false = true ∧
    reservaInformesAuditoriaSEPSArt77 true ⟨2⟩ false false false = false ∧
    competenciaSCVSArt78 true false = true ∧
    reglasCOSEDEReglaMenorCostoYPlazosArt80 ⟨9⟩ ⟨2⟩ ⟨20⟩ ⟨5000⟩ true = (true, true) ∧
    reglasCOSEDEReglaMenorCostoYPlazosArt80 ⟨10⟩ ⟨2⟩ ⟨20⟩ ⟨5000⟩ true = (true, true) ∧
    reglasCOSEDEReglaMenorCostoYPlazosArt80 ⟨11⟩ ⟨2⟩ ⟨20⟩ ⟨5000⟩ true = (false, true) ∧
    reglasCOSEDEReglaMenorCostoYPlazosArt80 ⟨10⟩ ⟨1⟩ ⟨20⟩ ⟨5000⟩ true = (true, true) ∧
    reglasCOSEDEReglaMenorCostoYPlazosArt80 ⟨10⟩ ⟨3⟩ ⟨20⟩ ⟨5000⟩ true = (false, true) ∧
    reglasCOSEDEReglaMenorCostoYPlazosArt80 ⟨10⟩ ⟨2⟩ ⟨19⟩ ⟨5000⟩ true = (true, true) ∧
    reglasCOSEDEReglaMenorCostoYPlazosArt80 ⟨10⟩ ⟨2⟩ ⟨21⟩ ⟨5000⟩ true = (false, true) ∧
    reglasCOSEDEReglaMenorCostoYPlazosArt80 ⟨10⟩ ⟨2⟩ ⟨20⟩ ⟨4999⟩ true = (true, true) ∧
    reglasCOSEDEReglaMenorCostoYPlazosArt80 ⟨10⟩ ⟨2⟩ ⟨20⟩ ⟨5001⟩ true = (true, false) ∧
    presupuestoCOSEDEArt81 true false = true ∧
    estructuraCOSEDEArt82 true = true ∧
    integracionDirectorioCOSEDEArt83 2 true 2 = false ∧
    integracionDirectorioCOSEDEArt83 3 true 2 = true ∧
    integracionDirectorioCOSEDEArt83 4 true 2 = false ∧
    integracionDirectorioCOSEDEArt83 3 true 1 = false ∧
    integracionDirectorioCOSEDEArt83 3 true 3 = false ∧
    requisitosDelegadoDirectorioCOSEDEArt84 true true ⟨4⟩ true true = false ∧
    requisitosDelegadoDirectorioCOSEDEArt84 true true ⟨5⟩ true true = true ∧
    requisitosDelegadoDirectorioCOSEDEArt84 true true ⟨6⟩ true true = true ∧
    funcionesDirectorioCOSEDEArt85 ⟨0⟩ true = false ∧
    funcionesDirectorioCOSEDEArt85 ⟨1⟩ true = true ∧
    funcionesDirectorioCOSEDEArt85 ⟨6⟩ true = true ∧
    funcionesDirectorioCOSEDEArt85 ⟨7⟩ true = false ∧
    sesionYQuorumDirectorioCOSEDEArt86 1 3 2 false = true ∧
    sesionYQuorumDirectorioCOSEDEArt86 2 3 2 false = true ∧
    sesionYQuorumDirectorioCOSEDEArt86 3 3 2 false = false ∧
    sesionYQuorumDirectorioCOSEDEArt86 2 3 1 false = false ∧
    sesionYQuorumDirectorioCOSEDEArt86 2 3 3 false = true ∧
    requisitosGerenteCOSEDEArt88 true true ⟨4⟩ true true false = false ∧
    requisitosGerenteCOSEDEArt88 true true ⟨5⟩ true true false = true ∧
    requisitosGerenteCOSEDEArt88 true true ⟨6⟩ true true false = true ∧
    reservaYSecretoCOSEDEArt89 true true = true ∧
    sujecionLimitacionesGerenteCOSEDEArt90 true = true ∧
    funcionesGerenteCOSEDEArt91 true = true := by
  decide

end LeyesEc.Fase7B.NivelA.COMF.Bloque01
