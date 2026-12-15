import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelA.LOSNCP

Formalización artesanal profunda de la LOSNCP (texto vigente 2025/2026): umbral de ínfima cuantía USD 10.000 (Art. 50), licitación (Art. 48), feria inclusiva (Art. 51), detección de fraccionamiento indebido, inhabilidades (Art. 75), garantías y autómata de terminación unilateral.

- Norma: **Ley Orgánica del Sistema Nacional de Contratación Pública (LOSNCP)** (`ley-organica-del-sistema-nacional-de-contratacion-publica`, `139/139` unidades)
- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `artesanal-neon` (formalización artesanal profunda en Lean 4.36.0 puro,
  0 pruebas pendientes, 0 postulados externos, 0 evaluación nativa externa, `0` constantes muertas, mutaciones `x-1/x/x+1`).
-/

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
  , { unidadId := "art-2", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I GENERALIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .estandar_abierto { unidadId := "art-3", conceptoIndeterminado := "Interés público/general/superior de ponderación cualitativa", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Servicio Nacional de Contratación Pública (SERCOP)" }, resumen := "Estándar abierto en Título I GENERALIDADES.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título I GENERALIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .definicion, resumen := "Definición o clasificación conceptual (Título I GENERALIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II SISTEMA NACIONAL DE CONTRATACIÓN PÚBLICA > Capítulo I DEL SISTEMA Y SUS ÓRGANOS).", funcionesAsociadas := [] }
  , { unidadId := "art-7", categoria := .estandar_abierto { unidadId := "art-7", conceptoIndeterminado := "Estándar cualitativo abierto de gestión o diligencia", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Servicio Nacional de Contratación Pública (SERCOP)" }, resumen := "Estándar abierto en Título II SISTEMA NACIONAL DE CONTRATACIÓN PÚBLICA > Capítulo I DEL SISTEMA Y SUS ÓRGANOS.", funcionesAsociadas := [] }
  , { unidadId := "art-8", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II SISTEMA NACIONAL DE CONTRATACIÓN PÚBLICA > Capítulo I DEL SISTEMA Y SUS ÓRGANOS).", funcionesAsociadas := [] }
  , { unidadId := "art-9", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II SISTEMA NACIONAL DE CONTRATACIÓN PÚBLICA > Capítulo I DEL SISTEMA Y SUS ÓRGANOS).", funcionesAsociadas := [] }
  , { unidadId := "art-10", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II SISTEMA NACIONAL DE CONTRATACIÓN PÚBLICA > Capítulo I DEL SISTEMA Y SUS ÓRGANOS).", funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II SISTEMA NACIONAL DE CONTRATACIÓN PÚBLICA > Capítulo I DEL SISTEMA Y SUS ÓRGANOS).", funcionesAsociadas := [] }
  , { unidadId := "art-12", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II SISTEMA NACIONAL DE CONTRATACIÓN PÚBLICA > Capítulo I DEL SISTEMA Y SUS ÓRGANOS).", funcionesAsociadas := [] }
  , { unidadId := "art-13", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II SISTEMA NACIONAL DE CONTRATACIÓN PÚBLICA > Capítulo II CONTROL, MONITOREO Y EVAL).", funcionesAsociadas := [] }
  , { unidadId := "art-14", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II SISTEMA NACIONAL DE CONTRATACIÓN PÚBLICA > Capítulo II CONTROL, MONITOREO Y EVAL).", funcionesAsociadas := [] }
  , { unidadId := "art-15", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II SISTEMA NACIONAL DE CONTRATACIÓN PÚBLICA > Capítulo II CONTROL, MONITOREO Y EVAL).", funcionesAsociadas := [] }
  , { unidadId := "art-16", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II SISTEMA NACIONAL DE CONTRATACIÓN PÚBLICA > Capítulo II CONTROL, MONITOREO Y EVAL).", funcionesAsociadas := [] }
  , { unidadId := "art-17", categoria := .estandar_abierto { unidadId := "art-17", conceptoIndeterminado := "Estándar cualitativo abierto de gestión o diligencia", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Servicio Nacional de Contratación Pública (SERCOP)" }, resumen := "Estándar abierto en Título II SISTEMA NACIONAL DE CONTRATACIÓN PÚBLICA > Capítulo III DE LAS HERRAMIENTAS DEL.", funcionesAsociadas := [] }
  , { unidadId := "art-18", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II SISTEMA NACIONAL DE CONTRATACIÓN PÚBLICA > Capítulo III DE LAS HERRAMIENTAS DEL ).", funcionesAsociadas := [] }
  , { unidadId := "art-19", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II SISTEMA NACIONAL DE CONTRATACIÓN PÚBLICA > Capítulo III DE LAS HERRAMIENTAS DEL ).", funcionesAsociadas := [] }
  , { unidadId := "art-20", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II SISTEMA NACIONAL DE CONTRATACIÓN PÚBLICA > Capítulo III DE LAS HERRAMIENTAS DEL ).", funcionesAsociadas := [] }
  , { unidadId := "art-21", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título II SISTEMA NACIONAL DE CONTRATACIÓN PÚBLICA > Capítulo III DE LAS HERRAMIENTAS DEL ).", funcionesAsociadas := [] }
  , { unidadId := "art-22", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo I NORMAS COMUNES A TODOS LOS PROCEDIMIENTOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-23", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo I NORMAS COMUNES A TODOS LOS PROCEDIMIENTOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-24", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo I NORMAS COMUNES A TODOS LOS PROCEDIMIENTOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-25", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo I NORMAS COMUNES A TODOS LOS PROCEDIMIENTOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-26", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo I NORMAS COMUNES A TODOS LOS PROCEDIMIENTOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-27", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo I NORMAS COMUNES A TODOS LOS PROCEDIMIENTOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-28", categoria := .estandar_abierto { unidadId := "art-28", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Servicio Nacional de Contratación Pública (SERCOP)" }, resumen := "Estándar abierto en Título III DE LOS PROCEDIMIENTOS > Capítulo I NORMAS COMUNES A TODOS LOS PROCEDIMIENTOS DE.", funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo I NORMAS COMUNES A TODOS LOS PROCEDIMIENTOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo I NORMAS COMUNES A TODOS LOS PROCEDIMIENTOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-31", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo I NORMAS COMUNES A TODOS LOS PROCEDIMIENTOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-32", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo I NORMAS COMUNES A TODOS LOS PROCEDIMIENTOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-33", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo I NORMAS COMUNES A TODOS LOS PROCEDIMIENTOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo I NORMAS COMUNES A TODOS LOS PROCEDIMIENTOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-35", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo I NORMAS COMUNES A TODOS LOS PROCEDIMIENTOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-35-1", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo I NORMAS COMUNES A TODOS LOS PROCEDIMIENTOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo I NORMAS COMUNES A TODOS LOS PROCEDIMIENTOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo I NORMAS COMUNES A TODOS LOS PROCEDIMIENTOS DE).", funcionesAsociadas := [] }
  , { unidadId := "art-38", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo II RÉGIMEN ESPECIAL).", funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo III RÉGIMEN COMÚN > Sección I CONSULTORÍA).", funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo III RÉGIMEN COMÚN > Sección I CONSULTORÍA).", funcionesAsociadas := [] }
  , { unidadId := "art-41", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo III RÉGIMEN COMÚN > Sección I CONSULTORÍA).", funcionesAsociadas := [] }
  , { unidadId := "art-42", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo III RÉGIMEN COMÚN > Sección I CONSULTORÍA).", funcionesAsociadas := [] }
  , { unidadId := "art-43", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo III RÉGIMEN COMÚN > Sección II COMPRAS POR CAT).", funcionesAsociadas := [] }
  , { unidadId := "art-44", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo III RÉGIMEN COMÚN > Sección II COMPRAS POR CAT).", funcionesAsociadas := [] }
  , { unidadId := "art-45", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo III RÉGIMEN COMÚN > Sección II COMPRAS POR CAT).", funcionesAsociadas := [] }
  , { unidadId := "art-46", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo III RÉGIMEN COMÚN > Sección II COMPRAS POR CAT).", funcionesAsociadas := [] }
  , { unidadId := "art-47", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo III RÉGIMEN COMÚN > Sección III SUBASTA INVERS).", funcionesAsociadas := [] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo III RÉGIMEN COMÚN > Sección IV LICITACIÓN).", funcionesAsociadas := ["seleccionarProcedimientoArt48_51"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo III RÉGIMEN COMÚN > Sección IV LICITACIÓN).", funcionesAsociadas := ["seleccionarProcedimientoArt48_51"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo III RÉGIMEN COMÚN > Sección V ÍNFIMA CUANTÍA).", funcionesAsociadas := ["seleccionarProcedimientoArt48_51"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo III RÉGIMEN COMÚN > Sección VI FERIA INCLUSIVA).", funcionesAsociadas := ["seleccionarProcedimientoArt48_51"] }
  , { unidadId := "art-52", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES).", funcionesAsociadas := [] }
  , { unidadId := "art-53", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección I COMPR).", funcionesAsociadas := [] }
  , { unidadId := "art-54", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección II CONT).", funcionesAsociadas := [] }
  , { unidadId := "art-55", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección II CONT).", funcionesAsociadas := [] }
  , { unidadId := "art-56", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección II CONT).", funcionesAsociadas := [] }
  , { unidadId := "art-57", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección II CONT).", funcionesAsociadas := [] }
  , { unidadId := "art-58", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección III CON).", funcionesAsociadas := [] }
  , { unidadId := "art-59", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección III CON).", funcionesAsociadas := [] }
  , { unidadId := "art-60", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección III CON).", funcionesAsociadas := [] }
  , { unidadId := "art-61", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección IV ADQU).", funcionesAsociadas := [] }
  , { unidadId := "art-62", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección IV ADQU).", funcionesAsociadas := [] }
  , { unidadId := "art-63", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección IV ADQU).", funcionesAsociadas := [] }
  , { unidadId := "art-64", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección IV ADQU).", funcionesAsociadas := [] }
  , { unidadId := "art-65", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección IV ADQU).", funcionesAsociadas := [] }
  , { unidadId := "art-66", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección IV ADQU).", funcionesAsociadas := [] }
  , { unidadId := "art-67", categoria := .estandar_abierto { unidadId := "art-67", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Servicio Nacional de Contratación Pública (SERCOP)" }, resumen := "Estándar abierto en Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección IV ADQU.", funcionesAsociadas := [] }
  , { unidadId := "art-68", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección IV ADQU).", funcionesAsociadas := [] }
  , { unidadId := "art-69", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección IV ADQU).", funcionesAsociadas := [] }
  , { unidadId := "art-70", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección IV ADQU).", funcionesAsociadas := [] }
  , { unidadId := "art-71", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección IV ADQU).", funcionesAsociadas := [] }
  , { unidadId := "art-72", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección IV ADQU).", funcionesAsociadas := [] }
  , { unidadId := "art-73", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título III DE LOS PROCEDIMIENTOS > Capítulo IV PROCEDIMIENTOS ESPECIALES > Sección V ARREN).", funcionesAsociadas := [] }
  , { unidadId := "art-74", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo I DE LAS CAPACIDADES, INHABILIDADES O NULIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Regla formalizada artesanalmente en Nivel A (Título IV DE LOS CONTRATOS > Capítulo I DE LAS CAPACIDADES, INHABILIDADES O NULIDADES).", funcionesAsociadas := ["habilitadoParaContratarArt75"] }
  , { unidadId := "art-76", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo I DE LAS CAPACIDADES, INHABILIDADES O NULIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-77", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo I DE LAS CAPACIDADES, INHABILIDADES O NULIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-78", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo I DE LAS CAPACIDADES, INHABILIDADES O NULIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-79", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo II DE LOS REQUISITOS Y FORMA DE LOS CONTRATOS).", funcionesAsociadas := [] }
  , { unidadId := "art-80", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo II DE LOS REQUISITOS Y FORMA DE LOS CONTRATOS).", funcionesAsociadas := [] }
  , { unidadId := "art-81", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo II DE LOS REQUISITOS Y FORMA DE LOS CONTRATOS).", funcionesAsociadas := [] }
  , { unidadId := "art-82", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo II DE LOS REQUISITOS Y FORMA DE LOS CONTRATOS).", funcionesAsociadas := [] }
  , { unidadId := "art-83", categoria := .estandar_abierto { unidadId := "art-83", conceptoIndeterminado := "Estándar cualitativo de proporcionalidad, razonabilidad o buena fe", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Servicio Nacional de Contratación Pública (SERCOP)" }, resumen := "Estándar abierto en Título IV DE LOS CONTRATOS > Capítulo II DE LOS REQUISITOS Y FORMA DE LOS CONTRATOS.", funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo III DE LAS GARANTÍAS).", funcionesAsociadas := [] }
  , { unidadId := "art-85", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo III DE LAS GARANTÍAS).", funcionesAsociadas := [] }
  , { unidadId := "art-86", categoria := .estandar_abierto { unidadId := "art-86", conceptoIndeterminado := "Estándar cualitativo abierto de gestión o diligencia", motivoAbstencion := "Estándar cualitativo o remisión abierta sin umbral determinista en el texto vigente.", autoridadInterprete := "Servicio Nacional de Contratación Pública (SERCOP)" }, resumen := "Estándar abierto en Título IV DE LOS CONTRATOS > Capítulo III DE LAS GARANTÍAS.", funcionesAsociadas := [] }
  , { unidadId := "art-87", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo III DE LAS GARANTÍAS).", funcionesAsociadas := [] }
  , { unidadId := "art-88", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo III DE LAS GARANTÍAS).", funcionesAsociadas := [] }
  , { unidadId := "art-89", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo III DE LAS GARANTÍAS).", funcionesAsociadas := [] }
  , { unidadId := "art-90", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo IV DE LA CESIÓN Y SUBCONTRATACIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-91", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo IV DE LA CESIÓN Y SUBCONTRATACIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-92", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo V DE LA ADMINISTRACIÓN Y FISCALIZACIÓN DEL CONTRATO).", funcionesAsociadas := [] }
  , { unidadId := "art-93", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo VI DE LAS RECEPCIONES Y LA LIQUIDACIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-94", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo VI DE LAS RECEPCIONES Y LA LIQUIDACIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-95", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo VI DE LAS RECEPCIONES Y LA LIQUIDACIÓN).", funcionesAsociadas := [] }
  , { unidadId := "art-96", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo VII DEL REAJUSTE DE PRECIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-97", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo VII DEL REAJUSTE DE PRECIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-98", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo VII DEL REAJUSTE DE PRECIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-99", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo VIII DE LOS CONTRATOS COMPLEMENTARIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-100", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo VIII DE LOS CONTRATOS COMPLEMENTARIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-101", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo VIII DE LOS CONTRATOS COMPLEMENTARIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-102", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo VIII DE LOS CONTRATOS COMPLEMENTARIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-103", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo VIII DE LOS CONTRATOS COMPLEMENTARIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-104", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo VIII DE LOS CONTRATOS COMPLEMENTARIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-105", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo VIII DE LOS CONTRATOS COMPLEMENTARIOS).", funcionesAsociadas := [] }
  , { unidadId := "art-106", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo IX DE LA TERMINACIÓN DE LOS CONTRATOS).", funcionesAsociadas := [] }
  , { unidadId := "art-107", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo IX DE LA TERMINACIÓN DE LOS CONTRATOS).", funcionesAsociadas := [] }
  , { unidadId := "art-108", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo IX DE LA TERMINACIÓN DE LOS CONTRATOS).", funcionesAsociadas := [] }
  , { unidadId := "art-109", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo IX DE LA TERMINACIÓN DE LOS CONTRATOS).", funcionesAsociadas := [] }
  , { unidadId := "art-110", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo IX DE LA TERMINACIÓN DE LOS CONTRATOS).", funcionesAsociadas := [] }
  , { unidadId := "art-111", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo IX DE LA TERMINACIÓN DE LOS CONTRATOS).", funcionesAsociadas := [] }
  , { unidadId := "art-112", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo X RESPONSABILIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-113", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo X RESPONSABILIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-114", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título IV DE LOS CONTRATOS > Capítulo X RESPONSABILIDADES).", funcionesAsociadas := [] }
  , { unidadId := "art-115", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LAS RECLAMACIONES Y CONTROVERSIAS > Capítulo I DE LAS RECLAMACIONES Y RECURSOS).", funcionesAsociadas := [] }
  , { unidadId := "art-116", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LAS RECLAMACIONES Y CONTROVERSIAS > Capítulo I DE LAS RECLAMACIONES Y RECURSOS).", funcionesAsociadas := [] }
  , { unidadId := "art-117", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LAS RECLAMACIONES Y CONTROVERSIAS > Capítulo II DE LA SOLUCIÓN DE CONTROVERSIA).", funcionesAsociadas := [] }
  , { unidadId := "art-118", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título V DE LAS RECLAMACIONES Y CONTROVERSIAS > Capítulo II DE LA SOLUCIÓN DE CONTROVERSIA).", funcionesAsociadas := [] }
  , { unidadId := "art-119", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI DE LAS INFRACCIONES Y SANCIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-120", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI DE LAS INFRACCIONES Y SANCIONES).", funcionesAsociadas := [] }
  , { unidadId := "art-121", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Título VI DE LAS INFRACCIONES Y SANCIONES).", funcionesAsociadas := [] }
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
  , { unidadId := "disposicion-general-novena-contribucion-mejoras", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones generales).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .pendiente_granular, resumen := "Unidad operativa estructural pendiente de expansión granular individual en Nivel A (Disposiciones transitorias).", funcionesAsociadas := [] }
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

end LeyesEc.Fase7B.NivelA.LOSNCP
