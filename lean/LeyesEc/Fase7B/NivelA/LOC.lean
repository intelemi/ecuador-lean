import LeyesEc.Fase7B.Comun
import LeyesEc.Fase7B.NivelA.LOC.Bloque01
import LeyesEc.Fase7B.NivelA.LOC.Bloque02

/-!
# LeyesEc.Fase7B.NivelA.LOC

Formalización artesanal profunda de la LOC: rectificación y réplica gratuita en 72h (Arts. 23–24), cuota intercultural 5% (Art. 36), franjas horarias de protección de audiencias 06h/18h/22h (Art. 65) y cuota de música nacional 50% (Art. 103).

- Norma: **Ley Orgánica de Comunicación (LOC)** (`ley-organica-de-comunicacion`, `184/184` unidades)
- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `artesanal-neon` (formalización artesanal profunda en Lean 4.36.0 puro,
  0 pruebas pendientes, 0 postulados externos, 0 evaluación nativa externa, `0` constantes muertas, mutaciones `x-1/x/x+1`).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7B.NivelA.LOC

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-organica-de-comunicacion"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .artesanalNeon

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 184
  , fechaVigenciaDesde := 20130625
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-9-innum-1", "art-9-1", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-25-innum-1", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-42-1", "art-43", "art-44", "art-44-1", "art-45", "art-46", "art-47", "art-48", "art-48-1", "art-49", "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-68-innum-1", "art-68-1", "art-69", "art-70", "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-78-1", "art-79", "art-80", "art-81", "art-82", "art-83", "art-84", "art-84-1", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90", "art-91", "art-91-1", "art-91-2", "art-91-3", "art-91-4", "art-91-5", "art-91-6", "art-91-7", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100", "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110", "art-111", "art-112", "art-113", "art-114", "art-115", "art-116", "art-117", "art-118", "art-119", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-undecima", "disposicion-transitoria-duodecima", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava", "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesima-primera", "disposicion-transitoria-vigesima-segunda", "disposicion-transitoria-vigesima-tercera", "disposicion-transitoria-vigesima-cuarta", "disposicion-transitoria-primera-2", "disposicion-transitoria-segunda-2", "disposicion-transitoria-tercera-2", "disposicion-transitoria-cuarta-2", "disposicion-transitoria-quinta-2", "disposicion-transitoria-sexta-2", "disposicion-transitoria-septima-2", "disposicion-transitoria-octava-2", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-unica", "disposicion-final-unica" ]

/-- Arts. 23 y 24 LOC: derecho gratuito de rectificación y réplica dentro de `72` horas. -/
def plazoRectificacionReplicaHorasArt23_24 : Horas := ⟨72⟩

def medioCumplioRectificacionOReplicaArt23_24 (horasHastaPublicacion : Horas)
    (gratuita mismasCaracteristicas : Bool) : Bool :=
  gratuita && mismasCaracteristicas &&
  decide (horasHastaPublicacion.valor ≤ plazoRectificacionReplicaHorasArt23_24.valor)

/-- Art. 36 LOC: cuota mínima del 5% (`500 bps`) de difusión de contenidos interculturales. -/
def cuotaInterculturalMinimaBpsArt36 : PuntosBase := ⟨500⟩

def cumpleCuotaInterculturalArt36 (minutosInterculturales minutosTotales : Nat) : Bool :=
  minutosInterculturales ≤ minutosTotales &&
  minutosInterculturales * 10000 ≥ minutosTotales * cuotaInterculturalMinimaBpsArt36.valor

/-- Art. 65 LOC: clasificación de franjas horarias de protección de audiencias:
    familiar (06:00–18:00), responsabilidad compartida (18:00–22:00), adultos (22:00–06:00). -/
inductive FranjaAudienciaLOC where
  | familiarAptaTodoPublico
  | responsabilidadCompartida
  | soloAdultos
  deriving DecidableEq, Repr, BEq

def inicioFranjaFamiliarHora : Horas := ⟨6⟩
def inicioFranjaCompartidaHora : Horas := ⟨18⟩
def inicioFranjaAdultosHora : Horas := ⟨22⟩

def franjaPorHoraArt65 (horaDia : Horas) : FranjaAudienciaLOC :=
  if horaDia.valor ≥ inicioFranjaFamiliarHora.valor && horaDia.valor < inicioFranjaCompartidaHora.valor then
    .familiarAptaTodoPublico
  else if horaDia.valor ≥ inicioFranjaCompartidaHora.valor && horaDia.valor < inicioFranjaAdultosHora.valor then
    .responsabilidadCompartida
  else
    .soloAdultos

def contenidoPermitidoEnHoraArt65 (horaDia : Horas) (requiereAdultos : Bool) : Bool :=
  !requiereAdultos || franjaPorHoraArt65 horaDia == .soloAdultos

/-- Art. 103 LOC: cuota mínima de `50%` (`5000 bps`) de música producida en Ecuador en radiodifusión. -/
def cuotaMusicaNacionalBpsArt103 : PuntosBase := ⟨5000⟩

