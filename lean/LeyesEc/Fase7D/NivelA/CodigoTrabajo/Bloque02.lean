import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque02

Formalización granular integral de las 105 unidades del Bloque02 del
**Código del Trabajo del Ecuador** (`codigo-del-trabajo`, Arts. 96–190,
excluyendo el núcleo artesanal `art-97`, `art-111`, `art-113`, `art-185`, `art-188`):
- Lugar/tiempo de pago (Art. 96), utilidades (15 % previo a reservas, 31 de marzo / 15d,
  depósito 30d + 1 año + 15d al IESS con duplo, empresas vinculadas 25 %, exoneración artesanos,
  multas 10–20 SMV; Art. 97-1 inconstitucional por 002-18-SIN-CC) (Arts. 96–110)
- Exclusiones de 13.ª y 14.ª remuneraciones, CNTS (autoconvocatoria 5d), comisiones sectoriales
  (3 vocales, 3 meses, apelación 3d), Unidad Técnica Salarial (25 %–100 % SMV), prohibición de
  indexación, componentes congelados ($12/$28/$40), SMV referencial $4, brechas (Arts. 112–133-1)
- Trabajo de menores (<15 prohibido con doble pago; 15–18 máx. 6h/30h, 2h educación, exámenes hasta
  21 años, registro especial; doble indemnización Art. 149) y maternidad/paternidad (12 sem + 10d,
  15d + 5d + 8d / 25d, licencia opcional 15m / 3d / 61d, adopción 30d, enfermedad hija/o 25d,
  guardería >=50 trabajadores, lactancia 15m de 6h) (Arts. 134–156-innum-5)
- Aprendizaje (1 año general; adolescentes 2 años artesanal / 6m industrial, >=80 %, cuota 5 %–15 %
  o 1 en <20 obreros, tope 10 %) y terminación del contrato (Art. 169 modulado 49-20-IN/25,
  visto bueno 172–173, enfermedad 1 año / 30d / 3d / 6m, desahucio 15d, fuero sindical +1 año,
  abandono 15d; Arts. 146, 154-innum-1, 181, 186, 189 derogados) (Arts. 157–190).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-del-trabajo"
def codigoPadre : String := "CodigoTrabajo"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-96", "art-97-1", "art-98", "art-99", "art-100", "art-101", "art-102", "art-103", "art-103-1", "art-104"
  , "art-105", "art-105-1", "art-106", "art-107", "art-108", "art-109", "art-110", "art-112", "art-114", "art-115"
  , "art-116", "art-117", "art-118", "art-119", "art-120", "art-121", "art-122", "art-123", "art-124", "art-125"
  , "art-126", "art-127", "art-128", "art-129", "art-130", "art-131", "art-132", "art-133", "art-133-1", "art-134"
  , "art-135", "art-136", "art-137", "art-138", "art-139", "art-140", "art-141", "art-142", "art-143", "art-144"
  , "art-145", "art-146", "art-147", "art-148", "art-149", "art-150", "art-151", "art-152", "art-152-1", "art-152-2"
  , "art-152-3", "art-152-4", "art-152-innum-1", "art-153", "art-154", "art-154-innum-1", "art-155", "art-156", "art-156-innum-1", "art-156-innum-2"
  , "art-156-innum-3", "art-156-innum-4", "art-156-innum-5", "art-157", "art-158", "art-159", "art-160", "art-161", "art-162", "art-163"
  , "art-164", "art-165", "art-166", "art-167", "art-168", "art-169", "art-170", "art-171", "art-172", "art-173"
  , "art-174", "art-175", "art-176", "art-177", "art-178", "art-179", "art-180", "art-181", "art-182", "art-183"
  , "art-184", "art-186", "art-187", "art-189", "art-190"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive TrabajoProhibidoMenorArt138 where
  | esclavitudOTrabajoForzoso
  | prostitucionOPornografia
  | traficoEstupefacientesOIlicitos
  | peligrosaOInsalubreCatalogada
  deriving DecidableEq, Repr, BEq

inductive TipoActividadExamenArt156Innum1 where
  | manufacturaTransformacionOElectricidad
  | edificacionEIngenieriaCivil
  | transporteOManipulacionCarga
  | trabajoNoIndustrialPermitido
  | actividadProhibidaArt138
  deriving DecidableEq, Repr, BEq

structure ContenidoAprendizajeArt158 where
  oficioYMecanismosTransferencia : Bool
  duracionEnsenanza : Bool
  salarioGradualOFijo : Bool
  manutencionEInstruccion : Bool
  declaracionQuinceAniosSiAdolescente : Bool
  deriving DecidableEq, Repr, BEq

inductive CausalDespidoAprendizArt163 where
  | faltasGravesConsideracion
  | incapacidadManifiestaONegligenciaHabitual
  deriving DecidableEq, Repr, BEq

inductive CausalSeparacionAprendizArt164 where
  | incumplimientoEmpleadorArt161_1a4
  | induccionActoIlicitoOContrarioBuenasCostumbres
  deriving DecidableEq, Repr, BEq

inductive CausalTerminacionArt169 where
  | causasPrevistasContrato
  | acuerdoPartes
  | conclusionObraPeriodoOServicio
  | muerteOIncapacidadEmpleadorSinSucesor
  | muerteOIncapacidadTotalTrabajador
  | casoFortuitoOFuerzaMayor
  | vistoBuenoEmpleadorArt172
  | vistoBuenoTrabajadorArt173
  | desahucioTrabajador
  deriving DecidableEq, Repr, BEq

inductive CausalVistoBuenoEmpleadorArt172 where
  | faltasRepetidasOAbandonoTresDias
  | indisciplinaODesobedienciaGrave
  | faltaProbidadOConductaInmoral
  | injuriasGravesEmpleadorOFamilia
  | ineptitudManifiesta
  | denunciaInjustificadaIESS
  | desacatoSeguridadODictamenMedico
  | violenciaYAcosoLaboral
  deriving DecidableEq, Repr, BEq

inductive CausalVistoBuenoTrabajadorArt173 where
  | injuriasGravesAlTrabajador
  | disminucionOFaltaOImpuntualidadPago
  | cambioLaborDistintaSalvoArt52
  | violenciaYAcosoLaboralEmpleador
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 96 CT: pago en días hábiles, horas y sitio de trabajo; prohibido en expendios de alcohol o tiendas
    salvo para trabajadores de tales establecimientos. -/
def lugarYTiempoPagoValidoArt96
    (diaHabilEnHorasYSitio : Bool) (esExpendioAlcoholOTienda esTrabajadorDelEstablecimiento : Bool) : Bool :=
  diaHabilEnHorasYSitio && (!esExpendioAlcoholOTienda || esTrabajadorDelEstablecimiento)

/-- Art. 98 CT: imputación de sobresueldos/gratificaciones al reparto individual de utilidades. -/
def utilidadNetaPorSobresueldoCentavosArt98
    (utilidadCalculadaCentavos sobresueldoCentavos : CentavosUSD) : CentavosUSD :=
  if sobresueldoCentavos.valor ≥ utilidadCalculadaCentavos.valor then ⟨0⟩
  else ⟨utilidadCalculadaCentavos.valor - sobresueldoCentavos.valor⟩

/-- Art. 99 CT: deducción previa del `15 %` (`1500` bps) de utilidades antes de reservas legales,
    estatutarias o participaciones especiales de directores/gerentes/administradores. -/
def porcentajePrevioUtilidadesBpsArt99 : Nat := 1500

def baseParaReservasYDirectivosCentavosArt99 (utilidadesLiquidasCentavos : CentavosUSD) : CentavosUSD :=
  let deducible := (utilidadesLiquidasCentavos.valor * porcentajePrevioUtilidadesBpsArt99) / 10000
  ⟨utilidadesLiquidasCentavos.valor - deducible⟩

/-- Art. 100 CT: participación de trabajadores de actividades complementarias en utilidades de usuaria,
    con excepción de servicios técnicos especializados independientes sin vinculación. -/
def participaEnUtilidadesUsuariaArt100
    (esServicioTecnicoEspecializado infraestructuraIndependiente multiClientesSinVinculacion : Bool) : Bool :=
  !(esServicioTecnicoEspecializado && infraestructuraIndependiente && multiClientesSinVinculacion)

/-- Art. 101 CT: exoneración de utilidades para artesanos respecto de sus operarios y aprendices. -/
def exoneradoUtilidadesArtesanoArt101 (esArtesanoRespectoOperariosOAprendices : Bool) : Bool :=
  esArtesanoRespectoOperariosOAprendices

/-- Art. 102 CT: las utilidades no se consideran parte de la remuneración para aportes IESS,
    fondo de reserva ni jubilación. -/
def utilidadComputaParaIESSOJubilacionArt102 (esConceptoParticipacionUtilidades : Bool) : Bool :=
  !esConceptoParticipacionUtilidades

/-- Art. 103 CT: consolidación de empresas vinculadas en una misma cadena de valor para reparto de utilidades. -/
def consolidarUtilidadesCadenaValorArt103 (compartenCadenaValorProductivaOComercial : Bool) : Bool :=
  compartenCadenaValorProductivaOComercial

/-- Art. 103.1 CT: vinculación por participación directa ≥ `25 %` (`2500` bps) en capital para
    responsabilidad laboral subsidiaria proporcional (salvo prueba en contrario). -/
def umbralVinculacionCapitalBpsArt103_1 : Nat := 2500

def esEmpresaVinculadaSubsidiariaArt103_1
    (participacionCapitalBps : PuntosBase) (desvirtuadoConPruebaEnContrario : Bool) : Bool :=
  !desvirtuadoConPruebaEnContrario &&
  decide (participacionCapitalBps.valor ≥ umbralVinculacionCapitalBpsArt103_1)

def montoSubsidiarioProporcionalCentavosArt103_1
    (obligacionPatronalCentavos : CentavosUSD) (participacionCapitalBps : PuntosBase) : CentavosUSD :=
  ⟨(obligacionPatronalCentavos.valor * participacionCapitalBps.valor) / 10000⟩

/-- Art. 104 CT: pago de utilidades tras determinación firme de IR del SRI en término de `30` días. -/
def terminoPagoDeterminacionSRI_DiasArt104 : Nat := 30

def pagoDeterminacionUtilidadesEnTerminoArt104 (determinacionFirme : Bool) (diasDesdeOrden : Dias) : Bool :=
  determinacionFirme && decide (diasDesdeOrden.valor ≤ terminoPagoDeterminacionSRI_DiasArt104)

/-- Art. 105 CT: liquidación hasta `31` de marzo (`mes 3`, `día 31`) y pago dentro de `15` días siguientes. -/
def plazoPagoUtilidadesDiasArt105 : Nat := 15
def mesLimiteLiquidacionArt105 : Nat := 3
def diaLimiteLiquidacionArt105 : Nat := 31

def pagoUtilidadesEnPlazoArt105
    (mesLiquidacion diaLiquidacion : Nat) (diasHastaPago : Dias) : Bool :=
  decide (mesLiquidacion < mesLimiteLiquidacionArt105 ||
          (mesLiquidacion == mesLimiteLiquidacionArt105 && diaLiquidacion ≤ diaLimiteLiquidacionArt105)) &&
  decide (diasHastaPago.valor ≤ plazoPagoUtilidadesDiasArt105)

/-- Art. 105.1 CT: pago total o parcial de utilidades en acciones previo acuerdo y registro en Bolsa. -/
def pagoUtilidadesEnAccionesValidoArt105_1
    (acuerdoPartes registradaEnBolsa cumpleProtocoloEticaYCOPCI : Bool) : Bool :=
  acuerdoPartes && registradaEnBolsa && cumpleProtocoloEticaYCOPCI

/-- Art. 106 CT: utilidades no cobradas: depósito financiero en `30` días; tras `1` año, en `15` días
    al IESS; retardo sancionado con el duplo (`× 2`). -/
def plazoDepositoFinancieroDiasArt106 : Nat := 30
def plazoEsperaCobroAniosArt106 : Nat := 1
def plazoDepositoIESSDiasArt106 : Nat := 15
def factorSancionRetardoArt106 : Nat := 2

def depositoUtilidadesNoCobradasEnPlazoArt106
    (diasDepositoFinanciero : Dias) (aniosEspera : Anios) (diasDepositoIESS : Dias) : Bool :=
  decide (diasDepositoFinanciero.valor ≤ plazoDepositoFinancieroDiasArt106) &&
  decide (aniosEspera.valor ≥ plazoEsperaCobroAniosArt106) &&
  decide (diasDepositoIESS.valor ≤ plazoDepositoIESSDiasArt106)

def sancionRetardoUtilidadesNoCobradasCentavosArt106 (montoNoDepositadoCentavos : CentavosUSD) : CentavosUSD :=
  ⟨montoNoDepositadoCentavos.valor * factorSancionRetardoArt106⟩

