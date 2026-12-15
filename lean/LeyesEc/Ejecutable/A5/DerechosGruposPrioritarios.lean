-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor

namespace LeyesEc.Ejecutable.A5.DerechosGruposPrioritarios

open LeyesEc.Ejecutable

def slugNinez : String := "codigo-de-la-ninez-y-adolescencia"
def slugMovilidad : String := "ley-organica-de-movilidad-humana"
def slugDiscapacidades : String := "ley-organica-de-las-personas-con-discapacidad"
def slugAdultoMayor : String := "ley-organica-de-las-personas-adultas-mayores"
def slugLOPDP : String := "ley-organica-de-proteccion-de-datos-personales"
def slugIVE : String := "ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p"
def slugJuventudes : String := "ley-organica-de-juventudes"
def slugPrimeraInfancia : String := "ley-organica-de-la-primera-infancia"

inductive GrupoEtarioA5 where
  | primeraInfanciaMenor6
  | niniez6a11
  | adolescencia12a17
  | juventud18a29
  | adultez30a64
  | adultoMayor65Mas
  deriving Repr, DecidableEq, BEq

def clasificarGrupoEtarioA5 (edadAnios : Nat) : GrupoEtarioA5 :=
  if edadAnios < 6 then .primeraInfanciaMenor6
  else if edadAnios < 12 then .niniez6a11
  else if edadAnios < 18 then .adolescencia12a17
  else if edadAnios ≤ 29 then .juventud18a29
  else if edadAnios < 65 then .adultez30a64
  else .adultoMayor65Mas

/-- Trabajo adolescente completo (Niñez arts. 82, 84, 86 y 87; P1-24):
    - Prohíbe actividades peligrosas/minas del art. 87 y jornada que limite educación (art. 84).
    - Exceptúa de la edad mínima de 15 años a las prácticas ancestrales formativas que reúnan
      las 4 condiciones del art. 86. -/
structure CasoTrabajoAdolescenteNinez where
  edad : Nat
  horasDia : Nat
  diasSemana : Nat
  limitaEducacion : Bool
  esActividadProhibidaArt87 : Bool
  esPracticaAncestralArt86 : Bool := false
  cumple4CondicionesArt86 : Bool := false
  deriving Repr, DecidableEq, BEq

def cumpleTrabajoAdolescenteNinez (c : CasoTrabajoAdolescenteNinez) : Bool :=
  if c.esActividadProhibidaArt87 || c.limitaEducacion || c.edad ≥ 18 then false
  else if c.esPracticaAncestralArt86 && c.cumple4CondicionesArt86 then
    c.horasDia ≤ 6 && c.diasSemana ≤ 5
  else
    15 ≤ c.edad && c.horasDia ≤ 6 && c.diasSemana ≤ 5

/-- Medidas socioeducativas (Niñez art. 385, P2-01): distingue tipo de infracción penal previa
    y pena máxima en días (rechazando 0). -/
inductive TipoInfraccionPenalNinez where
  | contravencion
  | delito (penaMaxDias : Nat)
  deriving Repr, DecidableEq, BEq

inductive TramoSocioeducativoNinez385 where
  | entradaInvalida
  | contravencionArt384
  | tramo1Hasta5AniosSinInstitucional
  | tramo2MasDe5Hasta10Anios (minInstMeses maxInstMeses : Nat)
  | tramo3MasDe10Anios (minInstMeses maxInstMeses : Nat)
  deriving Repr, DecidableEq, BEq

def clasificarMedidaNinez385 : TipoInfraccionPenalNinez → TramoSocioeducativoNinez385
  | .contravencion => .contravencionArt384
  | .delito penaDias =>
      if penaDias ≤ 30 then .entradaInvalida
      else if penaDias ≤ 1825 then .tramo1Hasta5AniosSinInstitucional
      else if penaDias ≤ 3650 then .tramo2MasDe5Hasta10Anios 12 48
      else .tramo3MasDe10Anios 48 96

def puedeCambiarRegimenNinez (porcentajeCumplido : Nat) (haciaAbierto : Bool) (huboFuga : Bool) : Option Bool :=
  if porcentajeCumplido > 100 then none
  else if haciaAbierto then some (!huboFuga && porcentajeCumplido ≥ 80)
  else some (porcentajeCumplido ≥ 60)

/-- Movilidad Humana (LOMH arts. 25 y 38, P1-23): exige permanencia ininterrumpida y acreditación
    (art. 38), contempla exclusiones del art. 25 y preserva coherencia exacta con frontera abierta `A01`. -/
