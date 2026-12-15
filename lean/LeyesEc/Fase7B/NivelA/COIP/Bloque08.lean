import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COIP.Bloque08

Formalización granular integral de las 102 unidades del Bloque08 del
**Código Orgánico Integral Penal (COIP)** (`codigo-organico-integral-penal`, `art-669` a
`disposicion-transitoria-vigesimo-segunda`):
- Libro III, Título I (cont.): Juezas y jueces de garantías penitenciarias (Arts. 669–671:
  incidentes orales y cumplimiento por instituciones públicas en 30 días) y Sistema Nacional
  de Rehabilitación Social (Arts. 672–677: Directorio trimestral, custodia estatal).
- Libro III, Título II y III: Centros de privación de libertad, niveles de seguridad,
  inteligencia penitenciaria, flagrancia hasta 24 horas, separación en 7 categorías, examen
  médico de ingreso, seguridad interna/externa, uso legítimo de la fuerza y medidas no
  privativas (Arts. 678–689).
- Libro III, Título IV: Medidas cautelares, fases y regímenes de rehabilitación social
  (Arts. 690–712: semiabierto desde 60 % de pena con exclusiones y riesgo alto, distribución
  laboral 10 % / 35 % / 25 % / 30 %, apoyo 1 año poslibertad, informes cada 6 meses),
  régimen de visitas (Arts. 713–718) y régimen disciplinario (Arts. 719–725.8: faltas leves,
  graves y gravísimas, sanciones de 30 días, 1 mes, 1 año, reincidencia 180 días, prescripción
  30 días, auto inicial 72h, notificación 24h, impugnación 3 días, prohibiciones absolutas).
- Libro III, Título V y VI: Repatriación (Arts. 727–730: pena remanente ≥ 6 meses, respuesta
  judicial reparación ≤ 10 días) y régimen penitenciario especial de riesgo alto (Arts. 731–734).
- Disposiciones Generales (1ª–5ª: multa aduanera 70 % y fraccionamiento en 12 meses) y
  Disposiciones Transitorias (1ª–22ª: plazos de 30, 60, 90, 150 y 180 días).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COIP.Bloque08

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-integral-penal"
def codigoPadre : String := "COIP"
def bloqueId : String := "Bloque08"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-669", "art-670", "art-671", "art-672", "art-673", "art-674", "art-675", "art-676"
  , "art-677", "art-678", "art-678-a", "art-678-b", "art-679", "art-680", "art-681", "art-682"
  , "art-683", "art-684", "art-685", "art-686", "art-687", "art-688", "art-689", "art-690"
  , "art-691", "art-692", "art-693", "art-694", "art-694-a", "art-695", "art-696", "art-697"
  , "art-698", "art-700", "art-701", "art-702", "art-703", "art-704", "art-705", "art-706"
  , "art-707", "art-708", "art-709", "art-710", "art-711", "art-712", "art-713", "art-714"
  , "art-715", "art-716", "art-717", "art-718", "art-719", "art-720", "art-721", "art-722"
  , "art-723", "art-724", "art-725", "art-725-1", "art-725-2", "art-725-3", "art-725-4"
  , "art-725-5", "art-725-6", "art-725-7", "art-725-8", "art-727", "art-728", "art-729"
  , "art-730", "art-731", "art-732", "art-733", "art-734", "disposicion-general-primera"
  , "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-transitoria-decima"
  , "disposicion-transitoria-decimo-primera", "disposicion-transitoria-decimo-segunda"
  , "disposicion-transitoria-decimo-tercera", "disposicion-transitoria-decimo-cuarta"
  , "disposicion-transitoria-decimo-quinta", "disposicion-transitoria-decimo-sexta"
  , "disposicion-transitoria-decimo-septima", "disposicion-transitoria-decimo-octava"
  , "disposicion-transitoria-decimo-novena", "disposicion-transitoria-vigesima"
  , "disposicion-transitoria-vigesimo-primera", "disposicion-transitoria-vigesimo-segunda"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive FinalidadSistemaRehabilitacionArt673 where
  | proteccionDerechosYGarantias
  | desarrolloCapacidades
  | rehabilitaciónIntegral
  | reinsercionSocialYEconomica
  | reconocidasInstrumentosInternacionales
  deriving DecidableEq, Repr, BEq

inductive TipoCentroRehabilitacionArt678 where
  | privacionProvisionalLibertad
  | rehabilitacionSocial
  | transitoOApremiosAdministradoGAD
  | centroMaximaSeguridadPorRiesgoAlto
  deriving DecidableEq, Repr, BEq

inductive NivelSeguridadCentroArt678_A where
  | maximaSeguridad
  | mediaSeguridad
  | minimaSeguridad
  deriving DecidableEq, Repr, BEq

inductive OrganoSeguridadCentroArt685 where
  | cuerpoSeguridadVigilanciaPenitenciaria
  | policiaNacional
  | fuerzasArmadasApoyoComplementario
  deriving DecidableEq, Repr, BEq

inductive FaseRehabilitacionArt692 where
  | informacionYDiagnostico
  | desarrolloIntegralPersonalizado
  | inclusionSocial
  | apoyoALiberados
  deriving DecidableEq, Repr, BEq

inductive NivelRiesgoIndividualArt694_A where
  | riesgoAlto
  | riesgoMedio
  | riesgoBajo
  deriving DecidableEq, Repr, BEq

inductive RegimenProgresivoArt696 where
  | cerrado
  | semiabierto
  | abierto
  deriving DecidableEq, Repr, BEq

inductive EjeTratamientoArt701 where
  | laboral
  | educacionCulturaDeporte
  | salud
  | vinculacionFamiliarYSocial
  | reinsercion
  deriving DecidableEq, Repr, BEq

structure DistribucionLaboralArt703 where
  indemnizacionDanos : CentavosUSD
  alimentosYFamiliares : CentavosUSD
  consumoPersonal : CentavosUSD
  fondoPropioSalida : CentavosUSD
  deriving DecidableEq, Repr, BEq

inductive ModalidadVisitaArt715 where
  | presencialOrdinaria
  | presencialReforzadaExcepcional
  | telematicaOTecnologica
  deriving DecidableEq, Repr, BEq

inductive ComponenteSeguridadPenitenciariaArt720 where
  | seguridadFisica
  | seguridadProcedimental
  | seguridadDinamica
  deriving DecidableEq, Repr, BEq

inductive GravedadFaltaDisciplinariaArt721 where
  | leve
  | grave
  | gravisima
  deriving DecidableEq, Repr, BEq

inductive FaltaLeveArt722 where
  | inobservarOrdenActividades
  | incumplirHorarios
  | arrojarBasuraFueraSitios
  | interferirConteo
  | descuidarAseoCelda
  | atentarSalubridad
  | desobedecerOrdenesServidores
  | grafitearOLogosDelictivos
  | noUsarPrendasAprobadas
  | faltarDePalabraAServidores
  deriving DecidableEq, Repr, BEq

inductive FaltaGravisimaArt724 where
  | portarArmasGanuzasOCelulares
  | fabricarArmasGanuzasOCelulares
  | prepararLicorODrogas
  | venderLicorDrogasOCigarrillos
  | implementarTiendasIlegales
  | atentarTransporteOServiciosBasicos
  | excavarTunelesOFosas
  | arrendarOVenderCeldasOBienes
  | negarseADiligenciasInjustificadamente
  | ponerEnRiesgoSeguridad
  | participarEnMotines
  | extorsionarDentroCentro
  | ofertarServiciosSexuales
  | venderOCederVisitaIntima
  | quemarCablesColchonesOEquipos
  | saquearAreasCentro
  | sustraerMedicinasOAlimentos
  | falsificarDocumentosMedicosOTratamiento
  | herirAPersonasEnCentro
  | construirBarricadas
  | contaminarEspaciosCentro
  | matarAPersonasEnCentro
  | dirigirOFinanciarDelitosDesdeCentro
  | introducirOCircularArticulosProhibidos
  | controlarPabellonesPorCoaccion
  | cobrarOVacunarPorServiciosBasicos
  | intimidarParaImpedirDenuncias
  | proselitismoOReclutamiento
  | planificarOEJecutarFugas
  | ordenarRepresaliasInternasOExternas
  | operarRedesTelecomunicacionNoAutorizadas
  deriving DecidableEq, Repr, BEq

inductive SancionDisciplinariaArt725 where
  | amonestacionEscrita
  | restriccionComunicacionesTreintaDias
  | restriccionVisitaFamiliarSocialUnMes
  | restriccionVisitaIntimaUnMes
  | trabajoComunitarioSinRegistroLaboral
  | sometimientoMaximaSeguridadOAsistenciaEspecial
  | regimenRestrictivoProcesadoGravisima
  deriving DecidableEq, Repr, BEq

inductive CriterioClasificacionEspecialArt732 where
  | vinculacionDelincuenciaOrganizadaOTerrorismo
  | naturalezaGravedadYPeligrosidad
  | jerarquiaOLiderazgoCriminal
  | riesgoFugaViolenciaOReorganizacion
  | conductaYAntecedentesDisciplinarios
  | amenazasContraPersonasOSeguridadCentro
  | amenazaSeguridadEstado
  deriving DecidableEq, Repr, BEq

inductive ResultadoAduaneroDG4 where
  | contravencionAdministrativaSetentaPorCiento
  | noticiaFiscaliaPorFraccionamientoReincidente
  | delitoPenalOrdinario
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Funciones ejecutables puras y totales por unidad operativa
-- ============================================================================

/-- Art. 669: vigilancia penitenciaria, visita hospitalaria a PPL enferma y control de reparación. -/
def controlCumplimientoPenitenciarioArt669 (trasladadoSaludPublica : Bool) : Bool × Bool :=
  (true, trasladadoSaludPublica)

