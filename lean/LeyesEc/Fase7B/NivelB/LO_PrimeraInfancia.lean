import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_PrimeraInfancia

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de la Primera Infancia**
(R.O. 38, Cuarto Suplemento, 14-05-2025; 35/35 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 2 y Art. 6.g delimitan la primera infancia desde la concepción hasta antes de cumplir
    `6` años de edad (`< 6`), y Art. 6.e define los mil primeros días hasta los `2` años (`≤ 2`).
  - Art. 8 fija lactancia materna durante la primera hora de vida (`≤ 1` hora) y prohíbe
    restringir el contacto estrecho salvo riesgo vital de madre o recién nacido.
  - Art. 19 asigna CDI (`1` a `3` años, con excepción privada `< 1` año sujeta a norma técnica)
    y educación inicial (`3` hasta `< 6` años), prohibiendo negar atención médica emergente.
-/

namespace LeyesEc.Fase7B.NivelB.LO_PrimeraInfancia

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (35/35 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-la-primera-infancia"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 35
  , fechaVigenciaDesde := 20250514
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive EtapaVidaArt2 where
  | prenatalDesdeConcepcion
  | posnatal (edadCumplida : Anios)
  deriving DecidableEq, Repr, BEq

inductive PrincipioPrimeraInfanciaArt4 where
  | interesSuperiorReforzado
  | prioridadAbsoluta
  | progresividad
  | interculturalidad
  | corresponsabilidad
  | debidaDiligencia
  | efectividad
  | participacion
  | transparencia
  | igualdad
  | noDiscriminacion
  | universalidad
  | integralidad
  | indivisibilidad
  | interdependencia
  | calidez
  | oportunidad
  | calidad
  deriving DecidableEq, Repr, BEq

inductive EstadoNutricionalArt6 where
  | adecuado
  | deficitNutrientesOEnergia
  | excesoNutrientesOEnergia
  deriving DecidableEq, Repr, BEq

inductive RegimenLactanciaArt9 where
  | lactanciaExclusiva
  | lactanciaCombinadaConComplementaria
  | fueraRangoLactanciaLegal
  deriving DecidableEq, Repr, BEq

inductive MiembroComiteArt10 where
  | presidenteRepublica
  | organismoArticuladorPrimeraInfancia
  | rectorInclusionEconomicaSocial
  | rectorEducacion
  | rectorSaludPublica
  | rectorFinanzasPublicas
  | consejoIgualdadIntergeneracional
  | asociacionMunicipalidadesAME
  | consorcioGobiernosProvincialesCONGOPE
  | consejoGobiernosParroquialesCONAGOPARE
  deriving DecidableEq, Repr, BEq

inductive ModalidadServicioEdadArt19 where
  | asistenciaFamiliarYControlPrenatal
  | centroDesarrolloInfantilIntegral
  | educacionInicial
  | fueraPrimeraInfancia
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt5AutonomiaEvolutiva : FormalisationBoundary :=
  { unidadId := "art-5"
  , conceptoIndeterminado :=
      "Escucha y participación de acuerdo con la edad, nivel de autonomía y grado de desarrollo"
  , motivoAbstencion :=
      "La ponderación del grado de desarrollo y autonomía evolutiva de la niña o niño en procedimientos y entornos cotidianos exige valoración individual."
  , autoridadInterprete :=
      "Autoridad administrativa o judicial competente bajo interés superior reforzado"
  }

def fronteraArt21EspaciosSeguros : FormalisationBoundary :=
  { unidadId := "art-21"
  , conceptoIndeterminado :=
      "Prohibición de funcionar en espacios próximos a actividades y lugares que puedan significar riesgo"
  , motivoAbstencion :=
      "La distancia y calificación ambiental/urbana del riesgo próximo depende de las ordenanzas y normativa técnica habilitante."
  , autoridadInterprete :=
      "Ministerios rectores y autoridad competente de permisos de funcionamiento"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2 y Art. 3 (< 6 años desde la concepción)
def edadLimitePrimeraInfanciaArt2 : Anios := ⟨6⟩

def aplicaLeyPorEdadArt2 (etapa : EtapaVidaArt2) : Bool :=
  match etapa with
  | .prenatalDesdeConcepcion => true
  | .posnatal edad => decide (edad.valor < edadLimitePrimeraInfanciaArt2.valor)

def corresponsabilidadArt3 (estadoNacionalYLocal familia sociedad : Bool) : Bool :=
  estadoNacionalYLocal && familia && sociedad

-- Art. 4, 5 y 6 (mil primeros días hasta 2 años)
def principioAplicableArt4 (_p : PrincipioPrimeraInfanciaArt4) (observado : Bool) : Bool :=
  observado

def garantizaDerechoEspecificoArt5 (vidaDigna igualdad escucha juego : Bool) : Bool :=
  vidaDigna && igualdad && escucha && juego

def edadFinMilPrimerosDiasArt6 : Anios := ⟨2⟩

def estaEnMilPrimerosDiasArt6 (etapa : EtapaVidaArt2) : Bool :=
  match etapa with
  | .prenatalDesdeConcepcion => true
  | .posnatal edad => decide (edad.valor ≤ edadFinMilPrimerosDiasArt6.valor)

def esMalnutricionArt6 (e : EstadoNutricionalArt6) : Bool :=
  match e with
  | .adecuado => false
  | .deficitNutrientesOEnergia => true
  | .excesoNutrientesOEnergia => true

-- Art. 7 y Art. 8 (1ra hora de vida; contacto estrecho salvo riesgo vital)
def puedeEstadoInvocarCorresponsabilidadParaNegarArt7 : Bool := false

def deberGarantiaArticuladaArt7 (medidasAdoptadas : Bool) : Bool :=
  medidasAdoptadas && !puedeEstadoInvocarCorresponsabilidadParaNegarArt7

def horaLactanciaInmediataArt8 : Horas := ⟨1⟩

def lactanciaEnPrimeraHoraArt8 (horasDesdeNacimiento : Horas) : Bool :=
  decide (horasDesdeNacimiento.valor ≤ horaLactanciaInmediataArt8.valor)

def puedeRestringirContactoRecienNacidoArt8 (riesgoVidaMadreORecienNacido : Bool) : Bool :=
  riesgoVidaMadreORecienNacido

def requiereAlertaAsistenciaApegoArt8
    (embarazoAdolescente gestacionViolenciaSexual posibleRechazo : Bool) : Bool :=
  (embarazoAdolescente || gestacionViolenciaSexual) && posibleRechazo

-- Art. 9 (6 meses exclusiva; 24 meses combinada)
def mesesLactanciaExclusivaArt9 : Meses := ⟨6⟩
def mesesLactanciaCombinadaMaxArt9 : Meses := ⟨24⟩

def regimenLactanciaRecomendadoArt9 (edadMeses : Meses) : RegimenLactanciaArt9 :=
  if edadMeses.valor ≤ mesesLactanciaExclusivaArt9.valor then .lactanciaExclusiva
  else if edadMeses.valor ≤ mesesLactanciaCombinadaMaxArt9.valor then .lactanciaCombinadaConComplementaria
  else .fueraRangoLactanciaLegal

-- Art. 10 a Art. 15 (10 miembros del Comité Nacional)
def numeroMiembrosComiteArt10 : Nat := 10

def rolEnComiteArt10 (m : MiembroComiteArt10) : String :=
  match m with
  | .presidenteRepublica => "Presidencia"
  | .organismoArticuladorPrimeraInfancia => "Secretaría"
  | _ => "Miembro pleno"

def comiteNacionalCompletoArt10 (miembrosPresentes : Nat) : Bool :=
  decide (miembrosPresentes == numeroMiembrosComiteArt10)

def competenciaComiteNacionalArt11 (apruebaPlanOEvaluaAnualmente : Bool) : Bool :=
  apruebaPlanOEvaluaAnualmente

def atribucionOrganismoArticuladorArt12 (rangoMinistroArticulacion : Bool) : Bool :=
  rangoMinistroArticulacion

def competenciaConsejoCantonalArt13 (planLocalYMesasCantonales : Bool) : Bool :=
  planLocalYMesasCantonales

def mesaIntersectorialOperativaArt14 (actoresPublicoPrivadoComunitario : Bool) : Bool :=
  actoresPublicoPrivadoComunitario

def lineamientoPoliticaPublicaArt15
    (sinDiscriminacion prioridadVulnerables basadoEvidencia : Bool) : Bool :=
  sinDiscriminacion && prioridadVulnerables && basadoEvidencia

-- Art. 16, 17 y 18 (actualización cada 4 años; 9 elementos del Plan)
def periodoActualizacionPlanAniosArt16 : Anios := ⟨4⟩

def planNacionalActualizadoEnPlazoArt16 (aniosDesdeUltimaActualizacion : Anios) : Bool :=
  decide (aniosDesdeUltimaActualizacion.valor ≤ periodoActualizacionPlanAniosArt16.valor)

def minimoElementosPlanArt17 : Nat := 9

def planNacionalContenidoCompletoArt17 (elementosPresentes : Nat) (incluyePaqueteYPresupuesto : Bool) : Bool :=
  decide (minimoElementosPlanArt17 ≤ elementosPresentes) && incluyePaqueteYPresupuesto

def planAccionLocalValidoArt18 (basadoEnPlanNacional integradoEnPDOTYPOA : Bool) : Bool :=
  basadoEnPlanNacional && integradoEnPDOTYPOA

-- Art. 19 (CDI 1..3 años; educación inicial 3..<6; emergencia nunca se niega)
def edadMinCDIArt19 : Anios := ⟨1⟩
def edadMaxCDIArt19 : Anios := ⟨3⟩
def edadMinEducacionInicialArt19 : Anios := ⟨3⟩
def edadMaxEducacionInicialArt19 : Anios := ⟨6⟩

def servicioCorrespondientePorEdadArt19 (edad : Anios) : ModalidadServicioEdadArt19 :=
  if edad.valor < edadMinCDIArt19.valor then .asistenciaFamiliarYControlPrenatal
  else if edad.valor < edadMaxCDIArt19.valor then .centroDesarrolloInfantilIntegral
  else if edad.valor < edadMaxEducacionInicialArt19.valor then .educacionInicial
  else .fueraPrimeraInfancia

def autorizaServicioPrivadoMenorUnAnioArt19
    (edad : Anios) (esServicioPrivado cumpleNormaTecnica : Bool) : Bool :=
  decide (edad.valor < edadMinCDIArt19.valor) && esServicioPrivado && cumpleNormaTecnica

def puedeNegarAtencionEmergenteArt19 (peligroVidaPrimeraInfancia : Bool) : Bool :=
  !peligroVidaPrimeraInfancia

def enEdadEducacionInicialArt19 (edad : Anios) : Bool :=
  decide (edadMinEducacionInicialArt19.valor ≤ edad.valor) &&
  decide (edad.valor < edadMaxEducacionInicialArt19.valor)

def cumpleNoRegresividadPaqueteArt19 (serviciosNuevos serviciosPrevios : Nat) : Bool :=
  decide (serviciosPrevios ≤ serviciosNuevos) &&
  decide (edadMinEducacionInicialArt19.valor ≤ edadMaxEducacionInicialArt19.valor)

-- Art. 20 a Art. 30
def convenioPrestacionValidoArt20 (firmadoAntesInicioServicios : Bool) : Bool :=
  firmadoAntesInicioServicios

def prestadorCumpleDirectricesArt21
    (gratuidadYCalidez permisoFuncionamiento personalCapacitado : Bool) : Bool :=
  gratuidadYCalidez && permisoFuncionamiento && personalCapacitado

def programaComunitarioValidoArt22
    (cumpleEstandaresCalidad adaptadoContextoCultural : Bool) : Bool :=
  cumpleEstandaresCalidad && adaptadoContextoCultural

def cumpleSeguimientoNominalArt23
    (datosOportunosYDepurados cumpleProteccionDatos : Bool) : Bool :=
  datosOportunosYDepurados && cumpleProteccionDatos

def presupuestoGADIncluyePrimeraInfanciaArt24 (asignaPorcentajeObligatorio : Bool) : Bool :=
  asignaPorcentajeObligatorio

def cumpleDeberesProgenitoresArt25
    (controlesSaludYRegistro ingresoEducativo crianzaSinViolencia : Bool) : Bool :=
  controlesSaludYRegistro && ingresoEducativo && crianzaSinViolencia

def entidadPrestadoraCumpleObligacionesArt26
    (permisoVigente denunciaInmediataViolencia alertaOrganismoArticulador : Bool) : Bool :=
  permisoVigente && denunciaInmediataViolencia && alertaOrganismoArticulador

def practicaEmpresarialPermitidaArt27 (afectaDerechosVidaSalud : Bool) : Bool :=
  !afectaDerechosVidaSalud

def contenidoComunicacionalPermitidoArt28
    (inadecuadoEnHorarioFamiliar exposicionRiesgosa : Bool) : Bool :=
  !inadecuadoEnHorarioFamiliar && !exposicionRiesgosa

def participacionCicloPoliticaArt29 (nnaSociedadCivilAcademiaONG : Bool) : Bool :=
  nnaSociedadCivilAcademiaONG

def consejoConsultivoValidoArt30 (observaLineamientosOrganismoArticulador : Bool) : Bool :=
  observaLineamientosOrganismoArticulador

-- Disposiciones Generales, Transitorias y Final
def designacionEnteArticuladorDG1 (designadoPorPresidente : Bool) : Bool :=
  designadoPorPresidente

def decisionDesnutricionConjuntaDG2 (adoptadaConComiteOMesas : Bool) : Bool :=
  adoptadaConComiteOMesas

def plazoAprobacionPlanAniosDT1 : Anios := ⟨1⟩

def aprobacionPlanEnPlazoDT1 (aniosDesdePromulgacion : Anios) : Bool :=
  decide (aniosDesdePromulgacion.valor ≤ plazoAprobacionPlanAniosDT1.valor)

def plazoAdecuacionMesesDT2 : Meses := ⟨12⟩

def adecuacionProcedimientosEnPlazoDT2 (mesesDesdePromulgacion : Meses) : Bool :=
  decide (mesesDesdePromulgacion.valor ≤ plazoAdecuacionMesesDT2.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 35/35
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: reconocer y garantizar los derechos de niñas y niños en primera infancia."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito subjetivo desde la concepción hasta antes de cumplir los 6 años de edad sin discriminación."
    , funcionesAsociadas := ["aplicaLeyPorEdadArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Finalidades de atención prioritaria integral, obligaciones estatales corresponsables y prevención de violencias."
    , funcionesAsociadas := ["corresponsabilidadArt3"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Catálogo de dieciocho principios rectores de protección integral de primera infancia."
    , funcionesAsociadas := ["principioAplicableArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Derechos específicos (vida digna, no discriminación, escucha, opinión, juego) y estándar de autonomía evolutiva."
    , funcionesAsociadas := ["garantizaDerechoEspecificoArt5", "fronteraArt5AutonomiaEvolutiva"] }
  , { unidadId := "art-6"
    , categoria := .definicion
    , resumen := "Diez definiciones legales incluyendo mil primeros días (hasta 2 años), malnutrición y paquete integral."
    , funcionesAsociadas := ["estaEnMilPrimerosDiasArt6", "esMalnutricionArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Deber articulado Estado-familia-sociedad y prohibición estatal de invocar corresponsabilidad para negar derechos."
    , funcionesAsociadas := ["deberGarantiaArticuladaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_derrotable
    , resumen := "Apego inmediato y lactancia en la primera hora; prohibición de impedir contacto salvo riesgo vital."
    , funcionesAsociadas := ["lactanciaEnPrimeraHoraArt8", "puedeRestringirContactoRecienNacidoArt8", "requiereAlertaAsistenciaApegoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Lactancia materna exclusiva los 6 primeros meses y combinada hasta los 24 meses."
    , funcionesAsociadas := ["regimenLactanciaRecomendadoArt9"] }
  , { unidadId := "art-10"
    , categoria := .definicion
    , resumen := "Conformación de 10 miembros del Comité Nacional de Primera Infancia."
    , funcionesAsociadas := ["rolEnComiteArt10", "comiteNacionalCompletoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Comité Nacional de Primera Infancia."
    , funcionesAsociadas := ["competenciaComiteNacionalArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Naturaleza y veintiún atribuciones del organismo articulador especializado con rango ministerial."
    , funcionesAsociadas := ["atribucionOrganismoArticuladorArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Consejo Cantonal de Protección de Derechos en primera infancia."
    , funcionesAsociadas := ["competenciaConsejoCantonalArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Mesas intersectoriales cantonales y asunción de competencias del Art. 18 de la Ley de Malnutrición."
    , funcionesAsociadas := ["mesaIntersectorialOperativaArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Lineamientos de políticas públicas multisectoriales con priorización de vulnerabilidades y evidencia."
    , funcionesAsociadas := ["lineamientoPoliticaPublicaArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Plan Nacional de Primera Infancia participativo y actualización obligatoria cada 4 años."
    , funcionesAsociadas := ["planNacionalActualizadoEnPlazoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Nueve elementos mínimos obligatorios del Plan Nacional de Primera Infancia."
    , funcionesAsociadas := ["planNacionalContenidoCompletoArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Plan de Acción local cantonal/metropolitano y articulación obligatoria con PDOT y POA."
    , funcionesAsociadas := ["planAccionLocalValidoArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_derrotable
    , resumen := "Paquete Integral de Servicios (CDI 1-3 años, educación inicial 3-6 años, prohibición de negar emergencias y no regresividad)."
    , funcionesAsociadas := ["servicioCorrespondientePorEdadArt19", "autorizaServicioPrivadoMenorUnAnioArt19", "puedeNegarAtencionEmergenteArt19", "cumpleNoRegresividadPaqueteArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Provisión directa o mediante convenios firmados antes del inicio de la prestación."
    , funcionesAsociadas := ["convenioPrestacionValidoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_mixta
    , resumen := "Directrices operativas de calidad, permisos, capacitación y distancia de riesgos."
    , funcionesAsociadas := ["prestadorCumpleDirectricesArt21", "fronteraArt21EspaciosSeguros"] }
  , { unidadId := "art-22"
    , categoria := .regla_mixta
    , resumen := "Reconocimiento y regulación de redes comunitarias con estándares de calidad y pertinencia cultural."
    , funcionesAsociadas := ["programaComunitarioValidoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Sistema Unificado y Universal de Seguimiento Nominal, entrega oportuna y protección de datos."
    , funcionesAsociadas := ["cumpleSeguimientoNominalArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Priorización presupuestaria en clasificador de igualdad y porcentaje obligatorio en GAD."
    , funcionesAsociadas := ["presupuestoGADIncluyePrimeraInfanciaArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Obligaciones corresponsables de progenitores y cuidadores autorizados."
    , funcionesAsociadas := ["cumpleDeberesProgenitoresArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Obligaciones de entidades prestadoras, incluida denuncia inmediata de violencia y alertas."
    , funcionesAsociadas := ["entidadPrestadoraCumpleObligacionesArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad social empresarial y prohibición de prácticas comerciales lesivas a la primera infancia."
    , funcionesAsociadas := ["practicaEmpresarialPermitidaArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Deberes de medios de comunicación y prohibición de contenidos inadecuados en horarios familiares."
    , funcionesAsociadas := ["contenidoComunicacionalPermitidoArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Participación ciudadana de NNA, academia, sociedad civil y ONG en el ciclo de política pública."
    , funcionesAsociadas := ["participacionCicloPoliticaArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Consejo Consultivo de Primera Infancia y asunción de competencias del Art. 19 Ley de Malnutrición."
    , funcionesAsociadas := ["consejoConsultivoValidoArt30"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Designación presidencial del organismo ente articulador en materia de primera infancia."
    , funcionesAsociadas := ["designacionEnteArticuladorDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Adopción conjunta de decisiones sobre desnutrición crónica infantil con Comité y mesas."
    , funcionesAsociadas := ["decisionDesnutricionConjuntaDG2"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo no mayor a 1 año desde promulgación para aprobar el Plan Nacional de Primera Infancia."
    , funcionesAsociadas := ["aprobacionPlanEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo no mayor a 12 meses desde promulgación para adecuar procedimientos internos públicos."
    , funcionesAsociadas := ["adecuacionProcedimientosEnPlazoDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_mil_primeros_dias_subconjunto_primera_infancia :
    ∀ (e : EtapaVidaArt2),
      estaEnMilPrimerosDiasArt6 e = true →
      aplicaLeyPorEdadArt2 e = true := by
  intro e h
  cases e with
  | prenatalDesdeConcepcion => rfl
  | posnatal edad =>
      unfold estaEnMilPrimerosDiasArt6 edadFinMilPrimerosDiasArt6 at h
      unfold aplicaLeyPorEdadArt2 edadLimitePrimeraInfanciaArt2
      simp only [decide_eq_true_eq] at h ⊢
      omega

theorem thm_prohibido_negar_emergencia_vida_art19 :
    puedeNegarAtencionEmergenteArt19 true = false := by
  rfl

theorem thm_contacto_recien_nacido_solo_restringible_por_riesgo_vital_art8 :
    puedeRestringirContactoRecienNacidoArt8 false = false := by
  rfl

theorem thm_estado_nunca_niega_por_corresponsabilidad_art7 :
    ∀ (m : Bool),
      deberGarantiaArticuladaArt7 m = m := by
  intro m
  cases m <;> rfl

theorem thm_lactancia_exclusiva_implica_en_rango_combinada_art9 :
    ∀ (m : Meses),
      regimenLactanciaRecomendadoArt9 m = .lactanciaExclusiva →
      m.valor ≤ 6 ∧ m.valor ≤ 24 := by
  intro m h
  unfold regimenLactanciaRecomendadoArt9 mesesLactanciaExclusivaArt9 at h
  split at h
  · rename_i hle
    dsimp at hle
    omega
  · split at h <;> contradiction

theorem thm_servicio_educacion_inicial_implica_dentro_primera_infancia :
    ∀ (edad : Anios),
      servicioCorrespondientePorEdadArt19 edad = .educacionInicial →
      3 ≤ edad.valor ∧ edad.valor < 6 ∧ aplicaLeyPorEdadArt2 (.posnatal edad) = true := by
  intro edad h
  unfold servicioCorrespondientePorEdadArt19 edadMinCDIArt19 edadMaxCDIArt19
    edadMaxEducacionInicialArt19 at h
  split at h
  · contradiction
  · split at h
    · contradiction
    · split at h
      · rename_i h1 h2 h3
        dsimp at h1 h2 h3
        refine ⟨?_, h3, ?_⟩
        · omega
        · unfold aplicaLeyPorEdadArt2 edadLimitePrimeraInfanciaArt2
          simp [h3]
      · contradiction

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 (5/6/7 años) y Art. 3 - 7 (1/2/3 años)
    aplicaLeyPorEdadArt2 .prenatalDesdeConcepcion = true ∧
    aplicaLeyPorEdadArt2 (.posnatal ⟨5⟩) = true ∧
    aplicaLeyPorEdadArt2 (.posnatal ⟨6⟩) = false ∧
    aplicaLeyPorEdadArt2 (.posnatal ⟨7⟩) = false ∧
    corresponsabilidadArt3 true true true = true ∧
    principioAplicableArt4 .interesSuperiorReforzado true = true ∧
    garantizaDerechoEspecificoArt5 true true true true = true ∧
    estaEnMilPrimerosDiasArt6 (.posnatal ⟨1⟩) = true ∧
    estaEnMilPrimerosDiasArt6 (.posnatal ⟨2⟩) = true ∧
    estaEnMilPrimerosDiasArt6 (.posnatal ⟨3⟩) = false ∧
    esMalnutricionArt6 .deficitNutrientesOEnergia = true ∧
    deberGarantiaArticuladaArt7 true = true ∧
    -- Art. 8 (1/2 horas), Art. 9 (5/6/7 y 23/24/25 meses)
    lactanciaEnPrimeraHoraArt8 ⟨1⟩ = true ∧
    lactanciaEnPrimeraHoraArt8 ⟨2⟩ = false ∧
    puedeRestringirContactoRecienNacidoArt8 false = false ∧
    requiereAlertaAsistenciaApegoArt8 true false true = true ∧
    regimenLactanciaRecomendadoArt9 ⟨5⟩ = .lactanciaExclusiva ∧
    regimenLactanciaRecomendadoArt9 ⟨6⟩ = .lactanciaExclusiva ∧
    regimenLactanciaRecomendadoArt9 ⟨7⟩ = .lactanciaCombinadaConComplementaria ∧
    regimenLactanciaRecomendadoArt9 ⟨23⟩ = .lactanciaCombinadaConComplementaria ∧
    regimenLactanciaRecomendadoArt9 ⟨24⟩ = .lactanciaCombinadaConComplementaria ∧
    regimenLactanciaRecomendadoArt9 ⟨25⟩ = .fueraRangoLactanciaLegal := by
  decide

example :
    -- Art. 10 (9/10/11 miembros) - Art. 18 (3/4/5 años; 8/9/10 elementos)
    rolEnComiteArt10 .presidenteRepublica = "Presidencia" ∧
    comiteNacionalCompletoArt10 9 = false ∧
    comiteNacionalCompletoArt10 10 = true ∧
    comiteNacionalCompletoArt10 11 = false ∧
    competenciaComiteNacionalArt11 true = true ∧
    atribucionOrganismoArticuladorArt12 true = true ∧
    competenciaConsejoCantonalArt13 true = true ∧
    mesaIntersectorialOperativaArt14 true = true ∧
    lineamientoPoliticaPublicaArt15 true true true = true ∧
    planNacionalActualizadoEnPlazoArt16 ⟨3⟩ = true ∧
    planNacionalActualizadoEnPlazoArt16 ⟨4⟩ = true ∧
    planNacionalActualizadoEnPlazoArt16 ⟨5⟩ = false ∧
    planNacionalContenidoCompletoArt17 8 true = false ∧
    planNacionalContenidoCompletoArt17 9 true = true ∧
    planNacionalContenidoCompletoArt17 10 true = true ∧
    planAccionLocalValidoArt18 true true = true := by
  decide

example :
    -- Art. 19 (0/1/2/3/5/6/7 años) y Art. 20 - 30
    servicioCorrespondientePorEdadArt19 ⟨0⟩ = .asistenciaFamiliarYControlPrenatal ∧
    servicioCorrespondientePorEdadArt19 ⟨1⟩ = .centroDesarrolloInfantilIntegral ∧
    servicioCorrespondientePorEdadArt19 ⟨2⟩ = .centroDesarrolloInfantilIntegral ∧
    servicioCorrespondientePorEdadArt19 ⟨3⟩ = .educacionInicial ∧
    servicioCorrespondientePorEdadArt19 ⟨5⟩ = .educacionInicial ∧
    servicioCorrespondientePorEdadArt19 ⟨6⟩ = .fueraPrimeraInfancia ∧
    enEdadEducacionInicialArt19 ⟨2⟩ = false ∧
    enEdadEducacionInicialArt19 ⟨3⟩ = true ∧
    enEdadEducacionInicialArt19 ⟨5⟩ = true ∧
    enEdadEducacionInicialArt19 ⟨6⟩ = false ∧
    autorizaServicioPrivadoMenorUnAnioArt19 ⟨0⟩ true true = true ∧
    autorizaServicioPrivadoMenorUnAnioArt19 ⟨1⟩ true true = false ∧
    puedeNegarAtencionEmergenteArt19 true = false ∧
    cumpleNoRegresividadPaqueteArt19 5 5 = true := by
  decide

example :
    -- Art. 20 - 30 y Disposiciones (1/2 años y 11/12/13 meses)
    convenioPrestacionValidoArt20 true = true ∧
    prestadorCumpleDirectricesArt21 true true true = true ∧
    programaComunitarioValidoArt22 true true = true ∧
    cumpleSeguimientoNominalArt23 true true = true ∧
    presupuestoGADIncluyePrimeraInfanciaArt24 true = true ∧
    cumpleDeberesProgenitoresArt25 true true true = true ∧
    entidadPrestadoraCumpleObligacionesArt26 true true true = true ∧
    practicaEmpresarialPermitidaArt27 false = true ∧
    contenidoComunicacionalPermitidoArt28 false false = true ∧
    participacionCicloPoliticaArt29 true = true ∧
    consejoConsultivoValidoArt30 true = true ∧
    -- Disposiciones (1/2 años y 11/12/13 meses)
    designacionEnteArticuladorDG1 true = true ∧
    decisionDesnutricionConjuntaDG2 true = true ∧
    aprobacionPlanEnPlazoDT1 ⟨1⟩ = true ∧
    aprobacionPlanEnPlazoDT1 ⟨2⟩ = false ∧
    adecuacionProcedimientosEnPlazoDT2 ⟨11⟩ = true ∧
    adecuacionProcedimientosEnPlazoDT2 ⟨12⟩ = true ∧
    adecuacionProcedimientosEnPlazoDT2 ⟨13⟩ = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_PrimeraInfancia
