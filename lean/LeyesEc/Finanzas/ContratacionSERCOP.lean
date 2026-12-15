import LeyesEc.Jerarquia
import LeyesEc.Instituciones

/-!
# LeyesEc.Finanzas.ContratacionSERCOP — LOSNCP, Umbrales PIE/2025 y Auditoría OCDS (Pilar 3)

Especificación formal pura en Lean 4.36.0 (sin Mathlib, aritmética entera exacta en centavos)
de la Ley Orgánica del Sistema Nacional de Contratación Pública (LOSNCP), distinguiendo
bitemporalmente:

1. **Régimen vigente post-reforma integral (`R.O. 140 4S`, `07-10-2025`, Arts. 47, 48, 50):**
   techo fijo de ínfima cuantía `USD 10.000,00` (`1.000.000` centavos) y consolidación hacia
   Catálogo Electrónico, Subasta Inversa Electrónica y Licitación.
2. **Régimen histórico por coeficientes del PIE (aplicable a procesos 2025 y referencia analítica):**
   denominador entero `10.000.000` con redondeo exacto mitad-arriba a centavos y comparación por
   multiplicación cruzada exacta:
   - Ínfima cuantía (`0,0000002 × PIE`, aplicable a bienes/servicios y mantenimiento/obras menores).
   - Bienes/servicios no normalizados: Menor Cuantía (`0,000002 × PIE`), Cotización
     (`0,000015 × PIE`), Licitación (`> 0,000015 × PIE`).
   - Obras: Ínfima (`≤ 0,0000002 × PIE`), Menor Cuantía (`≤ 0,000007 × PIE`), Cotización
     (`≤ 0,00003 × PIE`), Licitación (`> 0,00003 × PIE`).
   - Consultoría: Contratación Directa (`0,000002 × PIE`), Lista Corta (`0,000015 × PIE`),
     Concurso Público (`≥ 0,000015 × PIE`).
3. **Prohibición de subdivisión / fraccionamiento (Disposición General Tercera y Art. 50 LOSNCP):**
   detección robusta incluso en **grupos mixtos** (1 contrato grande legítimo + ≥ 2 procesos
   sub-umbral del mismo objeto y ejercicio cuya suma supera el umbral eludido).
4. **Topes de contratos complementarios (Art. 101 LOSNCP vigente; ex-Art. 87 histórico):**
   `8 %` contratos complementarios ordinarios; `15 %` para consultoría o suma combinada en obras
   (`8 %` complementarios + `2 %` órdenes de trabajo + `5 %` diferencia de cantidades); y regla
   histórica pre-2017 (`35 %` con informe CGE) etiquetada explícitamente como derogada/histórica.
5. **Indicadores objetivos de competencia y trazabilidad OCDS:** `contracts[].amendments`,
   oferente único en Subasta Inversa Electrónica y plazos mínimos (sin acusaciones penales ni PII).
-/

namespace LeyesEc.Finanzas.ContratacionSERCOP

def denomCoefPIE : Nat := 10000000

/-- Techo fijo de ínfima cuantía bajo reforma integral LOSNCP (`R.O. 140 4S`, `07-10-2025`,
    Arts. 47, 48 y 50): `USD 10.000,00` (`1.000.000` centavos). -/
def techoInfimaFijoReforma2025Centavos : Nat := 1000000

-- Coeficientes históricos LOSNCP escalados por 10.000.000 (enteros exactos)
def coefInfimaCuantia : Nat := 2           -- 0,0000002
def coefMenorCuantiaBS : Nat := 20         -- 0,000002
def coefCotizacionBS : Nat := 150          -- 0,000015
def coefMenorCuantiaObras : Nat := 70      -- 0,000007
def coefCotizacionObras : Nat := 300       -- 0,00003
def coefConsultoriaDirecta : Nat := 20     -- 0,000002
def coefConsultoriaListaCorta : Nat := 150 -- 0,000015

