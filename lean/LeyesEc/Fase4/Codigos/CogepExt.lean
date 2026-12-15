-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.Codigos.Base4C
import LeyesEc.Corpus.C04

/-!
# LeyesEc.Fase4.Codigos.CogepExt — Profundización ejecutable del COGEP (25 artículos nuevos)

Fidelidad literal al texto vigente (`corpus/articulos/codigo-organico-general-de-procesos.jsonl`):
- Arts. 27–28: recusación (traslado 3d, audiencia 5d, multa mala fe 1 SBU).
- Art. 133: caducidad de providencias preventivas en 15 días.
- Arts. 154–155, 333 num. 2 y 359: reconvención exigiendo conexidad en sumario y prohibida en alimentos y monitorio.
- Arts. 253–254, 258, 260, 270, 272, 278–279, 281: procedencia y términos de recursos horizontales, apelación, casación y hecho.
- Arts. 292, 297, 335, 354 y 306: ventanas de audiencias y acciones contenciosas.
- Arts. 399, 401, 402, 404 y 408: remate judicial con anualidades adelantadas e importe exacto de consignación sobre el
  excedente respecto del crédito (`art. 404 inc. 3`).
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Tipos de procedimiento para reglas de reconvención (COGEP arts. 154, 333 num. 2 y 359). -/
inductive ProcesoReconvencionCOGEP where
  | ordinario
  | sumarioGeneral
  | alimentos
  | ejecutivoConTitulo
  | monitorio
  deriving DecidableEq, Repr

/-- Trámites de recursos extendidos con términos legales en días hábiles (COGEP arts. 258–281). -/
inductive TramiteRecursoExtCOGEP where
  | contestacionApelacionGeneral
  | contestacionApelacionNinez
  | audienciaApelacionGeneral
  | audienciaApelacionNinez
  | calificacionCasacion
  | aclaracionCasacion
  | contestacionCasacion
  | audienciaCasacion
  | remisionRecursoHecho
  deriving DecidableEq, Repr

/-- Acciones contenciosas (COGEP art. 306). -/
inductive AccionContenciosaCOGEP where
  | subjetiva
  | objetivaAnulacion
  | contractual
  | lesividad
  | tributariaDirecta
  | pagoIndebido
  deriving DecidableEq, Repr

/-- Resultado exacto de consignación en remate: base sobre la que aplica y porcentaje (`art. 399` y `art. 404`). -/
structure ConsignacionRemateCOGEP where
  baseCentavos  : Nat
  porcentajePct : Nat
  deriving DecidableEq, Repr

/-- Arts. 27 y 28 COGEP: términos de recusación `(admisionDias, audienciaDias, multaMalaFeSBU)`. -/
def parametrosRecusacionArt27_28COGEP : Nat × Nat × Nat := (3, 5, 1)

/-- Art. 133 COGEP: la providencia preventiva caduca si no se propone demanda en lo principal dentro de 15 días. -/
def providenciaPreventivaCaducaArt133COGEP (diasHabilesSinDemanda : Nat) : Bool :=
  diasHabilesSinDemanda > 15

/-- Arts. 154, 155, 333 num. 2 y 359 COGEP: procedencia de reconvención exigiendo conexidad en procedimiento sumario. -/
def procedeReconvencionArt154_359COGEP (proc : ProcesoReconvencionCOGEP) (esConexa : Bool) : Bool :=
  match proc with
  | .alimentos          => false
  | .monitorio          => false
  | .sumarioGeneral     => esConexa
  | .ordinario          => true
  | .ejecutivoConTitulo => true

/-- Arts. 253 y 254 COGEP: procedencia de aclaración/ampliación (sentencia oscura u omisión) y revocatoria/reforma (auto sustanciación). -/
def procedeRecursoHorizontalArt253_254COGEP (esSentenciaOscuraOIncompleta esAutoSustanciacion : Bool) : Bool :=
  esSentenciaOscuraOIncompleta || esAutoSustanciacion

/-- Arts. 278 y 279 COGEP: procedencia del recurso de hecho (niega apelación/casación, dentro de término, sin negativa legal
    expresa y no promovido por efecto suspensivo frente a concesión no suspensiva). -/
