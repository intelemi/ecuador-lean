import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.LOEP.Bloque01

Formalización granular integral de las 77 unidades del Bloque01 de la
**Ley Orgánica de Empresas Públicas (LOEP)**
(`ley-organica-de-empresas-publicas`):
- Definición y estructura de EPs, subsidiarias, filiales y agencias (Art. 4)
- Directorio (3 / máx. 5 miembros), Presidencia, Gerencia General, inhabilidades 4to/2do grado (Arts. 6–15)
- Talento humano: cuota 4 % discapacidad (Art. 17), subrogación, prohibición cesantía privada (Arts. 16–22)
- Retiro voluntario 7 SBU/año tope 210 SBU (Art. 23), prohibición utilidades, normas laborales y prohibiciones (Arts. 24–33)
- Capacidad asociativa >50 % economía mixta, financiamiento y régimen tributario (Arts. 35–44)
- Transparencia web 2 ejercicios, auditoría, fusión, escisión y liquidación (Arts. 45–63)
- Disposiciones Generales (1–9) y Disposiciones Transitorias (1–10: 30d, 60d, 90d, 120d, 180d, 360d).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.LOEP.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-organica-de-empresas-publicas"
def codigoPadre : String := "LOEP"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-4", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18"
  , "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-27"
  , "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-35", "art-36"
  , "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44"
  , "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52"
  , "art-53", "art-54", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61"
  , "art-62", "art-63"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-transitoria-decima"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive EstructuraEmpresarialPublicaArt4 where
  | empresaPublicaMatriz
  | empresaSubsidiariaMixta
  | empresaFilialSucursal
  | agenciaOUnidadNegocio
  deriving DecidableEq, Repr, BEq

inductive OrganoDireccionEPArt6 where
  | directorio
  | gerenciaGeneral
  deriving DecidableEq, Repr, BEq

inductive TipoCreacionEPArt8 where
  | funcionEjecutiva
  | gobiernoAutonomoDescentralizado
  | multiplesGADs
  | funcionEjecutivaYGAD
  deriving DecidableEq, Repr, BEq

inductive AtribucionDirectorioArt9 where
  | politicasYMetas
  | presupuestoYPlanEstrategico
  | creditoEInversionSobreUmbral
  | enajenacionBienesDesdeUmbral
  | fusionEscisionOLiquidacion
  | nombrarGerenteGeneralDeTerna
  deriving DecidableEq, Repr, BEq

inductive ClasificacionTalentoHumanoArt18 where
  | libreDesignacionYRemocion
  | servidorPublicoCarrera
  | obrero
  deriving DecidableEq, Repr, BEq

inductive ModalidadVinculacionArt19 where
  | nombramientoLibreDesignacion
  | nombramientoServidorPublico
  | contratoIndividualTrabajo
  deriving DecidableEq, Repr, BEq

inductive DestinoExcedenteNoReinvertidoArt39 where
  | presupuestoGeneralEstado
  | presupuestoGADPropio
  | regimenSocietarioSocioPrivado
  deriving DecidableEq, Repr, BEq

inductive CausalFinLiquidadorArt61 where
  | conclusionLiquidacion
  | renuncia
  | sustitucionOCambio
  | inhabilidadOIncapacidadSobreviniente
  | muerte
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 4 LOEP: personería jurídica propia de EP matriz y subsidiaria mixta, frente a sucursales
    filiales y agencias/unidades de negocio sin personería jurídica propia. -/
def tienePersoneriaJuridicaPropiaArt4 (e : EstructuraEmpresarialPublicaArt4) : Bool :=
  match e with
  | .empresaPublicaMatriz => true
  | .empresaSubsidiariaMixta => true
  | .empresaFilialSucursal => false
  | .agenciaOUnidadNegocio => false

/-- Art. 7 LOEP: integración del Directorio: `3` miembros en EP de Función Ejecutiva y máximo `5`
    miembros en EP de GAD o mixtas Ejecutivo-GAD. -/
def miembrosDirectorioEjecutivoArt7 : Nat := 3
def maxMiembrosDirectorioGADArt7 : Nat := 5

def integracionDirectorioValidaArt7 (esFuncionEjecutiva : Bool) (numMiembros : Nat) : Bool :=
  if esFuncionEjecutiva then decide (numMiembros == miembrosDirectorioEjecutivoArt7)
  else decide (numMiembros ≥ 1 && numMiembros ≤ maxMiembrosDirectorioGADArt7)

/-- Art. 8 LOEP: regla de determinación de la Presidencia del Directorio según nivel creador. -/
def presidenciaDirectorioValidaArt8 (tipo : TipoCreacionEPArt8) (cumpleReglaNivel : Bool) : Bool :=
  match tipo with
  | .funcionEjecutiva => cumpleReglaNivel
  | .gobiernoAutonomoDescentralizado => cumpleReglaNivel
  | .multiplesGADs => cumpleReglaNivel
  | .funcionEjecutivaYGAD => cumpleReglaNivel

/-- Art. 9 LOEP: atribuciones reservadas al Directorio, incluyendo crédito/inversión desde umbral. -/
def competenciaDirectorioArt9 (atr : AtribucionDirectorioArt9) (superaUmbralGerencia : Bool) : Bool :=
  match atr with
  | .creditoEInversionSobreUmbral => superaUmbralGerencia
  | .enajenacionBienesDesdeUmbral => superaUmbralGerencia
  | _ => true

/-- Art. 10 LOEP: requisitos para Gerente General (externo al Directorio, dedicación exclusiva,
    título mínimo de tercer nivel, conocimiento y experiencia vinculados). -/
def gerenteGeneralElegibleArt10
    (esMiembroDirectorio dedicacionExclusiva tituloTercerNivel conocimientoYExperiencia : Bool) : Bool :=
  !esMiembroDirectorio && dedicacionExclusiva && tituloTercerNivel && conocimientoYExperiencia

/-- Art. 11 LOEP: informe trimestral (`3` meses) al Directorio y prohibición al Gerente General de
    aprobar o modificar el Reglamento de Funcionamiento del Directorio (Art. 9.8). -/
def periodicidadInformeGerenciaMesesArt11 : Meses := ⟨3⟩

def gestionGerenteGeneralValidaArt11
    (mesesDesdeUltimoInforme : Meses) (solicitadoPorDirectorio modificaReglamentoDirectorio : Bool) : Bool :=
  !modificaReglamentoDirectorio &&
  (solicitadoPorDirectorio || decide (mesesDesdeUltimoInforme.valor ≤ periodicidadInformeGerenciaMesesArt11.valor))

/-- Art. 12 LOEP: designación del Gerente General Subrogante en ausencia temporal o definitiva. -/
def designacionSubroganteValidaArt12
    (ausenciaDefinitiva designadoPorDirectorio designadoPorGerente : Bool) : Bool :=
  if ausenciaDefinitiva then designadoPorDirectorio
  else designadoPorGerente || designadoPorDirectorio

/-- Art. 13 LOEP: remoción del gerente de filial o subsidiaria no genera indemnización (`0` centavos). -/
def indemnizacionRemocionGerenteFilialValidaArt13 (indemnizacionCentavos : CentavosUSD) : Bool :=
  decide (indemnizacionCentavos.valor == 0)

/-- Art. 14 LOEP: inhabilidades hasta `4`to grado de consanguinidad o `2`do de afinidad, conflicto
    de intereses, contratos no de servicios públicos, litigios, cargos políticos/control o RUP;
    su comprobación conlleva cesación sin indemnización. -/
def maxGradoConsanguinidadInhabilArt14 : Nat := 4
def maxGradoAfinidadInhabilArt14 : Nat := 2

def incurreEnInhabilidadDirectivaArt14
    (gradoConsanguinidad gradoAfinidad : Nat)
    (conflictoIntereses contratoNoServicioPublico litigioContraEstado cargoPublicoIncompat inhabilitadoRUP : Bool) : Bool :=
  let parentescoConsang :=
    gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxGradoConsanguinidadInhabilArt14
  let parentescoAfin :=
    gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxGradoAfinidadInhabilArt14
  parentescoConsang || parentescoAfin || conflictoIntereses ||
  contratoNoServicioPublico || litigioContraEstado || cargoPublicoIncompat || inhabilitadoRUP

def cesacionPorInhabilidadValidaArt14 (incurreInhabilidad cesadoInmediatamente indemnizacionCentavos : Nat) : Bool :=
  decide (incurreInhabilidad == 0) || decide (cesadoInmediatamente == 1 && indemnizacionCentavos == 0)

/-- Art. 16 LOEP: competencia de administración de talento humano en Gerente General o delegado expreso. -/
def administraTalentoHumanoArt16 (esGerenteGeneralODelegadoExpreso : Bool) : Bool :=
  esGerenteGeneralODelegadoExpreso

/-- Art. 17 LOEP: cuota mínima de `4 %` (`400` bps) de personal con discapacidad/sustitutos o
    enfermedades catastróficas/raras/huérfanas; cambio administrativo fuera de cantón requiere
    consentimiento expreso. -/
def cuotaMinimaDiscapacidadBpsArt17 : PuntosBase := ⟨400⟩

def cumpleCuotaDiscapacidadArt17 (totalPersonal personalCuota : Nat) : Bool :=
  totalPersonal > 0 && decide (personalCuota * 10000 ≥ totalPersonal * cuotaMinimaDiscapacidadBpsArt17.valor)

def cambioAdministrativoValidoArt17
    (mismoCanton mantieneNivelYRemuneracion consentimientoExpreso : Bool) : Bool :=
  mantieneNivelYRemuneracion && (mismoCanton || consentimientoExpreso)

/-- Art. 19 LOEP: correspondencia entre clasificación de talento humano y modalidad de vinculación. -/
def vinculacionValidaArt19
    (cat : ClasificacionTalentoHumanoArt18) (mod : ModalidadVinculacionArt19) : Bool :=
  match cat, mod with
  | .libreDesignacionYRemocion, .nombramientoLibreDesignacion => true
  | .servidorPublicoCarrera, .nombramientoServidorPublico => true
  | .obrero, .contratoIndividualTrabajo => true
  | _, _ => false

/-- Art. 20 LOEP: pago de remuneración variable condicionado a generación de ingresos propios e
    índices de eficiencia/eficacia. -/
def remuneracionVariableValidaArt20
    (generaIngresosPropios cumpleIndicesEficiencia declaraBienesInicioYFin : Bool) : Bool :=
  generaIngresosPropios && cumpleIndicesEficiencia && declaraBienesInicioYFin

/-- Art. 21 LOEP: cálculo de diferencia de remuneración mensual unificada por subrogación o encargo. -/
def diferenciaSubrogacionArt21
    (ordenEscritaOLegal : Bool) (rmuSubrogado rmuSubrogante : CentavosUSD) : CentavosUSD :=
  if ordenEscritaOLegal && rmuSubrogado.valor > rmuSubrogante.valor then
    ⟨rmuSubrogado.valor - rmuSubrogante.valor⟩
  else ⟨0⟩

/-- Art. 22 LOEP: prohibición de aportar recursos de la EP a fondos de cesantía o jubilación
    distintos del Instituto Ecuatoriano de Seguridad Social (IESS). -/
def aporteFondoPrevisionalPermitidoArt22 (destinadoAlIESS : Bool) : Bool :=
  destinadoAlIESS

/-- Art. 23 LOEP: retiro voluntario hasta `7` SBU por año de servicio con máximo de `210` SBU. -/
def maxSBUAnualRetiroVoluntarioArt23 : SBU := ⟨7⟩
def topeMaximoSBURetiroVoluntarioArt23 : SBU := ⟨210⟩

def topeRetiroVoluntarioSBUArt23 (aniosServicio : Anios) : SBU :=
  ⟨Nat.min (aniosServicio.valor * maxSBUAnualRetiroVoluntarioArt23.cantidad) topeMaximoSBURetiroVoluntarioArt23.cantidad⟩

def pagoRetiroVoluntarioEnTopeArt23 (aniosServicio : Anios) (montoPagadoSBU : SBU) : Bool :=
  decide (montoPagadoSBU.cantidad ≤ (topeRetiroVoluntarioSBUArt23 aniosServicio).cantidad)

/-- Art. 24 LOEP: derecho a la huelga sujeto a la prohibición de paralizar servicios públicos
    esenciales del Art. 326.15 CRE. -/
def huelgaPermitidaArt24 (paralizaServicioPublicoEsencialCRE326 : Bool) : Bool :=
  !paralizaServicioPublicoEsencialCRE326

/-- Art. 25 LOEP: prohibición absoluta de reparto de utilidades o excedentes al talento humano (`0` centavos). -/
def repartoUtilidadesEPPermitidoArt25 (montoCentavos : CentavosUSD) : Bool :=
  decide (montoCentavos.valor == 0)

/-- Art. 30 LOEP: prohibiciones salariales, bonos conmemorativos, gratuidad de servicios a personal,
    homologación entre giros distintos y sucesión de puestos. -/
def estipulacionLaboralPermitidaArt30
    (incrementoConEvaluacionExternaYCapacidad esBonoConmemorativoOAnios esGratuidadServiciosEP esHomologacionDistintoGiro esSucesionPuesto : Bool) : Bool :=
  incrementoConEvaluacionExternaYCapacidad &&
  !esBonoConmemorativoOAnios && !esGratuidadServiciosEP &&
  !esHomologacionDistintoGiro && !esSucesionPuesto

/-- Art. 31 LOEP: prohibiciones especiales (paralización salvo fuerza mayor/caso fortuito, nepotismo
    hasta `4`to grado de consanguinidad / `2`do de afinidad, dádivas, conflicto de intereses). -/
def maxGradoConsanguinidadProhibArt31 : Nat := 4
def maxGradoAfinidadProhibArt31 : Nat := 2

def incurreProhibicionDisciplinariaArt31
    (gradoConsangContratante gradoAfinContratante : Nat)
    (paralizaServicio esFuerzaMayorOCasoFortuito aceptaDadivaOContraposicion : Bool) : Bool :=
  let paralizacionIlicita := paralizaServicio && !esFuerzaMayorOCasoFortuito
  let nepotismoConsang :=
    gradoConsangContratante ≥ 1 && gradoConsangContratante ≤ maxGradoConsanguinidadProhibArt31
  let nepotismoAfin :=
    gradoAfinContratante ≥ 1 && gradoAfinContratante ≤ maxGradoAfinidadProhibArt31
  paralizacionIlicita || nepotismoConsang || nepotismoAfin || aceptaDadivaOContraposicion

/-- Art. 32 LOEP: competencia de jueces/autoridades del trabajo para controversias con servidores de
    carrera y obreros. -/
def competenciaJuecesTrabajoArt32 (esServidorCarreraUObrero : Bool) : Bool :=
  esServidorCarreraUObrero

/-- Art. 35 LOEP: capacidad asociativa (Art. 316 CRE): mayoría accionaria (`> 5000` bps) obligatoria
    en economía mixta de sectores estratégicos o servicios públicos; concurso público salvo socio
    público de comunidad internacional; prohibición de evasión de LOSNCP. -/
