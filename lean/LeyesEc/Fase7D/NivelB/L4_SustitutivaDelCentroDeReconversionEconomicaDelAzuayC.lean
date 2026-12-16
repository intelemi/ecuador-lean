import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_SustitutivaDelCentroDeReconversionEconomicaDelAzuayC

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos,
sin evaluación nativa) de la **Ley Sustitutiva del Centro de Reconversión Económica del Azuay, Cañar y Morona Santiago -CREA-**
(R.O. 60, 18-04-2000; 22/22 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 1 fija jurisdicción en Azuay, Cañar y Morona Santiago y sede en Cuenca.
  - Art. 7 y Art. 10 fijan sesión ordinaria al menos cada trimestre (≤ `3` meses) y convocatoria
    con `5` días de anticipación.
  - Art. 8 y Art. 11 fijan período de `2` años para miembros representativos y para el Director Ejecutivo,
    quien requiere al menos `5` años de ejercicio profesional y administrativo.
  - Art. 12 lit. d) tipifica abandono injustificado por más de `3` días consecutivos (`> 3`).
  - Art. 14 lit. g) asigna `40 %` (`4000` bps) del `5 %` (`500` bps) de la facturación de generación
    eléctrica del Proyecto Paute (= `20` bps efectivos).
  - Disposición Transitoria Primera fija `30` días para conformar el Directorio.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_SustitutivaDelCentroDeReconversionEconomicaDelAzuayC

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (22/22 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-sustitutiva-del-centro-de-reconversion-economica-del-azuay-c"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 22
  , fechaVigenciaDesde := 20000418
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ProvinciaCREAArt1 where
  | azuay
  | canar
  | moronaSantiago
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive NivelOrganicoCREAArt5 where
  | directivo
  | ejecutivo
  | asesor
  | apoyo
  | operativo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt12IncapacidadManifiesta : FormalisationBoundary :=
  { unidadId := "art-12"
  , conceptoIndeterminado := "Incapacidad manifiesta para el ejercicio de la función del Director Ejecutivo"
  , motivoAbstencion :=
      "La calificación de incapacidad manifiesta depende de la evaluación fáctica y motivada del Directorio."
  , autoridadInterprete := "Directorio del CREA"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def tieneJurisdiccionCREAArt1 (p : ProvinciaCREAArt1) (sedeCuenca : Bool) : Bool :=
  sedeCuenca &&
  (match p with
   | .azuay => true
   | .canar => true
   | .moronaSantiago => true
   | .otraProvincia => false)

def regidoPorLeyYReglamentosArt2 (cumpleLeyCREA : Bool) : Bool :=
  cumpleLeyCREA

def competenciaPlanificacionSustentableArt3 (coordinaGobiernosYSociedadCivil : Bool) : Bool :=
  coordinaGobiernosYSociedadCivil

def ejerceFinalidadRegionalArt4 (sectorProductivoOCentroSuperior : Bool) : Bool :=
  sectorProductivoOCentroSuperior

def perteneceAEstructuraCREAArt5 (n : NivelOrganicoCREAArt5) : Bool :=
  match n with
  | .directivo | .ejecutivo | .asesor | .apoyo | .operativo => true

def integraDirectorioConVotoDirimenteArt6 (esPresidenteDelegado : Bool) : Bool :=
  esPresidenteDelegado

def mesesMaximoEntreSesionesOrdinariasArt7 : Meses := ⟨3⟩

def sesionOrdinariaTrimestralArt7 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ mesesMaximoEntreSesionesOrdinariasArt7.valor)

def duracionMiembrosRepresentativosAniosArt8 : Anios := ⟨2⟩

def miembroRepresentativoEnPeriodoArt8 (aniosEnCargo : Anios) : Bool :=
  decide (aniosEnCargo.valor ≤ duracionMiembrosRepresentativosAniosArt8.valor) && aniosEnCargo.valor > 0

def requiereAutorizacionPresidencialArt9 (esConvenioInternacionalOEmprestitoMayorUnAnio : Bool) : Bool :=
  esConvenioInternacionalOEmprestitoMayorUnAnio

def diasAnticipacionConvocatoriaArt10 : Dias := ⟨5⟩

def convocatoriaDirectorioValidaArt10 (diasAnticipacion : Dias) (constaOrdenDia : Bool) : Bool :=
  constaOrdenDia && decide (diasAnticipacion.valor ≥ diasAnticipacionConvocatoriaArt10.valor)

def aniosExperienciaDirectorEjecutivoArt11 : Anios := ⟨5⟩
def duracionDirectorEjecutivoAniosArt11 : Anios := ⟨2⟩

def cumpleRequisitosDirectorEjecutivoArt11
    (tituloSuperior aniosEjercicio otroCargoNoCatedra : Bool)
    (experienciaAnios periodoAnios : Anios) : Bool :=
  tituloSuperior && aniosEjercicio && !otroCargoNoCatedra &&
  decide (experienciaAnios.valor ≥ aniosExperienciaDirectorEjecutivoArt11.valor) &&
  decide (periodoAnios.valor ≤ duracionDirectorEjecutivoAniosArt11.valor) && periodoAnios.valor > 0

def diasAbandonoDestitucionArt12 : Dias := ⟨3⟩

def causalDestitucionDirectorArt12
    (incumplimientoResolucion violacionLey llamadoPlenario : Bool) (diasAbandono : Dias) : Bool :=
  incumplimientoResolucion || violacionLey || llamadoPlenario ||
  decide (diasAbandono.valor > diasAbandonoDestitucionArt12.valor)

def ejerceRepresentacionYSecretariaArt13 (esDirectorEjecutivo : Bool) : Bool :=
  esDirectorEjecutivo

-- Art. 14 lit. g): 40 % del 5 % de facturación Proyecto Paute
def bpsPauteBaseArt14 : PuntosBase := ⟨500⟩
def bpsParticipacionCREAPauteArt14 : PuntosBase := ⟨4000⟩