def procedeRecursoHechoArt278_279COGEP
    (niegaApelacionOCasacion enTerminoLegal leyNiegaRecurso soloImpugnaEfectoSuspensivo : Bool) : Bool :=
  niegaApelacionOCasacion && enTerminoLegal && (!leyNiegaRecurso) && (!soloImpugnaEfectoSuspensivo)

/-- Arts. 258, 260, 270, 272 y 281 COGEP: términos legales en días hábiles de trámites recursivos. -/
def terminoRecursoExtDiasCOGEP : TramiteRecursoExtCOGEP → Nat
  | .contestacionApelacionGeneral => 10
  | .contestacionApelacionNinez   => 5
  | .audienciaApelacionGeneral    => 15
  | .audienciaApelacionNinez      => 10
  | .calificacionCasacion         => 15
  | .aclaracionCasacion           => 5
  | .contestacionCasacion         => 30
  | .audienciaCasacion            => 30
  | .remisionRecursoHecho         => 5

/-- Arts. 292, 297, 335 y 354 COGEP: ventanas `(minDias, maxDias)` y topes de audiencias. -/
def ventanaAudienciaPreliminarArt292COGEP : Nat × Nat := (10, 20)
def maxAudienciaJuicioArt297COGEP : Nat := 30
def ventanaAudienciaVoluntariaArt335COGEP : Nat × Nat := (10, 20)
def maxAudienciaEjecutivaArt354COGEP : Nat := 20

/-- Art. 306 COGEP: `(esTerminoDiasHabiles, cantidad)` de cada acción contenciosa. -/
def lapsoAccionContenciosaArt306COGEP : AccionContenciosaCOGEP → (Bool × Nat)
  | .subjetiva         => (true, 90)
  | .objetivaAnulacion => (false, 3)
  | .contractual       => (false, 5)
  | .lesividad         => (true, 90)
  | .tributariaDirecta => (true, 60)
  | .pagoIndebido      => (false, 3)

/-- Arts. 399 y 404 COGEP: base y porcentaje exactos de consignación en remate.
    Si el acreedor/trabajador exento oferta por encima de su crédito cuando `avalúo > crédito`, consigna el 10 %
    únicamente sobre el excedente `oferta - crédito` (`art. 404 inc. 3`), no sobre la oferta total. -/
def consignacionRemateArt399_404COGEP
    (avaluoCentavos creditoCentavos ofertaCentavos : Nat)
    (esPlazo esAcreedorEjecutante esTrabajador hayTerceriaCoadyuvante : Bool) : ConsignacionRemateCOGEP :=
  if esPlazo then
    { baseCentavos := ofertaCentavos, porcentajePct := 15 }
  else
    let exentoSobreCredito := esTrabajador || (esAcreedorEjecutante && (!hayTerceriaCoadyuvante))
    if exentoSobreCredito then
      if avaluoCentavos > creditoCentavos && ofertaCentavos > creditoCentavos then
        { baseCentavos := ofertaCentavos - creditoCentavos, porcentajePct := 10 }
      else
        { baseCentavos := 0, porcentajePct := 0 }
    else
      { baseCentavos := ofertaCentavos, porcentajePct := 10 }

/-- Art. 401 COGEP: validez de postura a plazo (inmuebles `≤ 5 años`, interés legal pagadero por anualidades adelantadas;
    muebles contado salvo acuerdo de ejecutante y ejecutado). -/
def posturaPlazoValidaArt401COGEP
    (esInmueble esPlazo hayAcuerdoPartes ofreceInteresLegal interesesPorAnualidadesAdelantadas : Bool)
    (plazoAnios : Nat) : Bool :=
  if !esPlazo then
    true
  else if esInmueble then
    (plazoAnios ≤ 5) && ofreceInteresLegal && interesesPorAnualidadesAdelantadas
  else
    hayAcuerdoPartes

/-- Arts. 399, 402 y 408 COGEP: hitos temporales de remate `(avisoDias, notifAutoHoras, apelacionCorteDias, segundoPostorDias)`. -/
def hitosTemporalesRemateCOGEP : Nat × Nat × Nat × Nat := (20, 48, 15, 10)

