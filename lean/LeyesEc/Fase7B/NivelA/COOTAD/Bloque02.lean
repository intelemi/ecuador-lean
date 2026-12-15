import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COOTAD.Bloque02

Formalización granular integral de las 111 unidades del Bloque02 del
**Código Orgánico de Organización Territorial, Autonomía y Descentralización (COOTAD)**
(`codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion`):
- Título IV, Capítulos I (Secc. II Parág. IV Vicealcalde Metropolitano: ausencia > 3 días,
  límite ausencia temporal 90 días), II (Circunscripciones Territoriales Indígenas,
  Afroecuatorianas y Montubias: 2/3 votos válidos, 10 % habitantes / 3/4 legislativo,
  45 días CNE, 2 años reintento, fusión 30d/180d, intangibilidad en aislamiento voluntario),
  y III (Galápagos) (Arts. 91–104).
- Título V, Capítulos I–VIII: Descentralización, Sistema Nacional de Competencias,
  sectores privativos/estratégicos/comunes, Consejo Nacional de Competencias (5 miembros,
  comisión paritaria de costeo 3+3), ejercicio de competencias constitucionales (vialidad,
  tránsito, cuencas hidrográficas, riego, soberanía alimentaria, ambiente, agua potable,
  salud/educación, catastros cada 2 años, riesgos, áridos/pétreos, registro propiedad,
  personería jurídica, patrimonio, infraestructura parroquial), transferencia (3 meses),
  fortalecimiento institucional e intervención temporal (Arts. 105–162).
- Título VI, Capítulos I–V: Finanzas de los GAD, sanción 25 % RBU por incumplimiento
  trimestral (Art. 168), incentivos tributarios compensados, 90 días garantía de crédito,
  0,001 % adicional Alcabalas provinciales (Art. 180), 10 anualidades CEM provincial,
  fondo parroquias rurales 50 %/50 %, equidad territorial base 2010 (21 %/10 %),
  regla mínima 70 % inversión/mantenimiento de egresos no financieros (Arts. 198-1 a 198-6),
  piso histórico 2008 y financiamiento promedio 4 años para nuevas competencias (Arts. 164–207).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COOTAD.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion"
def codigoPadre : String := "COOTAD"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-91", "art-92", "art-92-1", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99"
  , "art-100", "art-101", "art-102", "art-103", "art-104", "art-105", "art-107", "art-108", "art-109", "art-110"
  , "art-111", "art-112", "art-113", "art-114", "art-115", "art-117", "art-118", "art-119", "art-120", "art-121"
  , "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129", "art-130", "art-132"
  , "art-133", "art-134", "art-136", "art-137", "art-138", "art-139", "art-140", "art-140-1", "art-141", "art-142"
  , "art-143", "art-144", "art-145", "art-146", "art-148", "art-149", "art-150", "art-151", "art-152", "art-153"
  , "art-154", "art-155", "art-156", "art-157", "art-158", "art-159", "art-160", "art-161", "art-162", "art-164"
  , "art-165", "art-166", "art-167", "art-168", "art-169", "art-170", "art-171", "art-172", "art-173", "art-174"
  , "art-175", "art-176", "art-177", "art-178", "art-180", "art-181", "art-182", "art-183", "art-184", "art-185"
  , "art-186", "art-187", "art-190", "art-193", "art-194", "art-195", "art-196", "art-198-1", "art-198-2", "art-198-3"
  , "art-198-4", "art-198-5", "art-198-6", "art-199", "art-200", "art-201", "art-202", "art-204", "art-205", "art-206"
  , "art-207"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive TipoAusenciaAlcaldeDMArt92 where
  | temporal
  | definitiva
  deriving DecidableEq, Repr, BEq

inductive NivelGAD_CTCPNArt98 where
  | provincial
  | cantonal
  | parroquialRural
  deriving DecidableEq, Repr, BEq

inductive TipoSectorEstadoArt109 where
  | privativo
  | estrategico
  | comun
  deriving DecidableEq, Repr, BEq

inductive SectorPrivativoArt110 where
  | defensaNacional
  | proteccionInternaYOrdenPublico
  | relacionesInternacionales
  | politicaEconomicaTributariaFiscalMonetaria
  | comercioExterior
  | endeudamientoExterno
  deriving DecidableEq, Repr, BEq

inductive FuncionCNCArt119 where
  | organizarDescentralizacion
  | transferirAdicionalesYResiduales
  | dirimirSuperposicionYConflictos
  | disponerIntervencionTemporal
  | cuantificarCostosTransferencia
  | evaluarAnualmenteDescentralizacion
  deriving DecidableEq, Repr, BEq

inductive NivelVialidadArt129 where
  | troncalesNacionales
  | sistemaVialRegional
  | sistemaVialProvincialNoUrbano
  | vialidadUrbanaCantonal
  | vialidadParroquialYVecinal
  deriving DecidableEq, Repr, BEq

inductive TitularVialidadArt129 where
  | gobiernoCentral
  | gadRegional
  | gadProvincial
  | gadMunicipal
  | gadParroquialRural
  deriving DecidableEq, Repr, BEq

inductive TipoPrestadorRiegoArt133 where
  | personaJuridicaEstatal
  | organizacionComunitaria
  | entidadPrivada
  deriving DecidableEq, Repr, BEq

inductive CausalIntervencionArt157 where
  | omisionCompetenciaOServicio
  | ineficaciaComprobada
  | solicitudExpresaGAD
  deriving DecidableEq, Repr, BEq

inductive TipoRecursoFinancieroGADArt171 where
  | ingresosPropiosGestion
  | transferenciasPGE
  | otrasTransferenciasLegadosDonaciones
  | participacionRecursosNoRenovables
  | recursosFinanciamiento
  deriving DecidableEq, Repr, BEq

inductive TipoIngresoParroquialArt187 where
  | infraestructuraComunitariaYEspacioPublico
  | delegacionOtrosNivelesGAD
  | cooperacionInternacional
  | legadosYDonaciones
  | autogestion
  deriving DecidableEq, Repr, BEq

inductive GrupoEgresoClasificadorArt198_1 where
  | grupo56_egresosFinancieros
  | grupo87_inversionesFinancieras
  | grupo96_amortizacionDeudaPublica
  | grupo97_pasivoCirculante
  | grupo98_obligacionesVentasAnticipadas
  | grupo99_otrosPasivos
  | otrosEgresosNoFinancieros
  deriving DecidableEq, Repr, BEq

inductive RubroGastoInversionArt198_2 where
  | subgrupo73_itemPermitido
  | subgrupo73_02_excluido
  | grupo75_obrasPublicas
  | grupo77_otrosEgresosInversion
  | grupo84_bienesLargaDuracion
  | grupo88_transferenciasCapital
  | programaPrevencionViolenciaVerificable
  | gastoCorrienteORemuneracionPermanente
  deriving DecidableEq, Repr, BEq

inductive CriterioCosteoArt206 where
  | estandaresMinimosYCostos
  | estimacionIngresosPropios
  | cuantificacionGastoActualAjustado
  | determinacionMontoTransferencia
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 91 COOTAD: vicealcalde metropolitano es segunda autoridad elegida de entre los concejales
    sin perder su condición de concejal metropolitano. -/
def vicealcaldeMantieneCalidadConcejalArt91 (esConcejalMetropolitano elegidoPorConcejo : Bool) : Bool :=
  esConcejalMetropolitano && elegidoPorConcejo

/-- Art. 92 COOTAD: subrogación en ausencia temporal mayor a `3` días o definitiva;
    nulidad de resoluciones adoptadas con voto del vicealcalde sobre sus propios actos ejecutivos. -/
def umbralAusenciaSubrogacionDiasArt92 : Dias := ⟨3⟩

def subrogaVicealcaldeDMAArt92 (tipo : TipoAusenciaAlcaldeDMArt92) (diasAusencia : Dias) : Bool :=
  match tipo with
  | .definitiva => true
  | .temporal => decide (diasAusencia.valor > umbralAusenciaSubrogacionDiasArt92.valor)

def resolucionConcejoValidaIncompatibilidadArt92 (pronuncioSobreActosEjecutivosPropios : Bool) : Bool :=
  !pronuncioSobreActosEjecutivosPropios

/-- Art. 92-1 COOTAD: ausencia temporal máxima de `90` días continuos; actuaciones telemáticas
    no interrumpen el cómputo salvo reincorporación presencial por medidas de protección. -/
def maxAusenciaTemporalAlcaldeDiasArt92_1 : Dias := ⟨90⟩

def ausenciaConvertidaEnDefinitivaArt92_1
    (diasContinuosAusencia : Dias) (reincorporacionPorMedidaProteccion ejercicioEfectivoContinuo : Bool) : Bool :=
  if reincorporacionPorMedidaProteccion && ejercicioEfectivoContinuo then false
  else decide (diasContinuosAusencia.valor > maxAusenciaTemporalAlcaldeDiasArt92_1.valor)

/-- Art. 93 COOTAD: estatuto constitutivo de CTCPN requiere dictamen favorable previo de la CC. -/
def estatutoCTCPNHabilitadoParaConsultaArt93 (dictamenFavorableCC : Bool) : Bool :=
  dictamenFavorableCC

/-- Art. 94 COOTAD: consulta aprobada por al menos las dos terceras partes (`2/3`) de votos válidos. -/
def consultaCTCPNAprobadaArt94 (votosAFavor votosValidos : Nat) : Bool :=
  votosValidos > 0 && decide (votosAFavor * 3 ≥ votosValidos * 2)

/-- Art. 95 COOTAD: iniciativa con `10 %` (`1000` bps) de habitantes o mayoría absoluta de autoridades
    comunitarias, o `3/4` del órgano legislativo GAD; CNE convoca en `45` días; reintento tras `2` años. -/
def respaldoHabitantesMinBpsArt95 : PuntosBase := ⟨1000⟩
def plazoConvocatoriaCNEDiasArt95 : Dias := ⟨45⟩
def plazoEsperaReintentoAniosArt95 : Anios := ⟨2⟩

def iniciativaCTCPNValidaArt95
    (esIniciativaGAD : Bool) (apoyoHabitantes totalHabitantes : Nat)
    (autoridadesApoyan totalAutoridades votosGAD totalMiembrosGAD : Nat) : Bool :=
  if esIniciativaGAD then
    totalMiembrosGAD > 0 && decide (votosGAD * 4 ≥ totalMiembrosGAD * 3)
  else
    (totalHabitantes > 0 &&
     decide (apoyoHabitantes * 10000 ≥ totalHabitantes * respaldoHabitantesMinBpsArt95.valor)) ||
    (totalAutoridades > 0 && decide (autoridadesApoyan * 2 > totalAutoridades))

def convocatoriaCNEEnPlazoArt95 (diasDesdePeticion : Dias) : Bool :=
  decide (diasDesdePeticion.valor ≤ plazoConvocatoriaCNEDiasArt95.valor)

def puedeRetomarIniciativaTrasNegativaArt95 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≥ plazoEsperaReintentoAniosArt95.valor)

/-- Art. 96 COOTAD: fusión por mayoría absoluta de órganos; remisión sin modificaciones en `30` días
    y entrada en vigencia por ministerio de ley si no es tratada en `180` días. -/
def plazoRemisionProyectoFusionDiasArt96 : Dias := ⟨30⟩
def plazoTratamientoProyectoFusionDiasArt96 : Dias := ⟨180⟩

def fusionAprobadaYRemitidaEnPlazoArt96
    (votosAFavor totalIntegrantes : Nat) (sinModificaciones : Bool) (diasRemision : Dias) : Bool :=
  totalIntegrantes > 0 &&
  decide (votosAFavor * 2 > totalIntegrantes) &&
  sinModificaciones &&
  decide (diasRemision.valor ≤ plazoRemisionProyectoFusionDiasArt96.valor)

def fusionVigentePorMinisterioLeyArt96 (diasSinTratamiento : Dias) (resueltoExpresamente : Bool) : Bool :=
  !resueltoExpresamente && decide (diasSinTratamiento.valor > plazoTratamientoProyectoFusionDiasArt96.valor)

/-- Art. 97 COOTAD: delegación de competencias de GAD a autoridades legítimas de pueblos y comunas. -/
def delegacionCompetenciasPueblosArt97 (autoridadLegitimaYLegalmenteEstablecida planificacionConjunta : Bool) : Bool :=
  autoridadLegitimaYLegalmenteEstablecida && planificacionConjunta

