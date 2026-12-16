import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque04

Formalización granular integral de las 105 unidades del Bloque04 del
**Código del Trabajo** (`codigo-del-trabajo`, Arts. 292–371):
- Trabajo artesanal (continuación): título de maestro, responsabilidad por retardo
  (1 % diario hasta el precio), consignación y subasta tras 8/5/3 días (10 %, 1 %,
  postura mínima 50 %), exenciones de artesanos calificados JNDA (Arts. 292–304)
- Trabajo minero: protección social, inspección SST, mujeres y menores (Art. 304-innum-1)
- Empleados privados y agentes de comercio/seguros: contrato escrito, mandatario vs.
  empleado, causales de visto bueno y prorrata por comisiones (Arts. 305–315)
- Trabajadores de transporte: cuota mínima 80 % de ecuatorianos, libreta obligatoria,
  jornada por turnos de 8h, faltas graves (>24h, >3 retrasos/mes) y servicios mínimos
  en huelga (Arts. 316–330)
- Trabajo agrícola: jornalero y destajero, deducción de alimentación máx. 25 % del
  salario mínimo sin bajar del mínimo legal, prohibiciones patronales y tutela (Arts. 331–346)
- Inclusión laboral de personas con discapacidad: modalidades, inspecciones y multa
  de 10 RBMU por omisión de SST (Arts. 346-innum-22–346-innum-24; Arts. 346-innum-1–21 derogados)
- Riesgos del trabajo: accidente, enfermedad profesional, eximentes (fuerza mayor, dolo/culpa
  grave), acción contra terceros (>30 días), incapacidad permanente absoluta (50 % / 75 %),
  incapacidad temporal (<1 año), catálogo de enfermedades, accidente in itinere y
  cálculo indemnizatorio (4 años, 180d, 365d, 2 años, renta vitalicia 66 %, ≥3 hijos) (Arts. 347–371).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque04

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-del-trabajo"
def codigoPadre : String := "CodigoTrabajo"
def bloqueId : String := "Bloque04"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-292", "art-293", "art-294", "art-295", "art-296", "art-297", "art-298", "art-299"
  , "art-300", "art-301", "art-302", "art-303", "art-304", "art-304-innum-1", "art-305", "art-306"
  , "art-307", "art-308", "art-309", "art-310", "art-311", "art-312", "art-313", "art-314"
  , "art-315", "art-316", "art-317", "art-318", "art-319", "art-320", "art-321", "art-322"
  , "art-323", "art-324", "art-325", "art-326", "art-327", "art-328", "art-329", "art-330"
  , "art-331", "art-332", "art-333", "art-334", "art-335", "art-336", "art-337", "art-338"
  , "art-339", "art-340", "art-341", "art-342", "art-343", "art-344", "art-345", "art-346"
  , "art-346-innum-1", "art-346-innum-2", "art-346-innum-3", "art-346-innum-4", "art-346-innum-5", "art-346-innum-6"
  , "art-346-innum-7", "art-346-innum-8", "art-346-innum-9", "art-346-innum-10", "art-346-innum-11", "art-346-innum-12"
  , "art-346-innum-13", "art-346-innum-14", "art-346-innum-15", "art-346-innum-16", "art-346-innum-17", "art-346-innum-18"
  , "art-346-innum-19", "art-346-innum-20", "art-346-innum-21", "art-346-innum-22", "art-346-innum-23", "art-346-innum-24"
  , "art-347", "art-348", "art-349", "art-350", "art-351", "art-352", "art-353", "art-354"
  , "art-355", "art-356", "art-357", "art-358", "art-359", "art-360", "art-361", "art-362"
  , "art-363", "art-364", "art-365", "art-366", "art-367", "art-368", "art-369", "art-370"
  , "art-371"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive MetodoFijacionPrecioArtesanalArt298 where
  | precioEstipulado
  | precioCorrientePlaza
  | avaluoPericial
  deriving DecidableEq, Repr, BEq

inductive RegimenApoderadoArt308 where
  | mandatarioDerechoComun
  | empleadoRegimenInterno
  deriving DecidableEq, Repr, BEq

inductive CausalVistoBuenoEmpleadoPrivadoArt310 where
  | revelacionSecretosODivulgacionPerjudicial
  | induccionMedianteCertificadosFalsos
  deriving DecidableEq, Repr, BEq

structure LibretaTransporteArt319 where
  nombreYEdad : Bool
  nacionalidadYDomicilio : Bool
  fechasIngresoYCese : Bool
  salarioOSueldo : Bool
  cargoYClaseNumeroVehiculo : Bool
  numeroYFechaBrevet : Bool
  deriving DecidableEq, Repr, BEq

inductive ModalidadObreroAgricolaArt333 where
  | jornalero
  | destajero
  deriving DecidableEq, Repr, BEq

structure ObligacionesObreroAgricolaArt339 where
  procuraEconomiaEmpleador : Bool
  devuelveUtilesEntregados : Bool
  cuidaUtilesYHerramientas : Bool
  contingenteEnPeligroOFuerzaMayor : Bool
  serviciosCosechaEnPeligroConRecargo : Bool
  deriving DecidableEq, Repr, BEq

inductive ModalidadInclusionDiscapacidadArt346_22 where
  | empleoOrdinario
  | empleoProtegido
  | autoempleo
  | produccionUrbanaORural
  deriving DecidableEq, Repr, BEq

inductive TipoRiesgoTrabajoArt347 where
  | accidenteTrabajo
  | enfermedadProfesional
  deriving DecidableEq, Repr, BEq

inductive CausalExencionRiesgoArt354 where
  | provocadoIntencionalOCulpaGraveVictima
  | fuerzaMayorExtranaAlTrabajo
  | derechohabienteProvocadorVoluntarioOCulpaGrave
  deriving DecidableEq, Repr, BEq

inductive ConsecuenciaAccidenteArt359 where
  | muerte
  | incapacidadPermanenteAbsoluta
  | disminucionPermanenteCapacidad
  | incapacidadTemporal
  deriving DecidableEq, Repr, BEq

inductive CategoriaEnfermedadProfesionalArt363 where
  | infecciosasYParasitarias
  | vistaYOido
  | otrasAfeccionesQuimicasOMecanicas
  | sindromesRespiratoriosAgudosPorVirus
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 292 CT: validez del título de maestro de taller (oficial, autorizado, tribunal JNDA o previo). -/
def tituloMaestroTallerValidoArt292
    (establecimientoOficialOAutorizado tribunalJNDA tituloAnteriorVigente : Bool) : Bool :=
  establecimientoOficialOAutorizado || tribunalJNDA || tituloAnteriorVigente

/-- Art. 293 CT: el maestro de taller es empleador respecto de sus operarios y aprendices. -/
def maestroEsEmpleadorArt293 (esOperarioOAprendiz : Bool) : Bool :=
  esOperarioOAprendiz

/-- Art. 294 CT: reputado contrato de trabajo para jurisdicción y procedimiento el encargo
    de obra cierta a un artesano, con independencia de quién aporte los materiales. -/
def reputaseContratoTrabajoObraArtesanalArt294
    (artesanoEjecutaObraCierta _suministraMaterialesArtesano : Bool) : Bool :=
  artesanoEjecutaObraCierta

/-- Art. 295 CT: rebaja del `1 %` (`100` bps) diario por retardo del artesano en entregar
    la obra, con tope máximo igual al precio total de la obra. -/
def rebajaDiariaRetardoArtesanoBpsArt295 : PuntosBase := ⟨100⟩

def rebajaPorRetardoArtesanoArt295
    (precioPactado : CentavosUSD) (diasRetardo : Dias) : CentavosUSD :=
  let calculada := (precioPactado.valor * rebajaDiariaRetardoArtesanoBpsArt295.valor * diasRetardo.valor) / 10000
  ⟨Nat.min calculada precioPactado.valor⟩

/-- Art. 296 CT: no retiro de obra artesanal tras `8` días habilita venta por cuenta propia
    (indemnización `10 %` = `1000` bps) o consignación judicial y subasta tras `5` días
    (`3` días si materiales del artesano son considerablemente superiores), con recargo
    diario del `1 %` (`100` bps) y postura mínima del `50 %` (`5000` bps) del avalúo. -/
def plazoRetiroObraDiasArt296 : Dias := ⟨8⟩
def plazoSubastaMaterialesContratistaDiasArt296 : Dias := ⟨5⟩
def plazoSubastaMaterialesMixtosDiasArt296 : Dias := ⟨3⟩
def indemnizacionVentaArtesanoBpsArt296 : PuntosBase := ⟨1000⟩
def indemnizacionDiariaSubastaBpsArt296 : PuntosBase := ⟨100⟩
def posturaMinimaSubastaBpsArt296 : PuntosBase := ⟨5000⟩

def habilitadaAccionNoRetiroObraArt296 (obraConcluidaEnTermino : Bool) (diasSinRetiro : Dias) : Bool :=
  obraConcluidaEnTermino && decide (diasSinRetiro.valor > plazoRetiroObraDiasArt296.valor)

