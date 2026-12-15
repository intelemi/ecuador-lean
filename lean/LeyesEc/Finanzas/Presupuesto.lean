import LeyesEc.Jerarquia
import LeyesEc.Instituciones

/-!
# LeyesEc.Finanzas.Presupuesto — Reglas Fiscales CRE, COPLAFIP y COOTAD MET (Pilar 3)

Especificación formal pura en Lean 4.36.0 (sin Mathlib, aritmética entera exacta en centavos
y puntos básicos `10000 = 100 %`) para las finanzas públicas del Ecuador:

1. **Regla de Oro Constitucional (Art. 286 CRE / COPLAFIP Art. 177-innum-2, ex-Art. 81 derogado en 2020):**
   los egresos permanentes deben financiarse únicamente con ingresos permanentes, salvo
   excepciones tasadas y justificadas de salud, educación y justicia.
2. **Techo de Deuda Pública (COPLAFIP Art. 177-innum-3, ex-Art. 124 derogado en 2020, y Disposición
   Transitoria Vigésima Sexta):** techo estructural permanente `40 % PIB` (desde 2032), meta de
   convergencia `45 % PIB` (hasta 2030) y techo transitorio histórico `57 % PIB` (vigente hasta 2025).
3. **Pisos Constitucionales de Gasto Social (DT 18.ª y DT 22.ª CRE):**
   Educación `≥ 6 % PIB` y Salud `≥ 4 % PIB`.
4. **Modelo de Equidad Territorial (COOTAD Arts. 192–198 + Art. 271 CRE):**
   masa `21 %` ingresos permanentes + `10 %` ingresos no permanentes (dominando el piso Art. 271
   de `15 % + 5 %`), reparto legal `27 %` Prefecturas / `67 %` Municipios / `6 %` Juntas Parroquiales,
   y estructura Monto A (histórico 2010) + Monto B con los **7 criterios constitucionales**.

Nota arquitectónica: los snapshots oficiales reales del MEF (`pge_mef_snapshot.json` y
`cootad_met_snapshot.json`) viven fuera de `.lean` en `datos/finanzas/` y se verifican
contra estos teoremas mediante Z3 5.5.0 en `scripts/auditar_fase7c_z3.py`.
-/

namespace LeyesEc.Finanzas.Presupuesto

/-- Categoría de gasto para evaluar la excepción tasada del Art. 286 CRE. -/
inductive ExcepcionReglaOroArt286 where
  | ninguna
  | salud
  | educacion
  | justicia
  deriving DecidableEq, Repr, BEq

/-- Regla de oro fiscal (Art. 286 CRE / Art. 81 COPLAFIP):
    sin excepción tasada, exige `egresosPermanentes ≤ ingresosPermanentes`.
    Con excepción tasada (salud, educación o justicia), exige además que el déficit permanente
    no exceda el gasto excepcional efectivamente justificado. -/
def cumpleReglaOroArt286 (ingresosPermCentavos egresosPermCentavos : Nat)
    (exc : ExcepcionReglaOroArt286) (montoExcepcionalJustificadoCentavos : Nat) : Bool :=
  if egresosPermCentavos ≤ ingresosPermCentavos then
    true
  else
    match exc with
    | .ninguna => false
    | .salud | .educacion | .justicia =>
      egresosPermCentavos - ingresosPermCentavos ≤ montoExcepcionalJustificadoCentavos

/-- Déficit permanente en centavos (`0` si existe equilibrio o superávit permanente). -/
def deficitPermanenteCentavos (ingresosPermCentavos egresosPermCentavos : Nat) : Nat :=
  egresosPermCentavos - ingresosPermCentavos

/-- Estado de cumplimiento del techo de deuda pública SPNF+SS
    (COPLAFIP Art. 177-innum-3 y Disposición Transitoria Vigésima Sexta:
     57 % rigió hasta 2025; 45 % hasta 2030; 40 % desde 2032 en adelante). -/
inductive EstadoDeudaCOPLAFIP where
  | cumpleTechoEstructural40
  | enConvergenciaMeta2030
  | sobreMeta2030BajoReferencia57
  | excedeReferencia57
  deriving DecidableEq, Repr, BEq

