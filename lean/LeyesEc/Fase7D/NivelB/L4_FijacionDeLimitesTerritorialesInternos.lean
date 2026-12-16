import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_FijacionDeLimitesTerritorialesInternos

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos)
de la **Ley para la Fijación de Límites Territoriales Internos**
(R.O. 934, Suplemento, 16-04-2013; 44/44 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldaño`: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Arts. 5 y 9: nulidad o carencia de valor jurídico de resoluciones u ordenanzas de límites sin asistencia técnica del IGM e informe técnico/jurídico del Comité Nacional de Límites Internos (CONALI).
  - Art. 20 lit. c: plazo máximo de `30` días para informe del CONALI en soluciones amistosas.
  - Art. 23 lit. b: plazo de `30` días para conformar mesas de diálogo tras posesión del mediador.
  - DT4: `30` días para reemplazo de la CELIR por el CONALI y `90` días para dictar el reglamento.
  - DT9: plazo máximo de `2` años para que los GAD resuelvan conflictos de límites existentes bajo causal de revocatoria de mandato.
  - DT10: informe evaluativo del CONALI a la Asamblea Nacional en hasta `3` años.
  - DT11: verificación de requisitos COOTAD de circunscripciones creadas desde el 19-10-2010 en `180` días.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_FijacionDeLimitesTerritorialesInternos

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (44/44 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-para-la-fijacion-de-limites-territoriales-internos"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 44
  , fechaVigenciaDesde := 20130416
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima"
  , "disposicion-transitoria-decima-primera"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ViaSolucionLimitesArt2 where
  | negociacionDirecta
  | mediacionTerritorial
  | arbitrajeTerritorial
  | resolucionInstitucional
  | consultaPopular
  deriving DecidableEq, Repr, BEq

inductive NivelConflictoLimites where
  | entreRegionesOTramoInterregional
  | entreProvinciasDeRegion
  | entreCantonesDeProvincia
  | entreParroquiasDeCanton
  deriving DecidableEq, Repr, BEq

inductive OrganoCONALIArt14 where
  | directorio
  | secretariaTecnica
  deriving DecidableEq, Repr, BEq

inductive CausalConflictoLimitesArt18 where
  | indefinicionTecnicaOJuridica
  | faltaPrecisionLinderos
  | superposicionNormasSinPrevalencia
  | normaCreacionGeneraControversia
  | modificacionRealidadGeografica
  | trazoReferencialControvertido
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2 a Art. 5
def esProcedimientoAmistosoArt2 (v : ViaSolucionLimitesArt2) : Bool :=
  match v with
  | .negociacionDirecta | .mediacionTerritorial => true
  | .arbitrajeTerritorial | .resolucionInstitucional | .consultaPopular => false

def cumplePrincipioContinuidadYParticipacionArt3
    (continuidadSinAmbitosSeparados participacionCiudadana buenaFe : Bool) : Bool :=
  continuidadSinAmbitosSeparados && participacionCiudadana && buenaFe

def limitePreexistenteRatificadoArt4
    (sustentoJuridicoTecnicoYSocial existeControversia : Bool) : Bool :=
  sustentoJuridicoTecnicoYSocial && !existeControversia

def actoNuevaCircunscripcionValidoArt5
    (cumpleCOOTAD asistenciaTecnicaIGM informeTecnicoCONALI : Bool) : Bool :=
  cumpleCOOTAD && asistenciaTecnicaIGM && informeTecnicoCONALI

-- Art. 6 a Art. 11: distribución competencial
def competenciaGADRegionalArt6 (n : NivelConflictoLimites) (acuerdoAmistosoPrevio : Bool) : Bool :=
  !acuerdoAmistosoPrevio && n == .entreProvinciasDeRegion

def competenciaGADProvincialArt7 (n : NivelConflictoLimites) (acuerdoAmistosoPrevio : Bool) : Bool :=
  !acuerdoAmistosoPrevio && n == .entreCantonesDeProvincia

def competenciaGADCantonalArt8 (n : NivelConflictoLimites) (acuerdoAmistosoPrevio : Bool) : Bool :=
  !acuerdoAmistosoPrevio && n == .entreParroquiasDeCanton

def resolucionOrdenanzaLimitesValidaArt9
    (asistenciaTecnicaIGM informeTecnicoYJuridicoCONALI : Bool) : Bool :=
  asistenciaTecnicaIGM && informeTecnicoYJuridicoCONALI

def garantizaParticipacionCiudadanaArt10 (participacionActivaCiudadaniaPrevia : Bool) : Bool :=
  participacionActivaCiudadaniaPrevia

def competenciaPresidenteRepublicaArt11
    (n : NivelConflictoLimites) (asesoriaCONALI acuerdoAmistosoPrevio : Bool) : Bool :=
  !acuerdoAmistosoPrevio && asesoriaCONALI && n == .entreRegionesOTramoInterregional

-- Art. 12 a Art. 18: CONALI y causales de conflicto
def naturalezaCONALIArt12 (derechoPublicoAutonomiaAdminPresupuestaria : Bool) : Bool :=
  derechoPublicoAutonomiaAdminPresupuestaria

def funcionCONALIArt13 (elaboraInformeOPosesionaOMantieneDPA : Bool) : Bool :=
  elaboraInformeOPosesionaOMantieneDPA

def esOrganoCONALIArt14 (o : OrganoCONALIArt14) : Bool :=
  match o with
  | .directorio | .secretariaTecnica => true

def integracionDirectorioCONALIArt15
    (ministroPresideDirimente planificacionNacional delegadoGADNoAutoridadEnFunciones : Bool) : Bool :=
  ministroPresideDirimente && planificacionNacional && delegadoGADNoAutoridadEnFunciones

def aprobacionInformeDirectorioArt16 (mayoriaMiembrosDirectorio : Bool) : Bool :=
  mayoriaMiembrosDirectorio

def secretariaTecnicaAsistidaArt17 (especialistasYConocedoresTerritorio : Bool) : Bool :=
  especialistasYConocedoresTerritorio

def existeConflictoLimitesArt18 (_c : CausalConflictoLimitesArt18) (entreCircunscripciones : Bool) : Bool :=
  entreCircunscripciones

-- Art. 19 a Art. 27: procedimientos de solución de conflictos
def esProcedimientoReconocidoArt19 (amistosoOInstitucional : Bool) : Bool :=
  amistosoOInstitucional

def plazoInformeCONALIDiasArt20 : Dias := ⟨30⟩

def informeSolucionAmistosaEnPlazoArt20 (diasDesdeRemision : Dias) : Bool :=
  decide (diasDesdeRemision.valor ≤ plazoInformeCONALIDiasArt20.valor)

def habilitadoNuevoProcInstitucionalArt20 (otroInstitucionalPendiente : Bool) : Bool :=
  !otroInstitucionalPendiente

def esProcedimientoAmistosoArt21 (v : ViaSolucionLimitesArt2) : Bool :=
  esProcedimientoAmistosoArt2 v

def acuerdoNegociacionDirectaValidoArt22
    (acuerdoMutuoYParticipativo remitidoAlPresidente : Bool) : Bool :=
  acuerdoMutuoYParticipativo && remitidoAlPresidente

def plazoMesasDialogoDiasArt23 : Dias := ⟨30⟩

def mesasDialogoEnPlazoArt23
    (mediadorPosesionado : Bool) (diasDesdePosesion : Dias) (apoyoCONALIyIGM : Bool) : Bool :=
  mediadorPosesionado && apoyoCONALIyIGM &&
  decide (diasDesdePosesion.valor ≤ plazoMesasDialogoDiasArt23.valor)

def esProcedimientoInstitucionalArt24 (v : ViaSolucionLimitesArt2) : Bool :=
  !esProcedimientoAmistosoArt2 v

def arbitrajeTerritorialValidoArt25
    (decisionFavorableLegislativos tribunalSinDignatariosEnFunciones laudoNotificadoYRemitido : Bool) : Bool :=
  decisionFavorableLegislativos && tribunalSinDignatariosEnFunciones && laudoNotificadoYRemitido

def resolucionInstitucionalValidaArt26
    (etapaProbatoriaEvacuada dictamenMotivadoTecnicoYDefinitivo : Bool) : Bool :=
  etapaProbatoriaEvacuada && dictamenMotivadoTecnicoYDefinitivo

def procedeConsultaPopularArt27
    (yaResueltoPorOtroProcedimiento areaDelimitadaCONALI padronCNE : Bool) : Bool :=
  !yaResueltoPorOtroProcedimiento && areaDelimitadaCONALI && padronCNE

-- Disposiciones Generales, Transitorias, Derogatoria y Final
def derechoFinanciamientoObraDG1
    (solucionAmistosa afectaTercerasCircunscripciones obraPrioritariaNBI : Bool) : Bool :=
  solucionAmistosa && !afectaTercerasCircunscripciones && obraPrioritariaNBI

def aplicaSupletoriaLAM_DG2 (contravengaLeyLimites : Bool) : Bool :=
  !contravengaLeyLimites

def requisitosCreacionParroquiaDG3 (verificacionLimitesCONALI verificacionPoblacionINEC : Bool) : Bool :=
  verificacionLimitesCONALI && verificacionPoblacionINEC

def usoCartografiaOficialObligatorioDG4 (usaCartografiaOficial : Bool) : Bool :=
  usaCartografiaOficial

def acuerdoPrevioInalterableDT1
    (constanciaEscrita afectaTercerasCircunscripciones : Bool) : Bool :=
  constanciaEscrita && !afectaTercerasCircunscripciones

def deberReconocimientoAcuerdoGADDT2 (acuerdoGADLimitesInternos : Bool) : Bool :=
  acuerdoGADLimitesInternos

def cartografiaZonaEnConflictoValidaDT3
    (conflictoNoResuelto rotuladaZonaEnEstudio : Bool) : Bool :=
  !conflictoNoResuelto || rotuladaZonaEnEstudio

def plazoReemplazoCELIRDiasDT4 : Dias := ⟨30⟩
def plazoReglamentoDiasDT4 : Dias := ⟨90⟩

def reemplazoCELIREnPlazoDT4 (diasReemplazo : Dias) : Bool :=
  decide (diasReemplazo.valor ≤ plazoReemplazoCELIRDiasDT4.valor)

def reglamentoEnPlazoDT4 (diasReglamento : Dias) : Bool :=
  decide (diasReglamento.valor ≤ plazoReglamentoDiasDT4.valor)

def subrogacionObligacionesCELIRDT5 (esInstrumentoJuridicoCELIR : Bool) : Bool :=
  esInstrumentoJuridicoCELIR

def autoridadSupletoriaRegionalDT6 (regionesConformadas ejercePresidenciaRepublica : Bool) : Bool :=
  regionesConformadas || ejercePresidenciaRepublica

def designacionRepGADDirectorioDT7
    (postuladoPorEntidadAsociativa fueraDeSenoGAD : Bool) : Bool :=
  postuladoPorEntidadAsociativa && fueraDeSenoGAD

def obraEnZonaIndefinidaValidaDT8
    (atiendeNBI comunicadaPorEscritoAContraparte constituyeDerechoTerritorial : Bool) : Bool :=
  atiendeNBI && comunicadaPorEscritoAContraparte && !constituyeDerechoTerritorial

def plazoResolucionGADAniosDT9 : Anios := ⟨2⟩

def resolucionGADEnPlazo2AniosDT9 (aniosDesdeVigencia : Anios) : Bool :=
  decide (aniosDesdeVigencia.valor ≤ plazoResolucionGADAniosDT9.valor)

def causalRevocatoriaPorIncumplimientoDT9 (resueltoEnPlazo2Anios : Bool) : Bool :=
  !resueltoEnPlazo2Anios

def plazoInformeAsambleaAniosDT10 : Anios := ⟨3⟩

def informeAsambleaEnPlazoDT10 (aniosDesdePublicacion : Anios) : Bool :=
  decide (aniosDesdePublicacion.valor ≤ plazoInformeAsambleaAniosDT10.valor)

def plazoVerificacion180DiasDT11 : Dias := ⟨180⟩

def verificacionRequisitosCOOTADEnPlazoDT11
    (diasDesdeVigencia : Dias) (cumpleLimitesYPoblacion : Bool) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoVerificacion180DiasDT11.valor) && cumpleLimitesYPoblacion

def normaCELIRDerogadaDDU (esDS1189OReglamentoCELIR : Bool) : Bool :=
  esDS1189OReglamentoCELIR

def leyVigenteDesdeRO_DFU
    (publicadaEnRO : Bool) (fechaConsulta fechaPublicacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacion fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 44/44
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto y ámbito declarativo general de fijación precisa y definitiva de límites territoriales internos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Catálogo de definiciones legales de arbitraje, consulta popular, delimitación, laudo, mediación, negociación directa y procedimientos."
    , funcionesAsociadas := ["esProcedimientoAmistosoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Principios rectores de unidad, continuidad territorial sin ámbitos separados, integración, diversidad, fundamentación, participación y buena fe."
    , funcionesAsociadas := ["cumplePrincipioContinuidadYParticipacionArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_derrotable
    , resumen := "Convalidación y ratificación de límites preexistentes respecto de los cuales no exista controversia."
    , funcionesAsociadas := ["limitePreexistenteRatificadoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Requisitos de validez jurídica para creación o fusión de circunscripciones: COOTAD, asistencia del IGM e informe del CONALI."
    , funcionesAsociadas := ["actoNuevaCircunscripcionValidoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_derrotable
    , resumen := "Competencia de órganos legislativos de GAD regionales para resolver conflictos entre provincias, salvo solución amistosa."
    , funcionesAsociadas := ["competenciaGADRegionalArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_derrotable
    , resumen := "Competencia de órganos legislativos de GAD provinciales para resolver conflictos entre cantones, salvo solución amistosa."
    , funcionesAsociadas := ["competenciaGADProvincialArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_derrotable
    , resumen := "Competencia de órganos legislativos de GAD cantonales para resolver conflictos entre parroquias rurales, salvo solución amistosa."
    , funcionesAsociadas := ["competenciaGADCantonalArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Nulidad o invalidez jurídica de resoluciones u ordenanzas de límites sin asistencia del IGM e informe técnico-jurídico del CONALI."
    , funcionesAsociadas := ["resolucionOrdenanzaLimitesValidaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Obligación de garantizar participación ciudadana activa en todo proceso administrativo, legislativo o amistoso."
    , funcionesAsociadas := ["garantizaParticipacionCiudadanaArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_derrotable
    , resumen := "Competencia del Presidente de la República con asesoría del CONALI para conflictos entre regiones o tramos interregionales."
    , funcionesAsociadas := ["competenciaPresidenteRepublicaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Naturaleza del CONALI como organismo técnico de derecho público con autonomía administrativa, presupuestaria y financiera."
    , funcionesAsociadas := ["naturalezaCONALIArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_mixta
    , resumen := "Funciones técnicas, de sustanciación, posesión, actualización de DPA y codificación geoespacial del CONALI."
    , funcionesAsociadas := ["funcionCONALIArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Estructura orgánica del CONALI: Directorio y Secretaría Técnica."
    , funcionesAsociadas := ["esOrganoCONALIArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Conformación del Directorio del CONALI con voto dirimente presidencial, planificación, delegado GAD y asesoría sin voto del IGM."
    , funcionesAsociadas := ["integracionDirectorioCONALIArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Directorio del CONALI y aprobación por mayoría de informes técnicos y jurídicos."
    , funcionesAsociadas := ["aprobacionInformeDirectorioArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Secretaría Técnica del CONALI y asistencia obligatoria de especialistas y conocedores territoriales."
    , funcionesAsociadas := ["secretariaTecnicaAsistidaArt17"] }
  , { unidadId := "art-18"
    , categoria := .definicion
    , resumen := "Taxonomía de causales que configuran conflicto de límites internos entre circunscripciones territoriales."
    , funcionesAsociadas := ["existeConflictoLimitesArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Reconocimiento dual de vías amistosas e institucionales de solución de conflictos limítrofes."
    , funcionesAsociadas := ["esProcedimientoReconocidoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_derrotable
    , resumen := "Normas comunes: informe de diagnóstico, plazo máximo de 30 días para informe CONALI y litispendencia entre vías institucionales."
    , funcionesAsociadas := ["informeSolucionAmistosaEnPlazoArt20", "habilitadoNuevoProcInstitucionalArt20", "plazoInformeCONALIDiasArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Identificación de la negociación directa y la mediación como procedimientos amistosos."
    , funcionesAsociadas := ["esProcedimientoAmistosoArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Negociación directa participativa y remisión obligatoria del acuerdo al Presidente para proyecto de ley."
    , funcionesAsociadas := ["acuerdoNegociacionDirectaValidoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Mediación territorial: posesión del mediador, conformación de mesas de diálogo en 30 días y suscripción de acta vinculante."
    , funcionesAsociadas := ["mesasDialogoEnPlazoArt23", "plazoMesasDialogoDiasArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Procedimientos institucionales (arbitraje, resolución institucional y consulta popular) y obligación de dictamen o laudo motivado."
    , funcionesAsociadas := ["esProcedimientoInstitucionalArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Arbitraje territorial independiente, prohibición de árbitros dignatarios en funciones e incorporación vinculante del laudo."
    , funcionesAsociadas := ["arbitrajeTerritorialValidoArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Sustanciación de reclamación en vía de resolución institucional, etapa probatoria y dictamen motivado técnico y definitivo."
    , funcionesAsociadas := ["resolucionInstitucionalValidaArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_derrotable
    , resumen := "Consulta popular en límites y pertenencia, delimitación por CONALI, censo CNE e improcedencia sobre conflictos ya resueltos."
    , funcionesAsociadas := ["procedeConsultaPopularArt27"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Incentivo de financiamiento total por el Gobierno Nacional de obra prioritaria NBI para poblaciones que alcancen solución amistosa."
    , funcionesAsociadas := ["derechoFinanciamientoObraDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_derrotable
    , resumen := "Régimen especial exclusivo y supletoriedad condicionada de la Ley de Arbitraje y Mediación."
    , funcionesAsociadas := ["aplicaSupletoriaLAM_DG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Verificación técnica previa de límites (CONALI) y de población (INEC) para creación de parroquias rurales."
    , funcionesAsociadas := ["requisitosCreacionParroquiaDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Sujeción obligatoria de todas las entidades públicas a la cartografía oficial expedida conforme a la ley."
    , funcionesAsociadas := ["usoCartografiaOficialObligatorioDG4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Respeto e inalterabilidad de acuerdos escritos previos que no afecten territorios de terceras circunscripciones."
    , funcionesAsociadas := ["acuerdoPrevioInalterableDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reconocimiento y respeto obligatorio por todos los niveles de gobierno a los acuerdos GAD de límites."
    , funcionesAsociadas := ["deberReconocimientoAcuerdoGADDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Prohibición de publicar cartografía con límites en conflictos no resueltos y deber de señalar zonas en estudio."
    , funcionesAsociadas := ["cartografiaZonaEnConflictoValidaDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Sustitución de la CELIR por el CONALI en hasta 30 días, reglamento en hasta 90 días y absorción de personal."
    , funcionesAsociadas := ["reemplazoCELIREnPlazoDT4", "reglamentoEnPlazoDT4", "plazoReemplazoCELIRDiasDT4", "plazoReglamentoDiasDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Subrogación del CONALI en los derechos y obligaciones de convenios y contratos celebrados por la CELIR."
    , funcionesAsociadas := ["subrogacionObligacionesCELIRDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_derrotable
    , resumen := "Ejercicio temporal por la Presidencia de la República de las competencias regionales mientras no se conformen regiones."
    , funcionesAsociadas := ["autoridadSupletoriaRegionalDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Mecanismo de postulación y designación del representante de los GAD al Directorio del CONALI fuera de su seno."
    , funcionesAsociadas := ["designacionRepGADDirectorioDT7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Atención de NBI en zonas de indefinición con comunicación escrita a la contraparte y sin generar derechos territoriales."
    , funcionesAsociadas := ["obraEnZonaIndefinidaValidaDT8"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Plazo de 2 años para resolución de conflictos por los GAD bajo causal de revocatoria de mandato y consulta popular vía CNE."
    , funcionesAsociadas := ["resolucionGADEnPlazo2AniosDT9", "causalRevocatoriaPorIncumplimientoDT9", "plazoResolucionGADAniosDT9"] }
  , { unidadId := "disposicion-transitoria-decima"
    , categoria := .regla_determinista
    , resumen := "Presentación de informe evaluativo del CONALI a la Asamblea Nacional dentro de 3 años."
    , funcionesAsociadas := ["informeAsambleaEnPlazoDT10", "plazoInformeAsambleaAniosDT10"] }
  , { unidadId := "disposicion-transitoria-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Verificación en 180 días por CONALI e INEC de requisitos COOTAD en circunscripciones creadas desde el 19-10-2010 bajo sanción de nulidad absoluta."
    , funcionesAsociadas := ["verificacionRequisitosCOOTADEnPlazoDT11", "plazoVerificacion180DiasDT11"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa del Decreto Supremo 1189 (creación de CELIR) y de su Reglamento."
    , funcionesAsociadas := ["normaCELIRDerogadaDDU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la ley desde la fecha de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO_DFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_art9_sin_informe_conali_sin_valor_juridico :
    ∀ (igm : Bool),
      resolucionOrdenanzaLimitesValidaArt9 igm false = false := by
  intro igm
  unfold resolucionOrdenanzaLimitesValidaArt9
  simp

theorem thm_art27_conflicto_ya_resuelto_impide_consulta :
    ∀ (del pad : Bool),
      procedeConsultaPopularArt27 true del pad = false := by
  intro del pad
  unfold procedeConsultaPopularArt27
  simp

theorem thm_dt9_superados_2_anios_activa_revocatoria :
    ∀ (a : Anios),
      a.valor > 2 →
      causalRevocatoriaPorIncumplimientoDT9 (resolucionGADEnPlazo2AniosDT9 a) = true := by
  intro a ha
  unfold causalRevocatoriaPorIncumplimientoDT9 resolucionGADEnPlazo2AniosDT9 plazoResolucionGADAniosDT9
  simp only [Bool.not_eq_true', decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 - 19
    esProcedimientoAmistosoArt2 .mediacionTerritorial = true ∧
    esProcedimientoInstitucionalArt24 .consultaPopular = true ∧
    cumplePrincipioContinuidadYParticipacionArt3 true true true = true ∧
    limitePreexistenteRatificadoArt4 true false = true ∧
    actoNuevaCircunscripcionValidoArt5 true true true = true ∧
    competenciaGADRegionalArt6 .entreProvinciasDeRegion false = true ∧
    competenciaGADProvincialArt7 .entreCantonesDeProvincia false = true ∧
    competenciaGADCantonalArt8 .entreParroquiasDeCanton false = true ∧
    resolucionOrdenanzaLimitesValidaArt9 true true = true ∧
    garantizaParticipacionCiudadanaArt10 true = true ∧
    competenciaPresidenteRepublicaArt11 .entreRegionesOTramoInterregional true false = true ∧
    naturalezaCONALIArt12 true = true ∧
    funcionCONALIArt13 true = true ∧
    esOrganoCONALIArt14 .directorio = true ∧
    integracionDirectorioCONALIArt15 true true true = true ∧
    aprobacionInformeDirectorioArt16 true = true ∧
    secretariaTecnicaAsistidaArt17 true = true ∧
    existeConflictoLimitesArt18 .superposicionNormasSinPrevalencia true = true ∧
    esProcedimientoReconocidoArt19 true = true := by
  decide

example :
    -- Art. 20 (29/30/31 días), Art. 23 (29/30/31 días), Art. 21-27
    informeSolucionAmistosaEnPlazoArt20 ⟨29⟩ = true ∧
    informeSolucionAmistosaEnPlazoArt20 ⟨30⟩ = true ∧
    informeSolucionAmistosaEnPlazoArt20 ⟨31⟩ = false ∧
    habilitadoNuevoProcInstitucionalArt20 false = true ∧
    esProcedimientoAmistosoArt21 .negociacionDirecta = true ∧
    acuerdoNegociacionDirectaValidoArt22 true true = true ∧
    mesasDialogoEnPlazoArt23 true ⟨29⟩ true = true ∧
    mesasDialogoEnPlazoArt23 true ⟨30⟩ true = true ∧
    mesasDialogoEnPlazoArt23 true ⟨31⟩ true = false ∧
    arbitrajeTerritorialValidoArt25 true true true = true ∧
    resolucionInstitucionalValidaArt26 true true = true ∧
    procedeConsultaPopularArt27 false true true = true ∧
    -- DG1-DG4, DT1-DT11 (30, 90, 2, 3, 180), DDU, DFU
    derechoFinanciamientoObraDG1 true false true = true ∧
    aplicaSupletoriaLAM_DG2 false = true ∧
    requisitosCreacionParroquiaDG3 true true = true ∧
    usoCartografiaOficialObligatorioDG4 true = true ∧
    acuerdoPrevioInalterableDT1 true false = true ∧
    deberReconocimientoAcuerdoGADDT2 true = true ∧
    cartografiaZonaEnConflictoValidaDT3 true true = true ∧
    reemplazoCELIREnPlazoDT4 ⟨29⟩ = true ∧
    reemplazoCELIREnPlazoDT4 ⟨30⟩ = true ∧
    reemplazoCELIREnPlazoDT4 ⟨31⟩ = false ∧
    reglamentoEnPlazoDT4 ⟨89⟩ = true ∧
    reglamentoEnPlazoDT4 ⟨90⟩ = true ∧
    reglamentoEnPlazoDT4 ⟨91⟩ = false ∧
    subrogacionObligacionesCELIRDT5 true = true ∧
    autoridadSupletoriaRegionalDT6 false true = true ∧
    designacionRepGADDirectorioDT7 true true = true ∧
    obraEnZonaIndefinidaValidaDT8 true true false = true ∧
    resolucionGADEnPlazo2AniosDT9 ⟨1⟩ = true ∧
    resolucionGADEnPlazo2AniosDT9 ⟨2⟩ = true ∧
    resolucionGADEnPlazo2AniosDT9 ⟨3⟩ = false ∧
    informeAsambleaEnPlazoDT10 ⟨2⟩ = true ∧
    informeAsambleaEnPlazoDT10 ⟨3⟩ = true ∧
    informeAsambleaEnPlazoDT10 ⟨4⟩ = false ∧
    verificacionRequisitosCOOTADEnPlazoDT11 ⟨179⟩ true = true ∧
    verificacionRequisitosCOOTADEnPlazoDT11 ⟨180⟩ true = true ∧
    verificacionRequisitosCOOTADEnPlazoDT11 ⟨181⟩ true = false ∧
    normaCELIRDerogadaDDU true = true ∧
    leyVigenteDesdeRO_DFU true ⟨2013, 4, 16⟩ ⟨2013, 4, 16⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_FijacionDeLimitesTerritorialesInternos
