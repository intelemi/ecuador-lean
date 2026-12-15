import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_CompetitividadEnergetica

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Competitividad Energética**
(R.O. 475, Segundo Suplemento, 11-01-2024; 42/42 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre: ámbito y orden público (Arts. 1–2); definiciones y participantes del sector eléctrico
  incluidas empresas estatales extranjeras (Arts. 3–4); techo del 1 % para financiamiento de la
  Agencia de Regulación y Control Competente y diferenciación de control público/privado (Arts. 5–6);
  incompatibilidad de CENACE (Art. 7); delegación excepcional, transmisión y distribución aislada
  con reversión gratuita (Arts. 8–10); generación distribuida para autoabastecimiento ERNC, contratos
  regulados y mercado de corto plazo horario (Arts. 11–14); iniciativa privada hasta 10 MW, PME de
  al menos 10 años, derogación de cláusula de precios Art. 55 y reparto de superávit/utilidades
  30 % / 3 % + 12 % y CTEA (Arts. 15–19); reformas a la LOEE, transición vehicular 2024/2030 y
  contribución 1 % al FNIEE (Arts. 20–26); disposiciones generales (potencia efectiva, techo 75 kW y
  medidor único bidireccional en 90 días, competencia ambiental, prohibición de delegación de
  infraestructura PGE, interés nacional ≥ 50 %); disposiciones reformatorias (LRTI 100 % deducción
  adicional y vehículos eléctricos estrictos, remisión tributaria 31-12-2023 / 31-07-2024, directorio
  LOEP, Zonas Francas COPCI, sustitución institucional y DT 71ª LOTTTSV); y disposiciones
  transitorias/final (condonación hasta 30-06-2024 y terremoto 16-04-2016, arancel 0 % COMEX en
  120 días, suspensión ISD banca privada 1 año, reglamento en 30 días y vigencia).
-/

namespace LeyesEc.Fase7B.NivelB.LO_CompetitividadEnergetica

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (42/42 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-competitividad-energetica"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 42
  , fechaVigenciaDesde := 20240111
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
  , "art-24"
  , "art-25"
  , "art-26"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-reformatoria-sexta"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive AmbitoSectorElectrico where
  | publico
  | privado
  deriving DecidableEq, Repr, BEq

inductive TerritorioAplicacion where
  | nacionalContinental
  | regionInsularGalapagos
  | fueraTerritorioNacional
  deriving DecidableEq, Repr, BEq

inductive TipoSistemaIluminacionArt3 where
  | viaPublica
  | escenarioDeportivoPublicoOComunitario
  | zonaComunPropiedadHorizontal
  | ornamentalOIntervenida
  deriving DecidableEq, Repr, BEq

inductive MecanismoMercadoArt3 where
  | contratoRegulado
  | contratoBilateralGranConsumidor
  | mercadoCortoPlazoHorario
  | autoabastecimientoERNC
  deriving DecidableEq, Repr, BEq

inductive TipoParticipanteElectrico where
  | empresaPublica
  | empresaMixta (participacionEstatal : PuntosBase)
  | empresaPrivada (establecidaEnEcuador : Bool)
  | empresaEstatalExtranjera (establecidaEnEcuador : Bool)
  | empresaEconomiaPopularSolidaria (establecidaEnEcuador : Bool)
  | cenace
  deriving DecidableEq, Repr, BEq

inductive ActividadElectrica where
  | generacion
  | transmision
  | distribucionYComercializacion
  | alumbradoPublicoGeneral
  | operacionCENACE
  deriving DecidableEq, Repr, BEq

inductive AlcanceControlAgenciaArt6 where
  | gestionAdministrativaOperativaMantenimientoYRecursosTarifa
  | gestionOperativaYMantenimiento
  | noAplica
  deriving DecidableEq, Repr, BEq

inductive CausalDelegacionExcepcionalArt8 where
  | ninguna
  | interesPublicoColectivoGeneral
  | insuficienciaEmpresaPublicaOMixta
  | proyectoERNCFueraPME (cumpleRequisitosMinisterio : Bool)
  deriving DecidableEq, Repr, BEq

inductive TipoUsuarioElectrico where
  | residencial
  | centroEducativoODeportivo
  | comercialOIndustrialAislado
  | granConsumidorDirectoTransmision
  | industrialConectadoDistribucion
  | consumidorReguladoOtro
  deriving DecidableEq, Repr, BEq

inductive TipoProyectoGeneracionArt15 where
  | prioritarioPME
  | iniciativaPrivadaNoPME (potenciaMW : Nat) (esERNC : Bool) (autorizacionMinisterio : Bool)
  deriving DecidableEq, Repr, BEq

inductive RegimenProyectoArt15 where
  | procesoPublicoSeleccionPME
  | despachoYPrecioPreferentes
  | despachoPreferente
  | requierePPSPorSuperar10MW
  | noAutorizado
  deriving DecidableEq, Repr, BEq

inductive DestinoFondoTerritorialArt18 where
  | proyectosDesarrolloTerritorialAreaInfluencia
  | fondoComunCTEA
  | noAplica
  deriving DecidableEq, Repr, BEq

inductive EjeCompetenciaGADArt22 where
  | transitoYTransporte
  | normasConstruccionEficiente
  | gestionDesechosSolidos
  | otroAmbitoAjeno
  deriving DecidableEq, Repr, BEq

inductive TipoCombustionVehiculo where
  | electricoPuroCeroEmisiones
  | hibridoOAutogeneracionCombustion
  | combustionInterna
  deriving DecidableEq, Repr, BEq

inductive TipoUsoVehiculo where
  | particular
  | transportePublicoUrbanoEInterparroquial
  | transporteComercial
  | otroUso
  deriving DecidableEq, Repr, BEq

inductive OrigenInfraestructuraDG4 where
  | financiadaPGEExistente
  | nuevaConcesionPrivada
  deriving DecidableEq, Repr, BEq

inductive RubroGastoPersonalDR1 where
  | vestimentaEducacionAlimentacionViviendaTurismoArte
  | saludIncluyeMascotas
  | interesesQuirografariosHipotecariosSistemaFinanciero
  | sueldosAfiliadosIESSAlDia
  | ivaOIceDeTransacciones
  deriving DecidableEq, Repr, BEq

inductive RolSujetoRemisionDR2 where
  | contribuyenteOrdinario
  | presidenteRepublica
  | asambleistaNacionalOProvincial
  | familiarAutoridad (gradoConsanguinidad : Nat) (gradoAfinidad : Nat)
  deriving DecidableEq, Repr, BEq

inductive TipoMiembroDirectorioEP where
  | titularMinisterioRamoODelegado
  | delegadoPresidenteRepublica
  | maximaAutoridadODelegadoSNP
  deriving DecidableEq, Repr, BEq

inductive DenominacionAnteriorDR5 where
  | ministerioElectricidadYEnergiaRenovable
  | arconel
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos en reglas mixtas)
-- ============================================================================

def fronteraArt8InteresPublico : FormalisationBoundary :=
  { unidadId := "art-8"
  , conceptoIndeterminado :=
      "Necesidad para satisfacer el interés público, colectivo o general y necesidades del sistema eléctrico"
  , motivoAbstencion :=
      "La calificación de excepcionalidad por interés público o insuficiencia del sistema depende de evaluación técnica y de oportunidad administrativa."
  , autoridadInterprete :=
      "Ministerio del ramo en el marco del Plan Maestro de Electrificación"
  }

def fronteraArt9PrincipiosTransmision : FormalisationBoundary :=
  { unidadId := "art-9"
  , conceptoIndeterminado :=
      "Principios de transparencia, eficiencia, continuidad, calidad y accesibilidad y condiciones de libre acceso"
  , motivoAbstencion :=
      "La ponderación operativa de continuidad, calidad y eficiencia requiere regulación técnica secundaria y pliegos tarifarios específicos."
  , autoridadInterprete :=
      "Agencia de Regulación y Control Competente y Ministerio del ramo"
  }

def fronteraArt18UtilidadRazonable : FormalisationBoundary :=
  { unidadId := "art-18"
  , conceptoIndeterminado :=
      "Reconocimiento de utilidad razonable para empresas mixtas y criterios de asignación territorial"
  , motivoAbstencion :=
      "La fijación de rentabilidad razonable y los criterios/periodos de asignación territorial se remiten a regulación y al reglamento general."
  , autoridadInterprete :=
      "Agencia de Regulación y Control Competente y Función Ejecutiva vía Reglamento"
  }

def fronteraDR1PertinenciaAmbiental : FormalisationBoundary :=
  { unidadId := "disposicion-reformatoria-primera"
  , conceptoIndeterminado :=
      "Adquisiciones no necesarias para cumplir requisitos ambientales ni como condición de licencia o ficha ambiental"
  , motivoAbstencion :=
      "El deslinde entre inversión adicional limpia y requisito obligatorio de licencia ambiental requiere dictamen técnico caso a caso."
  , autoridadInterprete :=
      "Autoridad Ambiental Competente y Servicio de Rentas Internas"
  }

def fronteraDR3IdoneidadDelegados : FormalisationBoundary :=
  { unidadId := "disposicion-reformatoria-tercera"
  , conceptoIndeterminado :=
      "Acreditación de conocimiento y experiencia de los delegados permanentes en el área de la empresa pública"
  , motivoAbstencion :=
      "La suficiencia del perfil profesional y requisitos específicos se difieren al decreto ejecutivo de creación o designación."
  , autoridadInterprete :=
      "Función Ejecutiva mediante decreto ejecutivo"
  }

def fronteraDT3AlcanceReglamentario : FormalisationBoundary :=
  { unidadId := "disposicion-transitoria-tercera"
  , conceptoIndeterminado :=
      "Alcance específico de la limitación a la exoneración ISD para la banca de capital únicamente privado"
  , motivoAbstencion :=
      "La propia norma delega al Reglamento la delimitación material de las operaciones alcanzadas durante el año de vigencia."
  , autoridadInterprete :=
      "Presidencia de la República vía Reglamento y Servicio de Rentas Internas"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2: Carácter especial, orden público y ámbito sectorial/territorial
def aplicaLeyCompetitividadArt2
    (enSectorElectrico : Bool) (_ambito : AmbitoSectorElectrico)
    (territorio : TerritorioAplicacion) : Bool :=
  enSectorElectrico &&
  match territorio with
  | .nacionalContinental => true
  | .regionInsularGalapagos => true
  | .fueraTerritorioNacional => false

-- Art. 3: Definición de alumbrado público general (num. 2) y mecanismos (nums. 18-21)
def esAlumbradoPublicoGeneralArt3 (tipo : TipoSistemaIluminacionArt3) : Bool :=
  match tipo with
  | .viaPublica => true
  | .escenarioDeportivoPublicoOComunitario => true
  | .zonaComunPropiedadHorizontal => false
  | .ornamentalOIntervenida => false

-- Art. 4: Incorporación de Empresas Estatales Extranjeras en Art. 10 LOSPEE
def participanteHabilitadoLOSPEEArt4 (p : TipoParticipanteElectrico) : Bool :=
  match p with
  | .empresaPublica => true
  | .empresaMixta _ => true
  | .empresaPrivada _ => true
  | .empresaEstatalExtranjera _ => true
  | .empresaEconomiaPopularSolidaria _ => true
  | .cenace => true

-- Art. 5: Presupuesto de la Agencia <= 1 % (100 bps) del costo del servicio eléctrico
def topeAporteAgenciaBpsArt5 : PuntosBase := ⟨100⟩

def aporteMaximoAgenciaArt5 (costoServicioElectrico : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase costoServicioElectrico.valor topeAporteAgenciaBpsArt5⟩

def aporteAgenciaCumpleTopeArt5
    (costoServicioElectrico aporte : CentavosUSD) : Bool :=
  decide (aporte.valor ≤ (aporteMaximoAgenciaArt5 costoServicioElectrico).valor)

-- Art. 6: Alcance diferenciado de control de la Agencia (públicas vs privadas)
def alcanceControlAgenciaArt6 (p : TipoParticipanteElectrico) : AlcanceControlAgenciaArt6 :=
  match p with
  | .empresaPublica => .gestionAdministrativaOperativaMantenimientoYRecursosTarifa
  | .empresaPrivada _ => .gestionOperativaYMantenimiento
  | _ => .noAplica

-- Art. 7: Prohibición absoluta a CENACE de ejercer generación, transmisión o distribución
def cenacePuedeEjercerActividadArt7 (act : ActividadElectrica) : Bool :=
  match act with
  | .operacionCENACE => true
  | .generacion => false
  | .transmision => false
  | .distribucionYComercializacion => false
  | .alumbradoPublicoGeneral => false

-- Art. 8: Delegación excepcional en servicio público y ERNC fuera del PME
def umbralMayoriaMixtaBpsArt8 : PuntosBase := ⟨5000⟩

def participacionEstatalMayoritariaArt8 (pctEstatal : PuntosBase) : Bool :=
  decide (umbralMayoriaMixtaBpsArt8.valor < pctEstatal.valor)

def puedeDelegarActividadArt8
    (p : TipoParticipanteElectrico) (causal : CausalDelegacionExcepcionalArt8) : Bool :=
  match p with
  | .empresaPublica => true
  | .empresaMixta pctEstatal => participacionEstatalMayoritariaArt8 pctEstatal
  | .empresaPrivada establecida =>
      establecida &&
      (match causal with
       | .ninguna => false
       | .interesPublicoColectivoGeneral => true
       | .insuficienciaEmpresaPublicaOMixta => true
       | .proyectoERNCFueraPME cumpleReq => cumpleReq)
  | .empresaEstatalExtranjera establecida =>
      establecida &&
      (match causal with
       | .ninguna => false
       | .interesPublicoColectivoGeneral => true
       | .insuficienciaEmpresaPublicaOMixta => true
       | .proyectoERNCFueraPME cumpleReq => cumpleReq)
  | .empresaEconomiaPopularSolidaria establecida =>
      establecida &&
      (match causal with
       | .ninguna => false
       | .interesPublicoColectivoGeneral => true
       | .insuficienciaEmpresaPublicaOMixta => true
       | .proyectoERNCFueraPME cumpleReq => cumpleReq)
  | .cenace => false

-- Art. 9: Transmisión, libre acceso, red propia a exclusivo costo y reversión gratuita
def libreAccesoTransmisionArt9 (pliegoTarifarioAprobado : Bool) : Bool :=
  pliegoTarifarioAprobado

def puedeConstruirRedPropiaTransmisionArt9
    (autorizadoMinisterio aExclusivoCosto paraPropiasNecesidades : Bool) : Bool :=
  autorizadoMinisterio && aExclusivoCosto && paraPropiasNecesidades

def revierteInfraestructuraConcesionArt9 (esConcesion plazoFinalizado : Bool) : Bool :=
  esConcesion && plazoFinalizado

-- Art. 10: Construcción de redes de distribución por clientes comerciales/industriales aislados
def puedeConstruirRedDistribucionAisladaArt10
    (u : TipoUsuarioElectrico) (aisladoDeRed aprobacionDistribuidora trasProcesoCompetitivo : Bool) : Bool :=
  match u with
  | .comercialOIndustrialAislado =>
      aisladoDeRed && aprobacionDistribuidora && trasProcesoCompetitivo
  | _ => false

def distribucionPasaAPropiedadDistribuidoraArt10 (obraCulminada : Bool) : Bool :=
  obraCulminada

-- Art. 11: Sistemas de autoabastecimiento ERNC para consumidores finales (regla derrotable)
def habilitadoAutoabastecimientoArt11
    (esConsumidorFinal usaERNC destinoExclusivoDemandaPropia respetaExclusividadComercializacion : Bool) : Bool :=
  esConsumidorFinal && usaERNC && destinoExclusivoDemandaPropia && respetaExclusividadComercializacion

-- Art. 12: Administración y liquidación por CENACE de contratos, corto plazo e internacionales
def cenaceLiquidaTransaccionArt12
    (m : MecanismoMercadoArt3) (esTransaccionInternacional : Bool) : Bool :=
  if esTransaccionInternacional then true
  else
    match m with
    | .contratoRegulado => true
    | .contratoBilateralGranConsumidor => true
    | .mercadoCortoPlazoHorario => true
    | .autoabastecimientoERNC => false

-- Art. 13: Contratos regulados proporcionales vs contratos bilaterales con grandes consumidores
def modalidadContratacionGeneradorArt13
    (p : TipoParticipanteElectrico) (m : MecanismoMercadoArt3) (proporcionalDemandaRegulada : Bool) : Bool :=
  match p with
  | .empresaPublica =>
      match m with
      | .contratoRegulado => proporcionalDemandaRegulada
      | _ => false
  | .empresaMixta _ | .empresaPrivada _ | .empresaEstatalExtranjera _ | .empresaEconomiaPopularSolidaria _ =>
      match m with
      | .contratoRegulado => proporcionalDemandaRegulada
      | .contratoBilateralGranConsumidor => true
      | _ => false
  | .cenace => false

-- Art. 14: Mercado de corto plazo y valoración al costo horario del despacho real
def esTransaccionCortoPlazoArt14
    (energiaContratadaKWh energiaRealKWh : Nat) (servicioAsociadoOSinContrato : Bool) : Bool :=
  servicioAsociadoOSinContrato || decide (energiaContratadaKWh ≠ energiaRealKWh)

def valoracionCortoPlazoHorarioArt14
    (energiaDiferenciaKWh costoHorarioCentavosPorKWh : Nat) : CentavosUSD :=
  ⟨energiaDiferenciaKWh * costoHorarioCentavosPorKWh⟩

-- Art. 15: Procesos públicos de selección, umbral 10 MW para iniciativa privada y despacho/precio preferente
def limitePotenciaIniciativaPrivadaMWArt15 : Nat := 10

def requiereProcesoPublicoArt15 (proy : TipoProyectoGeneracionArt15) : Bool :=
  match proy with
  | .prioritarioPME => true
  | .iniciativaPrivadaNoPME potenciaMW _ _ =>
      decide (limitePotenciaIniciativaPrivadaMWArt15 < potenciaMW)

def regimenIniciativaPrivadaArt15 (proy : TipoProyectoGeneracionArt15) : RegimenProyectoArt15 :=
  match proy with
  | .prioritarioPME => .procesoPublicoSeleccionPME
  | .iniciativaPrivadaNoPME potenciaMW esERNC autorizacionMinisterio =>
      if limitePotenciaIniciativaPrivadaMWArt15 < potenciaMW then .requierePPSPorSuperar10MW
      else if !autorizacionMinisterio then .noAutorizado
      else if esERNC then .despachoYPrecioPreferentes
      else .despachoPreferente

-- Art. 16: Plan Maestro de Electrificación con proyección >= 10 años e inversión pública
def proyeccionMinimaPMEAniosArt16 : Anios := ⟨10⟩

def pmeCumpleProyeccionArt16 (proyeccionAnios : Anios) : Bool :=
  decide (proyeccionMinimaPMEAniosArt16.valor ≤ proyeccionAnios.valor)

def inversionPublicaPMEAutorizadaArt16
    (cargoPGE recursosPropios aprobadoEnEstudioCostos : Bool) : Bool :=
  (cargoPGE || recursosPropios) && aprobadoEnEstudioCostos

-- Art. 17: Eliminación de la cláusula obligatoria de precios en contratos de inversión (Art. 55 LOSPEE)
def exigeClausulaPreciosContratoInversionArt17 (contratoInversionCOPCI : Bool) : Bool :=
  if contratoInversionCOPCI then false else false

-- Art. 18: Reparto de superávit (30 %) y utilidades (3 % trabajadores / 12 % territorial) y CTEA
def pctSuperavitPublicoBpsArt18 : PuntosBase := ⟨3000⟩
def pctTrabajadoresPrivadoBpsArt18 : PuntosBase := ⟨300⟩
def pctTerritorialPrivadoBpsArt18 : PuntosBase := ⟨1200⟩

def asignacionTrabajadoresGeneradorArt18
    (p : TipoParticipanteElectrico) (utilidad : CentavosUSD) : CentavosUSD :=
  match p with
  | .empresaPrivada _ | .empresaMixta _ =>
      ⟨aplicarPuntosBase utilidad.valor pctTrabajadoresPrivadoBpsArt18⟩
  | _ => ⟨0⟩

def asignacionTerritorialGeneradorArt18
    (p : TipoParticipanteElectrico) (superavitOUtilidad : CentavosUSD) : CentavosUSD :=
  match p with
  | .empresaPublica =>
      ⟨aplicarPuntosBase superavitOUtilidad.valor pctSuperavitPublicoBpsArt18⟩
  | .empresaPrivada _ | .empresaMixta _ =>
      ⟨aplicarPuntosBase superavitOUtilidad.valor pctTerritorialPrivadoBpsArt18⟩
  | _ => ⟨0⟩

def destinoFondoTerritorialArt18
    (p : TipoParticipanteElectrico) (enAmazoniaCTEA : Bool) : DestinoFondoTerritorialArt18 :=
  match p with
  | .empresaPublica | .empresaPrivada _ | .empresaMixta _ =>
      if enAmazoniaCTEA then .fondoComunCTEA
      else .proyectosDesarrolloTerritorialAreaInfluencia
  | _ => .noAplica

-- Art. 19: Alumbrado público general, servicios complementarios GAD y reversión gratuita
def puedeDelegarAlumbradoArt19
    (p : TipoParticipanteElectrico) (causal : CausalDelegacionExcepcionalArt8) : Bool :=
  puedeDelegarActividadArt8 p causal

def suministraAlumbradoComplementarioGADArt19
    (enCoordinacionGAD : Bool) : Bool :=
  enCoordinacionGAD

def revierteInfraestructuraAlumbradoArt19 (plazoDelegacionFinalizado : Bool) : Bool :=
  plazoDelegacionFinalizado

-- Art. 20: Incorporación de delegado de Secretaría Nacional de Planificación al Comité (Art. 7 num. 10 LOEE)
def totalNuevosDelegadosSNPEnComiteArt20 : Nat := 1

def integraComiteEficienciaArt20
    (esDelegadoSNP : Bool) (miembrosPrevios : Nat) : Nat :=
  if esDelegadoSNP then miembrosPrevios + totalNuevosDelegadosSNPEnComiteArt20
  else miembrosPrevios

-- Art. 21: Competencia del Comité para elaborar procedimiento de conformación y operatividad del FNIEE
def competenciaComiteProcedimientoFNIEEArt21 (esComiteNacional : Bool) : Bool :=
  esComiteNacional

-- Art. 22: Ejes territoriales a cargo de los GAD (Art. 9 inc. 1 LOEE)
def esEjeEjecucionGADArt22 (eje : EjeCompetenciaGADArt22) : Bool :=
  match eje with
  | .transitoYTransporte => true
  | .normasConstruccionEficiente => true
  | .gestionDesechosSolidos => true
  | .otroAmbitoAjeno => false

-- Art. 23: Reporte anual (cada 12 meses) de acciones de transporte 100 % eléctrico
def periodicidadReporteGADMesesArt23 : Meses := ⟨12⟩

def reporteGADTransporteEnPlazoArt23 (mesesDesdeUltimoReporte : Meses) : Bool :=
  decide (mesesDesdeUltimoReporte.valor ≤ periodicidadReporteGADMesesArt23.valor)

-- Art. 24: Infraestructura GAD desde 2024 y flota 100 % eléctrica desde 2030 en Ecuador continental
def anioInicioEstudiosGADArt24 : Nat := 2024
def anioInicioFlotaElectricaArt24 : Nat := 2030

def gadObligadoEstudiosInfraestructuraArt24 (anio : Nat) : Bool :=
  decide (anioInicioEstudiosGADArt24 ≤ anio)

def vehiculoIncorporadoCumpleArt24
    (uso : TipoUsoVehiculo) (comb : TipoCombustionVehiculo)
    (territorio : TerritorioAplicacion) (anio : Nat) : Bool :=
  if anio < anioInicioFlotaElectricaArt24 then true
  else
    match territorio with
    | .regionInsularGalapagos => true
    | .fueraTerritorioNacional => true
    | .nacionalContinental =>
        match uso with
        | .transportePublicoUrbanoEInterparroquial | .transporteComercial =>
            match comb with
            | .electricoPuroCeroEmisiones => true
            | .hibridoOAutogeneracionCombustion | .combustionInterna => false
        | .particular | .otroUso => true

-- Art. 26: Contribución FNIEE del 1 % (100 bps) del valor de matrícula para particulares de combustión
def tasaContribucionFNIEEBpsArt26 : PuntosBase := ⟨100⟩

def aplicaContribucionFNIEEArt26
    (uso : TipoUsoVehiculo) (comb : TipoCombustionVehiculo) : Bool :=
  match uso, comb with
  | .particular, .combustionInterna => true
  | .particular, .hibridoOAutogeneracionCombustion => true
  | _, _ => false

def contribucionFNIEECentavosArt26
    (uso : TipoUsoVehiculo) (comb : TipoCombustionVehiculo)
    (valorMatricula : CentavosUSD) : CentavosUSD :=
  if aplicaContribucionFNIEEArt26 uso comb then
    ⟨aplicarPuntosBase valorMatricula.valor tasaContribucionFNIEEBpsArt26⟩
  else ⟨0⟩

def puedeMatricularVehiculoArt26
    (uso : TipoUsoVehiculo) (comb : TipoCombustionVehiculo)
    (contribucionPagada : Bool) : Bool :=
  if aplicaContribucionFNIEEArt26 uso comb then contribucionPagada else true

-- Disposición General Primera: Garantía de potencia efectiva para grandes consumidores/consumos propios
def garantiaEntregaPotenciaEfectivaDG1
    (u : TipoUsuarioElectrico) (conectadoDirectoTransmisionOSubtransmision dentroPeriodoHabilitacion : Bool) : Bool :=
  match u with
  | .granConsumidorDirectoTransmision =>
      conectadoDirectoTransmisionOSubtransmision && dentroPeriodoHabilitacion
  | _ => false

-- Disposición General Segunda: Autoabastecimiento ERNC <= 75 kW, 1 medidor bidireccional, regulación <= 90 días
def topePotenciaAutoabastecimientoKW_DG2 : Nat := 75
def medidoresExigidosDG2 : Nat := 1
def plazoRegulacionAgenciaDG2 : Dias := ⟨90⟩

def beneficiarioExencionMedicionDG2 (u : TipoUsuarioElectrico) : Bool :=
  match u with
  | .residencial => true
  | .centroEducativoODeportivo => true
  | _ => false

def exentoMedidorAutoconsumoDG2
    (u : TipoUsuarioElectrico) (usaERNC : Bool) (potenciaKW medidoresInstalados : Nat) : Bool :=
  beneficiarioExencionMedicionDG2 u &&
  usaERNC &&
  decide (potenciaKW ≤ topePotenciaAutoabastecimientoKW_DG2) &&
  decide (medidoresExigidosDG2 ≤ medidoresInstalados)

def regulacionAgenciaEnPlazoDG2 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoRegulacionAgenciaDG2.valor)

-- Disposición General Tercera: Competencia ambiental bajo control de Autoridad Ambiental Nacional
def competenciaAmbientalAgenciaDG3 (sujetaAControlAutoridadAmbiental : Bool) : Bool :=
  sujetaAControlAutoridadAmbiental

-- Disposición General Cuarta: Prohibición absoluta de delegación privada de infraestructura financiada con PGE
def puedeDelegarInfraestructuraDG4
    (origen : OrigenInfraestructuraDG4) (p : TipoParticipanteElectrico) : Bool :=
  match origen with
  | .financiadaPGEExistente =>
      match p with
      | .empresaPublica => true
      | .empresaMixta pct => participacionEstatalMayoritariaArt8 pct
      | _ => false
  | .nuevaConcesionPrivada => true

-- Disposición General Quinta: Declaratoria de interés nacional (>= 50 % avance o mantenimiento)
def umbralAvanceInteresNacionalBpsDG5 : PuntosBase := ⟨5000⟩

def declarableInteresNacionalDG5
    (enConstruccion : Bool) (avance : PuntosBase) (centralEnOperacionRequiereMantenimiento : Bool) : Bool :=
  centralEnOperacionRequiereMantenimiento ||
  (enConstruccion && decide (umbralAvanceInteresNacionalBpsDG5.valor ≤ avance.valor))

-- Disposición Reformatoria Primera: LRTI (100 % deducción adicional, gastos personales, VE 0 % IVA/ICE, RIMPE)
def pctDeduccionAdicionalBpsDR1 : PuntosBase := ⟨10000⟩

def deduccionAdicionalERNC_DR1
    (depreciacionBase : CentavosUSD) (requisitoLicenciaAmbiental autorizacionCompetente : Bool) : CentavosUSD :=
  if !requisitoLicenciaAmbiental && autorizacionCompetente then
    ⟨aplicarPuntosBase depreciacionBase.valor pctDeduccionAdicionalBpsDR1⟩
  else ⟨0⟩

def gastoPersonalDeducibleIncluyeMascotaYPrestamoDR1 (rubro : RubroGastoPersonalDR1) : Bool :=
  match rubro with
  | .vestimentaEducacionAlimentacionViviendaTurismoArte => true
  | .saludIncluyeMascotas => true
  | .interesesQuirografariosHipotecariosSistemaFinanciero => true
  | .sueldosAfiliadosIESSAlDia => true
  | .ivaOIceDeTransacciones => false

def esVehiculoElectricoEstrictoDR1 (comb : TipoCombustionVehiculo) : Bool :=
  match comb with
  | .electricoPuroCeroEmisiones => true
  | .hibridoOAutogeneracionCombustion => false
  | .combustionInterna => false

def ingresosBrutosRimpePopularDR1
    (ingresosGravados descuentos devoluciones sueldosIESSAlDia : CentavosUSD) (iessAlDia : Bool) : CentavosUSD :=
  let deducibleSueldos := if iessAlDia then sueldosIESSAlDia.valor else 0
  ⟨ingresosGravados.valor - descuentos.valor - devoluciones.valor - deducibleSueldos⟩

-- Disposición Reformatoria Segunda: Remisión tributaria SRI (obligaciones <= 2023-12-31 pagadas <= 2024-07-31)
def fechaLimiteGeneracionObligacionDR2 : FechaCalendario := { anio := 2023, mes := 12, dia := 31 }
def fechaLimitePagoRemisionDR2 : FechaCalendario := { anio := 2024, mes := 7, dia := 31 }
def gradoMaxConsanguinidadDR2 : Nat := 4
def gradoMaxAfinidadDR2 : Nat := 2
def ejercicioExcluidoIR_DR2 : Nat := 2023
def pctRemisionInteresesMultasBpsDR2 : PuntosBase := ⟨10000⟩

def sujetoExcluidoRemisionDR2 (suj : RolSujetoRemisionDR2) : Bool :=
  match suj with
  | .contribuyenteOrdinario => false
  | .presidenteRepublica => true
  | .asambleistaNacionalOProvincial => true
  | .familiarAutoridad gCons gAfin =>
      decide (gCons ≤ gradoMaxConsanguinidadDR2) || decide (gAfin ≤ gradoMaxAfinidadDR2)

def procedeRemisionTributariaDR2
    (suj : RolSujetoRemisionDR2) (fechaGeneracion fechaPago : FechaCalendario) (ejercicioIR : Nat) : Bool :=
  !(sujetoExcluidoRemisionDR2 suj) &&
  decide (ejercicioIR ≠ ejercicioExcluidoIR_DR2) &&
  fechaLe fechaGeneracion fechaLimiteGeneracionObligacionDR2 &&
  fechaLe fechaPago fechaLimitePagoRemisionDR2

def montoRemitidoInteresesMultasDR2
    (procede : Bool) (interesesMultasRecargos : CentavosUSD) : CentavosUSD :=
  if procede then ⟨aplicarPuntosBase interesesMultasRecargos.valor pctRemisionInteresesMultasBpsDR2⟩
  else ⟨0⟩

-- Disposición Reformatoria Tercera: Directorio de empresas públicas Función Ejecutiva (3 miembros)
def totalMiembrosDirectorioEP_DR3 : Nat := 3

def presideDirectorioEP_DR3 (m : TipoMiembroDirectorioEP) : Bool :=
  match m with
  | .titularMinisterioRamoODelegado => true
  | .delegadoPresidenteRepublica => false
  | .maximaAutoridadODelegadoSNP => false

def directorioEPValidoDR3 (integrantes : List TipoMiembroDirectorioEP) : Bool :=
  decide (integrantes.length == totalMiembrosDirectorioEP_DR3) &&
  integrantes.contains .titularMinisterioRamoODelegado &&
  integrantes.contains .delegadoPresidenteRepublica &&
  integrantes.contains .maximaAutoridadODelegadoSNP

-- Disposición Reformatoria Cuarta: Definición de Zona Franca (COPCI Art. 34)
def esZonaFrancaValidaDR4
    (areaDelimitadaEnTerritorioNacional sujetaARegimenEspecial : Bool) : Bool :=
  areaDelimitadaEnTerritorioNacional && sujetaARegimenEspecial

-- Disposición Reformatoria Quinta: Sustitución de denominaciones en el ordenamiento jurídico
def normalizarAutoridadDR5 : DenominacionAnteriorDR5 → String
  | .ministerioElectricidadYEnergiaRenovable => "Ministerio del ramo"
  | .arconel => "Agencia de Regulación y Control Competente"

-- Disposición Reformatoria Sexta: DT 71ª LOTTTSV (10º año comercial, carga no interconectada GAD <= 2029)
def decimoAnioReposicionDR6 : Nat := 10
def anioLimiteInfraestructuraGAD_DR6 : Nat := 2029

def exigeRenovacionVehiculoComercialDR6
    (aniosDesdeVigencia : Nat) (infraestructuraGarantizada : Bool) : Bool :=
  decide (decimoAnioReposicionDR6 ≤ aniosDesdeVigencia) && infraestructuraGarantizada

def gadCumplePlazoCargaNoInterconectadaDR6 (anioImplementacion : Nat) : Bool :=
  decide (anioImplementacion ≤ anioLimiteInfraestructuraGAD_DR6)

-- Disposición Transitoria Primera: Condonación eléctrica hasta 2024-06-30 y terremoto 2016-04-16
def fechaLimitePagoCapitalDT1 : FechaCalendario := { anio := 2024, mes := 6, dia := 30 }
def fechaInicioTerremotoDT1 : FechaCalendario := { anio := 2016, mes := 4, dia := 16 }
def pctCondonacionDT1 : PuntosBase := ⟨10000⟩

def condonacionInteresesElectricosDT1
    (esClienteIndustrial capitalPagadoTotalmente : Bool) (fechaPago : FechaCalendario)
    (interesesPendientes : CentavosUSD) : CentavosUSD :=
  if !esClienteIndustrial && capitalPagadoTotalmente && fechaLe fechaPago fechaLimitePagoCapitalDT1 then
    ⟨aplicarPuntosBase interesesPendientes.valor pctCondonacionDT1⟩
  else ⟨0⟩

def condonacionTerremotoManabiEsmeraldasDT1
    (esManabiOEsmeraldas enEstadoExcepcionTerremoto esClienteIndustrial : Bool)
    (fechaObligacion : FechaCalendario) (capitalYAccesorios : CentavosUSD) : CentavosUSD :=
  if esManabiOEsmeraldas && enEstadoExcepcionTerremoto && !esClienteIndustrial &&
     fechaLe fechaInicioTerremotoDT1 fechaObligacion then
    ⟨aplicarPuntosBase capitalYAccesorios.valor pctCondonacionDT1⟩
  else ⟨0⟩

-- Disposición Transitoria Segunda: Tarifa arancelaria 0 % COMEX para maquinaria agrícola limpia en <= 120 días
def plazoCOMEXMaquinariaLimpiaDT2 : Dias := ⟨120⟩

def arancelMaquinariaAgricolaLimpiaDT2 (usaEnergiaLimpia : Bool) : Option PuntosBase :=
  if usaEnergiaLimpia then some ⟨0⟩ else none

def comexCumplePlazoDT2 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoCOMEXMaquinariaLimpiaDT2.valor)

-- Disposición Transitoria Tercera: Suspensión por 1 año de exoneración ISD a banca únicamente privada
def plazoSuspensionISDBancaPrivadaAniosDT3 : Anios := ⟨1⟩

def bancaPrivadaExoneradaISD_DT3
    (unicamenteCapitalPrivado : Bool) (aniosDesdePublicacion : Anios) : Bool :=
  if !unicamenteCapitalPrivado then true
  else decide (plazoSuspensionISDBancaPrivadaAniosDT3.valor ≤ aniosDesdePublicacion.valor)

-- Disposición Transitoria Cuarta: Reglamento por el Presidente en plazo de 30 días
def plazoReglamentoPresidenteDT4 : Dias := ⟨30⟩

def reglamentoEnPlazoDT4 (diasDesdePublicacionRO : Dias) : Bool :=
  decide (diasDesdePublicacionRO.valor ≤ plazoReglamentoPresidenteDT4.valor)

-- Disposición Final Única: Vigencia desde publicación en R.O. (11-01-2024)
def fechaPublicacionRO_DFU : FechaCalendario := { anio := 2024, mes := 1, dia := 11 }

def leyVigenteEnFechaDFU (publicadaEnRO : Bool) (fecha : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionRO_DFU fecha

-- ============================================================================
-- 5. Clasificación exhaustiva 42/42
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: promover soluciones económicas y de generación de energía para superar la crisis energética."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Carácter especial de orden público y ámbito de aplicación nacional sobre el sector eléctrico público y privado."
    , funcionesAsociadas := ["aplicaLeyCompetitividadArt2"] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Reforma Art. 3 LOSPEE: alumbrado público general (num. 2), contratos regulados, SGDA, mercado de corto plazo y generación distribuida."
    , funcionesAsociadas := ["esAlumbradoPublicoGeneralArt3", "TipoSistemaIluminacionArt3", "MecanismoMercadoArt3"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Reforma Art. 10 LOSPEE: incorpora el literal f) Empresas Estatales Extranjeras al elenco de participantes."
    , funcionesAsociadas := ["participanteHabilitadoLOSPEEArt4", "TipoParticipanteElectrico"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 14 LOSPEE: financiamiento de la Agencia con tope máximo del 1 % del costo del servicio eléctrico."
    , funcionesAsociadas := ["topeAporteAgenciaBpsArt5", "aporteMaximoAgenciaArt5", "aporteAgenciaCumpleTopeArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 15 LOSPEE: control administrativo/operativo/mantenimiento y tarifario en públicas vs operativo/mantenimiento en privadas."
    , funcionesAsociadas := ["alcanceControlAgenciaArt6", "AlcanceControlAgenciaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 20 LOSPEE: prohibición al CENACE de ejercer generación, transmisión, distribución o comercialización."
    , funcionesAsociadas := ["cenacePuedeEjercerActividadArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_mixta
    , resumen := "Sustituye Art. 25 LOSPEE: delegación a mixtas (> 50 % estatal), privadas, estatales extranjeras y EPS establecidas en Ecuador."
    , funcionesAsociadas := ["participacionEstatalMayoritariaArt8", "puedeDelegarActividadArt8", "fronteraArt8InteresPublico"] }
  , { unidadId := "art-9"
    , categoria := .regla_mixta
    , resumen := "Sustituye Art. 42 LOSPEE: transmisión estatal, concesión excepcional, libre acceso, red propia a costo y reversión sin costo."
    , funcionesAsociadas := ["libreAccesoTransmisionArt9", "puedeConstruirRedPropiaTransmisionArt9", "revierteInfraestructuraConcesionArt9", "fronteraArt9PrincipiosTransmision"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 43 LOSPEE: construcción de redes de distribución por clientes comerciales/industriales aislados y transferencia a distribuidora."
    , funcionesAsociadas := ["puedeConstruirRedDistribucionAisladaArt10", "distribucionPasaAPropiedadDistribuidoraArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_derrotable
    , resumen := "Agrega Art. innumerado tras Art. 44 LOSPEE: autoabastecimiento con ERNC sujeto a exclusividad de comercialización."
    , funcionesAsociadas := ["habilitadoAutoabastecimientoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 46 LOSPEE: liquidación por CENACE de contratos, transacciones de corto plazo e internacionales."
    , funcionesAsociadas := ["cenaceLiquidaTransaccionArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 50 LOSPEE: contratos regulados proporcionales obligatorios y contratos bilaterales para generadores no públicos."
    , funcionesAsociadas := ["modalidadContratacionGeneradorArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 51 LOSPEE: definición de transacciones de corto plazo y valoración al costo horario del despacho real."
    , funcionesAsociadas := ["esTransaccionCortoPlazoArt14", "valoracionCortoPlazoHorarioArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 52 LOSPEE: procesos públicos de selección, umbral de 10 MW para iniciativa privada, despacho y precio preferente ERNC."
    , funcionesAsociadas := ["limitePotenciaIniciativaPrivadaMWArt15", "requiereProcesoPublicoArt15", "regimenIniciativaPrivadaArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 53 LOSPEE: PME elaborado por el Ministerio del ramo con proyección mínima de 10 años."
    , funcionesAsociadas := ["proyeccionMinimaPMEAniosArt16", "pmeCumpleProyeccionArt16", "inversionPublicaPMEAutorizadaArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Elimina el inciso final del Art. 55 LOSPEE suprimiendo la cláusula obligatoria de precios en contratos de inversión."
    , funcionesAsociadas := ["exigeClausulaPreciosContratoInversionArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_mixta
    , resumen := "Sustituye Art. 56 LOSPEE: costos de servicio, 30 % superávit público, 3 % trabajadores + 12 % desarrollo territorial (o CTEA) y utilidad razonable."
    , funcionesAsociadas := ["asignacionTrabajadoresGeneradorArt18", "asignacionTerritorialGeneradorArt18", "destinoFondoTerritorialArt18", "fronteraArt18UtilidadRazonable"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Sustituye inc. 2 Art. 62 LOSPEE: alumbrado público general, delegación excepcional, servicios GAD y reversión gratuita."
    , funcionesAsociadas := ["puedeDelegarAlumbradoArt19", "suministraAlumbradoComplementarioGADArt19", "revierteInfraestructuraAlumbradoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 7 LOEE: integra un delegado de la Secretaría Nacional de Planificación al Comité Nacional."
    , funcionesAsociadas := ["integraComiteEficienciaArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 8 LOEE: atribuye al Comité elaborar el procedimiento para conformación y operatividad del FNIEE."
    , funcionesAsociadas := ["competenciaComiteProcedimientoFNIEEArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 9 inc. 1 LOEE: responsabilidades de los GAD en tránsito/transporte, construcción eficiente y desechos sólidos."
    , funcionesAsociadas := ["esEjeEjecucionGADArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 9 inc. 3 LOEE: deber de reporte anual de los GAD sobre transporte 100 % eléctrico y cero emisiones."
    , funcionesAsociadas := ["periodicidadReporteGADMesesArt23", "reporteGADTransporteEnPlazoArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_derrotable
    , resumen := "Reforma Art. 14 LOEE: infraestructura GAD desde 2024 y flota 100 % eléctrica desde 2030 en Ecuador continental, con excepción evaluable en Galápagos."
    , funcionesAsociadas := ["gadObligadoEstudiosInfraestructuraArt24", "vehiculoIncorporadoCumpleArt24"] }
  , { unidadId := "art-25"
    , categoria := .estandar_abierto
        { unidadId := "art-25"
        , conceptoIndeterminado := "Priorización de generación eléctrica con fracción orgánica de desechos sólidos (biomasa) en planificación descentralizada"
        , motivoAbstencion := "Estándar programático de prioridad en planificación territorial sin métrica ni umbral cuantitativo."
        , autoridadInterprete := "Gobiernos Autónomos Descentralizados y Ministerio Rector de la Eficiencia Energética" }
    , resumen := "Priorización cualitativa de biomasa de desechos sólidos en planificación pública descentralizada."
    , funcionesAsociadas := [] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 21 LOEE: creación del FNIEE y contribución obligatoria del 1 % sobre matrícula para vehículos particulares de combustión interna."
    , funcionesAsociadas := ["aplicaContribucionFNIEEArt26", "contribucionFNIEECentavosArt26", "puedeMatricularVehiculoArt26"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Garantía de entrega de potencia efectiva a grandes consumidores/consumos propios conectados directo a transmisión o subtransmisión."
    , funcionesAsociadas := ["garantiaEntregaPotenciaEfectivaDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Autoabastecimiento ERNC hasta 75 kW para residenciales/educativos/deportivos: 1 medidor bidireccional, exención autoconsumo y regulación en 90 días."
    , funcionesAsociadas := ["beneficiarioExencionMedicionDG2", "exentoMedidorAutoconsumoDG2", "regulacionAgenciaEnPlazoDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Ejercicio de competencias ambientales de la Agencia bajo control y seguimiento de la Autoridad Ambiental Nacional."
    , funcionesAsociadas := ["competenciaAmbientalAgenciaDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Prohibición de delegación privada de infraestructura existente financiada con el Presupuesto General del Estado."
    , funcionesAsociadas := ["puedeDelegarInfraestructuraDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Declaratoria de interés nacional a proyectos en construcción con al menos 50 % de avance o centrales existentes que requieran mantenimiento."
    , funcionesAsociadas := ["declarableInteresNacionalDG5"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_mixta
    , resumen := "Reformas a la LRTI: 100 % deducción adicional ERNC, gastos personales (mascotas/préstamos), VE estricto 0 % IVA/ICE y base RIMPE."
    , funcionesAsociadas := ["deduccionAdicionalERNC_DR1", "gastoPersonalDeducibleIncluyeMascotaYPrestamoDR1", "esVehiculoElectricoEstrictoDR1", "ingresosBrutosRimpePopularDR1", "fronteraDR1PertinenciaAmbiental"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_derrotable
    , resumen := "Remisión tributaria SRI 100 % intereses/multas/recargos (generadas hasta 31-12-2023, pagadas hasta 31-07-2024), salvo autoridades, familiares (4°/2°) e IR 2023."
    , funcionesAsociadas := ["sujetoExcluidoRemisionDR2", "procedeRemisionTributariaDR2", "montoRemitidoInteresesMultasDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_mixta
    , resumen := "Reforma Art. 7 lit. a) LOEP: directorio tripartito de empresas públicas ejecutivas y exigencia abierta de conocimiento y experiencia."
    , funcionesAsociadas := ["presideDirectorioEP_DR3", "directorioEPValidoDR3", "fronteraDR3IdoneidadDelegados"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .definicion
    , resumen := "Reforma Art. 34 COPCI: definición legal de Zona Franca y regímenes especiales aplicables."
    , funcionesAsociadas := ["esZonaFrancaValidaDR4"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .definicion
    , resumen := "Sustitución terminológica general de MEER por Ministerio del ramo y ARCONEL por Agencia de Regulación y Control Competente."
    , funcionesAsociadas := ["normalizarAutoridadDR5"] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .regla_derrotable
    , resumen := "Reforma DT 71ª LOTTTSV: reposición eléctrica comercial desde el 10° año condicionada a infraestructura y plazo GAD hasta 2029."
    , funcionesAsociadas := ["exigeRenovacionVehiculoComercialDR6", "gadCumplePlazoCargaNoInterconectadaDR6"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Condonación 100 % intereses eléctricos pagando capital hasta 30-06-2024 y condonación de oficio terremoto 16-04-2016 (Manabí/Esmeraldas), salvo industriales."
    , funcionesAsociadas := ["condonacionInteresesElectricosDT1", "condonacionTerremotoManabiEsmeraldasDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Deber del COMEX de fijar arancel 0 % para maquinaria agrícola con energía limpia en plazo máximo de 120 días."
    , funcionesAsociadas := ["arancelMaquinariaAgricolaLimpiaDT2", "comexCumplePlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_mixta
    , resumen := "Limitación por 1 año de exoneración ISD (Art. 159 nums. 3 y 8 LRET) para banca únicamente privada, con alcance diferido al Reglamento."
    , funcionesAsociadas := ["bancaPrivadaExoneradaISD_DT3", "fronteraDT3AlcanceReglamentario"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 30 días para que el Presidente de la República dicte el Reglamento General desde la publicación en el R.O."
    , funcionesAsociadas := ["reglamentoEnPlazoDT4"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia inmediata de la Ley a partir de su publicación en el Registro Oficial (11-01-2024)."
    , funcionesAsociadas := ["leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos (thm_*)
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_aporte_agencia_art5_acotado :
    ∀ (costo : CentavosUSD) (bps : PuntosBase),
      bps.valor ≤ 100 →
      aplicarPuntosBase costo.valor bps ≤ (aporteMaximoAgenciaArt5 costo).valor := by
  intro costo bps hbps
  unfold aporteMaximoAgenciaArt5 topeAporteAgenciaBpsArt5 aplicarPuntosBase
  dsimp
  exact Nat.div_le_div_right (Nat.mul_le_mul_left costo.valor hbps)

theorem thm_cenace_incompatibilidad_absoluta_art7 :
    ∀ (act : ActividadElectrica),
      act ≠ .operacionCENACE →
      cenacePuedeEjercerActividadArt7 act = false := by
  intro act h
  cases act with
  | operacionCENACE => exact False.elim (h rfl)
  | generacion => rfl
  | transmision => rfl
  | distribucionYComercializacion => rfl
  | alumbradoPublicoGeneral => rfl

theorem thm_iniciativa_privada_supera_10mw_exige_pps_art15 :
    ∀ (pot : Nat) (ernc auth : Bool),
      10 < pot →
      requiereProcesoPublicoArt15 (.iniciativaPrivadaNoPME pot ernc auth) = true := by
  intro pot ernc auth hpot
  unfold requiereProcesoPublicoArt15 limitePotenciaIniciativaPrivadaMWArt15
  simp only [decide_eq_true_eq]
  exact hpot

theorem thm_ernc_hasta_10mw_autorizada_preferente_art15 :
    ∀ (pot : Nat),
      pot ≤ 10 →
      regimenIniciativaPrivadaArt15 (.iniciativaPrivadaNoPME pot true true) =
        .despachoYPrecioPreferentes := by
  intro pot hpot
  unfold regimenIniciativaPrivadaArt15 limitePotenciaIniciativaPrivadaMWArt15
  have hnot : ¬ (10 < pot) := by omega
  simp [hnot]

theorem thm_distribucion_utilidades_generador_acotada_art18 :
    ∀ (u : CentavosUSD) (est : Bool),
      (asignacionTrabajadoresGeneradorArt18 (.empresaPrivada est) u).valor +
      (asignacionTerritorialGeneradorArt18 (.empresaPrivada est) u).valor ≤ u.valor := by
  intro u est
  unfold asignacionTrabajadoresGeneradorArt18 asignacionTerritorialGeneradorArt18
  unfold pctTrabajadoresPrivadoBpsArt18 pctTerritorialPrivadoBpsArt18 aplicarPuntosBase
  dsimp
  have h1 : (u.valor * 300 / 10000) * 10000 ≤ u.valor * 300 :=
    Nat.div_mul_le_self _ 10000
  have h2 : (u.valor * 1200 / 10000) * 10000 ≤ u.valor * 1200 :=
    Nat.div_mul_le_self _ 10000
  omega

theorem thm_superavit_publico_acotado_art18 :
    ∀ (s : CentavosUSD),
      (asignacionTerritorialGeneradorArt18 .empresaPublica s).valor ≤ s.valor := by
  intro s
  unfold asignacionTerritorialGeneradorArt18 pctSuperavitPublicoBpsArt18 aplicarPuntosBase
  dsimp
  have h1 : (s.valor * 3000 / 10000) * 10000 ≤ s.valor * 3000 :=
    Nat.div_mul_le_self _ 10000
  omega

theorem thm_vehiculo_no_electrico_puro_excluido_dr1 :
    ∀ (comb : TipoCombustionVehiculo),
      comb ≠ .electricoPuroCeroEmisiones →
      esVehiculoElectricoEstrictoDR1 comb = false := by
  intro comb h
  cases comb with
  | electricoPuroCeroEmisiones => exact False.elim (h rfl)
  | hibridoOAutogeneracionCombustion => rfl
  | combustionInterna => rfl

theorem thm_autoridades_e_ir2023_excluidos_remision_dr2 :
    ∀ (suj : RolSujetoRemisionDR2) (fGen fPago : FechaCalendario) (ej : Nat),
      (suj = .presidenteRepublica ∨ suj = .asambleistaNacionalOProvincial ∨ ej = 2023) →
      procedeRemisionTributariaDR2 suj fGen fPago ej = false := by
  intro suj fGen fPago ej h
  unfold procedeRemisionTributariaDR2 sujetoExcluidoRemisionDR2 ejercicioExcluidoIR_DR2
  rcases h with rfl | rfl | rfl <;> simp

theorem thm_infraestructura_pge_prohibida_privada_dg4 :
    ∀ (est : Bool),
      puedeDelegarInfraestructuraDG4 .financiadaPGEExistente (.empresaPrivada est) = false := by
  intro est
  rfl

/-- Anomalía / tensión normativa formalizada (Art. 24 vs Disposición Reformatoria Sexta):
    desde el año 2030, el Art. 24 prohíbe incondicionalmente incorporar vehículos comerciales de
    combustión interna en Ecuador continental, mientras la DT 71ª LOTTTSV (DR6) exime la renovación
    eléctrica comercial si no existe infraestructura garantizada. -/
theorem thm_tension_vehicular_art24_vs_dr6 :
    ∀ (anio : Nat),
      2030 ≤ anio →
      vehiculoIncorporadoCumpleArt24 .transporteComercial .combustionInterna .nacionalContinental anio = false ∧
      exigeRenovacionVehiculoComercialDR6 (anio - 2024) false = false := by
  intro anio hanio
  unfold vehiculoIncorporadoCumpleArt24 anioInicioFlotaElectricaArt24 exigeRenovacionVehiculoComercialDR6
  have hnot : ¬ (anio < 2030) := by omega
  simp [hnot]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, Art. 3, Art. 4
    aplicaLeyCompetitividadArt2 true .publico .nacionalContinental = true ∧
    aplicaLeyCompetitividadArt2 true .privado .fueraTerritorioNacional = false ∧
    esAlumbradoPublicoGeneralArt3 .escenarioDeportivoPublicoOComunitario = true ∧
    esAlumbradoPublicoGeneralArt3 .zonaComunPropiedadHorizontal = false ∧
    participanteHabilitadoLOSPEEArt4 (.empresaEstatalExtranjera true) = true ∧
    -- Art. 5 (tope 1 % = 100 bps: 99, 100, 101)
    aporteMaximoAgenciaArt5 ⟨10000⟩ = ⟨100⟩ ∧
    aporteAgenciaCumpleTopeArt5 ⟨10000⟩ ⟨99⟩ = true ∧
    aporteAgenciaCumpleTopeArt5 ⟨10000⟩ ⟨100⟩ = true ∧
    aporteAgenciaCumpleTopeArt5 ⟨10000⟩ ⟨101⟩ = false ∧
    -- Art. 6 y Art. 7
    alcanceControlAgenciaArt6 .empresaPublica = .gestionAdministrativaOperativaMantenimientoYRecursosTarifa ∧
    alcanceControlAgenciaArt6 (.empresaPrivada true) = .gestionOperativaYMantenimiento ∧
    cenacePuedeEjercerActividadArt7 .operacionCENACE = true ∧
    cenacePuedeEjercerActividadArt7 .generacion = false ∧
    -- Art. 8 (mayoría mixta > 5000 bps: 4999, 5000, 5001)
    participacionEstatalMayoritariaArt8 ⟨4999⟩ = false ∧
    participacionEstatalMayoritariaArt8 ⟨5000⟩ = false ∧
    participacionEstatalMayoritariaArt8 ⟨5001⟩ = true ∧
    puedeDelegarActividadArt8 (.empresaMixta ⟨5000⟩) .ninguna = false ∧
    puedeDelegarActividadArt8 (.empresaMixta ⟨5001⟩) .ninguna = true ∧
    puedeDelegarActividadArt8 (.empresaEstatalExtranjera true) .interesPublicoColectivoGeneral = true ∧
    -- Art. 9, Art. 10, Art. 11, Art. 12, Art. 13, Art. 14
    libreAccesoTransmisionArt9 true = true ∧
    puedeConstruirRedPropiaTransmisionArt9 true true true = true ∧
    revierteInfraestructuraConcesionArt9 true true = true ∧
    puedeConstruirRedDistribucionAisladaArt10 .comercialOIndustrialAislado true true true = true ∧
    distribucionPasaAPropiedadDistribuidoraArt10 true = true ∧
    habilitadoAutoabastecimientoArt11 true true true true = true ∧
    cenaceLiquidaTransaccionArt12 .mercadoCortoPlazoHorario false = true ∧
    cenaceLiquidaTransaccionArt12 .autoabastecimientoERNC false = false ∧
    modalidadContratacionGeneradorArt13 .empresaPublica .contratoRegulado true = true ∧
    modalidadContratacionGeneradorArt13 .empresaPublica .contratoBilateralGranConsumidor true = false ∧
    esTransaccionCortoPlazoArt14 100 110 false = true ∧
    valoracionCortoPlazoHorarioArt14 10 9 = ⟨90⟩ := by
  decide

example :
    -- Art. 15 (umbral 10 MW: 9, 10, 11)
    requiereProcesoPublicoArt15 (.iniciativaPrivadaNoPME 9 true true) = false ∧
    requiereProcesoPublicoArt15 (.iniciativaPrivadaNoPME 10 true true) = false ∧
    requiereProcesoPublicoArt15 (.iniciativaPrivadaNoPME 11 true true) = true ∧
    regimenIniciativaPrivadaArt15 (.iniciativaPrivadaNoPME 10 true true) = .despachoYPrecioPreferentes ∧
    regimenIniciativaPrivadaArt15 (.iniciativaPrivadaNoPME 10 false true) = .despachoPreferente ∧
    regimenIniciativaPrivadaArt15 (.iniciativaPrivadaNoPME 11 true true) = .requierePPSPorSuperar10MW ∧
    -- Art. 16 (proyección PME >= 10 años: 9, 10, 11) y Art. 17
    pmeCumpleProyeccionArt16 ⟨9⟩ = false ∧
    pmeCumpleProyeccionArt16 ⟨10⟩ = true ∧
    pmeCumpleProyeccionArt16 ⟨11⟩ = true ∧
    inversionPublicaPMEAutorizadaArt16 true false true = true ∧
    exigeClausulaPreciosContratoInversionArt17 true = false ∧
    -- Art. 18 (3000 bps público, 300 bps trabajadores, 1200 bps territorial) y Art. 19
    asignacionTerritorialGeneradorArt18 .empresaPublica ⟨10000⟩ = ⟨3000⟩ ∧
    asignacionTrabajadoresGeneradorArt18 (.empresaPrivada true) ⟨10000⟩ = ⟨300⟩ ∧
    asignacionTerritorialGeneradorArt18 (.empresaPrivada true) ⟨10000⟩ = ⟨1200⟩ ∧
    destinoFondoTerritorialArt18 .empresaPublica true = .fondoComunCTEA ∧
    puedeDelegarAlumbradoArt19 (.empresaPrivada true) .insuficienciaEmpresaPublicaOMixta = true ∧
    suministraAlumbradoComplementarioGADArt19 true = true ∧
    revierteInfraestructuraAlumbradoArt19 true = true ∧
    -- Art. 20, Art. 21, Art. 22, Art. 23 (11, 12, 13 meses)
    integraComiteEficienciaArt20 true 9 = 10 ∧
    competenciaComiteProcedimientoFNIEEArt21 true = true ∧
    esEjeEjecucionGADArt22 .gestionDesechosSolidos = true ∧
    reporteGADTransporteEnPlazoArt23 ⟨11⟩ = true ∧
    reporteGADTransporteEnPlazoArt23 ⟨12⟩ = true ∧
    reporteGADTransporteEnPlazoArt23 ⟨13⟩ = false ∧
    -- Art. 24 (2023/2024/2025 y 2029/2030/2031) y Art. 26 (100 bps)
    gadObligadoEstudiosInfraestructuraArt24 2023 = false ∧
    gadObligadoEstudiosInfraestructuraArt24 2024 = true ∧
    gadObligadoEstudiosInfraestructuraArt24 2025 = true ∧
    vehiculoIncorporadoCumpleArt24 .transportePublicoUrbanoEInterparroquial .combustionInterna .nacionalContinental 2029 = true ∧
    vehiculoIncorporadoCumpleArt24 .transportePublicoUrbanoEInterparroquial .combustionInterna .nacionalContinental 2030 = false ∧
    vehiculoIncorporadoCumpleArt24 .transportePublicoUrbanoEInterparroquial .combustionInterna .regionInsularGalapagos 2030 = true ∧
    contribucionFNIEECentavosArt26 .particular .combustionInterna ⟨10000⟩ = ⟨100⟩ ∧
    contribucionFNIEECentavosArt26 .particular .electricoPuroCeroEmisiones ⟨10000⟩ = ⟨0⟩ ∧
    puedeMatricularVehiculoArt26 .particular .combustionInterna false = false := by
  decide

example :
    -- DG1, DG2 (74/75/76 kW, 0/1/2 medidores, 89/90/91 días), DG3, DG4, DG5 (4999/5000/5001 bps)
    garantiaEntregaPotenciaEfectivaDG1 .granConsumidorDirectoTransmision true true = true ∧
    exentoMedidorAutoconsumoDG2 .residencial true 74 1 = true ∧
    exentoMedidorAutoconsumoDG2 .residencial true 75 1 = true ∧
    exentoMedidorAutoconsumoDG2 .residencial true 76 1 = false ∧
    exentoMedidorAutoconsumoDG2 .residencial true 75 0 = false ∧
    exentoMedidorAutoconsumoDG2 .residencial true 75 2 = true ∧
    regulacionAgenciaEnPlazoDG2 ⟨89⟩ = true ∧
    regulacionAgenciaEnPlazoDG2 ⟨90⟩ = true ∧
    regulacionAgenciaEnPlazoDG2 ⟨91⟩ = false ∧
    competenciaAmbientalAgenciaDG3 true = true ∧
    puedeDelegarInfraestructuraDG4 .financiadaPGEExistente .empresaPublica = true ∧
    puedeDelegarInfraestructuraDG4 .financiadaPGEExistente (.empresaMixta ⟨5001⟩) = true ∧
    puedeDelegarInfraestructuraDG4 .financiadaPGEExistente (.empresaPrivada true) = false ∧
    declarableInteresNacionalDG5 true ⟨4999⟩ false = false ∧
    declarableInteresNacionalDG5 true ⟨5000⟩ false = true ∧
    declarableInteresNacionalDG5 true ⟨5001⟩ false = true ∧
    -- DR1 (10000 bps), DR2 (grados 3/4/5 y 1/2/3, año 2022/2023/2024, fechas), DR3 (2/3/4), DR4, DR5
    deduccionAdicionalERNC_DR1 ⟨10000⟩ false true = ⟨10000⟩ ∧
    gastoPersonalDeducibleIncluyeMascotaYPrestamoDR1 .saludIncluyeMascotas = true ∧
    gastoPersonalDeducibleIncluyeMascotaYPrestamoDR1 .ivaOIceDeTransacciones = false ∧
    esVehiculoElectricoEstrictoDR1 .hibridoOAutogeneracionCombustion = false ∧
    ingresosBrutosRimpePopularDR1 ⟨10000⟩ ⟨500⟩ ⟨500⟩ ⟨2000⟩ true = ⟨7000⟩ ∧
    sujetoExcluidoRemisionDR2 (.familiarAutoridad 4 3) = true ∧
    sujetoExcluidoRemisionDR2 (.familiarAutoridad 5 2) = true ∧
    sujetoExcluidoRemisionDR2 (.familiarAutoridad 5 3) = false ∧
    procedeRemisionTributariaDR2 .contribuyenteOrdinario ⟨2023, 12, 31⟩ ⟨2024, 7, 31⟩ 2022 = true ∧
    procedeRemisionTributariaDR2 .contribuyenteOrdinario ⟨2023, 12, 31⟩ ⟨2024, 7, 31⟩ 2023 = false ∧
    procedeRemisionTributariaDR2 .contribuyenteOrdinario ⟨2023, 12, 32⟩ ⟨2024, 7, 31⟩ 2022 = false ∧
    procedeRemisionTributariaDR2 .contribuyenteOrdinario ⟨2024, 1, 1⟩ ⟨2024, 7, 31⟩ 2022 = false ∧
    procedeRemisionTributariaDR2 .contribuyenteOrdinario ⟨2023, 12, 31⟩ ⟨2024, 7, 32⟩ 2022 = false ∧
    procedeRemisionTributariaDR2 .contribuyenteOrdinario ⟨2023, 12, 31⟩ ⟨2024, 8, 1⟩ 2022 = false ∧
    montoRemitidoInteresesMultasDR2 true ⟨10000⟩ = ⟨10000⟩ ∧
    presideDirectorioEP_DR3 .titularMinisterioRamoODelegado = true ∧
    directorioEPValidoDR3 [.titularMinisterioRamoODelegado, .delegadoPresidenteRepublica] = false ∧
    directorioEPValidoDR3 [.titularMinisterioRamoODelegado, .delegadoPresidenteRepublica, .maximaAutoridadODelegadoSNP] = true ∧
    esZonaFrancaValidaDR4 true true = true ∧
    normalizarAutoridadDR5 .arconel = "Agencia de Regulación y Control Competente" ∧
    -- DR6 (9/10/11 años, 2028/2029/2030), DT1, DT2 (119/120/121), DT3 (0/1/2), DT4 (29/30/31), DFU
    exigeRenovacionVehiculoComercialDR6 9 true = false ∧
    exigeRenovacionVehiculoComercialDR6 10 true = true ∧
    exigeRenovacionVehiculoComercialDR6 11 true = true ∧
    gadCumplePlazoCargaNoInterconectadaDR6 2028 = true ∧
    gadCumplePlazoCargaNoInterconectadaDR6 2029 = true ∧
    gadCumplePlazoCargaNoInterconectadaDR6 2030 = false ∧
    condonacionInteresesElectricosDT1 false true ⟨2024, 6, 30⟩ ⟨10000⟩ = ⟨10000⟩ ∧
    condonacionInteresesElectricosDT1 false true ⟨2024, 6, 31⟩ ⟨10000⟩ = ⟨0⟩ ∧
    condonacionInteresesElectricosDT1 false true ⟨2024, 7, 1⟩ ⟨10000⟩ = ⟨0⟩ ∧
    condonacionTerremotoManabiEsmeraldasDT1 true true false ⟨2016, 4, 15⟩ ⟨10000⟩ = ⟨0⟩ ∧
    condonacionTerremotoManabiEsmeraldasDT1 true true false ⟨2016, 4, 16⟩ ⟨10000⟩ = ⟨10000⟩ ∧
    arancelMaquinariaAgricolaLimpiaDT2 true = some ⟨0⟩ ∧
    arancelMaquinariaAgricolaLimpiaDT2 false = none ∧
    comexCumplePlazoDT2 ⟨119⟩ = true ∧
    comexCumplePlazoDT2 ⟨120⟩ = true ∧
    comexCumplePlazoDT2 ⟨121⟩ = false ∧
    bancaPrivadaExoneradaISD_DT3 true ⟨0⟩ = false ∧
    bancaPrivadaExoneradaISD_DT3 true ⟨1⟩ = true ∧
    bancaPrivadaExoneradaISD_DT3 true ⟨2⟩ = true ∧
    reglamentoEnPlazoDT4 ⟨29⟩ = true ∧
    reglamentoEnPlazoDT4 ⟨30⟩ = true ∧
    reglamentoEnPlazoDT4 ⟨31⟩ = false ∧
    leyVigenteEnFechaDFU true ⟨2024, 1, 10⟩ = false ∧
    leyVigenteEnFechaDFU true ⟨2024, 1, 11⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_CompetitividadEnergetica