/-- Art. 670: incidentes orales de ejecución y plazo de 30 días para cumplimiento por entidad pública. -/
def plazoCumplimientoInstitucionPublicaDiasArt670 : Dias := ⟨30⟩

def evaluarIncidenteEjecucionArt670 (implicaInstitucionPublica incumplimientoTotal : Bool)
    (diasTranscurridos : Dias) : Bool × Bool × Dias :=
  let remitirFiscalia := incumplimientoTotal || implicaInstitucionPublica
  let dentroPlazo := !implicaInstitucionPublica ||
                     diasTranscurridos.valor ≤ plazoCumplimientoInstitucionPublicaDiasArt670.valor
  (remitirFiscalia, dentroPlazo, if implicaInstitucionPublica then plazoCumplimientoInstitucionPublicaDiasArt670 else ⟨0⟩)

/-- Art. 671: orden de libertad por juez de garantías penitenciarias en casos de remisión. -/
def ordenarLibertadPorRemisionArt671 (aplicaRemisionLegal : Bool) : Bool :=
  aplicaRemisionLegal

/-- Art. 675: sesiones ordinarias del Directorio del Organismo Técnico al menos cada trimestre (3 meses). -/
def periodicidadMaximaDirectorioMesesArt675 : Meses := ⟨3⟩

def sesionDirectorioEnPlazoTrimestralArt675 (mesesDesdeUltimaSesion : Meses) (sesionExtraordinaria : Bool) : Bool :=
  sesionExtraordinaria || mesesDesdeUltimaSesion.valor ≤ periodicidadMaximaDirectorioMesesArt675.valor

/-- Art. 676: responsabilidad estatal por violaciones de derechos de PPL bajo custodia. -/
def responsabilidadEstadoCustodiaPPLArt676 (accionUOmisionServidorViolaDerechos : Bool) : Bool :=
  accionUOmisionServidorViolaDerechos

/-- Art. 678: determinación de centro según situación procesal, materia de tránsito/alimentos y riesgo alto. -/
def ubicacionCentroPorRiesgoYEstadoArt678
    (tieneSentenciaCondenatoria esTransitoOAlimentosConGAD riesgoAlto : Bool) :
    TipoCentroRehabilitacionArt678 :=
  if riesgoAlto then .centroMaximaSeguridadPorRiesgoAlto
  else if esTransitoOAlimentosConGAD then .transitoOApremiosAdministradoGAD
  else if tieneSentenciaCondenatoria then .rehabilitacionSocial
  else .privacionProvisionalLibertad

/-- Art. 678-B: la inteligencia penitenciaria es preventiva y nunca sustituye la investigación penal. -/
def inteligenciaPenitenciariaSustituyeInvestigacionArt678_B : Bool :=
  false

/-- Art. 679: ingreso solo con orden competente; aprehensión por flagrancia no excede 24 horas. -/
def topePrivacionFlagranciaHorasArt679 : Horas := ⟨24⟩

def ingresoCentroDetencionValidoArt679 (ordenAutoridadCompetente esFlagrancia : Bool)
    (horasPrivacion : Horas) : Bool :=
  if esFlagrancia then horasPrivacion.valor ≤ topePrivacionFlagranciaHorasArt679.valor
  else ordenAutoridadCompetente

/-- Art. 681: registro de PPL y constancia obligatoria de fallecimiento. -/
def registroIngresoYFallecimientoArt681 (registradaAlIngreso fallecio constanciaMuerte : Bool) : Bool :=
  registradaAlIngreso && (!fallecio || constanciaMuerte)

/-- Art. 682: separación obligatoria en 7 categorías dentro de centros de privación de libertad. -/
def debenEstarSeparadosArt682
    (distintaSituacionProcesal distintoSexo unoViolento otroPrioritario transitoVsOtro protegidoVsOtro contravencionVsDelito : Bool) :
    Bool :=
  distintaSituacionProcesal || distintoSexo || unoViolento || otroPrioritario ||
  transitoVsOtro || protegidoVsOtro || contravencionVsDelito

/-- Art. 683: examen médico previo al ingreso en salud pública y denuncia fiscal ante signos de tortura. -/
def evaluarExamenMedicoIngresoArt683 (realizadoEnSaludPublica signosTortura : Bool) : Bool × Bool :=
  (realizadoEnSaludPublica, realizadoEnSaludPublica && signosTortura)

/-- Art. 685: competencias de seguridad interna, externa y apoyo excepcional de FF.AA. previa justificación. -/
def organoSeguridadCompetenteArt685
    (esSeguridadExterna graveAlteracionYCapacidadesSuperadas ordenEstadoExcepcion : Bool) :
    OrganoSeguridadCentroArt685 :=
  if !esSeguridadExterna then .cuerpoSeguridadVigilanciaPenitenciaria
  else if graveAlteracionYCapacidadesSuperadas || ordenEstadoExcepcion then .fuerzasArmadasApoyoComplementario
  else .policiaNacional

/-- Art. 686: uso excepcional legítimo de la fuerza solo ante supuestos taxativos y principios legales. -/
def procedeUsoLegitimoFuerzaArt686
    (motinOAlteracionGrave evitarFuga salvaguardarVidaOIntegridad observaPrincipiosLegales : Bool) : Bool :=
  observaPrincipiosLegales && (motinOAlteracionGrave || evitarFuga || salvaguardarVidaOIntegridad)

/-- Art. 689: sanción triple (penal, civil y administrativa) por inobservar ejecución no privativa. -/
def sancionInobservanciaNoPrivativaArt689 (inobservaDeberMedios : Bool) : Bool × Bool × Bool :=
  (inobservaDeberMedios, inobservaDeberMedios, inobservaDeberMedios)

/-- Art. 691: traslado de persona con medida cautelar por 5 causales y comunicación inmediata al juez. -/
def procedeTrasladoMedidaCautelarArt691
    (causalSeguridadPrevencionProselitismoSaludOPsiquiatria comunicadoAlJuez : Bool) : Bool :=
  causalSeguridadPrevencionProselitismoSaludOPsiquiatria && comunicadoAlJuez

/-- Art. 693: ejecución de pena privativa en centro autorizado dispuesto por Organismo Técnico. -/
def centroCumplimientoAutorizadoArt693 (autorizadoPorOrganismoTecnico conformeDecisionJudicial : Bool) : Bool :=
  autorizadoPorOrganismoTecnico && conformeDecisionJudicial

/-- Art. 694-A: correspondencia directa entre clasificación de riesgo individual y nivel de seguridad. -/
def nivelSeguridadPorRiesgoArt694_A : NivelRiesgoIndividualArt694_A → NivelSeguridadCentroArt678_A
  | .riesgoAlto => .maximaSeguridad
  | .riesgoMedio => .mediaSeguridad
  | .riesgoBajo => .minimaSeguridad

/-- Art. 696: solicitud directa de cambio de régimen por la PPL si cumple requisitos y autoridad omite pedirlo. -/
def puedeSolicitarCambioRegimenArt696 (cumplePlanYRequisitos autoridadYaSolicito : Bool) : Bool :=
  cumplePlanYRequisitos && !autoridadYaSolicito

/-- Art. 698: acceso al régimen semiabierto (≥ 60 % pena, sin delitos excluidos, sin riesgo alto). -/
def porcentajeMinimoSemiabiertoBpsArt698 : PuntosBase := ⟨6000⟩

def procedeRegimenSemiabiertoArt698
    (penaTotalDias diasCumplidos : Dias)
    (cumpleRequisitosProgresivos delitoExcluido : Bool)
    (riesgo : NivelRiesgoIndividualArt694_A) : Bool :=
  penaTotalDias.valor > 0 &&
  diasCumplidos.valor * 10000 ≥ penaTotalDias.valor * porcentajeMinimoSemiabiertoBpsArt698.valor &&
  cumpleRequisitosProgresivos &&
  !delitoExcluido &&
  riesgo != .riesgoAlto

/-- Art. 702: prohibición absoluta de carácter aflictivo o correctivo en el trabajo penitenciario. -/
def trabajoTieneCaracterAflictivoArt702 : Bool :=
  false

/-- Art. 703: distribución exacta 10 % / 35 % / 25 % / 30 % del salario neto tras aportes de seguridad social. -/
def bpsIndemnizacionLaboralArt703 : PuntosBase := ⟨1000⟩
def bpsAlimentosLaboralArt703 : PuntosBase := ⟨3500⟩
def bpsConsumoPersonalLaboralArt703 : PuntosBase := ⟨2500⟩
def bpsFondoSalidaLaboralArt703 : PuntosBase := ⟨3000⟩

def distribuirRetribucionLaboralArt703 (retribucionNetaCentavos : CentavosUSD)
    (esSoloAseoYConservacion : Bool) : DistribucionLaboralArt703 :=
  if esSoloAseoYConservacion then
    { indemnizacionDanos := ⟨0⟩, alimentosYFamiliares := ⟨0⟩, consumoPersonal := ⟨0⟩, fondoPropioSalida := ⟨0⟩ }
  else
    { indemnizacionDanos := ⟨aplicarPuntosBase retribucionNetaCentavos.valor bpsIndemnizacionLaboralArt703⟩
    , alimentosYFamiliares := ⟨aplicarPuntosBase retribucionNetaCentavos.valor bpsAlimentosLaboralArt703⟩
    , consumoPersonal := ⟨aplicarPuntosBase retribucionNetaCentavos.valor bpsConsumoPersonalLaboralArt703⟩
    , fondoPropioSalida := ⟨aplicarPuntosBase retribucionNetaCentavos.valor bpsFondoSalidaLaboralArt703⟩
    }

/-- Art. 704: obligatoriedad de educación inicial, básica y bachillerato si no fue aprobada previamente. -/
def esEducacionObligatoriaPPLArt704 (aproboInicialBasicaYBachillerato : Bool) : Bool :=
  !aproboInicialBasicaYBachillerato

