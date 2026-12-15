-- Generado por scripts/generar_lean_reglas.py desde reglas/ (sha256 corpus: 2f1dd56f5159, reglas: 40a518956582). No editar a mano.

import LeyesEc.Reglas.Base

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Reglas.Conflictos
open LeyesEc.Reglas

def a_R01 : Cota :=
  { lo := some 25, hi := none, loEstricto := true, hiEstricto := false, excluye := false, fuente := "codigo-de-la-ninez-y-adolescencia art-159: «Ser mayores de veinticinco años;»" }
def b_R01 : Cota :=
  { lo := some 30, hi := none, loEstricto := true, hiEstricto := false, excluye := false, fuente := "codigo-civil art-316: «que sea mayor de treinta años, y tenga, por los menos, catorce años más que el menor adoptado.»" }
/-- R01 (entre_normas · anios_edad · escala 1): testigo 27 cumple A y no cumple B. -/
theorem conf_R01 : a_R01.cumple 27 ∧ ¬ b_R01.cumple 27 := by
  simp only [← Cota.cumpleB_iff]; decide +kernel

def a_R02 : Cota :=
  { lo := none, hi := some 21, loEstricto := false, hiEstricto := true, excluye := false, fuente := "codigo-civil art-314: «Sólo para los efectos de la adopción se tendrá como menor de edad al que no cumple 21 años.»" }
def b_R02 : Cota :=
  { lo := none, hi := some 18, loEstricto := false, hiEstricto := true, excluye := false, fuente := "codigo-de-la-ninez-y-adolescencia art-157: «Sólo pueden ser adoptadas personas menores de dieciocho años.»" }
/-- R02 (entre_normas · anios_edad · escala 1): testigo 19 cumple A y no cumple B. -/
theorem conf_R02 : a_R02.cumple 19 ∧ ¬ b_R02.cumple 19 := by
  simp only [← Cota.cumpleB_iff]; decide +kernel

def a_R03 : Cota :=
  { lo := none, hi := some 4, loEstricto := false, hiEstricto := false, excluye := false, fuente := "codigo-del-trabajo art-168: «No podrán exceder del diez por ciento del número de trabajadores de la empresa, tendrán una duración máxima de dos años en caso de trabajo artesanal y de seis meses en el trabajo industrial u otro tipo de trabajo, como establece el artículo 90 del Código de la Niñez y Adolescencia, y la remuneración no será inferior al ochenta por ciento de la que corresponda para el tipo de trabajo, arte u»" }
def b_R03 : Cota :=
  { lo := none, hi := some 2, loEstricto := false, hiEstricto := false, excluye := false, fuente := "codigo-del-trabajo art-157: «Contrato de aprendizaje es aquel en virtud del cual una persona se compromete a prestar a otra, por tiempo determinado, el que no podrá exceder de un año, sus servicios personales, percibiendo, a cambio, la enseñanza de un arte, oficio, o cualquier forma de trabajo manual y el salario convenido.»" }
/-- R03 (misma_norma · anios · escala 2): testigo 3/2 cumple A y no cumple B. -/
theorem conf_R03 : a_R03.cumple 3 ∧ ¬ b_R03.cumple 3 := by
  simp only [← Cota.cumpleB_iff]; decide +kernel

def a_R04 : Cota :=
  { lo := none, hi := some 200, loEstricto := false, hiEstricto := true, excluye := true, fuente := "codigo-tributario art-188: «tampoco las que, en el primer señalamiento, ofrezcan menos de las dos terceras partes del avalúo de los bienes a rematarse, o la mitad en el segundo, ni las que fijen plazos mayores de cinco años para el pago del precio.»" }
def b_R04 : Cota :=
  { lo := some 225, hi := some 225, loEstricto := false, hiEstricto := false, excluye := false, fuente := "codigo-tributario art-185: «La base para las posturas será del 75% del avalúo de los bienes a rematarse en el primer señalamiento;»" }
/-- R04 (misma_norma · pct · escala 3): testigo 71 cumple A y no cumple B. -/
theorem conf_R04 : a_R04.cumple 213 ∧ ¬ b_R04.cumple 213 := by
  simp only [← Cota.cumpleB_iff]; decide +kernel

