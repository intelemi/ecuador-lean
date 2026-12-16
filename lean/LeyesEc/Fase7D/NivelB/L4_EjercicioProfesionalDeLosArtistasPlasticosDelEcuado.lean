import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLosArtistasPlasticosDelEcuado

Formalización pura en Lean 4.36.0 (sin Mathlib, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Ejercicio Profesional de los Artistas Plásticos del Ecuador**
(R.O. No. 7, 19-08-1998; 11/11 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 7: al menos el `1%` (`100` bps) del presupuesto de obras públicas en instituciones de
    derecho público con finalidad social se destinará a decoración con artistas seleccionados por concurso.
  - Art. 9: exención total de gravámenes, aranceles y tributos para obras enviadas al exterior o
    retornadas sin venderse.
  - Disposición Transitoria Única: artistas plásticos que han laborado por más de `15` años
    (`aniosLaborados.valor > 15`) y se afilien a un colegio provincial quedan calificados sin
    requisito de titulación.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLosArtistasPlasticosDelEcuado

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (11/11 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-ejercicio-profesional-de-los-artistas-plasticos-del-ecuado"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 11
  , fechaVigenciaDesde := 19980819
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
  , "disposicion-transitoria-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ActividadArtistaPlasticoArt2 where
  | docenciaProfesional
  | interaprendizajeNoFormal
  | asesoriaYJuradosBienales
  | peritazgos
  | libreComercializacionObras
  deriving DecidableEq, Repr, BEq

inductive OrganismoFederacionArt3 where
  | asambleaNacional
  | comiteEjecutivoNacional
  | tribunalesHonor
  | institutoInvestigacionesPlasticas
  | colegiosProvinciales
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def ejercicioAmparadoArt1 (tituloNacionalSuperior tituloExtranjeroRevalidado : Bool) : Bool :=
  tituloNacionalSuperior || tituloExtranjeroRevalidado

def actividadHabilitadaArt2 (a : ActividadArtistaPlasticoArt2) : Bool :=
  match a with
  | .docenciaProfesional => true
  | .interaprendizajeNoFormal => true
  | .asesoriaYJuradosBienales => true
  | .peritazgos => true
  | .libreComercializacionObras => true

def esOrganismoFederacionArt3 (o : OrganismoFederacionArt3) : Bool :=
  match o with
  | .asambleaNacional => true
  | .comiteEjecutivoNacional => true
  | .tribunalesHonor => true
  | .institutoInvestigacionesPlasticas => true
  | .colegiosProvinciales => true

def sueldoSectorPublicoReguladoArt4 (segunPresupuestoGeneralOEspecial : Bool) : Bool :=
  segunPresupuestoGeneralOEspecial

def sueldoSectorPrivadoReguladoArt5 (segunFijacionCONADES : Bool) : Bool :=
  segunFijacionCONADES

def honorarioLibreEjercicioArt6 (acuerdoConvencional : Bool) : Bool :=
  acuerdoConvencional

def porcentajeMinDecoracionObrasBpsArt7 : PuntosBase := ⟨100⟩

def presupuestoDecoracionObrasValidoArt7 (institucionFinalidadSocial seleccionadoPorConcurso : Bool)
    (porcentajeAsignadoBps : PuntosBase) : Bool :=
  institucionFinalidadSocial && seleccionadoPorConcurso &&
  decide (porcentajeAsignadoBps.valor ≥ porcentajeMinDecoracionObrasBpsArt7.valor)

def montoMinimoDecoracionObrasArt7 (presupuestoObraCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase presupuestoObraCentavos.valor porcentajeMinDecoracionObrasBpsArt7⟩

def colegioContribuyeAFederacionArt8 (pagaCuotaObligatoriaEstatutaria : Bool) : Bool :=
  pagaCuotaObligatoriaEstatutaria

def obraExentaDeTributosExteriorArt9 (deAutoriaDelArtista enviadaORetornadaSinVenta : Bool) : Bool :=
  deAutoriaDelArtista && enviadaORetornadaSinVenta

def espacioDifusionMediosArt10 (otorgadoPorSecretariaComunicacion : Bool) : Bool :=
  otorgadoPorSecretariaComunicacion

def aniosExperienciaSinTituloDTU : Anios := ⟨15⟩

def calificadoTransitorioDTU (profesionalizadoPorConvenioMineduc : Bool)
    (aniosLaborados : Anios) (afiliadoColegioProvincial : Bool) : Bool :=
  profesionalizadoPorConvenioMineduc ||
  (afiliadoColegioProvincial && decide (aniosLaborados.valor > aniosExperienciaSinTituloDTU.valor))

-- ============================================================================
-- 4. Clasificación exhaustiva 11/11
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Amparo legal a artistas, pintores y escultores titulados en el país o con título extranjero revalidado."
    , funcionesAsociadas := ["ejercicioAmparadoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Actividades profesionales habilitadas (docencia, talleres, asesoría, jurados, peritazgos y libre comercialización)."
    , funcionesAsociadas := ["actividadHabilitadaArt2"] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Enumeración de los cinco organismos integrantes de la Federación Nacional de Artistas Plásticos del Ecuador."
    , funcionesAsociadas := ["esOrganismoFederacionArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Regulación salarial en organismos públicos o con finalidad social por presupuestos generales o especiales."
    , funcionesAsociadas := ["sueldoSectorPublicoReguladoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Regulación de sueldos en el sector privado conforme fijación y revisión del CONADES."
    , funcionesAsociadas := ["sueldoSectorPrivadoReguladoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Carácter convencional de los honorarios en el libre ejercicio profesional."
    , funcionesAsociadas := ["honorarioLibreEjercicioArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Reserva mínima del 1 % del presupuesto de obras públicas en entidades con finalidad social para decoración mediante concurso."
    , funcionesAsociadas := ["presupuestoDecoracionObrasValidoArt7", "montoMinimoDecoracionObrasArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Contribución económica obligatoria de los colegios provinciales a la Federación vía cuotas estatutarias."
    , funcionesAsociadas := ["colegioContribuyeAFederacionArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Exención total de gravámenes y aranceles a obras enviadas al exterior o retornadas por no haberse vendido."
    , funcionesAsociadas := ["obraExentaDeTributosExteriorArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Espacio adecuado en medios de comunicación social facilitado por la Secretaría Nacional de Comunicación."
    , funcionesAsociadas := ["espacioDifusionMediosArt10"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Profesionalización única vía convenio con Mineduc y calificación sin título tras más de 15 años de labor con afiliación provincial."
    , funcionesAsociadas := ["calificadoTransitorioDTU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_bajo_1_por_ciento_decoracion_invalido_art7 :
    ∀ (inst conc : Bool) (bps : PuntosBase),
      bps.valor < 100 →
      presupuestoDecoracionObrasValidoArt7 inst conc bps = false := by
  intro inst conc bps h
  unfold presupuestoDecoracionObrasValidoArt7 porcentajeMinDecoracionObrasBpsArt7
  have hge : ¬ (bps.valor ≥ 100) := by omega
  simp [hge]

theorem thm_sin_mas_de_15_anios_ni_convenio_no_califica_dtu :
    ∀ (a : Anios) (af : Bool),
      a.valor ≤ 15 → calificadoTransitorioDTU false a af = false := by
  intro a af ha
  unfold calificadoTransitorioDTU aniosExperienciaSinTituloDTU
  have hgt : ¬ (a.valor > 15) := by omega
  simp [hgt]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    ejercicioAmparadoArt1 true false = true ∧
    actividadHabilitadaArt2 .libreComercializacionObras = true ∧
    esOrganismoFederacionArt3 .institutoInvestigacionesPlasticas = true ∧
    sueldoSectorPublicoReguladoArt4 true = true ∧
    sueldoSectorPrivadoReguladoArt5 true = true ∧
    honorarioLibreEjercicioArt6 true = true ∧
    -- Art. 7: 1 % (99 / 100 / 101 bps) y monto sobre 10000 = 100
    presupuestoDecoracionObrasValidoArt7 true true ⟨99⟩ = false ∧
    presupuestoDecoracionObrasValidoArt7 true true ⟨100⟩ = true ∧
    presupuestoDecoracionObrasValidoArt7 true true ⟨101⟩ = true ∧
    montoMinimoDecoracionObrasArt7 ⟨10000⟩ = ⟨100⟩ ∧
    colegioContribuyeAFederacionArt8 true = true ∧
    obraExentaDeTributosExteriorArt9 true true = true ∧
    espacioDifusionMediosArt10 true = true ∧
    -- DTU: > 15 años (14 / 15 / 16)
    calificadoTransitorioDTU false ⟨14⟩ true = false ∧
    calificadoTransitorioDTU false ⟨15⟩ true = false ∧
    calificadoTransitorioDTU false ⟨16⟩ true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EjercicioProfesionalDeLosArtistasPlasticosDelEcuado
