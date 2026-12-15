-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.LeyesRestantes.Base4D
import LeyesEc.Corpus.C03
import LeyesEc.Corpus.C06
import LeyesEc.Corpus.C13
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C16
import LeyesEc.Corpus.C17
import LeyesEc.Corpus.C19
import LeyesEc.Corpus.C20
import LeyesEc.Corpus.C21

/-!
# LeyesEc.Fase4.LeyesRestantes.A1Restantes — 10 leyes sustantivas restantes de A1

Modela reglas operativas verificadas frente a `corpus/articulos/` para 10 leyes de A1 sin motor
previo: COPCI, LOCGE, Medicina Prepagada, BIESS, RUC, LRETE, Eficiencia Económica y Generación
de Empleo, Desarrollo Económico y Sostenibilidad Fiscal, Simplificación Tributaria y Ley de
Control Tributario y Financiero.
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `codigo-organico-de-la-produccion-comercio-e-inversiones`. -/
def anclas4D_a1_01 : List (String × Nat) := [("art-50-3", 64), ("art-50-26", 87), ("art-50-27", 88), ("art-143", 194), ("art-191", 245), ("art-194", 248), ("art-229", 284)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-la-contraloria-general-del-estado`. -/
def anclas4D_a1_02 : List (String × Nat) := [("art-26", 29), ("art-46", 50), ("art-56", 60), ("art-71", 77)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-que-regula-a-las-companias-que-financien-servicios-d`. -/
def anclas4D_a1_03 : List (String × Nat) := [("art-9", 8), ("art-31", 30), ("art-51", 50), ("art-52", 51), ("art-53", 52), ("art-54", 53), ("art-59", 58)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social`. -/
def anclas4D_a1_04 : List (String × Nat) := [("art-4-1", 4), ("art-6", 7), ("art-8", 9)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-del-registro-unico-de-contribuyentes`. -/
def anclas4D_a1_05 : List (String × Nat) := [("art-14", 13), ("art-15", 14), ("art-19", 18)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete`. -/
def anclas4D_a1_06 : List (String × Nat) := [("art-159", 5), ("art-187", 19)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-eficiencia-economica-y-generacion-de-empleo`. -/
def anclas4D_a1_07 : List (String × Nat) := [("art-5", 4), ("art-6", 5)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal`. -/
def anclas4D_a1_08 : List (String × Nat) := [("art-39", 38), ("art-46", 45), ("art-204", 203), ("art-205", 204)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-simplificacion-y-progresividad-tributaria`. -/
def anclas4D_a1_09 : List (String × Nat) := [("art-28", 27), ("art-30", 29), ("art-35", 34)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-de-control-tributario-y-financiero`. -/
def anclas4D_a1_10 : List (String × Nat) := [("art-56", 55), ("art-62", 61)]
/-- Total derivado de anclas de vigencia en `a1`. -/
def totalAnclas4D_a1 : Nat := anclas4D_a1_01.length + anclas4D_a1_02.length + anclas4D_a1_03.length + anclas4D_a1_04.length + anclas4D_a1_05.length + anclas4D_a1_06.length + anclas4D_a1_07.length + anclas4D_a1_08.length + anclas4D_a1_09.length + anclas4D_a1_10.length
/-- Slugs de las leyes sustantivas cubiertas en `a1`. -/
def slugs4D_a1 : List String := ["codigo-organico-de-la-produccion-comercio-e-inversiones", "ley-organica-de-la-contraloria-general-del-estado", "ley-organica-que-regula-a-las-companias-que-financien-servicios-d", "ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social", "ley-del-registro-unico-de-contribuyentes", "ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete", "ley-organica-de-eficiencia-economica-y-generacion-de-empleo", "ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal", "ley-organica-de-simplificacion-y-progresividad-tributaria", "ley-de-control-tributario-y-financiero"]

/-- Tipo de declaración aduanera para la excepción del art. 194 COPCI. -/
inductive TipoDeclaracionAduana where
  | exportacion
  | reexportacion
  | importacion
  deriving DecidableEq, Repr

/-- Tipo de actuación para el cómputo de plazos fatales y caducidades en la LOCGE (arts. 26, 56 y 71). -/
inductive TipoActuacionLocge where
  | tramiteInformeArt26           -- término máximo 180 días improrrogables
  | aprobacionInformeArt26        -- término máximo 30 días improrrogables
  | resolucionCivilArt56          -- plazo 180 días desde notificación predeterminación
  | caducidadGeneralArt71Anios    -- 7 años desde realización del acto
  | recursoRevisionArt71Anios     -- 1 año desde notificación providencia
  | declaracionPatrimonialArt71   -- 3 años para elección popular al término de funciones
  deriving DecidableEq, Repr

/-- COPCI art. 50-3: tarifa de Impuesto a la Renta en Zonas Francas (0 % años 1–5; 15 % año ≥ 6). -/
def copciTarifaIrZonaFranca (anioDeclaratoria : Nat) : Eval4D Nat :=
  if anioDeclaratoria == 0 then .entradaInvalida "El año de declaratoria debe ser ≥ 1"
  else if anioDeclaratoria ≤ 5 then .determinado 0
  else .determinado 15

/-- COPCI arts. 50-26 y 50-27: bandas de multa en SBU para Zonas Francas (`1` leve [10,50]; `2` grave [50,200]). -/
def copciZonaFrancaRangoSbu (nivel : Nat) : Eval4D (Nat × Nat) :=
  match nivel with
  | 1 => .determinado (10, 50)
  | 2 => .determinado (50, 200)
  | _ => .entradaInvalida "Nivel Zona Franca fuera de {1=leve, 2=grave}"

/-- COPCI art. 143: plazos de abandono definitivo (25 d hábiles subsanación abandono tácito; 5 d término sala de arribo). -/
def copciAbandonoDefinitivoDias (esSalaArribo : Bool) : Eval4D Nat :=
  if esSalaArribo then .determinado 5 else .determinado 25

/-- COPCI arts. 191 y 194: multa exacta en SBU (`Q4D`). En falta reglamentaria lit. c) (art. 194),
    exportación y reexportación siempre tributan 10 % SBU; importación tributa 10 % solo si valor < 10 SBU. -/
def copciMultaAduanaSbu
    (tipoCodigo : String) (tipoDecl : Option TipoDeclaracionAduana) (valorAduanaMenor10Sbu : Bool) : Eval4D Q4D :=
  match tipoCodigo with
  | "art190_a" => .determinado { num := 1, den := 1 }
  | "art190_bcde" => .determinado { num := 5, den := 1 }
  | "art190_fghlm" => .determinado { num := 10, den := 1 }
  | "art193_falta_general" => .determinado { num := 1, den := 2 }
  | "art193_c" =>
      match tipoDecl with
      | some .exportacion => .determinado { num := 1, den := 10 }
      | some .reexportacion => .determinado { num := 1, den := 10 }
      | some .importacion =>
          if valorAduanaMenor10Sbu then .determinado { num := 1, den := 10 }
          else .determinado { num := 1, den := 2 }
      | none => .indeterminadoL4 "Requiere identificar tipo de declaración (exportación, reexportación o importación)"
  | _ => .indeterminadoL4 "Cuantía aduanera dependiente de valor en aduana o tipo penal COIP"

/-- COPCI art. 229: suspensión de licencia de agente de aduana hasta 60 d por 3 sanciones en 12 meses. -/
def copciAgenteAduanaSuspension (sancionesEn12Meses : Nat) : Eval4D Bool :=
  .determinado (sancionesEn12Meses ≥ 3)

/-- LOCGE arts. 26, 56 y 71: verifica si el tiempo transcurrido está dentro del plazo/caducidad legal por actuación. -/
def locgeDentroPlazoPorActuacion (act : TipoActuacionLocge) (unidadesTranscurridas : Nat) : Eval4D Bool :=
  match act with
  | .tramiteInformeArt26         => .determinado (unidadesTranscurridas ≤ 180)
  | .aprobacionInformeArt26      => .determinado (unidadesTranscurridas ≤ 30)
  | .resolucionCivilArt56        => .determinado (unidadesTranscurridas ≤ 180)
  | .caducidadGeneralArt71Anios  => .determinado (unidadesTranscurridas ≤ 7)
  | .recursoRevisionArt71Anios   => .determinado (unidadesTranscurridas ≤ 1)
  | .declaracionPatrimonialArt71 => .determinado (unidadesTranscurridas ≤ 3)

/-- LOCGE art. 46: banda de multa por responsabilidad administrativa culposa (1 a 20 RBU). -/
def locgeMultaResponsabilidadAdminSbu (multaRbu : Nat) : Eval4D Bool :=
  .determinado (multaRbu ≥ 1 && multaRbu ≤ 20)

/-- Salud Prepagada arts. 51–54: primera infracción (20/40/60 SBU); reincidencia en leves o graves
    sanciona con el doble de la multa de la última resolución (art. 54; `.indeterminadoL4` si se desconoce). -/
def saludPrepagadaMultaSbu (nivel : Nat) (reincidente : Bool) (multaUltimaResolucionSbu : Option Nat) : Eval4D Nat :=
  match nivel with
  | 1 =>
      if !reincidente then .determinado 20
      else match multaUltimaResolucionSbu with
        | some u => if u == 0 then .entradaInvalida "La multa previa debe ser positiva" else .determinado (u * 2)
        | none   => .indeterminadoL4 "Art. 54 exige el valor de la multa establecida en la última resolución"
  | 2 =>
      if !reincidente then .determinado 40
      else match multaUltimaResolucionSbu with
        | some u => if u == 0 then .entradaInvalida "La multa previa debe ser positiva" else .determinado (u * 2)
        | none   => .indeterminadoL4 "Art. 54 exige el valor de la multa establecida en la última resolución"
  | 3 => .determinado 60
  | _ => .entradaInvalida "Nivel de falta fuera de {1=leve, 2=grave, 3=muy grave}"

/-- Salud Prepagada arts. 9, 31 y 59: plazo contrato social ≥ 50 años, mora terminación ≥ 3 meses, prescripción 180 d. -/
def saludPrepagadaPlazosClave (aniosContrato mesesMora diasPrescripcion : Nat) : Eval4D (Bool × Bool × Bool) :=
  .determinado (aniosContrato ≥ 50, mesesMora ≥ 3, diasPrescripcion ≤ 180)

/-- BIESS art. 6: reserva legal mínima (10 % utilidades) y cruce de umbral del 50 % del capital pagado
    que dispara aumento obligatorio de capital (distinguiendo cruce de umbral `≥ 50 %`). -/
def biessExigeAumentoCapital (reservaLegal capitalPagado : Nat) : Eval4D Bool :=
  if capitalPagado == 0 then .entradaInvalida "Capital pagado debe ser positivo"
  else .determinado (reservaLegal * 2 ≥ capitalPagado)

/-- BIESS arts. 4-1 y 8: plazos fiduciarios (24 m liquidación, 6 m reactivación) y Directorio de 5 miembros. -/
def biessPlazosYDirectorio : Nat × Nat × Nat := (24, 6, 5)

/-- RUC arts. 14 y 15: verificación del plazo legal de 30 días para notificar cambios o devolver certificado. -/
def rucDentroPlazo30d (diasTranscurridos : Nat) : Eval4D Bool :=
  .determinado (diasTranscurridos ≤ 30)

/-- LRETE art. 159 num. 1: monto exento de ISD en efectivo (3 SBU base + 1 SBU por cada menor acompañante). -/
def lreteExencionEfectivoSbu (menoresAcompanantes : Nat) : Eval4D Nat :=
  .determinado (3 + menoresAcompanantes)

/-- LRETE art. 187: tarifa legal mensual de referencia (`25/10000` general; `35/10000` para subsidiarias en
    paraísos fiscales, regímenes fiscales preferentes o afiliadas/oficinas en el exterior); abstención L4 si
    media Decreto Ejecutivo de reducción (hasta 0,1 %). -/
def lreteTarifaActivosExterior (enSupuestoEspecial035 existeDecretoReduccion : Bool) : Eval4D Q4D :=
  if existeDecretoReduccion then
    .indeterminadoL4 "Art. 187 permite reducir la tarifa hasta el 0,1 % mediante Decreto Ejecutivo previo informes"
  else if enSupuestoEspecial035 then .determinado { num := 35, den := 10000 }
  else .determinado { num := 25, den := 10000 }

/-- Eficiencia Económica art. 6 (num. 9.2): deducción adicional por incremento neto de empleo inscrito
    y con aporte IESS (75 % para jóvenes 18–29 graduados o egresados de instituciones públicas/técnicas/
    tecnológicas/pedagógicas/artes/conservatorios/municipales/fiscomisionales o sector construcción/agricultura;
    50 % para jóvenes 18–29 general o personas obligadas a pagar pensiones alimenticias). -/
def eficienciaEmpleoDeduccionPct
    (edad : Nat) (graduadoOEgresadoHabilitado sectorConstruccionOAgricultura pagaPensionAlimentos
     incrementoNetoYContratoInscrito aportadoIess : Bool) : Eval4D Nat :=
  if !incrementoNetoYContratoInscrito || !aportadoIess then .determinado 0
  else if sectorConstruccionOAgricultura then .determinado 75
  else if edad ≥ 18 && edad ≤ 29 then
    .determinado (if graduadoOEgresadoHabilitado then 75 else 50)
  else if pagaPensionAlimentos then .determinado 50
  else .determinado 0

/-- Desarrollo Económico art. 204 (art. 53 calidad): techos de multa en SBU (`1` leve 15, `2` media 40, `3` grave 80, `4` muy grave 150). -/
def desarrolloCalidadTopeMultaSbu (nivel : Nat) : Eval4D Nat :=
  match nivel with
  | 1 => .determinado 15
  | 2 => .determinado 40
  | 3 => .determinado 80
  | 4 => .determinado 150
  | _ => .entradaInvalida "Nivel de calidad fuera de {1..4}"

/-- Desarrollo Económico art. 205 (art. 53.1): factor exacto de rebaja por primera infracción según
    antecedentes, reincidencia y gravedad (`sinSancionPrevia`, `noReincidente`, `noGraveNiMuyGrave`). -/
def desarrolloCalidadFactorRebaja
    (categoria : Nat) (sinSancionPrevia noReincidente noGraveNiMuyGrave : Bool) : Eval4D Q4D :=
  if !(sinSancionPrevia && noReincidente && noGraveNiMuyGrave) then .determinado { num := 100, den := 100 }
  else match categoria with
  | 1 => .determinado { num := 10, den := 100 } -- PN no obligada a llevar contabilidad
  | 2 => .determinado { num := 30, den := 100 } -- Microempresa
  | 3 => .determinado { num := 50, den := 100 } -- Pequeña empresa
  | 4 => .determinado { num := 80, den := 100 } -- Demás personas jurídicas
  | _ => .entradaInvalida "Categoría de sujeto fuera de {1..4}"

/-- Simplificación Tributaria art. 28: vigencia del crédito tributario IVA hasta 5 años desde exigibilidad. -/
def simplificacionCreditoIvaVigente (aniosDesdeExigibilidad : Nat) : Eval4D Bool :=
  .determinado (aniosDesdeExigibilidad ≤ 5)

/-- Simplificación Tributaria art. 35 (Grupo I ICE): tarifa 10 % ad valorem aplicable a bebidas energizantes
    o bebidas gaseosas con contenido de azúcar ≤ 25 g/L. -/
def simplificacionIceBebidaAdValorem10 (esEnergizante : Bool) (gramosAzucarPorLitro : Nat) : Eval4D Bool :=
  .determinado (esEnergizante || gramosAzucarPorLitro ≤ 25)

/-- Control Tributario art. 56 nums. 1–2: retención del 8 % sobre rendimientos del art. 63 LIR o descuento
    de títulos-valores colocados con descuento; otros supuestos en L4. -/
def controlTributarioRetencionArt56 (esSupuestoNum1ONum2 : Bool) : Eval4D Q4D :=
  if esSupuestoNum1ONum2 then .determinado { num := 8, den := 100 }
  else .indeterminadoL4 "Art. 56 fija 8 % específicamente en numerales 1 y 2; otros rendimientos requieren análisis del numeral 3"

/-- Certifica en kernel (`decide +kernel`) que las 37 anclas de las 10 leyes de `a1` existen en su índice exacto y en estado `.vigente`. -/
theorem f4d_a1_anclas_vigentes :
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-organico-de-la-produccion-comercio-e-inversiones» anclas4D_a1_01 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-la-contraloria-general-del-estado» anclas4D_a1_02 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-que-regula-a-las-companias-que-financien-servicios-d» anclas4D_a1_03 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social» anclas4D_a1_04 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-del-registro-unico-de-contribuyentes» anclas4D_a1_05 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete» anclas4D_a1_06 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-eficiencia-economica-y-generacion-de-empleo» anclas4D_a1_07 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal» anclas4D_a1_08 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-simplificacion-y-progresividad-tributaria» anclas4D_a1_09 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-de-control-tributario-y-financiero» anclas4D_a1_10 = true := by
  decide +kernel

/-- Certifica COPCI (arts. 50-3, 50-26/27, 143, 191, 194 y 229), incluyendo exportaciones > 10 SBU al 10 %. -/
theorem f4d_a1_copci_zona_franca_y_aduana :
    copciTarifaIrZonaFranca 0 = .entradaInvalida "El año de declaratoria debe ser ≥ 1" ∧
    copciTarifaIrZonaFranca 5 = .determinado 0 ∧
    copciTarifaIrZonaFranca 6 = .determinado 15 ∧
    copciZonaFrancaRangoSbu 1 = .determinado (10, 50) ∧
    copciZonaFrancaRangoSbu 2 = .determinado (50, 200) ∧
    copciAbandonoDefinitivoDias false = .determinado 25 ∧
    copciAbandonoDefinitivoDias true = .determinado 5 ∧
    copciMultaAduanaSbu "art193_c" (some .exportacion) false = .determinado { num := 1, den := 10 } ∧
    copciMultaAduanaSbu "art193_c" (some .reexportacion) false = .determinado { num := 1, den := 10 } ∧
    copciMultaAduanaSbu "art193_c" (some .importacion) true = .determinado { num := 1, den := 10 } ∧
    copciMultaAduanaSbu "art193_c" (some .importacion) false = .determinado { num := 1, den := 2 } ∧
    copciAgenteAduanaSuspension 3 = .determinado true := by
  decide +kernel

/-- Certifica Salud Prepagada (arts. 9, 31, 51–54 y 59), incluyendo reincidencia sobre última resolución y L4 si falta. -/
theorem f4d_a1_salud_prepagada_monotona :
    saludPrepagadaMultaSbu 1 false none = .determinado 20 ∧
    saludPrepagadaMultaSbu 2 false none = .determinado 40 ∧
    saludPrepagadaMultaSbu 3 false none = .determinado 60 ∧
    saludPrepagadaMultaSbu 1 true (some 20) = .determinado 40 ∧
    saludPrepagadaMultaSbu 2 true (some 40) = .determinado 80 ∧
    saludPrepagadaMultaSbu 1 true none =
      .indeterminadoL4 "Art. 54 exige el valor de la multa establecida en la última resolución" ∧
    saludPrepagadaPlazosClave 50 3 180 = .determinado (true, true, true) := by
  decide +kernel

/-- Certifica LOCGE por tipo de actuación (arts. 26, 46, 56 y 71 incl. 3 años patrimonial y 1 año revisión), BIESS y RUC. -/
theorem f4d_a1_locge_biess_y_ruc :
    locgeDentroPlazoPorActuacion .tramiteInformeArt26 180 = .determinado true ∧
    locgeDentroPlazoPorActuacion .aprobacionInformeArt26 31 = .determinado false ∧
    locgeDentroPlazoPorActuacion .declaracionPatrimonialArt71 3 = .determinado true ∧
    locgeDentroPlazoPorActuacion .declaracionPatrimonialArt71 4 = .determinado false ∧
    locgeDentroPlazoPorActuacion .recursoRevisionArt71Anios 1 = .determinado true ∧
    locgeDentroPlazoPorActuacion .caducidadGeneralArt71Anios 7 = .determinado true ∧
    locgeMultaResponsabilidadAdminSbu 20 = .determinado true ∧
    biessExigeAumentoCapital 500 1000 = .determinado true ∧
    biessExigeAumentoCapital 499 1000 = .determinado false ∧
    biessPlazosYDirectorio = (24, 6, 5) ∧
    rucDentroPlazo30d 30 = .determinado true ∧
    rucDentroPlazo30d 31 = .determinado false := by
  decide +kernel

/-- Certifica Desarrollo Económico (arts. 204–205), LRETE (arts. 159/187 con decreto L4), Eficiencia (art. 6), Simplificación (arts. 28/35) y Control Tributario (art. 56). -/
theorem f4d_a1_desarrollo_lrete_empleo_simplificacion_control :
    desarrolloCalidadTopeMultaSbu 4 = .determinado 150 ∧
    desarrolloCalidadFactorRebaja 1 true true true = .determinado { num := 10, den := 100 } ∧
    desarrolloCalidadFactorRebaja 1 true true false = .determinado { num := 100, den := 100 } ∧
    lreteExencionEfectivoSbu 2 = .determinado 5 ∧
    lreteTarifaActivosExterior false false = .determinado { num := 25, den := 10000 } ∧
    lreteTarifaActivosExterior true false = .determinado { num := 35, den := 10000 } ∧
    lreteTarifaActivosExterior true true =
      .indeterminadoL4 "Art. 187 permite reducir la tarifa hasta el 0,1 % mediante Decreto Ejecutivo previo informes" ∧
    eficienciaEmpleoDeduccionPct 23 true false false true true = .determinado 75 ∧
    eficienciaEmpleoDeduccionPct 45 false true false true true = .determinado 75 ∧
    eficienciaEmpleoDeduccionPct 23 true false false false true = .determinado 0 ∧
    simplificacionCreditoIvaVigente 5 = .determinado true ∧
    simplificacionCreditoIvaVigente 6 = .determinado false ∧
    simplificacionIceBebidaAdValorem10 true 40 = .determinado true ∧
    simplificacionIceBebidaAdValorem10 false 26 = .determinado false ∧
    controlTributarioRetencionArt56 true = .determinado { num := 8, den := 100 } := by
  decide +kernel

end LeyesEc.Fase4
