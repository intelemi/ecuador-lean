import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelA.LOGJCC

Formalización artesanal profunda de la LOGJCC: calificación 24h / audiencia 3d (Art. 13), apelación 3d (Art. 24), procedencia derrotable de Acción de Protección (Arts. 40 y 42), reclamo previo de 40d en Acción por Incumplimiento (Art. 54), término 20d AEP (Art. 60) y efectos de sentencias CC (Arts. 95–96).

- Norma: **Ley Orgánica de Garantías Jurisdiccionales y Control Constitucional (LOGJCC)** (`ley-organica-de-garantias-jurisdiccionales-y-control-constitucional`, `225/225` unidades)
- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `artesanal-neon` (formalización artesanal profunda en Lean 4.36.0 puro,
  0 pruebas pendientes, 0 postulados externos, 0 evaluación nativa externa, `0` constantes muertas, mutaciones `x-1/x/x+1`).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7B.NivelA.LOGJCC

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-organica-de-garantias-jurisdiccionales-y-control-constitucional"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .artesanalNeon

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 225
  , fechaVigenciaDesde := 20091022
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70", "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80", "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90", "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100", "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110", "art-111", "art-112", "art-113", "art-114", "art-115", "art-116", "art-117", "art-118", "art-119", "art-120", "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129", "art-130", "art-131", "art-132", "art-133", "art-134", "art-135", "art-136", "art-137", "art-138", "art-139", "art-140", "art-141", "art-142", "art-143", "art-144", "art-145", "art-146", "art-147", "art-148", "art-149", "art-150", "art-151", "art-152", "art-153", "art-154", "art-155", "art-156", "art-157", "art-158", "art-159", "art-160", "art-161", "art-162", "art-163", "art-164", "art-165", "art-166", "art-167", "art-168", "art-169", "art-170", "art-171", "art-172", "art-173", "art-174", "art-175", "art-176", "art-177", "art-178", "art-179", "art-180", "art-181", "art-182", "art-183", "art-184", "art-185", "art-186", "art-187", "art-188", "art-189", "art-190", "art-191", "art-192", "art-193", "art-194", "art-195", "art-196", "art-197", "art-198", "art-199", "art-200", "art-201", "art-202", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-undecima", "disposicion-transitoria-decimo-segunda", "disposicion-transitoria-decimo-tercera", "disposicion-transitoria-decimo-cuarta", "disposicion-transitoria-decimo-quinta", "disposicion-transitoria-decimo-sexta", "disposicion-transitoria-decimo-septima", "disposicion-transitoria-decimo-octava", "disposicion-transitoria-decimo-novena", "disposicion-reformatoria-primera", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica" ]

/-- Art. 13 LOGJCC: calificación de demanda constitucional en `24` horas y audiencia dentro de `3` días. -/
def plazoCalificacionDemandaHorasArt13 : Horas := ⟨24⟩
def plazoAudienciaDiasArt13 : Dias := ⟨3⟩

def calificacionOportunaArt13 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoCalificacionDemandaHorasArt13.valor)

def audienciaOportunaArt13 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoAudienciaDiasArt13.valor)

/-- Art. 24 LOGJCC: apelación en audiencia o hasta `3` días hábiles posteriores; no suspende ejecución. -/
def plazoApelacionDiasArt24 : Dias := ⟨3⟩

def evaluarApelacionGarantiaArt24 (diasHabiles : Dias) (suspendido : Bool) : EstadoPlazoProcesal :=
  evaluarPlazoProcesal diasHabiles ⟨0⟩ plazoApelacionDiasArt24 suspendido

/-- Arts. 40 y 42 LOGJCC: regla derrotable de procedencia de la Acción de Protección. -/
structure CasoAccionProteccion where
  violacionDerechoConstitucional : Bool
  accionUOmisionPublicaOParticular : Bool
  sinOtroMecanismoAdecuadoEficaz : Bool
  actoRevocadoSinDanoReparable : Bool
  impugnaSoloConstitucionalidadAbstracta : Bool
  deriving DecidableEq, Repr, BEq

