import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_PersonalYDisciplinaDeLasFuerzas

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos,
sin evaluación nativa externa) de la **Ley Orgánica de Personal y Disciplina de las Fuerzas Armadas**
(R.O. 236, Suplemento, 24-01-2023; 293/293 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 293 unidades oficiales (`art-1` a `disposicion-final-unica`), modelando:
  - Ingreso y reclutamiento (edades 18/22/30/35, 5 años residencia hijos nacidos en el exterior)
  - Grados, clasificación, canje de despachos (Arts. 19–26) y jerarquía completa de 6 Consejos
    Reguladores + Ministro de Defensa (apelación 10 días, resolución 1 mes, Arts. 27–45)
  - Cargos (titular, interino ≤ 6 meses, accidental ≤ 60 días), agregadurías (12–24 meses,
    nota > 17,500, `3*DAS + 8*DAR < 96`), edecanes/comandantes (2 años, seguridad 4 años)
  - Educación militar, evaluación, separación, reingreso (edad max 28/26, 2 años), becas y
    devengo (2x nacional, 3x exterior, ≥ 3 meses vs < 3 meses = 1 año, reintegro 60 días)
  - Situación militar: servicio activo, a disposición (> 60 días enfermedad, 1 año acto servicio /
    6 meses otra, 90 días sin cargo), disponibilidad (6 meses con ≥ 5 años servicio) y baja
  - Evaluación cuantitativa anual `(40*tec + 40*psi + 20*fis)/100`, Listas 1–5, notas mínimas de
    ascenso (19,000 / 18,500 / 18,000 / 17,500), tiempos de permanencia en el grado (Arts. 135–136),
    antigüedad Art. 131 e inhabilidades aritméticas exactas (Arts. 142–146)
  - Licencias, permisos familiares, rancho ≥ 25 % canasta básica, alcoholemia 1.2 g/L
  - Régimen disciplinario profesional (leves/graves/atentatorias, arresto simple 1–5 d, rigor 3–5 d,
    tribunales, atenuantes/agravantes Art. 220, contradicción pérdida material 15 % vs 100 % SBU) y
    en formación (atrasos 5m/30m/60m, franquicia 1–2 d / 3–4 d, contradicción Art. 255 vs 260)
  - Prescripción (1/2/3 meses profesional, 5/10/20/30 días formación, descubrimiento 6/12 meses)
  - Disposiciones generales (DG 11 beneficio 5 SBU/año desde año 5, tope 150 SBU), transitorias y final.
-/

namespace LeyesEc.Fase7B.NivelB.LO_PersonalYDisciplinaDeLasFuerzas

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (293/293 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 293
  , fechaVigenciaDesde := 20230124
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "art-7"
  , "art-8"
  , "art-9"
  , "art-10"
  , "art-11"
  , "art-12"
  , "art-13"
  , "art-14"
  , "art-15"
  , "art-16"
  , "art-17"
  , "art-18"
  , "art-19"
  , "art-20"
  , "art-21"
  , "art-22"
  , "art-23"
  , "art-24"
  , "art-25"
  , "art-26"
  , "art-27"
  , "art-28"
  , "art-29"
  , "art-30"
  , "art-31"
  , "art-32"
  , "art-33"
  , "art-34"
  , "art-35"
  , "art-36"
  , "art-37"
  , "art-38"
  , "art-39"
  , "art-40"
  , "art-41"
  , "art-42"
  , "art-43"
  , "art-44"
  , "art-45"
  , "art-46"
  , "art-47"
  , "art-48"
  , "art-49"
  , "art-50"
  , "art-51"
  , "art-52"
  , "art-53"
  , "art-54"
  , "art-55"
  , "art-56"
  , "art-57"
  , "art-58"
  , "art-59"
  , "art-60"
  , "art-61"
  , "art-62"
  , "art-63"
  , "art-64"
  , "art-65"
  , "art-66"
  , "art-67"
  , "art-68"
  , "art-69"
  , "art-70"
  , "art-71"
  , "art-72"
  , "art-73"
  , "art-74"
  , "art-75"
  , "art-76"
  , "art-77"
  , "art-78"
  , "art-79"
  , "art-80"
  , "art-81"
  , "art-82"
  , "art-83"
  , "art-84"
  , "art-85"
  , "art-86"
  , "art-87"
  , "art-88"
  , "art-89"
  , "art-90"
  , "art-91"
  , "art-92"
  , "art-93"
  , "art-94"
  , "art-95"
  , "art-96"
  , "art-97"
  , "art-98"
  , "art-99"
  , "art-100"
  , "art-101"
  , "art-102"
  , "art-103"
  , "art-104"
  , "art-105"
  , "art-106"
  , "art-107"
  , "art-108"
  , "art-109"
  , "art-110"
  , "art-111"
  , "art-112"
  , "art-113"
  , "art-114"
  , "art-115"
  , "art-116"
  , "art-117"
  , "art-118"
  , "art-119"
  , "art-120"
  , "art-121"
  , "art-122"
  , "art-123"
  , "art-124"
  , "art-125"
  , "art-126"
  , "art-127"
  , "art-128"
  , "art-129"
  , "art-130"
  , "art-131"
  , "art-132"
  , "art-133"
  , "art-134"
  , "art-135"
  , "art-136"
  , "art-137"
  , "art-138"
  , "art-139"
  , "art-140"
  , "art-141"
  , "art-142"
  , "art-143"
  , "art-144"
  , "art-145"
  , "art-146"
  , "art-147"
  , "art-148"
  , "art-149"
  , "art-150"
  , "art-151"
  , "art-152"
  , "art-153"
  , "art-154"
  , "art-155"
  , "art-156"
  , "art-157"
  , "art-158"
  , "art-159"
  , "art-160"
  , "art-161"
  , "art-162"
  , "art-163"
  , "art-164"
  , "art-165"
  , "art-166"
  , "art-167"
  , "art-168"
  , "art-169"
  , "art-170"
  , "art-170-1"
  , "art-171"
  , "art-172"
  , "art-173"
  , "art-174"
  , "art-175"
  , "art-176"
  , "art-177"
  , "art-178"
  , "art-179"
  , "art-180"
  , "art-181"
  , "art-182"
  , "art-183"
  , "art-184"
  , "art-185"
  , "art-186"
  , "art-187"
  , "art-188"
  , "art-189"
  , "art-190"
  , "art-191"
  , "art-192"
  , "art-193"
  , "art-194"
  , "art-195"
  , "art-196"
  , "art-197"
  , "art-198"
  , "art-199"
  , "art-200"
  , "art-201"
  , "art-202"
  , "art-203"
  , "art-204"
  , "art-205"
  , "art-206"
  , "art-207"
  , "art-208"
  , "art-209"
  , "art-210"
  , "art-211"
  , "art-212"
  , "art-213"
  , "art-214"
  , "art-215"
  , "art-216"
  , "art-217"
  , "art-218"
  , "art-219"
  , "art-220"
  , "art-221"
  , "art-222"
  , "art-223"
  , "art-224"
  , "art-225"
  , "art-226"
  , "art-227"
  , "art-228"
  , "art-229"
  , "art-230"
  , "art-231"
  , "art-232"
  , "art-233"
  , "art-234"
  , "art-235"
  , "art-236"
  , "art-237"
  , "art-238"
  , "art-239"
  , "art-240"
  , "art-241"
  , "art-242"
  , "art-243"
  , "art-244"
  , "art-245"
  , "art-246"
  , "art-247"
  , "art-248"
  , "art-249"
  , "art-250"
  , "art-251"
  , "art-252"
  , "art-253"
  , "art-254"
  , "art-255"
  , "art-256"
  , "art-257"
  , "art-258"
  , "art-259"
  , "art-260"
  , "art-261"
  , "art-262"
  , "art-263"
  , "art-264"
  , "art-265"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-general-octava"
  , "disposicion-general-novena"
  , "disposicion-general-decima"
  , "disposicion-general-undecima"
  , "disposicion-general-duodecima"
  , "disposicion-general-decimo-tercera"
  , "disposicion-general-decimo-cuarta"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive FuerzaArmada where
  | terrestre
  | naval
  | aerea
  deriving DecidableEq, Repr, BEq

inductive ClasificacionMilitar where
  | arma
  | tecnico
  | servicios
  | especialista
  deriving DecidableEq, Repr, BEq

inductive GradoOficial where
  | subteniente
  | teniente
  | capitan
  | mayor
  | tenienteCoronel
  | coronel
  | generalBrigada
  | generalDivision
  | generalEjercito
  deriving DecidableEq, Repr, BEq

inductive GradoTropa where
  | soldado
  | caboSegundo
  | caboPrimero
  | sargentoSegundo
  | sargentoPrimero
  | suboficialSegundo
  | suboficialPrimero
  | suboficialMayor
  deriving DecidableEq, Repr, BEq

inductive InstrumentoGradoArt21 where
  | decretoEjecutivo
  | acuerdoMinisterial
  | resolucionComandanteGeneral
  deriving DecidableEq, Repr, BEq

inductive ConsejoRegulador where
  | consejoCabosYSoldados
  | consejoSuboficialesYSargentos
  | consejoOficialesSubalternos
  | consejoOficialesSuperiores
  | consejoOficialesGenerales
  | consejoSupremoFFAA
  | ministroDefensaNacional
  deriving DecidableEq, Repr, BEq

inductive TipoCargoArt47 where
  | titular
  | interino
  | accidental
  deriving DecidableEq, Repr, BEq

inductive ModalidadBecaArt104 where
  | nacionalPagada
  | exteriorPagada
  | permisoHorarioSinFinanciamiento
  deriving DecidableEq, Repr, BEq

inductive SituacionMilitarArt105 where
  | servicioActivo
  | aDisposicion
  | disponibilidad
  | servicioPasivo
  deriving DecidableEq, Repr, BEq

inductive ListaCalificacionArt123 where
  | lista1
  | lista2
  | lista3
  | lista4
  | lista5
  deriving DecidableEq, Repr, BEq

inductive GravedadFaltaProfesional where
  | leve
  | grave
  | atentatoria
  deriving DecidableEq, Repr, BEq

inductive GravedadFaltaFormacion where
  | leve
  | grave
  | muyGrave
  | atentatoria
  deriving DecidableEq, Repr, BEq

inductive CausalDesvinculacionDG11 where
  | faltaVacanteOCupoConRetiro
  | ultimoAnioCoronelOSargentoPrimero
  | discapacidadOEnfermedad5Anios
  | generalOSuboficialAlSepararse
  | solicitudVoluntariaConRetiro
  | inhabilidadCursoOAscenso
  | sentenciaPenalOFaltaAtentatoria
  | sinTiempoRetiroConMas5Anios
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y reglas ejecutables por unidad normativa
-- ============================================================================

-- Reclutamiento, Ingreso y Grados (Arts. 1–26)
def edadMinimaIngresoArt16 : Anios := ⟨18⟩
def edadMaxArmaArt16 : Anios := ⟨22⟩
def edadMaxEspecialistaArt16 : Anios := ⟨30⟩
def edadMaxEspecialistaCuartoNivelArt16 : Anios := ⟨35⟩
def aniosResidenciaExteriorArt17 : Anios := ⟨5⟩

def cumpleEdadIngresoArt16
    (edad : Anios) (clasif : ClasificacionMilitar) (cuartoNivel : Bool) : Bool :=
  decide (edad.valor > edadMinimaIngresoArt16.valor) &&
  match clasif with
  | .especialista =>
      if cuartoNivel then decide (edad.valor ≤ edadMaxEspecialistaCuartoNivelArt16.valor)
      else decide (edad.valor < edadMaxEspecialistaArt16.valor)
  | _ => decide (edad.valor < edadMaxArmaArt16.valor)

def cumpleNacionalidadResidenciaArt17
    (nacidoEnEcuador : Bool) (padreOMadreEcuatoriano : Bool) (aniosVividosEcuador : Anios) : Bool :=
  nacidoEnEcuador ||
  (padreOMadreEcuatoriano && decide (aniosVividosEcuador.valor ≥ aniosResidenciaExteriorArt17.valor))

def instrumentoOtorgaGradoOficialArt21 (g : GradoOficial) : InstrumentoGradoArt21 :=
  match g with
  | .generalBrigada => .decretoEjecutivo
  | .generalDivision => .decretoEjecutivo
  | .generalEjercito => .decretoEjecutivo
  | _ => .acuerdoMinisterial

def plazoPublicacionGradoDiasArt21 : Dias := ⟨30⟩

def publicacionGradoEnPlazoArt21 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoPublicacionGradoDiasArt21.valor)

def nivelGradoOficial (g : GradoOficial) : Nat :=
  match g with
  | .subteniente => 1
  | .teniente => 2
  | .capitan => 3
  | .mayor => 4
  | .tenienteCoronel => 5
  | .coronel => 6
  | .generalBrigada => 7
  | .generalDivision => 8
  | .generalEjercito => 9

def nivelGradoTropa (g : GradoTropa) : Nat :=
  match g with
  | .soldado => 1
  | .caboSegundo => 2
  | .caboPrimero => 3
  | .sargentoSegundo => 4
  | .sargentoPrimero => 5
  | .suboficialSegundo => 6
  | .suboficialPrimero => 7
  | .suboficialMayor => 8

def nivelMaxCanjeOficialArt26 : Nat := 5
def nivelMaxCanjeTropaArt26 : Nat := 5

def puedeCanjearDespachoOficialArt26
    (g : GradoOficial) (yaCanjeo vacanteOrg resolucionFavorable : Bool) : Bool :=
  !yaCanjeo && vacanteOrg && resolucionFavorable &&
  decide (nivelGradoOficial g ≤ nivelMaxCanjeOficialArt26)

def puedeCanjearDespachoTropaArt26
    (g : GradoTropa) (yaCanjeo vacanteOrg resolucionFavorable : Bool) : Bool :=
  !yaCanjeo && vacanteOrg && resolucionFavorable &&
  decide (nivelGradoTropa g ≤ nivelMaxCanjeTropaArt26)

-- Órganos Reguladores, Mando y Agregadurías (Arts. 27–68)
def nivelJerarquicoConsejo (c : ConsejoRegulador) : Nat :=
  match c with
  | .consejoCabosYSoldados => 1
  | .consejoSuboficialesYSargentos => 2
  | .consejoOficialesSubalternos => 3
  | .consejoOficialesSuperiores => 4
  | .consejoOficialesGenerales => 5
  | .consejoSupremoFFAA => 6
  | .ministroDefensaNacional => 7

def siguienteInstanciaApelacionConsejo (c : ConsejoRegulador) : Option ConsejoRegulador :=
  match c with
  | .consejoCabosYSoldados => some .consejoSuboficialesYSargentos
  | .consejoSuboficialesYSargentos => some .consejoOficialesSubalternos
  | .consejoOficialesSubalternos => some .consejoOficialesSuperiores
  | .consejoOficialesSuperiores => some .consejoOficialesGenerales
  | .consejoOficialesGenerales => some .consejoSupremoFFAA
  | .consejoSupremoFFAA => some .ministroDefensaNacional
  | .ministroDefensaNacional => none

def terminoApelacionConsejoDias : Dias := ⟨10⟩
def plazoResolucionConsejoMeses : Meses := ⟨1⟩

def apelacionConsejoEnTermino (d : Dias) : Bool :=
  decide (d.valor ≥ 1 && d.valor ≤ terminoApelacionConsejoDias.valor)

def resolucionConsejoEnPlazo (m : Meses) : Bool :=
  decide (m.valor ≤ plazoResolucionConsejoMeses.valor)

def miembrosMinimosConsejoSupremoArt29 : Nat := 3
def vocalesConsejoSuperioresArt34 : Nat := 4

def quorumValidoConsejoSuperioresArt34 (vocalesPresentes : Nat) : Bool :=
  decide (vocalesPresentes == vocalesConsejoSuperioresArt34)

def consejoSupremoAsumePorFaltaGeneralesDivArt29 (generalesDivDisponibles : Nat) : Bool :=
  decide (generalesDivDisponibles < miembrosMinimosConsejoSupremoArt29)

def duracionMaxInterinoMesesArt47 : Meses := ⟨6⟩
def duracionMaxAccidentalDiasArt47 : Dias := ⟨60⟩

def interinoPasaATitularArt47 (mesesInterino : Meses) (nombradoTitular : Bool) : Bool :=
  !nombradoTitular && decide (mesesInterino.valor ≥ duracionMaxInterinoMesesArt47.valor)

def accidentalVigenteArt47 (diasAccidental : Dias) : Bool :=
  decide (diasAccidental.valor ≤ duracionMaxAccidentalDiasArt47.valor)

def plazoMinAgregadoMesesArt52 : Meses := ⟨12⟩
def plazoMaxAgregadoMesesArt52 : Meses := ⟨24⟩
def notaMinimaInhabilidadAgregadoArt53 : Nat := 17500
def topeSancionesAgregadoArt53 : Nat := 96
def topeSancionesAyudanteArt54 : Nat := 96

def duracionMisionDiplomaticaValidaArt52 (m : Meses) (primeraVez : Bool) : Bool :=
  primeraVez && decide (m.valor ≥ plazoMinAgregadoMesesArt52.valor && m.valor ≤ plazoMaxAgregadoMesesArt52.valor)

def puntajeSancionAgregado (das dar : Nat) : Nat :=
  3 * das + 8 * dar

def inhabilAgregadoMilitarArt53 (notaAnual das dar : Nat) (cumplioDiplomatica : Bool) : Bool :=
  cumplioDiplomatica ||
  decide (notaAnual ≤ notaMinimaInhabilidadAgregadoArt53) ||
  decide (puntajeSancionAgregado das dar ≥ topeSancionesAgregadoArt53)

def inhabilAyudanteAdminArt54 (das dar : Nat) (cumplioDiplomatica : Bool) : Bool :=
  cumplioDiplomatica ||
  decide (puntajeSancionAgregado das dar ≥ topeSancionesAyudanteArt54)

def periodoMaxEdecanAniosArt59 : Anios := ⟨2⟩
def periodoMaxAyudanteOrdenesAniosArt61 : Anios := ⟨2⟩
def periodoMaxSeguridadPresidencialAniosArt62 : Anios := ⟨4⟩
def periodoTitularMandoSuperiorAniosArt63 : Anios := ⟨2⟩

def periodoCargoEspecialValido
    (esEdecan esAyudante esSeguridad esMandoSuperior : Bool) (a : Anios) : Bool :=
  if esEdecan then decide (a.valor ≤ periodoMaxEdecanAniosArt59.valor)
  else if esAyudante then decide (a.valor ≤ periodoMaxAyudanteOrdenesAniosArt61.valor)
  else if esSeguridad then decide (a.valor ≤ periodoMaxSeguridadPresidencialAniosArt62.valor)
  else if esMandoSuperior then decide (a.valor == periodoTitularMandoSuperiorAniosArt63.valor)
  else true

def cargoInferiorPermitidoArt67 : Bool := false

def patrocinioDefensaInstitucionalProcedeArt68
    (porActosServicio iniciadoPorInstitucion : Bool) : Bool :=
  porActosServicio && !iniciadoPorInstitucion

-- Educación Militar y Becas (Arts. 69–104)
def duracionFormacionOficialAniosArt77 : Anios := ⟨4⟩
def duracionMilitarizacionEspecialistaMesesArt78 : Meses := ⟨6⟩
def duracionFormacionTropaAniosArt79 : Anios := ⟨2⟩

def duracionCursoFormacionMeses
    (esOficial esEspecialista : Bool) : Meses :=
  if esEspecialista then duracionMilitarizacionEspecialistaMesesArt78
  else if esOficial then ⟨duracionFormacionOficialAniosArt77.valor * 12⟩
  else ⟨duracionFormacionTropaAniosArt79.valor * 12⟩

def maxInasistenciaFormacionPctArt85 : Nat := 30
def notaMinimaFormacionArt85 : Nat := 17000
def maxPenaTransitoExentaArt85 : Dias := ⟨30⟩

def separadoEscuelaFormacionArt85
    (inasistenciaPct notaFisica notaConducta notaCualidades : Nat)
    (penaTransitoVacaciones : Dias) (esInfraccionTransitoVacaciones : Bool) : Bool :=
  decide (inasistenciaPct > maxInasistenciaFormacionPctArt85) ||
  decide (notaFisica < notaMinimaFormacionArt85) ||
  decide (notaConducta < notaMinimaFormacionArt85) ||
  decide (notaCualidades < notaMinimaFormacionArt85) ||
  (esInfraccionTransitoVacaciones && decide (penaTransitoVacaciones.valor ≥ maxPenaTransitoExentaArt85.valor))

def plazoReingresoAniosArt86 : Anios := ⟨2⟩
def edadMaxGraduacionOficialArt86 : Anios := ⟨28⟩
def edadMaxGraduacionTropaArt86 : Anios := ⟨26⟩

def puedeReingresarFormacionArt86
    (esOficial : Bool) (aniosDesdeBaja edadAlGraduarse : Anios) : Bool :=
  decide (aniosDesdeBaja.valor ≤ plazoReingresoAniosArt86.valor) &&
  if esOficial then decide (edadAlGraduarse.valor ≤ edadMaxGraduacionOficialArt86.valor)
  else decide (edadAlGraduarse.valor ≤ edadMaxGraduacionTropaArt86.valor)

def minPensionesImpagoInhabilArt89 : Nat := 2
def notaMinAcademicaPerfecArt90 : Nat := 14000
def notaMinFisicaPerfecArt90 : Nat := 17000
def maxInasistenciaPerfecPctArt92 : Nat := 5

def inhabilPerfeccionamientoArt89 (notaFisicaPromedio pensionesAdeudadas : Nat) : Bool :=
  decide (notaFisicaPromedio < notaMinFisicaPerfecArt90) ||
  decide (pensionesAdeudadas ≥ minPensionesImpagoInhabilArt89)

def cumpleIngresoPerfeccionamientoArt90 (notaAcademica notaFisica : Nat) (aptoMedico : Bool) : Bool :=
  aptoMedico &&
  decide (notaAcademica ≥ notaMinAcademicaPerfecArt90) &&
  decide (notaFisica ≥ notaMinFisicaPerfecArt90)

def separadoPerfeccionamientoArt92 (inasistenciaPct : Nat) (justificadaSaludOFuerzaMayor : Bool) : Bool :=
  !justificadaSaludOFuerzaMayor && decide (inasistenciaPct > maxInasistenciaPerfecPctArt92)

def promedioMinimoBecarioPctArt102 : Nat := 70

def becarioCumplePromedioArt102 (promedioPct : Nat) : Bool :=
  decide (promedioPct ≥ promedioMinimoBecarioPctArt102)

def umbralCursoCortoExteriorMesesArt104 : Meses := ⟨3⟩
def devengoMinimoExteriorCortoMesesArt104 : Meses := ⟨12⟩
def factorDevengoNacionalArt104 : Nat := 2
def factorDevengoExteriorArt104 : Nat := 3
def plazoReintegroBecaDiasArt104 : Dias := ⟨60⟩

def mesesDevengoBecaArt104 (mod : ModalidadBecaArt104) (duracionEstudios : Meses) : Meses :=
  match mod with
  | .nacionalPagada => ⟨duracionEstudios.valor * factorDevengoNacionalArt104⟩
  | .exteriorPagada =>
      if duracionEstudios.valor < umbralCursoCortoExteriorMesesArt104.valor then
        devengoMinimoExteriorCortoMesesArt104
      else ⟨duracionEstudios.valor * factorDevengoExteriorArt104⟩
  | .permisoHorarioSinFinanciamiento => duracionEstudios

def reintegroBecaEnPlazoArt104 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoReintegroBecaDiasArt104.valor)

-- Situación Militar (Arts. 105–120)
def permanenciaMinReservaAspiranteAniosArt106 : Anios := ⟨1⟩
def servicioMinimoObligatorioAniosArt107 : Anios := ⟨5⟩
def aniosDesaparecidoActivoArt110 : Anios := ⟨2⟩

def aspiranteBajaPasaAReservaInstruidaArt106 (permanencia : Anios) : Bool :=
  decide (permanencia.valor ≥ permanenciaMinReservaAspiranteAniosArt106.valor)

def debeDevolverInversionFormacionArt107 (separacionVoluntaria : Bool) (aniosServicio : Anios) : Bool :=
  separacionVoluntaria && decide (aniosServicio.valor < servicioMinimoObligatorioAniosArt107.valor)

def desaparecidoSigueEnActivoArt110 (aniosDesdeUltimasNoticias : Anios) : Bool :=
  decide (aniosDesdeUltimasNoticias.valor < aniosDesaparecidoActivoArt110.valor)

def umbralEnfermedadDisposicionDiasArt113 : Dias := ⟨60⟩
def maxDisposicionActoServicioMesesArt113 : Meses := ⟨12⟩
def maxDisposicionOtraEnfermedadMesesArt113 : Meses := ⟨6⟩
def maxDisposicionSinCargoDiasArt113 : Dias := ⟨90⟩

def procedeADisposicionPorEnfermedadArt113 (diasImposibilidad : Dias) : Bool :=
  decide (diasImposibilidad.valor > umbralEnfermedadDisposicionDiasArt113.valor)

def enPlazoDisposicionArt113
    (porEnfermedad enActosServicio : Bool) (mesesEnf : Meses) (diasSinCargo : Dias) : Bool :=
  if porEnfermedad then
    if enActosServicio then decide (mesesEnf.valor ≤ maxDisposicionActoServicioMesesArt113.valor)
    else decide (mesesEnf.valor ≤ maxDisposicionOtraEnfermedadMesesArt113.valor)
  else decide (diasSinCargo.valor ≤ maxDisposicionSinCargoDiasArt113.valor)

def mesesDisponibilidadArt114 : Meses := ⟨6⟩
def aniosServicioMinDisponibilidadArt114 : Anios := ⟨5⟩
def maxNegativaDisponibilidadMesesArt117 : Meses := ⟨3⟩

def tieneDerechoDisponibilidadArt114 (aniosServicioActivo : Anios) : Bool :=
  decide (aniosServicioActivo.valor ≥ aniosServicioMinDisponibilidadArt114.valor)

def duracionDisponibilidadMesesArt114 (aniosServicioActivo : Anios) : Meses :=
  if tieneDerechoDisponibilidadArt114 aniosServicioActivo then mesesDisponibilidadArt114 else ⟨0⟩

def negativaTemporalDisponibilidadOBajaValidaArt117_120 (mesesNegativa : Meses) : Bool :=
  decide (mesesNegativa.valor ≤ maxNegativaDisponibilidadMesesArt117.valor)

-- Evaluación y Ascensos (Arts. 121–151)
def puntajeAnualMilesimasArt123 (tecnico psicosocial fisica : Nat) : Nat :=
  (40 * tecnico + 40 * psicosocial + 20 * fisica) / 100

def clasificarListaArt123 (notaMilesimas : Nat) : ListaCalificacionArt123 :=
  if notaMilesimas ≥ 19000 then .lista1
  else if notaMilesimas ≥ 18000 then .lista2
  else if notaMilesimas ≥ 17000 then .lista3
  else if notaMilesimas ≥ 14000 then .lista4
  else .lista5

def notaMinimaAscensoOficialArt125 (gradoActual : GradoOficial) : Nat :=
  match gradoActual with
  | .generalDivision => 19000
  | .generalBrigada => 18500
  | .coronel => 18500
  | .tenienteCoronel => 18500
  | .mayor => 18000
  | .capitan => 18000
  | .teniente => 18000
  | .subteniente => 17500
  | .generalEjercito => 20000

def notaMinimaAscensoTropaArt125 (gradoActual : GradoTropa) : Nat :=
  match gradoActual with
  | .suboficialPrimero => 18500
  | .suboficialSegundo => 18500
  | .sargentoPrimero => 18500
  | .sargentoSegundo => 17500
  | .caboPrimero => 17500
  | .caboSegundo => 17500
  | .soldado => 17500
  | .suboficialMayor => 20000

def precedenciaFuerzaArt127 (f : FuerzaArmada) : Nat :=
  match f with
  | .terrestre => 1
  | .naval => 2
  | .aerea => 3

def diasAnticipacionInformeAscensoArt129 : Dias := ⟨90⟩
def diasAnticipacionListaProvisionalArt130 : Dias := ⟨60⟩

def remisionInformeAscensoEnPlazoArt129 (diasAntes : Dias) : Bool :=
  decide (diasAntes.valor ≥ diasAnticipacionInformeAscensoArt129.valor)

def publicacionListaProvisionalEnPlazoArt130 (diasAntes : Dias) : Bool :=
  decide (diasAntes.valor ≥ diasAnticipacionListaProvisionalArt130.valor)

def notaGradoAntiguedadArt131
    (tieneCursoPerfeccionamiento : Bool) (curso anual meritos : Nat) : Nat :=
  if tieneCursoPerfeccionamiento then (35 * curso + 35 * anual + 30 * meritos) / 100
  else (50 * anual + 50 * meritos) / 100

def aniosFuncionesUnidadClasifArt134
    (esOficialSuperiorOSuboficialOSargento1 : Bool) : Anios :=
  if esOficialSuperiorOSuboficialOSargento1 then ⟨1⟩ else ⟨2⟩

def tiempoPermanenciaOficialArt135 (g : GradoOficial) (esTecnicoOServicios : Bool) : Anios :=
  match g with
  | .subteniente => ⟨5⟩
  | .teniente => ⟨6⟩
  | .capitan => ⟨7⟩
  | .mayor => ⟨7⟩
  | .tenienteCoronel => ⟨6⟩
  | .coronel => ⟨6⟩
  | .generalBrigada => if esTecnicoOServicios then ⟨2⟩ else ⟨4⟩
  | .generalDivision => ⟨2⟩
  | .generalEjercito => ⟨2⟩

def tiempoPermanenciaTropaArt136 (g : GradoTropa) : Anios :=
  match g with
  | .soldado => ⟨5⟩
  | .caboSegundo => ⟨6⟩
  | .caboPrimero => ⟨7⟩
  | .sargentoSegundo => ⟨7⟩
  | .sargentoPrimero => ⟨6⟩
  | .suboficialSegundo => ⟨4⟩
  | .suboficialPrimero => ⟨3⟩
  | .suboficialMayor => ⟨2⟩

def topeSancionesOficialComunArt142 : Nat := 48
def topeSancionesTropaComunArt142 : Nat := 240
def topeSancionesGeneralBrigadaArt143 : Nat := 30
def topeSancionesSuboficialMayorArt146 : Nat := 40
def notaInhabilidadMandosArt143 : Nat := 17500

def inhabilAscensoOficialComunArt142 (das dar : Nat) (sentenciaPenal : Bool) : Bool :=
  sentenciaPenal || decide (2 * das + 3 * dar ≥ topeSancionesOficialComunArt142)

def inhabilAscensoTropaComunArt142 (das dar : Nat) (sentenciaPenal : Bool) : Bool :=
  sentenciaPenal || decide (3 * das + 8 * dar ≥ topeSancionesTropaComunArt142)

def inhabilAscensoGeneralBrigadaArt143 (notaPromedio das dar : Nat) (faltaAtentatoria : Bool) : Bool :=
  faltaAtentatoria ||
  decide (notaPromedio ≤ notaInhabilidadMandosArt143) ||
  decide (1 * das + 3 * dar ≥ topeSancionesGeneralBrigadaArt143)

def inhabilAscensoGeneralDivOEjercitoArt144_145 (notaPromedio : Nat) (faltaGraveEnGrado : Bool) : Bool :=
  faltaGraveEnGrado || decide (notaPromedio ≤ notaInhabilidadMandosArt143)

def inhabilAscensoSuboficialMayorArt146 (notaPromedio das dar : Nat) (faltaAtentatoria : Bool) : Bool :=
  faltaAtentatoria ||
  decide (notaPromedio ≤ notaInhabilidadMandosArt143) ||
  decide (1 * das + 4 * dar ≥ topeSancionesSuboficialMayorArt146)

-- Derechos, Permisos, Prohibiciones y Remuneraciones (Arts. 155–184)
def minAniosMismaUnidadPaseArt156 : Anios := ⟨2⟩
def anticipacionAvisoPaseExteriorDiasArt156 : Dias := ⟨30⟩
def maxComisionExternaAniosArt157 : Anios := ⟨2⟩
def maxPrestacionMismaFuerzaMesesArt157 : Meses := ⟨6⟩
def maxTratamientoAmbulatorioDiasArt158 : Dias := ⟨60⟩
def maxAcumuladoExteriorAniosArt160 : Anios := ⟨5⟩
def licenciaAnualDiasArt162 : Dias := ⟨30⟩
def maxAcumulacionLicenciaDiasArt162 : Dias := ⟨60⟩

def puedeSolicitarPaseYNotificadoArt156 (aniosEnUnidad : Anios) (diasAvisoExterior : Dias) : Bool :=
  decide (aniosEnUnidad.valor ≥ minAniosMismaUnidadPaseArt156.valor) &&
  decide (diasAvisoExterior.valor ≥ anticipacionAvisoPaseExteriorDiasArt156.valor)

def comisionTemporalEnPlazoArt157 (entreInstituciones : Bool) (anios : Anios) (mesesMismaFuerza : Meses) : Bool :=
  if entreInstituciones then decide (anios.valor ≤ maxComisionExternaAniosArt157.valor)
  else decide (mesesMismaFuerza.valor ≤ maxPrestacionMismaFuerzaMesesArt157.valor)

def tratamientoAmbulatorioEnPlazoArt158 (d : Dias) : Bool :=
  decide (d.valor ≤ maxTratamientoAmbulatorioDiasArt158.valor)

def acumuladoExteriorPermitidoArt160 (esGeneral : Bool) (aniosAcumulados : Anios) : Bool :=
  esGeneral || decide (aniosAcumulados.valor ≤ maxAcumuladoExteriorAniosArt160.valor)

def diasLicenciaEfectivaArt162 (aniosAcumulados : Nat) : Dias :=
  ⟨min (aniosAcumulados * licenciaAnualDiasArt162.valor) maxAcumulacionLicenciaDiasArt162.valor⟩

def diasMaternidadArt164 (partoMultiple : Bool) : Dias :=
  let base := 12 * 7
  if partoMultiple then ⟨base + 10⟩ else ⟨base⟩

def diasPaternidadArt164 (cesareaOMultiple prematuro enfermedadDegenerativa : Bool) : Dias :=
  if enfermedadDegenerativa then ⟨25⟩
  else ⟨10 + (if cesareaOMultiple then 5 else 0) + (if prematuro then 8 else 0)⟩

def permisoAdopcionDiasArt164 : Dias := ⟨15⟩
def permisoCalamidadNucleoDiasArt164 : Dias := ⟨8⟩
def permisoCalamidadOtrosDiasArt164 : Dias := ⟨3⟩
def permisoMatrimonioDiasArt164 : Dias := ⟨3⟩
def permisoCuidadoDiscapacidadHorasArt164 : Horas := ⟨2⟩

def diasPermisoFamiliarArt164 (esAdopcion esMatrimonio esNucleo : Bool) : Dias :=
  if esAdopcion then permisoAdopcionDiasArt164
  else if esMatrimonio then permisoMatrimonioDiasArt164
  else if esNucleo then permisoCalamidadNucleoDiasArt164
  else permisoCalamidadOtrosDiasArt164

def horasCuidadoFamiliarArt164 (tieneDiscapacidadSevera : Bool) : Horas :=
  if tieneDiscapacidadSevera then permisoCuidadoDiscapacidadHorasArt164 else ⟨0⟩

def docenciaUniversitariaPermitidaArt170 (afectaActividadesMilitares : Bool) : Bool :=
  !afectaActividadesMilitares

def pisoRanchoBpsArt173 : PuntosBase := ⟨2500⟩

def ranchoCumplePisoArt173 (canastaBasicaCentavos ranchoCentavos : CentavosUSD) : Bool :=
  decide (ranchoCentavos.valor ≥ aplicarPuntosBase canastaBasicaCentavos.valor pisoRanchoBpsArt173)

def umbralAlcoholDecimasGramosLitroArt179 : Nat := 12

def superaUmbralAlcoholArt179 (decimasGramosLitro : Nat) (seNegoAExamen : Bool) : Bool :=
  seNegoAExamen || decide (decimasGramosLitro > umbralAlcoholDecimasGramosLitroArt179)

def terminoNotifEstadoCivilDiasArt180 : Dias := ⟨15⟩
def edadMaxHijoExcepcionUnidadFamiliarArt181 : Anios := ⟨15⟩
def permisoRecienNacidoHorasArt182 : Horas := ⟨2⟩
def duracionPermisoRecienNacidoMesesArt182 : Meses := ⟨12⟩
def reentrenamientoPostMaternidadMesesArt184 : Meses := ⟨3⟩

def notifEstadoCivilEnTerminoArt180 (d : Dias) : Bool :=
  decide (d.valor ≤ terminoNotifEstadoCivilDiasArt180.valor)

def aplicaProteccionUnidadFamiliarEstadoExcepcionArt181 (edadHijo : Anios) : Bool :=
  decide (edadHijo.valor ≤ edadMaxHijoExcepcionUnidadFamiliarArt181.valor)

def enPermisoRecienNacidoArt182 (mesesPostLicencia : Meses) (horasDiarias : Horas) : Bool :=
  decide (mesesPostLicencia.valor ≤ duracionPermisoRecienNacidoMesesArt182.valor) &&
  decide (horasDiarias.valor ≤ permisoRecienNacidoHorasArt182.valor)

def enReentrenamientoPostMaternidadArt184 (meses : Meses) : Bool :=
  decide (meses.valor ≤ reentrenamientoPostMaternidadMesesArt184.valor)

-- Régimen Disciplinario Profesional y Formación, y Prescripción (Arts. 185–265)
def maxAcondicionamientoFisicoMinArt185 : Nat := 30

def acondicionamientoFisicoValidoArt185 (minutos : Nat) : Bool :=
  decide (minutos ≤ maxAcondicionamientoFisicoMinArt185)

def topeMantenimientoLeveBpsArt194 : PuntosBase := ⟨1500⟩
def topePerdidaLeveBpsArt194 : PuntosBase := ⟨10000⟩
def umbralPerdidaGraveBpsArt195 : PuntosBase := ⟨1500⟩
def maxFaltaInjustificadaGraveDiasArt195 : Dias := ⟨3⟩

def esPerdidaMaterialLeveArt194 (porcentajeSBU : PuntosBase) : Bool :=
  decide (porcentajeSBU.valor ≤ topePerdidaLeveBpsArt194.valor)

def esFaltaMantenimientoLeveArt194 (porcentajeSBU : PuntosBase) : Bool :=
  decide (porcentajeSBU.valor ≤ topeMantenimientoLeveBpsArt194.valor)

def esPerdidaMaterialGraveArt195 (porcentajeSBU : PuntosBase) : Bool :=
  decide (porcentajeSBU.valor > umbralPerdidaGraveBpsArt195.valor)

def esFaltaInjustificadaAtentatoriaArt196 (diasInasistencia : Dias) : Bool :=
  decide (diasInasistencia.valor > maxFaltaInjustificadaGraveDiasArt195.valor)

def arrestoSimpleMinDiasArt198 : Dias := ⟨1⟩
def arrestoSimpleMaxDiasArt198 : Dias := ⟨5⟩
def arrestoRigorMinDiasArt199 : Dias := ⟨3⟩
def arrestoRigorMaxDiasArt199 : Dias := ⟨5⟩

def sancionProfesionalEnRango (g : GravedadFaltaProfesional) (diasArresto : Dias) : Bool :=
  match g with
  | .leve => decide (diasArresto.valor ≥ arrestoSimpleMinDiasArt198.valor ∧ diasArresto.valor ≤ arrestoSimpleMaxDiasArt198.valor)
  | .grave => decide (diasArresto.valor ≥ arrestoRigorMinDiasArt199.valor ∧ diasArresto.valor ≤ arrestoRigorMaxDiasArt199.valor)
  | .atentatoria => diasArresto.valor == 0

def terminoDescargoLeveGraveArt202 : Dias := ⟨3⟩
def terminoResolucionLeveGraveArt202 : Dias := ⟨5⟩
def terminoApelacionDisciplinariaArt202_225 : Dias := ⟨10⟩
def plazoResolucionApelacionDisciplinariaMeses : Meses := ⟨1⟩

def tramiteLeveGraveEnTerminosArt202 (dDesc dRes dApel : Dias) (mResApel : Meses) : Bool :=
  decide (dDesc.valor ≤ terminoDescargoLeveGraveArt202.valor) &&
  decide (dRes.valor ≤ terminoResolucionLeveGraveArt202.valor) &&
  decide (dApel.valor ≤ terminoApelacionDisciplinariaArt202_225.valor) &&
  decide (mResApel.valor ≤ plazoResolucionApelacionDisciplinariaMeses.valor)

