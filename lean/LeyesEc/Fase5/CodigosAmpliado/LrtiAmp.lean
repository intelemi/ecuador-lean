-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.Base5D

/-!
# LeyesEc.Fase5.CodigosAmpliado.LrtiAmp — Ampliación profunda LRTI (26 anclas nuevas)

Modela capítulos ejecutables restantes de la LRTI: obligación contable con abstención L4 para
personas naturales ≤ USD 300.000 (art. 19), techo matemático y condiciones objetivas de reducción
por contrato de inversión (art. 37-3), anticipo voluntario 50 % con piso 0 explícito (art. 41),
CFC con beneficiario residente, participación agregada ≤ 100 % y tasas racionales `Q5D` (art. 51-1),
ICE margen mínimo 30 % y transferencia 24h (arts. 76, 89), clasificación RIMPE sobre ingresos brutos
netos legales (arts. 97-3, 97-4) y sanción art. 106 distinguiendo régimen general ≤ 10 RBU y régimen
especial IF/SFPS 100–500 RBU con plazo mínimo ≥ 10 días hábiles, con 0 solape frente a A1–A6 (9) y 4C (15).
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4

/-- Las 26 nuevas anclas `.vigente` de la LRTI en Fase 5D. -/
def anclasNuevas5D_lrti : List (String × Nat) := [
  ("art-19", 43),
  ("art-20", 44),
  ("art-23", 48),
  ("art-35", 62),
  ("art-37-3", 79),
  ("art-39", 83),
  ("art-40", 88),
  ("art-41", 91),
  ("art-42", 92),
  ("art-42-1", 93),
  ("art-43", 94),
  ("art-48", 100),
  ("art-51-1", 105),
  ("art-54", 114),
  ("art-61", 122),
  ("art-63", 124),
  ("art-67", 134),
  ("art-69", 136),
  ("art-70", 137),
  ("art-76", 155),
  ("art-83", 163),
  ("art-86", 166),
  ("art-89", 169),
  ("art-97-3", 193),
  ("art-97-4", 194),
  ("art-106", 213)
]

/-- Art. 19 y 20 LRTI: todas las sociedades y las personas naturales con ingresos brutos > USD 300.000
    están obligadas a llevar contabilidad; para personas naturales ≤ USD 300.000 devuelve `.indeterminadoL4`
    porque pueden resultar obligadas por límites reglamentarios de capital o gastos anuales. -/
def obligadoContabilidadArt19LRTI (esSociedad : Bool) (ingresosBrutosUsd : Nat) : Eval5D Bool :=
  if esSociedad || ingresosBrutosUsd > 300000 then
    .determinado true
  else
    .indeterminadoL4 "persona natural con ingresos ≤ USD 300.000 puede estar obligada por límites reglamentarios de capital o gastos (art. 19 LRTI)"

/-- Art. 37-3 LRTI: evalúa el techo matemático (≤ 5 pp y acumulado ≤ inversión) junto con condiciones
    objetivas (contrato vigente, inversión nueva e ingresos atribuibles); los criterios reglamentarios
    de sustancia económica/transparencia no suministrados se abstienen en `.indeterminadoL4`. -/
def techoMatematicoReduccionInversionArt37_3LRTI
    (puntosReduccion reduccionAcumuladaUsd montoInversionUsd : Nat)
    (conContratoInversion esInversionNueva ingresosAtribuibles : Bool)
    (criteriosSustanciaReglamento : Option Bool) : Eval5D Bool :=
  if !conContratoInversion || !esInversionNueva || !ingresosAtribuibles ||
      puntosReduccion > 5 || reduccionAcumuladaUsd > montoInversionUsd then
    .determinado false
  else
    match criteriosSustanciaReglamento with
    | none => .indeterminadoL4 "elegibilidad final depende de criterios reglamentarios de sustancia económica y transparencia (art. 37-3 LRTI)"
    | some ok => .determinado ok

/-- Art. 41 LRTI: cálculo racional exacto del anticipo voluntario (`max(0, 50 % × IR causado anterior − retenciones)`).
    Nota de contrato: adopta piso 0 (no existe anticipo negativo a pagar) para expresar el monto exigible en `Q5D`. -/
def anticipoVoluntarioArt41LRTI (irCausadoAnteriorCtvs retencionesCtvs : Nat) : Q5D :=
  let mitadNum := irCausadoAnteriorCtvs
  let retDoble := 2 * retencionesCtvs
  if mitadNum ≤ retDoble then
    { num := 0, den := 2, denPos := by decide }
  else
    { num := mitadNum - retDoble, den := 2, denPos := by decide }

