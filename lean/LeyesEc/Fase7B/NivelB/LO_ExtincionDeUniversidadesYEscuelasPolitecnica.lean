import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_ExtincionDeUniversidadesYEscuelasPolitecnica

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Extinción de Universidades y Escuelas Politécnicas**
(R.O. 913, Segundo Suplemento, 30-12-2016, texto consolidado con sus reformas; 33/33 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Modela integralmente el régimen de extinción de las 13 IES enumeradas en el Art. 3 (y la
  adhesión de la ESPJ en la DG6), la constitución y administración del fideicomiso mercantil
  (CFN, Junta CES/SENESCYT/SETEGISP, plazo de 3 años prorrogable hasta 2 veces), la inmunidad
  del patrimonio autónomo (Art. 5), cuentas por cobrar (Art. 7, 120 días), pasivos cubiertos
  y prelación estricta de pagos (Arts. 8 y 9), extinción de cuentas a personas vinculadas (Art. 10),
  compensación (Art. 11), caducidad de reclamos a 60 días salvo trabajadores y Art. 225 CRE
  (Art. 12), distribución de excedentes (Art. 15), subsanación y custodia documental (Arts. 16-17,
  DT1), responsabilidad residual de ex promotores hasta 11-04-2012 (DG1), venta directa y remate
  de inmuebles con piso catastral GAD y reducción del 10 % por señalamiento (DG7-DG8),
  repatriación de activos en 90 días (DT2), reformas a la LOES (DRU: Arts. 24, 30, 169(w),
  DG12, DT28-DT30) y derogatorias (DD1-DD2, DFU).
-/

namespace LeyesEc.Fase7B.NivelB.LO_ExtincionDeUniversidadesYEscuelasPolitecnica

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (33/33 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-extincion-de-universidades-y-escuelas-politecnica"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 33
  , fechaVigenciaDesde := 20161230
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
  , "disposicion-reformatoria-unica"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive MateriaLeyArt1 where
  | extincionIESSuspendidasCEAACES
  | rendicionCuentasYRecursosPublicos
  | otraMateriaAjena
  deriving DecidableEq, Repr, BEq

/-- Las 13 universidades y escuelas politécnicas enumeradas en el Art. 3. -/
inductive IESExtintaArt3 where
  | espea
  | utaAmerica
  | espeServioTulio
  | utpcaJosePeralta
  | utSanAntonioMachala
  | uaqQuito
  | uclLatinoamericana
  | uAlfredoPerezGuerrero
  | universitasEquatorialis
  | uPanamericanaCuenca
  | uOgMandino
  | uInteramericanaEcuador
  | uIntercontinental
  deriving DecidableEq, Repr, BEq

inductive IESExtintaOAdherente where
  | enumeradaArt3 (ies : IESExtintaArt3)
  | espjAdherenteDG6
  | otraIESNoExtinta
  deriving DecidableEq, Repr, BEq

inductive OrigenDeudaArt5 where
  | constituyentes
  | beneficiarios
  | fiduciaria
  deriving DecidableEq, Repr, BEq

inductive MedidaCautelarArt5 where
  | medidaCautelar
  | prohibicionEnajenar
  | providenciaPreventiva
  | embargo
  | secuestro
  deriving DecidableEq, Repr, BEq

inductive TipoPasivoArt8 where
  | reflejadoEnEstadosAuditados
  | reconocidoEnSentenciaEjecutoriada
  | otroNoAuditadoNiSentenciado
  deriving DecidableEq, Repr, BEq

inductive PrioridadPrelacionArt9 where
  | trabajadores
  | iess
  | sriYPublico
  | cesPlanContingencia
  | privadosOtros
  deriving DecidableEq, Repr, BEq

structure ResultadoPrelacionArt9 where
  pagadoTrabajadores : CentavosUSD
  pagadoIESS : CentavosUSD
  pagadoSRIPublico : CentavosUSD
  pagadoCES : CentavosUSD
  pagadoPrivados : CentavosUSD
  excedente : CentavosUSD
  totalPagado : CentavosUSD
  deriving DecidableEq, Repr, BEq

inductive RolVinculadoArt10 where
  | patrocinadorOPromotor
  | primeraAutoridadEjecutiva
  | vicerrectorEstatutario
  | otraAutoridadAcademicaOAdministrativa
  | externoSinCargo
  deriving DecidableEq, Repr, BEq

inductive TipoAcreedorArt12 where
  | trabajador
  | sectorPublicoArt225
  | otroAcreedor
  deriving DecidableEq, Repr, BEq

inductive FuenteFinanciamientoGastoArt13 where
  | ventaActivosExtintas
  | creditoBancaPublica
  | otraFuenteNoAutorizada
  deriving DecidableEq, Repr, BEq

inductive SujetoResponsabilidadDG1 where
  | fideicomisoOJuntaOFiduciaria
  | servidorCESCACESenescytCFNAdmin
  | exPromotorOPatrocinadorORepLegal (fechaEjercicio : FechaCalendario)
  deriving DecidableEq, Repr, BEq

structure ObligacionesArt24bLOES where
  acreditada : Bool
  controlCGE : Bool
  sinActivosExteriorNiFideicomisos : Bool
  privilegiosRestringidos : Bool
  rindeCuentasArt27 : Bool
  destinaRecursosABecas : Bool
  eximeBecaTotal : Bool
  topeDiferenciaBecaParcial : Bool
  escalaRemunerativaCES : Bool
  usaESIGEF : Bool
  cumpleOrdenamiento : Bool
  deriving DecidableEq, Repr, BEq

structure ObligacionesArt30LOES where
  acreditada : Bool
  controlCGE : Bool
  destinaABecasEscasosRecursos : Bool
  eximeBecaTotal : Bool
  topeDiferenciaBecaParcial : Bool
  topeEscalaRemunerativaNJS : Bool
  deriving DecidableEq, Repr, BEq

inductive GaranteBecasDG12LOES where
  | estado
  | institucionEducacionSuperior
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt15DistribucionEquitativa : FormalisationBoundary :=
  { unidadId := "art-15"
  , conceptoIndeterminado :=
      "Distribución equitativa de excedentes priorizando necesidades técnicas, oferta académica, tasa bruta de matriculación y educación comunitaria e intercultural"
  , motivoAbstencion :=
      "Los pesos relativos de priorización equitativa se remiten a metodología aprobada por el CES sobre informe del órgano rector; solo los plazos de 60 días y 6 meses son deterministas."
  , autoridadInterprete :=
      "Consejo de Educación Superior (CES) sobre informe de SENESCYT"
  }

def fronteraDRUProporcionalidadYCriterios : FormalisationBoundary :=
  { unidadId := "disposicion-reformatoria-unica"
  , conceptoIndeterminado :=
      "Criterios de calidad, pertinencia, equidad y excelencia (Art. 24.a LOES) y proporcionalidad de la suspensión de fondos según gravedad e interés protegido (DG12 LOES)"
  , motivoAbstencion :=
      "Los porcentajes de distribución de la fórmula y la graduación proporcional de la suspensión entre temporal y definitiva se difieren a reglamento del CES y ponderación casuística."
  , autoridadInterprete :=
      "Consejo de Educación Superior (CES) y SENESCYT"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1
def aplicaLeyArt1 (esOrganismoOSistemaEducacionSuperior : Bool) (m : MateriaLeyArt1) : Bool :=
  esOrganismoOSistemaEducacionSuperior &&
  match m with
  | .extincionIESSuspendidasCEAACES => true
  | .rendicionCuentasYRecursosPublicos => true
  | .otraMateriaAjena => false

-- Art. 3
def plazoExtincionArt3 : Dias := ⟨60⟩

def todasIESEnumeradasArt3 : List IESExtintaArt3 :=
  [ .espea
  , .utaAmerica
  , .espeServioTulio
  , .utpcaJosePeralta
  , .utSanAntonioMachala
  , .uaqQuito
  , .uclLatinoamericana
  , .uAlfredoPerezGuerrero
  , .universitasEquatorialis
  , .uPanamericanaCuenca
  , .uOgMandino
  , .uInteramericanaEcuador
  , .uIntercontinental
  ]

def esIESEnumeradaArt3 (i : IESExtintaArt3) : Bool :=
  todasIESEnumeradasArt3.contains i

def estaEnPlazoExtincionArt3 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoExtincionArt3.valor)

-- Art. 4
def plazoConstitucionFideicomisoArt4 : Dias := ⟨45⟩
def miembrosCESJuntaArt4 : Nat := 2
def miembrosSENESCYTJuntaArt4 : Nat := 1
def plazoInicialFideicomisoAniosArt4 : Anios := ⟨3⟩
def maxProrrogasFideicomisoArt4 : Nat := 2

def estaEnPlazoConstitucionArt4 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoConstitucionFideicomisoArt4.valor)

def esIntegracionJuntaValidaArt4 (repCES repSENESCYT : Nat) (invitadoSETEGISP : Bool) : Bool :=
  (repCES == miembrosCESJuntaArt4) &&
  (repSENESCYT == miembrosSENESCYTJuntaArt4) &&
  invitadoSETEGISP

def plazoMaximoTotalFideicomisoArt4 (prorrogasAprobadas : Nat) : Anios :=
  let prorrogasValidas := min prorrogasAprobadas maxProrrogasFideicomisoArt4
  ⟨plazoInicialFideicomisoAniosArt4.valor * (1 + prorrogasValidas)⟩

def sancionFiduciariaIncumpleArt4 (incumpleDisposicionJunta : Bool) : Bool :=
  incumpleDisposicionJunta

-- Art. 5
def transferenciaActivosEnPlazoArt5
    (esAdministradorTemporal : Bool) (diasDesdePublicacion : Dias) (antesDeExtincion : Bool) : Bool :=
  esAdministradorTemporal && antesDeExtincion && estaEnPlazoExtincionArt3 diasDesdePublicacion

def patrimonioAutonomoInmuneArt5
    (integradoAlFideicomiso : Bool) (_origen : OrigenDeudaArt5) (_medida : MedidaCautelarArt5) : Bool :=
  integradoAlFideicomiso

-- Art. 6
def procedeEnajenacionBienesArt6
    (existenPasivosUObligaciones bienesTransferidos soporteSETEGISP : Bool) : Bool :=
  existenPasivosUObligaciones && bienesTransferidos && soporteSETEGISP

-- Art. 7
def terminoMaximoPagoSinPlazoArt7 : Dias := ⟨120⟩

def estaEnTerminoPagoArt7
    (tienePlazoEstipulado : Bool) (diasDesdeExtincion plazoEstipulado : Dias) : Bool :=
  if tienePlazoEstipulado then
    decide (diasDesdeExtincion.valor ≤ plazoEstipulado.valor)
  else
    decide (diasDesdeExtincion.valor ≤ terminoMaximoPagoSinPlazoArt7.valor)

def pagoCuentasPorCobrarValidoArt7
    (pagoEnEfectivo : Bool) (extinta : Bool) (pagadoAlFideicomiso pagadoAIESAntesExtincion : Bool) : Bool :=
  pagoEnEfectivo && (if extinta then pagadoAlFideicomiso else pagadoAIESAntesExtincion)

-- Art. 8
def pasivoCubiertoPorFideicomisoArt8 (tipo : TipoPasivoArt8) (personaVinculada : Bool) : Bool :=
  if personaVinculada then false
  else
    match tipo with
    | .reflejadoEnEstadosAuditados => true
    | .reconocidoEnSentenciaEjecutoriada => true
    | .otroNoAuditadoNiSentenciado => false

def entidadPublicaDebeAceptarBienesArt8 (esEntidadArt225CRE dacionPorAcreencia : Bool) : Bool :=
  esEntidadArt225CRE && dacionPorAcreencia

-- Art. 9
def rangoPrelacionArt9 : PrioridadPrelacionArt9 → Nat
  | .trabajadores => 1
  | .iess => 2
  | .sriYPublico => 3
  | .cesPlanContingencia => 4
  | .privadosOtros => 5

def precedeEnPrelacionArt9 (a b : PrioridadPrelacionArt9) : Bool :=
  decide (rangoPrelacionArt9 a ≤ rangoPrelacionArt9 b)

def distribuirPrelacionArt9
    (fondos dTrabajadores dIESS dSRIPublico dCES dPrivados : CentavosUSD) :
    ResultadoPrelacionArt9 :=
  let p1 := min fondos.valor dTrabajadores.valor
  let r1 := fondos.valor - p1
  let p2 := min r1 dIESS.valor
  let r2 := r1 - p2
  let p3 := min r2 dSRIPublico.valor
  let r3 := r2 - p3
  let p4 := min r3 dCES.valor
  let r4 := r3 - p4
  let p5 := min r4 dPrivados.valor
  let exc := r4 - p5
  { pagadoTrabajadores := ⟨p1⟩
  , pagadoIESS := ⟨p2⟩
  , pagadoSRIPublico := ⟨p3⟩
  , pagadoCES := ⟨p4⟩
  , pagadoPrivados := ⟨p5⟩
  , excedente := ⟨exc⟩
  , totalPagado := ⟨p1 + p2 + p3 + p4 + p5⟩
  }

-- Art. 10
def maxGradoConsanguinidadArt10 : Nat := 4
def maxGradoAfinidadArt10 : Nat := 2

def rolDirectoVinculadoArt10 (rol : RolVinculadoArt10) : Bool :=
  match rol with
  | .patrocinadorOPromotor => true
  | .primeraAutoridadEjecutiva => true
  | .vicerrectorEstatutario => true
  | .otraAutoridadAcademicaOAdministrativa => true
  | .externoSinCargo => false

def parienteVinculadoArt10
    (esConyuge : Bool) (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  esConyuge ||
  (gradoConsanguinidad > 0 && gradoConsanguinidad ≤ maxGradoConsanguinidadArt10) ||
  (gradoAfinidad > 0 && gradoAfinidad ≤ maxGradoAfinidadArt10)

def esPersonaVinculadaArt10
    (rol : RolVinculadoArt10) (esConyugeDeVinculado : Bool)
    (gradoConsanguinidadDeVinculado gradoAfinidadDeVinculado : Nat) : Bool :=
  rolDirectoVinculadoArt10 rol ||
  parienteVinculadoArt10 esConyugeDeVinculado gradoConsanguinidadDeVinculado gradoAfinidadDeVinculado

def cuentaPorPagarExtinguidaArt10 (vinculada : Bool) : Bool :=
  vinculada

-- Art. 11
def extinguidaPorCompensacionArt11
    (ambasIESSuspendidasCEAACES constaEnEstadosAuditados fideicomisoCreado : Bool) : Bool :=
  ambasIESSuspendidasCEAACES && constaEnEstadosAuditados && fideicomisoCreado

-- Art. 12
def terminoMaximoReclamoArt12 : Dias := ⟨60⟩

def acreenciaExtinguidaPorNoReclamoArt12
    (acreedor : TipoAcreedorArt12) (diasDesdeLlamado : Dias) (reclamada : Bool) : Bool :=
  match acreedor with
  | .trabajador => false
  | .sectorPublicoArt225 => false
  | .otroAcreedor => !reclamada && decide (terminoMaximoReclamoArt12.valor < diasDesdeLlamado.valor)

-- Art. 13
def gastoFideicomisoAutorizadoArt13
    (fuente : FuenteFinanciamientoGastoArt13) (aprobadoPorJunta : Bool) : Bool :=
  aprobadoPorJunta &&
  match fuente with
  | .ventaActivosExtintas => true
  | .creditoBancaPublica => true
  | .otraFuenteNoAutorizada => false

-- Art. 14
def destinoRecursosEnajenacionArt14
    (pagoAcreenciasOGastos : Bool) (pasivosPagados transferenciaExcedentesArt15 : Bool) : Bool :=
  pagoAcreenciasOGastos || (pasivosPagados && transferenciaExcedentesArt15)

-- Art. 15
def plazoInformeExcedentesArt15 : Dias := ⟨60⟩
def plazoMaximoTransferenciaExcedentesArt15 : Meses := ⟨6⟩

def informeExcedentesEnPlazoArt15 (diasDesdePagoPasivos : Dias) : Bool :=
  decide (diasDesdePagoPasivos.valor ≤ plazoInformeExcedentesArt15.valor)

def transferenciaExcedentesEnPlazoArt15 (mesesDesdeAprobacionMetodologia : Meses) : Bool :=
  decide (mesesDesdeAprobacionMetodologia.valor ≤ plazoMaximoTransferenciaExcedentesArt15.valor)

-- Art. 16
def procedeSubsanacionErrorFormaArt16
    (peticionInteresado instruccionJunta errorComprobadoDocumentadoYCertificado : Bool) : Bool :=
  peticionInteresado && instruccionJunta && errorComprobadoDocumentadoYCertificado

-- Art. 17
def requisitosPreviosLiquidacionArt17
    (transferidasBasesDatosYArchivosCES : Bool) (transferidosArchivosFideicomisoCES : Bool) : Bool :=
  transferidasBasesDatosYArchivosCES && transferidosArchivosFideicomisoCES

-- Art. 18
def administradorTemporalResponsableArt18 (enEjercicioOAnterior decisionAdoptada : Bool) : Bool :=
  enEjercicioOAnterior && decisionAdoptada

-- Disposición General Primera
def fechaCorteExPromotoresDG1 : FechaCalendario := ⟨2012, 4, 11⟩

def sucesorEnDerechoDG1 (s : SujetoResponsabilidadDG1) : Bool :=
  match s with
  | .fideicomisoOJuntaOFiduciaria => false
  | .servidorCESCACESenescytCFNAdmin => false
  | .exPromotorOPatrocinadorORepLegal _ => false

def responsablePersonalObligacionDG1
    (s : SujetoResponsabilidadDG1) (accionDolosaOCulosa : Bool) (obligacionInsatisfecha : Bool) : Bool :=
  match s with
  | .fideicomisoOJuntaOFiduciaria => false
  | .servidorCESCACESenescytCFNAdmin => accionDolosaOCulosa
  | .exPromotorOPatrocinadorORepLegal fechaEjercicio =>
      obligacionInsatisfecha && fechaLe fechaEjercicio fechaCorteExPromotoresDG1

-- Disposición General Segunda
def periodicidadInformeAsambleaDG2 : Meses := ⟨6⟩

def informeAsambleaEnPlazoDG2 (mesesDesdeUltimoInforme : Meses) (hastaLiquidacion : Bool) : Bool :=
  !hastaLiquidacion || decide (mesesDesdeUltimoInforme.valor ≤ periodicidadInformeAsambleaDG2.valor)

-- Disposición General Tercera
def periodicidadEstadosFinancierosDG3 : Meses := ⟨12⟩

def estadosFinancierosAnualesEnPlazoDG3
    (esIESParticular : Bool) (mesesDesdeCierre : Meses) (remitidoCES publicadoPortal : Bool) : Bool :=
  !esIESParticular ||
  (decide (mesesDesdeCierre.valor ≤ periodicidadEstadosFinancierosDG3.valor) &&
    remitidoCES && publicadoPortal)

-- Disposición General Cuarta
def inscripcionUnilateralFideicomisoPermitidaDG4
    (bienNoTransferidoOResolucionJunta escrituraSinInscripcion : Bool) : Bool :=
  bienNoTransferidoOResolucionJunta || escrituraSinInscripcion

-- Disposición General Quinta
def sujetoAControlCGEDG5 (recursosPublicosDelFideicomiso : Bool) : Bool :=
  recursosPublicosDelFideicomiso

-- Disposición General Sexta
def fechaDecretoESPJDG6 : FechaCalendario := ⟨2017, 6, 2⟩

def aplicaRegimenExtincionTotalDG6
    (ies : IESExtintaOAdherente) (fechaActual : FechaCalendario) : Bool :=
  match ies with
  | .enumeradaArt3 i => esIESEnumeradaArt3 i
  | .espjAdherenteDG6 => fechaLe fechaDecretoESPJDG6 fechaActual
  | .otraIESNoExtinta => false

-- Disposición General Séptima
def plazoMinimoConservacionInmuebleDG7 : Anios := ⟨5⟩
def tasaReduccionRemateBpsDG7 : PuntosBase := ⟨1000⟩

def precioVentaDirectaDG7 (avaluoGAD avaluoSETEGISP : CentavosUSD) : CentavosUSD :=
  ⟨max avaluoGAD.valor avaluoSETEGISP.valor⟩

def cumpleVentaDirectaDG7
    (compradorEsIESLegalmenteConstituida destinoFinesIES pagoTotalEnFirma : Bool)
    (aniosCompromisoNoVenta : Anios) : Bool :=
  compradorEsIESLegalmenteConstituida &&
  destinoFinesIES &&
  pagoTotalEnFirma &&
  decide (plazoMinimoConservacionInmuebleDG7.valor ≤ aniosCompromisoNoVenta.valor)

def tasaDescuentoRemateBpsDG7 (senalamiento : Nat) : PuntosBase :=
  if senalamiento ≤ 1 then ⟨0⟩
  else ⟨min ((senalamiento - 1) * tasaReduccionRemateBpsDG7.valor) 10000⟩

def precioBaseRemateDG7
    (avaluoSETEGISP avaluoCatastralGAD : CentavosUSD) (senalamiento : Nat) : CentavosUSD :=
  let reduccion := aplicarPuntosBase avaluoSETEGISP.valor (tasaDescuentoRemateBpsDG7 senalamiento)
  let reducido := avaluoSETEGISP.valor - reduccion
  ⟨max reducido avaluoCatastralGAD.valor⟩

-- Disposición General Octava
def precioVentaDirectaComodatariaDG8 (avaluoCatastralGAD : CentavosUSD) : CentavosUSD :=
  avaluoCatastralGAD

def puedeRevenderComodatariaDG8 (finesRelacionadosEducacion : Bool) : Bool :=
  finesRelacionadosEducacion

-- Disposición Transitoria Primera
def plazoTransferenciaArchivosCESDT1 : Dias := ⟨30⟩

def transferenciaArchivosCESEnPlazoDT1 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoTransferenciaArchivosCESDT1.valor)

-- Disposición Transitoria Segunda
def plazoRepatriacionActivosDT2 : Dias := ⟨90⟩

def repatriacionActivosEnPlazoDT2 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoRepatriacionActivosDT2.valor)

