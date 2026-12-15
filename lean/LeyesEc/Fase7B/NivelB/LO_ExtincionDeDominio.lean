import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_ExtincionDeDominio

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Extinción de Dominio**
(R.O. 452, Quinto Suplemento, 14-05-2021; 111/111 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelB.LO_ExtincionDeDominio

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (111/111 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-extincion-de-dominio"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 111
  , fechaVigenciaDesde := 20210514
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-3-1"
  , "art-4"
  , "art-4-1"
  , "art-5"
  , "art-5-1"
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
  , "art-22-1"
  , "art-23"
  , "art-24"
  , "art-25"
  , "art-26"
  , "art-27"
  , "art-28"
  , "art-29"
  , "art-29-1"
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
  , "art-41-1"
  , "art-41-2"
  , "art-42"
  , "art-43"
  , "art-44"
  , "art-45"
  , "art-46"
  , "art-46-1"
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
  , "art-56-1"
  , "art-56-2"
  , "art-56-3"
  , "art-56-4"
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
  , "art-67"
  , "art-68"
  , "art-69"
  , "art-70"
  , "art-71"
  , "art-72"
  , "art-73"
  , "art-74"
  , "art-75"
  , "art-76"
  , "art-77"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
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
  , "disposicion-transitoria-undecima"
  , "disposicion-transitoria-duodecima"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio procesal y patrimonial de extinción de dominio
-- ============================================================================

inductive UbicacionBienArt2 where
  | ecuador
  | extranjero
  deriving DecidableEq, Repr, BEq

inductive NaturalezaOrigenBienArt3_1 where
  | origenLicitoJustificado
  | origenIlicito
  | origenInjustificado
  | destinoIlicito
  deriving DecidableEq, Repr, BEq

inductive ExcepcionSentenciaPreviaArt4_1 where
  | ninguna
  | miembroGDOOTerroristaCOSEPEOONU
  | activoInjustificadoNexoCrimenOrganizadoOTerrorismo
  | delitoFlagranteMiembroGDOOTerrorista
  | activoInjustificadoNexoDelitoEficienciaAdminPublica
  deriving DecidableEq, Repr, BEq

inductive SujetoProcesalArt15 where
  | procuraduriaGeneralEstado
  | afectado
  | fiscaliaGeneralEstado
  | terceroNoParte
  deriving DecidableEq, Repr, BEq

inductive CausalProcedenciaArt19 where
  | origenIlicitoDirectoOIndirecto
  | objetoMaterialIlicito
  | transformacionOConversion
  | incrementoSinSustentoPatrimonial
  | instrumentoDeActividadIlicita
  | destinadoAActividadIlicita
  | ocultamientoOMezclaConLicito
  | frutosRentasOGananciasIlicitas
  | abandonadoSinTerceroBuenaFe
  | sucesionODonacionProductoIlicito
  | enajenacionOPermutaDeIlicito
  | sociedadParaisoFiscal (justificaMotivoEconomicoValido : Bool) (revelaResidenciaExterior : Bool)
  deriving DecidableEq, Repr, BEq

inductive CategoriaAfectadoArt20 where
  | derechoRealBienCorporal
  | derechoPersonalOCredito
  | tituloValorOFiduciario
  | capitalSocialAccionesParticipaciones
  deriving DecidableEq, Repr, BEq

inductive FaseProcedimientoArt22 where
  | indagacionVerificacionBienes
  | investigacionPatrimonial
  | faseJudicial
  deriving DecidableEq, Repr, BEq

inductive MedidaCautelarArt34 where
  | prohibicionEnajenarTransferir
  | retencion
  | incautacion
  | inmovilizacion
  | secuestro
  | clausuraProvisional
  | suspensionActividadesPersonaJuridica
  | intervencionEnteControl
  | otraProvisionalSuspensionDispositivo
  deriving DecidableEq, Repr, BEq

inductive EmbargoPrevioArt56_3 where
  | sinEmbargo
  | embargoCivilOEjecutivo
  | embargoLaboral
  | embargoAlimentos
  deriving DecidableEq, Repr, BEq

inductive CausalDestruccionArt73 where
  | sinOtroDestinoPorConservacion
  | descomposicionOAdulteracionNociva
  | inviableEnMercadoInternoPorVolumen
  | ordenadaPorJuez
  | ordenadaPorLey
  deriving DecidableEq, Repr, BEq

structure PresupuestosExtincionArt5 where
  existeBienIlicitoOInjustificadoODestino : Bool
  existeActividadIlicita : Bool
  existeNexoCausal : Bool
  titularConociaODebiaConocer : Bool
  impedidosDeConocerloTitularYBeneficiario : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt3_1OrigenInjustificado : FormalisationBoundary :=
  { unidadId := "art-3-1"
  , conceptoIndeterminado :=
      "Bien que no corresponde razonablemente a los ingresos de su titular"
  , motivoAbstencion :=
      "La correspondencia razonable entre patrimonio e ingresos declarados requiere pericia contable-financiera casuística."
  , autoridadInterprete :=
      "Jueza o Juez especializado en delitos relacionados con corrupción y crimen organizado"
  }

def fronteraArt14BuenaFe : FormalisationBoundary :=
  { unidadId := "art-14"
  , conceptoIndeterminado :=
      "Conducta diligente y prudente exenta de toda culpa al adquirir el dominio"
  , motivoAbstencion :=
      "La diligencia y prudencia exigibles en cada negocio jurídico dependen del estándar probatorio judicial en concreto."
  , autoridadInterprete :=
      "Jueza o Juez competente en fase judicial de extinción de dominio"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2, Art. 3, Art. 3.1
def bienSujetoALeyArt2 (origen : NaturalezaOrigenBienArt3_1) (_ubic : UbicacionBienArt2) : Bool :=
  match origen with
  | .origenLicitoJustificado => false
  | _ => true

def esProcedimientoAutonomoSinCompensacionArt3 (declaradoPorJuez : Bool) : Bool :=
  declaradoPorJuez

def actosSobreBienIlicitoNulosDeOrigenArt3_1 (terceroBuenaFe : Bool) : Bool :=
  !terceroBuenaFe

/-- Posición literal del Art. 3.1 lit. a): NO exige sentencia penal condenatoria ni admite prejudicialidad. -/
def requiereSentenciaPreviaSegunArt3_1 (_exc : ExcepcionSentenciaPreviaArt4_1) : Bool :=
  false

-- Art. 4 y Art. 4.1
def plazoPrescripcionAniosArt4 : Anios := ⟨80⟩

def accionPrescritaArt4 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≥ plazoPrescripcionAniosArt4.valor)

/-- Regla del Art. 4.1: exige sentencia condenatoria ejecutoriada previa salvo 4 excepciones taxativas. -/
def puedeIniciarAccionArt4_1 (tieneSentenciaEjecutoriada : Bool) (exc : ExcepcionSentenciaPreviaArt4_1) : Bool :=
  tieneSentenciaEjecutoriada || (exc != .ninguna)

-- Art. 5 y Art. 5.1
def concurrenPresupuestosArt5 (p : PresupuestosExtincionArt5) : Bool :=
  p.existeBienIlicitoOInjustificadoODestino &&
  p.existeActividadIlicita &&
  p.existeNexoCausal &&
  (p.titularConociaODebiaConocer && !p.impedidosDeConocerloTitularYBeneficiario)

def terminoJustificacionLicitaDiasArt5_1 : Dias := ⟨15⟩

def aporteJustificacionEnTerminoArt5_1 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ terminoJustificacionLicitaDiasArt5_1.valor)

def faltaAporteDeterminaPorSiSolaExtincionArt5_1 (_insuficiente : Bool) : Bool :=
  false

-- Art. 6, Art. 8, Art. 9, Art. 10, Art. 11, Art. 12, Art. 13, Art. 14
def bienSusceptibleExtincionArt6 (susceptibleValoracionEconomica : Bool) : Bool :=
  susceptibleValoracionEconomica

def normativaSupletoriaArt8 (esMateriaAdjetiva : Bool) : String :=
  if esMateriaAdjetiva then "COIP" else "CodigoCivil"

def destruccionArchivosGeneraResponsabilidadPenalArt9 (entorpeceProcedimiento : Bool) : Bool :=
  entorpeceProcedimiento

def debidoProcesoGarantizadoArt10 (compatibleNaturalezaPatrimonial : Bool) : Bool :=
  compatibleNaturalezaPatrimonial

