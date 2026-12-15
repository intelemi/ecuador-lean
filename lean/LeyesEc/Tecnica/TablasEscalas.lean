-- Generado por scripts/generar_lean_tecnica.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Tecnica.Base

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Tecnica

/-- ET01: ley-de-regimen-tributario-interno art-10 (fila_ausente_tabla) -/
def tramos_ET01 : List TramoTabla := [
  { lo := (some 6), hi := (some 6), loEst := false, hiEst := false },
  { lo := (some 7), hi := (some 7), loEst := false, hiEst := false },
  { lo := (some 8), hi := (some 8), loEst := false, hiEst := false },
  { lo := (some 10), hi := (some 10), loEst := false, hiEst := false }
]

theorem tec_ET01_hueco : esHueco tramos_ET01 9 = true := by
  decide +kernel

/-- ET02: ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi art-13 (hueco_frontera) -/
def tramos_ET02 : List TramoTabla := [
  { lo := (some 0), hi := (some 500000000), loEst := false, hiEst := true },
  { lo := (some 500000000), hi := (some 1000000000), loEst := true, hiEst := false },
  { lo := (some 1000000000), hi := (some 5000000000), loEst := true, hiEst := false },
  { lo := (some 5000000000), hi := (some 10000000000), loEst := true, hiEst := false },
  { lo := (some 10000000000), hi := none, loEst := true, hiEst := false }
]

theorem tec_ET02_hueco : esHueco tramos_ET02 500000000 = true := by
  decide +kernel

/-- ET03: ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato art-1 (inversion_monto) -/
def tramos_ET03 : List TramoIncremento := [
  { lo := 0, hi := (some 20000), inc := 3000 },
  { lo := 20001, hi := (some 30000), inc := 2500 },
  { lo := 30001, hi := none, inc := 2000 }
]

theorem tec_ET03_inversion_1 : esInversionEnTabla tramos_ET03 20000 20001 = true := by
  decide +kernel

theorem tec_ET03_inversion_2 : esInversionEnTabla tramos_ET03 30000 30001 = true := by
  decide +kernel

/-- ET04: codigo-organico-integral-penal art-317 (solape_escala) -/
def tramos_ET04 : List TramoTabla := [
  { lo := (some 0), hi := (some 100), loEst := false, hiEst := true },
  { lo := (some 100), hi := none, loEst := false, hiEst := false },
  { lo := (some 200), hi := none, loEst := true, hiEst := false }
]

theorem tec_ET04_solape : esSolapeEn tramos_ET04 201 = true := by
  decide +kernel

/-- ET05: codigo-organico-integral-penal art-325 (solape_anidado) -/
def tramos_ET05 : List TramoTabla := [
  { lo := (some 0), hi := (some 5), loEst := false, hiEst := true },
  { lo := (some 0), hi := (some 10), loEst := false, hiEst := false },
  { lo := (some 0), hi := (some 13), loEst := false, hiEst := false },
  { lo := (some 13), hi := none, loEst := true, hiEst := false }
]

theorem tec_ET05_solape_1 : conteoCobertura tramos_ET05 3 = 3 := by
  decide +kernel

theorem tec_ET05_solape_2 : esSolapeEn tramos_ET05 7 = true := by
  decide +kernel

/-- ET06: codigo-organico-del-ambiente art-323 (ambiguedad_fronteras) -/
def tramos_ET06 : List TramoTabla := [
  { lo := (some 0), hi := (some 1), loEst := false, hiEst := false },
  { lo := (some 1), hi := (some 5), loEst := false, hiEst := false },
  { lo := (some 5), hi := (some 10), loEst := false, hiEst := false },
  { lo := (some 10), hi := none, loEst := false, hiEst := false }
]

def tramos_ET06_abiertos : List TramoTabla := [
  { lo := (some 0), hi := (some 1), loEst := false, hiEst := true },
  { lo := (some 1), hi := (some 5), loEst := true, hiEst := true },
  { lo := (some 5), hi := (some 10), loEst := true, hiEst := true },
  { lo := (some 10), hi := none, loEst := true, hiEst := false }
]

theorem tec_ET06_ambiguedad_1 : esSolapeEn tramos_ET06 1 = true ∧ esHueco tramos_ET06_abiertos 1 = true := by
  decide +kernel

theorem tec_ET06_ambiguedad_2 : esSolapeEn tramos_ET06 5 = true ∧ esHueco tramos_ET06_abiertos 5 = true := by
  decide +kernel

theorem tec_ET06_ambiguedad_3 : esSolapeEn tramos_ET06 10 = true ∧ esHueco tramos_ET06_abiertos 10 = true := by
  decide +kernel

/-- ET07: codigo-organico-integral-penal art-70 (vacio_superior_escala) -/
def tramos_ET07 : List TramoTabla := [
  { lo := (some 1), hi := (some 30), loEst := false, hiEst := false },
  { lo := (some 30), hi := (some 60), loEst := false, hiEst := false },
  { lo := (some 60), hi := (some 180), loEst := false, hiEst := false },
  { lo := (some 180), hi := (some 360), loEst := false, hiEst := false },
  { lo := (some 180), hi := (some 720), loEst := false, hiEst := false },
  { lo := (some 360), hi := (some 1080), loEst := false, hiEst := false },
  { lo := (some 1080), hi := (some 1800), loEst := false, hiEst := false },
  { lo := (some 1800), hi := (some 2520), loEst := false, hiEst := false },
  { lo := (some 2520), hi := (some 3600), loEst := false, hiEst := false },
  { lo := (some 3600), hi := (some 4680), loEst := false, hiEst := false },
  { lo := (some 4680), hi := (some 5760), loEst := false, hiEst := false },
  { lo := (some 5760), hi := (some 6840), loEst := false, hiEst := false },
  { lo := (some 6840), hi := (some 7920), loEst := false, hiEst := false },
  { lo := (some 7920), hi := (some 9360), loEst := false, hiEst := false },
  { lo := (some 9360), hi := (some 10800), loEst := false, hiEst := false }
]

