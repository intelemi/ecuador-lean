-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Ejecutable.Particion
import LeyesEc.Ejecutable.A1
import LeyesEc.Ejecutable.A2
import LeyesEc.Ejecutable.A3
import LeyesEc.Ejecutable.A4
import LeyesEc.Ejecutable.A5
import LeyesEc.Ejecutable.A6

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable

/-- Todas las 420 normas vigentes compiladas en la capa ejecutable (`A1 ∪ A2 ∪ A3 ∪ A4 ∪ A5 ∪ A6`). -/
def todosModelos420 : List ModeloNorma :=
  A1.modelosA1 ++ A2.modelosA2 ++ A3.modelosA3 ++ A4.modelosA4 ++ A5.modelosA5 ++ A6.modelosA6

def buscarModeloGlobal (slug : String) : Option ModeloNorma :=
  todosModelos420.find? (fun m => m.slug == slug)

def sumarResumenes (rs : List ResumenUnidadesArea) : ResumenUnidadesArea :=
  rs.foldl
    (fun acc r =>
      { totalCorpus := acc.totalCorpus + r.totalCorpus
        totalVigentes := acc.totalVigentes + r.totalVigentes
        ejecutables := acc.ejecutables + r.ejecutables
        l4 := acc.l4 + r.l4
        estructurales := acc.estructurales + r.estructurales
        totalReglas := acc.totalReglas + r.totalReglas
        reglasDirectas := acc.reglasDirectas + r.reglasDirectas
        reglasContextuales := acc.reglasContextuales + r.reglasContextuales })
    { totalCorpus := 0, totalVigentes := 0, ejecutables := 0, l4 := 0,
      estructurales := 0, totalReglas := 0, reglasDirectas := 0, reglasContextuales := 0 }

/-- Balance global consolidado de las 6 áreas (`A1`–`A6`) sobre las 31.380 unidades del corpus. -/
def resumenGlobal420 : ResumenUnidadesArea :=
  sumarResumenes
    [ A1.resumenUnidadesA1,
      A2.resumenUnidadesA2,
      A3.resumenUnidadesA3,
      A4.resumenUnidadesA4,
      A5.resumenUnidadesA5,
      A6.resumenUnidadesA6 ]

/-- Despachador profundo unificado de las 6 áreas temáticas (`A1`–`A6`). -/
inductive ConsultaProfundaGlobal where
  | area1 (c : A1.ConsultaProfundaA1)
  | area2 (c : A2.ConsultaProfundaA2)
  | area3 (c : A3.ConsultaProfundaA3)
  | area4 (c : A4.ConsultaProfundaA4)
  | area5 (c : A5.ConsultaProfundaA5)
  | area6 (c : A6.ConsultaProfundaA6)
  deriving Repr, DecidableEq, BEq

def evaluarProfundoGlobal : ConsultaProfundaGlobal → Veredicto
  | .area1 c => A1.evaluarProfundoA1 c
  | .area2 c => A2.evaluarProfundoA2 c
  | .area3 c => A3.evaluarProfundoA3 c
  | .area4 c => A4.evaluarProfundoA4 c
  | .area5 c => A5.evaluarProfundoA5 c
  | .area6 c => A6.evaluarProfundoA6 c

/-- Fusión lineal `O(m + n)` estructuralmente recursiva de dos listas de slugs ya ordenadas. -/
def mezclarOrdenadasStrGo : Nat → List String → List String → List String
  | 0, xs, ys => xs ++ ys
  | _ + 1, [], ys => ys
  | _ + 1, xs, [] => xs
  | n + 1, x :: xs, y :: ys =>
      if x ≤ y then x :: mezclarOrdenadasStrGo n xs (y :: ys)
      else y :: mezclarOrdenadasStrGo n (x :: xs) ys

def mezclarOrdenadasStr (xs ys : List String) : List String :=
  mezclarOrdenadasStrGo (xs.length + ys.length + 1) xs ys

def mezclarModelos6Areas (a1 a2 a3 a4 a5 a6 : List String) : List String :=
  mezclarOrdenadasStr
    (mezclarOrdenadasStr (mezclarOrdenadasStr a1 a2) a3)
    (mezclarOrdenadasStr (mezclarOrdenadasStr a4 a5) a6)

/-- Teorema global 1: la unión de `A1`–`A6` contiene exactamente 420 modelos de norma. -/
theorem ejecutable_global_total_420 : todosModelos420.length = 420 := by
  simp only [todosModelos420, List.length_append,
    A1.a1_total_normas, A2.a2_total_normas, A3.a3_total_normas,
    A4.a4_total_normas, A5.a5_total_normas, A6.a6_total_normas]