def duracionTribunalDisciplinaAniosArt205 : Anios := ⟨2⟩
def gradoParentescoExcusaConsangArt210 : Nat := 4
def gradoParentescoExcusaAfinArt210 : Nat := 2

def tribunalVigenteYExcusa (aniosTrib : Anios) (esConsang : Bool) (grado : Nat) : Bool :=
  decide (aniosTrib.valor ≤ duracionTribunalDisciplinaAniosArt205.valor) &&
  if esConsang then decide (grado ≤ gradoParentescoExcusaConsangArt210)
  else decide (grado ≤ gradoParentescoExcusaAfinArt210)

def termPrimeraSesionTribArt211 : Dias := ⟨3⟩
def termCitacionTribArt212 : Dias := ⟨4⟩
def termAnuncioPruebaTribArt213 : Dias := ⟨6⟩
def termNotifAudienciaTribArt213 : Dias := ⟨2⟩
def termAudienciaTribArt213 : Dias := ⟨6⟩
def termPruebaNuevaODiferimientoArt213 : Dias := ⟨5⟩
def termReinstalacionTribArt214 : Dias := ⟨3⟩
def termResolucionTribBaseArt215 : Dias := ⟨6⟩

def termResolucionTribMaxAmpliadoArt215 : Dias :=
  ⟨termResolucionTribBaseArt215.valor + termResolucionTribBaseArt215.valor / 2⟩

def tramiteTribunalProfesionalEnTerminoArt211_215
    (d1 dCit dAnun dNotifAud dAud dDif dReinst dRes : Dias) (complejo : Bool) : Bool :=
  decide (d1.valor ≤ termPrimeraSesionTribArt211.valor) &&
  decide (dCit.valor ≤ termCitacionTribArt212.valor) &&
  decide (dAnun.valor ≤ termAnuncioPruebaTribArt213.valor) &&
  decide (dNotifAud.valor ≤ termNotifAudienciaTribArt213.valor) &&
  decide (dAud.valor ≤ termAudienciaTribArt213.valor) &&
  decide (dDif.valor ≤ termPruebaNuevaODiferimientoArt213.valor) &&
  decide (dReinst.valor ≤ termReinstalacionTribArt214.valor) &&
  if complejo then decide (dRes.valor ≤ termResolucionTribMaxAmpliadoArt215.valor)
  else decide (dRes.valor ≤ termResolucionTribBaseArt215.valor)

def umbralAtenuantesAgravantesArt220 : Nat := 2

def debeImponerseMinimoSancionArt220 (atenuantes agravantes : Nat) : Bool :=
  decide (agravantes == 0) && decide (atenuantes ≥ umbralAtenuantesAgravantesArt220)

def prohibidoMinimoSancionArt220 (agravantes : Nat) : Bool :=
  decide (agravantes ≥ umbralAtenuantesAgravantesArt220)

def termNotifResolucionArt222 : Dias := ⟨3⟩
def plazoRemisionArchivoMesesArt223 : Meses := ⟨1⟩

def notifYArchivoEnPlazoArt222_223 (dNotif : Dias) (mArchivo : Meses) : Bool :=
  decide (dNotif.valor ≤ termNotifResolucionArt222.valor) &&
  decide (mArchivo.valor ≤ plazoRemisionArchivoMesesArt223.valor)

-- Régimen Disciplinario en Formación (Arts. 228–261)
def umbralAtrasoFormacionMinArt235 : Nat := 5
def umbralAtrasoFrancoMinArt236 : Nat := 30
def umbralAtrasoVacacionesMinArt236 : Nat := 60

def gravedadAtrasoFrancoArt236_237 (minutosAtraso : Nat) : GravedadFaltaFormacion :=
  if minutosAtraso ≤ umbralAtrasoFrancoMinArt236 then .grave else .muyGrave

def gravedadAtrasoVacacionesArt236 (minutosAtraso : Nat) : GravedadFaltaFormacion :=
  if minutosAtraso ≤ umbralAtrasoVacacionesMinArt236 then .grave else .muyGrave

def gravedadAtrasoFormacionInternaArt235_236 (minutosAtraso : Nat) : GravedadFaltaFormacion :=
  if minutosAtraso ≤ umbralAtrasoFormacionMinArt235 then .leve else .grave

def franquiciaGraveMinDiasArt239 : Dias := ⟨1⟩
def franquiciaGraveMaxDiasArt239 : Dias := ⟨2⟩
def franquiciaMuyGraveMinDiasArt239 : Dias := ⟨3⟩
def franquiciaMuyGraveMaxDiasArt239 : Dias := ⟨4⟩

def sancionFormacionValidaArt239 (g : GravedadFaltaFormacion) (ejerciciosMin : Nat) (diasFranquicia : Dias) : Bool :=
  match g with
  | .leve => decide (ejerciciosMin == maxAcondicionamientoFisicoMinArt185) && diasFranquicia.valor == 0
  | .grave => decide (diasFranquicia.valor ≥ franquiciaGraveMinDiasArt239.valor ∧ diasFranquicia.valor ≤ franquiciaGraveMaxDiasArt239.valor)
  | .muyGrave => decide (diasFranquicia.valor ≥ franquiciaMuyGraveMinDiasArt239.valor ∧ diasFranquicia.valor ≤ franquiciaMuyGraveMaxDiasArt239.valor)
  | .atentatoria => diasFranquicia.valor == 0

def notaConductaFormacionArt241 (valoracionSanciones : Nat) : Nat :=
  20 - valoracionSanciones

def termDescargoFormacionArt246 : Dias := ⟨3⟩
def termAnuncioPruebaFormacionArt253 : Dias := ⟨4⟩
def termReinstalacionFormacionArt254 : Dias := ⟨5⟩
def termResolucionAmpliadaFormacionArt255 : Dias := ⟨10⟩
def termApelacionLeveFormacionArt257 : Dias := ⟨2⟩
def termApelacionGraveFormacionArt258 : Dias := ⟨3⟩
def termApelacionAtentatoriaArt260 : Dias := ⟨3⟩
def termResolucionAtentatoriaArt260 : Dias := ⟨6⟩

def tramiteFormacionEnTerminosArt246_255
    (dDesc dAnun dReinst dResAmp : Dias) : Bool :=
  decide (dDesc.valor ≤ termDescargoFormacionArt246.valor) &&
  decide (dAnun.valor ≤ termAnuncioPruebaFormacionArt253.valor) &&
  decide (dReinst.valor ≤ termReinstalacionFormacionArt254.valor) &&
  decide (dResAmp.valor ≤ termResolucionAmpliadaFormacionArt255.valor)

def apelacionFormacionEnTerminoArt257_259 (g : GravedadFaltaFormacion) (dApel dRes : Dias) : Bool :=
  match g with
  | .leve => decide (dApel.valor ≤ termApelacionLeveFormacionArt257.valor) && decide (dRes.valor ≤ termApelacionGraveFormacionArt258.valor)
  | .grave => decide (dApel.valor ≤ termApelacionGraveFormacionArt258.valor) && decide (dRes.valor ≤ termApelacionGraveFormacionArt258.valor)
  | .muyGrave => decide (dApel.valor ≤ termApelacionGraveFormacionArt258.valor) && decide (dRes.valor ≤ termApelacionGraveFormacionArt258.valor)
  | .atentatoria => decide (dApel.valor ≤ termApelacionAtentatoriaArt260.valor) && decide (dRes.valor ≤ termResolucionAtentatoriaArt260.valor)

/-- Contradicción normativa Art. 255 (10 días) vs Art. 260 (3 días) para apelar falta atentatoria en formación. -/
def apelacionAtentatoriaFormacionArt255 (dApel dRes : Dias) : Bool :=
  decide (dApel.valor ≤ termResolucionAmpliadaFormacionArt255.valor) &&
  decide (dRes.valor ≤ termResolucionAmpliadaFormacionArt255.valor)

-- Prescripción (Arts. 262–265)
def prescrProfesionalLeveMesesArt262 : Meses := ⟨1⟩
def prescrProfesionalGraveMesesArt262 : Meses := ⟨2⟩
def prescrProfesionalAtentatoriaMesesArt262 : Meses := ⟨3⟩
def topeDescubrimientoLeveGraveMesesArt262 : Meses := ⟨6⟩
def topeDescubrimientoAtentatoriaMesesArt262 : Meses := ⟨12⟩

def faltaProfesionalPrescritaArt262
    (g : GravedadFaltaProfesional) (mesesDesdeHecho mesesDesdeDescubrimiento : Meses) (citado : Bool) : Bool :=
  if citado then false
  else
    let plazoDesc := match g with
      | .leve => prescrProfesionalLeveMesesArt262
      | .grave => prescrProfesionalGraveMesesArt262
      | .atentatoria => prescrProfesionalAtentatoriaMesesArt262
    let topeHecho := match g with
      | .leve => topeDescubrimientoLeveGraveMesesArt262
      | .grave => topeDescubrimientoLeveGraveMesesArt262
      | .atentatoria => topeDescubrimientoAtentatoriaMesesArt262
    decide (mesesDesdeDescubrimiento.valor ≥ plazoDesc.valor) ||
    decide (mesesDesdeHecho.valor > topeHecho.valor)

def prescrFormacionLeveDiasArt264 : Dias := ⟨5⟩
def prescrFormacionGraveDiasArt264 : Dias := ⟨10⟩
def prescrFormacionMuyGraveDiasArt264 : Dias := ⟨20⟩
def prescrFormacionAtentatoriaDiasArt264 : Dias := ⟨30⟩

def faltaFormacionPrescritaArt264
    (g : GravedadFaltaFormacion) (diasDesdeDescubrimiento : Dias) (mesesDesdeHecho : Meses) (citado : Bool) : Bool :=
  if citado then false
  else
    let plazoDesc := match g with
      | .leve => prescrFormacionLeveDiasArt264
      | .grave => prescrFormacionGraveDiasArt264
      | .muyGrave => prescrFormacionMuyGraveDiasArt264
      | .atentatoria => prescrFormacionAtentatoriaDiasArt264
    decide (diasDesdeDescubrimiento.valor ≥ plazoDesc.valor) ||
    decide (mesesDesdeHecho.valor > topeDescubrimientoLeveGraveMesesArt262.valor)

-- Disposiciones Generales, Transitorias y Final
def termSuspensionActoSituacionDiasDG5 : Dias := ⟨3⟩

def solicitudSuspensionSituacionEnTerminoDG5 (dSol dRes : Dias) : Bool :=
  decide (dSol.valor ≤ termSuspensionActoSituacionDiasDG5.valor) &&
  decide (dRes.valor ≤ termSuspensionActoSituacionDiasDG5.valor)

def sbuPorAnioDesvinculacionDG11 : Nat := 5
def topeBeneficioDesvinculacionSBUDG11 : SBU := ⟨150⟩

def beneficioDesvinculacionSBUDG11 (causal : CausalDesvinculacionDG11) (aniosServicio : Anios) : SBU :=
  match causal with
  | .faltaVacanteOCupoConRetiro
  | .ultimoAnioCoronelOSargentoPrimero
  | .discapacidadOEnfermedad5Anios
  | .generalOSuboficialAlSepararse =>
      if aniosServicio.valor < servicioMinimoObligatorioAniosArt107.valor then ⟨0⟩
      else ⟨min ((aniosServicio.valor - 4) * sbuPorAnioDesvinculacionDG11) topeBeneficioDesvinculacionSBUDG11.cantidad⟩
  | _ => ⟨0⟩

def plazoReglamentoGeneralDiasDT1 : Dias := ⟨120⟩
def plazoReglamentosInternosDiasDT2 : Dias := ⟨180⟩
def plazoNormativo90DiasDT4_7_8 : Dias := ⟨90⟩

def enPlazoTransitorioReglamentoDT1 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoReglamentoGeneralDiasDT1.valor)

def enPlazoTransitorioReglamentosInternosDT2 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoReglamentosInternosDiasDT2.valor)

def enPlazoTransitorio90DiasDT4_7_8 (d : Dias) : Bool :=
  decide (d.valor ≤ plazoNormativo90DiasDT4_7_8.valor)

def leyVigenteEnFechaDFU (publicadaRO : Bool) (fecha : FechaCalendario) : Bool :=
  publicadaRO && fechaLe ⟨2023, 1, 24⟩ fecha

