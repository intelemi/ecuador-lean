import LeyesEc.Fase7B.Comun
import LeyesEc.Fase7B.NivelA.LOPDP.Bloque01

/-!
# LeyesEc.Fase7B.NivelA.LOPDP

Formalización artesanal profunda de la LOPDP: autómata ARCO+ 15d (Arts. 13–15), prohibición de decisiones puramente automatizadas sin base legal (Art. 20), notificación de brechas 5d SPDP / 3d titular (Arts. 43 y 46), y bandas sancionatorias 0.1%–0.7% / 0.7%–1.0% y 1–20 SBU (Arts. 71–72).

- Norma: **Ley Orgánica de Protección de Datos Personales (LOPDP)** (`ley-organica-de-proteccion-de-datos-personales`, `99/99` unidades)
- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `artesanal-neon` (formalización artesanal profunda en Lean 4.36.0 puro,
  0 pruebas pendientes, 0 postulados externos, 0 evaluación nativa externa, `0` constantes muertas, mutaciones `x-1/x/x+1`).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7B.NivelA.LOPDP

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-organica-de-proteccion-de-datos-personales"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .artesanalNeon

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 99
  , fechaVigenciaDesde := 20210526
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70", "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera", "disposicion-derogatoria-cuarta", "disposicion-final-unica" ]

/-- Arts. 13–15 LOPDP: plazo máximo de `15` días para atender solicitudes de derechos ARCO+
    (acceso, rectificación, eliminación, oposición). -/
def plazoAtencionARCO_DiasArt13_15 : Dias := ⟨15⟩

def evaluarSolicitudARCO_Art13_15 (diasTranscurridos : Dias) (titularAcreditado suspendido : Bool) :
    EstadoPlazoProcesal :=
  if !titularAcreditado then .vencidoExtemporaneo
  else evaluarPlazoProcesal diasTranscurridos ⟨0⟩ plazoAtencionARCO_DiasArt13_15 suspendido

/-- Arts. 43 y 46 LOPDP: notificación de brecha de seguridad a la SPDP en término máximo de `5` días
    y al titular en término máximo de `3` días cuando existe riesgo a derechos fundamentales. -/
def plazoNotifBrechaAutoridadDiasArt43 : Dias := ⟨5⟩
def plazoNotifBrechaTitularDiasArt46 : Dias := ⟨3⟩

def notificacionBrechaOportunaArt43_46 (diasAutoridad diasTitular : Dias) (riesgoDerechosTitular : Bool) : Bool :=
  decide (diasAutoridad.valor ≤ plazoNotifBrechaAutoridadDiasArt43.valor) &&
  (!riesgoDerechosTitular || decide (diasTitular.valor ≤ plazoNotifBrechaTitularDiasArt46.valor))

/-- Arts. 71 y 72 LOPDP: multas administrativas para sector privado por volumen de negocio:
    infracción leve `[0.1%, 0.7%]` (`10..70 bps`); infracción grave `[0.7%, 1.0%]` (`70..100 bps`),
    y para servidores públicos `1..10 SBU` (leve) o `10..20 SBU` (grave). -/
def multaLeveMinBpsArt71 : PuntosBase := ⟨10⟩
def multaLeveMaxBpsArt71 : PuntosBase := ⟨70⟩
def multaGraveMinBpsArt72 : PuntosBase := ⟨70⟩
def multaGraveMaxBpsArt72 : PuntosBase := ⟨100⟩
def multaPublicoLeveMaxSBUArt71 : SBU := ⟨10⟩
def multaPublicoGraveMaxSBUArt72 : SBU := ⟨20⟩

def multaPrivadaDentroRangoArt71_72 (esGrave : Bool) (volumenNegocio multa : CentavosUSD) : Bool :=
  let bMin := if esGrave then multaGraveMinBpsArt72 else multaLeveMinBpsArt71
  let bMax := if esGrave then multaGraveMaxBpsArt72 else multaLeveMaxBpsArt71
  let lo := aplicarPuntosBase volumenNegocio.valor bMin
  let hi := aplicarPuntosBase volumenNegocio.valor bMax
  decide (lo ≤ multa.valor && multa.valor ≤ hi)

def multaPublicoDentroRangoArt71_72 (esGrave : Bool) (sbus : SBU) : Bool :=
  if esGrave then decide (multaPublicoLeveMaxSBUArt71.cantidad ≤ sbus.cantidad && sbus.cantidad ≤ multaPublicoGraveMaxSBUArt72.cantidad)
  else decide (1 ≤ sbus.cantidad && sbus.cantidad ≤ multaPublicoLeveMaxSBUArt71.cantidad)

