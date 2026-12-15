import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COOTAD.Bloque03

Formalización granular integral de las 123 unidades del Bloque03 del
**Código Orgánico de Organización Territorial, Autonomía y Descentralización (COOTAD)**
(`codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion`):
- Título VI, Capítulos V–VII: Compensación por recursos no renovables, endeudamiento
  (prohibición de compromisos fuera de POA en último semestre de 6 meses), presupuesto GAD
  (ejercicio 1 enero–31 diciembre, unidad presupuestaria, fechas límite 30 julio, 15 agosto,
  10 septiembre, 30 septiembre, 20 octubre, 31 octubre, 20 noviembre, veto 15 diciembre,
  pronunciamiento 20 diciembre con 2/3, sanción 3 días, mínimo 10 % grupos prioritarios,
  cupos mensuales en primeros 8 días, reformas, liquidación hasta 31 enero y presupuestos anexos)
  (Arts. 208–273).
- Título VII, Capítulos I–III: Modalidades de gestión, obras paralizadas (informe semestral),
  cuota local 80 % en contratación pública, economía mixta con mínimo 51 % público,
  mancomunidades y consorcios, consejos de planificación y participación ciudadana
  (mínimo 2 asambleas al año) (Arts. 274–312).
- Título VIII, Capítulos I–VI: Entidades asociativas (5 por mil provincial/municipal y 3 %
  parroquial: 1 % nacional + 2 % provincial), procedimiento parlamentario (sesiones cada 8 días /
  mensuales / quincenales, convocatoria 72h ordinaria / 24h extraordinaria, quórum mitad más uno,
  remisión de gacetas en 90 días, consulta prelegislativa máx. 2 representantes), comisiones
  permanentes (2 años), prohibiciones e inhabilidades (4to consanguinidad / 2do afinidad),
  y procedimiento de remoción de autoridades (2d/5d/10d/5d/2d, 2/3 votos, consulta TCE 3d/2d/10d,
  sucesión y nueva elección en 30 días si falta > 1 año) (Arts. 313–338).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COOTAD.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion"
def codigoPadre : String := "COOTAD"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-208", "art-209", "art-210", "art-211", "art-212", "art-213", "art-214", "art-216", "art-217", "art-218"
  , "art-219", "art-220", "art-221", "art-222", "art-223", "art-224", "art-225", "art-226", "art-227", "art-229"
  , "art-230", "art-231", "art-232", "art-233", "art-234", "art-235", "art-236", "art-237", "art-238", "art-239"
  , "art-240", "art-241", "art-242", "art-243", "art-244", "art-246", "art-247", "art-248", "art-249", "art-250"
  , "art-251", "art-252", "art-253", "art-254", "art-255", "art-256", "art-257", "art-258", "art-259", "art-260"
  , "art-261", "art-262", "art-263", "art-264", "art-265", "art-266", "art-267", "art-268", "art-269", "art-270"
  , "art-271", "art-272", "art-273", "art-274", "art-274-1", "art-275", "art-276", "art-278", "art-278-1", "art-278-2"
  , "art-279", "art-280", "art-281", "art-282", "art-283", "art-284", "art-285", "art-286", "art-287", "art-288"
  , "art-289", "art-290", "art-291", "art-292", "art-293", "art-294", "art-300", "art-301", "art-302", "art-303"
  , "art-304", "art-305", "art-306", "art-307", "art-308", "art-309", "art-310", "art-312", "art-313", "art-314"
  , "art-315", "art-316", "art-317", "art-318", "art-319", "art-320", "art-321", "art-323", "art-324", "art-325"
  , "art-326", "art-327", "art-328", "art-329", "art-330", "art-331", "art-332", "art-333", "art-334", "art-335"
  , "art-336", "art-337", "art-338"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive AreaGastoPresupuestarioArt230 where
  | serviciosGenerales
  | serviciosSociales
  | serviciosComunales
  | serviciosEconomicos
  | serviciosInclasificables
  deriving DecidableEq, Repr, BEq

inductive MedioReformaPresupuestariaArt255 where
  | traspasoCredito
  | suplementoCredito
  | reduccionCredito
  deriving DecidableEq, Repr, BEq

inductive ResultadoPresupuestarioArt265 where
  | superavit
  | equilibrio
  | deficit
  deriving DecidableEq, Repr, BEq

inductive ModalidadGestionGADArt275 where
  | directa
  | porContrato
  | gestionCompartida
  | delegacionOtroNivelGAD
  | cogestionComunitaria
  | empresaEconomiaMixta
  deriving DecidableEq, Repr, BEq

inductive TipoAsociacionGADArt285 where
  | mancomunidad
  | consorcio
  deriving DecidableEq, Repr, BEq

inductive FuncionConsejoBarrialArt307 where
  | representacionCiudadana
  | garantiaDerechos
  | controlSocialObrasYServicios
  | participacionPDOTYPresupuesto
  | prevencionIntegralDrogas
  deriving DecidableEq, Repr, BEq

inductive NivelAsociativoGADArt313 where
  | provincialOMunicipal
  | parroquialRural
  deriving DecidableEq, Repr, BEq

inductive ClaseSesionGADArt316 where
  | inaugural
  | ordinaria
  | extraordinaria
  | conmemorativa
  deriving DecidableEq, Repr, BEq

inductive NivelOrganoOrdinarioArt318 where
  | regionalOMetropolitanoOMunicipal
  | provincialOGalapagos
  | juntaParroquialRural
  deriving DecidableEq, Repr, BEq

inductive FormaVotacionGADArt321 where
  | ordinaria
  | nominativa
  | nominalRazonada
  deriving DecidableEq, Repr, BEq

inductive CausalRemocionEjecutivoArt333 where
  | sentenciaPenalEjecutoriada
  | ausenciaInjustificadaMas3DiasHabiles
  | incumplimientoLegalOrdenanzasResoluciones
  | despilfarroMalManejoFondos
  | actividadesElectoralesOAbusoAutoridad
  | incapacidadFisicaOMentalPermanente
  | incumplimientoParticipacionCiudadana
  | violenciaContraGruposPrioritarios
  | omisionInjustificadaObrasParalizadas
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 209 COOTAD: destino de transferencias por recursos no renovables orientado a desarrollo humano,
    protección ambiental y egresos no permanentes de capital sin evadir reparación ambiental. -/
def destinoTransferenciaNoRenovablesValidoArt209
    (desarrolloHumanoYAmbiente egresoNoPermanenteCapital evadeReparacionAmbiental : Bool) : Bool :=
  desarrolloHumanoYAmbiente && egresoNoPermanenteCapital && !evadeReparacionAmbiental

/-- Art. 211 COOTAD: endeudamiento de GAD constituye ingreso no permanente y únicamente financia
    egresos no permanentes priorizados en el PDOT. -/
def endeudamientoGADPermitidoArt211 (egresoNoPermanente priorizadoEnPDOT : Bool) : Bool :=
  egresoNoPermanente && priorizadoEnPDOT

/-- Art. 213 COOTAD: prohibido registrar deuda flotante sobre caja disponible; en el último semestre (`≤ 6` meses)
    del período, prohibido asumir compromisos fuera del POA aprobado salvo disposición legal. -/
def mesesUltimoSemestrePeriodoArt213 : Meses := ⟨6⟩

def registroDeudaFlotantePermitidoArt213 (compromisosPago cajaDisponible : CentavosUSD) : Bool :=
  decide (compromisosPago.valor ≤ cajaDisponible.valor)

def compromisoUltimoSemestrePermitidoArt213
    (mesesRestantesPeriodo : Meses) (constaEnPOAAprobado dispuestoPorLey : Bool) : Bool :=
  if decide (mesesRestantesPeriodo.valor ≤ mesesUltimoSemestrePeriodoArt213.valor) then
    constaEnPOAAprobado || dispuestoPorLey
  else true

/-- Art. 214 COOTAD: subrogación excepcional de deuda GAD por gobierno central. -/
def subrogacionDeudaGADValidaArt214
    (situacionExcepcionalPresidente dictamenComiteDeuda mecanismoRestitucionYContragarantias : Bool) : Bool :=
  situacionExcepcionalPresidente && dictamenComiteDeuda && mecanismoRestitucionYContragarantias

/-- Art. 216 COOTAD: ejercicio financiero del 1 de enero al 31 de diciembre; prohibido prorrogar presupuesto anterior. -/
def mesInicioEjercicioArt216 : Nat := 1
def mesFinEjercicioArt216 : Nat := 12
def diaFinEjercicioArt216 : Nat := 31

def fechaEnEjercicioFinancieroArt216 (mes dia : Nat) : Bool :=
  decide (mes ≥ mesInicioEjercicioArt216 && mes ≤ mesFinEjercicioArt216 &&
          dia ≥ 1 && dia ≤ diaFinEjercicioArt216)

def prorrogaPresupuestoAnteriorPermitidaArt216 (intentaProrrogar : Bool) : Bool :=
  !intentaProrrogar

/-- Art. 217 COOTAD: principio de unidad presupuestaria y prohibición de destinaciones especiales de rentas. -/
def unidadPresupuestariaCumplidaArt217 (creaDestinacionEspecialRenta integraFondoGeneral : Bool) : Bool :=
  !creaDestinacionEspecialRenta && integraFondoGeneral

/-- Art. 218 COOTAD: aprobación legislativa del presupuesto general GAD y conocimiento de presupuestos empresariales. -/
def aprobacionYConocimientoPresupuestarioArt218
    (aprobadoPorLegislativo empresasAprobadasPorDirectorioYConocidas : Bool) : Bool :=
  aprobadoPorLegislativo && empresasAprobadasPorDirectorioYConocidas

/-- Art. 219 COOTAD: recursos destinados a educación, salud, seguridad y ambiente se consideran gastos de inversión. -/
def gastoSocialEsInversionArt219 (educacionSaludSeguridadOAmbiente convenioConSeguimientoSiSeguridad : Bool) : Bool :=
  educacionSaludSeguridadOAmbiente && convenioConSeguimientoSiSeguridad

/-- Art. 221 COOTAD: estructura tripartita del presupuesto, anexo de sueldos y financiamiento de laudos/sentencias. -/
def presupuestoContienePartesObligatoriasArt221
    (ingresosEgresosDisposiciones anexoSueldos financiamientoSentenciasYContratos : Bool) : Bool :=
  ingresosEgresosDisposiciones && anexoSueldos && financiamientoSentenciasYContratos

/-- Art. 222 COOTAD: agrupación de ingresos (títulos/capítulos/partidas) y egresos (programas/subprogramas/proyectos). -/
def estructuraAgrupacionPresupuestariaArt222 (ingresosAgrupados egresosPorProgramas : Bool) : Bool :=
  ingresosAgrupados && egresosPorProgramas

/-- Art. 229 COOTAD: todo gasto debe incluirse en una unidad de asignación presupuestaria. -/
def gastoConUnidadAsignacionArt229 (tieneUnidadAsignacion : Bool) : Bool :=
  tieneUnidadAsignacion

/-- Art. 230 COOTAD: clasificación funcional de áreas del presupuesto de gastos. -/
def esAreaGastoReconocidaArt230 (_a : AreaGastoPresupuestarioArt230) : Bool := true

/-- Art. 232 COOTAD: facultad del GAD de prescindir de programas o crear nuevos conforme a sus necesidades. -/
def modificacionProgramasPermitidaArt232 (respondeANecesidadesGAD : Bool) : Bool :=
  respondeANecesidadesGAD

/-- Art. 233 COOTAD: dependencias preparan POA y presupuesto antes del 10 de septiembre (`mes < 9` o `mes == 9 ∧ dia < 10`). -/
def mesLimitePOAArt233 : Nat := 9
def diaExclusivoLimitePOAArt233 : Nat := 10

def poaPreparadoEnPlazoArt233 (mes dia : Nat) : Bool :=
  decide (mes < mesLimitePOAArt233 || (mes == mesLimitePOAArt233 && dia < diaExclusivoLimitePOAArt233))

/-- Art. 234 COOTAD: contenido obligatorio del POA y programas alternativos de corto, mediano y largo plazo. -/
def contenidoPOAValidoArt234 (magnitudNecesidad objetivosMetasYRecursos programasAlternativos : Bool) : Bool :=
  magnitudNecesidad && objetivosMetasYRecursos && programasAlternativos

/-- Art. 235 COOTAD: estimación provisional de ingresos antes del 30 de julio (`mes < 7` o `mes == 7 ∧ dia < 30`). -/
def mesLimiteEstimacionProvisionalArt235 : Nat := 7
def diaExclusivoEstimacionProvisionalArt235 : Nat := 30

def estimacionProvisionalEnPlazoArt235 (mes dia : Nat) : Bool :=
  decide (mes < mesLimiteEstimacionProvisionalArt235 ||
          (mes == mesLimiteEstimacionProvisionalArt235 && dia < diaExclusivoEstimacionProvisionalArt235))

/-- Art. 236 COOTAD: base de estimación = promedio de incrementos de los últimos `3` años + recaudación año anterior. -/
def aniosIncrementoBaseIngresosArt236 : Anios := ⟨3⟩

def baseEstimacionIngresosCentavosArt236
    (sumaIncrementos3Anios recaudacionAnioAnterior : CentavosUSD) : CentavosUSD :=
  ⟨sumaIncrementos3Anios.valor / aniosIncrementoBaseIngresosArt236.valor + recaudacionAnioAnterior.valor⟩

/-- Art. 237 COOTAD: límites de gasto señalados por el ejecutivo local hasta el 15 de agosto. -/
def mesLimiteTechoGastoArt237 : Nat := 8
def diaLimiteTechoGastoArt237 : Nat := 15

def limitesGastoSenaladosEnPlazoArt237 (mes dia : Nat) : Bool :=
  decide (mes < mesLimiteTechoGastoArt237 ||
          (mes == mesLimiteTechoGastoArt237 && dia ≤ diaLimiteTechoGastoArt237))

/-- Art. 238 COOTAD: definición participativa de prioridades en asamblea local en el mismo plazo (`15` de agosto). -/
def prioridadesParticipativasEnPlazoArt238 (mes dia : Nat) (acordePDOT : Bool) : Bool :=
  acordePDOT && limitesGastoSenaladosEnPlazoArt237 mes dia

/-- Art. 239 COOTAD: presentación de proyectos de presupuesto de dependencias hasta el 30 de septiembre. -/
def mesLimiteProyectosDependenciasArt239 : Nat := 9
def diaLimiteProyectosDependenciasArt239 : Nat := 30

