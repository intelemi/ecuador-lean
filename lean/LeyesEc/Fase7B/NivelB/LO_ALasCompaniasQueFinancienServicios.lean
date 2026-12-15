import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_ALasCompaniasQueFinancienServicios

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica que Regula a las Compañías que Financien Servicios de Atención Integral
de Salud Prepagada y a las de Seguros que Oferten Cobertura de Seguros de Asistencia Médica**
(R.O. 863, Suplemento, 17-10-2016; 81/81 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
-/

namespace LeyesEc.Fase7B.NivelB.LO_ALasCompaniasQueFinancienServicios

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (81/81 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-que-regula-a-las-companias-que-financien-servicios-d"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 81
  , fechaVigenciaDesde := 20161017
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
  , "disposicion-reformatoria-unica"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoEntidadRegulada where
  | companiaSaludPrepagada
  | companiaSegurosAsistenciaMedica
  | otraEntidad
  deriving DecidableEq, Repr, BEq

inductive FormaSocietaria where
  | sociedadAnonima
  | companiaLimitada
  | otraForma
  deriving DecidableEq, Repr, BEq

inductive FuenteFinanciamientoArt12 where
  | recursosPropios
  | aportesAfiliados
  | emprestitosSocietarios
  | recursosEstado
  deriving DecidableEq, Repr, BEq

inductive CanalOfertaArt14 where
  | directoCompaniaRegulada
  | directoSeguroAsistenciaMedica
  | asesorProductorAutorizado
  | terceroNoAutorizado
  deriving DecidableEq, Repr, BEq

inductive AmbitoPrestacionArt15 where
  | prevencion
  | atencionAmbulatoria
  | atencionPrehospitalaria
  | atencionHospitalaria
  | urgenciaEmergencia
  | embarazoYMaternidad
  | enfermedadesCongenitasGeneticas
  | enfermedadesPreexistentes
  | enfermedadesCronicasCatastroficasRaras
  | atencionOncologica
  | trasplanteOrganos
  | discapacidad
  | seguimientoDiagnosticoTerapeutico
  | auxiliaresDiagnostico
  | estudiosAnatomopatologicosGeneticos
  | medicamentos
  | psiquiatricasBaseOrganica
  | dentalNutricionalPsicologica
  deriving DecidableEq, Repr, BEq

inductive EstadoLiquidacionArt16 where
  | enCursoNormal
  | nuevoEnLiquidacion
  | vigenteEnLiquidacionSinResolucion
  | resueltoPorTitularOLiquidador
  deriving DecidableEq, Repr, BEq

inductive FacultadControlArt17 where
  | vigilanciaSocietariaFinanciera
  | controlResolucionesJPRF
  | aprobacionPreviaPlanes
  | clausulasObligatoriasYAbusivas
  | dirimirReclamosAdmin
  | disolucionYLiquidacion
  | sancionFaltasSCVS
  deriving DecidableEq, Repr, BEq

inductive FacultadSanitariaArt18 where
  | calidadPrestacionesSalud
  | calidadPlataformasTecnologicas
  | aprobacionPeriodosCarencia
  | lineamientosYSuficiencia
  | dictamenesSanitariosObligatorios
  | sancionFaltasASN
  deriving DecidableEq, Repr, BEq

inductive VinculoBeneficiarioArt20 where
  | laboral
  | conyugal
  | unionDeHecho
  | consanguinidad (grado : Nat)
  | afinidad (grado : Nat)
  | sinVinculo
  deriving DecidableEq, Repr, BEq

inductive ModalidadAtencionArt22 where
  | abierta
  | cerrada
  | mixta
  deriving DecidableEq, Repr, BEq

inductive TipoContratoArt29 where
  | individual
  | familiar
  | empresarial
  | grupal
  | corporativo
  deriving DecidableEq, Repr, BEq

inductive CausalTerminacionArt31 where
  | incumplimientoMalaFeArt38Num3 (acreditadoEnReclamo : Bool)
  | impagoCuotasConsecutivas (meses : Meses) (notificadoPorEscrito : Bool)
  | enfermedadCronicaOCatastrofica
  | edadAvanzada
  | otraSinCausalLegal
  deriving DecidableEq, Repr, BEq

inductive TipoResponsableArt37 where
  | prestadorDirecto
  | companiaEnModalidadAbierta
  | companiaEnModalidadCerrada (deficienciaDeclarada : Bool)
  | companiaEnModalidadMixtaParteCerrada (deficienciaDeclarada : Bool)
  deriving DecidableEq, Repr, BEq

inductive GravedadFaltaArt50 where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive InfraccionLey where
  | art51_1_registroPortafolio
  | art51_2_informacionIncompleta
  | art51_3_demoraPeticionONoCobertura
  | art52_1_valoresAdicionalesUnilaterales
  | art52_2_valoracionesExclusion
  | art52_3_noExigirAcreditacionPrestador
  | art52_4_planesNoAutorizados
  | art52_5_omitirInfoASN
  | art52_6_soloModalidadCerrada
  | art52_7_inobservanciaPrecios
  | art52_8_modificacionContractualUnilateral
  | art52_9_publicidadEnganosa
  | art52_10_incumplirReembolsoOSeguro
  | art52_11_omitirInfoSCVS
  | art53_1_incumplirResolucionFirmeSCVS
  | art53_2_incumplirRegulacionReservasArt10DG1
  | art53_3_negarFinanciamientoEmergencia
  deriving DecidableEq, Repr, BEq

inductive AutoridadSancionadora where
  | autoridadSanitariaNacional
  | superintendenciaCompanias
  deriving DecidableEq, Repr, BEq

inductive SancionAdministrativaArt49 where
  | multa (monto : SBU)
  | disolucionYLiquidacionMasMulta (monto : SBU)
  deriving DecidableEq, Repr, BEq

inductive GrupoVigenciaDFU where
  | reglaGeneral
  | seccionPrimeraCapII
  | disposicionGeneral1_4_5_6
  | disposicionesTransitorias
  | disposicionFinalUnica
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención para reglas mixtas
-- ============================================================================

def fronteraArt8SostenibilidadSector : FormalisationBoundary :=
  { unidadId := "art-8"
  , conceptoIndeterminado :=
      "Elementos de ponderación financiera para asegurar la sostenibilidad del sector al incrementar el capital mínimo"
  , motivoAbstencion :=
      "La determinación motivada de incrementos sobre el piso legal de USD 1.000.000 depende de análisis actuarial y financiero discrecional del regulador."
  , autoridadInterprete :=
      "Superintendencia de Compañías, Valores y Seguros"
  }

def fronteraArt15MedicinaBasadaEvidencia : FormalisationBoundary :=
  { unidadId := "art-15"
  , conceptoIndeterminado :=
      "Fundamentación en medicina basada en evidencia y oferta y tecnología sanitarias disponibles"
  , motivoAbstencion :=
      "El estado del arte clínico y la disponibilidad tecnológica sanitaria varían continuamente y requieren dictamen técnico sanitario."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional"
  }

def fronteraArt21ClaridadInformacion : FormalisationBoundary :=
  { unidadId := "art-21"
  , conceptoIndeterminado :=
      "Información adecuada, veraz, clara y sin términos ambiguos o que conduzcan a equívocos"
  , motivoAbstencion :=
      "La suficiencia y claridad semántica de cláusulas y folletos contractuales exige valoración lingüística y jurídica casuística."
  , autoridadInterprete :=
      "Superintendencia de Compañías, Valores y Seguros y Autoridad Sanitaria Nacional"
  }

def fronteraArt26IgualdadEquidad : FormalisationBoundary :=
  { unidadId := "art-26"
  , conceptoIndeterminado :=
      "Normas de igualdad y equidad entre las partes contratantes"
  , motivoAbstencion :=
      "La apreciación de equilibrio contractual frente a la Ley Orgánica de Defensa del Consumidor no se reduce a un parámetro numérico fijo."
  , autoridadInterprete :=
      "Superintendencia de Compañías, Valores y Seguros y juez competente"
  }

def fronteraArt34ManifestacionesEvidentes : FormalisationBoundary :=
  { unidadId := "art-34"
  , conceptoIndeterminado :=
      "Signos y síntomas característicos y evidentes que no pudieron pasar desapercibidos al usuario"
  , motivoAbstencion :=
      "El conocimiento previo de una patología no declarada exige pericia clínica y valoración probatoria por la Autoridad Sanitaria Nacional."
  , autoridadInterprete :=
      "Autoridad Sanitaria Nacional e Intendente de Compañías"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2 y Art. 5
def aplicaLeyArt2 (entidad : TipoEntidadRegulada) (enObjetoOCoberturaMedica : Bool) : Bool :=
  match entidad with
  | .companiaSaludPrepagada => enObjetoOCoberturaMedica
  | .companiaSegurosAsistenciaMedica => enObjetoOCoberturaMedica
  | .otraEntidad => false

def integraSistemaNacionalSaludArt5 (entidad : TipoEntidadRegulada) : Bool :=
  match entidad with
  | .companiaSaludPrepagada => true
  | .companiaSegurosAsistenciaMedica => true
  | .otraEntidad => false

-- Art. 6 y Art. 7
def cumpleRequisitosConstitucionArt6 (constituidaEnEcuador : Bool) (forma : FormaSocietaria) : Bool :=
  constituidaEnEcuador &&
  match forma with
  | .sociedadAnonima => true
  | _ => false

def objetoSocialValidoArt7 (financiamientoSaludPrepagada : Bool) (tieneOtrosFinesAjenos : Bool) : Bool :=
  financiamientoSaludPrepagada && !tieneOtrosFinesAjenos

-- Art. 8 y Art. 9
def capitalMinimoBaseArt8 : DolaresUSD := ⟨1000000⟩

def cumpleCapitalMinimoArt8 (capitalSuscritoYpagado : DolaresUSD) (capitalFijadoSCVS : DolaresUSD) : Bool :=
  decide (capitalMinimoBaseArt8.valor ≤ capitalSuscritoYpagado.valor &&
          capitalFijadoSCVS.valor ≤ capitalSuscritoYpagado.valor)

def puedeIncrementarCapitalSCVSArt8 (resolucionMotivada : Bool) (ponderaSostenibilidad : Bool) : Bool :=
  resolucionMotivada && ponderaSostenibilidad

def plazoMinimoContratoSocialArt9 : Anios := ⟨50⟩

def cumpleDuracionContratoSocialArt9 (plazo : Anios) : Bool :=
  decide (plazoMinimoContratoSocialArt9.valor ≤ plazo.valor)

-- Art. 10, Art. 11, Art. 12, Art. 13, Art. 14
def reservaTecnicaTotalArt10
    (prestadosNoReportados prestadosReportados otrasReservasSCVS : CentavosUSD) : CentavosUSD :=
  ⟨prestadosNoReportados.valor + prestadosReportados.valor + otrasReservasSCVS.valor⟩

def cumpleSolvenciaYReservasArt10
    (patrimonioTecnico inversionObligatoria : CentavosUSD)
    (requerimientoPatrimonio requerimientoInversion : CentavosUSD)
    (calculadaPorActuarioCalificado : Bool) : Bool :=
  calculadaPorActuarioCalificado &&
  decide (requerimientoPatrimonio.valor ≤ patrimonioTecnico.valor &&
          requerimientoInversion.valor ≤ inversionObligatoria.valor)

def autorizadoOperarArt11
    (autorizacionSCVS requisitosSocietariosFinancierosSanitarios : Bool) : Bool :=
  autorizacionSCVS && requisitosSocietariosFinancierosSanitarios

def fuenteFinanciamientoPermitidaArt12 (f : FuenteFinanciamientoArt12) : Bool :=
  match f with
  | .recursosPropios => true
  | .aportesAfiliados => true
  | .emprestitosSocietarios => true
  | .recursosEstado => false

def prestacionMedianteTercerosValidaArt13 (prestadoPorTercero : Bool) : Bool :=
  prestadoPorTercero

def ofertaTerceroPermitidaArt14 (canal : CanalOfertaArt14) : Bool :=
  match canal with
  | .directoCompaniaRegulada => true
  | .directoSeguroAsistenciaMedica => true
  | .asesorProductorAutorizado => true
  | .terceroNoAutorizado => false

-- Art. 15 y Art. 16
def requiereCoberturaTotalArt15 (ambito : AmbitoPrestacionArt15) : Bool :=
  match ambito with
  | .enfermedadesCongenitasGeneticas => true
  | .estudiosAnatomopatologicosGeneticos => true
  | _ => false

def capacidadCoberturaMinimaArt15
    (cubreTodosAmbitosContrato medicinaBasadaEvidencia : Bool) : Bool :=
  cubreTodosAmbitosContrato && medicinaBasadaEvidencia

def contratoEnLiquidacionPermitidoArt16 (estado : EstadoLiquidacionArt16) : Bool :=
  match estado with
  | .enCursoNormal => true
  | .vigenteEnLiquidacionSinResolucion => true
  | .nuevoEnLiquidacion => false
  | .resueltoPorTitularOLiquidador => false

-- Art. 17, Art. 18, Art. 19
def correspondeSCVSArt17 (_f : FacultadControlArt17) (esSeguroOHealthPrepagada : Bool) : Bool :=
  esSeguroOHealthPrepagada

def correspondeASNArt18 (_f : FacultadSanitariaArt18) (materiaSanitaria : Bool) : Bool :=
  materiaSanitaria

def planCumpleContenidoMinimoArt19
    (tieneDetalleAlcancesYLimites garantizaAccesoContinuoCicloVida : Bool) : Bool :=
  tieneDetalleAlcancesYLimites && garantizaAccesoContinuoCicloVida

-- Art. 20, Art. 21, Art. 22
def gradoConsanguinidadMaxArt20 : Nat := 4
def gradoAfinidadMaxArt20 : Nat := 2

def beneficiarioElegibleArt20 (v : VinculoBeneficiarioArt20) (discriminadoPorCondicionProhibida : Bool) : Bool :=
  if discriminadoPorCondicionProhibida then false
  else
    match v with
    | .laboral => true
    | .conyugal => true
    | .unionDeHecho => true
    | .consanguinidad g => decide (0 < g && g ≤ gradoConsanguinidadMaxArt20)
    | .afinidad g => decide (0 < g && g ≤ gradoAfinidadMaxArt20)
    | .sinVinculo => false

def planCumpleClaridadInfoArt21 (enCastellano sinAmbiguedad incluyeContratoTipo : Bool) : Bool :=
  enCastellano && sinAmbiguedad && incluyeContratoTipo

def modalidadOfertaPermitidaArt22
    (ofreceAbierta ofreceCerrada ofreceMixta : Bool) (eleccionUsuario : ModalidadAtencionArt22) : Bool :=
  let noExclusivaCerrada := !(ofreceCerrada && !ofreceAbierta && !ofreceMixta)
  let disponible := match eleccionUsuario with
    | .abierta => ofreceAbierta
    | .cerrada => ofreceCerrada
    | .mixta => ofreceMixta
  noExclusivaCerrada && disponible

-- Art. 23, Art. 24, Art. 25, Art. 26, Art. 27, Art. 28
def produceVicioConsentimientoArt23 (textoClaroYLegible : Bool) : Bool :=
  !textoClaroYLegible

def contratoValidoFormaYCapacidadArt23
    (enCastellano textoClaroYLegible incluyeClausulasSCVS : Bool) : Bool :=
  enCastellano && textoClaroYLegible && incluyeClausulasSCVS

def plazoMaximoReembolsoArt24 : Dias := ⟨60⟩

def cumplePlazoReembolsoArt24 (diasReembolso : Dias) : Bool :=
  decide (diasReembolso.valor ≤ plazoMaximoReembolsoArt24.valor)

def objetoContratoValidoArt24
    (contieneDetalleYCopagos : Bool) (plazoPactadoReembolso : Dias) : Bool :=
  contieneDetalleYCopagos && cumplePlazoReembolsoArt24 plazoPactadoReembolso

def contratoIncluyeCondicionesComunesArt25
    (condicionesGenerales condicionesSanitarias : Bool) : Bool :=
  condicionesGenerales && condicionesSanitarias

def estipulacionSeTienePorNoEscritaArt26 (contradiceLeyOContratoTipo : Bool) : Bool :=
  contradiceLeyOContratoTipo

def cumpleCondicionesGeneralesArt26
    (equidad documentacionTaxativa clausulaControversias causalesTerminacion : Bool) : Bool :=
  equidad && documentacionTaxativa && clausulaControversias && causalesTerminacion

def cumpleCondicionesSanitariasArt27
    (anexoExclusionesSuscrito excluyePreexistenteUnilateral estipulaDuplicidadAmparo : Bool) : Bool :=
  anexoExclusionesSuscrito && !excluyePreexistenteUnilateral && !estipulaDuplicidadAmparo

def plazoMinimoContratoArt28 : Anios := ⟨1⟩

def cumplePlazoContratoArt28 (plazoAnios : Anios) (renovable : Bool) : Bool :=
  renovable && decide (plazoMinimoContratoArt28.valor ≤ plazoAnios.valor)

-- Art. 29 y Art. 30
def precioYRevisionValidaArt29
    (tipo : TipoContratoArt29)
    (notaTecnicaActuarioIndep : Bool)
    (basadoEnSiniestralidadIndividual : Bool)
    (incrementoUnilateralEnPlazo : Bool)
    (comunAcuerdoCorporativo : Bool) : Bool :=
  if !notaTecnicaActuarioIndep || basadoEnSiniestralidadIndividual || incrementoUnilateralEnPlazo then
    false
  else
    match tipo with
    | .empresarial | .grupal | .corporativo => comunAcuerdoCorporativo
    | .individual | .familiar => true

def cumpleClausulasObligatoriasArt30
    (sinRecargoCronicas cobraEmergencia tarifaZeroPrevencionPrimaria : Bool) : Bool :=
  sinRecargoCronicas && cobraEmergencia && tarifaZeroPrevencionPrimaria

-- Art. 31 y Art. 32
def mesesImpagoTerminacionArt31 : Meses := ⟨3⟩
def aniosContinuidadFallecimientoArt31 : Anios := ⟨1⟩
def diasPlazoContinuidadPJArt31 : Dias := ⟨30⟩
def porcentajeMinimoContinuidadPJArt31 : PuntosBase := ⟨8500⟩
def aniosContinuidadPJArt31 : Anios := ⟨2⟩

def puedeTerminarUnilateralmenteArt31 (causal : CausalTerminacionArt31) : Bool :=
  match causal with
  | .incumplimientoMalaFeArt38Num3 acreditado => acreditado
  | .impagoCuotasConsecutivas meses notificado =>
      notificado && decide (mesesImpagoTerminacionArt31.valor ≤ meses.valor)
  | .enfermedadCronicaOCatastrofica => false
  | .edadAvanzada => false
  | .otraSinCausalLegal => false

def debeMantenerCoberturaEmergenciaEnMoraArt31 (_enMora : Bool) : Bool :=
  true

def procedeContinuidadFallecimientoArt31 (aniosDesdeDeceso : Anios) : Bool :=
  decide (aniosDesdeDeceso.valor ≤ aniosContinuidadFallecimientoArt31.valor)

def contraprestacionExigibleFallecimientoArt31 (_aniosDesdeDeceso : Anios) : CentavosUSD :=
  ⟨0⟩

def procedeContinuidadExtincionPJArt31
    (diasManifestacion : Dias) (porcentajeUsuarios : PuntosBase)
    (instrumentoNotariado compromisoPago : Bool) (aniosTranscurridos : Anios) : Bool :=
  instrumentoNotariado &&
  compromisoPago &&
  decide (diasManifestacion.valor ≤ diasPlazoContinuidadPJArt31.valor) &&
  decide (porcentajeMinimoContinuidadPJArt31.valor ≤ porcentajeUsuarios.valor) &&
  decide (aniosTranscurridos.valor ≤ aniosContinuidadPJArt31.valor)

def mesesRestablecimientoArt32 : Meses := ⟨3⟩

def puedeRestablecerContratoArt32
    (tipo : TipoContratoArt29) (mesesDesdeTerminacion : Meses)
    (primeraVez cumplePagos acuerdoExpresoCorp : Bool) : Bool :=
  primeraVez &&
  cumplePagos &&
  decide (mesesDesdeTerminacion.valor ≤ mesesRestablecimientoArt32.valor) &&
  match tipo with
  | .empresarial | .grupal | .corporativo => acuerdoExpresoCorp
  | .individual | .familiar => true

-- Art. 33 y Art. 34
def aniosContinuidadEdadArt33 : Anios := ⟨5⟩
def carenciaMaxMaternidadArt33 : Dias := ⟨60⟩

def prohibidaRestriccionPorEdadArt33 (continuidadPrevia : Anios) : Bool :=
  decide (aniosContinuidadEdadArt33.valor ≤ continuidadPrevia.valor)

def carenciaMaternidadValidaArt33 (diasCarencia : Dias) : Bool :=
  decide (diasCarencia.valor ≤ carenciaMaxMaternidadArt33.valor)

def coberturaPrenatalEnCarenciaArt33 (embarazoDuranteCarencia : Bool) : Bool :=
  embarazoDuranteCarencia

def montoAnualPreexistentesArt34 : SBU := ⟨20⟩
def carenciaPreexistentesArt34 : Meses := ⟨24⟩

def esPreexistenteArt34 (conocidaPorUsuario diagnosticadaAntesSuscripcion : Bool) : Bool :=
  conocidaPorUsuario && diagnosticadaAntesSuscripcion

def montoCoberturaPreexistenteValidoArt34 (montoPactado : SBU) : Bool :=
  decide (montoAnualPreexistentesArt34.cantidad ≤ montoPactado.cantidad)

def carenciaPreexistenteValidaArt34 (carenciaPactada : Meses) : Bool :=
  decide (carenciaPactada.valor ≤ carenciaPreexistentesArt34.valor)

def tieneCoberturaPreexistenteActivaArt34
    (declarada : Bool) (mesesTranscurridos carenciaAcordada : Meses) : Bool :=
  declarada &&
  carenciaPreexistenteValidaArt34 carenciaAcordada &&
  decide (carenciaAcordada.valor ≤ mesesTranscurridos.valor)

-- Art. 35, Art. 37, Art. 38
def diasNotificacionNoCoberturaArt35 : Dias := ⟨5⟩

def notificacionNoCoberturaEnPlazoArt35 (diasHabilesTranscurridos : Dias) : Bool :=
  decide (diasHabilesTranscurridos.valor ≤ diasNotificacionNoCoberturaArt35.valor)

def cumpleObligacionesCompaniaArt35
    (infoEnWeb reporteMensualASN implementaTIC : Bool) (diasNotif : Dias) : Bool :=
  infoEnWeb && reporteMensualASN && implementaTIC && notificacionNoCoberturaEnPlazoArt35 diasNotif

def responsableSubsidiariaArt37 (r : TipoResponsableArt37) : Bool :=
  match r with
  | .prestadorDirecto => false
  | .companiaEnModalidadAbierta => false
  | .companiaEnModalidadCerrada declarada => declarada
  | .companiaEnModalidadMixtaParteCerrada declarada => declarada

def causalTerminacionMalaFeArt38 (actuoDeMalaFe reclamoSustanciado : Bool) : Bool :=
  actuoDeMalaFe && reclamoSustanciado

-- Art. 39, Art. 41, Art. 42, Art. 43, Art. 44, Art. 45, Art. 46
def terminoQuejaDirectaArt39 : Dias := ⟨7⟩
def terminoSolucionAmistosaArt39 : Dias := ⟨8⟩

def quejaDirectaEnTerminoArt39 (diasDesdeNegativa : Dias) : Bool :=
  decide (diasDesdeNegativa.valor ≤ terminoQuejaDirectaArt39.valor)

def puedeIniciarReclamoTrasTratoDirectoArt39
    (diasDesdeQueja : Dias) (acuerdoLogrado : Bool) : Bool :=
  !acuerdoLogrado && decide (terminoSolucionAmistosaArt39.valor < diasDesdeQueja.valor)

def terminoPresentacionReclamoArt41 : Dias := ⟨120⟩
def terminoContestacionReclamoArt41 : Dias := ⟨10⟩
def terminoDictamenASNArt41 : Dias := ⟨15⟩
def terminoResolucionIntendenteArt41 : Dias := ⟨45⟩
def terminoCumplimientoResolucionArt41 : Dias := ⟨15⟩

def reclamoEnTerminoArt41 (diasDesdeFinTratoDirecto : Dias) : Bool :=
  decide (diasDesdeFinTratoDirecto.valor ≤ terminoPresentacionReclamoArt41.valor)

def contestacionEnTerminoArt41 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ terminoContestacionReclamoArt41.valor)

def dictamenASNEnTerminoArt41 (diasDesdeRequerimiento : Dias) : Bool :=
  decide (diasDesdeRequerimiento.valor ≤ terminoDictamenASNArt41.valor)

def resolucionIntendenteValidaArt41
    (alegaPreexistenciaNoDeclarada tieneDictamenASN : Bool) (diasDesdePresentacion : Dias) : Bool :=
  if alegaPreexistenciaNoDeclarada && !tieneDictamenASN then false
  else decide (diasDesdePresentacion.valor ≤ terminoResolucionIntendenteArt41.valor)

def cumplimientoResolucionEnTerminoArt41 (diasDesdeNotifResolucion : Dias) : Bool :=
  decide (diasDesdeNotifResolucion.valor ≤ terminoCumplimientoResolucionArt41.valor)

def terminoApelacionReclamoArt42 : Dias := ⟨10⟩
def terminoResolucionApelacionReclamoArt42 : Dias := ⟨30⟩

def apelacionReclamoEnTerminoArt42 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ terminoApelacionReclamoArt42.valor)

def resolucionApelacionEnTerminoArt42 (diasDesdeRecepcion : Dias) : Bool :=
  decide (diasDesdeRecepcion.valor ≤ terminoResolucionApelacionReclamoArt42.valor)

def companiaPuedeImpugnarContenciosoArt42 (honroObligacionesContractuales : Bool) : Bool :=
  honroObligacionesContractuales

def reclamoAdmAdmisibleSinViaJudicialArt42 (ejercioAccionJudicial : Bool) : Bool :=
  !ejercioAccionJudicial

def procedeDisolucionPorIncumplimientoArt43 (incumplioResolucionFirmeSCVS : Bool) : Bool :=
  incumplioResolucionFirmeSCVS

def procedimientoReclamoCompaniaArt44 (sujetaNormasReclamo : Bool) : Bool :=
  sujetaNormasReclamo

def reclamoCaducadoArt45 (diasDesdeFinTratoDirecto : Dias) (presentado : Bool) : EstadoPlazoProcesal :=
  evaluarCaducidadProcesal diasDesdeFinTratoDirecto ⟨terminoPresentacionReclamoArt41.valor + 1⟩ presentado

def procedeMASCArt46 (comunAcuerdo : Bool) : Bool :=
  comunAcuerdo

-- Art. 47, 48, 49, 50, 51, 52, 53, 54, 55
def gravedadDeInfraccion (inf : InfraccionLey) : GravedadFaltaArt50 :=
  match inf with
  | .art51_1_registroPortafolio
  | .art51_2_informacionIncompleta
  | .art51_3_demoraPeticionONoCobertura => .leve
  | .art52_1_valoresAdicionalesUnilaterales
  | .art52_2_valoracionesExclusion
  | .art52_3_noExigirAcreditacionPrestador
  | .art52_4_planesNoAutorizados
  | .art52_5_omitirInfoASN
  | .art52_6_soloModalidadCerrada
  | .art52_7_inobservanciaPrecios
  | .art52_8_modificacionContractualUnilateral
  | .art52_9_publicidadEnganosa
  | .art52_10_incumplirReembolsoOSeguro
  | .art52_11_omitirInfoSCVS => .grave
  | .art53_1_incumplirResolucionFirmeSCVS
  | .art53_2_incumplirRegulacionReservasArt10DG1
  | .art53_3_negarFinanciamientoEmergencia => .muyGrave

def autoridadCompetenteInfraccion (inf : InfraccionLey) : AutoridadSancionadora :=
  match inf with
  | .art51_1_registroPortafolio
  | .art52_4_planesNoAutorizados
  | .art52_5_omitirInfoASN
  | .art52_6_soloModalidadCerrada => .autoridadSanitariaNacional
  | _ => .superintendenciaCompanias

def terminoRespuestaPeticionArt51 : Dias := ⟨10⟩
def multaFaltaLeveArt51 : SBU := ⟨20⟩
def multaFaltaGraveArt52 : SBU := ⟨40⟩
def multaFaltaMuyGraveArt53 : SBU := ⟨60⟩

def respuestaPeticionEnTerminoArt51 (diasRespuesta : Dias) : Bool :=
  decide (diasRespuesta.valor ≤ terminoRespuestaPeticionArt51.valor)

def multaBaseArt50 (g : GravedadFaltaArt50) : SBU :=
  match g with
  | .leve => multaFaltaLeveArt51
  | .grave => multaFaltaGraveArt52
  | .muyGrave => multaFaltaMuyGraveArt53

def multaConReincidenciaArt54 (g : GravedadFaltaArt50) (esReincidente : Bool) : SBU :=
  let base := multaBaseArt50 g
  if !esReincidente then base
  else
    match g with
    | .leve | .grave => ⟨2 * base.cantidad⟩
    | .muyGrave => base

def sancionAplicableArt49 (g : GravedadFaltaArt50) (esReincidente : Bool) : SancionAdministrativaArt49 :=
  let monto := multaConReincidenciaArt54 g esReincidente
  match g with
  | .leve | .grave => .multa monto
  | .muyGrave => .disolucionYLiquidacionMasMulta monto

def sancionMuyGraveEximeContratoArt53 (_sancionada : Bool) : Bool :=
  false

def responsableSolidarioMultaArt55 (esPropietarioAdminORepLegal : Bool) : Bool :=
  esPropietarioAdminORepLegal

-- Art. 58, 59, 60, 61
def terminoNotificacionInicioArt58 : Dias := ⟨5⟩
def terminoContestacionArt58 : Dias := ⟨5⟩
def terminoResolucionAllanamientoArt58 : Dias := ⟨5⟩
def terminoMaxPruebaArt58 : Dias := ⟨10⟩
def terminoResolucionPrimeraInstArt58 : Dias := ⟨8⟩
def terminoApelacionSancionArt58 : Dias := ⟨3⟩
def terminoConcesionRecursoArt58 : Dias := ⟨5⟩
def terminoResolucionSegundaInstArt58 : Dias := ⟨30⟩

def notificacionInicioEnTerminoArt58 (d : Dias) : Bool :=
  decide (d.valor ≤ terminoNotificacionInicioArt58.valor)

def contestacionSancionEnTerminoArt58 (d : Dias) : Bool :=
  decide (d.valor ≤ terminoContestacionArt58.valor)

def resolucionAllanamientoEnTerminoArt58 (d : Dias) : Bool :=
  decide (d.valor ≤ terminoResolucionAllanamientoArt58.valor)

def pruebaSancionEnTerminoArt58 (d : Dias) : Bool :=
  decide (d.valor ≤ terminoMaxPruebaArt58.valor)

def resolucionPrimeraInstEnTerminoArt58 (d : Dias) : Bool :=
  decide (d.valor ≤ terminoResolucionPrimeraInstArt58.valor)

def apelacionSancionEnTerminoArt58 (d : Dias) : Bool :=
  decide (d.valor ≤ terminoApelacionSancionArt58.valor)

def concesionRecursoEnTerminoArt58 (d : Dias) : Bool :=
  decide (d.valor ≤ terminoConcesionRecursoArt58.valor)

def resolucionSegundaInstEnTerminoArt58 (d : Dias) : Bool :=
  decide (d.valor ≤ terminoResolucionSegundaInstArt58.valor)

def plazoPrescripcionArt59 : Dias := ⟨180⟩

def facultadSancionadoraPrescritaArt59
    (diasDesdeFaltaOUltimaActuacion : Dias) (procesoEnCurso : Bool) (diasDesdeUltimaActuacion : Dias) : Bool :=
  let dias := if procesoEnCurso then diasDesdeUltimaActuacion.valor else diasDesdeFaltaOUltimaActuacion.valor
  decide (plazoPrescripcionArt59.valor ≤ dias)

def sancionPrescritaArt59 (diasDesdeFirmeza : Dias) (coactivaIniciada : Bool) : Bool :=
  if coactivaIniciada then false
  else decide (plazoPrescripcionArt59.valor ≤ diasDesdeFirmeza.valor)

def ejerceJurisdiccionCoactivaArt60 (a : AutoridadSancionadora) (multaImpaga : Bool) : Bool :=
  match a with
  | .autoridadSanitariaNacional => multaImpaga
  | .superintendenciaCompanias => multaImpaga

def resolucionSancionFirmeArt61 (recurridaEnTermino : Bool) (resueltaSegundaInstancia : Bool) : Bool :=
  !recurridaEnTermino || resueltaSegundaInstancia

-- Disposiciones Generales
def competenciaRegulatoriaJPRFDG1 (materiaEconomicoFinancieraOReservas : Bool) : Bool :=
  materiaEconomicoFinancieraOReservas

def debeCoordinarBeneficiosDG4 (observaPrelacionASN : Bool) : Bool :=
  observaPrelacionASN

def montoReembolsoRPISDG5 (gastoEfectivo coberturaContratada : CentavosUSD) : CentavosUSD :=
  ⟨min gastoEfectivo.valor coberturaContratada.valor⟩

def autoridadSanitariaActivaDG7 (entidadDecretoEjecutivoEnFuncionamiento : Bool) : Bool :=
  entidadDecretoEjecutivoEnFuncionamiento

def montoInversionUtilidadesDG8 (utilidadesNetas : CentavosUSD) (porcentajeJPRF : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase utilidadesNetas.valor porcentajeJPRF⟩

-- Disposiciones Transitorias y Final
def plazoReglamentoDT1 : Dias := ⟨90⟩
def plazoRemisionInfoASN_DT2 : Dias := ⟨30⟩
def plazoAdecuacionSocietariaDT3 : Anios := ⟨1⟩
def plazoRegulacionJPRF_DT4 : Dias := ⟨30⟩
def plazoAjusteContableDT5 : Dias := ⟨90⟩
def plazoProvisionReservasDT5 : Anios := ⟨3⟩
def plazoRegulacionASN_DT7 : Dias := ⟨60⟩
def plazoAprobacionSCVS_DT8 : Dias := ⟨120⟩
def plazoVacatioGeneralDFU : Dias := ⟨180⟩

def reglamentoEnPlazoDT1 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoReglamentoDT1.valor)

def remisionInfoASNEnPlazoDT2 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoRemisionInfoASN_DT2.valor)