/-- Art. 707: apoyo pospenitenciario durante 1 año siguiente a la recuperación de la libertad. -/
def duracionApoyoLiberadoAniosArt707 : Anios := ⟨1⟩

def enVentanaApoyoLiberadoArt707 (aniosDesdeLibertad : Anios) : Bool :=
  aniosDesdeLibertad.valor ≤ duracionApoyoLiberadoAniosArt707.valor

/-- Art. 710: obligatoriedad de programas específicos para grupos de atención prioritaria en privación. -/
def requiereProgramaEspecificoArt710 (adultoMayor embarazada discapacidad enfermedadCatastrofica : Bool) : Bool :=
  adultoMayor || embarazada || discapacidad || enfermedadCatastrofica

/-- Art. 711: presentación semestral (cada 6 meses) de informes técnicos de progreso de PPL. -/
def periodicidadInformeProgresoMesesArt711 : Meses := ⟨6⟩

def informeProgresoEnPlazoSemestralArt711 (mesesTranscurridos : Meses) : Bool :=
  mesesTranscurridos.valor ≤ periodicidadInformeProgresoMesesArt711.valor

/-- Art. 712: certificados educativos sin mención a la privación de libertad. -/
def esCertificadoValidoSinEstigmaArt712 (avalaCapacidades mencionaPrivacionLibertad : Bool) : Bool :=
  avalaCapacidades && !mencionaPrivacionLibertad

/-- Art. 714: derecho de la PPL a negar visitas mediante listado modificable entregado a administración. -/
def visitaAutorizadaPorPPLArt714 (enListadoNoAutorizados : Bool) : Bool :=
  !enListadoNoAutorizados

/-- Art. 715: modalidad de visita (telemática por regla en máxima seguridad/riesgo alto; presencial reforzada si motivada). -/
def modalidadVisitaPermitidaArt715 (enMaximaSeguridadORiesgoAltoOAlerta resolucionMotivadaPresencial : Bool) :
    ModalidadVisitaArt715 :=
  if !enMaximaSeguridadORiesgoAltoOAlerta then .presencialOrdinaria
  else if resolucionMotivadaPresencial then .presencialReforzadaExcepcional
  else .telematicaOTecnologica

/-- Art. 717: prohibición absoluta de visitas nocturnas; defensores admitidos cualquier día en horario autorizado. -/
def horarioVisitaPermitidoArt717 (esHorarioNocturno esDefensorTecnico diaOrdinarioVisita : Bool) : Bool :=
  if esHorarioNocturno then false
  else esDefensorTecnico || diaOrdinarioVisita

/-- Art. 718: detención y puesta a órdenes por ingreso de armas, alcohol, drogas o comunicaciones. -/
def detenerPorIngresoObjetosIlegalesArt718 (descubiertoConObjetoProhibido : Bool) : Bool :=
  descubiertoConObjetoProhibido

/-- Art. 721: independencia absoluta entre sanción disciplinaria penitenciaria e investigación penal. -/
def sancionDisciplinariaIndependientePenalArt721 : Bool :=
  true

/-- Art. 723: falta grave por posesión de animales salvo los de proyectos productivos institucionales. -/
def esFaltaGravePorAnimalArt723 (poseeAnimalEnCentro esDeProyectoProductivoInstitucional : Bool) : Bool :=
  poseeAnimalEnCentro && !esDeProyectoProductivoInstitucional

/-- Art. 725.1: determinación de sanciones disciplinarias (30d comunicaciones, 180d reincidencia, 1 año máx. seg.). -/
def duracionRestriccionComunicacionesDiasArt725_1 : Dias := ⟨30⟩
def ventanaReincidenciaDisciplinariaDiasArt725_1 : Dias := ⟨180⟩
def topeMaximaSeguridadSancionAniosArt725_1 : Anios := ⟨1⟩

def determinarSancionDisciplinariaArt725_1
    (gravedad : GravedadFaltaDisciplinariaArt721)
    (esReincidente : Bool) (diasDesdeFaltaAnterior : Dias)
    (esProcesadoSinSentencia esComunicacionConDefensor : Bool) :
    SancionDisciplinariaArt725 × Dias × Anios :=
  let reincideEnVentana := esReincidente && diasDesdeFaltaAnterior.valor ≤ ventanaReincidenciaDisciplinariaDiasArt725_1.valor
  match gravedad with
  | .leve =>
      if reincideEnVentana then (.restriccionVisitaFamiliarSocialUnMes, ⟨30⟩, ⟨0⟩)
      else if esComunicacionConDefensor then (.amonestacionEscrita, ⟨0⟩, ⟨0⟩)
      else (.restriccionComunicacionesTreintaDias, duracionRestriccionComunicacionesDiasArt725_1, ⟨0⟩)
  | .grave =>
      if reincideEnVentana then
        if esProcesadoSinSentencia then (.regimenRestrictivoProcesadoGravisima, ⟨0⟩, topeMaximaSeguridadSancionAniosArt725_1)
        else (.sometimientoMaximaSeguridadOAsistenciaEspecial, ⟨0⟩, topeMaximaSeguridadSancionAniosArt725_1)
      else (.restriccionVisitaFamiliarSocialUnMes, ⟨30⟩, ⟨0⟩)
  | .gravisima =>
      if esProcesadoSinSentencia then (.regimenRestrictivoProcesadoGravisima, ⟨0⟩, topeMaximaSeguridadSancionAniosArt725_1)
      else (.sometimientoMaximaSeguridadOAsistenciaEspecial, ⟨0⟩, topeMaximaSeguridadSancionAniosArt725_1)

/-- Art. 725.2: prescripción de la potestad sancionadora disciplinaria en 30 días desde conocimiento. -/
def prescripcionDisciplinariaDiasArt725_2 : Dias := ⟨30⟩

def potestadDisciplinariaPrescritaArt725_2 (diasDesdeConocimiento : Dias) : Bool :=
  diasDesdeConocimiento.valor > prescripcionDisciplinariaDiasArt725_2.valor

/-- Art. 725.3: exigencia previa de informe del equipo de información y diagnóstico para sancionar. -/
def puedeImponerSancionConInformeArt725_3 (existeInformeEquipoDiagnostico : Bool) : Bool :=
  existeInformeEquipoDiagnostico

/-- Art. 725.4: procedimiento disciplinario (auto inicial ≤ 72 horas, notificación ≤ 24 horas). -/
def plazoAutoInicialDisciplinarioHorasArt725_4 : Horas := ⟨72⟩
def plazoNotificacionInicialDisciplinarioHorasArt725_4 : Horas := ⟨24⟩

def plazosProcedimientoDisciplinarioArt725_4 (horasHastaAuto horasHastaNotificacion : Horas) : Bool :=
  horasHastaAuto.valor ≤ plazoAutoInicialDisciplinarioHorasArt725_4.valor &&
  horasHastaNotificacion.valor ≤ plazoNotificacionInicialDisciplinarioHorasArt725_4.valor

/-- Art. 725.5: notificación de sanción en 24 horas bajo sanción de cesación de funciones. -/
def terminoNotificacionSancionHorasArt725_5 : Horas := ⟨24⟩

def notificacionSancionEnTerminoArt725_5 (horasDesdeImposicion : Horas) : Bool × Bool :=
  let enTermino := horasDesdeImposicion.valor ≤ terminoNotificacionSancionHorasArt725_5.valor
  (enTermino, !enTermino)

/-- Art. 725.6: impugnación ante juez de garantías penitenciarias en término de 3 días. -/
def terminoImpugnacionSancionDiasArt725_6 : Dias := ⟨3⟩

def impugnacionDisciplinariaEnTerminoArt725_6 (diasDesdeEmision : Dias) : Bool :=
  diasDesdeEmision.valor ≤ terminoImpugnacionSancionDiasArt725_6.valor

/-- Art. 725.8: prohibición absoluta de tratos crueles, aislamiento prolongado, privación de agua/sueño. -/
def esMedidaDisciplinariaProhibidaArt725_8 (esTratoDegradanteOAislamientoProlongado : Bool) : Bool :=
  esTratoDegradanteOAislamientoProlongado

/-- Art. 727: marco habilitante de repatriación activa y pasiva por tratado o reciprocidad. -/
def procedeRepatriacionMarcoArt727 (existeInstrumentoOReciprocidad sentenciaPrivativaLibertad : Bool) : Bool :=
  existeInstrumentoOReciprocidad && sentenciaPrivativaLibertad

/-- Art. 728: prohibición absoluta de modificar la duración de pena extranjera en repatriación. -/
def puedeModificarDuracionPenaRepatriadaArt728 : Bool :=
  false

/-- Art. 729: seis requisitos concurrentes de repatriación incluyendo pena remanente ≥ 6 meses. -/
def minimoPenaRemanenteRepatriacionMesesArt729 : Meses := ⟨6⟩

def cumpleCondicionesRepatriacionArt729
    (sentenciaFirme esNacionalDestino dobleIncriminacion consentimientoInformado aprobacionEstados : Bool)
    (penaPorCumplirMeses : Meses) : Bool :=
  sentenciaFirme &&
  esNacionalDestino &&
  penaPorCumplirMeses.valor ≥ minimoPenaRemanenteRepatriacionMesesArt729.valor &&
  dobleIncriminacion &&
  consentimientoInformado &&
  aprobacionEstados

/-- Art. 730: respuesta judicial sobre pago de reparación integral en repatriación en máximo 10 días. -/
def plazoRespuestaReparacionRepatriacionDiasArt730 : Dias := ⟨10⟩

def plazoRespuestaReparacionRepatriacionArt730 (diasRespuestaJuez : Dias) : Bool :=
  diasRespuestaJuez.valor ≤ plazoRespuestaReparacionRepatriacionDiasArt730.valor

