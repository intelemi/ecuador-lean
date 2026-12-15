import LeyesEc.Instituciones

/-!
# LeyesEc.Operacion.TransparenciaLOSEP — Auditor Formal LOTAIP y Escalas MDT/LOSEP (Pilar 4)

Especificación formal pura en Lean 4.36.0 (sin Mathlib, aritmética entera exacta en centavos,
estrictamente **0 PII**) para:

1. **Transparencia Activa LOTAIP (Art. 19 LOTAIP vigente 2023; ex-Art. 7 LOTAIP 2004 derogada):**
   obligatoriedad mensual de los 7 rubros operativos troncales (`organigrama`, `baseLegal`,
   `directorio`, `distributivoSalarial`, `presupuesto`, `contratos`, `viaticos`), garantía
   estructural `contienePII = false`, `0` enlaces rotos HTTP 404 y accesibilidad verificable.
2. **Escala Oficial MDT-2024-039 (10 grados NJS) y Escala de 20 Grados LOSEP:**
   techos remunerativos exactos en centavos, teorema de monotonicidad estricta, prohibición
   estricta de percibir RMU *"superior o igual"* a la del Presidente de la República
   (Disposición General Séptima LOSEP: `< USD 5.072,00 = 507200` centavos para todo servidor
   distinto del Presidente) y detector formal de desviaciones por grado ocupacional.

Nota arquitectónica: los snapshots anonimizados (`4.038` plazas reales de MEF, MINTEL,
MIDENA y EP-CONST + diagnóstico de entidades de Santo Domingo) residen fuera de `.lean`
en `datos/operacion/` y se auditan con `scripts/auditar_fase7c_z3.py`.
-/

namespace LeyesEc.Operacion.TransparenciaLOSEP

open LeyesEc.Instituciones

/-- Matriz mensual verificable de transparencia activa LOTAIP (estrictamente 0 PII). -/
structure MatrizMensualLOTAIP where
  institucionId : String
  anio : Nat
  mes : Nat
  tieneOrganigrama : Bool
  tieneBaseLegal : Bool
  tieneDirectorioInstitucional : Bool
  tieneDistributivoSalarialSinPII : Bool
  tienePresupuesto : Bool
  tieneContratos : Bool
  tieneViaticos : Bool
  enlacesRotosHTTP404 : Nat
  accesibleAbiertamente : Bool
  contienePII : Bool
  deriving DecidableEq, Repr, BEq

/-- Cuenta cuántos de los 7 literales troncales LOTAIP están publicados. -/
def contarLiteralesPublicadosLOTAIP (m : MatrizMensualLOTAIP) : Nat :=
  (if m.tieneOrganigrama then 1 else 0) +
  (if m.tieneBaseLegal then 1 else 0) +
  (if m.tieneDirectorioInstitucional then 1 else 0) +
  (if m.tieneDistributivoSalarialSinPII then 1 else 0) +
  (if m.tienePresupuesto then 1 else 0) +
  (if m.tieneContratos then 1 else 0) +
  (if m.tieneViaticos then 1 else 0)

/-- Clasificación formal del estado de transparencia activa mensual LOTAIP. -/
inductive EstadoCumplimientoLOTAIP where
  | cumpleIntegralmente
  | rechazadoPorPII
  | incumplimientoInaccesibleOEnlacesRotos
  | incumplimientoIncompletoLiterales
  | periodoInvalido
  deriving DecidableEq, Repr, BEq

def evaluarCumplimientoLOTAIP (m : MatrizMensualLOTAIP) : EstadoCumplimientoLOTAIP :=
  if m.contienePII then
    .rechazadoPorPII
  else if m.mes == 0 || m.mes > 12 || m.anio < 2004 then
    .periodoInvalido
  else if !m.accesibleAbiertamente || m.enlacesRotosHTTP404 > 0 then
    .incumplimientoInaccesibleOEnlacesRotos
  else if contarLiteralesPublicadosLOTAIP m < 7 then
    .incumplimientoIncompletoLiterales
  else
    .cumpleIntegralmente

-- ============================================================================
-- Escala Oficial MDT-2024-039 (NJS 1–10) y Escala LOSEP (Grados 1–20)
-- ============================================================================

/-- Techo remunerativo presidencial absoluto (Disposición General Séptima LOSEP / MDT-2024-039):
    `USD 5.072,00` en centavos exactos. -/
def techoPresidencialCentavos : Nat := 507200

/-- RMU oficial en centavos para los 10 grados del Nivel Jerárquico Superior (MDT-2024-039). -/
def rmuOficialNJSCentavos (grado : Nat) : Option Nat :=
  match grado with
  | 1 => some 211500
  | 2 => some 236800
  | 3 => some 241800
  | 4 => some 259700
  | 5 => some 324700
  | 6 => some 385400
  | 7 => some 428300
  | 8 => some 446300
  | 9 => some 486900
  | 10 => some 507200
  | _ => none

/-- RMU oficial en centavos para los 20 grados de la escala general LOSEP. -/
def rmuOficialLOSEPCentavos (grado : Nat) : Option Nat :=
  match grado with
  | 1 => some 52700
  | 2 => some 55300
  | 3 => some 58500
  | 4 => some 62200
  | 5 => some 67500
  | 6 => some 73300
  | 7 => some 81700
  | 8 => some 90100
  | 9 => some 98600
  | 10 => some 108600
  | 11 => some 121200
  | 12 => some 141200
  | 13 => some 167600
  | 14 => some 176000
  | 15 => some 203400
  | 16 => some 230800
  | 17 => some 247200
  | 18 => some 264100
  | 19 => some 296700
  | 20 => some 354200
  | _ => none

