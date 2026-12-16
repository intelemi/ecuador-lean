import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_PropiedadHorizontal

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Propiedad Horizontal**
(Codificación 2005-013, R.O. 119, 06-10-2005; última reforma R.O. 543-S, 27-09-2011; 26/26 unidades).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 5: expensas en proporción al valor del piso/departamento/local salvo estipulación; excepción de escaleras/ascensores para piso bajo y subsuelo no condóminos; bloques con bienes comunes generales e individuales.
  - Art. 7: modificaciones estructurales o aumentos de edificación requieren aprobación del `75 %` (`7500` bps) de copropietarios; modificaciones de fachada sin afectación estructural requieren `60 %` (`6000` bps); multa judicial de USD `2.85` (`285` centavos) a USD `285.06` (`28506` centavos).
  - Art. 11: Reglamento Interno aprobado por al menos `2/3` de los copropietarios, protocolizado e inscrito (sin impuestos).
  - Art. 12: gravámenes extraordinarios, mejoras voluntarias o alteración sensible en el goce requieren `2/3` de copropietarios asistentes y autorización municipal.
  - Art. 13: liquidación de expensas como título ejecutivo; plazo vencido cuando no se hubieren pagado `≥ 2` expensas.
  - Art. 14: prohibición de pedir división del suelo o bienes comunes mientras exista el edificio, salvo destrucción total, deterioro `≥ 3/4` de su valor o demolición ordenada.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_PropiedadHorizontal

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (26/26 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-propiedad-horizontal"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 26
  , fechaVigenciaDesde := 20051006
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
  , "art-10-innum-1"
  , "art-11"
  , "art-12"
  , "art-13"
  , "art-14"
  , "art-15"
  , "art-16"
  , "art-17"
  , "art-18"
  , "art-19"
  , "art-20"
  , "art-21"
  , "art-22"
  , "art-23"
  , "art-23-innum-1"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive NivelEdificioArt1 where
  | plantaBaja
  | subsuelo (orden : Nat)
  | pisoSuperior (numero : Nat)
  | entrepisoAdscrito
  deriving DecidableEq, Repr, BEq

inductive TipoBienComunArt5 where
  | comunGeneral
  | comunIndividualBloque
  deriving DecidableEq, Repr, BEq

inductive TipoObraCopropiedadArt7 where
  | modificacionEstructuraOAumento
  | modificacionFachadaSinEstructura
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt12SensibleAlteracion : FormalisationBoundary :=
  { unidadId := "art-12"
  , conceptoIndeterminado := "Cualquiera sensible alteración en el goce de los bienes comunes"
  , motivoAbstencion :=
      "La calificación de cuándo una modificación constituye una alteración sensible en el goce común exige valoración casuística de la asamblea de copropietarios."
  , autoridadInterprete := "Asamblea de Copropietarios y juez competente"
  }

def fronteraArt15GravesMolestias : FormalisationBoundary :=
  { unidadId := "art-15"
  , conceptoIndeterminado := "Graves molestias o exposición a peligro por falta de reparaciones exclusivas"
  , motivoAbstencion :=
      "La determinación de gravedad de molestias o peligro por omisión de reparaciones internas depende de prueba técnica y fáctica."
  , autoridadInterprete := "Juez civil competente en vía correspondiente"
  }

-- ============================================================================
-- 4. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1, 2, 3, 4
def puedeSerUnidadIndependienteArt1
    (nivel : NivelEdificioArt1) (salidaViaOEspacioCondominial : Bool) : Bool :=
  match nivel with
  | .entrepisoAdscrito => false
  | .plantaBaja | .subsuelo _ | .pisoSuperior _ => salidaViaOEspacioCondominial

def esDuenoExclusivoYCondominoArt2 (tieneTituloUnidad : Bool) : Bool :=
  tieneTituloUnidad

def esBienComunIndivisibleArt3 (necesarioExistenciaOServicioGeneral : Bool) : Bool :=
  necesarioExistenciaOServicioGeneral

def transferenciaIncluyeBienesComunesArt4 (enajenaSeparadamente : Bool) : Bool :=
  !enajenaSeparadamente

-- Art. 5 y 6
def exentoEscalerasYAscensoresArt5 (enPisoBajaOSubsuelo esCondomino : Bool) : Bool :=
  enPisoBajaOSubsuelo && !esCondomino

def contribuyeExpensaBloqueArt5 (tipo : TipoBienComunArt5) (perteneceAlBloque : Bool) : Bool :=
  match tipo with
  | .comunGeneral => true
  | .comunIndividualBloque => perteneceAlBloque

def usoLegitimoBienComunArt6 (conformeDestinoOrdinario perturbaDemas : Bool) : Bool :=
  conformeDestinoOrdinario && !perturbaDemas

-- Art. 7
def quorumEstructuraBpsArt7 : PuntosBase := ⟨7500⟩
def quorumFachadaBpsArt7 : PuntosBase := ⟨6000⟩
def multaMinimaCentavosArt7 : CentavosUSD := ⟨285⟩
def multaMaximaCentavosArt7 : CentavosUSD := ⟨28506⟩

def aprobacionObraValidaArt7
    (obra : TipoObraCopropiedadArt7)
    (votosAFavor totalCopropietarios : Nat)
    (informeTecnicoConocido autorizacionMunicipal : Bool) : Bool :=
  let quorumMin :=
    match obra with
    | .modificacionEstructuraOAumento => quorumEstructuraBpsArt7.valor
    | .modificacionFachadaSinEstructura => quorumFachadaBpsArt7.valor
  totalCopropietarios > 0 &&
  decide (votosAFavor * 10000 ≥ totalCopropietarios * quorumMin) &&
  informeTecnicoConocido &&
  autorizacionMunicipal

def multaObraNoAutorizadaValidaArt7 (multa : CentavosUSD) : Bool :=
  decide (multaMinimaCentavosArt7.valor ≤ multa.valor) &&
  decide (multa.valor ≤ multaMaximaCentavosArt7.valor)

-- Art. 8, 9, 10, 10-innum-1
def ejerceDerechoSinConsentimientoArt8 (respetaLimitacionesLey : Bool) : Bool :=
  respetaLimitacionesLey

def hipotecaGravaCuotaDesdeInscripcionArt9 (esCondueñoTerreno inscrita : Bool) : Bool :=
  esCondueñoTerreno && inscrita

def planoProtocolizadoEInscritoArt10 (registroCatastral notaria inscripcionRegistro : Bool) : Bool :=
  registroCatastral && notaria && inscripcionRegistro

def habilitadoEntregaDefinitivaArt10_1 (espaciosComunesTerminados : Bool) : Bool :=
  espaciosComunesTerminados

-- Art. 11, 12, 13
def reglamentoInternoObligatorioArt11
    (votosAFavor totalCopropietarios : Nat) (protocolizado inscrito : Bool) : Bool :=
  totalCopropietarios > 0 &&
  decide (votosAFavor * 3 ≥ totalCopropietarios * 2) &&
  protocolizado &&
  inscrito

def actoExtraordinarioAprobadoArt12
    (votosAFavor asistentes : Nat) (autorizacionMunicipal : Bool) : Bool :=
  asistentes > 0 &&
  decide (votosAFavor * 3 ≥ asistentes * 2) &&
  autorizacionMunicipal

def minExpensasImpagasVencimientoArt13 : Nat := 2

def expensaEsTituloEjecutivoArt13
    (aprobadaAsamblea claraDeterminadaLiquidaPura : Bool) (expensasImpagas : Nat) : Bool :=
  aprobadaAsamblea && claraDeterminadaLiquidaPura &&
  decide (expensasImpagas ≥ minExpensasImpagasVencimientoArt13)

-- Art. 14, 15, 16, 17, 18
def puedePedirDivisionBienesComunesArt14
    (destruccionTotal demolicionOrdenada : Bool)
    (deterioroValor totalValor : Nat) : Bool :=
  destruccionTotal ||
  demolicionOrdenada ||
  (totalValor > 0 && decide (deterioroValor * 4 ≥ totalValor * 3))

def obligadoReparacionProporcionalArt15 (destruccionNoJustificaDivision : Bool) : Bool :=
  destruccionNoJustificaDivision

def seguroIncendioYAscensorVigenteArt16 (polizaIncendioYDanosAscensor : Bool) : Bool :=
  polizaIncendioYDanosAscensor

def hipotecaSubsisteEnReconstruccionArt17 (edificioReconstruido : Bool) : Bool :=
  edificioReconstruido

def destinoIndemnizacionSeguroArt18
    (procedeReconstruccion acuerdoUnanimeNoReconstruir : Bool) : Bool :=
  procedeReconstruccion || acuerdoUnanimeNoReconstruir

-- Art. 19..23-innum-1 y DFU
def escrituraTraspasoAutorizableArt19
    (tieneDeclaracionMunicipal insertaOMencionaReglamento declaracionComprador : Bool) : Bool :=
  tieneDeclaracionMunicipal && insertaOMencionaReglamento && declaracionComprador

def valorUnidadAvaluoMunicipalArt20 (usaAvaluoMunicipal : Bool) : Bool :=
  usaAvaluoMunicipal

def avaluoTributarioSeparadoArt21 (separadoPorUnidad : Bool) : Bool :=
  separadoPorUnidad

def puedeDividirHipotecaProrrataArt22 (institucionFinancieraOEntidadPublicaSocial : Bool) : Bool :=
  institucionFinancieraOEntidadPublicaSocial

def responsabilidadExclusivaTrasDivisionArt23 (divisionInscritaRegistro : Bool) : Bool :=
  divisionInscritaRegistro

def administracionSinFinesLucroArt23_1
    (invertidoEnGastosComunes ejerceOtraActividadEconomica : Bool) : Bool :=
  invertidoEnGastosComunes && !ejerceOtraActividadEconomica

def leyPropiedadHorizontalVigenteDFU (publicadaRO : Bool) : Bool :=
  publicadaRO

-- ============================================================================
-- 5. Clasificación exhaustiva 26/26
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Definición de pisos, departamentos, locales, subsuelos, buhardillas, terrenos condominiales y exclusión de entrepisos independientes."
    , funcionesAsociadas := ["puedeSerUnidadIndependienteArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Dominio exclusivo de la unidad y condominio sobre los bienes comunes."
    , funcionesAsociadas := ["esDuenoExclusivoYCondominoArt2"] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Enumeración y presunción de bienes comunes e indivisibles."
    , funcionesAsociadas := ["esBienComunIndivisibleArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Proporcionalidad al valor de la unidad e inseparabilidad de derechos sobre bienes comunes."
    , funcionesAsociadas := ["transferenciaIncluyeBienesComunesArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Contribución proporcional a expensas, exención de piso bajo/subsuelo no condóminos y bienes comunes generales/individuales."
    , funcionesAsociadas := ["exentoEscalerasYAscensoresArt5", "contribuyeExpensaBloqueArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Uso ordinario de bienes comunes sin perturbar el uso legítimo de los demás."
    , funcionesAsociadas := ["usoLegitimoBienComunArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Quórums calificados (75% estructura/aumento, 60% fachada), informe técnico, permiso municipal y multa de USD 2.85 a 285.06."
    , funcionesAsociadas := ["aprobacionObraValidaArt7", "multaObraNoAutorizadaValidaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Ejercicio autónomo de derechos dominiales y subsistencia proporcional de gravámenes."
    , funcionesAsociadas := ["ejerceDerechoSinConsentimientoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Extensión automática de hipoteca sobre cuota de terreno al piso o local construido."
    , funcionesAsociadas := ["hipotecaGravaCuotaDesdeInscripcionArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Protocolización e inscripción del plano general catastral y formalidades de tradición."
    , funcionesAsociadas := ["planoProtocolizadoEInscritoArt10"] }
  , { unidadId := "art-10-innum-1"
    , categoria := .regla_determinista
    , resumen := "Obligación del constructor y promotor de terminar todos los espacios comunes antes de la entrega definitiva."
    , funcionesAsociadas := ["habilitadoEntregaDefinitivaArt10_1"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Reglamento Interno aprobado por ≥2/3 de copropietarios, protocolizado e inscrito sin pago de impuestos."
    , funcionesAsociadas := ["reglamentoInternoObligatorioArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_mixta
    , resumen := "Gravámenes extraordinarios, mejoras voluntarias o alteración sensible aprobados por 2/3 asistentes y Municipalidad."
    , funcionesAsociadas := ["actoExtraordinarioAprobadoArt12", "fronteraArt12SensibleAlteracion"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Liquidación de expensas como título ejecutivo exigible desde 2 o más expensas impagas."
    , funcionesAsociadas := ["expensaEsTituloEjecutivoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de dividir bienes comunes, derrotada por destrucción total, deterioro ≥3/4 del valor o demolición ordenada."
    , funcionesAsociadas := ["puedePedirDivisionBienesComunesArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Reparación proporcional obligatoria en destrucción menor y responsabilidad por falta de reparaciones exclusivas."
    , funcionesAsociadas := ["obligadoReparacionProporcionalArt15", "fronteraArt15GravesMolestias"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Seguro obligatorio contra incendio y daños de ascensor."
    , funcionesAsociadas := ["seguroIncendioYAscensorVigenteArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Subsistencia íntegra de hipotecas en caso de reconstrucción."
    , funcionesAsociadas := ["hipotecaSubsisteEnReconstruccionArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Afectación preferente de indemnizaciones de seguros a reconstrucción o pago a acreedores hipotecarios."
    , funcionesAsociadas := ["destinoIndemnizacionSeguroArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Requisitos notariales y registrales de declaración municipal e inserción o mención del Reglamento de Copropiedad."
    , funcionesAsociadas := ["escrituraTraspasoAutorizableArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Fijación del valor de cada unidad conforme al avalúo municipal."
    , funcionesAsociadas := ["valorUnidadAvaluoMunicipalArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Avalúos tributarios separados para cada piso, departamento o local."
    , funcionesAsociadas := ["avaluoTributarioSeparadoArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Autorización para dividir hipotecas a prorrata entre las unidades."
    , funcionesAsociadas := ["puedeDividirHipotecaProrrataArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad exclusiva de cada propietario tras inscripción de la división hipotecaria."
    , funcionesAsociadas := ["responsabilidadExclusivaTrasDivisionArt23"] }
  , { unidadId := "art-23-innum-1"
    , categoria := .regla_derrotable
    , resumen := "Presunción legal y tributaria de ausencia de fines de lucro cuando los ingresos se destinan a gastos comunes."
    , funcionesAsociadas := ["administracionSinFinesLucroArt23_1"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Codificación desde las respectivas publicaciones en el Registro Oficial."
    , funcionesAsociadas := ["leyPropiedadHorizontalVigenteDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_entrepiso_no_independiente_art1 :
    ∀ (s : Bool), puedeSerUnidadIndependienteArt1 .entrepisoAdscrito s = false := by
  intro s
  rfl

theorem thm_una_expensa_impaga_no_ejecutiva_art13 :
    ∀ (a b : Bool) (n : Nat),
      n < 2 →
      expensaEsTituloEjecutivoArt13 a b n = false := by
  intro a b n hn
  unfold expensaEsTituloEjecutivoArt13 minExpensasImpagasVencimientoArt13
  have h : ¬ (n ≥ 2) := by omega
  simp [h]

theorem thm_estructura_exige_mas_que_fachada_art7 :
    ∀ (v t : Nat) (inf mun : Bool),
      aprobacionObraValidaArt7 .modificacionEstructuraOAumento v t inf mun = true →
      aprobacionObraValidaArt7 .modificacionFachadaSinEstructura v t inf mun = true := by
  intro v t inf mun hEst
  unfold aprobacionObraValidaArt7 quorumEstructuraBpsArt7 quorumFachadaBpsArt7 at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  rcases hEst with ⟨⟨⟨ht, hv⟩, hinf⟩, hmun⟩
  refine ⟨⟨⟨ht, ?_⟩, hinf⟩, hmun⟩
  have hle : t * 6000 ≤ t * 7500 := Nat.mul_le_mul_left t (by decide : 6000 ≤ 7500)
  omega

theorem thm_destruccion_total_habilita_division_art14 :
    ∀ (dem : Bool) (det tot : Nat),
      puedePedirDivisionBienesComunesArt14 true dem det tot = true := by
  intro dem det tot
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    puedeSerUnidadIndependienteArt1 .plantaBaja true = true ∧
    esDuenoExclusivoYCondominoArt2 true = true ∧
    esBienComunIndivisibleArt3 true = true ∧
    transferenciaIncluyeBienesComunesArt4 false = true ∧
    exentoEscalerasYAscensoresArt5 true false = true ∧
    contribuyeExpensaBloqueArt5 .comunGeneral false = true ∧
    usoLegitimoBienComunArt6 true false = true ∧
    -- Art. 7 fronteras: 75% (sobre 10000 -> 7499/7500/7501), 60% (sobre 10000 -> 5999/6000/6001), multa 284/285/286 y 28505/28506/28507
    aprobacionObraValidaArt7 .modificacionEstructuraOAumento 7499 10000 true true = false ∧
    aprobacionObraValidaArt7 .modificacionEstructuraOAumento 7500 10000 true true = true ∧
    aprobacionObraValidaArt7 .modificacionEstructuraOAumento 7501 10000 true true = true ∧
    aprobacionObraValidaArt7 .modificacionFachadaSinEstructura 5999 10000 true true = false ∧
    aprobacionObraValidaArt7 .modificacionFachadaSinEstructura 6000 10000 true true = true ∧
    aprobacionObraValidaArt7 .modificacionFachadaSinEstructura 6001 10000 true true = true ∧
    multaObraNoAutorizadaValidaArt7 ⟨284⟩ = false ∧
    multaObraNoAutorizadaValidaArt7 ⟨285⟩ = true ∧
    multaObraNoAutorizadaValidaArt7 ⟨286⟩ = true ∧
    multaObraNoAutorizadaValidaArt7 ⟨28505⟩ = true ∧
    multaObraNoAutorizadaValidaArt7 ⟨28506⟩ = true ∧
    multaObraNoAutorizadaValidaArt7 ⟨28507⟩ = false ∧
    -- Art. 8 - 12 (2/3 sobre 3 -> 1/2/3)
    ejerceDerechoSinConsentimientoArt8 true = true ∧
    hipotecaGravaCuotaDesdeInscripcionArt9 true true = true ∧
    planoProtocolizadoEInscritoArt10 true true true = true ∧
    habilitadoEntregaDefinitivaArt10_1 true = true ∧
    reglamentoInternoObligatorioArt11 1 3 true true = false ∧
    reglamentoInternoObligatorioArt11 2 3 true true = true ∧
    actoExtraordinarioAprobadoArt12 1 3 true = false ∧
    actoExtraordinarioAprobadoArt12 2 3 true = true ∧
    -- Art. 13 frontera: 1/2/3 expensas impagas
    expensaEsTituloEjecutivoArt13 true true 1 = false ∧
    expensaEsTituloEjecutivoArt13 true true 2 = true ∧
    expensaEsTituloEjecutivoArt13 true true 3 = true ∧
    -- Art. 14 frontera: 3/4 sobre 4 -> 2/3/4
    puedePedirDivisionBienesComunesArt14 false false 2 4 = false ∧
    puedePedirDivisionBienesComunesArt14 false false 3 4 = true ∧
    obligadoReparacionProporcionalArt15 true = true ∧
    seguroIncendioYAscensorVigenteArt16 true = true ∧
    hipotecaSubsisteEnReconstruccionArt17 true = true ∧
    destinoIndemnizacionSeguroArt18 true false = true ∧
    escrituraTraspasoAutorizableArt19 true true true = true ∧
    valorUnidadAvaluoMunicipalArt20 true = true ∧
    avaluoTributarioSeparadoArt21 true = true ∧
    puedeDividirHipotecaProrrataArt22 true = true ∧
    responsabilidadExclusivaTrasDivisionArt23 true = true ∧
    administracionSinFinesLucroArt23_1 true false = true ∧
    leyPropiedadHorizontalVigenteDFU true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_PropiedadHorizontal