/-- Art. 731: aplicación preventiva o ejecutoria del régimen penitenciario especial por riesgo alto. -/
def aplicaRegimenPenitenciarioEspecialArt731 (riesgo : NivelRiesgoIndividualArt694_A)
    (sentenciadoOLlamadoAJuicioOPrisionPreventiva : Bool) : Bool :=
  riesgo == .riesgoAlto && sentenciadoOLlamadoAJuicioOPrisionPreventiva

/-- Art. 733: revisión periódica obligatoria si persona en máxima seguridad no tiene sentencia ejecutoriada. -/
def requiereRevisionPeriodicaMaxSeguridadArt733 (tieneSentenciaEjecutoriada : Bool) : Bool :=
  !tieneSentenciaEjecutoriada

/-- Disposición General Tercera: extinción automática de multas en repatriación de extranjeros sentenciados. -/
def extingueMultaPorRepatriacionDG3 (esExtranjeroRepatriado : Bool) : Bool :=
  esExtranjeroRepatriado

/-- Disposición General Cuarta: multa aduanera del 70 % bajo umbral y fraccionamiento en 12 meses. -/
def bpsMultaContravencionAduaneraDG4 : PuntosBase := ⟨7000⟩
def ventanaFraccionamientoAduaneroMesesDG4 : Meses := ⟨12⟩

def evaluarInfraccionAduaneraDG4 (valorMercanciaCentavos umbralPenalCentavos : CentavosUSD)
    (multaPenalCentavos : CentavosUSD) (esFraccionadoConUnidad : Bool)
    (mesesEntreActos : Meses) : ResultadoAduaneroDG4 × CentavosUSD :=
  if valorMercanciaCentavos.valor > umbralPenalCentavos.valor then
    (.delitoPenalOrdinario, multaPenalCentavos)
  else if esFraccionadoConUnidad && mesesEntreActos.valor ≤ ventanaFraccionamientoAduaneroMesesDG4.valor then
    (.noticiaFiscaliaPorFraccionamientoReincidente, ⟨0⟩)
  else
    (.contravencionAdministrativaSetentaPorCiento,
     ⟨aplicarPuntosBase multaPenalCentavos.valor bpsMultaContravencionAduaneraDG4⟩)

/-- Disposiciones Transitorias Sexta a Vigésimo Segunda: plazos institucionales de implementación. -/
def plazoViolenciaCJ_DiasDT6 : Dias := ⟨150⟩
def plazoOrganizacionViolenciaEnTerminoDT6 (d : Dias) : Bool := d.valor ≤ plazoViolenciaCJ_DiasDT6.valor

def plazoEvaluacionSaludMentalPPL_DiasDT7 : Dias := ⟨90⟩
def plazoEvaluacionTrastornoPPL_DT7 (d : Dias) : Bool := d.valor ≤ plazoEvaluacionSaludMentalPPL_DiasDT7.valor

def plazoReglamentosFGE_DiasDT8 : Dias := ⟨60⟩
def plazoReglamentosFGE_DT8 (d : Dias) : Bool := d.valor ≤ plazoReglamentosFGE_DiasDT8.valor

def plazoReglamentosLibroII_DiasDT9 : Dias := ⟨150⟩
def plazoReglamentosLibroII_DT9 (d : Dias) : Bool := d.valor ≤ plazoReglamentosLibroII_DiasDT9.valor

def plazoMediacionAdolescentesDiasDT10 : Dias := ⟨150⟩
def plazoMediacionAdolescentesDT10 (d : Dias) : Bool := d.valor ≤ plazoMediacionAdolescentesDiasDT10.valor

def plazoConformacionSNRS_DiasDT11 : Dias := ⟨60⟩
def plazoConformacionOrganismoSNRS_DT11 (d : Dias) : Bool := d.valor ≤ plazoConformacionSNRS_DiasDT11.valor

def plazoReglamentoLibroIII_DiasDT12 : Dias := ⟨60⟩
def plazoReglamentoLibroIII_DT12 (d : Dias) : Bool := d.valor ≤ plazoReglamentoLibroIII_DiasDT12.valor

def plazoNormativaTransitoDiasDT13 : Dias := ⟨60⟩
def plazoNormativaTransitoNoPrivativaDT13 (d : Dias) : Bool := d.valor ≤ plazoNormativaTransitoDiasDT13.valor

def plazoReglamentoNinosPPL_DiasDT14 : Dias := ⟨150⟩
def plazoReglamentoNinosPPL_DT14 (d : Dias) : Bool := d.valor ≤ plazoReglamentoNinosPPL_DiasDT14.valor

def plazoTablaSustanciasDiasDT15 : Dias := ⟨90⟩
def plazoTablaSustanciasDT15 (d : Dias) : Bool := d.valor ≤ plazoTablaSustanciasDiasDT15.valor

def plazoRecursosCJ_DiasDT16 : Dias := ⟨90⟩
def plazoRecursosCJ_DT16 (d : Dias) : Bool := d.valor ≤ plazoRecursosCJ_DiasDT16.valor

def plazoCapacitacionCOIP_DiasDT17 : Dias := ⟨30⟩
def plazoInicioCapacitacionDT17 (d : Dias) : Bool := d.valor ≤ plazoCapacitacionCOIP_DiasDT17.valor

def plazoCorreoNotificacionesDiasDT18 : Dias := ⟨150⟩
def plazoCorreoNotificacionesDT18 (d : Dias) : Bool := d.valor ≤ plazoCorreoNotificacionesDiasDT18.valor

def plazoVigilanciaElectronicaDiasDT19 : Dias := ⟨150⟩
def plazoVigilanciaElectronicaDT19 (d : Dias) : Bool := d.valor ≤ plazoVigilanciaElectronicaDiasDT19.valor

def plazoDefensaVictimasDiasDT20 : Dias := ⟨60⟩
def plazoDefensaVictimasDT20 (d : Dias) : Bool := d.valor ≤ plazoDefensaVictimasDiasDT20.valor

/-- Disposición Transitoria Vigésimo Primera: competencia ministerial hasta nombramiento de jueces penitenciarios. -/
def competenteEjecucionTransitoriaDT21 (juecesPenitenciariosNombrados : Bool) : Bool :=
  !juecesPenitenciariosNombrados