def a_R05 : Cota :=
  { lo := none, hi := some 20, loEstricto := false, hiEstricto := false, excluye := false, fuente := "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion disposicion-transitoria-tercera: «Conclusión del proceso de regionalización.- El plazo máximo para la conformación de regiones será de veinte años.»" }
def b_R05 : Cota :=
  { lo := none, hi := some 8, loEstricto := false, hiEstricto := false, excluye := false, fuente := "constitucion-de-la-republica-del-ecuador disposicion-transitoria-primera: «Esta ley fijará el plazo para la conformación de regiones autónomas, que en ningún caso excederá de ocho años.»" }
/-- R05 (entre_normas · anios · escala 1): testigo 14 cumple A y no cumple B. -/
theorem conf_R05 : a_R05.cumple 14 ∧ ¬ b_R05.cumple 14 := by
  simp only [← Cota.cumpleB_iff]; decide +kernel

def a_R06 : Cota :=
  { lo := some 592, hi := some 11842, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-de-regimen-tributario-interno art-111: «La inobservancia de las leyes, reglamentos, jurisprudencia obligatoria e instrucciones de la administración será sancionada con multa de 23,68 USD a 473,68 USD, y al doble de estas sanciones en caso de reincidencia, que será impuesta por el Director General del Servicio de Rentas Internas.»" }
def b_R06 : Cota :=
  { lo := some 750, hi := some 37500, loEstricto := false, hiEstricto := false, excluye := false, fuente := "codigo-tributario art-103: «La inobservancia de las leyes, reglamentos, jurisprudencia obligatoria e instrucciones escritas de la administración, será sancionada con multa de treinta dólares de los Estados Unidos de América (30 USD) a mil quinientos dólares de los Estados Unidos de América (1.500 USD).»" }
/-- R06 (entre_normas · USD · escala 25): testigo 29 cumple A y no cumple B. -/
theorem conf_R06 : a_R06.cumple 725 ∧ ¬ b_R06.cumple 725 := by
  simp only [← Cota.cumpleB_iff]; decide +kernel

def a_R07 : Cota :=
  { lo := some 100, hi := some 500, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-de-regimen-tributario-interno art-106: «organizaciones del sector financiero popular y solidario, sujetas al control de la Superintendencia de Economía Popular y Solidaria que no cumplan cabal y oportunamente con la entrega de la información requerida por cualquier vía por el Servicio de Rentas Internas, serán sancionadas con una multa de 100 hasta 500 remuneraciones básicas unificadas del trabajador en general por cada requerimiento.»" }
def b_R07 : Cota :=
  { lo := some 250, hi := some 250, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento disposicion-general-primera: «respecto a cuentas financieras de no residentes y sus respectivas investigaciones para la transparencia fiscal internacional, será sancionado con la multa máxima por incumplimientos de entrega de información prevista en el segundo inciso del artículo 106 de la Ley de Régimen Tributario Interno, esto es con 250 remuneraciones básicas unificadas del trabajador en general por cada requerimiento.»" }
/-- R07 (entre_normas · SBU · escala 1): testigo 252 cumple A y no cumple B. -/
theorem conf_R07 : a_R07.cumple 252 ∧ ¬ b_R07.cumple 252 := by
  simp only [← Cota.cumpleB_iff]; decide +kernel

def a_R08 : Cota :=
  { lo := none, hi := some 15, loEstricto := false, hiEstricto := false, excluye := false, fuente := "codigo-del-trabajo art-165: «En toda empresa industrial, manufacturera, fabril o textil, deberá admitirse, por lo menos, el cinco por ciento de aprendices y cuando más el quince por ciento sobre el número total de trabajadores.»" }
def b_R08 : Cota :=
  { lo := none, hi := some 10, loEstricto := false, hiEstricto := false, excluye := false, fuente := "codigo-del-trabajo art-168: «No podrán exceder del diez por ciento del número de trabajadores de la empresa, tendrán una duración máxima de dos años en caso de trabajo artesanal y de seis meses en el trabajo industrial u otro tipo de trabajo, como establece el artículo 90 del Código de la Niñez y Adolescencia, y la remuneración no será inferior al ochenta por ciento de la que corresponda para el tipo de trabajo, arte u»" }
/-- R08 (misma_norma · pct · escala 1): testigo 12 cumple A y no cumple B. -/
theorem conf_R08 : a_R08.cumple 12 ∧ ¬ b_R08.cumple 12 := by
  simp only [← Cota.cumpleB_iff]; decide +kernel

def cs_R09 : List Cota := [
  { lo := some 1, hi := some 1, loEstricto := false, hiEstricto := false, excluye := false, fuente := "codigo-del-trabajo art-42-3: «Cuando mantenga el empleador más de 25 trabajadores deberá mantener el 1% del total de su nómina a trabajadores de más de 40 años de edad, observando los principios de equidad de género y diversidad.»" },
  { lo := some 4, hi := none, loEstricto := false, hiEstricto := false, excluye := false, fuente := "codigo-del-trabajo art-42-3: «Dicha obligación no podrá ser menor del cuatro por ciento de la totalidad de sus trabajadores.»" }
]
/-- R09 (misma_norma · pct · escala 1): ningún valor satisface simultáneamente A y B (Z3 UNSAT). -/
theorem conf_R09 : ¬ ∃ v : Int, ∀ c ∈ cs_R09, c.cumple v :=
  choca_sound cs_R09 (by decide +kernel)

def cs_R10 : List Cota := [
  { lo := some 60, hi := some 60, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-de-seguridad-social-de-la-policia-nacional art-33: «El viudo o la viuda o el o la sobreviviente de la unión de hecho, reconocida legalmente, cuando sea único o única beneficiaria de la pensión de viudedad, percibirá el 60% de la renta que le corresponde al causante.»" },
  { lo := some 75, hi := some 75, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-de-seguridad-social-de-la-policia-nacional art-41: «Cuando al fallecimiento del causante el grupo familiar esté constituido por un derechohabiente, su pensión será igual al setenta y cinco por ciento (75%) de la pensión nominal de retiro o invalidez originada por el causante.»" }
]
/-- R10 (misma_norma · pct · escala 1): ningún valor satisface simultáneamente A y B (Z3 UNSAT). -/
theorem conf_R10 : ¬ ∃ v : Int, ∀ c ∈ cs_R10, c.cumple v :=
  choca_sound cs_R10 (by decide +kernel)

/- ley-organica-de-extincion-de-dominio art-23: «En el desarrollo de esta fase, la o el Fiscal, de oficio podrá solicitar las medidas cautelares determinadas en esta Ley, a la o el juez competente, quien convocará a audiencia en el término de dos días contados a partir de presentada la solicitud, a efectos de resolver sobre la misma.»
   ley-organica-de-extincion-de-dominio art-35: «Una vez recibida la solicitud, la jueza o juez competente dentro del plazo de dos (2) días convocará a audiencia en la cual resolverá sobre la petición de medida cautelar.» -/
/-- R11 (misma_norma): iniciado el día 3, el plazo de 2 días calendario vence el día 5 y el término de 2 días hábiles vence el día 7. -/
theorem conf_R11 : 3 + 2 ≠ venceTermino 20 3 2 := by
  decide +kernel

def a_R12 : Cota :=
  { lo := none, hi := some 15, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-organica-de-participacion-ciudadana art-27: «atendidos estos requisitos, dentro del término de quince días, el Consejo Nacional Electoral resolverá la admisión a trámite de la solicitud presentada procediendo a entregar los formularios para la recolección de firmas.»" }
def b_R12 : Cota :=
  { lo := some 7, hi := some 7, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-organica-de-participacion-ciudadana art-25-innum-1: «El CNE tendrá un término de siete días para admitir o negar la solicitud de revocatoria presentada.»" }
/-- R12 (misma_norma · dias_habiles · escala 1): testigo 11 cumple A y no cumple B. -/
theorem conf_R12 : a_R12.cumple 11 ∧ ¬ b_R12.cumple 11 := by
  simp only [← Cota.cumpleB_iff]; decide +kernel

def a_R13 : Cota :=
  { lo := none, hi := some 40, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas art-194: «Perder, de manera injustificada, material y equipo asignado en dotación o bajo su cargo, siempre que el valor no exceda de un salario básico unificado del trabajador;»" }
def b_R13 : Cota :=
  { lo := some 6, hi := none, loEstricto := true, hiEstricto := false, excluye := false, fuente := "ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas art-195: «Perder, de manera injustificada, material y equipo asignado en dotación o bajo su cargo, siempre que el valor exceda el 15% de un salario básico unificado;»" }
/-- R13 (misma_norma · SBU · escala 40): testigo 23/40 cae en dos calificaciones excluyentes. -/
theorem conf_R13 : a_R13.cumple 23 ∧ b_R13.cumple 23 := by
  simp only [← Cota.cumpleB_iff]; decide +kernel

def cs_R14 : List Cota := [
  { lo := some 4, hi := some 4, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-organica-de-regulacion-contra-la-competencia-desleal art-41: «de las personas a presentar las peticiones de inicio de procedimientos administrativos por actos de competencia desleal agravadas ante la Superintendencia de Competencia Económica o de iniciar las acciones jurisdiccionales ante el juez de lo civil por actos de competencia desleal, prescribe en el plazo de cuatro (4) años contados desde el día en que se produjo el acto de competencia desleal.»" },
  { lo := some 3, hi := some 3, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-organica-de-regulacion-contra-la-competencia-desleal art-73: «y, en cualquier caso, por el transcurso de tres años desde el momento de la realización de la conducta.»" }
]
/-- R14 (misma_norma · anios · escala 1): ningún valor satisface simultáneamente A y B (Z3 UNSAT). -/
theorem conf_R14 : ¬ ∃ v : Int, ∀ c ∈ cs_R14, c.cumple v :=
  choca_sound cs_R14 (by decide +kernel)

def cs_R15 : List Cota := [
  { lo := some 3, hi := some 3, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador art-103: «El Consejo Nacional Electoral organizará el expediente y en el plazo de tres días lo enviará al Tribunal Contencioso Electoral el cual tendrá un plazo máximo de quince días para resolver.»" },
  { lo := none, hi := some 2, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador art-269: «Los órganos administrativos electorales, sin calificar el recurso, deberán remitir al Tribunal Contencioso Electoral el expediente íntegro y original, dentro del plazo máximo de dos días.»" }
]
/-- R15 (misma_norma · dias · escala 1): ningún valor satisface simultáneamente A y B (Z3 UNSAT). -/
theorem conf_R15 : ¬ ∃ v : Int, ∀ c ∈ cs_R15, c.cumple v :=
  choca_sound cs_R15 (by decide +kernel)

/- ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica art-41-3: «De 200.001 a 400.000 USD. 3 SBU;»
   ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica art-41-3: «De 400.001 USD en adelante, 6 USD.» -/
/-- R16 (misma_norma): para todo SBU > 2 USD, la sanción del tramo superior (6 USD) es estrictamente menor que la del tramo inferior (3 SBU). -/
theorem conf_R16 : ∀ sbu : Int, 2 < sbu → 6 < 3 * sbu := by
  intro sbu h; omega

def a_A01 : Cota :=
  { lo := some 2, hi := none, loEstricto := true, hiEstricto := false, excluye := false, fuente := "ley-organica-de-movilidad-humana art-25: «Haber permanecido más de dos años en el exterior y retornar de manera voluntaria o forzada.»" }
def b_A01 : Cota :=
  { lo := some 2, hi := none, loEstricto := false, hiEstricto := false, excluye := false, fuente := "ley-organica-de-movilidad-humana art-38: «La autoridad de movilidad humana otorgará el reconocimiento de persona ecuatoriana retornada a quienes hayan permanecido en el exterior por al menos dos (2) años en forma ininterrumpida, y lo acrediten mediante el certificado de movimiento migratorio o declaración juramentada, según el caso.»" }
/-- A01 (abierto en frontera · anios): las dos reglas discrepan en v = 2. -/
theorem abierto_A01_difiere_en_frontera : ¬ a_A01.cumple 2 ∧ b_A01.cumple 2 := by
  simp only [← Cota.cumpleB_iff]; decide +kernel

/-- A01 (abierto en frontera): para todo valor distinto de v = 2, ambas reglas son equivalentes. -/
theorem abierto_A01_coincide_fuera : ∀ v : Int, v ≠ 2 → (a_A01.cumple v ↔ b_A01.cumple v) := by
  intro v hv; simp [a_A01, b_A01, Cota.cumple, Cota.cumpleBase]; omega

/- ley-organica-de-transporte-terrestre-transito-y-seguridad-vial disposicion-transitoria-cuadragesima-octava: «(Agregada por el Art. 169 de la Ley s/n R.O. 512-5S, 10-VIII-2021).- Dentro del término de ciento ochenta (130) días siguientes a la entrada en vigencia de la presente Ley, la Agencia de Regulación y Control del Transporte Terrestre, Tránsito y Seguridad Vial en coordinación con los Gobiernos Autónomos Descentralizados levantará el registro de los títulos habilitantes, permisos y autorizaciones a» -/
/-- D01 (letras vs. cifras · dias_habiles): cifras (130) ≠ letras (180). -/
theorem disc_D01 : (130 : Int) ≠ 180 := by
  decide +kernel

/- ley-organica-para-la-regulacion-y-control-del-tabaco disposicion-transitoria-tercera: «Los gobiernos seccionales autónomos descentralizados cantonales, expedirán, dentro de los trescientos días (360) subsiguientes a la promulgación de la presente Ley, las ordenanzas correspondientes para la adecuación de la presente Ley.» -/
/-- D02 (letras vs. cifras · dias): cifras (360) ≠ letras (300). -/
theorem disc_D02 : (360 : Int) ≠ 300 := by
  decide +kernel

/-- Tabla T01: ley-de-regimen-tributario-interno art-27-1 (tabla #0). -/
def tramos_T01 : List Tramo := [
  { desde := 0, hasta := some 2000000 },
  { desde := 2000001, hasta := some 30000000 },
  { desde := 30000001, hasta := some 100000000 },
  { desde := 100000001, hasta := some 500000000 },
  { desde := 500000001, hasta := none }
]
theorem tabla_T01_sin_huecos : sinHuecosCentavos tramos_T01 = true := by decide +kernel
theorem tabla_T01_sin_solapes : sinSolapeEstricto tramos_T01 = true := by decide +kernel

/-- Tabla T02: ley-de-regimen-tributario-interno art-27-1 (tabla #1). -/
def tramos_T02 : List Tramo := [
  { desde := 0, hasta := some 30000000 },
  { desde := 30000001, hasta := some 100000000 },
  { desde := 100000001, hasta := some 500000000 },
  { desde := 500000001, hasta := none }
]
theorem tabla_T02_sin_huecos : sinHuecosCentavos tramos_T02 = true := by decide +kernel
theorem tabla_T02_sin_solapes : sinSolapeEstricto tramos_T02 = true := by decide +kernel

/-- Tabla T03: ley-de-regimen-tributario-interno art-39-2-1 (tabla #0). -/
def tramos_T03 : List Tramo := [
  { desde := 0, hasta := some 10000000 },
  { desde := 10000001, hasta := some 100000000 },
  { desde := 100000001, hasta := some 1000000000 },
  { desde := 1000000001, hasta := some 10000000000 },
  { desde := 10000000001, hasta := some 50000000000 },
  { desde := 50000000001, hasta := none }
]
theorem tabla_T03_sin_huecos : sinHuecosCentavos tramos_T03 = true := by decide +kernel
theorem tabla_T03_sin_solapes : sinSolapeEstricto tramos_T03 = true := by decide +kernel

/-- Tabla T04: ley-de-regimen-tributario-interno art-97-6 (tabla #0). -/
def tramos_T04 : List Tramo := [
  { desde := 0, hasta := some 250000 },
  { desde := 250001, hasta := some 500000 },
  { desde := 500001, hasta := some 1000000 },
  { desde := 1000001, hasta := some 1500000 },
  { desde := 1500001, hasta := some 2000000 }
]
theorem tabla_T04_sin_huecos : sinHuecosCentavos tramos_T04 = true := by decide +kernel
theorem tabla_T04_sin_solapes : sinSolapeEstricto tramos_T04 = true := by decide +kernel

/-- Tabla T05: ley-de-regimen-tributario-interno art-97-6 (tabla #1). -/
def tramos_T05 : List Tramo := [
  { desde := 0, hasta := some 250000 },
  { desde := 250001, hasta := some 500000 },
  { desde := 500001, hasta := some 1000000 },
  { desde := 1000001, hasta := some 1500000 },
  { desde := 1500001, hasta := some 2000000 }
]
theorem tabla_T05_sin_huecos : sinHuecosCentavos tramos_T05 = true := by decide +kernel
theorem tabla_T05_sin_solapes : sinSolapeEstricto tramos_T05 = true := by decide +kernel

/-- Tabla T06: ley-de-regimen-tributario-interno art-97-6 (tabla #2). -/
def tramos_T06 : List Tramo := [
  { desde := 2000000, hasta := some 5000000 },
  { desde := 5000000, hasta := some 7500000 },
  { desde := 7500000, hasta := some 10000000 },
  { desde := 10000000, hasta := some 20000000 },
  { desde := 20000000, hasta := some 30000000 }
]
theorem tabla_T06_sin_huecos : sinHuecosCentavos tramos_T06 = true := by decide +kernel
theorem tabla_T06_sin_solapes : sinSolapeEstricto tramos_T06 = true := by decide +kernel
/- Discontinuidad progresiva en frontera 200000.00 USD:
   fila 3: | 100.000 | 200.000 | 1.047,50 | 1,75% |
   fila 4: | 200.000 | 300.000 | 2.797,52 | 2,00% | -/
theorem tabla_T06_discontinuidad_1 : (104750 : Int) + (20000000 - 10000000) * 175 / 10000 ≠ 279752 := by
  decide +kernel

/-- Tabla T07: ley-organica-de-simplificacion-y-progresividad-tributaria art-15 (tabla #0). -/
def tramos_T07 : List Tramo := [
  { desde := 0, hasta := some 2000000 },
  { desde := 2000001, hasta := some 30000000 },
  { desde := 30000001, hasta := some 100000000 },
  { desde := 100000001, hasta := some 500000000 },
  { desde := 500000001, hasta := none }
]
theorem tabla_T07_sin_huecos : sinHuecosCentavos tramos_T07 = true := by decide +kernel
theorem tabla_T07_sin_solapes : sinSolapeEstricto tramos_T07 = true := by decide +kernel

/-- Tabla T08: ley-organica-de-simplificacion-y-progresividad-tributaria art-15 (tabla #1). -/
def tramos_T08 : List Tramo := [
  { desde := 0, hasta := some 30000000 },
  { desde := 30000001, hasta := some 100000000 },
  { desde := 100000001, hasta := some 500000000 },
  { desde := 500000001, hasta := none }
]
theorem tabla_T08_sin_huecos : sinHuecosCentavos tramos_T08 = true := by decide +kernel
theorem tabla_T08_sin_solapes : sinSolapeEstricto tramos_T08 = true := by decide +kernel

/-- Tabla T09: ley-organica-de-simplificacion-y-progresividad-tributaria art-56 (tabla #0). -/
def tramos_T09 : List Tramo := [
  { desde := 100000000, hasta := some 500000000 },
  { desde := 500000001, hasta := some 1000000000 },
  { desde := 1000000001, hasta := none }
]
theorem tabla_T09_sin_huecos : sinHuecosCentavos tramos_T09 = true := by decide +kernel
theorem tabla_T09_sin_solapes : sinSolapeEstricto tramos_T09 = true := by decide +kernel

def resumenConflictos : ResumenConflictos := {
  paresReales := 16,
  letrasCifras := 2,
  rangosInvertidos := 0,
  tablasDiscontinuidades := 1,
  totalReales := 19,
  abiertosFrontera := 1,
  tablasAuditadas := 9,
  tablasSinHuecosNiSolapes := 9
}

theorem conflictos_balance_reales :
    resumenConflictos.paresReales + resumenConflictos.letrasCifras +
    resumenConflictos.rangosInvertidos + resumenConflictos.tablasDiscontinuidades =
    resumenConflictos.totalReales := by
  decide +kernel

end LeyesEc.Reglas.Conflictos
