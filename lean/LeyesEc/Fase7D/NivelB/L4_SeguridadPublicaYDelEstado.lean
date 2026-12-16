import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_SeguridadPublicaYDelEstado

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos, sin evaluación nativa)
de la **Ley de Seguridad Pública y del Estado**
(R.O. 35, Suplemento, 28-09-2009; consolidado con reformas al 02-10-2026; 66/66 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 11-innum-1 (`inconstitucional`, sin texto vigente) y Art. 24 (`derogado`) se clasifican como `.no_operativa`.
  - Plazos y umbrales literales formalizados: `4` meses (Art. 6), `90` días (Art. 10), `3` meses (Art. 10.3),
    `5`/`10`/`15` años de clasificación (Art. 19), `24` h / `3` días / `60` días + `1` renovación / `15` años (Art. 20),
    `90` días y `2` renovaciones en emergencia del sistema (Art. 27-innum-4), `60` + `30` días y `48` h en estado de excepción (Arts. 30–31),
    `40` km y `10` millas náuticas y `5` años de domicilio/vínculo en frontera (Arts. 39–40), `30` días (DT1) y `360` días (DT4).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_SeguridadPublicaYDelEstado

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (66/66 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-seguridad-publica-y-del-estado"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 66
  , fechaVigenciaDesde := 20090928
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
  , "art-10-1"
  , "art-10-2"
  , "art-10-3"
  , "art-10-4"
  , "art-10-5"
  , "art-11"
  , "art-11-innum-1"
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
  , "art-27-innum-1"
  , "art-27-innum-2"
  , "art-27-innum-3"
  , "art-27-innum-4"
  , "art-27-innum-5"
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
  , "art-43-1"
  , "art-44"
  , "art-45"
  , "art-46"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive PrincipioSeguridadArt4 where
  | integralidad
  | complementariedad
  | prioridadYOportunidad
  | proporcionalidad
  | prevalencia
  | responsabilidad
  deriving DecidableEq, Repr, BEq

inductive MiembroConsejoSeguridadArt6 where
  | presidencia
  | vicepresidencia
  | asambleaNacional
  | consejoJudicatura
  | corteNacionalJusticia
  | funcionTransparencia
  | coordinadorSeguridad
  | defensaNacional
  | seguridadCiudadana
  | relacionesExteriores
  | enteRectorInteligencia
  | comandoConjuntoFFAA
  | policiaNacional
  | rehabilitacionSocial
  | invitadoPresidente
  deriving DecidableEq, Repr, BEq

inductive NivelClasificacionInfoArt19 where
  | publica
  | reservada
  | secreta
  | secretisima
  deriving DecidableEq, Repr, BEq

inductive CausalEmergenciaSistemaArt27_3 where
  | sugerenciaFundadaSNI
  | desastreNaturalOAntropico
  | amenazaInminenteConflictoArmado
  deriving DecidableEq, Repr, BEq

inductive MedidaEmergenciaSistemaArt27_2 where
  | limitarDerechosConstitucionales
  | recaudacionAnticipadaTributos
  | desviarFondosPublicos
  | trasladarSedeGobierno
  | censuraPreviaSinRelacion
  | establecerZonaSeguridad
  | emplearFFAAPoliciaYReservas
  | cerrarOHabilitarPuertosYAeropuertos
  | movilizacionYRequisiciones
  | planOperativoConjunto
  deriving DecidableEq, Repr, BEq

inductive CausalEstadoExcepcionArt32 where
  | agresion
  | conflictoArmadoInternacional
  | conflictoArmadoInterno
  | graveConmocionInterna
  | calamidadPublica
  | desastreNatural
  deriving DecidableEq, Repr, BEq

inductive AmbitoEjecutorArt11 where
  | defensaNacional
  | seguridadCiudadanaOrdenPublico
  | prevencion
  | gestionIntegralRiesgos
  | gestionPenitenciaria
  deriving DecidableEq, Repr, BEq

inductive DatoProtegidoArt22 where
  | etnia
  | orientacionSexual
  | credoReligioso
  | posicionPolitica
  | pertenenciaOrganizacionLicita
  | amenazaSeguridadIntegral
  deriving DecidableEq, Repr, BEq

structure Kilometros where
  valor : Nat
  deriving DecidableEq, Repr, BEq, Ord

structure MillasNauticas where
  valor : Nat
  deriving DecidableEq, Repr, BEq, Ord

-- ============================================================================
-- 3. Constantes y umbrales normativos (0 constantes muertas)
-- ============================================================================

def periodicidadMesesConsejoArt6 : Meses := ⟨4⟩
def plazoDiasPlanSeguridadArt10 : Dias := ⟨90⟩
def periodicidadMaxMesesPoliticaCriminalArt10_3 : Meses := ⟨3⟩

def aniosDesclasificacionReservadaArt19 : Anios := ⟨5⟩
def aniosDesclasificacionSecretaArt19 : Anios := ⟨10⟩
def aniosDesclasificacionSecretisimaArt19 : Anios := ⟨15⟩

def horasResolucionJudicialEncubiertaArt20 : Horas := ⟨24⟩
def diasApelacionEncubiertaArt20 : Dias := ⟨3⟩
def diasMaxAutorizacionEncubiertaArt20 : Dias := ⟨60⟩
def maxRenovacionesEncubiertaArt20 : Nat := 1
def aniosDesclasificacionRegistroJudicialArt20 : Anios := ⟨15⟩

def diasMaxEmergenciaSistemaArt27_4 : Dias := ⟨90⟩
def maxRenovacionesEmergenciaSistemaArt27_4 : Nat := 2

def diasMaxEstadoExcepcionArt30 : Dias := ⟨60⟩
def diasMaxRenovacionExcepcionArt30 : Dias := ⟨30⟩
def horasNotificacionExcepcionArt31 : Horas := ⟨48⟩

def kmFranjaTerrestreFronteraArt39 : Kilometros := ⟨40⟩
def millasMaritimaFronteraArt39 : MillasNauticas := ⟨10⟩
def aniosMinimosDomicilioOUnionFronteraArt40 : Anios := ⟨5⟩

def plazoReglamentoRegistroEncubiertoDT1 : Dias := ⟨30⟩
def plazoFusionCorpecuadorDT4 : Dias := ⟨360⟩

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1 - 5
def ambitoProteccionSeguridadArt1 (resideEnExterior : Bool) (esEcuatoriano : Bool) (enTerritorioNacional : Bool) : Bool :=
  enTerritorioNacional || (resideEnExterior && esEcuatoriano)

def materiaProtegidaSeguridadArt2 (riesgoTecnologicoOMilitar : Bool) (patrimonioODiversidad : Bool) (soberania : Bool) : Bool :=
  riesgoTecnologicoOMilitar || patrimonioODiversidad || soberania

def deberGarantiaEstadoArt3 (aTravesDelSistema : Bool) (marcoDerechosHumanos : Bool) : Bool :=
  aTravesDelSistema && marcoDerechosHumanos

def cumplePrincipiosSeguridadArt4
    (p : PrincipioSeguridadArt4) (enEstadoExcepcion : Bool) (restringeContenidoEsencial : Bool) : Bool :=
  match p with
  | .prevalencia => !restringeContenidoEsencial || enEstadoExcepcion
  | _ => !restringeContenidoEsencial

def integraSistemaSeguridadArt5 (dirigePresidencia : Bool) (sujetoAControlEstatal : Bool) : Bool :=
  dirigePresidencia && sujetoAControlEstatal

-- Art. 6 - 10.5
def esMiembroPermanenteConsejoArt6 (m : MiembroConsejoSeguridadArt6) : Bool :=
  match m with
  | .invitadoPresidente => false
  | _ => true

def reunionPeriodicaConsejoEnPlazoArt6 (mesesDesdeUltima : Meses) : Bool :=
  decide (mesesDesdeUltima.valor ≤ periodicidadMesesConsejoArt6.valor)

def funcionConsejoSeguridadArt7 (asesorarORecomendarAlPresidente : Bool) : Bool :=
  asesorarORecomendarAlPresidente

def puedeDivulgarActaConsejoArt8 (fueClasificada : Bool) (plazoCumplido : Bool) : Bool :=
  !fueClasificada || plazoCumplido

def entidadCoordinadoraValidaArt9 (adscritaPresidencia : Bool) (noSuperponeEjecutores : Bool) : Bool :=
  adscritaPresidencia && noSuperponeEjecutores

def presentacionPlanSeguridadEnPlazoArt10 (diasDesdePlanDesarrollo : Dias) : Bool :=
  decide (diasDesdePlanDesarrollo.valor ≤ plazoDiasPlanSeguridadArt10.valor)

def rolConsejoPoliticaCriminalArt10_1 (apruebaPoliticaCriminalArticulada : Bool) : Bool :=
  apruebaPoliticaCriminalArticulada

def integracionConsejoPoliticaCriminalArt10_2 (rangoDelegadoAlMenosSubsecretario : Bool) (asesorAsambleaSinVoto : Bool) : Bool :=
  rangoDelegadoAlMenosSubsecretario && asesorAsambleaSinVoto

def reunionTrimestralPoliticaCriminalArt10_3 (mesesDesdeUltima : Meses) : Bool :=
  decide (mesesDesdeUltima.valor ≤ periodicidadMaxMesesPoliticaCriminalArt10_3.valor)

def atribucionRectoriaPoliticaCriminalArt10_4 (asumeMateriasDistintas : Bool) : Bool :=
  !asumeMateriasDistintas

def planPoliticaCriminalCompletoArt10_5 (incluyeDiagnosticoYMetas : Bool) (evaluacionAnualYQuinquenal : Bool) : Bool :=
  incluyeDiagnosticoYMetas && evaluacionAnualYQuinquenal

-- Art. 11 - 23
def organoEjecutorCompetenteArt11 (a : AmbitoEjecutorArt11) (enEstadoExcepcionODispuesto : Bool) (apoyoFFAAAPolicia : Bool) : Bool :=
  match a with
  | .seguridadCiudadanaOrdenPublico => !apoyoFFAAAPolicia || enEstadoExcepcionODispuesto
  | _ => true

def unidadMovilizacionValidaArt12 (adscritaACoordinadora : Bool) : Bool :=
  adscritaACoordinadora

def ministroSNIValidoArt13 (nombradoPorPresidente : Bool) (miembroActivoFFAAOPolicia : Bool) : Bool :=
  nombradoPorPresidente && !miembroActivoFFAAOPolicia

def clasificaActividadInteligenciaArt14 (esObtencionYAnalisisAmenazas : Bool) (paraContrarrestarRiesgo : Bool) : String :=
  if paraContrarrestarRiesgo then "contrainteligencia"
  else if esObtencionYAnalisisAmenazas then "inteligencia"
  else "otra"

def cumpleRequisitosSNIArt15 (planAprobadoPresidente : Bool) (tienePersonalExtranjero : Bool) : Bool :=
  planAprobadoPresidente && !tienePersonalExtranjero

def remiteReglamentoSNIArt16 (regladoEnReglamento : Bool) : Bool :=
  regladoEnReglamento

def entregaInfoASNIProcedeArt17 (conocimientoPrevioPresidente : Bool) : Bool :=
  conocimientoPrevioPresidente

def regimenFondoReservadoSNIArt18 (montoGlobalPublicoPGE : Bool) (asignacionEspecificaClasificada : Bool) : Bool :=
  montoGlobalPublicoPGE && asignacionEspecificaClasificada

def infoDesclasificadaArt19 (nivel : NivelClasificacionInfoArt19) (aniosTranscurridos : Anios) (reclasificada : Bool) : Bool :=
  match nivel with
  | .publica => true
  | .reservada => decide (aniosTranscurridos.valor ≥ aniosDesclasificacionReservadaArt19.valor)
  | .secreta => decide (aniosTranscurridos.valor ≥ aniosDesclasificacionSecretaArt19.valor)
  | .secretisima => !reclasificada && decide (aniosTranscurridos.valor ≥ aniosDesclasificacionSecretisimaArt19.valor)

def resolucionJudicialEncubiertaEnPlazoArt20 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ horasResolucionJudicialEncubiertaArt20.valor)

def apelacionEncubiertaEnPlazoArt20 (diasDesdeNegativa : Dias) : Bool :=
  decide (diasDesdeNegativa.valor ≤ diasApelacionEncubiertaArt20.valor)

def autorizacionEncubiertaVigenteArt20 (diasSolicitados : Dias) (renovaciones : Nat) (aniosRegistro : Anios) : Bool × Bool :=
  let plazoValido := decide (diasSolicitados.valor ≤ diasMaxAutorizacionEncubiertaArt20.valor) &&
                     decide (renovaciones ≤ maxRenovacionesEncubiertaArt20)
  let registroDesclasificado := decide (aniosRegistro.valor ≥ aniosDesclasificacionRegistroJudicialArt20.valor)
  (plazoValido, registroDesclasificado)

def destruccionSoportesValidaArt21 (sinAccionPenal : Bool) (autorizacionYPresenciaJuez : Bool) (notificacionPreviaInvestigado : Bool) : Bool :=
  sinAccionPenal && autorizacionYPresenciaJuez && notificacionPreviaInvestigado

def recoleccionDatosPermitidaArt22 (d : DatoProtegidoArt22) : Bool :=
  match d with
  | .amenazaSeguridadIntegral => true
  | _ => false

def politicaSeguridadCiudadanaArt23 (privilegiaPrevencionYDDHH : Bool) : Bool :=
  privilegiaPrevencionYDDHH

-- Art. 25 - 27.5
def controlInternoSNIArt25 (concurrente : Bool) (evaluadoPorEnteRector : Bool) : Bool :=
  concurrente && evaluadoPorEnteRector

def rendicionGastosReservadosArt26 (anteContralorConRespaldo : Bool) (sinBeneficiarios : Bool) : Bool :=
  anteContralorConRespaldo && sinBeneficiarios

def prescripcionIniciaTrasDesclasificacionArt27 (infoDesclasificada : Bool) : Bool :=
  infoDesclasificada

def facultadEstadoEmergenciaSistemaArt27_1 (decretoPresidencial : Bool) (respetaCompetencias : Bool) : Bool :=
  decretoPresidencial && respetaCompetencias

def medidaProhibidaEnEmergenciaSistemaArt27_2 (m : MedidaEmergenciaSistemaArt27_2) : Bool :=
  match m with
  | .planOperativoConjunto => false
  | _ => true

def causalEmergenciaSistemaValidaArt27_3 (c : CausalEmergenciaSistemaArt27_3) : Bool :=
  match c with
  | .sugerenciaFundadaSNI => true
  | .desastreNaturalOAntropico => true
  | .amenazaInminenteConflictoArmado => true

def emergenciaSistemaEnPlazoArt27_4 (diasPeriodo : Dias) (renovaciones : Nat) : Bool :=
  decide (diasPeriodo.valor ≤ diasMaxEmergenciaSistemaArt27_4.valor) &&
  decide (renovaciones ≤ maxRenovacionesEmergenciaSistemaArt27_4)

def comandoEmergenciaSistemaArt27_5 (cooperacionInterinstitucional : Bool) (comandoSegunMision : Bool) : Bool :=
  cooperacionInterinstitucional && comandoSegunMision

-- Art. 28 - 37
def esEstadoExcepcionLegalArt28 (regimenLegalidad : Bool) (sinArbitrariedad : Bool) : Bool :=
  regimenLegalidad && sinArbitrariedad

def decretoEstadoExcepcionValidoArt29 (facultadDirectaPresidente : Bool) (cumplePrincipiosConstitucionales : Bool) (noInterrumpeFunciones : Bool) : Bool :=
  facultadDirectaPresidente && cumplePrincipiosConstitucionales && noInterrumpeFunciones

def estadoExcepcionEnPlazoArt30 (diasIniciales diasRenovacion : Dias) : Bool :=
  decide (diasIniciales.valor ≤ diasMaxEstadoExcepcionArt30.valor) &&
  decide (diasRenovacion.valor ≤ diasMaxRenovacionExcepcionArt30.valor)

def notificacionEstadoExcepcionValidaArt31 (horasTranscurridas : Horas) (notificaAsambleaYCC : Bool) : Bool :=
  notificaAsambleaYCC && decide (horasTranscurridas.valor ≤ horasNotificacionExcepcionArt31.valor)

def causalEstadoExcepcionValidaArt32 (c : CausalEstadoExcepcionArt32) : Bool :=
  match c with
  | .agresion => true
  | .conflictoArmadoInternacional => true
  | .conflictoArmadoInterno => true
  | .graveConmocionInterna => true
  | .calamidadPublica => true
  | .desastreNatural => true

def responsabilidadAbusoExcepcionArt33 (comprobadoAbuso : Bool) (_obedienciaOrdenSuperior : Bool) : Bool :=
  comprobadoAbuso

def gestionDesastreNaturalArt34 (aCargoDefensaCivil : Bool) (coordinacionGADYSociedad : Bool) : Bool :=
  aCargoDefensaCivil && coordinacionGADYSociedad

def coordinacionFuerzasExcepcionArt35 (apoyoFFAAAPolicia : Bool) (coordinacionMinistroGobierno : Bool) : Bool :=
  apoyoFFAAAPolicia && coordinacionMinistroGobierno

def movilizacionNacionalValidaArt36 (estadoExcepcionDecretado : Bool) (medianteDireccionMovilizacion : Bool) : Bool :=
  estadoExcepcionDecretado && medianteDireccionMovilizacion

def regimenRequisicionBienesArt37 (esFungible : Bool) (devuelto : Bool) (indemnizadoJustoValor : Bool) : Bool :=
  if esFungible then indemnizadoJustoValor else devuelto && indemnizadoJustoValor

-- Art. 38 - 46
def esZonaSeguridadArt38 (esFrontera : Bool) (esCentroPrivacionLibertad : Bool) (esAreaReservadaPresidencial : Bool) : Bool :=
  esFrontera || esCentroPrivacionLibertad || esAreaReservadaPresidencial

def enZonaSeguridadFronteraArt39 (distTerrestre : Kilometros) (distMaritima : MillasNauticas) : Bool :=
  decide (distTerrestre.valor ≤ kmFranjaTerrestreFronteraArt39.valor) ||
  decide (distMaritima.valor ≤ millasMaritimaFronteraArt39.valor)

def adquisicionTierrasZonaSeguridadPermitidaArt40
    (esExtranjeroOPJConExtranjeros : Bool)
    (enAreaUrbanaOPoblada : Bool)
    (aniosUnionEcuatoriano : Anios)
    (aniosDomicilioSocios : Anios) : Bool :=
  !esExtranjeroOPJConExtranjeros ||
  enAreaUrbanaOPoblada ||
  decide (aniosUnionEcuatoriano.valor ≥ aniosMinimosDomicilioOUnionFronteraArt40.valor) ||
  decide (aniosDomicilioSocios.valor ≥ aniosMinimosDomicilioOUnionFronteraArt40.valor)

def concesionZonaSeguridadConInformesArt41 (informeDefensa : Bool) (informeSeguridadCiudadana : Bool) : Bool :=
  informeDefensa && informeSeguridadCiudadana

def regulacionSectorEstrategicoArt42 (acatadaPorGAD : Bool) (noRiesgoSeguridad : Bool) : Bool :=
  acatadaPorGAD && noRiesgoSeguridad

def proteccionMilitarInfraestructuraArt43 (inseguridadCritica : Bool) (dispuestaPorMinistroDefensa : Bool) : Bool :=
  inseguridadCritica && dispuestaPorMinistroDefensa

def contratoEstrategicoConClausulasArt43_1 (incluyeClausulasSeguridad : Bool) (sinRiesgoSeguridad : Bool) : Bool :=
  incluyeClausulasSeguridad && sinRiesgoSeguridad

def puedeIntegrarDirectorioFuerzaPublicaArt44
    (esMiembroActivo : Bool) (esSeguridadSocialFuerza : Bool) (esEmpresaSeguridad : Bool) : Bool :=
  !esMiembroActivo || esSeguridadSocialFuerza || esEmpresaSeguridad

def participacionCiudadanaPermitidaArt45 (involucraUsoLegitimoFuerza : Bool) : Bool :=
  !involucraUsoLegitimoFuerza

def remisionInfraccionPenalArt46 (esInfraccionPenal : Bool) : Bool :=
  esInfraccionPenal

-- Disposiciones
def sustitucionReferenciaCOSENADG1 (mencionaCOSENA : Bool) : String :=
  if mencionaCOSENA then "Ministerio de Coordinacion de Seguridad" else "sin_cambio"

def continuidadCarreraEnSNIDG2 (enServicioSNI : Bool) (subordinadoEnteRectorSNI : Bool) : Bool :=
  enServicioSNI && subordinadoEnteRectorSNI

def normativaCarreraSNIDG3 (fijadaPorSENRES : Bool) : Bool :=
  fijadaPorSENRES

def normativaRegistroEncubiertoEnPlazoDT1 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ plazoReglamentoRegistroEncubiertoDT1.valor)

def transicionPersonalCOSENADT2 (evaluadoYCalificado : Bool) : Bool :=
  evaluadoYCalificado

def transferenciaDNIAEnteRectorSNIDT3 (activosYPasivosTransferidos : Bool) (personalEvaluado : Bool) : Bool :=
  activosYPasivosTransferidos && personalEvaluado

def fusionCorpecuadorEnPlazoDT4 (diasDesdeVigencia : Dias) (fondosLitGAgricultura : Bool) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoFusionCorpecuadorDT4.valor) && fondosLitGAgricultura

def leyVigenteSeguridadPublicaDF (fechaConsulta : Nat) : Bool :=
  decide (fechaConsulta ≥ 20090928)

-- ============================================================================
-- 5. Clasificación exhaustiva del 100 % de unidades (66/66)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Objeto de la ley de seguridad integral y protección de ecuatorianos en el exterior."
    , funcionesAsociadas := ["ambitoProteccionSeguridadArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito de estrategias de seguridad, patrimonio y control de riesgos tecnológicos y armas."
    , funcionesAsociadas := ["materiaProtegidaSeguridadArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Deber estatal de garantizar seguridad integral a través del Sistema en marco de DDHH."
    , funcionesAsociadas := ["deberGarantiaEstadoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Principios de integralidad, complementariedad, oportunidad, proporcionalidad, prevalencia y responsabilidad."
    , funcionesAsociadas := ["cumplePrincipiosSeguridadArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Conformación del Sistema de Seguridad Pública y del Estado y control interfuncional."
    , funcionesAsociadas := ["integraSistemaSeguridadArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Integración de 14 miembros del Consejo de Seguridad Pública y del Estado y reunión cada 4 meses."
    , funcionesAsociadas := ["esMiembroPermanenteConsejoArt6", "reunionPeriodicaConsejoEnPlazoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Funciones asesoras y de recomendación del Consejo de Seguridad Pública y del Estado."
    , funcionesAsociadas := ["funcionConsejoSeguridadArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Clasificación y restricción de divulgación de sesiones y actas del Consejo."
    , funcionesAsociadas := ["puedeDivulgarActaConsejoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Entidad coordinadora de seguridad pública y del Estado adscrita a Presidencia."
    , funcionesAsociadas := ["entidadCoordinadoraValidaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_mixta
    , resumen := "Funciones de la entidad coordinadora y plazo de 90 días para presentar el Plan Nacional de Seguridad Integral."
    , funcionesAsociadas := ["presentacionPlanSeguridadEnPlazoArt10"] }
  , { unidadId := "art-10-1"
    , categoria := .definicion
    , resumen := "Definición del Consejo Nacional de Política Criminal y su objeto."
    , funcionesAsociadas := ["rolConsejoPoliticaCriminalArt10_1"] }
  , { unidadId := "art-10-2"
    , categoria := .regla_determinista
    , resumen := "Integración del Consejo Nacional de Política Criminal y régimen de delegaciones."
    , funcionesAsociadas := ["integracionConsejoPoliticaCriminalArt10_2"] }
  , { unidadId := "art-10-3"
    , categoria := .regla_determinista
    , resumen := "Funcionamiento del Consejo Nacional de Política Criminal y reunión al menos cada trimestre (3 meses)."
    , funcionesAsociadas := ["reunionTrimestralPoliticaCriminalArt10_3"] }
  , { unidadId := "art-10-4"
    , categoria := .regla_determinista
    , resumen := "Rectoría exclusiva de la política criminal y derechos humanos."
    , funcionesAsociadas := ["atribucionRectoriaPoliticaCriminalArt10_4"] }
  , { unidadId := "art-10-5"
    , categoria := .regla_determinista
    , resumen := "Contenido del Plan de Política Criminal y evaluación periódica anual y quinquenal."
    , funcionesAsociadas := ["planPoliticaCriminalCompletoArt10_5"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Órganos ejecutores del Sistema y criterios modulados de apoyo de FFAA a Policía Nacional."
    , funcionesAsociadas := ["organoEjecutorCompetenteArt11"] }
  , { unidadId := "art-11-innum-1"
    , categoria := .no_operativa
    , resumen := "Artículo innumerado declarado inconstitucional sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Dirección Nacional de Movilización como unidad administrativa de la entidad coordinadora."
    , funcionesAsociadas := ["unidadMovilizacionValidaArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Ente rector del Sistema Nacional de Inteligencia y restricción de no ser miembro activo FFAA/Policía."
    , funcionesAsociadas := ["ministroSNIValidoArt13"] }
  , { unidadId := "art-14"
    , categoria := .definicion
    , resumen := "Definiciones legales de inteligencia y contrainteligencia."
    , funcionesAsociadas := ["clasificaActividadInteligenciaArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Responsabilidades del ente rector del SNI y prohibición de personal extranjero."
    , funcionesAsociadas := ["cumpleRequisitosSNIArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Remisión al reglamento para pesos, contrapesos y procedimientos del SNI."
    , funcionesAsociadas := ["remiteReglamentoSNIArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Entrega de información al SNI condicionada a conocimiento previo del Presidente."
    , funcionesAsociadas := ["entregaInfoASNIProcedeArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Fondo permanente de gastos especiales del SNI con monto público y asignaciones reservadas."
    , funcionesAsociadas := ["regimenFondoReservadoSNIArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Clasificación de información en reservada (5 años), secreta (10 años) y secretísima (15 años)."
    , funcionesAsociadas := ["infoDesclasificadaArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Control judicial de operaciones encubiertas: 24h resolución, 3d apelación, 60d + 1 renovación, 15 años archivo."
    , funcionesAsociadas := ["resolucionJudicialEncubiertaEnPlazoArt20", "apelacionEncubiertaEnPlazoArt20", "autorizacionEncubiertaVigenteArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Destrucción de soportes de operaciones encubiertas sin acción penal, previa notificación al investigado."
    , funcionesAsociadas := ["destruccionSoportesValidaArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Prohibición de inteligencia basada en etnia, orientación sexual, credo, posición política o actividad lícita."
    , funcionesAsociadas := ["recoleccionDatosPermitidaArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Seguridad ciudadana como política de Estado preventiva e integral."
    , funcionesAsociadas := ["politicaSeguridadCiudadanaArt23"] }
  , { unidadId := "art-24"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Mecanismos de control interno concurrente en organismos del SNI."
    , funcionesAsociadas := ["controlInternoSNIArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Rendición de cuentas de gastos especiales ante el Contralor General del Estado."
    , funcionesAsociadas := ["rendicionGastosReservadosArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Interrupción de prescripción y caducidad mientras la información permanezca clasificada."
    , funcionesAsociadas := ["prescripcionIniciaTrasDesclasificacionArt27"] }
  , { unidadId := "art-27-innum-1"
    , categoria := .regla_determinista
    , resumen := "Facultad presidencial de declarar estado de emergencia al Sistema de Seguridad Pública."
    , funcionesAsociadas := ["facultadEstadoEmergenciaSistemaArt27_1"] }
  , { unidadId := "art-27-innum-2"
    , categoria := .regla_determinista
    , resumen := "Prohibiciones taxativas durante el estado de emergencia del Sistema."
    , funcionesAsociadas := ["medidaProhibidaEnEmergenciaSistemaArt27_2"] }
  , { unidadId := "art-27-innum-3"
    , categoria := .regla_determinista
    , resumen := "Causales habilitantes para declarar estado de emergencia del Sistema."
    , funcionesAsociadas := ["causalEmergenciaSistemaValidaArt27_3"] }
  , { unidadId := "art-27-innum-4"
    , categoria := .regla_determinista
    , resumen := "Duración máxima de 90 días y hasta 2 renovaciones en estado de emergencia del Sistema."
    , funcionesAsociadas := ["emergenciaSistemaEnPlazoArt27_4"] }
  , { unidadId := "art-27-innum-5"
    , categoria := .regla_determinista
    , resumen := "Cooperación interinstitucional y comando operativo durante el estado de emergencia del Sistema."
    , funcionesAsociadas := ["comandoEmergenciaSistemaArt27_5"] }
  , { unidadId := "art-28"
    , categoria := .definicion
    , resumen := "Definición del estado de excepción como régimen de legalidad frente a amenazas graves."
    , funcionesAsociadas := ["esEstadoExcepcionLegalArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Competencia presidencial indelegable y requisitos motivados del decreto de estado de excepción."
    , funcionesAsociadas := ["decretoEstadoExcepcionValidoArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Proporcionalidad y vigencia máxima de 60 días renovable por 30 días en estado de excepción."
    , funcionesAsociadas := ["estadoExcepcionEnPlazoArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Notificación en 48 horas a Asamblea y Corte Constitucional bajo sanción de caducidad."
    , funcionesAsociadas := ["notificacionEstadoExcepcionValidaArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Causales constitucionales taxativas del estado de excepción."
    , funcionesAsociadas := ["causalEstadoExcepcionValidaArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad por abuso de poder en estado de excepción sin eximente de obediencia debida."
    , funcionesAsociadas := ["responsabilidadAbusoExcepcionArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Gestión de desastres naturales por el organismo de defensa civil en coordinación territorial."
    , funcionesAsociadas := ["gestionDesastreNaturalArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Apoyo de FFAA a la Policía Nacional en estado de excepción bajo coordinación ministerial."
    , funcionesAsociadas := ["coordinacionFuerzasExcepcionArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Movilización nacional total o parcial y desmovilización por decreto presidencial."
    , funcionesAsociadas := ["movilizacionNacionalValidaArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Requisición de bienes en estado de excepción, devolución e indemnización justa inmediata."
    , funcionesAsociadas := ["regimenRequisicionBienesArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_mixta
    , resumen := "Zonas de seguridad de frontera, centros de privación de libertad y áreas reservadas."
    , funcionesAsociadas := ["esZonaSeguridadArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Límites geográficos de zona de seguridad de frontera: 40 km terrestres y 10 millas náuticas."
    , funcionesAsociadas := ["enZonaSeguridadFronteraArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de tierras a extranjeros en zonas de seguridad con excepciones de 5 años o áreas urbanas."
    , funcionesAsociadas := ["adquisicionTierrasZonaSeguridadPermitidaArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Exigencia de informes ministeriales previos en concesiones y convenios en zonas de seguridad."
    , funcionesAsociadas := ["concesionZonaSeguridadConInformesArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Regulación de sectores estratégicos de seguridad y acatamiento obligatorio por GAD."
    , funcionesAsociadas := ["regulacionSectorEstrategicoArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Protección preventiva por FFAA de infraestructura estratégica ante inseguridad crítica."
    , funcionesAsociadas := ["proteccionMilitarInfraestructuraArt43"] }
  , { unidadId := "art-43-1"
    , categoria := .regla_determinista
    , resumen := "Cláusulas especiales de seguridad obligatorias en contratos de sectores estratégicos."
    , funcionesAsociadas := ["contratoEstrategicoConClausulasArt43_1"] }
  , { unidadId := "art-44"
    , categoria := .regla_derrotable
    , resumen := "Prohibición a miembros activos de FFAA y Policía en directorios colegiados salvo excepciones."
    , funcionesAsociadas := ["puedeIntegrarDirectorioFuerzaPublicaArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_derrotable
    , resumen := "Participación ciudadana en el Sistema excluyendo el uso legítimo de la fuerza."
    , funcionesAsociadas := ["participacionCiudadanaPermitidaArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Sanción de infracciones penales conforme a las leyes penales aplicables."
    , funcionesAsociadas := ["remisionInfraccionPenalArt46"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Sustitución legal de menciones a COSENA por Ministerio de Coordinación de Seguridad."
    , funcionesAsociadas := ["sustitucionReferenciaCOSENADG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad de carrera policial, militar y civil durante servicios en el ente rector del SNI."
    , funcionesAsociadas := ["continuidadCarreraEnSNIDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Fijación por SENRES de normas de carrera administrativa del personal del ente rector del SNI."
    , funcionesAsociadas := ["normativaCarreraSNIDG3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para que el CNJ regule el registro especial reservado de operaciones encubiertas."
    , funcionesAsociadas := ["normativaRegistroEncubiertoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Transición de servidores públicos, personal uniformado y bienes de Secretaría del COSENA."
    , funcionesAsociadas := ["transicionPersonalCOSENADT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Transferencia institucional y evaluación de personal de la DNI al ente rector del SNI."
    , funcionesAsociadas := ["transferenciaDNIAEnteRectorSNIDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Fusión por absorción de CORPECUADOR a Gestión de Riesgos en 360 días y destino de fondos."
    , funcionesAsociadas := ["fusionCorpecuadorEnPlazoDT4"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatorias expresas y entrada en vigencia desde publicación en Registro Oficial."
    , funcionesAsociadas := ["leyVigenteSeguridadPublicaDF"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_inteligencia_prohibida_por_categoria_protegida_art22 :
    ∀ (d : DatoProtegidoArt22),
      d ≠ .amenazaSeguridadIntegral →
      recoleccionDatosPermitidaArt22 d = false := by
  intro d hd
  cases d with
  | amenazaSeguridadIntegral => exact False.elim (hd rfl)
  | etnia => rfl
  | orientacionSexual => rfl
  | credoReligioso => rfl
  | posicionPolitica => rfl
  | pertenenciaOrganizacionLicita => rfl

theorem thm_secretisima_sin_reclasificar_desclasifica_a_los_15_art19 :
    ∀ (n : Nat),
      n ≥ 15 →
      infoDesclasificadaArt19 .secretisima ⟨n⟩ false = true := by
  intro n hn
  unfold infoDesclasificadaArt19 aniosDesclasificacionSecretisimaArt19
  simp [hn]

theorem thm_estado_excepcion_no_notificado_caduca_art31 :
    ∀ (h : Horas),
      notificacionEstadoExcepcionValidaArt31 h false = false := by
  intro h
  rfl

theorem thm_obediencia_debida_no_exime_abuso_art33 :
    ∀ (ob : Bool),
      responsabilidadAbusoExcepcionArt33 true ob = true := by
  intro ob
  rfl

theorem thm_participacion_ciudadana_excluye_uso_fuerza_art45 :
    participacionCiudadanaPermitidaArt45 true = false := by
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 - 10.5 fronteras: 3/4/5 meses, 89/90/91 días, 2/3/4 meses
    ambitoProteccionSeguridadArt1 true true false = true ∧
    materiaProtegidaSeguridadArt2 true false false = true ∧
    deberGarantiaEstadoArt3 true true = true ∧
    cumplePrincipiosSeguridadArt4 .prevalencia false true = false ∧
    cumplePrincipiosSeguridadArt4 .prevalencia true true = true ∧
    integraSistemaSeguridadArt5 true true = true ∧
    esMiembroPermanenteConsejoArt6 .presidencia = true ∧
    esMiembroPermanenteConsejoArt6 .invitadoPresidente = false ∧
    reunionPeriodicaConsejoEnPlazoArt6 ⟨3⟩ = true ∧
    reunionPeriodicaConsejoEnPlazoArt6 ⟨4⟩ = true ∧
    reunionPeriodicaConsejoEnPlazoArt6 ⟨5⟩ = false ∧
    funcionConsejoSeguridadArt7 true = true ∧
    puedeDivulgarActaConsejoArt8 true false = false ∧
    puedeDivulgarActaConsejoArt8 true true = true ∧
    entidadCoordinadoraValidaArt9 true true = true ∧
    presentacionPlanSeguridadEnPlazoArt10 ⟨89⟩ = true ∧
    presentacionPlanSeguridadEnPlazoArt10 ⟨90⟩ = true ∧
    presentacionPlanSeguridadEnPlazoArt10 ⟨91⟩ = false ∧
    rolConsejoPoliticaCriminalArt10_1 true = true ∧
    integracionConsejoPoliticaCriminalArt10_2 true true = true ∧
    reunionTrimestralPoliticaCriminalArt10_3 ⟨2⟩ = true ∧
    reunionTrimestralPoliticaCriminalArt10_3 ⟨3⟩ = true ∧
    reunionTrimestralPoliticaCriminalArt10_3 ⟨4⟩ = false ∧
    atribucionRectoriaPoliticaCriminalArt10_4 false = true ∧
    planPoliticaCriminalCompletoArt10_5 true true = true := by
  decide

example :
    -- Art. 11 - 23 fronteras: 4/5/6, 9/10/11, 14/15/16 años; 23/24/25 h; 2/3/4 d; 59/60/61 d; 0/1/2 ren
    organoEjecutorCompetenteArt11 .seguridadCiudadanaOrdenPublico true true = true ∧
    unidadMovilizacionValidaArt12 true = true ∧
    ministroSNIValidoArt13 true false = true ∧
    clasificaActividadInteligenciaArt14 true true = "contrainteligencia" ∧
    cumpleRequisitosSNIArt15 true false = true ∧
    remiteReglamentoSNIArt16 true = true ∧
    entregaInfoASNIProcedeArt17 true = true ∧
    regimenFondoReservadoSNIArt18 true true = true ∧
    infoDesclasificadaArt19 .publica ⟨0⟩ true = true ∧
    infoDesclasificadaArt19 .reservada ⟨4⟩ false = false ∧
    infoDesclasificadaArt19 .reservada ⟨5⟩ false = true ∧
    infoDesclasificadaArt19 .reservada ⟨6⟩ false = true ∧
    infoDesclasificadaArt19 .secreta ⟨9⟩ false = false ∧
    infoDesclasificadaArt19 .secreta ⟨10⟩ false = true ∧
    infoDesclasificadaArt19 .secreta ⟨11⟩ false = true ∧
    infoDesclasificadaArt19 .secretisima ⟨14⟩ false = false ∧
    infoDesclasificadaArt19 .secretisima ⟨15⟩ false = true ∧
    infoDesclasificadaArt19 .secretisima ⟨16⟩ false = true ∧
    infoDesclasificadaArt19 .secretisima ⟨15⟩ true = false ∧
    resolucionJudicialEncubiertaEnPlazoArt20 ⟨23⟩ = true ∧
    resolucionJudicialEncubiertaEnPlazoArt20 ⟨24⟩ = true ∧
    resolucionJudicialEncubiertaEnPlazoArt20 ⟨25⟩ = false ∧
    apelacionEncubiertaEnPlazoArt20 ⟨2⟩ = true ∧
    apelacionEncubiertaEnPlazoArt20 ⟨3⟩ = true ∧
    apelacionEncubiertaEnPlazoArt20 ⟨4⟩ = false := by
  decide

example :
    -- Art. 20 (autorización/renovación/registro) - 37 fronteras: 59/60/61, 0/1/2, 14/15/16, 89/90/91, 1/2/3, 29/30/31, 47/48/49
    autorizacionEncubiertaVigenteArt20 ⟨59⟩ 0 ⟨14⟩ = (true, false) ∧
    autorizacionEncubiertaVigenteArt20 ⟨60⟩ 1 ⟨15⟩ = (true, true) ∧
    autorizacionEncubiertaVigenteArt20 ⟨61⟩ 1 ⟨15⟩ = (false, true) ∧
    autorizacionEncubiertaVigenteArt20 ⟨60⟩ 2 ⟨16⟩ = (false, true) ∧
    destruccionSoportesValidaArt21 true true true = true ∧
    recoleccionDatosPermitidaArt22 .amenazaSeguridadIntegral = true ∧
    politicaSeguridadCiudadanaArt23 true = true ∧
    controlInternoSNIArt25 true true = true ∧
    rendicionGastosReservadosArt26 true true = true ∧
    prescripcionIniciaTrasDesclasificacionArt27 true = true ∧
    facultadEstadoEmergenciaSistemaArt27_1 true true = true ∧
    medidaProhibidaEnEmergenciaSistemaArt27_2 .limitarDerechosConstitucionales = true ∧
    medidaProhibidaEnEmergenciaSistemaArt27_2 .planOperativoConjunto = false ∧
    causalEmergenciaSistemaValidaArt27_3 .sugerenciaFundadaSNI = true ∧
    emergenciaSistemaEnPlazoArt27_4 ⟨89⟩ 1 = true ∧
    emergenciaSistemaEnPlazoArt27_4 ⟨90⟩ 2 = true ∧
    emergenciaSistemaEnPlazoArt27_4 ⟨91⟩ 2 = false ∧
    emergenciaSistemaEnPlazoArt27_4 ⟨90⟩ 3 = false ∧
    comandoEmergenciaSistemaArt27_5 true true = true ∧
    esEstadoExcepcionLegalArt28 true true = true ∧
    decretoEstadoExcepcionValidoArt29 true true true = true ∧
    estadoExcepcionEnPlazoArt30 ⟨59⟩ ⟨29⟩ = true ∧
    estadoExcepcionEnPlazoArt30 ⟨60⟩ ⟨30⟩ = true ∧
    estadoExcepcionEnPlazoArt30 ⟨61⟩ ⟨30⟩ = false ∧
    estadoExcepcionEnPlazoArt30 ⟨60⟩ ⟨31⟩ = false ∧
    notificacionEstadoExcepcionValidaArt31 ⟨47⟩ true = true ∧
    notificacionEstadoExcepcionValidaArt31 ⟨48⟩ true = true ∧
    notificacionEstadoExcepcionValidaArt31 ⟨49⟩ true = false ∧
    causalEstadoExcepcionValidaArt32 .graveConmocionInterna = true ∧
    gestionDesastreNaturalArt34 true true = true ∧
    coordinacionFuerzasExcepcionArt35 true true = true ∧
    movilizacionNacionalValidaArt36 true true = true ∧
    regimenRequisicionBienesArt37 false true true = true := by
  decide

example :
    -- Art. 38 - 46 y Disposiciones fronteras: 39/40/41 km, 9/10/11 millas, 4/5/6 años, 29/30/31 d, 359/360/361 d
    esZonaSeguridadArt38 true false false = true ∧
    enZonaSeguridadFronteraArt39 ⟨39⟩ ⟨11⟩ = true ∧
    enZonaSeguridadFronteraArt39 ⟨40⟩ ⟨11⟩ = true ∧
    enZonaSeguridadFronteraArt39 ⟨41⟩ ⟨11⟩ = false ∧
    enZonaSeguridadFronteraArt39 ⟨41⟩ ⟨9⟩ = true ∧
    enZonaSeguridadFronteraArt39 ⟨41⟩ ⟨10⟩ = true ∧
    adquisicionTierrasZonaSeguridadPermitidaArt40 true false ⟨4⟩ ⟨4⟩ = false ∧
    adquisicionTierrasZonaSeguridadPermitidaArt40 true false ⟨5⟩ ⟨0⟩ = true ∧
    adquisicionTierrasZonaSeguridadPermitidaArt40 true false ⟨6⟩ ⟨0⟩ = true ∧
    adquisicionTierrasZonaSeguridadPermitidaArt40 true false ⟨0⟩ ⟨5⟩ = true ∧
    adquisicionTierrasZonaSeguridadPermitidaArt40 true false ⟨0⟩ ⟨6⟩ = true ∧
    concesionZonaSeguridadConInformesArt41 true true = true ∧
    regulacionSectorEstrategicoArt42 true true = true ∧
    proteccionMilitarInfraestructuraArt43 true true = true ∧
    contratoEstrategicoConClausulasArt43_1 true true = true ∧
    puedeIntegrarDirectorioFuerzaPublicaArt44 true true false = true ∧
    puedeIntegrarDirectorioFuerzaPublicaArt44 true false false = false ∧
    participacionCiudadanaPermitidaArt45 false = true ∧
    remisionInfraccionPenalArt46 true = true ∧
    sustitucionReferenciaCOSENADG1 true = "Ministerio de Coordinacion de Seguridad" ∧
    continuidadCarreraEnSNIDG2 true true = true ∧
    normativaCarreraSNIDG3 true = true ∧
    normativaRegistroEncubiertoEnPlazoDT1 ⟨29⟩ = true ∧
    normativaRegistroEncubiertoEnPlazoDT1 ⟨30⟩ = true ∧
    normativaRegistroEncubiertoEnPlazoDT1 ⟨31⟩ = false ∧
    transicionPersonalCOSENADT2 true = true ∧
    transferenciaDNIAEnteRectorSNIDT3 true true = true ∧
    fusionCorpecuadorEnPlazoDT4 ⟨359⟩ true = true ∧
    fusionCorpecuadorEnPlazoDT4 ⟨360⟩ true = true ∧
    fusionCorpecuadorEnPlazoDT4 ⟨361⟩ true = false ∧
    leyVigenteSeguridadPublicaDF 20090927 = false ∧
    leyVigenteSeguridadPublicaDF 20090928 = true ∧
    leyVigenteSeguridadPublicaDF 20090929 = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_SeguridadPublicaYDelEstado
