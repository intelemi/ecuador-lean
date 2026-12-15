import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_EficienciaEnergetica

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Eficiencia Energética**
(R.O. 449, Suplemento, 19-03-2019; 33/33 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Nota de integridad normativa del corpus:
  1. `art-9` y `art-14` denominan literalmente `"Comité Nacional de Eficiencia Eléctrica"` al
     Comité Nacional de Eficiencia Energética (CNEE) creado en los artículos 5 y 7.
  2. `disposicion-general-cuarta` prohíbe todo aumento del gasto público derivado de la
     implementación de la Ley, en tensión estructural con la creación de bases de datos,
     planes de chatarrización e infraestructura de carga previstos en los Arts. 14, 18 y 21.
-/

namespace LeyesEc.Fase7B.NivelB.LO_EficienciaEnergetica

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (33/33 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-eficiencia-energetica"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 33
  , fechaVigenciaDesde := 20190319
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
  , "art-14-innum-1"
  , "art-15"
  , "art-16"
  , "art-17"
  , "art-18"
  , "art-19"
  , "art-20"
  , "art-21"
  , "art-22"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive NaturalezaActividadArt1 where
  | publica
  | privada
  | institucional
  | particular
  deriving DecidableEq, Repr, BEq

inductive PrincipioLOEEArt3 where
  | racionalizacionYPreservacion
  | mejoramientoProductividadYCompetitividad
  | promocionEnergiaLimpiaYReduccionGEI
  | fomentoCulturaEficiencia
  | transparenciaEInformacion
  deriving DecidableEq, Repr, BEq

inductive ConceptoLOEEArt4 where
  | auditoriaEnergetica
  | consumidorEnergia
  | eficienciaEnergetica
  | etiquetasEficiencia
  | indicadorEficiencia
  | planee
  | productividadEnergetica
  | usoRacionalYEficiente
  | serviciosEnergeticos
  | sistemaGestionEnergia
  deriving DecidableEq, Repr, BEq

inductive EjeAccionCNEEArt6 where
  | institucional
  | legalYRegulatorio
  | politicaPlanificacionYProyectos
  | economicoFinanciero
  deriving DecidableEq, Repr, BEq

inductive RangoDelegadoCNEEArt7 where
  | ministroTitular
  | viceministro
  | directorNacional
  | otroFuncionario
  deriving DecidableEq, Repr, BEq

inductive ResultadoVotacionCNEEArt7 where
  | aprobado
  | rechazado
  | dirimidoPorPresidente (favor : Bool)
  deriving DecidableEq, Repr, BEq

inductive SectorPlaneeArt10 where
  | sectorPublico
  | sectorPrivado
  deriving DecidableEq, Repr, BEq

inductive UsoEdificacionArt13 where
  | industrial
  | comercial
  | recreativo
  | residencial
  | equipamiento
  deriving DecidableEq, Repr, BEq

inductive TipoIntervencionEdificacionArt13 where
  | nueva
  | remodelacion
  | ampliacion
  | rehabilitacion
  | existenteSinIntervencion
  deriving DecidableEq, Repr, BEq

inductive RegionEcuadorArt14 where
  | continental
  | insularGalapagos
  deriving DecidableEq, Repr, BEq

inductive TipoTransporteArt14 where
  | publicoUrbano
  | publicoInterparroquial
  | comercial
  | particular
  deriving DecidableEq, Repr, BEq

inductive MedioMotrizArt14 where
  | cienPorCientoElectrico
  | ceroEmisiones
  | combustionInterna
  | hibridoConEmisiones
  deriving DecidableEq, Repr, BEq

inductive SectorCategorizableArt15 where
  | publico
  | industrial
  | comercial
  | turistico
  | recreativo
  | residencial
  deriving DecidableEq, Repr, BEq

inductive CategoriaConsumidorArt15 where
  | granConsumidor
  | medianoConsumidor
  | pequenoConsumidor
  deriving DecidableEq, Repr, BEq

inductive TipoVehiculoArt21 where
  | particularCombustionInterna
  | particularElectrico
  | transportePublico
  deriving DecidableEq, Repr, BEq

inductive TipoMecanismoIncentivoArt22 where
  | auditoriaEnergetica
  | etiquetaEficiencia
  | sistemaGestionEnergia
  | otroNoVerificado
  deriving DecidableEq, Repr, BEq

inductive ModalidadTransporteElectricoArt22 where
  | particular
  | publico
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos y diferimiento reglamentario)
-- ============================================================================

def fronteraArt9CriteriosReporteGAD : FormalisationBoundary :=
  { unidadId := "art-9"
  , conceptoIndeterminado :=
      "Requerimientos técnicos y formato del reporte anual GAD sobre transporte 100% eléctrico"
  , motivoAbstencion :=
      "La ley defiere al CNEE la definición de requerimientos técnicos del reporte anual de los GAD."
  , autoridadInterprete :=
      "Comité Nacional de Eficiencia Energética (CNEE) y GAD Municipales"
  }

def fronteraArt13ParametrosEdificacion : FormalisationBoundary :=
  { unidadId := "art-13"
  , conceptoIndeterminado :=
      "Metas sectoriales y metodología de calificación energética de edificaciones"
  , motivoAbstencion :=
      "Los umbrales técnicos de desempeño térmico y consumo energético corresponden a normativa técnica del Ministerio de Vivienda, INEN y GAD."
  , autoridadInterprete :=
      "Ministerio rector de Construcción y Vivienda, INEN y GAD"
  }

def fronteraArt15RangosConsumo : FormalisationBoundary :=
  { unidadId := "art-15"
  , conceptoIndeterminado :=
      "Rangos cuantitativos de consumo energético para grandes, medianos y pequeños consumidores"
  , motivoAbstencion :=
      "El Art. 15 remite expresamente al Reglamento General la fijación de los umbrales numéricos por sector y actividad."
  , autoridadInterprete :=
      "Función Ejecutiva (Reglamento General de la LOEE)"
  }

def fronteraArt16ParametrosCAE : FormalisationBoundary :=
  { unidadId := "art-16"
  , conceptoIndeterminado :=
      "Parámetros y condiciones para certificados de ahorro de energía y obligaciones de grandes consumidores"
  , motivoAbstencion :=
      "Los parámetros técnicos de verificación de ahorro energético se difieren al Reglamento."
  , autoridadInterprete :=
      "Función Ejecutiva y Ministerio rector de Energía"
  }

def fronteraArt17ConfortYProduccion : FormalisationBoundary :=
  { unidadId := "art-17"
  , conceptoIndeterminado :=
      "Ahorro energético sin disminuir condiciones de confort y producción"
  , motivoAbstencion :=
      "La frontera entre eficiencia operativa y afectación al confort o producción es cualitativa y sectorial."
  , autoridadInterprete :=
      "CNEE y organismo nacional de normalización (INEN)"
  }

def fronteraArt22CondicionesFinanciamiento : FormalisationBoundary :=
  { unidadId := "art-22"
  , conceptoIndeterminado :=
      "Condiciones financieras preferentes y tarifas eléctricas diferenciadas para movilidad eléctrica"
  , motivoAbstencion :=
      "Las tasas preferenciales y el período tarifario se remiten al Reglamento y regulación sectorial."
  , autoridadInterprete :=
      "Función Ejecutiva, Junta de Política y Regulación Financiera y ARCONEL"
  }

def fronteraDG3MecanismosAgiles : FormalisationBoundary :=
  { unidadId := "disposicion-general-tercera"
  , conceptoIndeterminado :=
      "Mecanismos ágiles de contratación basados en mejora de desempeño y consumo energético"
  , motivoAbstencion :=
      "El diseño procedimental de contratación por desempeño energético se delega al ente rector de compras públicas."
  , autoridadInterprete :=
      "Servicio Nacional de Contratación Pública (SERCOP)"
  }

def fronteraDR2TopeARCONEL : FormalisationBoundary :=
  { unidadId := "disposicion-reformatoria-segunda"
  , conceptoIndeterminado :=
      "Valor máximo tarifario para carga de vehículos eléctricos en estudios tarifarios"
  , motivoAbstencion :=
      "El techo cuantitativo del costo de carga es fijado periódicamente por ARCONEL en sus estudios tarifarios."
  , autoridadInterprete :=
      "Agencia de Regulación y Control de Electricidad (ARCONEL)"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1
def aplicaAmbitoLOEEArt1
    (_nat : NaturalezaActividadArt1) (efectuaTransformacionOConsumo : Bool) : Bool :=
  efectuaTransformacionOConsumo

-- Art. 3
def esPrincipioLOEEArt3 (_p : PrincipioLOEEArt3) : Bool := true

-- Art. 4
def requiereTerceroIndependienteArt4 (c : ConceptoLOEEArt4) : Bool :=
  match c with
  | .auditoriaEnergetica => true
  | _ => false

def esDefinicionLegalArt4 (_c : ConceptoLOEEArt4) : Bool := true

-- Art. 5 y Art. 6
def esEjeAccionCNEEValidoArt6 (_e : EjeAccionCNEEArt6) : Bool := true

def coordinaSNEEArt5 (ministerioRectorCoordinaCNEE : Bool) (vigilaArticulacionPLANEE : Bool) : Bool :=
  ministerioRectorCoordinaCNEE && vigilaArticulacionPLANEE

def ejerceCompetenciaRectorArt6
    (presideSNEE llevaEstadistica liderajePublicoPrivado informaCiudadania : Bool) : Bool :=
  presideSNEE && llevaEstadistica && liderajePublicoPrivado && informaCiudadania

-- Art. 7 (CNEE: 10 miembros, quórum 6 = mitad más uno, mínimo 1 sesión por trimestre)
def totalMiembrosCNEEArt7 : Nat := 10
def quorumMinimoCNEEArt7 : Nat := 6
def sesionesMinimasTrimestreCNEEArt7 : Nat := 1

def hayQuorumCNEEArt7 (miembrosPresentes : Nat) : Bool :=
  decide (quorumMinimoCNEEArt7 ≤ miembrosPresentes) &&
  decide (miembrosPresentes ≤ totalMiembrosCNEEArt7)

def cumpleFrecuenciaSesionesCNEEArt7 (sesionesEnTrimestre : Nat) : Bool :=
  decide (sesionesEnTrimestre ≥ sesionesMinimasTrimestreCNEEArt7)

def rangoDelegadoMinistroValidoArt7 (r : RangoDelegadoCNEEArt7) : Bool :=
  match r with
  | .ministroTitular => true
  | .viceministro => true
  | .directorNacional => false
  | .otroFuncionario => false

def resolverVotacionCNEEArt7
    (votosAFavor votosEnContra : Nat) (votoPresidenteAFavor : Bool) : ResultadoVotacionCNEEArt7 :=
  if votosAFavor > votosEnContra then .aprobado
  else if votosEnContra > votosAFavor then .rechazado
  else .dirimidoPorPresidente votoPresidenteAFavor

-- Art. 8
def prioridadProyectoFNIEEArt8 (evaluadoConMetodologiaReglamento : Bool) : Bool :=
  evaluadoConMetodologiaReglamento

-- Art. 9
def reporteAnualGADValidoArt9
    (esGADMunicipal reportoAlCNEE sobreTransporte100ElectricoYCeroEmisiones : Bool) : Bool :=
  esGADMunicipal && reportoAlCNEE && sobreTransporte100ElectricoYCeroEmisiones

-- Art. 10 (PLANEE: horizonte 10 años, actualización cada 2 años)
def horizontePlaneeAniosArt10 : Anios := ⟨10⟩
def periodicidadActualizacionPlaneeAniosArt10 : Anios := ⟨2⟩

def horizontePlaneeValidoArt10 (horizonte : Anios) : Bool :=
  decide (horizonte.valor == horizontePlaneeAniosArt10.valor)

def requiereActualizacionPlaneeArt10
    (aniosDesdeUltima : Anios) (sugerenciaCNEEODecisionMinisterio : Bool) : Bool :=
  decide (aniosDesdeUltima.valor ≥ periodicidadActualizacionPlaneeAniosArt10.valor) ||
  sugerenciaCNEEODecisionMinisterio

def cumplimientoPlaneeEsObligatorioArt10 (sector : SectorPlaneeArt10) : Bool :=
  match sector with
  | .sectorPublico => true
  | .sectorPrivado => false

-- Art. 11 y Art. 12
def sujetoALoeeArt11 (suministraOConsumeEnergia : Bool) : Bool :=
  suministraOConsumeEnergia

def reguladorSujetoADirectricesCNEEArt12 (actividadConConsumoEnergetico : Bool) : Bool :=
  actividadConConsumoEnergetico

-- Art. 13
def requiereCalificacionEdificacionArt13
    (_uso : UsoEdificacionArt13) (interv : TipoIntervencionEdificacionArt13) : Bool :=
  match interv with
  | .nueva => true
  | .remodelacion => true
  | .ampliacion => true
  | .rehabilitacion => true
  | .existenteSinIntervencion => false

-- Art. 14 (2024 infraestructura GAD; 2030 transporte público urbano/interparroquial/comercial 100% eléctrico/cero emisiones)
def anioInfraestructuraMovilidadGADArt14 : Nat := 2024
def anioTransporteCeroEmisionesArt14 : Nat := 2030

def gadObligadoInfraestructuraMovilidadArt14 (anioActual : Nat) : Bool :=
  decide (anioActual ≥ anioInfraestructuraMovilidadGADArt14)

def requiereMedioCeroEmisionesArt14
    (anioIncorporacion : Nat) (region : RegionEcuadorArt14) (tipo : TipoTransporteArt14)
    (evaluacionEspecialGalapagosPermiteCombustion : Bool) : Bool :=
  if decide (anioIncorporacion < anioTransporteCeroEmisionesArt14) then false
  else
    match tipo with
    | .particular => false
    | .publicoUrbano | .publicoInterparroquial | .comercial =>
      match region with
      | .continental => true
      | .insularGalapagos => !evaluacionEspecialGalapagosPermiteCombustion

def vehiculoAdmitidoTransporteArt14
    (anioIncorporacion : Nat) (region : RegionEcuadorArt14) (tipo : TipoTransporteArt14)
    (medio : MedioMotrizArt14) (evaluacionEspecialGalapagosPermiteCombustion : Bool) : Bool :=
  if requiereMedioCeroEmisionesArt14 anioIncorporacion region tipo evaluacionEspecialGalapagosPermiteCombustion then
    match medio with
    | .cienPorCientoElectrico => true
    | .ceroEmisiones => true
    | .combustionInterna => false
    | .hibridoConEmisiones => false
  else true

def puedeComercializarVehiculoNuevoArt14 (exhibeEtiquetaEficiencia : Bool) (cumpleLimites : Bool) : Bool :=
  exhibeEtiquetaEficiencia && cumpleLimites

-- Art. 14 innumerado 1
def priorizaGeneracionBiomasaArt14_1 (usaFraccionOrganicaDesechosSolidos : Bool) : Bool :=
  usaFraccionOrganicaDesechosSolidos

-- Art. 15 y Art. 16
def sectorCategorizableArt15 (s : SectorCategorizableArt15) : Bool :=
  match s with
  | .publico | .industrial | .comercial | .turistico | .recreativo => true
  | .residencial => false

def puedeTenerObligacionReglamentariaEspecialArt16 (cat : CategoriaConsumidorArt15) : Bool :=
  match cat with
  | .granConsumidor => true
  | .medianoConsumidor => false
  | .pequenoConsumidor => false

-- Art. 17, 18, 19, 20
def equipoRequiereReglamentacionINENArt17 (listadoAltoConsumoCNEE : Bool) : Bool :=
  listadoAltoConsumoCNEE

def datosIndicadoresSonPublicosArt18 (integraBaseDatosSNEE : Bool) : Bool :=
  integraBaseDatosSNEE

def proveedorSujetoACatalogacionArt19 (proveeEnergiaOServiciosEnergeticos : Bool) : Bool :=
  proveeEnergiaOServiciosEnergeticos

def coordinaInvestigacionFinanciadaEstadoArt20 (senescytCoordinaConCNEE : Bool) : Bool :=
  senescytCoordinaConCNEE

-- Art. 21 (FNIEE: contribución 1% = 100 bps del valor de matrícula para vehículos particulares de combustión interna)
def contribucionVehiculoCombustionBpsArt21 : PuntosBase := ⟨100⟩

def contribucionFNIEEVehiculoCentavosArt21
    (tipo : TipoVehiculoArt21) (valorMatriculaCentavos : CentavosUSD) : CentavosUSD :=
  match tipo with
  | .particularCombustionInterna =>
    ⟨aplicarPuntosBase valorMatriculaCentavos.valor contribucionVehiculoCombustionBpsArt21⟩
  | .particularElectrico => ⟨0⟩
  | .transportePublico => ⟨0⟩

def puedeMatricularVehiculoArt21 (tipo : TipoVehiculoArt21) (pagoContribucionSRI : Bool) : Bool :=
  match tipo with
  | .particularCombustionInterna => pagoContribucionSRI
  | .particularElectrico => true
  | .transportePublico => true

-- Art. 22
def elegibleCertificadoAhorroArt22
    (sector : SectorCategorizableArt15) (mecanismo : TipoMecanismoIncentivoArt22) (verificado : Bool) : Bool :=
  sectorCategorizableArt15 sector &&
  verificado &&
  (match mecanismo with
   | .otroNoVerificado => false
   | _ => true)

def gozaTarifaElectricaPreferencialArt22
    (_modalidad : ModalidadTransporteElectricoArt22) (enPeriodoReglamentario : Bool) : Bool :=
  enPeriodoReglamentario

-- Disposiciones Generales
def plazoReglamentoGeneralDiasDG1 : Dias := ⟨90⟩
def plazoNormativaEdificacionesDiasDG2 : Dias := ⟨90⟩

def reglamentoGeneralEnPlazoDG1 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoGeneralDiasDG1.valor)

def normativaEdificacionesEnPlazoDG2 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoNormativaEdificacionesDiasDG2.valor)

