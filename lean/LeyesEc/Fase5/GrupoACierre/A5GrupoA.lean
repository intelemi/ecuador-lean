-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.GrupoACierre.Base5C
import LeyesEc.Corpus.C14
import LeyesEc.Corpus.C16
import LeyesEc.Corpus.C19
import LeyesEc.Corpus.C21

/-!
# LeyesEc.Fase5.GrupoACierre.A5GrupoA — 4 leyes sustantivas restantes de A5 + discontinuidad descriptiva `D5C_11`

Cierra el 100 % del Grupo A en el Área A5 (`8` en Fase 4D + `4` en Fase 5C = `12/12`) y
modela con rigor prudencial (abstención `.indeterminadoL4` en 17 y 18, descarte `D5C_11`)
la discontinuidad descriptiva del Sistema C de la Ley Orgánica de Hogares de Protección Social.
-/

namespace LeyesEc.Fase5.GrupoACierre

open LeyesEc

/-- Anclas `.vigente` verificadas en kernel para `ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero`. -/
def anclas5C_a5_01 : List (String × Nat) := [("art-4", 3), ("art-15", 14), ("disposicion-transitoria-tercera", 24), ("disposicion-transitoria-decima-segunda", 33)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-de-hogares-de-proteccion-social`. -/
def anclas5C_a5_02 : List (String × Nat) := [("art-8", 7), ("art-11", 10), ("art-24", 23), ("art-25", 24), ("art-27", 26), ("art-40", 39)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-para-la-accion-voluntaria`. -/
def anclas5C_a5_03 : List (String × Nat) := [("art-9", 8), ("art-17", 16), ("art-20", 19), ("disposicion-transitoria-unica", 35)]
/-- Anclas `.vigente` verificadas en kernel para `ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co`. -/
def anclas5C_a5_04 : List (String × Nat) := [("art-22", 21), ("art-24", 23), ("art-25", 24), ("art-27", 26), ("art-33", 32), ("art-63", 62), ("art-69", 68)]
/-- Total derivado de anclas `.vigente` verificadas en `a5`. -/
def totalAnclas5C_a5 : Nat := anclas5C_a5_01.length + anclas5C_a5_02.length + anclas5C_a5_03.length + anclas5C_a5_04.length
/-- Slugs de las leyes sustantivas del Grupo A cerradas en `a5`. -/
def slugs5C_a5 : List String := ["ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero", "ley-organica-de-hogares-de-proteccion-social", "ley-organica-para-la-accion-voluntaria", "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co"]

/-- Categoría de beneficiario familiar en la Ley de Reparación por Femicidio (arts. 4 y 15). -/
inductive CategoriaFamiliarFemicidio where
  | nucleoDirecto
  | otroFamiliarDependiente (gradoConsanguinidad : Nat)
  | noDependienteFueraNucleo
  deriving DecidableEq, Repr

/-- Femicidio art. 4: exención de tasas notariales, consulares, registro y peritajes para hijas, hijos,
    madres, padres (núcleo directo) y familiares dependientes hasta el 4.º grado de consanguinidad. -/
def femicidioExencionTasasArt4 (fam : CategoriaFamiliarFemicidio) : Eval5C Bool :=
  match fam with
  | .nucleoDirecto => .determinado true
  | .otroFamiliarDependiente g =>
      if g == 0 then .entradaInvalida "El grado de consanguinidad debe ser positivo"
      else .determinado (g ≤ 4)
  | .noDependienteFueraNucleo => .determinado false

/-- Femicidio art. 15: acceso a líneas de crédito preferentes con tasas reducidas para beneficiarios
    del art. 4 y adicionalmente para quienes ejerzan su cuidado. -/
def femicidioCreditoPreferenteArt15 (fam : CategoriaFamiliarFemicidio) (ejerceCuidado : Bool) : Eval5C Bool :=
  if ejerceCuidado then .determinado true
  else femicidioExencionTasasArt4 fam

/-- Femicidio DT 3.ª y 12.ª: recopilación registro ≤ 30 días y reglamento ≤ 90 días. -/
def femicidioPlazosRegistroYReglamento (diasRegistro diasReglamento : Nat) : Eval5C Bool :=
  .determinado (diasRegistro ≤ 30 && diasReglamento ≤ 90)

/-- Establecimientos expresamente descritos en el Título IV (arts. 25 y 27) de Hogares de Protección Social.
    La edad 14 cumple simultáneamente ambos rangos expresos (`10 a 14` y `14 a 16`). -/
inductive EstablecimientoSistemaC where
  | casaDeMenores
  | escuelaDelTrabajo
  | ambosCasaOEscuela14
  deriving DecidableEq, Repr

/-- Hogares de Protección Social art. 24: dominio etario declarado del Sistema C (`10 a 14` y `14 a 18` → `[10, 18]`). -/
def hogaresEnDominioSistemaC (edad : Nat) : Bool :=
  10 ≤ edad && edad ≤ 18

/-- Hogares de Protección Social arts. 25 y 27: unión de los dos rangos etarios expresamente descritos (`[10, 14] ∪ [14, 16]`). -/
def hogaresEnRangoDescritoArts25y27 (edad : Nat) : Bool :=
  (10 ≤ edad && edad ≤ 14) || (14 ≤ edad && edad ≤ 16)

/-- Hogares de Protección Social arts. 24, 25 y 27 (modelo abierto prudencial `D5C_11`):
    - `10..13` → `.casaDeMenores`;
    - `14` → `.ambosCasaOEscuela14` (concurrencia textual arts. 25 y 27);
    - `15..16` → `.escuelaDelTrabajo`;
    - `17..18` → `.indeterminadoL4` (discontinuidad descriptiva: el art. 24 refiere establecimientos «existentes o que se crearen» y el art. 3 deja abierta su creación, sin prohibición cerrada). -/
def hogaresSistemaCEstablecimiento (edad : Nat) : Eval5C EstablecimientoSistemaC :=
  if 10 ≤ edad && edad < 14 then .determinado .casaDeMenores
  else if edad == 14 then .determinado .ambosCasaOEscuela14
  else if 14 < edad && edad ≤ 16 then .determinado .escuelaDelTrabajo
  else if 17 ≤ edad && edad ≤ 18 then
    .indeterminadoL4 "Discontinuidad descriptiva D5C_11: arts. 25/27 cubren [10,16], pero art. 24 ('existentes o que se crearen') y art. 3 no establecen catálogo cerrado"
  else
    .entradaInvalida "Edad fuera del rango etario 10..18 declarado en el art. 24 del Sistema C"

/-- Hogares de Protección Social art. 40: requisitos específicos de Director General (título bachiller/normalista,
    ≥ 10 años en Magisterio primario o especial, cargo de Visitador Escolar/Director de Estudios/Inspector de Educación
    Primaria y Normal, sin conducta inmoral ni enfermedad contagiosa). -/
def hogaresDirectorGeneralRequisitos
    (tituloBachillerONormalista : Bool) (aniosMagisterioPrimarioOEspecial : Nat)
    (cargoVisitadorDirectorOInspectorPrimariaNormal sinConductaInmoral sinEnfermedadContagiosa : Bool) : Eval5C Bool :=
  .determinado (
    tituloBachillerONormalista &&
    aniosMagisterioPrimarioOEspecial ≥ 10 &&
    cargoVisitadorDirectorOInspectorPrimariaNormal &&
    sinConductaInmoral &&
    sinEnfermedadContagiosa
  )

/-- Modalidad de voluntariado adolescente (Acción Voluntaria art. 9). -/
inductive ModalidadVoluntariadoAdol where
  | voluntariado
  | preVoluntariado
  | sinAutorizacion
  deriving DecidableEq, Repr

/-- Acción Voluntaria art. 9: regula el voluntariado de adolescentes (12 a < 18 años conforme CNA art. 4):
    16–17 años voluntariado con capacitación y consentimiento parental escrito; 12–15 años pre-voluntariado
    con consentimiento parental escrito; edades fuera del rango adolescente → `.indeterminadoL4`. -/
def voluntariadoEdadAdolescenteArt9
    (edad : Nat) (consentimientoParentalEscrito capacitacionInduccion : Bool) : Eval5C ModalidadVoluntariadoAdol :=
  if edad < 12 || edad ≥ 18 then
    .indeterminadoL4 "Art. 9 aplica específicamente a adolescentes conforme al Código de la Niñez y Adolescencia (12 a < 18 años)"
  else if !consentimientoParentalEscrito then .determinado .sinAutorizacion
  else if edad ≥ 16 then
    if capacitacionInduccion then .determinado .voluntariado else .determinado .sinAutorizacion
  else .determinado .preVoluntariado

/-- Acción Voluntaria art. 20: permiso laboral remunerado hasta 4 días laborables acumulados/año por capacitación
    con aviso previo al empleador y Talento Humano (≤ 48 h antes); períodos superiores por catástrofe/emergencia
    cuando la entidad lo requiera como imprescindible → `.indeterminadoL4`. -/
def voluntariadoPermisoCapacitacion4d
    (diasUsadosAnio diasSolicitados horasAvisoPrevio : Nat)
    (acreditado emergenciaCatastrofe requeridoImprescindible : Bool) : Eval5C Bool :=
  if !acreditado then .determinado false
  else if diasUsadosAnio + diasSolicitados ≤ 4 then .determinado (horasAvisoPrevio ≤ 48)
  else if emergenciaCatastrofe && requeridoImprescindible then
    .indeterminadoL4 "Art. 20 inc. 2 permite períodos superiores en catástrofe si la entidad lo requiere como imprescindible"
  else .determinado false

/-- Inmunidades Diplomáticas art. 22: techo ex-fábrica USD de automóvil para categorías 2.ª a 7.ª
    (1.ª categoría sin límite; revisión por Acuerdo Interministerial → `.indeterminadoL4`). -/
def inmunidadesTopeVehiculoUsd (categoria : Nat) (revisadoPorAcuerdo : Bool) : Eval5C Nat :=
  if revisadoPorAcuerdo then
    .indeterminadoL4 "Art. 22 inc. final permite revisión de límites mediante Acuerdo Interministerial"
  else
    match categoria with
    | 2 => .determinado 5800
    | 3 => .determinado 5200
    | 4 => .determinado 4600
    | 5 => .determinado 4000
    | 6 => .determinado 3400
    | 7 => .determinado 2800
    | _ => .entradaInvalida "Categoría con techo numérico ex-fábrica en art. 22 es 2..7 (1.ª sin límite)"

/-- Inmunidades Diplomáticas arts. 24 y 25: fracción exacta de derechos aduaneros por venta anticipada,
    exigiendo autorización y causal de traslado o defunción antes de 24 meses (régimen general `1/24` por mes faltante;
    con reciprocidad y legislación equivalente art. 25: `1/12` sobre 12 meses). -/
def inmunidadesFraccionDerechosVenta
    (mesesTranscurridos : Nat)
    (autorizacionVentaAnticipada esTrasladoODefuncion reciprocidadYLegislacionEquivalente : Bool) : Eval5C Q5C :=
  if mesesTranscurridos ≥ 24 then .determinado { num := 0, den := 24 }
  else if !autorizacionVentaAnticipada || !esTrasladoODefuncion then
    .entradaInvalida "Art. 24 autoriza venta anticipada únicamente con autorización en caso de traslado o defunción"
  else if reciprocidadYLegislacionEquivalente then
    if mesesTranscurridos ≥ 12 then .determinado { num := 0, den := 12 }
    else .determinado { num := 12 - mesesTranscurridos, den := 12 }
  else
    .determinado { num := 24 - mesesTranscurridos, den := 24 }

/-- Inmunidades Diplomáticas art. 33 y art. 69: primera instalación ≤ 120 días (ampliación justificada SENAE → `.indeterminadoL4`). -/
def inmunidadesPrimeraInstalacion120d (diasDesdeArribo : Nat) (ampliacionSenaeJustificada : Bool) : Eval5C Bool :=
  if diasDesdeArribo ≤ 120 then .determinado true
  else if ampliacionSenaeJustificada then
    .indeterminadoL4 "Art. 33 faculta al SENAE a ampliar el plazo de 120 días en casos justificados"
  else .determinado false

/-- Certifica en kernel (`decide +kernel`) que las 21 anclas de las 4 leyes de A5 existen en su índice exacto y estado `.vigente`. -/
theorem f5c_a5_anclas_vigentes :
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero» anclas5C_a5_01 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-de-hogares-de-proteccion-social» anclas5C_a5_02 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-para-la-accion-voluntaria» anclas5C_a5_03 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co» anclas5C_a5_04 = true := by
  decide +kernel

/-- Teorema universal descriptivo (`D5C_11`, no certificado como defecto cerrado): para todo `e : Nat`,
    `e` está en el dominio `[10, 18]` del art. 24 pero fuera de los rangos expresamente descritos en arts. 25 y 27
    (`[10, 14] ∪ [14, 16]`) si y solo si `e = 17 ∨ e = 18`. -/
theorem f5c_a5_D5C11_discontinuidad_descriptiva_sistema_c :
    ∀ e : Nat,
      (hogaresEnDominioSistemaC e = true ∧ hogaresEnRangoDescritoArts25y27 e = false) ↔
      (e = 17 ∨ e = 18) := by
  intro e
  unfold hogaresEnDominioSistemaC hogaresEnRangoDescritoArts25y27
  constructor
  · intro ⟨hdom, hfuera⟩
    simp [Bool.and_eq_true] at hdom
    simp [Bool.or_eq_false_iff] at hfuera
    omega
  · intro h1718
    rcases h1718 with rfl | rfl <;> decide

/-- Teorema universal prudencial (`D5C_11`): para `e = 17` y `e = 18`, `hogaresSistemaCEstablecimiento`
    se abstiene explícitamente con `.indeterminadoL4` respetando las cláusulas abiertas de los arts. 24 y 3. -/
theorem f5c_a5_D5C11_abstencion_prudencial_17_18 :
    ∀ e : Nat, (e = 17 ∨ e = 18) →
      hogaresSistemaCEstablecimiento e =
        .indeterminadoL4 "Discontinuidad descriptiva D5C_11: arts. 25/27 cubren [10,16], pero art. 24 ('existentes o que se crearen') y art. 3 no establecen catálogo cerrado" := by
  intro e h
  rcases h with rfl | rfl <;> rfl

/-- Certifica reglas ejecutables de Femicidio, Hogares (arts. 24/25/27/40), Acción Voluntaria e Inmunidades Diplomáticas. -/
theorem f5c_a5_femicidio_hogares_voluntariado_inmunidades :
    femicidioExencionTasasArt4 .nucleoDirecto = .determinado true ∧
    femicidioExencionTasasArt4 (.otroFamiliarDependiente 4) = .determinado true ∧
    femicidioExencionTasasArt4 (.otroFamiliarDependiente 5) = .determinado false ∧
    femicidioCreditoPreferenteArt15 .noDependienteFueraNucleo true = .determinado true ∧
    femicidioPlazosRegistroYReglamento 30 90 = .determinado true ∧
    hogaresSistemaCEstablecimiento 14 = .determinado .ambosCasaOEscuela14 ∧
    hogaresSistemaCEstablecimiento 16 = .determinado .escuelaDelTrabajo ∧
    hogaresDirectorGeneralRequisitos true 10 true true true = .determinado true ∧
    hogaresDirectorGeneralRequisitos true 9 true true true = .determinado false ∧
    voluntariadoEdadAdolescenteArt9 16 true true = .determinado .voluntariado ∧
    voluntariadoEdadAdolescenteArt9 15 true false = .determinado .preVoluntariado ∧
    voluntariadoEdadAdolescenteArt9 11 true false =
      .indeterminadoL4 "Art. 9 aplica específicamente a adolescentes conforme al Código de la Niñez y Adolescencia (12 a < 18 años)" ∧
    voluntariadoPermisoCapacitacion4d 2 2 48 true false false = .determinado true ∧
    voluntariadoPermisoCapacitacion4d 3 2 24 true false false = .determinado false ∧
    voluntariadoPermisoCapacitacion4d 2 4 24 true true true =
      .indeterminadoL4 "Art. 20 inc. 2 permite períodos superiores en catástrofe si la entidad lo requiere como imprescindible" ∧
    inmunidadesTopeVehiculoUsd 2 false = .determinado 5800 ∧
    inmunidadesTopeVehiculoUsd 7 false = .determinado 2800 ∧
    inmunidadesFraccionDerechosVenta 18 true true false = .determinado { num := 6, den := 24 } ∧
    inmunidadesFraccionDerechosVenta 24 false false false = .determinado { num := 0, den := 24 } ∧
    inmunidadesFraccionDerechosVenta 9 true true true = .determinado { num := 3, den := 12 } ∧
    inmunidadesPrimeraInstalacion120d 120 false = .determinado true ∧
    inmunidadesPrimeraInstalacion120d 121 true =
      .indeterminadoL4 "Art. 33 faculta al SENAE a ampliar el plazo de 120 días en casos justificados" := by
  decide +kernel

end LeyesEc.Fase5.GrupoACierre