/-- Art. 98 COOTAD: gobierno propio de CTCPN corresponde al nivel provincial, cantonal o parroquial. -/
def nivelGadCTCPNArt98 (n : NivelGAD_CTCPNArt98) : NivelGAD_CTCPNArt98 := n

/-- Art. 99 COOTAD: asunción de competencias por CTCPN extingue la entidad territorial anterior sustituida. -/
def nivelAnteriorExtinguidoArt99 (asumioCompetenciasNivel : Bool) : Bool :=
  asumioCompetenciasNivel

/-- Art. 100 COOTAD: ocupación y administración comunitaria de territorios ancestrales en áreas protegidas. -/
def administracionComunitariaEnAreaProtegidaArt100 (concordanteConPoliticasSNAP : Bool) : Bool :=
  concordanteConPoliticasSNAP

/-- Art. 101 COOTAD: prohibición absoluta de actividad extractiva en territorios de pueblos en aislamiento voluntario. -/
def actividadExtractivaPermitidaEnAislamientoArt101 (enTerritorioAislamientoVoluntario : Bool) : Bool :=
  !enTerritorioAislamientoVoluntario

/-- Art. 102 COOTAD: asignación estatal con cargo al PGE para conformación y funcionamiento de CTCPN. -/
def financiamientoProcesoCTCPNValidoArt102 (asignadoEnPGE : Bool) : Bool :=
  asignadoEnPGE

/-- Art. 103 COOTAD: tierras comunitarias imprescriptibles, inalienables, inembargables, indivisibles y exentas. -/
def actoSobreTierraComunitariaValidoArt103 (implicaEnajenacionOEmbargoODivision cobraImpuestoOTasa : Bool) : Bool :=
  !implicaEnajenacionOEmbargoODivision && !cobraImpuestoOTasa

/-- Art. 104 COOTAD: régimen especial de Galápagos administrado por Consejo de Gobierno con control social. -/
def regimenEspecialGalapagosValidoArt104 (participacionCiudadanaYControlSocial : Bool) : Bool :=
  participacionCiudadanaYControlSocial

/-- Art. 105 COOTAD: descentralización exige transferencia obligatoria, progresiva y definitiva de
    competencias junto con talento humano y recursos financieros, materiales y tecnológicos. -/
def transferenciaDescentralizacionCompletaArt105
    (transfiereCompetencia talentoHumano recursosFinancieros recursosMaterialesYTec : Bool) : Bool :=
  transfiereCompetencia && talentoHumano && recursosFinancieros && recursosMaterialesYTec

/-- Art. 107 COOTAD: recursos transferidos en ningún caso inferiores a los destinados por el gobierno central. -/
def recursosTransferidosSuficientesArt107 (montoTransferido montoGobiernoCentral : CentavosUSD) : Bool :=
  decide (montoTransferido.valor ≥ montoGobiernoCentral.valor)

/-- Art. 109–110 COOTAD: clasificación de sectores y exclusión absoluta de descentralización en sectores privativos. -/
def sectorEsDescentralizableArt109 (s : TipoSectorEstadoArt109) : Bool :=
  match s with
  | .privativo => false
  | .estrategico => true
  | .comun => true

def esDescentralizableSectorPrivativoArt110 (_s : SectorPrivativoArt110) : Bool :=
  false

/-- Art. 111 COOTAD: en sectores estratégicos, rectoría y modelo de gestión son exclusivos del gobierno central;
    demás facultades pueden ejercerse concurrentemente conforme al Código. -/
def competenciaSectorEstrategicoPermitidaGADArt111 (esRectoriaOModeloGestion autorizadoConcurrente : Bool) : Bool :=
  !esRectoriaOModeloGestion && autorizadoConcurrente

/-- Art. 112 COOTAD: sectores comunes descentralizables bajo principio de subsidiariedad. -/
def sectorComunDescentralizableArt112 (observaPrincipioSubsidiariedad : Bool) : Bool :=
  observaPrincipioSubsidiariedad

/-- Art. 115 COOTAD: competencias concurrentes se gestionan obligatoriamente de manera concurrente. -/
def gestionConcurrenteObligatoriaArt115 (esTitularidadCompartida gestionConcurrenteYObservaCNC : Bool) : Bool :=
  !esTitularidadCompartida || gestionConcurrenteYObservaCNC

/-- Art. 117 COOTAD: sede del CNC decidida por mayoría de votos de sus integrantes. -/
def sedeCNCValidaArt117 (votosAFavor totalIntegrantes : Nat) : Bool :=
  totalIntegrantes > 0 && decide (votosAFavor * 2 > totalIntegrantes)

/-- Art. 118 COOTAD: CNC integrado por `5` miembros; quórum por mayoría absoluta (`> 5/2`, mínimo `3`). -/
def totalMiembrosCNCArt118 : Nat := 5

def quorumSesionCNCArt118 (miembrosPresentes : Nat) : Bool :=
  decide (miembrosPresentes * 2 > totalMiembrosCNCArt118)

/-- Art. 119 COOTAD: atribuciones legales taxativas del CNC. -/
def funcionCNCReconocidaArt119 (_f : FuncionCNCArt119) : Bool := true

/-- Art. 121 COOTAD: resoluciones del CNC motivadas, por mayoría absoluta (voto dirimente del presidente en empate)
    y publicadas en el Registro Oficial. -/
def resolucionCNCValidaArt121
    (motivada publicadaRO : Bool) (votosAFavor votosEnContra : Nat) (votoDirimentePresidente : Bool) : Bool :=
  motivada && publicadaRO &&
  (decide (votosAFavor * 2 > totalMiembrosCNCArt118) ||
   (votosAFavor == votosEnContra && votoDirimentePresidente))

/-- Art. 122 COOTAD: Secretario Ejecutivo del CNC nombrado de terna presentada por el Presidente. -/
def nombramientoSecretarioEjecutivoCNCArt122 (provieneDeTernaPresidente aprobadoPorCNC : Bool) : Bool :=
  provieneDeTernaPresidente && aprobadoPorCNC

/-- Art. 123 COOTAD: comisión de costeo paritaria (`3` gobierno central + `3` GAD); en empate,
    voto dirimente del organismo de planificación del Estado. -/
def integrantesPorParteComisionCosteoArt123 : Nat := 3

def comisionCosteoParitariaValidaArt123
    (repsGobiernoCentral repsGAD votosAFavor votosEnContra : Nat) (votoDirimentePlanificacion : Bool) : Bool :=
  repsGobiernoCentral == integrantesPorParteComisionCosteoArt123 &&
  repsGAD == integrantesPorParteComisionCosteoArt123 &&
  (decide (votosAFavor > votosEnContra) ||
   (votosAFavor == votosEnContra && votoDirimentePlanificacion))

/-- Art. 124 COOTAD: el ejercicio de competencias garantiza autonomía política, administrativa y financiera. -/
def ejercicioCompetenciaRespetaAutonomiaArt124 (politica administrativa financiera : Bool) : Bool :=
  politica && administrativa && financiera

/-- Art. 125 COOTAD: asunción progresiva de nuevas competencias exclusivas conforme determine el CNC. -/
def asuncionProgresivaCompetenciaArt125 (titularConstitucional cronogramaCNC : Bool) : Bool :=
  titularConstitucional && cronogramaCNC

/-- Art. 126 COOTAD: gestión concurrente de competencia exclusiva de otro nivel mediante convenio expreso. -/
def gestionConcurrenteAutorizadaArt126 (esSectorPrivativo autorizacionExpresaPorConvenio : Bool) : Bool :=
  !esSectorPrivativo && autorizacionExpresaPorConvenio

/-- Art. 127 COOTAD: ejercicio territorial en circunscripción propia, o con coordinación en infraestructura supraterritorial. -/
def ejercicioTerritorialCompetenciaValidoArt127 (atiendePoblacionMayor coordinadoConTitularesZona : Bool) : Bool :=
  !atiendePoblacionMayor || coordinadoConTitularesZona

/-- Art. 128 COOTAD: convenios de ventanillas únicas de atención ciudadana cuando la ley lo permita. -/
def convenioVentanillaUnicaValidoArt128 (acordeModeloGestion permitidoPorLey : Bool) : Bool :=
  acordeModeloGestion && permitidoPorLey

/-- Art. 129 COOTAD: asignación de titularidad por nivel de vialidad. -/
def titularCompetenciaVialidadArt129 (n : NivelVialidadArt129) : TitularVialidadArt129 :=
  match n with
  | .troncalesNacionales => .gobiernoCentral
  | .sistemaVialRegional => .gadRegional
  | .sistemaVialProvincialNoUrbano => .gadProvincial
  | .vialidadUrbanaCantonal => .gadMunicipal
  | .vialidadParroquialYVecinal => .gadParroquialRural

/-- Art. 130 COOTAD: control operativo de tránsito y sujeción obligatoria a resoluciones ANT. -/
def controlTransitoValidoArt130
    (enRedVialEstatalDelegada cumpleResolucionesANT esPoliciaOCTE esMunicipioAsumido : Bool) : Bool :=
  cumpleResolucionesANT && (esMunicipioAsumido || (!enRedVialEstatalDelegada && esPoliciaOCTE))

/-- Art. 132 COOTAD: prohibición absoluta de cualquier modelo de privatización del agua en cuencas hidrográficas. -/
def modeloGestionCuencaPermitidoArt132 (implicaPrivatizacionAgua coordinaAutoridadUnicaAgua : Bool) : Bool :=
  !implicaPrivatizacionAgua && coordinaAutoridadUnicaAgua

/-- Art. 133 COOTAD: servicio de riego solo por personas jurídicas estatales o comunitarias (nunca privadas). -/
def prestadorServicioRiegoValidoArt133 (p : TipoPrestadorRiegoArt133) : Bool :=
  match p with
  | .personaJuridicaEstatal => true
  | .organizacionComunitaria => true
  | .entidadPrivada => false

/-- Art. 134 COOTAD: planificación y construcción de redes de mercados cantonales corresponde al GAD municipal. -/
def infraestructuraMercadosCantonalesCompetenteArt134 (esGadMunicipal sujecionSoberaniaAlimentaria : Bool) : Bool :=
  esGadMunicipal && sujecionSoberaniaAlimentaria

/-- Art. 136 COOTAD: municipio no puede controlar su propia obra ejecutada por administración directa;
    cambio de uso de suelo en áreas de protección/riesgo requiere informe favorable dual. -/
def municipioPuedeControlarObraPropiaArt136 (ejecutadaPorAdministracionDirecta : Bool) : Bool :=
  !ejecutadaPorAdministracionDirecta

def cambioUsoSueloAreaProtegidaValidoArt136 (informeAmbientalNacional informeGestionRiesgos : Bool) : Bool :=
  informeAmbientalNacional && informeGestionRiesgos

/-- Art. 137 COOTAD: interrupción de servicios básicos públicos genera responsabilidad salvo caso fortuito o fuerza mayor. -/
def interrupcionServicioBasicoSancionableArt137 (interrumpido casoFortuitoOFuerzaMayor : Bool) : Bool :=
  interrumpido && !casoFortuitoOFuerzaMayor

/-- Art. 138 COOTAD: construcción y mantenimiento de infraestructura de salud y educación por GAD municipal/metropolitano
    requiere autorización previa del ente rector mediante convenio. -/
def construccionInfraestructuraSaludEducacionGADArt138 (autorizacionPreviaConvenio sujetaRegulacionNacional : Bool) : Bool :=
  autorizacionPreviaConvenio && sujetaRegulacionNacional

/-- Art. 139 COOTAD: actualización obligatoria de catastros urbanos y rurales cada `2` años,
    sin perjuicio de actualización solicitada a costa del propietario. -/
def plazoActualizacionCatastroAniosArt139 : Anios := ⟨2⟩

def catastroActualizadoEnPlazoArt139 (aniosDesdeUltimaActualizacion : Anios) (solicitudPropietarioACosta : Bool) : Bool :=
  solicitudPropietarioACosta || decide (aniosDesdeUltimaActualizacion.valor ≤ plazoActualizacionCatastroAniosArt139.valor)