/-- Art. 107 CT: multa de `10` a `20` salarios mínimos vitales por falsedad dolosa o elusión de utilidades. -/
def minMultaSMVDoloUtilidadesArt107 : Nat := 10
def maxMultaSMVDoloUtilidadesArt107 : Nat := 20

def multaDoloUtilidadesValidaArt107 (multaSMV : Nat) : Bool :=
  decide (multaSMV ≥ minMultaSMVDoloUtilidadesArt107 && multaSMV ≤ maxMultaSMVDoloUtilidadesArt107)

/-- Art. 108 CT: anticipos imputables al `15 %` de utilidades y exención tributaria para el trabajador. -/
def utilidadGravableTributariamenteArt108 (esParticipacionLegalUtilidades : Bool) : Bool :=
  !esParticipacionLegalUtilidades

/-- Art. 109 CT: la participación en utilidades goza de las mismas garantías que la remuneración. -/
def utilidadTieneGarantiasRemuneracionArt109 (esUtilidadTrabajador : Bool) : Bool :=
  esUtilidadTrabajador

/-- Art. 110 CT: el Ministro de Trabajo y Empleo resuelve las dudas sobre el pago de utilidades. -/
def competenteResolverDudasUtilidadesArt110 (esMinistroTrabajo : Bool) : Bool :=
  esMinistroTrabajo

/-- Art. 112 CT: exclusión de la decimotercera remuneración de aportes IESS, fondo de reserva,
    jubilación, indemnizaciones, vacaciones e impuesto a la renta. -/
def decimoterceraComputaParaAportesOImpuestoArt112 (esDecimotercera : Bool) : Bool :=
  !esDecimotercera

/-- Art. 114 CT: la decimocuarta remuneración goza de las mismas garantías del Art. 112. -/
def decimocuartaTieneGarantiasArt112Art114 (esDecimocuarta : Bool) : Bool :=
  esDecimocuarta

/-- Art. 115 CT: exclusión de operarios y aprendices de artesanos respecto de estas gratificaciones. -/
def excluidoGratificacionesArtesanoArt115 (esOperarioOAprendizArtesano : Bool) : Bool :=
  esOperarioOAprendizArtesano

/-- Art. 117 CT: fijación anual del SBU por CNTS aplicable a trabajadores del sector privado bajo CT. -/
def fijacionSBUAplicaSectorPrivadoArt117 (sujetoCodigoTrabajoSectorPrivado : Bool) : Bool :=
  sujetoCodigoTrabajoSectorPrivado

/-- Art. 118 CT: CNTS autoconvocado dentro de `5` días hábiles sin consenso; a falta de consenso,
    Ministro fija incremento equivalente al IPC proyectado. -/
def plazoAutoconvocatoriaCNTSDiasArt118 : Nat := 5

def procedimientoFijacionCNTSValidoArt118
    (huboConsenso : Bool) (diasAutoconvocatoria : Dias) (aplicaIPCProyectado : Bool) : Bool :=
  huboConsenso ||
  (decide (diasAutoconvocatoria.valor ≤ plazoAutoconvocatoriaCNTSDiasArt118) && aplicaIPCProyectado)

/-- Art. 119 CT: función asesora y de diálogo social del Consejo Nacional del Trabajo y Salarios. -/
def asesoramientoDialogoCNTSValidoArt119 (esPoliticaTrabajoOSalarial : Bool) : Bool :=
  esPoliticaTrabajoOSalarial

/-- Art. 121 CT: deber de entidades públicas, semipúblicas y empleadores de informar al CNTS. -/
def obligadoInformarCNTSArt121 (requeridoPorCNTS : Bool) : Bool :=
  requeridoPorCNTS

/-- Art. 122 CT: integración tripartita de `3` vocales en comisiones sectoriales (Ministro, empleadores, trabajadores). -/
def miembrosComisionSectorialArt122 : Nat := 3

def integracionComisionSectorialValidaArt122
    (vocalesMinistro vocalesEmpleadores vocalesTrabajadores : Nat) : Bool :=
  decide (vocalesMinistro == 1 && vocalesEmpleadores == 1 && vocalesTrabajadores == 1 &&
          vocalesMinistro + vocalesEmpleadores + vocalesTrabajadores == miembrosComisionSectorialArt122)

/-- Art. 123 CT: plazo de `3` meses desde convocatoria del CONADES para estudio e informe de comisión sectorial. -/
def plazoTrabajoComisionSectorialMesesArt123 : Nat := 3

def informeComisionEnPlazoArt123 (mesesDesdeConvocatoria : Meses) : Bool :=
  decide (mesesDesdeConvocatoria.valor ≤ plazoTrabajoComisionSectorialMesesArt123)

/-- Art. 124 CT: aprobación de fijaciones salariales mediante acuerdo ministerial. -/
def fijacionSalarialAprobadaValidaArt124 (emitidaMedianteAcuerdoMinisterial : Bool) : Bool :=
  emitidaMedianteAcuerdoMinisterial

/-- Art. 125 CT: obligación de contar con suplentes para representantes laborales y patronales. -/
def integracionConSuplentesValidaArt125 (suplenteTrabajadores suplenteEmpleadores : Bool) : Bool :=
  suplenteTrabajadores && suplenteEmpleadores

/-- Art. 127 CT: apelación ante el CNTS dentro del término de `3` días contra resoluciones no unánimes. -/
def terminoApelacionComisionDiasArt127 : Nat := 3

def apelacionComisionValidaArt127 (fueUnanime : Bool) (diasDesdeResolucion : Dias) : Bool :=
  !fueUnanime && decide (diasDesdeResolucion.valor ≤ terminoApelacionComisionDiasArt127)

/-- Art. 128 CT: multa por omitir exhibir contabilidad (`25 %` a `100 %` del SMV) y validez tras
    promulgación en el Registro Oficial. -/
def minMultaUnidadSalarialBpsArt128 : Nat := 2500
def maxMultaUnidadSalarialBpsArt128 : Nat := 10000

def multaOmisionContabilidadValidaArt128 (multaSMVBps : PuntosBase) : Bool :=
  decide (multaSMVBps.valor ≥ minMultaUnidadSalarialBpsArt128 &&
          multaSMVBps.valor ≤ maxMultaUnidadSalarialBpsArt128)

def fijacionSalarialPublicadaValidaArt128 (promulgadaEnRegistroOficial : Bool) : Bool :=
  promulgadaEnRegistroOficial

/-- Art. 130 CT: prohibición absoluta y nulidad de indexar ingresos al SBU o salario sectorial unificado. -/
def clausulaIndexacionSBUNulaArt130 (indexaConSBUOSectorial : Bool) : Bool :=
  indexaConSBUOSectorial

/-- Art. 131 CT: unificación del 15.º y 16.º sueldo e incorporación de componentes mensuales (`4000` centavos). -/
def montoComponentesIncorporacionCentavosArt131 : Nat := 4000

def sumaComponentesIncorporacionValidaArt131 (esSectorPrivado : Bool) (montoCentavos : CentavosUSD) : Bool :=
  esSectorPrivado && decide (montoCentavos.valor == montoComponentesIncorporacionCentavosArt131)

/-- Art. 132 CT: congelamiento de compensación por costo de vida (`1200` centavos) y bonificación
    complementaria (`2800` centavos) con prohibición de incremento o nuevos sueldos adicionales. -/
def compensacionCostoVidaCongeladaCentavosArt132 : Nat := 1200
def bonificacionComplementariaCongeladaCentavosArt132 : Nat := 2800

def sumaComponentesCongeladosValidaArt132
    (costoVidaCentavos bonifComplCentavos : CentavosUSD) (creaNuevoSueldoAdicional : Bool) : Bool :=
  !creaNuevoSueldoAdicional &&
  decide (costoVidaCentavos.valor == compensacionCostoVidaCongeladaCentavosArt132) &&
  decide (bonifComplCentavos.valor == bonificacionComplementariaCongeladaCentavosArt132)

/-- Art. 133 CT: salario mínimo vital general referencial de `4.00` USD (`400` centavos). -/
def salarioMinimoVitalReferencialCentavosArt133 : Nat := 400

def calcularSMVReferencialCentavosArt133 (cantidadSMV : Nat) : CentavosUSD :=
  ⟨cantidadSMV * salarioMinimoVitalReferencialCentavosArt133⟩

/-- Art. 133.1 CT: exceso sobre el límite de brecha salarial de altos directivos no es deducible de IR. -/
def excesoBrechaSalarialDeducibleArt133_1 (excedeLimiteBrechaMinisterial : Bool) : Bool :=
  !excedeLimiteBrechaMinisterial

/-- Art. 134 CT: prohibición de trabajo de menores de `15` años; violación genera doble (`× 2`) remuneración. -/
def edadMinimaTrabajoPorCuentaAjenaArt134 : Nat := 15
def factorDobleRemuneracionMenorArt134 : Nat := 2

def trabajoPorCuentaAjenaPermitidoEdadArt134 (edad : Anios) : Bool :=
  decide (edad.valor ≥ edadMinimaTrabajoPorCuentaAjenaArt134)

def remuneracionSancionMenor15CentavosArt134 (remuneracionOrdinariaCentavos : CentavosUSD) : CentavosUSD :=
  ⟨remuneracionOrdinariaCentavos.valor * factorDobleRemuneracionMenorArt134⟩

/-- Art. 135 CT: adolescentes (`15` a `<18`) sin instrucción básica tienen derecho a `2` horas diarias libres. -/
def horasLibresEducacionBasicaArt135 : Nat := 2

def horasEducacionBasicaAdolescenteValidasArt135
    (terminoInstruccionBasica : Bool) (horasLibresDiarias : Horas) : Bool :=
  terminoInstruccionBasica || decide (horasLibresDiarias.valor ≥ horasLibresEducacionBasicaArt135)

/-- Art. 136 CT: jornada de adolescentes desde `15` años no excede `6` horas diarias ni `30` horas semanales. -/
def maxHorasDiariasAdolescenteArt136 : Nat := 6
def maxHorasSemanalesAdolescenteArt136 : Nat := 30

def jornadaTrabajoAdolescenteValidaArt136 (horasDia horasSemana : Horas) : Bool :=
  decide (horasDia.valor ≤ maxHorasDiariasAdolescenteArt136) &&
  decide (horasSemana.valor ≤ maxHorasSemanalesAdolescenteArt136)

/-- Art. 137 CT: prohibición absoluta de trabajo nocturno para menores de `18` años. -/
def edadMinimaTrabajoNocturnoArt137 : Nat := 18

def trabajoNocturnoPermitidoPorEdadArt137 (edad : Anios) : Bool :=
  decide (edad.valor ≥ edadMinimaTrabajoNocturnoArt137)

/-- Art. 138 CT: prohibición de peores formas y trabajos peligrosos/insalubres a menores de `18` años. -/
def laborAdolescentePermitidaArt138
    (edad : Anios) (tipoProhibido : Option TrabajoProhibidoMenorArt138) : Bool :=
  decide (edad.valor ≥ 18) || tipoProhibido.isNone

/-- Art. 140 CT: definición de trabajos subterráneos en minas o canteras bajo la superficie. -/
def esTrabajoSubterraneoArt140 (enMinaOCanteraBajoSuperficie : Bool) : Bool :=
  enMinaOCanteraBajoSuperficie

/-- Art. 141 CT: trabajadores mayores de `18` y menores de `21` años en trabajos subterráneos requieren
    reconocimiento médico previo con radiografía pulmonar y exámenes periódicos. -/
def edadMinSubterraneoExamenArt141 : Nat := 18
def edadMaxSubterraneoExamenArt141 : Nat := 21

def requiereExamenMedicoSubterraneoArt141
    (edad : Anios) (tieneExamenPrevioYRadiografia : Bool) : Bool :=
  if edad.valor > edadMinSubterraneoExamenArt141 && edad.valor < edadMaxSubterraneoExamenArt141 then
    tieneExamenPrevioYRadiografia
  else true

/-- Art. 142 CT: periodicidad anual (`1` año) de los reconocimientos médicos salvo plazo reglamentario menor. -/
def periodicidadMaxExamenAniosArt142 : Nat := 1

def examenMedicoSubterraneoVigenteArt142 (aniosDesdeUltimoExamen : Anios) (plazoMenorReglamentario : Bool) : Bool :=
  !plazoMenorReglamentario && decide (aniosDesdeUltimoExamen.valor ≤ periodicidadMaxExamenAniosArt142)

/-- Art. 143 CT: examen certificado por facultativo del IESS sin gasto alguno (`0` centavos) para el menor. -/
def examenIESSGratuitoValidoArt143 (certificadoPorIESS : Bool) (costoAlMenorCentavos : CentavosUSD) : Bool :=
  certificadoPorIESS && decide (costoAlMenorCentavos.valor == 0)