def procedeSuspensionPorNoRepatriarDT2 (repatriacionEnPlazo : Bool) : Bool :=
  !repatriacionEnPlazo

-- Disposición Transitoria Tercera
def fideicomisoContinuaDT3 (esFideicomisoMandato14 : Bool) : Bool :=
  esFideicomisoMandato14

def exentoResponsabilidadPlazo2018DT3
    (esJuntaOFiduciariaOCESOSenescyt : Bool) (incumplimientoPlazo2018 : Bool) : Bool :=
  esJuntaOFiduciariaOCESOSenescyt && incumplimientoPlazo2018

-- Disposición Reformatoria Única (reformas a la LOES)
def plazoMaximoBecasSaldosDT28LOES : Anios := ⟨5⟩
def plazoCumplimientoEscalaDT29LOES : Meses := ⟨9⟩

def cumpleObligacionesArt24bLOES (o : ObligacionesArt24bLOES) : Bool :=
  o.acreditada && o.controlCGE && o.sinActivosExteriorNiFideicomisos &&
  o.privilegiosRestringidos && o.rindeCuentasArt27 && o.destinaRecursosABecas &&
  o.eximeBecaTotal && o.topeDiferenciaBecaParcial && o.escalaRemunerativaCES &&
  o.usaESIGEF && o.cumpleOrdenamiento

