import LeyesEc.Fase7B.Comun
import LeyesEc.Fase7B.NivelA.LOSNCP.Bloque01
import LeyesEc.Fase7B.NivelA.LOSNCP.Bloque02

/-!
# LeyesEc.Fase7B.NivelA.LOSNCP

Formalización artesanal profunda de la LOSNCP (texto vigente 2025/2026): umbral de ínfima cuantía USD 10.000 (Art. 50), licitación (Art. 48), feria inclusiva (Art. 51), detección de fraccionamiento indebido, inhabilidades (Art. 75), garantías y autómata de terminación unilateral.

- Norma: **Ley Orgánica del Sistema Nacional de Contratación Pública (LOSNCP)** (`ley-organica-del-sistema-nacional-de-contratacion-publica`, `139/139` unidades)
- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `artesanal-neon` (formalización artesanal profunda en Lean 4.36.0 puro,
  0 pruebas pendientes, 0 postulados externos, 0 evaluación nativa externa, `0` constantes muertas, mutaciones `x-1/x/x+1`).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7B.NivelA.LOSNCP

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-organica-del-sistema-nacional-de-contratacion-publica"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .artesanalNeon

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 139
  , fechaVigenciaDesde := 20080804
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-35-1", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70", "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80", "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90", "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100", "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110", "art-111", "art-112", "art-113", "art-114", "art-115", "art-116", "art-117", "art-118", "art-119", "art-120", "art-121", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena", "disposicion-general-decima", "disposicion-general-decima-primera", "disposicion-general-decima-segunda", "disposicion-general-novena-contribucion-mejoras", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta" ]

/-- Umbral legal vigente (Arts. 48 y 50 LOSNCP): USD 10.000 (`1.000.000` centavos)
    separa ínfima cuantía (`≤ 10.000`) de licitación (`> 10.000`) en bienes/servicios no catalogados. -/
def umbralInfimaCuantiaCentavosArt50 : CentavosUSD := ⟨1000000⟩

inductive ProcedimientoContratacionLOSNCP where
  | catalogoElectronico
  | infimaCuantia
  | feriaInclusiva
  | licitacionOSubasta
  deriving DecidableEq, Repr, BEq

def seleccionarProcedimientoArt48_51 (enCatalogoElectronico soloProduccionLocal : Bool)
    (presupuestoReferencial : CentavosUSD) : ProcedimientoContratacionLOSNCP :=
  if enCatalogoElectronico then .catalogoElectronico
  else if soloProduccionLocal then .feriaInclusiva
  else if presupuestoReferencial.valor ≤ umbralInfimaCuantiaCentavosArt50.valor then .infimaCuantia
  else .licitacionOSubasta

/-- Regla antifraccionamiento (Art. 50 / Art. 62): la suma de contratos subdivididos sobre el
    mismo objeto dentro del ejercicio fiscal no puede eludir el umbral de ínfima cuantía. -/
def existeFraccionamientoIndebido (montosSubcontratos : List Nat) : Bool :=
  let total := montosSubcontratos.foldl (· + ·) 0
  montosSubcontratos.all (fun m => m ≤ umbralInfimaCuantiaCentavosArt50.valor) &&
  decide (total > umbralInfimaCuantiaCentavosArt50.valor)

/-- Inhabilidad absoluta para contratar (Art. 75 LOSNCP). -/
def habilitadoParaContratarArt75 (incapazCivil autoridadPublicaArt75 contratistaIncumplido : Bool) : Bool :=
  !incapazCivil && !autoridadPublicaArt75 && !contratistaIncumplido

/-- Garantías y multas contractuales (fiel cumplimiento 5% = 500 bps; multa diaria >= 1x1000 = 10 bps;
    terminación unilateral cuando multas superan el 5% del valor del contrato). -/
def tasaFielCumplimientoBps : PuntosBase := ⟨500⟩
def tasaMultaDiariaMinimaBps : PuntosBase := ⟨10⟩
def plazoSubsanacionTerminacionDias : Dias := ⟨10⟩