/-- Umbral PIE redondeado exactamente al centavo (redondeo mitad-arriba en enteros). -/
def umbralPIE (pieCentavos coef : Nat) : Nat :=
  (2 * pieCentavos * coef + denomCoefPIE) / (2 * denomCoefPIE)

def umbralInfimaPIE (pieCentavos : Nat) : Nat := umbralPIE pieCentavos coefInfimaCuantia
def umbralMenorBS_PIE (pieCentavos : Nat) : Nat := umbralPIE pieCentavos coefMenorCuantiaBS
def umbralCotizacionBS_PIE (pieCentavos : Nat) : Nat := umbralPIE pieCentavos coefCotizacionBS
def umbralMenorObras_PIE (pieCentavos : Nat) : Nat := umbralPIE pieCentavos coefMenorCuantiaObras
def umbralCotizacionObras_PIE (pieCentavos : Nat) : Nat := umbralPIE pieCentavos coefCotizacionObras
def umbralConsultoriaDirecta_PIE (pieCentavos : Nat) : Nat := umbralPIE pieCentavos coefConsultoriaDirecta
def umbralConsultoriaListaCorta_PIE (pieCentavos : Nat) : Nat := umbralPIE pieCentavos coefConsultoriaListaCorta

/-- Naturaleza del objeto contractual según la LOSNCP. -/
inductive ObjetoContractualLOSNCP where
  | bienServicioNormalizadoEnCatalogo
  | bienServicioNormalizadoNoCatalogo
  | bienServicioNoNormalizado
  | obra
  | consultoria
  deriving DecidableEq, Repr, BEq

/-- Procedimiento obligatorio determinado por el objeto contractual y el monto. -/
inductive ProcedimientoObligatorioLOSNCP where
  | catalogoElectronico
  | infimaCuantia
  | subastaInversaElectronica
  | menorCuantia
  | cotizacion
  | licitacion
  | consultoriaDirecta
  | consultoriaListaCorta
  | consultoriaConcursoPublico
  deriving DecidableEq, Repr, BEq

/-- Clasificación bajo el régimen vigente post-reforma integral (`R.O. 140 4S`, `07-10-2025`,
    Arts. 47, 48 y 50 LOSNCP): ínfima fija `≤ USD 10.000`, luego SIE / Licitación / Consultoría. -/
def procedimientoVigentePostOct2025 (obj : ObjetoContractualLOSNCP) (montoCentavos : Nat) :
    ProcedimientoObligatorioLOSNCP :=
  match obj with
  | .bienServicioNormalizadoEnCatalogo => .catalogoElectronico
  | .bienServicioNormalizadoNoCatalogo =>
    if montoCentavos ≤ techoInfimaFijoReforma2025Centavos then .infimaCuantia
    else .subastaInversaElectronica
  | .bienServicioNoNormalizado =>
    if montoCentavos ≤ techoInfimaFijoReforma2025Centavos then .infimaCuantia
    else .licitacion
  | .obra =>
    if montoCentavos ≤ techoInfimaFijoReforma2025Centavos then .infimaCuantia
    else .licitacion
  | .consultoria =>
    if montoCentavos ≤ techoInfimaFijoReforma2025Centavos then .consultoriaDirecta
    else .consultoriaConcursoPublico

/-- Clasificación formal del procedimiento obligatorio bajo el régimen por coeficientes PIE
    (incluyendo ínfima cuantía para obras menores y fronteras exactas redondeadas al centavo). -/
