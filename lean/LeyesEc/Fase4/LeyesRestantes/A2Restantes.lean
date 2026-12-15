-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.LeyesRestantes.Base4D
import LeyesEc.Corpus.C10
import LeyesEc.Corpus.C11
import LeyesEc.Corpus.C14
import LeyesEc.Corpus.C18
import LeyesEc.Corpus.C20

/-!
# LeyesEc.Fase4.LeyesRestantes.A2Restantes — 8 leyes sustantivas restantes de A2

Modela reglas operativas verificadas frente a `corpus/articulos/` para 8 leyes laborales y de
seguridad social complementaria sin motor previo en A2.
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj`. -/
def anclas4D_a2_01 : List (String × Nat) := [("art-35", 34), ("art-68", 67), ("art-69", 69)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-del-servicio-exterior`. -/
def anclas4D_a2_02 : List (String × Nat) := [("art-101", 100), ("art-140", 140), ("art-142", 142)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-de-carrera-sanitaria`. -/
def anclas4D_a2_03 : List (String × Nat) := [("art-17", 16), ("art-18", 17), ("art-35", 34)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci`. -/
def anclas4D_a2_04 : List (String × Nat) := [("art-14", 13), ("disposicion-transitoria-primera", 15), ("disposicion-transitoria-segunda", 16)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-de-extension-del-seguro-social-campesino`. -/
def anclas4D_a2_05 : List (String × Nat) := [("art-3", 2), ("art-4", 3), ("art-6", 5)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-para-el-pago-mensual-del-fondo-de-reserva-y-regimen-solidario`. -/
def anclas4D_a2_06 : List (String × Nat) := [("art-2", 1), ("disposicion-transitoria-primera", 5), ("disposicion-transitoria-tercera", 7)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-organica-reformatoria-discriminacion-por-edad-sistema-laboral`. -/
def anclas4D_a2_07 : List (String × Nat) := [("art-2", 1), ("art-3", 2), ("art-11", 10)]
/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador`. -/
def anclas4D_a2_08 : List (String × Nat) := [("art-8", 7), ("art-11", 10), ("art-15", 14)]
/-- Total derivado de anclas de vigencia en `a2`. -/
def totalAnclas4D_a2 : Nat := anclas4D_a2_01.length + anclas4D_a2_02.length + anclas4D_a2_03.length + anclas4D_a2_04.length + anclas4D_a2_05.length + anclas4D_a2_06.length + anclas4D_a2_07.length + anclas4D_a2_08.length
/-- Slugs de las leyes sustantivas cubiertas en `a2`. -/
def slugs4D_a2 : List String := ["ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj", "ley-organica-del-servicio-exterior", "ley-organica-de-carrera-sanitaria", "ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci", "ley-de-extension-del-seguro-social-campesino", "ley-para-el-pago-mensual-del-fondo-de-reserva-y-regimen-solidario", "ley-organica-reformatoria-discriminacion-por-edad-sistema-laboral", "ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador"]

/-- Justicia Laboral art. 69 (art. 234 reformado): porcentaje mínimo mensual de pensión respecto al SBU según años aportados. -/
def justiciaLaboralPensionMinimaPct (aniosAportados : Nat) : Eval4D Nat :=
  if aniosAportados ≤ 10 then .determinado 50
  else if aniosAportados ≤ 20 then .determinado 60
  else if aniosAportados ≤ 30 then .determinado 70
  else if aniosAportados ≤ 35 then .determinado 80
  else if aniosAportados ≤ 39 then .determinado 90
  else .determinado 100

/-- Servicio Exterior art. 101: límite de edad general de 65 años y prórroga discrecional hasta +5 años para Primera Categoría. -/
def servicioExteriorRetiroPorEdad (edad : Nat) (primeraCategoria : Bool) : Eval4D Bool :=
  if edad < 65 then .determinado false
  else if edad ≤ 70 && primeraCategoria then
    .indeterminadoL4 "Prórroga facultativa de hasta 5 años por acuerdo ministerial previo informe de la Junta Consultiva"
  else .determinado true

/-- Carrera Sanitaria arts. 17 y 18: valida jornada ordinaria exacta (8 h diarias, 5 días lun–vie,
    40 h semanales, descanso ≥ 30 min) o jornada especial peligrosa (1..120 h mensuales). -/
def carreraSanitariaJornadaValida
    (esEspecial : Bool) (horasDia diasSemana horasSemana descansoMin horasMes : Nat) : Eval4D Bool :=
  if esEspecial then
    if horasMes == 0 then .entradaInvalida "La jornada especial debe tener duración mensual positiva"
    else .determinado (horasMes ≤ 120)
  else
    .determinado (horasDia == 8 && diasSemana == 5 && horasSemana == 40 && descansoMin ≥ 30)

/-- Trabajador Autónomo DT 1.ª: plazo de 6 meses para que los GAD armonicen su normativa jurídica. -/
def trabajadorAutonomoPlazoGadMeses : Nat := 6

/-- Trabajador Autónomo DT 2.ª: plazo de 12 meses para que el Estado implemente el Programa Nacional de Capacitación y Registro. -/
def trabajadorAutonomoPlazoProgramaEstatalMeses : Nat := 12

/-- Trabajador Autónomo art. 14: sanción al servidor público remitida a la LOSEP según gravedad (L4). -/
def trabajadorAutonomoSancionRemisionLosep : Eval4D String :=
  .indeterminadoL4 "Art. 14 remite la graduación disciplinaria a la LOSEP según gravedad y previo sumario"

/-- Seguro Social Campesino art. 4: años mínimos de aporte exigidos según edad del jefe de familia (escala 65–75+). -/
def seguroCampesinoAportesMinimosVejez (edad : Nat) : Eval4D Nat :=
  if edad < 65 then .entradaInvalida "Edad inferior al mínimo legal de 65 años"
  else if edad ≤ 70 then .determinado 10
  else if edad == 71 then .determinado 9
  else if edad == 72 then .determinado 8
  else if edad == 73 then .determinado 7
  else if edad == 74 then .determinado 6
  else .determinado 5

/-- Seguro Social Campesino art. 6: prorrateo exacto del incremento del 1 % (0,30 % + 0,35 % + 0,35 % = 100 pb). -/
def seguroCampesinoSumaProrrateoPb : Nat := 30 + 35 + 35

/-- Fondo de Reserva y Cesantía art. 2: requisitos legales de cesantía (≥ 24 aportes no simultáneos y ≥ 60 d cesante). -/
def cesantiaRequisitosCumplidos (aportesNoSimultaneos diasCesante : Nat) : Eval4D Bool :=
  .determinado (aportesNoSimultaneos ≥ 24 && diasCesante ≥ 60)

/-- Discriminación por Edad art. 3 (CT art. 42.4): banda diaria de multa [10, 20] USD hasta el cumplimiento. -/
def discriminacionEdadMultaEnBanda (multaDiariaUsd : Nat) : Eval4D Bool :=
  .determinado (multaDiariaUsd ≥ 10 && multaDiariaUsd ≤ 20)

/-- Escalafón Ingenieros Civiles art. 8: incremento del 50 % por investigación condicionado al aval
    obligatorio de una universidad o SENACYT (`none` → `.indeterminadoL4`). -/
def escalafonIngCivilesConInvestigacion
    (sueldoCategoria : Nat) (haceInvestigacion : Bool) (avalUniversidadOSenacyt : Option Bool) : Eval4D Q4D :=
  if sueldoCategoria == 0 then .entradaInvalida "El sueldo de categoría debe ser positivo"
  else if !haceInvestigacion then .determinado { num := sueldoCategoria, den := 1 }
  else match avalUniversidadOSenacyt with
    | some true  => .determinado { num := sueldoCategoria * 3, den := 2 }
    | some false => .determinado { num := sueldoCategoria, den := 1 }
    | none       => .indeterminadoL4 "Art. 8 exige aval de universidad o SENACYT para conceder el incremento del 50 %"

/-- Certifica en kernel (`decide +kernel`) que las 24 anclas de las 8 leyes de `a2` existen en su índice exacto y en estado `.vigente`. -/
theorem f4d_a2_anclas_vigentes :
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj» anclas4D_a2_01 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-del-servicio-exterior» anclas4D_a2_02 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-carrera-sanitaria» anclas4D_a2_03 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci» anclas4D_a2_04 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-de-extension-del-seguro-social-campesino» anclas4D_a2_05 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-para-el-pago-mensual-del-fondo-de-reserva-y-regimen-solidario» anclas4D_a2_06 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-reformatoria-discriminacion-por-edad-sistema-laboral» anclas4D_a2_07 = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador» anclas4D_a2_08 = true := by
  decide +kernel

/-- Certifica la escala estrictamente creciente de pensiones mínimas de Justicia Laboral (art. 69). -/
theorem f4d_a2_justicia_laboral_escala_monotona :
    justiciaLaboralPensionMinimaPct 10 = .determinado 50 ∧
    justiciaLaboralPensionMinimaPct 11 = .determinado 60 ∧
    justiciaLaboralPensionMinimaPct 21 = .determinado 70 ∧
    justiciaLaboralPensionMinimaPct 31 = .determinado 80 ∧
    justiciaLaboralPensionMinimaPct 36 = .determinado 90 ∧
    justiciaLaboralPensionMinimaPct 40 = .determinado 100 := by
  decide +kernel

/-- Certifica la escala de vejez del Seguro Social Campesino (art. 4) y el prorrateo exacto 0,30+0,35+0,35 = 1,00 % (art. 6). -/
theorem f4d_a2_seguro_campesino_exacto :
    seguroCampesinoAportesMinimosVejez 64 = .entradaInvalida "Edad inferior al mínimo legal de 65 años" ∧
    seguroCampesinoAportesMinimosVejez 70 = .determinado 10 ∧
    seguroCampesinoAportesMinimosVejez 71 = .determinado 9 ∧
    seguroCampesinoAportesMinimosVejez 74 = .determinado 6 ∧
    seguroCampesinoAportesMinimosVejez 75 = .determinado 5 ∧
    seguroCampesinoSumaProrrateoPb = 100 := by
  decide +kernel

/-- Certifica Carrera Sanitaria (rechazando jornadas incompletas), Trabajador Autónomo, Cesantía, Servicio Exterior, Discriminación por Edad y Escalafón Ing. Civiles (con aval obligatorio). -/
theorem f4d_a2_sanitaria_autonomo_cesantia_exterior_y_escalafon :
    carreraSanitariaJornadaValida false 8 5 40 30 0 = .determinado true ∧
    carreraSanitariaJornadaValida false 4 5 20 30 0 = .determinado false ∧
    carreraSanitariaJornadaValida true 0 0 0 0 120 = .determinado true ∧
    carreraSanitariaJornadaValida true 0 0 0 0 121 = .determinado false ∧
    trabajadorAutonomoPlazoGadMeses = 6 ∧
    trabajadorAutonomoPlazoProgramaEstatalMeses = 12 ∧
    trabajadorAutonomoSancionRemisionLosep =
      .indeterminadoL4 "Art. 14 remite la graduación disciplinaria a la LOSEP según gravedad y previo sumario" ∧
    cesantiaRequisitosCumplidos 24 60 = .determinado true ∧
    cesantiaRequisitosCumplidos 23 60 = .determinado false ∧
    discriminacionEdadMultaEnBanda 10 = .determinado true ∧
    discriminacionEdadMultaEnBanda 21 = .determinado false ∧
    escalafonIngCivilesConInvestigacion 1000 true (some true) = .determinado { num := 3000, den := 2 } ∧
    escalafonIngCivilesConInvestigacion 1000 true (some false) = .determinado { num := 1000, den := 1 } ∧
    escalafonIngCivilesConInvestigacion 1000 true none =
      .indeterminadoL4 "Art. 8 exige aval de universidad o SENACYT para conceder el incremento del 50 %" ∧
    servicioExteriorRetiroPorEdad 68 true =
      .indeterminadoL4 "Prórroga facultativa de hasta 5 años por acuerdo ministerial previo informe de la Junta Consultiva" := by
  decide +kernel

end LeyesEc.Fase4