def proyectosDependenciasEnPlazoArt239 (mes dia : Nat) : Bool :=
  decide (mes < mesLimiteProyectosDependenciasArt239 ||
          (mes == mesLimiteProyectosDependenciasArt239 && dia ≤ diaLimiteProyectosDependenciasArt239))

/-- Art. 240 COOTAD: presentación del anteproyecto de presupuesto al ejecutivo local hasta el 20 de octubre. -/
def mesLimiteAnteproyectoArt240 : Nat := 10
def diaLimiteAnteproyectoArt240 : Nat := 20

def anteproyectoEnPlazoArt240 (mes dia : Nat) : Bool :=
  decide (mes < mesLimiteAnteproyectoArt240 ||
          (mes == mesLimiteAnteproyectoArt240 && dia ≤ diaLimiteAnteproyectoArt240))

/-- Art. 241 COOTAD: resolución de conformidad de asamblea local obligatoria junto al anteproyecto al legislativo. -/
def conformidadAsambleaLocalAdjuntaArt241 (conocidoPorAsambleaLocal resolucionConformidadAdjunta : Bool) : Bool :=
  conocidoPorAsambleaLocal && resolucionConformidadAdjunta

/-- Art. 242 COOTAD: presentación del proyecto definitivo al legislativo hasta el 31 de octubre. -/
def mesLimiteProyectoDefinitivoArt242 : Nat := 10
def diaLimiteProyectoDefinitivoArt242 : Nat := 31

def proyectoDefinitivoEnPlazoArt242 (mes dia : Nat) (conLiquidacionYEstadoSemestral : Bool) : Bool :=
  conLiquidacionYEstadoSemestral &&
  decide (mes < mesLimiteProyectoDefinitivoArt242 ||
          (mes == mesLimiteProyectoDefinitivoArt242 && dia ≤ diaLimiteProyectoDefinitivoArt242))

/-- Art. 243 COOTAD: equilibrio presupuestario (`gastos ≤ ingresos` salvo financiamiento complementario aprobado). -/
def equilibrioPresupuestarioValidoArt243
    (totalGastos totalIngresos : CentavosUSD) (financiamientoComplementarioAprobado : Bool) : Bool :=
  decide (totalGastos.valor ≤ totalIngresos.valor) || financiamientoComplementarioAprobado

/-- Art. 244 COOTAD: informe de comisión hasta el 20 de noviembre; pasado el plazo, legislativo conoce sin informe. -/
def mesLimiteInformeComisionArt244 : Nat := 11
def diaLimiteInformeComisionArt244 : Nat := 20

def legislativoConoceSinInformeComisionArt244 (mes dia : Nat) (informePresentado : Bool) : Bool :=
  informePresentado ||
  decide (mes > mesLimiteInformeComisionArt244 ||
          (mes == mesLimiteInformeComisionArt244 && dia > diaLimiteInformeComisionArt244))

/-- Art. 246 COOTAD: legislativo no puede aumentar estimación de ingresos salvo prueba de ingresos no considerados. -/
def aumentoIngresosLegislativoPermitidoArt246 (aumentaEstimacion ingresosNoConsideradosDemostrados : Bool) : Bool :=
  !aumentaEstimacion || ingresosNoConsideradosDemostrados

/-- Art. 247 COOTAD: veto ejecutivo hasta 15 diciembre; pronunciamiento legislativo hasta 20 diciembre;
    rechazo requiere 2/3; silencio al 20 diciembre aprueba observaciones del ejecutivo. -/
def mesVetoPresupuestoArt247 : Nat := 12
def diaLimiteVetoArt247 : Nat := 15
def diaLimitePronunciamientoVetoArt247 : Nat := 20

def vetoEjecutivoEnPlazoArt247 (mes dia : Nat) : Bool :=
  decide (mes < mesVetoPresupuestoArt247 ||
          (mes == mesVetoPresupuestoArt247 && dia ≤ diaLimiteVetoArt247))

def resolucionVetoPresupuestarioArt247
    (mes dia : Nat) (sePronuncioEnPlazo : Bool) (votosRechazo totalMiembrosLegislativo : Nat) : Bool :=
  let dentroPlazo20Dic :=
    decide (mes < mesVetoPresupuestoArt247 ||
            (mes == mesVetoPresupuestoArt247 && dia ≤ diaLimitePronunciamientoVetoArt247))
  if sePronuncioEnPlazo && dentroPlazo20Dic then
    totalMiembrosLegislativo > 0 && decide (votosRechazo * 3 ≥ totalMiembrosLegislativo * 2)
  else
    false

/-- Art. 248 COOTAD: sanción por el ejecutivo dentro de `3` días desde aprobación legislativa. -/
def plazoSancionPresupuestoDiasArt248 : Dias := ⟨3⟩

def sancionPresupuestoEnPlazoArt248 (diasDesdeAprobacion : Dias) : Bool :=
  decide (diasDesdeAprobacion.valor ≤ plazoSancionPresupuestoDiasArt248.valor)

/-- Art. 249 COOTAD: asignación mínima del `10 %` (`1000` bps) de ingresos no tributarios a grupos prioritarios. -/
def pisoGruposPrioritariosBpsArt249 : PuntosBase := ⟨1000⟩

def cumplePiso10GruposPrioritariosArt249 (asignacionSocial ingresosNoTributarios : CentavosUSD) : Bool :=
  decide (asignacionSocial.valor * 10000 ≥ ingresosNoTributarios.valor * pisoGruposPrioritariosBpsArt249.valor)

/-- Art. 250 COOTAD: calendario trimestral de ejecución coherente con el PDOT. -/
def programacionTrimestralValidaArt250 (detalladaPorTrimestres coherenteConPDOT : Bool) : Bool :=
  detalladaPorTrimestres && coherenteConPDOT

/-- Art. 251 COOTAD: fijación de cupos mensuales en los primeros `8` días de cada mes;
    compromisos impagos al 31 de diciembre quedan anulados para liquidación definitiva. -/
def diaLimiteCuposMensualesArt251 : Nat := 8

def fijacionCuposMensualesEnPlazoArt251 (diaDelMes : Nat) : Bool :=
  diaDelMes > 0 && decide (diaDelMes ≤ diaLimiteCuposMensualesArt251)

def compromisoNoSatisfechoAnuladoArt251 (satisfechoAl31Diciembre : Bool) : Bool :=
  !satisfechoAl31Diciembre

/-- Art. 253 COOTAD: prohibición absoluta de destinar fondos de terceros a egresos distintos de sus beneficiarios. -/
def usoFondosTercerosPermitidoArt253 (entregaAPropiosBeneficiarios : Bool) : Bool :=
  entregaAPropiosBeneficiarios

/-- Art. 254 COOTAD: prohibido todo egreso fuera del presupuesto del ejercicio vigente. -/
def egresoConCargoVigentePermitidoArt254 (conCargoAlEjercicioVigente : Bool) : Bool :=
  conCargoAlEjercicioVigente

/-- Art. 255 COOTAD: medios exclusivos de reforma presupuestaria. -/
def medioReformaReconocidoArt255 (_m : MedioReformaPresupuestariaArt255) : Bool := true

/-- Art. 256 COOTAD: traspasos dentro de misma área autorizados por ejecutivo; entre distintas áreas por legislativo. -/
def autoridadTraspasoCreditoValidaArt256
    (entreAreasDistintas autorizoEjecutivo autorizoLegislativo disponibilidadesSuficientes : Bool) : Bool :=
  disponibilidadesSuficientes &&
  (if entreAreasDistintas then autorizoLegislativo else autorizoEjecutivo)

/-- Art. 257 COOTAD: prohibiciones de traspasos de créditos y sus excepciones legales. -/
def traspasoCreditoPermitidoArt257
    (negadoSinTramiteSuplemento creaCargosSinExcepcion dePlanGeneralORegional deDeudaSinExcepcion : Bool) : Bool :=
  !negadoSinTramiteSuplemento && !creaCargosSinExcepcion && !dePlanGeneralORegional && !deDeudaSinExcepcion

/-- Art. 258 COOTAD: deber de informar al legislativo en la sesión más próxima sobre traspasos autorizados. -/
def informeTraspasosAlLegislativoArt258 (informoEnSesionProxima : Bool) : Bool :=
  informoEnSesionProxima

/-- Art. 259 COOTAD: suplementos de crédito con 4 condiciones acumulativas y sin disminuir partidas existentes. -/
def suplementoCreditoValidoArt259
    (disminuyePartidasExistentes urgenteEImprevista cubribleConImprevistosOTraspasos
     respaldoNuevaFuenteORendimiento afectaDeudaOInversiones : Bool) : Bool :=
  !disminuyePartidasExistentes && urgenteEImprevista && !cubribleConImprevistosOTraspasos &&
  respaldoNuevaFuenteORendimiento && !afectaDeudaOInversiones

/-- Art. 260 COOTAD: suplementos de crédito solicitados en el segundo semestre (`mes ≥ 7`), salvo emergencia. -/
def mesInicioSegundoSemestreArt260 : Nat := 7

def oportunidadSolicitudSuplementoArt260 (mes : Nat) (situacionEmergencia informeFinanciero : Bool) : Bool :=
  informeFinanciero && (situacionEmergencia || decide (mes ≥ mesInicioSegundoSemestreArt260))

/-- Art. 261 COOTAD: reducción de créditos por el legislativo ante caída de ingresos para equilibrio presupuestario. -/
def reduccionCreditoValidaArt261 (ingresosTiendenASerInferiores peticionEjecutivoYInforme resolvioLegislativo : Bool) : Bool :=
  ingresosTiendenASerInferiores && peticionEjecutivoYInforme && resolvioLegislativo

/-- Art. 262 COOTAD: consulta a responsables de programas antes de reducciones de crédito. -/
def consultaPreviaReduccionValidaArt262 (consultoResponsablesProgramas : Bool) : Bool :=
  consultoResponsablesProgramas

/-- Art. 263 COOTAD: cierre al 31 de diciembre; prohibición absoluta de contraer obligaciones posteriores con cargo anterior. -/
def obligacionPostCierrePermitidaArt263 (contraidaDespues31DiciembreCargoAnterior : Bool) : Bool :=
  !contraidaDespues31DiciembreCargoAnterior

/-- Art. 264 COOTAD: validez en el año siguiente de bienes o servicios recibidos antes del cierre. -/
def obligacionPreCierreImputableArt264 (recibidoAntesCierre imputaDeudasEjerciciosAnteriores : Bool) : Bool :=
  recibidoAntesCierre && imputaDeudasEjerciciosAnteriores

/-- Art. 265 COOTAD: liquidación hasta el 31 de enero (`mes == 1 ∧ dia ≤ 31`) y determinación de superávit o déficit. -/
def mesLiquidacionPresupuestoArt265 : Nat := 1
def diaLimiteLiquidacionArt265 : Nat := 31

def liquidacionPresupuestoEnPlazoArt265 (mes dia : Nat) : Bool :=
  mes == mesLiquidacionPresupuestoArt265 && dia > 0 && decide (dia ≤ diaLimiteLiquidacionArt265)

def resultadoSuperavitODeficitArt265 (recursosORentas obligacionesOGastos : CentavosUSD) : ResultadoPresupuestarioArt265 :=
  if recursosORentas.valor > obligacionesOGastos.valor then .superavit
  else if recursosORentas.valor == obligacionesOGastos.valor then .equilibrio
  else .deficit

/-- Art. 266 COOTAD: convocatoria anual a asamblea territorial para informar ejecución presupuestaria y prioridades. -/
def rendicionAnualAsambleaTerritorialArt266 (convocoAsambleaYInformo : Bool) : Bool :=
  convocoAsambleaYInformo

/-- Art. 267 COOTAD: presupuestos anexos de empresas públicas aprobados por directorio, con servicio de deuda. -/
def presupuestoAnexoEmpresaValidoArt267 (aprobadoDirectorio conocidoLegislativo cubreServicioDeuda : Bool) : Bool :=
  aprobadoDirectorio && conocidoLegislativo && cubreServicioDeuda

/-- Art. 269 COOTAD: fondo general de ingresos de la empresa pública de GAD. -/
def fondoGeneralIngresosEmpresaArt269 (todosIngresosAlFondoGeneral : Bool) : Bool :=
  todosIngresosAlFondoGeneral

/-- Art. 270 COOTAD: presupuesto de gastos empresariales dividido por programas, actividades y proyectos. -/
def estructuraGastosEmpresaValidaArt270 (porProgramasYActividadesConPartidas : Bool) : Bool :=
  porProgramasYActividadesConPartidas

/-- Art. 271 COOTAD: reformas en mismo programa por gerente; entre programas distintos requiere informe del directorio. -/
def reformaPresupuestoEmpresaValidaArt271
    (entreProgramasDistintos autorizoGerente informeFavorableDirectorio : Bool) : Bool :=
  autorizoGerente && (!entreProgramasDistintos || informeFavorableDirectorio)

/-- Art. 272 COOTAD: excedentes de empresa pública: participación empresarial a reinversión; del GAD no reinvertidos a su presupuesto. -/
def destinoExcedentesEmpresaGADArt272 (esParticipacionGAD invertidoOReinvertido : Bool) : Bool :=
  !esParticipacionGAD || !invertidoOReinvertido

/-- Art. 273 COOTAD: fondos de terceros clasificados por entidad beneficiaria y depositados en cuentas bancarias especiales. -/
def depositoFondosTercerosValidoArt273 (clasificadoPorBeneficiaria enCuentaBancariaEspecial : Bool) : Bool :=
  clasificadoPorBeneficiaria && enCuentaBancariaEspecial

/-- Art. 274 COOTAD: obligación de zonificar infraestructura de servicios públicos para evitar desplazamientos innecesarios. -/
def zonificacionInfraestructuraServiciosArt274 (zonificado segunPDOT : Bool) : Bool :=
  zonificado && segunPDOT

/-- Art. 274-1 COOTAD: informe semestral (`≤ 6` meses) sobre obras paralizadas, suspendidas o inconclusas al legislativo y web. -/
def periodicidadInformeObrasParalizadasMesesArt274_1 : Meses := ⟨6⟩

def informeObrasParalizadasEnPlazoArt274_1
    (mesesDesdeUltimoInforme : Meses) (informeMotivoYWebActualizado : Bool) : Bool :=
  informeMotivoYWebActualizado && decide (mesesDesdeUltimoInforme.valor ≤ periodicidadInformeObrasParalizadasMesesArt274_1.valor)

/-- Art. 275 COOTAD: modalidades habilitadas para gobiernos parroquiales rurales (directa, contrato o gestión compartida). -/
def modalidadPermitidaParroquiaRuralArt275 (m : ModalidadGestionGADArt275) : Bool :=
  match m with
  | .directa => true
  | .porContrato => true
  | .gestionCompartida => true
  | _ => false

/-- Art. 278-1 COOTAD: al menos `80 %` (`8000` bps) de servicios contratados y mano de obra local, salvo justificación técnica. -/
def cuotaMinimaLocalContratacionBpsArt278_1 : PuntosBase := ⟨8000⟩

def cumpleCuotaLocal80Art278_1
    (montoOManoObraLocal totalContratado : CentavosUSD) (justificacionTecnicaMotivada : Bool) : Bool :=
  justificacionTecnicaMotivada ||
  (totalContratado.valor > 0 &&
   decide (montoOManoObraLocal.valor * 10000 ≥ totalContratado.valor * cuotaMinimaLocalContratacionBpsArt278_1.valor))

/-- Art. 278-2 COOTAD: consultorías únicamente cuando no exista talento humano o equipos propios; prohibidas para tareas ordinarias. -/
def contratacionConsultoriaPermitidaArt278_2
    (necesidadEspecializada certificacionIndisponibilidadTH tareaAdministrativaOrdinaria : Bool) : Bool :=
  necesidadEspecializada && certificacionIndisponibilidadTH && !tareaAdministrativaOrdinaria

/-- Art. 279 COOTAD: prohibición absoluta de subdelegar servicios públicos delegados por otro nivel de gobierno. -/
def delegacionEntreNivelesPermitidaArt279
    (actoNormativoYConvenio servicioYaDelegadoPorOtroNivel : Bool) : Bool :=
  actoNormativoYConvenio && !servicioYaDelegadoPorOtroNivel

/-- Art. 280 COOTAD: convenios de cogestión de obras concurrentes entre dos o más GAD. -/
def convenioCogestionObrasValidoArt280 (defineCoparticipacionFinanciamientoYControl : Bool) : Bool :=
  defineCoparticipacionFinanciamientoYControl

/-- Art. 281 COOTAD: exención de CEM e incremento predial por cogestión con aporte comunitario. -/
def exencionCogestionComunitariaArt281 (trabajoOAporteComunitarioValorado : Bool) : Bool :=
  trabajoOAporteComunitarioValorado

/-- Art. 282 COOTAD: delegación a economía mixta (excluido agua/riego); sector público ≥ `51 %` (`5100` bps). -/
def participacionPublicaMinimaMixtaBpsArt282 : PuntosBase := ⟨5100⟩

def delegacionEconomiaMixtaValidaArt282
    (esAguaORiego concursoPublico accionesSectorPublico totalAcciones : Nat) : Bool :=
  esAguaORiego == 0 && concursoPublico == 1 && totalAcciones > 0 &&
  decide (accionesSectorPublico * 10000 ≥ totalAcciones * participacionPublicaMinimaMixtaBpsArt282.valor)

/-- Art. 283 COOTAD: delegación excepcional a iniciativa privada solo por incapacidad justificada o calamidad/desastre y concurso. -/
def delegacionIniciativaPrivadaPermitidaArt283
    (incapacidadTecnicaEconomicaJustificada calamidadODesastreNatural concursoPublico : Bool) : Bool :=
  concursoPublico && (incapacidadTecnicaEconomicaJustificada || calamidadODesastreNatural)

/-- Art. 284 COOTAD: control ejecutivo de obras y servicios bajo cualquier modalidad y fomento de control social. -/
def controlEjecutivoYControlSocialArt284 (ejerceControlEjecutivo facilitaControlSocial : Bool) : Bool :=
  ejerceControlEjecutivo && facilitaControlSocial

/-- Art. 285 COOTAD: distinción entre mancomunidad (contiguos del mismo nivel) y consorcio (no contiguos o distinto nivel). -/
def tipoAsociacionGADArt285 (mismoNivel sonContiguos : Bool) : TipoAsociacionGADArt285 :=
  if mismoNivel && sonContiguos then .mancomunidad else .consorcio

/-- Art. 287 COOTAD: cuatro requisitos acumulativos para conformación de mancomunidad. -/
def conformacionMancomunidadValidaArt287
    (resolucionesLegislativas convenioCompleto publicadoRO inscritoCNC : Bool) : Bool :=
  resolucionesLegislativas && convenioCompleto && publicadoRO && inscritoCNC

/-- Art. 288 COOTAD: reforma a convenio de mancomunidad exige mismo trámite y adenda. -/
def reformaConvenioMancomunidadValidaArt288 (resolucionesLegislativas adendaSuscrita : Bool) : Bool :=
  resolucionesLegislativas && adendaSuscrita

/-- Art. 289 COOTAD: creación de empresas públicas en mancomunidad o consorcio por acto normativo. -/
def creacionEmpresaMancomunadaValidaArt289 (actoNormativoMancomunado : Bool) : Bool :=
  actoNormativoMancomunado

/-- Art. 292 COOTAD: separación de mancomunidad o consorcio condicionada a asumir compromisos económicos y no afectar objeto. -/
def separacionMancomunidadValidaArt292 (asumioCompromisosEconomicos afectaObjeto : Bool) : Bool :=
  asumioCompromisosEconomicos && !afectaObjeto

/-- Art. 293 COOTAD: convenios de hermanamiento y cooperación internacional bajo tratados y soberanía. -/
def convenioHermanamientoValidoArt293 (acordeTratadosYBeneficioReciproco : Bool) : Bool :=
  acordeTratadosYBeneficioReciproco

/-- Art. 300 COOTAD: aprobación de planes de desarrollo por legislativo requiere resolución favorable del consejo de planificación. -/
def aprobacionPlanDesarrolloValidaArt300 (resolucionFavorableConsejoPlanificacion : Bool) : Bool :=
  resolucionFavorableConsejoPlanificacion

/-- Art. 301 COOTAD: sesiones de consejo de planificación convocadas y presididas por máxima autoridad electa. -/
def sesionConsejoPlanificacionValidaArt301 (convocaYPresideMaximaAutoridad : Bool) : Bool :=
  convocaYPresideMaximaAutoridad

/-- Art. 302 COOTAD: gratuidad de la participación ciudadana (prohibido cobrar salvo casos expresos en ley). -/
def cobroDerechoParticipacionPermitidoArt302 (previstoExpresamentePorLey : Bool) : Bool :=
  previstoExpresamentePorLey

/-- Art. 303 COOTAD: consulta obligatoria frente a medidas que puedan afectar derechos colectivos. -/
def consultaDerechosColectivosRequeridaArt303 (puedeAfectarDerechosColectivos realizoConsulta : Bool) : Bool :=
  !puedeAfectarDerechosColectivos || realizoConsulta

/-- Art. 304 COOTAD: asamblea del sistema de participación convocada al menos `2` veces por año. -/
def minAsambleasAnualesParticipacionArt304 : Nat := 2

def convocatoriaAsambleaParticipacionCumplidaArt304 (asambleasAnuales : Nat) : Bool :=
  decide (asambleasAnuales ≥ minAsambleasAnualesParticipacionArt304)

/-- Art. 306 COOTAD: elección de directivos barriales/parroquiales urbanos por voto universal, directo y secreto. -/
def eleccionDirectivaBarrialValidaArt306 (universalDirectaYSecreta pobladoresEmpadronados : Bool) : Bool :=
  universalDirectaYSecreta && pobladoresEmpadronados

/-- Art. 307 COOTAD: funciones legales de consejos barriales y parroquiales urbanos. -/
def funcionConsejoBarrialValidaArt307 (_f : FuncionConsejoBarrialArt307) : Bool := true

/-- Art. 309 COOTAD: iniciativa popular normativa local ciudadana para proponer o derogar normas GAD. -/
def iniciativaPopularNormativaLocalArt309 (esCiudadano cumpleRequisitosLey : Bool) : Bool :=
  esCiudadano && cumpleRequisitosLey

/-- Art. 310 COOTAD: revocatoria de mandato aplicable a todas las autoridades de elección popular de GAD. -/
def revocatoriaMandatoAutoridadGADArt310 (autoridadEleccionPopular conformeLeyParticipacion : Bool) : Bool :=
  autoridadEleccionPopular && conformeLeyParticipacion

/-- Art. 312 COOTAD: sanciones políticas, administrativas y remoción/revocatoria por incumplir participación ciudadana. -/
def sancionIncumplimientoParticipacionArt312 (incumplioNormasParticipacion : Bool) : Bool :=
  incumplioNormasParticipacion

/-- Art. 313 COOTAD: financiamiento asociativo nacional: `5` por mil (`50` bps) para provinciales/municipales;
    `3 %` (`300` bps) para parroquiales rurales (`1 %` = `100` bps nacional + `2 %` = `200` bps provincial);
    rendición de cuentas semestral (`≤ 6` meses). -/
def aporteAsociativoProvMunBpsArt313 : PuntosBase := ⟨50⟩
def aporteAsociativoParroquialNacionalBpsArt313 : PuntosBase := ⟨100⟩
def aporteAsociativoParroquialProvincialBpsArt313 : PuntosBase := ⟨200⟩
def periodicidadRendicionAsociativaMesesArt313 : Meses := ⟨6⟩

def aporteEntidadAsociativaCentavosArt313
    (nivel : NivelAsociativoGADArt313) (transferenciasPGE : CentavosUSD) : CentavosUSD × CentavosUSD :=
  match nivel with
  | .provincialOMunicipal =>
      (⟨aplicarPuntosBase transferenciasPGE.valor aporteAsociativoProvMunBpsArt313⟩, ⟨0⟩)
  | .parroquialRural =>
      (⟨aplicarPuntosBase transferenciasPGE.valor aporteAsociativoParroquialNacionalBpsArt313⟩,
       ⟨aplicarPuntosBase transferenciasPGE.valor aporteAsociativoParroquialProvincialBpsArt313⟩)

def rendicionAsociativaEnPlazoArt313 (mesesDesdeUltima : Meses) : Bool :=
  decide (mesesDesdeUltima.valor ≤ periodicidadRendicionAsociativaMesesArt313.valor)

/-- Art. 316 COOTAD: clases de sesiones, publicidad/transmisión salvo reserva, y convocatoria ≥ `72` horas fuera de sede. -/
def anticipacionMinimaFueraSedeHorasArt316 : Horas := ⟨72⟩

def sesionFueraSedeValidaArt316
    (clase : ClaseSesionGADArt316) (horasAnticipacion : Horas) (convocoMaximaAutoridad : Bool) : Bool :=
  let _ := clase
  convocoMaximaAutoridad && decide (horasAnticipacion.valor ≥ anticipacionMinimaFueraSedeHorasArt316.valor)

/-- Art. 317 COOTAD: paridad de género en elección de segunda autoridad ejecutiva (excepción si todos del mismo género). -/
def eleccionSegundaAutoridadParitariaArt317
    (generoDistintoAlTitular todosVocalesMismoGenero : Bool) : Bool :=
  generoDistintoAlTitular || todosVocalesMismoGenero

/-- Art. 318 COOTAD: sesiones ordinarias: cada `8` días (regional/DM/municipal), ≥ `1`/mes (provincial/Galápagos),
    ≥ `2`/mes (parroquial rural); convocatoria ≥ `72` horas; cambio orden del día por mayoría absoluta al inicio. -/
def intervaloMaxOrdinariaCantonalDiasArt318 : Dias := ⟨8⟩
def minSesionesMesProvincialArt318 : Nat := 1
def minSesionesMesParroquialArt318 : Nat := 2
def anticipacionConvocatoriaOrdinariaHorasArt318 : Horas := ⟨72⟩

def frecuenciaYConvocatoriaOrdinariaValidaArt318
    (nivel : NivelOrganoOrdinarioArt318) (diasIntervalo sesionesAlMes : Nat) (horasAnticipacion : Horas) : Bool :=
  decide (horasAnticipacion.valor ≥ anticipacionConvocatoriaOrdinariaHorasArt318.valor) &&
  match nivel with
  | .regionalOMetropolitanoOMunicipal => decide (diasIntervalo ≤ intervaloMaxOrdinariaCantonalDiasArt318.valor)
  | .provincialOGalapagos => decide (sesionesAlMes ≥ minSesionesMesProvincialArt318)
  | .juntaParroquialRural => decide (sesionesAlMes ≥ minSesionesMesParroquialArt318)

def cambioOrdenDiaValidoArt318
    (ordenYaAprobado requiereInformeTecnicoOJuridico : Bool) (votosAFavor totalIntegrantes : Nat) : Bool :=
  !ordenYaAprobado && !requiereInformeTecnicoOJuridico &&
  totalIntegrantes > 0 && decide (votosAFavor * 2 > totalIntegrantes)

/-- Art. 319 COOTAD: sesión extraordinaria por ejecutivo o al menos `1/3` de miembros, con ≥ `24` horas de anticipación. -/
def anticipacionConvocatoriaExtraordinariaHorasArt319 : Horas := ⟨24⟩

def convocatoriaExtraordinariaValidaArt319
    (convocoEjecutivo : Bool) (solicitantes totalMiembros : Nat)
    (horasAnticipacion : Horas) (soloPuntosExpresos : Bool) : Bool :=
  soloPuntosExpresos &&
  decide (horasAnticipacion.valor ≥ anticipacionConvocatoriaExtraordinariaHorasArt319.valor) &&
  (convocoEjecutivo || (totalMiembros > 0 && decide (solicitantes * 3 ≥ totalMiembros)))

/-- Art. 320 COOTAD: quórum de mayoría absoluta conformada por la mitad más uno de los miembros. -/
def quorumMayoriaAbsolutaGADArt320 (miembrosPresentes totalMiembros : Nat) : Bool :=
  totalMiembros > 0 && decide (miembrosPresentes ≥ totalMiembros / 2 + 1)

/-- Art. 321 COOTAD: votación sin abstención en nominal razonada; voto en blanco suma a mayoría; voto dirimente en empate. -/
def votacionGADValidaArt321
    (forma : FormaVotacionGADArt321) (seAbstuvoORetiro : Bool)
    (votosAFavor votosEnContra : Nat) (votoDirimenteEjecutivo : Bool) : Bool × Bool :=
  let valida := match forma with
    | .nominalRazonada => !seAbstuvoORetiro
    | _ => true
  let aprobada := decide (votosAFavor > votosEnContra) ||
                  (votosAFavor == votosEnContra && votoDirimenteEjecutivo)
  (valida, aprobada)

