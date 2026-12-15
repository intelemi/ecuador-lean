import LeyesEc.Fase7B.Peldano2.Inventario2A

/-!
# LeyesEc.Fase7B.Peldano2.DdhhBloque2B — Sub-catálogo 2B (DDHH y Bloque de Constitucionalidad)

`tier`: `artesanal-neon`.
Formaliza las reglas operativas de los instrumentos fundamentales de derechos humanos
ratificados por el Ecuador (CADH, PIDCP, PIDESC, CEDAW, CDN, OIT fundamentales C029/C087/C098/
C100/C105/C111/C138/C169/C182) y el **principio pro homine y de aplicación directa** de los
**Arts. 424 inc. 2, 426 y 11 num. 5 CRE**.
-/

namespace LeyesEc.Fase7B.Peldano2.DdhhBloque2B

open LeyesEc.Jerarquia
open LeyesEc.Fase7B
open LeyesEc.Fase7B.Peldano2.Inventario2A

/-- Nivel de protección material que reconoce una norma para un derecho humano dado
    (a mayor puntuación, mayor amplitud de garantía / menor restricción al derecho). -/
structure EstandarProteccionDDHH where
  origen : String
  esTratadoDDHHRatificado : Bool
  peldano : Peldano425
  nivelProteccion : Nat
  invocadoPorParte : Bool
  deriving DecidableEq, Repr, BEq

inductive ResultadoBloqueDDHH where
  | prevaleceTratadoDDHHProHomine
  | prevaleceConstitucion
  | prevaleceNormaSuperior
  deriving DecidableEq, Repr, BEq

/-- Regla constitucional Art. 424 inc. 2 y Art. 426 CRE:
    1. Si un tratado de DDHH ratificado reconoce derechos MÁS favorables que la propia
       Constitución (`tratado.nivelProteccion > cre.nivelProteccion`), prevalece el tratado
       con aplicación directa e inmediata, AUNQUE las partes no lo invoquen expresamente.
    2. Ninguna norma infraconstitucional (Peldaño 3–9) puede restringir un estándar DDHH
       ni prevalecer sobre la Constitución o un tratado de DDHH. -/
def resolverConflictoBloqueDDHH (cre tratado : EstandarProteccionDDHH) : ResultadoBloqueDDHH :=
  if tratado.esTratadoDDHHRatificado && tratado.nivelProteccion > cre.nivelProteccion then
    .prevaleceTratadoDDHHProHomine
  else if cre.peldano == .constitucion then
    .prevaleceConstitucion
  else
    .prevaleceNormaSuperior

/-- Art. 426 inc. 2 CRE: aplicación directa de DDHH más favorables es independiente de invocación
    de parte y no puede excusarse en falta de ley secundaria. -/
def aplicableDirectamenteArt426 (e : EstandarProteccionDDHH) (existeLeySecundaria : Bool) : Bool :=
  let _ := existeLeySecundaria
  let _ := e.invocadoPorParte
  e.esTratadoDDHHRatificado || e.peldano == .constitucion

/-- Regla CADH Art. 7.5 + 8.2 / PIDCP Art. 9.3: control judicial pronto y caducidad de detención
    sin fórmula de juicio (armonizada con Art. 77 nums. 1 y 9 CRE: 24h flagrancia; 6m / 1a). -/
def cumpleControlJudicialCADH (horasHastaJuez : Horas) : Bool :=
  decide (horasHastaJuez.valor ≤ 24)

/-- Regla OIT C138 + CDN Art. 32 + Art. 46 num. 2 CRE: edad mínima de admisión al empleo
    en Ecuador fijada en 15 años (y prohibición absoluta < 18 años en trabajo peligroso OIT C182). -/
def admisibleEmpleoOIT (edadAnios : Anios) (trabajoPeligrosoOIT182 : Bool) : Bool :=
  if trabajoPeligrosoOIT182 then decide (edadAnios.valor ≥ 18)
  else decide (edadAnios.valor ≥ 15)

/-- Regla OIT C169 Art. 6 + Art. 57 num. 7 CRE (estándar Sarayaku): toda medida legislativa
    o proyecto extractivo que afecte directamente territorios indígenas exige consulta previa,
    libre e informada ANTES de la autorización o ejecución. -/
structure ProyectoTerritorioIndigena where
  afectaTerritorioIndigena : Bool
  consultaPreviaRealizada : Bool
  libreDeCoaccion : Bool
  informadaYBuenaFe : Bool
  anteriorAAutorizacion : Bool
  deriving DecidableEq, Repr, BEq

def proyectoValidoOIT169 (p : ProyectoTerritorioIndigena) : Bool :=
  if !p.afectaTerritorioIndigena then true
  else p.consultaPreviaRealizada && p.libreDeCoaccion && p.informadaYBuenaFe && p.anteriorAAutorizacion

/-- Regla CEDAW + OIT C100 + Art. 326 num. 4 CRE: a trabajo de igual valor corresponde
    igual remuneración sin discriminación por sexo o género. -/
def cumpleIgualdadRemuneracionOIT100 (mismoValorTrabajo : Bool)
    (remuneracionA remuneracionB : CentavosUSD) : Bool :=
  !mismoValorTrabajo || remuneracionA.valor == remuneracionB.valor

-- ============================================================================
-- Teoremas kernel (Peldaño 2B)
-- ============================================================================

theorem thm_pro_homine_art424_inc2_prevalece_si_mas_favorable :
    ∀ (cre tr : EstandarProteccionDDHH),
      tr.esTratadoDDHHRatificado = true →
      tr.nivelProteccion > cre.nivelProteccion →
      resolverConflictoBloqueDDHH cre tr = .prevaleceTratadoDDHHProHomine := by
  intro cre tr hrat hfav
  simp [resolverConflictoBloqueDDHH, hrat, hfav]

theorem thm_infraconstitucional_no_vence_norma_superior_ddhh :
    ∀ (inf tr : EstandarProteccionDDHH),
      inf.peldano ≠ .constitucion →
      !(tr.esTratadoDDHHRatificado && tr.nivelProteccion > inf.nivelProteccion) = true →
      resolverConflictoBloqueDDHH inf tr = .prevaleceNormaSuperior := by
  intro inf tr hne hnot
  unfold resolverConflictoBloqueDDHH
  have h1 : (tr.esTratadoDDHHRatificado && decide (tr.nivelProteccion > inf.nivelProteccion)) = false := by
    cases h : (tr.esTratadoDDHHRatificado && decide (tr.nivelProteccion > inf.nivelProteccion))
    · rfl
    · simp [h] at hnot
  have h2 : (inf.peldano == .constitucion) = false := by
    cases hp : inf.peldano <;> first | exact False.elim (hne hp) | rfl
  simp [h1, h2]

theorem thm_art426_aplicacion_directa_independiente_de_ley_e_invocacion :
    ∀ (e : EstandarProteccionDDHH) (hayLey : Bool),
      e.esTratadoDDHHRatificado = true →
      aplicableDirectamenteArt426 e hayLey = true := by
  intro e hayLey hrat
  simp [aplicableDirectamenteArt426, hrat]

theorem thm_oit182_prohibe_trabajo_peligroso_menores_18 :
    ∀ (edad : Anios),
      edad.valor < 18 →
      admisibleEmpleoOIT edad true = false := by
  intro edad h
  unfold admisibleEmpleoOIT
  simp only [↓reduceIte, decide_eq_false_iff_not]
  omega

theorem thm_oit169_consulta_posterior_invalida_proyecto :
    ∀ (p : ProyectoTerritorioIndigena),
      p.afectaTerritorioIndigena = true →
      p.anteriorAAutorizacion = false →
      proyectoValidoOIT169 p = false := by
  intro p haf hpost
  simp [proyectoValidoOIT169, haf, hpost]

theorem thm_cadh_control_judicial_frontera_24h :
    cumpleControlJudicialCADH ⟨24⟩ = true ∧
    cumpleControlJudicialCADH ⟨25⟩ = false ∧
    admisibleEmpleoOIT ⟨14⟩ false = false ∧
    admisibleEmpleoOIT ⟨15⟩ false = true ∧
    admisibleEmpleoOIT ⟨17⟩ true = false ∧
    admisibleEmpleoOIT ⟨18⟩ true = true ∧
    cumpleIgualdadRemuneracionOIT100 true ⟨100000⟩ ⟨100000⟩ = true ∧
    cumpleIgualdadRemuneracionOIT100 true ⟨100000⟩ ⟨95000⟩ = false := by
  decide

end LeyesEc.Fase7B.Peldano2.DdhhBloque2B