def rentaPauteCREACentavosArt14 (facturacionPauteCentavos : CentavosUSD) : CentavosUSD :=
  let cincoPorCiento := aplicarPuntosBase facturacionPauteCentavos.valor bpsPauteBaseArt14
  ⟨aplicarPuntosBase cincoPorCiento bpsParticipacionCREAPauteArt14⟩

def distribucionPresupuestoNBIArt15 (conformeNBIyPOA : Bool) : Bool :=
  conformeNBIyPOA

def contratacionEmprestitoAutorizadaArt16 (autorizacionPresidente : Bool) : Bool :=
  autorizacionPresidente

-- Disposiciones
def coordinacionObligatoriaDG1 (entidadEnJurisdiccionCREA : Bool) (coordinaConCREA : Bool) : Bool :=
  !entidadEnJurisdiccionCREA || coordinaConCREA

def habilitadoContratarObrasServiciosDG2 (enAmbitoCompetencias : Bool) : Bool :=
  enAmbitoCompetencias

def ejerceCoactivaCREA_DG3 (esDirectorEjecutivo previoConocimientoJuezCivil : Bool) : Bool :=
  esDirectorEjecutivo && previoConocimientoJuezCivil

def plazoConformacionDirectorioDT1 : Dias := ⟨30⟩

def conformacionDirectorioEnPlazoDT1 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoConformacionDirectorioDT1.valor)

def ventaActivosImproductivosDT2 (destinadoAReingenieria : Bool) : Bool :=
  destinadoAReingenieria