def cumpleObligacionesArt30LOES (o : ObligacionesArt30LOES) : Bool :=
  o.acreditada && o.controlCGE && o.destinaABecasEscasosRecursos &&
  o.eximeBecaTotal && o.topeDiferenciaBecaParcial && o.topeEscalaRemunerativaNJS

def pagoMaximoEstudianteBecaParcialLOES
    (valorBecaTotal valorBecaParcial : CentavosUSD) : CentavosUSD :=
  ⟨valorBecaTotal.valor - valorBecaParcial.valor⟩

def garanteContinuidadBecasDG12LOES
    (incumpleNumeral1Acreditacion incumpleOtroNumeral : Bool) : Option GaranteBecasDG12LOES :=
  if incumpleNumeral1Acreditacion then some .estado
  else if incumpleOtroNumeral then some .institucionEducacionSuperior
  else none

def procedeSuspensionRecursosArt169wLOES
    (esIESConvenioInternacional evaluacionCESoInformeCGEPagoIndebido : Bool) : Bool :=
  esIESConvenioInternacional && evaluacionCESoInformeCGEPagoIndebido

def usoSaldosBecasParticularesEnPlazoDT28 (aniosDesdeVigencia : Anios) : Bool :=
  decide (aniosDesdeVigencia.valor ≤ plazoMaximoBecasSaldosDT28LOES.valor)