/-- Resultado formal de auditoría salarial de una plaza pública anonimizada (0 PII). -/
inductive ResultadoAuditoriaSalarial where
  | conformeEscala
  | excedeTechoPresidencialLOSEP
  | excedeTechoGradoNJS (excesoCentavos : Nat)
  | inferiorAEscalaGradoNJS (faltanteCentavos : Nat)
  | gradoInvalido
  deriving DecidableEq, Repr, BEq

/-- Audita una plaza del Nivel Jerárquico Superior contra MDT-2024-039 y la prohibición
    de la Disposición General Séptima LOSEP (RMU superior **o igual** a la presidencial para
    cualquier cargo distinto del Presidente de la República, grado 10). -/
def auditarPlazaNJS (grado : Nat) (rmuPagadaCentavos : Nat) : ResultadoAuditoriaSalarial :=
  if rmuPagadaCentavos > techoPresidencialCentavos ||
     (grado != 10 && rmuPagadaCentavos == techoPresidencialCentavos) then
    .excedeTechoPresidencialLOSEP
  else
    match rmuOficialNJSCentavos grado with
    | none => .gradoInvalido
    | some rmuOficial =>
      if rmuPagadaCentavos == rmuOficial then
        .conformeEscala
      else if rmuPagadaCentavos > rmuOficial then
        .excedeTechoGradoNJS (rmuPagadaCentavos - rmuOficial)
      else
        .inferiorAEscalaGradoNJS (rmuOficial - rmuPagadaCentavos)

/-- Verifica que los grados 1..9 NJS son estrictamente crecientes y estrictamente inferiores
    al techo presidencial, y que grado 10 coincide exactamente con `techoPresidencialCentavos`. -/
def escalaNJSEstrictamenteCrecienteYAcotada : Bool :=
  let grados := [1, 2, 3, 4, 5, 6, 7, 8, 9]
  grados.all (fun g =>
    match rmuOficialNJSCentavos g, rmuOficialNJSCentavos (g + 1) with
    | some a, some b => a < b && (if g + 1 < 10 then b < techoPresidencialCentavos else b == techoPresidencialCentavos)
    | _, _ => false)

/-- Verifica que todos los 20 grados de la escala general LOSEP son estrictamente crecientes y
    estrictamente inferiores (`<`) al techo presidencial (Disposición General Séptima LOSEP). -/
def escalaLOSEPEstrictamenteCrecienteYAcotada : Bool :=
  let grados := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19]
  grados.all (fun g =>
    match rmuOficialLOSEPCentavos g, rmuOficialLOSEPCentavos (g + 1) with
    | some a, some b => a < b && b < techoPresidencialCentavos
    | _, _ => false)

-- ============================================================================
-- Teoremas formales del Pilar 4 Transparencia y LOSEP (kernel Lean 4.36.0)
-- ============================================================================

theorem lotaip_rechaza_siempre_matriz_con_pii :
    ∀ m : MatrizMensualLOTAIP,
      m.contienePII = true →
      evaluarCumplimientoLOTAIP m = .rechazadoPorPII := by
  intro m h
  simp [evaluarCumplimientoLOTAIP, h]

theorem escalas_mdt_njs_y_losep_son_monotonas_y_respetan_techo_presidencial :
    escalaNJSEstrictamenteCrecienteYAcotada = true ∧
    escalaLOSEPEstrictamenteCrecienteYAcotada = true ∧
    rmuOficialNJSCentavos 10 = some techoPresidencialCentavos := by
  decide +kernel

theorem lotaip_diagnostico_santo_domingo_enlaces_404_y_desviacion_epconst :
    let epmapaSD : MatrizMensualLOTAIP := {
      institucionId := "ep-emapa-sd"
      anio := 2024, mes := 4
      tieneOrganigrama := false, tieneBaseLegal := false, tieneDirectorioInstitucional := false
      tieneDistributivoSalarialSinPII := false, tienePresupuesto := false
      tieneContratos := false, tieneViaticos := false
      enlacesRotosHTTP404 := 420
      accesibleAbiertamente := false
      contienePII := false
    }
    let entidadIdeal : MatrizMensualLOTAIP := {
      institucionId := "gad-municipal-santo-domingo"
      anio := 2026, mes := 11
      tieneOrganigrama := true, tieneBaseLegal := true, tieneDirectorioInstitucional := true
      tieneDistributivoSalarialSinPII := true, tienePresupuesto := true
      tieneContratos := true, tieneViaticos := true
      enlacesRotosHTTP404 := 0
      accesibleAbiertamente := true
      contienePII := false
    }
    evaluarCumplimientoLOTAIP epmapaSD = .incumplimientoInaccesibleOEnlacesRotos ∧
    evaluarCumplimientoLOTAIP entidadIdeal = .cumpleIntegralmente ∧
    -- EP-CONST Santo Domingo: Gerente General NJS5 paga USD 3.418,00 vs techo MDT USD 3.247,00 (+171,00)
    auditarPlazaNJS 5 341800 = .excedeTechoGradoNJS 17100 ∧
    -- EP-CONST Director Construcciones NJS3 paga USD 2.368,00 vs escala MDT USD 2.418,00 (-50,00)
    auditarPlazaNJS 3 236800 = .inferiorAEscalaGradoNJS 5000 ∧
    -- Ministros MEF / MINTEL / MIDENA (NJS8 = USD 4.463,00) cumplen 100 %
    auditarPlazaNJS 8 446300 = .conformeEscala ∧
    -- Disposición General Séptima LOSEP: ni igual (`507200` en grado != 10) ni superior (`507201`)
    auditarPlazaNJS 9 507200 = .excedeTechoPresidencialLOSEP ∧
    auditarPlazaNJS 10 507201 = .excedeTechoPresidencialLOSEP := by
  decide +kernel

end LeyesEc.Operacion.TransparenciaLOSEP