def techoEstructuralDeudaBps : Nat := 4000     -- 40,00 % PIB (COPLAFIP Art. 177-innum-3)
def metaConvergencia2030Bps : Nat := 4500      -- 45,00 % PIB (DT 26.ª hasta 2030)
def referenciaTransitoria2025Bps : Nat := 5700 -- 57,00 % PIB (DT 26.ª vigente hasta 2025)

/-- Clasifica la razón deuda/PIB usando multiplicación cruzada exacta (`deuda * 10000 ≤ bps * pib`),
    eliminando cualquier error de redondeo o punto flotante. -/
def clasificarDeudaCOPLAFIP (deudaCentavos pibCentavos : Nat) : EstadoDeudaCOPLAFIP :=
  if pibCentavos == 0 then
    .excedeReferencia57
  else if deudaCentavos * 10000 ≤ techoEstructuralDeudaBps * pibCentavos then
    .cumpleTechoEstructural40
  else if deudaCentavos * 10000 ≤ metaConvergencia2030Bps * pibCentavos then
    .enConvergenciaMeta2030
  else if deudaCentavos * 10000 ≤ referenciaTransitoria2025Bps * pibCentavos then
    .sobreMeta2030BajoReferencia57
  else
    .excedeReferencia57

/-- Pisos constitucionales de gasto social (CRE Disposiciones Transitorias 18.ª y 22.ª). -/
def pisoSaludDT22Bps : Nat := 400       -- 4,00 % PIB
def pisoEducacionDT18Bps : Nat := 600   -- 6,00 % PIB

/-- Verifica `asignacion * 10000 ≥ pisoBps * pib` con `pib > 0`. -/
def cumplePisoSocialPIB (asignacionCentavos pibCentavos pisoBps : Nat) : Bool :=
  pibCentavos > 0 && pisoBps * pibCentavos ≤ asignacionCentavos * 10000

-- ============================================================================
-- Modelo de Equidad Territorial — COOTAD Arts. 192–198 y CRE Art. 271
-- ============================================================================

def pctMETIngresosPermanentes : Nat := 21
def pctMETIngresosNoPermanentes : Nat := 10
def pctPisoCRE271Permanentes : Nat := 15
def pctPisoCRE271NoPermanentes : Nat := 5

def cuotaProvincialCOOTAD192 : Nat := 27
def cuotaMunicipalCOOTAD192 : Nat := 67
def cuotaParroquialCOOTAD192 : Nat := 6

/-- Masa teórica MET (COOTAD Art. 192) sobre base neta legalmente computable (en centavos). -/
def masaMETCentavos (ipNetoCentavos inpNetoCentavos : Nat) : Nat :=
  (pctMETIngresosPermanentes * ipNetoCentavos + pctMETIngresosNoPermanentes * inpNetoCentavos) / 100

/-- Piso constitucional mínimo Art. 271 CRE (`15 %` IP + `5 %` INP, en centavos). -/
def pisoConstitucionalArt271Centavos (ipNetoCentavos inpNetoCentavos : Nat) : Nat :=
  (pctPisoCRE271Permanentes * ipNetoCentavos + pctPisoCRE271NoPermanentes * inpNetoCentavos) / 100

/-- Reparto legal por nivel de GAD (COOTAD Art. 192): `(provincial, municipal, parroquial)`. -/
def repartirMETPorNivel (masaTotalCentavos : Nat) : Nat × Nat × Nat :=
  let prov := (masaTotalCentavos * cuotaProvincialCOOTAD192) / 100
  let muni := (masaTotalCentavos * cuotaMunicipalCOOTAD192) / 100
  let parr := (masaTotalCentavos * cuotaParroquialCOOTAD192) / 100
  (prov, muni, parr)

