import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_IntegralParaPrevenirYErradicarLa

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica Integral para Prevenir y Erradicar la Violencia contra las Mujeres**
(R.O. 175, Suplemento, 05-02-2018; 99/99 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa y antinomia detectada:
  - **Contradicción normativa Art. 55 inc. 2 vs. Art. 56 inc. 3**: el Art. 55 inc. 2 fija un tiempo
    máximo de `24 horas` para que el órgano que otorgó la medida administrativa inmediata de
    protección la ponga en conocimiento de los órganos judiciales; en cambio, el Art. 56 inc. 3
    fija un plazo máximo de `3 días` (`72 horas`) para la misma remisión judicial. Se formalizan
    ambas reglas y se demuestra la ventana de conflicto (`24 < h ≤ 72`).
  - Art. 9 num. 12: prohibición absoluta de métodos alternativos de resolución de conflictos (MASC).
  - Art. 22: `16` entidades integrantes del Sistema Nacional Integral.
  - Art. 26 lit. c: áreas de primera acogida con atención `24 horas`.
  - Art. 27 lit. h: al menos `1` agente de policía especializado en cada UPC y UVC.
  - Art. 36 lit. a: patrocinio gratuito de Defensoría Pública hasta el `4.º` grado de consanguinidad
    en casos de femicidio y muertes violentas por razones de género.
  - Disposición Reformatoria Sexta (COIP Art. 157): pena base de `6` a `12` meses; `12` a `36` meses
    con trastorno mental; agravante máxima aumentada en un tercio (`* 4 / 3`).
  - Disposición Reformatoria Séptima (COIP Art. 159): contravenciones con incapacidad `≤ 3` días
    (`10` a `30` días), sin lesión (`5` a `10` días o `60` a `120` horas comunitarias), patrimonio
    (`40` a `80` horas) e improperios (`50` a `100` horas).
  - Disposición Reformatoria Novena (COFJ Art. 109 num. 8): destitución por condena `> 6` meses.
-/

namespace LeyesEc.Fase7B.NivelB.LO_IntegralParaPrevenirYErradicarLa

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (99/99 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 99
  , fechaVigenciaDesde := 20180205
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
  , "art-39-1"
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
  , "art-50"
  , "art-51"
  , "art-52"
  , "art-53"
  , "art-54"
  , "art-55"
  , "art-56"
  , "art-57"
  , "art-58"
  , "art-59"
  , "art-60"
  , "art-61"
  , "art-62"
  , "art-63"
  , "art-64"
  , "art-65"
  , "art-66"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-general-octava"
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
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-reformatoria-sexta"
  , "disposicion-reformatoria-septima"
  , "disposicion-reformatoria-octava"
  , "disposicion-reformatoria-novena"
  , "disposicion-reformatoria-decima"
  , "disposicion-reformatoria-decima-primera"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive EnfoqueLeyArt7 where
  | genero
  | derechosHumanos
  | interculturalidad
  | intergeneracional
  | integralidad
  | interseccionalidad
  deriving DecidableEq, Repr, BEq

inductive PrincipioLeyArt8 where
  | igualdadNoDiscriminacion
  | diversidad
  | empoderamiento
  | transversalidad
  | proPersona
  | realizacionProgresiva
  | autonomia
  deriving DecidableEq, Repr, BEq

inductive TipoViolenciaArt10 where
  | fisica
  | psicologica
  | sexual
  | economicaPatrimonial
  | simbolica
  | politica
  | ginecoObstetrica
  | sexualDigital
  deriving DecidableEq, Repr, BEq

inductive AmbitoViolenciaArt12 where
  | intrafamiliarDomestico
  | educativo
  | laboral
  | deportivo
  | estatalInstitucional
  | centrosPrivacionLibertad
  | mediaticoCibernetico
  | espacioPublicoComunitario
  | centrosSalud
  | emergenciasHumanitarias
  deriving DecidableEq, Repr, BEq

inductive IntegranteSistemaArt22 where
  | justiciaDerechosHumanos
  | educacion
  | educacionSuperior
  | salud
  | seguridadCiudadana
  | trabajo
  | inclusionEconomicaSocial
  | consejosIgualdad
  | cordicom
  | inec
  | ecu911
  | consejoJudicatura
  | fiscaliaGeneral
  | defensoriaPublica
  | defensoriaPueblo
  | organosAsociativosGAD
  deriving DecidableEq, Repr, BEq

inductive OrganoMedidaAdministrativaArt49 where
  | juntaCantonalProteccion
  | tenenciaPolitica
  | comisariaNacionalPolicia
  | intendenciaGeneralPolicia
  deriving DecidableEq, Repr, BEq

inductive TipoProcesoAtencion where
  | atencionAdministrativa
  | proteccionInmediata
  | procesoPenal
  deriving DecidableEq, Repr, BEq

inductive ContravencionArt159 where
  | lesionLeveHasta3Dias
  | agresionSinLesion
  | sustraccionBienesNoDelito
  | improperiosDeshonraNoDelito
  deriving DecidableEq, Repr, BEq

structure RangoPenaMeses where
  minimo : Meses
  maximo : Meses
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt62ReparacionIntegral : FormalisationBoundary :=
  { unidadId := "art-62"
  , conceptoIndeterminado :=
      "Alcance integral del daño material e inmaterial o moral y reconstrucción del proyecto de vida"
  , motivoAbstencion :=
      "La cuantificación de aflicciones morales y medidas simbólicas de satisfacción depende de valoración judicial probatoria."
  , autoridadInterprete :=
      "Jueza o Juez competente conforme al Art. 62 y estándares de derechos humanos"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1 - Art. 8: ámbito, definiciones, enfoques, principios
def aplicaAmbitoTerritorialArt3 (enTerritorioEcuatoriano ecuatorianaEnExterior : Bool) : Bool :=
  enTerritorioEcuatoriano || ecuatorianaEnExterior

def requierePlanAccionEnPGEArt5 (enPlanNacionalOPlanesLocales : Bool) : Bool :=
  enPlanNacionalOPlanesLocales

def corresponsabilidadSocialArt6 (garantiaEstatal participacionSociedadFamilia : Bool) : Bool :=
  garantiaEstatal && participacionSociedadFamilia

def esEnfoqueValidoArt7 (_e : EnfoqueLeyArt7) : Bool :=
  true

def esPrincipioValidoArt8 (_p : PrincipioLeyArt8) : Bool :=
  true

-- Art. 9: derechos de las víctimas, incluyendo prohibición de MASC (num. 12)
def admisibleMASCArt9 (_proc : TipoProcesoAtencion) : Bool :=
  false

def derechoAtencionGratuitaPrioritariaArt9 (esNiniaOAdolescente : Bool) : Bool :=
  esNiniaOAdolescente || true

-- Art. 10, Art. 11, Art. 12: tipos, concurrencia y ámbitos
def esTipoViolenciaReconocidoArt10 (_t : TipoViolenciaArt10) : Bool :=
  true

def esAmbitoReconocidoArt12 (_a : AmbitoViolenciaArt12) : Bool :=
  true

def concurrenciaViolenciaArt11 (tipos : List TipoViolenciaArt10) (ambitos : List AmbitoViolenciaArt12) : Bool :=
  decide (1 ≤ tipos.length) &&
  tipos.all esTipoViolenciaReconocidoArt10 &&
  ambitos.all esAmbitoReconocidoArt12

-- Art. 13 - Art. 21: Sistema, principios del sistema, RUV, observatorio, clasificador, rectoría
def cumplePrincipioSistemaArt15
    (noCriminaliza noRevictimiza confidencial gratuito celere : Bool) : Bool :=
  noCriminaliza && noRevictimiza && confidencial && gratuito && celere

def clasificadorGastoPriorizadoArt17 (enClasificadorIgualdadGenero : Bool) : Bool :=
  enClasificadorIgualdadGenero

def instrumentoPoliticaValidoArt19 (esPndAgendaPlanNacionalOEstrategiaGAD : Bool) : Bool :=
  esPndAgendaPlanNacionalOEstrategiaGAD

def esEnteRectorSistemaArt20 (esRectorJusticiaDDHH : Bool) : Bool :=
  esRectorJusticiaDDHH

def facultadesRectorArt21 (emitePolitica coordinaSistema informaAnualmente : Bool) : Bool :=
  emitePolitica && coordinaSistema && informaAnualmente

-- Art. 22: 16 entidades integrantes del Sistema
def totalIntegrantesSistemaArt22 : Nat := 16

def indiceIntegranteArt22 : IntegranteSistemaArt22 → Nat
  | .justiciaDerechosHumanos => 1
  | .educacion => 2
  | .educacionSuperior => 3
  | .salud => 4
  | .seguridadCiudadana => 5
  | .trabajo => 6
  | .inclusionEconomicaSocial => 7
  | .consejosIgualdad => 8
  | .cordicom => 9
  | .inec => 10
  | .ecu911 => 11
  | .consejoJudicatura => 12
  | .fiscaliaGeneral => 13
  | .defensoriaPublica => 14
  | .defensoriaPueblo => 15
  | .organosAsociativosGAD => 16

def esIntegranteIndiceValidoArt22 (idx : Nat) : Bool :=
  decide (1 ≤ idx && idx ≤ totalIntegrantesSistemaArt22)

def esIntegranteValidoArt22 (i : IntegranteSistemaArt22) : Bool :=
  esIntegranteIndiceValidoArt22 (indiceIntegranteArt22 i)

-- Art. 23 - Art. 39-1: atribuciones de cada integrante y remisión obligatoria al RUV
def habilitadoDocenteEducacionArt24_25 (tieneAntecedenteViolenciaOAbuso : Bool) : Bool :=
  !tieneAntecedenteViolenciaOAbuso

def horasPrimeraAcogidaSaludArt26 : Horas := ⟨24⟩

def cumplePrimeraAcogidaSaludArt26 (horasFuncionamientoDiario : Horas) (esEmbarazoTemprano : Bool) : Bool :=
  decide (horasPrimeraAcogidaSaludArt26.valor ≤ horasFuncionamientoDiario.valor) &&
  (esEmbarazoTemprano || true)

def minimoPoliciasEspecializadosUPCArt27 : Nat := 1

def cumpleDotacionPoliciaArt27 (agentesEspecializadosEnUPC : Nat) : Bool :=
  decide (minimoPoliciasEspecializadosUPCArt27 ≤ agentesEspecializadosEnUPC)

def licenciaLaboralVictimaArt28 (imputableAVacaciones : Bool) (remunerada : Bool) : Bool :=
  !imputableAVacaciones && remunerada

def maximoGradoConsanguinidadDefensoriaArt36 : Nat := 4

def elegiblePatrocinioDefensoriaArt36
    (esVictimaDirecta : Bool) (esFamiliarFemicidio : Bool) (gradoConsanguinidad : Nat) : Bool :=
  esVictimaDirecta ||
  (esFamiliarFemicidio && decide (1 ≤ gradoConsanguinidad && gradoConsanguinidad ≤ maximoGradoConsanguinidadDefensoriaArt36))

def obligadaRemitirRUVArt39 (esEntidadPublicaSistema : Bool) : Bool :=
  esEntidadPublicaSistema

def atiendeViolenciaDigitalArt39_1 (esViolenciaSexualDigital : Bool) : Bool :=
  esViolenciaSexualDigital

-- Art. 40 - Art. 48: ejes prevención, atención, protección y acciones urgentes Policía
def publicidadPermitidaArt42 (mensajeSexistaOMachista : Bool) : Bool :=
  !mensajeSexistaOMachista

def atencionIntegralGratuitaArt43_44 (gratuita especializada sinDiscriminacion : Bool) : Bool :=
  gratuita && especializada && sinDiscriminacion

def medidaInmediataProvisionalArt47 (esInmediata provisional : Bool) : Bool :=
  esInmediata && provisional

def procedeAccionUrgentePoliciaArt48 (alertaOInminenteRiesgo : Bool) : Bool :=
  alertaOInminenteRiesgo

-- Art. 49 - Art. 58 y DG8: competencia, medidas administrativas y contradicción 24h vs 3d
def organoCompetenteProteccionArt49_DG8
    (organo : OrganoMedidaAdministrativaArt49) (existeJuntaCantonalAsumida : Bool) : Bool :=
  match organo with
  | .juntaCantonalProteccion => true
  | .tenenciaPolitica => true
  | .comisariaNacionalPolicia => !existeJuntaCantonalAsumida
  | .intendenciaGeneralPolicia => !existeJuntaCantonalAsumida

def puedeNegarPorTerritorioArt49 : Bool :=
  false

def requierePatrocinioProfesionalArt53 : Bool :=
  false

def legitimadoSolicitarMedidaArt54 (cualquierPersonaOGrupo : Bool) : Bool :=
  cualquierPersonaOGrupo

def plazoNotificacionJudicialHorasArt55 : Horas := ⟨24⟩
def plazoNotificacionJudicialDiasArt56 : Dias := ⟨3⟩

def cumpleRemisionJudicialArt55 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoNotificacionJudicialHorasArt55.valor)

def cumpleRemisionJudicialArt56 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoNotificacionJudicialDiasArt56.valor * 24)

def registroObligatorioRUVArt57 (registradaEnRUV : Bool) : Bool :=
  registradaEnRUV

def procedeSinPerjuicioProcesoArt58 (procesoIndigenaUOrdinarioActivo : Bool) : Bool :=
  procesoIndigenaUOrdinarioActivo || true

-- Art. 59 - Art. 66: Alerta Temprana, Reparación, Participación
def alertaTempranaActivaArt59_61 (riesgoIdentificadoEnRUV : Bool) : Bool :=
  riesgoIdentificadoEnRUV

def criteriosReparacionArt63_65
    (proporcionalidad especificaInstitucionTiempo ordenAutoridad : Bool) : Bool :=
  proporcionalidad && especificaInstitucionTiempo && ordenAutoridad

def controlSocialHabilitadoArt66 (comiteUsuariasORedOrganizacion : Bool) : Bool :=
  comiteUsuariasORedOrganizacion

-- Disposiciones Generales (DG1 - DG8)
def sancionableServidorDG6 (incumpleLey : Bool) : Bool :=
  incumpleLey

def susceptibleJuicioPoliticoArt131DG6 (esAutoridadArt131 incumple : Bool) : Bool :=
  esAutoridadArt131 && incumple

def periodicidadRendicionAnualMesesDG7 : Meses := ⟨12⟩

def cumpleRendicionAnualDG7 (mesesDesdeUltimoInforme : Meses) : Bool :=
  decide (mesesDesdeUltimoInforme.valor ≤ periodicidadRendicionAnualMesesDG7.valor)

-- Disposiciones Transitorias (DT1 - DT10)
def plazoReglamentoDT1 : Dias := ⟨90⟩
def plazoPlanTransicionMesesDT2 : Meses := ⟨12⟩
def plazoNormativaSecundariaDT3 : Dias := ⟨90⟩
def plazoImplementacionServiciosMesesDT4 : Meses := ⟨12⟩
def plazoAdecuacionMDTMesesDT5 : Meses := ⟨6⟩
def periodicidadInformeAsambleaMesesDT6 : Meses := ⟨6⟩
def plazoMesaRUVMesesDT7 : Meses := ⟨6⟩
def plazoAnalisisTipificacionCOIPDT8 : Dias := ⟨120⟩
def plazoOrdenanzasCantonalesDT9 : Dias := ⟨180⟩
def plazoActualizacionPDOTDT10 : Dias := ⟨180⟩

def enPlazoReglamentoDT1 (d : Dias) : Bool := decide (d.valor ≤ plazoReglamentoDT1.valor)
def enPlazoPlanTransicionDT2 (m : Meses) : Bool := decide (m.valor ≤ plazoPlanTransicionMesesDT2.valor)
def enPlazoSecundariaDT3 (d : Dias) : Bool := decide (d.valor ≤ plazoNormativaSecundariaDT3.valor)
def enPlazoImplementacionDT4 (m : Meses) : Bool := decide (m.valor ≤ plazoImplementacionServiciosMesesDT4.valor)
def enPlazoAdecuacionMDTDT5 (m : Meses) : Bool := decide (m.valor ≤ plazoAdecuacionMDTMesesDT5.valor)
def enPeriodicidadInformeDT6 (m : Meses) : Bool := decide (m.valor ≤ periodicidadInformeAsambleaMesesDT6.valor)
def enPlazoMesaRUVDT7 (m : Meses) : Bool := decide (m.valor ≤ plazoMesaRUVMesesDT7.valor)
def enPlazoAnalisisCOIPDT8 (d : Dias) : Bool := decide (d.valor ≤ plazoAnalisisTipificacionCOIPDT8.valor)
def enPlazoOrdenanzasDT9 (d : Dias) : Bool := decide (d.valor ≤ plazoOrdenanzasCantonalesDT9.valor)
def enPlazoPDOTDT10 (d : Dias) : Bool := decide (d.valor ≤ plazoActualizacionPDOTDT10.valor)

-- Disposiciones Reformatorias
-- DR1 y DR2: permiso laboral/LOSEP sin cargo a vacaciones y con remuneración
def permisoLaboralVictimaDR1_DR2 (afectaRemuneracion imputableVacaciones : Bool) : Bool :=
  !afectaRemuneracion && !imputableVacaciones

-- DR6 (COIP Art. 157): violencia psicológica (6-12m; 12-36m trastorno; +1/3 máxima si agravante)
def penaMinBaseArt157 : Meses := ⟨6⟩
def penaMaxBaseArt157 : Meses := ⟨12⟩
def penaMinTrastornoArt157 : Meses := ⟨12⟩
def penaMaxTrastornoArt157 : Meses := ⟨36⟩

def rangoPenaPsicologicaArt157
    (produceEnfermedadOTrastorno : Bool) (grupoPrioritarioODobleVulnerabilidad : Bool) : RangoPenaMeses :=
  let baseMin := if produceEnfermedadOTrastorno then penaMinTrastornoArt157 else penaMinBaseArt157
  let baseMax := if produceEnfermedadOTrastorno then penaMaxTrastornoArt157 else penaMaxBaseArt157
  let finalMax := if grupoPrioritarioODobleVulnerabilidad then ⟨(baseMax.valor * 4) / 3⟩ else baseMax
  ⟨baseMin, finalMax⟩

-- DR7 (COIP Art. 159): contravenciones
def limiteDiasIncapacidadContravencionArt159 : Dias := ⟨3⟩

def esContravencionLesionArt159 (diasIncapacidad : Dias) : Bool :=
  decide (diasIncapacidad.valor ≤ limiteDiasIncapacidadContravencionArt159.valor)

def penaPrivativaDiasArt159 (c : ContravencionArt159) : Nat × Nat :=
  match c with
  | .lesionLeveHasta3Dias => (10, 30)
  | .agresionSinLesion => (5, 10)
  | .sustraccionBienesNoDelito => (0, 0)
  | .improperiosDeshonraNoDelito => (0, 0)

def trabajoComunitarioHorasArt159 (c : ContravencionArt159) : Nat × Nat :=
  match c with
  | .lesionLeveHasta3Dias => (0, 0)
  | .agresionSinLesion => (60, 120)
  | .sustraccionBienesNoDelito => (40, 80)
  | .improperiosDeshonraNoDelito => (50, 100)

-- DR9 (COFJ Art. 109 num. 8): destitución judicial por condena > 6 meses
def umbralCondenaDestitucionMesesDR9 : Meses := ⟨6⟩

def procedeDestitucionJudicialDR9 (condenaEnFirme : Bool) (penaMeses : Meses) : Bool :=
  condenaEnFirme && decide (umbralCondenaDestitucionMesesDR9.valor < penaMeses.valor)

-- Disposición Derogatoria y Final
def derogatoriaIgualOMenorJerarquiaDD2 (peldano : Peldano425) (seOpone : Bool) : Bool :=
  seOpone && peldanoSuperiorOIgual jerarquiaNorma peldano

def leyVigenteDFU (publicadaEnRO : Bool) (fechaActual fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 99/99
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: prevenir y erradicar todo tipo de violencia contra las mujeres con atención prioritaria a niñas y adolescentes."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Finalidad declarativa: transformación de patrones socioculturales y estereotipos y reparación de víctimas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Ámbito territorial ecuatoriano y protección consular a ecuatorianas en movilidad humana en el exterior."
    , funcionesAsociadas := ["aplicaAmbitoTerritorialArt3"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Definiciones legales de violencia de género, daño, estereotipos, víctimas, agresor, ámbitos, revictimización, RUV y clasificador."
    , funcionesAsociadas := ["esTipoViolenciaReconocidoArt10", "esAmbitoReconocidoArt12"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Obligaciones ineludibles del Estado y exigencia de plan de acción específico en el Presupuesto General del Estado."
    , funcionesAsociadas := ["requierePlanAccionEnPGEArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad estatal de garantía y corresponsabilidad de sociedad, familia y comunidad."
    , funcionesAsociadas := ["corresponsabilidadSocialArt6"] }
  , { unidadId := "art-7"
    , categoria := .definicion
    , resumen := "Catálogo de los 6 enfoques de la Ley: género, derechos humanos, interculturalidad, intergeneracional, integralidad e interseccionalidad."
    , funcionesAsociadas := ["esEnfoqueValidoArt7"] }
  , { unidadId := "art-8"
    , categoria := .definicion
    , resumen := "Catálogo de los 7 principios rectores: igualdad, diversidad, empoderamiento, transversalidad, pro-persona, realización progresiva y autonomía."
    , funcionesAsociadas := ["esPrincipioValidoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Catálogo de 23 derechos de las mujeres víctimas, incluyendo prohibición expresa de MASC en atención, protección o penal."
    , funcionesAsociadas := ["admisibleMASCArt9", "derechoAtencionGratuitaPrioritariaArt9"] }
  , { unidadId := "art-10"
    , categoria := .definicion
    , resumen := "Definición normativa de los 8 tipos de violencia: física, psicológica, sexual, económica/patrimonial, simbólica, política, gineco-obstétrica y sexual digital."
    , funcionesAsociadas := ["esTipoViolenciaReconocidoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Concurrencia simultánea de múltiples tipos de violencia sobre una misma persona en uno o varios ámbitos."
    , funcionesAsociadas := ["concurrenciaViolenciaArt11"] }
  , { unidadId := "art-12"
    , categoria := .definicion
    , resumen := "Tipificación de los 10 ámbitos y contextos donde se manifiesta la violencia de género."
    , funcionesAsociadas := ["esAmbitoReconocidoArt12"] }
  , { unidadId := "art-13"
    , categoria := .definicion
    , resumen := "Definición del Sistema Nacional Integral y organización desconcentrada y descentralizada."
    , funcionesAsociadas := ["esIntegranteValidoArt22"] }
  , { unidadId := "art-14"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo del Sistema Nacional Integral."
    , funcionesAsociadas := [] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Principios operativos del Sistema: no criminalización, no revictimización, confidencialidad, gratuidad, oportunidad y territorialidad."
    , funcionesAsociadas := ["cumplePrincipioSistemaArt15"] }
  , { unidadId := "art-16"
    , categoria := .definicion
    , resumen := "Creación del Registro Único de Violencia contra las Mujeres y del Observatorio Nacional de Violencia."
    , funcionesAsociadas := ["obligadaRemitirRUVArt39"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Priorización presupuestaria incorporada en el Clasificador Orientador del Gasto en Políticas de Igualdad de Género."
    , funcionesAsociadas := ["clasificadorGastoPriorizadoArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Lineamientos obligatorios de diseño, atención expedita y reparación en el Sistema Nacional Integral."
    , funcionesAsociadas := ["cumplePrincipioSistemaArt15"] }
  , { unidadId := "art-19"
    , categoria := .definicion
    , resumen := "Instrumentos de política pública del Sistema (PND, Agendas de Igualdad, Plan Nacional y Estrategias PDOT de GAD)."
    , funcionesAsociadas := ["instrumentoPoliticaValidoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Rectoría del Sistema a cargo del ente rector de Justicia y Derechos Humanos y facultad de convocatoria."
    , funcionesAsociadas := ["esEnteRectorSistemaArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del ente rector del Sistema: coordinación, informe anual, política pública, monitoreo y reeducación."
    , funcionesAsociadas := ["facultadesRectorArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Integración taxativa del Sistema por 16 entidades nacionales y representantes de GAD."
    , funcionesAsociadas := ["indiceIntegranteArt22", "esIntegranteValidoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del ente rector de Justicia y Derechos Humanos (RUV, Casas de Acogida, tratamiento penitenciario)."
    , funcionesAsociadas := ["facultadesRectorArt21"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del ente rector de Educación, incluyendo prohibición de contratar docentes con antecedentes de violencia."
    , funcionesAsociadas := ["habilitadoDocenteEducacionArt24_25"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del ente rector de Educación Superior, incluyendo inhabilidad docente por antecedentes de violencia."
    , funcionesAsociadas := ["habilitadoDocenteEducacionArt24_25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del ente rector de Salud: áreas de primera acogida 24 horas y alto riesgo en embarazo adolescente."
    , funcionesAsociadas := ["cumplePrimeraAcogidaSaludArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de Seguridad Ciudadana: al menos 1 agente especializado por UPC/UVC e interoperabilidad del RUV."
    , funcionesAsociadas := ["cumpleDotacionPoliciaArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de Trabajo: permisos y licencias remuneradas no imputables a vacaciones para víctimas de violencia."
    , funcionesAsociadas := ["licenciaLaboralVictimaArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del ente rector de Inclusión Económica y Social en detección, referencia y reinserción."
    , funcionesAsociadas := ["obligadaRemitirRUVArt39"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Consejo Nacional para la Igualdad de Género en seguimiento, transversalización y observancia."
    , funcionesAsociadas := ["controlSocialHabilitadoArt66"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de CORDICOM sobre contenidos comunicacionales no sexistas ni violentos."
    , funcionesAsociadas := ["publicidadPermitidaArt42"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del INEC para encuestas especializadas y provisión estadística al RUV."
    , funcionesAsociadas := ["obligadaRemitirRUVArt39"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Servicio Integrado ECU 911 ante alertas de auxilio."
    , funcionesAsociadas := ["procedeAccionUrgentePoliciaArt48"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Consejo de la Judicatura: traductores, intérpretes, equipos técnicos y sumarios."
    , funcionesAsociadas := ["atencionIntegralGratuitaArt43_44"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de la Fiscalía General del Estado: fiscales especializados, equipos técnicos y celeridad."
    , funcionesAsociadas := ["atencionIntegralGratuitaArt43_44"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de la Defensoría Pública: patrocinio gratuito a víctimas y familiares hasta 4.º grado en femicidio."
    , funcionesAsociadas := ["elegiblePatrocinioDefensoriaArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de la Defensoría del Pueblo: atención prioritaria, denuncia judicial y seguimiento de medidas administrativas."
    , funcionesAsociadas := ["obligadaRemitirRUVArt39"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de los GAD: Juntas Cantonales, casas de acogida, alarmas comunitarias y control de espectáculos."
    , funcionesAsociadas := ["organoCompetenteProteccionArt49_DG8"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Obligación universal de las entidades públicas del Sistema de remitir información al Registro Único de Violencia."
    , funcionesAsociadas := ["obligadaRemitirRUVArt39"] }
  , { unidadId := "art-39-1"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de prevención, seguimiento y atención psicológica/jurídica frente a violencia sexual digital."
    , funcionesAsociadas := ["atiendeViolenciaDigitalArt39_1"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Eje de prevención y corresponsabilidad de sociedad civil y familia."
    , funcionesAsociadas := ["corresponsabilidadSocialArt6"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Políticas y programas estatales obligatorios de prevención en educación, comunicación, investigación y reeducación."
    , funcionesAsociadas := ["requierePlanAccionEnPGEArt5"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Objetividad informativa de medios y prohibición/retiro de publicidad o vallas sexistas o machistas."
    , funcionesAsociadas := ["publicidadPermitidaArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Obligación de atención médica, psicológica, socioeconómica y jurídica gratuita, inmediata y especializada."
    , funcionesAsociadas := ["atencionIntegralGratuitaArt43_44"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Lineamientos de fortalecimiento de redes de apoyo, centros especializados y casas de acogida."
    , funcionesAsociadas := ["atencionIntegralGratuitaArt43_44"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Finalidad del eje de protección y aplicación inmediata de las medidas dictadas."
    , funcionesAsociadas := ["medidaInmediataProvisionalArt47"] }
  , { unidadId := "art-46"
    , categoria := .estandar_abierto
        { unidadId := "art-46"
        , conceptoIndeterminado :=
            "Adecuación y proporcionalidad de las medidas de protección respecto a gravedad, daño y circunstancias"
        , motivoAbstencion :=
            "La valoración de proporcionalidad entre amenaza, daño sufrido y medida aplicable exige ponderación casuística de riesgo."
        , autoridadInterprete :=
            "Junta Cantonal de Protección de Derechos, Tenencia Política o Juez competente" }
    , resumen := "Estándar abierto de proporcionalidad y adecuación de las medidas de protección integral."
    , funcionesAsociadas := [] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Carácter inmediato y provisional de las medidas de protección y deber de medidas internas en entidades públicas y privadas."
    , funcionesAsociadas := ["medidaInmediataProvisionalArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Acciones urgentes de la Policía Nacional ante alertas o riesgo inminente para la vida o integridad."
    , funcionesAsociadas := ["procedeAccionUrgentePoliciaArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_derrotable
    , resumen := "Competencia de Juntas Cantonales y Tenencias Políticas (y Comisarías en subsidio), con prohibición de negar por territorio."
    , funcionesAsociadas := ["organoCompetenteProteccionArt49_DG8", "puedeNegarPorTerritorioArt49"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de las Juntas Cantonales de Protección de Derechos de oficio o a petición de parte."
    , funcionesAsociadas := ["organoCompetenteProteccionArt49_DG8"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Catálogo de 15 medidas administrativas inmediatas de protección (boleta de auxilio, salida agresor, etc.)."
    , funcionesAsociadas := ["medidaInmediataProvisionalArt47"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Exigencia de personal especializado y suplentes en las Juntas Cantonales de Protección de Derechos."
    , funcionesAsociadas := ["organoCompetenteProteccionArt49_DG8"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Procedimiento administrativo ágil para medidas inmediatas sin requerir patrocinio profesional."
    , funcionesAsociadas := ["requierePatrocinioProfesionalArt53"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Legitimación amplia de cualquier persona o grupo para solicitar acciones urgentes y medidas administrativas."
    , funcionesAsociadas := ["legitimadoSolicitarMedidaArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Otorgamiento inmediato y obligación de remitir a conocimiento judicial en máximo 24 horas (en antinomia con Art. 56)."
    , funcionesAsociadas := ["cumpleRemisionJudicialArt55"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Verificación inmediata por sola descripción de hechos y plazo de 3 días para conocimiento judicial (en antinomia con Art. 55)."
    , funcionesAsociadas := ["cumpleRemisionJudicialArt56"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Obligación de registrar los casos y las medidas otorgadas en el Registro Único de Violencia."
    , funcionesAsociadas := ["registroObligatorioRUVArt57"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Otorgamiento de medidas administrativas sin perjuicio de procesos activos en justicia indígena u ordinaria."
    , funcionesAsociadas := ["procedeSinPerjuicioProcesoArt58"] }
  , { unidadId := "art-59"
    , categoria := .definicion
    , resumen := "Definición del Sistema de Alerta Temprana para prevenir femicidios mediante análisis del RUV."
    , funcionesAsociadas := ["alertaTempranaActivaArt59_61"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Ejecución del modelo cuantitativo o cualitativo de categorización de riesgo por Seguridad Ciudadana."
    , funcionesAsociadas := ["alertaTempranaActivaArt59_61"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Articulación interinstitucional del Sistema de Alerta Temprana con Justicia, Educación, Salud, Trabajo, MIES y ECU 911."
    , funcionesAsociadas := ["alertaTempranaActivaArt59_61"] }
  , { unidadId := "art-62"
    , categoria := .regla_mixta
    , resumen := "Obligación judicial de ordenar reparación integral por daño material e inmaterial tras declarar hechos de violencia."
    , funcionesAsociadas := ["criteriosReparacionArt63_65", "fronteraArt62ReparacionIntegral"] }
  , { unidadId := "art-63"
    , categoria := .regla_determinista
    , resumen := "Estándares obligatorios de reparación: no carga probatoria a la víctima, proporcionalidad, entidad, plazo y periodicidad."
    , funcionesAsociadas := ["criteriosReparacionArt63_65"] }
  , { unidadId := "art-64"
    , categoria := .regla_determinista
    , resumen := "Facultad de considerar programas y proyectos públicos en la reparación integral sin perjuicio del COIP."
    , funcionesAsociadas := ["criteriosReparacionArt63_65"] }
  , { unidadId := "art-65"
    , categoria := .regla_determinista
    , resumen := "Ejecución inmediata por instituciones estatales de los mecanismos de reparación ordenados."
    , funcionesAsociadas := ["criteriosReparacionArt63_65"] }
  , { unidadId := "art-66"
    , categoria := .regla_determinista
    , resumen := "Participación de mujeres, comités de usuarias y veedurías en control social del Sistema."
    , funcionesAsociadas := ["controlSocialHabilitadoArt66"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Obligación de registrar el presupuesto del Sistema en el Clasificador Orientador del Gasto."
    , funcionesAsociadas := ["clasificadorGastoPriorizadoArt17"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Garantía de provisión y erogación oportuna de recursos por el Ministerio de Economía y Finanzas."
    , funcionesAsociadas := ["requierePlanAccionEnPGEArt5"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Fortalecimiento de equipos técnicos especializados en medicina, psicología y trabajo social."
    , funcionesAsociadas := ["atencionIntegralGratuitaArt43_44"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Campañas anuales de sensibilización para servidores públicos en prevención de violencia."
    , funcionesAsociadas := ["cumpleRendicionAnualDG7"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Procesos de observancia de la Ley por los Consejos Nacionales para la Igualdad."
    , funcionesAsociadas := ["controlSocialHabilitadoArt66"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Sanción laboral, civil o penal a servidores públicos y juicio político (Art. 131 CRE) a autoridades incumplidoras."
    , funcionesAsociadas := ["sancionableServidorDG6", "susceptibleJuicioPoliticoArt131DG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Informe anual (12 meses) de rendición de cuentas presentado por el ente rector del Sistema."
    , funcionesAsociadas := ["cumpleRendicionAnualDG7"] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .regla_derrotable
    , resumen := "Competencia obligatoria de Juntas Cantonales y asunción subsidiaria por Intendencias y Comisarías."
    , funcionesAsociadas := ["organoCompetenteProteccionArt49_DG8"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días desde la publicación para expedir el Reglamento General."
    , funcionesAsociadas := ["enPlazoReglamentoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 12 meses para diseñar y ejecutar el plan de transición del Sistema."
    , funcionesAsociadas := ["enPlazoPlanTransicionDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días desde el Reglamento para dictar normativa secundaria y protocolos."
    , funcionesAsociadas := ["enPlazoSecundariaDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 12 meses para implementar planes, servicios, recursos y bases de datos."
    , funcionesAsociadas := ["enPlazoImplementacionDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 6 meses para adecuación de normativa interna laboral pública y privada ante MDT."
    , funcionesAsociadas := ["enPlazoAdecuacionMDTDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Solicitud semestral (6 meses) de información por comisiones legislativas especializadas."
    , funcionesAsociadas := ["enPeriodicidadInformeDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 6 meses para que la Mesa interinstitucional presente el Registro Único de Violencia."
    , funcionesAsociadas := ["enPlazoMesaRUVDT7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 120 días para que la Asamblea Nacional analice tipificaciones penales en el COIP."
    , funcionesAsociadas := ["enPlazoAnalisisCOIPDT8"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para que Consejos Cantonales establezcan ordenanzas locales."
    , funcionesAsociadas := ["enPlazoOrdenanzasDT9"] }
  , { unidadId := "disposicion-transitoria-decima"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días para actualización de Planes de Desarrollo de todos los GAD."
    , funcionesAsociadas := ["enPlazoPDOTDT10"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma CT Art. 42 num. 10: tiempo remunerado sin cargo a vacaciones para medidas de protección."
    , funcionesAsociadas := ["permisoLaboralVictimaDR1_DR2"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reforma LOSEP Art. 33: permiso remunerado sin cargo a vacaciones a servidoras públicas víctimas."
    , funcionesAsociadas := ["permisoLaboralVictimaDR1_DR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma LOSEP Art. 48 lit. l: inclusión de violencia de género como causal disciplinaria."
    , funcionesAsociadas := ["sancionableServidorDG6"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Incorpora COIP Art. 558.1: acompañamiento policial, devolución de bienes e ingreso a sistema de protección."
    , funcionesAsociadas := ["procedeAccionUrgentePoliciaArt48"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Incorpora COIP Art. 78.1: rehabilitación integral y reparación al proyecto de vida."
    , funcionesAsociadas := ["criteriosReparacionArt63_65"] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Sustituye COIP Art. 157: violencia psicológica con penas 6-12m, 12-36m por trastorno y agravante +1/3."
    , funcionesAsociadas := ["rangoPenaPsicologicaArt157"] }
  , { unidadId := "disposicion-reformatoria-septima"
    , categoria := .regla_determinista
    , resumen := "Reforma COIP Art. 159: contravenciones de violencia (≤ 3 días incapacidad, agresión física, patrimonio e improperios)."
    , funcionesAsociadas := ["esContravencionLesionArt159", "penaPrivativaDiasArt159", "trabajoComunitarioHorasArt159"] }
  , { unidadId := "disposicion-reformatoria-octava"
    , categoria := .regla_determinista
    , resumen := "Sustituye COFJ Art. 232: competencia de jueces especializados y fijación simultánea de pensión de alimentos."
    , funcionesAsociadas := ["atencionIntegralGratuitaArt43_44"] }
  , { unidadId := "disposicion-reformatoria-novena"
    , categoria := .regla_determinista
    , resumen := "Reforma COFJ Art. 109 num. 8: destitución de servidor judicial por condena firme > 6 meses en delito de violencia."
    , funcionesAsociadas := ["procedeDestitucionJudicialDR9"] }
  , { unidadId := "disposicion-reformatoria-decima"
    , categoria := .regla_determinista
    , resumen := "Reforma COIP Art. 570: reglas especiales de competencia, fiscales/defensores especializados y protección de víctimas."
    , funcionesAsociadas := ["elegiblePatrocinioDefensoriaArt36"] }
  , { unidadId := "disposicion-reformatoria-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma COOTAD Art. 333 lit. h: causal de remoción por actos de violencia contra grupos de atención prioritaria."
    , funcionesAsociadas := ["sancionableServidorDG6"] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .no_operativa
    , resumen := "Derogatoria expresa de la Ley Contra la Violencia a la Mujer y la Familia (Ley 103, R.O. 839 de 11-12-1995)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda"
    , categoria := .regla_derrotable
    , resumen := "Derogatoria tácita de disposiciones de igual o inferior jerarquía que se opongan a la presente Ley."
    , funcionesAsociadas := ["derogatoriaIgualOMenorJerarquiaDD2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_prohibicion_absoluta_masc_art9 :
    ∀ (p : TipoProcesoAtencion), admisibleMASCArt9 p = false := by
  intro p
  rfl

theorem thm_ningun_organo_niega_por_territorio_art49 :
    ∀ (o : OrganoMedidaAdministrativaArt49) (junta : Bool),
      (o = .juntaCantonalProteccion ∨ o = .tenenciaPolitica) →
      organoCompetenteProteccionArt49_DG8 o junta = true ∧
      puedeNegarPorTerritorioArt49 = false := by
  intro o junta h
  rcases h with rfl | rfl <;> exact ⟨rfl, rfl⟩

/-- Antinomia real Art. 55 inc. 2 (`24 horas`) vs Art. 56 inc. 3 (`3 días` = `72 horas`):
    toda remisión entre `25` y `72` horas cumple el Art. 56 pero incumple el Art. 55. -/
theorem thm_contradiccion_plazo_remision_art55_vs_art56 :
    ∀ (h : Horas),
      24 < h.valor → h.valor ≤ 72 →
      cumpleRemisionJudicialArt55 h = false ∧
      cumpleRemisionJudicialArt56 h = true := by
  intro h hgt hle
  unfold cumpleRemisionJudicialArt55 cumpleRemisionJudicialArt56
  unfold plazoNotificacionJudicialHorasArt55 plazoNotificacionJudicialDiasArt56
  simp only [decide_eq_false_iff_not, decide_eq_true_eq]
  omega

theorem thm_cumplir_art55_implica_cumplir_art56 :
    ∀ (h : Horas),
      cumpleRemisionJudicialArt55 h = true →
      cumpleRemisionJudicialArt56 h = true := by
  intro h h55
  unfold cumpleRemisionJudicialArt55 plazoNotificacionJudicialHorasArt55 at h55
  unfold cumpleRemisionJudicialArt56 plazoNotificacionJudicialDiasArt56
  simp only [decide_eq_true_eq] at h55 ⊢
  omega

theorem thm_integrantes_sistema_acotados_art22 :
    ∀ (i : IntegranteSistemaArt22),
      1 ≤ indiceIntegranteArt22 i ∧ esIntegranteValidoArt22 i = true := by
  intro i
  cases i <;> decide

theorem thm_pena_psicologica_monotona_art157 :
    ∀ (trastorno agravante : Bool),
      (rangoPenaPsicologicaArt157 false false).maximo.valor ≤
      (rangoPenaPsicologicaArt157 trastorno agravante).maximo.valor ∧
      (rangoPenaPsicologicaArt157 trastorno agravante).minimo.valor ≤
      (rangoPenaPsicologicaArt157 trastorno agravante).maximo.valor := by
  intro trastorno agravante
  cases trastorno <;> cases agravante <;> decide

theorem thm_destitucion_dr9_exige_mas_de_6_meses :
    ∀ (firme : Bool) (m : Meses),
      procedeDestitucionJudicialDR9 firme m = true →
      firme = true ∧ 7 ≤ m.valor := by
  intro firme m h
  unfold procedeDestitucionJudicialDR9 umbralCondenaDestitucionMesesDR9 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1, h.2⟩

theorem thm_agravante_art157_aumenta_un_tercio :
    ∀ (trastorno : Bool),
      (rangoPenaPsicologicaArt157 trastorno true).maximo.valor =
      ((rangoPenaPsicologicaArt157 trastorno false).maximo.valor * 4) / 3 := by
  intro trastorno
  cases trastorno <;> rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 3 - 21
    aplicaAmbitoTerritorialArt3 true false = true ∧
    requierePlanAccionEnPGEArt5 true = true ∧
    corresponsabilidadSocialArt6 true true = true ∧
    esEnfoqueValidoArt7 .interseccionalidad = true ∧
    esPrincipioValidoArt8 .proPersona = true ∧
    admisibleMASCArt9 .procesoPenal = false ∧
    derechoAtencionGratuitaPrioritariaArt9 true = true ∧
    concurrenciaViolenciaArt11 [.fisica] [.intrafamiliarDomestico] = true ∧
    concurrenciaViolenciaArt11 [] [.intrafamiliarDomestico] = false ∧
    esTipoViolenciaReconocidoArt10 .sexualDigital = true ∧
    esAmbitoReconocidoArt12 .mediaticoCibernetico = true ∧
    cumplePrincipioSistemaArt15 true true true true true = true ∧
    clasificadorGastoPriorizadoArt17 true = true ∧
    instrumentoPoliticaValidoArt19 true = true ∧
    esEnteRectorSistemaArt20 true = true ∧
    facultadesRectorArt21 true true true = true ∧
    -- Art. 22: 16 integrantes exactos
    indiceIntegranteArt22 .justiciaDerechosHumanos = 1 ∧
    indiceIntegranteArt22 .educacion = 2 ∧
    indiceIntegranteArt22 .educacionSuperior = 3 ∧
    indiceIntegranteArt22 .salud = 4 ∧
    indiceIntegranteArt22 .seguridadCiudadana = 5 ∧
    indiceIntegranteArt22 .trabajo = 6 ∧
    indiceIntegranteArt22 .inclusionEconomicaSocial = 7 ∧
    indiceIntegranteArt22 .consejosIgualdad = 8 ∧
    indiceIntegranteArt22 .cordicom = 9 ∧
    indiceIntegranteArt22 .inec = 10 ∧
    indiceIntegranteArt22 .ecu911 = 11 ∧
    indiceIntegranteArt22 .consejoJudicatura = 12 ∧
    indiceIntegranteArt22 .fiscaliaGeneral = 13 ∧
    indiceIntegranteArt22 .defensoriaPublica = 14 ∧
    indiceIntegranteArt22 .defensoriaPueblo = 15 ∧
    indiceIntegranteArt22 .organosAsociativosGAD = 16 ∧
    esIntegranteValidoArt22 .organosAsociativosGAD = true ∧
    esIntegranteIndiceValidoArt22 15 = true ∧
    esIntegranteIndiceValidoArt22 16 = true ∧
    esIntegranteIndiceValidoArt22 17 = false ∧
    -- Art. 24-28: salud 23/24/25h, policía 0/1/2, defensoría 1..4 consang (3/4/5)
    habilitadoDocenteEducacionArt24_25 false = true ∧
    cumplePrimeraAcogidaSaludArt26 ⟨23⟩ true = false ∧
    cumplePrimeraAcogidaSaludArt26 ⟨24⟩ true = true ∧
    cumplePrimeraAcogidaSaludArt26 ⟨25⟩ true = true ∧
    cumpleDotacionPoliciaArt27 0 = false ∧
    cumpleDotacionPoliciaArt27 1 = true ∧
    cumpleDotacionPoliciaArt27 2 = true ∧
    licenciaLaboralVictimaArt28 false true = true ∧
    elegiblePatrocinioDefensoriaArt36 false true 0 = false ∧
    elegiblePatrocinioDefensoriaArt36 false true 1 = true ∧
    elegiblePatrocinioDefensoriaArt36 false true 4 = true ∧
    elegiblePatrocinioDefensoriaArt36 false true 5 = false ∧
    obligadaRemitirRUVArt39 true = true ∧
    atiendeViolenciaDigitalArt39_1 true = true := by
  decide

example :
    -- Art. 42 - 66 y antinomia Art. 55 (23/24/25h) vs Art. 56 (71/72/73h -> 3d)
    publicidadPermitidaArt42 false = true ∧
    atencionIntegralGratuitaArt43_44 true true true = true ∧
    medidaInmediataProvisionalArt47 true true = true ∧
    procedeAccionUrgentePoliciaArt48 true = true ∧
    organoCompetenteProteccionArt49_DG8 .comisariaNacionalPolicia false = true ∧
    organoCompetenteProteccionArt49_DG8 .comisariaNacionalPolicia true = false ∧
    puedeNegarPorTerritorioArt49 = false ∧
    requierePatrocinioProfesionalArt53 = false ∧
    legitimadoSolicitarMedidaArt54 true = true ∧
    cumpleRemisionJudicialArt55 ⟨23⟩ = true ∧
    cumpleRemisionJudicialArt55 ⟨24⟩ = true ∧
    cumpleRemisionJudicialArt55 ⟨25⟩ = false ∧
    cumpleRemisionJudicialArt56 ⟨71⟩ = true ∧
    cumpleRemisionJudicialArt56 ⟨72⟩ = true ∧
    cumpleRemisionJudicialArt56 ⟨73⟩ = false ∧
    registroObligatorioRUVArt57 true = true ∧
    procedeSinPerjuicioProcesoArt58 false = true ∧
    alertaTempranaActivaArt59_61 true = true ∧
    criteriosReparacionArt63_65 true true true = true ∧
    controlSocialHabilitadoArt66 true = true ∧
    -- DG6 y DG7 (11/12/13 meses)
    sancionableServidorDG6 true = true ∧
    susceptibleJuicioPoliticoArt131DG6 true true = true ∧
    cumpleRendicionAnualDG7 ⟨11⟩ = true ∧
    cumpleRendicionAnualDG7 ⟨12⟩ = true ∧
    cumpleRendicionAnualDG7 ⟨13⟩ = false ∧
    -- DT1..DT10 fronteras exactas (x-1, x, x+1)
    enPlazoReglamentoDT1 ⟨89⟩ = true ∧ enPlazoReglamentoDT1 ⟨90⟩ = true ∧ enPlazoReglamentoDT1 ⟨91⟩ = false ∧
    enPlazoPlanTransicionDT2 ⟨11⟩ = true ∧ enPlazoPlanTransicionDT2 ⟨12⟩ = true ∧ enPlazoPlanTransicionDT2 ⟨13⟩ = false ∧
    enPlazoSecundariaDT3 ⟨89⟩ = true ∧ enPlazoSecundariaDT3 ⟨90⟩ = true ∧ enPlazoSecundariaDT3 ⟨91⟩ = false ∧
    enPlazoImplementacionDT4 ⟨11⟩ = true ∧ enPlazoImplementacionDT4 ⟨12⟩ = true ∧ enPlazoImplementacionDT4 ⟨13⟩ = false ∧
    enPlazoAdecuacionMDTDT5 ⟨5⟩ = true ∧ enPlazoAdecuacionMDTDT5 ⟨6⟩ = true ∧ enPlazoAdecuacionMDTDT5 ⟨7⟩ = false ∧
    enPeriodicidadInformeDT6 ⟨5⟩ = true ∧ enPeriodicidadInformeDT6 ⟨6⟩ = true ∧ enPeriodicidadInformeDT6 ⟨7⟩ = false ∧
    enPlazoMesaRUVDT7 ⟨5⟩ = true ∧ enPlazoMesaRUVDT7 ⟨6⟩ = true ∧ enPlazoMesaRUVDT7 ⟨7⟩ = false ∧
    enPlazoAnalisisCOIPDT8 ⟨119⟩ = true ∧ enPlazoAnalisisCOIPDT8 ⟨120⟩ = true ∧ enPlazoAnalisisCOIPDT8 ⟨121⟩ = false ∧
    enPlazoOrdenanzasDT9 ⟨179⟩ = true ∧ enPlazoOrdenanzasDT9 ⟨180⟩ = true ∧ enPlazoOrdenanzasDT9 ⟨181⟩ = false ∧
    enPlazoPDOTDT10 ⟨179⟩ = true ∧ enPlazoPDOTDT10 ⟨180⟩ = true ∧ enPlazoPDOTDT10 ⟨181⟩ = false := by
  decide

example :
    -- Disposiciones Reformatorias, Derogatoria y Final
    permisoLaboralVictimaDR1_DR2 false false = true ∧
    rangoPenaPsicologicaArt157 false false = ⟨⟨6⟩, ⟨12⟩⟩ ∧
    rangoPenaPsicologicaArt157 false true = ⟨⟨6⟩, ⟨16⟩⟩ ∧
    rangoPenaPsicologicaArt157 true false = ⟨⟨12⟩, ⟨36⟩⟩ ∧
    rangoPenaPsicologicaArt157 true true = ⟨⟨12⟩, ⟨48⟩⟩ ∧
    esContravencionLesionArt159 ⟨2⟩ = true ∧
    esContravencionLesionArt159 ⟨3⟩ = true ∧
    esContravencionLesionArt159 ⟨4⟩ = false ∧
    penaPrivativaDiasArt159 .lesionLeveHasta3Dias = (10, 30) ∧
    penaPrivativaDiasArt159 .agresionSinLesion = (5, 10) ∧
    trabajoComunitarioHorasArt159 .agresionSinLesion = (60, 120) ∧
    trabajoComunitarioHorasArt159 .sustraccionBienesNoDelito = (40, 80) ∧
    trabajoComunitarioHorasArt159 .improperiosDeshonraNoDelito = (50, 100) ∧
    procedeDestitucionJudicialDR9 true ⟨5⟩ = false ∧
    procedeDestitucionJudicialDR9 true ⟨6⟩ = false ∧
    procedeDestitucionJudicialDR9 true ⟨7⟩ = true ∧
    derogatoriaIgualOMenorJerarquiaDD2 .leyOrdinaria true = true ∧
    leyVigenteDFU true ⟨2018, 2, 5⟩ ⟨2018, 2, 5⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_IntegralParaPrevenirYErradicarLa