def umbralMayoriaAccionariaBpsArt35 : PuntosBase := ⟨5000⟩

def asociacionEPValidaArt35
    (esMixtaSectorEstrategicoOServicioPublico : Bool)
    (participacionEPBps : PuntosBase)
    (concursoPublicoOSocioEstatalIntl aporteRealAmbasPartes : Bool) : Bool :=
  let estructuraAccionariaValida :=
    if esMixtaSectorEstrategicoOServicioPublico then
      decide (participacionEPBps.valor > umbralMayoriaAccionariaBpsArt35.valor && participacionEPBps.valor ≤ 10000)
    else
      decide (participacionEPBps.valor ≤ umbralMayoriaAccionariaBpsArt35.valor)
  estructuraAccionariaValida && concursoPublicoOSocioEstatalIntl && aporteRealAmbasPartes

/-- Art. 36 LOEP: asociación con empresas estatales extranjeras requiere convenio o carta de
    intención estatal e informe motivado aprobado por el Directorio. -/
def asociacionInternacionalEPValidaArt36
    (esConEmpresaEstatalExtranjera tieneConvenioOCartaIntencion aprobacionMotivadaDirectorio : Bool) : Bool :=
  aprobacionMotivadaDirectorio && (!esConEmpresaEstatalExtranjera || tieneConvenioOCartaIntencion)

/-- Art. 37 LOEP: prohibición de pago de utilidades en empresas de economía mixta (Art. 328 CRE). -/
def repartoUtilidadesMixtaPermitidoArt37 (montoCentavos : CentavosUSD) : Bool :=
  decide (montoCentavos.valor == 0)

/-- Art. 38 LOEP: las operaciones cursadas a través del Banco Central del Ecuador son públicas y no comerciales. -/
def operacionBCEEsPublicaArt38 (cursadaPorBCE : Bool) : Bool :=
  cursadaPorBCE

/-- Art. 39 LOEP: destino de excedentes no invertidos ni reinvertidos (PGE vs presupuesto GAD vs
    legislación societaria para socio privado). -/
def destinoExcedenteNoReinvertidoArt39
    (esEmpresaGAD esSocioPrivadoMixta : Bool) : DestinoExcedenteNoReinvertidoArt39 :=
  if esSocioPrivadoMixta then .regimenSocietarioSocioPrivado
  else if esEmpresaGAD then .presupuestoGADPropio
  else .presupuestoGeneralEstado

/-- Art. 40 LOEP: subvenciones y aportes temporales para rentabilidad social y proyectos deficitarios. -/
def subsidioEstatalEPValidoArt40
    (rentabilidadSocialOProyectoDeficitario tieneAsignacionEspecifica esTemporal : Bool) : Bool :=
  rentabilidadSocialOProyectoDeficitario && tieneAsignacionEspecifica && esTemporal

/-- Art. 41 LOEP: requisitos formales para régimen tributario público y exención de regalías por
    ocupación de espacio público/aéreo en prestación de servicios públicos. -/
def regimenTributarioYExencionEPValidoArt41
    (inscritaRUC llevaContabilidad cumpleDeberesFormales prestaServicioPublico : Bool) : Bool :=
  inscritaRUC && llevaContabilidad && cumpleDeberesFormales && prestaServicioPublico

/-- Art. 42 LOEP: modalidades de financiamiento con resolución favorable del Directorio y sujeción
    a Ley de Mercado de Valores para certificados de contenido crediticio. -/
def financiamientoEPValidoArt42
    (resolucionFavorableDirectorio esCertificadoCreditoHidrocarburosOMinero inscritoMercadoValores : Bool) : Bool :=
  resolucionFavorableDirectorio && (!esCertificadoCreditoHidrocarburosOMinero || inscritoMercadoValores)

/-- Art. 45 LOEP: divulgación web incluyendo estudios comparativos de los `2` últimos ejercicios fiscales. -/
def ejerciciosComparativosWebAniosArt45 : Anios := ⟨2⟩

def divulgacionWebEPValidaArt45
    (ejerciciosComparados : Anios)
    (financieraYMensual rendicionReglamentosYProcesosLOSNCP : Bool) : Bool :=
  decide (ejerciciosComparados.valor ≥ ejerciciosComparativosWebAniosArt45.valor) &&
  financieraYMensual && rendicionReglamentosYProcesosLOSNCP

/-- Art. 46 LOEP: protección de información estratégica, tecnológica y comercial sensible. -/
def proteccionInfoEstrategicaEPArt46
    (esInfoEstrategicaComercialOTecnologica sujetaAPropiedadIntelectual : Bool) : Bool :=
  esInfoEstrategicaComercialOTecnologica && sujetaAPropiedadIntelectual

/-- Art. 47 LOEP: auditorías financieras externas con firmas acreditadas en CGE y prohibición de
    modificar resoluciones adoptadas por funcionarios públicos. -/
def auditoriaEPValidaArt47
    (firmaAcreditadaCGE certificacionPresupuestariaPrevista modificaResolucionesFuncionarios : Bool) : Bool :=
  firmaAcreditadaCGE && certificacionPresupuestariaPrevista && !modificaResolucionesFuncionarios

/-- Art. 48 LOEP: fusión de EPs con aprobación de directorios e informe previo de planificación. -/
def fusionEPValidaArt48
    (acuerdoDirectorios informeFavorablePlanificacion asumePasivosYNomina : Bool) : Bool :=
  acuerdoDirectorios && informeFavorablePlanificacion && asumePasivosYNomina

/-- Art. 49 LOEP: escisión de EP por decreto ejecutivo o acto GAD previa recomendación del Directorio. -/
def escisionEPValidaArt49 (recomendacionMotivadaDirectorio decretoEjecutivoOActoGAD : Bool) : Bool :=
  recomendacionMotivadaDirectorio && decretoEjecutivoOActoGAD

/-- Art. 50 LOEP: contenido obligatorio de la recomendación de escisión del Directorio. -/
def recomendacionEscisionCompletaArt50
    (divisionPatrimonioYActivos propuestaEstructuraNuevasEPsArt5 : Bool) : Bool :=
  divisionPatrimonioYActivos && propuestaEstructuraNuevasEPsArt5

/-- Art. 51 LOEP: disposición de liquidación en el mismo acto aprobatorio de escisión. -/
def liquidacionPorEscisionValidaArt51
    (requiereLiquidacion dispuestaEnMismoActo : Bool) : Bool :=
  !requiereLiquidacion || dispuestaEnMismoActo

/-- Art. 52 LOEP: procedencia de escisión dentro del proceso de liquidación. -/
def escisionEnLiquidacionPermitidaArt52 (enLiquidacion : Bool) : Bool :=
  enLiquidacion

/-- Art. 53 LOEP: solidaridad de las nuevas EPs por obligaciones contraídas antes de la escisión. -/
def responsabilidadSolidariaEscisionAplicaArt53 (obligacionAnteriorADivision : Bool) : Bool :=
  obligacionAnteriorADivision

/-- Art. 56 LOEP: extinción de EP observa las mismas formalidades que su creación. -/
def extincionEPValidaArt56 (mismasFormalidadesCreacion fijaFormaYTerminosLiquidacion : Bool) : Bool :=
  mismasFormalidadesCreacion && fijaFormaYTerminosLiquidacion

/-- Art. 57 LOEP: prohibición de nuevas operaciones durante liquidación y facultades transitorias. -/
def actuacionEnLiquidacionValidaArt57
    (realizaNuevasOperacionesObjetoSocial limitaAPendientesCobrosYExtincion : Bool) : Bool :=
  !realizaNuevasOperacionesObjetoSocial && limitaAPendientesCobrosYExtincion

