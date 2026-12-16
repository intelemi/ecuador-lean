import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLosDoctoresYProfesionalesEnQ

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos)
de la **Ley de Ejercicio Profesional de los Doctores y Profesionales en Química y Farmacia,
Bioquímica y Farmacia, Químico en Alimentos, Bioquímico Clínico y Químico del Ecuador**
(R.O. Segundo Suplemento 194, 19-10-2007; 19/19 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 7 exige que las empresas extranjeras que realicen actividades del Art. 2 cuenten
    con al menos el `50 %` (`5000` puntos base) de profesionales ecuatorianos en libre ejercicio.
  - Art. 15 fija la jornada laboral ordinaria de `8` horas y la jornada especial de `4` horas
    para trabajos de alta peligrosidad o exposición a contaminación directa.
  - Disposición Final Única fija un plazo máximo de `90` días para expedir el reglamento.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLosDoctoresYProfesionalesEnQ

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (19/19 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-ejercicio-profesional-de-los-doctores-y-profesionales-en-q"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 19
  , fechaVigenciaDesde := 20071019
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
  , "disposicion-general-unica"
  , "disposicion-transitoria-unica"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TituloProfesionalArt1 where
  | quimicaYFarmacia
  | bioquimicaYFarmacia
  | quimicoAlimentos
  | bioquimicoClinico
  | quimico
  deriving DecidableEq, Repr, BEq

inductive RegimenLaboralArt4 where
  | servicioCivilPublico
  | codigoTrabajoPrivado
  | libreEjercicio
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Frontera explícita de abstención
-- ============================================================================

def fronteraArt15AltaPeligrosidad : FormalisationBoundary :=
  { unidadId := "art-15"
  , conceptoIndeterminado := "Actividades de alta peligrosidad o exposición a contaminación directa"
  , motivoAbstencion :=
      "La determinación técnica de qué puestos conllevan alta peligrosidad o contaminación directa corresponde reglamentariamente al Ministerio de Salud Pública."
  , autoridadInterprete := "Ministerio de Salud Pública"
  }

-- ============================================================================
-- 4. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1 y Art. 2
def tituloAmparadoArt1
    (_t : TituloProfesionalArt1) (universidadReconocidaLOES tituloExtranjeroRevalidado : Bool) : Bool :=
  universidadReconocidaLOES || tituloExtranjeroRevalidado

def actividadEnAmbitoBioquimicoArt2
    (areaSaludOMedioAmbiente responsabilidadTecnicaOCalidad : Bool) : Bool :=
  areaSaludOMedioAmbiente || responsabilidadTecnicaOCalidad

-- Art. 3, Art. 4 y Art. 5
def habilitadoEjercicioExclusivoArt3
    (tieneTituloAmparado afiliadoColegioProvincial concursoSiEsVacantePublica : Bool) : Bool :=
  tieneTituloAmparado && afiliadoColegioProvincial && concursoSiEsVacantePublica

def sujecionRegimenLaboralArt4 (regimen : RegimenLaboralArt4) (cumpleNormativaRegimen : Bool) : Bool :=
  match regimen with
  | .servicioCivilPublico => cumpleNormativaRegimen
  | .codigoTrabajoPrivado => cumpleNormativaRegimen
  | .libreEjercicio => true

def separacionCargoValidaArt5 (cumpleCausalesYProcedimientoLegal : Bool) : Bool :=
  cumpleCausalesYProcedimientoLegal

-- Art. 6 y Art. 7
def extranjeroHabilitadoTemporalArt6
    (autorizacionLaboralYMigratoria carneOcupacional registroCONESUP copiaColegio : Bool) : Bool :=
  autorizacionLaboralYMigratoria && carneOcupacional && registroCONESUP && copiaColegio

def porcentajeMinimoEcuatorianosBpsArt7 : PuntosBase := ⟨5000⟩

def cumpleCuotaEcuatorianosArt7
    (totalProfesionales profesionalesEcuatorianosLibreEjercicio : Nat) : Bool :=
  totalProfesionales > 0 &&
    decide (profesionalesEcuatorianosLibreEjercicio * 10000 ≥
      totalProfesionales * porcentajeMinimoEcuatorianosBpsArt7.valor)

-- Art. 8, Art. 9 y Art. 10
def propiedadIntelectualProtegidaArt8 (conformeLey : Bool) : Bool :=
  conformeLey

def regimenPropiedadIntelectualArt9 (porCuentaPropia amparadoLeyCANConvenios : Bool) : Bool :=
  porCuentaPropia && amparadoLeyCANConvenios

def titularidadDerechosAutorArt10 (esPersonaNaturalAutora esPersonaJuridicaTitular : Bool) : Bool :=
  esPersonaNaturalAutora || esPersonaJuridicaTitular

-- Art. 11, Art. 12 y Art. 13
def organizacionGremialAprobadaArt11 (aprobadaPorAcuerdoMSP : Bool) : Bool :=
  aprobadaPorAcuerdoMSP

def organizacionRegidaPorLeyArt12 (estatutoRegistradoFederacionNacional : Bool) : Bool :=
  estatutoRegistradoFederacionNacional

def programaCapacitacionPermanenteArt13 (organizacionReconocida imparteCursosActualizacion : Bool) : Bool :=
  organizacionReconocida && imparteCursosActualizacion

-- Art. 14 y Art. 15
def remuneracionValidaArt14
    (regimen : RegimenLaboralArt4) (cumpleEscalaSENRES cumpleSalarioCONADES acuerdoConvencional : Bool) : Bool :=
  match regimen with
  | .servicioCivilPublico => cumpleEscalaSENRES
  | .codigoTrabajoPrivado => cumpleSalarioCONADES
  | .libreEjercicio => acuerdoConvencional

def jornadaOrdinariaHorasArt15 : Horas := ⟨8⟩
def jornadaAltaPeligrosidadHorasArt15 : Horas := ⟨4⟩

def jornadaMaximaPermitidaArt15 (altaPeligrosidadOContaminacion : Bool) : Horas :=
  if altaPeligrosidadOContaminacion then jornadaAltaPeligrosidadHorasArt15
  else jornadaOrdinariaHorasArt15

def cumpleJornadaLaboralArt15 (altaPeligrosidadOContaminacion : Bool) (horasTrabajadas : Horas) : Bool :=
  decide (horasTrabajadas.valor ≤ (jornadaMaximaPermitidaArt15 altaPeligrosidadOContaminacion).valor)

-- Disposiciones General, Transitoria, Derogatoria y Final
def contratacionPermanenteObligatoriaDGU (ejerceActividadArt3 : Bool) : Bool :=
  ejerceActividadArt3

def sujecionGremialDTU (legalmenteConstituida : Bool) : Bool :=
  legalmenteConstituida

def ley103De1998DerogadaDDU (esLey103RO363 : Bool) : Bool :=
  !esLey103RO363

def plazoReglamentoDFU : Dias := ⟨90⟩

def reglamentoEnPlazoDFU (diasDesdePublicacion : Dias) (publicadaEnRO : Bool) : Bool :=
  publicadaEnRO && decide (diasDesdePublicacion.valor ≤ plazoReglamentoDFU.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 19/19
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Amparo legal a doctores y profesionales de tercer nivel en las cinco ramas químicas/bioquímicas y revalidación LOES."
    , funcionesAsociadas := ["tituloAmparadoArt1"] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Definición del ámbito profesional y ocupacional en procesos bioquímicos, salud, medio ambiente, alimentos y docencia."
    , funcionesAsociadas := ["actividadEnAmbitoBioquimicoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Exclusividad de ejercicio, concurso de merecimientos y oposición en vacantes y afiliación obligatoria a colegios provinciales."
    , funcionesAsociadas := ["habilitadoEjercicioExclusivoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Sujeción a la ley de servicio civil en el sector público y al Código del Trabajo en el sector privado."
    , funcionesAsociadas := ["sujecionRegimenLaboralArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Garantía de estabilidad: prohibición de separación del cargo salvo causales y procedimiento del régimen laboral aplicable."
    , funcionesAsociadas := ["separacionCargoValidaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Requisitos previos para profesionales extranjeros contratados temporalmente: visa laboral, carné, registro y colegio."
    , funcionesAsociadas := ["extranjeroHabilitadoTemporalArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Cuota mínima obligatoria del 50 % de profesionales ecuatorianos en libre ejercicio para empresas extranjeras del ramo."
    , funcionesAsociadas := ["porcentajeMinimoEcuatorianosBpsArt7", "cumpleCuotaEcuatorianosArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Reconocimiento y garantía estatal de la propiedad intelectual sobre investigaciones o creaciones de los profesionales."
    , funcionesAsociadas := ["propiedadIntelectualProtegidaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Amparo bajo Ley de Propiedad Intelectual, Decisiones de la CAN y convenios internacionales."
    , funcionesAsociadas := ["regimenPropiedadIntelectualArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Capacidad de autoría para profesionales y titularidad de derechos de autor para personas jurídicas."
    , funcionesAsociadas := ["titularidadDerechosAutorArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Derecho a constituir organizaciones gremiales aprobadas por acuerdo ministerial del Ministerio de Salud Pública."
    , funcionesAsociadas := ["organizacionGremialAprobadaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Régimen estatutario y reglamentario de las organizaciones gremiales ante la Federación Nacional."
    , funcionesAsociadas := ["organizacionRegidaPorLeyArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Obligación gremial de impartir programas permanentes de capacitación y actualización profesional."
    , funcionesAsociadas := ["programaCapacitacionPermanenteArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Régimen de remuneraciones (SENRES público, CONADES privado) y cobro judicial de honorarios convencionales."
    , funcionesAsociadas := ["remuneracionValidaArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Jornada ordinaria de 8 horas y reducida de 4 horas en actividades de alta peligrosidad o contaminación directa."
    , funcionesAsociadas := ["jornadaOrdinariaHorasArt15", "jornadaAltaPeligrosidadHorasArt15", "jornadaMaximaPermitidaArt15", "cumpleJornadaLaboralArt15", "fronteraArt15AltaPeligrosidad"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_determinista
    , resumen := "Obligación de contratación permanente de profesionales amparados en las actividades del Art. 3."
    , funcionesAsociadas := ["contratacionPermanenteObligatoriaDGU"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Sujeción inmediata de la Federación Nacional y colegios provinciales constituidos al nuevo régimen legal."
    , funcionesAsociadas := ["sujecionGremialDTU"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa de la Ley No. 103 (R.O. 363 de 17-07-1998)."
    , funcionesAsociadas := ["ley103De1998DerogadaDDU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Plazo de hasta 90 días para expedir el reglamento y vigencia desde la publicación en el Registro Oficial."
    , funcionesAsociadas := ["plazoReglamentoDFU", "reglamentoEnPlazoDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_cuota_ecuatorianos_art7_mitad :
    ∀ (tot ec : Nat),
      tot > 0 →
      cumpleCuotaEcuatorianosArt7 tot ec = true →
      ec * 2 ≥ tot := by
  intro tot ec hpos hok
  unfold cumpleCuotaEcuatorianosArt7 porcentajeMinimoEcuatorianosBpsArt7 at hok
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hok
  omega

theorem thm_peligrosidad_limita_jornada_4h_art15 :
    ∀ (h : Horas),
      h.valor > 4 →
      cumpleJornadaLaboralArt15 true h = false := by
  intro h hgt
  unfold cumpleJornadaLaboralArt15 jornadaMaximaPermitidaArt15 jornadaAltaPeligrosidadHorasArt15
  dsimp
  exact decide_eq_false (by omega)

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    tituloAmparadoArt1 .bioquimicaYFarmacia true false = true ∧
    actividadEnAmbitoBioquimicoArt2 true false = true ∧
    habilitadoEjercicioExclusivoArt3 true true true = true ∧
    sujecionRegimenLaboralArt4 .servicioCivilPublico true = true ∧
    separacionCargoValidaArt5 true = true ∧
    extranjeroHabilitadoTemporalArt6 true true true true = true ∧
    -- Art. 7 frontera 50 % (5000 bps): 4999/10000 false, 5000/10000 true, 5001/10000 true (y 49/100, 50/100, 51/100)
    cumpleCuotaEcuatorianosArt7 10000 4999 = false ∧
    cumpleCuotaEcuatorianosArt7 10000 5000 = true ∧
    cumpleCuotaEcuatorianosArt7 10000 5001 = true ∧
    cumpleCuotaEcuatorianosArt7 100 49 = false ∧
    cumpleCuotaEcuatorianosArt7 100 50 = true ∧
    cumpleCuotaEcuatorianosArt7 100 51 = true ∧
    -- Art. 8 - 14
    propiedadIntelectualProtegidaArt8 true = true ∧
    regimenPropiedadIntelectualArt9 true true = true ∧
    titularidadDerechosAutorArt10 true false = true ∧
    organizacionGremialAprobadaArt11 true = true ∧
    organizacionRegidaPorLeyArt12 true = true ∧
    programaCapacitacionPermanenteArt13 true true = true ∧
    remuneracionValidaArt14 .libreEjercicio false false true = true ∧
    -- Art. 15 fronteras 3/4/5 horas (peligrosidad) y 7/8/9 horas (ordinaria)
    cumpleJornadaLaboralArt15 true ⟨3⟩ = true ∧
    cumpleJornadaLaboralArt15 true ⟨4⟩ = true ∧
    cumpleJornadaLaboralArt15 true ⟨5⟩ = false ∧
    cumpleJornadaLaboralArt15 false ⟨7⟩ = true ∧
    cumpleJornadaLaboralArt15 false ⟨8⟩ = true ∧
    cumpleJornadaLaboralArt15 false ⟨9⟩ = false ∧
    -- Disposiciones y frontera 89/90/91 días
    contratacionPermanenteObligatoriaDGU true = true ∧
    sujecionGremialDTU true = true ∧
    ley103De1998DerogadaDDU true = false ∧
    reglamentoEnPlazoDFU ⟨89⟩ true = true ∧
    reglamentoEnPlazoDFU ⟨90⟩ true = true ∧
    reglamentoEnPlazoDFU ⟨91⟩ true = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLosDoctoresYProfesionalesEnQ
