import LeyesEc.Fase7B.Comun
import LeyesEc.Fase7B.NivelA.LOEP.Bloque01

/-!
# LeyesEc.Fase7B.NivelA.LOEP

Formalización artesanal profunda de la LOEP: creación tipada por nivel (Art. 5), talento humano y exclusión de contratación colectiva para no-obreros (Arts. 18 y 26), giro específico SERCOP (Art. 34) y barrera constitucional de Peldaño 425.

- Norma: **Ley Orgánica de Empresas Públicas (LOEP)** (`ley-organica-de-empresas-publicas`, `85/85` unidades)
- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `artesanal-neon` (formalización artesanal profunda en Lean 4.36.0 puro,
  0 pruebas pendientes, 0 postulados externos, 0 evaluación nativa externa, `0` constantes muertas, mutaciones `x-1/x/x+1`).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7B.NivelA.LOEP

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-organica-de-empresas-publicas"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .artesanalNeon

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 85
  , fechaVigenciaDesde := 20091016
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "art-63", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-final-primera", "disposicion-final-segunda", "disposicion-final-tercera" ]

/-- Art. 5 LOEP: actos constitutivos válidos por nivel creador de una Empresa Pública. -/
inductive NivelCreadorEP where
  | funcionEjecutiva
  | gobiernoAutonomoDescentralizado
  | universidadPublica
  deriving DecidableEq, Repr, BEq

inductive InstrumentoCreacionEP where
  | decretoEjecutivo
  | actoNormativoGAD
  | escrituraPublicaUniversitaria
  | resolucionAdministrativaSimple
  deriving DecidableEq, Repr, BEq

def creacionEPValidaArt5 (nivel : NivelCreadorEP) (inst : InstrumentoCreacionEP) : Bool :=
  match nivel, inst with
  | .funcionEjecutiva, .decretoEjecutivo => true
  | .gobiernoAutonomoDescentralizado, .actoNormativoGAD => true
  | .universidadPublica, .escrituraPublicaUniversitaria => true
  | _, _ => false

/-- Arts. 18 y 26 LOEP: clasificación del talento humano y exclusión de contratación colectiva
    para quienes no tienen calidad de obreros. -/
inductive CategoriaTalentoHumanoLOEP where
  | libreDesignacionYRemocion
  | servidorPublicoCarreraEP
  | obreroCodigoTrabajo
  deriving DecidableEq, Repr, BEq

def habilitadoContratacionColectivaArt26 (cat : CategoriaTalentoHumanoLOEP) : Bool :=
  match cat with
  | .obreroCodigoTrabajo => true
  | _ => false

/-- Art. 315 CRE + Art. 4 LOEP: las Empresas Públicas carecen absolutamente de potestad
    legislativa (Peldaños 3–4), reglamentaria general (Peldaño 6) y tributaria (ordenanzas/leyes);
    solo pueden emitir resoluciones internas o actos administrativos (Peldaños 8–9). -/
def empresaPublicaPuedeEmitirPeldano (p : Peldano425) : Bool :=
  match p with
  | .acuerdoResolucion => true
  | .actoDecisionPoderPublico => true
  | _ => false