/-- Art. 144 CT: registro especial de trabajadores `18`–`21` en minas/canteras sin datos médicos confidenciales. -/
def registroMinasSubterraneasValidoArt144
    (constaFechaNacimientoNaturalezaYCertificado : Bool) (incluyeDatoMedicoConfidencial : Bool) : Bool :=
  constaFechaNacimientoNaturalezaYCertificado && !incluyeDatoMedicoConfidencial

/-- Art. 145 CT: obligación patronal de poner el registro del Art. 144 a disposición del trabajador solicitante. -/
def accesoDatosRegistroMinasValidoArt145 (solicitadoPorTrabajador puestoADisposicion : Bool) : Bool :=
  !solicitadoPorTrabajador || puestoADisposicion

/-- Art. 147 CT: registro especial de adolescentes (`15`–`18`) y envío de copia al Director Regional. -/
def registroEspecialAdolescentesValidoArt147
    (constanDatosYEducacionBasica enviadoCopiaDirectorRegional : Bool) : Bool :=
  constanDatosYEducacionBasica && enviadoCopiaDirectorRegional

/-- Art. 148 CT: concurrencia de multas del Art. 628 CT y Art. 95 CNA por infracciones sobre adolescentes. -/
def sancionInfraccionMenoresAplicaArt148 (violoArts139a147 esAdolescente : Bool) : Bool × Bool :=
  (violoArts139a147, violoArts139a147 && esAdolescente)

/-- Art. 149 CT: presunción de derecho de culpa patronal e indemnización mínima doble (`× 2`) si mujer o menor
    sufre accidente o enfermedad en labor prohibida o con infracción normativa. -/
def factorIndemnizacionMinimaMenorArt149 : Nat := 2

def indemnizacionMinimaInfraccionMenorCentavosArt149
    (indemnizacionOrdinariaCentavos : CentavosUSD) (enTrabajoProhibidoOInfraccion : Bool) : CentavosUSD :=
  if enTrabajoProhibidoOInfraccion then
    ⟨indemnizacionOrdinariaCentavos.valor * factorIndemnizacionMinimaMenorArt149⟩
  else indemnizacionOrdinariaCentavos

/-- Art. 150 CT: prohibición a los adolescentes de trabajar sábados, domingos y descanso obligatorio. -/
def adolescentePuedeTrabajarEnDiaArt150 (esSabadoDomingoODescansoObligatorio : Bool) : Bool :=
  !esSabadoDomingoODescansoObligatorio

/-- Art. 151 CT: destitución de autoridades de trabajo que consignen información falsa en actas o informes. -/
def procedeDestitucionAutoridadTrabajoArt151 (consignoInfoFalsaOTergiversada : Bool) : Bool :=
  consignoInfoFalsaOTergiversada

/-- Art. 152 CT: licencia de maternidad (`12` semanas, +`10` días por múltiples) y paternidad (`15` días parto
    normal, +`5` días múltiple/cesárea, +`8` días prematuro/cuidado especial, o `25` días por enfermedad
    degenerativa/terminal/discapacidad severa). -/
def semanasLicenciaMaternidadArt152 : Nat := 12
def diasAdicionalesMaternidadMultipleArt152 : Nat := 10
def diasBasePaternidadArt152 : Nat := 15
def diasAdicionalesPaternidadMultipleOCesareaArt152 : Nat := 5
def diasAdicionalesPaternidadPrematuroArt152 : Nat := 8
def diasPaternidadEnfermedadSeveraArt152 : Nat := 25

def duracionLicenciaMaternidadDiasArt152 (nacimientoMultiple : Bool) : Dias :=
  let base := semanasLicenciaMaternidadArt152 * 7
  ⟨base + (if nacimientoMultiple then diasAdicionalesMaternidadMultipleArt152 else 0)⟩

def duracionLicenciaPaternidadDiasArt152
    (multipleOCesarea prematuroOCuidadoEspecial enfermedadSeveraODiscapacidad : Bool) : Dias :=
  if enfermedadSeveraODiscapacidad then ⟨diasPaternidadEnfermedadSeveraArt152⟩
  else
    let extraMC := if multipleOCesarea then diasAdicionalesPaternidadMultipleOCesareaArt152 else 0
    let extraPrem := if prematuroOCuidadoEspecial then diasAdicionalesPaternidadPrematuroArt152 else 0
    ⟨diasBasePaternidadArt152 + extraMC + extraPrem⟩

/-- Art. 152.1 CT: licencia opcional sin sueldo hasta `15` meses, solicitud de cesantía en `3` días para
    entrega el día `61`, y exención del `35 %` para contrato eventual de reemplazo. -/
def maxMesesLicenciaOpcionalArt152_1 : Nat := 15
def plazoSolicitudCesantiaDiasArt152_1 : Nat := 3
def diaEntregaCesantiaArt152_1 : Nat := 61

def licenciaOpcionalCuidadoValidaArt152_1
    (mesesSolicitados : Meses) (diasSolicitudCesantia diaEntregaCesantia : Dias) : Bool :=
  decide (mesesSolicitados.valor ≤ maxMesesLicenciaOpcionalArt152_1) &&
  decide (diasSolicitudCesantia.valor ≤ plazoSolicitudCesantiaDiasArt152_1) &&
  decide (diaEntregaCesantia.valor == diaEntregaCesantiaArt152_1)

def reemplazoLicenciaOpcionalExento35Art152_1 (esReemplazoLicenciaOpcional : Bool) : Bool :=
  esReemplazoLicenciaOpcional

/-- Art. 152.2 CT: licencia por adopción de `30` días desde el egresamiento institucional. -/
def diasLicenciaAdopcionArt152_2 : Nat := 30

def licenciaAdopcionEnPlazoArt152_2 (diasDesdeEgresamiento : Dias) : Bool :=
  decide (diasDesdeEgresamiento.valor ≤ diasLicenciaAdopcionArt152_2)

/-- Art. 152.3 CT: licencia sin remuneración por acuerdo en procesos penales de femicidio o muerte violenta de género. -/
def licenciaFemicidioValidaArt152_3 (calificadoSujetoProcesalPenalGenero acuerdoEmpleador : Bool) : Bool :=
  calificadoSujetoProcesalPenalGenero && acuerdoEmpleador

/-- Art. 152.4 CT: certificación de buenas prácticas por contratación/mantenimiento de trabajadores con
    enfermedades raras, huérfanas, catastróficas o de alta complejidad. -/
def elegibleCertificacionBuenasPracticasArt152_4 (contrataOMantieneEnfermedadCompleja : Bool) : Bool :=
  contrataOMantieneEnfermedadCompleja

/-- Art. 152 innumerado 1 CT: `25` días de licencia remunerada para atención de hija/o hospitalizado o con
    patología degenerativa. -/
def diasLicenciaHijoEnfermedadDegenerativaArt152Innum1 : Nat := 25

def licenciaHijoHospitalizadoValidaArt152Innum1
    (tieneCertificadoEspecialistaYHospitalizacion : Bool) (diasSolicitados : Dias) : Bool :=
  tieneCertificadoEspecialistaYHospitalizacion &&
  decide (diasSolicitados.valor ≤ diasLicenciaHijoEnfermedadDegenerativaArt152Innum1)

/-- Art. 153 CT: prohibición de terminar contrato por embarazo y de reemplazo definitivo en `12` semanas. -/
def semanasProteccionReemplazoArt153 : Nat := 12

def reemplazoDefinitivoPermitidoArt153 (semanasDesdeParto : Nat) (despidoPorEmbarazoOLactancia : Bool) : Bool :=
  !despidoPorEmbarazoOLactancia && decide (semanasDesdeParto > semanasProteccionReemplazoArt153)

/-- Art. 154 CT: estabilidad hasta `1` año por enfermedad derivada de embarazo/parto (remunerada `12` semanas)
    y prohibición de despido intempestivo desde inicio del embarazo salvo Art. 172. -/
def maxAniosIncapacidadEmbarazoArt154 : Nat := 1
def semanasRemuneradasEmbarazoArt154 : Nat := 12

def terminacionEmbarazadaPermitidaArt154
    (causalArt172 : Bool) (aniosAusenciaPorParto : Anios) (semanasPagadas : Nat) : Bool :=
  causalArt172 ||
  (decide (aniosAusenciaPorParto.valor > maxAniosIncapacidadEmbarazoArt154) &&
   decide (semanasPagadas ≥ semanasRemuneradasEmbarazoArt154))

/-- Art. 155 CT: servicio de guardería en empresas de `50` o más trabajadores; jornada de `6` horas para madre
    lactante durante `15` meses posteriores a la licencia de maternidad. -/
def minTrabajadoresGuarderiaArt155 : Nat := 50
def mesesLactanciaArt155 : Nat := 15
def horasJornadaLactanciaArt155 : Nat := 6

def requiereServicioGuarderiaArt155 (esEmpresaPermanente : Bool) (numTrabajadores : Nat) : Bool :=
  esEmpresaPermanente && decide (numTrabajadores ≥ minTrabajadoresGuarderiaArt155)

def jornadaMadreLactanteValidaArt155 (mesesPostMaternidad : Meses) (horasDiarias : Horas) : Bool :=
  if mesesPostMaternidad.valor ≤ mesesLactanciaArt155 then
    decide (horasDiarias.valor ≤ horasJornadaLactanciaArt155)
  else true

/-- Art. 156 CT: duplicación (`× 2`) de multas por reincidencia en trabajo de mujeres y menores. -/
def factorReincidenciaMujeresMenoresArt156 : Nat := 2

def factorMultaTrabajoMujeresMenoresArt156 (esReincidente : Bool) : Nat :=
  if esReincidente then factorReincidenciaMujeresMenoresArt156 else 1

/-- Art. 156 innumerado 1 CT: clasificación de actividades industriales para examen médico de menores. -/
def esActividadIndustrialExamenArt156Innum1 (t : TipoActividadExamenArt156Innum1) : Bool :=
  match t with
  | .manufacturaTransformacionOElectricidad => true
  | .edificacionEIngenieriaCivil => true
  | .transporteOManipulacionCarga => true
  | .trabajoNoIndustrialPermitido => false
  | .actividadProhibidaArt138 => false

/-- Art. 156 innumerado 2 CT: exámenes médicos gratuitos al menos `1` vez al año hasta cumplir `21` años. -/
def edadLimiteExamenesMedicosArt156Innum2 : Nat := 21
def periodicidadMinExamenesAnualArt156Innum2 : Nat := 1

def examenMedicoMenorValidoArt156Innum2
    (edad : Anios) (examenesEnElAnio : Nat) (costoCentavos : CentavosUSD) : Bool :=
  if edad.valor < edadLimiteExamenesMedicosArt156Innum2 then
    decide (examenesEnElAnio ≥ periodicidadMinExamenesAnualArt156Innum2) &&
    decide (costoCentavos.valor == 0)
  else true

/-- Art. 156 innumerado 3 CT: examen médico de preempleo previo a incorporación de adolescentes (> `15` años). -/
def edadMinimaPreempleoArt156Innum3 : Nat := 15

def habilitadoIngresoAdolescenteArt156Innum3 (edad : Anios) (tieneExamenPreempleo : Bool) : Bool :=
  decide (edad.valor ≥ edadMinimaPreempleoArt156Innum3) && tieneExamenPreempleo

/-- Art. 156 innumerado 4 CT: certificado de aptitud psicofísica archivado y disponible para inspectores. -/
def certificadoAptitudArchivadoArt156Innum4 (certificadoEmitido archivoOriginalDisponible : Bool) : Bool :=
  certificadoEmitido && archivoOriginalDisponible

/-- Art. 156 innumerado 5 CT: confidencialidad de resultados médicos salvo enfermedades de alto contagio. -/
def divulgacionResultadoMedicoPermitidaArt156Innum5
    (autoridadSaludPorAltoContagio consentimientoTrabajador : Bool) : Bool :=
  autoridadSaludPorAltoContagio || consentimientoTrabajador

/-- Art. 157 CT: contrato de aprendizaje: máx. `12` meses general; adolescentes máx. `24` meses artesanal y
    `6` meses industrial; remuneración adolescente ≥ `80 %` (`8000` bps) del adulto. -/
def maxMesesAprendizajeGeneralArt157 : Nat := 12
def maxMesesAprendizajeArtesanalAdolArt157 : Nat := 24
def maxMesesAprendizajeIndustrialAdolArt157 : Nat := 6
def minRemuneracionAprendizAdolBpsArt157 : Nat := 8000

def contratoAprendizajeValidoArt157
    (esAdolescente esArtesanal : Bool) (meses : Meses) (remuneracionAprendizAdultoBps : PuntosBase) : Bool :=
  let maxMeses :=
    if !esAdolescente then maxMesesAprendizajeGeneralArt157
    else if esArtesanal then maxMesesAprendizajeArtesanalAdolArt157
    else maxMesesAprendizajeIndustrialAdolArt157
  decide (meses.valor ≤ maxMeses) &&
  (!esAdolescente || decide (remuneracionAprendizAdultoBps.valor ≥ minRemuneracionAprendizAdolBpsArt157))