def cumpleCuotaMusicaNacionalArt103 (cancionesNacionales totalCanciones : Nat) : Bool :=
  cancionesNacionales ≤ totalCanciones &&
  cancionesNacionales * 10000 ≥ totalCanciones * cuotaMusicaNacionalBpsArt103.valor

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Título I DISPOSICIONES PRELIMINARES Y DEFINICIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Titularidad territorial y extraterritorial bajo jurisdicción ecuatoriana; aplicación directa.", funcionesAsociadas := ["Bloque01.esTitularDerechosArt2"] }
  , { unidadId := "art-3", categoria := .definicion, resumen := "Definición o clasificación conceptual (Título I DISPOSICIONES PRELIMINARES Y DEFINICIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Exclusión de información u opinión personal en internet, salvo acciones civiles/penales.", funcionesAsociadas := ["Bloque01.regimenInternetPersonalArt4"] }
  , { unidadId := "art-5", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Definición de medios de comunicación social y exclusión del espectro radioeléctrico.", funcionesAsociadas := ["Bloque01.TipoSoporteArt5", "Bloque01.esMedioComunicacionSocialArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Umbrales poblacionales local (<=5%), regional (>5%–30%) y nacional (>30%), y restricción extranjera.", funcionesAsociadas := ["Bloque01.ambitoCoberturaMedioArt6", "Bloque01.propiedadPermitidaMedioNacionalArt6"] }
  , { unidadId := "art-7", categoria := .estandar_abierto { unidadId := "art-7", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Consejo de Desarrollo y Promoción de la Información y Comunicación y ARCOTEL" }, resumen := "Estándar abierto en Título I DISPOSICIONES PRELIMINARES Y DEFINICIONES.", funcionesAsociadas := [] }
  , { unidadId := "art-8", categoria := .estandar_abierto { unidadId := "art-8", conceptoIndeterminado := "Prevalencia y calidad de contenidos informativos, educativos y culturales", motivoAbstencion := "Estándar cualitativo de prevalencia y calidad sin umbral porcentual en el artículo.", autoridadInterprete := "Consejo de Regulación, Desarrollo y Promoción de la Información y Comunicación" }, resumen := "[autoformalizado-hydrogen-auditado] Deber general cualitativo de difusión prevalente de contenidos de calidad.", funcionesAsociadas := [] }
  , { unidadId := "art-9", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título I DISPOSICIONES PRELIMINARES Y DEFINICIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-9-innum-1", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Libertad de expresión en redes sociales y exclusión de mera retransmisión como medio.", funcionesAsociadas := ["Bloque01.otorgaCalidadMedioPorRetransmisionArt9Innum1"] }
  , { unidadId := "art-9-1", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Autorregulación ética publicada y principio de reserva de ley orgánica para restricciones.", funcionesAsociadas := ["Bloque01.cumpleAutorregulacionYRestriccionArt9_1"] }
  , { unidadId := "art-10", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título II PRINCIPIOS Y DERECHOS > Capítulo I PRINCIPIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .estandar_abierto { unidadId := "art-11", conceptoIndeterminado := "Desigualdad real fundada y tiempo necesario de medidas afirmativas", motivoAbstencion := "Alcance y duración dependen de evaluación concreta de desigualdad real sin umbral numérico.", autoridadInterprete := "Autoridades competentes de política pública comunicacional" }, resumen := "[autoformalizado-hydrogen-auditado] Medidas de política pública para superar desigualdad real y fomentar idiomas ancestrales.", funcionesAsociadas := [] }
  , { unidadId := "art-12", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Mandato programático de democratización progresiva de propiedad y acceso.", funcionesAsociadas := [] }
  , { unidadId := "art-13", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Principio declarativo de facilitación de participación ciudadana en comunicación.", funcionesAsociadas := [] }
  , { unidadId := "art-14", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Mandato programático de políticas públicas de comunicación intercultural.", funcionesAsociadas := [] }
  , { unidadId := "art-15", categoria := .estandar_abierto { unidadId := "art-15", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Consejo de Desarrollo y Promoción de la Información y Comunicación y ARCOTEL" }, resumen := "Estándar abierto en Título II PRINCIPIOS Y DERECHOS > Capítulo I PRINCIPIOS.", funcionesAsociadas := [] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Obligación de difundir políticas editoriales/informativas y código deontológico.", funcionesAsociadas := ["Bloque01.cumpleDifusionPoliticasYCodigoArt16"] }
  , { unidadId := "art-17", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Libertad de expresión sin restricciones indirectas; excepción legal en espectáculos para NNA y prohibición de guerra/odio.", funcionesAsociadas := ["Bloque01.regulacionExpresionPermitidaArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibición absoluta de censura previa por autoridad o funcionario público.", funcionesAsociadas := ["Bloque01.actoAutoridadSinCensuraPreviaArt18"] }
  , { unidadId := "art-19", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Definición conceptual de responsabilidad ulterior.", funcionesAsociadas := [] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Imputación de responsabilidad ulterior al medio por contenidos asumidos o sin atribución explícita.", funcionesAsociadas := ["Bloque01.tieneResponsabilidadUlteriorMedioArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Responsabilidad civil indemnizatoria imputable previo debido proceso.", funcionesAsociadas := ["Bloque01.esCivilmenteResponsableArt21"] }
  , { unidadId := "art-22", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Verificación, contrastación, precisión (estimaciones/suposiciones) y contextualización informativa.", funcionesAsociadas := ["Bloque01.cumpleCalidadInformativaArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := ["plazoRectificacionReplicaHorasArt23_24", "medioCumplioRectificacionOReplicaArt23_24"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := ["plazoRectificacionReplicaHorasArt23_24", "medioCumplioRectificacionOReplicaArt23_24"] }
  , { unidadId := "art-25", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Presunción de inocencia hasta sentencia ejecutoriada e información obligatoria de inocencia.", funcionesAsociadas := ["Bloque01.cumplePresuncionInocenciaArt25"] }
  , { unidadId := "art-25-innum-1", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Prohibición de identificar NNA en infracción penal y víctimas de violencia de género con salvedad expresa.", funcionesAsociadas := ["Bloque01.publicacionIdentidadPermitidaArt25Innum1"] }
  , { unidadId := "art-26", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := [] }
  , { unidadId := "art-27", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := [] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Entrega de copias solicitadas fundadamente en término máximo de 5 días.", funcionesAsociadas := ["Bloque01.cumpleEntregaCopiasArt28"] }
  , { unidadId := "art-29", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibición de libre circulación de información protegida expresamente por ley.", funcionesAsociadas := ["Bloque01.circulacionLibrePermitidaArt30"] }
  , { unidadId := "art-31", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Inviolabilidad de comunicaciones personales salvo investigación encubierta con orden judicial.", funcionesAsociadas := ["Bloque01.grabacionComunicacionPermitidaArt31"] }
  , { unidadId := "art-32", categoria := .estandar_abierto { unidadId := "art-32", conceptoIndeterminado := "Protección integral de NNA y prevención de revictimización", motivoAbstencion := "Estándar protectorio cualitativo remitido a la valoración integral del caso y leyes especiales.", autoridadInterprete := "Jueces competentes y Defensoría del Pueblo" }, resumen := "[autoformalizado-hydrogen-auditado] Protección integral de niñas, niños y adolescentes contra revictimización.", funcionesAsociadas := [] }
  , { unidadId := "art-33", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Derecho a formar medios sujeto a limitaciones de entidades financieras y empresariales.", funcionesAsociadas := ["Bloque01.puedeFormarMedioArt33"] }
  , { unidadId := "art-34", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Derecho programático de acceso en igualdad de condiciones a frecuencias en términos de ley.", funcionesAsociadas := [] }
  , { unidadId := "art-35", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Derecho declarativo de acceso, capacitación y uso de TIC.", funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .regla_derrotable, resumen := "Regla formalizada artesanalmente en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección II DERE).", funcionesAsociadas := ["cuotaInterculturalMinimaBpsArt36", "cumpleCuotaInterculturalArt36"] }
  , { unidadId := "art-37", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Accesibilidad para personas con discapacidad (subtítulos, señas, braille y web).", funcionesAsociadas := ["Bloque01.cumpleAccesibilidadDiscapacidadArt37"] }
  , { unidadId := "art-38", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Habilitación ciudadana para veedurías y observatorios sobre medios públicos.", funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Cláusula de conciencia motivada y prohibición absoluta de despido por su ejercicio.", funcionesAsociadas := ["Bloque01.procedeClausulaConcienciaArt39", "Bloque01.despidoValidoTrasClausulaArt39"] }
  , { unidadId := "art-40", categoria := .estandar_abierto { unidadId := "art-40", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Consejo de Desarrollo y Promoción de la Información y Comunicación y ARCOTEL" }, resumen := "Estándar abierto en Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección III DER.", funcionesAsociadas := [] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Secreto profesional e invalidez jurídica absoluta de información obtenida forzadamente.", funcionesAsociadas := ["Bloque01.tieneValorJuridicoInformacionArt41"] }
  , { unidadId := "art-42", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Exigencia de título profesional con excepciones para opinión, expertos, lenguas ancestrales y comunitarios.", funcionesAsociadas := ["Bloque01.puedeEjercerActividadPeriodisticaArt42"] }
  , { unidadId := "art-42-1", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Mecanismo de prevención y protección periodística ante actividades de riesgo.", funcionesAsociadas := ["Bloque01.procedeMecanismoProteccionArt42_1"] }
  , { unidadId := "art-43", categoria := .estandar_abierto { unidadId := "art-43", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Consejo de Desarrollo y Promoción de la Información y Comunicación y ARCOTEL" }, resumen := "Estándar abierto en Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección III DER.", funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Derechos laborales y remunerativos de comunicadores con salvedad comunitaria voluntaria.", funcionesAsociadas := ["Bloque01.exigibleRemuneracionLaboralArt44"] }
  , { unidadId := "art-44-1", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Definición conceptual del Sistema de Comunicación Social.", funcionesAsociadas := [] }
  , { unidadId := "art-45", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Norma orgánica de conformación y rectoría del Sistema de Comunicación Social.", funcionesAsociadas := [] }
  , { unidadId := "art-46", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Enumeración programática de objetivos del Sistema Nacional de Comunicación.", funcionesAsociadas := [] }
  , { unidadId := "art-47", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Naturaleza jurídica, autonomía y representación legal del Consejo.", funcionesAsociadas := [] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Integración del Consejo: 5 miembros con voz y voto, 2 periodistas y 3 medios sin voto.", funcionesAsociadas := ["Bloque01.composicionConsejoValidaArt48"] }
  , { unidadId := "art-48-1", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Remisión a normativa propia de cada instancia para designar miembros del Consejo.", funcionesAsociadas := [] }
  , { unidadId := "art-49", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Catálogo orgánico de atribuciones y funciones institucionales del Consejo.", funcionesAsociadas := [] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Requisitos e inhabilidades (4°/2°, >6% capital, 2 años societario, 1 año dependencia).", funcionesAsociadas := ["Bloque01.cumpleRequisitosConsejeroArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Destitución de consejero por falta grave con voto favorable de al menos 3 integrantes.", funcionesAsociadas := ["Bloque01.procedeDestitucionConsejeroArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Causales de destitución, incluida inasistencia injustificada a más de 3 sesiones consecutivas.", funcionesAsociadas := ["Bloque01.configuraCausalDestitucionArt52"] }
  , { unidadId := "art-53", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Disposición presupuestaria sobre financiamiento del Consejo desde el PGE.", funcionesAsociadas := [] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Consejo Consultivo no vinculante de 8 delegados sin relación de dependencia.", funcionesAsociadas := ["Bloque01.conformacionConsultivoValidaArt54"] }
  , { unidadId := "art-55", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo II DE LA INSTITUCIONALIDAD PARA LA RE).", funcionesAsociadas := [] }
  , { unidadId := "art-56", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo II DE LA INSTITUCIONALIDAD PARA LA RE).", funcionesAsociadas := [] }
  , { unidadId := "art-57", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo II DE LA INSTITUCIONALIDAD PARA LA RE).", funcionesAsociadas := [] }
  , { unidadId := "art-58", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo II DE LA INSTITUCIONALIDAD PARA LA RE).", funcionesAsociadas := [] }
  , { unidadId := "art-59", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo II DE LA INSTITUCIONALIDAD PARA LA RE).", funcionesAsociadas := [] }
  , { unidadId := "art-60", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Clasificación de contenidos I/O/F/E/D/P y exención radial en transmisiones deportivas.", funcionesAsociadas := ["Bloque01.TipoContenidoArt60", "Bloque01.requiereIdentificarContenidoArt60"] }
  , { unidadId := "art-61", categoria := .definicion, resumen := "Definición o clasificación conceptual (Título IV REGULACIÓN DE CONTENIDOS).", funcionesAsociadas := [] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibición de contenidos discriminatorios o de apología e incitación discriminatoria.", funcionesAsociadas := ["Bloque01.contenidoPermitidoSinDiscriminacionArt62"] }
  , { unidadId := "art-63", categoria := .definicion, resumen := "Definición o clasificación conceptual (Título IV REGULACIÓN DE CONTENIDOS).", funcionesAsociadas := [] }
  , { unidadId := "art-64", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título IV REGULACIÓN DE CONTENIDOS).", funcionesAsociadas := [] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título IV REGULACIÓN DE CONTENIDOS).", funcionesAsociadas := ["franjaPorHoraArt65", "contenidoPermitidoEnHoraArt65"] }
  , { unidadId := "art-66", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Definición operativa de contenido violento con exclusión de deportes de contacto físico.", funcionesAsociadas := ["Bloque01.esContenidoViolentoArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibición absoluta de incitación directa a violencia, trata, abuso, odio o guerra.", funcionesAsociadas := ["Bloque01.mensajePermitidoArt67"] }
  , { unidadId := "art-68", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Franja de adultos para contenido sexualmente explícito salvo fin educativo contextualizado.", funcionesAsociadas := ["Bloque01.transmisionSexualExplicitoPermitidaArt68"] }
  , { unidadId := "art-68-innum-1", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Definición de contenidos que motivan la violencia de género.", funcionesAsociadas := ["Bloque01.esContenidoViolenciaGeneroArt68Innum1"] }
  , { unidadId := "art-68-1", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Naturaleza no vinculante del Informe Técnico de Contenido y deber de valoración por autoridad.", funcionesAsociadas := ["Bloque01.valoracionInformeTecnicoObligatoriaArt68_1"] }
  , { unidadId := "art-69", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Remisión normativa a LODC y LORCPM para suspender publicidad engañosa.", funcionesAsociadas := [] }
  , { unidadId := "art-70", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Taxonomía tripartita de medios de comunicación: públicos, privados y comunitarios.", funcionesAsociadas := ["Bloque01.TipoMedioSocialArt70"] }
  , { unidadId := "art-71", categoria := .estandar_abierto { unidadId := "art-71", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Consejo de Desarrollo y Promoción de la Información y Comunicación y ARCOTEL" }, resumen := "Estándar abierto en Título V MEDIOS DE COMUNICACIÓN SOCIAL.", funcionesAsociadas := [] }
  , { unidadId := "art-72", categoria := .estandar_abierto { unidadId := "art-72", conceptoIndeterminado := "Participación en igualdad de condiciones en debates y entrevistas electorales", motivoAbstencion := "Estándar editorial de trato equitativo en campaña sin cuota matemática fija en el texto.", autoridadInterprete := "Consejo Nacional Electoral" }, resumen := "[autoformalizado-hydrogen-auditado] Deber de propender a igualdad de condiciones en espacios electorales.", funcionesAsociadas := [] }
  , { unidadId := "art-73", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título V MEDIOS DE COMUNICACIÓN SOCIAL).", funcionesAsociadas := [] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Servicios sociales gratuitos: cadenas (24h), teleeducación (1h/día) y desastres niveles 4–5.", funcionesAsociadas := ["Bloque01.obligacionCadenaGratuitaArt74", "Bloque01.cumpleCuotaTeleeducacionArt74", "Bloque01.procedeVoceriaDesastreArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Enlace obligatorio y gratuito de sistemas por suscripción en cadenas y estados de excepción.", funcionesAsociadas := ["Bloque01.debeEnlazarseSuscripcionArt75"] }
  , { unidadId := "art-76", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Retransmisión gratuita e íntegra de TV abierta calificada en sistemas por suscripción.", funcionesAsociadas := ["Bloque01.retransmisionTvAbiertaValidaArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Condiciones constitucionales y límite material para suspender libertad de información en excepción.", funcionesAsociadas := ["Bloque01.suspensionLibertadInfoValidaArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Requisitos estructurales obligatorios de medios públicos: consejo editorial y consultivo.", funcionesAsociadas := ["Bloque01.medioPublicoValidoArt78"] }
  , { unidadId := "art-78-1", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Catálogo programático de doce objetivos de los medios públicos.", funcionesAsociadas := [] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Agrupación de 2 o más medios públicos en empresa pública conservando consejo editorial.", funcionesAsociadas := ["Bloque01.agrupacionMediosPublicosValidaArt79"] }
  , { unidadId := "art-80", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección I MEDIOS DE COMUNICACIÓN PÚBLICOS).", funcionesAsociadas := [] }
  , { unidadId := "art-81", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Enumeración taxativa de fuentes de financiamiento de los medios públicos.", funcionesAsociadas := ["Bloque01.FuenteFinanciamientoPublicoArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Conformación de consejos ciudadanos bajo LOPC con prohibición de remuneración.", funcionesAsociadas := ["Bloque01.consejoCiudadanoMedioPublicoValidoArt82"] }
  , { unidadId := "art-83", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección I MEDIOS DE COMUNICACIÓN PÚBLICOS).", funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Definición conceptual de medios de comunicación privados.", funcionesAsociadas := [] }
  , { unidadId := "art-84-1", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Garantía general de explotación comercial competitiva de medios privados.", funcionesAsociadas := [] }
  , { unidadId := "art-85", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Definición conceptual de medios comunitarios y su rentabilidad social.", funcionesAsociadas := [] }
  , { unidadId := "art-86", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Acciones afirmativas para medios comunitarios, incluido puntaje adicional del 30% en concursos.", funcionesAsociadas := ["Bloque01.puntajeConBonusComunitarioArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Fuentes lícitas y prelación de reinversión de excedentes en medios comunitarios.", funcionesAsociadas := ["Bloque01.destinoExcedentesComunitarioValidoArt87"] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Catastro obligatorio y prohibición de pauta estatal a medios no registrados.", funcionesAsociadas := ["Bloque02.puedePautarPublicidadEstatalArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Deber de notificar al Consejo todo cambio en información registrada.", funcionesAsociadas := ["Bloque02.cumpleActualizacionRegistroArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Obligación de medios impresos de publicar el tiraje en cada edición.", funcionesAsociadas := ["Bloque02.cumpleTransparenciaTirajeArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Grabación y conservación de programación y publicidad hasta por 180 días.", funcionesAsociadas := ["Bloque02.cumpleConservacionGrabacionesArt91"] }
  , { unidadId := "art-91-1", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Definición conceptual de autorregulación comunicacional.", funcionesAsociadas := [] }
  , { unidadId := "art-91-2", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Principios rectores declarativos de la autorregulación.", funcionesAsociadas := [] }
  , { unidadId := "art-91-3", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Fundamentos programáticos de la autorregulación comunicacional.", funcionesAsociadas := [] }
  , { unidadId := "art-91-4", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Taxonomía de mecanismos de autorregulación reconocidos por la ley.", funcionesAsociadas := ["Bloque02.CategoriaMecanismoAutorregulacionArt91_4"] }
  , { unidadId := "art-91-5", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Definición conceptual de propaganda.", funcionesAsociadas := [] }
  , { unidadId := "art-91-6", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Definición conceptual de publicidad comercial o profesional.", funcionesAsociadas := [] }
  , { unidadId := "art-91-7", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Principios generales aplicables a la publicidad y propaganda.", funcionesAsociadas := [] }
  , { unidadId := "art-92", categoria := .estandar_abierto { unidadId := "art-92", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Consejo de Desarrollo y Promoción de la Información y Comunicación y ARCOTEL" }, resumen := "Estándar abierto en Título VI PUBLICIDAD, PRODUCCIÓN NACIONAL Y ESPECTÁCULOS PÚBLICOS (Agregado por el Art. 73.", funcionesAsociadas := [] }
  , { unidadId := "art-93", categoria := .estandar_abierto { unidadId := "art-93", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Consejo de Desarrollo y Promoción de la Información y Comunicación y ARCOTEL" }, resumen := "Estándar abierto en Título VI PUBLICIDAD, PRODUCCIÓN NACIONAL Y ESPECTÁCULOS PÚBLICOS (Agregado por el Art. 73.", funcionesAsociadas := [] }
  , { unidadId := "art-94", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Prohibiciones de publicidad (engañosa, alcohol, tabaco, estupefacientes) y calificación infantil.", funcionesAsociadas := ["Bloque02.publicidadPermitidaArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Distribución de pauta estatal (33%/33%/34%), informe anual web y tarifario.", funcionesAsociadas := ["Bloque02.cumpleDistribucionPautaPublicaArt95", "Bloque02.cumpleTransparenciaPautaPublicaArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Cuota mínima del 10% de pauta privada nacional en medios regionales o locales.", funcionesAsociadas := ["Bloque02.cumpleCuotaPautaRegionalLocalArt96"] }
  , { unidadId := "art-97", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Cuota de pantalla nacional (60%) e independiente (10%) excluyendo publicidad/televenta.", funcionesAsociadas := ["Bloque02.cumpleCuotaProduccionNacionalArt97"] }
  , { unidadId := "art-98", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Producción nacional de publicidad (mayoría accionaria y 80% nómina) con excepción DDHH.", funcionesAsociadas := ["Bloque02.publicidadNacionalValidaArt98"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Límite máximo del 25% de concentración por un solo productor en horario o adquisiciones.", funcionesAsociadas := ["Bloque02.cumpleLimiteConcentracionProductorArt99"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Calificación de obra audiovisual nacional con al menos 80% de participación ecuatoriana o residente.", funcionesAsociadas := ["Bloque02.esObraAudiovisualNacionalArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Requisitos de productor nacional independiente (4°/2°, <=6% capital común, sin control extranjero).", funcionesAsociadas := ["Bloque02.esProductorNacionalIndependienteArt101"] }
  , { unidadId := "art-102", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Exhibición de al menos 2 largometrajes e inversión de 2% o 5% según umbral de 500.000 habitantes.", funcionesAsociadas := ["Bloque02.cumpleCuotaLargometrajesEInversionArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título VI PUBLICIDAD, PRODUCCIÓN NACIONAL Y ESPECTÁCULOS PÚBLICOS (Agregado por el Art. 73).", funcionesAsociadas := ["cuotaMusicaNacionalBpsArt103", "cumpleCuotaMusicaNacionalArt103"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Reglamento municipal obligatorio para acceso de NNA a espectáculos públicos.", funcionesAsociadas := ["Bloque02.autorizacionEspectaculoValidaArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Dominio público del espectro radioeléctrico y concesión por 15 años previo concurso.", funcionesAsociadas := ["Bloque02.concesionEspectroValidaArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Distribución del espectro: hasta 34% comunitario, 66% público/privado y máximo 10% público.", funcionesAsociadas := ["Bloque02.distribucionEspectroValidaArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Puntaje adicional por experiencia de hasta 30% por etapa para concesionarios en concurso.", funcionesAsociadas := ["Bloque02.puntajeExperienciaPermitidoArt107"] }
  , { unidadId := "art-108", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Adjudicación directa exclusiva para medios públicos y concurso cuando demanda supera oferta.", funcionesAsociadas := ["Bloque02.modalidadAdjudicacionValidaArt108"] }
  , { unidadId := "art-109", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Requisitos de adjudicación directa: reglamento ARCOTEL, estudio técnico y sostenibilidad.", funcionesAsociadas := ["Bloque02.cumpleRequisitosAdjudicacionDirectaArt109"] }
  , { unidadId := "art-110", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Proceso público competitivo para privados y comunitarios con adjudicación por prelación.", funcionesAsociadas := ["Bloque02.cumpleRequisitosConcursoCompetitivoArt110"] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Inhabilidades para concursar (4°/2°, >6% capital, mora, reversión previa, impago laboral/IESS).", funcionesAsociadas := ["Bloque02.postulanteHabilitadoConcursoArt111"] }
  , { unidadId := "art-112", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Causales de terminación de concesión y salvedad de reestructuración sin cambio de control.", funcionesAsociadas := ["Bloque02.procedeTerminacionConcesionArt112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Límites de concentración de matrices (1 AM, 1 FM, 1 TV, 1 onda corta) y parentesco 2°/2° provincial.", funcionesAsociadas := ["Bloque02.cumpleLimitesConcentracionFrecuenciasArt113"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Repetidoras y puntaje adicional prioritario del 20% para estaciones matrices.", funcionesAsociadas := ["Bloque02.puntajeConPrioridadMatrizArt114"] }
  , { unidadId := "art-115", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Reserva de frecuencias del cupo público para repetidoras de alcance nacional.", funcionesAsociadas := ["Bloque02.reservaRepetidorasPublicasValidaArt115"] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Duración de quince años del título habilitante de frecuencias de señal abierta.", funcionesAsociadas := ["Bloque02.tituloHabilitanteEnPeriodoArt116"] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prohibición de venta/alquiler de concesiones, nulidad, revocatoria, autorización cesión y multa 50%.", funcionesAsociadas := ["Bloque02.multaTransferenciaIlegalArt117", "Bloque02.cesionAccionesConcesionariaValidaArt117"] }
  , { unidadId := "art-118", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Cambio periódico de directivas comunitarias sin fin de lucro no afecta la concesión.", funcionesAsociadas := ["Bloque02.cambioDirectivaComunitariaValidoArt118"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Redes eventuales o permanentes sin autorización hasta por 4 horas diarias.", funcionesAsociadas := ["Bloque02.redCompartidaSinAutorizacionPermitidaArt119"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Jerarquía orgánica y prevalencia por especialidad procedimental de la LOC.", funcionesAsociadas := ["Bloque02.prevaleceProcedimientoLocDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 180 días desde publicación en Registro Oficial para adecuación de medios.", funcionesAsociadas := ["Bloque02.enPlazoAdecuacionDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Remisión de protección de derechos de usuarios a LODC y LOPC.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Disposición reformatoria de denominación institucional del Consejo.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Mandato programático de promoción intercultural de la producción nacional.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-sexta", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Programas anuales de fomento musical y reporte estadístico de rendición de cuentas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 30 días para designación de miembros del Consejo.", funcionesAsociadas := ["Bloque02.enPlazoDesignacionConsejoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Respeto hasta vencimiento de contratos privados legítimos preexistentes.", funcionesAsociadas := ["Bloque02.contratoAnteriorRespetadoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Declaración juramentada en 30 días acreditando operación directa mínima de 2 años.", funcionesAsociadas := ["Bloque02.cumpleDeclaracionConcesionarioDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 180 días desde conformación del Consejo para registro en catastro.", funcionesAsociadas := ["Bloque02.enPlazoRegistroCatastroDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 90 días para provisión presupuestaria inicial del Ministerio de Finanzas.", funcionesAsociadas := ["Bloque02.enPlazoProvisionFinanzasDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Gradualidad a 3 años: producción nacional (20/40/60%) y música (20/35/50%).", funcionesAsociadas := ["Bloque02.cuotaMinimaTransitoriaProdNacBpsDT6", "Bloque02.cuotaMinimaTransitoriaMusicaBpsDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazos de reglamento (60 días) y conversión a medios comunitarios (180 días).", funcionesAsociadas := ["Bloque02.enPlazosConversionComunitariaDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 180 días para constitución de persona jurídica por concesionarios naturales.", funcionesAsociadas := ["Bloque02.enPlazoConstitucionSociedadDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Régimen transitorio de sustanciación de trámites por CONATEL y SUPERTEL.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Reversión de frecuencias por auditoría 2009 (mora 6 meses, arriendo >2 años).", funcionesAsociadas := ["Bloque02.causalReversionAuditoriaDT10"] }
  , { unidadId := "disposicion-transitoria-undecima", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prórroga máxima de 1 año para concesiones extintas dentro del primer año.", funcionesAsociadas := ["Bloque02.aplicaProrrogaConcesionDT11"] }
  , { unidadId := "disposicion-transitoria-duodecima", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Continuidad de concesiones vigentes otorgadas a personas jurídicas de derecho público.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Difusión de publicidad previa hasta 1 año y adecuación en 30 días.", funcionesAsociadas := ["Bloque02.cumplePublicidadTransitoriaDT13"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Sucesión de concesión por fallecimiento: constitución PJ en 180 días y beneficio 20%.", funcionesAsociadas := ["Bloque02.puntajeHerederosRenovacionDT14"] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Cuota intercultural mínima del 5% en el plazo de 1 año desde publicación.", funcionesAsociadas := ["Bloque02.cumpleCuotaInterculturalTransitoriaDT15"] }
  , { unidadId := "disposicion-transitoria-decima-sexta", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 6 años para cumplir requisito de título profesional del Art. 42 inc. 2.", funcionesAsociadas := ["Bloque02.enPlazoProfesionalizacionDT16"] }
  , { unidadId := "disposicion-transitoria-decima-septima", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Conversión de frecuencias religiosas a comunitarias y asignación a PJ de la misma familia.", funcionesAsociadas := ["Bloque02.procedeReasignacionReligiosaDT17"] }
  , { unidadId := "disposicion-transitoria-decima-octava", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 2 años para enajenación o transferencia frente a prohibición extranjera Art. 6.", funcionesAsociadas := ["Bloque02.enPlazoDesinversionExtranjeraDT18"] }
  , { unidadId := "disposicion-transitoria-decima-novena", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Medios con mayoría estatal: adecuación en 180 días y fideicomiso en 120 días (salvo post-2007).", funcionesAsociadas := ["Bloque02.enPlazosAdecuacionEstatalDT19"] }
  , { unidadId := "disposicion-transitoria-vigesima", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Administración estatal de nuevas frecuencias del dividendo digital.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-primera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Reversión y reclamación obligatoria de reparación integral por concesiones ilegales.", funcionesAsociadas := ["Bloque02.procedeReclamacionReparacionIlegalDT21"] }
  , { unidadId := "disposicion-transitoria-vigesima-segunda", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Exención de reparación estatal por devolución voluntaria dentro de 6 meses.", funcionesAsociadas := ["Bloque02.eximeReparacionPorDevolucionDT22"] }
  , { unidadId := "disposicion-transitoria-vigesima-tercera", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Suplencia CNNA y plazo de 30 días para elegir delegado de Consejos de Igualdad.", funcionesAsociadas := ["Bloque02.enPlazoRepresentanteIgualdadDT23"] }
  , { unidadId := "disposicion-transitoria-vigesima-cuarta", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Asunción temporal de competencias residuales de CONARTEL por CONATEL.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera-2", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Transferencia definitiva de acciones públicas en medios privados en hasta 365 días.", funcionesAsociadas := ["Bloque02.enPlazoTransferenciaAccionariaDT1_2"] }
  , { unidadId := "disposicion-transitoria-segunda-2", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Liquidación de la Superintendencia de la Información y Comunicación en 180 días.", funcionesAsociadas := ["Bloque02.enPlazoLiquidacionSupercomDT2_2"] }
  , { unidadId := "disposicion-transitoria-tercera-2", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Recursos de liquidación en 15 días y evaluación de personal en 60 días.", funcionesAsociadas := ["Bloque02.enPlazosTransicionPersonalDT3_2"] }
  , { unidadId := "disposicion-transitoria-cuarta-2", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Entrega del archivo físico y digital de la entidad liquidada al Archivo Nacional.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-quinta-2", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Sucesión procesal y extinción de sanciones impuestas no canceladas a la promulgación.", funcionesAsociadas := ["Bloque02.extingueSancionPendienteDT5_2"] }
  , { unidadId := "disposicion-transitoria-sexta-2", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 180 días para constitución de compañías por concesionarios personas naturales.", funcionesAsociadas := ["Bloque02.enPlazoConstitucionCompaniaDT6_2"] }
  , { unidadId := "disposicion-transitoria-septima-2", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo de 180 días para plan de fortalecimiento de la Defensoría del Pueblo.", funcionesAsociadas := ["Bloque02.enPlazoPlanDefensoriaDT7_2"] }
  , { unidadId := "disposicion-transitoria-octava-2", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Renovaciones, catastro y plazos improrrogables de 30 días para bases y 30 días para convocatoria.", funcionesAsociadas := ["Bloque02.enPlazosConcursoConcesionesDT8_2"] }
  , { unidadId := "disposicion-reformatoria-primera", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-segunda", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-tercera", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-cuarta", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-quinta", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-sexta", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones derogatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones derogatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-unica", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposición derogatoria (Agregada por la Ley s/n, R.O. 432-S, 20-II-2019)).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposición final).", funcionesAsociadas := [] }
  ]

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_loc_rectificacion_cobrada_siempre_invalida :
    ∀ (h : Horas) (m : Bool), medioCumplioRectificacionOReplicaArt23_24 h false m = false := by
  intro h m; rfl

theorem thm_loc_contenido_adultos_prohibido_en_franja_familiar :
    ∀ (h : Horas), 6 ≤ h.valor → h.valor < 18 → contenidoPermitidoEnHoraArt65 h true = false := by
  intro h h1 h2
  unfold contenidoPermitidoEnHoraArt65 franjaPorHoraArt65 inicioFranjaFamiliarHora inicioFranjaCompartidaHora
  simp [h1, h2]
  decide

theorem thm_loc_cuota_intercultural_5_por_ciento :
    ∀ (k : Nat), cumpleCuotaInterculturalArt36 k (20 * k) = true := by
  intro k
  unfold cumpleCuotaInterculturalArt36 cuotaInterculturalMinimaBpsArt36
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

theorem thm_loc_cuota_musica_50_por_ciento :
    ∀ (k : Nat), cumpleCuotaMusicaNacionalArt103 k (2 * k) = true := by
  intro k
  unfold cumpleCuotaMusicaNacionalArt103 cuotaMusicaNacionalBpsArt103
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

example :
    medioCumplioRectificacionOReplicaArt23_24 ⟨72⟩ true true = true ∧
    medioCumplioRectificacionOReplicaArt23_24 ⟨73⟩ true true = false ∧
    cumpleCuotaInterculturalArt36 500 10000 = true ∧
    cumpleCuotaInterculturalArt36 499 10000 = false ∧
    franjaPorHoraArt65 ⟨5⟩ = .soloAdultos ∧
    franjaPorHoraArt65 ⟨6⟩ = .familiarAptaTodoPublico ∧
    franjaPorHoraArt65 ⟨17⟩ = .familiarAptaTodoPublico ∧
    franjaPorHoraArt65 ⟨18⟩ = .responsabilidadCompartida ∧
    franjaPorHoraArt65 ⟨21⟩ = .responsabilidadCompartida ∧
    franjaPorHoraArt65 ⟨22⟩ = .soloAdultos ∧
    contenidoPermitidoEnHoraArt65 ⟨22⟩ true = true ∧
    contenidoPermitidoEnHoraArt65 ⟨21⟩ true = false ∧
    cumpleCuotaMusicaNacionalArt103 5000 10000 = true ∧
    cumpleCuotaMusicaNacionalArt103 4999 10000 = false := by
  decide


theorem thm_cero_pendiente_granular :
    clasificacion.all (fun e => match e.categoria with | .pendiente_granular => false | _ => true) = true := by
  decide

theorem thm_bloques_granulares_tier_auditado :
    Bloque01.tierFormalizacion = .autoformalizadoHydrogenAuditado ∧
    Bloque02.tierFormalizacion = .autoformalizadoHydrogenAuditado := by
  decide

end LeyesEc.Fase7B.NivelA.LOC