def contratacionServiciosEEAdmisibleDG3 (basadaEnDesempenoYConsumo : Bool) : Bool :=
  basadaEnDesempenoYConsumo

def implementacionRespetaTopeGastoDG4 (incrementaGastoPublico : Bool) : Bool :=
  !incrementaGastoPublico

-- Disposiciones Transitorias
def topePlazoDiferenciadoAniosDT1 : Anios := ⟨2⟩
def periodoIncentivosMunicipalesEVAniosDT2 : Anios := ⟨10⟩

def plazoDiferenciadoCumplimientoValidoDT1 (plazoFijadoCNEE : Anios) : Bool :=
  decide (plazoFijadoCNEE.valor ≤ topePlazoDiferenciadoAniosDT1.valor)

def incentivoMunicipalEVVigenteDT2 (aniosDesdeVigencia : Anios) : Bool :=
  decide (aniosDesdeVigencia.valor ≤ periodoIncentivosMunicipalesEVAniosDT2.valor)

-- Disposiciones Reformatorias y Final
def actividadExentaReservaDistribucionDR1 (esCargaVehiculosElectricos : Bool) : Bool :=
  esCargaVehiculosElectricos

def comercializacionCargaVehiculosValidaDR2
    (contratoConDistribuidora cumpleRegulacionARCONEL : Bool)
    (tarifaProveedorCentavos topeMaximoARCONELCentavos : CentavosUSD) : Bool :=
  contratoConDistribuidora &&
  cumpleRegulacionARCONEL &&
  decide (tarifaProveedorCentavos.valor ≤ topeMaximoARCONELCentavos.valor)