/-- Art. 323 COOTAD: acuerdos/resoluciones por mayoría simple en 1 debate; juntas parroquiales requieren `2` sesiones
    en días distintos para PDOT, POA/presupuesto y mancomunidades/consorcios. -/
def sesionesParroquialMateriaEspecialArt323 : Nat := 2

def aprobacionAcuerdoResolucionArt323
    (esParroquialMateriaEspecial : Bool) (sesionesDiasDistintos votosAFavor votosEnContra : Nat) : Bool :=
  let sesionesOk :=
    if esParroquialMateriaEspecial then decide (sesionesDiasDistintos ≥ sesionesParroquialMateriaEspecialArt323)
    else decide (sesionesDiasDistintos ≥ 1)
  sesionesOk && decide (votosAFavor > votosEnContra)

/-- Art. 324 COOTAD: remisión digital de gacetas oficiales a Asamblea Nacional dentro de `90` días de expedición. -/
def plazoRemisionGacetaAsambleaDiasArt324 : Dias := ⟨90⟩

def remisionGacetaEnPlazoArt324 (diasDesdeExpedicion : Dias) (publicadaEnGacetaYWeb : Bool) : Bool :=
  publicadaEnGacetaYWeb && decide (diasDesdeExpedicion.valor ≤ plazoRemisionGacetaAsambleaDiasArt324.valor)

/-- Art. 325 COOTAD: consulta prelegislativa obligatoria si afecta derechos colectivos; máximo `2` representantes
    por cada organización inscrita. -/
def maxRepresentantesPorOrganizacionArt325 : Nat := 2

def consultaPrelegislativaValidaArt325
    (afectaDerechosColectivos cumplio4Fases : Bool) (representantesPorOrg : Nat) : Bool :=
  !afectaDerechosColectivos ||
  (cumplio4Fases && decide (representantesPorOrg ≤ maxRepresentantesPorOrganizacionArt325))

/-- Art. 327 COOTAD: comisiones permanentes designadas por período de `2` años; obligatorias mesa, planificación y género. -/
def periodoComisionPermanenteAniosArt327 : Anios := ⟨2⟩

def designacionComisionesPermanentesValidaArt327
    (tieneMesaPlanificacionEIgualdad aniosPeriodo : Anios) (todosIntegranAlMenosUna : Bool) : Bool :=
  let _ := aniosPeriodo
  tieneMesaPlanificacionEIgualdad.valor == 1 &&
  todosIntegranAlMenosUna

def comisionEnPeriodoVigenteArt327 (aniosDesignacion : Anios) : Bool :=
  aniosDesignacion.valor > 0 && decide (aniosDesignacion.valor ≤ periodoComisionPermanenteAniosArt327.valor)

/-- Art. 328 COOTAD: prohibiciones a órganos legislativos GAD (incluye mínimo `10 %` grupos prioritarios). -/
def pisoPresupuestoGruposPrioritariosBpsArt328 : PuntosBase := ⟨1000⟩

def actoLegislativoGADValidoArt328
    (interfiereOtroNivel afectaAmbiente disminuyeIngresosOtros : Bool)
    (asignacionPrioritaria totalPresupuesto : CentavosUSD) : Bool :=
  !interfiereOtroNivel && !afectaAmbiente && !disminuyeIngresosOtros &&
  decide (asignacionPrioritaria.valor * 10000 ≥ totalPresupuesto.valor * pisoPresupuestoGruposPrioritariosBpsArt328.valor)

/-- Art. 329 COOTAD: incompatibilidades hasta `4to` grado de consanguinidad y `2do` de afinidad; excepción vocales
    parroquiales rurales y cátedra universitaria. -/
def maxGradoConsanguinidadArt329 : Nat := 4
def maxGradoAfinidadArt329 : Nat := 2

def gestionPermitidaLegisladorGADArt329
    (gradoConsanguinidad gradoAfinidad : Nat) (esCatedraUniversitaria esVocalParroquialOtroCargo : Bool) : Bool :=
  let parentescoProhibido :=
    (gradoConsanguinidad > 0 && decide (gradoConsanguinidad ≤ maxGradoConsanguinidadArt329)) ||
    (gradoAfinidad > 0 && decide (gradoAfinidad ≤ maxGradoAfinidadArt329))
  !parentescoProhibido && (esCatedraUniversitaria || esVocalParroquialOtroCargo || true)

def cargoPublicoCompatibleLegisladorArt329 (desempenaOtroCargoPublico esCatedra esVocalParroquial : Bool) : Bool :=
  !desempenaOtroCargoPublico || esCatedra || esVocalParroquial

/-- Art. 330 COOTAD: excepción de contratos o juicio de expropiación con miembros o parientes hasta 4to/2do grado
    cuando la obra pública sea indispensable. -/
def contratoExpropiacionParientePermitidoArt330 (esExpropiacionObraPublicaIndispensable conformeLey : Bool) : Bool :=
  esExpropiacionObraPublicaIndispensable && conformeLey

/-- Art. 331 COOTAD: prohibiciones al ejecutivo de GAD (incluye nepotismo hasta 4to/2do grado y excepción parroquial). -/
def maxGradoConsanguinidadNepotismoArt331 : Nat := 4
def maxGradoAfinidadNepotismoArt331 : Nat := 2

def designacionOContratoEjecutivoPermitidoArt331
    (gradoConsanguinidad gradoAfinidad : Nat) (enBeneficioPrivadoSinEmergencia : Bool) : Bool :=
  !enBeneficioPrivadoSinEmergencia &&
  !(gradoConsanguinidad > 0 && decide (gradoConsanguinidad ≤ maxGradoConsanguinidadNepotismoArt331)) &&
  !(gradoAfinidad > 0 && decide (gradoAfinidad ≤ maxGradoAfinidadNepotismoArt331))

/-- Art. 332 COOTAD: remoción de dignatarios GAD requiere mayoría calificada de `2/3` del legislativo y debido proceso. -/
def remocionVotosDosTerciosArt332 (votosAFavor totalIntegrantes : Nat) (debidoProcesoComprobado : Bool) : Bool :=
  debidoProcesoComprobado && totalIntegrantes > 0 && decide (votosAFavor * 3 ≥ totalIntegrantes * 2)

/-- Art. 333 COOTAD: causales de remoción del ejecutivo GAD; ausencia injustificada > `3` días hábiles sin encargo. -/
def umbralAusenciaEjecutivoDiasHabilesArt333 : Dias := ⟨3⟩

def configuraCausalRemocionEjecutivoArt333
    (c : CausalRemocionEjecutivoArt333) (diasAusenciaHabiles : Dias)
    (encargoSubrogante causaJustificada nexoCausalObrasComprobado : Bool) : Bool :=
  match c with
  | .ausenciaInjustificadaMas3DiasHabiles =>
      !encargoSubrogante && !causaJustificada &&
      decide (diasAusenciaHabiles.valor > umbralAusenciaEjecutivoDiasHabilesArt333.valor)
  | .omisionInjustificadaObrasParalizadas => nexoCausalObrasComprobado && !causaJustificada
  | .incumplimientoLegalOrdenanzasResoluciones => !causaJustificada
  | _ => true

/-- Art. 334 COOTAD: remoción de consejeros, concejales y vocales; inasistencia injustificada a `3` sesiones consecutivas. -/
def umbralInasistenciasConsecutivasArt334 : Nat := 3

def configuraCausalRemocionLegislativoArt334
    (inhabilidadOCausalEjecutivo : Bool) (inasistenciasConsecutivasInjustificadas : Nat) : Bool :=
  inhabilidadOCausalEjecutivo ||
  decide (inasistenciasConsecutivasInjustificadas ≥ umbralInasistenciasConsecutivasArt334)

/-- Art. 335 COOTAD: denuncia contra ejecutivo se presenta ante subrogante; contra viceprefecto ante prefecto. -/
def organoSustanciadorDenunciaRemocionArt335
    (contraEjecutivo contraViceprefecto anteSubrogante antePrefecto : Bool) : Bool :=
  if contraEjecutivo then anteSubrogante
  else if contraViceprefecto then antePrefecto
  else true

/-- Art. 336 COOTAD: plazos reglados del procedimiento de remoción:
    remisión en `2`d, calificación en `5`d, prueba `10`d, informe `5`d, convocatoria `2`d;
    consulta TCE: solicitud en `3`d, remisión expediente en `2`d, pronunciamiento TCE en `10`d;
    sucesión prefecto/viceprefecto: > `1` año → elección CNE en `30`d; ≤ `1` año → designa consejo provincial. -/
def terminoRemisionComisionDiasArt336 : Dias := ⟨2⟩
def terminoCalificacionComisionDiasArt336 : Dias := ⟨5⟩
def terminoPruebaRemocionDiasArt336 : Dias := ⟨10⟩
def terminoInformeComisionDiasArt336 : Dias := ⟨5⟩
def terminoConvocatoriaSesionRemocionDiasArt336 : Dias := ⟨2⟩
def terminoSolicitudConsultaTCEDiasArt336 : Dias := ⟨3⟩
def terminoRemisionExpedienteTCEDiasArt336 : Dias := ⟨2⟩
def terminoPronunciamientoTCEDiasArt336 : Dias := ⟨10⟩
def umbralSucesionEleccionPrefecturaAniosArt336 : Anios := ⟨1⟩
def plazoConvocatoriaEleccionPrefecturaDiasArt336 : Dias := ⟨30⟩

def plazosSustanciacionRemocionEnTerminoArt336
    (dRemision dCalif dPrueba dInforme dConvocatoria : Dias) : Bool :=
  decide (dRemision.valor ≤ terminoRemisionComisionDiasArt336.valor) &&
  decide (dCalif.valor ≤ terminoCalificacionComisionDiasArt336.valor) &&
  decide (dPrueba.valor == terminoPruebaRemocionDiasArt336.valor) &&
  decide (dInforme.valor ≤ terminoInformeComisionDiasArt336.valor) &&
  decide (dConvocatoria.valor ≤ terminoConvocatoriaSesionRemocionDiasArt336.valor)

def plazosConsultaTCEEnTerminoArt336 (dSolicitud dRemisionExp dPronunciamiento : Dias) : Bool :=
  decide (dSolicitud.valor ≤ terminoSolicitudConsultaTCEDiasArt336.valor) &&
  decide (dRemisionExp.valor ≤ terminoRemisionExpedienteTCEDiasArt336.valor) &&
  decide (dPronunciamiento.valor ≤ terminoPronunciamientoTCEDiasArt336.valor)

def sucesionFaltaSimultaneaPrefecturaArt336 (aniosRestantes : Anios) (diasConvocatoriaCNE : Dias) : Bool :=
  if decide (aniosRestantes.valor > umbralSucesionEleccionPrefecturaAniosArt336.valor) then
    decide (diasConvocatoriaCNE.valor ≤ plazoConvocatoriaEleccionPrefecturaDiasArt336.valor)
  else true

/-- Art. 337 COOTAD: autoridad permanece en funciones mientras el TCE resuelve la consulta oportuna. -/
def autoridadPermaneceEnFuncionesArt337 (solicitoConsultaEnTermino tceSePronuncio : Bool) : Bool :=
  solicitoConsultaEnTermino && !tceSePronuncio

