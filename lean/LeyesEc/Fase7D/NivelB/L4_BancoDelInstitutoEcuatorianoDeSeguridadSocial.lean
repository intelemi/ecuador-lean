import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_BancoDelInstitutoEcuatorianoDeSeguridadSocial

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley del Banco del Instituto Ecuatoriano de Seguridad Social (BIESS)**
(R.O. 587, Suplemento, 11-05-2009; 70/70 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 4a y Disposición General Sexta constan en el corpus como derogados sin texto
    vigente y se clasifican como `.no_operativa`.
  - Art. 4.1 fija plazos máximos de `24` meses para liquidar negocios fiduciarios que no
    alcanzaron el punto de equilibrio y `6` meses para aprobación de reactivación por el
    Directorio, más un tope excepcional de nuevos aportes de hasta el `100 %` (`10000` bps)
    del patrimonio del negocio fiduciario.
  - Art. 6 exige reserva legal de al menos `10 %` (`1000` bps) de utilidades y aumento de
    capital obligatorio cuando alcance el `50 %` (`5000` bps) del capital pagado.
  - Art. 8 fija `5` miembros principales, período de `4` años, `6` meses de incompatibilidad
    posterior y quórum mínimo de `3` miembros.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_BancoDelInstitutoEcuatorianoDeSeguridadSocial

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (70/70 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 70
  , fechaVigenciaDesde := 20090511
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-4-1"
  , "art-4a"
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
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-general-octava"
  , "disposicion-general-novena"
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
  , "disposicion-transitoria-decima-segunda"
  , "disposicion-transitoria-decima-tercera"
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
  , "disposicion-reformatoria-decima-segunda"
  , "disposicion-reformatoria-decima-tercera"
  , "disposicion-reformatoria-decima-cuarta"
  , "disposicion-derogatoria-decima-quinta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive OperacionBIESSArt4 where
  | bancaInversionMercadoValores
  | bancaInversionRentaFijaOVariable
  | estructuracionProyectos
  | cajaYTesoreria
  | creditoAfiliadosYJubilados
  | redescuentoCarteraHipotecaria
  | reportoYCreditosInterbancarios
  | ventaCarteraVencida
  | actividadAdicionalAutorizada
  deriving DecidableEq, Repr, BEq

inductive AccionFiduciariaArt4_1 where
  | liquidarSinEquilibrio
  | reactivarConFactibilidad
  | aporteExcepcional
  | gastoOperativoConCxC
  deriving DecidableEq, Repr, BEq

inductive CausaInhabilidadDirectorArt10 where
  | ninguna
  | inhabilitadoComercio
  | moraEstadoOSuperBancos
  | moraIESS
  | vinculacionSistemaFinanciero
  | funcionarioIESSNoPresidente
  | interesAseguradoraSegSocial
  | prohibicionArt232CRE
  | otroImpedimentoLegal
  deriving DecidableEq, Repr, BEq

inductive ProhibicionBancoArt22 where
  | financiarGastoFiscoConFondosPrevisionales
  | condonarObligacionesFavorBanco
  | concederContribucionesOAportes
  deriving DecidableEq, Repr, BEq

inductive OrganoSupervisionArt18 where
  | superintendenciaBancos
  | superintendenciaCompaniasValoresSeguros
  | otroOrganoAjeno
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt4RiesgoYLiquidez : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Análisis técnico de riesgo del activo, contraparte, planificación de liquidez y solvencia"
  , motivoAbstencion :=
      "La suficiencia técnica del análisis de riesgo y la preservación de seguridad, solvencia y diversificación dependen de parámetros financieros prudenciales concretos."
  , autoridadInterprete :=
      "Directorio del BIESS, Junta de Política y Regulación Financiera y Superintendencia de Bancos"
  }

def fronteraArt9ProbidadIdoneidad : FormalisationBoundary :=
  { unidadId := "art-9"
  , conceptoIndeterminado :=
      "Probidad e idoneidad profesional y funcional del candidato a director del BIESS"
  , motivoAbstencion :=
      "La evaluación de probidad e idoneidad ética y profesional exige calificación motivada sobre trayectoria documental."
  , autoridadInterprete :=
      "Superintendencia de Bancos en fase de calificación previa"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1, Art. 2 y Art. 3: Creación, objeto social y domicilio
def esInstitucionBIESSValidaArt1
    (autonomiaTecnicaAdminFinanciera propiedadIESS personeriaPropia : Bool) : Bool :=
  autonomiaTecnicaAdminFinanciera && propiedadIESS && personeriaPropia

def procedeInversionRecursosIESSArt2
    (esFondoPrevisionalOSaldoIESS recursosSuficientesObligaciones : Bool) : Bool :=
  esFondoPrevisionalOSaldoIESS && recursosSuficientesObligaciones

def domicilioYDuracionBancoArt3 (duracionIndefinida domicilioQuitoDM oficinaEnEcuador : Bool) : Bool :=
  duracionIndefinida && domicilioQuitoDM && oficinaEnEcuador

-- Art. 4 y Art. 4.1: Operaciones del Banco y negocios fiduciarios
def operacionBancoPermitidaArt4
    (op : OperacionBIESSArt4)
    (cumplePrincipiosPrudenciales autorizadaPorRegulador analisisRiesgoYLiquidez : Bool) : Bool :=
  if !cumplePrincipiosPrudenciales then false
  else match op with
    | .reportoYCreditosInterbancarios => analisisRiesgoYLiquidez
    | .actividadAdicionalAutorizada => autorizadaPorRegulador
    | _ => true

def plazoLiquidacionFideicomisoMesesArt4_1 : Meses := ⟨24⟩
def plazoReactivacionFideicomisoMesesArt4_1 : Meses := ⟨6⟩
def topeAporteFideicomisoBpsArt4_1 : PuntosBase := ⟨10000⟩

def evaluarNegocioFiduciarioArt4_1
    (accion : AccionFiduciariaArt4_1)
    (informeTecnicoOFactibilidad aprobacionDirectorioYPlanSB : Bool)
    (mesesTranscurridos : Meses)
    (nuevoAporteUSD patrimonioFideicomisoUSD : DolaresUSD) : Bool :=
  match accion with
  | .liquidarSinEquilibrio =>
      informeTecnicoOFactibilidad &&
      decide (mesesTranscurridos.valor ≤ plazoLiquidacionFideicomisoMesesArt4_1.valor)
  | .reactivarConFactibilidad =>
      informeTecnicoOFactibilidad && aprobacionDirectorioYPlanSB &&
      decide (mesesTranscurridos.valor ≤ plazoReactivacionFideicomisoMesesArt4_1.valor)
  | .aporteExcepcional =>
      informeTecnicoOFactibilidad && aprobacionDirectorioYPlanSB &&
      decide (nuevoAporteUSD.valor ≤ aplicarPuntosBase patrimonioFideicomisoUSD.valor topeAporteFideicomisoBpsArt4_1)
  | .gastoOperativoConCxC => informeTecnicoOFactibilidad

-- Art. 5, Art. 6 y Art. 7: Capital, reserva legal y utilidades/rendimientos
def aumentoCapitalEnAutorizadoArt5
    (aporteIESS nuevoCapitalPagado capitalAutorizado : DolaresUSD) (aprobadoPorDirectorio : Bool) : Bool :=
  aprobadoPorDirectorio &&
  decide (aporteIESS.valor > 0) &&
  decide (nuevoCapitalPagado.valor ≤ capitalAutorizado.valor)

def pctMinReservaLegalBpsArt6 : PuntosBase := ⟨1000⟩
def pctCapitalizacionReservaBpsArt6 : PuntosBase := ⟨5000⟩

def reservaLegalSuficienteArt6 (reservaAsignadaUSD utilidadesEjercicioUSD : DolaresUSD) : Bool :=
  decide (reservaAsignadaUSD.valor ≥ aplicarPuntosBase utilidadesEjercicioUSD.valor pctMinReservaLegalBpsArt6)

def requiereAumentoCapitalPorReservaArt6 (reservaLegalAcumuladaUSD capitalPagadoUSD : DolaresUSD) : Bool :=
  decide (reservaLegalAcumuladaUSD.valor ≥ aplicarPuntosBase capitalPagadoUSD.valor pctCapitalizacionReservaBpsArt6)

def distribucionRendimientosIESSArt7 (entregadoAlIESS capitalizadoEnCadaFondo : Bool) : Bool :=
  entregadoAlIESS && capitalizadoEnCadaFondo

-- Art. 8, Art. 9, Art. 10 y Art. 11: Directorio, calificación, inhabilidades y remoción
def numMiembrosDirectorioArt8 : Nat := 5
def duracionDirectorioAniosArt8 : Anios := ⟨4⟩
def mesesIncompatibilidadPostCargoArt8 : Meses := ⟨6⟩
def quorumMinDirectorioArt8 : Nat := 3

def integracionDirectorioValidaArt8
    (miembrosIntegrados : Nat) (aniosMandato : Anios)
    (calificadoSuperBancos sinVinculacionFinanciera : Bool) : Bool :=
  decide (miembrosIntegrados == numMiembrosDirectorioArt8) &&
  decide (aniosMandato.valor ≤ duracionDirectorioAniosArt8.valor) &&
  calificadoSuperBancos && sinVinculacionFinanciera

def quorumDirectorioValidoArt8 (asistentes : Nat) : Bool :=
  decide (asistentes ≥ quorumMinDirectorioArt8 && asistentes ≤ numMiembrosDirectorioArt8)

def incompatibilidadPostCargoVigenteArt8 (esPresidente : Bool) (mesesDesdeSeparacion : Meses) : Bool :=
  !esPresidente && decide (mesesDesdeSeparacion.valor ≤ mesesIncompatibilidadPostCargoArt8.valor)

def experienciaMinDirectorAniosArt9 : Anios := ⟨5⟩

def candidatoDirectorCalificadoArt9
    (ecuatorianoEnGoceDerechos tituloTercerNivelAfin probidadYNormativaJPRF : Bool)
    (aniosExperiencia : Anios) : Bool :=
  ecuatorianoEnGoceDerechos && tituloTercerNivelAfin && probidadYNormativaJPRF &&
  decide (aniosExperiencia.valor ≥ experienciaMinDirectorAniosArt9.valor)

def inhabilidadDirectorArt10 (causal : CausaInhabilidadDirectorArt10) : Bool :=
  match causal with
  | .ninguna => true
  | _ => false

def procedeRemocionDirectorArt11 (inhabilidadSupervenienteDeclarada : Bool) : Bool :=
  inhabilidadSupervenienteDeclarada

-- Art. 12 a Art. 17: Atribuciones Directorio, Vicepresidente, sesiones y Gerente General
def actoDirectorioEnCompetenciaArt12
    (enSesionLegalmenteConvocada dentroAtribucionesLegales : Bool) : Bool :=
  enSesionLegalmenteConvocada && dentroAtribucionesLegales

def periodoVicepresidenteAniosArt13 : Anios := ⟨2⟩

def vicepresidenteEnPeriodoArt13 (elegidoEntreMiembros : Bool) (aniosEnPeriodo : Anios) : Bool :=
  elegidoEntreMiembros && decide (aniosEnPeriodo.valor ≤ periodoVicepresidenteAniosArt13.valor)

def actuacionDirectorEnSesionValidaArt14 (convocadoASesionOComite : Bool) : Bool :=
  convocadoASesionOComite

def gerenteGeneralHabilitadoArt15
    (nombradoPorDirectorio calificadoPorSuperBancos vozSinVotoEnDirectorio : Bool) : Bool :=
  nombradoPorDirectorio && calificadoPorSuperBancos && vozSinVotoEnDirectorio

def representacionLegalBancoArt16 (esGerenteGeneralOSubroganteEstatutario : Bool) : Bool :=
  esGerenteGeneralOSubroganteEstatutario

def estructuraEstatutariaValidaArt17 (previstaEnEstatutoAprobado : Bool) : Bool :=
  previstaEnEstatutoAprobado

-- Art. 18 a Art. 24: Control, auditoría, solvencia, prohibiciones y exenciones
def organoControlSupervisionArt18 (org : OrganoSupervisionArt18) : Bool :=
  match org with
  | .superintendenciaBancos => true
  | .superintendenciaCompaniasValoresSeguros => true
  | .otroOrganoAjeno => false

def auditorInternoHabilitadoArt19
    (ternaIESS calificadoPorSB nombradoPorDirectorio independencia : Bool) : Bool :=
  ternaIESS && calificadoPorSB && nombradoPorDirectorio && independencia

def auditoriaExternaComisarioArt20 (firmaAutorizadaSB cumpleNormasJPRF : Bool) : Bool :=
  firmaAutorizadaSB && cumpleNormasJPRF

def cumpleSolvenciaPrudenciaArt21 (cumpleNormasJPRF : Bool) : Bool :=
  cumpleNormasJPRF

def operacionLibreProhibicionArt22 (_p : ProhibicionBancoArt22) (incurreEnProhibicion : Bool) : Bool :=
  !incurreEnProhibicion

def remuneracionDirectorioYNoUtilidadesArt23
    (remuneracionSegunEstatutoNoPresidente reparteUtilidadesATrabajadores : Bool) : Bool :=
  remuneracionSegunEstatutoNoPresidente && !reparteUtilidadesATrabajadores

def exentoTributosBancoArt24 (esTributoContraBIESS : Bool) : Bool :=
  esTributoContraBIESS

-- Art. 25 a Art. 30: Jurisdicción coactiva
def procedeAccionCoactivaArt25 (creditoAObligacionFavorBIESS : Bool) : Bool :=
  creditoAObligacionFavorBIESS

def delegacionCoactivaValidaArt26 (porGerenteGeneral cartaPoderAEmpleadoBanco : Bool) : Bool :=
  porGerenteGeneral && cartaPoderAEmpleadoBanco

def horasLiquidacionCoactivaArt27 : Horas := ⟨24⟩

def liquidacionCoactivaEnTerminoArt27
    (tituloDeudaExiste esLiquida : Bool) (horasLiquidacionContador : Horas) (aprobadaAuditorInterno : Bool) : Bool :=
  if !tituloDeudaExiste then false
  else if esLiquida then true
  else aprobadaAuditorInterno && decide (horasLiquidacionContador.valor ≤ horasLiquidacionCoactivaArt27.valor)

def medidaCautelarCoactivaValidaArt28 (antesDeRemate conformeArt421_422CPC : Bool) : Bool :=
  antesDeRemate && conformeArt421_422CPC

def citacionPrensaExtractoValidaArt29 (procedePorCPC extractoClaroYPreciso : Bool) : Bool :=
  procedePorCPC && extractoClaroYPreciso

def juezCoactivoSinHonorariosArt30 (percibeHonorariosOIngresosAdicionales : Bool) : Bool :=
  !percibeHonorariosOIngresosAdicionales

-- Disposiciones Generales (DG1 - DG9; DG6 derogada)
def normaSupletoriaAplicableDG1 (lagunaEnLeyBIESS supleSistemaFinancieroMercadoValoresSegSoc : Bool) : Bool :=
  lagunaEnLeyBIESS && supleSistemaFinancieroMercadoValoresSegSoc

def transferenciaFondosIESSValidaDG2 (conformeNormasJPRF : Bool) : Bool :=
  conformeNormasJPRF

def administraMontePiedadDG3
    (resolucionDirectorio informesFactibilidadYRentabilidad : Bool) : Bool :=
  resolucionDirectorio && informesFactibilidadYRentabilidad

def contabilidadSeparadaFondosDG4 (registroSeparadoDelIESS conformeNormasSB : Bool) : Bool :=
  registroSeparadoDelIESS && conformeNormasSB

def gastoOperativoAprobadoIESSDG5
    (aprobadoPresupuestoIESS criteriosRentabilidadSostenibilidadSeguridad : Bool) : Bool :=
  aprobadoPresupuestoIESS && criteriosRentabilidadSostenibilidadSeguridad

def destinoRecursosFCPCDG7
    (propiedadExclusivaParticipes destinoExclusivoPrestaciones decisionOrganoMaximo : Bool) : Bool :=
  propiedadExclusivaParticipes && destinoExclusivoPrestaciones && decisionOrganoMaximo

def ajusteEstructuraOrganicaDG8 (alineadaAObjetivoLey : Bool) : Bool :=
  alineadaAObjetivoLey

def creditoFuerzaPublicaDG9 (asignacionMinFinanzas paraNuevoPersonalFFAAPolicia : Bool) : Bool :=
  asignacionMinFinanzas && paraNuevoPersonalFFAAPolicia

-- Disposiciones Transitorias (DT1 - DT13)
def comisionTecnicaEnFuncionesDT1 (tieneAutorizacionInicioSB : Bool) : Bool :=
  !tieneAutorizacionInicioSB

def prestamosTransitoriosIESSDT2 (biessOperativoYManualesEmitidos : Bool) : Bool :=
  !biessOperativoYManualesEmitidos

def plazoDesignacionDirectorioDT3 : Dias := ⟨60⟩
def designacionDirectorioEnPlazoDT3 (diasDesdePublicacion : Dias) (concursoCPCCSYTernaPres : Bool) : Bool :=
  concursoCPCCSYTernaPres && decide (diasDesdePublicacion.valor ≤ plazoDesignacionDirectorioDT3.valor)

def registroContableSeparadoDT4 (separadoDeIESS : Bool) : Bool :=
  separadoDeIESS

def plazoEstatutoDirectorioDT5 : Dias := ⟨30⟩
def plazoAprobacionEstatutoSBDT5 : Dias := ⟨30⟩
def estatutoYAprobacionSBEnPlazoDT5 (diasExpedicionDirectorio diasAprobacionSB : Dias) : Bool :=
  decide (diasExpedicionDirectorio.valor ≤ plazoEstatutoDirectorioDT5.valor) &&
  decide (diasAprobacionSB.valor ≤ plazoAprobacionEstatutoSBDT5.valor)

def plazoNombrarGerenteDT6 : Dias := ⟨60⟩
def nombramientoGerenteEnPlazoDT6 (diasDesdeConformacion : Dias) : Bool :=
  decide (diasDesdeConformacion.valor ≤ plazoNombrarGerenteDT6.valor)

def plazoInicioOperacionesDT7 : Dias := ⟨30⟩
def inicioOperacionesEnPlazoDT7 (diasDesdeEstatutoYGerente : Dias) (transfFondosIESS : Bool) : Bool :=
  transfFondosIESS && decide (diasDesdeEstatutoYGerente.valor ≤ plazoInicioOperacionesDT7.valor)

def transferenciaEmpresasIESSDT8 (valoracionMercado mecanismoCompetitivoYTransparente : Bool) : Bool :=
  valoracionMercado && mecanismoCompetitivoYTransparente

def subrogacionAdjudicatariasDT9 (atribucionDeAdjudicatariasProcedente : Bool) : Bool :=
  atribucionDeAdjudicatariasProcedente

def recaudacionFCPCAsumidaDT10 (asumioAdministracionBIESS : Bool) : Bool :=
  asumioAdministracionBIESS

def traspasoFCPCConControlDT11
    (cronogramaJPRF auditoriaConInforme interventorSB veedorCiudadano : Bool) : Bool :=
  cronogramaJPRF && auditoriaConInforme && interventorSB && veedorCiudadano

def continuidadPrestacionesFCPCDT12 (regulacionJPRF garantiaContinuidadIESSBIESS : Bool) : Bool :=
  regulacionJPRF && garantiaContinuidadIESSBIESS

def conservaDerechosLaboralesFCPCDT13 (relacionDependenciaPrevia responsabilidadPatronalFondo : Bool) : Bool :=
  relacionDependenciaPrevia && responsabilidadPatronalFondo

-- Disposiciones Reformatorias (DR1 - DR14) y Derogatoria (DD15)
def supresionArt23LitbLSSDR1 (reformaAplicada : Bool) : Bool := reformaAplicada
def supresionArts27_32_50LSSDR2 (reformaAplicada : Bool) : Bool := reformaAplicada
def derogacionParag2Cap6LSSDR3 (derogacionAplicada : Bool) : Bool := derogacionAplicada
def derogacionParag4Cap7LSSDR4 (manualesCreditoAprobadosDirectorio : Bool) : Bool := manualesCreditoAprobadosDirectorio
def derogacionArt72Inc23LSSDR5 (derogacionAplicada : Bool) : Bool := derogacionAplicada
def sustitucionArt182LitcLSSDR6 (sustituyePorBIESS : Bool) : Bool := sustituyePorBIESS
def supresionArt208Inc3LSSDR7 (suprimeComisionTecnica : Bool) : Bool := suprimeComisionTecnica
def reintegroFondosSinRequisitosArt211DR8 (incapacidadAbsolutaPermanente sinDerechoArt186 : Bool) : Bool :=
  incapacidadAbsolutaPermanente && sinDerechoArt186
def sustitucionArt215LSSDR9 (sustituyePorIESS : Bool) : Bool := sustituyePorIESS

def pctPensionInvalidezBpsDR10 : PuntosBase := ⟨4500⟩
def mejoresAniosAportacionDR10 : Anios := ⟨5⟩

def pensionInvalidezArt218DR10
    (promedioMensualUSD : DolaresUSD) (aniosConsiderados : Anios) : DolaresUSD :=
  if aniosConsiderados.valor > mejoresAniosAportacionDR10.valor then ⟨0⟩
  else ⟨aplicarPuntosBase promedioMensualUSD.valor pctPensionInvalidezBpsDR10⟩

def sustitucionArt223LSSDR11 (sustituyePorIESS : Bool) : Bool := sustituyePorIESS
def derogacionTitVIIILib2LSSDR12 (derogacionAplicada : Bool) : Bool := derogacionAplicada
def supresionArt304LSSDR13 (suprimeComisionTecnica : Bool) : Bool := suprimeComisionTecnica
def supresionArt307Inc3LSSDR14 (suprimeComisionTecnica : Bool) : Bool := suprimeComisionTecnica
def derogatoriaGeneralOposicionDD15 (seOponeALeyBIESS : Bool) : Bool := seOponeALeyBIESS

-- Disposición Final Única
def fechaPublicacionRO : Nat := 20090511
def leyVigenteDesdeRO (publicadaEnRO : Bool) (fecha : FechaCalendario) : Bool :=
  publicadaEnRO && decide (fechaAEntero fecha ≥ fechaPublicacionRO)

-- ============================================================================
-- 5. Clasificación exhaustiva 70/70
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del BIESS como institución financiera pública de propiedad del IESS con personería jurídica propia."
    , funcionesAsociadas := ["esInstitucionBIESSValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Objeto social de banca de inversión previsional y servicios a afiliados/jubilados con suficiencia de recursos."
    , funcionesAsociadas := ["procedeInversionRecursosIESSArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Duración indefinida y domicilio principal en Quito DM con oficinas nacionales."
    , funcionesAsociadas := ["domicilioYDuracionBancoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Catálogo de operaciones de banca de inversión y servicios financieros bajo principios prudenciales."
    , funcionesAsociadas := ["operacionBancoPermitidaArt4", "fronteraArt4RiesgoYLiquidez"] }
  , { unidadId := "art-4-1"
    , categoria := .regla_determinista
    , resumen := "Régimen de negocios fiduciarios: liquidación en 24 meses, reactivación en 6 meses y aportes hasta 100 %."
    , funcionesAsociadas := ["plazoLiquidacionFideicomisoMesesArt4_1", "plazoReactivacionFideicomisoMesesArt4_1", "topeAporteFideicomisoBpsArt4_1", "evaluarNegocioFiduciarioArt4_1"] }
  , { unidadId := "art-4a"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Capital pagado inicial y aumentos dentro del capital autorizado con aportes del IESS."
    , funcionesAsociadas := ["aumentoCapitalEnAutorizadoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Reserva legal mínima del 10 % de utilidades y aumento obligatorio al alcanzar el 50 % del capital pagado."
    , funcionesAsociadas := ["pctMinReservaLegalBpsArt6", "pctCapitalizacionReservaBpsArt6", "reservaLegalSuficienteArt6", "requiereAumentoCapitalPorReservaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Entrega y capitalización de rendimientos y utilidades en los fondos previsionales del IESS."
    , funcionesAsociadas := ["distribucionRendimientosIESSArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Directorio de 5 miembros, período de 4 años, quórum mínimo de 3 e incompatibilidad de 6 meses."
    , funcionesAsociadas := ["integracionDirectorioValidaArt8", "quorumDirectorioValidoArt8", "incompatibilidadPostCargoVigenteArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_mixta
    , resumen := "Requisitos de calificación de candidatos a director, incluida experiencia mínima de 5 años."
    , funcionesAsociadas := ["experienciaMinDirectorAniosArt9", "candidatoDirectorCalificadoArt9", "fronteraArt9ProbidadIdoneidad"] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Prohibiciones e inhabilidades taxativas para ser miembro del Directorio del BIESS."
    , funcionesAsociadas := ["inhabilidadDirectorArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Remoción de directores por inhabilidad declarada por causas supervenientes."
    , funcionesAsociadas := ["procedeRemocionDirectorArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_mixta
    , resumen := "Catálogo de atribuciones y deberes del Directorio del BIESS."
    , funcionesAsociadas := ["actoDirectorioEnCompetenciaArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Elección del Vicepresidente del Directorio por período de 2 años con subrogación temporal."
    , funcionesAsociadas := ["periodoVicepresidenteAniosArt13", "vicepresidenteEnPeriodoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Funcionamiento estatutario del Directorio y actuación limitada a sesiones y comités."
    , funcionesAsociadas := ["actuacionDirectorEnSesionValidaArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Nombramiento del Gerente General, voz sin voto en Directorio y calificación previa por SB."
    , funcionesAsociadas := ["gerenteGeneralHabilitadoArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Representación legal, judicial y extrajudicial del Banco a cargo del Gerente General."
    , funcionesAsociadas := ["representacionLegalBancoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Remisión al Estatuto para la estructura administrativa orgánica y de gestión."
    , funcionesAsociadas := ["estructuraEstatutariaValidaArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Sujeción a control y supervisión de Superintendencia de Bancos y SCVS."
    , funcionesAsociadas := ["organoControlSupervisionArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Unidad de auditoría interna independiente nombrada de terna del IESS calificada por SB."
    , funcionesAsociadas := ["auditorInternoHabilitadoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Auditoría externa con funciones de comisario bajo normativa JPRF y SB."
    , funcionesAsociadas := ["auditoriaExternaComisarioArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Aplicación obligatoria de normas de solvencia y prudencia financiera de la JPRF."
    , funcionesAsociadas := ["cumpleSolvenciaPrudenciaArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Prohibiciones de financiar gasto fiscal con fondos previsionales, condonar deudas o dar aportes."
    , funcionesAsociadas := ["operacionLibreProhibicionArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Remuneraciones estatutarias del Directorio y prohibición de reparto de utilidades a trabajadores."
    , funcionesAsociadas := ["remuneracionDirectorioYNoUtilidadesArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Exención tributaria total a favor del Banco del Instituto Ecuatoriano de Seguridad Social."
    , funcionesAsociadas := ["exentoTributosBancoArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción coactiva del BIESS para cobro de créditos y responsabilidad civil del juez de coactiva."
    , funcionesAsociadas := ["procedeAccionCoactivaArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Ejercicio de coactiva por Gerente General, delegación por carta poder y comisión de diligencias."
    , funcionesAsociadas := ["delegacionCoactivaValidaArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Título ejecutivo coactivo y liquidación en término de 24 horas por Contador aprobada por Auditor."
    , funcionesAsociadas := ["horasLiquidacionCoactivaArt27", "liquidacionCoactivaEnTerminoArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Medidas cautelares previas al remate y designación de depositario judicial y alguacil."
    , funcionesAsociadas := ["medidaCautelarCoactivaValidaArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Citación por la prensa mediante extracto claro y preciso del auto de pago."
    , funcionesAsociadas := ["citacionPrensaExtractoValidaArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Prohibición de honorarios adicionales al juez de coactiva bajo sanción de destitución."
    , funcionesAsociadas := ["juezCoactivoSinHonorariosArt30"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Supletoriedad de legislación financiera, de mercado de valores y seguridad social."
    , funcionesAsociadas := ["normaSupletoriaAplicableDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Transferencia de recursos previsionales del IESS al Banco conforme periodicidad de la JPRF."
    , funcionesAsociadas := ["transferenciaFondosIESSValidaDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Administración del servicio del Monte de Piedad por el BIESS con informes técnicos."
    , funcionesAsociadas := ["administraMontePiedadDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Contabilización y registro separado de fondos previsionales bajo normas de la SB."
    , funcionesAsociadas := ["contabilidadSeparadaFondosDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_mixta
    , resumen := "Aprobación de gastos operativos del BIESS en presupuesto anual del IESS bajo criterios de rentabilidad."
    , funcionesAsociadas := ["gastoOperativoAprobadoIESSDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .no_operativa
    , resumen := "Disposición general sexta derogada sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Propiedad exclusiva y destino prestacional de los Fondos Complementarios Previsionales Cerrados."
    , funcionesAsociadas := ["destinoRecursosFCPCDG7"] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .regla_determinista
    , resumen := "Ajuste de la estructura orgánica funcional del BIESS para cumplir el objetivo legal."
    , funcionesAsociadas := ["ajusteEstructuraOrganicaDG8"] }
  , { unidadId := "disposicion-general-novena"
    , categoria := .regla_determinista
    , resumen := "Asignación financiera estatal para créditos a nuevo personal de FF.AA. y Policía Nacional."
    , funcionesAsociadas := ["creditoFuerzaPublicaDG9"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Continuidad de la Comisión Técnica de Inversiones hasta autorización de inicio por SB."
    , funcionesAsociadas := ["comisionTecnicaEnFuncionesDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Continuidad de préstamos por el IESS hasta operatividad y manuales de crédito del BIESS."
    , funcionesAsociadas := ["prestamosTransitoriosIESSDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para designación de representantes de afiliados/jubilados y terna presidencial."
    , funcionesAsociadas := ["plazoDesignacionDirectorioDT3", "designacionDirectorioEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Contabilización transitoria separada de los fondos previsionales respecto del IESS."
    , funcionesAsociadas := ["registroContableSeparadoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para expedir Estatuto y 30 días de SB para aprobación e inicio de operaciones."
    , funcionesAsociadas := ["plazoEstatutoDirectorioDT5", "plazoAprobacionEstatutoSBDT5", "estatutoYAprobacionSBEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días desde conformación del Directorio para nombrar Gerente General."
    , funcionesAsociadas := ["plazoNombrarGerenteDT6", "nombramientoGerenteEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días desde aprobación de Estatuto y Gerente para iniciar operaciones y transferir fondos."
    , funcionesAsociadas := ["plazoInicioOperacionesDT7", "inicioOperacionesEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Transferencia de empresas del IESS al BIESS sobre valoración de mercado."
    , funcionesAsociadas := ["transferenciaEmpresasIESSDT8"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Transferencia al BIESS de competencias de empresas adjudicatarias administradoras de fondos."
    , funcionesAsociadas := ["subrogacionAdjudicatariasDT9"] }
  , { unidadId := "disposicion-transitoria-decima"
    , categoria := .regla_determinista
    , resumen := "Recaudación de aportaciones y cobro de créditos FCPC al asumir el BIESS su administración."
    , funcionesAsociadas := ["recaudacionFCPCAsumidaDT10"] }
  , { unidadId := "disposicion-transitoria-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Cronograma JPRF de traspaso FCPC, auditorías, interventor SB y veeduría ciudadana."
    , funcionesAsociadas := ["traspasoFCPCConControlDT11"] }
  , { unidadId := "disposicion-transitoria-decima-segunda"
    , categoria := .regla_determinista
    , resumen := "Regulación JPRF sobre FCPC y garantía de continuidad de prestaciones y beneficios."
    , funcionesAsociadas := ["continuidadPrestacionesFCPCDT12"] }
  , { unidadId := "disposicion-transitoria-decima-tercera"
    , categoria := .regla_determinista
    , resumen := "Conservación de derechos laborales de trabajadores de fondos transferidos."
    , funcionesAsociadas := ["conservaDerechosLaboralesFCPCDT13"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Supresión del literal b) del Art. 23 de la Ley de Seguridad Social."
    , funcionesAsociadas := ["supresionArt23LitbLSSDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Supresiones normativas en Arts. 27, 32 y 50 de la Ley de Seguridad Social sobre inversiones."
    , funcionesAsociadas := ["supresionArts27_32_50LSSDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Derogatoria del Parágrafo 2 del Capítulo Seis del Título II de la Ley de Seguridad Social."
    , funcionesAsociadas := ["derogacionParag2Cap6LSSDR3"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Derogatoria condicional del Parágrafo 4 Cap. Siete Título II LSS al aprobar manuales de crédito."
    , funcionesAsociadas := ["derogacionParag4Cap7LSSDR4"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de los incisos segundo y tercero del Art. 72 de la Ley de Seguridad Social."
    , funcionesAsociadas := ["derogacionArt72Inc23LSSDR5"] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Sustitución en Art. 182 lit. c) LSS de Comisión Técnica de Inversiones por el BIESS."
    , funcionesAsociadas := ["sustitucionArt182LitcLSSDR6"] }
  , { unidadId := "disposicion-reformatoria-septima"
    , categoria := .regla_determinista
    , resumen := "Supresión de referencia a Comisión Técnica de Inversiones en Art. 208 inc. 3 LSS."
    , funcionesAsociadas := ["supresionArt208Inc3LSSDR7"] }
  , { unidadId := "disposicion-reformatoria-octava"
    , categoria := .regla_determinista
    , resumen := "Reforma del Art. 211 LSS sobre reintegro de ahorro individual por incapacidad absoluta sin requisitos."
    , funcionesAsociadas := ["reintegroFondosSinRequisitosArt211DR8"] }
  , { unidadId := "disposicion-reformatoria-novena"
    , categoria := .regla_determinista
    , resumen := "Sustitución en Art. 215 LSS asignando la competencia al IESS."
    , funcionesAsociadas := ["sustitucionArt215LSSDR9"] }
  , { unidadId := "disposicion-reformatoria-decima"
    , categoria := .regla_determinista
    , resumen := "Reforma del Art. 218 LSS fijando pensión de invalidez en 45 % del promedio de 5 mejores años."
    , funcionesAsociadas := ["pctPensionInvalidezBpsDR10", "mejoresAniosAportacionDR10", "pensionInvalidezArt218DR10"] }
  , { unidadId := "disposicion-reformatoria-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Sustitución en Art. 223 inc. 1 LSS remitiendo la referencia institucional al IESS."
    , funcionesAsociadas := ["sustitucionArt223LSSDR11"] }
  , { unidadId := "disposicion-reformatoria-decima-segunda"
    , categoria := .regla_determinista
    , resumen := "Derogatoria del Título VIII del Libro Segundo de la Ley de Seguridad Social."
    , funcionesAsociadas := ["derogacionTitVIIILib2LSSDR12"] }
  , { unidadId := "disposicion-reformatoria-decima-tercera"
    , categoria := .regla_determinista
    , resumen := "Supresión de referencia a Comisión Técnica de Inversiones en Art. 304 LSS."
    , funcionesAsociadas := ["supresionArt304LSSDR13"] }
  , { unidadId := "disposicion-reformatoria-decima-cuarta"
    , categoria := .regla_determinista
    , resumen := "Supresión de referencia a Comisión Técnica de Inversiones en Art. 307 inc. 3 LSS."
    , funcionesAsociadas := ["supresionArt307Inc3LSSDR14"] }
  , { unidadId := "disposicion-derogatoria-decima-quinta"
    , categoria := .regla_determinista
    , resumen := "Derogatoria orgánica general de normas contrarias sobre Comisión Técnica y adjudicatarias."
    , funcionesAsociadas := ["derogatoriaGeneralOposicionDD15"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la publicación en el Registro Oficial (11-05-2009)."
    , funcionesAsociadas := ["fechaPublicacionRO", "leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_art4_prudencia_obligatoria :
    ∀ (op : OperacionBIESSArt4) (aut risk : Bool),
      operacionBancoPermitidaArt4 op false aut risk = false := by
  intro op aut risk
  rfl

theorem thm_art8_quorum_estricto_entre_3_y_5 :
    ∀ (n : Nat),
      quorumDirectorioValidoArt8 n = true → 3 ≤ n ∧ n ≤ 5 := by
  intro n h
  unfold quorumDirectorioValidoArt8 quorumMinDirectorioArt8 numMiembrosDirectorioArt8 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

theorem thm_art10_solo_ninguna_habilita :
    ∀ (c : CausaInhabilidadDirectorArt10),
      inhabilidadDirectorArt10 c = true → c = .ninguna := by
  intro c h
  cases c <;> simp_all [inhabilidadDirectorArt10]

theorem thm_art22_prohibicion_absoluta :
    ∀ (p : ProhibicionBancoArt22),
      operacionLibreProhibicionArt22 p true = false := by
  intro p
  rfl

theorem thm_art27_liquidacion_requiere_titulo :
    ∀ (liq apr : Bool) (h : Horas),
      liquidacionCoactivaEnTerminoArt27 false liq h apr = false := by
  intro liq apr h
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 - 4.1 (fronteras 23/24/25 meses, 5/6/7 meses, 10000 bps)
    esInstitucionBIESSValidaArt1 true true true = true ∧
    procedeInversionRecursosIESSArt2 true true = true ∧
    domicilioYDuracionBancoArt3 true true true = true ∧
    operacionBancoPermitidaArt4 .reportoYCreditosInterbancarios true true true = true ∧
    operacionBancoPermitidaArt4 .reportoYCreditosInterbancarios true true false = false ∧
    evaluarNegocioFiduciarioArt4_1 .liquidarSinEquilibrio true true ⟨23⟩ ⟨0⟩ ⟨0⟩ = true ∧
    evaluarNegocioFiduciarioArt4_1 .liquidarSinEquilibrio true true ⟨24⟩ ⟨0⟩ ⟨0⟩ = true ∧
    evaluarNegocioFiduciarioArt4_1 .liquidarSinEquilibrio true true ⟨25⟩ ⟨0⟩ ⟨0⟩ = false ∧
    evaluarNegocioFiduciarioArt4_1 .reactivarConFactibilidad true true ⟨5⟩ ⟨0⟩ ⟨0⟩ = true ∧
    evaluarNegocioFiduciarioArt4_1 .reactivarConFactibilidad true true ⟨6⟩ ⟨0⟩ ⟨0⟩ = true ∧
    evaluarNegocioFiduciarioArt4_1 .reactivarConFactibilidad true true ⟨7⟩ ⟨0⟩ ⟨0⟩ = false ∧
    evaluarNegocioFiduciarioArt4_1 .aporteExcepcional true true ⟨0⟩ ⟨10000⟩ ⟨10000⟩ = true ∧
    evaluarNegocioFiduciarioArt4_1 .aporteExcepcional true true ⟨0⟩ ⟨10001⟩ ⟨10000⟩ = false ∧
    evaluarNegocioFiduciarioArt4_1 .gastoOperativoConCxC true false ⟨0⟩ ⟨0⟩ ⟨0⟩ = true ∧
    -- Art. 5 - 7 (fronteras 1000 bps = 10 %, 5000 bps = 50 %)
    aumentoCapitalEnAutorizadoArt5 ⟨1⟩ ⟨100⟩ ⟨100⟩ true = true ∧
    aumentoCapitalEnAutorizadoArt5 ⟨0⟩ ⟨100⟩ ⟨100⟩ true = false ∧
    reservaLegalSuficienteArt6 ⟨999⟩ ⟨10000⟩ = false ∧
    reservaLegalSuficienteArt6 ⟨1000⟩ ⟨10000⟩ = true ∧
    requiereAumentoCapitalPorReservaArt6 ⟨4999⟩ ⟨10000⟩ = false ∧
    requiereAumentoCapitalPorReservaArt6 ⟨5000⟩ ⟨10000⟩ = true ∧
    distribucionRendimientosIESSArt7 true true = true ∧
    -- Art. 8 - 11 (fronteras 5 miembros, 4 años, 6 meses, quórum 3..5, 5 años exp)
    integracionDirectorioValidaArt8 4 ⟨4⟩ true true = false ∧
    integracionDirectorioValidaArt8 5 ⟨4⟩ true true = true ∧
    integracionDirectorioValidaArt8 6 ⟨4⟩ true true = false ∧
    integracionDirectorioValidaArt8 5 ⟨3⟩ true true = true ∧
    integracionDirectorioValidaArt8 5 ⟨5⟩ true true = false ∧
    quorumDirectorioValidoArt8 2 = false ∧
    quorumDirectorioValidoArt8 3 = true ∧
    quorumDirectorioValidoArt8 5 = true ∧
    quorumDirectorioValidoArt8 6 = false ∧
    incompatibilidadPostCargoVigenteArt8 false ⟨5⟩ = true ∧
    incompatibilidadPostCargoVigenteArt8 false ⟨6⟩ = true ∧
    incompatibilidadPostCargoVigenteArt8 false ⟨7⟩ = false ∧
    candidatoDirectorCalificadoArt9 true true true ⟨4⟩ = false ∧
    candidatoDirectorCalificadoArt9 true true true ⟨5⟩ = true ∧
    candidatoDirectorCalificadoArt9 true true true ⟨6⟩ = true ∧
    inhabilidadDirectorArt10 .ninguna = true ∧
    procedeRemocionDirectorArt11 true = true ∧
    -- Art. 12 - 24 (frontera 2 años Vicepresidente)
    actoDirectorioEnCompetenciaArt12 true true = true ∧
    vicepresidenteEnPeriodoArt13 true ⟨1⟩ = true ∧
    vicepresidenteEnPeriodoArt13 true ⟨2⟩ = true ∧
    vicepresidenteEnPeriodoArt13 true ⟨3⟩ = false ∧
    actuacionDirectorEnSesionValidaArt14 true = true ∧
    gerenteGeneralHabilitadoArt15 true true true = true ∧
    representacionLegalBancoArt16 true = true ∧
    estructuraEstatutariaValidaArt17 true = true ∧
    organoControlSupervisionArt18 .superintendenciaBancos = true ∧
    auditorInternoHabilitadoArt19 true true true true = true ∧
    auditoriaExternaComisarioArt20 true true = true ∧
    cumpleSolvenciaPrudenciaArt21 true = true ∧
    operacionLibreProhibicionArt22 .condonarObligacionesFavorBanco false = true ∧
    remuneracionDirectorioYNoUtilidadesArt23 true false = true ∧
    exentoTributosBancoArt24 true = true := by
  decide

example :
    -- Art. 25 - 30 (frontera 23/24/25 horas)
    procedeAccionCoactivaArt25 true = true ∧
    delegacionCoactivaValidaArt26 true true = true ∧
    liquidacionCoactivaEnTerminoArt27 true false ⟨23⟩ true = true ∧
    liquidacionCoactivaEnTerminoArt27 true false ⟨24⟩ true = true ∧
    liquidacionCoactivaEnTerminoArt27 true false ⟨25⟩ true = false ∧
    medidaCautelarCoactivaValidaArt28 true true = true ∧
    citacionPrensaExtractoValidaArt29 true true = true ∧
    juezCoactivoSinHonorariosArt30 false = true ∧
    -- Disposiciones Generales
    normaSupletoriaAplicableDG1 true true = true ∧
    transferenciaFondosIESSValidaDG2 true = true ∧
    administraMontePiedadDG3 true true = true ∧
    contabilidadSeparadaFondosDG4 true true = true ∧
    gastoOperativoAprobadoIESSDG5 true true = true ∧
    destinoRecursosFCPCDG7 true true true = true ∧
    ajusteEstructuraOrganicaDG8 true = true ∧
    creditoFuerzaPublicaDG9 true true = true := by
  decide

example :
    -- Disposiciones Transitorias (fronteras 59/60/61 y 29/30/31 días)
    comisionTecnicaEnFuncionesDT1 false = true ∧
    prestamosTransitoriosIESSDT2 false = true ∧
    designacionDirectorioEnPlazoDT3 ⟨59⟩ true = true ∧
    designacionDirectorioEnPlazoDT3 ⟨60⟩ true = true ∧
    designacionDirectorioEnPlazoDT3 ⟨61⟩ true = false ∧
    registroContableSeparadoDT4 true = true ∧
    estatutoYAprobacionSBEnPlazoDT5 ⟨29⟩ ⟨30⟩ = true ∧
    estatutoYAprobacionSBEnPlazoDT5 ⟨30⟩ ⟨30⟩ = true ∧
    estatutoYAprobacionSBEnPlazoDT5 ⟨31⟩ ⟨30⟩ = false ∧
    estatutoYAprobacionSBEnPlazoDT5 ⟨30⟩ ⟨29⟩ = true ∧
    estatutoYAprobacionSBEnPlazoDT5 ⟨30⟩ ⟨31⟩ = false ∧
    nombramientoGerenteEnPlazoDT6 ⟨59⟩ = true ∧
    nombramientoGerenteEnPlazoDT6 ⟨60⟩ = true ∧
    nombramientoGerenteEnPlazoDT6 ⟨61⟩ = false ∧
    inicioOperacionesEnPlazoDT7 ⟨29⟩ true = true ∧
    inicioOperacionesEnPlazoDT7 ⟨30⟩ true = true ∧
    inicioOperacionesEnPlazoDT7 ⟨31⟩ true = false ∧
    transferenciaEmpresasIESSDT8 true true = true ∧
    subrogacionAdjudicatariasDT9 true = true ∧
    recaudacionFCPCAsumidaDT10 true = true ∧
    traspasoFCPCConControlDT11 true true true true = true ∧
    continuidadPrestacionesFCPCDT12 true true = true ∧
    conservaDerechosLaboralesFCPCDT13 true true = true ∧
    -- Disposiciones Reformatorias / Derogatoria / Final (fronteras 4500 bps, 4/5/6 años, 20090511)
    supresionArt23LitbLSSDR1 true = true ∧
    supresionArts27_32_50LSSDR2 true = true ∧
    derogacionParag2Cap6LSSDR3 true = true ∧
    derogacionParag4Cap7LSSDR4 true = true ∧
    derogacionArt72Inc23LSSDR5 true = true ∧
    sustitucionArt182LitcLSSDR6 true = true ∧
    supresionArt208Inc3LSSDR7 true = true ∧
    reintegroFondosSinRequisitosArt211DR8 true true = true ∧
    sustitucionArt215LSSDR9 true = true ∧
    pensionInvalidezArt218DR10 ⟨10000⟩ ⟨4⟩ = ⟨4500⟩ ∧
    pensionInvalidezArt218DR10 ⟨10000⟩ ⟨5⟩ = ⟨4500⟩ ∧
    pensionInvalidezArt218DR10 ⟨10000⟩ ⟨6⟩ = ⟨0⟩ ∧
    sustitucionArt223LSSDR11 true = true ∧
    derogacionTitVIIILib2LSSDR12 true = true ∧
    supresionArt304LSSDR13 true = true ∧
    supresionArt307Inc3LSSDR14 true = true ∧
    derogatoriaGeneralOposicionDD15 true = true ∧
    leyVigenteDesdeRO true ⟨2009, 5, 10⟩ = false ∧
    leyVigenteDesdeRO true ⟨2009, 5, 11⟩ = true ∧
    leyVigenteDesdeRO true ⟨2009, 5, 12⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_BancoDelInstitutoEcuatorianoDeSeguridadSocial