/-- Art. 140 COOTAD: municipios obligados a expedir ordenanzas de normas sísmicas y gestión de riesgos. -/
def ordenanzaRiesgoSismicoObligatoriaArt140 (tieneOrdenanzaConstruccionYPrevencion acordeLineamientosTecnicos : Bool) : Bool :=
  tieneOrdenanzaConstruccionYPrevencion && acordeLineamientosTecnicos

/-- Art. 140-1 COOTAD: cuerpos de bomberos adscritos a GAD municipales con autonomía cuádruple. -/
def bomberoAdscritoAutonomoArt140_1 (adscritoAMunicipio autonomiaAdminFinancieraPresupOperativa : Bool) : Bool :=
  adscritoAMunicipio && autonomiaAdminFinancieraPresupOperativa

/-- Art. 141 COOTAD: acceso sin costo (`0`) a materiales áridos y pétreos para obra pública de instituciones
    públicas y GAD, conforme planes aprobados. -/
def accesoMaterialesPetreosObraPublicaArt141 (esObraPublicaSectorPublicoOGAD : Bool) (montoCobrado : CentavosUSD) : Bool :=
  esObraPublicaSectorPublicoOGAD && montoCobrado.valor == 0

/-- Art. 142 COOTAD: parámetros y tarifas de registros de la propiedad fijados por respectivos GAD municipales. -/
def tarifaRegistroPropiedadFijadaPorMunicipioArt142 (fijadaPorGadMunicipal : Bool) : Bool :=
  fijadaPorGadMunicipal

/-- Art. 143 COOTAD: aprobación de personalidad jurídica de organizaciones sociales por gobernador regional;
    apelación ante consejo regional. -/
def resolucionPersonalidadJuridicaOrgArt143 (resuelveGobernadorRegional enApelacionConsejoRegional : Bool) : Bool :=
  resuelveGobernadorRegional || enApelacionConsejoRegional

/-- Art. 144 COOTAD: expropiación de bienes inmuebles del patrimonio cultural en riesgo requiere informe técnico del INPC. -/
def expropiacionPatrimonioCulturalValidaArt144 (enRiesgoDestruccionOAbandono informeTecnicoINPC : Bool) : Bool :=
  enRiesgoDestruccionOAbandono && informeTecnicoINPC

/-- Art. 145 COOTAD: infraestructura física y espacios públicos parroquiales ejecutados concurrentemente con
    provincial y municipal acorde a planes y presupuesto participativo. -/
def infraestructuraParroquialCoordinadaArt145 (enPlanDesarrolloYPresupuesto coordinaProvincialOMunicipal : Bool) : Bool :=
  enPlanDesarrolloYPresupuesto && coordinaProvincialOMunicipal

/-- Art. 146 COOTAD: informe negativo de vigilancia parroquial obliga a máxima autoridad observada a resolver inmediatamente. -/
def deberRespuestaInformeNegativoParroquialArt146 (informeNegativoEmitido resolvioInmediatamente : Bool) : Bool :=
  !informeNegativoEmitido || resolvioInmediatamente

/-- Art. 149 COOTAD: competencias adicionales pertenecen a sectores comunes no asignados expresamente. -/
def competenciaEsAdicionalArt149 (enSectorComun asignadaExpresamente : Bool) : Bool :=
  enSectorComun && !asignadaExpresamente

/-- Art. 150 COOTAD: competencias residuales excluyen sectores estratégicos, privativos o exclusivos del gobierno central. -/
def competenciaEsResidualArt150
    (asignadaConstitucionOLey esSectorEstrategicoOPrivativo esExclusivaGobiernoCentral susceptibleTransferencia : Bool) : Bool :=
  !asignadaConstitucionOLey && !esSectorEstrategicoOPrivativo && !esExclusivaGobiernoCentral && susceptibleTransferencia

/-- Art. 152 COOTAD: diseño del fortalecimiento institucional corresponde al CNC en coordinación con asociaciones de GAD. -/
def rolCNCFortalecimientoArt152 (disenadoPorCNC coordinadoConAsociacionesGAD : Bool) : Bool :=
  disenadoPorCNC && coordinadoConAsociacionesGAD

/-- Art. 153 COOTAD: financiamiento obligatorio de fortalecimiento por PGE (CNC) y presupuestos de los GAD. -/
def financiamientoFortalecimientoObligatorioArt153 (recursosPGE recursosPropiosGAD : Bool) : Bool :=
  recursosPGE && recursosPropiosGAD

/-- Art. 154 COOTAD: entrega efectiva de recursos materiales, tecnológicos, talento humano y financieros en plazo
    máximo de `3` meses desde publicación en el Registro Oficial de la resolución de transferencia. -/
def plazoEntregaRecursosTransferenciaMesesArt154 : Meses := ⟨3⟩

def entregaRecursosEnPlazoArt154 (mesesDesdePublicacionRO : Meses) (publicadaRO : Bool) : Bool :=
  publicadaRO && decide (mesesDesdePublicacionRO.valor ≤ plazoEntregaRecursosTransferenciaMesesArt154.valor)

/-- Art. 155 COOTAD: incumplimiento de plazos y obligaciones de transferencia acarrea destitución previo debido proceso. -/
def procedeDestitucionPorIncumplimientoPlazosArt155 (incumplioPlazoLegal debidoProcesoCumplido : Bool) : Bool :=
  incumplioPlazoLegal && debidoProcesoCumplido

/-- Art. 156 COOTAD: CNC presenta informe anual (`1` año) a la Asamblea Nacional. -/
def periodicidadInformeCNCAniosArt156 : Anios := ⟨1⟩

def informeAnualCNCEnPlazoArt156 (aniosDesdeUltimoInforme : Anios) : Bool :=
  decide (aniosDesdeUltimoInforme.valor ≤ periodicidadInformeCNCAniosArt156.valor)

/-- Art. 157 COOTAD: intervención temporal y subsidiaria exclusiva por causales taxativas, o por emergencia
    declarada con notificación inmediata al CNC. -/
def intervencionAutorizadaArt157
    (causal : Option CausalIntervencionArt157) (autorizacionCNC emergenciaDeclarada notificoInmediatamenteCNC : Bool) : Bool :=
  (causal.isSome && autorizacionCNC) || (emergenciaDeclarada && notificoInmediatamenteCNC)

/-- Art. 158 COOTAD: resolución de intervención vigente desde publicación en RO con cronograma de fortalecimiento. -/
def resolucionIntervencionEficazArt158 (publicadaRO contieneCronogramaFortalecimiento : Bool) : Bool :=
  publicadaRO && contieneCronogramaFortalecimiento

/-- Art. 159 COOTAD: la intervención en ningún caso implica sustitución del GAD ni de sus autoridades. -/
def intervencionImplicaSustitucionArt159 (_intervencionActiva : Bool) : Bool := false

/-- Art. 160 COOTAD: terminada la intervención, gobierno interventor rinde cuentas ante CNC, GAD y ciudadanía. -/
def rendicionCuentasPostIntervencionArt160 (anteCNC anteGadIntervenido anteCiudadania : Bool) : Bool :=
  anteCNC && anteGadIntervenido && anteCiudadania

/-- Art. 161 COOTAD: restitución de competencia por resolución motivada del CNC o transcurso del plazo del cronograma
    sin resolución que mantenga la intervención. -/
def competenciaRestituidaArt161 (resolucionMotivadaRestitucion plazoCronogramaVencido existeResolucionProrroga : Bool) : Bool :=
  resolucionMotivadaRestitucion || (plazoCronogramaVencido && !existeResolucionProrroga)

/-- Art. 162 COOTAD: ante omisión o ineficiencia del gobierno central, CNC fija plazo; incumplido, solicita destitución. -/
def procedeSolicitudDestitucionCentralArt162 (exigenciaConPlazoNotificada atendidaEnPlazo : Bool) : Bool :=
  exigenciaConPlazoNotificada && !atendidaEnPlazo

/-- Art. 165 COOTAD: recursos transferidos, generados y recaudados por GAD son recursos públicos sujetos a transparencia. -/
def sonRecursosPublicosControlablesArt165 (aplicaTransparenciaYControlPublico : Bool) : Bool :=
  aplicaTransparenciaYControlPublico

/-- Art. 166 COOTAD: toda norma GAD que genere obligación financiera debe establecer fuente de financiamiento. -/
def normaConObligacionFinancieraValidaArt166 (estableceFuenteFinanciamiento tasasIngresanAPresupuesto : Bool) : Bool :=
  estableceFuenteFinanciamiento && tasasIngresanAPresupuesto

/-- Art. 167 COOTAD: prohibición de invertir recursos de GAD en el exterior sin autorización legal expresa. -/
def inversionRecursosExteriorPermitidaArt167 (autorizacionLegalExpresa : Bool) : Bool :=
  autorizacionLegalExpresa

/-- Art. 168 COOTAD: remisión trimestral de cédulas presupuestarias y balances; incumplimiento deliberado sancionado
    con multa del `25 %` (`2500` bps) de la remuneración básica unificada de la máxima autoridad. -/
def multaIncumplimientoFinancieroBpsArt168 : PuntosBase := ⟨2500⟩

def sancionIncumplimientoTrimestralCentavosArt168
    (incumplimientoDeliberado : Bool) (remuneracionMaximaAutoridad : CentavosUSD) : CentavosUSD :=
  if incumplimientoDeliberado then
    ⟨aplicarPuntosBase remuneracionMaximaAutoridad.valor multaIncumplimientoFinancieroBpsArt168⟩
  else ⟨0⟩

/-- Art. 169 COOTAD: incentivos o beneficios tributarios solo mediante ordenanza y con compensación `≥` disminución. -/
def incentivoTributarioGADValidoArt169
    (emitidoPorOrdenanza tieneInformeImpactoYMetodologia : Bool)
    (impactoCompensacion disminucionIngreso : CentavosUSD) : Bool :=
  emitidoPorOrdenanza && tieneInformeImpactoYMetodologia &&
  decide (impactoCompensacion.valor ≥ disminucionIngreso.valor)

/-- Art. 170 COOTAD: subsidios solidarios cruzados en el cobro por prestación de servicios básicos. -/
def tarifaServicioBasicoConSubsidioCruzadoArt170 (aplicaSubsidioCruzado : Bool) : Bool :=
  aplicaSubsidioCruzado

/-- Art. 172 COOTAD: prohibición de duplicar tasas en los respectivos territorios; solo regionales organizan loterías. -/
def creacionTasaSinDuplicidadArt172 (existeOtraTasaPorMismoConcepto : Bool) : Bool :=
  !existeOtraTasaPorMismoConcepto

def loteriaRegionalPermitidaArt172 (esGobiernoRegional : Bool) : Bool :=
  esGobiernoRegional

/-- Art. 174 COOTAD: transferencias, legados y donaciones sin contraprestación. -/
def esTransferenciaSinContraprestacionArt174 (conContraprestacion : Bool) : Bool :=
  !conContraprestacion

/-- Art. 175 COOTAD: derecho a participar en rentas de recursos no renovables independiente de restauración ambiental. -/
def derechoParticipacionNoRenovablesArt175 (explotaOIndustrializaEnCircunscripcion : Bool) : Bool :=
  explotaOIndustrializaEnCircunscripcion

/-- Art. 176 COOTAD: gobierno central dispone de `90` días de plazo para otorgar garantías de crédito a GAD
    con capacidad de pago. -/
def plazoGarantiaCreditoGobiernoCentralDiasArt176 : Dias := ⟨90⟩

def garantiaCreditoEnPlazoArt176 (diasDesdeSolicitud : Dias) (tieneCapacidadPago : Bool) : Bool :=
  tieneCapacidadPago && decide (diasDesdeSolicitud.valor ≤ plazoGarantiaCreditoGobiernoCentralDiasArt176.valor)

/-- Art. 177 COOTAD: restitución obligatoria por gobierno regional tras resolución SRI o sentencia ejecutoriada. -/
def restitucionImpuestoRegionalObligatoriaArt177 (resolucionSRI sentenciaJudicial : Bool) : Bool :=
  resolucionSRI || sentenciaJudicial

/-- Art. 178 COOTAD: distribución entre gobiernos regionales según domicilio en matriculación o primer adquirente. -/
def criterioDomicilioImpuestoRegionalArt178 (esICEVehicular domicilioMatriculacion domicilioPrimerAdquirente : Bool) : Bool :=
  if esICEVehicular then domicilioPrimerAdquirente else domicilioMatriculacion