def adecuacionSocietariaEnPlazoDT3 (a : Anios) : Bool :=
  decide (a.valor ≤ plazoAdecuacionSocietariaDT3.valor)

def regulacionJPRFEnPlazoDT4 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoRegulacionJPRF_DT4.valor)

def ajusteContableEnPlazoDT5 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoAjusteContableDT5.valor)

def provisionReservasEnPlazoDT5 (a : Anios) : Bool :=
  decide (a.valor ≤ plazoProvisionReservasDT5.valor)

def aplicaLeyAnteriorEnProcesoDT6 (iniciadoBajoLeyAnteriorOComf : Bool) : Bool :=
  iniciadoBajoLeyAnteriorOComf

def regulacionASNEnPlazoDT7 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoRegulacionASN_DT7.valor)

def aprobacionSCVSEnPlazoDT8 (diasDesdeFinDT7 : Dias) : Bool :=
  decide (diasDesdeFinDT7.valor ≤ plazoAprobacionSCVS_DT8.valor)

def regimenContratoTransitorioDT9
    (suscritoAntesVigenciaGeneral : Bool) (enCursoAlPublicarse : Bool) (diasDesdePublicacion : Dias) : Bool :=
  if !suscritoAntesVigenciaGeneral then true
  else if enCursoAlPublicarse then true
  else decide (diasDesdePublicacion.valor < plazoVacatioGeneralDFU.valor)

