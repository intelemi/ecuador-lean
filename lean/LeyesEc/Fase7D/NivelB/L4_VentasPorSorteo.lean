import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_VentasPorSorteo

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley de Ventas por Sorteo**
(R.O. No. 560, 7 de abril de 2005; 16/16 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 4 fija `8` días término para apelar la negativa ante el Ministro de Gobierno y `15` días máximo
    para su resolución en vía administrativa.
  - Art. 7 fija `48` horas subsiguientes al sorteo para la difusión pública del ganador.
  - Art. 10 establece rangos de prisión (en meses) y multas en USD o múltiplos del valor sorteado/vendido.
  - Art. 11 limita utilidades líquidas y gastos de administración/propaganda al `50 %` (`5000` bps) del valor
    de los bienes a sortearse.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_VentasPorSorteo

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (16/16 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-ventas-por-sorteo"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 16
  , fechaVigenciaDesde := 20050407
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
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive MecanismoSorteoArt2 where
  | anforaEspecialEnLugarPublico
  | sistemaMecanicoEnLugarPublico
  | loteriaJuntaBeneficenciaGuayaquil
  deriving DecidableEq, Repr, BEq

inductive DestinoPremioNoEntregadoArt7 where
  | quedaConPromotor
  | autoridadPolicialYInnfaParaHogaresOAsilos
  deriving DecidableEq, Repr, BEq

inductive InfraccionSorteoArt10 where
  | rifaSinAutorizacion
  | faltaConsignacionBien
  | faltaEntregaPremio
  | faltaExhibicionPremio
  | imprentaExcesoBoletos
  deriving DecidableEq, Repr, BEq

inductive OrganoJudicialArt9 where
  | juezContravenciones
  | juezPenalYTribunales
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt12FuerzaMayor : FormalisationBoundary :=
  { unidadId := "art-12"
  , conceptoIndeterminado := "Calificación basada en la sana crítica de fuerza mayor o caso fortuito para prorrogar o acumular el sorteo"
  , motivoAbstencion := "La apreciación de fuerza mayor o caso fortuito exige valoración probatoria bajo sana crítica."
  , autoridadInterprete := "Primera autoridad policial de la provincia donde debe realizarse el sorteo"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

def requierePermisoSorteoArt1 (solicitudEscrita noProhibidoPorLey : Bool) : Bool :=
  solicitudEscrita && noProhibidoPorLey

def modalidadSorteoPermitidaArt2 (m : MecanismoSorteoArt2) : Bool :=
  match m with
  | .anforaEspecialEnLugarPublico => true
  | .sistemaMecanicoEnLugarPublico => true
  | .loteriaJuntaBeneficenciaGuayaquil => false

def solicitudDocumentalCompletaArt3
    (titulosSinGravamen garantiaTotal proyectoImprenta proyectoBoleto solvenciaOPersoneria contratoLocal recibosPagados : Bool) : Bool :=
  titulosSinGravamen && garantiaTotal && proyectoImprenta && proyectoBoleto &&
  solvenciaOPersoneria && contratoLocal && recibosPagados

def terminoApelacionArt4 : Dias := ⟨8⟩
def terminoResolucionMinistroArt4 : Dias := ⟨15⟩

def apelacionEnTerminoArt4 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ terminoApelacionArt4.valor)

def resolucionMinistroEnPlazoArt4 (diasDesdeApelacion : Dias) : Bool :=
  decide (diasDesdeApelacion.valor ≤ terminoResolucionMinistroArt4.valor)

def permisoValidoNacionalArt5 (permisoOtorgado exhibidoSiRequerido : Bool) : Bool :=
  permisoOtorgado && exhibidoSiRequerido

def cronogramaAprobadoValidoArt6
    (entregadoAutoridadPolicial aprobadoConNombreFuncionario : Bool) : Bool :=
  entregadoAutoridadPolicial && aprobadoConNombreFuncionario

def horasMaxDifusionArt7 : Horas := ⟨48⟩

def difusionGanadorEnPlazoArt7
    (porEscrito : Bool) (horasDesdeSorteo : Horas) : Bool :=
  porEscrito && decide (horasDesdeSorteo.valor ≤ horasMaxDifusionArt7.valor)

def destinoPremioNoEntregadoArt7 (sorteadoOEntregado : Bool) : Option DestinoPremioNoEntregadoArt7 :=
  if sorteadoOEntregado then none else some .autoridadPolicialYInnfaParaHogaresOAsilos

def habilitadoAccionCompradorArt8
    (cumplioObligaciones presentaContrato presentanRecibosPago : Bool) : Bool :=
  cumplioObligaciones && presentaContrato && presentanRecibosPago

def juezCompetenteAccionCivilArt9 : OrganoJudicialArt9 := .juezContravenciones

def prisionMinMesesArt10 (inf : InfraccionSorteoArt10) : Meses :=
  match inf with
  | .rifaSinAutorizacion => ⟨12⟩
  | .faltaConsignacionBien => ⟨6⟩
  | .faltaEntregaPremio => ⟨36⟩
  | .faltaExhibicionPremio => ⟨3⟩
  | .imprentaExcesoBoletos => ⟨24⟩

def prisionMaxMesesArt10 (inf : InfraccionSorteoArt10) : Meses :=
  match inf with
  | .rifaSinAutorizacion => ⟨36⟩
  | .faltaConsignacionBien => ⟨24⟩
  | .faltaEntregaPremio => ⟨72⟩
  | .faltaExhibicionPremio => ⟨12⟩
  | .imprentaExcesoBoletos => ⟨48⟩

def multaMinUsdArt10 (inf : InfraccionSorteoArt10) (valorReferencia : DolaresUSD) : DolaresUSD :=
  match inf with
  | .rifaSinAutorizacion => ⟨3 * valorReferencia.valor⟩
  | .faltaConsignacionBien => ⟨100⟩
  | .faltaEntregaPremio => ⟨2 * valorReferencia.valor⟩
  | .faltaExhibicionPremio => ⟨20⟩
  | .imprentaExcesoBoletos => ⟨5000⟩

def multaMaxUsdArt10 (inf : InfraccionSorteoArt10) (valorReferencia : DolaresUSD) : DolaresUSD :=
  match inf with
  | .rifaSinAutorizacion => ⟨3 * valorReferencia.valor⟩
  | .faltaConsignacionBien => ⟨1000⟩
  | .faltaEntregaPremio => ⟨2 * valorReferencia.valor⟩
  | .faltaExhibicionPremio => ⟨100⟩
  | .imprentaExcesoBoletos => ⟨10000⟩

def sancionEnRangoArt10
    (inf : InfraccionSorteoArt10) (prision : Meses) (multa valorRef : DolaresUSD) : Bool :=
  decide ((prisionMinMesesArt10 inf).valor ≤ prision.valor &&
          prision.valor ≤ (prisionMaxMesesArt10 inf).valor &&
          (multaMinUsdArt10 inf valorRef).valor ≤ multa.valor &&
          multa.valor ≤ (multaMaxUsdArt10 inf valorRef).valor)

def organoSancionadorPenalArt10Innum1 : OrganoJudicialArt9 := .juezPenalYTribunales

def topeUtilidadYGastosBpsArt11 : PuntosBase := ⟨5000⟩

def cumpleTopesEconomicosArt11
    (valorBienes utilidadesLiquidas gastosJustificados : DolaresUSD) : Bool :=
  let tope := aplicarPuntosBase valorBienes.valor topeUtilidadYGastosBpsArt11
  decide (utilidadesLiquidas.valor ≤ tope && gastosJustificados.valor ≤ tope)

def prorrogaSorteoValidaArt12 (fuerzaMayorComprobada autorizacionPolicialPrevia : Bool) : Bool :=
  fuerzaMayorComprobada && autorizacionPolicialPrevia

def habilitadaAccionPopularArt13 (existeContravencion : Bool) : Bool :=
  existeContravencion

def vigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 16/16
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_derrotable
    , resumen := "Obligación de permiso previo escrito ante Subsecretario o Gobernador, salvo rifas prohibidas."
    , funcionesAsociadas := ["requierePermisoSorteoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Prohibición de sorteos ligados a Lotería de Beneficencia de Guayaquil; uso de ánforas o sistemas mecánicos."
    , funcionesAsociadas := ["modalidadSorteoPermitidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Siete requisitos documentales habilitantes incluyendo garantía que cubra la totalidad de los bienes."
    , funcionesAsociadas := ["solicitudDocumentalCompletaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Concesión/negativa y apelación en 8 días ante el Ministro, quien resuelve en máximo 15 días."
    , funcionesAsociadas := ["apelacionEnTerminoArt4", "resolucionMinistroEnPlazoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Validez nacional del permiso y exhibición ante la primera autoridad de Policía si fuere requerida."
    , funcionesAsociadas := ["permisoValidoNacionalArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Cronograma aprobado por autoridad policial con designación de funcionario delegado e inspección."
    , funcionesAsociadas := ["cronogramaAprobadoValidoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Contrato escrito, difusión pública en 48 horas y entrega de premios no sorteados al INNFA."
    , funcionesAsociadas := ["difusionGanadorEnPlazoArt7", "destinoPremioNoEntregadoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Acción del comprador contra promotor incumplido exigiendo contrato y recibos de pago."
    , funcionesAsociadas := ["habilitadoAccionCompradorArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Competencia del juez de contravenciones para la acción civil del comprador."
    , funcionesAsociadas := ["juezCompetenteAccionCivilArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Tipificación de 5 infracciones con penas privativas de libertad y multas legales."
    , funcionesAsociadas := ["sancionEnRangoArt10"] }
  , { unidadId := "art-10-innum-1"
    , categoria := .regla_determinista
    , resumen := "Competencia de juezas o jueces de lo penal y tribunales competentes."
    , funcionesAsociadas := ["organoSancionadorPenalArt10Innum1"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Topes del 50 % del valor de los bienes para utilidades líquidas y gastos justificados."
    , funcionesAsociadas := ["cumpleTopesEconomicosArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_mixta
    , resumen := "Prórroga o acumulación excepcional por fuerza mayor o caso fortuito previa autorización policial."
    , funcionesAsociadas := ["prorrogaSorteoValidaArt12", "fronteraArt12FuerzaMayor"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Concesión de acción popular para denunciar contravenciones a esta Ley."
    , funcionesAsociadas := ["habilitadaAccionPopularArt13"] }
  , { unidadId := "art-14"
    , categoria := .no_operativa
    , resumen := "Derogatoria expresa del Decreto Legislativo de 1919 y normas opuestas."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la codificación y sus disposiciones desde sus publicaciones en el Registro Oficial."
    , funcionesAsociadas := ["vigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_loteria_guayaquil_siempre_prohibida_art2 :
    modalidadSorteoPermitidaArt2 .loteriaJuntaBeneficenciaGuayaquil = false := by
  rfl

theorem thm_apelacion_mayor_8_dias_extemporanea_art4 :
    ∀ (d : Dias), d.valor > 8 → apelacionEnTerminoArt4 d = false := by
  intro d hd
  unfold apelacionEnTerminoArt4 terminoApelacionArt4
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_utilidades_y_gastos_acotados_50_pct_art11 :
    ∀ (val util gast : DolaresUSD),
      cumpleTopesEconomicosArt11 val util gast = true →
      util.valor * 2 ≤ val.valor ∧ gast.valor * 2 ≤ val.valor := by
  intro val util gast h
  unfold cumpleTopesEconomicosArt11 aplicarPuntosBase topeUtilidadYGastosBpsArt11 at h
  dsimp only at h
  have hdiv : val.valor * 5000 / 10000 = val.valor / 2 := by omega
  rw [hdiv] at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    requierePermisoSorteoArt1 true true = true ∧
    modalidadSorteoPermitidaArt2 .anforaEspecialEnLugarPublico = true ∧
    modalidadSorteoPermitidaArt2 .loteriaJuntaBeneficenciaGuayaquil = false ∧
    solicitudDocumentalCompletaArt3 true true true true true true true = true ∧
    apelacionEnTerminoArt4 ⟨7⟩ = true ∧
    apelacionEnTerminoArt4 ⟨8⟩ = true ∧
    apelacionEnTerminoArt4 ⟨9⟩ = false ∧
    resolucionMinistroEnPlazoArt4 ⟨14⟩ = true ∧
    resolucionMinistroEnPlazoArt4 ⟨15⟩ = true ∧
    resolucionMinistroEnPlazoArt4 ⟨16⟩ = false ∧
    permisoValidoNacionalArt5 true true = true ∧
    cronogramaAprobadoValidoArt6 true true = true ∧
    difusionGanadorEnPlazoArt7 true ⟨47⟩ = true ∧
    difusionGanadorEnPlazoArt7 true ⟨48⟩ = true ∧
    difusionGanadorEnPlazoArt7 true ⟨49⟩ = false ∧
    destinoPremioNoEntregadoArt7 false = some .autoridadPolicialYInnfaParaHogaresOAsilos ∧
    habilitadoAccionCompradorArt8 true true true = true ∧
    juezCompetenteAccionCivilArt9 = .juezContravenciones ∧
    organoSancionadorPenalArt10Innum1 = .juezPenalYTribunales ∧
    -- Art. 10 fronteras exactas de prisión (meses) y multas (USD)
    sancionEnRangoArt10 .rifaSinAutorizacion ⟨11⟩ ⟨300⟩ ⟨100⟩ = false ∧
    sancionEnRangoArt10 .rifaSinAutorizacion ⟨12⟩ ⟨300⟩ ⟨100⟩ = true ∧
    sancionEnRangoArt10 .rifaSinAutorizacion ⟨36⟩ ⟨300⟩ ⟨100⟩ = true ∧
    sancionEnRangoArt10 .rifaSinAutorizacion ⟨37⟩ ⟨300⟩ ⟨100⟩ = false ∧
    sancionEnRangoArt10 .rifaSinAutorizacion ⟨24⟩ ⟨299⟩ ⟨100⟩ = false ∧
    sancionEnRangoArt10 .rifaSinAutorizacion ⟨24⟩ ⟨301⟩ ⟨100⟩ = false ∧
    sancionEnRangoArt10 .faltaConsignacionBien ⟨5⟩ ⟨100⟩ ⟨0⟩ = false ∧
    sancionEnRangoArt10 .faltaConsignacionBien ⟨6⟩ ⟨99⟩ ⟨0⟩ = false ∧
    sancionEnRangoArt10 .faltaConsignacionBien ⟨6⟩ ⟨100⟩ ⟨0⟩ = true ∧
    sancionEnRangoArt10 .faltaConsignacionBien ⟨24⟩ ⟨1000⟩ ⟨0⟩ = true ∧
    sancionEnRangoArt10 .faltaConsignacionBien ⟨25⟩ ⟨1000⟩ ⟨0⟩ = false ∧
    sancionEnRangoArt10 .faltaConsignacionBien ⟨12⟩ ⟨1001⟩ ⟨0⟩ = false ∧
    sancionEnRangoArt10 .faltaEntregaPremio ⟨35⟩ ⟨200⟩ ⟨100⟩ = false ∧
    sancionEnRangoArt10 .faltaEntregaPremio ⟨36⟩ ⟨200⟩ ⟨100⟩ = true ∧
    sancionEnRangoArt10 .faltaEntregaPremio ⟨72⟩ ⟨200⟩ ⟨100⟩ = true ∧
    sancionEnRangoArt10 .faltaEntregaPremio ⟨73⟩ ⟨200⟩ ⟨100⟩ = false ∧
    sancionEnRangoArt10 .faltaEntregaPremio ⟨48⟩ ⟨199⟩ ⟨100⟩ = false ∧
    sancionEnRangoArt10 .faltaEntregaPremio ⟨48⟩ ⟨201⟩ ⟨100⟩ = false ∧
    sancionEnRangoArt10 .faltaExhibicionPremio ⟨2⟩ ⟨20⟩ ⟨0⟩ = false ∧
    sancionEnRangoArt10 .faltaExhibicionPremio ⟨3⟩ ⟨19⟩ ⟨0⟩ = false ∧
    sancionEnRangoArt10 .faltaExhibicionPremio ⟨3⟩ ⟨20⟩ ⟨0⟩ = true ∧
    sancionEnRangoArt10 .faltaExhibicionPremio ⟨12⟩ ⟨100⟩ ⟨0⟩ = true ∧
    sancionEnRangoArt10 .faltaExhibicionPremio ⟨13⟩ ⟨100⟩ ⟨0⟩ = false ∧
    sancionEnRangoArt10 .faltaExhibicionPremio ⟨6⟩ ⟨101⟩ ⟨0⟩ = false ∧
    sancionEnRangoArt10 .imprentaExcesoBoletos ⟨23⟩ ⟨5000⟩ ⟨0⟩ = false ∧
    sancionEnRangoArt10 .imprentaExcesoBoletos ⟨24⟩ ⟨4999⟩ ⟨0⟩ = false ∧
    sancionEnRangoArt10 .imprentaExcesoBoletos ⟨24⟩ ⟨5000⟩ ⟨0⟩ = true ∧
    sancionEnRangoArt10 .imprentaExcesoBoletos ⟨48⟩ ⟨10000⟩ ⟨0⟩ = true ∧
    sancionEnRangoArt10 .imprentaExcesoBoletos ⟨49⟩ ⟨10000⟩ ⟨0⟩ = false ∧
    sancionEnRangoArt10 .imprentaExcesoBoletos ⟨30⟩ ⟨10001⟩ ⟨0⟩ = false ∧
    -- Art. 11 - 14 y DFU
    cumpleTopesEconomicosArt11 ⟨1000⟩ ⟨500⟩ ⟨500⟩ = true ∧
    cumpleTopesEconomicosArt11 ⟨1000⟩ ⟨501⟩ ⟨500⟩ = false ∧
    cumpleTopesEconomicosArt11 ⟨1000⟩ ⟨500⟩ ⟨501⟩ = false ∧
    prorrogaSorteoValidaArt12 true true = true ∧
    habilitadaAccionPopularArt13 true = true ∧
    vigenteDesdeRO true ⟨2005, 4, 7⟩ ⟨2005, 4, 7⟩ = true ∧
    vigenteDesdeRO true ⟨2005, 4, 6⟩ ⟨2005, 4, 7⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_VentasPorSorteo
