import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLasEnfermerasYEnfermerosDelE

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos,
sin evaluación nativa) de la **Ley de Ejercicio Profesional de las Enfermeras y Enfermeros del Ecuador**
(R.O. 261, 19-02-1998; 20/20 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 3 excluye de la calificación de ejercicio profesional a servicios sin fines de lucro de
    enfermeros extranjeros en equipos médicos temporales amparados por convenios.
  - Art. 4 obliga a toda institución/empresa pública o privada (incluidos establecimientos
    educacionales) con más de `100` (`> 100`) trabajadores a contar con al menos `1` enfermera/o,
    y a todo subcentro o dispensario de salud a contar con al menos `1` profesional.
  - Art. 9 exige concurso de títulos, merecimientos y oposición en sector público con participación
    obligatoria de delegado del Colegio Provincial (o Federación), sancionando su ausencia con nulidad.
  - Art. 12 faculta al MSP a imponer multa no menor a `5` (`≥ 5`) salarios mínimos vitales generales.
  - Disposición Transitoria Cuarta fija plazo de `90` días para elaborar estatutos.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLasEnfermerasYEnfermerosDelE

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (20/20 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-ejercicio-profesional-de-las-enfermeras-y-enfermeros-del-e"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 20
  , fechaVigenciaDesde := 19980219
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive RegimenLaboralEnfermeriaArt5 where
  | leyServicioCivilYCarreraAdmin
  | codigoDelTrabajo
  deriving DecidableEq, Repr, BEq

inductive OrganismoFederacionEnfermerasArt2 where
  | asambleaGeneral
  | directorioNacional
  | colegiosProvinciales
  | tribunalesDeHonor
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt4EstandaresOMS : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado := "Número de enfermeras/os requerido en instituciones de salud según estándares de la OMS"
  , motivoAbstencion :=
      "La dotación exacta por complejidad hospitalaria depende de las necesidades institucionales y estándares técnicos expedidos por la OMS."
  , autoridadInterprete := "Ministerio de Salud Pública y estándares OMS"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def amparadoPorLeyEnfermeriaArt1 (tituloNacionalORevalidado : Bool) : Bool :=
  tituloNacionalORevalidado

def esOrganismoFederacionArt2 (o : OrganismoFederacionEnfermerasArt2) : Bool :=
  match o with
  | .asambleaGeneral | .directorioNacional | .colegiosProvinciales | .tribunalesDeHonor => true

def esExencionMisionTemporalArt3
    (extranjeroEquipoMedico sinFinesLucro bajoConvenioTemporal : Bool) : Bool :=
  extranjeroEquipoMedico && sinFinesLucro && bajoConvenioTemporal

-- Art. 4 (> 100 trabajadores requiere >= 1 enfermera/o; subcentro requiere >= 1)
def umbralTrabajadoresEnfermeriaArt4 : Nat := 100
def minimoEnfermerasObligatorioArt4 : Nat := 1

def cumpleDotacionMinimaEnfermeriaArt4
    (trabajadores : Nat) (esSubcentroODispensario : Bool) (enfermerasContratadas : Nat) : Bool :=
  if esSubcentroODispensario || trabajadores > umbralTrabajadoresEnfermeriaArt4 then
    decide (enfermerasContratadas ≥ minimoEnfermerasObligatorioArt4)
  else true

def regimenLaboralEnfermeriaArt5 (dependenciaPublica : Bool) : RegimenLaboralEnfermeriaArt5 :=
  if dependenciaPublica then .leyServicioCivilYCarreraAdmin else .codigoDelTrabajo

def habilitadoEjercerEnfermeriaArt6
    (tituloProfesional afiliadoColegio cumpleCodigoSalud : Bool) : Bool :=
  tituloProfesional && afiliadoColegio && cumpleCodigoSalud

def competenciaLegalEnfermeriaArt7 (asistencialAdminInvestigacionDocencia : Bool) : Bool :=
  asistencialAdminInvestigacionDocencia

def contratacionEnfermeriaValidaArt8 (poseeTituloProfesional : Bool) : Bool :=
  poseeTituloProfesional

def concursoEnfermeriaValidoArt9
    (concursoPublicoOposicion participoDelegadoGremial : Bool) : Bool :=
  concursoPublicoOposicion && participoDelegadoGremial

def ascensosRegidosPorEscalafonArt10 (aplicaLeyEscalafonEnfermeras : Bool) : Bool :=
  aplicaLeyEscalafonEnfermeras

def vigilanciaEjercicioIlegalArt11 (denunciadoPorFederacionOColegio : Bool) : Bool :=
  denunciadoPorFederacionOColegio

-- Art. 12 (multa >= 5 SMVG)
def multaMinimaSMVGArt12 : Nat := 5

def sancionMultaEmpleadorValidaArt12 (incumplioObligacion : Bool) (multaSMVG : Nat) : Bool :=
  !incumplioObligacion || decide (multaSMVG ≥ multaMinimaSMVGArt12)

def cumpleObligacionesProfesionalesArt13
    (respetaEticaYDDHH cumplePrescripcionMedica atiendeEnEmergenciaNacional : Bool) : Bool :=
  respetaEticaYDDHH && cumplePrescripcionMedica && atiendeEnEmergenciaNacional

def sueldoRegidoPorEscalafonArt14 (entidadPublicaOFinalidadSocial : Bool) : Bool :=
  entidadPublicaOFinalidadSocial

-- Disposiciones
def derogaLey1984DT1 (aplicaLeyAnterior : Bool) : Bool :=
  !aplicaLeyAnterior

def sueldoTransitorioPresupuestosDT2 (hastaReformaEscalafon : Bool) : Bool :=
  hastaReformaEscalafon

def integraComisionSalarialDT3 (representanteFederacion : Bool) : Bool :=
  representanteFederacion

def plazoEstatutosFederacionDT4 : Dias := ⟨90⟩

def estatutosEnPlazoDT4 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoEstatutosFederacionDT4.valor)

def reglamentoEnPlazoConstitucionalDT5 (expedidoPorPresidente : Bool) : Bool :=
  expedidoPorPresidente

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaRO : Dias) : Bool :=
  publicadaEnRO && decide (diaRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 20/20
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Ámbito de amparo a profesionales con título universitario nacional o revalidado en el país."
    , funcionesAsociadas := ["amparadoPorLeyEnfermeriaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Organismos constitutivos de la Federación Ecuatoriana de Enfermeras y Enfermeros."
    , funcionesAsociadas := ["esOrganismoFederacionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_derrotable
    , resumen := "Exclusión del concepto de ejercicio profesional para misiones médicas extranjeras temporales sin fines de lucro bajo convenio."
    , funcionesAsociadas := ["esExencionMisionTemporalArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Obligación de al menos 1 enfermera/o en entidades/empresas con > 100 trabajadores y en todo subcentro o dispensario."
    , funcionesAsociadas := ["cumpleDotacionMinimaEnfermeriaArt4", "fronteraArt4EstandaresOMS"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Régimen laboral diferenciado: Ley de Servicio Civil en sector público y Código del Trabajo en sector privado."
    , funcionesAsociadas := ["regimenLaboralEnfermeriaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Requisitos habilitantes de ejercicio: título profesional, colegiación y normas del Código de la Salud."
    , funcionesAsociadas := ["habilitadoEjercerEnfermeriaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Competencias y deberes asistenciales, administrativos, de dirección, docencia e investigación."
    , funcionesAsociadas := ["competenciaLegalEnfermeriaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Prohibición de contratar en salud pública o privada a personal sin título profesional para funciones del Art. 7."
    , funcionesAsociadas := ["contratacionEnfermeriaValidaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Concurso público de títulos, merecimientos y oposición en sector público con participación obligatoria de delegado gremial bajo pena de nulidad."
    , funcionesAsociadas := ["concursoEnfermeriaValidoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Remisión de ascensos y promociones a la Ley de Escalafón y Sueldos de Enfermeras y Enfermeros."
    , funcionesAsociadas := ["ascensosRegidosPorEscalafonArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Potestad de vigilancia y denuncia del ejercicio ilegal por la Federación o Colegios Provinciales."
    , funcionesAsociadas := ["vigilanciaEjercicioIlegalArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Control del MSP y multa no menor a 5 SMVG a empleadores por incumplimiento de obligaciones legales."
    , funcionesAsociadas := ["sancionMultaEmpleadorValidaArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Obligaciones éticas, cumplimiento de prescripciones y servicio extraordinario en catástrofes o emergencias (lit. c derogado)."
    , funcionesAsociadas := ["cumpleObligacionesProfesionalesArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Sujeción salarial al escalafón en organismos del Estado y entidades con finalidad social o pública."
    , funcionesAsociadas := ["sueldoRegidoPorEscalafonArt14"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa de la Ley de la Federación de 1984."
    , funcionesAsociadas := ["derogaLey1984DT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Regulación transitoria de sueldos por presupuestos hasta reforma de la Ley de Escalafón."
    , funcionesAsociadas := ["sueldoTransitorioPresupuestosDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Representación transitoria de la Federación en la Comisión Salarial del Ministerio de Trabajo."
    , funcionesAsociadas := ["integraComisionSalarialDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde publicación en R.O. para elaborar estatutos y someterlos a aprobación."
    , funcionesAsociadas := ["estatutosEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Expedición del Reglamento por el Presidente de la República dentro del plazo constitucional."
    , funcionesAsociadas := ["reglamentoEnPlazoConstitucionalDT5"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_mas_de_100_trabajadores_sin_enfermera_incumple_art4 :
    ∀ (n : Nat), n > 100 → cumpleDotacionMinimaEnfermeriaArt4 n false 0 = false := by
  intro n hn
  unfold cumpleDotacionMinimaEnfermeriaArt4 umbralTrabajadoresEnfermeriaArt4 minimoEnfermerasObligatorioArt4
  simp [hn]

theorem thm_concurso_sin_delegado_gremial_es_nulo_art9 :
    ∀ (cp : Bool), concursoEnfermeriaValidoArt9 cp false = false := by
  intro cp
  cases cp <;> rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    amparadoPorLeyEnfermeriaArt1 true = true ∧
    esOrganismoFederacionArt2 .tribunalesDeHonor = true ∧
    esExencionMisionTemporalArt3 true true true = true ∧
    -- Art. 4: fronteras 99/100/101 trabajadores y 0/1/2 enfermeras
    cumpleDotacionMinimaEnfermeriaArt4 99 false 0 = true ∧
    cumpleDotacionMinimaEnfermeriaArt4 100 false 0 = true ∧
    cumpleDotacionMinimaEnfermeriaArt4 101 false 0 = false ∧
    cumpleDotacionMinimaEnfermeriaArt4 101 false 1 = true ∧
    cumpleDotacionMinimaEnfermeriaArt4 101 false 2 = true ∧
    cumpleDotacionMinimaEnfermeriaArt4 5 true 0 = false ∧
    cumpleDotacionMinimaEnfermeriaArt4 5 true 1 = true ∧
    -- Art. 5 - 11
    regimenLaboralEnfermeriaArt5 true = .leyServicioCivilYCarreraAdmin ∧
    regimenLaboralEnfermeriaArt5 false = .codigoDelTrabajo ∧
    habilitadoEjercerEnfermeriaArt6 true true true = true ∧
    competenciaLegalEnfermeriaArt7 true = true ∧
    contratacionEnfermeriaValidaArt8 true = true ∧
    concursoEnfermeriaValidoArt9 true true = true ∧
    ascensosRegidosPorEscalafonArt10 true = true ∧
    vigilanciaEjercicioIlegalArt11 true = true ∧
    -- Art. 12: fronteras 4/5/6 SMVG
    sancionMultaEmpleadorValidaArt12 true 4 = false ∧
    sancionMultaEmpleadorValidaArt12 true 5 = true ∧
    sancionMultaEmpleadorValidaArt12 true 6 = true ∧
    cumpleObligacionesProfesionalesArt13 true true true = true ∧
    sueldoRegidoPorEscalafonArt14 true = true ∧
    -- Disposiciones: frontera 89/90/91 días
    derogaLey1984DT1 false = true ∧
    sueldoTransitorioPresupuestosDT2 true = true ∧
    integraComisionSalarialDT3 true = true ∧
    estatutosEnPlazoDT4 ⟨89⟩ = true ∧
    estatutosEnPlazoDT4 ⟨90⟩ = true ∧
    estatutosEnPlazoDT4 ⟨91⟩ = false ∧
    reglamentoEnPlazoConstitucionalDT5 true = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLasEnfermerasYEnfermerosDelE
