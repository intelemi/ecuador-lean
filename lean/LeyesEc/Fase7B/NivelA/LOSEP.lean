import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelA.LOSEP

Formalización artesanal profunda de la LOSEP: nepotismo (Art. 6), jornada ordinaria 8h/40h (Art. 25), vacaciones 30d/11m con tope 60d (Art. 29), régimen disciplinario (Art. 43) y autómata de prescripción de 90 días (Art. 92).

- Norma: **Ley Orgánica del Servicio Público (LOSEP)** (`ley-organica-del-servicio-publico`, `215/215` unidades)
- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `artesanal-neon` (formalización artesanal profunda en Lean 4.36.0 puro,
  0 pruebas pendientes, 0 postulados externos, 0 evaluación nativa externa, `0` constantes muertas, mutaciones `x-1/x/x+1`).
-/

namespace LeyesEc.Fase7B.NivelA.LOSEP

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-organica-del-servicio-publico"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .artesanalNeon

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 215
  , fechaVigenciaDesde := 20101006
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-4-1", "art-4-1-innum-1", "art-4-1-innum-2", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-24-innum-1", "art-24-1", "art-25", "art-25-innum-1", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-43-innum-1", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-49-innum-1", "art-49-innum-2", "art-49-innum-3", "art-49-innum-4", "art-49-innum-5", "art-49-innum-6", "art-49-innum-7", "art-49-innum-8", "art-49-innum-9", "art-49-innum-10", "art-49-innum-11", "art-49-innum-12", "art-49-innum-13", "art-49-innum-14", "art-49-innum-15", "art-49-innum-16", "art-49-innum-17", "art-49-innum-18", "art-49-innum-19", "art-49-innum-20", "art-49-innum-21", "art-49-innum-22", "art-49-innum-23", "art-49-innum-24", "art-49-innum-25", "art-49-innum-26", "art-49-innum-27", "art-49-innum-28", "art-49-innum-29", "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70", "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80", "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90", "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100", "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110", "art-111", "art-112", "art-113", "art-114", "art-115", "art-116", "art-117", "art-118", "art-119", "art-120", "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129", "art-130", "art-131", "art-132", "art-133", "art-134", "art-135", "art-136", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena", "disposicion-general-decima", "disposicion-general-decima-primera", "disposicion-general-decima-segunda", "disposicion-general-decima-tercera", "disposicion-general-decima-cuarta", "disposicion-general-decima-quinta", "disposicion-general-decima-sexta", "disposicion-general-decima-septima", "disposicion-general-decima-octava", "disposicion-general-decima-novena", "disposicion-general-vigesima", "disposicion-general-vigesima-primera", "disposicion-general-vigesima-segunda", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-duodecima", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta", "disposicion-final-primera", "disposicion-final-segunda", "disposicion-final-tercera", "disposicion-final-cuarta", "disposicion-derogatoria-unica" ]

/-- Art. 6 LOSEP: prohibición de nepotismo hasta 4to grado consanguinidad y 2do afinidad. -/
def gradoConsanguinidadMaxArt6 : Nat := 4
def gradoAfinidadMaxArt6 : Nat := 2

