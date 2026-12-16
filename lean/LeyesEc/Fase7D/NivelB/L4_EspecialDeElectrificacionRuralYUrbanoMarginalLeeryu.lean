import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EspecialDeElectrificacionRuralYUrbanoMarginalLeeryu

Formalización pura en Lean 4.36.0 (sin Mathlib, sin postulados externos, sin evaluación nativa externa)
de la **Ley Especial de Electrificación Rural y Urbano-Marginal (LEERYU)**
(R.O. 221, 29-06-1993; reforma 13-10-1995; 14/14 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 1: aporte FERUM obligatorio del `10%` (`1000` bps) del valor facturado por consumo de
    energía eléctrica (sin impuestos ni tasas) en los sectores comercial e industrial.
  - Art. 3: tope accionario de los Consejos Provinciales del `5%` (`500` bps) del capital social.
  - Art. 4: Quito (Pichincha) y Guayas utilizan `50%` (`5000` bps) en sus provincias y depositan
    `50%` en el Fondo Nacional FERUM; distribución equitativa mínima del `3.5%` (`350` bps) por provincia.
  - Art. 6: multa del `10%` (`1000` bps) por falta de facturación, recaudación o depósito oportuno.
  - Art. 7: informe anual de INECEL al Congreso en el mes de enero (`mes = 1`).
  - Art. 11 y DT1: plazos de `90` y `180` días.
  - DT2: declarada inconstitucional (`estado = "inconstitucional"`), marcada `.no_operativa`.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EspecialDeElectrificacionRuralYUrbanoMarginalLeeryu

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (14/14 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 14
  , fechaVigenciaDesde := 19930629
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SectorUsuarioElectricoArt1 where
  | comercial
  | industrial
  | residencialUOtro
  deriving DecidableEq, Repr, BEq

inductive TipoTributoArt10 where
  | impuestoFiscal
  | impuestoProvincial
  | impuestoMunicipal
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def tasaAporteFerumBpsArt1 : PuntosBase := ⟨1000⟩

def calcularAporteFerumArt1 (sector : SectorUsuarioElectricoArt1)
    (valorFacturadoConsumoCentavos : CentavosUSD) : CentavosUSD :=
  match sector with
  | .comercial => ⟨aplicarPuntosBase valorFacturadoConsumoCentavos.valor tasaAporteFerumBpsArt1⟩
  | .industrial => ⟨aplicarPuntosBase valorFacturadoConsumoCentavos.valor tasaAporteFerumBpsArt1⟩
  | .residencialUOtro => ⟨0⟩

def destinoExclusivoProvinciaArt2 (esElectrificacionRuralOUrbanoMarginal mismaProvincia : Bool) : Bool :=
  esElectrificacionRuralOUrbanoMarginal && mismaProvincia

def topeAccionesConsejoProvincialBpsArt3 : PuntosBase := ⟨500⟩

def participacionAccionariaEnTopeArt3 (participacionBps : PuntosBase)
    (tieneVocalEnDirectorio : Bool) : Bool :=
  tieneVocalEnDirectorio && decide (participacionBps.valor ≤ topeAccionesConsejoProvincialBpsArt3.valor)

def cuotaRetencionLocalQuitoGuayasBpsArt4 : PuntosBase := ⟨5000⟩
def pisoDistribucionProvinciaBpsArt4 : PuntosBase := ⟨350⟩

def montoFondoNacionalQuitoGuayasArt4 (recaudadoCentavos : CentavosUSD) : CentavosUSD :=
  ⟨recaudadoCentavos.valor - aplicarPuntosBase recaudadoCentavos.valor cuotaRetencionLocalQuitoGuayasBpsArt4⟩

def cumpleMinimoEquitativoProvinciaArt4 (asignacionProvinciaBps : PuntosBase) : Bool :=
  decide (asignacionProvinciaBps.valor ≥ pisoDistribucionProvinciaBpsArt4.valor)

def supervisionPlanAnualArt5 (planPresentadoAprobadoINECEL recaudacionDepositada : Bool) : Bool :=
  planPresentadoAprobadoINECEL && recaudacionDepositada

def tasaMultaOmisionBpsArt6 : PuntosBase := ⟨1000⟩

def calcularMultaOmisionArt6 (montoOmitidoCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase montoOmitidoCentavos.valor tasaMultaOmisionBpsArt6⟩

def mesInformeAnualArt7 : Nat := 1

def informeAnualEnMesLegalArt7 (mes : Nat) (incluyeInformesEmpresas : Bool) : Bool :=
  incluyeInformesEmpresas && decide (mes == mesInformeAnualArt7)

def auditoriaCompetenteArt8 (contraloria superintendenciaCompanias : Bool) : Bool :=
  contraloria && superintendenciaCompanias

def participacionDefinidaReglamentoArt9 (previstaEnReglamento : Bool) : Bool :=
  previstaEnReglamento

def exentoImpuestosPrestamoBancoEstadoArt10 (_t : TipoTributoArt10)
    (esPrestamoBancoEstado proyectoElegible : Bool) : Bool :=
  esPrestamoBancoEstado && proyectoElegible

def plazoReglamentoDiasArt11 : Dias := ⟨90⟩

def reglamentoEnPlazoArt11 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReglamentoDiasArt11.valor)

def plazoReformasEmpresasDiasDT1 : Dias := ⟨180⟩

def reformaEmpresasEnPlazoDT1 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReformasEmpresasDiasDT1.valor)

def prevaleceLeyEspecialDFU (publicadaEnRO esNormaGeneralOpuesta : Bool) : Bool :=
  publicadaEnRO && esNormaGeneralOpuesta

-- ============================================================================
-- 4. Clasificación exhaustiva 14/14
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del FERUM financiado con aporte obligatorio del 10 % sobre el consumo eléctrico facturado de usuarios comerciales e industriales."
    , funcionesAsociadas := ["calcularAporteFerumArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Afectación exclusiva de los fondos recaudados como aportes de los Consejos Provinciales para electrificación rural/urbano-marginal en su provincia."
    , funcionesAsociadas := ["destinoExclusivoProvinciaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Canje anual de certificados por acciones, vocalía ante directorio y tope máximo de 5 % de capital social por Consejo Provincial."
    , funcionesAsociadas := ["participacionAccionariaEnTopeArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Regla 50 % local / 50 % Fondo Nacional FERUM para Pichincha y Guayas y distribución equitativa mínima de 3.5 % por provincia partícipe."
    , funcionesAsociadas := ["montoFondoNacionalQuitoGuayasArt4", "cumpleMinimoEquitativoProvinciaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad de Empresas Eléctricas y aprobación/supervisión anual por INECEL."
    , funcionesAsociadas := ["supervisionPlanAnualArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Multa del 10 % más intereses de mora sobre valores no facturados, recaudados o depositados oportunamente."
    , funcionesAsociadas := ["calcularMultaOmisionArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Deber anual de informe de INECEL al Congreso Nacional en el mes de enero."
    , funcionesAsociadas := ["informeAnualEnMesLegalArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Auditoría del FERUM por Contraloría General del Estado en coordinación con la Superintendencia de Compañías."
    , funcionesAsociadas := ["auditoriaCompetenteArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Remisión reglamentaria para definir la participación de los Consejos Provinciales en la aprobación de programas anuales."
    , funcionesAsociadas := ["participacionDefinidaReglamentoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Exención de impuestos fiscales, provinciales y municipales para préstamos del Banco del Estado a proyectos elegibles."
    , funcionesAsociadas := ["exentoImpuestosPrestamoBancoEstadoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para la expedición del Reglamento por el Presidente de la República."
    , funcionesAsociadas := ["reglamentoEnPlazoArt11"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días para que las Empresas Eléctricas ejecuten las reformas legales o estatutarias necesarias."
    , funcionesAsociadas := ["reformaEmpresasEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .no_operativa
    , resumen := "Disposición declarada inconstitucional en el corpus oficial; sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Carácter especial prevalente sobre normas generales opuestas y vigencia desde la publicación en el Registro Oficial."
    , funcionesAsociadas := ["prevaleceLeyEspecialDFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_residencial_exento_ferum_art1 :
    ∀ (v : CentavosUSD),
      calcularAporteFerumArt1 .residencialUOtro v = ⟨0⟩ := by
  intro v
  rfl

theorem thm_exceso_sobre_5_por_ciento_rechazado_art3 :
    ∀ (bps : PuntosBase) (voc : Bool),
      bps.valor > 500 →
      participacionAccionariaEnTopeArt3 bps voc = false := by
  intro bps voc h
  unfold participacionAccionariaEnTopeArt3 topeAccionesConsejoProvincialBpsArt3
  have hle : ¬ (bps.valor ≤ 500) := by omega
  simp [hle, Bool.and_false]

theorem thm_bajo_minimo_provincia_art4 :
    ∀ (bps : PuntosBase),
      bps.valor < 350 →
      cumpleMinimoEquitativoProvinciaArt4 bps = false := by
  intro bps h
  unfold cumpleMinimoEquitativoProvinciaArt4 pisoDistribucionProvinciaBpsArt4
  have hge : ¬ (bps.valor ≥ 350) := by omega
  simp [hge]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 1: 10 % (1000 bps) sobre 10000 centavos = 1000 centavos
    calcularAporteFerumArt1 .comercial ⟨10000⟩ = ⟨1000⟩ ∧
    calcularAporteFerumArt1 .industrial ⟨10000⟩ = ⟨1000⟩ ∧
    calcularAporteFerumArt1 .residencialUOtro ⟨10000⟩ = ⟨0⟩ ∧
    destinoExclusivoProvinciaArt2 true true = true ∧
    -- Art. 3: tope 5 % (499 / 500 / 501 bps)
    participacionAccionariaEnTopeArt3 ⟨499⟩ true = true ∧
    participacionAccionariaEnTopeArt3 ⟨500⟩ true = true ∧
    participacionAccionariaEnTopeArt3 ⟨501⟩ true = false ∧
    -- Art. 4: 50 % (5000 bps) y piso 3.5 % (349 / 350 / 351 bps)
    montoFondoNacionalQuitoGuayasArt4 ⟨10000⟩ = ⟨5000⟩ ∧
    cumpleMinimoEquitativoProvinciaArt4 ⟨349⟩ = false ∧
    cumpleMinimoEquitativoProvinciaArt4 ⟨350⟩ = true ∧
    cumpleMinimoEquitativoProvinciaArt4 ⟨351⟩ = true ∧
    -- Art. 5 y Art. 6: multa 10 % (1000 bps)
    supervisionPlanAnualArt5 true true = true ∧
    calcularMultaOmisionArt6 ⟨10000⟩ = ⟨1000⟩ ∧
    -- Art. 7: mes = 1 (0 / 1 / 2)
    informeAnualEnMesLegalArt7 0 true = false ∧
    informeAnualEnMesLegalArt7 1 true = true ∧
    informeAnualEnMesLegalArt7 2 true = false ∧
    -- Art. 8 - 10
    auditoriaCompetenteArt8 true true = true ∧
    participacionDefinidaReglamentoArt9 true = true ∧
    exentoImpuestosPrestamoBancoEstadoArt10 .impuestoMunicipal true true = true ∧
    -- Art. 11: 90 días (89 / 90 / 91)
    reglamentoEnPlazoArt11 ⟨89⟩ = true ∧
    reglamentoEnPlazoArt11 ⟨90⟩ = true ∧
    reglamentoEnPlazoArt11 ⟨91⟩ = false ∧
    -- DT1: 180 días (179 / 180 / 181) y DFU
    reformaEmpresasEnPlazoDT1 ⟨179⟩ = true ∧
    reformaEmpresasEnPlazoDT1 ⟨180⟩ = true ∧
    reformaEmpresasEnPlazoDT1 ⟨181⟩ = false ∧
    prevaleceLeyEspecialDFU true true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EspecialDeElectrificacionRuralYUrbanoMarginalLeeryu
