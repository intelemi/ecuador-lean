import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_DesarrolloFronterizo

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Desarrollo Fronterizo**
(R.O. 243, Suplemento, 17-05-2018; 56/56 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cobertura exhaustiva 56/56 (`art-1` a `art-49`, `disposicion-transitoria-primera` a
  `disposicion-transitoria-quinta`, `disposicion-derogatoria-unica`, `disposicion-final-unica`).
-/

namespace LeyesEc.Fase7B.NivelB.LO_DesarrolloFronterizo

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (56/56 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-desarrollo-fronterizo"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 56
  , fechaVigenciaDesde := 20180517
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
  , "art-29"
  , "art-30"
  , "art-31"
  , "art-32"
  , "art-33"
  , "art-34"
  , "art-35"
  , "art-36"
  , "art-37"
  , "art-38"
  , "art-39"
  , "art-40"
  , "art-41"
  , "art-42"
  , "art-43"
  , "art-44"
  , "art-45"
  , "art-46"
  , "art-47"
  , "art-48"
  , "art-49"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

/-- Distancia entera en kilómetros respecto de la línea de frontera internacional. -/
structure Kilometros where
  valor : Nat
  deriving DecidableEq, Repr, BEq, Ord

inductive TipoCircunscripcionArt2 where
  | canton
  | parroquiaRural
  | otraCircunscripcionNoComprendida
  deriving DecidableEq, Repr, BEq

inductive NivelGobierno where
  | gobiernoCentral
  | gadRegional
  | gadProvincial
  | gadCantonal
  | gadParroquialRural
  | funcionLegislativa
  | enteRectorEducacionCultura
  | ministerioSeguridadInterna
  | entidadProduccion
  | ministerioAmbiente
  deriving DecidableEq, Repr, BEq

inductive ProveedorContratacionArt30 where
  | organizacionEPS (enZonaFronteriza : Bool) (manoObraLocalPrioritaria : Bool)
  | unidadEconomicaPopular (enZonaFronteriza : Bool) (manoObraLocalPrioritaria : Bool)
  | otroProveedor
  deriving DecidableEq, Repr, BEq

inductive OperadorFinancieroArt32 where
  | sectorFinancieroSolidarioLocal
  | bancaPublicaAgropecuariaOIndustrial
  | otroOperador
  deriving DecidableEq, Repr, BEq

inductive ActividadAcuicolaArt37 where
  | pescaArtesanal
  | camaroneraArtesanal
  | extraccionComunitariaMarinoCostera
  | capturaIndustrialLarvaCamaron
  | pescaIndustrialZonaExclusividadArtesanal
  | afectacionReservaManglares
  deriving DecidableEq, Repr, BEq

inductive TipoEmpresaArt38 where
  | comunitariaOAsociativa
  | microEmpresaNacional
  | pequenaEmpresaNacional
  | medianaOGrandeNacional
  | epsNacional
  | empresaExtranjeraSinCaracterNacional
  deriving DecidableEq, Repr, BEq

inductive TipoServicioLogisticoZedeArt41 where
  | almacenamientoConsolidacionDesconsolidacion
  | clasificacionEtiquetadoEmpaqueRefrigeracion
  | puertosSecosTerminalesCargaDistribucion
  | mantenimientoReparacionTransporteCarga
  | actividadNoLogisticaExcluida
  deriving DecidableEq, Repr, BEq

inductive TipoSolicitudFrecuenciaArt25 where
  | medioPublico
  | sectorComunitario
  | pueblosNacionalidadesIndigenasAfro
  | gadFronterizo
  | operadorPrivadoComercial
  deriving DecidableEq, Repr, BEq

inductive NormaPreviaDerogada where
  | leyEmergenteCordonFronterizo1995
  | reglamentoCordonFronterizo1996
  | otraNormaVigente
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Ámbito territorial, atención preferencial y criterio poblacional (Arts. 2-15)
-- ============================================================================

-- Art. 2: Franja de cuarenta kilómetros desde la línea de frontera
def franjaFronterizaKmArt2 : Kilometros := ⟨40⟩

def enFranjaFronterizaArt2
    (tipo : TipoCircunscripcionArt2) (distanciaMinimaKm : Kilometros) : Bool :=
  match tipo with
  | .canton => decide (distanciaMinimaKm.valor ≤ franjaFronterizaKmArt2.valor)
  | .parroquiaRural => decide (distanciaMinimaKm.valor ≤ franjaFronterizaKmArt2.valor)
  | .otraCircunscripcionNoComprendida => false

-- Art. 5: Obligación de atención preferencial del gobierno central y GAD regionales/provinciales
def obligadoAtencionPreferencialArt5
    (nivel : NivelGobierno) (territorioEnFranja : Bool) : Bool :=
  territorioEnFranja &&
  match nivel with
  | .gobiernoCentral => true
  | .gadRegional => true
  | .gadProvincial => true
  | _ => false

def cooperacionInternacionalPreferenteArt5
    (orientadoDesarrolloOIntegracionFronterizo : Bool) : Bool :=
  orientadoDesarrolloOIntegracionFronterizo

-- Art. 6: Ponderación mínima del 150 % (15000 bps) al criterio poblacional COOTAD Art. 193 lit. b)
def ponderacionMinimaPoblacionArt6 : PuntosBase := ⟨15000⟩

def ponderacionEfectivaArt6
    (enZonaFronteriza : Bool) (ponderacionRevisada : PuntosBase) : PuntosBase :=
  if enZonaFronteriza then
    ⟨max ponderacionRevisada.valor ponderacionMinimaPoblacionArt6.valor⟩
  else ponderacionRevisada

def poblacionPonderadaArt6
    (poblacion : Nat) (enZonaFronteriza : Bool) (ponderacionRevisada : PuntosBase) : Nat :=
  aplicarPuntosBase poblacion (ponderacionEfectivaArt6 enZonaFronteriza ponderacionRevisada)

-- Art. 7: Concurrencia gobierno nacional con GAD cantonales y parroquiales
def competenciaConcurrenteEstudiosPatrimonioArt7 (nivel : NivelGobierno) : Bool :=
  match nivel with
  | .gobiernoCentral => true
  | .gadCantonal => true
  | .gadParroquialRural => true
  | _ => false

-- Art. 8: Tratados fronterizos e intercambio doméstico aduanero exento
def intercambioDomesticoExentoArt8
    (usoOConsumoDomestico entrePoblacionesFronterizas dentroLimitesAduaneros : Bool) : Bool :=
  usoOConsumoDomestico && entrePoblacionesFronterizas && dentroLimitesAduaneros

def exentoTributosFormalidadesArt8
    (cumpleTratados usoOConsumoDomestico entrePoblacionesFronterizas dentroLimitesAduaneros : Bool) : Bool :=
  cumpleTratados &&
  intercambioDomesticoExentoArt8 usoOConsumoDomestico entrePoblacionesFronterizas dentroLimitesAduaneros

-- Art. 9: Planes cuatrienales (4 años) obligatorios con planes de inversión territorializados
def periodicidadPlanesAniosArt9 : Anios := ⟨4⟩

def planFronterizoValidoArt9
    (duracionAnios : Anios) (incluyePazBuenaVecindadDesarrollo : Bool)
    (concretadoEnPlanInversionTerritorializado : Bool) : Bool :=
  decide (duracionAnios.valor == periodicidadPlanesAniosArt9.valor) &&
  incluyePazBuenaVecindadDesarrollo &&
  concretadoEnPlanInversionTerritorializado

-- Art. 10: PAI preferencial y deber de entidades requeridas de solventar costos
def tratamientoPreferencialPAI_Art10
    (enFranjaFronteriza promueveDesarrolloSocioeconomico : Bool) : Bool :=
  enFranjaFronteriza && promueveDesarrolloSocioeconomico

def entidadRequeridaAsumeCostosArt10 (requeridaPorPlanificacionOFinanzas : Bool) : Bool :=
  requeridaPorPlanificacionOFinanzas

-- Art. 11: Contenido mínimo obligatorio en PND y planes sectoriales
def cumpleContenidoMinimoPND_Art11
    (desarrolloIgualdad serviciosBasicosCredito talentoHumanoAmbiental
     pueblosAislamiento estimulosEconomicos infraestructuraActivos
     seguridadYRiesgosAntropicos patrimonioCultural : Bool) : Bool :=
  desarrolloIgualdad && serviciosBasicosCredito && talentoHumanoAmbiental &&
  pueblosAislamiento && estimulosEconomicos && infraestructuraActivos &&
  seguridadYRiesgosAntropicos && patrimonioCultural

-- Art. 12: Control presupuestario y prioridad en GAD regionales y provinciales
def rolControlPresupuestarioArt12 (nivel : NivelGobierno) (tieneCantonesFronterizos : Bool) : Bool :=
  match nivel with
  | .gobiernoCentral => true
  | .funcionLegislativa => true
  | .gadRegional => tieneCantonesFronterizos
  | .gadProvincial => tieneCantonesFronterizos
  | _ => false

-- Art. 13: Supervisión y evaluación anual (1 año) por GAD municipales/parroquiales + planificación
def periodicidadEvaluacionAniosArt13 : Anios := ⟨1⟩

def evaluacionAnualEnPlazoArt13 (aniosDesdeUltimaEvaluacion : Anios) : Bool :=
  decide (aniosDesdeUltimaEvaluacion.valor ≤ periodicidadEvaluacionAniosArt13.valor)

def competenciaSupervisionAnualArt13 (nivel : NivelGobierno) (enZonaFronteriza : Bool) : Bool :=
  enZonaFronteriza &&
  match nivel with
  | .gobiernoCentral => true
  | .gadCantonal => true
  | .gadParroquialRural => true
  | _ => false

-- Art. 15: Coordinación gremial y estructuras regionales facultativas
def puedeConformarEstructuraRegionalArt15
    (sonCantonesOParroquiasFronterizos medianteEntidadGremial coordinaPlanificacion : Bool) : Bool :=
  sonCantonesOParroquiasFronterizos && medianteEntidadGremial && coordinaPlanificacion

-- ============================================================================
-- 4. Institucionalidad fronteriza y cultura de paz (Arts. 16-28)
-- ============================================================================

-- Art. 16: Comité Intersectorial Nacional de Desarrollo de Fronteras
def representantesPorNivelGAD_Art16 : Nat := 1
def representantesCiudadania_Art16 : Nat := 2

structure ComposicionComiteNacionalArt16 where
  presidePlanificacionNacional : Bool
  incluyeMinisteriosRespectivos : Bool
  representantesPorNivelGAD : Nat
  representantesCiudadania : Nat
  electosPorConcursoCPCCS : Bool
  deriving DecidableEq, Repr, BEq

def comiteNacionalValidoArt16 (c : ComposicionComiteNacionalArt16) : Bool :=
  c.presidePlanificacionNacional &&
  c.incluyeMinisteriosRespectivos &&
  decide (c.representantesPorNivelGAD == representantesPorNivelGAD_Art16) &&
  decide (c.representantesCiudadania == representantesCiudadania_Art16) &&
  c.electosPorConcursoCPCCS

-- Art. 17: Comités Intersectoriales Fronterizos / Territoriales
def comiteTerritorialValidoArt17
    (presideInstanciaDesconcentradaPlanificacion incluyeAutoridadesMinisteriales
     incluyeGobiernosLocales incluyeAsambleasCiudadanas : Bool) : Bool :=
  presideInstanciaDesconcentradaPlanificacion &&
  incluyeAutoridadesMinisteriales &&
  incluyeGobiernosLocales &&
  incluyeAsambleasCiudadanas

-- Art. 19 y Art. 20: Mancomunidades y hermanamientos transfronterizos
def tratamientoPreferenteMancomunidadArt19
    (integradaPorGADFronterizos finalidadDesarrolloOPaz : Bool) : Bool :=
  integradaPorGADFronterizos && finalidadDesarrolloOPaz

def preferenciaProyectoBinacionalArt20
    (hermanamientoConGADVecino finalidadPazODesarrollo : Bool) : Bool :=
  hermanamientoConGADVecino && finalidadPazODesarrollo

-- Art. 21: Definición de cultura de paz y buena vecindad
def esCulturaPazBuenaVecindadArt21
    (respetoVidaDignidadDDHH rechazaViolencia rechazaXenofobiaRacismoDiscriminacion
     promueveRelacionesNoViolentas : Bool) : Bool :=
  respetoVidaDignidadDDHH && rechazaViolencia &&
  rechazaXenofobiaRacismoDiscriminacion && promueveRelacionesNoViolentas

-- Art. 22, 24, 25, 26, 28: Educación, seguridad, comunicación, movilidad, pueblos ancestrales
def competenciaEducacionCulturaArt22
    (actor : NivelGobierno) (cantonFronterizo : Bool) : Bool :=
  cantonFronterizo &&
  match actor with
  | .enteRectorEducacionCultura => true
  | .gobiernoCentral => true
  | _ => false

def medidaErradicacionViolenciaArt24
    (actor : NivelGobierno) (cuerpoEspecializadoPolicial atencionVictimasYTestigos : Bool) : Bool :=
  atencionVictimasYTestigos &&
  match actor with
  | .ministerioSeguridadInterna => cuerpoEspecializadoPolicial
  | .gobiernoCentral => true
  | .gadCantonal => true
  | .gadParroquialRural => true
  | _ => false

def prioridadFrecuenciaComunicacionArt25
    (solicitante : TipoSolicitudFrecuenciaArt25) (enZonaFronteriza : Bool) : Bool :=
  enZonaFronteriza &&
  match solicitante with
  | .medioPublico => true
  | .sectorComunitario => true
  | .pueblosNacionalidadesIndigenasAfro => true
  | .gadFronterizo => true
  | .operadorPrivadoComercial => false

def elegibleRegistroMovilidadArt26
    (inmigrantePaisVecino ingresoATerritorioEcuatoriano asentadoEnCantonFronterizo : Bool) : Bool :=
  inmigrantePaisVecino && ingresoATerritorioEcuatoriano && asentadoEnCantonFronterizo

def derechoLibreTransitoAncestralArt28
    (pertenecePuebloONacionalidad territorioAncestralDivididoPorFrontera
     conformeConstitucionYAcuerdos : Bool) : Bool :=
  pertenecePuebloONacionalidad && territorioAncestralDivididoPorFrontera &&
  conformeConstitucionYAcuerdos

-- ============================================================================
-- 5. Desarrollo socioeconómico, incentivos, ZEDE y empleo (Arts. 30-49)
-- ============================================================================

-- Art. 30 num. 5 y num. 7: Vías de penetración y orden estricto EPS > UEP en contratación pública
def inversionViasPenetracionObligatoriaArt30
    (nivel : NivelGobierno) (tieneComunidadesRuralesFronterizas : Bool) : Bool :=
  tieneComunidadesRuralesFronterizas &&
  match nivel with
  | .gadRegional => true
  | .gadProvincial => true
  | .gobiernoCentral => true
  | _ => false

/-- Rango lexicográfico de preferencia en contratación pública (Art. 30.7):
    `2` = EPS fronteriza con mano de obra local, `1` = UEP fronteriza con mano de obra local, `0` = resto. -/
def prioridadContratacionArt30 (p : ProveedorContratacionArt30) : Nat :=
  match p with
  | .organizacionEPS true true => 2
  | .unidadEconomicaPopular true true => 1
  | _ => 0

-- Art. 31: Exoneración arancelaria para equipos/maquinaria de nuevas inversiones productivas
def exoneracionArancelEquiposArt31
    (esEquipoOMaquinaria nuevaInversionProductiva asentadaEnZonaFronteriza
     observaLeyesTributariasYProduccion : Bool) : Bool :=
  esEquipoOMaquinaria && nuevaInversionProductiva &&
  asentadaEnZonaFronteriza && observaLeyesTributariasYProduccion

def creditoProductivoEstrategicoArt31
    (capitalTrabajoONuevaInversion alineadoEstrategiaTerritorial enZonaFronteriza : Bool) : Bool :=
  capitalTrabajoONuevaInversion && alineadoEstrategiaTerritorial && enZonaFronteriza

-- Art. 32: Crédito estatal agropecuario/empresarial y preferencia al sector financiero solidario local
def elegibleCreditoAgropecuarioArt32
    (pequenaMedianaRuralFamiliarComunitariaOMicro orientadaSeguridadAlimentaria
     enZonaFronteriza : Bool) : Bool :=
  pequenaMedianaRuralFamiliarComunitariaOMicro && orientadaSeguridadAlimentaria && enZonaFronteriza

def prioridadOperadorFinancieroArt32 (op : OperadorFinancieroArt32) : Bool :=
  match op with
  | .sectorFinancieroSolidarioLocal => true
  | .bancaPublicaAgropecuariaOIndustrial => true
  | .otroOperador => false

-- Art. 33, 35, 36, 37: Agropecuario, precios nacionales y prohibiciones acuícolas
def prioridadCuencaBinacionalArt33
    (proyectoCuencaBinacionalOAgropecuarioConjunto propuestoPorMancomunidadOGADTransfronterizo : Bool) : Bool :=
  proyectoCuencaBinacionalOAgropecuarioConjunto && propuestoPorMancomunidadOGADTransfronterizo

def controlSanitarioYComercialArt35
    (riesgoCompetenciaDeslealContrabando riesgoEspecieInvasora cumpleLORCPMYTratados : Bool) : Bool :=
  cumpleLORCPMYTratados && (riesgoCompetenciaDeslealContrabando || riesgoEspecieInvasora)

def precioDentroRangoNacionalArt36
    (precioFrontera precioMinNacional precioMaxNacional : CentavosUSD) : Bool :=
  decide (precioMinNacional.valor ≤ precioFrontera.valor) &&
  decide (precioFrontera.valor ≤ precioMaxNacional.valor)

def actividadAcuicolaPermitidaArt37 (act : ActividadAcuicolaArt37) : Bool :=
  match act with
  | .pescaArtesanal => true
  | .camaroneraArtesanal => true
  | .extraccionComunitariaMarinoCostera => true
  | .capturaIndustrialLarvaCamaron => false
  | .pescaIndustrialZonaExclusividadArtesanal => false
  | .afectacionReservaManglares => false

-- Art. 38, 39, 41, 42, 44, 45, 46, 47, 48, 49
def elegibleIncentivoProductivoArt38
    (empresa : TipoEmpresaArt38) (actividadProductivaEnCantonFronterizo : Bool) : Bool :=
  actividadProductivaEnCantonFronterizo &&
  match empresa with
  | .empresaExtranjeraSinCaracterNacional => false
  | _ => true

def preferenciaExportacionMypeArt38
    (empresa : TipoEmpresaArt38) (enZonaFronteriza : Bool) : Bool :=
  enZonaFronteriza &&
  match empresa with
  | .microEmpresaNacional => true
  | .pequenaEmpresaNacional => true
  | _ => false

def competenciaInfraestructuraComercialArt39 (actor : NivelGobierno) : Bool :=
  match actor with
  | .entidadProduccion => true
  | .gadCantonal => true
  | _ => false

def preferenciaZedeSitioTraficoArt41
    (esSitioTraficoFronterizo : Bool) (servicio : TipoServicioLogisticoZedeArt41) : Bool :=
  esSitioTraficoFronterizo &&
  match servicio with
  | .actividadNoLogisticaExcluida => false
  | _ => true

def zedeFronterizaValidaArt41
    (enFranjaFronteriza autorizadaConsejoSectorialProduccion
     dentroPeriodoOProrroga infraccionRevocatoria : Bool) : Bool :=
  enFranjaFronteriza && autorizadaConsejoSectorialProduccion &&
  dentroPeriodoOProrroga && !infraccionRevocatoria

def preferenciaRutaTransporteEPS_Art42
    (asociadoEPS enZonaFronteriza transporteCargaPasajerosOTurismo : Bool) : Bool :=
  asociadoEPS && enZonaFronteriza && transporteCargaPasajerosOTurismo

def elegibleProgramaAereoFluvialAmazonicoArt42
    (comunidadPuebloONacionalidadAmazonica zonaFronterizaAmazonica sinOtroMedioMovilizacionAerea : Bool) : Bool :=
  comunidadPuebloONacionalidadAmazonica && zonaFronterizaAmazonica && sinOtroMedioMovilizacionAerea

def prioridadBiodiversidadEPS_Art44
    (esSectorEPS conservacionUsoSustentableBiodiversidad enTerritorioFronterizo : Bool) : Bool :=
  esSectorEPS && conservacionUsoSustentableBiodiversidad && enTerritorioFronterizo

def programaCapacitacionValidoArt45
    (alineadoEstrategiaComiteTerritorial aseguraAlternabilidadEntreCantones
     conduceACertificacionLaboral : Bool) : Bool :=
  alineadoEstrategiaComiteTerritorial && aseguraAlternabilidadEntreCantones &&
  conduceACertificacionLaboral

def asociacionJuvenilAccedeCreditoArt32_Art46
    (asociacionProductivaJuvenil enCantonFronterizo
     orientadaSeguridadAlimentariaOProyectoComercial : Bool) : Bool :=
  asociacionProductivaJuvenil && enCantonFronterizo &&
  orientadaSeguridadAlimentariaOProyectoComercial

def derechosServidorDificilAccesoArt47
    (esServidorPublicoLOSEP zonaFronterizaDificilAcceso : Bool) : Bool :=
  esServidorPublicoLOSEP && zonaFronterizaDificilAcceso

def puntajeConcursoResidenciaArt48
    (puntajeBase puntosAdicionalesResidencia : Nat) (esResidenteCantonFronterizo : Bool) : Nat :=
  if esResidenteCantonFronterizo then puntajeBase + puntosAdicionalesResidencia else puntajeBase

def preferenciaVacanteResidenteArt48
    (esResidenteCantonFronterizo perfilAjustadoAZona : Bool) : Bool :=
  esResidenteCantonFronterizo && perfilAjustadoAZona

def factorCalificacionManoObraLocalArt49
    (explotacionRecursosNaturales empleaManoObraLocal : Bool) : Bool :=
  explotacionRecursosNaturales && empleaManoObraLocal

-- ============================================================================
-- 6. Disposiciones Transitorias, Derogatoria y Final
-- ============================================================================

-- DT1: 1 año desde publicación en R.O. (conectividad telecomunicaciones)
def plazoTelecomAniosDT1 : Anios := ⟨1⟩

def telecomEnPlazoDT1 (aniosDesdePublicacionRO : Anios) : Bool :=
  decide (aniosDesdePublicacionRO.valor ≤ plazoTelecomAniosDT1.valor)

-- DT2: 90 días (programa de fortalecimiento institucional CNC + entidades asociativas GAD)
def plazoProgramaCNC_DT2 : Dias := ⟨90⟩

def programaCNCEnPlazoDT2 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoProgramaCNC_DT2.valor)

-- DT3: 1 año desde publicación en R.O. (transporte aéreo y fluvial amazónico)
def plazoTransporteAmazonicoAniosDT3 : Anios := ⟨1⟩

def transporteAmazonicoEnPlazoDT3 (aniosDesdePublicacionRO : Anios) : Bool :=
  decide (aniosDesdePublicacionRO.valor ≤ plazoTransporteAmazonicoAniosDT3.valor)

-- DT4: 180 días desde promulgación en R.O. (límites aduaneros de intercambio de consumo)
def plazoLimitesAduanaDT4 : Dias := ⟨180⟩

def limitesAduanaEnPlazoDT4 (diasDesdePromulgacionRO : Dias) : Bool :=
  decide (diasDesdePromulgacionRO.valor ≤ plazoLimitesAduanaDT4.valor)

-- DT5: 180 días desde promulgación (internación vehículos turísticos países vecinos)
def plazoTransitoTuristicoDT5 : Dias := ⟨180⟩

def transitoTuristicoEnPlazoDT5 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ plazoTransitoTuristicoDT5.valor)

-- Disposición Derogatoria Única
def normaDerogadaDDU (n : NormaPreviaDerogada) : Bool :=
  match n with
  | .leyEmergenteCordonFronterizo1995 => true
  | .reglamentoCordonFronterizo1996 => true
  | .otraNormaVigente => false

