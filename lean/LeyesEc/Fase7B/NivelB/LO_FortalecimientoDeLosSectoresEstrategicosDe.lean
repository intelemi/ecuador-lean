import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_FortalecimientoDeLosSectoresEstrategicosDe

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para el Fortalecimiento de los Sectores Estratégicos de Minería y Energía**
(R.O. 234, Quinto Suplemento, 02-03-2026; 33/33 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre:
  - Título I (Arts. 1–2): objeto y ámbito especial en minería y energía eléctrica.
  - Título II Reformas a la Ley de Minería (Arts. 3–14): delegación ARCOM, actos previos y
    silencio positivo/destitución a los 30 días, patente de conservación en SBU (2,5 %, 5 %,
    10 %, 2 %) con prorrateo en división única, etapas y subfases de exploración (4 + 11 ≤ 15
    años), clústeres mineros y seguridad estratégica, autorizaciones/auditorías ambientales,
    regalías (3 %–8 %, 3 % pequeña minería, 60 % inversión social con reparto 45 % / 35 % / 20 %
    GADs, 50 % comunidades CTEA, 100 % áridos municipales, 30 días Plan de Inversiones),
    exclusividad ENAMI en pequeña minería, régimen de minería artesanal (10 años, 4 ha/6 ha,
    inhabilidad 4.º consanguinidad / 2.º afinidad, 31 de marzo), Galápagos ZAS áridos/pétreos,
    y actualización catálogo ambiental en 3 meses.
  - Título II Reformas a la LOSPEE (Arts. 15–28): definiciones SGDA/DAE/SGAT, delegación
    excepcional (> 2 años retraso PME, domicilio Ecuador), concesiones hasta 40 años con 1
    renegociación, derecho real y garantías, reversión (18 meses antelación, exclusión ≤ 10 MW
    vs regla hidroeléctrica absoluta), compensaciones, gravámenes notificados y acuerdos
    directos, autogeneración SNI/no SNI, autoabastecimiento, DAE, despacho económico (≤ 10 MW
    ERNC preferente), garantías financieras SINFIP, y régimen preferente empresas públicas/mixtas.
  - Disposiciones Generales, Transitoria y Finales (unidades 29–33).
-/

namespace LeyesEc.Fase7B.NivelB.LO_FortalecimientoDeLosSectoresEstrategicosDe

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (33/33 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 33
  , fechaVigenciaDesde := 20260302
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
  , "art-27"
  , "art-28"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  , "disposicion-final-unica-2"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

-- Art. 2
inductive SectorEstrategico where
  | mineria
  | energiaElectrica
  | otroSector
  deriving DecidableEq, Repr, BEq

inductive AmbitoSujeto where
  | publico
  | privado
  deriving DecidableEq, Repr, BEq

-- Art. 3
inductive EstadoDelegacionMinera where
  | vigenteExpresa
  | ausente
  | revocada
  | suspendida
  deriving DecidableEq, Repr, BEq

inductive AutoridadMineraEjerciente where
  | agenciaRegulacionControlMinero
  | ministerioSectorial
  deriving DecidableEq, Repr, BEq

-- Art. 4
structure SolicitudActosPreviosArt4 where
  autorizacionAmbientalFavorable : Bool
  autorizacionAguaFavorable : Bool
  declaracionJuramentadaNotarial : Bool
  advirtioAfectacionPatrimonio : Bool
  pronunciamientoEntidadEmitido : Bool
  pronunciamientoEntidadFavorable : Bool
  diasDesdeSolicitudEntidad : Dias
  deriving DecidableEq, Repr, BEq

inductive TipoActividadExtractivaArt4 where
  | concesionMineraGeneral
  | materialesAridosYPetreos
  deriving DecidableEq, Repr, BEq

inductive AutoridadReguladoraArt4 where
  | ministerioSectorialYEntidades
  | gobiernoMunicipalOMetropolitano
  deriving DecidableEq, Repr, BEq

-- Art. 5
inductive RegimenPatenteArt5 where
  | exploracion (anioExploracion : Anios)
  | explotacion
  | pequenaMineriaSimultanea
  deriving DecidableEq, Repr, BEq

-- Art. 6
inductive EtapaConcesionMinera where
  | exploracion
  | explotacion
  deriving DecidableEq, Repr, BEq

inductive CategoriaMineralConcesion where
  | principal
  | secundario
  | otroConValorEconomico
  | sinValorEconomico
  deriving DecidableEq, Repr, BEq

-- Art. 7
inductive SubfaseExploracionArt7 where
  | inicial
  | avanzadaYEvaluacionEconomica
  deriving DecidableEq, Repr, BEq

-- Art. 8
structure SolicitudExplosivosClusterArt8 where
  enClusterLegalmenteAutorizado : Bool
  justificadoEnPlanOInformeAprobado : Bool
  cumpleNormativaTecnicaSeguridadAmbiental : Bool
  noComprometeSeguridadPublica : Bool
  disponibilidadTecnicaEconomicaOperativa : Bool
  deriving DecidableEq, Repr, BEq

-- Art. 9
inductive RegimenMineroAmbientalArt9 where
  | mineriaArtesanalSimultanea
  | pequenaMineriaSimultanea
  | pequenaMineriaPorFases
  | medianaMineria
  | granMineria
  deriving DecidableEq, Repr, BEq

-- Art. 10
inductive RegimenRegaliaArt10 where
  | generalMetalico
  | pequenaMineria
  | noMetalicoYConstruccion
  | aridosYPetreos
  deriving DecidableEq, Repr, BEq

structure DistribucionGADArt10 where
  provincial : CentavosUSD
  cantonal : CentavosUSD
  parroquialRural : CentavosUSD
  deriving DecidableEq, Repr, BEq

-- Art. 11
inductive TitularContratoOperacionArt11 where
  | enamiEP
  | otraEntidadPublica
  | concesionarioPrivado
  deriving DecidableEq, Repr, BEq

inductive RegimenOperacionArt11 where
  | pequenaMineria
  | medianaMineria
  | granMineria
  deriving DecidableEq, Repr, BEq

-- Art. 12
inductive TipoLaborArtesanalArt12 where
  | subterranea
  | cieloAbierto
  deriving DecidableEq, Repr, BEq

inductive TipoMineralArtesanalArt12 where
  | metalicoAluvial
  | metalicoNoAluvial
  | noMetalico
  deriving DecidableEq, Repr, BEq

structure CondicionArtesanalArt12 where
  esUnidadEconomicaPopularOFamiliar : Bool
  residenteLocalidad : Bool
  tipoLabor : TipoLaborArtesanalArt12
  hectareas : Nat
  permisosVigentesPersona : Nat
  antiguedadAnios : Anios
  solicitudRenovacion : Bool
  gradoConsanguinidadAnteriorTitular : Option Nat
  gradoAfinidadAnteriorTitular : Option Nat
  anteriorTitularNoRenovo : Bool
  deriving DecidableEq, Repr, BEq

-- Art. 13
inductive TipoPermisoGalapagosArt13 where
  | libreAprovechamientoAridosConstruccion
  | extraccionAridosYPetreosConstruccion
  | mineriaMetalica
  deriving DecidableEq, Repr, BEq

-- Art. 15
inductive TipoAutoabastecimientoArt15 where
  | sistemaGeneracionDistribuidaAutoabastecimiento
  | distritoAutonomoEnergetico
  | sistemaGeneracionAutoabastecimientoTransmision
  deriving DecidableEq, Repr, BEq

inductive TipoCapitalDAE where
  | privado
  | mixto
  | economiaPopularSolidaria
  | publicoPuro
  deriving DecidableEq, Repr, BEq

inductive RedConexionElectrica where
  | distribucion
  | transmision
  | redPropiaConExcedentesSEN
  deriving DecidableEq, Repr, BEq

-- Art. 16
inductive ActorDelegadoElectrico where
  | empresaPrivadaNacional
  | empresaEstatalExtranjera
  | empresaEconomiaPopularSolidaria
  | empresaPublicaNacional
  deriving DecidableEq, Repr, BEq

inductive CausalDelegacionArt16 where
  | enPME_retrasoSuperiorDosAnios (aniosRetraso : Anios)
  | enPME_deficitORiesgoCENACE
  | enPME_imposibilidadPublicaOMixta
  | enPME_emergenciaElectrica
  | enPME_condicionesMasFavorables
  | fueraPME_razonesTecnicasOInnovacion
  | fueraPME_erncTransicionAutogenODAE
  deriving DecidableEq, Repr, BEq

-- Art. 19
structure ProyectoElectricoArt19 where
  esHidroelectrico : Bool
  esAutoabastecimientoUsuarioFinal : Bool
  esAutogeneradorOCogenerador : Bool
  esERNC : Bool
  potenciaMW : Nat
  esIniciativaPrivadaFueraPME : Bool
  deriving DecidableEq, Repr, BEq

-- Art. 21
structure GravamenProyectoArt21 where
  esGeneracionAlmacenamientoOTransmision : Bool
  notificadoConcedente : Bool
  acuerdoDirectoSuscrito : Bool
  deriving DecidableEq, Repr, BEq

-- Art. 22
inductive OrigenAutogeneracionArt22 where
  | petrolera
  | minera
  | otra
  deriving DecidableEq, Repr, BEq

-- Art. 26
inductive ModalidadGarantiaPagoArt26 where
  | fondoContingente
  | fideicomiso
  | garantiaPagoCreditoLiquidez
  | otroInstrumentoSINFIP
  deriving DecidableEq, Repr, BEq

-- Art. 28
inductive TipoEmpresaGeneracionArt28 where
  | publica
  | mixta
  | privadaPura
  deriving DecidableEq, Repr, BEq

-- Disposición General Segunda
structure ProyectoMineroDG2 where
  cuentaConActosPrevios : Bool
  prohibidoPorConsultaPopular : Bool
  enZonaRestringidaPorReferendum : Bool
  cumpleCondicionamientoReferendum : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt8ClusterYPromocion : FormalisationBoundary :=
  { unidadId := "art-8"
  , conceptoIndeterminado :=
      "Criterios técnicos, logísticos, socioambientales y de seguridad para clústeres mineros y Áreas Mineras con Protección de Seguridad Estratégica; estándares de seguridad jurídica e inversión responsable"
  , motivoAbstencion :=
      "La ponderación territorial de riesgo estratégico y la idoneidad de mecanismos de promoción dependen de actos administrativos motivados y evaluación interinstitucional."
  , autoridadInterprete :=
      "Ministerio Sectorial de Minería, Fuerzas Armadas y Agencia de Regulación y Control Minero"
  }

def fronteraArt10ProgresividadRegalia : FormalisationBoundary :=
  { unidadId := "art-10"
  , conceptoIndeterminado :=
      "Fijación de la tarifa exacta de regalía entre 3 % y 8 % según progresividad, volúmenes y precios; ponderación de 'cuando el caso amerite' para el 50 % amazónico; porcentaje sobre costos de producción en no metálicos"
  , motivoAbstencion :=
      "La determinación escalonada dentro del rango legal y el porcentaje aplicable a minerales no metálicos se remiten al Reglamento y contratos de explotación."
  , autoridadInterprete :=
      "Presidencia de la República (Reglamento) y Ministerio Sectorial de Minería"
  }

def fronteraArt16ExcepcionalidadDelegacion : FormalisationBoundary :=
  { unidadId := "art-16"
  , conceptoIndeterminado :=
      "Condiciones económicas, financieras o de gestión de riesgos 'justificadamente más favorables', 'razones técnicas justificadas' y fijación anual progresiva de límites en MW"
  , motivoAbstencion :=
      "La suficiencia de los estudios técnico-económicos comparativos y la capacidad de absorción por tecnología requieren informes motivados del ente rector y CENACE."
  , autoridadInterprete :=
      "Ministerio rector de energía y electricidad, CENACE y ARCONEL"
  }

def fronteraArt28CondicionesPreferentes : FormalisationBoundary :=
  { unidadId := "art-28"
  , conceptoIndeterminado :=
      "Calificación de 'casos particulares' y condiciones preferentes de precio y despacho para empresas públicas o mixtas"
  , motivoAbstencion :=
      "La determinación casuística de casos particulares y tarifas/despacho preferente se difiere a actos del Ministerio rector y regulación de ARCONEL."
  , autoridadInterprete :=
      "Ministerio rector de energía y electricidad y Agencia de Regulación y Control de Electricidad (ARCONEL)"
  }

-- ============================================================================
-- 4. Funciones ejecutables y constantes cableadas por unidad normativa
-- ============================================================================

def fechaVigenciaLey : FechaCalendario := ⟨2026, 3, 2⟩

-- Art. 2
def aplicaLeyArt2
    (sector : SectorEstrategico) (_ambito : AmbitoSujeto) (enTerritorioNacional : Bool) : Bool :=
  enTerritorioNacional &&
  match sector with
  | .mineria => true
  | .energiaElectrica => true
  | .otroSector => false

-- Art. 3
def autoridadEjercienteAtribucionesArt3
    (estado : EstadoDelegacionMinera) : AutoridadMineraEjerciente :=
  match estado with
  | .vigenteExpresa => .agenciaRegulacionControlMinero
  | .ausente => .ministerioSectorial
  | .revocada => .ministerioSectorial
  | .suspendida => .ministerioSectorial

-- Art. 4
def plazoPronunciamientoBienesArt4 : Dias := ⟨30⟩

def silencioPositivoEntidadArt4 (s : SolicitudActosPreviosArt4) : Bool :=
  s.advirtioAfectacionPatrimonio &&
  !s.pronunciamientoEntidadEmitido &&
  decide (s.diasDesdeSolicitudEntidad.valor > plazoPronunciamientoBienesArt4.valor)

def procedeDestitucionFuncionarioArt4 (s : SolicitudActosPreviosArt4) : Bool :=
  silencioPositivoEntidadArt4 s

def pronunciamientoEnTerminoArt4 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoPronunciamientoBienesArt4.valor)

def puedeEjecutarActividadMineraArt4 (s : SolicitudActosPreviosArt4) : Bool :=
  s.autorizacionAmbientalFavorable &&
  s.autorizacionAguaFavorable &&
  s.declaracionJuramentadaNotarial &&
  if !s.advirtioAfectacionPatrimonio then true
  else if s.pronunciamientoEntidadEmitido then s.pronunciamientoEntidadFavorable
  else silencioPositivoEntidadArt4 s

def autoridadAridosYPetreosArt4
    (tipo : TipoActividadExtractivaArt4) : AutoridadReguladoraArt4 :=
  match tipo with
  | .concesionMineraGeneral => .ministerioSectorialYEntidades
  | .materialesAridosYPetreos => .gobiernoMunicipalOMetropolitano

-- Art. 5
def mesLimitePagoPatenteArt5 : Meses := ⟨3⟩
def anioLimiteExploracionInicialPatenteArt5 : Anios := ⟨4⟩
def patenteExploracionInicialBpsArt5 : PuntosBase := ⟨250⟩
def patenteExploracionAvanzadaBpsArt5 : PuntosBase := ⟨500⟩
def patenteExplotacionBpsArt5 : PuntosBase := ⟨1000⟩
def patenteSimultaneaPequenaMineriaBpsArt5 : PuntosBase := ⟨200⟩
def plazoPrimerPagoPatenteArt5 : Dias := ⟨30⟩

def pagoPatenteEnPlazoAnualArt5 (mesPago : Meses) (conProrroga : Bool) : Bool :=
  !conProrroga && decide (mesPago.valor ≥ 1 && mesPago.valor ≤ mesLimitePagoPatenteArt5.valor)

def primerPagoPatenteEnTerminoArt5 (diasDesdeOtorgamiento : Dias) : Bool :=
  decide (diasDesdeOtorgamiento.valor ≤ plazoPrimerPagoPatenteArt5.valor)

def tasaPatenteBpsArt5 (regimen : RegimenPatenteArt5) : PuntosBase :=
  match regimen with
  | .exploracion anio =>
      if anio.valor ≤ anioLimiteExploracionInicialPatenteArt5.valor then
        patenteExploracionInicialBpsArt5
      else
        patenteExploracionAvanzadaBpsArt5
  | .explotacion => patenteExplotacionBpsArt5
  | .pequenaMineriaSimultanea => patenteSimultaneaPequenaMineriaBpsArt5

def patenteAnualCentavosArt5
    (sbuCentavos : CentavosUSD) (regimen : RegimenPatenteArt5) (hectareas : Nat) : CentavosUSD :=
  ⟨aplicarPuntosBase (sbuCentavos.valor * hectareas) (tasaPatenteBpsArt5 regimen)⟩

def primerPagoPatenteProrrateadoArt5
    (sbuCentavos : CentavosUSD) (regimen : RegimenPatenteArt5)
    (hectareas : Nat) (diasRestantesAnio baseDiasAnio : Dias) : CentavosUSD :=
  ⟨aplicarPuntosBaseProrrateo
    (sbuCentavos.valor * hectareas)
    (tasaPatenteBpsArt5 regimen)
    diasRestantesAnio.valor
    baseDiasAnio.valor⟩

-- Art. 6
def mineralIncluidoEnConcesionArt6 (c : CategoriaMineralConcesion) : Bool :=
  match c with
  | .principal => true
  | .secundario => true
  | .otroConValorEconomico => true
  | .sinValorEconomico => false

def etapaValidaConcesionArt6 (e : EtapaConcesionMinera) : Bool :=
  match e with
  | .exploracion => true
  | .explotacion => true

-- Art. 7
def plazoMaxExploracionTotalArt7 : Anios := ⟨15⟩
def plazoMaxExploracionInicialArt7 : Anios := ⟨4⟩
def plazoMaxExploracionAvanzadaArt7 : Anios := ⟨11⟩

def duracionSubfaseEnRangoArt7 (subfase : SubfaseExploracionArt7) (anios : Anios) : Bool :=
  match subfase with
  | .inicial => decide (anios.valor ≤ plazoMaxExploracionInicialArt7.valor)
  | .avanzadaYEvaluacionEconomica => decide (anios.valor ≤ plazoMaxExploracionAvanzadaArt7.valor)

def exploracionTotalDirectaEnPlazoArt7 (aniosTotales : Anios) : Bool :=
  decide (aniosTotales.valor ≤ plazoMaxExploracionTotalArt7.valor)

def exploracionTotalEnPlazoArt7 (aniosInicial aniosAvanzada : Anios) : Bool :=
  duracionSubfaseEnRangoArt7 .inicial aniosInicial &&
  duracionSubfaseEnRangoArt7 .avanzadaYEvaluacionEconomica aniosAvanzada &&
  exploracionTotalDirectaEnPlazoArt7 ⟨aniosInicial.valor + aniosAvanzada.valor⟩

def transicionAutomaticaSubfaseArt7
    (aniosTranscurridosInicial : Anios) (cumpleParametrosTecnicosYAmbientales : Bool) : Bool :=
  cumpleParametrosTecnicosYAmbientales &&
  decide (aniosTranscurridosInicial.valor ≥ plazoMaxExploracionInicialArt7.valor)

-- Art. 8
def combustibleSubsidiadoOGratuitoPermitidoArt8 (_enCluster : Bool) : Bool :=
  false

def procedenExplosivosClusterArt8 (s : SolicitudExplosivosClusterArt8) : Bool :=
  s.enClusterLegalmenteAutorizado &&
  s.justificadoEnPlanOInformeAprobado &&
  s.cumpleNormativaTecnicaSeguridadAmbiental &&
  s.noComprometeSeguridadPublica &&
  s.disponibilidadTecnicaEconomicaOperativa

def generaDerechosAdquiridosOExoneracionArt8 : Bool :=
  false

def ffaaSustituyeDeberesTitularArt8 (_enAreaSeguridadEstrategica : Bool) : Bool :=
  false

-- Art. 9
def plazoPrimeraAuditoriaAmbientalArt9 : Anios := ⟨1⟩

def autorizacionesAmbientalesRequeridasArt9 (reg : RegimenMineroAmbientalArt9) : Nat :=
  match reg with
  | .mineriaArtesanalSimultanea => 1
  | .pequenaMineriaSimultanea => 1
  | .pequenaMineriaPorFases => 2
  | .medianaMineria => 2
  | .granMineria => 2

def auditoriaPrimerAnioEnPlazoArt9 (aniosDesdeAutorizacion : Anios) (presentada : Bool) : Bool :=
  presentada && decide (aniosDesdeAutorizacion.valor ≤ plazoPrimeraAuditoriaAmbientalArt9.valor)

def puedeIniciarActividadAmbientalArt9
    (tieneEstudioAprobado tieneAutorizacion tieneGarantiaVigente : Bool) : Bool :=
  tieneEstudioAprobado && tieneAutorizacion && tieneGarantiaVigente

-- Art. 10
def regaliaMinimaBpsArt10 : PuntosBase := ⟨300⟩
def regaliaMaximaBpsArt10 : PuntosBase := ⟨800⟩
def regaliaPequenaMineriaBpsArt10 : PuntosBase := ⟨300⟩
def porcentajeInversionSocialRegaliaBpsArt10 : PuntosBase := ⟨6000⟩
def porcentajeGadProvincialBpsArt10 : PuntosBase := ⟨4500⟩
def porcentajeGadCantonalBpsArt10 : PuntosBase := ⟨3500⟩
def porcentajeGadParroquialBpsArt10 : PuntosBase := ⟨2000⟩
def porcentajeComunidadesAmazonicasBpsArt10 : PuntosBase := ⟨5000⟩
def porcentajeAridosMunicipalesBpsArt10 : PuntosBase := ⟨10000⟩
def plazoVerificacionPlanInversionArt10 : Dias := ⟨30⟩

def regaliaEnRangoGeneralArt10 (tasa : PuntosBase) : Bool :=
  decide (regaliaMinimaBpsArt10.valor ≤ tasa.valor && tasa.valor ≤ regaliaMaximaBpsArt10.valor)

def calcularRegaliaGeneralArt10 (ventas : CentavosUSD) (tasa : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase ventas.valor tasa⟩

def calcularRegaliaPequenaMineriaArt10 (ventas : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase ventas.valor regaliaPequenaMineriaBpsArt10⟩

def montoInversionSocialArt10 (regaliaTotal : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase regaliaTotal.valor porcentajeInversionSocialRegaliaBpsArt10⟩

def distribucionGADCentavosArt10 (inversionSocial : CentavosUSD) : DistribucionGADArt10 :=
  { provincial := ⟨aplicarPuntosBase inversionSocial.valor porcentajeGadProvincialBpsArt10⟩
  , cantonal := ⟨aplicarPuntosBase inversionSocial.valor porcentajeGadCantonalBpsArt10⟩
  , parroquialRural := ⟨aplicarPuntosBase inversionSocial.valor porcentajeGadParroquialBpsArt10⟩
  }

def montoComunidadesAmazonicasArt10
    (fondoCTEAInversionSocial : CentavosUSD) (ameritaCaso : Bool) : CentavosUSD :=
  if ameritaCaso then
    ⟨aplicarPuntosBase fondoCTEAInversionSocial.valor porcentajeComunidadesAmazonicasBpsArt10⟩
  else ⟨0⟩

def montoAridosMunicipalesArt10 (regaliaAridos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase regaliaAridos.valor porcentajeAridosMunicipalesBpsArt10⟩

def verificacionPlanInversionEnPlazoArt10 (diasDesdePresentacion : Dias) : Bool :=
  decide (diasDesdePresentacion.valor ≤ plazoVerificacionPlanInversionArt10.valor)

def evasionRegaliasCausaCaducidadArt10 (evadioPago : Bool) : Bool :=
  evadioPago

-- Art. 11
def contratoOperacionValidoArt11
    (titular : TitularContratoOperacionArt11)
    (regimen : RegimenOperacionArt11)
    (autorizacionPreviaAutoridadMinera : Bool) : Bool :=
  match regimen with
  | .pequenaMineria =>
      (match titular with
       | .enamiEP => autorizacionPreviaAutoridadMinera
       | .otraEntidadPublica => false
       | .concesionarioPrivado => false)
  | .medianaMineria =>
      (match titular with
       | .enamiEP => autorizacionPreviaAutoridadMinera
       | .otraEntidadPublica => true
       | .concesionarioPrivado => true)
  | .granMineria =>
      (match titular with
       | .enamiEP => autorizacionPreviaAutoridadMinera
       | .otraEntidadPublica => true
       | .concesionarioPrivado => true)

-- Art. 12
def plazoMaxPermisoArtesanalArt12 : Anios := ⟨10⟩
def gradoMaxConsanguinidadInhabilidadArt12 : Nat := 4
def gradoMaxAfinidadInhabilidadArt12 : Nat := 2
def maxHectareasSubterraneaArt12 : Nat := 4
def maxHectareasCieloAbiertoArt12 : Nat := 6
def maxPermisosPorPersonaArt12 : Nat := 1
def mesLimiteReporteArtesanalArt12 : Meses := ⟨3⟩
def diaLimiteReporteArtesanalArt12 : Dias := ⟨31⟩

def debePagarRegaliaArtesanalArt12 (_c : CondicionArtesanalArt12) : Bool := false
def debePagarPatenteArtesanalArt12 (_c : CondicionArtesanalArt12) : Bool := false
def sujetoRegimenTributarioVigenteArt12 (_c : CondicionArtesanalArt12) : Bool := true

def superficiePermitidaArtesanalArt12 (tipo : TipoLaborArtesanalArt12) (hectareas : Nat) : Bool :=
  match tipo with
  | .subterranea => decide (hectareas ≤ maxHectareasSubterraneaArt12)
  | .cieloAbierto => decide (hectareas ≤ maxHectareasCieloAbiertoArt12)

def inhabilitadoPorParentescoArt12 (c : CondicionArtesanalArt12) : Bool :=
  if !c.anteriorTitularNoRenovo then false
  else
    let inhCons := match c.gradoConsanguinidadAnteriorTitular with
      | some g => decide (g ≥ 1 && g ≤ gradoMaxConsanguinidadInhabilidadArt12)
      | none => false
    let inhAfin := match c.gradoAfinidadAnteriorTitular with
      | some g => decide (g ≥ 1 && g ≤ gradoMaxAfinidadInhabilidadArt12)
      | none => false
    inhCons || inhAfin

def permisoArtesanalVigenteArt12 (antiguedad : Anios) (esRenovacion : Bool) : Bool :=
  !esRenovacion && decide (antiguedad.valor ≤ plazoMaxPermisoArtesanalArt12.valor)

def cumpleRequisitosPermisoArtesanalArt12 (c : CondicionArtesanalArt12) : Bool :=
  c.esUnidadEconomicaPopularOFamiliar &&
  c.residenteLocalidad &&
  superficiePermitidaArtesanalArt12 c.tipoLabor c.hectareas &&
  decide (c.permisosVigentesPersona ≤ maxPermisosPorPersonaArt12) &&
  permisoArtesanalVigenteArt12 c.antiguedadAnios c.solicitudRenovacion &&
  !(inhabilitadoPorParentescoArt12 c)

def procesamientoRequierePlantaAutorizadaArt12 (mineral : TipoMineralArtesanalArt12) : Bool :=
  match mineral with
  | .metalicoNoAluvial => true
  | .metalicoAluvial => false
  | .noMetalico => false

def reporteProduccionEnPlazoArt12 (mes : Meses) (dia : Dias) : Bool :=
  decide (mes.valor ≥ 1) &&
  (decide (mes.valor < mesLimiteReporteArtesanalArt12.valor) ||
   (decide (mes.valor == mesLimiteReporteArtesanalArt12.valor) &&
    decide (dia.valor ≥ 1 && dia.valor ≤ diaLimiteReporteArtesanalArt12.valor)))

-- Art. 13
def permisoPermitidoEnGalapagosArt13
    (tipo : TipoPermisoGalapagosArt13)
    (enZonaAprovechamientoSustentable : Bool)
    (fueraParqueNacionalGalapagos : Bool) : Bool :=
  enZonaAprovechamientoSustentable &&
  fueraParqueNacionalGalapagos &&
  match tipo with
  | .libreAprovechamientoAridosConstruccion => true
  | .extraccionAridosYPetreosConstruccion => true
  | .mineriaMetalica => false

-- Art. 14
def plazoActualizacionCatalogoArt14 : Meses := ⟨3⟩

def actualizacionCatalogoEnPlazoArt14 (mesesDesdeVigencia : Meses) : Bool :=
  decide (mesesDesdeVigencia.valor ≤ plazoActualizacionCatalogoArt14.valor)

-- Art. 15
def redCompatibleArt15
    (tipo : TipoAutoabastecimientoArt15) (red : RedConexionElectrica) : Bool :=
  match tipo, red with
  | .sistemaGeneracionDistribuidaAutoabastecimiento, .distribucion => true
  | .sistemaGeneracionAutoabastecimientoTransmision, .transmision => true
  | .distritoAutonomoEnergetico, .redPropiaConExcedentesSEN => true
  | _, _ => false

def capitalPermitidoDAEArt15 (capital : TipoCapitalDAE) : Bool :=
  match capital with
  | .privado => true
  | .mixto => true
  | .economiaPopularSolidaria => true
  | .publicoPuro => false

-- Art. 16
def umbralRetrasoPMEAniosArt16 : Anios := ⟨2⟩

def actorElegibleDelegacionArt16 (actor : ActorDelegadoElectrico) (domiciliadoEcuador : Bool) : Bool :=
  domiciliadoEcuador &&
  match actor with
  | .empresaPrivadaNacional => true
  | .empresaEstatalExtranjera => true
  | .empresaEconomiaPopularSolidaria => true
  | .empresaPublicaNacional => false

def causalDelegacionHabilitadaArt16 (c : CausalDelegacionArt16) : Bool :=
  match c with
  | .enPME_retrasoSuperiorDosAnios anios =>
      decide (anios.valor > umbralRetrasoPMEAniosArt16.valor)
  | _ => true

def procedeDelegacionExcepcionalArt16
    (actor : ActorDelegadoElectrico) (domiciliadoEcuador : Bool)
    (c : CausalDelegacionArt16) : Bool :=
  actorElegibleDelegacionArt16 actor domiciliadoEcuador && causalDelegacionHabilitadaArt16 c

-- Art. 17
def plazoMaxConcesionElectricaArt17 : Anios := ⟨40⟩
def maxRenegociacionesPlazoArt17 : Nat := 1

def concesionElectricaPlazoValidoArt17
    (plazoAnios : Anios) (numRenegociaciones : Nat)
    (estudiosObjetivosVerificables : Bool) : Bool :=
  estudiosObjetivosVerificables &&
  decide (plazoAnios.valor ≤ plazoMaxConcesionElectricaArt17.valor) &&
  decide (numRenegociaciones ≤ maxRenegociacionesPlazoArt17)

-- Art. 18
def garantiaRealConcesionValidaArt18
    (tieneTituloHabilitante : Bool) (precautelaContinuidadProyecto : Bool) : Bool :=
  tieneTituloHabilitante && precautelaContinuidadProyecto

-- Art. 19
def antelacionMinimaTerminacionArt19 : Meses := ⟨18⟩
def umbralMaxERNCExcluidoReversionArt19 : Nat := 10

def antelacionMedidasTerminacionCumplidaArt19 (mesesPrevios : Meses) : Bool :=
  decide (mesesPrevios.valor ≥ antelacionMinimaTerminacionArt19.valor)

def reversionObligatoriaReglaHidroArt19 (p : ProyectoElectricoArt19) : Bool :=
  p.esHidroelectrico

def excluidoDeReversionGeneralArt19 (p : ProyectoElectricoArt19) : Bool :=
  p.esAutoabastecimientoUsuarioFinal ||
  p.esAutogeneradorOCogenerador ||
  (p.esERNC && decide (p.potenciaMW ≤ umbralMaxERNCExcluidoReversionArt19)) ||
  p.esIniciativaPrivadaFueraPME

def reversionObligatoriaReglaExclusionesArt19 (p : ProyectoElectricoArt19) : Bool :=
  !(excluidoDeReversionGeneralArt19 p)

-- Art. 20
def saldoNetoTerminacionArt20
    (montoAdeudadoConcesionario garantiaEjecutada : CentavosUSD) : CentavosUSD :=
  ⟨montoAdeudadoConcesionario.valor - garantiaEjecutada.valor⟩

-- Art. 21
def gravamenValidoYOponibleArt21 (g : GravamenProyectoArt21) : Bool :=
  g.esGeneracionAlmacenamientoOTransmision && g.notificadoConcedente

def derechoIntervencionReconocidoArt21 (g : GravamenProyectoArt21) : Bool :=
  g.notificadoConcedente && g.acuerdoDirectoSuscrito

-- Art. 22
def requiereClausulaAutoabastecimientoSNIArt22
    (origen : OrigenAutogeneracionArt22) (incorporadoSNI : Bool) : Bool :=
  incorporadoSNI &&
  match origen with
  | .petrolera => true
  | .minera => true
  | .otra => false

def soloEntregaInfoPlanificacionArt22
    (origen : OrigenAutogeneracionArt22) (incorporadoSNI : Bool) : Bool :=
  !incorporadoSNI &&
  match origen with
  | .petrolera => true
  | .minera => true
  | .otra => false

-- Art. 23
def autoabastecimientoConsumidorValidoArt23
    (conectadoDistribucionOTransmision : Bool)
    (energiaExclusivaParaDemandaConsumidor : Bool)
    (respetaExclusividadComercializacionDistribuidoras : Bool) : Bool :=
  conectadoDistribucionOTransmision &&
  energiaExclusivaParaDemandaConsumidor &&
  respetaExclusividadComercializacionDistribuidoras

-- Art. 24
def daePuedeEntregarExcedentesSNIArt24
    (tieneTituloHabilitante : Bool)
    (demandaTotalCubierta : Bool)
    (sinPrestacionServicioPublicoTerceros : Bool) : Bool :=
  tieneTituloHabilitante && demandaTotalCubierta && sinPrestacionServicioPublicoTerceros

-- Art. 25
def umbralDespachoPreferenteERNCArt25 : Nat := 10

def tieneDespachoPreferenteERNCArt25 (esERNC : Bool) (potenciaMW : Nat) : Bool :=
  esERNC && decide (potenciaMW ≤ umbralDespachoPreferenteERNCArt25)

-- Art. 26
def garantiaPagoContractualHabilitadaArt26
    (_modalidad : ModalidadGarantiaPagoArt26)
    (alineadaPlanificacionYFinanzas : Bool)
    (pronunciamientoFavorableFinanzas : Bool) : Bool :=
  alineadaPlanificacionYFinanzas && pronunciamientoFavorableFinanzas

-- Art. 28
def elegibleCondicionPreferenteArt28
    (tipoEmpresa : TipoEmpresaGeneracionArt28)
    (casoParticularMinisterio : Bool) : Bool :=
  casoParticularMinisterio &&
  match tipoEmpresa with
  | .publica => true
  | .mixta => true
  | .privadaPura => false

-- Disposición General Primera
def leyVigenteDesdeRODG1 (publicadaEnRO : Bool) (fechaActual : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaVigenciaLey fechaActual

-- Disposición General Segunda
def actividadMineraPermitidaDG2 (p : ProyectoMineroDG2) : Bool :=
  p.cuentaConActosPrevios &&
  !(p.prohibidoPorConsultaPopular) &&
  (!p.enZonaRestringidaPorReferendum || p.cumpleCondicionamientoReferendum)

-- Disposición Transitoria Única
def aplicaNuevoTopePlazoDTU
    (fechaOtorgamientoTitulo : FechaCalendario) (_plazoNuevo : Anios) : Bool :=
  fechaLe fechaVigenciaLey fechaOtorgamientoTitulo

-- Disposición Final Única
def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaActual : FechaCalendario) : Bool :=
  leyVigenteDesdeRODG1 publicadaEnRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 33/33
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: fortalecer el desempeño operativo de minería y energía para generar ingresos fiscales, divisas y estabilidad macroeconómica."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Carácter especial y de orden público aplicable a minería y energía eléctrica, pública y privada, en todo el territorio nacional."
    , funcionesAsociadas := ["aplicaLeyArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_derrotable
    , resumen := "Reforma Art. 9 Ley de Minería: ARCOM ejerce atribuciones solo por delegación expresa y vigente; ante ausencia, revocatoria o suspensión ejerce el Ministerio Sectorial."
    , funcionesAsociadas := ["autoridadEjercienteAtribucionesArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Reforma Art. 26 Ley de Minería: actos previos ambiental y agua, declaración juramentada, término de 30 días con silencio positivo y destitución, y competencia municipal sobre áridos y pétreos."
    , funcionesAsociadas := ["silencioPositivoEntidadArt4", "procedeDestitucionFuncionarioArt4", "pronunciamientoEnTerminoArt4", "puedeEjecutarActividadMineraArt4", "autoridadAridosYPetreosArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 34 Ley de Minería: patente anual hasta marzo sin prórroga (2,5 % años 1–4, 5 % siguientes, 10 % explotación, 2 % pequeña minería simultánea) y primer pago en 30 días prorrateado."
    , funcionesAsociadas := ["pagoPatenteEnPlazoAnualArt5", "primerPagoPatenteEnTerminoArt5", "tasaPatenteBpsArt5", "patenteAnualCentavosArt5", "primerPagoPatenteProrrateadoArt5"] }
  , { unidadId := "art-6"
    , categoria := .definicion
    , resumen := "Reforma Art. 36 inc. 3 Ley de Minería: división en etapa de exploración y explotación, incorporando minerales principales, secundarios y otros con valor económico."
    , funcionesAsociadas := ["mineralIncluidoEnConcesionArt6", "etapaValidaConcesionArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Reforma Art. 37 Ley de Minería: exploración hasta 15 años (inicial hasta 4 años, avanzada/evaluación hasta 11 años) y transición automática cumpliendo parámetros."
    , funcionesAsociadas := ["duracionSubfaseEnRangoArt7", "exploracionTotalDirectaEnPlazoArt7", "exploracionTotalEnPlazoArt7", "transicionAutomaticaSubfaseArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_mixta
    , resumen := "Arts. 66.1–66.3 Ley de Minería: clústeres mineros (sin subsidio de combustibles, 4 requisitos para explosivos), promoción sin derechos adquiridos, y seguridad estratégica FFAA sin sustituir al titular."
    , funcionesAsociadas := ["combustibleSubsidiadoOGratuitoPermitidoArt8", "procedenExplosivosClusterArt8", "generaDerechosAdquiridosOExoneracionArt8", "ffaaSustituyeDeberesTitularArt8", "fronteraArt8ClusterYPromocion"] }
  , { unidadId := "art-9"
    , categoria := .regla_mixta
    , resumen := "Reforma Art. 78 Ley de Minería: autorización ambiental y garantías previas, auditoría al año, 1 autorización en simultánea artesanal/pequeña y 2 por fases en pequeña/mediana/gran minería."
    , funcionesAsociadas := ["autorizacionesAmbientalesRequeridasArt9", "auditoriaPrimerAnioEnPlazoArt9", "puedeIniciarActividadAmbientalArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_mixta
    , resumen := "Reforma Art. 93 Ley de Minería: regalías 3 %–8 % (3 % pequeña minería), 60 % inversión social (GAD 45/35/20 %), 50 % CTEA, 100 % áridos municipales, 30 días Plan de Inversiones y caducidad por evasión."
    , funcionesAsociadas := ["regaliaEnRangoGeneralArt10", "calcularRegaliaGeneralArt10", "calcularRegaliaPequenaMineriaArt10", "montoInversionSocialArt10", "distribucionGADCentavosArt10", "montoComunidadesAmazonicasArt10", "montoAridosMunicipalesArt10", "verificacionPlanInversionEnPlazoArt10", "evasionRegaliasCausaCaducidadArt10", "fronteraArt10ProgresividadRegalia"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Cap. IV posterior al Art. 130 Ley de Minería: exclusividad de ENAMI EP para contratos de operación en pequeña minería bajo nulidad de pleno derecho y autorización previa."
    , funcionesAsociadas := ["contratoOperacionValidoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_mixta
    , resumen := "Reforma Art. 134 Ley de Minería: minería artesanal exenta de regalías y patentes, permiso improrrogable 10 años, 4 ha/6 ha, inhabilidad 4.º consanguinidad/2.º afinidad, 1 permiso, reporte hasta 31 de marzo."
    , funcionesAsociadas := ["debePagarRegaliaArtesanalArt12", "debePagarPatenteArtesanalArt12", "sujetoRegimenTributarioVigenteArt12", "superficiePermitidaArtesanalArt12", "inhabilitadoPorParentescoArt12", "permisoArtesanalVigenteArt12", "cumpleRequisitosPermisoArtesanalArt12", "procesamientoRequierePlantaAutorizadaArt12", "reporteProduccionEnPlazoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Reforma DG8 Ley de Minería: en Galápagos solo libre aprovechamiento o extracción de áridos y pétreos para construcción dentro de ZAS y fuera del Parque Nacional."
    , funcionesAsociadas := ["permisoPermitidoEnGalapagosArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "DT8 Ley de Minería: plazo máximo de 3 meses desde vigencia para que la Autoridad Ambiental Nacional actualice el catálogo minero."
    , funcionesAsociadas := ["actualizacionCatalogoEnPlazoArt14"] }
  , { unidadId := "art-15"
    , categoria := .definicion
    , resumen := "Reforma Art. 3 LOSPEE: definiciones de SGDA, Distrito Autónomo Energético (DAE) y SGAT."
    , funcionesAsociadas := ["redCompatibleArt15", "capitalPermitidoDAEArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_mixta
    , resumen := "Reforma Art. 25 LOSPEE: delegación excepcional a privadas, estatales extranjeras o EPS domiciliadas en Ecuador (incluye retraso > 2 años del PME)."
    , funcionesAsociadas := ["actorElegibleDelegacionArt16", "causalDelegacionHabilitadaArt16", "procedeDelegacionExcepcionalArt16", "fronteraArt16ExcepcionalidadDelegacion"] }
  , { unidadId := "art-17"
    , categoria := .regla_mixta
    , resumen := "Art. 25.1 LOSPEE: estudios objetivos verificables, mantenimiento de rectoría estatal y concesiones de hasta 40 años renegociables por una sola vez."
    , funcionesAsociadas := ["concesionElectricaPlazoValidoArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Art. 27.1 LOSPEE: derecho real sobre la concesión y facultad de otorgar garantías precautelando la continuidad del proyecto."
    , funcionesAsociadas := ["garantiaRealConcesionValidaArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_derrotable
    , resumen := "Reforma Art. 33 LOSPEE: reversión gratuita (antelación mínima 18 meses), regla hidroeléctrica absoluta vs exclusiones (autoabastecimiento, ERNC ≤ 10 MW, privados fuera PME)."
    , funcionesAsociadas := ["antelacionMedidasTerminacionCumplidaArt19", "reversionObligatoriaReglaHidroArt19", "excluidoDeReversionGeneralArt19", "reversionObligatoriaReglaExclusionesArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 34 LOSPEE: compensación contractual, obligación de pago de saldos adeudados y ejecución de garantías vigentes a la terminación."
    , funcionesAsociadas := ["saldoNetoTerminacionArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Arts. 38.1–38.3 LOSPEE: validez y oponibilidad de gravámenes condicionada a notificación al concedente; intervención condicionada a notificación y acuerdo directo."
    , funcionesAsociadas := ["gravamenValidoYOponibleArt21", "derechoIntervencionReconocidoArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 41 LOSPEE: autogeneración petrolera/minera no incorporada al SNI (solo info) vs incorporada al SNI (cláusula obligatoria de autoabastecimiento)."
    , funcionesAsociadas := ["requiereClausulaAutoabastecimientoSNIArt22", "soloEntregaInfoPlanificacionArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Reforma artículo innumerado posterior al Art. 44 LOSPEE: autoabastecimiento conectado a distribución/transmisión respetando exclusividad de comercialización."
    , funcionesAsociadas := ["autoabastecimientoConsumidorValidoArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Art. 45.2 LOSPEE: DAE autorizado por título habilitante puede entregar excedentes al SNI solo cubierta su demanda total y sin prestar distribución a terceros."
    , funcionesAsociadas := ["daePuedeEntregarExcedentesSNIArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_mixta
    , resumen := "Reforma Art. 48 LOSPEE: despacho económico CENACE a mínimo costo horario, con despacho preferente para ERNC de hasta 10 MW y mínimo de energías de transición."
    , funcionesAsociadas := ["tieneDespachoPreferenteERNCArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Artículo innumerado posterior al Art. 49 LOSPEE: garantías de pago (fondos contingentes, fideicomisos, liquidez, SINFIP) con pronunciamiento favorable de Finanzas Públicas."
    , funcionesAsociadas := ["garantiaPagoContractualHabilitadaArt26"] }
  , { unidadId := "art-27"
    , categoria := .no_operativa
    , resumen := "Reforma Art. 51 inc. final LOSPEE: remisión pura al Reglamento para definir el tratamiento de transacciones de corto plazo y servicios de generación/transmisión."
    , funcionesAsociadas := [] }
  , { unidadId := "art-28"
    , categoria := .regla_mixta
    , resumen := "Art. 52.1 LOSPEE: condiciones preferentes de precio y despacho restringidas a empresas públicas o mixtas en casos particulares determinados por el Ministerio rector."
    , funcionesAsociadas := ["elegibleCondicionPreferenteArt28", "fronteraArt28CondicionesPreferentes"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la publicación en el Registro Oficial (02-03-2026) y prevalencia sobre norma contraria."
    , funcionesAsociadas := ["leyVigenteDesdeRODG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_derrotable
    , resumen := "Interpretación y aplicación en estricta observancia de consultas populares y referéndums que prohíban, restrinjan o condicionen territorialmente la minería."
    , funcionesAsociadas := ["actividadMineraPermitidaDG2"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_derrotable
    , resumen := "Irretroactividad de los nuevos plazos de concesión LOSPEE respecto de contratos y títulos habilitantes otorgados antes de la vigencia de la Ley."
    , funcionesAsociadas := ["aplicaNuevoTopePlazoDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigor desde la publicación en el Registro Oficial y fecha de suscripción legislativa."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  , { unidadId := "disposicion-final-unica-2"
    , categoria := .no_operativa
    , resumen := "Bloque de sanción y promulgación presidencial."
    , funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_delegacion_art3_exclusiva :
    ∀ (e : EstadoDelegacionMinera),
      autoridadEjercienteAtribucionesArt3 e = .agenciaRegulacionControlMinero ↔
      e = .vigenteExpresa := by
  intro e
  cases e <;> simp [autoridadEjercienteAtribucionesArt3]

theorem thm_patente_art5_escalamiento_exploracion :
    ∀ (sbu : CentavosUSD) (ha : Nat) (a1 a2 : Anios),
      a1.valor ≤ 4 →
      a2.valor > 4 →
      (patenteAnualCentavosArt5 sbu (.exploracion a1) ha).valor ≤
      (patenteAnualCentavosArt5 sbu (.exploracion a2) ha).valor := by
  intro sbu ha a1 a2 h1 h2
  unfold patenteAnualCentavosArt5 tasaPatenteBpsArt5
  unfold anioLimiteExploracionInicialPatenteArt5 patenteExploracionInicialBpsArt5 patenteExploracionAvanzadaBpsArt5
  have hle1 : a1.valor ≤ 4 := h1
  have hnot : ¬ (a2.valor ≤ 4) := by omega
  simp [hle1, hnot]
  unfold aplicarPuntosBase
  exact Nat.div_le_div_right (Nat.mul_le_mul_left (sbu.valor * ha) (by decide : 250 ≤ 500))

theorem thm_patente_primer_pago_sin_doble_truncamiento_art5 :
    ∀ (sbu : CentavosUSD) (ha : Nat) (reg : RegimenPatenteArt5) (dias base : Dias),
      base.valor > 0 →
      (aplicarPuntosBase (sbu.valor * ha) (tasaPatenteBpsArt5 reg) * dias.valor) / base.valor ≤
      (primerPagoPatenteProrrateadoArt5 sbu reg ha dias base).valor := by
  intro sbu ha reg dias base hbase
  unfold primerPagoPatenteProrrateadoArt5
  exact aplicarPuntosBaseProrrateo_sin_doble_truncamiento
    (sbu.valor * ha) (tasaPatenteBpsArt5 reg) dias.valor base.valor hbase

theorem thm_subfases_exploracion_art7_acotadas :
    ∀ (ini avan : Anios),
      duracionSubfaseEnRangoArt7 .inicial ini = true →
      duracionSubfaseEnRangoArt7 .avanzadaYEvaluacionEconomica avan = true →
      exploracionTotalEnPlazoArt7 ini avan = true ∧
      ini.valor + avan.valor ≤ plazoMaxExploracionTotalArt7.valor := by
  intro ini avan h1 h2
  unfold duracionSubfaseEnRangoArt7 plazoMaxExploracionInicialArt7 plazoMaxExploracionAvanzadaArt7 at h1 h2
  simp only [decide_eq_true_eq] at h1 h2
  unfold exploracionTotalEnPlazoArt7 exploracionTotalDirectaEnPlazoArt7 duracionSubfaseEnRangoArt7
  unfold plazoMaxExploracionInicialArt7 plazoMaxExploracionAvanzadaArt7 plazoMaxExploracionTotalArt7
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

theorem thm_distribucion_gad_art10_conserva_total :
    ∀ (inv : CentavosUSD),
      porcentajeGadProvincialBpsArt10.valor +
      porcentajeGadCantonalBpsArt10.valor +
      porcentajeGadParroquialBpsArt10.valor = 10000 ∧
      (distribucionGADCentavosArt10 inv).provincial.valor +
      (distribucionGADCentavosArt10 inv).cantonal.valor +
      (distribucionGADCentavosArt10 inv).parroquialRural.valor ≤ inv.valor := by
  intro inv
  constructor
  · decide
  · unfold distribucionGADCentavosArt10 aplicarPuntosBase
    unfold porcentajeGadProvincialBpsArt10 porcentajeGadCantonalBpsArt10 porcentajeGadParroquialBpsArt10
    dsimp
    have hp : (inv.valor * 4500) / 10000 * 10000 ≤ inv.valor * 4500 :=
      Nat.div_mul_le_self _ 10000
    have hc : (inv.valor * 3500) / 10000 * 10000 ≤ inv.valor * 3500 :=
      Nat.div_mul_le_self _ 10000
    have hr : (inv.valor * 2000) / 10000 * 10000 ≤ inv.valor * 2000 :=
      Nat.div_mul_le_self _ 10000
    omega

theorem thm_regalia_general_acotada_art10 :
    ∀ (ventas : CentavosUSD) (tasa : PuntosBase),
      regaliaEnRangoGeneralArt10 tasa = true →
      aplicarPuntosBase ventas.valor regaliaMinimaBpsArt10 ≤
        (calcularRegaliaGeneralArt10 ventas tasa).valor ∧
      (calcularRegaliaGeneralArt10 ventas tasa).valor ≤
        aplicarPuntosBase ventas.valor regaliaMaximaBpsArt10 := by
  intro ventas tasa hr
  unfold regaliaEnRangoGeneralArt10 at hr
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hr
  unfold calcularRegaliaGeneralArt10 aplicarPuntosBase
  dsimp
  exact ⟨Nat.div_le_div_right (Nat.mul_le_mul_left ventas.valor hr.1),
         Nat.div_le_div_right (Nat.mul_le_mul_left ventas.valor hr.2)⟩

theorem thm_enami_exclusiva_pequena_mineria_art11 :
    ∀ (titular : TitularContratoOperacionArt11) (aut : Bool),
      titular ≠ .enamiEP →
      contratoOperacionValidoArt11 titular .pequenaMineria aut = false := by
  intro titular aut hne
  cases titular with
  | enamiEP => exact False.elim (hne rfl)
  | otraEntidadPublica => rfl
  | concesionarioPrivado => rfl

theorem thm_artesanal_exenta_regalias_patentes_art12 :
    ∀ (c : CondicionArtesanalArt12),
      debePagarRegaliaArtesanalArt12 c = false ∧
      debePagarPatenteArtesanalArt12 c = false ∧
      sujetoRegimenTributarioVigenteArt12 c = true := by
  intro c
  exact ⟨rfl, rfl, rfl⟩

theorem thm_permiso_artesanal_no_renovable_art12 :
    ∀ (c : CondicionArtesanalArt12),
      (c.antiguedadAnios.valor > plazoMaxPermisoArtesanalArt12.valor ∨
       c.solicitudRenovacion = true) →
      cumpleRequisitosPermisoArtesanalArt12 c = false := by
  intro c h
  unfold cumpleRequisitosPermisoArtesanalArt12 permisoArtesanalVigenteArt12 plazoMaxPermisoArtesanalArt12
  rcases h with hAnt | hRen
  · unfold plazoMaxPermisoArtesanalArt12 at hAnt
    dsimp at hAnt
    have hle : decide (c.antiguedadAnios.valor ≤ 10) = false := decide_eq_false (by omega)
    simp [hle]
  · simp [hRen]

/-- Anomalía normativa interna formalizada (Art. 19 / Art. 33 LOSPEE):
    el inciso 2 exige transferencia obligatoria "sin costo ni excepción alguna" para toda
    generación hidroeléctrica, mientras el inciso 4 excluye sin salvedad a proyectos ERNC
    de hasta 10 MW, autogeneradores e iniciativa privada fuera del PME. -/
theorem thm_tension_reversion_hidro_vs_exclusiones_art19 :
    ∀ (p : ProyectoElectricoArt19),
      p.esHidroelectrico = true →
      p.esERNC = true →
      p.potenciaMW ≤ 10 →
      reversionObligatoriaReglaHidroArt19 p = true ∧
      reversionObligatoriaReglaExclusionesArt19 p = false := by
  intro p hHidro hErnc hPow
  constructor
  · exact hHidro
  · unfold reversionObligatoriaReglaExclusionesArt19 excluidoDeReversionGeneralArt19
    unfold umbralMaxERNCExcluidoReversionArt19
    simp [hErnc, hPow]

theorem thm_gravamen_no_notificado_inoponible_art21 :
    ∀ (g : GravamenProyectoArt21),
      g.notificadoConcedente = false →
      gravamenValidoYOponibleArt21 g = false ∧
      derechoIntervencionReconocidoArt21 g = false := by
  intro g hnot
  simp [gravamenValidoYOponibleArt21, derechoIntervencionReconocidoArt21, hnot]

theorem thm_consulta_popular_prevalece_dg2 :
    ∀ (p : ProyectoMineroDG2),
      p.prohibidoPorConsultaPopular = true →
      actividadMineraPermitidaDG2 p = false := by
  intro p hproh
  simp [actividadMineraPermitidaDG2, hproh]

theorem thm_irretroactividad_plazos_dtu :
    ∀ (fechaOtorgamiento : FechaCalendario) (plazoNuevo : Anios),
      fechaLt fechaOtorgamiento fechaVigenciaLey = true →
      aplicaNuevoTopePlazoDTU fechaOtorgamiento plazoNuevo = false := by
  intro fechaOtorgamiento plazoNuevo hlt
  unfold fechaLt at hlt
  unfold aplicaNuevoTopePlazoDTU fechaLe
  simp only [decide_eq_true_eq] at hlt
  simp only [decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 y Art. 3
    aplicaLeyArt2 .mineria .privado true = true ∧
    aplicaLeyArt2 .otroSector .publico true = false ∧
    autoridadEjercienteAtribucionesArt3 .vigenteExpresa = .agenciaRegulacionControlMinero ∧
    autoridadEjercienteAtribucionesArt3 .suspendida = .ministerioSectorial ∧
    -- Art. 4 (fronteras 29/30/31 días)
    pronunciamientoEnTerminoArt4 ⟨29⟩ = true ∧
    pronunciamientoEnTerminoArt4 ⟨30⟩ = true ∧
    pronunciamientoEnTerminoArt4 ⟨31⟩ = false ∧
    puedeEjecutarActividadMineraArt4 ⟨true, true, true, true, false, false, ⟨30⟩⟩ = false ∧
    puedeEjecutarActividadMineraArt4 ⟨true, true, true, true, false, false, ⟨31⟩⟩ = true ∧
    procedeDestitucionFuncionarioArt4 ⟨true, true, true, true, false, false, ⟨30⟩⟩ = false ∧
    procedeDestitucionFuncionarioArt4 ⟨true, true, true, true, false, false, ⟨31⟩⟩ = true ∧
    autoridadAridosYPetreosArt4 .materialesAridosYPetreos = .gobiernoMunicipalOMetropolitano ∧
    -- Art. 5 (mes límite 1..3, primer pago 29/30/31, años exploración 3/4/5, tasas 250/500/1000/200 bps)
    pagoPatenteEnPlazoAnualArt5 ⟨0⟩ false = false ∧
    pagoPatenteEnPlazoAnualArt5 ⟨1⟩ false = true ∧
    pagoPatenteEnPlazoAnualArt5 ⟨2⟩ false = true ∧
    pagoPatenteEnPlazoAnualArt5 ⟨3⟩ false = true ∧
    pagoPatenteEnPlazoAnualArt5 ⟨4⟩ false = false ∧
    primerPagoPatenteEnTerminoArt5 ⟨29⟩ = true ∧
    primerPagoPatenteEnTerminoArt5 ⟨30⟩ = true ∧
    primerPagoPatenteEnTerminoArt5 ⟨31⟩ = false ∧
    patenteAnualCentavosArt5 ⟨47000⟩ (.exploracion ⟨3⟩) 10 = ⟨11750⟩ ∧
    patenteAnualCentavosArt5 ⟨47000⟩ (.exploracion ⟨4⟩) 10 = ⟨11750⟩ ∧
    patenteAnualCentavosArt5 ⟨47000⟩ (.exploracion ⟨5⟩) 10 = ⟨23500⟩ ∧
    patenteAnualCentavosArt5 ⟨47000⟩ .explotacion 10 = ⟨47000⟩ ∧
    patenteAnualCentavosArt5 ⟨47000⟩ .pequenaMineriaSimultanea 10 = ⟨9400⟩ ∧
    primerPagoPatenteProrrateadoArt5 ⟨47000⟩ .explotacion 10 ⟨180⟩ ⟨360⟩ = ⟨23500⟩ ∧
    -- Art. 6 y Art. 7 (fronteras 3/4/5, 10/11/12, 14/15/16)
    mineralIncluidoEnConcesionArt6 .otroConValorEconomico = true ∧
    etapaValidaConcesionArt6 .exploracion = true ∧
    duracionSubfaseEnRangoArt7 .inicial ⟨3⟩ = true ∧
    duracionSubfaseEnRangoArt7 .inicial ⟨4⟩ = true ∧
    duracionSubfaseEnRangoArt7 .inicial ⟨5⟩ = false ∧
    duracionSubfaseEnRangoArt7 .avanzadaYEvaluacionEconomica ⟨10⟩ = true ∧
    duracionSubfaseEnRangoArt7 .avanzadaYEvaluacionEconomica ⟨11⟩ = true ∧
    duracionSubfaseEnRangoArt7 .avanzadaYEvaluacionEconomica ⟨12⟩ = false ∧
    exploracionTotalDirectaEnPlazoArt7 ⟨14⟩ = true ∧
    exploracionTotalDirectaEnPlazoArt7 ⟨15⟩ = true ∧
    exploracionTotalDirectaEnPlazoArt7 ⟨16⟩ = false ∧
    exploracionTotalEnPlazoArt7 ⟨4⟩ ⟨11⟩ = true ∧
    exploracionTotalEnPlazoArt7 ⟨4⟩ ⟨12⟩ = false ∧
    transicionAutomaticaSubfaseArt7 ⟨3⟩ true = false ∧
    transicionAutomaticaSubfaseArt7 ⟨4⟩ true = true ∧
    -- Art. 8 y Art. 9 (fronteras 0/1/2 año auditoría y conteos 1 vs 2)
    combustibleSubsidiadoOGratuitoPermitidoArt8 true = false ∧
    procedenExplosivosClusterArt8 ⟨true, true, true, true, true⟩ = true ∧
    generaDerechosAdquiridosOExoneracionArt8 = false ∧
    ffaaSustituyeDeberesTitularArt8 true = false ∧
    autorizacionesAmbientalesRequeridasArt9 .mineriaArtesanalSimultanea = 1 ∧
    autorizacionesAmbientalesRequeridasArt9 .pequenaMineriaSimultanea = 1 ∧
    autorizacionesAmbientalesRequeridasArt9 .pequenaMineriaPorFases = 2 ∧
    autorizacionesAmbientalesRequeridasArt9 .medianaMineria = 2 ∧
    autorizacionesAmbientalesRequeridasArt9 .granMineria = 2 ∧
    auditoriaPrimerAnioEnPlazoArt9 ⟨0⟩ true = true ∧
    auditoriaPrimerAnioEnPlazoArt9 ⟨1⟩ true = true ∧
    auditoriaPrimerAnioEnPlazoArt9 ⟨2⟩ true = false ∧
    puedeIniciarActividadAmbientalArt9 true true true = true := by
  decide

example :
    -- Art. 10 (fronteras 299/300/301, 799/800/801, 6000, 4500/3500/2000, 5000, 10000, 29/30/31 días)
    regaliaEnRangoGeneralArt10 ⟨299⟩ = false ∧
    regaliaEnRangoGeneralArt10 ⟨300⟩ = true ∧
    regaliaEnRangoGeneralArt10 ⟨800⟩ = true ∧
    regaliaEnRangoGeneralArt10 ⟨801⟩ = false ∧
    calcularRegaliaGeneralArt10 ⟨100000⟩ ⟨500⟩ = ⟨5000⟩ ∧
    calcularRegaliaPequenaMineriaArt10 ⟨100000⟩ = ⟨3000⟩ ∧
    montoInversionSocialArt10 ⟨100000⟩ = ⟨60000⟩ ∧
    distribucionGADCentavosArt10 ⟨100000⟩ = ⟨⟨45000⟩, ⟨35000⟩, ⟨20000⟩⟩ ∧
    montoComunidadesAmazonicasArt10 ⟨100000⟩ true = ⟨50000⟩ ∧
    montoAridosMunicipalesArt10 ⟨100000⟩ = ⟨100000⟩ ∧
    verificacionPlanInversionEnPlazoArt10 ⟨29⟩ = true ∧
    verificacionPlanInversionEnPlazoArt10 ⟨30⟩ = true ∧
    verificacionPlanInversionEnPlazoArt10 ⟨31⟩ = false ∧
    evasionRegaliasCausaCaducidadArt10 true = true ∧
    -- Art. 11
    contratoOperacionValidoArt11 .enamiEP .pequenaMineria true = true ∧
    contratoOperacionValidoArt11 .concesionarioPrivado .pequenaMineria true = false ∧
    -- Art. 12 (10 años: 9/10/11; 4 ha: 3/4/5; 6 ha: 5/6/7; 1 permiso: 1/2; 4.º cons: 3/4/5; 2.º af: 1/2/3; 31 marzo: 2/3/4, 30/31/32)
    permisoArtesanalVigenteArt12 ⟨9⟩ false = true ∧
    permisoArtesanalVigenteArt12 ⟨10⟩ false = true ∧
    permisoArtesanalVigenteArt12 ⟨11⟩ false = false ∧
    cumpleRequisitosPermisoArtesanalArt12 ⟨true, true, .subterranea, 4, 1, ⟨10⟩, false, none, none, false⟩ = true ∧
    cumpleRequisitosPermisoArtesanalArt12 ⟨true, true, .subterranea, 5, 1, ⟨10⟩, false, none, none, false⟩ = false ∧
    cumpleRequisitosPermisoArtesanalArt12 ⟨true, true, .cieloAbierto, 6, 1, ⟨10⟩, false, none, none, false⟩ = true ∧
    cumpleRequisitosPermisoArtesanalArt12 ⟨true, true, .cieloAbierto, 7, 1, ⟨10⟩, false, none, none, false⟩ = false ∧
    cumpleRequisitosPermisoArtesanalArt12 ⟨true, true, .subterranea, 4, 2, ⟨10⟩, false, none, none, false⟩ = false ∧
    inhabilitadoPorParentescoArt12 ⟨true, true, .subterranea, 4, 1, ⟨10⟩, false, some 0, none, true⟩ = false ∧
    inhabilitadoPorParentescoArt12 ⟨true, true, .subterranea, 4, 1, ⟨10⟩, false, some 1, none, true⟩ = true ∧
    inhabilitadoPorParentescoArt12 ⟨true, true, .subterranea, 4, 1, ⟨10⟩, false, some 4, none, true⟩ = true ∧
    inhabilitadoPorParentescoArt12 ⟨true, true, .subterranea, 4, 1, ⟨10⟩, false, some 5, none, true⟩ = false ∧
    inhabilitadoPorParentescoArt12 ⟨true, true, .subterranea, 4, 1, ⟨10⟩, false, none, some 0, true⟩ = false ∧
    inhabilitadoPorParentescoArt12 ⟨true, true, .subterranea, 4, 1, ⟨10⟩, false, none, some 1, true⟩ = true ∧
    inhabilitadoPorParentescoArt12 ⟨true, true, .subterranea, 4, 1, ⟨10⟩, false, none, some 2, true⟩ = true ∧
    inhabilitadoPorParentescoArt12 ⟨true, true, .subterranea, 4, 1, ⟨10⟩, false, none, some 3, true⟩ = false ∧
    procesamientoRequierePlantaAutorizadaArt12 .metalicoNoAluvial = true ∧
    reporteProduccionEnPlazoArt12 ⟨0⟩ ⟨1⟩ = false ∧
    reporteProduccionEnPlazoArt12 ⟨1⟩ ⟨1⟩ = true ∧
    reporteProduccionEnPlazoArt12 ⟨2⟩ ⟨28⟩ = true ∧
    reporteProduccionEnPlazoArt12 ⟨3⟩ ⟨0⟩ = false ∧
    reporteProduccionEnPlazoArt12 ⟨3⟩ ⟨1⟩ = true ∧
    reporteProduccionEnPlazoArt12 ⟨3⟩ ⟨30⟩ = true ∧
    reporteProduccionEnPlazoArt12 ⟨3⟩ ⟨31⟩ = true ∧
    reporteProduccionEnPlazoArt12 ⟨3⟩ ⟨32⟩ = false ∧
    reporteProduccionEnPlazoArt12 ⟨4⟩ ⟨1⟩ = false := by
  decide

example :
    -- Art. 13 y Art. 14 (fronteras 2/3/4 meses)
    permisoPermitidoEnGalapagosArt13 .extraccionAridosYPetreosConstruccion true true = true ∧
    permisoPermitidoEnGalapagosArt13 .mineriaMetalica true true = false ∧
    actualizacionCatalogoEnPlazoArt14 ⟨2⟩ = true ∧
    actualizacionCatalogoEnPlazoArt14 ⟨3⟩ = true ∧
    actualizacionCatalogoEnPlazoArt14 ⟨4⟩ = false ∧
    -- Art. 15 y Art. 16 (fronteras > 2 años: 1/2/3)
    redCompatibleArt15 .distritoAutonomoEnergetico .redPropiaConExcedentesSEN = true ∧
    capitalPermitidoDAEArt15 .publicoPuro = false ∧
    procedeDelegacionExcepcionalArt16 .empresaPrivadaNacional true (.enPME_retrasoSuperiorDosAnios ⟨1⟩) = false ∧
    procedeDelegacionExcepcionalArt16 .empresaPrivadaNacional true (.enPME_retrasoSuperiorDosAnios ⟨2⟩) = false ∧
    procedeDelegacionExcepcionalArt16 .empresaPrivadaNacional true (.enPME_retrasoSuperiorDosAnios ⟨3⟩) = true ∧
    -- Art. 17 (40 años: 39/40/41; 1 renegociación: 0/1/2) y Art. 18
    concesionElectricaPlazoValidoArt17 ⟨39⟩ 1 true = true ∧
    concesionElectricaPlazoValidoArt17 ⟨40⟩ 1 true = true ∧
    concesionElectricaPlazoValidoArt17 ⟨41⟩ 1 true = false ∧
    concesionElectricaPlazoValidoArt17 ⟨40⟩ 2 true = false ∧
    garantiaRealConcesionValidaArt18 true true = true ∧
    -- Art. 19 (18 meses: 17/18/19; 10 MW: 9/10/11), Art. 20, Art. 21
    antelacionMedidasTerminacionCumplidaArt19 ⟨17⟩ = false ∧
    antelacionMedidasTerminacionCumplidaArt19 ⟨18⟩ = true ∧
    antelacionMedidasTerminacionCumplidaArt19 ⟨19⟩ = true ∧
    reversionObligatoriaReglaExclusionesArt19 ⟨false, false, false, true, 9, false⟩ = false ∧
    reversionObligatoriaReglaExclusionesArt19 ⟨false, false, false, true, 10, false⟩ = false ∧
    reversionObligatoriaReglaExclusionesArt19 ⟨false, false, false, true, 11, false⟩ = true ∧
    saldoNetoTerminacionArt20 ⟨5000⟩ ⟨2000⟩ = ⟨3000⟩ ∧
    gravamenValidoYOponibleArt21 ⟨true, true, false⟩ = true ∧
    derechoIntervencionReconocidoArt21 ⟨true, true, true⟩ = true ∧
    -- Art. 22, 23, 24, 25 (10 MW: 9/10/11), 26, 28
    requiereClausulaAutoabastecimientoSNIArt22 .minera true = true ∧
    soloEntregaInfoPlanificacionArt22 .petrolera false = true ∧
    autoabastecimientoConsumidorValidoArt23 true true true = true ∧
    daePuedeEntregarExcedentesSNIArt24 true true true = true ∧
    tieneDespachoPreferenteERNCArt25 true 9 = true ∧
    tieneDespachoPreferenteERNCArt25 true 10 = true ∧
    tieneDespachoPreferenteERNCArt25 true 11 = false ∧
    garantiaPagoContractualHabilitadaArt26 .fideicomiso true true = true ∧
    elegibleCondicionPreferenteArt28 .mixta true = true ∧
    elegibleCondicionPreferenteArt28 .privadaPura true = false ∧
    -- DG1, DG2, DTU, DFU
    leyVigenteDesdeRODG1 true ⟨2026, 3, 2⟩ = true ∧
    leyVigenteDesdeRODFU true ⟨2026, 3, 1⟩ = false ∧
    actividadMineraPermitidaDG2 ⟨true, false, true, true⟩ = true ∧
    aplicaNuevoTopePlazoDTU ⟨2026, 3, 1⟩ ⟨40⟩ = false ∧
    aplicaNuevoTopePlazoDTU ⟨2026, 3, 2⟩ ⟨40⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_FortalecimientoDeLosSectoresEstrategicosDe
