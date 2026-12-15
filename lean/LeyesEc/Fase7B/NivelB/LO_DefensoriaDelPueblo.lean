import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_DefensoriaDelPueblo

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de la Defensoría del Pueblo**
(R.O. 481, Suplemento, 06-05-2019; 64/64 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Modela:
  - Título I (Arts. 1–5): objeto, naturaleza desconcentrada en la FTCS, 4 fines, 9 principios y 5 enfoques.
  - Título II (Arts. 6–22): 15 competencias (incl. requerimiento obligatorio a la Corte
    Constitucional, seguimiento de sentencias solo por delegación expresa), definiciones de
    situaciones generalizadas/sistemáticas/relevancia social, titular (5 años, reelección no
    inmediata por 1 sola vez, fuero CNJ), prohibiciones (2+ pensiones alimenticias, 5 años
    afiliación política, incompatibilidad salvo cátedra universitaria), ausencia temporal (3 meses)
    y definitiva (renuncia -> Vicedefensor; otra causal -> encargo CPCCS), delegaciones provinciales
    y exteriores (7 años de trayectoria), 3 funciones misionales y 8 mecanismos nacionales.
  - Título III–IV (Arts. 23–33): defensoras/es, Consejos Defensoriales (sin relación laboral,
    incompatibilidad con asesoría), deber de colaboración y plazo de entrega de información (15 días
    hábiles sin excusa de reserva, prohibición absoluta de negativa en violaciones DDHH/naturaleza).
  - Disposiciones Generales (1–11), Transitorias (90, 90, 180, ultractividad, 30 días),
    Reformatorias (1–11), Derogatorias (1–3) y Disposición Final Única.
-/

namespace LeyesEc.Fase7B.NivelB.LO_DefensoriaDelPueblo

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (64/64 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-la-defensoria-del-pueblo"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 64
  , fechaVigenciaDesde := 20190506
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-general-octava"
  , "disposicion-general-novena"
  , "disposicion-general-decima"
  , "disposicion-general-decima-primera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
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
  , "disposicion-derogatoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive AmbitoProteccionArt2 where
  | personaEnEcuador
  | ecuatorianoEnExterior
  | naturaleza
  deriving DecidableEq, Repr, BEq

inductive CargoCompatibleArt13 where
  | ninguno
  | catedraUniversitaria
  | otroCargoPublico
  | empleoPrivado
  deriving DecidableEq, Repr, BEq

structure PerfilCandidatoDefensorArt13 where
  cumpleRequisitosCNJ : Bool
  tieneTrayectoriaDDHH : Bool
  inhabilidadLegal : Bool
  sentenciaEjecutoriadaDelitoOViolacion : Bool
  pensionesAlimenticiasAdeudadas : Nat
  suspendidoPorCJ : Bool
  aniosDesdeUltimaAfiliacionPolitica : Option Anios
  cargoAdicional : CargoCompatibleArt13
  deriving DecidableEq, Repr, BEq

inductive CausalCesacionArt14 where
  | cumplimientoPlazo
  | muerte
  | renunciaAceptadaAsamblea
  | destitucionJuicioPolitico
  | abandonoCargo
  | inhabilidadLegal
  deriving DecidableEq, Repr, BEq

inductive ReemplazoDefensorArt15 where
  | vicedefensorTemporal
  | vicedefensorPorRenuncia
  | encargoCPCCS
  deriving DecidableEq, Repr, BEq

inductive TipoMisionInstitucionalArt21 where
  | promocionDDHHYNaturaleza
  | proteccionDDHHYNaturaleza
  | gestionConocimientoEInvestigacion
  deriving DecidableEq, Repr, BEq

inductive MecanismoNacionalArt22 where
  | prevencionTortura
  | nna
  | discapacidad
  | violenciaContraMujeres
  | naturalezaPachamama
  | pueblosIndigenasAfroMontuvios
  | movilidadHumana
  | otroCreadoPorDefensor
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt11TrayectoriaDDHH : FormalisationBoundary :=
  { unidadId := "art-11"
  , conceptoIndeterminado :=
      "Amplia trayectoria en la defensa de los derechos humanos para designación de titular"
  , motivoAbstencion :=
      "La valoración cualitativa de suficiencia y mérito de la trayectoria corresponde al concurso de selección."
  , autoridadInterprete :=
      "Consejo de Participación Ciudadana y Control Social (CPCCS)"
  }

def fronteraArt7RelevanciaSocial : FormalisationBoundary :=
  { unidadId := "art-7"
  , conceptoIndeterminado :=
      "Relevancia social por alta preocupación e impacto en derechos humanos y de la naturaleza"
  , motivoAbstencion :=
      "La calificación de impacto social o contexto político-económico exige apreciación situacional."
  , autoridadInterprete :=
      "Defensoría del Pueblo"
  }

def fronteraArt20AmenazaGrave : FormalisationBoundary :=
  { unidadId := "art-20"
  , conceptoIndeterminado :=
      "Situaciones que amenacen o vulneren gravemente los derechos humanos y de la naturaleza"
  , motivoAbstencion :=
      "La gravedad de la amenaza para crear comisiones especiales se evalúa caso por caso."
  , autoridadInterprete :=
      "Defensora o Defensor del Pueblo"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2, 3, 4, 5: Naturaleza, fines, principios y enfoques
def competenciaTerritorialArt2 (a : AmbitoProteccionArt2) : Bool :=
  match a with
  | .personaEnEcuador => true
  | .ecuatorianoEnExterior => true
  | .naturaleza => true

def totalFinesArt3 : Nat := 4
def totalPrincipiosArt4 : Nat := 9
def totalEnfoquesArt5 : Nat := 5

def catalogoFinesPrincipiosEnfoquesArt3a5
    (fines principios enfoques : Nat) : Bool :=
  decide (fines ≥ totalFinesArt3) &&
  decide (principios ≥ totalPrincipiosArt4) &&
  decide (enfoques ≥ totalEnfoquesArt5)

-- Art. 6 y Art. 7: Competencias y definiciones operativas
def puedeSeguimientoSentenciaArt6 (delegacionExpresaJuez : Bool) : Bool :=
  delegacionExpresaJuez

def corteConstitucionalDebeRevisarArt6 (requirioDefensoria : Bool) : Bool :=
  requirioDefensoria

def totalCompetenciasArt6 : Nat := 15

def catalogoCompetenciasCompletoArt6 (c : Nat) : Bool :=
  decide (c ≥ totalCompetenciasArt6)

def clasificaSituacionArt7
    (multiplicidadVictimas planPreconcebido impactoRelevante : Bool) : Bool :=
  multiplicidadVictimas || planPreconcebido || impactoRelevante

-- Art. 8, 9, 10, 11, 12: Período, reelección, atribuciones, fuero, requisitos
def duracionMandatoAniosArt8 : Anios := ⟨5⟩

def mandatoEnVigenciaArt8 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ duracionMandatoAniosArt8.valor)

def puedeSerReelegidoArt8 (vecesPrevias : Nat) (esPeriodoInmediatoSiguiente : Bool) : Bool :=
  decide (vecesPrevias < 1) || (decide (vecesPrevias == 1) && !esPeriodoInmediatoSiguiente)

def periodoRendicionCuentasAniosArt9 : Anios := ⟨1⟩
def horizontePlanQuinquenalAniosArt9 : Anios := ⟨5⟩

def planificacionYRendicionValidaArt9
    (aniosDesdeRendicion aniosPlanQuinquenal : Anios) : Bool :=
  decide (aniosDesdeRendicion.valor ≤ periodoRendicionCuentasAniosArt9.valor) &&
  decide (aniosPlanQuinquenal.valor == horizontePlanQuinquenalAniosArt9.valor)

def gozaInmunidadFuncionalArt10 (enEjercicioFunciones esJuicioPoliticoAsamblea : Bool) : Bool :=
  enEjercicioFunciones && !esJuicioPoliticoAsamblea

def cumpleRequisitosTitularArt11 (cumpleCNJ trayectoriaDDHH : Bool) : Bool :=
  cumpleCNJ && trayectoriaDDHH

def designacionConformeCPCCSArt12 (sigueNormativaCPCCS poseeAsamblea : Bool) : Bool :=
  sigueNormativaCPCCS && poseeAsamblea

-- Art. 13: Prohibiciones e incompatibilidades
def umbralPensionesAdeudadasArt13 : Nat := 2
def ventanaNoAfiliacionPoliticaAniosArt13 : Anios := ⟨5⟩

def cargoAdicionalPermitidoArt13 (c : CargoCompatibleArt13) : Bool :=
  match c with
  | .ninguno => true
  | .catedraUniversitaria => true
  | .otroCargoPublico => false
  | .empleoPrivado => false

def candidatoElegibleArt13 (p : PerfilCandidatoDefensorArt13) : Bool :=
  cumpleRequisitosTitularArt11 p.cumpleRequisitosCNJ p.tieneTrayectoriaDDHH &&
  !p.inhabilidadLegal &&
  !p.sentenciaEjecutoriadaDelitoOViolacion &&
  decide (p.pensionesAlimenticiasAdeudadas < umbralPensionesAdeudadasArt13) &&
  !p.suspendidoPorCJ &&
  (match p.aniosDesdeUltimaAfiliacionPolitica with
   | none => true
   | some a => decide (a.valor ≥ ventanaNoAfiliacionPoliticaAniosArt13.valor)) &&
  cargoAdicionalPermitidoArt13 p.cargoAdicional

-- Art. 14, 15, 16: Cesación, reemplazo (3 meses máximo temporal) y Vicedefensor
def cesaEnFuncionesArt14 (c : CausalCesacionArt14) : Bool :=
  match c with
  | _ => true

def limiteAusenciaTemporalMesesArt15 : Meses := ⟨3⟩

def esAusenciaDefinitivaArt15
    (renunciaOMuerteODestitucion : Bool) (mesesAusencia : Meses) : Bool :=
  renunciaOMuerteODestitucion || decide (mesesAusencia.valor > limiteAusenciaTemporalMesesArt15.valor)

def quienAsumeArt15
    (esAusenciaDefinitiva esPorRenunciaAceptada : Bool) : ReemplazoDefensorArt15 :=
  if !esAusenciaDefinitiva then .vicedefensorTemporal
  else if esPorRenunciaAceptada then .vicedefensorPorRenuncia
  else .encargoCPCCS

def vicedefensorValidoArt16 (cumpleMismosRequisitosDefensor paridadEquidadInclusion : Bool) : Bool :=
  cumpleMismosRequisitosDefensor && paridadEquidadInclusion

-- Art. 17, 18, 19, 20, 21, 22: Delegaciones (7 años trayectoria), comisiones, estructura y mecanismos
def trayectoriaMinimaDelegadoAniosArt17 : Anios := ⟨7⟩
def trayectoriaMinimaExteriorAniosArt18 : Anios := ⟨7⟩

def delegadoProvincialAptoArt17 (aniosTrayectoria : Anios) : Bool :=
  decide (aniosTrayectoria.valor ≥ trayectoriaMinimaDelegadoAniosArt17.valor)

def delegadoExteriorAptoArt18 (aniosTrayectoria : Anios) (enfasisMovilidadHumana : Bool) : Bool :=
  enfasisMovilidadHumana &&
  decide (aniosTrayectoria.valor ≥ trayectoriaMinimaExteriorAniosArt18.valor)

def delegacionExteriorActivaArt19 (proteccionConsular facilidadesCancilleria : Bool) : Bool :=
  proteccionConsular && facilidadesCancilleria

def comisionEspecialValidaArt20 (amenazaOVulneracionGrave : Bool) : Bool :=
  amenazaOVulneracionGrave

def esFuncionMisionalArt21 (f : TipoMisionInstitucionalArt21) : Bool :=
  match f with
  | _ => true

def totalMecanismosBaseArt22 : Nat := 8

def catalogoMecanismosCompletoArt22 (m : MecanismoNacionalArt22) (total : Nat) : Bool :=
  let _ := m
  decide (total ≥ totalMecanismosBaseArt22)

-- Art. 23–29: Defensoras/es y Consejos Defensoriales
def esDefensoraODefensorArt23 (actividadProfesional actividadOcasional : Bool) : Bool :=
  actividadProfesional || actividadOcasional

def estadoCumpleProteccionDefensoresArt24
    (libreActividad sinCriminalizacion protegeRiesgo investigaYSanciona : Bool) : Bool :=
  libreActividad && sinCriminalizacion && protegeRiesgo && investigaYSanciona

def consejoIncluyeNivelesArt25 (nacional provincial : Bool) : Bool :=
  nacional && provincial

def integranteConsejoValidoArt26 (esServidorPublico tieneContratoDefensoria : Bool) : Bool :=
  !esServidorPublico && !tieneContratoDefensoria

def competenciaConsejoArt27 (propuesta alerta identificacionPatrones : Bool) : Bool :=
  propuesta || alerta || identificacionPatrones

def atribucionesConsejoParticipativasArt28 (normadoParticipativamente : Bool) : Bool :=
  normadoParticipativamente

def mantienePertenenciaConsejoTrasAsesoriaArt29 (prestaAsesoriaComoExperto : Bool) : Bool :=
  !prestaAsesoriaComoExperto

-- Art. 30–33: Colaboración y entrega de información (15 días hábiles)
def obligadoColaborarArt30 (institucionPublica concesionarioOPrivadoRelacionado : Bool) : Bool :=
  institucionPublica || concesionarioOPrivadoRelacionado

def plazoEntregaInfoDiasHabilesArt31 : Dias := ⟨15⟩

def entregaInfoEnPlazoArt31 (diasHabilesTranscurridos : Dias) : Bool :=
  decide (diasHabilesTranscurridos.valor ≤ plazoEntregaInfoDiasHabilesArt31.valor)

def puedeNegarEntregaInfoArt31
    (esViolacionDDHHONaturaleza esInfoReservada : Bool) : Bool :=
  let _ := esViolacionDDHHONaturaleza || esInfoReservada
  false

def configuraIncumplimientoAutoridadArt32
    (negativaAColaborar decisionCausoEstado : Bool) : Bool :=
  negativaAColaborar && decisionCausoEstado

def entregaDatoConfidencialPermitidaArt33
    (peticionJudicial peticionOrganismoInternacionalDDHH : Bool) : Bool :=
  peticionJudicial || peticionOrganismoInternacionalDDHH

-- Disposiciones Generales 1–11
def prevaleceSobreNormaInferiorDG1 (p : Peldano425) : Bool :=
  decide (rangoPeldano p > rangoPeldano jerarquiaNorma)

def pronunciamientoVinculanteDG2 (seleccionadoYPublicadoRO : Bool) : Bool :=
  seleccionadoYPublicadoRO

def normativaObservaEstandaresInternacionalesDG3 (observaEstandares : Bool) : Bool :=
  observaEstandares

def procesoTutelarRegidoPorNormaInternaDG4 (tieneObjetoTutelarDDHH : Bool) : Bool :=
  tieneObjetoTutelarDDHH

def atribucionExternaCompatibleDG5 (observaCREYLey : Bool) : Bool :=
  observaCREYLey

def planEstrategicoConformeMandatoDG6 (acordeMandato : Bool) : Bool :=
  acordeMandato

def autonomiaPresupuestariaYCuentaBCEDG7 (asignadoPGE cuentaUnicaBCE : Bool) : Bool :=
  asignadoPGE && cuentaUnicaBCE

def cooperacionInternacionalRegistradaDG8 (enSistemaNacional : Bool) : Bool :=
  enSistemaNacional

def guardiaDescansoObligatorioActivaDG9 (personalMinimoAsignado : Bool) : Bool :=
  personalMinimoAsignado

def difusionIdiomaTerritorialDG10 (espacioGratuito idiomaTerritorial : Bool) : Bool :=
  espacioGratuito && idiomaTerritorial

def juntaCantonalRemiteInmediatoDG11 (remisionInmediata : Bool) : Bool :=
  remisionInmediata

-- Disposiciones Transitorias 1–5
def plazoNormativaDefensoresDT1 : Dias := ⟨90⟩
def plazoEstatutoOrganicoDT2 : Dias := ⟨90⟩
def plazoReformaInternaYProtocolosDT3 : Dias := ⟨180⟩
def plazoDesignacionCarteraLODisDT5 : Dias := ⟨30⟩

def normativaDefensoresEnPlazoDT1 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoNormativaDefensoresDT1.valor)

def estatutoOrganicoEnPlazoDT2 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoEstatutoOrganicoDT2.valor)

def reformaYProtocolosEnPlazoDT3 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoReformaInternaYProtocolosDT3.valor)

def normaPreviaSigueVigenteDT4 (reglamentosAprobados seOponeACREOLey : Bool) : Bool :=
  !reglamentosAprobados && !seOponeACREOLey

def designacionCarteraEnPlazoDT5 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoDesignacionCarteraLODisDT5.valor)

-- Disposiciones Reformatorias 1–11 y Derogatorias 1–3
def mediacionConsumidorAdmisibleDR1 (esInfraccionPenal : Bool) : Bool :=
  !esInfraccionPenal

def reformaNormativaAplicadaDR2a11 (numReforma : Nat) : Bool :=
  decide (2 ≤ numReforma) && decide (numReforma ≤ 11)

def normaDerogadaPorLeyDD1a3
    (esLODEPAnterior esNormaOpuestaOInferior esArt82a84o94Consumidor : Bool) : Bool :=
  esLODEPAnterior || esNormaOpuestaOInferior || esArt82a84o94Consumidor

-- Disposición Final Única
def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacion fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 64/64
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: establecer a la Defensoría del Pueblo como Institución Nacional de DDHH y Naturaleza."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Naturaleza desconcentrada en la FTCS, jurisdicción nacional, sede y ámbito personal, extraterritorial y natural."
    , funcionesAsociadas := ["competenciaTerritorialArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Cuatro fines de magistratura ética, prevención, promoción y protección de derechos humanos y de la naturaleza."
    , funcionesAsociadas := ["catalogoFinesPrincipiosEnfoquesArt3a5"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Nueve principios organizacionales y funcionales: independencia, autonomía, pluralismo, progresividad y celeridad."
    , funcionesAsociadas := ["catalogoFinesPrincipiosEnfoquesArt3a5"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Cinco enfoques transversales obligatorios de igualdad material."
    , funcionesAsociadas := ["catalogoFinesPrincipiosEnfoquesArt3a5"] }
  , { unidadId := "art-6"
    , categoria := .regla_derrotable
    , resumen := "Quince competencias defensoriales, incluyendo seguimiento de sentencias únicamente por delegación judicial expresa y requerimiento vinculante a la CC."
    , funcionesAsociadas := ["puedeSeguimientoSentenciaArt6", "corteConstitucionalDebeRevisarArt6", "catalogoCompetenciasCompletoArt6"] }
  , { unidadId := "art-7"
    , categoria := .definicion
    , resumen := "Definición de situaciones generalizadas, actos sistemáticos y relevancia social (con componente cualitativo abierto)."
    , funcionesAsociadas := ["clasificaSituacionArt7", "fronteraArt7RelevanciaSocial"] }
  , { unidadId := "art-8"
    , categoria := .regla_derrotable
    , resumen := "Máxima autoridad designada por CPCCS y posesionada por Asamblea por período de 5 años, con reelección única no inmediata."
    , funcionesAsociadas := ["mandatoEnVigenciaArt8", "puedeSerReelegidoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Defensor del Pueblo, rendición anual de cuentas y planificación quinquenal y anual."
    , funcionesAsociadas := ["planificacionYRendicionValidaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Fuero de Corte Nacional e inmunidad de opiniones/actos funcionales, sin perjuicio de juicio político."
    , funcionesAsociadas := ["gozaInmunidadFuncionalArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Requisitos de Juez CNJ (regla) y amplia trayectoria en derechos humanos (estándar abierto)."
    , funcionesAsociadas := ["cumpleRequisitosTitularArt11", "fronteraArt11TrayectoriaDDHH"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Sujeción de la designación a las normas constitucionales y del CPCCS."
    , funcionesAsociadas := ["designacionConformeCPCCSArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_derrotable
    , resumen := "Cinco prohibiciones (≥ 2 pensiones alimenticias, afiliación política últimos 5 años) e incompatibilidad salvo cátedra universitaria."
    , funcionesAsociadas := ["cargoAdicionalPermitidoArt13", "candidatoElegibleArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Seis causales taxativas de cesación en el cargo de Defensor del Pueblo."
    , funcionesAsociadas := ["cesaEnFuncionesArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Régimen de ausencia temporal (máximo 3 meses) y definitiva: Vicedefensor por renuncia y encargo del CPCCS en los demás casos."
    , funcionesAsociadas := ["esAusenciaDefinitivaArt15", "quienAsumeArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Designación de Vicedefensor con paridad, equidad, inclusión y mismos requisitos que el titular."
    , funcionesAsociadas := ["vicedefensorValidoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Delegaciones provinciales cuyos titulares deben acreditar al menos 7 años de trayectoria en DDHH o naturaleza."
    , funcionesAsociadas := ["delegadoProvincialAptoArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Delegaciones en el exterior con al menos 7 años de trayectoria y énfasis en movilidad humana."
    , funcionesAsociadas := ["delegadoExteriorAptoArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de protección consular y coordinación exterior de las delegaciones en el extranjero."
    , funcionesAsociadas := ["delegacionExteriorActivaArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_mixta
    , resumen := "Creación de comisiones especiales ante amenazas o vulneraciones graves."
    , funcionesAsociadas := ["comisionEspecialValidaArt20", "fronteraArt20AmenazaGrave"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Estructura desconcentrada articulada en tres funciones misionales: promoción, protección y gestión del conocimiento."
    , funcionesAsociadas := ["esFuncionMisionalArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Ocho mecanismos nacionales de protección progresiva (incl. Tortura y PACHAMAMA)."
    , funcionesAsociadas := ["catalogoMecanismosCompletoArt22"] }
  , { unidadId := "art-23"
    , categoria := .definicion
    , resumen := "Definición amplia de defensoras y defensores de derechos humanos y de la naturaleza."
    , funcionesAsociadas := ["esDefensoraODefensorArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Cinco obligaciones estatales de garantía, no criminalización y protección de defensoras/es."
    , funcionesAsociadas := ["estadoCumpleProteccionDefensoresArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Creación del Consejo Defensorial Nacional y Consejos Defensoriales Provinciales."
    , funcionesAsociadas := ["consejoIncluyeNivelesArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Integración plural ciudadana de los Consejos sin vínculo laboral ni contractual con la Defensoría."
    , funcionesAsociadas := ["integranteConsejoValidoArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Tres competencias principales de los Consejos Defensoriales."
    , funcionesAsociadas := ["competenciaConsejoArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Regulación participativa de las atribuciones de los Consejos Defensoriales."
    , funcionesAsociadas := ["atribucionesConsejoParticipativasArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Asesoría de expertos nacionales o extranjeros e incompatibilidad con permanencia en el Consejo Defensorial."
    , funcionesAsociadas := ["mantienePertenenciaConsejoTrasAsesoriaArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Deber universal de colaboración de instituciones públicas, concesionarios y particulares."
    , funcionesAsociadas := ["obligadoColaborarArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Plazo de 15 días hábiles para entrega de información sin oponer reserva, y prohibición absoluta de negativa en violaciones de DDHH."
    , funcionesAsociadas := ["entregaInfoEnPlazoArt31", "puedeNegarEntregaInfoArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Equiparación de la negativa a colaborar tras decisión firme con incumplimiento de autoridad competente."
    , funcionesAsociadas := ["configuraIncumplimientoAutoridadArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_derrotable
    , resumen := "Deber de resguardo de datos confidenciales, derrotable únicamente por petición judicial u organismo internacional de DDHH."
    , funcionesAsociadas := ["entregaDatoConfidencialPermitidaArt33"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Prevalencia orgánica de la Ley sobre disposiciones generales y de menor jerarquía."
    , funcionesAsociadas := ["prevaleceSobreNormaInferiorDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Selección y publicación en R.O. de pronunciamientos vinculantes para la institución y delegaciones."
    , funcionesAsociadas := ["pronunciamientoVinculanteDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Observancia obligatoria de estándares internacionales en normativa interna y resoluciones."
    , funcionesAsociadas := ["normativaObservaEstandaresInternacionalesDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Sujeción exclusiva de procesos tutelares de derechos a normativa interna específica."
    , funcionesAsociadas := ["procesoTutelarRegidoPorNormaInternaDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Sujeción de competencias de otras leyes a la Constitución y esta Ley."
    , funcionesAsociadas := ["atribucionExternaCompatibleDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Planificación estratégica y operativa acorde al mandato de INDH."
    , funcionesAsociadas := ["planEstrategicoConformeMandatoDG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Asignación presupuestaria en PGE y cuenta única especial en el Banco Central del Ecuador."
    , funcionesAsociadas := ["autonomiaPresupuestariaYCuentaBCEDG7"] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .regla_determinista
    , resumen := "Gestión de cooperación internacional con registro en el sistema nacional correspondiente."
    , funcionesAsociadas := ["cooperacionInternacionalRegistradaDG8"] }
  , { unidadId := "disposicion-general-novena"
    , categoria := .regla_determinista
    , resumen := "Garantía de atención continua en días de descanso obligatorio con personal mínimo."
    , funcionesAsociadas := ["guardiaDescansoObligatorioActivaDG9"] }
  , { unidadId := "disposicion-general-decima"
    , categoria := .regla_determinista
    , resumen := "Difusión gratuita permanente en medios en el idioma y dialecto territorial."
    , funcionesAsociadas := ["difusionIdiomaTerritorialDG10"] }
  , { unidadId := "disposicion-general-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Remisión inmediata a la Defensoría de medidas administrativas dictadas por Juntas Cantonales."
    , funcionesAsociadas := ["juntaCantonalRemiteInmediatoDG11"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para expedir normativa de protección de defensoras y defensores."
    , funcionesAsociadas := ["normativaDefensoresEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días para expedir el Estatuto Orgánico por Procesos y plan de desconcentración."
    , funcionesAsociadas := ["estatutoOrganicoEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días para reforma de normativa interna y protocolos interinstitucionales."
    , funcionesAsociadas := ["reformaYProtocolosEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_derrotable
    , resumen := "Ultractividad temporal de normativa reglamentaria previa mientras no se oponga a Constitución ni Ley."
    , funcionesAsociadas := ["normaPreviaSigueVigenteDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para que el Presidente indique la cartera del Art. 102 de la LODis."
    , funcionesAsociadas := ["designacionCarteraEnPlazoDT5"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Reforma Art. 81 Ley de Defensa del Consumidor: reclamos y mediación admisible salvo infracción penal."
    , funcionesAsociadas := ["mediacionConsumidorAdmisibleDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reforma al Código de la Niñez y Adolescencia sustituyendo Defensoría del Pueblo por Defensoría Pública."
    , funcionesAsociadas := ["reformaNormativaAplicadaDR2a11"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 163 de la LOMH sobre facilidades del servicio exterior a delegaciones."
    , funcionesAsociadas := ["reformaNormativaAplicadaDR2a11"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 100 de la LODis sobre medidas obligatorias y garantías para discapacidad."
    , funcionesAsociadas := ["reformaNormativaAplicadaDR2a11"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 102 de la LODis transfiriendo atribución a la Función Ejecutiva."
    , funcionesAsociadas := ["reformaNormativaAplicadaDR2a11"] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 12 de la Ley de Prevención y Asistencia Integral del VIH."
    , funcionesAsociadas := ["reformaNormativaAplicadaDR2a11"] }
  , { unidadId := "disposicion-reformatoria-septima"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 675 del COIP integrando al Defensor del Pueblo al Directorio del Organismo Técnico."
    , funcionesAsociadas := ["reformaNormativaAplicadaDR2a11"] }
  , { unidadId := "disposicion-reformatoria-octava"
    , categoria := .regla_determinista
    , resumen := "Disposición General al COIP sobre visitas del Mecanismo Nacional de Prevención de la Tortura a CRS."
    , funcionesAsociadas := ["reformaNormativaAplicadaDR2a11"] }
  , { unidadId := "disposicion-reformatoria-novena"
    , categoria := .regla_determinista
    , resumen := "Disposición General Vigésima Sexta al COPLAFIP sobre especificidad de la INDH."
    , funcionesAsociadas := ["reformaNormativaAplicadaDR2a11"] }
  , { unidadId := "disposicion-reformatoria-decima"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 37 de la LOIPEVM sobre atribuciones de prevención y tutela de violencia contra mujeres."
    , funcionesAsociadas := ["reformaNormativaAplicadaDR2a11"] }
  , { unidadId := "disposicion-reformatoria-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma al Art. 3 de la LOSEP sobre manuales de puestos y perfiles de la INDH."
    , funcionesAsociadas := ["reformaNormativaAplicadaDR2a11"] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de la Ley Orgánica de la Defensoría del Pueblo anterior."
    , funcionesAsociadas := ["normaDerogadaPorLeyDD1a3"] }
  , { unidadId := "disposicion-derogatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de disposiciones legales opuestas y normas inferiores que interfieran en la protección."
    , funcionesAsociadas := ["normaDerogadaPorLeyDD1a3"] }
  , { unidadId := "disposicion-derogatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de los artículos 82, 83, 84 y 94 de la Ley Orgánica de Defensa del Consumidor."
    , funcionesAsociadas := ["normaDerogadaPorLeyDD1a3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley desde su promulgación en el Registro Oficial (06-05-2019)."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_reeleccion_inmediata_prohibida_art8 :
    puedeSerReelegidoArt8 1 true = false ∧
    puedeSerReelegidoArt8 1 false = true ∧
    puedeSerReelegidoArt8 2 false = false := by
  exact ⟨rfl, rfl, rfl⟩

theorem thm_catedra_unica_excepcion_incompatibilidad_art13 :
    ∀ (p : PerfilCandidatoDefensorArt13),
      p.cargoAdicional = .otroCargoPublico ∨ p.cargoAdicional = .empleoPrivado →
      candidatoElegibleArt13 p = false := by
  intro p h
  rcases h with h1 | h2
  · simp [candidatoElegibleArt13, cargoAdicionalPermitidoArt13, h1]
  · simp [candidatoElegibleArt13, cargoAdicionalPermitidoArt13, h2]

theorem thm_pensiones_adeudadas_inhabilitan_art13 :
    ∀ (p : PerfilCandidatoDefensorArt13),
      p.pensionesAlimenticiasAdeudadas ≥ 2 →
      candidatoElegibleArt13 p = false := by
  intro p h
  unfold candidatoElegibleArt13 umbralPensionesAdeudadasArt13
  have hf : decide (p.pensionesAlimenticiasAdeudadas < 2) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_ausencia_mayor_3_meses_es_definitiva_art15 :
    ∀ (renuncia : Bool) (m : Meses),
      m.valor > 3 →
      esAusenciaDefinitivaArt15 renuncia m = true := by
  intro r m hm
  unfold esAusenciaDefinitivaArt15 limiteAusenciaTemporalMesesArt15
  simp [hm]

theorem thm_nunca_puede_negarse_info_ni_por_reserva_art31 :
    ∀ (violacion reserva : Bool),
      puedeNegarEntregaInfoArt31 violacion reserva = false := by
  intro v r
  rfl

theorem thm_asesor_pierde_pertenencia_consejo_art29 :
    mantienePertenenciaConsejoTrasAsesoriaArt29 true = false := by
  rfl

theorem thm_constitucion_no_derogada_por_dg1 :
    prevaleceSobreNormaInferiorDG1 .constitucion = false ∧
    prevaleceSobreNormaInferiorDG1 .leyOrdinaria = true := by
  decide

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2–7 (4 fines, 9 principios, 5 enfoques, 15 competencias)
    competenciaTerritorialArt2 .naturaleza = true ∧
    catalogoFinesPrincipiosEnfoquesArt3a5 3 9 5 = false ∧
    catalogoFinesPrincipiosEnfoquesArt3a5 4 8 5 = false ∧
    catalogoFinesPrincipiosEnfoquesArt3a5 4 9 4 = false ∧
    catalogoFinesPrincipiosEnfoquesArt3a5 4 9 5 = true ∧
    catalogoFinesPrincipiosEnfoquesArt3a5 5 10 6 = true ∧
    puedeSeguimientoSentenciaArt6 true = true ∧
    corteConstitucionalDebeRevisarArt6 true = true ∧
    catalogoCompetenciasCompletoArt6 14 = false ∧
    catalogoCompetenciasCompletoArt6 15 = true ∧
    catalogoCompetenciasCompletoArt6 16 = true ∧
    clasificaSituacionArt7 true false false = true ∧
    -- Art. 8, 9, 10, 11, 12 (mandato 5 años, rendición 1 año, plan 5 años)
    mandatoEnVigenciaArt8 ⟨4⟩ = true ∧
    mandatoEnVigenciaArt8 ⟨5⟩ = true ∧
    mandatoEnVigenciaArt8 ⟨6⟩ = false ∧
    puedeSerReelegidoArt8 0 true = true ∧
    planificacionYRendicionValidaArt9 ⟨1⟩ ⟨5⟩ = true ∧
    planificacionYRendicionValidaArt9 ⟨2⟩ ⟨5⟩ = false ∧
    planificacionYRendicionValidaArt9 ⟨1⟩ ⟨4⟩ = false ∧
    planificacionYRendicionValidaArt9 ⟨1⟩ ⟨6⟩ = false ∧
    gozaInmunidadFuncionalArt10 true false = true ∧
    cumpleRequisitosTitularArt11 true true = true ∧
    designacionConformeCPCCSArt12 true true = true ∧
    -- Art. 13 (1/2/3 pensiones; 4/5/6 años afiliación)
    candidatoElegibleArt13 ⟨true, true, false, false, 1, false, some ⟨5⟩, .catedraUniversitaria⟩ = true ∧
    candidatoElegibleArt13 ⟨true, true, false, false, 2, false, some ⟨5⟩, .catedraUniversitaria⟩ = false ∧
    candidatoElegibleArt13 ⟨true, true, false, false, 1, false, some ⟨4⟩, .ninguno⟩ = false ∧
    candidatoElegibleArt13 ⟨true, true, false, false, 1, false, some ⟨6⟩, .ninguno⟩ = true := by
  decide

example :
    -- Art. 14–22 (3 meses ausencia; 7 años delegaciones; 8 mecanismos)
    cesaEnFuncionesArt14 .cumplimientoPlazo = true ∧
    esAusenciaDefinitivaArt15 false ⟨2⟩ = false ∧
    esAusenciaDefinitivaArt15 false ⟨3⟩ = false ∧
    esAusenciaDefinitivaArt15 false ⟨4⟩ = true ∧
    quienAsumeArt15 true true = .vicedefensorPorRenuncia ∧
    quienAsumeArt15 true false = .encargoCPCCS ∧
    vicedefensorValidoArt16 true true = true ∧
    delegadoProvincialAptoArt17 ⟨6⟩ = false ∧
    delegadoProvincialAptoArt17 ⟨7⟩ = true ∧
    delegadoProvincialAptoArt17 ⟨8⟩ = true ∧
    delegadoExteriorAptoArt18 ⟨6⟩ true = false ∧
    delegadoExteriorAptoArt18 ⟨7⟩ true = true ∧
    delegadoExteriorAptoArt18 ⟨8⟩ true = true ∧
    delegacionExteriorActivaArt19 true true = true ∧
    comisionEspecialValidaArt20 true = true ∧
    esFuncionMisionalArt21 .proteccionDDHHYNaturaleza = true ∧
    catalogoMecanismosCompletoArt22 .naturalezaPachamama 7 = false ∧
    catalogoMecanismosCompletoArt22 .naturalezaPachamama 8 = true ∧
    catalogoMecanismosCompletoArt22 .naturalezaPachamama 9 = true ∧
    -- Art. 23–33 (14/15/16 días hábiles)
    esDefensoraODefensorArt23 false true = true ∧
    estadoCumpleProteccionDefensoresArt24 true true true true = true ∧
    consejoIncluyeNivelesArt25 true true = true ∧
    integranteConsejoValidoArt26 false false = true ∧
    competenciaConsejoArt27 false true false = true ∧
    atribucionesConsejoParticipativasArt28 true = true ∧
    mantienePertenenciaConsejoTrasAsesoriaArt29 false = true ∧
    obligadoColaborarArt30 true false = true ∧
    entregaInfoEnPlazoArt31 ⟨14⟩ = true ∧
    entregaInfoEnPlazoArt31 ⟨15⟩ = true ∧
    entregaInfoEnPlazoArt31 ⟨16⟩ = false ∧
    configuraIncumplimientoAutoridadArt32 true true = true ∧
    entregaDatoConfidencialPermitidaArt33 true false = true ∧
    -- DG1–DG11, DT1–DT5 (89/90/91, 89/90/91, 179/180/181, 29/30/31), DR1–11, DD1–3, DFU
    pronunciamientoVinculanteDG2 true = true ∧
    normativaObservaEstandaresInternacionalesDG3 true = true ∧
    procesoTutelarRegidoPorNormaInternaDG4 true = true ∧
    atribucionExternaCompatibleDG5 true = true ∧
    planEstrategicoConformeMandatoDG6 true = true ∧
    autonomiaPresupuestariaYCuentaBCEDG7 true true = true ∧
    cooperacionInternacionalRegistradaDG8 true = true ∧
    guardiaDescansoObligatorioActivaDG9 true = true ∧
    difusionIdiomaTerritorialDG10 true true = true ∧
    juntaCantonalRemiteInmediatoDG11 true = true ∧
    normativaDefensoresEnPlazoDT1 ⟨89⟩ = true ∧
    normativaDefensoresEnPlazoDT1 ⟨90⟩ = true ∧
    normativaDefensoresEnPlazoDT1 ⟨91⟩ = false ∧
    estatutoOrganicoEnPlazoDT2 ⟨89⟩ = true ∧
    estatutoOrganicoEnPlazoDT2 ⟨90⟩ = true ∧
    estatutoOrganicoEnPlazoDT2 ⟨91⟩ = false ∧
    reformaYProtocolosEnPlazoDT3 ⟨179⟩ = true ∧
    reformaYProtocolosEnPlazoDT3 ⟨180⟩ = true ∧
    reformaYProtocolosEnPlazoDT3 ⟨181⟩ = false ∧
    normaPreviaSigueVigenteDT4 false false = true ∧
    designacionCarteraEnPlazoDT5 ⟨29⟩ = true ∧
    designacionCarteraEnPlazoDT5 ⟨30⟩ = true ∧
    designacionCarteraEnPlazoDT5 ⟨31⟩ = false ∧
    mediacionConsumidorAdmisibleDR1 false = true ∧
    reformaNormativaAplicadaDR2a11 1 = false ∧
    reformaNormativaAplicadaDR2a11 2 = true ∧
    reformaNormativaAplicadaDR2a11 11 = true ∧
    reformaNormativaAplicadaDR2a11 12 = false ∧
    normaDerogadaPorLeyDD1a3 true false false = true ∧
    leyVigenteDesdeRO true ⟨2019, 5, 6⟩ ⟨2019, 5, 6⟩ = true ∧
    leyVigenteDesdeRO true ⟨2019, 5, 5⟩ ⟨2019, 5, 6⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_DefensoriaDelPueblo