/-- Art. 158 CT: requisitos de contenido del contrato de aprendizaje (declaración ≥ `15` años en adolescentes). -/
def contratoAprendizajeCompletoArt158 (c : ContenidoAprendizajeArt158) (esAdolescente : Bool) : Bool :=
  c.oficioYMecanismosTransferencia && c.duracionEnsenanza && c.salarioGradualOFijo &&
  c.manutencionEInstruccion && (!esAdolescente || c.declaracionQuinceAniosSiAdolescente)

/-- Art. 160 CT: obligaciones del aprendiz (dedicación, respeto, cuidado, reserva, economía). -/
def cumpleObligacionesAprendizArt160 (dedicacionYRespeto cuidadoYReserva : Bool) : Bool :=
  dedicacionYRespeto && cuidadoYReserva

/-- Art. 161 CT: obligaciones del empleador hacia el aprendiz (enseñanza, pago, consideración, educación/salud, certificado). -/
def cumpleObligacionesEmpleadorAprendizArt161
    (ensenaYPaga garantizaDerechosYCertificado : Bool) : Bool :=
  ensenaYPaga && garantizaDerechosYCertificado

/-- Art. 163 CT: causales de despido del aprendiz sin responsabilidad del empleador. -/
def despidoAprendizSinResponsabilidadArt163 (_c : CausalDespidoAprendizArt163) (comprobada : Bool) : Bool :=
  comprobada

/-- Art. 164 CT: separación justificada del aprendiz genera indemnización de `1` mes de salario. -/
def mesesIndemnizacionAprendizArt164 : Nat := 1

def indemnizacionSeparacionAprendizCentavosArt164
    (salarioMensualCentavos : CentavosUSD) (_c : CausalSeparacionAprendizArt164) : CentavosUSD :=
  ⟨salarioMensualCentavos.valor * mesesIndemnizacionAprendizArt164⟩

/-- Art. 165 CT: cuota de aprendices en industria: entre `5 %` (`500` bps) y `15 %` (`1500` bps),
    o mínimo `1` aprendiz si `< 20` obreros (alternativamente pago al SECAP del `5 %`). -/
def minPorcentajeAprendicesBpsArt165 : Nat := 500
def maxPorcentajeAprendicesBpsArt165 : Nat := 1500
def umbralObrerosUnAprendizArt165 : Nat := 20

def cumpleCuotaAprendicesIndustriaArt165
    (obreros aprendices : Nat) (pagaSECAPCincoPorCiento : Bool) : Bool :=
  if pagaSECAPCincoPorCiento then true
  else if obreros < umbralObrerosUnAprendizArt165 then decide (aprendices ≥ 1)
  else decide (aprendices * 10000 ≥ obreros * minPorcentajeAprendicesBpsArt165 &&
               aprendices * 10000 ≤ obreros * maxPorcentajeAprendicesBpsArt165)

/-- Art. 166 CT: designación de maestro cuando el empleador no puede dirigir personalmente el aprendizaje. -/
def direccionAprendizajeValidaArt166 (dirigePersonalmente designoMaestro : Bool) : Bool :=
  dirigePersonalmente || designoMaestro

/-- Art. 167 CT: derecho del aprendiz a examen ante Juez del Trabajo si empleador se opone a calificación. -/
def procedeExamenJudicialAprendizArt167 (empleadorSeOponeACalificacion : Bool) : Bool :=
  empleadorSeOponeACalificacion

/-- Art. 168 CT: tope `10 %` (`1000` bps) de aprendices, máx. `24` meses artesanal / `6` meses industrial,
    remuneración ≥ `80 %` (`8000` bps) y conversión automática a contrato indefinido al vencimiento. -/
def maxPorcentajeAprendicesGeneralBpsArt168 : Nat := 1000
def maxMesesArtesanalArt168 : Nat := 24
def maxMesesIndustrialArt168 : Nat := 6
def minRemuneracionAprendizGeneralBpsArt168 : Nat := 8000

def aprendizajeGeneralValidoArt168
    (trabajadores aprendices : Nat) (esArtesanal : Bool) (meses : Meses) (remuneracionBps : PuntosBase) : Bool :=
  let maxM := if esArtesanal then maxMesesArtesanalArt168 else maxMesesIndustrialArt168
  decide (aprendices * 10000 ≤ trabajadores * maxPorcentajeAprendicesGeneralBpsArt168) &&
  decide (meses.valor ≤ maxM) &&
  decide (remuneracionBps.valor ≥ minRemuneracionAprendizGeneralBpsArt168)

def convierteEnIndefinidoAprendizajeArt168 (continuoTrasVencimiento : Bool) : Bool :=
  continuoTrasVencimiento

/-- Art. 169 CT (modulado por 49-20-IN/25): terminación por causas legales; caso fortuito o fuerza mayor
    exige cese total y definitivo de la actividad económica e imposibilidad física, alternativa y telemática. -/
def terminacionPorCausalValidaArt169
    (c : CausalTerminacionArt169) (ceseTotalDefinitivo imposiblePorTodosMediosInclTelematico : Bool) : Bool :=
  match c with
  | .casoFortuitoOFuerzaMayor => ceseTotalDefinitivo && imposiblePorTodosMediosInclTelematico
  | _ => true

/-- Art. 170 CT: terminación del Art. 169.3 sin desahucio exige conclusión efectiva, pacto escrito y finiquito. -/
def terminacionConclusionObraValidaArt170
    (conclusionEfectiva estipuladoPorEscrito finiquitoAnteAutoridad : Bool) : Bool :=
  conclusionEfectiva && estipuladoPorEscrito && finiquitoAnteAutoridad

/-- Art. 171 CT: cesión o enajenación de empresa subroga obligaciones; continuación voluntaria excluye indemnización. -/
def indemnizacionPorCesionEmpresaArt171 (trabajadorOptaPorContinuar : Bool) : Bool :=
  !trabajadorOptaPorContinuar

/-- Art. 172 CT: causales de visto bueno patronal (abandono > `3` días consecutivos en mes; denuncia IESS
    justificada otorga estabilidad por `2` años; conciliación previa). -/
def umbralAbandonoDiasArt172 : Nat := 3
def aniosEstabilidadDenunciaIESSArt172 : Nat := 2

def vistoBuenoEmpleadorProcedeArt172
    (c : CausalVistoBuenoEmpleadorArt172)
    (diasAbandonoConsecutivos : Dias)
    (denunciaIESSFueJustificada : Bool)
    (aniosDesdeDenunciaJustificada : Anios)
    (aperturaConciliacion : Bool) : Bool :=
  aperturaConciliacion &&
  match c with
  | .faltasRepetidasOAbandonoTresDias => decide (diasAbandonoConsecutivos.valor > umbralAbandonoDiasArt172)
  | .denunciaInjustificadaIESS =>
    !denunciaIESSFueJustificada &&
    decide (aniosDesdeDenunciaJustificada.valor ≥ aniosEstabilidadDenunciaIESSArt172)
  | _ => true

/-- Art. 173 CT: causales de visto bueno del trabajador (injurias, impago, cambio de labor salvo Art. 52, acoso). -/
def vistoBuenoTrabajadorProcedeArt173
    (c : CausalVistoBuenoTrabajadorArt173) (esUrgenciaArt52 : Bool) (empleadorJustificoProporcionalidad : Bool) : Bool :=
  match c with
  | .cambioLaborDistintaSalvoArt52 => !esUrgenciaArt52
  | .violenciaYAcosoLaboralEmpleador => !empleadorJustificoProporcionalidad
  | _ => true

/-- Art. 174 CT: prohibición de terminar por enfermedad no profesional ≤ `1` año (salvo embriaguez/reyerta/Art. 14),
    servicio militar o cargo público (termina tras `1` mes de cese) y descanso por parto. -/
def maxAniosEnfermedadNoProfesionalArt174 : Nat := 1
def plazoRetornoPostMilitarMesesArt174 : Nat := 1

def terminacionProhibidaArt174
    (aniosEnfermedad : Anios) (embriaguezOReyertaOExcepcionArt14 : Bool)
    (enServicioMilitarOCargoPublico : Bool) (mesesDesdeCeseMilitar : Meses) (enDescansoParto : Bool) : Bool :=
  enDescansoParto ||
  (!embriaguezOReyertaOExcepcionArt14 && decide (aniosEnfermedad.valor ≤ maxAniosEnfermedadNoProfesionalArt174)) ||
  (enServicioMilitarOCargoPublico && decide (mesesDesdeCeseMilitar.valor < plazoRetornoPostMilitarMesesArt174))

/-- Art. 175 CT: prohibición de despido intempestivo durante enfermedad no profesional hasta `1` año. -/
def maxAniosProteccionDespidoEnfermedadArt175 : Nat := 1

def despidoEnEnfermedadPermitidoArt175 (aniosEnfermedad : Anios) : Bool :=
  decide (aniosEnfermedad.valor > maxAniosProteccionDespidoEnfermedadArt175)

/-- Art. 176 CT: obligación de retorno dentro de `30` días de recuperada salud y prohibición de laborar
    para otro empleador de forma no ocasional durante la enfermedad. -/
def plazoRegresoPostEnfermedadDiasArt176 : Nat := 30

def conservaDerechoReintegroArt176
    (diasDesdeRecuperacion : Dias) (trabajoNoOcasionalOtroEmpleador : Bool) : Bool :=
  !trabajoNoOcasionalOtroEmpleador && decide (diasDesdeRecuperacion.valor ≤ plazoRegresoPostEnfermedadDiasArt176)

/-- Art. 177 CT: aviso escrito de enfermedad no profesional dentro de los `3` primeros días. -/
def plazoAvisoEnfermedadDiasArt177 : Nat := 3

def avisoEnfermedadEnPlazoArt177 (avisoPorEscritoEmpleadorEInspeccion : Bool) (diasDesdeInicio : Dias) : Bool :=
  avisoPorEscritoEmpleadorEInspeccion && decide (diasDesdeInicio.valor ≤ plazoAvisoEnfermedadDiasArt177)

/-- Art. 178 CT: comprobación médica (IESS, verificación patronal y tercer facultativo en discrepancia). -/
def enfermedadComprobadaArt178
    (certificadoMedico existeDiscrepancia dictamenTercerFacultativoFavorable : Bool) : Bool :=
  certificadoMedico && (!existeDiscrepancia || dictamenTercerFacultativoFavorable)

/-- Art. 179 CT: negativa patronal a reintegrar al trabajador recuperado genera indemnización de `6` meses. -/
def mesesIndemnizacionNegativaReintegroArt179 : Nat := 6

def indemnizacionNegativaReintegroCentavosArt179
    (remuneracionMensualCentavos : CentavosUSD) (seNegoARecibir : Bool) : CentavosUSD :=
  if seNegoARecibir then ⟨remuneracionMensualCentavos.valor * mesesIndemnizacionNegativaReintegroArt179⟩
  else ⟨0⟩

/-- Art. 182 CT: derecho a gastos de regreso a residencia habitual salvo causal de injurias graves (Art. 172.4). -/
def tieneDerechoGastosRegresoArt182 (huboTrasladoResidencia causalArt172_4Injurias : Bool) : Bool :=
  huboTrasladoResidencia && !causalArt172_4Injurias

/-- Art. 183 CT: resolución de visto bueno del inspector solo tiene valor de informe ante Juez del Trabajo. -/
def resolucionInspectorImpugnableJudicialmenteArt183 (esResolucionVistoBuenoInspector : Bool) : Bool :=
  esResolucionVistoBuenoInspector

/-- Art. 184 CT: desahucio escrito del trabajador con al menos `15` días (reducible por aceptación patronal);
    bonificación aplica también en terminación por mutuo acuerdo (Art. 169.2). -/
def plazoMinimoDesahucioDiasArt184 : Nat := 15

def desahucioValidoArt184 (escritoInclElectronico : Bool) (diasAnticipacion : Dias) (aceptacionReduccionEmpleador : Bool) : Bool :=
  escritoInclElectronico &&
  (aceptacionReduccionEmpleador || decide (diasAnticipacion.valor ≥ plazoMinimoDesahucioDiasArt184))

def procedeBonificacionDesahucioArt184 (esDesahucioTrabajador esAcuerdoMutuoArt169_2 : Bool) : Bool :=
  esDesahucioTrabajador || esAcuerdoMutuoArt169_2

/-- Art. 187 CT: despido intempestivo de dirigente sindical es ineficaz durante funciones y `1` año más,
    salvo causales del Art. 172 (y notificación al empleador si es interempresa). -/
def aniosFueroPostCargoArt187 : Nat := 1

def despidoDirigenteEsIneficazArt187
    (enEjercicioFuero : Bool) (aniosDesdeFinCargo : Anios)
    (esInterempresa notificadoEmpleador causalArt172 : Bool) : Bool :=
  !causalArt172 &&
  (!esInterempresa || notificadoEmpleador) &&
  (enEjercicioFuero || decide (aniosDesdeFinCargo.valor ≤ aniosFueroPostCargoArt187))