/-- Art. 20 LOPDP: derecho a no ser objeto de decisión basada únicamente en valoraciones automatizadas
    salvo consentimiento expreso, contrato necesario o autorización legal con salvaguardas. -/
def decisionAutomatizadaValidaArt20 (soloAutomatizada consentimientoExpreso necesarioContrato autorizadaPorLeyConSalvaguardas : Bool) : Bool :=
  !soloAutomatizada || consentimientoExpreso || necesarioContrato || autorizadaPorLeyConSalvaguardas

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Capítulo I ÁMBITO DE APLICACIÓN INTEGRAL).", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Ámbito material y 7 exclusiones taxativas con reincorporación por reidentificación.", funcionesAsociadas := ["Bloque01.aplicaLOPDPArt2"] }
  , { unidadId := "art-3", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Ámbito territorial y extraterritorial de aplicación de la Ley.", funcionesAsociadas := ["Bloque01.aplicaAmbitoTerritorialArt3"] }
  , { unidadId := "art-4", categoria := .definicion, resumen := "Definición o clasificación conceptual (Capítulo I ÁMBITO DE APLICACIÓN INTEGRAL).", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Definición de los seis integrantes del sistema de protección de datos personales.", funcionesAsociadas := ["Bloque01.RolSistemaProteccionDatosArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Canalización de derechos y prohibición de limitación reglamentaria.", funcionesAsociadas := ["Bloque01.normaSecundariaNoLimitaDerechosArt6"] }
  , { unidadId := "art-7", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Ocho bases de licitud del tratamiento de datos personales.", funcionesAsociadas := ["Bloque01.tratamientoLicitoArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Requisitos del consentimiento válido y revocabilidad sin efecto retroactivo.", funcionesAsociadas := ["Bloque01.consentimientoValidoArt8", "Bloque01.tratamientoPrevioARevocacionLicitoArt8"] }
  , { unidadId := "art-9", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Condiciones de estricta necesidad y transparencia del interés legítimo.", funcionesAsociadas := ["Bloque01.interesLegitimoValidoArt9"] }
  , { unidadId := "art-10", categoria := .estandar_abierto { unidadId := "art-10", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Superintendencia de Protección de Datos Personales (SPDP)" }, resumen := "Estándar abierto en Capítulo II PRINCIPIOS.", funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .estandar_abierto { unidadId := "art-11", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Superintendencia de Protección de Datos Personales (SPDP)" }, resumen := "Estándar abierto en Capítulo III DERECHOS.", funcionesAsociadas := [] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Derecho de información (17 elementos) y plazo de 30 días en obtención indirecta.", funcionesAsociadas := ["Bloque01.plazoInfoIndirectaDiasArt12", "Bloque01.deberInformacionCumplidoArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo III DERECHOS).", funcionesAsociadas := ["plazoAtencionARCO_DiasArt13_15", "evaluarSolicitudARCO_Art13_15"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo III DERECHOS).", funcionesAsociadas := ["plazoAtencionARCO_DiasArt13_15", "evaluarSolicitudARCO_Art13_15"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo III DERECHOS).", funcionesAsociadas := ["plazoAtencionARCO_DiasArt13_15", "evaluarSolicitudARCO_Art13_15"] }
  , { unidadId := "art-16", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Derecho de oposición y plazo máximo de atención de 15 días.", funcionesAsociadas := ["Bloque01.plazoAtencionOposicionDiasArt16", "Bloque01.oposicionAtendidaCorrectamenteArt16"] }
  , { unidadId := "art-17", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Derecho a la portabilidad y exclusión de datos inferidos o perfiles.", funcionesAsociadas := ["Bloque01.portabilidadProcedenteArt17"] }
  , { unidadId := "art-18", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Diez excepciones a rectificación, eliminación, oposición, anulación y portabilidad.", funcionesAsociadas := ["Bloque01.procedenDerechosARCOPlusArt18"] }
  , { unidadId := "art-19", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Derecho a la suspensión del tratamiento y sus excepciones taxativas.", funcionesAsociadas := ["Bloque01.suspensionTratamientoProcedeArt19", "Bloque01.tratamientoDuranteSuspensionLicitoArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo III DERECHOS).", funcionesAsociadas := ["decisionAutomatizadaValidaArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Protección reforzada de NNA y consentimiento explícito desde los 15 años.", funcionesAsociadas := ["Bloque01.edadConsentimientoAdolescenteAniosArt21", "Bloque01.tratamientoDatosNNAOAdolescenteArt21", "Bloque01.adolescentePuedeConsentirPorSiArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Derecho a consulta pública y gratuita en el Registro Nacional.", funcionesAsociadas := ["Bloque01.consultaRegistroNacionalValidaArt22"] }
  , { unidadId := "art-23", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Derecho programático a la educación digital inclusiva.", funcionesAsociadas := [] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Capacidad progresiva de NNA (15/18 años) e irrenunciabilidad de derechos.", funcionesAsociadas := ["Bloque01.edadMinimaEjercicioDirectoNNAArt24", "Bloque01.edadMayoriaLegalArt24", "Bloque01.clasificarCapacidadEjercicioArt24", "Bloque01.ejercicioDerechosNNAValidoArt24", "Bloque01.estipulacionRenunciaDerechosNulaArt24"] }
  , { unidadId := "art-25", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Definición de las cuatro categorías especiales de datos personales.", funcionesAsociadas := ["Bloque01.CategoriaEspecialDatosArt25"] }
  , { unidadId := "art-26", categoria := .estandar_abierto { unidadId := "art-26", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Superintendencia de Protección de Datos Personales (SPDP)" }, resumen := "Estándar abierto en Capítulo IV CATEGORÍAS ESPECIALES DE DATOS.", funcionesAsociadas := [] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Legitimación para acceso y rectificación de datos de personas fallecidas.", funcionesAsociadas := ["Bloque01.accesoDatosFallecidoValidoArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Datos crediticios: licitud, prohibición de fin secundario y caducidad a 5 años.", funcionesAsociadas := ["Bloque01.plazoCaducidadDatoCrediticioAniosArt28", "Bloque01.comunicacionDatoCrediticioValidaArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Acceso gratuito crediticio y plazo de 15 días para resolver rectificaciones.", funcionesAsociadas := ["Bloque01.plazoResolucionFuenteCrediticiaDiasArt29", "Bloque01.resolucionDatoCrediticioValidaArt29"] }
  , { unidadId := "art-30", categoria := .estandar_abierto { unidadId := "art-30", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Superintendencia de Protección de Datos Personales (SPDP)" }, resumen := "Estándar abierto en Capítulo IV CATEGORÍAS ESPECIALES DE DATOS.", funcionesAsociadas := [] }
  , { unidadId := "art-31", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Parámetros mínimos del tratamiento de datos relativos a la salud.", funcionesAsociadas := ["Bloque01.tratamientoDatosSaludValidoArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Investigación científica con datos de salud del Sistema Nacional de Salud.", funcionesAsociadas := ["Bloque01.investigacionSaludSNSValidaArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Requisitos de transferencia o comunicación de datos a terceros.", funcionesAsociadas := ["Bloque01.transferenciaTercerosValidaArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Régimen contractual del encargado del tratamiento y devolución/destrucción.", funcionesAsociadas := ["Bloque01.encargoTratamientoValidoArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Acceso legítimo de tercero prestador de servicio bajo contrato regulado.", funcionesAsociadas := ["Bloque01.accesoTerceroServicioValidoArt35"] }
  , { unidadId := "art-36", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Seis supuestos de transferencia sin consentimiento del titular.", funcionesAsociadas := ["Bloque01.transferenciaSinConsentimientoLicitaArt36"] }
  , { unidadId := "art-37", categoria := .estandar_abierto { unidadId := "art-37", conceptoIndeterminado := "Estado de la técnica, mejores prácticas de seguridad integral y costos de aplicación", motivoAbstencion := "Estándar técnico evolutivo de proporcionalidad de medidas sin umbral numérico fijo.", autoridadInterprete := "Superintendencia de Protección de Datos Personales (SPDP)" }, resumen := "[autoformalizado-hydrogen-auditado] Estándar abierto del principio de seguridad de datos personales.", funcionesAsociadas := [] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Sujeción del sector público y concesionarios al mecanismo gubernamental de seguridad.", funcionesAsociadas := ["Bloque01.sujetoAMecanismoGubernamentalArt38"] }
  , { unidadId := "art-39", categoria := .estandar_abierto { unidadId := "art-39", conceptoIndeterminado := "Protección de datos desde el diseño y por defecto conforme al estado de la técnica", motivoAbstencion := "Remite a evaluación contextual del estado de la técnica y desarrollo reglamentario.", autoridadInterprete := "Superintendencia de Protección de Datos Personales (SPDP)" }, resumen := "[autoformalizado-hydrogen-auditado] Estándar abierto de privacidad desde el diseño y por defecto.", funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Requisitos mínimos de la metodología de análisis de riesgos.", funcionesAsociadas := ["Bloque01.metodologiaAnalisisRiesgosValidaArt40"] }
  , { unidadId := "art-41", categoria := .estandar_abierto { unidadId := "art-41", conceptoIndeterminado := "Medidas de seguridad aceptadas por el estado de la técnica", motivoAbstencion := "Estándar tecnológico dinámico dependiente de directrices técnicas y evaluación de riesgos.", autoridadInterprete := "Superintendencia de Protección de Datos Personales (SPDP)" }, resumen := "[autoformalizado-hydrogen-auditado] Estándar abierto sobre selección de medidas de seguridad aceptadas.", funcionesAsociadas := [] }
  , { unidadId := "art-42", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Casos obligatorios de evaluación de impacto previa y criterio de alto riesgo.", funcionesAsociadas := ["Bloque01.evaluacionImpactoCumplidaArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo VI SEGURIDAD DE DATOS PERSONALES).", funcionesAsociadas := ["notificacionBrechaOportunaArt43_46"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo VI SEGURIDAD DE DATOS PERSONALES).", funcionesAsociadas := ["notificacionBrechaOportunaArt43_46"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo VI SEGURIDAD DE DATOS PERSONALES).", funcionesAsociadas := ["notificacionBrechaOportunaArt43_46"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo VI SEGURIDAD DE DATOS PERSONALES).", funcionesAsociadas := ["plazoNotifBrechaTitularDiasArt46", "notificacionBrechaOportunaArt43_46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Catálogo de obligaciones del responsable y encargado del tratamiento.", funcionesAsociadas := ["Bloque01.obligacionesResponsableCumplidasArt47"] }
  , { unidadId := "art-48", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Supuestos obligatorios de designación de Delegado de Protección de Datos.", funcionesAsociadas := ["Bloque01.requiereDelegadoProteccionDatosArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Funciones, atribuciones y responsabilidad del Delegado de Protección de Datos.", funcionesAsociadas := ["Bloque01.desempenoDelegadoValidoArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Garantías de independencia, recursos y no remoción del Delegado.", funcionesAsociadas := ["Bloque01.garantiasDelegadoRespetadasArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Contenido obligatorio de reporte ante el Registro Nacional de Protección de Datos.", funcionesAsociadas := ["Bloque01.reporteRegistroNacionalCompletoArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Carácter voluntario y no eximente de sellos y códigos de conducta.", funcionesAsociadas := ["Bloque01.cumplimientoConSellosVoluntariosArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Requisitos de elaboración y aprobación de códigos de conducta sectoriales.", funcionesAsociadas := ["Bloque01.codigoConductaAprobadoArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Facultades de Entidades de Certificación y valor probatorio de auditorías.", funcionesAsociadas := ["Bloque01.certificacionEntidadValidaArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Sujeción general de las transferencias internacionales al Capítulo IX.", funcionesAsociadas := ["Bloque01.transferenciaInternacionalHabilitadaArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Transferencias internacionales a países declarados de nivel adecuado.", funcionesAsociadas := ["Bloque01.transferenciaNivelAdecuadoValidaArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Transferencias internacionales con garantías adecuadas vinculantes.", funcionesAsociadas := ["Bloque01.transferenciaGarantiasAdecuadasValidaArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Requisitos de validez de normas corporativas vinculantes.", funcionesAsociadas := ["Bloque01.normasCorporativasVinculantesValidasArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Autorización previa y registro previo de transferencias subsidiarias.", funcionesAsociadas := ["Bloque01.transferenciaSubsidiariaAutorizadaArt59"] }
  , { unidadId := "art-60", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Once excepciones habilitantes para transferencia internacional.", funcionesAsociadas := ["Bloque01.transferenciaIntlExcepcionalLicitaArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Efecto prohibitivo de la resolución de no adecuación internacional.", funcionesAsociadas := ["Bloque01.transferenciaTrasNoAdecuacionPermitidaArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Requerimiento directo gratuito y término de 10 días para respuesta.", funcionesAsociadas := ["Bloque01.terminoRespuestaRequerimientoDiasArt62", "Bloque01.requerimientoDirectoEnTerminoArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Actuaciones previas de la APDP conforme al Código Orgánico Administrativo.", funcionesAsociadas := ["Bloque01.actuacionesPreviasAPDPProcedentesArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Procedencia del reclamo administrativo por silencio o negativa del responsable.", funcionesAsociadas := ["Bloque01.reclamoAdministrativoAPDPProcedenteArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Medidas correctivas dictadas por la APDP previo informe técnico.", funcionesAsociadas := ["Bloque01.medidaCorrectivaAPDPValidaArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Reglas de activación directa o escalonada del procedimiento sancionatorio.", funcionesAsociadas := ["Bloque01.determinarViaProcedimientoArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Tipificación de las 5 infracciones leves del responsable.", funcionesAsociadas := ["Bloque01.calificarInfraccionLeveResponsableArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Tipificación de las 14 infracciones graves del responsable.", funcionesAsociadas := ["Bloque01.calificarInfraccionGraveResponsableArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Tipificación de las 4 infracciones leves del encargado.", funcionesAsociadas := ["Bloque01.calificarInfraccionLeveEncargadoArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Tipificación de las 9 infracciones graves del encargado.", funcionesAsociadas := ["Bloque01.calificarInfraccionGraveEncargadoArt70"] }
  , { unidadId := "art-71", categoria := .regla_derrotable, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo XI MEDIDAS CORRECTIVAS, INFRACCIONES Y RÉGIMEN SANCIONATORIO > Sección II DE LAS ).", funcionesAsociadas := ["multaPrivadaDentroRangoArt71_72", "multaPublicoDentroRangoArt71_72"] }
  , { unidadId := "art-72", categoria := .regla_derrotable, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo XI MEDIDAS CORRECTIVAS, INFRACCIONES Y RÉGIMEN SANCIONATORIO > Sección II DE LAS ).", funcionesAsociadas := ["multaPublicoGraveMaxSBUArt72", "multaPrivadaDentroRangoArt71_72", "multaPublicoDentroRangoArt71_72"] }
  , { unidadId := "art-73", categoria := .definicion, resumen := "Definición o clasificación conceptual (Capítulo XI MEDIDAS CORRECTIVAS, INFRACCIONES Y RÉGIMEN SANCIONATORIO > Sección II DE LAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Medidas provisionales o cautelares administrativas de la APDP.", funcionesAsociadas := ["Bloque01.medidasCautelaresAPDPProcedentesArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Actuaciones previas de oficio o a petición del titular en el Capítulo XII.", funcionesAsociadas := ["Bloque01.actuacionesPreviasCapituloXIIArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Atribuciones de control, sanción y registro de la APDP.", funcionesAsociadas := ["Bloque01.facultadAPDPHabilitadaArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Requisitos del Superintendente (10 años experiencia) y período de 5 años.", funcionesAsociadas := ["Bloque01.experienciaMinSuperintendenteAniosArt77", "Bloque01.periodoSuperintendenteAniosArt77", "Bloque01.superintendenteElegibleYEnPeriodoArt77"] }
  , { unidadId := "disposicion-general-primera", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Remisión procesal supletoria al Código Orgánico Administrativo.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Remisión a leyes de acceso a la información pública.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Remisión a leyes sobre datos personales registrables.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Mandato de coordinación para funcionamiento del Registro Nacional.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Presentación de informes anuales de evaluación y revisión a la ciudadanía.", funcionesAsociadas := ["Bloque01.informeAnualEvaluacionDG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Creación del Registro Único de Responsables y Encargados Incumplidos.", funcionesAsociadas := ["Bloque01.inscripcionRegistroIncumplidosDG6"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Exigibilidad inmediata de derechos independiente de la vacatio sancionatoria.", funcionesAsociadas := ["Bloque01.derechosTitularExigiblesDG7"] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibición de cobro por entrega de información sustentada en datos del solicitante.", funcionesAsociadas := ["Bloque01.cobroEntregaDatosSolicitantePermitidoDG8"] }
  , { unidadId := "disposicion-general-novena", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Disposición programática sobre uso de lenguas ancestrales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Vacatio legis de 2 años para medidas correctivas y régimen sancionatorio.", funcionesAsociadas := ["Bloque01.vacatioSancionatoriaAniosDT1", "Bloque01.regimenSancionatorioVigenteDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 2 años para adecuación de tratamientos preexistentes.", funcionesAsociadas := ["Bloque01.plazoAdecuacionTratamientosAniosDT2", "Bloque01.tratamientoPrevioIncumpleAdecuacionDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Reconocimiento de buenas prácticas por implementación anticipada.", funcionesAsociadas := ["Bloque01.reconocimientoBuenasPracticasDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 2 años para adecuación de transferencias internacionales previas.", funcionesAsociadas := ["Bloque01.plazoAdecuacionTransferenciaIntlAniosDT4", "Bloque01.transferenciaPreviaAdecuadaEnPlazoDT4"] }
  , { unidadId := "disposicion-reformatoria-primera", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-segunda", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-tercera", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-cuarta", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones derogatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones derogatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-tercera", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones derogatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-cuarta", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones derogatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposición final).", funcionesAsociadas := [] }
  ]

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_lopdp_brecha_riesgo_tarde_titular_invalida :
    ∀ (da dt : Dias), dt.valor > 3 → notificacionBrechaOportunaArt43_46 da dt true = false := by
  intro da dt h
  unfold notificacionBrechaOportunaArt43_46 plazoNotifBrechaTitularDiasArt46
  have h1 : ¬(dt.valor ≤ 3) := by omega
  simp [h1]

theorem thm_lopdp_multa_privada_grave_nunca_excede_1_pct :
    ∀ (vol multa : CentavosUSD),
      multaPrivadaDentroRangoArt71_72 true vol multa = true →
      multa.valor ≤ aplicarPuntosBase vol.valor ⟨100⟩ := by
  intro vol multa h
  unfold multaPrivadaDentroRangoArt71_72 multaGraveMaxBpsArt72 at h
  simp only [↓reduceIte, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

theorem thm_lopdp_decision_con_humano_siempre_permitida :
    ∀ (c k l : Bool), decisionAutomatizadaValidaArt20 false c k l = true := by
  intro c k l; rfl

theorem thm_lopdp_multa_publico_cero_sbu_invalida :
    multaPublicoDentroRangoArt71_72 false ⟨0⟩ = false ∧
    multaPublicoDentroRangoArt71_72 true ⟨0⟩ = false := by
  decide

example :
    evaluarSolicitudARCO_Art13_15 ⟨15⟩ true false = .enTermino ∧
    evaluarSolicitudARCO_Art13_15 ⟨16⟩ true false = .vencidoExtemporaneo ∧
    notificacionBrechaOportunaArt43_46 ⟨5⟩ ⟨3⟩ true = true ∧
    notificacionBrechaOportunaArt43_46 ⟨6⟩ ⟨3⟩ true = false ∧
    notificacionBrechaOportunaArt43_46 ⟨5⟩ ⟨4⟩ true = false ∧
    multaPrivadaDentroRangoArt71_72 false ⟨1000000⟩ ⟨1000⟩ = true ∧
    multaPrivadaDentroRangoArt71_72 false ⟨1000000⟩ ⟨999⟩ = false ∧
    multaPrivadaDentroRangoArt71_72 false ⟨1000000⟩ ⟨7000⟩ = true ∧
    multaPrivadaDentroRangoArt71_72 false ⟨1000000⟩ ⟨7001⟩ = false ∧
    multaPrivadaDentroRangoArt71_72 true ⟨1000000⟩ ⟨7000⟩ = true ∧
    multaPrivadaDentroRangoArt71_72 true ⟨1000000⟩ ⟨6999⟩ = false ∧
    multaPrivadaDentroRangoArt71_72 true ⟨1000000⟩ ⟨10000⟩ = true ∧
    multaPrivadaDentroRangoArt71_72 true ⟨1000000⟩ ⟨10001⟩ = false ∧
    multaPublicoDentroRangoArt71_72 false ⟨1⟩ = true ∧
    multaPublicoDentroRangoArt71_72 false ⟨10⟩ = true ∧
    multaPublicoDentroRangoArt71_72 false ⟨11⟩ = false ∧
    multaPublicoDentroRangoArt71_72 true ⟨9⟩ = false ∧
    multaPublicoDentroRangoArt71_72 true ⟨10⟩ = true ∧
    multaPublicoDentroRangoArt71_72 true ⟨20⟩ = true ∧
    multaPublicoDentroRangoArt71_72 true ⟨21⟩ = false ∧
    decisionAutomatizadaValidaArt20 true false false false = false ∧
    decisionAutomatizadaValidaArt20 true true false false = true := by
  decide


theorem thm_cero_pendiente_granular :
    clasificacion.all (fun e => match e.categoria with | .pendiente_granular => false | _ => true) = true := by
  decide

theorem thm_bloques_granulares_tier_auditado :
    Bloque01.tierFormalizacion = .autoformalizadoHydrogenAuditado := by
  decide

end LeyesEc.Fase7B.NivelA.LOPDP
