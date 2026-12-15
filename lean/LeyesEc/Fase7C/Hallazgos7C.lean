import LeyesEc.Estado
import LeyesEc.Finanzas
import LeyesEc.Operacion

/-!
# LeyesEc.Fase7C.Hallazgos7C — Hallazgos Empírico-Formales de Gobierno Completo (Pilares 2, 3 y 4)

Demostraciones formales puras en Lean 4.36.0 (sin Mathlib, aritmética entera exacta) de los
**7 hallazgos reales verificados sobre snapshots oficiales del Estado ecuatoriano (2026)**
almacenados fuera de `.lean` en `datos/{estado,finanzas,operacion}/` y auditados en vivo
con Z3 5.5.0 en `scripts/auditar_fase7c_z3.py`:

- `G7C_01` (`pilar:estado`, `P1-alto`): Desfase registral MEF eSIGEF vs. INEC DPA en 6 entidades
  de La Concordia (`08/0808` Esmeraldas vs. `23/2302` Santo Domingo de los Tsáchilas).
- `G7C_02` (`pilar:finanzas`, `P0-critico`): Incumplimiento de la Regla Fiscal Permanente
  (Art. 286 CRE / COPLAFIP Art. 177-innum-2) en Proforma PGE 2026 (`-USD 1.802,29 M`) y 2027 (`-USD 1.033,17 M`).
- `G7C_03` (`pilar:finanzas`, `P1-alto`): Deuda SPNF+SS julio 2026 (`49,852 % PIB`) excede techo
  estructural COPLAFIP Art. 177-innum-3 (`40 %`) y meta 2030 DT 26.ª (`45 %`), más brecha DT 18 CRE
  Educación (`5,271 % < 6,000 % PIB`) frente a Salud DT 22 (`4,044 % ≥ 4,000 % PIB`).
- `G7C_04` (`pilar:finanzas`, `P1-alto`): Vacío estructural de trazabilidad SERCOP OCDS 2026
  (`0` ínfimas cuantías, `0` `contracts[].amendments` pese a `244` menciones de complementarios
  Art. 101 LOSNCP, `16,10 %` SIE nacional y `10,86 %` SIE Santo Domingo con oferente único).
- `G7C_05` (`pilar:operacion`, `P1-alto`): Desviación salarial NJS en Piloto Santo Domingo
  (EP-CONST: Gerente General `NJS5` `USD 3.418,00` vs. techo MDT-2024-039 `USD 3.247,00`,
  `+USD 171,00` = `+5,27 %`; `4.038/4.038` plazas bajo techo presidencial `USD 5.072,00`).
- `G7C_06` (`pilar:operacion`, `P1-alto`): Ruptura sistémica de trazabilidad LOTAIP 2024–2026
  (`420+` enlaces HTTP 404 locales en EPMAPA-SD y pérdida de publicación abierta local).
- `G7C_07` (`pilar:operacion`, `P2-medio`): Discrepancia aritmética en el portal oficial de la
  Asamblea Nacional (`68/151` mujeres publicado como `43,71 %` en lugar de `45,03 %`).
-/

namespace LeyesEc.Fase7C.Hallazgos7C

open LeyesEc.Estado.GrafoEstatal
open LeyesEc.Estado.PilotoSantoDomingo
open LeyesEc.Finanzas.Presupuesto
open LeyesEc.Finanzas.ContratacionSERCOP
open LeyesEc.Operacion.TransparenciaLOSEP
open LeyesEc.Operacion.Ciudadania

/-- `G7C_01` (`pilar:estado`, `P1-alto`): 6 entidades de La Concordia en MEF eSIGEF (agosto 2026)
    siguen codificadas en Esmeraldas (`08/0808`) frente al INEC DPA vigente (`23/2302`),
    incluyendo 4 entidades con RUC `2360...` de Santo Domingo. -/
theorem f7c_G7C_01_desfase_registral_mef_inec_la_concordia :
    let entidadesDesfasadas : List RegistroTerritorialDPA := [
      { entidadIdMEF := "122-795-0", ruc := "0860040700001", provinciaMEF := 8, cantonMEF := 808, provinciaINEC := 23, cantonINEC := 2302 },
      { entidadIdMEF := "122-795-1", ruc := "2360002810001", provinciaMEF := 8, cantonMEF := 808, provinciaINEC := 23, cantonINEC := 2302 },
      { entidadIdMEF := "122-795-33", ruc := "1768112930001", provinciaMEF := 8, cantonMEF := 808, provinciaINEC := 23, cantonINEC := 2302 },
      { entidadIdMEF := "123-998-977", ruc := "2360006800001", provinciaMEF := 8, cantonMEF := 808, provinciaINEC := 23, cantonINEC := 2302 },
      { entidadIdMEF := "123-998-978", ruc := "2360007020001", provinciaMEF := 8, cantonMEF := 808, provinciaINEC := 23, cantonINEC := 2302 },
      { entidadIdMEF := "123-998-979", ruc := "2360006990001", provinciaMEF := 8, cantonMEF := 808, provinciaINEC := 23, cantonINEC := 2302 }
    ]
    let conRucProv23 := entidadesDesfasadas.filter (fun r => prefijoProvincialRUC r.ruc == some 23)
    entidadesDesfasadas.length = 6 ∧
    entidadesDesfasadas.all (fun r => !dpaConsistenteMEFvsINEC r) = true ∧
    conRucProv23.length = 4 ∧
    conRucProv23.all (fun r => !rucCoincideConProvinciaMEF r) = true := by
  decide +kernel