/-- Los 7 criterios constitucionales y legales del Monto B del MET (COOTAD Art. 194). -/
structure PesosSieteCriteriosMET where
  tamanoPoblacionalBps : Nat
  densidadPoblacionalBps : Nat
  necesidadesBasicasInsatisfechasBps : Nat
  logrosMejoramientoVidaBps : Nat
  esfuerzoFiscalBps : Nat
  esfuerzoAdministrativoBps : Nat
  cumplimientoMetasPNDyPDOTBps : Nat
  deriving DecidableEq, Repr, BEq

def sumaPesosSieteCriterios (p : PesosSieteCriteriosMET) : Nat :=
  p.tamanoPoblacionalBps +
  p.densidadPoblacionalBps +
  p.necesidadesBasicasInsatisfechasBps +
  p.logrosMejoramientoVidaBps +
  p.esfuerzoFiscalBps +
  p.esfuerzoAdministrativoBps +
  p.cumplimientoMetasPNDyPDOTBps

/-- Verifica que la ponderación de los 7 criterios del Art. 194 COOTAD sea positiva en cada
    criterio y sume exactamente `10000 bps` (`100,00 %`). -/
def pesosSieteCriteriosValidos (p : PesosSieteCriteriosMET) : Bool :=
  p.tamanoPoblacionalBps > 0 &&
  p.densidadPoblacionalBps > 0 &&
  p.necesidadesBasicasInsatisfechasBps > 0 &&
  p.logrosMejoramientoVidaBps > 0 &&
  p.esfuerzoFiscalBps > 0 &&
  p.esfuerzoAdministrativoBps > 0 &&
  p.cumplimientoMetasPNDyPDOTBps > 0 &&
  sumaPesosSieteCriterios p == 10000

/-- Cálculo de asignación total de un GAD bajo COOTAD Arts. 193–195:
    `Monto A` (histórico 2010) + porción ponderada del `Monto B` según sus 7 puntajes
    normalizados en puntos básicos (`0..10000` por criterio), en una sola división exacta
    sin doble truncamiento y validando `pesosSieteCriteriosValidos pesos`. -/
def asignacionGAD_MET (montoAHistorico2010 montoBTotal : Nat)
    (pesos : PesosSieteCriteriosMET) (puntajesGAD : PesosSieteCriteriosMET) : Option Nat :=
  if !pesosSieteCriteriosValidos pesos then
    none
  else
    let sumaPonderada :=
      pesos.tamanoPoblacionalBps * puntajesGAD.tamanoPoblacionalBps +
      pesos.densidadPoblacionalBps * puntajesGAD.densidadPoblacionalBps +
      pesos.necesidadesBasicasInsatisfechasBps * puntajesGAD.necesidadesBasicasInsatisfechasBps +
      pesos.logrosMejoramientoVidaBps * puntajesGAD.logrosMejoramientoVidaBps +
      pesos.esfuerzoFiscalBps * puntajesGAD.esfuerzoFiscalBps +
      pesos.esfuerzoAdministrativoBps * puntajesGAD.esfuerzoAdministrativoBps +
      pesos.cumplimientoMetasPNDyPDOTBps * puntajesGAD.cumplimientoMetasPNDyPDOTBps
    some (montoAHistorico2010 + (montoBTotal * sumaPonderada) / 100000000)

-- ============================================================================
-- Teoremas formales del Pilar 3 Presupuesto (kernel Lean 4.36.0)
-- ============================================================================

theorem presupuesto_cuotas_cootad_art192_suman_100 :
    cuotaProvincialCOOTAD192 + cuotaMunicipalCOOTAD192 + cuotaParroquialCOOTAD192 = 100 := by
  decide +kernel

theorem presupuesto_met_cootad_siempre_domina_piso_cre_art271 :
    ∀ ip inp : Nat,
      pisoConstitucionalArt271Centavos ip inp ≤ masaMETCentavos ip inp := by
  intro ip inp
  unfold pisoConstitucionalArt271Centavos masaMETCentavos
  unfold pctPisoCRE271Permanentes pctPisoCRE271NoPermanentes
  unfold pctMETIngresosPermanentes pctMETIngresosNoPermanentes
  omega

