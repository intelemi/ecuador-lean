import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_Salud

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Salud**
(R.O. Suplemento 423, 22-12-2006; 275/275 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 275 unidades oficiales:
  - Título Preliminar (Arts. 1–9): derecho universal a la salud, rectoría del MSP, derechos (consentimiento informado con excepciones de emergencia/riesgo vital) y deberes.
  - Libro I (Arts. 10–94): lactancia materna (6 meses / 2 años), salud sexual y reproductiva (Art. 29 remisión Art. 150 COIP), prohibición de alcohol (< 18 años), vacunación (48 h al Banco Nacional de Vacunas), enfermedades catastróficas/raras (Arts. 69-innum-1..5), sangre segura, trasplantes, manejo de cadáveres (72 h insepulto, 30 días donación a facultades) y necropsias (4.º consanguinidad / 2.º afinidad).
  - Disposiciones Comunes / Ambiente y Control Sanitario (Arts. 95–179): agua, desechos, radiaciones, salud laboral, fauna nociva, permiso anual (1 año), notificación vs. registro sanitario (vigencia mínima 5 años), cancelación por inactividad (1 año), fijación de precios FOB y descuento mínimo del 15 % al sector público, farmacias (mínimo 12 h diarias), canje por caducidad (aviso 60 días antes).
  - Libro IV y V (Arts. 180–215): servicios de salud, emergencias sin pago previo, año de salud rural (1 año), infracciones profesionales (Art. 202), genética humana y bioética.
  - Libro VI (Arts. 216–259): jurisdicción y competencia (Comisario ≥ 3 años ejercicio), procedimiento (3 boletas, 6 días prueba, 5 días resolución, 3 días apelación, 8 días segunda instancia), reincidencia (doble del máximo), infracciones y multas (1, 5, 10, 20, 100 SBU; 5 años suspensión Art. 255), definiciones legales (Art. 259).
  - Disposiciones Generales (7 incl. 1-A) y Transitorias (4 incl. reforma enfermedades raras: lista cada 2 años, normativa 180 días; reglamento 90 días).
-/

namespace LeyesEc.Fase7B.NivelB.LO_Salud

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (275/275 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-salud"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 275
  , fechaVigenciaDesde := 20061222
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"
  , "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40"
  , "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50"
  , "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60"
  , "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-69-innum-1"
  , "art-69-innum-2", "art-69-innum-3", "art-69-innum-4", "art-69-innum-5", "art-70", "art-71", "art-72", "art-73", "art-74", "art-75"
  , "art-76", "art-77", "art-78", "art-79", "art-80", "art-81", "art-82", "art-83", "art-84", "art-85"
  , "art-86", "art-87", "art-88", "art-89", "art-90", "art-91", "art-92", "art-93", "art-94", "art-95"
  , "art-96", "art-97", "art-98", "art-99", "art-100", "art-101", "art-102", "art-103", "art-104", "art-105"
  , "art-106", "art-107", "art-108", "art-109", "art-110", "art-111", "art-112", "art-113", "art-114", "art-115"
  , "art-116", "art-117", "art-118", "art-119", "art-120", "art-121", "art-122", "art-123", "art-124", "art-125"
  , "art-126", "art-127", "art-128", "art-129", "art-130", "art-131", "art-132", "art-133", "art-134", "art-135"
  , "art-136", "art-137", "art-138", "art-139", "art-140", "art-141", "art-142", "art-143", "art-144", "art-145"
  , "art-146", "art-147", "art-148", "art-149", "art-150", "art-151", "art-152", "art-153", "art-154", "art-155"
  , "art-156", "art-157", "art-158", "art-159", "art-160", "art-161", "art-162", "art-163", "art-164", "art-165"
  , "art-166", "art-167", "art-168", "art-169", "art-170", "art-171", "art-172", "art-173", "art-174", "art-175"
  , "art-176", "art-177", "art-178", "art-179", "art-180", "art-181", "art-182", "art-183", "art-184", "art-185"
  , "art-186", "art-187", "art-188", "art-189", "art-190", "art-191", "art-192", "art-193", "art-194", "art-195"
  , "art-196", "art-197", "art-198", "art-199", "art-200", "art-201", "art-202", "art-203", "art-204", "art-205"
  , "art-206", "art-207", "art-208", "art-209", "art-210", "art-211", "art-212", "art-213", "art-214", "art-215"
  , "art-216", "art-217", "art-218", "art-219", "art-220", "art-221", "art-222", "art-223", "art-224", "art-225"
  , "art-226", "art-227", "art-228", "art-229", "art-230", "art-231", "art-232", "art-233", "art-234", "art-235"
  , "art-236", "art-237", "art-238", "art-239", "art-240", "art-241", "art-242", "art-243", "art-244", "art-245"
  , "art-246", "art-247", "art-248", "art-249", "art-250", "art-251", "art-252", "art-253", "art-254", "art-255"
  , "art-256", "art-257", "art-258", "art-259"
  , "disposicion-general-primera", "disposicion-general-primera-a", "disposicion-general-segunda"
  , "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta"
  , "disposicion-general-sexta", "disposicion-transitoria-unica", "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico sanitario
-- ============================================================================

inductive AutoridadSanitaria where
  | ministroSaludPublica
  | directorGeneralSalud
  | directorProvincialSalud
  | comisarioSalud
  | municipio
  | autoridadAmbientalNacional
  | consejoFijacionPrecios
  | mies
  deriving DecidableEq, Repr, BEq

inductive AmbitoCompetenciaSalud where
  | nacional
  | provincial
  | cantonal
  deriving DecidableEq, Repr, BEq

inductive SituacionAtencion where
  | ordinaria
  | urgencia
  | emergencia
  | riesgoVitalInminente
  | riesgoSaludPublica
  | mandatoExpresoLey
  deriving DecidableEq, Repr, BEq

inductive TipoLugarAlcohol where
  | domicilioOPrivadoAutorizado
  | actoAutorizado
  | establecimientoEducativo
  | servicioSalud
  | expendioMedicamentos
  | institucionPublica
  | lugarTrabajo
  | transporteColectivo
  | cineOTeatro
  deriving DecidableEq, Repr, BEq

inductive ProductoControlSanitario where
  | alimentoProcesado
  | aditivoAlimentario
  | cosmetico
  | productoHigienico
  | productoNutraceutico
  | productoHomeopatico
  | plaguicidaDomesticoOIndustrial
  | medicamentoGeneral
  | productoBiologico
  | productoNaturalMedicinal
  | productoDental
  | dispositivoMedico
  | reactivoBioquimico
  deriving DecidableEq, Repr, BEq

inductive RegimenHabilitacionProducto where
  | notificacionSanitaria
  | registroSanitario
  | exentoPorCertificadoBPM
  deriving DecidableEq, Repr, BEq

inductive MotivoImportacionSinRegistroArt144 where
  | ninguno
  | emergenciaSanitaria
  | tratamientoEspecializadoNoDisponible
  | enfermedadCatastroficaRaraOHuerfana
  | investigacionClinicaHumana
  | abastecimientoPublicoOrgInternacional
  | donacionAceptadaASN
  | homologacionArt135
  | materiaPrimaJustificadaArt136
  | biologicoFondoRotatorioArt55
  deriving DecidableEq, Repr, BEq

inductive ProfesionalPrescriptor where
  | medico
  | odontologo
  | obstetriz
  | otroProfesionalSalud
  deriving DecidableEq, Repr, BEq

inductive TipoEstablecimientoFarmaceutico where
  | laboratorioFarmaceutico
  | casaRepresentacion
  | distribuidoraFarmaceutica
  | farmacia
  | botiquinRural
  deriving DecidableEq, Repr, BEq

inductive NivelUnidadSalud where
  | primerNivel
  | segundoNivelUrbano
  | tercerNivelUrbano
  | unidadRuralOUrbanoMarginal
  deriving DecidableEq, Repr, BEq

inductive ModalidadPruebaGeneticaArt210 where
  | trasplantes
  | estudiosMutacionales
  | ligamientoGenetico
  | predictivaEnfermedadGenetica
  | deteccionPredisposicion
  | finesTerapeuticos
  | otrosFinesSaludGenetica
  | discriminacionOComercial
  deriving DecidableEq, Repr, BEq

inductive CausalInfraccionProfesionalArt202 where
  | inobservancia
  | impericia
  | imprudencia
  | negligencia
  deriving DecidableEq, Repr, BEq

inductive ArticuloSancionado where
  | art241 | art242 | art243 | art244 | art245
  | art246 | art247 | art248 | art249 | art250
  | art251 | art252 | art253 | art254 | art255 | art256
  deriving DecidableEq, Repr, BEq

inductive ModalidadClausura where
  | ninguna
  | temporalODefinitiva
  | definitivaObligatoria
  deriving DecidableEq, Repr, BEq

structure ResultadoSancionSalud where
  multaSBU : SBU
  clausura : ModalidadClausura
  decomiso : Bool
  suspensionProfesional : Bool
  suspensionProfesionalAnios : Anios
  deriving DecidableEq, Repr, BEq

inductive TipoEnfermedadArt259 where
  | catastrofica
  | raraOHuerfana
  | transmisibleNotificacion
  | noTransmisibleCronica
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt15RiesgoReclutamiento : FormalisationBoundary :=
  { unidadId := "art-15"
  , conceptoIndeterminado :=
      "Valoración clínica y psicosocial del riesgo de reclutamiento, uso o utilización de NNA e interés superior del niño"
  , motivoAbstencion :=
      "La determinación clínica/psicosocial del riesgo y del interés superior exige evaluación pericial e interdisciplinaria caso a caso según protocolo ministerial."
  , autoridadInterprete :=
      "Personal de la Autoridad Sanitaria Nacional y órganos de protección integral"
  }

def fronteraArt139RequisitosIndispensables : FormalisationBoundary :=
  { unidadId := "art-139"
  , conceptoIndeterminado :=
      "Requisitos indispensables y proporcionales para salvaguardar la salud pública en modificaciones sanitarias"
  , motivoAbstencion :=
      "La proporcionalidad técnica de requisitos ante cambios de formulación o empaque depende de la naturaleza sanitaria específica del producto."
  , autoridadInterprete :=
      "Entidad competente de la Autoridad Sanitaria Nacional (ARCSA)"
  }

def fronteraArt182TarifasPrepagada : FormalisationBoundary :=
  { unidadId := "art-182"
  , conceptoIndeterminado :=
      "Aprobación técnica de tarifas de servicios de salud y planes de medicina prepagada"
  , motivoAbstencion :=
      "Los topes y estructuras tarifarias se fijan reglamentariamente según tipología, complejidad y costos actuariales."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional (Ministerio de Salud Pública)"
  }

def fronteraArt202LexArtis : FormalisationBoundary :=
  { unidadId := "art-202"
  , conceptoIndeterminado :=
      "Diligencia exigible y falta total o parcial de conocimientos técnicos en impericia, imprudencia y negligencia"
  , motivoAbstencion :=
      "El contraste con la lex artis médica requiere peritaje técnico-científico específico según la especialidad y circunstancias clínicas."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional / Juez competente"
  }

def fronteraArt259EnfermedadRara : FormalisationBoundary :=
  { unidadId := "art-259"
  , conceptoIndeterminado :=
      "Baja prevalencia, alta complejidad y umbral económico mensual fijado por Acuerdo Ministerial"
  , motivoAbstencion :=
      "La inclusión en el listado de enfermedades raras/huérfanas y el umbral monetario de enfermedad catastrófica se actualizan mediante Acuerdo Ministerial."
  , autoridadInterprete :=
      "Ministerio de Salud Pública"
  }

-- ============================================================================
-- 4. Funciones ejecutables y constantes cableadas (0 constantes muertas)
-- ============================================================================

-- Título Preliminar (Arts. 2–9)
def sujetoSistemaNacionalSaludArt2 (integraSNS : Bool) : Bool :=
  integraSNS

def definicionSaludArt3 (bienestarFisico bienestarMental bienestarSocial : Bool) : Bool :=
  bienestarFisico && bienestarMental && bienestarSocial

def autoridadRectoraSaludArt4 (a : AutoridadSanitaria) : Bool :=
  match a with
  | .ministroSaludPublica => true
  | _ => false

def orientacionRecursosSaludArt5 (destinadoAPoliticasPlanesYProyectos : Bool) : Bool :=
  destinadoAPoliticasPlanesYProyectos

def competenciaMSP_Art6 (a : AutoridadSanitaria) (enDesconcentracion : Bool) : Bool :=
  autoridadRectoraSaludArt4 a || enDesconcentracion

def requiereConsentimientoPrevioArt7 (sit : SituacionAtencion) (esEnsayoInvestigacion : Bool) : Bool :=
  match sit with
  | .urgencia => false
  | .emergencia => false
  | .riesgoVitalInminente => false
  | .riesgoSaludPublica => !esEnsayoInvestigacion
  | .mandatoExpresoLey => !esEnsayoInvestigacion
  | .ordinaria => true

def cumpleDeberesSaludArt8 (cumplePrevencion reportaNotificacionObligatoria sigueTratamiento : Bool) : Bool :=
  cumplePrevencion && reportaNotificacionObligatoria && sigueTratamiento

def responsabilidadEstadoMedicamentosArt9 (esMedicamentoEsencialOTransmisible : Bool) (sinCosto : Bool) : Bool :=
  !esMedicamentoEsencialOTransmisible || sinCosto

-- Libro I: Promoción, Nutrición y Lactancia (Arts. 10–19)
def frecuenciaTrimestralComunicacionMesesArt12 : Meses := ⟨3⟩

def produccionComunicacionEnPlazoArt12 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ frecuenciaTrimestralComunicacionMesesArt12.valor)

def mesesLactanciaExclusivaArt17 : Meses := ⟨6⟩
def aniosProlongacionLactanciaArt17 : Anios := ⟨2⟩

def etapaLactanciaExclusivaArt17 (edadMeses : Meses) : Bool :=
  decide (edadMeses.valor ≤ mesesLactanciaExclusivaArt17.valor)

def etapaProlongacionLactanciaArt17 (edadAnios : Anios) : Bool :=
  decide (edadAnios.valor ≤ aniosProlongacionLactanciaArt17.valor)

def requiereSustitutivoLacteoVIHArt17 (madreConVIH : Bool) (accesoSeguro : Bool) : Bool :=
  madreConVIH && accesoSeguro

def salYodadaAptaConsumoArt19 (yodadaConformeNorma : Bool) : Bool :=
  yodadaConformeNorma

-- Salud Sexual y Reproductiva, Violencia, Accidentes y Desastres (Arts. 20–37)
def atencionPrioritariaSinPagoArt22 (esIVEViolacionOEmergenciaObstetrica : Bool) (exigeCompromisoOTramite : Bool) : Bool :=
  esIVEViolacionOEmergenciaObstetrica && !exigeCompromisoOTramite

def anticonceptivoImportadoAptoArt24 (regNacional regPaisOrigen controlCalidad : Bool) : Bool :=
  regNacional && regPaisOrigen && controlCalidad

def practicaTradicionalPermitidaArt25 (comprometeVidaOIntegridad : Bool) : Bool :=
  !comprometeVidaOIntegridad

def interrupcionEmbarazoPermitidaArt29 (causalArt150COIP abortoEnCursoDiagnosticado : Bool) : Bool :=
  causalArt150COIP || abortoEnCursoDiagnosticado

def atencionViolenciaSexualCompletaArt32
    (anticoncepcionEmergencia profilaxisVIHHBV consentimientoEscrito infoIVE : Bool) : Bool :=
  anticoncepcionEmergencia && profilaxisVIHHBV && consentimientoEscrito && infoIVE

def institucionCumplePlanDesastresArt37 (tienePlanEmergenciasMitigacion : Bool) : Bool :=
  tienePlanEmergenciasMitigacion

-- Tabaco, Alcohol y Psicotrópicos (Arts. 39–51; Arts. 40–43 derogados)
def tabacaleraExtranjeraHabilitadaArt45 (tieneRepresentantePlenosPoderes : Bool) : Bool :=
  tieneRepresentantePlenosPoderes

def edadMinimaAlcoholArt47 : Anios := ⟨18⟩

def entregaAlcoholPermitidaArt47 (edadReceptor : Anios) (lugar : TipoLugarAlcohol) : Bool :=
  decide (edadMinimaAlcoholArt47.valor ≤ edadReceptor.valor) &&
  match lugar with
  | .establecimientoEducativo => false
  | .servicioSalud => false
  | .expendioMedicamentos => false
  | _ => true

def publicidadAlcoholLicitaArt48 (vinculaSalud vinculaDeporte mujerSimboloSexual : Bool) : Bool :=
  !(vinculaSalud || vinculaDeporte || mujerSimboloSexual)

def envaseAlcoholConformeArt49 (advertenciaClaraVisible : Bool) : Bool :=
  advertenciaClaraVisible

def consumoAlcoholPermitidoArt50 (lugar : TipoLugarAlcohol) (actoAutorizado : Bool) : Bool :=
  match lugar with
  | .domicilioOPrivadoAutorizado => true
  | .actoAutorizado => actoAutorizado
  | _ => actoAutorizado

def psicotropicoEstupefacienteLicitoArt51 (usoTerapeutico prescripcionMedica : Bool) : Bool :=
  usoTerapeutico && prescripcionMedica

-- Inmunizaciones (Arts. 52–60)
def biologicoImportadoAptoArt55
    (porFondoRotatorioOConvenioGobierno regNacional regPaisOrigen calidadComprobada : Bool) : Bool :=
  calidadComprobada &&
  if porFondoRotatorioOConvenioGobierno then regPaisOrigen else regNacional

def plazoMaximoBancoVacunasArt57 : Horas := ⟨48⟩

def ingresoBancoVacunasEnPlazoArt57 (horasDesdeArribo : Horas) (mantieneCadenaFrio : Bool) : Bool :=
  mantieneCadenaFrio && decide (horasDesdeArribo.valor ≤ plazoMaximoBancoVacunasArt57.valor)

def vacunacionGratuitaAutorizadaArt58_60
    (suministradoPorASN cobroAlUsuario reporteObligatorio autorizadoASN : Bool) : Bool :=
  autorizadoASN && reporteObligatorio && (!suministradoPorASN || !cobroAlUsuario)

-- Enfermedades Transmisibles, VIH, Crónicas y Raras/Catastróficas (Arts. 61–69-innum-5)
def notificacionEpidemiologicaValidaArt61 (oportuna mantieneConfidencialidad : Bool) : Bool :=
  oportuna && mantieneConfidencialidad

def atencionVIHGarantizadaArt67 (antiretroviralesOportunistas reactivosDiagnostico : Bool) : Bool :=
  antiretroviralesOportunistas && reactivosDiagnostico

def coberturaSegurosEnfermedadRaraValidaArt69_2c
    (aparecimientoPosterior niegaCobertura : Bool) : Bool :=
  !(aparecimientoPosterior && niegaCobertura)

def atencionEnfermedadRaraPrioritariaArt69_1_5
    (dobleVulnerabilidad provisionGratuitaInsumos : Bool) : Bool :=
  dobleVulnerabilidad && provisionGratuitaInsumos

-- Sangre, Componentes, Trasplantes y Cadáveres (Arts. 70–94; Arts. 82–83 derogados)
def provisionSangreObligatoriaArt70 (riesgoInminenteVida capacidadPago : Bool) : Bool :=
  riesgoInminenteVida || capacidadPago

def cobroSangreLicitoArt74 (cobraLucroPublicidad soloGastosOperacion : Bool) : Bool :=
  !cobraLucroPublicidad && soloGastosOperacion

def pruebasSangreCompletasArt75 (grupoFactor anticuerposIrregulares serologiaInfecciones : Bool) : Bool :=
  grupoFactor && anticuerposIrregulares && serologiaInfecciones

def transfusionLicitaArt76_78
    (prescripcionMedica consentimientoReceptorEscrito emergenciaUrgencia consentimientoDonanteEscrito : Bool) : Bool :=
  prescripcionMedica && consentimientoDonanteEscrito && (consentimientoReceptorEscrito || emergenciaUrgencia)

def exportacionSangrePermitidaArt79_80
    (esPlasmaParaFraccionamiento retornoDerivadosPais donacionEmergenciaHumanitaria : Bool) : Bool :=
  (esPlasmaParaFraccionamiento && retornoDerivadosPais) || donacionEmergenciaHumanitaria

def comercializacionOrganosLicitaArt81 (beneficioEconomico : Bool) : Bool :=
  !beneficioEconomico

def xenotrasplantePermitidoArt86 (calidadCientificaTecnologica bioetica autorizacionASN : Bool) : Bool :=
  calidadCientificaTecnologica && bioetica && autorizacionASN

def infraestructuraFunerariaHabilitadaArt87 (ubicacionSegura estudioImpacto licenciaAmbiental : Bool) : Bool :=
  ubicacionSegura && estudioImpacto && licenciaAmbiental

def plazoMaximoCadaverInsepultoArt88 : Horas := ⟨72⟩

def cadaverMantenidoEnReglaArt88
    (horasInsepulto : Horas) (ordenJudicial noReconocidoOReclamado conservacionAdecuada : Bool) : Bool :=
  if decide (horasInsepulto.valor ≤ plazoMaximoCadaverInsepultoArt88.valor) then true
  else (ordenJudicial || noReconocidoOReclamado) && conservacionAdecuada

def plazoReclamoCadaverArt89 : Dias := ⟨30⟩

def procedeDonacionCadaverArt89
    (diasDesdeFallecimiento : Dias) (identificadoOReclamado muestraGeneticaExtraida : Bool) : Bool :=
  !identificadoOReclamado &&
  decide (plazoReclamoCadaverArt89.valor ≤ diasDesdeFallecimiento.valor) &&
  muestraGeneticaExtraida

def inhumacionOCremacionPermitidaArt90 (certificadoMedicoDefuncion : Bool) : Bool :=
  certificadoMedicoDefuncion

def maxGradoConsanguinidadNecropsiaArt94 : Nat := 4
def maxGradoAfinidadNecropsiaArt94 : Nat := 2

def necropsiaObligatoriaArt94
    (causaDesconocida muerteRepentina ordenFiscal emergenciaOSaludPublica : Bool)
    (peticionPariente : Bool) (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  causaDesconocida || muerteRepentina || ordenFiscal || emergenciaOSaludPublica ||
  (peticionPariente &&
    (decide (gradoConsanguinidad ≤ maxGradoConsanguinidadNecropsiaArt94) ||
     decide (gradoAfinidad ≤ maxGradoAfinidadNecropsiaArt94)))

-- Disposiciones Comunes: Ambiente, Agua, Desechos, Radiaciones, Trabajo, Fauna (Arts. 95–128)
def aguaPotableAptaArt96 (bajoVigilanciaASN proteccionCuenca : Bool) : Bool :=
  bajoVigilanciaASN && proteccionCuenca

def eliminacionDesechosAguasPermitidaArt103_105
    (aguasTratadasPreviamente descargaEnMarConEIAyEmisario sitioAutorizadoDesechos : Bool) : Bool :=
  aguasTratadasPreviamente && descargaEnMarConEIAyEmisario && sitioAutorizadoDesechos

def exposicionRadiacionPermitidaArt109_110
    (dosisDentroLimite mantenimientoYControlCalidad rotulacionPrecauciones : Bool) : Bool :=
  dosisDentroLimite && mantenimientoYControlCalidad && rotulacionPrecauciones

def proteccionLaboralSaludArt118_121
    (equiposProteccion notificacionAccidente proteccionEmbarazoLactancia controlRadiacion : Bool) : Bool :=
  equiposProteccion && notificacionAccidente && proteccionEmbarazoLactancia && controlRadiacion

def tenenciaFaunaDomesticaLicitaArt123_126
    (vacunaRabiaAlDia dentroPerimetroUrbanoGanado animalEnfermo : Bool) : Bool :=
  vacunaRabiaAlDia && !dentroPerimetroUrbanoGanado && !animalEnfermo

def empresaControlPlagasAutorizadaArt128 (permisoASN quimicosAprobados : Bool) : Bool :=
  permisoASN && quimicosAprobados

-- Control Sanitario, Notificación/Registro, Alimentos, Medicamentos, Farmacias (Arts. 129–179)
def vigenciaPermisoFuncionamientoAniosArt130 : Anios := ⟨1⟩

def permisoFuncionamientoVigenteArt130 (aniosTranscurridos : Anios) (tienePermisoASN : Bool) : Bool :=
  tienePermisoASN && decide (aniosTranscurridos.valor ≤ vigenciaPermisoFuncionamientoAniosArt130.valor)

def requiereRegistroSanitarioEstrictoArt137 (p : ProductoControlSanitario) : Bool :=
  match p with
  | .medicamentoGeneral => true
  | .productoBiologico => true
  | .productoNaturalMedicinal => true
  | .productoDental => true
  | .dispositivoMedico => true
  | .reactivoBioquimico => true
  | _ => false

def regimenProductoSanitarioArt137_138
    (p : ProductoControlSanitario) (tieneCertificadoBPM : Bool) : RegimenHabilitacionProducto :=
  if requiereRegistroSanitarioEstrictoArt137 p then .registroSanitario
  else if tieneCertificadoBPM then .exentoPorCertificadoBPM
  else .notificacionSanitaria

def vigenciaMinimaNotifRegAniosArt139 : Anios := ⟨5⟩

def vigenciaConcedidaCumpleMinimoArt139 (vigenciaAnios : Anios) : Bool :=
  decide (vigenciaMinimaNotifRegAniosArt139.valor ≤ vigenciaAnios.valor)

def patenteEsRequisitoRegistroArt139 : Bool := false

def importacionProductoPermitidaArt135_144
    (tieneRegistroONotif : Bool) (motivoExcepcion : MotivoImportacionSinRegistroArt144) : Bool :=
  tieneRegistroONotif || (motivoExcepcion != .ninguno)

def comercializacionProductoValidaArt140_143
    (autorizado numeroAsignadoCorrecto publicidadPrescripcionProhibida : Bool) : Bool :=
  autorizado && numeroAsignadoCorrecto && !publicidadPrescripcionProhibida

def alimentoAptoComercializacionArt146_151
    (libreAditivosFraudulentos noExpirado ogmEtiquetado ogmInocuoEnInfantes : Bool) : Bool :=
  libreAditivosFraudulentos && noExpirado && ogmEtiquetado && ogmInocuoEnInfantes

def plazoCancelacionInactividadAniosArt155 : Anios := ⟨1⟩

def debeCancelarRegistroPorInactividadArt155 (aniosSinComercializacion : Anios) : Bool :=
  decide (plazoCancelacionInactividadAniosArt155.valor ≤ aniosSinComercializacion.valor)

def precioMedicamentoImportadoValidoArt160_161
    (incluyeGastosPublicidad : Bool) (precioFOB precioMayoristaOrigen : CentavosUSD) : Bool :=
  !incluyeGastosPublicidad && decide (precioFOB.valor ≤ precioMayoristaOrigen.valor)

def descuentoMinimoPublicoBpsArt163 : PuntosBase := ⟨1500⟩

def descuentoMinimoPublicoCentavosArt163 (precioVentaFarmacia : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase precioVentaFarmacia.valor descuentoMinimoPublicoBpsArt163⟩

def ventaInstitucionPublicaCumpleDescuentoArt163
    (precioVentaFarmacia precioCobradoPublica : CentavosUSD) : Bool :=
  decide (precioCobradoPublica.valor + (descuentoMinimoPublicoCentavosArt163 precioVentaFarmacia).valor
    ≤ precioVentaFarmacia.valor)

def horasMinimasFarmaciaArt166 : Horas := ⟨12⟩

def farmaciaOperaEnReglaArt166
    (horasAtencionDiaria : Horas) (atencionIninterrumpida cumpleTurnos direccionQuimicoFarmaceutico : Bool) : Bool :=
  decide (horasMinimasFarmaciaArt166.valor ≤ horasAtencionDiaria.valor) &&
  atencionIninterrumpida && cumpleTurnos && direccionQuimicoFarmaceutico

def recetaMedicaValidaArt167_168
    (prescriptor : ProfesionalPrescriptor) (nombreGenericoPrimero legible sinClave : Bool) : Bool :=
  nombreGenericoPrimero && legible && sinClave &&
  match prescriptor with
  | .medico => true
  | .odontologo => true
  | .obstetriz => true
  | .otroProfesionalSalud => false

def medicamentoAptoParaVentaArt170_174
    (etiquetadoConRegYPrecio noCaducado noMuestraMedica niClandestino cambiaPrincipioSinAutorizacion : Bool) : Bool :=
  etiquetadoConRegYPrecio && noCaducado && noMuestraMedica && niClandestino && !cambiaPrincipioSinAutorizacion

def diasAvisoCaducidadProveedoresArt175 : Dias := ⟨60⟩

def avisoCanjeCaducidadOportunoArt175 (diasAntesCaducidad : Dias) : Bool :=
  decide (diasAvisoCaducidadProveedoresArt175.valor ≤ diasAntesCaducidad.valor)

def servicioFarmaceuticoPermitidoArt165_172
    (tipo : TipoEstablecimientoFarmaceutico) (ofreceConsultaOLaboratorio : Bool) : Bool :=
  match tipo with
  | .farmacia => !ofreceConsultaOLaboratorio
  | .botiquinRural => !ofreceConsultaOLaboratorio
  | _ => true

-- Libro IV y V: Servicios, Profesiones, Genética (Arts. 180–215)
def servicioSaludHabilitadoArt180_185
    (permisoASN tarifasAprobadasYExhibidas contratoPrepagadaAprobado responsableTecnico : Bool) : Bool :=
  permisoASN && tarifasAprobadasYExhibidas && contratoPrepagadaAprobado && responsableTecnico

def atencionEmergenciaLicitaArt186_187 (enEmergencia exigePagoPrevio : Bool) : Bool :=
  !enEmergencia || !exigePagoPrevio

def medicinaAlternativaHabilitadaArt192 (tituloCuartoNivelCONESUP registradoASN permisoTerapia : Bool) : Bool :=
  tituloCuartoNivelCONESUP && registradoASN && permisoTerapia

def duracionSaludRuralAniosArt197 : Anios := ⟨1⟩

def practicaRuralValidaArt197
    (aniosCompletados : Anios) (nivel : NivelUnidadSalud) (conRemuneracion : Bool) : Bool :=
  conRemuneracion &&
  decide (duracionSaludRuralAniosArt197.valor ≤ aniosCompletados.valor) &&
  match nivel with
  | .unidadRuralOUrbanoMarginal => true
  | _ => false

def tituloHabilitadoEjercicioArt194_198
    (tituloRegistrado limitaAlAreaAsignada amparaNoAutorizado : Bool) : Bool :=
  tituloRegistrado && limitaAlAreaAsignada && !amparaNoAutorizado

def configuraInfraccionProfesionalArt202_204
    (causa : CausalInfraccionProfesionalArt202)
    (actoIndividualSinJustificar generoDanio consentimientoPaciente : Bool) : Bool :=
  let _ := (causa, consentimientoPaciente)
  -- Art. 204: el consentimiento del paciente NO exime de responsabilidad en los casos del Art. 202.
  actoIndividualSinJustificar && generoDanio

def pruebaGeneticaLicitaArt210_211
    (modalidad : ModalidadPruebaGeneticaArt210) (asesoramientoEspecializado confidencialidadGenoma : Bool) : Bool :=
  asesoramientoEspecializado && confidencialidadGenoma &&
  match modalidad with
  | .discriminacionOComercial => false
  | _ => true

def intervencionGeneticaLicitaArt212_214
    (finesExperimentacionOLucro clonacionOEmbrionesExperimentacion consentimientoEscrito : Bool) : Bool :=
  !finesExperimentacionOLucro && !clonacionOEmbrionesExperimentacion && consentimientoEscrito

-- Libro VI: Jurisdicción, Procedimiento, Sanciones y Definiciones (Arts. 216–259)
def experienciaMinimaComisarioAniosArt218 : Anios := ⟨3⟩

def comisarioSaludCalificadoArt218 (esDoctorJurisprudenciaOAbogado : Bool) (aniosEjercicio : Anios) : Bool :=
  esDoctorJurisprudenciaOAbogado && decide (experienciaMinimaComisarioAniosArt218.valor ≤ aniosEjercicio.valor)

def ambitoAutoridadSaludArt219 (a : AutoridadSanitaria) : AmbitoCompetenciaSalud :=
  match a with
  | .ministroSaludPublica => .nacional
  | .directorGeneralSalud => .nacional
  | .directorProvincialSalud => .provincial
  | .comisarioSalud => .provincial
  | .municipio => .cantonal
  | _ => .nacional

def autoridadPrimeraInstanciaArt225 (art : ArticuloSancionado) : Option AutoridadSanitaria :=
  match art with
  | .art241 | .art242 | .art243 | .art244 | .art245 => some .comisarioSalud
  | .art246 | .art247 | .art248 | .art256 => some .directorProvincialSalud
  | .art249 | .art250 | .art251 | .art252 | .art254 | .art255 => some .directorGeneralSalud
  | .art253 => none -- Anomalía: Art. 225 omite asignar competencia de primera instancia para Art. 253

def boletasCitacionRequeridasArt227 : Nat := 3

def citacionPorBoletasValidaArt227 (boletasEnDiasDiferentes : Nat) (razonSentada : Bool) : Bool :=
  razonSentada && decide (boletasCitacionRequeridasArt227 ≤ boletasEnDiasDiferentes)

def terminoPruebaDiasArt229 : Dias := ⟨6⟩
def terminoResolucionPrimeraInstanciaDiasArt230_231 : Dias := ⟨5⟩
def terminoApelacionDiasArt232 : Dias := ⟨3⟩
def terminoResolucionSegundaInstanciaDiasArt232 : Dias := ⟨8⟩

def pruebaEnTerminoArt229 (dias : Dias) : Bool :=
  decide (dias.valor ≤ terminoPruebaDiasArt229.valor)

def resolucionPrimeraInstanciaEnTerminoArt230_231 (dias : Dias) : Bool :=
  decide (dias.valor ≤ terminoResolucionPrimeraInstanciaDiasArt230_231.valor)

def apelacionEnTerminoArt232 (diasDesdeNotificacion : Dias) (esPrimeraInstancia : Bool) : Bool :=
  esPrimeraInstancia && decide (diasDesdeNotificacion.valor ≤ terminoApelacionDiasArt232.valor)

def resolucionSegundaInstanciaEnTerminoArt232 (diasDesdeAvoco : Dias) : Bool :=
  decide (diasDesdeAvoco.valor ≤ terminoResolucionSegundaInstanciaDiasArt232.valor)

def suspensionProfesionalArt255Anios : Anios := ⟨5⟩

def sancionArticuloArt241_256 (art : ArticuloSancionado) : Option ResultadoSancionSalud :=
  match art with
  | .art241 => some ⟨⟨1⟩, .ninguna, false, false, ⟨0⟩⟩
  | .art242 => some ⟨⟨1⟩, .temporalODefinitiva, false, false, ⟨0⟩⟩
  | .art243 => some ⟨⟨5⟩, .ninguna, false, false, ⟨0⟩⟩
  | .art244 => some ⟨⟨5⟩, .temporalODefinitiva, false, false, ⟨0⟩⟩
  | .art245 => some ⟨⟨5⟩, .ninguna, true, false, ⟨0⟩⟩
  | .art246 => some ⟨⟨10⟩, .ninguna, false, false, ⟨0⟩⟩
  | .art247 => some ⟨⟨10⟩, .temporalODefinitiva, false, false, ⟨0⟩⟩
  | .art248 => some ⟨⟨10⟩, .temporalODefinitiva, true, false, ⟨0⟩⟩
  | .art249 => some ⟨⟨20⟩, .ninguna, false, false, ⟨0⟩⟩
  | .art250 => some ⟨⟨20⟩, .temporalODefinitiva, false, false, ⟨0⟩⟩
  | .art251 => some ⟨⟨20⟩, .temporalODefinitiva, true, false, ⟨0⟩⟩
  | .art252 => none -- Artículo derogado
  | .art253 => some ⟨⟨100⟩, .definitivaObligatoria, false, true, ⟨0⟩⟩
  | .art254 => some ⟨⟨5⟩, .ninguna, false, false, ⟨0⟩⟩
  | .art255 => some ⟨⟨0⟩, .temporalODefinitiva, false, true, suspensionProfesionalArt255Anios⟩
  | .art256 => some ⟨⟨0⟩, .temporalODefinitiva, false, false, ⟨0⟩⟩

def multaConReincidenciaSBUArt239 (base : SBU) (esReincidente : Bool) : SBU :=
  if esReincidente then ⟨2 * base.cantidad⟩ else base

def esDefinicionOperativaArt259 (t : TipoEnfermedadArt259) (altoRiesgoVital cronicaNoEmergente : Bool) : Bool :=
  match t with
  | .catastrofica => altoRiesgoVital && cronicaNoEmergente
  | .raraOHuerfana => altoRiesgoVital
  | _ => true

-- Disposiciones Generales y Transitorias
def plazoReglamentoDiasDG2 : Dias := ⟨90⟩

def reglamentoEnPlazoDG2 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoDiasDG2.valor)

def minimoHospitalTercerNivelPorCapitalDG5 : Nat := 1

def capitalProvinciaCumpleHospitalDG5 (hospitalesPublicosTercerNivel : Nat) : Bool :=
  decide (minimoHospitalTercerNivelPorCapitalDG5 ≤ hospitalesPublicosTercerNivel)

def frecuenciaActualizacionRarasAniosDT1 : Anios := ⟨2⟩
def plazoNormativaRarasDiasDT1 : Dias := ⟨180⟩

def listaRarasActualizadaEnPlazoDT1 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ frecuenciaActualizacionRarasAniosDT1.valor)

def normativaRarasEnPlazoDT1 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoNormativaRarasDiasDT1.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) : Bool :=
  publicadaEnRO