theorem tec_ET07_hueco : esHueco tramos_ET07 12240 = true := by
  decide +kernel

theorem tec_ET07_testigo_en_tipos_vigentes : (10800 ≤ (12240 : Int) ∧ (12240 : Int) ≤ 12240) ∧ (10800 ≤ (12240 : Int) ∧ (12240 : Int) ≤ 12600) := by
  decide +kernel

theorem tec_ET07_excluye_cero : esHueco tramos_ET07 0 = true := by
  decide +kernel

def idsTablasDefectos : List String := ["ET01", "ET02", "ET03", "ET04", "ET05", "ET06", "ET07"]

/-- RP01: codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion disposicion-transitoria-octava (Ponderación provincial (DT 8.ª, régimen transitorio de 2 años)) -/
theorem tec_RP01_suma_100 : repartoCuadra100 [100, 140, 530, 50, 20, 60, 100] 1000 = true := by
  decide +kernel

/-- RP02: codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion disposicion-transitoria-octava (Ponderación cantonal (DT 8.ª, régimen transitorio de 2 años)) -/
theorem tec_RP02_suma_100 : repartoCuadra100 [100, 130, 500, 50, 60, 60, 100] 1000 = true := by
  decide +kernel

/-- RP03: codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion disposicion-transitoria-octava (Ponderación parroquial (DT 8.ª, régimen transitorio de 2 años)) -/
theorem tec_RP03_suma_100 : repartoCuadra100 [150, 150, 500, 50, 0, 50, 100] 1000 = true := by
  decide +kernel

/-- RP04: codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion art-579 (Distribución contribución obras viales (a-b)) -/
theorem tec_RP04_suma_100 : repartoCuadra100 [400, 600] 1000 = true := by
  decide +kernel

/-- RP05: codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion art-580 (Distribución contribución pavimentación (a-b)) -/
theorem tec_RP05_suma_100 : repartoCuadra100 [400, 600] 1000 = true := by
  decide +kernel

/-- RP06: ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica art-60 (Fondo Desarrollo Sostenible Amazónico (tramo inicial a-f; reasignación posterior 28+58+13+1=100 %)) -/
theorem tec_RP06_suma_100 : repartoCuadra100 [260, 550, 100, 10, 30, 50] 1000 = true := by
  decide +kernel

/-- RP07: ley-para-la-concesion-de-la-loteria-del-futbol art-14 (Distribución recursos Lotería del Fútbol (a-b)) -/
theorem tec_RP07_suma_100 : repartoCuadra100 [500, 500] 1000 = true := by
  decide +kernel

/-- RP08: ley-para-la-concesion-de-la-loteria-del-futbol art-16 (Distribución cuota Consejo Nacional de Deportes (a-d)) -/
theorem tec_RP08_suma_100 : repartoCuadra100 [200, 550, 150, 100] 1000 = true := by
  decide +kernel

/-- RP09: ley-para-la-concesion-de-la-loteria-del-futbol art-17 (Distribución cuota FEF (a-i)) -/
theorem tec_RP09_suma_100 : repartoCuadra100 [530, 140, 100, 150, 20, 30, 20, 5, 5] 1000 = true := by
  decide +kernel

/-- RP10: codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion art-192 (Distribución GADs provinciales/municipales/parroquiales) -/
theorem tec_RP10_suma_100 : repartoCuadra100 [270, 670, 60] 1000 = true := by
  decide +kernel

theorem tec_repartos_todos_100 : repartoCuadra100 [100, 140, 530, 50, 20, 60, 100] 1000 = true ∧ repartoCuadra100 [100, 130, 500, 50, 60, 60, 100] 1000 = true ∧ repartoCuadra100 [150, 150, 500, 50, 0, 50, 100] 1000 = true ∧ repartoCuadra100 [400, 600] 1000 = true ∧ repartoCuadra100 [400, 600] 1000 = true ∧ repartoCuadra100 [260, 550, 100, 10, 30, 50] 1000 = true ∧ repartoCuadra100 [500, 500] 1000 = true ∧ repartoCuadra100 [200, 550, 150, 100] 1000 = true ∧ repartoCuadra100 [530, 140, 100, 150, 20, 30, 20, 5, 5] 1000 = true ∧ repartoCuadra100 [270, 670, 60] 1000 = true :=
  And.intro tec_RP01_suma_100 (And.intro tec_RP02_suma_100 (And.intro tec_RP03_suma_100 (And.intro tec_RP04_suma_100 (And.intro tec_RP05_suma_100 (And.intro tec_RP06_suma_100 (And.intro tec_RP07_suma_100 (And.intro tec_RP08_suma_100 (And.intro tec_RP09_suma_100 (tec_RP10_suma_100)))))))))

end LeyesEc.Tecnica