def incurreEnNepotismoArt6 (esConyugeOUnionHecho : Bool) (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  esConyugeOUnionHecho ||
  (gradoConsanguinidad > 0 && gradoConsanguinidad ≤ gradoConsanguinidadMaxArt6) ||
  (gradoAfinidad > 0 && gradoAfinidad ≤ gradoAfinidadMaxArt6)

/-- Art. 25 LOSEP: jornada ordinaria 8 horas diarias / 40 horas semanales. -/
def horasDiariasOrdinariasArt25 : Horas := ⟨8⟩
def horasSemanalesOrdinariasArt25 : Horas := ⟨40⟩

def cumpleJornadaOrdinariaArt25 (hDiarias hSemanales : Horas) : Bool :=
  decide (hDiarias.valor ≤ horasDiariasOrdinariasArt25.valor &&
          hSemanales.valor ≤ horasSemanalesOrdinariasArt25.valor)

/-- Art. 29 LOSEP: 30 días de vacaciones anuales tras 11 meses de servicio continuo,
    acumulables hasta 60 días. -/
def mesesMinimosVacacionesArt29 : Meses := ⟨11⟩
def diasVacacionesAnualesArt29 : Dias := ⟨30⟩
def topeAcumulacionVacacionesArt29 : Dias := ⟨60⟩

def derechoVacacionesAnualesArt29 (mesesContinuos : Meses) : Dias :=
  if mesesContinuos.valor ≥ mesesMinimosVacacionesArt29.valor then diasVacacionesAnualesArt29 else ⟨0⟩

def saldoVacacionesAcumuladoArt29 (previos nuevos : Dias) : Dias :=
  ⟨min (previos.valor + nuevos.valor) topeAcumulacionVacacionesArt29.valor⟩

/-- Art. 43 LOSEP: escala disciplinaria (amonestación escrita al acumular >= 2 verbales en un mes;
    multa <= 10% RMU = 1000 bps; suspensión <= 30 días). -/
def umbralVerbalesParaEscritaArt43 : Nat := 2
def topeMultaDisciplinariaBpsArt43 : PuntosBase := ⟨1000⟩
def topeSuspensionDiasArt43 : Dias := ⟨30⟩

def procedeAmonestacionEscritaPorReincidenciaArt43 (verbalesEnMismoMes : Nat) : Bool :=
  decide (verbalesEnMismoMes ≥ umbralVerbalesParaEscritaArt43)

def sancionPecuniariaValidaArt43 (rmu multa : CentavosUSD) : Bool :=
  decide (multa.valor ≤ aplicarPuntosBase rmu.valor topeMultaDisciplinariaBpsArt43)

def suspensionValidaArt43 (dias : Dias) : Bool :=
  decide (dias.valor ≤ topeSuspensionDiasArt43.valor)

/-- Art. 92 LOSEP: prescripción de acciones y potestad sancionadora en 90 días término. -/
def plazoPrescripcionDiasArt92 : Dias := ⟨90⟩

def evaluarPrescripcionLOSEPArt92 (diasDesdeNotificacion : Dias) (interrumpida : Bool) : EstadoPlazoProcesal :=
  evaluarCaducidadProcesal diasDesdeNotificacion plazoPrescripcionDiasArt92 interrumpida

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Título I DEL SERVICIO PÚBLICO > Capítulo Único PRINCIPIOS, ÁMBITO Y DISPOSICIONES FUNDAMEN).", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I DEL SERVICIO PÚBLICO > Capítulo Único PRINCIPIOS, ÁMBITO Y DISPOSICIONES FUNDAMEN).", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Unidad no operativa (modulado; Título I DEL SERVICIO PÚBLICO > Capítulo Único PRINCIPIOS, ÁMBITO Y DISPOSICIONES FUNDAMEN).", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I DEL SERVICIO PÚBLICO > Capítulo Único PRINCIPIOS, ÁMBITO Y DISPOSICIONES FUNDAMEN).", funcionesAsociadas := [] }
  , { unidadId := "art-4-1", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I DEL SERVICIO PÚBLICO > Capítulo Único PRINCIPIOS, ÁMBITO Y DISPOSICIONES FUNDAMEN).", funcionesAsociadas := [] }
  , { unidadId := "art-4-1-innum-1", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I DEL SERVICIO PÚBLICO > Capítulo Único PRINCIPIOS, ÁMBITO Y DISPOSICIONES FUNDAMEN).", funcionesAsociadas := [] }
  , { unidadId := "art-4-1-innum-2", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I DEL SERVICIO PÚBLICO > Capítulo Único PRINCIPIOS, ÁMBITO Y DISPOSICIONES FUNDAMEN).", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II DE LAS SERVIDORAS O SERVIDORES PÚBLICOS > Capítulo I DEL INGRESO AL SERVICIO PÚB).", funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .regla_derrotable, resumen := "Regla formalizada artesanalmente en Nivel A (Título II DE LAS SERVIDORAS O SERVIDORES PÚBLICOS > Capítulo II DEL NEPOTISMO, INHABILIDAD).", funcionesAsociadas := ["gradoAfinidadMaxArt6", "incurreEnNepotismoArt6"] }
  , { unidadId := "art-7", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II DE LAS SERVIDORAS O SERVIDORES PÚBLICOS > Capítulo II DEL NEPOTISMO, INHABILIDAD).", funcionesAsociadas := [] }
  , { unidadId := "art-8", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II DE LAS SERVIDORAS O SERVIDORES PÚBLICOS > Capítulo II DEL NEPOTISMO, INHABILIDAD).", funcionesAsociadas := [] }
  , { unidadId := "art-9", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II DE LAS SERVIDORAS O SERVIDORES PÚBLICOS > Capítulo II DEL NEPOTISMO, INHABILIDAD).", funcionesAsociadas := [] }
  , { unidadId := "art-10", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II DE LAS SERVIDORAS O SERVIDORES PÚBLICOS > Capítulo II DEL NEPOTISMO, INHABILIDAD).", funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II DE LAS SERVIDORAS O SERVIDORES PÚBLICOS > Capítulo II DEL NEPOTISMO, INHABILIDAD).", funcionesAsociadas := [] }
  , { unidadId := "art-12", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II DE LAS SERVIDORAS O SERVIDORES PÚBLICOS > Capítulo II DEL NEPOTISMO, INHABILIDAD).", funcionesAsociadas := [] }
  , { unidadId := "art-13", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II DE LAS SERVIDORAS O SERVIDORES PÚBLICOS > Capítulo II DEL NEPOTISMO, INHABILIDAD).", funcionesAsociadas := [] }
  , { unidadId := "art-14", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II DE LAS SERVIDORAS O SERVIDORES PÚBLICOS > Capítulo II DEL NEPOTISMO, INHABILIDAD).", funcionesAsociadas := [] }
  , { unidadId := "art-15", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II DE LAS SERVIDORAS O SERVIDORES PÚBLICOS > Capítulo III DEL EJERCICIO DE UN CARGO).", funcionesAsociadas := [] }
  , { unidadId := "art-16", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II DE LAS SERVIDORAS O SERVIDORES PÚBLICOS > Capítulo III DEL EJERCICIO DE UN CARGO).", funcionesAsociadas := [] }
  , { unidadId := "art-17", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II DE LAS SERVIDORAS O SERVIDORES PÚBLICOS > Capítulo III DEL EJERCICIO DE UN CARGO).", funcionesAsociadas := [] }
  , { unidadId := "art-18", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II DE LAS SERVIDORAS O SERVIDORES PÚBLICOS > Capítulo III DEL EJERCICIO DE UN CARGO).", funcionesAsociadas := [] }
  , { unidadId := "art-19", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II DE LAS SERVIDORAS O SERVIDORES PÚBLICOS > Capítulo III DEL EJERCICIO DE UN CARGO).", funcionesAsociadas := [] }
  , { unidadId := "art-20", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II DE LAS SERVIDORAS O SERVIDORES PÚBLICOS > Capítulo III DEL EJERCICIO DE UN CARGO).", funcionesAsociadas := [] }
  , { unidadId := "art-21", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II DE LAS SERVIDORAS O SERVIDORES PÚBLICOS > Capítulo III DEL EJERCICIO DE UN CARGO).", funcionesAsociadas := [] }
  , { unidadId := "art-22", categoria := .estandar_abierto { unidadId := "art-22", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Ministerio del Trabajo (MDT) y UATH institucional" }, resumen := "Estándar abierto en Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo I DE LOS DE.", funcionesAsociadas := [] }
  , { unidadId := "art-23", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo I DE LOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-24", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo I DE LOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-24-innum-1", categoria := .no_operativa, resumen := "Unidad no operativa (inconstitucional; Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo I DE LOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-24-1", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo I DE LOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo I DE LOS DE).", funcionesAsociadas := ["horasSemanalesOrdinariasArt25", "cumpleJornadaOrdinariaArt25"] }
  , { unidadId := "art-25-innum-1", categoria := .no_operativa, resumen := "Unidad no operativa (modulado; Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo I DE LOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-26", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo II DE LAS L).", funcionesAsociadas := [] }
  , { unidadId := "art-27", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo II DE LAS L).", funcionesAsociadas := [] }
  , { unidadId := "art-28", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo II DE LAS L).", funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .regla_derrotable, resumen := "Regla formalizada artesanalmente en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo II DE LAS L).", funcionesAsociadas := ["topeAcumulacionVacacionesArt29", "derechoVacacionesAnualesArt29", "saldoVacacionesAcumuladoArt29"] }
  , { unidadId := "art-30", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo II DE LAS L).", funcionesAsociadas := [] }
  , { unidadId := "art-31", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo II DE LAS L).", funcionesAsociadas := [] }
  , { unidadId := "art-32", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo II DE LAS L).", funcionesAsociadas := [] }
  , { unidadId := "art-33", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo II DE LAS L).", funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo II DE LAS L).", funcionesAsociadas := [] }
  , { unidadId := "art-35", categoria := .definicion, resumen := "Definición o clasificación conceptual (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo III DEL TRA).", funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo III DEL TRA).", funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo III DEL TRA).", funcionesAsociadas := [] }
  , { unidadId := "art-38", categoria := .definicion, resumen := "Definición o clasificación conceptual (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo III DEL TRA).", funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo III DEL TRA).", funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo III DEL TRA).", funcionesAsociadas := [] }
  , { unidadId := "art-41", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo IV DEL RÉGI).", funcionesAsociadas := [] }
  , { unidadId := "art-42", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo IV DEL RÉGI).", funcionesAsociadas := [] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo IV DEL RÉGI).", funcionesAsociadas := ["topeSuspensionDiasArt43", "procedeAmonestacionEscritaPorReincidenciaArt43", "sancionPecuniariaValidaArt43", "suspensionValidaArt43"] }
  , { unidadId := "art-43-innum-1", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo IV DEL RÉGI).", funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo IV DEL RÉGI).", funcionesAsociadas := [] }
  , { unidadId := "art-45", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo IV DEL RÉGI).", funcionesAsociadas := [] }
  , { unidadId := "art-46", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo IV DEL RÉGI).", funcionesAsociadas := [] }
  , { unidadId := "art-47", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo V CESACIÓN ).", funcionesAsociadas := [] }
  , { unidadId := "art-48", categoria := .no_operativa, resumen := "Unidad no operativa (modulado; Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo V CESACIÓN ).", funcionesAsociadas := [] }
  , { unidadId := "art-49", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DEL RÉGIMEN INTERNO DE ADMINISTRACIÓN DEL TALENTO HUMANO > Capítulo V CESACIÓN ).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-1", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo I DE LA ORGANIZACIÓN DE SE).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-2", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo I DE LA ORGANIZACIÓN DE SE).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-3", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo I DE LA ORGANIZACIÓN DE SE).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-4", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo I DE LA ORGANIZACIÓN DE SE).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-5", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo I DE LA ORGANIZACIÓN DE SE).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-6", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo I DE LA ORGANIZACIÓN DE SE).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-7", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo I DE LA ORGANIZACIÓN DE SE).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-8", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo I DE LA ORGANIZACIÓN DE SE).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-9", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo I DE LA ORGANIZACIÓN DE SE).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-10", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo I DE LA ORGANIZACIÓN DE SE).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-11", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo I DE LA ORGANIZACIÓN DE SE).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-12", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo I DE LA ORGANIZACIÓN DE SE).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-13", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo II DEL DERECHO DE ORGANIZA).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-14", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo II DEL DERECHO DE ORGANIZA).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-15", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo II DEL DERECHO DE ORGANIZA).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-16", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo II DEL DERECHO DE ORGANIZA).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-17", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo III DE LA HUELGA).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-18", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo III DE LA HUELGA).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-19", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo III DE LA HUELGA).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-20", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo III DE LA HUELGA).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-21", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo III DE LA HUELGA).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-22", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo III DE LA HUELGA).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-23", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo III DE LA HUELGA).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-24", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo III DE LA HUELGA).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-25", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo III DE LA HUELGA).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-26", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo III DE LA HUELGA).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-27", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo IV DE LA RESOLUCIÓN DE CON).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-28", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo IV DE LA RESOLUCIÓN DE CON).", funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-29", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título (...) DEL DERECHO DE ORGANIZACIÓN Y LA HUELGA > Capítulo IV DE LA RESOLUCIÓN DE CON).", funcionesAsociadas := [] }
  , { unidadId := "art-50", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA ADMINISTRACIÓN DEL TALENTO HUMANO DE LAS Y LOS SERVIDORES PÚBLICOS > Capít).", funcionesAsociadas := [] }
  , { unidadId := "art-51", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA ADMINISTRACIÓN DEL TALENTO HUMANO DE LAS Y LOS SERVIDORES PÚBLICOS > Capít).", funcionesAsociadas := [] }
  , { unidadId := "art-52", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LA ADMINISTRACIÓN DEL TALENTO HUMANO DE LAS Y LOS SERVIDORES PÚBLICOS > Capít).", funcionesAsociadas := [] }
  , { unidadId := "art-53", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo I SISTEMA INTEGRADO DE).", funcionesAsociadas := [] }
  , { unidadId := "art-54", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo I SISTEMA INTEGRADO DE).", funcionesAsociadas := [] }
  , { unidadId := "art-55", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo II DEL SUBSISTEMA DE P).", funcionesAsociadas := [] }
  , { unidadId := "art-56", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo II DEL SUBSISTEMA DE P).", funcionesAsociadas := [] }
  , { unidadId := "art-57", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo II DEL SUBSISTEMA DE P).", funcionesAsociadas := [] }
  , { unidadId := "art-58", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo II DEL SUBSISTEMA DE P).", funcionesAsociadas := [] }
  , { unidadId := "art-59", categoria := .estandar_abierto { unidadId := "art-59", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Ministerio del Trabajo (MDT) y UATH institucional" }, resumen := "Estándar abierto en Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo II DEL SUBSISTEMA DE P.", funcionesAsociadas := [] }
  , { unidadId := "art-60", categoria := .no_operativa, resumen := "Unidad no operativa (modulado; Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo II DEL SUBSISTEMA DE P).", funcionesAsociadas := [] }
  , { unidadId := "art-61", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo III DEL SUBSISTEMA DE ).", funcionesAsociadas := [] }
  , { unidadId := "art-62", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo III DEL SUBSISTEMA DE ).", funcionesAsociadas := [] }
  , { unidadId := "art-63", categoria := .estandar_abierto { unidadId := "art-63", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Ministerio del Trabajo (MDT) y UATH institucional" }, resumen := "Estándar abierto en Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo IV DEL SUBSISTEMA DE S.", funcionesAsociadas := [] }
  , { unidadId := "art-64", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo IV DEL SUBSISTEMA DE S).", funcionesAsociadas := [] }
  , { unidadId := "art-65", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo IV DEL SUBSISTEMA DE S).", funcionesAsociadas := [] }
  , { unidadId := "art-66", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo IV DEL SUBSISTEMA DE S).", funcionesAsociadas := [] }
  , { unidadId := "art-67", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo IV DEL SUBSISTEMA DE S).", funcionesAsociadas := [] }
  , { unidadId := "art-68", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo IV DEL SUBSISTEMA DE S).", funcionesAsociadas := [] }
  , { unidadId := "art-69", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo V DE LA FORMACIÓN Y LA).", funcionesAsociadas := [] }
  , { unidadId := "art-70", categoria := .estandar_abierto { unidadId := "art-70", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Ministerio del Trabajo (MDT) y UATH institucional" }, resumen := "Estándar abierto en Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo V DE LA FORMACIÓN Y LA.", funcionesAsociadas := [] }
  , { unidadId := "art-71", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo V DE LA FORMACIÓN Y LA).", funcionesAsociadas := [] }
  , { unidadId := "art-72", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo V DE LA FORMACIÓN Y LA).", funcionesAsociadas := [] }
  , { unidadId := "art-73", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo V DE LA FORMACIÓN Y LA).", funcionesAsociadas := [] }
  , { unidadId := "art-74", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo V DE LA FORMACIÓN Y LA).", funcionesAsociadas := [] }
  , { unidadId := "art-75", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo V DE LA FORMACIÓN Y LA).", funcionesAsociadas := [] }
  , { unidadId := "art-76", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo VI DEL SUBSISTEMA DE E).", funcionesAsociadas := [] }
  , { unidadId := "art-77", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo VI DEL SUBSISTEMA DE E).", funcionesAsociadas := [] }
  , { unidadId := "art-78", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo VI DEL SUBSISTEMA DE E).", funcionesAsociadas := [] }
  , { unidadId := "art-79", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo VI DEL SUBSISTEMA DE E).", funcionesAsociadas := [] }
  , { unidadId := "art-80", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LA ADMINISTRACIÓN TÉCNICA DEL TALENTO HUMANO > Capítulo VI DEL SUBSISTEMA DE E).", funcionesAsociadas := [] }
  , { unidadId := "art-81", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI DE LA CARRERA DEL SERVICIO PÚBLICO > Capítulo I GENERALIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-82", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI DE LA CARRERA DEL SERVICIO PÚBLICO > Capítulo I GENERALIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-83", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI DE LA CARRERA DEL SERVICIO PÚBLICO > Capítulo I GENERALIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI DE LA CARRERA DEL SERVICIO PÚBLICO > Capítulo I GENERALIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-85", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI DE LA CARRERA DEL SERVICIO PÚBLICO > Capítulo I GENERALIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-86", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI DE LA CARRERA DEL SERVICIO PÚBLICO > Capítulo II DEL INGRESO A LA CARRERA DEL SE).", funcionesAsociadas := [] }
  , { unidadId := "art-87", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI DE LA CARRERA DEL SERVICIO PÚBLICO > Capítulo II DEL INGRESO A LA CARRERA DEL SE).", funcionesAsociadas := [] }
  , { unidadId := "art-88", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI DE LA CARRERA DEL SERVICIO PÚBLICO > Capítulo II DEL INGRESO A LA CARRERA DEL SE).", funcionesAsociadas := [] }
  , { unidadId := "art-89", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI DE LA CARRERA DEL SERVICIO PÚBLICO > Capítulo II DEL INGRESO A LA CARRERA DEL SE).", funcionesAsociadas := [] }
  , { unidadId := "art-90", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DEL EJERCICIO DE LAS ACCIONES Y PRESCRIPCIONES > Capítulo I DEL EJERCICIO DE LA).", funcionesAsociadas := [] }
  , { unidadId := "art-91", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DEL EJERCICIO DE LAS ACCIONES Y PRESCRIPCIONES > Capítulo II DE LA CADUCIDAD Y ).", funcionesAsociadas := [] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título VII DEL EJERCICIO DE LAS ACCIONES Y PRESCRIPCIONES > Capítulo II DE LA CADUCIDAD Y ).", funcionesAsociadas := ["plazoPrescripcionDiasArt92", "evaluarPrescripcionLOSEPArt92"] }
  , { unidadId := "art-93", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VII DEL EJERCICIO DE LAS ACCIONES Y PRESCRIPCIONES > Capítulo II DE LA CADUCIDAD Y ).", funcionesAsociadas := [] }
  , { unidadId := "art-94", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VIII DEL ÁMBITO Y OBJETO DE LAS REMUNERACIONES E INDEMNIZACIONES DEL SECTOR PÚBLICO).", funcionesAsociadas := [] }
  , { unidadId := "art-95", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VIII DEL ÁMBITO Y OBJETO DE LAS REMUNERACIONES E INDEMNIZACIONES DEL SECTOR PÚBLICO).", funcionesAsociadas := [] }
  , { unidadId := "art-96", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo I UNIFICACIÓN DE LAS REMUNERACIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-97", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo I UNIFICACIÓN DE LAS REMUNERACIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-98", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo I UNIFICACIÓN DE LAS REMUNERACIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-99", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo I UNIFICACIÓN DE LAS REMUNERACIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-100", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo I UNIFICACIÓN DE LAS REMUNERACIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-101", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo I UNIFICACIÓN DE LAS REMUNERACIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-102", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo I UNIFICACIÓN DE LAS REMUNERACIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-103", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-104", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-105", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-106", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-107", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-108", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-109", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-110", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-111", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-112", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-113", categoria := .estandar_abierto { unidadId := "art-113", conceptoIndeterminado := "Desarrollo operativo diferido a reglamento o norma técnica secundaria", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Ministerio del Trabajo (MDT) y UATH institucional" }, resumen := "Estándar abierto en Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS.", funcionesAsociadas := [] }
  , { unidadId := "art-114", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-115", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-116", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-117", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-118", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-119", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-120", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-121", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-122", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-123", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-124", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-125", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-126", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-127", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-128", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-129", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-130", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IX DE LAS REMUNERACIONES > Capítulo II RÉGIMEN DE REMUNERACIONES Y DE LOS INGRESOS ).", funcionesAsociadas := [] }
  , { unidadId := "art-131", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título X ORGANISMOS DE GESTIÓN, CONTROL Y REGULACIÓN DE LAS REMUNERACIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-132", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título X ORGANISMOS DE GESTIÓN, CONTROL Y REGULACIÓN DE LAS REMUNERACIONES > Capítulo I DE).", funcionesAsociadas := [] }
  , { unidadId := "art-133", categoria := .no_operativa, resumen := "Unidad no operativa (derogado; Título X ORGANISMOS DE GESTIÓN, CONTROL Y REGULACIÓN DE LAS REMUNERACIONES > Capítulo I DE).", funcionesAsociadas := [] }
  , { unidadId := "art-134", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título XI INCUMPLIMIENTO Y SANCIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-135", categoria := .no_operativa, resumen := "Unidad no operativa (modulado; Título XII DE LAS PENSIONES VITALICIAS DE PRESIDENTES Y VICEPRESIDENTES CONSTITUCIONALES D).", funcionesAsociadas := [] }
  , { unidadId := "art-136", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título XII DE LAS PENSIONES VITALICIAS DE PRESIDENTES Y VICEPRESIDENTES CONSTITUCIONALES D).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-sexta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-septima", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-octava", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-novena", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-primera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-segunda", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-tercera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-cuarta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-quinta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-sexta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-septima", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-octava", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-novena", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesima", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesima-primera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesima-segunda", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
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
  , { unidadId := "disposicion-transitoria-decima-primera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-duodecima", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-sexta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-primera", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones finales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-segunda", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones finales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-tercera", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones finales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-cuarta", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposiciones finales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-unica", categoria := .no_operativa, resumen := "Unidad no operativa (vigente; Disposición derogatoria).", funcionesAsociadas := [] }
  ]

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_losep_vacaciones_acotadas_60 :
    ∀ (p n : Dias), (saldoVacacionesAcumuladoArt29 p n).valor ≤ 60 := by
  intro p n
  unfold saldoVacacionesAcumuladoArt29 topeAcumulacionVacacionesArt29
  dsimp; omega

theorem thm_losep_conyuge_siempre_nepotismo :
    ∀ (gc ga : Nat), incurreEnNepotismoArt6 true gc ga = true := by
  intro gc ga; rfl

theorem thm_losep_prescripcion_interrumpida_vigente :
    ∀ (d : Dias), evaluarPrescripcionLOSEPArt92 d true = .enTermino := by
  intro d; rfl

theorem thm_losep_multa_cero_siempre_valida :
    ∀ (rmu : CentavosUSD), sancionPecuniariaValidaArt43 rmu ⟨0⟩ = true := by
  intro rmu
  unfold sancionPecuniariaValidaArt43
  simp

theorem thm_losep_jornada_excedida_invalida :
    ∀ (hd hs : Horas), hd.valor > 8 → cumpleJornadaOrdinariaArt25 hd hs = false := by
  intro hd hs h
  unfold cumpleJornadaOrdinariaArt25 horasDiariasOrdinariasArt25
  have h1 : ¬(hd.valor ≤ 8) := by omega
  simp [h1]

example :
    incurreEnNepotismoArt6 false 4 0 = true ∧
    incurreEnNepotismoArt6 false 5 0 = false ∧
    incurreEnNepotismoArt6 false 0 2 = true ∧
    incurreEnNepotismoArt6 false 0 3 = false ∧
    cumpleJornadaOrdinariaArt25 ⟨8⟩ ⟨40⟩ = true ∧
    cumpleJornadaOrdinariaArt25 ⟨9⟩ ⟨40⟩ = false ∧
    cumpleJornadaOrdinariaArt25 ⟨8⟩ ⟨41⟩ = false ∧
    derechoVacacionesAnualesArt29 ⟨10⟩ = ⟨0⟩ ∧
    derechoVacacionesAnualesArt29 ⟨11⟩ = ⟨30⟩ ∧
    saldoVacacionesAcumuladoArt29 ⟨40⟩ ⟨30⟩ = ⟨60⟩ ∧
    saldoVacacionesAcumuladoArt29 ⟨29⟩ ⟨30⟩ = ⟨59⟩ ∧
    procedeAmonestacionEscritaPorReincidenciaArt43 1 = false ∧
    procedeAmonestacionEscritaPorReincidenciaArt43 2 = true ∧
    sancionPecuniariaValidaArt43 ⟨100000⟩ ⟨10000⟩ = true ∧
    sancionPecuniariaValidaArt43 ⟨100000⟩ ⟨10001⟩ = false ∧
    suspensionValidaArt43 ⟨30⟩ = true ∧
    suspensionValidaArt43 ⟨31⟩ = false ∧
    evaluarPrescripcionLOSEPArt92 ⟨89⟩ false = .enTermino ∧
    evaluarPrescripcionLOSEPArt92 ⟨90⟩ false = .caducado := by
  decide

end LeyesEc.Fase7B.NivelA.LOSEP