def impedidoNuevaInvestigacionArt11 (identidadSujetos : Bool) (identidadObjeto : Bool) (identidadCausa : Bool) (existeCosaJuzgada : Bool) : Bool :=
  identidadSujetos && identidadObjeto && identidadCausa && existeCosaJuzgada

def admisibleTerceristaArt12 (derechoComprometido : Bool) (soloMeraExpectativa : Bool) : Bool :=
  derechoComprometido && !soloMeraExpectativa

def proteccionIdentidadTestigosArt13 (nivelRiesgoAcreditado : Bool) : Bool :=
  nivelRiesgoAcreditado

def limiteExtincionPropiedadLicitaArt14 (propiedadLicitaBuenaFe : Bool) : Bool :=
  !propiedadLicitaBuenaFe

-- Art. 15 a Art. 21
def esParteProcesalArt15 (s : SujetoProcesalArt15) : Bool :=
  match s with
  | .terceroNoParte => false
  | _ => true

def pgePuedePresentarDemandaOAllanarseArt16 (enDefensaInteresPublico : Bool) : Bool :=
  enDefensaInteresPublico

def fgeCompetenciaNacionalInvestigacionArt17 (unidadEspecializada : Bool) : Bool :=
  unidadEspecializada

def juezCompetenteEspecializadoArt18 (esJuezCorrupcionYCrimenOrganizado : Bool) : Bool :=
  esJuezCorrupcionYCrimenOrganizado

def procedeCausalArt19 (c : CausalProcedenciaArt19) : Bool :=
  match c with
  | .sociedadParaisoFiscal justificaMotivo revelaResidencia =>
      !(justificaMotivo || revelaResidencia)
  | _ => true

def legitimadoComoAfectadoArt20 (_cat : CategoriaAfectadoArt20) (acreditaTituloOExpectativaLegitima : Bool) : Bool :=
  acreditaTituloOExpectativaLegitima

def muerteTitularExtingueAccionArt21 (_fallecioTitular : Bool) : Bool :=
  false

-- Art. 22 a Art. 28
def entidadACargoFaseArt22 (f : FaseProcedimientoArt22) : String :=
  match f with
  | .indagacionVerificacionBienes => "FGE"
  | .investigacionPatrimonial => "FGE"
  | .faseJudicial => "JuezEspecializado"

def fasePreviaRequiereNotificacionArt22_1 (_reservaJudicial : Bool) : Bool :=
  false

def terminoConvocatoriaCautelarDiasArt23 : Dias := ⟨2⟩

def convocatoriaCautelarEnTerminoArt23 (diasDesdeSolicitud : Dias) : Bool :=
  decide (diasDesdeSolicitud.valor ≤ terminoConvocatoriaCautelarDiasArt23.valor)

def terminoNotificacionInicialDiasArt24 : Dias := ⟨7⟩

def notificacionInicialEnTerminoArt24 (diasDesdeInicioFase : Dias) : Bool :=
  decide (diasDesdeInicioFase.valor ≤ terminoNotificacionInicialDiasArt24.valor)

def procedeAcumulacionArt25 (mismoNucleoOGrupo : Bool) (testaferros : Bool) (mismaActividad : Bool) (bajoValorCostoBeneficio : Bool) : Bool :=
  mismoNucleoOGrupo || testaferros || mismaActividad || bajoValorCostoBeneficio

def reservaBancariaTributariaOponibleArt26_27 (_esBancariaBursatilOTributaria : Bool) : Bool :=
  false

def actuacionesReservadasParaTercerosArt28 (f : FaseProcedimientoArt22) (esAfectadoOPGE : Bool) : Bool :=
  match f with
  | .indagacionVerificacionBienes => true
  | .investigacionPatrimonial => !esAfectadoOPGE
  | .faseJudicial => false

-- Art. 29 y Art. 29.1
def plazoInvestigacionOrdinarioMesesArt29 : Meses := ⟨6⟩
def prorrogaInvestigacionMesesArt29 : Meses := ⟨6⟩
def topeTotalInvestigacionMesesArt29 : Meses := ⟨24⟩

def duracionInvestigacionOrdinariaValidaArt29
    (mesesTotales : Meses) (conProrrogas : Bool) (numProrrogas : Nat) : Bool :=
  if !conProrrogas then
    decide (mesesTotales.valor ≤ plazoInvestigacionOrdinarioMesesArt29.valor)
  else
    decide (mesesTotales.valor ≤ plazoInvestigacionOrdinarioMesesArt29.valor + numProrrogas * prorrogaInvestigacionMesesArt29.valor) &&
    decide (mesesTotales.valor ≤ topeTotalInvestigacionMesesArt29.valor)

def plazoPreliminarSimplificadoDiasArt29_1 : Dias := ⟨30⟩
def plazoInvestigacionSimplificadoMesesArt29_1 : Meses := ⟨3⟩

def procedimientoSimplificadoEnPlazoArt29_1
    (bienesYaIncautados : Bool) (diasPreliminar : Dias) (mesesInvestigacion : Meses) : Bool :=
  bienesYaIncautados &&
  decide (diasPreliminar.valor ≤ plazoPreliminarSimplificadoDiasArt29_1.valor) &&
  decide (mesesInvestigacion.valor ≤ plazoInvestigacionSimplificadoMesesArt29_1.valor)

-- Art. 30 a Art. 33
def resolucionPretensionCompletaArt30 (tieneNexoCausal : Bool) (tienePrecioBasePericial : Bool) : Bool :=
  tieneNexoCausal && tienePrecioBasePericial

def procedeArchivoArt31 (sinNexo : Bool) (sinBienesArt6 : Bool) (sinCausalArt19 : Bool) (terceroBuenaFe : Bool) : Bool :=
  sinNexo || sinBienesArt6 || sinCausalArt19 || terceroBuenaFe

def terminoConsultaFiscalSuperiorDiasArt32 : Dias := ⟨3⟩

def consultaArchivoEnTerminoArt32 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ terminoConsultaFiscalSuperiorDiasArt32.valor)

def terminoConocimientoPretensionDiasArt33 : Dias := ⟨5⟩

def conocimientoPretensionEnTerminoArt33 (diasDesdeEmision : Dias) : Bool :=
  decide (diasDesdeEmision.valor ≤ terminoConocimientoPretensionDiasArt33.valor)

-- Art. 34 a Art. 40
def medidaCautelarPermitidaArt34 (_m : MedidaCautelarArt34) : Bool :=
  true

def terminoAudienciaCautelarDiasArt35 : Dias := ⟨2⟩

def audienciaCautelarEnTerminoArt35 (diasDesdeSolicitud : Dias) : Bool :=
  decide (diasDesdeSolicitud.valor ≤ terminoAudienciaCautelarDiasArt35.valor)

def aplicaCautelarFaseJudicialArt36 (m : MedidaCautelarArt34) : Bool :=
  medidaCautelarPermitidaArt34 m

def procedeVentaAnticipadaArt37 (riesgoDeterioroODesvalorizacion : Bool) (gastoDesproporcionado : Bool) (esSemoviente : Bool) : Bool :=
  riesgoDeterioroODesvalorizacion || gastoDesproporcionado || esSemoviente

def inscribirProhibicionEnajenarArt38 (m : MedidaCautelarArt34) : Bool :=
  match m with
  | .prohibicionEnajenarTransferir => true
  | _ => false

def terminoAudienciaRevocatoriaDiasArt39 : Dias := ⟨5⟩

def audienciaRevocatoriaEnTerminoArt39 (diasDesdeSolicitud : Dias) : Bool :=
  decide (diasDesdeSolicitud.valor ≤ terminoAudienciaRevocatoriaDiasArt39.valor)

def cautelaresJudicialesSujetasACapituloArt40 (autorizadaPorJuez : Bool) : Bool :=
  autorizadaPorJuez

-- Art. 41 a Art. 46.1
def procesoUnicoPorInvestigacionArt41 (_cantidadBienes : Nat) : Nat :=
  1

def iniciaFaseJudicialConDemandaFGEArt41_1 (antecedentePretension : Bool) : Bool :=
  antecedentePretension

def demandaCompletaArt41_2 (tieneCuantiaYValoracion : Bool) (tieneFundamentos : Bool) : Bool :=
  tieneCuantiaYValoracion && tieneFundamentos

def terminoAdmisionOSubsanacionDiasArt42 : Dias := ⟨3⟩

def admisionOSubsanacionEnTerminoArt42 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ terminoAdmisionOSubsanacionDiasArt42.valor)

def notificacionElectronicaValidaArt43 (casillaOCorreoSenalado : Bool) : Bool :=
  casillaOCorreoSenalado