def procedimientoSegunPIE (obj : ObjetoContractualLOSNCP) (montoCentavos pieCentavos : Nat) :
    ProcedimientoObligatorioLOSNCP :=
  match obj with
  | .bienServicioNormalizadoEnCatalogo => .catalogoElectronico
  | .bienServicioNormalizadoNoCatalogo =>
    if montoCentavos ≤ umbralInfimaPIE pieCentavos then .infimaCuantia
    else .subastaInversaElectronica
  | .bienServicioNoNormalizado =>
    if montoCentavos ≤ umbralInfimaPIE pieCentavos then .infimaCuantia
    else if montoCentavos ≤ umbralMenorBS_PIE pieCentavos then .menorCuantia
    else if montoCentavos ≤ umbralCotizacionBS_PIE pieCentavos then .cotizacion
    else .licitacion
  | .obra =>
    if montoCentavos ≤ umbralInfimaPIE pieCentavos then .infimaCuantia
    else if montoCentavos ≤ umbralMenorObras_PIE pieCentavos then .menorCuantia
    else if montoCentavos ≤ umbralCotizacionObras_PIE pieCentavos then .cotizacion
    else .licitacion
  | .consultoria =>
    if montoCentavos ≤ umbralConsultoriaDirecta_PIE pieCentavos then .consultoriaDirecta
    else if montoCentavos < umbralConsultoriaListaCorta_PIE pieCentavos then .consultoriaListaCorta
    else .consultoriaConcursoPublico

-- ============================================================================
-- Regla Anti-Fraccionamiento (Disposición General Tercera y Art. 50 LOSNCP)
-- ============================================================================

/-- Registro sintético anónimo (0 PII) de un proceso de contratación para auditoría de subdivisión. -/
structure ProcesoAgrupableSubdivision where
  entidadRUC : String
  ejercicioFiscal : Nat
  codigoObjetoCPC : String
  montoCentavos : Nat
  deriving DecidableEq, Repr, BEq

/-- Suma de montos en centavos de una lista de procesos. -/
def sumarMontosProcesos : List ProcesoAgrupableSubdivision → Nat
  | [] => 0
  | p :: ps => p.montoCentavos + sumarMontosProcesos ps

/-- Detecta alerta objetiva de posible subdivisión / fraccionamiento (DG Tercera y Art. 50 LOSNCP):
    filtra únicamente los procesos sub-umbral (`0 < monto ≤ umbralEludido`) del mismo
    `(entidadRUC, ejercicioFiscal, codigoObjetoCPC)` —robusto incluso frente a grupos mixtos donde
    coexisten contratos mayores legítimos— y verifica si existen `≥ 2` procesos cuya suma supera
    estrictamente `umbralEludidoCentavos`. -/
def alertaSubdivisionLOSNCP (procesos : List ProcesoAgrupableSubdivision)
    (entidadRUC : String) (ejercicio : Nat) (cpc : String)
    (umbralEludidoCentavos : Nat) : Bool :=
  let subUmbral := procesos.filter fun p =>
    p.entidadRUC == entidadRUC &&
    p.ejercicioFiscal == ejercicio &&
    p.codigoObjetoCPC == cpc &&
    p.montoCentavos > 0 &&
    p.montoCentavos ≤ umbralEludidoCentavos
  subUmbral.length ≥ 2 &&
  sumarMontosProcesos subUmbral > umbralEludidoCentavos

-- ============================================================================
-- Topes de Contratos Complementarios (Art. 101 LOSNCP vigente; ex-Art. 87)
-- ============================================================================

/-- Régimen legal aplicable al techo de contratos complementarios (Art. 101 LOSNCP vigente). -/
inductive RegimenComplementarioArt101 where
  | complementarioOrdinario8Pct
  | consultoriaOCombinadoObras15Pct
  | historicoPre2017ObrasCGE35Pct
  deriving DecidableEq, Repr, BEq

def porcentajeTechoComplementario : RegimenComplementarioArt101 → Nat
  | .complementarioOrdinario8Pct => 8
  | .consultoriaOCombinadoObras15Pct => 15
  | .historicoPre2017ObrasCGE35Pct => 35

/-- Verifica si el monto complementario respeta el techo legal del Art. 101 LOSNCP:
    `100 * montoComplementario ≤ porcentajeTecho * montoPrincipal`. -/
def cumpleTechoComplementarioArt101 (montoPrincipalCentavos montoComplementarioCentavos : Nat)
    (regimen : RegimenComplementarioArt101) : Bool :=
  montoPrincipalCentavos > 0 &&
  100 * montoComplementarioCentavos ≤ porcentajeTechoComplementario regimen * montoPrincipalCentavos

/-- Brecha objetiva de trazabilidad OCDS: existe mención de contrato complementario pero el
    arreglo estándar `contracts[].amendments` viene vacío (`0`), impidiendo auditoría automática. -/
def brechaTrazabilidadComplementarioOCDS (tieneMencionComplementario : Bool)
    (amendmentsCount : Nat) : Bool :=
  tieneMencionComplementario && amendmentsCount == 0

/-- Alerta objetiva de competencia restringida en Subasta Inversa Electrónica (oferente único). -/
def alertaOferenteUnicoSIE (esSubastaInversa : Bool) (numeroOferentes : Nat) : Bool :=
  esSubastaInversa && numeroOferentes == 1

/-- Plazos mínimos legales de convalidación de errores (RGLOSNCP, en días término). -/
def plazoMinimoConvalidacionErroresDias : Nat := 2
def plazoMaximoConvalidacionErroresDias : Nat := 5

def plazoConvalidacionValido (dias : Nat) : Bool :=
  plazoMinimoConvalidacionErroresDias ≤ dias && dias ≤ plazoMaximoConvalidacionErroresDias

-- ============================================================================
-- Teoremas formales del Pilar 3 Contratación Pública (kernel Lean 4.36.0)
-- ============================================================================

theorem sercop_monotonicidad_umbrales_bs_y_obras :
    ∀ pie : Nat, pie ≥ denomCoefPIE →
      umbralInfimaPIE pie < umbralMenorBS_PIE pie ∧
      umbralMenorBS_PIE pie < umbralCotizacionBS_PIE pie ∧
      umbralInfimaPIE pie < umbralMenorObras_PIE pie ∧
      umbralMenorObras_PIE pie < umbralCotizacionObras_PIE pie := by
  intro pie hpie
  simp only [umbralInfimaPIE, umbralMenorBS_PIE, umbralCotizacionBS_PIE,
    umbralMenorObras_PIE, umbralCotizacionObras_PIE, umbralPIE,
    denomCoefPIE, coefInfimaCuantia, coefMenorCuantiaBS, coefCotizacionBS,
    coefMenorCuantiaObras, coefCotizacionObras] at *
  omega

theorem sercop_umbrales_exactos_pie_2025_y_2026 :
    -- PIE 2025 = USD 36.063.017.083,08 (en centavos: 3606301708308) — redondeo exacto al centavo
    umbralInfimaPIE 3606301708308 = 721260 ∧
    umbralMenorBS_PIE 3606301708308 = 7212603 ∧
    umbralCotizacionBS_PIE 3606301708308 = 54094526 ∧
    -- PIE 2026 = USD 46.255.572.824,33 (en centavos: 4625557282433) — coincide 100 % con JSON MEF/SERCOP
    umbralInfimaPIE 4625557282433 = 925111 ∧
    umbralMenorBS_PIE 4625557282433 = 9251115 ∧
    umbralCotizacionBS_PIE 4625557282433 = 69383359 ∧
    umbralMenorObras_PIE 4625557282433 = 32378901 ∧
    umbralCotizacionObras_PIE 4625557282433 = 138766718 := by
  decide +kernel

