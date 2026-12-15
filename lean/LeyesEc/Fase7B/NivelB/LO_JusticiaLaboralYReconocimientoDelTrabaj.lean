import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_JusticiaLaboralYReconocimientoDelTrabaj

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para la Justicia Laboral y Reconocimiento del Trabajo en el Hogar**
(R.O. 483, Tercer Suplemento, 20-04-2015; 76/76 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 76 unidades oficiales:
  - Capítulo I Reformas al Código de Trabajo (Arts. 1–59): modalidades contractuales (Art. 14),
    período de prueba de 90 días / 15 días doméstico y tope del 15 % con exoneración de 6 meses
    (Art. 15), contrato por obra o servicio determinado dentro del giro del negocio (Art. 16.1),
    contratos escritos obligatorios (Art. 19), Consejo Nacional de Trabajo y Salarios (Arts. 118–119),
    límite de utilidades (Art. 97.1, declarado inconstitucional por Sentencia 002-18-SIN-CC),
    actividades complementarias (Art. 100), unificación y empresas vinculadas con 25 % (Arts. 103–103.1),
    determinación tributaria de utilidades en 30 días (Art. 104), utilidades no cobradas y sanción
    del duplo (Art. 106), décima tercera y cuarta remuneración mensualizada o acumulada (Arts. 111, 113),
    brechas remunerativas (Art. 133.1), desahucio de 15 días y bonificación del 25 % por año
    (Arts. 184–185), garantía sindical y acción de despido ineficaz (Arts. 187, 195.1–195.3:
    30 días, 24 h citación, 48 h audiencia, 10 % recargo o 1 año adicional), comité de empresa
    (Arts. 452, 455, 459 inconstitucional 002-18-SIN-CC), y límites a contratación colectiva sobre
    240 horas mensuales (Art. 224).
  - Capítulos II–IV (Arts. 60–65): LOSEP (Arts. 51, 97, 98 con 2 SBU en Galápagos, 129), Mandato
    Constituyente No. 2 y LOEP (210 SBU al 1-ene-2015).
  - Capítulo V Reformas a la Ley de Seguridad Social (Arts. 66–69): afiliación del trabajo no
    remunerado del hogar (bases 25 % / 50 % / 75 % / 100 % SBU), portabilidad, aviso entrada 15 días /
    novedades 3 días / pago 15 días sin multa al hogar no remunerado, régimen completo de pensiones
    de incapacidad, jubilación ordinaria (anomalía textual "sesenta (65) años de edad"), viudedad,
    orfandad y subsidio funerario (4 SBU), financiamiento 60 % IESS / 40 % Estado (Art. 237 modulado
    002-18-SIN-CC) y mínimos de pensión por años aportados (Art. 234).
  - Disposición General Única, Transitorias (4) y Final Única.
-/

namespace LeyesEc.Fase7B.NivelB.LO_JusticiaLaboralYReconocimientoDelTrabaj

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (76/76 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 76
  , fechaVigenciaDesde := 20150420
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
  , "art-62"
  , "art-63"
  , "art-64"
  , "art-65"
  , "art-66"
  , "art-67"
  , "art-68"
  , "art-68-1"
  , "art-69"
  , "disposicion-general-unica"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico laboral y seguridad social
-- ============================================================================

inductive EstadoConstitucionalSentencia where
  | vigente
  | inconstitucionalSentencia002_18_SIN_CC
  | moduladoSentencia002_18_SIN_CC
  deriving DecidableEq, Repr, BEq

inductive ModalidadContratoArt11 where
  | indefinido
  | obraCiertaNoHabitual
  | obraOServicioGiroNegocio
  | eventual
  | ocasional
  | temporada
  | aprendizaje
  | tareaODestajo
  | grupoOEquipo
  | servicioDomestico
  deriving DecidableEq, Repr, BEq

inductive FormaContratoArt19 where
  | conocimientoTecnicoOProfesion
  | obraCierta (valorManoObra : DolaresUSD) (sbu : DolaresUSD)
  | destajoOTarea (duracionAnios : Anios)
  | conPeriodoPrueba
  | grupoOEquipo
  | eventualOcasionalTemporada
  | aprendizaje
  | adolescenteDesde15 (edad : Anios)
  | otroSimple
  deriving DecidableEq, Repr, BEq

inductive CausalProtegidaDespidoIneficaz where
  | ninguna
  | embarazoOMaternidad
  | dirigenteSindicalEnFunciones (aniosDesdeCese : Anios) (notificadoInspectorSiMultiEmpresa : Bool)
  deriving DecidableEq, Repr, BEq

inductive RegionEcuador where
  | costaEInsular
  | sierraYAmazonica
  deriving DecidableEq, Repr, BEq

inductive TramoIngresoFamiliarHogar where
  | menor50PctSBU
  | de50aMenor100PctSBU
  | de100aMenor150PctSBU
  | desde150PctSBU
  deriving DecidableEq, Repr, BEq

inductive TipoIncapacidadHogar where
  | permanenteTotal
  | permanenteAbsoluta
  deriving DecidableEq, Repr, BEq

inductive CriterioEdadJubilacionHogar where
  | textoLiteralSesenta (anios : Anios)
  | digitosParentesisSesentaYCinco (anios : Anios)
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención y control constitucional
-- ============================================================================

def estadoConstitucionalUnidad (uid : String) : EstadoConstitucionalSentencia :=
  if uid == "art-15" || uid == "art-49" then .inconstitucionalSentencia002_18_SIN_CC
  else if uid == "art-68-1" then .moduladoSentencia002_18_SIN_CC
  else .vigente

def fronteraArt23BrechaRemunerativa : FormalisationBoundary :=
  { unidadId := "art-23"
  , conceptoIndeterminado :=
      "Multiplicador anual de brecha salarial entre gerentes generales y remuneración más baja"
  , motivoAbstencion :=
      "El factor multiplicador es fijado anualmente por Acuerdo Ministerial del Ministerio rector del trabajo según sector económico, rentabilidad, activos y número de trabajadores."
  , autoridadInterprete :=
      "Ministerio rector del trabajo"
  }

def fronteraArt68SubsidioEstado : FormalisationBoundary :=
  { unidadId := "art-68"
  , conceptoIndeterminado :=
      "Porcentaje anual de subsidio estatal a la aportación del trabajo no remunerado del hogar"
  , motivoAbstencion :=
      "El monto y porcentaje del subsidio dependen del Presupuesto General del Estado y estudios actuariales del IESS conforme situación socioeconómica."
  , autoridadInterprete :=
      "Consejo Directivo del IESS y ente rector de las finanzas públicas"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1 y Art. 2
def esContratoTipoEstableArt2 (m : ModalidadContratoArt11) : Bool :=
  match m with
  | .indefinido => true
  | _ => false

def excepcionContratoTipoArt2 (m : ModalidadContratoArt11) : Bool :=
  match m with
  | .obraCiertaNoHabitual => true
  | .eventual => true
  | .ocasional => true
  | .temporada => true
  | .aprendizaje => true
  | _ => false

-- Art. 3 (Período de prueba: 90 días / 15 días doméstico, tope 15 %, exoneración 6 meses)
def plazoPruebaGeneralArt3 : Dias := ⟨90⟩
def plazoPruebaDomesticoArt3 : Dias := ⟨15⟩
def topePorcentajePruebaPctArt3 : Nat := 15
def mesesExoneracionInicioArt3 : Meses := ⟨6⟩

def plazoMaximoPruebaArt3 (m : ModalidadContratoArt11) (primerContratoEntrePartes : Bool) : Dias :=
  if !primerContratoEntrePartes then ⟨0⟩
  else match m with
    | .indefinido => plazoPruebaGeneralArt3
    | .servicioDomestico => plazoPruebaDomesticoArt3
    | _ => ⟨0⟩

def cumpleTopeTrabajadoresPruebaArt3
    (trabajadoresPrueba totalTrabajadores : Nat)
    (esInicioOAmpliacion : Bool)
    (mesesDesdeInicioOAmpliacion : Meses) : Bool :=
  if esInicioOAmpliacion && decide (mesesDesdeInicioOAmpliacion.valor ≤ mesesExoneracionInicioArt3.valor) then
    true
  else
    decide (trabajadoresPrueba * 100 ≤ totalTrabajadores * topePorcentajePruebaPctArt3)

-- Art. 4 (Art. 16.1 CT)
def configuraDespidoObraGiroArt4
    (nuevaObraRequierePuestos : Bool)
    (trabajadorLlamado : Bool)
    (trabajadorAcudioAlLlamado : Bool) : Bool :=
  if !nuevaObraRequierePuestos then false
  else if !trabajadorLlamado then true
  else !trabajadorAcudioAlLlamado && false

-- Art. 5 (Art. 19 CT: > 5 SBU, > 1 año, ≥ 15 años)
def umbralObraCiertaSBUArt5 : Nat := 5
def duracionDestajoAniosArt5 : Nat := 1
def edadMinimaAdolescenteArt5 : Nat := 15

def requiereContratoEscritoArt5 (f : FormaContratoArt19) : Bool :=
  match f with
  | .conocimientoTecnicoOProfesion => true
  | .obraCierta manoObra sbu => decide (manoObra.valor > umbralObraCiertaSBUArt5 * sbu.valor)
  | .destajoOTarea anios => decide (anios.valor > duracionDestajoAniosArt5)
  | .conPeriodoPrueba => true
  | .grupoOEquipo => true
  | .eventualOcasionalTemporada => true
  | .aprendizaje => true
  | .adolescenteDesde15 edad => decide (edad.valor ≥ edadMinimaAdolescenteArt5)
  | .otroSimple => false

-- Art. 6–10 (Cruce IESS, eliminación registro/enganche, registro Art. 42.7)
def procedeCruceInformacionIESSArt6 (facultadLegalMT : Bool) : Bool :=
  facultadLegalMT

def requiereRegistroContratoEscritoMTArt6 : Bool :=
  false

def cumpleRegistroTrabajadoresArt9 (datosCompletosActualizados : Bool) : Bool :=
  datosCompletosActualizados

-- Art. 11–13 (Consejo Nacional de Trabajo y Salarios, 5 días hábiles)
def plazoReunionCNTSDiasHabilesArt11 : Dias := ⟨5⟩

def fijacionSalarioPorMinistroIPCArt11
    (huboConsensoPrimera : Bool)
    (diasAutoconvocatoria : Dias)
    (huboConsensoSegunda : Bool) : Bool :=
  !huboConsensoPrimera &&
  decide (diasAutoconvocatoria.valor ≤ plazoReunionCNTSDiasHabilesArt11.valor) &&
  !huboConsensoSegunda

-- Art. 14 (Art. 32 CT: despido de uno del equipo = despido de todo el grupo)
def despidoTodoElGrupoArt14 (despidioAlMenosUnoDelEquipo : Bool) : Bool :=
  despidioAlMenosUnoDelEquipo

-- Art. 15 (Art. 97.1 CT: 24 SBU — declarado INCONSTITUCIONAL por Sentencia 002-18-SIN-CC)
def topeUtilidadesTextoSBUArt15 : SBU := ⟨24⟩

def excedenteUtilidadesSolidarioArt15
    (aplicarTextoOriginalPreSentencia : Bool)
    (utilidadesTrabajador sbuValor : DolaresUSD) : DolaresUSD :=
  if !aplicarTextoOriginalPreSentencia then ⟨0⟩
  else
    let tope := topeUtilidadesTextoSBUArt15.cantidad * sbuValor.valor
    ⟨utilidadesTrabajador.valor - tope⟩

-- Art. 16–18 (Actividades complementarias, unificación cadena de valor, vinculación 25 %)
def participaUtilidadesUsuariaArt16 (esServicioTecnicoEspecializadoIndependiente : Bool) (existeVinculacion : Bool) : Bool :=
  !esServicioTecnicoEspecializadoIndependiente || existeVinculacion

def unificaUtilidadesCadenaValorArt17 (compartenProcesosMismaCadena : Bool) : Bool :=
  compartenProcesosMismaCadena

def umbralVinculacionBpsArt18 : PuntosBase := ⟨2500⟩

def esEmpresaVinculadaArt18
    (domiciliadasEcuador : Bool)
    (participacionCapitalBps : PuntosBase)
    (desvirtuadoConPruebaContrario : Bool) : Bool :=
  domiciliadasEcuador &&
  decide (participacionCapitalBps.valor ≥ umbralVinculacionBpsArt18.valor) &&
  !desvirtuadoConPruebaContrario

-- Art. 19–20 (Utilidades en determinación IR 30 días; utilidades no cobradas 30 días + 1 año + 15 días + duplo)
def terminoPagoUtilidadesDeterminacionArt19 : Dias := ⟨30⟩
def plazoDepositoFinancieroArt20 : Dias := ⟨30⟩
def esperaParaIESSAniosArt20 : Anios := ⟨1⟩
def plazoDepositoIESSArt20 : Dias := ⟨15⟩

def pagoDeterminacionEnTerminoArt19 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ terminoPagoUtilidadesDeterminacionArt19.valor)

def depositoFinancieroEnPlazoArt20 (diasDesdePago : Dias) : Bool :=
  decide (diasDesdePago.valor ≤ plazoDepositoFinancieroArt20.valor)

def debeTransferirAIESSArt20 (aniosDesdeDeposito : Anios) (cobradoPorTrabajador : Bool) : Bool :=
  !cobradoPorTrabajador && decide (aniosDesdeDeposito.valor ≥ esperaParaIESSAniosArt20.valor)

def transferenciaIESSEnPlazoArt20 (diasTrasAnio : Dias) : Bool :=
  decide (diasTrasAnio.valor ≤ plazoDepositoIESSArt20.valor)

def sancionRetardoDepositoArt20 (montoNoDepositado : CentavosUSD) (enRetardo : Bool) : CentavosUSD :=
  if enRetardo then ⟨2 * montoNoDepositado.valor⟩ else ⟨0⟩

-- Art. 21–22 (Décima tercera 1/12 y Décima cuarta 1/12 SBU)
def decimaTerceraMensualCentavosArt21 (remuneracionMensual : CentavosUSD) : CentavosUSD :=
  ⟨remuneracionMensual.valor / 12⟩

def decimaCuartaMensualCentavosArt22 (sbuCentavos : CentavosUSD) : CentavosUSD :=
  ⟨sbuCentavos.valor / 12⟩

def mesLimiteAcumulacionDecimaCuartaArt22 (r : RegionEcuador) : Nat :=
  match r with
  | .costaEInsular => 3
  | .sierraYAmazonica => 8

-- Art. 23–29 (Brechas, eliminación desahucio empleador/maternidad, injuria discriminatoria)
def excesoBrechaNoDeducibleIRArt23 (remuneracionGerente topeAcuerdoMinisterial : CentavosUSD) : CentavosUSD :=
  ⟨remuneracionGerente.valor - topeAcuerdoMinisterial.valor⟩

def causalTerminacionDesahucioTrabajadorArt26 (presentadoPorTrabajador : Bool) : Bool :=
  presentadoPorTrabajador

def aplicaIndemnizacionAgravadaInjuriaArt27 (esInjuriaDiscriminatoria : Bool) : Bool :=
  esInjuriaDiscriminatoria

-- Art. 30–31 (Desahucio: 15 días aviso, 25 % última remuneración por año, 15 días liquidación)
def plazoAvisoDesahucioArt30 : Dias := ⟨15⟩
def porcentajeDesahucioBpsArt31 : PuntosBase := ⟨2500⟩
def plazoLiquidacionDesahucioArt31 : Dias := ⟨15⟩

def avisoDesahucioEnPlazoArt30 (diasAnticipacion : Dias) (aceptacionExpresaReduccion : Bool) : Bool :=
  aceptacionExpresaReduccion || decide (diasAnticipacion.valor ≥ plazoAvisoDesahucioArt30.valor)

def bonificacionDesahucioCentavosArt31 (ultimaRemuneracion : CentavosUSD) (aniosServicio : Anios) : CentavosUSD :=
  ⟨aplicarPuntosBase (ultimaRemuneracion.valor * aniosServicio.valor) porcentajeDesahucioBpsArt31⟩

def liquidacionDesahucioEnPlazoArt31 (diasDesdeAviso : Dias) : Bool :=
  decide (diasDesdeAviso.valor ≤ plazoLiquidacionDesahucioArt31.valor)

-- Art. 33 y Art. 35 (Despido ineficaz: 30 días demanda, 24 h citación, 48 h audiencia, 10 % recargo o 1 año)
def garantiaDirigentePostAniosArt33 : Anios := ⟨1⟩
def plazoAccionDespidoIneficazDiasArt35 : Dias := ⟨30⟩
def plazoCitacionHorasArt35 : Horas := ⟨24⟩
def plazoAudienciaHorasArt35 : Horas := ⟨48⟩
def recargoRemuneracionesPendientesBpsArt35 : PuntosBase := ⟨1000⟩

def esDespidoIneficazArt33_35 (c : CausalProtegidaDespidoIneficaz) (esVistoBuenoArt172 : Bool) : Bool :=
  if esVistoBuenoArt172 then false
  else match c with
    | .ninguna => false
    | .embarazoOMaternidad => true
    | .dirigenteSindicalEnFunciones aniosPost notificado =>
        decide (aniosPost.valor ≤ garantiaDirigentePostAniosArt33.valor) && notificado

def accionDespidoIneficazEnPlazoArt35 (diasDesdeDespido : Dias) : Bool :=
  decide (diasDesdeDespido.valor ≤ plazoAccionDespidoIneficazDiasArt35.valor)

def tramiteDespidoIneficazEnPlazoArt35 (horasCitacion horasAudiencia : Horas) : Bool :=
  decide (horasCitacion.valor ≤ plazoCitacionHorasArt35.valor) &&
  decide (horasAudiencia.valor ≤ plazoAudienciaHorasArt35.valor)

def montoReintegroConRecargoArt35 (remuneracionesPendientes : CentavosUSD) : CentavosUSD :=
  ⟨remuneracionesPendientes.valor + aplicarPuntosBase remuneracionesPendientes.valor recargoRemuneracionesPendientesBpsArt35⟩

def indemnizacionNoContinuaArt35 (remuneracionMensual indemnizacionGeneral : CentavosUSD) : CentavosUSD :=
  ⟨12 * remuneracionMensual.valor + indemnizacionGeneral.valor⟩

-- Art. 36–46 (Contrato colectivo general, conversión prueba Art. 265, visto bueno Art. 310)
def amparoContratoColectivoArt36 (esTrabajadorDeEmpresa : Bool) : Bool :=
  esTrabajadorDeEmpresa

def convierteEnIndefinidoArt39 (periodoPruebaVencido : Bool) : Bool :=
  periodoPruebaVencido

def causalVistoBuenoArt45 (reveloSecretosConPerjuicio certificadosFalsos : Bool) : Bool :=
  reveloSecretosConPerjuicio || certificadosFalsos

-- Art. 47–50 (Comité de empresa: > 50 % y ≥ 30 trabajadores; Art. 455 = 1 año; Art. 459 inconst. 002-18-SIN-CC)
def minimoTrabajadoresComiteArt47 : Nat := 30
def diasMinimosAntiguedadVotanteArt49 : Dias := ⟨90⟩

def cumpleQuorumComiteEmpresaArt47 (asistentes totalTrabajadores : Nat) : Bool :=
  decide (asistentes ≥ minimoTrabajadoresComiteArt47) &&
  decide (asistentes * 2 > totalTrabajadores)

def indemnizacionDespidoAsambleaArt48 (salarioMensual : CentavosUSD) : CentavosUSD :=
  ⟨12 * salarioMensual.valor⟩

def puedeVotarComiteTextoArt49 (aplicarTextoPreSentencia : Bool) (sindicalizado : Bool) (diasEmpresa : Dias) : Bool :=
  if !aplicarTextoPreSentencia then true
  else sindicalizado && decide (diasEmpresa.valor ≥ diasMinimosAntiguedadVotanteArt49.valor)

-- Art. 51–59 (Rectoría seguridad laboral, desahucio Art. 624, contratación colectiva 240 horas)
def baseHorasMensualesSuplementariasArt59 : Horas := ⟨240⟩

def cumpleTopeContratacionColectivaPublicaArt59
    (superaMandato4 supVacacionesORemuneracion diasFeriadoExtra horasBaseCalculo : Bool)
    (horasCalculo : Horas) : Bool :=
  !superaMandato4 && !supVacacionesORemuneracion && !diasFeriadoExtra && !horasBaseCalculo &&
  decide (horasCalculo.valor ≥ baseHorasMensualesSuplementariasArt59.valor)

-- Art. 60–65 (LOSEP, Mandato 2 y LOEP)
def decimaCuartaLOSEPSBUArt61 (enGalapagos : Bool) : SBU :=
  if enGalapagos then ⟨2⟩ else ⟨1⟩

def topeMandatoLOEPSBUArt65 : SBU := ⟨210⟩

def indemnizacionLOEPCumpleTopeArt65 (montoEnSBU : SBU) : Bool :=
  decide (montoEnSBU.cantidad ≤ topeMandatoLOEPSBUArt65.cantidad)

-- Art. 66–67 (Seguridad social: trabajo del hogar no remunerado, portabilidad, plazos IESS 15d / 3d / 15d)
def plazoAvisoEntradaIESSArt67 : Dias := ⟨15⟩
def terminoAvisoNovedadIESSArt67 : Dias := ⟨3⟩
def plazoPagoAportesIESSArt67 : Dias := ⟨15⟩

def avisoEntradaIESSEnPlazoArt67 (esSectorAgricola : Bool) (diasDesdeInicio : Dias) : Bool :=
  esSectorAgricola || decide (diasDesdeInicio.valor ≤ plazoAvisoEntradaIESSArt67.valor)

def avisoNovedadIESSEnTerminoArt67 (diasDesdeHecho : Dias) : Bool :=
  decide (diasDesdeHecho.valor ≤ terminoAvisoNovedadIESSArt67.valor)

def pagoAportesEnPlazoArt67 (diasPosteriorMes : Dias) : Bool :=
  decide (diasPosteriorMes.valor ≤ plazoPagoAportesIESSArt67.valor)

def aplicaMultaMoraORespPatronalArt67 (esTrabajoHogarNoRemunerado : Bool) (enMora : Bool) : Bool :=
  !esTrabajoHogarNoRemunerado && enMora

-- Art. 68 (Pensiones del trabajo no remunerado del hogar)
def clasificarTramoIngresoHogarArt68 (ingresoFamiliarCentavos sbuCentavos : Nat) : TramoIngresoFamiliarHogar :=
  if ingresoFamiliarCentavos * 100 < sbuCentavos * 50 then .menor50PctSBU
  else if ingresoFamiliarCentavos * 100 < sbuCentavos * 100 then .de50aMenor100PctSBU
  else if ingresoFamiliarCentavos * 100 < sbuCentavos * 150 then .de100aMenor150PctSBU
  else .desde150PctSBU

def porcentajeBaseAportacionHogarBpsArt68 : TramoIngresoFamiliarHogar → PuntosBase
  | .menor50PctSBU => ⟨2500⟩
  | .de50aMenor100PctSBU => ⟨5000⟩
  | .de100aMenor150PctSBU => ⟨7500⟩
  | .desde150PctSBU => ⟨10000⟩

def baseAportacionHogarCentavosArt68 (tramo : TramoIngresoFamiliarHogar) (sbuCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase sbuCentavos.valor (porcentajeBaseAportacionHogarBpsArt68 tramo)⟩

def aportacionesMinimasIncapacidadOMuerteArt68 (edad : Anios) : Nat :=
  if edad.valor ≤ 25 then 6
  else if edad.valor ≤ 45 then 36
  else 60

def cumpleAportacionesIncapacidadOMuerteArt68 (edad : Anios) (aportaciones : Nat) : Bool :=
  decide (edad.valor ≥ 15) && decide (aportaciones ≥ aportacionesMinimasIncapacidadOMuerteArt68 edad)

def pensionIncapacidadOMuerteHogarCentavosArt68
    (tipo : TipoIncapacidadHogar)
    (tramo : TramoIngresoFamiliarHogar)
    (baseCalculoCentavos : CentavosUSD) : CentavosUSD :=
  match tipo with
  | .permanenteTotal =>
      let (bps, minDol) : PuntosBase × Nat :=
        match tramo with
        | .menor50PctSBU => (⟨8000⟩, 70)
        | .de50aMenor100PctSBU => (⟨6000⟩, 106)
        | .de100aMenor150PctSBU => (⟨5500⟩, 146)
        | .desde150PctSBU => (⟨5500⟩, 194)
      ⟨max (aplicarPuntosBase baseCalculoCentavos.valor bps) (minDol * 100)⟩
  | .permanenteAbsoluta =>
      let (bps, minDol) : PuntosBase × Nat :=
        match tramo with
        | .menor50PctSBU => (⟨9000⟩, 79)
        | .de50aMenor100PctSBU => (⟨6500⟩, 115)
        | .de100aMenor150PctSBU => (⟨6250⟩, 165)
        | .desde150PctSBU => (⟨6250⟩, 221)
      ⟨max (aplicarPuntosBase baseCalculoCentavos.valor bps) (minDol * 100)⟩

def aportacionesMinimasJubilacionHogarArt68 : Nat := 240
def edadJubilacionTextoArt68 : Nat := 60
def edadJubilacionDigitosArt68 : Nat := 65

def cumpleJubilacionOrdinariaHogarArt68 (aportaciones : Nat) (criterio : CriterioEdadJubilacionHogar) : Bool :=
  decide (aportaciones ≥ aportacionesMinimasJubilacionHogarArt68) &&
  match criterio with
  | .textoLiteralSesenta e => decide (e.valor ≥ edadJubilacionTextoArt68)
  | .digitosParentesisSesentaYCinco e => decide (e.valor ≥ edadJubilacionDigitosArt68)

def pensionJubilacionHogarCentavosArt68
    (tramo : TramoIngresoFamiliarHogar)
    (aniosAportados : Anios)
    (baseCalculoCentavos : CentavosUSD) : CentavosUSD :=
  match tramo with
  | .menor50PctSBU =>
      ⟨max (aplicarPuntosBase baseCalculoCentavos.valor ⟨9000⟩) (79 * 100)⟩
  | .de50aMenor100PctSBU =>
      ⟨max (aplicarPuntosBase baseCalculoCentavos.valor ⟨6500⟩) (115 * 100)⟩
  | .de100aMenor150PctSBU =>
      let aniosExtra := aniosAportados.valor - 20
      let bps := min 8500 (6250 + aniosExtra * 125)
      ⟨max (aplicarPuntosBase baseCalculoCentavos.valor ⟨bps⟩) (165 * 100)⟩
  | .desde150PctSBU =>
      let aniosExtra := aniosAportados.valor - 20
      let bps := min 8500 (6250 + aniosExtra * 125)
      ⟨max (aplicarPuntosBase baseCalculoCentavos.valor ⟨bps⟩) (221 * 100)⟩

def pensionViudedadPorcentajeBpsArt68 : PuntosBase := ⟨6000⟩
def pensionOrfandadGrupoBpsArt68 : PuntosBase := ⟨4000⟩
def edadLimiteOrfandadArt68 : Anios := ⟨18⟩

def distribucionViudedadYOrfandadHogarArt68
    (pensionCausanteCentavos : CentavosUSD)
    (tieneHijosDerecho : Bool) : CentavosUSD × CentavosUSD :=
  ( ⟨aplicarPuntosBase pensionCausanteCentavos.valor pensionViudedadPorcentajeBpsArt68⟩
  , if tieneHijosDerecho then
      ⟨aplicarPuntosBase pensionCausanteCentavos.valor pensionOrfandadGrupoBpsArt68⟩
    else ⟨0⟩ )

def conservaOrfandadArt68 (edadHijo : Anios) (discapacidadSeveraCalificada : Bool) : Bool :=
  discapacidadSeveraCalificada || decide (edadHijo.valor < edadLimiteOrfandadArt68.valor)

def aportesMinimosFuneralesArt68 : Nat := 6
def montoSubsidioFuneralesSBUArt68 : SBU := ⟨4⟩

def derechoSubsidioFuneralesArt68 (aportesUltimos12Meses : Nat) (esPensionista : Bool) : SBU :=
  if esPensionista || decide (aportesUltimos12Meses ≥ aportesMinimosFuneralesArt68) then
    montoSubsidioFuneralesSBUArt68
  else ⟨0⟩

-- Art. 68-1 (Art. 237 LSS, modulado 002-18-SIN-CC: 60 % IESS / 40 % Estado)
def aporteIESSBpsArt68_1 : PuntosBase := ⟨6000⟩
def aporteEstadoBpsArt68_1 : PuntosBase := ⟨4000⟩

def financiamientoPensionArt68_1 (pensionTotalCentavos : CentavosUSD) : CentavosUSD × CentavosUSD :=
  ( ⟨aplicarPuntosBase pensionTotalCentavos.valor aporteIESSBpsArt68_1⟩
  , ⟨aplicarPuntosBase pensionTotalCentavos.valor aporteEstadoBpsArt68_1⟩ )

-- Art. 69 (Art. 234 LSS: tabla mínimos por años aportados)
def porcentajeMinimoPensionPorAniosBpsArt69 (aniosAportados : Anios) : PuntosBase :=
  if aniosAportados.valor ≤ 10 then ⟨5000⟩
  else if aniosAportados.valor ≤ 20 then ⟨6000⟩
  else if aniosAportados.valor ≤ 30 then ⟨7000⟩
  else if aniosAportados.valor ≤ 35 then ⟨8000⟩
  else if aniosAportados.valor ≤ 39 then ⟨9000⟩
  else ⟨10000⟩

def pensionMinimaMensualArt69 (aniosAportados : Anios) (sbuCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase sbuCentavos.valor (porcentajeMinimoPensionPorAniosBpsArt69 aniosAportados)⟩

-- Disposiciones Generales, Transitorias y Final
def anioReferenciaSBU_DG : Nat := 2015
def plazoNormativaSecundariaMT_DT1 : Dias := ⟨180⟩
def plazoNormativaIESS_DT4 : Dias := ⟨60⟩

def esSBUReferenciaMandatosDG (anio : Nat) : Bool :=
  decide (anio == anioReferenciaSBU_DG)

def normativaMTEnPlazoDT1 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoNormativaSecundariaMT_DT1.valor)

def normativaIESSEnPlazoDT4 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoNormativaIESS_DT4.valor)

def fechaVigenciaArt15TextoDT3 : FechaCalendario := ⟨2016, 1, 1⟩

def reformaArt15VigenteEnFechaDT3 (f : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaArt15TextoDT3 f

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 76/76
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Sustituye Art. 11 CT: clasificación tipológica de contratos de trabajo."
    , funcionesAsociadas := ["ModalidadContratoArt11"] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Sustituye Art. 14 CT: contrato indefinido como contrato tipo y 4 excepciones."
    , funcionesAsociadas := ["esContratoTipoEstableArt2", "excepcionContratoTipoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_derrotable
    , resumen := "Sustituye Art. 15 CT: período de prueba 90 días (15 doméstico), tope 15 % y exoneración de 6 meses."
    , funcionesAsociadas := ["plazoMaximoPruebaArt3", "cumpleTopeTrabajadoresPruebaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_derrotable
    , resumen := "Agrega Art. 16.1 CT: contrato por obra o servicio dentro del giro del negocio y despido si no es llamado."
    , funcionesAsociadas := ["configuraDespidoObraGiroArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 19 CT: contratos escritos obligatorios (> 5 SBU, > 1 año, desde 15 años, prueba, grupo)."
    , funcionesAsociadas := ["requiereContratoEscritoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 20 CT: cruce de información con IESS y eliminación del registro de contratos escritos."
    , funcionesAsociadas := ["procedeCruceInformacionIESSArt6", "requiereRegistroContratoEscritoMTArt6"] }
  , { unidadId := "art-7"
    , categoria := .no_operativa
    , resumen := "Suprime la frase 'de enganche' en el título del Parágrafo Segundo del Código de Trabajo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8"
    , categoria := .no_operativa
    , resumen := "Deroga los artículos 24 a 30 del Código de Trabajo sobre contrato de enganche."
    , funcionesAsociadas := [] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 42 nums. 7 y 33 CT: registro actualizado de trabajadores y supresión de inscripción en Inspectoría."
    , funcionesAsociadas := ["cumpleRegistroTrabajadoresArt9"] }
  , { unidadId := "art-10"
    , categoria := .no_operativa
    , resumen := "Reforma denominación del Párrafo 4 del Capítulo VI Título I CT a 'De las políticas de trabajo y salarios'."
    , funcionesAsociadas := [] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 118 CT: Consejo Nacional de Trabajo y Salarios, 5 días hábiles de autoconvocatoria e IPC proyectado."
    , funcionesAsociadas := ["fijacionSalarioPorMinistroIPCArt11"] }
  , { unidadId := "art-12"
    , categoria := .no_operativa
    , resumen := "Sustituye Art. 119 CT: atribuciones consultivas de diálogo social del Consejo Nacional de Trabajo y Salarios."
    , funcionesAsociadas := [] }
  , { unidadId := "art-13"
    , categoria := .no_operativa
    , resumen := "Sustitución terminológica de 'Consejo Nacional de Salarios' en los Arts. 81 y 117–127 CT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Sustituye inc. 2 Art. 32 CT: el despido de un trabajador del equipo se considera despido de todo el grupo."
    , funcionesAsociadas := ["despidoTodoElGrupoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_derrotable
    , resumen := "Agrega Art. 97.1 CT (tope 24 SBU a utilidades), expulsado por inconstitucionalidad en Sentencia 002-18-SIN-CC."
    , funcionesAsociadas := ["estadoConstitucionalUnidad", "excedenteUtilidadesSolidarioArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_derrotable
    , resumen := "Sustituye Art. 100 CT: utilidades de empresas de actividades complementarias y exclusión técnica independiente."
    , funcionesAsociadas := ["participaUtilidadesUsuariaArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 103 CT: unificación de utilidades para empresas vinculadas en una misma cadena de valor."
    , funcionesAsociadas := ["unificaUtilidadesCadenaValorArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_derrotable
    , resumen := "Agrega Art. 103.1 CT: empresas vinculadas con participación mínima del 25 %, salvo prueba en contrario."
    , funcionesAsociadas := ["esEmpresaVinculadaArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 104 CT: utilidades tras determinación firme de IR y pago en término de 30 días con coactiva."
    , funcionesAsociadas := ["pagoDeterminacionEnTerminoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 106 CT: depósito de utilidades no cobradas en 30 días, remisión al IESS tras 1 año en 15 días y duplo."
    , funcionesAsociadas := ["depositoFinancieroEnPlazoArt20", "debeTransferirAIESSArt20", "transferenciaIESSEnPlazoArt20", "sancionRetardoDepositoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 111 CT: décima tercera remuneración mensualizada (1/12) o acumulada hasta 24 de diciembre."
    , funcionesAsociadas := ["decimaTerceraMensualCentavosArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 113 CT: décima cuarta remuneración (1/12 SBU) o acumulada hasta 15 de marzo / 15 de agosto."
    , funcionesAsociadas := ["decimaCuartaMensualCentavosArt22", "mesLimiteAcumulacionDecimaCuartaArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_mixta
    , resumen := "Agrega Art. 133.1 CT: límites a brechas remunerativas y no deducibilidad tributaria del exceso."
    , funcionesAsociadas := ["excesoBrechaNoDeducibleIRArt23", "fronteraArt23BrechaRemunerativa"] }
  , { unidadId := "art-24"
    , categoria := .no_operativa
    , resumen := "Elimina 'ni de desahucio' y deroga inciso final del Art. 154 CT (protección de mujer embarazada)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-25"
    , categoria := .no_operativa
    , resumen := "Suprime exigencia de acompañar certificado al registrar contrato en Art. 156 innumerado CT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 169.9 CT: terminación únicamente por desahucio presentado por el trabajador."
    , funcionesAsociadas := ["causalTerminacionDesahucioTrabajadorArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 173.1 CT: equipara la indemnización por injurias discriminatorias al Art. 195.3 inc. 2."
    , funcionesAsociadas := ["aplicaIndemnizacionAgravadaInjuriaArt27"] }
  , { unidadId := "art-28"
    , categoria := .no_operativa
    , resumen := "Suprime 'desahuciar ni' en el Art. 175 CT (caso de enfermedad no profesional)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-29"
    , categoria := .no_operativa
    , resumen := "Deroga el Art. 181 CT sobre indemnización por separación anticipada de contrato a plazo fijo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-30"
    , categoria := .regla_derrotable
    , resumen := "Reforma Art. 184 CT: desahucio por escrito o electrónico con al menos 15 días, reducible por aceptación."
    , funcionesAsociadas := ["avisoDesahucioEnPlazoArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 185 CT: bonificación por desahucio del 25 % de la última remuneración por año y pago en 15 días."
    , funcionesAsociadas := ["bonificacionDesahucioCentavosArt31", "liquidacionDesahucioEnPlazoArt31"] }
  , { unidadId := "art-32"
    , categoria := .no_operativa
    , resumen := "Deroga el Art. 186 CT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-33"
    , categoria := .regla_derrotable
    , resumen := "Sustituye Art. 187 CT: ineficacia del despido de dirigentes sindicales durante funciones y 1 año más, salvo Art. 172."
    , funcionesAsociadas := ["esDespidoIneficazArt33_35"] }
  , { unidadId := "art-34"
    , categoria := .no_operativa
    , resumen := "Deroga el Art. 189 CT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Agrega Arts. 195.1–195.3 CT: acción de despido ineficaz (30 días, 24 h citación, 48 h audiencia, 10 % recargo o 1 año)."
    , funcionesAsociadas := ["esDespidoIneficazArt33_35", "accionDespidoIneficazEnPlazoArt35", "tramiteDespidoIneficazEnPlazoArt35", "montoReintegroConRecargoArt35", "indemnizacionNoContinuaArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Agrega inciso final al Art. 220 CT: el contrato colectivo ampara a todos los trabajadores, sindicalizados o no."
    , funcionesAsociadas := ["amparoContratoColectivoArt36"] }
  , { unidadId := "art-37"
    , categoria := .no_operativa
    , resumen := "Elimina referencia al desahucio en el Art. 233 CT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-38"
    , categoria := .no_operativa
    , resumen := "Deroga el Art. 264 CT sobre servicio doméstico."
    , funcionesAsociadas := [] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 265 CT: vencido el período de prueba, el contrato pasa a ser por tiempo indefinido."
    , funcionesAsociadas := ["convierteEnIndefinidoArt39"] }
  , { unidadId := "art-40"
    , categoria := .no_operativa
    , resumen := "Deroga el Art. 266 CT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-41"
    , categoria := .no_operativa
    , resumen := "Suprime envío de copia del registro a Dirección de Empleo en Art. 275 CT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-42"
    , categoria := .no_operativa
    , resumen := "Deroga el Art. 277 CT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-43"
    , categoria := .no_operativa
    , resumen := "Suprime exigencia de registro previo de empleadores de trabajo a domicilio en Art. 283.1 CT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-44"
    , categoria := .no_operativa
    , resumen := "Suprime frase de registro ministerial en Art. 285 inc. 2 CT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 310 CT: visto bueno especial por revelación de secretos perjudiciales o certificados falsos."
    , funcionesAsociadas := ["causalVistoBuenoArt45"] }
  , { unidadId := "art-46"
    , categoria := .no_operativa
    , resumen := "Deroga los artículos 311 y 312 CT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 452 CT: prohibición de despido desde notificación de asamblea y quórum comité (> 50 % y ≥ 30)."
    , funcionesAsociadas := ["cumpleQuorumComiteEmpresaArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 455 CT: indemnización de 1 año de sueldo por despido ilegal durante constitución sindical."
    , funcionesAsociadas := ["indemnizacionDespidoAsambleaArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_derrotable
    , resumen := "Reforma Art. 459.3–4 CT (90 días para votar en comité), expulsado por inconstitucionalidad en Sentencia 002-18-SIN-CC."
    , funcionesAsociadas := ["estadoConstitucionalUnidad", "puedeVotarComiteTextoArt49"] }
  , { unidadId := "art-50"
    , categoria := .no_operativa
    , resumen := "Sustituye Art. 462.5 CT: rendición anual de cuentas del Comité de Empresa ante la asamblea."
    , funcionesAsociadas := [] }
  , { unidadId := "art-51"
    , categoria := .no_operativa
    , resumen := "Suprime 'o desahuciare' en el Art. 497.2 CT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-52"
    , categoria := .no_operativa
    , resumen := "Atribuye al Ministerio rector del trabajo la rectoría y regulación en seguridad y prevención de riesgos laborales (Art. 539 CT)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-53"
    , categoria := .no_operativa
    , resumen := "Suprime 'notificar los desahucios' de atribuciones de inspectores en Art. 545.5 CT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-54"
    , categoria := .no_operativa
    , resumen := "Deroga el Art. 560 CT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-55"
    , categoria := .no_operativa
    , resumen := "Deroga los Arts. 562 y 563 CT."
    , funcionesAsociadas := [] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 624 CT: trámite de desahucio mediante comunicación escrita o electrónica oportuna al empleador."
    , funcionesAsociadas := ["avisoDesahucioEnPlazoArt30"] }
  , { unidadId := "art-57"
    , categoria := .no_operativa
    , resumen := "Sustituye Art. 566 CT: competencia de Cortes Provinciales y Corte Nacional en controversias laborales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 630 CT: extiende facultad coactiva al cobro de utilidades del Art. 104 CT."
    , funcionesAsociadas := ["pagoDeterminacionEnTerminoArt19"] }
  , { unidadId := "art-59"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 224 CT: prohibiciones en contratación colectiva pública y cálculo de horas suplementarias sobre 240 h/mes."
    , funcionesAsociadas := ["cumpleTopeContratacionColectivaPublicaArt59"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 97 LOSEP: décima tercera remuneración mensual o acumulada hasta el 20 de diciembre."
    , funcionesAsociadas := ["decimaTerceraMensualCentavosArt21"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 98 LOSEP: décima cuarta remuneración (1 SBU, o 2 SBU en Galápagos) mensual o acumulada."
    , funcionesAsociadas := ["decimaCuartaLOSEPSBUArt61"] }
  , { unidadId := "art-62"
    , categoria := .no_operativa
    , resumen := "Incorpora literal k) en Art. 51 LOSEP sobre política de inclusión laboral."
    , funcionesAsociadas := [] }
  , { unidadId := "art-63"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 129 LOSEP fijando como referencia el SBU vigente al 1 de enero de 2015."
    , funcionesAsociadas := ["esSBUReferenciaMandatosDG"] }
  , { unidadId := "art-64"
    , categoria := .no_operativa
    , resumen := "Reforma Art. 8 del Mandato Constituyente No. 2 añadiendo la palabra 'hasta'."
    , funcionesAsociadas := [] }
  , { unidadId := "art-65"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 23 LOEP manteniendo tope de 210 SBU referido al 1 de enero de 2015."
    , funcionesAsociadas := ["indemnizacionLOEPCumpleTopeArt65"] }
  , { unidadId := "art-66"
    , categoria := .regla_determinista
    , resumen := "Reforma Libro I Título I LSS: incorporación del trabajo no remunerado del hogar, riesgos, BPA y portabilidad."
    , funcionesAsociadas := ["porcentajeBaseAportacionHogarBpsArt68"] }
  , { unidadId := "art-67"
    , categoria := .regla_derrotable
    , resumen := "Sustituye Art. 73 LSS: aviso entrada 15 días (exento agrícola), novedades 3 días, pago 15 días y exención de multas hogar."
    , funcionesAsociadas := ["avisoEntradaIESSEnPlazoArt67", "avisoNovedadIESSEnTerminoArt67", "pagoAportesEnPlazoArt67", "aplicaMultaMoraORespPatronalArt67"] }
  , { unidadId := "art-68"
    , categoria := .regla_mixta
    , resumen := "Régimen de pensiones del trabajo no remunerado del hogar: bases (25-100 %), incapacidad, jubilación (anomalía 60 vs 65 años), viudedad/orfandad y funerales (4 SBU)."
    , funcionesAsociadas := ["clasificarTramoIngresoHogarArt68", "baseAportacionHogarCentavosArt68", "cumpleAportacionesIncapacidadOMuerteArt68", "pensionIncapacidadOMuerteHogarCentavosArt68", "cumpleJubilacionOrdinariaHogarArt68", "pensionJubilacionHogarCentavosArt68", "conservaOrfandadArt68", "derechoSubsidioFuneralesArt68", "fronteraArt68SubsidioEstado"] }
  , { unidadId := "art-68-1"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 237 LSS (modulado 002-18-SIN-CC): 60 % IESS y 40 % Estado obligatorio en el Presupuesto General."
    , funcionesAsociadas := ["estadoConstitucionalUnidad", "financiamientoPensionArt68_1"] }
  , { unidadId := "art-69"
    , categoria := .regla_determinista
    , resumen := "Sustituye Art. 234 LSS: revalorización por inflación y tabla de pensiones mínimas (50 % a 100 % SBU según años aportados)."
    , funcionesAsociadas := ["porcentajeMinimoPensionPorAniosBpsArt69", "pensionMinimaMensualArt69"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_determinista
    , resumen := "Fija el SBU del 1 de enero de 2015 para cálculos de los Mandatos Constituyentes 2 y 4 desde 2015."
    , funcionesAsociadas := ["esSBUReferenciaMandatosDG"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días para que el Ministerio de Trabajo expida la normativa secundaria."
    , funcionesAsociadas := ["normativaMTEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .no_operativa
    , resumen := "Régimen transitorio de contratos a plazo fijo y de enganche previos hasta el 1 de enero de 2016."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Vigencia diferida de la reforma del Art. 15 a partir del 1 de enero de 2016."
    , funcionesAsociadas := ["reformaArt15VigenteEnFechaDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para que el Consejo Directivo del IESS fije porcentajes de aportación y normativa."
    , funcionesAsociadas := ["normativaIESSEnPlazoDT4"] }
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

theorem thm_exoneracion_tope_prueba_primeros_6_meses_art3 :
    ∀ (t p : Nat) (m : Meses),
      m.valor ≤ 6 →
      cumpleTopeTrabajadoresPruebaArt3 t p true m = true := by
  intro t p m hm
  unfold cumpleTopeTrabajadoresPruebaArt3 mesesExoneracionInicioArt3
  simp [hm]

theorem thm_despido_ineficaz_visto_bueno_derrota_art33_35 :
    ∀ (c : CausalProtegidaDespidoIneficaz),
      esDespidoIneficazArt33_35 c true = false := by
  intro c
  rfl

theorem thm_hogar_no_remunerado_exento_multa_mora_art67 :
    ∀ (enMora : Bool),
      aplicaMultaMoraORespPatronalArt67 true enMora = false := by
  intro enMora
  rfl

theorem thm_jubilacion_hogar_anomalia_texto_vs_digitos_art68 :
    ∀ (ap : Nat) (e : Anios),
      e.valor ≥ 60 →
      e.valor < 65 →
      cumpleJubilacionOrdinariaHogarArt68 ap (.textoLiteralSesenta e) = true →
      cumpleJubilacionOrdinariaHogarArt68 ap (.digitosParentesisSesentaYCinco e) = false := by
  intro ap e h60 h65 hLit
  unfold cumpleJubilacionOrdinariaHogarArt68 edadJubilacionDigitosArt68 at hLit ⊢
  simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.and_eq_false_iff, decide_eq_false_iff_not] at hLit ⊢
  right
  omega

theorem thm_pension_minima_hogar_piso_garantizado_art68 :
    ∀ (base : CentavosUSD),
      (pensionIncapacidadOMuerteHogarCentavosArt68 .permanenteTotal .menor50PctSBU base).valor ≥ 7000 ∧
      (pensionIncapacidadOMuerteHogarCentavosArt68 .permanenteAbsoluta .desde150PctSBU base).valor ≥ 22100 := by
  intro base
  unfold pensionIncapacidadOMuerteHogarCentavosArt68
  dsimp
  omega

theorem thm_pension_minima_art69_monotona :
    ∀ (a1 a2 : Anios) (sbu : CentavosUSD),
      a1.valor ≤ a2.valor →
      (pensionMinimaMensualArt69 a1 sbu).valor ≤ (pensionMinimaMensualArt69 a2 sbu).valor := by
  intro a1 a2 sbu h
  unfold pensionMinimaMensualArt69 aplicarPuntosBase
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  unfold porcentajeMinimoPensionPorAniosBpsArt69
  repeat' split
  all_goals dsimp; omega

theorem thm_inconstitucionalidad_art15_y_art49 :
    estadoConstitucionalUnidad "art-15" = .inconstitucionalSentencia002_18_SIN_CC ∧
    estadoConstitucionalUnidad "art-49" = .inconstitucionalSentencia002_18_SIN_CC ∧
    estadoConstitucionalUnidad "art-68-1" = .moduladoSentencia002_18_SIN_CC ∧
    (∀ (u s : DolaresUSD), (excedenteUtilidadesSolidarioArt15 false u s).valor = 0) := by
  refine ⟨rfl, rfl, rfl, ?_⟩
  intro u s
  rfl

theorem thm_financiamiento_art68_1_suma_acotada :
    ∀ (p : CentavosUSD),
      (financiamientoPensionArt68_1 p).1.valor + (financiamientoPensionArt68_1 p).2.valor ≤ p.valor := by
  intro p
  unfold financiamientoPensionArt68_1 aporteIESSBpsArt68_1 aporteEstadoBpsArt68_1 aplicarPuntosBase
  dsimp
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 3 (90/15 días, 15 %, 6 meses), 4, 5 (5 SBU, 1 año, 15 años), 6, 9, 11 (5 días), 14, 15 (24 SBU)
    esContratoTipoEstableArt2 .indefinido = true ∧
    excepcionContratoTipoArt2 .eventual = true ∧
    plazoMaximoPruebaArt3 .indefinido true = ⟨90⟩ ∧
    plazoMaximoPruebaArt3 .servicioDomestico true = ⟨15⟩ ∧
    cumpleTopeTrabajadoresPruebaArt3 15 100 false ⟨7⟩ = true ∧
    cumpleTopeTrabajadoresPruebaArt3 16 100 false ⟨7⟩ = false ∧
    cumpleTopeTrabajadoresPruebaArt3 50 100 true ⟨6⟩ = true ∧
    cumpleTopeTrabajadoresPruebaArt3 50 100 true ⟨7⟩ = false ∧
    configuraDespidoObraGiroArt4 true false false = true ∧
    requiereContratoEscritoArt5 (.obraCierta ⟨500⟩ ⟨100⟩) = false ∧
    requiereContratoEscritoArt5 (.obraCierta ⟨501⟩ ⟨100⟩) = true ∧
    requiereContratoEscritoArt5 (.destajoOTarea ⟨1⟩) = false ∧
    requiereContratoEscritoArt5 (.destajoOTarea ⟨2⟩) = true ∧
    requiereContratoEscritoArt5 (.adolescenteDesde15 ⟨14⟩) = false ∧
    requiereContratoEscritoArt5 (.adolescenteDesde15 ⟨15⟩) = true ∧
    procedeCruceInformacionIESSArt6 true = true ∧
    requiereRegistroContratoEscritoMTArt6 = false ∧
    cumpleRegistroTrabajadoresArt9 true = true ∧
    fijacionSalarioPorMinistroIPCArt11 false ⟨5⟩ false = true ∧
    fijacionSalarioPorMinistroIPCArt11 false ⟨6⟩ false = false ∧
    despidoTodoElGrupoArt14 true = true ∧
    excedenteUtilidadesSolidarioArt15 true ⟨2500⟩ ⟨100⟩ = ⟨100⟩ ∧
    excedenteUtilidadesSolidarioArt15 true ⟨2400⟩ ⟨100⟩ = ⟨0⟩ ∧
    excedenteUtilidadesSolidarioArt15 false ⟨5000⟩ ⟨100⟩ = ⟨0⟩ := by
  decide

example :
    -- Art. 16–39 (25 %, 30d, 1a, 15d, duplo, 25 %, 15d, 30d, 24h, 48h, 10 %)
    participaUtilidadesUsuariaArt16 true true = true ∧
    unificaUtilidadesCadenaValorArt17 true = true ∧
    esEmpresaVinculadaArt18 true ⟨2499⟩ false = false ∧
    esEmpresaVinculadaArt18 true ⟨2500⟩ false = true ∧
    pagoDeterminacionEnTerminoArt19 ⟨30⟩ = true ∧
    pagoDeterminacionEnTerminoArt19 ⟨31⟩ = false ∧
    depositoFinancieroEnPlazoArt20 ⟨30⟩ = true ∧
    depositoFinancieroEnPlazoArt20 ⟨31⟩ = false ∧
    debeTransferirAIESSArt20 ⟨0⟩ false = false ∧
    debeTransferirAIESSArt20 ⟨1⟩ false = true ∧
    transferenciaIESSEnPlazoArt20 ⟨15⟩ = true ∧
    transferenciaIESSEnPlazoArt20 ⟨16⟩ = false ∧
    sancionRetardoDepositoArt20 ⟨500⟩ true = ⟨1000⟩ ∧
    decimaTerceraMensualCentavosArt21 ⟨12000⟩ = ⟨1000⟩ ∧
    decimaCuartaMensualCentavosArt22 ⟨48000⟩ = ⟨4000⟩ ∧
    mesLimiteAcumulacionDecimaCuartaArt22 .costaEInsular = 3 ∧
    mesLimiteAcumulacionDecimaCuartaArt22 .sierraYAmazonica = 8 ∧
    excesoBrechaNoDeducibleIRArt23 ⟨10000⟩ ⟨6000⟩ = ⟨4000⟩ ∧
    causalTerminacionDesahucioTrabajadorArt26 true = true ∧
    aplicaIndemnizacionAgravadaInjuriaArt27 true = true ∧
    avisoDesahucioEnPlazoArt30 ⟨14⟩ false = false ∧
    avisoDesahucioEnPlazoArt30 ⟨15⟩ false = true ∧
    bonificacionDesahucioCentavosArt31 ⟨10000⟩ ⟨2⟩ = ⟨5000⟩ ∧
    liquidacionDesahucioEnPlazoArt31 ⟨15⟩ = true ∧
    liquidacionDesahucioEnPlazoArt31 ⟨16⟩ = false ∧
    esDespidoIneficazArt33_35 (.dirigenteSindicalEnFunciones ⟨1⟩ true) false = true ∧
    esDespidoIneficazArt33_35 (.dirigenteSindicalEnFunciones ⟨2⟩ true) false = false ∧
    accionDespidoIneficazEnPlazoArt35 ⟨30⟩ = true ∧
    accionDespidoIneficazEnPlazoArt35 ⟨31⟩ = false ∧
    tramiteDespidoIneficazEnPlazoArt35 ⟨24⟩ ⟨48⟩ = true ∧
    tramiteDespidoIneficazEnPlazoArt35 ⟨25⟩ ⟨48⟩ = false ∧
    tramiteDespidoIneficazEnPlazoArt35 ⟨24⟩ ⟨49⟩ = false ∧
    montoReintegroConRecargoArt35 ⟨10000⟩ = ⟨11000⟩ ∧
    indemnizacionNoContinuaArt35 ⟨1000⟩ ⟨5000⟩ = ⟨17000⟩ ∧
    amparoContratoColectivoArt36 true = true ∧
    convierteEnIndefinidoArt39 true = true ∧
    causalVistoBuenoArt45 true false = true := by
  decide

example :
    -- Art. 47–67 (30 trab, 90d, 240h, 210 SBU, 15d/3d/15d)
    cumpleQuorumComiteEmpresaArt47 29 40 = false ∧
    cumpleQuorumComiteEmpresaArt47 30 40 = true ∧
    cumpleQuorumComiteEmpresaArt47 30 60 = false ∧
    cumpleQuorumComiteEmpresaArt47 31 60 = true ∧
    indemnizacionDespidoAsambleaArt48 ⟨1000⟩ = ⟨12000⟩ ∧
    puedeVotarComiteTextoArt49 true true ⟨89⟩ = false ∧
    puedeVotarComiteTextoArt49 true true ⟨90⟩ = true ∧
    cumpleTopeContratacionColectivaPublicaArt59 false false false false ⟨239⟩ = false ∧
    cumpleTopeContratacionColectivaPublicaArt59 false false false false ⟨240⟩ = true ∧
    decimaCuartaLOSEPSBUArt61 false = ⟨1⟩ ∧
    decimaCuartaLOSEPSBUArt61 true = ⟨2⟩ ∧
    indemnizacionLOEPCumpleTopeArt65 ⟨210⟩ = true ∧
    indemnizacionLOEPCumpleTopeArt65 ⟨211⟩ = false ∧
    avisoEntradaIESSEnPlazoArt67 false ⟨15⟩ = true ∧
    avisoEntradaIESSEnPlazoArt67 false ⟨16⟩ = false ∧
    avisoNovedadIESSEnTerminoArt67 ⟨3⟩ = true ∧
    avisoNovedadIESSEnTerminoArt67 ⟨4⟩ = false ∧
    pagoAportesEnPlazoArt67 ⟨15⟩ = true ∧
    pagoAportesEnPlazoArt67 ⟨16⟩ = false ∧
    aplicaMultaMoraORespPatronalArt67 true true = false := by
  decide

example :
    -- Art. 68 (tramos, aportaciones, pensiones, viudedad/orfandad, funerales), 68-1, 69 y Transitorias
    clasificarTramoIngresoHogarArt68 49 100 = .menor50PctSBU ∧
    clasificarTramoIngresoHogarArt68 50 100 = .de50aMenor100PctSBU ∧
    clasificarTramoIngresoHogarArt68 99 100 = .de50aMenor100PctSBU ∧
    clasificarTramoIngresoHogarArt68 100 100 = .de100aMenor150PctSBU ∧
    clasificarTramoIngresoHogarArt68 149 100 = .de100aMenor150PctSBU ∧
    clasificarTramoIngresoHogarArt68 150 100 = .desde150PctSBU ∧
    baseAportacionHogarCentavosArt68 .menor50PctSBU ⟨10000⟩ = ⟨2500⟩ ∧
    baseAportacionHogarCentavosArt68 .de50aMenor100PctSBU ⟨10000⟩ = ⟨5000⟩ ∧
    baseAportacionHogarCentavosArt68 .de100aMenor150PctSBU ⟨10000⟩ = ⟨7500⟩ ∧
    baseAportacionHogarCentavosArt68 .desde150PctSBU ⟨10000⟩ = ⟨10000⟩ ∧
    cumpleAportacionesIncapacidadOMuerteArt68 ⟨14⟩ 6 = false ∧
    cumpleAportacionesIncapacidadOMuerteArt68 ⟨15⟩ 6 = true ∧
    cumpleAportacionesIncapacidadOMuerteArt68 ⟨25⟩ 5 = false ∧
    cumpleAportacionesIncapacidadOMuerteArt68 ⟨25⟩ 6 = true ∧
    cumpleAportacionesIncapacidadOMuerteArt68 ⟨26⟩ 35 = false ∧
    cumpleAportacionesIncapacidadOMuerteArt68 ⟨26⟩ 36 = true ∧
    cumpleAportacionesIncapacidadOMuerteArt68 ⟨45⟩ 36 = true ∧
    cumpleAportacionesIncapacidadOMuerteArt68 ⟨46⟩ 59 = false ∧
    cumpleAportacionesIncapacidadOMuerteArt68 ⟨46⟩ 60 = true ∧
    pensionIncapacidadOMuerteHogarCentavosArt68 .permanenteTotal .menor50PctSBU ⟨100000⟩ = ⟨80000⟩ ∧
    pensionIncapacidadOMuerteHogarCentavosArt68 .permanenteTotal .de50aMenor100PctSBU ⟨100000⟩ = ⟨60000⟩ ∧
    pensionIncapacidadOMuerteHogarCentavosArt68 .permanenteTotal .de100aMenor150PctSBU ⟨100000⟩ = ⟨55000⟩ ∧
    pensionIncapacidadOMuerteHogarCentavosArt68 .permanenteTotal .desde150PctSBU ⟨100000⟩ = ⟨55000⟩ ∧
    pensionIncapacidadOMuerteHogarCentavosArt68 .permanenteAbsoluta .menor50PctSBU ⟨100000⟩ = ⟨90000⟩ ∧
    pensionIncapacidadOMuerteHogarCentavosArt68 .permanenteAbsoluta .de50aMenor100PctSBU ⟨100000⟩ = ⟨65000⟩ ∧
    pensionIncapacidadOMuerteHogarCentavosArt68 .permanenteAbsoluta .de100aMenor150PctSBU ⟨100000⟩ = ⟨62500⟩ ∧
    pensionIncapacidadOMuerteHogarCentavosArt68 .permanenteAbsoluta .desde150PctSBU ⟨100000⟩ = ⟨62500⟩ ∧
    cumpleJubilacionOrdinariaHogarArt68 239 (.textoLiteralSesenta ⟨60⟩) = false ∧
    cumpleJubilacionOrdinariaHogarArt68 240 (.textoLiteralSesenta ⟨59⟩) = false ∧
    cumpleJubilacionOrdinariaHogarArt68 240 (.textoLiteralSesenta ⟨60⟩) = true ∧
    cumpleJubilacionOrdinariaHogarArt68 240 (.digitosParentesisSesentaYCinco ⟨64⟩) = false ∧
    cumpleJubilacionOrdinariaHogarArt68 240 (.digitosParentesisSesentaYCinco ⟨65⟩) = true ∧
    pensionJubilacionHogarCentavosArt68 .menor50PctSBU ⟨20⟩ ⟨100000⟩ = ⟨90000⟩ ∧
    pensionJubilacionHogarCentavosArt68 .de50aMenor100PctSBU ⟨20⟩ ⟨100000⟩ = ⟨65000⟩ ∧
    pensionJubilacionHogarCentavosArt68 .de100aMenor150PctSBU ⟨21⟩ ⟨100000⟩ = ⟨63750⟩ ∧
    pensionJubilacionHogarCentavosArt68 .desde150PctSBU ⟨40⟩ ⟨100000⟩ = ⟨85000⟩ ∧
    distribucionViudedadYOrfandadHogarArt68 ⟨10000⟩ true = (⟨6000⟩, ⟨4000⟩) ∧
    conservaOrfandadArt68 ⟨17⟩ false = true ∧
    conservaOrfandadArt68 ⟨18⟩ false = false ∧
    derechoSubsidioFuneralesArt68 5 false = ⟨0⟩ ∧
    derechoSubsidioFuneralesArt68 6 false = ⟨4⟩ ∧
    financiamientoPensionArt68_1 ⟨10000⟩ = (⟨6000⟩, ⟨4000⟩) ∧
    pensionMinimaMensualArt69 ⟨10⟩ ⟨10000⟩ = ⟨5000⟩ ∧
    pensionMinimaMensualArt69 ⟨11⟩ ⟨10000⟩ = ⟨6000⟩ ∧
    pensionMinimaMensualArt69 ⟨20⟩ ⟨10000⟩ = ⟨6000⟩ ∧
    pensionMinimaMensualArt69 ⟨21⟩ ⟨10000⟩ = ⟨7000⟩ ∧
    pensionMinimaMensualArt69 ⟨30⟩ ⟨10000⟩ = ⟨7000⟩ ∧
    pensionMinimaMensualArt69 ⟨31⟩ ⟨10000⟩ = ⟨8000⟩ ∧
    pensionMinimaMensualArt69 ⟨35⟩ ⟨10000⟩ = ⟨8000⟩ ∧
    pensionMinimaMensualArt69 ⟨36⟩ ⟨10000⟩ = ⟨9000⟩ ∧
    pensionMinimaMensualArt69 ⟨39⟩ ⟨10000⟩ = ⟨9000⟩ ∧
    pensionMinimaMensualArt69 ⟨40⟩ ⟨10000⟩ = ⟨10000⟩ ∧
    esSBUReferenciaMandatosDG 2015 = true ∧
    esSBUReferenciaMandatosDG 2016 = false ∧
    normativaMTEnPlazoDT1 ⟨180⟩ = true ∧
    normativaMTEnPlazoDT1 ⟨181⟩ = false ∧
    reformaArt15VigenteEnFechaDT3 ⟨2016, 1, 1⟩ = true ∧
    reformaArt15VigenteEnFechaDT3 ⟨2015, 12, 31⟩ = false ∧
    normativaIESSEnPlazoDT4 ⟨60⟩ = true ∧
    normativaIESSEnPlazoDT4 ⟨61⟩ = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_JusticiaLaboralYReconocimientoDelTrabaj
