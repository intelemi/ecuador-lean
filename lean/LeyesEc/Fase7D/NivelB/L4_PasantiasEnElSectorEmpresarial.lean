import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_PasantiasEnElSectorEmpresarial

Formalización pura en Lean 4.36.0 (sin Mathlib, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Pasantías en el Sector Empresarial**
(R.O. 689, 05-05-1995; 11/11 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 2 y Art. 3: pasante matriculado en `2`do año o superior de carrera de formación mínima
    de `3` años; exclusión expresa de organismos públicos y semipúblicos.
  - Art. 6: horario máximo de `6` horas diarias durante `5` días a la semana, nunca durante
    horas de clases o exámenes.
  - Art. 7: duración máxima de `6` meses sin relación de dependencia; estipendio mensual no menor
    a `1/3` del SBU y afiliación IESS sobre el `100%` del SBU vigente.
  - Art. 7-1: ponderación adicional de `0.5` (`15` décimas frente a `10` décimas base) por cada
    persona de género femenino para el cumplimiento de porcentajes mínimos de inclusión.
  - Art. 9: multa del triple (`3x`) de la deducción indebida; en reincidencia, prisión de `6` a
    `24` meses (`6` meses a `2` años) e inhabilitación futura del régimen de pasantías.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_PasantiasEnElSectorEmpresarial

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (11/11 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-pasantias-en-el-sector-empresarial"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 11
  , fechaVigenciaDesde := 19950505
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "art-7"
  , "art-7-1"
  , "art-8"
  , "art-9"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoEntidadPasantiaArt3 where
  | empresaPrivada
  | institucionOFundacionPrivada
  | organismoPublicoOSemipublico
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def anioMinimoMatriculaPasanteArt2 : Nat := 2

def esPasanteElegibleArt2 (anioMatriculado : Nat) (asisteNormalmente : Bool) : Bool :=
  asisteNormalmente && decide (anioMatriculado ≥ anioMinimoMatriculaPasanteArt2)

def duracionMinimaCarreraAniosArt3 : Anios := ⟨3⟩

def puedeAcogerseRegimenArt3 (ent : TipoEntidadPasantiaArt3)
    (duracionCarrera : Anios) : Bool :=
  match ent with
  | .empresaPrivada => decide (duracionCarrera.valor ≥ duracionMinimaCarreraAniosArt3.valor)
  | .institucionOFundacionPrivada => decide (duracionCarrera.valor ≥ duracionMinimaCarreraAniosArt3.valor)
  | .organismoPublicoOSemipublico => false

def relacionCivilSinDependenciaLaboralArt4 (medianteContratoPasantia : Bool) : Bool :=
  medianteContratoPasantia

def contratoIndividualValidoArt5 (enNominaIES convenioSuscrito porEscrito hastaGraduacion : Bool) : Bool :=
  enNominaIES && convenioSuscrito && porEscrito && hastaGraduacion

def maxHorasDiariasArt6 : Horas := ⟨6⟩
def maxDiasSemanaArt6 : Dias := ⟨5⟩

def horarioPasantiaValidoArt6 (horasDia : Horas) (diasSemana : Dias)
    (coincideConClasesOExamenes : Bool) : Bool :=
  !coincideConClasesOExamenes &&
  decide (horasDia.valor ≤ maxHorasDiariasArt6.valor &&
          diasSemana.valor ≤ maxDiasSemanaArt6.valor)

def duracionMaximaPasantiaMesesArt7 : Meses := ⟨6⟩
def divisorEstipendioSbuArt7 : Nat := 3

def condicionesEconomicasPasantiaValidasArt7 (mesesDuracion : Meses)
    (estipendioMensualCentavos sbuCentavos : CentavosUSD)
    (afiliadoIessSobreSbuCompleto : Bool) : Bool :=
  afiliadoIessSobreSbuCompleto &&
  decide (mesesDuracion.valor ≤ duracionMaximaPasantiaMesesArt7.valor) &&
  decide (estipendioMensualCentavos.valor * divisorEstipendioSbuArt7 ≥ sbuCentavos.valor)

def pesoBasePasanteDecimasArt7_1 : Nat := 10
def bonoGeneroFemeninoDecimasArt7_1 : Nat := 5

def puntajeInclusionPasantesDecimasArt7_1 (cantidadMujeres cantidadHombres : Nat) : Nat :=
  cantidadMujeres * (pesoBasePasanteDecimasArt7_1 + bonoGeneroFemeninoDecimasArt7_1) +
  cantidadHombres * pesoBasePasanteDecimasArt7_1

def baseCalculoNumeroPasantesValidaArt8 (planillaIESS conveniosYContratos copiaMinFinanzas : Bool) : Bool :=
  planillaIESS && conveniosYContratos && copiaMinFinanzas

def factorMultaFalsedadDeduccionArt9 : Nat := 3
def prisionMinReincidenciaMesesArt9 : Meses := ⟨6⟩
def prisionMaxReincidenciaMesesArt9 : Meses := ⟨24⟩

def multaFalsedadTributariaArt9 (deduccionIndebidaCentavos : CentavosUSD) : CentavosUSD :=
  ⟨deduccionIndebidaCentavos.valor * factorMultaFalsedadDeduccionArt9⟩

def penaReincidenciaEnRangoArt9 (mesesPrision : Meses) (reincidente : Bool) : Bool :=
  reincidente &&
  decide (prisionMinReincidenciaMesesArt9.valor ≤ mesesPrision.valor &&
          mesesPrision.valor ≤ prisionMaxReincidenciaMesesArt9.valor)

def prevaleceLeyEspecialDFU (publicadaEnRO esNormaOpuesta : Bool) : Bool :=
  publicadaEnRO && esNormaOpuesta

-- ============================================================================
-- 4. Clasificación exhaustiva 11/11
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: creación, funcionamiento y mantenimiento de puestos de pasantía en el sector privado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Definiciones legales de actividad productiva, empresa privada, centro superior y pasante (desde el 2do año)."
    , funcionesAsociadas := ["esPasanteElegibleArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_derrotable
    , resumen := "Ámbito para sector privado y carreras de al menos 3 años, con exclusión de organismos públicos y semipúblicos."
    , funcionesAsociadas := ["puedeAcogerseRegimenArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Naturaleza jurídica civil no laboral del contrato de pasantía y exclusión de solidaridad."
    , funcionesAsociadas := ["relacionCivilSinDependenciaLaboralArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Nómina académica, convenio centro-empresa y contrato individual escrito hasta la graduación."
    , funcionesAsociadas := ["contratoIndividualValidoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Jornada máxima de 6 horas diarias y 5 días semanales, prohibida durante clases o exámenes."
    , funcionesAsociadas := ["horarioPasantiaValidoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Duración máxima de 6 meses, estipendio mínimo de 1/3 del SBU y afiliación al IESS sobre el SBU completo."
    , funcionesAsociadas := ["condicionesEconomicasPasantiaValidasArt7"] }
  , { unidadId := "art-7-1"
    , categoria := .regla_determinista
    , resumen := "Ponderación adicional de 0.5 por cada pasante de género femenino para cumplir porcentajes mínimos."
    , funcionesAsociadas := ["puntajeInclusionPasantesDecimasArt7_1"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Determinación numérica con base en planilla IESS, convenios/contratos y remisión de copia al Ministerio de Finanzas."
    , funcionesAsociadas := ["baseCalculoNumeroPasantesValidaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Multa del triple de la deducción indebida, prisión de 6 meses a 2 años en reincidencia e inhabilitación futura."
    , funcionesAsociadas := ["multaFalsedadTributariaArt9", "penaReincidenciaEnRangoArt9"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Carácter especial prevalente y vigencia desde la publicación en el Registro Oficial."
    , funcionesAsociadas := ["prevaleceLeyEspecialDFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_organismo_publico_excluido_art3 :
    ∀ (d : Anios), puedeAcogerseRegimenArt3 .organismoPublicoOSemipublico d = false := by
  intro d
  rfl

theorem thm_estipendio_menor_tercio_sbu_invalido_art7 :
    ∀ (m : Meses) (e sbu : CentavosUSD) (af : Bool),
      e.valor * 3 < sbu.valor →
      condicionesEconomicasPasantiaValidasArt7 m e sbu af = false := by
  intro m e sbu af h
  unfold condicionesEconomicasPasantiaValidasArt7 divisorEstipendioSbuArt7
  have hge : ¬ (e.valor * 3 ≥ sbu.valor) := by omega
  simp [hge]

theorem thm_horario_en_clases_siempre_prohibido_art6 :
    ∀ (h : Horas) (d : Dias), horarioPasantiaValidoArt6 h d true = false := by
  intro h d
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 2: 2do año (1 / 2 / 3)
    esPasanteElegibleArt2 1 true = false ∧
    esPasanteElegibleArt2 2 true = true ∧
    esPasanteElegibleArt2 3 true = true ∧
    -- Art. 3: carrera ≥ 3 años (2 / 3 / 4)
    puedeAcogerseRegimenArt3 .empresaPrivada ⟨2⟩ = false ∧
    puedeAcogerseRegimenArt3 .empresaPrivada ⟨3⟩ = true ∧
    puedeAcogerseRegimenArt3 .empresaPrivada ⟨4⟩ = true ∧
    puedeAcogerseRegimenArt3 .organismoPublicoOSemipublico ⟨5⟩ = false ∧
    relacionCivilSinDependenciaLaboralArt4 true = true ∧
    contratoIndividualValidoArt5 true true true true = true ∧
    -- Art. 6: 6h/día (5/6/7) y 5d/sem (4/5/6)
    horarioPasantiaValidoArt6 ⟨5⟩ ⟨5⟩ false = true ∧
    horarioPasantiaValidoArt6 ⟨6⟩ ⟨5⟩ false = true ∧
    horarioPasantiaValidoArt6 ⟨7⟩ ⟨5⟩ false = false ∧
    horarioPasantiaValidoArt6 ⟨6⟩ ⟨4⟩ false = true ∧
    horarioPasantiaValidoArt6 ⟨6⟩ ⟨6⟩ false = false ∧
    -- Art. 7: 6 meses (5/6/7) y 1/3 SBU (14999 / 15000 / 15001 sobre SBU 45000)
    condicionesEconomicasPasantiaValidasArt7 ⟨5⟩ ⟨15000⟩ ⟨45000⟩ true = true ∧
    condicionesEconomicasPasantiaValidasArt7 ⟨6⟩ ⟨15000⟩ ⟨45000⟩ true = true ∧
    condicionesEconomicasPasantiaValidasArt7 ⟨7⟩ ⟨15000⟩ ⟨45000⟩ true = false ∧
    condicionesEconomicasPasantiaValidasArt7 ⟨6⟩ ⟨14999⟩ ⟨45000⟩ true = false ∧
    condicionesEconomicasPasantiaValidasArt7 ⟨6⟩ ⟨15001⟩ ⟨45000⟩ true = true ∧
    -- Art. 7-1: 1 mujer = 15 décimas, 1 hombre = 10 décimas
    puntajeInclusionPasantesDecimasArt7_1 1 0 = 15 ∧
    puntajeInclusionPasantesDecimasArt7_1 0 1 = 10 ∧
    baseCalculoNumeroPasantesValidaArt8 true true true = true ∧
    -- Art. 9: 3x y prisión 6..24 meses (5/6/7 y 23/24/25)
    multaFalsedadTributariaArt9 ⟨100⟩ = ⟨300⟩ ∧
    penaReincidenciaEnRangoArt9 ⟨5⟩ true = false ∧
    penaReincidenciaEnRangoArt9 ⟨6⟩ true = true ∧
    penaReincidenciaEnRangoArt9 ⟨7⟩ true = true ∧
    penaReincidenciaEnRangoArt9 ⟨23⟩ true = true ∧
    penaReincidenciaEnRangoArt9 ⟨24⟩ true = true ∧
    penaReincidenciaEnRangoArt9 ⟨25⟩ true = false ∧
    prevaleceLeyEspecialDFU true true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_PasantiasEnElSectorEmpresarial