def cumplimientoEscalaParticularesEnPlazoDT29 (mesesDesdePublicacion : Meses) : Bool :=
  decide (mesesDesdePublicacion.valor ≤ plazoCumplimientoEscalaDT29LOES.valor)

-- Disposición Derogatoria Primera
def leyCreacionDerogadaDD1 (i : IESExtintaArt3) : Bool :=
  match i with
  | .espea => true
  | .utaAmerica => true
  | .espeServioTulio => true
  | .utpcaJosePeralta => true
  | .utSanAntonioMachala => true
  | .uaqQuito => true
  | .uclLatinoamericana => true
  | .uAlfredoPerezGuerrero => true
  | .universitasEquatorialis => true
  | .uPanamericanaCuenca => true
  | .uOgMandino => true
  | .uInteramericanaEcuador => true
  | .uIntercontinental => true

-- Disposición Derogatoria Segunda
def normaDerogadaPorOposicionDD2 (jerarquia : Peldano425) (seOponeALey : Bool) : Bool :=
  seOponeALey && peldanoSuperiorOIgual .leyOrganica jerarquia

-- Disposición Final Única
def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 33/33
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Ámbito obligatorio para organismos del SES en extinción de IES suspendidas por CEAACES y control de recursos públicos."
    , funcionesAsociadas := ["aplicaLeyArt1"] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: cerrar etapa sin calidad, extinguir IES suspendidas creadas por Ley, garantizar educación superior y eficiencia de recursos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Extinción en plazo perentorio de 60 días desde el R.O. de las 13 universidades y escuelas politécnicas enumeradas."
    , funcionesAsociadas := ["plazoExtincionArt3", "todasIESEnumeradasArt3", "esIESEnumeradaArt3", "estaEnPlazoExtincionArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Constitución del fideicomiso en 45 días; CFN fiduciaria; Junta (2 CES, 1 SENESCYT, invitado SETEGISP); plazo de 3 años prorrogable hasta 2 veces."
    , funcionesAsociadas := ["estaEnPlazoConstitucionArt4", "esIntegracionJuntaValidaArt4", "plazoMaximoTotalFideicomisoArt4", "sancionFiduciariaIncumpleArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Transferencia de activos al fideicomiso antes de la extinción (60 días) e inmunidad frente a medidas cautelares, embargos y secuestros."
    , funcionesAsociadas := ["transferenciaActivosEnPlazoArt5", "patrimonioAutonomoInmuneArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Enajenación de bienes transferidos al fideicomiso por la fiduciaria con soporte técnico de SETEGISP cuando existan pasivos u obligaciones."
    , funcionesAsociadas := ["procedeEnajenacionBienesArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Pago en efectivo de cuentas por cobrar al fideicomiso (subrogación) o a la IES antes de extinguirse; término máximo de 120 días sin plazo estipulado."
    , funcionesAsociadas := ["terminoMaximoPagoSinPlazoArt7", "estaEnTerminoPagoArt7", "pagoCuentasPorCobrarValidoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_derrotable
    , resumen := "Pago de pasivos auditados y sentencias ejecutoriadas (salvo Arts. 9-10), extinción de excedentes e irrechazabilidad de dación en pago por entidades Art. 225 CRE."
    , funcionesAsociadas := ["pasivoCubiertoPorFideicomisoArt8", "entidadPublicaDebeAceptarBienesArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Orden estricto de prelación: (a) trabajadores, (b) IESS, (c) SRI/sector público, (d) CES Plan de Contingencia, (e) privados."
    , funcionesAsociadas := ["rangoPrelacionArt9", "precedeEnPrelacionArt9", "distribuirPrelacionArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Definición de personas vinculadas (autoridades, patrocinadores, cónyuges y parientes hasta 4to grado consanguinidad / 2do afinidad) y extinción de sus acreencias."
    , funcionesAsociadas := ["rolDirectoVinculadoArt10", "parienteVinculadoArt10", "esPersonaVinculadaArt10", "cuentaPorPagarExtinguidaArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Extinción por compensación de acreencias recíprocas auditadas entre IES suspendidas a partir de la creación del fideicomiso."
    , funcionesAsociadas := ["extinguidaPorCompensacionArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_derrotable
    , resumen := "Extinción de acreencias no reclamadas en término máximo de 60 días desde llamado de pago, con excepción de trabajadores y entidades del Art. 225 CRE."
    , funcionesAsociadas := ["terminoMaximoReclamoArt12", "acreenciaExtinguidaPorNoReclamoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Financiamiento de gastos del fideicomiso con venta de activos o créditos de banca pública, aprobados por resolución de la Junta."
    , funcionesAsociadas := ["gastoFideicomisoAutorizadoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Destinación exclusiva de la enajenación al pago de acreencias y gastos, y transferencia de excedentes conforme al Art. 15."
    , funcionesAsociadas := ["destinoRecursosEnajenacionArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Distribución equitativa de excedentes (estándar abierto), informe del órgano rector en 60 días y transferencia máxima en 6 meses desde metodología CES."
    , funcionesAsociadas := ["informeExcedentesEnPlazoArt15", "transferenciaExcedentesEnPlazoArt15", "fronteraArt15DistribucionEquitativa"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Entrega de estados, bases de datos y archivos a la fiduciaria y subsanación de errores de forma previa prueba certificada e instrucción de la Junta."
    , funcionesAsociadas := ["procedeSubsanacionErrorFormaArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Transferencia obligatoria al CES de bases de datos y archivos de las IES y del fideicomiso antes de su liquidación."
    , funcionesAsociadas := ["requisitosPreviosLiquidacionArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad administrativa, civil y penal de los administradores temporales en ejercicio o anteriores por sus decisiones."
    , funcionesAsociadas := ["administradorTemporalResponsableArt18"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_derrotable
    , resumen := "No sucesión en derecho del Fideicomiso/CFN, exención funcional salvo dolo o culpa, y asunción residual por ex promotores hasta el 11-04-2012."
    , funcionesAsociadas := ["fechaCorteExPromotoresDG1", "sucesorEnDerechoDG1", "responsablePersonalObligacionDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Informes semestrales detallados del CES y CFN a la Asamblea Nacional hasta la liquidación del fideicomiso."
    , funcionesAsociadas := ["periodicidadInformeAsambleaDG2", "informeAsambleaEnPlazoDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Remisión anual de estados financieros auditados de IES particulares al CES y publicación en portales electrónicos."
    , funcionesAsociadas := ["periodicidadEstadosFinancierosDG3", "estadosFinancierosAnualesEnPlazoDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Aporte e inscripción unilateral obligatoria de bienes no transferidos o escrituras no inscritas a favor del Fideicomiso Mandato 14 - Más Calidad."
    , funcionesAsociadas := ["inscripcionUnilateralFideicomisoPermitidaDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Control de la Contraloría General del Estado sobre los recursos públicos que componen el fideicomiso."
    , funcionesAsociadas := ["sujetoAControlCGEDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Extensión de efectos de la Ley a la Universidad Superior Politécnica Javeriana ESPJ (D.E. 1385, R.O. 6 de 02-06-2017) como constituyente adherente."
    , funcionesAsociadas := ["fechaDecretoESPJDG6", "aplicaRegimenExtincionTotalDG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Venta directa a IES (mayor avalúo GAD/SETEGISP, pago total a la firma, no venta 5 años) y remate con rebaja del 10 % desde 2do señalamiento con piso GAD."
    , funcionesAsociadas := ["precioVentaDirectaDG7", "cumpleVentaDirectaDG7", "tasaDescuentoRemateBpsDG7", "precioBaseRemateDG7"] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .regla_derrotable
    , resumen := "Venta directa a IES comodataria al avalúo catastral GAD y facultad de reventa sin límite de 5 años si mantiene fines educativos."
    , funcionesAsociadas := ["precioVentaDirectaComodatariaDG8", "puedeRevenderComodatariaDG8"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Transferencia al CES de toda documentación, bases de datos y archivos en 30 días desde el R.O. y entrega final al CES al liquidarse el fideicomiso."
    , funcionesAsociadas := ["plazoTransferenciaArchivosCESDT1", "transferenciaArchivosCESEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Repatriación de activos en el exterior en 90 días por sedes de IES de convenios internacionales, bajo sanción de suspensión de recursos por CES."
    , funcionesAsociadas := ["plazoRepatriacionActivosDT2", "repatriacionActivosEnPlazoDT2", "procedeSuspensionPorNoRepatriarDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Continuidad del Fideicomiso Mandato 14 - Más calidad y exención de responsabilidad por incumplimiento del plazo de la Ley del 2018 y escritura."
    , funcionesAsociadas := ["fideicomisoContinuaDT3", "exentoResponsabilidadPlazo2018DT3"] }
  , { unidadId := "disposicion-reformatoria-unica"
    , categoria := .regla_mixta
    , resumen := "Reformas a la LOES: condiciones Art. 24.b (11) y Art. 30 (6), becas parciales, garante DG12, suspensión Art. 169.w, plazos 5 años (DT28) y 9 meses (DT29)."
    , funcionesAsociadas := ["cumpleObligacionesArt24bLOES", "cumpleObligacionesArt30LOES", "pagoMaximoEstudianteBecaParcialLOES", "garanteContinuidadBecasDG12LOES", "procedeSuspensionRecursosArt169wLOES", "usoSaldosBecasParticularesEnPlazoDT28", "cumplimientoEscalaParticularesEnPlazoDT29", "fronteraDRUProporcionalidadYCriterios"] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa de las 13 leyes de creación de las universidades y escuelas politécnicas extintas del Art. 3."
    , funcionesAsociadas := ["leyCreacionDerogadaDD1"] }
  , { unidadId := "disposicion-derogatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Derogatoria genérica de toda norma de igual o menor jerarquía y resoluciones que se opongan a la presente Ley."
    , funcionesAsociadas := ["normaDerogadaPorOposicionDD2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley desde su publicación en el Registro Oficial (suscrita el 13-12-2016)."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_plazo_constitucion_previo_a_extincion_art3_art4 :
    ∀ (d : Dias),
      estaEnPlazoConstitucionArt4 d = true →
      estaEnPlazoExtincionArt3 d = true := by
  intro d h
  unfold estaEnPlazoConstitucionArt4 plazoConstitucionFideicomisoArt4 at h
  unfold estaEnPlazoExtincionArt3 plazoExtincionArt3
  simp only [decide_eq_true_eq] at h ⊢
  omega

theorem thm_plazo_maximo_fideicomiso_art4_acotado :
    ∀ (prorrogas : Nat),
      3 ≤ (plazoMaximoTotalFideicomisoArt4 prorrogas).valor ∧
      (plazoMaximoTotalFideicomisoArt4 prorrogas).valor ≤ 9 := by
  intro prorrogas
  unfold plazoMaximoTotalFideicomisoArt4 plazoInicialFideicomisoAniosArt4 maxProrrogasFideicomisoArt4
  dsimp
  omega

theorem thm_patrimonio_autonomo_inmune_art5 :
    ∀ (origen : OrigenDeudaArt5) (medida : MedidaCautelarArt5),
      patrimonioAutonomoInmuneArt5 true origen medida = true := by
  intro origen medida
  rfl

theorem thm_prelacion_art9_acotada :
    ∀ (fondos dTrab dIESS dSRI dCES dPriv : CentavosUSD),
      (distribuirPrelacionArt9 fondos dTrab dIESS dSRI dCES dPriv).totalPagado.valor ≤ fondos.valor := by
  intro fondos dTrab dIESS dSRI dCES dPriv
  unfold distribuirPrelacionArt9
  dsimp
  omega

theorem thm_prelacion_art9_trabajadores_primero :
    ∀ (fondos dTrab dIESS dSRI dCES dPriv : CentavosUSD),
      fondos.valor ≤ dTrab.valor →
      let r := distribuirPrelacionArt9 fondos dTrab dIESS dSRI dCES dPriv
      r.pagadoIESS.valor = 0 ∧
      r.pagadoSRIPublico.valor = 0 ∧
      r.pagadoCES.valor = 0 ∧
      r.pagadoPrivados.valor = 0 := by
  intro fondos dTrab dIESS dSRI dCES dPriv h
  unfold distribuirPrelacionArt9
  dsimp
  omega

theorem thm_trabajadores_y_sector_publico_no_caducan_art12 :
    ∀ (d : Dias) (reclamada : Bool),
      acreenciaExtinguidaPorNoReclamoArt12 .trabajador d reclamada = false ∧
      acreenciaExtinguidaPorNoReclamoArt12 .sectorPublicoArt225 d reclamada = false := by
  intro d reclamada
  exact ⟨rfl, rfl⟩

theorem thm_remate_dg7_respeto_piso_catastral :
    ∀ (setegisp gad : CentavosUSD) (sen : Nat),
      gad.valor ≤ (precioBaseRemateDG7 setegisp gad sen).valor := by
  intro setegisp gad sen
  unfold precioBaseRemateDG7
  dsimp
  exact Nat.le_max_right _ _

theorem thm_remate_dg7_monotono_senalamiento :
    ∀ (setegisp gad : CentavosUSD) (s1 s2 : Nat),
      s1 ≤ s2 →
      (precioBaseRemateDG7 setegisp gad s2).valor ≤
      (precioBaseRemateDG7 setegisp gad s1).valor := by
  intro setegisp gad s1 s2 hle
  have hDes : (tasaDescuentoRemateBpsDG7 s1).valor ≤ (tasaDescuentoRemateBpsDG7 s2).valor := by
    unfold tasaDescuentoRemateBpsDG7 tasaReduccionRemateBpsDG7
    split <;> split <;> dsimp
    · exact Nat.zero_le _
    · exact Nat.zero_le _
    · rename_i h1 h2
      omega
    · have hMul : (s1 - 1) * 1000 ≤ (s2 - 1) * 1000 :=
        Nat.mul_le_mul_right 1000 (Nat.sub_le_sub_right hle 1)
      exact Nat.le_min.mpr ⟨Nat.le_trans (Nat.min_le_left _ _) hMul, Nat.min_le_right _ _⟩
  have hRed : aplicarPuntosBase setegisp.valor (tasaDescuentoRemateBpsDG7 s1) ≤
              aplicarPuntosBase setegisp.valor (tasaDescuentoRemateBpsDG7 s2) := by
    unfold aplicarPuntosBase
    exact Nat.div_le_div_right (Nat.mul_le_mul_left setegisp.valor hDes)
  unfold precioBaseRemateDG7
  dsimp
  omega

theorem thm_comodataria_dg8_beneficio_frente_a_dg7 :
    ∀ (gad setegisp : CentavosUSD),
      (precioVentaDirectaComodatariaDG8 gad).valor ≤ (precioVentaDirectaDG7 gad setegisp).valor ∧
      puedeRevenderComodatariaDG8 true = true := by
  intro gad setegisp
  unfold precioVentaDirectaComodatariaDG8 precioVentaDirectaDG7 puedeRevenderComodatariaDG8
  exact ⟨Nat.le_max_left _ _, rfl⟩

theorem thm_beca_total_exenta_y_parcial_acotada_loes :
    ∀ (tot parc : CentavosUSD),
      (pagoMaximoEstudianteBecaParcialLOES tot parc).valor ≤ tot.valor ∧
      (pagoMaximoEstudianteBecaParcialLOES tot tot).valor = 0 := by
  intro tot parc
  unfold pagoMaximoEstudianteBecaParcialLOES
  dsimp
  omega

theorem thm_garante_becas_dg12_loes_estado_en_numeral_1 :
    ∀ (otro : Bool),
      garanteContinuidadBecasDG12LOES true otro = some .estado ∧
      garanteContinuidadBecasDG12LOES false true = some .institucionEducacionSuperior := by
  intro otro
  exact ⟨rfl, rfl⟩

theorem thm_derogatoria_expresa_cubre_art3_dd1 :
    ∀ (i : IESExtintaArt3),
      esIESEnumeradaArt3 i = true ∧ leyCreacionDerogadaDD1 i = true := by
  intro i
  cases i <;> exact ⟨rfl, rfl⟩

theorem thm_derogatoria_generica_dd2_respeta_supremacia :
    ∀ (j : Peldano425) (seOpone : Bool),
      peldanoEstrictoSuperior j .leyOrganica = true →
      normaDerogadaPorOposicionDD2 j seOpone = false := by
  intro j seOpone hsup
  cases j <;> simp [peldanoEstrictoSuperior, rangoPeldano, Nat.blt] at hsup
  · simp [normaDerogadaPorOposicionDD2, peldanoSuperiorOIgual, rangoPeldano, Nat.ble]
  · simp [normaDerogadaPorOposicionDD2, peldanoSuperiorOIgual, rangoPeldano, Nat.ble]

theorem thm_tension_dt1_previa_a_constitucion_art4 :
    ∀ (d : Dias),
      transferenciaArchivosCESEnPlazoDT1 d = true →
      estaEnPlazoConstitucionArt4 d = true := by
  intro d h
  unfold transferenciaArchivosCESEnPlazoDT1 plazoTransferenciaArchivosCESDT1 at h
  unfold estaEnPlazoConstitucionArt4 plazoConstitucionFideicomisoArt4
  simp only [decide_eq_true_eq] at h ⊢
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1
    aplicaLeyArt1 true .extincionIESSuspendidasCEAACES = true ∧
    aplicaLeyArt1 true .otraMateriaAjena = false ∧
    -- Art. 3 (59/60/61 días y 13 IES)
    todasIESEnumeradasArt3.length = 13 ∧
    esIESEnumeradaArt3 .uOgMandino = true ∧
    estaEnPlazoExtincionArt3 ⟨59⟩ = true ∧
    estaEnPlazoExtincionArt3 ⟨60⟩ = true ∧
    estaEnPlazoExtincionArt3 ⟨61⟩ = false ∧
    -- Art. 4 (44/45/46 días; Junta 2 CES / 1 SENESCYT; 3 años y hasta 2 prórrogas = 9 años)
    estaEnPlazoConstitucionArt4 ⟨44⟩ = true ∧
    estaEnPlazoConstitucionArt4 ⟨45⟩ = true ∧
    estaEnPlazoConstitucionArt4 ⟨46⟩ = false ∧
    esIntegracionJuntaValidaArt4 1 1 true = false ∧
    esIntegracionJuntaValidaArt4 2 1 true = true ∧
    esIntegracionJuntaValidaArt4 3 1 true = false ∧
    esIntegracionJuntaValidaArt4 2 0 true = false ∧
    esIntegracionJuntaValidaArt4 2 2 true = false ∧
    plazoMaximoTotalFideicomisoArt4 0 = ⟨3⟩ ∧
    plazoMaximoTotalFideicomisoArt4 1 = ⟨6⟩ ∧
    plazoMaximoTotalFideicomisoArt4 2 = ⟨9⟩ ∧
    plazoMaximoTotalFideicomisoArt4 3 = ⟨9⟩ ∧
    sancionFiduciariaIncumpleArt4 true = true ∧
    -- Art. 5 y Art. 6
    transferenciaActivosEnPlazoArt5 true ⟨60⟩ true = true ∧
    transferenciaActivosEnPlazoArt5 true ⟨61⟩ true = false ∧
    procedeEnajenacionBienesArt6 true true true = true ∧
    -- Art. 7 (119/120/121 días)
    estaEnTerminoPagoArt7 false ⟨119⟩ ⟨30⟩ = true ∧
    estaEnTerminoPagoArt7 false ⟨120⟩ ⟨30⟩ = true ∧
    estaEnTerminoPagoArt7 false ⟨121⟩ ⟨30⟩ = false ∧
    pagoCuentasPorCobrarValidoArt7 true true true false = true ∧
    -- Art. 8
    pasivoCubiertoPorFideicomisoArt8 .reflejadoEnEstadosAuditados false = true ∧
    pasivoCubiertoPorFideicomisoArt8 .reflejadoEnEstadosAuditados true = false ∧
    entidadPublicaDebeAceptarBienesArt8 true true = true := by
  decide

example :
    -- Art. 9 (los 5 rangos de prelación y cascada)
    rangoPrelacionArt9 .trabajadores = 1 ∧
    rangoPrelacionArt9 .iess = 2 ∧
    rangoPrelacionArt9 .sriYPublico = 3 ∧
    rangoPrelacionArt9 .cesPlanContingencia = 4 ∧
    rangoPrelacionArt9 .privadosOtros = 5 ∧
    precedeEnPrelacionArt9 .trabajadores .iess = true ∧
    precedeEnPrelacionArt9 .privadosOtros .cesPlanContingencia = false ∧
    (distribuirPrelacionArt9 ⟨1000⟩ ⟨600⟩ ⟨300⟩ ⟨200⟩ ⟨100⟩ ⟨100⟩).pagadoSRIPublico = ⟨100⟩ ∧
    -- Art. 10 (consanguinidad 4 y afinidad 2)
    esPersonaVinculadaArt10 .externoSinCargo false 0 0 = false ∧
    esPersonaVinculadaArt10 .externoSinCargo false 3 0 = true ∧
    esPersonaVinculadaArt10 .externoSinCargo false 4 0 = true ∧
    esPersonaVinculadaArt10 .externoSinCargo false 5 0 = false ∧
    esPersonaVinculadaArt10 .externoSinCargo false 0 1 = true ∧
    esPersonaVinculadaArt10 .externoSinCargo false 0 2 = true ∧
    esPersonaVinculadaArt10 .externoSinCargo false 0 3 = false ∧
    cuentaPorPagarExtinguidaArt10 true = true ∧
    -- Art. 11 y Art. 12 (59/60/61 días)
    extinguidaPorCompensacionArt11 true true true = true ∧
    acreenciaExtinguidaPorNoReclamoArt12 .otroAcreedor ⟨59⟩ false = false ∧
    acreenciaExtinguidaPorNoReclamoArt12 .otroAcreedor ⟨60⟩ false = false ∧
    acreenciaExtinguidaPorNoReclamoArt12 .otroAcreedor ⟨61⟩ false = true ∧
    -- Art. 13 y Art. 14
    gastoFideicomisoAutorizadoArt13 .creditoBancaPublica true = true ∧
    destinoRecursosEnajenacionArt14 false true true = true ∧
    -- Art. 15 (59/60/61 días; 5/6/7 meses)
    informeExcedentesEnPlazoArt15 ⟨59⟩ = true ∧
    informeExcedentesEnPlazoArt15 ⟨60⟩ = true ∧
    informeExcedentesEnPlazoArt15 ⟨61⟩ = false ∧
    transferenciaExcedentesEnPlazoArt15 ⟨5⟩ = true ∧
    transferenciaExcedentesEnPlazoArt15 ⟨6⟩ = true ∧
    transferenciaExcedentesEnPlazoArt15 ⟨7⟩ = false ∧
    -- Art. 16, 17, 18
    procedeSubsanacionErrorFormaArt16 true true true = true ∧
    requisitosPreviosLiquidacionArt17 true true = true ∧
    administradorTemporalResponsableArt18 true true = true := by
  decide

example :
    -- DG1 (fecha de corte 2012-04-11)
    sucesorEnDerechoDG1 .fideicomisoOJuntaOFiduciaria = false ∧
    responsablePersonalObligacionDG1 (.exPromotorOPatrocinadorORepLegal ⟨2012, 4, 11⟩) false true = true ∧
    responsablePersonalObligacionDG1 (.exPromotorOPatrocinadorORepLegal ⟨2012, 4, 12⟩) false true = false ∧
    -- DG2 (5/6/7 meses) y DG3 (11/12/13 meses)
    informeAsambleaEnPlazoDG2 ⟨5⟩ true = true ∧
    informeAsambleaEnPlazoDG2 ⟨6⟩ true = true ∧
    informeAsambleaEnPlazoDG2 ⟨7⟩ true = false ∧
    estadosFinancierosAnualesEnPlazoDG3 true ⟨11⟩ true true = true ∧
    estadosFinancierosAnualesEnPlazoDG3 true ⟨12⟩ true true = true ∧
    estadosFinancierosAnualesEnPlazoDG3 true ⟨13⟩ true true = false ∧
    -- DG4, DG5, DG6 (ESPJ 2017-06-02)
    inscripcionUnilateralFideicomisoPermitidaDG4 true false = true ∧
    sujetoAControlCGEDG5 true = true ∧
    aplicaRegimenExtincionTotalDG6 .espjAdherenteDG6 ⟨2017, 6, 2⟩ = true ∧
    aplicaRegimenExtincionTotalDG6 .espjAdherenteDG6 ⟨2017, 6, 1⟩ = false ∧
    -- DG7 (4/5/6 años; señalamientos 0, 1, 2, 11, 12 para tasa 1000 bps y tope 10000 bps) y DG8
    cumpleVentaDirectaDG7 true true true ⟨4⟩ = false ∧
    cumpleVentaDirectaDG7 true true true ⟨5⟩ = true ∧
    cumpleVentaDirectaDG7 true true true ⟨6⟩ = true ∧
    tasaDescuentoRemateBpsDG7 0 = ⟨0⟩ ∧
    tasaDescuentoRemateBpsDG7 1 = ⟨0⟩ ∧
    tasaDescuentoRemateBpsDG7 2 = ⟨1000⟩ ∧
    tasaDescuentoRemateBpsDG7 11 = ⟨10000⟩ ∧
    tasaDescuentoRemateBpsDG7 12 = ⟨10000⟩ ∧
    precioBaseRemateDG7 ⟨100000⟩ ⟨75000⟩ 2 = ⟨90000⟩ ∧
    precioBaseRemateDG7 ⟨100000⟩ ⟨75000⟩ 5 = ⟨75000⟩ ∧
    precioVentaDirectaComodatariaDG8 ⟨75000⟩ = ⟨75000⟩ ∧
    -- DT1 (29/30/31 días), DT2 (89/90/91 días), DT3
    transferenciaArchivosCESEnPlazoDT1 ⟨29⟩ = true ∧
    transferenciaArchivosCESEnPlazoDT1 ⟨30⟩ = true ∧
    transferenciaArchivosCESEnPlazoDT1 ⟨31⟩ = false ∧
    repatriacionActivosEnPlazoDT2 ⟨89⟩ = true ∧
    repatriacionActivosEnPlazoDT2 ⟨90⟩ = true ∧
    repatriacionActivosEnPlazoDT2 ⟨91⟩ = false ∧
    procedeSuspensionPorNoRepatriarDT2 false = true ∧
    fideicomisoContinuaDT3 true = true ∧
    exentoResponsabilidadPlazo2018DT3 true true = true ∧
    -- DRU (LOES: Art. 24b, Art. 30, Art. 169w, DT28 4/5/6 años, DT29 8/9/10 meses)
    cumpleObligacionesArt24bLOES ⟨true, true, true, true, true, true, true, true, true, true, true⟩ = true ∧
    cumpleObligacionesArt30LOES ⟨true, true, true, true, true, true⟩ = true ∧
    procedeSuspensionRecursosArt169wLOES true true = true ∧
    usoSaldosBecasParticularesEnPlazoDT28 ⟨4⟩ = true ∧
    usoSaldosBecasParticularesEnPlazoDT28 ⟨5⟩ = true ∧
    usoSaldosBecasParticularesEnPlazoDT28 ⟨6⟩ = false ∧
    cumplimientoEscalaParticularesEnPlazoDT29 ⟨8⟩ = true ∧
    cumplimientoEscalaParticularesEnPlazoDT29 ⟨9⟩ = true ∧
    cumplimientoEscalaParticularesEnPlazoDT29 ⟨10⟩ = false ∧
    -- DD2 y DFU
    normaDerogadaPorOposicionDD2 .decretoReglamento true = true ∧
    normaDerogadaPorOposicionDD2 .constitucion true = false ∧
    leyVigenteDesdeRO true ⟨2016, 12, 30⟩ ⟨2016, 12, 30⟩ = true ∧
    leyVigenteDesdeRO true ⟨2016, 12, 29⟩ ⟨2016, 12, 30⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ExtincionDeUniversidadesYEscuelasPolitecnica
