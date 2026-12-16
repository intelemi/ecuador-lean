import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque01

Formalización granular integral de las 105 unidades del Bloque01 del
**Código del Trabajo del Ecuador** (`codigo-del-trabajo`, Arts. 2–95,
excluyendo el núcleo artesanal `art-1`, `art-47`, `art-55`, `art-69`):
- Principios fundamentales, definición y clasificación del contrato individual (Arts. 2–13)
- Estabilidad indefinida, período de prueba (90d / 15d / 15 % / 6m), teletrabajo (12h/24h),
  obra o servicio dentro del giro, eventuales (180d/365d, 35 %), ocasionales (30d, 35 %),
  temporada, contratos escritos y empleo juvenil (18–29 años, 2 SBU, 20 %, 12m) (Arts. 14–34-4)
- Capacidad (15 años), solidaridad patronal, obligaciones del empleador (comedores, escuelas,
  comisariato, permisos, becarios, discapacidad 4 %, mayores de 40 años, multas) y prohibiciones
  (Arts. 35–46-1; Arts. 24–30 derogados y Art. 46-1 inconstitucional por 99-22-IN/26)
- Jornada reducida/irregular/nocturna (19h–06h, +25 %), descansos (48h), feriados y traslados,
  vacaciones (1/24, recargo 100 %, acumulación 3 años) y garantías de la remuneración
  (crédito privilegiado, triple recargo trimestral, inembargabilidad maternal 2+6 sem) (Arts. 47-1–95).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-del-trabajo"
def codigoPadre : String := "CodigoTrabajo"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11"
  , "art-12", "art-13", "art-14", "art-15", "art-16", "art-16-innum-1", "art-16-1", "art-17", "art-18", "art-19"
  , "art-20", "art-21", "art-22", "art-23", "art-23-1", "art-24", "art-25", "art-26", "art-27", "art-28"
  , "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-34-1", "art-34-2", "art-34-3", "art-34-4"
  , "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-42-1", "art-42-2"
  , "art-42-3", "art-42-4", "art-43", "art-44", "art-45", "art-46", "art-46-1", "art-47-1", "art-47-2", "art-48"
  , "art-49", "art-50", "art-51", "art-52", "art-53", "art-54", "art-56", "art-57", "art-58", "art-59"
  , "art-60", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-70"
  , "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80"
  , "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90"
  , "art-91", "art-92", "art-93", "art-94", "art-95"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

structure ElementosContratoIndividualArt8 where
  serviciosLicitosYPersonales : Bool
  bajoDependencia : Bool
  remuneracionFijada : Bool
  deriving DecidableEq, Repr, BEq

inductive CategoriaTrabajadorArt9 where
  | empleado
  | obrero
  deriving DecidableEq, Repr, BEq

inductive TipoEmpleadorPublicoArt10 where
  | estadoOGADEnObraPublica
  | estadoEnIndustriaExplotablePorParticulares
  | ferrocarrilesOBomberosRespectoObreros
  | servidorPublicoNoObrero
  deriving DecidableEq, Repr, BEq

inductive FormaCelebracionArt11 where
  | expresoEscrito
  | expresoVerbal
  | tacito
  deriving DecidableEq, Repr, BEq

inductive ModalidadDuracionArt11 where
  | tiempoIndefinido
  | deTemporada
  | eventual
  | ocasional
  deriving DecidableEq, Repr, BEq

inductive TipoExpresionContratoArt12 where
  | expresoEscrito
  | expresoVerbal
  | tacito
  deriving DecidableEq, Repr, BEq

inductive ModalidadRemuneracionArt13 where
  | aSueldo
  | aJornal
  | enParticipacion
  | mixto
  deriving DecidableEq, Repr, BEq

inductive ExcepcionEstabilidadArt14 where
  | contratoIndefinidoTipico
  | obraCiertaNoHabitual
  | eventualOcasionalOTemporada
  | aprendizaje
  | otraDeterminadaPorLey
  deriving DecidableEq, Repr, BEq

inductive ModalidadObraArt16 where
  | obraCierta
  | porTarea
  | aDestajo
  deriving DecidableEq, Repr, BEq

inductive FormaTeletrabajoArt16Innum1 where
  | autonomo
  | movil
  | parcial
  | ocasional
  deriving DecidableEq, Repr, BEq

inductive EstadoLlamadoObraGiroArt16_1 where
  | contratadoEnNuevaObra
  | sinPlazaDisponibleSigueEnLista
  | noLlamadoPeseAExistirPlaza
  | trabajadorNoAcudeALlamado
  deriving DecidableEq, Repr, BEq

structure ClausulasContratoEscritoArt21 where
  claseTrabajo : Bool
  maneraEjecucion : Bool
  cuantiaYFormaPago : Bool
  tiempoDuracion : Bool
  lugarEjecucion : Bool
  declaracionSanciones : Bool
  deriving DecidableEq, Repr, BEq

inductive CriterioDivergenciaArt39 where
  | remuneracionYObraUltimoMes
  | costumbreLocalidad
  deriving DecidableEq, Repr, BEq

inductive CausalTrabajoFinSemanaArt52 where
  | graveDanoOFuerzaMayor
  | laborContinuaNecesidadPublicaOTecnica
  deriving DecidableEq, Repr, BEq

inductive FeriadoNacionalArt65 where
  | unoEnero
  | viernesSanto
  | unoMayo
  | veinticuatroMayo
  | diezAgosto
  | nueveOctubre
  | dosNoviembre
  | tresNoviembre
  | veinticincoDiciembre
  | lunesCarnaval
  | martesCarnaval
  deriving DecidableEq, Repr, BEq

inductive DiaSemanaArt65 where
  | lunes
  | martes
  | miercoles
  | jueves
  | viernes
  | sabado
  | domingo
  deriving DecidableEq, Repr, BEq

inductive TipoEstipendioArt80 where
  | salarioObrero
  | sueldoEmpleado
  deriving DecidableEq, Repr, BEq

structure ComponentesIngresoArt95 where
  sueldoOSalarioBaseCentavos : Nat
  horasExtrasYSuplementariasCentavos : Nat
  comisionesYDestajoNormalCentavos : Nat
  aporteIESSAsumidoEmpleadorCentavos : Nat
  utilidadesLegalesCentavos : Nat
  fondoReservaMensualCentavos : Nat
  decimoterceraYDecimocuartaCentavos : Nat
  viaticosOcasionalesCentavos : Nat
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 3 CT: libertad de trabajo; nadie puede ser obligado a trabajar gratis o sin contrato,
    salvo ley o casos de urgencia extraordinaria / necesidad de inmediato auxilio. -/
def trabajoExigibleArt3
    (impuestoPorLey urgenciaOInmediatoAuxilio existeContratoYRemuneracion : Bool) : Bool :=
  impuestoPorLey || urgenciaOInmediatoAuxilio || existeContratoYRemuneracion

def trabajoGratuitoPermitidoArt3 (urgenciaOInmediatoAuxilio : Bool) : Bool :=
  urgenciaOInmediatoAuxilio

/-- Art. 4 CT: irrenunciabilidad de los derechos del trabajador; nulidad de estipulación contraria. -/
def estipulacionRenunciaValidaArt4 (renunciaDerechosTrabajador : Bool) : Bool :=
  !renunciaDerechosTrabajador

/-- Art. 5 CT: obligación de funcionarios judiciales y administrativos de proteger derechos laborales. -/
def obligacionProteccionOportunaArt5 (esFuncionarioJudicialOAdmin : Bool) : Bool :=
  esFuncionarioJudicialOAdmin

/-- Art. 6 CT: aplicación supletoria del Código Civil y del COGEP en lo no previsto expresamente. -/
def aplicaSupletoriedadCCoCOGEPArt6 (previstoExpresamenteEnCT : Bool) : Bool :=
  !previstoExpresamenteEnCT

/-- Art. 7 CT: principio in dubio pro operario en caso de duda sobre alcance normativo o contractual. -/
def aplicarSentidoMasFavorableArt7 (existeDudaSobreAlcance : Bool) : Bool :=
  existeDudaSobreAlcance

/-- Art. 8 CT: verificación de los elementos constitutivos del contrato individual de trabajo. -/
def esContratoIndividualTrabajoArt8 (e : ElementosContratoIndividualArt8) : Bool :=
  e.serviciosLicitosYPersonales && e.bajoDependencia && e.remuneracionFijada

/-- Art. 9 CT: calidad de trabajador (empleado u obrero) obligado a prestar servicio o ejecutar obra. -/
def esTrabajadorValidoArt9 (_cat : CategoriaTrabajadorArt9) (seObligaServicioOObra : Bool) : Bool :=
  seObligaServicioOObra

/-- Art. 10 CT: calidad de empleador de entidades públicas respecto de obreros de obra pública,
    mantenimiento, industrias explotables por particulares, Ferrocarriles y bomberos. -/
def esEmpleadorCodigoTrabajoArt10 (t : TipoEmpleadorPublicoArt10) : Bool :=
  match t with
  | .servidorPublicoNoObrero => false
  | _ => true

/-- Art. 11 CT: clasificación legal válida de formas de celebración y duración del contrato. -/
def esModalidadLegalContratoArt11
    (_f : FormaCelebracionArt11) (_m : ModalidadDuracionArt11) : Bool :=
  true

/-- Art. 12 CT: determinación de contrato expreso (escrito/verbal) o tácito. -/
def clasificarExpresionContratoArt12 (acuerdoExpreso esEscrito : Bool) : TipoExpresionContratoArt12 :=
  if acuerdoExpreso then
    if esEscrito then .expresoEscrito else .expresoVerbal
  else .tacito

/-- Art. 13 CT: remuneración mixta (fijo más participación en producto del negocio). -/
def clasificarRemuneracionArt13
    (baseTiempo tieneFijo participaUtilidades participaProducto : Bool) : ModalidadRemuneracionArt13 :=
  if tieneFijo && participaProducto then .mixto
  else if participaUtilidades then .enParticipacion
  else if baseTiempo then .aSueldo
  else .aJornal

/-- Art. 14 CT: contrato a tiempo indefinido como regla general de estabilidad y sus excepciones. -/
def sujetoAEstabilidadIndefinidaArt14 (ex : ExcepcionEstabilidadArt14) : Bool :=
  match ex with
  | .contratoIndefinidoTipico => true
  | _ => false

/-- Art. 15 CT: período de prueba máximo `90` días (`15` días en servicio doméstico/hogar), único
    entre las mismas partes, tope `15 %` (`1500` bps) de la nómina con exoneración de `6` meses
    por inicio, ampliación o diversificación. -/
def maxDiasPruebaGeneralArt15 : Nat := 90
def maxDiasPruebaDomesticoArt15 : Nat := 15
def cupoMaxPruebaBpsArt15 : Nat := 1500
def mesesExoneracionCupoPruebaArt15 : Nat := 6

def periodoPruebaValidoArt15
    (esServicioDomestico primerPeriodoEntrePartes : Bool) (dias : Dias) : Bool :=
  let tope := if esServicioDomestico then maxDiasPruebaDomesticoArt15 else maxDiasPruebaGeneralArt15
  primerPeriodoEntrePartes && decide (dias.valor ≤ tope)

def cupoSimultaneoPruebaValidoArt15
    (totalTrabajadores enPrueba : Nat) (enInicioOAmpliacion : Bool) (mesesActividad : Meses) : Bool :=
  if enInicioOAmpliacion && mesesActividad.valor ≤ mesesExoneracionCupoPruebaArt15 then true
  else decide (enPrueba * 10000 ≤ totalTrabajadores * cupoMaxPruebaBpsArt15)

/-- Art. 16 CT: contratos por obra cierta, por tarea y a destajo frente al factor tiempo. -/
def consideraTiempoEjecucionArt16 (m : ModalidadObraArt16) : Bool :=
  match m with
  | .obraCierta => false
  | .porTarea => true
  | .aDestajo => false

/-- Art. 16 innumerado 1 CT: teletrabajo, exclusión de sitios habilitados por el empleador y
    derecho a desconexión de al menos `12` horas continuas en un período de `24` horas. -/
def minHorasDesconexionArt16Innum1 : Nat := 12
def periodoDesconexionHorasArt16Innum1 : Nat := 24

def esTeletrabajoValidoArt16Innum1
    (_forma : FormaTeletrabajoArt16Innum1) (lugarHabilitadoPorEmpleador : Bool) : Bool :=
  !lugarHabilitadoPorEmpleador

def cumpleDesconexionArt16Innum1
    (horasDesconexionContinuas : Horas) (periodoTotalHoras : Horas) (enDescansoOFeriado : Bool) : Bool :=
  !enDescansoOFeriado &&
  decide (periodoTotalHoras.valor == periodoDesconexionHorasArt16Innum1) &&
  decide (horasDesconexionContinuas.valor ≥ minHorasDesconexionArt16Innum1)

/-- Art. 16.1 CT: contrato por obra o servicio dentro del giro del negocio y consecuencias del llamado. -/
def configuraDespidoObraGiroArt16_1 (est : EstadoLlamadoObraGiroArt16_1) : Bool :=
  match est with
  | .noLlamadoPeseAExistirPlaza => true
  | _ => false

/-- Art. 17 CT: contratos eventuales (máx. `180` días en `365` días; >`2` períodos anuales pasa a
    temporada), ocasionales (máx. `30` días en `1` año) e incremento del `35 %` (`3500` bps). -/
def maxDiasEventualArt17 : Nat := 180
def ventanaEventualDiasArt17 : Nat := 365
def maxPeriodosAnualesSinTemporadaArt17 : Nat := 2
def maxDiasOcasionalAnioArt17 : Nat := 30
def incrementoHoraEventualOcasionalBpsArt17 : Nat := 3500