theorem sercop_procedimientos_frontera_pie_y_reforma_oct2025 :
    let pie2026 := 4625557282433
    -- Régimen vigente post-octubre 2025 (techo fijo USD 10.000,00 en Arts. 47/48/50 LOSNCP)
    procedimientoVigentePostOct2025 .bienServicioNormalizadoNoCatalogo 1000000 = .infimaCuantia ∧
    procedimientoVigentePostOct2025 .bienServicioNormalizadoNoCatalogo 1000001 = .subastaInversaElectronica ∧
    procedimientoVigentePostOct2025 .obra 1000000 = .infimaCuantia ∧
    procedimientoVigentePostOct2025 .obra 1000001 = .licitacion ∧
    -- Régimen histórico por coeficientes PIE (coincidencia exacta con JSON MEF/SERCOP)
    procedimientoSegunPIE .bienServicioNormalizadoNoCatalogo 925111 pie2026 = .infimaCuantia ∧
    procedimientoSegunPIE .bienServicioNormalizadoNoCatalogo 925112 pie2026 = .subastaInversaElectronica ∧
    procedimientoSegunPIE .bienServicioNoNormalizado 9251115 pie2026 = .menorCuantia ∧
    procedimientoSegunPIE .bienServicioNoNormalizado 9251116 pie2026 = .cotizacion ∧
    procedimientoSegunPIE .bienServicioNoNormalizado 69383360 pie2026 = .licitacion ∧
    procedimientoSegunPIE .obra 925111 pie2026 = .infimaCuantia ∧
    procedimientoSegunPIE .obra 32378901 pie2026 = .menorCuantia ∧
    procedimientoSegunPIE .obra 138766719 pie2026 = .licitacion ∧
    procedimientoSegunPIE .consultoria 9251115 pie2026 = .consultoriaDirecta ∧
    procedimientoSegunPIE .consultoria 69383359 pie2026 = .consultoriaConcursoPublico := by
  decide +kernel

theorem sercop_antifraccionamiento_grupo_mixto_y_complementarios_art101 :
    let pGrande : ProcesoAgrupableSubdivision := {
      entidadRUC := "1760004060001", ejercicioFiscal := 2026, codigoObjetoCPC := "43210", montoCentavos := 5000000
    }
    let p1 : ProcesoAgrupableSubdivision := {
      entidadRUC := "1760004060001", ejercicioFiscal := 2026, codigoObjetoCPC := "43210", montoCentavos := 600000
    }
    let p2 : ProcesoAgrupableSubdivision := {
      entidadRUC := "1760004060001", ejercicioFiscal := 2026, codigoObjetoCPC := "43210", montoCentavos := 600000
    }
    -- Robusto incluso en grupo mixto [pGrande, p1, p2] (no se deja cegar por pGrande)
    alertaSubdivisionLOSNCP [pGrande, p1, p2] "1760004060001" 2026 "43210" 1000000 = true ∧
    alertaSubdivisionLOSNCP [pGrande, p1] "1760004060001" 2026 "43210" 1000000 = false ∧
    cumpleTechoComplementarioArt101 10000000 800000 .complementarioOrdinario8Pct = true ∧
    cumpleTechoComplementarioArt101 10000000 800001 .complementarioOrdinario8Pct = false ∧
    cumpleTechoComplementarioArt101 10000000 1500000 .consultoriaOCombinadoObras15Pct = true ∧
    cumpleTechoComplementarioArt101 10000000 1500001 .consultoriaOCombinadoObras15Pct = false ∧
    cumpleTechoComplementarioArt101 10000000 3500000 .historicoPre2017ObrasCGE35Pct = true ∧
    cumpleTechoComplementarioArt101 10000000 3500001 .historicoPre2017ObrasCGE35Pct = false ∧
    brechaTrazabilidadComplementarioOCDS true 0 = true ∧
    alertaOferenteUnicoSIE true 1 = true ∧
    alertaOferenteUnicoSIE true 2 = false ∧
    plazoConvalidacionValido 2 = true ∧
    plazoConvalidacionValido 5 = true ∧
    plazoConvalidacionValido 6 = false := by
  decide +kernel

end LeyesEc.Finanzas.ContratacionSERCOP
