import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque09

Formalización granular integral de las 105 unidades del Bloque09 del
**Código de Comercio** (`codigo-de-comercio`, `art-842` a `art-946`):
- Disposiciones comunes del transporte marítimo y fluvial, naves y artefactos navales (Arts. 842–846)
- Propietarios y copropiedad de naves, umbral de `10` toneladas de registro bruto y
  comunidad de coparticipación (Arts. 847–861)
- Sujetos en la navegación y comercio marítimo: armador/naviero, capitán, bitácora y
  agentes navieros/de carga, incluyendo plazo de `30` días para notificaciones (Arts. 862–894)
- Hipoteca naval (incluyendo nave en construcción con inversión mínima de `1/3`, consignación
  en `3` días término), privilegios marítimos (aviso de `30` días y fecha efectiva a `7` días)
  y embargo preventivo de naves (Arts. 895–936)
- Contratos para la explotación comercial de las naves, formalidad escrita desde `50` toneladas
  de registro bruto, subfletamento y supletoriedad (Arts. 937–946).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque09

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-de-comercio"
def codigoPadre : String := "CodigoComercio"
def bloqueId : String := "Bloque09"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-842", "art-843", "art-844", "art-845", "art-846", "art-847", "art-848", "art-849"
  , "art-850", "art-851", "art-852", "art-853", "art-854", "art-855", "art-856", "art-857"
  , "art-858", "art-859", "art-860", "art-861", "art-862", "art-863", "art-864", "art-865"
  , "art-866", "art-867", "art-868", "art-869", "art-870", "art-871", "art-872", "art-873"
  , "art-874", "art-875", "art-876", "art-877", "art-878", "art-879", "art-880", "art-881"
  , "art-882", "art-883", "art-884", "art-885", "art-886", "art-887", "art-888", "art-889"
  , "art-890", "art-891", "art-892", "art-893", "art-894", "art-895", "art-896", "art-897"
  , "art-898", "art-899", "art-900", "art-901", "art-902", "art-903", "art-904", "art-905"
  , "art-906", "art-907", "art-908", "art-909", "art-910", "art-911", "art-912", "art-913"
  , "art-914", "art-915", "art-916", "art-917", "art-918", "art-919", "art-920", "art-921"
  , "art-922", "art-923", "art-924", "art-925", "art-926", "art-927", "art-928", "art-929"
  , "art-930", "art-931", "art-932", "art-933", "art-934", "art-935", "art-936", "art-937"
  , "art-938", "art-939", "art-940", "art-941", "art-942", "art-943", "art-944", "art-945"
  , "art-946"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Art. 844 CCom: distinción legal entre nave, artefacto naval y obra portuaria excluida. -/
inductive CategoriaBienMaritimoArt844 where
  | navePropulsionYGobiernoPropios
  | artefactoNavalApoyoSinNavegar
  | obraPortuariaExcluida
  deriving DecidableEq, Repr, BEq

/-- Art. 848 CCom: modos especiales de adquirir el dominio de una nave. -/
inductive ModoAdquisicionNaveArt848 where
  | codigoCivil
  | construccionEncargadaOPropia
  | acreedorDerechoInternacional
  | decomisoEstatalConDeclaracionJudicial
  | decomisoSinDeclaracionJudicial
  deriving DecidableEq, Repr, BEq

/-- Art. 851 CCom: titularidad por defecto de fletes en venta de nave. -/
inductive TitularFletesVentaNaveArt851 where
  | comprador
  | vendedor
  | segunPactoPartes
  deriving DecidableEq, Repr, BEq

/-- Art. 862 CCom: roles de los sujetos navieros y de operación comercial. -/
inductive RolSujetoNavieroArt862 where
  | propietarioArmadorPresunto
  | armadorONavieroNoPropietario
  | operadorContractual
  deriving DecidableEq, Repr, BEq

/-- Art. 865 CCom: causales taxativas de exoneración del armador frente a hechos a bordo. -/
inductive CausalEximenteArmadorArt865 where
  | hechoAjenoANaveOExpedicion
  | reclamanteComploiceOCoparticipe
  | capitanComoDelegadoAutoridadPublica
  | eximenteLegalAndinaOInternacional
  | hechoPropioDeLaExpedicionSinEximente
  deriving DecidableEq, Repr, BEq

/-- Art. 872 CCom: sujetos e intereses representados por el capitán. -/
inductive RepresentadoPorCapitanArt872 where
  | propietarioOArmador
  | naveEnAccionesReales
  | interesesCargaEnAveriasOSalvamento
  deriving DecidableEq, Repr, BEq

/-- Art. 879 CCom: catálogo de obligaciones legales del capitán. -/
inductive ObligacionCapitanArt879 where
  | verificarNavegabilidad
  | cumplirNormasAplicables
  | supervisarEstabilidadYEstiba
  | emitirConocimientosEmbarque
  | usarPracticoCuandoCorresponda
  | anotarAveriasEnConocimiento
  | avisarEmbargoYProtegerCarga
  | celebrarContratosConAutorizacion
  | representarJudicialmenteArmador
  | prestarAsistenciaYAuxilio
  | emitirNotaDeProtesta
  deriving DecidableEq, Repr, BEq

/-- Art. 883 CCom: clasificación de los agentes navieros. -/
inductive TipoAgenteNavieroArt883 where
  | agenteDeLaNave
  | agenteDeLaCarga
  deriving DecidableEq, Repr, BEq

/-- Art. 890 CCom: servicios portuarios que presta el agente naviero en representación. -/
inductive ServicioPuertoAgenteArt890 where
  | recibirYAsistirArribo
  | alistamientoYProvision
  | despachoDeLaNave
  | cumplimientoAutoridadesEstatales
  | asistenciaAlCapitan
  | contratacionPersonalPuerto
  | recepcionMercanciasDesembarque
  | vigilanciaCargaDescargaEstiba
  | recepcionConocimientosYEntrega
  | firmaConocimientosYDocumentos
  deriving DecidableEq, Repr, BEq

/-- Art. 895 CCom: glosario de términos legales de garantías y embargo marítimo. -/
inductive TerminoMaritimoArt895 where
  | acreedor
  | autoridadCompetente
  | creditoMaritimo
  | embargoPreventivo
  | fletamentoCascoDesnudo
  | organismoNacionalCompetente
  | paisDelPabellon
  | persona
  | propietario
  | tribunal
  deriving DecidableEq, Repr, BEq

/-- Art. 899 CCom: requisitos de contenido del instrumento de hipoteca naval. -/
structure InstrumentoHipotecaNavalArt899 where
  identificacionAcreedorYDeudor : Bool
  datosMatriculaNave : Bool
  arqueoBrutoYEslora : Bool
  pactosExtensionGarantia : Bool
  fechaYNaturalezaCredito : Bool
  montoOMaximoEIntereses : Bool
  deriving DecidableEq, Repr, BEq

/-- Art. 900 CCom: clasificación de bienes vinculados a una nave hipotecada. -/
inductive ElementoVinculadoNaveArt900 where
  | parteIntegranteCascoOMaquinaria
  | pertenenciaServicioPermanente
  | cargaDeTerceros
  deriving DecidableEq, Repr, BEq

/-- Art. 906 CCom: causales habilitantes de ejecución de la hipoteca naval. -/
inductive CausalEjecucionHipotecaArt906 where
  | vencimientoPlazoCapital
  | vencimientoPlazoIntereses
  | insolvenciaDeclaradaDeudor
  | deterioroInutilizaNavegar
  | cumplimientoCondicionResolutoria
  | perdidaUnaDeVariasNavesSinPactoContrario
  | perdidaUnaDeVariasNavesConPactoContrario
  deriving DecidableEq, Repr, BEq

/-- Art. 907 CCom: resultado de imputar frutos de explotación comercial hipotecaria. -/
structure ImputacionFrutosHipotecaArt907 where
  pagoIntereses : CentavosUSD
  pagoGastos : CentavosUSD
  pagoCapital : CentavosUSD
  remanente : CentavosUSD
  deriving DecidableEq, Repr, BEq

/-- Art. 937 CCom: clasificación de contratos para la explotación comercial de las naves. -/
inductive TipoContratoExplotacionNaveArt937 where
  | fletamento
  | transporteMaritimo
  | pasaje
  | remolqueMaritimoFluvialLacustre
  deriving DecidableEq, Repr, BEq

/-- Art. 941 CCom: medios escritos admisibles para justificar el contrato de fletamento. -/
inductive MedioEscritoFletamentoArt941 where
  | instrumentoFisicoFirmado
  | correoElectronico
  | fax
  | mensajeElectronicoIdoneo
  | acuerdoVerbalSinRespaldo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 844 CCom: califica si el bien corresponde a nave o artefacto naval (excluye obras portuarias)
    y verifica inclusión de casco, maquinaria y pertenencias. -/
def esNaveOArtefactoNavalArt844 (cat : CategoriaBienMaritimoArt844) : Bool :=
  match cat with
  | .navePropulsionYGobiernoPropios => true
  | .artefactoNavalApoyoSinNavegar => true
  | .obraPortuariaExcluida => false

/-- Art. 845 CCom: derecho de persecución de acreedores privilegiados sobre la nave aun en poder de tercero. -/
def navePerseguibleEnManosDeTerceroArt845 (esCreditoPrivilegiadoSobreNave : Bool) : Bool :=
  esCreditoPrivilegiadoSobreNave

/-- Art. 846 CCom: conservación de la identidad de la nave pese a cambios de materiales o de nombre. -/
def naveConservaIdentidadArt846 (_cambiaMateriales _cambiaNombre : Bool) : Bool :=
  true

/-- Art. 847 CCom: capacidad legal requerida al propietario, copropietario o partícipe de nave o artefacto naval. -/
def puedeSerPropietarioNaveArt847 (tieneCapacidadAdquirir esNaveMercante tieneCapacidadComercio : Bool) : Bool :=
  tieneCapacidadAdquirir && (!esNaveMercante || tieneCapacidadComercio)

/-- Art. 848 CCom: validez de adquisición del dominio de la nave según modo especial o Código Civil. -/
def adquisicionNaveValidaArt848 (modo : ModoAdquisicionNaveArt848) : Bool :=
  match modo with
  | .decomisoSinDeclaracionJudicial => false
  | _ => true

/-- Art. 849 CCom: formalidad de enajenación y gravámenes sobre naves; umbral estricto de `10`
    toneladas de registro bruto (`< 10` escrito con firma reconocida ante notario; `≥ 10` escritura pública). -/
def umbralTonelajeRegistroBrutoArt849 : Nat := 10