structure CasoPersonaRetornadaLOMH where
  mesesExterior : Nat
  permanenciaIninterrumpida : Bool
  acreditadoArt38 : Bool
  vulnerabilidadCalificada : Bool := false
  excluidoServicioExteriorArt25 : Bool := false
  deriving Repr, DecidableEq, BEq

inductive ResultadoPersonaRetornadaLOMH where
  | excluidoArt25
  | faltaAcreditacionOContinuidadArt38
  | calificaPorVulnerabilidad
  | noCalificaMenorDosAnios
  | fronteraAbiertaA01ExactoDosAnios
  | calificaConsensuadoMasDosAnios
  deriving Repr, DecidableEq, BEq

def evaluarPersonaRetornadaLOMH (c : CasoPersonaRetornadaLOMH) : ResultadoPersonaRetornadaLOMH :=
  if c.excluidoServicioExteriorArt25 then .excluidoArt25
  else if c.vulnerabilidadCalificada then .calificaPorVulnerabilidad
  else if !c.permanenciaIninterrumpida || !c.acreditadoArt38 then .faltaAcreditacionOContinuidadArt38
  else if c.mesesExterior < 24 then .noCalificaMenorDosAnios
  else if c.mesesExterior == 24 then .fronteraAbiertaA01ExactoDosAnios
  else .calificaConsensuadoMasDosAnios

/-- Prohibición de reingreso tras deportación (LOMH art. 141, P2-02): valida causal 1..9
    (rechaza 0 y causales inexistentes; art. 143 `modulado` y art. 144 `inconstitucional` documentados). -/
def aniosProhibicionDeportacionLOMH (causal : Nat) : Option Nat :=
  if causal < 1 || causal > 9 then none
  else if causal == 2 || causal == 7 || causal == 8 || causal == 9 then some 10
  else some 3

/-- Jubilación especial por discapacidad (LOD art. 103, P2-04): exige afiliación al IESS
    y expresa únicamente el requisito contributivo y la tasa nominal del 68,75 % (6875 pb). -/
def cumpleRequisitoContributivoJubilacionLOD (afiliadoIESS : Bool) (aportaciones : Nat)
    (discapacidadIntelectual : Bool) : Bool :=
  afiliadoIESS && (if discapacidadIntelectual then aportaciones ≥ 240 else aportaciones ≥ 300)

/-- Régimen sancionatorio de Discapacidades (LOD arts. 126–128, P2-03): preserva la alternativa
    «multa O suspensión» y la condición de reincidencia en leves. -/
inductive GravedadLOD where
  | leve126
  | grave127
  | muyGrave128
  deriving Repr, DecidableEq, BEq

structure RegimenSancionLOD where
  minSbu : Nat
  maxSbu : Nat
  maxDiasSuspensionAlternativa : Nat
  suspensionRequiereReincidencia : Bool
  deriving Repr, DecidableEq, BEq

def regimenSancionLOD : GravedadLOD → RegimenSancionLOD
  | .leve126 => ⟨1, 5, 8, true⟩
  | .grave127 => ⟨6, 10, 15, false⟩
  | .muyGrave128 => ⟨11, 15, 30, false⟩

/-- Exoneración de impuestos de personas adultas mayores (LOPAM arts. 5 y 14, P1-22):
    distingue exoneración total vs. tributación por el excedente cuando ingresos > 5 SBU
    o patrimonio > 500 SBU (no devuelve exoneración absoluta cuando existe exceso gravable). -/
inductive ResultadoExoneracionLOPAM14 where
  | entradaInvalida
  | noEsAdultoMayor
  | exoneracionTotal
  | tributaSoloPorExcedente
  deriving Repr, DecidableEq, BEq

def evaluarExoneracionAdultoMayor (edad ingresosCtv patrimonioCtv sbuCtv : Nat) :
    ResultadoExoneracionLOPAM14 :=
  if sbuCtv == 0 then .entradaInvalida
  else if edad < 65 then .noEsAdultoMayor
  else if ingresosCtv ≤ 5 * sbuCtv && patrimonioCtv ≤ 500 * sbuCtv then .exoneracionTotal
  else .tributaSoloPorExcedente

def cumpleMultaPrivadaLOPDP (esGrave : Bool) (tasaPorMil : Nat) : Bool :=
  if esGrave then 7 ≤ tasaPorMil && tasaPorMil ≤ 10
  else 1 ≤ tasaPorMil && tasaPorMil ≤ 7