/-- Art. 34 LOEP: régimen de contratación (giro específico del negocio vs LOSNCP). -/
def aplicaRegimenGiroEspecificoArt34 (determinadoPorSERCOP esGiroEspecifico : Bool) : Bool :=
  determinadoPorSERCOP && esGiroEspecifico

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Título I DEL ÁMBITO, OBJETIVOS Y PRINCIPIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Objetivos programáticos generales de la Ley.", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Principios programáticos generales de las empresas públicas.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Definición de empresa pública, subsidiaria, filial y agencias/unidades de negocio.", funcionesAsociadas := ["Bloque01.EstructuraEmpresarialPublicaArt4", "Bloque01.tienePersoneriaJuridicaPropiaArt4"] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título II DE LA DEFINICIÓN Y CONSTITUCIÓN DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := ["creacionEPValidaArt5"] }
  , { unidadId := "art-6", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Definición de los órganos de dirección y administración (Directorio y Gerencia General).", funcionesAsociadas := ["Bloque01.OrganoDireccionEPArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Integración del Directorio (3 miembros en Función Ejecutiva y máximo 5 en GAD).", funcionesAsociadas := ["Bloque01.miembrosDirectorioEjecutivoArt7", "Bloque01.maxMiembrosDirectorioGADArt7", "Bloque01.integracionDirectorioValidaArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Titularidad de la Presidencia del Directorio según nivel creador.", funcionesAsociadas := ["Bloque01.presidenciaDirectorioValidaArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Atribuciones del Directorio y umbrales frente a la Gerencia General.", funcionesAsociadas := ["Bloque01.competenciaDirectorioArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Requisitos, dedicación exclusiva y designación del Gerente General.", funcionesAsociadas := ["Bloque01.gerenteGeneralElegibleArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Deberes del Gerente General, informe trimestral (3 meses) y límite reglamentario.", funcionesAsociadas := ["Bloque01.periodicidadInformeGerenciaMesesArt11", "Bloque01.gestionGerenteGeneralValidaArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Régimen de subrogación temporal y definitiva del Gerente General.", funcionesAsociadas := ["Bloque01.designacionSubroganteValidaArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Atribuciones de gerentes de filiales/subsidiarias y remoción sin indemnización.", funcionesAsociadas := ["Bloque01.indemnizacionRemocionGerenteFilialValidaArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Inhabilidades (4to consanguinidad, 2do afinidad) y cesación sin indemnización.", funcionesAsociadas := ["Bloque01.maxGradoConsanguinidadInhabilArt14", "Bloque01.maxGradoAfinidadInhabilArt14", "Bloque01.incurreEnInhabilidadDirectivaArt14", "Bloque01.cesacionPorInhabilidadValidaArt14"] }
  , { unidadId := "art-15", categoria := .estandar_abierto { unidadId := "art-15", conceptoIndeterminado := "Compatibilidad entre el interés de la empresa y el del Estado y manifiesta rentabilidad social", motivoAbstencion := "Estándar valorativo cualitativo sobre rentabilidad social no cuantificada.", autoridadInterprete := "Directorio de la Empresa Pública y Contraloría General del Estado" }, resumen := "[autoformalizado-hydrogen-auditado] Estándar abierto de compatibilidad e interés social de administradores.", funcionesAsociadas := [] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Atribución de administración del talento humano al Gerente General o delegado.", funcionesAsociadas := ["Bloque01.administraTalentoHumanoArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Cuota mínima del 4 % de discapacidad y reglas de cambio administrativo cantonal.", funcionesAsociadas := ["Bloque01.cuotaMinimaDiscapacidadBpsArt17", "Bloque01.cumpleCuotaDiscapacidadArt17", "Bloque01.cambioAdministrativoValidoArt17"] }
  , { unidadId := "art-18", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Clasificación del talento humano en libre designación, carrera y obreros.", funcionesAsociadas := ["Bloque01.ClasificacionTalentoHumanoArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Correspondencia de modalidades de vinculación laboral y administrativa.", funcionesAsociadas := ["Bloque01.vinculacionValidaArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Principios de talento humano y requisito de ingresos propios para remuneración variable.", funcionesAsociadas := ["Bloque01.remuneracionVariableValidaArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Cálculo de diferencia remunerativa en subrogación o encargo.", funcionesAsociadas := ["Bloque01.diferenciaSubrogacionArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibición de aportes a fondos de cesantía o jubilación distintos al IESS.", funcionesAsociadas := ["Bloque01.aporteFondoPrevisionalPermitidoArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Tope de retiro voluntario: hasta 7 SBU por año y máximo 210 SBU.", funcionesAsociadas := ["Bloque01.maxSBUAnualRetiroVoluntarioArt23", "Bloque01.topeMaximoSBURetiroVoluntarioArt23", "Bloque01.topeRetiroVoluntarioSBUArt23", "Bloque01.pagoRetiroVoluntarioEnTopeArt23"] }
  , { unidadId := "art-24", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Derecho a la huelga con restricción del Art. 326.15 CRE en servicios esenciales.", funcionesAsociadas := ["Bloque01.huelgaPermitidaArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibición absoluta de reparto de utilidades o excedentes al talento humano.", funcionesAsociadas := ["Bloque01.repartoUtilidadesEPPermitidoArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título IV DE LA GESTIÓN DEL TALENTO HUMANO DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := ["habilitadoContratacionColectivaArt26"] }
  , { unidadId := "art-27", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Remisión procedimental al Código del Trabajo para contratos colectivos.", funcionesAsociadas := [] }
  , { unidadId := "art-28", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Remisión normativa al Título V del Código del Trabajo para asociaciones de obreros.", funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Remisión procesal al Código del Trabajo sobre competencia y prescripción.", funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Restricciones sobre incrementos salariales, bonos, gratuidades y sucesión de cargos.", funcionesAsociadas := ["Bloque01.estipulacionLaboralPermitidaArt30"] }
  , { unidadId := "art-31", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Prohibiciones disciplinarias, nepotismo 4to/2do grado y excepción de fuerza mayor.", funcionesAsociadas := ["Bloque01.maxGradoConsanguinidadProhibArt31", "Bloque01.maxGradoAfinidadProhibArt31", "Bloque01.incurreProhibicionDisciplinariaArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Competencia de autoridades y jueces del trabajo para servidores de carrera y obreros.", funcionesAsociadas := ["Bloque01.competenciaJuecesTrabajoArt32"] }
  , { unidadId := "art-33", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Regla de supletoriedad del Código del Trabajo en contratación individual.", funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título V DEL SISTEMA DE CONTRATACIÓN EN LAS EMPRESAS PÚBLICAS > Capítulo I DE LAS DISPOSIC).", funcionesAsociadas := ["aplicaRegimenGiroEspecificoArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Capacidad asociativa, mayoría accionaria >50 % en economía mixta y concurso público.", funcionesAsociadas := ["Bloque01.umbralMayoriaAccionariaBpsArt35", "Bloque01.asociacionEPValidaArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Alianzas internacionales con empresas estatales extranjeras y autorización del Directorio.", funcionesAsociadas := ["Bloque01.asociacionInternacionalEPValidaArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Régimen de emprendimientos asociativos y prohibición de utilidades en economía mixta.", funcionesAsociadas := ["Bloque01.repartoUtilidadesMixtaPermitidoArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Patrimonio empresarial y carácter público de operaciones vía Banco Central.", funcionesAsociadas := ["Bloque01.operacionBCEEsPublicaArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Reglas de inversión, reinversión y destino de excedentes al PGE o GAD.", funcionesAsociadas := ["Bloque01.destinoExcedenteNoReinvertidoArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Subvenciones y subsidios estatales temporales para rentabilidad social.", funcionesAsociadas := ["Bloque01.subsidioEstatalEPValidoArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Régimen tributario público y exención de regalías por ocupación de espacio público.", funcionesAsociadas := ["Bloque01.regimenTributarioYExencionEPValidoArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Formas de financiamiento y certificados de contenido crediticio en mercado de valores.", funcionesAsociadas := ["Bloque01.financiamientoEPValidoArt42"] }
  , { unidadId := "art-43", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Remisión pura al numeral 6 del artículo 34 sobre garantía soberana.", funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .estandar_abierto { unidadId := "art-44", conceptoIndeterminado := "Niveles de endeudamiento acordes a la capacidad real de pago", motivoAbstencion := "Depende de políticas del Comité de Deuda Pública y evaluación macroeconómica de capacidad de pago.", autoridadInterprete := "Comité de Deuda Pública y Ministerio de Economía y Finanzas" }, resumen := "[autoformalizado-hydrogen-auditado] Estándar abierto sobre límites de endeudamiento acorde a capacidad real de pago.", funcionesAsociadas := [] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Divulgación web obligatoria y comparativo de los 2 últimos ejercicios fiscales.", funcionesAsociadas := ["Bloque01.ejerciciosComparativosWebAniosArt45", "Bloque01.divulgacionWebEPValidaArt45"] }
  , { unidadId := "art-46", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Protección de información comercial, tecnológica y estratégica sensible.", funcionesAsociadas := ["Bloque01.proteccionInfoEstrategicaEPArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Control CGE, auditoría interna/externa acreditada y límite frente a actos de gestión.", funcionesAsociadas := ["Bloque01.auditoriaEPValidaArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Fusión por unión o absorción e informe previo favorable de planificación.", funcionesAsociadas := ["Bloque01.fusionEPValidaArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Competencia y requisito previo de recomendación para escisión de EP.", funcionesAsociadas := ["Bloque01.escisionEPValidaArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Requisitos patrimoniales y estructurales de la recomendación de escisión.", funcionesAsociadas := ["Bloque01.recomendacionEscisionCompletaArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Liquidación dispuesta en el mismo decreto o resolución aprobatoria de escisión.", funcionesAsociadas := ["Bloque01.liquidacionPorEscisionValidaArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Posibilidad de escisión durante el proceso de liquidación.", funcionesAsociadas := ["Bloque01.escisionEnLiquidacionPermitidaArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Responsabilidad solidaria de EPs escindidas por obligaciones preexistentes.", funcionesAsociadas := ["Bloque01.responsabilidadSolidariaEscisionAplicaArt53"] }
  , { unidadId := "art-54", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Remisión supletoria a la Ley de Compañías para fusión y escisión.", funcionesAsociadas := [] }
  , { unidadId := "art-55", categoria := .estandar_abierto { unidadId := "art-55", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Directorio de la Empresa Pública, EMCO/ente rector y Contraloría General del Estado" }, resumen := "Estándar abierto en Título XI DE LA LIQUIDACIÓN DE EMPRESAS PÚBLICAS.", funcionesAsociadas := [] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Simetría formal para extinción y liquidación de una empresa pública.", funcionesAsociadas := ["Bloque01.extincionEPValidaArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibición de nuevas operaciones durante la liquidación y facultades limitadas.", funcionesAsociadas := ["Bloque01.actuacionEnLiquidacionValidaArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Designación e inhabilidades del liquidador de la empresa pública.", funcionesAsociadas := ["Bloque01.liquidadorElegibleArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Atribuciones del liquidador y exigencia de firma registrada en bancos.", funcionesAsociadas := ["Bloque01.giroChequeLiquidacionValidoArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Responsabilidad personal y solidaria del liquidador por fraude, negligencia o abuso.", funcionesAsociadas := ["Bloque01.responsabilidadYSustitucionLiquidadorArt60"] }
  , { unidadId := "art-61", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Causales taxativas de terminación de funciones del liquidador.", funcionesAsociadas := ["Bloque01.CausalFinLiquidadorArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Sustitución motivada del liquidador por el Directorio sin indemnización.", funcionesAsociadas := ["Bloque01.sustitucionLiquidadorValidaArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Destino del remanente de activos liquidados al rector o GAD creador.", funcionesAsociadas := ["Bloque01.destinoRemanenteLiquidacionValidoArt63"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Naturaleza administrativa exclusiva de contratos de obra pública e infraestructura.", funcionesAsociadas := ["Bloque01.naturalezaAdministrativaActoDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Lineamiento programático sobre Sistema Nacional de Innovación.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Cláusula general programática de protección y manejo ambiental.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Jurisdicción coactiva y retención obligatoria por glosas confirmadas de CGE.", funcionesAsociadas := ["Bloque01.montoRetencionGlosaCGE_DG4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Exclusión de contabilidad gubernamental, CUT y ESIGEF para EPs.", funcionesAsociadas := ["Bloque01.exentaContabilidadGubernamentalYESIGEF_DG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Valor probatorio equivalente de archivos microfilmados u ópticos certificados.", funcionesAsociadas := ["Bloque01.archivoOpticoEquivalenteOriginalDG6"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Fomento de software libre salvo núcleo del negocio o incompatibilidad.", funcionesAsociadas := ["Bloque01.softwarePropietarioPermitidoDG7"] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Uso gratuito de infraestructura pública para servicios públicos con coordinación.", funcionesAsociadas := ["Bloque01.usoGratuitoInfraestructuraValidoDG8"] }
  , { unidadId := "disposicion-general-novena", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Declaración general del derecho de petición de usuarios y consumidores.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 180 días para adecuación de EPs existentes y excepción AGD.", funcionesAsociadas := ["Bloque01.plazoAdecuacionEmpresasExistentesDiasDT1", "Bloque01.empresaExistenteEnPlazoAdecuacionDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazos transitorios de sociedades anónimas estatales (30d, 90d, 180d, 360d).", funcionesAsociadas := ["Bloque01.plazoDisolucionSAUnicoAccionistaDiasDT2", "Bloque01.plazoFormalizacionTitulosHabilitantesDiasDT2", "Bloque01.plazoCompraAccionesElectricasDiasDT2", "Bloque01.plazoPagoAccionistasPrivadosDiasDT2", "Bloque01.transicionSociedadesEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazos transitorios para empresas de FFAA (90d/180d) y Policía Nacional (60d).", funcionesAsociadas := ["Bloque01.plazoComiteDefensaDiasDT3", "Bloque01.plazoRecomendacionDefensaDiasDT3", "Bloque01.plazoDeterminacionPoliciaDiasDT3", "Bloque01.transicionFFAAYPoliciaEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Regla de transición del talento humano del Fondo de Solidaridad.", funcionesAsociadas := ["Bloque01.traspasoPersonalFondoSolidaridadDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Extinción y liquidación orgánica del Fondo de Solidaridad.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Subrogación de proyectos Mandato 9 en sectores eléctrico y telecomunicaciones.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Transferencia patrimonial específica de EMETEL S.A. en liquidación.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Financiamiento y transferencia de infraestructura del FERUM.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Publicación de catastro de empresas públicas por SENPLADES.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazos transitorios tributarios: catastro 90d, ESIGEF 120d y devolución IVA 30d.", funcionesAsociadas := ["Bloque01.plazoCatastroSRIDiasDT10", "Bloque01.plazoAdaptacionESIGEFDiasDT10", "Bloque01.plazoAtencionDevolucionIVADiasDT10", "Bloque01.cumplimientoTransitoriaTributariaDT10"] }
  , { unidadId := "disposicion-final-primera", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones finales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-segunda", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones finales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-tercera", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones finales).", funcionesAsociadas := [] }
  ]

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_loep_resolucion_simple_nunca_crea_ep :
    ∀ (n : NivelCreadorEP), creacionEPValidaArt5 n .resolucionAdministrativaSimple = false := by
  intro n; cases n <;> rfl

theorem thm_loep_ep_nunca_crea_ley_ni_ordenanza :
    empresaPublicaPuedeEmitirPeldano .leyOrganica = false ∧
    empresaPublicaPuedeEmitirPeldano .leyOrdinaria = false ∧
    empresaPublicaPuedeEmitirPeldano .decretoReglamento = false ∧
    empresaPublicaPuedeEmitirPeldano .ordenanza = false := by
  decide

theorem thm_loep_solo_obreros_contratacion_colectiva :
    ∀ (c : CategoriaTalentoHumanoLOEP),
      habilitadoContratacionColectivaArt26 c = true → c = .obreroCodigoTrabajo := by
  intro c h
  cases c <;> first | rfl | exact False.elim (Bool.false_ne_true h)

theorem thm_loep_giro_especifico_exige_sercop :
    ∀ (g : Bool), aplicaRegimenGiroEspecificoArt34 false g = false := by
  intro g; rfl

example :
    creacionEPValidaArt5 .funcionEjecutiva .decretoEjecutivo = true ∧
    creacionEPValidaArt5 .gobiernoAutonomoDescentralizado .actoNormativoGAD = true ∧
    creacionEPValidaArt5 .universidadPublica .escrituraPublicaUniversitaria = true ∧
    creacionEPValidaArt5 .funcionEjecutiva .actoNormativoGAD = false ∧
    habilitadoContratacionColectivaArt26 .obreroCodigoTrabajo = true ∧
    habilitadoContratacionColectivaArt26 .servidorPublicoCarreraEP = false ∧
    empresaPublicaPuedeEmitirPeldano .acuerdoResolucion = true ∧
    empresaPublicaPuedeEmitirPeldano .actoDecisionPoderPublico = true ∧
    aplicaRegimenGiroEspecificoArt34 true true = true := by
  decide


theorem thm_cero_pendiente_granular :
    clasificacion.all (fun e => match e.categoria with | .pendiente_granular => false | _ => true) = true := by
  decide

theorem thm_bloques_granulares_tier_auditado :
    Bloque01.tierFormalizacion = .autoformalizadoHydrogenAuditado := by
  decide

end LeyesEc.Fase7B.NivelA.LOEP