/-- Art. 51-1 LRTI: calificación de Compañía Foránea Controlada (entidad no residente, al menos un
    beneficiario final residente fiscal en Ecuador, participación individual o agregada de partes
    relacionadas `∈ [25, 100]` %, y tasa efectiva racional `< 60 %` de la tasa ecuatoriana o desconocida). -/
def esCompaniaForaneaControladaArt51_1LRTI
    (noResidenteEcuador tieneBeneficiarioResidenteEcuador : Bool)
    (participacionAgregadaPct : Nat)
    (tasaEfectivaExtranjera tasaEcuador : Q5D)
    (tasaExtranjeraDesconocida : Bool) : Eval5D Bool :=
  if participacionAgregadaPct > 100 then
    .entradaInvalida "participación agregada ordinaria no puede superar el 100 % (art. 51-1 LRTI)"
  else
    let menor60 := tasaEfectivaExtranjera.num * tasaEcuador.den * 100 < tasaEcuador.num * tasaEfectivaExtranjera.den * 60
    .determinado (noResidenteEcuador && tieneBeneficiarioResidenteEcuador &&
      participacionAgregadaPct ≥ 25 && (tasaExtranjeraDesconocida || menor60))

/-- Art. 67, 76, 83 y 89 LRTI: base ICE con margen mínimo 30 % (`130/100 × precio fabricante neto`). -/
def baseMinimaIceFabricanteArt76LRTI (precioFabricanteNetoCtvs : Nat) : Q5D :=
  { num := precioFabricanteNetoCtvs * 130, den := 100, denPos := by decide }

/-- Art. 89 LRTI: transferencia oportuna de recaudación ICE a la CCUTN (≤ 24 horas). -/
def transferenciaIceOportunaArt89LRTI (horas : Nat) : Bool :=
  horas ≤ 24

/-- Categoría RIMPE según arts. 97-3 y 97-4 LRTI. -/
inductive CategoriaRimpeArt97_3LRTI where
  | negocioPopular
  | emprendedor
  | fueraDeRimpe
  deriving DecidableEq, Repr

/-- Art. 97-3 y 97-4 LRTI: clasificación RIMPE sobre ingresos brutos previamente depurados conforme
    al art. 97-3 (menos descuentos, devoluciones y sueldos afiliados al IESS en Negocios Populares). -/
def clasificarRimpeArt97_3LRTI
    (esPersonaNatural actividadExcluidaArt97_4 : Bool) (ingresosBrutosNetosArt97_3Usd : Nat) : CategoriaRimpeArt97_3LRTI :=
  if actividadExcluidaArt97_4 || ingresosBrutosNetosArt97_3Usd > 300000 then
    .fueraDeRimpe
  else if esPersonaNatural && ingresosBrutosNetosArt97_3Usd ≤ 20000 then
    .negocioPopular
  else
    .emprendedor

/-- Art. 23, 35, 39–40, 42–43, 48, 54, 61, 63, 69–70, 86 y 106 LRTI: sanción por falta de entrega de
    información tras requerimiento con plazo mínimo ≥ 10 días hábiles:
    - Régimen general: `[0, 10]` RBU (graduación reglamentaria → `.indeterminadoL4`; `> 10` → `false`);
    - Instituciones financieras SB y organizaciones SFPS SEPS: `[100, 500]` RBU por requerimiento
      (graduación concreta → `.indeterminadoL4`; fuera de `[100, 500]` → `false`). -/
def multaNoEntregaInfoArt106LRTI
    (esInstitucionFinancieraOSfps : Bool) (plazoConcedidoDiasHabiles multaRbu : Nat) : Eval5D Bool :=
  if plazoConcedidoDiasHabiles < 10 then
    .entradaInvalida "el requerimiento de información del art. 106 LRTI debe conceder al menos 10 días hábiles"
  else if esInstitucionFinancieraOSfps then
    if multaRbu < 100 || multaRbu > 500 then
      .determinado false
    else
      .indeterminadoL4 "graduación dentro de [100, 500] RBU para instituciones financieras/SFPS depende de criterios reglamentarios (art. 106 LRTI)"
  else if multaRbu > 10 then
    .determinado false
  else
    .indeterminadoL4 "graduación dentro de [0, 10] RBU según ingresos y capital se remite al Reglamento (art. 106 LRTI)"