/-- Plazo de IVE por violación (LOIVE art. 18, P2-05): exige verificación médica de edad gestacional
    y separa la excepción de discapacidad mental («mejores prácticas médicas») del cumplimiento automático. -/
inductive ResultadoPlazoIVE18 where
  | sinVerificacionMedicaEdadGestacional
  | dentroPlazo12Semanas
  | fueraDePlazo12Semanas
  | requiereValoracionMedicaMejoresPracticas
  deriving Repr, DecidableEq, BEq

def evaluarPlazoIVE18 (verificacionMedica : Bool) (semanasGestacion : Nat) (discapacidadMental : Bool) :
    ResultadoPlazoIVE18 :=
  if !verificacionMedica then .sinVerificacionMedicaEdadGestacional
  else if discapacidadMental then .requiereValoracionMedicaMejoresPracticas
  else if semanasGestacion ≤ 12 then .dentroPlazo12Semanas
  else .fueraDePlazo12Semanas

theorem derechos_grupos_etarios_y_trabajo_adolescente_art86_87 :
    clasificarGrupoEtarioA5 5 = .primeraInfanciaMenor6 ∧
    clasificarGrupoEtarioA5 65 = .adultoMayor65Mas ∧
    cumpleTrabajoAdolescenteNinez ⟨15, 6, 5, false, false, false, false⟩ = true ∧
    -- Art. 87: prohibido en minas aunque tenga 15 años
    cumpleTrabajoAdolescenteNinez ⟨15, 6, 5, false, true, false, false⟩ = false ∧
    -- Art. 86: práctica ancestral formativa con las 4 condiciones permitida a los 14 años
    cumpleTrabajoAdolescenteNinez ⟨14, 4, 5, false, false, true, true⟩ = true ∧
    -- Trabajo ordinario a los 14 años prohibido (art. 82)
    cumpleTrabajoAdolescenteNinez ⟨14, 4, 5, false, false, false, false⟩ = false := by
  decide +kernel

theorem ninez_art385_y_regimenes_progresivos :
    clasificarMedidaNinez385 .contravencion = .contravencionArt384 ∧
    clasificarMedidaNinez385 (.delito 0) = .entradaInvalida ∧
    clasificarMedidaNinez385 (.delito 1825) = .tramo1Hasta5AniosSinInstitucional ∧
    clasificarMedidaNinez385 (.delito 1826) = .tramo2MasDe5Hasta10Anios 12 48 ∧
    clasificarMedidaNinez385 (.delito 3651) = .tramo3MasDe10Anios 48 96 ∧
    puedeCambiarRegimenNinez 101 false false = none ∧
    puedeCambiarRegimenNinez 80 true false = some true := by
  decide +kernel

theorem movilidad_humana_continuidad_a01_y_deportacion :
    -- 25 meses interrumpidos NO califican bajo art. 38 (P1-23)
    evaluarPersonaRetornadaLOMH ⟨25, false, true, false, false⟩ = .faltaAcreditacionOContinuidadArt38 ∧
    evaluarPersonaRetornadaLOMH ⟨24, true, true, false, false⟩ = .fronteraAbiertaA01ExactoDosAnios ∧
    evaluarPersonaRetornadaLOMH ⟨25, true, true, false, false⟩ = .calificaConsensuadoMasDosAnios ∧
    aniosProhibicionDeportacionLOMH 0 = none ∧
    aniosProhibicionDeportacionLOMH 999 = none ∧
    aniosProhibicionDeportacionLOMH 7 = some 10 := by
  decide +kernel

theorem discapacidad_adulto_mayor_excedente_e_ive :
    cumpleRequisitoContributivoJubilacionLOD true 240 true = true ∧
    cumpleRequisitoContributivoJubilacionLOD false 300 false = false ∧
    regimenSancionLOD .leve126 = ⟨1, 5, 8, true⟩ ∧
    -- P1-22: ingresos > 5 SBU tributan por el excedente (no exoneración total)
    evaluarExoneracionAdultoMayor 65 300000 100000 46000 = .tributaSoloPorExcedente ∧
    evaluarExoneracionAdultoMayor 65 230000 23000000 46000 = .exoneracionTotal ∧
    evaluarPlazoIVE18 true 12 false = .dentroPlazo12Semanas ∧
    evaluarPlazoIVE18 true 20 true = .requiereValoracionMedicaMejoresPracticas ∧
    evaluarPlazoIVE18 false 8 false = .sinVerificacionMedicaEdadGestacional := by
  decide +kernel

end LeyesEc.Ejecutable.A5.DerechosGruposPrioritarios
