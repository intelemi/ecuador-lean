import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ReconocimientoALosHeroesYHeroinasNacionales

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley de Reconocimiento a los Héroes y Heroínas Nacionales**
(R.O. No. 399, 9 de marzo de 2011; 15/15 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 2 regula la comisión calificadora ante el CPCCS (`3` miembros ordinarios y `5` si el postulante
    es servidor público de la Función Ejecutiva).
  - Art. 3 fija pensión mensual de `2` RBU (prevalece la de mayor valor si hay concurrencia con otra
    pensión de Seguridad Social por el mismo acto), puntaje inicial del `10 %` (`1000` bps) en concursos
    públicos e indemnización adicional de `1` RBU por año de servicio al separarse o jubilarse.
  - Disposición General Tercera fija `90` días al CPCCS para elaborar el Reglamento.
  - Disposición Final Primera otorga puntaje inicial del `5 %` (`500` bps) en concursos y pensión de `1` RBU
    mensual a ex combatientes vulnerables no remunerados ni pensionados calificados por el MIES.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ReconocimientoALosHeroesYHeroinasNacionales

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (15/15 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-reconocimiento-a-los-heroes-y-heroinas-nacionales"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 15
  , fechaVigenciaDesde := 20110309
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-transitoria-unica"
  , "disposicion-final-primera"
  , "disposicion-final-segunda"
  , "disposicion-final-tercera"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  , "disposicion-derogatoria-tercera"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive BeneficiarioPrelacionArt3 where
  | titularHeroe
  | conyugeOConvivienteSobreviviente
  | hijosMenoresOMayoresConDiscapacidadPermanente
  | padres
  deriving DecidableEq, Repr, BEq

inductive CategoriaTitularArt4 where
  | militar
  | policial
  | civil
  deriving DecidableEq, Repr, BEq

inductive InstitutoPagadorArt4 where
  | issfa
  | isspol
  | iess
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt1ActoHeroico : FormalisationBoundary :=
  { unidadId := "art-1"
  , conceptoIndeterminado := "Actos únicos, verificables, de valor, solidaridad y entrega más allá del comportamiento normal esperado"
  , motivoAbstencion := "La calificación de heroicidad extraordinaria exige valoración fáctica e histórica del acto por la comisión."
  , autoridadInterprete := "Comisión Verificadora y Calificadora ante el CPCCS"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

def actoHeroicoCalificableArt1 (masAllaDeberNormal : Bool) : Bool :=
  masAllaDeberNormal

def miembrosBaseComisionArt2 : Nat := 3
def miembrosAdicionalesEjecutivoArt2 : Nat := 2

def numeroIntegrantesComisionArt2 (esServidorPublico esFuncionEjecutiva : Bool) : Nat :=
  if !esServidorPublico then miembrosBaseComisionArt2
  else if esFuncionEjecutiva then miembrosBaseComisionArt2 + miembrosAdicionalesEjecutivoArt2
  else miembrosBaseComisionArt2 + 1

def rbuPensionHeroeArt3 : Nat := 2
def bonificacionConcursoHeroeBpsArt3 : PuntosBase := ⟨1000⟩
def rbuIndemnizacionPorAnioArt3 : Nat := 1

def pensionMensualHeroeArt3 (rbuCentavos otraPensionMismoActo : CentavosUSD) : CentavosUSD :=
  ⟨max (rbuPensionHeroeArt3 * rbuCentavos.valor) otraPensionMismoActo.valor⟩

def puntajeConcursoHeroeArt3 (puntajeBaseTotal : Nat) : Nat :=
  puntajeBaseTotal + aplicarPuntosBase puntajeBaseTotal bonificacionConcursoHeroeBpsArt3

def indemnizacionSeparacionHeroeArt3
    (aniosServicio : Anios) (rbuCentavos : CentavosUSD) (discapacidadPermanente : Bool) : CentavosUSD :=
  if discapacidadPermanente then
    ⟨aniosServicio.valor * rbuIndemnizacionPorAnioArt3 * rbuCentavos.valor⟩
  else ⟨0⟩

def ordenPrelacionValidoArt3 (b : BeneficiarioPrelacionArt3) : Nat :=
  match b with
  | .titularHeroe => 1
  | .conyugeOConvivienteSobreviviente => 2
  | .hijosMenoresOMayoresConDiscapacidadPermanente => 3
  | .padres => 4

def entidadPagadoraPensionArt4 (c : CategoriaTitularArt4) : InstitutoPagadorArt4 :=
  match c with
  | .militar => .issfa
  | .policial => .isspol
  | .civil => .iess

def sancionIncumplimientoAutoridadArt5 (incumpleLey : Bool) : Bool :=
  incumpleLey

def mantieneBeneficiosConDependenciaDG1 (bajoRelacionDependencia : Bool) : Bool :=
  let _ := bajoRelacionDependencia
  true

def interpretacionProBeneficiarioDG2 (opcionA opcionB : CentavosUSD) : CentavosUSD :=
  ⟨max opcionA.valor opcionB.valor⟩

def plazoReglamentoCpccsDG3 : Dias := ⟨90⟩

def reglamentoCpccsEnPlazoDG3 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ plazoReglamentoCpccsDG3.valor)

def anioCorteViudasDefensaDTU : Nat := 1993

def derechosExCombatientesProtegidosDTU
    (exComb1941 exComb1995 : Bool) (esViudaCalificadaHasta1993 : Bool) (anioCalifViuda : Nat) : Bool :=
  exComb1941 || exComb1995 ||
  (esViudaCalificadaHasta1993 && decide (anioCalifViuda ≤ anioCorteViudasDefensaDTU))

def bonificacionConcursoExCombatienteBpsDF1 : PuntosBase := ⟨500⟩
def rbuPensionVulnerableDF1 : Nat := 1

def puntajeConcursoExCombatienteDF1 (puntajeBaseTotal : Nat) : Nat :=
  puntajeBaseTotal + aplicarPuntosBase puntajeBaseTotal bonificacionConcursoExCombatienteBpsDF1

def pensionVulnerableExCombatienteDF1
    (esVulnerableMies noRemuneradoNiPensionado : Bool) (rbuCentavos : CentavosUSD) : CentavosUSD :=
  if esVulnerableMies && noRemuneradoNiPensionado then ⟨rbuPensionVulnerableDF1 * rbuCentavos.valor⟩
  else ⟨0⟩

def equiparadoBeneficiosHeroeDF2
    (beneficiarioLey1995 excluyeArt7 condecoradoCruzGuerra : Bool) : Bool :=
  (beneficiarioLey1995 && !excluyeArt7) || condecoradoCruzGuerra

def acreditacionVigenteValidaDF3 (calificadoSegunNormaVigente : Bool) : Bool :=
  calificadoSegunNormaVigente

def fechaCortePensionRetiroDD1 : FechaCalendario := ⟨1959, 3, 9⟩

def pensionEstadoPorFechaOCampania1941DD1
    (fechaObtencion : FechaCalendario) (exCombatiente1941 : Bool) : Bool :=
  exCombatiente1941 || fechaLt fechaObtencion fechaCortePensionRetiroDD1

-- ============================================================================
-- 5. Clasificación exhaustiva 15/15
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_mixta
    , resumen := "Objeto de la ley y exigencia de acto heroico más allá del cumplimiento normal del deber."
    , funcionesAsociadas := ["actoHeroicoCalificableArt1", "fronteraArt1ActoHeroico"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Trámite sumario ante el CPCCS y conformación de la Comisión Verificadora (3, 4 o 5 miembros)."
    , funcionesAsociadas := ["numeroIntegrantesComisionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Orden de prelación, pensión de 2 RBU (mayor valor), +10 % en concursos e indemnización de 1 RBU/año."
    , funcionesAsociadas := ["pensionMensualHeroeArt3", "puntajeConcursoHeroeArt3", "indemnizacionSeparacionHeroeArt3", "ordenPrelacionValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Asignación del servicio de pago de pensiones a ISSFA (militar), ISSPOL (policial) e IESS (civil)."
    , funcionesAsociadas := ["entidadPagadoraPensionArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Asignación con cargo al PGE y sanción de destitución a autoridades por incumplimiento."
    , funcionesAsociadas := ["sancionIncumplimientoAutoridadArt5"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Conservación íntegra de beneficios cuando el titular pase a laborar bajo relación de dependencia."
    , funcionesAsociadas := ["mantieneBeneficiosConDependenciaDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Regla de interpretación más favorable al beneficiario en caso de duda por IESS, ISSFA e ISSPOL."
    , funcionesAsociadas := ["interpretacionProBeneficiarioDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días al CPCCS para elaborar el Reglamento de la Ley."
    , funcionesAsociadas := ["reglamentoCpccsEnPlazoDG3"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Resguardo de pensiones de ex combatientes de 1941, 1995 y viudas calificadas hasta 1993."
    , funcionesAsociadas := ["derechosExCombatientesProtegidosDTU"] }
  , { unidadId := "disposicion-final-primera"
    , categoria := .regla_determinista
    , resumen := "Beneficios a combatientes 1981/1995 y desminado: +5 % en concursos y 1 RBU mensual en vulnerabilidad."
    , funcionesAsociadas := ["puntajeConcursoExCombatienteDF1", "pensionVulnerableExCombatienteDF1"] }
  , { unidadId := "disposicion-final-segunda"
    , categoria := .regla_derrotable
    , resumen := "Equiparación a beneficios de héroes para beneficiarios 1995 (salvo Art. 7) y Cruz de Guerra."
    , funcionesAsociadas := ["equiparadoBeneficiosHeroeDF2"] }
  , { unidadId := "disposicion-final-tercera"
    , categoria := .regla_determinista
    , resumen := "Exigencia de acreditación y calificación conforme disposiciones vigentes."
    , funcionesAsociadas := ["acreditacionVigenteValidaDF3"] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma a Ley de Seguridad Social FFAA: pensiones anteriores al 09-03-1959 y campaña de 1941."
    , funcionesAsociadas := ["pensionEstadoPorFechaOCampania1941DD1"] }
  , { unidadId := "disposicion-derogatoria-segunda"
    , categoria := .no_operativa
    , resumen := "Derogatorias parciales en el Título Sexto de la Ley de Seguridad Social de las FFAA."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-tercera"
    , categoria := .no_operativa
    , resumen := "Derogatoria del Art. 67 inc. 2 y Art. 131 de la Ley de Pensiones de las FFAA."
    , funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_pension_heroe_al_menos_2_rbu_art3 :
    ∀ (rbu otra : CentavosUSD),
      2 * rbu.valor ≤ (pensionMensualHeroeArt3 rbu otra).valor := by
  intro rbu otra
  unfold pensionMensualHeroeArt3 rbuPensionHeroeArt3
  exact Nat.le_max_left _ _

theorem thm_comision_calificadora_entre_3_y_5_art2 :
    ∀ (sp ej : Bool),
      3 ≤ numeroIntegrantesComisionArt2 sp ej ∧
      numeroIntegrantesComisionArt2 sp ej ≤ 5 := by
  intro sp ej
  unfold numeroIntegrantesComisionArt2 miembrosBaseComisionArt2 miembrosAdicionalesEjecutivoArt2
  cases sp <;> cases ej <;> simp

theorem thm_reglamento_cpccs_fuera_90_dias_dg3 :
    ∀ (d : Dias), d.valor > 90 → reglamentoCpccsEnPlazoDG3 d = false := by
  intro d hd
  unfold reglamentoCpccsEnPlazoDG3 plazoReglamentoCpccsDG3
  simp only [decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    actoHeroicoCalificableArt1 true = true ∧
    numeroIntegrantesComisionArt2 false false = 3 ∧
    numeroIntegrantesComisionArt2 true false = 4 ∧
    numeroIntegrantesComisionArt2 true true = 5 ∧
    pensionMensualHeroeArt3 ⟨46000⟩ ⟨50000⟩ = ⟨92000⟩ ∧
    pensionMensualHeroeArt3 ⟨46000⟩ ⟨100000⟩ = ⟨100000⟩ ∧
    puntajeConcursoHeroeArt3 10000 = 11000 ∧
    puntajeConcursoHeroeArt3 9 = 9 ∧
    puntajeConcursoHeroeArt3 10 = 11 ∧
    indemnizacionSeparacionHeroeArt3 ⟨10⟩ ⟨46000⟩ true = ⟨460000⟩ ∧
    indemnizacionSeparacionHeroeArt3 ⟨10⟩ ⟨46000⟩ false = ⟨0⟩ ∧
    ordenPrelacionValidoArt3 .titularHeroe = 1 ∧
    ordenPrelacionValidoArt3 .conyugeOConvivienteSobreviviente = 2 ∧
    ordenPrelacionValidoArt3 .hijosMenoresOMayoresConDiscapacidadPermanente = 3 ∧
    ordenPrelacionValidoArt3 .padres = 4 ∧
    entidadPagadoraPensionArt4 .militar = .issfa ∧
    entidadPagadoraPensionArt4 .policial = .isspol ∧
    entidadPagadoraPensionArt4 .civil = .iess ∧
    sancionIncumplimientoAutoridadArt5 true = true ∧
    mantieneBeneficiosConDependenciaDG1 true = true ∧
    interpretacionProBeneficiarioDG2 ⟨100⟩ ⟨200⟩ = ⟨200⟩ ∧
    reglamentoCpccsEnPlazoDG3 ⟨89⟩ = true ∧
    reglamentoCpccsEnPlazoDG3 ⟨90⟩ = true ∧
    reglamentoCpccsEnPlazoDG3 ⟨91⟩ = false ∧
    derechosExCombatientesProtegidosDTU false false true 1992 = true ∧
    derechosExCombatientesProtegidosDTU false false true 1993 = true ∧
    derechosExCombatientesProtegidosDTU false false true 1994 = false ∧
    puntajeConcursoExCombatienteDF1 10000 = 10500 ∧
    puntajeConcursoExCombatienteDF1 19 = 19 ∧
    puntajeConcursoExCombatienteDF1 20 = 21 ∧
    pensionVulnerableExCombatienteDF1 true true ⟨46000⟩ = ⟨46000⟩ ∧
    pensionVulnerableExCombatienteDF1 true false ⟨46000⟩ = ⟨0⟩ ∧
    equiparadoBeneficiosHeroeDF2 true true false = false ∧
    equiparadoBeneficiosHeroeDF2 true false false = true ∧
    acreditacionVigenteValidaDF3 true = true ∧
    pensionEstadoPorFechaOCampania1941DD1 ⟨1959, 3, 8⟩ false = true ∧
    pensionEstadoPorFechaOCampania1941DD1 ⟨1959, 3, 9⟩ false = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ReconocimientoALosHeroesYHeroinasNacionales
