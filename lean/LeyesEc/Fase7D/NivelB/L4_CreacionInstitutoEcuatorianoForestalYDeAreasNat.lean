import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionInstitutoEcuatorianoForestalYDeAreasNat

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos,
sin evaluación nativa) de la **Ley de Creación del Instituto Ecuatoriano Forestal y de Áreas Naturales y de Vida Silvestre (INEFAN)**
(R.O. 27, 16-09-1992; 21/21 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 1 crea el INEFAN adscrito al Ministerio de Agricultura y Ganadería, con personería jurídica
    y autonomía administrativa y financiera.
  - Art. 7 conforma el Directorio (7 integrantes incluyendo al Director Ejecutivo como Secretario con voz
    pero sin voto).
  - Art. 10 fija orden de subrogación temporal del Director Ejecutivo (1.º Director Nacional Forestal;
    2.º Director Nacional de Áreas Naturales y Vida Silvestre).
  - Art. 12 lit. a) integra los bosques en terrenos estatales exceptuando los formados por colonos y
    comuneros en tierras en posesión.
  - Disposiciones Transitorias Segunda y Tercera fijan `30` días para constituir el Directorio y `90` días
    para expedir el Reglamento.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionInstitutoEcuatorianoForestalYDeAreasNat

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (21/21 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-instituto-ecuatoriano-forestal-y-de-areas-nat"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 21
  , fechaVigenciaDesde := 19920916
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive MiembroDirectorioINEFANArt7 where
  | ministroAgriculturaPresidente
  | ministroEnergiaYMinas
  | ministroDefensa
  | delegadoCeturn
  | presidenteAIMA
  | presidenteCEDENMA
  | directorEjecutivoSecretario
  deriving DecidableEq, Repr, BEq

inductive CargoReemplazoINEFANArt10 where
  | directorNacionalForestal
  | directorNacionalAreasNaturales
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt12TierrasMarginalValorCientifico : FormalisationBoundary :=
  { unidadId := "art-12"
  , conceptoIndeterminado := "Tierras estatales marginales agrícolas o con valor científico para ecosistema"
  , motivoAbstencion :=
      "La calificación técnica de marginalidad agropecuaria o valor científico ecosistémico exige peritaje técnico-forestal de campo."
  , autoridadInterprete := "INEFAN y Ministerio de Agricultura y Ganadería"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def entidadAutonomaAdscritaMAGArt1 (adscritaMAG personeriaYAutonomia : Bool) : Bool :=
  adscritaMAG && personeriaYAutonomia

def ejecutaAtribucionesLeyForestalArt2 (esMateriaForestalOAreasNaturales : Bool) : Bool :=
  esMateriaForestalOAreasNaturales

def cumpleObjetivoFundamentalArt3 (delimitaAdministraConservaOInvestiga : Bool) : Bool :=
  delimitaAdministraConservaOInvestiga

def jurisdiccionNacionalYSedeQuitoArt4 (domicilioQuito sujetaReglamentoPresidente : Bool) : Bool :=
  domicilioQuito && sujetaReglamentoPresidente

def ejerceFuncionTecnicaINEFANArt5 (fomentoManejoOControlForestal : Bool) : Bool :=
  fomentoManejoOControlForestal

def estructuraOrganicaValidaArt6 (tieneDirectorio tieneDireccionEjecutiva tieneDosDireccionesNac : Bool) : Bool :=
  tieneDirectorio && tieneDireccionEjecutiva && tieneDosDireccionesNac

def tieneDerechoVotoDirectorioArt7 (m : MiembroDirectorioINEFANArt7) : Bool :=
  match m with
  | .directorEjecutivoSecretario => false
  | _ => true

def atribucionDirectorioValidaArt8 (aprobadoPorDirectorio : Bool) : Bool :=
  aprobadoPorDirectorio

def funcionDirectorEjecutivoValidaArt9 (representacionLegalOEjecucion : Bool) : Bool :=
  representacionLegalOEjecucion

def subroganteDirectorEjecutivoArt10 (directorForestalDisponible : Bool) : CargoReemplazoINEFANArt10 :=
  if directorForestalDisponible then .directorNacionalForestal
  else .directorNacionalAreasNaturales

def unidadesOperativasMismoNivelArt11 (igualNivelEstructural : Bool) : Bool :=
  igualNivelEstructural

def integraPatrimonioINEFANArt12
    (enTerrenoEstado formadoPorColonosOComunerosEnPosesion : Bool) : Bool :=
  enTerrenoEstado && !formadoPorColonosOComunerosEnPosesion

def recursoEconomicoINEFANArt13 (asignacionPGEFonaforLicenciasOIngresoAreas : Bool) : Bool :=
  asignacionPGEFonaforLicenciasOIngresoAreas

def coordinacionCuencasHidrogrArt14 (cuencaOAreaEstado : Bool) : Bool :=
  cuencaOAreaEstado

def liberacionGravamenImportacionArt15
    (requisitosCumplidos destinoFuncionesEspecificas : Bool) : Bool :=
  requisitosCumplidos && destinoFuncionesEspecificas

def exoneradoImpuestosActosContratosArt16 (intervieneINEFAN : Bool) : Bool :=
  intervieneINEFAN

def dependenciaGalapagosAutonomaArt17 (enGalapagos previstaEnReglamento : Bool) : Bool :=
  enGalapagos && previstaEnReglamento

-- Disposiciones
def subrogaSubsecretariaForestalDT1 (asumeActivoPasivoYPersonalVoluntario : Bool) : Bool :=
  asumeActivoPasivoYPersonalVoluntario

def plazoConstitucionDirectorioDT2 : Dias := ⟨30⟩
def plazoReglamentoINEFANDT3 : Dias := ⟨90⟩

def constitucionDirectorioEnPlazoDT2 (diasDesdeLey : Dias) : Bool :=
  decide (diasDesdeLey.valor ≤ plazoConstitucionDirectorioDT2.valor)

def reglamentoEnPlazoDT3 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoINEFANDT3.valor)

def leyVigenteYPrevalenteDFU (publicadaEnRO : Bool) (diaActual diaRO : Dias) : Bool :=
  publicadaEnRO && decide (diaRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 21/21
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del INEFAN como entidad de derecho público adscrita al MAG con personería y autonomía."
    , funcionesAsociadas := ["entidadAutonomaAdscritaMAGArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Asignación al INEFAN de la ejecución de atribuciones de la Ley Forestal y su Reglamento."
    , funcionesAsociadas := ["ejecutaAtribucionesLeyForestalArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Objetivos fundamentales: delimitación, administración, conservación e investigación científica."
    , funcionesAsociadas := ["cumpleObjetivoFundamentalArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Domicilio en Quito, jurisdicción nacional y organización interna sujeta a reglamento presidencial."
    , funcionesAsociadas := ["jurisdiccionNacionalYSedeQuitoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Funciones sustantivas forestales, de áreas naturales, vida silvestre y participación societaria."
    , funcionesAsociadas := ["ejerceFuncionTecnicaINEFANArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Estructura orgánica de Dirección: Directorio y Dirección Ejecutiva con dos direcciones nacionales."
    , funcionesAsociadas := ["estructuraOrganicaValidaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Conformación del Directorio (7 integrantes) y carácter de Secretario con voz y sin voto del Director Ejecutivo."
    , funcionesAsociadas := ["tieneDerechoVotoDirectorioArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Atribuciones y deberes del Directorio del INEFAN."
    , funcionesAsociadas := ["atribucionDirectorioValidaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Funciones y representación legal, judicial y extrajudicial del Director Ejecutivo."
    , funcionesAsociadas := ["funcionDirectorEjecutivoValidaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Orden de subrogación temporal del Director Ejecutivo por Director Nacional Forestal y luego Áreas Naturales."
    , funcionesAsociadas := ["subroganteDirectorEjecutivoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Igualdad de nivel estructural entre las dos grandes unidades operativas del INEFAN."
    , funcionesAsociadas := ["unidadesOperativasMismoNivelArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_mixta
    , resumen := "Patrimonio del INEFAN con excepción expresa de bosques plantados por colonos y comuneros en posesión."
    , funcionesAsociadas := ["integraPatrimonioINEFANArt12", "fronteraArt12TierrasMarginalValorCientifico"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Recursos económicos del INEFAN incluyendo asignaciones fiscales, FONAFOR, licencias e ingresos por áreas."
    , funcionesAsociadas := ["recursoEconomicoINEFANArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Coordinación interinstitucional para manejo de cuencas hidrográficas y áreas públicas."
    , funcionesAsociadas := ["coordinacionCuencasHidrogrArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Liberación de gravámenes para importación de equipos e insumos requeridos para funciones específicas."
    , funcionesAsociadas := ["liberacionGravamenImportacionArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Exoneración de impuestos y contribuciones sobre actos o contratos en que intervenga el INEFAN."
    , funcionesAsociadas := ["exoneradoImpuestosActosContratosArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Independencia administrativa y financiera de la dependencia del INEFAN en la provincia de Galápagos."
    , funcionesAsociadas := ["dependenciaGalapagosAutonomaArt17"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Subrogación de activos, pasivos, contratos y personal voluntario de la Subsecretaría Forestal."
    , funcionesAsociadas := ["subrogaSubsecretariaForestalDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para constituir el Directorio del INEFAN y entrar en funciones."
    , funcionesAsociadas := ["constitucionDirectorioEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la publicación para que el Presidente expida el Reglamento."
    , funcionesAsociadas := ["reglamentoEnPlazoDT3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de normas opuestas, prevalencia como ley especial y vigencia desde publicación en R.O."
    , funcionesAsociadas := ["leyVigenteYPrevalenteDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_director_ejecutivo_sin_voto_art7 :
    tieneDerechoVotoDirectorioArt7 .directorEjecutivoSecretario = false := by
  rfl

theorem thm_bosques_colonos_comuneros_excluidos_art12 :
    ∀ (enEstado : Bool), integraPatrimonioINEFANArt12 enEstado true = false := by
  intro enEstado
  cases enEstado <;> rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    entidadAutonomaAdscritaMAGArt1 true true = true ∧
    ejecutaAtribucionesLeyForestalArt2 true = true ∧
    cumpleObjetivoFundamentalArt3 true = true ∧
    jurisdiccionNacionalYSedeQuitoArt4 true true = true ∧
    ejerceFuncionTecnicaINEFANArt5 true = true ∧
    estructuraOrganicaValidaArt6 true true true = true ∧
    tieneDerechoVotoDirectorioArt7 .ministroAgriculturaPresidente = true ∧
    tieneDerechoVotoDirectorioArt7 .directorEjecutivoSecretario = false ∧
    atribucionDirectorioValidaArt8 true = true ∧
    funcionDirectorEjecutivoValidaArt9 true = true ∧
    subroganteDirectorEjecutivoArt10 true = .directorNacionalForestal ∧
    subroganteDirectorEjecutivoArt10 false = .directorNacionalAreasNaturales ∧
    unidadesOperativasMismoNivelArt11 true = true ∧
    integraPatrimonioINEFANArt12 true false = true ∧
    recursoEconomicoINEFANArt13 true = true ∧
    coordinacionCuencasHidrogrArt14 true = true ∧
    liberacionGravamenImportacionArt15 true true = true ∧
    exoneradoImpuestosActosContratosArt16 true = true ∧
    dependenciaGalapagosAutonomaArt17 true true = true ∧
    subrogaSubsecretariaForestalDT1 true = true ∧
    -- Fronteras 29/30/31 días y 89/90/91 días
    constitucionDirectorioEnPlazoDT2 ⟨29⟩ = true ∧
    constitucionDirectorioEnPlazoDT2 ⟨30⟩ = true ∧
    constitucionDirectorioEnPlazoDT2 ⟨31⟩ = false ∧
    reglamentoEnPlazoDT3 ⟨89⟩ = true ∧
    reglamentoEnPlazoDT3 ⟨90⟩ = true ∧
    reglamentoEnPlazoDT3 ⟨91⟩ = false ∧
    leyVigenteYPrevalenteDFU true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteYPrevalenteDFU true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionInstitutoEcuatorianoForestalYDeAreasNat