/-- `G7C_02` (`pilar:finanzas`, `P0-critico`): Proformas PGE 2026 y 2027 (CAIF MEF) incumplen
    la regla fiscal permanente estricta (Art. 286 CRE / COPLAFIP Art. 177-innum-2). -/
theorem f7c_G7C_02_incumplimiento_regla_oro_art286_pge_2026_2027 :
    cumpleReglaOroArt286 2167991170987 2348220410707 .ninguna 0 = false ∧
    deficitPermanenteCentavos 2167991170987 2348220410707 = 180229239720 ∧
    cumpleReglaOroArt286 2486305128588 2589622532492 .ninguna 0 = false ∧
    deficitPermanenteCentavos 2486305128588 2589622532492 = 103317403904 := by
  decide +kernel

/-- `G7C_03` (`pilar:finanzas`, `P1-alto`): Deuda SPNF+SS julio 2026 (`49,852 % PIB`) excede
    techo estructural `40 %` (COPLAFIP Art. 177-innum-3) y meta 2030 `45 %` (DT 26.ª), y Educación
    2026 (`5,271 % PIB`) queda bajo el piso DT 18 CRE (`6 % PIB`). -/
theorem f7c_G7C_03_deuda_coplafip_y_brecha_educacion_dt18 :
    clasificarDeudaCOPLAFIP 6780725025703 13601705700000 = .sobreMeta2030BajoReferencia57 ∧
    cumplePisoSocialPIB 562342732500 13904664000000 pisoSaludDT22Bps = true ∧
    cumplePisoSocialPIB 732927289419 13904664000000 pisoEducacionDT18Bps = false := by
  decide +kernel

/-- `G7C_04` (`pilar:finanzas`, `P1-alto`): Brecha estructural de trazabilidad SERCOP OCDS 2026
    (`0` ínfimas cuantías, `0` `amendments` pese a `244` menciones de complementarios Art. 101, y
    `2.246/13.952 = 16,10 %` SIE con oferente único; `19/175 = 10,86 %` en Santo Domingo). -/
theorem f7c_G7C_04_brecha_trazabilidad_sercop_ocds_2026 :
    brechaTrazabilidadComplementarioOCDS true 0 = true ∧
    alertaOferenteUnicoSIE true 1 = true ∧
    porcentajeBps 2246 13952 = 1610 ∧
    porcentajeBps 19 175 = 1086 ∧
    umbralInfimaPIE 4625557282433 = 925111 ∧
    techoInfimaFijoReforma2025Centavos = 1000000 := by
  decide +kernel

/-- `G7C_05` (`pilar:operacion`, `P1-alto`): Desviación salarial en Piloto Santo Domingo
    (`EP-CONST` Gerente General `NJS5` paga `USD 3.418,00` vs. techo MDT-2024-039 `USD 3.247,00`,
    `+USD 171,00` = `+5,27 %`). -/
theorem f7c_G7C_05_desviacion_salarial_njs5_epconst_santo_domingo :
    auditarPlazaNJS 5 341800 = .excedeTechoGradoNJS 17100 ∧
    auditarPlazaNJS 3 236800 = .inferiorAEscalaGradoNJS 5000 ∧
    porcentajeBps 17100 324700 = 527 := by
  decide +kernel

/-- `G7C_06` (`pilar:operacion`, `P1-alto`): Ruptura de trazabilidad LOTAIP 2024–2026 en
    Santo Domingo (`420+` enlaces HTTP 404 en EPMAPA-SD y falta de matrices abiertas locales). -/
theorem f7c_G7C_06_ruptura_trazabilidad_lotaip_santo_domingo :
    let epmapa : MatrizMensualLOTAIP := {
      institucionId := "ep-emapa-sd", anio := 2024, mes := 4,
      tieneOrganigrama := false, tieneBaseLegal := false, tieneDirectorioInstitucional := false,
      tieneDistributivoSalarialSinPII := false, tienePresupuesto := false,
      tieneContratos := false, tieneViaticos := false,
      enlacesRotosHTTP404 := 420, accesibleAbiertamente := false, contienePII := false
    }
    evaluarCumplimientoLOTAIP epmapa = .incumplimientoInaccesibleOEnlacesRotos := by
  decide +kernel

/-- `G7C_07` (`pilar:operacion`, `P2-medio`): Discrepancia aritmética en el portal oficial
    de la Asamblea Nacional (`68/151 = 45,03 %` mujeres y `83/151 = 54,97 %` hombres, publicado
    erróneamente como `43,71 %` / `56,29 %`, que corresponde a `66/151`). -/
theorem f7c_G7C_07_discrepancia_aritmetica_pleno_asamblea_151 :
    68 + 83 = 151 ∧
    porcentajeBps 68 151 = 4503 ∧
    porcentajeBps 83 151 = 5497 ∧
    porcentajeBps 66 151 = 4371 ∧
    porcentajeBps 68 151 ≠ 4371 := by
  decide +kernel

end LeyesEc.Fase7C.Hallazgos7C