def leyVigenteYPrevalenteDFU (publicadaEnRO : Bool) (diaActual diaRO : Dias) : Bool :=
  publicadaEnRO && decide (diaRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 22/22
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Naturaleza jurídica pública del CREA, jurisdicción en Azuay, Cañar y Morona Santiago y sede en Cuenca."
    , funcionesAsociadas := ["tieneJurisdiccionCREAArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Sujeción del CREA a la ley especial y sus reglamentos internos."
    , funcionesAsociadas := ["regidoPorLeyYReglamentosArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Competencia de planificación, coordinación, ejecución y evaluación del desarrollo regional sustentable."
    , funcionesAsociadas := ["competenciaPlanificacionSustentableArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Finalidades institucionales y apoyo a sectores productivos con énfasis en el cordón fronterizo de Morona Santiago."
    , funcionesAsociadas := ["ejerceFinalidadRegionalArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Estructura orgánica en 5 niveles (directivo, ejecutivo, asesor, apoyo y operativo)."
    , funcionesAsociadas := ["perteneceAEstructuraCREAArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Integración del Directorio del CREA con voto dirimente de quien lo preside y secretaría del Director Ejecutivo."
    , funcionesAsociadas := ["integraDirectorioConVotoDirimenteArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Sesiones ordinarias del Directorio al menos cada trimestre (≤ 3 meses) y extraordinarias por convocatoria."
    , funcionesAsociadas := ["sesionOrdinariaTrimestralArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Período de 2 años reelegible para los miembros representativos del Directorio."
    , funcionesAsociadas := ["miembroRepresentativoEnPeriodoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Facultades del Directorio y autorización presidencial para convenios internacionales o compromisos > 1 año."
    , funcionesAsociadas := ["requiereAutorizacionPresidencialArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Funciones del Presidente del Directorio y convocatoria con al menos 5 días de anticipación con orden del día."
    , funcionesAsociadas := ["convocatoriaDirectorioValidaArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Requisitos del Director Ejecutivo (título superior, ≥ 5 años de ejercicio, período de 2 años, incompatibilidad salvo cátedra)."
    , funcionesAsociadas := ["cumpleRequisitosDirectorEjecutivoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_mixta
    , resumen := "Causales de destitución del Director Ejecutivo incluyendo abandono injustificado por más de 3 días consecutivos."
    , funcionesAsociadas := ["causalDestitucionDirectorArt12", "fronteraArt12IncapacidadManifiesta"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Atribuciones y deberes administrativos, presupuestarios y de representación legal del Director Ejecutivo."
    , funcionesAsociadas := ["ejerceRepresentacionYSecretariaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Recursos económicos del CREA incluyendo el 40 % del 5 % de facturación eléctrica del Proyecto Paute."
    , funcionesAsociadas := ["rentaPauteCREACentavosArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Distribución presupuestaria de inversión según necesidades básicas insatisfechas (NBI) de cada provincia y POA."
    , funcionesAsociadas := ["distribucionPresupuestoNBIArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Facultad de contratar empréstitos previa autorización del Presidente de la República."
    , funcionesAsociadas := ["contratacionEmprestitoAutorizadaArt16"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Deber de coordinación de entidades públicas y ONGs de la región con los planes del CREA."
    , funcionesAsociadas := ["coordinacionObligatoriaDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Capacidad de contratar obras y servicios públicos o privados como contratante o contratista."
    , funcionesAsociadas := ["habilitadoContratarObrasServiciosDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción coactiva ejercida por el Director Ejecutivo previo conocimiento judicial civil."
    , funcionesAsociadas := ["ejerceCoactivaCREA_DG3"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días desde la publicación en el R.O. para conformar el Directorio."
    , funcionesAsociadas := ["conformacionDirectorioEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Autorización única de venta de activos improductivos para financiar reingeniería y racionalización."
    , funcionesAsociadas := ["ventaActivosImproductivosDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde R.O., carácter de ley especial prevalente y derogatoria expresa del D.E. 992."
    , funcionesAsociadas := ["leyVigenteYPrevalenteDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_otra_provincia_fuera_jurisdiccion_art1 :
    ∀ (sede : Bool), tieneJurisdiccionCREAArt1 .otraProvincia sede = false := by
  intro sede
  cases sede <;> rfl

theorem thm_abandono_hasta_3_dias_no_destituye_por_si_art12 :
    ∀ (d : Dias), d.valor ≤ 3 → causalDestitucionDirectorArt12 false false false d = false := by
  intro d hd
  unfold causalDestitucionDirectorArt12 diasAbandonoDestitucionArt12
  simp [Nat.not_lt.mpr hd]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    tieneJurisdiccionCREAArt1 .azuay true = true ∧
    regidoPorLeyYReglamentosArt2 true = true ∧
    competenciaPlanificacionSustentableArt3 true = true ∧
    ejerceFinalidadRegionalArt4 true = true ∧
    perteneceAEstructuraCREAArt5 .directivo = true ∧
    integraDirectorioConVotoDirimenteArt6 true = true ∧
    -- Art. 7 y 8: fronteras 2/3/4 meses y 1/2/3 años
    sesionOrdinariaTrimestralArt7 ⟨2⟩ = true ∧
    sesionOrdinariaTrimestralArt7 ⟨3⟩ = true ∧
    sesionOrdinariaTrimestralArt7 ⟨4⟩ = false ∧
    miembroRepresentativoEnPeriodoArt8 ⟨1⟩ = true ∧
    miembroRepresentativoEnPeriodoArt8 ⟨2⟩ = true ∧
    miembroRepresentativoEnPeriodoArt8 ⟨3⟩ = false ∧
    requiereAutorizacionPresidencialArt9 true = true ∧
    -- Art. 10: fronteras 4/5/6 días
    convocatoriaDirectorioValidaArt10 ⟨4⟩ true = false ∧
    convocatoriaDirectorioValidaArt10 ⟨5⟩ true = true ∧
    convocatoriaDirectorioValidaArt10 ⟨6⟩ true = true ∧
    -- Art. 11: fronteras 4/5/6 años exp y 1/2/3 años período
    cumpleRequisitosDirectorEjecutivoArt11 true true false ⟨4⟩ ⟨2⟩ = false ∧
    cumpleRequisitosDirectorEjecutivoArt11 true true false ⟨5⟩ ⟨2⟩ = true ∧
    cumpleRequisitosDirectorEjecutivoArt11 true true false ⟨6⟩ ⟨2⟩ = true ∧
    cumpleRequisitosDirectorEjecutivoArt11 true true false ⟨5⟩ ⟨1⟩ = true ∧
    cumpleRequisitosDirectorEjecutivoArt11 true true false ⟨5⟩ ⟨3⟩ = false ∧
    -- Art. 12: fronteras 2/3/4 días abandono
    causalDestitucionDirectorArt12 false false false ⟨2⟩ = false ∧
    causalDestitucionDirectorArt12 false false false ⟨3⟩ = false ∧
    causalDestitucionDirectorArt12 false false false ⟨4⟩ = true ∧
    -- Art. 13 - 16 (Paute: 40 % del 5 % de 2000000 = 40000)
    ejerceRepresentacionYSecretariaArt13 true = true ∧
    rentaPauteCREACentavosArt14 ⟨2000000⟩ = ⟨40000⟩ ∧
    distribucionPresupuestoNBIArt15 true = true ∧
    contratacionEmprestitoAutorizadaArt16 true = true ∧
    -- Disposiciones: frontera 29/30/31 días
    coordinacionObligatoriaDG1 true true = true ∧
    habilitadoContratarObrasServiciosDG2 true = true ∧
    ejerceCoactivaCREA_DG3 true true = true ∧
    conformacionDirectorioEnPlazoDT1 ⟨29⟩ = true ∧
    conformacionDirectorioEnPlazoDT1 ⟨30⟩ = true ∧
    conformacionDirectorioEnPlazoDT1 ⟨31⟩ = false ∧
    ventaActivosImproductivosDT2 true = true ∧
    leyVigenteYPrevalenteDFU true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteYPrevalenteDFU true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_SustitutivaDelCentroDeReconversionEconomicaDelAzuayC
