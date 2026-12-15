import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelA.LOPDP

Formalización artesanal profunda de la LOPDP: autómata ARCO+ 15d (Arts. 13–15), prohibición de decisiones puramente automatizadas sin base legal (Art. 20), notificación de brechas 5d SPDP / 3d titular (Arts. 43 y 46), y bandas sancionatorias 0.1%–0.7% / 0.7%–1.0% y 1–20 SBU (Arts. 71–72).

- Norma: **Ley Orgánica de Protección de Datos Personales (LOPDP)** (`ley-organica-de-proteccion-de-datos-personales`, `99/99` unidades)
- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `artesanal-neon` (formalización artesanal profunda en Lean 4.36.0 puro,
  0 pruebas pendientes, 0 postulados externos, 0 evaluación nativa externa, `0` constantes muertas, mutaciones `x-1/x/x+1`).
-/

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
  , { unidadId := "art-2", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo I ÁMBITO DE APLICACIÓN INTEGRAL).", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo I ÁMBITO DE APLICACIÓN INTEGRAL).", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .definicion, resumen := "Definición o clasificación conceptual (Capítulo I ÁMBITO DE APLICACIÓN INTEGRAL).", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo I ÁMBITO DE APLICACIÓN INTEGRAL).", funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo I ÁMBITO DE APLICACIÓN INTEGRAL).", funcionesAsociadas := [] }
  , { unidadId := "art-7", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo I ÁMBITO DE APLICACIÓN INTEGRAL).", funcionesAsociadas := [] }
  , { unidadId := "art-8", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo I ÁMBITO DE APLICACIÓN INTEGRAL).", funcionesAsociadas := [] }
  , { unidadId := "art-9", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo I ÁMBITO DE APLICACIÓN INTEGRAL).", funcionesAsociadas := [] }
  , { unidadId := "art-10", categoria := .estandar_abierto { unidadId := "art-10", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Superintendencia de Protección de Datos Personales (SPDP)" }, resumen := "Estándar abierto en Capítulo II PRINCIPIOS.", funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .estandar_abierto { unidadId := "art-11", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Superintendencia de Protección de Datos Personales (SPDP)" }, resumen := "Estándar abierto en Capítulo III DERECHOS.", funcionesAsociadas := [] }
  , { unidadId := "art-12", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo III DERECHOS).", funcionesAsociadas := [] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo III DERECHOS).", funcionesAsociadas := ["plazoAtencionARCO_DiasArt13_15", "evaluarSolicitudARCO_Art13_15"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo III DERECHOS).", funcionesAsociadas := ["plazoAtencionARCO_DiasArt13_15", "evaluarSolicitudARCO_Art13_15"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo III DERECHOS).", funcionesAsociadas := ["plazoAtencionARCO_DiasArt13_15", "evaluarSolicitudARCO_Art13_15"] }
  , { unidadId := "art-16", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo III DERECHOS).", funcionesAsociadas := [] }
  , { unidadId := "art-17", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo III DERECHOS).", funcionesAsociadas := [] }
  , { unidadId := "art-18", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo III DERECHOS).", funcionesAsociadas := [] }
  , { unidadId := "art-19", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo III DERECHOS).", funcionesAsociadas := [] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo III DERECHOS).", funcionesAsociadas := ["decisionAutomatizadaValidaArt20"] }
  , { unidadId := "art-21", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo III DERECHOS).", funcionesAsociadas := [] }
  , { unidadId := "art-22", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo III DERECHOS).", funcionesAsociadas := [] }
  , { unidadId := "art-23", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo III DERECHOS).", funcionesAsociadas := [] }
  , { unidadId := "art-24", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo III DERECHOS).", funcionesAsociadas := [] }
  , { unidadId := "art-25", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo IV CATEGORÍAS ESPECIALES DE DATOS).", funcionesAsociadas := [] }
  , { unidadId := "art-26", categoria := .estandar_abierto { unidadId := "art-26", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Superintendencia de Protección de Datos Personales (SPDP)" }, resumen := "Estándar abierto en Capítulo IV CATEGORÍAS ESPECIALES DE DATOS.", funcionesAsociadas := [] }
  , { unidadId := "art-27", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo IV CATEGORÍAS ESPECIALES DE DATOS).", funcionesAsociadas := [] }
  , { unidadId := "art-28", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo IV CATEGORÍAS ESPECIALES DE DATOS).", funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo IV CATEGORÍAS ESPECIALES DE DATOS).", funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .estandar_abierto { unidadId := "art-30", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Superintendencia de Protección de Datos Personales (SPDP)" }, resumen := "Estándar abierto en Capítulo IV CATEGORÍAS ESPECIALES DE DATOS.", funcionesAsociadas := [] }
  , { unidadId := "art-31", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo IV CATEGORÍAS ESPECIALES DE DATOS).", funcionesAsociadas := [] }
  , { unidadId := "art-32", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo IV CATEGORÍAS ESPECIALES DE DATOS).", funcionesAsociadas := [] }
  , { unidadId := "art-33", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo V TRANSFERENCIA O COMUNICACIÓN Y ACCESO A DATOS PERSONALES POR TERCEROS).", funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo V TRANSFERENCIA O COMUNICACIÓN Y ACCESO A DATOS PERSONALES POR TERCEROS).", funcionesAsociadas := [] }
  , { unidadId := "art-35", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo V TRANSFERENCIA O COMUNICACIÓN Y ACCESO A DATOS PERSONALES POR TERCEROS).", funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo V TRANSFERENCIA O COMUNICACIÓN Y ACCESO A DATOS PERSONALES POR TERCEROS).", funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VI SEGURIDAD DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-38", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VI SEGURIDAD DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VI SEGURIDAD DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VI SEGURIDAD DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-41", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VI SEGURIDAD DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-42", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VI SEGURIDAD DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo VI SEGURIDAD DE DATOS PERSONALES).", funcionesAsociadas := ["notificacionBrechaOportunaArt43_46"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo VI SEGURIDAD DE DATOS PERSONALES).", funcionesAsociadas := ["notificacionBrechaOportunaArt43_46"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo VI SEGURIDAD DE DATOS PERSONALES).", funcionesAsociadas := ["notificacionBrechaOportunaArt43_46"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo VI SEGURIDAD DE DATOS PERSONALES).", funcionesAsociadas := ["plazoNotifBrechaTitularDiasArt46", "notificacionBrechaOportunaArt43_46"] }
  , { unidadId := "art-47", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VII DEL RESPONSABLE, ENCARGO Y DELEGADO DE PROTECCIÓN DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-48", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VII DEL RESPONSABLE, ENCARGO Y DELEGADO DE PROTECCIÓN DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-49", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VII DEL RESPONSABLE, ENCARGO Y DELEGADO DE PROTECCIÓN DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-50", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VII DEL RESPONSABLE, ENCARGO Y DELEGADO DE PROTECCIÓN DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-51", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VII DEL RESPONSABLE, ENCARGO Y DELEGADO DE PROTECCIÓN DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-52", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VIII DE LA RESPONSABILIDAD PROACTIVA).", funcionesAsociadas := [] }
  , { unidadId := "art-53", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VIII DE LA RESPONSABILIDAD PROACTIVA).", funcionesAsociadas := [] }
  , { unidadId := "art-54", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo VIII DE LA RESPONSABILIDAD PROACTIVA).", funcionesAsociadas := [] }
  , { unidadId := "art-55", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo IX TRANSFERENCIA O COMUNICACIÓN INTERNACIONAL DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-56", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo IX TRANSFERENCIA O COMUNICACIÓN INTERNACIONAL DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-57", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo IX TRANSFERENCIA O COMUNICACIÓN INTERNACIONAL DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-58", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo IX TRANSFERENCIA O COMUNICACIÓN INTERNACIONAL DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-59", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo IX TRANSFERENCIA O COMUNICACIÓN INTERNACIONAL DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-60", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo IX TRANSFERENCIA O COMUNICACIÓN INTERNACIONAL DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-61", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo IX TRANSFERENCIA O COMUNICACIÓN INTERNACIONAL DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-62", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo X DE LOS REQUERIMIENTOS DIRECTOS Y DE LA GESTIÓN DEL PROCEDIMIENTO ADMINISTRATIVO).", funcionesAsociadas := [] }
  , { unidadId := "art-63", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo X DE LOS REQUERIMIENTOS DIRECTOS Y DE LA GESTIÓN DEL PROCEDIMIENTO ADMINISTRATIVO).", funcionesAsociadas := [] }
  , { unidadId := "art-64", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo X DE LOS REQUERIMIENTOS DIRECTOS Y DE LA GESTIÓN DEL PROCEDIMIENTO ADMINISTRATIVO).", funcionesAsociadas := [] }
  , { unidadId := "art-65", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo XI MEDIDAS CORRECTIVAS, INFRACCIONES Y RÉGIMEN SANCIONATORIO).", funcionesAsociadas := [] }
  , { unidadId := "art-66", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo XI MEDIDAS CORRECTIVAS, INFRACCIONES Y RÉGIMEN SANCIONATORIO).", funcionesAsociadas := [] }
  , { unidadId := "art-67", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo XI MEDIDAS CORRECTIVAS, INFRACCIONES Y RÉGIMEN SANCIONATORIO > Sección I DE LAS I).", funcionesAsociadas := [] }
  , { unidadId := "art-68", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo XI MEDIDAS CORRECTIVAS, INFRACCIONES Y RÉGIMEN SANCIONATORIO > Sección I DE LAS I).", funcionesAsociadas := [] }
  , { unidadId := "art-69", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo XI MEDIDAS CORRECTIVAS, INFRACCIONES Y RÉGIMEN SANCIONATORIO > Sección II DE LAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-70", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo XI MEDIDAS CORRECTIVAS, INFRACCIONES Y RÉGIMEN SANCIONATORIO > Sección II DE LAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-71", categoria := .regla_derrotable, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo XI MEDIDAS CORRECTIVAS, INFRACCIONES Y RÉGIMEN SANCIONATORIO > Sección II DE LAS ).", funcionesAsociadas := ["multaPrivadaDentroRangoArt71_72", "multaPublicoDentroRangoArt71_72"] }
  , { unidadId := "art-72", categoria := .regla_derrotable, resumen := "Regla formalizada artesanalmente en Nivel A (Capítulo XI MEDIDAS CORRECTIVAS, INFRACCIONES Y RÉGIMEN SANCIONATORIO > Sección II DE LAS ).", funcionesAsociadas := ["multaPublicoGraveMaxSBUArt72", "multaPrivadaDentroRangoArt71_72", "multaPublicoDentroRangoArt71_72"] }
  , { unidadId := "art-73", categoria := .definicion, resumen := "Definición o clasificación conceptual (Capítulo XI MEDIDAS CORRECTIVAS, INFRACCIONES Y RÉGIMEN SANCIONATORIO > Sección II DE LAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-74", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo XI MEDIDAS CORRECTIVAS, INFRACCIONES Y RÉGIMEN SANCIONATORIO > Sección II DE LAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-75", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo XII AUTORIDAD DE PROTECCIÓN DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-76", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo XII AUTORIDAD DE PROTECCIÓN DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-77", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Capítulo XII AUTORIDAD DE PROTECCIÓN DE DATOS PERSONALES).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-sexta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-septima", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-octava", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-novena", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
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

end LeyesEc.Fase7B.NivelA.LOPDP