def enajenacionOGravamenNaveValidaArt849
    (tonelajeRegistroBruto : Nat)
    (tieneEscrituraPublica tieneEscritoFirmaReconocidaNotario inscritaEnCapitaniaPuerto : Bool) : Bool :=
  if tonelajeRegistroBruto < umbralTonelajeRegistroBrutoArt849 then
    tieneEscritoFirmaReconocidaNotario
  else
    tieneEscrituraPublica && inscritaEnCapitaniaPuerto

/-- Art. 850 CCom: eficacia en Ecuador de transferencias y derechos reales otorgados en el extranjero. -/
def actoExtranjeroProduceEfectoEcuadorArt850
    (validoLeyOtorgamiento escritoConFirmaNotario legalizadoConsulOApostilla inscritoCapitania : Bool) : Bool :=
  validoLeyOtorgamiento && escritoConFirmaNotario && legalizadoConsulOApostilla && inscritoCapitania

/-- Art. 851 CCom: atribución de fletes devengados en venta de nave según se halle en viaje o en destino. -/
def titularFletesEnVentaNaveArt851 (hayPactoContrario naveEnViaje : Bool) : TitularFletesVentaNaveArt851 :=
  if hayPactoContrario then .segunPactoPartes
  else if naveEnViaje then .comprador
  else .vendedor

/-- Art. 852 CCom: solemnidad aplicable a la venta judicial voluntaria o forzosa según tonelaje (`≥ 10` inmuebles). -/
def ventaJudicialNaveSigueReglasInmuebleArt852 (tonelajeRegistroBruto : Nat) : Bool :=
  decide (tonelajeRegistroBruto ≥ umbralTonelajeRegistroBrutoArt849)

/-- Art. 855 CCom: la copropiedad de naves forma comunidad regida por derecho común y no sociedad. -/
def copropiedadNaveEsComunidadArt855 (esCopropiedadSinSociedad : Bool) : Bool :=
  esCopropiedadSinSociedad

/-- Art. 856 CCom: comunidad de coparticipación; sin inscripción en Capitanía responden solidariamente
    los copartícipes frente a terceros. -/
def responsabilidadSolidariaCoparticipesArt856 (asumenArmadorSinSociedad pactoInscritoCapitania : Bool) : Bool :=
  asumenArmadorSinSociedad && !pactoInscritoCapitania

/-- Art. 857 CCom: designación de representante de copropietarios (unanimidad si es tercero externo)
    y revocación por simple mayoría según participaciones. -/
def designacionYRevocacionRepresentanteArt857
    (esRevocacion esCopropietario unanimidadParticipes simpleMayoriaParticipaciones : Bool) : Bool :=
  if esRevocacion then simpleMayoriaParticipaciones
  else if esCopropietario then simpleMayoriaParticipaciones
  else unanimidadParticipes

/-- Art. 858 CCom: oponibilidad frente a terceros de la representación inscrita en Capitanía de Puerto. -/
def representacionComunidadOponibleTercerosArt858 (facultadesEnDocumento inscritoEnCapitania : Bool) : Bool :=
  facultadesEnDocumento && inscritoEnCapitania

/-- Art. 859 CCom: responsabilidad solidaria y civil de copropietarios por instrucciones expresas al capitán. -/
def responsabilidadSolidariaCopropietariosCapitanArt859
    (instruidoExpresamenteOConcieneNaveExpedicion : Bool) : Bool :=
  instruidoExpresamenteOConcieneNaveExpedicion