def indemnizacionVentaCuentaArtesanoArt296 (precioPactado : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase precioPactado.valor indemnizacionVentaArtesanoBpsArt296⟩

def subastaJudicialProcedeArt296
    (materialesPredominantesArtesano : Bool) (diasDesdeNotificacion : Dias) : Bool :=
  if materialesPredominantesArtesano then
    decide (diasDesdeNotificacion.valor > plazoSubastaMaterialesMixtosDiasArt296.valor)
  else
    decide (diasDesdeNotificacion.valor > plazoSubastaMaterialesContratistaDiasArt296.valor)

def pagoSubastaArtesanoArt296
    (precioEstipulado anticipos : CentavosUSD) (diasRetardoPago : Dias) : CentavosUSD :=
  let base := precioEstipulado.valor - anticipos.valor
  let ind := (precioEstipulado.valor * indemnizacionDiariaSubastaBpsArt296.valor * diasRetardoPago.valor) / 10000
  ⟨base + ind⟩

def posturaSubastaAdmisibleArt296
    (postura avaluoPericial : CentavosUSD) (esAlContado : Bool) : Bool :=
  esAlContado &&
  decide (postura.valor * 10000 ≥ avaluoPericial.valor * posturaMinimaSubastaBpsArt296.valor)

/-- Art. 298 CT: determinación supletoria del precio de obra artesanal no estipulado. -/
def determinarMetodoPrecioArt298
    (precioEstipulado existePrecioPlaza : Bool) : MetodoFijacionPrecioArtesanalArt298 :=
  if precioEstipulado then .precioEstipulado
  else if existePrecioPlaza then .precioCorrientePlaza
  else .avaluoPericial

/-- Art. 299 CT: facultad del contratista de ordenar cesación pagando gastos, obra y perjuicios. -/
def procedeCesacionObraArtesanalArt299
    (pagaGastosYValorConfeccionado indemnizacionAcordadaOFijadaJuez : Bool) : Bool :=
  pagaGastosYValorConfeccionado && indemnizacionAcordadaOFijadaJuez

/-- Art. 300 CT: responsabilidad del artesano por pérdida o deterioro de materiales del contratista
    únicamente cuando media culpa propia, de sus operarios o de sus aprendices. -/
def artesanoResponsableMaterialesArt300
    (materialesContratista culpaPropiaOperariosOAprendices : Bool) : Bool :=
  materialesContratista && culpaPropiaOperariosOAprendices

/-- Art. 301 CT: alegación de nulidad por cualquiera de las partes según reglas generales. -/
def nulidadAlegablePorCualquieraArt301 (esContratoObraArt294 : Bool) : Bool :=
  esContratoObraArt294

/-- Art. 302 CT: exención patronal para artesanos calificados JNDA, manteniendo sujeción a
    salarios mínimos, despido intempestivo, vacaciones y jornada máxima respecto de operarios. -/
def sujetoAObligacionLaboralArtesanoArt302
    (calificadoJNDA esSalarioMinDespidoVacacionesOJornada : Bool) : Bool :=
  !calificadoJNDA || esSalarioMinDespidoVacacionesOJornada

/-- Art. 303 CT: atención por el IESS de accidentes y prestaciones de operarios artesanales. -/
def coberturaIESSOperariosArt303 (esOperarioArtesano : Bool) : Bool :=
  esOperarioArtesano

/-- Art. 304 CT: exención del Art. 302 inc. 1 para artesanos en organizaciones clasistas con personería. -/
def gozaExencionClasistaArt304 (perteneceOrgClasistaConPersoneria : Bool) : Bool :=
  perteneceOrgClasistaConPersoneria

/-- Art. 304-innum-1 CT: protección social y programas preventivos de SST aprobados en minería. -/
def cumpleProteccionMineraArt304_1
    (programaPreventivoAprobado cumpleNormasSSTYMenores : Bool) : Bool :=
  programaPreventivoAprobado && cumpleNormasSSTYMenores

/-- Art. 305 CT: definición de empleado privado o particular (servicios intelectuales o mixtos no ocasionales). -/
def esEmpleadoPrivadoArt305 (serviciosIntelectualesOMixtos esOcasional : Bool) : Bool :=
  serviciosIntelectualesOMixtos && !esOcasional

/-- Art. 306 CT: aplicación a servicios inmateriales en serie salvo disposición de leyes especiales. -/
def sujetoARegimenEmpleadoPrivadoArt306
    (esServicioInmaterialEnSerie existeLeyEspecialContraria : Bool) : Bool :=
  esServicioInmaterialEnSerie && !existeLeyEspecialContraria

/-- Art. 307 CT: exclusión de empleados públicos salvo aplicación de Arts. 10 y 316. -/
def excluidoPorEmpleadoPublicoArt307 (esEmpleadoPublico aplicaArt10o316 : Bool) : Bool :=
  esEmpleadoPublico && !aplicaArt10o316

/-- Art. 308 CT: distinción entre mandatario (poder general de obligar) y empleado (régimen interno). -/
def clasificarApoderadoArt308 (tienePoderGeneralRepresentarYObligar : Bool) : RegimenApoderadoArt308 :=
  if tienePoderGeneralRepresentarYObligar then .mandatarioDerechoComun
  else .empleadoRegimenInterno

/-- Art. 309 CT: exigencia formal de contrato escrito entre empleadores y empleados privados. -/
def formaContratoEmpleadoPrivadoValidaArt309 (porEscrito : Bool) : Bool :=
  porEscrito

/-- Art. 310 CT: causales especiales de terminación previo visto bueno del empleado privado. -/
def procedeVistoBuenoEmpleadoPrivadoArt310
    (tieneVistoBueno : Bool) (c : CausalVistoBuenoEmpleadoPrivadoArt310) : Bool :=
  match c with
  | .revelacionSecretosODivulgacionPerjudicial => tieneVistoBueno
  | .induccionMedianteCertificadosFalsos => tieneVistoBueno

/-- Art. 313 CT: condición de empleados privados para agentes viajeros, corredores de seguros y residentes. -/
def esAgenteEmpleadoPrivadoArt313 (realizaVentasOSegurosPorCuentaAjena : Bool) : Bool :=
  realizaVentasOSegurosPorCuentaAjena

/-- Art. 314 CT: exigencia de celebración escrita para contratos de agentes y corredores. -/
def formaContratoAgenteValidaArt314 (porEscrito : Bool) : Bool :=
  porEscrito

/-- Art. 315 CT: regulación a prorrata de comisiones cuando el agente sirve a varios empleadores. -/
def cuotaProrrataObligacionAgenteArt315
    (comisionEmpleador totalComisiones obligacionTotal : CentavosUSD) : CentavosUSD :=
  if totalComisiones.valor == 0 then ⟨0⟩
  else ⟨(obligacionTotal.valor * comisionEmpleador.valor) / totalComisiones.valor⟩

/-- Art. 316 CT: ámbito de transporte en empresas particulares, Estado, consejos provinciales y municipios. -/
def aplicaRegimenTransporteArt316 (esEmpresaParticularOPublicaTransporte : Bool) : Bool :=
  esEmpresaParticularOPublicaTransporte

/-- Art. 317 CT: amparo a choferes de Estado, GADs, diplomáticos y vehículos sin fin de lucro. -/
def choferAmparadoArt317 (prestaServicioEstadoGADDiplomaticoOSinLucro : Bool) : Bool :=
  prestaServicioEstadoGADDiplomaticoOSinLucro

/-- Art. 318 CT: cuota mínima de `80 %` (`8000` bps) de trabajadores ecuatorianos en empresas de transporte. -/
def minimoEcuatorianosTransporteBpsArt318 : PuntosBase := ⟨8000⟩

def cumpleCuotaNacionalTransporteArt318 (ecuatorianos totalTrabajadores : Nat) : Bool :=
  totalTrabajadores > 0 &&
  decide (ecuatorianos * 10000 ≥ totalTrabajadores * minimoEcuatorianosTransporteBpsArt318.valor)

/-- Art. 319 CT: verificación de los seis requisitos de contenido de la libreta de transporte. -/
def libretaTransporteCompletaArt319 (l : LibretaTransporteArt319) : Bool :=
  l.nombreYEdad && l.nacionalidadYDomicilio && l.fechasIngresoYCese &&
  l.salarioOSueldo && l.cargoYClaseNumeroVehiculo && l.numeroYFechaBrevet

/-- Art. 320 CT: prohibición de ocupar trabajadores de transporte carentes de libreta. -/
def puedeOcuparTrabajadorTransporteArt320 (tieneLibreta : Bool) : Bool :=
  tieneLibreta

/-- Art. 321 CT: deber del conductor de portar la libreta bajo sanción reglamentaria. -/
def conductorCumplePorteLibretaArt321 (portaLibreta : Bool) : Bool :=
  portaLibreta

/-- Art. 322 CT: límite al traslado territorial fuera de la circunscripción contratada. -/
def obligadoTrasladoTransporteArt322
    (mismaCircunscripcion pactadoOPrevistoCodigo : Bool) : Bool :=
  mismaCircunscripcion || pactadoOPrevistoCodigo

/-- Art. 323 CT: exclusión de la prohibición del Art. 82 para trabajadores de transporte. -/
def exentoProhibicionArt82TransporteArt323 (esTrabajadorTransporte : Bool) : Bool :=
  esTrabajadorTransporte

/-- Art. 324 CT: suficiencia de indicar geográficamente el término del viaje en el contrato. -/
def contratoViajeTransporteValidoArt324 (indicaTerminoGeograficoViaje : Bool) : Bool :=
  indicaTerminoGeograficoViaje

/-- Art. 325 CT: distribución por turnos incluyendo fines de semana y feriados con promedio
    de `8` horas diarias como jornada ordinaria. -/
def jornadaOrdinariaTransporteHorasArt325 : Horas := ⟨8⟩

def distribucionTurnosTransporteValidaArt325 (horasTotales diasTrabajados : Nat) : Bool :=
  diasTrabajados > 0 && decide (horasTotales ≤ diasTrabajados * jornadaOrdinariaTransporteHorasArt325.valor)

/-- Art. 326 CT: derecho a recargos de ley cuando existen trabajos suplementarios en transporte. -/
def derechoRecargoSuplementarioTransporteArt326 (huboTrabajoSuplementario : Bool) : Bool :=
  huboTrabajoSuplementario

/-- Art. 327 CT: exclusión de horas extraordinarias por errores en ruta o accidentes culpables. -/
def esHoraExtraordinariaTransporteArt327
    (fueraDeTurno porErrorRutaOAccidenteCulpable : Bool) : Bool :=
  fueraDeTurno && !porErrorRutaOAccidenteCulpable

/-- Art. 328 CT: establecimiento obligatorio de escalafón y ascenso riguroso por antigüedad y méritos. -/
def ascensoEscalafonTransporteValidoArt328
    (existeEscalafon sigueAntiguedadYMeritos : Bool) : Bool :=
  existeEscalafon && sigueAntiguedadYMeritos

/-- Art. 329 CT: faltas graves de despido en transporte: alcohol/drogas, falta > `24` horas sin
    aviso, retraso injusto > `3` veces en el mes o inobservancia de reglamentos de accidentes. -/
def umbralAusenciaTransporteHorasArt329 : Horas := ⟨24⟩
def umbralRetrasosMesTransporteArt329 : Nat := 3

def configuraFaltaGraveTransporteArt329
    (bajoAlcoholODrogas inobservaReglamentoAccidentes : Bool)
    (horasFaltaSinAviso : Horas) (retrasosInjustosMes : Nat) : Bool :=
  bajoAlcoholODrogas || inobservaReglamentoAccidentes ||
  decide (horasFaltaSinAviso.valor > umbralAusenciaTransporteHorasArt329.valor) ||
  decide (retrasosInjustosMes > umbralRetrasosMesTransporteArt329)

/-- Art. 330 CT: fijación de trabajadores esenciales en huelga de transporte por el Tribunal. -/
def servicioMinimoHuelgaTransporteArt330
    (importanciaYUrgenciaExigen : Bool) (trabajadoresAsignados : Nat) : Bool :=
  !importanciaYUrgenciaExigen || trabajadoresAsignados > 0

/-- Art. 332 CT: definición de empleador agrícola por cuenta propia. -/
def esEmpleadorAgricolaArt332 (cultivaTierraCuentaPropia : Bool) : Bool :=
  cultivaTierraCuentaPropia

/-- Art. 333 CT: definición de obrero agrícola remunerado en dinero en efectivo (jornalero o destajero). -/
def esObreroAgricolaArt333 (mod : ModalidadObreroAgricolaArt333) (remuneracionEnEfectivo : Bool) : Bool :=
  match mod with
  | .jornalero => remuneracionEnEfectivo
  | .destajero => remuneracionEnEfectivo

/-- Art. 334 CT: definición de jornalero agrícola. -/
def esJornaleroAgricolaArt334 (cobraJornalEnDinero : Bool) : Bool :=
  cobraJornalEnDinero

/-- Art. 335 CT: definición de destajero agrícola por unidades de obra. -/
def esDestajeroAgricolaArt335 (trabajaPorUnidadesObra : Bool) : Bool :=
  trabajaPorUnidadesObra

/-- Art. 336 CT: fijación de salarios mínimos de jornaleros por comisiones sectoriales y de trabajo. -/
def salarioMinimoJornaleroValidoArt336 (fijadoPorComisionSectorial : Bool) : Bool :=
  fijadoPorComisionSectorial

/-- Art. 337 CT: deducción por alimentación hasta `25 %` (`2500` bps) del salario mínimo,
    garantizando que el pago líquido en dinero nunca sea inferior al mínimo legal. -/
def maxDeduccionAlimentacionBpsArt337 : PuntosBase := ⟨2500⟩

def descuentoAlimentacionValidoArt337
    (deduccionCentavos salarioMinimoCentavos liquidoDineroCentavos : CentavosUSD) : Bool :=
  decide (deduccionCentavos.valor * 10000 ≤ salarioMinimoCentavos.valor * maxDeduccionAlimentacionBpsArt337.valor &&
          liquidoDineroCentavos.valor ≥ salarioMinimoCentavos.valor)

/-- Art. 339 CT: verificación de las cinco obligaciones del obrero agrícola. -/
def cumpleObligacionesAgricolaArt339 (o : ObligacionesObreroAgricolaArt339) : Bool :=
  o.procuraEconomiaEmpleador && o.devuelveUtilesEntregados && o.cuidaUtilesYHerramientas &&
  o.contingenteEnPeligroOFuerzaMayor && o.serviciosCosechaEnPeligroConRecargo

/-- Art. 341 CT: prohibiciones patronales agrícolas respecto de animales y trabajo gratuito. -/
def conductaEmpleadorAgricolaPermitidaArt341
    (obligaVenderAnimales obligaAbonarConAnimales trabajoSuplNoRemunerado usaAnimalesGratis : Bool) : Bool :=
  !obligaVenderAnimales && !obligaAbonarConAnimales &&
  !trabajoSuplNoRemunerado && !usaAnimalesGratis

/-- Art. 343 CT: competencia supletoria del Juez del Trabajo a falta de inspector del trabajo. -/
def autoridadSupletoriaAgricolaCompetenteArt343
    (existeInspectorTrabajo esJuezOAutoridadRamo : Bool) : Bool :=
  !existeInspectorTrabajo && esJuezOAutoridadRamo

/-- Art. 344 CT: apelabilidad de resoluciones del inspector ante la Dirección Regional del Trabajo. -/
def procedeApelacionResolucionInspectorArt344 (anteDireccionRegionalTrabajo : Bool) : Bool :=
  anteDireccionRegionalTrabajo

/-- Art. 346 CT: preferencia de leyes especiales y supletoriedad del Código del Trabajo sin oposición. -/
def aplicaCodigoTrabajoSupletorioModalidadArt346
    (reguladoPorLeyEspecial seOponeALeyEspecial : Bool) : Bool :=
  !reguladoPorLeyEspecial || !seOponeALeyEspecial

/-- Art. 346-innum-22 CT: inclusión laboral de personas con discapacidad y control inspectivo. -/
def inclusionLaboralDiscapacidadValidaArt346_22
    (m : ModalidadInclusionDiscapacidadArt346_22) (inspeccionPermanente : Bool) : Bool :=
  match m with
  | .empleoOrdinario => inspeccionPermanente
  | .empleoProtegido => inspeccionPermanente
  | .autoempleo => inspeccionPermanente
  | .produccionUrbanaORural => inspeccionPermanente

/-- Art. 346-innum-23 CT: multa de `10` remuneraciones básicas mínimas unificadas cuando la
    omisión de normas de SST causa lesión, perturbación funcional o discapacidad. -/
def multaSSTRBMUArt346_23 : SBU := ⟨10⟩

def multaInfraccionSSTCentavosArt346_23
    (causaLesionODiscapacidadPorOmisionSST : Bool) (rbmuCentavos : CentavosUSD) : CentavosUSD :=
  if causaLesionODiscapacidadPorOmisionSST then
    ⟨rbmuCentavos.valor * multaSSTRBMUArt346_23.cantidad⟩
  else ⟨0⟩

/-- Art. 347 CT: calificación de riesgos del trabajo (accidentes y enfermedades profesionales). -/
def esRiesgoDelTrabajoArt347 (t : TipoRiesgoTrabajoArt347) (conOcasionOConsecuenciaTrabajo : Bool) : Bool :=
  match t with
  | .accidenteTrabajo => conOcasionOConsecuenciaTrabajo
  | .enfermedadProfesional => conOcasionOConsecuenciaTrabajo

/-- Art. 348 CT: definición de accidente de trabajo por suceso imprevisto y repentino. -/
def esAccidenteDeTrabajoArt348
    (imprevistoYRepentino lesionOPerturbacion ocasionTrabajoPorCuentaAjena : Bool) : Bool :=
  imprevistoYRepentino && lesionOPerturbacion && ocasionTrabajoPorCuentaAjena

/-- Art. 349 CT: definición de enfermedad profesional causada directamente por la labor. -/
def esEnfermedadProfesionalArt349 (causaDirectaLabor produceIncapacidad : Bool) : Bool :=
  causaDirectaLabor && produceIncapacidad

/-- Art. 350 CT: alcance general del derecho a indemnización salvo remisión al régimen IESS del Art. 353. -/
def tieneDerechoIndemnizacionRiesgoArt350 (cubiertoYProtegidoIESS : Bool) : Bool :=
  !cubiertoYProtegidoIESS

/-- Art. 351 CT: obligación indemnizatoria del Estado y GADs salvo funciones militares. -/
def entidadPublicaDebeIndemnizarRiesgoArt351
    (funcionPropiaOComisionVerificada ejerceFuncionMilitar : Bool) : Bool :=
  funcionPropiaOComisionVerificada && !ejerceFuncionMilitar

/-- Art. 352 CT: tutela indemnizatoria en sanidad y salud pública por contagio o lesión en el cargo. -/
def derechoIndemnizacionSanidadArt352
    (personalSanidadOSaludPublica contagioOLesionEnCargo : Bool) : Bool :=
  personalSanidadOSaludPublica && contagioOLesionEnCargo

/-- Art. 353 CT: responsabilidad patronal subsidiaria cuando no hay protección IESS salvo Art. 354. -/
def empleadorRespondePorRiesgoArt353 (protegidoPorIESS eximenteArt354 : Bool) : Bool :=
  !protegidoPorIESS && !eximenteArt354

/-- Art. 354 CT: causales taxativas de exención de responsabilidad patronal probadas por el empleador. -/
def empleadorExentoPorRiesgoArt354
    (c : CausalExencionRiesgoArt354) (probadaPorEmpleador : Bool) : Bool :=
  match c with
  | .provocadoIntencionalOCulpaGraveVictima => probadaPorEmpleador
  | .fuerzaMayorExtranaAlTrabajo => probadaPorEmpleador
  | .derechohabienteProvocadorVoluntarioOCulpaGrave => probadaPorEmpleador

/-- Art. 355 CT: la imprudencia profesional por confianza habitual nunca exime al empleador. -/
def imprudenciaProfesionalEximeArt355 (_esImprudenciaPorConfianzaHabitual : Bool) : Bool :=
  false

/-- Art. 356 CT: seguro facultativo libera al empleador solo si iguala mínimos y surte efecto. -/
def seguroFacultativoLiberaEmpleadorArt356
    (indemnizacionAlMenosIgualCodigo seguroSurteEfecto : Bool) : Bool :=
  indemnizacionAlMenosIgualCodigo && seguroSurteEfecto

/-- Art. 357 CT: acción contra terceros causantes por el empleador tras `30` días de inacción de la víctima. -/
def plazoExclusivoVictimaTercerosDiasArt357 : Dias := ⟨30⟩

def empleadorPuedeAccionarContraTerceroArt357
    (victimaDedujoAccion : Bool) (diasDesdeAccidente : Dias) : Bool :=
  !victimaDedujoAccion &&
  decide (diasDesdeAccidente.valor > plazoExclusivoVictimaTercerosDiasArt357.valor)

/-- Art. 359 CT: clasificación de consecuencias indemnizables del accidente de trabajo. -/
def esConsecuenciaIndemnizableArt359 (c : ConsecuenciaAccidenteArt359) : Bool :=
  match c with
  | .muerte => true
  | .incapacidadPermanenteAbsoluta => true
  | .disminucionPermanenteCapacidad => true
  | .incapacidadTemporal => true

/-- Art. 360 CT: incapacidad permanente y absoluta ocular por acuidad ≤ `50 %` (`5000` bps) en el
    otro ojo o disminución de `75 %` (`7500` bps) de visión en ambos ojos. -/
def umbralAcuidadOtroOjoBpsArt360 : PuntosBase := ⟨5000⟩
def umbralDisminucionVisionAmbosOjosBpsArt360 : PuntosBase := ⟨7500⟩

def esIncapacidadPermanenteAbsolutaOcularArt360
    (perdioUnOjo : Bool) (acuidadOtroOjoBps disminucionAmbosOjosBps : PuntosBase) : Bool :=
  (perdioUnOjo && decide (acuidadOtroOjoBps.valor ≤ umbralAcuidadOtroOjoBpsArt360.valor)) ||
  decide (disminucionAmbosOjosBps.valor ≥ umbralDisminucionVisionAmbosOjosBpsArt360.valor)

/-- Art. 361 CT: disminución permanente conforme al cuadro valorativo correspondiente. -/
def esDisminucionPermanenteCapacidadArt361 (constaEnCuadroValorativo : Bool) : Bool :=
  constaEnCuadroValorativo

/-- Art. 362 CT: incapacidad temporal cuando la lesión cura dentro de `1` año dejando capacidad habitual. -/
def plazoMaxCuracionTemporalAniosArt362 : Anios := ⟨1⟩

def esIncapacidadTemporalArt362 (aniosHastaCuracion : Anios) (capacitadoTrabajoHabitual : Bool) : Bool :=
  capacitadoTrabajoHabitual &&
  decide (aniosHastaCuracion.valor ≤ plazoMaxCuracionTemporalAniosArt362.valor)

/-- Art. 363 CT: catálogo legal de enfermedades profesionales por grupo y exposición laboral. -/
def enfermedadCatalogadaProfesionalArt363
    (cat : CategoriaEnfermedadProfesionalArt363) (ocupacionExpuesta : Bool) : Bool :=
  match cat with
  | .infecciosasYParasitarias => ocupacionExpuesta
  | .vistaYOido => ocupacionExpuesta
  | .otrasAfeccionesQuimicasOMecanicas => ocupacionExpuesta
  | .sindromesRespiratoriosAgudosPorVirus => ocupacionExpuesta

/-- Art. 364 CT: firmeza irrecurrible del dictamen revisado por Comisión Central de Calificación. -/
def dictamenEnfermedadProfesionalFirmeArt364
    (calificadaPorComision revisadaPorComisionCentral : Bool) : Bool :=
  calificadaPorComision && revisadaPorComisionCentral

/-- Art. 365 CT: obligación patronal continua de asistencia médica, quirúrgica y farmacéutica. -/
def obligadoAsistenciaMedicaAccidenteArt365
    (aptoVolverATrabajo incapacidadSinRequerimientoMedico : Bool) : Bool :=
  !aptoVolverATrabajo && !incapacidadSinRequerimientoMedico

/-- Art. 366 CT: obligación de provisión y renovación normal de aparatos de prótesis y ortopedia. -/
def obligadoProtesisYOrtopediaArt366 (estimadoNecesarioPorLesion : Bool) : Bool :=
  estimadoNecesarioPorLesion

/-- Art. 367 CT: aplicación supletoria del cálculo vigente del IESS para trabajadores no afiliados. -/
def aplicaRegimenCalculoIESSNoAfiliadoArt367 (trabajadorNoAfiliado : Bool) : Bool :=
  trabajadorNoAfiliado

/-- Art. 368 CT: cobertura de accidente in itinere para trabajadores no afiliados al IESS. -/
def esAccidenteInItinereNoAfiliadoArt368
    (noAfiliadoIESS enTrayectoDomicilioTrabajo : Bool) : Bool :=
  noAfiliadoIESS && enTrayectoDomicilioTrabajo

/-- Art. 369 CT: indemnización por muerte derivada de accidente sobre sueldo de `4` años:
    `100 %` dentro de `180` días, `2/3` hasta `365` días, `1/2` antes de `2` años (`730` días)
    y `0` desde los `2` años, salvo prueba de causa extraña tras `180` días. -/
def aniosSueldoBaseMuerteArt369 : Anios := ⟨4⟩
def plazoMuerteCompletaDiasArt369 : Dias := ⟨180⟩
def plazoMuerteDosTerciosDiasArt369 : Dias := ⟨365⟩
def plazoLimiteMuerteDiasArt369 : Dias := ⟨730⟩

def indemnizacionMuerteAccidenteArt369
    (sueldoAnual : CentavosUSD) (diasDesdeAccidente : Dias) (probadaCausaExtraña : Bool) : CentavosUSD :=
  let base := sueldoAnual.valor * aniosSueldoBaseMuerteArt369.valor
  if diasDesdeAccidente.valor ≤ plazoMuerteCompletaDiasArt369.valor then
    ⟨base⟩
  else if probadaCausaExtraña then
    ⟨0⟩
  else if diasDesdeAccidente.valor ≤ plazoMuerteDosTerciosDiasArt369.valor then
    ⟨(base * 2) / 3⟩
  else if diasDesdeAccidente.valor < plazoLimiteMuerteDiasArt369.valor then
    ⟨base / 2⟩
  else
    ⟨0⟩

/-- Art. 370 CT: incapacidad absoluta y permanente: capital de `4` años de sueldo total o
    renta vitalicia del `66 %` (`6600` bps) de la última remuneración mensual. -/
def aniosSueldoIncapacidadAbsolutaArt370 : Anios := ⟨4⟩
def rentaVitaliciaIncapacidadBpsArt370 : PuntosBase := ⟨6600⟩

def indemnizacionIncapacidadAbsolutaCapitalArt370 (sueldoAnual : CentavosUSD) : CentavosUSD :=
  ⟨sueldoAnual.valor * aniosSueldoIncapacidadAbsolutaArt370.valor⟩

def rentaVitaliciaIncapacidadAbsolutaArt370 (remuneracionMensual : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase remuneracionMensual.valor rentaVitaliciaIncapacidadBpsArt370⟩

/-- Art. 371 CT: disminución permanente sobre sueldo de `4` años según porcentaje del cuadro
    valorativo; aplica el porcentaje máximo si tiene `3` o más hijos menores o `3` o más
    hijas solteras a cargo. -/
def aniosBaseDisminucionArt371 : Anios := ⟨4⟩
def umbralHijosMaximoCuadroArt371 : Nat := 3

def indemnizacionDisminucionPermanenteArt371
    (sueldoAnual : CentavosUSD)
    (porcentajeCuadroBps maximoCuadroBps : PuntosBase)
    (hijosMenoresACargo hijasSolterasACargo : Nat) : CentavosUSD :=
  let base := sueldoAnual.valor * aniosBaseDisminucionArt371.valor
  let pct :=
    if hijosMenoresACargo ≥ umbralHijosMaximoCuadroArt371 ||
       hijasSolterasACargo ≥ umbralHijosMaximoCuadroArt371 then
      maximoCuadroBps
    else
      porcentajeCuadroBps
  ⟨aplicarPuntosBase base pct⟩

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque04 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-292", categoria := .regla_determinista, resumen := "Obtención y validez de títulos de maestro de taller y tribunales JNDA.", funcionesAsociadas := ["tituloMaestroTallerValidoArt292"] }
  , { unidadId := "art-293", categoria := .regla_determinista, resumen := "Calidad de empleador del maestro de taller respecto de operarios y aprendices.", funcionesAsociadas := ["maestroEsEmpleadorArt293"] }
  , { unidadId := "art-294", categoria := .regla_determinista, resumen := "Presunción laboral procesal en encargos de obra cierta a artesanos.", funcionesAsociadas := ["reputaseContratoTrabajoObraArtesanalArt294"] }
  , { unidadId := "art-295", categoria := .regla_determinista, resumen := "Rebaja diaria del 1 % por retardo en entrega artesanal, con tope del precio.", funcionesAsociadas := ["rebajaDiariaRetardoArtesanoBpsArt295", "rebajaPorRetardoArtesanoArt295"] }
  , { unidadId := "art-296", categoria := .regla_mixta, resumen := "Reglas por falta de retiro de obra tras 8 días: venta (10 %) o subasta (5/3d, 50 %).", funcionesAsociadas := ["plazoRetiroObraDiasArt296", "plazoSubastaMaterialesContratistaDiasArt296", "plazoSubastaMaterialesMixtosDiasArt296", "indemnizacionVentaArtesanoBpsArt296", "indemnizacionDiariaSubastaBpsArt296", "posturaMinimaSubastaBpsArt296", "habilitadaAccionNoRetiroObraArt296", "indemnizacionVentaCuentaArtesanoArt296", "subastaJudicialProcedeArt296", "pagoSubastaArtesanoArt296", "posturaSubastaAdmisibleArt296"] }
  , { unidadId := "art-297", categoria := .estandar_abierto { unidadId := "art-297", conceptoIndeterminado := "Criterio judicial atendiendo índole de la obra, precio pactado y circunstancias", motivoAbstencion := "Valoración probatoria y pericial discrecional reservada al criterio del juez laboral.", autoridadInterprete := "Juez del Trabajo" }, resumen := "Estándar abierto de valoración judicial ante objeción sobre ejecución de obra artesanal.", funcionesAsociadas := [] }
  , { unidadId := "art-298", categoria := .regla_determinista, resumen := "Fijación supletoria por precio de plaza o avalúo pericial si falta estipulación.", funcionesAsociadas := ["MetodoFijacionPrecioArtesanalArt298", "determinarMetodoPrecioArt298"] }
  , { unidadId := "art-299", categoria := .regla_mixta, resumen := "Cesación unilateral de obra por contratista pagando gastos, avalúo e indemnización.", funcionesAsociadas := ["procedeCesacionObraArtesanalArt299"] }
  , { unidadId := "art-300", categoria := .regla_derrotable, resumen := "Responsabilidad del artesano por materiales del contratista solo ante culpa.", funcionesAsociadas := ["artesanoResponsableMaterialesArt300"] }
  , { unidadId := "art-301", categoria := .regla_determinista, resumen := "Régimen general de nulidad alegable por cualquiera y exclusión de juramento deferido.", funcionesAsociadas := ["nulidadAlegablePorCualquieraArt301"] }
  , { unidadId := "art-302", categoria := .regla_derrotable, resumen := "Exención general de artesanos JNDA salvo salarios mínimos, despido, vacaciones y jornada.", funcionesAsociadas := ["sujetoAObligacionLaboralArtesanoArt302"] }
  , { unidadId := "art-303", categoria := .regla_determinista, resumen := "Atención del IESS a accidentes y prestaciones de operarios artesanales.", funcionesAsociadas := ["coberturaIESSOperariosArt303"] }
  , { unidadId := "art-304", categoria := .regla_determinista, resumen := "Extensión de exención del Art. 302 a artesanos en organizaciones clasistas con personería.", funcionesAsociadas := ["gozaExencionClasistaArt304"] }
  , { unidadId := "art-304-innum-1", categoria := .regla_determinista, resumen := "Protección social minera, supervisión de mujeres/menores y programas preventivos SST.", funcionesAsociadas := ["cumpleProteccionMineraArt304_1"] }
  , { unidadId := "art-305", categoria := .definicion, resumen := "Definición de empleado privado por servicios intelectuales o mixtos no ocasionales.", funcionesAsociadas := ["esEmpleadoPrivadoArt305"] }
  , { unidadId := "art-306", categoria := .regla_derrotable, resumen := "Sujeción de servicios inmateriales en serie salvo leyes especiales.", funcionesAsociadas := ["sujetoARegimenEmpleadoPrivadoArt306"] }
  , { unidadId := "art-307", categoria := .regla_derrotable, resumen := "Exclusión de empleados públicos salvo Arts. 10 y 316.", funcionesAsociadas := ["excluidoPorEmpleadoPublicoArt307"] }
  , { unidadId := "art-308", categoria := .regla_determinista, resumen := "Distinción entre mandatario con poder general y empleado de régimen interno.", funcionesAsociadas := ["RegimenApoderadoArt308", "clasificarApoderadoArt308"] }
  , { unidadId := "art-309", categoria := .regla_determinista, resumen := "Exigencia de forma escrita para contratos de empleados privados.", funcionesAsociadas := ["formaContratoEmpleadoPrivadoValidaArt309"] }
  , { unidadId := "art-310", categoria := .regla_determinista, resumen := "Causales de visto bueno para empleados privados por secretos o certificados falsos.", funcionesAsociadas := ["CausalVistoBuenoEmpleadoPrivadoArt310", "procedeVistoBuenoEmpleadoPrivadoArt310"] }
  , { unidadId := "art-311", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-312", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-313", categoria := .definicion, resumen := "Calificación como empleados privados de agentes viajeros, de seguros y residentes.", funcionesAsociadas := ["esAgenteEmpleadoPrivadoArt313"] }
  , { unidadId := "art-314", categoria := .regla_determinista, resumen := "Solemnidad escrita obligatoria en contratos de agentes viajeros y de seguros.", funcionesAsociadas := ["formaContratoAgenteValidaArt314"] }
  , { unidadId := "art-315", categoria := .regla_determinista, resumen := "Prorrata de obligaciones laborales según comisiones cuando sirve a varios empleadores.", funcionesAsociadas := ["cuotaProrrataObligacionAgenteArt315"] }
  , { unidadId := "art-316", categoria := .regla_determinista, resumen := "Ámbito de transporte en empresas particulares, Estado y gobiernos seccionales.", funcionesAsociadas := ["aplicaRegimenTransporteArt316"] }
  , { unidadId := "art-317", categoria := .regla_determinista, resumen := "Amparo a choferes de Estado, GADs, diplomáticos y vehículos sin fin de lucro.", funcionesAsociadas := ["choferAmparadoArt317"] }
  , { unidadId := "art-318", categoria := .regla_determinista, resumen := "Cuota mínima del 80 % de trabajadores ecuatorianos en empresas de transporte.", funcionesAsociadas := ["minimoEcuatorianosTransporteBpsArt318", "cumpleCuotaNacionalTransporteArt318"] }
  , { unidadId := "art-319", categoria := .regla_determinista, resumen := "Contenido obligatorio de seis rubros en la libreta del trabajador de transporte.", funcionesAsociadas := ["LibretaTransporteArt319", "libretaTransporteCompletaArt319"] }
  , { unidadId := "art-320", categoria := .regla_determinista, resumen := "Prohibición de ocupar trabajadores de transporte que carezcan de libreta.", funcionesAsociadas := ["puedeOcuparTrabajadorTransporteArt320"] }
  , { unidadId := "art-321", categoria := .regla_determinista, resumen := "Obligación del conductor de portar la libreta consigo bajo multa reglamentaria.", funcionesAsociadas := ["conductorCumplePorteLibretaArt321"] }
  , { unidadId := "art-322", categoria := .regla_derrotable, resumen := "Protección contra traslados fuera de circunscripción salvo ley o contrato.", funcionesAsociadas := ["obligadoTrasladoTransporteArt322"] }
  , { unidadId := "art-323", categoria := .regla_determinista, resumen := "Exención de la prohibición del Art. 82 para trabajadores de transporte.", funcionesAsociadas := ["exentoProhibicionArt82TransporteArt323"] }
  , { unidadId := "art-324", categoria := .regla_determinista, resumen := "Suficiencia de designar geográficamente el término del viaje en el contrato.", funcionesAsociadas := ["contratoViajeTransporteValidoArt324"] }
  , { unidadId := "art-325", categoria := .regla_determinista, resumen := "Distribución de turnos en transporte con promedio de 8 horas diarias ordinarias.", funcionesAsociadas := ["jornadaOrdinariaTransporteHorasArt325", "distribucionTurnosTransporteValidaArt325"] }
  , { unidadId := "art-326", categoria := .regla_determinista, resumen := "Derecho a recargos legales por trabajos suplementarios en transporte.", funcionesAsociadas := ["derechoRecargoSuplementarioTransporteArt326"] }
  , { unidadId := "art-327", categoria := .regla_determinista, resumen := "Exclusión de horas extras por errores en ruta o accidentes culpables.", funcionesAsociadas := ["esHoraExtraordinariaTransporteArt327"] }
  , { unidadId := "art-328", categoria := .regla_determinista, resumen := "Escalafón obligatorio y ascenso riguroso por antigüedad y méritos en transporte.", funcionesAsociadas := ["ascensoEscalafonTransporteValidoArt328"] }
  , { unidadId := "art-329", categoria := .regla_determinista, resumen := "Faltas graves en transporte: alcohol, ausencia >24h, >3 retrasos/mes y reglamentos.", funcionesAsociadas := ["umbralAusenciaTransporteHorasArt329", "umbralRetrasosMesTransporteArt329", "configuraFaltaGraveTransporteArt329"] }
  , { unidadId := "art-330", categoria := .regla_mixta, resumen := "Fijación de trabajadores esenciales durante huelga de transporte por el Tribunal.", funcionesAsociadas := ["servicioMinimoHuelgaTransporteArt330"] }
  , { unidadId := "art-331", categoria := .no_operativa, resumen := "Cláusula introductoria de ámbito del capítulo entre empleador y obrero agrícola.", funcionesAsociadas := [] }
  , { unidadId := "art-332", categoria := .definicion, resumen := "Definición de empleador agrícola por cultivo de tierra por cuenta propia.", funcionesAsociadas := ["esEmpleadorAgricolaArt332"] }
  , { unidadId := "art-333", categoria := .definicion, resumen := "Definición de obrero agrícola en efectivo bajo modalidad jornalero o destajero.", funcionesAsociadas := ["ModalidadObreroAgricolaArt333", "esObreroAgricolaArt333"] }
  , { unidadId := "art-334", categoria := .definicion, resumen := "Definición de jornalero agrícola remunerado por jornal en dinero.", funcionesAsociadas := ["esJornaleroAgricolaArt334"] }
  , { unidadId := "art-335", categoria := .definicion, resumen := "Definición de destajero agrícola remunerado por unidades de obra.", funcionesAsociadas := ["esDestajeroAgricolaArt335"] }
  , { unidadId := "art-336", categoria := .regla_determinista, resumen := "Competencia de comisiones sectoriales para fijar salarios mínimos de jornaleros.", funcionesAsociadas := ["salarioMinimoJornaleroValidoArt336"] }
  , { unidadId := "art-337", categoria := .regla_determinista, resumen := "Tope del 25 % en descuento por alimentación garantizando el salario mínimo en dinero.", funcionesAsociadas := ["maxDeduccionAlimentacionBpsArt337", "descuentoAlimentacionValidoArt337"] }
  , { unidadId := "art-338", categoria := .no_operativa, resumen := "Remisión normativa pura a disposiciones generales sobre jornada, descansos y vacaciones.", funcionesAsociadas := [] }
  , { unidadId := "art-339", categoria := .regla_determinista, resumen := "Deberes específicos del obrero agrícola, cuidado de útiles y auxilio en cosechas.", funcionesAsociadas := ["ObligacionesObreroAgricolaArt339", "cumpleObligacionesAgricolaArt339"] }
  , { unidadId := "art-340", categoria := .estandar_abierto { unidadId := "art-340", conceptoIndeterminado := "Límites razonables de las tareas por unidades de obra y existencia de motivo", motivoAbstencion := "Apreciación técnica y circunstancial del inspector sobre cargas agrícolas razonables.", autoridadInterprete := "Inspector del Trabajo" }, resumen := "Estándar abierto sobre reducción de tareas agrícolas a límites razonables.", funcionesAsociadas := [] }
  , { unidadId := "art-341", categoria := .regla_determinista, resumen := "Prohibiciones al empleador agrícola sobre animales del obrero y trabajo gratuito.", funcionesAsociadas := ["conductaEmpleadorAgricolaPermitidaArt341"] }
  , { unidadId := "art-342", categoria := .estandar_abierto { unidadId := "art-342", conceptoIndeterminado := "Criterio prudente del inspector tras oír a interesados y procurar conciliación", motivoAbstencion := "Resolución administrativa basada en criterio prudencial e inmediación conciliatoria.", autoridadInterprete := "Inspector del Trabajo" }, resumen := "Estándar abierto para resolución de reclamaciones agrícolas según criterio del inspector.", funcionesAsociadas := [] }
  , { unidadId := "art-343", categoria := .regla_derrotable, resumen := "Supletoriedad competencial del Juez del Trabajo o autoridad del ramo sin inspector.", funcionesAsociadas := ["autoridadSupletoriaAgricolaCompetenteArt343"] }
  , { unidadId := "art-344", categoria := .regla_determinista, resumen := "Recurso de apelación ante la Dirección Regional del Trabajo contra resoluciones.", funcionesAsociadas := ["procedeApelacionResolucionInspectorArt344"] }
  , { unidadId := "art-345", categoria := .no_operativa, resumen := "Habilitación reglamentaria presidencial según características físicas y sociales regionales.", funcionesAsociadas := [] }
  , { unidadId := "art-346", categoria := .regla_derrotable, resumen := "Preferencia de leyes especiales y supletoriedad del Código cuando no exista oposición.", funcionesAsociadas := ["aplicaCodigoTrabajoSupletorioModalidadArt346"] }
  , { unidadId := "art-346-innum-1", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-2", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-3", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-4", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-5", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-6", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-7", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-8", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-9", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-10", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-11", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-12", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-13", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-14", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-15", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-16", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-17", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-18", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-19", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-20", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-21", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-346-innum-22", categoria := .regla_determinista, resumen := "Garantía estatal de inclusión laboral para personas con discapacidad e inspecciones.", funcionesAsociadas := ["ModalidadInclusionDiscapacidadArt346_22", "inclusionLaboralDiscapacidadValidaArt346_22"] }
  , { unidadId := "art-346-innum-23", categoria := .regla_determinista, resumen := "Multa de 10 RBMU para CONADIS por omisión de SST causante de lesión o discapacidad.", funcionesAsociadas := ["multaSSTRBMUArt346_23", "multaInfraccionSSTCentavosArt346_23"] }
  , { unidadId := "art-346-innum-24", categoria := .no_operativa, resumen := "Remisión pura a normas y procedimientos generales para trabajadores con discapacidad.", funcionesAsociadas := [] }
  , { unidadId := "art-347", categoria := .definicion, resumen := "Definición de riesgos del trabajo comprendiendo accidentes y enfermedades profesionales.", funcionesAsociadas := ["TipoRiesgoTrabajoArt347", "esRiesgoDelTrabajoArt347"] }
  , { unidadId := "art-348", categoria := .definicion, resumen := "Definición de accidente de trabajo por suceso imprevisto y repentino con lesión.", funcionesAsociadas := ["esAccidenteDeTrabajoArt348"] }
  , { unidadId := "art-349", categoria := .definicion, resumen := "Definición de enfermedades profesionales causadas directamente por la labor.", funcionesAsociadas := ["esEnfermedadProfesionalArt349"] }
  , { unidadId := "art-350", categoria := .regla_derrotable, resumen := "Alcance general del derecho a indemnización salvo cobertura IESS del Art. 353.", funcionesAsociadas := ["tieneDerechoIndemnizacionRiesgoArt350"] }
  , { unidadId := "art-351", categoria := .regla_derrotable, resumen := "Deber indemnizatorio del Estado y GADs para servidores, salvo funciones militares.", funcionesAsociadas := ["entidadPublicaDebeIndemnizarRiesgoArt351"] }
  , { unidadId := "art-352", categoria := .regla_determinista, resumen := "Protección de personal y deudos en sanidad y salud pública por contagio o lesión.", funcionesAsociadas := ["derechoIndemnizacionSanidadArt352"] }
  , { unidadId := "art-353", categoria := .regla_derrotable, resumen := "Responsabilidad directa del empleador ante falta de protección IESS salvo Art. 354.", funcionesAsociadas := ["empleadorRespondePorRiesgoArt353"] }
  , { unidadId := "art-354", categoria := .regla_determinista, resumen := "Causales taxativas de exención patronal por dolo/culpa grave o fuerza mayor extraña.", funcionesAsociadas := ["CausalExencionRiesgoArt354", "empleadorExentoPorRiesgoArt354"] }
  , { unidadId := "art-355", categoria := .regla_determinista, resumen := "Inexcusabilidad patronal frente a la imprudencia profesional por hábito laboral.", funcionesAsociadas := ["imprudenciaProfesionalEximeArt355"] }
  , { unidadId := "art-356", categoria := .regla_derrotable, resumen := "Seguro facultativo para no afiliados y subsistencia patronal si no surte efecto.", funcionesAsociadas := ["seguroFacultativoLiberaEmpleadorArt356"] }
  , { unidadId := "art-357", categoria := .regla_determinista, resumen := "Subrogación del empleador para accionar contra terceros tras 30 días sin demanda.", funcionesAsociadas := ["plazoExclusivoVictimaTercerosDiasArt357", "empleadorPuedeAccionarContraTerceroArt357"] }
  , { unidadId := "art-358", categoria := .no_operativa, resumen := "Remisión normativa residual al derecho común para hechos no comprendidos.", funcionesAsociadas := [] }
  , { unidadId := "art-359", categoria := .definicion, resumen := "Clasificación de consecuencias indemnizables: muerte, incapacidad y disminución.", funcionesAsociadas := ["ConsecuenciaAccidenteArt359", "esConsecuenciaIndemnizableArt359"] }
  , { unidadId := "art-360", categoria := .regla_determinista, resumen := "Causales de incapacidad permanente absoluta incluyendo umbrales oculares 50 % y 75 %.", funcionesAsociadas := ["umbralAcuidadOtroOjoBpsArt360", "umbralDisminucionVisionAmbosOjosBpsArt360", "esIncapacidadPermanenteAbsolutaOcularArt360"] }
  , { unidadId := "art-361", categoria := .regla_determinista, resumen := "Determinación de disminución permanente según cuadro valorativo legal.", funcionesAsociadas := ["esDisminucionPermanenteCapacidadArt361"] }
  , { unidadId := "art-362", categoria := .regla_determinista, resumen := "Incapacidad temporal por lesión curada dentro de 1 año manteniendo aptitud habitual.", funcionesAsociadas := ["plazoMaxCuracionTemporalAniosArt362", "esIncapacidadTemporalArt362"] }
  , { unidadId := "art-363", categoria := .definicion, resumen := "Catálogo oficial de enfermedades profesionales en cuatro categorías.", funcionesAsociadas := ["CategoriaEnfermedadProfesionalArt363", "enfermedadCatalogadaProfesionalArt363"] }
  , { unidadId := "art-364", categoria := .regla_determinista, resumen := "Calificación por Comisión de Riesgos, revisión central e irrecurribilidad.", funcionesAsociadas := ["dictamenEnfermedadProfesionalFirmeArt364"] }
  , { unidadId := "art-365", categoria := .regla_determinista, resumen := "Asistencia médica, quirúrgica y farmacéutica obligatoria sin reembolso.", funcionesAsociadas := ["obligadoAsistenciaMedicaAccidenteArt365"] }
  , { unidadId := "art-366", categoria := .regla_determinista, resumen := "Provisión y renovación normal de aparatos de prótesis y ortopedia necesarios.", funcionesAsociadas := ["obligadoProtesisYOrtopediaArt366"] }
  , { unidadId := "art-367", categoria := .regla_derrotable, resumen := "Sustitución por reglas vigentes del IESS para cálculo en trabajadores no afiliados.", funcionesAsociadas := ["aplicaRegimenCalculoIESSNoAfiliadoArt367"] }
  , { unidadId := "art-368", categoria := .regla_determinista, resumen := "Cobertura de accidente in itinere entre domicilio y trabajo para no afiliados.", funcionesAsociadas := ["esAccidenteInItinereNoAfiliadoArt368"] }
  , { unidadId := "art-369", categoria := .regla_derrotable, resumen := "Indemnización por muerte (4 años): 100 % ≤180d, 2/3 ≤365d, 1/2 <2 años, 0 ≥2 años.", funcionesAsociadas := ["aniosSueldoBaseMuerteArt369", "plazoMuerteCompletaDiasArt369", "plazoMuerteDosTerciosDiasArt369", "plazoLimiteMuerteDiasArt369", "indemnizacionMuerteAccidenteArt369"] }
  , { unidadId := "art-370", categoria := .regla_determinista, resumen := "Incapacidad absoluta permanente: capital de 4 años o renta vitalicia del 66 %.", funcionesAsociadas := ["aniosSueldoIncapacidadAbsolutaArt370", "rentaVitaliciaIncapacidadBpsArt370", "indemnizacionIncapacidadAbsolutaCapitalArt370", "rentaVitaliciaIncapacidadAbsolutaArt370"] }
  , { unidadId := "art-371", categoria := .regla_mixta, resumen := "Disminución permanente sobre 4 años; porcentaje máximo si hay ≥3 hijos o hijas.", funcionesAsociadas := ["aniosBaseDisminucionArt371", "umbralHijosMaximoCuadroArt371", "indemnizacionDisminucionPermanenteArt371"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ct_b4_rebaja_retardo_artesano_acotada_precio_art295 :
    ∀ (p : CentavosUSD) (d : Dias),
      (rebajaPorRetardoArtesanoArt295 p d).valor ≤ p.valor := by
  intro p d
  unfold rebajaPorRetardoArtesanoArt295
  exact Nat.min_le_right _ p.valor

theorem thm_ct_b4_imprudencia_profesional_nunca_exime_art355 :
    ∀ (b : Bool), imprudenciaProfesionalEximeArt355 b = false := by
  intro b
  rfl

theorem thm_ct_b4_descuento_alimentacion_garantiza_minimo_art337 :
    ∀ (d s l : CentavosUSD),
      l.valor < s.valor →
      descuentoAlimentacionValidoArt337 d s l = false := by
  intro d s l hls
  unfold descuentoAlimentacionValidoArt337 maxDeduccionAlimentacionBpsArt337
  simp only [decide_eq_false_iff_not, Bool.and_eq_true, decide_eq_true_eq]
  intro ⟨_, h2⟩
  omega

theorem thm_ct_b4_muerte_despues_dos_anios_sin_indemnizacion_muerte_art369 :
    ∀ (s : CentavosUSD) (d : Dias) (ex : Bool),
      d.valor ≥ 730 →
      indemnizacionMuerteAccidenteArt369 s d ex = ⟨0⟩ := by
  intro s d ex hd
  unfold indemnizacionMuerteAccidenteArt369
  unfold plazoMuerteCompletaDiasArt369 plazoMuerteDosTerciosDiasArt369 plazoLimiteMuerteDiasArt369
  have h1 : ¬ (d.valor ≤ 180) := by omega
  have h2 : ¬ (d.valor ≤ 365) := by omega
  have h3 : ¬ (d.valor < 730) := by omega
  simp only [h1, h2, h3, ↓reduceIte]
  cases ex <;> simp

theorem thm_ct_b4_renta_vitalicia_acotada_remuneracion_art370 :
    ∀ (r : CentavosUSD),
      (rentaVitaliciaIncapacidadAbsolutaArt370 r).valor ≤ r.valor := by
  intro r
  unfold rentaVitaliciaIncapacidadAbsolutaArt370 aplicarPuntosBase rentaVitaliciaIncapacidadBpsArt370
  dsimp
  omega

theorem thm_ct_b4_disminucion_con_tres_hijos_aplica_maximo_art371 :
    ∀ (s : CentavosUSD) (pct maxPct : PuntosBase) (hMen hSol : Nat),
      hMen ≥ 3 →
      indemnizacionDisminucionPermanenteArt371 s pct maxPct hMen hSol =
      ⟨aplicarPuntosBase (s.valor * 4) maxPct⟩ := by
  intro s pct maxPct hMen hSol hh
  unfold indemnizacionDisminucionPermanenteArt371 aniosBaseDisminucionArt371 umbralHijosMaximoCuadroArt371
  have hc : (hMen ≥ 3 || hSol ≥ 3) = true := by
    simp only [Bool.or_eq_true, decide_eq_true_eq]
    left
    exact hh
  simp [hc]

theorem thm_ct_b4_cuota_transporte_exige_80_por_ciento_art318 :
    ∀ (e t : Nat),
      t > 0 →
      e * 10000 < t * 8000 →
      cumpleCuotaNacionalTransporteArt318 e t = false := by
  intro e t ht het
  unfold cumpleCuotaNacionalTransporteArt318 minimoEcuatorianosTransporteBpsArt318
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  omega

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    tituloMaestroTallerValidoArt292 true false false = true ∧
    maestroEsEmpleadorArt293 true = true ∧
    reputaseContratoTrabajoObraArtesanalArt294 true false = true ∧
    rebajaPorRetardoArtesanoArt295 ⟨10000⟩ ⟨1⟩ = ⟨100⟩ ∧
    rebajaPorRetardoArtesanoArt295 ⟨10000⟩ ⟨150⟩ = ⟨10000⟩ ∧
    habilitadaAccionNoRetiroObraArt296 true ⟨7⟩ = false ∧
    habilitadaAccionNoRetiroObraArt296 true ⟨8⟩ = false ∧
    habilitadaAccionNoRetiroObraArt296 true ⟨9⟩ = true ∧
    indemnizacionVentaCuentaArtesanoArt296 ⟨10000⟩ = ⟨1000⟩ ∧
    subastaJudicialProcedeArt296 false ⟨4⟩ = false ∧
    subastaJudicialProcedeArt296 false ⟨5⟩ = false ∧
    subastaJudicialProcedeArt296 false ⟨6⟩ = true ∧
    subastaJudicialProcedeArt296 true ⟨2⟩ = false ∧
    subastaJudicialProcedeArt296 true ⟨3⟩ = false ∧
    subastaJudicialProcedeArt296 true ⟨4⟩ = true ∧
    pagoSubastaArtesanoArt296 ⟨10000⟩ ⟨2000⟩ ⟨1⟩ = ⟨8100⟩ ∧
    posturaSubastaAdmisibleArt296 ⟨4999⟩ ⟨10000⟩ true = false ∧
    posturaSubastaAdmisibleArt296 ⟨5000⟩ ⟨10000⟩ true = true ∧
    posturaSubastaAdmisibleArt296 ⟨5001⟩ ⟨10000⟩ true = true ∧
    determinarMetodoPrecioArt298 false true = .precioCorrientePlaza ∧
    procedeCesacionObraArtesanalArt299 true true = true ∧
    artesanoResponsableMaterialesArt300 true true = true ∧
    artesanoResponsableMaterialesArt300 true false = false ∧
    nulidadAlegablePorCualquieraArt301 true = true ∧
    sujetoAObligacionLaboralArtesanoArt302 true true = true ∧
    sujetoAObligacionLaboralArtesanoArt302 true false = false ∧
    coberturaIESSOperariosArt303 true = true ∧
    gozaExencionClasistaArt304 true = true ∧
    cumpleProteccionMineraArt304_1 true true = true := by
  decide

example :
    esEmpleadoPrivadoArt305 true false = true ∧
    esEmpleadoPrivadoArt305 true true = false ∧
    sujetoARegimenEmpleadoPrivadoArt306 true false = true ∧
    excluidoPorEmpleadoPublicoArt307 true false = true ∧
    clasificarApoderadoArt308 true = .mandatarioDerechoComun ∧
    clasificarApoderadoArt308 false = .empleadoRegimenInterno ∧
    formaContratoEmpleadoPrivadoValidaArt309 true = true ∧
    procedeVistoBuenoEmpleadoPrivadoArt310 true .revelacionSecretosODivulgacionPerjudicial = true ∧
    esAgenteEmpleadoPrivadoArt313 true = true ∧
    formaContratoAgenteValidaArt314 true = true ∧
    cuotaProrrataObligacionAgenteArt315 ⟨250⟩ ⟨1000⟩ ⟨400⟩ = ⟨100⟩ ∧
    aplicaRegimenTransporteArt316 true = true ∧
    choferAmparadoArt317 true = true ∧
    cumpleCuotaNacionalTransporteArt318 7999 10000 = false ∧
    cumpleCuotaNacionalTransporteArt318 8000 10000 = true ∧
    cumpleCuotaNacionalTransporteArt318 8001 10000 = true ∧
    libretaTransporteCompletaArt319 ⟨true, true, true, true, true, true⟩ = true ∧
    puedeOcuparTrabajadorTransporteArt320 true = true ∧
    conductorCumplePorteLibretaArt321 true = true ∧
    obligadoTrasladoTransporteArt322 false false = false ∧
    exentoProhibicionArt82TransporteArt323 true = true ∧
    contratoViajeTransporteValidoArt324 true = true ∧
    distribucionTurnosTransporteValidaArt325 7 1 = true ∧
    distribucionTurnosTransporteValidaArt325 8 1 = true ∧
    distribucionTurnosTransporteValidaArt325 9 1 = false ∧
    derechoRecargoSuplementarioTransporteArt326 true = true ∧
    esHoraExtraordinariaTransporteArt327 true false = true ∧
    esHoraExtraordinariaTransporteArt327 true true = false ∧
    ascensoEscalafonTransporteValidoArt328 true true = true := by
  decide

example :
    configuraFaltaGraveTransporteArt329 false false ⟨23⟩ 3 = false ∧
    configuraFaltaGraveTransporteArt329 false false ⟨24⟩ 3 = false ∧
    configuraFaltaGraveTransporteArt329 false false ⟨25⟩ 3 = true ∧
    configuraFaltaGraveTransporteArt329 false false ⟨10⟩ 2 = false ∧
    configuraFaltaGraveTransporteArt329 false false ⟨10⟩ 4 = true ∧
    servicioMinimoHuelgaTransporteArt330 true 1 = true ∧
    servicioMinimoHuelgaTransporteArt330 true 0 = false ∧
    esEmpleadorAgricolaArt332 true = true ∧
    esObreroAgricolaArt333 .jornalero true = true ∧
    esJornaleroAgricolaArt334 true = true ∧
    esDestajeroAgricolaArt335 true = true ∧
    salarioMinimoJornaleroValidoArt336 true = true ∧
    descuentoAlimentacionValidoArt337 ⟨2499⟩ ⟨10000⟩ ⟨10000⟩ = true ∧
    descuentoAlimentacionValidoArt337 ⟨2500⟩ ⟨10000⟩ ⟨10000⟩ = true ∧
    descuentoAlimentacionValidoArt337 ⟨2501⟩ ⟨10000⟩ ⟨10000⟩ = false ∧
    descuentoAlimentacionValidoArt337 ⟨2000⟩ ⟨10000⟩ ⟨9999⟩ = false ∧
    cumpleObligacionesAgricolaArt339 ⟨true, true, true, true, true⟩ = true ∧
    conductaEmpleadorAgricolaPermitidaArt341 false false false false = true ∧
    autoridadSupletoriaAgricolaCompetenteArt343 false true = true ∧
    procedeApelacionResolucionInspectorArt344 true = true ∧
    aplicaCodigoTrabajoSupletorioModalidadArt346 true false = true ∧
    inclusionLaboralDiscapacidadValidaArt346_22 .empleoOrdinario true = true ∧
    multaInfraccionSSTCentavosArt346_23 true ⟨100⟩ = ⟨1000⟩ ∧
    esRiesgoDelTrabajoArt347 .accidenteTrabajo true = true ∧
    esAccidenteDeTrabajoArt348 true true true = true ∧
    esEnfermedadProfesionalArt349 true true = true ∧
    tieneDerechoIndemnizacionRiesgoArt350 false = true ∧
    entidadPublicaDebeIndemnizarRiesgoArt351 true false = true ∧
    derechoIndemnizacionSanidadArt352 true true = true ∧
    empleadorRespondePorRiesgoArt353 false false = true := by
  decide

example :
    empleadorExentoPorRiesgoArt354 .fuerzaMayorExtranaAlTrabajo true = true ∧
    imprudenciaProfesionalEximeArt355 true = false ∧
    seguroFacultativoLiberaEmpleadorArt356 true true = true ∧
    empleadorPuedeAccionarContraTerceroArt357 false ⟨29⟩ = false ∧
    empleadorPuedeAccionarContraTerceroArt357 false ⟨30⟩ = false ∧
    empleadorPuedeAccionarContraTerceroArt357 false ⟨31⟩ = true ∧
    esConsecuenciaIndemnizableArt359 .incapacidadPermanenteAbsoluta = true ∧
    esIncapacidadPermanenteAbsolutaOcularArt360 true ⟨4999⟩ ⟨0⟩ = true ∧
    esIncapacidadPermanenteAbsolutaOcularArt360 true ⟨5000⟩ ⟨0⟩ = true ∧
    esIncapacidadPermanenteAbsolutaOcularArt360 true ⟨5001⟩ ⟨0⟩ = false ∧
    esIncapacidadPermanenteAbsolutaOcularArt360 false ⟨9000⟩ ⟨7499⟩ = false ∧
    esIncapacidadPermanenteAbsolutaOcularArt360 false ⟨9000⟩ ⟨7500⟩ = true ∧
    esIncapacidadPermanenteAbsolutaOcularArt360 false ⟨9000⟩ ⟨7501⟩ = true ∧
    esDisminucionPermanenteCapacidadArt361 true = true ∧
    esIncapacidadTemporalArt362 ⟨0⟩ true = true ∧
    esIncapacidadTemporalArt362 ⟨1⟩ true = true ∧
    esIncapacidadTemporalArt362 ⟨2⟩ true = false ∧
    enfermedadCatalogadaProfesionalArt363 .infecciosasYParasitarias true = true ∧
    dictamenEnfermedadProfesionalFirmeArt364 true true = true ∧
    obligadoAsistenciaMedicaAccidenteArt365 false false = true ∧
    obligadoProtesisYOrtopediaArt366 true = true ∧
    aplicaRegimenCalculoIESSNoAfiliadoArt367 true = true ∧
    esAccidenteInItinereNoAfiliadoArt368 true true = true := by
  decide

example :
    indemnizacionMuerteAccidenteArt369 ⟨300⟩ ⟨179⟩ false = ⟨1200⟩ ∧
    indemnizacionMuerteAccidenteArt369 ⟨300⟩ ⟨180⟩ false = ⟨1200⟩ ∧
    indemnizacionMuerteAccidenteArt369 ⟨300⟩ ⟨181⟩ false = ⟨800⟩ ∧
    indemnizacionMuerteAccidenteArt369 ⟨300⟩ ⟨364⟩ false = ⟨800⟩ ∧
    indemnizacionMuerteAccidenteArt369 ⟨300⟩ ⟨365⟩ false = ⟨800⟩ ∧
    indemnizacionMuerteAccidenteArt369 ⟨300⟩ ⟨366⟩ false = ⟨600⟩ ∧
    indemnizacionMuerteAccidenteArt369 ⟨300⟩ ⟨729⟩ false = ⟨600⟩ ∧
    indemnizacionMuerteAccidenteArt369 ⟨300⟩ ⟨730⟩ false = ⟨0⟩ ∧
    indemnizacionMuerteAccidenteArt369 ⟨300⟩ ⟨731⟩ false = ⟨0⟩ ∧
    indemnizacionMuerteAccidenteArt369 ⟨300⟩ ⟨200⟩ true = ⟨0⟩ ∧
    indemnizacionIncapacidadAbsolutaCapitalArt370 ⟨100⟩ = ⟨400⟩ ∧
    rentaVitaliciaIncapacidadAbsolutaArt370 ⟨10000⟩ = ⟨6600⟩ ∧
    indemnizacionDisminucionPermanenteArt371 ⟨10000⟩ ⟨5000⟩ ⟨8000⟩ 2 2 = ⟨20000⟩ ∧
    indemnizacionDisminucionPermanenteArt371 ⟨10000⟩ ⟨5000⟩ ⟨8000⟩ 3 0 = ⟨32000⟩ ∧
    indemnizacionDisminucionPermanenteArt371 ⟨10000⟩ ⟨5000⟩ ⟨8000⟩ 0 3 = ⟨32000⟩ ∧
    indemnizacionDisminucionPermanenteArt371 ⟨10000⟩ ⟨5000⟩ ⟨8000⟩ 4 1 = ⟨32000⟩ := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque04