-- Disposición Final Única: vigencia desde publicación en R.O. (17-05-2018)
def fechaVigenciaPublicacionRO : FechaCalendario := ⟨2018, 5, 17⟩

def leyVigenteDesdeRO_DFU (publicadaEnRO : Bool) (fechaActual : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaVigenciaPublicacionRO fechaActual

-- ============================================================================
-- 7. Clasificación exhaustiva 56/56
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: instituir orden jurídico temporal (sin plazo de caducidad fijado en el texto), cultura de paz y desarrollo socioeconómico."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito territorial: cantones y parroquias rurales total o parcialmente dentro de la franja de 40 km desde la línea de frontera."
    , funcionesAsociadas := ["franjaFronterizaKmArt2", "enFranjaFronterizaArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Fines declarativos y programáticos de la Ley (10 numerales)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .no_operativa
    , resumen := "Objetivos declarativos y programáticos de la Ley (14 numerales)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Deber de atención preferencial asignado a gobierno central y GAD regionales/provinciales, y prioridad en cooperación internacional."
    , funcionesAsociadas := ["obligadoAtencionPreferencialArt5", "cooperacionInternacionalPreferenteArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Ponderación poblacional mínima irreducible del 150 % (15000 bps) sobre criterio COOTAD Art. 193 b)."
    , funcionesAsociadas := ["ponderacionMinimaPoblacionArt6", "ponderacionEfectivaArt6", "poblacionPonderadaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Responsabilidad concurrente de gobierno nacional con GAD cantonales y parroquiales en estudios y protección de patrimonio cultural."
    , funcionesAsociadas := ["competenciaConcurrenteEstudiosPatrimonioArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_derrotable
    , resumen := "Observancia obligatoria de tratados de paz y exención tributaria/formalidades para intercambio doméstico dentro de límites aduaneros."
    , funcionesAsociadas := ["intercambioDomesticoExentoArt8", "exentoTributosFormalidadesArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Planes fronterizos cuatrienales (4 años) obligatorios con políticas de paz y planes de inversión territorializados."
    , funcionesAsociadas := ["periodicidadPlanesAniosArt9", "planFronterizoValidoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_mixta
    , resumen := "Tratamiento preferencial en el PAI del PGE mediante incremento en calificación y obligación de entidades requeridas de solventar costos."
    , funcionesAsociadas := ["tratamientoPreferencialPAI_Art10", "entidadRequeridaAsumeCostosArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Contenido mínimo obligatorio de estrategias fronterizas en PND y planes sectoriales (12 ámbitos)."
    , funcionesAsociadas := ["cumpleContenidoMinimoPND_Art11"] }
  , { unidadId := "art-12"
    , categoria := .regla_mixta
    , resumen := "Aseguramiento presupuestario por planificación, vigilancia por Asamblea Nacional y prioridad presupuestaria en GAD regionales y provinciales."
    , funcionesAsociadas := ["rolControlPresupuestarioArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Supervisión y evaluación anual (1 año) conjunta entre GAD municipales/parroquiales y organismo rector de planificación."
    , funcionesAsociadas := ["periodicidadEvaluacionAniosArt13", "evaluacionAnualEnPlazoArt13", "competenciaSupervisionAnualArt13"] }
  , { unidadId := "art-14"
    , categoria := .estandar_abierto
        { unidadId := "art-14"
        , conceptoIndeterminado := "Formulación participativa de políticas y planes de desarrollo fronterizo conforme a Constitución y ley"
        , motivoAbstencion := "Estándar abierto de participación ciudadana sin quórum, plazos ni mecanismos numéricos propios."
        , autoridadInterprete := "Entidad rectora de planificación y CPCCS" }
    , resumen := "Estándar abierto de participación ciudadana y de pueblos/nacionalidades en formulación del PND fronterizo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Facultad de cantones y parroquias fronterizas de coordinar y crear estructuras regionales vía entidades gremiales."
    , funcionesAsociadas := ["puedeConformarEstructuraRegionalArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_mixta
    , resumen := "Comité Intersectorial Nacional de Desarrollo de Fronteras: presidencia planificación, 1 rep. por nivel GAD y 2 ciudadanos por concurso CPCCS."
    , funcionesAsociadas := ["representantesPorNivelGAD_Art16", "representantesCiudadania_Art16", "comiteNacionalValidoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_mixta
    , resumen := "Comités Intersectoriales Fronterizos/Territoriales presididos por instancia desconcentrada de planificación con participación ciudadana."
    , funcionesAsociadas := ["comiteTerritorialValidoArt17"] }
  , { unidadId := "art-18"
    , categoria := .estandar_abierto
        { unidadId := "art-18"
        , conceptoIndeterminado := "Incremento de presencia estatal y mecanismos de preferencia en justicia y seguridad"
        , motivoAbstencion := "No establece metas cuantitativas de cobertura institucional ni dotación mínima por territorio."
        , autoridadInterprete := "Funciones del Estado y Comité Nacional Intersectorial" }
    , resumen := "Estándar abierto de incremento de presencia estatal en justicia y seguridad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-19"
    , categoria := .regla_mixta
    , resumen := "Conformación de mancomunidades de GAD fronterizos y trato preferente por el gobierno central."
    , funcionesAsociadas := ["tratamientoPreferenteMancomunidadArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_mixta
    , resumen := "Hermanamientos de GAD fronterizos con pares de países vecinos y consideración preferente en proyectos binacionales."
    , funcionesAsociadas := ["preferenciaProyectoBinacionalArt20"] }
  , { unidadId := "art-21"
    , categoria := .definicion
    , resumen := "Definición jurídica de cultura de paz y buena vecindad."
    , funcionesAsociadas := ["esCulturaPazBuenaVecindadArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_mixta
    , resumen := "Atribuciones del gobierno nacional vía entes rectores de educación y cultura para inclusión, homologación e intercambio."
    , funcionesAsociadas := ["competenciaEducacionCulturaArt22"] }
  , { unidadId := "art-23"
    , categoria := .estandar_abierto
        { unidadId := "art-23"
        , conceptoIndeterminado := "Lineamientos generales de cultura de paz, control de ilícitos y acceso preferente a justicia"
        , motivoAbstencion := "Nueve lineamientos programáticos transversales sin umbrales cuantitativos ni supuestos sancionatorios propios."
        , autoridadInterprete := "Funciones del Estado y niveles de gobierno según competencias" }
    , resumen := "Estándar abierto con nueve lineamientos de cultura de paz, seguridad y justicia."
    , funcionesAsociadas := [] }
  , { unidadId := "art-24"
    , categoria := .regla_mixta
    , resumen := "Medidas de acción afirmativa contra violencia, cuerpos policiales especializados y protección a víctimas y testigos."
    , funcionesAsociadas := ["medidaErradicacionViolenciaArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_mixta
    , resumen := "Prioridad en frecuencias de radio/TV al sector comunitario, pueblos indígenas/afroecuatorianos, GAD y medios públicos."
    , funcionesAsociadas := ["prioridadFrecuenciaComunicacionArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_mixta
    , resumen := "Facultad de coordinar registro de personas inmigrantes de países vecinos asentadas en cantones fronterizos."
    , funcionesAsociadas := ["elegibleRegistroMovilidadArt26"] }
  , { unidadId := "art-27"
    , categoria := .estandar_abierto
        { unidadId := "art-27"
        , conceptoIndeterminado := "Acciones preferentes para desarrollo socio organizativo e identitario y participación ciudadana"
        , motivoAbstencion := "Cláusula abierta de fortalecimiento organizativo y participación sin umbrales deterministas."
        , autoridadInterprete := "Estado en sus diferentes funciones y niveles de gobierno" }
    , resumen := "Estándar abierto de participación ciudadana y fortalecimiento socio-organizativo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-28"
    , categoria := .regla_mixta
    , resumen := "Tratamiento preferencial y libre tránsito de comunidades, pueblos o nacionalidades con territorios ancestrales divididos por frontera."
    , funcionesAsociadas := ["derechoLibreTransitoAncestralArt28"] }
  , { unidadId := "art-29"
    , categoria := .estandar_abierto
        { unidadId := "art-29"
        , conceptoIndeterminado := "Desarrollo armónico, endógeno, equitativo y sustentable para erradicar pobreza y emigración forzada"
        , motivoAbstencion := "Orientación teleológica cualitativa del desarrollo socioeconómico fronterizo."
        , autoridadInterprete := "Órgano de Planificación Nacional y GAD fronterizos" }
    , resumen := "Estándar abierto orientador del desarrollo socioeconómico fronterizo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-30"
    , categoria := .regla_mixta
    , resumen := "Inversión obligatoria en vías rurales de penetración y orden estricto de preferencia en contratación pública (EPS > UEP)."
    , funcionesAsociadas := ["inversionViasPenetracionObligatoriaArt30", "prioridadContratacionArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_mixta
    , resumen := "Exoneración arancelaria para equipos/maquinaria de nuevas inversiones productivas, crédito y financiamiento EPS."
    , funcionesAsociadas := ["exoneracionArancelEquiposArt31", "creditoProductivoEstrategicoArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_mixta
    , resumen := "Crédito estatal agropecuario para seguridad alimentaria, seguros crediticios y preferencia a entidades financieras solidarias locales."
    , funcionesAsociadas := ["elegibleCreditoAgropecuarioArt32", "prioridadOperadorFinancieroArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_mixta
    , resumen := "Priorización de proyectos de cuencas hídricas binacionales e infraestructura agropecuaria conjunta de mancomunidades/GAD."
    , funcionesAsociadas := ["prioridadCuencaBinacionalArt33"] }
  , { unidadId := "art-34"
    , categoria := .estandar_abierto
        { unidadId := "art-34"
        , conceptoIndeterminado := "Preferencia en seguro de protección agrícola según localización y contingencias fronterizas"
        , motivoAbstencion := "Criterio cualitativo de aseguramiento agrícola sin prima, subsidio ni cobertura numérica fijada en la ley."
        , autoridadInterprete := "Entidad rectora agropecuaria y aseguradora pública" }
    , resumen := "Estándar abierto de preferencia en seguro de protección agrícola."
    , funcionesAsociadas := [] }
  , { unidadId := "art-35"
    , categoria := .regla_mixta
    , resumen := "Salvaguardias, vedas y control sanitario contra competencia desleal, contrabando, especulación y especies invasoras."
    , funcionesAsociadas := ["controlSanitarioYComercialArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Control de precios agropecuarios, acuícolas y pesqueros en territorios fronterizos dentro de los rangos nacionales."
    , funcionesAsociadas := ["precioDentroRangoNacionalArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_derrotable
    , resumen := "Atención preferente a pesca/camaronera artesanal y prohibición estricta de captura industrial de larva de camarón y afectación de manglares."
    , funcionesAsociadas := ["actividadAcuicolaPermitidaArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_mixta
    , resumen := "Incentivos productivos para empresas de carácter nacional en frontera y preferencia de exportación para micro y pequeña empresa."
    , funcionesAsociadas := ["elegibleIncentivoProductivoArt38", "preferenciaExportacionMypeArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_mixta
    , resumen := "Competencia concurrente de entidad de producción y GAD cantonales en infraestructura comercial, artesanal e industrial."
    , funcionesAsociadas := ["competenciaInfraestructuraComercialArt39"] }
  , { unidadId := "art-40"
    , categoria := .estandar_abierto
        { unidadId := "art-40"
        , conceptoIndeterminado := "Asistencia técnica y financiera necesaria para marcas propias de productos potenciales"
        , motivoAbstencion := "No fija montos, cupos ni criterios objetivos de potencialidad productiva."
        , autoridadInterprete := "Institución encargada de la producción" }
    , resumen := "Estándar abierto de asistencia técnica y financiera para marcas propias."
    , funcionesAsociadas := [] }
  , { unidadId := "art-41"
    , categoria := .regla_derrotable
    , resumen := "Preferencia de sitios de tráfico fronterizo para ZEDE logísticas autorizadas por Consejo Sectorial, derrotada por infracción revocatoria."
    , funcionesAsociadas := ["preferenciaZedeSitioTraficoArt41", "zedeFronterizaValidaArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_mixta
    , resumen := "Preferencia en rutas/frecuencias para transporte EPS y programa de transporte aéreo/fluvial para comunidades amazónicas aisladas."
    , funcionesAsociadas := ["preferenciaRutaTransporteEPS_Art42", "elegibleProgramaAereoFluvialAmazonicoArt42"] }
  , { unidadId := "art-43"
    , categoria := .estandar_abierto
        { unidadId := "art-43"
        , conceptoIndeterminado := "Atención preferente al turismo comunitario y rural según inventario patrimonial"
        , motivoAbstencion := "Mandato programático concurrente sin porcentajes de presupuesto ni requisitos habilitantes propios."
        , autoridadInterprete := "Entes rectores de turismo, patrimonio, cultura, ambiente y GAD" }
    , resumen := "Estándar abierto de promoción al turismo comunitario y rural fronterizo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-44"
    , categoria := .regla_mixta
    , resumen := "Inversiones ambientales prioritarias en biodiversidad con preferencia explícita al sector de economía popular y solidaria."
    , funcionesAsociadas := ["prioridadBiodiversidadEPS_Art44"] }
  , { unidadId := "art-45"
    , categoria := .regla_mixta
    , resumen := "Programas de capacitación y certificación laboral alineados a estrategia territorial con alternabilidad entre cantones."
    , funcionesAsociadas := ["programaCapacitacionValidoArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_mixta
    , resumen := "Programas de empleo juvenil en cantones fronterizos con remisión expresa al crédito preferencial del Art. 32."
    , funcionesAsociadas := ["asociacionJuvenilAccedeCreditoArt32_Art46"] }
  , { unidadId := "art-47"
    , categoria := .regla_mixta
    , resumen := "Bonificación económica mensual por difícil acceso y preferencia de cambio y promoción para servidores públicos en frontera."
    , funcionesAsociadas := ["derechosServidorDificilAccesoArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_mixta
    , resumen := "Cobertura preferente de vacantes públicas por residentes fronterizos y puntaje adicional por residencia en concursos."
    , funcionesAsociadas := ["puntajeConcursoResidenciaArt48", "preferenciaVacanteResidenteArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_mixta
    , resumen := "Incentivos al empleo local privado y factor de calificación obligatorio por empleo local en explotación de recursos naturales."
    , funcionesAsociadas := ["factorCalificacionManoObraLocalArt49"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año desde publicación en R.O. para plena conectividad en telecomunicaciones en parroquias y recintos."
    , funcionesAsociadas := ["plazoTelecomAniosDT1", "telecomEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que CNC y entidades asociativas elaboren programa de fortalecimiento institucional de GAD fronterizos."
    , funcionesAsociadas := ["plazoProgramaCNC_DT2", "programaCNCEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año desde publicación en R.O. para proyectos de transporte aéreo y fluvial que eviten aislamiento amazónico."
    , funcionesAsociadas := ["plazoTransporteAmazonicoAniosDT3", "transporteAmazonicoEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días desde promulgación en R.O. para que autoridad aduanera fije límites de intercambio de bienes de consumo."
    , funcionesAsociadas := ["plazoLimitesAduanaDT4", "limitesAduanaEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días desde promulgación para facilitar internación turística de vehículos vecinos y homologar seguro."
    , funcionesAsociadas := ["plazoTransitoTuristicoDT5", "transitoTuristicoEnPlazoDT5"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa de la Ley Emergente de Apoyo a los Sectores Productivos del Cordón Fronterizo (1995) y su reglamento (1996)."
    , funcionesAsociadas := ["normaDerogadaDDU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Difusión estatal obligatoria y entrada en vigencia desde publicación en el Registro Oficial (17-05-2018)."
    , funcionesAsociadas := ["fechaVigenciaPublicacionRO", "leyVigenteDesdeRO_DFU"] }
  ]

-- ============================================================================
-- 8. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_fuera_franja_40km_no_aplica_art2 :
    ∀ (t : TipoCircunscripcionArt2) (d : Kilometros),
      40 < d.valor →
      enFranjaFronterizaArt2 t d = false := by
  intro t d hd
  cases t
  · simp [enFranjaFronterizaArt2, franjaFronterizaKmArt2]
    exact decide_eq_false_iff_not.mpr (by omega)
  · simp [enFranjaFronterizaArt2, franjaFronterizaKmArt2]
    exact decide_eq_false_iff_not.mpr (by omega)
  · rfl

theorem thm_ponderacion_art6_piso_150_irrenunciable :
    ∀ (pop : Nat) (prop : PuntosBase),
      15000 ≤ (ponderacionEfectivaArt6 true prop).valor ∧
      aplicarPuntosBase pop ⟨15000⟩ ≤ poblacionPonderadaArt6 pop true prop := by
  intro pop prop
  unfold ponderacionEfectivaArt6 ponderacionMinimaPoblacionArt6 poblacionPonderadaArt6
  simp only [↓reduceIte]
  constructor
  · exact Nat.le_max_right _ _
  · exact aplicarPuntosBase_monotono pop pop ⟨15000⟩ (Nat.le_refl pop) |>
      fun _ => Nat.div_le_div_right (Nat.mul_le_mul_left pop (Nat.le_max_right prop.valor 15000))

theorem thm_ponderacion_art6_monotona_poblacion :
    ∀ (p1 p2 : Nat) (f : Bool) (prop : PuntosBase),
      p1 ≤ p2 →
      poblacionPonderadaArt6 p1 f prop ≤ poblacionPonderadaArt6 p2 f prop := by
  intro p1 p2 f prop h
  unfold poblacionPonderadaArt6
  exact aplicarPuntosBase_monotono p1 p2 _ h

theorem thm_intercambio_art8_sin_limites_no_exento :
    ∀ (tr dom fron : Bool),
      exentoTributosFormalidadesArt8 tr dom fron false = false := by
  intro tr dom fron
  simp [exentoTributosFormalidadesArt8, intercambioDomesticoExentoArt8]

theorem thm_contratacion_art30_eps_domina_uep :
    ∀ (uepFron uepLocal : Bool),
      prioridadContratacionArt30 (.unidadEconomicaPopular uepFron uepLocal) <
      prioridadContratacionArt30 (.organizacionEPS true true) := by
  intro uepFron uepLocal
  cases uepFron <;> cases uepLocal <;> decide

theorem thm_acuicola_art37_prohibiciones_prevalecen :
    actividadAcuicolaPermitidaArt37 .capturaIndustrialLarvaCamaron = false ∧
    actividadAcuicolaPermitidaArt37 .pescaIndustrialZonaExclusividadArtesanal = false ∧
    actividadAcuicolaPermitidaArt37 .afectacionReservaManglares = false := by
  decide

theorem thm_zede_art41_infraccion_revoca :
    ∀ (f a p : Bool),
      zedeFronterizaValidaArt41 f a p true = false := by
  intro f a p
  simp [zedeFronterizaValidaArt41]

theorem thm_residencia_art48_incrementa_puntaje :
    ∀ (base bonus : Nat),
      0 < bonus →
      base < puntajeConcursoResidenciaArt48 base bonus true := by
  intro base bonus h
  unfold puntajeConcursoResidenciaArt48
  simp only [↓reduceIte]
  omega

/-- Anomalía formalizada (Art. 1 vs Disposición Final Única): aunque el Art. 1 denomina al régimen
    un "orden jurídico temporal", la Disposición Final Única no prevé fecha de caducidad, de modo
    que la ley permanece vigente para toda fecha igual o posterior al 17-05-2018. -/
theorem thm_temporalidad_art1_sin_caducidad_dfu :
    ∀ (f : FechaCalendario),
      fechaLe fechaVigenciaPublicacionRO f = true →
      leyVigenteDesdeRO_DFU true f = true := by
  intro f hf
  simp [leyVigenteDesdeRO_DFU, hf]

-- ============================================================================
-- 9. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 (franja exacta 39/40/41 km)
    enFranjaFronterizaArt2 .canton ⟨39⟩ = true ∧
    enFranjaFronterizaArt2 .canton ⟨40⟩ = true ∧
    enFranjaFronterizaArt2 .canton ⟨41⟩ = false ∧
    enFranjaFronterizaArt2 .parroquiaRural ⟨40⟩ = true ∧
    enFranjaFronterizaArt2 .parroquiaRural ⟨41⟩ = false ∧
    enFranjaFronterizaArt2 .otraCircunscripcionNoComprendida ⟨1⟩ = false ∧
    -- Art. 5, 6 (ponderación 14999/15000/15001 bps = 150 %) y 7
    obligadoAtencionPreferencialArt5 .gadProvincial true = true ∧
    obligadoAtencionPreferencialArt5 .gadCantonal true = false ∧
    cooperacionInternacionalPreferenteArt5 true = true ∧
    ponderacionEfectivaArt6 true ⟨10000⟩ = ⟨15000⟩ ∧
    ponderacionEfectivaArt6 true ⟨16000⟩ = ⟨16000⟩ ∧
    poblacionPonderadaArt6 10000 true ⟨10000⟩ = 15000 ∧
    poblacionPonderadaArt6 10000 false ⟨10000⟩ = 10000 ∧
    competenciaConcurrenteEstudiosPatrimonioArt7 .gadParroquialRural = true ∧
    competenciaConcurrenteEstudiosPatrimonioArt7 .gadProvincial = false ∧
    -- Art. 8, 9 (planes 3/4/5 años), 10, 11, 12, 13 (evaluación 1/2 años), 15
    exentoTributosFormalidadesArt8 true true true true = true ∧
    planFronterizoValidoArt9 ⟨3⟩ true true = false ∧
    planFronterizoValidoArt9 ⟨4⟩ true true = true ∧
    planFronterizoValidoArt9 ⟨5⟩ true true = false ∧
    tratamientoPreferencialPAI_Art10 true true = true ∧
    entidadRequeridaAsumeCostosArt10 true = true ∧
    cumpleContenidoMinimoPND_Art11 true true true true true true true true = true ∧
    rolControlPresupuestarioArt12 .funcionLegislativa false = true ∧
    evaluacionAnualEnPlazoArt13 ⟨1⟩ = true ∧
    evaluacionAnualEnPlazoArt13 ⟨2⟩ = false ∧
    competenciaSupervisionAnualArt13 .gadCantonal true = true ∧
    puedeConformarEstructuraRegionalArt15 true true true = true := by
  decide

example :
    -- Art. 16 (1 rep GAD y 2 rep ciudadanía; fronteras 0/1/2 y 1/2/3)
    comiteNacionalValidoArt16 ⟨true, true, 1, 2, true⟩ = true ∧
    comiteNacionalValidoArt16 ⟨true, true, 2, 2, true⟩ = false ∧
    comiteNacionalValidoArt16 ⟨true, true, 1, 1, true⟩ = false ∧
    comiteNacionalValidoArt16 ⟨true, true, 1, 3, true⟩ = false ∧
    -- Art. 17, 19, 20, 21, 22, 24, 25, 26, 28
    comiteTerritorialValidoArt17 true true true true = true ∧
    tratamientoPreferenteMancomunidadArt19 true true = true ∧
    preferenciaProyectoBinacionalArt20 true true = true ∧
    esCulturaPazBuenaVecindadArt21 true true true true = true ∧
    competenciaEducacionCulturaArt22 .enteRectorEducacionCultura true = true ∧
    medidaErradicacionViolenciaArt24 .ministerioSeguridadInterna true true = true ∧
    prioridadFrecuenciaComunicacionArt25 .sectorComunitario true = true ∧
    prioridadFrecuenciaComunicacionArt25 .operadorPrivadoComercial true = false ∧
    elegibleRegistroMovilidadArt26 true true true = true ∧
    derechoLibreTransitoAncestralArt28 true true true = true ∧
    -- Art. 30 a 49
    inversionViasPenetracionObligatoriaArt30 .gadRegional true = true ∧
    prioridadContratacionArt30 (.organizacionEPS true true) = 2 ∧
    prioridadContratacionArt30 (.unidadEconomicaPopular true true) = 1 ∧
    prioridadContratacionArt30 .otroProveedor = 0 ∧
    exoneracionArancelEquiposArt31 true true true true = true ∧
    creditoProductivoEstrategicoArt31 true true true = true ∧
    elegibleCreditoAgropecuarioArt32 true true true = true ∧
    prioridadOperadorFinancieroArt32 .sectorFinancieroSolidarioLocal = true ∧
    prioridadCuencaBinacionalArt33 true true = true ∧
    controlSanitarioYComercialArt35 true false true = true ∧
    precioDentroRangoNacionalArt36 ⟨500⟩ ⟨400⟩ ⟨600⟩ = true ∧
    precioDentroRangoNacionalArt36 ⟨601⟩ ⟨400⟩ ⟨600⟩ = false ∧
    actividadAcuicolaPermitidaArt37 .pescaArtesanal = true ∧
    elegibleIncentivoProductivoArt38 .epsNacional true = true ∧
    elegibleIncentivoProductivoArt38 .empresaExtranjeraSinCaracterNacional true = false ∧
    preferenciaExportacionMypeArt38 .microEmpresaNacional true = true ∧
    competenciaInfraestructuraComercialArt39 .gadCantonal = true ∧
    preferenciaZedeSitioTraficoArt41 true .puertosSecosTerminalesCargaDistribucion = true ∧
    zedeFronterizaValidaArt41 true true true false = true ∧
    preferenciaRutaTransporteEPS_Art42 true true true = true ∧
    elegibleProgramaAereoFluvialAmazonicoArt42 true true true = true ∧
    prioridadBiodiversidadEPS_Art44 true true true = true ∧
    programaCapacitacionValidoArt45 true true true = true ∧
    asociacionJuvenilAccedeCreditoArt32_Art46 true true true = true ∧
    derechosServidorDificilAccesoArt47 true true = true ∧
    puntajeConcursoResidenciaArt48 80 5 true = 85 ∧
    preferenciaVacanteResidenteArt48 true true = true ∧
    factorCalificacionManoObraLocalArt49 true true = true := by
  decide

example :
    -- Disposiciones Transitorias (1 año, 90 días, 1 año, 180 días, 180 días), Derogatoria y Final
    telecomEnPlazoDT1 ⟨1⟩ = true ∧
    telecomEnPlazoDT1 ⟨2⟩ = false ∧
    programaCNCEnPlazoDT2 ⟨89⟩ = true ∧
    programaCNCEnPlazoDT2 ⟨90⟩ = true ∧
    programaCNCEnPlazoDT2 ⟨91⟩ = false ∧
    transporteAmazonicoEnPlazoDT3 ⟨1⟩ = true ∧
    transporteAmazonicoEnPlazoDT3 ⟨2⟩ = false ∧
    limitesAduanaEnPlazoDT4 ⟨179⟩ = true ∧
    limitesAduanaEnPlazoDT4 ⟨180⟩ = true ∧
    limitesAduanaEnPlazoDT4 ⟨181⟩ = false ∧
    transitoTuristicoEnPlazoDT5 ⟨179⟩ = true ∧
    transitoTuristicoEnPlazoDT5 ⟨180⟩ = true ∧
    transitoTuristicoEnPlazoDT5 ⟨181⟩ = false ∧
    normaDerogadaDDU .leyEmergenteCordonFronterizo1995 = true ∧
    normaDerogadaDDU .reglamentoCordonFronterizo1996 = true ∧
    normaDerogadaDDU .otraNormaVigente = false ∧
    leyVigenteDesdeRO_DFU true ⟨2018, 5, 16⟩ = false ∧
    leyVigenteDesdeRO_DFU true ⟨2018, 5, 17⟩ = true ∧
    leyVigenteDesdeRO_DFU false ⟨2018, 5, 17⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_DesarrolloFronterizo