/-- Teorema universal: ninguna persona jurídica (sociedad) puede ser clasificada como RIMPE Negocio Popular (art. 97-3). -/
theorem f5d_lrti_art97_3_sociedad_nunca_negocio_popular :
    ∀ (excl : Bool) (ing : Nat), clasificarRimpeArt97_3LRTI false excl ing ≠ .negocioPopular := by
  intro excl ing
  unfold clasificarRimpeArt97_3LRTI
  cases excl <;> simp
  split <;> simp

/-- Teorema universal: toda sociedad está siempre obligada a llevar contabilidad bajo art. 19 LRTI. -/
theorem f5d_lrti_art19_toda_sociedad_contabilidad :
    ∀ ing : Nat, obligadoContabilidadArt19LRTI true ing = .determinado true := by
  intro ing
  rfl

/-- Fronteras LRTI ampliadas (arts. 19, 37-3, 41, 51-1, 76, 89, 97-3, 106). -/
theorem f5d_lrti_fronteras_ampliadas :
    obligadoContabilidadArt19LRTI false 300001 = .determinado true ∧
    obligadoContabilidadArt19LRTI false 300000 =
      .indeterminadoL4 "persona natural con ingresos ≤ USD 300.000 puede estar obligada por límites reglamentarios de capital o gastos (art. 19 LRTI)" ∧
    techoMatematicoReduccionInversionArt37_3LRTI 5 100000 100000 true true true (some true) = .determinado true ∧
    techoMatematicoReduccionInversionArt37_3LRTI 6 100000 100000 true true true (some true) = .determinado false ∧
    techoMatematicoReduccionInversionArt37_3LRTI 5 100000 100000 true false true (some true) = .determinado false ∧
    Q5D.equiv (anticipoVoluntarioArt41LRTI 1000 300) { num := 200, den := 1 } = true ∧
    esCompaniaForaneaControladaArt51_1LRTI true true 25 { num := 14, den := 100 } { num := 25, den := 100 } false = .determinado true ∧
    esCompaniaForaneaControladaArt51_1LRTI true true 25 { num := 15, den := 100 } { num := 25, den := 100 } false = .determinado false ∧
    esCompaniaForaneaControladaArt51_1LRTI true false 25 { num := 10, den := 100 } { num := 25, den := 100 } false = .determinado false ∧
    esCompaniaForaneaControladaArt51_1LRTI true true 101 { num := 10, den := 100 } { num := 25, den := 100 } false =
      .entradaInvalida "participación agregada ordinaria no puede superar el 100 % (art. 51-1 LRTI)" ∧
    Q5D.equiv (baseMinimaIceFabricanteArt76LRTI 1000) { num := 1300, den := 1 } = true ∧
    transferenciaIceOportunaArt89LRTI 24 = true ∧
    transferenciaIceOportunaArt89LRTI 25 = false ∧
    clasificarRimpeArt97_3LRTI true false 20000 = .negocioPopular ∧
    clasificarRimpeArt97_3LRTI false false 20000 = .emprendedor ∧
    clasificarRimpeArt97_3LRTI true false 300000 = .emprendedor ∧
    clasificarRimpeArt97_3LRTI true false 300001 = .fueraDeRimpe ∧
    multaNoEntregaInfoArt106LRTI false 9 5 =
      .entradaInvalida "el requerimiento de información del art. 106 LRTI debe conceder al menos 10 días hábiles" ∧
    multaNoEntregaInfoArt106LRTI false 10 11 = .determinado false ∧
    multaNoEntregaInfoArt106LRTI true 10 250 =
      .indeterminadoL4 "graduación dentro de [100, 500] RBU para instituciones financieras/SFPS depende de criterios reglamentarios (art. 106 LRTI)" ∧
    multaNoEntregaInfoArt106LRTI true 10 501 = .determinado false := by
  decide +kernel

/-- Certifica en kernel que las 26 nuevas anclas de la LRTI son `.vigente`, sin duplicados y con 0 solape frente a A1–A6 y 4C. -/
theorem f5d_lrti_anclas_vigentes_y_disjuntas :
    anclasNuevas5D_lrti.length = 26 ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«ley-de-regimen-tributario-interno» anclasNuevas5D_lrti = true ∧
    sinDuplicadosStr5D (anclasNuevas5D_lrti.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_lrti.map Prod.fst) anclasPreviasA1A6_lrti = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_lrti.map Prod.fst) (anclasNuevas_lrti.map Prod.fst) = true := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