private theorem mezclar_areas_equiv_corpus :
    mezclarModelos6Areas
      (slugsDeArea .a1TributarioFinanciero)
      (slugsDeArea .a2LaboralSeguridadSocial)
      (slugsDeArea .a3SocietarioMercantilCivil)
      (slugsDeArea .a4ProcesalPenalAdministrativo)
      (slugsDeArea .a5ConstitucionalTerritorialDerechos)
      (slugsDeArea .a6SectorialEconomicoSocial) =
      LeyesEc.Corpus.catalogoNormas.map (fun x => x.1) := by
  decide +kernel

/-- Teorema global 2: correspondencia exacta 1-a-1 (0 duplicados, 0 huecos, 0 normas retiradas)
    entre la fusión de `A1`–`A6` y `LeyesEc.Corpus.catalogoNormas`. -/
theorem ejecutable_global_correspondencia_1a1_corpus :
    mezclarModelos6Areas
      (A1.modelosA1.map ModeloNorma.slug)
      (A2.modelosA2.map ModeloNorma.slug)
      (A3.modelosA3.map ModeloNorma.slug)
      (A4.modelosA4.map ModeloNorma.slug)
      (A5.modelosA5.map ModeloNorma.slug)
      (A6.modelosA6.map ModeloNorma.slug) =
      LeyesEc.Corpus.catalogoNormas.map (fun x => x.1) ∧
    LeyesEc.estrictamenteOrdenadaStr
      (mezclarModelos6Areas
        (A1.modelosA1.map ModeloNorma.slug)
        (A2.modelosA2.map ModeloNorma.slug)
        (A3.modelosA3.map ModeloNorma.slug)
        (A4.modelosA4.map ModeloNorma.slug)
        (A5.modelosA5.map ModeloNorma.slug)
        (A6.modelosA6.map ModeloNorma.slug)) = true := by
  rw [A1.a1_cobertura_100, A2.a2_cobertura_100, A3.a3_cobertura_100,
      A4.a4_cobertura_100, A5.a5_cobertura_100, A6.a6_cobertura_100,
      mezclar_areas_equiv_corpus]
  refine ⟨rfl, ?_⟩
  rw [← particion_correspondencia_corpus]
  exact particion_sin_duplicados

/-- Teorema global 3: partición exacta por área (`58 + 49 + 37 + 44 + 137 + 95 = 420`) y
    pertenencia exclusiva de cada modelo a su área asignada. -/
theorem ejecutable_global_particion_6_areas :
    A1.modelosA1.length = 58 ∧
    A2.modelosA2.length = 49 ∧
    A3.modelosA3.length = 37 ∧
    A4.modelosA4.length = 44 ∧
    A5.modelosA5.length = 137 ∧
    A6.modelosA6.length = 95 ∧
    A1.modelosA1.length + A2.modelosA2.length + A3.modelosA3.length +
      A4.modelosA4.length + A5.modelosA5.length + A6.modelosA6.length = 420 := by
  simp only [A1.a1_total_normas, A2.a2_total_normas, A3.a3_total_normas,
    A4.a4_total_normas, A5.a5_total_normas, A6.a6_total_normas]
  decide +kernel

/-- Teorema global 4: balance exacto de las 31.380 unidades del corpus y conservación del 100 %
    de las unidades vigentes (`ejecutables + l4 + estructurales = totalVigentes`, 0 perdidas). -/
theorem ejecutable_global_balance_31380_unidades :
    resumenGlobal420 =
      { totalCorpus := 31380
        totalVigentes := 30009
        ejecutables := 10466
        l4 := 16665
        estructurales := 2878
        totalReglas := 15230
        reglasDirectas := 5497
        reglasContextuales := 9733 } ∧
    resumenGlobal420.totalCorpus = 31380 ∧
    resumenGlobal420.ejecutables + resumenGlobal420.l4 + resumenGlobal420.estructurales =
      resumenGlobal420.totalVigentes ∧
    resumenGlobal420.reglasDirectas + resumenGlobal420.reglasContextuales =
      resumenGlobal420.totalReglas := by
  simp only [resumenGlobal420, sumarResumenes,
    A1.a1_balance_unidades_global, A2.a2_balance_unidades_global,
    A3.a3_balance_unidades_global, A4.a4_balance_unidades_global,
    A5.a5_balance_unidades_global, A6.a6_balance_unidades_global]
  decide +kernel

/-- Teorema global 5: fidelidad estructural 1-a-1 frente al corpus verificada en los 37 shards de
    las 6 áreas (acredita pertenencia exacta de slugs/IDs, orden canónico, clasificación de unidades y
    conservación del 100 % de vigentes; la semántica profunda se audita en los 30 motores de área). -/