def plazoAcreditacionPeritosDiasDT22 : Dias := ⟨180⟩
def plazoAcreditacionPeritosSaludDT22 (d : Dias) : Bool := d.valor ≤ plazoAcreditacionPeritosDiasDT22.valor

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % del Bloque08 (102/102 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-669", categoria := .regla_determinista, resumen := "Comparecencia telemática, visita médica hospitalaria, visitas a víctimas y control de pena y reparación.", funcionesAsociadas := ["controlCumplimientoPenitenciarioArt669"] }
  , { unidadId := "art-670", categoria := .regla_determinista, resumen := "Incidentes orales de ejecución y plazo de 30 días para cumplimiento por instituciones públicas.", funcionesAsociadas := ["evaluarIncidenteEjecucionArt670"] }
  , { unidadId := "art-671", categoria := .regla_determinista, resumen := "Orden de libertad dictada por juez de garantías penitenciarias en casos de remisión.", funcionesAsociadas := ["ordenarLibertadPorRemisionArt671"] }
  , { unidadId := "art-672", categoria := .definicion, resumen := "Definición del Sistema Nacional de Rehabilitación Social.", funcionesAsociadas := [] }
  , { unidadId := "art-673", categoria := .definicion, resumen := "Cinco finalidades del Sistema Nacional de Rehabilitación Social.", funcionesAsociadas := ["FinalidadSistemaRehabilitacionArt673"] }
  , { unidadId := "art-674", categoria := .no_operativa, resumen := "Norma orgánica de creación y veintiséis atribuciones del Organismo Técnico del SNRS.", funcionesAsociadas := [] }
  , { unidadId := "art-675", categoria := .regla_determinista, resumen := "Integración del Directorio del Organismo Técnico y sesiones ordinarias al menos cada trimestre.", funcionesAsociadas := ["sesionDirectorioEnPlazoTrimestralArt675"] }
  , { unidadId := "art-676", categoria := .regla_determinista, resumen := "Custodia estatal de PPL y responsabilidad por acciones u omisiones violatorias de derechos.", funcionesAsociadas := ["responsabilidadEstadoCustodiaPPLArt676"] }
  , { unidadId := "art-677", categoria := .no_operativa, resumen := "Funciones administrativas del Centro de formación y capacitación penitenciaria.", funcionesAsociadas := [] }
  , { unidadId := "art-678", categoria := .definicion, resumen := "Clasificación tipológica de centros de privación de libertad, sección flagrancia y riesgo alto.", funcionesAsociadas := ["TipoCentroRehabilitacionArt678", "ubicacionCentroPorRiesgoYEstadoArt678"] }
  , { unidadId := "art-678-a", categoria := .definicion, resumen := "Clasificación de centros según nivel de seguridad: máxima, media y mínima.", funcionesAsociadas := ["NivelSeguridadCentroArt678_A"] }
  , { unidadId := "art-678-b", categoria := .regla_derrotable, resumen := "Subsistema de Inteligencia Penitenciaria con función preventiva sin sustituir investigación penal.", funcionesAsociadas := ["inteligenciaPenitenciariaSustituyeInvestigacionArt678_B"] }
  , { unidadId := "art-679", categoria := .regla_determinista, resumen := "Ingreso únicamente con orden competente y tope de 24 horas en aprehensión por flagrancia.", funcionesAsociadas := ["ingresoCentroDetencionValidoArt679"] }
  , { unidadId := "art-680", categoria := .no_operativa, resumen := "Remisión de estructura orgánica funcional de centros al reglamento respectivo.", funcionesAsociadas := [] }
  , { unidadId := "art-681", categoria := .regla_determinista, resumen := "Registro obligatorio de cada persona interna y constancia de fallecimiento.", funcionesAsociadas := ["registroIngresoYFallecimientoArt681"] }
  , { unidadId := "art-682", categoria := .regla_determinista, resumen := "Siete reglas de separación obligatoria de personas privadas de libertad.", funcionesAsociadas := ["debenEstarSeparadosArt682"] }
  , { unidadId := "art-683", categoria := .regla_determinista, resumen := "Examen médico previo al ingreso en salud pública y denuncia fiscal por indicios de tortura.", funcionesAsociadas := ["evaluarExamenMedicoIngresoArt683"] }
  , { unidadId := "art-684", categoria := .no_operativa, resumen := "Disposición administrativa sobre infraestructura, equipamiento y proyectos de inversión.", funcionesAsociadas := [] }
  , { unidadId := "art-685", categoria := .regla_derrotable, resumen := "Competencias de seguridad interna, perimetral y apoyo excepcional de FF.AA. previa justificación.", funcionesAsociadas := ["OrganoSeguridadCentroArt685", "organoSeguridadCompetenteArt685"] }
  , { unidadId := "art-686", categoria := .regla_derrotable, resumen := "Uso excepcional legítimo de la fuerza en motines, graves alteraciones o evasiones.", funcionesAsociadas := ["procedeUsoLegitimoFuerzaArt686"] }
  , { unidadId := "art-687", categoria := .no_operativa, resumen := "Atribución de dirección y administración de centros a autoridad competente designada.", funcionesAsociadas := [] }
  , { unidadId := "art-688", categoria := .no_operativa, resumen := "Competencia orgánica del Organismo Técnico sobre medidas y penas no privativas.", funcionesAsociadas := [] }
  , { unidadId := "art-689", categoria := .regla_determinista, resumen := "Deber de prestar medios para medidas no privativas y responsabilidad penal, civil y administrativa.", funcionesAsociadas := ["sancionInobservanciaNoPrivativaArt689"] }
  , { unidadId := "art-690", categoria := .no_operativa, resumen := "Finalidad ocupacional y formativa durante medidas cautelares o apremio personal.", funcionesAsociadas := [] }
  , { unidadId := "art-691", categoria := .regla_determinista, resumen := "Cinco causales taxativas de traslado en medidas cautelares con comunicación inmediata al juez.", funcionesAsociadas := ["procedeTrasladoMedidaCautelarArt691"] }
  , { unidadId := "art-692", categoria := .definicion, resumen := "Cuatro fases del modelo de atención integral del régimen de rehabilitación social.", funcionesAsociadas := ["FaseRehabilitacionArt692"] }
  , { unidadId := "art-693", categoria := .regla_determinista, resumen := "Cumplimiento de pena privativa en centro autorizado dispuesto por Organismo Técnico.", funcionesAsociadas := ["centroCumplimientoAutorizadoArt693"] }
  , { unidadId := "art-694", categoria := .definicion, resumen := "Niveles de seguridad de ubicación poblacional (máxima, media y mínima seguridad).", funcionesAsociadas := [] }
  , { unidadId := "art-694-a", categoria := .definicion, resumen := "Clasificación individual de riesgo (alto, medio, bajo) asociada a nivel de seguridad.", funcionesAsociadas := ["NivelRiesgoIndividualArt694_A", "nivelSeguridadPorRiesgoArt694_A"] }
  , { unidadId := "art-695", categoria := .definicion, resumen := "Definición del sistema de progresividad de la ejecución de la pena.", funcionesAsociadas := [] }
  , { unidadId := "art-696", categoria := .regla_determinista, resumen := "Tres regímenes progresivos y legitimación directa de la PPL si la autoridad omite solicitar cambio.", funcionesAsociadas := ["RegimenProgresivoArt696", "puedeSolicitarCambioRegimenArt696"] }
  , { unidadId := "art-697", categoria := .definicion, resumen := "Definición del régimen cerrado al inicio del cumplimiento de la pena.", funcionesAsociadas := [] }
  , { unidadId := "art-698", categoria := .regla_derrotable, resumen := "Régimen semiabierto desde 60 % de la pena con grillete, exclusiones delictivas y exclusión por riesgo alto.", funcionesAsociadas := ["procedeRegimenSemiabiertoArt698"] }
  , { unidadId := "art-700", categoria := .no_operativa, resumen := "Política de asistencia pospenitenciaria e inclusión laboral.", funcionesAsociadas := [] }
  , { unidadId := "art-701", categoria := .definicion, resumen := "Cinco ejes de tratamiento para rehabilitación y reinserción social.", funcionesAsociadas := ["EjeTratamientoArt701"] }
  , { unidadId := "art-702", categoria := .regla_determinista, resumen := "Prohibición de carácter aflictivo o correctivo del trabajo penitenciario.", funcionesAsociadas := ["trabajoTieneCaracterAflictivoArt702"] }
  , { unidadId := "art-703", categoria := .regla_determinista, resumen := "Remuneración laboral y distribución simultánea 10 % daños, 35 % alimentos, 25 % consumo y 30 % fondo.", funcionesAsociadas := ["DistribucionLaboralArt703", "distribuirRetribucionLaboralArt703"] }
  , { unidadId := "art-704", categoria := .regla_determinista, resumen := "Obligatoriedad de educación inicial, básica y bachillerato para PPL sin aprobación previa.", funcionesAsociadas := ["esEducacionObligatoriaPPLArt704"] }
  , { unidadId := "art-705", categoria := .no_operativa, resumen := "Directriz de prestación integral de salud pública equivalente a la población general.", funcionesAsociadas := [] }
  , { unidadId := "art-706", categoria := .no_operativa, resumen := "Directriz programática de vinculación familiar y social.", funcionesAsociadas := [] }
  , { unidadId := "art-707", categoria := .regla_determinista, resumen := "Control de regímenes semiabierto/abierto y apoyo poslibertad durante 1 año.", funcionesAsociadas := ["enVentanaApoyoLiberadoArt707"] }
  , { unidadId := "art-708", categoria := .definicion, resumen := "Definición del plan individualizado de cumplimiento de la pena.", funcionesAsociadas := [] }
  , { unidadId := "art-709", categoria := .no_operativa, resumen := "Inserción de programas en el plan individualizado según estudio criminológico.", funcionesAsociadas := [] }
  , { unidadId := "art-710", categoria := .regla_determinista, resumen := "Obligación de programas específicos para adultos mayores, embarazadas, discapacidad o enfermedad catastrófica.", funcionesAsociadas := ["requiereProgramaEspecificoArt710"] }
  , { unidadId := "art-711", categoria := .regla_determinista, resumen := "Registro de progreso e informes técnicos semestrales (cada 6 meses) para cambio de régimen.", funcionesAsociadas := ["informeProgresoEnPlazoSemestralArt711"] }
  , { unidadId := "art-712", categoria := .regla_determinista, resumen := "Prohibición de referir la privación de libertad en certificados de ciclos formativos.", funcionesAsociadas := ["esCertificadoValidoSinEstigmaArt712"] }
  , { unidadId := "art-713", categoria := .no_operativa, resumen := "Garantía general del régimen de visitas familiares y comunitarias.", funcionesAsociadas := [] }
  , { unidadId := "art-714", categoria := .regla_determinista, resumen := "Derecho de la PPL a entregar y modificar listado de visitas no autorizadas.", funcionesAsociadas := ["visitaAutorizadaPorPPLArt714"] }
  , { unidadId := "art-715", categoria := .regla_derrotable, resumen := "Visitas presenciales o telemáticas (telemática general en máxima seguridad/riesgo alto salvo resolución).", funcionesAsociadas := ["ModalidadVisitaArt715", "modalidadVisitaPermitidaArt715"] }
  , { unidadId := "art-716", categoria := .no_operativa, resumen := "Deber administrativo de informar disposiciones reglamentarias del régimen de visitas.", funcionesAsociadas := [] }
  , { unidadId := "art-717", categoria := .regla_determinista, resumen := "Horarios de visita, acceso permanente de defensores en horario hábil y prohibición de visitas nocturnas.", funcionesAsociadas := ["horarioVisitaPermitidoArt717"] }
  , { unidadId := "art-718", categoria := .regla_determinista, resumen := "Detención y puesta a órdenes por ingreso de armas, alcohol, drogas o equipos de comunicación.", funcionesAsociadas := ["detenerPorIngresoObjetosIlegalesArt718"] }
  , { unidadId := "art-719", categoria := .no_operativa, resumen := "Cláusula general de sujeción de PPL al régimen disciplinario.", funcionesAsociadas := [] }
  , { unidadId := "art-720", categoria := .definicion, resumen := "Componentes de seguridad penitenciaria (física, procedimental y dinámica) y actuación en motines.", funcionesAsociadas := ["ComponenteSeguridadPenitenciariaArt720"] }
  , { unidadId := "art-721", categoria := .definicion, resumen := "Definición de falta disciplinaria, clasificación tripartita e independencia respecto a la vía penal.", funcionesAsociadas := ["GravedadFaltaDisciplinariaArt721", "sancionDisciplinariaIndependientePenalArt721"] }
  , { unidadId := "art-722", categoria := .definicion, resumen := "Catálogo de diez faltas disciplinarias leves.", funcionesAsociadas := ["FaltaLeveArt722"] }
  , { unidadId := "art-723", categoria := .regla_derrotable, resumen := "Catálogo de veinticinco faltas disciplinarias graves con salvedad de animales en proyectos productivos.", funcionesAsociadas := ["esFaltaGravePorAnimalArt723"] }
  , { unidadId := "art-724", categoria := .definicion, resumen := "Catálogo de treinta y un faltas disciplinarias gravísimas.", funcionesAsociadas := ["FaltaGravisimaArt724"] }
  , { unidadId := "art-725", categoria := .definicion, resumen := "Catálogo de siete sanciones disciplinarias y charlas psicosociales obligatorias.", funcionesAsociadas := ["SancionDisciplinariaArt725"] }
  , { unidadId := "art-725-1", categoria := .regla_derrotable, resumen := "Régimen de sanciones (30d comunicaciones excepto defensores, 1m visita, reincidencia 180d, 1 año máx. seg.).", funcionesAsociadas := ["determinarSancionDisciplinariaArt725_1"] }
  , { unidadId := "art-725-2", categoria := .regla_determinista, resumen := "Competencia de máxima autoridad del centro y prescripción disciplinaria de 30 días.", funcionesAsociadas := ["potestadDisciplinariaPrescritaArt725_2"] }
  , { unidadId := "art-725-3", categoria := .regla_determinista, resumen := "Requisito previo de informe del equipo de información y diagnóstico para sancionar.", funcionesAsociadas := ["puedeImponerSancionConInformeArt725_3"] }
  , { unidadId := "art-725-4", categoria := .regla_determinista, resumen := "Procedimiento disciplinario oral (auto inicial <= 72h, notificación <= 24h, archivo sin registro si inocente).", funcionesAsociadas := ["plazosProcedimientoDisciplinarioArt725_4"] }
  , { unidadId := "art-725-5", categoria := .regla_determinista, resumen := "Notificación de sanción en 24 horas bajo sanción de cesación de funciones.", funcionesAsociadas := ["notificacionSancionEnTerminoArt725_5"] }
  , { unidadId := "art-725-6", categoria := .regla_determinista, resumen := "Impugnación de sanción ante juez de garantías penitenciarias en término de 3 días.", funcionesAsociadas := ["impugnacionDisciplinariaEnTerminoArt725_6"] }
  , { unidadId := "art-725-7", categoria := .no_operativa, resumen := "Asignación de ejecución de sanciones disciplinarias a equipos técnicos y seguridad penitenciaria.", funcionesAsociadas := [] }
  , { unidadId := "art-725-8", categoria := .regla_determinista, resumen := "Prohibición absoluta de diez actos atentatorios a la dignidad, vida e integridad en privación.", funcionesAsociadas := ["esMedidaDisciplinariaProhibidaArt725_8"] }
  , { unidadId := "art-727", categoria := .regla_determinista, resumen := "Ejecución internacional de penas mediante repatriación por tratado o reciprocidad.", funcionesAsociadas := ["procedeRepatriacionMarcoArt727"] }
  , { unidadId := "art-728", categoria := .regla_determinista, resumen := "Reglas de repatriación y prohibición absoluta de modificar duración de pena extranjera.", funcionesAsociadas := ["puedeModificarDuracionPenaRepatriadaArt728"] }
  , { unidadId := "art-729", categoria := .regla_determinista, resumen := "Seis condiciones de repatriación incluyendo pena por cumplir de al menos 6 meses.", funcionesAsociadas := ["cumpleCondicionesRepatriacionArt729"] }
  , { unidadId := "art-730", categoria := .regla_determinista, resumen := "Repatriación ante multa o reparación integral y plazo máximo de 10 días para respuesta judicial.", funcionesAsociadas := ["plazoRespuestaReparacionRepatriacionArt730"] }
  , { unidadId := "art-731", categoria := .regla_determinista, resumen := "Ámbito del régimen penitenciario especial de riesgo alto (preventivo sin anticipar pena).", funcionesAsociadas := ["aplicaRegimenPenitenciarioEspecialArt731"] }
  , { unidadId := "art-732", categoria := .definicion, resumen := "Siete criterios técnicos de clasificación en el régimen penitenciario especial.", funcionesAsociadas := ["CriterioClasificacionEspecialArt732"] }
  , { unidadId := "art-733", categoria := .regla_determinista, resumen := "Ubicación en máxima seguridad y revisión periódica excepcional cuando no hay sentencia ejecutoriada.", funcionesAsociadas := ["requiereRevisionPeriodicaMaxSeguridadArt733"] }
  , { unidadId := "art-734", categoria := .no_operativa, resumen := "Cláusula de coordinación interinstitucional para el régimen penitenciario especial.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera", categoria := .no_operativa, resumen := "Cláusula supletoria de aplicación del COFJ y COGEP en lo compatible con proceso oral.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .no_operativa, resumen := "Remisión constitucional e internacional para infracciones en comunidades indígenas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Extinción de multas en repatriación de personas extranjeras sentenciadas en Ecuador.", funcionesAsociadas := ["extingueMultaPorRepatriacionDG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_derrotable, resumen := "Contravención aduanera (70 % de multa penal) y aviso fiscal por fraccionamiento reincidente en 12 meses.", funcionesAsociadas := ["ResultadoAduaneroDG4", "evaluarInfraccionAduaneraDG4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .no_operativa, resumen := "Cooperación de Defensoría del Pueblo y Mecanismo Nacional de Prevención de la Tortura.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .no_operativa, resumen := "Regla transitoria de sustanciación de procesos penales en trámite bajo ley anterior.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .no_operativa, resumen := "Entrada en vigencia inmediata de las audiencias del Libro II desde publicación en RO.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .no_operativa, resumen := "Ultraactividad del Código de Ejecución de Penas para trámites iniciados con anterioridad.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .no_operativa, resumen := "Ultraactividad normativa para trámites de repatriación iniciados con anterioridad.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .no_operativa, resumen := "Ultraactividad del CONA para procesos de adolescentes infractores en trámite.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Plazo de 150 días para que el CJ organice aplicación de procedimiento especial de violencia.", funcionesAsociadas := ["plazoOrganizacionViolenciaEnTerminoDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Plazo de 90 días para evaluación médica de PPL que desarrollaron trastorno mental.", funcionesAsociadas := ["plazoEvaluacionTrastornoPPL_DT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Plazo máximo de 60 días para reglamentos de FGE sobre protección de víctimas y medicina legal.", funcionesAsociadas := ["plazoReglamentosFGE_DT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Plazo máximo de 150 días para reglamentos del CJ sobre el Libro II.", funcionesAsociadas := ["plazoReglamentosLibroII_DT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Plazo máximo de 150 días para centros de mediación de adolescentes y sus reglamentos.", funcionesAsociadas := ["plazoMediacionAdolescentesDT10"] }
  , { unidadId := "disposicion-transitoria-decimo-primera", categoria := .regla_determinista, resumen := "Plazo máximo de 60 días para conformar el Organismo Técnico del SNRS.", funcionesAsociadas := ["plazoConformacionOrganismoSNRS_DT11"] }
  , { unidadId := "disposicion-transitoria-decimo-segunda", categoria := .regla_determinista, resumen := "Plazo máximo de 60 días desde conformación para reglamento del Libro III.", funcionesAsociadas := ["plazoReglamentoLibroIII_DT12"] }
  , { unidadId := "disposicion-transitoria-decimo-tercera", categoria := .regla_determinista, resumen := "Plazo máximo de 60 días para normativa de ejecución de pena no privativa de tránsito.", funcionesAsociadas := ["plazoNormativaTransitoNoPrivativaDT13"] }
  , { unidadId := "disposicion-transitoria-decimo-cuarta", categoria := .regla_determinista, resumen := "Plazo de 150 días para reglamento de reubicación de niños al cuidado de PPL.", funcionesAsociadas := ["plazoReglamentoNinosPPL_DT14"] }
  , { unidadId := "disposicion-transitoria-decimo-quinta", categoria := .regla_determinista, resumen := "Plazo de 90 días para emitir tabla de cantidades de sustancias sujetas a fiscalización.", funcionesAsociadas := ["plazoTablaSustanciasDT15"] }
  , { unidadId := "disposicion-transitoria-decimo-sexta", categoria := .regla_determinista, resumen := "Plazo máximo de 90 días para asignación de recursos humanos y económicos por el CJ.", funcionesAsociadas := ["plazoRecursosCJ_DT16"] }
  , { unidadId := "disposicion-transitoria-decimo-septima", categoria := .regla_determinista, resumen := "Plazo máximo de 30 días para iniciar capacitación interinstitucional en el COIP.", funcionesAsociadas := ["plazoInicioCapacitacionDT17"] }
  , { unidadId := "disposicion-transitoria-decimo-octava", categoria := .regla_determinista, resumen := "Plazo de 150 días para sistema de correo electrónico exclusivo de notificaciones.", funcionesAsociadas := ["plazoCorreoNotificacionesDT18"] }
  , { unidadId := "disposicion-transitoria-decimo-novena", categoria := .regla_determinista, resumen := "Plazo de 150 días para poner en funcionamiento dispositivos de vigilancia electrónica.", funcionesAsociadas := ["plazoVigilanciaElectronicaDT19"] }
  , { unidadId := "disposicion-transitoria-vigesima", categoria := .regla_determinista, resumen := "Plazo máximo de 60 días para implementar la Unidad de Defensa Jurídica de Víctimas.", funcionesAsociadas := ["plazoDefensaVictimasDT20"] }
  , { unidadId := "disposicion-transitoria-vigesimo-primera", categoria := .regla_derrotable, resumen := "Competencia transitoria ministerial en ejecución penal hasta nombramiento de jueces penitenciarios.", funcionesAsociadas := ["competenteEjecucionTransitoriaDT21"] }
  , { unidadId := "disposicion-transitoria-vigesimo-segunda", categoria := .regla_determinista, resumen := "Plazo máximo de 180 días para acreditación conjunta de peritos en ramas de la salud.", funcionesAsociadas := ["plazoAcreditacionPeritosSaludDT22"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coip_b8_semiabierto_prohibido_riesgo_alto_art698 :
    ∀ (p c : Dias) (req excl : Bool),
      procedeRegimenSemiabiertoArt698 p c req excl .riesgoAlto = false := by
  intro p c req excl
  unfold procedeRegimenSemiabiertoArt698
  have h : (NivelRiesgoIndividualArt694_A.riesgoAlto != NivelRiesgoIndividualArt694_A.riesgoAlto) = false := rfl
  simp [h]

theorem thm_coip_b8_distribucion_laboral_porcentajes_suman_100_art703 :
    bpsIndemnizacionLaboralArt703.valor + bpsAlimentosLaboralArt703.valor +
    bpsConsumoPersonalLaboralArt703.valor + bpsFondoSalidaLaboralArt703.valor = 10000 := by
  rfl

theorem thm_coip_b8_distribucion_laboral_nunca_excede_bruto_art703 :
    ∀ (m : CentavosUSD) (aseo : Bool),
      let d := distribuirRetribucionLaboralArt703 m aseo
      d.indemnizacionDanos.valor + d.alimentosYFamiliares.valor +
      d.consumoPersonal.valor + d.fondoPropioSalida.valor ≤ m.valor := by
  intro m aseo
  cases aseo with
  | true => simp [distribuirRetribucionLaboralArt703]
  | false =>
      simp only [distribuirRetribucionLaboralArt703, Bool.false_eq_true, ↓reduceIte,
        aplicarPuntosBase, bpsIndemnizacionLaboralArt703, bpsAlimentosLaboralArt703,
        bpsConsumoPersonalLaboralArt703, bpsFondoSalidaLaboralArt703]
      omega

theorem thm_coip_b8_visitas_nocturnas_prohibidas_art717 :
    ∀ (defensor diaOrd : Bool),
      horarioVisitaPermitidoArt717 true defensor diaOrd = false := by
  intro defensor diaOrd
  rfl

theorem thm_coip_b8_repatriacion_exige_minimo_seis_meses_art729 :
    ∀ (firme nac dob cons apr : Bool) (m : Meses),
      m.valor < 6 →
      cumpleCondicionesRepatriacionArt729 firme nac dob cons apr m = false := by
  intro firme nac dob cons apr m hm
  unfold cumpleCondicionesRepatriacionArt729 minimoPenaRemanenteRepatriacionMesesArt729
  have hnot : ¬(m.valor ≥ 6) := by omega
  simp [hnot]

theorem thm_coip_b8_repatriacion_no_modifica_pena_extranjera_art728 :
    puedeModificarDuracionPenaRepatriadaArt728 = false := by
  rfl

theorem thm_coip_b8_inteligencia_no_sustituye_investigacion_penal_art678_b :
    inteligenciaPenitenciariaSustituyeInvestigacionArt678_B = false := by
  rfl

theorem thm_coip_b8_trabajo_penitenciario_no_aflictivo_art702 :
    trabajoTieneCaracterAflictivoArt702 = false := by
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    controlCumplimientoPenitenciarioArt669 true = (true, true) ∧
    controlCumplimientoPenitenciarioArt669 false = (true, false) ∧
    evaluarIncidenteEjecucionArt670 true false ⟨29⟩ = (true, true, ⟨30⟩) ∧
    evaluarIncidenteEjecucionArt670 true false ⟨30⟩ = (true, true, ⟨30⟩) ∧
    evaluarIncidenteEjecucionArt670 true false ⟨31⟩ = (true, false, ⟨30⟩) ∧
    ordenarLibertadPorRemisionArt671 true = true ∧
    ordenarLibertadPorRemisionArt671 false = false ∧
    sesionDirectorioEnPlazoTrimestralArt675 ⟨2⟩ false = true ∧
    sesionDirectorioEnPlazoTrimestralArt675 ⟨3⟩ false = true ∧
    sesionDirectorioEnPlazoTrimestralArt675 ⟨4⟩ false = false ∧
    sesionDirectorioEnPlazoTrimestralArt675 ⟨5⟩ true = true ∧
    responsabilidadEstadoCustodiaPPLArt676 true = true ∧
    responsabilidadEstadoCustodiaPPLArt676 false = false ∧
    ubicacionCentroPorRiesgoYEstadoArt678 true true true = .centroMaximaSeguridadPorRiesgoAlto ∧
    ubicacionCentroPorRiesgoYEstadoArt678 true true false = .transitoOApremiosAdministradoGAD ∧
    ubicacionCentroPorRiesgoYEstadoArt678 true false false = .rehabilitacionSocial ∧
    ubicacionCentroPorRiesgoYEstadoArt678 false false false = .privacionProvisionalLibertad ∧
    inteligenciaPenitenciariaSustituyeInvestigacionArt678_B = false ∧
    ingresoCentroDetencionValidoArt679 false true ⟨23⟩ = true ∧
    ingresoCentroDetencionValidoArt679 false true ⟨24⟩ = true ∧
    ingresoCentroDetencionValidoArt679 false true ⟨25⟩ = false ∧
    ingresoCentroDetencionValidoArt679 true false ⟨48⟩ = true ∧
    registroIngresoYFallecimientoArt681 true true true = true ∧
    registroIngresoYFallecimientoArt681 true true false = false ∧
    debenEstarSeparadosArt682 false false false false false false false = false ∧
    debenEstarSeparadosArt682 true false false false false false false = true ∧
    evaluarExamenMedicoIngresoArt683 true true = (true, true) ∧
    evaluarExamenMedicoIngresoArt683 false true = (false, false) := by
  decide

example :
    organoSeguridadCompetenteArt685 false true true = .cuerpoSeguridadVigilanciaPenitenciaria ∧
    organoSeguridadCompetenteArt685 true true false = .fuerzasArmadasApoyoComplementario ∧
    organoSeguridadCompetenteArt685 true false false = .policiaNacional ∧
    procedeUsoLegitimoFuerzaArt686 true false false true = true ∧
    procedeUsoLegitimoFuerzaArt686 true false false false = false ∧
    sancionInobservanciaNoPrivativaArt689 true = (true, true, true) ∧
    sancionInobservanciaNoPrivativaArt689 false = (false, false, false) ∧
    procedeTrasladoMedidaCautelarArt691 true true = true ∧
    procedeTrasladoMedidaCautelarArt691 true false = false ∧
    centroCumplimientoAutorizadoArt693 true true = true ∧
    centroCumplimientoAutorizadoArt693 true false = false ∧
    nivelSeguridadPorRiesgoArt694_A .riesgoAlto = .maximaSeguridad ∧
    nivelSeguridadPorRiesgoArt694_A .riesgoMedio = .mediaSeguridad ∧
    nivelSeguridadPorRiesgoArt694_A .riesgoBajo = .minimaSeguridad ∧
    puedeSolicitarCambioRegimenArt696 true false = true ∧
    puedeSolicitarCambioRegimenArt696 true true = false ∧
    procedeRegimenSemiabiertoArt698 ⟨100⟩ ⟨59⟩ true false .riesgoMedio = false ∧
    procedeRegimenSemiabiertoArt698 ⟨10000⟩ ⟨5999⟩ true false .riesgoMedio = false ∧
    procedeRegimenSemiabiertoArt698 ⟨100⟩ ⟨60⟩ true false .riesgoMedio = true ∧
    procedeRegimenSemiabiertoArt698 ⟨100⟩ ⟨61⟩ true false .riesgoMedio = true ∧
    procedeRegimenSemiabiertoArt698 ⟨100⟩ ⟨80⟩ true false .riesgoAlto = false ∧
    trabajoTieneCaracterAflictivoArt702 = false ∧
    distribuirRetribucionLaboralArt703 ⟨10000⟩ true =
      { indemnizacionDanos := ⟨0⟩, alimentosYFamiliares := ⟨0⟩, consumoPersonal := ⟨0⟩, fondoPropioSalida := ⟨0⟩ } ∧
    distribuirRetribucionLaboralArt703 ⟨10000⟩ false =
      { indemnizacionDanos := ⟨1000⟩, alimentosYFamiliares := ⟨3500⟩, consumoPersonal := ⟨2500⟩, fondoPropioSalida := ⟨3000⟩ } ∧
    esEducacionObligatoriaPPLArt704 false = true ∧
    esEducacionObligatoriaPPLArt704 true = false ∧
    enVentanaApoyoLiberadoArt707 ⟨0⟩ = true ∧
    enVentanaApoyoLiberadoArt707 ⟨1⟩ = true ∧
    enVentanaApoyoLiberadoArt707 ⟨2⟩ = false ∧
    requiereProgramaEspecificoArt710 false true false false = true ∧
    requiereProgramaEspecificoArt710 false false false false = false := by
  decide

example :
    informeProgresoEnPlazoSemestralArt711 ⟨5⟩ = true ∧
    informeProgresoEnPlazoSemestralArt711 ⟨6⟩ = true ∧
    informeProgresoEnPlazoSemestralArt711 ⟨7⟩ = false ∧
    esCertificadoValidoSinEstigmaArt712 true false = true ∧
    esCertificadoValidoSinEstigmaArt712 true true = false ∧
    visitaAutorizadaPorPPLArt714 false = true ∧
    visitaAutorizadaPorPPLArt714 true = false ∧
    modalidadVisitaPermitidaArt715 false false = .presencialOrdinaria ∧
    modalidadVisitaPermitidaArt715 true true = .presencialReforzadaExcepcional ∧
    modalidadVisitaPermitidaArt715 true false = .telematicaOTecnologica ∧
    horarioVisitaPermitidoArt717 true true true = false ∧
    horarioVisitaPermitidoArt717 false true false = true ∧
    horarioVisitaPermitidoArt717 false false false = false ∧
    detenerPorIngresoObjetosIlegalesArt718 true = true ∧
    detenerPorIngresoObjetosIlegalesArt718 false = false ∧
    sancionDisciplinariaIndependientePenalArt721 = true ∧
    esFaltaGravePorAnimalArt723 true false = true ∧
    esFaltaGravePorAnimalArt723 true true = false ∧
    determinarSancionDisciplinariaArt725_1 .leve false ⟨0⟩ false false =
      (.restriccionComunicacionesTreintaDias, ⟨30⟩, ⟨0⟩) ∧
    determinarSancionDisciplinariaArt725_1 .leve false ⟨0⟩ false true =
      (.amonestacionEscrita, ⟨0⟩, ⟨0⟩) ∧
    determinarSancionDisciplinariaArt725_1 .leve true ⟨179⟩ false false =
      (.restriccionVisitaFamiliarSocialUnMes, ⟨30⟩, ⟨0⟩) ∧
    determinarSancionDisciplinariaArt725_1 .leve true ⟨180⟩ false false =
      (.restriccionVisitaFamiliarSocialUnMes, ⟨30⟩, ⟨0⟩) ∧
    determinarSancionDisciplinariaArt725_1 .leve true ⟨181⟩ false false =
      (.restriccionComunicacionesTreintaDias, ⟨30⟩, ⟨0⟩) ∧
    determinarSancionDisciplinariaArt725_1 .grave true ⟨180⟩ false false =
      (.sometimientoMaximaSeguridadOAsistenciaEspecial, ⟨0⟩, ⟨1⟩) ∧
    determinarSancionDisciplinariaArt725_1 .grave true ⟨181⟩ false false =
      (.restriccionVisitaFamiliarSocialUnMes, ⟨30⟩, ⟨0⟩) ∧
    determinarSancionDisciplinariaArt725_1 .gravisima false ⟨0⟩ true false =
      (.regimenRestrictivoProcesadoGravisima, ⟨0⟩, ⟨1⟩) ∧
    determinarSancionDisciplinariaArt725_1 .gravisima false ⟨0⟩ false false =
      (.sometimientoMaximaSeguridadOAsistenciaEspecial, ⟨0⟩, ⟨1⟩) := by
  decide

example :
    potestadDisciplinariaPrescritaArt725_2 ⟨29⟩ = false ∧
    potestadDisciplinariaPrescritaArt725_2 ⟨30⟩ = false ∧
    potestadDisciplinariaPrescritaArt725_2 ⟨31⟩ = true ∧
    puedeImponerSancionConInformeArt725_3 true = true ∧
    puedeImponerSancionConInformeArt725_3 false = false ∧
    plazosProcedimientoDisciplinarioArt725_4 ⟨71⟩ ⟨23⟩ = true ∧
    plazosProcedimientoDisciplinarioArt725_4 ⟨72⟩ ⟨24⟩ = true ∧
    plazosProcedimientoDisciplinarioArt725_4 ⟨73⟩ ⟨24⟩ = false ∧
    plazosProcedimientoDisciplinarioArt725_4 ⟨72⟩ ⟨25⟩ = false ∧
    notificacionSancionEnTerminoArt725_5 ⟨23⟩ = (true, false) ∧
    notificacionSancionEnTerminoArt725_5 ⟨24⟩ = (true, false) ∧
    notificacionSancionEnTerminoArt725_5 ⟨25⟩ = (false, true) ∧
    impugnacionDisciplinariaEnTerminoArt725_6 ⟨2⟩ = true ∧
    impugnacionDisciplinariaEnTerminoArt725_6 ⟨3⟩ = true ∧
    impugnacionDisciplinariaEnTerminoArt725_6 ⟨4⟩ = false ∧
    esMedidaDisciplinariaProhibidaArt725_8 true = true ∧
    esMedidaDisciplinariaProhibidaArt725_8 false = false ∧
    procedeRepatriacionMarcoArt727 true true = true ∧
    procedeRepatriacionMarcoArt727 true false = false ∧
    puedeModificarDuracionPenaRepatriadaArt728 = false ∧
    cumpleCondicionesRepatriacionArt729 true true true true true ⟨5⟩ = false ∧
    cumpleCondicionesRepatriacionArt729 true true true true true ⟨6⟩ = true ∧
    cumpleCondicionesRepatriacionArt729 true true true true true ⟨7⟩ = true ∧
    plazoRespuestaReparacionRepatriacionArt730 ⟨9⟩ = true ∧
    plazoRespuestaReparacionRepatriacionArt730 ⟨10⟩ = true ∧
    plazoRespuestaReparacionRepatriacionArt730 ⟨11⟩ = false ∧
    aplicaRegimenPenitenciarioEspecialArt731 .riesgoAlto true = true ∧
    aplicaRegimenPenitenciarioEspecialArt731 .riesgoMedio true = false ∧
    requiereRevisionPeriodicaMaxSeguridadArt733 false = true ∧
    requiereRevisionPeriodicaMaxSeguridadArt733 true = false ∧
    extingueMultaPorRepatriacionDG3 true = true ∧
    extingueMultaPorRepatriacionDG3 false = false ∧
    evaluarInfraccionAduaneraDG4 ⟨1001⟩ ⟨1000⟩ ⟨5000⟩ false ⟨0⟩ = (.delitoPenalOrdinario, ⟨5000⟩) ∧
    evaluarInfraccionAduaneraDG4 ⟨1000⟩ ⟨1000⟩ ⟨10000⟩ true ⟨11⟩ = (.noticiaFiscaliaPorFraccionamientoReincidente, ⟨0⟩) ∧
    evaluarInfraccionAduaneraDG4 ⟨1000⟩ ⟨1000⟩ ⟨10000⟩ true ⟨12⟩ = (.noticiaFiscaliaPorFraccionamientoReincidente, ⟨0⟩) ∧
    evaluarInfraccionAduaneraDG4 ⟨1000⟩ ⟨1000⟩ ⟨10000⟩ true ⟨13⟩ = (.contravencionAdministrativaSetentaPorCiento, ⟨7000⟩) := by
  decide

example :
    plazoOrganizacionViolenciaEnTerminoDT6 ⟨149⟩ = true ∧
    plazoOrganizacionViolenciaEnTerminoDT6 ⟨150⟩ = true ∧
    plazoOrganizacionViolenciaEnTerminoDT6 ⟨151⟩ = false ∧
    plazoEvaluacionTrastornoPPL_DT7 ⟨89⟩ = true ∧
    plazoEvaluacionTrastornoPPL_DT7 ⟨90⟩ = true ∧
    plazoEvaluacionTrastornoPPL_DT7 ⟨91⟩ = false ∧
    plazoReglamentosFGE_DT8 ⟨59⟩ = true ∧
    plazoReglamentosFGE_DT8 ⟨60⟩ = true ∧
    plazoReglamentosFGE_DT8 ⟨61⟩ = false ∧
    plazoReglamentosLibroII_DT9 ⟨149⟩ = true ∧
    plazoReglamentosLibroII_DT9 ⟨150⟩ = true ∧
    plazoReglamentosLibroII_DT9 ⟨151⟩ = false ∧
    plazoMediacionAdolescentesDT10 ⟨149⟩ = true ∧
    plazoMediacionAdolescentesDT10 ⟨150⟩ = true ∧
    plazoMediacionAdolescentesDT10 ⟨151⟩ = false ∧
    plazoConformacionOrganismoSNRS_DT11 ⟨59⟩ = true ∧
    plazoConformacionOrganismoSNRS_DT11 ⟨60⟩ = true ∧
    plazoConformacionOrganismoSNRS_DT11 ⟨61⟩ = false ∧
    plazoReglamentoLibroIII_DT12 ⟨59⟩ = true ∧
    plazoReglamentoLibroIII_DT12 ⟨60⟩ = true ∧
    plazoReglamentoLibroIII_DT12 ⟨61⟩ = false ∧
    plazoNormativaTransitoNoPrivativaDT13 ⟨59⟩ = true ∧
    plazoNormativaTransitoNoPrivativaDT13 ⟨60⟩ = true ∧
    plazoNormativaTransitoNoPrivativaDT13 ⟨61⟩ = false := by
  decide

example :
    plazoReglamentoNinosPPL_DT14 ⟨149⟩ = true ∧
    plazoReglamentoNinosPPL_DT14 ⟨150⟩ = true ∧
    plazoReglamentoNinosPPL_DT14 ⟨151⟩ = false ∧
    plazoTablaSustanciasDT15 ⟨89⟩ = true ∧
    plazoTablaSustanciasDT15 ⟨90⟩ = true ∧
    plazoTablaSustanciasDT15 ⟨91⟩ = false ∧
    plazoRecursosCJ_DT16 ⟨89⟩ = true ∧
    plazoRecursosCJ_DT16 ⟨90⟩ = true ∧
    plazoRecursosCJ_DT16 ⟨91⟩ = false ∧
    plazoInicioCapacitacionDT17 ⟨29⟩ = true ∧
    plazoInicioCapacitacionDT17 ⟨30⟩ = true ∧
    plazoInicioCapacitacionDT17 ⟨31⟩ = false ∧
    plazoCorreoNotificacionesDT18 ⟨149⟩ = true ∧
    plazoCorreoNotificacionesDT18 ⟨150⟩ = true ∧
    plazoCorreoNotificacionesDT18 ⟨151⟩ = false ∧
    plazoVigilanciaElectronicaDT19 ⟨149⟩ = true ∧
    plazoVigilanciaElectronicaDT19 ⟨150⟩ = true ∧
    plazoVigilanciaElectronicaDT19 ⟨151⟩ = false ∧
    plazoDefensaVictimasDT20 ⟨59⟩ = true ∧
    plazoDefensaVictimasDT20 ⟨60⟩ = true ∧
    plazoDefensaVictimasDT20 ⟨61⟩ = false ∧
    competenteEjecucionTransitoriaDT21 true = false ∧
    competenteEjecucionTransitoriaDT21 false = true ∧
    plazoAcreditacionPeritosSaludDT22 ⟨179⟩ = true ∧
    plazoAcreditacionPeritosSaludDT22 ⟨180⟩ = true ∧
    plazoAcreditacionPeritosSaludDT22 ⟨181⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelA.COIP.Bloque08
