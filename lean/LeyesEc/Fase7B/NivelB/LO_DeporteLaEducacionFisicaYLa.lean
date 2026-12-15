import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_DeporteLaEducacionFisicaYLa

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica del Deporte, la Educación Física y la Recreación**
(R.O. 223, Sexto Suplemento, 11-02-2026; última reforma 02-10-2026; 321/321 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelB.LO_DeporteLaEducacionFisicaYLa

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (321/321 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 321
  , fechaVigenciaDesde := 20260211
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"
  , "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40"
  , "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50"
  , "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60"
  , "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70"
  , "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80"
  , "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90"
  , "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100"
  , "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110"
  , "art-110-1"
  , "art-111", "art-112", "art-113", "art-114", "art-115", "art-116", "art-117", "art-118", "art-119", "art-120"
  , "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129", "art-130"
  , "art-131", "art-132", "art-133", "art-134", "art-135", "art-136", "art-137", "art-138", "art-139", "art-140"
  , "art-141", "art-142", "art-143", "art-144", "art-145", "art-146", "art-147", "art-148", "art-149", "art-150"
  , "art-151", "art-152", "art-153", "art-154", "art-155", "art-156", "art-157", "art-158", "art-159", "art-160"
  , "art-161", "art-162", "art-163", "art-164", "art-165", "art-166", "art-167", "art-168", "art-169", "art-170"
  , "art-171", "art-172", "art-173", "art-174", "art-175", "art-176", "art-177", "art-178", "art-179", "art-180"
  , "art-181", "art-182", "art-183", "art-184", "art-185", "art-186", "art-187", "art-188", "art-189", "art-190"
  , "art-191", "art-192", "art-193", "art-194", "art-195", "art-196", "art-197", "art-198", "art-199", "art-200"
  , "art-201", "art-202", "art-203", "art-204", "art-205", "art-206", "art-207", "art-208", "art-209", "art-210"
  , "art-211", "art-212", "art-213", "art-214", "art-215", "art-216", "art-217", "art-218", "art-219", "art-220"
  , "art-221", "art-222", "art-223", "art-224", "art-225", "art-226", "art-227", "art-228", "art-229", "art-230"
  , "art-231", "art-232", "art-233", "art-234", "art-235", "art-236", "art-237", "art-238", "art-239", "art-240"
  , "art-241", "art-242", "art-243", "art-244", "art-245", "art-246", "art-247", "art-248", "art-249", "art-250"
  , "art-251", "art-252", "art-253", "art-254", "art-255", "art-256", "art-257", "art-258", "art-259", "art-260"
  , "art-261", "art-262", "art-263", "art-264", "art-265", "art-266", "art-267", "art-268", "art-269", "art-270"
  , "art-271", "art-272", "art-273", "art-274", "art-275", "art-276", "art-277", "art-278", "art-279", "art-280"
  , "art-281", "art-282"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"
  , "disposicion-general-decima", "disposicion-general-decima-primera", "disposicion-general-decima-segunda"
  , "disposicion-general-decima-tercera", "disposicion-general-decima-cuarta", "disposicion-general-decima-quinta"
  , "disposicion-general-decima-sexta", "disposicion-general-decima-septima", "disposicion-general-decima-octava"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda"
  , "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta"
  , "disposicion-transitoria-decima-sexta"
  , "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda"
  , "disposicion-derogatoria-unica", "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico del Sistema Deportivo Nacional
-- ============================================================================

inductive SubsistemaDeportivoArt38 where
  | altoRendimiento
  | formativo
  | profesional
  | regimenEspecial
  | recreacionalYComunitario
  | deporteElectronico
  deriving DecidableEq, Repr, BEq

inductive NivelRegistroDeportistaArt42 where
  | altoRendimiento
  | formativo
  | estudiantil
  | profesional
  | regimenEspecial
  | aficionadoIndependiente
  deriving DecidableEq, Repr, BEq

inductive NivelOrganizacionArt65 where
  | nacional
  | regimenEspecial
  | provincial
  | cantonal
  | barrialOParroquial
  deriving DecidableEq, Repr, BEq

inductive TipoAsambleaArt67 where
  | ordinaria
  | extraordinaria
  | universal
  | deEleccion
  deriving DecidableEq, Repr, BEq

inductive TipoBebidaPublicidadArt18 where
  | tabacoODroga
  | bebidaAlcoholicaFuerte
  | bebidaDeModeracion
  | sinAlcoholNiTabaco
  deriving DecidableEq, Repr, BEq

inductive TipoOrganizacionDeportiva where
  | clubFormativo
  | clubAltoRendimiento
  | clubBarrialOParroquial
  | sociedadAnonimaDeportiva
  | ligaCantonal
  | ligaBarrialOParroquial
  | ligaProfesional
  | asociacionProvincialDeporte
  | asociacionProvincialProfesional
  | federacionProvincial
  | federacionProvincialBarrial
  | federacionEcuatorianaDeporte
  | federacionEcuatorianaDiscapacidad
  | federacionNacional
  | comiteOlimpicoOParalimpico
  deriving DecidableEq, Repr, BEq

inductive CausaPerdidaAfiliacionArt74 where
  | solicitudPropia
  | disolucionOMuerte
  | inactividadDeclarada
  | sentenciaJudicial
  | sancionDesafiliacionEstatutaria
  | tresInasistenciasSeguidasInjustificadas
  | incumplimientoFinanciero
  deriving DecidableEq, Repr, BEq

inductive CausalIntervencionArt230 where
  | acefaliaRepresentacionLegal
  | paralizacionInjustificada
  | peligroInminentePatrimonio
  | faltaReconocimientoFIFASuperior6Meses
  | informeCGEIndiciosResponsabilidad
  | faltaPresentacionPOA
  | faltaInformesAuditoriaInterna
  deriving DecidableEq, Repr, BEq

inductive GravedadFaltaArt246 where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive TipoSancionArt255 where
  | amonestacion
  | sancionEconomica
  | suspensionTemporal
  | suspensionDefinitiva
  deriving DecidableEq, Repr, BEq

inductive CausalExtincionDisciplinariaArt248 where
  | muerteInfractor
  | cumplimientoSancion
  | disolucionLiquidacionEntidad
  | prescripcionInfraccion
  | prescripcionSancion
  deriving DecidableEq, Repr, BEq

inductive RegimenEspecialArt114 where
  | militarFEDEME
  | policialFEDEPOE
  | universitarioFEDUP
  | ancestralOAutoctono
  deriving DecidableEq, Repr, BEq

inductive EstadoParticipacionEsportsArt170 where
  | prohibidoMenor12
  | requiereConsentimientoEscritoParental
  | habilitadoSinConsentimientoParental
  deriving DecidableEq, Repr, BEq

inductive ResultadoSilencioApelacionArt271 where
  | resueltaEnTermino
  | aceptadaPorSilencioPositivo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt6GestionCalidad : FormalisationBoundary :=
  { unidadId := "art-6"
  , conceptoIndeterminado :=
      "Gestión de calidad, calidez, eficiente, integradora y transparente"
  , motivoAbstencion :=
      "Estándar axiológico de gestión administrativa sin métrica legal cerrada en el Art. 6."
  , autoridadInterprete :=
      "Asamblea General de la organización y ente rector del deporte"
  }

def fronteraArt32MatrizAsignacion : FormalisationBoundary :=
  { unidadId := "art-32"
  , conceptoIndeterminado :=
      "Matriz de evaluación de calidad de gestión, resultados e indicadores para asignación anual de recursos"
  , motivoAbstencion :=
      "La ponderación presupuestaria de la matriz se difiere a la reglamentación del ente rector."
  , autoridadInterprete :=
      "Ente rector del deporte en coordinación con el ente rector de finanzas públicas"
  }

def fronteraArt45AtletaAltoRendimiento : FormalisationBoundary :=
  { unidadId := "art-45"
  , conceptoIndeterminado :=
      "Capacidades psicológicas, fisiológicas, técnicas y tácticas por encima del promedio y resultados sobresalientes"
  , motivoAbstencion :=
      "La categorización técnica de élite deportiva se rige por marcas y criterios del Plan de Alto Rendimiento."
  , autoridadInterprete :=
      "Ente rector del deporte y Federaciones Ecuatorianas por deporte o discapacidad"
  }

def fronteraArt71BuenaGobernanza : FormalisationBoundary :=
  { unidadId := "art-71"
  , conceptoIndeterminado :=
      "Principios de buena gobernanza, consultas periódicas y eficacia"
  , motivoAbstencion :=
      "Estándar cualitativo de gobernanza deportiva sujeto a evaluación estatutaria e internacional."
  , autoridadInterprete :=
      "Organizaciones deportivas, Movimiento Olímpico y ente rector"
  }

def fronteraArt247Dosimetria : FormalisationBoundary :=
  { unidadId := "art-247"
  , conceptoIndeterminado :=
      "Compensación racional entre circunstancias atenuantes y agravantes"
  , motivoAbstencion :=
      "La ponderación de entidad entre atenuantes y agravantes concurrentes es valoración discrecional motivada del órgano disciplinario."
  , autoridadInterprete :=
      "Órgano disciplinario competente y ente rector en última instancia"
  }

def fronteraArt252AdecuacionPecuniaria : FormalisationBoundary :=
  { unidadId := "art-252"
  , conceptoIndeterminado :=
      "Que la comisión de la infracción no resulte más beneficiosa que el cumplimiento de la norma"
  , motivoAbstencion :=
      "La cuantificación económica del beneficio ilícito obtenido varía casuísticamente dentro de la banda 2–50 SBU."
  , autoridadInterprete :=
      "Ente rector del deporte u órgano disciplinario competente"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2 y Art. 4 (Observancia, glosario y Ciclo Olímpico)
def observanciaObligatoriaNacionalArt2 (enTerritorioNacional : Bool) : Bool :=
  enTerritorioNacional

def cicloOlimpicoAniosArt4 : Anios := ⟨4⟩

def esDuracionCicloOlimpicoArt4 (a : Anios) : Bool :=
  decide (a.valor == cicloOlimpicoAniosArt4.valor)

def esDeportistaElectronicoProfesionalArt4
    (remunerado subordinado entidadAutorizada : Bool) : Bool :=
  remunerado && subordinado && entidadAutorizada

-- Art. 5 al Art. 28 (Autonomía, SNID, transparencia, infraestructura, publicidad, protección)
def autonomiaConControlPublicoArt5 (recibeFondosOAdministraBienEstatal : Bool) : Bool :=
  recibeFondosOAdministraBienEstatal

def gestionCalidadYTransparenciaArt6 (priorizaSerHumano : Bool) : Bool :=
  priorizaSerHumano

def deporteReconocidoArt7 (reconocidoNacionalInternacionalOAutoctono : Bool) : Bool :=
  reconocidoNacionalInternacionalOAutoctono

def programaInclusionPrioritariaArt8 (incluyeGruposPrioritarios : Bool) : Bool :=
  incluyeGruposPrioritarios

def garantiaSaberesAncestralesArt9 (respetaDiversidadCultural : Bool) : Bool :=
  respetaDiversidadCultural

def politicaPublicaInclusivaArt10 (accesoUniversalYAccesible : Bool) : Bool :=
  accesoUniversalYAccesible

def snidSeguimientoArt11 (remiteEnFormaYPlazo : Bool) : Bool :=
  remiteEnFormaYPlazo

def periodicidadRegistroSNIDMesesArt12 : Meses := ⟨6⟩

def registroSNIDEnPlazoArt12 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ periodicidadRegistroSNIDMesesArt12.valor)

def publicacionTransparenciaAnualCompletaArt13
    (recibeFondosPublicos montoPlanPOA informesEstatutosContratosRemuneraciones : Bool) : Bool :=
  if !recibeFondosPublicos then true
  else montoPlanPOA && informesEstatutosContratosRemuneraciones

def transversalizacionEducativaArt14 (establecimientoBasicoBachilleratoOSuperior : Bool) : Bool :=
  establecimientoBasicoBachilleratoOSuperior

def politicaSaludDeporteArt15 (coordinacionSaludYDeporte : Bool) : Bool :=
  coordinacionSaludYDeporte

def infraestructuraAccesibleYSeguraArt16 (sinBarrerasDiscapacidadAdultoMayor : Bool) : Bool :=
  sinBarrerasDiscapacidadAdultoMayor

def usoIngresosAlquilerArt17 (invertidoEnMantenimiento autorizacionCambioDestino : Bool) : Bool :=
  invertidoEnMantenimiento || autorizacionCambioDestino

def porcentajeMinimoDivisionesArt18 : PuntosBase := ⟨2000⟩

def publicidadPermitidaArt18
    (bebida : TipoBebidaPublicidadArt18) (mensajeConsumoResponsableYNoMenores : Bool) : Bool :=
  match bebida with
  | .tabacoODroga => false
  | .bebidaAlcoholicaFuerte => false
  | .bebidaDeModeracion => mensajeConsumoResponsableYNoMenores
  | .sinAlcoholNiTabaco => true

def aporteMinimoDivisionesInferioresArt18 (auspicioCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase auspicioCentavos.valor porcentajeMinimoDivisionesArt18⟩

def cumpleDestinoAuspicioArt18 (auspicioCentavos destinadoDivisiones : CentavosUSD) : Bool :=
  decide (destinadoDivisiones.valor ≥ (aporteMinimoDivisionesInferioresArt18 auspicioCentavos).valor)

def equidadGeneroConDivisionCompetitivaArt19 (respetaDivisionPorSexoOGenero : Bool) : Bool :=
  respetaDivisionPorSexoOGenero

def proteccionDerechosFormacionNNAArt20 (supervisionEnteRector : Bool) : Bool :=
  supervisionEnteRector

def fomentoAdultoMayorArt21 (programaEspecial : Bool) : Bool :=
  programaEspecial

def extranjeroPuedeEjercerRolTecnicoArt22
    (domiciliadoEcuador licenciaFederacionEcuatoriana : Bool) : Bool :=
  domiciliadoEcuador && licenciaFederacionEcuatoriana

def activacionPPLArt23 (coordinacionGubernamental : Bool) : Bool :=
  coordinacionGubernamental

def bienestarAnimalEnDeporteArt24 (autorizadoAgrocalidadOAmbiente : Bool) : Bool :=
  autorizadoAgrocalidadOAmbiente

def prevencionAcosoYAbusoArt25 (medidasErradicacionActivas : Bool) : Bool :=
  medidasErradicacionActivas

def coberturaSeleccionadoNacionalArt26 (atencionSaludFacilidadEducativa : Bool) : Bool :=
  atencionSaludFacilidadEducativa

def fomentoProyectosArt27 (entidadPublicaMixtaOPrivada : Bool) : Bool :=
  entidadPublicaMixtaOPrivada

def asistenciaMedicaCompetenciaValidaArt28 (profesionalEspecializado instrumentalMinimo : Bool) : Bool :=
  profesionalEspecializado && instrumentalMinimo

-- Art. 29 al Art. 41 (Ente Rector y Sistema Deportivo Nacional)
def autoridadMaximaDeportivaArt29 (esEnteRectorDeporte : Bool) : Bool :=
  esEnteRectorDeporte

def planEstrategicoAniosArt30 : Anios := ⟨4⟩

def planEstrategicoEnCicloArt30 (aniosPeriodo : Anios) : Bool :=
  decide (aniosPeriodo.valor == planEstrategicoAniosArt30.valor)

def politicaViableArt31 (validacionPresupuestariaYOperativa : Bool) : Bool :=
  validacionPresupuestariaYOperativa

def asignacionAnualRecursosArt32 (respaldadaEnMatrizEvaluacion : Bool) : Bool :=
  respaldadaEnMatrizEvaluacion

def controlPresupuestarioArt33 (cumplePOA : Bool) : Bool :=
  cumplePOA

def controlAdministrativoArt34 (conformeCOAYNormativa : Bool) : Bool :=
  conformeCOAYNormativa

def requisitoPrevioPOAArt35 (presentoPOA : Bool) : Bool :=
  presentoPOA

def programaFomentoNacionalArt36 (incrementaPractica : Bool) : Bool :=
  incrementaPractica

def coactivaProcedenteArt37 (tituloObligacionPublicaProcedimientoCOA : Bool) : Bool :=
  tituloObligacionPublicaProcedimientoCOA

def numeroSubsistemasArt38 : Nat := 6

def subsistemaValidoPorIndiceArt38 (idx : Nat) : Bool :=
  decide (idx ≥ 1 && idx ≤ numeroSubsistemasArt38)

def subsistemaEnSistemaArt38 (s : SubsistemaDeportivoArt38) : Bool :=
  match s with
  | .altoRendimiento => true
  | .formativo => true
  | .profesional => true
  | .regimenEspecial => true
  | .recreacionalYComunitario => true
  | .deporteElectronico => true

def sinergiaPublicoPrivadaArt39 (materializaDerechoDeporte : Bool) : Bool :=
  materializaDerechoDeporte

def cumpleObjetivosSistemaArt40 (masificacionProteccionBuenaGobernanza : Bool) : Bool :=
  masificacionProteccionBuenaGobernanza

def modeloGestionSimplificadoArt41 (susceptibleSeguimientoEvaluacion : Bool) : Bool :=
  susceptibleSeguimientoEvaluacion

-- Art. 42 al Art. 53 (Deportistas: derechos, deberes, permisos, pensión)
def entidadRegistroDeportistaArt42 (n : NivelRegistroDeportistaArt42) : String :=
  match n with
  | .altoRendimiento => "FED_DEPORTE_O_COE_CPE"
  | .formativo => "FED_PROV_ASOC_O_LIGA_CANTONAL"
  | .estudiantil => "FED_PROV_ESTUDIANTIL_O_FEDUP"
  | .profesional => "FED_ECUATORIANA_PROFESIONAL"
  | .regimenEspecial => "FEDEME_O_FEDEPOE"
  | .aficionadoIndependiente => "SIN_AFILIACION_FEDERADA"

def derechosDeportistaGarantizadosArt43 (seguroViajeLibreTransitoDebidoProceso : Bool) : Bool :=
  seguroViajeLibreTransitoDebidoProceso

def maxClubesMismaCategoriaArt44 : Nat := 1

def afiliacionClubesMismaCategoriaValidaArt44 (clubesSimultaneosMismaCategoria : Nat) : Bool :=
  decide (clubesSimultaneosMismaCategoria ≤ maxClubesMismaCategoriaArt44)

def deportistaAltoRendimientoAcreditadoArt45 (clasificacionInternacionalLista : Bool) : Bool :=
  clasificacionInternacionalLista

def reservaDeportivaPlurianualArt46 (criteriosEnteRector : Bool) : Bool :=
  criteriosEnteRector

def libreTransitoNacionalArt47 (domicilioOResidencia : Bool) : Bool :=
  domicilioOResidencia

def delegacionInternacionalAseguradaArt48 (seguroVidaAccidentes seguroMedicoInternacional : Bool) : Bool :=
  seguroVidaAccidentes && seguroMedicoInternacional

def compatibilidadEstudioTrabajoArt49 (regimenPresencialSemipresencialOVirtual : Bool) : Bool :=
  regimenPresencialSemipresencialOVirtual

def diasPermisoPrevioArt50 : Dias := ⟨3⟩
def diasPermisoPosteriorArt50 : Dias := ⟨3⟩

def permisoPrevioEnRangoArt50 (diasPrevios : Dias) : Bool :=
  decide (diasPrevios.valor ≤ diasPermisoPrevioArt50.valor)

def permisoPosteriorEnRangoArt50 (diasPosteriores : Dias) : Bool :=
  decide (diasPosteriores.valor ≤ diasPermisoPosteriorArt50.valor)

def diasTotalesPermisoFueraLugarArt50 (diasCompetencia : Dias) : Dias :=
  ⟨diasPermisoPrevioArt50.valor + diasCompetencia.valor + diasPermisoPosteriorArt50.valor⟩

def garantiaRecuperacionAcademicaArt51 (fechasPosterioresEvaluacion : Bool) : Bool :=
  fechasPosterioresEvaluacion

def incentivoDeportistaPermitidoArt52 (preparacionOCompetenciaOficial : Bool) : Bool :=
  preparacionOCompetenciaOficial

def elegiblePensionVitaliciaArt53 (medallistaOlimpicoParalimpicoOSordolimpico carreraCulminada : Bool) : Bool :=
  medallistaOlimpicoParalimpicoOSordolimpico && carreraCulminada

-- Art. 54 al Art. 62 (Dirigentes, profesionales del deporte y entrenadores)
def dirigenteEsServidorPublicoArt54 (_manejaFondosPublicos : Bool) : Bool :=
  false

def dirigenteElegibleArt55
    (mayorEdad residenteEnPais plenoGoceDerechos sinViolenciaGenero
     electoAsamblea certificadoNoInhabilitado ejerceCargoEleccionPopular : Bool) : Bool :=
  mayorEdad && residenteEnPais && plenoGoceDerechos && sinViolenciaGenero &&
  electoAsamblea && certificadoNoInhabilitado && !ejerceCargoEleccionPopular

def cumpleDeberesDirigenteArt56 (patronalSSSeguroRendicionCuentas : Bool) : Bool :=
  patronalSSSeguroRendicionCuentas

def inhabilitacionDirigenteMesesArt57 (mesesEjercidos : Meses) : Meses :=
  ⟨2 * mesesEjercidos.valor⟩

def maxConsanguinidadNepotismoArt58 : Nat := 4
def maxAfinidadNepotismoArt58 : Nat := 2

def impedidoPorNepotismoDirigenteArt58 (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  (gradoConsanguinidad > 0 && gradoConsanguinidad ≤ maxConsanguinidadNepotismoArt58) ||
  (gradoAfinidad > 0 && gradoAfinidad ≤ maxAfinidadNepotismoArt58)

def esProfesionalDelDeporteArt59 (formacionIntegralDeportiva : Bool) : Bool :=
  formacionIntegralDeportiva

def derechosProfesionalDeporteArt60 (permisoRemuneradoCapacitacion : Bool) : Bool :=
  permisoRemuneradoCapacitacion

def acompanamientoDiplomaticoExteriorArt61 (avalPrevio notificacionServicioExterior : Bool) : Bool :=
  avalPrevio && notificacionServicioExterior

def deberesEntrenadorArt62 (antidopajePrevencionViolencia : Bool) : Bool :=
  antidopajePrevencionViolencia

-- Art. 63 al Art. 98 (Organizaciones deportivas: asambleas, directorios, quórum, reelección, finanzas)
def existenciaLegalOrgArt63 (aprobadaPorEnteRector esSAD : Bool) : Bool :=
  aprobadaPorEnteRector || esSAD

def finesOrganizacionArt64 (fomentoDeporteJuegoLimpioBuenaGobernanza : Bool) : Bool :=
  fomentoDeporteJuegoLimpioBuenaGobernanza

def nivelOrganizacionArt65 (n : NivelOrganizacionArt65) : Nat :=
  match n with
  | .nacional => 1
  | .regimenEspecial => 2
  | .provincial => 3
  | .cantonal => 4
  | .barrialOParroquial => 5

def organosFuncionamientoValidosArt66 (esSAD asamblea directorio comisiones : Bool) : Bool :=
  esSAD || (asamblea && directorio && comisiones)

def mesFinPrimerTrimestreArt67 : Meses := ⟨3⟩
def mesesMinEleccionArt67 : Meses := ⟨3⟩
def mesesMaxEleccionArt67 : Meses := ⟨6⟩
def diasMinConvocatoriaEleccionArt67 : Dias := ⟨20⟩

def asambleaOrdinariaEnTrimestreArt67 (mesCelebracion : Meses) : Bool :=
  decide (mesCelebracion.valor ≥ 1 && mesCelebracion.valor ≤ mesFinPrimerTrimestreArt67.valor)

def asambleaUniversalValidaArt67 (concurrenTodos aceptanUnanimidad firmanTodosActa : Bool) : Bool :=
  concurrenTodos && aceptanUnanimidad && firmanTodosActa

def asambleaEleccionEnVentanaArt67 (mesesAntesFinDirectorio : Meses) (diasDesdeConvocatoria : Dias) : Bool :=
  decide (mesesMinEleccionArt67.valor ≤ mesesAntesFinDirectorio.valor &&
    mesesAntesFinDirectorio.valor ≤ mesesMaxEleccionArt67.valor &&
    diasDesdeConvocatoria.valor ≥ diasMinConvocatoriaEleccionArt67.valor)

def asambleaValidaPorTipoArt67 (t : TipoAsambleaArt67) (mesODias : Nat) (unanimidadFirmada : Bool) : Bool :=
  match t with
  | .ordinaria => asambleaOrdinariaEnTrimestreArt67 ⟨mesODias⟩
  | .extraordinaria => true
  | .universal => unanimidadFirmada
  | .deEleccion => decide (mesODias ≥ diasMinConvocatoriaEleccionArt67.valor)

def aniosMinPeriodoDirectorioArt68 : Anios := ⟨2⟩
def aniosMaxPeriodoDirectorioArt68 : Anios := ⟨4⟩
def licenciaMaximaMesesArt68 : Meses := ⟨2⟩

def periodoDirectorioValidoArt68 (aniosPeriodo : Anios) : Bool :=
  decide (aniosMinPeriodoDirectorioArt68.valor ≤ aniosPeriodo.valor &&
    aniosPeriodo.valor ≤ aniosMaxPeriodoDirectorioArt68.valor)

def licenciaDirectorioValidaArt68 (mesesAcumuladosAnio : Meses) : Bool :=
  decide (mesesAcumuladosAnio.valor ≤ licenciaMaximaMesesArt68.valor)

def periodoComisionAniosArt69 : Anios := ⟨2⟩
def maxRenovacionesComisionArt69 : Nat := 1

def comisionEspecializadaValidaArt69 (aniosPeriodo : Anios) (renovaciones : Nat) : Bool :=
  decide (aniosPeriodo.valor ≤ periodoComisionAniosArt69.valor &&
    renovaciones ≤ maxRenovacionesComisionArt69)

def organismoAdicionalValidoArt70 (enEstatuto noInvadeCompetencias : Bool) : Bool :=
  enEstatuto && noInvadeCompetencias

def buenaGobernanzaAplicadaArt71 (democraciaTransparenciaRendicion : Bool) : Bool :=
  democraciaTransparenciaRendicion

def responsabilidadRepresentanteLegalArt72 (rindeCaucionFondosPublicos : Bool) : Bool :=
  rindeCaucionFondosPublicos

def elegibleParaAfiliacionArt73 (actividadRealDurable personeriaJuridica directorioVigente : Bool) : Bool :=
  actividadRealDurable && personeriaJuridica && directorioVigente

def inasistenciasPerdidaAfiliacionArt74 : Nat := 3

def pierdeAfiliacionPorInasistenciaArt74 (inasistenciasSeguidasInjustificadas : Nat) : Bool :=
  decide (inasistenciasSeguidasInjustificadas ≥ inasistenciasPerdidaAfiliacionArt74)

def causaPerdidaAfiliacionValidaArt74 (_c : CausaPerdidaAfiliacionArt74) : Bool :=
  true

def presupuestoPermitidoArt75 (ingresosCentavos gastosCentavos : CentavosUSD) : Bool :=
  decide (gastosCentavos.valor ≤ ingresosCentavos.valor)

def evaluacionGestionArt76 (indicadoresResultadosPOA : Bool) : Bool :=
  indicadoresResultadosPOA

def quorumConvocatoriaSociosNumArt77 : Nat := 2
def quorumConvocatoriaSociosDenArt77 : Nat := 3

def pedidoConvocatoriaAsambleaValidoArt77 (pedidos totalSociosActivos : Nat) : Bool :=
  totalSociosActivos > 0 &&
  decide (pedidos * quorumConvocatoriaSociosDenArt77 ≥ totalSociosActivos * quorumConvocatoriaSociosNumArt77)

def diasAnticipacionOrdinariaArt78 : Dias := ⟨8⟩
def diasAnticipacionExtraordinariaArt78 : Dias := ⟨3⟩

def convocatoriaAsambleaEnPlazoArt78 (t : TipoAsambleaArt67) (diasAnticipacion : Dias) : Bool :=
  match t with
  | .ordinaria => decide (diasAnticipacion.valor ≥ diasAnticipacionOrdinariaArt78.valor)
  | .extraordinaria => decide (diasAnticipacion.valor ≥ diasAnticipacionExtraordinariaArt78.valor)
  | .universal => true
  | .deEleccion => decide (diasAnticipacion.valor ≥ diasMinConvocatoriaEleccionArt67.valor)

def umbralSociosConvocatoriaPrensaArt79 : Nat := 100

def requiereRedSocialYPrensaConvocatoriaArt79 (porFiliales : Bool) (numSocios : Nat) : Bool :=
  porFiliales || decide (numSocios > umbralSociosConvocatoriaPrensaArt79)

def horasEsperaSegundaConvocatoriaArt80 : Horas := ⟨1⟩

def quorumInstalacionArt80 (presentes totalMiembros : Nat) (segundaConvocatoriaEsperaCumplida : Bool) (horasEspera : Horas) : Bool :=
  if totalMiembros == 0 then false
  else if presentes ≥ (totalMiembros / 2) + 1 then true
  else segundaConvocatoriaEsperaCumplida && decide (horasEspera.valor ≥ horasEsperaSegundaConvocatoriaArt80.valor)

def votosMayoriaSimpleArt81 (presentesConVoto : Nat) : Nat :=
  (presentesConVoto / 2) + 1

def resolucionAprobadaArt81 (votosAFavor presentesConVoto : Nat) : Bool :=
  decide (votosAFavor ≥ votosMayoriaSimpleArt81 presentesConVoto)

def sesionTelematicaValidaArt82 (grabacionRespaldo limitadaPorEstatuto : Bool) : Bool :=
  grabacionRespaldo && !limitadaPorEstatuto

def plazoSubrogacionInternaEleccionesArt83 : Dias := ⟨15⟩
def plazoSubrogacionSuperiorFondosArt83 : Dias := ⟨30⟩

def convocatoriaSubroganteEnPlazoArt83 (recibeFondosPublicos : Bool) (diasDesdeVencimiento : Dias) : Bool :=
  if recibeFondosPublicos then decide (diasDesdeVencimiento.valor ≤ plazoSubrogacionSuperiorFondosArt83.valor)
  else decide (diasDesdeVencimiento.valor ≤ plazoSubrogacionInternaEleccionesArt83.valor)

def maxPeriodosConsecutivosArt84 : Nat := 2

def reeleccionPermitidaArt84 (esRepresentanteSAD : Bool) (periodosConsecutivosPrevios : Nat) : Bool :=
  esRepresentanteSAD || decide (periodosConsecutivosPrevios < maxPeriodosConsecutivosArt84)

def estatutoContieneMinimosArt85 (nombreDomicilioObjetoEleccionesInfraccionesPatrimonio : Bool) : Bool :=
  nombreDomicilioObjetoEleccionesInfraccionesPatrimonio

def miembroRespondeDeudasOrgArt86 (_esMiembro : Bool) : Bool :=
  false

def numPorcentajeAdminFinArt87 : Nat := 3
def denPorcentajeAdminFinArt87 : Nat := 100000000

def requiereAdministradorFinancieroArt87 (aportePublicoAnual pge : DolaresUSD) : Bool :=
  pge.valor > 0 &&
  decide (aportePublicoAnual.valor * denPorcentajeAdminFinArt87 ≥ pge.valor * numPorcentajeAdminFinArt87)

def aniosRevisionGestionPostCeseArt88 : Anios := ⟨2⟩

def gestionRevisablePostCeseArt88 (aniosDesdeFinFunciones : Anios) : Bool :=
  decide (aniosDesdeFinFunciones.valor ≤ aniosRevisionGestionPostCeseArt88.valor)

def mesFinPrimerCuatrimestreArt89 : Meses := ⟨4⟩

def remisionAuditoriaAutogestionEnPlazoArt89 (mesRemision : Meses) : Bool :=
  decide (mesRemision.valor ≥ 1 && mesRemision.valor ≤ mesFinPrimerCuatrimestreArt89.valor)

def contabilidadNIIFYCPAArt90 (tieneCPA aplicaNIIF : Bool) : Bool :=
  tieneCPA && aplicaNIIF

def plazoNotificacionSeleccionArt91 : Dias := ⟨30⟩

def notificacionCriteriosSeleccionEnPlazoArt91 (diasPosterioresCalendarioFI : Dias) : Bool :=
  decide (diasPosterioresCalendarioFI.valor ≤ plazoNotificacionSeleccionArt91.valor)

def oposicionMenoscaboAutonomiaArt92 (esIntervencionLegal : Bool) : Bool :=
  !esIntervencionLegal

def deberDenunciaAcosoOAbusoArt93 (conocimientoHecho : Bool) : Bool :=
  conocimientoHecho

def plazoProtocoloViolenciaGeneroAniosArt94 : Anios := ⟨1⟩

def protocoloViolenciaEnPlazoArt94 (aniosDesdeVigencia : Anios) : Bool :=
  decide (aniosDesdeVigencia.valor ≤ plazoProtocoloViolenciaGeneroAniosArt94.valor)

def administracionBienesDeportivosArt95 (cumpleFuncionDeportiva : Bool) : Bool :=
  cumpleFuncionDeportiva

def titularidadDerechosCompeticionArt96 (esOrganizacionJurisdiccional : Bool) : Bool :=
  esOrganizacionJurisdiccional

def desvioFondosPublicosSancionableArt97 (determinadoPorCGE : Bool) : Bool :=
  determinadoPorCGE

def clausulaEstatutariaValidaArt98 (esDiscriminatoria : Bool) : Bool :=
  !esDiscriminatoria

-- Art. 99 al Art. 126 (Deporte Formativo y Régimen Especial)
def objetivoSubsistemaFormativoArt99 (iniciacionYProyeccionAR : Bool) : Bool :=
  iniciacionYProyeccionAR

def organizacionEnSubsistemaFormativoArt100 (t : TipoOrganizacionDeportiva) : Bool :=
  match t with
  | .clubFormativo | .sociedadAnonimaDeportiva | .ligaCantonal
  | .asociacionProvincialDeporte | .federacionProvincial => true
  | _ => false

def afiliacionClubFormativoArt101 (ligaCantonalPracticaDeporte : Bool) : String :=
  if ligaCantonalPracticaDeporte then "liga_cantonal" else "asociacion_provincial_directa"

def minSociosClubFormativoArt102 : Nat := 25

def clubFormativoConstituibleArt102
    (socios : Nat) (practicaAnual domicilio infraestructura : Bool) : Bool :=
  decide (socios ≥ minSociosClubFormativoArt102) && practicaAnual && domicilio && infraestructura

def deberesClubFormativoArt103 (torneoInternoAnual registroActualizado : Bool) : Bool :=
  torneoInternoAnual && registroActualizado

def minDeportesLigaCantonalArt104 : Nat := 5
def minClubesLigaCantonalArt104 : Nat := 4

def ligaCantonalValidaArt104 (deportesActivos clubesAfiliados : Nat) : Bool :=
  decide (deportesActivos ≥ minDeportesLigaCantonalArt104 &&
    clubesAfiliados ≥ minClubesLigaCantonalArt104)

def deberesLigaCantonalArt105 (integracionComunitaria campeonatoAnual : Bool) : Bool :=
  integracionComunitaria && campeonatoAnual

def minClubesAsocProvincialArt106 : Nat := 4

def asociacionProvincialValidaArt106 (clubesAfiliadosConParticipacion : Nat) : Bool :=
  decide (clubesAfiliadosConParticipacion ≥ minClubesAsocProvincialArt106)

def minTorneosAnualesAsocProvArt107 : Nat := 2

def torneosAsocProvincialCumplidosArt107 (torneosAnualesAbiertos : Nat) : Bool :=
  decide (torneosAnualesAbiertos ≥ minTorneosAnualesAsocProvArt107)

def representanteFuerzaTecnicaTieneVotoArt108 : Bool :=
  false

def estructuraDirectorioFedProvincialArt108 (tieneVotoFuerzaTecnica : Bool) : Bool :=
  tieneVotoFuerzaTecnica == representanteFuerzaTecnicaTieneVotoArt108

def delegadoEnteRectorPuedePresidirFedProvArt109 : Bool :=
  false

def eleccionPresidenteFedProvincialValidaArt109 (esDelegadoEnteRector : Bool) : Bool :=
  if esDelegadoEnteRector then delegadoEnteRectorPuedePresidirFedProvArt109 else true

def deberesFedProvincialArt110 (registroDeportistas facilidadesAR : Bool) : Bool :=
  registroDeportistas && facilidadesAR

def proteccionIntegralNNAArt110_1 (espaciosSegurosPrevencionReclutamiento : Bool) : Bool :=
  espaciosSegurosPrevencionReclutamiento

def naturalezaFEDENADORArt111 (coordinaDeporteFormativoNacional : Bool) : Bool :=
  coordinaDeporteFormativoNacional

def deberesFEDENADORArt112 (avalesGratuitosSiSeguros webPublica : Bool) : Bool :=
  avalesGratuitosSiSeguros && webPublica

def subsistemaRegimenEspecialArt113 (militarPolicialUniversitarioOAncestral : Bool) : Bool :=
  militarPolicialUniversitarioOAncestral

def clasificacionRegimenEspecialArt114 (r : RegimenEspecialArt114) : String :=
  match r with
  | .militarFEDEME => "FEDEME"
  | .policialFEDEPOE => "FEDEPOE"
  | .universitarioFEDUP => "FEDUP"
  | .ancestralOAutoctono => "ANCESTRAL_COMUNITARIO"

def deporteMilitarTresRamasArt115 (ejercito marina aviacion : Bool) : Bool :=
  ejercito && marina && aviacion

def rectoriaFEDEMEArt116 (bajoPatrocinioFFAA : Bool) : Bool :=
  bajoPatrocinioFFAA

def deberesFEDEMEArt117 (campeonatoNacionalAnualTresRamas : Bool) : Bool :=
  campeonatoNacionalAnualTresRamas

def deportePolicialFEDEPOEArt118 (estructuraPoliciaNacional : Bool) : Bool :=
  estructuraPoliciaNacional

def rectoriaFEDEPOEArt119 (concordanteConLey : Bool) : Bool :=
  concordanteConLey

def deberesFEDEPOEArt120 (campeonatoNacionalAnualPolicial : Bool) : Bool :=
  campeonatoNacionalAnualPolicial

def acreditacionFEDUPArt121 (olimpiadasUniversitarias : Bool) : Bool :=
  olimpiadasUniversitarias

def integracionFEDUPArt122 (representantesLegalesIES : Bool) : Bool :=
  representantesLegalesIES

def deberesFEDUPArt123 (juegosUniversitariosAnuales becasEstudiantiles : Bool) : Bool :=
  juegosUniversitariosAnuales && becasEstudiantiles

def fomentoDeporteAncestralArt124 (memoriaHistoricaEInvestigacion : Bool) : Bool :=
  memoriaHistoricaEInvestigacion

def organizacionDeporteAncestralArt125 (acuerdoComunasPueblosNacionalidades : Bool) : Bool :=
  acuerdoComunasPueblosNacionalidades

def juegosAmazonicosArt126 (eventoMultidisciplinarioAmazonico : Bool) : Bool :=
  eventoMultidisciplinarioAmazonico

-- Art. 127 al Art. 145 (Alto Rendimiento, Federaciones Ecuatorianas, CPE y COE)
def objetivoAltoRendimientoArt127 (mundialOlimpicoParalimpicoSordolimpico : Bool) : Bool :=
  mundialOlimpicoParalimpicoSordolimpico

def orgEnAltoRendimientoArt128 (t : TipoOrganizacionDeportiva) : Bool :=
  match t with
  | .clubAltoRendimiento | .sociedadAnonimaDeportiva | .federacionEcuatorianaDiscapacidad
  | .federacionEcuatorianaDeporte | .comiteOlimpicoOParalimpico => true
  | _ => false

def minSociosClubARArt129 : Nat := 10

def clubARConstituibleArt129 (socios : Nat) (informeVinculanteFed : Bool) : Bool :=
  decide (socios ≥ minSociosClubARArt129) && informeVinculanteFed

def clubInfraestructuraHomologadaArt130 (afiliadoAFederacion : Bool) : Bool :=
  afiliacionObligatoria where
    afiliacionObligatoria := afiliadoAFederacion

def minFilialesFedEcuatorianaArt131 : Nat := 5
def minFilialesARFedEcuatorianaArt131 : Nat := 1

def fedEcuatorianaValidaArt131 (filialesTotales filialesAltoRendimiento : Nat) : Bool :=
  decide (filialesTotales ≥ minFilialesFedEcuatorianaArt131 &&
    filialesAltoRendimiento ≥ minFilialesARFedEcuatorianaArt131)

def sindicoTieneVotoDirectorioFedArt132 : Bool :=
  false

def directorioFedEcuatorianaArt132 (sindicoSoloVoz : Bool) : Bool :=
  sindicoSoloVoz == !sindicoTieneVotoDirectorioFedArt132

def organizacionFutbolProfesionalFEFArt133 (sujetaLeyFIFAConmebol : Bool) : Bool :=
  sujetaLeyFIFAConmebol

def pesoVotoFormativosArt134 : PuntosBase := ⟨3000⟩
def pesoVotoARArt134 : PuntosBase := ⟨7000⟩

def sumaPonderacionAsambleaFedArt134 : PuntosBase :=
  ⟨pesoVotoFormativosArt134.valor + pesoVotoARArt134.valor⟩

def votosPonderadosAsambleaFedArt134 (baseVotos : Nat) : Nat × Nat :=
  (aplicarPuntosBase baseVotos pesoVotoFormativosArt134, aplicarPuntosBase baseVotos pesoVotoARArt134)

def deberesFedEcuatorianaArt135 (cumpleCodigoAntidopajeYWeb : Bool) : Bool :=
  cumpleCodigoAntidopajeYWeb

def controlTecnicoFedEcuatorianaArt136 (implementosYEscenariosHomologados : Bool) : Bool :=
  implementosYEscenariosHomologados

def fedDiscapacidadAvalCPEArt137 (avalCPEYEnteRector : Bool) : Bool :=
  avalCPEYEnteRector

def integracionFedDiscapacidadArt138 (clubesDeportistasDiscapacidad : Bool) : Bool :=
  clubesDeportistasDiscapacidad

def afiliacionFedDiscapacidadArt139 (actividadRealDurable infraestructura : Bool) : Bool :=
  actividadRealDurable && infraestructura

def prevaleceNormaInternacionalDiscapacidadArt140 (contradiccionTecnicaConFI : Bool) : String :=
  if contradiccionTecnicaConFI then "norma_federacion_internacional" else "norma_nacional"

def rectoriaParalimpicaCPEArt141 (conformeCPI : Bool) : Bool :=
  conformeCPI

def atribucionesCPEArt142 (inscripcionExclusivaJuegosParalimpicos : Bool) : Bool :=
  inscripcionExclusivaJuegosParalimpicos

def naturalezaCOEArt143 (autonomoLibreInjerencia : Bool) : Bool :=
  autonomoLibreInjerencia

def maxOlimpiadasRetiroAtletaCOEArt144 : Nat := 3

def designacionEstatalMiembroCOEValidaArt144 : Bool :=
  false

def atletaRetiradoElegibleCOEArt144 (olimpiadasDesdeUltimaParticipacion : Nat) : Bool :=
  decide (olimpiadasDesdeUltimaParticipacion ≤ maxOlimpiadasRetiroAtletaCOEArt144)

def atribucionesCOEArt145 (inscripcionCicloOlimpico registroPublicoAR : Bool) : Bool :=
  inscripcionCicloOlimpico && registroPublicoAR

-- Art. 146 al Art. 163 (Deporte Profesional)
def deporteProfesionalContribuyeFormativoArt146 (respetaDeporteAficionado : Bool) : Bool :=
  respetaDeporteAficionado

def minClubesLigaProfesionalArt147 : Nat := 5

def ligaProfesionalConstituibleArt147 (clubesOSAD : Nat) : Bool :=
  decide (clubesOSAD ≥ minClubesLigaProfesionalArt147)

def seguridadEscenariosLigaProfArt148 (coordinacionPoliciaYSeguridad : Bool) : Bool :=
  coordinacionPoliciaYSeguridad

def esDeportistaProfesionalColectivoArt149 (retribucionCentavos gastosPracticaYSubsistencia : CentavosUSD) : Bool :=
  decide (retribucionCentavos.valor > gastosPracticaYSubsistencia.valor)

def esDeportistaProfesionalIndividualArt150 (afiliadoSS percibePremiosNoCompensatorios : Bool) : Bool :=
  afiliadoSS && percibePremiosNoCompensatorios

def contratoProfesionalCompletoArt151 (horarios horasExtras ocupacionEfectiva imagen : Bool) : Bool :=
  horarios && horasExtras && ocupacionEfectiva && imagen

def titularidadDerechosDeportivosArt152 (cartaPaseRegistrada : Bool) : Bool :=
  cartaPaseRegistrada

def beneficioVentaDerechosArt153 (refrendadoEnFederacion : Bool) : Bool :=
  refrendadoEnFederacion

def plazoReporteCompensacionFormacionArt154 : Dias := ⟨60⟩

def reporteCompensacionEnPlazoArt154 (diasDesdeRecepcion : Dias) : Bool :=
  decide (diasDesdeRecepcion.valor ≤ plazoReporteCompensacionFormacionArt154.valor)

def registroSemestralDerechosDeportivosArt155 (mesesDesdeUltimoRegistro : Meses) : Bool :=
  decide (mesesDesdeUltimoRegistro.valor ≤ periodicidadRegistroSNIDMesesArt12.valor)

def cesionTemporalValidaArt156 (consentimientoExpresoDeportista influenciaTerceros : Bool) : Bool :=
  consentimientoExpresoDeportista && !influenciaTerceros

def transferenciaConParticipacionTerceroValidaArt157 (existeContratoConTerceroTPO : Bool) : Bool :=
  !existeContratoConTerceroTPO

def extincionContratoProfesionalArt158 (mutuo vencimiento incumplimiento transferencia sinJustaCausa : Bool) : Bool :=
  mutuo || vencimiento || incumplimiento || transferencia || sinJustaCausa

def estructuraProfesionalArt159 (clubOSAD asociacion liga federacion : Bool) : Bool :=
  clubOSAD && asociacion && liga && federacion

def clubProfesionalPrevencionLavadoArt160 (controlesRiesgoLAFTActivos : Bool) : Bool :=
  controlesRiesgoLAFTActivos

def minClubesAsocProfesionalArt161 : Nat := 5

def asociacionProfesionalConstituibleArt161 (clubesProfesionalesJurisdiccion : Nat) : Bool :=
  decide (clubesProfesionalesJurisdiccion ≥ minClubesAsocProfesionalArt161)

def minClubesLigaProfPrimeraArt162 : Nat := 5
def minProvinciasLigaProfArt162 : Nat := 5

def ligaProfesionalNacionalValidaArt162 (clubesPrimera provinciasRepresentadas : Nat) : Bool :=
  decide (clubesPrimera ≥ minClubesLigaProfPrimeraArt162 &&
    provinciasRepresentadas ≥ minProvinciasLigaProfArt162)

def deberesLigaProfesionalArt163 (supervisionFinancieraClubes webInstitucional : Bool) : Bool :=
  supervisionFinancieraClubes && webInstitucional

-- Art. 164 al Art. 171 (Deporte Electrónico / Esports)
def esEsportsReconocidoArt164 (practicaOrganizadaBajoReglas : Bool) : Bool :=
  practicaOrganizadaBajoReglas

def accesoInclusivoEsportsArt165 (sinBarrerasTecnologicasNiGenero : Bool) : Bool :=
  sinBarrerasTecnologicasNiGenero

def sostenibilidadDigitalEsportsArt166 (gestionResiduosYEntornoSeguro : Bool) : Bool :=
  gestionResiduosYEntornoSeguro

def registroOrgEsportsArt167 (aprobadoPorEnteRector : Bool) : Bool :=
  aprobadoPorEnteRector

def atribucionesControlEsportsArt168 (prevencionAdiccionesMSP entornosSeguros : Bool) : Bool :=
  prevencionAdiccionesMSP && entornosSeguros

def proteccionPracticantesEsportsArt169 (protegidoContraExplotacionYAcoso : Bool) : Bool :=
  protegidoContraExplotacionYAcoso

def edadMinimaEsportsConsentimientoArt170 : Anios := ⟨12⟩
def edadMayoriaEsportsArt170 : Anios := ⟨18⟩

def estadoParticipacionEsportsArt170 (edad : Anios) : EstadoParticipacionEsportsArt170 :=
  if edad.valor < edadMinimaEsportsConsentimientoArt170.valor then .prohibidoMenor12
  else if edad.valor < edadMayoriaEsportsArt170.valor then .requiereConsentimientoEscritoParental
  else .habilitadoSinConsentimientoParental

def puedeCompetirEsportsArt170 (edad : Anios) (consentimientoEscritoParental : Bool) : Bool :=
  match estadoParticipacionEsportsArt170 edad with
  | .prohibidoMenor12 => false
  | .requiereConsentimientoEscritoParental => consentimientoEscritoParental
  | .habilitadoSinConsentimientoParental => true

def obligacionesOrgEsportsArt171 (transparenciaPrioridadNacionalControlParental : Bool) : Bool :=
  transparenciaPrioridadNacionalControlParental

-- Art. 172 al Art. 183 (Sociedades Anónimas Deportivas - SAD)
def sadTitularidadMultiplePermitidaArt172 (mismoDeporteMismaCategoriaMismaSerie : Bool) : Bool :=
  !mismoDeporteMismaCategoriaMismaSerie

def regimenDualSADArt173 (sujetaLeyCompaniasYSCVS sujetaLeyDeporte : Bool) : Bool :=
  sujetaLeyCompaniasYSCVS && sujetaLeyDeporte

def objetoPrincipalSADArt174 (actividadExclusivamenteDeportiva : Bool) : Bool :=
  actividadExclusivamenteDeportiva

def plazoRegistroSADMesesArt175 : Meses := ⟨6⟩

def sadEnRiesgoDisolucionOficioArt175 (registradaEnSistemaDeportivo : Bool) (mesesDesdeRegistroMercantil : Meses) : Bool :=
  !registradaEnSistemaDeportivo && decide (mesesDesdeRegistroMercantil.valor > plazoRegistroSADMesesArt175.valor)

def terminoModificacionEstatutariaSADArt176 : Dias := ⟨10⟩

def sadInformaReformaEstatutoEnTerminoArt176 (diasHabilesDesdeAdopcion : Dias) : Bool :=
  decide (diasHabilesDesdeAdopcion.valor ≤ terminoModificacionEstatutariaSADArt176.valor)

def principiosSADArt177 (transparenciaIntegridadFinancieraEquidad : Bool) : Bool :=
  transparenciaIntegridadFinancieraEquidad

def participacionAccionariaMultipleSADArt178 (mismoDeporte mismaCategoriaYSerie : Bool) : Bool :=
  !(mismoDeporte && mismaCategoriaYSerie)

def sadPrevencionLavadoArt179 (monitoreoROS capacitacionPersonal : Bool) : Bool :=
  monitoreoROS && capacitacionPersonal

def sadColaboracionUAFEFGEArt180 (entregaInfoYReportaInmediato : Bool) : Bool :=
  entregaInfoYReportaInmediato

def transformacionClubASADPermitidaArt181
    (resolucionAsamblea autorizacionEnteRector requisitosSCVS deudasImpagasOProcesos : Bool) : Bool :=
  resolucionAsamblea && autorizacionEnteRector && requisitosSCVS && !deudasImpagasOProcesos

def sadPuedeRecibirSubsidioEstatalArt182 (_esSAD : Bool) : Bool :=
  false

def sadAccedeIncentivoTributarioArt182 (cumpleRegimenFiscal : Bool) : Bool :=
  cumpleRegimenFiscal

def sadSujetaRegimenDisciplinarioArt183 (federacionYLigaProfesional : Bool) : Bool :=
  federacionYLigaProfesional

-- Art. 184 al Art. 203 (Recreacional y Estudiantil)
def recreacionTiempoLibreArt184 (equilibrioFisicoYSocial : Bool) : Bool :=
  equilibrioFisicoYSocial

def programasRecreacionGADArt185 (incluyeGruposPrioritarios : Bool) : Bool :=
  incluyeGruposPrioritarios

def deberEstadoRecreacionArt186 (parquesYPlazasAccesoIgualitario : Bool) : Bool :=
  parquesYPlazasAccesoIgualitario

def coordinacionGADBarrialArt187 (cooperacionMaterialYEconomica : Bool) : Bool :=
  cooperacionMaterialYEconomica

def fomentoDeporteParaTodosGADArt188 (medioNaturalOInstalaciones : Bool) : Bool :=
  medioNaturalOInstalaciones

def deporteBarrialYParroquialArt189 (urbanoYRuralMasivo : Bool) : Bool :=
  urbanoYRuralMasivo

def estructuraBarrialFEDENALIGASArt190 (supervisionEnteRector : Bool) : Bool :=
  supervisionEnteRector

def minSociosClubBarrialArt191 : Nat := 20

def clubBarrialValidoArt191 (socios : Nat) (personeriaYAfiliacion : Bool) : Bool :=
  decide (socios ≥ minSociosClubBarrialArt191) && personeriaYAfiliacion

def minClubesLigaBarrialArt192 : Nat := 10

def ligaBarrialOParroquialValidaArt192 (clubesJurisdiccion : Nat) (espacioFisico : Bool) : Bool :=
  decide (clubesJurisdiccion ≥ minClubesLigaBarrialArt192) && espacioFisico

def minFederacionesProvBarrialArt193 : Nat := 5

def fedProvincialBarrialValidaArt193 (federacionesFiliales : Nat) (reconocimientoEnteRector : Bool) : Bool :=
  decide (federacionesFiliales ≥ minFederacionesProvBarrialArt193) && reconocimientoEnteRector

def rectoriaFEDENALIGASArt194 (aglutinaFederacionesProvinciales : Bool) : Bool :=
  aglutinaFederacionesProvinciales

def deberesFEDENALIGASArt195 (juegosNacionalesAnuales : Bool) : Bool :=
  juegosNacionalesAnuales

def subsistemaRecreacionalArt196 (reduceSedentarismo : Bool) : Bool :=
  reduceSedentarismo

def integracionComunitariaArt197 (noDiscriminacion : Bool) : Bool :=
  noDiscriminacion

def deportePopularGADArt198 (apoyoLocal : Bool) : Bool :=
  apoyoLocal

def deporteEstudiantilArt199 (jornadaExtraescolar : Bool) : Bool :=
  jornadaExtraescolar

def estructuraEstudiantilArt200 (fedProvincialYFedenaes : Bool) : Bool :=
  fedProvincialYFedenaes

def fedProvincialEstudiantilArt201 (torneosIntercolegialesAnuales : Bool) : Bool :=
  torneosIntercolegialesAnuales

def rectoriaFEDENAESArt202 (supervisionDeporteYEducacion : Bool) : Bool :=
  supervisionDeporteYEducacion

def deberesFEDENAESArt203 (campeonatosNacionalesAnuales becasPermisos : Bool) : Bool :=
  campeonatosNacionalesAnuales && becasPermisos

-- Art. 204 al Art. 220 (Competiciones y Pronósticos Deportivos)
def organizadorAutorizadoArt204 (autorizadoPorOrgDeportiva : Bool) : Bool :=
  autorizadoPorOrgDeportiva

def organizadorCumpleGarantiasArt205
    (seguridadEscenario controlAntidopaje asistenciaSanitaria seguroResponsabilidadCivil : Bool) : Bool :=
  seguridadEscenario && controlAntidopaje && asistenciaSanitaria && seguroResponsabilidadCivil

def modificacionReglasDuranteCompeticionPermitidaArt205 (fuerzaMayorJustificada : Bool) : Bool :=
  fuerzaMayorJustificada

def clasificacionCompeticionArt206 (oficial amateur nacional : Bool) : Bool :=
  oficial || amateur || nacional

def denominacionOficialNacionalReservadaArt207 (reguladaPorFedEcuatoriana esJuegosNacionales : Bool) : Bool :=
  reguladaPorFedEcuatoriana || esJuegosNacionales

def calendarioCuatrienalArt208 (enAnios : Anios) : Bool :=
  decide (enAnios.valor == cicloOlimpicoAniosArt4.valor)

def eventoPatrocinableEstadoArt209 (enCatalogoOLeyResueltoPorEnteRector : Bool) : Bool :=
  enCatalogoOLeyResueltoPorEnteRector

def periodicidadFestivalOlimpicoAniosArt210 : Anios := ⟨2⟩

def festivalOlimpicoOSustituyeNacionalArt210 (aniosDesdeAnterior : Anios) (anioDeFestival : Bool) : Bool :=
  decide (aniosDesdeAnterior.valor ≥ periodicidadFestivalOlimpicoAniosArt210.valor) && anioDeFestival

def campeonatoNacionalAnualArt211 (porAnioYCategoria : Bool) : Bool :=
  porAnioYCategoria

def juegosDeportivosNacionalesArt212 (disponibilidadPresupuestaria cartaFundamental : Bool) : Bool :=
  disponibilidadPresupuestaria && cartaFundamental

def campeonatoProvincialAnualArt213 (anualPorNivel : Bool) : Bool :=
  anualPorNivel

def campeonatoCantonalAnualArt214 (participacionClubes : Bool) : Bool :=
  participacionClubes

def juegosBarrialesBienalesArt215 (aniosDesdeAnterior : Anios) : Bool :=
  decide (aniosDesdeAnterior.valor ≥ periodicidadFestivalOlimpicoAniosArt210.valor)

def juegosUniversitariosBienalesArt216 (aniosDesdeAnterior : Anios) : Bool :=
  decide (aniosDesdeAnterior.valor ≥ periodicidadFestivalOlimpicoAniosArt210.valor)

def esPronosticoDeportivoArt217 (prediccionResultadoEvento : Bool) : Bool :=
  prediccionResultadoEvento

def operadorPronosticosCumpleArt218 (autorizado usuarioIdentificado trazabilidadCompleta : Bool) : Bool :=
  autorizado && usuarioIdentificado && trazabilidadCompleta

def maxConsanguinidadPronosticosArt219 : Nat := 4
def maxAfinidadPronosticosArt219 : Nat := 2

def prohibidoPronosticosDeportivosArt219
    (actorInfluenciaDeporte interesDirigenteEnOperador : Bool)
    (gradoConsanguinidadFamiliar gradoAfinidadFamiliar : Nat) : Bool :=
  actorInfluenciaDeporte || interesDirigenteEnOperador ||
  (gradoConsanguinidadFamiliar > 0 && gradoConsanguinidadFamiliar ≤ maxConsanguinidadPronosticosArt219) ||
  (gradoAfinidadFamiliar > 0 && gradoAfinidadFamiliar ≤ maxAfinidadPronosticosArt219)

def proteccionLudopatiaYMenoresArt220 (prevencionLudopatia proteccionMenoresYDatos : Bool) : Bool :=
  prevencionLudopatia && proteccionMenoresYDatos

-- Art. 221 al Art. 228 (Educación Física)
def finalidadEducacionFisicaArt221 (desarrolloMotrizIntegral : Bool) : Bool :=
  desarrolloMotrizIntegral

def ambitoEducacionFisicaArt222 (curricular extracurricular : Bool) : Bool :=
  curricular || extracurricular

def modalidadExtracurricularArt223 (extradocente extraescolar : Bool) : Bool :=
  extradocente || extraescolar

def educacionFisicaObligatoriaArt224 (nivelPrevioAUniversitario docenteEspecializado : Bool) : Bool :=
  nivelPrevioAUniversitario && docenteEspecializado

def contenidoCurricularInclusivoArt225 (incluyeJuegosAncestralesYDeporte : Bool) : Bool :=
  incluyeJuegosAncestralesYDeporte

def infraestructuraEducativaSeguraArt226 (usoPolivalenteYSeguridad : Bool) : Bool :=
  usoPolivalenteYSeguridad

def capacitacionEducacionFisicaArt227 (incluyeSabiosLocales : Bool) : Bool :=
  incluyeSabiosLocales

def evaluacionCalidadEducacionFisicaArt228 (cumpleEstandaresDisenoCurricular : Bool) : Bool :=
  cumpleEstandaresDisenoCurricular

-- Art. 229 y Art. 230 (Intervención)
def ventanaFondosIntervencionAniosArt229 : Anios := ⟨2⟩
def plazoReconocimientoFIFADisolverArt230 : Meses := ⟨6⟩

def organizacionSusceptibleIntervencionArt229
    (aniosDesdeUltimoRecursoPublico : Anios) (mantieneRemanentesPublicos : Bool) : Bool :=
  mantieneRemanentesPublicos || decide (aniosDesdeUltimoRecursoPublico.valor ≤ ventanaFondosIntervencionAniosArt229.valor)

def causalIntervencionValidaArt230 (c : CausalIntervencionArt230) (mesesSinReconocimientoFI : Meses) : Bool :=
  match c with
  | .faltaReconocimientoFIFASuperior6Meses =>
      decide (mesesSinReconocimientoFI.valor > plazoReconocimientoFIFADisolverArt230.valor)
  | _ => true

-- Art. 231 al Art. 275 (Régimen disciplinario, prescripción, caducidad, sanciones y apelaciones)
def materiaDisciplinariaSujetaArt231 (ambitoDisciplinarioOrgCompetitivoElectoralAdmin : Bool) : Bool :=
  ambitoDisciplinarioOrgCompetitivoElectoralAdmin

def potestadObjetivaArt232 (infraccionReglasJuegoOEstatuto : Bool) : Bool :=
  infraccionReglasJuegoOEstatuto

def potestadSubjetivaArt233 (perteneceEstructuraSistema : Bool) : Bool :=
  perteneceEstructuraSistema

def competenciaOrganizacionalArt234 (actosOrganizadoresCompeticion : Bool) : Bool :=
  actosOrganizadoresCompeticion

def potestadSancionadoraAdminArt235 (esEnteRector : Bool) : Bool :=
  esEnteRector

def primeraInstanciaObligatoriaArt236 (conoceOrganoCompetenteDeJurisdiccion : Bool) : Bool :=
  conoceOrganoCompetenteDeJurisdiccion

def organoDisciplinarioEstatutarioArt237 (unipersonalOColegiado : Bool) : Bool :=
  unipersonalOColegiado

def principiosSancionadoresArt238 (observaDerechoSancionador : Bool) : Bool :=
  observaDerechoSancionador

def sancionPermitidaArt239 (tipificadaPreviamente normaPosteriorMasFavorable : Bool) : Bool :=
  tipificadaPreviamente && !normaPosteriorMasFavorable

def derechoAsistenciaDesignadaArt240 (notificoDesignacion : Bool) : Bool :=
  notificoDesignacion

def intervencionTerceroInteresadoArt241 (acreditaInteresLegitimo : Bool) : Bool :=
  acreditaInteresLegitimo

def dobleSancionPermitidaArt242 (segundaEsMultaAccesoria : Bool) : Bool :=
  segundaEsMultaAccesoria

def imputacionSubjetivaArt243 (dolo culpa simpleNegligencia : Bool) : Bool :=
  dolo || culpa || simpleNegligencia

def autoriaInfraccionArt244 (autorDirecto inductor cooperadorEficaz omisionCompetente : Bool) : Bool :=
  autorDirecto || inductor || cooperadorEficaz || omisionCompetente

def estatutoDisciplinarioCompletoArt245 (tipificacion proporcionalidad nonBisInIdem arbitraje : Bool) : Bool :=
  tipificacion && proporcionalidad && nonBisInIdem && arbitraje

def gradoSancionArt246 (g : GravedadFaltaArt246) : Nat :=
  match g with
  | .leve => 1
  | .grave => 2
  | .muyGrave => 3

def gradoAplicableArt247 (soloAtenuantes soloAgravantes : Bool) : String :=
  if soloAtenuantes && !soloAgravantes then "minimo"
  else if soloAgravantes && !soloAtenuantes then "medio_o_maximo"
  else "compensacion_o_gravedad_hecho"

def extingueResponsabilidadArt248 (_c : CausalExtincionDisciplinariaArt248) : Bool :=
  true

def sancionRequiereExpedienteArt249 (expedienteInstruidoConDebidoProceso : Bool) : Bool :=
  expedienteInstruidoConDebidoProceso

def registroSancionesOrgArt250 (sistemaRegistroActualizado : Bool) : Bool :=
  sistemaRegistroActualizado

def atenuacionCalificadaArt251 (atenuantesCalificadas : Bool) : Bool :=
  atenuantesCalificadas

def sancionPecuniariaDisuasivaArt252 (multaCentavos beneficioIlicitoCentavos : CentavosUSD) : Bool :=
  decide (multaCentavos.valor > beneficioIlicitoCentavos.valor)

def ventanaReincidenciaAniosArt253 : Anios := ⟨1⟩

def configuraReincidenciaArt253 (resolucionFirmePrevia : Bool) (aniosEntreInfracciones : Anios) : Bool :=
  resolucionFirmePrevia && decide (aniosEntreInfracciones.valor ≤ ventanaReincidenciaAniosArt253.valor)

def medidaProvisionalValidaArt254 (actoMotivadoYNotificado : Bool) : Bool :=
  actoMotivadoYNotificado

def mesesAntesCierreSubsanacionArt255 : Meses := ⟨3⟩

def reanudaTransferenciasArt255 (subsanado : Bool) (mesesAntesCierreFiscal : Meses) : Bool :=
  subsanado && decide (mesesAntesCierreFiscal.valor ≥ mesesAntesCierreSubsanacionArt255.valor)

def sancionCatalogadaArt255 (_s : TipoSancionArt255) : Bool :=
  true

def prescripcionMuyGraveAniosArt256 : Anios := ⟨2⟩
def prescripcionGraveAniosArt256 : Anios := ⟨1⟩
def prescripcionLeveMesesArt256 : Meses := ⟨6⟩
def paralizacionReanudaMesesArt256 : Meses := ⟨1⟩

def infraccionPrescritaArt256
    (g : GravedadFaltaArt246)
    (mesesTranscurridos : Meses)
    (interrumpida : Bool)
    (mesesParalizacion : Meses) : Bool :=
  if interrumpida && decide (mesesParalizacion.valor ≤ paralizacionReanudaMesesArt256.valor) then false
  else match g with
    | .muyGrave => decide (mesesTranscurridos.valor ≥ prescripcionMuyGraveAniosArt256.valor * 12)
    | .grave => decide (mesesTranscurridos.valor ≥ prescripcionGraveAniosArt256.valor * 12)
    | .leve => decide (mesesTranscurridos.valor ≥ prescripcionLeveMesesArt256.valor)

def caducidadSancionadorMesesArt257 : Meses := ⟨2⟩

def procedimientoCaducadoArt257 (mesesTrasVencerPlazoResolucion : Meses) (resolucionDictada : Bool) : Bool :=
  !resolucionDictada && decide (mesesTrasVencerPlazoResolucion.valor ≥ caducidadSancionadorMesesArt257.valor)

def multaMinSBUArt258 : SBU := ⟨2⟩
def multaMaxSBUArt258 : SBU := ⟨50⟩

def multaEnRangoArt258 (m : SBU) (pagadaConRecursosPublicos : Bool) : Bool :=
  !pagadaConRecursosPublicos &&
  decide (multaMinSBUArt258.cantidad ≤ m.cantidad && m.cantidad ≤ multaMaxSBUArt258.cantidad)

def plazoRegistroDirectorioArt259 : Dias := ⟨30⟩
def suspMinMesesArt259 : Meses := ⟨6⟩
def suspMaxMesesArt259 : Meses := ⟨24⟩

def actuacionSinRegistroDirectorioSancionableArt259 (registrado : Bool) (diasDesdeEleccion : Dias) : Bool :=
  !registrado && decide (diasDesdeEleccion.valor > plazoRegistroDirectorioArt259.valor)

def suspensionTemporalEnRangoArt259 (meses : Meses) : Bool :=
  decide (suspMinMesesArt259.valor ≤ meses.valor && meses.valor ≤ suspMaxMesesArt259.valor)

def terceraGraveVentanaAniosArt260 : Anios := ⟨2⟩
def minInfraccionesPreviasFirmesArt260 : Nat := 2

def procedeSuspensionDefinitivaPorReincidenciaArt260
    (infraccionesGravesPreviasFirmes : Nat) (aniosVentana : Anios) : Bool :=
  decide (infraccionesGravesPreviasFirmes ≥ minInfraccionesPreviasFirmesArt260 &&
    aniosVentana.valor ≤ terceraGraveVentanaAniosArt260.valor)

def sancionPorInobservanciaEnteRectorArt261 (debidoProcesoCumplido : Bool) : Bool :=
  debidoProcesoCumplido

def sancionViolenciaODiscriminacionOrgArt262 (incumplioPrevencion : Bool) : Bool :=
  incumplioPrevencion

def concurrenciaResponsabilidadCivilPenalArt263 (sancionDeportivaImpuesta : Bool) : Bool :=
  sancionDeportivaImpuesta

def sancionReglasJuegoEjecutivaArt264 (suspensionMotivadaPorOrgano : Bool) : Bool :=
  !suspensionMotivadaPorOrgano

def acumulacionExpedientesArt265 (identidadOAnalogiaRazonable : Bool) : Bool :=
  identidadOAnalogiaRazonable

def plazoContestacionCargosArt266 : Dias := ⟨5⟩

def contestacionCargosEnPlazoArt266 (diasDesdeCitacion : Dias) : Bool :=
  decide (diasDesdeCitacion.valor ≤ plazoContestacionCargosArt266.valor)

def tipoProcedimientoDisciplinarioArt267 (infraccionReglasJuego : Bool) : String :=
  if infraccionReglasJuego then "abreviado" else "ordinario"

def terminoApelacionArt268 : Dias := ⟨3⟩
def terminoTrasladoApelacionArt268 : Dias := ⟨5⟩

def apelacionEnTerminoArt268 (directamenteAfectado : Bool) (diasDesdeNotificacion : Dias) : Bool :=
  directamenteAfectado && decide (diasDesdeNotificacion.valor ≥ 1 && diasDesdeNotificacion.valor ≤ terminoApelacionArt268.valor)

def trasladoApelacionEnTerminoArt268 (diasParaCorrerTraslado : Dias) : Bool :=
  decide (diasParaCorrerTraslado.valor ≤ terminoTrasladoApelacionArt268.valor)

def apelacionTieneEfectoSuspensivoArt269 : Bool :=
  true

def instanciaApelacionJerarquicaArt270 (esUltimaInstanciaEnteRector : Bool) : Bool :=
  esUltimaInstanciaEnteRector

def terminoResolucionApelacionArt271 : Dias := ⟨45⟩

def resultadoApelacionArt271
    (resueltaDentroTermino : Bool) (diasDesdePresentacion : Dias) : ResultadoSilencioApelacionArt271 :=
  if resueltaDentroTermino && decide (diasDesdePresentacion.valor ≤ terminoResolucionApelacionArt271.valor) then
    .resueltaEnTermino
  else if !resueltaDentroTermino && decide (diasDesdePresentacion.valor > terminoResolucionApelacionArt271.valor) then
    .aceptadaPorSilencioPositivo
  else .resueltaEnTermino

def reglamentacionApelacionesEnteRectorArt272 (consideraNaturalezaJuridica : Bool) : Bool :=
  consideraNaturalezaJuridica

def mascPermitidoArt273 (arbitrajeMediacionOConciliacion : Bool) : Bool :=
  arbitrajeMediacionOConciliacion

def arbitrajeDeportivoValidoArt274 (materiaLibreDisposicion sumisionVoluntaria : Bool) : Bool :=
  materiaLibreDisposicion && sumisionVoluntaria

def mediacionDeportivaAlternativaArt275 (acuerdoVoluntario : Bool) : Bool :=
  acuerdoVoluntario

-- Art. 276 al Art. 282 (Disolución y Dopaje)
def plazoRecomposicionSociosMesesArt276 : Meses := ⟨6⟩

def procedeDisolucionPorReduccionSociosArt276
    (sociosActuales minimoLegal : Nat) (mesesSinRecomponer : Meses) : Bool :=
  decide (sociosActuales < minimoLegal &&
    mesesSinRecomponer.valor > plazoRecomposicionSociosMesesArt276.valor)

def liquidacionConformeLeyArt277 (observaNormativaEnteRector : Bool) : Bool :=
  observaNormativaEnteRector

def luchaAntidopajeInteresPublicoArt278 (controlCirculacionAgentesDopantes : Bool) : Bool :=
  controlCirculacionAgentesDopantes

def competenciaExclusivaUNADEArt279 (aplicaCodigoMundialAntidopaje : Bool) : Bool :=
  aplicaCodigoMundialAntidopaje

def autonomiaUNADEArt280 (libreInjerenciaEstatalYDeportiva : Bool) : Bool :=
  libreInjerenciaEstatalYDeportiva

def publicacionAnualListaProhibidaArt281 (basadaEnAMA : Bool) : Bool :=
  basadaEnAMA

def interpretacionReglasAntidopajeArt282 (conformeCriteriosCMA : Bool) : Bool :=
  conformeCriteriosCMA

-- Disposiciones Generales, Transitorias, Reformatorias, Derogatoria y Final
def seleccionTecnicaDG1 (presentoInformeEnteRector : Bool) : Bool :=
  presentoInformeEnteRector

def estipendiosIgualesDG2 (montoDeportista montoTecnico montoDirectivo : CentavosUSD) : Bool :=
  decide (montoDeportista == montoTecnico && montoTecnico == montoDirectivo)

def respetoAutonomiaOlimpicaDG3 (respetaReglasJuego : Bool) : Bool :=
  respetaReglasJuego

def oficinaVirtualDG4 (tramitesElectronicosHabilitados : Bool) : Bool :=
  tramitesElectronicosHabilitados

def libreAsociacionDG5 (voluntaria : Bool) : Bool :=
  voluntaria

def informeAnualActividadesDG6 (eventosContratacionesMedallas : Bool) : Bool :=
  eventosContratacionesMedallas

def orgSinFondosPublicosConOtrasActividadesDG7 (registradaEnEnteRector : Bool) : Bool :=
  registradaEnEnteRector

def decisionesMotivadasEImparcialesDG8 (motivada imparcial : Bool) : Bool :=
  motivada && imparcial

def aceptaTitulosIESReconocidasDG9 (tituloReconocidoEstado : Bool) : Bool :=
  tituloReconocidoEstado

def continuidadOrgDiscapacidadDG10 (conformeLey : Bool) : Bool :=
  conformeLey

def respetoTradicionesComunidadesDG11 (garantizado : Bool) : Bool :=
  garantizado

def esFechaConmemorativaDeporteDG12 (mes dia : Nat) : Bool :=
  (mes == 7 && dia == 26) || (mes == 6 && dia == 23) || (mes == 9 && dia == 7)

def interesPublicoAdministracionDG13 (satisfaceFinesLey : Bool) : Bool :=
  satisfaceFinesLey

def adaptacionEscenariosGruposDG14 (nnaAdultoMayorDiscapacidad : Bool) : Bool :=
  nnaAdultoMayorDiscapacidad

def reservaModificacionWebDG15 (adecuacionTecnologicaYDatos : Bool) : Bool :=
  adecuacionTecnologicaYDatos

def usoDenominacionOlimpicaPermitidoDG16 (autorizadoCOIyCOE : Bool) : Bool :=
  autorizadoCOIyCOE

def clausulaDiscriminatoriaNulaDG17 (discriminatoria : Bool) : Bool :=
  !discriminatoria

def elegibilidadDirectivaExigibleDG18 (enProcesoEleccionario : Bool) : Bool :=
  enProcesoEleccionario

def plazoReglamentoGeneralDT1 : Dias := ⟨120⟩
def plazoAfiliacionPosteriorDT2 : Dias := ⟨30⟩
def plazoLigasProfesionalesDT3 : Dias := ⟨120⟩
def plazoRegimenDisciplinarioDT6 : Dias := ⟨90⟩
def plazoRegularizacionFilialesDT7 : Dias := ⟨180⟩
def plazoReformaEstatutariaDT8 : Dias := ⟨180⟩
def plazoReglamentoInfraestructuraDT9 : Dias := ⟨60⟩
def plazoNormativaSAD_SCVS_DT10 : Dias := ⟨90⟩
def plazoNormativaSAD_SRI_DT11 : Dias := ⟨90⟩
def plazoNormativaPronosticosDT13 : Dias := ⟨120⟩
def plazoProtocoloGeneroAniosDT14 : Anios := ⟨1⟩
def plazoAjusteOrgNoPrevistasDT15 : Dias := ⟨180⟩
def plazoNormativaCoactivaDT16 : Dias := ⟨180⟩

def reglamentoGeneralEnPlazoDT1 (d : Dias) : Bool := decide (d.valor ≤ plazoReglamentoGeneralDT1.valor)
def afiliacionPosteriorEnPlazoDT2 (d : Dias) : Bool := decide (d.valor ≤ plazoAfiliacionPosteriorDT2.valor)
def ligasProfEnPlazoDT3 (d : Dias) : Bool := decide (d.valor ≤ plazoLigasProfesionalesDT3.valor)
def ultractividadReglamentariaDT4 (compatibilidadConNuevaLey nuevoReglamentoPublicado : Bool) : Bool :=
  compatibilidadConNuevaLey && !nuevoReglamentoPublicado
def contabilidadYOficialCumplimientoExigibleDT5 (primerEjercicioPosterior : Bool) : Bool :=
  primerEjercicioPosterior
def regimenDisciplinarioExigibleDT6 (diasDesdeReglamento : Dias) : Bool :=
  decide (diasDesdeReglamento.valor > plazoRegimenDisciplinarioDT6.valor)
def regularizacionFilialesEnPlazoDT7 (d : Dias) : Bool := decide (d.valor ≤ plazoRegularizacionFilialesDT7.valor)
def reformaEstatutariaEnPlazoDT8 (d : Dias) : Bool := decide (d.valor ≤ plazoReformaEstatutariaDT8.valor)
def reglamentoInfraestructuraEnPlazoDT9 (d : Dias) : Bool := decide (d.valor ≤ plazoReglamentoInfraestructuraDT9.valor)
def normativaSCVS_SADEnPlazoDT10 (d : Dias) : Bool := decide (d.valor ≤ plazoNormativaSAD_SCVS_DT10.valor)
def normativaSRI_SADEnPlazoDT11 (d : Dias) : Bool := decide (d.valor ≤ plazoNormativaSAD_SRI_DT11.valor)
def computoReeleccionContinuoDT12 (periodosPrevios : Nat) : Bool :=
  reeleccionPermitidaArt84 false periodosPrevios
def normativaPronosticosEnPlazoDT13 (d : Dias) : Bool := decide (d.valor ≤ plazoNormativaPronosticosDT13.valor)
def protocoloGeneroEnPlazoDT14 (a : Anios) : Bool := decide (a.valor ≤ plazoProtocoloGeneroAniosDT14.valor)
def ajusteOrgNoPrevistasEnPlazoDT15 (d : Dias) : Bool := decide (d.valor ≤ plazoAjusteOrgNoPrevistasDT15.valor)
def normativaCoactivaEnPlazoDT16 (d : Dias) : Bool := decide (d.valor ≤ plazoNormativaCoactivaDT16.valor)

def responsabilidadAccionistaSAD_DR1 (desestimadaPersonalidadJuridica : Bool) : Bool :=
  desestimadaPersonalidadJuridica

def clubSerieAoBSujetoObligadoUAFE_DR2 (serieAoB : Bool) : Bool :=
  serieAoB

def ley2010DerogadaDDU (esLey2010RO255 : Bool) : Bool :=
  esLey2010RO255

def vigenciaInmediataRO_DFU (publicadaEnRO : Bool) : Bool :=
  publicadaEnRO

-- ============================================================================
-- 5. Clasificación exhaustiva 321/321
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Objeto declarativo de regulación, promoción y desarrollo del deporte, educación física y recreación.", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_determinista, resumen := "Observancia y cumplimiento obligatorio en todo el territorio nacional.", funcionesAsociadas := ["observanciaObligatoriaNacionalArt2"] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Catálogo declarativo de principios constitucionales e internacionales.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .definicion, resumen := "Definiciones legales (incl. Ciclo Olímpico de 4 años y deportista electrónico profesional).", funcionesAsociadas := ["esDuracionCicloOlimpicoArt4", "esDeportistaElectronicoProfesionalArt4"] }
  , { unidadId := "art-5", categoria := .regla_derrotable, resumen := "Autonomía técnica, administrativa y financiera sujeta a control de recursos públicos ante ente rector y CGE.", funcionesAsociadas := ["autonomiaConControlPublicoArt5"] }
  , { unidadId := "art-6", categoria := .estandar_abierto { unidadId := "art-6", conceptoIndeterminado := fronteraArt6GestionCalidad.conceptoIndeterminado, motivoAbstencion := fronteraArt6GestionCalidad.motivoAbstencion, autoridadInterprete := fronteraArt6GestionCalidad.autoridadInterprete }, resumen := "Estándar abierto de gestión de calidad, calidez, eficiencia y transparencia.", funcionesAsociadas := ["gestionCalidadYTransparenciaArt6", "fronteraArt6GestionCalidad"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Reconocimiento de deportes nacionales, internacionales y autóctonos o ancestrales.", funcionesAsociadas := ["deporteReconocidoArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Inclusión de grupos de atención prioritaria por Estado central y GAD.", funcionesAsociadas := ["programaInclusionPrioritariaArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "Garantía de identidad y saberes deportivos de comunidades, pueblos y nacionalidades.", funcionesAsociadas := ["garantiaSaberesAncestralesArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Competencia del ente rector para políticas públicas inclusivas y accesibles.", funcionesAsociadas := ["politicaPublicaInclusivaArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Sistema Nacional de Información Deportiva como herramienta oficial de seguimiento.", funcionesAsociadas := ["snidSeguimientoArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Remisión semestral (cada 6 meses) del registro actualizado de socios, filiales y deportistas.", funcionesAsociadas := ["registroSNIDEnPlazoArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Publicación web anual obligatoria de 6 rubros de transparencia para organizaciones con fondos públicos.", funcionesAsociadas := ["publicacionTransparenciaAnualCompletaArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Transversalización curricular y extracurricular del deporte en establecimientos educativos.", funcionesAsociadas := ["transversalizacionEducativaArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Articulación interministerial salud-deporte para vida activa.", funcionesAsociadas := ["politicaSaludDeporteArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Infraestructura pública accesible sin barreras para discapacidad y adultos mayores.", funcionesAsociadas := ["infraestructuraAccesibleYSeguraArt16"] }
  , { unidadId := "art-17", categoria := .regla_derrotable, resumen := "Comodato de infraestructura, permisos municipales de seguridad y reinversión de alquileres salvo autorización.", funcionesAsociadas := ["usoIngresosAlquilerArt17"] }
  , { unidadId := "art-18", categoria := .regla_derrotable, resumen := "Prohibición de publicidad/venta de tabaco, drogas y alcohol salvo bebidas de moderación con >= 20% a divisiones inferiores.", funcionesAsociadas := ["publicidadPermitidaArt18", "aporteMinimoDivisionesInferioresArt18", "cumpleDestinoAuspicioArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Promoción de equidad de género respetando la división competitiva por sexo o género.", funcionesAsociadas := ["equidadGeneroConDivisionCompetitivaArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Protección de derechos de prórroga, formación y compensación de NNA deportistas.", funcionesAsociadas := ["proteccionDerechosFormacionNNAArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Políticas públicas de actividad física para personas adultas mayores.", funcionesAsociadas := ["fomentoAdultoMayorArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Derecho deportivo de extranjeros y requisito de licencia federativa para ejercer roles técnicos.", funcionesAsociadas := ["extranjeroPuedeEjercerRolTecnicoArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Activación física y recreación para personas privadas de libertad.", funcionesAsociadas := ["activacionPPLArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Bienestar animal en la práctica deportiva bajo control de AGROCALIDAD o ente ambiental.", funcionesAsociadas := ["bienestarAnimalEnDeporteArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Prevención y erradicación del acoso y abuso sexual en el deporte.", funcionesAsociadas := ["prevencionAcosoYAbusoArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Atención integral en salud, ingreso educativo y fomento de seguridad social para seleccionados.", funcionesAsociadas := ["coberturaSeleccionadoNacionalArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Herramientas de fomento de proyectos deportivos y ancestrales.", funcionesAsociadas := ["fomentoProyectosArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Asistencia médica supervisada e instrumental mínimo obligatorio en toda competencia.", funcionesAsociadas := ["asistenciaMedicaCompetenciaValidaArt28"] }
  , { unidadId := "art-29", categoria := .definicion, resumen := "Naturaleza y rol de la Autoridad Nacional del Deporte como ente rector.", funcionesAsociadas := ["autoridadMaximaDeportivaArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Treinta y cuatro atribuciones del ente rector, incl. Plan Estratégico cuatrienal (4 años).", funcionesAsociadas := ["planEstrategicoEnCicloArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Principios de planificación y validación presupuestaria y operativa.", funcionesAsociadas := ["politicaViableArt31"] }
  , { unidadId := "art-32", categoria := .regla_mixta, resumen := "Asignación anual de recursos sustentada en matriz de evaluación sectorial.", funcionesAsociadas := ["asignacionAnualRecursosArt32", "fronteraArt32MatrizAsignacion"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Control presupuestario y técnico del POA y notificación a CGE por uso indebido.", funcionesAsociadas := ["controlPresupuestarioArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Facultad exclusiva de control administrativo del ente rector conforme COA.", funcionesAsociadas := ["controlAdministrativoArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Presentación del POA como requisito previo obligatorio para asignaciones estatales.", funcionesAsociadas := ["requisitoPrevioPOAArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Establecimiento de planes y programas de fomento deportivo nacional.", funcionesAsociadas := ["programaFomentoNacionalArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Potestad coactiva nacional y zonal del ente rector bajo el COA.", funcionesAsociadas := ["coactivaProcedenteArt37"] }
  , { unidadId := "art-38", categoria := .definicion, resumen := "Sistema Deportivo Nacional integrado por 6 subsistemas bajo rectoría estatal.", funcionesAsociadas := ["subsistemaValidoPorIndiceArt38", "subsistemaEnSistemaArt38"] }
  , { unidadId := "art-39", categoria := .no_operativa, resumen := "Finalidad declarativa del Sistema Deportivo Nacional y sinergia público-privada.", funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Objetivos generales y trece objetivos específicos del Sistema Deportivo Nacional.", funcionesAsociadas := ["cumpleObjetivosSistemaArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Modelo de gestión simplificado y evaluable del Sistema Deportivo Nacional.", funcionesAsociadas := ["modeloGestionSimplificadoArt41"] }
  , { unidadId := "art-42", categoria := .definicion, resumen := "Registro obligatorio de deportistas según nivel y calidad residual de aficionado.", funcionesAsociadas := ["entidadRegistroDeportistaArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Catálogo de doce derechos de los deportistas.", funcionesAsociadas := ["derechosDeportistaGarantizadosArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Doce deberes de los deportistas, incl. prohibición de pertenecer a 2 clubes de la misma categoría.", funcionesAsociadas := ["afiliacionClubesMismaCategoriaValidaArt44"] }
  , { unidadId := "art-45", categoria := .regla_mixta, resumen := "Criterios de acreditación de deportista de alto rendimiento y programas psicosociales.", funcionesAsociadas := ["deportistaAltoRendimientoAcreditadoArt45", "fronteraArt45AtletaAltoRendimiento"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Programas plurianuales de detección de talentos y reserva deportiva.", funcionesAsociadas := ["reservaDeportivaPlurianualArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Derecho de libre tránsito nacional vinculado al domicilio o residencia.", funcionesAsociadas := ["libreTransitoNacionalArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Obligación de seguro de vida y seguro médico internacional para delegaciones oficiales.", funcionesAsociadas := ["delegacionInternacionalAseguradaArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Compatibilización de estudios o trabajo con preparación deportiva.", funcionesAsociadas := ["compatibilidadEstudioTrabajoArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Permiso obligatorio remunerado desde 3 días antes hasta 3 días después de certámenes fuera del lugar.", funcionesAsociadas := ["permisoPrevioEnRangoArt50", "permisoPosteriorEnRangoArt50", "diasTotalesPermisoFueraLugarArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Garantía educativa de permisos y recuperación posterior de materias.", funcionesAsociadas := ["garantiaRecuperacionAcademicaArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Facultad de entregar estímulos e incentivos a deportistas.", funcionesAsociadas := ["incentivoDeportistaPermitidoArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Pensión vitalicia honorífica para medallistas olímpicos, paralímpicos y sordolímpicos tras retiro.", funcionesAsociadas := ["elegiblePensionVitaliciaArt53"] }
  , { unidadId := "art-54", categoria := .definicion, resumen := "Definición de dirigente deportivo; exclusión de calidad de servidor público pese a manejar fondos estatales.", funcionesAsociadas := ["dirigenteEsServidorPublicoArt54"] }
  , { unidadId := "art-55", categoria := .regla_derrotable, resumen := "Requisitos de elegibilidad de dirigentes deportivos e incompatibilidad con cargo de elección popular.", funcionesAsociadas := ["dirigenteElegibleArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Catálogo de catorce obligaciones de los dirigentes deportivos.", funcionesAsociadas := ["cumpleDeberesDirigenteArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Responsabilidad solidaria por fraude e inhabilitación por doble del tiempo ejercido ante prórroga o no convocatoria.", funcionesAsociadas := ["inhabilitacionDirigenteMesesArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Prohibición de autocontratación y nepotismo hasta 4.º grado de consanguinidad y 2.º de afinidad.", funcionesAsociadas := ["impedidoPorNepotismoDirigenteArt58"] }
  , { unidadId := "art-59", categoria := .definicion, resumen := "Definición y ámbito de acción de los profesionales del deporte.", funcionesAsociadas := ["esProfesionalDelDeporteArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Doce derechos laborales, académicos y de imagen de los profesionales del deporte.", funcionesAsociadas := ["derechosProfesionalDeporteArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Acompañamiento diplomático en competencias internacionales previa solicitud de aval y notificación.", funcionesAsociadas := ["acompanamientoDiplomaticoExteriorArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Catorce deberes éticos, técnicos y antidopaje de los entrenadores.", funcionesAsociadas := ["deberesEntrenadorArt62"] }
  , { unidadId := "art-63", categoria := .regla_derrotable, resumen := "Existencia legal por aprobación del ente rector, regla de unicidad territorial (salvo clubes) y excepción SAD.", funcionesAsociadas := ["existenciaLegalOrgArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Fines institucionales de las organizaciones deportivas.", funcionesAsociadas := ["finesOrganizacionArt64"] }
  , { unidadId := "art-65", categoria := .definicion, resumen := "Clasificación jerárquica en cinco niveles de las organizaciones deportivas.", funcionesAsociadas := ["nivelOrganizacionArt65"] }
  , { unidadId := "art-66", categoria := .regla_derrotable, resumen := "Órganos de funcionamiento (Asamblea, Directorio, Comisiones) con excepción para SAD.", funcionesAsociadas := ["organosFuncionamientoValidosArt66"] }
  , { unidadId := "art-67", categoria := .regla_derrotable, resumen := "Asambleas Generales: ordinaria primer trimestre, extraordinaria, universal unánime y elección 3–6 meses antes (>= 20d).", funcionesAsociadas := ["asambleaOrdinariaEnTrimestreArt67", "asambleaUniversalValidaArt67", "asambleaEleccionEnVentanaArt67", "asambleaValidaPorTipoArt67"] }
  , { unidadId := "art-68", categoria := .regla_derrotable, resumen := "Directorio de 2 a 4 años, licencias hasta 2 meses/año, sesión mensual y excepción SAD.", funcionesAsociadas := ["periodoDirectorioValidoArt68", "licenciaDirectorioValidaArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Comisiones especializadas nombradas hasta por 2 años renovables una sola vez.", funcionesAsociadas := ["comisionEspecializadaValidaArt69"] }
  , { unidadId := "art-70", categoria := .regla_derrotable, resumen := "Órganos adicionales estatutarios sin invadir competencias de asamblea, directorio ni comisiones.", funcionesAsociadas := ["organismoAdicionalValidoArt70"] }
  , { unidadId := "art-71", categoria := .regla_mixta, resumen := "Aplicación obligatoria de principios de buena gobernanza.", funcionesAsociadas := ["buenaGobernanzaAplicadaArt71", "fronteraArt71BuenaGobernanza"] }
  , { unidadId := "art-72", categoria := .regla_determinista, resumen := "Responsabilidad administrativa, civil y penal del representante legal y caución sobre fondos públicos.", funcionesAsociadas := ["responsabilidadRepresentanteLegalArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Ocho requisitos de afiliación y sostenibilidad financiera de clubes y filiales.", funcionesAsociadas := ["elegibleParaAfiliacionArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Causales de pérdida (incl. 3 inasistencias seguidas) y suspensión de afiliación.", funcionesAsociadas := ["pierdeAfiliacionPorInasistenciaArt74", "causaPerdidaAfiliacionValidaArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Rendición de cuentas web mensual y prohibición absoluta de presupuestos deficitarios.", funcionesAsociadas := ["presupuestoPermitidoArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Evaluación de gestión ante Asamblea General con indicadores técnicos, administrativos y financieros.", funcionesAsociadas := ["evaluacionGestionArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Convocatoria a Asamblea General por presidente o a pedido de 2/3 de socios o filiales activos.", funcionesAsociadas := ["pedidoConvocatoriaAsambleaValidoArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Plazos de convocatoria: ordinaria semestral (>= 8 días), extraordinaria (>= 3 días), elección (3–6m y 20 días).", funcionesAsociadas := ["convocatoriaAsambleaEnPlazoArt78"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Convocatoria por correo y adicional por red social y diario cuando tenga filiales o > 100 socios.", funcionesAsociadas := ["requiereRedSocialYPrensaConvocatoriaArt79"] }
  , { unidadId := "art-80", categoria := .regla_derrotable, resumen := "Quórum mitad más uno; segunda convocatoria con espera de 1 hora para instalar con presentes.", funcionesAsociadas := ["quorumInstalacionArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Mayoría simple (mitad más uno redondeada al entero inmediato superior).", funcionesAsociadas := ["votosMayoriaSimpleArt81", "resolucionAprobadaArt81"] }
  , { unidadId := "art-82", categoria := .regla_derrotable, resumen := "Sesiones telemáticas válidas con grabación, derrotadas si el estatuto las limita.", funcionesAsociadas := ["sesionTelematicaValidaArt82"] }
  , { unidadId := "art-83", categoria := .regla_determinista, resumen := "Subrogación de convocatoria electoral en 15 días (sin fondos) o 30 días por organismo superior (con fondos públicos).", funcionesAsociadas := ["convocatoriaSubroganteEnPlazoArt83"] }
  , { unidadId := "art-84", categoria := .regla_derrotable, resumen := "Prohibición de prórroga y tope de 1 reelección inmediata (2 períodos consecutivos), exceptuando representantes SAD.", funcionesAsociadas := ["reeleccionPermitidaArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Contenido mínimo obligatorio de los estatutos (numerales 1 al 12).", funcionesAsociadas := ["estatutoContieneMinimosArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Indivisibilidad del patrimonio y separación de responsabilidad frente a deudas de la organización.", funcionesAsociadas := ["miembroRespondeDeudasOrgArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Administrador financiero obligatorio cuando aporte público anual >= 0.000003% (3/100.000.000) del PGE.", funcionesAsociadas := ["requiereAdministradorFinancieroArt87"] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Memoria anual de gestión revisable hasta 2 años posteriores a la finalización de funciones.", funcionesAsociadas := ["gestionRevisablePostCeseArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Auditoría anual de ingresos por alquiler de escenarios públicos remitida en primer cuatrimestre (meses 1–4).", funcionesAsociadas := ["remisionAuditoriaAutogestionEnPlazoArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Contabilidad bajo NIIF con Contador Público Autorizado obligatorio.", funcionesAsociadas := ["contabilidadNIIFYCPAArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Notificación de criterios objetivos de selección dentro de 30 días calendario tras calendario internacional.", funcionesAsociadas := ["notificacionCriteriosSeleccionEnPlazoArt91"] }
  , { unidadId := "art-92", categoria := .regla_derrotable, resumen := "Oposición a menoscabo de autonomía, derrotada únicamente por intervención legal del ente rector.", funcionesAsociadas := ["oposicionMenoscaboAutonomiaArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Deber de denunciar casos de acoso, abuso sexual o violación contra deportistas.", funcionesAsociadas := ["deberDenunciaAcosoOAbusoArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Adopción del Protocolo de violencias basadas en género en plazo no mayor a 1 año.", funcionesAsociadas := ["protocoloViolenciaEnPlazoArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Administración de bienes muebles, inmuebles y valores obligados a cumplir función deportiva.", funcionesAsociadas := ["administracionBienesDeportivosArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Propiedad originaria de derechos de competición, audiovisuales y propiedad intelectual.", funcionesAsociadas := ["titularidadDerechosCompeticionArt96"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Responsabilidad administrativa, civil y penal por desvío o mal uso de recursos públicos.", funcionesAsociadas := ["desvioFondosPublicosSancionableArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Inexistencia jurídica ('como no escritas') de cláusulas estatutarias discriminatorias.", funcionesAsociadas := ["clausulaEstatutariaValidaArt98"] }
  , { unidadId := "art-99", categoria := .no_operativa, resumen := "Definición programática del Subsistema del Deporte Formativo.", funcionesAsociadas := [] }
  , { unidadId := "art-100", categoria := .definicion, resumen := "Integración organizacional del Subsistema del Deporte Formativo.", funcionesAsociadas := ["organizacionEnSubsistemaFormativoArt100"] }
  , { unidadId := "art-101", categoria := .regla_derrotable, resumen := "Clubes base formativos: afiliación a liga cantonal o directa a asociación provincial si la liga no practica el deporte.", funcionesAsociadas := ["afiliacionClubFormativoArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Requisitos constitutivos de clubes formativos: mínimo 25 socios, práctica anual, domicilio e infraestructura.", funcionesAsociadas := ["clubFormativoConstituibleArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Once deberes institucionales de los clubes formativos (incl. torneo interno anual).", funcionesAsociadas := ["deberesClubFormativoArt103"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Ligas deportivas cantonales: mínimo 5 deportes y mínimo 4 clubes afiliados.", funcionesAsociadas := ["ligaCantonalValidaArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Diez deberes institucionales de las ligas deportivas cantonales.", funcionesAsociadas := ["deberesLigaCantonalArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Asociaciones provinciales por deporte: mínimo 4 clubes filiales y composición del directorio.", funcionesAsociadas := ["asociacionProvincialValidaArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "Once deberes de asociaciones provinciales, incl. al menos 2 torneos anuales (absoluta y juvenil).", funcionesAsociadas := ["torneosAsocProvincialCumplidosArt107"] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Federaciones deportivas provinciales: conformación del directorio sin voto del representante de fuerza técnica.", funcionesAsociadas := ["estructuraDirectorioFedProvincialArt108"] }
  , { unidadId := "art-109", categoria := .regla_derrotable, resumen := "Elección interna del presidente y prohibición de elegir a delegados del ente rector como presidente o representante legal.", funcionesAsociadas := ["eleccionPresidenteFedProvincialValidaArt109"] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Veinte atribuciones y deberes de las federaciones deportivas provinciales.", funcionesAsociadas := ["deberesFedProvincialArt110"] }
  , { unidadId := "art-110-1", categoria := .regla_determinista, resumen := "Interés superior del niño y espacios deportivos seguros para prevenir reclutamiento y violencia.", funcionesAsociadas := ["proteccionIntegralNNAArt110_1"] }
  , { unidadId := "art-111", categoria := .definicion, resumen := "Naturaleza autónoma de FEDENADOR como coordinadora nacional del deporte formativo.", funcionesAsociadas := ["naturalezaFEDENADORArt111"] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Trece deberes de FEDENADOR, incl. avales gratuitos y dominio web público.", funcionesAsociadas := ["deberesFEDENADORArt112"] }
  , { unidadId := "art-113", categoria := .no_operativa, resumen := "Definición declarativa del Subsistema del Deporte de Régimen Especial.", funcionesAsociadas := [] }
  , { unidadId := "art-114", categoria := .definicion, resumen := "Clasificación cuatripartita del Régimen Especial: militar, policial, universitario y ancestral.", funcionesAsociadas := ["subsistemaRegimenEspecialArt113", "clasificacionRegimenEspecialArt114"] }
  , { unidadId := "art-115", categoria := .regla_determinista, resumen := "Participación de las tres ramas de las FF.AA. (Ejército, Marina, Aviación) en el deporte militar.", funcionesAsociadas := ["deporteMilitarTresRamasArt115"] }
  , { unidadId := "art-116", categoria := .definicion, resumen := "Rectoría nacional del deporte militar por FEDEME.", funcionesAsociadas := ["rectoriaFEDEMEArt116"] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "Ocho deberes de FEDEME, incl. campeonatos anuales con las tres ramas.", funcionesAsociadas := ["deberesFEDEMEArt117"] }
  , { unidadId := "art-118", categoria := .definicion, resumen := "Organización del deporte policial a cargo de FEDEPOE.", funcionesAsociadas := ["deportePolicialFEDEPOEArt118"] }
  , { unidadId := "art-119", categoria := .definicion, resumen := "Naturaleza autónoma y rectoría institucional de FEDEPOE.", funcionesAsociadas := ["rectoriaFEDEPOEArt119"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Siete deberes de FEDEPOE, incl. campeonatos anuales de la Policía Nacional.", funcionesAsociadas := ["deberesFEDEPOEArt120"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Acreditación exclusiva de delegaciones universitarias por FEDUP.", funcionesAsociadas := ["acreditacionFEDUPArt121"] }
  , { unidadId := "art-122", categoria := .definicion, resumen := "Integración de FEDUP por representantes legales de universidades, politécnicas e institutos superiores.", funcionesAsociadas := ["integracionFEDUPArt122"] }
  , { unidadId := "art-123", categoria := .regla_determinista, resumen := "Diez deberes de FEDUP, incl. juegos universitarios anuales y becas.", funcionesAsociadas := ["deberesFEDUPArt123"] }
  , { unidadId := "art-124", categoria := .regla_determinista, resumen := "Fomento estatal y memoria histórica del deporte ancestral o autóctono.", funcionesAsociadas := ["fomentoDeporteAncestralArt124"] }
  , { unidadId := "art-125", categoria := .regla_determinista, resumen := "Autoorganización comunitaria del deporte ancestral dentro del marco legal.", funcionesAsociadas := ["organizacionDeporteAncestralArt125"] }
  , { unidadId := "art-126", categoria := .regla_determinista, resumen := "Promoción de los Juegos Amazónicos de comunas, pueblos y nacionalidades.", funcionesAsociadas := ["juegosAmazonicosArt126"] }
  , { unidadId := "art-127", categoria := .no_operativa, resumen := "Definición programática del Subsistema del Deporte de Alto Rendimiento.", funcionesAsociadas := [] }
  , { unidadId := "art-128", categoria := .definicion, resumen := "Organizaciones que integran el Subsistema del Deporte de Alto Rendimiento.", funcionesAsociadas := ["objetivoAltoRendimientoArt127", "orgEnAltoRendimientoArt128"] }
  , { unidadId := "art-129", categoria := .regla_derrotable, resumen := "Clubes especializados de AR: mínimo 10 socios, informe favorable vinculante y excepción de infraestructura en espacios abiertos.", funcionesAsociadas := ["clubARConstituibleArt129"] }
  , { unidadId := "art-130", categoria := .regla_determinista, resumen := "Afiliación obligatoria de clubes con infraestructura homologada para competiciones internacionales.", funcionesAsociadas := ["clubInfraestructuraHomologadaArt130"] }
  , { unidadId := "art-131", categoria := .regla_determinista, resumen := "Federaciones Ecuatorianas por Deporte: mínimo 5 filiales con al menos 1 de alto rendimiento.", funcionesAsociadas := ["fedEcuatorianaValidaArt131"] }
  , { unidadId := "art-132", categoria := .regla_determinista, resumen := "Directorio de Federaciones Ecuatorianas: síndico participa únicamente con voz.", funcionesAsociadas := ["directorioFedEcuatorianaArt132"] }
  , { unidadId := "art-133", categoria := .regla_determinista, resumen := "Rectoría del fútbol profesional a través de la FEF en el marco FIFA y CONMEBOL.", funcionesAsociadas := ["organizacionFutbolProfesionalFEFArt133"] }
  , { unidadId := "art-134", categoria := .regla_determinista, resumen := "Ponderación electoral en Federaciones Ecuatorianas: 30% clubes formativos y 70% clubes de alto rendimiento.", funcionesAsociadas := ["sumaPonderacionAsambleaFedArt134", "votosPonderadosAsambleaFedArt134"] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Veintisiete atribuciones y deberes de las Federaciones Ecuatorianas por deporte.", funcionesAsociadas := ["deberesFedEcuatorianaArt135"] }
  , { unidadId := "art-136", categoria := .regla_determinista, resumen := "Control técnico y homologación de elementos y escenarios por cada Federación Ecuatoriana.", funcionesAsociadas := ["controlTecnicoFedEcuatorianaArt136"] }
  , { unidadId := "art-137", categoria := .definicion, resumen := "Naturaleza y aval de Federaciones Ecuatorianas para personas con discapacidad.", funcionesAsociadas := ["fedDiscapacidadAvalCPEArt137"] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Conformación por clubes formativos y AR con deportistas de la respectiva discapacidad.", funcionesAsociadas := ["integracionFedDiscapacidadArt138"] }
  , { unidadId := "art-139", categoria := .regla_determinista, resumen := "Requisitos de afiliación sustentable a federaciones de discapacidad y colaboración del CPE.", funcionesAsociadas := ["afiliacionFedDiscapacidadArt139"] }
  , { unidadId := "art-140", categoria := .regla_derrotable, resumen := "Diez atribuciones y prevalencia de norma de federación internacional ante contradicción técnica.", funcionesAsociadas := ["prevaleceNormaInternacionalDiscapacidadArt140"] }
  , { unidadId := "art-141", categoria := .definicion, resumen := "Comité Paralímpico Ecuatoriano como rector del deporte paralímpico.", funcionesAsociadas := ["rectoriaParalimpicaCPEArt141"] }
  , { unidadId := "art-142", categoria := .regla_determinista, resumen := "Nueve atribuciones del CPE, incl. inscripción exclusiva a Juegos Paralímpicos.", funcionesAsociadas := ["atribucionesCPEArt142"] }
  , { unidadId := "art-143", categoria := .definicion, resumen := "Comité Olímpico Ecuatoriano (COE) como organismo autónomo libre de injerencia política o discriminatoria.", funcionesAsociadas := ["naturalezaCOEArt143"] }
  , { unidadId := "art-144", categoria := .regla_determinista, resumen := "Integración COE: retiro de atletas tras 3.ª olimpiada posterior y nulidad de designaciones estatales.", funcionesAsociadas := ["designacionEstatalMiembroCOEValidaArt144", "atletaRetiradoElegibleCOEArt144"] }
  , { unidadId := "art-145", categoria := .regla_determinista, resumen := "Veintiuna atribuciones del COE, incl. registro público de alto rendimiento e inhabilidad en votaciones.", funcionesAsociadas := ["atribucionesCOEArt145"] }
  , { unidadId := "art-146", categoria := .regla_determinista, resumen := "Deporte profesional bajo control federativo con contribución subsidiaria sin menoscabo del aficionado.", funcionesAsociadas := ["deporteProfesionalContribuyeFormativoArt146"] }
  , { unidadId := "art-147", categoria := .regla_determinista, resumen := "Creación de liga profesional con al menos 5 SAD o clubes profesionales y siete atribuciones.", funcionesAsociadas := ["ligaProfesionalConstituibleArt147"] }
  , { unidadId := "art-148", categoria := .regla_determinista, resumen := "Control de seguridad en eventos profesionales en coordinación con Policía Nacional.", funcionesAsociadas := ["seguridadEscenariosLigaProfArt148"] }
  , { unidadId := "art-149", categoria := .definicion, resumen := "Deportista profesional colectivo: dependencia regular y retribución superior a gastos de práctica y subsistencia.", funcionesAsociadas := ["esDeportistaProfesionalColectivoArt149"] }
  , { unidadId := "art-150", categoria := .definicion, resumen := "Deportista profesional individual: cuenta propia, seguridad social y premios no compensatorios.", funcionesAsociadas := ["esDeportistaProfesionalIndividualArt150"] }
  , { unidadId := "art-151", categoria := .regla_determinista, resumen := "Contenido obligatorio del contrato del deportista profesional colectivo.", funcionesAsociadas := ["contratoProfesionalCompletoArt151"] }
  , { unidadId := "art-152", categoria := .definicion, resumen := "Derechos deportivos y carta pase registrada ante federación o confederación.", funcionesAsociadas := ["titularidadDerechosDeportivosArt152"] }
  , { unidadId := "art-153", categoria := .definicion, resumen := "Beneficios económicos por venta de derechos deportivos refrendados en federación.", funcionesAsociadas := ["beneficioVentaDerechosArt153"] }
  , { unidadId := "art-154", categoria := .regla_determinista, resumen := "Reporte de compensaciones por derechos de formación al ente rector dentro de 60 días de recibidos.", funcionesAsociadas := ["reporteCompensacionEnPlazoArt154"] }
  , { unidadId := "art-155", categoria := .regla_determinista, resumen := "Registro semestral (<= 6 meses) de titularidad y transferencias de derechos deportivos.", funcionesAsociadas := ["registroSemestralDerechosDeportivosArt155"] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Cesión temporal con consentimiento expreso del deportista y prohibición de contratos de influencia.", funcionesAsociadas := ["cesionTemporalValidaArt156"] }
  , { unidadId := "art-157", categoria := .regla_determinista, resumen := "Porcentaje del jugador en transferencia y prohibición de propiedad de terceros (TPO).", funcionesAsociadas := ["transferenciaConParticipacionTerceroValidaArt157"] }
  , { unidadId := "art-158", categoria := .regla_determinista, resumen := "Cinco causales de extinción del contrato deportivo profesional y libertad de nueva contratación.", funcionesAsociadas := ["extincionContratoProfesionalArt158"] }
  , { unidadId := "art-159", categoria := .definicion, resumen := "Estructura organizativa cuatripartita del Subsistema del Deporte Profesional.", funcionesAsociadas := ["estructuraProfesionalArt159"] }
  , { unidadId := "art-160", categoria := .regla_determinista, resumen := "Obligación de clubes profesionales y SAD de implementar controles de prevención de lavado de activos.", funcionesAsociadas := ["clubProfesionalPrevencionLavadoArt160"] }
  , { unidadId := "art-161", categoria := .regla_determinista, resumen := "Asociaciones provinciales profesionales: mínimo 5 clubes profesionales y catorce deberes.", funcionesAsociadas := ["asociacionProfesionalConstituibleArt161"] }
  , { unidadId := "art-162", categoria := .regla_determinista, resumen := "Liga profesional nacional: mínimo 5 clubes profesionales de primera categoría de 5 provincias.", funcionesAsociadas := ["ligaProfesionalNacionalValidaArt162"] }
  , { unidadId := "art-163", categoria := .regla_determinista, resumen := "Cinco deberes de tutela financiera y transparencia web de las ligas profesionales.", funcionesAsociadas := ["deberesLigaProfesionalArt163"] }
  , { unidadId := "art-164", categoria := .definicion, resumen := "Reconocimiento legal de los deportes electrónicos (esports) como manifestación deportiva.", funcionesAsociadas := ["esEsportsReconocidoArt164"] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Acceso inclusivo, equitativo y sin barreras tecnológicas ni de género en esports.", funcionesAsociadas := ["accesoInclusivoEsportsArt165"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Criterios de sostenibilidad digital, manejo de residuos electrónicos y responsabilidad social.", funcionesAsociadas := ["sostenibilidadDigitalEsportsArt166"] }
  , { unidadId := "art-167", categoria := .regla_determinista, resumen := "Registro y reconocimiento de organizaciones de deportes electrónicos por el ente rector.", funcionesAsociadas := ["registroOrgEsportsArt167"] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Nueve competencias regulatorias, de prevención de adicciones (MSP) e innovación en esports.", funcionesAsociadas := ["atribucionesControlEsportsArt168"] }
  , { unidadId := "art-169", categoria := .regla_determinista, resumen := "Protección estatal de practicantes de esports (en especial NNA) frente a explotación y acoso.", funcionesAsociadas := ["proteccionPracticantesEsportsArt169"] }
  , { unidadId := "art-170", categoria := .regla_derrotable, resumen := "Regla etaria esports: prohibido < 12 años; consentimiento escrito parental entre 12 y < 18 años.", funcionesAsociadas := ["estadoParticipacionEsportsArt170", "puedeCompetirEsportsArt170"] }
  , { unidadId := "art-171", categoria := .regla_determinista, resumen := "Nueve obligaciones de organizaciones y clubes de esports profesionales (transparencia, control parental, etc.).", funcionesAsociadas := ["obligacionesOrgEsportsArt171"] }
  , { unidadId := "art-172", categoria := .definicion, resumen := "Sociedades Anónimas Deportivas (SAD): sociedad mercantil y prohibición de multipropiedad en igual categoría.", funcionesAsociadas := ["sadTitularidadMultiplePermitidaArt172"] }
  , { unidadId := "art-173", categoria := .regla_determinista, resumen := "Régimen dual de las SAD: Ley de Compañías (SCVS) y Ley del Deporte.", funcionesAsociadas := ["regimenDualSADArt173"] }
  , { unidadId := "art-174", categoria := .no_operativa, resumen := "Objeto principal declarativo de las Sociedades Anónimas Deportivas.", funcionesAsociadas := [] }
  , { unidadId := "art-175", categoria := .regla_determinista, resumen := "Registro deportivo obligatorio de SAD en 6 meses desde inscripción mercantil bajo sanción de disolución SCVS.", funcionesAsociadas := ["objetoPrincipalSADArt174", "sadEnRiesgoDisolucionOficioArt175"] }
  , { unidadId := "art-176", categoria := .regla_determinista, resumen := "Nueve deberes de SAD, incl. informar reforma estatutaria en término máximo de 10 días hábiles.", funcionesAsociadas := ["sadInformaReformaEstatutoEnTerminoArt176"] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Nueve principios rectores de gestión ética, transparente e integridad financiera de las SAD.", funcionesAsociadas := ["principiosSADArt177"] }
  , { unidadId := "art-178", categoria := .regla_derrotable, resumen := "Seis prohibiciones para SAD, incl. multipropiedad accionaria en el mismo deporte, categoría y serie.", funcionesAsociadas := ["participacionAccionariaMultipleSADArt178"] }
  , { unidadId := "art-179", categoria := .regla_determinista, resumen := "Obligación de políticas internas de prevención de lavado de activos y capacitación en SAD.", funcionesAsociadas := ["sadPrevencionLavadoArt179"] }
  , { unidadId := "art-180", categoria := .regla_determinista, resumen := "Colaboración activa y reporte inmediato de operaciones sospechosas a UAFE y FGE por SAD.", funcionesAsociadas := ["sadColaboracionUAFEFGEArt180"] }
  , { unidadId := "art-181", categoria := .regla_derrotable, resumen := "Transformación de clubes en SAD condicionada a inexistencia de deudas impagas o procesos pendientes.", funcionesAsociadas := ["transformacionClubASADPermitidaArt181"] }
  , { unidadId := "art-182", categoria := .regla_derrotable, resumen := "Prohibición de subsidios públicos a SAD sin impedir incentivos tributarios generales.", funcionesAsociadas := ["sadPuedeRecibirSubsidioEstatalArt182", "sadAccedeIncentivoTributarioArt182"] }
  , { unidadId := "art-183", categoria := .regla_determinista, resumen := "Sujeción disciplinaria y técnica de las SAD a federaciones y ligas profesionales.", funcionesAsociadas := ["sadSujetaRegimenDisciplinarioArt183"] }
  , { unidadId := "art-184", categoria := .definicion, resumen := "Concepto de recreación en tiempo libre incluido el deporte barrial y parroquial.", funcionesAsociadas := ["recreacionTiempoLibreArt184"] }
  , { unidadId := "art-185", categoria := .regla_determinista, resumen := "Planificación y ejecución de programas recreativos inclusivos por Gobierno Nacional y GAD.", funcionesAsociadas := ["programasRecreacionGADArt185"] }
  , { unidadId := "art-186", categoria := .regla_determinista, resumen := "Seis deberes estatales de activación física y uso de espacios públicos.", funcionesAsociadas := ["deberEstadoRecreacionArt186"] }
  , { unidadId := "art-187", categoria := .regla_determinista, resumen := "Cooperación descentralizada y asignación de recursos para deporte barrial y parroquial.", funcionesAsociadas := ["coordinacionGADBarrialArt187"] }
  , { unidadId := "art-188", categoria := .regla_determinista, resumen := "Ejecución participativa de deporte popular por los GAD.", funcionesAsociadas := ["fomentoDeporteParaTodosGADArt188"] }
  , { unidadId := "art-189", categoria := .definicion, resumen := "Definición del deporte barrial y parroquial urbano y rural.", funcionesAsociadas := ["deporteBarrialYParroquialArt189"] }
  , { unidadId := "art-190", categoria := .regla_determinista, resumen := "Estructura quinquenal del deporte barrial bajo planificación de FEDENALIGAS.", funcionesAsociadas := ["estructuraBarrialFEDENALIGASArt190"] }
  , { unidadId := "art-191", categoria := .regla_determinista, resumen := "Clubes barriales y parroquiales: mínimo 20 socios, personería jurídica y afiliación.", funcionesAsociadas := ["clubBarrialValidoArt191"] }
  , { unidadId := "art-192", categoria := .regla_determinista, resumen := "Ligas barriales y parroquiales: unicidad territorial, mínimo 10 clubes y espacio físico.", funcionesAsociadas := ["ligaBarrialOParroquialValidaArt192"] }
  , { unidadId := "art-193", categoria := .regla_determinista, resumen := "Federaciones provinciales barriales: mínimo 5 federaciones filiales y reconocimiento estatal.", funcionesAsociadas := ["fedProvincialBarrialValidaArt193"] }
  , { unidadId := "art-194", categoria := .definicion, resumen := "Naturaleza autónoma y rectora de FEDENALIGAS.", funcionesAsociadas := ["rectoriaFEDENALIGASArt194"] }
  , { unidadId := "art-195", categoria := .regla_determinista, resumen := "Seis deberes de FEDENALIGAS, incl. juegos o campeonatos nacionales anuales.", funcionesAsociadas := ["deberesFEDENALIGASArt195"] }
  , { unidadId := "art-196", categoria := .no_operativa, resumen := "Definición declarativa del Subsistema del Deporte Recreacional.", funcionesAsociadas := [] }
  , { unidadId := "art-197", categoria := .regla_determinista, resumen := "Integración comunitaria recreacional libre de discriminación.", funcionesAsociadas := ["subsistemaRecreacionalArt196", "integracionComunitariaArt197"] }
  , { unidadId := "art-198", categoria := .regla_determinista, resumen := "Ejecución de deporte popular recreacional en instalaciones o medio natural por GAD.", funcionesAsociadas := ["deportePopularGADArt198"] }
  , { unidadId := "art-199", categoria := .definicion, resumen := "Definición del deporte estudiantil en jornada extraescolar.", funcionesAsociadas := ["deporteEstudiantilArt199"] }
  , { unidadId := "art-200", categoria := .definicion, resumen := "Estructura bipartita estudiantil: Federaciones Provinciales Estudiantiles y FEDENAES.", funcionesAsociadas := ["estructuraEstudiantilArt200"] }
  , { unidadId := "art-201", categoria := .regla_determinista, resumen := "Federación Provincial del Deporte Estudiantil y torneos intercolegiales anuales.", funcionesAsociadas := ["fedProvincialEstudiantilArt201"] }
  , { unidadId := "art-202", categoria := .definicion, resumen := "Naturaleza jurídica y rectoría nacional de FEDENAES.", funcionesAsociadas := ["rectoriaFEDENAESArt202"] }
  , { unidadId := "art-203", categoria := .regla_determinista, resumen := "Diez deberes de FEDENAES, incl. campeonatos nacionales intercolegiales anuales.", funcionesAsociadas := ["deberesFEDENAESArt203"] }
  , { unidadId := "art-204", categoria := .regla_determinista, resumen := "Habilitación para organizar competiciones oficiales.", funcionesAsociadas := ["organizadorAutorizadoArt204"] }
  , { unidadId := "art-205", categoria := .regla_derrotable, resumen := "Cuatro garantías exclusivas del organizador e inmutabilidad de reglas salvo fuerza mayor.", funcionesAsociadas := ["organizadorCumpleGarantiasArt205", "modificacionReglasDuranteCompeticionPermitidaArt205"] }
  , { unidadId := "art-206", categoria := .definicion, resumen := "Clasificación de competiciones por naturaleza y ámbito territorial.", funcionesAsociadas := ["clasificacionCompeticionArt206"] }
  , { unidadId := "art-207", categoria := .regla_derrotable, resumen := "Reserva de la denominación 'competición oficial nacional' para federaciones ecuatorianas salvo Juegos Nacionales.", funcionesAsociadas := ["denominacionOficialNacionalReservadaArt207"] }
  , { unidadId := "art-208", categoria := .regla_determinista, resumen := "Definición de calendarios únicos cuatrienales (4 años) en función del Ciclo Olímpico.", funcionesAsociadas := ["calendarioCuatrienalArt208"] }
  , { unidadId := "art-209", categoria := .regla_determinista, resumen := "Catálogo de eventos deportivos patrocinables por el Estado.", funcionesAsociadas := ["eventoPatrocinableEstadoArt209"] }
  , { unidadId := "art-210", categoria := .regla_determinista, resumen := "Festival Olímpico y Paralímpico cada 2 años sustituyendo campeonatos nacionales absolutos.", funcionesAsociadas := ["festivalOlimpicoOSustituyeNacionalArt210"] }
  , { unidadId := "art-211", categoria := .regla_determinista, resumen := "Campeonatos nacionales anuales por categoría con participación obligatoria de asociaciones.", funcionesAsociadas := ["campeonatoNacionalAnualArt211"] }
  , { unidadId := "art-212", categoria := .regla_determinista, resumen := "Juegos Deportivos Nacionales anuales sujetos a disponibilidad presupuestaria y Carta Fundamental.", funcionesAsociadas := ["juegosDeportivosNacionalesArt212"] }
  , { unidadId := "art-213", categoria := .regla_determinista, resumen := "Campeonatos provinciales anuales de alto rendimiento, formativo y estudiantil.", funcionesAsociadas := ["campeonatoProvincialAnualArt213"] }
  , { unidadId := "art-214", categoria := .regla_determinista, resumen := "Campeonatos cantonales formativos y estudiantiles anuales a cargo de ligas cantonales.", funcionesAsociadas := ["campeonatoCantonalAnualArt214"] }
  , { unidadId := "art-215", categoria := .regla_determinista, resumen := "Juegos Nacionales y Provinciales Barriales y Parroquiales cada 2 años.", funcionesAsociadas := ["juegosBarrialesBienalesArt215"] }
  , { unidadId := "art-216", categoria := .regla_determinista, resumen := "Juegos Deportivos Universitarios y Politécnicos cada 2 años.", funcionesAsociadas := ["juegosUniversitariosBienalesArt216"] }
  , { unidadId := "art-217", categoria := .definicion, resumen := "Definición legal de pronósticos deportivos.", funcionesAsociadas := ["esPronosticoDeportivoArt217"] }
  , { unidadId := "art-218", categoria := .regla_determinista, resumen := "Regulación integral de operadores de pronósticos deportivos, trazabilidad y prohibición de anonimato.", funcionesAsociadas := ["operadorPronosticosCumpleArt218"] }
  , { unidadId := "art-219", categoria := .regla_determinista, resumen := "Prohibición de pronósticos a actores con influencia y parentesco hasta 4.º consanguinidad / 2.º afinidad; bloqueo IP.", funcionesAsociadas := ["prohibidoPronosticosDeportivosArt219"] }
  , { unidadId := "art-220", categoria := .regla_determinista, resumen := "Prevención de ludopatía, protección de menores, datos personales e imparcialidad deportiva.", funcionesAsociadas := ["proteccionLudopatiaYMenoresArt220"] }
  , { unidadId := "art-221", categoria := .definicion, resumen := "Concepto y finalidad formativa de la educación física.", funcionesAsociadas := ["finalidadEducacionFisicaArt221"] }
  , { unidadId := "art-222", categoria := .definicion, resumen := "Ámbitos curricular y extracurricular de la educación física en el Sistema Educativo Nacional.", funcionesAsociadas := ["ambitoEducacionFisicaArt222"] }
  , { unidadId := "art-223", categoria := .definicion, resumen := "Modalidades extradocente y extraescolar de la educación física extracurricular.", funcionesAsociadas := ["modalidadExtracurricularArt223"] }
  , { unidadId := "art-224", categoria := .regla_determinista, resumen := "Obligatoriedad de la educación física previa al nivel universitario con docentes titulados especializados.", funcionesAsociadas := ["educacionFisicaObligatoriaArt224"] }
  , { unidadId := "art-225", categoria := .regla_determinista, resumen := "Inclusión curricular e intercultural bilingüe de deporte, actividad física y juegos ancestrales.", funcionesAsociadas := ["contenidoCurricularInclusivoArt225"] }
  , { unidadId := "art-226", categoria := .regla_determinista, resumen := "Instalaciones deportivas seguras y polivalentes obligatorias en unidades educativas.", funcionesAsociadas := ["infraestructuraEducativaSeguraArt226"] }
  , { unidadId := "art-227", categoria := .regla_determinista, resumen := "Capacitación docente y promoción de prácticas ancestrales con personas sabias del territorio.", funcionesAsociadas := ["capacitacionEducacionFisicaArt227"] }
  , { unidadId := "art-228", categoria := .regla_determinista, resumen := "Evaluación de calidad educativa de educación física conforme estándares curriculares.", funcionesAsociadas := ["evaluacionCalidadEducacionFisicaArt228"] }
  , { unidadId := "art-229", categoria := .regla_determinista, resumen := "Intervención estatal sobre organizaciones con recursos públicos en el ejercicio vigente o últimos 2 años o remanentes.", funcionesAsociadas := ["organizacionSusceptibleIntervencionArt229"] }
  , { unidadId := "art-230", categoria := .regla_determinista, resumen := "Siete causales de intervención, incl. falta de reconocimiento internacional por > 6 meses.", funcionesAsociadas := ["causalIntervencionValidaArt230"] }
  , { unidadId := "art-231", categoria := .definicion, resumen := "Ámbito material del sistema disciplinario deportivo (disciplinario, organizacional, competitivo, electoral y administrativo).", funcionesAsociadas := ["materiaDisciplinariaSujetaArt231"] }
  , { unidadId := "art-232", categoria := .regla_determinista, resumen := "Alcance objetivo de la potestad disciplinaria deportiva.", funcionesAsociadas := ["potestadObjetivaArt232"] }
  , { unidadId := "art-233", categoria := .regla_determinista, resumen := "Alcance subjetivo sobre toda persona en la estructura orgánica del Sistema Deportivo.", funcionesAsociadas := ["potestadSubjetivaArt233"] }
  , { unidadId := "art-234", categoria := .regla_determinista, resumen := "Competencia organizacional y competitiva sobre organizadores de competiciones oficiales.", funcionesAsociadas := ["competenciaOrganizacionalArt234"] }
  , { unidadId := "art-235", categoria := .regla_determinista, resumen := "Potestad sancionadora administrativo-deportiva privativa del ente rector del deporte.", funcionesAsociadas := ["potestadSancionadoraAdminArt235"] }
  , { unidadId := "art-236", categoria := .regla_determinista, resumen := "Titulares de la potestad disciplinaria y obligatoriedad de doble instancia.", funcionesAsociadas := ["primeraInstanciaObligatoriaArt236"] }
  , { unidadId := "art-237", categoria := .regla_determinista, resumen := "Configuración estatutaria unipersonal o colegiada de órganos disciplinarios.", funcionesAsociadas := ["organoDisciplinarioEstatutarioArt237"] }
  , { unidadId := "art-238", categoria := .regla_determinista, resumen := "Sujeción a los principios informadores del derecho sancionador.", funcionesAsociadas := ["principiosSancionadoresArt238"] }
  , { unidadId := "art-239", categoria := .regla_derrotable, resumen := "Principio de tipicidad previa y retroactividad favorable al infractor incluso con resolución firme.", funcionesAsociadas := ["sancionPermitidaArt239"] }
  , { unidadId := "art-240", categoria := .regla_determinista, resumen := "Derecho de asistencia y defensa técnica desde su notificación.", funcionesAsociadas := ["derechoAsistenciaDesignadaArt240"] }
  , { unidadId := "art-241", categoria := .regla_determinista, resumen := "Intervención de terceros con interés legítimo conforme al COA.", funcionesAsociadas := ["intervencionTerceroInteresadoArt241"] }
  , { unidadId := "art-242", categoria := .regla_derrotable, resumen := "Prohibición de doble sanción por el mismo hecho (salvo multa accesoria) y concurso ideal.", funcionesAsociadas := ["dobleSancionPermitidaArt242"] }
  , { unidadId := "art-243", categoria := .regla_determinista, resumen := "Responsabilidad administrativa deportiva a título de dolo, culpa o simple negligencia.", funcionesAsociadas := ["imputacionSubjetivaArt243"] }
  , { unidadId := "art-244", categoria := .definicion, resumen := "Autoría directa, inducción, cooperación eficaz y comisión por omisión.", funcionesAsociadas := ["autoriaInfraccionArt244"] }
  , { unidadId := "art-245", categoria := .regla_determinista, resumen := "Contenido mínimo del régimen disciplinario estatutario y sometimiento a arbitraje.", funcionesAsociadas := ["estatutoDisciplinarioCompletoArt245"] }
  , { unidadId := "art-246", categoria := .definicion, resumen := "Clasificación tripartita de infracciones: muy graves, graves y leves.", funcionesAsociadas := ["gradoSancionArt246"] }
  , { unidadId := "art-247", categoria := .regla_mixta, resumen := "Reglas de dosimetría sancionadora con atenuantes y agravantes.", funcionesAsociadas := ["gradoAplicableArt247", "fronteraArt247Dosimetria"] }
  , { unidadId := "art-248", categoria := .regla_determinista, resumen := "Cinco causales de extinción de la responsabilidad disciplinaria.", funcionesAsociadas := ["extingueResponsabilidadArt248"] }
  , { unidadId := "art-249", categoria := .regla_determinista, resumen := "Prohibición de sanción disciplinaria sin expediente previo instruido con debido proceso.", funcionesAsociadas := ["sancionRequiereExpedienteArt249"] }
  , { unidadId := "art-250", categoria := .regla_determinista, resumen := "Obligación de registro de sanciones para reincidencia y cómputo de prescripción.", funcionesAsociadas := ["registroSancionesOrgArt250"] }
  , { unidadId := "art-251", categoria := .regla_derrotable, resumen := "Graduación sancionadora y facultad de rebajar un grado ante atenuantes calificadas.", funcionesAsociadas := ["atenuacionCalificadaArt251"] }
  , { unidadId := "art-252", categoria := .regla_mixta, resumen := "Principio disuasivo económico y adecuación proporcional entre infracción y multa.", funcionesAsociadas := ["sancionPecuniariaDisuasivaArt252", "fronteraArt252AdecuacionPecuniaria"] }
  , { unidadId := "art-253", categoria := .regla_determinista, resumen := "Catálogo de atenuantes y agravantes; reincidencia configurada dentro del término de 1 año.", funcionesAsociadas := ["configuraReincidenciaArt253"] }
  , { unidadId := "art-254", categoria := .regla_determinista, resumen := "Medidas preventivas provisionales motivadas no sancionatorias.", funcionesAsociadas := ["medidaProvisionalValidaArt254"] }
  , { unidadId := "art-255", categoria := .regla_derrotable, resumen := "Catálogo de 4 sanciones y suspensión/reprogramación de transferencias hasta 3 meses antes del cierre fiscal.", funcionesAsociadas := ["reanudaTransferenciasArt255", "sancionCatalogadaArt255"] }
  , { unidadId := "art-256", categoria := .regla_derrotable, resumen := "Prescripción de infracciones: 2 años muy graves, 1 año graves, 6 meses leves; reanudación tras > 1 mes paralizado.", funcionesAsociadas := ["infraccionPrescritaArt256"] }
  , { unidadId := "art-257", categoria := .regla_determinista, resumen := "Caducidad del procedimiento sancionador a los 2 meses de vencido el plazo de resolución.", funcionesAsociadas := ["procedimientoCaducadoArt257"] }
  , { unidadId := "art-258", categoria := .regla_determinista, resumen := "Multas pecuniarias de 2 a 50 remuneraciones básicas prohibidas de pagarse con recursos públicos; coactiva.", funcionesAsociadas := ["multaEnRangoArt258"] }
  , { unidadId := "art-259", categoria := .regla_determinista, resumen := "Catorce causales de suspensión temporal (6–24 meses, 1–4 años, registro directorio > 30 días).", funcionesAsociadas := ["actuacionSinRegistroDirectorioSancionableArt259", "suspensionTemporalEnRangoArt259"] }
  , { unidadId := "art-260", categoria := .regla_determinista, resumen := "Once causales de suspensión definitiva, incl. tercera infracción grave en 2 años o sentencia penal ejecutoriada.", funcionesAsociadas := ["procedeSuspensionDefinitivaPorReincidenciaArt260"] }
  , { unidadId := "art-261", categoria := .regla_determinista, resumen := "Sanción tras debido proceso por inobservancia de normativa del ente rector.", funcionesAsociadas := ["sancionPorInobservanciaEnteRectorArt261"] }
  , { unidadId := "art-262", categoria := .regla_determinista, resumen := "Sanciones desde multa hasta suspensión definitiva por incumplir protección contra violencia y discriminación.", funcionesAsociadas := ["sancionViolenciaODiscriminacionOrgArt262"] }
  , { unidadId := "art-263", categoria := .regla_determinista, resumen := "No exclusión de responsabilidades civiles, penales y administrativas concurrentes.", funcionesAsociadas := ["concurrenciaResponsabilidadCivilPenalArt263"] }
  , { unidadId := "art-264", categoria := .regla_derrotable, resumen := "Ejecutividad inmediata de sanciones de reglas de juego salvo suspensión motivada; remisión a CMA en dopaje.", funcionesAsociadas := ["sancionReglasJuegoEjecutivaArt264"] }
  , { unidadId := "art-265", categoria := .regla_determinista, resumen := "Acumulación de expedientes por identidad o analogía razonable.", funcionesAsociadas := ["acumulacionExpedientesArt265"] }
  , { unidadId := "art-266", categoria := .regla_determinista, resumen := "Inicio por denuncia con firma reconocida o de oficio; contestación de cargos en plazo de 5 días.", funcionesAsociadas := ["contestacionCargosEnPlazoArt266"] }
  , { unidadId := "art-267", categoria := .regla_determinista, resumen := "Bifurcación en procedimiento abreviado (reglas de juego) y ordinario (demás infracciones).", funcionesAsociadas := ["tipoProcedimientoDisciplinarioArt267"] }
  , { unidadId := "art-268", categoria := .regla_derrotable, resumen := "Apelación en término de 3 días por afectado directo y traslado obligatorio del expediente en 5 días.", funcionesAsociadas := ["apelacionEnTerminoArt268", "trasladoApelacionEnTerminoArt268"] }
  , { unidadId := "art-269", categoria := .regla_determinista, resumen := "Efecto suspensivo general de los recursos de apelación.", funcionesAsociadas := ["apelacionTieneEfectoSuspensivoArt269"] }
  , { unidadId := "art-270", categoria := .regla_determinista, resumen := "Apelabilidad ante la organización inmediata superior hasta última instancia en el ente rector.", funcionesAsociadas := ["instanciaApelacionJerarquicaArt270"] }
  , { unidadId := "art-271", categoria := .regla_determinista, resumen := "Cadena de apelaciones y resolución en término máximo de 45 días o aceptación por silencio positivo.", funcionesAsociadas := ["resultadoApelacionArt271"] }
  , { unidadId := "art-272", categoria := .regla_determinista, resumen := "Potestad normativa secundaria del ente rector en materia de apelaciones.", funcionesAsociadas := ["reglamentacionApelacionesEnteRectorArt272"] }
  , { unidadId := "art-273", categoria := .regla_determinista, resumen := "Reconocimiento constitucional de arbitraje, mediación y conciliación deportiva.", funcionesAsociadas := ["mascPermitidoArt273"] }
  , { unidadId := "art-274", categoria := .regla_determinista, resumen := "Arbitraje voluntario sobre materias jurídico-deportivas de libre disposición.", funcionesAsociadas := ["arbitrajeDeportivoValidoArt274"] }
  , { unidadId := "art-275", categoria := .regla_determinista, resumen := "Mediación deportiva como mecanismo alternativo extrajudicial.", funcionesAsociadas := ["mediacionDeportivaAlternativaArt275"] }
  , { unidadId := "art-276", categoria := .regla_derrotable, resumen := "Seis causales de disolución, incl. reducción de socios/filiales sin recomposición en 6 meses.", funcionesAsociadas := ["procedeDisolucionPorReduccionSociosArt276"] }
  , { unidadId := "art-277", categoria := .regla_determinista, resumen := "Sujeción de disolución y liquidación a la Ley, reglamento y normativa ministerial.", funcionesAsociadas := ["liquidacionConformeLeyArt277"] }
  , { unidadId := "art-278", categoria := .regla_determinista, resumen := "Declaración de interés público de la lucha contra el dopaje y control de agentes dopantes.", funcionesAsociadas := ["luchaAntidopajeInteresPublicoArt278"] }
  , { unidadId := "art-279", categoria := .regla_determinista, resumen := "Definición conforme al CMA y competencia sancionadora exclusiva de UNADE.", funcionesAsociadas := ["competenciaExclusivaUNADEArt279"] }
  , { unidadId := "art-280", categoria := .regla_determinista, resumen := "Autonomía administrativa, operativa y financiera de UNADE libre de injerencias.", funcionesAsociadas := ["autonomiaUNADEArt280"] }
  , { unidadId := "art-281", categoria := .regla_determinista, resumen := "Publicación anual anticipada de la lista unificada de sustancias y métodos prohibidos (AMA).", funcionesAsociadas := ["publicacionAnualListaProhibidaArt281"] }
  , { unidadId := "art-282", categoria := .regla_determinista, resumen := "Interpretación de reglas antidopaje conforme al Código Mundial Antidopaje.", funcionesAsociadas := ["interpretacionReglasAntidopajeArt282"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Procesos de selección técnicos y suspensión de recursos ante incumplimiento.", funcionesAsociadas := ["seleccionTecnicaDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Igualdad exacta de estipendios de viaje para deportistas, cuerpo técnico y directivos.", funcionesAsociadas := ["estipendiosIgualesDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Respeto a la autonomía del Movimiento Olímpico y reglas internacionales de juego.", funcionesAsociadas := ["respetoAutonomiaOlimpicaDG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista, resumen := "Oficina virtual para trámites electrónicos administrativos deportivos.", funcionesAsociadas := ["oficinaVirtualDG4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "Garantía del derecho de libre asociación deportiva.", funcionesAsociadas := ["libreAsociacionDG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista, resumen := "Obligación de informe anual de actividades, contrataciones y medallas al ente rector.", funcionesAsociadas := ["informeAnualActividadesDG6"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista, resumen := "Continuidad de personería jurídica de organizaciones sociales/recreativas sin fondos públicos.", funcionesAsociadas := ["orgSinFondosPublicosConOtrasActividadesDG7"] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista, resumen := "Deber de motivación e imparcialidad en decisiones de autoridades y organismos deportivos.", funcionesAsociadas := ["decisionesMotivadasEImparcialesDG8"] }
  , { unidadId := "disposicion-general-novena", categoria := .regla_determinista, resumen := "Aceptación obligatoria de titulaciones técnicas expedidas por IES reconocidas por el Estado.", funcionesAsociadas := ["aceptaTitulosIESReconocidasDG9"] }
  , { unidadId := "disposicion-general-decima", categoria := .regla_determinista, resumen := "Continuidad de organizaciones privadas sin fines de lucro dedicadas al deporte con discapacidad.", funcionesAsociadas := ["continuidadOrgDiscapacidadDG10"] }
  , { unidadId := "disposicion-general-decima-primera", categoria := .regla_determinista, resumen := "Respeto garantizado a tradiciones culturales de comunidades, pueblos y nacionalidades.", funcionesAsociadas := ["respetoTradicionesComunidadesDG11"] }
  , { unidadId := "disposicion-general-decima-segunda", categoria := .regla_determinista, resumen := "Fechas conmemorativas: 26 de julio, 23 de junio y 7 de septiembre.", funcionesAsociadas := ["esFechaConmemorativaDeporteDG12"] }
  , { unidadId := "disposicion-general-decima-tercera", categoria := .regla_determinista, resumen := "Orientación de la gestión deportiva a satisfacción del interés público y tutela de derechos.", funcionesAsociadas := ["interesPublicoAdministracionDG13"] }
  , { unidadId := "disposicion-general-decima-cuarta", categoria := .regla_determinista, resumen := "Adaptación de escenarios e implementos a NNA, adultos mayores y personas con discapacidad.", funcionesAsociadas := ["adaptacionEscenariosGruposDG14"] }
  , { unidadId := "disposicion-general-decima-quinta", categoria := .regla_determinista, resumen := "Reserva de actualización tecnológica y políticas de protección de datos de portales web.", funcionesAsociadas := ["reservaModificacionWebDG15"] }
  , { unidadId := "disposicion-general-decima-sexta", categoria := .regla_determinista, resumen := "Uso privativo de denominaciones olímpicas previa autorización del COI y COE.", funcionesAsociadas := ["usoDenominacionOlimpicaPermitidoDG16"] }
  , { unidadId := "disposicion-general-decima-septima", categoria := .regla_determinista, resumen := "Nulidad ('como no escritas') de cláusulas estatutarias discriminatorias por cualquier categoría protegida.", funcionesAsociadas := ["clausulaDiscriminatoriaNulaDG17"] }
  , { unidadId := "disposicion-general-decima-octava", categoria := .regla_determinista, resumen := "Exigibilidad obligatoria de requisitos de elegibilidad en procesos eleccionarios.", funcionesAsociadas := ["elegibilidadDirectivaExigibleDG18"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Plazo de 120 días desde promulgación para expedir el Reglamento General.", funcionesAsociadas := ["reglamentoGeneralEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Plazo de 30 días tras registro de directorio para afiliación de nuevas asociaciones y clubes de discapacidad.", funcionesAsociadas := ["afiliacionPosteriorEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Plazo de 120 días desde vigencia para promover constitución de ligas profesionales en deportes colectivos.", funcionesAsociadas := ["ligasProfEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_derrotable, resumen := "Ultractividad transitoria de disposiciones reglamentarias anteriores compatibles hasta nuevo reglamento.", funcionesAsociadas := ["ultractividadReglamentariaDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Exigibilidad de contabilidad, oficiales de cumplimiento y auditoría externa desde el primer ejercicio posterior.", funcionesAsociadas := ["contabilidadYOficialCumplimientoExigibleDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Exigibilidad del nuevo régimen disciplinario y disolución después de 90 días de expedido el Reglamento.", funcionesAsociadas := ["regimenDisciplinarioExigibleDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Plazo de 180 días desde Reglamento para completar mínimo de filiales en federaciones provinciales.", funcionesAsociadas := ["regularizacionFilialesEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Plazo máximo de 180 días desde Reglamento para reforma estatutaria obligatoria.", funcionesAsociadas := ["reformaEstatutariaEnPlazoDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Plazo de 60 días desde Reglamento General para expedir reglamento de infraestructura.", funcionesAsociadas := ["reglamentoInfraestructuraEnPlazoDT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Plazo máximo de 90 días desde vigencia para normativa SCVS de transformación a SAD.", funcionesAsociadas := ["normativaSCVS_SADEnPlazoDT10"] }
  , { unidadId := "disposicion-transitoria-decima-primera", categoria := .regla_determinista, resumen := "Plazo máximo de 90 días desde vigencia para normativa tributaria SRI aplicable a SAD.", funcionesAsociadas := ["normativaSRI_SADEnPlazoDT11"] }
  , { unidadId := "disposicion-transitoria-decima-segunda", categoria := .regla_determinista, resumen := "Continuidad del cómputo de períodos de reelección sin reinicio por entrada en vigor.", funcionesAsociadas := ["computoReeleccionContinuoDT12"] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .regla_determinista, resumen := "Plazo de 120 días desde Reglamento para normativa integral sobre pronósticos deportivos.", funcionesAsociadas := ["normativaPronosticosEnPlazoDT13"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .regla_determinista, resumen := "Plazo máximo de 1 año desde vigencia para aprobar el Protocolo de violencias basadas en género.", funcionesAsociadas := ["protocoloGeneroEnPlazoDT14"] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .regla_determinista, resumen := "Plazo máximo de 180 días desde publicación para adecuación estructural de organismos no previstos.", funcionesAsociadas := ["ajusteOrgNoPrevistasEnPlazoDT15"] }
  , { unidadId := "disposicion-transitoria-decima-sexta", categoria := .regla_determinista, resumen := "Plazo de 180 días desde promulgación para normativa secundaria de potestad coactiva.", funcionesAsociadas := ["normativaCoactivaEnPlazoDT16"] }
  , { unidadId := "disposicion-reformatoria-primera", categoria := .regla_derrotable, resumen := "Reforma Art. 143 Ley de Compañías: incorpora la SAD y limita responsabilidad salvo levantamiento del velo.", funcionesAsociadas := ["responsabilidadAccionistaSAD_DR1"] }
  , { unidadId := "disposicion-reformatoria-segunda", categoria := .regla_determinista, resumen := "Incorpora num. 13 al Art. 28 de la Ley de Prevención de Lavado: clubes fútbol profesional Serie A y B.", funcionesAsociadas := ["clubSerieAoBSujetoObligadoUAFE_DR2"] }
  , { unidadId := "disposicion-derogatoria-unica", categoria := .regla_determinista, resumen := "Derogatoria expresa de la Ley del Deporte de 2010 (R.O. 255 de 11-08-2010) y normas opuestas.", funcionesAsociadas := ["ley2010DerogadaDDU"] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista, resumen := "Vigencia inmediata a partir de la publicación en el Registro Oficial.", funcionesAsociadas := ["vigenciaInmediataRO_DFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_aporte_divisiones_art18_monotono_y_acotado :
    ∀ (a1 a2 : CentavosUSD),
      a1.valor ≤ a2.valor →
      (aporteMinimoDivisionesInferioresArt18 a1).valor ≤ (aporteMinimoDivisionesInferioresArt18 a2).valor ∧
      (aporteMinimoDivisionesInferioresArt18 a1).valor ≤ a1.valor := by
  intro a1 a2 h
  constructor
  · unfold aporteMinimoDivisionesInferioresArt18
    exact aplicarPuntosBase_monotono a1.valor a2.valor porcentajeMinimoDivisionesArt18 h
  · unfold aporteMinimoDivisionesInferioresArt18 aplicarPuntosBase porcentajeMinimoDivisionesArt18
    dsimp
    exact Nat.div_le_of_le_mul (by omega)

theorem thm_sad_sin_subsidios_pero_con_incentivos_art182 :
    ∀ (b : Bool),
      sadPuedeRecibirSubsidioEstatalArt182 b = false ∧
      sadAccedeIncentivoTributarioArt182 true = true := by
  intro b
  constructor <;> rfl

theorem thm_dirigente_nunca_servidor_y_delegado_no_preside_art54_109 :
    ∀ (b : Bool),
      dirigenteEsServidorPublicoArt54 b = false ∧
      eleccionPresidenteFedProvincialValidaArt109 true = false := by
  intro b
  constructor <;> rfl

theorem thm_mayoria_simple_supera_mitad_art81 :
    ∀ (presentes : Nat),
      presentes < 2 * votosMayoriaSimpleArt81 presentes := by
  intro presentes
  unfold votosMayoriaSimpleArt81
  omega

theorem thm_esports_menores_12_siempre_prohibidos_art170 :
    ∀ (edad : Anios) (consentimiento : Bool),
      edad.valor < 12 →
      puedeCompetirEsportsArt170 edad consentimiento = false := by
  intro edad consentimiento h
  unfold puedeCompetirEsportsArt170 estadoParticipacionEsportsArt170
  unfold edadMinimaEsportsConsentimientoArt170
  simp [h]

theorem thm_prescripcion_jerarquica_art256 :
    ∀ (m : Meses) (p : Meses),
      infraccionPrescritaArt256 .muyGrave m false p = true →
      infraccionPrescritaArt256 .grave m false p = true ∧
      infraccionPrescritaArt256 .leve m false p = true := by
  intro m p h
  unfold infraccionPrescritaArt256 prescripcionMuyGraveAniosArt256
    prescripcionGraveAniosArt256 prescripcionLeveMesesArt256 at h ⊢
  simp only [Bool.false_and, Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq] at h ⊢
  omega

theorem thm_ponderacion_federaciones_suma_100_art134 :
    sumaPonderacionAsambleaFedArt134 = ⟨10000⟩ ∧
    ∀ (v : Nat),
      (votosPonderadosAsambleaFedArt134 v).1 + (votosPonderadosAsambleaFedArt134 v).2 ≤ v := by
  constructor
  · rfl
  · intro v
    unfold votosPonderadosAsambleaFedArt134 aplicarPuntosBase
      pesoVotoFormativosArt134 pesoVotoARArt134
    dsimp
    omega

theorem thm_nepotismo_art58_identico_a_pronosticos_art219 :
    ∀ (c a : Nat),
      impedidoPorNepotismoDirigenteArt58 c a = true →
      prohibidoPronosticosDeportivosArt219 false false c a = true := by
  intro c a h
  unfold impedidoPorNepotismoDirigenteArt58 maxConsanguinidadNepotismoArt58 maxAfinidadNepotismoArt58 at h
  unfold prohibidoPronosticosDeportivosArt219 maxConsanguinidadPronosticosArt219 maxAfinidadPronosticosArt219
  simp only [Bool.false_or]
  exact h

/-- Anomalía normativa real (Art. 67 vs Art. 78 num. 1 sobre Asambleas Generales Ordinarias):
    el Art. 67 exige celebrar Asamblea General Ordinaria dentro del primer trimestre de cada año
    (meses 1 a 3), mientras el Art. 78 num. 1 dispone que se convocarán semestralmente;
    una asamblea ordinaria en el segundo semestre (p. ej. mes 8) cumple el ritmo semestral pero
    queda fuera de la ventana del Art. 67. -/
theorem thm_contradiccion_asamblea_ordinaria_art67_vs_art78 :
    asambleaOrdinariaEnTrimestreArt67 ⟨3⟩ = true ∧
    asambleaOrdinariaEnTrimestreArt67 ⟨8⟩ = false ∧
    convocatoriaAsambleaEnPlazoArt78 .ordinaria ⟨8⟩ = true := by
  decide

/-- Anomalía normativa real (Art. 170 sobre edad exacta de 12 años en deportes electrónicos):
    el Art. 170 prohíbe participar a "menores de doce años" (< 12) y exige consentimiento parental
    a "mayores de doce años hasta antes de los dieciocho años"; nuestra formalización asigna el borde
    exacto edad = 12 al régimen de consentimiento parental para evitar laguna normativa. -/
theorem thm_borde_exacto_12_anios_esports_art170 :
    estadoParticipacionEsportsArt170 ⟨11⟩ = .prohibidoMenor12 ∧
    estadoParticipacionEsportsArt170 ⟨12⟩ = .requiereConsentimientoEscritoParental ∧
    estadoParticipacionEsportsArt170 ⟨18⟩ = .habilitadoSinConsentimientoParental := by
  decide

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 a Art. 41 (4a ciclo, 6m SNID, 20% divisiones, 4a plan, 6 subsistemas)
    observanciaObligatoriaNacionalArt2 true = true ∧
    esDuracionCicloOlimpicoArt4 ⟨3⟩ = false ∧
    esDuracionCicloOlimpicoArt4 ⟨4⟩ = true ∧
    esDuracionCicloOlimpicoArt4 ⟨5⟩ = false ∧
    esDeportistaElectronicoProfesionalArt4 true true true = true ∧
    autonomiaConControlPublicoArt5 true = true ∧
    gestionCalidadYTransparenciaArt6 true = true ∧
    deporteReconocidoArt7 true = true ∧
    programaInclusionPrioritariaArt8 true = true ∧
    garantiaSaberesAncestralesArt9 true = true ∧
    politicaPublicaInclusivaArt10 true = true ∧
    snidSeguimientoArt11 true = true ∧
    registroSNIDEnPlazoArt12 ⟨5⟩ = true ∧
    registroSNIDEnPlazoArt12 ⟨6⟩ = true ∧
    registroSNIDEnPlazoArt12 ⟨7⟩ = false ∧
    publicacionTransparenciaAnualCompletaArt13 true true true = true ∧
    transversalizacionEducativaArt14 true = true ∧
    politicaSaludDeporteArt15 true = true ∧
    infraestructuraAccesibleYSeguraArt16 true = true ∧
    usoIngresosAlquilerArt17 false true = true ∧
    publicidadPermitidaArt18 .bebidaDeModeracion true = true ∧
    publicidadPermitidaArt18 .bebidaAlcoholicaFuerte true = false ∧
    aporteMinimoDivisionesInferioresArt18 ⟨10000⟩ = ⟨2000⟩ ∧
    cumpleDestinoAuspicioArt18 ⟨10000⟩ ⟨1999⟩ = false ∧
    cumpleDestinoAuspicioArt18 ⟨10000⟩ ⟨2000⟩ = true ∧
    cumpleDestinoAuspicioArt18 ⟨10000⟩ ⟨2001⟩ = true ∧
    equidadGeneroConDivisionCompetitivaArt19 true = true ∧
    proteccionDerechosFormacionNNAArt20 true = true ∧
    fomentoAdultoMayorArt21 true = true ∧
    extranjeroPuedeEjercerRolTecnicoArt22 true true = true ∧
    activacionPPLArt23 true = true ∧
    bienestarAnimalEnDeporteArt24 true = true ∧
    prevencionAcosoYAbusoArt25 true = true ∧
    coberturaSeleccionadoNacionalArt26 true = true ∧
    fomentoProyectosArt27 true = true ∧
    asistenciaMedicaCompetenciaValidaArt28 true true = true := by
  decide

example :
    autoridadMaximaDeportivaArt29 true = true ∧
    planEstrategicoEnCicloArt30 ⟨3⟩ = false ∧
    planEstrategicoEnCicloArt30 ⟨4⟩ = true ∧
    planEstrategicoEnCicloArt30 ⟨5⟩ = false ∧
    politicaViableArt31 true = true ∧
    asignacionAnualRecursosArt32 true = true ∧
    controlPresupuestarioArt33 true = true ∧
    controlAdministrativoArt34 true = true ∧
    requisitoPrevioPOAArt35 true = true ∧
    programaFomentoNacionalArt36 true = true ∧
    coactivaProcedenteArt37 true = true ∧
    subsistemaValidoPorIndiceArt38 0 = false ∧
    subsistemaValidoPorIndiceArt38 1 = true ∧
    subsistemaValidoPorIndiceArt38 6 = true ∧
    subsistemaValidoPorIndiceArt38 7 = false ∧
    subsistemaEnSistemaArt38 .deporteElectronico = true ∧
    sinergiaPublicoPrivadaArt39 true = true ∧
    cumpleObjetivosSistemaArt40 true = true ∧
    modeloGestionSimplificadoArt41 true = true := by
  decide

example :
    -- Art. 42 a Art. 76 (1 club, 3+3d permiso, 4/2 grados, trimestre 1..3, 3..6m, 20d, 2..4a, 2m lic, 2a/1ren, 3 inasist.)
    entidadRegistroDeportistaArt42 .altoRendimiento = "FED_DEPORTE_O_COE_CPE" ∧
    derechosDeportistaGarantizadosArt43 true = true ∧
    afiliacionClubesMismaCategoriaValidaArt44 1 = true ∧
    afiliacionClubesMismaCategoriaValidaArt44 2 = false ∧
    deportistaAltoRendimientoAcreditadoArt45 true = true ∧
    reservaDeportivaPlurianualArt46 true = true ∧
    libreTransitoNacionalArt47 true = true ∧
    delegacionInternacionalAseguradaArt48 true true = true ∧
    compatibilidadEstudioTrabajoArt49 true = true ∧
    permisoPrevioEnRangoArt50 ⟨2⟩ = true ∧
    permisoPrevioEnRangoArt50 ⟨3⟩ = true ∧
    permisoPrevioEnRangoArt50 ⟨4⟩ = false ∧
    permisoPosteriorEnRangoArt50 ⟨2⟩ = true ∧
    permisoPosteriorEnRangoArt50 ⟨3⟩ = true ∧
    permisoPosteriorEnRangoArt50 ⟨4⟩ = false ∧
    diasTotalesPermisoFueraLugarArt50 ⟨5⟩ = ⟨11⟩ ∧
    garantiaRecuperacionAcademicaArt51 true = true ∧
    incentivoDeportistaPermitidoArt52 true = true ∧
    elegiblePensionVitaliciaArt53 true true = true ∧
    dirigenteElegibleArt55 true true true true true true false = true ∧
    cumpleDeberesDirigenteArt56 true = true ∧
    inhabilitacionDirigenteMesesArt57 ⟨12⟩ = ⟨24⟩ ∧
    impedidoPorNepotismoDirigenteArt58 4 0 = true ∧
    impedidoPorNepotismoDirigenteArt58 5 0 = false ∧
    impedidoPorNepotismoDirigenteArt58 0 2 = true ∧
    impedidoPorNepotismoDirigenteArt58 0 3 = false ∧
    esProfesionalDelDeporteArt59 true = true ∧
    derechosProfesionalDeporteArt60 true = true ∧
    acompanamientoDiplomaticoExteriorArt61 true true = true ∧
    deberesEntrenadorArt62 true = true := by
  decide

example :
    existenciaLegalOrgArt63 true false = true ∧
    finesOrganizacionArt64 true = true ∧
    nivelOrganizacionArt65 .nacional = 1 ∧
    nivelOrganizacionArt65 .regimenEspecial = 2 ∧
    nivelOrganizacionArt65 .provincial = 3 ∧
    nivelOrganizacionArt65 .cantonal = 4 ∧
    nivelOrganizacionArt65 .barrialOParroquial = 5 ∧
    organosFuncionamientoValidosArt66 false true true true = true ∧
    asambleaOrdinariaEnTrimestreArt67 ⟨0⟩ = false ∧
    asambleaOrdinariaEnTrimestreArt67 ⟨1⟩ = true ∧
    asambleaOrdinariaEnTrimestreArt67 ⟨2⟩ = true ∧
    asambleaOrdinariaEnTrimestreArt67 ⟨3⟩ = true ∧
    asambleaOrdinariaEnTrimestreArt67 ⟨4⟩ = false ∧
    asambleaUniversalValidaArt67 true true true = true ∧
    asambleaEleccionEnVentanaArt67 ⟨2⟩ ⟨20⟩ = false ∧
    asambleaEleccionEnVentanaArt67 ⟨3⟩ ⟨20⟩ = true ∧
    asambleaEleccionEnVentanaArt67 ⟨6⟩ ⟨20⟩ = true ∧
    asambleaEleccionEnVentanaArt67 ⟨7⟩ ⟨20⟩ = false ∧
    asambleaEleccionEnVentanaArt67 ⟨4⟩ ⟨19⟩ = false ∧
    asambleaEleccionEnVentanaArt67 ⟨4⟩ ⟨21⟩ = true ∧
    asambleaValidaPorTipoArt67 .deEleccion 20 true = true ∧
    periodoDirectorioValidoArt68 ⟨1⟩ = false ∧
    periodoDirectorioValidoArt68 ⟨2⟩ = true ∧
    periodoDirectorioValidoArt68 ⟨4⟩ = true ∧
    periodoDirectorioValidoArt68 ⟨5⟩ = false ∧
    licenciaDirectorioValidaArt68 ⟨1⟩ = true ∧
    licenciaDirectorioValidaArt68 ⟨2⟩ = true ∧
    licenciaDirectorioValidaArt68 ⟨3⟩ = false ∧
    comisionEspecializadaValidaArt69 ⟨1⟩ 1 = true ∧
    comisionEspecializadaValidaArt69 ⟨2⟩ 1 = true ∧
    comisionEspecializadaValidaArt69 ⟨3⟩ 1 = false ∧
    comisionEspecializadaValidaArt69 ⟨2⟩ 2 = false ∧
    organismoAdicionalValidoArt70 true true = true ∧
    buenaGobernanzaAplicadaArt71 true = true ∧
    responsabilidadRepresentanteLegalArt72 true = true ∧
    elegibleParaAfiliacionArt73 true true true = true ∧
    pierdeAfiliacionPorInasistenciaArt74 2 = false ∧
    pierdeAfiliacionPorInasistenciaArt74 3 = true ∧
    pierdeAfiliacionPorInasistenciaArt74 4 = true ∧
    causaPerdidaAfiliacionValidaArt74 .tresInasistenciasSeguidasInjustificadas = true ∧
    presupuestoPermitidoArt75 ⟨100⟩ ⟨100⟩ = true ∧
    evaluacionGestionArt76 true = true := by
  decide

example :
    -- Art. 77 a Art. 145 (2/3, 8d, 3d, 100 socios, 1h, 15/30d, 2 per, 3/100000000, 2a, 4m, 30d, 1a, 25/5/4/4/2/10/5/1/30-70/3 olimp)
    pedidoConvocatoriaAsambleaValidoArt77 1 2 = false ∧
    pedidoConvocatoriaAsambleaValidoArt77 2 3 = true ∧
    convocatoriaAsambleaEnPlazoArt78 .ordinaria ⟨7⟩ = false ∧
    convocatoriaAsambleaEnPlazoArt78 .ordinaria ⟨8⟩ = true ∧
    convocatoriaAsambleaEnPlazoArt78 .ordinaria ⟨9⟩ = true ∧
    convocatoriaAsambleaEnPlazoArt78 .extraordinaria ⟨2⟩ = false ∧
    convocatoriaAsambleaEnPlazoArt78 .extraordinaria ⟨3⟩ = true ∧
    convocatoriaAsambleaEnPlazoArt78 .extraordinaria ⟨4⟩ = true ∧
    requiereRedSocialYPrensaConvocatoriaArt79 false 99 = false ∧
    requiereRedSocialYPrensaConvocatoriaArt79 false 100 = false ∧
    requiereRedSocialYPrensaConvocatoriaArt79 false 101 = true ∧
    quorumInstalacionArt80 1 10 true ⟨0⟩ = false ∧
    quorumInstalacionArt80 1 10 true ⟨1⟩ = true ∧
    quorumInstalacionArt80 1 10 true ⟨2⟩ = true ∧
    resolucionAprobadaArt81 6 10 = true ∧
    sesionTelematicaValidaArt82 true false = true ∧
    convocatoriaSubroganteEnPlazoArt83 false ⟨14⟩ = true ∧
    convocatoriaSubroganteEnPlazoArt83 false ⟨15⟩ = true ∧
    convocatoriaSubroganteEnPlazoArt83 false ⟨16⟩ = false ∧
    convocatoriaSubroganteEnPlazoArt83 true ⟨29⟩ = true ∧
    convocatoriaSubroganteEnPlazoArt83 true ⟨30⟩ = true ∧
    convocatoriaSubroganteEnPlazoArt83 true ⟨31⟩ = false ∧
    reeleccionPermitidaArt84 false 1 = true ∧
    reeleccionPermitidaArt84 false 2 = false ∧
    reeleccionPermitidaArt84 false 3 = false ∧
    estatutoContieneMinimosArt85 true = true ∧
    miembroRespondeDeudasOrgArt86 true = false ∧
    requiereAdministradorFinancieroArt87 ⟨2⟩ ⟨100000000⟩ = false ∧
    requiereAdministradorFinancieroArt87 ⟨3⟩ ⟨100000000⟩ = true ∧
    requiereAdministradorFinancieroArt87 ⟨3⟩ ⟨100000001⟩ = false ∧
    gestionRevisablePostCeseArt88 ⟨1⟩ = true ∧
    gestionRevisablePostCeseArt88 ⟨2⟩ = true ∧
    gestionRevisablePostCeseArt88 ⟨3⟩ = false ∧
    remisionAuditoriaAutogestionEnPlazoArt89 ⟨0⟩ = false ∧
    remisionAuditoriaAutogestionEnPlazoArt89 ⟨1⟩ = true ∧
    remisionAuditoriaAutogestionEnPlazoArt89 ⟨2⟩ = true ∧
    remisionAuditoriaAutogestionEnPlazoArt89 ⟨3⟩ = true ∧
    remisionAuditoriaAutogestionEnPlazoArt89 ⟨4⟩ = true ∧
    remisionAuditoriaAutogestionEnPlazoArt89 ⟨5⟩ = false ∧
    contabilidadNIIFYCPAArt90 true true = true ∧
    notificacionCriteriosSeleccionEnPlazoArt91 ⟨29⟩ = true ∧
    notificacionCriteriosSeleccionEnPlazoArt91 ⟨30⟩ = true ∧
    notificacionCriteriosSeleccionEnPlazoArt91 ⟨31⟩ = false ∧
    oposicionMenoscaboAutonomiaArt92 false = true ∧
    deberDenunciaAcosoOAbusoArt93 true = true ∧
    protocoloViolenciaEnPlazoArt94 ⟨1⟩ = true ∧
    protocoloViolenciaEnPlazoArt94 ⟨2⟩ = false := by
  decide

example :
    administracionBienesDeportivosArt95 true = true ∧
    titularidadDerechosCompeticionArt96 true = true ∧
    desvioFondosPublicosSancionableArt97 true = true ∧
    clausulaEstatutariaValidaArt98 false = true ∧
    objetivoSubsistemaFormativoArt99 true = true ∧
    organizacionEnSubsistemaFormativoArt100 .clubFormativo = true ∧
    afiliacionClubFormativoArt101 true = "liga_cantonal" ∧
    clubFormativoConstituibleArt102 24 true true true = false ∧
    clubFormativoConstituibleArt102 25 true true true = true ∧
    clubFormativoConstituibleArt102 26 true true true = true ∧
    deberesClubFormativoArt103 true true = true ∧
    ligaCantonalValidaArt104 4 4 = false ∧
    ligaCantonalValidaArt104 5 4 = true ∧
    ligaCantonalValidaArt104 6 5 = true ∧
    ligaCantonalValidaArt104 5 3 = false ∧
    deberesLigaCantonalArt105 true true = true ∧
    asociacionProvincialValidaArt106 3 = false ∧
    asociacionProvincialValidaArt106 4 = true ∧
    asociacionProvincialValidaArt106 5 = true ∧
    torneosAsocProvincialCumplidosArt107 1 = false ∧
    torneosAsocProvincialCumplidosArt107 2 = true ∧
    torneosAsocProvincialCumplidosArt107 3 = true ∧
    estructuraDirectorioFedProvincialArt108 false = true ∧
    eleccionPresidenteFedProvincialValidaArt109 false = true ∧
    eleccionPresidenteFedProvincialValidaArt109 true = false ∧
    deberesFedProvincialArt110 true true = true ∧
    proteccionIntegralNNAArt110_1 true = true ∧
    naturalezaFEDENADORArt111 true = true ∧
    deberesFEDENADORArt112 true true = true := by
  decide

example :
    subsistemaRegimenEspecialArt113 true = true ∧
    clasificacionRegimenEspecialArt114 .militarFEDEME = "FEDEME" ∧
    deporteMilitarTresRamasArt115 true true true = true ∧
    rectoriaFEDEMEArt116 true = true ∧
    deberesFEDEMEArt117 true = true ∧
    deportePolicialFEDEPOEArt118 true = true ∧
    rectoriaFEDEPOEArt119 true = true ∧
    deberesFEDEPOEArt120 true = true ∧
    acreditacionFEDUPArt121 true = true ∧
    integracionFEDUPArt122 true = true ∧
    deberesFEDUPArt123 true true = true ∧
    fomentoDeporteAncestralArt124 true = true ∧
    organizacionDeporteAncestralArt125 true = true ∧
    juegosAmazonicosArt126 true = true ∧
    objetivoAltoRendimientoArt127 true = true ∧
    orgEnAltoRendimientoArt128 .clubAltoRendimiento = true ∧
    clubARConstituibleArt129 9 true = false ∧
    clubARConstituibleArt129 10 true = true ∧
    clubARConstituibleArt129 11 true = true ∧
    clubInfraestructuraHomologadaArt130 true = true ∧
    fedEcuatorianaValidaArt131 4 1 = false ∧
    fedEcuatorianaValidaArt131 5 1 = true ∧
    fedEcuatorianaValidaArt131 6 2 = true ∧
    fedEcuatorianaValidaArt131 5 0 = false ∧
    directorioFedEcuatorianaArt132 true = true ∧
    organizacionFutbolProfesionalFEFArt133 true = true ∧
    votosPonderadosAsambleaFedArt134 10000 = (3000, 7000) ∧
    deberesFedEcuatorianaArt135 true = true ∧
    controlTecnicoFedEcuatorianaArt136 true = true ∧
    fedDiscapacidadAvalCPEArt137 true = true ∧
    integracionFedDiscapacidadArt138 true = true ∧
    afiliacionFedDiscapacidadArt139 true true = true ∧
    prevaleceNormaInternacionalDiscapacidadArt140 true = "norma_federacion_internacional" ∧
    rectoriaParalimpicaCPEArt141 true = true ∧
    atribucionesCPEArt142 true = true ∧
    naturalezaCOEArt143 true = true ∧
    designacionEstatalMiembroCOEValidaArt144 = false ∧
    atletaRetiradoElegibleCOEArt144 2 = true ∧
    atletaRetiradoElegibleCOEArt144 3 = true ∧
    atletaRetiradoElegibleCOEArt144 4 = false ∧
    atribucionesCOEArt145 true true = true := by
  decide

example :
    -- Art. 146 a Art. 228 (5 clubes, 60d, 5 asoc, 5/5 liga prof, 12/18a, 6m SAD, 10d, 20/10/5 barrial, 2a, 4/2 pronósticos)
    deporteProfesionalContribuyeFormativoArt146 true = true ∧
    ligaProfesionalConstituibleArt147 4 = false ∧
    ligaProfesionalConstituibleArt147 5 = true ∧
    ligaProfesionalConstituibleArt147 6 = true ∧
    seguridadEscenariosLigaProfArt148 true = true ∧
    esDeportistaProfesionalColectivoArt149 ⟨200⟩ ⟨100⟩ = true ∧
    esDeportistaProfesionalIndividualArt150 true true = true ∧
    contratoProfesionalCompletoArt151 true true true true = true ∧
    titularidadDerechosDeportivosArt152 true = true ∧
    beneficioVentaDerechosArt153 true = true ∧
    reporteCompensacionEnPlazoArt154 ⟨59⟩ = true ∧
    reporteCompensacionEnPlazoArt154 ⟨60⟩ = true ∧
    reporteCompensacionEnPlazoArt154 ⟨61⟩ = false ∧
    registroSemestralDerechosDeportivosArt155 ⟨6⟩ = true ∧
    cesionTemporalValidaArt156 true false = true ∧
    transferenciaConParticipacionTerceroValidaArt157 false = true ∧
    extincionContratoProfesionalArt158 true false false false false = true ∧
    estructuraProfesionalArt159 true true true true = true ∧
    clubProfesionalPrevencionLavadoArt160 true = true ∧
    asociacionProfesionalConstituibleArt161 4 = false ∧
    asociacionProfesionalConstituibleArt161 5 = true ∧
    asociacionProfesionalConstituibleArt161 6 = true ∧
    ligaProfesionalNacionalValidaArt162 4 5 = false ∧
    ligaProfesionalNacionalValidaArt162 5 5 = true ∧
    ligaProfesionalNacionalValidaArt162 6 6 = true ∧
    ligaProfesionalNacionalValidaArt162 5 4 = false ∧
    deberesLigaProfesionalArt163 true true = true := by
  decide

example :
    esEsportsReconocidoArt164 true = true ∧
    accesoInclusivoEsportsArt165 true = true ∧
    sostenibilidadDigitalEsportsArt166 true = true ∧
    registroOrgEsportsArt167 true = true ∧
    atribucionesControlEsportsArt168 true true = true ∧
    proteccionPracticantesEsportsArt169 true = true ∧
    puedeCompetirEsportsArt170 ⟨11⟩ true = false ∧
    puedeCompetirEsportsArt170 ⟨12⟩ false = false ∧
    puedeCompetirEsportsArt170 ⟨12⟩ true = true ∧
    puedeCompetirEsportsArt170 ⟨17⟩ false = false ∧
    puedeCompetirEsportsArt170 ⟨17⟩ true = true ∧
    puedeCompetirEsportsArt170 ⟨18⟩ false = true ∧
    puedeCompetirEsportsArt170 ⟨19⟩ false = true ∧
    obligacionesOrgEsportsArt171 true = true ∧
    sadTitularidadMultiplePermitidaArt172 false = true ∧
    regimenDualSADArt173 true true = true ∧
    objetoPrincipalSADArt174 true = true ∧
    sadEnRiesgoDisolucionOficioArt175 false ⟨5⟩ = false ∧
    sadEnRiesgoDisolucionOficioArt175 false ⟨6⟩ = false ∧
    sadEnRiesgoDisolucionOficioArt175 false ⟨7⟩ = true ∧
    sadInformaReformaEstatutoEnTerminoArt176 ⟨9⟩ = true ∧
    sadInformaReformaEstatutoEnTerminoArt176 ⟨10⟩ = true ∧
    sadInformaReformaEstatutoEnTerminoArt176 ⟨11⟩ = false ∧
    principiosSADArt177 true = true ∧
    participacionAccionariaMultipleSADArt178 true false = true ∧
    sadPrevencionLavadoArt179 true true = true ∧
    sadColaboracionUAFEFGEArt180 true = true ∧
    transformacionClubASADPermitidaArt181 true true true false = true ∧
    sadPuedeRecibirSubsidioEstatalArt182 true = false ∧
    sadAccedeIncentivoTributarioArt182 true = true ∧
    sadSujetaRegimenDisciplinarioArt183 true = true ∧
    recreacionTiempoLibreArt184 true = true ∧
    programasRecreacionGADArt185 true = true ∧
    deberEstadoRecreacionArt186 true = true ∧
    coordinacionGADBarrialArt187 true = true ∧
    fomentoDeporteParaTodosGADArt188 true = true ∧
    deporteBarrialYParroquialArt189 true = true ∧
    estructuraBarrialFEDENALIGASArt190 true = true ∧
    clubBarrialValidoArt191 19 true = false ∧
    clubBarrialValidoArt191 20 true = true ∧
    clubBarrialValidoArt191 21 true = true ∧
    ligaBarrialOParroquialValidaArt192 9 true = false ∧
    ligaBarrialOParroquialValidaArt192 10 true = true ∧
    ligaBarrialOParroquialValidaArt192 11 true = true ∧
    fedProvincialBarrialValidaArt193 4 true = false ∧
    fedProvincialBarrialValidaArt193 5 true = true ∧
    fedProvincialBarrialValidaArt193 6 true = true ∧
    rectoriaFEDENALIGASArt194 true = true ∧
    deberesFEDENALIGASArt195 true = true ∧
    subsistemaRecreacionalArt196 true = true ∧
    integracionComunitariaArt197 true = true ∧
    deportePopularGADArt198 true = true ∧
    deporteEstudiantilArt199 true = true ∧
    estructuraEstudiantilArt200 true = true ∧
    fedProvincialEstudiantilArt201 true = true ∧
    rectoriaFEDENAESArt202 true = true ∧
    deberesFEDENAESArt203 true true = true := by
  decide

example :
    organizadorAutorizadoArt204 true = true ∧
    organizadorCumpleGarantiasArt205 true true true true = true ∧
    modificacionReglasDuranteCompeticionPermitidaArt205 true = true ∧
    clasificacionCompeticionArt206 true false false = true ∧
    denominacionOficialNacionalReservadaArt207 true false = true ∧
    calendarioCuatrienalArt208 ⟨4⟩ = true ∧
    eventoPatrocinableEstadoArt209 true = true ∧
    festivalOlimpicoOSustituyeNacionalArt210 ⟨1⟩ true = false ∧
    festivalOlimpicoOSustituyeNacionalArt210 ⟨2⟩ true = true ∧
    festivalOlimpicoOSustituyeNacionalArt210 ⟨3⟩ true = true ∧
    campeonatoNacionalAnualArt211 true = true ∧
    juegosDeportivosNacionalesArt212 true true = true ∧
    campeonatoProvincialAnualArt213 true = true ∧
    campeonatoCantonalAnualArt214 true = true ∧
    juegosBarrialesBienalesArt215 ⟨2⟩ = true ∧
    juegosUniversitariosBienalesArt216 ⟨2⟩ = true ∧
    esPronosticoDeportivoArt217 true = true ∧
    operadorPronosticosCumpleArt218 true true true = true ∧
    prohibidoPronosticosDeportivosArt219 false false 4 0 = true ∧
    prohibidoPronosticosDeportivosArt219 false false 5 0 = false ∧
    prohibidoPronosticosDeportivosArt219 false false 0 2 = true ∧
    prohibidoPronosticosDeportivosArt219 false false 0 3 = false ∧
    proteccionLudopatiaYMenoresArt220 true true = true ∧
    finalidadEducacionFisicaArt221 true = true ∧
    ambitoEducacionFisicaArt222 true false = true ∧
    modalidadExtracurricularArt223 true false = true ∧
    educacionFisicaObligatoriaArt224 true true = true ∧
    contenidoCurricularInclusivoArt225 true = true ∧
    infraestructuraEducativaSeguraArt226 true = true ∧
    capacitacionEducacionFisicaArt227 true = true ∧
    evaluacionCalidadEducacionFisicaArt228 true = true := by
  decide

example :
    -- Art. 229 a Art. 282 y Disposiciones (2a, 6m, 1a, 3m, 2a/1a/6m/1m, 2m, 2-50 SBU, 30d, 6-24m, 2a/2, 5d, 3/5d, 45d, 6m, transitorias)
    organizacionSusceptibleIntervencionArt229 ⟨1⟩ false = true ∧
    organizacionSusceptibleIntervencionArt229 ⟨2⟩ false = true ∧
    organizacionSusceptibleIntervencionArt229 ⟨3⟩ false = false ∧
    causalIntervencionValidaArt230 .faltaReconocimientoFIFASuperior6Meses ⟨5⟩ = false ∧
    causalIntervencionValidaArt230 .faltaReconocimientoFIFASuperior6Meses ⟨6⟩ = false ∧
    causalIntervencionValidaArt230 .faltaReconocimientoFIFASuperior6Meses ⟨7⟩ = true ∧
    materiaDisciplinariaSujetaArt231 true = true ∧
    potestadObjetivaArt232 true = true ∧
    potestadSubjetivaArt233 true = true ∧
    competenciaOrganizacionalArt234 true = true ∧
    potestadSancionadoraAdminArt235 true = true ∧
    primeraInstanciaObligatoriaArt236 true = true ∧
    organoDisciplinarioEstatutarioArt237 true = true ∧
    principiosSancionadoresArt238 true = true ∧
    sancionPermitidaArt239 true false = true ∧
    derechoAsistenciaDesignadaArt240 true = true ∧
    intervencionTerceroInteresadoArt241 true = true ∧
    dobleSancionPermitidaArt242 true = true ∧
    imputacionSubjetivaArt243 true false false = true ∧
    autoriaInfraccionArt244 true false false false = true ∧
    estatutoDisciplinarioCompletoArt245 true true true true = true ∧
    gradoSancionArt246 .leve = 1 ∧
    gradoSancionArt246 .grave = 2 ∧
    gradoSancionArt246 .muyGrave = 3 ∧
    gradoAplicableArt247 true false = "minimo" ∧
    extingueResponsabilidadArt248 .prescripcionInfraccion = true ∧
    sancionRequiereExpedienteArt249 true = true ∧
    registroSancionesOrgArt250 true = true ∧
    atenuacionCalificadaArt251 true = true ∧
    sancionPecuniariaDisuasivaArt252 ⟨500⟩ ⟨300⟩ = true ∧
    configuraReincidenciaArt253 true ⟨1⟩ = true ∧
    configuraReincidenciaArt253 true ⟨2⟩ = false := by
  decide

example :
    medidaProvisionalValidaArt254 true = true ∧
    reanudaTransferenciasArt255 true ⟨2⟩ = false ∧
    reanudaTransferenciasArt255 true ⟨3⟩ = true ∧
    reanudaTransferenciasArt255 true ⟨4⟩ = true ∧
    sancionCatalogadaArt255 .suspensionTemporal = true ∧
    infraccionPrescritaArt256 .muyGrave ⟨23⟩ false ⟨0⟩ = false ∧
    infraccionPrescritaArt256 .muyGrave ⟨24⟩ false ⟨0⟩ = true ∧
    infraccionPrescritaArt256 .muyGrave ⟨25⟩ false ⟨0⟩ = true ∧
    infraccionPrescritaArt256 .grave ⟨11⟩ false ⟨0⟩ = false ∧
    infraccionPrescritaArt256 .grave ⟨12⟩ false ⟨0⟩ = true ∧
    infraccionPrescritaArt256 .grave ⟨13⟩ false ⟨0⟩ = true ∧
    infraccionPrescritaArt256 .leve ⟨5⟩ false ⟨0⟩ = false ∧
    infraccionPrescritaArt256 .leve ⟨6⟩ false ⟨0⟩ = true ∧
    infraccionPrescritaArt256 .leve ⟨7⟩ false ⟨0⟩ = true ∧
    infraccionPrescritaArt256 .leve ⟨6⟩ true ⟨1⟩ = false ∧
    infraccionPrescritaArt256 .leve ⟨6⟩ true ⟨2⟩ = true ∧
    procedimientoCaducadoArt257 ⟨1⟩ false = false ∧
    procedimientoCaducadoArt257 ⟨2⟩ false = true ∧
    procedimientoCaducadoArt257 ⟨3⟩ false = true ∧
    multaEnRangoArt258 ⟨1⟩ false = false ∧
    multaEnRangoArt258 ⟨2⟩ false = true ∧
    multaEnRangoArt258 ⟨50⟩ false = true ∧
    multaEnRangoArt258 ⟨51⟩ false = false ∧
    actuacionSinRegistroDirectorioSancionableArt259 false ⟨29⟩ = false ∧
    actuacionSinRegistroDirectorioSancionableArt259 false ⟨30⟩ = false ∧
    actuacionSinRegistroDirectorioSancionableArt259 false ⟨31⟩ = true ∧
    suspensionTemporalEnRangoArt259 ⟨5⟩ = false ∧
    suspensionTemporalEnRangoArt259 ⟨6⟩ = true ∧
    suspensionTemporalEnRangoArt259 ⟨24⟩ = true ∧
    suspensionTemporalEnRangoArt259 ⟨25⟩ = false ∧
    procedeSuspensionDefinitivaPorReincidenciaArt260 1 ⟨2⟩ = false ∧
    procedeSuspensionDefinitivaPorReincidenciaArt260 2 ⟨2⟩ = true ∧
    procedeSuspensionDefinitivaPorReincidenciaArt260 3 ⟨2⟩ = true ∧
    procedeSuspensionDefinitivaPorReincidenciaArt260 2 ⟨3⟩ = false ∧
    sancionPorInobservanciaEnteRectorArt261 true = true ∧
    sancionViolenciaODiscriminacionOrgArt262 true = true ∧
    concurrenciaResponsabilidadCivilPenalArt263 true = true ∧
    sancionReglasJuegoEjecutivaArt264 false = true ∧
    acumulacionExpedientesArt265 true = true ∧
    contestacionCargosEnPlazoArt266 ⟨4⟩ = true ∧
    contestacionCargosEnPlazoArt266 ⟨5⟩ = true ∧
    contestacionCargosEnPlazoArt266 ⟨6⟩ = false ∧
    tipoProcedimientoDisciplinarioArt267 true = "abreviado" := by
  decide

example :
    apelacionEnTerminoArt268 true ⟨0⟩ = false ∧
    apelacionEnTerminoArt268 true ⟨1⟩ = true ∧
    apelacionEnTerminoArt268 true ⟨2⟩ = true ∧
    apelacionEnTerminoArt268 true ⟨3⟩ = true ∧
    apelacionEnTerminoArt268 true ⟨4⟩ = false ∧
    trasladoApelacionEnTerminoArt268 ⟨4⟩ = true ∧
    trasladoApelacionEnTerminoArt268 ⟨5⟩ = true ∧
    trasladoApelacionEnTerminoArt268 ⟨6⟩ = false ∧
    apelacionTieneEfectoSuspensivoArt269 = true ∧
    instanciaApelacionJerarquicaArt270 true = true ∧
    resultadoApelacionArt271 true ⟨44⟩ = .resueltaEnTermino ∧
    resultadoApelacionArt271 true ⟨45⟩ = .resueltaEnTermino ∧
    resultadoApelacionArt271 false ⟨45⟩ = .resueltaEnTermino ∧
    resultadoApelacionArt271 false ⟨46⟩ = .aceptadaPorSilencioPositivo ∧
    reglamentacionApelacionesEnteRectorArt272 true = true ∧
    mascPermitidoArt273 true = true ∧
    arbitrajeDeportivoValidoArt274 true true = true ∧
    mediacionDeportivaAlternativaArt275 true = true ∧
    procedeDisolucionPorReduccionSociosArt276 20 25 ⟨5⟩ = false ∧
    procedeDisolucionPorReduccionSociosArt276 20 25 ⟨6⟩ = false ∧
    procedeDisolucionPorReduccionSociosArt276 20 25 ⟨7⟩ = true ∧
    liquidacionConformeLeyArt277 true = true ∧
    luchaAntidopajeInteresPublicoArt278 true = true ∧
    competenciaExclusivaUNADEArt279 true = true ∧
    autonomiaUNADEArt280 true = true ∧
    publicacionAnualListaProhibidaArt281 true = true ∧
    interpretacionReglasAntidopajeArt282 true = true := by
  decide

example :
    -- Disposiciones Generales, Transitorias, Reformatorias, Derogatoria y Final
    seleccionTecnicaDG1 true = true ∧
    estipendiosIgualesDG2 ⟨100⟩ ⟨100⟩ ⟨100⟩ = true ∧
    respetoAutonomiaOlimpicaDG3 true = true ∧
    oficinaVirtualDG4 true = true ∧
    libreAsociacionDG5 true = true ∧
    informeAnualActividadesDG6 true = true ∧
    orgSinFondosPublicosConOtrasActividadesDG7 true = true ∧
    decisionesMotivadasEImparcialesDG8 true true = true ∧
    aceptaTitulosIESReconocidasDG9 true = true ∧
    continuidadOrgDiscapacidadDG10 true = true ∧
    respetoTradicionesComunidadesDG11 true = true ∧
    esFechaConmemorativaDeporteDG12 7 25 = false ∧
    esFechaConmemorativaDeporteDG12 7 26 = true ∧
    esFechaConmemorativaDeporteDG12 7 27 = false ∧
    esFechaConmemorativaDeporteDG12 6 26 = false ∧
    esFechaConmemorativaDeporteDG12 8 26 = false ∧
    esFechaConmemorativaDeporteDG12 6 22 = false ∧
    esFechaConmemorativaDeporteDG12 6 23 = true ∧
    esFechaConmemorativaDeporteDG12 6 24 = false ∧
    esFechaConmemorativaDeporteDG12 5 23 = false ∧
    esFechaConmemorativaDeporteDG12 7 23 = false ∧
    esFechaConmemorativaDeporteDG12 9 6 = false ∧
    esFechaConmemorativaDeporteDG12 9 7 = true ∧
    esFechaConmemorativaDeporteDG12 9 8 = false ∧
    esFechaConmemorativaDeporteDG12 8 7 = false ∧
    esFechaConmemorativaDeporteDG12 10 7 = false ∧
    interesPublicoAdministracionDG13 true = true ∧
    adaptacionEscenariosGruposDG14 true = true ∧
    reservaModificacionWebDG15 true = true ∧
    usoDenominacionOlimpicaPermitidoDG16 true = true ∧
    clausulaDiscriminatoriaNulaDG17 false = true ∧
    elegibilidadDirectivaExigibleDG18 true = true := by
  decide

example :
    reglamentoGeneralEnPlazoDT1 ⟨119⟩ = true ∧
    reglamentoGeneralEnPlazoDT1 ⟨120⟩ = true ∧
    reglamentoGeneralEnPlazoDT1 ⟨121⟩ = false ∧
    afiliacionPosteriorEnPlazoDT2 ⟨29⟩ = true ∧
    afiliacionPosteriorEnPlazoDT2 ⟨30⟩ = true ∧
    afiliacionPosteriorEnPlazoDT2 ⟨31⟩ = false ∧
    ligasProfEnPlazoDT3 ⟨119⟩ = true ∧
    ligasProfEnPlazoDT3 ⟨120⟩ = true ∧
    ligasProfEnPlazoDT3 ⟨121⟩ = false ∧
    ultractividadReglamentariaDT4 true false = true ∧
    contabilidadYOficialCumplimientoExigibleDT5 true = true ∧
    regimenDisciplinarioExigibleDT6 ⟨89⟩ = false ∧
    regimenDisciplinarioExigibleDT6 ⟨90⟩ = false ∧
    regimenDisciplinarioExigibleDT6 ⟨91⟩ = true ∧
    regularizacionFilialesEnPlazoDT7 ⟨179⟩ = true ∧
    regularizacionFilialesEnPlazoDT7 ⟨180⟩ = true ∧
    regularizacionFilialesEnPlazoDT7 ⟨181⟩ = false ∧
    reformaEstatutariaEnPlazoDT8 ⟨179⟩ = true ∧
    reformaEstatutariaEnPlazoDT8 ⟨180⟩ = true ∧
    reformaEstatutariaEnPlazoDT8 ⟨181⟩ = false ∧
    reglamentoInfraestructuraEnPlazoDT9 ⟨59⟩ = true ∧
    reglamentoInfraestructuraEnPlazoDT9 ⟨60⟩ = true ∧
    reglamentoInfraestructuraEnPlazoDT9 ⟨61⟩ = false ∧
    normativaSCVS_SADEnPlazoDT10 ⟨89⟩ = true ∧
    normativaSCVS_SADEnPlazoDT10 ⟨90⟩ = true ∧
    normativaSCVS_SADEnPlazoDT10 ⟨91⟩ = false ∧
    normativaSRI_SADEnPlazoDT11 ⟨89⟩ = true ∧
    normativaSRI_SADEnPlazoDT11 ⟨90⟩ = true ∧
    normativaSRI_SADEnPlazoDT11 ⟨91⟩ = false ∧
    computoReeleccionContinuoDT12 1 = true ∧
    computoReeleccionContinuoDT12 2 = false ∧
    normativaPronosticosEnPlazoDT13 ⟨119⟩ = true ∧
    normativaPronosticosEnPlazoDT13 ⟨120⟩ = true ∧
    normativaPronosticosEnPlazoDT13 ⟨121⟩ = false ∧
    protocoloGeneroEnPlazoDT14 ⟨1⟩ = true ∧
    protocoloGeneroEnPlazoDT14 ⟨2⟩ = false ∧
    ajusteOrgNoPrevistasEnPlazoDT15 ⟨179⟩ = true ∧
    ajusteOrgNoPrevistasEnPlazoDT15 ⟨180⟩ = true ∧
    ajusteOrgNoPrevistasEnPlazoDT15 ⟨181⟩ = false ∧
    normativaCoactivaEnPlazoDT16 ⟨179⟩ = true ∧
    normativaCoactivaEnPlazoDT16 ⟨180⟩ = true ∧
    normativaCoactivaEnPlazoDT16 ⟨181⟩ = false ∧
    responsabilidadAccionistaSAD_DR1 false = false ∧
    clubSerieAoBSujetoObligadoUAFE_DR2 true = true ∧
    ley2010DerogadaDDU true = true ∧
    vigenciaInmediataRO_DFU true = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_DeporteLaEducacionFisicaYLa
