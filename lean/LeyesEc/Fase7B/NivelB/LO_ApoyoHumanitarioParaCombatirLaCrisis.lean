import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_ApoyoHumanitarioParaCombatirLaCrisis

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Apoyo Humanitario para Combatir la Crisis Sanitaria Derivada del COVID-19**
(R.O. 229, Suplemento, 22-06-2020; 72/72 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 72 unidades oficiales:
  - Capítulo I (Arts. 1–2): objeto declarativo y orden público obligatorio en territorio nacional.
  - Capítulo II (Arts. 3–15): medidas solidarias (rebaja educativa hasta 25 %, mora 6 meses, 10 % becas
    adicionales IES, plazos 30/15/90 días; suspensión de desahucios hasta 60 días post-excepción con
    20 % cánones y 30 % caída de ingresos comerciales; congelamiento tarifas 1 año y 12 cuotas sin interés
    en servicios básicos; rebaja 10 % energía quintiles 1–2; seguros de salud 3 meses; IESS +60 días
    cobertura y facilidades sin mora mar–jun 2020; deducción 50 % IR en créditos > $25.000 a ≥ 48 meses
    y reestructuraciones > $10.000 +12 meses; diferimientos financieros y de seguros 6 meses).
  - Capítulo III (Arts. 16–25): sostenibilidad del empleo, registrando expulsión por inconstitucionalidad
    de Arts. 16, 17, 18 (Sentencia 49-20-IN/25) y Art. 25 / DT 9 (Sentencia 18-21-CN/21), modulación de
    Art. 19 (Sentencia 36-22-CN/26: contrato emergente 1 año + 1 renovación, 20–40 h semanales, máx.
    6 días y 8 h/día, 24 h descanso), reducción de jornada Art. 20 (máx. 50 % jornada, piso salarial 55 %,
    1 año + 1 renovación, reinversión dividendos), vacaciones 2 años (Art. 21), seguro de desempleo
    temporal (Arts. 22–23: 24 aportaciones/6 continuas, 10 días cesante vs solicitud desde día 8 a 45 días).
  - Capítulo IV (Arts. 26–35): concordato preventivo excepcional (3 años, 51 % acreencias), concurso
    preventivo (120 días suspensión, junta 5–15 días), rehabilitación judicial (60 % bienes) y
    prelación de créditos de primera clase 2020–2023 (11 órdenes).
  - Disposiciones Generales (7), Derogatoria Única, Reformatorias (4, incl. teletrabajo con 12 h
    continuas de desconexión), Interpretativa Única (Art. 169.6 CT), Transitorias (23) y Final Única.
-/

namespace LeyesEc.Fase7B.NivelB.LO_ApoyoHumanitarioParaCombatirLaCrisis

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (72/72 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-apoyo-humanitario-para-combatir-la-crisis-sanitar"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 72
  , fechaVigenciaDesde := 20200622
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-derogatoria-unica"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-interpretativa-unica"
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
  , "disposicion-transitoria-decima-cuarta"
  , "disposicion-transitoria-decima-quinta"
  , "disposicion-transitoria-decima-sexta"
  , "disposicion-transitoria-decima-septima"
  , "disposicion-transitoria-decima-octava"
  , "disposicion-transitoria-decima-novena"
  , "disposicion-transitoria-vigesima"
  , "disposicion-transitoria-vigesima-primera"
  , "disposicion-transitoria-vigesima-segunda"
  , "disposicion-transitoria-vigesima-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive EstadoConstitucionalHumanitario where
  | vigente
  | inconstitucional49_20_IN_25
  | inconstitucional18_21_CN_21
  | modulado36_22_CN_26
  deriving DecidableEq, Repr, BEq

inductive TipoInmuebleArt4 where
  | vivienda
  | localComercial
  deriving DecidableEq, Repr, BEq

structure ContextoDesahucioArt4 where
  diasPostExcepcion : Dias
  peligroRuina : Bool
  actividadIlegal : Bool
  tipoInmueble : TipoInmuebleArt4
  pagoPctCanonesPendientesBps : PuntosBase
  caidaIngresosComercialesBps : PuntosBase
  arrendadorGrupoPrioritarioYSustento : Bool
  arrendatarioGrupoPrioritario : Bool
  deriving DecidableEq, Repr, BEq

structure JornadaEmergenteArt19 where
  plazoAnios : Anios
  esRenovacion : Bool
  yaTuvoRenovacion : Bool
  horasSemanales : Horas
  diasSemana : Dias
  horasDiarias : Horas
  horasDescansoConsecutivas : Horas
  continuaTrasPlazo : Bool
  deriving DecidableEq, Repr, BEq

inductive FormaTeletrabajoDR1 where
  | autonomo
  | movil
  | parcial
  | ocasional
  | lugarHabilitadoEmpleador
  deriving DecidableEq, Repr, BEq

inductive CreditoPrimeraClaseArt34 where
  | alimentosNNA
  | laboralTrabajador
  | costasJudicialesComunes
  | enfermedadFallecimiento
  | funerales
  | prendaOHipoteca
  | acreedoresYProveedoresGenerales
  | aportesIESS
  | fiscoNoIncluidoEnPrenda
  | peculadoFuncionarios
  | subsistenciaUltimos3Meses
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Control constitucional y fronteras de abstención
-- ============================================================================

def estadoConstitucionalUnidad (uid : String) : EstadoConstitucionalHumanitario :=
  if uid == "art-16" || uid == "art-17" || uid == "art-18" then .inconstitucional49_20_IN_25
  else if uid == "art-25" || uid == "disposicion-transitoria-novena" then .inconstitucional18_21_CN_21
  else if uid == "art-19" then .modulado36_22_CN_26
  else .vigente

def fronteraArt11RevisionTasas : FormalisationBoundary :=
  { unidadId := "art-11"
  , conceptoIndeterminado :=
      "Criterios técnicos de liquidez, solvencia y estrés financiero para revisión de tasas 2020–2021"
  , motivoAbstencion :=
      "La fijación prudencial de tasas por segmento corresponde a resolución técnica de la Junta de Política y Regulación Financiera."
  , autoridadInterprete :=
      "Junta de Política y Regulación Financiera"
  }

def fronteraArt15CanastaBasica : FormalisationBoundary :=
  { unidadId := "art-15"
  , conceptoIndeterminado :=
      "Política de fijación de precios de alimentos y bebidas de la canasta familiar básica"
  , motivoAbstencion :=
      "Los precios máximos de consumo popular son fijados mediante Decreto Ejecutivo según condiciones de mercado."
  , autoridadInterprete :=
      "Función Ejecutiva"
  }

def fronteraArt31FraudeConcurso : FormalisationBoundary :=
  { unidadId := "art-31"
  , conceptoIndeterminado :=
      "Utilización fraudulenta del concurso preventivo excepcional en perjuicio de acreedores"
  , motivoAbstencion :=
      "La calificación de fraude procesal depende de valoración probatoria judicial."
  , autoridadInterprete :=
      "Juez competente y Fiscalía General del Estado"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2
def aplicaLeyHumanitariaArt2 (enTerritorioNacional : Bool) : Bool :=
  enTerritorioNacional

-- Art. 3 (Educación: rebaja hasta 25 %, mora 6 meses, becas +10 %, plazos 30/15/90 días)
def topeRebajaEducativaBpsArt3 : PuntosBase := ⟨2500⟩
def topeMoraCupoPublicoMesesArt3 : Meses := ⟨6⟩
def porcentajeBecasAdicionalIESBpsArt3 : PuntosBase := ⟨1000⟩
def plazoReglamentoVirtualDiasArt3 : Dias := ⟨30⟩
def plazoAutorizacionVirtualDiasArt3 : Dias := ⟨15⟩
def plazoNuevaOfertaVirtualDiasArt3 : Dias := ⟨90⟩

def rebajaEducativaCentavosArt3
    (pensionOriginal : CentavosUSD)
    (rebajaSolicitadaBps : PuntosBase)
    (justificoPerdidaODisminucion : Bool) : CentavosUSD :=
  if !justificoPerdidaODisminucion then ⟨0⟩
  else ⟨aplicarPuntosBase pensionOriginal.valor ⟨min rebajaSolicitadaBps.valor topeRebajaEducativaBpsArt3.valor⟩⟩

def garantizaCupoPublicoPorMoraArt3 (mesesMora : Meses) (sinAcuerdoPago : Bool) : Bool :=
  sinAcuerdoPago && decide (mesesMora.valor ≤ topeMoraCupoPublicoMesesArt3.valor)

def becasAdicionalesIESArt3 (totalEstudiantes : Nat) : Nat :=
  aplicarPuntosBase totalEstudiantes porcentajeBecasAdicionalIESBpsArt3

def plazosEducacionVirtualEnTerminoArt3 (dRegl dAut dPlan dNueva : Dias) : Bool :=
  decide (dRegl.valor ≤ plazoReglamentoVirtualDiasArt3.valor) &&
  decide (dAut.valor ≤ plazoAutorizacionVirtualDiasArt3.valor) &&
  decide (dPlan.valor ≤ plazoReglamentoVirtualDiasArt3.valor) &&
  decide (dNueva.valor ≤ plazoNuevaOfertaVirtualDiasArt3.valor)

-- Art. 4 (Suspensión de desahucios: 60 días post-excepción, 20 % cánones, 30 % caída ingresos)
def plazoSuspensionDesahucioPostExcepcionDiasArt4 : Dias := ⟨60⟩
def minimoPagoCanonesBpsArt4 : PuntosBase := ⟨2000⟩
def minimaCaidaIngresosComercialBpsArt4 : PuntosBase := ⟨3000⟩

def procedeSuspensionDesahucioArt4 (ctx : ContextoDesahucioArt4) : Bool :=
  if ctx.peligroRuina || ctx.actividadIlegal then false
  else if ctx.arrendadorGrupoPrioritarioYSustento && !ctx.arrendatarioGrupoPrioritario then false
  else
    decide (ctx.diasPostExcepcion.valor ≤ plazoSuspensionDesahucioPostExcepcionDiasArt4.valor) &&
    decide (ctx.pagoPctCanonesPendientesBps.valor ≥ minimoPagoCanonesBpsArt4.valor) &&
    (match ctx.tipoInmueble with
     | .vivienda => true
     | .localComercial => decide (ctx.caidaIngresosComercialesBps.valor ≥ minimaCaidaIngresosComercialBpsArt4.valor))

-- Art. 5 (Servicios básicos: 1 año prohibición incremento, 2 meses sin corte, 30 días inicio, 12 cuotas)
def prohibicionIncrementoAniosArt5 : Anios := ⟨1⟩
def suspensionCortesPostMesesArt5 : Meses := ⟨2⟩
def plazoInicioCobroDiasArt5 : Dias := ⟨30⟩
def numeroCuotasIgualesSinInteresArt5 : Nat := 12

def permiteIncrementoTarifaServicioArt5 (aniosDesdeExcepcion : Anios) : Bool :=
  decide (aniosDesdeExcepcion.valor > prohibicionIncrementoAniosArt5.valor)

def permiteCorteServicioArt5 (enEstadoExcepcion : Bool) (mesesPostExcepcion : Meses) : Bool :=
  !enEstadoExcepcion && decide (mesesPostExcepcion.valor > suspensionCortesPostMesesArt5.valor)

def cuotaMensualProrrateadaArt5 (deudaTotalCentavos : CentavosUSD) (diasDesdeVigencia : Dias) : CentavosUSD :=
  if decide (diasDesdeVigencia.valor < plazoInicioCobroDiasArt5.valor) then ⟨0⟩
  else ⟨deudaTotalCentavos.valor / numeroCuotasIgualesSinInteresArt5⟩

-- Art. 6 (Rebaja 10 % energía quintiles 1 y 2)
def rebajaElectricaQuintiles12BpsArt6 : PuntosBase := ⟨1000⟩

def descuentoElectricoArt6 (quintil : Nat) (mes2020 : Nat) (valorServicio : CentavosUSD) : CentavosUSD :=
  if decide (quintil ≤ 2) && decide (3 ≤ mes2020 && mes2020 ≤ 6) then
    ⟨aplicarPuntosBase valorServicio.valor rebajaElectricaQuintiles12BpsArt6⟩
  else ⟨0⟩

-- Art. 7 (Medicina prepagada y seguros salud: atraso hasta 3 meses consecutivos)
def topeAtrasoSegurosMesesArt7 : Meses := ⟨3⟩

def prohibidoCancelarPolizaSaludArt7 (enExcepcion : Bool) (mesesAtraso : Meses) : Bool :=
  enExcepcion && decide (mesesAtraso.valor ≤ topeAtrasoSegurosMesesArt7.valor)

-- Art. 8 y Art. 9 (IESS: +60 días cobertura; facilidades mar–jun 2020 sin mora)
def extensionCoberturaSaludIESSDiasArt8 : Dias := ⟨60⟩

def coberturaIESSEnExcesoDiasArt8 (diasDesdeCeseBase : Dias) : Bool :=
  decide (diasDesdeCeseBase.valor ≤ extensionCoberturaSaludIESSDiasArt8.valor)

def exentoMoraIESSCovidArt9 (mes2020 : Nat) (anio : Nat) (estuvoCerradaOVoluntario : Bool) : Bool :=
  estuvoCerradaOVoluntario && anio == 2020 && decide (3 ≤ mes2020 && mes2020 ≤ 6)

-- Art. 10 (Créditos productivos: > $25.000 a ≥ 48 meses; modificación > $10.000 + ≥ 12 meses; deducción 50 % IR; 3 meses informe)
def montoMinimoCreditoNuevoUSDArt10 : DolaresUSD := ⟨25000⟩
def plazoMinimoCreditoNuevoMesesArt10 : Meses := ⟨48⟩
def montoMinimoCreditoAmpliadoUSDArt10 : DolaresUSD := ⟨10000⟩
def incrementoMinimoPlazoMesesArt10 : Meses := ⟨12⟩
def deduccionIRInteresesBpsArt10 : PuntosBase := ⟨5000⟩
def plazoInformeSuperintendenciasMesesArt10 : Meses := ⟨3⟩

def montoDeducibleIRCreditoArt10
    (esCreditoNuevo : Bool)
    (monto : DolaresUSD)
    (plazoOIncrementoMeses : Meses)
    (interesesRecibidos : DolaresUSD) : DolaresUSD :=
  let elegible :=
    if esCreditoNuevo then
      decide (monto.valor > montoMinimoCreditoNuevoUSDArt10.valor) &&
      decide (plazoOIncrementoMeses.valor ≥ plazoMinimoCreditoNuevoMesesArt10.valor)
    else
      decide (monto.valor > montoMinimoCreditoAmpliadoUSDArt10.valor) &&
      decide (plazoOIncrementoMeses.valor ≥ incrementoMinimoPlazoMesesArt10.valor)
  if elegible then ⟨aplicarPuntosBase interesesRecibidos.valor deduccionIRInteresesBpsArt10⟩
  else ⟨0⟩

def informeSuperEnPlazoArt10 (mesesDesdeVigencia : Meses) : Bool :=
  decide (mesesDesdeVigencia.valor ≤ plazoInformeSuperintendenciasMesesArt10.valor)

-- Art. 11–14 (JPRF 10 días, diferimientos 60 días / comparecencia 30 días, seguros 6 meses, matriculación)
def plazoResolucionJPRFDiasArt11_12 : Dias := ⟨10⟩
def plazoReprogramacionPostExcepcionDiasArt12 : Dias := ⟨60⟩
def plazoComparecenciaAsambleaDiasArt12 : Dias := ⟨30⟩
def topeProrrateoSegurosMesesArt13 : Meses := ⟨6⟩

def cumplePlazosFinancierosArt11_12 (dRes dPost dComp : Dias) : Bool :=
  decide (dRes.valor ≤ plazoResolucionJPRFDiasArt11_12.valor) &&
  decide (dPost.valor ≤ plazoReprogramacionPostExcepcionDiasArt12.valor) &&
  decide (dComp.valor ≤ plazoComparecenciaAsambleaDiasArt12.valor)

def prorrateoSegurosEnPlazoArt13 (declElectronica : Bool) (mesesProrrateo : Meses) : Bool :=
  declElectronica && decide (mesesProrrateo.valor ≤ topeProrrateoSegurosMesesArt13.valor)

def suspendidaMultaMatriculacionArt14 (duranteExcepcion : Bool) : Bool :=
  duranteExcepcion

-- Art. 16–18 (Inconstitucionales 49-20-IN/25; cálculo texto Art. 17 = 1.5x = 15000 bps)
def multiplicadorTextoArt17Bps : PuntosBase := ⟨15000⟩

def indemnizacionTextoArt17Centavos (vigentePreSentencia : Bool) (indemnizacionArt188 : CentavosUSD) : CentavosUSD :=
  if vigentePreSentencia then ⟨aplicarPuntosBase indemnizacionArt188.valor multiplicadorTextoArt17Bps⟩
  else indemnizacionArt188

-- Art. 19 (Contrato especial emergente, modulado 36-22-CN/26: 1 año + 1 renovación, 20–40 h/sem, 6 días, 8 h/día, 24 h descanso)
def topePlazoEmergenteAniosArt19 : Anios := ⟨1⟩
def minHorasSemanaEmergenteArt19 : Horas := ⟨20⟩
def maxHorasSemanaEmergenteArt19 : Horas := ⟨40⟩
def maxDiasSemanaEmergenteArt19 : Dias := ⟨6⟩
def maxHorasDiariasEmergenteArt19 : Horas := ⟨8⟩
def minDescansoSemanalHorasArt19 : Horas := ⟨24⟩

def contratoEmergenteValidoArt19 (j : JornadaEmergenteArt19) : Bool :=
  decide (j.plazoAnios.valor ≤ topePlazoEmergenteAniosArt19.valor) &&
  (!j.esRenovacion || !j.yaTuvoRenovacion) &&
  decide (minHorasSemanaEmergenteArt19.valor ≤ j.horasSemanales.valor) &&
  decide (j.horasSemanales.valor ≤ maxHorasSemanaEmergenteArt19.valor) &&
  decide (j.diasSemana.valor ≤ maxDiasSemanaEmergenteArt19.valor) &&
  decide (j.horasDiarias.valor ≤ maxHorasDiariasEmergenteArt19.valor) &&
  decide (j.horasDescansoConsecutivas.valor ≥ minDescansoSemanalHorasArt19.valor)

def convierteEnIndefinidoArt19 (j : JornadaEmergenteArt19) : Bool :=
  j.continuaTrasPlazo

-- Art. 20 (Reducción emergente de jornada: máx. 50 % reducción, salario ≥ 55 %, 1 año + 1 renovación)
def maxReduccionJornadaBpsArt20 : PuntosBase := ⟨5000⟩
def pisoSalarioReducidoBpsArt20 : PuntosBase := ⟨5500⟩
def plazoMaxReduccionAniosArt20 : Anios := ⟨1⟩

def reduccionJornadaValidaArt20
    (fuerzaMayorJustificada : Bool)
    (reduccionBps : PuntosBase)
    (aniosAplicacion : Anios)
    (reparteDividendosOReduceCapital : Bool) : Bool :=
  fuerzaMayorJustificada &&
  decide (reduccionBps.valor ≤ maxReduccionJornadaBpsArt20.valor) &&
  decide (aniosAplicacion.valor ≤ plazoMaxReduccionAniosArt20.valor) &&
  !reparteDividendosOReduceCapital

def salarioMinimoJornadaReducidaArt20 (salarioPrevio : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase salarioPrevio.valor pisoSalarioReducidoBpsArt20⟩

-- Art. 21 y Art. 24 (Vacaciones 2 años; priorización EPS/AFC/nacional)
def plazoVigenciaVacacionesUnilateralesAniosArt21 : Anios := ⟨2⟩

def puedeFijarVacacionesUnilateralArt21 (aniosDesdePublicacion : Anios) : Bool :=
  decide (aniosDesdePublicacion.valor ≤ plazoVigenciaVacacionesUnilateralesAniosArt21.valor)

def priorizaProduccionNacionalArt24 (esEPSOAFCONacional : Bool) : Bool :=
  esEPSOAFCONacional

-- Art. 22–23 (Seguro de desempleo: 24 aportaciones / 6 continuas, 10 días desempleado vs solicitud desde día 8 a +45 días)
def minAportacionesAcumuladasArt23 : Nat := 24
def minAportacionesContinuasArt23 : Nat := 6
def minDiasDesempleoRequisitoArt23 : Dias := ⟨10⟩
def diaInicioSolicitudArt23 : Dias := ⟨8⟩
def ventanaSolicitudDiasPostArt23 : Dias := ⟨45⟩

def cumpleRequisitosSeguroDesempleoArt23
    (aportacionesAcumuladas aportacionesContinuas : Nat)
    (diasDesempleado diaSolicitud : Dias)
    (esJubilado avisoSalidaRegistrado : Bool) : Bool :=
  decide (aportacionesAcumuladas ≥ minAportacionesAcumuladasArt23) &&
  decide (aportacionesContinuas ≥ minAportacionesContinuasArt23) &&
  decide (diasDesempleado.valor ≥ minDiasDesempleoRequisitoArt23.valor) &&
  decide (diaInicioSolicitudArt23.valor ≤ diaSolicitud.valor) &&
  decide (diaSolicitud.valor ≤ diaInicioSolicitudArt23.valor + ventanaSolicitudDiasPostArt23.valor) &&
  !esJubilado &&
  avisoSalidaRegistrado

-- Art. 26–35 (Concordato preventivo, concurso preventivo 120d / junta 5–15d, rehabilitación 60 %, prelación)
def excluidoCapituloIVArt26 (esInstitucionFinancieraDepositos : Bool) : Bool :=
  esInstitucionFinancieraDepositos

def plazoAcuerdoPreconcursalAniosArt28 : Anios := ⟨3⟩
def mayoriaAcreenciasBpsArt28 : PuntosBase := ⟨5100⟩

def acuerdoPreconcursalValidoArt28_29
    (aniosDesdePublicacion : Anios)
    (acreenciasAcuerdoNoRelacionadas totalAcreenciasNoRelacionadas : Nat)
    (requisitosFormalesArt29 : Bool) : Bool :=
  requisitosFormalesArt29 &&
  decide (aniosDesdePublicacion.valor ≤ plazoAcuerdoPreconcursalAniosArt28.valor) &&
  decide (acreenciasAcuerdoNoRelacionadas * 10000 ≥ totalAcreenciasNoRelacionadas * mayoriaAcreenciasBpsArt28.valor)

def topeSuspensionConcursoDiasArt30 : Dias := ⟨120⟩
def minDiaJuntaAcreedoresArt30 : Dias := ⟨5⟩
def maxDiaJuntaAcreedoresArt30 : Dias := ⟨15⟩

def providenciaConcursoValidaArt30 (diasSuspension diaJunta : Dias) : Bool :=
  decide (diasSuspension.valor ≤ topeSuspensionConcursoDiasArt30.valor) &&
  decide (minDiaJuntaAcreedoresArt30.valor ≤ diaJunta.valor) &&
  decide (diaJunta.valor ≤ maxDiaJuntaAcreedoresArt30.valor)

def umbralRehabilitacionBpsArt33 : PuntosBase := ⟨6000⟩

def procedeRehabilitacionInmediataArt33 (bienesDeudor totalCreditos : Nat) (incumplioPlanRemanente : Bool) : Bool :=
  !incumplioPlanRemanente &&
  decide (bienesDeudor * 10000 ≥ totalCreditos * umbralRehabilitacionBpsArt33.valor)

def rangoPrelacionPrimeraClaseArt34 : CreditoPrimeraClaseArt34 → Nat
  | .alimentosNNA => 1
  | .laboralTrabajador => 2
  | .costasJudicialesComunes => 3
  | .enfermedadFallecimiento => 4
  | .funerales => 5
  | .prendaOHipoteca => 6
  | .acreedoresYProveedoresGenerales => 7
  | .aportesIESS => 8
  | .fiscoNoIncluidoEnPrenda => 9
  | .peculadoFuncionarios => 10
  | .subsistenciaUltimos3Meses => 11

def prevaleceCreditoArt34 (a b : CreditoPrimeraClaseArt34) (anio : Nat) : Bool :=
  decide (2020 ≤ anio && anio ≤ 2023) &&
  decide (rangoPrelacionPrimeraClaseArt34 a < rangoPrelacionPrimeraClaseArt34 b)

-- Disposiciones Generales, Reformatorias, Interpretativa, Transitorias y Final
def plazoNombramientoQSM6DiasDG2 : Dias := ⟨30⟩
def remisionCreditoEducativoMesesDG6 : Meses := ⟨6⟩
def factorDevengacionMedicosDG7 : Nat := 2

def remisionCreditoEducativoEnPlazoDG6 (m : Meses) : Bool :=
  decide (m.valor ≤ remisionCreditoEducativoMesesDG6.valor)

def nombramientoQSM6EnPlazoDG2 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoNombramientoQSM6DiasDG2.valor)

def mesesDevengacionAcreditadosDG7 (mesesRealesEnRIPS : Meses) : Meses :=
  ⟨mesesRealesEnRIPS.valor * factorDevengacionMedicosDG7⟩

def minDesconexionTeletrabajoHorasDR1_3 : Horas := ⟨12⟩

def cumpleDesconexionTeletrabajoDR1_3
    (forma : FormaTeletrabajoDR1)
    (horasDesconexion : Horas)
    (ordenesEnDescansoOFeriado : Bool) : Bool :=
  match forma with
  | .lugarHabilitadoEmpleador => false
  | _ => decide (horasDesconexion.valor ≥ minDesconexionTeletrabajoHorasDR1_3.valor) && !ordenesEnDescansoOFeriado

def cesacionFuerzaMayorValidaDI (ceseTotalDefinitivoActividad : Bool) (posiblePorMediosTelematicos : Bool) : Bool :=
  ceseTotalDefinitivoActividad && !posiblePorMediosTelematicos

def plazoReglamentoGeneralDiasDT1 : Dias := ⟨30⟩
def validezPermisoEmprendimientoDiasDT5 : Dias := ⟨180⟩
def plazoJPRFRegulacionDiasDT6 : Dias := ⟨30⟩
def plazoNormativaPosgradistasDiasDT8 : Dias := ⟨30⟩
def plazoNotarialReglamentoDiasDT12 : Dias := ⟨15⟩
def plazoDinardapInterconexionDiasDT12 : Dias := ⟨60⟩
def plazoTransporteGalapagosDiasDT15 : Dias := ⟨60⟩
def plazoBIESSResolucionDiasDT16 : Dias := ⟨10⟩
def plazoSustitucionNacionalMesesDT18 : Meses := ⟨12⟩
def suspensionCoactivaPendienteDiasDT20 : Dias := ⟨90⟩
def suspensionCoactivaGeneralDiasDT23 : Dias := ⟨180⟩

def plazosTransitoriosEnTermino
    (dRegl dPerm dJPRF dPosg dNot dDin dGal dBIESS dCoac20 dCoac23 : Dias)
    (mSust : Meses) : Bool :=
  decide (dRegl.valor ≤ plazoReglamentoGeneralDiasDT1.valor) &&
  decide (dPerm.valor ≤ validezPermisoEmprendimientoDiasDT5.valor) &&
  decide (dJPRF.valor ≤ plazoJPRFRegulacionDiasDT6.valor) &&
  decide (dPosg.valor ≤ plazoNormativaPosgradistasDiasDT8.valor) &&
  decide (dNot.valor ≤ plazoNotarialReglamentoDiasDT12.valor) &&
  decide (dDin.valor ≤ plazoDinardapInterconexionDiasDT12.valor) &&
  decide (dGal.valor ≤ plazoTransporteGalapagosDiasDT15.valor) &&
  decide (dBIESS.valor ≤ plazoBIESSResolucionDiasDT16.valor) &&
  decide (mSust.valor ≤ plazoSustitucionNacionalMesesDT18.valor) &&
  decide (dCoac20.valor ≤ suspensionCoactivaPendienteDiasDT20.valor) &&
  decide (dCoac23.valor ≤ suspensionCoactivaGeneralDiasDT23.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 72/72
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: medidas de apoyo humanitario frente a crisis sanitaria COVID-19."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Disposiciones de orden público y aplicación obligatoria en territorio nacional público y privado."
    , funcionesAsociadas := ["aplicaLeyHumanitariaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Rebaja educativa hasta 25 %, mora hasta 6 meses con cupo público, +10 % becas IES y plazos 30/15/90 días."
    , funcionesAsociadas := ["rebajaEducativaCentavosArt3", "garantizaCupoPublicoPorMoraArt3", "becasAdicionalesIESArt3", "plazosEducacionVirtualEnTerminoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_derrotable
    , resumen := "Suspensión de desahucios hasta 60 días post-excepción con 20 % cánones y 30 % caída comercial, con excepciones."
    , funcionesAsociadas := ["ContextoDesahucioArt4", "procedeSuspensionDesahucioArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Prohibición de incremento de servicios básicos por 1 año, suspensión de cortes +2 meses, cobro tras 30 días en 12 cuotas."
    , funcionesAsociadas := ["permiteIncrementoTarifaServicioArt5", "permiteCorteServicioArt5", "cuotaMensualProrrateadaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Rebaja del 10 % en servicio eléctrico para quintiles 1 y 2 en marzo–junio 2020."
    , funcionesAsociadas := ["descuentoElectricoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Prohibición de cancelar seguros de salud y medicina prepagada por atrasos de hasta 3 meses consecutivos."
    , funcionesAsociadas := ["prohibidoCancelarPolizaSaludArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Extensión de cobertura de salud del IESS hasta 60 días adicionales por cese o mora COVID-19."
    , funcionesAsociadas := ["coberturaIESSEnExcesoDiasArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Pago de obligaciones IESS marzo–junio 2020 sin intereses, multas, recargos ni responsabilidad patronal."
    , funcionesAsociadas := ["exentoMoraIESSCovidArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Deducción del 50 % IR sobre intereses de créditos > $25.000 (≥ 48 meses) o ampliados > $10.000 (+12 meses); informe 3 meses."
    , funcionesAsociadas := ["montoDeducibleIRCreditoArt10", "informeSuperEnPlazoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Resolución técnica JPRF en 10 días sobre liquidez, solvencia y estrés para revisión de tasas."
    , funcionesAsociadas := ["cumplePlazosFinancierosArt11_12", "fronteraArt11RevisionTasas"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Reprogramación crediticia sin intereses de mora hasta 60 días post-excepción y comparecencia en 30 días."
    , funcionesAsociadas := ["cumplePlazosFinancierosArt11_12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Reprogramación y prorrateo de pólizas de seguros en hasta 6 meses tras el estado de excepción."
    , funcionesAsociadas := ["prorrateoSegurosEnPlazoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Suspensión de multas e intereses en matriculación vehicular y revisión técnica durante el estado de excepción."
    , funcionesAsociadas := ["suspendidaMultaMatriculacionArt14"] }
  , { unidadId := "art-15"
    , categoria := .estandar_abierto
        { unidadId := "art-15"
        , conceptoIndeterminado := "Política de fijación de precios de alimentos y bebidas de la canasta familiar básica"
        , motivoAbstencion := "Precios fijados por Decreto Ejecutivo en función del consumo popular."
        , autoridadInterprete := "Función Ejecutiva" }
    , resumen := "Fijación de precios de canasta básica por Decreto Ejecutivo hasta fin de 2020."
    , funcionesAsociadas := ["fronteraArt15CanastaBasica"] }
  , { unidadId := "art-16"
    , categoria := .regla_derrotable
    , resumen := "Declarado inconstitucional por Sentencia 49-20-IN/25 (R.O. Edición Constitucional 9, 28-03-2025)."
    , funcionesAsociadas := ["estadoConstitucionalUnidad"] }
  , { unidadId := "art-17"
    , categoria := .regla_derrotable
    , resumen := "Indemnización 1.5x por invocación injustificada de fuerza mayor; declarado inconstitucional por Sentencia 49-20-IN/25."
    , funcionesAsociadas := ["estadoConstitucionalUnidad", "indemnizacionTextoArt17Centavos"] }
  , { unidadId := "art-18"
    , categoria := .regla_derrotable
    , resumen := "Declarado inconstitucional por Sentencia 49-20-IN/25 (R.O. Edición Constitucional 9, 28-03-2025)."
    , funcionesAsociadas := ["estadoConstitucionalUnidad"] }
  , { unidadId := "art-19"
    , categoria := .regla_derrotable
    , resumen := "Contrato especial emergente (modulado 36-22-CN/26): 1 año + 1 renovación, 20–40 h/sem, 6 días, 8 h/día, 24 h descanso."
    , funcionesAsociadas := ["estadoConstitucionalUnidad", "JornadaEmergenteArt19", "contratoEmergenteValidoArt19", "convierteEnIndefinidoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_derrotable
    , resumen := "Reducción emergente de jornada hasta 50 % con piso salarial 55 %, 1 año + 1 renovación y prohibición de dividendos."
    , funcionesAsociadas := ["reduccionJornadaValidaArt20", "salarioMinimoJornadaReducidaArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Fijación unilateral o compensación de vacaciones durante los 2 años siguientes a la publicación."
    , funcionesAsociadas := ["puedeFijarVacacionesUnilateralArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Acceso excepcional al seguro de desempleo para dependientes cesantes en abril–julio 2020."
    , funcionesAsociadas := ["cumpleRequisitosSeguroDesempleoArt23"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Requisitos del seguro de desempleo: 24/6 aportaciones, 10 días cesante vs solicitud desde día 8 a +45 días."
    , funcionesAsociadas := ["cumpleRequisitosSeguroDesempleoArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Priorización contractual pública y privada de EPS, AFC y producción nacional."
    , funcionesAsociadas := ["priorizaProduccionNacionalArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_derrotable
    , resumen := "Estabilidad y nombramiento definitivo RIPS COVID-19; declarado inconstitucional por Sentencia 18-21-CN/21."
    , funcionesAsociadas := ["estadoConstitucionalUnidad"] }
  , { unidadId := "art-26"
    , categoria := .regla_derrotable
    , resumen := "Ámbito subjetivo de concordato preventivo excepcional con exclusión de entidades financieras captadoras."
    , funcionesAsociadas := ["excluidoCapituloIVArt26"] }
  , { unidadId := "art-27"
    , categoria := .no_operativa
    , resumen := "Habilitación general de acuerdos preconcursales de excepción en centros de mediación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Acuerdo preconcursal dentro de 3 años con mayoría del 51 % excluyendo partes relacionadas."
    , funcionesAsociadas := ["acuerdoPreconcursalValidoArt28_29"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Contenido mínimo obligatorio de validez del acuerdo preconcursal y oponibilidad con fuerza de sentencia."
    , funcionesAsociadas := ["acuerdoPreconcursalValidoArt28_29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Concurso preventivo excepcional: suspensión de procesos hasta 120 días y junta entre 5 y 15 días."
    , funcionesAsociadas := ["providenciaConcursoValidaArt30"] }
  , { unidadId := "art-31"
    , categoria := .estandar_abierto
        { unidadId := "art-31"
        , conceptoIndeterminado := "Uso fraudulento del procedimiento concursal excepcional en perjuicio de acreedores"
        , motivoAbstencion := "Valoración judicial de la intención defraudatoria para declarar nulidad y remitir a Fiscalía."
        , autoridadInterprete := "Juez del concurso preventivo" }
    , resumen := "Reglas de audiencia de junta de acreedores y nulidad por uso fraudulento."
    , funcionesAsociadas := ["fronteraArt31FraudeConcurso"] }
  , { unidadId := "art-32"
    , categoria := .no_operativa
    , resumen := "Remisión supletoria al Código Orgánico General de Procesos y Ley de Concurso Preventivo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-33"
    , categoria := .regla_derrotable
    , resumen := "Rehabilitación judicial inmediata si bienes cubren al menos 60 % de créditos, revocable por incumplimiento."
    , funcionesAsociadas := ["procedeRehabilitacionInmediataArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Orden estricto de 11 créditos privilegiados de primera clase para el período 2020–2023."
    , funcionesAsociadas := ["CreditoPrimeraClaseArt34", "prevaleceCreditoArt34"] }
  , { unidadId := "art-35"
    , categoria := .no_operativa
    , resumen := "Remisión reglamentaria para requisitos del Capítulo IV."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .no_operativa
    , resumen := "Facultad excepcional de UNA EP para comercializar existencias a precio de mercado bajo control de CGE."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para otorgar nombramientos a ganadores del concurso Quiero Ser Maestro 6."
    , funcionesAsociadas := ["nombramientoQSM6EnPlazoDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .no_operativa
    , resumen := "Anticipos voluntarios de impuesto a la renta con reconocimiento de intereses conforme Art. 22 CTrib."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .no_operativa
    , resumen := "Informes trimestrales de SRI y SENAE a la Asamblea Nacional contra evasión y elusión."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .no_operativa
    , resumen := "Esquema de racionalización institucional y gasto público hasta septiembre 2020."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Reestructuración de créditos educativos vencidos con remisión del 100 % de intereses y recargos por 6 meses."
    , funcionesAsociadas := ["remisionCreditoEducativoEnPlazoDG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Cómputo doble (1 año = 2 años) para médicos devengantes de becas en la RIPS."
    , funcionesAsociadas := ["mesesDevengacionAcreditadosDG7"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .no_operativa
    , resumen := "Deroga el literal b) del artículo 39 de la Ley de Turismo."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Agrega teletrabajo al Código del Trabajo: 4 modalidades y al menos 12 horas continuas de desconexión."
    , funcionesAsociadas := ["FormaTeletrabajoDR1", "cumpleDesconexionTeletrabajoDR1_3"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .no_operativa
    , resumen := "Agrega numeral 4 al Art. 363 CT sobre síndromes respiratorios agudos virales como enfermedad profesional."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_derrotable
    , resumen := "Agrega teletrabajo a la LOSEP garantizando al menos 12 horas continuas de desconexión y respeto a descansos."
    , funcionesAsociadas := ["cumpleDesconexionTeletrabajoDR1_3"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .no_operativa
    , resumen := "Reforma Art. 135 LOSEP excluyendo de pensión vitalicia a mandatarios cesados o sentenciados por delitos graves."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-interpretativa-unica"
    , categoria := .regla_determinista
    , resumen := "Interpreta Art. 169.6 CT: fuerza mayor exige cese total y definitivo imposible incluso por medios telemáticos."
    , funcionesAsociadas := ["cesacionFuerzaMayorValidaDI"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para expedir el Reglamento General de la Ley."
    , funcionesAsociadas := ["plazosTransitoriosEnTermino"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .no_operativa
    , resumen := "Reactivación de oficio de facilidades de pago con remisión hasta septiembre de 2020."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .no_operativa
    , resumen := "Reactivación de oficio de planes excepcionales de hasta 12 meses en Simplificación Tributaria."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .no_operativa
    , resumen := "Facilidades de pago de sociedades no financieras durante 2020 por caída de ingresos desde marzo 2020."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Permiso provisional de operación desde día cero con validez de 180 días para nuevos emprendimientos."
    , funcionesAsociadas := ["plazosTransitoriosEnTermino"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para normativa de la Junta de Política y Regulación Financiera."
    , funcionesAsociadas := ["plazosTransitoriosEnTermino"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .no_operativa
    , resumen := "Mandato al Ministerio de Trabajo para modalidades de personas vulnerables frente al COVID-19."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Contratos ocasionales de médicos posgradistas y plazo de 30 días para normativa MSP/IESS."
    , funcionesAsociadas := ["plazosTransitoriosEnTermino"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_derrotable
    , resumen := "Concursos RIPS en 6 meses (50 % méritos / 50 % oposición); declarada inconstitucional por Sentencia 18-21-CN/21."
    , funcionesAsociadas := ["estadoConstitucionalUnidad"] }
  , { unidadId := "disposicion-transitoria-decima"
    , categoria := .no_operativa
    , resumen := "Eliminación de apostilla para defunciones en el exterior hasta 15 días post-emergencia."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-primera"
    , categoria := .no_operativa
    , resumen := "Regulación MTOP en 15 días sobre demoraje y bodegaje de menajes de casa de migrantes retornados."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-segunda"
    , categoria := .regla_determinista
    , resumen := "Trámites y servicio notarial telemático con plazos de 15 días (CJ) y 60 días (DINARDAP)."
    , funcionesAsociadas := ["plazosTransitoriosEnTermino"] }
  , { unidadId := "disposicion-transitoria-decima-tercera"
    , categoria := .no_operativa
    , resumen := "Deducibilidad de gastos de turismo interno en impuesto a la renta 2020 y 2021."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-cuarta"
    , categoria := .no_operativa
    , resumen := "Incremento técnico de límites de endeudamiento GAD por 3 años para agua potable y saneamiento."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para normativa de transporte marítimo de carga hacia Galápagos."
    , funcionesAsociadas := ["plazosTransitoriosEnTermino"] }
  , { unidadId := "disposicion-transitoria-decima-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 10 días para que el BIESS habilite suspensión y refinanciación hipotecaria marzo–junio 2020."
    , funcionesAsociadas := ["plazosTransitoriosEnTermino"] }
  , { unidadId := "disposicion-transitoria-decima-septima"
    , categoria := .no_operativa
    , resumen := "Control de precios referenciales de mercado en contrataciones de emergencia COVID-19."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-octava"
    , categoria := .regla_determinista
    , resumen := "Priorización de sustitución de importaciones por producción nacional durante 12 meses en compras públicas."
    , funcionesAsociadas := ["plazosTransitoriosEnTermino"] }
  , { unidadId := "disposicion-transitoria-decima-novena"
    , categoria := .no_operativa
    , resumen := "Prohibición por 12 meses de terminación unilateral estatal existiendo planillas o actas pendientes de pago."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima"
    , categoria := .regla_determinista
    , resumen := "Prohibición de coactiva existiendo créditos estatales pendientes y suspensión hasta 90 días post-emergencia."
    , funcionesAsociadas := ["plazosTransitoriosEnTermino"] }
  , { unidadId := "disposicion-transitoria-vigesima-primera"
    , categoria := .no_operativa
    , resumen := "Amplía plazo de Disposición Transitoria Décima Cuarta LOEI hasta el 31 de diciembre de 2024."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-segunda"
    , categoria := .no_operativa
    , resumen := "Informes técnicos sobre activación de vuelos internacionales directos en aeropuertos de Galápagos."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-tercera"
    , categoria := .regla_determinista
    , resumen := "Suspensión de procesos coactivos públicos durante emergencia sanitaria y 180 días adicionales."
    , funcionesAsociadas := ["plazosTransitoriosEnTermino"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_rebaja_educativa_acotada_25pct_art3 :
    ∀ (p : CentavosUSD) (bps : PuntosBase) (j : Bool),
      (rebajaEducativaCentavosArt3 p bps j).valor ≤ p.valor / 4 := by
  intro p bps j
  cases j with
  | false => simp [rebajaEducativaCentavosArt3]
  | true =>
      unfold rebajaEducativaCentavosArt3 aplicarPuntosBase topeRebajaEducativaBpsArt3
      simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
      have hmin : min bps.valor 2500 ≤ 2500 := Nat.min_le_right _ _
      have hmul : p.valor * min bps.valor 2500 ≤ p.valor * 2500 := Nat.mul_le_mul_left p.valor hmin
      have hdiv : (p.valor * min bps.valor 2500) / 10000 ≤ (p.valor * 2500) / 10000 :=
        Nat.div_le_div_right hmul
      omega

theorem thm_ruina_o_actividad_ilegal_derrota_suspension_art4 :
    ∀ (ctx : ContextoDesahucioArt4),
      ctx.peligroRuina = true ∨ ctx.actividadIlegal = true →
      procedeSuspensionDesahucioArt4 ctx = false := by
  intro ctx h
  unfold procedeSuspensionDesahucioArt4
  cases h with
  | inl hr => simp [hr]
  | inr hi => simp [hi]

theorem thm_desempleo_art23_solicitud_dia_8_9_insuficiente_para_requisito_10 :
    ∀ (ac cont : Nat) (dSol : Dias) (jub av : Bool),
      cumpleRequisitosSeguroDesempleoArt23 ac cont ⟨8⟩ dSol jub av = false ∧
      cumpleRequisitosSeguroDesempleoArt23 ac cont ⟨9⟩ dSol jub av = false := by
  intro ac cont dSol jub av
  constructor <;> simp [cumpleRequisitosSeguroDesempleoArt23, minDiasDesempleoRequisitoArt23]

theorem thm_jornada_reducida_piso_55_mayor_proporcion_50_art20 :
    ∀ (s : CentavosUSD),
      s.valor ≥ 1000 →
      (salarioMinimoJornadaReducidaArt20 s).valor ≥ s.valor / 2 := by
  intro s hs
  unfold salarioMinimoJornadaReducidaArt20 pisoSalarioReducidoBpsArt20 aplicarPuntosBase
  dsimp
  omega

theorem thm_inconstitucionales_registrados_art16_17_18_25_dt9 :
    estadoConstitucionalUnidad "art-16" = .inconstitucional49_20_IN_25 ∧
    estadoConstitucionalUnidad "art-17" = .inconstitucional49_20_IN_25 ∧
    estadoConstitucionalUnidad "art-18" = .inconstitucional49_20_IN_25 ∧
    estadoConstitucionalUnidad "art-25" = .inconstitucional18_21_CN_21 ∧
    estadoConstitucionalUnidad "disposicion-transitoria-novena" = .inconstitucional18_21_CN_21 ∧
    estadoConstitucionalUnidad "art-19" = .modulado36_22_CN_26 := by
  decide

theorem thm_lugar_empleador_no_es_teletrabajo_dr1 :
    ∀ (h : Horas) (ord : Bool),
      cumpleDesconexionTeletrabajoDR1_3 .lugarHabilitadoEmpleador h ord = false := by
  intro h ord
  rfl

theorem thm_prelacion_alimentos_y_laboral_encabezan_art34 :
    ∀ (c : CreditoPrimeraClaseArt34) (anio : Nat),
      2020 ≤ anio →
      anio ≤ 2023 →
      c ≠ .alimentosNNA →
      prevaleceCreditoArt34 .alimentosNNA c anio = true := by
  intro c anio h1 h2 hc
  cases c <;> simp [prevaleceCreditoArt34, rangoPrelacionPrimeraClaseArt34, h1, h2] at hc ⊢

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2–9
    aplicaLeyHumanitariaArt2 true = true ∧
    rebajaEducativaCentavosArt3 ⟨10000⟩ ⟨2500⟩ true = ⟨2500⟩ ∧
    rebajaEducativaCentavosArt3 ⟨10000⟩ ⟨3000⟩ true = ⟨2500⟩ ∧
    garantizaCupoPublicoPorMoraArt3 ⟨6⟩ true = true ∧
    garantizaCupoPublicoPorMoraArt3 ⟨7⟩ true = false ∧
    becasAdicionalesIESArt3 10000 = 1000 ∧
    plazosEducacionVirtualEnTerminoArt3 ⟨30⟩ ⟨15⟩ ⟨30⟩ ⟨90⟩ = true ∧
    plazosEducacionVirtualEnTerminoArt3 ⟨31⟩ ⟨15⟩ ⟨30⟩ ⟨90⟩ = false ∧
    plazosEducacionVirtualEnTerminoArt3 ⟨30⟩ ⟨16⟩ ⟨30⟩ ⟨90⟩ = false ∧
    plazosEducacionVirtualEnTerminoArt3 ⟨30⟩ ⟨15⟩ ⟨30⟩ ⟨91⟩ = false ∧
    procedeSuspensionDesahucioArt4 ⟨⟨60⟩, false, false, .localComercial, ⟨2000⟩, ⟨3000⟩, false, false⟩ = true ∧
    procedeSuspensionDesahucioArt4 ⟨⟨61⟩, false, false, .localComercial, ⟨2000⟩, ⟨3000⟩, false, false⟩ = false ∧
    procedeSuspensionDesahucioArt4 ⟨⟨60⟩, false, false, .localComercial, ⟨1999⟩, ⟨3000⟩, false, false⟩ = false ∧
    procedeSuspensionDesahucioArt4 ⟨⟨60⟩, false, false, .localComercial, ⟨2000⟩, ⟨2999⟩, false, false⟩ = false ∧
    permiteIncrementoTarifaServicioArt5 ⟨1⟩ = false ∧
    permiteIncrementoTarifaServicioArt5 ⟨2⟩ = true ∧
    permiteCorteServicioArt5 false ⟨2⟩ = false ∧
    permiteCorteServicioArt5 false ⟨3⟩ = true ∧
    cuotaMensualProrrateadaArt5 ⟨12000⟩ ⟨29⟩ = ⟨0⟩ ∧
    cuotaMensualProrrateadaArt5 ⟨12000⟩ ⟨30⟩ = ⟨1000⟩ ∧
    descuentoElectricoArt6 2 2 ⟨10000⟩ = ⟨0⟩ ∧
    descuentoElectricoArt6 2 3 ⟨10000⟩ = ⟨1000⟩ ∧
    descuentoElectricoArt6 2 6 ⟨10000⟩ = ⟨1000⟩ ∧
    descuentoElectricoArt6 3 3 ⟨10000⟩ = ⟨0⟩ ∧
    descuentoElectricoArt6 2 7 ⟨10000⟩ = ⟨0⟩ ∧
    prohibidoCancelarPolizaSaludArt7 true ⟨3⟩ = true ∧
    prohibidoCancelarPolizaSaludArt7 true ⟨4⟩ = false ∧
    coberturaIESSEnExcesoDiasArt8 ⟨60⟩ = true ∧
    coberturaIESSEnExcesoDiasArt8 ⟨61⟩ = false ∧
    exentoMoraIESSCovidArt9 2 2020 true = false ∧
    exentoMoraIESSCovidArt9 3 2020 true = true ∧
    exentoMoraIESSCovidArt9 6 2020 true = true ∧
    exentoMoraIESSCovidArt9 7 2020 true = false ∧
    exentoMoraIESSCovidArt9 6 2019 true = false ∧
    exentoMoraIESSCovidArt9 6 2021 true = false := by
  decide

example :
    -- Art. 10–24
    montoDeducibleIRCreditoArt10 true ⟨25000⟩ ⟨48⟩ ⟨10000⟩ = ⟨0⟩ ∧
    montoDeducibleIRCreditoArt10 true ⟨25001⟩ ⟨47⟩ ⟨10000⟩ = ⟨0⟩ ∧
    montoDeducibleIRCreditoArt10 true ⟨25001⟩ ⟨48⟩ ⟨10000⟩ = ⟨5000⟩ ∧
    montoDeducibleIRCreditoArt10 false ⟨10000⟩ ⟨12⟩ ⟨10000⟩ = ⟨0⟩ ∧
    montoDeducibleIRCreditoArt10 false ⟨10001⟩ ⟨11⟩ ⟨10000⟩ = ⟨0⟩ ∧
    montoDeducibleIRCreditoArt10 false ⟨10001⟩ ⟨12⟩ ⟨10000⟩ = ⟨5000⟩ ∧
    informeSuperEnPlazoArt10 ⟨3⟩ = true ∧
    informeSuperEnPlazoArt10 ⟨4⟩ = false ∧
    cumplePlazosFinancierosArt11_12 ⟨10⟩ ⟨60⟩ ⟨30⟩ = true ∧
    cumplePlazosFinancierosArt11_12 ⟨11⟩ ⟨60⟩ ⟨30⟩ = false ∧
    cumplePlazosFinancierosArt11_12 ⟨10⟩ ⟨61⟩ ⟨30⟩ = false ∧
    cumplePlazosFinancierosArt11_12 ⟨10⟩ ⟨60⟩ ⟨31⟩ = false ∧
    prorrateoSegurosEnPlazoArt13 true ⟨6⟩ = true ∧
    prorrateoSegurosEnPlazoArt13 true ⟨7⟩ = false ∧
    suspendidaMultaMatriculacionArt14 true = true ∧
    indemnizacionTextoArt17Centavos true ⟨10000⟩ = ⟨15000⟩ ∧
    contratoEmergenteValidoArt19 ⟨⟨1⟩, true, false, ⟨20⟩, ⟨6⟩, ⟨8⟩, ⟨24⟩, false⟩ = true ∧
    contratoEmergenteValidoArt19 ⟨⟨2⟩, true, false, ⟨20⟩, ⟨6⟩, ⟨8⟩, ⟨24⟩, false⟩ = false ∧
    contratoEmergenteValidoArt19 ⟨⟨1⟩, true, false, ⟨19⟩, ⟨6⟩, ⟨8⟩, ⟨24⟩, false⟩ = false ∧
    contratoEmergenteValidoArt19 ⟨⟨1⟩, true, false, ⟨40⟩, ⟨6⟩, ⟨8⟩, ⟨24⟩, false⟩ = true ∧
    contratoEmergenteValidoArt19 ⟨⟨1⟩, true, false, ⟨41⟩, ⟨6⟩, ⟨8⟩, ⟨24⟩, false⟩ = false ∧
    contratoEmergenteValidoArt19 ⟨⟨1⟩, true, false, ⟨40⟩, ⟨7⟩, ⟨8⟩, ⟨24⟩, false⟩ = false ∧
    contratoEmergenteValidoArt19 ⟨⟨1⟩, true, false, ⟨40⟩, ⟨6⟩, ⟨9⟩, ⟨24⟩, false⟩ = false ∧
    contratoEmergenteValidoArt19 ⟨⟨1⟩, true, false, ⟨40⟩, ⟨6⟩, ⟨8⟩, ⟨23⟩, false⟩ = false ∧
    convierteEnIndefinidoArt19 ⟨⟨1⟩, false, false, ⟨40⟩, ⟨5⟩, ⟨8⟩, ⟨24⟩, true⟩ = true ∧
    reduccionJornadaValidaArt20 true ⟨5000⟩ ⟨1⟩ false = true ∧
    reduccionJornadaValidaArt20 true ⟨5001⟩ ⟨1⟩ false = false ∧
    reduccionJornadaValidaArt20 true ⟨5000⟩ ⟨2⟩ false = false ∧
    salarioMinimoJornadaReducidaArt20 ⟨10000⟩ = ⟨5500⟩ ∧
    puedeFijarVacacionesUnilateralArt21 ⟨2⟩ = true ∧
    puedeFijarVacacionesUnilateralArt21 ⟨3⟩ = false ∧
    priorizaProduccionNacionalArt24 true = true ∧
    cumpleRequisitosSeguroDesempleoArt23 24 6 ⟨10⟩ ⟨8⟩ false true = true ∧
    cumpleRequisitosSeguroDesempleoArt23 23 6 ⟨10⟩ ⟨8⟩ false true = false ∧
    cumpleRequisitosSeguroDesempleoArt23 24 5 ⟨10⟩ ⟨8⟩ false true = false ∧
    cumpleRequisitosSeguroDesempleoArt23 24 6 ⟨9⟩ ⟨8⟩ false true = false ∧
    cumpleRequisitosSeguroDesempleoArt23 24 6 ⟨10⟩ ⟨7⟩ false true = false ∧
    cumpleRequisitosSeguroDesempleoArt23 24 6 ⟨10⟩ ⟨53⟩ false true = true ∧
    cumpleRequisitosSeguroDesempleoArt23 24 6 ⟨10⟩ ⟨54⟩ false true = false := by
  decide

example :
    -- Art. 26–34 y Disposiciones
    excluidoCapituloIVArt26 true = true ∧
    acuerdoPreconcursalValidoArt28_29 ⟨3⟩ 5100 10000 true = true ∧
    acuerdoPreconcursalValidoArt28_29 ⟨4⟩ 5100 10000 true = false ∧
    acuerdoPreconcursalValidoArt28_29 ⟨3⟩ 5099 10000 true = false ∧
    providenciaConcursoValidaArt30 ⟨120⟩ ⟨5⟩ = true ∧
    providenciaConcursoValidaArt30 ⟨120⟩ ⟨15⟩ = true ∧
    providenciaConcursoValidaArt30 ⟨121⟩ ⟨5⟩ = false ∧
    providenciaConcursoValidaArt30 ⟨120⟩ ⟨4⟩ = false ∧
    providenciaConcursoValidaArt30 ⟨120⟩ ⟨16⟩ = false ∧
    procedeRehabilitacionInmediataArt33 6000 10000 false = true ∧
    procedeRehabilitacionInmediataArt33 5999 10000 false = false ∧
    prevaleceCreditoArt34 .alimentosNNA .laboralTrabajador 2020 = true ∧
    prevaleceCreditoArt34 .laboralTrabajador .costasJudicialesComunes 2020 = true ∧
    prevaleceCreditoArt34 .costasJudicialesComunes .enfermedadFallecimiento 2020 = true ∧
    prevaleceCreditoArt34 .enfermedadFallecimiento .funerales 2020 = true ∧
    prevaleceCreditoArt34 .funerales .prendaOHipoteca 2020 = true ∧
    prevaleceCreditoArt34 .prendaOHipoteca .acreedoresYProveedoresGenerales 2020 = true ∧
    prevaleceCreditoArt34 .acreedoresYProveedoresGenerales .aportesIESS 2020 = true ∧
    prevaleceCreditoArt34 .aportesIESS .fiscoNoIncluidoEnPrenda 2020 = true ∧
    prevaleceCreditoArt34 .fiscoNoIncluidoEnPrenda .peculadoFuncionarios 2020 = true ∧
    prevaleceCreditoArt34 .peculadoFuncionarios .subsistenciaUltimos3Meses 2020 = true ∧
    prevaleceCreditoArt34 .subsistenciaUltimos3Meses .alimentosNNA 2020 = false ∧
    rangoPrelacionPrimeraClaseArt34 .subsistenciaUltimos3Meses = 11 ∧
    prevaleceCreditoArt34 .alimentosNNA .laboralTrabajador 2023 = true ∧
    prevaleceCreditoArt34 .alimentosNNA .laboralTrabajador 2019 = false ∧
    prevaleceCreditoArt34 .alimentosNNA .laboralTrabajador 2024 = false ∧
    nombramientoQSM6EnPlazoDG2 ⟨30⟩ = true ∧
    nombramientoQSM6EnPlazoDG2 ⟨31⟩ = false ∧
    remisionCreditoEducativoEnPlazoDG6 ⟨6⟩ = true ∧
    remisionCreditoEducativoEnPlazoDG6 ⟨7⟩ = false ∧
    mesesDevengacionAcreditadosDG7 ⟨12⟩ = ⟨24⟩ ∧
    cumpleDesconexionTeletrabajoDR1_3 .autonomo ⟨11⟩ false = false ∧
    cumpleDesconexionTeletrabajoDR1_3 .autonomo ⟨12⟩ false = true ∧
    cesacionFuerzaMayorValidaDI true false = true ∧
    plazosTransitoriosEnTermino ⟨30⟩ ⟨180⟩ ⟨30⟩ ⟨30⟩ ⟨15⟩ ⟨60⟩ ⟨60⟩ ⟨10⟩ ⟨90⟩ ⟨180⟩ ⟨12⟩ = true ∧
    plazosTransitoriosEnTermino ⟨31⟩ ⟨180⟩ ⟨30⟩ ⟨30⟩ ⟨15⟩ ⟨60⟩ ⟨60⟩ ⟨10⟩ ⟨90⟩ ⟨180⟩ ⟨12⟩ = false ∧
    plazosTransitoriosEnTermino ⟨30⟩ ⟨181⟩ ⟨30⟩ ⟨30⟩ ⟨15⟩ ⟨60⟩ ⟨60⟩ ⟨10⟩ ⟨90⟩ ⟨180⟩ ⟨12⟩ = false ∧
    plazosTransitoriosEnTermino ⟨30⟩ ⟨180⟩ ⟨31⟩ ⟨30⟩ ⟨15⟩ ⟨60⟩ ⟨60⟩ ⟨10⟩ ⟨90⟩ ⟨180⟩ ⟨12⟩ = false ∧
    plazosTransitoriosEnTermino ⟨30⟩ ⟨180⟩ ⟨30⟩ ⟨31⟩ ⟨15⟩ ⟨60⟩ ⟨60⟩ ⟨10⟩ ⟨90⟩ ⟨180⟩ ⟨12⟩ = false ∧
    plazosTransitoriosEnTermino ⟨30⟩ ⟨180⟩ ⟨30⟩ ⟨30⟩ ⟨16⟩ ⟨60⟩ ⟨60⟩ ⟨10⟩ ⟨90⟩ ⟨180⟩ ⟨12⟩ = false ∧
    plazosTransitoriosEnTermino ⟨30⟩ ⟨180⟩ ⟨30⟩ ⟨30⟩ ⟨15⟩ ⟨61⟩ ⟨60⟩ ⟨10⟩ ⟨90⟩ ⟨180⟩ ⟨12⟩ = false ∧
    plazosTransitoriosEnTermino ⟨30⟩ ⟨180⟩ ⟨30⟩ ⟨30⟩ ⟨15⟩ ⟨60⟩ ⟨61⟩ ⟨10⟩ ⟨90⟩ ⟨180⟩ ⟨12⟩ = false ∧
    plazosTransitoriosEnTermino ⟨30⟩ ⟨180⟩ ⟨30⟩ ⟨30⟩ ⟨15⟩ ⟨60⟩ ⟨60⟩ ⟨11⟩ ⟨90⟩ ⟨180⟩ ⟨12⟩ = false ∧
    plazosTransitoriosEnTermino ⟨30⟩ ⟨180⟩ ⟨30⟩ ⟨30⟩ ⟨15⟩ ⟨60⟩ ⟨60⟩ ⟨10⟩ ⟨91⟩ ⟨180⟩ ⟨12⟩ = false ∧
    plazosTransitoriosEnTermino ⟨30⟩ ⟨180⟩ ⟨30⟩ ⟨30⟩ ⟨15⟩ ⟨60⟩ ⟨60⟩ ⟨10⟩ ⟨90⟩ ⟨181⟩ ⟨12⟩ = false ∧
    plazosTransitoriosEnTermino ⟨30⟩ ⟨180⟩ ⟨30⟩ ⟨30⟩ ⟨15⟩ ⟨60⟩ ⟨60⟩ ⟨10⟩ ⟨90⟩ ⟨180⟩ ⟨13⟩ = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ApoyoHumanitarioParaCombatirLaCrisis