/-- Art. 180 COOTAD: gobiernos provinciales beneficiarios de una milésima por ciento (`0,001 %` = `1/100000`)
    adicional al impuesto de Alcabalas. -/
def adicionalAlcabalasProvincialCentavosArt180 (baseAlcabalas : CentavosUSD) : CentavosUSD :=
  ⟨baseAlcabalas.valor / 100000⟩

/-- Art. 181 COOTAD: creación, modificación o supresión de tasas y CEM provinciales mediante norma provincial. -/
def normaProvincialTasaCEMValidaArt181 (porNormaProvincial dentroCompetenciasYCircunscripcion : Bool) : Bool :=
  porNormaProvincial && dentroCompetenciasYCircunscripcion

/-- Art. 182 COOTAD: tope de responsabilidad del propietario por CEM igual al valor previo de la propiedad;
    recaudación hasta en `10` anualidades contadas desde la terminación de la obra. -/
def maxAnualidadesCEMProvincialArt182 : Anios := ⟨10⟩

def cemProvincialValidaArt182
    (montoCobrado valorPropiedadPrevio : CentavosUSD) (anualidadesPlazo : Anios) : Bool :=
  anualidadesPlazo.valor > 0 &&
  decide (anualidadesPlazo.valor ≤ maxAnualidadesCEMProvincialArt182.valor) &&
  decide (montoCobrado.valor ≤ valorPropiedadPrevio.valor)

/-- Art. 183 COOTAD: exención de CEM cuando las comunidades organizadas aportan trabajo o participación pecuniaria. -/
def exentoCEMPorAporteComunitarioArt183 (aportePecuniarioComunidad aporteTrabajoComunidad : Bool) : Bool :=
  aportePecuniarioComunidad || aporteTrabajoComunidad

/-- Art. 184 COOTAD: contribución especial de mejoramiento vial compartida equitativamente donde exista DM. -/
def contribucionVialCompartidaConDMArt184 (existeDistritoMetropolitano seComparteEquitativamente invertidoEnVialidad : Bool) : Bool :=
  invertidoEnVialidad && (!existeDistritoMetropolitano || seComparteEquitativamente)

/-- Art. 186 COOTAD: fondo con tributos de parroquias rurales: `50 %` (`5000` bps) equitativo entre todas las
    parroquias rurales y `50 %` (`5000` bps) por criterios de población y NBI. -/
def porcentajeEquitativoFondoParroquialBpsArt186 : PuntosBase := ⟨5000⟩
def porcentajePoblacionNBIFondoParroquialBpsArt186 : PuntosBase := ⟨5000⟩

def fondoParroquiasRuralesArt186 (totalFondo : CentavosUSD) : CentavosUSD × CentavosUSD :=
  (⟨aplicarPuntosBase totalFondo.valor porcentajeEquitativoFondoParroquialBpsArt186⟩,
   ⟨aplicarPuntosBase totalFondo.valor porcentajePoblacionNBIFondoParroquialBpsArt186⟩)

/-- Art. 190 COOTAD: determinación anual de transferencias en proforma del PGE. -/
def determinacionProformaTransferenciaGADArt190 (constaEnProformaPGE transferenciaAutomaticaYDirecta : Bool) : Bool :=
  constaEnProformaPGE && transferenciaAutomaticaYDirecta

/-- Art. 193 COOTAD: modelo de equidad territorial en dos tramos con año base `2010`:
    tramo a) monto recibido en `2010`; tramo b) excedente del `21 %` perm. + `10 %` no perm. sobre `2010`.
    Parroquias creadas luego de `2010` reciben promedio de circunvecinas descontado del GAD creador. -/
def anioBaseEquidadTerritorialArt193 : Nat := 2010
def tasaPermanentesEquidadBpsArt193 : PuntosBase := ⟨2100⟩
def tasaNoPermanentesEquidadBpsArt193 : PuntosBase := ⟨1000⟩

def excedenteTramoBEquidadArt193
    (ingresosPermPGE ingresosNoPermPGE montoBase2010 : CentavosUSD) : CentavosUSD :=
  let bolsaTotal := aplicarPuntosBase ingresosPermPGE.valor tasaPermanentesEquidadBpsArt193 +
                    aplicarPuntosBase ingresosNoPermPGE.valor tasaNoPermanentesEquidadBpsArt193
  ⟨bolsaTotal - montoBase2010.valor⟩

def asignacionParroquiaNuevaPost2010Art193
    (anioCreacion : Nat) (promedioCircunvecinas : CentavosUSD) : CentavosUSD :=
  if anioCreacion > anioBaseEquidadTerritorialArt193 then promedioCircunvecinas else ⟨0⟩

/-- Art. 195 COOTAD: densidad poblacional (`habitantes / superficie`) y ponderación rural afirmativa en GAD
    provinciales y cantonales. -/
def densidadPoblacionalArt195 (habitantes superficieKm2 : Nat) : Nat :=
  if superficieKm2 == 0 then 0 else habitantes / superficieKm2

def ponderacionRuralAfirmativaAplicaArt195 (esProvincialOCantonal : Bool) : Bool :=
  esProvincialOCantonal