def contratoEventualValidoArt17
    (diasEnVentana : Dias) (ventanaDias : Dias) (periodosAnualesRepetidos : Nat) : Bool :=
  decide (ventanaDias.valor ≤ ventanaEventualDiasArt17) &&
  decide (diasEnVentana.valor ≤ maxDiasEventualArt17) &&
  decide (periodosAnualesRepetidos ≤ maxPeriodosAnualesSinTemporadaArt17)

def contratoOcasionalValidoArt17 (diasEnAnio : Dias) : Bool :=
  decide (diasEnAnio.valor ≤ maxDiasOcasionalAnioArt17)

def recargoEventualOOcasionalBpsArt17 (esEventualOOcasional : Bool) : PuntosBase :=
  if esEventualOOcasional then ⟨incrementoHoraEventualOcasionalBpsArt17⟩ else ⟨0⟩

/-- Art. 18 CT: contrato escrito en instrumento público o privado, libro especial y copia. -/
def contratoEscritoFormalmenteValidoArt18 (instrumentoPublicoOPrivado constaEnLibroEspecial : Bool) : Bool :=
  instrumentoPublicoOPrivado && constaEnLibroEspecial

/-- Art. 19 CT: contratos que obligatoriamente se celebran por escrito (obra cierta > `5` SBU,
    destajo/tarea > `1` año, período prueba, grupo/equipo, eventual/ocasional/temporada,
    aprendizaje, adolescentes `15`+ años, técnicos/profesión). -/
def umbralSBUObraCiertaEscritoArt19 : Nat := 5
def umbralAniosDestajoEscritoArt19 : Nat := 1
def edadMinAdolescenteContratoArt19 : Nat := 15

def requiereContratoEscritoArt19
    (esTecnicoOProfesion : Bool)
    (valorManoObraSBU : SBU)
    (duracionDestajoAnios : Anios)
    (tienePruebaOEquipoOEventualOAprendizaje : Bool)
    (edadTrabajador : Anios) : Bool :=
  esTecnicoOProfesion ||
  decide (valorManoObraSBU.cantidad > umbralSBUObraCiertaEscritoArt19) ||
  decide (duracionDestajoAnios.valor > umbralAniosDestajoEscritoArt19) ||
  tienePruebaOEquipoOEventualOAprendizaje ||
  decide (edadTrabajador.valor ≥ edadMinAdolescenteContratoArt19 && edadTrabajador.valor < 18)

/-- Art. 20 CT: no registro en Ministerio, cruce con IESS y presunción de relación laboral de adolescentes. -/
def presumeRelacionLaboralAdolescenteArt20 (seBeneficiaTrabajoAdolescente : Bool) : Bool :=
  seBeneficiaTrabajoAdolescente

/-- Art. 21 CT: seis cláusulas mínimas obligatorias del contrato escrito y exención de tasas/impuestos. -/
def contratoEscritoCompletoYExentoArt21
    (c : ClausulasContratoEscritoArt21) (cobradoImpuestoOTasa : Bool) : Bool :=
  c.claseTrabajo && c.maneraEjecucion && c.cuantiaYFormaPago &&
  c.tiempoDuracion && c.lugarEjecucion && c.declaracionSanciones && !cobradoImpuestoOTasa

/-- Art. 22 CT: contratos tácitos producen los mismos efectos que los expresos. -/
def efectosContratoTacitoEquivalentesArt22 (esRelacionTacita : Bool) : Bool :=
  esRelacionTacita

/-- Art. 23 CT: subordinación del contrato individual a forma y condiciones del contrato colectivo vigente. -/
def contratoIndividualConformeColectivoArt23
    (existeContratoColectivo respetaCondicionesColectivo : Bool) : Bool :=
  !existeContratoColectivo || respetaCondicionesColectivo

/-- Art. 23.1 CT: potestad regulatoria ministerial sobre relaciones especiales no reguladas en el Código. -/
def puedeMinisterioRegularRelacionEspecialArt23_1
    (reguladaEnCodigoTrabajo conformeConstitucion : Bool) : Bool :=
  !reguladaEnCodigoTrabajo && conformeConstitucion

/-- Art. 31 CT: trabajo en común a un grupo: representación requiere consentimiento y derecho proporcional al separarse. -/
def jefeGrupoEsRepresentanteArt31 (_designadoPorEmpleador consentimientoTrabajadores : Bool) : Bool :=
  consentimientoTrabajadores

def derechoParteProporcionalGrupoArt31 (separadoAntesTerminacion : Bool) : Bool :=
  separadoAntesTerminacion

/-- Art. 32 CT: contrato de equipo: despido de un miembro equivale al de todo el grupo salvo causal disciplinaria. -/
def despidoEquipoAfectaATodoGrupoArt32 (existeCausalDisciplinariaOInjurias : Bool) : Bool :=
  !existeCausalDisciplinariaOInjurias

/-- Art. 33 CT: jefe de equipo requiere autorización especial para cobrar y repartir la remuneración común. -/
def jefeEquipoPuedeCobrarYRepartirArt33 (esJefeReconocido tieneAutorizacionEspecial : Bool) : Bool :=
  esJefeReconocido && tieneAutorizacionEspecial

/-- Art. 34 CT: sustitución en equipo previa aceptación patronal; auxiliares del empleador no son miembros. -/
def esMiembroEquipoSustitutoArt34 (esAuxiliarEmpleador aceptadoPorEmpleador : Bool) : Bool :=
  !esAuxiliarEmpleador && aceptadoPorEmpleador

/-- Art. 34.1 CT: contrato de trabajo juvenil entre `18` y `29` años de edad. -/
def edadMinimaJuvenilArt34_1 : Nat := 18
def edadMaximaJuvenilArt34_1 : Nat := 29

def elegibleContratoJuvenilArt34_1 (edad : Anios) : Bool :=
  decide (edad.valor ≥ edadMinimaJuvenilArt34_1 && edad.valor ≤ edadMaximaJuvenilArt34_1)

/-- Art. 34.2 CT: contratación juvenil siempre implica aumento de trabajadores estables (no sustitución). -/
def contratacionJuvenilAumentaNominaEstableArt34_2 (establesAntes establesDespues : Nat) : Bool :=
  decide (establesDespues > establesAntes)

/-- Art. 34.3 CT: Estado cubre aporte patronal hasta `2` SBU por `1` año si contratos juveniles ≤ `20 %` (`2000` bps). -/
def topeSBUAporteEstatalJuvenilArt34_3 : Nat := 2
def duracionAniosAporteEstatalJuvenilArt34_3 : Nat := 1
def cupoMaxNominaJuvenilEstatalBpsArt34_3 : Nat := 2000

def estadoCubreAporteJuvenilArt34_3
    (remuneracionSBU : SBU) (anioContrato : Anios) (totalEstables contratosJuveniles : Nat) : Bool :=
  decide (remuneracionSBU.cantidad ≤ topeSBUAporteEstatalJuvenilArt34_3) &&
  decide (anioContrato.valor ≤ duracionAniosAporteEstatalJuvenilArt34_3) &&
  decide (contratosJuveniles * 10000 ≤ totalEstables * cupoMaxNominaJuvenilEstatalBpsArt34_3)

/-- Art. 34.4 CT: contrato juvenil por escrito y cobertura estatal condicionada a estabilidad mínima de `12` meses. -/
def minMesesEstabilidadJuvenilArt34_4 : Nat := 12

def coberturaEstatalJuvenilConsolidadaArt34_4
    (celebradoPorEscrito registroActualizado : Bool) (mesesEstabilidad : Meses) : Bool :=
  celebradoPorEscrito && registroActualizado &&
  decide (mesesEstabilidad.valor ≥ minMesesEstabilidadJuvenilArt34_4)

/-- Art. 35 CT: capacidad civil general y capacidad legal directa desde los `15` años sin autorización. -/
def edadMinimaCapacidadDirectaArt35 : Nat := 15

def tieneCapacidadContratarTrabajoArt35 (edad : Anios) (tieneCapacidadCivil : Bool) : Bool :=
  decide (edad.valor ≥ edadMinimaCapacidadDirectaArt35) &&
  (decide (edad.valor < 18) || tieneCapacidadCivil)

/-- Art. 36 CT: solidaridad del representante patronal, exceptuando sector público y empresas públicas. -/
def representanteSolidariamenteResponsableArt36 (esEntidadPublicaOEP : Bool) : Bool :=
  !esEntidadPublicaOEP

/-- Art. 37 CT: sujeción imperativa de los contratos al Código del Trabajo aun contra pacto en contrario. -/
def clausulaContraCodigoTrabajoNulaArt37 (contravieneCodigo : Bool) : Bool :=
  contravieneCodigo

/-- Art. 38 CT: responsabilidad patronal por riesgos del trabajo salvo beneficio concedido por el IESS. -/
def empleadorDebeIndemnizarRiesgoArt38 (cubiertoPorIESS : Bool) : Bool :=
  !cubiertoPorIESS

/-- Art. 39 CT: resolución de divergencia sobre remuneración o labor (último mes o costumbre local). -/
def criterioDivergenciaAplicableArt39 (existeDatoUltimoMes : Bool) : CriterioDivergenciaArt39 :=
  if existeDatoUltimoMes then .remuneracionYObraUltimoMes else .costumbreLocalidad

/-- Art. 40 CT: solo el trabajador puede alegar motivos de nulidad o falta de contrato escrito. -/
def legitimadoAlegarNulidadContratoArt40 (esTrabajador : Bool) : Bool :=
  esTrabajador

/-- Art. 41 CT: solidaridad de dos o más empleadores interesados como condueños, socios o copartícipes. -/
def aplicaSolidaridadCoparticipesArt41 (numEmpleadores : Nat) : Bool :=
  decide (numEmpleadores ≥ 2)

/-- Art. 42 CT: obligaciones del empleador y sus umbrales legales cuantificables. -/
def minTrabajadoresComedorArt42 : Nat := 50
def minDistanciaKmCentroArt42 : Nat := 2
def minNinosEscuelaArt42 : Nat := 20
def minTrabajadoresComisariatoArt42 : Nat := 10
def minMultaComisariatoUSDArt42 : Nat := 4
def maxMultaComisariatoUSDArt42 : Nat := 20
def maxHorasPermisoSufragioArt42 : Nat := 4
def porcentajeEnfermedadSinIESSBpsArt42 : Nat := 5000
def maxMesesEnfermedadSinIESSArt42 : Nat := 2
def minTrabajadoresTrabSocialArt42 : Nat := 100
def umbralTrabSocialAdicionalArt42 : Nat := 300
def maxMesesBecaRemuneradaArt42 : Nat := 6
def minAniosActividadBecaArt42 : Nat := 5
def minAniosEmpresaBecaArt42 : Nat := 2
def minTrabajadoresEmpresaBecaArt42 : Nat := 15
def maxBecariosBpsArt42 : Nat := 200
def maxHorasPermisoEstudiosArt42 : Nat := 3
def diasLicenciaFallecimientoArt42 : Nat := 3
def maxDiasAvisoEntradaIESSArt42 : Nat := 15
def maxDiasPagoMultaPlanillasArt42 : Nat := 10
def minTrabajadoresCuotaDiscapacidadArt42 : Nat := 25
def cuotaDiscapacidadAnio5BpsArt42 : Nat := 400

def requiereComedorYComisariatoArt42
    (trabajadores : Nat) (distanciaKm : Nat) (ninosEscolares : Nat) : Bool × Bool × Bool :=
  let comedor := decide (trabajadores ≥ minTrabajadoresComedorArt42 && distanciaKm > minDistanciaKmCentroArt42)
  let escuela := decide (distanciaKm > minDistanciaKmCentroArt42 && ninosEscolares ≥ minNinosEscuelaArt42)
  let comisariato := decide (trabajadores ≥ minTrabajadoresComisariatoArt42)
  (comedor, escuela, comisariato)

def multaComisariatoValidaArt42 (multaUSD : DolaresUSD) : Bool :=
  decide (multaUSD.valor ≥ minMultaComisariatoUSDArt42 && multaUSD.valor ≤ maxMultaComisariatoUSDArt42)

def requiereTrabajadorSocialArt42 (trabajadores : Nat) : Nat :=
  if trabajadores < minTrabajadoresTrabSocialArt42 then 0
  else if trabajadores < umbralTrabSocialAdicionalArt42 then 1
  else 2

def cumpleBecaYPermisosArt42
    (horasSufragio : Horas) (mesesBecaPagada : Meses) (aniosLaborales aniosEmpresa : Anios)
    (trabajadores becarios : Nat) (horasEstudio : Horas) (diasDuelo : Dias)
    (diasAvisoIESS diasMultaPlanilla : Dias) : Bool :=
  decide (horasSufragio.valor ≤ maxHorasPermisoSufragioArt42) &&
  decide (mesesBecaPagada.valor ≤ maxMesesBecaRemuneradaArt42) &&
  decide (aniosLaborales.valor > minAniosActividadBecaArt42) &&
  decide (aniosEmpresa.valor ≥ minAniosEmpresaBecaArt42) &&
  decide (trabajadores ≥ minTrabajadoresEmpresaBecaArt42) &&
  decide (becarios * 10000 ≤ trabajadores * maxBecariosBpsArt42) &&
  decide (horasEstudio.valor ≤ maxHorasPermisoEstudiosArt42) &&
  decide (diasDuelo.valor == diasLicenciaFallecimientoArt42) &&
  decide (diasAvisoIESS.valor ≤ maxDiasAvisoEntradaIESSArt42) &&
  decide (diasMultaPlanilla.valor ≤ maxDiasPagoMultaPlanillasArt42)

def cumpleEnfermedadSinIESSYDiscapacidadArt42
    (mesesEnfermedad : Meses) (bpsPagado : PuntosBase) (trabajadores conDiscapacidad : Nat) : Bool :=
  decide (mesesEnfermedad.valor ≤ maxMesesEnfermedadSinIESSArt42) &&
  decide (bpsPagado.valor ≥ porcentajeEnfermedadSinIESSBpsArt42) &&
  (trabajadores < minTrabajadoresCuotaDiscapacidadArt42 ||
   decide (conDiscapacidad * 10000 ≥ trabajadores * cuotaDiscapacidadAnio5BpsArt42))