/-- Art. 58 LOEP: requisitos e inhabilidades para ser designado liquidador de una EP. -/
def liquidadorElegibleArt58
    (designadoPorDirectorio tieneCapacidadCivil esAcreedorODeudor adminPorNegligenciaODolo : Bool) : Bool :=
  designadoPorDirectorio && tieneCapacidadCivil && !esAcreedorODeudor && !adminPorNegligenciaODolo

/-- Art. 59 LOEP: validez del giro de cheques sobre cuentas de empresa en liquidación. -/
def giroChequeLiquidacionValidoArt59 (notificadoSuperBancos llevaFirmaLiquidador : Bool) : Bool :=
  notificadoSuperBancos && llevaFirmaLiquidador

/-- Art. 60 LOEP: sustitución y responsabilidad solidaria del liquidador por fraude, negligencia o abuso. -/
def responsabilidadYSustitucionLiquidadorArt60 (fraudeNegligenciaOAbuso : Bool) : Bool :=
  fraudeNegligenciaOAbuso

/-- Art. 62 LOEP: sustitución motivada del liquidador por el Directorio sin indemnización (`0` centavos). -/
def sustitucionLiquidadorValidaArt62
    (decisionMotivadaDirectorio : Bool) (indemnizacionCentavos : CentavosUSD) : Bool :=
  decisionMotivadaDirectorio && decide (indemnizacionCentavos.valor == 0)

/-- Art. 63 LOEP: traspaso del remanente de activos al ministerio rector o GAD creador. -/
def destinoRemanenteLiquidacionValidoArt63 (pasivosCubiertos entregaARectorOGAD : Bool) : Bool :=
  pasivosCubiertos && entregaARectorOGAD

/-- Disposición General Primera LOEP: naturaleza administrativa de actos/contratos para obra pública e infraestructura. -/
def naturalezaAdministrativaActoDG1 (esConstruccionObraPublicaOInfraestructura : Bool) : Bool :=
  esConstruccionObraPublicaOInfraestructura

/-- Disposición General Cuarta LOEP: suspensión obligatoria de pagos hasta el monto de glosa CGE
    confirmada en sede administrativa. -/
def montoRetencionGlosaCGE_DG4
    (glosaConfirmadaEnSedeAdmin : Bool) (montoPago montoGlosa : CentavosUSD) : CentavosUSD :=
  if glosaConfirmadaEnSedeAdmin then ⟨Nat.min montoPago.valor montoGlosa.valor⟩
  else ⟨0⟩

/-- Disposición General Quinta LOEP: exclusión de contabilidad gubernamental, CUT y ESIGEF. -/
def exentaContabilidadGubernamentalYESIGEF_DG5 (esEmpresaPublicaSubOFilial : Bool) : Bool :=
  esEmpresaPublicaSubOFilial

/-- Disposición General Sexta LOEP: valor probatorio equivalente de archivos microfilmados u ópticos
    con certificación de entidad acreditada. -/
def archivoOpticoEquivalenteOriginalDG6
    (grabadoCorrectamente certificacionEntidadAcreditada : Bool) : Bool :=
  grabadoCorrectamente && certificacionEntidadAcreditada

/-- Disposición General Séptima LOEP: software propietario permitido en núcleo del giro o por incompatibilidad. -/
def softwarePropietarioPermitidoDG7
    (esNucleoGiroNegocio softwareLibreIncompatible : Bool) : Bool :=
  esNucleoGiroNegocio || softwareLibreIncompatible

/-- Disposición General Octava LOEP: derecho de uso gratuito de infraestructura pública previa
    coordinación y disponibilidad de capacidad técnica. -/
def usoGratuitoInfraestructuraValidoDG8
    (prestaServicioPublico coordinadoConDueno capacidadTecnicaDisponible : Bool) : Bool :=
  prestaServicioPublico && coordinadoConDueno && capacidadTecnicaDisponible

/-- Disposición Transitoria Primera LOEP: plazo máximo de `180` días para adecuación de empresas
    públicas o estatales existentes; exclusión temporal de sociedades incautadas por ex AGD. -/
def plazoAdecuacionEmpresasExistentesDiasDT1 : Dias := ⟨180⟩

def empresaExistenteEnPlazoAdecuacionDT1
    (diasDesdeExpedicion : Dias) (incautadaAGDSinConversion : Bool) : Bool :=
  incautadaAGDSinConversion ||
  decide (diasDesdeExpedicion.valor ≤ plazoAdecuacionEmpresasExistentesDiasDT1.valor)

/-- Disposición Transitoria Segunda LOEP: plazos de `90` días (decreto/ordenanza de S.A. con único
    accionista y capitalización FERUM), `30` días (títulos habilitantes), `180` días (compra de
    acciones sector eléctrico) y `360` días (pago a accionistas privados). -/
def plazoDisolucionSAUnicoAccionistaDiasDT2 : Dias := ⟨90⟩
def plazoFormalizacionTitulosHabilitantesDiasDT2 : Dias := ⟨30⟩
def plazoCompraAccionesElectricasDiasDT2 : Dias := ⟨180⟩
def plazoPagoAccionistasPrivadosDiasDT2 : Dias := ⟨360⟩

def transicionSociedadesEnPlazoDT2
    (diasDecretoDisolucion diasTitulosHabilitantes diasCompraElectricas diasPagoPrivados : Dias) : Bool :=
  decide (diasDecretoDisolucion.valor ≤ plazoDisolucionSAUnicoAccionistaDiasDT2.valor) &&
  decide (diasTitulosHabilitantes.valor ≤ plazoFormalizacionTitulosHabilitantesDiasDT2.valor) &&
  decide (diasCompraElectricas.valor ≤ plazoCompraAccionesElectricasDiasDT2.valor) &&
  decide (diasPagoPrivados.valor ≤ plazoPagoAccionistasPrivadosDiasDT2.valor)

/-- Disposición Transitoria Tercera LOEP: Comité de Industria de la Defensa en `90` días, informe
    en `180` días, determinación de empresas policiales en `60` días. -/
def plazoComiteDefensaDiasDT3 : Dias := ⟨90⟩
def plazoRecomendacionDefensaDiasDT3 : Dias := ⟨180⟩
def plazoDeterminacionPoliciaDiasDT3 : Dias := ⟨60⟩

def transicionFFAAYPoliciaEnPlazoDT3
    (diasComite diasRecomendacion diasPolicia : Dias) : Bool :=
  decide (diasComite.valor ≤ plazoComiteDefensaDiasDT3.valor) &&
  decide (diasRecomendacion.valor ≤ plazoRecomendacionDefensaDiasDT3.valor) &&
  decide (diasPolicia.valor ≤ plazoDeterminacionPoliciaDiasDT3.valor)

/-- Disposición Transitoria Cuarta LOEP: continuidad laboral del personal del Fondo de Solidaridad
    excepto libre designación o personal no considerado necesario. -/
def traspasoPersonalFondoSolidaridadDT4
    (esLibreDesignacion consideradoNecesario : Bool) : Bool :=
  !esLibreDesignacion && consideradoNecesario

/-- Disposición Transitoria Décima LOEP: catastro al SRI en `90` días, adaptación E-SIGEF en `120`
    días y atención de solicitudes de devolución IVA en transición en `30` días. -/
def plazoCatastroSRIDiasDT10 : Dias := ⟨90⟩
def plazoAdaptacionESIGEFDiasDT10 : Dias := ⟨120⟩
def plazoAtencionDevolucionIVADiasDT10 : Dias := ⟨30⟩