theorem ejecutable_global_fidelidad_todas_areas :
    (A1.Normas01.shard01FielAlCorpus = true ∧ A1.Normas02.shard02FielAlCorpus = true ∧
     A1.Normas03.shard03FielAlCorpus = true ∧ A1.Normas04.shard04FielAlCorpus = true ∧
     A1.Normas05.shard05FielAlCorpus = true ∧ A1.Normas06.shard06FielAlCorpus = true) ∧
    (A2.Normas01.shard01FielAlCorpus = true ∧ A2.Normas02.shard02FielAlCorpus = true ∧
     A2.Normas03.shard03FielAlCorpus = true ∧ A2.Normas04.shard04FielAlCorpus = true ∧
     A2.Normas05.shard05FielAlCorpus = true) ∧
    (A3.Normas01.shard01FielAlCorpus = true ∧ A3.Normas02.shard02FielAlCorpus = true ∧
     A3.Normas03.shard03FielAlCorpus = true ∧ A3.Normas04.shard04FielAlCorpus = true ∧
     A3.Normas05.shard05FielAlCorpus = true ∧ A3.Normas06.shard06FielAlCorpus = true) ∧
    (A4.Normas01.shard01FielAlCorpus = true ∧ A4.Normas02.shard02FielAlCorpus = true ∧
     A4.Normas03.shard03FielAlCorpus = true ∧ A4.Normas04.shard04FielAlCorpus = true ∧
     A4.Normas05.shard05FielAlCorpus = true ∧ A4.Normas06.shard06FielAlCorpus = true) ∧
    (A5.Normas01.shard01FielAlCorpus = true ∧ A5.Normas02.shard02FielAlCorpus = true ∧
     A5.Normas03.shard03FielAlCorpus = true ∧ A5.Normas04.shard04FielAlCorpus = true ∧
     A5.Normas05.shard05FielAlCorpus = true ∧ A5.Normas06.shard06FielAlCorpus = true ∧
     A5.Normas07.shard07FielAlCorpus = true ∧ A5.Normas08.shard08FielAlCorpus = true) ∧
    (A6.Normas01.shard01FielAlCorpus = true ∧ A6.Normas02.shard02FielAlCorpus = true ∧
     A6.Normas03.shard03FielAlCorpus = true ∧ A6.Normas04.shard04FielAlCorpus = true ∧
     A6.Normas05.shard05FielAlCorpus = true ∧ A6.Normas06.shard06FielAlCorpus = true) :=
  ⟨A1.a1_fidelidad_corpus_todas, A2.a2_fidelidad_corpus_todas,
   A3.a3_fidelidad_corpus_todas, A4.a4_fidelidad_corpus_todas,
   A5.a5_fidelidad_corpus_todas, A6.a6_fidelidad_corpus_todas⟩

/-- Teorema global 6: el despachador unificado enruta correctamente las 6 áreas (`area1`..`area6`). -/
theorem ejecutable_global_despachador_6_areas :
    evaluarProfundoGlobal (.area1 (.comfSancionArt264 .leve .publicaPrivadaOSfpsSeg1 10000000000 46000)) =
      .indeterminadoL4 ⟨A1.Comf.slugComf, "art-264"⟩ "EA01_intervalo_sancionatorio_vacio_piso_mayor_techo" ∧
    evaluarProfundoGlobal (.area2 (.ctRetencionMultaArt44b 10 100)) =
      .cumple ⟨A2.CodigoTrabajo.slugCT, "art-44"⟩ "ct_art44b_retencion_dentro_de_10pct" ∧
    evaluarProfundoGlobal (.area3 (.losncpMultaRetencionArt114 1000000 46000)) =
      .indeterminadoL4 ⟨A3.ContratacionCompetencia.slugLOSNCP, "art-114"⟩
        "EA05_inviabilidad_condicionada_intervalo_10SBU_10pct" ∧
    evaluarProfundoGlobal (.area4 (.cofjTasaNotarial 300000 100000 200000)) =
      .tasa ⟨A4.DisciplinarioSeguridad.slugCOFJ, "art-304"⟩ 2000 1 ∧
    evaluarProfundoGlobal (.area5 (.constObjecionPresidencial
      ⟨.parcial, .ratificar, 137, 137, 80, ⟨2025, 3, 1⟩, ⟨2025, 3, 20⟩, false, .sinInconstitucionalidad, none⟩)) =
      .indeterminadoL4 ⟨A5.ConstitucionLofl.slugConstitucion, "art-138"⟩
        "EA12_divergencia_textual_const_art138_absoluta_vs_lofl_art64_calificada" ∧
    evaluarProfundoGlobal (.area6 (.loeiFaltaEstudiantil ⟨.litD_DeteriorarODestruirBienes, true, false, none⟩)) =
      .indeterminadoL4 ⟨A6.EducacionCulturaDeporte.slugLOEI, "art-211"⟩
        "EA15_hueco_correspondencia_directa_loei_art211_lit_d_en_art212" := by
  decide +kernel

end LeyesEc.Ejecutable