/-- Art. 42.1 CT: prohibición de preguntas o requisitos discriminatorios ajenos a competencias del puesto. -/
def procesoSeleccionValidoArt42_1
    (soloCompetenciasYCapacidades hacePreguntasDiscriminatorias : Bool) : Bool :=
  soloCompetenciasYCapacidades && !hacePreguntasDiscriminatorias

/-- Art. 42.2 CT: capacitación obligatoria mínima de `10` horas en nómina y notificación al ente rector. -/
def minHorasCapacitacionArt42_2 : Nat := 10

def capacitacionNominaValidaArt42_2 (horas : Horas) (notificadoEnteRector : Bool) : Bool :=
  notificadoEnteRector && decide (horas.valor ≥ minHorasCapacitacionArt42_2)

/-- Art. 42.3 CT: inclusión laboral de personas mayores de `40` años (`1` si `25` trabajadores; mínimo `4 %` si `> 25`). -/
def edadUmbralProteccionArt42_3 : Nat := 40
def umbralTrabajadoresBaseArt42_3 : Nat := 25
def cuotaMinMayores40BpsArt42_3 : Nat := 400

def cumpleInclusionMayores40Art42_3
    (edadConsiderada : Anios) (totalTrabajadores trabajadoresMayores40 : Nat) : Bool :=
  decide (edadConsiderada.valor > edadUmbralProteccionArt42_3) &&
  (if totalTrabajadores < umbralTrabajadoresBaseArt42_3 then true
   else if totalTrabajadores == umbralTrabajadoresBaseArt42_3 then decide (trabajadoresMayores40 ≥ 1)
   else decide (trabajadoresMayores40 * 10000 ≥ totalTrabajadores * cuotaMinMayores40BpsArt42_3))

/-- Art. 42.4 CT: multa diaria de `10` a `20` dólares por incumplimiento del Art. 42.3. -/
def minMultaDiariaMayores40USDArt42_4 : Nat := 10
def maxMultaDiariaMayores40USDArt42_4 : Nat := 20

def multaIncumplimientoMayores40ValidaArt42_4 (multaDiariaUSD : DolaresUSD) : Bool :=
  decide (multaDiariaUSD.valor ≥ minMultaDiariaMayores40USDArt42_4 &&
          multaDiariaUSD.valor ≤ maxMultaDiariaMayores40USDArt42_4)

/-- Art. 43 CT: servicio militar obligatorio: retorno en `30` días, sueldo mes 1 `100 %`, mes 2 `50 %`,
    mes 3 `25 %`, y sanción de `30` a `90` días de prisión o multa. -/
def plazoPresentacionLicenciamientoDiasArt43 : Nat := 30
def bpsMes1ServicioMilitarArt43 : Nat := 10000
def bpsMes2ServicioMilitarArt43 : Nat := 5000
def bpsMes3ServicioMilitarArt43 : Nat := 2500
def minPrisionIncumplimientoDiasArt43 : Nat := 30
def maxPrisionIncumplimientoDiasArt43 : Nat := 90

def reintegroServicioMilitarEnPlazoArt43 (diasDesdeLicenciamiento : Dias) : Bool :=
  decide (diasDesdeLicenciamiento.valor ≤ plazoPresentacionLicenciamientoDiasArt43)

def porcentajeSueldoServicioMilitarBpsArt43 (numeroMesAusencia : Nat) : PuntosBase :=
  if numeroMesAusencia == 1 then ⟨bpsMes1ServicioMilitarArt43⟩
  else if numeroMesAusencia == 2 then ⟨bpsMes2ServicioMilitarArt43⟩
  else if numeroMesAusencia == 3 then ⟨bpsMes3ServicioMilitarArt43⟩
  else ⟨0⟩

def prisionServicioMilitarValidaArt43 (diasPrision : Dias) : Bool :=
  decide (diasPrision.valor ≥ minPrisionIncumplimientoDiasArt43 &&
          diasPrision.valor ≤ maxPrisionIncumplimientoDiasArt43)

/-- Art. 44 CT: prohibiciones al empleador, incluyendo límite de retención del `10 %` (`1000` bps) por multas. -/
def maxRetencionMultasBpsArt44 : Nat := 1000

def sancionYRetencionEmpleadorValidaArt44
    (previstaEnReglamentoAprobado : Bool) (retencionBps : PuntosBase) (suspensionDisciplinaria : Bool) : Bool :=
  previstaEnReglamentoAprobado &&
  !suspensionDisciplinaria &&
  decide (retencionBps.valor ≤ maxRetencionMultasBpsArt44)

/-- Art. 45 CT: obligaciones del trabajador (diligencia, conservación salvo uso/fuerza mayor, siniestro). -/
def deterioroImputableATrabajadorArt45 (usoNormal casoFortuitoOFuerzaMayor malaCalidad : Bool) : Bool :=
  !(usoNormal || casoFortuitoOFuerzaMayor || malaCalidad)

/-- Art. 46 CT: prohibiciones al trabajador y derecho a respuesta motivada ante presunta discriminación etaria. -/
def conductaTrabajadorPermitidaArt46
    (abandonoSinCausa embriaguezOEstupefacientes acosoLaboral : Bool) (suspensionEsHuelga : Bool) : Bool :=
  !abandonoSinCausa && !embriaguezOEstupefacientes && !acosoLaboral && suspensionEsHuelga

/-- Art. 47.1 CT: reducción emergente de jornada hasta `6` meses renovables `1` vez por `6` meses más,
    mínimo `30` horas semanales, y aportes IESS/indemnizaciones sobre `8` horas diarias. -/
def maxMesesPeriodoReduccionArt47_1 : Nat := 6
def maxRenovacionesReduccionArt47_1 : Nat := 1
def minHorasSemanalesReducidasArt47_1 : Nat := 30
def horasBaseAporteEIndemnizacionArt47_1 : Nat := 8

def reduccionJornadaValidaArt47_1
    (acuerdoYAutorizacion : Bool) (horasSemanales : Horas) (mesesPeriodo renovaciones : Nat)
    (horasBaseAporte : Horas) (pagaHorasReducidasAntesDividendos : Bool) : Bool :=
  acuerdoYAutorizacion &&
  pagaHorasReducidasAntesDividendos &&
  decide (horasSemanales.valor ≥ minHorasSemanalesReducidasArt47_1) &&
  decide (mesesPeriodo ≤ maxMesesPeriodoReduccionArt47_1) &&
  decide (renovaciones ≤ maxRenovacionesReduccionArt47_1) &&
  decide (horasBaseAporte.valor ≥ horasBaseAporteEIndemnizacionArt47_1)

/-- Art. 47.2 CT: jornada irregular escrita hasta `40` horas semanales y `10` horas al día en `5` días. -/
def maxHorasSemanalesIrregularArt47_2 : Nat := 40
def maxHorasDiariasIrregularArt47_2 : Nat := 10
def diasLaborablesIrregularArt47_2 : Nat := 5

def jornadaIrregularValidaArt47_2
    (pactoEscrito : Bool) (horasDia horasSemana : Horas) (diasSemana : Nat) : Bool :=
  pactoEscrito &&
  decide (horasDia.valor ≤ maxHorasDiariasIrregularArt47_2) &&
  decide (horasSemana.valor ≤ maxHorasSemanalesIrregularArt47_2) &&
  decide (diasSemana ≤ diasLaborablesIrregularArt47_2)

/-- Art. 48 CT: jornada máxima de adolescentes: `6` horas diarias y máximo `5` días a la semana. -/
def maxHorasDiariasAdolescenteArt48 : Nat := 6
def maxDiasSemanaAdolescenteArt48 : Nat := 5

def jornadaAdolescenteValidaArt48 (horasDia : Horas) (diasSemana : Nat) : Bool :=
  decide (horasDia.valor ≤ maxHorasDiariasAdolescenteArt48) &&
  decide (diasSemana ≤ maxDiasSemanaAdolescenteArt48)

/-- Art. 49 CT: jornada nocturna entre `19`h00 y `06`h00 con recargo del `25 %` (`2500` bps). -/
def horaInicioNocturnaArt49 : Nat := 19
def horaFinNocturnaArt49 : Nat := 6
def recargoNocturnoBpsArt49 : Nat := 2500

def esHoraNocturnaArt49 (hora24 : Nat) : Bool :=
  decide (hora24 ≥ horaInicioNocturnaArt49 || hora24 < horaFinNocturnaArt49)

def recargoJornadaNocturnaBpsArt49 (esNocturna : Bool) : PuntosBase :=
  if esNocturna then ⟨recargoNocturnoBpsArt49⟩ else ⟨0⟩

/-- Art. 50 CT: máximo `5` jornadas (`40` horas semanales) y descanso forzoso sábado y domingo. -/
def maxJornadasSemanaArt50 : Nat := 5
def maxHorasSemanaArt50 : Nat := 40

def semanaLaboralValidaArt50 (jornadas : Nat) (horas : Horas) (tieneDescansoCompensatorio : Bool) : Bool :=
  decide (jornadas ≤ maxJornadasSemanaArt50) &&
  decide (horas.valor ≤ maxHorasSemanaArt50) &&
  tieneDescansoCompensatorio

/-- Art. 51 CT: descanso semanal mínimo de `48` horas consecutivas. -/
def minHorasDescansoSemanalArt51 : Nat := 48

def descansoSemanalValidoArt51 (horasConsecutivas : Horas) : Bool :=
  decide (horasConsecutivas.valor ≥ minHorasDescansoSemanalArt51)

/-- Art. 52 CT: trabajo excepcional en sábados y domingos; aviso dentro de `24` horas en emergencia. -/
def plazoAvisoEmergenciaHorasArt52 : Nat := 24

def trabajoFinSemanaValidoArt52 (c : CausalTrabajoFinSemanaArt52) (horasAvisoInspector : Horas) : Bool :=
  match c with
  | .graveDanoOFuerzaMayor => decide (horasAvisoInspector.valor ≤ plazoAvisoEmergenciaHorasArt52)
  | .laborContinuaNecesidadPublicaOTecnica => true

/-- Art. 53 CT: pago del descanso semanal forzoso equivalente a `2` días de remuneración íntegra. -/
def diasPagoDescansoSemanalArt53 : Nat := 2

def remuneracionDescansoSemanalArt53 (jornalDiarioCentavos : CentavosUSD) : CentavosUSD :=
  ⟨jornalDiarioCentavos.valor * diasPagoDescansoSemanalArt53⟩

/-- Art. 54 CT: faltas injustificadas: media jornada -> pago `6` días; jornada completa -> pago `5` días. -/
def diasPagoFaltaMediaJornadaArt54 : Nat := 6
def diasPagoFaltaCompletaArt54 : Nat := 5
def diasPagoSemanaCompletaArt54 : Nat := 7

def diasPagadosPorFaltasArt54 (faltaInjustificadaMediasJornadas : Nat) (causaJustificada : Bool) : Nat :=
  if causaJustificada || faltaInjustificadaMediasJornadas == 0 then diasPagoSemanaCompletaArt54
  else if faltaInjustificadaMediasJornadas == 1 then diasPagoFaltaMediaJornadaArt54
  else diasPagoFaltaCompletaArt54

/-- Art. 56 CT: prohibición de estipular mayor duración diaria salvo caso del Art. 52.1. -/
def aumentoJornadaDiariaPermitidoArt56 (esCasoEmergenciaArt52_1 dioAvisoEnPlazo : Bool) : Bool :=
  esCasoEmergenciaArt52_1 && dioAvisoEnPlazo

/-- Art. 57 CT: división de jornada ordinaria con reposo entre `30` minutos y `2` horas (`120` min) tras `4` horas. -/
def minReposoMinutosArt57 : Nat := 30
def maxReposoMinutosArt57 : Nat := 120
def horasPrimerBloqueArt57 : Nat := 4

def divisionJornadaValidaArt57 (acuerdoPartes : Bool) (horasPrimerBloque : Horas) (reposoMinutos : Nat) : Bool :=
  acuerdoPartes &&
  decide (horasPrimerBloque.valor == horasPrimerBloqueArt57) &&
  decide (reposoMinutos ≥ minReposoMinutosArt57 && reposoMinutos ≤ maxReposoMinutosArt57)

/-- Art. 58 CT: exclusión de trabajo suplementario para funciones de confianza, agentes sin horario y guardianes residentes. -/
def excluidoTrabajoSuplementarioConfianzaArt58
    (esFuncionConfianzaODireccion cumpleRequisitosLegales : Bool) : Bool :=
  esFuncionConfianzaODireccion && cumpleRequisitosLegales

/-- Art. 59 CT: pérdida proporcional si falta sin justa causa dentro de las `8` horas ordinarias. -/
def horasJornadaOrdinariaArt59 : Nat := 8

def descuentoProporcionalInasistenciaValidoArt59 (horasLaboradas : Horas) (tieneJustaCausa : Bool) : Bool :=
  tieneJustaCausa || decide (horasLaboradas.valor ≥ horasJornadaOrdinariaArt59)

/-- Art. 60 CT: recuperación de tiempo perdido aumentando hasta `3` horas diarias previa autorización del inspector. -/
def maxHorasRecuperacionDiaArt60 : Nat := 3

def recuperacionTiempoPerdidoValidaArt60
    (autorizadoInspector mantuvoEnLocalSinRecargo : Bool) (horasAdicionalesDia : Horas) : Bool :=
  autorizadoInspector && !mantuvoEnLocalSinRecargo &&
  decide (horasAdicionalesDia.valor ≤ maxHorasRecuperacionDiaArt60)

/-- Art. 61 CT: cómputo efectivo de `8` horas mientras el trabajador está a disposición del empleador. -/
def horasComputoEfectivoArt61 : Nat := 8

def tiempoTrabajoEfectivoValidoArt61 (aDisposicionCumpliendoOrdenes : Bool) (horas : Horas) : Bool :=
  aDisposicionCumpliendoOrdenes && decide (horas.valor ≤ horasComputoEfectivoArt61)