def cumplimientoTransitoriaTributariaDT10
    (diasCatastro diasESIGEF diasDevolucionIVA : Dias) : Bool :=
  decide (diasCatastro.valor ≤ plazoCatastroSRIDiasDT10.valor) &&
  decide (diasESIGEF.valor ≤ plazoAdaptacionESIGEFDiasDT10.valor) &&
  decide (diasDevolucionIVA.valor ≤ plazoAtencionDevolucionIVADiasDT10.valor)

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque01 (77/77 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .no_operativa, resumen := "Objetivos programáticos generales de la Ley.", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Principios programáticos generales de las empresas públicas.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .definicion, resumen := "Definición de empresa pública, subsidiaria, filial y agencias/unidades de negocio.", funcionesAsociadas := ["EstructuraEmpresarialPublicaArt4", "tienePersoneriaJuridicaPropiaArt4"] }
  , { unidadId := "art-6", categoria := .definicion, resumen := "Definición de los órganos de dirección y administración (Directorio y Gerencia General).", funcionesAsociadas := ["OrganoDireccionEPArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Integración del Directorio (3 miembros en Función Ejecutiva y máximo 5 en GAD).", funcionesAsociadas := ["miembrosDirectorioEjecutivoArt7", "maxMiembrosDirectorioGADArt7", "integracionDirectorioValidaArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Titularidad de la Presidencia del Directorio según nivel creador.", funcionesAsociadas := ["presidenciaDirectorioValidaArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "Atribuciones del Directorio y umbrales frente a la Gerencia General.", funcionesAsociadas := ["competenciaDirectorioArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Requisitos, dedicación exclusiva y designación del Gerente General.", funcionesAsociadas := ["gerenteGeneralElegibleArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Deberes del Gerente General, informe trimestral (3 meses) y límite reglamentario.", funcionesAsociadas := ["periodicidadInformeGerenciaMesesArt11", "gestionGerenteGeneralValidaArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Régimen de subrogación temporal y definitiva del Gerente General.", funcionesAsociadas := ["designacionSubroganteValidaArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Atribuciones de gerentes de filiales/subsidiarias y remoción sin indemnización.", funcionesAsociadas := ["indemnizacionRemocionGerenteFilialValidaArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Inhabilidades (4to consanguinidad, 2do afinidad) y cesación sin indemnización.", funcionesAsociadas := ["maxGradoConsanguinidadInhabilArt14", "maxGradoAfinidadInhabilArt14", "incurreEnInhabilidadDirectivaArt14", "cesacionPorInhabilidadValidaArt14"] }
  , { unidadId := "art-15", categoria := .estandar_abierto { unidadId := "art-15", conceptoIndeterminado := "Compatibilidad entre el interés de la empresa y el del Estado y manifiesta rentabilidad social", motivoAbstencion := "Estándar valorativo cualitativo sobre rentabilidad social no cuantificada.", autoridadInterprete := "Directorio de la Empresa Pública y Contraloría General del Estado" }, resumen := "Estándar abierto de compatibilidad e interés social de administradores.", funcionesAsociadas := [] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Atribución de administración del talento humano al Gerente General o delegado.", funcionesAsociadas := ["administraTalentoHumanoArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Cuota mínima del 4 % de discapacidad y reglas de cambio administrativo cantonal.", funcionesAsociadas := ["cuotaMinimaDiscapacidadBpsArt17", "cumpleCuotaDiscapacidadArt17", "cambioAdministrativoValidoArt17"] }
  , { unidadId := "art-18", categoria := .definicion, resumen := "Clasificación del talento humano en libre designación, carrera y obreros.", funcionesAsociadas := ["ClasificacionTalentoHumanoArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Correspondencia de modalidades de vinculación laboral y administrativa.", funcionesAsociadas := ["vinculacionValidaArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Principios de talento humano y requisito de ingresos propios para remuneración variable.", funcionesAsociadas := ["remuneracionVariableValidaArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Cálculo de diferencia remunerativa en subrogación o encargo.", funcionesAsociadas := ["diferenciaSubrogacionArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Prohibición de aportes a fondos de cesantía o jubilación distintos al IESS.", funcionesAsociadas := ["aporteFondoPrevisionalPermitidoArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Tope de retiro voluntario: hasta 7 SBU por año y máximo 210 SBU.", funcionesAsociadas := ["maxSBUAnualRetiroVoluntarioArt23", "topeMaximoSBURetiroVoluntarioArt23", "topeRetiroVoluntarioSBUArt23", "pagoRetiroVoluntarioEnTopeArt23"] }
  , { unidadId := "art-24", categoria := .regla_derrotable, resumen := "Derecho a la huelga con restricción del Art. 326.15 CRE en servicios esenciales.", funcionesAsociadas := ["huelgaPermitidaArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Prohibición absoluta de reparto de utilidades o excedentes al talento humano.", funcionesAsociadas := ["repartoUtilidadesEPPermitidoArt25"] }
  , { unidadId := "art-27", categoria := .no_operativa, resumen := "Remisión procedimental al Código del Trabajo para contratos colectivos.", funcionesAsociadas := [] }
  , { unidadId := "art-28", categoria := .no_operativa, resumen := "Remisión normativa al Título V del Código del Trabajo para asociaciones de obreros.", funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .no_operativa, resumen := "Remisión procesal al Código del Trabajo sobre competencia y prescripción.", funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Restricciones sobre incrementos salariales, bonos, gratuidades y sucesión de cargos.", funcionesAsociadas := ["estipulacionLaboralPermitidaArt30"] }
  , { unidadId := "art-31", categoria := .regla_derrotable, resumen := "Prohibiciones disciplinarias, nepotismo 4to/2do grado y excepción de fuerza mayor.", funcionesAsociadas := ["maxGradoConsanguinidadProhibArt31", "maxGradoAfinidadProhibArt31", "incurreProhibicionDisciplinariaArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Competencia de autoridades y jueces del trabajo para servidores de carrera y obreros.", funcionesAsociadas := ["competenciaJuecesTrabajoArt32"] }
  , { unidadId := "art-33", categoria := .no_operativa, resumen := "Regla de supletoriedad del Código del Trabajo en contratación individual.", funcionesAsociadas := [] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Capacidad asociativa, mayoría accionaria >50 % en economía mixta y concurso público.", funcionesAsociadas := ["umbralMayoriaAccionariaBpsArt35", "asociacionEPValidaArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Alianzas internacionales con empresas estatales extranjeras y autorización del Directorio.", funcionesAsociadas := ["asociacionInternacionalEPValidaArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Régimen de emprendimientos asociativos y prohibición de utilidades en economía mixta.", funcionesAsociadas := ["repartoUtilidadesMixtaPermitidoArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Patrimonio empresarial y carácter público de operaciones vía Banco Central.", funcionesAsociadas := ["operacionBCEEsPublicaArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Reglas de inversión, reinversión y destino de excedentes al PGE o GAD.", funcionesAsociadas := ["destinoExcedenteNoReinvertidoArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Subvenciones y subsidios estatales temporales para rentabilidad social.", funcionesAsociadas := ["subsidioEstatalEPValidoArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Régimen tributario público y exención de regalías por ocupación de espacio público.", funcionesAsociadas := ["regimenTributarioYExencionEPValidoArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Formas de financiamiento y certificados de contenido crediticio en mercado de valores.", funcionesAsociadas := ["financiamientoEPValidoArt42"] }
  , { unidadId := "art-43", categoria := .no_operativa, resumen := "Remisión pura al numeral 6 del artículo 34 sobre garantía soberana.", funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .estandar_abierto { unidadId := "art-44", conceptoIndeterminado := "Niveles de endeudamiento acordes a la capacidad real de pago", motivoAbstencion := "Depende de políticas del Comité de Deuda Pública y evaluación macroeconómica de capacidad de pago.", autoridadInterprete := "Comité de Deuda Pública y Ministerio de Economía y Finanzas" }, resumen := "Estándar abierto sobre límites de endeudamiento acorde a capacidad real de pago.", funcionesAsociadas := [] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Divulgación web obligatoria y comparativo de los 2 últimos ejercicios fiscales.", funcionesAsociadas := ["ejerciciosComparativosWebAniosArt45", "divulgacionWebEPValidaArt45"] }
  , { unidadId := "art-46", categoria := .regla_derrotable, resumen := "Protección de información comercial, tecnológica y estratégica sensible.", funcionesAsociadas := ["proteccionInfoEstrategicaEPArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Control CGE, auditoría interna/externa acreditada y límite frente a actos de gestión.", funcionesAsociadas := ["auditoriaEPValidaArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Fusión por unión o absorción e informe previo favorable de planificación.", funcionesAsociadas := ["fusionEPValidaArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Competencia y requisito previo de recomendación para escisión de EP.", funcionesAsociadas := ["escisionEPValidaArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Requisitos patrimoniales y estructurales de la recomendación de escisión.", funcionesAsociadas := ["recomendacionEscisionCompletaArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Liquidación dispuesta en el mismo decreto o resolución aprobatoria de escisión.", funcionesAsociadas := ["liquidacionPorEscisionValidaArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Posibilidad de escisión durante el proceso de liquidación.", funcionesAsociadas := ["escisionEnLiquidacionPermitidaArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Responsabilidad solidaria de EPs escindidas por obligaciones preexistentes.", funcionesAsociadas := ["responsabilidadSolidariaEscisionAplicaArt53"] }
  , { unidadId := "art-54", categoria := .no_operativa, resumen := "Remisión supletoria a la Ley de Compañías para fusión y escisión.", funcionesAsociadas := [] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Simetría formal para extinción y liquidación de una empresa pública.", funcionesAsociadas := ["extincionEPValidaArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Prohibición de nuevas operaciones durante la liquidación y facultades limitadas.", funcionesAsociadas := ["actuacionEnLiquidacionValidaArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Designación e inhabilidades del liquidador de la empresa pública.", funcionesAsociadas := ["liquidadorElegibleArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Atribuciones del liquidador y exigencia de firma registrada en bancos.", funcionesAsociadas := ["giroChequeLiquidacionValidoArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Responsabilidad personal y solidaria del liquidador por fraude, negligencia o abuso.", funcionesAsociadas := ["responsabilidadYSustitucionLiquidadorArt60"] }
  , { unidadId := "art-61", categoria := .definicion, resumen := "Causales taxativas de terminación de funciones del liquidador.", funcionesAsociadas := ["CausalFinLiquidadorArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Sustitución motivada del liquidador por el Directorio sin indemnización.", funcionesAsociadas := ["sustitucionLiquidadorValidaArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Destino del remanente de activos liquidados al rector o GAD creador.", funcionesAsociadas := ["destinoRemanenteLiquidacionValidoArt63"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Naturaleza administrativa exclusiva de contratos de obra pública e infraestructura.", funcionesAsociadas := ["naturalezaAdministrativaActoDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .no_operativa, resumen := "Lineamiento programático sobre Sistema Nacional de Innovación.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera", categoria := .no_operativa, resumen := "Cláusula general programática de protección y manejo ambiental.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista, resumen := "Jurisdicción coactiva y retención obligatoria por glosas confirmadas de CGE.", funcionesAsociadas := ["montoRetencionGlosaCGE_DG4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "Exclusión de contabilidad gubernamental, CUT y ESIGEF para EPs.", funcionesAsociadas := ["exentaContabilidadGubernamentalYESIGEF_DG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista, resumen := "Valor probatorio equivalente de archivos microfilmados u ópticos certificados.", funcionesAsociadas := ["archivoOpticoEquivalenteOriginalDG6"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_derrotable, resumen := "Fomento de software libre salvo núcleo del negocio o incompatibilidad.", funcionesAsociadas := ["softwarePropietarioPermitidoDG7"] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista, resumen := "Uso gratuito de infraestructura pública para servicios públicos con coordinación.", funcionesAsociadas := ["usoGratuitoInfraestructuraValidoDG8"] }
  , { unidadId := "disposicion-general-novena", categoria := .no_operativa, resumen := "Declaración general del derecho de petición de usuarios y consumidores.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Plazo de 180 días para adecuación de EPs existentes y excepción AGD.", funcionesAsociadas := ["plazoAdecuacionEmpresasExistentesDiasDT1", "empresaExistenteEnPlazoAdecuacionDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Plazos transitorios de sociedades anónimas estatales (30d, 90d, 180d, 360d).", funcionesAsociadas := ["plazoDisolucionSAUnicoAccionistaDiasDT2", "plazoFormalizacionTitulosHabilitantesDiasDT2", "plazoCompraAccionesElectricasDiasDT2", "plazoPagoAccionistasPrivadosDiasDT2", "transicionSociedadesEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Plazos transitorios para empresas de FFAA (90d/180d) y Policía Nacional (60d).", funcionesAsociadas := ["plazoComiteDefensaDiasDT3", "plazoRecomendacionDefensaDiasDT3", "plazoDeterminacionPoliciaDiasDT3", "transicionFFAAYPoliciaEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Regla de transición del talento humano del Fondo de Solidaridad.", funcionesAsociadas := ["traspasoPersonalFondoSolidaridadDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .no_operativa, resumen := "Extinción y liquidación orgánica del Fondo de Solidaridad.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .no_operativa, resumen := "Subrogación de proyectos Mandato 9 en sectores eléctrico y telecomunicaciones.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .no_operativa, resumen := "Transferencia patrimonial específica de EMETEL S.A. en liquidación.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .no_operativa, resumen := "Financiamiento y transferencia de infraestructura del FERUM.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .no_operativa, resumen := "Publicación de catastro de empresas públicas por SENPLADES.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Plazos transitorios tributarios: catastro 90d, ESIGEF 120d y devolución IVA 30d.", funcionesAsociadas := ["plazoCatastroSRIDiasDT10", "plazoAdaptacionESIGEFDiasDT10", "plazoAtencionDevolucionIVADiasDT10", "cumplimientoTransitoriaTributariaDT10"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_loep_b1_tope_retiro_voluntario_210_sbu_art23 :
    ∀ (a : Anios), (topeRetiroVoluntarioSBUArt23 a).cantidad ≤ 210 := by
  intro a
  unfold topeRetiroVoluntarioSBUArt23 topeMaximoSBURetiroVoluntarioArt23
  exact Nat.min_le_right _ 210

theorem thm_loep_b1_prohibido_reparto_utilidades_ep_y_mixta_art25_37 :
    ∀ (m : CentavosUSD),
      m.valor > 0 →
      repartoUtilidadesEPPermitidoArt25 m = false ∧
      repartoUtilidadesMixtaPermitidoArt37 m = false := by
  intro m hm
  unfold repartoUtilidadesEPPermitidoArt25 repartoUtilidadesMixtaPermitidoArt37
  constructor <;> (simp only [decide_eq_false_iff_not, beq_iff_eq]; omega)

theorem thm_loep_b1_fondos_previsionales_exclusivo_iess_art22 :
    aporteFondoPrevisionalPermitidoArt22 false = false := by
  rfl

theorem thm_loep_b1_diferencia_subrogacion_nula_sin_orden_art21 :
    ∀ (r1 r2 : CentavosUSD),
      diferenciaSubrogacionArt21 false r1 r2 = ⟨0⟩ := by
  intro r1 r2
  rfl

theorem thm_loep_b1_retencion_glosa_cge_acotada_por_pago_y_glosa_dg4 :
    ∀ (conf : Bool) (pago glosa : CentavosUSD),
      (montoRetencionGlosaCGE_DG4 conf pago glosa).valor ≤ pago.valor ∧
      (montoRetencionGlosaCGE_DG4 conf pago glosa).valor ≤ glosa.valor := by
  intro conf pago glosa
  unfold montoRetencionGlosaCGE_DG4
  cases conf
  · simp
  · simp only [↓reduceIte]
    exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

theorem thm_loep_b1_huelga_prohibida_en_servicios_esenciales_art24 :
    huelgaPermitidaArt24 true = false := by
  rfl

theorem thm_loep_b1_economia_mixta_estrategica_exige_mayoria_art35 :
    ∀ (bps : PuntosBase) (c a : Bool),
      bps.valor ≤ 5000 →
      asociacionEPValidaArt35 true bps c a = false := by
  intro bps c a hbps
  unfold asociacionEPValidaArt35 umbralMayoriaAccionariaBpsArt35
  have hf : decide (bps.valor > 5000 ∧ bps.valor ≤ 10000) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_loep_b1_subrogante_en_ausencia_definitiva_requiere_directorio_art12 :
    ∀ (g : Bool), designacionSubroganteValidaArt12 true false g = false := by
  intro g
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    tienePersoneriaJuridicaPropiaArt4 .empresaPublicaMatriz = true ∧
    tienePersoneriaJuridicaPropiaArt4 .agenciaOUnidadNegocio = false ∧
    integracionDirectorioValidaArt7 true 2 = false ∧
    integracionDirectorioValidaArt7 true 3 = true ∧
    integracionDirectorioValidaArt7 true 4 = false ∧
    integracionDirectorioValidaArt7 false 0 = false ∧
    integracionDirectorioValidaArt7 false 1 = true ∧
    integracionDirectorioValidaArt7 false 4 = true ∧
    integracionDirectorioValidaArt7 false 5 = true ∧
    integracionDirectorioValidaArt7 false 6 = false ∧
    presidenciaDirectorioValidaArt8 .funcionEjecutiva true = true ∧
    presidenciaDirectorioValidaArt8 .gobiernoAutonomoDescentralizado false = false ∧
    competenciaDirectorioArt9 .creditoEInversionSobreUmbral true = true ∧
    competenciaDirectorioArt9 .creditoEInversionSobreUmbral false = false ∧
    gerenteGeneralElegibleArt10 false true true true = true ∧
    gerenteGeneralElegibleArt10 true true true true = false ∧
    gestionGerenteGeneralValidaArt11 ⟨2⟩ false false = true ∧
    gestionGerenteGeneralValidaArt11 ⟨3⟩ false false = true ∧
    gestionGerenteGeneralValidaArt11 ⟨4⟩ false false = false ∧
    designacionSubroganteValidaArt12 false false true = true ∧
    indemnizacionRemocionGerenteFilialValidaArt13 ⟨0⟩ = true ∧
    indemnizacionRemocionGerenteFilialValidaArt13 ⟨1⟩ = false ∧
    incurreEnInhabilidadDirectivaArt14 0 0 false false false false false = false ∧
    incurreEnInhabilidadDirectivaArt14 1 0 false false false false false = true ∧
    incurreEnInhabilidadDirectivaArt14 3 0 false false false false false = true ∧
    incurreEnInhabilidadDirectivaArt14 4 0 false false false false false = true ∧
    incurreEnInhabilidadDirectivaArt14 5 0 false false false false false = false ∧
    incurreEnInhabilidadDirectivaArt14 0 1 false false false false false = true ∧
    incurreEnInhabilidadDirectivaArt14 0 2 false false false false false = true ∧
    incurreEnInhabilidadDirectivaArt14 0 3 false false false false false = false ∧
    cesacionPorInhabilidadValidaArt14 1 1 0 = true ∧
    cesacionPorInhabilidadValidaArt14 1 1 1 = false := by
  decide

example :
    administraTalentoHumanoArt16 true = true ∧
    administraTalentoHumanoArt16 false = false ∧
    cumpleCuotaDiscapacidadArt17 10000 399 = false ∧
    cumpleCuotaDiscapacidadArt17 10000 400 = true ∧
    cumpleCuotaDiscapacidadArt17 10000 401 = true ∧
    cambioAdministrativoValidoArt17 false true true = true ∧
    cambioAdministrativoValidoArt17 false true false = false ∧
    vinculacionValidaArt19 .obrero .contratoIndividualTrabajo = true ∧
    vinculacionValidaArt19 .servidorPublicoCarrera .contratoIndividualTrabajo = false ∧
    remuneracionVariableValidaArt20 true true true = true ∧
    remuneracionVariableValidaArt20 false true true = false ∧
    diferenciaSubrogacionArt21 true ⟨300000⟩ ⟨200000⟩ = ⟨100000⟩ ∧
    aporteFondoPrevisionalPermitidoArt22 true = true ∧
    topeRetiroVoluntarioSBUArt23 ⟨10⟩ = ⟨70⟩ ∧
    topeRetiroVoluntarioSBUArt23 ⟨29⟩ = ⟨203⟩ ∧
    topeRetiroVoluntarioSBUArt23 ⟨30⟩ = ⟨210⟩ ∧
    topeRetiroVoluntarioSBUArt23 ⟨31⟩ = ⟨210⟩ ∧
    pagoRetiroVoluntarioEnTopeArt23 ⟨10⟩ ⟨70⟩ = true ∧
    pagoRetiroVoluntarioEnTopeArt23 ⟨10⟩ ⟨71⟩ = false ∧
    huelgaPermitidaArt24 false = true ∧
    repartoUtilidadesEPPermitidoArt25 ⟨0⟩ = true ∧
    estipulacionLaboralPermitidaArt30 true false false false false = true ∧
    estipulacionLaboralPermitidaArt30 true true false false false = false ∧
    incurreProhibicionDisciplinariaArt31 0 0 false false false = false ∧
    incurreProhibicionDisciplinariaArt31 1 0 false false false = true ∧
    incurreProhibicionDisciplinariaArt31 4 0 false false false = true ∧
    incurreProhibicionDisciplinariaArt31 5 0 false false false = false ∧
    incurreProhibicionDisciplinariaArt31 0 1 false false false = true ∧
    incurreProhibicionDisciplinariaArt31 0 2 false false false = true ∧
    incurreProhibicionDisciplinariaArt31 0 3 false false false = false ∧
    competenciaJuecesTrabajoArt32 true = true ∧
    competenciaJuecesTrabajoArt32 false = false := by
  decide

example :
    asociacionEPValidaArt35 true ⟨5000⟩ true true = false ∧
    asociacionEPValidaArt35 true ⟨5001⟩ true true = true ∧
    asociacionEPValidaArt35 true ⟨10000⟩ true true = true ∧
    asociacionEPValidaArt35 true ⟨10001⟩ true true = false ∧
    asociacionEPValidaArt35 false ⟨4999⟩ true true = true ∧
    asociacionEPValidaArt35 false ⟨5000⟩ true true = true ∧
    asociacionEPValidaArt35 false ⟨5001⟩ true true = false ∧
    asociacionInternacionalEPValidaArt36 true true true = true ∧
    asociacionInternacionalEPValidaArt36 true false true = false ∧
    repartoUtilidadesMixtaPermitidoArt37 ⟨0⟩ = true ∧
    operacionBCEEsPublicaArt38 true = true ∧
    operacionBCEEsPublicaArt38 false = false ∧
    destinoExcedenteNoReinvertidoArt39 false false = .presupuestoGeneralEstado ∧
    destinoExcedenteNoReinvertidoArt39 true false = .presupuestoGADPropio ∧
    subsidioEstatalEPValidoArt40 true true true = true ∧
    subsidioEstatalEPValidoArt40 true false true = false ∧
    regimenTributarioYExencionEPValidoArt41 true true true true = true ∧
    regimenTributarioYExencionEPValidoArt41 false true true true = false ∧
    financiamientoEPValidoArt42 true true true = true ∧
    financiamientoEPValidoArt42 true true false = false ∧
    divulgacionWebEPValidaArt45 ⟨1⟩ true true = false ∧
    divulgacionWebEPValidaArt45 ⟨2⟩ true true = true ∧
    divulgacionWebEPValidaArt45 ⟨3⟩ true true = true ∧
    proteccionInfoEstrategicaEPArt46 true true = true ∧
    proteccionInfoEstrategicaEPArt46 true false = false ∧
    auditoriaEPValidaArt47 true true false = true ∧
    auditoriaEPValidaArt47 true true true = false ∧
    fusionEPValidaArt48 true true true = true ∧
    fusionEPValidaArt48 true false true = false ∧
    escisionEPValidaArt49 true true = true ∧
    escisionEPValidaArt49 false true = false := by
  decide

example :
    recomendacionEscisionCompletaArt50 true true = true ∧
    recomendacionEscisionCompletaArt50 true false = false ∧
    liquidacionPorEscisionValidaArt51 true true = true ∧
    liquidacionPorEscisionValidaArt51 true false = false ∧
    escisionEnLiquidacionPermitidaArt52 true = true ∧
    escisionEnLiquidacionPermitidaArt52 false = false ∧
    responsabilidadSolidariaEscisionAplicaArt53 true = true ∧
    responsabilidadSolidariaEscisionAplicaArt53 false = false ∧
    extincionEPValidaArt56 true true = true ∧
    extincionEPValidaArt56 true false = false ∧
    actuacionEnLiquidacionValidaArt57 false true = true ∧
    actuacionEnLiquidacionValidaArt57 true true = false ∧
    liquidadorElegibleArt58 true true false false = true ∧
    liquidadorElegibleArt58 true true true false = false ∧
    giroChequeLiquidacionValidoArt59 true true = true ∧
    giroChequeLiquidacionValidoArt59 true false = false ∧
    responsabilidadYSustitucionLiquidadorArt60 true = true ∧
    responsabilidadYSustitucionLiquidadorArt60 false = false ∧
    sustitucionLiquidadorValidaArt62 true ⟨0⟩ = true ∧
    sustitucionLiquidadorValidaArt62 true ⟨1⟩ = false ∧
    destinoRemanenteLiquidacionValidoArt63 true true = true ∧
    destinoRemanenteLiquidacionValidoArt63 false true = false ∧
    naturalezaAdministrativaActoDG1 true = true ∧
    naturalezaAdministrativaActoDG1 false = false ∧
    montoRetencionGlosaCGE_DG4 true ⟨500⟩ ⟨300⟩ = ⟨300⟩ ∧
    exentaContabilidadGubernamentalYESIGEF_DG5 true = true ∧
    exentaContabilidadGubernamentalYESIGEF_DG5 false = false ∧
    archivoOpticoEquivalenteOriginalDG6 true true = true ∧
    archivoOpticoEquivalenteOriginalDG6 true false = false ∧
    softwarePropietarioPermitidoDG7 false true = true ∧
    softwarePropietarioPermitidoDG7 false false = false ∧
    usoGratuitoInfraestructuraValidoDG8 true true true = true ∧
    usoGratuitoInfraestructuraValidoDG8 true false true = false := by
  decide

example :
    empresaExistenteEnPlazoAdecuacionDT1 ⟨179⟩ false = true ∧
    empresaExistenteEnPlazoAdecuacionDT1 ⟨180⟩ false = true ∧
    empresaExistenteEnPlazoAdecuacionDT1 ⟨181⟩ false = false ∧
    transicionSociedadesEnPlazoDT2 ⟨89⟩ ⟨30⟩ ⟨180⟩ ⟨360⟩ = true ∧
    transicionSociedadesEnPlazoDT2 ⟨90⟩ ⟨30⟩ ⟨180⟩ ⟨360⟩ = true ∧
    transicionSociedadesEnPlazoDT2 ⟨91⟩ ⟨30⟩ ⟨180⟩ ⟨360⟩ = false ∧
    transicionSociedadesEnPlazoDT2 ⟨90⟩ ⟨29⟩ ⟨180⟩ ⟨360⟩ = true ∧
    transicionSociedadesEnPlazoDT2 ⟨90⟩ ⟨31⟩ ⟨180⟩ ⟨360⟩ = false ∧
    transicionSociedadesEnPlazoDT2 ⟨90⟩ ⟨30⟩ ⟨179⟩ ⟨360⟩ = true ∧
    transicionSociedadesEnPlazoDT2 ⟨90⟩ ⟨30⟩ ⟨181⟩ ⟨360⟩ = false ∧
    transicionSociedadesEnPlazoDT2 ⟨90⟩ ⟨30⟩ ⟨180⟩ ⟨359⟩ = true ∧
    transicionSociedadesEnPlazoDT2 ⟨90⟩ ⟨30⟩ ⟨180⟩ ⟨361⟩ = false ∧
    transicionFFAAYPoliciaEnPlazoDT3 ⟨89⟩ ⟨180⟩ ⟨60⟩ = true ∧
    transicionFFAAYPoliciaEnPlazoDT3 ⟨90⟩ ⟨180⟩ ⟨60⟩ = true ∧
    transicionFFAAYPoliciaEnPlazoDT3 ⟨91⟩ ⟨180⟩ ⟨60⟩ = false ∧
    transicionFFAAYPoliciaEnPlazoDT3 ⟨90⟩ ⟨179⟩ ⟨60⟩ = true ∧
    transicionFFAAYPoliciaEnPlazoDT3 ⟨90⟩ ⟨181⟩ ⟨60⟩ = false ∧
    transicionFFAAYPoliciaEnPlazoDT3 ⟨90⟩ ⟨180⟩ ⟨59⟩ = true ∧
    transicionFFAAYPoliciaEnPlazoDT3 ⟨90⟩ ⟨180⟩ ⟨61⟩ = false ∧
    traspasoPersonalFondoSolidaridadDT4 false true = true ∧
    traspasoPersonalFondoSolidaridadDT4 true true = false ∧
    cumplimientoTransitoriaTributariaDT10 ⟨89⟩ ⟨120⟩ ⟨30⟩ = true ∧
    cumplimientoTransitoriaTributariaDT10 ⟨90⟩ ⟨120⟩ ⟨30⟩ = true ∧
    cumplimientoTransitoriaTributariaDT10 ⟨91⟩ ⟨120⟩ ⟨30⟩ = false ∧
    cumplimientoTransitoriaTributariaDT10 ⟨90⟩ ⟨119⟩ ⟨30⟩ = true ∧
    cumplimientoTransitoriaTributariaDT10 ⟨90⟩ ⟨121⟩ ⟨30⟩ = false ∧
    cumplimientoTransitoriaTributariaDT10 ⟨90⟩ ⟨120⟩ ⟨29⟩ = true ∧
    cumplimientoTransitoriaTributariaDT10 ⟨90⟩ ⟨120⟩ ⟨31⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelA.LOEP.Bloque01
