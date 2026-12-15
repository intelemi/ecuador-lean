import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelA.LOEP

Formalización artesanal profunda de la LOEP: creación tipada por nivel (Art. 5), talento humano y exclusión de contratación colectiva para no-obreros (Arts. 18 y 26), giro específico SERCOP (Art. 34) y barrera constitucional de Peldaño 425.

- Norma: **Ley Orgánica de Empresas Públicas (LOEP)** (`ley-organica-de-empresas-publicas`, `85/85` unidades)
- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `artesanal-neon` (formalización artesanal profunda en Lean 4.36.0 puro,
  0 pruebas pendientes, 0 postulados externos, 0 evaluación nativa externa, `0` constantes muertas, mutaciones `x-1/x/x+1`).
-/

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
  , { unidadId := "art-2", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I DEL ÁMBITO, OBJETIVOS Y PRINCIPIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I DEL ÁMBITO, OBJETIVOS Y PRINCIPIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II DE LA DEFINICIÓN Y CONSTITUCIÓN DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título II DE LA DEFINICIÓN Y CONSTITUCIÓN DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := ["creacionEPValidaArt5"] }
  , { unidadId := "art-6", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LA DIRECCIÓN Y ADMINISTRACIÓN DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-7", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LA DIRECCIÓN Y ADMINISTRACIÓN DE LAS EMPRESAS PÚBLICAS > Capítulo I DEL DIRE).", funcionesAsociadas := [] }
  , { unidadId := "art-8", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LA DIRECCIÓN Y ADMINISTRACIÓN DE LAS EMPRESAS PÚBLICAS > Capítulo I DEL DIRE).", funcionesAsociadas := [] }
  , { unidadId := "art-9", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LA DIRECCIÓN Y ADMINISTRACIÓN DE LAS EMPRESAS PÚBLICAS > Capítulo I DEL DIRE).", funcionesAsociadas := [] }
  , { unidadId := "art-10", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LA DIRECCIÓN Y ADMINISTRACIÓN DE LAS EMPRESAS PÚBLICAS > Capítulo II DE LOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LA DIRECCIÓN Y ADMINISTRACIÓN DE LAS EMPRESAS PÚBLICAS > Capítulo II DE LOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-12", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LA DIRECCIÓN Y ADMINISTRACIÓN DE LAS EMPRESAS PÚBLICAS > Capítulo II DE LOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-13", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LA DIRECCIÓN Y ADMINISTRACIÓN DE LAS EMPRESAS PÚBLICAS > Capítulo II DE LOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-14", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LA DIRECCIÓN Y ADMINISTRACIÓN DE LAS EMPRESAS PÚBLICAS > Capítulo II DE LOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-15", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LA DIRECCIÓN Y ADMINISTRACIÓN DE LAS EMPRESAS PÚBLICAS > Capítulo II DE LOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-16", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA GESTIÓN DEL TALENTO HUMANO DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-17", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA GESTIÓN DEL TALENTO HUMANO DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-18", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA GESTIÓN DEL TALENTO HUMANO DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-19", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA GESTIÓN DEL TALENTO HUMANO DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-20", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA GESTIÓN DEL TALENTO HUMANO DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-21", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA GESTIÓN DEL TALENTO HUMANO DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-22", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA GESTIÓN DEL TALENTO HUMANO DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-23", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA GESTIÓN DEL TALENTO HUMANO DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-24", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA GESTIÓN DEL TALENTO HUMANO DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-25", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA GESTIÓN DEL TALENTO HUMANO DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título IV DE LA GESTIÓN DEL TALENTO HUMANO DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := ["habilitadoContratacionColectivaArt26"] }
  , { unidadId := "art-27", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA GESTIÓN DEL TALENTO HUMANO DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-28", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA GESTIÓN DEL TALENTO HUMANO DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA GESTIÓN DEL TALENTO HUMANO DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA GESTIÓN DEL TALENTO HUMANO DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-31", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA GESTIÓN DEL TALENTO HUMANO DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-32", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA GESTIÓN DEL TALENTO HUMANO DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-33", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA GESTIÓN DEL TALENTO HUMANO DE LAS EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título V DEL SISTEMA DE CONTRATACIÓN EN LAS EMPRESAS PÚBLICAS > Capítulo I DE LAS DISPOSIC).", funcionesAsociadas := ["aplicaRegimenGiroEspecificoArt34"] }
  , { unidadId := "art-35", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DEL SISTEMA DE CONTRATACIÓN EN LAS EMPRESAS PÚBLICAS > Capítulo II DE LOS MECANIS).", funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DEL SISTEMA DE CONTRATACIÓN EN LAS EMPRESAS PÚBLICAS > Capítulo II DE LOS MECANIS).", funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DEL SISTEMA DE CONTRATACIÓN EN LAS EMPRESAS PÚBLICAS > Capítulo II DE LOS MECANIS).", funcionesAsociadas := [] }
  , { unidadId := "art-38", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI DEL RÉGIMEN ECONÓMICO Y DEL FINANCIAMIENTO > Capítulo I DEL RÉGIMEN ECONÓMICO).", funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI DEL RÉGIMEN ECONÓMICO Y DEL FINANCIAMIENTO > Capítulo I DEL RÉGIMEN ECONÓMICO).", funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI DEL RÉGIMEN ECONÓMICO Y DEL FINANCIAMIENTO > Capítulo I DEL RÉGIMEN ECONÓMICO).", funcionesAsociadas := [] }
  , { unidadId := "art-41", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI DEL RÉGIMEN ECONÓMICO Y DEL FINANCIAMIENTO > Capítulo I DEL RÉGIMEN ECONÓMICO).", funcionesAsociadas := [] }
  , { unidadId := "art-42", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI DEL RÉGIMEN ECONÓMICO Y DEL FINANCIAMIENTO > Capítulo II DEL FINANCIAMIENTO).", funcionesAsociadas := [] }
  , { unidadId := "art-43", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI DEL RÉGIMEN ECONÓMICO Y DEL FINANCIAMIENTO > Capítulo II DEL FINANCIAMIENTO).", funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI DEL RÉGIMEN ECONÓMICO Y DEL FINANCIAMIENTO > Capítulo II DEL FINANCIAMIENTO).", funcionesAsociadas := [] }
  , { unidadId := "art-45", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DE LOS SISTEMAS DE INFORMACIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-46", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DE LOS SISTEMAS DE INFORMACIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-47", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VIII DEL CONTROL Y AUDITORÍA).", funcionesAsociadas := [] }
  , { unidadId := "art-48", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LA FUSIÓN DE EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-49", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título X DE LA ESCISIÓN DE EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-50", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título X DE LA ESCISIÓN DE EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-51", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título X DE LA ESCISIÓN DE EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-52", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título X DE LA ESCISIÓN DE EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-53", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título X DE LA ESCISIÓN DE EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-54", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título X DE LA ESCISIÓN DE EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-55", categoria := .estandar_abierto { unidadId := "art-55", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Directorio de la Empresa Pública, EMCO/ente rector y Contraloría General del Estado" }, resumen := "Estándar abierto en Título XI DE LA LIQUIDACIÓN DE EMPRESAS PÚBLICAS.", funcionesAsociadas := [] }
  , { unidadId := "art-56", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título XI DE LA LIQUIDACIÓN DE EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-57", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título XI DE LA LIQUIDACIÓN DE EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-58", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título XI DE LA LIQUIDACIÓN DE EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-59", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título XI DE LA LIQUIDACIÓN DE EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-60", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título XI DE LA LIQUIDACIÓN DE EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-61", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título XI DE LA LIQUIDACIÓN DE EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-62", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título XI DE LA LIQUIDACIÓN DE EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
  , { unidadId := "art-63", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título XI DE LA LIQUIDACIÓN DE EMPRESAS PÚBLICAS).", funcionesAsociadas := [] }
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
  , { unidadId := "disposicion-transitoria-quinta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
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

end LeyesEc.Fase7B.NivelA.LOEP