/-- Art. 62 CT: prohibición de exigir trabajo en días y horas de descanso obligatorio salvo Art. 52. -/
def laborEnDescansoPermitidaArt62 (excepcionArt52 : Bool) : Bool :=
  excepcionArt52

/-- Art. 63 CT: exhibición de horario y pago de horas de espera si falta aviso desde la víspera en turnos continuos. -/
def generaPagoHorasEsperaArt63 (esTurnoContinuo avisoDesdeVispera : Bool) : Bool :=
  esTurnoContinuo && !avisoDesdeVispera

/-- Art. 64 CT: reglamento interno requiere aprobación; revisión procede si solicitan más del `50 %` (`5000` bps). -/
def umbralSolicitudRevisionReglamentoBpsArt64 : Nat := 5000

def reglamentoSurtEfectoPerjudicialArt64 (aprobadoPorDireccionRegional : Bool) : Bool :=
  aprobadoPorDireccionRegional

def procedeRevisionReglamentoPorTrabajadoresArt64 (totalTrabajadores solicitantes : Nat) : Bool :=
  decide (solicitantes * 10000 > totalTrabajadores * umbralSolicitudRevisionReglamentoBpsArt64)

/-- Art. 65 CT: traslado de feriados obligatorios (excepto `1` enero, `25` diciembre y martes de carnaval). -/
def diaTrasladoFeriadoArt65 (f : FeriadoNacionalArt65) (diaCae : DiaSemanaArt65) : DiaSemanaArt65 :=
  match f with
  | .unoEnero => diaCae
  | .veinticincoDiciembre => diaCae
  | .martesCarnaval => diaCae
  | _ =>
    match diaCae with
    | .martes => .lunes
    | .miercoles => .viernes
    | .jueves => .viernes
    | .sabado => .viernes
    | .domingo => .lunes
    | _ => diaCae

/-- Art. 66 CT: pago íntegro de jornada en feriados que no coincidan con descanso semanal. -/
def feriadoGeneraPagoJornadaArt66 (coincideConDescansoSemanal : Bool) : Bool :=
  !coincideConDescansoSemanal

/-- Art. 67 CT: licenciamiento por fiesta no oficial obliga a pagar salvo convenio expreso de suspensión. -/
def debePagarFiestaNoOficialArt67 (huboLicenciamiento convenioExpresoSuspension : Bool) : Bool :=
  huboLicenciamiento && !convenioExpresoSuspension

/-- Art. 68 CT: prohibición de trabajo público por cuenta propia en descanso obligatorio salvo excepciones. -/
def trabajoCuentaPropiaDescansoPermitidoArt68 (esExcepcionArt52OBotica : Bool) : Bool :=
  esExcepcionArt52OBotica

/-- Art. 70 CT: el empleador elige entre días adicionales de vacaciones o pago en dinero. -/
def eligeModalidadAdicionalVacacionesArt70 (esEmpleador : Bool) : Bool :=
  esEmpleador

/-- Art. 71 CT: liquidación de vacaciones igual a la veinticuatroava (`1/24`) parte de lo percibido en el año. -/
def divisorLiquidacionVacacionesArt71 : Nat := 24

def liquidacionVacacionesAnualesCentavosArt71 (percibidoAnualCentavos : CentavosUSD) : CentavosUSD :=
  ⟨percibidoAnualCentavos.valor / divisorLiquidacionVacacionesArt71⟩

/-- Art. 72 CT: vacaciones irrenunciables y no compensables en dinero salvo Art. 74. -/
def compensacionVacacionesPermitidaArt72 (casoExcepcionalArt74 : Bool) : Bool :=
  casoExcepcionalArt74

/-- Art. 73 CT: aviso de período de vacaciones con `3` meses de anticipación a falta de señalamiento contractual. -/
def mesesAnticipacionAvisoVacacionesArt73 : Nat := 3

def avisoVacacionesValidoArt73 (constaEnContrato : Bool) (mesesAnticipacion : Meses) : Bool :=
  constaEnContrato || decide (mesesAnticipacion.valor ≥ mesesAnticipacionAvisoVacacionesArt73)

/-- Art. 74 CT: negativa patronal en labores técnicas/confianza genera `100 %` (`10000` bps) de recargo si sale sin gozar. -/
def recargoVacacionesNegadasBpsArt74 : Nat := 10000

def pagoVacacionesNegadasSalidaCentavosArt74 (valorBaseCentavos : CentavosUSD) (negadasPorEmpleador : Bool) : CentavosUSD :=
  if negadasPorEmpleador then
    ⟨valorBaseCentavos.valor + (valorBaseCentavos.valor * recargoVacacionesNegadasBpsArt74) / 10000⟩
  else valorBaseCentavos

/-- Art. 75 CT: acumulación voluntaria por el trabajador hasta por `3` años consecutivos (goce en `4`to). -/
def maxAniosAcumulacionTrabajadorArt75 : Nat := 3

def acumulacionVacacionesValidaArt75 (aniosAcumulados : Anios) : Bool :=
  decide (aniosAcumulados.valor ≤ maxAniosAcumulacionTrabajadorArt75)

/-- Art. 76 CT: vacaciones no gozadas sin negativa patronal se liquidan sin recargo. -/
def liquidacionNoGozadasSinRecargoArt76 (percibidoAnualCentavos : CentavosUSD) : CentavosUSD :=
  liquidacionVacacionesAnualesCentavosArt71 percibidoAnualCentavos

/-- Art. 77 CT: trabajador que maneja fondos mantiene responsabilidad solidaria si su reemplazo es aceptado. -/
def subsisteResponsabilidadSolidariaVacacionesArt77 (empleadorAceptoReemplazo : Bool) : Bool :=
  empleadorAceptoReemplazo

/-- Art. 79 CT: igualdad de remuneración por trabajo de igual valor y prohibición de discriminación. -/
def remuneracionSinDiscriminacionValidaArt79
    (trabajoIgualValor igualRemuneracion existeMotivoDiscriminatorio : Bool) : Bool :=
  !existeMotivoDiscriminatorio && (!trabajoIgualValor || igualRemuneracion)

/-- Art. 80 CT: distinción entre salario (obrero) y sueldo (empleado). -/
def tipoEstipendioCorrespondienteArt80 (cat : CategoriaTrabajadorArt9) : TipoEstipendioArt80 :=
  match cat with
  | .obrero => .salarioObrero
  | .empleado => .sueldoEmpleado

/-- Art. 81 CT: salario básico mínimo legal fijado por CNTS o Ministerio. -/
def salarioCumpleBasicoLegalArt81 (salarioBaseCentavos minimoLegalCentavos : CentavosUSD) : Bool :=
  decide (salarioBaseCentavos.valor ≥ minimoLegalCentavos.valor)

/-- Art. 82 CT: remuneración proporcional en jornadas parciales permanentes, salvo beneficios indivisibles. -/
def remuneracionJornadaParcialMinimaArt82
    (salarioCompletoCentavos : CentavosUSD) (horasPactadas horasCompletas : Nat) (esBeneficioIndivisible : Bool) : CentavosUSD :=
  if esBeneficioIndivisible || horasCompletas == 0 then salarioCompletoCentavos
  else ⟨(salarioCompletoCentavos.valor * horasPactadas) / horasCompletas⟩

/-- Art. 83 CT: plazo máximo de pago de salarios (`7` días / 1 semana) y sueldos (`1` mes). -/
def maxDiasPagoSalarioArt83 : Nat := 7
def maxMesesPagoSueldoArt83 : Nat := 1

def plazoPagoRemuneracionValidoArt83
    (tipo : TipoEstipendioArt80) (diasDesdePeriodo : Dias) (mesesDesdePeriodo : Meses) : Bool :=
  match tipo with
  | .salarioObrero => decide (diasDesdePeriodo.valor ≤ maxDiasPagoSalarioArt83)
  | .sueldoEmpleado => decide (mesesDesdePeriodo.valor ≤ maxMesesPagoSueldoArt83)

/-- Art. 84 CT: trabajo por tarea u obra por partes da derecho a recepción y abono semanal. -/
def derechoAbonoSemanalObraPartesArt84 (obraEntregablePorPartes : Bool) : Bool :=
  obraEntregablePorPartes

/-- Art. 85 CT: obra indivisible exige anticipo de al menos la tercera parte (`1/3`) del precio total. -/
def divisorAnticipoObraCompletaArt85 : Nat := 3

def anticipoObraCompletaValidoArt85 (precioTotalCentavos anticipoCentavos : CentavosUSD) : Bool :=
  decide (anticipoCentavos.valor * divisorAnticipoObraCompletaArt85 ≥ precioTotalCentavos.valor)

/-- Art. 86 CT: pago directo al trabajador o persona designada en el lugar de trabajo, salvo convenio escrito. -/
def pagoDirectoYLugarValidoArt86
    (aTrabajadorODesignado enLugarTrabajo convenioEscritoOtroLugar : Bool) : Bool :=
  aTrabajadorODesignado && (enLugarTrabajo || convenioEscritoOtroLugar)

/-- Art. 87 CT: pago en moneda de curso legal; prohibidos vales/pagarés/cupones; cheque/giro solo si autorizado. -/
def medioPagoRemuneracionValidoArt87
    (monedaCursoLegal esChequeOGiroAutorizado esValeOPagare : Bool) : Bool :=
  !esValeOPagare && (monedaCursoLegal || esChequeOGiroAutorizado)

/-- Art. 88 CT: crédito laboral privilegiado de primera clase, preferente aun frente a créditos hipotecarios. -/
def prevaleceSobreCreditoHipotecarioArt88 (esCreditoLaboralAdeudado : Bool) : Bool :=
  esCreditoLaboralAdeudado

/-- Art. 89 CT: acción de colusión dentro de `30` días, sin abandono ≥ `30` días, y multa del `20 %` (`2000` bps). -/
def plazoAccionColusionDiasArt89 : Nat := 30
def multaColusionRechazadaBpsArt89 : Nat := 2000

def retencionColusionVigenteArt89 (diasDesdeRetencion diasInactividadActor : Dias) : Bool :=
  decide (diasDesdeRetencion.valor ≤ plazoAccionColusionDiasArt89) &&
  decide (diasInactividadActor.valor < plazoAccionColusionDiasArt89)

def multaColusionRechazadaCentavosArt89 (dinerosRetenidosCentavos : CentavosUSD) : CentavosUSD :=
  ⟨(dinerosRetenidosCentavos.valor * multaColusionRechazadaBpsArt89) / 10000⟩

/-- Art. 90 CT: retención máxima del `10 %` (`1000` bps) por anticipos o artículos de la empresa; prohibida por deudas ajenas. -/
def maxRetencionAnticiposBpsArt90 : Nat := 1000

def retencionRemuneracionValidaArt90
    (remuneracionCentavos retencionCentavos : CentavosUSD) (porDeudaTerceroSinResponsabilidadLegal : Bool) : Bool :=
  !porDeudaTerceroSinResponsabilidadLegal &&
  decide (retencionCentavos.valor * 10000 ≤ remuneracionCentavos.valor * maxRetencionAnticiposBpsArt90)

/-- Art. 91 CT: inembargabilidad de la remuneración salvo para el pago de pensiones alimenticias. -/
def embargoRemuneracionPermitidoArt91 (esPorPensionesAlimenticias : Bool) : Bool :=
  esPorPensionesAlimenticias

/-- Art. 92 CT: protección absoluta contra retención o embargo `2` semanas antes y `6` semanas después del parto. -/
def semanasProteccionPrepartoArt92 : Nat := 2
def semanasProteccionPostpartoArt92 : Nat := 6

def retencionOEmbargoMaternidadPermitidoArt92 (semanasAntesParto semanasDespuesParto : Nat) : Bool :=
  decide (semanasAntesParto > semanasProteccionPrepartoArt92) &&
  decide (semanasDespuesParto > semanasProteccionPostpartoArt92)

/-- Art. 93 CT: pago íntegro en feriados; destajo promedia los `5` días anteriores. -/
def diasPromedioDestajoFeriadoArt93 : Nat := 5

def pagoFeriadoDestajoCentavosArt93 (totalCincoDiasAnterioresCentavos : CentavosUSD) : CentavosUSD :=
  ⟨totalCincoDiasAnterioresCentavos.valor / diasPromedioDestajoFeriadoArt93⟩

/-- Art. 94 CT: condena judicial al triple (`× 3`) del último trimestre (`3` meses) adeudado; mora en mínimo
    con `5` días para desvirtuar/pagar, luego `100 %` (`10000` bps) de recargo pagadero en `3` días. -/
def factorTripleMoraArt94 : Nat := 3
def terminoDesvirtuarMinimoDiasArt94 : Nat := 5
def recargoSalarioMinimoBpsArt94 : Nat := 10000
def terminoMandamientoMinimoDiasArt94 : Nat := 3

def condenaTripleUltimoTrimestreCentavosArt94 (adeudadoUltimoTrimestreCentavos : CentavosUSD) : CentavosUSD :=
  ⟨adeudadoUltimoTrimestreCentavos.valor * factorTripleMoraArt94⟩

def sancionIncumplimientoMinimoCentavosArt94
    (diferenciaAdeudadaCentavos : CentavosUSD) (diasRespuesta : Dias) (regularizoEnTermino : Bool) : CentavosUSD :=
  if regularizoEnTermino && diasRespuesta.valor ≤ terminoDesvirtuarMinimoDiasArt94 then ⟨0⟩
  else ⟨(diferenciaAdeudadaCentavos.valor * recargoSalarioMinimoBpsArt94) / 10000⟩

def depositoMandamientoEnTerminoArt94 (diasDesdeMandamiento : Dias) : Bool :=
  decide (diasDesdeMandamiento.valor ≤ terminoMandamientoMinimoDiasArt94)

/-- Art. 95 CT: cálculo de remuneración indemnizable excluyendo utilidades, fondo de reserva mensual,
    decimotercera/decimocuarta y viáticos ocasionales. -/
def remuneracionIndemnizableCentavosArt95 (c : ComponentesIngresoArt95) : CentavosUSD :=
  ⟨c.sueldoOSalarioBaseCentavos +
   c.horasExtrasYSuplementariasCentavos +
   c.comisionesYDestajoNormalCentavos +
   c.aporteIESSAsumidoEmpleadorCentavos⟩

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque01 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .no_operativa, resumen := "Principio programático del trabajo como derecho y deber social.", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .regla_derrotable, resumen := "Libertad de trabajo y prohibición de trabajo gratuito salvo urgencia o auxilio.", funcionesAsociadas := ["trabajoExigibleArt3", "trabajoGratuitoPermitidoArt3"] }
  , { unidadId := "art-4", categoria := .regla_determinista, resumen := "Irrenunciabilidad de derechos laborales y nulidad de renuncia.", funcionesAsociadas := ["estipulacionRenunciaValidaArt4"] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Deber de funcionarios judiciales y administrativos de garantizar derechos laborales.", funcionesAsociadas := ["obligacionProteccionOportunaArt5"] }
  , { unidadId := "art-6", categoria := .regla_derrotable, resumen := "Supletoriedad del Código Civil y COGEP en lo no previsto expresamente.", funcionesAsociadas := ["aplicaSupletoriedadCCoCOGEPArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Principio in dubio pro operario en caso de duda sobre el alcance de las normas.", funcionesAsociadas := ["aplicarSentidoMasFavorableArt7"] }
  , { unidadId := "art-8", categoria := .definicion, resumen := "Definición de contrato individual de trabajo (servicios lícitos, dependencia, remuneración).", funcionesAsociadas := ["ElementosContratoIndividualArt8", "esContratoIndividualTrabajoArt8"] }
  , { unidadId := "art-9", categoria := .definicion, resumen := "Definición de trabajador (empleado u obrero).", funcionesAsociadas := ["CategoriaTrabajadorArt9", "esTrabajadorValidoArt9"] }
  , { unidadId := "art-10", categoria := .definicion, resumen := "Definición de empresario o empleador, incluido el sector público respecto de obreros.", funcionesAsociadas := ["TipoEmpleadorPublicoArt10", "esEmpleadorCodigoTrabajoArt10"] }
  , { unidadId := "art-11", categoria := .definicion, resumen := "Clasificación general de los contratos individuales de trabajo.", funcionesAsociadas := ["FormaCelebracionArt11", "ModalidadDuracionArt11", "esModalidadLegalContratoArt11"] }
  , { unidadId := "art-12", categoria := .definicion, resumen := "Contrato expreso (escrito o verbal) y contrato tácito.", funcionesAsociadas := ["TipoExpresionContratoArt12", "clasificarExpresionContratoArt12"] }
  , { unidadId := "art-13", categoria := .definicion, resumen := "Contratos a sueldo, a jornal, en participación y con remuneración mixta.", funcionesAsociadas := ["ModalidadRemuneracionArt13", "clasificarRemuneracionArt13"] }
  , { unidadId := "art-14", categoria := .regla_derrotable, resumen := "Estabilidad del contrato indefinido y excepciones legales taxativas.", funcionesAsociadas := ["ExcepcionEstabilidadArt14", "sujetoAEstabilidadIndefinidaArt14"] }
  , { unidadId := "art-15", categoria := .regla_mixta, resumen := "Período de prueba (90 días, 15 doméstico), tope 15 % y exoneración de 6 meses.", funcionesAsociadas := ["maxDiasPruebaGeneralArt15", "maxDiasPruebaDomesticoArt15", "cupoMaxPruebaBpsArt15", "mesesExoneracionCupoPruebaArt15", "periodoPruebaValidoArt15", "cupoSimultaneoPruebaValidoArt15"] }
  , { unidadId := "art-16", categoria := .definicion, resumen := "Definición de contrato por obra cierta, por tarea y a destajo.", funcionesAsociadas := ["ModalidadObraArt16", "consideraTiempoEjecucionArt16"] }
  , { unidadId := "art-16-innum-1", categoria := .regla_mixta, resumen := "Teletrabajo (autónomo, móvil, parcial, ocasional) y desconexión mínima 12h/24h.", funcionesAsociadas := ["minHorasDesconexionArt16Innum1", "periodoDesconexionHorasArt16Innum1", "esTeletrabajoValidoArt16Innum1", "cumpleDesconexionArt16Innum1"] }
  , { unidadId := "art-16-1", categoria := .regla_derrotable, resumen := "Contratos por obra o servicio dentro del giro del negocio y obligación de recontratación.", funcionesAsociadas := ["EstadoLlamadoObraGiroArt16_1", "configuraDespidoObraGiroArt16_1"] }
  , { unidadId := "art-17", categoria := .regla_mixta, resumen := "Contratos eventuales (180d/365d, >2 períodos), ocasionales (30d), temporada e incremento 35 %.", funcionesAsociadas := ["maxDiasEventualArt17", "ventanaEventualDiasArt17", "maxPeriodosAnualesSinTemporadaArt17", "maxDiasOcasionalAnioArt17", "incrementoHoraEventualOcasionalBpsArt17", "contratoEventualValidoArt17", "contratoOcasionalValidoArt17", "recargoEventualOOcasionalBpsArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Formalización del contrato escrito por instrumento público o privado y libro especial.", funcionesAsociadas := ["contratoEscritoFormalmenteValidoArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Contratos que deben celebrarse obligatoriamente por escrito (>5 SBU, >1 año, prueba, etc.).", funcionesAsociadas := ["umbralSBUObraCiertaEscritoArt19", "umbralAniosDestajoEscritoArt19", "edadMinAdolescenteContratoArt19", "requiereContratoEscritoArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Cruce IESS, eliminación de registro escrito y presunción laboral para adolescentes.", funcionesAsociadas := ["presumeRelacionLaboralAdolescenteArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Cláusulas obligatorias mínimas del contrato escrito y exención tributaria.", funcionesAsociadas := ["ClausulasContratoEscritoArt21", "contratoEscritoCompletoYExentoArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Condiciones legales, colectivas y de costumbre en contratos tácitos.", funcionesAsociadas := ["efectosContratoTacitoEquivalentesArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Subordinación de contratos individuales a los contratos colectivos vigentes.", funcionesAsociadas := ["contratoIndividualConformeColectivoArt23"] }
  , { unidadId := "art-23-1", categoria := .regla_determinista, resumen := "Facultad ministerial para regular relaciones laborales especiales no reguladas.", funcionesAsociadas := ["puedeMinisterioRegularRelacionEspecialArt23_1"] }
  , { unidadId := "art-24", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-25", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-26", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-27", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-28", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Trabajo en común a un grupo: representación consensuada y liquidación proporcional.", funcionesAsociadas := ["jefeGrupoEsRepresentanteArt31", "derechoParteProporcionalGrupoArt31"] }
  , { unidadId := "art-32", categoria := .regla_derrotable, resumen := "Contrato de equipo: despido individual equivale al de todo el grupo salvo causal grave.", funcionesAsociadas := ["despidoEquipoAfectaATodoGrupoArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Jefe del equipo como gestor y autorización especial para cobro y reparto.", funcionesAsociadas := ["jefeEquipoPuedeCobrarYRepartirArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Sustitución en el equipo y exclusión de auxiliares puestos por el empleador.", funcionesAsociadas := ["esMiembroEquipoSustitutoArt34"] }
  , { unidadId := "art-34-1", categoria := .regla_determinista, resumen := "Contrato de trabajo juvenil para personas entre 18 y 29 años.", funcionesAsociadas := ["edadMinimaJuvenilArt34_1", "edadMaximaJuvenilArt34_1", "elegibleContratoJuvenilArt34_1"] }
  , { unidadId := "art-34-2", categoria := .regla_determinista, resumen := "Prohibición de sustitución de estables mediante contratación juvenil.", funcionesAsociadas := ["contratacionJuvenilAumentaNominaEstableArt34_2"] }
  , { unidadId := "art-34-3", categoria := .regla_mixta, resumen := "Cobertura estatal del aporte patronal juvenil hasta 2 SBU por 1 año y tope 20 %.", funcionesAsociadas := ["topeSBUAporteEstatalJuvenilArt34_3", "duracionAniosAporteEstatalJuvenilArt34_3", "cupoMaxNominaJuvenilEstatalBpsArt34_3", "estadoCubreAporteJuvenilArt34_3"] }
  , { unidadId := "art-34-4", categoria := .regla_determinista, resumen := "Formalidad escrita y estabilidad mínima de 12 meses para aporte estatal juvenil.", funcionesAsociadas := ["minMesesEstabilidadJuvenilArt34_4", "coberturaEstatalJuvenilConsolidadaArt34_4"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Capacidad civil para contratar y capacidad directa de adolescentes desde 15 años.", funcionesAsociadas := ["edadMinimaCapacidadDirectaArt35", "tieneCapacidadContratarTrabajoArt35"] }
  , { unidadId := "art-36", categoria := .regla_derrotable, resumen := "Solidaridad de representantes del empleador con excepción del sector y empresas públicas.", funcionesAsociadas := ["representanteSolidariamenteResponsableArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Imperatividad del Código del Trabajo frente a pactos contrarios.", funcionesAsociadas := ["clausulaContraCodigoTrabajoNulaArt37"] }
  , { unidadId := "art-38", categoria := .regla_derrotable, resumen := "Riesgos del trabajo a cargo del empleador salvo cobertura del IESS.", funcionesAsociadas := ["empleadorDebeIndemnizarRiesgoArt38"] }
  , { unidadId := "art-39", categoria := .regla_derrotable, resumen := "Resolución de divergencias contractuales por último mes o costumbre local.", funcionesAsociadas := ["CriterioDivergenciaArt39", "criterioDivergenciaAplicableArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Legitimación exclusiva del trabajador para alegar nulidad o falta de contrato escrito.", funcionesAsociadas := ["legitimadoAlegarNulidadContratoArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Responsabilidad solidaria de condueños, socios o copartícipes empleadores.", funcionesAsociadas := ["aplicaSolidaridadCoparticipesArt41"] }
  , { unidadId := "art-42", categoria := .regla_mixta, resumen := "Obligaciones del empleador (comedores, escuelas, comisariato, trabajador social, becas, IESS, discapacidad 4 %).", funcionesAsociadas := ["requiereComedorYComisariatoArt42", "multaComisariatoValidaArt42", "requiereTrabajadorSocialArt42", "cumpleBecaYPermisosArt42", "cumpleEnfermedadSinIESSYDiscapacidadArt42"] }
  , { unidadId := "art-42-1", categoria := .regla_determinista, resumen := "Prohibición de requisitos o preguntas discriminatorias en procesos de selección.", funcionesAsociadas := ["procesoSeleccionValidoArt42_1"] }
  , { unidadId := "art-42-2", categoria := .regla_determinista, resumen := "Capacitación laboral mínima de 10 horas y notificación al ente rector.", funcionesAsociadas := ["minHorasCapacitacionArt42_2", "capacitacionNominaValidaArt42_2"] }
  , { unidadId := "art-42-3", categoria := .regla_determinista, resumen := "Cuota de inclusión de personas mayores de 40 años (1 en 25; mínimo 4 % en >25).", funcionesAsociadas := ["edadUmbralProteccionArt42_3", "umbralTrabajadoresBaseArt42_3", "cuotaMinMayores40BpsArt42_3", "cumpleInclusionMayores40Art42_3"] }
  , { unidadId := "art-42-4", categoria := .regla_determinista, resumen := "Multa diaria de 10 a 20 dólares por incumplir cuota de mayores de 40 años.", funcionesAsociadas := ["minMultaDiariaMayores40USDArt42_4", "maxMultaDiariaMayores40USDArt42_4", "multaIncumplimientoMayores40ValidaArt42_4"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Servicio militar obligatorio: 30 días de reintegro, sueldo 100 %/50 %/25 % y sanción 30–90 días.", funcionesAsociadas := ["reintegroServicioMilitarEnPlazoArt43", "porcentajeSueldoServicioMilitarBpsArt43", "prisionServicioMilitarValidaArt43"] }
  , { unidadId := "art-44", categoria := .regla_derrotable, resumen := "Prohibiciones al empleador y tope de 10 % de retención por multas reglamentarias.", funcionesAsociadas := ["maxRetencionMultasBpsArt44", "sancionYRetencionEmpleadorValidaArt44"] }
  , { unidadId := "art-45", categoria := .regla_derrotable, resumen := "Obligaciones del trabajador y exención de responsabilidad por deterioro normal o fuerza mayor.", funcionesAsociadas := ["deterioroImputableATrabajadorArt45"] }
  , { unidadId := "art-46", categoria := .regla_derrotable, resumen := "Prohibiciones al trabajador y derecho a respuesta motivada en selección por edad.", funcionesAsociadas := ["conductaTrabajadorPermitidaArt46"] }
  , { unidadId := "art-46-1", categoria := .no_operativa, resumen := "Artículo declarado inconstitucional sin efecto vigente (Sentencia 99-22-IN/26).", funcionesAsociadas := [] }
  , { unidadId := "art-47-1", categoria := .regla_mixta, resumen := "Reducción excepcional de jornada (6m+6m, mín. 30h, base 8h y límite de dividendos).", funcionesAsociadas := ["reduccionJornadaValidaArt47_1"] }
  , { unidadId := "art-47-2", categoria := .regla_derrotable, resumen := "Jornada irregular escrita hasta 10h/día y 40h/semana en 5 días.", funcionesAsociadas := ["jornadaIrregularValidaArt47_2"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Jornada máxima para adolescentes de 6 horas diarias y 5 días semanales.", funcionesAsociadas := ["maxHorasDiariasAdolescenteArt48", "maxDiasSemanaAdolescenteArt48", "jornadaAdolescenteValidaArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Jornada nocturna entre 19h00 y 06h00 con recargo del 25 %.", funcionesAsociadas := ["horaInicioNocturnaArt49", "horaFinNocturnaArt49", "recargoNocturnoBpsArt49", "esHoraNocturnaArt49", "recargoJornadaNocturnaBpsArt49"] }
  , { unidadId := "art-50", categoria := .regla_derrotable, resumen := "Límite de 5 jornadas y 40 horas semanales con descanso en sábado y domingo.", funcionesAsociadas := ["maxJornadasSemanaArt50", "maxHorasSemanaArt50", "semanaLaboralValidaArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Descanso semanal mínimo de 48 horas consecutivas.", funcionesAsociadas := ["minHorasDescansoSemanalArt51", "descansoSemanalValidoArt51"] }
  , { unidadId := "art-52", categoria := .regla_derrotable, resumen := "Causales taxativas de labor en fin de semana y aviso en 24 horas por emergencia.", funcionesAsociadas := ["CausalTrabajoFinSemanaArt52", "plazoAvisoEmergenciaHorasArt52", "trabajoFinSemanaValidoArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Pago del descanso semanal forzoso equivalente a 2 días de remuneración íntegra.", funcionesAsociadas := ["diasPagoDescansoSemanalArt53", "remuneracionDescansoSemanalArt53"] }
  , { unidadId := "art-54", categoria := .regla_derrotable, resumen := "Efectos remunerativos de faltas injustificadas en semana (6 días o 5 días).", funcionesAsociadas := ["diasPagadosPorFaltasArt54"] }
  , { unidadId := "art-56", categoria := .regla_derrotable, resumen := "Prohibición de estipular jornada diaria superior a la legal salvo Art. 52.1.", funcionesAsociadas := ["aumentoJornadaDiariaPermitidoArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "División de jornada ordinaria con reposo de 30 min a 2 horas tras 4 horas.", funcionesAsociadas := ["minReposoMinutosArt57", "maxReposoMinutosArt57", "horasPrimerBloqueArt57", "divisionJornadaValidaArt57"] }
  , { unidadId := "art-58", categoria := .regla_derrotable, resumen := "Exclusión de trabajo suplementario para funciones de confianza y dirección.", funcionesAsociadas := ["excluidoTrabajoSuplementarioConfianzaArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Descuento proporcional si se deja de laborar las 8 horas ordinarias sin justa causa.", funcionesAsociadas := ["horasJornadaOrdinariaArt59", "descuentoProporcionalInasistenciaValidoArt59"] }
  , { unidadId := "art-60", categoria := .regla_mixta, resumen := "Recuperación de tiempo perdido por fuerza mayor hasta 3 horas diarias sin recargo.", funcionesAsociadas := ["maxHorasRecuperacionDiaArt60", "recuperacionTiempoPerdidoValidaArt60"] }
  , { unidadId := "art-61", categoria := .definicion, resumen := "Cómputo de 8 horas como tiempo efectivo a disposición del empleador.", funcionesAsociadas := ["horasComputoEfectivoArt61", "tiempoTrabajoEfectivoValidoArt61"] }
  , { unidadId := "art-62", categoria := .regla_derrotable, resumen := "Prohibición de exigir labores en días y horas de descanso obligatorio salvo Art. 52.", funcionesAsociadas := ["laborEnDescansoPermitidaArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Exhibición visible del horario y derecho a horas de espera sin aviso previo en turnos.", funcionesAsociadas := ["generaPagoHorasEsperaArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Aprobación del reglamento interno y revisión a solicitud de >50 % de trabajadores.", funcionesAsociadas := ["umbralSolicitudRevisionReglamentoBpsArt64", "reglamentoSurtEfectoPerjudicialArt64", "procedeRevisionReglamentoPorTrabajadoresArt64"] }
  , { unidadId := "art-65", categoria := .regla_mixta, resumen := "Feriados obligatorios y reglas de traslado a lunes o viernes (salvo 1 ene, 25 dic y mar carnaval).", funcionesAsociadas := ["FeriadoNacionalArt65", "DiaSemanaArt65", "diaTrasladoFeriadoArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Pago de jornada en feriados obligatorios cuando no coincidan con descanso semanal.", funcionesAsociadas := ["feriadoGeneraPagoJornadaArt66"] }
  , { unidadId := "art-67", categoria := .regla_derrotable, resumen := "Pago de remuneración en fiestas no oficiales salvo convenio de suspensión.", funcionesAsociadas := ["debePagarFiestaNoOficialArt67"] }
  , { unidadId := "art-68", categoria := .regla_derrotable, resumen := "Prohibición de trabajo por cuenta propia público en descanso obligatorio salvo excepciones.", funcionesAsociadas := ["trabajoCuentaPropiaDescansoPermitidoArt68"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Elección patronal entre días adicionales de vacaciones o pago en dinero.", funcionesAsociadas := ["eligeModalidadAdicionalVacacionesArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Liquidación de vacaciones en 1/24 de la remuneración percibida en el año.", funcionesAsociadas := ["divisorLiquidacionVacacionesArt71", "liquidacionVacacionesAnualesCentavosArt71"] }
  , { unidadId := "art-72", categoria := .regla_derrotable, resumen := "Irrenunciabilidad de vacaciones e incompensabilidad en dinero salvo Art. 74.", funcionesAsociadas := ["compensacionVacacionesPermitidaArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Fijación contractual o aviso de vacaciones con 3 meses de anticipación.", funcionesAsociadas := ["mesesAnticipacionAvisoVacacionesArt73", "avisoVacacionesValidoArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Acumulación por negativa patronal técnica y recargo del 100 % si sale sin gozar.", funcionesAsociadas := ["recargoVacacionesNegadasBpsArt74", "pagoVacacionesNegadasSalidaCentavosArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Acumulación facultativa por el trabajador hasta por 3 años consecutivos.", funcionesAsociadas := ["maxAniosAcumulacionTrabajadorArt75", "acumulacionVacacionesValidaArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Liquidación sin recargo de vacaciones no gozadas conforme al Art. 71.", funcionesAsociadas := ["liquidacionNoGozadasSinRecargoArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Responsabilidad solidaria de reemplazo en vacaciones para quien maneja fondos.", funcionesAsociadas := ["subsisteResponsabilidadSolidariaVacacionesArt77"] }
  , { unidadId := "art-78", categoria := .no_operativa, resumen := "Remisión normativa a leyes especiales para profesores particulares en lo favorable.", funcionesAsociadas := [] }
  , { unidadId := "art-79", categoria := .regla_derrotable, resumen := "Igual remuneración por trabajo de igual valor sin discriminación.", funcionesAsociadas := ["remuneracionSinDiscriminacionValidaArt79"] }
  , { unidadId := "art-80", categoria := .definicion, resumen := "Definición diferenciada de salario (obrero) y sueldo (empleado).", funcionesAsociadas := ["TipoEstipendioArt80", "tipoEstipendioCorrespondienteArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Definición de Salario Básico y prohibición de pactar por debajo de mínimos legales.", funcionesAsociadas := ["salarioCumpleBasicoLegalArt81"] }
  , { unidadId := "art-82", categoria := .regla_mixta, resumen := "Periodicidad de pago y proporcionalidad en jornadas parciales permanentes.", funcionesAsociadas := ["remuneracionJornadaParcialMinimaArt82"] }
  , { unidadId := "art-83", categoria := .regla_determinista, resumen := "Plazo máximo de pago: 7 días (1 semana) en salarios y 1 mes en sueldos.", funcionesAsociadas := ["maxDiasPagoSalarioArt83", "maxMesesPagoSueldoArt83", "plazoPagoRemuneracionValidoArt83"] }
  , { unidadId := "art-84", categoria := .regla_determinista, resumen := "Recepción y abono semanal en trabajo por tarea u obra entregable por partes.", funcionesAsociadas := ["derechoAbonoSemanalObraPartesArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Anticipo mínimo de la tercera parte en obra indivisible completa.", funcionesAsociadas := ["divisorAnticipoObraCompletaArt85", "anticipoObraCompletaValidoArt85"] }
  , { unidadId := "art-86", categoria := .regla_derrotable, resumen := "Pago directo al trabajador o designado en el lugar de trabajo salvo convenio escrito.", funcionesAsociadas := ["pagoDirectoYLugarValidoArt86"] }
  , { unidadId := "art-87", categoria := .regla_derrotable, resumen := "Pago en moneda de curso legal y prohibición de vales o cupones.", funcionesAsociadas := ["medioPagoRemuneracionValidoArt87"] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Privilegio crediticio laboral de primera clase preferente a hipotecas.", funcionesAsociadas := ["prevaleceSobreCreditoHipotecarioArt88"] }
  , { unidadId := "art-89", categoria := .regla_mixta, resumen := "Acción de colusión (plazo 30 días, impulso <30 días) y multa del 20 % al rechazarse.", funcionesAsociadas := ["plazoAccionColusionDiasArt89", "multaColusionRechazadaBpsArt89", "retencionColusionVigenteArt89", "multaColusionRechazadaCentavosArt89"] }
  , { unidadId := "art-90", categoria := .regla_derrotable, resumen := "Retención máxima del 10 % por anticipos o compras a la empresa.", funcionesAsociadas := ["maxRetencionAnticiposBpsArt90", "retencionRemuneracionValidaArt90"] }
  , { unidadId := "art-91", categoria := .regla_derrotable, resumen := "Inembargabilidad de la remuneración salvo pensiones alimenticias.", funcionesAsociadas := ["embargoRemuneracionPermitidoArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Prohibición de retención y embargo durante 2 semanas preparto y 6 semanas postparto.", funcionesAsociadas := ["semanasProteccionPrepartoArt92", "semanasProteccionPostpartoArt92", "retencionOEmbargoMaternidadPermitidoArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Remuneración íntegra en días de descanso obligatorio y promedio de 5 días en destajo.", funcionesAsociadas := ["diasPromedioDestajoFeriadoArt93", "pagoFeriadoDestajoCentavosArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Triple recargo del último trimestre adeudado y sanción 100 % en mora de mínimos (5d/3d).", funcionesAsociadas := ["condenaTripleUltimoTrimestreCentavosArt94", "sancionIncumplimientoMinimoCentavosArt94", "depositoMandamientoEnTerminoArt94"] }
  , { unidadId := "art-95", categoria := .definicion, resumen := "Base de remuneración indemnizable y exclusiones legales expresas.", funcionesAsociadas := ["ComponentesIngresoArt95", "remuneracionIndemnizableCentavosArt95"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ct_b1_desconex_teletrabajo_imposible_en_descanso_art16_innum1 :
    ∀ (h p : Horas),
      cumpleDesconexionArt16Innum1 h p true = false := by
  intro h p
  rfl

theorem thm_ct_b1_descuento_indebido_tercero_prohibido_art90 :
    ∀ (r ret : CentavosUSD),
      retencionRemuneracionValidaArt90 r ret true = false := by
  intro r ret
  rfl

theorem thm_ct_b1_recargo_vacaciones_negadas_es_doble_art74 :
    ∀ (base : CentavosUSD),
      (pagoVacacionesNegadasSalidaCentavosArt74 base true).valor =
      base.valor + (base.valor * 10000) / 10000 := by
  intro base
  rfl

theorem thm_ct_b1_mora_trimestral_es_triple_art94 :
    ∀ (adeudado : CentavosUSD),
      (condenaTripleUltimoTrimestreCentavosArt94 adeudado).valor = adeudado.valor * 3 := by
  intro adeudado
  rfl

theorem thm_ct_b1_embargo_solo_por_alimentos_art91 :
    embargoRemuneracionPermitidoArt91 false = false := by
  rfl

theorem thm_ct_b1_remuneracion_indemnizable_excluye_utilidades_art95 :
    ∀ (c : ComponentesIngresoArt95) (u : Nat),
      remuneracionIndemnizableCentavosArt95 { c with utilidadesLegalesCentavos := u } =
      remuneracionIndemnizableCentavosArt95 c := by
  intro c u
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    trabajoExigibleArt3 false false true = true ∧
    trabajoGratuitoPermitidoArt3 true = true ∧
    estipulacionRenunciaValidaArt4 true = false ∧
    obligacionProteccionOportunaArt5 true = true ∧
    aplicaSupletoriedadCCoCOGEPArt6 false = true ∧
    aplicarSentidoMasFavorableArt7 true = true ∧
    esContratoIndividualTrabajoArt8 ⟨true, true, true⟩ = true ∧
    esTrabajadorValidoArt9 .obrero true = true ∧
    esEmpleadorCodigoTrabajoArt10 .estadoOGADEnObraPublica = true ∧
    esEmpleadorCodigoTrabajoArt10 .servidorPublicoNoObrero = false ∧
    esModalidadLegalContratoArt11 .expresoEscrito .tiempoIndefinido = true ∧
    clasificarExpresionContratoArt12 false false = .tacito ∧
    clasificarRemuneracionArt13 false true false true = .mixto ∧
    sujetoAEstabilidadIndefinidaArt14 .contratoIndefinidoTipico = true ∧
    sujetoAEstabilidadIndefinidaArt14 .aprendizaje = false ∧
    periodoPruebaValidoArt15 false true ⟨89⟩ = true ∧
    periodoPruebaValidoArt15 false true ⟨90⟩ = true ∧
    periodoPruebaValidoArt15 false true ⟨91⟩ = false ∧
    periodoPruebaValidoArt15 true true ⟨14⟩ = true ∧
    periodoPruebaValidoArt15 true true ⟨15⟩ = true ∧
    periodoPruebaValidoArt15 true true ⟨16⟩ = false ∧
    cupoSimultaneoPruebaValidoArt15 10000 1499 false ⟨7⟩ = true ∧
    cupoSimultaneoPruebaValidoArt15 10000 1500 false ⟨7⟩ = true ∧
    cupoSimultaneoPruebaValidoArt15 10000 1501 false ⟨7⟩ = false ∧
    cupoSimultaneoPruebaValidoArt15 10000 5000 true ⟨5⟩ = true ∧
    cupoSimultaneoPruebaValidoArt15 10000 5000 true ⟨6⟩ = true ∧
    cupoSimultaneoPruebaValidoArt15 10000 5000 true ⟨7⟩ = false := by
  decide

example :
    consideraTiempoEjecucionArt16 .porTarea = true ∧
    consideraTiempoEjecucionArt16 .obraCierta = false ∧
    esTeletrabajoValidoArt16Innum1 .parcial false = true ∧
    esTeletrabajoValidoArt16Innum1 .autonomo true = false ∧
    cumpleDesconexionArt16Innum1 ⟨11⟩ ⟨24⟩ false = false ∧
    cumpleDesconexionArt16Innum1 ⟨12⟩ ⟨24⟩ false = true ∧
    cumpleDesconexionArt16Innum1 ⟨13⟩ ⟨24⟩ false = true ∧
    cumpleDesconexionArt16Innum1 ⟨12⟩ ⟨23⟩ false = false ∧
    cumpleDesconexionArt16Innum1 ⟨12⟩ ⟨25⟩ false = false ∧
    configuraDespidoObraGiroArt16_1 .noLlamadoPeseAExistirPlaza = true ∧
    configuraDespidoObraGiroArt16_1 .contratadoEnNuevaObra = false ∧
    contratoEventualValidoArt17 ⟨179⟩ ⟨364⟩ 1 = true ∧
    contratoEventualValidoArt17 ⟨180⟩ ⟨365⟩ 2 = true ∧
    contratoEventualValidoArt17 ⟨181⟩ ⟨365⟩ 2 = false ∧
    contratoEventualValidoArt17 ⟨180⟩ ⟨366⟩ 2 = false ∧
    contratoEventualValidoArt17 ⟨180⟩ ⟨365⟩ 3 = false ∧
    contratoOcasionalValidoArt17 ⟨29⟩ = true ∧
    contratoOcasionalValidoArt17 ⟨30⟩ = true ∧
    contratoOcasionalValidoArt17 ⟨31⟩ = false ∧
    recargoEventualOOcasionalBpsArt17 true = ⟨3500⟩ ∧
    contratoEscritoFormalmenteValidoArt18 true true = true ∧
    requiereContratoEscritoArt19 false ⟨4⟩ ⟨1⟩ false ⟨20⟩ = false ∧
    requiereContratoEscritoArt19 false ⟨5⟩ ⟨1⟩ false ⟨20⟩ = false ∧
    requiereContratoEscritoArt19 false ⟨6⟩ ⟨1⟩ false ⟨20⟩ = true ∧
    requiereContratoEscritoArt19 false ⟨1⟩ ⟨2⟩ false ⟨20⟩ = true ∧
    requiereContratoEscritoArt19 false ⟨1⟩ ⟨1⟩ false ⟨14⟩ = false ∧
    requiereContratoEscritoArt19 false ⟨1⟩ ⟨1⟩ false ⟨15⟩ = true ∧
    requiereContratoEscritoArt19 false ⟨1⟩ ⟨1⟩ false ⟨17⟩ = true ∧
    requiereContratoEscritoArt19 false ⟨1⟩ ⟨1⟩ false ⟨18⟩ = false ∧
    presumeRelacionLaboralAdolescenteArt20 true = true ∧
    contratoEscritoCompletoYExentoArt21 ⟨true, true, true, true, true, true⟩ false = true ∧
    efectosContratoTacitoEquivalentesArt22 true = true ∧
    contratoIndividualConformeColectivoArt23 true true = true ∧
    puedeMinisterioRegularRelacionEspecialArt23_1 false true = true := by
  decide

example :
    jefeGrupoEsRepresentanteArt31 true true = true ∧
    derechoParteProporcionalGrupoArt31 true = true ∧
    despidoEquipoAfectaATodoGrupoArt32 false = true ∧
    jefeEquipoPuedeCobrarYRepartirArt33 true true = true ∧
    esMiembroEquipoSustitutoArt34 false true = true ∧
    elegibleContratoJuvenilArt34_1 ⟨17⟩ = false ∧
    elegibleContratoJuvenilArt34_1 ⟨18⟩ = true ∧
    elegibleContratoJuvenilArt34_1 ⟨19⟩ = true ∧
    elegibleContratoJuvenilArt34_1 ⟨28⟩ = true ∧
    elegibleContratoJuvenilArt34_1 ⟨29⟩ = true ∧
    elegibleContratoJuvenilArt34_1 ⟨30⟩ = false ∧
    contratacionJuvenilAumentaNominaEstableArt34_2 10 11 = true ∧
    estadoCubreAporteJuvenilArt34_3 ⟨1⟩ ⟨1⟩ 10000 1999 = true ∧
    estadoCubreAporteJuvenilArt34_3 ⟨2⟩ ⟨1⟩ 10000 2000 = true ∧
    estadoCubreAporteJuvenilArt34_3 ⟨3⟩ ⟨1⟩ 10000 2000 = false ∧
    estadoCubreAporteJuvenilArt34_3 ⟨2⟩ ⟨2⟩ 10000 2000 = false ∧
    estadoCubreAporteJuvenilArt34_3 ⟨2⟩ ⟨1⟩ 10000 2001 = false ∧
    coberturaEstatalJuvenilConsolidadaArt34_4 true true ⟨11⟩ = false ∧
    coberturaEstatalJuvenilConsolidadaArt34_4 true true ⟨12⟩ = true ∧
    coberturaEstatalJuvenilConsolidadaArt34_4 true true ⟨13⟩ = true ∧
    tieneCapacidadContratarTrabajoArt35 ⟨14⟩ false = false ∧
    tieneCapacidadContratarTrabajoArt35 ⟨15⟩ false = true ∧
    tieneCapacidadContratarTrabajoArt35 ⟨17⟩ false = true ∧
    tieneCapacidadContratarTrabajoArt35 ⟨18⟩ false = false ∧
    representanteSolidariamenteResponsableArt36 false = true ∧
    clausulaContraCodigoTrabajoNulaArt37 true = true ∧
    empleadorDebeIndemnizarRiesgoArt38 false = true ∧
    criterioDivergenciaAplicableArt39 true = .remuneracionYObraUltimoMes ∧
    legitimadoAlegarNulidadContratoArt40 true = true ∧
    aplicaSolidaridadCoparticipesArt41 1 = false ∧
    aplicaSolidaridadCoparticipesArt41 2 = true ∧
    aplicaSolidaridadCoparticipesArt41 3 = true := by
  decide

example :
    requiereComedorYComisariatoArt42 49 2 19 = (false, false, true) ∧
    requiereComedorYComisariatoArt42 49 3 19 = (false, false, true) ∧
    requiereComedorYComisariatoArt42 50 3 20 = (true, true, true) ∧
    requiereComedorYComisariatoArt42 51 4 21 = (true, true, true) ∧
    requiereComedorYComisariatoArt42 9 1 19 = (false, false, false) ∧
    requiereComedorYComisariatoArt42 10 2 20 = (false, false, true) ∧
    requiereComedorYComisariatoArt42 11 3 21 = (false, true, true) ∧
    multaComisariatoValidaArt42 ⟨3⟩ = false ∧
    multaComisariatoValidaArt42 ⟨4⟩ = true ∧
    multaComisariatoValidaArt42 ⟨5⟩ = true ∧
    multaComisariatoValidaArt42 ⟨19⟩ = true ∧
    multaComisariatoValidaArt42 ⟨20⟩ = true ∧
    multaComisariatoValidaArt42 ⟨21⟩ = false ∧
    requiereTrabajadorSocialArt42 99 = 0 ∧
    requiereTrabajadorSocialArt42 100 = 1 ∧
    requiereTrabajadorSocialArt42 101 = 1 ∧
    requiereTrabajadorSocialArt42 299 = 1 ∧
    requiereTrabajadorSocialArt42 300 = 2 ∧
    requiereTrabajadorSocialArt42 301 = 2 ∧
    cumpleBecaYPermisosArt42 ⟨3⟩ ⟨5⟩ ⟨6⟩ ⟨1⟩ 10000 199 ⟨2⟩ ⟨3⟩ ⟨14⟩ ⟨9⟩ = false ∧
    cumpleBecaYPermisosArt42 ⟨4⟩ ⟨6⟩ ⟨6⟩ ⟨2⟩ 10000 200 ⟨3⟩ ⟨3⟩ ⟨15⟩ ⟨10⟩ = true ∧
    cumpleBecaYPermisosArt42 ⟨5⟩ ⟨6⟩ ⟨6⟩ ⟨2⟩ 10000 200 ⟨3⟩ ⟨3⟩ ⟨15⟩ ⟨10⟩ = false ∧
    cumpleBecaYPermisosArt42 ⟨4⟩ ⟨7⟩ ⟨6⟩ ⟨2⟩ 10000 200 ⟨3⟩ ⟨3⟩ ⟨15⟩ ⟨10⟩ = false ∧
    cumpleBecaYPermisosArt42 ⟨4⟩ ⟨6⟩ ⟨5⟩ ⟨2⟩ 10000 200 ⟨3⟩ ⟨3⟩ ⟨15⟩ ⟨10⟩ = false ∧
    cumpleBecaYPermisosArt42 ⟨4⟩ ⟨6⟩ ⟨7⟩ ⟨3⟩ 10000 200 ⟨3⟩ ⟨3⟩ ⟨15⟩ ⟨10⟩ = true ∧
    cumpleBecaYPermisosArt42 ⟨4⟩ ⟨6⟩ ⟨6⟩ ⟨2⟩ 14 0 ⟨3⟩ ⟨3⟩ ⟨15⟩ ⟨10⟩ = false ∧
    cumpleBecaYPermisosArt42 ⟨4⟩ ⟨6⟩ ⟨6⟩ ⟨2⟩ 15 0 ⟨3⟩ ⟨3⟩ ⟨15⟩ ⟨10⟩ = true ∧
    cumpleBecaYPermisosArt42 ⟨4⟩ ⟨6⟩ ⟨6⟩ ⟨2⟩ 16 0 ⟨3⟩ ⟨3⟩ ⟨15⟩ ⟨10⟩ = true ∧
    cumpleBecaYPermisosArt42 ⟨4⟩ ⟨6⟩ ⟨6⟩ ⟨2⟩ 10000 201 ⟨3⟩ ⟨3⟩ ⟨15⟩ ⟨10⟩ = false ∧
    cumpleBecaYPermisosArt42 ⟨4⟩ ⟨6⟩ ⟨6⟩ ⟨2⟩ 10000 200 ⟨4⟩ ⟨3⟩ ⟨15⟩ ⟨10⟩ = false ∧
    cumpleBecaYPermisosArt42 ⟨4⟩ ⟨6⟩ ⟨6⟩ ⟨2⟩ 10000 200 ⟨3⟩ ⟨2⟩ ⟨15⟩ ⟨10⟩ = false ∧
    cumpleBecaYPermisosArt42 ⟨4⟩ ⟨6⟩ ⟨6⟩ ⟨2⟩ 10000 200 ⟨3⟩ ⟨4⟩ ⟨15⟩ ⟨10⟩ = false ∧
    cumpleBecaYPermisosArt42 ⟨4⟩ ⟨6⟩ ⟨6⟩ ⟨2⟩ 10000 200 ⟨3⟩ ⟨3⟩ ⟨16⟩ ⟨10⟩ = false ∧
    cumpleBecaYPermisosArt42 ⟨4⟩ ⟨6⟩ ⟨6⟩ ⟨2⟩ 10000 200 ⟨3⟩ ⟨3⟩ ⟨15⟩ ⟨11⟩ = false := by
  decide

example :
    cumpleEnfermedadSinIESSYDiscapacidadArt42 ⟨1⟩ ⟨4999⟩ 10000 400 = false ∧
    cumpleEnfermedadSinIESSYDiscapacidadArt42 ⟨2⟩ ⟨5000⟩ 10000 400 = true ∧
    cumpleEnfermedadSinIESSYDiscapacidadArt42 ⟨3⟩ ⟨5000⟩ 10000 400 = false ∧
    cumpleEnfermedadSinIESSYDiscapacidadArt42 ⟨2⟩ ⟨5001⟩ 10000 399 = false ∧
    cumpleEnfermedadSinIESSYDiscapacidadArt42 ⟨2⟩ ⟨5000⟩ 24 0 = true ∧
    cumpleEnfermedadSinIESSYDiscapacidadArt42 ⟨2⟩ ⟨5000⟩ 25 0 = false ∧
    cumpleEnfermedadSinIESSYDiscapacidadArt42 ⟨2⟩ ⟨5000⟩ 26 2 = true ∧
    procesoSeleccionValidoArt42_1 true false = true ∧
    capacitacionNominaValidaArt42_2 ⟨9⟩ true = false ∧
    capacitacionNominaValidaArt42_2 ⟨10⟩ true = true ∧
    capacitacionNominaValidaArt42_2 ⟨11⟩ true = true ∧
    cumpleInclusionMayores40Art42_3 ⟨39⟩ 25 1 = false ∧
    cumpleInclusionMayores40Art42_3 ⟨40⟩ 25 1 = false ∧
    cumpleInclusionMayores40Art42_3 ⟨41⟩ 24 0 = true ∧
    cumpleInclusionMayores40Art42_3 ⟨41⟩ 25 0 = false ∧
    cumpleInclusionMayores40Art42_3 ⟨41⟩ 25 1 = true ∧
    cumpleInclusionMayores40Art42_3 ⟨41⟩ 26 1 = false ∧
    cumpleInclusionMayores40Art42_3 ⟨41⟩ 26 2 = true ∧
    cumpleInclusionMayores40Art42_3 ⟨41⟩ 10000 399 = false ∧
    cumpleInclusionMayores40Art42_3 ⟨41⟩ 10000 400 = true ∧
    cumpleInclusionMayores40Art42_3 ⟨41⟩ 10000 401 = true ∧
    multaIncumplimientoMayores40ValidaArt42_4 ⟨9⟩ = false ∧
    multaIncumplimientoMayores40ValidaArt42_4 ⟨10⟩ = true ∧
    multaIncumplimientoMayores40ValidaArt42_4 ⟨11⟩ = true ∧
    multaIncumplimientoMayores40ValidaArt42_4 ⟨19⟩ = true ∧
    multaIncumplimientoMayores40ValidaArt42_4 ⟨20⟩ = true ∧
    multaIncumplimientoMayores40ValidaArt42_4 ⟨21⟩ = false := by
  decide

example :
    reintegroServicioMilitarEnPlazoArt43 ⟨29⟩ = true ∧
    reintegroServicioMilitarEnPlazoArt43 ⟨30⟩ = true ∧
    reintegroServicioMilitarEnPlazoArt43 ⟨31⟩ = false ∧
    porcentajeSueldoServicioMilitarBpsArt43 0 = ⟨0⟩ ∧
    porcentajeSueldoServicioMilitarBpsArt43 1 = ⟨10000⟩ ∧
    porcentajeSueldoServicioMilitarBpsArt43 2 = ⟨5000⟩ ∧
    porcentajeSueldoServicioMilitarBpsArt43 3 = ⟨2500⟩ ∧
    porcentajeSueldoServicioMilitarBpsArt43 4 = ⟨0⟩ ∧
    prisionServicioMilitarValidaArt43 ⟨29⟩ = false ∧
    prisionServicioMilitarValidaArt43 ⟨30⟩ = true ∧
    prisionServicioMilitarValidaArt43 ⟨31⟩ = true ∧
    prisionServicioMilitarValidaArt43 ⟨89⟩ = true ∧
    prisionServicioMilitarValidaArt43 ⟨90⟩ = true ∧
    prisionServicioMilitarValidaArt43 ⟨91⟩ = false ∧
    sancionYRetencionEmpleadorValidaArt44 true ⟨999⟩ false = true ∧
    sancionYRetencionEmpleadorValidaArt44 true ⟨1000⟩ false = true ∧
    sancionYRetencionEmpleadorValidaArt44 true ⟨1001⟩ false = false ∧
    deterioroImputableATrabajadorArt45 false false false = true ∧
    conductaTrabajadorPermitidaArt46 false false false true = true ∧
    reduccionJornadaValidaArt47_1 true ⟨29⟩ 6 1 ⟨8⟩ true = false ∧
    reduccionJornadaValidaArt47_1 true ⟨30⟩ 6 1 ⟨8⟩ true = true ∧
    reduccionJornadaValidaArt47_1 true ⟨31⟩ 6 1 ⟨8⟩ true = true ∧
    reduccionJornadaValidaArt47_1 true ⟨30⟩ 5 1 ⟨8⟩ true = true ∧
    reduccionJornadaValidaArt47_1 true ⟨30⟩ 7 1 ⟨8⟩ true = false ∧
    reduccionJornadaValidaArt47_1 true ⟨30⟩ 6 2 ⟨8⟩ true = false ∧
    reduccionJornadaValidaArt47_1 true ⟨30⟩ 6 1 ⟨7⟩ true = false ∧
    reduccionJornadaValidaArt47_1 true ⟨30⟩ 6 1 ⟨9⟩ true = true := by
  decide

example :
    jornadaIrregularValidaArt47_2 true ⟨9⟩ ⟨39⟩ 4 = true ∧
    jornadaIrregularValidaArt47_2 true ⟨10⟩ ⟨40⟩ 5 = true ∧
    jornadaIrregularValidaArt47_2 true ⟨11⟩ ⟨40⟩ 5 = false ∧
    jornadaIrregularValidaArt47_2 true ⟨10⟩ ⟨41⟩ 5 = false ∧
    jornadaIrregularValidaArt47_2 true ⟨10⟩ ⟨40⟩ 6 = false ∧
    jornadaAdolescenteValidaArt48 ⟨5⟩ 4 = true ∧
    jornadaAdolescenteValidaArt48 ⟨6⟩ 5 = true ∧
    jornadaAdolescenteValidaArt48 ⟨7⟩ 5 = false ∧
    jornadaAdolescenteValidaArt48 ⟨6⟩ 6 = false ∧
    esHoraNocturnaArt49 18 = false ∧
    esHoraNocturnaArt49 19 = true ∧
    esHoraNocturnaArt49 20 = true ∧
    esHoraNocturnaArt49 5 = true ∧
    esHoraNocturnaArt49 6 = false ∧
    esHoraNocturnaArt49 7 = false ∧
    recargoJornadaNocturnaBpsArt49 true = ⟨2500⟩ ∧
    semanaLaboralValidaArt50 4 ⟨39⟩ true = true ∧
    semanaLaboralValidaArt50 5 ⟨40⟩ true = true ∧
    semanaLaboralValidaArt50 6 ⟨40⟩ true = false ∧
    semanaLaboralValidaArt50 5 ⟨41⟩ true = false ∧
    descansoSemanalValidoArt51 ⟨47⟩ = false ∧
    descansoSemanalValidoArt51 ⟨48⟩ = true ∧
    descansoSemanalValidoArt51 ⟨49⟩ = true ∧
    trabajoFinSemanaValidoArt52 .graveDanoOFuerzaMayor ⟨23⟩ = true ∧
    trabajoFinSemanaValidoArt52 .graveDanoOFuerzaMayor ⟨24⟩ = true ∧
    trabajoFinSemanaValidoArt52 .graveDanoOFuerzaMayor ⟨25⟩ = false ∧
    remuneracionDescansoSemanalArt53 ⟨1000⟩ = ⟨2000⟩ ∧
    diasPagadosPorFaltasArt54 0 false = 7 ∧
    diasPagadosPorFaltasArt54 1 false = 6 ∧
    diasPagadosPorFaltasArt54 2 false = 5 ∧
    diasPagadosPorFaltasArt54 3 false = 5 := by
  decide

example :
    aumentoJornadaDiariaPermitidoArt56 true true = true ∧
    divisionJornadaValidaArt57 true ⟨3⟩ 60 = false ∧
    divisionJornadaValidaArt57 true ⟨4⟩ 29 = false ∧
    divisionJornadaValidaArt57 true ⟨4⟩ 30 = true ∧
    divisionJornadaValidaArt57 true ⟨4⟩ 31 = true ∧
    divisionJornadaValidaArt57 true ⟨4⟩ 119 = true ∧
    divisionJornadaValidaArt57 true ⟨4⟩ 120 = true ∧
    divisionJornadaValidaArt57 true ⟨4⟩ 121 = false ∧
    divisionJornadaValidaArt57 true ⟨5⟩ 60 = false ∧
    excluidoTrabajoSuplementarioConfianzaArt58 true true = true ∧
    descuentoProporcionalInasistenciaValidoArt59 ⟨7⟩ false = false ∧
    descuentoProporcionalInasistenciaValidoArt59 ⟨8⟩ false = true ∧
    descuentoProporcionalInasistenciaValidoArt59 ⟨9⟩ false = true ∧
    recuperacionTiempoPerdidoValidaArt60 true false ⟨2⟩ = true ∧
    recuperacionTiempoPerdidoValidaArt60 true false ⟨3⟩ = true ∧
    recuperacionTiempoPerdidoValidaArt60 true false ⟨4⟩ = false ∧
    tiempoTrabajoEfectivoValidoArt61 true ⟨7⟩ = true ∧
    tiempoTrabajoEfectivoValidoArt61 true ⟨8⟩ = true ∧
    tiempoTrabajoEfectivoValidoArt61 true ⟨9⟩ = false ∧
    laborEnDescansoPermitidaArt62 true = true ∧
    generaPagoHorasEsperaArt63 true false = true ∧
    reglamentoSurtEfectoPerjudicialArt64 true = true ∧
    procedeRevisionReglamentoPorTrabajadoresArt64 10000 4999 = false ∧
    procedeRevisionReglamentoPorTrabajadoresArt64 10000 5000 = false ∧
    procedeRevisionReglamentoPorTrabajadoresArt64 10000 5001 = true ∧
    diaTrasladoFeriadoArt65 .nueveOctubre .miercoles = .viernes ∧
    diaTrasladoFeriadoArt65 .unoEnero .martes = .martes ∧
    feriadoGeneraPagoJornadaArt66 false = true ∧
    debePagarFiestaNoOficialArt67 true false = true ∧
    trabajoCuentaPropiaDescansoPermitidoArt68 true = true := by
  decide

example :
    eligeModalidadAdicionalVacacionesArt70 true = true ∧
    liquidacionVacacionesAnualesCentavosArt71 ⟨2400⟩ = ⟨100⟩ ∧
    liquidacionVacacionesAnualesCentavosArt71 ⟨2399⟩ = ⟨99⟩ ∧
    compensacionVacacionesPermitidaArt72 true = true ∧
    avisoVacacionesValidoArt73 false ⟨2⟩ = false ∧
    avisoVacacionesValidoArt73 false ⟨3⟩ = true ∧
    avisoVacacionesValidoArt73 false ⟨4⟩ = true ∧
    pagoVacacionesNegadasSalidaCentavosArt74 ⟨10000⟩ true = ⟨20000⟩ ∧
    acumulacionVacacionesValidaArt75 ⟨2⟩ = true ∧
    acumulacionVacacionesValidaArt75 ⟨3⟩ = true ∧
    acumulacionVacacionesValidaArt75 ⟨4⟩ = false ∧
    liquidacionNoGozadasSinRecargoArt76 ⟨2400⟩ = ⟨100⟩ ∧
    subsisteResponsabilidadSolidariaVacacionesArt77 true = true ∧
    remuneracionSinDiscriminacionValidaArt79 true true false = true ∧
    tipoEstipendioCorrespondienteArt80 .obrero = .salarioObrero ∧
    salarioCumpleBasicoLegalArt81 ⟨47000⟩ ⟨47000⟩ = true ∧
    remuneracionJornadaParcialMinimaArt82 ⟨40000⟩ 20 40 false = ⟨20000⟩ ∧
    plazoPagoRemuneracionValidoArt83 .salarioObrero ⟨6⟩ ⟨1⟩ = true ∧
    plazoPagoRemuneracionValidoArt83 .salarioObrero ⟨7⟩ ⟨1⟩ = true ∧
    plazoPagoRemuneracionValidoArt83 .salarioObrero ⟨8⟩ ⟨1⟩ = false ∧
    plazoPagoRemuneracionValidoArt83 .sueldoEmpleado ⟨1⟩ ⟨1⟩ = true ∧
    plazoPagoRemuneracionValidoArt83 .sueldoEmpleado ⟨1⟩ ⟨2⟩ = false ∧
    derechoAbonoSemanalObraPartesArt84 true = true ∧
    anticipoObraCompletaValidoArt85 ⟨300⟩ ⟨99⟩ = false ∧
    anticipoObraCompletaValidoArt85 ⟨300⟩ ⟨100⟩ = true ∧
    anticipoObraCompletaValidoArt85 ⟨300⟩ ⟨101⟩ = true := by
  decide

example :
    pagoDirectoYLugarValidoArt86 true true false = true ∧
    medioPagoRemuneracionValidoArt87 true false false = true ∧
    prevaleceSobreCreditoHipotecarioArt88 true = true ∧
    retencionColusionVigenteArt89 ⟨29⟩ ⟨29⟩ = true ∧
    retencionColusionVigenteArt89 ⟨30⟩ ⟨29⟩ = true ∧
    retencionColusionVigenteArt89 ⟨31⟩ ⟨29⟩ = false ∧
    retencionColusionVigenteArt89 ⟨30⟩ ⟨30⟩ = false ∧
    multaColusionRechazadaCentavosArt89 ⟨10000⟩ = ⟨2000⟩ ∧
    retencionRemuneracionValidaArt90 ⟨10000⟩ ⟨999⟩ false = true ∧
    retencionRemuneracionValidaArt90 ⟨10000⟩ ⟨1000⟩ false = true ∧
    retencionRemuneracionValidaArt90 ⟨10000⟩ ⟨1001⟩ false = false ∧
    embargoRemuneracionPermitidoArt91 true = true ∧
    retencionOEmbargoMaternidadPermitidoArt92 1 7 = false ∧
    retencionOEmbargoMaternidadPermitidoArt92 2 7 = false ∧
    retencionOEmbargoMaternidadPermitidoArt92 3 5 = false ∧
    retencionOEmbargoMaternidadPermitidoArt92 3 6 = false ∧
    retencionOEmbargoMaternidadPermitidoArt92 3 7 = true ∧
    pagoFeriadoDestajoCentavosArt93 ⟨5000⟩ = ⟨1000⟩ ∧
    pagoFeriadoDestajoCentavosArt93 ⟨4999⟩ = ⟨999⟩ ∧
    condenaTripleUltimoTrimestreCentavosArt94 ⟨1000⟩ = ⟨3000⟩ ∧
    sancionIncumplimientoMinimoCentavosArt94 ⟨10000⟩ ⟨4⟩ true = ⟨0⟩ ∧
    sancionIncumplimientoMinimoCentavosArt94 ⟨10000⟩ ⟨5⟩ true = ⟨0⟩ ∧
    sancionIncumplimientoMinimoCentavosArt94 ⟨10000⟩ ⟨6⟩ true = ⟨10000⟩ ∧
    depositoMandamientoEnTerminoArt94 ⟨2⟩ = true ∧
    depositoMandamientoEnTerminoArt94 ⟨3⟩ = true ∧
    depositoMandamientoEnTerminoArt94 ⟨4⟩ = false ∧
    remuneracionIndemnizableCentavosArt95 ⟨50000, 5000, 3000, 2000, 10000, 4000, 8000, 1000⟩ = ⟨60000⟩ := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque01