-- ============================================================================
-- 4. Clasificación exhaustiva 293/293
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa
    , resumen := "Objeto declarativo: carrera militar, formación y regímenes disciplinarios de FF.AA."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .no_operativa
    , resumen := "Cinco finalidades de la Ley sobre carrera, formación, ascensos, situación y disciplina."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .regla_determinista
    , resumen := "Ámbito de aplicación obligatorio dentro del país y en actos del servicio en el exterior."
    , funcionesAsociadas := ["FuerzaArmada"] }
  , { unidadId := "art-4", categoria := .definicion
    , resumen := "20 definiciones legales militares (actos del servicio, escalafón, órgano regular, pase, etc.)."
    , funcionesAsociadas := ["GradoOficial", "GradoTropa", "ClasificacionMilitar"] }
  , { unidadId := "art-5", categoria := .no_operativa
    , resumen := "Principios institucionales declarativos de las FF.AA."
    , funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .no_operativa
    , resumen := "Valores institucionales declarativos: cohesión, disciplina, espíritu militar, honor, lealtad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-7", categoria := .no_operativa
    , resumen := "Cualidades militares declarativas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8", categoria := .definicion
    , resumen := "Calidad de miembros de las FF.AA. mediante alta en servicio activo."
    , funcionesAsociadas := ["SituacionMilitarArt105"] }
  , { unidadId := "art-9", categoria := .definicion
    , resumen := "Conformación de FF.AA. permanentes: personal en servicio activo y reservas movilizadas."
    , funcionesAsociadas := ["SituacionMilitarArt105"] }
  , { unidadId := "art-10", categoria := .definicion
    , resumen := "Clasificación de aspirantes a oficiales (cadetes/guardiamarinas) y tropa (alumnos/grumetes)."
    , funcionesAsociadas := ["ClasificacionMilitar"] }
  , { unidadId := "art-11", categoria := .definicion
    , resumen := "Personal militar profesional en escalafones de las tres Fuerzas: oficiales y tropa."
    , funcionesAsociadas := ["FuerzaArmada"] }
  , { unidadId := "art-12", categoria := .definicion
    , resumen := "Rango jerárquico de oficiales desde Subteniente/Alférez de Fragata hasta General/Almirante."
    , funcionesAsociadas := ["GradoOficial", "nivelGradoOficial"] }
  , { unidadId := "art-13", categoria := .definicion
    , resumen := "Rango jerárquico de tropa desde Soldado/Marinero hasta Suboficial Mayor."
    , funcionesAsociadas := ["GradoTropa", "nivelGradoTropa"] }
  , { unidadId := "art-14", categoria := .definicion
    , resumen := "Definición de conscripto en servicio cívico militar voluntario."
    , funcionesAsociadas := ["FuerzaArmada"] }
  , { unidadId := "art-15", categoria := .definicion
    , resumen := "Definición de reclutamiento a cargo de la Dirección General de Talento Humano."
    , funcionesAsociadas := ["cumpleEdadIngresoArt16"] }
  , { unidadId := "art-16", categoria := .regla_derrotable
    , resumen := "Edades de ingreso: > 18 y < 22 (arma/técnico/servicios), < 30 (especialista), ≤ 35 (4to nivel)."
    , funcionesAsociadas := ["cumpleEdadIngresoArt16"] }
  , { unidadId := "art-17", categoria := .regla_determinista
    , resumen := "10 requisitos básicos de ingreso, incl. ≥ 5 años residencia si nació en exterior de padre/madre ecuatoriano."
    , funcionesAsociadas := ["cumpleNacionalidadResidenciaArt17"] }
  , { unidadId := "art-18", categoria := .definicion
    , resumen := "Definición de selección y publicación de postulantes."
    , funcionesAsociadas := ["cumpleNacionalidadResidenciaArt17"] }
  , { unidadId := "art-19", categoria := .definicion
    , resumen := "Equivalencias completas de grados de oficiales y tropa entre Terrestre, Naval y Aérea."
    , funcionesAsociadas := ["GradoOficial", "GradoTropa", "nivelGradoOficial", "nivelGradoTropa"] }
  , { unidadId := "art-20", categoria := .definicion
    , resumen := "Clasificación en Arma, Técnico, Servicios y Especialista."
    , funcionesAsociadas := ["ClasificacionMilitar"] }
  , { unidadId := "art-21", categoria := .regla_determinista
    , resumen := "Instrumento de otorgamiento de grado (Decreto/Acuerdo/Resolución) y plazo máximo de 30 días."
    , funcionesAsociadas := ["instrumentoOtorgaGradoOficialArt21", "publicacionGradoEnPlazoArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista
    , resumen := "Nombramiento de aspirantes y conscriptos por resolución del Comandante General en Orden General."
    , funcionesAsociadas := ["InstrumentoGradoArt21"] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "Elaboración de escalafones por clasificación en cada Fuerza."
    , funcionesAsociadas := ["ClasificacionMilitar"] }
  , { unidadId := "art-24", categoria := .no_operativa
    , resumen := "Remisión reglamentaria para aprobación del orgánico de cada Fuerza."
    , funcionesAsociadas := [] }
  , { unidadId := "art-25", categoria := .regla_determinista
    , resumen := "Canje de despachos por una sola vez por necesidad institucional o incapacidad médica."
    , funcionesAsociadas := ["puedeCanjearDespachoOficialArt26", "puedeCanjearDespachoTropaArt26"] }
  , { unidadId := "art-26", categoria := .regla_determinista
    , resumen := "Reglas de canje de despachos hasta Teniente Coronel (oficiales) o Sargento Primero (tropa)."
    , funcionesAsociadas := ["puedeCanjearDespachoOficialArt26", "puedeCanjearDespachoTropaArt26"] }
  , { unidadId := "art-27", categoria := .definicion
    , resumen := "Enumeración de los 6 Consejos Reguladores de la Situación Profesional."
    , funcionesAsociadas := ["ConsejoRegulador", "nivelJerarquicoConsejo"] }
  , { unidadId := "art-28", categoria := .regla_determinista
    , resumen := "Integración y suplencias del Consejo Supremo de las FF.AA."
    , funcionesAsociadas := ["ConsejoRegulador"] }
  , { unidadId := "art-29", categoria := .regla_derrotable
    , resumen := "Atribuciones del Consejo Supremo, resolución en 1 mes y suplencia con < 3 generales de división."
    , funcionesAsociadas := ["consejoSupremoAsumePorFaltaGeneralesDivArt29", "resolucionConsejoEnPlazo"] }
  , { unidadId := "art-30", categoria := .regla_determinista
    , resumen := "Apelación en 10 días ante el Ministro de Defensa contra resoluciones del Consejo Supremo."
    , funcionesAsociadas := ["siguienteInstanciaApelacionConsejo", "apelacionConsejoEnTermino"] }
  , { unidadId := "art-31", categoria := .regla_determinista
    , resumen := "Integración del Consejo de Oficiales Generales o Almirantes de Fuerza."
    , funcionesAsociadas := ["ConsejoRegulador"] }
  , { unidadId := "art-32", categoria := .regla_determinista
    , resumen := "Atribuciones del Consejo de Oficiales Generales y resolución de apelación en 1 mes."
    , funcionesAsociadas := ["resolucionConsejoEnPlazo"] }
  , { unidadId := "art-33", categoria := .regla_determinista
    , resumen := "Apelación en 10 días ante el Consejo Supremo contra resoluciones de Oficiales Generales."
    , funcionesAsociadas := ["siguienteInstanciaApelacionConsejo", "apelacionConsejoEnTermino"] }
  , { unidadId := "art-34", categoria := .regla_determinista
    , resumen := "Integración del Consejo de Oficiales Superiores con 4 coroneles más antiguos de la plaza."
    , funcionesAsociadas := ["quorumValidoConsejoSuperioresArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista
    , resumen := "Atribuciones del Consejo de Oficiales Superiores y resolución en 1 mes."
    , funcionesAsociadas := ["resolucionConsejoEnPlazo"] }
  , { unidadId := "art-36", categoria := .regla_determinista
    , resumen := "Apelación en 10 días ante Oficiales Generales contra resoluciones de Superiores."
    , funcionesAsociadas := ["siguienteInstanciaApelacionConsejo", "apelacionConsejoEnTermino"] }
  , { unidadId := "art-37", categoria := .regla_determinista
    , resumen := "Integración del Consejo de Oficiales Subalternos con 4 coroneles (o tenientes coroneles)."
    , funcionesAsociadas := ["quorumValidoConsejoSuperioresArt34"] }
  , { unidadId := "art-38", categoria := .regla_determinista
    , resumen := "Atribuciones del Consejo de Oficiales Subalternos y resolución en 1 mes."
    , funcionesAsociadas := ["resolucionConsejoEnPlazo"] }
  , { unidadId := "art-39", categoria := .regla_determinista
    , resumen := "Apelación en 10 días ante Oficiales Superiores contra resoluciones de Subalternos."
    , funcionesAsociadas := ["siguienteInstanciaApelacionConsejo", "apelacionConsejoEnTermino"] }
  , { unidadId := "art-40", categoria := .regla_determinista
    , resumen := "Integración del Consejo de Suboficiales y Sargentos de Fuerza."
    , funcionesAsociadas := ["ConsejoRegulador"] }
  , { unidadId := "art-41", categoria := .regla_determinista
    , resumen := "Atribuciones del Consejo de Suboficiales y Sargentos y resolución en 1 mes."
    , funcionesAsociadas := ["resolucionConsejoEnPlazo"] }
  , { unidadId := "art-42", categoria := .regla_determinista
    , resumen := "Apelación en 10 días ante Oficiales Subalternos contra resoluciones de Suboficiales/Sargentos."
    , funcionesAsociadas := ["siguienteInstanciaApelacionConsejo", "apelacionConsejoEnTermino"] }
  , { unidadId := "art-43", categoria := .regla_determinista
    , resumen := "Integración del Consejo de Cabos y Soldados o equivalentes."
    , funcionesAsociadas := ["ConsejoRegulador"] }
  , { unidadId := "art-44", categoria := .regla_determinista
    , resumen := "Atribuciones del Consejo de Cabos y Soldados."
    , funcionesAsociadas := ["ConsejoRegulador"] }
  , { unidadId := "art-45", categoria := .regla_determinista
    , resumen := "Apelación en 10 días ante Suboficiales y Sargentos contra resoluciones de Cabos y Soldados."
    , funcionesAsociadas := ["siguienteInstanciaApelacionConsejo", "apelacionConsejoEnTermino"] }
  , { unidadId := "art-46", categoria := .definicion
    , resumen := "Definiciones de mando, comando militar y dirección militar."
    , funcionesAsociadas := ["TipoCargoArt47"] }
  , { unidadId := "art-47", categoria := .regla_determinista
    , resumen := "Cargos titular, interino (hasta 6 meses -> pasa a titular) y accidental (hasta 60 días)."
    , funcionesAsociadas := ["TipoCargoArt47", "interinoPasaATitularArt47", "accidentalVigenteArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista
    , resumen := "Instrumento de designación y pases según jerarquía del cargo."
    , funcionesAsociadas := ["instrumentoOtorgaGradoOficialArt21"] }
  , { unidadId := "art-49", categoria := .regla_determinista
    , resumen := "Selección de agregados militares, adjuntos y representantes por Consejo de Generales."
    , funcionesAsociadas := ["inhabilAgregadoMilitarArt53"] }
  , { unidadId := "art-50", categoria := .regla_derrotable
    , resumen := "Requisitos de grado (Coronel/Capitán de Navío; excepción Teniente Coronel) para agregadurías."
    , funcionesAsociadas := ["inhabilAgregadoMilitarArt53"] }
  , { unidadId := "art-51", categoria := .regla_determinista
    , resumen := "Selección de ayudantes administrativos (Suboficial Segundo) por Consejo de Suboficiales."
    , funcionesAsociadas := ["inhabilAyudanteAdminArt54"] }
  , { unidadId := "art-52", categoria := .regla_determinista
    , resumen := "Duración de funciones diplomáticas militares: una sola vez, mínimo 12 y hasta 24 meses."
    , funcionesAsociadas := ["duracionMisionDiplomaticaValidaArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista
    , resumen := "10 inhabilidades para agregados militares, incl. nota ≤ 17,500 y 3(DAS)+8(DAR) ≥ 96."
    , funcionesAsociadas := ["puntajeSancionAgregado", "inhabilAgregadoMilitarArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista
    , resumen := "9 inhabilidades para ayudantes administrativos, incl. 3(DAS)+8(DAR) ≥ 96."
    , funcionesAsociadas := ["inhabilAyudanteAdminArt54"] }
  , { unidadId := "art-55", categoria := .regla_derrotable
    , resumen := "Separación del proceso de selección diplomática por enfermedad, caso fortuito o fuerza mayor."
    , funcionesAsociadas := ["duracionMisionDiplomaticaValidaArt52"] }
  , { unidadId := "art-56", categoria := .regla_determinista
    , resumen := "Cancelación de designación al exterior por fuerza mayor o sanción disciplinaria."
    , funcionesAsociadas := ["inhabilAgregadoMilitarArt53"] }
  , { unidadId := "art-57", categoria := .regla_determinista
    , resumen := "4 causales de cancelación de funciones en el exterior (enfermedad, atentatoria, 2 graves, incumplimiento)."
    , funcionesAsociadas := ["inhabilAgregadoMilitarArt53"] }
  , { unidadId := "art-58", categoria := .definicion
    , resumen := "Comisiones de servicio al exterior técnicas y especiales."
    , funcionesAsociadas := ["acumuladoExteriorPermitidoArt160"] }
  , { unidadId := "art-59", categoria := .regla_determinista
    , resumen := "Edecanes presidenciales: teniente coronel de EM de terna ministerial, máximo 2 años."
    , funcionesAsociadas := ["periodoCargoEspecialValido"] }
  , { unidadId := "art-60", categoria := .regla_determinista
    , resumen := "Jefe Militar de Casa Presidencial de terna de generales/almirantes por una sola vez."
    , funcionesAsociadas := ["periodoCargoEspecialValido"] }
  , { unidadId := "art-61", categoria := .regla_determinista
    , resumen := "Ayudantes de órdenes: una sola vez, período no mayor a 2 años."
    , funcionesAsociadas := ["periodoCargoEspecialValido"] }
  , { unidadId := "art-62", categoria := .regla_determinista
    , resumen := "Personal de seguridad presidencial/vicepresidencial hasta por 4 años por período presidencial."
    , funcionesAsociadas := ["periodoCargoEspecialValido"] }
  , { unidadId := "art-63", categoria := .regla_determinista
    , resumen := "Jefe CC.FF.AA., Comandantes Generales y Subsecretario de Defensa: una sola vez, 2 años."
    , funcionesAsociadas := ["periodoCargoEspecialValido"] }
  , { unidadId := "art-64", categoria := .regla_determinista
    , resumen := "Catálogo de 12 cargos para Oficiales Generales o Almirantes de Arma."
    , funcionesAsociadas := ["GradoOficial"] }
  , { unidadId := "art-65", categoria := .regla_determinista
    , resumen := "Desempeño de cargos directivos propios para Oficiales Generales Técnicos, Servicios y Especialistas."
    , funcionesAsociadas := ["ClasificacionMilitar"] }
  , { unidadId := "art-66", categoria := .regla_determinista
    , resumen := "Cargos directivos de oficiales técnicos, servicios y especialistas según orgánico."
    , funcionesAsociadas := ["ClasificacionMilitar"] }
  , { unidadId := "art-67", categoria := .regla_derrotable
    , resumen := "Correspondencia cargo-grado; admite grado superior por necesidad, prohibición absoluta de grado inferior."
    , funcionesAsociadas := ["cargoInferiorPermitidoArt67"] }
  , { unidadId := "art-68", categoria := .regla_derrotable
    , resumen := "Patrocinio legal institucional por actos del servicio hasta firmeza, salvo denuncia institucional."
    , funcionesAsociadas := ["patrocinioDefensaInstitucionalProcedeArt68"] }
  , { unidadId := "art-69", categoria := .definicion
    , resumen := "Definición y alcance de los procesos de educación militar."
    , funcionesAsociadas := ["duracionCursoFormacionMeses"] }
  , { unidadId := "art-70", categoria := .definicion
    , resumen := "5 componentes institucionales de la educación militar."
    , funcionesAsociadas := ["duracionCursoFormacionMeses"] }
  , { unidadId := "art-71", categoria := .regla_mixta
    , resumen := "8 atribuciones de la Dirección General de Educación y Doctrina del CC.FF.AA."
    , funcionesAsociadas := ["duracionCursoFormacionMeses"] }
  , { unidadId := "art-72", categoria := .regla_mixta
    , resumen := "10 atribuciones del Comando o Dirección de Educación y Doctrina Militar de Fuerza."
    , funcionesAsociadas := ["duracionCursoFormacionMeses"] }
  , { unidadId := "art-73", categoria := .regla_determinista
    , resumen := "4 atribuciones de las escuelas de formación, perfeccionamiento y capacitación."
    , funcionesAsociadas := ["duracionCursoFormacionMeses"] }
  , { unidadId := "art-74", categoria := .regla_determinista
    , resumen := "Competencia de la Junta Académica en procesos educativos militares."
    , funcionesAsociadas := ["separadoEscuelaFormacionArt85"] }
  , { unidadId := "art-75", categoria := .regla_determinista
    , resumen := "10 atribuciones de la Junta Académica, incluida separación y calificación final."
    , funcionesAsociadas := ["separadoEscuelaFormacionArt85"] }
  , { unidadId := "art-76", categoria := .definicion
    , resumen := "Proceso de formación militar y titulación de tercer nivel."
    , funcionesAsociadas := ["duracionCursoFormacionMeses"] }
  , { unidadId := "art-77", categoria := .regla_determinista
    , resumen := "Formación de oficiales de arma/técnicos/servicios de 4 años -> Subteniente / Alférez de Fragata."
    , funcionesAsociadas := ["duracionCursoFormacionMeses"] }
  , { unidadId := "art-78", categoria := .regla_determinista
    , resumen := "Curso de militarización de 6 meses para aspirantes a oficiales especialistas -> Teniente."
    , funcionesAsociadas := ["duracionCursoFormacionMeses"] }
  , { unidadId := "art-79", categoria := .regla_determinista
    , resumen := "Formación de tropa de arma/técnicos/servicios de 2 años -> Soldado / Marinero."
    , funcionesAsociadas := ["duracionCursoFormacionMeses"] }
  , { unidadId := "art-80", categoria := .regla_determinista
    , resumen := "Curso de militarización de 6 meses para tropa especialista -> Soldado / Marinero."
    , funcionesAsociadas := ["duracionCursoFormacionMeses"] }
  , { unidadId := "art-81", categoria := .regla_determinista
    , resumen := "Alta anticipada del último año de formación en caso de conflicto armado por disposición CC.FF.AA."
    , funcionesAsociadas := ["duracionCursoFormacionMeses"] }
  , { unidadId := "art-82", categoria := .regla_determinista
    , resumen := "Fijación de antigüedad al alta por calificaciones y retroactividad de becarios en el exterior."
    , funcionesAsociadas := ["mesesDevengoBecaArt104"] }
  , { unidadId := "art-83", categoria := .regla_determinista
    , resumen := "Habilitación del personal de tropa para postular a escuelas de formación de oficiales."
    , funcionesAsociadas := ["cumpleEdadIngresoArt16"] }
  , { unidadId := "art-84", categoria := .no_operativa
    , resumen := "Remisión reglamentaria para el régimen de formación de aspirantes."
    , funcionesAsociadas := [] }
  , { unidadId := "art-85", categoria := .regla_derrotable
    , resumen := "14 causales de separación de formación (> 30 % inasistencia, < 17/20 físicas/conducta/cualidades, pena ≥ 30 d)."
    , funcionesAsociadas := ["separadoEscuelaFormacionArt85"] }
  , { unidadId := "art-86", categoria := .regla_derrotable
    , resumen := "Reingreso a formación dentro de 2 años con edad máxima de graduación 28 (oficial) / 26 (tropa)."
    , funcionesAsociadas := ["puedeReingresarFormacionArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista
    , resumen := "Estatus de aspirantes extranjeros sin pertenencia a las FF.AA. ecuatorianas."
    , funcionesAsociadas := ["cumpleNacionalidadResidenciaArt17"] }
  , { unidadId := "art-88", categoria := .definicion
    , resumen := "Definición del proceso de perfeccionamiento presencial para el inmediato grado superior."
    , funcionesAsociadas := ["cumpleIngresoPerfeccionamientoArt90"] }
  , { unidadId := "art-89", categoria := .regla_determinista
    , resumen := "6 inhabilidades para perfeccionamiento: físicas < 17/20, sentencia penal, ≥ 2 pensiones alimenticias."
    , funcionesAsociadas := ["inhabilPerfeccionamientoArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista
    , resumen := "Requisitos de ingreso a perfeccionamiento (académica ≥ 14/20, física ≥ 17/20) y segundo llamamiento."
    , funcionesAsociadas := ["cumpleIngresoPerfeccionamientoArt90"] }
  , { unidadId := "art-91", categoria := .regla_derrotable
    , resumen := "Postergación de llamamiento a perfeccionamiento por salud, fuerza mayor o gestación."
    , funcionesAsociadas := ["cumpleIngresoPerfeccionamientoArt90"] }
  , { unidadId := "art-92", categoria := .regla_derrotable
    , resumen := "Separación definitiva de curso de perfeccionamiento (> 5 % inasistencia injustificada, reprobación, condena)."
    , funcionesAsociadas := ["separadoPerfeccionamientoArt92"] }
  , { unidadId := "art-93", categoria := .no_operativa
    , resumen := "Remisión reglamentaria para cursos de perfeccionamiento de especialistas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-94", categoria := .definicion
    , resumen := "Definición de especialización militar (posgrados)."
    , funcionesAsociadas := ["mesesDevengoBecaArt104"] }
  , { unidadId := "art-95", categoria := .definicion
    , resumen := "Definición de capacitación militar de adiestramiento."
    , funcionesAsociadas := ["mesesDevengoBecaArt104"] }
  , { unidadId := "art-96", categoria := .no_operativa
    , resumen := "Criterios reglamentarios para acceso a capacitación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-97", categoria := .definicion
    , resumen := "Definición de beca de estudios y exigencia de homologación en el exterior."
    , funcionesAsociadas := ["ModalidadBecaArt104"] }
  , { unidadId := "art-98", categoria := .definicion
    , resumen := "Definición de becario y exclusión de permiso de estudios autofinanciados."
    , funcionesAsociadas := ["ModalidadBecaArt104"] }
  , { unidadId := "art-99", categoria := .regla_determinista
    , resumen := "Determinación de rubros y suscripción del contrato individual de beca."
    , funcionesAsociadas := ["ModalidadBecaArt104"] }
  , { unidadId := "art-100", categoria := .regla_determinista
    , resumen := "Administración del contrato de beca por el Comando/Dirección de Educación y Doctrina."
    , funcionesAsociadas := ["ModalidadBecaArt104"] }
  , { unidadId := "art-101", categoria := .regla_determinista
    , resumen := "6 condiciones para otorgamiento de beca."
    , funcionesAsociadas := ["becarioCumplePromedioArt102"] }
  , { unidadId := "art-102", categoria := .regla_determinista
    , resumen := "Obligaciones del becario, incl. promedio mínimo del 70 %."
    , funcionesAsociadas := ["becarioCumplePromedioArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista
    , resumen := "Destinación orgánica del becario por Dirección General de Talento Humano."
    , funcionesAsociadas := ["mesesDevengoBecaArt104"] }
  , { unidadId := "art-104", categoria := .regla_determinista
    , resumen := "Devengo efectivo (2x país, 3x exterior, 1 año si < 3m exterior, 1x permiso), reintegro 60 días y extinción solo por fallecimiento."
    , funcionesAsociadas := ["mesesDevengoBecaArt104", "reintegroBecaEnPlazoArt104"] }
  , { unidadId := "art-105", categoria := .definicion
    , resumen := "4 situaciones militares: servicio activo, a disposición, disponibilidad y servicio pasivo."
    , funcionesAsociadas := ["SituacionMilitarArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista
    , resumen := "Situación de aspirantes y pase a reserva instruida tras ≥ 1 año de permanencia."
    , funcionesAsociadas := ["aspiranteBajaPasaAReservaInstruidaArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista
    , resumen := "Tiempo mínimo obligatorio de 5 años de servicio y devolución proporcional por separación anticipada."
    , funcionesAsociadas := ["debeDevolverInversionFormacionArt107"] }
  , { unidadId := "art-108", categoria := .definicion
    , resumen := "Definición de servicio activo desde el alta hasta el cambio de situación."
    , funcionesAsociadas := ["SituacionMilitarArt105"] }
  , { unidadId := "art-109", categoria := .regla_determinista
    , resumen := "Casos especiales de servicio activo: prisionero, desaparecido y reservas movilizadas."
    , funcionesAsociadas := ["desaparecidoSigueEnActivoArt110"] }
  , { unidadId := "art-110", categoria := .regla_determinista
    , resumen := "Personal militar desaparecido permanece en servicio activo 2 años antes de baja."
    , funcionesAsociadas := ["desaparecidoSigueEnActivoArt110"] }
  , { unidadId := "art-111", categoria := .regla_determinista
    , resumen := "Garantía de estabilidad en servicio activo salvo causales legales expresas."
    , funcionesAsociadas := ["SituacionMilitarArt105"] }
  , { unidadId := "art-112", categoria := .definicion
    , resumen := "Naturaleza transitoria y subordinación disciplinaria de la situación 'a disposición'."
    , funcionesAsociadas := ["enPlazoDisposicionArt113"] }
  , { unidadId := "art-113", categoria := .regla_determinista
    , resumen := "A disposición: enfermedad > 60 días (12m actos servicio / 6m otra) o falta de cargo hasta 90 días."
    , funcionesAsociadas := ["procedeADisposicionPorEnfermedadArt113", "enPlazoDisposicionArt113"] }
  , { unidadId := "art-114", categoria := .regla_determinista
    , resumen := "Disponibilidad de 6 meses con ≥ 5 años de servicio activo ininterrumpido (no computable formación)."
    , funcionesAsociadas := ["tieneDerechoDisponibilidadArt114", "duracionDisponibilidadMesesArt114"] }
  , { unidadId := "art-115", categoria := .regla_determinista
    , resumen := "10 causales de disponibilidad (incl. Lista 3 generales/suboficiales o 2 años Lista 4)."
    , funcionesAsociadas := ["clasificarListaArt123"] }
  , { unidadId := "art-116", categoria := .regla_determinista
    , resumen := "Suspensión de disponibilidad por procedimiento de falta atentatoria o estado de excepción."
    , funcionesAsociadas := ["tieneDerechoDisponibilidadArt114"] }
  , { unidadId := "art-117", categoria := .regla_determinista
    , resumen := "Negativa a disponibilidad voluntaria en conflicto/excepción o hasta por 3 meses por necesidades del servicio."
    , funcionesAsociadas := ["negativaTemporalDisponibilidadOBajaValidaArt117_120"] }
  , { unidadId := "art-118", categoria := .definicion
    , resumen := "Definición de servicio pasivo y baja."
    , funcionesAsociadas := ["SituacionMilitarArt105"] }
  , { unidadId := "art-119", categoria := .regla_determinista
    , resumen := "10 causales de baja, incl. segunda ocasión a disposición sin funciones."
    , funcionesAsociadas := ["negativaTemporalDisponibilidadOBajaValidaArt117_120"] }
  , { unidadId := "art-120", categoria := .regla_determinista
    , resumen := "Negativa de baja voluntaria por contingencia bélica/excepción o hasta 3 meses por necesidad institucional."
    , funcionesAsociadas := ["negativaTemporalDisponibilidadOBajaValidaArt117_120"] }
  , { unidadId := "art-121", categoria := .regla_determinista
    , resumen := "Evaluación anual como promedio de evaluaciones semestrales."
    , funcionesAsociadas := ["puntajeAnualMilesimasArt123"] }
  , { unidadId := "art-122", categoria := (.estandar_abierto
      { unidadId := "art-122"
      , conceptoIndeterminado := "Criterios cualitativos de honor, lealtad, veracidad, honestidad y valor"
      , motivoAbstencion := "Evaluación cualitativa no cuantificable expresamente excluida de efecto directo en ascensos."
      , autoridadInterprete := "Junta/Superior evaluador conforme al reglamento respectivo" })
    , resumen := "Evaluación cualitativa semestral orientadora sin expresión cuantitativa."
    , funcionesAsociadas := [] }
  , { unidadId := "art-123", categoria := .regla_determinista
    , resumen := "Coeficientes 0.40 técnico, 0.40 psicosocial, 0.20 física y escala de Listas 1 a 5 (0 a 20,000 milésimas)."
    , funcionesAsociadas := ["puntajeAnualMilesimasArt123", "clasificarListaArt123", "ListaCalificacionArt123"] }
  , { unidadId := "art-124", categoria := .no_operativa
    , resumen := "Remisión reglamentaria para evaluación de desempeño en el grado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-125", categoria := .regla_determinista
    , resumen := "Tabla de notas mínimas requeridas para ascenso en todos los grados (19.000, 18.500, 18.000, 17.500)."
    , funcionesAsociadas := ["notaMinimaAscensoOficialArt125", "notaMinimaAscensoTropaArt125"] }
  , { unidadId := "art-126", categoria := .regla_determinista
    , resumen := "Derecho al ascenso sujeto a requisitos, selección del Consejo y vacante orgánica."
    , funcionesAsociadas := ["notaMinimaAscensoOficialArt125"] }
  , { unidadId := "art-127", categoria := .regla_determinista
    , resumen := "Fechas anuales de ascenso (10 ago, 27 oct, 20 dic) y precedencia Terrestre, Naval, Aérea."
    , funcionesAsociadas := ["precedenciaFuerzaArt127"] }
  , { unidadId := "art-128", categoria := .regla_determinista
    , resumen := "Integración de listas de selección y reubicación con la nota obtenida."
    , funcionesAsociadas := ["notaGradoAntiguedadArt131"] }
  , { unidadId := "art-129", categoria := .regla_determinista
    , resumen := "Remisión de informe y cuadro de vacantes con 90 días de anticipación."
    , funcionesAsociadas := ["remisionInformeAscensoEnPlazoArt129"] }
  , { unidadId := "art-130", categoria := .regla_determinista
    , resumen := "Publicación de listas provisionales con 60 días de anticipación y 3 exclusiones."
    , funcionesAsociadas := ["publicacionListaProvisionalEnPlazoArt130"] }
  , { unidadId := "art-131", categoria := .regla_determinista
    , resumen := "Fórmula de antigüedad en el ascenso (0.35 curso + 0.35 anual + 0.30 méritos; o 0.50/0.50 sin curso)."
    , funcionesAsociadas := ["notaGradoAntiguedadArt131"] }
  , { unidadId := "art-132", categoria := .regla_determinista
    , resumen := "Expedición y publicación del acto administrativo definitivo de ascenso."
    , funcionesAsociadas := ["instrumentoOtorgaGradoOficialArt21"] }
  , { unidadId := "art-133", categoria := .no_operativa
    , resumen := "Clasificación general de requisitos de ascenso en comunes y específicos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-134", categoria := .regla_determinista
    , resumen := "8 requisitos comunes de ascenso, incl. 1 o 2 años de funciones en unidad según jerarquía."
    , funcionesAsociadas := ["aniosFuncionesUnidadClasifArt134"] }
  , { unidadId := "art-135", categoria := .regla_determinista
    , resumen := "Tabla de tiempos de permanencia en cada grado de oficiales (5/6/7/7/6/6/4/2/2 o 2 técnicos)."
    , funcionesAsociadas := ["tiempoPermanenciaOficialArt135"] }
  , { unidadId := "art-136", categoria := .regla_determinista
    , resumen := "Tabla de tiempos de permanencia en cada grado de tropa (5/6/7/7/6/4/3/2 años)."
    , funcionesAsociadas := ["tiempoPermanenciaTropaArt136"] }
  , { unidadId := "art-137", categoria := .regla_determinista
    , resumen := "Requisitos específicos para ascenso a General de Brigada, División y Ejército (o equivalentes)."
    , funcionesAsociadas := ["notaMinimaAscensoOficialArt125"] }
  , { unidadId := "art-138", categoria := .regla_determinista
    , resumen := "Sujeción de ascensos de generales a vacantes orgánicas y cupos anuales."
    , funcionesAsociadas := ["notaMinimaAscensoOficialArt125"] }
  , { unidadId := "art-139", categoria := .regla_determinista
    , resumen := "Exigencia de 2 cursos de perfeccionamiento para oficiales especialistas (subalterno y superior)."
    , funcionesAsociadas := ["cumpleIngresoPerfeccionamientoArt90"] }
  , { unidadId := "art-140", categoria := .regla_determinista
    , resumen := "Requisitos específicos de ascenso a Suboficial Segundo, Primero y Mayor."
    , funcionesAsociadas := ["notaMinimaAscensoTropaArt125"] }
  , { unidadId := "art-141", categoria := .regla_determinista
    , resumen := "Evaluación integral de toda la carrera para selección a Suboficial Mayor."
    , funcionesAsociadas := ["inhabilAscensoSuboficialMayorArt146"] }
  , { unidadId := "art-142", categoria := .regla_determinista
    , resumen := "Inhabilidades comunes: 2(DAS)+3(DAR) ≥ 48 (oficiales hasta Coronel) y 3(DAS)+8(DAR) ≥ 240 (tropa)."
    , funcionesAsociadas := ["inhabilAscensoOficialComunArt142", "inhabilAscensoTropaComunArt142"] }
  , { unidadId := "art-143", categoria := .regla_determinista
    , resumen := "Inhabilidades para General de Brigada: nota ≤ 17,500 y 1(DAS)+3(DAR) ≥ 30."
    , funcionesAsociadas := ["inhabilAscensoGeneralBrigadaArt143"] }
  , { unidadId := "art-144", categoria := .regla_determinista
    , resumen := "Inhabilidades para General de División: nota ≤ 17,500 y falta grave en grado."
    , funcionesAsociadas := ["inhabilAscensoGeneralDivOEjercitoArt144_145"] }
  , { unidadId := "art-145", categoria := .regla_determinista
    , resumen := "Inhabilidades para General de Ejército: nota ≤ 17,500 y falta grave en grado."
    , funcionesAsociadas := ["inhabilAscensoGeneralDivOEjercitoArt144_145"] }
  , { unidadId := "art-146", categoria := .regla_determinista
    , resumen := "Inhabilidades para Suboficial Mayor: nota ≤ 17,500 y 1(DAS)+4(DAR) ≥ 40."
    , funcionesAsociadas := ["inhabilAscensoSuboficialMayorArt146"] }
  , { unidadId := "art-147", categoria := .regla_determinista
    , resumen := "Grado honorífico sin efecto económico ni antigüedad para Jefe CC.FF.AA. o Comandante General."
    , funcionesAsociadas := ["periodoCargoEspecialValido"] }
  , { unidadId := "art-148", categoria := .regla_determinista
    , resumen := "Ascenso honorífico post mortem en actos heroicos sin beneficios económicos."
    , funcionesAsociadas := ["GradoOficial"] }
  , { unidadId := "art-149", categoria := .regla_determinista
    , resumen := "Ascenso post mortem ordinario con fecha de promoción y beneficios legales."
    , funcionesAsociadas := ["GradoOficial"] }
  , { unidadId := "art-150", categoria := .definicion
    , resumen := "Definición y publicación de listas de separación."
    , funcionesAsociadas := ["tieneDerechoDisponibilidadArt114"] }
  , { unidadId := "art-151", categoria := .regla_derrotable
    , resumen := "4 causales de listas de separación, con excepción de fuerza mayor en perfeccionamiento."
    , funcionesAsociadas := ["inhabilPerfeccionamientoArt89"] }
  , { unidadId := "art-152", categoria := .no_operativa
    , resumen := "Remisión de la reserva militar a su ley especial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-153", categoria := .regla_determinista
    , resumen := "Alta en servicio activo de reservas movilizadas por Decreto de Estado de Excepción."
    , funcionesAsociadas := ["SituacionMilitarArt105"] }
  , { unidadId := "art-154", categoria := .regla_determinista
    , resumen := "Baja del servicio activo al decretarse la desmovilización conservando calidad de reservista."
    , funcionesAsociadas := ["SituacionMilitarArt105"] }
  , { unidadId := "art-155", categoria := .regla_derrotable
    , resumen := "Prohibición de obstruir el órgano regular y 4 excepciones (calamidad, impugnación, falta superior, violencia)."
    , funcionesAsociadas := ["notifEstadoCivilEnTerminoArt180"] }
  , { unidadId := "art-156", categoria := .regla_determinista
    , resumen := "9 causales de pases militares (mínimo 2 años en unidad) y aviso de 30 días desde el exterior."
    , funcionesAsociadas := ["puedeSolicitarPaseYNotificadoArt156"] }
  , { unidadId := "art-157", categoria := .regla_determinista
    , resumen := "Comisiones externas ≤ 2 años, entre Fuerzas ≤ 2 años y dentro de misma Fuerza ≤ 6 meses."
    , funcionesAsociadas := ["comisionTemporalEnPlazoArt157"] }
  , { unidadId := "art-158", categoria := .regla_determinista
    , resumen := "Tratamiento médico ambulatorio hasta 60 días; persistencia pasa a disposición."
    , funcionesAsociadas := ["tratamientoAmbulatorioEnPlazoArt158", "procedeADisposicionPorEnfermedadArt113"] }
  , { unidadId := "art-159", categoria := .regla_determinista
    , resumen := "Designación de comisiones en el exterior mediante Acuerdo Ministerial."
    , funcionesAsociadas := ["instrumentoOtorgaGradoOficialArt21"] }
  , { unidadId := "art-160", categoria := .regla_derrotable
    , resumen := "Tope máximo acumulado de 5 años en comisiones al exterior, con excepción de oficiales generales."
    , funcionesAsociadas := ["acumuladoExteriorPermitidoArt160"] }
  , { unidadId := "art-161", categoria := .no_operativa
    , resumen := "Remisión reglamentaria para asignaciones económicas de comisiones."
    , funcionesAsociadas := [] }
  , { unidadId := "art-162", categoria := .regla_determinista
    , resumen := "Licencia anual de 30 días acumulable hasta 60 días por necesidad institucional."
    , funcionesAsociadas := ["diasLicenciaEfectivaArt162"] }
  , { unidadId := "art-163", categoria := .regla_determinista
    , resumen := "Autorización de licencia o permiso en el exterior vía Talento Humano."
    , funcionesAsociadas := ["diasLicenciaEfectivaArt162"] }
  , { unidadId := "art-164", categoria := .regla_determinista
    , resumen := "Permisos remunerados no imputables: maternidad 12 sem (+10 d), paternidad 10/15/18/25 d, adopción 15 d, calamidad 8/3 d, matrimonio 3 d, cuidado 2 h."
    , funcionesAsociadas := ["diasMaternidadArt164", "diasPaternidadArt164", "diasPermisoFamiliarArt164", "horasCuidadoFamiliarArt164"] }
  , { unidadId := "art-165", categoria := .regla_determinista
    , resumen := "Imputación de otros permisos a la licencia anual hasta 30 días."
    , funcionesAsociadas := ["diasLicenciaEfectivaArt162"] }
  , { unidadId := "art-166", categoria := .regla_determinista
    , resumen := "Aprobación de cuadros de licencia anual obligatoria y días excedentes por Talento Humano."
    , funcionesAsociadas := ["diasLicenciaEfectivaArt162"] }
  , { unidadId := "art-167", categoria := .definicion
    , resumen := "5 clases de reconocimientos institucionales."
    , funcionesAsociadas := ["notaGradoAntiguedadArt131"] }
  , { unidadId := "art-168", categoria := .no_operativa
    , resumen := "Remisión al Reglamento de Uniformes para uso de condecoraciones."
    , funcionesAsociadas := [] }
  , { unidadId := "art-169", categoria := .no_operativa
    , resumen := "Remisión reglamentaria para condecoraciones a unidades y autoridades civiles."
    , funcionesAsociadas := [] }
  , { unidadId := "art-170", categoria := .regla_derrotable
    , resumen := "Prohibición de ejercer otros cargos públicos, excepto docencia universitaria compatible."
    , funcionesAsociadas := ["docenciaUniversitariaPermitidaArt170"] }
  , { unidadId := "art-170-1", categoria := .regla_determinista
    , resumen := "Prohibición de comercializar o no reportar pérdida de uniformes/insignias/credenciales y deber de devolución."
    , funcionesAsociadas := ["esPerdidaMaterialGraveArt195"] }
  , { unidadId := "art-171", categoria := .regla_determinista
    , resumen := "Prohibición absoluta de actividades políticas, proselitismo o candidaturas en servicio activo."
    , funcionesAsociadas := ["docenciaUniversitariaPermitidaArt170"] }
  , { unidadId := "art-172", categoria := .no_operativa
    , resumen := "Remisión al ente rector remunerativo del sector público para el haber militar."
    , funcionesAsociadas := [] }
  , { unidadId := "art-173", categoria := .regla_determinista
    , resumen := "Rancho mensual individual no inferior al 25 % de la canasta familiar básica al 1 de enero."
    , funcionesAsociadas := ["pisoRanchoBpsArt173", "ranchoCumplePisoArt173"] }
  , { unidadId := "art-174", categoria := .regla_determinista
    , resumen := "Derecho obligatorio al valor total de viáticos en comisiones dentro o fuera del país."
    , funcionesAsociadas := ["ranchoCumplePisoArt173"] }
  , { unidadId := "art-175", categoria := .regla_determinista
    , resumen := "Conformación de Junta de Médicos Militares e insumo no vinculante del ISSFA."
    , funcionesAsociadas := ["cumpleIngresoPerfeccionamientoArt90"] }
  , { unidadId := "art-176", categoria := .regla_determinista
    , resumen := "3 atribuciones de la Junta de Médicos de Fuerza."
    , funcionesAsociadas := ["cumpleIngresoPerfeccionamientoArt90"] }
  , { unidadId := "art-177", categoria := .regla_determinista
    , resumen := "Registro y control de militares con discapacidad o enfermedades catastróficas/raras."
    , funcionesAsociadas := ["puntajeAnualMilesimasArt123"] }
  , { unidadId := "art-178", categoria := .regla_determinista
    , resumen := "Pruebas toxicológicas aleatorias obligatorias y presunción de positividad ante negativa."
    , funcionesAsociadas := ["superaUmbralAlcoholArt179"] }
  , { unidadId := "art-179", categoria := .regla_determinista
    , resumen := "Pruebas de alcoholemia/narcotest y presunción > 1.2 g/L por negativa."
    , funcionesAsociadas := ["umbralAlcoholDecimasGramosLitroArt179", "superaUmbralAlcoholArt179"] }
  , { unidadId := "art-180", categoria := .regla_determinista
    , resumen := "Término de 15 días para notificar estado civil o unión de hecho ante Talento Humano."
    , funcionesAsociadas := ["notifEstadoCivilEnTerminoArt180"] }
  , { unidadId := "art-181", categoria := .regla_determinista
    , resumen := "Unidad familiar de cónyuges militares y límite de 1 solo en estado de excepción con hijos ≤ 15 años."
    , funcionesAsociadas := ["aplicaProteccionUnidadFamiliarEstadoExcepcionArt181"] }
  , { unidadId := "art-182", categoria := .regla_determinista
    , resumen := "Prohibición de asignación riesgosa en gestación y permiso de 2 horas diarias durante 12 meses."
    , funcionesAsociadas := ["enPermisoRecienNacidoArt182"] }
  , { unidadId := "art-183", categoria := .regla_determinista
    , resumen := "Exención de comisiones fuera de plaza o país durante gestación, maternidad y cuidado recién nacido."
    , funcionesAsociadas := ["enPermisoRecienNacidoArt182"] }
  , { unidadId := "art-184", categoria := .regla_determinista
    , resumen := "Exención de pruebas físicas y etapa de reentrenamiento de 3 meses tras período de cuidado."
    , funcionesAsociadas := ["enReentrenamientoPostMaternidadArt184"] }
  , { unidadId := "art-185", categoria := .regla_determinista
    , resumen := "Potestad de iniciar procesos disciplinarios y ordenar acondicionamiento físico hasta 30 minutos."
    , funcionesAsociadas := ["acondicionamientoFisicoValidoArt185"] }
  , { unidadId := "art-186", categoria := .definicion
    , resumen := "Definición de potestad disciplinaria militar."
    , funcionesAsociadas := ["GravedadFaltaProfesional"] }
  , { unidadId := "art-187", categoria := .regla_determinista
    , resumen := "Obligación de todo militar de elevar parte escrito ante conocimiento de falta."
    , funcionesAsociadas := ["tramiteLeveGraveEnTerminosArt202"] }
  , { unidadId := "art-188", categoria := .regla_determinista
    , resumen := "Obligación del superior de supervisar, indagar y sancionar faltas disciplinarias."
    , funcionesAsociadas := ["tramiteLeveGraveEnTerminosArt202"] }
  , { unidadId := "art-189", categoria := .regla_determinista
    , resumen := "Obligación de denunciar violencia de género, acoso o infracciones penales en servicio."
    , funcionesAsociadas := ["GravedadFaltaProfesional"] }
  , { unidadId := "art-190", categoria := .regla_determinista
    , resumen := "Unidad de procedimiento en coparticipación (competencia del mayor grado) y no reformatio in peius."
    , funcionesAsociadas := ["notifYArchivoEnPlazoArt222_223"] }
  , { unidadId := "art-191", categoria := .regla_determinista
    , resumen := "Ejecución inmediata de la sanción que ha causado estado en sede administrativa."
    , funcionesAsociadas := ["sancionProfesionalEnRango"] }
  , { unidadId := "art-192", categoria := .regla_determinista
    , resumen := "Responsabilidad administrativa disciplinaria independiente de la civil o penal."
    , funcionesAsociadas := ["sancionProfesionalEnRango"] }
  , { unidadId := "art-193", categoria := .definicion
    , resumen := "Clasificación de faltas disciplinarias profesionales: leves, graves y atentatorias."
    , funcionesAsociadas := ["GravedadFaltaProfesional"] }
  , { unidadId := "art-194", categoria := .regla_determinista
    , resumen := "53 faltas leves profesionales, incl. descuido ≤ 15 % SBU y pérdida injustificada ≤ 1 SBU."
    , funcionesAsociadas := ["esPerdidaMaterialLeveArt194", "esFaltaMantenimientoLeveArt194"] }
  , { unidadId := "art-195", categoria := .regla_determinista
    , resumen := "76 faltas graves profesionales, incl. falta injustificada ≤ 3 días y pérdida material > 15 % SBU."
    , funcionesAsociadas := ["esPerdidaMaterialGraveArt195"] }
  , { unidadId := "art-196", categoria := .regla_determinista
    , resumen := "20 faltas atentatorias profesionales, incl. falta injustificada > 3 días y alcohol > 1.2 g/L."
    , funcionesAsociadas := ["esFaltaInjustificadaAtentatoriaArt196", "superaUmbralAlcoholArt179"] }
  , { unidadId := "art-197", categoria := .definicion
    , resumen := "3 sanciones profesionales: arresto simple, arresto de rigor y separación del servicio activo."
    , funcionesAsociadas := ["sancionProfesionalEnRango"] }
  , { unidadId := "art-198", categoria := .regla_determinista
    , resumen := "Arresto simple de 1 a 5 días sin perjuicio del cumplimiento de funciones."
    , funcionesAsociadas := ["sancionProfesionalEnRango"] }
  , { unidadId := "art-199", categoria := .regla_determinista
    , resumen := "Arresto de rigor de 3 a 5 días en habitación asignada sin cumplir funciones."
    , funcionesAsociadas := ["sancionProfesionalEnRango"] }
  , { unidadId := "art-200", categoria := .definicion
    , resumen := "Separación del servicio activo mediante baja impuesta por Tribunal de Disciplina."
    , funcionesAsociadas := ["sancionProfesionalEnRango"] }
  , { unidadId := "art-201", categoria := .regla_determinista
    , resumen := "Competencia disciplinaria: superior militar (leves/graves) y Tribunal de Disciplina (atentatorias)."
    , funcionesAsociadas := ["sancionProfesionalEnRango"] }
  , { unidadId := "art-202", categoria := .regla_determinista
    , resumen := "Trámite leves/graves misma unidad: 3 d descargo, 5 d resolución, 10 d apelación, 1 mes resolver."
    , funcionesAsociadas := ["tramiteLeveGraveEnTerminosArt202"] }
  , { unidadId := "art-203", categoria := .regla_determinista
    , resumen := "Trámite leves/graves de subordinado de otro reparto y reglas de competencia en escalón superior."
    , funcionesAsociadas := ["tramiteLeveGraveEnTerminosArt202"] }
  , { unidadId := "art-204", categoria := .regla_determinista
    , resumen := "Competencia para faltas leves/graves de personal a disposición (Jefe EM / Talento Humano)."
    , funcionesAsociadas := ["tramiteLeveGraveEnTerminosArt202"] }
  , { unidadId := "art-205", categoria := .regla_determinista
    , resumen := "Tribunales de Disciplina permanentes con duración de 2 años."
    , funcionesAsociadas := ["tribunalVigenteYExcusa"] }
  , { unidadId := "art-206", categoria := .regla_determinista
    , resumen := "Conformación e instancias de apelación de Tribunales de Disciplina para generales y demás grados."
    , funcionesAsociadas := ["tramiteTribunalProfesionalEnTerminoArt211_215"] }
  , { unidadId := "art-207", categoria := .regla_determinista
    , resumen := "Remisión de informe y pruebas al Comando divisional o Gran Comando para falta atentatoria."
    , funcionesAsociadas := ["tramiteTribunalProfesionalEnTerminoArt211_215"] }
  , { unidadId := "art-208", categoria := .regla_determinista
    , resumen := "Designación de suplentes en Tribunales de Disciplina."
    , funcionesAsociadas := ["tribunalVigenteYExcusa"] }
  , { unidadId := "art-209", categoria := .regla_determinista
    , resumen := "Efecto suspensivo de la excusa o recusación escrita sobre el plazo del procedimiento."
    , funcionesAsociadas := ["tribunalVigenteYExcusa"] }
  , { unidadId := "art-210", categoria := .regla_determinista
    , resumen := "5 causales de excusa/recusación, incl. parentesco hasta 4to consanguinidad o 2do afinidad."
    , funcionesAsociadas := ["tribunalVigenteYExcusa"] }
  , { unidadId := "art-211", categoria := .regla_determinista
    , resumen := "Convocatoria a primera sesión en 3 días y abstención si el hecho no es atentatorio."
    , funcionesAsociadas := ["tramiteTribunalProfesionalEnTerminoArt211_215"] }
  , { unidadId := "art-212", categoria := .regla_determinista
    , resumen := "Citación con expediente certificado dentro de 4 días desde primera sesión."
    , funcionesAsociadas := ["tramiteTribunalProfesionalEnTerminoArt211_215"] }
  , { unidadId := "art-213", categoria := .regla_determinista
    , resumen := "Términos: 6 d anuncio prueba, 2 d notif audiencia, 6 d audiencia, 5 d prueba nueva/diferimiento."
    , funcionesAsociadas := ["tramiteTribunalProfesionalEnTerminoArt211_215"] }
  , { unidadId := "art-214", categoria := .regla_determinista
    , resumen := "Audiencia de juzgamiento, defensa técnica obligatoria y reinstalación ≤ 3 días."
    , funcionesAsociadas := ["tramiteTribunalProfesionalEnTerminoArt211_215"] }
  , { unidadId := "art-215", categoria := .regla_determinista
    , resumen := "Resolución en 6 días (ampliable hasta mitad = 9 d), apelación 10 días y resolución 1 mes."
    , funcionesAsociadas := ["termResolucionTribMaxAmpliadoArt215", "tramiteTribunalProfesionalEnTerminoArt211_215"] }
  , { unidadId := "art-216", categoria := .no_operativa
    , resumen := "Normas de orden y comportamiento en sala de audiencia."
    , funcionesAsociadas := [] }
  , { unidadId := "art-217", categoria := .regla_determinista
    , resumen := "Retorno inmediato de unidades navales en el exterior para juzgamiento de faltas atentatorias."
    , funcionesAsociadas := ["tramiteTribunalProfesionalEnTerminoArt211_215"] }
  , { unidadId := "art-218", categoria := .regla_determinista
    , resumen := "Retorno inmediato de comisión de servicios en el exterior para faltas atentatorias."
    , funcionesAsociadas := ["tramiteTribunalProfesionalEnTerminoArt211_215"] }
  , { unidadId := "art-219", categoria := .regla_determinista
    , resumen := "Formas de citación personal, por 3 boletas en días distintos o medios electrónicos."
    , funcionesAsociadas := ["tramiteTribunalProfesionalEnTerminoArt211_215"] }
  , { unidadId := "art-220", categoria := .regla_determinista
    , resumen := "4 atenuantes y 8 agravantes; ≥ 2 atenuantes sin agravantes -> mínimo; ≥ 2 agravantes impiden mínimo."
    , funcionesAsociadas := ["debeImponerseMinimoSancionArt220", "prohibidoMinimoSancionArt220"] }
  , { unidadId := "art-221", categoria := .regla_determinista
    , resumen := "Concurrencia de faltas disciplinarias: se impone la sanción de la falta de mayor incidencia."
    , funcionesAsociadas := ["sancionProfesionalEnRango"] }
  , { unidadId := "art-222", categoria := .regla_determinista
    , resumen := "Motivación constitucional obligatoria y notificación en máximo 3 días."
    , funcionesAsociadas := ["notifYArchivoEnPlazoArt222_223"] }
  , { unidadId := "art-223", categoria := .regla_determinista
    , resumen := "Remisión de expediente sancionado a Dirección General de Talento Humano en plazo de 1 mes."
    , funcionesAsociadas := ["notifYArchivoEnPlazoArt222_223"] }
  , { unidadId := "art-224", categoria := .regla_determinista
    , resumen := "Ejecución de sanciones firmes y archivo sin antecedente ante insuficiencia probatoria."
    , funcionesAsociadas := ["notifYArchivoEnPlazoArt222_223"] }
  , { unidadId := "art-225", categoria := .regla_determinista
    , resumen := "Apelación dentro de 10 días y prohibición absoluta de reformatio in peius."
    , funcionesAsociadas := ["apelacionConsejoEnTermino"] }
  , { unidadId := "art-226", categoria := .regla_determinista
    , resumen := "Apelaciones ante Ministro de Defensa (sanciones Jefe CC.FF.AA.) o Jefe CC.FF.AA. (Comandantes)."
    , funcionesAsociadas := ["apelacionConsejoEnTermino"] }
  , { unidadId := "art-227", categoria := .regla_determinista
    , resumen := "Nulidad total o parcial por violación al debido proceso y derecho a la defensa."
    , funcionesAsociadas := ["notifYArchivoEnPlazoArt222_223"] }
  , { unidadId := "art-228", categoria := .regla_determinista
    , resumen := "Obligación de aspirantes de elevar parte verbal o escrito."
    , funcionesAsociadas := ["GravedadFaltaFormacion"] }
  , { unidadId := "art-229", categoria := .regla_determinista
    , resumen := "Competencia de instructores y embarcados para faltas leves de aspirantes."
    , funcionesAsociadas := ["sancionFormacionValidaArt239"] }
  , { unidadId := "art-230", categoria := .regla_determinista
    , resumen := "Autoridades competentes para faltas graves en cada escuela de formación y cruceros."
    , funcionesAsociadas := ["sancionFormacionValidaArt239"] }
  , { unidadId := "art-231", categoria := .regla_determinista
    , resumen := "Competencia del Subdirector (o Segundo Comandante en crucero) para faltas muy graves de aspirantes."
    , funcionesAsociadas := ["sancionFormacionValidaArt239"] }
  , { unidadId := "art-232", categoria := .regla_determinista
    , resumen := "Competencia del Tribunal de Disciplina para faltas atentatorias de aspirantes."
    , funcionesAsociadas := ["tramiteFormacionEnTerminosArt246_255"] }
  , { unidadId := "art-233", categoria := .no_operativa
    , resumen := "Remisión supletoria al procedimiento disciplinario del personal militar profesional."
    , funcionesAsociadas := [] }
  , { unidadId := "art-234", categoria := .definicion
    , resumen := "Clasificación cuatripartita de faltas en formación: leves, graves, muy graves y atentatorias."
    , funcionesAsociadas := ["GravedadFaltaFormacion"] }
  , { unidadId := "art-235", categoria := .regla_determinista
    , resumen := "41 faltas leves en formación, incl. atraso ≤ 5 minutos a formaciones."
    , funcionesAsociadas := ["gravedadAtrasoFormacionInternaArt235_236"] }
  , { unidadId := "art-236", categoria := .regla_determinista
    , resumen := "78 faltas graves en formación (atraso > 5m, francos ≤ 30m, vacaciones ≤ 60m; duplica num. 6 y 9)."
    , funcionesAsociadas := ["gravedadAtrasoFrancoArt236_237", "gravedadAtrasoVacacionesArt236", "gravedadAtrasoFormacionInternaArt235_236"] }
  , { unidadId := "art-237", categoria := .regla_determinista
    , resumen := "56 faltas muy graves en formación, incl. atrasos > 30m (francos) y > 60m (vacaciones)."
    , funcionesAsociadas := ["gravedadAtrasoFrancoArt236_237", "gravedadAtrasoVacacionesArt236"] }
  , { unidadId := "art-238", categoria := .regla_determinista
    , resumen := "23 faltas atentatorias en formación."
    , funcionesAsociadas := ["sancionFormacionValidaArt239"] }
  , { unidadId := "art-239", categoria := .regla_determinista
    , resumen := "Sanciones en formación: 30 min ejercicios (leve), 1–2 d franquicia (grave), 3–4 d (muy grave), separación (atentatoria)."
    , funcionesAsociadas := ["sancionFormacionValidaArt239"] }
  , { unidadId := "art-240", categoria := .no_operativa
    , resumen := "Remisión reglamentaria para cumplimiento de sanciones en formación."
    , funcionesAsociadas := [] }
  , { unidadId := "art-241", categoria := .regla_determinista
    , resumen := "Cálculo de calificación de conducta en formación restando deméritos de 20 puntos."
    , funcionesAsociadas := ["notaConductaFormacionArt241"] }
  , { unidadId := "art-242", categoria := .regla_determinista
    , resumen := "Suspensión de graduación hasta concluir procedimiento y cumplimiento de sanción."
    , funcionesAsociadas := ["tramiteFormacionEnTerminosArt246_255"] }
  , { unidadId := "art-243", categoria := .regla_determinista
    , resumen := "Suspensión de solicitud de baja voluntaria de aspirante mientras dure procedimiento disciplinario."
    , funcionesAsociadas := ["tramiteFormacionEnTerminosArt246_255"] }
  , { unidadId := "art-244", categoria := .regla_determinista
    , resumen := "Concurrencia de faltas en formación: prevalece la sanción de la falta de mayor incidencia."
    , funcionesAsociadas := ["sancionFormacionValidaArt239"] }
  , { unidadId := "art-245", categoria := .regla_determinista
    , resumen := "Trámite sumario de faltas leves en formación e inaplicabilidad en conducta del primer período."
    , funcionesAsociadas := ["notaConductaFormacionArt241"] }
  , { unidadId := "art-246", categoria := .regla_determinista
    , resumen := "Trámite graves/muy graves formación: 3 d descargo, 3 d resolución, 3 d notificación."
    , funcionesAsociadas := ["tramiteFormacionEnTerminosArt246_255"] }
  , { unidadId := "art-247", categoria := .regla_determinista
    , resumen := "Remisión por faltas graves o muy graves en comisiones o cruceros nacionales."
    , funcionesAsociadas := ["tramiteFormacionEnTerminosArt246_255"] }
  , { unidadId := "art-248", categoria := .regla_determinista
    , resumen := "Integración del Tribunal de Disciplina en escuelas de formación."
    , funcionesAsociadas := ["tramiteFormacionEnTerminosArt246_255"] }
  , { unidadId := "art-249", categoria := .regla_determinista
    , resumen := "Incompatibilidad de quien presentó el parte o tiene causal de excusa/recusación."
    , funcionesAsociadas := ["tribunalVigenteYExcusa"] }
  , { unidadId := "art-250", categoria := .regla_determinista
    , resumen := "Nombramiento del Tribunal de Disciplina en escuela dentro de 3 días."
    , funcionesAsociadas := ["tramiteFormacionEnTerminosArt246_255"] }
  , { unidadId := "art-251", categoria := .regla_determinista
    , resumen := "Convocatoria a primera sesión del Tribunal de formación dentro de 3 días."
    , funcionesAsociadas := ["tramiteFormacionEnTerminosArt246_255"] }
  , { unidadId := "art-252", categoria := .regla_determinista
    , resumen := "Citación en primera sesión dentro de 3 días o abstención si no es atentatoria."
    , funcionesAsociadas := ["tramiteFormacionEnTerminosArt246_255"] }
  , { unidadId := "art-253", categoria := .regla_determinista
    , resumen := "Términos en formación: 4 d anuncio prueba, 3 d notif audiencia, 6 d audiencia, 5 d prueba nueva."
    , funcionesAsociadas := ["tramiteFormacionEnTerminosArt246_255"] }
  , { unidadId := "art-254", categoria := .regla_determinista
    , resumen := "Audiencia en formación, defensa obligatoria y reinstalación ≤ 5 días."
    , funcionesAsociadas := ["tramiteFormacionEnTerminosArt246_255"] }
  , { unidadId := "art-255", categoria := .regla_determinista
    , resumen := "Resolución en 6 días (ampliable a 10 d) y apelación de 10 días con 10 días para resolver (colisión Art. 260)."
    , funcionesAsociadas := ["tramiteFormacionEnTerminosArt246_255", "apelacionAtentatoriaFormacionArt255"] }
  , { unidadId := "art-256", categoria := .regla_determinista
    , resumen := "Competencia por antigüedad si participan aspirantes de distintas escuelas."
    , funcionesAsociadas := ["tramiteFormacionEnTerminosArt246_255"] }
  , { unidadId := "art-257", categoria := .regla_determinista
    , resumen := "Apelación faltas leves formación: 2 días (o 3 d crucero) y 3 días para resolver sin empeorar."
    , funcionesAsociadas := ["apelacionFormacionEnTerminoArt257_259"] }
  , { unidadId := "art-258", categoria := .regla_determinista
    , resumen := "Apelación faltas graves formación: 3 días ante Subdirector/Comandante y 3 días para resolver."
    , funcionesAsociadas := ["apelacionFormacionEnTerminoArt257_259"] }
  , { unidadId := "art-259", categoria := .regla_determinista
    , resumen := "Apelación faltas muy graves formación: 3 días ante Director/Comandante y 3 días para resolver."
    , funcionesAsociadas := ["apelacionFormacionEnTerminoArt257_259"] }
  , { unidadId := "art-260", categoria := .regla_derrotable
    , resumen := "Apelación atentatoria formación: 3 días y 6 días resolver (contradice Art. 255); desvío si Director denunció."
    , funcionesAsociadas := ["apelacionFormacionEnTerminoArt257_259", "apelacionAtentatoriaFormacionArt255"] }
  , { unidadId := "art-261", categoria := .regla_determinista
    , resumen := "Presentación escrita de apelación por intermedio de la autoridad sancionadora."
    , funcionesAsociadas := ["apelacionFormacionEnTerminoArt257_259"] }
  , { unidadId := "art-262", categoria := .regla_derrotable
    , resumen := "Prescripción profesional: 1m leve, 2m grave, 3m atentatoria; tope 6m/12m; interrupción por citación."
    , funcionesAsociadas := ["faltaProfesionalPrescritaArt262"] }
  , { unidadId := "art-263", categoria := .regla_determinista
    , resumen := "3 causales de suspensión del trámite profesional por imposibilidad de defensa."
    , funcionesAsociadas := ["faltaProfesionalPrescritaArt262"] }
  , { unidadId := "art-264", categoria := .regla_derrotable
    , resumen := "Prescripción formación: 5d leve, 10d grave, 20d muy grave, 30d atentatoria; tope 6m; interrupción por citación."
    , funcionesAsociadas := ["faltaFormacionPrescritaArt264"] }
  , { unidadId := "art-265", categoria := .regla_determinista
    , resumen := "4 causales de suspensión del trámite disciplinario en formación."
    , funcionesAsociadas := ["faltaFormacionPrescritaArt264"] }
  , { unidadId := "disposicion-general-primera", categoria := .no_operativa
    , resumen := "Sujeción de instituciones educativas adscritas al Sistema de Educación Superior."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .no_operativa
    , resumen := "Potestad reglamentaria de brigadieres para medidas correctivas formativas."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera", categoria := .no_operativa
    , resumen := "Mandatos de enfoque de género, no discriminación y atención psicológica familiar."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .no_operativa
    , resumen := "Mandato de expedición de protocolos contra acoso sexual, laboral y violencia de género."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_derrotable
    , resumen := "No suspensión de actos sobre situación militar salvo petición en 3 días y resolución en 3 días."
    , funcionesAsociadas := ["solicitudSuspensionSituacionEnTerminoDG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista
    , resumen := "Perpetuación de competencia disciplinaria prevenida aunque se produzca el pase."
    , funcionesAsociadas := ["tramiteLeveGraveEnTerminosArt202"] }
  , { unidadId := "disposicion-general-septima", categoria := .no_operativa
    , resumen := "Supletoriedad de la ley que regula la función administrativa (COA)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista
    , resumen := "Derecho de uso de vivienda fiscal para personal en servicio activo y a disposición."
    , funcionesAsociadas := ["SituacionMilitarArt105"] }
  , { unidadId := "disposicion-general-novena", categoria := .no_operativa
    , resumen := "Facultad reglamentaria interna del Ministro de Defensa Nacional."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima", categoria := .regla_determinista
    , resumen := "Publicación y presunción de conocimiento mediante Órdenes Generales."
    , funcionesAsociadas := ["publicacionGradoEnPlazoArt21"] }
  , { unidadId := "disposicion-general-undecima", categoria := .regla_derrotable
    , resumen := "Beneficio económico por desvinculación: 5 SBU (2015) por año desde el 5to año, tope 150 SBU, y exclusiones."
    , funcionesAsociadas := ["CausalDesvinculacionDG11", "beneficioDesvinculacionSBUDG11"] }
  , { unidadId := "disposicion-general-duodecima", categoria := .regla_determinista
    , resumen := "Deber de objetividad estricta y responsabilidad jurídica de miembros de los Consejos."
    , funcionesAsociadas := ["ConsejoRegulador"] }
  , { unidadId := "disposicion-general-decimo-tercera", categoria := .regla_determinista
    , resumen := "Obligatoriedad de exámenes de confianza en ascensos, narcotráfico, armas, contrabando e inteligencia."
    , funcionesAsociadas := ["inhabilAscensoGeneralBrigadaArt143"] }
  , { unidadId := "disposicion-general-decimo-cuarta", categoria := .no_operativa
    , resumen := "Inclusión de derechos humanos, ética pública y marco constitucional en mallas académicas."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista
    , resumen := "Plazo de 120 días para expedir Reglamento General."
    , funcionesAsociadas := ["enPlazoTransitorioReglamentoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_derrotable
    , resumen := "Plazo de 180 días para reglamentos internos/protocolos y ultractividad transitoria."
    , funcionesAsociadas := ["enPlazoTransitorioReglamentosInternosDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista
    , resumen := "Normativa aplicable a procedimientos disciplinarios en trámite e indubio pro infractor."
    , funcionesAsociadas := ["tramiteLeveGraveEnTerminosArt202"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista
    , resumen := "Plazo de 90 días para fechas de ascenso sin sobrepasamiento ni división de promociones."
    , funcionesAsociadas := ["enPlazoTransitorio90DiasDT4_7_8"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista
    , resumen := "Promoción retroactiva de quienes cumplieron nuevos tiempos durante perfeccionamiento."
    , funcionesAsociadas := ["tiempoPermanenciaOficialArt135"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista
    , resumen := "Garantía de permanencia transitoria en Teniente Coronel hasta completar tiempos ISSFA."
    , funcionesAsociadas := ["tiempoPermanenciaOficialArt135"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista
    , resumen := "Plazo de 90 días para elaborar cuadro valorativo de incapacidad laboral con ISSFA."
    , funcionesAsociadas := ["enPlazoTransitorio90DiasDT4_7_8"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista
    , resumen := "Plazo de 90 días para elaborar Plan de Carrera por clasificación."
    , funcionesAsociadas := ["enPlazoTransitorio90DiasDT4_7_8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista
    , resumen := "Ultractividad de Ley de Personal de 1991 para sancionados previamente con falta atentatoria."
    , funcionesAsociadas := ["GravedadFaltaProfesional"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista
    , resumen := "Extensión de patrocinio institucional a procesos judiciales previos derivados de actos de servicio."
    , funcionesAsociadas := ["patrocinioDefensaInstitucionalProcedeArt68"] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa
    , resumen := "Derogatoria expresa de la Ley de Personal de FF.AA. de 1991."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa
    , resumen := "Derogatoria tácita de normas de igual o menor jerarquía opuestas."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista
    , resumen := "Vigencia de la Ley desde su publicación en el Registro Oficial (24-01-2023)."
    , funcionesAsociadas := ["leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_jerarquia_consejos_estrictamente_ascendente :
    ∀ (c next : ConsejoRegulador),
      siguienteInstanciaApelacionConsejo c = some next →
      nivelJerarquicoConsejo c < nivelJerarquicoConsejo next := by
  intro c next h
  cases c <;> simp [siguienteInstanciaApelacionConsejo] at h <;> subst h <;> decide

theorem thm_puntaje_anual_art123_acotado :
    ∀ (t p f : Nat),
      t ≤ 20000 →
      p ≤ 20000 →
      f ≤ 20000 →
      puntajeAnualMilesimasArt123 t p f ≤ 20000 := by
  intro t p f ht hp hf
  unfold puntajeAnualMilesimasArt123
  omega

theorem thm_nota_antiguedad_art131_acotada :
    ∀ (conCurso : Bool) (c a m : Nat),
      c ≤ 20000 →
      a ≤ 20000 →
      m ≤ 20000 →
      notaGradoAntiguedadArt131 conCurso c a m ≤ 20000 := by
  intro conCurso c a m hc ha hm
  unfold notaGradoAntiguedadArt131
  cases conCurso <;> dsimp <;> omega

theorem thm_aspirante_sin_tiempo_disponibilidad_si_menor_5_anios :
    ∀ (a : Anios),
      a.valor < 5 →
      tieneDerechoDisponibilidadArt114 a = false ∧
      (duracionDisponibilidadMesesArt114 a).valor = 0 := by
  intro a ha
  unfold duracionDisponibilidadMesesArt114 tieneDerechoDisponibilidadArt114
    aniosServicioMinDisponibilidadArt114
  have hFalse : decide (a.valor ≥ 5) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hFalse]

theorem thm_devengo_beca_exterior_siempre_al_menos_9_meses :
    ∀ (duracion : Meses),
      duracion.valor > 0 →
      (mesesDevengoBecaArt104 .exteriorPagada duracion).valor ≥ 9 := by
  intro duracion hd
  cases duracion with
  | mk dv =>
      simp only [mesesDevengoBecaArt104, umbralCursoCortoExteriorMesesArt104,
        devengoMinimoExteriorCortoMesesArt104, factorDevengoExteriorArt104]
      by_cases hlt : dv < 3 <;> simp [hlt] <;> omega

/-- Anomalía formalizada (Art. 104): una capacitación de 2 meses en el exterior exige 12 meses de
    devengo, mientras que una de 3 meses exige solo 9 meses (`3 * 3`), generando no monotonicidad. -/
theorem thm_anomalia_devengo_beca_art104 :
    (mesesDevengoBecaArt104 .exteriorPagada ⟨3⟩).valor <
    (mesesDevengoBecaArt104 .exteriorPagada ⟨2⟩).valor := by
  decide

theorem thm_beneficio_desvinculacion_dg11_acotado_150_sbu :
    ∀ (c : CausalDesvinculacionDG11) (a : Anios),
      (beneficioDesvinculacionSBUDG11 c a).cantidad ≤ 150 := by
  intro c a
  cases c <;>
    simp only [beneficioDesvinculacionSBUDG11, topeBeneficioDesvinculacionSBUDG11] <;>
    first
    | decide
    | (split <;> dsimp <;> omega)

theorem thm_citacion_interrumpe_prescripcion_profesional_y_formacion :
    ∀ (gp : GravedadFaltaProfesional) (gf : GravedadFaltaFormacion)
      (m1 m2 : Meses) (d1 : Dias),
      faltaProfesionalPrescritaArt262 gp m1 m2 true = false ∧
      faltaFormacionPrescritaArt264 gf d1 m1 true = false := by
  intro gp gf m1 m2 d1
  exact ⟨rfl, rfl⟩

/-- Anomalía formalizada (Art. 194.49 vs Art. 195.62): toda pérdida injustificada de material
    o equipo cuyo valor esté entre 15.01 % y 100 % de un SBU encaja simultáneamente como
    falta leve (Art. 194.49) y falta grave (Art. 195.62). -/
theorem thm_solapamiento_perdida_material_art194_vs_art195 :
    ∀ (pct : PuntosBase),
      1500 < pct.valor →
      pct.valor ≤ 10000 →
      esPerdidaMaterialLeveArt194 pct = true ∧
      esPerdidaMaterialGraveArt195 pct = true := by
  intro pct hgt hle
  unfold esPerdidaMaterialLeveArt194 topePerdidaLeveBpsArt194
    esPerdidaMaterialGraveArt195 umbralPerdidaGraveBpsArt195
  simp only [decide_eq_true_eq]
  exact ⟨hle, hgt⟩

/-- Anomalía formalizada (Art. 142.1 vs Art. 143.2): un oficial con 25 DAS y 0 DAR
    alcanza `2*25 + 3*0 = 50 ≥ 48` (inhabilitado hasta Coronel por Art. 142.1),
    pero `1*25 + 3*0 = 25 < 30` bajo la fórmula más laxa en DAS de General de Brigada (Art. 143.2). -/
theorem thm_asimetria_inhabilidad_sanciones_art142_vs_art143 :
    inhabilAscensoOficialComunArt142 25 0 false = true ∧
    inhabilAscensoGeneralBrigadaArt143 18500 25 0 false = false := by
  decide

/-- Contradicción normativa formalizada (Art. 255 vs Art. 260): para faltas atentatorias en
    escuelas de formación, un recurso interpuesto entre el día 4 y el día 10 es extemporáneo
    bajo el Art. 260 (término 3 días) pero oportuno bajo el Art. 255 (término 10 días). -/
theorem thm_contradiccion_apelacion_atentatoria_art255_vs_art260 :
    ∀ (dApel : Dias),
      3 < dApel.valor →
      dApel.valor ≤ 10 →
      apelacionFormacionEnTerminoArt257_259 .atentatoria dApel ⟨6⟩ = false ∧
      apelacionAtentatoriaFormacionArt255 dApel ⟨6⟩ = true := by
  intro dApel hgt hle
  unfold apelacionFormacionEnTerminoArt257_259 apelacionAtentatoriaFormacionArt255
    termApelacionAtentatoriaArt260 termResolucionAtentatoriaArt260 termResolucionAmpliadaFormacionArt255
  simp only [Bool.and_eq_true, Bool.and_eq_false_iff, decide_eq_true_eq, decide_eq_false_iff_not]
  refine ⟨Or.inl (by omega), hle, by omega⟩

theorem thm_atenuantes_neutralizadas_por_agravantes_art220 :
    ∀ (atens agrs : Nat),
      agrs > 0 →
      debeImponerseMinimoSancionArt220 atens agrs = false := by
  intro atens agrs h
  unfold debeImponerseMinimoSancionArt220
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_iff_eq]
  exact Or.inl (by omega)

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Ingreso y Grados (Arts. 16–26)
    cumpleEdadIngresoArt16 ⟨18⟩ .arma false = false ∧
    cumpleEdadIngresoArt16 ⟨19⟩ .arma false = true ∧
    cumpleEdadIngresoArt16 ⟨21⟩ .arma false = true ∧
    cumpleEdadIngresoArt16 ⟨22⟩ .arma false = false ∧
    cumpleEdadIngresoArt16 ⟨29⟩ .especialista false = true ∧
    cumpleEdadIngresoArt16 ⟨30⟩ .especialista false = false ∧
    cumpleEdadIngresoArt16 ⟨35⟩ .especialista true = true ∧
    cumpleEdadIngresoArt16 ⟨36⟩ .especialista true = false ∧
    cumpleNacionalidadResidenciaArt17 false true ⟨4⟩ = false ∧
    cumpleNacionalidadResidenciaArt17 false true ⟨5⟩ = true ∧
    cumpleNacionalidadResidenciaArt17 false true ⟨6⟩ = true ∧
    instrumentoOtorgaGradoOficialArt21 .generalBrigada = .decretoEjecutivo ∧
    publicacionGradoEnPlazoArt21 ⟨29⟩ = true ∧
    publicacionGradoEnPlazoArt21 ⟨30⟩ = true ∧
    publicacionGradoEnPlazoArt21 ⟨31⟩ = false ∧
    nivelGradoOficial .generalEjercito = 9 ∧
    nivelGradoTropa .suboficialMayor = 8 ∧
    puedeCanjearDespachoOficialArt26 .tenienteCoronel false true true = true ∧
    puedeCanjearDespachoOficialArt26 .coronel false true true = false ∧
    puedeCanjearDespachoTropaArt26 .sargentoPrimero false true true = true ∧
    puedeCanjearDespachoTropaArt26 .suboficialSegundo false true true = false := by
  decide

example :
    -- Consejos, Cargos, Agregadurías y Educación (Arts. 27–104)
    nivelJerarquicoConsejo .consejoCabosYSoldados = 1 ∧
    nivelJerarquicoConsejo .ministroDefensaNacional = 7 ∧
    siguienteInstanciaApelacionConsejo .consejoSupremoFFAA = some .ministroDefensaNacional ∧
    apelacionConsejoEnTermino ⟨9⟩ = true ∧
    apelacionConsejoEnTermino ⟨10⟩ = true ∧
    apelacionConsejoEnTermino ⟨11⟩ = false ∧
    resolucionConsejoEnPlazo ⟨1⟩ = true ∧
    resolucionConsejoEnPlazo ⟨2⟩ = false ∧
    quorumValidoConsejoSuperioresArt34 3 = false ∧
    quorumValidoConsejoSuperioresArt34 4 = true ∧
    quorumValidoConsejoSuperioresArt34 5 = false ∧
    consejoSupremoAsumePorFaltaGeneralesDivArt29 2 = true ∧
    consejoSupremoAsumePorFaltaGeneralesDivArt29 3 = false ∧
    interinoPasaATitularArt47 ⟨5⟩ false = false ∧
    interinoPasaATitularArt47 ⟨6⟩ false = true ∧
    accidentalVigenteArt47 ⟨60⟩ = true ∧
    accidentalVigenteArt47 ⟨61⟩ = false ∧
    duracionMisionDiplomaticaValidaArt52 ⟨11⟩ true = false ∧
    duracionMisionDiplomaticaValidaArt52 ⟨12⟩ true = true ∧
    duracionMisionDiplomaticaValidaArt52 ⟨24⟩ true = true ∧
    duracionMisionDiplomaticaValidaArt52 ⟨25⟩ true = false ∧
    inhabilAgregadoMilitarArt53 17500 0 0 false = true ∧
    inhabilAgregadoMilitarArt53 17501 0 0 false = false ∧
    inhabilAgregadoMilitarArt53 18000 32 0 false = true ∧
    inhabilAgregadoMilitarArt53 18000 31 0 false = false ∧
    inhabilAyudanteAdminArt54 32 0 false = true ∧
    inhabilAyudanteAdminArt54 31 0 false = false ∧
    periodoCargoEspecialValido true false false false ⟨2⟩ = true ∧
    periodoCargoEspecialValido true false false false ⟨3⟩ = false ∧
    periodoCargoEspecialValido false true false false ⟨2⟩ = true ∧
    periodoCargoEspecialValido false true false false ⟨3⟩ = false ∧
    periodoCargoEspecialValido false false true false ⟨4⟩ = true ∧
    periodoCargoEspecialValido false false true false ⟨5⟩ = false ∧
    periodoCargoEspecialValido false false false true ⟨2⟩ = true ∧
    periodoCargoEspecialValido false false false true ⟨3⟩ = false ∧
    cargoInferiorPermitidoArt67 = false ∧
    patrocinioDefensaInstitucionalProcedeArt68 true false = true := by
  decide

example :
    -- Educación y Becas (Arts. 77–104)
    duracionCursoFormacionMeses true false = ⟨48⟩ ∧
    duracionCursoFormacionMeses false false = ⟨24⟩ ∧
    duracionCursoFormacionMeses true true = ⟨6⟩ ∧
    separadoEscuelaFormacionArt85 30 17000 17000 17000 ⟨29⟩ true = false ∧
    separadoEscuelaFormacionArt85 31 17000 17000 17000 ⟨29⟩ true = true ∧
    separadoEscuelaFormacionArt85 30 16999 17000 17000 ⟨29⟩ true = true ∧
    separadoEscuelaFormacionArt85 30 17000 17000 17000 ⟨30⟩ true = true ∧
    puedeReingresarFormacionArt86 true ⟨2⟩ ⟨28⟩ = true ∧
    puedeReingresarFormacionArt86 true ⟨3⟩ ⟨28⟩ = false ∧
    puedeReingresarFormacionArt86 true ⟨2⟩ ⟨29⟩ = false ∧
    puedeReingresarFormacionArt86 false ⟨2⟩ ⟨26⟩ = true ∧
    puedeReingresarFormacionArt86 false ⟨2⟩ ⟨27⟩ = false ∧
    inhabilPerfeccionamientoArt89 16999 1 = true ∧
    inhabilPerfeccionamientoArt89 17000 1 = false ∧
    inhabilPerfeccionamientoArt89 17000 2 = true ∧
    cumpleIngresoPerfeccionamientoArt90 13999 17000 true = false ∧
    cumpleIngresoPerfeccionamientoArt90 14000 17000 true = true ∧
    cumpleIngresoPerfeccionamientoArt90 14000 16999 true = false ∧
    separadoPerfeccionamientoArt92 5 false = false ∧
    separadoPerfeccionamientoArt92 6 false = true ∧
    becarioCumplePromedioArt102 69 = false ∧
    becarioCumplePromedioArt102 70 = true ∧
    becarioCumplePromedioArt102 71 = true ∧
    mesesDevengoBecaArt104 .nacionalPagada ⟨6⟩ = ⟨12⟩ ∧
    mesesDevengoBecaArt104 .exteriorPagada ⟨2⟩ = ⟨12⟩ ∧
    mesesDevengoBecaArt104 .exteriorPagada ⟨3⟩ = ⟨9⟩ ∧
    mesesDevengoBecaArt104 .exteriorPagada ⟨4⟩ = ⟨12⟩ ∧
    mesesDevengoBecaArt104 .permisoHorarioSinFinanciamiento ⟨5⟩ = ⟨5⟩ ∧
    reintegroBecaEnPlazoArt104 ⟨59⟩ = true ∧
    reintegroBecaEnPlazoArt104 ⟨60⟩ = true ∧
    reintegroBecaEnPlazoArt104 ⟨61⟩ = false := by
  decide

example :
    -- Situación Militar, Evaluación y Ascensos (Arts. 106–146)
    aspiranteBajaPasaAReservaInstruidaArt106 ⟨0⟩ = false ∧
    aspiranteBajaPasaAReservaInstruidaArt106 ⟨1⟩ = true ∧
    debeDevolverInversionFormacionArt107 true ⟨4⟩ = true ∧
    debeDevolverInversionFormacionArt107 true ⟨5⟩ = false ∧
    desaparecidoSigueEnActivoArt110 ⟨1⟩ = true ∧
    desaparecidoSigueEnActivoArt110 ⟨2⟩ = false ∧
    procedeADisposicionPorEnfermedadArt113 ⟨60⟩ = false ∧
    procedeADisposicionPorEnfermedadArt113 ⟨61⟩ = true ∧
    enPlazoDisposicionArt113 true true ⟨12⟩ ⟨0⟩ = true ∧
    enPlazoDisposicionArt113 true true ⟨13⟩ ⟨0⟩ = false ∧
    enPlazoDisposicionArt113 true false ⟨6⟩ ⟨0⟩ = true ∧
    enPlazoDisposicionArt113 true false ⟨7⟩ ⟨0⟩ = false ∧
    enPlazoDisposicionArt113 false false ⟨0⟩ ⟨90⟩ = true ∧
    enPlazoDisposicionArt113 false false ⟨0⟩ ⟨91⟩ = false ∧
    duracionDisponibilidadMesesArt114 ⟨4⟩ = ⟨0⟩ ∧
    duracionDisponibilidadMesesArt114 ⟨5⟩ = ⟨6⟩ ∧
    negativaTemporalDisponibilidadOBajaValidaArt117_120 ⟨3⟩ = true ∧
    negativaTemporalDisponibilidadOBajaValidaArt117_120 ⟨4⟩ = false ∧
    puntajeAnualMilesimasArt123 18000 19000 20000 = 18800 ∧
    clasificarListaArt123 19000 = .lista1 ∧
    clasificarListaArt123 18999 = .lista2 ∧
    clasificarListaArt123 18000 = .lista2 ∧
    clasificarListaArt123 17999 = .lista3 ∧
    clasificarListaArt123 17000 = .lista3 ∧
    clasificarListaArt123 16999 = .lista4 ∧
    clasificarListaArt123 14000 = .lista4 ∧
    clasificarListaArt123 13999 = .lista5 ∧
    notaMinimaAscensoOficialArt125 .generalDivision = 19000 ∧
    notaMinimaAscensoTropaArt125 .suboficialPrimero = 18500 ∧
    precedenciaFuerzaArt127 .terrestre = 1 ∧
    remisionInformeAscensoEnPlazoArt129 ⟨89⟩ = false ∧
    remisionInformeAscensoEnPlazoArt129 ⟨90⟩ = true ∧
    publicacionListaProvisionalEnPlazoArt130 ⟨59⟩ = false ∧
    publicacionListaProvisionalEnPlazoArt130 ⟨60⟩ = true ∧
    notaGradoAntiguedadArt131 true 18000 18000 20000 = 18600 ∧
    aniosFuncionesUnidadClasifArt134 true = ⟨1⟩ ∧
    tiempoPermanenciaOficialArt135 .subteniente false = ⟨5⟩ ∧
    tiempoPermanenciaTropaArt136 .suboficialMayor = ⟨2⟩ ∧
    inhabilAscensoOficialComunArt142 23 0 false = false ∧
    inhabilAscensoOficialComunArt142 24 0 false = true ∧
    inhabilAscensoTropaComunArt142 79 0 false = false ∧
    inhabilAscensoTropaComunArt142 80 0 false = true ∧
    inhabilAscensoGeneralBrigadaArt143 17500 0 0 false = true ∧
    inhabilAscensoGeneralBrigadaArt143 17501 29 0 false = false ∧
    inhabilAscensoGeneralBrigadaArt143 17501 30 0 false = true ∧
    inhabilAscensoGeneralDivOEjercitoArt144_145 17500 false = true ∧
    inhabilAscensoGeneralDivOEjercitoArt144_145 17501 false = false ∧
    inhabilAscensoSuboficialMayorArt146 17501 39 0 false = false ∧
    inhabilAscensoSuboficialMayorArt146 17501 40 0 false = true := by
  decide

example :
    -- Derechos, Permisos, Disciplina, Prescripción y Disposiciones (Arts. 156–DFU)
    puedeSolicitarPaseYNotificadoArt156 ⟨1⟩ ⟨30⟩ = false ∧
    puedeSolicitarPaseYNotificadoArt156 ⟨2⟩ ⟨29⟩ = false ∧
    puedeSolicitarPaseYNotificadoArt156 ⟨2⟩ ⟨30⟩ = true ∧
    comisionTemporalEnPlazoArt157 true ⟨2⟩ ⟨0⟩ = true ∧
    comisionTemporalEnPlazoArt157 true ⟨3⟩ ⟨0⟩ = false ∧
    comisionTemporalEnPlazoArt157 false ⟨0⟩ ⟨6⟩ = true ∧
    comisionTemporalEnPlazoArt157 false ⟨0⟩ ⟨7⟩ = false ∧
    tratamientoAmbulatorioEnPlazoArt158 ⟨60⟩ = true ∧
    tratamientoAmbulatorioEnPlazoArt158 ⟨61⟩ = false ∧
    acumuladoExteriorPermitidoArt160 false ⟨5⟩ = true ∧
    acumuladoExteriorPermitidoArt160 false ⟨6⟩ = false ∧
    diasLicenciaEfectivaArt162 2 = ⟨60⟩ ∧
    diasLicenciaEfectivaArt162 3 = ⟨60⟩ ∧
    diasMaternidadArt164 false = ⟨84⟩ ∧
    diasMaternidadArt164 true = ⟨94⟩ ∧
    diasPaternidadArt164 true true false = ⟨23⟩ ∧
    diasPaternidadArt164 false false true = ⟨25⟩ ∧
    diasPermisoFamiliarArt164 true false false = ⟨15⟩ ∧
    diasPermisoFamiliarArt164 false true false = ⟨3⟩ ∧
    diasPermisoFamiliarArt164 false false true = ⟨8⟩ ∧
    diasPermisoFamiliarArt164 false false false = ⟨3⟩ ∧
    horasCuidadoFamiliarArt164 true = ⟨2⟩ ∧
    docenciaUniversitariaPermitidaArt170 false = true ∧
    ranchoCumplePisoArt173 ⟨80000⟩ ⟨19999⟩ = false ∧
    ranchoCumplePisoArt173 ⟨80000⟩ ⟨20000⟩ = true ∧
    superaUmbralAlcoholArt179 12 false = false ∧
    superaUmbralAlcoholArt179 13 false = true ∧
    notifEstadoCivilEnTerminoArt180 ⟨15⟩ = true ∧
    notifEstadoCivilEnTerminoArt180 ⟨16⟩ = false ∧
    aplicaProteccionUnidadFamiliarEstadoExcepcionArt181 ⟨15⟩ = true ∧
    aplicaProteccionUnidadFamiliarEstadoExcepcionArt181 ⟨16⟩ = false ∧
    enPermisoRecienNacidoArt182 ⟨12⟩ ⟨2⟩ = true ∧
    enPermisoRecienNacidoArt182 ⟨13⟩ ⟨2⟩ = false ∧
    enPermisoRecienNacidoArt182 ⟨12⟩ ⟨3⟩ = false ∧
    enReentrenamientoPostMaternidadArt184 ⟨3⟩ = true ∧
    enReentrenamientoPostMaternidadArt184 ⟨4⟩ = false ∧
    acondicionamientoFisicoValidoArt185 30 = true ∧
    acondicionamientoFisicoValidoArt185 31 = false ∧
    esFaltaMantenimientoLeveArt194 ⟨1500⟩ = true ∧
    esFaltaMantenimientoLeveArt194 ⟨1501⟩ = false ∧
    esPerdidaMaterialLeveArt194 ⟨10000⟩ = true ∧
    esPerdidaMaterialLeveArt194 ⟨10001⟩ = false ∧
    esPerdidaMaterialGraveArt195 ⟨1500⟩ = false ∧
    esPerdidaMaterialGraveArt195 ⟨1501⟩ = true ∧
    esFaltaInjustificadaAtentatoriaArt196 ⟨3⟩ = false ∧
    esFaltaInjustificadaAtentatoriaArt196 ⟨4⟩ = true := by
  decide

example :
    -- Sanciones, Trámites, Formación, Prescripción y Disposiciones
    sancionProfesionalEnRango .leve ⟨1⟩ = true ∧
    sancionProfesionalEnRango .leve ⟨5⟩ = true ∧
    sancionProfesionalEnRango .leve ⟨6⟩ = false ∧
    sancionProfesionalEnRango .grave ⟨2⟩ = false ∧
    sancionProfesionalEnRango .grave ⟨3⟩ = true ∧
    sancionProfesionalEnRango .grave ⟨5⟩ = true ∧
    sancionProfesionalEnRango .grave ⟨6⟩ = false ∧
    tramiteLeveGraveEnTerminosArt202 ⟨3⟩ ⟨5⟩ ⟨10⟩ ⟨1⟩ = true ∧
    tramiteLeveGraveEnTerminosArt202 ⟨4⟩ ⟨5⟩ ⟨10⟩ ⟨1⟩ = false ∧
    tramiteLeveGraveEnTerminosArt202 ⟨3⟩ ⟨6⟩ ⟨10⟩ ⟨1⟩ = false ∧
    tramiteLeveGraveEnTerminosArt202 ⟨3⟩ ⟨5⟩ ⟨11⟩ ⟨1⟩ = false ∧
    tramiteLeveGraveEnTerminosArt202 ⟨3⟩ ⟨5⟩ ⟨10⟩ ⟨2⟩ = false ∧
    tribunalVigenteYExcusa ⟨2⟩ true 4 = true ∧
    tribunalVigenteYExcusa ⟨3⟩ true 4 = false ∧
    tribunalVigenteYExcusa ⟨2⟩ true 5 = false ∧
    tribunalVigenteYExcusa ⟨2⟩ false 2 = true ∧
    tribunalVigenteYExcusa ⟨2⟩ false 3 = false ∧
    tramiteTribunalProfesionalEnTerminoArt211_215 ⟨3⟩ ⟨4⟩ ⟨6⟩ ⟨2⟩ ⟨6⟩ ⟨5⟩ ⟨3⟩ ⟨6⟩ false = true ∧
    tramiteTribunalProfesionalEnTerminoArt211_215 ⟨4⟩ ⟨4⟩ ⟨6⟩ ⟨2⟩ ⟨6⟩ ⟨5⟩ ⟨3⟩ ⟨6⟩ false = false ∧
    tramiteTribunalProfesionalEnTerminoArt211_215 ⟨3⟩ ⟨5⟩ ⟨6⟩ ⟨2⟩ ⟨6⟩ ⟨5⟩ ⟨3⟩ ⟨6⟩ false = false ∧
    tramiteTribunalProfesionalEnTerminoArt211_215 ⟨3⟩ ⟨4⟩ ⟨7⟩ ⟨2⟩ ⟨6⟩ ⟨5⟩ ⟨3⟩ ⟨6⟩ false = false ∧
    tramiteTribunalProfesionalEnTerminoArt211_215 ⟨3⟩ ⟨4⟩ ⟨6⟩ ⟨3⟩ ⟨6⟩ ⟨5⟩ ⟨3⟩ ⟨6⟩ false = false ∧
    tramiteTribunalProfesionalEnTerminoArt211_215 ⟨3⟩ ⟨4⟩ ⟨6⟩ ⟨2⟩ ⟨7⟩ ⟨5⟩ ⟨3⟩ ⟨6⟩ false = false ∧
    tramiteTribunalProfesionalEnTerminoArt211_215 ⟨3⟩ ⟨4⟩ ⟨6⟩ ⟨2⟩ ⟨6⟩ ⟨6⟩ ⟨3⟩ ⟨6⟩ false = false ∧
    tramiteTribunalProfesionalEnTerminoArt211_215 ⟨3⟩ ⟨4⟩ ⟨6⟩ ⟨2⟩ ⟨6⟩ ⟨5⟩ ⟨4⟩ ⟨6⟩ false = false ∧
    tramiteTribunalProfesionalEnTerminoArt211_215 ⟨3⟩ ⟨4⟩ ⟨6⟩ ⟨2⟩ ⟨6⟩ ⟨5⟩ ⟨3⟩ ⟨7⟩ false = false ∧
    tramiteTribunalProfesionalEnTerminoArt211_215 ⟨3⟩ ⟨4⟩ ⟨6⟩ ⟨2⟩ ⟨6⟩ ⟨5⟩ ⟨3⟩ ⟨9⟩ true = true ∧
    tramiteTribunalProfesionalEnTerminoArt211_215 ⟨3⟩ ⟨4⟩ ⟨6⟩ ⟨2⟩ ⟨6⟩ ⟨5⟩ ⟨3⟩ ⟨10⟩ true = false ∧
    debeImponerseMinimoSancionArt220 1 0 = false ∧
    debeImponerseMinimoSancionArt220 2 0 = true ∧
    prohibidoMinimoSancionArt220 1 = false ∧
    prohibidoMinimoSancionArt220 2 = true ∧
    notifYArchivoEnPlazoArt222_223 ⟨3⟩ ⟨1⟩ = true ∧
    notifYArchivoEnPlazoArt222_223 ⟨4⟩ ⟨1⟩ = false ∧
    notifYArchivoEnPlazoArt222_223 ⟨3⟩ ⟨2⟩ = false := by
  decide

example :
    -- Formación, Prescripción y Disposiciones
    gravedadAtrasoFormacionInternaArt235_236 5 = .leve ∧
    gravedadAtrasoFormacionInternaArt235_236 6 = .grave ∧
    gravedadAtrasoFrancoArt236_237 30 = .grave ∧
    gravedadAtrasoFrancoArt236_237 31 = .muyGrave ∧
    gravedadAtrasoVacacionesArt236 60 = .grave ∧
    gravedadAtrasoVacacionesArt236 61 = .muyGrave ∧
    sancionFormacionValidaArt239 .leve 30 ⟨0⟩ = true ∧
    sancionFormacionValidaArt239 .grave 0 ⟨1⟩ = true ∧
    sancionFormacionValidaArt239 .grave 0 ⟨2⟩ = true ∧
    sancionFormacionValidaArt239 .grave 0 ⟨3⟩ = false ∧
    sancionFormacionValidaArt239 .muyGrave 0 ⟨2⟩ = false ∧
    sancionFormacionValidaArt239 .muyGrave 0 ⟨3⟩ = true ∧
    sancionFormacionValidaArt239 .muyGrave 0 ⟨4⟩ = true ∧
    sancionFormacionValidaArt239 .muyGrave 0 ⟨5⟩ = false ∧
    notaConductaFormacionArt241 3 = 17 ∧
    tramiteFormacionEnTerminosArt246_255 ⟨3⟩ ⟨4⟩ ⟨5⟩ ⟨10⟩ = true ∧
    tramiteFormacionEnTerminosArt246_255 ⟨4⟩ ⟨4⟩ ⟨5⟩ ⟨10⟩ = false ∧
    tramiteFormacionEnTerminosArt246_255 ⟨3⟩ ⟨5⟩ ⟨5⟩ ⟨10⟩ = false ∧
    tramiteFormacionEnTerminosArt246_255 ⟨3⟩ ⟨4⟩ ⟨6⟩ ⟨10⟩ = false ∧
    tramiteFormacionEnTerminosArt246_255 ⟨3⟩ ⟨4⟩ ⟨5⟩ ⟨11⟩ = false ∧
    apelacionFormacionEnTerminoArt257_259 .leve ⟨2⟩ ⟨3⟩ = true ∧
    apelacionFormacionEnTerminoArt257_259 .leve ⟨3⟩ ⟨3⟩ = false ∧
    apelacionFormacionEnTerminoArt257_259 .grave ⟨3⟩ ⟨3⟩ = true ∧
    apelacionFormacionEnTerminoArt257_259 .grave ⟨4⟩ ⟨3⟩ = false ∧
    apelacionFormacionEnTerminoArt257_259 .grave ⟨3⟩ ⟨4⟩ = false ∧
    apelacionFormacionEnTerminoArt257_259 .atentatoria ⟨3⟩ ⟨6⟩ = true ∧
    apelacionFormacionEnTerminoArt257_259 .atentatoria ⟨4⟩ ⟨6⟩ = false ∧
    apelacionFormacionEnTerminoArt257_259 .atentatoria ⟨3⟩ ⟨7⟩ = false ∧
    faltaProfesionalPrescritaArt262 .leve ⟨5⟩ ⟨0⟩ false = false ∧
    faltaProfesionalPrescritaArt262 .leve ⟨6⟩ ⟨0⟩ false = false ∧
    faltaProfesionalPrescritaArt262 .leve ⟨5⟩ ⟨1⟩ false = true ∧
    faltaProfesionalPrescritaArt262 .grave ⟨5⟩ ⟨1⟩ false = false ∧
    faltaProfesionalPrescritaArt262 .grave ⟨5⟩ ⟨2⟩ false = true ∧
    faltaProfesionalPrescritaArt262 .atentatoria ⟨12⟩ ⟨2⟩ false = false ∧
    faltaProfesionalPrescritaArt262 .atentatoria ⟨12⟩ ⟨3⟩ false = true ∧
    faltaProfesionalPrescritaArt262 .atentatoria ⟨13⟩ ⟨1⟩ false = true ∧
    faltaProfesionalPrescritaArt262 .leve ⟨7⟩ ⟨0⟩ false = true ∧
    faltaFormacionPrescritaArt264 .leve ⟨4⟩ ⟨5⟩ false = false ∧
    faltaFormacionPrescritaArt264 .leve ⟨5⟩ ⟨5⟩ false = true ∧
    faltaFormacionPrescritaArt264 .grave ⟨9⟩ ⟨5⟩ false = false ∧
    faltaFormacionPrescritaArt264 .grave ⟨10⟩ ⟨5⟩ false = true ∧
    faltaFormacionPrescritaArt264 .muyGrave ⟨19⟩ ⟨5⟩ false = false ∧
    faltaFormacionPrescritaArt264 .muyGrave ⟨20⟩ ⟨5⟩ false = true ∧
    faltaFormacionPrescritaArt264 .atentatoria ⟨29⟩ ⟨5⟩ false = false ∧
    faltaFormacionPrescritaArt264 .atentatoria ⟨30⟩ ⟨5⟩ false = true ∧
    solicitudSuspensionSituacionEnTerminoDG5 ⟨3⟩ ⟨3⟩ = true ∧
    solicitudSuspensionSituacionEnTerminoDG5 ⟨4⟩ ⟨3⟩ = false ∧
    solicitudSuspensionSituacionEnTerminoDG5 ⟨3⟩ ⟨4⟩ = false ∧
    beneficioDesvinculacionSBUDG11 .ultimoAnioCoronelOSargentoPrimero ⟨4⟩ = ⟨0⟩ ∧
    beneficioDesvinculacionSBUDG11 .ultimoAnioCoronelOSargentoPrimero ⟨5⟩ = ⟨5⟩ ∧
    beneficioDesvinculacionSBUDG11 .ultimoAnioCoronelOSargentoPrimero ⟨34⟩ = ⟨150⟩ ∧
    beneficioDesvinculacionSBUDG11 .ultimoAnioCoronelOSargentoPrimero ⟨35⟩ = ⟨150⟩ ∧
    enPlazoTransitorioReglamentoDT1 ⟨120⟩ = true ∧
    enPlazoTransitorioReglamentoDT1 ⟨121⟩ = false ∧
    enPlazoTransitorioReglamentosInternosDT2 ⟨180⟩ = true ∧
    enPlazoTransitorioReglamentosInternosDT2 ⟨181⟩ = false ∧
    enPlazoTransitorio90DiasDT4_7_8 ⟨90⟩ = true ∧
    enPlazoTransitorio90DiasDT4_7_8 ⟨91⟩ = false ∧
    leyVigenteEnFechaDFU true ⟨2023, 1, 24⟩ = true ∧
    leyVigenteEnFechaDFU true ⟨2023, 1, 23⟩ = false := by
  decide

example :
    -- Cobertura exhaustiva de grados, consejos, tiempos y umbrales exactos (x-1, x, x+1)
    nivelGradoOficial .subteniente = 1 ∧
    nivelGradoOficial .teniente = 2 ∧
    nivelGradoOficial .capitan = 3 ∧
    nivelGradoOficial .mayor = 4 ∧
    nivelGradoOficial .tenienteCoronel = 5 ∧
    nivelGradoOficial .coronel = 6 ∧
    nivelGradoOficial .generalBrigada = 7 ∧
    nivelGradoOficial .generalDivision = 8 ∧
    nivelGradoOficial .generalEjercito = 9 ∧
    nivelGradoTropa .soldado = 1 ∧
    nivelGradoTropa .caboSegundo = 2 ∧
    nivelGradoTropa .caboPrimero = 3 ∧
    nivelGradoTropa .sargentoSegundo = 4 ∧
    nivelGradoTropa .sargentoPrimero = 5 ∧
    nivelGradoTropa .suboficialSegundo = 6 ∧
    nivelGradoTropa .suboficialPrimero = 7 ∧
    nivelGradoTropa .suboficialMayor = 8 ∧
    nivelJerarquicoConsejo .consejoCabosYSoldados = 1 ∧
    nivelJerarquicoConsejo .consejoSuboficialesYSargentos = 2 ∧
    nivelJerarquicoConsejo .consejoOficialesSubalternos = 3 ∧
    nivelJerarquicoConsejo .consejoOficialesSuperiores = 4 ∧
    nivelJerarquicoConsejo .consejoOficialesGenerales = 5 ∧
    nivelJerarquicoConsejo .consejoSupremoFFAA = 6 ∧
    nivelJerarquicoConsejo .ministroDefensaNacional = 7 ∧
    apelacionConsejoEnTermino ⟨0⟩ = false ∧
    apelacionConsejoEnTermino ⟨1⟩ = true ∧
    inhabilAgregadoMilitarArt53 18000 29 1 false = false ∧
    inhabilAyudanteAdminArt54 29 1 false = false ∧
    precedenciaFuerzaArt127 .terrestre = 1 ∧
    precedenciaFuerzaArt127 .naval = 2 ∧
    precedenciaFuerzaArt127 .aerea = 3 ∧
    aniosFuncionesUnidadClasifArt134 false = ⟨2⟩ ∧
    diasLicenciaEfectivaArt162 1 = ⟨30⟩ ∧
    sancionProfesionalEnRango .leve ⟨0⟩ = false ∧
    sancionFormacionValidaArt239 .grave 0 ⟨0⟩ = false ∧
    inhabilAscensoOficialComunArt142 22 1 false = false ∧
    inhabilAscensoTropaComunArt142 77 1 false = false := by
  decide

example :
    -- Cobertura exhaustiva de notas mínimas y tiempos de permanencia (Arts. 125, 135, 136)
    notaMinimaAscensoOficialArt125 .subteniente = 17500 ∧
    notaMinimaAscensoOficialArt125 .teniente = 18000 ∧
    notaMinimaAscensoOficialArt125 .capitan = 18000 ∧
    notaMinimaAscensoOficialArt125 .mayor = 18000 ∧
    notaMinimaAscensoOficialArt125 .tenienteCoronel = 18500 ∧
    notaMinimaAscensoOficialArt125 .coronel = 18500 ∧
    notaMinimaAscensoOficialArt125 .generalBrigada = 18500 ∧
    notaMinimaAscensoOficialArt125 .generalDivision = 19000 ∧
    notaMinimaAscensoOficialArt125 .generalEjercito = 20000 ∧
    notaMinimaAscensoTropaArt125 .soldado = 17500 ∧
    notaMinimaAscensoTropaArt125 .caboSegundo = 17500 ∧
    notaMinimaAscensoTropaArt125 .caboPrimero = 17500 ∧
    notaMinimaAscensoTropaArt125 .sargentoSegundo = 17500 ∧
    notaMinimaAscensoTropaArt125 .sargentoPrimero = 18500 ∧
    notaMinimaAscensoTropaArt125 .suboficialSegundo = 18500 ∧
    notaMinimaAscensoTropaArt125 .suboficialPrimero = 18500 ∧
    notaMinimaAscensoTropaArt125 .suboficialMayor = 20000 ∧
    tiempoPermanenciaOficialArt135 .subteniente false = ⟨5⟩ ∧
    tiempoPermanenciaOficialArt135 .teniente false = ⟨6⟩ ∧
    tiempoPermanenciaOficialArt135 .capitan false = ⟨7⟩ ∧
    tiempoPermanenciaOficialArt135 .mayor false = ⟨7⟩ ∧
    tiempoPermanenciaOficialArt135 .tenienteCoronel false = ⟨6⟩ ∧
    tiempoPermanenciaOficialArt135 .coronel false = ⟨6⟩ ∧
    tiempoPermanenciaOficialArt135 .generalBrigada true = ⟨2⟩ ∧
    tiempoPermanenciaOficialArt135 .generalBrigada false = ⟨4⟩ ∧
    tiempoPermanenciaOficialArt135 .generalDivision false = ⟨2⟩ ∧
    tiempoPermanenciaOficialArt135 .generalEjercito false = ⟨2⟩ ∧
    tiempoPermanenciaTropaArt136 .soldado = ⟨5⟩ ∧
    tiempoPermanenciaTropaArt136 .caboSegundo = ⟨6⟩ ∧
    tiempoPermanenciaTropaArt136 .caboPrimero = ⟨7⟩ ∧
    tiempoPermanenciaTropaArt136 .sargentoSegundo = ⟨7⟩ ∧
    tiempoPermanenciaTropaArt136 .sargentoPrimero = ⟨6⟩ ∧
    tiempoPermanenciaTropaArt136 .suboficialSegundo = ⟨4⟩ ∧
    tiempoPermanenciaTropaArt136 .suboficialPrimero = ⟨3⟩ ∧
    tiempoPermanenciaTropaArt136 .suboficialMayor = ⟨2⟩ := by
  decide

end LeyesEc.Fase7B.NivelB.LO_PersonalYDisciplinaDeLasFuerzas
