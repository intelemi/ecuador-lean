-- Generado por scripts/generar_lean.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc
open LeyesEc LeyesEc.Corpus LeyesEc.Citas LeyesEc.Integridad

example : catalogoNormas.length = 420 := corpus_total_normas
example : resumenGlobalCitas.erroresPosicion = 0 := citas_cero_errores_posicion
example : bienCubetada tablaAlias = true := cubetas_bien
example : resumenGlobalNum.todasOrdenadas = true := by
  rw [integridad_num_resumen_total]

#print axioms LeyesEc.Ejecutable.particion_correspondencia_corpus
#print axioms LeyesEc.Ejecutable.A1.a1_cobertura_100
#print axioms LeyesEc.Ejecutable.A1.a1_fidelidad_corpus_todas
#print axioms LeyesEc.Ejecutable.A6.a6_cobertura_100
#print axioms LeyesEc.Ejecutable.A6.a6_fidelidad_corpus_todas
#print axioms LeyesEc.Ejecutable.A6.a6_balance_unidades_global
#print axioms LeyesEc.Ejecutable.ejecutable_global_total_420
#print axioms LeyesEc.Ejecutable.ejecutable_global_correspondencia_1a1_corpus
#print axioms LeyesEc.Ejecutable.ejecutable_global_particion_6_areas
#print axioms LeyesEc.Ejecutable.ejecutable_global_balance_31380_unidades
#print axioms LeyesEc.Ejecutable.ejecutable_global_fidelidad_todas_areas
#print axioms LeyesEc.Ejecutable.ejecutable_global_despachador_6_areas