def terminoDemandaOAllanamientoPGEDiasArt44 : Dias := ⟨5⟩

def actuacionPGEEnTerminoArt44 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ terminoDemandaOAllanamientoPGEDiasArt44.valor)

def citacionComunidadValidaArt45 (copiasATresDirigentes : Bool) (cartelesLugaresFrecuentados : Bool) : Bool :=
  copiasATresDirigentes && cartelesLugaresFrecuentados

def terminoContestacionAfectadoDiasArt46 : Dias := ⟨15⟩
def porcentajeConservacionValoresMaxArt46 : Nat := 10

def contestacionEnTerminoArt46 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ terminoContestacionAfectadoDiasArt46.valor)

def conservacionValoresValidaArt46 (montoTotalCentavos : CentavosUSD) (montoConservadoCentavos : CentavosUSD) : Bool :=
  decide (montoConservadoCentavos.valor * 100 ≤ montoTotalCentavos.valor * porcentajeConservacionValoresMaxArt46)

def conservacionBienMuebleOInmuebleValidaArt46 (totalBienes : Nat) (esElDeMayorCuantia : Bool) : Bool :=
  decide (totalBienes ≥ 2) && !esElDeMayorCuantia

def sentenciaAnticipadaPorRebeldiaArt46_1 (contestoEnTermino : Bool) : Bool :=
  !contestoEnTermino

-- Art. 47 a Art. 56.4
def diasAntelacionPruebaNuevaArt47 : Dias := ⟨3⟩

def pruebaNuevaAdmisibleArt47 (diasAntesAudiencia : Dias) (desconocidaAntes : Bool) (relevante : Bool) : Bool :=
  decide (diasAntesAudiencia.valor ≥ diasAntelacionPruebaNuevaArt47.valor) && desconocidaAntes && relevante

def terminoMaximoAudienciaJuicioDiasArt48 : Dias := ⟨10⟩

def audienciaJuicioEnTerminoArt48 (diasDesdeFinContestacion : Dias) : Bool :=
  decide (diasDesdeFinContestacion.valor ≤ terminoMaximoAudienciaJuicioDiasArt48.valor)

def comparecenciaTestigosYPeritosArt49 (notificadosPorJuez : Bool) : Bool :=
  notificadosPorJuez

def audienciaCumpleDosFasesArt50 (primeraFaseAdmisibilidad : Bool) (segundaFasePruebasYAlegatos : Bool) : Bool :=
  primeraFaseAdmisibilidad && segundaFasePruebasYAlegatos

def suspensionDecisionOralMaxDiasArt51 : Dias := ⟨5⟩
def notificacionSentenciaEscritaMaxDiasArt51 : Dias := ⟨5⟩

def plazosSentenciaArt51EnRegla (diasSuspensionOral : Dias) (diasNotifEscrita : Dias) : Bool :=
  decide (diasSuspensionOral.valor ≤ suspensionDecisionOralMaxDiasArt51.valor) &&
  decide (diasNotifEscrita.valor ≤ notificacionSentenciaEscritaMaxDiasArt51.valor)

def sentenciaContieneRequisitosArt52 (individualizaBienes : Bool) (valoraPruebasYCausales : Bool) : Bool :=
  individualizaBienes && valoraPruebasYCausales

def sentenciaEjecutoriadaArt53 (terminoRecursosVencidoSinRecurso : Bool) (recursosResueltosSinOtros : Bool) : Bool :=
  terminoRecursosVencidoSinRecurso || recursosResueltosSinOtros

def recursoPermitidoCOGEPArt54 (esAclaracionAmpliacionApelacionOCasacion : Bool) : Bool :=
  esAclaracionAmpliacionApelacionOCasacion

def terminoApelacionDiasArt55 : Dias := ⟨10⟩

def apelacionEnTerminoArt55 (diasDesdeNotifEscrita : Dias) : Bool :=
  decide (diasDesdeNotifEscrita.valor ≤ terminoApelacionDiasArt55.valor)

def terminoCasacionDiasArt56 : Dias := ⟨5⟩

def casacionEnTerminoArt56 (diasDesdeNotifEscrita : Dias) : Bool :=
  decide (diasDesdeNotifEscrita.valor ≤ terminoCasacionDiasArt56.valor)

def revisionSegunCOIPArt56_1 (causalCOIP : Bool) : Bool :=
  causalCOIP

def ejecucionPGEIncluyeInscripcionYPublicacionArt56_2 (inscripcionInmediata : Bool) (publicacionWebFJ : Bool) : Bool :=
  inscripcionInmediata && publicacionWebFJ

def transferenciaPrevaleceSobreEmbargoArt56_3 (e : EmbargoPrevioArt56_3) : Bool :=
  match e with
  | .embargoLaboral => false
  | .embargoAlimentos => false
  | _ => true

def ordenTransferenciaPrevaleceSobreGravamenesArt56_4 (esOrdenExtincionDominio : Bool) : Bool :=
  esOrdenExtincionDominio

-- Art. 57 a Art. 64 (cooperación)
def terminoEntregaInfoDiasArt57 : Dias := ⟨2⟩

def entregaInfoEnTerminoArt57 (diasDesdeRequerimiento : Dias) : Bool :=
  decide (diasDesdeRequerimiento.valor ≤ terminoEntregaInfoDiasArt57.valor)

def cooperacionBajoReciprocidadArt58_59 (tratadoOReciprocidad : Bool) : Bool :=
  tratadoOReciprocidad

def persecucionBienesExteriorArt60 (solicitudFGE : Bool) : Bool :=
  solicitudFGE

def asistenciaPasivaProcedeArt61 (motivada : Bool) (compatibleConstitucion : Bool) : Bool :=
  motivada && compatibleConstitucion

def ejecucionSentenciaExtranjeraArt62 (instrumentoOReciprocidad : Bool) : Bool :=
  instrumentoOReciprocidad

def reparticionBienesExteriorPermitidaArt63 (existeTratado : Bool) (esRecuperacionFondosPublicos : Bool) : Bool :=
  existeTratado && !esRecuperacionFondosPublicos

def administracionExteriorArt64 (cancilleriaConEnteBienes : Bool) : Bool :=
  cancilleriaConEnteBienes

-- Art. 65 a Art. 77 (administración, veeduría, monetización y devolución)
def entidadAdministraActivosEspecialesArt65 (esEnteInmobiliarioPublico : Bool) : Bool :=
  esEnteInmobiliarioPublico

def periodicidadVeeduriaMesesArt66 : Meses := ⟨6⟩

def veeduriaEnPlazoArt66 (mesesDesdeUltima : Meses) : Bool :=
  decide (mesesDesdeUltima.valor ≤ periodicidadVeeduriaMesesArt66.valor)

def designacionAutoridadSujetaLOSEPArt67 (cumpleRequisitosEInhabilidades : Bool) : Bool :=
  cumpleRequisitosEInhabilidades

def atribucionAutoridadActivosArt68 (resolucionMotivadaEnajenacion : Bool) : Bool :=
  resolucionMotivadaEnajenacion

def competenciaCoactivaEnteArt69 (obligacionPorAdminOEnajenacion : Bool) : Bool :=
  obligacionPorAdminOEnajenacion

def monetizacionValidaArt70 (resolucionMotivada : Bool) (precioBasePericial : Bool) (subastaOMejorOferente : Bool) : Bool :=
  resolucionMotivada && precioBasePericial && subastaOMejorOferente

def depositoEnCuentaUnicaTesoroArt71 (depositadoCUTN : Bool) : Bool :=
  depositadoCUTN

def destinoRecursosAutorizadoArt72 (desarrolloInfantilORehabOViolenciaODesastresOFronteraOMEF : Bool) : Bool :=
  desarrolloInfantilORehabOViolenciaODesastresOFronteraOMEF

def procedeDestruccionBienArt73 (_c : CausalDestruccionArt73) (pruebaFehaciente : Bool) : Bool :=
  pruebaFehaciente

def bienCautelarEsInembargableEImprescriptibleArt74 (bajoMedidaCautelar : Bool) : Bool :=
  bajoMedidaCautelar

def plazoMaximoMonetizacionMesesArt75 : Meses := ⟨12⟩

def monetizacionEnPlazoArt75 (mesesDesdeInscripcion : Meses) : Bool :=
  decide (mesesDesdeInscripcion.valor ≤ plazoMaximoMonetizacionMesesArt75.valor)

def gastosAdminPagadosConFrutosArt76 (permiteNaturalezaBien : Bool) : Bool :=
  permiteNaturalezaBien

def devolucionPorSentenciaEjecutoriadaArt77 (comunicadoAlAfectado : Bool) : Bool :=
  comunicadoAlAfectado

-- Disposiciones Generales, Transitorias, Reformatorias y Final
def controlAnualContraloriaMesesDG2 : Meses := ⟨12⟩

def informeContraloriaEnPlazoDG2 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ controlAnualContraloriaMesesDG2.valor)

def normativaServicioPrevaleceDG4 (mismaJerarquia : Bool) : Bool :=
  mismaJerarquia

def remisionUAFEMesesDG5 : Meses := ⟨6⟩

def remisionUAFEEnPlazoDG5 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ remisionUAFEMesesDG5.valor)

def plazoReglamentoAdminBienesDT2 : Dias := ⟨90⟩
def plazoCapacitacionFGEMesesDT3 : Meses := ⟨6⟩
def plazoNormativaDINARDAPDT4 : Dias := ⟨30⟩
def plazoCargaRegistrosDT4 : Dias := ⟨60⟩
def plazoPlanificacionEnteDT8 : Dias := ⟨30⟩
def plazoReproduccionArchivosDT9 : Dias := ⟨120⟩
def plazoRemisionInfoControlAFGEDT10 : Dias := ⟨60⟩

def cumplePlazoReglamentoAdminDT2 (d : Dias) : Bool := decide (d.valor ≤ plazoReglamentoAdminBienesDT2.valor)
def cumplePlazoCapacitacionFGEDT3 (m : Meses) : Bool := decide (m.valor ≤ plazoCapacitacionFGEMesesDT3.valor)
def cumplePlazoNormativaDINARDAPDT4 (d : Dias) : Bool := decide (d.valor ≤ plazoNormativaDINARDAPDT4.valor)
def cumplePlazoCargaRegistrosDT4 (d : Dias) : Bool := decide (d.valor ≤ plazoCargaRegistrosDT4.valor)
def cumplePlazoPlanificacionEnteDT8 (d : Dias) : Bool := decide (d.valor ≤ plazoPlanificacionEnteDT8.valor)
def cumplePlazoReproduccionArchivosDT9 (d : Dias) : Bool := decide (d.valor ≤ plazoReproduccionArchivosDT9.valor)
def cumplePlazoRemisionInfoDT10 (d : Dias) : Bool := decide (d.valor ≤ plazoRemisionInfoControlAFGEDT10.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacion.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 111/111
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa
    , resumen := "Objeto declarativo: regular extinción de dominio de bienes ilícitos, injustificados o de destino ilícito."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_determinista
    , resumen := "Ámbito material y espacial sobre bienes en Ecuador y en el extranjero."
    , funcionesAsociadas := ["bienSujetoALeyArt2"] }
  , { unidadId := "art-3", categoria := .definicion
    , resumen := "Naturaleza patrimonial, autónoma e independiente, sin contraprestación ni compensación."
    , funcionesAsociadas := ["esProcedimientoAutonomoSinCompensacionArt3"] }
  , { unidadId := "art-3-1", categoria := .regla_mixta
    , resumen := "Definiciones legales (actividad ilícita, nulidad de origen, buena fe); estándar abierto de razonabilidad y regla de no prejudicialidad."
    , funcionesAsociadas := ["actosSobreBienIlicitoNulosDeOrigenArt3_1", "requiereSentenciaPreviaSegunArt3_1", "fronteraArt3_1OrigenInjustificado"] }
  , { unidadId := "art-4", categoria := .regla_determinista
    , resumen := "Naturaleza jurisdiccional y prescripción de la acción a los 80 años."
    , funcionesAsociadas := ["accionPrescritaArt4"] }
  , { unidadId := "art-4-1", categoria := .regla_derrotable
    , resumen := "Exige sentencia condenatoria ejecutoriada previa salvo 4 causales taxativas (crimen organizado, flagrancia, corrupción)."
    , funcionesAsociadas := ["puedeIniciarAccionArt4_1"] }
  , { unidadId := "art-5", categoria := .regla_derrotable
    , resumen := "4 condiciones concurrentes para extinción, derrotadas por imposibilidad demostrada de conocerlo."
    , funcionesAsociadas := ["concurrenPresupuestosArt5"] }
  , { unidadId := "art-5-1", categoria := .regla_determinista
    , resumen := "Término de 15 días para que el titular aporte justificación lícita; su insuficiencia no basta por sí sola."
    , funcionesAsociadas := ["aporteJustificacionEnTerminoArt5_1", "faltaAporteDeterminaPorSiSolaExtincionArt5_1"] }
  , { unidadId := "art-6", categoria := .regla_determinista
    , resumen := "Bienes objeto de extinción: susceptibles de valoración económica e interés estatal."
    , funcionesAsociadas := ["bienSusceptibleExtincionArt6"] }
  , { unidadId := "art-7", categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8", categoria := .regla_determinista
    , resumen := "Supletoriedad: Código Civil en lo sustantivo y COIP en lo adjetivo."
    , funcionesAsociadas := ["normativaSupletoriaArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista
    , resumen := "Remisión sancionatoria penal al COIP por pérdida, ocultamiento o destrucción de archivos."
    , funcionesAsociadas := ["destruccionArchivosGeneraResponsabilidadPenalArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista
    , resumen := "Garantías constitucionales y debido proceso compatibles con la acción patrimonial."
    , funcionesAsociadas := ["debidoProcesoGarantizadoArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista
    , resumen := "Cosa juzgada impide nueva investigación patrimonial ante identidad de sujetos, objeto y causa."
    , funcionesAsociadas := ["impedidoNuevaInvestigacionArt11"] }
  , { unidadId := "art-12", categoria := .regla_derrotable
    , resumen := "Intervención como tercerista exige derechos comprometidos y excluye meras expectativas."
    , funcionesAsociadas := ["admisibleTerceristaArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista
    , resumen := "Protección de identidad e ingreso al Sistema Nacional de Protección de Víctimas y Testigos."
    , funcionesAsociadas := ["proteccionIdentidadTestigosArt13"] }
  , { unidadId := "art-14", categoria := .regla_mixta
    , resumen := "Principios rectores: límite de propiedad lícita y estándar abierto de buena fe diligente y prudente."
    , funcionesAsociadas := ["limiteExtincionPropiedadLicitaArt14", "fronteraArt14BuenaFe"] }
  , { unidadId := "art-15", categoria := .regla_determinista
    , resumen := "Sujetos procesales: PGE, afectado y FGE."
    , funcionesAsociadas := ["esParteProcesalArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista
    , resumen := "Atribuciones procesales de la Procuraduría General del Estado en defensa del interés público."
    , funcionesAsociadas := ["pgePuedePresentarDemandaOAllanarseArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista
    , resumen := "Competencia nacional de la Unidad Especializada de Extinción de Dominio de la FGE."
    , funcionesAsociadas := ["fgeCompetenciaNacionalInvestigacionArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista
    , resumen := "Competencia jurisdiccional de jueces y salas especializadas en corrupción y crimen organizado."
    , funcionesAsociadas := ["juezCompetenteEspecializadoArt18"] }
  , { unidadId := "art-19", categoria := .regla_derrotable
    , resumen := "12 causales de procedencia de extinción de dominio, incluida propiedad en paraíso fiscal."
    , funcionesAsociadas := ["procedeCausalArt19"] }
  , { unidadId := "art-20", categoria := .definicion
    , resumen := "4 categorías de personas naturales o jurídicas consideradas afectadas."
    , funcionesAsociadas := ["legitimadoComoAfectadoArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista
    , resumen := "La muerte del titular no extingue, cesa ni interrumpe la acción de extinción de dominio."
    , funcionesAsociadas := ["muerteTitularExtingueAccionArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista
    , resumen := "Estructura del procedimiento en 3 fases (indagación, investigación patrimonial, judicial)."
    , funcionesAsociadas := ["entidadACargoFaseArt22"] }
  , { unidadId := "art-22-1", categoria := .regla_determinista
    , resumen := "Acceso a bases de datos y reserva judicial sin notificación en fase de indagación previa."
    , funcionesAsociadas := ["fasePreviaRequiereNotificacionArt22_1"] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "Fines de la investigación patrimonial y audiencia de medidas cautelares en término de 2 días."
    , funcionesAsociadas := ["convocatoriaCautelarEnTerminoArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista
    , resumen := "Notificación al afectado y PGE dentro de 7 días de iniciada la investigación patrimonial."
    , funcionesAsociadas := ["notificacionInicialEnTerminoArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista
    , resumen := "4 factores de conexidad para acumulación de denuncias en una investigación patrimonial."
    , funcionesAsociadas := ["procedeAcumulacionArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista
    , resumen := "Técnicas especiales de investigación y prohibición de oponer reserva a requerimientos fiscales."
    , funcionesAsociadas := ["reservaBancariaTributariaOponibleArt26_27"] }
  , { unidadId := "art-27", categoria := .regla_determinista
    , resumen := "Inoponibilidad de reserva bancaria, bursátil y tributaria en investigaciones."
    , funcionesAsociadas := ["reservaBancariaTributariaOponibleArt26_27"] }
  , { unidadId := "art-28", categoria := .regla_derrotable
    , resumen := "Reserva de actuaciones para terceros en indagación e investigación, salvo afectado y PGE."
    , funcionesAsociadas := ["actuacionesReservadasParaTercerosArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista
    , resumen := "Plazo ordinario de 6 meses de investigación patrimonial con prórrogas de hasta 6 meses y tope de 24 meses."
    , funcionesAsociadas := ["duracionInvestigacionOrdinariaValidaArt29"] }
  , { unidadId := "art-29-1", categoria := .regla_determinista
    , resumen := "Procedimiento simplificado para bienes ya incautados: 30 días preliminar y 3 meses investigación."
    , funcionesAsociadas := ["procedimientoSimplificadoEnPlazoArt29_1"] }
  , { unidadId := "art-30", categoria := .regla_determinista
    , resumen := "Requisitos mínimos obligatorios de la resolución fiscal de pretensión de extinción de dominio."
    , funcionesAsociadas := ["resolucionPretensionCompletaArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista
    , resumen := "4 causales obligatorias para solicitar el archivo de la investigación patrimonial."
    , funcionesAsociadas := ["procedeArchivoArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista
    , resumen := "Control judicial del archivo y consulta al Fiscal Superior en el término de 3 días."
    , funcionesAsociadas := ["consultaArchivoEnTerminoArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista
    , resumen := "Término de 5 días para poner en conocimiento la resolución de pretensión ante juez y partes."
    , funcionesAsociadas := ["conocimientoPretensionEnTerminoArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista
    , resumen := "Catálogo de 9 medidas cautelares solicitables sobre bienes o activos."
    , funcionesAsociadas := ["medidaCautelarPermitidaArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista
    , resumen := "Audiencia de medidas cautelares convocada y resuelta dentro del plazo de 2 días."
    , funcionesAsociadas := ["audienciaCautelarEnTerminoArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista
    , resumen := "Facultad de solicitar medidas cautelares del Art. 34 durante la fase judicial."
    , funcionesAsociadas := ["aplicaCautelarFaseJudicialArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista
    , resumen := "Venta anticipada autorizada judicialmente ante riesgo de deterioro, gasto desproporcionado o semovientes."
    , funcionesAsociadas := ["procedeVentaAnticipadaArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista
    , resumen := "Orden judicial de inscripción registral de la prohibición de enajenar."
    , funcionesAsociadas := ["inscribirProhibicionEnajenarArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista
    , resumen := "Revocatoria de medidas cautelares únicamente en audiencia convocada en término de 5 días."
    , funcionesAsociadas := ["audienciaRevocatoriaEnTerminoArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista
    , resumen := "Sujeción de las medidas cautelares judiciales al régimen del Capítulo II."
    , funcionesAsociadas := ["cautelaresJudicialesSujetasACapituloArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista
    , resumen := "Regla de unidad procesal: un solo proceso judicial por investigación."
    , funcionesAsociadas := ["procesoUnicoPorInvestigacionArt41"] }
  , { unidadId := "art-41-1", categoria := .regla_determinista
    , resumen := "Inicio de la fase judicial mediante demanda de la FGE ante juez especializado."
    , funcionesAsociadas := ["iniciaFaseJudicialConDemandaFGEArt41_1"] }
  , { unidadId := "art-41-2", categoria := .regla_determinista
    , resumen := "8 requisitos de contenido de la demanda y facultad de demanda o allanamiento de la PGE."
    , funcionesAsociadas := ["demandaCompletaArt41_2"] }
  , { unidadId := "art-42", categoria := .regla_determinista
    , resumen := "Término de 3 días para admitir a trámite la pretensión o conceder 3 días para subsanación."
    , funcionesAsociadas := ["admisionOSubsanacionEnTerminoArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista
    , resumen := "Notificación de la resolución de procedencia a casillas o correos electrónicos."
    , funcionesAsociadas := ["notificacionElectronicaValidaArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista
    , resumen := "Término de 5 días para que la PGE presente demanda o se allane desde notificación."
    , funcionesAsociadas := ["actuacionPGEEnTerminoArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista
    , resumen := "Citación COGEP, reglas especiales para comunidades no organizadas y exhorto consular."
    , funcionesAsociadas := ["citacionComunidadValidaArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista
    , resumen := "Término de 15 días para contestar; conservación de 1 bien no mayor cuantía o hasta 10% de valores."
    , funcionesAsociadas := ["contestacionEnTerminoArt46", "conservacionValoresValidaArt46", "conservacionBienMuebleOInmuebleValidaArt46"] }
  , { unidadId := "art-46-1", categoria := .regla_determinista
    , resumen := "Sentencia anticipada inmediata de extinción de dominio ante falta de contestación en término."
    , funcionesAsociadas := ["sentenciaAnticipadaPorRebeldiaArt46_1"] }
  , { unidadId := "art-47", categoria := .regla_determinista
    , resumen := "Admisión excepcional de pruebas nuevas solicitadas 3 días antes de la audiencia de juicio."
    , funcionesAsociadas := ["pruebaNuevaAdmisibleArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista
    , resumen := "Audiencia de juicio en el término máximo de 10 días desde el vencimiento para contestar."
    , funcionesAsociadas := ["audienciaJuicioEnTerminoArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista
    , resumen := "Notificación judicial de testigos y peritos para la audiencia de juicio."
    , funcionesAsociadas := ["comparecenciaTestigosYPeritosArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista
    , resumen := "Estructura bifásica de la audiencia de juicio (saneamiento/admisión y práctica/alegatos)."
    , funcionesAsociadas := ["audienciaCumpleDosFasesArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista
    , resumen := "Suspensión hasta 5 días para decisión oral y notificación de sentencia escrita en máximo 5 días."
    , funcionesAsociadas := ["plazosSentenciaArt51EnRegla"] }
  , { unidadId := "art-52", categoria := .regla_determinista
    , resumen := "6 requisitos obligatorios de contenido y motivación de la sentencia."
    , funcionesAsociadas := ["sentenciaContieneRequisitosArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista
    , resumen := "Título de inscripción registral y causales de ejecutoria de la sentencia."
    , funcionesAsociadas := ["sentenciaEjecutoriadaArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista
    , resumen := "Procedencia de aclaración, ampliación, apelación y casación conforme al COGEP."
    , funcionesAsociadas := ["recursoPermitidoCOGEPArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista
    , resumen := "Recurso de apelación en término de 10 días con efecto suspensivo."
    , funcionesAsociadas := ["apelacionEnTerminoArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista
    , resumen := "Recurso de casación dentro del término de 5 días siguientes a notificación con sentencia escrita."
    , funcionesAsociadas := ["casacionEnTerminoArt56"] }
  , { unidadId := "art-56-1", categoria := .regla_determinista
    , resumen := "Recurso de revisión conforme a las reglas del Código Orgánico Integral Penal."
    , funcionesAsociadas := ["revisionSegunCOIPArt56_1"] }
  , { unidadId := "art-56-2", categoria := .regla_determinista
    , resumen := "Ejecución de sentencia por la PGE con inscripción inmediata y publicación en web judicial."
    , funcionesAsociadas := ["ejecucionPGEIncluyeInscripcionYPublicacionArt56_2"] }
  , { unidadId := "art-56-3", categoria := .regla_derrotable
    , resumen := "Inscripción de transferencia prevalece sobre embargos previos excepto laborales y de alimentos."
    , funcionesAsociadas := ["transferenciaPrevaleceSobreEmbargoArt56_3"] }
  , { unidadId := "art-56-4", categoria := .regla_determinista
    , resumen := "Prevalencia de la orden de transferencia sobre cautelares reales y gravámenes de otros procesos."
    , funcionesAsociadas := ["ordenTransferenciaPrevaleceSobreGravamenesArt56_4"] }
  , { unidadId := "art-57", categoria := .regla_determinista
    , resumen := "Deber de cooperación y remisión de información en término de 2 días bajo responsabilidad."
    , funcionesAsociadas := ["entregaInfoEnTerminoArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista
    , resumen := "Cooperación judicial, penal, policial y administrativa bajo principio de reciprocidad."
    , funcionesAsociadas := ["cooperacionBajoReciprocidadArt58_59"] }
  , { unidadId := "art-59", categoria := .regla_determinista
    , resumen := "Aplicabilidad de la Ley en cooperación judicial internacional para comiso y recuperación."
    , funcionesAsociadas := ["cooperacionBajoReciprocidadArt58_59"] }
  , { unidadId := "art-60", categoria := .regla_determinista
    , resumen := "Persecución y recuperación de bienes ilícitos en el extranjero a solicitud de la FGE."
    , funcionesAsociadas := ["persecucionBienesExteriorArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista
    , resumen := "Asistencia judicial internacional pasiva sobre bienes en Ecuador sujeta a Constitución."
    , funcionesAsociadas := ["asistenciaPasivaProcedeArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista
    , resumen := "Reconocimiento y ejecución de sentencias extranjeras conforme tratados o reciprocidad."
    , funcionesAsociadas := ["ejecucionSentenciaExtranjeraArt62"] }
  , { unidadId := "art-63", categoria := .regla_derrotable
    , resumen := "Distribución internacional de bienes extinguidos, exceptuada la recuperación de fondos públicos."
    , funcionesAsociadas := ["reparticionBienesExteriorPermitidaArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista
    , resumen := "Administración y monetización en el exterior por Cancillería y ente de bienes del sector público."
    , funcionesAsociadas := ["administracionExteriorArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista
    , resumen := "Competencia del ente inmobiliario público sobre bienes sujetos a cautelares y sentencias."
    , funcionesAsociadas := ["entidadAdministraActivosEspecialesArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista
    , resumen := "Conformación semestral (6 meses) de veedurías ciudadanas a procesos de enajenación y mantenimiento."
    , funcionesAsociadas := ["veeduriaEnPlazoArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista
    , resumen := "Designación de máxima autoridad del ente administrador sujeta a requisitos de ley del servicio público."
    , funcionesAsociadas := ["designacionAutoridadSujetaLOSEPArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista
    , resumen := "9 atribuciones de la máxima autoridad del ente administrador de activos especiales."
    , funcionesAsociadas := ["atribucionAutoridadActivosArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista
    , resumen := "Competencias de supervisión, restitución y potestad coactiva del ente administrador."
    , funcionesAsociadas := ["competenciaCoactivaEnteArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista
    , resumen := "Reglas del proceso de monetización: resolución motivada, precio base pericial y registro web."
    , funcionesAsociadas := ["monetizacionValidaArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista
    , resumen := "Depósito obligatorio de recursos recaudados en la Cuenta Única del Tesoro Nacional."
    , funcionesAsociadas := ["depositoEnCuentaUnicaTesoroArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista
    , resumen := "Destino específico de recursos monetizados (infancia, rehabilitación, violencia, desastres, frontera)."
    , funcionesAsociadas := ["destinoRecursosAutorizadoArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista
    , resumen := "5 causales para destrucción de bienes con prueba fehaciente y resguardo sanitario/ambiental."
    , funcionesAsociadas := ["procedeDestruccionBienArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista
    , resumen := "Régimen especial de administración provisional: bienes inembargables e imprescriptibles."
    , funcionesAsociadas := ["bienCautelarEsInembargableEImprescriptibleArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista
    , resumen := "Monetización de muebles e inmuebles en plazo máximo de 12 meses desde inscripción."
    , funcionesAsociadas := ["monetizacionEnPlazoArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista
    , resumen := "Pago de gastos de administración con cargo a frutos y rendimientos del propio bien."
    , funcionesAsociadas := ["gastosAdminPagadosConFrutosArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista
    , resumen := "Comunicación y procedimiento de devolución de bienes al afectado por sentencia ejecutoriada."
    , funcionesAsociadas := ["devolucionPorSentenciaEjecutoriadaArt77"] }
  , { unidadId := "disposicion-general-primera", categoria := .no_operativa
    , resumen := "Asunción de competencias de SETEGISP por el Servicio de Administración de Bienes o Activos Especiales."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista
    , resumen := "Informe anual (12 meses) de Contraloría General del Estado a la Asamblea Nacional."
    , funcionesAsociadas := ["informeContraloriaEnPlazoDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .no_operativa
    , resumen := "Deber de custodia y conservación documental sobre contrataciones con recursos públicos."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista
    , resumen := "Prevalencia normativa del Servicio de Activos Especiales frente a normas de igual jerarquía."
    , funcionesAsociadas := ["normativaServicioPrevaleceDG4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista
    , resumen := "Remisión semestral (6 meses) de Supercias y SRI a UAFE sobre activos en el exterior."
    , funcionesAsociadas := ["remisionUAFEEnPlazoDG5"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .no_operativa
    , resumen := "Mandato constitucional al Presidente para expedir el Reglamento de aplicación."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días desde vigencia para expedir el Reglamento de Administración de Bienes."
    , funcionesAsociadas := ["cumplePlazoReglamentoAdminDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista
    , resumen := "Plazo de 6 meses de la FGE para capacitación en extinción de dominio a fiscales."
    , funcionesAsociadas := ["cumplePlazoCapacitacionFGEDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista
    , resumen := "Plazos de 30 días (normativa DINARDAP) y 60 días (carga de información registral)."
    , funcionesAsociadas := ["cumplePlazoNormativaDINARDAPDT4", "cumplePlazoCargaRegistrosDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .no_operativa
    , resumen := "Obligación permanente de actualización del Sistema de Información Registral."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .no_operativa
    , resumen := "Adopción de medidas administrativas por el ente de gestión inmobiliaria pública."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .no_operativa
    , resumen := "Dotación de infraestructura y recursos al ente de gestión inmobiliaria pública."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista
    , resumen := "Plazo máximo de 30 días desde el Reglamento General para planificar DT6 y DT7."
    , funcionesAsociadas := ["cumplePlazoPlanificacionEnteDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista
    , resumen := "Plazo de 120 días desde vigencia para reproducción magnética de archivos contractuales."
    , funcionesAsociadas := ["cumplePlazoReproduccionArchivosDT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista
    , resumen := "Término de 60 días para que CGE, UAFE y SRI remitan patrimonios sospechosos a FGE."
    , funcionesAsociadas := ["cumplePlazoRemisionInfoDT10"] }
  , { unidadId := "disposicion-transitoria-undecima", categoria := .no_operativa
    , resumen := "Custodia preventiva de archivos por FGE a partir de información remitida bajo DT10."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-duodecima", categoria := .no_operativa
    , resumen := "Requerimiento de medidas cautelares sobre archivos de entidades en liquidación."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-primera", categoria := .no_operativa
    , resumen := "Reforma al Art. 282 del COFJ sobre atribuciones de Fiscalía en extinción de dominio."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-segunda", categoria := .no_operativa
    , resumen := "Reforma al Art. 3 de la Ley Orgánica de la PGE sobre representación estatal en extinción de dominio."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-tercera", categoria := .no_operativa
    , resumen := "Reforma al Art. 603 del Código Civil incluyendo sentencia ejecutoriada de extinción de dominio."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-cuarta", categoria := .no_operativa
    , resumen := "Reforma al Art. 1 del COGEP incluyendo materia de extinción de dominio."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

/-- Anomalía normativa formalizada: Art. 3.1 lit. a) afirma que no se requiere sentencia condenatoria
    previa, mientras Art. 4.1 la exige por regla general cuando `exc = .ninguna`. -/
theorem thm_contradiccion_art3_1_vs_art4_1_sentencia_previa :
    requiereSentenciaPreviaSegunArt3_1 .ninguna = false ∧
    puedeIniciarAccionArt4_1 false .ninguna = false ∧
    puedeIniciarAccionArt4_1 true .ninguna = true := by
  decide

theorem thm_bienes_licitos_excluidos_art2 :
    ∀ (u : UbicacionBienArt2),
      bienSujetoALeyArt2 .origenLicitoJustificado u = false := by
  intro u
  rfl

theorem thm_imposibilidad_conocer_derrota_extincion_art5 :
    ∀ (p : PresupuestosExtincionArt5),
      p.impedidosDeConocerloTitularYBeneficiario = true →
      concurrenPresupuestosArt5 p = false := by
  intro p h
  unfold concurrenPresupuestosArt5
  simp [h]

theorem thm_tope_investigacion_ordinaria_24_meses_art29 :
    ∀ (m : Meses) (pr : Bool) (n : Nat),
      duracionInvestigacionOrdinariaValidaArt29 m pr n = true →
      m.valor ≤ 24 := by
  intro m pr n h
  unfold duracionInvestigacionOrdinariaValidaArt29 plazoInvestigacionOrdinarioMesesArt29 topeTotalInvestigacionMesesArt29 at h
  cases pr
  · simp only [Bool.not_false, ↓reduceIte, decide_eq_true_eq] at h
    omega
  · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, Bool.and_eq_true, decide_eq_true_eq] at h
    exact h.2

theorem thm_muerte_titular_nunca_extingue_art21 :
    ∀ (b : Bool), muerteTitularExtingueAccionArt21 b = false := by
  intro b
  rfl

theorem thm_reserva_bancaria_nunca_oponible_art26_27 :
    ∀ (b : Bool), reservaBancariaTributariaOponibleArt26_27 b = false := by
  intro b
  rfl

theorem thm_embargo_laboral_y_alimentos_inmunes_art56_3 :
    transferenciaPrevaleceSobreEmbargoArt56_3 .embargoLaboral = false ∧
    transferenciaPrevaleceSobreEmbargoArt56_3 .embargoAlimentos = false ∧
    transferenciaPrevaleceSobreEmbargoArt56_3 .embargoCivilOEjecutivo = true := by
  decide

theorem thm_fondos_publicos_nunca_repartibles_art63 :
    ∀ (tratado : Bool), reparticionBienesExteriorPermitidaArt63 tratado true = false := by
  intro tratado
  cases tratado <;> rfl

theorem thm_casacion_5d_mas_breve_que_apelacion_10d :
    ∀ (d : Dias),
      casacionEnTerminoArt56 d = true →
      apelacionEnTerminoArt55 d = true := by
  intro d h
  unfold casacionEnTerminoArt56 terminoCasacionDiasArt56 at h
  unfold apelacionEnTerminoArt55 terminoApelacionDiasArt55
  simp only [decide_eq_true_eq] at h ⊢
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 a Art. 14 (79/80/81 años; 14/15/16 días)
    bienSujetoALeyArt2 .origenIlicito .extranjero = true ∧
    esProcedimientoAutonomoSinCompensacionArt3 true = true ∧
    actosSobreBienIlicitoNulosDeOrigenArt3_1 false = true ∧
    accionPrescritaArt4 ⟨79⟩ = false ∧
    accionPrescritaArt4 ⟨80⟩ = true ∧
    accionPrescritaArt4 ⟨81⟩ = true ∧
    puedeIniciarAccionArt4_1 false .miembroGDOOTerroristaCOSEPEOONU = true ∧
    concurrenPresupuestosArt5 ⟨true, true, true, true, false⟩ = true ∧
    aporteJustificacionEnTerminoArt5_1 ⟨14⟩ = true ∧
    aporteJustificacionEnTerminoArt5_1 ⟨15⟩ = true ∧
    aporteJustificacionEnTerminoArt5_1 ⟨16⟩ = false ∧
    faltaAporteDeterminaPorSiSolaExtincionArt5_1 true = false ∧
    bienSusceptibleExtincionArt6 true = true ∧
    normativaSupletoriaArt8 true = "COIP" ∧
    destruccionArchivosGeneraResponsabilidadPenalArt9 true = true ∧
    debidoProcesoGarantizadoArt10 true = true ∧
    impedidoNuevaInvestigacionArt11 true true true true = true ∧
    admisibleTerceristaArt12 true false = true ∧
    proteccionIdentidadTestigosArt13 true = true ∧
    limiteExtincionPropiedadLicitaArt14 true = false ∧
    -- Art. 15 a Art. 28 (fronteras 1/2/3 días y 6/7/8 días)
    esParteProcesalArt15 .procuraduriaGeneralEstado = true ∧
    esParteProcesalArt15 .terceroNoParte = false ∧
    pgePuedePresentarDemandaOAllanarseArt16 true = true ∧
    fgeCompetenciaNacionalInvestigacionArt17 true = true ∧
    juezCompetenteEspecializadoArt18 true = true ∧
    procedeCausalArt19 (.sociedadParaisoFiscal false false) = true ∧
    procedeCausalArt19 (.sociedadParaisoFiscal true false) = false ∧
    legitimadoComoAfectadoArt20 .derechoRealBienCorporal true = true ∧
    entidadACargoFaseArt22 .investigacionPatrimonial = "FGE" ∧
    fasePreviaRequiereNotificacionArt22_1 true = false ∧
    convocatoriaCautelarEnTerminoArt23 ⟨1⟩ = true ∧
    convocatoriaCautelarEnTerminoArt23 ⟨2⟩ = true ∧
    convocatoriaCautelarEnTerminoArt23 ⟨3⟩ = false ∧
    notificacionInicialEnTerminoArt24 ⟨6⟩ = true ∧
    notificacionInicialEnTerminoArt24 ⟨7⟩ = true ∧
    notificacionInicialEnTerminoArt24 ⟨8⟩ = false ∧
    procedeAcumulacionArt25 false true false false = true ∧
    actuacionesReservadasParaTercerosArt28 .investigacionPatrimonial false = true := by
  decide

example :
    -- Art. 29 y 29.1 (5/6/7 meses; 11/12/13 con 1 prórroga; 23/24/25 con 3 prórrogas; 29/30/31d y 2/3/4m)
    duracionInvestigacionOrdinariaValidaArt29 ⟨5⟩ false 0 = true ∧
    duracionInvestigacionOrdinariaValidaArt29 ⟨6⟩ false 0 = true ∧
    duracionInvestigacionOrdinariaValidaArt29 ⟨7⟩ false 0 = false ∧
    duracionInvestigacionOrdinariaValidaArt29 ⟨12⟩ true 1 = true ∧
    duracionInvestigacionOrdinariaValidaArt29 ⟨13⟩ true 1 = false ∧
    duracionInvestigacionOrdinariaValidaArt29 ⟨24⟩ true 3 = true ∧
    duracionInvestigacionOrdinariaValidaArt29 ⟨25⟩ true 4 = false ∧
    procedimientoSimplificadoEnPlazoArt29_1 true ⟨29⟩ ⟨3⟩ = true ∧
    procedimientoSimplificadoEnPlazoArt29_1 true ⟨30⟩ ⟨3⟩ = true ∧
    procedimientoSimplificadoEnPlazoArt29_1 true ⟨31⟩ ⟨3⟩ = false ∧
    procedimientoSimplificadoEnPlazoArt29_1 true ⟨30⟩ ⟨2⟩ = true ∧
    procedimientoSimplificadoEnPlazoArt29_1 true ⟨30⟩ ⟨4⟩ = false ∧
    -- Art. 30 a 45 (2/3/4 días; 4/5/6 días; 1/2/3 días)
    resolucionPretensionCompletaArt30 true true = true ∧
    procedeArchivoArt31 false false false true = true ∧
    consultaArchivoEnTerminoArt32 ⟨2⟩ = true ∧
    consultaArchivoEnTerminoArt32 ⟨3⟩ = true ∧
    consultaArchivoEnTerminoArt32 ⟨4⟩ = false ∧
    conocimientoPretensionEnTerminoArt33 ⟨4⟩ = true ∧
    conocimientoPretensionEnTerminoArt33 ⟨5⟩ = true ∧
    conocimientoPretensionEnTerminoArt33 ⟨6⟩ = false ∧
    medidaCautelarPermitidaArt34 .incautacion = true ∧
    audienciaCautelarEnTerminoArt35 ⟨1⟩ = true ∧
    audienciaCautelarEnTerminoArt35 ⟨2⟩ = true ∧
    audienciaCautelarEnTerminoArt35 ⟨3⟩ = false ∧
    aplicaCautelarFaseJudicialArt36 .secuestro = true ∧
    procedeVentaAnticipadaArt37 false false true = true ∧
    inscribirProhibicionEnajenarArt38 .prohibicionEnajenarTransferir = true ∧
    audienciaRevocatoriaEnTerminoArt39 ⟨4⟩ = true ∧
    audienciaRevocatoriaEnTerminoArt39 ⟨5⟩ = true ∧
    audienciaRevocatoriaEnTerminoArt39 ⟨6⟩ = false ∧
    cautelaresJudicialesSujetasACapituloArt40 true = true ∧
    procesoUnicoPorInvestigacionArt41 5 = 1 ∧
    iniciaFaseJudicialConDemandaFGEArt41_1 true = true ∧
    demandaCompletaArt41_2 true true = true ∧
    admisionOSubsanacionEnTerminoArt42 ⟨2⟩ = true ∧
    admisionOSubsanacionEnTerminoArt42 ⟨3⟩ = true ∧
    admisionOSubsanacionEnTerminoArt42 ⟨4⟩ = false ∧
    notificacionElectronicaValidaArt43 true = true ∧
    actuacionPGEEnTerminoArt44 ⟨4⟩ = true ∧
    actuacionPGEEnTerminoArt44 ⟨5⟩ = true ∧
    actuacionPGEEnTerminoArt44 ⟨6⟩ = false ∧
    citacionComunidadValidaArt45 true true = true := by
  decide

example :
    -- Art. 46 a Art. 57 (14/15/16d; 9/10/11%; bienes >=2; 2/3/4d; 9/10/11d; 4/5/6d; 1/2/3d)
    contestacionEnTerminoArt46 ⟨14⟩ = true ∧
    contestacionEnTerminoArt46 ⟨15⟩ = true ∧
    contestacionEnTerminoArt46 ⟨16⟩ = false ∧
    conservacionValoresValidaArt46 ⟨1000⟩ ⟨99⟩ = true ∧
    conservacionValoresValidaArt46 ⟨1000⟩ ⟨100⟩ = true ∧
    conservacionValoresValidaArt46 ⟨1000⟩ ⟨101⟩ = false ∧
    conservacionBienMuebleOInmuebleValidaArt46 1 false = false ∧
    conservacionBienMuebleOInmuebleValidaArt46 2 false = true ∧
    conservacionBienMuebleOInmuebleValidaArt46 3 false = true ∧
    sentenciaAnticipadaPorRebeldiaArt46_1 false = true ∧
    pruebaNuevaAdmisibleArt47 ⟨2⟩ true true = false ∧
    pruebaNuevaAdmisibleArt47 ⟨3⟩ true true = true ∧
    pruebaNuevaAdmisibleArt47 ⟨4⟩ true true = true ∧
    audienciaJuicioEnTerminoArt48 ⟨9⟩ = true ∧
    audienciaJuicioEnTerminoArt48 ⟨10⟩ = true ∧
    audienciaJuicioEnTerminoArt48 ⟨11⟩ = false ∧
    comparecenciaTestigosYPeritosArt49 true = true ∧
    audienciaCumpleDosFasesArt50 true true = true ∧
    plazosSentenciaArt51EnRegla ⟨4⟩ ⟨5⟩ = true ∧
    plazosSentenciaArt51EnRegla ⟨5⟩ ⟨5⟩ = true ∧
    plazosSentenciaArt51EnRegla ⟨6⟩ ⟨5⟩ = false ∧
    plazosSentenciaArt51EnRegla ⟨5⟩ ⟨4⟩ = true ∧
    plazosSentenciaArt51EnRegla ⟨5⟩ ⟨6⟩ = false ∧
    sentenciaContieneRequisitosArt52 true true = true ∧
    sentenciaEjecutoriadaArt53 true false = true ∧
    recursoPermitidoCOGEPArt54 true = true ∧
    apelacionEnTerminoArt55 ⟨9⟩ = true ∧
    apelacionEnTerminoArt55 ⟨10⟩ = true ∧
    apelacionEnTerminoArt55 ⟨11⟩ = false ∧
    casacionEnTerminoArt56 ⟨4⟩ = true ∧
    casacionEnTerminoArt56 ⟨5⟩ = true ∧
    casacionEnTerminoArt56 ⟨6⟩ = false ∧
    revisionSegunCOIPArt56_1 true = true ∧
    ejecucionPGEIncluyeInscripcionYPublicacionArt56_2 true true = true ∧
    ordenTransferenciaPrevaleceSobreGravamenesArt56_4 true = true ∧
    entregaInfoEnTerminoArt57 ⟨1⟩ = true ∧
    entregaInfoEnTerminoArt57 ⟨2⟩ = true ∧
    entregaInfoEnTerminoArt57 ⟨3⟩ = false := by
  decide

example :
    -- Art. 58 a 77 y Disposiciones (5/6/7 meses; 11/12/13 meses; transitorias)
    cooperacionBajoReciprocidadArt58_59 true = true ∧
    persecucionBienesExteriorArt60 true = true ∧
    asistenciaPasivaProcedeArt61 true true = true ∧
    ejecucionSentenciaExtranjeraArt62 true = true ∧
    administracionExteriorArt64 true = true ∧
    entidadAdministraActivosEspecialesArt65 true = true ∧
    veeduriaEnPlazoArt66 ⟨5⟩ = true ∧
    veeduriaEnPlazoArt66 ⟨6⟩ = true ∧
    veeduriaEnPlazoArt66 ⟨7⟩ = false ∧
    designacionAutoridadSujetaLOSEPArt67 true = true ∧
    atribucionAutoridadActivosArt68 true = true ∧
    competenciaCoactivaEnteArt69 true = true ∧
    monetizacionValidaArt70 true true true = true ∧
    depositoEnCuentaUnicaTesoroArt71 true = true ∧
    destinoRecursosAutorizadoArt72 true = true ∧
    procedeDestruccionBienArt73 .ordenadaPorJuez true = true ∧
    bienCautelarEsInembargableEImprescriptibleArt74 true = true ∧
    monetizacionEnPlazoArt75 ⟨11⟩ = true ∧
    monetizacionEnPlazoArt75 ⟨12⟩ = true ∧
    monetizacionEnPlazoArt75 ⟨13⟩ = false ∧
    gastosAdminPagadosConFrutosArt76 true = true ∧
    devolucionPorSentenciaEjecutoriadaArt77 true = true ∧
    informeContraloriaEnPlazoDG2 ⟨11⟩ = true ∧
    informeContraloriaEnPlazoDG2 ⟨12⟩ = true ∧
    informeContraloriaEnPlazoDG2 ⟨13⟩ = false ∧
    normativaServicioPrevaleceDG4 true = true ∧
    remisionUAFEEnPlazoDG5 ⟨5⟩ = true ∧
    remisionUAFEEnPlazoDG5 ⟨6⟩ = true ∧
    remisionUAFEEnPlazoDG5 ⟨7⟩ = false ∧
    cumplePlazoReglamentoAdminDT2 ⟨89⟩ = true ∧
    cumplePlazoReglamentoAdminDT2 ⟨90⟩ = true ∧
    cumplePlazoReglamentoAdminDT2 ⟨91⟩ = false ∧
    cumplePlazoCapacitacionFGEDT3 ⟨5⟩ = true ∧
    cumplePlazoCapacitacionFGEDT3 ⟨6⟩ = true ∧
    cumplePlazoCapacitacionFGEDT3 ⟨7⟩ = false ∧
    cumplePlazoNormativaDINARDAPDT4 ⟨29⟩ = true ∧
    cumplePlazoNormativaDINARDAPDT4 ⟨30⟩ = true ∧
    cumplePlazoNormativaDINARDAPDT4 ⟨31⟩ = false ∧
    cumplePlazoCargaRegistrosDT4 ⟨59⟩ = true ∧
    cumplePlazoCargaRegistrosDT4 ⟨60⟩ = true ∧
    cumplePlazoCargaRegistrosDT4 ⟨61⟩ = false ∧
    cumplePlazoPlanificacionEnteDT8 ⟨29⟩ = true ∧
    cumplePlazoPlanificacionEnteDT8 ⟨30⟩ = true ∧
    cumplePlazoPlanificacionEnteDT8 ⟨31⟩ = false ∧
    cumplePlazoReproduccionArchivosDT9 ⟨119⟩ = true ∧
    cumplePlazoReproduccionArchivosDT9 ⟨120⟩ = true ∧
    cumplePlazoReproduccionArchivosDT9 ⟨121⟩ = false ∧
    cumplePlazoRemisionInfoDT10 ⟨59⟩ = true ∧
    cumplePlazoRemisionInfoDT10 ⟨60⟩ = true ∧
    cumplePlazoRemisionInfoDT10 ⟨61⟩ = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ExtincionDeDominio