def montoGarantiaFielCumplimiento (valorContrato : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase valorContrato.valor tasaFielCumplimientoBps⟩

def multaMinimaRetraso (montoPendiente : CentavosUSD) (diasRetraso : Dias) : CentavosUSD :=
  ⟨aplicarPuntosBase montoPendiente.valor tasaMultaDiariaMinimaBps * diasRetraso.valor⟩

def procedeTerminacionUnilateralPorMultas (valorContrato multasAcumuladas : CentavosUSD) : Bool :=
  decide (multasAcumuladas.valor > (montoGarantiaFielCumplimiento valorContrato).valor)

def evaluarTerminoSubsanacionTerminacion (diasTranscurridos : Dias) (suspendido : Bool) : EstadoPlazoProcesal :=
  evaluarPlazoProcesal diasTranscurridos ⟨0⟩ plazoSubsanacionTerminacionDias suspendido

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Título I GENERALIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Régimen aplicable a contrataciones en el extranjero, convenios multilaterales y acuerdos comerciales.", funcionesAsociadas := ["Bloque01.regimenAplicableArt2"] }
  , { unidadId := "art-3", categoria := .estandar_abierto { unidadId := "art-3", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Servicio Nacional de Contratación Pública (SERCOP)" }, resumen := "Estándar abierto en Título I GENERALIDADES.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .estandar_abierto { unidadId := "art-4", conceptoIndeterminado := "Precautelar intereses públicos y debida ejecución del contrato", motivoAbstencion := "Estándar interpretativo teleológico abierto sin umbral numérico determinista.", autoridadInterprete := "Servicio Nacional de Contratación Pública (SERCOP) y Juez Contencioso Administrativo" }, resumen := "[autoformalizado-hydrogen-auditado] Interpretación conforme principios e intereses públicos; simplificación de trámites.", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .definicion, resumen := "Definición o clasificación conceptual (Título I GENERALIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Definición del Sistema Nacional de Contratación Pública (SNCP) y sus actores.", funcionesAsociadas := [] }
  , { unidadId := "art-7", categoria := .estandar_abierto { unidadId := "art-7", conceptoIndeterminado := "Estándar cualitativo abierto de gestión o diligencia", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Servicio Nacional de Contratación Pública (SERCOP)" }, resumen := "Estándar abierto en Título II SISTEMA NACIONAL DE CONTRATACIÓN PÚBLICA > Capítulo I DEL SISTEMA Y SUS ÓRGANOS.", funcionesAsociadas := [] }
  , { unidadId := "art-8", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Objetivos prioritarios programáticos del Estado en contratación pública.", funcionesAsociadas := [] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Naturaleza autónoma del SERCOP, atribuciones rectoras y prohibición de emitir normativa secundaria.", funcionesAsociadas := ["Bloque01.competenciaSERCOPArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Integración del Directorio del SNCP (9 miembros con voto, secretario sin voto, voto dirimente).", funcionesAsociadas := ["Bloque01.composicionDirectorioArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Funciones exclusivas del Directorio del SNCP.", funcionesAsociadas := ["Bloque01.competenciaDirectorioArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Fuentes de financiamiento y afectación tecnológica de recursos del SERCOP.", funcionesAsociadas := ["Bloque01.destinoRecursosSERCOPArt12"] }
  , { unidadId := "art-13", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Control precontractual SERCOP y término máximo de 5 días para entrega gratuita de información.", funcionesAsociadas := ["Bloque01.evaluarEntregaInfoControlArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Subsistema Nacional de Control, publicación de infracciones y notificación a Fiscalía.", funcionesAsociadas := ["Bloque01.obligacionReporteControlArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Unidad antilavado del SERCOP, reportes reservados y remisión mensual a UAFE.", funcionesAsociadas := ["Bloque01.reporteAntilavadoUAFEArt15"] }
  , { unidadId := "art-16", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Observatorios ciudadanos permanentes sin conflicto de intereses ni costo PGE.", funcionesAsociadas := ["Bloque01.validarObservatorioCiudadanoArt16"] }
  , { unidadId := "art-17", categoria := .estandar_abierto { unidadId := "art-17", conceptoIndeterminado := "Estándar cualitativo abierto de gestión o diligencia", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Servicio Nacional de Contratación Pública (SERCOP)" }, resumen := "Estándar abierto en Título II SISTEMA NACIONAL DE CONTRATACIÓN PÚBLICA > Capítulo III DE LAS HERRAMIENTAS DEL.", funcionesAsociadas := [] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Publicidad del RUP y prohibición de registros adicionales o duplicidad documental.", funcionesAsociadas := ["Bloque01.prohibicionRegistroAdicionalArt18"] }
  , { unidadId := "art-19", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Inscripción RUP, término de 10 días para actualización y exención de pago a EPS/artesanos/microempresas/AFC.", funcionesAsociadas := ["Bloque01.exentoPagoRUPArt19", "Bloque01.evaluarActualizacionRUPArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Causales y plazos de suspensión en el RUP (5 años incumplido, 3 años fallido, definitiva doc. falsa).", funcionesAsociadas := ["Bloque01.evaluarSuspensionRUPArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Portal de Contratación Pública, firma electrónica, datos abiertos y admisibilidad de docs físicos en exámenes.", funcionesAsociadas := ["Bloque01.validezMedioPortalArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Formulación y publicación del Plan Anual de Contratación (PAC) hasta el 15 de enero.", funcionesAsociadas := ["Bloque01.pacEnPlazoArt22"] }
  , { unidadId := "art-23", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Estudios previos completos, informe en 15 días sobre variaciones > 15% y restricción de consultoría externa.", funcionesAsociadas := ["Bloque01.evaluarRequisitosEstudiosArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Certificación presupuestaria previa obligatoria garantizando disponibilidad presente o futura.", funcionesAsociadas := ["Bloque01.cumpleCertificacionPresupuestariaArt24"] }
  , { unidadId := "art-25", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Ofertas en compromiso de consorcio, responsabilidad solidaria y límites en invitación directa.", funcionesAsociadas := ["Bloque01.habilitadoOfertaConsorcioArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Uso obligatorio de modelos precontractuales SERCOP y prohibición de requisitos restrictivos arbitrarios.", funcionesAsociadas := ["Bloque01.validezPliegoArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Tramitación electrónica obligatoria en herramientas informáticas del SERCOP.", funcionesAsociadas := ["Bloque01.validezTramiteElectronicoArt27"] }
  , { unidadId := "art-28", categoria := .estandar_abierto { unidadId := "art-28", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Servicio Nacional de Contratación Pública (SERCOP)" }, resumen := "Estándar abierto en Título III DE LOS PROCEDIMIENTOS > Capítulo I NORMAS COMUNES A TODOS LOS PROCEDIMIENTOS DE.", funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Vigencia de ofertas según pliegos o hasta celebración del contrato.", funcionesAsociadas := ["Bloque01.ofertaVigenteArt29"] }
  , { unidadId := "art-30", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Adjudicación mediante resolución motivada al oferente con mejor valor por dinero.", funcionesAsociadas := ["Bloque01.puedeAdjudicarArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Causales taxativas de declaratoria de desierto total o parcial sin indemnización.", funcionesAsociadas := ["Bloque01.evaluarDesiertoArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Cancelación motivada del procedimiento hasta 24 horas antes de presentación de ofertas.", funcionesAsociadas := ["Bloque01.puedeCancelarProcedimientoArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Declaratoria de adjudicatario fallido, suspensión RUP por 3 años y adjudicación por prelación.", funcionesAsociadas := ["Bloque01.consecuenciaAdjudicatarioFallidoArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Obligación de conformar expediente íntegro en todas las fases de la contratación.", funcionesAsociadas := ["Bloque01.cumpleExpedienteArt34"] }
  , { unidadId := "art-35", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Orden de prelación de preferencias, verificación de oferta nacional y regla de beneficio único.", funcionesAsociadas := ["Bloque01.ordenPrelacionPreferenciaArt35", "Bloque01.aplicarMedidaPreferenciaUnicaArt35"] }
  , { unidadId := "art-35-1", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Incentivos GAD y exigencia de al menos 80% de servicios y mano de obra local, salvo justificación técnica.", funcionesAsociadas := ["Bloque01.cumplePreferenciaTerritorialGADArt35_1"] }
  , { unidadId := "art-36", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Participación local/nacional y promoción a mujeres madres solteras/divorciadas con hijos < 18 años.", funcionesAsociadas := ["Bloque01.calificaPromocionMujeresArt36"] }
  , { unidadId := "art-37", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Mano de obra joven y mínimo 80% de servicios/mano de obra local en Circunscripción Territorial Especial Amazónica.", funcionesAsociadas := ["Bloque01.cumpleCriterioAmazonicoArt37"] }
  , { unidadId := "art-38", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Régimen especial: 9 causales, ≥ 50% / > 50% participación pública y límite de 30% de subcontratación.", funcionesAsociadas := ["Bloque01.evaluarRegimenEspecialArt38"] }
  , { unidadId := "art-39", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Consultoría extranjera condicionada a inexistencia nacional tras aviso público de 8 días.", funcionesAsociadas := ["Bloque01.habilitadoConsultorExtranjeroArt39"] }
  , { unidadId := "art-40", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Título profesional de consultores individuales y exención de registro local en contratos ≤ 6 meses.", funcionesAsociadas := ["Bloque01.calificaConsultorIndividualArt40"] }
  , { unidadId := "art-41", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Requisitos de personas jurídicas consultoras, domiciliación extranjera y universidades/fundaciones.", funcionesAsociadas := ["Bloque01.calificaEmpresaConsultoraArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Umbral de consultoría: > USD 10.000 concurso público; ≤ USD 10.000 ínfima cuantía.", funcionesAsociadas := ["Bloque01.procedimientoConsultoriaArt42"] }
  , { unidadId := "art-43", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Definición del procedimiento de Catálogo Electrónico y Convenios Marco.", funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Adquisición directa por entidades contratantes desde el catálogo electrónico del Portal.", funcionesAsociadas := ["Bloque01.puedeAdquirirPorCatalogoArt44"] }
  , { unidadId := "art-45", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Obligación de proveer en condiciones de Convenio Marco o mejoradas.", funcionesAsociadas := ["Bloque01.cumpleOrdenCompraCatalogoArt45"] }
  , { unidadId := "art-46", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Consulta obligatoria de catálogo y compra externa excepcional con mejora ≥ 5% o diferencia técnica.", funcionesAsociadas := ["Bloque01.autorizaCompraFueraCatalogoArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Subasta inversa electrónica > USD 10.000 (puja a la baja o negociación única con 1 oferta).", funcionesAsociadas := ["Bloque01.evaluarSubastaInversaArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo III RÉGIMEN COMÚN > Sección IV LICITACIÓN).", funcionesAsociadas := ["seleccionarProcedimientoArt48_51"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo III RÉGIMEN COMÚN > Sección IV LICITACIÓN).", funcionesAsociadas := ["seleccionarProcedimientoArt48_51"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo III RÉGIMEN COMÚN > Sección V ÍNFIMA CUANTÍA).", funcionesAsociadas := ["seleccionarProcedimientoArt48_51"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo III RÉGIMEN COMÚN > Sección VI FERIA INCLUSIVA).", funcionesAsociadas := ["seleccionarProcedimientoArt48_51"] }
  , { unidadId := "art-52", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Primacía de reglas especiales del Capítulo IV y supletoriedad de normas comunes.", funcionesAsociadas := ["Bloque01.normaAplicableEspecialArt52"] }
  , { unidadId := "art-53", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Compras corporativas conjuntas mediante convenio interinstitucional obligatorio SERCOP.", funcionesAsociadas := ["Bloque01.procedeCompraCorporativaArt53"] }
  , { unidadId := "art-54", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Contrato integral por precio fijo (> 0,000007 * PIE), sin complementarios ni reajuste.", funcionesAsociadas := ["Bloque01.procedeContratoIntegralPrecioFijoArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Selección exclusiva mediante licitación para contratos integrales por precio fijo.", funcionesAsociadas := ["Bloque01.procedimientoSeleccionIntegralArt55"] }
  , { unidadId := "art-56", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Reglas de terminación en contrato integral por precio fijo (exclusión de imprevistos técnicos/económicos).", funcionesAsociadas := ["Bloque01.evaluarTerminacionIntegralArt56"] }
  , { unidadId := "art-57", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Modalidad Ingeniería, Procura y Construcción (IPC) con mínimo 13 meses entre recepciones.", funcionesAsociadas := ["Bloque01.evaluarContratoIPCArt57"] }
  , { unidadId := "art-58", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Declaratoria de emergencia indelegable de máxima autoridad por máximo 60 días.", funcionesAsociadas := ["Bloque01.evaluarDeclaratoriaEmergenciaArt58"] }
  , { unidadId := "art-59", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Contrataciones en emergencia con relación directa y plazo ≤ duración de la emergencia.", funcionesAsociadas := ["Bloque01.validarContratoEmergenciaArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Informe post-emergencia y notificación SERCOP a CGE en ≤ 10 días por incumplimiento de publicación.", funcionesAsociadas := ["Bloque01.evaluarControlPostEmergenciaArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Declaratoria de utilidad pública e interés social notificada en término de 3 días.", funcionesAsociadas := ["Bloque01.evaluarDeclaratoriaUtilidadPublicaArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Negociación directa en ≤ 30 días, precio ≤ avalúo + 10% y pago en ≤ 1 mes desde inscripción.", funcionesAsociadas := ["Bloque01.evaluarNegociacionInmuebleArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Juicio de expropiación con consignación del 100% del avalúo y tercería hasta 5 días hábiles antes.", funcionesAsociadas := ["Bloque01.evaluarDemandaExpropiacionArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Expropiación total obligatoria si remanente < 15% o inferior al lote mínimo municipal.", funcionesAsociadas := ["Bloque01.procedeExpropiacionTotalArt64"] }
  , { unidadId := "art-65", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Indemnización por cierre o traslado de instalaciones industriales/económicas en predio expropiado.", funcionesAsociadas := ["Bloque01.modalidadIndemnizacionArt65"] }
  , { unidadId := "art-66", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Remisión procesal al Art. 326.4.e del COGEP para otros daños por expropiación.", funcionesAsociadas := [] }
  , { unidadId := "art-67", categoria := .estandar_abierto { unidadId := "art-67", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Servicio Nacional de Contratación Pública (SERCOP)" }, resumen := "Estándar abierto en Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección IV ADQU.", funcionesAsociadas := [] }
  , { unidadId := "art-68", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Intervención de acreedores hipotecarios o arrendatarios en mutuo acuerdo o expropiación.", funcionesAsociadas := ["Bloque01.resolverTerceroEnAdquisicionArt68"] }
  , { unidadId := "art-69", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Causales y plazos de reversión de bien expropiado (2 años destino, 30 días demanda, 3 años acción).", funcionesAsociadas := ["Bloque01.evaluarReversionExpropiacionArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Dominio de inmuebles estatales registrados, transferencia al órgano rector e inmuebles en el extranjero.", funcionesAsociadas := ["Bloque01.titularidadInmuebleEstatalArt70"] }
  , { unidadId := "art-71", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Transferencia de inmuebles entre entidades públicas y venta directa GAD a arrendatarios/posesionarios.", funcionesAsociadas := ["Bloque02.regimenTransferenciaInmueblePublicoArt71"] }
  , { unidadId := "art-72", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Expropiación para proyectos APP con financiamiento privado y ocupación judicial en ≤ 15 días.", funcionesAsociadas := ["Bloque02.evaluarExpropiacionAPPArt72"] }
  , { unidadId := "art-73", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Arrendamiento de bienes estatales y preferencia local en locales en bienes de uso público.", funcionesAsociadas := ["Bloque02.modalidadArrendamientoPublicoArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Naturaleza administrativa del contrato, ausencia de autorización previa adicional y delegación.", funcionesAsociadas := ["Bloque02.naturalezaYCompetenciaSuscripcionArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título IV DE LOS CONTRATOS > Capítulo I DE LAS CAPACIDADES, INHABILIDADES O NULIDADES).", funcionesAsociadas := ["habilitadoParaContratarArt75"] }
  , { unidadId := "art-76", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Inhabilidades especiales (4° consanguinidad / 2° afinidad, autores de estudios con excepciones).", funcionesAsociadas := ["Bloque02.inhabilidadEspecialArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Terminación unilateral sin indemnización y responsabilidad solidaria por contrato prohibido.", funcionesAsociadas := ["Bloque02.consecuenciaContratoProhibidoArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Causales taxativas de nulidad contractual y demanda obligatoria del Procurador General.", funcionesAsociadas := ["Bloque02.causalNulidadContratoArt78"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Requisitos esenciales de validez de los contratos administrativos adicionales al Código Civil.", funcionesAsociadas := ["Bloque02.cumpleRequisitosContratoArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Formalización y suscripción contractual en ≤ 15 días; prohibición de ejecución previa.", funcionesAsociadas := ["Bloque02.evaluarFormalizacionContratoArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Administrador del contrato, primacía en pago y pronunciamiento en ≤ 10 días.", funcionesAsociadas := ["Bloque02.evaluarGestionAdministradorArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Seis cláusulas contractuales obligatorias e ilegalidad de multas posteriores a terminación unilateral.", funcionesAsociadas := ["Bloque02.verificarClausulasObligatoriasArt82"] }
  , { unidadId := "art-83", categoria := .estandar_abierto { unidadId := "art-83", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Servicio Nacional de Contratación Pública (SERCOP)" }, resumen := "Estándar abierto en Título IV DE LOS CONTRATOS > Capítulo II DE LOS REQUISITOS Y FORMA DE LOS CONTRATOS.", funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Clases de garantías admisibles, cobro inmediato y sanción de 2 años por reincidencia.", funcionesAsociadas := ["Bloque02.evaluarGarantiaAdmisibleArt84"] }
  , { unidadId := "art-85", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Garantía de fiel cumplimiento (5%; +20% sobre baja ≥ 10%; exenta < 0,000002 * PIE).", funcionesAsociadas := ["Bloque02.calcularGarantiaFielCumplimientoArt85"] }
  , { unidadId := "art-86", categoria := .estandar_abierto { unidadId := "art-86", conceptoIndeterminado := "Estándar cualitativo abierto de gestión o diligencia", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Servicio Nacional de Contratación Pública (SERCOP)" }, resumen := "Estándar abierto en Título IV DE LOS CONTRATOS > Capítulo III DE LAS GARANTÍAS.", funcionesAsociadas := [] }
  , { unidadId := "art-87", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Garantía técnica de fabricante/distribuidor o garantía ordinaria equivalente y vigencia tecnológica.", funcionesAsociadas := ["Bloque02.evaluarGarantiaTecnicaArt87"] }
  , { unidadId := "art-88", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Principios rectores interpretativos para ejecución de pólizas de seguros.", funcionesAsociadas := [] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Reglas de vigencia y devolución de garantías de anticipo, fiel cumplimiento y técnica.", funcionesAsociadas := ["Bloque02.estadoVigenciaGarantiaArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibición absoluta de cesión de derechos y obligaciones emanados del contrato.", funcionesAsociadas := ["Bloque02.prohibidaCesionContratoArt90"] }
  , { unidadId := "art-91", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Subcontratación parcial hasta 30% con inscritos RUP; exclusión de provisión de insumos.", funcionesAsociadas := ["Bloque02.validarSubcontratacionArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Administrador obligatorio en todo contrato y fiscalizador exclusivo en contratos de obra.", funcionesAsociadas := ["Bloque02.designacionSupervisionContratoArt92"] }
  , { unidadId := "art-93", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Recepción única o provisional/definitiva y recepción presunta tras 10 días sin suscripción.", funcionesAsociadas := ["Bloque02.evaluarRecepcionContratoArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Liquidación económico-contable del contrato como parte de la recepción definitiva.", funcionesAsociadas := ["Bloque02.calcularLiquidacionContratoArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Extinción absoluta de obligaciones contractuales solo con liquidación y pago efectivo.", funcionesAsociadas := ["Bloque02.contratoExtinguidoArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Procedencia de reajuste de precios en precios unitarios y en toda modalidad de consultoría.", funcionesAsociadas := ["Bloque02.aplicaSistemaReajusteArt96"] }
  , { unidadId := "art-97", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Índices INEC (10 días publicación / 5 días calificación) y prohibición de reajuste en plazo < 60 días.", funcionesAsociadas := ["Bloque02.evaluarReajustePreciosArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Inaplicabilidad del Capítulo VII de reajuste de precios a contratos integrales por precio fijo.", funcionesAsociadas := ["Bloque02.excluidoReajustePrecioFijoArt98"] }
  , { unidadId := "art-99", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Contratos complementarios de obra o servicio; prohibidos en bienes, precio fijo e IPC.", funcionesAsociadas := ["Bloque02.procedeContratoComplementarioArt99"] }
  , { unidadId := "art-100", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Creación de nuevos rubros mediante contratos complementarios a precio referencial o mutuo acuerdo.", funcionesAsociadas := ["Bloque02.valorRubroNuevoArt100"] }
  , { unidadId := "art-101", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Límites porcentuales de complementarios (8% / 15% / 35% excepcional con informe CGE en 30 días).", funcionesAsociadas := ["Bloque02.evaluarLimitesComplementariosArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Pago directo de diferencias en cantidades de obra sin complementario hasta 5%.", funcionesAsociadas := ["Bloque02.procedeDiferenciaCantidadesDirectaArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Órdenes de trabajo para rubros nuevos hasta 2% del valor del contrato principal.", funcionesAsociadas := ["Bloque02.procedeOrdenTrabajoArt103"] }
  , { unidadId := "art-104", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Certificación previa de recursos para complementarios, salvo diferencia sin erogación adicional.", funcionesAsociadas := ["Bloque02.requiereCertificacionComplementarioArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Inaplicabilidad de contratos complementarios a contratos integrales por precio fijo.", funcionesAsociadas := ["Bloque02.excluidoComplementariosPrecioFijoArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Causales de terminación contractual e informe SERCOP en 10 días por disolución jurídica.", funcionesAsociadas := ["Bloque02.evaluarTerminacionContratoArt106"] }
  , { unidadId := "art-107", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Terminación por mutuo acuerdo y recontratación directa del saldo en ≤ 2 meses.", funcionesAsociadas := ["Bloque02.evaluarMutuoAcuerdoArt107"] }
  , { unidadId := "art-108", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Terminación unilateral (8 causales, suspensión > 60 días, devolución anticipo en 30 días).", funcionesAsociadas := ["Bloque02.evaluarCausalTerminacionUnilateralArt108"] }
  , { unidadId := "art-109", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Trámite de terminación unilateral (10 días notificación, 1 mes resolución, 10 días pago).", funcionesAsociadas := ["Bloque02.evaluarTramiteTerminacionUnilateralArt109"] }
  , { unidadId := "art-110", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Resolución demandable por contratista (mora/suspensión > 60 días) y bloqueo unilateral.", funcionesAsociadas := ["Bloque02.procedeResolucionContratistaArt110"] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Remisión al SERCOP para suspensión RUP por 5 años (incumplido) y 3 años (fallido).", funcionesAsociadas := ["Bloque02.plazoSuspensionRegistroArt111"] }
  , { unidadId := "art-112", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Responsabilidad solidaria de consorcios y destitución por aceptar dádivas o viajes.", funcionesAsociadas := ["Bloque02.evaluarResponsabilidadYProhibicionDadivasArt112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prescripción consultores en 5 años y sanción por variación imputable a estudios > 35%.", funcionesAsociadas := ["Bloque02.evaluarResponsabilidadConsultorArt113"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo máximo de pago 2 meses; destitución y multa de 10 SBU a 10% por retardo indebido.", funcionesAsociadas := ["Bloque02.evaluarRetardoPagoServidorArt114"] }
  , { unidadId := "art-115", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Reclamo SERCOP: 3 días preclusión, 7 días notificación/descargo, 15 días resolución.", funcionesAsociadas := ["Bloque02.evaluarReclamoSERCOPArt115"] }
  , { unidadId := "art-116", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Remisión del recurso de apelación al Código Orgánico Administrativo.", funcionesAsociadas := [] }
  , { unidadId := "art-117", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Mediación, arbitraje en derecho y juntas de resolución de disputas en obras.", funcionesAsociadas := ["Bloque02.mecanismoAlternativoControversiaArt117"] }
  , { unidadId := "art-118", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Competencia de los TDCA y pronunciamiento plenario e integral sobre el contrato.", funcionesAsociadas := ["Bloque02.competenciaContenciosoContratacionArt118"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Tipificación de 4 infracciones sancionables a proveedores (info falsa aún culposa).", funcionesAsociadas := ["Bloque02.tipificarInfraccionProveedorArt119"] }
  , { unidadId := "art-120", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Suspensión RUP de 60–180 días y 181–360 días por reincidencia dentro de 3 años.", funcionesAsociadas := ["Bloque02.rangoSuspensionInfraccionArt120"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Trámite sancionador SERCOP: 10 días para descargo y 10 días para resolución motivada.", funcionesAsociadas := ["Bloque02.evaluarTramiteSancionadorArt121"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Competencia de la Contraloría General del Estado para auditar toda infracción.", funcionesAsociadas := ["Bloque02.controlCGEInfraccionesDGP1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Prohibición de intermediarios salvo asesores de seguros registrados sin erogación pública.", funcionesAsociadas := ["Bloque02.permitidaIntermediacionDGP2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibición de subdivisión de contratos en cuantías menores y remoción por perjuicio fiscal.", funcionesAsociadas := ["Bloque02.sancionSubdivisionDGP3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Exclusión de los contratos de permuta del ámbito de la LOSNCP.", funcionesAsociadas := ["Bloque02.regimenPermutaDGP4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Publicación obligatoria de convenios de pago en término máximo de 10 días.", funcionesAsociadas := ["Bloque02.plazoPublicacionConvenioPagoDGP5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Origen lícito de recursos y nómina de socios hasta beneficiario final persona natural.", funcionesAsociadas := ["Bloque02.cumpleTransparenciaSocietariaDGP6"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Acción pública para denunciar actos de corrupción en contratación pública.", funcionesAsociadas := ["Bloque02.habilitadaAccionPublicaDGP7"] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Entrega obligatoria de información de pagos y flujos financieros a órganos de control.", funcionesAsociadas := ["Bloque02.deberEntregaInfoFinancieraDGP8"] }
  , { unidadId := "disposicion-general-novena", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Mandato institucional del SERCOP para publicar estadísticas y herramientas interoperables.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Criterios de contratación de servicios jurídicos internacionales por la PGE.", funcionesAsociadas := ["Bloque02.cumpleContratacionJuridicaIntDGP10"] }
  , { unidadId := "disposicion-general-decima-primera", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Impresión de especies valoradas con el Instituto Geográfico Militar.", funcionesAsociadas := ["Bloque02.procedeImpresionIGMDGP11"] }
  , { unidadId := "disposicion-general-decima-segunda", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Mandato institucional al SERCOP para obtener certificaciones internacionales de seguridad.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-novena-contribucion-mejoras", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Contribución especial de mejoras (1 mes GAD, 3 días notificación, tope 50%, pago 10 años).", funcionesAsociadas := ["Bloque02.evaluarContribucionMejorasDGP9"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Régimen transitorio tempus regit actum para procesos y reclamos en curso.", funcionesAsociadas := ["Bloque02.normativaAplicableTransitoriaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Revisión de Catálogo Electrónico en ≤ 240 días y descargo en 10 días.", funcionesAsociadas := ["Bloque02.evaluarRevisionCatalogoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 45 días para expedición del nuevo Reglamento General.", funcionesAsociadas := ["Bloque02.plazoReglamentoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Adecuación tecnológica del Portal por SERCOP en término de 240 días.", funcionesAsociadas := ["Bloque02.plazoAdecuacionPortalDT4"] }
  ]

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_losncp_catalogo_prevalece_sobre_umbral :
    ∀ (loc : Bool) (p : CentavosUSD),
      seleccionarProcedimientoArt48_51 true loc p = .catalogoElectronico := by
  intro loc p; rfl

theorem thm_losncp_inhabilidad_bloquea_contratacion :
    ∀ (a b : Bool),
      habilitadoParaContratarArt75 true a b = false ∧
      habilitadoParaContratarArt75 a true b = false ∧
      habilitadoParaContratarArt75 a b true = false := by
  intro a b
  cases a <;> cases b <;> decide

theorem thm_losncp_fraccionamiento_dos_mitades_detectado :
    existeFraccionamientoIndebido [600000, 600000] = true ∧
    existeFraccionamientoIndebido [500000, 500000] = false := by
  decide

theorem thm_losncp_fiel_cumplimiento_monotono :
    ∀ (c1 c2 : CentavosUSD),
      c1.valor ≤ c2.valor →
      (montoGarantiaFielCumplimiento c1).valor ≤ (montoGarantiaFielCumplimiento c2).valor := by
  intro c1 c2 h
  unfold montoGarantiaFielCumplimiento
  exact aplicarPuntosBase_monotono c1.valor c2.valor tasaFielCumplimientoBps h

theorem thm_losncp_multa_monotona_dias :
    ∀ (m : CentavosUSD) (d1 d2 : Dias),
      d1.valor ≤ d2.valor → (multaMinimaRetraso m d1).valor ≤ (multaMinimaRetraso m d2).valor := by
  intro m d1 d2 h
  unfold multaMinimaRetraso
  exact Nat.mul_le_mul_left _ h

example :
    seleccionarProcedimientoArt48_51 false false ⟨1000000⟩ = .infimaCuantia ∧
    seleccionarProcedimientoArt48_51 false false ⟨1000001⟩ = .licitacionOSubasta ∧
    seleccionarProcedimientoArt48_51 false true ⟨2000000⟩ = .feriaInclusiva ∧
    existeFraccionamientoIndebido [500000, 500001] = true ∧
    existeFraccionamientoIndebido [500000, 500000] = false ∧
    existeFraccionamientoIndebido [1000000] = false ∧
    montoGarantiaFielCumplimiento ⟨10000000⟩ = ⟨500000⟩ ∧
    multaMinimaRetraso ⟨1000000⟩ ⟨3⟩ = ⟨3000⟩ ∧
    procedeTerminacionUnilateralPorMultas ⟨10000000⟩ ⟨500000⟩ = false ∧
    procedeTerminacionUnilateralPorMultas ⟨10000000⟩ ⟨500001⟩ = true ∧
    evaluarTerminoSubsanacionTerminacion ⟨10⟩ false = .enTermino ∧
    evaluarTerminoSubsanacionTerminacion ⟨11⟩ false = .vencidoExtemporaneo ∧
    habilitadoParaContratarArt75 false false false = true := by
  decide


theorem thm_cero_pendiente_granular :
    clasificacion.all (fun e => match e.categoria with | .pendiente_granular => false | _ => true) = true := by
  decide

theorem thm_bloques_granulares_tier_auditado :
    Bloque01.tierFormalizacion = .autoformalizadoHydrogenAuditado ∧
    Bloque02.tierFormalizacion = .autoformalizadoHydrogenAuditado := by
  decide

end LeyesEc.Fase7B.NivelA.LOSNCP
