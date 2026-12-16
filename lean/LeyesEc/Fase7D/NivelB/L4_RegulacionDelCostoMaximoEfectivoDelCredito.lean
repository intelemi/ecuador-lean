import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_RegulacionDelCostoMaximoEfectivoDelCredito

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos,
sin evaluación nativa) de la **Ley de Regulación del Costo Máximo Efectivo del Crédito**
(R.O. Suplemento 135, 26-07-2007; 24/24 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 5 fija término de `8` días para interponer el recurso de reposición.
  - Art. 9 fija tope tarifario = promedio ponderado + `2` desviaciones estándar (`95 %` confiabilidad),
    publicación semestral y prohíbe comisiones de crédito y cargos por prepago en tasa reajustable.
  - Art. 11 dispone evaluación independiente cada `2` años por técnicos contratados por la SBS.
  - Art. 12 fija tasa efectiva máxima = promedio ponderado + `2` desviaciones estándar, vigencia mensual
    sobre `4` meses base y prohibición penal de superar el tope máximo al contratar.
  - Art. 13 distribuye el `3,9 %` (`390` bps) de intereses de bonos del Estado en `40 %` Salud (`4000` bps),
    `20 %` infraestructura Educación (`2000` bps), `10 %` alfabetización (`1000` bps), `10 %` SOLCA/Filantropía
    (`1000` bps) y `20 %` becas IECE (`2000` bps).
  - Disposición General Segunda prohíbe comisiones en ventas comerciales a crédito y fija multa de `5` veces
    el valor del crédito otorgado.
  - Disposiciones Transitorias Segunda y Tercera fijan plazo de `30` días.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_RegulacionDelCostoMaximoEfectivoDelCredito

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (24/24 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-regulacion-del-costo-maximo-efectivo-del-credito"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 24
  , fechaVigenciaDesde := 20070726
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
  , "art-8"
  , "art-9"
  , "art-10"
  , "art-11"
  , "art-12"
  , "art-13"
  , "art-14"
  , "art-15"
  , "art-16"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SegmentoCreditoArt12 where
  | comercial
  | consumo
  | vivienda
  | microcredito
  deriving DecidableEq, Repr, BEq

inductive TipoDestinoInteresBonosArt13 where
  | saludPersonal
  | educacionInfraestructura
  | campanasAlfabetizacion
  | solcaYFilantropia
  | becasIECE
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt12CalculoEstadisticoBCE : FormalisationBoundary :=
  { unidadId := "art-12"
  , conceptoIndeterminado := "Cálculo empírico de promedios ponderados y desviaciones estándares por segmento"
  , motivoAbstencion :=
      "Los parámetros numéricos mensuales de tasas activas y pasivas dependen de las series estadísticas reportadas por las entidades al BCE."
  , autoridadInterprete := "Directorio del Banco Central del Ecuador"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def operacionPermitidaSociedadFinancieraArt1Art3
    (esCaptacionLitA esOperacionLitG : Bool) : Bool :=
  !esCaptacionLitA && !esOperacionLitG

def fondoLiquidezValidoArt2
    (aportesPrivadosExclusivos recursosEstatales invierteTitulosPublicos reinvierteRendimientos : Bool) : Bool :=
  aportesPrivadosExclusivos && !recursosEstatales && !invierteTitulosPublicos && reinvierteRendimientos

def aclaracionAlcanceArt90Art4 (soloEfectosIncisoAnterior : Bool) : Bool :=
  soloEfectosIncisoAnterior

def terminoRecursoReposicionArt5 : Dias := ⟨8⟩

def recursoReposicionEnTerminoArt5 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ terminoRecursoReposicionArt5.valor)

def practicaCompetitivaValidaArt6
    (fijaPreciosOImpideCompetencia excluyeAdultosMayoresOJubilados : Bool) : Bool :=
  !fijaPreciosOImpideCompetencia && !excluyeAdultosMayoresOJubilados

def tieneFueroCorteSuperiorArt7 (esDirectivoSuperIntendenteOInterventorAGD : Bool) : Bool :=
  esDirectivoSuperIntendenteOInterventorAGD

def regimenPersonalSBSArt8 (sujetoALeyServicioCivil : Bool) : Bool :=
  sujetoALeyServicioCivil

-- Art. 9 (tope = promedio + 2 desviaciones; 95 % confiabilidad; prohibición comisiones y prepago)
def factorDesviacionesTopeArt9 : Nat := 2
def porcentajeConfiabilidadArt9 : Nat := 95

def topeTarifaServicioBpsArt9 (promedioBps desviacionBps : PuntosBase) : PuntosBase :=
  ⟨promedioBps.valor + factorDesviacionesTopeArt9 * desviacionBps.valor⟩

def cobroTarifaValidoArt9
    (tarifaBps promedioBps desviacionBps : PuntosBase)
    (servicioPrestado cobroComisionCredito cargoPrepagoReajustable : Bool) (confiabilidad : Nat) : Bool :=
  servicioPrestado && !cobroComisionCredito && !cargoPrepagoReajustable &&
  decide (confiabilidad = porcentajeConfiabilidadArt9) &&
  decide (tarifaBps.valor ≤ (topeTarifaServicioBpsArt9 promedioBps desviacionBps).valor)

def dividendoAmortizacionGradualArt10 (interesCentavos tramoAmortizacionCentavos : CentavosUSD) : CentavosUSD :=
  ⟨interesCentavos.valor + tramoAmortizacionCentavos.valor⟩

def frecuenciaEvaluacionIndependienteAniosArt11 : Anios := ⟨2⟩

def evaluacionIndependienteEnPlazoArt11 (aniosDesdeUltima : Anios) (tecnicoIndependiente : Bool) : Bool :=
  tecnicoIndependiente && decide (aniosDesdeUltima.valor ≤ frecuenciaEvaluacionIndependienteAniosArt11.valor)

-- Art. 12 (promedio + 2 desviaciones; base 4 meses)
def factorDesviacionesTopeArt12 : Nat := 2
def mesesBaseCalculoArt12 : Meses := ⟨4⟩

def tasaMaximaEfectivaBpsArt12 (promedioBps desviacionBps : PuntosBase) : PuntosBase :=
  ⟨promedioBps.valor + factorDesviacionesTopeArt12 * desviacionBps.valor⟩

def contratacionCreditoValidaArt12
    (_seg : SegmentoCreditoArt12) (tasaPactadaBps promedioBps desviacionBps : PuntosBase)
    (mesesBase : Meses) (constaTasaEfectiva : Bool) : Bool :=
  constaTasaEfectiva &&
  decide (mesesBase.valor = mesesBaseCalculoArt12.valor) &&
  decide (tasaPactadaBps.valor ≤ (tasaMaximaEfectivaBpsArt12 promedioBps desviacionBps).valor)

-- Art. 13 (3,9 % = 390 bps; distribución 40/20/10/10/20 %)
def bpsInteresBonosEstadoArt13 : PuntosBase := ⟨390⟩

def bpsDestinoBonosArt13 (d : TipoDestinoInteresBonosArt13) : PuntosBase :=
  match d with
  | .saludPersonal => ⟨4000⟩
  | .educacionInfraestructura => ⟨2000⟩
  | .campanasAlfabetizacion => ⟨1000⟩
  | .solcaYFilantropia => ⟨1000⟩
  | .becasIECE => ⟨2000⟩

def interesTotalBonosCentavosArt13 (capitalBonosCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase capitalBonosCentavos.valor bpsInteresBonosEstadoArt13⟩

def asignacionDestinoBonosCentavosArt13
    (interesTransferidoCentavos : CentavosUSD) (d : TipoDestinoInteresBonosArt13) : CentavosUSD :=
  ⟨aplicarPuntosBase interesTransferidoCentavos.valor (bpsDestinoBonosArt13 d)⟩

def fideicomisoAGDValidoArt14
    (enCFN soloPagoDepositantesGarantizados gastoCorrienteOCapital : Bool) : Bool :=
  enCFN && soloPagoDepositantesGarantizados && !gastoCorrienteOCapital

def derogaDisposicionNovenaArt15 (aplicable : Bool) : Bool :=
  !aplicable

def derogaArt30ReordenamientoArt16 (aplicable : Bool) : Bool :=
  !aplicable

-- Disposiciones Generales, Transitorias y Final
def transparenciaPublicitariaDG1 (cobraComisionOtorgamiento divulgaCostoEfectivo : Bool) : Bool :=
  !cobraComisionOtorgamiento && divulgaCostoEfectivo

def multiplicadorMultaUsuraComercialDG2 : Nat := 5

def ventaComercialCreditoValidaDG2
    (tasaCobradaBps tasaMaximaConsumoBps : PuntosBase) (cobraComision : Bool) : Bool :=
  !cobraComision && decide (tasaCobradaBps.valor ≤ tasaMaximaConsumoBps.valor)

def multaVentaComercialUsurariaDG2 (montoCreditoCentavos : CentavosUSD) : CentavosUSD :=
  ⟨montoCreditoCentavos.valor * multiplicadorMultaUsuraComercialDG2⟩

def controlCumplimientoSuperintendenciasDG3 (superBancosOSuperCompanias : Bool) : Bool :=
  superBancosOSuperCompanias

def debeDenunciarUsuraDG4 (configuradaUsura : Bool) (remiteMinisterioPublico : Bool) : Bool :=
  !configuradaUsura || remiteMinisterioPublico

def reajusteContratosAnterioresDT1 (aplicaRegulacionBCE : Bool) : Bool :=
  aplicaRegulacionBCE

def plazoRestitucionFondoLiquidezDT2 : Dias := ⟨30⟩
def plazoNormativaYSegmentosDT3 : Dias := ⟨30⟩

def restitucionEnPlazoDT2 (diasDesdeRO : Dias) (partesIgualesSaludEducacion : Bool) : Bool :=
  partesIgualesSaludEducacion && decide (diasDesdeRO.valor ≤ plazoRestitucionFondoLiquidezDT2.valor)

def normativaYSegmentosEnPlazoDT3 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoNormativaYSegmentosDT3.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaRO : Dias) : Bool :=
  publicadaEnRO && decide (diaRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 24/24
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Reforma que prohíbe a sociedades financieras realizar captaciones del literal a) y operaciones del literal g) del Art. 51."
    , funcionesAsociadas := ["operacionPermitidaSociedadFinancieraArt1Art3"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Fondo de Liquidez privado exclusivo de instituciones financieras privadas, prohibición de recursos o títulos estatales y reinversión obligatoria."
    , funcionesAsociadas := ["fondoLiquidezValidoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Sustitución del Art. 53 sobre operaciones permitidas a sociedades financieras excepto literales a) y g) del Art. 51."
    , funcionesAsociadas := ["operacionPermitidaSociedadFinancieraArt1Art3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Reforma interpretativa de precisión sobre el alcance del Art. 90 de la Ley General de Instituciones del Sistema Financiero."
    , funcionesAsociadas := ["aclaracionAlcanceArt90Art4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Término de 8 días para interponer el recurso de reposición desde la notificación del acto impugnado."
    , funcionesAsociadas := ["recursoReposicionEnTerminoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Prohibición de prácticas anticompetitivas y de exclusión de adultos mayores y jubilados como sujetos de crédito."
    , funcionesAsociadas := ["practicaCompetitivaValidaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Fuero de Corte Superior para directivos de la AGD, intendentes, directores, interventores y liquidadores de la SBS."
    , funcionesAsociadas := ["tieneFueroCorteSuperiorArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Sujeción de funcionarios y empleados de la SBS al régimen de servicio civil y carrera administrativa."
    , funcionesAsociadas := ["regimenPersonalSBSArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Tope tarifario = promedio + 2 desviaciones (95 % confiabilidad), prohibición de comisiones de crédito y cargos por prepago en tasa reajustable."
    , funcionesAsociadas := ["topeTarifaServicioBpsArt9", "cobroTarifaValidoArt9"] }
  , { unidadId := "art-10"
    , categoria := .definicion
    , resumen := "Definición de dividendo en préstamos de amortización gradual como suma de interés y cuota de amortización."
    , funcionesAsociadas := ["dividendoAmortizacionGradualArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Evaluación independiente bienal (cada 2 años) de la regulación financiera contratada por la SBS."
    , funcionesAsociadas := ["evaluacionIndependienteEnPlazoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_mixta
    , resumen := "Costo máximo efectivo del crédito, constancia obligatoria de tasa efectiva, cálculo por segmento (4 meses base, promedio + 2 desviaciones) y tope penal."
    , funcionesAsociadas := ["tasaMaximaEfectivaBpsArt12", "contratacionCreditoValidaArt12", "fronteraArt12CalculoEstadisticoBCE"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Transferencia del 3,9 % de intereses de bonos del Estado en BCE y distribución presupuestaria (40 % Salud, 20 % Educación, 10 % Alfabetización, 10 % SOLCA, 20 % IECE)."
    , funcionesAsociadas := ["interesTotalBonosCentavosArt13", "asignacionDestinoBonosCentavosArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Fideicomiso de la AGD en CFN destinado exclusivamente al pago de depositantes garantizados sin financiar gasto corriente ni capital."
    , funcionesAsociadas := ["fideicomisoAGDValidoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa de la Disposición General Novena de la Ley para la Transformación Económica del Ecuador."
    , funcionesAsociadas := ["derogaDisposicionNovenaArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa del artículo 30 de la Ley de Reordenamiento en Materia Económica en el Área Tributario-Financiera."
    , funcionesAsociadas := ["derogaArt30ReordenamientoArt16"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de normas sobre comisiones de crédito y deber de transparencia publicitaria del costo nominal y efectivo."
    , funcionesAsociadas := ["transparenciaPublicitariaDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Tope de tasa de consumo en ventas comerciales a crédito, prohibición de comisiones y multa de 5 veces el valor del crédito."
    , funcionesAsociadas := ["ventaComercialCreditoValidaDG2", "multaVentaComercialUsurariaDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Competencia de control de la Superintendencia de Bancos y Seguros y de la Superintendencia de Compañías."
    , funcionesAsociadas := ["controlCumplimientoSuperintendenciasDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Obligación de los Superintendentes de denunciar ante el Ministerio Público los casos de usura."
    , funcionesAsociadas := ["debeDenunciarUsuraDG4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Sujeción del reajuste de créditos anteriores a las regulaciones de transición del Directorio del BCE."
    , funcionesAsociadas := ["reajusteContratosAnterioresDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para restituir aportes estatales del Fondo de Liquidez destinados en partes iguales a Salud y Educación."
    , funcionesAsociadas := ["restitucionEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 30 días para que SBS, SC y BCE expidan la normativa de aplicación y caracterización de segmentos."
    , funcionesAsociadas := ["normativaYSegmentosEnPlazoDT3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_suma_porcentajes_bonos_100_por_ciento_art13 :
    (bpsDestinoBonosArt13 .saludPersonal).valor +
    (bpsDestinoBonosArt13 .educacionInfraestructura).valor +
    (bpsDestinoBonosArt13 .campanasAlfabetizacion).valor +
    (bpsDestinoBonosArt13 .solcaYFilantropia).valor +
    (bpsDestinoBonosArt13 .becasIECE).valor = 10000 := by
  rfl

theorem thm_comision_credito_siempre_prohibida_art9 :
    ∀ (t p d : PuntosBase) (sp cp : Bool) (c : Nat),
      cobroTarifaValidoArt9 t p d sp true cp c = false := by
  intro t p d sp cp c
  unfold cobroTarifaValidoArt9
  simp

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 1 - 8 (frontera 7/8/9 días)
    operacionPermitidaSociedadFinancieraArt1Art3 false false = true ∧
    fondoLiquidezValidoArt2 true false false true = true ∧
    aclaracionAlcanceArt90Art4 true = true ∧
    recursoReposicionEnTerminoArt5 ⟨7⟩ = true ∧
    recursoReposicionEnTerminoArt5 ⟨8⟩ = true ∧
    recursoReposicionEnTerminoArt5 ⟨9⟩ = false ∧
    practicaCompetitivaValidaArt6 false false = true ∧
    tieneFueroCorteSuperiorArt7 true = true ∧
    regimenPersonalSBSArt8 true = true ∧
    -- Art. 9 - 12 (desv=2, conf=95, eval=2 años, base=4 meses)
    topeTarifaServicioBpsArt9 ⟨500⟩ ⟨50⟩ = ⟨600⟩ ∧
    cobroTarifaValidoArt9 ⟨600⟩ ⟨500⟩ ⟨50⟩ true false false 94 = false ∧
    cobroTarifaValidoArt9 ⟨600⟩ ⟨500⟩ ⟨50⟩ true false false 95 = true ∧
    cobroTarifaValidoArt9 ⟨600⟩ ⟨500⟩ ⟨50⟩ true false false 96 = false ∧
    cobroTarifaValidoArt9 ⟨601⟩ ⟨500⟩ ⟨50⟩ true false false 95 = false ∧
    dividendoAmortizacionGradualArt10 ⟨100⟩ ⟨400⟩ = ⟨500⟩ ∧
    evaluacionIndependienteEnPlazoArt11 ⟨1⟩ true = true ∧
    evaluacionIndependienteEnPlazoArt11 ⟨2⟩ true = true ∧
    evaluacionIndependienteEnPlazoArt11 ⟨3⟩ true = false ∧
    tasaMaximaEfectivaBpsArt12 ⟨1000⟩ ⟨100⟩ = ⟨1200⟩ ∧
    contratacionCreditoValidaArt12 .consumo ⟨1200⟩ ⟨1000⟩ ⟨100⟩ ⟨3⟩ true = false ∧
    contratacionCreditoValidaArt12 .consumo ⟨1200⟩ ⟨1000⟩ ⟨100⟩ ⟨4⟩ true = true ∧
    contratacionCreditoValidaArt12 .consumo ⟨1200⟩ ⟨1000⟩ ⟨100⟩ ⟨5⟩ true = false ∧
    contratacionCreditoValidaArt12 .consumo ⟨1201⟩ ⟨1000⟩ ⟨100⟩ ⟨4⟩ true = false ∧
    -- Art. 13 - 16 (390 bps; 40/20/10/10/20 %)
    interesTotalBonosCentavosArt13 ⟨10000⟩ = ⟨390⟩ ∧
    asignacionDestinoBonosCentavosArt13 ⟨10000⟩ .saludPersonal = ⟨4000⟩ ∧
    asignacionDestinoBonosCentavosArt13 ⟨10000⟩ .educacionInfraestructura = ⟨2000⟩ ∧
    asignacionDestinoBonosCentavosArt13 ⟨10000⟩ .campanasAlfabetizacion = ⟨1000⟩ ∧
    asignacionDestinoBonosCentavosArt13 ⟨10000⟩ .solcaYFilantropia = ⟨1000⟩ ∧
    asignacionDestinoBonosCentavosArt13 ⟨10000⟩ .becasIECE = ⟨2000⟩ ∧
    fideicomisoAGDValidoArt14 true true false = true ∧
    derogaDisposicionNovenaArt15 false = true ∧
    derogaArt30ReordenamientoArt16 false = true ∧
    -- Disposiciones (multa 5x; fronteras 29/30/31 días)
    transparenciaPublicitariaDG1 false true = true ∧
    ventaComercialCreditoValidaDG2 ⟨1500⟩ ⟨1500⟩ false = true ∧
    multaVentaComercialUsurariaDG2 ⟨1000⟩ = ⟨5000⟩ ∧
    controlCumplimientoSuperintendenciasDG3 true = true ∧
    debeDenunciarUsuraDG4 true true = true ∧
    reajusteContratosAnterioresDT1 true = true ∧
    restitucionEnPlazoDT2 ⟨29⟩ true = true ∧
    restitucionEnPlazoDT2 ⟨30⟩ true = true ∧
    restitucionEnPlazoDT2 ⟨31⟩ true = false ∧
    normativaYSegmentosEnPlazoDT3 ⟨29⟩ = true ∧
    normativaYSegmentosEnPlazoDT3 ⟨30⟩ = true ∧
    normativaYSegmentosEnPlazoDT3 ⟨31⟩ = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_RegulacionDelCostoMaximoEfectivoDelCredito