/-- Art. 196 COOTAD: incremento a asignaciones de Galápagos calculado por IPC respecto al Ecuador continental. -/
def incrementoIPCGalapagosArt196 (asignacionBase : CentavosUSD) (ipcContinentalBps : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase asignacionBase.valor ipcContinentalBps⟩

/-- Art. 198-1 COOTAD: al menos `70 %` (`7000` bps) del presupuesto codificado de egresos no financieros
    de GAD provinciales y municipales debe destinarse a inversión, mantenimiento y reposición de infraestructura;
    excluye grupos 56, 87, 96, 97, 98 y 99 del Clasificador Presupuestario. -/
def pisoInversionEgresosNoFinancierosBpsArt198_1 : PuntosBase := ⟨7000⟩

def esEgresoNoFinancieroArt198_1 (g : GrupoEgresoClasificadorArt198_1) : Bool :=
  match g with
  | .otrosEgresosNoFinancieros => true
  | _ => false

def cumpleRegla70InversionArt198_1 (gastoInversionCodificado totalEgresosNoFinancieros : CentavosUSD) : Bool :=
  totalEgresosNoFinancieros.valor > 0 &&
  decide (gastoInversionCodificado.valor * 10000 ≥
          totalEgresosNoFinancieros.valor * pisoInversionEgresosNoFinancierosBpsArt198_1.valor)

/-- Art. 198-2 COOTAD: rubros computables para la regla del 70 % (subgrupo 73 permitido, grupos 75, 77, 84, 88,
    y programas verificables de prevención de violencia, excluyendo 73.02.05/21/48/49 y gasto corriente). -/
def rubroComputableInversionArt198_2 (r : RubroGastoInversionArt198_2) : Bool :=
  match r with
  | .subgrupo73_02_excluido => false
  | .gastoCorrienteORemuneracionPermanente => false
  | _ => true

/-- Art. 198-3 COOTAD: aprobación de proforma o reformas condicionada a Anexo de Cumplimiento que verifique la regla. -/
def aprobacionPresupuestoConAnexoCumplimientoArt198_3
    (incorporaAnexo certificadoMaximaAutoridad cumplePorcentajeMinimo : Bool) : Bool :=
  incorporaAnexo && certificadoMaximaAutoridad && cumplePorcentajeMinimo

/-- Art. 198-4 COOTAD: publicación trimestral en portal institucional hasta el día `15` del mes siguiente al trimestre. -/
def diaLimitePublicacionTrimestralArt198_4 : Nat := 15

def publicacionTrimestralEnPlazoArt198_4 (diaPublicacionMesSiguiente : Nat) (publicadaEnPortal : Bool) : Bool :=
  publicadaEnPortal && diaPublicacionMesSiguiente > 0 &&
  decide (diaPublicacionMesSiguiente ≤ diaLimitePublicacionTrimestralArt198_4)

/-- Art. 198-5 COOTAD: informe de seguimiento trimestral del ente rector de finanzas dentro de `60` días
    siguientes a la terminación de cada trimestre. -/
def plazoInformeSeguimientoMEFDiasArt198_5 : Dias := ⟨60⟩

def informeSeguimientoMEFEnPlazoArt198_5 (diasDesdeFinTrimestre : Dias) (notificadoAGAD : Bool) : Bool :=
  notificadoAGAD && decide (diasDesdeFinTrimestre.valor ≤ plazoInformeSeguimientoMEFDiasArt198_5.valor)

/-- Art. 198-6 COOTAD: incumplimiento de la regla prioritaria activa porcentajes Art. 271 CRE e informe a CGE. -/
def consecuenciaIncumplimientoRegla70Art198_6 (cumplioRegla70 : Bool) : Bool × Bool :=
  if cumplioRegla70 then (false, false) else (true, true)

/-- Art. 199 COOTAD: promedio de los últimos `3` años para criterios de esfuerzo fiscal, administrativo y metas. -/
def aniosPromedioIndicadoresArt199 : Anios := ⟨3⟩

def ventanaPromedioEsfuerzoFiscalArt199 (aniosConsiderados : Anios) : Bool :=
  decide (aniosConsiderados.valor == aniosPromedioIndicadoresArt199.valor)

/-- Art. 200 COOTAD: asignaciones transferidas mensualmente desde la CUTN con crecimiento ligado a ingresos PGE. -/
def transferenciaMensualValidaArt200 (desdeCUTN periodicidadMensual : Bool) : Bool :=
  desdeCUTN && periodicidadMensual

/-- Art. 201 COOTAD: piso histórico garantizado del presupuesto del ejercicio fiscal `2008`. -/
def anioPisoHistoricoTransferenciasArt201 : Nat := 2008

def cumplePisoHistorico2008Art201 (anioFiscal : Nat) (montoTransferencia montoAnio2008 : CentavosUSD) : Bool :=
  decide (anioFiscal ≥ anioPisoHistoricoTransferenciasArt201) &&
  decide (montoTransferencia.valor ≥ montoAnio2008.valor)

/-- Art. 204 COOTAD: transferencias para nuevas competencias financiadas al menos con promedio de últimos `4` años. -/
def aniosPromedioFinanciamientoNuevaCompetenciaArt204 : Anios := ⟨4⟩

def cumplePisoPromedio4AniosArt204
    (aniosCalculo : Anios) (montoTransferido promedioHistoricoGobiernoCentral : CentavosUSD) : Bool :=
  decide (aniosCalculo.valor ≥ aniosPromedioFinanciamientoNuevaCompetenciaArt204.valor) &&
  decide (montoTransferido.valor ≥ promedioHistoricoGobiernoCentral.valor)

/-- Art. 205 COOTAD: destino exclusivo a las nuevas competencias asumidas; prohibida duplicación o pasivos adicionales. -/
def usoTransferenciaNuevaCompetenciaLicitoArt205
    (destinadoANuevaCompetencia duplicaGasto generaPasivoAdicional : Bool) : Bool :=
  destinadoANuevaCompetencia && !duplicaGasto && !generaPasivoAdicional

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % (0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-91", categoria := .definicion, resumen := "Naturaleza y elección del vicealcalde metropolitano sin pérdida de calidad de concejal.", funcionesAsociadas := ["vicealcaldeMantieneCalidadConcejalArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Atribuciones del vicealcalde metropolitano, subrogación por ausencia > 3 días y nulidad por conflicto.", funcionesAsociadas := ["TipoAusenciaAlcaldeDMArt92", "umbralAusenciaSubrogacionDiasArt92", "subrogaVicealcaldeDMAArt92", "resolucionConcejoValidaIncompatibilidadArt92"] }
  , { unidadId := "art-92-1", categoria := .regla_derrotable, resumen := "Límite máximo de 90 días continuos de ausencia temporal del alcalde metropolitano y conversión en definitiva.", funcionesAsociadas := ["maxAusenciaTemporalAlcaldeDiasArt92_1", "ausenciaConvertidaEnDefinitivaArt92_1"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Naturaleza de las circunscripciones territoriales indígenas, afroecuatorianas y montubias y dictamen previo CC.", funcionesAsociadas := ["estatutoCTCPNHabilitadoParaConsultaArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Conformación de circunscripciones territoriales especiales con al menos 2/3 de votos válidos.", funcionesAsociadas := ["consultaCTCPNAprobadaArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Iniciativa (10 % habitantes / mayoría comunitaria o 3/4 GAD), convocatoria CNE en 45 días y espera de 2 años.", funcionesAsociadas := ["respaldoHabitantesMinBpsArt95", "plazoConvocatoriaCNEDiasArt95", "plazoEsperaReintentoAniosArt95", "iniciativaCTCPNValidaArt95", "convocatoriaCNEEnPlazoArt95", "puedeRetomarIniciativaTrasNegativaArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Fusión de circunscripciones especiales: remisión en 30 días y vigencia por ministerio de ley a los 180 días.", funcionesAsociadas := ["plazoRemisionProyectoFusionDiasArt96", "plazoTratamientoProyectoFusionDiasArt96", "fusionAprobadaYRemitidaEnPlazoArt96", "fusionVigentePorMinisterioLeyArt96"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Derechos colectivos y delegación de competencias cuando no puedan constituirse en circunscripción territorial.", funcionesAsociadas := ["delegacionCompetenciasPueblosArt97"] }
  , { unidadId := "art-98", categoria := .definicion, resumen := "Nivel de gobierno (provincial, cantonal o parroquial) de las circunscripciones territoriales especiales.", funcionesAsociadas := ["NivelGAD_CTCPNArt98", "nivelGadCTCPNArt98"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Sustitución del nivel de gobierno previo al asumir competencias la circunscripción territorial.", funcionesAsociadas := ["nivelAnteriorExtinguidoArt99"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Administración comunitaria de territorios ancestrales en áreas naturales protegidas.", funcionesAsociadas := ["administracionComunitariaEnAreaProtegidaArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Pueblos de contacto reciente y prohibición absoluta de actividad extractiva en aislamiento voluntario.", funcionesAsociadas := ["actividadExtractivaPermitidaEnAislamientoArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Asignación del gobierno central con cargo al PGE para conformación de circunscripciones especiales.", funcionesAsociadas := ["financiamientoProcesoCTCPNValidoArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Propiedad imprescriptible, inalienable, inembargable, indivisible y exenta de tierras comunitarias.", funcionesAsociadas := ["actoSobreTierraComunitariaValidoArt103"] }
  , { unidadId := "art-104", categoria := .definicion, resumen := "Régimen especial de la provincia de Galápagos administrado por el Consejo de Gobierno.", funcionesAsociadas := ["regimenEspecialGalapagosValidoArt104"] }
  , { unidadId := "art-105", categoria := .definicion, resumen := "Definición de descentralización y exigencia de transferencia integral de recursos y talento humano.", funcionesAsociadas := ["transferenciaDescentralizacionCompletaArt105"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "Prohibición de transferir recursos inferiores a los destinados por el gobierno central.", funcionesAsociadas := ["recursosTransferidosSuficientesArt107"] }
  , { unidadId := "art-108", categoria := .definicion, resumen := "Definición conceptual del Sistema Nacional de Competencias.", funcionesAsociadas := [] }
  , { unidadId := "art-109", categoria := .definicion, resumen := "Clasificación de sectores de intervención estatal en privativos, estratégicos y comunes.", funcionesAsociadas := ["TipoSectorEstadoArt109", "sectorEsDescentralizableArt109"] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Sectores privativos exclusivos del gobierno central y prohibición absoluta de descentralización.", funcionesAsociadas := ["SectorPrivativoArt110", "esDescentralizableSectorPrivativoArt110"] }
  , { unidadId := "art-111", categoria := .regla_derrotable, resumen := "Sectores estratégicos: rectoría exclusiva del gobierno central y concurrencia en demás facultades.", funcionesAsociadas := ["competenciaSectorEstrategicoPermitidaGADArt111"] }
  , { unidadId := "art-112", categoria := .definicion, resumen := "Definición de sectores comunes descentralizables bajo el principio de subsidiariedad.", funcionesAsociadas := ["sectorComunDescentralizableArt112"] }
  , { unidadId := "art-113", categoria := .definicion, resumen := "Definición de competencias como capacidades de acción ejercidas mediante facultades.", funcionesAsociadas := [] }
  , { unidadId := "art-114", categoria := .definicion, resumen := "Definición de competencias exclusivas de titularidad de un solo nivel.", funcionesAsociadas := [] }
  , { unidadId := "art-115", categoria := .definicion, resumen := "Definición y gestión obligatoriamente concurrente de competencias concurrentes.", funcionesAsociadas := ["gestionConcurrenteObligatoriaArt115"] }
  , { unidadId := "art-117", categoria := .definicion, resumen := "Naturaleza autónoma del Consejo Nacional de Competencias y sede por mayoría de votos.", funcionesAsociadas := ["sedeCNCValidaArt117"] }
  , { unidadId := "art-118", categoria := .regla_determinista, resumen := "Integración de 5 miembros del CNC y quórum de mayoría absoluta en sesiones.", funcionesAsociadas := ["totalMiembrosCNCArt118", "quorumSesionCNCArt118"] }
  , { unidadId := "art-119", categoria := .definicion, resumen := "Catálogo de atribuciones y funciones del Consejo Nacional de Competencias.", funcionesAsociadas := ["FuncionCNCArt119", "funcionCNCReconocidaArt119"] }
  , { unidadId := "art-120", categoria := .no_operativa, resumen := "Disposición presupuestaria programática de asignación de recursos al CNC con cargo al PGE.", funcionesAsociadas := [] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Validez de resoluciones del CNC: motivación, mayoría absoluta, voto dirimente y publicación en RO.", funcionesAsociadas := ["resolucionCNCValidaArt121"] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "Secretaría Ejecutiva del CNC nombrada de terna presidencial con representación legal.", funcionesAsociadas := ["nombramientoSecretarioEjecutivoCNCArt122"] }
  , { unidadId := "art-123", categoria := .regla_determinista, resumen := "Comisión técnica paritaria de costeo (3 gobierno central + 3 GAD) y voto dirimente de planificación.", funcionesAsociadas := ["integrantesPorParteComisionCosteoArt123", "comisionCosteoParitariaValidaArt123"] }
  , { unidadId := "art-124", categoria := .regla_determinista, resumen := "Garantía obligatoria de autonomía política, administrativa y financiera en el ejercicio competencial.", funcionesAsociadas := ["ejercicioCompetenciaRespetaAutonomiaArt124"] }
  , { unidadId := "art-125", categoria := .regla_determinista, resumen := "Titularidad constitucional y asunción progresiva de nuevas competencias exclusivas.", funcionesAsociadas := ["asuncionProgresivaCompetenciaArt125"] }
  , { unidadId := "art-126", categoria := .regla_derrotable, resumen := "Gestión concurrente de competencias exclusivas de otro nivel mediante convenio expreso.", funcionesAsociadas := ["gestionConcurrenteAutorizadaArt126"] }
  , { unidadId := "art-127", categoria := .regla_derrotable, resumen := "Ejercicio territorial de competencias exclusivas y coordinación en obras de zona de influencia mayor.", funcionesAsociadas := ["ejercicioTerritorialCompetenciaValidoArt127"] }
  , { unidadId := "art-128", categoria := .regla_derrotable, resumen := "Sistema integral de gestión competencial y convenios de ventanillas únicas de atención.", funcionesAsociadas := ["convenioVentanillaUnicaValidoArt128"] }
  , { unidadId := "art-129", categoria := .regla_determinista, resumen := "Distribución de la competencia de vialidad entre gobierno central y niveles de GAD.", funcionesAsociadas := ["NivelVialidadArt129", "TitularVialidadArt129", "titularCompetenciaVialidadArt129"] }
  , { unidadId := "art-130", categoria := .regla_derrotable, resumen := "Competencia de tránsito, transporte terrestre, seguridad vial y obligatoriedad de normas ANT.", funcionesAsociadas := ["controlTransitoValidoArt130"] }
  , { unidadId := "art-132", categoria := .regla_derrotable, resumen := "Gestión regional de cuencas hidrográficas y prohibición absoluta de privatización del agua.", funcionesAsociadas := ["modeloGestionCuencaPermitidoArt132"] }
  , { unidadId := "art-133", categoria := .regla_determinista, resumen := "Competencia provincial de riego y reserva exclusiva para prestadores estatales o comunitarios.", funcionesAsociadas := ["TipoPrestadorRiegoArt133", "prestadorServicioRiegoValidoArt133"] }
  , { unidadId := "art-134", categoria := .regla_determinista, resumen := "Soberanía alimentaria regional y competencia municipal en redes de mercados cantonales.", funcionesAsociadas := ["infraestructuraMercadosCantonalesCompetenteArt134"] }
  , { unidadId := "art-136", categoria := .regla_derrotable, resumen := "Sistema de gestión ambiental, prohibición de autocontrol municipal y restricción en áreas protegidas.", funcionesAsociadas := ["municipioPuedeControlarObraPropiaArt136", "cambioUsoSueloAreaProtegidaValidoArt136"] }
  , { unidadId := "art-137", categoria := .regla_derrotable, resumen := "Servicios públicos de agua potable y saneamiento; responsabilidad por interrupción sin fuerza mayor.", funcionesAsociadas := ["interrupcionServicioBasicoSancionableArt137"] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Infraestructura de salud y educación por GAD municipal con convenio previo del ente rector.", funcionesAsociadas := ["construccionInfraestructuraSaludEducacionGADArt138"] }
  , { unidadId := "art-139", categoria := .regla_derrotable, resumen := "Catastros inmobiliarios municipales y obligación de actualización cada 2 años.", funcionesAsociadas := ["plazoActualizacionCatastroAniosArt139", "catastroActualizadoEnPlazoArt139"] }
  , { unidadId := "art-140", categoria := .regla_determinista, resumen := "Gestión integral de riesgos y obligatoriedad municipal de ordenanzas de prevención sísmica.", funcionesAsociadas := ["ordenanzaRiesgoSismicoObligatoriaArt140"] }
  , { unidadId := "art-140-1", categoria := .definicion, resumen := "Adscripción municipal de cuerpos de bomberos con autonomía administrativa, financiera y operativa.", funcionesAsociadas := ["bomberoAdscritoAutonomoArt140_1"] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Competencia municipal sobre áridos y pétreos y acceso sin costo para obra pública.", funcionesAsociadas := ["accesoMaterialesPetreosObraPublicaArt141"] }
  , { unidadId := "art-142", categoria := .regla_determinista, resumen := "Administración municipal del registro de la propiedad y fijación local de tarifas.", funcionesAsociadas := ["tarifaRegistroPropiedadFijadaPorMunicipioArt142"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Personalidad jurídica de organizaciones sociales por gobernador regional y apelación ante consejo.", funcionesAsociadas := ["resolucionPersonalidadJuridicaOrgArt143"] }
  , { unidadId := "art-144", categoria := .regla_determinista, resumen := "Patrimonio cultural cantonal y requisito de informe técnico INPC para expropiación.", funcionesAsociadas := ["expropiacionPatrimonioCulturalValidaArt144"] }
  , { unidadId := "art-145", categoria := .regla_determinista, resumen := "Infraestructura física y espacios públicos de parroquias rurales en concurrencia territorial.", funcionesAsociadas := ["infraestructuraParroquialCoordinadaArt145"] }
  , { unidadId := "art-146", categoria := .regla_determinista, resumen := "Vigilancia ciudadana parroquial rural y deber de resolución inmediata ante informe negativo.", funcionesAsociadas := ["deberRespuestaInformeNegativoParroquialArt146"] }
  , { unidadId := "art-148", categoria := .no_operativa, resumen := "Cláusula de remisión y coordinación sobre derechos de niñas, niños y adolescentes.", funcionesAsociadas := [] }
  , { unidadId := "art-149", categoria := .definicion, resumen := "Definición de competencias adicionales en sectores comunes.", funcionesAsociadas := ["competenciaEsAdicionalArt149"] }
  , { unidadId := "art-150", categoria := .definicion, resumen := "Definición de competencias residuales transferibles por el CNC.", funcionesAsociadas := ["competenciaEsResidualArt150"] }
  , { unidadId := "art-151", categoria := .no_operativa, resumen := "Disposición programática sobre el proceso permanente de fortalecimiento institucional.", funcionesAsociadas := [] }
  , { unidadId := "art-152", categoria := .regla_determinista, resumen := "Diseño del proceso de fortalecimiento institucional a cargo del CNC y red de formación.", funcionesAsociadas := ["rolCNCFortalecimientoArt152"] }
  , { unidadId := "art-153", categoria := .regla_determinista, resumen := "Financiamiento obligatorio del fortalecimiento institucional con recursos del PGE y GAD.", funcionesAsociadas := ["financiamientoFortalecimientoObligatorioArt153"] }
  , { unidadId := "art-154", categoria := .regla_determinista, resumen := "Procedimiento de transferencia de competencias y entrega efectiva de recursos en hasta 3 meses.", funcionesAsociadas := ["plazoEntregaRecursosTransferenciaMesesArt154", "entregaRecursosEnPlazoArt154"] }
  , { unidadId := "art-155", categoria := .regla_determinista, resumen := "Destitución y responsabilidad política por incumplimiento de plazos de transferencia.", funcionesAsociadas := ["procedeDestitucionPorIncumplimientoPlazosArt155"] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Obligación de informe anual del CNC a la Asamblea Nacional.", funcionesAsociadas := ["periodicidadInformeCNCAniosArt156", "informeAnualCNCEnPlazoArt156"] }
  , { unidadId := "art-157", categoria := .regla_derrotable, resumen := "Causales taxativas de intervención temporal y subsidiaria por CNC y excepción de emergencia.", funcionesAsociadas := ["CausalIntervencionArt157", "intervencionAutorizadaArt157"] }
  , { unidadId := "art-158", categoria := .regla_determinista, resumen := "Procedimiento formal de intervención, vigencia desde RO y cronograma de fortalecimiento.", funcionesAsociadas := ["resolucionIntervencionEficazArt158"] }
  , { unidadId := "art-159", categoria := .regla_determinista, resumen := "Carácter temporal de la intervención y prohibición absoluta de sustitución institucional.", funcionesAsociadas := ["intervencionImplicaSustitucionArt159"] }
  , { unidadId := "art-160", categoria := .regla_determinista, resumen := "Rendición de cuentas obligatoria del gobierno interventor al finalizar la intervención.", funcionesAsociadas := ["rendicionCuentasPostIntervencionArt160"] }
  , { unidadId := "art-161", categoria := .regla_determinista, resumen := "Restitución anticipada o automática por vencimiento del cronograma de intervención.", funcionesAsociadas := ["competenciaRestituidaArt161"] }
  , { unidadId := "art-162", categoria := .regla_determinista, resumen := "Correctivos con plazo determinado y solicitud de destitución ante omisión del gobierno central.", funcionesAsociadas := ["procedeSolicitudDestitucionCentralArt162"] }
  , { unidadId := "art-164", categoria := .estandar_abierto { unidadId := "art-164", conceptoIndeterminado := "Conducción sostenible, responsable y transparente de las finanzas públicas locales", motivoAbstencion := "Estándar cualitativo de sostenibilidad y responsabilidad fiscal remitido a la ley de finanzas públicas sin umbral cuantitativo propio.", autoridadInterprete := "Ente Rector de las Finanzas Públicas y Contraloría General del Estado" }, resumen := "Principio cualitativo de sostenibilidad y responsabilidad financiera de los GAD.", funcionesAsociadas := [] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Carácter público de los recursos de los GAD y deber de control y transparencia.", funcionesAsociadas := ["sonRecursosPublicosControlablesArt165"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Exigencia de fuente de financiamiento en normas de gasto y destino presupuestario de tasas y CEM.", funcionesAsociadas := ["normaConObligacionFinancieraValidaArt166"] }
  , { unidadId := "art-167", categoria := .regla_derrotable, resumen := "Subcuentas en BCE desde CUTN y prohibición de inversión en el exterior sin ley expresa.", funcionesAsociadas := ["inversionRecursosExteriorPermitidaArt167"] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Remisión financiera trimestral y sanción del 25 % de RBU de máxima autoridad por incumplimiento deliberado.", funcionesAsociadas := ["multaIncumplimientoFinancieroBpsArt168", "sancionIncumplimientoTrimestralCentavosArt168"] }
  , { unidadId := "art-169", categoria := .regla_determinista, resumen := "Incentivos tributarios locales por ordenanza con medidas de compensación al menos iguales a la pérdida.", funcionesAsociadas := ["incentivoTributarioGADValidoArt169"] }
  , { unidadId := "art-170", categoria := .regla_determinista, resumen := "Obligación de aplicar subsidios solidarios cruzados en tarifas de servicios básicos.", funcionesAsociadas := ["tarifaServicioBasicoConSubsidioCruzadoArt170"] }
  , { unidadId := "art-171", categoria := .definicion, resumen := "Clasificación taxativa de los cinco tipos de recursos financieros de los GAD.", funcionesAsociadas := ["TipoRecursoFinancieroGADArt171"] }
  , { unidadId := "art-172", categoria := .regla_determinista, resumen := "Ingresos propios, prohibición de duplicar tasas y reserva regional para organizar loterías.", funcionesAsociadas := ["creacionTasaSinDuplicidadArt172", "loteriaRegionalPermitidaArt172"] }
  , { unidadId := "art-173", categoria := .definicion, resumen := "Definición del alcance de las transferencias del Presupuesto General del Estado.", funcionesAsociadas := [] }
  , { unidadId := "art-174", categoria := .definicion, resumen := "Definición de transferencias, legados y donaciones sin contraprestación.", funcionesAsociadas := ["esTransferenciaSinContraprestacionArt174"] }
  , { unidadId := "art-175", categoria := .regla_determinista, resumen := "Derecho de participación de los GAD en rentas por explotación de recursos no renovables.", funcionesAsociadas := ["derechoParticipacionNoRenovablesArt175"] }
  , { unidadId := "art-176", categoria := .regla_determinista, resumen := "Fuentes de financiamiento y plazo de 90 días al gobierno central para otorgar garantías de crédito.", funcionesAsociadas := ["plazoGarantiaCreditoGobiernoCentralDiasArt176", "garantiaCreditoEnPlazoArt176"] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Impuestos asignados a gobiernos regionales y deber de restitución tras resolución SRI o sentencia.", funcionesAsociadas := ["restitucionImpuestoRegionalObligatoriaArt177"] }
  , { unidadId := "art-178", categoria := .regla_determinista, resumen := "Criterio territorial de domicilio en matriculación o primer adquirente para distribución regional.", funcionesAsociadas := ["criterioDomicilioImpuestoRegionalArt178"] }
  , { unidadId := "art-180", categoria := .regla_determinista, resumen := "Beneficio provincial adicional de una milésima por ciento (0,001 %) sobre el impuesto de Alcabalas.", funcionesAsociadas := ["adicionalAlcabalasProvincialCentavosArt180"] }
  , { unidadId := "art-181", categoria := .regla_determinista, resumen := "Potestad normativa provincial para crear, modificar o suprimir tasas y contribuciones especiales.", funcionesAsociadas := ["normaProvincialTasaCEMValidaArt181"] }
  , { unidadId := "art-182", categoria := .regla_determinista, resumen := "Tope del valor previo de propiedad y recaudación hasta en 10 anualidades para CEM provincial.", funcionesAsociadas := ["maxAnualidadesCEMProvincialArt182", "cemProvincialValidaArt182"] }
  , { unidadId := "art-183", categoria := .regla_determinista, resumen := "Exoneración de CEM provincial por participación pecuniaria o trabajo de comunidades organizadas.", funcionesAsociadas := ["exentoCEMPorAporteComunitarioArt183"] }
  , { unidadId := "art-184", categoria := .regla_determinista, resumen := "Contribución especial de mejoramiento vial y coparticipación equitativa con distritos metropolitanos.", funcionesAsociadas := ["contribucionVialCompartidaConDMArt184"] }
  , { unidadId := "art-185", categoria := .no_operativa, resumen := "Cláusula remisoria sobre impuestos de ley para gobiernos municipales y metropolitanos.", funcionesAsociadas := [] }
  , { unidadId := "art-186", categoria := .regla_determinista, resumen := "Tasas, plusvalías municipales y fondo parroquial rural distribuido 50 % equitativo y 50 % por población/NBI.", funcionesAsociadas := ["porcentajeEquitativoFondoParroquialBpsArt186", "porcentajePoblacionNBIFondoParroquialBpsArt186", "fondoParroquiasRuralesArt186"] }
  , { unidadId := "art-187", categoria := .definicion, resumen := "Enumeración de fuentes de ingresos propios de gobiernos parroquiales rurales.", funcionesAsociadas := ["TipoIngresoParroquialArt187"] }
  , { unidadId := "art-190", categoria := .regla_determinista, resumen := "Determinación anual en proforma PGE de transferencias predecibles, directas, oportunas y automáticas.", funcionesAsociadas := ["determinacionProformaTransferenciaGADArt190"] }
  , { unidadId := "art-193", categoria := .regla_determinista, resumen := "Modelo de equidad territorial en dos tramos con año base 2010 y regla para parroquias posteriores.", funcionesAsociadas := ["anioBaseEquidadTerritorialArt193", "tasaPermanentesEquidadBpsArt193", "tasaNoPermanentesEquidadBpsArt193", "excedenteTramoBEquidadArt193", "asignacionParroquiaNuevaPost2010Art193"] }
  , { unidadId := "art-194", categoria := .estandar_abierto { unidadId := "art-194", conceptoIndeterminado := "Fórmula matemática de asignación presupuestaria ausente en texto plano oficial", motivoAbstencion := "El texto oficial vigente del corpus remite a 'la siguiente fórmula:' cuya expresión tipográfica/gráfica fue omitida en la extracción textual.", autoridadInterprete := "Consejo Nacional de Competencias y Ministerio de Economía y Finanzas" }, resumen := "Remisión a fórmula matemática de asignación presupuestaria omitida tipográficamente en el texto plano.", funcionesAsociadas := [] }
  , { unidadId := "art-195", categoria := .regla_mixta, resumen := "Criterios poblacionales y de densidad (con ponderación rural afirmativa y fórmula gráfica omitida).", funcionesAsociadas := ["densidadPoblacionalArt195", "ponderacionRuralAfirmativaAplicaArt195"] }
  , { unidadId := "art-196", categoria := .regla_determinista, resumen := "Incremento compensatorio por IPC a las asignaciones de la provincia de Galápagos.", funcionesAsociadas := ["incrementoIPCGalapagosArt196"] }
  , { unidadId := "art-198-1", categoria := .regla_determinista, resumen := "Regla de al menos 70 % de egresos no financieros a inversión/mantenimiento y exclusión de grupos 56, 87 y 96–99.", funcionesAsociadas := ["GrupoEgresoClasificadorArt198_1", "pisoInversionEgresosNoFinancierosBpsArt198_1", "esEgresoNoFinancieroArt198_1", "cumpleRegla70InversionArt198_1"] }
  , { unidadId := "art-198-2", categoria := .regla_derrotable, resumen := "Rubros computables del Clasificador Presupuestario y programas de seguridad para la regla del 70 %.", funcionesAsociadas := ["RubroGastoInversionArt198_2", "rubroComputableInversionArt198_2"] }
  , { unidadId := "art-198-3", categoria := .regla_determinista, resumen := "Anexo de Cumplimiento obligatorio y condición legislativa para aprobar proforma y reformas.", funcionesAsociadas := ["aprobacionPresupuestoConAnexoCumplimientoArt198_3"] }
  , { unidadId := "art-198-4", categoria := .regla_determinista, resumen := "Publicación trimestral de indicador de gasto en portal institucional hasta el día 15 del mes siguiente.", funcionesAsociadas := ["diaLimitePublicacionTrimestralArt198_4", "publicacionTrimestralEnPlazoArt198_4"] }
  , { unidadId := "art-198-5", categoria := .regla_determinista, resumen := "Informe trimestral de seguimiento del ente rector financiero dentro de 60 días.", funcionesAsociadas := ["plazoInformeSeguimientoMEFDiasArt198_5", "informeSeguimientoMEFEnPlazoArt198_5"] }
  , { unidadId := "art-198-6", categoria := .regla_determinista, resumen := "Aplicación de porcentajes Art. 271 CRE e informe a Contraloría ante incumplimiento de la regla del 70 %.", funcionesAsociadas := ["consecuenciaIncumplimientoRegla70Art198_6"] }
  , { unidadId := "art-199", categoria := .regla_determinista, resumen := "Estimación parroquial de población/NBI y promedio de los últimos 3 años para esfuerzo fiscal y metas.", funcionesAsociadas := ["aniosPromedioIndicadoresArt199", "ventanaPromedioEsfuerzoFiscalArt199"] }
  , { unidadId := "art-200", categoria := .regla_determinista, resumen := "Transferencias mensuales desde CUTN vinculadas al crecimiento de ingresos del PGE.", funcionesAsociadas := ["transferenciaMensualValidaArt200"] }
  , { unidadId := "art-201", categoria := .regla_determinista, resumen := "Garantía de piso histórico mínimo equivalente al presupuesto del año fiscal 2008.", funcionesAsociadas := ["anioPisoHistoricoTransferenciasArt201", "cumplePisoHistorico2008Art201"] }
  , { unidadId := "art-202", categoria := .no_operativa, resumen := "Mandato programático de estudios futuros del CNC sobre costeo de canasta estándar de servicios.", funcionesAsociadas := [] }
  , { unidadId := "art-204", categoria := .regla_determinista, resumen := "Financiamiento mínimo de nuevas competencias con promedio de los últimos 4 años de gasto histórico.", funcionesAsociadas := ["aniosPromedioFinanciamientoNuevaCompetenciaArt204", "cumplePisoPromedio4AniosArt204"] }
  , { unidadId := "art-205", categoria := .regla_determinista, resumen := "Uso exclusivo de transferencias para nuevas competencias sin duplicación ni pasivos adicionales.", funcionesAsociadas := ["usoTransferenciaNuevaCompetenciaLicitoArt205"] }
  , { unidadId := "art-206", categoria := .definicion, resumen := "Criterios metodológicos de la comisión de costeo para nuevas competencias.", funcionesAsociadas := ["CriterioCosteoArt206"] }
  , { unidadId := "art-207", categoria := .no_operativa, resumen := "Objetivo compensatorio general de transferencias por recursos naturales no renovables.", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cootad_b2_aislamiento_voluntario_veda_extractiva_art101 :
    actividadExtractivaPermitidaEnAislamientoArt101 true = false := by
  rfl

theorem thm_cootad_b2_sectores_privativos_no_descentralizables_art110 :
    ∀ (s : SectorPrivativoArt110), esDescentralizableSectorPrivativoArt110 s = false := by
  intro s
  rfl

theorem thm_cootad_b2_intervencion_no_sustituye_autoridades_art159 :
    ∀ (activa : Bool), intervencionImplicaSustitucionArt159 activa = false := by
  intro activa
  rfl

theorem thm_cootad_b2_riego_prohibe_prestador_privado_art133 :
    prestadorServicioRiegoValidoArt133 .entidadPrivada = false := by
  rfl

theorem thm_cootad_b2_cuencas_prohibe_privatizacion_agua_art132 :
    ∀ (coord : Bool), modeloGestionCuencaPermitidoArt132 true coord = false := by
  intro coord
  rfl

theorem thm_cootad_b2_adicional_alcabalas_monotono_art180 :
    ∀ (b1 b2 : CentavosUSD),
      b1.valor ≤ b2.valor →
      (adicionalAlcabalasProvincialCentavosArt180 b1).valor ≤
      (adicionalAlcabalasProvincialCentavosArt180 b2).valor := by
  intro b1 b2 h
  unfold adicionalAlcabalasProvincialCentavosArt180
  exact Nat.div_le_div_right h

theorem thm_cootad_b2_fondo_parroquial_partes_iguales_art186 :
    ∀ (total : CentavosUSD),
      (fondoParroquiasRuralesArt186 total).1 = (fondoParroquiasRuralesArt186 total).2 := by
  intro total
  rfl

theorem thm_cootad_b2_regla_70_inversion_monotona_art198_1 :
    ∀ (inv1 inv2 tot : CentavosUSD),
      inv1.valor ≤ inv2.valor →
      cumpleRegla70InversionArt198_1 inv1 tot = true →
      cumpleRegla70InversionArt198_1 inv2 tot = true := by
  intro inv1 inv2 tot hle hok
  unfold cumpleRegla70InversionArt198_1 at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  refine ⟨hok.1, ?_⟩
  have hmul : inv1.valor * 10000 ≤ inv2.valor * 10000 := Nat.mul_le_mul_right 10000 hle
  exact Nat.le_trans hok.2 hmul

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    vicealcaldeMantieneCalidadConcejalArt91 true true = true ∧
    vicealcaldeMantieneCalidadConcejalArt91 false true = false ∧
    subrogaVicealcaldeDMAArt92 .temporal ⟨2⟩ = false ∧
    subrogaVicealcaldeDMAArt92 .temporal ⟨3⟩ = false ∧
    subrogaVicealcaldeDMAArt92 .temporal ⟨4⟩ = true ∧
    subrogaVicealcaldeDMAArt92 .definitiva ⟨0⟩ = true ∧
    resolucionConcejoValidaIncompatibilidadArt92 false = true ∧
    resolucionConcejoValidaIncompatibilidadArt92 true = false ∧
    ausenciaConvertidaEnDefinitivaArt92_1 ⟨89⟩ false false = false ∧
    ausenciaConvertidaEnDefinitivaArt92_1 ⟨90⟩ false false = false ∧
    ausenciaConvertidaEnDefinitivaArt92_1 ⟨91⟩ false false = true ∧
    ausenciaConvertidaEnDefinitivaArt92_1 ⟨120⟩ true true = false ∧
    estatutoCTCPNHabilitadoParaConsultaArt93 true = true ∧
    estatutoCTCPNHabilitadoParaConsultaArt93 false = false ∧
    consultaCTCPNAprobadaArt94 1 3 = false ∧
    consultaCTCPNAprobadaArt94 2 3 = true ∧
    consultaCTCPNAprobadaArt94 3 3 = true ∧
    iniciativaCTCPNValidaArt95 false 999 10000 0 10 0 10 = false ∧
    iniciativaCTCPNValidaArt95 false 1000 10000 0 10 0 10 = true ∧
    iniciativaCTCPNValidaArt95 false 1001 10000 0 10 0 10 = true ∧
    iniciativaCTCPNValidaArt95 true 0 10000 0 10 2 4 = false ∧
    iniciativaCTCPNValidaArt95 true 0 10000 0 10 3 4 = true ∧
    iniciativaCTCPNValidaArt95 true 0 10000 0 10 4 4 = true ∧
    convocatoriaCNEEnPlazoArt95 ⟨44⟩ = true ∧
    convocatoriaCNEEnPlazoArt95 ⟨45⟩ = true ∧
    convocatoriaCNEEnPlazoArt95 ⟨46⟩ = false ∧
    puedeRetomarIniciativaTrasNegativaArt95 ⟨1⟩ = false ∧
    puedeRetomarIniciativaTrasNegativaArt95 ⟨2⟩ = true ∧
    puedeRetomarIniciativaTrasNegativaArt95 ⟨3⟩ = true ∧
    fusionAprobadaYRemitidaEnPlazoArt96 3 4 true ⟨29⟩ = true ∧
    fusionAprobadaYRemitidaEnPlazoArt96 3 4 true ⟨30⟩ = true ∧
    fusionAprobadaYRemitidaEnPlazoArt96 3 4 true ⟨31⟩ = false ∧
    fusionVigentePorMinisterioLeyArt96 ⟨179⟩ false = false ∧
    fusionVigentePorMinisterioLeyArt96 ⟨180⟩ false = false ∧
    fusionVigentePorMinisterioLeyArt96 ⟨181⟩ false = true := by
  decide

example :
    delegacionCompetenciasPueblosArt97 true true = true ∧
    delegacionCompetenciasPueblosArt97 true false = false ∧
    nivelGadCTCPNArt98 .cantonal = .cantonal ∧
    nivelAnteriorExtinguidoArt99 true = true ∧
    nivelAnteriorExtinguidoArt99 false = false ∧
    administracionComunitariaEnAreaProtegidaArt100 true = true ∧
    administracionComunitariaEnAreaProtegidaArt100 false = false ∧
    actividadExtractivaPermitidaEnAislamientoArt101 true = false ∧
    actividadExtractivaPermitidaEnAislamientoArt101 false = true ∧
    financiamientoProcesoCTCPNValidoArt102 true = true ∧
    financiamientoProcesoCTCPNValidoArt102 false = false ∧
    actoSobreTierraComunitariaValidoArt103 false false = true ∧
    actoSobreTierraComunitariaValidoArt103 true false = false ∧
    regimenEspecialGalapagosValidoArt104 true = true ∧
    regimenEspecialGalapagosValidoArt104 false = false ∧
    transferenciaDescentralizacionCompletaArt105 true true true true = true ∧
    transferenciaDescentralizacionCompletaArt105 true false true true = false ∧
    recursosTransferidosSuficientesArt107 ⟨99⟩ ⟨100⟩ = false ∧
    recursosTransferidosSuficientesArt107 ⟨100⟩ ⟨100⟩ = true ∧
    recursosTransferidosSuficientesArt107 ⟨101⟩ ⟨100⟩ = true ∧
    sectorEsDescentralizableArt109 .privativo = false ∧
    sectorEsDescentralizableArt109 .comun = true ∧
    esDescentralizableSectorPrivativoArt110 .defensaNacional = false ∧
    competenciaSectorEstrategicoPermitidaGADArt111 false true = true ∧
    competenciaSectorEstrategicoPermitidaGADArt111 true true = false ∧
    sectorComunDescentralizableArt112 true = true ∧
    sectorComunDescentralizableArt112 false = false ∧
    gestionConcurrenteObligatoriaArt115 true true = true ∧
    gestionConcurrenteObligatoriaArt115 true false = false ∧
    sedeCNCValidaArt117 3 5 = true ∧
    sedeCNCValidaArt117 2 5 = false ∧
    quorumSesionCNCArt118 2 = false ∧
    quorumSesionCNCArt118 3 = true ∧
    quorumSesionCNCArt118 4 = true ∧
    totalMiembrosCNCArt118 = 5 ∧
    funcionCNCReconocidaArt119 .disponerIntervencionTemporal = true ∧
    resolucionCNCValidaArt121 true true 2 3 false = false ∧
    resolucionCNCValidaArt121 true true 3 2 false = true ∧
    resolucionCNCValidaArt121 true true 2 2 true = true ∧
    nombramientoSecretarioEjecutivoCNCArt122 true true = true ∧
    nombramientoSecretarioEjecutivoCNCArt122 false true = false := by
  decide

example :
    comisionCosteoParitariaValidaArt123 2 3 4 2 false = false ∧
    comisionCosteoParitariaValidaArt123 3 3 4 2 false = true ∧
    comisionCosteoParitariaValidaArt123 4 3 4 2 false = false ∧
    comisionCosteoParitariaValidaArt123 3 2 4 2 false = false ∧
    comisionCosteoParitariaValidaArt123 3 4 4 2 false = false ∧
    comisionCosteoParitariaValidaArt123 3 3 3 3 true = true ∧
    ejercicioCompetenciaRespetaAutonomiaArt124 true true true = true ∧
    ejercicioCompetenciaRespetaAutonomiaArt124 true false true = false ∧
    asuncionProgresivaCompetenciaArt125 true true = true ∧
    asuncionProgresivaCompetenciaArt125 true false = false ∧
    gestionConcurrenteAutorizadaArt126 false true = true ∧
    gestionConcurrenteAutorizadaArt126 true true = false ∧
    ejercicioTerritorialCompetenciaValidoArt127 true true = true ∧
    ejercicioTerritorialCompetenciaValidoArt127 true false = false ∧
    convenioVentanillaUnicaValidoArt128 true true = true ∧
    convenioVentanillaUnicaValidoArt128 true false = false ∧
    titularCompetenciaVialidadArt129 .troncalesNacionales = .gobiernoCentral ∧
    titularCompetenciaVialidadArt129 .vialidadUrbanaCantonal = .gadMunicipal ∧
    controlTransitoValidoArt130 false true false true = true ∧
    controlTransitoValidoArt130 false false false true = false ∧
    modeloGestionCuencaPermitidoArt132 false true = true ∧
    modeloGestionCuencaPermitidoArt132 true true = false ∧
    prestadorServicioRiegoValidoArt133 .personaJuridicaEstatal = true ∧
    prestadorServicioRiegoValidoArt133 .organizacionComunitaria = true ∧
    prestadorServicioRiegoValidoArt133 .entidadPrivada = false ∧
    infraestructuraMercadosCantonalesCompetenteArt134 true true = true ∧
    infraestructuraMercadosCantonalesCompetenteArt134 false true = false ∧
    municipioPuedeControlarObraPropiaArt136 true = false ∧
    municipioPuedeControlarObraPropiaArt136 false = true ∧
    cambioUsoSueloAreaProtegidaValidoArt136 true true = true ∧
    cambioUsoSueloAreaProtegidaValidoArt136 true false = false ∧
    interrupcionServicioBasicoSancionableArt137 true false = true ∧
    interrupcionServicioBasicoSancionableArt137 true true = false ∧
    construccionInfraestructuraSaludEducacionGADArt138 true true = true ∧
    construccionInfraestructuraSaludEducacionGADArt138 false true = false := by
  decide

example :
    catastroActualizadoEnPlazoArt139 ⟨1⟩ false = true ∧
    catastroActualizadoEnPlazoArt139 ⟨2⟩ false = true ∧
    catastroActualizadoEnPlazoArt139 ⟨3⟩ false = false ∧
    catastroActualizadoEnPlazoArt139 ⟨5⟩ true = true ∧
    ordenanzaRiesgoSismicoObligatoriaArt140 true true = true ∧
    ordenanzaRiesgoSismicoObligatoriaArt140 false true = false ∧
    bomberoAdscritoAutonomoArt140_1 true true = true ∧
    bomberoAdscritoAutonomoArt140_1 true false = false ∧
    accesoMaterialesPetreosObraPublicaArt141 true ⟨0⟩ = true ∧
    accesoMaterialesPetreosObraPublicaArt141 true ⟨1⟩ = false ∧
    tarifaRegistroPropiedadFijadaPorMunicipioArt142 true = true ∧
    tarifaRegistroPropiedadFijadaPorMunicipioArt142 false = false ∧
    resolucionPersonalidadJuridicaOrgArt143 true false = true ∧
    resolucionPersonalidadJuridicaOrgArt143 false false = false ∧
    expropiacionPatrimonioCulturalValidaArt144 true true = true ∧
    expropiacionPatrimonioCulturalValidaArt144 true false = false ∧
    infraestructuraParroquialCoordinadaArt145 true true = true ∧
    infraestructuraParroquialCoordinadaArt145 true false = false ∧
    deberRespuestaInformeNegativoParroquialArt146 true true = true ∧
    deberRespuestaInformeNegativoParroquialArt146 true false = false ∧
    competenciaEsAdicionalArt149 true false = true ∧
    competenciaEsAdicionalArt149 true true = false ∧
    competenciaEsResidualArt150 false false false true = true ∧
    competenciaEsResidualArt150 false true false true = false ∧
    rolCNCFortalecimientoArt152 true true = true ∧
    rolCNCFortalecimientoArt152 false true = false ∧
    financiamientoFortalecimientoObligatorioArt153 true true = true ∧
    financiamientoFortalecimientoObligatorioArt153 true false = false ∧
    entregaRecursosEnPlazoArt154 ⟨2⟩ true = true ∧
    entregaRecursosEnPlazoArt154 ⟨3⟩ true = true ∧
    entregaRecursosEnPlazoArt154 ⟨4⟩ true = false ∧
    procedeDestitucionPorIncumplimientoPlazosArt155 true true = true ∧
    procedeDestitucionPorIncumplimientoPlazosArt155 true false = false ∧
    informeAnualCNCEnPlazoArt156 ⟨0⟩ = true ∧
    informeAnualCNCEnPlazoArt156 ⟨1⟩ = true ∧
    informeAnualCNCEnPlazoArt156 ⟨2⟩ = false := by
  decide

example :
    intervencionAutorizadaArt157 (some .omisionCompetenciaOServicio) true false false = true ∧
    intervencionAutorizadaArt157 none false true true = true ∧
    intervencionAutorizadaArt157 none false true false = false ∧
    resolucionIntervencionEficazArt158 true true = true ∧
    resolucionIntervencionEficazArt158 false true = false ∧
    intervencionImplicaSustitucionArt159 true = false ∧
    rendicionCuentasPostIntervencionArt160 true true true = true ∧
    rendicionCuentasPostIntervencionArt160 true false true = false ∧
    competenciaRestituidaArt161 false true false = true ∧
    competenciaRestituidaArt161 false true true = false ∧
    procedeSolicitudDestitucionCentralArt162 true false = true ∧
    procedeSolicitudDestitucionCentralArt162 true true = false ∧
    sonRecursosPublicosControlablesArt165 true = true ∧
    sonRecursosPublicosControlablesArt165 false = false ∧
    normaConObligacionFinancieraValidaArt166 true true = true ∧
    normaConObligacionFinancieraValidaArt166 false true = false ∧
    inversionRecursosExteriorPermitidaArt167 true = true ∧
    inversionRecursosExteriorPermitidaArt167 false = false ∧
    sancionIncumplimientoTrimestralCentavosArt168 true ⟨100000⟩ = ⟨25000⟩ ∧
    sancionIncumplimientoTrimestralCentavosArt168 false ⟨100000⟩ = ⟨0⟩ ∧
    incentivoTributarioGADValidoArt169 true true ⟨999⟩ ⟨1000⟩ = false ∧
    incentivoTributarioGADValidoArt169 true true ⟨1000⟩ ⟨1000⟩ = true ∧
    incentivoTributarioGADValidoArt169 true true ⟨1001⟩ ⟨1000⟩ = true ∧
    tarifaServicioBasicoConSubsidioCruzadoArt170 true = true ∧
    tarifaServicioBasicoConSubsidioCruzadoArt170 false = false ∧
    creacionTasaSinDuplicidadArt172 false = true ∧
    creacionTasaSinDuplicidadArt172 true = false ∧
    loteriaRegionalPermitidaArt172 true = true ∧
    loteriaRegionalPermitidaArt172 false = false ∧
    esTransferenciaSinContraprestacionArt174 false = true ∧
    esTransferenciaSinContraprestacionArt174 true = false ∧
    derechoParticipacionNoRenovablesArt175 true = true ∧
    derechoParticipacionNoRenovablesArt175 false = false ∧
    garantiaCreditoEnPlazoArt176 ⟨89⟩ true = true ∧
    garantiaCreditoEnPlazoArt176 ⟨90⟩ true = true ∧
    garantiaCreditoEnPlazoArt176 ⟨91⟩ true = false := by
  decide

example :
    restitucionImpuestoRegionalObligatoriaArt177 true false = true ∧
    restitucionImpuestoRegionalObligatoriaArt177 false false = false ∧
    criterioDomicilioImpuestoRegionalArt178 true false true = true ∧
    criterioDomicilioImpuestoRegionalArt178 false true false = true ∧
    adicionalAlcabalasProvincialCentavosArt180 ⟨100000⟩ = ⟨1⟩ ∧
    normaProvincialTasaCEMValidaArt181 true true = true ∧
    normaProvincialTasaCEMValidaArt181 false true = false ∧
    cemProvincialValidaArt182 ⟨10000⟩ ⟨10000⟩ ⟨9⟩ = true ∧
    cemProvincialValidaArt182 ⟨10000⟩ ⟨10000⟩ ⟨10⟩ = true ∧
    cemProvincialValidaArt182 ⟨10000⟩ ⟨10000⟩ ⟨11⟩ = false ∧
    cemProvincialValidaArt182 ⟨10001⟩ ⟨10000⟩ ⟨10⟩ = false ∧
    exentoCEMPorAporteComunitarioArt183 false true = true ∧
    exentoCEMPorAporteComunitarioArt183 false false = false ∧
    contribucionVialCompartidaConDMArt184 true true true = true ∧
    contribucionVialCompartidaConDMArt184 true false true = false ∧
    fondoParroquiasRuralesArt186 ⟨10000⟩ = (⟨5000⟩, ⟨5000⟩) ∧
    determinacionProformaTransferenciaGADArt190 true true = true ∧
    determinacionProformaTransferenciaGADArt190 true false = false ∧
    excedenteTramoBEquidadArt193 ⟨10000⟩ ⟨10000⟩ ⟨1000⟩ = ⟨2100⟩ ∧
    asignacionParroquiaNuevaPost2010Art193 2009 ⟨500⟩ = ⟨0⟩ ∧
    asignacionParroquiaNuevaPost2010Art193 2010 ⟨500⟩ = ⟨0⟩ ∧
    asignacionParroquiaNuevaPost2010Art193 2011 ⟨500⟩ = ⟨500⟩ ∧
    densidadPoblacionalArt195 1000 20 = 50 ∧
    ponderacionRuralAfirmativaAplicaArt195 true = true ∧
    incrementoIPCGalapagosArt196 ⟨10000⟩ ⟨450⟩ = ⟨450⟩ ∧
    esEgresoNoFinancieroArt198_1 .otrosEgresosNoFinancieros = true ∧
    esEgresoNoFinancieroArt198_1 .grupo56_egresosFinancieros = false ∧
    cumpleRegla70InversionArt198_1 ⟨6999⟩ ⟨10000⟩ = false ∧
    cumpleRegla70InversionArt198_1 ⟨7000⟩ ⟨10000⟩ = true ∧
    cumpleRegla70InversionArt198_1 ⟨7001⟩ ⟨10000⟩ = true ∧
    rubroComputableInversionArt198_2 .grupo75_obrasPublicas = true ∧
    rubroComputableInversionArt198_2 .subgrupo73_02_excluido = false ∧
    aprobacionPresupuestoConAnexoCumplimientoArt198_3 true true true = true ∧
    aprobacionPresupuestoConAnexoCumplimientoArt198_3 true false true = false := by
  decide

example :
    publicacionTrimestralEnPlazoArt198_4 14 true = true ∧
    publicacionTrimestralEnPlazoArt198_4 15 true = true ∧
    publicacionTrimestralEnPlazoArt198_4 16 true = false ∧
    informeSeguimientoMEFEnPlazoArt198_5 ⟨59⟩ true = true ∧
    informeSeguimientoMEFEnPlazoArt198_5 ⟨60⟩ true = true ∧
    informeSeguimientoMEFEnPlazoArt198_5 ⟨61⟩ true = false ∧
    consecuenciaIncumplimientoRegla70Art198_6 false = (true, true) ∧
    consecuenciaIncumplimientoRegla70Art198_6 true = (false, false) ∧
    ventanaPromedioEsfuerzoFiscalArt199 ⟨2⟩ = false ∧
    ventanaPromedioEsfuerzoFiscalArt199 ⟨3⟩ = true ∧
    ventanaPromedioEsfuerzoFiscalArt199 ⟨4⟩ = false ∧
    transferenciaMensualValidaArt200 true true = true ∧
    transferenciaMensualValidaArt200 true false = false ∧
    cumplePisoHistorico2008Art201 2007 ⟨100⟩ ⟨100⟩ = false ∧
    cumplePisoHistorico2008Art201 2008 ⟨100⟩ ⟨100⟩ = true ∧
    cumplePisoHistorico2008Art201 2009 ⟨100⟩ ⟨100⟩ = true ∧
    cumplePisoHistorico2008Art201 2009 ⟨99⟩ ⟨100⟩ = false ∧
    cumplePisoPromedio4AniosArt204 ⟨3⟩ ⟨100⟩ ⟨100⟩ = false ∧
    cumplePisoPromedio4AniosArt204 ⟨4⟩ ⟨100⟩ ⟨100⟩ = true ∧
    cumplePisoPromedio4AniosArt204 ⟨5⟩ ⟨100⟩ ⟨100⟩ = true ∧
    cumplePisoPromedio4AniosArt204 ⟨4⟩ ⟨99⟩ ⟨100⟩ = false ∧
    usoTransferenciaNuevaCompetenciaLicitoArt205 true false false = true ∧
    usoTransferenciaNuevaCompetenciaLicitoArt205 true true false = false := by
  decide

end LeyesEc.Fase7B.NivelA.COOTAD.Bloque02