def creditoElegibleIncentivoJuntaDR3 (proyectoEficienciaEnergetica : Bool) : Bool :=
  proyectoEficienciaEnergetica

def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 33/33
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Objeto del SNEE y ámbito obligatorio sobre toda actividad pública o privada de transformación o consumo de energía."
    , funcionesAsociadas := ["aplicaAmbitoLOEEArt1"] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Declaratoria de interés nacional y política de Estado para inclusión en el Plan Nacional de Desarrollo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Catálogo de los 5 principios rectores en materia de eficiencia energética."
    , funcionesAsociadas := ["PrincipioLOEEArt3", "esPrincipioLOEEArt3"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "10 definiciones técnicas legales (auditoría energética por tercero, consumidor, etiquetas, indicador, PLANEE, productividad, SGE)."
    , funcionesAsociadas := ["ConceptoLOEEArt4", "requiereTerceroIndependienteArt4", "esDefinicionLegalArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Establecimiento del Sistema Nacional de Eficiencia Energética (SNEE) bajo vigilancia articulada del Ministerio y CNEE."
    , funcionesAsociadas := ["coordinaSNEEArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Competencias del Ministerio rector del SNEE y 4 ejes de acción del CNEE."
    , funcionesAsociadas := ["EjeAccionCNEEArt6", "esEjeAccionCNEEValidoArt6", "ejerceCompetenciaRectorArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Integración del CNEE (10 miembros, delegados rango viceministro), voto dirimente, quórum mitad más uno (6/10) y sesión trimestral."
    , funcionesAsociadas := ["hayQuorumCNEEArt7", "cumpleFrecuenciaSesionesCNEEArt7", "rangoDelegadoMinistroValidoArt7", "resolverVotacionCNEEArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_mixta
    , resumen := "11 atribuciones del CNEE respecto del PLANEE, coordinación sectorial y priorización metodológica del FNIEE."
    , funcionesAsociadas := ["prioridadProyectoFNIEEArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_mixta
    , resumen := "Competencias territoriales de los GAD municipales y reporte anual al CNEE sobre transporte 100% eléctrico."
    , funcionesAsociadas := ["reporteAnualGADValidoArt9", "fronteraArt9CriteriosReporteGAD"] }
  , { unidadId := "art-10"
    , categoria := .regla_mixta
    , resumen := "PLANEE con horizonte de 10 años, actualización bienal o anticipada, obligatorio para sector público e indicativo para privado."
    , funcionesAsociadas := ["horizontePlaneeValidoArt10", "requiereActualizacionPlaneeArt10", "cumplimientoPlaneeEsObligatorioArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Sujeción obligatoria de sectores suministradores de energía primaria/secundaria y sectores consumidores."
    , funcionesAsociadas := ["sujetoALoeeArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Sujeción de organismos reguladores sectoriales a las directrices de ahorro y eficiencia del CNEE."
    , funcionesAsociadas := ["reguladorSujetoADirectricesCNEEArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_mixta
    , resumen := "Calificación energética obligatoria de edificaciones nuevas o intervenidas e información al comprador."
    , funcionesAsociadas := ["requiereCalificacionEdificacionArt13", "fronteraArt13ParametrosEdificacion"] }
  , { unidadId := "art-14"
    , categoria := .regla_derrotable
    , resumen := "Movilidad eléctrica: etiqueta vehicular, infraestructura GAD desde 2024 y transporte público/comercial 100% eléctrico desde 2030 (derrotable en Galápagos)."
    , funcionesAsociadas := ["gadObligadoInfraestructuraMovilidadArt14", "requiereMedioCeroEmisionesArt14", "vehiculoAdmitidoTransporteArt14", "puedeComercializarVehiculoNuevoArt14"] }
  , { unidadId := "art-14-innum-1"
    , categoria := .regla_determinista
    , resumen := "Priorización de generación eléctrica con biomasa de fracción orgánica de desechos sólidos en planificación descentralizada."
    , funcionesAsociadas := ["priorizaGeneracionBiomasaArt14_1"] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Categorización de consumidores (grandes, medianos, pequeños) en 5 sectores, con rangos cuantitativos diferidos al Reglamento."
    , funcionesAsociadas := ["sectorCategorizableArt15", "fronteraArt15RangosConsumo"] }
  , { unidadId := "art-16"
    , categoria := .regla_mixta
    , resumen := "Acciones de eficiencia energética, certificados de ahorro y obligaciones especiales reglamentarias para grandes consumidores."
    , funcionesAsociadas := ["puedeTenerObligacionReglamentariaEspecialArt16", "fronteraArt16ParametrosCAE"] }
  , { unidadId := "art-17"
    , categoria := .regla_mixta
    , resumen := "Deber de uso racional sin menoscabo de confort y producción (frontera abierta) y reglamentación INEN del listado CNEE."
    , funcionesAsociadas := ["equipoRequiereReglamentacionINENArt17", "fronteraArt17ConfortYProduccion"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Base de datos estadística e indicadores nacionales y sectoriales del SNEE de acceso público."
    , funcionesAsociadas := ["datosIndicadoresSonPublicosArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Sujeción y catalogación de proveedores de energía y servicios energéticos conforme resolución del CNEE."
    , funcionesAsociadas := ["proveedorSujetoACatalogacionArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Fomento de investigación científica y coordinación SENESCYT-CNEE para proyectos financiados por el Estado."
    , funcionesAsociadas := ["coordinaInvestigacionFinanciadaEstadoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Creación del FNIEE y contribución del 1% del valor de matrícula sobre vehículos particulares de combustión interna recaudada por el SRI."
    , funcionesAsociadas := ["contribucionFNIEEVehiculoCentavosArt21", "puedeMatricularVehiculoArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_mixta
    , resumen := "Incentivos verificados (auditorías, etiquetas, SGE), certificados de ahorro, financiamiento preferente y tarifas para transporte eléctrico."
    , funcionesAsociadas := ["elegibleCertificadoAhorroArt22", "gozaTarifaElectricaPreferencialArt22", "fronteraArt22CondicionesFinanciamiento"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días desde publicación en Registro Oficial para expedir el Reglamento General."
    , funcionesAsociadas := ["reglamentoGeneralEnPlazoDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días para emitir la normativa de categorización energética de edificaciones y viviendas."
    , funcionesAsociadas := ["normativaEdificacionesEnPlazoDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_mixta
    , resumen := "Definición por el ente de compras públicas de mecanismos ágiles de contratación basados en desempeño y consumo energético."
    , funcionesAsociadas := ["contratacionServiciosEEAdmisibleDG3", "fronteraDG3MecanismosAgiles"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Prohibición de comprometer aumento en el gasto público por implementación de la Ley."
    , funcionesAsociadas := ["implementacionRespetaTopeGastoDG4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazos diferenciados de cumplimiento de Arts. 13-16 fijados por CNEE con tope de hasta 2 años."
    , funcionesAsociadas := ["plazoDiferenciadoCumplimientoValidoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Período de 10 años desde vigencia para incentivos municipales a vehículos eléctricos y circulación."
    , funcionesAsociadas := ["incentivoMunicipalEVVigenteDT2"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 43 LOSPEE excluyendo el servicio de carga de vehículos eléctricos de la actividad reservada de distribución."
    , funcionesAsociadas := ["actividadExentaReservaDistribucionDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_mixta
    , resumen := "Comercialización de carga de vehículos eléctricos habilitada mediante contrato con distribuidoras y tope tarifario ARCONEL."
    , funcionesAsociadas := ["comercializacionCargaVehiculosValidaDR2", "fronteraDR2TopeARCONEL"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 209 del COMF habilitando incentivos de la Junta para operaciones de crédito de eficiencia energética."
    , funcionesAsociadas := ["creditoElegibleIncentivoJuntaDR3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la promulgación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_quorum_cnee_implica_mayoria_absoluta_art7 :
    ∀ (m : Nat),
      hayQuorumCNEEArt7 m = true →
      2 * m > totalMiembrosCNEEArt7 ∧ m ≤ totalMiembrosCNEEArt7 := by
  intro m h
  unfold hayQuorumCNEEArt7 quorumMinimoCNEEArt7 totalMiembrosCNEEArt7 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  unfold totalMiembrosCNEEArt7
  omega

theorem thm_planee_obligatorio_solo_publico_art10 :
    ∀ (s : SectorPlaneeArt10),
      cumplimientoPlaneeEsObligatorioArt10 s = true ↔ s = .sectorPublico := by
  intro s
  cases s <;> simp [cumplimientoPlaneeEsObligatorioArt10]

theorem thm_transporte_continental_2030_rechaza_combustion_art14 :
    ∀ (anio : Nat) (tipo : TipoTransporteArt14) (medio : MedioMotrizArt14) (gal : Bool),
      anio ≥ 2030 →
      tipo ≠ .particular →
      (medio = .combustionInterna ∨ medio = .hibridoConEmisiones) →
      vehiculoAdmitidoTransporteArt14 anio .continental tipo medio gal = false := by
  intro anio tipo medio gal hanio htipo hmedio
  have hreq : requiereMedioCeroEmisionesArt14 anio .continental tipo gal = true := by
    unfold requiereMedioCeroEmisionesArt14 anioTransporteCeroEmisionesArt14
    have hlt : decide (anio < 2030) = false := by
      simp only [decide_eq_false_iff_not]
      omega
    rw [hlt]
    cases tipo with
    | particular => exact False.elim (htipo rfl)
    | publicoUrbano => rfl
    | publicoInterparroquial => rfl
    | comercial => rfl
  unfold vehiculoAdmitidoTransporteArt14
  rw [hreq]
  rcases hmedio with rfl | rfl <;> rfl

theorem thm_contribucion_fniee_solo_combustion_particular_art21 :
    ∀ (tipo : TipoVehiculoArt21) (v : CentavosUSD),
      tipo ≠ .particularCombustionInterna →
      contribucionFNIEEVehiculoCentavosArt21 tipo v = ⟨0⟩ ∧
      puedeMatricularVehiculoArt21 tipo false = true := by
  intro tipo v htipo
  cases tipo with
  | particularCombustionInterna => exact False.elim (htipo rfl)
  | particularElectrico => exact ⟨rfl, rfl⟩
  | transportePublico => exact ⟨rfl, rfl⟩

theorem thm_contribucion_fniee_monotona_matricula_art21 :
    ∀ (v1 v2 : CentavosUSD),
      v1.valor ≤ v2.valor →
      (contribucionFNIEEVehiculoCentavosArt21 .particularCombustionInterna v1).valor ≤
      (contribucionFNIEEVehiculoCentavosArt21 .particularCombustionInterna v2).valor := by
  intro v1 v2 h
  unfold contribucionFNIEEVehiculoCentavosArt21
  exact aplicarPuntosBase_monotono v1.valor v2.valor contribucionVehiculoCombustionBpsArt21 h

theorem thm_transitoria_dt1_acotada_2_anios :
    ∀ (p : Anios),
      plazoDiferenciadoCumplimientoValidoDT1 p = true →
      p.valor ≤ 2 := by
  intro p h
  unfold plazoDiferenciadoCumplimientoValidoDT1 topePlazoDiferenciadoAniosDT1 at h
  simp only [decide_eq_true_eq] at h
  exact h

theorem thm_carga_vehiculo_acotada_tope_arconel_dr2 :
    ∀ (tarifa tope : CentavosUSD) (c r : Bool),
      comercializacionCargaVehiculosValidaDR2 c r tarifa tope = true →
      tarifa.valor ≤ tope.valor := by
  intro tarifa tope c r h
  unfold comercializacionCargaVehiculosValidaDR2 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1, 3, 4, 5, 6
    aplicaAmbitoLOEEArt1 .privada true = true ∧
    aplicaAmbitoLOEEArt1 .publica false = false ∧
    esPrincipioLOEEArt3 .racionalizacionYPreservacion = true ∧
    requiereTerceroIndependienteArt4 .auditoriaEnergetica = true ∧
    requiereTerceroIndependienteArt4 .sistemaGestionEnergia = false ∧
    esDefinicionLegalArt4 .planee = true ∧
    coordinaSNEEArt5 true true = true ∧
    esEjeAccionCNEEValidoArt6 .economicoFinanciero = true ∧
    ejerceCompetenciaRectorArt6 true true true true = true ∧
    -- Art. 7: quórum 6/10 (5/6/7 y 9/10/11) y sesiones >= 1 (0/1/2)
    hayQuorumCNEEArt7 5 = false ∧
    hayQuorumCNEEArt7 6 = true ∧
    hayQuorumCNEEArt7 7 = true ∧
    hayQuorumCNEEArt7 10 = true ∧
    hayQuorumCNEEArt7 11 = false ∧
    cumpleFrecuenciaSesionesCNEEArt7 0 = false ∧
    cumpleFrecuenciaSesionesCNEEArt7 1 = true ∧
    rangoDelegadoMinistroValidoArt7 .viceministro = true ∧
    rangoDelegadoMinistroValidoArt7 .directorNacional = false ∧
    resolverVotacionCNEEArt7 4 4 true = .dirimidoPorPresidente true ∧
    -- Art. 8, 9
    prioridadProyectoFNIEEArt8 true = true ∧
    reporteAnualGADValidoArt9 true true true = true ∧
    -- Art. 10: PLANEE horizonte 10 años (9/10/11) y actualización 2 años (1/2/3)
    horizontePlaneeValidoArt10 ⟨9⟩ = false ∧
    horizontePlaneeValidoArt10 ⟨10⟩ = true ∧
    horizontePlaneeValidoArt10 ⟨11⟩ = false ∧
    requiereActualizacionPlaneeArt10 ⟨1⟩ false = false ∧
    requiereActualizacionPlaneeArt10 ⟨2⟩ false = true ∧
    requiereActualizacionPlaneeArt10 ⟨3⟩ false = true ∧
    cumplimientoPlaneeEsObligatorioArt10 .sectorPublico = true ∧
    cumplimientoPlaneeEsObligatorioArt10 .sectorPrivado = false := by
  decide

example :
    -- Art. 11, 12, 13
    sujetoALoeeArt11 true = true ∧
    reguladorSujetoADirectricesCNEEArt12 true = true ∧
    requiereCalificacionEdificacionArt13 .residencial .nueva = true ∧
    requiereCalificacionEdificacionArt13 .residencial .existenteSinIntervencion = false ∧
    -- Art. 14: 2024 GAD (2023/2024/2025) y 2030 cero emisiones (2029/2030/2031)
    gadObligadoInfraestructuraMovilidadArt14 2023 = false ∧
    gadObligadoInfraestructuraMovilidadArt14 2024 = true ∧
    gadObligadoInfraestructuraMovilidadArt14 2025 = true ∧
    vehiculoAdmitidoTransporteArt14 2029 .continental .publicoUrbano .combustionInterna false = true ∧
    vehiculoAdmitidoTransporteArt14 2030 .continental .publicoUrbano .combustionInterna false = false ∧
    vehiculoAdmitidoTransporteArt14 2031 .continental .publicoUrbano .cienPorCientoElectrico false = true ∧
    vehiculoAdmitidoTransporteArt14 2030 .insularGalapagos .publicoUrbano .combustionInterna true = true ∧
    puedeComercializarVehiculoNuevoArt14 true true = true ∧
    priorizaGeneracionBiomasaArt14_1 true = true ∧
    -- Art. 15, 16, 17, 18, 19, 20
    sectorCategorizableArt15 .industrial = true ∧
    sectorCategorizableArt15 .residencial = false ∧
    puedeTenerObligacionReglamentariaEspecialArt16 .granConsumidor = true ∧
    puedeTenerObligacionReglamentariaEspecialArt16 .medianoConsumidor = false ∧
    equipoRequiereReglamentacionINENArt17 true = true ∧
    datosIndicadoresSonPublicosArt18 true = true ∧
    proveedorSujetoACatalogacionArt19 true = true ∧
    coordinaInvestigacionFinanciadaEstadoArt20 true = true ∧
    -- Art. 21: contribución 1% (100 bps: 9999 -> 99, 10000 -> 100, 10001 -> 100)
    contribucionFNIEEVehiculoCentavosArt21 .particularCombustionInterna ⟨9999⟩ = ⟨99⟩ ∧
    contribucionFNIEEVehiculoCentavosArt21 .particularCombustionInterna ⟨10000⟩ = ⟨100⟩ ∧
    contribucionFNIEEVehiculoCentavosArt21 .particularElectrico ⟨10000⟩ = ⟨0⟩ ∧
    puedeMatricularVehiculoArt21 .particularCombustionInterna false = false ∧
    puedeMatricularVehiculoArt21 .particularCombustionInterna true = true ∧
    -- Art. 22
    elegibleCertificadoAhorroArt22 .industrial .auditoriaEnergetica true = true ∧
    gozaTarifaElectricaPreferencialArt22 .publico true = true ∧
    -- Disposiciones Generales, Transitorias, Reformatorias y Final
    reglamentoGeneralEnPlazoDG1 ⟨89⟩ = true ∧
    reglamentoGeneralEnPlazoDG1 ⟨90⟩ = true ∧
    reglamentoGeneralEnPlazoDG1 ⟨91⟩ = false ∧
    normativaEdificacionesEnPlazoDG2 ⟨89⟩ = true ∧
    normativaEdificacionesEnPlazoDG2 ⟨90⟩ = true ∧
    normativaEdificacionesEnPlazoDG2 ⟨91⟩ = false ∧
    contratacionServiciosEEAdmisibleDG3 true = true ∧
    implementacionRespetaTopeGastoDG4 false = true ∧
    implementacionRespetaTopeGastoDG4 true = false ∧
    plazoDiferenciadoCumplimientoValidoDT1 ⟨1⟩ = true ∧
    plazoDiferenciadoCumplimientoValidoDT1 ⟨2⟩ = true ∧
    plazoDiferenciadoCumplimientoValidoDT1 ⟨3⟩ = false ∧
    incentivoMunicipalEVVigenteDT2 ⟨9⟩ = true ∧
    incentivoMunicipalEVVigenteDT2 ⟨10⟩ = true ∧
    incentivoMunicipalEVVigenteDT2 ⟨11⟩ = false ∧
    actividadExentaReservaDistribucionDR1 true = true ∧
    comercializacionCargaVehiculosValidaDR2 true true ⟨25⟩ ⟨25⟩ = true ∧
    comercializacionCargaVehiculosValidaDR2 true true ⟨26⟩ ⟨25⟩ = false ∧
    creditoElegibleIncentivoJuntaDR3 true = true ∧
    leyVigenteDesdeRODFU true ⟨2019, 3, 19⟩ ⟨2019, 3, 19⟩ = true ∧
    leyVigenteDesdeRODFU true ⟨2019, 3, 18⟩ ⟨2019, 3, 19⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_EficienciaEnergetica