/-- Certifica la celeridad estricta en niñez y adolescencia frente al régimen general de apelación (arts. 258 y 260 COGEP). -/
theorem f4c_cogep_art258_260_celeridad_ninez :
    terminoRecursoExtDiasCOGEP .contestacionApelacionNinez <
      terminoRecursoExtDiasCOGEP .contestacionApelacionGeneral ∧
    terminoRecursoExtDiasCOGEP .audienciaApelacionNinez <
      terminoRecursoExtDiasCOGEP .audienciaApelacionGeneral := by
  decide

/-- Certifica el cálculo exacto del 10 % solo sobre el excedente `oferta - crédito` y la exención del trabajador (art. 404 COGEP). -/
theorem f4c_cogep_art404_consignacion_excedente_y_trabajador :
    consignacionRemateArt399_404COGEP 15000 10000 12000 false true false false = { baseCentavos := 2000, porcentajePct := 10 } ∧
    consignacionRemateArt399_404COGEP 10000 10000 10000 false false true true = { baseCentavos := 0, porcentajePct := 0 } ∧
    consignacionRemateArt399_404COGEP 10000 10000 10000 false true false true = { baseCentavos := 10000, porcentajePct := 10 } := by
  decide

/-- Certifica los requisitos de anualidades adelantadas y tope de 5 años en posturas a plazo (art. 401 COGEP). -/
theorem f4c_cogep_art401_postura_plazo_completa :
    posturaPlazoValidaArt401COGEP true true false true true 5 = true ∧
    posturaPlazoValidaArt401COGEP true true false true false 5 = false ∧
    posturaPlazoValidaArt401COGEP true true false true true 6 = false := by
  decide

/-- Certifica la conexidad obligatoria en reconvención sumaria y las exclusiones en alimentos y monitorio (arts. 154, 333.2 y 359). -/
theorem f4c_cogep_art154_359_reconvencion_conexa :
    procedeReconvencionArt154_359COGEP .alimentos true = false ∧
    procedeReconvencionArt154_359COGEP .monitorio true = false ∧
    procedeReconvencionArt154_359COGEP .sumarioGeneral false = false ∧
    procedeReconvencionArt154_359COGEP .sumarioGeneral true = true := by
  decide

/-- Lista de 25 anclas literales NUEVAS (id, índice real en corpus) verificadas en `codigo-organico-general-de-procesos`. -/
def anclasNuevas_cogep : List (String × Nat) := [
  ("art-27", 27),
  ("art-28", 28),
  ("art-133", 136),
  ("art-154", 157),
  ("art-155", 158),
  ("art-253", 256),
  ("art-254", 257),
  ("art-258", 261),
  ("art-260", 263),
  ("art-270", 273),
  ("art-272", 275),
  ("art-278", 281),
  ("art-279", 282),
  ("art-281", 284),
  ("art-292", 295),
  ("art-297", 300),
  ("art-306", 309),
  ("art-335", 338),
  ("art-354", 357),
  ("art-359", 362),
  ("art-399", 403),
  ("art-401", 405),
  ("art-402", 406),
  ("art-404", 408),
  ("art-408", 412)
]

/-- Anclas previas ya cubiertas en Bloques A1–A6 para `codigo-organico-general-de-procesos` (control de 0 solape). -/
def anclasPreviasA1A6_cogep : List String := ["art-137", "art-245", "art-246", "art-247", "art-248", "art-249", "art-255", "art-257", "art-266", "art-280", "art-291", "art-333", "art-351", "art-356", "art-358", "art-400", "art-407", "art-73", "art-78"]

/-- Certifica en kernel que las 25 anclas nuevas de `codigo-organico-general-de-procesos` existen en sus índices exactos y están en estado `.vigente`. -/
theorem f4c_cogep_anclas_vigentes :
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-organico-general-de-procesos» anclasNuevas_cogep = true := by
  decide +kernel

/-- Certifica en kernel que las 25 anclas nuevas de `codigo-organico-general-de-procesos` son únicas y 100 % disjuntas de las anclas previas A1–A6. -/
theorem f4c_cogep_anclas_disjuntas_a1a6 :
    todosUnicosStr (anclasNuevas_cogep.map Prod.fst) = true ∧
    sinSolapeAnclas (anclasNuevas_cogep.map Prod.fst) anclasPreviasA1A6_cogep = true ∧
    anclasNuevas_cogep.length = 25 := by
  decide +kernel

end LeyesEc.Fase4
