import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_EducacionIntercultural

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Educación Intercultural (LOEI)** — Codificación R.O. 689, Quinto Suplemento, 22-11-2024
(ley original R.O. 417-2S, 31-03-2011; última reforma 02-10-2026; 378/378 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 378 unidades oficiales en el orden exacto del corpus:
  - Título I (Arts. 1–9): objeto, ámbito (exceptúa educación superior), principios y enfoques, fines.
  - Título II (Arts. 10–25): derechos y obligaciones de estudiantes, docentes (30 días vacaciones, 2 h permiso cuidado familiar hasta 4.º consanguinidad / 2.º afinidad, 48 h denuncia violencia), padres/representantes y comunidad educativa.
  - Título III (Arts. 26–163): Sistema Nacional de Educación, presupuesto (≥ 6 % PIB, ≤ 10 % egresos permanentes en niveles central/desconcentrados), Consejo Nacional de Educación (instancias consultiva 14 y veedora 15, período 4 años, sesiones semestrales), niveles desconcentrados (distritos en ciudades > 200.000 hab.), niveles y modalidades (primera infancia 0–3, inicial 3–5, EGB 10 años, bachillerato 3 años, BTP 1 año, presencial 200 días, escolaridad inconclusa > 15 / > 18 años), DECE (tope 450 estudiantes/profesional), sostenimientos (público, fiscomisional FF.AA./PN ≥ 5 % gratuidad y ≥ 5 % becas, particular mora > 3 meses y revocatoria 5 años o permanente por violencia sexual, empleadores > 2 km y ≥ 20 niños, municipal), protección contra violencia (48 h denuncia, JDRC 3 abogados / 6 años), INEVAL (Junta 4 miembros, 10 años experiencia, plan cada 4 años, Director 4 años), SEIB y Etnoeducación (Consejo Plurinacional 2 años + 1 reelección, sesiones semestrales).
  - Título IV (Arts. 164–203): carrera educativa pública (ingreso ≥ 18 años, año rural), vacantes y traslados (2 años dentro de 5 primeros años, cambio administrativo máx. 10 meses, concurso en 60 días, banco elegibles 6 años, apelación 30 días, nombramiento 30 días, recalificación 5/30 días), directivos (5 años, encargo máx. 3 meses, 10 años / 5 años), escalafón (10 categorías J..A, 0–32 años, anomalía en Categoría C), jornada (40 h semanales / máx. 8 h diarias), estímulos (25 años al 13 de abril) y remuneración particular ≥ 1 SBU.
  - Título V (Arts. 204–227): control, infracciones leves/graves/muy graves (Arts. 207–209), sanciones a docentes públicos (Art. 210: multa 10 %, suspensión 30 días o 31–60 días, destitución; con anomalía de remisión de 210.a y colisión con 128.b), sanciones estudiantiles (Arts. 211–212 con omisión de 211.d), responsabilidad solidaria de particulares (Art. 213: 11–20 SBU graves, 21–50 SBU muy graves, 1–50 SBU negligencia), debido proceso COA.
  - Título VI (Arts. 228–231): Educación para el Desarrollo Sostenible.
  - Disposiciones Generales (34), Transitorias (84), Reformatorias (3), Derogatorias (23) y Final Única.
-/

namespace LeyesEc.Fase7B.NivelB.LO_EducacionIntercultural

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (378/378 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-educacion-intercultural"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 378
  , fechaVigenciaDesde := 20110331
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-13-1", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19"
  , "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29"
  , "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39"
  , "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49"
  , "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59"
  , "art-60", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69"
  , "art-70", "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79"
  , "art-80", "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89"
  , "art-90", "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99"
  , "art-100", "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-108-1"
  , "art-109", "art-110", "art-111", "art-112", "art-113", "art-114", "art-115", "art-116", "art-117", "art-118"
  , "art-119", "art-120", "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128"
  , "art-129", "art-130", "art-131", "art-132", "art-133", "art-134", "art-135", "art-136", "art-137", "art-138"
  , "art-139", "art-140", "art-141", "art-142", "art-143", "art-144", "art-145", "art-146", "art-147", "art-148"
  , "art-149", "art-150", "art-151", "art-152", "art-153", "art-154", "art-155", "art-156", "art-157", "art-158"
  , "art-159", "art-160", "art-161", "art-162", "art-163", "art-164", "art-165", "art-166", "art-167", "art-168"
  , "art-169", "art-170", "art-171", "art-172", "art-173", "art-174", "art-175", "art-176", "art-177", "art-178"
  , "art-179", "art-180", "art-181", "art-182", "art-183", "art-184", "art-185", "art-186", "art-187", "art-188"
  , "art-189", "art-190", "art-191", "art-192", "art-193", "art-194", "art-195", "art-196", "art-197", "art-198"
  , "art-199", "art-200", "art-201", "art-202", "art-203", "art-204", "art-205", "art-206", "art-207", "art-208"
  , "art-209", "art-210", "art-211", "art-212", "art-213", "art-214", "art-215", "art-216", "art-217", "art-218"
  , "art-219", "art-220", "art-221", "art-222", "art-223", "art-224", "art-225", "art-226", "art-227", "art-228"
  , "art-229", "art-230", "art-231"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"
  , "disposicion-general-decima", "disposicion-general-decima-primera", "disposicion-general-decima-segunda"
  , "disposicion-general-decima-tercera", "disposicion-general-decima-cuarta", "disposicion-general-decima-quinta"
  , "disposicion-general-decima-sexta", "disposicion-general-decima-septima", "disposicion-general-decima-octava"
  , "disposicion-general-decima-novena", "disposicion-general-vigesima", "disposicion-general-vigesima-primera"
  , "disposicion-general-vigesima-segunda", "disposicion-general-vigesima-tercera", "disposicion-general-vigesima-cuarta"
  , "disposicion-general-vigesima-quinta", "disposicion-general-vigesima-sexta", "disposicion-general-vigesima-septima"
  , "disposicion-general-vigesima-octava", "disposicion-general-vigesima-novena", "disposicion-general-trigesima"
  , "disposicion-general-trigesima-primera", "disposicion-general-trigesima-segunda"
  , "disposicion-general-trigesima-tercera", "disposicion-general-trigesima-cuarta"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda"
  , "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta"
  , "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava"
  , "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesima-primera"
  , "disposicion-transitoria-vigesima-segunda", "disposicion-transitoria-vigesima-tercera"
  , "disposicion-transitoria-vigesima-cuarta", "disposicion-transitoria-vigesima-quinta"
  , "disposicion-transitoria-vigesima-sexta", "disposicion-transitoria-vigesima-septima"
  , "disposicion-transitoria-vigesima-octava", "disposicion-transitoria-vigesima-novena"
  , "disposicion-transitoria-trigesima", "disposicion-transitoria-trigesima-primera"
  , "disposicion-transitoria-trigesima-segunda", "disposicion-transitoria-trigesima-tercera"
  , "disposicion-transitoria-trigesima-cuarta", "disposicion-transitoria-trigesima-quinta"
  , "disposicion-transitoria-trigesima-sexta", "disposicion-transitoria-trigesima-septima"
  , "disposicion-transitoria-trigesima-octava", "disposicion-transitoria-trigesima-novena"
  , "disposicion-transitoria-cuadragesima", "disposicion-transitoria-cuadragesima-primera"
  , "disposicion-transitoria-cuadragesima-segunda", "disposicion-transitoria-cuadragesima-tercera"
  , "disposicion-transitoria-cuadragesima-cuarta", "disposicion-transitoria-cuadragesima-quinta"
  , "disposicion-transitoria-cuadragesima-sexta", "disposicion-transitoria-cuadragesima-septima"
  , "disposicion-transitoria-cuadragesima-octava", "disposicion-transitoria-cuadragesima-novena"
  , "disposicion-transitoria-quincuagesima", "disposicion-transitoria-quincuagesima-primera"
  , "disposicion-transitoria-quincuagesima-segunda", "disposicion-transitoria-quincuagesima-tercera"
  , "disposicion-transitoria-quincuagesima-cuarta", "disposicion-transitoria-quincuagesima-quinta"
  , "disposicion-transitoria-quincuagesima-sexta", "disposicion-transitoria-quincuagesima-septima"
  , "disposicion-transitoria-quincuagesima-octava", "disposicion-transitoria-quincuagesima-novena"
  , "disposicion-transitoria-sexagesima", "disposicion-transitoria-sexagesima-primera"
  , "disposicion-transitoria-sexagesima-segunda", "disposicion-transitoria-sexagesima-tercera"
  , "disposicion-transitoria-sexagesima-cuarta", "disposicion-transitoria-sexagesima-quinta"
  , "disposicion-transitoria-sexagesima-sexta", "disposicion-transitoria-sexagesima-septima"
  , "disposicion-transitoria-sexagesima-octava", "disposicion-transitoria-sexagesima-novena"
  , "disposicion-transitoria-septuagesima", "disposicion-transitoria-septuagesima-primera"
  , "disposicion-transitoria-septuagesima-segunda", "disposicion-transitoria-septuagesima-tercera"
  , "disposicion-transitoria-septuagesima-cuarta", "disposicion-transitoria-septuagesima-quinta"
  , "disposicion-transitoria-septuagesima-sexta", "disposicion-transitoria-septuagesima-septima"
  , "disposicion-transitoria-septuagesima-octava", "disposicion-transitoria-septuagesima-novena"
  , "disposicion-transitoria-octogesima", "disposicion-transitoria-octogesima-primera"
  , "disposicion-transitoria-octogesima-segunda", "disposicion-transitoria-octogesima-tercera"
  , "disposicion-transitoria-octogesima-cuarta"
  , "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera"
  , "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera"
  , "disposicion-derogatoria-cuarta", "disposicion-derogatoria-quinta", "disposicion-derogatoria-sexta"
  , "disposicion-derogatoria-septima", "disposicion-derogatoria-octava", "disposicion-derogatoria-novena"
  , "disposicion-derogatoria-decima", "disposicion-derogatoria-decima-primera", "disposicion-derogatoria-decima-segunda"
  , "disposicion-derogatoria-decima-tercera", "disposicion-derogatoria-decima-cuarta"
  , "disposicion-derogatoria-decima-quinta", "disposicion-derogatoria-decima-sexta"
  , "disposicion-derogatoria-decima-septima", "disposicion-derogatoria-decima-octava"
  , "disposicion-derogatoria-decima-novena", "disposicion-derogatoria-vigesima"
  , "disposicion-derogatoria-vigesima-primera", "disposicion-derogatoria-vigesima-segunda"
  , "disposicion-derogatoria-vigesima-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico educativo
-- ============================================================================

/-- Ámbito educativo respecto de la LOEI (Art. 2). -/
inductive AmbitoEducativo where
  | educacionInicialBasicaBachillerato
  | educacionNoFormalYInconclusa
  | educacionSuperior
  deriving DecidableEq, Repr, BEq

/-- Niveles de gestión de la Autoridad Educativa Nacional (Arts. 38–43). -/
inductive NivelGestionAEN where
  | central
  | zonal
  | distrital
  deriving DecidableEq, Repr, BEq

/-- Niveles del Sistema Nacional de Educación (Arts. 52–60). -/
inductive NivelEducativoLOEI where
  | primeraInfancia
  | inicial
  | educacionGeneralBasica
  | bachilleratoGeneralCiencias
  | bachilleratoGeneralTecnico
  | bachilleratoComplementarioArtistico
  | bachilleratoTecnicoProductivo
  deriving DecidableEq, Repr, BEq

/-- Modalidades educativas (Art. 62). -/
inductive ModalidadEducativa where
  | presencial
  | semipresencial
  | aDistancia
  deriving DecidableEq, Repr, BEq

/-- Sostenimiento de las instituciones educativas (Arts. 82–107). -/
inductive SostenimientoInstitucion where
  | publicaFiscal
  | municipal
  | comunitaria
  | fiscomisionalOrdinaria
  | fiscomisionalFFAAOPolicia
  | particularNacional
  | particularBinacional
  deriving DecidableEq, Repr, BEq

/-- Tipo de violencia/conflicto escolar (Arts. 114–117). -/
inductive TipologiaViolenciaOConflicto where
  | violenciaEscolar
  | acosoEscolar
  | hostigamientoAcademico
  | conflictoEscolarSinPoder
  deriving DecidableEq, Repr, BEq

/-- Categorías del escalafón docente (Art. 187). -/
inductive CategoriaEscalafon where
  | catJ
  | catI
  | catH
  | catG
  | catF
  | catE
  | catD
  | catC
  | catB
  | catA
  deriving DecidableEq, Repr, BEq

/-- Titulación docente para el escalafón (Art. 187). -/
inductive TitulacionDocente where
  | tecnicoOTecnologicoOtrasAreas
  | tecnicoOTecnologicoEducacion
  | licenciadoCienciasEducacion
  | posgradoDocenciaOtraDisciplina
  | cuartoNivelEducacion
  | maestriaEducacion
  deriving DecidableEq, Repr, BEq

/-- Funciones de carrera docente pública (Arts. 189, 195–199). -/
inductive FuncionCarreraDocente where
  | docente
  | docenteMentor
  | vicerrectorOSubdirector
  | rectorODirector
  | inspectorOSubinspector
  | asesorEducativo
  | auditorEducativo
  deriving DecidableEq, Repr, BEq

/-- Causales de movimiento administrativo de personal (Art. 171). -/
inductive CausalMovimientoArt171 where
  | saludODiscapacidadPropiaOFamiliar
  | amenazaIntegridadOAcosoLaboral
  | hijosMenoresDoceAnios
  | catastrofeNaturalFamiliarCuartoGrado
  | laborEnZonaRural
  | ninguna
  deriving DecidableEq, Repr, BEq

/-- Gravedad de infracciones de directivos y docentes (Arts. 207–209). -/
inductive GravedadInfraccionDocente where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

/-- Autoridad sancionadora según el Art. 210 vs Art. 128.b. -/
inductive AutoridadSancionadoraDocente where
  | rectorODirectorInstitucion
  | directorDistrital
  | autoridadNominadoraAEN
  | juntaDistritalResolucionConflictos
  | gadMunicipalPromotor
  deriving DecidableEq, Repr, BEq

/-- Infracciones estudiantiles del Art. 211. -/
inductive InfraccionEstudiantilArt211 where
  | aFraudeODeshonestidadAcademica
  | bAlterarPazOIrrespetarCodigoConvivencia
  | cViolenciaDeHechoOPalabra
  | dDeteriorarODestruirInstalacionesYBienes
  | eIncumplirDisposicionesLey
  | fObstaculizarActividadesNoProtesta
  | gSocavarDignidadDifamatoria
  deriving DecidableEq, Repr, BEq

/-- Sanciones estudiantiles del Art. 212. -/
inductive SancionEstudiantilArt212 where
  | amonestacionEscrita
  | suspensionTemporal
  | separacionDefinitivaConReubicacion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

-- Fronteras explícitas para reglas mixtas (Art. 171 y Art. 207); las de Art. 5, 81 y 114
-- se declaran directamente en `clasificacion` como `.estandar_abierto`.

def fronteraArt171RacionalidadMotivacion : FormalisationBoundary :=
  { unidadId := "art-171"
  , conceptoIndeterminado :=
      "Debida motivación bajo el principio de racionalidad en traslados, traspasos y cambios administrativos"
  , motivoAbstencion :=
      "La suficiencia de la motivación administrativa e idoneidad institucional no es reducible a un umbral numérico fijo."
  , autoridadInterprete :=
      "Autoridad Educativa Nacional y jurisdicción contencioso-administrativa"
  }

def fronteraArt207Negligencia : FormalisationBoundary :=
  { unidadId := "art-207"
  , conceptoIndeterminado :=
      "Actuar con negligencia en el cumplimiento de obligaciones educativas"
  , motivoAbstencion :=
      "La calificación de negligencia y el respeto a los principios de proporcionalidad y debido proceso requieren valoración fáctica en sumario."
  , autoridadInterprete :=
      "Rector/Director, Director Distrital o JDRC según competencia"
  }

-- ============================================================================
-- 4. Funciones ejecutables y constantes cableadas (0 constantes muertas)
-- ============================================================================

-- Título I (Arts. 2, 11, 13-1)
def aplicaLOEIArt2 (a : AmbitoEducativo) : Bool :=
  match a with
  | .educacionSuperior => false
  | _ => true

def esComponenteProyectoVidaArt11 (personal vocacional profesional social : Bool) : Bool :=
  personal && vocacional && profesional && social

-- Título II (Arts. 17, 18, 22)
def diasVacacionesAnualesDocenteArt17 : Dias := ⟨30⟩
def horasPermisoDiarioCuidadoArt17 : Horas := ⟨2⟩
def maxConsanguinidadCuidadoArt17 : Nat := 4
def maxAfinidadCuidadoArt17 : Nat := 2
def plazoMaximoDenunciaViolenciaHorasArt18_112 : Horas := ⟨48⟩

def permisoCuidadoFamiliarProcedeArt17
    (gradoConsanguinidad gradoAfinidad : Nat) (discapacidadSeveraOCatastrofica : Bool) : Bool :=
  discapacidadSeveraOCatastrofica &&
  (decide (1 ≤ gradoConsanguinidad && gradoConsanguinidad ≤ maxConsanguinidadCuidadoArt17) ||
   decide (1 ≤ gradoAfinidad && gradoAfinidad ≤ maxAfinidadCuidadoArt17))

def horasPermisoCuidadoConcedidasArt17
    (gradoConsanguinidad gradoAfinidad : Nat) (discapacidadSeveraOCatastrofica : Bool) : Horas :=
  if permisoCuidadoFamiliarProcedeArt17 gradoConsanguinidad gradoAfinidad discapacidadSeveraOCatastrofica
  then horasPermisoDiarioCuidadoArt17 else ⟨0⟩

def vacacionesEfectivasDocenteArt17 (diasSolicitados : Dias) : Bool :=
  decide (diasSolicitados.valor ≤ diasVacacionesAnualesDocenteArt17.valor)

def denunciaViolenciaEnPlazoArt18_112 (horasDesdeConocimiento : Horas) : Bool :=
  decide (horasDesdeConocimiento.valor ≤ plazoMaximoDenunciaViolenciaHorasArt18_112.valor)

-- Título III Cap. I–III: Financiamiento, Consejo Nacional y Desconcentración (Arts. 27–48)
def pisoPresupuestoPIBBpsArt27 : PuntosBase := ⟨600⟩          -- 6 % del PIB
def topeGastoAdministrativoBpsArt27 : PuntosBase := ⟨1000⟩    -- 10 % de egresos permanentes
def incrementoAnualPIBBpsDG17 : PuntosBase := ⟨50⟩            -- 0,5 % anual del PIB

def cumplePisoPresupuestoEducacionArt27 (asignacionBpsPIB : PuntosBase) : Bool :=
  decide (pisoPresupuestoPIBBpsArt27.valor ≤ asignacionBpsPIB.valor)

def cumpleTopeAdministrativoArt27 (egresosPermanentes gastoCentralDesconcentrado : CentavosUSD) : Bool :=
  decide (gastoCentralDesconcentrado.valor ≤ aplicarPuntosBase egresosPermanentes.valor topeGastoAdministrativoBpsArt27)

def asignacionSiguienteAnioConRemanenteArt27
    (asignacionBase remanenteNoDevengadoYNoComprometido : CentavosUSD) : CentavosUSD :=
  ⟨asignacionBase.valor + remanenteNoDevengadoYNoComprometido.valor⟩

def incrementoAnualPresupuestoDG17 (baseInicial baseCodificado pibEstimado : CentavosUSD) : CentavosUSD :=
  ⟨max baseInicial.valor baseCodificado.valor + aplicarPuntosBase pibEstimado.valor incrementoAnualPIBBpsDG17⟩

def miembrosInstanciaConsultivaArt31 : Nat := 14
def miembrosInstanciaVeedoraArt33 : Nat := 15
def periodoConsejoNacionalAniosArt35 : Anios := ⟨4⟩
def frecuenciaMinSesionesSemestreArt30 : Nat := 1

def totalMiembrosInstanciaConsejoArt31_33 (esConsultiva : Bool) : Nat :=
  if esConsultiva then miembrosInstanciaConsultivaArt31 else miembrosInstanciaVeedoraArt33

def consejoNacionalCumpleSesionesArt30 (sesionesEnSemestre : Nat) : Bool :=
  decide (frecuenciaMinSesionesSemestreArt30 ≤ sesionesEnSemestre)

def periodoConsejoValidoArt35 (aniosEnFunciones : Anios) : Bool :=
  decide (aniosEnFunciones.valor ≤ periodoConsejoNacionalAniosArt35.valor)

def umbralHabitantesMultiplesDistritosArt43 : Nat := 200000

def permiteMultiplesDistritosArt43 (habitantesCiudad : Nat) : Bool :=
  decide (umbralHabitantesMultiplesDistritosArt43 < habitantesCiudad)

-- Título III Cap. IV–V: Niveles, Modalidades, DECE y Homologación (Arts. 52–81)
def edadMaxPrimeraInfanciaArt53 : Anios := ⟨3⟩
def edadMinInicialArt54 : Anios := ⟨3⟩
def edadMaxInicialArt54 : Anios := ⟨5⟩
def duracionEGBAniosArt56 : Anios := ⟨10⟩
def duracionBachilleratoAniosArt57 : Anios := ⟨3⟩
def duracionBTPAniosArt60 : Anios := ⟨1⟩
def diasLaborablesPresencialArt62 : Dias := ⟨200⟩
def requisitoGradoArtesanalArt69 : Nat := 7
def edadMinInconclusaEGBArt70 : Anios := ⟨15⟩
def edadMinInconclusaBachArt70 : Anios := ⟨18⟩
def topeEstudiantesPorDECEArt76 : Nat := 450

def duracionTotalEscolaridadObligatoriaAniosArt56_57 : Anios :=
  ⟨duracionEGBAniosArt56.valor + duracionBachilleratoAniosArt57.valor⟩

def correspondeEducacionInicialArt54 (edad : Anios) : Bool :=
  decide (edadMinInicialArt54.valor ≤ edad.valor && edad.valor ≤ edadMaxInicialArt54.valor)

def correspondePrimeraInfanciaArt53 (edad : Anios) : Bool :=
  decide (edad.valor ≤ edadMaxPrimeraInfanciaArt53.valor)

def cumpleIngresoBTPArt60 (tieneTituloBachiller : Bool) (duracionAnios : Anios) : Bool :=
  tieneTituloBachiller && decide (duracionAnios.valor == duracionBTPAniosArt60.valor)

def cumpleAnioLectivoPresencialArt62 (m : ModalidadEducativa) (dias : Dias) : Bool :=
  match m with
  | .presencial => decide (diasLaborablesPresencialArt62.valor ≤ dias.valor)
  | _ => true

def admiteFormacionArtesanalArt69 (ultimoAnioEGB : Nat) : Bool :=
  decide (requisitoGradoArtesanalArt69 ≤ ultimoAnioEGB)

def calificaEscolaridadInconclusaIntensivaArt70 (edad : Anios) (paraBachillerato : Bool) : Bool :=
  if paraBachillerato then decide (edadMinInconclusaBachArt70.valor < edad.valor)
  else decide (edadMinInconclusaEGBArt70.valor < edad.valor)

def cumpleRatioDECEArt76 (estudiantes profesionalesDECE : Nat) : Bool :=
  decide (estudiantes ≤ profesionalesDECE * topeEstudiantesPorDECEArt76)

def requiereAtencionPorNucleoDECEArt76 (estudiantesInstitucion : Nat) : Bool :=
  decide (estudiantesInstitucion < topeEstudiantesPorDECEArt76)

-- Título III Cap. VI: Sostenimientos (Arts. 82–107)
def minimoGratuidadBpsArt88 : PuntosBase := ⟨500⟩   -- 5 % matriculados FF.AA./PN
def minimoBecasBpsArt88 : PuntosBase := ⟨500⟩       -- 5 % monto anual matrícula/pensiones
def inhabilidadPromotorRevocadoAniosArt92 : Anios := ⟨5⟩
def moraMaximaNotificacionMesesArt94 : Meses := ⟨3⟩
def distanciaMinEscuelaEmpleadorKmArt101 : Nat := 2
def demandaMinEscuelaEmpleadorArt101 : Nat := 20

def cumpleCuotaGratuidadYBecasFFAAArt88
    (totalMatriculados gratuitos ingresosAnualesCentavos becasCentavos : Nat) : Bool :=
  decide ((totalMatriculados * minimoGratuidadBpsArt88.valor) / 10000 ≤ gratuitos) &&
  decide (aplicarPuntosBase ingresosAnualesCentavos minimoBecasBpsArt88 ≤ becasCentavos)

def promotorPuedeCrearNuevaInstitucionArt92
    (fueRevocado revocadoPorViolenciaSexual : Bool) (aniosDesdeRevocatoria : Anios) : Bool :=
  if !fueRevocado then true
  else if revocadoPorViolenciaSexual then false
  else decide (inhabilidadPromotorRevocadoAniosArt92.valor ≤ aniosDesdeRevocatoria.valor)

def puedeNotificarMoraDistritoArt94 (mesesMora : Meses) : Bool :=
  decide (moraMaximaNotificacionMesesArt94.valor < mesesMora.valor)

def institucionPuedePrivarAccesoPorMoraArt94 (distritoYaAsignoCupo : Bool) : Bool :=
  distritoYaAsignoCupo

def empleadorObligadoCrearEscuelaArt101 (distanciaCentroPobladoKm demandaEstudiantil : Nat) : Bool :=
  decide (distanciaMinEscuelaEmpleadorKmArt101 < distanciaCentroPobladoKm) &&
  decide (demandaMinEscuelaEmpleadorArt101 ≤ demandaEstudiantil)

-- Título III Cap. VII–IX: Protección, JDRC, INEVAL y SEIB (Arts. 108–163)
def admiteMecanismoAlternativoArt125 (t : TipologiaViolenciaOConflicto) : Bool :=
  match t with
  | .conflictoEscolarSinPoder => true
  | _ => false

def abogadosJDRCArt127 : Nat := 3
def periodoJDRCAniosArt127 : Anios := ⟨6⟩
def miembrosJuntaINEVALArt137 : Nat := 4
def experienciaMinINEVALAniosArt138_141 : Anios := ⟨10⟩
def cicloPlanEstrategicoINEVALAniosArt139 : Anios := ⟨4⟩
def periodoDirectorINEVALAniosArt140 : Anios := ⟨4⟩
def periodoConsejoSEIBAniosArt153 : Anios := ⟨2⟩
def maxPeriodosConsejoSEIBArt153 : Nat := 2

def jdrcConformacionValidaArt127 (abogados : Nat) (aniosPeriodo : Anios) : Bool :=
  decide (abogados == abogadosJDRCArt127) && decide (aniosPeriodo.valor ≤ periodoJDRCAniosArt127.valor)

def inevalGobernanzaValidaArt137_140 (miembrosJunta : Nat) (aniosPlan aniosDirector : Anios) : Bool :=
  decide (miembrosJunta == miembrosJuntaINEVALArt137) &&
  decide (aniosPlan.valor ≤ cicloPlanEstrategicoINEVALAniosArt139.valor) &&
  decide (aniosDirector.valor ≤ periodoDirectorINEVALAniosArt140.valor)

def aniosMaximosConsejoSEIBArt153 (conReeleccion : Bool) : Anios :=
  if conReeleccion then ⟨maxPeriodosConsejoSEIBArt153 * periodoConsejoSEIBAniosArt153.valor⟩
  else periodoConsejoSEIBAniosArt153

def cumpleRequisitosINEVALArt138_141 (tituloCuartoNivel conocimientoEvaluacion : Bool) (aniosEjercicio : Anios) : Bool :=
  tituloCuartoNivel && conocimientoEvaluacion &&
  decide (experienciaMinINEVALAniosArt138_141.valor ≤ aniosEjercicio.valor)

def consejoSEIBPuedeReelegirseArt153 (periodosCumplidos : Nat) : Bool :=
  decide (periodosCumplidos < maxPeriodosConsejoSEIBArt153)

-- Título IV: Carrera Docente, Concursos, Directivos, Escalafón y Jornada (Arts. 164–203)
def edadMinIngresoCarreraArt166 : Anios := ⟨18⟩
def maxAniosReubicaCambioResidenciaArt170 : Anios := ⟨2⟩
def ventanaPermanenciaReubicaAniosArt170 : Anios := ⟨5⟩
def maxMesesCambioAdminArt171 : Meses := ⟨10⟩
def edadMaxHijoTrasladoArt171 : Anios := ⟨12⟩
def maxDiasConcursoVacantesArt173 : Dias := ⟨60⟩
def vigenciaBancoElegiblesAniosArt174 : Anios := ⟨6⟩
def caducidadApelacionPruebaDiasArt175 : Dias := ⟨30⟩
def minAniosRuralesPreferenciaArt177 : Anios := ⟨2⟩
def plazoNombramientoDefinitivoDiasArt178 : Dias := ⟨30⟩
def plazoSolicitudRecalificacionDiasArt179 : Dias := ⟨5⟩
def plazoResolucionRecalificacionDiasArt179 : Dias := ⟨30⟩
def periodoDirectivoAniosArt182 : Anios := ⟨5⟩
def maxDuracionEncargoDirectivoMesesArt182 : Meses := ⟨3⟩
def maxConvocatoriaVacanteDirectivoMesesArt183 : Meses := ⟨3⟩
def minExperienciaRectorAniosArt184 : Anios := ⟨10⟩
def minExperienciaVicerrectorAniosArt184 : Anios := ⟨5⟩
def jornadaSemanalHorasArt192 : Horas := ⟨40⟩
def jornadaDiariaMaxHorasArt192 : Horas := ⟨8⟩
def aniosServicioReconocimientoArt201 : Anios := ⟨25⟩
def mesReconocimientoArt201 : Nat := 4
def diaReconocimientoArt201 : Nat := 13

def puedeIngresarCarreraPublicaArt166_167
    (edad : Anios) (tituloRegistrado apto ganoConcurso evalPsicologica anioRural : Bool)
    (prohibidoOCondenadoODestituidoOJubilado : Bool) : Bool :=
  !prohibidoOCondenadoODestituidoOJubilado &&
  decide (edadMinIngresoCarreraArt166.valor < edad.valor) &&
  tituloRegistrado && apto && ganoConcurso && evalPsicologica && anioRural

def reubicacionConCambioResidenciaValidaArt170
    (mismaZona esPrimeraVez : Bool) (duracionReubicacion aniosEnCarrera : Anios) : Bool :=
  mismaZona && esPrimeraVez &&
  decide (duracionReubicacion.valor ≤ maxAniosReubicaCambioResidenciaArt170.valor) &&
  decide (aniosEnCarrera.valor ≤ ventanaPermanenciaReubicaAniosArt170.valor)

def cambioAdministrativoEnTopeArt171 (mesesEnAnioCalendario : Meses) : Bool :=
  decide (mesesEnAnioCalendario.valor ≤ maxMesesCambioAdminArt171.valor)

def calificaTrasladoHijoMenorArt171 (edadHijo : Anios) : Bool :=
  decide (edadHijo.valor < edadMaxHijoTrasladoArt171.valor)

def concursoVacantesEnPlazoArt173 (dias : Dias) : Bool :=
  decide (dias.valor ≤ maxDiasConcursoVacantesArt173.valor)

def apelacionPruebaEnTerminoArt175 (dias : Dias) : Bool :=
  decide (dias.valor ≤ caducidadApelacionPruebaDiasArt175.valor)

def nombramientoDefinitivoEnPlazoArt178 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoNombramientoDefinitivoDiasArt178.valor)

def periodoDirectivoValidoArt182 (anios : Anios) : Bool :=
  decide (anios.valor ≤ periodoDirectivoAniosArt182.valor)

def convocatoriaVacanteDirectivoEnPlazoArt183 (meses : Meses) : Bool :=
  decide (meses.valor ≤ maxConvocatoriaVacanteDirectivoMesesArt183.valor)

def elegiblePreferentePorZonaRuralArt177 (aniosRurales : Anios) : Bool :=
  decide (minAniosRuralesPreferenciaArt177.valor < aniosRurales.valor)

def enPlazoBancoElegiblesArt174 (aniosEnRegistro : Anios) : Bool :=
  decide (aniosEnRegistro.valor ≤ vigenciaBancoElegiblesAniosArt174.valor)

def recalificacionEnTerminoArt179 (diasSolicitud diasResolucion : Dias) : Bool :=
  decide (diasSolicitud.valor ≤ plazoSolicitudRecalificacionDiasArt179.valor) &&
  decide (diasResolucion.valor ≤ plazoResolucionRecalificacionDiasArt179.valor)

def cumpleExperienciaDirectivoArt184 (f : FuncionCarreraDocente) (aniosDocencia : Anios) : Bool :=
  match f with
  | .rectorODirector => decide (minExperienciaRectorAniosArt184.valor ≤ aniosDocencia.valor)
  | .vicerrectorOSubdirector | .inspectorOSubinspector =>
    decide (minExperienciaVicerrectorAniosArt184.valor ≤ aniosDocencia.valor)
  | _ => true

def encargoDirectivoEnPlazoArt182 (mesesEncargo : Meses) : Bool :=
  decide (mesesEncargo.valor ≤ maxDuracionEncargoDirectivoMesesArt182.valor)

-- Escalafón docente Art. 187 (10 categorías J..A, escalas SP1..SP9)
def escalaSPDeCategoriaArt187 (c : CategoriaEscalafon) : Nat :=
  match c with
  | .catJ | .catI | .catH => 1
  | .catG => 3
  | .catF => 4
  | .catE => 5
  | .catD => 6
  | .catC => 7
  | .catB => 8
  | .catA => 9

def aniosAscensoDesdeGArt187 (c : CategoriaEscalafon) : Option Anios :=
  match c with
  | .catG => some ⟨0⟩
  | .catF => some ⟨4⟩
  | .catE => some ⟨8⟩
  | .catD => some ⟨12⟩
  | .catC => some ⟨16⟩
  | .catB => some ⟨20⟩
  | .catA => some ⟨24⟩
  | _ => none

def aniosAscensoViaTecnicaArt187 (c : CategoriaEscalafon) : Option Anios :=
  match c with
  | .catF => some ⟨12⟩
  | .catE => some ⟨16⟩
  | .catD => some ⟨20⟩
  | .catC => none  -- Anomalía Art. 187: Categoría C omite vía técnica y repite "licenciado 24 años"
  | .catB => some ⟨28⟩
  | .catA => some ⟨32⟩
  | _ => none

def aniosMinimosEscalafonArt187 (t : TitulacionDocente) (c : CategoriaEscalafon) : Option Anios :=
  match t, c with
  | .tecnicoOTecnologicoOtrasAreas, .catJ => some ⟨0⟩
  | .tecnicoOTecnologicoEducacion, .catI => some ⟨0⟩
  | .licenciadoCienciasEducacion, .catH => some ⟨0⟩
  | .cuartoNivelEducacion, .catH => some ⟨0⟩
  | .licenciadoCienciasEducacion, .catG => some ⟨0⟩
  | .posgradoDocenciaOtraDisciplina, .catG => some ⟨0⟩
  | .licenciadoCienciasEducacion, .catC => some ⟨24⟩ -- Literal del inciso Categoría C
  | .tecnicoOTecnologicoEducacion, _ => aniosAscensoViaTecnicaArt187 c
  | .licenciadoCienciasEducacion, _ => aniosAscensoDesdeGArt187 c
  | .posgradoDocenciaOtraDisciplina, _ => aniosAscensoDesdeGArt187 c
  | _, _ => none

def generaHorasExtrasArt192 (horasDiarias : Horas) : Bool :=
  decide (jornadaDiariaMaxHorasArt192.valor < horasDiarias.valor)

def cumpleJornadaSemanalArt192 (horasSemanales : Horas) : Bool :=
  decide (horasSemanales.valor == jornadaSemanalHorasArt192.valor)

def calificaReconocimientoDocenteArt201 (aniosServicio : Anios) (fecha : FechaCalendario) : Bool :=
  decide (aniosServicioReconocimientoArt201.valor ≤ aniosServicio.valor) &&
  decide (fecha.mes == mesReconocimientoArt201 && fecha.dia == diaReconocimientoArt201)

def docentePrivadoRequiereEvaluacionArt202 (materiaConfesionalOArtePagadaPrivado : Bool) : Bool :=
  !materiaConfesionalOArtePagadaPrivado

def cumplePisoSalarialPrivadoArt203 (remuneracionSBU : SBU) : Bool :=
  decide (1 ≤ remuneracionSBU.cantidad)

-- Título V: Régimen Disciplinario y Sancionatorio (Arts. 204–227)
def multaLeveBpsArt210 : PuntosBase := ⟨1000⟩  -- 10 % de remuneración
def suspensionReincidenciaLeveDiasArt210 : Dias := ⟨30⟩
def suspensionMinGraveDiasArt210 : Dias := ⟨31⟩
def suspensionMaxGraveDiasArt210 : Dias := ⟨60⟩
def multaMinGraveParticularSBUArt213 : SBU := ⟨11⟩
def multaMaxGraveParticularSBUArt213 : SBU := ⟨20⟩
def multaMinMuyGraveParticularSBUArt213 : SBU := ⟨21⟩
def multaMaxMuyGraveParticularSBUArt213 : SBU := ⟨50⟩
def multaMinNegligenciaParticularSBUArt213 : SBU := ⟨1⟩
def multaMaxNegligenciaParticularSBUArt213 : SBU := ⟨50⟩

/-- Remisión literal errónea en Art. 210.a: el "artículo precedente" es Art. 209 (muy graves), no Art. 207 (leves). -/
def articuloRemitidoPorArt210a : Nat := 209
def articuloRealFaltasLeves : Nat := 207

def sancionLeveDocenteArt210 (rmuCentavos : CentavosUSD) (reincidente : Bool) : CentavosUSD × Dias :=
  if reincidente then (⟨0⟩, suspensionReincidenciaLeveDiasArt210)
  else (⟨aplicarPuntosBase rmuCentavos.valor multaLeveBpsArt210⟩, ⟨0⟩)

def remisionArt210aEsInconsistente (numArtReal : Nat) : Bool :=
  decide (numArtReal == articuloRealFaltasLeves) && decide (articuloRemitidoPorArt210a != numArtReal)

def autoridadSancionadoraLiteralArt210 (g : GravedadInfraccionDocente) : AutoridadSancionadoraDocente :=
  match g with
  | .leve => .rectorODirectorInstitucion
  | .grave => .directorDistrital
  | .muyGrave => .autoridadNominadoraAEN

def autoridadSancionadoraArt128b (g : GravedadInfraccionDocente) : AutoridadSancionadoraDocente :=
  match g with
  | .leve => .rectorODirectorInstitucion
  | .grave | .muyGrave => .juntaDistritalResolucionConflictos

def sancionEstudianteArt212 (inf : InfraccionEstudiantilArt211) (reincidente : Bool) :
    Option SancionEstudiantilArt212 :=
  match inf with
  | .bAlterarPazOIrrespetarCodigoConvivencia =>
    some (if reincidente then .suspensionTemporal else .amonestacionEscrita)
  | .eIncumplirDisposicionesLey | .fObstaculizarActividadesNoProtesta =>
    some (if reincidente then .separacionDefinitivaConReubicacion else .suspensionTemporal)
  | .aFraudeODeshonestidadAcademica | .cViolenciaDeHechoOPalabra | .gSocavarDignidadDifamatoria =>
    some .separacionDefinitivaConReubicacion
  | .dDeteriorarODestruirInstalacionesYBienes =>
    none -- Anomalía: Art. 211.d queda sin sanción asignada en Art. 212

def multaParticularEnRangoArt213 (g : GravedadInfraccionDocente) (multa : SBU) : Bool :=
  match g with
  | .leve => false
  | .grave => decide (multaMinGraveParticularSBUArt213.cantidad ≤ multa.cantidad &&
                      multa.cantidad ≤ multaMaxGraveParticularSBUArt213.cantidad)
  | .muyGrave => decide (multaMinMuyGraveParticularSBUArt213.cantidad ≤ multa.cantidad &&
                         multa.cantidad ≤ multaMaxMuyGraveParticularSBUArt213.cantidad)

def multaNegligenciaParticularEnRangoArt213 (multa : SBU) : Bool :=
  decide (multaMinNegligenciaParticularSBUArt213.cantidad ≤ multa.cantidad &&
          multa.cantidad ≤ multaMaxNegligenciaParticularSBUArt213.cantidad)

def suspensionGraveDocenteEnRangoArt210 (d : Dias) : Bool :=
  decide (suspensionMinGraveDiasArt210.valor ≤ d.valor && d.valor ≤ suspensionMaxGraveDiasArt210.valor)

-- Disposiciones Generales (DG4, DG7, DG8, DG9, DG10, DG17, DG19, DG29, DG31)
def cicloActualizacionTextosAniosDG4 : Anios := ⟨3⟩
def nombramientoProvisionalArteAniosDG7 : Anios := ⟨6⟩
def aportePatronalIESSBpsDG8 : PuntosBase := ⟨915⟩   -- 9,15 %
def aportePersonalIESSBpsDG8 : PuntosBase := ⟨1135⟩  -- 11,35 %
def sbuPorAnioJubilacionDG9 : SBU := ⟨5⟩
def inicioAnioJubilacionDG9 : Anios := ⟨5⟩
def topeJubilacionSBU_DG9 : SBU := ⟨150⟩
def umbralContratoNombramientoAniosDG10 : Anios := ⟨4⟩
def cicloEvalOrientacionVocacionalAniosDG19 : Anios := ⟨4⟩
def duracionMinAndragogicoMesesDG29 : Meses := ⟨6⟩
def franjaFronterizaKmDG31 : Nat := 40

def actualizacionTextosEnCicloDG4 (anios : Anios) : Bool :=
  decide (anios.valor ≤ cicloActualizacionTextosAniosDG4.valor)

def nombramientoArtisticoEnPlazoDG7 (anios : Anios) : Bool :=
  decide (anios.valor ≤ nombramientoProvisionalArteAniosDG7.valor)

def contratoHabilitaNombramientoDG10 (aniosContrato : Anios) : Bool :=
  decide (umbralContratoNombramientoAniosDG10.valor < aniosContrato.valor)

def evalVocacionalEnCicloDG19 (anios : Anios) : Bool :=
  decide (anios.valor ≤ cicloEvalOrientacionVocacionalAniosDG19.valor)

def programaAndragogicoValidoDG29 (meses : Meses) : Bool :=
  decide (duracionMinAndragogicoMesesDG29.valor ≤ meses.valor)

def enFranjaFronterizaEducativaDG31 (distanciaKm : Nat) : Bool :=
  decide (distanciaKm ≤ franjaFronterizaKmDG31)

def incentivoJubilacionSBU_DG9 (aniosServicio : Anios) : SBU :=
  if aniosServicio.valor < inicioAnioJubilacionDG9.valor then ⟨0⟩
  else ⟨min ((aniosServicio.valor - inicioAnioJubilacionDG9.valor) * sbuPorAnioJubilacionDG9.cantidad)
            topeJubilacionSBU_DG9.cantidad⟩

def cumpleAporteIESS_DG8 (rmuCentavos aportePatronal aportePersonal : CentavosUSD) : Bool :=
  decide (aplicarPuntosBase rmuCentavos.valor aportePatronalIESSBpsDG8 ≤ aportePatronal.valor) &&
  decide (aplicarPuntosBase rmuCentavos.valor aportePersonalIESSBpsDG8 ≤ aportePersonal.valor)

-- Disposiciones Transitorias clave y contradicción DG7 vs DT42
def nombramientoProvisionalArteAniosDT42 : Anios := ⟨5⟩

def nombramientoArtisticoEnPlazoDT42 (anios : Anios) : Bool :=
  decide (anios.valor ≤ nombramientoProvisionalArteAniosDT42.valor)

inductive PlazoTransitorioLOEI where
  | dt1DistritosCircuitos1Anio
  | dt3Ineval90Dias
  | dt6Reorganizacion5Anios
  | dt7CentrosInfantiles2Anios
  | dt9Unidocentes3Anios
  | dt11Seib10Anios
  | dt17IdiomaExtranjero180Dias
  | dt34Prescripcion15Anios
  | dt36PlanViolencia6Meses
  | dt40CronogramaH_I_30Dias
  | dt43AportesIess60Dias
  | dt49Sercop45Dias
  | dt55Inclusion12Meses
  | dt66EleccionSeib120Dias
  | dt69Reincorporacion15Dias
  | dt74Escalafon25Anios
  | dt75Profesionalizacion10Anios
  | dt76Cronograma10Meses
  | dt79Lactarios365Dias
  deriving DecidableEq, Repr, BEq

def limitePlazoTransitorio (p : PlazoTransitorioLOEI) : Nat :=
  match p with
  | .dt1DistritosCircuitos1Anio => 1
  | .dt3Ineval90Dias => 90
  | .dt6Reorganizacion5Anios => 5
  | .dt7CentrosInfantiles2Anios => 2
  | .dt9Unidocentes3Anios => 3
  | .dt11Seib10Anios => 10
  | .dt17IdiomaExtranjero180Dias => 180
  | .dt34Prescripcion15Anios => 15
  | .dt36PlanViolencia6Meses => 6
  | .dt40CronogramaH_I_30Dias => 30
  | .dt43AportesIess60Dias => 60
  | .dt49Sercop45Dias => 45
  | .dt55Inclusion12Meses => 12
  | .dt66EleccionSeib120Dias => 120
  | .dt69Reincorporacion15Dias => 15
  | .dt74Escalafon25Anios => 25
  | .dt75Profesionalizacion10Anios => 10
  | .dt76Cronograma10Meses => 10
  | .dt79Lactarios365Dias => 365

def cumplePlazoTransitorio (p : PlazoTransitorioLOEI) (transcurrido : Nat) : Bool :=
  decide (transcurrido ≤ limitePlazoTransitorio p)

def presupuestoProrrogadoEsEneroAnteriorDR1 (esGadOSistemaEducativo : Bool) : Bool :=
  esGadOSistemaEducativo

def gadPuedeCrearInstitucionEducativaDR2 (observaCurriculoNacional : Bool) : Bool :=
  observaCurriculoNacional

def derogaNormaPreviaDD (publicadaVigenciaNuevaLey : Bool) : Bool :=
  publicadaVigenciaNuevaLey

-- ============================================================================
-- 5. Clasificación exhaustiva 378/378 en orden exacto del corpus
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Objeto declarativo: normar el Sistema Nacional de Educación intercultural y plurinacional.", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_derrotable, resumen := "Ámbito nacional del derecho a la educación, con excepción expresa de la educación superior.", funcionesAsociadas := ["aplicaLOEIArt2"] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Remisión a principios constitucionales, DDHH y COA.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .no_operativa, resumen := "Principios de acceso universal, no discriminación e igualdad de oportunidades.", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .estandar_abierto { unidadId := "art-5", conceptoIndeterminado := "Principio del interés superior de niños, niñas y adolescentes y escucha efectiva de su opinión", motivoAbstencion := "Su ponderación depende de la situación concreta, madurez y contexto particular de cada niña, niño o adolescente.", autoridadInterprete := "Autoridad Educativa Nacional, JDRC o juez competente" }, resumen := "Principios de interés superior, interculturalidad, laicismo y gratuidad.", funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .no_operativa, resumen := "Principios de libertad de enseñanza, educación para la democracia y calidad.", funcionesAsociadas := [] }
  , { unidadId := "art-7", categoria := .no_operativa, resumen := "Principios de atención prioritaria y corresponsabilidad.", funcionesAsociadas := [] }
  , { unidadId := "art-8", categoria := .no_operativa, resumen := "Enfoques de derechos humanos, primera infancia, género, movilidad humana e inclusión.", funcionesAsociadas := [] }
  , { unidadId := "art-9", categoria := .no_operativa, resumen := "Fines generales de la educación ecuatoriana.", funcionesAsociadas := [] }
  , { unidadId := "art-10", categoria := .no_operativa, resumen := "Titularidad universal del derecho a la educación de calidad, laica, libre y gratuita.", funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .definicion, resumen := "Definición del proyecto de vida integral y sus cuatro dimensiones.", funcionesAsociadas := ["esComponenteProyectoVidaArt11"] }
  , { unidadId := "art-12", categoria := .no_operativa, resumen := "Obligación estatal ineludible y 4 características: disponibilidad, aceptabilidad, asequibilidad y accesibilidad.", funcionesAsociadas := [] }
  , { unidadId := "art-13", categoria := .no_operativa, resumen := "Catálogo de obligaciones estatales para el cumplimiento progresivo del derecho a la educación.", funcionesAsociadas := [] }
  , { unidadId := "art-13-1", categoria := .no_operativa, resumen := "Mandato de incorporar contenidos de seguridad digital en el currículo nacional.", funcionesAsociadas := [] }
  , { unidadId := "art-14", categoria := .no_operativa, resumen := "Catálogo de derechos de los estudiantes.", funcionesAsociadas := [] }
  , { unidadId := "art-15", categoria := .no_operativa, resumen := "Catálogo de obligaciones y responsabilidades estudiantiles.", funcionesAsociadas := [] }
  , { unidadId := "art-16", categoria := .no_operativa, resumen := "Garantías de participación ciudadana y estudiantil.", funcionesAsociadas := [] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Derechos docentes públicos: 30 días de vacaciones anuales y 2 horas diarias de permiso para cuidado hasta 4.º consanguinidad / 2.º afinidad.", funcionesAsociadas := ["vacacionesEfectivasDocenteArt17", "permisoCuidadoFamiliarProcedeArt17", "horasPermisoCuidadoConcedidasArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Obligaciones docentes, incluyendo elevar denuncia de violencia en un plazo máximo de 48 horas.", funcionesAsociadas := ["denunciaViolenciaEnPlazoArt18_112"] }
  , { unidadId := "art-19", categoria := .no_operativa, resumen := "Derechos de madres, padres y representantes legales.", funcionesAsociadas := [] }
  , { unidadId := "art-20", categoria := .no_operativa, resumen := "Obligaciones de madres, padres y representantes legales.", funcionesAsociadas := [] }
  , { unidadId := "art-21", categoria := .no_operativa, resumen := "Corresponsabilidad estatal en la exigibilidad del derecho a la educación.", funcionesAsociadas := [] }
  , { unidadId := "art-22", categoria := .no_operativa, resumen := "Definición declarativa de comunidad educativa.", funcionesAsociadas := [] }
  , { unidadId := "art-23", categoria := .no_operativa, resumen := "Alcance individual y colectivo de derechos de la comunidad educativa.", funcionesAsociadas := [] }
  , { unidadId := "art-24", categoria := .no_operativa, resumen := "Derechos de los miembros de la comunidad educativa.", funcionesAsociadas := [] }
  , { unidadId := "art-25", categoria := .no_operativa, resumen := "Obligaciones y responsabilidades de la comunidad educativa.", funcionesAsociadas := [] }
  , { unidadId := "art-26", categoria := .no_operativa, resumen := "Objetivos generales del Sistema Nacional de Educación.", funcionesAsociadas := [] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Asignación mínima 6 % del PIB, acumulación de remanentes no ejecutados y tope del 10 % para niveles central y desconcentrados.", funcionesAsociadas := ["cumplePisoPresupuestoEducacionArt27", "cumpleTopeAdministrativoArt27", "asignacionSiguienteAnioConRemanenteArt27"] }
  , { unidadId := "art-28", categoria := .no_operativa, resumen := "Atribución de la calidad de Autoridad Educativa Nacional al Ministro del ramo.", funcionesAsociadas := [] }
  , { unidadId := "art-29", categoria := .no_operativa, resumen := "Catálogo amplio de atribuciones y deberes de la Autoridad Educativa Nacional.", funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Consejo Nacional de Educación con instancias consultiva y veedora y sesiones ordinarias al menos semestrales.", funcionesAsociadas := ["consejoNacionalCumpleSesionesArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Composición de 14 miembros de la Instancia Consultiva del Consejo Nacional de Educación.", funcionesAsociadas := ["totalMiembrosInstanciaConsejoArt31_33"] }
  , { unidadId := "art-32", categoria := .no_operativa, resumen := "Atribuciones de la Instancia Consultiva del Consejo Nacional de Educación.", funcionesAsociadas := [] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Composición de 15 miembros de la Instancia Veedora del Consejo Nacional de Educación.", funcionesAsociadas := ["totalMiembrosInstanciaConsejoArt31_33"] }
  , { unidadId := "art-34", categoria := .no_operativa, resumen := "Atribuciones de seguimiento y vigilancia de la Instancia Veedora.", funcionesAsociadas := [] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Elección vía CNE y período de 4 años para miembros del Consejo Nacional de Educación.", funcionesAsociadas := ["periodoConsejoValidoArt35"] }
  , { unidadId := "art-36", categoria := .no_operativa, resumen := "Atribuciones del Presidente del Consejo Nacional de Educación.", funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .no_operativa, resumen := "Funciones generales del Consejo Nacional de Educación.", funcionesAsociadas := [] }
  , { unidadId := "art-38", categoria := .no_operativa, resumen := "Tres niveles de gestión de la AEN: central, zonal y distrital.", funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .no_operativa, resumen := "Competencias del nivel central de la AEN.", funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .no_operativa, resumen := "Definición de niveles territoriales desconcentrados zonales y distritales.", funcionesAsociadas := [] }
  , { unidadId := "art-41", categoria := .no_operativa, resumen := "Designación y atribuciones de coordinadores zonales.", funcionesAsociadas := [] }
  , { unidadId := "art-42", categoria := .no_operativa, resumen := "Funciones del nivel zonal intercultural y bilingüe.", funcionesAsociadas := [] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Nivel distrital y facultad de crear múltiples distritos en ciudades con más de 200.000 habitantes.", funcionesAsociadas := ["permiteMultiplesDistritosArt43"] }
  , { unidadId := "art-44", categoria := .no_operativa, resumen := "Atribuciones de los Consejos Académicos Educativos.", funcionesAsociadas := [] }
  , { unidadId := "art-45", categoria := .no_operativa, resumen := "Definición del gobierno escolar en cada establecimiento.", funcionesAsociadas := [] }
  , { unidadId := "art-46", categoria := .no_operativa, resumen := "Funciones del gobierno escolar.", funcionesAsociadas := [] }
  , { unidadId := "art-47", categoria := .no_operativa, resumen := "Carácter gratuito/comunitario de los gobiernos escolares y prohibición de manejar fondos.", funcionesAsociadas := [] }
  , { unidadId := "art-48", categoria := .no_operativa, resumen := "Responsabilidades concurrentes de los Gobiernos Autónomos Municipales.", funcionesAsociadas := [] }
  , { unidadId := "art-49", categoria := .no_operativa, resumen := "Estructura general del Sistema Nacional de Educación.", funcionesAsociadas := [] }
  , { unidadId := "art-50", categoria := .no_operativa, resumen := "Educación formal y no formal, escolarizada y no escolarizada.", funcionesAsociadas := [] }
  , { unidadId := "art-51", categoria := .no_operativa, resumen := "Modalidades educativas no formales permanentes.", funcionesAsociadas := [] }
  , { unidadId := "art-52", categoria := .definicion, resumen := "Tres niveles: inicial, básico y bachillerato.", funcionesAsociadas := ["duracionTotalEscolaridadObligatoriaAniosArt56_57"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Atención y educación de la primera infancia desde el nacimiento hasta los 3 años.", funcionesAsociadas := ["correspondePrimeraInfanciaArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Nivel de educación inicial para niños y niñas entre 3 y 5 años de edad.", funcionesAsociadas := ["correspondeEducacionInicialArt54"] }
  , { unidadId := "art-55", categoria := .no_operativa, resumen := "Articulación interinstitucional para primera infancia hasta los 5 años.", funcionesAsociadas := [] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Educación General Básica obligatoria de 10 años.", funcionesAsociadas := ["duracionTotalEscolaridadObligatoriaAniosArt56_57"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Bachillerato General obligatorio de 3 años (en ciencias o técnico).", funcionesAsociadas := ["duracionTotalEscolaridadObligatoriaAniosArt56_57"] }
  , { unidadId := "art-58", categoria := .no_operativa, resumen := "Bachillerato complementario artístico impartido en Conservatorios.", funcionesAsociadas := [] }
  , { unidadId := "art-59", categoria := .no_operativa, resumen := "Reconocimiento de programas con certificados internacionales.", funcionesAsociadas := [] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Bachillerato técnico productivo optativo de 1 año con requisito de título de bachiller.", funcionesAsociadas := ["cumpleIngresoBTPArt60"] }
  , { unidadId := "art-61", categoria := .no_operativa, resumen := "Homologación de títulos de bachillerato para ingreso a educación superior.", funcionesAsociadas := [] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Tres modalidades educativas; presencial con año lectivo de 200 días laborables.", funcionesAsociadas := ["cumpleAnioLectivoPresencialArt62"] }
  , { unidadId := "art-63", categoria := .no_operativa, resumen := "Garantía de acceso, permanencia y promoción de personas con necesidades educativas específicas.", funcionesAsociadas := [] }
  , { unidadId := "art-64", categoria := .no_operativa, resumen := "Educación especializada para inclusión y eliminación de barreras.", funcionesAsociadas := [] }
  , { unidadId := "art-65", categoria := .no_operativa, resumen := "Unidad Distrital de Apoyo a la Inclusión (UDAI).", funcionesAsociadas := [] }
  , { unidadId := "art-66", categoria := .no_operativa, resumen := "Docente de apoyo a la inclusión en instituciones educativas.", funcionesAsociadas := [] }
  , { unidadId := "art-67", categoria := .no_operativa, resumen := "Equipo multidisciplinario de asesoramiento inclusivo.", funcionesAsociadas := [] }
  , { unidadId := "art-68", categoria := .no_operativa, resumen := "Atención educativa para personas con dotación superior.", funcionesAsociadas := [] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Formación artesanal alternativa al bachillerato desde séptimo año de EGB aprobado.", funcionesAsociadas := ["admiteFormacionArtesanalArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Escolaridad inconclusa intensiva para mayores de 15 años (EGB) y mayores de 18 años (bachillerato).", funcionesAsociadas := ["calificaEscolaridadInconclusaIntensivaArt70"] }
  , { unidadId := "art-71", categoria := .no_operativa, resumen := "Centros educativos comunitarios interculturales y financiamiento estatal.", funcionesAsociadas := [] }
  , { unidadId := "art-72", categoria := .no_operativa, resumen := "Definición del Departamento de Consejería Estudiantil (DECE).", funcionesAsociadas := [] }
  , { unidadId := "art-73", categoria := .no_operativa, resumen := "Atribuciones del Departamento de Consejería Estudiantil.", funcionesAsociadas := [] }
  , { unidadId := "art-74", categoria := .no_operativa, resumen := "Definición del componente vocacional en orientación.", funcionesAsociadas := [] }
  , { unidadId := "art-75", categoria := .no_operativa, resumen := "Definición del componente profesional en orientación.", funcionesAsociadas := [] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Tope máximo de 450 estudiantes por profesional DECE y atención mediante instituciones núcleo.", funcionesAsociadas := ["cumpleRatioDECEArt76", "requiereAtencionPorNucleoDECEArt76"] }
  , { unidadId := "art-77", categoria := .no_operativa, resumen := "Departamento de Consejería Estudiantil Distrital.", funcionesAsociadas := [] }
  , { unidadId := "art-78", categoria := .no_operativa, resumen := "Red distrital de Departamentos de Consejería Estudiantil.", funcionesAsociadas := [] }
  , { unidadId := "art-79", categoria := .no_operativa, resumen := "Perfiles profesionales requeridos en el DECE.", funcionesAsociadas := [] }
  , { unidadId := "art-80", categoria := .no_operativa, resumen := "Acceso a educación en privación de libertad, hospitalización o movilidad humana.", funcionesAsociadas := [] }
  , { unidadId := "art-81", categoria := .estandar_abierto { unidadId := "art-81", conceptoIndeterminado := "Criterios de flexibilidad y razonabilidad en la homologación de estudios realizados en el exterior", motivoAbstencion := "La equivalencia curricular entre sistemas educativos extranjeros requiere valoración técnico-académica caso a caso.", autoridadInterprete := "Autoridad Educativa Nacional" }, resumen := "Reconocimiento de estudios del exterior por reciprocidad, flexibilidad y razonabilidad.", funcionesAsociadas := [] }
  , { unidadId := "art-82", categoria := .no_operativa, resumen := "Clasificación general de instituciones educativas por sostenimiento.", funcionesAsociadas := [] }
  , { unidadId := "art-83", categoria := .no_operativa, resumen := "Instituciones educativas públicas laicas y gratuitas.", funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .no_operativa, resumen := "Instituciones educativas fiscomisionales con financiamiento estatal total o parcial.", funcionesAsociadas := [] }
  , { unidadId := "art-85", categoria := .no_operativa, resumen := "Instituciones fiscomisionales de Fuerzas Armadas y Policía Nacional.", funcionesAsociadas := [] }
  , { unidadId := "art-86", categoria := .no_operativa, resumen := "Financiamiento mixto (PGE y matrículas/pensiones) de fiscomisionales FF.AA./PN.", funcionesAsociadas := [] }
  , { unidadId := "art-87", categoria := .no_operativa, resumen := "Facultad de cobro de matrículas y pensiones reguladas en fiscomisionales FF.AA./PN.", funcionesAsociadas := [] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Cuota mínima del 5 % de gratuidad en matrícula y 5 % en becas/descuentos en fiscomisionales FF.AA./PN.", funcionesAsociadas := ["cumpleCuotaGratuidadYBecasFFAAArt88"] }
  , { unidadId := "art-89", categoria := .no_operativa, resumen := "Coordinación AEN–Defensa/Interior para normativa fiscomisional FF.AA./PN.", funcionesAsociadas := [] }
  , { unidadId := "art-90", categoria := .no_operativa, resumen := "Designación de directivos en fiscomisionales FF.AA./PN.", funcionesAsociadas := [] }
  , { unidadId := "art-91", categoria := .no_operativa, resumen := "Asignación de cupos alternativos cuando no exista fiscomisional FF.AA./PN.", funcionesAsociadas := [] }
  , { unidadId := "art-92", categoria := .regla_derrotable, resumen := "Establecimientos particulares, reembolso de cobros no autorizados e inhabilidad de 5 años (o perpetua por violencia sexual) tras revocatoria.", funcionesAsociadas := ["promotorPuedeCrearNuevaInstitucionArt92"] }
  , { unidadId := "art-93", categoria := .no_operativa, resumen := "Asignaturas adicionales en fiscomisionales de FF.AA. y Policía Nacional.", funcionesAsociadas := [] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Derechos de particulares y regla de mora superior a 3 meses con prohibición de privar acceso antes de reubicación distrital.", funcionesAsociadas := ["puedeNotificarMoraDistritoArt94", "institucionPuedePrivarAccesoPorMoraArt94"] }
  , { unidadId := "art-95", categoria := .no_operativa, resumen := "Deberes y obligaciones de establecimientos educativos particulares.", funcionesAsociadas := [] }
  , { unidadId := "art-96", categoria := .no_operativa, resumen := "Obligación de cursos gratuitos de refuerzo académico.", funcionesAsociadas := [] }
  , { unidadId := "art-97", categoria := .no_operativa, resumen := "Establecimientos educativos particulares binacionales.", funcionesAsociadas := [] }
  , { unidadId := "art-98", categoria := .no_operativa, resumen := "Requisitos mínimos de autorización de creación y funcionamiento.", funcionesAsociadas := [] }
  , { unidadId := "art-99", categoria := .no_operativa, resumen := "Requisitos de renovación de autorización de funcionamiento.", funcionesAsociadas := [] }
  , { unidadId := "art-100", categoria := .no_operativa, resumen := "Fondos empresariales no deducibles de impuestos para establecimientos educativos.", funcionesAsociadas := [] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Obligación patronal de crear escuela cuando el centro dista > 2 km y hay ≥ 20 niños/adolescentes.", funcionesAsociadas := ["empleadorObligadoCrearEscuelaArt101"] }
  , { unidadId := "art-102", categoria := .no_operativa, resumen := "Instituciones educativas municipales financiadas por GADs.", funcionesAsociadas := [] }
  , { unidadId := "art-103", categoria := .no_operativa, resumen := "Autonomía administrativa y financiera de instituciones municipales.", funcionesAsociadas := [] }
  , { unidadId := "art-104", categoria := .no_operativa, resumen := "Régimen laboral LOSEP y Código del Trabajo del personal administrativo/servicio municipal.", funcionesAsociadas := [] }
  , { unidadId := "art-105", categoria := .no_operativa, resumen := "Normativa secundaria respecto de establecimientos municipales.", funcionesAsociadas := [] }
  , { unidadId := "art-106", categoria := .no_operativa, resumen := "Gratuidad y sistema de cupos prioritarios en instituciones municipales.", funcionesAsociadas := [] }
  , { unidadId := "art-107", categoria := .no_operativa, resumen := "Oferta de asignaturas adicionales en establecimientos municipales.", funcionesAsociadas := [] }
  , { unidadId := "art-108", categoria := .no_operativa, resumen := "Alcance de la protección de derechos en el Sistema Educativo Nacional.", funcionesAsociadas := [] }
  , { unidadId := "art-108-1", categoria := .no_operativa, resumen := "Mecanismos preventivos frente a riesgos o vulnerabilidad estudiantil.", funcionesAsociadas := [] }
  , { unidadId := "art-109", categoria := .no_operativa, resumen := "Priorización de derechos de niñas, niños y adolescentes sin discriminación.", funcionesAsociadas := [] }
  , { unidadId := "art-110", categoria := .no_operativa, resumen := "Atención especializada obligatoria a grupos de atención prioritaria.", funcionesAsociadas := [] }
  , { unidadId := "art-111", categoria := .no_operativa, resumen := "Principios de los mecanismos de protección de derechos educativos.", funcionesAsociadas := [] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Obligación de denunciar vulneraciones de derechos en el plazo máximo de 48 horas.", funcionesAsociadas := ["denunciaViolenciaEnPlazoArt18_112"] }
  , { unidadId := "art-113", categoria := .no_operativa, resumen := "Definición de cultura de paz y convivencia armónica.", funcionesAsociadas := [] }
  , { unidadId := "art-114", categoria := .estandar_abierto { unidadId := "art-114", conceptoIndeterminado := "Conductas deliberadas de violencia, daño emocional o psicológico y maltrato en el ámbito educativo", motivoAbstencion := "La acreditación del daño psicológico, emocional o patrón de hostigamiento requiere valoración probatoria y pericial.", autoridadInterprete := "Junta Distrital de Resolución de Conflictos, DECE o Fiscalía" }, resumen := "Definición jurídica de violencia escolar.", funcionesAsociadas := [] }
  , { unidadId := "art-115", categoria := .no_operativa, resumen := "Definición jurídica de acoso escolar.", funcionesAsociadas := [] }
  , { unidadId := "art-116", categoria := .no_operativa, resumen := "Definición de hostigamiento académico.", funcionesAsociadas := [] }
  , { unidadId := "art-117", categoria := .definicion, resumen := "Definición de conflicto escolar sin relación de poder, diferenciado de violencia o acoso.", funcionesAsociadas := ["admiteMecanismoAlternativoArt125"] }
  , { unidadId := "art-118", categoria := .no_operativa, resumen := "Transversalización de derechos humanos, género y educación integral de la sexualidad.", funcionesAsociadas := [] }
  , { unidadId := "art-119", categoria := .no_operativa, resumen := "Programas institucionales de sensibilización contra la violencia y acoso.", funcionesAsociadas := [] }
  , { unidadId := "art-120", categoria := .no_operativa, resumen := "Plan Nacional para la Erradicación de la Violencia Escolar.", funcionesAsociadas := [] }
  , { unidadId := "art-121", categoria := .no_operativa, resumen := "Mecanismos administrativos de prevención en el contexto educativo.", funcionesAsociadas := [] }
  , { unidadId := "art-122", categoria := .no_operativa, resumen := "Definición de detección temprana de situaciones de violencia.", funcionesAsociadas := [] }
  , { unidadId := "art-123", categoria := .no_operativa, resumen := "Medidas de reparación integral por vulneración de derechos.", funcionesAsociadas := [] }
  , { unidadId := "art-124", categoria := .no_operativa, resumen := "Medidas estatales a favor de estudiantes o docentes declarados víctimas.", funcionesAsociadas := [] }
  , { unidadId := "art-125", categoria := .regla_determinista, resumen := "Mecanismos alternativos de resolución de conflictos aplicables solo a conflictos sin relación de poder.", funcionesAsociadas := ["admiteMecanismoAlternativoArt125"] }
  , { unidadId := "art-126", categoria := .no_operativa, resumen := "Obligaciones de cada establecimiento respecto de los MASC escolares.", funcionesAsociadas := [] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Juntas Distritales de Resolución de Conflictos: 3 abogados por 6 años, con separación de instructor y sancionador.", funcionesAsociadas := ["jdrcConformacionValidaArt127"] }
  , { unidadId := "art-128", categoria := .regla_determinista, resumen := "Competencia de la JDRC para resolver sumarios y sancionar faltas graves o muy graves (colisión con Art. 210).", funcionesAsociadas := ["autoridadSancionadoraArt128b"] }
  , { unidadId := "art-129", categoria := .no_operativa, resumen := "Concepto de gestión de riesgos en el entorno educativo.", funcionesAsociadas := [] }
  , { unidadId := "art-130", categoria := .no_operativa, resumen := "Plan de Gestión de Riesgo en Instituciones Educativas.", funcionesAsociadas := [] }
  , { unidadId := "art-131", categoria := .no_operativa, resumen := "Comités de Gestión de Riesgos en establecimientos educativos.", funcionesAsociadas := [] }
  , { unidadId := "art-132", categoria := .no_operativa, resumen := "Medidas estatales de prevención y reducción de riesgos educativos.", funcionesAsociadas := [] }
  , { unidadId := "art-133", categoria := .no_operativa, resumen := "Creación y autonomía del Instituto Nacional de Evaluación Educativa (INEVAL).", funcionesAsociadas := [] }
  , { unidadId := "art-134", categoria := .no_operativa, resumen := "Competencia de evaluación integral interna y externa del INEVAL.", funcionesAsociadas := [] }
  , { unidadId := "art-135", categoria := .no_operativa, resumen := "Funciones generales del INEVAL.", funcionesAsociadas := [] }
  , { unidadId := "art-136", categoria := .no_operativa, resumen := "Estructura orgánica del INEVAL.", funcionesAsociadas := [] }
  , { unidadId := "art-137", categoria := .regla_determinista, resumen := "Junta Directiva del INEVAL compuesta por 4 miembros (uno con voz y sin voto).", funcionesAsociadas := ["inevalGobernanzaValidaArt137_140"] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Requisitos de Junta Directiva INEVAL: cuarto nivel y ≥ 10 años de ejercicio profesional.", funcionesAsociadas := ["cumpleRequisitosINEVALArt138_141"] }
  , { unidadId := "art-139", categoria := .regla_determinista, resumen := "Atribuciones de Junta Directiva INEVAL y actualización del plan estratégico al menos cada 4 años.", funcionesAsociadas := ["inevalGobernanzaValidaArt137_140"] }
  , { unidadId := "art-140", categoria := .regla_determinista, resumen := "Director Ejecutivo INEVAL elegido por 4 años renovables por un período.", funcionesAsociadas := ["inevalGobernanzaValidaArt137_140"] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Requisitos de terna para Director Ejecutivo INEVAL: cuarto nivel y ≥ 10 años de ejercicio.", funcionesAsociadas := ["cumpleRequisitosINEVALArt138_141"] }
  , { unidadId := "art-142", categoria := .no_operativa, resumen := "Funciones operativas del Director Ejecutivo del INEVAL.", funcionesAsociadas := [] }
  , { unidadId := "art-143", categoria := .no_operativa, resumen := "Coordinación entre AEN y educación superior en evaluación.", funcionesAsociadas := [] }
  , { unidadId := "art-144", categoria := .no_operativa, resumen := "Dirección de la Universidad Nacional de Educación (UNAE).", funcionesAsociadas := [] }
  , { unidadId := "art-145", categoria := .no_operativa, resumen := "Naturaleza del Sistema de Educación Intercultural Bilingüe y la Etnoeducación (SEIB).", funcionesAsociadas := [] }
  , { unidadId := "art-146", categoria := .no_operativa, resumen := "Objetivo colectivo del SEIB y la Etnoeducación.", funcionesAsociadas := [] }
  , { unidadId := "art-147", categoria := .no_operativa, resumen := "Fundamentos del SEIB y la Etnoeducación.", funcionesAsociadas := [] }
  , { unidadId := "art-148", categoria := .no_operativa, resumen := "Fines del SEIB y la Etnoeducación.", funcionesAsociadas := [] }
  , { unidadId := "art-149", categoria := .no_operativa, resumen := "Objetivos del SEIB y la Etnoeducación.", funcionesAsociadas := [] }
  , { unidadId := "art-150", categoria := .no_operativa, resumen := "Obligaciones estatales con el SEIB.", funcionesAsociadas := [] }
  , { unidadId := "art-151", categoria := .no_operativa, resumen := "Estructura orgánica del SEIB.", funcionesAsociadas := [] }
  , { unidadId := "art-152", categoria := .no_operativa, resumen := "Atribuciones del Consejo Plurinacional de Educación Intercultural Bilingüe.", funcionesAsociadas := [] }
  , { unidadId := "art-153", categoria := .regla_determinista, resumen := "Conformación del Consejo Plurinacional SEIB, período de 2 años y máximo 1 reelección (2 períodos).", funcionesAsociadas := ["aniosMaximosConsejoSEIBArt153", "consejoSEIBPuedeReelegirseArt153"] }
  , { unidadId := "art-154", categoria := .no_operativa, resumen := "Sesiones ordinarias semestrales del Consejo Plurinacional SEIB.", funcionesAsociadas := [] }
  , { unidadId := "art-155", categoria := .no_operativa, resumen := "Secretaría de Educación Intercultural Bilingüe y la Etnoeducación.", funcionesAsociadas := [] }
  , { unidadId := "art-156", categoria := .no_operativa, resumen := "Atribuciones de la Secretaría del SEIB.", funcionesAsociadas := [] }
  , { unidadId := "art-157", categoria := .no_operativa, resumen := "Atribuciones del Secretario o Secretaria del SEIB.", funcionesAsociadas := [] }
  , { unidadId := "art-158", categoria := .no_operativa, resumen := "Funciones del Instituto de Idiomas, Ciencias y Saberes Ancestrales.", funcionesAsociadas := [] }
  , { unidadId := "art-159", categoria := .no_operativa, resumen := "Gestión de Centros Educativos Comunitarios Interculturales Bilingües.", funcionesAsociadas := [] }
  , { unidadId := "art-160", categoria := .no_operativa, resumen := "Currículo intercultural bilingüe y soberanía epistémica.", funcionesAsociadas := [] }
  , { unidadId := "art-161", categoria := .no_operativa, resumen := "Definición de Etnoeducación afroecuatoriana y montubia.", funcionesAsociadas := [] }
  , { unidadId := "art-162", categoria := .no_operativa, resumen := "Mecanismos de fortalecimiento de la etnoeducación.", funcionesAsociadas := [] }
  , { unidadId := "art-163", categoria := .no_operativa, resumen := "Promoción de conocimientos y saberes afroecuatorianos y montubios.", funcionesAsociadas := [] }
  , { unidadId := "art-164", categoria := .no_operativa, resumen := "Definición de carrera educativa pública.", funcionesAsociadas := [] }
  , { unidadId := "art-165", categoria := .no_operativa, resumen := "Modalidades de contratación docente (servicios ocasionales, nombramiento definitivo, Código del Trabajo excepcional).", funcionesAsociadas := [] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Requisitos de ingreso a la carrera educativa pública, incluyendo mayoría de 18 años y año rural.", funcionesAsociadas := ["puedeIngresarCarreraPublicaArt166_167"] }
  , { unidadId := "art-167", categoria := .regla_derrotable, resumen := "Prohibiciones de ingreso/reingreso por inhabilidad, sentencia penal, destitución o jubilación.", funcionesAsociadas := ["puedeIngresarCarreraPublicaArt166_167"] }
  , { unidadId := "art-168", categoria := .no_operativa, resumen := "Registro obligatorio de título de educación superior en SENESCYT.", funcionesAsociadas := [] }
  , { unidadId := "art-169", categoria := .no_operativa, resumen := "Determinación de vacantes y prioridad de traslado por discapacidad o > 2 años.", funcionesAsociadas := [] }
  , { unidadId := "art-170", categoria := .regla_derrotable, resumen := "Planificación de partidas y reubicación excepcional con cambio de residencia máx. 2 años dentro de los primeros 5 años.", funcionesAsociadas := ["reubicacionConCambioResidenciaValidaArt170"] }
  , { unidadId := "art-171", categoria := .regla_mixta, resumen := "Traslado, traspaso y cambio administrativo (máx. 10 meses/año calendario) y causales (hijos < 12 años, etc.).", funcionesAsociadas := ["cambioAdministrativoEnTopeArt171", "calificaTrasladoHijoMenorArt171", "fronteraArt171RacionalidadMotivacion"] }
  , { unidadId := "art-172", categoria := .no_operativa, resumen := "Intercambio voluntario de puestos de igual clase y categoría.", funcionesAsociadas := [] }
  , { unidadId := "art-173", categoria := .regla_determinista, resumen := "Cobertura temporal inmediata de vacantes y concursos en plazo máximo de 60 días.", funcionesAsociadas := ["concursoVacantesEnPlazoArt173"] }
  , { unidadId := "art-174", categoria := .regla_determinista, resumen := "Banco de elegibles con vigencia máxima de 6 años en registro.", funcionesAsociadas := ["enPlazoBancoElegiblesArt174"] }
  , { unidadId := "art-175", categoria := .regla_determinista, resumen := "Concurso de méritos y oposición y caducidad de apelación en 30 días tras notificación.", funcionesAsociadas := ["apelacionPruebaEnTerminoArt175"] }
  , { unidadId := "art-176", categoria := .no_operativa, resumen := "Calificación de méritos por las UATH.", funcionesAsociadas := [] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Criterios preferentes, incluyendo más de 2 años en zonas rurales.", funcionesAsociadas := ["elegiblePreferentePorZonaRuralArt177"] }
  , { unidadId := "art-178", categoria := .regla_determinista, resumen := "Plazo de 30 días tras culminación del concurso para otorgar nombramiento definitivo.", funcionesAsociadas := ["nombramientoDefinitivoEnPlazoArt178"] }
  , { unidadId := "art-179", categoria := .regla_determinista, resumen := "Término de 5 días para solicitar recalificación y 30 días improrrogables para resolver y notificar.", funcionesAsociadas := ["recalificacionEnTerminoArt179"] }
  , { unidadId := "art-180", categoria := .no_operativa, resumen := "Recursos administrativos en efecto devolutivo contra recalificación o declaratoria de vencedores.", funcionesAsociadas := [] }
  , { unidadId := "art-181", categoria := .no_operativa, resumen := "Principio de transparencia y publicación de resultados en concursos.", funcionesAsociadas := [] }
  , { unidadId := "art-182", categoria := .regla_determinista, resumen := "Cargos directivos con período de 5 años, orden de subrogación y encargo máximo de 3 meses.", funcionesAsociadas := ["periodoDirectivoValidoArt182", "encargoDirectivoEnPlazoArt182"] }
  , { unidadId := "art-183", categoria := .regla_determinista, resumen := "Convocatoria a concurso de vacante directiva en máximo 3 meses.", funcionesAsociadas := ["convocatoriaVacanteDirectivoEnPlazoArt183"] }
  , { unidadId := "art-184", categoria := .regla_determinista, resumen := "Requisitos de experiencia para directivos: 10 años rector/director y 5 años vicerrector/subdirector/inspector.", funcionesAsociadas := ["cumpleExperienciaDirectivoArt184"] }
  , { unidadId := "art-185", categoria := .no_operativa, resumen := "Definición del escalafón del Magisterio Nacional.", funcionesAsociadas := [] }
  , { unidadId := "art-186", categoria := .no_operativa, resumen := "Desarrollo profesional docente para categorización y promoción.", funcionesAsociadas := [] }
  , { unidadId := "art-187", categoria := .regla_determinista, resumen := "Diez categorías del escalafón (J..A, SP1..SP9) con años de experiencia y anomalía en Categoría C.", funcionesAsociadas := ["escalaSPDeCategoriaArt187", "aniosMinimosEscalafonArt187"] }
  , { unidadId := "art-188", categoria := .no_operativa, resumen := "Procesos permanentes de promoción, traslados y apelaciones.", funcionesAsociadas := [] }
  , { unidadId := "art-189", categoria := .no_operativa, resumen := "Funciones titulares dentro de la carrera docente pública.", funcionesAsociadas := [] }
  , { unidadId := "art-190", categoria := .no_operativa, resumen := "Criterios de remuneración justa y equitativa en la educación pública.", funcionesAsociadas := [] }
  , { unidadId := "art-191", categoria := .no_operativa, resumen := "Remuneración variable vinculada a evaluación de desempeño.", funcionesAsociadas := [] }
  , { unidadId := "art-192", categoria := .regla_determinista, resumen := "Jornada ordinaria de 40 horas semanales y máximo 8 horas diarias con pago de horas extras/suplementarias.", funcionesAsociadas := ["cumpleJornadaSemanalArt192", "generaHorasExtrasArt192"] }
  , { unidadId := "art-193", categoria := .no_operativa, resumen := "Teletrabajo docente no presencial.", funcionesAsociadas := [] }
  , { unidadId := "art-194", categoria := .no_operativa, resumen := "Definición de promoción docente por concurso público.", funcionesAsociadas := [] }
  , { unidadId := "art-195", categoria := .no_operativa, resumen := "Requisitos previos para promoción a Docente Mentor.", funcionesAsociadas := [] }
  , { unidadId := "art-196", categoria := .no_operativa, resumen := "Requisitos previos para promoción a Inspector o Subinspector.", funcionesAsociadas := [] }
  , { unidadId := "art-197", categoria := .no_operativa, resumen := "Requisitos previos para promoción a Vicerrector y Subdirector.", funcionesAsociadas := [] }
  , { unidadId := "art-198", categoria := .no_operativa, resumen := "Requisitos previos para promoción a Auditor Educativo.", funcionesAsociadas := [] }
  , { unidadId := "art-199", categoria := .no_operativa, resumen := "Requisitos previos para promoción a Asesor Educativo.", funcionesAsociadas := [] }
  , { unidadId := "art-200", categoria := .no_operativa, resumen := "Estabilidad en funciones directivas y de apoyo pedagógico.", funcionesAsociadas := [] }
  , { unidadId := "art-201", categoria := .regla_determinista, resumen := "Estímulos docentes, incluido reconocimiento al 13 de abril por 25 años de servicio.", funcionesAsociadas := ["calificaReconocimientoDocenteArt201"] }
  , { unidadId := "art-202", categoria := .regla_derrotable, resumen := "Evaluación obligatoria de docentes privados, exceptuando religión/catecismo/manualidades confesionales con fondos privados.", funcionesAsociadas := ["docentePrivadoRequiereEvaluacionArt202"] }
  , { unidadId := "art-203", categoria := .regla_determinista, resumen := "Piso salarial obligatorio no menor al SBU para docentes de instituciones particulares.", funcionesAsociadas := ["cumplePisoSalarialPrivadoArt203"] }
  , { unidadId := "art-204", categoria := .no_operativa, resumen := "Competencia general de autorización, regulación y control educativo de la AEN.", funcionesAsociadas := [] }
  , { unidadId := "art-205", categoria := .no_operativa, resumen := "Concepto de control educativo continuo.", funcionesAsociadas := [] }
  , { unidadId := "art-206", categoria := .no_operativa, resumen := "Tipicidad administrativa de infracciones educativas.", funcionesAsociadas := [] }
  , { unidadId := "art-207", categoria := .regla_mixta, resumen := "Tipificación de infracciones leves de directivos y docentes (negligencia, cronograma, retención documental).", funcionesAsociadas := ["fronteraArt207Negligencia", "remisionArt210aEsInconsistente"] }
  , { unidadId := "art-208", categoria := .no_operativa, resumen := "Tipificación de infracciones graves de representantes legales, directivos y docentes.", funcionesAsociadas := [] }
  , { unidadId := "art-209", categoria := .no_operativa, resumen := "Tipificación de infracciones muy graves de representantes legales, directivos y docentes.", funcionesAsociadas := [] }
  , { unidadId := "art-210", categoria := .regla_determinista, resumen := "Sanciones docentes públicos (10 % multa, 30 o 31–60 días suspensión, destitución) con anomalía de remisión de 210.a y colisión con Art. 128.b.", funcionesAsociadas := ["sancionLeveDocenteArt210", "suspensionGraveDocenteEnRangoArt210", "autoridadSancionadoraLiteralArt210", "remisionArt210aEsInconsistente"] }
  , { unidadId := "art-211", categoria := .definicion, resumen := "Tipificación de 7 faltas estudiantiles (letras a..g) para conocimiento de la JDRC.", funcionesAsociadas := ["sancionEstudianteArt212"] }
  , { unidadId := "art-212", categoria := .regla_determinista, resumen := "Sanciones estudiantiles (amonestación, suspensión temporal, separación definitiva) omitiendo la letra d) del Art. 211.", funcionesAsociadas := ["sancionEstudianteArt212"] }
  , { unidadId := "art-213", categoria := .regla_determinista, resumen := "Responsabilidad solidaria de particulares: 11–20 SBU graves, 21–50 SBU muy graves, 1–50 SBU negligencia y revocatoria.", funcionesAsociadas := ["multaParticularEnRangoArt213", "multaNegligenciaParticularEnRangoArt213"] }
  , { unidadId := "art-214", categoria := .no_operativa, resumen := "Potestad disciplinaria imprescriptible en casos de violencia o abuso sexual.", funcionesAsociadas := [] }
  , { unidadId := "art-215", categoria := .no_operativa, resumen := "Competencia sancionatoria de los GADs Municipales promotores.", funcionesAsociadas := [] }
  , { unidadId := "art-216", categoria := .no_operativa, resumen := "Deber de denuncia de promotores y autoridades particulares.", funcionesAsociadas := [] }
  , { unidadId := "art-217", categoria := .no_operativa, resumen := "Deber de denuncia de actos de corrupción de funcionarios de control.", funcionesAsociadas := [] }
  , { unidadId := "art-218", categoria := .no_operativa, resumen := "Responsabilidad civil y penal por funcionamiento sin autorización.", funcionesAsociadas := [] }
  , { unidadId := "art-219", categoria := .no_operativa, resumen := "Inicio de oficio, a petición de parte o por informe en instancias de resolución de conflictos.", funcionesAsociadas := [] }
  , { unidadId := "art-220", categoria := .no_operativa, resumen := "Potestad sancionadora de máxima autoridad pública por faltas leves e impugnación devolutiva.", funcionesAsociadas := [] }
  , { unidadId := "art-221", categoria := .no_operativa, resumen := "Obligación general de denuncia ante vulneración de derechos en el ámbito educativo.", funcionesAsociadas := [] }
  , { unidadId := "art-222", categoria := .no_operativa, resumen := "Garantía de no revictimización y derechos probatorios de las víctimas.", funcionesAsociadas := [] }
  , { unidadId := "art-223", categoria := .no_operativa, resumen := "Garantías del debido proceso sancionador y separación sustanciador/sancionador.", funcionesAsociadas := [] }
  , { unidadId := "art-224", categoria := .no_operativa, resumen := "Remisión a los términos de caducidad y prescripción de la LOSEP.", funcionesAsociadas := [] }
  , { unidadId := "art-225", categoria := .no_operativa, resumen := "Reincorporación inmediata tras orden de restitución y sanción de destitución por desacato.", funcionesAsociadas := [] }
  , { unidadId := "art-226", categoria := .no_operativa, resumen := "Impugnabilidad administrativa (COA) y contencioso-administrativa de resoluciones.", funcionesAsociadas := [] }
  , { unidadId := "art-227", categoria := .no_operativa, resumen := "Reglamentación de procedimientos disciplinarios conforme a DDHH.", funcionesAsociadas := [] }
  , { unidadId := "art-228", categoria := .no_operativa, resumen := "Incorporación transversal de la Educación para el Desarrollo Sostenible.", funcionesAsociadas := [] }
  , { unidadId := "art-229", categoria := .no_operativa, resumen := "Política Pública de Educación para el Desarrollo Sostenible.", funcionesAsociadas := [] }
  , { unidadId := "art-230", categoria := .no_operativa, resumen := "Programas de capacitación docente en Desarrollo Sostenible.", funcionesAsociadas := [] }
  , { unidadId := "art-231", categoria := .no_operativa, resumen := "Liderazgo de la AEN en Educación para el Desarrollo Sostenible.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera", categoria := .no_operativa, resumen := "Prohibición de paralización del servicio educativo conforme Art. 326.15 CRE.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .no_operativa, resumen := "Garantía de participación ciudadana conforme Arts. 95 y 278.1 CRE.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera", categoria := .no_operativa, resumen := "Prioridad de servicios básicos para zonas con planteles educativos.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista, resumen := "Gratuidad de textos/uniformes/alimentación escolar y actualización de textos cada 3 años.", funcionesAsociadas := ["actualizacionTextosEnCicloDG4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .no_operativa, resumen := "Supremacía constitucional y legal frente a reglamentos internos institucionales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-sexta", categoria := .no_operativa, resumen := "Sujeción municipal al COOTAD en infraestructura educativa.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista, resumen := "Formación estética/artística y nombramiento provisional de 6 años para bachilleres en docencia artística.", funcionesAsociadas := ["nombramientoArtisticoEnPlazoDG7"] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista, resumen := "Aportación IESS sobre 100 % de RMU: 9,15 % patronal y 11,35 % personal.", funcionesAsociadas := ["cumpleAporteIESS_DG8"] }
  , { unidadId := "disposicion-general-novena", categoria := .regla_determinista, resumen := "Estímulo a la jubilación: 5 SBU por año desde el 5.º año hasta un máximo de 150 SBU.", funcionesAsociadas := ["incentivoJubilacionSBU_DG9"] }
  , { unidadId := "disposicion-general-decima", categoria := .regla_determinista, resumen := "Nombramiento previo concurso para docentes contratados por más de 4 años.", funcionesAsociadas := ["contratoHabilitaNombramientoDG10"] }
  , { unidadId := "disposicion-general-decima-primera", categoria := .no_operativa, resumen := "Convenios para educación a distancia de ecuatorianos en el exterior.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-segunda", categoria := .no_operativa, resumen := "Medidas de protección concurrentes de JDRC y Juntas Cantonales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-tercera", categoria := .no_operativa, resumen := "Educación integral en sexualidad obligatoria en el currículo.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-cuarta", categoria := .no_operativa, resumen := "Garantía de pago del SBU y beneficios en instituciones particulares.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-quinta", categoria := .no_operativa, resumen := "Oferta técnico-productiva en Colegios y Unidades PCEI artesanales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-sexta", categoria := .no_operativa, resumen := "Certificación de cualificaciones para bachillerato técnico productivo y artístico.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-septima", categoria := .regla_determinista, resumen := "Incremento anual del 0,5 % PIB calculado sobre el mayor entre presupuesto inicial o codificado hasta alcanzar 6 % PIB.", funcionesAsociadas := ["incrementoAnualPresupuestoDG17"] }
  , { unidadId := "disposicion-general-decima-octava", categoria := .no_operativa, resumen := "Cambio de denominación de Colegios de Artes a Conservatorios.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-novena", categoria := .regla_determinista, resumen := "Evaluación cada 4 años de herramientas de orientación vocacional y profesional.", funcionesAsociadas := ["evalVocacionalEnCicloDG19"] }
  , { unidadId := "disposicion-general-vigesima", categoria := .no_operativa, resumen := "Política de formación en orientación vocacional por SENESCYT.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesima-primera", categoria := .no_operativa, resumen := "Catálogo accesible (braille, señas, lenguas ancestrales) del CES.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesima-segunda", categoria := .no_operativa, resumen := "Convenios zonales con IES para necesidades territoriales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesima-tercera", categoria := .no_operativa, resumen := "Régimen laboral público del personal administrativo de fiscomisionales FF.AA./PN.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesima-cuarta", categoria := .no_operativa, resumen := "Participación administrativa de personal FF.AA./PN en fiscomisionales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesima-quinta", categoria := .no_operativa, resumen := "Estabilidad laboral mediante concursos para profesionales DECE y UDAI.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesima-sexta", categoria := .no_operativa, resumen := "Capacitación docente externa gestionada por particulares, fiscomisionales y municipales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesima-septima", categoria := .no_operativa, resumen := "Plataformas digitales, repositorios y capacitación de bibliotecarios.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesima-octava", categoria := .no_operativa, resumen := "Publicación web anual del cronograma nacional de capacitación docente.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-vigesima-novena", categoria := .regla_determinista, resumen := "Programas andragógicos a distancia y escolaridad inconclusa gestionados en un mínimo de 6 meses.", funcionesAsociadas := ["programaAndragogicoValidoDG29"] }
  , { unidadId := "disposicion-general-trigesima", categoria := .no_operativa, resumen := "Inaplicabilidad de rotaciones CGE 407-7 al personal docente.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-trigesima-primera", categoria := .regla_determinista, resumen := "Régimen especial preferencial para entidades educativas dentro de la franja fronteriza de 40 km.", funcionesAsociadas := ["enFranjaFronterizaEducativaDG31"] }
  , { unidadId := "disposicion-general-trigesima-segunda", categoria := .no_operativa, resumen := "Observancia de enfoques y principios en educación de adultos.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-trigesima-tercera", categoria := .no_operativa, resumen := "Prohibición de usar evaluaciones de bachillerato como admisión universitaria.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-trigesima-cuarta", categoria := .no_operativa, resumen := "Definición de ascenso de categoría y recategorización escalafonaria.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Creación de Distritos y Circuitos en el plazo de 1 año.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .no_operativa, resumen := "Transición de Comisiones de Defensa Profesional a directores distritales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Inicio de funcionamiento del INEVAL en 90 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .no_operativa, resumen := "Remisión de valores adicionales docentes a la DT23.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .no_operativa, resumen := "Homologación salarial docente conforme a escala de servicio público.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Reorganización de oferta educativa pública en lapso no mayor a 5 años.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Adecuación de centros infantiles privados acreditados en plazo de 2 años.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .no_operativa, resumen := "Plan nacional para inserción universal educativa.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Evaluación de instituciones unidocentes/pluridocentes y ampliación a 3 años.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .no_operativa, resumen := "Resoluciones excepcionales de contratación docente MDT–MINEDUC–MEF.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-primera", categoria := .regla_determinista, resumen := "Asignación presupuestaria prioritaria por una década (10 años) para centros SEIB.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-decima-segunda", categoria := .no_operativa, resumen := "Proceso de reestructuración del Ministerio de Educación 2011–2012.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .no_operativa, resumen := "Profesionalización de bachilleres docentes hasta el 31 de diciembre de 2020.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .regla_determinista, resumen := "Cobertura de conectividad pública en plazo de 3 años.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .no_operativa, resumen := "Contenidos curriculares sobre historia, realidad nacional y derechos humanos.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-sexta", categoria := .regla_determinista, resumen := "Inclusión de educación vial en EGB en plazo de 1 año.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-decima-septima", categoria := .regla_determinista, resumen := "Políticas de idioma extranjero en plazo de 180 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-decima-octava", categoria := .regla_determinista, resumen := "Organización de Subsecretaría SEIB e Instituto en 180 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-decima-novena", categoria := .no_operativa, resumen := "Transferencia de competencias a GADs Municipales según COOTAD.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima", categoria := .no_operativa, resumen := "Respeto a remuneraciones superiores previas hasta jubilación.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-primera", categoria := .regla_determinista, resumen := "Evaluación de instituciones privadas comunitarias en 2 años.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-vigesima-segunda", categoria := .no_operativa, resumen := "Continuidad de instituciones comunitarias urbano-marginales y rurales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-tercera", categoria := .regla_determinista, resumen := "Homologación salarial en 90 días hábiles.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-vigesima-cuarta", categoria := .regla_determinista, resumen := "Dotación de infraestructura para educación especial en 3 años.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-vigesima-quinta", categoria := .no_operativa, resumen := "Permanencia de instituciones binacionales preexistentes.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-sexta", categoria := .regla_determinista, resumen := "Convenio AEN–MIES para educación inicial en máximo 180 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-vigesima-septima", categoria := .no_operativa, resumen := "Transición de supervisores educativos a asesores o auditores.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-octava", categoria := .no_operativa, resumen := "Reubicación de técnicos docentes garantizando derechos laborales.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-novena", categoria := .regla_determinista, resumen := "Traspaso de partidas de salud escolar al MSP en 1 año.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-trigesima", categoria := .no_operativa, resumen := "Campaña de alfabetización en braille 2011–2015.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-trigesima-primera", categoria := .regla_determinista, resumen := "Acreditación de suficiencia en idioma ancestral SEIB en 2 años.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-trigesima-segunda", categoria := .regla_determinista, resumen := "Opción transitoria de ascenso antes de los 4 años ordinarios.", funcionesAsociadas := ["contratoHabilitaNombramientoDG10"] }
  , { unidadId := "disposicion-transitoria-trigesima-tercera", categoria := .no_operativa, resumen := "Condonación tributaria de títulos de crédito del sector público educativo.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-trigesima-cuarta", categoria := .regla_determinista, resumen := "Acciones de prescripción adquisitiva de inmuebles ocupados por más de 15 años.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-trigesima-quinta", categoria := .regla_determinista, resumen := "Auditoría de partidas educativas para equidad territorial en 1 año.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-trigesima-sexta", categoria := .regla_determinista, resumen := "Plan nacional de erradicación de violencia en máximo 6 meses.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-trigesima-septima", categoria := .regla_determinista, resumen := "Reestructuración de DINEIB en máximo 2 años.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-trigesima-octava", categoria := .no_operativa, resumen := "Ingreso a carrera de educadores comunitarios titulados.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-trigesima-novena", categoria := .no_operativa, resumen := "Procesos acelerados para educadores comunitarios sin bachillerato.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuadragesima", categoria := .regla_determinista, resumen := "Reubicación de categorías H e I a G y cronograma en 30 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-primera", categoria := .regla_determinista, resumen := "Normativa de criterios para reubicación de partidas en hasta 90 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-segunda", categoria := .regla_determinista, resumen := "Nombramiento provisional de 5 años para bachilleres en docencia artística (colisión con 6 años en DG7).", funcionesAsociadas := ["nombramientoArtisticoEnPlazoDT42"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-tercera", categoria := .regla_determinista, resumen := "Regularización de aportes IESS de educadores comunitarios en 60 días y traspaso MEF en 30 días posteriores.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-cuarta", categoria := .regla_determinista, resumen := "Reglamento de conservatorios y bachillerato artístico en 180 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-quinta", categoria := .no_operativa, resumen := "Traspaso de competencias de circuitos educativos a distritos.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuadragesima-sexta", categoria := .regla_determinista, resumen := "Continuidad precontractual durante supresión de circuitos en 180 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-cuadragesima-septima", categoria := .no_operativa, resumen := "Transferencia patrimonial de circuitos suprimidos a distritos.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuadragesima-octava", categoria := .no_operativa, resumen := "Previsión presupuestaria para el ejercicio 2022.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuadragesima-novena", categoria := .regla_determinista, resumen := "Procedimiento especial SERCOP para fiscomisionales y municipales en 45 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-quincuagesima", categoria := .regla_determinista, resumen := "Concursos de méritos y oposición en instituciones municipales en 180 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-primera", categoria := .no_operativa, resumen := "Vigencia de parámetros de cupos municipales desde siguiente año lectivo.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-quincuagesima-segunda", categoria := .regla_determinista, resumen := "Implementación de accesibilidad física institucional en 2 años.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-tercera", categoria := .regla_determinista, resumen := "Plan de traspaso presupuestario de fiscomisionales FF.AA./PN en 180 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-cuarta", categoria := .regla_determinista, resumen := "Inicio de evaluación INEVAL a educación especializada en 180 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-quinta", categoria := .regla_determinista, resumen := "Planes SENESCYT/CES de formación en inclusión educativa en 12 meses.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-sexta", categoria := .regla_determinista, resumen := "Coordinación para ingreso de bachilleres al sistema superior en 180 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-septima", categoria := .regla_determinista, resumen := "Inclusión curricular universitaria de prevención de violencia y DDHH en 180 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-octava", categoria := .regla_determinista, resumen := "Conformación del Observatorio Nacional de Violencia Escolar en 90 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-quincuagesima-novena", categoria := .regla_determinista, resumen := "Registro nacional de bibliotecas escolares y personal en 90 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexagesima", categoria := .regla_determinista, resumen := "Plan de infraestructura y digitalización de bibliotecas en 180 días a ejecutarse en 3 años.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexagesima-primera", categoria := .regla_determinista, resumen := "Partidas presupuestarias para bibliotecarios en los próximos 3 años.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexagesima-segunda", categoria := .regla_determinista, resumen := "Concursos para personal bibliotecario en 180 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexagesima-tercera", categoria := .regla_determinista, resumen := "Financiamiento progresivo para profesionales DECE en los próximos 5 años.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexagesima-cuarta", categoria := .regla_determinista, resumen := "Concursos para regularización de profesionales DECE en 90 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexagesima-quinta", categoria := .regla_determinista, resumen := "Plan de evaluación y reapertura de escuelas cerradas desde 2011 en 180 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexagesima-sexta", categoria := .regla_determinista, resumen := "Elección y posesión del Consejo Plurinacional SEIB por el CNE en 120 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexagesima-septima", categoria := .no_operativa, resumen := "Acciones afirmativas para afrodescendientes en concursos durante Decenio 2015–2024.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-sexagesima-octava", categoria := .regla_determinista, resumen := "Reprogramaciones presupuestarias MEF para equiparación salarial en 90 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-sexagesima-novena", categoria := .regla_determinista, resumen := "Reincorporación de docentes desvinculados en pandemia dentro de 15 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-septuagesima", categoria := .regla_determinista, resumen := "Pago de bonificación a docentes mejor puntuados en 30 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-septuagesima-primera", categoria := .regla_determinista, resumen := "Codificación presupuestaria para reforma del Art. 107 COPLAFIP en 30 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-septuagesima-segunda", categoria := .regla_determinista, resumen := "Resolución CNE de elección de miembros del Consejo Nacional de Educación en 180 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-septuagesima-tercera", categoria := .no_operativa, resumen := "Categorización escalafonaria tras obtención de título de tercer nivel.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-septuagesima-cuarta", categoria := .regla_determinista, resumen := "Escalafonamiento en 1 año para docentes con más de 25 años de magisterio.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-septuagesima-quinta", categoria := .regla_determinista, resumen := "Plan de profesionalización en 1 año con prioridad para docentes con más de 10 años.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-septuagesima-sexta", categoria := .regla_determinista, resumen := "Cronograma de profesionalización en 10 meses y ejecución en 3 años.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-septuagesima-septima", categoria := .regla_determinista, resumen := "Concurso excepcional para docentes ocasionales/provisionales con más de 4 años.", funcionesAsociadas := ["contratoHabilitaNombramientoDG10"] }
  , { unidadId := "disposicion-transitoria-septuagesima-octava", categoria := .regla_determinista, resumen := "Acreditación de idioma de la nacionalidad en el SEIB en 2 años.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-septuagesima-novena", categoria := .regla_determinista, resumen := "Adecuación de lactarios y centros infantiles para docentes en 365 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-octogesima", categoria := .regla_determinista, resumen := "Plan de evaluación y reapertura de instituciones cerradas desde 2011 en 180 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-octogesima-primera", categoria := .regla_determinista, resumen := "Cronograma de pago de haberes 2019–2020 a docentes recategorizados en 30 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-octogesima-segunda", categoria := .regla_determinista, resumen := "Plan de recuperación general en 30 días con informe trimestral (cada 3 meses) a la Asamblea.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-octogesima-tercera", categoria := .regla_determinista, resumen := "Plan de profesionalización para bachilleres en carrera docente en 180 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-transitoria-octogesima-cuarta", categoria := .regla_determinista, resumen := "Adaptaciones curriculares deportivas AEN–Deporte en 180 días.", funcionesAsociadas := ["cumplePlazoTransitorio"] }
  , { unidadId := "disposicion-reformatoria-primera", categoria := .regla_determinista, resumen := "Reforma al Art. 107 COPLAFIP: presupuesto prorrogado al 1 de enero para GADs y Sistema Educativo.", funcionesAsociadas := ["presupuestoProrrogadoEsEneroAnteriorDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda", categoria := .regla_determinista, resumen := "Reforma al COOTAD: facultad de GADs para crear instituciones educativas observando currículo nacional.", funcionesAsociadas := ["gadPuedeCrearInstitucionEducativaDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera", categoria := .no_operativa, resumen := "Ampliación de plazo de DT14 hasta 31 de diciembre de 2024 en Ley Orgánica de Apoyo Humanitario.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .regla_determinista, resumen := "Derogatoria expresa de la Ley Orgánica de Educación (Ley 127, 1983).", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .regla_determinista, resumen := "Derogatoria de la Ley de Carrera Docente y Escalafón del Magisterio (1990).", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-tercera", categoria := .regla_determinista, resumen := "Derogatoria de la Ley de Educación sobre la Sexualidad y el Amor (1996).", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-cuarta", categoria := .regla_determinista, resumen := "Derogatoria de la Ley de Libertad Educativa de las Familias del Ecuador (1994).", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-quinta", categoria := .regla_determinista, resumen := "Derogatoria de la Ley de Educación para la Democracia (2006).", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-sexta", categoria := .regla_determinista, resumen := "Derogatoria del Decreto Supremo 719 (1964) sobre aporte adicional del 5 %.", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-septima", categoria := .regla_determinista, resumen := "Derogatoria de DT22 de la Ley de Seguridad Social respecto de la UNE.", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-octava", categoria := .regla_determinista, resumen := "Derogatoria de la Ley de Desarrollo Social del Magisterio (1996).", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-novena", categoria := .regla_determinista, resumen := "Derogatoria de la Ley Reformatoria No. 150 a la Ley de Educación (1992).", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-decima", categoria := .regla_determinista, resumen := "Derogatoria de la LOEI original R.O. 417 de 31 de marzo de 2011 por codificación.", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-decima-primera", categoria := .regla_determinista, resumen := "Derogatoria de la Ley Orgánica Reformatoria a la LOEI (R.O. 572, 2015).", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-decima-segunda", categoria := .regla_determinista, resumen := "Derogatoria de la Disposición Reformatoria Décima (10.1–10.3) del COESC+i.", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-decima-tercera", categoria := .regla_determinista, resumen := "Derogatoria de la Disposición Reformatoria Sexta (apartado 1) de la Ley Orgánica de Cultura.", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-decima-cuarta", categoria := .regla_determinista, resumen := "Derogatoria del Art. 19 de la Ley Orgánica Reformatoria al Sector Público (2017).", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-decima-quinta", categoria := .regla_determinista, resumen := "Derogatoria de la Ley Orgánica Reformatoria de la LOEI (R.O. 434, 2021).", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-decima-sexta", categoria := .regla_determinista, resumen := "Derogatoria de la letra d) del Art. 184 de la Ley de Seguridad Social.", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-decima-septima", categoria := .regla_determinista, resumen := "Derogatoria del Art. 185.1 de la Ley de Seguridad Social.", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-decima-octava", categoria := .regla_determinista, resumen := "Derogatoria del Art. 201.1 de la Ley de Seguridad Social.", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-decima-novena", categoria := .regla_determinista, resumen := "Derogatoria de Disposiciones Reformatorias Segunda a Quinta de reforma de Emprendimiento Juvenil.", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-vigesima", categoria := .regla_determinista, resumen := "Derogatoria de la Ley Orgánica Reformatoria a la LOEI (R.O. 115, 2022).", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-vigesima-primera", categoria := .regla_determinista, resumen := "Derogatoria de Disposición Reformatoria Segunda (apartado 1) de la Ley Orgánica de las Juventudes.", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-vigesima-segunda", categoria := .regla_determinista, resumen := "Derogatoria del Título II y Art. 43 (1 y 2) de la Ley Orgánica para la Transformación Digital.", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-derogatoria-vigesima-tercera", categoria := .regla_determinista, resumen := "Derogatoria de Disposición Reformatoria Cuarta (apartado 1) de la Ley Orgánica de Salud Mental.", funcionesAsociadas := ["derogaNormaPreviaDD"] }
  , { unidadId := "disposicion-final-unica", categoria := .no_operativa, resumen := "Publicación de la Codificación LOEI en el Registro Oficial conforme Art. 31 LOFL.", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_educacion_superior_excluida_art2 :
    aplicaLOEIArt2 .educacionSuperior = false ∧
    aplicaLOEIArt2 .educacionInicialBasicaBachillerato = true := by
  exact ⟨rfl, rfl⟩

theorem thm_presupuesto_educacion_remanente_no_reduce_art27 :
    ∀ (base rem : CentavosUSD),
      base.valor ≤ (asignacionSiguienteAnioConRemanenteArt27 base rem).valor := by
  intro base rem
  unfold asignacionSiguienteAnioConRemanenteArt27
  dsimp
  omega

theorem thm_dece_institucion_pequena_va_a_nucleo_art76 :
    ∀ (est : Nat),
      est < 450 →
      requiereAtencionPorNucleoDECEArt76 est = true ∧
      cumpleRatioDECEArt76 est 1 = true := by
  intro est h
  unfold requiereAtencionPorNucleoDECEArt76 cumpleRatioDECEArt76 topeEstudiantesPorDECEArt76
  simp only [decide_eq_true_eq]
  omega

theorem thm_revocatoria_violencia_sexual_perpetua_art92 :
    ∀ (a : Anios),
      promotorPuedeCrearNuevaInstitucionArt92 true true a = false := by
  intro a
  rfl

theorem thm_mora_no_priva_acceso_antes_cupo_distrito_art94 :
    institucionPuedePrivarAccesoPorMoraArt94 false = false ∧
    institucionPuedePrivarAccesoPorMoraArt94 true = true := by
  exact ⟨rfl, rfl⟩

theorem thm_jornada_sobre_8h_genera_horas_extras_art192 :
    ∀ (h : Horas),
      8 < h.valor → generaHorasExtrasArt192 h = true := by
  intro h hh
  unfold generaHorasExtrasArt192 jornadaDiariaMaxHorasArt192
  simp [hh]

theorem thm_incentivo_jubilacion_dg9_acotado_y_monotono :
    ∀ (a1 a2 : Anios),
      a1.valor ≤ a2.valor →
      (incentivoJubilacionSBU_DG9 a1).cantidad ≤ (incentivoJubilacionSBU_DG9 a2).cantidad ∧
      (incentivoJubilacionSBU_DG9 a2).cantidad ≤ 150 := by
  intro a1 a2 hle
  unfold incentivoJubilacionSBU_DG9 inicioAnioJubilacionDG9 sbuPorAnioJubilacionDG9 topeJubilacionSBU_DG9
  split <;> split <;> dsimp <;> omega

/-- Anomalía normativa (Art. 210.a vs Art. 207/209): el Art. 210 literal a) sanciona las faltas leves
    remitiendo al "artículo precedente" (Art. 209, que tipifica infracciones muy graves) en vez del Art. 207. -/
theorem thm_anomalia_art210a_remite_a_art209_en_vez_art207 :
    articuloRemitidoPorArt210a = 209 ∧ articuloRealFaltasLeves = 207 := by
  exact ⟨rfl, rfl⟩

/-- Anomalía normativa (Art. 128.b vs Art. 210.b/c): colisión competencial sobre faltas graves y muy graves
    entre la Junta Distrital de Resolución de Conflictos (Art. 128.b) y el Director Distrital / AEN (Art. 210). -/
theorem thm_anomalia_colision_competencia_art128b_vs_art210 :
    autoridadSancionadoraArt128b .grave ≠ autoridadSancionadoraLiteralArt210 .grave ∧
    autoridadSancionadoraArt128b .muyGrave ≠ autoridadSancionadoraLiteralArt210 .muyGrave := by
  decide

/-- Anomalía normativa (Art. 211.d vs Art. 212): la falta estudiantil de deterioro o destrucción voluntaria
    de instalaciones y bienes (Art. 211.d) carece de sanción asignada en el Art. 212. -/
theorem thm_anomalia_art211d_sin_sancion_en_art212 :
    ∀ (reinc : Bool),
      sancionEstudianteArt212 .dDeteriorarODestruirInstalacionesYBienes reinc = none := by
  intro reinc
  rfl

/-- Anomalía normativa (DG7 vs DT42): contradicción en la duración del nombramiento provisional
    de bachilleres en docencia artística (6 años en DG7 vs 5 años en DT42). -/
theorem thm_anomalia_dg7_6_anios_vs_dt42_5_anios :
    nombramientoProvisionalArteAniosDG7.valor ≠ nombramientoProvisionalArteAniosDT42.valor ∧
    nombramientoProvisionalArteAniosDG7.valor = nombramientoProvisionalArteAniosDT42.valor + 1 := by
  decide

/-- Anomalía normativa (Art. 187 Categoría C): la vía de ascenso para docentes técnicos/tecnológicos
    avanza cada 4 años (F=12, E=16, D=20, B=28, A=32), pero Categoría C omite esa vía. -/
theorem thm_anomalia_escalafon_categoria_c_omite_via_tecnica :
    aniosAscensoViaTecnicaArt187 .catD = some ⟨20⟩ ∧
    aniosAscensoViaTecnicaArt187 .catC = none ∧
    aniosAscensoViaTecnicaArt187 .catB = some ⟨28⟩ := by
  exact ⟨rfl, rfl, rfl⟩

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Proyecto de vida, vacaciones 30d, permiso 2h / 4 consang / 2 afin, denuncia 48h
    esComponenteProyectoVidaArt11 true true true true = true ∧
    vacacionesEfectivasDocenteArt17 ⟨29⟩ = true ∧
    vacacionesEfectivasDocenteArt17 ⟨30⟩ = true ∧
    vacacionesEfectivasDocenteArt17 ⟨31⟩ = false ∧
    horasPermisoCuidadoConcedidasArt17 4 0 true = ⟨2⟩ ∧
    permisoCuidadoFamiliarProcedeArt17 4 0 true = true ∧
    permisoCuidadoFamiliarProcedeArt17 5 0 true = false ∧
    permisoCuidadoFamiliarProcedeArt17 0 2 true = true ∧
    permisoCuidadoFamiliarProcedeArt17 0 3 true = false ∧
    denunciaViolenciaEnPlazoArt18_112 ⟨47⟩ = true ∧
    denunciaViolenciaEnPlazoArt18_112 ⟨48⟩ = true ∧
    denunciaViolenciaEnPlazoArt18_112 ⟨49⟩ = false ∧
    -- Presupuesto Art. 27 y DG17 (6% = 600 bps, 10% = 1000 bps, 0.5% = 50 bps)
    cumplePisoPresupuestoEducacionArt27 ⟨599⟩ = false ∧
    cumplePisoPresupuestoEducacionArt27 ⟨600⟩ = true ∧
    cumplePisoPresupuestoEducacionArt27 ⟨601⟩ = true ∧
    cumpleTopeAdministrativoArt27 ⟨10000⟩ ⟨999⟩ = true ∧
    cumpleTopeAdministrativoArt27 ⟨10000⟩ ⟨1000⟩ = true ∧
    cumpleTopeAdministrativoArt27 ⟨10000⟩ ⟨1001⟩ = false ∧
    incrementoAnualPresupuestoDG17 ⟨1000⟩ ⟨1200⟩ ⟨10000⟩ = ⟨1250⟩ ∧
    -- Consejo Nacional y Distritos (14, 15, 4 años, 1 sesión, 200.000 hab)
    totalMiembrosInstanciaConsejoArt31_33 true = 14 ∧
    totalMiembrosInstanciaConsejoArt31_33 false = 15 ∧
    consejoNacionalCumpleSesionesArt30 0 = false ∧
    consejoNacionalCumpleSesionesArt30 1 = true ∧
    periodoConsejoValidoArt35 ⟨3⟩ = true ∧
    periodoConsejoValidoArt35 ⟨4⟩ = true ∧
    periodoConsejoValidoArt35 ⟨5⟩ = false ∧
    permiteMultiplesDistritosArt43 199999 = false ∧
    permiteMultiplesDistritosArt43 200000 = false ∧
    permiteMultiplesDistritosArt43 200001 = true := by
  decide

example :
    -- Niveles, edades (0-3, 3-5, EGB 10 + Bach 3 = 13, BTP 1, Presencial 200d, Artesanal 7, Inconclusa 15/18, DECE 450)
    correspondePrimeraInfanciaArt53 ⟨2⟩ = true ∧
    correspondePrimeraInfanciaArt53 ⟨3⟩ = true ∧
    correspondePrimeraInfanciaArt53 ⟨4⟩ = false ∧
    correspondeEducacionInicialArt54 ⟨2⟩ = false ∧
    correspondeEducacionInicialArt54 ⟨3⟩ = true ∧
    correspondeEducacionInicialArt54 ⟨5⟩ = true ∧
    correspondeEducacionInicialArt54 ⟨6⟩ = false ∧
    duracionTotalEscolaridadObligatoriaAniosArt56_57 = ⟨13⟩ ∧
    cumpleIngresoBTPArt60 true ⟨1⟩ = true ∧
    cumpleIngresoBTPArt60 true ⟨2⟩ = false ∧
    cumpleAnioLectivoPresencialArt62 .presencial ⟨199⟩ = false ∧
    cumpleAnioLectivoPresencialArt62 .presencial ⟨200⟩ = true ∧
    cumpleAnioLectivoPresencialArt62 .presencial ⟨201⟩ = true ∧
    admiteFormacionArtesanalArt69 6 = false ∧
    admiteFormacionArtesanalArt69 7 = true ∧
    calificaEscolaridadInconclusaIntensivaArt70 ⟨15⟩ false = false ∧
    calificaEscolaridadInconclusaIntensivaArt70 ⟨16⟩ false = true ∧
    calificaEscolaridadInconclusaIntensivaArt70 ⟨18⟩ true = false ∧
    calificaEscolaridadInconclusaIntensivaArt70 ⟨19⟩ true = true ∧
    cumpleRatioDECEArt76 449 1 = true ∧
    cumpleRatioDECEArt76 450 1 = true ∧
    cumpleRatioDECEArt76 451 1 = false ∧
    -- Sostenimientos (5% = 500 bps, revocatoria 5 años, mora > 3 meses, escuela > 2 km y ≥ 20 niños)
    cumpleCuotaGratuidadYBecasFFAAArt88 10000 500 10000 500 = true ∧
    cumpleCuotaGratuidadYBecasFFAAArt88 10000 499 10000 500 = false ∧
    cumpleCuotaGratuidadYBecasFFAAArt88 10000 500 10000 499 = false ∧
    promotorPuedeCrearNuevaInstitucionArt92 true false ⟨4⟩ = false ∧
    promotorPuedeCrearNuevaInstitucionArt92 true false ⟨5⟩ = true ∧
    promotorPuedeCrearNuevaInstitucionArt92 true false ⟨6⟩ = true ∧
    puedeNotificarMoraDistritoArt94 ⟨3⟩ = false ∧
    puedeNotificarMoraDistritoArt94 ⟨4⟩ = true ∧
    empleadorObligadoCrearEscuelaArt101 2 20 = false ∧
    empleadorObligadoCrearEscuelaArt101 3 19 = false ∧
    empleadorObligadoCrearEscuelaArt101 3 20 = true := by
  decide

example :
    -- JDRC, INEVAL, SEIB, Carrera, Directivos
    admiteMecanismoAlternativoArt125 .conflictoEscolarSinPoder = true ∧
    admiteMecanismoAlternativoArt125 .acosoEscolar = false ∧
    jdrcConformacionValidaArt127 3 ⟨6⟩ = true ∧
    jdrcConformacionValidaArt127 2 ⟨6⟩ = false ∧
    jdrcConformacionValidaArt127 3 ⟨7⟩ = false ∧
    inevalGobernanzaValidaArt137_140 4 ⟨4⟩ ⟨4⟩ = true ∧
    inevalGobernanzaValidaArt137_140 3 ⟨4⟩ ⟨4⟩ = false ∧
    inevalGobernanzaValidaArt137_140 4 ⟨5⟩ ⟨4⟩ = false ∧
    inevalGobernanzaValidaArt137_140 4 ⟨4⟩ ⟨5⟩ = false ∧
    aniosMaximosConsejoSEIBArt153 false = ⟨2⟩ ∧
    aniosMaximosConsejoSEIBArt153 true = ⟨4⟩ ∧
    cumpleRequisitosINEVALArt138_141 true true ⟨9⟩ = false ∧
    cumpleRequisitosINEVALArt138_141 true true ⟨10⟩ = true ∧
    cumpleRequisitosINEVALArt138_141 true true ⟨11⟩ = true ∧
    consejoSEIBPuedeReelegirseArt153 1 = true ∧
    consejoSEIBPuedeReelegirseArt153 2 = false ∧
    puedeIngresarCarreraPublicaArt166_167 ⟨18⟩ true true true true true false = false ∧
    puedeIngresarCarreraPublicaArt166_167 ⟨19⟩ true true true true true false = true ∧
    reubicacionConCambioResidenciaValidaArt170 true true ⟨2⟩ ⟨5⟩ = true ∧
    reubicacionConCambioResidenciaValidaArt170 true true ⟨3⟩ ⟨5⟩ = false ∧
    reubicacionConCambioResidenciaValidaArt170 true true ⟨2⟩ ⟨6⟩ = false ∧
    cambioAdministrativoEnTopeArt171 ⟨9⟩ = true ∧
    cambioAdministrativoEnTopeArt171 ⟨10⟩ = true ∧
    cambioAdministrativoEnTopeArt171 ⟨11⟩ = false ∧
    calificaTrasladoHijoMenorArt171 ⟨11⟩ = true ∧
    calificaTrasladoHijoMenorArt171 ⟨12⟩ = false ∧
    concursoVacantesEnPlazoArt173 ⟨60⟩ = true ∧
    concursoVacantesEnPlazoArt173 ⟨61⟩ = false ∧
    apelacionPruebaEnTerminoArt175 ⟨30⟩ = true ∧
    apelacionPruebaEnTerminoArt175 ⟨31⟩ = false ∧
    nombramientoDefinitivoEnPlazoArt178 ⟨30⟩ = true ∧
    nombramientoDefinitivoEnPlazoArt178 ⟨31⟩ = false ∧
    elegiblePreferentePorZonaRuralArt177 ⟨2⟩ = false ∧
    elegiblePreferentePorZonaRuralArt177 ⟨3⟩ = true ∧
    enPlazoBancoElegiblesArt174 ⟨5⟩ = true ∧
    enPlazoBancoElegiblesArt174 ⟨6⟩ = true ∧
    enPlazoBancoElegiblesArt174 ⟨7⟩ = false ∧
    recalificacionEnTerminoArt179 ⟨5⟩ ⟨30⟩ = true ∧
    recalificacionEnTerminoArt179 ⟨6⟩ ⟨30⟩ = false ∧
    recalificacionEnTerminoArt179 ⟨5⟩ ⟨31⟩ = false ∧
    periodoDirectivoValidoArt182 ⟨5⟩ = true ∧
    periodoDirectivoValidoArt182 ⟨6⟩ = false ∧
    encargoDirectivoEnPlazoArt182 ⟨3⟩ = true ∧
    encargoDirectivoEnPlazoArt182 ⟨4⟩ = false ∧
    convocatoriaVacanteDirectivoEnPlazoArt183 ⟨3⟩ = true ∧
    convocatoriaVacanteDirectivoEnPlazoArt183 ⟨4⟩ = false ∧
    cumpleExperienciaDirectivoArt184 .rectorODirector ⟨9⟩ = false ∧
    cumpleExperienciaDirectivoArt184 .rectorODirector ⟨10⟩ = true ∧
    cumpleExperienciaDirectivoArt184 .vicerrectorOSubdirector ⟨4⟩ = false ∧
    cumpleExperienciaDirectivoArt184 .vicerrectorOSubdirector ⟨5⟩ = true := by
  decide

example :
    -- Escalafón (todas las vías y categorías), Jornada, Estímulos y Sanciones
    escalaSPDeCategoriaArt187 .catJ = 1 ∧
    escalaSPDeCategoriaArt187 .catG = 3 ∧
    escalaSPDeCategoriaArt187 .catF = 4 ∧
    escalaSPDeCategoriaArt187 .catE = 5 ∧
    escalaSPDeCategoriaArt187 .catD = 6 ∧
    escalaSPDeCategoriaArt187 .catC = 7 ∧
    escalaSPDeCategoriaArt187 .catB = 8 ∧
    escalaSPDeCategoriaArt187 .catA = 9 ∧
    aniosMinimosEscalafonArt187 .licenciadoCienciasEducacion .catF = some ⟨4⟩ ∧
    aniosMinimosEscalafonArt187 .licenciadoCienciasEducacion .catE = some ⟨8⟩ ∧
    aniosMinimosEscalafonArt187 .licenciadoCienciasEducacion .catD = some ⟨12⟩ ∧
    aniosMinimosEscalafonArt187 .licenciadoCienciasEducacion .catC = some ⟨24⟩ ∧
    aniosMinimosEscalafonArt187 .posgradoDocenciaOtraDisciplina .catC = some ⟨16⟩ ∧
    aniosMinimosEscalafonArt187 .licenciadoCienciasEducacion .catB = some ⟨20⟩ ∧
    aniosMinimosEscalafonArt187 .licenciadoCienciasEducacion .catA = some ⟨24⟩ ∧
    aniosMinimosEscalafonArt187 .tecnicoOTecnologicoEducacion .catF = some ⟨12⟩ ∧
    aniosMinimosEscalafonArt187 .tecnicoOTecnologicoEducacion .catE = some ⟨16⟩ ∧
    aniosMinimosEscalafonArt187 .tecnicoOTecnologicoEducacion .catD = some ⟨20⟩ ∧
    aniosMinimosEscalafonArt187 .tecnicoOTecnologicoEducacion .catB = some ⟨28⟩ ∧
    aniosMinimosEscalafonArt187 .tecnicoOTecnologicoEducacion .catA = some ⟨32⟩ ∧
    cumpleJornadaSemanalArt192 ⟨39⟩ = false ∧
    cumpleJornadaSemanalArt192 ⟨40⟩ = true ∧
    cumpleJornadaSemanalArt192 ⟨41⟩ = false ∧
    generaHorasExtrasArt192 ⟨8⟩ = false ∧
    generaHorasExtrasArt192 ⟨9⟩ = true ∧
    calificaReconocimientoDocenteArt201 ⟨24⟩ ⟨2026, 4, 13⟩ = false ∧
    calificaReconocimientoDocenteArt201 ⟨25⟩ ⟨2026, 4, 13⟩ = true ∧
    calificaReconocimientoDocenteArt201 ⟨25⟩ ⟨2026, 4, 12⟩ = false ∧
    calificaReconocimientoDocenteArt201 ⟨25⟩ ⟨2026, 5, 13⟩ = false ∧
    docentePrivadoRequiereEvaluacionArt202 false = true ∧
    cumplePisoSalarialPrivadoArt203 ⟨0⟩ = false ∧
    cumplePisoSalarialPrivadoArt203 ⟨1⟩ = true ∧
    cumplePisoSalarialPrivadoArt203 ⟨2⟩ = true ∧
    -- Sanciones Arts. 210–213
    sancionLeveDocenteArt210 ⟨10000⟩ false = (⟨1000⟩, ⟨0⟩) ∧
    sancionLeveDocenteArt210 ⟨10000⟩ true = (⟨0⟩, ⟨30⟩) ∧
    remisionArt210aEsInconsistente 207 = true ∧
    remisionArt210aEsInconsistente 209 = false ∧
    suspensionGraveDocenteEnRangoArt210 ⟨30⟩ = false ∧
    suspensionGraveDocenteEnRangoArt210 ⟨31⟩ = true ∧
    suspensionGraveDocenteEnRangoArt210 ⟨60⟩ = true ∧
    suspensionGraveDocenteEnRangoArt210 ⟨61⟩ = false ∧
    multaParticularEnRangoArt213 .grave ⟨10⟩ = false ∧
    multaParticularEnRangoArt213 .grave ⟨11⟩ = true ∧
    multaParticularEnRangoArt213 .grave ⟨20⟩ = true ∧
    multaParticularEnRangoArt213 .grave ⟨21⟩ = false ∧
    multaParticularEnRangoArt213 .muyGrave ⟨20⟩ = false ∧
    multaParticularEnRangoArt213 .muyGrave ⟨21⟩ = true ∧
    multaParticularEnRangoArt213 .muyGrave ⟨50⟩ = true ∧
    multaParticularEnRangoArt213 .muyGrave ⟨51⟩ = false ∧
    multaNegligenciaParticularEnRangoArt213 ⟨0⟩ = false ∧
    multaNegligenciaParticularEnRangoArt213 ⟨1⟩ = true ∧
    multaNegligenciaParticularEnRangoArt213 ⟨50⟩ = true ∧
    multaNegligenciaParticularEnRangoArt213 ⟨51⟩ = false := by
  decide

example :
    -- Disposiciones Generales, Transitorias, Reformatorias y Derogatorias
    actualizacionTextosEnCicloDG4 ⟨3⟩ = true ∧
    actualizacionTextosEnCicloDG4 ⟨4⟩ = false ∧
    nombramientoArtisticoEnPlazoDG7 ⟨6⟩ = true ∧
    nombramientoArtisticoEnPlazoDG7 ⟨7⟩ = false ∧
    nombramientoArtisticoEnPlazoDT42 ⟨5⟩ = true ∧
    nombramientoArtisticoEnPlazoDT42 ⟨6⟩ = false ∧
    cumpleAporteIESS_DG8 ⟨10000⟩ ⟨915⟩ ⟨1135⟩ = true ∧
    cumpleAporteIESS_DG8 ⟨10000⟩ ⟨914⟩ ⟨1135⟩ = false ∧
    cumpleAporteIESS_DG8 ⟨10000⟩ ⟨915⟩ ⟨1134⟩ = false ∧
    incentivoJubilacionSBU_DG9 ⟨4⟩ = ⟨0⟩ ∧
    incentivoJubilacionSBU_DG9 ⟨5⟩ = ⟨0⟩ ∧
    incentivoJubilacionSBU_DG9 ⟨6⟩ = ⟨5⟩ ∧
    incentivoJubilacionSBU_DG9 ⟨35⟩ = ⟨150⟩ ∧
    incentivoJubilacionSBU_DG9 ⟨36⟩ = ⟨150⟩ ∧
    contratoHabilitaNombramientoDG10 ⟨4⟩ = false ∧
    contratoHabilitaNombramientoDG10 ⟨5⟩ = true ∧
    evalVocacionalEnCicloDG19 ⟨4⟩ = true ∧
    evalVocacionalEnCicloDG19 ⟨5⟩ = false ∧
    programaAndragogicoValidoDG29 ⟨5⟩ = false ∧
    programaAndragogicoValidoDG29 ⟨6⟩ = true ∧
    enFranjaFronterizaEducativaDG31 40 = true ∧
    enFranjaFronterizaEducativaDG31 41 = false ∧
    cumplePlazoTransitorio .dt1DistritosCircuitos1Anio 1 = true ∧
    cumplePlazoTransitorio .dt1DistritosCircuitos1Anio 2 = false ∧
    cumplePlazoTransitorio .dt3Ineval90Dias 90 = true ∧
    cumplePlazoTransitorio .dt3Ineval90Dias 91 = false ∧
    cumplePlazoTransitorio .dt6Reorganizacion5Anios 5 = true ∧
    cumplePlazoTransitorio .dt6Reorganizacion5Anios 6 = false ∧
    cumplePlazoTransitorio .dt7CentrosInfantiles2Anios 2 = true ∧
    cumplePlazoTransitorio .dt7CentrosInfantiles2Anios 3 = false ∧
    cumplePlazoTransitorio .dt9Unidocentes3Anios 3 = true ∧
    cumplePlazoTransitorio .dt9Unidocentes3Anios 4 = false ∧
    cumplePlazoTransitorio .dt11Seib10Anios 10 = true ∧
    cumplePlazoTransitorio .dt11Seib10Anios 11 = false ∧
    cumplePlazoTransitorio .dt17IdiomaExtranjero180Dias 180 = true ∧
    cumplePlazoTransitorio .dt17IdiomaExtranjero180Dias 181 = false ∧
    cumplePlazoTransitorio .dt34Prescripcion15Anios 15 = true ∧
    cumplePlazoTransitorio .dt34Prescripcion15Anios 16 = false ∧
    cumplePlazoTransitorio .dt36PlanViolencia6Meses 6 = true ∧
    cumplePlazoTransitorio .dt36PlanViolencia6Meses 7 = false ∧
    cumplePlazoTransitorio .dt40CronogramaH_I_30Dias 30 = true ∧
    cumplePlazoTransitorio .dt40CronogramaH_I_30Dias 31 = false ∧
    cumplePlazoTransitorio .dt43AportesIess60Dias 60 = true ∧
    cumplePlazoTransitorio .dt43AportesIess60Dias 61 = false ∧
    cumplePlazoTransitorio .dt49Sercop45Dias 45 = true ∧
    cumplePlazoTransitorio .dt49Sercop45Dias 46 = false ∧
    cumplePlazoTransitorio .dt55Inclusion12Meses 12 = true ∧
    cumplePlazoTransitorio .dt55Inclusion12Meses 13 = false ∧
    cumplePlazoTransitorio .dt66EleccionSeib120Dias 120 = true ∧
    cumplePlazoTransitorio .dt66EleccionSeib120Dias 121 = false ∧
    cumplePlazoTransitorio .dt69Reincorporacion15Dias 15 = true ∧
    cumplePlazoTransitorio .dt69Reincorporacion15Dias 16 = false ∧
    cumplePlazoTransitorio .dt74Escalafon25Anios 25 = true ∧
    cumplePlazoTransitorio .dt74Escalafon25Anios 26 = false ∧
    cumplePlazoTransitorio .dt75Profesionalizacion10Anios 10 = true ∧
    cumplePlazoTransitorio .dt75Profesionalizacion10Anios 11 = false ∧
    cumplePlazoTransitorio .dt76Cronograma10Meses 10 = true ∧
    cumplePlazoTransitorio .dt76Cronograma10Meses 11 = false ∧
    cumplePlazoTransitorio .dt79Lactarios365Dias 365 = true ∧
    cumplePlazoTransitorio .dt79Lactarios365Dias 366 = false ∧
    presupuestoProrrogadoEsEneroAnteriorDR1 true = true ∧
    gadPuedeCrearInstitucionEducativaDR2 true = true ∧
    derogaNormaPreviaDD true = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_EducacionIntercultural
