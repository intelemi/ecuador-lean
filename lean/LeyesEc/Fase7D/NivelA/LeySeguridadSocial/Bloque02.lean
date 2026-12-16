import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.LeySeguridadSocial.Bloque02

Formalización granular integral de las 105 unidades del Bloque02 de la
**Ley de Seguridad Social** (`ley-de-seguridad-social`, Arts. 103–208,
excluyendo el núcleo artesanal `art-185`, `art-188` y `art-201`):
- Seguro General de Salud Individual y Familiar: prestaciones, subsidios, tiempos de espera
  (6/12 meses y 2 meses post-cese), aporte hasta 10 %, tope 4 % gasto administrativo,
  equilibrio de unidades médicas y auditoría médica en 120 días (Arts. 104–127)
- Seguro Social Campesino: acreditación previa (3 meses), tiempos de espera (6/12 meses),
  pensiones de invalidez y vejez (75 % SMA, piso USD 100, 65–70 años, 10 a 5 años de aportes)
  y auxilio de funerales 25 % SMA (Arts. 128–142)
- Trabajadores de la construcción (excepción < 30 días, 1/12 fondo de reserva, semana integral
  de 5 jornadas) y afiliación voluntaria (Arts. 143–154)
- Seguro General de Riesgos del Trabajo: cobertura in itinere, 100 % primer mes, aporte patronal
  0,5 % (50 bps) y tope administrativo 4 % (Arts. 155–163)
- Régimen Mixto de Pensiones, solidaridad intergeneracional (≤ USD 165), ahorro individual
  (USD 165–500), invalidez, subsidio transitorio, montepío, funerales, base de cálculo
  (últimos 10 años vs 20 mejores años + 5 %) y pensión asistencial (Arts. 164–208).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.LeySeguridadSocial.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-seguridad-social"
def codigoPadre : String := "LeySeguridadSocial"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110"
  , "art-111", "art-112", "art-113", "art-114", "art-115", "art-116", "art-117", "art-118"
  , "art-119", "art-120", "art-121", "art-122", "art-123", "art-124", "art-125", "art-126"
  , "art-127", "art-128", "art-129", "art-130", "art-131", "art-132", "art-133", "art-134"
  , "art-135", "art-136", "art-137", "art-138", "art-139", "art-140", "art-141", "art-142"
  , "art-143", "art-144", "art-145", "art-146", "art-147", "art-148", "art-149", "art-150"
  , "art-151", "art-152", "art-153", "art-154", "art-155", "art-156", "art-157", "art-158"
  , "art-159", "art-160", "art-161", "art-162", "art-163", "art-164", "art-165", "art-166"
  , "art-167", "art-168", "art-169", "art-170", "art-171", "art-172", "art-173", "art-174"
  , "art-175", "art-176", "art-177", "art-178", "art-179", "art-180", "art-181", "art-182"
  , "art-183", "art-184", "art-185-1", "art-186", "art-187", "art-189", "art-190", "art-191"
  , "art-192", "art-193", "art-194", "art-195", "art-196", "art-197", "art-198", "art-199"
  , "art-200", "art-201-1", "art-202", "art-203", "art-204", "art-205", "art-206", "art-207"
  , "art-208"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ProcesoSeguroSaludArt108 where
  | aseguramiento
  | compraServiciosMedicoAsistenciales
  | entregaPrestacionesSalud
  deriving DecidableEq, Repr, BEq

inductive PrestadorServiciosSaludArt114 where
  | unidadMedicaIESS
  | entidadPublicaAcreditada
  | entidadPrivadaAcreditada
  | profesionalLibreEjercicioAcreditado
  deriving DecidableEq, Repr, BEq

inductive SancionPrestadorSaludArt127 where
  | multa
  | suspensionContrato
  | revocatoriaAcreditacion
  deriving DecidableEq, Repr, BEq

inductive NivelAtencionCampesinoArt140 where
  | primerNivelDispensarioRural
  | segundoOTercerNivelAcreditado
  deriving DecidableEq, Repr, BEq

inductive RolOrganicoCampesinoArt141 where
  | aseguramiento
  | prestacionYCompraServiciosSalud
  | entregaPrestacionesMonetarias
  deriving DecidableEq, Repr, BEq

inductive RolEmpleadorConstruccionArt145 where
  | contratanteDirectoTrabajadores
  | mandanteEjecucionObraEdificacion
  deriving DecidableEq, Repr, BEq

inductive EjeSeguroRiesgosTrabajoArt155 where
  | prevencionRiesgosLaborales
  | reparacionDanosAccidentesYEnfermedades
  | rehabilitacionFisicaYMental
  | reinsercionLaboral
  deriving DecidableEq, Repr, BEq

inductive PrestacionBasicaRiesgosTrabajoArt157 where
  | serviciosPrevencion
  | serviciosMedicoAsistencialesYProtesis
  | subsidioIncapacidadTemporal
  | indemnizacionIncapacidadPermanenteParcial
  | pensionInvalidez
  | pensionMontepio
  deriving DecidableEq, Repr, BEq

inductive PrestacionRegimenMixtoArt165 where
  | pensionOrdinariaVejez
  | pensionVejezEdadAvanzada
  | pensionOrdinariaInvalidez
  | pensionesViudezYOrfandad
  | subsidioTransitorioIncapacidad
  | prestacionAsistencialNoContributiva
  deriving DecidableEq, Repr, BEq

inductive RegimenCesantiaEdadArt170 where
  | polizaSeguroColectivo
  | cesantiaRegimenTransicionArts283a285
  deriving DecidableEq, Repr, BEq

inductive PilarSistemaPensionesArt173 where
  | solidaridadIntergeneracional
  | ahorroIndividualObligatorio
  deriving DecidableEq, Repr, BEq

inductive PeriodoInactividadCompensadaArt187 where
  | subsidioEnfermedad
  | subsidioMaternidad
  | subsidioTransitorioIncapacidadParcial
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 104–208)
-- ============================================================================

/-- Art. 104 LSS: prestaciones de enfermedad; subsidio monetario transitorio exclusivo del afiliado
    (no para sus familiares). -/
def derechoSubsidioEnfermedadArt104 (esAfiliado produceIncapacidadTrabajo : Bool) : Bool :=
  esAfiliado && produceIncapacidadTrabajo

/-- Art. 105 LSS: prestaciones por maternidad (atención obstétrica, subsidio por descanso de mujer
    trabajadora y atención pediátrica del hijo en primer año y hasta los `18` años). -/
def edadPrimerAnioHijoArt105 : Anios := ⟨1⟩
def edadLimiteSaludHijoArt105 : Anios := ⟨18⟩

def coberturaMaternidadEHijoArt105
    (esMujerTrabajadora : Bool) (edadHijo : Anios) (solicitaSubsidio soloPrimerAnio : Bool) : Bool :=
  (!solicitaSubsidio || esMujerTrabajadora) &&
  (if soloPrimerAnio then decide (edadHijo.valor ≤ edadPrimerAnioHijoArt105.valor)
   else decide (edadHijo.valor ≤ edadLimiteSaludHijoArt105.valor))

/-- Art. 106 LSS: pago patronal del `50 %` (`5000` bps) del sueldo durante los `3` primeros días
    de enfermedad no profesional y asunción patronal si no reúne requisitos mínimos. -/
def porcentajeEmpleadorPrimerosDiasBpsArt106 : PuntosBase := ⟨5000⟩
def primerosDiasEnfermedadEmpleadorArt106 : Dias := ⟨3⟩

def pagoEmpleadorEnfermedadCentavosArt106
    (sueldoDiario : CentavosUSD) (diaEnfermedad : Dias) (cumpleRequisitosIESS : Bool) : CentavosUSD :=
  if diaEnfermedad.valor > 0 && diaEnfermedad.valor ≤ primerosDiasEnfermedadEmpleadorArt106.valor then
    ⟨aplicarPuntosBase sueldoDiario.valor porcentajeEmpleadorPrimerosDiasBpsArt106⟩
  else if !cumpleRequisitosIESS then sueldoDiario
  else ⟨0⟩

/-- Art. 107 LSS: tiempos de espera (`6` meses enfermedad/subsidio, `12` meses maternidad, `2` meses
    conservación post-cese, excepción jubilado/orfandad, y D.G. Tercera: emergencia día `1`, salud tras `3` meses). -/
def imposicionesEnfermedadMesesArt107 : Meses := ⟨6⟩
def imposicionesMaternidadMesesArt107 : Meses := ⟨12⟩
def conservacionPostCeseMesesArt107 : Meses := ⟨2⟩
def mesesEsperaDG3Art107 : Meses := ⟨3⟩

def elegiblePrestacionSaludArt107
    (esMaternidad esEmergenciaOAccidente esJubiladoOOrfandad : Bool)
    (imposicionesIninterrumpidas mesesDesdeCese : Meses) : Bool :=
  let enVentanaPostCese := decide (mesesDesdeCese.valor ≤ conservacionPostCeseMesesArt107.valor)
  if !enVentanaPostCese then false
  else if esEmergenciaOAccidente then decide (imposicionesIninterrumpidas.valor ≥ 1)
  else if esMaternidad then
    decide (imposicionesIninterrumpidas.valor ≥ imposicionesMaternidadMesesArt107.valor)
  else
    esJubiladoOOrfandad ||
    decide (imposicionesIninterrumpidas.valor ≥ imposicionesEnfermedadMesesArt107.valor)

def elegibleBeneficiosDG3Art107 (esAccidenteOEmergencia : Bool) (imposiciones : Meses) : Bool :=
  if esAccidenteOEmergencia then decide (imposiciones.valor ≥ 1)
  else decide (imposiciones.valor > mesesEsperaDG3Art107.valor)

/-- Art. 110 LSS: separación orgánica entre aseguramiento/compra (Dirección de Salud) y entrega
    de servicios médicos (unidades IESS y prestadores acreditados). -/
def asignacionProcesoSaludValidaArt110
    (proceso : ProcesoSeguroSaludArt108) (esDireccionSalud esPrestadorAcreditado : Bool) : Bool :=
  match proceso with
  | .aseguramiento => esDireccionSalud
  | .compraServiciosMedicoAsistenciales => esDireccionSalud
  | .entregaPrestacionesSalud => esPrestadorAcreditado

/-- Art. 111 LSS: compra de servicios mediante convenios/contratos con cargo al Fondo Presupuestario. -/
def compraServiciosSaludValidaArt111
    (prestadorAcreditado convenioVigente cargoFondoPresupuestarioSalud : Bool) : Bool :=
  prestadorAcreditado && convenioVigente && cargoFondoPresupuestarioSalud

/-- Art. 112 LSS: misión y competencias de la Administradora del Seguro General de Salud. -/
def competenciaAdministradoraSaludArt112
    (aplicaProgramasPrevencion acreditaYControlaCalidad entregaSubsidiosTransitorios : Bool) : Bool :=
  aplicaProgramasPrevencion && acreditaYControlaCalidad && entregaSubsidiosTransitorios

/-- Art. 113 LSS: Director de Administradora de Salud (designación/remoción Consejo Directivo y
    causales de destitución del Art. 34). -/
def directorSaludValidoArt113
    (designadoPorConsejo tituloYExperienciaSalud incurreCausalArt34 : Bool) : Bool :=
  designadoPorConsejo && tituloYExperienciaSalud && !incurreCausalArt34

/-- Art. 115 LSS: dirección técnica médica en toda unidad asistencial y estímulo variable no fijo
    ni automático por productividad. -/
def unidadMedicaIESSValidaArt115
    (tieneDirectorTecnicoMedico estimuloFijoOAutomatico : Bool) : Bool :=
  tieneDirectorTecnicoMedico && !estimuloFijoOAutomatico

/-- Art. 116 LSS: libre elección de prestador acreditado y prohibición de cobro adicional al asegurado. -/
def atencionLibreEleccionValidaArt116
    (prestadorAcreditado niegaAtencion exigeCopagoAlAsegurado : Bool) : Bool :=
  prestadorAcreditado && !niegaAtencion && !exigeCopagoAlAsegurado

/-- Art. 117 LSS: financiamiento del Seguro de Salud con aporte obligatorio de hasta `10 %` (`1000` bps)
    cubriendo hijos hasta los `18` años. -/
def topeAportacionSaludBpsArt117 : PuntosBase := ⟨1000⟩
def edadLimiteHijosSaludArt117 : Anios := ⟨18⟩

def aporteYCoberturaFamiliarSaludValidaArt117
    (tasaAporteBps : PuntosBase) (edadHijo : Anios) : Bool :=
  decide (tasaAporteBps.valor ≤ topeAportacionSaludBpsArt117.valor) &&
  decide (edadHijo.valor ≤ edadLimiteHijosSaludArt117.valor)

/-- Art. 119 LSS: recaudación por IESS y acreditación inmediata al Fondo Presupuestario de Salud. -/
def acreditacionFondoSaludValidaArt119 (acreditadoInmediatamenteAlFondoSalud : Bool) : Bool :=
  acreditadoInmediatamenteAlFondoSalud

/-- Art. 120 LSS: tope máximo de gastos administrativos de la Administradora de Salud en el `4 %`
    (`400` bps) de los ingresos del Fondo Presupuestario de este seguro. -/
def topeGastoAdminSaludBpsArt120 : PuntosBase := ⟨400⟩

def gastoAdminSaludEnTopeArt120 (ingresosFondoSalud gastoAdmin : CentavosUSD) : Bool :=
  ingresosFondoSalud.valor > 0 &&
  decide (gastoAdmin.valor * 10000 ≤ ingresosFondoSalud.valor * topeGastoAdminSaludBpsArt120.valor)

/-- Art. 121 LSS: presupuesto por actividad de unidades médicas con equilibrio financiero anual y
    contratación de reaseguro contra riesgos catastróficos. -/
def gestionPresupuestariaUnidadMedicaValidaArt121
    (egresosAnuales ingresosPorActividad : CentavosUSD) (tieneReaseguroCatastrofico : Bool) : Bool :=
  decide (egresosAnuales.valor ≤ ingresosPorActividad.valor) && tieneReaseguroCatastrofico

/-- Art. 122 LSS: prohibición de transferir fondos de otros seguros para cubrir déficit de unidades médicas. -/
def coberturaDeficitUnidadMedicaPermitidaArt122 (usaFondosDeOtrosSeguros : Bool) : Bool :=
  !usaFondosDeOtrosSeguros

/-- Art. 123 LSS: sujeción de prestaciones y exclusiones al Tarifario aprobado por el Consejo Directivo. -/
def prestacionSujetaATarifarioArt123 (aprobadoPorConsejoDirectivo dentroLimitesCobertura : Bool) : Bool :=
  aprobadoPorConsejoDirectivo && dentroLimitesCobertura

/-- Art. 124 LSS: revisión periódica de acreditación según estado de salud, calidad y satisfacción. -/
def renovacionAcreditacionPrestadorValidaArt124
    (evaluacionCalidadYSatisfaccionFavorables : Bool) : Bool :=
  evaluacionCalidadYSatisfaccionFavorables

/-- Art. 125 LSS: auditoría médica obligatoria por empresas especializadas contratadas por la Administradora. -/
def auditoriaMedicaValidaArt125 (empresaEspecializadaContratada cumpleNormasSuperintendencia : Bool) : Bool :=
  empresaEspecializadaContratada && cumpleNormasSuperintendencia

/-- Art. 126 LSS: resolución de investigaciones de iatrogenia o mala práctica en plazo máximo de `120` días. -/
def plazoInvestigacionIatrogeniaDiasArt126 : Dias := ⟨120⟩

def investigacionMalaPracticaEnPlazoArt126 (diasTranscurridos : Dias) (concluida : Bool) : Bool :=
  concluida && decide (diasTranscurridos.valor ≤ plazoInvestigacionIatrogeniaDiasArt126.valor)

/-- Art. 127 LSS: sanción aplicable a prestadores por incumplimiento o negativa indebida. -/
def sancionPrestadorProcedeArt127
    (inobservanciaONegativaIndebida : Bool) (sancion : SancionPrestadorSaludArt127) : Bool :=
  match sancion with
  | .multa => inobservanciaONegativaIndebida
  | .suspensionContrato => inobservanciaONegativaIndebida
  | .revocatoriaAcreditacion => inobservanciaONegativaIndebida

/-- Art. 128 LSS: beneficiarios del Seguro Social Campesino acreditados con antelación mínima de
    `3` meses, sin discriminación por sexo respecto del Jefe de Familia. -/
def antelacionAcreditacionSSCMesesArt128 : Meses := ⟨3⟩

def beneficiarioCampesinoAcreditadoArt128
    (esJefeConyugeODependiente discriminacionPorSexo : Bool) (mesesAntelacion : Meses) : Bool :=
  esJefeConyugeODependiente && !discriminacionPorSexo &&
  decide (mesesAntelacion.valor ≥ antelacionAcreditacionSSCMesesArt128.valor)

/-- Art. 129 LSS: crecimiento del SSC acorde con el crecimiento de afiliados y metas presupuestarias. -/
def incorporacionAfiliadosSSCValidaArt129 (acordeConMetasPresupuestariasYSUO : Bool) : Bool :=
  acordeConMetasPresupuestariasYSUO

/-- Art. 130 LSS: derecho de libre elección de prestadores acreditados de segundo y tercer nivel en SSC. -/
def atencionCampesinaValidaArt130
    (nivel : NivelAtencionCampesinoArt140) (enDispensarioRural prestadorAcreditado : Bool) : Bool :=
  match nivel with
  | .primerNivelDispensarioRural => enDispensarioRural
  | .segundoOTercerNivelAcreditado => prestadorAcreditado

/-- Art. 131 LSS: equiparación de prestaciones de enfermedad no profesional y maternidad del SSC. -/
def equiparacionPrestacionSaludSSCArt131 (aportesFamiliaresDiferenciadosAlDia : Bool) : Bool :=
  aportesFamiliaresDiferenciadosAlDia

/-- Art. 132 LSS: tiempos de espera SSC: promoción desde `1`er mes, `6` imposiciones enfermedad
    (excepción campesino jubilado), `12` imposiciones maternidad, conservación `2` meses post-cese. -/
def imposicionesEnfermedadSSCMesesArt132 : Meses := ⟨6⟩
def imposicionesMaternidadSSCMesesArt132 : Meses := ⟨12⟩
def conservacionPostCeseSSCMesesArt132 : Meses := ⟨2⟩

def elegibleSaludCampesinaArt132
    (esPromocionAmbiental esMaternidad esCampesinoJubilado : Bool)
    (imposiciones mesesDesdeCeseOrganizacion : Meses) : Bool :=
  if decide (mesesDesdeCeseOrganizacion.valor > conservacionPostCeseSSCMesesArt132.valor) then false
  else if esPromocionAmbiental then decide (imposiciones.valor ≥ 1)
  else if esMaternidad then decide (imposiciones.valor ≥ imposicionesMaternidadSSCMesesArt132.valor)
  else esCampesinoJubilado || decide (imposiciones.valor ≥ imposicionesEnfermedadSSCMesesArt132.valor)

/-- Art. 134 LSS: pensiones de invalidez y vejez del SSC (`75 %` SMA, piso USD `100` = `10000` centavos,
    `60` imposiciones en invalidez; edad `65`–`70` años y `10` años de aportes en vejez con rebaja de
    `1` año por año diferido > `70` hasta mínimo `5` años) y auxilio de funerales (`25 %` SMA). -/
def tasaPensionInvalidezVejezSSCBpsArt134 : PuntosBase := ⟨7500⟩
def tasaAuxilioFuneralesSSCBpsArt134 : PuntosBase := ⟨2500⟩
def pisoPensionSSCCentavosArt134 : CentavosUSD := ⟨10000⟩
def imposicionesInvalidezSSCMesesArt134 : Meses := ⟨60⟩
def edadMinVejezSSCAniosArt134 : Anios := ⟨65⟩
def edadBaseDiferimientoSSCAniosArt134 : Anios := ⟨70⟩
def aniosAporteBaseVejezSSCArt134 : Anios := ⟨10⟩
def aniosAporteMinimoDiferidoSSCArt134 : Anios := ⟨5⟩

def elegibleInvalidezCampesinaArt134 (esJefeFamilia : Bool) (imposiciones : Meses) : Bool :=
  esJefeFamilia && decide (imposiciones.valor ≥ imposicionesInvalidezSSCMesesArt134.valor)

def aportesRequeridosVejezCampesinaArt134 (edad : Anios) : Anios :=
  let aniosDiferidos := if edad.valor > edadBaseDiferimientoSSCAniosArt134.valor then
    edad.valor - edadBaseDiferimientoSSCAniosArt134.valor else 0
  let rebajado := aniosAporteBaseVejezSSCArt134.valor - aniosDiferidos
  ⟨Nat.max rebajado aniosAporteMinimoDiferidoSSCArt134.valor⟩

def elegibleVejezCampesinaArt134 (esJefeFamilia : Bool) (edad aniosAporte : Anios) : Bool :=
  esJefeFamilia &&
  decide (edad.valor ≥ edadMinVejezSSCAniosArt134.valor) &&
  decide (aniosAporte.valor ≥ (aportesRequeridosVejezCampesinaArt134 edad).valor)

def pensionVejezInvalidezSSCCentavosArt134 (salarioMinimoAportacion : CentavosUSD) : CentavosUSD :=
  let calculada := aplicarPuntosBase salarioMinimoAportacion.valor tasaPensionInvalidezVejezSSCBpsArt134
  ⟨Nat.max calculada pisoPensionSSCCentavosArt134.valor⟩

def auxilioFuneralesSSCCentavosArt134 (salarioMinimoAportacion : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase salarioMinimoAportacion.valor tasaAuxilioFuneralesSSCBpsArt134⟩

/-- Art. 138 LSS: acreditación inmediata de ingresos al Fondo Presupuestario del SSC. -/
def acreditacionFondoSSCValidaArt138 (acreditadoInmediatamenteAlFondoSSC : Bool) : Bool :=
  acreditadoInmediatamenteAlFondoSSC

/-- Art. 139 LSS: tope máximo de gastos administrativos del SSC en el `4 %` (`400` bps) de ingresos. -/
def topeGastoAdminSSCBpsArt139 : PuntosBase := ⟨400⟩

def gastoAdminSSCEnTopeArt139 (ingresosFondoSSC gastoAdmin : CentavosUSD) : Bool :=
  ingresosFondoSSC.valor > 0 &&
  decide (gastoAdmin.valor * 10000 ≤ ingresosFondoSSC.valor * topeGastoAdminSSCBpsArt139.valor)

/-- Art. 140 LSS: división administrativa y compra de servicios del SSC a Salud Individual y Familiar. -/
def contratoCompraServiciosSSCValidoArt140
    (entreAdministradoraSSCYAdministradoraSalud : Bool) : Bool :=
  entreAdministradoraSSCYAdministradoraSalud

/-- Art. 142 LSS: Director de Administradora SSC (designación Consejo Directivo y causales Art. 34). -/
def directorSSCValidoArt142
    (designadoPorConsejo tituloYExperienciaAfin incurreCausalArt34 : Bool) : Bool :=
  designadoPorConsejo && tituloYExperienciaAfin && !incurreCausalArt34

/-- Art. 143 LSS: afiliación obligatoria de trabajadores de la construcción (permanentes, temporales,
    ocasionales o a prueba). -/
def afiliacionConstruccionObligatoriaArt143 (esTrabajadorEdificacionInmueble : Bool) : Bool :=
  esTrabajadorEdificacionInmueble

/-- Art. 144 LSS: excepción de afiliación en construcción para reparaciones locativas menores de `30` días. -/
def limiteReparacionLocativaExentaDiasArt144 : Dias := ⟨30⟩

def obligadoAfiliacionConstruccionArt144 (soloReparacionLocativa : Bool) (duracionObra : Dias) : Bool :=
  !soloReparacionLocativa || decide (duracionObra.valor ≥ limiteReparacionLocativaExentaDiasArt144.valor)

/-- Art. 146 LSS: obligatoriedad del carné de inscripción en el IESS para trabajadores de construcción. -/
def habilitadoTrabajoConstruccionArt146 (tieneCarneInscripcionIESS : Bool) : Bool :=
  tieneCarneInscripcionIESS

/-- Art. 147 LSS: Cédula de Inscripción Patronal previa para otorgamiento municipal de permisos de construcción. -/
def permisoConstruccionMunicipalValidoArt147 (exhibioCedulaInscripcionPatronalIESS : Bool) : Bool :=
  exhibioCedulaInscripcionPatronalIESS

/-- Art. 148 LSS: exención de aviso de entrada y salida en construcción; acreditación por planilla. -/
def acreditacionTiempoConstruccionValidaArt148 (constaEnPlanillaRemisionAportes : Bool) : Bool :=
  constaEnPlanillaRemisionAportes

/-- Art. 149 LSS: Fondo de Reserva mensual en construcción igual a la doceava parte (`1/12`) del salario. -/
def denominadorFondoReservaConstruccionArt149 : Nat := 12

def fondoReservaConstruccionCentavosArt149 (salarioPercibido : CentavosUSD) : CentavosUSD :=
  ⟨salarioPercibido.valor / denominadorFondoReservaConstruccionArt149⟩

/-- Art. 150 LSS: pago proporcional de la semana integral cuando cese antes de `5` jornadas semanales. -/
def jornadasSemanaIntegralArt150 : Nat := 5

def requierePagoProporcionalSemanaArt150 (jornadasTrabajadas : Nat) : Bool :=
  decide (jornadasTrabajadas > 0 && jornadasTrabajadas < jornadasSemanaIntegralArt150)

/-- Art. 151 LSS: obligación mensual de bancos, mutualistas y municipalidades de informar créditos y permisos. -/
def reporteMensualConstruccionIESSValidoArt151 (remitioReporteMensualAIESS : Bool) : Bool :=
  remitioReporteMensualAIESS

/-- Art. 152 LSS: aceptación de afiliación voluntaria de mayores de edad no obligados en el Art. 2. -/
def afiliacionVoluntariaAdmisibleArt152
    (esMayorDeEdad obligadoPorArt2 cumpleRequisitosReglamento : Bool) : Bool :=
  esMayorDeEdad && !obligadoPorArt2 && cumpleRequisitosReglamento

/-- Art. 153 LSS: base de aportación del afiliado voluntario no inferior al salario mínimo de aportación. -/
def baseAportacionVoluntariaValidaArt153 (ingresoDeclarado salarioMinimoAportacion : CentavosUSD) : Bool :=
  decide (ingresoDeclarado.valor ≥ salarioMinimoAportacion.valor)

/-- Art. 154 LSS: equiparación de cobertura del afiliado voluntario en IVM, Riesgos del Trabajo y Salud. -/
def coberturaAfiliadoVoluntarioArt154 (esContingenciaIVMRiesgosOSalud : Bool) : Bool :=
  esContingenciaIVMRiesgosOSalud

/-- Art. 156 LSS: cobertura de lesiones/accidentes laborales e in itinere, excluyendo dolo o
    imprudencia temeraria del afiliado y enfermedades excluidas reglamentariamente. -/
def eventoCubiertoRiesgosTrabajoArt156
    (conOcasionTrabajoOInItinere doloOImprudenciaTemeraria enfermedadExcluida : Bool) : Bool :=
  conOcasionTrabajoOInItinere && !doloOImprudenciaTemeraria && !enfermedadExcluida

/-- Art. 158 LSS: pago patronal del `100 %` (`10000` bps) de remuneración el primer mes y relevo
    de responsabilidad patronal del CT salvo culpa grave. -/
def porcentajeRemuneracionPrimerMesRTBpsArt158 : PuntosBase := ⟨10000⟩

def montoPrimerMesRiesgosTrabajoCentavosArt158 (remuneracionMensual : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase remuneracionMensual.valor porcentajeRemuneracionPrimerMesRTBpsArt158⟩

def relevoResponsabilidadPatronalRTArt158 (aseguradoEnIESS culpaGravePatrono : Bool) : Bool :=
  aseguradoEnIESS && !culpaGravePatrono

/-- Art. 159 LSS: financiamiento de Riesgos del Trabajo con aporte patronal obligatorio del `0.5 %` (`50` bps). -/
def aportePatronalRTBpsArt159 : PuntosBase := ⟨50⟩

def aportePatronalRiesgosTrabajoCentavosArt159 (materiaGravada : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase materiaGravada.valor aportePatronalRTBpsArt159⟩

/-- Art. 160 LSS: acreditación inmediata del aporte de Riesgos del Trabajo en su Fondo Presupuestario. -/
def acreditacionFondoRTValidaArt160 (acreditadoInmediatamenteAlFondoRT : Bool) : Bool :=
  acreditadoInmediatamenteAlFondoRT

/-- Art. 161 LSS: separación de aseguramiento/compra, atención médica y entrega de prestaciones monetarias. -/
def separacionFuncionesRTValidaArt161
    (aseguramientoPorAdminRT prestacionMonetariaPorAseguradora : Bool) : Bool :=
  aseguramientoPorAdminRT && prestacionMonetariaPorAseguradora

/-- Art. 162 LSS: tope de gastos administrativos de Riesgos del Trabajo en `4 %` (`400` bps) de ingresos. -/
def topeGastoAdminRTBpsArt162 : PuntosBase := ⟨400⟩

def gastoAdminRTEnTopeArt162 (ingresosFondoRT gastoAdmin : CentavosUSD) : Bool :=
  ingresosFondoRT.valor > 0 &&
  decide (gastoAdmin.valor * 10000 ≤ ingresosFondoRT.valor * topeGastoAdminRTBpsArt162.valor)

/-- Art. 163 LSS: Director de Administradora de Riesgos del Trabajo (libre remoción y causales Art. 34). -/
def directorRTValidoArt163
    (designadoPorConsejo tituloYExperienciaAfin incurreCausalArt34 : Bool) : Bool :=
  designadoPorConsejo && tituloYExperienciaAfin && !incurreCausalArt34

/-- Art. 164 LSS: régimen mixto de pensiones y patrimonio independiente para reservas de transición. -/
def patrimonioTransicionSeparadoValidoArt164 (patrimonioIndependienteConReservas : Bool) : Bool :=
  patrimonioIndependienteConReservas

/-- Art. 166 LSS: financiamiento separado de prestaciones básicas solidarias y asistenciales no contributivas. -/
def financiamientoFondoPensionesValidoArt166
    (esPrestacionAsistencial financiadaPorEstado financiadaPorAportes : Bool) : Bool :=
  if esPrestacionAsistencial then financiadaPorEstado else financiadaPorAportes

/-- Art. 168 LSS: gastos administrativos de Administradora de Pensiones limitados al `4 %` (`400` bps)
    del fondo presupuestario (excluidos aportes personales a cuenta de ahorro individual). -/
def topeGastoAdminPensionesBpsArt168 : PuntosBase := ⟨400⟩

def gastoAdminPensionesEnTopeArt168
    (ingresosFondoSinAhorroIndividual gastoAdmin : CentavosUSD) : Bool :=
  ingresosFondoSinAhorroIndividual.valor > 0 &&
  decide (gastoAdmin.valor * 10000 ≤
          ingresosFondoSinAhorroIndividual.valor * topeGastoAdminPensionesBpsArt168.valor)

/-- Art. 169 LSS: Director de Administradora de Pensiones designado por Consejo Directivo con
    experiencia actuarial, económica o financiera. -/
def directorPensionesValidoArt169
    (designadoPorConsejo tituloYExperienciaActuarialOFinanciera : Bool) : Bool :=
  designadoPorConsejo && tituloYExperienciaActuarialOFinanciera

/-- Art. 170 LSS: régimen aplicable a cesantía según edad (< `40`, `40`–`49` con opción mixta, o `≥ 50` transición). -/
def edadLimiteCesantiaPolizaArt170 : Anios := ⟨40⟩
def edadTransicionCesantiaArt170 : Anios := ⟨50⟩

def regimenCesantiaAplicableArt170
    (edad : Anios) (ingresoPosteriorVigencia optoSistemaMixto : Bool) : RegimenCesantiaEdadArt170 :=
  if ingresoPosteriorVigencia || decide (edad.valor < edadLimiteCesantiaPolizaArt170.valor) then
    .polizaSeguroColectivo
  else if decide (edad.valor < edadTransicionCesantiaArt170.valor) && optoSistemaMixto then
    .polizaSeguroColectivo
  else
    .cesantiaRegimenTransicionArts283a285

/-- Art. 172 LSS: incorporación obligatoria al régimen mixto de menores de `40` años y nuevos ingresos
    al mercado laboral (excepto campesinos del SSC y respetando derechos adquiridos). -/
def edadLimiteRegimenMixtoObligatorioArt172 : Anios := ⟨40⟩

def obligadoARegimenMixtoArt172
    (edad : Anios) (primerIngresoLaboral esCampesinoSSC tieneDerechoJubilacionPrevio : Bool) : Bool :=
  !esCampesinoSSC && !tieneDerechoJubilacionPrevio &&
  (primerIngresoLaboral || decide (edad.valor < edadLimiteRegimenMixtoObligatorioArt172.valor))

/-- Art. 177 LSS: aportación sobre el tramo de remuneración que excede de `500` dólares USD. -/
def umbralTramoExcedenteUSDArt177 : DolaresUSD := ⟨500⟩

def montoTramoExcedente500USDArt177 (remuneracionMensual : DolaresUSD) : DolaresUSD :=
  if remuneracionMensual.valor > umbralTramoExcedenteUSDArt177.valor then
    ⟨remuneracionMensual.valor - umbralTramoExcedenteUSDArt177.valor⟩
  else ⟨0⟩

/-- Art. 178 LSS: habilitación de opción para quienes aporten sobre remuneración ≤ `165` dólares USD. -/
def limitePrimerTramoUSDArt178 : DolaresUSD := ⟨165⟩

def elegibleOpcionPrimerTramoArt178 (remuneracionImponible : DolaresUSD) : Bool :=
  decide (remuneracionImponible.valor ≤ limitePrimerTramoUSDArt178.valor)

/-- Art. 180 LSS: actualización anual al inicio de cada ejercicio según variación del Índice Medio de Salarios. -/
def montoActualizadoIMSArt180 (montoAnterior variacionBps : Nat) : Nat :=
  montoAnterior + (montoAnterior * variacionBps) / 10000

/-- Art. 181 LSS: tramo obligatorio en régimen de solidaridad intergeneracional hasta `165` dólares USD. -/
def limiteTramoSolidarioUSDArt181 : DolaresUSD := ⟨165⟩

def baseImponibleTramoSolidarioUSDArt181 (remuneracionImponible : DolaresUSD) : DolaresUSD :=
  ⟨Nat.min remuneracionImponible.valor limiteTramoSolidarioUSDArt181.valor⟩

/-- Art. 186 LSS: jubilación por incapacidad total y permanente:
    - en actividad: `≥ 60` imposiciones con al menos `6` inmediatamente previas;
    - dentro de `2` años post-cese: `≥ 120` imposiciones y sin otra pensión jubilar;
    - definición de invalidez: incapacidad de procurarse ≥ `50 %` (`5000` bps) de remuneración análoga. -/
def imposicionesActividadInvalidezMesesArt186 : Meses := ⟨60⟩
def imposicionesPreviasInvalidezMesesArt186 : Meses := ⟨6⟩
def plazoPostCeseInvalidezAniosArt186 : Anios := ⟨2⟩
def imposicionesPostCeseInvalidezMesesArt186 : Meses := ⟨120⟩
def umbralCapacidadGananciaBpsArt186 : PuntosBase := ⟨5000⟩

def configuraInvalidezEconomicaArt186
    (remuneracionProcurable remuneracionTrabajadorSanoAnalogo : CentavosUSD) : Bool :=
  remuneracionTrabajadorSanoAnalogo.valor > 0 &&
  decide (remuneracionProcurable.valor * 10000 <
          remuneracionTrabajadorSanoAnalogo.valor * umbralCapacidadGananciaBpsArt186.valor)

def elegibleJubilacionIncapacidadTotalArt186
    (enActividadOInactividadCompensada : Bool)
    (aniosDesdeCese : Anios) (imposicionesTotales imposicionesInmediatasPrevias : Meses)
    (otraPensionJubilarNoAhorro : Bool) : Bool :=
  if enActividadOInactividadCompensada then
    decide (imposicionesTotales.valor ≥ imposicionesActividadInvalidezMesesArt186.valor &&
            imposicionesInmediatasPrevias.valor ≥ imposicionesPreviasInvalidezMesesArt186.valor)
  else
    !otraPensionJubilarNoAhorro &&
    decide (aniosDesdeCese.valor ≤ plazoPostCeseInvalidezAniosArt186.valor &&
            imposicionesTotales.valor ≥ imposicionesPostCeseInvalidezMesesArt186.valor)

/-- Art. 189 LSS: subsidio transitorio por incapacidad: `≥ 60` imposiciones con `6` previas, cese
    forzoso, excluido de Riesgos del Trabajo y duración máxima de `1` año (`12` meses). -/
def imposicionesSubsidioMesesArt189 : Meses := ⟨60⟩
def imposicionesPreviasSubsidioMesesArt189 : Meses := ⟨6⟩
def duracionMaxSubsidioMesesArt189 : Meses := ⟨12⟩

def elegibleYEnPlazoSubsidioIncapacidadArt189
    (imposicionesTotales imposicionesPrevias mesesDuracion : Meses)
    (ceseForzoso amparadoPorRiesgosTrabajo cumpleRehabilitacion : Bool) : Bool :=
  !amparadoPorRiesgosTrabajo && ceseForzoso && cumpleRehabilitacion &&
  decide (imposicionesTotales.valor ≥ imposicionesSubsidioMesesArt189.valor) &&
  decide (imposicionesPrevias.valor ≥ imposicionesPreviasSubsidioMesesArt189.valor) &&
  decide (mesesDuracion.valor ≤ duracionMaxSubsidioMesesArt189.valor)

/-- Art. 190 LSS: exclusiones de incapacidad total (embriaguez, psicotrópicos sin prescripción
    especialista, autolesiones, intento de suicidio, delito intencional ejecutoriado). -/
def excluidoIncapacidadTotalArt190
    (embriaguez psicotropicoSinPrescripcion lesionAutoinfligida intentoSuicidio delitoIntencionalEjecutoriado : Bool) : Bool :=
  embriaguez || psicotropicoSinPrescripcion || lesionAutoinfligida ||
  intentoSuicidio || delitoIntencionalEjecutoriado

/-- Art. 191 LSS: exámenes médicos periódicos obligatorios bajo pena de suspensión inmediata y cese
    del subsidio si desaparece la incapacidad. -/
def mantieneSubsidioIncapacidadArt191
    (asisteAExamenesPeriodicos persisteIncapacidad : Bool) : Bool :=
  asisteAExamenesPeriodicos && persisteIncapacidad

/-- Art. 192 LSS: calificación de invalidez total si el subsidio subsiste hasta la edad mínima de
    jubilación ordinaria. -/
def puedeSolicitarInvalidezTotalAlCumplirEdadArt192
    (subsisteIncapacidadHastaEdadMinima : Bool) : Bool :=
  subsisteIncapacidadHastaEdadMinima

/-- Art. 193 LSS: causante de montepío (jubilado en goce de pensión o activo con `≥ 60` imposiciones). -/
def imposicionesCausanteMontepioMesesArt193 : Meses := ⟨60⟩

def causaDerechoMontepioArt193 (eraJubilado : Bool) (imposicionesActivo : Meses) : Bool :=
  eraJubilado || decide (imposicionesActivo.valor ≥ imposicionesCausanteMontepioMesesArt193.valor)

/-- Art. 195 LSS: pensión de orfandad para hijos hasta alcanzar los `18` años de edad. -/
def edadLimiteOrfandadAniosArt195 : Anios := ⟨18⟩

def elegiblePensionOrfandadArt195 (esHijoCausante : Bool) (edad : Anios) : Bool :=
  esHijoCausante && decide (edad.valor < edadLimiteOrfandadAniosArt195.valor)

/-- Art. 196 LSS: montepío subsidiario para padres que vivieron a cargo del causante a falta de
    cónyuge/conviviente e hijos con derecho. -/
def elegibleMontepioPadresArt196
    (existeViudaConvivienteOHijosConDerecho vivieronACargoCausante : Bool) : Bool :=
  !existeViudaConvivienteOHijosConDerecho && vivieronACargoCausante

/-- Art. 197 LSS: subsidio para funerales de jubilado o afiliado con al menos `6` imposiciones dentro
    de los últimos `12` meses anteriores al fallecimiento. -/
def imposicionesFuneralesMesesArt197 : Meses := ⟨6⟩
def ventanaFuneralesMesesArt197 : Meses := ⟨12⟩

def causaSubsidioFuneralesArt197
    (eraJubilado : Bool) (imposicionesEnVentana mesesVentanaObservada : Meses) : Bool :=
  eraJubilado ||
  (decide (mesesVentanaObservada.valor ≤ ventanaFuneralesMesesArt197.valor) &&
   decide (imposicionesEnVentana.valor ≥ imposicionesFuneralesMesesArt197.valor))

/-- Art. 198 LSS: orden de prelación de beneficiarios del subsidio para funerales. -/
def legitimadoSubsidioFuneralesArt198
    (esDerechohabienteViudezUOrfandad existenDerechohabientes acreditoPagoFuneral : Bool) : Bool :=
  esDerechohabienteViudezUOrfandad || (!existenDerechohabientes && acreditoPagoFuneral)

/-- Art. 199 LSS: base de cálculo en el régimen solidario: promedio últimos `10` años limitado al
    promedio de `20` mejores años incrementado en `5 %` (`500` bps), o el de `20` mejores años si es mayor. -/
def incrementoTope20MejoresAniosBpsArt199 : PuntosBase := ⟨500⟩

def baseCalculoPensionSolidariaArt199
    (promedioUltimos10Anios promedio20MejoresAnios : CentavosUSD) : CentavosUSD :=
  let tope20 := promedio20MejoresAnios.valor +
    aplicarPuntosBase promedio20MejoresAnios.valor incrementoTope20MejoresAniosBpsArt199
  let limitado := Nat.min promedioUltimos10Anios.valor tope20
  ⟨Nat.max limitado promedio20MejoresAnios.valor⟩

/-- Art. 200 LSS: mejora del `50 %` (`5000` bps) sobre remuneraciones imponibles en el régimen
    solidario para afiliados acogidos a la opción del Art. 178, hasta el máximo imponible. -/
def mejoraOpcionSolidarioBpsArt200 : PuntosBase := ⟨5000⟩

def remuneracionMejoradaArt200
    (remuneracionSolidaria maximoImponibleSolidario : CentavosUSD) : CentavosUSD :=
  let incrementada := remuneracionSolidaria.valor +
    aplicarPuntosBase remuneracionSolidaria.valor mejoraOpcionSolidarioBpsArt200
  ⟨Nat.min incrementada maximoImponibleSolidario.valor⟩

/-- Art. 202 LSS: pensión de jubilación por invalidez equivalente al `50 %` (`5000` bps) de la base
    de cálculo, cualquiera sea el tiempo que exceda de `5` años de imposiciones. -/
def tasaInvalidezBpsArt202 : PuntosBase := ⟨5000⟩
def minAniosInvalidezArt202 : Anios := ⟨5⟩

def pensionInvalidezCentavosArt202 (baseCalculo : CentavosUSD) (aniosImposiciones : Anios) : CentavosUSD :=
  if aniosImposiciones.valor > minAniosInvalidezArt202.valor then
    ⟨aplicarPuntosBase baseCalculo.valor tasaInvalidezBpsArt202⟩
  else ⟨0⟩

/-- Art. 203 LSS: renta mensual total de montepío equivalente al `65 %` (`6500` bps) de la base de
    cálculo a la muerte del afiliado con al menos `60` imposiciones mensuales. -/
def imposicionesMinMontepioMesesArt203 : Meses := ⟨60⟩
def tasaMontepioBpsArt203 : PuntosBase := ⟨6500⟩

def rentaTotalMontepioCentavosArt203
    (baseCalculo : CentavosUSD) (imposiciones : Meses) : CentavosUSD :=
  if imposiciones.valor ≥ imposicionesMinMontepioMesesArt203.valor then
    ⟨aplicarPuntosBase baseCalculo.valor tasaMontepioBpsArt203⟩
  else ⟨0⟩

/-- Art. 205 LSS: prestación asistencial no contributiva para personas carentes de recursos con
    `70` o más años de edad o con incapacidad absoluta y permanente a cualquier edad. -/
def edadAsistencialVejezAniosArt205 : Anios := ⟨70⟩

def elegiblePrestacionAsistencialArt205
    (careceRecursosSubsistencia : Bool) (edad : Anios) (incapacidadAbsolutaYPermanente : Bool) : Bool :=
  careceRecursosSubsistencia &&
  (incapacidadAbsolutaYPermanente || decide (edad.valor ≥ edadAsistencialVejezAniosArt205.valor))

/-- Art. 206 LSS: ahorro individual obligatorio sobre el tramo de remuneración que exceda de `165` USD
    hasta `500` USD (o el tramo opcional del Art. 178). -/
def minTramoAhorroIndividualUSDArt206 : DolaresUSD := ⟨165⟩
def maxTramoAhorroIndividualUSDArt206 : DolaresUSD := ⟨500⟩

def baseImponibleAhorroIndividualUSDArt206 (remuneracionImponible : DolaresUSD) : DolaresUSD :=
  if remuneracionImponible.valor ≤ minTramoAhorroIndividualUSDArt206.valor then ⟨0⟩
  else
    let tope := Nat.min remuneracionImponible.valor maxTramoAhorroIndividualUSDArt206.valor
    ⟨tope - minTramoAhorroIndividualUSDArt206.valor⟩

/-- Art. 208 LSS: recaudación nominada por el IESS de aportes al ahorro individual bajo iguales plazos y sanciones. -/
def recaudacionNominadaAhorroValidaArt208 (recaudadaPorIESSFormaNominada : Bool) : Bool :=
  recaudadaPorIESSFormaNominada

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque02 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-103", categoria := .no_operativa, resumen := "Unidad declarada inconstitucional en el corpus oficial; sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Prestaciones por enfermedad; subsidio monetario exclusivo para el afiliado.", funcionesAsociadas := ["derechoSubsidioEnfermedadArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Prestaciones de maternidad, subsidio de descanso y salud del hijo hasta los 18 años.", funcionesAsociadas := ["edadPrimerAnioHijoArt105", "edadLimiteSaludHijoArt105", "coberturaMaternidadEHijoArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Cargo patronal del 50 % en los 3 primeros días de enfermedad no profesional.", funcionesAsociadas := ["porcentajeEmpleadorPrimerosDiasBpsArt106", "primerosDiasEnfermedadEmpleadorArt106", "pagoEmpleadorEnfermedadCentavosArt106"] }
  , { unidadId := "art-107", categoria := .regla_derrotable, resumen := "Tiempos de espera (6/12 meses, 2 meses post-cese, emergencia día 1 y D.G. Tercera 3 meses).", funcionesAsociadas := ["imposicionesEnfermedadMesesArt107", "imposicionesMaternidadMesesArt107", "conservacionPostCeseMesesArt107", "mesesEsperaDG3Art107", "elegiblePrestacionSaludArt107", "elegibleBeneficiosDG3Art107"] }
  , { unidadId := "art-108", categoria := .definicion, resumen := "División administrativa de aseguramiento, compra de servicios y entrega de prestaciones.", funcionesAsociadas := ["ProcesoSeguroSaludArt108"] }
  , { unidadId := "art-109", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "Asignación de aseguramiento y compra a la Dirección de Salud y prestación a acreditados.", funcionesAsociadas := ["asignacionProcesoSaludValidaArt110"] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "Compra de servicios de salud mediante convenios con cargo al Fondo Presupuestario.", funcionesAsociadas := ["compraServiciosSaludValidaArt111"] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Competencias de aseguramiento colectivo, acreditación, calidad y subsidios en Salud.", funcionesAsociadas := ["competenciaAdministradoraSaludArt112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "Designación, requisitos y causales de destitución del Director de Salud.", funcionesAsociadas := ["directorSaludValidoArt113"] }
  , { unidadId := "art-114", categoria := .definicion, resumen := "Catálogo de prestadores de servicios de salud acreditados y contratados.", funcionesAsociadas := ["PrestadorServiciosSaludArt114"] }
  , { unidadId := "art-115", categoria := .regla_determinista, resumen := "Unidades médicas autónomas, director técnico médico y estímulo variable no automático.", funcionesAsociadas := ["unidadMedicaIESSValidaArt115"] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "Libre elección de prestador y prohibición de cobro adicional al asegurado.", funcionesAsociadas := ["atencionLibreEleccionValidaArt116"] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "Aportación obligatoria de hasta 10 % para Salud cubriendo hijos hasta los 18 años.", funcionesAsociadas := ["topeAportacionSaludBpsArt117", "edadLimiteHijosSaludArt117", "aporteYCoberturaFamiliarSaludValidaArt117"] }
  , { unidadId := "art-118", categoria := .no_operativa, resumen := "Remisión normativa a reglas generales de materia gravada y base presuntiva.", funcionesAsociadas := [] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Recaudación por el IESS y acreditación inmediata al Fondo Presupuestario de Salud.", funcionesAsociadas := ["acreditacionFondoSaludValidaArt119"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Tope del 4 % de los ingresos del Fondo de Salud para gastos administrativos.", funcionesAsociadas := ["topeGastoAdminSaludBpsArt120", "gastoAdminSaludEnTopeArt120"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Presupuesto por actividad, equilibrio financiero anual y reaseguro catastrófico.", funcionesAsociadas := ["gestionPresupuestariaUnidadMedicaValidaArt121"] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "Prohibición de trasladar fondos de otros seguros para cubrir déficit de unidades médicas.", funcionesAsociadas := ["coberturaDeficitUnidadMedicaPermitidaArt122"] }
  , { unidadId := "art-123", categoria := .regla_determinista, resumen := "Aprobación del Tarifario y límites de cobertura por el Consejo Directivo.", funcionesAsociadas := ["prestacionSujetaATarifarioArt123"] }
  , { unidadId := "art-124", categoria := .regla_determinista, resumen := "Revisión periódica de acreditación de prestadores según calidad y satisfacción.", funcionesAsociadas := ["renovacionAcreditacionPrestadorValidaArt124"] }
  , { unidadId := "art-125", categoria := .regla_determinista, resumen := "Auditoría médica obligatoria mediante empresas especializadas contratadas.", funcionesAsociadas := ["auditoriaMedicaValidaArt125"] }
  , { unidadId := "art-126", categoria := .regla_determinista, resumen := "Investigación de iatrogenia o mala práctica resuelta en máximo 120 días.", funcionesAsociadas := ["plazoInvestigacionIatrogeniaDiasArt126", "investigacionMalaPracticaEnPlazoArt126"] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Sanciones de multa, suspensión o revocatoria a prestadores incumplidos.", funcionesAsociadas := ["SancionPrestadorSaludArt127", "sancionPrestadorProcedeArt127"] }
  , { unidadId := "art-128", categoria := .regla_determinista, resumen := "Beneficiarios del Seguro Social Campesino acreditados con 3 meses de antelación.", funcionesAsociadas := ["antelacionAcreditacionSSCMesesArt128", "beneficiarioCampesinoAcreditadoArt128"] }
  , { unidadId := "art-129", categoria := .regla_determinista, resumen := "Incorporación de afiliados campesinos sujeta a crecimiento de afiliados y presupuesto.", funcionesAsociadas := ["incorporacionAfiliadosSSCValidaArt129"] }
  , { unidadId := "art-130", categoria := .regla_determinista, resumen := "Atención de salud campesina y libre elección en segundo y tercer nivel.", funcionesAsociadas := ["NivelAtencionCampesinoArt140", "atencionCampesinaValidaArt130"] }
  , { unidadId := "art-131", categoria := .regla_determinista, resumen := "Equiparación de prestaciones de enfermedad y maternidad del SSC al Seguro de Salud.", funcionesAsociadas := ["equiparacionPrestacionSaludSSCArt131"] }
  , { unidadId := "art-132", categoria := .regla_derrotable, resumen := "Tiempos de espera SSC (1 mes promoción, 6 enfermedad, 12 maternidad, 2 meses post-cese).", funcionesAsociadas := ["imposicionesEnfermedadSSCMesesArt132", "imposicionesMaternidadSSCMesesArt132", "conservacionPostCeseSSCMesesArt132", "elegibleSaludCampesinaArt132"] }
  , { unidadId := "art-133", categoria := .no_operativa, resumen := "Remisión programática al Reglamento General sobre ampliación de viudez y orfandad SSC.", funcionesAsociadas := [] }
  , { unidadId := "art-134", categoria := .regla_determinista, resumen := "Pensiones SSC (75 % SMA, piso USD 100, 60 imp. invalidez, 65–70 años y 10–5 años vejez) y funerales 25 %.", funcionesAsociadas := ["tasaPensionInvalidezVejezSSCBpsArt134", "tasaAuxilioFuneralesSSCBpsArt134", "pisoPensionSSCCentavosArt134", "imposicionesInvalidezSSCMesesArt134", "edadMinVejezSSCAniosArt134", "edadBaseDiferimientoSSCAniosArt134", "aniosAporteBaseVejezSSCArt134", "aniosAporteMinimoDiferidoSSCArt134", "elegibleInvalidezCampesinaArt134", "aportesRequeridosVejezCampesinaArt134", "elegibleVejezCampesinaArt134", "pensionVejezInvalidezSSCCentavosArt134", "auxilioFuneralesSSCCentavosArt134"] }
  , { unidadId := "art-135", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-136", categoria := .no_operativa, resumen := "Remisión pura al artículo 5 sobre financiamiento del Seguro Social Campesino.", funcionesAsociadas := [] }
  , { unidadId := "art-137", categoria := .no_operativa, resumen := "Remisión normativa a materia gravada, BPA y último inciso del artículo 15.", funcionesAsociadas := [] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Acreditación inmediata de aportes y contribuciones en el Fondo Presupuestario del SSC.", funcionesAsociadas := ["acreditacionFondoSSCValidaArt138"] }
  , { unidadId := "art-139", categoria := .regla_determinista, resumen := "Tope máximo del 4 % de los ingresos del Fondo del SSC para gastos administrativos.", funcionesAsociadas := ["topeGastoAdminSSCBpsArt139", "gastoAdminSSCEnTopeArt139"] }
  , { unidadId := "art-140", categoria := .regla_determinista, resumen := "División de niveles en SSC y contratación entre Administradoras Campesina y de Salud.", funcionesAsociadas := ["contratoCompraServiciosSSCValidoArt140"] }
  , { unidadId := "art-141", categoria := .definicion, resumen := "Definición de competencias de la Dirección del Seguro Social Campesino.", funcionesAsociadas := ["RolOrganicoCampesinoArt141"] }
  , { unidadId := "art-142", categoria := .regla_determinista, resumen := "Designación, requisitos y destitución del Director del Seguro Social Campesino.", funcionesAsociadas := ["directorSSCValidoArt142"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Afiliación obligatoria de trabajadores de la construcción permanentes u ocasionales.", funcionesAsociadas := ["afiliacionConstruccionObligatoriaArt143"] }
  , { unidadId := "art-144", categoria := .regla_derrotable, resumen := "Trabajadores de construcción y excepción de reparaciones locativas menores de 30 días.", funcionesAsociadas := ["limiteReparacionLocativaExentaDiasArt144", "obligadoAfiliacionConstruccionArt144"] }
  , { unidadId := "art-145", categoria := .definicion, resumen := "Definición de empleador de la construcción en ejecución de obras de edificación.", funcionesAsociadas := ["RolEmpleadorConstruccionArt145"] }
  , { unidadId := "art-146", categoria := .regla_determinista, resumen := "Obligación de carné de inscripción en el IESS para trabajadores de la construcción.", funcionesAsociadas := ["habilitadoTrabajoConstruccionArt146"] }
  , { unidadId := "art-147", categoria := .regla_determinista, resumen := "Cédula de inscripción patronal obligatoria previa a permisos municipales de construcción.", funcionesAsociadas := ["permisoConstruccionMunicipalValidoArt147"] }
  , { unidadId := "art-148", categoria := .regla_determinista, resumen := "Exención de avisos de entrada/salida y acreditación por planilla en construcción.", funcionesAsociadas := ["acreditacionTiempoConstruccionValidaArt148"] }
  , { unidadId := "art-149", categoria := .regla_determinista, resumen := "Remisión mensual de la doceava parte (1/12) del salario por Fondo de Reserva en construcción.", funcionesAsociadas := ["denominadorFondoReservaConstruccionArt149", "fondoReservaConstruccionCentavosArt149"] }
  , { unidadId := "art-150", categoria := .regla_determinista, resumen := "Pago proporcional de semana integral cuando cese antes de 5 jornadas semanales.", funcionesAsociadas := ["jornadasSemanaIntegralArt150", "requierePagoProporcionalSemanaArt150"] }
  , { unidadId := "art-151", categoria := .regla_determinista, resumen := "Reportes mensuales obligatorios de bancos y municipalidades sobre créditos y permisos.", funcionesAsociadas := ["reporteMensualConstruccionIESSValidoArt151"] }
  , { unidadId := "art-152", categoria := .regla_determinista, resumen := "Admisibilidad de afiliación voluntaria de mayores de edad no obligados en el Art. 2.", funcionesAsociadas := ["afiliacionVoluntariaAdmisibleArt152"] }
  , { unidadId := "art-153", categoria := .regla_determinista, resumen := "Base de aportación del afiliado voluntario no inferior al salario mínimo de aportación.", funcionesAsociadas := ["baseAportacionVoluntariaValidaArt153"] }
  , { unidadId := "art-154", categoria := .regla_determinista, resumen := "Cobertura del afiliado voluntario en invalidez, vejez, muerte, riesgos y salud.", funcionesAsociadas := ["coberturaAfiliadoVoluntarioArt154"] }
  , { unidadId := "art-155", categoria := .definicion, resumen := "Objeto de prevención, reparación, rehabilitación y reinserción en Riesgos del Trabajo.", funcionesAsociadas := ["EjeSeguroRiesgosTrabajoArt155"] }
  , { unidadId := "art-156", categoria := .regla_derrotable, resumen := "Cobertura de accidentes laborales e in itinere salvo dolo o imprudencia temeraria.", funcionesAsociadas := ["eventoCubiertoRiesgosTrabajoArt156"] }
  , { unidadId := "art-157", categoria := .definicion, resumen := "Catálogo de prestaciones básicas del Seguro General de Riesgos del Trabajo.", funcionesAsociadas := ["PrestacionBasicaRiesgosTrabajoArt157"] }
  , { unidadId := "art-158", categoria := .regla_derrotable, resumen := "Pago del 100 % el primer mes y relevo de responsabilidad patronal salvo culpa grave.", funcionesAsociadas := ["porcentajeRemuneracionPrimerMesRTBpsArt158", "montoPrimerMesRiesgosTrabajoCentavosArt158", "relevoResponsabilidadPatronalRTArt158"] }
  , { unidadId := "art-159", categoria := .regla_determinista, resumen := "Aporte patronal obligatorio del 0,5 % (50 bps) sobre materia gravada para Riesgos del Trabajo.", funcionesAsociadas := ["aportePatronalRTBpsArt159", "aportePatronalRiesgosTrabajoCentavosArt159"] }
  , { unidadId := "art-160", categoria := .regla_determinista, resumen := "Acreditación inmediata del aporte patronal en el Fondo de Riesgos del Trabajo.", funcionesAsociadas := ["acreditacionFondoRTValidaArt160"] }
  , { unidadId := "art-161", categoria := .regla_determinista, resumen := "Separación funcional de aseguramiento, prestaciones médicas y monetarias en Riesgos.", funcionesAsociadas := ["separacionFuncionesRTValidaArt161"] }
  , { unidadId := "art-162", categoria := .regla_determinista, resumen := "Tope máximo del 4 % de ingresos del Fondo para gastos administrativos en Riesgos.", funcionesAsociadas := ["topeGastoAdminRTBpsArt162", "gastoAdminRTEnTopeArt162"] }
  , { unidadId := "art-163", categoria := .regla_determinista, resumen := "Designación, requisitos y destitución del Director de Riesgos del Trabajo.", funcionesAsociadas := ["directorRTValidoArt163"] }
  , { unidadId := "art-164", categoria := .regla_determinista, resumen := "Régimen mixto de pensiones y separación patrimonial de reservas de transición.", funcionesAsociadas := ["patrimonioTransicionSeparadoValidoArt164"] }
  , { unidadId := "art-165", categoria := .definicion, resumen := "Catálogo de prestaciones del régimen mixto de invalidez, vejez y muerte.", funcionesAsociadas := ["PrestacionRegimenMixtoArt165"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Financiamiento diferenciado entre solidaridad intergeneracional y prestaciones asistenciales.", funcionesAsociadas := ["financiamientoFondoPensionesValidoArt166"] }
  , { unidadId := "art-167", categoria := .no_operativa, resumen := "Unidad declarada inconstitucional en el corpus oficial; sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Tope del 4 % del fondo presupuestario de pensiones para gastos administrativos.", funcionesAsociadas := ["topeGastoAdminPensionesBpsArt168", "gastoAdminPensionesEnTopeArt168"] }
  , { unidadId := "art-169", categoria := .regla_determinista, resumen := "Requisitos y designación del Director de la Administradora del Sistema de Pensiones.", funcionesAsociadas := ["directorPensionesValidoArt169"] }
  , { unidadId := "art-170", categoria := .regla_determinista, resumen := "Reglas de cesantía según edad (< 40, 40–49 con opción mixta, o ≥ 50 en transición).", funcionesAsociadas := ["RegimenCesantiaEdadArt170", "edadLimiteCesantiaPolizaArt170", "edadTransicionCesantiaArt170", "regimenCesantiaAplicableArt170"] }
  , { unidadId := "art-171", categoria := .no_operativa, resumen := "Declaración principista general del alcance del régimen mixto de pensiones.", funcionesAsociadas := [] }
  , { unidadId := "art-172", categoria := .regla_determinista, resumen := "Sujeción obligatoria al régimen mixto para menores de 40 años y nuevos ingresos laborales.", funcionesAsociadas := ["edadLimiteRegimenMixtoObligatorioArt172", "obligadoARegimenMixtoArt172"] }
  , { unidadId := "art-173", categoria := .definicion, resumen := "Combinación de pilares solidario intergeneracional y ahorro individual obligatorio.", funcionesAsociadas := ["PilarSistemaPensionesArt173"] }
  , { unidadId := "art-174", categoria := .definicion, resumen := "Definición del régimen de jubilación por solidaridad intergeneracional.", funcionesAsociadas := ["PilarSistemaPensionesArt173"] }
  , { unidadId := "art-175", categoria := .definicion, resumen := "Definición del régimen de jubilación por ahorro individual obligatorio.", funcionesAsociadas := ["PilarSistemaPensionesArt173"] }
  , { unidadId := "art-176", categoria := .no_operativa, resumen := "Unidad declarada inconstitucional en el corpus oficial; sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Aportación por el tramo de remuneración que exceda de 500 dólares USD.", funcionesAsociadas := ["umbralTramoExcedenteUSDArt177", "montoTramoExcedente500USDArt177"] }
  , { unidadId := "art-178", categoria := .regla_determinista, resumen := "Habilitación de opción para remuneraciones imponibles hasta el límite de 165 dólares USD.", funcionesAsociadas := ["limitePrimerTramoUSDArt178", "elegibleOpcionPrimerTramoArt178"] }
  , { unidadId := "art-179", categoria := .no_operativa, resumen := "Remisión reglamentaria al IESS sobre ejercicio de derechos de opción.", funcionesAsociadas := [] }
  , { unidadId := "art-180", categoria := .regla_determinista, resumen := "Actualización anual de montos legales según la variación del Índice Medio de Salarios.", funcionesAsociadas := ["montoActualizadoIMSArt180"] }
  , { unidadId := "art-181", categoria := .regla_determinista, resumen := "Cobertura obligatoria del régimen solidario hasta 165 dólares USD de remuneración imponible.", funcionesAsociadas := ["limiteTramoSolidarioUSDArt181", "baseImponibleTramoSolidarioUSDArt181"] }
  , { unidadId := "art-182", categoria := .no_operativa, resumen := "Encabezado introductorio en corpus sin detalle de literales sobre recursos del régimen solidario.", funcionesAsociadas := [] }
  , { unidadId := "art-183", categoria := .no_operativa, resumen := "Encabezado introductorio en corpus sin detalle de literales sobre prestaciones del régimen.", funcionesAsociadas := [] }
  , { unidadId := "art-184", categoria := .no_operativa, resumen := "Encabezado introductorio en corpus sin detalle de literales sobre clases de jubilación.", funcionesAsociadas := [] }
  , { unidadId := "art-185-1", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-186", categoria := .regla_determinista, resumen := "Jubilación por incapacidad total (60/6 imp. o 120 en 2 años) y umbral del 50 % de ganancia.", funcionesAsociadas := ["imposicionesActividadInvalidezMesesArt186", "imposicionesPreviasInvalidezMesesArt186", "plazoPostCeseInvalidezAniosArt186", "imposicionesPostCeseInvalidezMesesArt186", "umbralCapacidadGananciaBpsArt186", "configuraInvalidezEconomicaArt186", "elegibleJubilacionIncapacidadTotalArt186"] }
  , { unidadId := "art-187", categoria := .definicion, resumen := "Definición de períodos de inactividad compensada computables como tiempo trabajado.", funcionesAsociadas := ["PeriodoInactividadCompensadaArt187"] }
  , { unidadId := "art-189", categoria := .regla_determinista, resumen := "Subsidio transitorio por incapacidad (60/6 imposiciones, duración máxima 12 meses).", funcionesAsociadas := ["imposicionesSubsidioMesesArt189", "imposicionesPreviasSubsidioMesesArt189", "duracionMaxSubsidioMesesArt189", "elegibleYEnPlazoSubsidioIncapacidadArt189"] }
  , { unidadId := "art-190", categoria := .regla_determinista, resumen := "Exclusiones de incapacidad total por embriaguez, psicotrópicos, autolesión o delito.", funcionesAsociadas := ["excluidoIncapacidadTotalArt190"] }
  , { unidadId := "art-191", categoria := .regla_determinista, resumen := "Exámenes médicos periódicos obligatorios bajo suspensión y cese por recuperación.", funcionesAsociadas := ["mantieneSubsidioIncapacidadArt191"] }
  , { unidadId := "art-192", categoria := .regla_determinista, resumen := "Calificación de invalidez total cuando el subsidio subsiste hasta la edad mínima de vejez.", funcionesAsociadas := ["puedeSolicitarInvalidezTotalAlCumplirEdadArt192"] }
  , { unidadId := "art-193", categoria := .regla_determinista, resumen := "Causante de montepío por fallecimiento de jubilado o activo con al menos 60 imposiciones.", funcionesAsociadas := ["imposicionesCausanteMontepioMesesArt193", "causaDerechoMontepioArt193"] }
  , { unidadId := "art-194", categoria := .no_operativa, resumen := "Encabezado introductorio en corpus sin detalle de literales sobre pensión de viudez.", funcionesAsociadas := [] }
  , { unidadId := "art-195", categoria := .regla_determinista, resumen := "Derecho a pensión de orfandad de cada hijo hasta alcanzar los 18 años de edad.", funcionesAsociadas := ["edadLimiteOrfandadAniosArt195", "elegiblePensionOrfandadArt195"] }
  , { unidadId := "art-196", categoria := .regla_determinista, resumen := "Derecho subsidiario de montepío para padres a cargo del causante.", funcionesAsociadas := ["elegibleMontepioPadresArt196"] }
  , { unidadId := "art-197", categoria := .regla_determinista, resumen := "Subsidio para funerales con mínimo de 6 imposiciones en los últimos 12 meses.", funcionesAsociadas := ["imposicionesFuneralesMesesArt197", "ventanaFuneralesMesesArt197", "causaSubsidioFuneralesArt197"] }
  , { unidadId := "art-198", categoria := .regla_determinista, resumen := "Prelación de derechohabientes de montepío o pagador de costos del funeral.", funcionesAsociadas := ["legitimadoSubsidioFuneralesArt198"] }
  , { unidadId := "art-199", categoria := .regla_determinista, resumen := "Base de cálculo solidaria: últimos 10 años limitados a 20 mejores años + 5 % o 20 mejores.", funcionesAsociadas := ["incrementoTope20MejoresAniosBpsArt199", "baseCalculoPensionSolidariaArt199"] }
  , { unidadId := "art-200", categoria := .regla_determinista, resumen := "Mejora del 50 % sobre remuneraciones en régimen solidario para afiliados del Art. 178.", funcionesAsociadas := ["mejoraOpcionSolidarioBpsArt200", "remuneracionMejoradaArt200"] }
  , { unidadId := "art-201-1", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente en el corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "art-202", categoria := .regla_determinista, resumen := "Pensión de invalidez del 50 % de la base de cálculo con más de 5 años de imposiciones.", funcionesAsociadas := ["tasaInvalidezBpsArt202", "minAniosInvalidezArt202", "pensionInvalidezCentavosArt202"] }
  , { unidadId := "art-203", categoria := .regla_determinista, resumen := "Renta mensual de montepío del 65 % con al menos 60 imposiciones del causante.", funcionesAsociadas := ["imposicionesMinMontepioMesesArt203", "tasaMontepioBpsArt203", "rentaTotalMontepioCentavosArt203"] }
  , { unidadId := "art-204", categoria := .no_operativa, resumen := "Unidad declarada inconstitucional en el corpus oficial; sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-205", categoria := .regla_determinista, resumen := "Prestación asistencial no contributiva por vejez desde 70 años o invalidez absoluta.", funcionesAsociadas := ["edadAsistencialVejezAniosArt205", "elegiblePrestacionAsistencialArt205"] }
  , { unidadId := "art-206", categoria := .regla_determinista, resumen := "Tramo de ahorro individual obligatorio sobre remuneración entre 165 y 500 dólares USD.", funcionesAsociadas := ["minTramoAhorroIndividualUSDArt206", "maxTramoAhorroIndividualUSDArt206", "baseImponibleAhorroIndividualUSDArt206"] }
  , { unidadId := "art-207", categoria := .no_operativa, resumen := "Encabezado introductorio en corpus sin detalle de literales sobre cuentas individuales.", funcionesAsociadas := [] }
  , { unidadId := "art-208", categoria := .regla_determinista, resumen := "Recaudación nominada por el IESS de aportaciones de ahorro individual obligatorio.", funcionesAsociadas := ["recaudacionNominadaAhorroValidaArt208"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_lss_b2_pension_ssc_respeta_piso_100_dolares_art134 :
    ∀ (sma : CentavosUSD),
      (pensionVejezInvalidezSSCCentavosArt134 sma).valor ≥ 10000 := by
  intro sma
  unfold pensionVejezInvalidezSSCCentavosArt134 pisoPensionSSCCentavosArt134
  exact Nat.le_max_right _ 10000

theorem thm_lss_b2_diferimiento_vejez_ssc_nunca_baja_de_5_anios_art134 :
    ∀ (edad : Anios),
      (aportesRequeridosVejezCampesinaArt134 edad).valor ≥ 5 := by
  intro edad
  unfold aportesRequeridosVejezCampesinaArt134 aniosAporteMinimoDiferidoSSCArt134
  exact Nat.le_max_right _ 5

theorem thm_lss_b2_base_calculo_nunca_inferior_a_20_mejores_art199 :
    ∀ (prom10 prom20 : CentavosUSD),
      (baseCalculoPensionSolidariaArt199 prom10 prom20).valor ≥ prom20.valor := by
  intro prom10 prom20
  unfold baseCalculoPensionSolidariaArt199
  exact Nat.le_max_right _ _

theorem thm_lss_b2_tope_ahorro_individual_acotado_335_usd_art206 :
    ∀ (rem : DolaresUSD),
      (baseImponibleAhorroIndividualUSDArt206 rem).valor ≤ 335 := by
  intro rem
  unfold baseImponibleAhorroIndividualUSDArt206 minTramoAhorroIndividualUSDArt206 maxTramoAhorroIndividualUSDArt206
  split
  · simp
  · dsimp only
    have h : Nat.min rem.valor 500 ≤ 500 := Nat.min_le_right _ 500
    omega

theorem thm_lss_b2_tramo_solidario_acotado_165_usd_art181 :
    ∀ (rem : DolaresUSD),
      (baseImponibleTramoSolidarioUSDArt181 rem).valor ≤ 165 := by
  intro rem
  unfold baseImponibleTramoSolidarioUSDArt181 limiteTramoSolidarioUSDArt181
  exact Nat.min_le_right _ 165

theorem thm_lss_b2_tope_gasto_admin_4_por_ciento_art120_139_162_168 :
    ∀ (ing gasto : CentavosUSD),
      gasto.valor * 25 > ing.valor →
      gastoAdminSaludEnTopeArt120 ing gasto = false ∧
      gastoAdminSSCEnTopeArt139 ing gasto = false ∧
      gastoAdminRTEnTopeArt162 ing gasto = false ∧
      gastoAdminPensionesEnTopeArt168 ing gasto = false := by
  intro ing gasto h
  unfold gastoAdminSaludEnTopeArt120 topeGastoAdminSaludBpsArt120
    gastoAdminSSCEnTopeArt139 topeGastoAdminSSCBpsArt139
    gastoAdminRTEnTopeArt162 topeGastoAdminRTBpsArt162
    gastoAdminPensionesEnTopeArt168 topeGastoAdminPensionesBpsArt168
  cases Nat.eq_zero_or_pos ing.valor with
  | inl hz => simp [hz]
  | inr hpos =>
    refine ⟨?_, ?_, ?_, ?_⟩ <;>
    · simp only [hpos, Bool.and_eq_false_iff, decide_eq_false_iff_not]
      right
      omega

theorem thm_lss_b2_prohibido_cubrir_deficit_con_otros_seguros_art122 :
    coberturaDeficitUnidadMedicaPermitidaArt122 true = false := by
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    derechoSubsidioEnfermedadArt104 true true = true ∧
    derechoSubsidioEnfermedadArt104 false true = false ∧
    coberturaMaternidadEHijoArt105 true ⟨0⟩ true true = true ∧
    coberturaMaternidadEHijoArt105 true ⟨1⟩ true true = true ∧
    coberturaMaternidadEHijoArt105 true ⟨2⟩ true true = false ∧
    coberturaMaternidadEHijoArt105 true ⟨17⟩ false false = true ∧
    coberturaMaternidadEHijoArt105 true ⟨18⟩ false false = true ∧
    coberturaMaternidadEHijoArt105 true ⟨19⟩ false false = false ∧
    pagoEmpleadorEnfermedadCentavosArt106 ⟨10000⟩ ⟨2⟩ true = ⟨5000⟩ ∧
    pagoEmpleadorEnfermedadCentavosArt106 ⟨10000⟩ ⟨3⟩ true = ⟨5000⟩ ∧
    pagoEmpleadorEnfermedadCentavosArt106 ⟨10000⟩ ⟨4⟩ true = ⟨0⟩ ∧
    elegiblePrestacionSaludArt107 false false false ⟨5⟩ ⟨0⟩ = false ∧
    elegiblePrestacionSaludArt107 false false false ⟨6⟩ ⟨0⟩ = true ∧
    elegiblePrestacionSaludArt107 false false false ⟨7⟩ ⟨0⟩ = true ∧
    elegiblePrestacionSaludArt107 true false false ⟨11⟩ ⟨0⟩ = false ∧
    elegiblePrestacionSaludArt107 true false false ⟨12⟩ ⟨0⟩ = true ∧
    elegiblePrestacionSaludArt107 true false false ⟨13⟩ ⟨0⟩ = true ∧
    elegiblePrestacionSaludArt107 false false false ⟨6⟩ ⟨1⟩ = true ∧
    elegiblePrestacionSaludArt107 false false false ⟨6⟩ ⟨2⟩ = true ∧
    elegiblePrestacionSaludArt107 false false false ⟨6⟩ ⟨3⟩ = false ∧
    elegiblePrestacionSaludArt107 false true false ⟨0⟩ ⟨0⟩ = false ∧
    elegiblePrestacionSaludArt107 false true false ⟨1⟩ ⟨0⟩ = true ∧
    elegibleBeneficiosDG3Art107 true ⟨0⟩ = false ∧
    elegibleBeneficiosDG3Art107 true ⟨1⟩ = true ∧
    elegibleBeneficiosDG3Art107 false ⟨2⟩ = false ∧
    elegibleBeneficiosDG3Art107 false ⟨3⟩ = false ∧
    elegibleBeneficiosDG3Art107 false ⟨4⟩ = true := by
  decide

example :
    asignacionProcesoSaludValidaArt110 .aseguramiento true false = true ∧
    asignacionProcesoSaludValidaArt110 .entregaPrestacionesSalud false true = true ∧
    compraServiciosSaludValidaArt111 true true true = true ∧
    compraServiciosSaludValidaArt111 true false true = false ∧
    competenciaAdministradoraSaludArt112 true true true = true ∧
    competenciaAdministradoraSaludArt112 false true true = false ∧
    directorSaludValidoArt113 true true false = true ∧
    directorSaludValidoArt113 true true true = false ∧
    unidadMedicaIESSValidaArt115 true false = true ∧
    unidadMedicaIESSValidaArt115 true true = false ∧
    atencionLibreEleccionValidaArt116 true false false = true ∧
    atencionLibreEleccionValidaArt116 true false true = false ∧
    aporteYCoberturaFamiliarSaludValidaArt117 ⟨999⟩ ⟨18⟩ = true ∧
    aporteYCoberturaFamiliarSaludValidaArt117 ⟨1000⟩ ⟨18⟩ = true ∧
    aporteYCoberturaFamiliarSaludValidaArt117 ⟨1001⟩ ⟨18⟩ = false ∧
    aporteYCoberturaFamiliarSaludValidaArt117 ⟨1000⟩ ⟨17⟩ = true ∧
    aporteYCoberturaFamiliarSaludValidaArt117 ⟨1000⟩ ⟨19⟩ = false ∧
    acreditacionFondoSaludValidaArt119 true = true ∧
    acreditacionFondoSaludValidaArt119 false = false ∧
    gastoAdminSaludEnTopeArt120 ⟨10000⟩ ⟨399⟩ = true ∧
    gastoAdminSaludEnTopeArt120 ⟨10000⟩ ⟨400⟩ = true ∧
    gastoAdminSaludEnTopeArt120 ⟨10000⟩ ⟨401⟩ = false ∧
    gestionPresupuestariaUnidadMedicaValidaArt121 ⟨1000⟩ ⟨1000⟩ true = true ∧
    gestionPresupuestariaUnidadMedicaValidaArt121 ⟨1001⟩ ⟨1000⟩ true = false ∧
    coberturaDeficitUnidadMedicaPermitidaArt122 false = true ∧
    prestacionSujetaATarifarioArt123 true true = true ∧
    prestacionSujetaATarifarioArt123 true false = false ∧
    renovacionAcreditacionPrestadorValidaArt124 true = true ∧
    renovacionAcreditacionPrestadorValidaArt124 false = false ∧
    auditoriaMedicaValidaArt125 true true = true ∧
    auditoriaMedicaValidaArt125 false true = false ∧
    investigacionMalaPracticaEnPlazoArt126 ⟨119⟩ true = true ∧
    investigacionMalaPracticaEnPlazoArt126 ⟨120⟩ true = true ∧
    investigacionMalaPracticaEnPlazoArt126 ⟨121⟩ true = false ∧
    sancionPrestadorProcedeArt127 true .multa = true ∧
    sancionPrestadorProcedeArt127 false .revocatoriaAcreditacion = false := by
  decide

example :
    beneficiarioCampesinoAcreditadoArt128 true false ⟨2⟩ = false ∧
    beneficiarioCampesinoAcreditadoArt128 true false ⟨3⟩ = true ∧
    beneficiarioCampesinoAcreditadoArt128 true false ⟨4⟩ = true ∧
    incorporacionAfiliadosSSCValidaArt129 true = true ∧
    incorporacionAfiliadosSSCValidaArt129 false = false ∧
    atencionCampesinaValidaArt130 .primerNivelDispensarioRural true false = true ∧
    atencionCampesinaValidaArt130 .segundoOTercerNivelAcreditado false true = true ∧
    equiparacionPrestacionSaludSSCArt131 true = true ∧
    equiparacionPrestacionSaludSSCArt131 false = false ∧
    elegibleSaludCampesinaArt132 true false false ⟨0⟩ ⟨0⟩ = false ∧
    elegibleSaludCampesinaArt132 true false false ⟨1⟩ ⟨0⟩ = true ∧
    elegibleSaludCampesinaArt132 false false false ⟨5⟩ ⟨0⟩ = false ∧
    elegibleSaludCampesinaArt132 false false false ⟨6⟩ ⟨0⟩ = true ∧
    elegibleSaludCampesinaArt132 false false false ⟨7⟩ ⟨0⟩ = true ∧
    elegibleSaludCampesinaArt132 false true false ⟨11⟩ ⟨0⟩ = false ∧
    elegibleSaludCampesinaArt132 false true false ⟨12⟩ ⟨0⟩ = true ∧
    elegibleSaludCampesinaArt132 false true false ⟨13⟩ ⟨0⟩ = true ∧
    elegibleSaludCampesinaArt132 false false false ⟨6⟩ ⟨1⟩ = true ∧
    elegibleSaludCampesinaArt132 false false false ⟨6⟩ ⟨2⟩ = true ∧
    elegibleSaludCampesinaArt132 false false false ⟨6⟩ ⟨3⟩ = false ∧
    elegibleInvalidezCampesinaArt134 true ⟨59⟩ = false ∧
    elegibleInvalidezCampesinaArt134 true ⟨60⟩ = true ∧
    elegibleInvalidezCampesinaArt134 true ⟨61⟩ = true ∧
    elegibleVejezCampesinaArt134 true ⟨64⟩ ⟨10⟩ = false ∧
    elegibleVejezCampesinaArt134 true ⟨65⟩ ⟨10⟩ = true ∧
    elegibleVejezCampesinaArt134 true ⟨66⟩ ⟨10⟩ = true ∧
    elegibleVejezCampesinaArt134 true ⟨70⟩ ⟨9⟩ = false ∧
    elegibleVejezCampesinaArt134 true ⟨70⟩ ⟨10⟩ = true ∧
    elegibleVejezCampesinaArt134 true ⟨71⟩ ⟨9⟩ = true ∧
    elegibleVejezCampesinaArt134 true ⟨71⟩ ⟨8⟩ = false ∧
    elegibleVejezCampesinaArt134 true ⟨76⟩ ⟨4⟩ = false ∧
    elegibleVejezCampesinaArt134 true ⟨76⟩ ⟨5⟩ = true ∧
    pensionVejezInvalidezSSCCentavosArt134 ⟨13332⟩ = ⟨10000⟩ ∧
    pensionVejezInvalidezSSCCentavosArt134 ⟨20000⟩ = ⟨15000⟩ ∧
    auxilioFuneralesSSCCentavosArt134 ⟨10000⟩ = ⟨2500⟩ := by
  decide

example :
    acreditacionFondoSSCValidaArt138 true = true ∧
    acreditacionFondoSSCValidaArt138 false = false ∧
    gastoAdminSSCEnTopeArt139 ⟨10000⟩ ⟨399⟩ = true ∧
    gastoAdminSSCEnTopeArt139 ⟨10000⟩ ⟨400⟩ = true ∧
    gastoAdminSSCEnTopeArt139 ⟨10000⟩ ⟨401⟩ = false ∧
    contratoCompraServiciosSSCValidoArt140 true = true ∧
    contratoCompraServiciosSSCValidoArt140 false = false ∧
    directorSSCValidoArt142 true true false = true ∧
    directorSSCValidoArt142 true true true = false ∧
    afiliacionConstruccionObligatoriaArt143 true = true ∧
    afiliacionConstruccionObligatoriaArt143 false = false ∧
    obligadoAfiliacionConstruccionArt144 true ⟨29⟩ = false ∧
    obligadoAfiliacionConstruccionArt144 true ⟨30⟩ = true ∧
    obligadoAfiliacionConstruccionArt144 true ⟨31⟩ = true ∧
    habilitadoTrabajoConstruccionArt146 true = true ∧
    habilitadoTrabajoConstruccionArt146 false = false ∧
    permisoConstruccionMunicipalValidoArt147 true = true ∧
    permisoConstruccionMunicipalValidoArt147 false = false ∧
    acreditacionTiempoConstruccionValidaArt148 true = true ∧
    acreditacionTiempoConstruccionValidaArt148 false = false ∧
    fondoReservaConstruccionCentavosArt149 ⟨12000⟩ = ⟨1000⟩ ∧
    requierePagoProporcionalSemanaArt150 4 = true ∧
    requierePagoProporcionalSemanaArt150 5 = false ∧
    requierePagoProporcionalSemanaArt150 6 = false ∧
    reporteMensualConstruccionIESSValidoArt151 true = true ∧
    reporteMensualConstruccionIESSValidoArt151 false = false ∧
    afiliacionVoluntariaAdmisibleArt152 true false true = true ∧
    afiliacionVoluntariaAdmisibleArt152 true true true = false ∧
    baseAportacionVoluntariaValidaArt153 ⟨46000⟩ ⟨46000⟩ = true ∧
    baseAportacionVoluntariaValidaArt153 ⟨45999⟩ ⟨46000⟩ = false ∧
    coberturaAfiliadoVoluntarioArt154 true = true ∧
    coberturaAfiliadoVoluntarioArt154 false = false ∧
    eventoCubiertoRiesgosTrabajoArt156 true false false = true ∧
    eventoCubiertoRiesgosTrabajoArt156 true true false = false ∧
    montoPrimerMesRiesgosTrabajoCentavosArt158 ⟨10000⟩ = ⟨10000⟩ ∧
    relevoResponsabilidadPatronalRTArt158 true false = true ∧
    relevoResponsabilidadPatronalRTArt158 true true = false ∧
    aportePatronalRiesgosTrabajoCentavosArt159 ⟨10000⟩ = ⟨50⟩ ∧
    acreditacionFondoRTValidaArt160 true = true ∧
    acreditacionFondoRTValidaArt160 false = false ∧
    separacionFuncionesRTValidaArt161 true true = true ∧
    separacionFuncionesRTValidaArt161 true false = false ∧
    gastoAdminRTEnTopeArt162 ⟨10000⟩ ⟨399⟩ = true ∧
    gastoAdminRTEnTopeArt162 ⟨10000⟩ ⟨400⟩ = true ∧
    gastoAdminRTEnTopeArt162 ⟨10000⟩ ⟨401⟩ = false ∧
    directorRTValidoArt163 true true false = true ∧
    directorRTValidoArt163 true true true = false := by
  decide

example :
    patrimonioTransicionSeparadoValidoArt164 true = true ∧
    patrimonioTransicionSeparadoValidoArt164 false = false ∧
    financiamientoFondoPensionesValidoArt166 true true false = true ∧
    financiamientoFondoPensionesValidoArt166 true false true = false ∧
    gastoAdminPensionesEnTopeArt168 ⟨10000⟩ ⟨399⟩ = true ∧
    gastoAdminPensionesEnTopeArt168 ⟨10000⟩ ⟨400⟩ = true ∧
    gastoAdminPensionesEnTopeArt168 ⟨10000⟩ ⟨401⟩ = false ∧
    directorPensionesValidoArt169 true true = true ∧
    directorPensionesValidoArt169 true false = false ∧
    regimenCesantiaAplicableArt170 ⟨39⟩ false false = .polizaSeguroColectivo ∧
    regimenCesantiaAplicableArt170 ⟨40⟩ false false = .cesantiaRegimenTransicionArts283a285 ∧
    regimenCesantiaAplicableArt170 ⟨48⟩ false true = .polizaSeguroColectivo ∧
    regimenCesantiaAplicableArt170 ⟨49⟩ false true = .polizaSeguroColectivo ∧
    regimenCesantiaAplicableArt170 ⟨50⟩ false true = .cesantiaRegimenTransicionArts283a285 ∧
    regimenCesantiaAplicableArt170 ⟨51⟩ false false = .cesantiaRegimenTransicionArts283a285 ∧
    obligadoARegimenMixtoArt172 ⟨39⟩ false false false = true ∧
    obligadoARegimenMixtoArt172 ⟨40⟩ false false false = false ∧
    obligadoARegimenMixtoArt172 ⟨41⟩ false false false = false ∧
    montoTramoExcedente500USDArt177 ⟨499⟩ = ⟨0⟩ ∧
    montoTramoExcedente500USDArt177 ⟨500⟩ = ⟨0⟩ ∧
    montoTramoExcedente500USDArt177 ⟨501⟩ = ⟨1⟩ ∧
    elegibleOpcionPrimerTramoArt178 ⟨164⟩ = true ∧
    elegibleOpcionPrimerTramoArt178 ⟨165⟩ = true ∧
    elegibleOpcionPrimerTramoArt178 ⟨166⟩ = false ∧
    montoActualizadoIMSArt180 10000 500 = 10500 ∧
    baseImponibleTramoSolidarioUSDArt181 ⟨164⟩ = ⟨164⟩ ∧
    baseImponibleTramoSolidarioUSDArt181 ⟨165⟩ = ⟨165⟩ ∧
    baseImponibleTramoSolidarioUSDArt181 ⟨166⟩ = ⟨165⟩ := by
  decide

example :
    configuraInvalidezEconomicaArt186 ⟨4999⟩ ⟨10000⟩ = true ∧
    configuraInvalidezEconomicaArt186 ⟨5000⟩ ⟨10000⟩ = false ∧
    configuraInvalidezEconomicaArt186 ⟨5001⟩ ⟨10000⟩ = false ∧
    elegibleJubilacionIncapacidadTotalArt186 true ⟨0⟩ ⟨59⟩ ⟨6⟩ false = false ∧
    elegibleJubilacionIncapacidadTotalArt186 true ⟨0⟩ ⟨60⟩ ⟨6⟩ false = true ∧
    elegibleJubilacionIncapacidadTotalArt186 true ⟨0⟩ ⟨61⟩ ⟨6⟩ false = true ∧
    elegibleJubilacionIncapacidadTotalArt186 true ⟨0⟩ ⟨60⟩ ⟨5⟩ false = false ∧
    elegibleJubilacionIncapacidadTotalArt186 true ⟨0⟩ ⟨60⟩ ⟨7⟩ false = true ∧
    elegibleJubilacionIncapacidadTotalArt186 false ⟨1⟩ ⟨120⟩ ⟨0⟩ false = true ∧
    elegibleJubilacionIncapacidadTotalArt186 false ⟨2⟩ ⟨120⟩ ⟨0⟩ false = true ∧
    elegibleJubilacionIncapacidadTotalArt186 false ⟨3⟩ ⟨120⟩ ⟨0⟩ false = false ∧
    elegibleJubilacionIncapacidadTotalArt186 false ⟨2⟩ ⟨119⟩ ⟨0⟩ false = false ∧
    elegibleJubilacionIncapacidadTotalArt186 false ⟨2⟩ ⟨121⟩ ⟨0⟩ false = true ∧
    elegibleYEnPlazoSubsidioIncapacidadArt189 ⟨59⟩ ⟨6⟩ ⟨12⟩ true false true = false ∧
    elegibleYEnPlazoSubsidioIncapacidadArt189 ⟨60⟩ ⟨6⟩ ⟨12⟩ true false true = true ∧
    elegibleYEnPlazoSubsidioIncapacidadArt189 ⟨61⟩ ⟨6⟩ ⟨12⟩ true false true = true ∧
    elegibleYEnPlazoSubsidioIncapacidadArt189 ⟨60⟩ ⟨5⟩ ⟨12⟩ true false true = false ∧
    elegibleYEnPlazoSubsidioIncapacidadArt189 ⟨60⟩ ⟨7⟩ ⟨12⟩ true false true = true ∧
    elegibleYEnPlazoSubsidioIncapacidadArt189 ⟨60⟩ ⟨6⟩ ⟨11⟩ true false true = true ∧
    elegibleYEnPlazoSubsidioIncapacidadArt189 ⟨60⟩ ⟨6⟩ ⟨13⟩ true false true = false ∧
    excluidoIncapacidadTotalArt190 false false false false false = false ∧
    excluidoIncapacidadTotalArt190 true false false false false = true ∧
    mantieneSubsidioIncapacidadArt191 true true = true ∧
    mantieneSubsidioIncapacidadArt191 false true = false ∧
    puedeSolicitarInvalidezTotalAlCumplirEdadArt192 true = true ∧
    puedeSolicitarInvalidezTotalAlCumplirEdadArt192 false = false ∧
    causaDerechoMontepioArt193 false ⟨59⟩ = false ∧
    causaDerechoMontepioArt193 false ⟨60⟩ = true ∧
    causaDerechoMontepioArt193 false ⟨61⟩ = true ∧
    elegiblePensionOrfandadArt195 true ⟨17⟩ = true ∧
    elegiblePensionOrfandadArt195 true ⟨18⟩ = false ∧
    elegiblePensionOrfandadArt195 true ⟨19⟩ = false ∧
    elegibleMontepioPadresArt196 false true = true ∧
    elegibleMontepioPadresArt196 true true = false ∧
    causaSubsidioFuneralesArt197 false ⟨5⟩ ⟨12⟩ = false ∧
    causaSubsidioFuneralesArt197 false ⟨6⟩ ⟨12⟩ = true ∧
    causaSubsidioFuneralesArt197 false ⟨7⟩ ⟨12⟩ = true ∧
    causaSubsidioFuneralesArt197 false ⟨6⟩ ⟨11⟩ = true ∧
    causaSubsidioFuneralesArt197 false ⟨6⟩ ⟨13⟩ = false ∧
    legitimadoSubsidioFuneralesArt198 false false true = true ∧
    legitimadoSubsidioFuneralesArt198 false true true = false ∧
    baseCalculoPensionSolidariaArt199 ⟨12000⟩ ⟨10000⟩ = ⟨10500⟩ ∧
    remuneracionMejoradaArt200 ⟨10000⟩ ⟨20000⟩ = ⟨15000⟩ ∧
    pensionInvalidezCentavosArt202 ⟨10000⟩ ⟨4⟩ = ⟨0⟩ ∧
    pensionInvalidezCentavosArt202 ⟨10000⟩ ⟨5⟩ = ⟨0⟩ ∧
    pensionInvalidezCentavosArt202 ⟨10000⟩ ⟨6⟩ = ⟨5000⟩ ∧
    rentaTotalMontepioCentavosArt203 ⟨10000⟩ ⟨59⟩ = ⟨0⟩ ∧
    rentaTotalMontepioCentavosArt203 ⟨10000⟩ ⟨60⟩ = ⟨6500⟩ ∧
    rentaTotalMontepioCentavosArt203 ⟨10000⟩ ⟨61⟩ = ⟨6500⟩ ∧
    elegiblePrestacionAsistencialArt205 true ⟨69⟩ false = false ∧
    elegiblePrestacionAsistencialArt205 true ⟨70⟩ false = true ∧
    elegiblePrestacionAsistencialArt205 true ⟨71⟩ false = true ∧
    baseImponibleAhorroIndividualUSDArt206 ⟨164⟩ = ⟨0⟩ ∧
    baseImponibleAhorroIndividualUSDArt206 ⟨165⟩ = ⟨0⟩ ∧
    baseImponibleAhorroIndividualUSDArt206 ⟨166⟩ = ⟨1⟩ ∧
    baseImponibleAhorroIndividualUSDArt206 ⟨499⟩ = ⟨334⟩ ∧
    baseImponibleAhorroIndividualUSDArt206 ⟨500⟩ = ⟨335⟩ ∧
    baseImponibleAhorroIndividualUSDArt206 ⟨501⟩ = ⟨335⟩ ∧
    recaudacionNominadaAhorroValidaArt208 true = true ∧
    recaudacionNominadaAhorroValidaArt208 false = false := by
  decide

end LeyesEc.Fase7D.NivelA.LeySeguridadSocial.Bloque02