/-- Art. 860 CCom: cálculo proporcional de gastos de armamento, equipamiento y aprovisionamiento por participación. -/
def cuotaGastosCopropietarioArt860 (gastoTotal : CentavosUSD) (participacion : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase gastoTotal.valor participacion⟩

/-- Art. 861 CCom: distribución proporcional de utilidades y pérdidas al fin de cada viaje salvo contrato social. -/
def distribucionProporcionalViajeAplicaArt861 (finDeViaje hayContratoSociedad : Bool) : Bool :=
  finDeViaje && !hayContratoSociedad

/-- Art. 862 CCom: presunción legal de calidad de armador/naviero en propietario o copropietarios salvo prueba en contrario. -/
def esArmadorPresuntoArt862 (rol : RolSujetoNavieroArt862) (pruebaEnContrario : Bool) : Bool :=
  match rol with
  | .propietarioArmadorPresunto => !pruebaEnContrario
  | .armadorONavieroNoPropietario => true
  | .operadorContractual => false

/-- Art. 863 CCom: exclusión del Libro VII para actos personales del armador o hechos de dependientes en tierra
    ajenos al comercio marítimo. -/
def sujetoALibroComercioMaritimoArt863 (esHechoPersonalAjenoOMarTierraNoMaritimo : Bool) : Bool :=
  !esHechoPersonalAjenoOMarTierraNoMaritimo

/-- Art. 864 CCom: responsabilidad civil del armador por actos del capitán concernientes a nave/expedición y daños de dotación. -/
def armadorRespondeCivilmenteArt864 (concierneANaveOExpedicionOHechoDotacion : Bool) : Bool :=
  concierneANaveOExpedicionOHechoDotacion

/-- Art. 865 CCom: exoneración de responsabilidad del armador en los cuatro supuestos taxativos. -/
def armadorExoneradoArt865 (causal : CausalEximenteArmadorArt865) : Bool :=
  match causal with
  | .hechoPropioDeLaExpedicionSinEximente => false
  | _ => true

/-- Art. 866 CCom: derecho del armador a limitar su responsabilidad salvo prohibición legal expresa. -/
def armadorPuedeLimitarResponsabilidadArt866 (existeProhibicionLegalExpresa : Bool) : Bool :=
  !existeProhibicionLegalExpresa

/-- Art. 867 CCom: invocación de limitación no implica reconocimiento, y exclusión absoluta de obligaciones laborales. -/
def limitacionAplicaAObligacionArt867 (esObligacionLaboral : Bool) : Bool :=
  !esObligacionLaboral

/-- Art. 868 CCom: compensación previa de créditos recíprocos resultantes del mismo hecho; la limitación
    se aplica únicamente al saldo diferencial. -/
def saldoNetoCompensadoArmadorArt868 (creditoAcreedor creditoArmadorMismoHecho : CentavosUSD) : CentavosUSD :=
  ⟨creditoAcreedor.valor - creditoArmadorMismoHecho.valor⟩

/-- Art. 870 CCom: verificación de atribuciones técnicas, profesionales y comerciales del capitán como máxima autoridad. -/
def atribucionesCapitanArt870 (ejerceMandoTecnicoProfesionalYComercial : Bool) : Bool :=
  ejerceMandoTecnicoProfesionalYComercial

/-- Art. 871 CCom: designación del capitán por el armador salvo acuerdo o norma legal distinta. -/
def designacionCapitanValidaArt871 (designadoPorArmador hayAcuerdoOLeyContraria : Bool) : Bool :=
  designadoPorArmador || hayAcuerdoOLeyContraria

/-- Art. 872 CCom: ámbitos de representación legal del capitán. -/
def capitanRepresentaArt872 (sujeto : RepresentadoPorCapitanArt872) (esAccionRealORiesgoCarga : Bool) : Bool :=
  match sujeto with
  | .propietarioOArmador => true
  | .naveEnAccionesReales => esAccionRealORiesgoCarga
  | .interesesCargaEnAveriasOSalvamento => esAccionRealORiesgoCarga

/-- Art. 873 CCom: potestad del capitán para mantener orden y disciplina a bordo. -/
def capitanEjerceDisciplinaABordoArt873 (adoptaMedidasOrdenABordo : Bool) : Bool :=
  adoptaMedidasOrdenABordo

/-- Art. 874 CCom: responsabilidad directa del capitán en navegación y maniobras aun con práctico/piloto a bordo. -/
def capitanMantieneMandoConPracticoArt874 (_empleaPracticoOPiloto subordinadoAPractico : Bool) : Bool :=
  !subordinadoAPractico

/-- Art. 875 CCom: deber preferente de vigilancia personal del capitán en arribada, zarpe, ríos, canales o zonas peligrosas. -/
def vigilanciaPersonalObligatoriaCapitanArt875
    (enArribadaOZarpeOZonaPeligrosa vigilaEnPersona : Bool) : Bool :=
  !enArribadaOZarpeOZonaPeligrosa || vigilaEnPersona

/-- Art. 876 CCom: extensión de deberes a quien asume el mando sin eximir al capitán titular. -/
def responsabilidadMandoSustitutoArt876 (asumeMandoEfectivo : Bool) : Bool :=
  asumeMandoEfectivo

/-- Art. 877 CCom: deber de llevar y custodiar a bordo bitácora, libros, documentos e instrumentos de registro. -/
def custodiaDocumentalBitacoraCompletaArt877 (tieneBitacoraYLibros mantieneCustodiaInstrumentos : Bool) : Bool :=
  tieneBitacoraYLibros && mantieneCustodiaInstrumentos

/-- Art. 878 CCom: valor probatorio de instrumento público del diario de navegación o bitácora. -/
def bitacoraEsInstrumentoPublicoArt878
    (firmaOficialGuardia autenticadaPorCapitan sinBlancosNiEnmiendas medioGarantizaFidelidad : Bool) : Bool :=
  firmaOficialGuardia && autenticadaPorCapitan && sinBlancosNiEnmiendas && medioGarantizaFidelidad

/-- Art. 879 CCom: cumplimiento de obligaciones específicas del capitán (autorización de armador en fletamentos). -/
def cumplimientoObligacionCapitanArt879 (ob : ObligacionCapitanArt879) (cumplida tieneAutorizacionArmador : Bool) : Bool :=
  match ob with
  | .celebrarContratosConAutorizacion => cumplida && tieneAutorizacionArmador
  | _ => cumplida

/-- Art. 880 CCom: custodia, estiba, conservación y entrega de la carga en puerto de destino por el capitán. -/
def custodiaCargaCapitanCumplidaArt880 (manipulacionYEstibaCorrecta conservadaYEntregadaDestino : Bool) : Bool :=
  manipulacionYEstibaCorrecta && conservadaYEntregadaDestino

/-- Art. 882 CCom: sujeción de facultades, atribuciones y obligaciones del capitán a la ley ecuatoriana. -/
def rigeLeyEcuatorianaCapitanArt882 (esCapitanEnAmbitoCodigo : Bool) : Bool :=
  esCapitanEnAmbitoCodigo

/-- Art. 883 CCom: delimitación funcional entre agente de la nave y agente de la carga. -/
def ambitoAgenteNavieroArt883 (tipo : TipoAgenteNavieroArt883) (gestionArriboZarpe gestionEmbarqueCarga : Bool) : Bool :=
  match tipo with
  | .agenteDeLaNave => gestionArriboZarpe
  | .agenteDeLaCarga => gestionEmbarqueCarga

/-- Art. 884 CCom: irresponsabilidad del agente por actos de mandantes, operaciones/accidentes de nave y mermas bajo custodia de la nave. -/
def agenteResponsablePorHechoArt884 (esHechoDeMandanteONaveBajoCustodiaNave : Bool) : Bool :=
  !esHechoDeMandanteONaveBajoCustodiaNave

/-- Art. 885 CCom: régimen aplicable entre agente y mandante (contrato o supletoriamente mandato). -/
def aplicaRegimenMandatoAgenteArt885 (existePactoExpreso : Bool) : Bool :=
  !existePactoExpreso

/-- Art. 886 CCom: habilitación legal obligatoria mediante matrícula de agencia naviera otorgada por autoridad competente. -/
def puedeDesempenarseComoAgenteArt886 (tieneMatriculaAgenciaVigente cumpleRequisitosLey : Bool) : Bool :=
  tieneMatriculaAgenciaVigente && cumpleRequisitosLey

/-- Art. 887 CCom: medios escritos idóneos para acreditar el mandato o nominación del agente. -/
def formaMandatoAgenteValidaArt887 (constaEnMedioEscritoIdoneo : Bool) : Bool :=
  constaEnMedioEscritoIdoneo

/-- Art. 888 CCom: facultades representativas y pluralidad de representación del agente naviero. -/
def facultadAgenteNavieroArt888 (tieneMandatoRepresentacion : Bool) : Bool :=
  tieneMandatoRepresentacion

/-- Art. 889 CCom: representación presunta por el solo hecho de solicitar atención de la nave ante autoridades. -/
def agenteInvestidoRepresentacionArt889 (solicitoAtencionOGestionArriboZarpe : Bool) : Bool :=
  solicitoAtencionOGestionArriboZarpe

/-- Art. 890 CCom: prestación directa o por terceros de servicios portuarios de atención a la nave. -/
def servicioAgenteAutorizadoArt890 (_s : ServicioPuertoAgenteArt890) (tieneConsignacionRepresentada : Bool) : Bool :=
  tieneConsignacionRepresentada

/-- Art. 891 CCom: plazo máximo de `30` días para que el agente remita notificaciones/citaciones al
    demandado extranjero y comunique al juez el esfuerzo realizado para validez procesal. -/
def diasPlazoNotificacionAgenteArt891 : Dias := ⟨30⟩

def citacionViaAgenteEnPlazoArt891
    (demandadoEnExtranjero autoridadCompetente informoEsfuerzoAlJuez : Bool)
    (diasTranscurridos : Dias) : Bool :=
  demandadoEnExtranjero && autoridadCompetente && informoEsfuerzoAlJuez &&
  decide (diasTranscurridos.valor ≤ diasPlazoNotificacionAgenteArt891.valor)

/-- Art. 892 CCom: facultad del capitán, propietario o armador de nombrar agente distinto del designado por el fletador. -/
def puedeDesignarAgentePropioArt892 (agentePrevioDesignadoPorFletador : Bool) : Bool :=
  agentePrevioDesignadoPorFletador

/-- Art. 893 CCom: responsabilidad del agente ante autoridad marítima o portuaria por tasas e impuestos portuarios. -/
def agenteRespondeTasasPortuariasArt893 (obligacionDeTasasOImpuestosPortuarios : Bool) : Bool :=
  obligacionDeTasasOImpuestosPortuarios

/-- Art. 894 CCom: responsabilidad personal del agente que omite el domicilio del armador o declara falsamente con malicia. -/
def agenteRespondePersonalmenteArt894 (indicoDomicilioRealArmador informacionMaliciosaFalsa : Bool) : Bool :=
  !indicoDomicilioRealArmador || informacionMaliciosaFalsa

/-- Art. 895 CCom: distinción legal entre embargo preventivo (medida cautelar por crédito marítimo) y retención ejecutoria. -/
def embargoDistingueEjecucionArt895 (esMedidaCautelarPorCreditoMaritimo esEjecucionSentencia : Bool) : Bool :=
  esMedidaCautelarPorCreditoMaritimo && !esEjecucionSentencia

/-- Art. 896 CCom: requisito registral para que una nave pueda ser objeto de hipoteca naval. -/
def naveHipotecableArt896 (inscritaEnRegistroNaves : Bool) : Bool :=
  inscritaEnRegistroNaves

/-- Art. 897 CCom: validez y oponibilidad de la hipoteca naval (escritura pública + inscripción registral). -/
def hipotecaNavalValidaYOponibleArt897 (escrituraPublica inscritaRegistroNaves : Bool) : Bool :=
  escrituraPublica && inscritaRegistroNaves

/-- Art. 898 CCom: eficacia en Ecuador de hipoteca naval otorgada en el extranjero. -/
def hipotecaExtranjeraEficazArt898
    (formaValidaLugar escritoFechaCierta legalizadaConsulOApostilla contieneRequisitosArt899 : Bool) : Bool :=
  formaValidaLugar && escritoFechaCierta && legalizadaConsulOApostilla && contieneRequisitosArt899

/-- Art. 899 CCom: verificación de contenido mínimo obligatorio del instrumento de hipoteca naval. -/
def instrumentoHipotecaCompletoArt899 (inst : InstrumentoHipotecaNavalArt899) : Bool :=
  inst.identificacionAcreedorYDeudor && inst.datosMatriculaNave && inst.arqueoBrutoYEslora &&
  inst.pactosExtensionGarantia && inst.fechaYNaturalezaCredito && inst.montoOMaximoEIntereses

/-- Art. 900 CCom: extensión de pleno derecho de la hipoteca naval a partes integrantes y pertenencias permanentes. -/
def bienCubiertoPorHipotecaArt900 (el : ElementoVinculadoNaveArt900) : Bool :=
  match el with
  | .parteIntegranteCascoOMaquinaria => true
  | .pertenenciaServicioPermanente => true
  | .cargaDeTerceros => false

/-- Art. 901 CCom: hipoteca sobre nave en construcción exige haberse invertido al menos `1/3` del presupuesto. -/
def divisorMinInversionConstruccionArt901 : Nat := 3

def hipotecaNaveConstruccionValidaArt901
    (datosAstilleroYFechas : Bool) (inversionRealizada presupuestoTotal : CentavosUSD) : Bool :=
  datosAstilleroYFechas && decide (presupuestoTotal.valor > 0) &&
  decide (inversionRealizada.valor * divisorMinInversionConstruccionArt901 ≥ presupuestoTotal.valor)

/-- Art. 902 CCom: extensión a materiales y equipos acopiados en astillero e individualizados salvo pacto en contrario. -/
def materialAcopiadoCubiertoPorHipotecaArt902
    (acopiadoDestinadoAConstruccion identificadoEnInstrumento pactoEnContrario : Bool) : Bool :=
  acopiadoDestinadoAConstruccion && identificadoEnInstrumento && !pactoEnContrario

/-- Art. 903 CCom: prelación de hipotecas navales por fecha y hora exacta de inscripción registral. -/
def hipotecaTienePrelacionArt903 (fechaHoraA fechaHoraB : Nat) : Bool :=
  decide (fechaHoraA < fechaHoraB)

/-- Art. 904 CCom: derecho de persecución del acreedor hipotecario aun frente a tercer adquirente de buena fe. -/
def acreedorHipotecarioPersigueNaveArt904 (naveGravadaConHipotecaInscrita : Bool) : Bool :=
  naveGravadaConHipotecaInscrita

/-- Art. 905 CCom: subrogación real del acreedor hipotecario sobre indemnizaciones salvo reparación de la nave. -/
def acreedorHipotecarioCobraIndemnizacionArt905 (naveReparada : Bool) : Bool :=
  !naveReparada

/-- Art. 906 CCom: exigibilidad de la hipoteca naval en las causales previstas. -/
def hipotecaEjecutableArt906 (c : CausalEjecucionHipotecaArt906) : Bool :=
  match c with
  | .perdidaUnaDeVariasNavesConPactoContrario => false
  | _ => true

/-- Art. 907 CCom: derecho de posesión y explotación comercial e imputación de frutos (1º intereses, 2º gastos, 3º capital). -/
def acreedorPuedeExplotarNaveArt907 (hayCausalExigibleOPeligro : Bool) : Bool :=
  hayCausalExigibleOPeligro

def imputarFrutosHipotecaArt907 (frutos intereses gastos capital : CentavosUSD) : ImputacionFrutosHipotecaArt907 :=
  let pInt := Nat.min frutos.valor intereses.valor
  let rem1 := frutos.valor - pInt
  let pGas := Nat.min rem1 gastos.valor
  let rem2 := rem1 - pGas
  let pCap := Nat.min rem2 capital.valor
  let rem3 := rem2 - pCap
  { pagoIntereses := ⟨pInt⟩, pagoGastos := ⟨pGas⟩, pagoCapital := ⟨pCap⟩, remanente := ⟨rem3⟩ }

/-- Art. 908 CCom: responsabilidad agravada por caso fortuito o fuerza mayor cuando el acreedor posesionado abusa de la nave. -/
def acreedorRespondeCasoFortuitoArt908 (abusoDeLaNave : Bool) : Bool :=
  abusoDeLaNave

/-- Art. 909 CCom: facultad del acreedor posesionado de optar por venta directa pactada o ejecución forzosa. -/
def ventaDirectaHipotecariaPermitidaArt909 (enPosesionPorIncumplimiento pactadaEnConstitucion : Bool) : Bool :=
  enPosesionPorIncumplimiento && pactadaEnConstitucion

/-- Art. 910 CCom: consignación judicial del producto neto de la venta directa dentro de `3` días término si hay otros gravámenes. -/
def diasPlazoConsignacionArt910 : Dias := ⟨3⟩

def consignacionVentaDirectaEnPlazoArt910 (hayOtrosGravamenes : Bool) (diasDesdeCobro : Dias) : Bool :=
  !hayOtrosGravamenes || decide (diasDesdeCobro.valor ≤ diasPlazoConsignacionArt910.valor)

def importeNetoConsignarArt910 (precioVenta gastosVenta : CentavosUSD) : CentavosUSD :=
  ⟨precioVenta.valor - gastosVenta.valor⟩

/-- Art. 911 CCom: venta directa por segundo o subsiguiente acreedor requiere acuerdo unánime de acreedores precedentes. -/
def segundoAcreedorPuedeVentaDirectaArt911 (acuerdoTodosPrecedentes : Bool) : Bool :=
  acuerdoTodosPrecedentes

/-- Art. 913 CCom: reconocimiento en Ecuador de hipotecas y gravámenes sobre naves extranjeras. -/
def hipotecaExtranjeraReconocidaArt913
    (inscritaRegistroPublico registroLibreConsulta contieneDatosMinimosYRango : Bool) : Bool :=
  inscritaRegistroPublico && registroLibreConsulta && contieneDatosMinimosYRango

/-- Art. 914 CCom: persecución real del privilegio marítimo sin publicidad registral excepto ante ejecución forzosa. -/
def privilegioMaritimoSubsisteArt914 (huboEjecucionForzosa : Bool) : Bool :=
  !huboEjecucionForzosa

/-- Art. 917 CCom: transferencia accesoria del privilegio con la cesión o subrogación del crédito y prohibición de ceder el rango. -/
def cesionPrivilegioYRangoValidaArt917 (cedeCreditoPrincipal intentaCederSoloRango : Bool) : Bool :=
  cedeCreditoPrincipal && !intentaCederSoloRango

/-- Art. 918 CCom: exclusión absoluta de subrogación de acreedores privilegiados en indemnizaciones de seguro. -/
def privilegiadoSubrogaEnSeguroArt918 (_esPrivilegioMaritimo : Bool) : Bool :=
  false

/-- Art. 919 CCom: notificación previa obligatoria de ejecución forzosa con al menos `30` días de anticipación. -/
def diasMinNotificacionEjecucionArt919 : Dias := ⟨30⟩

def notificacionEjecucionForzosaValidaArt919
    (diasAnticipacion : Dias) (notificoPabellonPropietarioHipotecariosYPrivilegios : Bool) : Bool :=
  notificoPabellonPropietarioHipotecariosYPrivilegios &&
  decide (diasAnticipacion.valor ≥ diasMinNotificacionEjecucionArt919.valor)

/-- Art. 920 CCom: notificación de fecha y lugar efectivos de venta forzosa con mínimo `7` días de anticipación. -/
def diasMinNotificacionFechaEfectivaArt920 : Dias := ⟨7⟩

def contenidoYPlazoNotificacionVentaArt920
    (notificacionEscritaYAcuse : Bool) (diasAntesVentaEfectiva : Dias) : Bool :=
  notificacionEscritaYAcuse &&
  decide (diasAntesVentaEfectiva.valor ≥ diasMinNotificacionFechaEfectivaArt920.valor)

/-- Art. 921 CCom: extinción de todas las cargas y privilegios tras ejecución forzosa en jurisdicción nacional. -/
def ejecucionForzosaPurgaGravamenesArt921 (naveEnJurisdiccionNacional cumplioRequisitosLegales : Bool) : Bool :=
  naveEnJurisdiccionNacional && cumplioRequisitosLegales

/-- Art. 922 CCom: orden de distribución del producto de venta forzosa (costas/conservación, orden prelativo, saldo al propietario). -/
def repartoProductoVentaForzosaArt922 (productoTotal costasConservacion creditosPrelativos : CentavosUSD) : CentavosUSD :=
  let rem := productoTotal.valor - costasConservacion.valor
  ⟨rem - creditosPrelativos.valor⟩

/-- Art. 923 CCom: superpreferencia absoluta de los gastos de remoción de nave varada o hundida por orden marítima. -/
def gastosRemocionSuperpreferentesArt923 (ordenadaPorAutoridadMaritimaSeguridadOAmbiente : Bool) : Bool :=
  ordenadaPorAutoridadMaritimaSeguridadOAmbiente

/-- Art. 924 CCom: cancelación registral obligatoria de gravámenes no asumidos por el comprador tras certificado de venta forzosa. -/
def cancelacionRegistralTrasVentaForzosaArt924 (presentaCertificadoVentaForzosa gravamenAsumidoPorComprador : Bool) : Bool :=
  presentaCertificadoVentaForzosa && !gravamenAsumidoPorComprador

/-- Art. 925 CCom: derecho de retención de constructor y reparador cedido ante privilegios e hipotecas inscritas con anterioridad. -/
def retencionConstructorPrefiereAHipotecaArt925 (hipotecaInscritaAntesQueRetencion : Bool) : Bool :=
  !hipotecaInscritaAntesQueRetencion

/-- Art. 926 CCom: aplicación del régimen prelativo a las naves en construcción. -/
def prelacionAplicaANaveEnConstruccionArt926 (esNaveEnConstruccion : Bool) : Bool :=
  esNaveEnConstruccion

/-- Art. 927 CCom: procedencia estricta del embargo preventivo de nave por resolución judicial y crédito marítimo. -/
def embargoPreventivoNaveProcedeArt927 (resolucionJuezCompetente esCreditoMaritimo : Bool) : Bool :=
  resolucionJuezCompetente && esCreditoMaritimo

/-- Art. 928 CCom: procedencia del embargo preventivo en Ecuador aun ante cláusula arbitral o jurisdicción extranjera. -/
def embargoProcedeConForoExtranjeroArt928 (esParaGarantiaCreditoMaritimo : Bool) : Bool :=
  esParaGarantiaCreditoMaritimo

/-- Art. 929 CCom: legitimación activa para solicitar el embargo preventivo según capacidad procesal nacional. -/
def legitimadoSolicitarEmbargoNaveArt929 (tieneCapacidadProcesalNacional : Bool) : Bool :=
  tieneCapacidadProcesalNacional

/-- Art. 932 CCom: liberación de nave embargada mediante garantía suficiente y derecho a pedir modificación o cancelación. -/
def naveDebeSerLiberadaPorGarantiaArt932 (presentoGarantiaSuficienteSatisfactoria : Bool) : Bool :=
  presentoGarantiaSuficienteSatisfactoria

/-- Art. 933 CCom: cuantía judicial supletoria de la garantía no puede exceder el valor de la nave embargada. -/
def cuantiaGarantiaJudicialValidaArt933 (garantiaFijada valorNaveEmbargada : CentavosUSD) : Bool :=
  decide (garantiaFijada.valor ≤ valorNaveEmbargada.valor)

/-- Art. 934 CCom: la constitución de garantía para levantar el embargo no implica reconocimiento ni renuncia a limitación. -/
def levantamientoImplicaReconocimientoArt934 (_solicitoLevantamientoConGarantia : Bool) : Bool :=
  false

/-- Art. 935 CCom: contracautela que el juez puede imponer al solicitante de embargo por ilicitud o garantía excesiva. -/
def contracautelaEmbargoExigibleArt935 (juezLaImponeComoCondicion : Bool) : Bool :=
  juezLaImponeComoCondicion

/-- Art. 936 CCom: ámbito del Capítulo IV y exclusión de naves de guerra o estatales de uso público no comercial. -/
def aplicaCapituloGarantiasMaritimasArt936
    (enJurisdiccionEcuador esNaveGuerraOAuxiliarEstatalNoComercial : Bool) : Bool :=
  enJurisdiccionEcuador && !esNaveGuerraOAuxiliarEstatalNoComercial

/-- Art. 937 CCom: tipicidad abierta de los contratos para la explotación comercial de naves. -/
def contratoExplotacionTipificadoArt937 (_tipo : TipoContratoExplotacionNaveArt937) : Bool :=
  true

/-- Art. 938 CCom: sujeción al Título II del transporte marítimo que incluya etapas fluviales. -/
def transporteMixtoFluvialMaritimoRigeTituloArt938 (incluyeTramoMaritimo : Bool) : Bool :=
  incluyeTramoMaritimo

/-- Art. 939 CCom: perfeccionamiento del contrato mediante aceptación expresada de manera fehaciente. -/
def contratoExplotacionPerfeccionadoArt939 (aceptacionFehacienteExpresada : Bool) : Bool :=
  aceptacionFehacienteExpresada

/-- Art. 940 CCom: formalidad escrita obligatoria del contrato de fletamento desde `50` toneladas de registro bruto. -/
def tonelajeMinFletamentoEscritoArt940 : Nat := 50

def formaFletamentoValidaArt940 (tonelajeRegistroBruto : Nat) (celebradoPorEscrito : Bool) : Bool :=
  if tonelajeRegistroBruto < tonelajeMinFletamentoEscritoArt940 then true
  else celebradoPorEscrito

/-- Art. 941 CCom: calificación de idoneidad de formas escritas de prueba del fletamento. -/
def medioEscritoFletamentoIdoneoArt941 (m : MedioEscritoFletamentoArt941) : Bool :=
  match m with
  | .acuerdoVerbalSinRespaldo => false
  | _ => true

/-- Art. 942 CCom: sujeción al Libro VII cuando no puede justificarse el fletamento por escrito. -/
def supletoriedadLibroFletamentoSinEscritoArt942 (justificadoPorEscrito : Bool) : Bool :=
  !justificadoPorEscrito

/-- Art. 943 CCom: carácter imperativo de las normas del transporte marítimo salvo autorización legal expresa. -/
def pactoDerogatorioTransporteValidoArt943 (autorizadoExpresamentePorLey : Bool) : Bool :=
  autorizadoExpresamentePorLey

/-- Art. 944 CCom: sujeción subsidiaria de efectos del fletamento en Ecuador a la ley ecuatoriana salvo tratados. -/
def rigeLeyEcuatorianaFletamentoArt944 (hayClausulasExpresas tratadoContradice : Bool) : Bool :=
  !hayClausulasExpresas && !tratadoContradice

/-- Art. 945 CCom: subfletamento permitido salvo prohibición expresa y acción directa del fletante por fletes insolutos. -/
def subfletamentoYAccionDirectaArt945 (prohibicionExpresaEnContrato hayFleteInsoluto : Bool) : Bool × Bool :=
  (!prohibicionExpresaEnContrato, hayFleteInsoluto)

/-- Art. 946 CCom: subsistencia obligatoria del viaje en ejecución tras la enajenación de la nave. -/
def viajeEnCursoDebeCumplirseTrasVentaArt946 (naveEnajenadaDuranteViaje : Bool) : Bool :=
  naveEnajenadaDuranteViaje

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % de unidades del bloque
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-842", categoria := .no_operativa, resumen := "Cláusula general de ámbito material del Título II sobre navegación y comercio marítimo y fluvial.", funcionesAsociadas := [] }
  , { unidadId := "art-843", categoria := .estandar_abierto { unidadId := "art-843", conceptoIndeterminado := "Reglas de la sana crítica en la ponderación de costumbre y prácticas marítimas", motivoAbstencion := "La valoración probatoria de informes periciales y testimonios conforme a la sana crítica es discrecional del juzgador.", autoridadInterprete := "Juez competente en materia mercantil o marítima" }, resumen := "Estándar probatorio abierto sobre costumbre y prácticas marítimas bajo sana crítica.", funcionesAsociadas := [] }
  , { unidadId := "art-844", categoria := .definicion, resumen := "Definición de nave, artefacto naval, exclusión de obras portuarias y alcance al casco, maquinaria y pertenencias.", funcionesAsociadas := ["CategoriaBienMaritimoArt844", "esNaveOArtefactoNavalArt844"] }
  , { unidadId := "art-845", categoria := .regla_determinista, resumen := "Naturaleza mueble de la nave con régimen inmueble expreso y persecución por créditos privilegiados.", funcionesAsociadas := ["navePerseguibleEnManosDeTerceroArt845"] }
  , { unidadId := "art-846", categoria := .regla_determinista, resumen := "Conservación de la identidad jurídica de la nave ante cambio de materiales o de nombre.", funcionesAsociadas := ["naveConservaIdentidadArt846"] }
  , { unidadId := "art-847", categoria := .regla_determinista, resumen := "Capacidad legal para ser propietario de nave o artefacto naval y capacidad mercantil en nave mercante.", funcionesAsociadas := ["puedeSerPropietarioNaveArt847"] }
  , { unidadId := "art-848", categoria := .regla_determinista, resumen := "Modos especiales de adquirir el dominio de la nave: construcción, derecho internacional y decomiso judicial.", funcionesAsociadas := ["ModoAdquisicionNaveArt848", "adquisicionNaveValidaArt848"] }
  , { unidadId := "art-849", categoria := .regla_derrotable, resumen := "Enajenación y gravámenes de naves por escritura pública e inscripción, con excepción escrita notarial bajo 10 TRB.", funcionesAsociadas := ["umbralTonelajeRegistroBrutoArt849", "enajenacionOGravamenNaveValidaArt849"] }
  , { unidadId := "art-850", categoria := .regla_determinista, resumen := "Requisitos de legalización, apostilla e inscripción en Capitanía para actos extranjeros con efecto en Ecuador.", funcionesAsociadas := ["actoExtranjeroProduceEfectoEcuadorArt850"] }
  , { unidadId := "art-851", categoria := .regla_derrotable, resumen := "Atribución de fletes en venta de nave en viaje al comprador o en destino al vendedor, salvo pacto.", funcionesAsociadas := ["TitularFletesVentaNaveArt851", "titularFletesEnVentaNaveArt851"] }
  , { unidadId := "art-852", categoria := .regla_determinista, resumen := "Remate judicial voluntario o forzoso de naves según reglas de inmuebles o muebles acorde al tonelaje.", funcionesAsociadas := ["ventaJudicialNaveSigueReglasInmuebleArt852"] }
  , { unidadId := "art-853", categoria := .no_operativa, resumen := "Remisión pura de la prescripción adquisitiva de naves a las reglas de bienes inmuebles.", funcionesAsociadas := [] }
  , { unidadId := "art-854", categoria := .no_operativa, resumen := "Extensión remisoria pertinente de las normas del título a los artefactos navales fijos o flotantes.", funcionesAsociadas := [] }
  , { unidadId := "art-855", categoria := .definicion, resumen := "Calificación jurídica de la copropiedad de naves como comunidad de derecho común y no sociedad.", funcionesAsociadas := ["copropiedadNaveEsComunidadArt855"] }
  , { unidadId := "art-856", categoria := .regla_derrotable, resumen := "Comunidad de coparticipación y responsabilidad solidaria ante terceros por falta de inscripción del convenio.", funcionesAsociadas := ["responsabilidadSolidariaCoparticipesArt856"] }
  , { unidadId := "art-857", categoria := .regla_mixta, resumen := "Unanimidad para designar representante externo y simple mayoría por participaciones para revocarlo.", funcionesAsociadas := ["designacionYRevocacionRepresentanteArt857"] }
  , { unidadId := "art-858", categoria := .regla_determinista, resumen := "Inscripción en el registro de naves de la Capitanía como requisito de oponibilidad de la representación.", funcionesAsociadas := ["representacionComunidadOponibleTercerosArt858"] }
  , { unidadId := "art-859", categoria := .regla_determinista, resumen := "Responsabilidad solidaria de copropietarios por instrucciones expresas al capitán y obligaciones de la expedición.", funcionesAsociadas := ["responsabilidadSolidariaCopropietariosCapitanArt859"] }
  , { unidadId := "art-860", categoria := .regla_determinista, resumen := "Obligación de anticipar gastos de armamento y responder en proporción a las participaciones.", funcionesAsociadas := ["cuotaGastosCopropietarioArt860"] }
  , { unidadId := "art-861", categoria := .regla_derrotable, resumen := "Reparto proporcional de utilidades y pérdidas al término de cada viaje salvo contrato societario.", funcionesAsociadas := ["distribucionProporcionalViajeAplicaArt861"] }
  , { unidadId := "art-862", categoria := .definicion, resumen := "Definición de armador o naviero y operador, con presunción iuris tantum sobre el propietario.", funcionesAsociadas := ["RolSujetoNavieroArt862", "esArmadorPresuntoArt862"] }
  , { unidadId := "art-863", categoria := .regla_determinista, resumen := "Exclusión del Libro VII para actos personales del armador o hechos de dependientes en tierra no marítimos.", funcionesAsociadas := ["sujetoALibroComercioMaritimoArt863"] }
  , { unidadId := "art-864", categoria := .regla_determinista, resumen := "Responsabilidad civil del armador por obligaciones del capitán y daños causados por nave o dotación.", funcionesAsociadas := ["armadorRespondeCivilmenteArt864"] }
  , { unidadId := "art-865", categoria := .regla_derrotable, resumen := "Causales taxativas de exoneración de responsabilidad del armador por hechos ajenos, complicidad o autoridad pública.", funcionesAsociadas := ["CausalEximenteArmadorArt865", "armadorExoneradoArt865"] }
  , { unidadId := "art-866", categoria := .regla_derrotable, resumen := "Derecho del armador a limitar su responsabilidad salvo prohibición legal expresa.", funcionesAsociadas := ["armadorPuedeLimitarResponsabilidadArt866"] }
  , { unidadId := "art-867", categoria := .regla_determinista, resumen := "No reconocimiento de responsabilidad al invocar límite e inaplicabilidad a obligaciones laborales.", funcionesAsociadas := ["limitacionAplicaAObligacionArt867"] }
  , { unidadId := "art-868", categoria := .regla_determinista, resumen := "Compensación de créditos recíprocos del mismo hecho y aplicación de la limitación al saldo neto.", funcionesAsociadas := ["saldoNetoCompensadoArmadorArt868"] }
  , { unidadId := "art-869", categoria := .no_operativa, resumen := "Remisión del método y cuantías de limitación de responsabilidad a normas andinas e instrumentos internacionales.", funcionesAsociadas := [] }
  , { unidadId := "art-870", categoria := .definicion, resumen := "Definición del capitán como máxima autoridad de la nave con funciones técnicas, profesionales y comerciales.", funcionesAsociadas := ["atribucionesCapitanArt870"] }
  , { unidadId := "art-871", categoria := .regla_derrotable, resumen := "Designación del capitán por el armador salvo acuerdo o disposición legal en contrario.", funcionesAsociadas := ["designacionCapitanValidaArt871"] }
  , { unidadId := "art-872", categoria := .regla_determinista, resumen := "Representación legal ejercida por el capitán respecto al armador, la nave y los intereses de la carga.", funcionesAsociadas := ["RepresentadoPorCapitanArt872", "capitanRepresentaArt872"] }
  , { unidadId := "art-873", categoria := .regla_determinista, resumen := "Potestad del capitán sobre el orden y disciplina a bordo.", funcionesAsociadas := ["capitanEjerceDisciplinaABordoArt873"] }
  , { unidadId := "art-874", categoria := .regla_determinista, resumen := "Responsabilidad directa y no subordinación del capitán frente al práctico o piloto.", funcionesAsociadas := ["capitanMantieneMandoConPracticoArt874"] }
  , { unidadId := "art-875", categoria := .regla_determinista, resumen := "Deber de vigilancia personal del capitán en arribada, zarpe, ríos, canales y zonas peligrosas.", funcionesAsociadas := ["vigilanciaPersonalObligatoriaCapitanArt875"] }
  , { unidadId := "art-876", categoria := .regla_determinista, resumen := "Extensión de deberes al mando sustituto sin liberar de responsabilidad al capitán titular.", funcionesAsociadas := ["responsabilidadMandoSustitutoArt876"] }
  , { unidadId := "art-877", categoria := .regla_determinista, resumen := "Deber del capitán de mantener y custodiar a bordo la bitácora, libros e instrumentos de registro.", funcionesAsociadas := ["custodiaDocumentalBitacoraCompletaArt877"] }
  , { unidadId := "art-878", categoria := .regla_determinista, resumen := "Valor de instrumento público de la bitácora con firma de oficial, autenticación y sin enmiendas.", funcionesAsociadas := ["bitacoraEsInstrumentoPublicoArt878"] }
  , { unidadId := "art-879", categoria := .regla_mixta, resumen := "Catálogo de once obligaciones operativas, documentales y procesales del capitán.", funcionesAsociadas := ["ObligacionCapitanArt879", "cumplimientoObligacionCapitanArt879"] }
  , { unidadId := "art-880", categoria := .regla_determinista, resumen := "Custodia de la carga por el capitán y obligación de estiba, conservación y entrega en destino.", funcionesAsociadas := ["custodiaCargaCapitanCumplidaArt880"] }
  , { unidadId := "art-881", categoria := .estandar_abierto { unidadId := "art-881", conceptoIndeterminado := "Contacto continuo dentro de sus posibilidades e instrucciones en casos necesarios", motivoAbstencion := "El alcance de comunicación posible y necesidad de instrucciones depende de las circunstancias técnicas y náuticas del viaje.", autoridadInterprete := "Juez competente o autoridad marítima" }, resumen := "Estándar de diligencia comunicacional del capitán con el armador durante la expedición.", funcionesAsociadas := [] }
  , { unidadId := "art-882", categoria := .regla_determinista, resumen := "Sujeción de las facultades, atribuciones y obligaciones del capitán a la ley ecuatoriana.", funcionesAsociadas := ["rigeLeyEcuatorianaCapitanArt882"] }
  , { unidadId := "art-883", categoria := .definicion, resumen := "Clasificación y ámbito de los agentes navieros: agente de la nave y agente de la carga.", funcionesAsociadas := ["TipoAgenteNavieroArt883", "ambitoAgenteNavieroArt883"] }
  , { unidadId := "art-884", categoria := .regla_determinista, resumen := "Exoneración del agente por actos de mandantes, operaciones de la nave y pérdidas bajo custodia de la nave.", funcionesAsociadas := ["agenteResponsablePorHechoArt884"] }
  , { unidadId := "art-885", categoria := .regla_derrotable, resumen := "Regulación contractual de la relación agente-mandante y supletoriedad de las reglas del mandato.", funcionesAsociadas := ["aplicaRegimenMandatoAgenteArt885"] }
  , { unidadId := "art-886", categoria := .regla_determinista, resumen := "Matrícula de agencia naviera habilitante otorgada por autoridad portuaria y marítima competente.", funcionesAsociadas := ["puedeDesempenarseComoAgenteArt886"] }
  , { unidadId := "art-887", categoria := .regla_determinista, resumen := "Libertad de medios escritos idóneos para acreditar el mandato o nominación del agente.", funcionesAsociadas := ["formaMandatoAgenteValidaArt887"] }
  , { unidadId := "art-888", categoria := .regla_determinista, resumen := "Facultades del agente para representar en contratos y conocimientos de embarque y pluralidad de mandantes.", funcionesAsociadas := ["facultadAgenteNavieroArt888"] }
  , { unidadId := "art-889", categoria := .regla_determinista, resumen := "Representación presunta del agente naviero por solicitar atención o despacho de una nave.", funcionesAsociadas := ["agenteInvestidoRepresentacionArt889"] }
  , { unidadId := "art-890", categoria := .regla_determinista, resumen := "Catálogo de servicios portuarios que el agente puede prestar directamente o por terceros.", funcionesAsociadas := ["ServicioPuertoAgenteArt890", "servicioAgenteAutorizadoArt890"] }
  , { unidadId := "art-891", categoria := .regla_determinista, resumen := "Plazo de 30 días para que el agente remita citaciones judiciales a mandante extranjero.", funcionesAsociadas := ["diasPlazoNotificacionAgenteArt891", "citacionViaAgenteEnPlazoArt891"] }
  , { unidadId := "art-892", categoria := .regla_determinista, resumen := "Facultad de capitán, propietario o armador de nombrar agente propio frente al designado por el fletador.", funcionesAsociadas := ["puedeDesignarAgentePropioArt892"] }
  , { unidadId := "art-893", categoria := .regla_determinista, resumen := "Responsabilidad del agente ante autoridad marítima o portuaria por tasas e impuestos portuarios.", funcionesAsociadas := ["agenteRespondeTasasPortuariasArt893"] }
  , { unidadId := "art-894", categoria := .regla_determinista, resumen := "Responsabilidad personal del agente por omitir o falsear maliciosamente el domicilio del armador.", funcionesAsociadas := ["agenteRespondePersonalmenteArt894"] }
  , { unidadId := "art-895", categoria := .definicion, resumen := "Glosario legal del Capítulo IV sobre garantías marítimas, fletamento a casco desnudo y embargo preventivo.", funcionesAsociadas := ["TerminoMaritimoArt895", "embargoDistingueEjecucionArt895"] }
  , { unidadId := "art-896", categoria := .regla_determinista, resumen := "Habilitación de la hipoteca naval sobre naves debidamente inscritas en el registro de naves.", funcionesAsociadas := ["naveHipotecableArt896"] }
  , { unidadId := "art-897", categoria := .regla_determinista, resumen := "Solemnidad de escritura pública e inscripción registral para validez y oponibilidad de la hipoteca naval.", funcionesAsociadas := ["hipotecaNavalValidaYOponibleArt897"] }
  , { unidadId := "art-898", categoria := .regla_determinista, resumen := "Requisitos de forma, legalización o apostilla y contenido para eficacia de hipoteca naval extranjera.", funcionesAsociadas := ["hipotecaExtranjeraEficazArt898"] }
  , { unidadId := "art-899", categoria := .regla_determinista, resumen := "Contenido mínimo obligatorio del instrumento constitutivo de la hipoteca naval.", funcionesAsociadas := ["InstrumentoHipotecaNavalArt899", "instrumentoHipotecaCompletoArt899"] }
  , { unidadId := "art-900", categoria := .regla_determinista, resumen := "Extensión de pleno derecho de la hipoteca a partes integrantes y pertenencias permanentes de la nave.", funcionesAsociadas := ["ElementoVinculadoNaveArt900", "bienCubiertoPorHipotecaArt900"] }
  , { unidadId := "art-901", categoria := .regla_determinista, resumen := "Hipoteca de nave en construcción condicionada a inversión mínima de la tercera parte del presupuesto.", funcionesAsociadas := ["divisorMinInversionConstruccionArt901", "hipotecaNaveConstruccionValidaArt901"] }
  , { unidadId := "art-902", categoria := .regla_derrotable, resumen := "Extensión de la garantía a materiales acopiados e identificados en astillero salvo pacto en contrario.", funcionesAsociadas := ["materialAcopiadoCubiertoPorHipotecaArt902"] }
  , { unidadId := "art-903", categoria := .regla_determinista, resumen := "Prelación de hipotecas navales determinada por fecha y hora de inscripción registral.", funcionesAsociadas := ["hipotecaTienePrelacionArt903"] }
  , { unidadId := "art-904", categoria := .regla_determinista, resumen := "Derecho de persecución del acreedor hipotecario aun frente a tercer adquirente de buena fe.", funcionesAsociadas := ["acreedorHipotecarioPersigueNaveArt904"] }
  , { unidadId := "art-905", categoria := .regla_derrotable, resumen := "Subrogación real del acreedor hipotecario sobre indemnizaciones salvo reparación de la nave.", funcionesAsociadas := ["acreedorHipotecarioCobraIndemnizacionArt905"] }
  , { unidadId := "art-906", categoria := .regla_derrotable, resumen := "Causales taxativas de exigibilidad y ejercicio de la acción hipotecaria naval.", funcionesAsociadas := ["CausalEjecucionHipotecaArt906", "hipotecaEjecutableArt906"] }
  , { unidadId := "art-907", categoria := .regla_mixta, resumen := "Derecho de posesión y explotación comercial e imputación ordenada a intereses, gastos y capital.", funcionesAsociadas := ["acreedorPuedeExplotarNaveArt907", "imputarFrutosHipotecaArt907"] }
  , { unidadId := "art-908", categoria := .regla_determinista, resumen := "Responsabilidad por caso fortuito o fuerza mayor del acreedor hipotecario que abusa de la nave poseída.", funcionesAsociadas := ["acreedorRespondeCasoFortuitoArt908"] }
  , { unidadId := "art-909", categoria := .regla_determinista, resumen := "Opción de venta directa pactada o ejecución forzosa por el acreedor hipotecario posesionado.", funcionesAsociadas := ["ventaDirectaHipotecariaPermitidaArt909"] }
  , { unidadId := "art-910", categoria := .regla_determinista, resumen := "Consignación judicial del producto neto de venta directa en 3 días término cuando existen otros gravámenes.", funcionesAsociadas := ["diasPlazoConsignacionArt910", "consignacionVentaDirectaEnPlazoArt910", "importeNetoConsignarArt910"] }
  , { unidadId := "art-911", categoria := .regla_determinista, resumen := "Consentimiento unánime de acreedores precedentes exigido a acreedores posteriores para venta directa.", funcionesAsociadas := ["segundoAcreedorPuedeVentaDirectaArt911"] }
  , { unidadId := "art-912", categoria := .no_operativa, resumen := "Remisión supletoria pura a las normas sobre hipoteca del Código Civil.", funcionesAsociadas := [] }
  , { unidadId := "art-913", categoria := .regla_determinista, resumen := "Requisitos de registro público, consulta libre y contenido mínimo para reconocer hipotecas extranjeras.", funcionesAsociadas := ["hipotecaExtranjeraReconocidaArt913"] }
  , { unidadId := "art-914", categoria := .regla_derrotable, resumen := "Gravamen real sin publicidad registral y persecución de privilegios marítimos salvo ejecución forzosa.", funcionesAsociadas := ["privilegioMaritimoSubsisteArt914"] }
  , { unidadId := "art-915", categoria := .no_operativa, resumen := "Remisión normativa a convenciones internacionales ratificadas sobre créditos con privilegio marítimo.", funcionesAsociadas := [] }
  , { unidadId := "art-916", categoria := .no_operativa, resumen := "Remisión normativa a convenciones internacionales ratificadas sobre rango de preferencia marítima.", funcionesAsociadas := [] }
  , { unidadId := "art-917", categoria := .regla_determinista, resumen := "Accesoriedad y cesión del privilegio junto al crédito, con prohibición de ceder únicamente el rango.", funcionesAsociadas := ["cesionPrivilegioYRangoValidaArt917"] }
  , { unidadId := "art-918", categoria := .regla_determinista, resumen := "Prohibición de subrogación de acreedores privilegiados en la indemnización de seguro del propietario.", funcionesAsociadas := ["privilegiadoSubrogaEnSeguroArt918"] }
  , { unidadId := "art-919", categoria := .regla_determinista, resumen := "Notificación obligatoria previa a la ejecución forzosa con al menos 30 días de anticipación.", funcionesAsociadas := ["diasMinNotificacionEjecucionArt919", "notificacionEjecucionForzosaValidaArt919"] }
  , { unidadId := "art-920", categoria := .regla_determinista, resumen := "Contenido de la notificación de venta forzosa y aviso mínimo de 7 días para fecha y lugar efectivos.", funcionesAsociadas := ["diasMinNotificacionFechaEfectivaArt920", "contenidoYPlazoNotificacionVentaArt920"] }
  , { unidadId := "art-921", categoria := .regla_determinista, resumen := "Purga total de hipotecas, gravámenes y privilegios mediante ejecución forzosa en jurisdicción nacional.", funcionesAsociadas := ["ejecucionForzosaPurgaGravamenesArt921"] }
  , { unidadId := "art-922", categoria := .regla_determinista, resumen := "Prelación de costas de conservación y tripulación en el reparto del producto de venta forzosa.", funcionesAsociadas := ["repartoProductoVentaForzosaArt922"] }
  , { unidadId := "art-923", categoria := .regla_determinista, resumen := "Superpreferencia de gastos de remoción de nave varada o hundida por orden marítima sobre todo privilegio.", funcionesAsociadas := ["gastosRemocionSuperpreferentesArt923"] }
  , { unidadId := "art-924", categoria := .regla_determinista, resumen := "Libramiento de certificado de venta libre de cargas y cancelación registral de gravámenes no asumidos.", funcionesAsociadas := ["cancelacionRegistralTrasVentaForzosaArt924"] }
  , { unidadId := "art-925", categoria := .regla_determinista, resumen := "Derecho de retención de constructor y reparador pospuesto a privilegios e hipotecas inscritas previamente.", funcionesAsociadas := ["retencionConstructorPrefiereAHipotecaArt925"] }
  , { unidadId := "art-926", categoria := .regla_determinista, resumen := "Extensión del orden de prelación entre hipoteca, privilegios y retención a naves en construcción.", funcionesAsociadas := ["prelacionAplicaANaveEnConstruccionArt926"] }
  , { unidadId := "art-927", categoria := .regla_determinista, resumen := "Exigencia de resolución judicial competente y crédito marítimo para decretar embargo preventivo.", funcionesAsociadas := ["embargoPreventivoNaveProcedeArt927"] }
  , { unidadId := "art-928", categoria := .regla_determinista, resumen := "Procedencia de embargo preventivo en Ecuador en garantía aun con cláusula arbitral o fuero extranjero.", funcionesAsociadas := ["embargoProcedeConForoExtranjeroArt928"] }
  , { unidadId := "art-929", categoria := .regla_determinista, resumen := "Legitimación activa para solicitar embargo preventivo sujeta a capacidad procesal nacional.", funcionesAsociadas := ["legitimadoSolicitarEmbargoNaveArt929"] }
  , { unidadId := "art-930", categoria := .no_operativa, resumen := "Remisión procesal pura del trámite de embargo preventivo y levantamiento a la legislación nacional.", funcionesAsociadas := [] }
  , { unidadId := "art-931", categoria := .no_operativa, resumen := "Remisión sustantiva a normas comunitarias andinas e instrumentos internacionales sobre embargo preventivo.", funcionesAsociadas := [] }
  , { unidadId := "art-932", categoria := .regla_determinista, resumen := "Liberación de nave embargada mediante garantía suficiente y facultad de pedir reducción o cancelación.", funcionesAsociadas := ["naveDebeSerLiberadaPorGarantiaArt932"] }
  , { unidadId := "art-933", categoria := .regla_determinista, resumen := "Fijación judicial supletoria de la garantía con tope máximo en el valor de la nave embargada.", funcionesAsociadas := ["cuantiaGarantiaJudicialValidaArt933"] }
  , { unidadId := "art-934", categoria := .regla_determinista, resumen := "No presunción de reconocimiento de responsabilidad ni renuncia a defensas al pedir levantamiento.", funcionesAsociadas := ["levantamientoImplicaReconocimientoArt934"] }
  , { unidadId := "art-935", categoria := .regla_mixta, resumen := "Facultad judicial de exigir contracautela al embargante por embargo ilícito o garantía excesiva.", funcionesAsociadas := ["contracautelaEmbargoExigibleArt935"] }
  , { unidadId := "art-936", categoria := .regla_derrotable, resumen := "Ámbito sobre naves nacionales o extranjeras en Ecuador con exclusión de naves de guerra o estatales no comerciales.", funcionesAsociadas := ["aplicaCapituloGarantiasMaritimasArt936"] }
  , { unidadId := "art-937", categoria := .definicion, resumen := "Clasificación de contratos de explotación comercial de naves: fletamento, transporte, pasaje y remolque.", funcionesAsociadas := ["TipoContratoExplotacionNaveArt937", "contratoExplotacionTipificadoArt937"] }
  , { unidadId := "art-938", categoria := .definicion, resumen := "Definición de fletamento y transporte marítimo, incluyendo viajes con etapas fluviales.", funcionesAsociadas := ["transporteMixtoFluvialMaritimoRigeTituloArt938"] }
  , { unidadId := "art-939", categoria := .regla_determinista, resumen := "Perfeccionamiento del contrato mediante aceptación expresada de manera fehaciente.", funcionesAsociadas := ["contratoExplotacionPerfeccionadoArt939"] }
  , { unidadId := "art-940", categoria := .regla_derrotable, resumen := "Obligatoriedad de forma escrita en fletamentos con exención para naves menores de 50 TRB.", funcionesAsociadas := ["tonelajeMinFletamentoEscritoArt940", "formaFletamentoValidaArt940"] }
  , { unidadId := "art-941", categoria := .definicion, resumen := "Alcance probatorio amplio de la expresión por escrito incluyendo correos, faxes y mensajes idóneos.", funcionesAsociadas := ["MedioEscritoFletamentoArt941", "medioEscritoFletamentoIdoneoArt941"] }
  , { unidadId := "art-942", categoria := .regla_determinista, resumen := "Sujeción al Libro VII cuando no pueda justificarse el fletamento mediante forma escrita.", funcionesAsociadas := ["supletoriedadLibroFletamentoSinEscritoArt942"] }
  , { unidadId := "art-943", categoria := .regla_derrotable, resumen := "Carácter mandatorio de las reglas del contrato de transporte marítimo salvo autorización legal expresa.", funcionesAsociadas := ["pactoDerogatorioTransporteValidoArt943"] }
  , { unidadId := "art-944", categoria := .regla_derrotable, resumen := "Aplicación supletoria de la ley ecuatoriana al fletamento sin contraponerse a tratados internacionales.", funcionesAsociadas := ["rigeLeyEcuatorianaFletamentoArt944"] }
  , { unidadId := "art-945", categoria := .regla_derrotable, resumen := "Subfletamento permitido salvo prohibición expresa y acción directa del fletante por fletes insolutos.", funcionesAsociadas := ["subfletamentoYAccionDirectaArt945"] }
  , { unidadId := "art-946", categoria := .regla_determinista, resumen := "Subsistencia y cumplimiento obligatorio del viaje en ejecución tras la enajenación de la nave.", funcionesAsociadas := ["viajeEnCursoDebeCumplirseTrasVentaArt946"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ccom_b9_privilegiado_nunca_subroga_seguro_art918 :
    ∀ (b : Bool), privilegiadoSubrogaEnSeguroArt918 b = false := by
  intro b
  rfl

theorem thm_ccom_b9_levantamiento_no_reconoce_responsabilidad_art934 :
    ∀ (b : Bool), levantamientoImplicaReconocimientoArt934 b = false := by
  intro b
  rfl

theorem thm_ccom_b9_limitacion_no_aplica_laborales_art867 :
    limitacionAplicaAObligacionArt867 true = false := by
  rfl

theorem thm_ccom_b9_imputacion_frutos_conserva_total_art907 :
    ∀ (frutos intereses gastos capital : CentavosUSD),
      let r := imputarFrutosHipotecaArt907 frutos intereses gastos capital
      r.pagoIntereses.valor + r.pagoGastos.valor + r.pagoCapital.valor + r.remanente.valor = frutos.valor := by
  intro frutos intereses gastos capital
  unfold imputarFrutosHipotecaArt907
  dsimp only
  simp only [Nat.min_def]
  split <;> split <;> split <;> omega

theorem thm_ccom_b9_imputacion_frutos_acotada_art907 :
    ∀ (frutos intereses gastos capital : CentavosUSD),
      let r := imputarFrutosHipotecaArt907 frutos intereses gastos capital
      r.pagoIntereses.valor ≤ intereses.valor ∧
      r.pagoGastos.valor ≤ gastos.valor ∧
      r.pagoCapital.valor ≤ capital.valor := by
  intro frutos intereses gastos capital
  unfold imputarFrutosHipotecaArt907
  exact ⟨Nat.min_le_right _ _, Nat.min_le_right _ _, Nat.min_le_right _ _⟩

theorem thm_ccom_b9_saldo_compensado_no_excede_credito_art868 :
    ∀ (cAcr cArm : CentavosUSD),
      (saldoNetoCompensadoArmadorArt868 cAcr cArm).valor ≤ cAcr.valor := by
  intro cAcr cArm
  exact Nat.sub_le cAcr.valor cArm.valor

theorem thm_ccom_b9_venta_judicial_bajo_umbral_mueble_art852 :
    ∀ (t : Nat),
      t < umbralTonelajeRegistroBrutoArt849 →
      ventaJudicialNaveSigueReglasInmuebleArt852 t = false := by
  intro t ht
  unfold ventaJudicialNaveSigueReglasInmuebleArt852
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_ccom_b9_cuota_copropietario_monotona_art860 :
    ∀ (g1 g2 : CentavosUSD) (p : PuntosBase),
      g1.valor ≤ g2.valor →
      (cuotaGastosCopropietarioArt860 g1 p).valor ≤ (cuotaGastosCopropietarioArt860 g2 p).valor := by
  intro g1 g2 p h
  unfold cuotaGastosCopropietarioArt860
  exact aplicarPuntosBase_monotono g1.valor g2.valor p h

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    esNaveOArtefactoNavalArt844 .navePropulsionYGobiernoPropios = true ∧
    esNaveOArtefactoNavalArt844 .artefactoNavalApoyoSinNavegar = true ∧
    esNaveOArtefactoNavalArt844 .obraPortuariaExcluida = false ∧
    navePerseguibleEnManosDeTerceroArt845 true = true ∧
    navePerseguibleEnManosDeTerceroArt845 false = false ∧
    naveConservaIdentidadArt846 true true = true ∧
    puedeSerPropietarioNaveArt847 true true true = true ∧
    puedeSerPropietarioNaveArt847 true true false = false ∧
    adquisicionNaveValidaArt848 .construccionEncargadaOPropia = true ∧
    adquisicionNaveValidaArt848 .decomisoSinDeclaracionJudicial = false ∧
    enajenacionOGravamenNaveValidaArt849 9 false true false = true ∧
    enajenacionOGravamenNaveValidaArt849 10 false true true = false ∧
    enajenacionOGravamenNaveValidaArt849 10 true false true = true ∧
    enajenacionOGravamenNaveValidaArt849 11 true false true = true ∧
    actoExtranjeroProduceEfectoEcuadorArt850 true true true true = true ∧
    actoExtranjeroProduceEfectoEcuadorArt850 true true false true = false ∧
    titularFletesEnVentaNaveArt851 false true = .comprador ∧
    titularFletesEnVentaNaveArt851 false false = .vendedor ∧
    titularFletesEnVentaNaveArt851 true false = .segunPactoPartes ∧
    ventaJudicialNaveSigueReglasInmuebleArt852 9 = false ∧
    ventaJudicialNaveSigueReglasInmuebleArt852 10 = true ∧
    ventaJudicialNaveSigueReglasInmuebleArt852 11 = true ∧
    copropiedadNaveEsComunidadArt855 true = true ∧
    responsabilidadSolidariaCoparticipesArt856 true false = true ∧
    responsabilidadSolidariaCoparticipesArt856 true true = false ∧
    designacionYRevocacionRepresentanteArt857 false false true false = true ∧
    designacionYRevocacionRepresentanteArt857 true false false true = true ∧
    representacionComunidadOponibleTercerosArt858 true true = true ∧
    representacionComunidadOponibleTercerosArt858 true false = false ∧
    responsabilidadSolidariaCopropietariosCapitanArt859 true = true ∧
    cuotaGastosCopropietarioArt860 ⟨10000⟩ ⟨2500⟩ = ⟨2500⟩ ∧
    distribucionProporcionalViajeAplicaArt861 true false = true ∧
    distribucionProporcionalViajeAplicaArt861 true true = false := by
  decide

example :
    esArmadorPresuntoArt862 .propietarioArmadorPresunto false = true ∧
    esArmadorPresuntoArt862 .propietarioArmadorPresunto true = false ∧
    sujetoALibroComercioMaritimoArt863 false = true ∧
    sujetoALibroComercioMaritimoArt863 true = false ∧
    armadorRespondeCivilmenteArt864 true = true ∧
    armadorExoneradoArt865 .capitanComoDelegadoAutoridadPublica = true ∧
    armadorExoneradoArt865 .hechoPropioDeLaExpedicionSinEximente = false ∧
    armadorPuedeLimitarResponsabilidadArt866 false = true ∧
    armadorPuedeLimitarResponsabilidadArt866 true = false ∧
    limitacionAplicaAObligacionArt867 false = true ∧
    saldoNetoCompensadoArmadorArt868 ⟨1000⟩ ⟨350⟩ = ⟨650⟩ ∧
    atribucionesCapitanArt870 true = true ∧
    designacionCapitanValidaArt871 true false = true ∧
    designacionCapitanValidaArt871 false false = false ∧
    capitanRepresentaArt872 .naveEnAccionesReales true = true ∧
    capitanEjerceDisciplinaABordoArt873 true = true ∧
    capitanMantieneMandoConPracticoArt874 true false = true ∧
    capitanMantieneMandoConPracticoArt874 true true = false ∧
    vigilanciaPersonalObligatoriaCapitanArt875 true true = true ∧
    vigilanciaPersonalObligatoriaCapitanArt875 true false = false ∧
    responsabilidadMandoSustitutoArt876 true = true ∧
    custodiaDocumentalBitacoraCompletaArt877 true true = true ∧
    bitacoraEsInstrumentoPublicoArt878 true true true true = true ∧
    bitacoraEsInstrumentoPublicoArt878 true true false true = false ∧
    cumplimientoObligacionCapitanArt879 .celebrarContratosConAutorizacion true true = true ∧
    cumplimientoObligacionCapitanArt879 .celebrarContratosConAutorizacion true false = false ∧
    custodiaCargaCapitanCumplidaArt880 true true = true ∧
    rigeLeyEcuatorianaCapitanArt882 true = true ∧
    ambitoAgenteNavieroArt883 .agenteDeLaNave true false = true ∧
    ambitoAgenteNavieroArt883 .agenteDeLaCarga true false = false := by
  decide

example :
    agenteResponsablePorHechoArt884 true = false ∧
    agenteResponsablePorHechoArt884 false = true ∧
    aplicaRegimenMandatoAgenteArt885 false = true ∧
    aplicaRegimenMandatoAgenteArt885 true = false ∧
    puedeDesempenarseComoAgenteArt886 true true = true ∧
    puedeDesempenarseComoAgenteArt886 false true = false ∧
    formaMandatoAgenteValidaArt887 true = true ∧
    facultadAgenteNavieroArt888 true = true ∧
    agenteInvestidoRepresentacionArt889 true = true ∧
    servicioAgenteAutorizadoArt890 .despachoDeLaNave true = true ∧
    citacionViaAgenteEnPlazoArt891 true true true ⟨29⟩ = true ∧
    citacionViaAgenteEnPlazoArt891 true true true ⟨30⟩ = true ∧
    citacionViaAgenteEnPlazoArt891 true true true ⟨31⟩ = false ∧
    puedeDesignarAgentePropioArt892 true = true ∧
    agenteRespondeTasasPortuariasArt893 true = true ∧
    agenteRespondePersonalmenteArt894 false false = true ∧
    agenteRespondePersonalmenteArt894 true true = true ∧
    agenteRespondePersonalmenteArt894 true false = false ∧
    embargoDistingueEjecucionArt895 true false = true ∧
    embargoDistingueEjecucionArt895 true true = false ∧
    naveHipotecableArt896 true = true ∧
    hipotecaNavalValidaYOponibleArt897 true true = true ∧
    hipotecaNavalValidaYOponibleArt897 true false = false ∧
    hipotecaExtranjeraEficazArt898 true true true true = true ∧
    instrumentoHipotecaCompletoArt899 ⟨true, true, true, true, true, true⟩ = true ∧
    instrumentoHipotecaCompletoArt899 ⟨true, true, false, true, true, true⟩ = false ∧
    bienCubiertoPorHipotecaArt900 .parteIntegranteCascoOMaquinaria = true ∧
    bienCubiertoPorHipotecaArt900 .cargaDeTerceros = false := by
  decide

example :
    hipotecaNaveConstruccionValidaArt901 true ⟨99⟩ ⟨300⟩ = false ∧
    hipotecaNaveConstruccionValidaArt901 true ⟨100⟩ ⟨300⟩ = true ∧
    hipotecaNaveConstruccionValidaArt901 true ⟨101⟩ ⟨300⟩ = true ∧
    materialAcopiadoCubiertoPorHipotecaArt902 true true false = true ∧
    materialAcopiadoCubiertoPorHipotecaArt902 true true true = false ∧
    hipotecaTienePrelacionArt903 202501011000 202501011001 = true ∧
    hipotecaTienePrelacionArt903 202501011001 202501011000 = false ∧
    acreedorHipotecarioPersigueNaveArt904 true = true ∧
    acreedorHipotecarioCobraIndemnizacionArt905 false = true ∧
    acreedorHipotecarioCobraIndemnizacionArt905 true = false ∧
    hipotecaEjecutableArt906 .vencimientoPlazoCapital = true ∧
    hipotecaEjecutableArt906 .perdidaUnaDeVariasNavesConPactoContrario = false ∧
    acreedorPuedeExplotarNaveArt907 true = true ∧
    imputarFrutosHipotecaArt907 ⟨1000⟩ ⟨300⟩ ⟨200⟩ ⟨400⟩ = ⟨⟨300⟩, ⟨200⟩, ⟨400⟩, ⟨100⟩⟩ ∧
    acreedorRespondeCasoFortuitoArt908 true = true ∧
    acreedorRespondeCasoFortuitoArt908 false = false ∧
    ventaDirectaHipotecariaPermitidaArt909 true true = true ∧
    consignacionVentaDirectaEnPlazoArt910 true ⟨2⟩ = true ∧
    consignacionVentaDirectaEnPlazoArt910 true ⟨3⟩ = true ∧
    consignacionVentaDirectaEnPlazoArt910 true ⟨4⟩ = false ∧
    importeNetoConsignarArt910 ⟨5000⟩ ⟨500⟩ = ⟨4500⟩ ∧
    segundoAcreedorPuedeVentaDirectaArt911 true = true ∧
    segundoAcreedorPuedeVentaDirectaArt911 false = false ∧
    hipotecaExtranjeraReconocidaArt913 true true true = true ∧
    privilegioMaritimoSubsisteArt914 false = true ∧
    privilegioMaritimoSubsisteArt914 true = false ∧
    cesionPrivilegioYRangoValidaArt917 true false = true ∧
    cesionPrivilegioYRangoValidaArt917 true true = false ∧
    notificacionEjecucionForzosaValidaArt919 ⟨29⟩ true = false ∧
    notificacionEjecucionForzosaValidaArt919 ⟨30⟩ true = true ∧
    notificacionEjecucionForzosaValidaArt919 ⟨31⟩ true = true ∧
    contenidoYPlazoNotificacionVentaArt920 true ⟨6⟩ = false ∧
    contenidoYPlazoNotificacionVentaArt920 true ⟨7⟩ = true ∧
    contenidoYPlazoNotificacionVentaArt920 true ⟨8⟩ = true := by
  decide

example :
    ejecucionForzosaPurgaGravamenesArt921 true true = true ∧
    ejecucionForzosaPurgaGravamenesArt921 false true = false ∧
    repartoProductoVentaForzosaArt922 ⟨10000⟩ ⟨1500⟩ ⟨6000⟩ = ⟨2500⟩ ∧
    gastosRemocionSuperpreferentesArt923 true = true ∧
    cancelacionRegistralTrasVentaForzosaArt924 true false = true ∧
    cancelacionRegistralTrasVentaForzosaArt924 true true = false ∧
    retencionConstructorPrefiereAHipotecaArt925 false = true ∧
    retencionConstructorPrefiereAHipotecaArt925 true = false ∧
    prelacionAplicaANaveEnConstruccionArt926 true = true ∧
    embargoPreventivoNaveProcedeArt927 true true = true ∧
    embargoPreventivoNaveProcedeArt927 true false = false ∧
    embargoProcedeConForoExtranjeroArt928 true = true ∧
    legitimadoSolicitarEmbargoNaveArt929 true = true ∧
    naveDebeSerLiberadaPorGarantiaArt932 true = true ∧
    cuantiaGarantiaJudicialValidaArt933 ⟨999⟩ ⟨1000⟩ = true ∧
    cuantiaGarantiaJudicialValidaArt933 ⟨1000⟩ ⟨1000⟩ = true ∧
    cuantiaGarantiaJudicialValidaArt933 ⟨1001⟩ ⟨1000⟩ = false ∧
    contracautelaEmbargoExigibleArt935 true = true ∧
    aplicaCapituloGarantiasMaritimasArt936 true false = true ∧
    aplicaCapituloGarantiasMaritimasArt936 true true = false ∧
    contratoExplotacionTipificadoArt937 .fletamento = true ∧
    transporteMixtoFluvialMaritimoRigeTituloArt938 true = true ∧
    contratoExplotacionPerfeccionadoArt939 true = true ∧
    formaFletamentoValidaArt940 49 false = true ∧
    formaFletamentoValidaArt940 50 false = false ∧
    formaFletamentoValidaArt940 50 true = true ∧
    formaFletamentoValidaArt940 51 false = false ∧
    medioEscritoFletamentoIdoneoArt941 .correoElectronico = true ∧
    medioEscritoFletamentoIdoneoArt941 .acuerdoVerbalSinRespaldo = false ∧
    supletoriedadLibroFletamentoSinEscritoArt942 false = true ∧
    pactoDerogatorioTransporteValidoArt943 false = false ∧
    rigeLeyEcuatorianaFletamentoArt944 false false = true ∧
    subfletamentoYAccionDirectaArt945 false true = (true, true) ∧
    viajeEnCursoDebeCumplirseTrasVentaArt946 true = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoComercio.Bloque09