def procedeAccionProteccionArt40_42 (c : CasoAccionProteccion) : Bool :=
  c.violacionDerechoConstitucional &&
  c.accionUOmisionPublicaOParticular &&
  c.sinOtroMecanismoAdecuadoEficaz &&
  !c.actoRevocadoSinDanoReparable &&
  !c.impugnaSoloConstitucionalidadAbstracta

/-- Art. 54 LOGJCC: configuración de incumplimiento tras reclamo previo sin respuesta en `40` días. -/
def plazoReclamoIncumplimientoDiasArt54 : Dias := ⟨40⟩

def incumplimientoConfiguradoArt54 (reclamoPrevioEfectuado : Bool) (diasSinRespuesta : Dias) : Bool :=
  reclamoPrevioEfectuado && decide (diasSinRespuesta.valor ≥ plazoReclamoIncumplimientoDiasArt54.valor)

/-- Art. 60 LOGJCC: término de `20` días para interponer Acción Extraordinaria de Protección. -/
def plazoAEP_DiasArt60 : Dias := ⟨20⟩

def evaluarTerminoAEP_Art60 (diasDesdeNotificacion : Dias) (suspendido : Bool) : EstadoPlazoProcesal :=
  evaluarPlazoProcesal diasDesdeNotificacion ⟨0⟩ plazoAEP_DiasArt60 suspendido

/-- Art. 95 y 96 LOGJCC: cosa juzgada constitucional; autoridad no puede aplicar norma declarada
    inconstitucional por el fondo salvo modulación diferida vigente. -/
