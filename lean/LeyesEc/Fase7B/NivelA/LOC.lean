import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelA.LOC

Formalización artesanal profunda de la LOC: rectificación y réplica gratuita en 72h (Arts. 23–24), cuota intercultural 5% (Art. 36), franjas horarias de protección de audiencias 06h/18h/22h (Art. 65) y cuota de música nacional 50% (Art. 103).

- Norma: **Ley Orgánica de Comunicación (LOC)** (`ley-organica-de-comunicacion`, `184/184` unidades)
- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `artesanal-neon` (formalización artesanal profunda en Lean 4.36.0 puro,
  0 pruebas pendientes, 0 postulados externos, 0 evaluación nativa externa, `0` constantes muertas, mutaciones `x-1/x/x+1`).
-/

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
  , { unidadId := "art-2", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I DISPOSICIONES PRELIMINARES Y DEFINICIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .definicion, resumen := "Definición o clasificación conceptual (Título I DISPOSICIONES PRELIMINARES Y DEFINICIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I DISPOSICIONES PRELIMINARES Y DEFINICIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I DISPOSICIONES PRELIMINARES Y DEFINICIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I DISPOSICIONES PRELIMINARES Y DEFINICIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-7", categoria := .estandar_abierto { unidadId := "art-7", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Consejo de Desarrollo y Promoción de la Información y Comunicación y ARCOTEL" }, resumen := "Estándar abierto en Título I DISPOSICIONES PRELIMINARES Y DEFINICIONES.", funcionesAsociadas := [] }
  , { unidadId := "art-8", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I DISPOSICIONES PRELIMINARES Y DEFINICIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-9", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título I DISPOSICIONES PRELIMINARES Y DEFINICIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-9-innum-1", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I DISPOSICIONES PRELIMINARES Y DEFINICIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-9-1", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I DISPOSICIONES PRELIMINARES Y DEFINICIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-10", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título II PRINCIPIOS Y DERECHOS > Capítulo I PRINCIPIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo I PRINCIPIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-12", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo I PRINCIPIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-13", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo I PRINCIPIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-14", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo I PRINCIPIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-15", categoria := .estandar_abierto { unidadId := "art-15", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Consejo de Desarrollo y Promoción de la Información y Comunicación y ARCOTEL" }, resumen := "Estándar abierto en Título II PRINCIPIOS Y DERECHOS > Capítulo I PRINCIPIOS.", funcionesAsociadas := [] }
  , { unidadId := "art-16", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo I PRINCIPIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-17", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := [] }
  , { unidadId := "art-18", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := [] }
  , { unidadId := "art-19", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := [] }
  , { unidadId := "art-20", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := [] }
  , { unidadId := "art-21", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := [] }
  , { unidadId := "art-22", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := [] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := ["plazoRectificacionReplicaHorasArt23_24", "medioCumplioRectificacionOReplicaArt23_24"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := ["plazoRectificacionReplicaHorasArt23_24", "medioCumplioRectificacionOReplicaArt23_24"] }
  , { unidadId := "art-25", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := [] }
  , { unidadId := "art-25-innum-1", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := [] }
  , { unidadId := "art-26", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := [] }
  , { unidadId := "art-27", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := [] }
  , { unidadId := "art-28", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := [] }
  , { unidadId := "art-31", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := [] }
  , { unidadId := "art-32", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección I DEREC).", funcionesAsociadas := [] }
  , { unidadId := "art-33", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección II DERE).", funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección II DERE).", funcionesAsociadas := [] }
  , { unidadId := "art-35", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección II DERE).", funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .regla_derrotable, resumen := "Regla formalizada artesanalmente en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección II DERE).", funcionesAsociadas := ["cuotaInterculturalMinimaBpsArt36", "cumpleCuotaInterculturalArt36"] }
  , { unidadId := "art-37", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección II DERE).", funcionesAsociadas := [] }
  , { unidadId := "art-38", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección II DERE).", funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección III DER).", funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .estandar_abierto { unidadId := "art-40", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Consejo de Desarrollo y Promoción de la Información y Comunicación y ARCOTEL" }, resumen := "Estándar abierto en Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección III DER.", funcionesAsociadas := [] }
  , { unidadId := "art-41", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección III DER).", funcionesAsociadas := [] }
  , { unidadId := "art-42", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección III DER).", funcionesAsociadas := [] }
  , { unidadId := "art-42-1", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección III DER).", funcionesAsociadas := [] }
  , { unidadId := "art-43", categoria := .estandar_abierto { unidadId := "art-43", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Consejo de Desarrollo y Promoción de la Información y Comunicación y ARCOTEL" }, resumen := "Estándar abierto en Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección III DER.", funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II PRINCIPIOS Y DERECHOS > Capítulo II DERECHOS A LA COMUNICACIÓN > Sección III DER).", funcionesAsociadas := [] }
  , { unidadId := "art-44-1", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III SISTEMA DE COMUNICACIÓN SOCIAL).", funcionesAsociadas := [] }
  , { unidadId := "art-45", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo I ALCANCE).", funcionesAsociadas := [] }
  , { unidadId := "art-46", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo I ALCANCE).", funcionesAsociadas := [] }
  , { unidadId := "art-47", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo II DE LA INSTITUCIONALIDAD PARA LA RE).", funcionesAsociadas := [] }
  , { unidadId := "art-48", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo II DE LA INSTITUCIONALIDAD PARA LA RE).", funcionesAsociadas := [] }
  , { unidadId := "art-48-1", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo II DE LA INSTITUCIONALIDAD PARA LA RE).", funcionesAsociadas := [] }
  , { unidadId := "art-49", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo II DE LA INSTITUCIONALIDAD PARA LA RE).", funcionesAsociadas := [] }
  , { unidadId := "art-50", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo II DE LA INSTITUCIONALIDAD PARA LA RE).", funcionesAsociadas := [] }
  , { unidadId := "art-51", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo II DE LA INSTITUCIONALIDAD PARA LA RE).", funcionesAsociadas := [] }
  , { unidadId := "art-52", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo II DE LA INSTITUCIONALIDAD PARA LA RE).", funcionesAsociadas := [] }
  , { unidadId := "art-53", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo II DE LA INSTITUCIONALIDAD PARA LA RE).", funcionesAsociadas := [] }
  , { unidadId := "art-54", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo II DE LA INSTITUCIONALIDAD PARA LA RE).", funcionesAsociadas := [] }
  , { unidadId := "art-55", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo II DE LA INSTITUCIONALIDAD PARA LA RE).", funcionesAsociadas := [] }
  , { unidadId := "art-56", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo II DE LA INSTITUCIONALIDAD PARA LA RE).", funcionesAsociadas := [] }
  , { unidadId := "art-57", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo II DE LA INSTITUCIONALIDAD PARA LA RE).", funcionesAsociadas := [] }
  , { unidadId := "art-58", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo II DE LA INSTITUCIONALIDAD PARA LA RE).", funcionesAsociadas := [] }
  , { unidadId := "art-59", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título III SISTEMA DE COMUNICACIÓN SOCIAL > Capítulo II DE LA INSTITUCIONALIDAD PARA LA RE).", funcionesAsociadas := [] }
  , { unidadId := "art-60", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV REGULACIÓN DE CONTENIDOS).", funcionesAsociadas := [] }
  , { unidadId := "art-61", categoria := .definicion, resumen := "Definición o clasificación conceptual (Título IV REGULACIÓN DE CONTENIDOS).", funcionesAsociadas := [] }
  , { unidadId := "art-62", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV REGULACIÓN DE CONTENIDOS).", funcionesAsociadas := [] }
  , { unidadId := "art-63", categoria := .definicion, resumen := "Definición o clasificación conceptual (Título IV REGULACIÓN DE CONTENIDOS).", funcionesAsociadas := [] }
  , { unidadId := "art-64", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título IV REGULACIÓN DE CONTENIDOS).", funcionesAsociadas := [] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título IV REGULACIÓN DE CONTENIDOS).", funcionesAsociadas := ["franjaPorHoraArt65", "contenidoPermitidoEnHoraArt65"] }
  , { unidadId := "art-66", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV REGULACIÓN DE CONTENIDOS).", funcionesAsociadas := [] }
  , { unidadId := "art-67", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV REGULACIÓN DE CONTENIDOS).", funcionesAsociadas := [] }
  , { unidadId := "art-68", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV REGULACIÓN DE CONTENIDOS).", funcionesAsociadas := [] }
  , { unidadId := "art-68-innum-1", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV REGULACIÓN DE CONTENIDOS).", funcionesAsociadas := [] }
  , { unidadId := "art-68-1", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV REGULACIÓN DE CONTENIDOS).", funcionesAsociadas := [] }
  , { unidadId := "art-69", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV REGULACIÓN DE CONTENIDOS).", funcionesAsociadas := [] }
  , { unidadId := "art-70", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL).", funcionesAsociadas := [] }
  , { unidadId := "art-71", categoria := .estandar_abierto { unidadId := "art-71", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Consejo de Desarrollo y Promoción de la Información y Comunicación y ARCOTEL" }, resumen := "Estándar abierto en Título V MEDIOS DE COMUNICACIÓN SOCIAL.", funcionesAsociadas := [] }
  , { unidadId := "art-72", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL).", funcionesAsociadas := [] }
  , { unidadId := "art-73", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título V MEDIOS DE COMUNICACIÓN SOCIAL).", funcionesAsociadas := [] }
  , { unidadId := "art-74", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL).", funcionesAsociadas := [] }
  , { unidadId := "art-75", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL).", funcionesAsociadas := [] }
  , { unidadId := "art-76", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL).", funcionesAsociadas := [] }
  , { unidadId := "art-77", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL).", funcionesAsociadas := [] }
  , { unidadId := "art-78", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección I MEDIOS DE COMUNICACIÓN PÚBLICOS).", funcionesAsociadas := [] }
  , { unidadId := "art-78-1", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección I MEDIOS DE COMUNICACIÓN PÚBLICOS).", funcionesAsociadas := [] }
  , { unidadId := "art-79", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección I MEDIOS DE COMUNICACIÓN PÚBLICOS).", funcionesAsociadas := [] }
  , { unidadId := "art-80", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección I MEDIOS DE COMUNICACIÓN PÚBLICOS).", funcionesAsociadas := [] }
  , { unidadId := "art-81", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección I MEDIOS DE COMUNICACIÓN PÚBLICOS).", funcionesAsociadas := [] }
  , { unidadId := "art-82", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección I MEDIOS DE COMUNICACIÓN PÚBLICOS).", funcionesAsociadas := [] }
  , { unidadId := "art-83", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección I MEDIOS DE COMUNICACIÓN PÚBLICOS).", funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección II MEDIOS DE COMUNICACIÓN PRIVADOS).", funcionesAsociadas := [] }
  , { unidadId := "art-84-1", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección II MEDIOS DE COMUNICACIÓN PRIVADOS).", funcionesAsociadas := [] }
  , { unidadId := "art-85", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección III MEDIOS DE COMUNICACIÓN COMUNITARIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-86", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección III MEDIOS DE COMUNICACIÓN COMUNITARIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-87", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección III MEDIOS DE COMUNICACIÓN COMUNITARIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-88", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección IV TRANSPARENCIA DE LOS MEDIOS DE COMUNIC).", funcionesAsociadas := [] }
  , { unidadId := "art-89", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección IV TRANSPARENCIA DE LOS MEDIOS DE COMUNIC).", funcionesAsociadas := [] }
  , { unidadId := "art-90", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección IV TRANSPARENCIA DE LOS MEDIOS DE COMUNIC).", funcionesAsociadas := [] }
  , { unidadId := "art-91", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección IV TRANSPARENCIA DE LOS MEDIOS DE COMUNIC).", funcionesAsociadas := [] }
  , { unidadId := "art-91-1", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección IV TRANSPARENCIA DE LOS MEDIOS DE COMUNIC).", funcionesAsociadas := [] }
  , { unidadId := "art-91-2", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección IV TRANSPARENCIA DE LOS MEDIOS DE COMUNIC).", funcionesAsociadas := [] }
  , { unidadId := "art-91-3", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección IV TRANSPARENCIA DE LOS MEDIOS DE COMUNIC).", funcionesAsociadas := [] }
  , { unidadId := "art-91-4", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V MEDIOS DE COMUNICACIÓN SOCIAL > Sección IV TRANSPARENCIA DE LOS MEDIOS DE COMUNIC).", funcionesAsociadas := [] }
  , { unidadId := "art-91-5", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI PUBLICIDAD, PRODUCCIÓN NACIONAL Y ESPECTÁCULOS PÚBLICOS (Agregado por el Art. 73).", funcionesAsociadas := [] }
  , { unidadId := "art-91-6", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI PUBLICIDAD, PRODUCCIÓN NACIONAL Y ESPECTÁCULOS PÚBLICOS (Agregado por el Art. 73).", funcionesAsociadas := [] }
  , { unidadId := "art-91-7", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI PUBLICIDAD, PRODUCCIÓN NACIONAL Y ESPECTÁCULOS PÚBLICOS (Agregado por el Art. 73).", funcionesAsociadas := [] }
  , { unidadId := "art-92", categoria := .estandar_abierto { unidadId := "art-92", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Consejo de Desarrollo y Promoción de la Información y Comunicación y ARCOTEL" }, resumen := "Estándar abierto en Título VI PUBLICIDAD, PRODUCCIÓN NACIONAL Y ESPECTÁCULOS PÚBLICOS (Agregado por el Art. 73.", funcionesAsociadas := [] }
  , { unidadId := "art-93", categoria := .estandar_abierto { unidadId := "art-93", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Consejo de Desarrollo y Promoción de la Información y Comunicación y ARCOTEL" }, resumen := "Estándar abierto en Título VI PUBLICIDAD, PRODUCCIÓN NACIONAL Y ESPECTÁCULOS PÚBLICOS (Agregado por el Art. 73.", funcionesAsociadas := [] }
  , { unidadId := "art-94", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI PUBLICIDAD, PRODUCCIÓN NACIONAL Y ESPECTÁCULOS PÚBLICOS (Agregado por el Art. 73).", funcionesAsociadas := [] }
  , { unidadId := "art-95", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI PUBLICIDAD, PRODUCCIÓN NACIONAL Y ESPECTÁCULOS PÚBLICOS (Agregado por el Art. 73).", funcionesAsociadas := [] }
  , { unidadId := "art-96", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI PUBLICIDAD, PRODUCCIÓN NACIONAL Y ESPECTÁCULOS PÚBLICOS (Agregado por el Art. 73).", funcionesAsociadas := [] }
  , { unidadId := "art-97", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI PUBLICIDAD, PRODUCCIÓN NACIONAL Y ESPECTÁCULOS PÚBLICOS (Agregado por el Art. 73).", funcionesAsociadas := [] }
  , { unidadId := "art-98", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI PUBLICIDAD, PRODUCCIÓN NACIONAL Y ESPECTÁCULOS PÚBLICOS (Agregado por el Art. 73).", funcionesAsociadas := [] }
  , { unidadId := "art-99", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI PUBLICIDAD, PRODUCCIÓN NACIONAL Y ESPECTÁCULOS PÚBLICOS (Agregado por el Art. 73).", funcionesAsociadas := [] }
  , { unidadId := "art-100", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI PUBLICIDAD, PRODUCCIÓN NACIONAL Y ESPECTÁCULOS PÚBLICOS (Agregado por el Art. 73).", funcionesAsociadas := [] }
  , { unidadId := "art-101", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI PUBLICIDAD, PRODUCCIÓN NACIONAL Y ESPECTÁCULOS PÚBLICOS (Agregado por el Art. 73).", funcionesAsociadas := [] }
  , { unidadId := "art-102", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI PUBLICIDAD, PRODUCCIÓN NACIONAL Y ESPECTÁCULOS PÚBLICOS (Agregado por el Art. 73).", funcionesAsociadas := [] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título VI PUBLICIDAD, PRODUCCIÓN NACIONAL Y ESPECTÁCULOS PÚBLICOS (Agregado por el Art. 73).", funcionesAsociadas := ["cuotaMusicaNacionalBpsArt103", "cumpleCuotaMusicaNacionalArt103"] }
  , { unidadId := "art-104", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI PUBLICIDAD, PRODUCCIÓN NACIONAL Y ESPECTÁCULOS PÚBLICOS (Agregado por el Art. 73).", funcionesAsociadas := [] }
  , { unidadId := "art-105", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DEL ESPECTRO RADIOELÉCTRICO (Sustituido por el Art. 86 de la Ley s/n, R.O. 432-).", funcionesAsociadas := [] }
  , { unidadId := "art-106", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DEL ESPECTRO RADIOELÉCTRICO (Sustituido por el Art. 86 de la Ley s/n, R.O. 432-).", funcionesAsociadas := [] }
  , { unidadId := "art-107", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DEL ESPECTRO RADIOELÉCTRICO (Sustituido por el Art. 86 de la Ley s/n, R.O. 432-).", funcionesAsociadas := [] }
  , { unidadId := "art-108", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DEL ESPECTRO RADIOELÉCTRICO (Sustituido por el Art. 86 de la Ley s/n, R.O. 432-).", funcionesAsociadas := [] }
  , { unidadId := "art-109", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DEL ESPECTRO RADIOELÉCTRICO (Sustituido por el Art. 86 de la Ley s/n, R.O. 432-).", funcionesAsociadas := [] }
  , { unidadId := "art-110", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DEL ESPECTRO RADIOELÉCTRICO (Sustituido por el Art. 86 de la Ley s/n, R.O. 432-).", funcionesAsociadas := [] }
  , { unidadId := "art-111", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DEL ESPECTRO RADIOELÉCTRICO (Sustituido por el Art. 86 de la Ley s/n, R.O. 432-).", funcionesAsociadas := [] }
  , { unidadId := "art-112", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DEL ESPECTRO RADIOELÉCTRICO (Sustituido por el Art. 86 de la Ley s/n, R.O. 432-).", funcionesAsociadas := [] }
  , { unidadId := "art-113", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DEL ESPECTRO RADIOELÉCTRICO (Sustituido por el Art. 86 de la Ley s/n, R.O. 432-).", funcionesAsociadas := [] }
  , { unidadId := "art-114", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DEL ESPECTRO RADIOELÉCTRICO (Sustituido por el Art. 86 de la Ley s/n, R.O. 432-).", funcionesAsociadas := [] }
  , { unidadId := "art-115", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DEL ESPECTRO RADIOELÉCTRICO (Sustituido por el Art. 86 de la Ley s/n, R.O. 432-).", funcionesAsociadas := [] }
  , { unidadId := "art-116", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DEL ESPECTRO RADIOELÉCTRICO (Sustituido por el Art. 86 de la Ley s/n, R.O. 432-).", funcionesAsociadas := [] }
  , { unidadId := "art-117", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DEL ESPECTRO RADIOELÉCTRICO (Sustituido por el Art. 86 de la Ley s/n, R.O. 432-).", funcionesAsociadas := [] }
  , { unidadId := "art-118", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DEL ESPECTRO RADIOELÉCTRICO (Sustituido por el Art. 86 de la Ley s/n, R.O. 432-).", funcionesAsociadas := [] }
  , { unidadId := "art-119", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DEL ESPECTRO RADIOELÉCTRICO (Sustituido por el Art. 86 de la Ley s/n, R.O. 432-).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales (Agregadas por la Ley s/n, R.O. 432-S, 20-II-2019)).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales (Agregadas por la Ley s/n, R.O. 432-S, 20-II-2019)).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales (Agregadas por la Ley s/n, R.O. 432-S, 20-II-2019)).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales (Agregadas por la Ley s/n, R.O. 432-S, 20-II-2019)).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales (Agregadas por la Ley s/n, R.O. 432-S, 20-II-2019)).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-sexta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales (Agregadas por la Ley s/n, R.O. 432-S, 20-II-2019)).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-undecima", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-duodecima", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-sexta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-septima", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-octava", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-novena", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-primera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-segunda", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-tercera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-cuarta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera-2", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias > Disposiciones transitorias (Agregadas por la Ley s/n, R.O. 43).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-segunda-2", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias > Disposiciones transitorias (Agregadas por la Ley s/n, R.O. 43).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera-2", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias > Disposiciones transitorias (Agregadas por la Ley s/n, R.O. 43).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuarta-2", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias > Disposiciones transitorias (Agregadas por la Ley s/n, R.O. 43).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-quinta-2", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias > Disposiciones transitorias (Agregadas por la Ley s/n, R.O. 43).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-sexta-2", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias > Disposiciones transitorias (Agregadas por la Ley s/n, R.O. 43).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-septima-2", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias > Disposiciones transitorias (Agregadas por la Ley s/n, R.O. 43).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octava-2", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias > Disposiciones transitorias (Agregadas por la Ley s/n, R.O. 43).", funcionesAsociadas := [] }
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

end LeyesEc.Fase7B.NivelA.LOC