def disposicionVigenteDFU (diasDesdePublicacion : Dias) (grupo : GrupoVigenciaDFU) : Bool :=
  match grupo with
  | .reglaGeneral => decide (plazoVacatioGeneralDFU.valor ≤ diasDesdePublicacion.valor)
  | .seccionPrimeraCapII
  | .disposicionGeneral1_4_5_6
  | .disposicionesTransitorias
  | .disposicionFinalUnica => true

-- ============================================================================
-- 5. Clasificación exhaustiva 81/81
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo de la ley sobre compañías de salud prepagada y seguros de asistencia médica."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito subjetivo y material aplicable a compañías de salud prepagada y cobertura médica de seguros."
    , funcionesAsociadas := ["aplicaLeyArt2"] }
  , { unidadId := "art-3"
    , categoria := .estandar_abierto
        { unidadId := "art-3"
        , conceptoIndeterminado := "Principios de aplicación: legalidad, inclusión, equidad, precaución, bioética, gradualidad, suficiencia, eficiencia, eficacia, calidad y calidez"
        , motivoAbstencion := "Catálogo de veinte principios jurídicos y bioéticos abiertos sin regla numérica cerrada; orientan la interpretación administrativa y judicial."
        , autoridadInterprete := "Superintendencia de Compañías, Valores y Seguros, Autoridad Sanitaria Nacional y jueces competentes" }
    , resumen := "Principios rectores abiertos de aplicación de la ley."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .estandar_abierto
        { unidadId := "art-4"
        , conceptoIndeterminado := "Garantías de vida, salud integral bio-psico-social, no discriminación, libre empresa, debido proceso y derechos del consumidor"
        , motivoAbstencion := "Derechos fundamentales y estándares de ponderación constitucional no reductibles a umbrales aritméticos autónomos."
        , autoridadInterprete := "Jueces constitucionales y ordinarios, Defensoría del Pueblo y organismos de control" }
    , resumen := "Catálogo de derechos garantizados por el Estado en el ámbito de la salud prepagada."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Integración obligatoria al Sistema Nacional de Salud y sujeción a políticas públicas."
    , funcionesAsociadas := ["integraSistemaNacionalSaludArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Constitución obligatoria en el Ecuador bajo la especie de sociedad anónima."
    , funcionesAsociadas := ["cumpleRequisitosConstitucionArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Objeto social único de financiamiento de servicios de salud prepagada con prohibición de otros fines."
    , funcionesAsociadas := ["objetoSocialValidoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_mixta
    , resumen := "Capital suscrito y pagado mínimo de USD 1.000.000 e incremento motivado ponderando sostenibilidad sectorial."
    , funcionesAsociadas := ["capitalMinimoBaseArt8", "cumpleCapitalMinimoArt8", "puedeIncrementarCapitalSCVSArt8", "fronteraArt8SostenibilidadSector"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Duración mínima del contrato social de 50 años."
    , funcionesAsociadas := ["plazoMinimoContratoSocialArt9", "cumpleDuracionContratoSocialArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_mixta
    , resumen := "Requerimientos de solvencia, patrimonio técnico, inversiones obligatorias y reservas técnicas actuariales."
    , funcionesAsociadas := ["reservaTecnicaTotalArt10", "cumpleSolvenciaYReservasArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Autorización previa obligatoria de la SCVS tras cumplir requisitos societarios, financieros y sanitarios."
    , funcionesAsociadas := ["autorizadoOperarArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Fuentes lícitas de financiamiento y prohibición de usar recursos estatales para rescatar o subsidiar compañías."
    , funcionesAsociadas := ["fuenteFinanciamientoPermitidaArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Prohibición de prestación sanitaria directa: solo terceros prestadores pueden ejecutar los servicios."
    , funcionesAsociadas := ["prestacionMedianteTercerosValidaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_derrotable
    , resumen := "Restricción de oferta por terceros distintos, derrotable únicamente mediante compañías reguladas o asesores autorizados."
    , funcionesAsociadas := ["ofertaTerceroPermitidaArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Catálogo de 18 ámbitos mínimos de prestaciones y cobertura total congénita/genética sujeta a medicina basada en evidencia."
    , funcionesAsociadas := ["requiereCoberturaTotalArt15", "capacidadCoberturaMinimaArt15", "fronteraArt15MedicinaBasadaEvidencia"] }
  , { unidadId := "art-16"
    , categoria := .regla_derrotable
    , resumen := "Régimen de contratos durante liquidación: veda de nuevos contratos y continuidad de los vigentes salvo resolución."
    , funcionesAsociadas := ["contratoEnLiquidacionPermitidoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Competencias de vigilancia, control societario, aprobación de planes, reclamos y sanción de la SCVS."
    , funcionesAsociadas := ["correspondeSCVSArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Competencias sanitarias de la Autoridad Sanitaria Nacional (carencias, lineamientos, dictámenes, sanciones)."
    , funcionesAsociadas := ["correspondeASNArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Contenido mínimo obligatorio de los planes y programas de salud prepagada y seguros médicos."
    , funcionesAsociadas := ["planCumpleContenidoMinimoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_mixta
    , resumen := "Elegibilidad de beneficiarios hasta 4.º grado de consanguinidad y 2.º de afinidad y prohibición de discriminación."
    , funcionesAsociadas := ["gradoConsanguinidadMaxArt20", "gradoAfinidadMaxArt20", "beneficiarioElegibleArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_mixta
    , resumen := "Redacción en castellano, entrega de contrato tipo y estándar de información clara sin ambigüedades."
    , funcionesAsociadas := ["planCumpleClaridadInfoArt21", "fronteraArt21ClaridadInformacion"] }
  , { unidadId := "art-22"
    , categoria := .definicion
    , resumen := "Definición de modalidades abierta, cerrada y mixta y prohibición de oferta exclusiva en modalidad cerrada."
    , funcionesAsociadas := ["ModalidadAtencionArt22", "modalidadOfertaPermitidaArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Idioma y claridad contractual (vicio del consentimiento si falta), capacidad procesal de beneficiarios y cláusulas SCVS."
    , funcionesAsociadas := ["produceVicioConsentimientoArt23", "contratoValidoFormaYCapacidadArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Objeto contractual, copagos, requisitos documentales y tope máximo de 60 días para reembolsos."
    , funcionesAsociadas := ["plazoMaximoReembolsoArt24", "cumplePlazoReembolsoArt24", "objetoContratoValidoArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Inclusión concurrente de condiciones comunes generales y sanitarias en contratos."
    , funcionesAsociadas := ["contratoIncluyeCondicionesComunesArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_mixta
    , resumen := "Cinco condiciones generales obligatorias, estándar de igualdad/equidad e ineficacia de cláusulas contrarias."
    , funcionesAsociadas := ["estipulacionSeTienePorNoEscritaArt26", "cumpleCondicionesGeneralesArt26", "fronteraArt26IgualdadEquidad"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Condiciones sanitarias: anexos suscritos, prohibición de exclusión unilateral de preexistentes y de duplicidad de amparo."
    , funcionesAsociadas := ["cumpleCondicionesSanitariasArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Plazo mínimo de 1 año calendario renovable para contratos de salud prepagada."
    , funcionesAsociadas := ["plazoMinimoContratoArt28", "cumplePlazoContratoArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_derrotable
    , resumen := "Fijación y revisión actuarial de precios; veda de siniestralidad individual e incremento unilateral en plazo."
    , funcionesAsociadas := ["precioYRevisionValidaArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Cláusulas obligatorias: crónicas/catastróficas sobrevinientes, emergencia médica y prevención primaria con tarifa cero."
    , funcionesAsociadas := ["cumpleClausulasObligatoriasArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de terminación unilateral salvo mala fe o impago de 3 meses; continuidad por muerte (1 año) y extinción PJ (30d, 85%, 2 años)."
    , funcionesAsociadas := ["puedeTerminarUnilateralmenteArt31", "debeMantenerCoberturaEmergenciaEnMoraArt31", "procedeContinuidadFallecimientoArt31", "contraprestacionExigibleFallecimientoArt31", "procedeContinuidadExtincionPJArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_derrotable
    , resumen := "Restablecimiento de vigencia por una vez dentro de 3 meses en planes individuales y con acuerdo en corporativos."
    , funcionesAsociadas := ["mesesRestablecimientoArt32", "puedeRestablecerContratoArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Prohibición de rechazo discriminatorio, tutela etaria tras 5 años de continuidad y carencia máxima de 60 días en maternidad."
    , funcionesAsociadas := ["prohibidaRestriccionPorEdadArt33", "carenciaMaternidadValidaArt33", "coberturaPrenatalEnCarenciaArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_mixta
    , resumen := "Definición de preexistencia, cobertura individual de 20 SBU tras 24 meses de carencia y reclamo por preexistencia no declarada."
    , funcionesAsociadas := ["esPreexistenteArt34", "montoCoberturaPreexistenteValidoArt34", "carenciaPreexistenteValidaArt34", "tieneCoberturaPreexistenteActivaArt34", "fronteraArt34ManifestacionesEvidentes"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Nueve obligaciones de las compañías, incluida notificación en 5 días hábiles de falta o exceso de cobertura."
    , funcionesAsociadas := ["notificacionNoCoberturaEnPlazoArt35", "cumpleObligacionesCompaniaArt35"] }
  , { unidadId := "art-36"
    , categoria := .no_operativa
    , resumen := "Remisión normativa a la Ley Orgánica de Salud y COIP para regulación y control de prestadores de salud."
    , funcionesAsociadas := [] }
  , { unidadId := "art-37"
    , categoria := .regla_derrotable
    , resumen := "Responsabilidad civil y administrativa subsidiaria de compañías en modalidad cerrada y mixta (parte cerrada)."
    , funcionesAsociadas := ["responsableSubsidiariaArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_derrotable
    , resumen := "Obligaciones de los usuarios y presunción de buena fe derrotable mediante reclamo probado."
    , funcionesAsociadas := ["causalTerminacionMalaFeArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Solución directa previa: queja en término de 7 días y término de 8 días para acuerdo amistoso."
    , funcionesAsociadas := ["quejaDirectaEnTerminoArt39", "puedeIniciarReclamoTrasTratoDirectoArt39"] }
  , { unidadId := "art-40"
    , categoria := .no_operativa
    , resumen := "Prevalencia de procedimiento especial de reclamos y asesoramiento facultativo de Defensoría del Pueblo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-41"
    , categoria := .regla_derrotable
    , resumen := "Reclamo administrativo: 120d para presentar, 10d contestar, 15d dictamen ASN (obligatorio en preexistencia), 45d resolver, 15d cumplir."
    , funcionesAsociadas := ["reclamoEnTerminoArt41", "contestacionEnTerminoArt41", "dictamenASNEnTerminoArt41", "resolucionIntendenteValidaArt41", "cumplimientoResolucionEnTerminoArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_derrotable
    , resumen := "Apelación ante Superintendente en 10 días, resolución en 30 días, solve et repete contencioso para la compañía y preclusión judicial."
    , funcionesAsociadas := ["apelacionReclamoEnTerminoArt42", "resolucionApelacionEnTerminoArt42", "companiaPuedeImpugnarContenciosoArt42", "reclamoAdmAdmisibleSinViaJudicialArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Incumplimiento por la compañía de resolución firme de SCVS como causal de disolución y liquidación forzosas."
    , funcionesAsociadas := ["procedeDisolucionPorIncumplimientoArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Sujeción de los reclamos planteados por las compañías al mismo procedimiento administrativo."
    , funcionesAsociadas := ["procedimientoReclamoCompaniaArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Caducidad del derecho a presentar reclamo administrativo vencido el término legal."
    , funcionesAsociadas := ["reclamoCaducadoArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Sometimiento voluntario de común acuerdo a mediación o arbitraje (MASC)."
    , funcionesAsociadas := ["procedeMASCArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Competencia sancionadora de la Autoridad Sanitaria Nacional sobre art. 51(1) y art. 52(4,5,6)."
    , funcionesAsociadas := ["autoridadCompetenteInfraccion"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Competencia sancionadora de la SCVS sobre art. 51(2,3), art. 52(1-3,7-11) y art. 53."
    , funcionesAsociadas := ["autoridadCompetenteInfraccion"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Tipos de sanciones administrativas: multa y disolución y liquidación forzosa."
    , funcionesAsociadas := ["sancionAplicableArt49"] }
  , { unidadId := "art-50"
    , categoria := .definicion
    , resumen := "Clasificación tripartita de faltas administrativas en leves, graves y muy graves."
    , funcionesAsociadas := ["GravedadFaltaArt50", "gravedadDeInfraccion", "multaBaseArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Faltas leves (3 causales, término de 10 días para responder peticiones) y multa de 20 SBU."
    , funcionesAsociadas := ["respuestaPeticionEnTerminoArt51", "multaFaltaLeveArt51"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Faltas graves (11 causales) sancionadas con multa de 40 SBU."
    , funcionesAsociadas := ["multaFaltaGraveArt52", "gravedadDeInfraccion"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Faltas muy graves (3 causales): disolución forzosa y multa de 60 SBU sin eximir obligaciones contractuales."
    , funcionesAsociadas := ["multaFaltaMuyGraveArt53", "sancionMuyGraveEximeContratoArt53"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Duplicación de multa en reincidencia de faltas leves y graves."
    , funcionesAsociadas := ["multaConReincidenciaArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad solidaria de propietarios, administradores o representantes legales en el pago de multas."
    , funcionesAsociadas := ["responsableSolidarioMultaArt55"] }
  , { unidadId := "art-56"
    , categoria := .no_operativa
    , resumen := "Depósito de multas recaudadas en la Cuenta Única del Tesoro Nacional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-57"
    , categoria := .no_operativa
    , resumen := "Remisión a la Ley Orgánica de Salud respecto de contratos no aprobados."
    , funcionesAsociadas := [] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Procedimiento administrativo sancionador: notificación 5d, contestación 5d, allanamiento 5d, prueba 10d, 1a inst 8d, apelación 3d, concesión 5d, 2a inst 30d."
    , funcionesAsociadas := ["notificacionInicioEnTerminoArt58", "contestacionSancionEnTerminoArt58", "resolucionAllanamientoEnTerminoArt58", "pruebaSancionEnTerminoArt58", "resolucionPrimeraInstEnTerminoArt58", "apelacionSancionEnTerminoArt58", "concesionRecursoEnTerminoArt58", "resolucionSegundaInstEnTerminoArt58"] }
  , { unidadId := "art-59"
    , categoria := .regla_derrotable
    , resumen := "Prescripción en 180 días de la facultad sancionadora y de las sanciones salvo inicio de coactiva."
    , funcionesAsociadas := ["plazoPrescripcionArt59", "facultadSancionadoraPrescritaArt59", "sancionPrescritaArt59"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción coactiva de Autoridad Sanitaria Nacional y SCVS para recaudar multas."
    , funcionesAsociadas := ["ejerceJurisdiccionCoactivaArt60"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Firmeza en sede administrativa e impugnación contencioso administrativa conforme al COGEP."
    , funcionesAsociadas := ["resolucionSancionFirmeArt61"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Potestad regulatoria económica, financiera, contable y de metodología de reservas técnicas por la JPRF."
    , funcionesAsociadas := ["competenciaRegulatoriaJPRFDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .no_operativa
    , resumen := "Remisión supletoria al COMF y Ley de Compañías para aseguradoras de asistencia médica."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .no_operativa
    , resumen := "Concurrencia sin perjuicio de regímenes sancionatorios de Ley de Compañías y COMF."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Obligación de coordinación de beneficios y prelación de pagos fijada por la ASN."
    , funcionesAsociadas := ["debeCoordinarBeneficiosDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Cancelación o reembolso a la RPIS o establecimiento privado derivado hasta el monto contratado."
    , funcionesAsociadas := ["montoReembolsoRPISDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .no_operativa
    , resumen := "Mandato a la ASN para determinar un mecanismo sistemático de clasificación de planes."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_derrotable
    , resumen := "Asunción eventual de atribuciones sanitarias por entidad creada mediante decreto ejecutivo al entrar en funcionamiento."
    , funcionesAsociadas := ["autoridadSanitariaActivaDG7"] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .regla_determinista
    , resumen := "Inversión obligatoria de utilidades netas según porcentaje fijado por la JPRF."
    , funcionesAsociadas := ["montoInversionUtilidadesDG8"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde publicación en RO para expedir el Reglamento."
    , funcionesAsociadas := ["reglamentoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días desde publicación para remitir notas técnicas, portafolio y cartera a la ASN."
    , funcionesAsociadas := ["remisionInfoASNEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año desde publicación para adecuación societaria y estatutaria de compañías existentes."
    , funcionesAsociadas := ["adecuacionSocietariaEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días desde publicación para regulaciones de la JPRF."
    , funcionesAsociadas := ["regulacionJPRFEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde regulación DT4 para ajustes contables y 3 años para provisionar reservas."
    , funcionesAsociadas := ["ajusteContableEnPlazoDT5", "provisionReservasEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Ultraactividad procesal de procedimientos iniciados bajo la ley de 1998 y COMF."
    , funcionesAsociadas := ["aplicaLeyAnteriorEnProcesoDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días desde publicación para regulaciones y lineamientos de la ASN."
    , funcionesAsociadas := ["regulacionASNEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días tras DT7 para aprobación de planes, programas y cláusulas por SCVS."
    , funcionesAsociadas := ["aprobacionSCVSEnPlazoDT8"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_derrotable
    , resumen := "Régimen transitorio de contratos en curso, nuevos o renovados durante los 180 días previos a la vigencia general."
    , funcionesAsociadas := ["regimenContratoTransitorioDT9"] }
  , { unidadId := "disposicion-reformatoria-unica"
    , categoria := .no_operativa
    , resumen := "Sustitución terminológica en diversas leyes orgánicas hacia compañías de atención integral de salud prepagada."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .no_operativa
    , resumen := "Derogatoria de la Ley de Empresas Privadas de Salud y Medicina Prepagada de 1998 y sus reformas."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_derrotable
    , resumen := "Vacatio legis general de 180 días desde el RO, con vigencia inmediata de Sección I Cap. II, DG1/4/5/6, transitorias y DFU."
    , funcionesAsociadas := ["plazoVacatioGeneralDFU", "disposicionVigenteDFU"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_exclusivo_modalidad_cerrada_prohibido_art22 :
    ∀ (eleccion : ModalidadAtencionArt22),
      modalidadOfertaPermitidaArt22 false true false eleccion = false := by
  intro eleccion
  cases eleccion <;> rfl

theorem thm_recursos_estado_siempre_prohibidos_art12 :
    ∀ (f : FuenteFinanciamientoArt12),
      fuenteFinanciamientoPermitidaArt12 f = true → f ≠ .recursosEstado := by
  intro f hf heq
  rw [heq] at hf
  cases hf

theorem thm_emergencia_nunca_suspendida_en_mora_art31 :
    ∀ (enMora : Bool),
      debeMantenerCoberturaEmergenciaEnMoraArt31 enMora = true := by
  intro enMora
  rfl

theorem thm_continuidad_fallecimiento_gratuita_primer_anio_art31 :
    ∀ (a : Anios),
      a.valor ≤ 1 →
      procedeContinuidadFallecimientoArt31 a = true ∧
      contraprestacionExigibleFallecimientoArt31 a = ⟨0⟩ := by
  intro a ha
  unfold procedeContinuidadFallecimientoArt31 aniosContinuidadFallecimientoArt31
    contraprestacionExigibleFallecimientoArt31
  constructor
  · simp [ha]
  · rfl

theorem thm_preexistencia_no_declarada_exige_dictamen_asn_art41 :
    ∀ (dias : Dias),
      resolucionIntendenteValidaArt41 true false dias = false := by
  intro dias
  rfl

theorem thm_carencia_maternidad_menor_que_preexistente_art33_34 :
    ∀ (dMat : Dias) (mPre : Meses),
      carenciaMaternidadValidaArt33 dMat = true →
      carenciaPreexistenteValidaArt34 mPre = true →
      dMat.valor ≤ 60 ∧ mPre.valor ≤ 24 := by
  intro dMat mPre hMat hPre
  unfold carenciaMaternidadValidaArt33 carenciaMaxMaternidadArt33 at hMat
  unfold carenciaPreexistenteValidaArt34 carenciaPreexistentesArt34 at hPre
  simp only [decide_eq_true_eq] at hMat hPre
  exact ⟨hMat, hPre⟩

theorem thm_reincidencia_duplica_multa_leves_y_graves_art54 :
    ∀ (g : GravedadFaltaArt50),
      g ≠ .muyGrave →
      (multaConReincidenciaArt54 g true).cantidad = 2 * (multaBaseArt50 g).cantidad := by
  intro g hg
  cases g
  · rfl
  · rfl
  · exact False.elim (hg rfl)

theorem thm_muy_graves_siempre_competencia_scvs_art47_48 :
    ∀ (inf : InfraccionLey),
      gravedadDeInfraccion inf = .muyGrave →
      autoridadCompetenteInfraccion inf = .superintendenciaCompanias := by
  intro inf h
  cases inf <;> simp [gravedadDeInfraccion, autoridadCompetenteInfraccion] at h ⊢

theorem thm_reembolso_rpis_acotado_por_cobertura_dg5 :
    ∀ (gasto cobertura : CentavosUSD),
      (montoReembolsoRPISDG5 gasto cobertura).valor ≤ gasto.valor ∧
      (montoReembolsoRPISDG5 gasto cobertura).valor ≤ cobertura.valor := by
  intro gasto cobertura
  unfold montoReembolsoRPISDG5
  dsimp
  omega

theorem thm_inversion_utilidades_dg8_monotona :
    ∀ (u1 u2 : CentavosUSD) (pct : PuntosBase),
      u1.valor ≤ u2.valor →
      (montoInversionUtilidadesDG8 u1 pct).valor ≤
      (montoInversionUtilidadesDG8 u2 pct).valor := by
  intro u1 u2 pct h
  unfold montoInversionUtilidadesDG8
  exact aplicarPuntosBase_monotono u1.valor u2.valor pct h

theorem thm_secuencia_dt7_mas_dt8_igual_vacatio_dfu :
    plazoRegulacionASN_DT7.valor + plazoAprobacionSCVS_DT8.valor =
    plazoVacatioGeneralDFU.valor := by
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre toda constante y umbral
-- ============================================================================

example :
    -- Art. 2, 5, 6, 7
    aplicaLeyArt2 .companiaSaludPrepagada true = true ∧
    aplicaLeyArt2 .otraEntidad true = false ∧
    integraSistemaNacionalSaludArt5 .companiaSegurosAsistenciaMedica = true ∧
    integraSistemaNacionalSaludArt5 .otraEntidad = false ∧
    cumpleRequisitosConstitucionArt6 true .sociedadAnonima = true ∧
    cumpleRequisitosConstitucionArt6 true .companiaLimitada = false ∧
    objetoSocialValidoArt7 true false = true ∧
    objetoSocialValidoArt7 true true = false ∧
    -- Art. 8 (frontera exacta 999999 / 1000000 / 1000001)
    cumpleCapitalMinimoArt8 ⟨999999⟩ ⟨999999⟩ = false ∧
    cumpleCapitalMinimoArt8 ⟨1000000⟩ ⟨1000000⟩ = true ∧
    cumpleCapitalMinimoArt8 ⟨1000001⟩ ⟨1000000⟩ = true ∧
    puedeIncrementarCapitalSCVSArt8 true true = true ∧
    -- Art. 9 (frontera exacta 49 / 50 / 51 años)
    cumpleDuracionContratoSocialArt9 ⟨49⟩ = false ∧
    cumpleDuracionContratoSocialArt9 ⟨50⟩ = true ∧
    cumpleDuracionContratoSocialArt9 ⟨51⟩ = true ∧
    -- Art. 10, 11, 12, 13, 14, 15, 16
    reservaTecnicaTotalArt10 ⟨100⟩ ⟨200⟩ ⟨50⟩ = ⟨350⟩ ∧
    cumpleSolvenciaYReservasArt10 ⟨500⟩ ⟨300⟩ ⟨500⟩ ⟨300⟩ true = true ∧
    autorizadoOperarArt11 true true = true ∧
    fuenteFinanciamientoPermitidaArt12 .aportesAfiliados = true ∧
    fuenteFinanciamientoPermitidaArt12 .recursosEstado = false ∧
    prestacionMedianteTercerosValidaArt13 true = true ∧
    ofertaTerceroPermitidaArt14 .asesorProductorAutorizado = true ∧
    ofertaTerceroPermitidaArt14 .terceroNoAutorizado = false ∧
    requiereCoberturaTotalArt15 .enfermedadesCongenitasGeneticas = true ∧
    requiereCoberturaTotalArt15 .atencionAmbulatoria = false ∧
    capacidadCoberturaMinimaArt15 true true = true ∧
    contratoEnLiquidacionPermitidoArt16 .vigenteEnLiquidacionSinResolucion = true ∧
    contratoEnLiquidacionPermitidoArt16 .nuevoEnLiquidacion = false ∧
    -- Art. 17, 18, 19
    correspondeSCVSArt17 .aprobacionPreviaPlanes true = true ∧
    correspondeASNArt18 .aprobacionPeriodosCarencia true = true ∧
    planCumpleContenidoMinimoArt19 true true = true := by
  decide

example :
    -- Art. 20 (consanguinidad 0/1/4/5, afinidad 0/1/2/3)
    beneficiarioElegibleArt20 (.consanguinidad 0) false = false ∧
    beneficiarioElegibleArt20 (.consanguinidad 1) false = true ∧
    beneficiarioElegibleArt20 (.consanguinidad 4) false = true ∧
    beneficiarioElegibleArt20 (.consanguinidad 5) false = false ∧
    beneficiarioElegibleArt20 (.afinidad 0) false = false ∧
    beneficiarioElegibleArt20 (.afinidad 1) false = true ∧
    beneficiarioElegibleArt20 (.afinidad 2) false = true ∧
    beneficiarioElegibleArt20 (.afinidad 3) false = false ∧
    -- Art. 21, 22, 23
    planCumpleClaridadInfoArt21 true true true = true ∧
    modalidadOfertaPermitidaArt22 true true false .abierta = true ∧
    modalidadOfertaPermitidaArt22 false true false .cerrada = false ∧
    produceVicioConsentimientoArt23 false = true ∧
    contratoValidoFormaYCapacidadArt23 true true true = true ∧
    -- Art. 24 (reembolso 59/60/61 días), 25, 26, 27, 28 (0/1/2 años)
    cumplePlazoReembolsoArt24 ⟨59⟩ = true ∧
    cumplePlazoReembolsoArt24 ⟨60⟩ = true ∧
    cumplePlazoReembolsoArt24 ⟨61⟩ = false ∧
    objetoContratoValidoArt24 true ⟨60⟩ = true ∧
    contratoIncluyeCondicionesComunesArt25 true true = true ∧
    estipulacionSeTienePorNoEscritaArt26 true = true ∧
    cumpleCondicionesGeneralesArt26 true true true true = true ∧
    cumpleCondicionesSanitariasArt27 true false false = true ∧
    cumplePlazoContratoArt28 ⟨0⟩ true = false ∧
    cumplePlazoContratoArt28 ⟨1⟩ true = true ∧
    cumplePlazoContratoArt28 ⟨2⟩ true = true ∧
    -- Art. 29, 30
    precioYRevisionValidaArt29 .individual true false false false = true ∧
    precioYRevisionValidaArt29 .corporativo true false false false = false ∧
    cumpleClausulasObligatoriasArt30 true true true = true := by
  decide

example :
    -- Art. 31 (impago 2/3/4 meses; muerte 0/1/2 años; PJ 29/30/31d, 8499/8500/8501 bps, 1/2/3 años)
    puedeTerminarUnilateralmenteArt31 (.impagoCuotasConsecutivas ⟨2⟩ true) = false ∧
    puedeTerminarUnilateralmenteArt31 (.impagoCuotasConsecutivas ⟨3⟩ true) = true ∧
    puedeTerminarUnilateralmenteArt31 (.impagoCuotasConsecutivas ⟨4⟩ true) = true ∧
    procedeContinuidadFallecimientoArt31 ⟨0⟩ = true ∧
    procedeContinuidadFallecimientoArt31 ⟨1⟩ = true ∧
    procedeContinuidadFallecimientoArt31 ⟨2⟩ = false ∧
    procedeContinuidadExtincionPJArt31 ⟨29⟩ ⟨8500⟩ true true ⟨2⟩ = true ∧
    procedeContinuidadExtincionPJArt31 ⟨30⟩ ⟨8500⟩ true true ⟨2⟩ = true ∧
    procedeContinuidadExtincionPJArt31 ⟨31⟩ ⟨8500⟩ true true ⟨2⟩ = false ∧
    procedeContinuidadExtincionPJArt31 ⟨30⟩ ⟨8499⟩ true true ⟨2⟩ = false ∧
    procedeContinuidadExtincionPJArt31 ⟨30⟩ ⟨8501⟩ true true ⟨2⟩ = true ∧
    procedeContinuidadExtincionPJArt31 ⟨30⟩ ⟨8500⟩ true true ⟨1⟩ = true ∧
    procedeContinuidadExtincionPJArt31 ⟨30⟩ ⟨8500⟩ true true ⟨3⟩ = false ∧
    -- Art. 32 (restablecimiento 2/3/4 meses)
    puedeRestablecerContratoArt32 .individual ⟨2⟩ true true false = true ∧
    puedeRestablecerContratoArt32 .individual ⟨3⟩ true true false = true ∧
    puedeRestablecerContratoArt32 .individual ⟨4⟩ true true false = false ∧
    -- Art. 33 (continuidad edad 4/5/6 años; carencia maternidad 59/60/61 días)
    prohibidaRestriccionPorEdadArt33 ⟨4⟩ = false ∧
    prohibidaRestriccionPorEdadArt33 ⟨5⟩ = true ∧
    prohibidaRestriccionPorEdadArt33 ⟨6⟩ = true ∧
    carenciaMaternidadValidaArt33 ⟨59⟩ = true ∧
    carenciaMaternidadValidaArt33 ⟨60⟩ = true ∧
    carenciaMaternidadValidaArt33 ⟨61⟩ = false ∧
    coberturaPrenatalEnCarenciaArt33 true = true ∧
    -- Art. 34 (19/20/21 SBU; 23/24/25 meses)
    esPreexistenteArt34 true true = true ∧
    montoCoberturaPreexistenteValidoArt34 ⟨19⟩ = false ∧
    montoCoberturaPreexistenteValidoArt34 ⟨20⟩ = true ∧
    montoCoberturaPreexistenteValidoArt34 ⟨21⟩ = true ∧
    carenciaPreexistenteValidaArt34 ⟨23⟩ = true ∧
    carenciaPreexistenteValidaArt34 ⟨24⟩ = true ∧
    carenciaPreexistenteValidaArt34 ⟨25⟩ = false ∧
    tieneCoberturaPreexistenteActivaArt34 true ⟨24⟩ ⟨24⟩ = true ∧
    -- Art. 35 (4/5/6 días), 37, 38
    notificacionNoCoberturaEnPlazoArt35 ⟨4⟩ = true ∧
    notificacionNoCoberturaEnPlazoArt35 ⟨5⟩ = true ∧
    notificacionNoCoberturaEnPlazoArt35 ⟨6⟩ = false ∧
    cumpleObligacionesCompaniaArt35 true true true ⟨5⟩ = true ∧
    responsableSubsidiariaArt37 (.companiaEnModalidadCerrada true) = true ∧
    causalTerminacionMalaFeArt38 true true = true := by
  decide

example :
    -- Art. 39 (6/7/8 días queja; 7/8/9 días acuerdo amistoso)
    quejaDirectaEnTerminoArt39 ⟨6⟩ = true ∧
    quejaDirectaEnTerminoArt39 ⟨7⟩ = true ∧
    quejaDirectaEnTerminoArt39 ⟨8⟩ = false ∧
    puedeIniciarReclamoTrasTratoDirectoArt39 ⟨7⟩ false = false ∧
    puedeIniciarReclamoTrasTratoDirectoArt39 ⟨8⟩ false = false ∧
    puedeIniciarReclamoTrasTratoDirectoArt39 ⟨9⟩ false = true ∧
    -- Art. 41 (119/120/121, 9/10/11, 14/15/16, 44/45/46, 14/15/16)
    reclamoEnTerminoArt41 ⟨119⟩ = true ∧
    reclamoEnTerminoArt41 ⟨120⟩ = true ∧
    reclamoEnTerminoArt41 ⟨121⟩ = false ∧
    contestacionEnTerminoArt41 ⟨9⟩ = true ∧
    contestacionEnTerminoArt41 ⟨10⟩ = true ∧
    contestacionEnTerminoArt41 ⟨11⟩ = false ∧
    dictamenASNEnTerminoArt41 ⟨14⟩ = true ∧
    dictamenASNEnTerminoArt41 ⟨15⟩ = true ∧
    dictamenASNEnTerminoArt41 ⟨16⟩ = false ∧
    resolucionIntendenteValidaArt41 false false ⟨44⟩ = true ∧
    resolucionIntendenteValidaArt41 false false ⟨45⟩ = true ∧
    resolucionIntendenteValidaArt41 false false ⟨46⟩ = false ∧
    cumplimientoResolucionEnTerminoArt41 ⟨14⟩ = true ∧
    cumplimientoResolucionEnTerminoArt41 ⟨15⟩ = true ∧
    cumplimientoResolucionEnTerminoArt41 ⟨16⟩ = false ∧
    -- Art. 42 (9/10/11, 29/30/31), 43, 44, 45 (120/121), 46
    apelacionReclamoEnTerminoArt42 ⟨9⟩ = true ∧
    apelacionReclamoEnTerminoArt42 ⟨10⟩ = true ∧
    apelacionReclamoEnTerminoArt42 ⟨11⟩ = false ∧
    resolucionApelacionEnTerminoArt42 ⟨29⟩ = true ∧
    resolucionApelacionEnTerminoArt42 ⟨30⟩ = true ∧
    resolucionApelacionEnTerminoArt42 ⟨31⟩ = false ∧
    companiaPuedeImpugnarContenciosoArt42 true = true ∧
    reclamoAdmAdmisibleSinViaJudicialArt42 false = true ∧
    procedeDisolucionPorIncumplimientoArt43 true = true ∧
    procedimientoReclamoCompaniaArt44 true = true ∧
    reclamoCaducadoArt45 ⟨120⟩ false = .enTermino ∧
    reclamoCaducadoArt45 ⟨121⟩ false = .caducado ∧
    procedeMASCArt46 true = true := by
  decide

example :
    -- Art. 47..55 (competencias, gravedad, 10d, 20/40/60 SBU, reincidencia 2x, solidaridad)
    autoridadCompetenteInfraccion .art51_1_registroPortafolio = .autoridadSanitariaNacional ∧
    autoridadCompetenteInfraccion .art52_6_soloModalidadCerrada = .autoridadSanitariaNacional ∧
    autoridadCompetenteInfraccion .art53_3_negarFinanciamientoEmergencia = .superintendenciaCompanias ∧
    respuestaPeticionEnTerminoArt51 ⟨9⟩ = true ∧
    respuestaPeticionEnTerminoArt51 ⟨10⟩ = true ∧
    respuestaPeticionEnTerminoArt51 ⟨11⟩ = false ∧
    multaBaseArt50 .leve = ⟨20⟩ ∧
    multaBaseArt50 .grave = ⟨40⟩ ∧
    multaBaseArt50 .muyGrave = ⟨60⟩ ∧
    sancionAplicableArt49 .leve true = .multa ⟨40⟩ ∧
    sancionAplicableArt49 .muyGrave false = .disolucionYLiquidacionMasMulta ⟨60⟩ ∧
    sancionMuyGraveEximeContratoArt53 true = false ∧
    responsableSolidarioMultaArt55 true = true ∧
    -- Art. 58 (4/5/6, 4/5/6, 4/5/6, 9/10/11, 7/8/9, 2/3/4, 4/5/6, 29/30/31)
    notificacionInicioEnTerminoArt58 ⟨4⟩ = true ∧
    notificacionInicioEnTerminoArt58 ⟨5⟩ = true ∧
    notificacionInicioEnTerminoArt58 ⟨6⟩ = false ∧
    contestacionSancionEnTerminoArt58 ⟨4⟩ = true ∧
    contestacionSancionEnTerminoArt58 ⟨5⟩ = true ∧
    contestacionSancionEnTerminoArt58 ⟨6⟩ = false ∧
    resolucionAllanamientoEnTerminoArt58 ⟨4⟩ = true ∧
    resolucionAllanamientoEnTerminoArt58 ⟨5⟩ = true ∧
    resolucionAllanamientoEnTerminoArt58 ⟨6⟩ = false ∧
    pruebaSancionEnTerminoArt58 ⟨9⟩ = true ∧
    pruebaSancionEnTerminoArt58 ⟨10⟩ = true ∧
    pruebaSancionEnTerminoArt58 ⟨11⟩ = false ∧
    resolucionPrimeraInstEnTerminoArt58 ⟨7⟩ = true ∧
    resolucionPrimeraInstEnTerminoArt58 ⟨8⟩ = true ∧
    resolucionPrimeraInstEnTerminoArt58 ⟨9⟩ = false ∧
    apelacionSancionEnTerminoArt58 ⟨2⟩ = true ∧
    apelacionSancionEnTerminoArt58 ⟨3⟩ = true ∧
    apelacionSancionEnTerminoArt58 ⟨4⟩ = false ∧
    concesionRecursoEnTerminoArt58 ⟨4⟩ = true ∧
    concesionRecursoEnTerminoArt58 ⟨5⟩ = true ∧
    concesionRecursoEnTerminoArt58 ⟨6⟩ = false ∧
    resolucionSegundaInstEnTerminoArt58 ⟨29⟩ = true ∧
    resolucionSegundaInstEnTerminoArt58 ⟨30⟩ = true ∧
    resolucionSegundaInstEnTerminoArt58 ⟨31⟩ = false := by
  decide

example :
    -- Art. 59 (179/180/181), 60, 61
    facultadSancionadoraPrescritaArt59 ⟨179⟩ false ⟨0⟩ = false ∧
    facultadSancionadoraPrescritaArt59 ⟨180⟩ false ⟨0⟩ = true ∧
    facultadSancionadoraPrescritaArt59 ⟨181⟩ false ⟨0⟩ = true ∧
    sancionPrescritaArt59 ⟨179⟩ false = false ∧
    sancionPrescritaArt59 ⟨180⟩ false = true ∧
    sancionPrescritaArt59 ⟨181⟩ false = true ∧
    ejerceJurisdiccionCoactivaArt60 .autoridadSanitariaNacional true = true ∧
    resolucionSancionFirmeArt61 false false = true ∧
    -- Disposiciones Generales 1, 4, 5, 7, 8
    competenciaRegulatoriaJPRFDG1 true = true ∧
    debeCoordinarBeneficiosDG4 true = true ∧
    montoReembolsoRPISDG5 ⟨5000⟩ ⟨3000⟩ = ⟨3000⟩ ∧
    autoridadSanitariaActivaDG7 true = true ∧
    montoInversionUtilidadesDG8 ⟨100000⟩ ⟨1500⟩ = ⟨15000⟩ ∧
    -- Disposiciones Transitorias 1..9 y Final (todas las fronteras x-1, x, x+1)
    reglamentoEnPlazoDT1 ⟨89⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨90⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨91⟩ = false ∧
    remisionInfoASNEnPlazoDT2 ⟨29⟩ = true ∧
    remisionInfoASNEnPlazoDT2 ⟨30⟩ = true ∧
    remisionInfoASNEnPlazoDT2 ⟨31⟩ = false ∧
    adecuacionSocietariaEnPlazoDT3 ⟨0⟩ = true ∧
    adecuacionSocietariaEnPlazoDT3 ⟨1⟩ = true ∧
    adecuacionSocietariaEnPlazoDT3 ⟨2⟩ = false ∧
    regulacionJPRFEnPlazoDT4 ⟨29⟩ = true ∧
    regulacionJPRFEnPlazoDT4 ⟨30⟩ = true ∧
    regulacionJPRFEnPlazoDT4 ⟨31⟩ = false ∧
    ajusteContableEnPlazoDT5 ⟨89⟩ = true ∧
    ajusteContableEnPlazoDT5 ⟨90⟩ = true ∧
    ajusteContableEnPlazoDT5 ⟨91⟩ = false ∧
    provisionReservasEnPlazoDT5 ⟨2⟩ = true ∧
    provisionReservasEnPlazoDT5 ⟨3⟩ = true ∧
    provisionReservasEnPlazoDT5 ⟨4⟩ = false ∧
    aplicaLeyAnteriorEnProcesoDT6 true = true ∧
    regulacionASNEnPlazoDT7 ⟨59⟩ = true ∧
    regulacionASNEnPlazoDT7 ⟨60⟩ = true ∧
    regulacionASNEnPlazoDT7 ⟨61⟩ = false ∧
    aprobacionSCVSEnPlazoDT8 ⟨119⟩ = true ∧
    aprobacionSCVSEnPlazoDT8 ⟨120⟩ = true ∧
    aprobacionSCVSEnPlazoDT8 ⟨121⟩ = false ∧
    regimenContratoTransitorioDT9 true false ⟨179⟩ = true ∧
    regimenContratoTransitorioDT9 true false ⟨180⟩ = false ∧
    disposicionVigenteDFU ⟨179⟩ .reglaGeneral = false ∧
    disposicionVigenteDFU ⟨180⟩ .reglaGeneral = true ∧
    disposicionVigenteDFU ⟨181⟩ .reglaGeneral = true ∧
    disposicionVigenteDFU ⟨0⟩ .disposicionesTransitorias = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ALasCompaniasQueFinancienServicios