def normaAplicableTrasControlAbstractoArt95_96 (declaradaInconstitucionalFondo efectoDiferidoVigente : Bool) : Bool :=
  !declaradaInconstitucionalFondo || efectoDiferidoVigente

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Título I NORMAS GENERALES).", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I NORMAS GENERALES).", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I NORMAS GENERALES).", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I NORMAS GENERALES).", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I NORMAS GENERALES).", funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-7", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-8", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-9", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-10", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-12", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := ["plazoAudienciaDiasArt13", "calificacionOportunaArt13", "audienciaOportunaArt13"] }
  , { unidadId := "art-14", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-15", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-16", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-17", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-18", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-19", categoria := .no_operativa, resumen := "Unidad no operativa (inconstitucional; Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-20", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-21", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-22", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-23", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := ["plazoApelacionDiasArt24", "evaluarApelacionGarantiaArt24"] }
  , { unidadId := "art-25", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo I NORMAS ).", funcionesAsociadas := [] }
  , { unidadId := "art-26", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo II MEDIDA).", funcionesAsociadas := [] }
  , { unidadId := "art-27", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo II MEDIDA).", funcionesAsociadas := [] }
  , { unidadId := "art-28", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo II MEDIDA).", funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo II MEDIDA).", funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo II MEDIDA).", funcionesAsociadas := [] }
  , { unidadId := "art-31", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo II MEDIDA).", funcionesAsociadas := [] }
  , { unidadId := "art-32", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo II MEDIDA).", funcionesAsociadas := [] }
  , { unidadId := "art-33", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo II MEDIDA).", funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo II MEDIDA).", funcionesAsociadas := [] }
  , { unidadId := "art-35", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo II MEDIDA).", funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo II MEDIDA).", funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo II MEDIDA).", funcionesAsociadas := [] }
  , { unidadId := "art-38", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo II MEDIDA).", funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo III ACCIÓ).", funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo III ACCIÓ).", funcionesAsociadas := ["procedeAccionProteccionArt40_42"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo III ACCIÓ).", funcionesAsociadas := ["procedeAccionProteccionArt40_42"] }
  , { unidadId := "art-42", categoria := .regla_derrotable, resumen := "Regla formalizada artesanalmente en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo III ACCIÓ).", funcionesAsociadas := ["procedeAccionProteccionArt40_42"] }
  , { unidadId := "art-43", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo IV ACCIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo IV ACCIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-45", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo IV ACCIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-46", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo IV ACCIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-47", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo V ACCIÓN ).", funcionesAsociadas := [] }
  , { unidadId := "art-48", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo V ACCIÓN ).", funcionesAsociadas := [] }
  , { unidadId := "art-49", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo VI ACCIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-50", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo VI ACCIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-51", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo VI ACCIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-52", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo VII ACCIÓ).", funcionesAsociadas := [] }
  , { unidadId := "art-53", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo VII ACCIÓ).", funcionesAsociadas := [] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo VII ACCIÓ).", funcionesAsociadas := ["plazoReclamoIncumplimientoDiasArt54", "incumplimientoConfiguradoArt54"] }
  , { unidadId := "art-55", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo VII ACCIÓ).", funcionesAsociadas := [] }
  , { unidadId := "art-56", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo VII ACCIÓ).", funcionesAsociadas := [] }
  , { unidadId := "art-57", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo VII ACCIÓ).", funcionesAsociadas := [] }
  , { unidadId := "art-58", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo VIII ACCI).", funcionesAsociadas := [] }
  , { unidadId := "art-59", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo VIII ACCI).", funcionesAsociadas := [] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo VIII ACCI).", funcionesAsociadas := ["plazoAEP_DiasArt60", "evaluarTerminoAEP_Art60"] }
  , { unidadId := "art-61", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo VIII ACCI).", funcionesAsociadas := [] }
  , { unidadId := "art-62", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo VIII ACCI).", funcionesAsociadas := [] }
  , { unidadId := "art-63", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo VIII ACCI).", funcionesAsociadas := [] }
  , { unidadId := "art-64", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo VIII ACCI).", funcionesAsociadas := [] }
  , { unidadId := "art-65", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo IX ACCIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-66", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo IX ACCIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-67", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo X REPETIC).", funcionesAsociadas := [] }
  , { unidadId := "art-68", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo X REPETIC).", funcionesAsociadas := [] }
  , { unidadId := "art-69", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo X REPETIC).", funcionesAsociadas := [] }
  , { unidadId := "art-70", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo X REPETIC).", funcionesAsociadas := [] }
  , { unidadId := "art-71", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo X REPETIC).", funcionesAsociadas := [] }
  , { unidadId := "art-72", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo X REPETIC).", funcionesAsociadas := [] }
  , { unidadId := "art-73", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II GARANTÍAS JURISDICCIONALES DE LOS DERECHOS CONSTITUCIONALES > Capítulo X REPETIC).", funcionesAsociadas := [] }
  , { unidadId := "art-74", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo I NORMAS GENERALES).", funcionesAsociadas := [] }
  , { unidadId := "art-75", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo I NORMAS GENERALES).", funcionesAsociadas := [] }
  , { unidadId := "art-76", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo I NORMAS GENERALES).", funcionesAsociadas := [] }
  , { unidadId := "art-77", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := [] }
  , { unidadId := "art-78", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := [] }
  , { unidadId := "art-79", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := [] }
  , { unidadId := "art-80", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := [] }
  , { unidadId := "art-81", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := [] }
  , { unidadId := "art-82", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := [] }
  , { unidadId := "art-83", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := [] }
  , { unidadId := "art-85", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := [] }
  , { unidadId := "art-86", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := [] }
  , { unidadId := "art-87", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := [] }
  , { unidadId := "art-88", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := [] }
  , { unidadId := "art-89", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := [] }
  , { unidadId := "art-90", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := [] }
  , { unidadId := "art-91", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := [] }
  , { unidadId := "art-92", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := [] }
  , { unidadId := "art-93", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := [] }
  , { unidadId := "art-94", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := [] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := ["normaAplicableTrasControlAbstractoArt95_96"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := ["normaAplicableTrasControlAbstractoArt95_96"] }
  , { unidadId := "art-97", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo II NORMAS COMUNES DE PROCEDI).", funcionesAsociadas := [] }
  , { unidadId := "art-98", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo III ACCIÓN PÚBLICA DE INCONS).", funcionesAsociadas := [] }
  , { unidadId := "art-99", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo IV CONTROL CONSTITUCIONAL DE).", funcionesAsociadas := [] }
  , { unidadId := "art-100", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo IV CONTROL CONSTITUCIONAL DE).", funcionesAsociadas := [] }
  , { unidadId := "art-101", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo IV CONTROL CONSTITUCIONAL DE).", funcionesAsociadas := [] }
  , { unidadId := "art-102", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo IV CONTROL CONSTITUCIONAL DE).", funcionesAsociadas := [] }
  , { unidadId := "art-103", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo IV CONTROL CONSTITUCIONAL DE).", funcionesAsociadas := [] }
  , { unidadId := "art-104", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo IV CONTROL CONSTITUCIONAL DE).", funcionesAsociadas := [] }
  , { unidadId := "art-105", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo IV CONTROL CONSTITUCIONAL DE).", funcionesAsociadas := [] }
  , { unidadId := "art-106", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo IV CONTROL CONSTITUCIONAL DE).", funcionesAsociadas := [] }
  , { unidadId := "art-107", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo V CONTROL CONSTITUCIONAL DE ).", funcionesAsociadas := [] }
  , { unidadId := "art-108", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo V CONTROL CONSTITUCIONAL DE ).", funcionesAsociadas := [] }
  , { unidadId := "art-109", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo V CONTROL CONSTITUCIONAL DE ).", funcionesAsociadas := [] }
  , { unidadId := "art-110", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo V CONTROL CONSTITUCIONAL DE ).", funcionesAsociadas := [] }
  , { unidadId := "art-111", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo V CONTROL CONSTITUCIONAL DE ).", funcionesAsociadas := [] }
  , { unidadId := "art-112", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo V CONTROL CONSTITUCIONAL DE ).", funcionesAsociadas := [] }
  , { unidadId := "art-113", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo VI CONTROL CONSTITUCIONAL DE).", funcionesAsociadas := [] }
  , { unidadId := "art-114", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo VI CONTROL CONSTITUCIONAL DE).", funcionesAsociadas := [] }
  , { unidadId := "art-115", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo VI CONTROL CONSTITUCIONAL DE).", funcionesAsociadas := [] }
  , { unidadId := "art-116", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo VI CONTROL CONSTITUCIONAL DE).", funcionesAsociadas := [] }
  , { unidadId := "art-117", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo VI CONTROL CONSTITUCIONAL DE).", funcionesAsociadas := [] }
  , { unidadId := "art-118", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo VI CONTROL CONSTITUCIONAL DE).", funcionesAsociadas := [] }
  , { unidadId := "art-119", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo VII CONTROL CONSTITUCIONAL D).", funcionesAsociadas := [] }
  , { unidadId := "art-120", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo VII CONTROL CONSTITUCIONAL D).", funcionesAsociadas := [] }
  , { unidadId := "art-121", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo VII CONTROL CONSTITUCIONAL D).", funcionesAsociadas := [] }
  , { unidadId := "art-122", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo VII CONTROL CONSTITUCIONAL D).", funcionesAsociadas := [] }
  , { unidadId := "art-123", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo VII CONTROL CONSTITUCIONAL D).", funcionesAsociadas := [] }
  , { unidadId := "art-124", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo VII CONTROL CONSTITUCIONAL D).", funcionesAsociadas := [] }
  , { unidadId := "art-125", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo VII CONTROL CONSTITUCIONAL D).", funcionesAsociadas := [] }
  , { unidadId := "art-126", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo VIII CONTROL CONSTITUCIONAL ).", funcionesAsociadas := [] }
  , { unidadId := "art-127", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo VIII CONTROL CONSTITUCIONAL ).", funcionesAsociadas := [] }
  , { unidadId := "art-128", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo IX CONTROL CONSTITUCIONAL DE).", funcionesAsociadas := [] }
  , { unidadId := "art-129", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo IX CONTROL CONSTITUCIONAL DE).", funcionesAsociadas := [] }
  , { unidadId := "art-130", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo IX CONTROL CONSTITUCIONAL DE).", funcionesAsociadas := [] }
  , { unidadId := "art-131", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo X CONTROL CONSTITUCIONAL DE ).", funcionesAsociadas := [] }
  , { unidadId := "art-132", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo X CONTROL CONSTITUCIONAL DE ).", funcionesAsociadas := [] }
  , { unidadId := "art-133", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo XI CONTROL CONSTITUCIONAL DE).", funcionesAsociadas := [] }
  , { unidadId := "art-134", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo XI CONTROL CONSTITUCIONAL DE).", funcionesAsociadas := [] }
  , { unidadId := "art-135", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo XII CONTROL CONSTITUCIONAL D).", funcionesAsociadas := [] }
  , { unidadId := "art-136", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo XII CONTROL CONSTITUCIONAL D).", funcionesAsociadas := [] }
  , { unidadId := "art-137", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo XII CONTROL CONSTITUCIONAL D).", funcionesAsociadas := [] }
  , { unidadId := "art-138", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo XII CONTROL CONSTITUCIONAL D).", funcionesAsociadas := [] }
  , { unidadId := "art-139", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo XII CONTROL CONSTITUCIONAL D).", funcionesAsociadas := [] }
  , { unidadId := "art-140", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III CONTROL ABSTRACTO DE CONSTITUCIONALIDAD > Capítulo XII CONTROL CONSTITUCIONAL D).", funcionesAsociadas := [] }
  , { unidadId := "art-141", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV CONTROL CONCRETO DE CONSTITUCIONALIDAD).", funcionesAsociadas := [] }
  , { unidadId := "art-142", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV CONTROL CONCRETO DE CONSTITUCIONALIDAD).", funcionesAsociadas := [] }
  , { unidadId := "art-143", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV CONTROL CONCRETO DE CONSTITUCIONALIDAD).", funcionesAsociadas := [] }
  , { unidadId := "art-144", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V OTRAS COMPETENCIAS).", funcionesAsociadas := [] }
  , { unidadId := "art-145", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V OTRAS COMPETENCIAS > Capítulo I CONFLICTOS DE COMPETENCIAS).", funcionesAsociadas := [] }
  , { unidadId := "art-146", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V OTRAS COMPETENCIAS > Capítulo I CONFLICTOS DE COMPETENCIAS).", funcionesAsociadas := [] }
  , { unidadId := "art-147", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V OTRAS COMPETENCIAS > Capítulo I CONFLICTOS DE COMPETENCIAS).", funcionesAsociadas := [] }
  , { unidadId := "art-148", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V OTRAS COMPETENCIAS > Capítulo II JUICIO POLÍTICO, DESTITUCIÓN DE LA PRESIDENTA O ).", funcionesAsociadas := [] }
  , { unidadId := "art-149", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V OTRAS COMPETENCIAS > Capítulo II JUICIO POLÍTICO, DESTITUCIÓN DE LA PRESIDENTA O ).", funcionesAsociadas := [] }
  , { unidadId := "art-150", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V OTRAS COMPETENCIAS > Capítulo II JUICIO POLÍTICO, DESTITUCIÓN DE LA PRESIDENTA O ).", funcionesAsociadas := [] }
  , { unidadId := "art-151", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V OTRAS COMPETENCIAS > Capítulo II JUICIO POLÍTICO, DESTITUCIÓN DE LA PRESIDENTA O ).", funcionesAsociadas := [] }
  , { unidadId := "art-152", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V OTRAS COMPETENCIAS > Capítulo II JUICIO POLÍTICO, DESTITUCIÓN DE LA PRESIDENTA O ).", funcionesAsociadas := [] }
  , { unidadId := "art-153", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V OTRAS COMPETENCIAS > Capítulo II JUICIO POLÍTICO, DESTITUCIÓN DE LA PRESIDENTA O ).", funcionesAsociadas := [] }
  , { unidadId := "art-154", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V OTRAS COMPETENCIAS > Capítulo III ACCIÓN DE INTERPRETACIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-155", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V OTRAS COMPETENCIAS > Capítulo III ACCIÓN DE INTERPRETACIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-156", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V OTRAS COMPETENCIAS > Capítulo III ACCIÓN DE INTERPRETACIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-157", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V OTRAS COMPETENCIAS > Capítulo III ACCIÓN DE INTERPRETACIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-158", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V OTRAS COMPETENCIAS > Capítulo III ACCIÓN DE INTERPRETACIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-159", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V OTRAS COMPETENCIAS > Capítulo III ACCIÓN DE INTERPRETACIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-160", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V OTRAS COMPETENCIAS > Capítulo III ACCIÓN DE INTERPRETACIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-161", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V OTRAS COMPETENCIAS > Capítulo III ACCIÓN DE INTERPRETACIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-162", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI INCUMPLIMIENTO DE SENTENCIAS Y DICTÁMENES CONSTITUCIONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-163", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI INCUMPLIMIENTO DE SENTENCIAS Y DICTÁMENES CONSTITUCIONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-164", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI INCUMPLIMIENTO DE SENTENCIAS Y DICTÁMENES CONSTITUCIONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-165", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI INCUMPLIMIENTO DE SENTENCIAS Y DICTÁMENES CONSTITUCIONALES).", funcionesAsociadas := [] }
  , { unidadId := "art-166", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo I INTEGRA).", funcionesAsociadas := [] }
  , { unidadId := "art-167", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo II ÓRGANO).", funcionesAsociadas := [] }
  , { unidadId := "art-168", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo II ÓRGANO).", funcionesAsociadas := [] }
  , { unidadId := "art-169", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo II ÓRGANO).", funcionesAsociadas := [] }
  , { unidadId := "art-170", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-171", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-172", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-173", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-174", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-175", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-176", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-177", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-178", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-179", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-180", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-181", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-182", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-183", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-184", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-185", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-186", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-187", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-188", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-189", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-190", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-191", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-192", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-193", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-194", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-195", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-196", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-197", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-198", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-199", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-200", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-201", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
  , { unidadId := "art-202", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII ESTRUCTURA DE LA ADMINISTRACIÓN DE JUSTICIA CONSTITUCIONAL > Capítulo III CORTE).", funcionesAsociadas := [] }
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
  , { unidadId := "disposicion-transitoria-decimo-segunda", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decimo-tercera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decimo-cuarta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decimo-quinta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decimo-sexta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decimo-septima", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decimo-octava", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decimo-novena", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-primera", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones reformatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones derogatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones derogatorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposición final).", funcionesAsociadas := [] }
  ]

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_logjcc_sin_violacion_no_procede_ap :
    ∀ (c : CasoAccionProteccion),
      c.violacionDerechoConstitucional = false → procedeAccionProteccionArt40_42 c = false := by
  intro c h; simp [procedeAccionProteccionArt40_42, h]

theorem thm_logjcc_impugnacion_abstracta_improcedente_ap :
    ∀ (c : CasoAccionProteccion),
      c.impugnaSoloConstitucionalidadAbstracta = true → procedeAccionProteccionArt40_42 c = false := by
  intro c h; simp [procedeAccionProteccionArt40_42, h]

theorem thm_logjcc_incumplimiento_exige_reclamo_previo :
    ∀ (d : Dias), incumplimientoConfiguradoArt54 false d = false := by
  intro d; rfl

theorem thm_logjcc_inconstitucional_sin_diferimiento_inaplicable :
    normaAplicableTrasControlAbstractoArt95_96 true false = false ∧
    normaAplicableTrasControlAbstractoArt95_96 true true = true := by
  decide

example :
    calificacionOportunaArt13 ⟨24⟩ = true ∧
    calificacionOportunaArt13 ⟨25⟩ = false ∧
    audienciaOportunaArt13 ⟨3⟩ = true ∧
    audienciaOportunaArt13 ⟨4⟩ = false ∧
    evaluarApelacionGarantiaArt24 ⟨3⟩ false = .enTermino ∧
    evaluarApelacionGarantiaArt24 ⟨4⟩ false = .vencidoExtemporaneo ∧
    procedeAccionProteccionArt40_42 ⟨true, true, true, false, false⟩ = true ∧
    incumplimientoConfiguradoArt54 true ⟨39⟩ = false ∧
    incumplimientoConfiguradoArt54 true ⟨40⟩ = true ∧
    evaluarTerminoAEP_Art60 ⟨20⟩ false = .enTermino ∧
    evaluarTerminoAEP_Art60 ⟨21⟩ false = .vencidoExtemporaneo := by
  decide

end LeyesEc.Fase7B.NivelA.LOGJCC