/-- Art. 338 COOTAD: entidades y personas jurídicas creadas por GAD forman parte del sector público. -/
def entidadCreadaPorGadEsSectorPublicoArt338 (creadaPorActoNormativoGAD : Bool) : Bool :=
  creadaPorActoNormativoGAD

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % (0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-208", categoria := .no_operativa, resumen := "Remisión a leyes sectoriales y vigencia de Ley 010 y Ley 047 sobre recursos no renovables.", funcionesAsociadas := [] }
  , { unidadId := "art-209", categoria := .regla_determinista, resumen := "Destino de transferencias compensatorias hacia desarrollo humano, ambiente e inversión de capital.", funcionesAsociadas := ["destinoTransferenciaNoRenovablesValidoArt209"] }
  , { unidadId := "art-210", categoria := .no_operativa, resumen := "Remisión a leyes sectoriales para beneficiarios y fórmulas de distribución.", funcionesAsociadas := [] }
  , { unidadId := "art-211", categoria := .regla_determinista, resumen := "Endeudamiento GAD como ingreso no permanente destinado exclusivamente a egresos no permanentes del PDOT.", funcionesAsociadas := ["endeudamientoGADPermitidoArt211"] }
  , { unidadId := "art-212", categoria := .no_operativa, resumen := "Remisión del endeudamiento público GAD a la Constitución y ley de finanzas públicas.", funcionesAsociadas := [] }
  , { unidadId := "art-213", categoria := .regla_derrotable, resumen := "Prohibición de deuda flotante sobre caja y de compromisos fuera de POA en el último semestre.", funcionesAsociadas := ["mesesUltimoSemestrePeriodoArt213", "registroDeudaFlotantePermitidoArt213", "compromisoUltimoSemestrePermitidoArt213"] }
  , { unidadId := "art-214", categoria := .regla_determinista, resumen := "Subrogación excepcional de deuda GAD por el gobierno central con dictamen y contragarantías.", funcionesAsociadas := ["subrogacionDeudaGADValidaArt214"] }
  , { unidadId := "art-216", categoria := .regla_determinista, resumen := "Ejercicio financiero anual (1 enero–31 diciembre) y prohibición absoluta de prórroga presupuestaria.", funcionesAsociadas := ["mesInicioEjercicioArt216", "mesFinEjercicioArt216", "diaFinEjercicioArt216", "fechaEnEjercicioFinancieroArt216", "prorrogaPresupuestoAnteriorPermitidaArt216"] }
  , { unidadId := "art-217", categoria := .regla_determinista, resumen := "Principio de unidad presupuestaria, fondo general de ingresos y prohibición de destinaciones especiales.", funcionesAsociadas := ["unidadPresupuestariaCumplidaArt217"] }
  , { unidadId := "art-218", categoria := .regla_determinista, resumen := "Aprobación legislativa del presupuesto general GAD y conocimiento de presupuestos empresariales.", funcionesAsociadas := ["aprobacionYConocimientoPresupuestarioArt218"] }
  , { unidadId := "art-219", categoria := .regla_determinista, resumen := "Calificación como inversión del gasto en educación, salud, seguridad ciudadana y ambiente.", funcionesAsociadas := ["gastoSocialEsInversionArt219"] }
  , { unidadId := "art-220", categoria := .no_operativa, resumen := "Sujeción de estructura presupuestaria al Código, ley y reglamentación aplicable.", funcionesAsociadas := [] }
  , { unidadId := "art-221", categoria := .regla_determinista, resumen := "Partes del presupuesto (ingresos, egresos, disposiciones), anexo salarial y laudos/sentencias.", funcionesAsociadas := ["presupuestoContienePartesObligatoriasArt221"] }
  , { unidadId := "art-222", categoria := .definicion, resumen := "Agrupación estructural de ingresos (títulos/capítulos/partidas) y egresos (programas/proyectos).", funcionesAsociadas := ["estructuraAgrupacionPresupuestariaArt222"] }
  , { unidadId := "art-223", categoria := .no_operativa, resumen := "Encabezado de división de ingresos presupuestarios en títulos.", funcionesAsociadas := [] }
  , { unidadId := "art-224", categoria := .no_operativa, resumen := "Remisión a normativa de finanzas públicas para clasificación de ingresos.", funcionesAsociadas := [] }
  , { unidadId := "art-225", categoria := .definicion, resumen := "Encabezado definitorio de ingresos tributarios.", funcionesAsociadas := [] }
  , { unidadId := "art-226", categoria := .definicion, resumen := "Encabezado definitorio de ingresos no tributarios.", funcionesAsociadas := [] }
  , { unidadId := "art-227", categoria := .definicion, resumen := "Encabezado definitorio de clasificación de empréstitos.", funcionesAsociadas := [] }
  , { unidadId := "art-229", categoria := .regla_determinista, resumen := "Inclusión obligatoria de todo gasto en una unidad de asignación presupuestaria.", funcionesAsociadas := ["gastoConUnidadAsignacionArt229"] }
  , { unidadId := "art-230", categoria := .definicion, resumen := "Cinco áreas funcionales del presupuesto de gastos.", funcionesAsociadas := ["AreaGastoPresupuestarioArt230", "esAreaGastoReconocidaArt230"] }
  , { unidadId := "art-231", categoria := .no_operativa, resumen := "Remisión clasificatoria de gastos a normativa de finanzas públicas.", funcionesAsociadas := [] }
  , { unidadId := "art-232", categoria := .regla_determinista, resumen := "Facultad de crear o suprimir programas presupuestarios conforme a necesidades locales.", funcionesAsociadas := ["modificacionProgramasPermitidaArt232"] }
  , { unidadId := "art-233", categoria := .regla_determinista, resumen := "Preparación del POA y presupuesto de dependencias antes del 10 de septiembre.", funcionesAsociadas := ["mesLimitePOAArt233", "diaExclusivoLimitePOAArt233", "poaPreparadoEnPlazoArt233"] }
  , { unidadId := "art-234", categoria := .regla_determinista, resumen := "Contenido mínimo del POA y exigencia de programas alternativos de corto, mediano y largo plazo.", funcionesAsociadas := ["contenidoPOAValidoArt234"] }
  , { unidadId := "art-235", categoria := .regla_determinista, resumen := "Estimación provisional de ingresos por dirección financiera antes del 30 de julio.", funcionesAsociadas := ["mesLimiteEstimacionProvisionalArt235", "diaExclusivoEstimacionProvisionalArt235", "estimacionProvisionalEnPlazoArt235"] }
  , { unidadId := "art-236", categoria := .regla_determinista, resumen := "Base de estimación de ingresos: promedio de incrementos de últimos 3 años más recaudación anterior.", funcionesAsociadas := ["aniosIncrementoBaseIngresosArt236", "baseEstimacionIngresosCentavosArt236"] }
  , { unidadId := "art-237", categoria := .regla_determinista, resumen := "Fijación de límites de gasto por el ejecutivo local hasta el 15 de agosto.", funcionesAsociadas := ["mesLimiteTechoGastoArt237", "diaLimiteTechoGastoArt237", "limitesGastoSenaladosEnPlazoArt237"] }
  , { unidadId := "art-238", categoria := .regla_determinista, resumen := "Definición participativa de prioridades de gasto en asamblea local hasta el 15 de agosto.", funcionesAsociadas := ["prioridadesParticipativasEnPlazoArt238"] }
  , { unidadId := "art-239", categoria := .regla_determinista, resumen := "Presentación de proyectos de presupuesto de dependencias hasta el 30 de septiembre.", funcionesAsociadas := ["mesLimiteProyectosDependenciasArt239", "diaLimiteProyectosDependenciasArt239", "proyectosDependenciasEnPlazoArt239"] }
  , { unidadId := "art-240", categoria := .regla_determinista, resumen := "Presentación de anteproyecto de presupuesto al ejecutivo local hasta el 20 de octubre.", funcionesAsociadas := ["mesLimiteAnteproyectoArt240", "diaLimiteAnteproyectoArt240", "anteproyectoEnPlazoArt240"] }
  , { unidadId := "art-241", categoria := .regla_determinista, resumen := "Conformidad previa de asamblea local adjunta obligatoriamente al anteproyecto presupuestario.", funcionesAsociadas := ["conformidadAsambleaLocalAdjuntaArt241"] }
  , { unidadId := "art-242", categoria := .regla_determinista, resumen := "Presentación del proyecto definitivo al legislativo hasta el 31 de octubre con anexos financieros.", funcionesAsociadas := ["mesLimiteProyectoDefinitivoArt242", "diaLimiteProyectoDefinitivoArt242", "proyectoDefinitivoEnPlazoArt242"] }
  , { unidadId := "art-243", categoria := .regla_derrotable, resumen := "Regla de equilibrio presupuestario y trámite de proyecto complementario de financiamiento.", funcionesAsociadas := ["equilibrioPresupuestarioValidoArt243"] }
  , { unidadId := "art-244", categoria := .regla_determinista, resumen := "Informe de comisión hasta el 20 de noviembre y conocimiento directo del legislativo si vence el plazo.", funcionesAsociadas := ["mesLimiteInformeComisionArt244", "diaLimiteInformeComisionArt244", "legislativoConoceSinInformeComisionArt244"] }
  , { unidadId := "art-246", categoria := .regla_derrotable, resumen := "Prohibición de aumentar estimación de ingresos por legislativo salvo prueba de ingresos omitidos.", funcionesAsociadas := ["aumentoIngresosLegislativoPermitidoArt246"] }
  , { unidadId := "art-247", categoria := .regla_determinista, resumen := "Veto ejecutivo hasta 15 diciembre, resolución hasta 20 diciembre por 2/3 o aprobación tácita.", funcionesAsociadas := ["mesVetoPresupuestoArt247", "diaLimiteVetoArt247", "diaLimitePronunciamientoVetoArt247", "vetoEjecutivoEnPlazoArt247", "resolucionVetoPresupuestarioArt247"] }
  , { unidadId := "art-248", categoria := .regla_determinista, resumen := "Sanción ejecutiva del presupuesto en 3 días y vigencia desde el 1 de enero.", funcionesAsociadas := ["plazoSancionPresupuestoDiasArt248", "sancionPresupuestoEnPlazoArt248"] }
  , { unidadId := "art-249", categoria := .regla_determinista, resumen := "Asignación mínima obligatoria del 10 % de ingresos no tributarios a grupos de atención prioritaria.", funcionesAsociadas := ["pisoGruposPrioritariosBpsArt249", "cumplePiso10GruposPrioritariosArt249"] }
  , { unidadId := "art-250", categoria := .regla_determinista, resumen := "Programación trimestral de actividades coherente con el PDOT y conocida en asamblea territorial.", funcionesAsociadas := ["programacionTrimestralValidaArt250"] }
  , { unidadId := "art-251", categoria := .regla_determinista, resumen := "Cupos mensuales fijados en primeros 8 días de cada mes y anulación de compromisos al 31 de diciembre.", funcionesAsociadas := ["diaLimiteCuposMensualesArt251", "fijacionCuposMensualesEnPlazoArt251", "compromisoNoSatisfechoAnuladoArt251"] }
  , { unidadId := "art-252", categoria := .no_operativa, resumen := "Remisión de contabilidad presupuestaria a normativa vigente de finanzas públicas.", funcionesAsociadas := [] }
  , { unidadId := "art-253", categoria := .regla_determinista, resumen := "Prohibición absoluta de usar fondos de terceros para fines ajenos a sus propios beneficiarios.", funcionesAsociadas := ["usoFondosTercerosPermitidoArt253"] }
  , { unidadId := "art-254", categoria := .regla_determinista, resumen := "Prohibición de efectuar egresos sin cargo al presupuesto del ejercicio vigente.", funcionesAsociadas := ["egresoConCargoVigentePermitidoArt254"] }
  , { unidadId := "art-255", categoria := .definicion, resumen := "Enumeración taxativa de medios de reforma presupuestaria: traspasos, suplementos y reducciones.", funcionesAsociadas := ["MedioReformaPresupuestariaArt255", "medioReformaReconocidoArt255"] }
  , { unidadId := "art-256", categoria := .regla_determinista, resumen := "Competencia del ejecutivo vs legislativo para autorizar traspasos de créditos disponibles.", funcionesAsociadas := ["autoridadTraspasoCreditoValidaArt256"] }
  , { unidadId := "art-257", categoria := .regla_derrotable, resumen := "Prohibiciones expresas de traspasos de créditos y sus excepciones legales.", funcionesAsociadas := ["traspasoCreditoPermitidoArt257"] }
  , { unidadId := "art-258", categoria := .regla_determinista, resumen := "Deber del ejecutivo de informar al legislativo en la sesión más próxima sobre traspasos.", funcionesAsociadas := ["informeTraspasosAlLegislativoArt258"] }
  , { unidadId := "art-259", categoria := .regla_determinista, resumen := "Condiciones acumulativas de los suplementos de crédito sin disminuir partidas existentes.", funcionesAsociadas := ["suplementoCreditoValidoArt259"] }
  , { unidadId := "art-260", categoria := .regla_derrotable, resumen := "Solicitud de suplementos en el segundo semestre salvo situación de emergencia.", funcionesAsociadas := ["mesInicioSegundoSemestreArt260", "oportunidadSolicitudSuplementoArt260"] }
  , { unidadId := "art-261", categoria := .regla_determinista, resumen := "Reducción de créditos presupuestarios por legislativo ante caída de ingresos.", funcionesAsociadas := ["reduccionCreditoValidaArt261"] }
  , { unidadId := "art-262", categoria := .regla_determinista, resumen := "Consulta previa a responsables de programas antes de ejecutar reducciones de créditos.", funcionesAsociadas := ["consultaPreviaReduccionValidaArt262"] }
  , { unidadId := "art-263", categoria := .regla_determinista, resumen := "Clausura definitiva al 31 de diciembre y prohibición de contraer obligaciones posteriores.", funcionesAsociadas := ["obligacionPostCierrePermitidaArt263"] }
  , { unidadId := "art-264", categoria := .regla_determinista, resumen := "Validez e imputación a deudas pendientes de bienes o servicios recibidos antes del cierre.", funcionesAsociadas := ["obligacionPreCierreImputableArt264"] }
  , { unidadId := "art-265", categoria := .regla_determinista, resumen := "Liquidación presupuestaria hasta el 31 de enero y determinación de superávit o déficit.", funcionesAsociadas := ["ResultadoPresupuestarioArt265", "mesLiquidacionPresupuestoArt265", "diaLimiteLiquidacionArt265", "liquidacionPresupuestoEnPlazoArt265", "resultadoSuperavitODeficitArt265"] }
  , { unidadId := "art-266", categoria := .regla_determinista, resumen := "Convocatoria del ejecutivo a asamblea territorial al cierre del ejercicio para rendición presupuestaria.", funcionesAsociadas := ["rendicionAnualAsambleaTerritorialArt266"] }
  , { unidadId := "art-267", categoria := .regla_determinista, resumen := "Presupuestos anexos de empresas públicas GAD con cobertura obligatoria de servicio de deuda.", funcionesAsociadas := ["presupuestoAnexoEmpresaValidoArt267"] }
  , { unidadId := "art-268", categoria := .no_operativa, resumen := "Remisión normativa sobre vigencia y formulación de presupuestos de empresas públicas GAD.", funcionesAsociadas := [] }
  , { unidadId := "art-269", categoria := .regla_determinista, resumen := "Fondo general de ingresos único de las empresas de los GAD.", funcionesAsociadas := ["fondoGeneralIngresosEmpresaArt269"] }
  , { unidadId := "art-270", categoria := .regla_determinista, resumen := "Estructura programática del presupuesto de gastos de empresas públicas GAD.", funcionesAsociadas := ["estructuraGastosEmpresaValidaArt270"] }
  , { unidadId := "art-271", categoria := .regla_determinista, resumen := "Facultad del gerente e informe del directorio en reformas presupuestarias de empresas GAD.", funcionesAsociadas := ["reformaPresupuestoEmpresaValidaArt271"] }
  , { unidadId := "art-272", categoria := .regla_determinista, resumen := "Contabilidad comercial y destino de excedentes de empresas públicas GAD.", funcionesAsociadas := ["destinoExcedentesEmpresaGADArt272"] }
  , { unidadId := "art-273", categoria := .regla_determinista, resumen := "Clasificación y depósito en cuentas bancarias especiales de fondos de terceros.", funcionesAsociadas := ["depositoFondosTercerosValidoArt273"] }
  , { unidadId := "art-274", categoria := .regla_determinista, resumen := "Responsabilidad por servicios/obras, distribución equitativa y zonificación obligatoria.", funcionesAsociadas := ["zonificacionInfraestructuraServiciosArt274"] }
  , { unidadId := "art-274-1", categoria := .regla_determinista, resumen := "Evaluación de obras paralizadas/inconclusas, informe semestral al legislativo y publicación web.", funcionesAsociadas := ["periodicidadInformeObrasParalizadasMesesArt274_1", "informeObrasParalizadasEnPlazoArt274_1"] }
  , { unidadId := "art-275", categoria := .definicion, resumen := "Modalidades de gestión de servicios y obras por nivel de GAD.", funcionesAsociadas := ["ModalidadGestionGADArt275", "modalidadPermitidaParroquiaRuralArt275"] }
  , { unidadId := "art-276", categoria := .definicion, resumen := "Definición de gestión directa por unidad orgánica del propio GAD.", funcionesAsociadas := [] }
  , { unidadId := "art-278", categoria := .no_operativa, resumen := "Cláusula remisoria a la Ley Orgánica del Sistema Nacional de Contratación Pública.", funcionesAsociadas := [] }
  , { unidadId := "art-278-1", categoria := .regla_derrotable, resumen := "Cuota mínima del 80 % de servicios contratados y mano de obra local salvo justificación técnica.", funcionesAsociadas := ["cuotaMinimaLocalContratacionBpsArt278_1", "cumpleCuotaLocal80Art278_1"] }
  , { unidadId := "art-278-2", categoria := .regla_determinista, resumen := "Requisitos estrictos de consultorías y prohibición de contratarlas para tareas ordinarias.", funcionesAsociadas := ["contratacionConsultoriaPermitidaArt278_2"] }
  , { unidadId := "art-279", categoria := .regla_determinista, resumen := "Delegación entre niveles de gobierno y prohibición absoluta de subdelegación.", funcionesAsociadas := ["delegacionEntreNivelesPermitidaArt279"] }
  , { unidadId := "art-280", categoria := .regla_determinista, resumen := "Convenios de cogestión de obras entre GAD para competencias y gestiones concurrentes.", funcionesAsociadas := ["convenioCogestionObrasValidoArt280"] }
  , { unidadId := "art-281", categoria := .regla_determinista, resumen := "Exención de CEM e incremento predial en convenios de cogestión con la comunidad.", funcionesAsociadas := ["exencionCogestionComunitariaArt281"] }
  , { unidadId := "art-282", categoria := .regla_determinista, resumen := "Delegación a empresas de economía mixta con mínimo 51 % público y exclusión de agua y riego.", funcionesAsociadas := ["participacionPublicaMinimaMixtaBpsArt282", "delegacionEconomiaMixtaValidaArt282"] }
  , { unidadId := "art-283", categoria := .regla_derrotable, resumen := "Delegación a economía social y solidaria y excepcionalidad estricta de iniciativa privada.", funcionesAsociadas := ["delegacionIniciativaPrivadaPermitidaArt283"] }
  , { unidadId := "art-284", categoria := .regla_determinista, resumen := "Control obligatorio del ejecutivo GAD sobre obras y servicios y promoción del control social.", funcionesAsociadas := ["controlEjecutivoYControlSocialArt284"] }
  , { unidadId := "art-285", categoria := .definicion, resumen := "Distinción jurídica entre mancomunidades y consorcios de GAD.", funcionesAsociadas := ["TipoAsociacionGADArt285", "tipoAsociacionGADArt285"] }
  , { unidadId := "art-286", categoria := .definicion, resumen := "Personalidad jurídica de derecho público de mancomunidades y consorcios.", funcionesAsociadas := [] }
  , { unidadId := "art-287", categoria := .regla_determinista, resumen := "Procedimiento en cuatro pasos para la conformación e inscripción de mancomunidades.", funcionesAsociadas := ["conformacionMancomunidadValidaArt287"] }
  , { unidadId := "art-288", categoria := .regla_determinista, resumen := "Requisitos y adenda para reforma del convenio de mancomunidad.", funcionesAsociadas := ["reformaConvenioMancomunidadValidaArt288"] }
  , { unidadId := "art-289", categoria := .regla_determinista, resumen := "Creación de empresas públicas en mancomunidad o consorcio mediante acto normativo.", funcionesAsociadas := ["creacionEmpresaMancomunadaValidaArt289"] }
  , { unidadId := "art-290", categoria := .definicion, resumen := "Definición y objeto de los consorcios entre GAD de distinto nivel o no contiguos.", funcionesAsociadas := [] }
  , { unidadId := "art-291", categoria := .no_operativa, resumen := "Equiparación normativa del régimen de consorcios al de mancomunidades.", funcionesAsociadas := [] }
  , { unidadId := "art-292", categoria := .regla_determinista, resumen := "Condiciones económicas y preservación de objeto ante separación de mancomunidad o consorcio.", funcionesAsociadas := ["separacionMancomunidadValidaArt292"] }
  , { unidadId := "art-293", categoria := .regla_determinista, resumen := "Convenios de hermanamiento y cooperación fronteriza internacional de los GAD.", funcionesAsociadas := ["convenioHermanamientoValidoArt293"] }
  , { unidadId := "art-294", categoria := .no_operativa, resumen := "Disposición promocional de participación de economía social y solidaria en proyectos.", funcionesAsociadas := [] }
  , { unidadId := "art-300", categoria := .regla_determinista, resumen := "Resolución favorable del consejo de planificación como requisito previo del PDOT.", funcionesAsociadas := ["aprobacionPlanDesarrolloValidaArt300"] }
  , { unidadId := "art-301", categoria := .regla_determinista, resumen := "Convocatoria y presidencia de consejos de planificación por la máxima autoridad electa.", funcionesAsociadas := ["sesionConsejoPlanificacionValidaArt301"] }
  , { unidadId := "art-302", categoria := .regla_derrotable, resumen := "Principios de participación ciudadana, gratuidad salvo ley expresa y rendición de cuentas.", funcionesAsociadas := ["cobroDerechoParticipacionPermitidoArt302"] }
  , { unidadId := "art-303", categoria := .regla_determinista, resumen := "Consulta obligatoria ante afectación de derechos colectivos y democracia directa local.", funcionesAsociadas := ["consultaDerechosColectivosRequeridaArt303"] }
  , { unidadId := "art-304", categoria := .regla_determinista, resumen := "Sistema de participación ciudadana y mínimo de 2 asambleas anuales convocadas por ejecutivo.", funcionesAsociadas := ["minAsambleasAnualesParticipacionArt304", "convocatoriaAsambleaParticipacionCumplidaArt304"] }
  , { unidadId := "art-305", categoria := .no_operativa, resumen := "Disposición general de promoción e implementación de espacios participativos.", funcionesAsociadas := [] }
  , { unidadId := "art-306", categoria := .regla_determinista, resumen := "Consejos barriales y parroquiales urbanos y elección universal, directa y secreta de directivos.", funcionesAsociadas := ["eleccionDirectivaBarrialValidaArt306"] }
  , { unidadId := "art-307", categoria := .definicion, resumen := "Catálogo de funciones de los consejos barriales y parroquiales urbanos.", funcionesAsociadas := ["FuncionConsejoBarrialArt307", "funcionConsejoBarrialValidaArt307"] }
  , { unidadId := "art-308", categoria := .definicion, resumen := "Comunas, comunidades y recintos ancestrales como unidades básicas de participación.", funcionesAsociadas := [] }
  , { unidadId := "art-309", categoria := .regla_determinista, resumen := "Iniciativa popular normativa ciudadana para proponer o derogar normas territoriales.", funcionesAsociadas := ["iniciativaPopularNormativaLocalArt309"] }
  , { unidadId := "art-310", categoria := .regla_determinista, resumen := "Revocatoria de mandato de autoridades electas de todos los niveles de GAD.", funcionesAsociadas := ["revocatoriaMandatoAutoridadGADArt310"] }
  , { unidadId := "art-312", categoria := .regla_determinista, resumen := "Responsabilidades, remoción y causal de revocatoria por incumplir participación ciudadana.", funcionesAsociadas := ["sancionIncumplimientoParticipacionArt312"] }
  , { unidadId := "art-313", categoria := .regla_determinista, resumen := "Entidades asociativas: 5 por mil provincial/municipal, 3 % parroquial (1 % + 2 %) y rendición semestral.", funcionesAsociadas := ["NivelAsociativoGADArt313", "aporteAsociativoProvMunBpsArt313", "aporteAsociativoParroquialNacionalBpsArt313", "aporteAsociativoParroquialProvincialBpsArt313", "periodicidadRendicionAsociativaMesesArt313", "aporteEntidadAsociativaCentavosArt313", "rendicionAsociativaEnPlazoArt313"] }
  , { unidadId := "art-314", categoria := .definicion, resumen := "Responsabilidades primordiales de las entidades asociativas de GAD.", funcionesAsociadas := [] }
  , { unidadId := "art-315", categoria := .no_operativa, resumen := "Norma orgánica sobre estatutos y democracia interna de entidades asociativas.", funcionesAsociadas := [] }
  , { unidadId := "art-316", categoria := .regla_determinista, resumen := "Clases de sesiones legislativas, publicidad en vivo y convocatoria ≥ 72h fuera de sede.", funcionesAsociadas := ["ClaseSesionGADArt316", "anticipacionMinimaFueraSedeHorasArt316", "sesionFueraSedeValidaArt316"] }
  , { unidadId := "art-317", categoria := .regla_derrotable, resumen := "Sesión inaugural y regla de paridad de género en elección de segunda autoridad ejecutiva.", funcionesAsociadas := ["eleccionSegundaAutoridadParitariaArt317"] }
  , { unidadId := "art-318", categoria := .regla_determinista, resumen := "Periodicidad de sesiones ordinarias (8d / 1m / 2m), convocatoria ≥ 72h e inmutabilidad del orden del día.", funcionesAsociadas := ["NivelOrganoOrdinarioArt318", "intervaloMaxOrdinariaCantonalDiasArt318", "minSesionesMesProvincialArt318", "minSesionesMesParroquialArt318", "anticipacionConvocatoriaOrdinariaHorasArt318", "frecuenciaYConvocatoriaOrdinariaValidaArt318", "cambioOrdenDiaValidoArt318"] }
  , { unidadId := "art-319", categoria := .regla_determinista, resumen := "Sesión extraordinaria a convocatoria ejecutiva o 1/3 de miembros con al menos 24 horas de anticipación.", funcionesAsociadas := ["anticipacionConvocatoriaExtraordinariaHorasArt319", "convocatoriaExtraordinariaValidaArt319"] }
  , { unidadId := "art-320", categoria := .regla_determinista, resumen := "Quórum de mayoría absoluta conformada por la mitad más uno de los miembros legislativos.", funcionesAsociadas := ["quorumMayoriaAbsolutaGADArt320"] }
  , { unidadId := "art-321", categoria := .regla_determinista, resumen := "Modalidades de votación, prohibición de abstención en nominal razonada y voto dirimente.", funcionesAsociadas := ["FormaVotacionGADArt321", "votacionGADValidaArt321"] }
  , { unidadId := "art-323", categoria := .regla_determinista, resumen := "Acuerdos y resoluciones en 1 debate salvo 2 sesiones distintas en juntas parroquiales rurales.", funcionesAsociadas := ["sesionesParroquialMateriaEspecialArt323", "aprobacionAcuerdoResolucionArt323"] }
  , { unidadId := "art-324", categoria := .regla_determinista, resumen := "Promulgación en gaceta y web y remisión digital a Asamblea Nacional en máximo 90 días.", funcionesAsociadas := ["plazoRemisionGacetaAsambleaDiasArt324", "remisionGacetaEnPlazoArt324"] }
  , { unidadId := "art-325", categoria := .regla_determinista, resumen := "Consulta prelegislativa obligatoria en 4 fases y tope de 2 representantes por organización.", funcionesAsociadas := ["maxRepresentantesPorOrganizacionArt325", "consultaPrelegislativaValidaArt325"] }
  , { unidadId := "art-326", categoria := .definicion, resumen := "Naturaleza y función dictaminadora no vinculante de las comisiones legislativas.", funcionesAsociadas := [] }
  , { unidadId := "art-327", categoria := .regla_determinista, resumen := "Comisiones permanentes obligatorias (mesa, planificación, género) y designación por 2 años.", funcionesAsociadas := ["periodoComisionPermanenteAniosArt327", "designacionComisionesPermanentesValidaArt327", "comisionEnPeriodoVigenteArt327"] }
  , { unidadId := "art-328", categoria := .regla_determinista, resumen := "Prohibiciones a órganos legislativos GAD incluyendo piso del 10 % para grupos prioritarios.", funcionesAsociadas := ["pisoPresupuestoGruposPrioritariosBpsArt328", "actoLegislativoGADValidoArt328"] }
  , { unidadId := "art-329", categoria := .regla_derrotable, resumen := "Inhabilidades e incompatibilidades legislativas hasta 4to consanguinidad y 2do afinidad y excepciones.", funcionesAsociadas := ["maxGradoConsanguinidadArt329", "maxGradoAfinidadArt329", "gestionPermitidaLegisladorGADArt329", "cargoPublicoCompatibleLegisladorArt329"] }
  , { unidadId := "art-330", categoria := .regla_derrotable, resumen := "Excepción habilitante para expropiaciones indispensables de obra pública con parientes 4to/2do grado.", funcionesAsociadas := ["contratoExpropiacionParientePermitidoArt330"] }
  , { unidadId := "art-331", categoria := .regla_derrotable, resumen := "Prohibiciones al ejecutivo GAD incluyendo nepotismo hasta 4to grado consanguinidad y 2do afinidad.", funcionesAsociadas := ["maxGradoConsanguinidadNepotismoArt331", "maxGradoAfinidadNepotismoArt331", "designacionOContratoEjecutivoPermitidoArt331"] }
  , { unidadId := "art-332", categoria := .regla_determinista, resumen := "Remoción de dignatarios GAD por mayoría de 2/3 del legislativo tras debido proceso.", funcionesAsociadas := ["remocionVotosDosTerciosArt332"] }
  , { unidadId := "art-333", categoria := .regla_derrotable, resumen := "Causales de remoción del ejecutivo GAD incluyendo ausencia injustificada > 3 días hábiles.", funcionesAsociadas := ["CausalRemocionEjecutivoArt333", "umbralAusenciaEjecutivoDiasHabilesArt333", "configuraCausalRemocionEjecutivoArt333"] }
  , { unidadId := "art-334", categoria := .regla_determinista, resumen := "Causales de remoción de legisladores locales incluyendo 3 inasistencias consecutivas injustificadas.", funcionesAsociadas := ["umbralInasistenciasConsecutivasArt334", "configuraCausalRemocionLegislativoArt334"] }
  , { unidadId := "art-335", categoria := .regla_determinista, resumen := "Órgano receptor y sustanciador en denuncias de remoción contra ejecutivo y viceprefecto.", funcionesAsociadas := ["organoSustanciadorDenunciaRemocionArt335"] }
  , { unidadId := "art-336", categoria := .regla_determinista, resumen := "Plazos del procedimiento de remoción (2d/5d/10d/5d/2d), consulta TCE (3d/2d/10d) y sucesión (> 1 año: 30d CNE).", funcionesAsociadas := ["terminoRemisionComisionDiasArt336", "terminoCalificacionComisionDiasArt336", "terminoPruebaRemocionDiasArt336", "terminoInformeComisionDiasArt336", "terminoConvocatoriaSesionRemocionDiasArt336", "terminoSolicitudConsultaTCEDiasArt336", "terminoRemisionExpedienteTCEDiasArt336", "terminoPronunciamientoTCEDiasArt336", "umbralSucesionEleccionPrefecturaAniosArt336", "plazoConvocatoriaEleccionPrefecturaDiasArt336", "plazosSustanciacionRemocionEnTerminoArt336", "plazosConsultaTCEEnTerminoArt336", "sucesionFaltaSimultaneaPrefecturaArt336"] }
  , { unidadId := "art-337", categoria := .regla_determinista, resumen := "Continuidad en funciones de la autoridad durante consulta oportuna ante el TCE.", funcionesAsociadas := ["autoridadPermaneceEnFuncionesArt337"] }
  , { unidadId := "art-338", categoria := .regla_determinista, resumen := "Estructura administrativa mínima desconcentrada y pertenencia de entidades GAD al sector público.", funcionesAsociadas := ["entidadCreadaPorGadEsSectorPublicoArt338"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cootad_b3_prohibida_prorroga_presupuesto_anterior_art216 :
    prorrogaPresupuestoAnteriorPermitidaArt216 true = false := by
  rfl

theorem thm_cootad_b3_prohibido_egreso_fuera_ejercicio_vigente_art254 :
    egresoConCargoVigentePermitidoArt254 false = false := by
  rfl

theorem thm_cootad_b3_fondos_terceros_uso_exclusivo_art253 :
    usoFondosTercerosPermitidoArt253 false = false := by
  rfl

theorem thm_cootad_b3_prohibida_subdelegacion_entre_niveles_art279 :
    ∀ (conv : Bool), delegacionEntreNivelesPermitidaArt279 conv true = false := by
  intro conv
  simp [delegacionEntreNivelesPermitidaArt279]

theorem thm_cootad_b3_piso_10_grupos_prioritarios_monotono_art249 :
    ∀ (a1 a2 ing : CentavosUSD),
      a1.valor ≤ a2.valor →
      cumplePiso10GruposPrioritariosArt249 a1 ing = true →
      cumplePiso10GruposPrioritariosArt249 a2 ing = true := by
  intro a1 a2 ing hle hok
  unfold cumplePiso10GruposPrioritariosArt249 at *
  simp only [decide_eq_true_eq] at *
  have hmul : a1.valor * 10000 ≤ a2.valor * 10000 := Nat.mul_le_mul_right 10000 hle
  exact Nat.le_trans hok hmul

theorem thm_cootad_b3_cuota_local_80_monotona_art278_1 :
    ∀ (l1 l2 tot : CentavosUSD) (just : Bool),
      l1.valor ≤ l2.valor →
      cumpleCuotaLocal80Art278_1 l1 tot just = true →
      cumpleCuotaLocal80Art278_1 l2 tot just = true := by
  intro l1 l2 tot just hle hok
  unfold cumpleCuotaLocal80Art278_1 at *
  cases just
  · simp only [Bool.false_or, Bool.and_eq_true, decide_eq_true_eq] at *
    refine ⟨hok.1, ?_⟩
    have hmul : l1.valor * 10000 ≤ l2.valor * 10000 := Nat.mul_le_mul_right 10000 hle
    exact Nat.le_trans hok.2 hmul
  · rfl

theorem thm_cootad_b3_aporte_parroquial_asociativo_monotono_art313 :
    ∀ (t1 t2 : CentavosUSD),
      t1.valor ≤ t2.valor →
      (aporteEntidadAsociativaCentavosArt313 .parroquialRural t1).1.valor ≤
      (aporteEntidadAsociativaCentavosArt313 .parroquialRural t2).1.valor := by
  intro t1 t2 h
  unfold aporteEntidadAsociativaCentavosArt313
  exact aplicarPuntosBase_monotono t1.valor t2.valor aporteAsociativoParroquialNacionalBpsArt313 h

theorem thm_cootad_b3_obligacion_post_cierre_prohibida_art263 :
    obligacionPostCierrePermitidaArt263 true = false := by
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    destinoTransferenciaNoRenovablesValidoArt209 true true false = true ∧
    destinoTransferenciaNoRenovablesValidoArt209 true true true = false ∧
    endeudamientoGADPermitidoArt211 true true = true ∧
    endeudamientoGADPermitidoArt211 false true = false ∧
    registroDeudaFlotantePermitidoArt213 ⟨99⟩ ⟨100⟩ = true ∧
    registroDeudaFlotantePermitidoArt213 ⟨100⟩ ⟨100⟩ = true ∧
    registroDeudaFlotantePermitidoArt213 ⟨101⟩ ⟨100⟩ = false ∧
    compromisoUltimoSemestrePermitidoArt213 ⟨5⟩ false false = false ∧
    compromisoUltimoSemestrePermitidoArt213 ⟨6⟩ false false = false ∧
    compromisoUltimoSemestrePermitidoArt213 ⟨7⟩ false false = true ∧
    compromisoUltimoSemestrePermitidoArt213 ⟨6⟩ true false = true ∧
    subrogacionDeudaGADValidaArt214 true true true = true ∧
    subrogacionDeudaGADValidaArt214 true false true = false ∧
    fechaEnEjercicioFinancieroArt216 0 15 = false ∧
    fechaEnEjercicioFinancieroArt216 1 1 = true ∧
    fechaEnEjercicioFinancieroArt216 12 31 = true ∧
    fechaEnEjercicioFinancieroArt216 13 1 = false ∧
    fechaEnEjercicioFinancieroArt216 12 32 = false ∧
    fechaEnEjercicioFinancieroArt216 6 0 = false ∧
    prorrogaPresupuestoAnteriorPermitidaArt216 true = false ∧
    prorrogaPresupuestoAnteriorPermitidaArt216 false = true ∧
    unidadPresupuestariaCumplidaArt217 false true = true ∧
    unidadPresupuestariaCumplidaArt217 true true = false ∧
    aprobacionYConocimientoPresupuestarioArt218 true true = true ∧
    aprobacionYConocimientoPresupuestarioArt218 false true = false ∧
    gastoSocialEsInversionArt219 true true = true ∧
    gastoSocialEsInversionArt219 true false = false ∧
    presupuestoContienePartesObligatoriasArt221 true true true = true ∧
    presupuestoContienePartesObligatoriasArt221 true false true = false ∧
    estructuraAgrupacionPresupuestariaArt222 true true = true ∧
    estructuraAgrupacionPresupuestariaArt222 false true = false ∧
    gastoConUnidadAsignacionArt229 true = true ∧
    gastoConUnidadAsignacionArt229 false = false ∧
    esAreaGastoReconocidaArt230 .serviciosSociales = true ∧
    modificacionProgramasPermitidaArt232 true = true ∧
    modificacionProgramasPermitidaArt232 false = false := by
  decide

example :
    poaPreparadoEnPlazoArt233 8 31 = true ∧
    poaPreparadoEnPlazoArt233 9 9 = true ∧
    poaPreparadoEnPlazoArt233 9 10 = false ∧
    poaPreparadoEnPlazoArt233 9 11 = false ∧
    poaPreparadoEnPlazoArt233 10 1 = false ∧
    contenidoPOAValidoArt234 true true true = true ∧
    contenidoPOAValidoArt234 true false true = false ∧
    estimacionProvisionalEnPlazoArt235 6 30 = true ∧
    estimacionProvisionalEnPlazoArt235 7 29 = true ∧
    estimacionProvisionalEnPlazoArt235 7 30 = false ∧
    estimacionProvisionalEnPlazoArt235 8 1 = false ∧
    baseEstimacionIngresosCentavosArt236 ⟨300⟩ ⟨1000⟩ = ⟨1100⟩ ∧
    limitesGastoSenaladosEnPlazoArt237 7 31 = true ∧
    limitesGastoSenaladosEnPlazoArt237 8 14 = true ∧
    limitesGastoSenaladosEnPlazoArt237 8 15 = true ∧
    limitesGastoSenaladosEnPlazoArt237 8 16 = false ∧
    limitesGastoSenaladosEnPlazoArt237 9 1 = false ∧
    prioridadesParticipativasEnPlazoArt238 8 15 true = true ∧
    prioridadesParticipativasEnPlazoArt238 8 16 true = false ∧
    proyectosDependenciasEnPlazoArt239 8 31 = true ∧
    proyectosDependenciasEnPlazoArt239 9 29 = true ∧
    proyectosDependenciasEnPlazoArt239 9 30 = true ∧
    proyectosDependenciasEnPlazoArt239 9 31 = false ∧
    proyectosDependenciasEnPlazoArt239 10 1 = false ∧
    anteproyectoEnPlazoArt240 9 30 = true ∧
    anteproyectoEnPlazoArt240 10 19 = true ∧
    anteproyectoEnPlazoArt240 10 20 = true ∧
    anteproyectoEnPlazoArt240 10 21 = false ∧
    anteproyectoEnPlazoArt240 11 1 = false ∧
    conformidadAsambleaLocalAdjuntaArt241 true true = true ∧
    conformidadAsambleaLocalAdjuntaArt241 true false = false ∧
    proyectoDefinitivoEnPlazoArt242 9 30 true = true ∧
    proyectoDefinitivoEnPlazoArt242 10 30 true = true ∧
    proyectoDefinitivoEnPlazoArt242 10 31 true = true ∧
    proyectoDefinitivoEnPlazoArt242 10 32 true = false ∧
    proyectoDefinitivoEnPlazoArt242 11 1 true = false := by
  decide

example :
    equilibrioPresupuestarioValidoArt243 ⟨100⟩ ⟨100⟩ false = true ∧
    equilibrioPresupuestarioValidoArt243 ⟨101⟩ ⟨100⟩ false = false ∧
    equilibrioPresupuestarioValidoArt243 ⟨101⟩ ⟨100⟩ true = true ∧
    legislativoConoceSinInformeComisionArt244 10 30 false = false ∧
    legislativoConoceSinInformeComisionArt244 11 20 false = false ∧
    legislativoConoceSinInformeComisionArt244 11 21 false = true ∧
    legislativoConoceSinInformeComisionArt244 12 1 false = true ∧
    legislativoConoceSinInformeComisionArt244 11 10 true = true ∧
    aumentoIngresosLegislativoPermitidoArt246 true false = false ∧
    aumentoIngresosLegislativoPermitidoArt246 true true = true ∧
    vetoEjecutivoEnPlazoArt247 11 30 = true ∧
    vetoEjecutivoEnPlazoArt247 12 14 = true ∧
    vetoEjecutivoEnPlazoArt247 12 15 = true ∧
    vetoEjecutivoEnPlazoArt247 12 16 = false ∧
    vetoEjecutivoEnPlazoArt247 13 1 = false ∧
    resolucionVetoPresupuestarioArt247 12 20 true 1 3 = false ∧
    resolucionVetoPresupuestarioArt247 12 19 true 2 3 = true ∧
    resolucionVetoPresupuestarioArt247 12 20 true 2 3 = true ∧
    resolucionVetoPresupuestarioArt247 12 21 true 2 3 = false ∧
    resolucionVetoPresupuestarioArt247 12 20 false 3 3 = false ∧
    sancionPresupuestoEnPlazoArt248 ⟨2⟩ = true ∧
    sancionPresupuestoEnPlazoArt248 ⟨3⟩ = true ∧
    sancionPresupuestoEnPlazoArt248 ⟨4⟩ = false ∧
    cumplePiso10GruposPrioritariosArt249 ⟨999⟩ ⟨10000⟩ = false ∧
    cumplePiso10GruposPrioritariosArt249 ⟨1000⟩ ⟨10000⟩ = true ∧
    cumplePiso10GruposPrioritariosArt249 ⟨1001⟩ ⟨10000⟩ = true ∧
    programacionTrimestralValidaArt250 true true = true ∧
    programacionTrimestralValidaArt250 false true = false ∧
    fijacionCuposMensualesEnPlazoArt251 7 = true ∧
    fijacionCuposMensualesEnPlazoArt251 8 = true ∧
    fijacionCuposMensualesEnPlazoArt251 9 = false ∧
    compromisoNoSatisfechoAnuladoArt251 false = true ∧
    compromisoNoSatisfechoAnuladoArt251 true = false ∧
    usoFondosTercerosPermitidoArt253 true = true ∧
    usoFondosTercerosPermitidoArt253 false = false ∧
    egresoConCargoVigentePermitidoArt254 true = true ∧
    egresoConCargoVigentePermitidoArt254 false = false := by
  decide

example :
    medioReformaReconocidoArt255 .traspasoCredito = true ∧
    autoridadTraspasoCreditoValidaArt256 false true false true = true ∧
    autoridadTraspasoCreditoValidaArt256 true false true true = true ∧
    autoridadTraspasoCreditoValidaArt256 true true false true = false ∧
    traspasoCreditoPermitidoArt257 false false false false = true ∧
    traspasoCreditoPermitidoArt257 true false false false = false ∧
    informeTraspasosAlLegislativoArt258 true = true ∧
    informeTraspasosAlLegislativoArt258 false = false ∧
    suplementoCreditoValidoArt259 false true false true false = true ∧
    suplementoCreditoValidoArt259 true true false true false = false ∧
    oportunidadSolicitudSuplementoArt260 6 false true = false ∧
    oportunidadSolicitudSuplementoArt260 7 false true = true ∧
    oportunidadSolicitudSuplementoArt260 8 false true = true ∧
    oportunidadSolicitudSuplementoArt260 3 true true = true ∧
    reduccionCreditoValidaArt261 true true true = true ∧
    reduccionCreditoValidaArt261 true false true = false ∧
    consultaPreviaReduccionValidaArt262 true = true ∧
    consultaPreviaReduccionValidaArt262 false = false ∧
    obligacionPostCierrePermitidaArt263 false = true ∧
    obligacionPostCierrePermitidaArt263 true = false ∧
    obligacionPreCierreImputableArt264 true true = true ∧
    obligacionPreCierreImputableArt264 false true = false ∧
    liquidacionPresupuestoEnPlazoArt265 1 30 = true ∧
    liquidacionPresupuestoEnPlazoArt265 1 31 = true ∧
    liquidacionPresupuestoEnPlazoArt265 1 32 = false ∧
    liquidacionPresupuestoEnPlazoArt265 2 1 = false ∧
    resultadoSuperavitODeficitArt265 ⟨200⟩ ⟨100⟩ = .superavit ∧
    resultadoSuperavitODeficitArt265 ⟨100⟩ ⟨200⟩ = .deficit ∧
    rendicionAnualAsambleaTerritorialArt266 true = true ∧
    rendicionAnualAsambleaTerritorialArt266 false = false ∧
    presupuestoAnexoEmpresaValidoArt267 true true true = true ∧
    presupuestoAnexoEmpresaValidoArt267 true true false = false ∧
    fondoGeneralIngresosEmpresaArt269 true = true ∧
    estructuraGastosEmpresaValidaArt270 true = true ∧
    reformaPresupuestoEmpresaValidaArt271 true true true = true ∧
    reformaPresupuestoEmpresaValidaArt271 true true false = false ∧
    destinoExcedentesEmpresaGADArt272 true false = true ∧
    destinoExcedentesEmpresaGADArt272 true true = false ∧
    depositoFondosTercerosValidoArt273 true true = true := by
  decide

example :
    zonificacionInfraestructuraServiciosArt274 true true = true ∧
    zonificacionInfraestructuraServiciosArt274 false true = false ∧
    informeObrasParalizadasEnPlazoArt274_1 ⟨5⟩ true = true ∧
    informeObrasParalizadasEnPlazoArt274_1 ⟨6⟩ true = true ∧
    informeObrasParalizadasEnPlazoArt274_1 ⟨7⟩ true = false ∧
    modalidadPermitidaParroquiaRuralArt275 .gestionCompartida = true ∧
    modalidadPermitidaParroquiaRuralArt275 .empresaEconomiaMixta = false ∧
    cumpleCuotaLocal80Art278_1 ⟨7999⟩ ⟨10000⟩ false = false ∧
    cumpleCuotaLocal80Art278_1 ⟨8000⟩ ⟨10000⟩ false = true ∧
    cumpleCuotaLocal80Art278_1 ⟨8001⟩ ⟨10000⟩ false = true ∧
    contratacionConsultoriaPermitidaArt278_2 true true false = true ∧
    contratacionConsultoriaPermitidaArt278_2 true true true = false ∧
    delegacionEntreNivelesPermitidaArt279 true false = true ∧
    delegacionEntreNivelesPermitidaArt279 true true = false ∧
    convenioCogestionObrasValidoArt280 true = true ∧
    exencionCogestionComunitariaArt281 true = true ∧
    delegacionEconomiaMixtaValidaArt282 0 1 5099 10000 = false ∧
    delegacionEconomiaMixtaValidaArt282 0 1 5100 10000 = true ∧
    delegacionEconomiaMixtaValidaArt282 0 1 5101 10000 = true ∧
    delegacionEconomiaMixtaValidaArt282 1 1 60 100 = false ∧
    delegacionEconomiaMixtaValidaArt282 0 2 60 100 = false ∧
    delegacionEconomiaMixtaValidaArt282 0 0 60 100 = false ∧
    delegacionIniciativaPrivadaPermitidaArt283 true false true = true ∧
    delegacionIniciativaPrivadaPermitidaArt283 false false true = false ∧
    controlEjecutivoYControlSocialArt284 true true = true ∧
    tipoAsociacionGADArt285 true true = .mancomunidad ∧
    tipoAsociacionGADArt285 false true = .consorcio ∧
    conformacionMancomunidadValidaArt287 true true true true = true ∧
    reformaConvenioMancomunidadValidaArt288 true true = true ∧
    creacionEmpresaMancomunadaValidaArt289 true = true ∧
    separacionMancomunidadValidaArt292 true false = true ∧
    convenioHermanamientoValidoArt293 true = true ∧
    aprobacionPlanDesarrolloValidaArt300 true = true ∧
    sesionConsejoPlanificacionValidaArt301 true = true ∧
    cobroDerechoParticipacionPermitidoArt302 false = false ∧
    consultaDerechosColectivosRequeridaArt303 true false = false ∧
    convocatoriaAsambleaParticipacionCumplidaArt304 1 = false ∧
    convocatoriaAsambleaParticipacionCumplidaArt304 2 = true ∧
    convocatoriaAsambleaParticipacionCumplidaArt304 3 = true := by
  decide

example :
    eleccionDirectivaBarrialValidaArt306 true true = true ∧
    funcionConsejoBarrialValidaArt307 .controlSocialObrasYServicios = true ∧
    iniciativaPopularNormativaLocalArt309 true true = true ∧
    revocatoriaMandatoAutoridadGADArt310 true true = true ∧
    sancionIncumplimientoParticipacionArt312 true = true ∧
    aporteEntidadAsociativaCentavosArt313 .provincialOMunicipal ⟨10000⟩ = (⟨50⟩, ⟨0⟩) ∧
    aporteEntidadAsociativaCentavosArt313 .parroquialRural ⟨10000⟩ = (⟨100⟩, ⟨200⟩) ∧
    rendicionAsociativaEnPlazoArt313 ⟨5⟩ = true ∧
    rendicionAsociativaEnPlazoArt313 ⟨6⟩ = true ∧
    rendicionAsociativaEnPlazoArt313 ⟨7⟩ = false ∧
    sesionFueraSedeValidaArt316 .ordinaria ⟨71⟩ true = false ∧
    sesionFueraSedeValidaArt316 .ordinaria ⟨72⟩ true = true ∧
    sesionFueraSedeValidaArt316 .ordinaria ⟨73⟩ true = true ∧
    eleccionSegundaAutoridadParitariaArt317 true false = true ∧
    eleccionSegundaAutoridadParitariaArt317 false false = false ∧
    frecuenciaYConvocatoriaOrdinariaValidaArt318 .regionalOMetropolitanoOMunicipal 7 4 ⟨72⟩ = true ∧
    frecuenciaYConvocatoriaOrdinariaValidaArt318 .regionalOMetropolitanoOMunicipal 8 4 ⟨72⟩ = true ∧
    frecuenciaYConvocatoriaOrdinariaValidaArt318 .regionalOMetropolitanoOMunicipal 9 4 ⟨72⟩ = false ∧
    frecuenciaYConvocatoriaOrdinariaValidaArt318 .provincialOGalapagos 30 0 ⟨72⟩ = false ∧
    frecuenciaYConvocatoriaOrdinariaValidaArt318 .provincialOGalapagos 30 1 ⟨72⟩ = true ∧
    frecuenciaYConvocatoriaOrdinariaValidaArt318 .provincialOGalapagos 30 2 ⟨72⟩ = true ∧
    frecuenciaYConvocatoriaOrdinariaValidaArt318 .juntaParroquialRural 15 1 ⟨72⟩ = false ∧
    frecuenciaYConvocatoriaOrdinariaValidaArt318 .juntaParroquialRural 15 2 ⟨72⟩ = true ∧
    frecuenciaYConvocatoriaOrdinariaValidaArt318 .juntaParroquialRural 15 3 ⟨72⟩ = true ∧
    frecuenciaYConvocatoriaOrdinariaValidaArt318 .juntaParroquialRural 15 2 ⟨71⟩ = false ∧
    frecuenciaYConvocatoriaOrdinariaValidaArt318 .juntaParroquialRural 15 2 ⟨73⟩ = true ∧
    cambioOrdenDiaValidoArt318 false false 4 6 = true ∧
    cambioOrdenDiaValidoArt318 false false 3 6 = false := by
  decide

example :
    convocatoriaExtraordinariaValidaArt319 false 2 6 ⟨23⟩ true = false ∧
    convocatoriaExtraordinariaValidaArt319 false 2 6 ⟨24⟩ true = true ∧
    convocatoriaExtraordinariaValidaArt319 false 2 6 ⟨25⟩ true = true ∧
    convocatoriaExtraordinariaValidaArt319 false 1 6 ⟨24⟩ true = false ∧
    quorumMayoriaAbsolutaGADArt320 3 6 = false ∧
    quorumMayoriaAbsolutaGADArt320 4 6 = true ∧
    quorumMayoriaAbsolutaGADArt320 5 6 = true ∧
    votacionGADValidaArt321 .nominalRazonada false 4 3 false = (true, true) ∧
    votacionGADValidaArt321 .nominalRazonada true 3 3 true = (false, true) ∧
    aprobacionAcuerdoResolucionArt323 true 1 4 2 = false ∧
    aprobacionAcuerdoResolucionArt323 true 2 4 2 = true ∧
    aprobacionAcuerdoResolucionArt323 true 3 4 2 = true ∧
    aprobacionAcuerdoResolucionArt323 false 0 4 2 = false ∧
    aprobacionAcuerdoResolucionArt323 false 1 4 2 = true ∧
    aprobacionAcuerdoResolucionArt323 false 2 4 2 = true ∧
    remisionGacetaEnPlazoArt324 ⟨89⟩ true = true ∧
    remisionGacetaEnPlazoArt324 ⟨90⟩ true = true ∧
    remisionGacetaEnPlazoArt324 ⟨91⟩ true = false ∧
    consultaPrelegislativaValidaArt325 true true 1 = true ∧
    consultaPrelegislativaValidaArt325 true true 2 = true ∧
    consultaPrelegislativaValidaArt325 true true 3 = false ∧
    designacionComisionesPermanentesValidaArt327 ⟨0⟩ ⟨2⟩ true = false ∧
    designacionComisionesPermanentesValidaArt327 ⟨1⟩ ⟨2⟩ true = true ∧
    designacionComisionesPermanentesValidaArt327 ⟨2⟩ ⟨2⟩ true = false ∧
    comisionEnPeriodoVigenteArt327 ⟨1⟩ = true ∧
    comisionEnPeriodoVigenteArt327 ⟨2⟩ = true ∧
    comisionEnPeriodoVigenteArt327 ⟨3⟩ = false := by
  decide

example :
    actoLegislativoGADValidoArt328 false false false ⟨999⟩ ⟨10000⟩ = false ∧
    actoLegislativoGADValidoArt328 false false false ⟨1000⟩ ⟨10000⟩ = true ∧
    actoLegislativoGADValidoArt328 false false false ⟨1001⟩ ⟨10000⟩ = true ∧
    gestionPermitidaLegisladorGADArt329 3 0 false false = false ∧
    gestionPermitidaLegisladorGADArt329 4 0 false false = false ∧
    gestionPermitidaLegisladorGADArt329 5 0 false false = true ∧
    gestionPermitidaLegisladorGADArt329 0 1 false false = false ∧
    gestionPermitidaLegisladorGADArt329 0 2 false false = false ∧
    gestionPermitidaLegisladorGADArt329 0 3 false false = true ∧
    cargoPublicoCompatibleLegisladorArt329 true true false = true ∧
    cargoPublicoCompatibleLegisladorArt329 true false false = false ∧
    contratoExpropiacionParientePermitidoArt330 true true = true ∧
    designacionOContratoEjecutivoPermitidoArt331 3 0 false = false ∧
    designacionOContratoEjecutivoPermitidoArt331 4 0 false = false ∧
    designacionOContratoEjecutivoPermitidoArt331 5 0 false = true ∧
    designacionOContratoEjecutivoPermitidoArt331 0 1 false = false ∧
    designacionOContratoEjecutivoPermitidoArt331 0 2 false = false ∧
    designacionOContratoEjecutivoPermitidoArt331 0 3 false = true ∧
    remocionVotosDosTerciosArt332 1 3 true = false ∧
    remocionVotosDosTerciosArt332 2 3 true = true ∧
    configuraCausalRemocionEjecutivoArt333 .ausenciaInjustificadaMas3DiasHabiles ⟨2⟩ false false false = false ∧
    configuraCausalRemocionEjecutivoArt333 .ausenciaInjustificadaMas3DiasHabiles ⟨3⟩ false false false = false ∧
    configuraCausalRemocionEjecutivoArt333 .ausenciaInjustificadaMas3DiasHabiles ⟨4⟩ false false false = true ∧
    configuraCausalRemocionLegislativoArt334 false 2 = false ∧
    configuraCausalRemocionLegislativoArt334 false 3 = true ∧
    configuraCausalRemocionLegislativoArt334 false 4 = true ∧
    organoSustanciadorDenunciaRemocionArt335 true false true false = true ∧
    plazosSustanciacionRemocionEnTerminoArt336 ⟨1⟩ ⟨4⟩ ⟨10⟩ ⟨4⟩ ⟨1⟩ = true ∧
    plazosSustanciacionRemocionEnTerminoArt336 ⟨2⟩ ⟨5⟩ ⟨10⟩ ⟨5⟩ ⟨2⟩ = true ∧
    plazosSustanciacionRemocionEnTerminoArt336 ⟨3⟩ ⟨5⟩ ⟨10⟩ ⟨5⟩ ⟨2⟩ = false ∧
    plazosSustanciacionRemocionEnTerminoArt336 ⟨2⟩ ⟨6⟩ ⟨10⟩ ⟨5⟩ ⟨2⟩ = false ∧
    plazosSustanciacionRemocionEnTerminoArt336 ⟨2⟩ ⟨5⟩ ⟨9⟩ ⟨5⟩ ⟨2⟩ = false ∧
    plazosSustanciacionRemocionEnTerminoArt336 ⟨2⟩ ⟨5⟩ ⟨11⟩ ⟨5⟩ ⟨2⟩ = false ∧
    plazosSustanciacionRemocionEnTerminoArt336 ⟨2⟩ ⟨5⟩ ⟨10⟩ ⟨6⟩ ⟨2⟩ = false ∧
    plazosSustanciacionRemocionEnTerminoArt336 ⟨2⟩ ⟨5⟩ ⟨10⟩ ⟨5⟩ ⟨3⟩ = false ∧
    plazosConsultaTCEEnTerminoArt336 ⟨2⟩ ⟨1⟩ ⟨9⟩ = true ∧
    plazosConsultaTCEEnTerminoArt336 ⟨3⟩ ⟨2⟩ ⟨10⟩ = true ∧
    plazosConsultaTCEEnTerminoArt336 ⟨4⟩ ⟨2⟩ ⟨10⟩ = false ∧
    plazosConsultaTCEEnTerminoArt336 ⟨3⟩ ⟨3⟩ ⟨10⟩ = false ∧
    plazosConsultaTCEEnTerminoArt336 ⟨3⟩ ⟨2⟩ ⟨11⟩ = false ∧
    sucesionFaltaSimultaneaPrefecturaArt336 ⟨1⟩ ⟨45⟩ = true ∧
    sucesionFaltaSimultaneaPrefecturaArt336 ⟨2⟩ ⟨29⟩ = true ∧
    sucesionFaltaSimultaneaPrefecturaArt336 ⟨2⟩ ⟨30⟩ = true ∧
    sucesionFaltaSimultaneaPrefecturaArt336 ⟨2⟩ ⟨31⟩ = false ∧
    autoridadPermaneceEnFuncionesArt337 true false = true ∧
    entidadCreadaPorGadEsSectorPublicoArt338 true = true := by
  decide

end LeyesEc.Fase7B.NivelA.COOTAD.Bloque03