theorem presupuesto_regla_oro_art286_sin_excepcion_falla_si_deficit :
    ∀ ip gp : Nat,
      ip < gp →
      cumpleReglaOroArt286 ip gp .ninguna 0 = false := by
  intro ip gp h
  unfold cumpleReglaOroArt286
  have hnot : ¬ (gp ≤ ip) := by omega
  simp [hnot]

theorem presupuesto_pge_2026_y_2027_incumplen_regla_oro_estricta :
    -- MEF CAIF Proforma 2026 (centavos exactos): IP = 21.679.911.709,87 ; GP = 23.482.204.107,07
    cumpleReglaOroArt286 2167991170987 2348220410707 .ninguna 0 = false ∧
    deficitPermanenteCentavos 2167991170987 2348220410707 = 180229239720 ∧
    -- MEF CAIF Proforma 2027 (centavos exactos): IP = 24.863.051.285,88 ; GP = 25.896.225.324,92
    cumpleReglaOroArt286 2486305128588 2589622532492 .ninguna 0 = false ∧
    deficitPermanenteCentavos 2486305128588 2589622532492 = 103317403904 := by
  decide +kernel

theorem presupuesto_deuda_julio_2026_y_pisos_sociales_2026 :
    -- Boletín Deuda MEF julio 2026: 67.807.250.257,03 / 136.017.057.000,00 = 49,852 % PIB
    clasificarDeudaCOPLAFIP 6780725025703 13601705700000 = .sobreMeta2030BajoReferencia57 ∧
    -- Fronteras exactas 40 %, 45 % y 57 % sobre PIB = 100.000
    clasificarDeudaCOPLAFIP 40000 100000 = .cumpleTechoEstructural40 ∧
    clasificarDeudaCOPLAFIP 40001 100000 = .enConvergenciaMeta2030 ∧
    clasificarDeudaCOPLAFIP 57001 100000 = .excedeReferencia57 ∧
    -- Proforma 2026 (PIB 139.046.640.000,00): Salud 5.623.427.325,00 (4,044 % >= 4 %) cumple;
    -- Educación 7.329.272.894,19 (5,271 % < 6 %) incumple DT 18 CRE
    cumplePisoSocialPIB 562342732500 13904664000000 pisoSaludDT22Bps = true ∧
    cumplePisoSocialPIB 732927289419 13904664000000 pisoEducacionDT18Bps = false := by
  decide +kernel

theorem presupuesto_met_octubre_2026_y_siete_criterios :
    -- Actualización MEF octubre 2026: masa 3.857,34 M (reparto teórico exacto 27/67/6 %)
    let r := repartirMETPorNivel 38573400
    r.1 = 10414818 ∧ r.2.1 = 25844178 ∧ r.2.2 = 2314404 ∧
    r.1 + r.2.1 + r.2.2 = 38573400 ∧
    let pesosCNC : PesosSieteCriteriosMET := {
      tamanoPoblacionalBps := 1000
      densidadPoblacionalBps := 1000
      necesidadesBasicasInsatisfechasBps := 5000
      logrosMejoramientoVidaBps := 500
      esfuerzoFiscalBps := 600
      esfuerzoAdministrativoBps := 500
      cumplimientoMetasPNDyPDOTBps := 1400
    }
    -- Puntajes heterogéneos verificando sensibilidad a los 7 pesos (sin doble truncamiento)
    let puntajesSD : PesosSieteCriteriosMET := {
      tamanoPoblacionalBps := 280
      densidadPoblacionalBps := 350
      necesidadesBasicasInsatisfechasBps := 220
      logrosMejoramientoVidaBps := 180
      esfuerzoFiscalBps := 300
      esfuerzoAdministrativoBps := 250
      cumplimientoMetasPNDyPDOTBps := 200
    }
    pesosSieteCriteriosValidos pesosCNC = true ∧
    asignacionGAD_MET 10000000 50000000 pesosCNC puntajesSD = some 11202500 ∧
    asignacionGAD_MET 10000000 50000000 { pesosCNC with esfuerzoFiscalBps := 0 } puntajesSD = none := by
  decide +kernel

end LeyesEc.Finanzas.Presupuesto