-- ============================================================================
-- 5. Clasificación exhaustiva 275/275
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa
    , resumen := "Objeto declarativo y principios generales de la Ley Orgánica de Salud."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_determinista
    , resumen := "Sujeción obligatoria de los integrantes del Sistema Nacional de Salud a la Ley y normas de la ASN."
    , funcionesAsociadas := ["sujetoSistemaNacionalSaludArt2"] }
  , { unidadId := "art-3", categoria := .definicion
    , resumen := "Definición de salud como completo bienestar físico, mental y social y derecho humano inalienable."
    , funcionesAsociadas := ["definicionSaludArt3"] }
  , { unidadId := "art-4", categoria := .definicion
    , resumen := "Designa al Ministerio de Salud Pública como Autoridad Sanitaria Nacional rectora."
    , funcionesAsociadas := ["autoridadRectoraSaludArt4"] }
  , { unidadId := "art-5", categoria := .regla_determinista
    , resumen := "Orientación obligatoria de recursos públicos y cooperación en salud a políticas, planes y proyectos."
    , funcionesAsociadas := ["orientacionRecursosSaludArt5"] }
  , { unidadId := "art-6", categoria := .regla_mixta
    , resumen := "Catálogo de competencias y responsabilidades del MSP en rectoría, vigilancia, inmunizaciones e IVE."
    , funcionesAsociadas := ["competenciaMSP_Art6"] }
  , { unidadId := "art-7", categoria := .regla_derrotable
    , resumen := "Derechos de las personas en salud, incluyendo consentimiento informado derrotable en urgencia o emergencia."
    , funcionesAsociadas := ["requiereConsentimientoPrevioArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista
    , resumen := "Deberes individuales y colectivos de prevención, notificación veraz y cumplimiento de tratamientos."
    , funcionesAsociadas := ["cumpleDeberesSaludArt8"] }
  , { unidadId := "art-9", categoria := .regla_mixta
    , resumen := "Responsabilidades del Estado en gratuidad de medicamentos para VIH, tuberculosis, dengue, malaria y otras."
    , funcionesAsociadas := ["responsabilidadEstadoMedicamentosArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista
    , resumen := "Aplicación integral de promoción, prevención, recuperación, rehabilitación y cuidados paliativos en el SNS."
    , funcionesAsociadas := ["sujetoSistemaNacionalSaludArt2"] }
  , { unidadId := "art-11", categoria := .regla_determinista
    , resumen := "Inclusión obligatoria de contenidos de salud y vigilancia en establecimientos educativos."
    , funcionesAsociadas := ["competenciaMSP_Art6"] }
  , { unidadId := "art-12", categoria := .regla_determinista
    , resumen := "Espacios gratuitos en medios y entrega trimestral (3 meses) de producciones educativas por la ASN."
    , funcionesAsociadas := ["frecuenciaTrimestralComunicacionMesesArt12", "produccionComunicacionEnPlazoArt12"] }
  , { unidadId := "art-13", categoria := .no_operativa
    , resumen := "Enfoque programático para grupos vulnerables según la Constitución."
    , funcionesAsociadas := [] }
  , { unidadId := "art-14", categoria := .no_operativa
    , resumen := "Directriz programática de planes de salud mental con enfoque comunitario y reinserción."
    , funcionesAsociadas := [] }
  , { unidadId := "art-15", categoria := .regla_mixta
    , resumen := "Protocolo de protección inmediata ante riesgo de reclutamiento de NNA según valoración clínica/psicosocial."
    , funcionesAsociadas := ["competenciaMSP_Art6", "fronteraArt15RiesgoReclutamiento"] }
  , { unidadId := "art-16", categoria := .no_operativa
    , resumen := "Directriz de política intersectorial de seguridad alimentaria y nutricional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-17", categoria := .regla_determinista
    , resumen := "Fomento de lactancia materna durante los primeros 6 meses, prolongación hasta 2 años y sustitutivos para VIH."
    , funcionesAsociadas := ["etapaLactanciaExclusivaArt17", "etapaProlongacionLactanciaArt17", "requiereSustitutivoLacteoVIHArt17"] }
  , { unidadId := "art-18", categoria := .no_operativa
    , resumen := "Actividades interinstitucionales de información nutricional y calidad alimentaria."
    , funcionesAsociadas := [] }
  , { unidadId := "art-19", categoria := .regla_determinista
    , resumen := "Control y monitoreo obligatorio de yodización de la sal para consumo humano."
    , funcionesAsociadas := ["salYodadaAptaConsumoArt19"] }
  , { unidadId := "art-20", categoria := .no_operativa
    , resumen := "Enfoque equitativo y pluricultural de políticas de salud sexual y reproductiva."
    , funcionesAsociadas := [] }
  , { unidadId := "art-21", categoria := .regla_determinista
    , resumen := "Reconocimiento de mortalidad materna y acceso gratuito en servicios públicos bajo Ley de Maternidad Gratuita."
    , funcionesAsociadas := ["atencionPrioritariaSinPagoArt22"] }
  , { unidadId := "art-22", categoria := .regla_determinista
    , resumen := "Atención prioritaria de IVE en violación, emergencias obstétricas y sangre segura sin pago o trámite previo."
    , funcionesAsociadas := ["atencionPrioritariaSinPagoArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "Decisión autónoma sobre planificación familiar sin consentimiento de terceras personas."
    , funcionesAsociadas := ["requiereConsentimientoPrevioArt7"] }
  , { unidadId := "art-24", categoria := .regla_determinista
    , resumen := "Anticonceptivos importados requieren registro sanitario nacional, del país de origen y control de calidad."
    , funcionesAsociadas := ["anticonceptivoImportadoAptoArt24"] }
  , { unidadId := "art-25", categoria := .regla_derrotable
    , resumen := "Respeto a prácticas tradicionales en parto y puerperio salvo compromiso de vida o integridad."
    , funcionesAsociadas := ["practicaTradicionalPermitidaArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista
    , resumen := "Prevención y atención integral en salud sexual y reproductiva sin costo en instituciones públicas."
    , funcionesAsociadas := ["responsabilidadEstadoMedicamentosArt9"] }
  , { unidadId := "art-27", categoria := .regla_determinista
    , resumen := "Programas educativos obligatorios de salud sexual y prohibición de contenidos violentos/discriminatorios en medios."
    , funcionesAsociadas := ["competenciaMSP_Art6"] }
  , { unidadId := "art-28", categoria := .no_operativa
    , resumen := "Coordinación de gobiernos seccionales en promoción y prevención de salud sexual y reproductiva."
    , funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .regla_determinista
    , resumen := "Interrupción del embarazo exclusivamente en casos del Art. 150 COIP; prohibido negar atención en aborto en curso."
    , funcionesAsociadas := ["interrupcionEmbarazoPermitidaArt29"] }
  , { unidadId := "art-30", categoria := .no_operativa
    , resumen := "Fomento de planificación familiar con responsabilidad mutua."
    , funcionesAsociadas := [] }
  , { unidadId := "art-31", categoria := .no_operativa
    , resumen := "Declaratoria de la violencia como problema de salud pública y corresponsabilidad institucional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-32", categoria := .regla_determinista
    , resumen := "Atención integral en violencia sexual: anticoncepción de emergencia, profilaxis VIH/HBV con consentimiento e info IVE."
    , funcionesAsociadas := ["atencionViolenciaSexualCompletaArt32"] }
  , { unidadId := "art-33", categoria := .no_operativa
    , resumen := "Armonización interinstitucional de manuales de registro y atención en violencia y delitos sexuales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .no_operativa
    , resumen := "Coordinación para prevención de accidentes de tránsito, laborales y rehabilitación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-35", categoria := .no_operativa
    , resumen := "Integración del componente de salud en planes de gestión de riesgos en emergencias y desastres."
    , funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .no_operativa
    , resumen := "Sistema permanente de información y educación en gestión de riesgos en desastres."
    , funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .regla_determinista
    , resumen := "Obligación de todas las instituciones públicas y privadas de contar con plan de emergencias ante desastres."
    , funcionesAsociadas := ["institucionCumplePlanDesastresArt37"] }
  , { unidadId := "art-38", categoria := .no_operativa
    , resumen := "Declaratoria de problema de salud pública respecto al consumo de tabaco, alcohol excesivo y psicotrópicos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .no_operativa
    , resumen := "Planes interinstitucionales de educación y prevención del consumo de tabaco."
    , funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-41", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-42", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-43", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .no_operativa
    , resumen := "Cláusula de no exclusión respecto de legislación especial sobre control del tabaco y desarrollo sustentable."
    , funcionesAsociadas := [] }
  , { unidadId := "art-45", categoria := .regla_determinista
    , resumen := "Obligación de tabacaleras extranjeras de mantener representante legal en Ecuador con plenos poderes."
    , funcionesAsociadas := ["tabacaleraExtranjeraHabilitadaArt45"] }
  , { unidadId := "art-46", categoria := .no_operativa
    , resumen := "Planes educativos y preventivos del consumo de bebidas alcohólicas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-47", categoria := .regla_determinista
    , resumen := "Prohibición de entrega o venta de alcohol a menores de 18 años y en locales educativos, de salud o farmacias."
    , funcionesAsociadas := ["edadMinimaAlcoholArt47", "entregaAlcoholPermitidaArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista
    , resumen := "Prohibición de vincular publicidad de alcohol con salud, éxito deportivo o imagen sexual de la mujer."
    , funcionesAsociadas := ["publicidadAlcoholLicitaArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista
    , resumen := "Obligación de incluir advertencia sanitaria clara y visible en envases de bebidas alcohólicas."
    , funcionesAsociadas := ["envaseAlcoholConformeArt49"] }
  , { unidadId := "art-50", categoria := .regla_derrotable
    , resumen := "Prohibición de consumir bebidas alcohólicas en instituciones públicas, trabajo, transporte y salas, salvo actos autorizados."
    , funcionesAsociadas := ["consumoAlcoholPermitidoArt50"] }
  , { unidadId := "art-51", categoria := .regla_derrotable
    , resumen := "Prohibición de estupefacientes y psicotrópicos salvo uso terapéutico bajo prescripción médica."
    , funcionesAsociadas := ["psicotropicoEstupefacienteLicitoArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista
    , resumen := "Provisión gratuita y oportuna de biológicos e insumos del esquema básico nacional de vacunación."
    , funcionesAsociadas := ["vacunacionGratuitaAutorizadaArt58_60"] }
  , { unidadId := "art-53", categoria := .regla_determinista
    , resumen := "Obligación de inmunizar a trabajadores expuestos a riesgos prevenibles por vacunación."
    , funcionesAsociadas := ["vacunacionGratuitaAutorizadaArt58_60"] }
  , { unidadId := "art-54", categoria := .no_operativa
    , resumen := "Garantía estatal de transferencia de recursos económicos para el Programa Ampliado de Inmunizaciones."
    , funcionesAsociadas := [] }
  , { unidadId := "art-55", categoria := .regla_derrotable
    , resumen := "Exención de registro nacional para biológicos vía Fondo Rotatorio/convenios, manteniendo registro de origen y calidad."
    , funcionesAsociadas := ["biologicoImportadoAptoArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista
    , resumen := "Liberación obligatoria de lotes de biológicos públicos y privados por la ASN."
    , funcionesAsociadas := ["biologicoImportadoAptoArt55"] }
  , { unidadId := "art-57", categoria := .regla_determinista
    , resumen := "Ingreso de biológicos importados por el MSP al Banco Nacional de Vacunas en un máximo de 48 horas con cadena de frío."
    , funcionesAsociadas := ["plazoMaximoBancoVacunasArt57", "ingresoBancoVacunasEnPlazoArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista
    , resumen := "Administración gratuita de biológicos suministrados por la ASN y reporte obligatorio de inmunizados."
    , funcionesAsociadas := ["vacunacionGratuitaAutorizadaArt58_60"] }
  , { unidadId := "art-59", categoria := .regla_determinista
    , resumen := "Deber de padres, tutores y entidades de vigilar la aplicación del esquema básico nacional de vacunación."
    , funcionesAsociadas := ["cumpleDeberesSaludArt8"] }
  , { unidadId := "art-60", categoria := .regla_determinista
    , resumen := "Autorización previa de la ASN para administrar y expender biológicos con garantía de vacuna segura."
    , funcionesAsociadas := ["vacunacionGratuitaAutorizadaArt58_60"] }
  , { unidadId := "art-61", categoria := .regla_determinista
    , resumen := "Reporte oportuno de casos de enfermedades de notificación obligatoria garantizando confidencialidad."
    , funcionesAsociadas := ["notificacionEpidemiologicaValidaArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista
    , resumen := "Protocolos obligatorios de vigilancia epidemiológica y dotación de medicamentos genéricos para enfermedades transmisibles."
    , funcionesAsociadas := ["responsabilidadEstadoMedicamentosArt9"] }
  , { unidadId := "art-63", categoria := .no_operativa
    , resumen := "Campañas educativas para erradicar discriminación contra personas con enfermedades transmisibles."
    , funcionesAsociadas := [] }
  , { unidadId := "art-64", categoria := .regla_determinista
    , resumen := "Obligación del personal de salud de aplicar medidas de bioseguridad ante sospecha o diagnóstico transmisible."
    , funcionesAsociadas := ["notificacionEpidemiologicaValidaArt61"] }
  , { unidadId := "art-65", categoria := .regla_determinista
    , resumen := "Sujeción de gobiernos seccionales a disposiciones sanitarias contra vectores y enfermedades transmisibles."
    , funcionesAsociadas := ["sujetoSistemaNacionalSaludArt2"] }
  , { unidadId := "art-66", categoria := .regla_determinista
    , resumen := "Obligación de observar el Reglamento Sanitario Internacional para evitar propagación internacional."
    , funcionesAsociadas := ["notificacionEpidemiologicaValidaArt61"] }
  , { unidadId := "art-67", categoria := .regla_determinista
    , resumen := "Atención especializada, antiretrovirales y reactivos garantizados por MSP y seguridad social para VIH-SIDA."
    , funcionesAsociadas := ["atencionVIHGarantizadaArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista
    , resumen := "Suministro de anticoncepción y anticoncepción de emergencia a mujeres con VIH previo consentimiento informado."
    , funcionesAsociadas := ["requiereConsentimientoPrevioArt7"] }
  , { unidadId := "art-69", categoria := .regla_determinista
    , resumen := "Atención integral y disponibilidad de genéricos para enfermedades no transmisibles y crónico-degenerativas."
    , funcionesAsociadas := ["responsabilidadEstadoMedicamentosArt9"] }
  , { unidadId := "art-69-innum-1", categoria := .regla_determinista
    , resumen := "Reconocimiento de enfermedades catastróficas y raras/huérfanas como de interés nacional y doble vulnerabilidad."
    , funcionesAsociadas := ["atencionEnfermedadRaraPrioritariaArt69_1_5"] }
  , { unidadId := "art-69-innum-2", categoria := .regla_determinista
    , resumen := "Obligaciones de la ASN en enfermedades raras y prohibición a seguros/prepagadas de negar cobertura por aparición posterior."
    , funcionesAsociadas := ["coberturaSegurosEnfermedadRaraValidaArt69_2c", "atencionEnfermedadRaraPrioritariaArt69_1_5"] }
  , { unidadId := "art-69-innum-3", categoria := .regla_determinista
    , resumen := "Registro nacional obligatorio de pacientes con enfermedades raras o huérfanas, inclusive en el exterior."
    , funcionesAsociadas := ["notificacionEpidemiologicaValidaArt61"] }
  , { unidadId := "art-69-innum-4", categoria := .no_operativa
    , resumen := "Promoción de capacitación de pregrado, posgrado y educación permanente en enfermedades raras o huérfanas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-69-innum-5", categoria := .regla_determinista
    , resumen := "Regulación y provisión suficiente de medicamentos e insumos especiales para enfermedades raras o huérfanas."
    , funcionesAsociadas := ["atencionEnfermedadRaraPrioritariaArt69_1_5"] }
  , { unidadId := "art-70", categoria := .regla_determinista
    , resumen := "Provisión obligatoria de sangre segura en riesgo inminente para la vida independientemente de capacidad de pago."
    , funcionesAsociadas := ["provisionSangreObligatoriaArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista
    , resumen := "Facultad reglamentaria de la ASN sobre donación, transfusión y vigilancia de calidad de la sangre."
    , funcionesAsociadas := ["competenciaMSP_Art6"] }
  , { unidadId := "art-72", categoria := .regla_determinista
    , resumen := "Licenciamiento obligatorio por la ASN de hemocentros, bancos de sangre y plantas de fraccionamiento."
    , funcionesAsociadas := ["servicioSaludHabilitadoArt180_185"] }
  , { unidadId := "art-73", categoria := .regla_determinista
    , resumen := "Programas obligatorios de control de calidad interna y externa en servicios de sangre."
    , funcionesAsociadas := ["pruebasSangreCompletasArt75"] }
  , { unidadId := "art-74", categoria := .regla_determinista
    , resumen := "Prohibición de lucro y publicidad comercial en sangre y derivados; solo recuperación de gastos de operación."
    , funcionesAsociadas := ["cobroSangreLicitoArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista
    , resumen := "Pruebas obligatorias previas a transfusión: grupo, factor, anticuerpos irregulares y serología."
    , funcionesAsociadas := ["pruebasSangreCompletasArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista
    , resumen := "Prescripción y supervisión obligatoria de médico habilitado para transfusiones."
    , funcionesAsociadas := ["transfusionLicitaArt76_78"] }
  , { unidadId := "art-77", categoria := .regla_derrotable
    , resumen := "Aceptación o negativa escrita para transfusión, derrotable en casos de emergencia o urgencia."
    , funcionesAsociadas := ["transfusionLicitaArt76_78"] }
  , { unidadId := "art-78", categoria := .regla_determinista
    , resumen := "Donación voluntaria de sangre requiere autorización expresa, libre y por escrito del donante."
    , funcionesAsociadas := ["transfusionLicitaArt76_78"] }
  , { unidadId := "art-79", categoria := .regla_derrotable
    , resumen := "Exportación de plasma restringida a plantas acreditadas recuperando los derivados para consumo nacional."
    , funcionesAsociadas := ["exportacionSangrePermitidaArt79_80"] }
  , { unidadId := "art-80", categoria := .regla_derrotable
    , resumen := "Prohibición de exportar sangre y componentes salvo emergencia o razones humanitarias conforme Art. 79."
    , funcionesAsociadas := ["exportacionSangrePermitidaArt79_80"] }
  , { unidadId := "art-81", categoria := .regla_determinista
    , resumen := "Prohibición absoluta de comercializar órganos y componentes anatómicos de personas vivas o fallecidas."
    , funcionesAsociadas := ["comercializacionOrganosLicitaArt81"] }
  , { unidadId := "art-82", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-83", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .regla_determinista
    , resumen := "Licenciamiento y control especializado por la ASN para servicios y profesionales de trasplantes."
    , funcionesAsociadas := ["servicioSaludHabilitadoArt180_185"] }
  , { unidadId := "art-85", categoria := .regla_determinista
    , resumen := "Regulación de bancos de tejidos y asignación de órganos bajo sistema nacional único."
    , funcionesAsociadas := ["competenciaMSP_Art6"] }
  , { unidadId := "art-86", categoria := .regla_determinista
    , resumen := "Xenotrasplantes sujetos a condiciones científicas, bioéticas y autorización expresa de la ASN."
    , funcionesAsociadas := ["xenotrasplantePermitidoArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista
    , resumen := "Requisitos sanitarios, estudio de impacto y licencia ambiental para cementerios, crematorios y morgues."
    , funcionesAsociadas := ["infraestructuraFunerariaHabilitadaArt87"] }
  , { unidadId := "art-88", categoria := .regla_derrotable
    , resumen := "Tope de 72 horas para inhumar o cremar un cadáver tras necropsia, salvo orden judicial o no reclamados."
    , funcionesAsociadas := ["plazoMaximoCadaverInsepultoArt88", "cadaverMantenidoEnReglaArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista
    , resumen := "Donación a facultades de Medicina o inhumación tras 30 días de no reclamo, previa muestra genética."
    , funcionesAsociadas := ["plazoReclamoCadaverArt89", "procedeDonacionCadaverArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista
    , resumen := "Prohibición de inhumar o cremar sin certificado médico previo de defunción."
    , funcionesAsociadas := ["inhumacionOCremacionPermitidaArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista
    , resumen := "Exhumación para efectos legales procedente en cualquier tiempo por orden de autoridad competente."
    , funcionesAsociadas := ["necropsiaObligatoriaArt94"] }
  , { unidadId := "art-92", categoria := .regla_determinista
    , resumen := "Autorización de la ASN para traslado interno o ingreso al país de cadáveres."
    , funcionesAsociadas := ["inhumacionOCremacionPermitidaArt90"] }
  , { unidadId := "art-93", categoria := .regla_derrotable
    , resumen := "Necropsias bajo responsabilidad de médicos patólogos o forenses, con excepción territorial sin costo público."
    , funcionesAsociadas := ["necropsiaObligatoriaArt94"] }
  , { unidadId := "art-94", categoria := .regla_determinista
    , resumen := "Causales obligatorias de necropsia y facultad de parientes hasta 4.º grado consanguinidad y 2.º afinidad."
    , funcionesAsociadas := ["maxGradoConsanguinidadNecropsiaArt94", "maxGradoAfinidadNecropsiaArt94", "necropsiaObligatoriaArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista
    , resumen := "Normas obligatorias de preservación ambiental vinculada a salud y deber de información ambiental veraz."
    , funcionesAsociadas := ["aguaPotableAptaArt96"] }
  , { unidadId := "art-96", categoria := .regla_determinista
    , resumen := "Agua para consumo humano como prioridad nacional, provisión municipal y vigilancia sanitaria de la ASN."
    , funcionesAsociadas := ["aguaPotableAptaArt96"] }
  , { unidadId := "art-97", categoria := .regla_determinista
    , resumen := "Potestad normativa de la Autoridad Ambiental Nacional sobre manejo de desechos y residuos."
    , funcionesAsociadas := ["eliminacionDesechosAguasPermitidaArt103_105"] }
  , { unidadId := "art-98", categoria := .no_operativa
    , resumen := "Campañas de información y educación para manejo de desechos y residuos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-99", categoria := .regla_determinista
    , resumen := "Normativa técnica obligatoria para manejo de desechos infecciosos en servicios de salud, veterinaria y estética."
    , funcionesAsociadas := ["eliminacionDesechosAguasPermitidaArt103_105"] }
  , { unidadId := "art-100", categoria := .regla_determinista
    , resumen := "Competencia municipal en recolección, transporte, tratamiento y disposición final de desechos."
    , funcionesAsociadas := ["eliminacionDesechosAguasPermitidaArt103_105"] }
  , { unidadId := "art-101", categoria := .regla_determinista
    , resumen := "Obligación de contar con sistemas sanitarios adecuados de excretas y aguas servidas en edificaciones."
    , funcionesAsociadas := ["eliminacionDesechosAguasPermitidaArt103_105"] }
  , { unidadId := "art-102", categoria := .regla_determinista
    , resumen := "Deber municipal de dotar sistemas de alcantarillado y tratamiento de aguas servidas."
    , funcionesAsociadas := ["eliminacionDesechosAguasPermitidaArt103_105"] }
  , { unidadId := "art-103", categoria := .regla_determinista
    , resumen := "Prohibición de descargar aguas servidas sin tratamiento en cuerpos de agua o usarlas en actividades agropecuarias."
    , funcionesAsociadas := ["eliminacionDesechosAguasPermitidaArt103_105"] }
  , { unidadId := "art-104", categoria := .regla_determinista
    , resumen := "Obligación de establecimientos industriales y comerciales de instalar tratamiento de aguas y residuos tóxicos."
    , funcionesAsociadas := ["eliminacionDesechosAguasPermitidaArt103_105"] }
  , { unidadId := "art-105", categoria := .regla_determinista
    , resumen := "Uso obligatorio de alcantarillado en zonas costeras/insulares, o tratamiento + EIA + emisario submarino."
    , funcionesAsociadas := ["eliminacionDesechosAguasPermitidaArt103_105"] }
  , { unidadId := "art-106", categoria := .regla_determinista
    , resumen := "Constitución obligatoria de servidumbres sobre predios para redes de alcantarillado y acueductos."
    , funcionesAsociadas := ["aguaPotableAptaArt96"] }
  , { unidadId := "art-107", categoria := .regla_determinista
    , resumen := "Regulación de desechos especiales y sujeción de desechos radioactivos a normas técnicas y convenios."
    , funcionesAsociadas := ["exposicionRadiacionPermitidaArt109_110"] }
  , { unidadId := "art-108", categoria := .regla_determinista
    , resumen := "Vigilancia conjunta en materia de radiaciones ionizantes y no ionizantes."
    , funcionesAsociadas := ["exposicionRadiacionPermitidaArt109_110"] }
  , { unidadId := "art-109", categoria := .regla_determinista
    , resumen := "Límites permisibles de exposición a radiaciones y control de calidad periódico de equipos."
    , funcionesAsociadas := ["exposicionRadiacionPermitidaArt109_110"] }
  , { unidadId := "art-110", categoria := .regla_determinista
    , resumen := "Requisitos sanitarios, licitud en país de origen y rotulación para importadores de emisores no ionizantes."
    , funcionesAsociadas := ["exposicionRadiacionPermitidaArt109_110"] }
  , { unidadId := "art-111", categoria := .regla_determinista
    , resumen := "Cumplimiento obligatorio de normas técnicas contra emanaciones que afecten sistemas respiratorio, auditivo y visual."
    , funcionesAsociadas := ["exposicionRadiacionPermitidaArt109_110"] }
  , { unidadId := "art-112", categoria := .regla_determinista
    , resumen := "Monitoreo municipal periódico de la calidad del aire y reporte a autoridades competentes."
    , funcionesAsociadas := ["aguaPotableAptaArt96"] }
  , { unidadId := "art-113", categoria := .regla_determinista
    , resumen := "Sujeción obligatoria de actividades y edificaciones a normas de prevención y control de contaminación acústica."
    , funcionesAsociadas := ["sujetoSistemaNacionalSaludArt2"] }
  , { unidadId := "art-114", categoria := .no_operativa
    , resumen := "Artículo derogado por Disposición Derogatoria Quinta del Código Orgánico del Ambiente (2017)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-115", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-116", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-117", categoria := .regla_determinista
    , resumen := "Coordinación interinstitucional para expedir normas de salud y seguridad en el trabajo."
    , funcionesAsociadas := ["proteccionLaboralSaludArt118_121"] }
  , { unidadId := "art-118", categoria := .regla_determinista
    , resumen := "Deber patronal de proveer equipos de protección, vestimenta y ambientes seguros de trabajo."
    , funcionesAsociadas := ["proteccionLaboralSaludArt118_121"] }
  , { unidadId := "art-119", categoria := .regla_determinista
    , resumen := "Obligación de empleadores de notificar accidentes de trabajo y enfermedades laborales."
    , funcionesAsociadas := ["proteccionLaboralSaludArt118_121"] }
  , { unidadId := "art-120", categoria := .regla_determinista
    , resumen := "Adecuación obligatoria de actividades laborales para mujeres embarazadas y en período de lactancia."
    , funcionesAsociadas := ["proteccionLaboralSaludArt118_121"] }
  , { unidadId := "art-121", categoria := .regla_determinista
    , resumen := "Provisión obligatoria de dispositivos de control de radiación para trabajadores expuestos."
    , funcionesAsociadas := ["proteccionLaboralSaludArt118_121"] }
  , { unidadId := "art-122", categoria := .no_operativa
    , resumen := "Campañas sanitarias para erradicar proliferación de vectores y animales de riesgo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-123", categoria := .regla_determinista
    , resumen := "Obligación de vacunar animales domésticos contra rabia y competencia municipal sobre animales callejeros."
    , funcionesAsociadas := ["tenenciaFaunaDomesticaLicitaArt123_126"] }
  , { unidadId := "art-124", categoria := .regla_determinista
    , resumen := "Prohibición de instalar establos o granjas de ganado o aves de corral dentro del perímetro urbano."
    , funcionesAsociadas := ["tenenciaFaunaDomesticaLicitaArt123_126"] }
  , { unidadId := "art-125", categoria := .regla_determinista
    , resumen := "Prohibición de faenar, transportar, industrializar o comercializar animales con enfermedades nocivas."
    , funcionesAsociadas := ["tenenciaFaunaDomesticaLicitaArt123_126"] }
  , { unidadId := "art-126", categoria := .regla_determinista
    , resumen := "Prohibición de ingreso al país de animales afectados o sospechosos de enfermedades transmisibles."
    , funcionesAsociadas := ["tenenciaFaunaDomesticaLicitaArt123_126"] }
  , { unidadId := "art-127", categoria := .regla_determinista
    , resumen := "Deber de exterminio domiciliario de artrópodos y roedores y campañas masivas de la ASN."
    , funcionesAsociadas := ["empresaControlPlagasAutorizadaArt128"] }
  , { unidadId := "art-128", categoria := .regla_determinista
    , resumen := "Permiso sanitario obligatorio y aprobación de químicos para empresas de control de plagas y vectores."
    , funcionesAsociadas := ["empresaControlPlagasAutorizadaArt128"] }
  , { unidadId := "art-129", categoria := .regla_determinista
    , resumen := "Sujeción obligatoria de productores, importadores, expendedores y servicios de salud a vigilancia y control sanitario."
    , funcionesAsociadas := ["sujetoSistemaNacionalSaludArt2"] }
  , { unidadId := "art-130", categoria := .regla_determinista
    , resumen := "Permiso de funcionamiento obligatorio con vigencia de 1 año calendario para establecimientos sujetos a control."
    , funcionesAsociadas := ["vigenciaPermisoFuncionamientoAniosArt130", "permisoFuncionamientoVigenteArt130"] }
  , { unidadId := "art-131", categoria := .regla_determinista
    , resumen := "Control y certificación por la ASN de buenas prácticas de manufactura, almacenamiento, distribución y farmacia."
    , funcionesAsociadas := ["regimenProductoSanitarioArt137_138"] }
  , { unidadId := "art-132", categoria := .no_operativa
    , resumen := "Alcance descriptivo de las actividades de vigilancia y control sanitario de calidad e inocuidad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-133", categoria := .regla_determinista
    , resumen := "Facultad de la ASN para delegar acciones de control sanitario a municipios bajo normativa nacional."
    , funcionesAsociadas := ["ambitoAutoridadSaludArt219"] }
  , { unidadId := "art-134", categoria := .regla_determinista
    , resumen := "Permiso previo obligatorio para instalación, ampliación o traslado de plantas industriales y farmacéuticas."
    , funcionesAsociadas := ["permisoFuncionamientoVigenteArt130"] }
  , { unidadId := "art-135", categoria := .regla_derrotable
    , resumen := "Prohibición de importar productos sin registro sanitario nacional, salvo homologación y excepciones legales."
    , funcionesAsociadas := ["importacionProductoPermitidaArt135_144"] }
  , { unidadId := "art-136", categoria := .regla_derrotable
    , resumen := "Exención de registro sanitario para materias primas cuya utilización en productos sujetos a registro se justifique."
    , funcionesAsociadas := ["importacionProductoPermitidaArt135_144"] }
  , { unidadId := "art-137", categoria := .regla_determinista
    , resumen := "Delimitación de productos sujetos a Notificación Sanitaria frente a productos sujetos a Registro Sanitario."
    , funcionesAsociadas := ["requiereRegistroSanitarioEstrictoArt137", "regimenProductoSanitarioArt137_138"] }
  , { unidadId := "art-138", categoria := .regla_derrotable
    , resumen := "Exención por certificado BPM salvo productos de registro sanitario estricto (inciso 2.º Art. 137) y control posregistro."
    , funcionesAsociadas := ["regimenProductoSanitarioArt137_138"] }
  , { unidadId := "art-139", categoria := .regla_mixta
    , resumen := "Vigencia mínima de 5 años de notificaciones/registros, exclusión de patente y estándar proporcional en modificaciones."
    , funcionesAsociadas := ["vigenciaMinimaNotifRegAniosArt139", "vigenciaConcedidaCumpleMinimoArt139", "patenteEsRequisitoRegistroArt139", "fronteraArt139RequisitosIndispensables"] }
  , { unidadId := "art-140", categoria := .regla_derrotable
    , resumen := "Prohibición de importar o comercializar productos procesados sin notificación o registro sanitario salvo excepciones."
    , funcionesAsociadas := ["comercializacionProductoValidaArt140_143"] }
  , { unidadId := "art-141", categoria := .regla_determinista
    , resumen := "Suspensión o cancelación de registro/notificación/BPM, inmovilización y resarcimiento pleno de daños a terceros."
    , funcionesAsociadas := ["comercializacionProductoValidaArt140_143"] }
  , { unidadId := "art-142", categoria := .regla_determinista
    , resumen := "Inspecciones periódicas posregistro y suspensión inmediata ante uso de número de registro no asignado."
    , funcionesAsociadas := ["comercializacionProductoValidaArt140_143"] }
  , { unidadId := "art-143", categoria := .regla_determinista
    , resumen := "Veracidad de publicidad sanitaria y prohibición absoluta de publicitar medicamentos bajo prescripción."
    , funcionesAsociadas := ["comercializacionProductoValidaArt140_143"] }
  , { unidadId := "art-144", categoria := .regla_derrotable
    , resumen := "Causales excepcionales de autorización de importación sin registro sanitario (emergencia, enfermedades raras, donaciones, investigación)."
    , funcionesAsociadas := ["importacionProductoPermitidaArt135_144"] }
  , { unidadId := "art-145", categoria := .regla_determinista
    , resumen := "Responsabilidad de productores y expendedores en calidad e inocuidad alimentaria durante el ciclo producción-consumo."
    , funcionesAsociadas := ["alimentoAptoComercializacionArt146_151"] }
  , { unidadId := "art-146", categoria := .regla_determinista
    , resumen := "Diez prohibiciones expresas en materia de alimentos (aditivos fraudulentos, materias no aptas, OGM infantil, caducados)."
    , funcionesAsociadas := ["alimentoAptoComercializacionArt146_151"] }
  , { unidadId := "art-147", categoria := .no_operativa
    , resumen := "Programas municipales y sanitarios de educación para manipuladores y consumidores de alimentos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-148", categoria := .regla_determinista
    , resumen := "Control municipal coordinado del expendio de alimentos y bebidas en la vía pública."
    , funcionesAsociadas := ["ambitoAutoridadSaludArt219"] }
  , { unidadId := "art-149", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-150", categoria := .regla_determinista
    , resumen := "Aceptación de donaciones o ayuda alimentaria con OGM condicionada a demostración técnica de inocuidad."
    , funcionesAsociadas := ["alimentoAptoComercializacionArt146_151"] }
  , { unidadId := "art-151", categoria := .regla_determinista
    , resumen := "Etiquetado obligatorio visible y comprensible en envases de alimentos genéticamente modificados."
    , funcionesAsociadas := ["alimentoAptoComercializacionArt146_151"] }
  , { unidadId := "art-152", categoria := .no_operativa
    , resumen := "Creación del sistema nacional integrado de inocuidad alimentaria."
    , funcionesAsociadas := [] }
  , { unidadId := "art-153", categoria := .regla_derrotable
    , resumen := "Venta exclusiva de medicamentos en establecimientos autorizados y exigencia de receta salvo venta libre."
    , funcionesAsociadas := ["recetaMedicaValidaArt167_168"] }
  , { unidadId := "art-154", categoria := .regla_determinista
    , resumen := "Prioridad de salud pública sobre intereses económicos y prescripción/dispensación obligatoria de genéricos en sector público."
    , funcionesAsociadas := ["responsabilidadEstadoMedicamentosArt9"] }
  , { unidadId := "art-155", categoria := .regla_determinista
    , resumen := "Cancelación del registro sanitario de medicamentos no comercializados por el lapso de 1 año."
    , funcionesAsociadas := ["plazoCancelacionInactividadAniosArt155", "debeCancelarRegistroPorInactividadArt155"] }
  , { unidadId := "art-156", categoria := .regla_determinista
    , resumen := "Autorización de importación de medicamentos en cantidades necesarias para trámite de requisito sanitario."
    , funcionesAsociadas := ["importacionProductoPermitidaArt135_144"] }
  , { unidadId := "art-157", categoria := .regla_determinista
    , resumen := "Programas de farmacovigilancia, controles posregistro y sanción de falsificación/adulteración farmacéutica."
    , funcionesAsociadas := ["comercializacionProductoValidaArt140_143"] }
  , { unidadId := "art-158", categoria := .regla_determinista
    , resumen := "Sujeción de nutracéuticos a demostración científica de seguridad y a las regulaciones de medicamentos (tensión con Art. 137)."
    , funcionesAsociadas := ["requiereRegistroSanitarioEstrictoArt137"] }
  , { unidadId := "art-159", categoria := .regla_determinista
    , resumen := "Fijación de precios de medicamentos y prohibición de comercializar sin precio fijado o revisado."
    , funcionesAsociadas := ["precioMedicamentoImportadoValidoArt160_161"] }
  , { unidadId := "art-160", categoria := .regla_determinista
    , resumen := "Exclusión absoluta de gastos de promoción y publicidad de la estructura de costos para fijación de precios."
    , funcionesAsociadas := ["precioMedicamentoImportadoValidoArt160_161"] }
  , { unidadId := "art-161", categoria := .regla_determinista
    , resumen := "Tope FOB en país de origen para precios de medicamentos importados no superior al precio mayorista de origen."
    , funcionesAsociadas := ["precioMedicamentoImportadoValidoArt160_161"] }
  , { unidadId := "art-162", categoria := .regla_determinista
    , resumen := "Impresión irremovible del precio de venta al público en envases y prohibición de alterarlo con etiquetas."
    , funcionesAsociadas := ["medicamentoAptoParaVentaArt170_174"] }
  , { unidadId := "art-163", categoria := .regla_determinista
    , resumen := "Descuento obligatorio mínimo del 15 % sobre el precio de venta a farmacia en ventas a instituciones públicas."
    , funcionesAsociadas := ["descuentoMinimoPublicoBpsArt163", "descuentoMinimoPublicoCentavosArt163", "ventaInstitucionPublicaCumpleDescuentoArt163"] }
  , { unidadId := "art-164", categoria := .regla_determinista
    , resumen := "Exigencia de registro sanitario nacional para productos naturales procesados de uso medicinal."
    , funcionesAsociadas := ["requiereRegistroSanitarioEstrictoArt137"] }
  , { unidadId := "art-165", categoria := .definicion
    , resumen := "Definición taxativa de los 5 tipos de establecimientos farmacéuticos."
    , funcionesAsociadas := ["servicioFarmaceuticoPermitidoArt165_172"] }
  , { unidadId := "art-166", categoria := .regla_determinista
    , resumen := "Atención mínima de 12 horas diarias ininterrumpidas en farmacias, turnos, dirección química farmacéutica y botiquines."
    , funcionesAsociadas := ["horasMinimasFarmaciaArt166", "farmaciaOperaEnReglaArt166"] }
  , { unidadId := "art-167", categoria := .regla_determinista
    , resumen := "Nombre genérico obligatorio en primer lugar en recetas, información al comprador y rechazo de recetas ilegibles o en clave."
    , funcionesAsociadas := ["recetaMedicaValidaArt167_168"] }
  , { unidadId := "art-168", categoria := .definicion
    , resumen := "Faculta exclusivamente a médicos, odontólogos y obstetrices para prescribir medicamentos."
    , funcionesAsociadas := ["recetaMedicaValidaArt167_168"] }
  , { unidadId := "art-169", categoria := .regla_determinista
    , resumen := "Restricción de venta al por menor de medicamentos únicamente a establecimientos autorizados."
    , funcionesAsociadas := ["servicioFarmaceuticoPermitidoArt165_172"] }
  , { unidadId := "art-170", categoria := .regla_determinista
    , resumen := "Siete requisitos legales de etiquetado, vigencia, origen lícito y visibilidad para la venta de medicamentos."
    , funcionesAsociadas := ["medicamentoAptoParaVentaArt170_174"] }
  , { unidadId := "art-171", categoria := .regla_determinista
    , resumen := "Prohibición de venta de medicamentos psicotrópicos y estupefacientes sin receta autorizada."
    , funcionesAsociadas := ["psicotropicoEstupefacienteLicitoArt51"] }
  , { unidadId := "art-172", categoria := .regla_determinista
    , resumen := "Prohibición en farmacias y botiquines de dar consultas médicas, aplicar tratamientos o tener laboratorios clínicos."
    , funcionesAsociadas := ["servicioFarmaceuticoPermitidoArt165_172"] }
  , { unidadId := "art-173", categoria := .regla_determinista
    , resumen := "Responsabilidad técnica obligatoria de químico o bioquímico farmacéutico en todo establecimiento farmacéutico."
    , funcionesAsociadas := ["farmaciaOperaEnReglaArt166"] }
  , { unidadId := "art-174", categoria := .regla_derrotable
    , resumen := "Prohibición de recomendar medicamentos con receta o cambiar sustancia activa salvo autorización escrita del prescriptor."
    , funcionesAsociadas := ["medicamentoAptoParaVentaArt170_174"] }
  , { unidadId := "art-175", categoria := .regla_determinista
    , resumen := "Notificación obligatoria de farmacias/botiquines a proveedores 60 días antes de caducidad para retiro y canje."
    , funcionesAsociadas := ["diasAvisoCaducidadProveedoresArt175", "avisoCanjeCaducidadOportunoArt175"] }
  , { unidadId := "art-176", categoria := .regla_determinista
    , resumen := "Destrucción y eliminación obligatoria de medicamentos caducados por fabricantes/importadores bajo supervisión ASN."
    , funcionesAsociadas := ["avisoCanjeCaducidadOportunoArt175"] }
  , { unidadId := "art-177", categoria := .regla_determinista
    , resumen := "Control higiénico sanitario de establecimientos de atención al público y centros educativos para permiso."
    , funcionesAsociadas := ["permisoFuncionamientoVigenteArt130"] }
  , { unidadId := "art-178", categoria := .regla_determinista
    , resumen := "Permiso sanitario previo para establecimientos de productos naturales medicinales y homeopáticos."
    , funcionesAsociadas := ["permisoFuncionamientoVigenteArt130"] }
  , { unidadId := "art-179", categoria := .regla_determinista
    , resumen := "Permiso sanitario obligatorio para casas de representación y distribuidoras de dispositivos médicos y reactivos."
    , funcionesAsociadas := ["permisoFuncionamientoVigenteArt130"] }
  , { unidadId := "art-180", categoria := .regla_determinista
    , resumen := "Licenciamiento, acreditación y permiso de funcionamiento de servicios de salud públicos, privados y prepagada."
    , funcionesAsociadas := ["servicioSaludHabilitadoArt180_185"] }
  , { unidadId := "art-181", categoria := .regla_determinista
    , resumen := "Vigilancia de atención oportuna, eficiente y de calidad en servicios de salud y empresas de medicina prepagada."
    , funcionesAsociadas := ["servicioSaludHabilitadoArt180_185"] }
  , { unidadId := "art-182", categoria := .regla_mixta
    , resumen := "Regulación y aprobación de tarifas de servicios de salud y medicina prepagada conforme a reglamento."
    , funcionesAsociadas := ["servicioSaludHabilitadoArt180_185", "fronteraArt182TarifasPrepagada"] }
  , { unidadId := "art-183", categoria := .regla_determinista
    , resumen := "Aprobación obligatoria del contrato de prestación de servicios de medicina prepagada por la ASN."
    , funcionesAsociadas := ["servicioSaludHabilitadoArt180_185"] }
  , { unidadId := "art-184", categoria := .regla_determinista
    , resumen := "Obligación de exhibir en sitios visibles tarifas aprobadas por la autoridad sanitaria nacional."
    , funcionesAsociadas := ["servicioSaludHabilitadoArt180_185"] }
  , { unidadId := "art-185", categoria := .regla_determinista
    , resumen := "Funcionamiento de servicios de salud bajo responsabilidad técnica de un profesional de la salud."
    , funcionesAsociadas := ["servicioSaludHabilitadoArt180_185"] }
  , { unidadId := "art-186", categoria := .regla_determinista
    , resumen := "Atención obligatoria en salas de emergencia sin pago, compromiso ni trámite previo hasta estabilización."
    , funcionesAsociadas := ["atencionEmergenciaLicitaArt186_187"] }
  , { unidadId := "art-187", categoria := .regla_determinista
    , resumen := "Deducibilidad en impuesto a la renta de valores no recuperados por atención de emergencia con imposibilidad comprobada."
    , funcionesAsociadas := ["atencionEmergenciaLicitaArt186_187"] }
  , { unidadId := "art-188", categoria := .regla_determinista
    , resumen := "Vigilancia obligatoria de normas de prevención y control de infecciones nosocomiales."
    , funcionesAsociadas := ["notificacionEpidemiologicaValidaArt61"] }
  , { unidadId := "art-189", categoria := .no_operativa
    , resumen := "Promoción del enfoque intercultural y conocimientos de medicinas tradicionales en el SNS."
    , funcionesAsociadas := [] }
  , { unidadId := "art-190", categoria := .no_operativa
    , resumen := "Intercambio de conocimientos e investigación en medicinas tradicionales protegiendo derechos colectivos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-191", categoria := .regla_determinista
    , resumen := "Regulación y control de prácticas de medicinas tradicionales para evitar daños a la salud."
    , funcionesAsociadas := ["practicaTradicionalPermitidaArt25"] }
  , { unidadId := "art-192", categoria := .regla_determinista
    , resumen := "Ejercicio de medicinas alternativas por profesionales con título registrado y permiso para terapias alternativas."
    , funcionesAsociadas := ["medicinaAlternativaHabilitadaArt192"] }
  , { unidadId := "art-193", categoria := .definicion
    , resumen := "Definición de profesiones de la salud por formación universitaria de tercer o cuarto nivel."
    , funcionesAsociadas := ["tituloHabilitadoEjercicioArt194_198"] }
  , { unidadId := "art-194", categoria := .regla_determinista
    , resumen := "Requisito de título universitario nacional o revalidado registrado ante autoridad superior y ASN para ejercer."
    , funcionesAsociadas := ["tituloHabilitadoEjercicioArt194_198"] }
  , { unidadId := "art-195", categoria := .regla_determinista
    , resumen := "Registro obligatorio de títulos de nivel técnico superior, tecnológico y auxiliares ante la ASN."
    , funcionesAsociadas := ["tituloHabilitadoEjercicioArt194_198"] }
  , { unidadId := "art-196", categoria := .no_operativa
    , resumen := "Análisis de formación de recursos humanos en salud para promover reformas curriculares."
    , funcionesAsociadas := [] }
  , { unidadId := "art-197", categoria := .regla_determinista
    , resumen := "Año obligatorio remunerado (1 año) de práctica rural o urbano-marginal; prohibido en unidades urbanas de 2.º/3.º nivel."
    , funcionesAsociadas := ["duracionSaludRuralAniosArt197", "practicaRuralValidaArt197"] }
  , { unidadId := "art-198", categoria := .regla_determinista
    , resumen := "Obligación de profesionales y técnicos de limitar sus acciones al área que su título asigna."
    , funcionesAsociadas := ["tituloHabilitadoEjercicioArt194_198"] }
  , { unidadId := "art-199", categoria := .regla_determinista
    , resumen := "Competencia de la ASN para investigar y sancionar práctica ilegal y mala práctica profesional sin perjuicio penal/civil."
    , funcionesAsociadas := ["configuraInfraccionProfesionalArt202_204"] }
  , { unidadId := "art-200", categoria := .regla_determinista
    , resumen := "Sanción al profesional que ampare con su título o firma el ejercicio de personas no autorizadas."
    , funcionesAsociadas := ["tituloHabilitadoEjercicioArt194_198"] }
  , { unidadId := "art-201", categoria := .no_operativa
    , resumen := "Deber ético de calidad, calidez, eficacia y derecho a exigir condiciones básicas de atención."
    , funcionesAsociadas := [] }
  , { unidadId := "art-202", categoria := .regla_mixta
    , resumen := "Tipificación de infracciones profesionales (inobservancia, impericia, imprudencia, negligencia) con daño injustificado."
    , funcionesAsociadas := ["configuraInfraccionProfesionalArt202_204", "fronteraArt202LexArtis"] }
  , { unidadId := "art-203", categoria := .regla_determinista
    , resumen := "Corresponsabilidad civil de los servicios de salud por actuaciones de profesionales que laboran en ellos."
    , funcionesAsociadas := ["configuraInfraccionProfesionalArt202_204"] }
  , { unidadId := "art-204", categoria := .regla_determinista
    , resumen := "El consentimiento o autorización del paciente no exime de responsabilidad al profesional o servicio en casos del Art. 202."
    , funcionesAsociadas := ["configuraInfraccionProfesionalArt202_204"] }
  , { unidadId := "art-205", categoria := .no_operativa
    , resumen := "Creación programática de la carrera sanitaria para el talento humano en salud."
    , funcionesAsociadas := [] }
  , { unidadId := "art-206", categoria := .no_operativa
    , resumen := "Mandato de planes de capacitación y evaluación permanente de recursos humanos en salud."
    , funcionesAsociadas := [] }
  , { unidadId := "art-207", categoria := .no_operativa
    , resumen := "Directriz bioética, pluricultural y de derechos de la investigación científica y biotecnológica en salud."
    , funcionesAsociadas := [] }
  , { unidadId := "art-208", categoria := .regla_determinista
    , resumen := "Control de investigación científica bajo consentimiento informado escrito y confidencialidad."
    , funcionesAsociadas := ["intervencionGeneticaLicitaArt212_214"] }
  , { unidadId := "art-209", categoria := .regla_determinista
    , resumen := "Licenciamiento de servicios especializados y exigencia de especialidad genética para investigar genética humana."
    , funcionesAsociadas := ["pruebaGeneticaLicitaArt210_211"] }
  , { unidadId := "art-210", categoria := .regla_determinista
    , resumen := "Fines taxativos permitidos para pruebas de identificación humana, filiación y compatibilidad genética."
    , funcionesAsociadas := ["pruebaGeneticaLicitaArt210_211"] }
  , { unidadId := "art-211", categoria := .regla_determinista
    , resumen := "Prohibición de discriminación por patrimonio genético y deber de confidencialidad del genoma."
    , funcionesAsociadas := ["pruebaGeneticaLicitaArt210_211"] }
  , { unidadId := "art-212", categoria := .regla_derrotable
    , resumen := "Prohibición de intervención en línea germinal y células madre con fin experimental/lucro salvo fin terapéutico autorizado."
    , funcionesAsociadas := ["intervencionGeneticaLicitaArt212_214"] }
  , { unidadId := "art-213", categoria := .regla_determinista
    , resumen := "Prohibición absoluta de patentar genes o derivados celulares humanos naturales."
    , funcionesAsociadas := ["intervencionGeneticaLicitaArt212_214"] }
  , { unidadId := "art-214", categoria := .regla_determinista
    , resumen := "Prohibición absoluta de clonación humana y obtención de embriones humanos con fines de experimentación."
    , funcionesAsociadas := ["intervencionGeneticaLicitaArt212_214"] }
  , { unidadId := "art-215", categoria := .no_operativa
    , resumen := "Implementación del sistema común de información en salud con enfoques territoriales y plurales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-216", categoria := .no_operativa
    , resumen := "Origen legal de la jurisdicción y competencia administrativa en materia de salud."
    , funcionesAsociadas := [] }
  , { unidadId := "art-217", categoria := .definicion
    , resumen := "Enumeración taxativa de autoridades sanitarias con jurisdicción sancionadora."
    , funcionesAsociadas := ["ambitoAutoridadSaludArt219"] }
  , { unidadId := "art-218", categoria := .regla_determinista
    , resumen := "Requisito de título en derecho y experiencia mínima de 3 años para ser Comisario de Salud."
    , funcionesAsociadas := ["experienciaMinimaComisarioAniosArt218", "comisarioSaludCalificadoArt218"] }
  , { unidadId := "art-219", categoria := .regla_determinista
    , resumen := "Distribución territorial de competencia: nacional (Ministro y Director General) vs. provincial (Directores y Comisarios)."
    , funcionesAsociadas := ["ambitoAutoridadSaludArt219"] }
  , { unidadId := "art-220", categoria := .no_operativa
    , resumen := "Deber de auxilio de la Fuerza Pública a las autoridades de salud."
    , funcionesAsociadas := [] }
  , { unidadId := "art-221", categoria := .no_operativa
    , resumen := "Inicio de oficio, por denuncia verbal/escrita o por informe de las autoridades de salud."
    , funcionesAsociadas := [] }
  , { unidadId := "art-222", categoria := .no_operativa
    , resumen := "Responsabilidad sancionatoria de autoridades sanitarias por omisión en juzgamiento."
    , funcionesAsociadas := [] }
  , { unidadId := "art-223", categoria := .no_operativa
    , resumen := "Concesión de acción pública para denunciar infracciones sanitarias."
    , funcionesAsociadas := [] }
  , { unidadId := "art-224", categoria := .no_operativa
    , resumen := "Requisitos formales del auto inicial del procedimiento administrativo sanitario."
    , funcionesAsociadas := [] }
  , { unidadId := "art-225", categoria := .regla_determinista
    , resumen := "Distribución de competencia de primera instancia entre Comisario, Director Provincial y Director General (omite Art. 253 e incluye Art. 252 derogado)."
    , funcionesAsociadas := ["autoridadPrimeraInstanciaArt225"] }
  , { unidadId := "art-226", categoria := .no_operativa
    , resumen := "Remisión del expediente a la justicia penal ante indicios de responsabilidad penal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-227", categoria := .regla_determinista
    , resumen := "Citación personal o mediante 3 boletas dejadas en días diferentes con razón sentada."
    , funcionesAsociadas := ["boletasCitacionRequeridasArt227", "citacionPorBoletasValidaArt227"] }
  , { unidadId := "art-228", categoria := .no_operativa
    , resumen := "Reglas formales de la audiencia de juzgamiento y suscripción de acta."
    , funcionesAsociadas := [] }
  , { unidadId := "art-229", categoria := .regla_determinista
    , resumen := "Apertura de la causa a prueba de oficio o a petición de parte por el término de 6 días."
    , funcionesAsociadas := ["terminoPruebaDiasArt229", "pruebaEnTerminoArt229"] }
  , { unidadId := "art-230", categoria := .regla_determinista
    , resumen := "Término de 5 días para dictar resolución cuando no se solicita término de prueba."
    , funcionesAsociadas := ["terminoResolucionPrimeraInstanciaDiasArt230_231", "resolucionPrimeraInstanciaEnTerminoArt230_231"] }
  , { unidadId := "art-231", categoria := .regla_determinista
    , resumen := "Término de 5 días para dictar resolución una vez vencido el término de prueba."
    , funcionesAsociadas := ["terminoResolucionPrimeraInstanciaDiasArt230_231", "resolucionPrimeraInstanciaEnTerminoArt230_231"] }
  , { unidadId := "art-232", categoria := .regla_determinista
    , resumen := "Apelación jerárquica en término de 3 días (solo primera instancia) y resolución superior en término de 8 días."
    , funcionesAsociadas := ["terminoApelacionDiasArt232", "terminoResolucionSegundaInstanciaDiasArt232", "apelacionEnTerminoArt232", "resolucionSegundaInstanciaEnTerminoArt232"] }
  , { unidadId := "art-233", categoria := .no_operativa
    , resumen := "Ejecución coactiva por el MSP tras ejecutoria de la resolución y emisión de orden de pago."
    , funcionesAsociadas := [] }
  , { unidadId := "art-234", categoria := .no_operativa
    , resumen := "Entrega a beneficencia provincial de bienes comisados utilizables."
    , funcionesAsociadas := [] }
  , { unidadId := "art-235", categoria := .no_operativa
    , resumen := "Destrucción en acta de bienes comisados no utilizables."
    , funcionesAsociadas := [] }
  , { unidadId := "art-236", categoria := .no_operativa
    , resumen := "Norma de supletoriedad a los Códigos Penal, Civil y de Procedimiento."
    , funcionesAsociadas := [] }
  , { unidadId := "art-237", categoria := .no_operativa
    , resumen := "Compatibilidad de sanciones sanitarias con responsabilidad civil, administrativa y penal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-238", categoria := .regla_determinista
    , resumen := "Regla de acumulación: en concurrencia de infracciones se juzga por todas las cometidas."
    , funcionesAsociadas := ["sancionArticuloArt241_256"] }
  , { unidadId := "art-239", categoria := .regla_determinista
    , resumen := "Agravante por reincidencia sancionada con el doble del máximo de la sanción."
    , funcionesAsociadas := ["multaConReincidenciaSBUArt239"] }
  , { unidadId := "art-240", categoria := .definicion
    , resumen := "Catálogo de cinco tipos de sanciones administrativas sanitarias."
    , funcionesAsociadas := ["sancionArticuloArt241_256"] }
  , { unidadId := "art-241", categoria := .regla_determinista
    , resumen := "Multa de 1 SBU por incumplimientos listados (incluye referencia anómala al derogado Art. 115)."
    , funcionesAsociadas := ["sancionArticuloArt241_256"] }
  , { unidadId := "art-242", categoria := .regla_determinista
    , resumen := "Multa de 1 SBU y clausura temporal o definitiva (incluye referencia anómala al derogado Art. 40)."
    , funcionesAsociadas := ["sancionArticuloArt241_256"] }
  , { unidadId := "art-243", categoria := .regla_determinista
    , resumen := "Multa de 5 SBU por incumplimiento de Arts. 50, 57, 60, 74 inc. 1, 90, 118, 163, 175, 184 y 202 b)."
    , funcionesAsociadas := ["sancionArticuloArt241_256"] }
  , { unidadId := "art-244", categoria := .regla_determinista
    , resumen := "Multa de 5 SBU y clausura temporal o definitiva por Arts. 105, 109, 166, 169, 172, 174, 178, 194, 200 y 212."
    , funcionesAsociadas := ["sancionArticuloArt241_256"] }
  , { unidadId := "art-245", categoria := .regla_determinista
    , resumen := "Multa de 5 SBU y decomiso por incumplimiento de Arts. 125 y 153 inc. 1."
    , funcionesAsociadas := ["sancionArticuloArt241_256"] }
  , { unidadId := "art-246", categoria := .regla_determinista
    , resumen := "Multa de 10 SBU (incluye referencia anómala al derogado Art. 41)."
    , funcionesAsociadas := ["sancionArticuloArt241_256"] }
  , { unidadId := "art-247", categoria := .regla_determinista
    , resumen := "Multa de 10 SBU y clausura temporal o definitiva (incluye referencia anómala al derogado Art. 116)."
    , funcionesAsociadas := ["sancionArticuloArt241_256"] }
  , { unidadId := "art-248", categoria := .regla_determinista
    , resumen := "Multa de 10 SBU, decomiso y clausura temporal o definitiva (incluye referencia anómala al derogado Art. 42)."
    , funcionesAsociadas := ["sancionArticuloArt241_256"] }
  , { unidadId := "art-249", categoria := .regla_determinista
    , resumen := "Multa de 20 SBU por incumplimiento de Arts. 27 inc. 2, 75, 162 y 202 d)."
    , funcionesAsociadas := ["sancionArticuloArt241_256"] }
  , { unidadId := "art-250", categoria := .regla_determinista
    , resumen := "Multa de 20 SBU y clausura temporal o definitiva (incluye referencia anómala al derogado Art. 149)."
    , funcionesAsociadas := ["sancionArticuloArt241_256"] }
  , { unidadId := "art-251", categoria := .regla_determinista
    , resumen := "Multa de 20 SBU, decomiso y clausura temporal o definitiva por Arts. 150 y 151."
    , funcionesAsociadas := ["sancionArticuloArt241_256"] }
  , { unidadId := "art-252", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-253", categoria := .regla_determinista
    , resumen := "Suspensión profesional, multa de 100 SBU y clausura definitiva por patentes genéticas o clonación (Arts. 213–214)."
    , funcionesAsociadas := ["sancionArticuloArt241_256"] }
  , { unidadId := "art-254", categoria := .regla_determinista
    , resumen := "Multa de 5 SBU por falta de permiso en establecimientos o plantas industriales (Arts. 130 y 134)."
    , funcionesAsociadas := ["sancionArticuloArt241_256"] }
  , { unidadId := "art-255", categoria := .regla_determinista
    , resumen := "Suspensión del ejercicio profesional por 5 años y clausura temporal o definitiva por violar el Art. 210."
    , funcionesAsociadas := ["suspensionProfesionalArt255Anios", "sancionArticuloArt241_256"] }
  , { unidadId := "art-256", categoria := .regla_determinista
    , resumen := "Clausura temporal o definitiva por incumplir responsabilidad técnica profesional del Art. 185."
    , funcionesAsociadas := ["sancionArticuloArt241_256"] }
  , { unidadId := "art-257", categoria := .no_operativa
    , resumen := "Asignación territorial del producto de multas al mejoramiento de servicios de salud provinciales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-258", categoria := .no_operativa
    , resumen := "Libre acceso de autoridades sanitarias a establecimientos inspeccionados con auxilio de Fuerza Pública."
    , funcionesAsociadas := [] }
  , { unidadId := "art-259", categoria := .definicion
    , resumen := "Glosario legal de 41 conceptos sanitarios, incluyendo enfermedades catastróficas y raras/huérfanas (frontera abierta)."
    , funcionesAsociadas := ["esDefinicionOperativaArt259", "fronteraArt259EnfermedadRara"] }
  , { unidadId := "disposicion-general-primera", categoria := .no_operativa
    , resumen := "Pago reglamentario de tasas y derechos por permisos, licencias, registros e inspecciones."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera-a", categoria := .regla_determinista
    , resumen := "Ejecución por el MIES de programas de protección social para familias con enfermedades raras o catastróficas."
    , funcionesAsociadas := ["atencionEnfermedadRaraPrioritariaArt69_1_5"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días para que el Presidente de la República dicte el Reglamento General."
    , funcionesAsociadas := ["plazoReglamentoDiasDG2", "reglamentoEnPlazoDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .no_operativa
    , resumen := "Derogatoria expresa del Código de la Salud (1971) y normas sanitarias anteriores."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .no_operativa
    , resumen := "Reformas a Ley de Genéricos, Derechos del Paciente, Registro Civil (remite al derogado Art. 83), Sangre y Aduanas."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista
    , resumen := "Obligación de contar al menos con 1 hospital público de tercer nivel en toda capital de provincia."
    , funcionesAsociadas := ["minimoHospitalTercerNivelPorCapitalDG5", "capitalProvinciaCumpleHospitalDG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .no_operativa
    , resumen := "Prohibición constitucional de paralizar el servicio público de salud."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-unica", categoria := .no_operativa
    , resumen := "Ultraactividad de reglamentos vigentes en lo que no se opongan a la Ley."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista
    , resumen := "Actualización de lista de enfermedades raras al menos cada 2 años y emisión de normativa técnica en 180 días."
    , funcionesAsociadas := ["frecuenciaActualizacionRarasAniosDT1", "plazoNormativaRarasDiasDT1", "listaRarasActualizadaEnPlazoDT1", "normativaRarasEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .no_operativa
    , resumen := "Traspaso de programas de enfermedades catastróficas al Ministerio de Salud Pública."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .no_operativa
    , resumen := "Reclasificación presupuestaria por el Ministerio de Finanzas para cobertura de enfermedades raras y catastróficas."
    , funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_urgencia_y_emergencia_dispensan_consentimiento_art7 :
    ∀ (b : Bool),
      requiereConsentimientoPrevioArt7 .urgencia b = false ∧
      requiereConsentimientoPrevioArt7 .emergencia b = false ∧
      requiereConsentimientoPrevioArt7 .riesgoVitalInminente b = false := by
  intro b
  exact ⟨rfl, rfl, rfl⟩

theorem thm_productos_registro_estricto_no_exentos_por_bpm_art138 :
    ∀ (p : ProductoControlSanitario) (bpm : Bool),
      requiereRegistroSanitarioEstrictoArt137 p = true →
      regimenProductoSanitarioArt137_138 p bpm = .registroSanitario := by
  intro p bpm hp
  unfold regimenProductoSanitarioArt137_138
  rw [hp]
  rfl

theorem thm_descuento_publico_art163_monotono_y_acotado :
    ∀ (p1 p2 : CentavosUSD),
      p1.valor ≤ p2.valor →
      (descuentoMinimoPublicoCentavosArt163 p1).valor ≤
        (descuentoMinimoPublicoCentavosArt163 p2).valor ∧
      (descuentoMinimoPublicoCentavosArt163 p1).valor ≤ p1.valor := by
  intro p1 p2 hle
  refine ⟨?_, ?_⟩
  · unfold descuentoMinimoPublicoCentavosArt163
    exact aplicarPuntosBase_monotono p1.valor p2.valor descuentoMinimoPublicoBpsArt163 hle
  · unfold descuentoMinimoPublicoCentavosArt163 aplicarPuntosBase descuentoMinimoPublicoBpsArt163
    dsimp
    omega

theorem thm_consentimiento_paciente_no_exime_infraccion_art204 :
    ∀ (c : CausalInfraccionProfesionalArt202) (cons : Bool),
      configuraInfraccionProfesionalArt202_204 c true true cons = true := by
  intro c cons
  rfl

theorem thm_reincidencia_duplica_multa_art239 :
    ∀ (m : SBU),
      (multaConReincidenciaSBUArt239 m true).cantidad = 2 * m.cantidad ∧
      (multaConReincidenciaSBUArt239 m false).cantidad = m.cantidad := by
  intro m
  exact ⟨rfl, rfl⟩

theorem thm_segunda_instancia_inapelable_art232 :
    ∀ (dias : Dias),
      apelacionEnTerminoArt232 dias false = false := by
  intro dias
  rfl

theorem thm_anomalia_art225_omite_art253_e_incluye_derogado_art252 :
    autoridadPrimeraInstanciaArt225 .art253 = none ∧
    autoridadPrimeraInstanciaArt225 .art252 = some .directorGeneralSalud ∧
    sancionArticuloArt241_256 .art252 = none ∧
    sancionArticuloArt241_256 .art253 = some ⟨⟨100⟩, .definitivaObligatoria, false, true, ⟨0⟩⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem thm_practica_rural_prohibida_en_hospitales_urbanos_art197 :
    ∀ (a : Anios) (rem : Bool),
      practicaRuralValidaArt197 a .segundoNivelUrbano rem = false ∧
      practicaRuralValidaArt197 a .tercerNivelUrbano rem = false := by
  intro a rem
  cases rem <;> simp [practicaRuralValidaArt197]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Título Preliminar y Libro I
    sujetoSistemaNacionalSaludArt2 true = true ∧
    definicionSaludArt3 true true true = true ∧
    autoridadRectoraSaludArt4 .ministroSaludPublica = true ∧
    orientacionRecursosSaludArt5 true = true ∧
    competenciaMSP_Art6 .ministroSaludPublica false = true ∧
    requiereConsentimientoPrevioArt7 .ordinaria false = true ∧
    cumpleDeberesSaludArt8 true true true = true ∧
    responsabilidadEstadoMedicamentosArt9 true true = true ∧
    -- Art. 12 (2/3/4 meses), Art. 17 (5/6/7 meses; 1/2/3 años), Art. 19-37
    produccionComunicacionEnPlazoArt12 ⟨2⟩ = true ∧
    produccionComunicacionEnPlazoArt12 ⟨3⟩ = true ∧
    produccionComunicacionEnPlazoArt12 ⟨4⟩ = false ∧
    etapaLactanciaExclusivaArt17 ⟨5⟩ = true ∧
    etapaLactanciaExclusivaArt17 ⟨6⟩ = true ∧
    etapaLactanciaExclusivaArt17 ⟨7⟩ = false ∧
    etapaProlongacionLactanciaArt17 ⟨1⟩ = true ∧
    etapaProlongacionLactanciaArt17 ⟨2⟩ = true ∧
    etapaProlongacionLactanciaArt17 ⟨3⟩ = false ∧
    requiereSustitutivoLacteoVIHArt17 true true = true ∧
    salYodadaAptaConsumoArt19 true = true ∧
    atencionPrioritariaSinPagoArt22 true false = true ∧
    anticonceptivoImportadoAptoArt24 true true true = true ∧
    practicaTradicionalPermitidaArt25 false = true ∧
    interrupcionEmbarazoPermitidaArt29 true false = true ∧
    atencionViolenciaSexualCompletaArt32 true true true true = true ∧
    institucionCumplePlanDesastresArt37 true = true ∧
    -- Art. 45-57 (alcohol 17/18/19 años; vacunas 47/48/49 horas)
    tabacaleraExtranjeraHabilitadaArt45 true = true ∧
    entregaAlcoholPermitidaArt47 ⟨17⟩ .domicilioOPrivadoAutorizado = false ∧
    entregaAlcoholPermitidaArt47 ⟨18⟩ .domicilioOPrivadoAutorizado = true ∧
    entregaAlcoholPermitidaArt47 ⟨19⟩ .domicilioOPrivadoAutorizado = true ∧
    entregaAlcoholPermitidaArt47 ⟨25⟩ .establecimientoEducativo = false ∧
    publicidadAlcoholLicitaArt48 false false false = true ∧
    envaseAlcoholConformeArt49 true = true ∧
    consumoAlcoholPermitidoArt50 .institucionPublica false = false ∧
    psicotropicoEstupefacienteLicitoArt51 true true = true ∧
    biologicoImportadoAptoArt55 true false true true = true ∧
    ingresoBancoVacunasEnPlazoArt57 ⟨47⟩ true = true ∧
    ingresoBancoVacunasEnPlazoArt57 ⟨48⟩ true = true ∧
    ingresoBancoVacunasEnPlazoArt57 ⟨49⟩ true = false ∧
    vacunacionGratuitaAutorizadaArt58_60 true false true true = true := by
  decide

example :
    -- Arts. 61-94 (71/72/73 horas; 29/30/31 días; 3/4/5 consanguinidad; 1/2/3 afinidad)
    notificacionEpidemiologicaValidaArt61 true true = true ∧
    atencionVIHGarantizadaArt67 true true = true ∧
    coberturaSegurosEnfermedadRaraValidaArt69_2c true true = false ∧
    atencionEnfermedadRaraPrioritariaArt69_1_5 true true = true ∧
    provisionSangreObligatoriaArt70 true false = true ∧
    cobroSangreLicitoArt74 false true = true ∧
    pruebasSangreCompletasArt75 true true true = true ∧
    transfusionLicitaArt76_78 true false true true = true ∧
    exportacionSangrePermitidaArt79_80 true true false = true ∧
    comercializacionOrganosLicitaArt81 false = true ∧
    xenotrasplantePermitidoArt86 true true true = true ∧
    infraestructuraFunerariaHabilitadaArt87 true true true = true ∧
    cadaverMantenidoEnReglaArt88 ⟨71⟩ false false false = true ∧
    cadaverMantenidoEnReglaArt88 ⟨72⟩ false false false = true ∧
    cadaverMantenidoEnReglaArt88 ⟨73⟩ false false false = false ∧
    procedeDonacionCadaverArt89 ⟨29⟩ false true = false ∧
    procedeDonacionCadaverArt89 ⟨30⟩ false true = true ∧
    procedeDonacionCadaverArt89 ⟨31⟩ false true = true ∧
    inhumacionOCremacionPermitidaArt90 true = true ∧
    necropsiaObligatoriaArt94 false false false false true 3 5 = true ∧
    necropsiaObligatoriaArt94 false false false false true 4 5 = true ∧
    necropsiaObligatoriaArt94 false false false false true 5 5 = false ∧
    necropsiaObligatoriaArt94 false false false false true 5 1 = true ∧
    necropsiaObligatoriaArt94 false false false false true 5 2 = true ∧
    necropsiaObligatoriaArt94 false false false false true 5 3 = false ∧
    -- Ambiente, trabajo, fauna (Arts. 96-128)
    aguaPotableAptaArt96 true true = true ∧
    eliminacionDesechosAguasPermitidaArt103_105 true true true = true ∧
    exposicionRadiacionPermitidaArt109_110 true true true = true ∧
    proteccionLaboralSaludArt118_121 true true true true = true ∧
    tenenciaFaunaDomesticaLicitaArt123_126 true false false = true ∧
    empresaControlPlagasAutorizadaArt128 true true = true := by
  decide

example :
    -- Control sanitario, medicamentos, farmacias (Arts. 130-179)
    -- Fronteras: 1 año permiso, 5 años registro, 1 año inactividad, 15% (1500 bps), 12h farmacia, 60d canje
    permisoFuncionamientoVigenteArt130 ⟨1⟩ true = true ∧
    permisoFuncionamientoVigenteArt130 ⟨2⟩ true = false ∧
    regimenProductoSanitarioArt137_138 .alimentoProcesado true = .exentoPorCertificadoBPM ∧
    regimenProductoSanitarioArt137_138 .medicamentoGeneral true = .registroSanitario ∧
    vigenciaConcedidaCumpleMinimoArt139 ⟨4⟩ = false ∧
    vigenciaConcedidaCumpleMinimoArt139 ⟨5⟩ = true ∧
    vigenciaConcedidaCumpleMinimoArt139 ⟨6⟩ = true ∧
    patenteEsRequisitoRegistroArt139 = false ∧
    importacionProductoPermitidaArt135_144 false .emergenciaSanitaria = true ∧
    comercializacionProductoValidaArt140_143 true true false = true ∧
    alimentoAptoComercializacionArt146_151 true true true true = true ∧
    debeCancelarRegistroPorInactividadArt155 ⟨1⟩ = true ∧
    debeCancelarRegistroPorInactividadArt155 ⟨2⟩ = true ∧
    precioMedicamentoImportadoValidoArt160_161 false ⟨1000⟩ ⟨1000⟩ = true ∧
    descuentoMinimoPublicoCentavosArt163 ⟨10000⟩ = ⟨1500⟩ ∧
    ventaInstitucionPublicaCumpleDescuentoArt163 ⟨10000⟩ ⟨8500⟩ = true ∧
    ventaInstitucionPublicaCumpleDescuentoArt163 ⟨10000⟩ ⟨8501⟩ = false ∧
    farmaciaOperaEnReglaArt166 ⟨11⟩ true true true = false ∧
    farmaciaOperaEnReglaArt166 ⟨12⟩ true true true = true ∧
    farmaciaOperaEnReglaArt166 ⟨13⟩ true true true = true ∧
    recetaMedicaValidaArt167_168 .medico true true true = true ∧
    medicamentoAptoParaVentaArt170_174 true true true true false = true ∧
    avisoCanjeCaducidadOportunoArt175 ⟨59⟩ = false ∧
    avisoCanjeCaducidadOportunoArt175 ⟨60⟩ = true ∧
    avisoCanjeCaducidadOportunoArt175 ⟨61⟩ = true ∧
    servicioFarmaceuticoPermitidoArt165_172 .farmacia true = false := by
  decide

example :
    -- Servicios, profesiones, genética, procedimiento y sanciones (Arts. 180-259 y Disposiciones)
    -- Fronteras: 1 año rural, 3 años comisario, 3 boletas, 6d prueba, 5d res, 3d apel, 8d sup, SBU 1/5/10/20/100, 5a susp, 90d reg, 1 hosp, 2a/180d raras
    servicioSaludHabilitadoArt180_185 true true true true = true ∧
    atencionEmergenciaLicitaArt186_187 true false = true ∧
    medicinaAlternativaHabilitadaArt192 true true true = true ∧
    practicaRuralValidaArt197 ⟨1⟩ .unidadRuralOUrbanoMarginal true = true ∧
    practicaRuralValidaArt197 ⟨2⟩ .unidadRuralOUrbanoMarginal true = true ∧
    tituloHabilitadoEjercicioArt194_198 true true false = true ∧
    configuraInfraccionProfesionalArt202_204 .impericia true true true = true ∧
    pruebaGeneticaLicitaArt210_211 .trasplantes true true = true ∧
    intervencionGeneticaLicitaArt212_214 false false true = true ∧
    comisarioSaludCalificadoArt218 true ⟨2⟩ = false ∧
    comisarioSaludCalificadoArt218 true ⟨3⟩ = true ∧
    comisarioSaludCalificadoArt218 true ⟨4⟩ = true ∧
    ambitoAutoridadSaludArt219 .directorProvincialSalud = .provincial ∧
    citacionPorBoletasValidaArt227 2 true = false ∧
    citacionPorBoletasValidaArt227 3 true = true ∧
    citacionPorBoletasValidaArt227 4 true = true ∧
    pruebaEnTerminoArt229 ⟨5⟩ = true ∧
    pruebaEnTerminoArt229 ⟨6⟩ = true ∧
    pruebaEnTerminoArt229 ⟨7⟩ = false ∧
    resolucionPrimeraInstanciaEnTerminoArt230_231 ⟨4⟩ = true ∧
    resolucionPrimeraInstanciaEnTerminoArt230_231 ⟨5⟩ = true ∧
    resolucionPrimeraInstanciaEnTerminoArt230_231 ⟨6⟩ = false ∧
    apelacionEnTerminoArt232 ⟨2⟩ true = true ∧
    apelacionEnTerminoArt232 ⟨3⟩ true = true ∧
    apelacionEnTerminoArt232 ⟨4⟩ true = false ∧
    resolucionSegundaInstanciaEnTerminoArt232 ⟨7⟩ = true ∧
    resolucionSegundaInstanciaEnTerminoArt232 ⟨8⟩ = true ∧
    resolucionSegundaInstanciaEnTerminoArt232 ⟨9⟩ = false := by
  decide

example :
    sancionArticuloArt241_256 .art241 = some ⟨⟨1⟩, .ninguna, false, false, ⟨0⟩⟩ ∧
    sancionArticuloArt241_256 .art242 = some ⟨⟨1⟩, .temporalODefinitiva, false, false, ⟨0⟩⟩ ∧
    sancionArticuloArt241_256 .art243 = some ⟨⟨5⟩, .ninguna, false, false, ⟨0⟩⟩ ∧
    sancionArticuloArt241_256 .art244 = some ⟨⟨5⟩, .temporalODefinitiva, false, false, ⟨0⟩⟩ ∧
    sancionArticuloArt241_256 .art245 = some ⟨⟨5⟩, .ninguna, true, false, ⟨0⟩⟩ ∧
    sancionArticuloArt241_256 .art246 = some ⟨⟨10⟩, .ninguna, false, false, ⟨0⟩⟩ ∧
    sancionArticuloArt241_256 .art247 = some ⟨⟨10⟩, .temporalODefinitiva, false, false, ⟨0⟩⟩ ∧
    sancionArticuloArt241_256 .art248 = some ⟨⟨10⟩, .temporalODefinitiva, true, false, ⟨0⟩⟩ ∧
    sancionArticuloArt241_256 .art249 = some ⟨⟨20⟩, .ninguna, false, false, ⟨0⟩⟩ ∧
    sancionArticuloArt241_256 .art250 = some ⟨⟨20⟩, .temporalODefinitiva, false, false, ⟨0⟩⟩ ∧
    sancionArticuloArt241_256 .art251 = some ⟨⟨20⟩, .temporalODefinitiva, true, false, ⟨0⟩⟩ ∧
    sancionArticuloArt241_256 .art253 = some ⟨⟨100⟩, .definitivaObligatoria, false, true, ⟨0⟩⟩ ∧
    sancionArticuloArt241_256 .art254 = some ⟨⟨5⟩, .ninguna, false, false, ⟨0⟩⟩ ∧
    sancionArticuloArt241_256 .art255 = some ⟨⟨0⟩, .temporalODefinitiva, false, true, ⟨5⟩⟩ ∧
    sancionArticuloArt241_256 .art256 = some ⟨⟨0⟩, .temporalODefinitiva, false, false, ⟨0⟩⟩ ∧
    multaConReincidenciaSBUArt239 ⟨10⟩ true = ⟨20⟩ ∧
    esDefinicionOperativaArt259 .catastrofica true true = true ∧
    reglamentoEnPlazoDG2 ⟨89⟩ = true ∧
    reglamentoEnPlazoDG2 ⟨90⟩ = true ∧
    reglamentoEnPlazoDG2 ⟨91⟩ = false ∧
    capitalProvinciaCumpleHospitalDG5 0 = false ∧
    capitalProvinciaCumpleHospitalDG5 1 = true ∧
    capitalProvinciaCumpleHospitalDG5 2 = true ∧
    debeCancelarRegistroPorInactividadArt155 ⟨0⟩ = false ∧
    practicaRuralValidaArt197 ⟨0⟩ .unidadRuralOUrbanoMarginal true = false ∧
    permisoFuncionamientoVigenteArt130 ⟨0⟩ true = true ∧
    listaRarasActualizadaEnPlazoDT1 ⟨1⟩ = true ∧
    listaRarasActualizadaEnPlazoDT1 ⟨2⟩ = true ∧
    listaRarasActualizadaEnPlazoDT1 ⟨3⟩ = false ∧
    normativaRarasEnPlazoDT1 ⟨179⟩ = true ∧
    normativaRarasEnPlazoDT1 ⟨180⟩ = true ∧
    normativaRarasEnPlazoDT1 ⟨181⟩ = false ∧
    leyVigenteDesdeRO true = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_Salud