/-- Art. 190 CT: abandono intempestivo sin causa justificada ni reemplazo ni desahucio obliga al trabajador
    a pagar `15` días de remuneración al empleador. -/
def diasIndemnizacionAbandonoArt190 : Nat := 15

def indemnizacionAbandonoTrabajadorCentavosArt190
    (remuneracionDiariaCentavos : CentavosUSD) (causaJustificada dejoReemplazoAceptado previoDesahucio : Bool) : CentavosUSD :=
  if causaJustificada || dejoReemplazoAceptado || previoDesahucio then ⟨0⟩
  else ⟨remuneracionDiariaCentavos.valor * diasIndemnizacionAbandonoArt190⟩

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque02 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-96", categoria := .regla_derrotable, resumen := "Pago en días hábiles, horas y sitio de trabajo; prohibido en expendios alcohólicos salvo empleados.", funcionesAsociadas := ["lugarYTiempoPagoValidoArt96"] }
  , { unidadId := "art-97-1", categoria := .no_operativa, resumen := "Artículo declarado inconstitucional sin texto vigente (Sentencia 002-18-SIN-CC).", funcionesAsociadas := [] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Imputación de sobresueldos o gratificaciones al reparto individual de utilidades.", funcionesAsociadas := ["utilidadNetaPorSobresueldoCentavosArt98"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Deducción previa del 15 % de utilidades antes de reservas y participaciones directivas.", funcionesAsociadas := ["porcentajePrevioUtilidadesBpsArt99", "baseParaReservasYDirectivosCentavosArt99"] }
  , { unidadId := "art-100", categoria := .regla_derrotable, resumen := "Utilidades en empresas complementarias salvo servicios técnicos especializados independientes.", funcionesAsociadas := ["participaEnUtilidadesUsuariaArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Exoneración del pago de utilidades para artesanos respecto de operarios y aprendices.", funcionesAsociadas := ["exoneradoUtilidadesArtesanoArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Exclusión de utilidades para aportes IESS, fondo de reserva y jubilación.", funcionesAsociadas := ["utilidadComputaParaIESSOJubilacionArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Consolidación de empresas vinculadas en cadena de valor para utilidades.", funcionesAsociadas := ["consolidarUtilidadesCadenaValorArt103"] }
  , { unidadId := "art-103-1", categoria := .regla_derrotable, resumen := "Vinculación laboral desde 25 % de capital y responsabilidad subsidiaria proporcional.", funcionesAsociadas := ["umbralVinculacionCapitalBpsArt103_1", "esEmpresaVinculadaSubsidiariaArt103_1", "montoSubsidiarioProporcionalCentavosArt103_1"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Base tributaria SRI y pago de utilidades determinadas en término de 30 días.", funcionesAsociadas := ["terminoPagoDeterminacionSRI_DiasArt104", "pagoDeterminacionUtilidadesEnTerminoArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Liquidación hasta el 31 de marzo y pago de utilidades dentro de los 15 días siguientes.", funcionesAsociadas := ["plazoPagoUtilidadesDiasArt105", "mesLimiteLiquidacionArt105", "diaLimiteLiquidacionArt105", "pagoUtilidadesEnPlazoArt105"] }
  , { unidadId := "art-105-1", categoria := .regla_determinista, resumen := "Cancelación de utilidades en acciones previo acuerdo y registro bursátil.", funcionesAsociadas := ["pagoUtilidadesEnAccionesValidoArt105_1"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Depósito de utilidades no cobradas (30 días banco; 1 año + 15 días IESS; sanción duplo).", funcionesAsociadas := ["depositoUtilidadesNoCobradasEnPlazoArt106", "sancionRetardoUtilidadesNoCobradasCentavosArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "Multa de 10 a 20 SMV por falsedad dolosa o elusión de utilidades.", funcionesAsociadas := ["minMultaSMVDoloUtilidadesArt107", "maxMultaSMVDoloUtilidadesArt107", "multaDoloUtilidadesValidaArt107"] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Anticipos imputables a utilidades y exención tributaria de la participación.", funcionesAsociadas := ["utilidadGravableTributariamenteArt108"] }
  , { unidadId := "art-109", categoria := .regla_determinista, resumen := "Extensión de garantías de la remuneración a la participación en utilidades.", funcionesAsociadas := ["utilidadTieneGarantiasRemuneracionArt109"] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Competencia del Ministro de Trabajo para resolver dudas sobre utilidades.", funcionesAsociadas := ["competenteResolverDudasUtilidadesArt110"] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Exclusión de decimotercera remuneración de aportes, indemnizaciones e IR.", funcionesAsociadas := ["decimoterceraComputaParaAportesOImpuestoArt112"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Extensión de las garantías del Art. 112 a la decimocuarta remuneración.", funcionesAsociadas := ["decimocuartaTieneGarantiasArt112Art114"] }
  , { unidadId := "art-115", categoria := .regla_determinista, resumen := "Exclusión de operarios y aprendices de artesanos de las gratificaciones.", funcionesAsociadas := ["excluidoGratificacionesArtesanoArt115"] }
  , { unidadId := "art-116", categoria := .no_operativa, resumen := "Regla histórica de remisión sobre precedentes anteriores a la codificación.", funcionesAsociadas := [] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "Definición y fijación anual del SBU aplicable al sector privado sujeto al Código.", funcionesAsociadas := ["fijacionSBUAplicaSectorPrivadoArt117"] }
  , { unidadId := "art-118", categoria := .regla_mixta, resumen := "Autoconvocatoria del CNTS en 5 días hábiles y fijación subsidiaria por IPC proyectado.", funcionesAsociadas := ["plazoAutoconvocatoriaCNTSDiasArt118", "procedimientoFijacionCNTSValidoArt118"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Competencia de diálogo social y asesoramiento del Consejo Nacional del Trabajo y Salarios.", funcionesAsociadas := ["asesoramientoDialogoCNTSValidoArt119"] }
  , { unidadId := "art-120", categoria := .no_operativa, resumen := "Mandato reglamentario al Ministro sobre funcionamiento del CNTS.", funcionesAsociadas := [] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Obligación de entidades y empleadores de entregar información al CNTS.", funcionesAsociadas := ["obligadoInformarCNTSArt121"] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "Integración tripartita de 3 vocales en las comisiones sectoriales salariales.", funcionesAsociadas := ["miembrosComisionSectorialArt122", "integracionComisionSectorialValidaArt122"] }
  , { unidadId := "art-123", categoria := .regla_determinista, resumen := "Plazo de 3 meses desde la convocatoria para el informe técnico sectorial.", funcionesAsociadas := ["plazoTrabajoComisionSectorialMesesArt123", "informeComisionEnPlazoArt123"] }
  , { unidadId := "art-124", categoria := .regla_determinista, resumen := "Aprobación de fijaciones salariales mediante acuerdo ministerial.", funcionesAsociadas := ["fijacionSalarialAprobadaValidaArt124"] }
  , { unidadId := "art-125", categoria := .regla_determinista, resumen := "Exigencia de suplentes para representantes laborales y patronales.", funcionesAsociadas := ["integracionConSuplentesValidaArt125"] }
  , { unidadId := "art-126", categoria := .estandar_abierto { unidadId := "art-126", conceptoIndeterminado := "Necesidades normales de la vida del trabajador y desgaste de energía biosíquica", motivoAbstencion := "Estándares económicos y biosociales abiertos para la ponderación discrecional de las comisiones salariales.", autoridadInterprete := "Comisiones Sectoriales, Consejo Nacional de Trabajo y Salarios y Ministerio del Trabajo" }, resumen := "Criterios valorativos abiertos para la fijación de salarios mínimos.", funcionesAsociadas := [] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Apelación dentro de 3 días contra resoluciones no unánimes de comisiones sectoriales.", funcionesAsociadas := ["terminoApelacionComisionDiasArt127", "apelacionComisionValidaArt127"] }
  , { unidadId := "art-128", categoria := .regla_mixta, resumen := "Unidad Técnica Salarial: multa 25 %–100 % SMV por omitir contabilidad y validez por Registro Oficial.", funcionesAsociadas := ["minMultaUnidadSalarialBpsArt128", "maxMultaUnidadSalarialBpsArt128", "multaOmisionContabilidadValidaArt128", "fijacionSalarialPublicadaValidaArt128"] }
  , { unidadId := "art-129", categoria := .no_operativa, resumen := "Cláusula organizativa de remisión sobre conformación de comisiones de trabajo.", funcionesAsociadas := [] }
  , { unidadId := "art-130", categoria := .regla_determinista, resumen := "Prohibición y nulidad de indexación de ingresos con SBU o salario sectorial.", funcionesAsociadas := ["clausulaIndexacionSBUNulaArt130"] }
  , { unidadId := "art-131", categoria := .regla_mixta, resumen := "Unificación salarial del 15.º/16.º sueldo y componentes mensuales por USD 40.", funcionesAsociadas := ["montoComponentesIncorporacionCentavosArt131", "sumaComponentesIncorporacionValidaArt131"] }
  , { unidadId := "art-132", categoria := .regla_determinista, resumen := "Congelamiento de compensación ($12) y bonificación complementaria ($28) sin nuevos adicionales.", funcionesAsociadas := ["compensacionCostoVidaCongeladaCentavosArt132", "bonificacionComplementariaCongeladaCentavosArt132", "sumaComponentesCongeladosValidaArt132"] }
  , { unidadId := "art-133", categoria := .regla_determinista, resumen := "Mantenimiento del Salario Mínimo Vital referencial de USD 4.00.", funcionesAsociadas := ["salarioMinimoVitalReferencialCentavosArt133", "calcularSMVReferencialCentavosArt133"] }
  , { unidadId := "art-133-1", categoria := .regla_determinista, resumen := "No deducibilidad tributaria del exceso sobre brechas salariales de altos directivos.", funcionesAsociadas := ["excesoBrechaSalarialDeducibleArt133_1"] }
  , { unidadId := "art-134", categoria := .regla_determinista, resumen := "Prohibición de trabajo para menores de 15 años y sanción de doble remuneración.", funcionesAsociadas := ["edadMinimaTrabajoPorCuentaAjenaArt134", "factorDobleRemuneracionMenorArt134", "trabajoPorCuentaAjenaPermitidoEdadArt134", "remuneracionSancionMenor15CentavosArt134"] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Permiso obligatorio de 2 horas diarias para educación básica de adolescentes trabajadores.", funcionesAsociadas := ["horasLibresEducacionBasicaArt135", "horasEducacionBasicaAdolescenteValidasArt135"] }
  , { unidadId := "art-136", categoria := .regla_determinista, resumen := "Jornada máxima de adolescentes desde 15 años: 6 horas diarias y 30 horas semanales.", funcionesAsociadas := ["maxHorasDiariasAdolescenteArt136", "maxHorasSemanalesAdolescenteArt136", "jornadaTrabajoAdolescenteValidaArt136"] }
  , { unidadId := "art-137", categoria := .regla_determinista, resumen := "Prohibición de trabajo nocturno para menores de 18 años.", funcionesAsociadas := ["edadMinimaTrabajoNocturnoArt137", "trabajoNocturnoPermitidoPorEdadArt137"] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Prohibición de peores formas y trabajos peligrosos o insalubres a menores de 18 años.", funcionesAsociadas := ["TrabajoProhibidoMenorArt138", "laborAdolescentePermitidaArt138"] }
  , { unidadId := "art-139", categoria := .estandar_abierto { unidadId := "art-139", conceptoIndeterminado := "Límites máximos cuantitativos en transporte manual de carga para mujeres y adolescentes de 15 años", motivoAbstencion := "La tabla de límites máximos de peso fue omitida en la extracción de texto plano del corpus oficial; se evita fabricar umbrales numéricos no presentes en el texto.", autoridadInterprete := "Ministerio rector del trabajo y normativa técnica de seguridad y salud" }, resumen := "Límites de transporte manual de carga remitidos a tabla reglamentaria omitida en texto plano.", funcionesAsociadas := [] }
  , { unidadId := "art-140", categoria := .definicion, resumen := "Definición legal de trabajos subterráneos en minas o canteras.", funcionesAsociadas := ["esTrabajoSubterraneoArt140"] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Examen médico previo con radiografía pulmonar entre 18 y 21 años en minas subterráneas.", funcionesAsociadas := ["edadMinSubterraneoExamenArt141", "edadMaxSubterraneoExamenArt141", "requiereExamenMedicoSubterraneoArt141"] }
  , { unidadId := "art-142", categoria := .regla_derrotable, resumen := "Periodicidad anual de reconocimientos médicos subterráneos salvo plazo reglamentario menor.", funcionesAsociadas := ["periodicidadMaxExamenAniosArt142", "examenMedicoSubterraneoVigenteArt142"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Certificación por facultativo del IESS sin costo alguno para el menor o representantes.", funcionesAsociadas := ["examenIESSGratuitoValidoArt143"] }
  , { unidadId := "art-144", categoria := .regla_determinista, resumen := "Registro obligatorio en trabajos subterráneos (18–21 años) sin incluir datos médicos.", funcionesAsociadas := ["registroMinasSubterraneasValidoArt144"] }
  , { unidadId := "art-145", categoria := .regla_determinista, resumen := "Acceso del trabajador solicitante a los datos de su registro subterráneo.", funcionesAsociadas := ["accesoDatosRegistroMinasValidoArt145"] }
  , { unidadId := "art-146", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-147", categoria := .regla_determinista, resumen := "Registro especial de trabajadores adolescentes y remisión al Director Regional.", funcionesAsociadas := ["registroEspecialAdolescentesValidoArt147"] }
  , { unidadId := "art-148", categoria := .regla_determinista, resumen := "Sanciones concurrentes del Código del Trabajo y CNA por infracciones sobre menores.", funcionesAsociadas := ["sancionInfraccionMenoresAplicaArt148"] }
  , { unidadId := "art-149", categoria := .regla_determinista, resumen := "Presunción de culpa patronal e indemnización mínima doble por accidente de menor/mujer en infracción.", funcionesAsociadas := ["factorIndemnizacionMinimaMenorArt149", "indemnizacionMinimaInfraccionMenorCentavosArt149"] }
  , { unidadId := "art-150", categoria := .regla_determinista, resumen := "Prohibición de trabajo adolescente en sábados, domingos y días de descanso obligatorio.", funcionesAsociadas := ["adolescentePuedeTrabajarEnDiaArt150"] }
  , { unidadId := "art-151", categoria := .regla_determinista, resumen := "Inspección CONEPTI y destitución de autoridades que falsifiquen actas o informes.", funcionesAsociadas := ["procedeDestitucionAutoridadTrabajoArt151"] }
  , { unidadId := "art-152", categoria := .regla_mixta, resumen := "Licencias de maternidad (12 sem + 10d) y paternidad (15d + 5d + 8d o 25d).", funcionesAsociadas := ["duracionLicenciaMaternidadDiasArt152", "duracionLicenciaPaternidadDiasArt152"] }
  , { unidadId := "art-152-1", categoria := .regla_mixta, resumen := "Licencia opcional sin sueldo hasta 15 meses, cesantía 3d/61d y reemplazo exento de 35 %.", funcionesAsociadas := ["maxMesesLicenciaOpcionalArt152_1", "plazoSolicitudCesantiaDiasArt152_1", "diaEntregaCesantiaArt152_1", "licenciaOpcionalCuidadoValidaArt152_1", "reemplazoLicenciaOpcionalExento35Art152_1"] }
  , { unidadId := "art-152-2", categoria := .regla_determinista, resumen := "Licencia por adopción de 30 días desde el egresamiento institucional.", funcionesAsociadas := ["diasLicenciaAdopcionArt152_2", "licenciaAdopcionEnPlazoArt152_2"] }
  , { unidadId := "art-152-3", categoria := .regla_determinista, resumen := "Licencia acordada sin remuneración para sujeto procesal en femicidio o muerte por género.", funcionesAsociadas := ["licenciaFemicidioValidaArt152_3"] }
  , { unidadId := "art-152-4", categoria := .regla_determinista, resumen := "Certificación de buenas prácticas por inclusión laboral de enfermedades catastróficas o raras.", funcionesAsociadas := ["elegibleCertificacionBuenasPracticasArt152_4"] }
  , { unidadId := "art-152-innum-1", categoria := .regla_determinista, resumen := "Licencia remunerada de 25 días por hija o hijo hospitalizado o con patología degenerativa.", funcionesAsociadas := ["diasLicenciaHijoEnfermedadDegenerativaArt152Innum1", "licenciaHijoHospitalizadoValidaArt152Innum1"] }
  , { unidadId := "art-153", categoria := .regla_derrotable, resumen := "Prohibición de despido por embarazo, protección de reemplazo en 12 semanas y reintegro.", funcionesAsociadas := ["semanasProteccionReemplazoArt153", "reemplazoDefinitivoPermitidoArt153"] }
  , { unidadId := "art-154", categoria := .regla_derrotable, resumen := "Protección de hasta 1 año por incapacidad derivada de embarazo o parto salvo Art. 172.", funcionesAsociadas := ["maxAniosIncapacidadEmbarazoArt154", "semanasRemuneradasEmbarazoArt154", "terminacionEmbarazadaPermitidaArt154"] }
  , { unidadId := "art-154-innum-1", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-155", categoria := .regla_determinista, resumen := "Servicio de guardería desde 50 trabajadores y jornada de lactancia de 6 horas por 15 meses.", funcionesAsociadas := ["minTrabajadoresGuarderiaArt155", "mesesLactanciaArt155", "horasJornadaLactanciaArt155", "requiereServicioGuarderiaArt155", "jornadaMadreLactanteValidaArt155"] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Sanciones y duplicación por reincidencia en infracciones sobre trabajo de mujeres y menores.", funcionesAsociadas := ["factorReincidenciaMujeresMenoresArt156", "factorMultaTrabajoMujeresMenoresArt156"] }
  , { unidadId := "art-156-innum-1", categoria := .definicion, resumen := "Clasificación de empresas industriales y trabajos no industriales para exámenes médicos de menores.", funcionesAsociadas := ["TipoActividadExamenArt156Innum1", "esActividadIndustrialExamenArt156Innum1"] }
  , { unidadId := "art-156-innum-2", categoria := .regla_determinista, resumen := "Examen médico anual gratuito obligatorio hasta los 21 años de edad.", funcionesAsociadas := ["edadLimiteExamenesMedicosArt156Innum2", "periodicidadMinExamenesAnualArt156Innum2", "examenMedicoMenorValidoArt156Innum2"] }
  , { unidadId := "art-156-innum-3", categoria := .regla_determinista, resumen := "Exámenes médicos de preempleo obligatorios para adolescentes mayores de 15 años.", funcionesAsociadas := ["edadMinimaPreempleoArt156Innum3", "habilitadoIngresoAdolescenteArt156Innum3"] }
  , { unidadId := "art-156-innum-4", categoria := .regla_determinista, resumen := "Emisión y archivo del certificado médico de aptitud psicofísica para inspección.", funcionesAsociadas := ["certificadoAptitudArchivadoArt156Innum4"] }
  , { unidadId := "art-156-innum-5", categoria := .regla_derrotable, resumen := "Confidencialidad de exámenes médicos salvo enfermedades de alta probabilidad de contagio.", funcionesAsociadas := ["divulgacionResultadoMedicoPermitidaArt156Innum5"] }
  , { unidadId := "art-157", categoria := .regla_mixta, resumen := "Contrato de aprendizaje (1 año; adolescentes 2 años artesanal / 6m industrial; >=80 %).", funcionesAsociadas := ["maxMesesAprendizajeGeneralArt157", "maxMesesAprendizajeArtesanalAdolArt157", "maxMesesAprendizajeIndustrialAdolArt157", "minRemuneracionAprendizAdolBpsArt157", "contratoAprendizajeValidoArt157"] }
  , { unidadId := "art-158", categoria := .regla_determinista, resumen := "Cláusulas obligatorias del contrato de aprendizaje y edad mínima de 15 años.", funcionesAsociadas := ["ContenidoAprendizajeArt158", "contratoAprendizajeCompletoArt158"] }
  , { unidadId := "art-159", categoria := .no_operativa, resumen := "Remisión pura de la jornada del aprendiz a las reglas generales y de menores.", funcionesAsociadas := [] }
  , { unidadId := "art-160", categoria := .regla_determinista, resumen := "Obligaciones del aprendiz en taller, respeto, cuidado, reserva y economía.", funcionesAsociadas := ["cumpleObligacionesAprendizArt160"] }
  , { unidadId := "art-161", categoria := .regla_determinista, resumen := "Obligaciones del empleador hacia el aprendiz (enseñanza, pago, educación, certificado).", funcionesAsociadas := ["cumpleObligacionesEmpleadorAprendizArt161"] }
  , { unidadId := "art-162", categoria := .no_operativa, resumen := "Remisión supletoria a los artículos 42 y 45 sobre obligaciones generales.", funcionesAsociadas := [] }
  , { unidadId := "art-163", categoria := .regla_determinista, resumen := "Causales taxativas de despido del aprendiz sin responsabilidad patronal.", funcionesAsociadas := ["CausalDespidoAprendizArt163", "despidoAprendizSinResponsabilidadArt163"] }
  , { unidadId := "art-164", categoria := .regla_determinista, resumen := "Separación justificada del aprendiz con derecho a 1 mes de indemnización.", funcionesAsociadas := ["CausalSeparacionAprendizArt164", "mesesIndemnizacionAprendizArt164", "indemnizacionSeparacionAprendizCentavosArt164"] }
  , { unidadId := "art-165", categoria := .regla_mixta, resumen := "Cuota industrial de aprendices (5 %–15 % o 1 si <20 obreros) o aporte SECAP del 5 %.", funcionesAsociadas := ["minPorcentajeAprendicesBpsArt165", "maxPorcentajeAprendicesBpsArt165", "umbralObrerosUnAprendizArt165", "cumpleCuotaAprendicesIndustriaArt165"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Designación de maestro cuando el empleador no dirige personalmente el aprendizaje.", funcionesAsociadas := ["direccionAprendizajeValidaArt166"] }
  , { unidadId := "art-167", categoria := .regla_determinista, resumen := "Derecho del aprendiz a examen ante Juez del Trabajo para obtener calificación.", funcionesAsociadas := ["procedeExamenJudicialAprendizArt167"] }
  , { unidadId := "art-168", categoria := .regla_mixta, resumen := "Aprendizaje general: tope 10 %, plazos 24m/6m, >=80 % y conversión a indefinido.", funcionesAsociadas := ["aprendizajeGeneralValidoArt168", "convierteEnIndefinidoAprendizajeArt168"] }
  , { unidadId := "art-169", categoria := .regla_mixta, resumen := "Causales de terminación del contrato y modulación CC 49-20-IN/25 sobre fuerza mayor.", funcionesAsociadas := ["CausalTerminacionArt169", "terminacionPorCausalValidaArt169"] }
  , { unidadId := "art-170", categoria := .regla_determinista, resumen := "Terminación por conclusión de obra/período sin desahucio con finiquito.", funcionesAsociadas := ["terminacionConclusionObraValidaArt170"] }
  , { unidadId := "art-171", categoria := .regla_determinista, resumen := "Subrogación patronal por cesión de empresa sin indemnización si el trabajador continúa.", funcionesAsociadas := ["indemnizacionPorCesionEmpresaArt171"] }
  , { unidadId := "art-172", categoria := .regla_mixta, resumen := "Visto bueno patronal (>3 días abandono, estabilidad 2 años denuncia IESS, conciliación).", funcionesAsociadas := ["CausalVistoBuenoEmpleadorArt172", "umbralAbandonoDiasArt172", "aniosEstabilidadDenunciaIESSArt172", "vistoBuenoEmpleadorProcedeArt172"] }
  , { unidadId := "art-173", categoria := .regla_derrotable, resumen := "Causales de visto bueno del trabajador e inversión probatoria ante indicios de acoso.", funcionesAsociadas := ["CausalVistoBuenoTrabajadorArt173", "vistoBuenoTrabajadorProcedeArt173"] }
  , { unidadId := "art-174", categoria := .regla_derrotable, resumen := "Prohibiciones de terminación por enfermedad <=1 año, servicio militar (1m) y parto.", funcionesAsociadas := ["maxAniosEnfermedadNoProfesionalArt174", "plazoRetornoPostMilitarMesesArt174", "terminacionProhibidaArt174"] }
  , { unidadId := "art-175", categoria := .regla_determinista, resumen := "Prohibición de despido intempestivo durante enfermedad no profesional hasta 1 año.", funcionesAsociadas := ["maxAniosProteccionDespidoEnfermedadArt175", "despidoEnEnfermedadPermitidoArt175"] }
  , { unidadId := "art-176", categoria := .regla_determinista, resumen := "Plazo de 30 días para regreso tras recuperación y caducidad por laborar en otro empleo.", funcionesAsociadas := ["plazoRegresoPostEnfermedadDiasArt176", "conservaDerechoReintegroArt176"] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Aviso escrito de enfermedad no profesional dentro de los 3 primeros días.", funcionesAsociadas := ["plazoAvisoEnfermedadDiasArt177", "avisoEnfermedadEnPlazoArt177"] }
  , { unidadId := "art-178", categoria := .regla_determinista, resumen := "Comprobación médica IESS, verificación patronal y tercer facultativo por discrepancia.", funcionesAsociadas := ["enfermedadComprobadaArt178"] }
  , { unidadId := "art-179", categoria := .regla_determinista, resumen := "Indemnización de 6 meses de remuneración por negativa a recibir al trabajador recuperado.", funcionesAsociadas := ["mesesIndemnizacionNegativaReintegroArt179", "indemnizacionNegativaReintegroCentavosArt179"] }
  , { unidadId := "art-180", categoria := .no_operativa, resumen := "Remisión procedimental de terminación de contratos del Art. 14 a los Arts. 172 y 173.", funcionesAsociadas := [] }
  , { unidadId := "art-181", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-182", categoria := .regla_derrotable, resumen := "Derecho a gastos de regreso a residencia habitual salvo injurias graves (Art. 172.4).", funcionesAsociadas := ["tieneDerechoGastosRegresoArt182"] }
  , { unidadId := "art-183", categoria := .regla_determinista, resumen := "Resolución de visto bueno del inspector con mero valor de informe ante Juez del Trabajo.", funcionesAsociadas := ["resolucionInspectorImpugnableJudicialmenteArt183"] }
  , { unidadId := "art-184", categoria := .regla_derrotable, resumen := "Desahucio del trabajador con al menos 15 días de anticipación y bonificación en acuerdo.", funcionesAsociadas := ["plazoMinimoDesahucioDiasArt184", "desahucioValidoArt184", "procedeBonificacionDesahucioArt184"] }
  , { unidadId := "art-186", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-187", categoria := .regla_derrotable, resumen := "Ineficacia del despido de dirigente sindical en ejercicio y 1 año adicional salvo Art. 172.", funcionesAsociadas := ["aniosFueroPostCargoArt187", "despidoDirigenteEsIneficazArt187"] }
  , { unidadId := "art-189", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-190", categoria := .regla_derrotable, resumen := "Indemnización de 15 días al empleador por abandono intempestivo injustificado.", funcionesAsociadas := ["diasIndemnizacionAbandonoArt190", "indemnizacionAbandonoTrabajadorCentavosArt190"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ct_b2_utilidades_no_computan_iess_ni_jubilacion_art102 :
    utilidadComputaParaIESSOJubilacionArt102 true = false := by
  rfl

theorem thm_ct_b2_decimotercera_exenta_aportes_e_ir_art112 :
    decimoterceraComputaParaAportesOImpuestoArt112 true = false := by
  rfl

theorem thm_ct_b2_fuerza_mayor_sin_cese_definitivo_invalida_art169 :
    ∀ (t : Bool),
      terminacionPorCausalValidaArt169 .casoFortuitoOFuerzaMayor false t = false := by
  intro t
  rfl

theorem thm_ct_b2_abandono_con_causa_o_reemplazo_sin_multa_art190 :
    ∀ (d : CentavosUSD) (r p : Bool),
      indemnizacionAbandonoTrabajadorCentavosArt190 d true r p = ⟨0⟩ := by
  intro d r p
  rfl

theorem thm_ct_b2_maternidad_base_84_dias_art152 :
    (duracionLicenciaMaternidadDiasArt152 false).valor = 84 := by
  rfl

theorem thm_ct_b2_despido_dirigente_por_art172_no_es_ineficaz_art187 :
    ∀ (ef : Bool) (a : Anios) (ei ne : Bool),
      despidoDirigenteEsIneficazArt187 ef a ei ne true = false := by
  intro ef a ei ne
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    lugarYTiempoPagoValidoArt96 true false false = true ∧
    lugarYTiempoPagoValidoArt96 true true false = false ∧
    utilidadNetaPorSobresueldoCentavosArt98 ⟨1000⟩ ⟨600⟩ = ⟨400⟩ ∧
    utilidadNetaPorSobresueldoCentavosArt98 ⟨1000⟩ ⟨1000⟩ = ⟨0⟩ ∧
    baseParaReservasYDirectivosCentavosArt99 ⟨10000⟩ = ⟨8500⟩ ∧
    participaEnUtilidadesUsuariaArt100 true true true = false ∧
    participaEnUtilidadesUsuariaArt100 true false true = true ∧
    exoneradoUtilidadesArtesanoArt101 true = true ∧
    utilidadComputaParaIESSOJubilacionArt102 true = false ∧
    consolidarUtilidadesCadenaValorArt103 true = true ∧
    esEmpresaVinculadaSubsidiariaArt103_1 ⟨2499⟩ false = false ∧
    esEmpresaVinculadaSubsidiariaArt103_1 ⟨2500⟩ false = true ∧
    esEmpresaVinculadaSubsidiariaArt103_1 ⟨2501⟩ false = true ∧
    montoSubsidiarioProporcionalCentavosArt103_1 ⟨10000⟩ ⟨2500⟩ = ⟨2500⟩ ∧
    pagoDeterminacionUtilidadesEnTerminoArt104 true ⟨29⟩ = true ∧
    pagoDeterminacionUtilidadesEnTerminoArt104 true ⟨30⟩ = true ∧
    pagoDeterminacionUtilidadesEnTerminoArt104 true ⟨31⟩ = false ∧
    pagoUtilidadesEnPlazoArt105 3 30 ⟨14⟩ = true ∧
    pagoUtilidadesEnPlazoArt105 3 31 ⟨15⟩ = true ∧
    pagoUtilidadesEnPlazoArt105 3 32 ⟨15⟩ = false ∧
    pagoUtilidadesEnPlazoArt105 4 1 ⟨15⟩ = false ∧
    pagoUtilidadesEnPlazoArt105 3 31 ⟨16⟩ = false ∧
    pagoUtilidadesEnAccionesValidoArt105_1 true true true = true ∧
    depositoUtilidadesNoCobradasEnPlazoArt106 ⟨29⟩ ⟨1⟩ ⟨14⟩ = true ∧
    depositoUtilidadesNoCobradasEnPlazoArt106 ⟨30⟩ ⟨1⟩ ⟨15⟩ = true ∧
    depositoUtilidadesNoCobradasEnPlazoArt106 ⟨31⟩ ⟨1⟩ ⟨15⟩ = false ∧
    depositoUtilidadesNoCobradasEnPlazoArt106 ⟨30⟩ ⟨0⟩ ⟨15⟩ = false ∧
    depositoUtilidadesNoCobradasEnPlazoArt106 ⟨30⟩ ⟨2⟩ ⟨15⟩ = true ∧
    depositoUtilidadesNoCobradasEnPlazoArt106 ⟨30⟩ ⟨1⟩ ⟨16⟩ = false ∧
    sancionRetardoUtilidadesNoCobradasCentavosArt106 ⟨1000⟩ = ⟨2000⟩ := by
  decide

example :
    multaDoloUtilidadesValidaArt107 9 = false ∧
    multaDoloUtilidadesValidaArt107 10 = true ∧
    multaDoloUtilidadesValidaArt107 11 = true ∧
    multaDoloUtilidadesValidaArt107 19 = true ∧
    multaDoloUtilidadesValidaArt107 20 = true ∧
    multaDoloUtilidadesValidaArt107 21 = false ∧
    utilidadGravableTributariamenteArt108 true = false ∧
    utilidadTieneGarantiasRemuneracionArt109 true = true ∧
    competenteResolverDudasUtilidadesArt110 true = true ∧
    decimoterceraComputaParaAportesOImpuestoArt112 true = false ∧
    decimocuartaTieneGarantiasArt112Art114 true = true ∧
    excluidoGratificacionesArtesanoArt115 true = true ∧
    fijacionSBUAplicaSectorPrivadoArt117 true = true ∧
    procedimientoFijacionCNTSValidoArt118 false ⟨4⟩ true = true ∧
    procedimientoFijacionCNTSValidoArt118 false ⟨5⟩ true = true ∧
    procedimientoFijacionCNTSValidoArt118 false ⟨6⟩ true = false ∧
    asesoramientoDialogoCNTSValidoArt119 true = true ∧
    obligadoInformarCNTSArt121 true = true ∧
    integracionComisionSectorialValidaArt122 1 1 1 = true ∧
    integracionComisionSectorialValidaArt122 2 1 1 = false ∧
    informeComisionEnPlazoArt123 ⟨2⟩ = true ∧
    informeComisionEnPlazoArt123 ⟨3⟩ = true ∧
    informeComisionEnPlazoArt123 ⟨4⟩ = false ∧
    fijacionSalarialAprobadaValidaArt124 true = true ∧
    integracionConSuplentesValidaArt125 true true = true ∧
    apelacionComisionValidaArt127 false ⟨2⟩ = true ∧
    apelacionComisionValidaArt127 false ⟨3⟩ = true ∧
    apelacionComisionValidaArt127 false ⟨4⟩ = false ∧
    multaOmisionContabilidadValidaArt128 ⟨2499⟩ = false ∧
    multaOmisionContabilidadValidaArt128 ⟨2500⟩ = true ∧
    multaOmisionContabilidadValidaArt128 ⟨2501⟩ = true ∧
    multaOmisionContabilidadValidaArt128 ⟨9999⟩ = true ∧
    multaOmisionContabilidadValidaArt128 ⟨10000⟩ = true ∧
    multaOmisionContabilidadValidaArt128 ⟨10001⟩ = false ∧
    fijacionSalarialPublicadaValidaArt128 true = true := by
  decide

example :
    clausulaIndexacionSBUNulaArt130 true = true ∧
    sumaComponentesIncorporacionValidaArt131 true ⟨3999⟩ = false ∧
    sumaComponentesIncorporacionValidaArt131 true ⟨4000⟩ = true ∧
    sumaComponentesIncorporacionValidaArt131 true ⟨4001⟩ = false ∧
    sumaComponentesCongeladosValidaArt132 ⟨1199⟩ ⟨2800⟩ false = false ∧
    sumaComponentesCongeladosValidaArt132 ⟨1200⟩ ⟨2800⟩ false = true ∧
    sumaComponentesCongeladosValidaArt132 ⟨1201⟩ ⟨2800⟩ false = false ∧
    sumaComponentesCongeladosValidaArt132 ⟨1200⟩ ⟨2799⟩ false = false ∧
    sumaComponentesCongeladosValidaArt132 ⟨1200⟩ ⟨2801⟩ false = false ∧
    calcularSMVReferencialCentavosArt133 1 = ⟨400⟩ ∧
    excesoBrechaSalarialDeducibleArt133_1 true = false ∧
    trabajoPorCuentaAjenaPermitidoEdadArt134 ⟨14⟩ = false ∧
    trabajoPorCuentaAjenaPermitidoEdadArt134 ⟨15⟩ = true ∧
    trabajoPorCuentaAjenaPermitidoEdadArt134 ⟨16⟩ = true ∧
    remuneracionSancionMenor15CentavosArt134 ⟨1000⟩ = ⟨2000⟩ ∧
    horasEducacionBasicaAdolescenteValidasArt135 false ⟨1⟩ = false ∧
    horasEducacionBasicaAdolescenteValidasArt135 false ⟨2⟩ = true ∧
    horasEducacionBasicaAdolescenteValidasArt135 false ⟨3⟩ = true ∧
    jornadaTrabajoAdolescenteValidaArt136 ⟨5⟩ ⟨29⟩ = true ∧
    jornadaTrabajoAdolescenteValidaArt136 ⟨6⟩ ⟨30⟩ = true ∧
    jornadaTrabajoAdolescenteValidaArt136 ⟨7⟩ ⟨30⟩ = false ∧
    jornadaTrabajoAdolescenteValidaArt136 ⟨6⟩ ⟨31⟩ = false ∧
    trabajoNocturnoPermitidoPorEdadArt137 ⟨17⟩ = false ∧
    trabajoNocturnoPermitidoPorEdadArt137 ⟨18⟩ = true ∧
    trabajoNocturnoPermitidoPorEdadArt137 ⟨19⟩ = true ∧
    laborAdolescentePermitidaArt138 ⟨17⟩ (some .peligrosaOInsalubreCatalogada) = false ∧
    laborAdolescentePermitidaArt138 ⟨18⟩ (some .peligrosaOInsalubreCatalogada) = true ∧
    laborAdolescentePermitidaArt138 ⟨17⟩ none = true := by
  decide

example :
    esTrabajoSubterraneoArt140 true = true ∧
    requiereExamenMedicoSubterraneoArt141 ⟨18⟩ false = true ∧
    requiereExamenMedicoSubterraneoArt141 ⟨19⟩ false = false ∧
    requiereExamenMedicoSubterraneoArt141 ⟨20⟩ false = false ∧
    requiereExamenMedicoSubterraneoArt141 ⟨21⟩ false = true ∧
    requiereExamenMedicoSubterraneoArt141 ⟨19⟩ true = true ∧
    examenMedicoSubterraneoVigenteArt142 ⟨0⟩ false = true ∧
    examenMedicoSubterraneoVigenteArt142 ⟨1⟩ false = true ∧
    examenMedicoSubterraneoVigenteArt142 ⟨2⟩ false = false ∧
    examenIESSGratuitoValidoArt143 true ⟨0⟩ = true ∧
    examenIESSGratuitoValidoArt143 true ⟨1⟩ = false ∧
    registroMinasSubterraneasValidoArt144 true false = true ∧
    accesoDatosRegistroMinasValidoArt145 true true = true ∧
    registroEspecialAdolescentesValidoArt147 true true = true ∧
    sancionInfraccionMenoresAplicaArt148 true true = (true, true) ∧
    indemnizacionMinimaInfraccionMenorCentavosArt149 ⟨1000⟩ true = ⟨2000⟩ ∧
    adolescentePuedeTrabajarEnDiaArt150 false = true ∧
    procedeDestitucionAutoridadTrabajoArt151 true = true ∧
    duracionLicenciaMaternidadDiasArt152 false = ⟨84⟩ ∧
    duracionLicenciaMaternidadDiasArt152 true = ⟨94⟩ ∧
    duracionLicenciaPaternidadDiasArt152 false false false = ⟨15⟩ ∧
    duracionLicenciaPaternidadDiasArt152 true false false = ⟨20⟩ ∧
    duracionLicenciaPaternidadDiasArt152 false true false = ⟨23⟩ ∧
    duracionLicenciaPaternidadDiasArt152 false false true = ⟨25⟩ ∧
    licenciaOpcionalCuidadoValidaArt152_1 ⟨14⟩ ⟨2⟩ ⟨61⟩ = true ∧
    licenciaOpcionalCuidadoValidaArt152_1 ⟨15⟩ ⟨3⟩ ⟨61⟩ = true ∧
    licenciaOpcionalCuidadoValidaArt152_1 ⟨16⟩ ⟨3⟩ ⟨61⟩ = false ∧
    licenciaOpcionalCuidadoValidaArt152_1 ⟨15⟩ ⟨4⟩ ⟨61⟩ = false ∧
    licenciaOpcionalCuidadoValidaArt152_1 ⟨15⟩ ⟨3⟩ ⟨60⟩ = false ∧
    licenciaOpcionalCuidadoValidaArt152_1 ⟨15⟩ ⟨3⟩ ⟨62⟩ = false ∧
    reemplazoLicenciaOpcionalExento35Art152_1 true = true := by
  decide

example :
    licenciaAdopcionEnPlazoArt152_2 ⟨29⟩ = true ∧
    licenciaAdopcionEnPlazoArt152_2 ⟨30⟩ = true ∧
    licenciaAdopcionEnPlazoArt152_2 ⟨31⟩ = false ∧
    licenciaFemicidioValidaArt152_3 true true = true ∧
    elegibleCertificacionBuenasPracticasArt152_4 true = true ∧
    licenciaHijoHospitalizadoValidaArt152Innum1 true ⟨24⟩ = true ∧
    licenciaHijoHospitalizadoValidaArt152Innum1 true ⟨25⟩ = true ∧
    licenciaHijoHospitalizadoValidaArt152Innum1 true ⟨26⟩ = false ∧
    reemplazoDefinitivoPermitidoArt153 11 false = false ∧
    reemplazoDefinitivoPermitidoArt153 12 false = false ∧
    reemplazoDefinitivoPermitidoArt153 13 false = true ∧
    terminacionEmbarazadaPermitidaArt154 false ⟨1⟩ 12 = false ∧
    terminacionEmbarazadaPermitidaArt154 false ⟨2⟩ 11 = false ∧
    terminacionEmbarazadaPermitidaArt154 false ⟨2⟩ 12 = true ∧
    terminacionEmbarazadaPermitidaArt154 false ⟨2⟩ 13 = true ∧
    requiereServicioGuarderiaArt155 true 49 = false ∧
    requiereServicioGuarderiaArt155 true 50 = true ∧
    requiereServicioGuarderiaArt155 true 51 = true ∧
    jornadaMadreLactanteValidaArt155 ⟨14⟩ ⟨5⟩ = true ∧
    jornadaMadreLactanteValidaArt155 ⟨15⟩ ⟨6⟩ = true ∧
    jornadaMadreLactanteValidaArt155 ⟨15⟩ ⟨7⟩ = false ∧
    jornadaMadreLactanteValidaArt155 ⟨16⟩ ⟨8⟩ = true ∧
    factorMultaTrabajoMujeresMenoresArt156 false = 1 ∧
    factorMultaTrabajoMujeresMenoresArt156 true = 2 ∧
    esActividadIndustrialExamenArt156Innum1 .edificacionEIngenieriaCivil = true ∧
    esActividadIndustrialExamenArt156Innum1 .trabajoNoIndustrialPermitido = false ∧
    examenMedicoMenorValidoArt156Innum2 ⟨20⟩ 0 ⟨0⟩ = false ∧
    examenMedicoMenorValidoArt156Innum2 ⟨20⟩ 1 ⟨0⟩ = true ∧
    examenMedicoMenorValidoArt156Innum2 ⟨20⟩ 2 ⟨0⟩ = true ∧
    examenMedicoMenorValidoArt156Innum2 ⟨21⟩ 0 ⟨0⟩ = true ∧
    habilitadoIngresoAdolescenteArt156Innum3 ⟨14⟩ true = false ∧
    habilitadoIngresoAdolescenteArt156Innum3 ⟨15⟩ true = true ∧
    habilitadoIngresoAdolescenteArt156Innum3 ⟨16⟩ true = true ∧
    certificadoAptitudArchivadoArt156Innum4 true true = true ∧
    divulgacionResultadoMedicoPermitidaArt156Innum5 true false = true := by
  decide

example :
    contratoAprendizajeValidoArt157 false false ⟨11⟩ ⟨0⟩ = true ∧
    contratoAprendizajeValidoArt157 false false ⟨12⟩ ⟨0⟩ = true ∧
    contratoAprendizajeValidoArt157 false false ⟨13⟩ ⟨0⟩ = false ∧
    contratoAprendizajeValidoArt157 true true ⟨23⟩ ⟨8000⟩ = true ∧
    contratoAprendizajeValidoArt157 true true ⟨24⟩ ⟨8000⟩ = true ∧
    contratoAprendizajeValidoArt157 true true ⟨25⟩ ⟨8000⟩ = false ∧
    contratoAprendizajeValidoArt157 true false ⟨5⟩ ⟨8000⟩ = true ∧
    contratoAprendizajeValidoArt157 true false ⟨6⟩ ⟨8000⟩ = true ∧
    contratoAprendizajeValidoArt157 true false ⟨7⟩ ⟨8000⟩ = false ∧
    contratoAprendizajeValidoArt157 true false ⟨6⟩ ⟨7999⟩ = false ∧
    contratoAprendizajeValidoArt157 true false ⟨6⟩ ⟨8001⟩ = true ∧
    contratoAprendizajeCompletoArt158 ⟨true, true, true, true, true⟩ true = true ∧
    cumpleObligacionesAprendizArt160 true true = true ∧
    cumpleObligacionesEmpleadorAprendizArt161 true true = true ∧
    despidoAprendizSinResponsabilidadArt163 .faltasGravesConsideracion true = true ∧
    indemnizacionSeparacionAprendizCentavosArt164 ⟨47000⟩ .incumplimientoEmpleadorArt161_1a4 = ⟨47000⟩ ∧
    cumpleCuotaAprendicesIndustriaArt165 19 0 false = false ∧
    cumpleCuotaAprendicesIndustriaArt165 19 1 false = true ∧
    cumpleCuotaAprendicesIndustriaArt165 19 4 false = true ∧
    cumpleCuotaAprendicesIndustriaArt165 20 0 false = false ∧
    cumpleCuotaAprendicesIndustriaArt165 20 4 false = false ∧
    cumpleCuotaAprendicesIndustriaArt165 10000 499 false = false ∧
    cumpleCuotaAprendicesIndustriaArt165 10000 500 false = true ∧
    cumpleCuotaAprendicesIndustriaArt165 10000 501 false = true ∧
    cumpleCuotaAprendicesIndustriaArt165 10000 1499 false = true ∧
    cumpleCuotaAprendicesIndustriaArt165 10000 1500 false = true ∧
    cumpleCuotaAprendicesIndustriaArt165 10000 1501 false = false ∧
    direccionAprendizajeValidaArt166 false true = true ∧
    procedeExamenJudicialAprendizArt167 true = true := by
  decide

example :
    aprendizajeGeneralValidoArt168 10000 999 true ⟨23⟩ ⟨8000⟩ = true ∧
    aprendizajeGeneralValidoArt168 10000 1000 true ⟨24⟩ ⟨8000⟩ = true ∧
    aprendizajeGeneralValidoArt168 10000 1001 true ⟨24⟩ ⟨8000⟩ = false ∧
    aprendizajeGeneralValidoArt168 10000 1000 true ⟨25⟩ ⟨8000⟩ = false ∧
    aprendizajeGeneralValidoArt168 10000 1000 false ⟨5⟩ ⟨8000⟩ = true ∧
    aprendizajeGeneralValidoArt168 10000 1000 false ⟨6⟩ ⟨8000⟩ = true ∧
    aprendizajeGeneralValidoArt168 10000 1000 false ⟨7⟩ ⟨8000⟩ = false ∧
    aprendizajeGeneralValidoArt168 10000 1000 false ⟨6⟩ ⟨7999⟩ = false ∧
    aprendizajeGeneralValidoArt168 10000 1000 false ⟨6⟩ ⟨8001⟩ = true ∧
    convierteEnIndefinidoAprendizajeArt168 true = true ∧
    terminacionPorCausalValidaArt169 .casoFortuitoOFuerzaMayor true true = true ∧
    terminacionPorCausalValidaArt169 .casoFortuitoOFuerzaMayor true false = false ∧
    terminacionConclusionObraValidaArt170 true true true = true ∧
    indemnizacionPorCesionEmpresaArt171 true = false ∧
    vistoBuenoEmpleadorProcedeArt172 .faltasRepetidasOAbandonoTresDias ⟨2⟩ false ⟨0⟩ true = false ∧
    vistoBuenoEmpleadorProcedeArt172 .faltasRepetidasOAbandonoTresDias ⟨3⟩ false ⟨0⟩ true = false ∧
    vistoBuenoEmpleadorProcedeArt172 .faltasRepetidasOAbandonoTresDias ⟨4⟩ false ⟨0⟩ true = true ∧
    vistoBuenoEmpleadorProcedeArt172 .denunciaInjustificadaIESS ⟨0⟩ false ⟨1⟩ true = false ∧
    vistoBuenoEmpleadorProcedeArt172 .denunciaInjustificadaIESS ⟨0⟩ false ⟨2⟩ true = true ∧
    vistoBuenoEmpleadorProcedeArt172 .denunciaInjustificadaIESS ⟨0⟩ false ⟨3⟩ true = true ∧
    vistoBuenoTrabajadorProcedeArt173 .cambioLaborDistintaSalvoArt52 false false = true ∧
    terminacionProhibidaArt174 ⟨0⟩ false true ⟨0⟩ false = true ∧
    terminacionProhibidaArt174 ⟨1⟩ false true ⟨1⟩ false = true ∧
    terminacionProhibidaArt174 ⟨2⟩ false true ⟨1⟩ false = false ∧
    terminacionProhibidaArt174 ⟨2⟩ false true ⟨0⟩ false = true ∧
    despidoEnEnfermedadPermitidoArt175 ⟨0⟩ = false ∧
    despidoEnEnfermedadPermitidoArt175 ⟨1⟩ = false ∧
    despidoEnEnfermedadPermitidoArt175 ⟨2⟩ = true := by
  decide

example :
    conservaDerechoReintegroArt176 ⟨29⟩ false = true ∧
    conservaDerechoReintegroArt176 ⟨30⟩ false = true ∧
    conservaDerechoReintegroArt176 ⟨31⟩ false = false ∧
    avisoEnfermedadEnPlazoArt177 true ⟨2⟩ = true ∧
    avisoEnfermedadEnPlazoArt177 true ⟨3⟩ = true ∧
    avisoEnfermedadEnPlazoArt177 true ⟨4⟩ = false ∧
    enfermedadComprobadaArt178 true false false = true ∧
    indemnizacionNegativaReintegroCentavosArt179 ⟨1000⟩ true = ⟨6000⟩ ∧
    tieneDerechoGastosRegresoArt182 true false = true ∧
    resolucionInspectorImpugnableJudicialmenteArt183 true = true ∧
    desahucioValidoArt184 true ⟨14⟩ false = false ∧
    desahucioValidoArt184 true ⟨15⟩ false = true ∧
    desahucioValidoArt184 true ⟨16⟩ false = true ∧
    procedeBonificacionDesahucioArt184 false true = true ∧
    despidoDirigenteEsIneficazArt187 false ⟨0⟩ false false false = true ∧
    despidoDirigenteEsIneficazArt187 false ⟨1⟩ false false false = true ∧
    despidoDirigenteEsIneficazArt187 false ⟨2⟩ false false false = false ∧
    indemnizacionAbandonoTrabajadorCentavosArt190 ⟨1000⟩ false false false = ⟨15000⟩ := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque02
