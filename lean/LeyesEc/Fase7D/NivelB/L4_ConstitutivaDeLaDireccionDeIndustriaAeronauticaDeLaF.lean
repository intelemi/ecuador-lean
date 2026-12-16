import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ConstitutivaDeLaDireccionDeIndustriaAeronauticaDeLaF

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos)
de la **Ley Constitutiva de la Dirección de Industria Aeronáutica de la Fuerza Aérea Ecuatoriana**
(R.O. 957, 15-06-1992; 16/16 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 9 integra el Directorio de la DIAF con el Comandante General FAE (Presidente) y
    `4` oficiales generales o superiores de la FAE (`5` miembros con voto), actuando el
    Director de la DIAF como Secretario con voz informativa únicamente.
  - Art. 10 fija el plazo de `90` días desde la promulgación para presentar los reglamentos
    de la entidad al Presidente de la República para su aprobación.
  - Art. 15 consta como derogado (`estado = "derogado"`), clasificado como `.no_operativa`
    con `funcionesAsociadas := []`.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ConstitutivaDeLaDireccionDeIndustriaAeronauticaDeLaF

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (16/16 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-constitutiva-de-la-direccion-de-industria-aeronautica-de-la-f"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 16
  , fechaVigenciaDesde := 19920615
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
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ModalidadOperacionArt7 where
  | porCuentaPropia
  | asocioSectorPublicoOPrivado
  | constitucionSociedadLeyCompanias
  deriving DecidableEq, Repr, BEq

inductive MiembroDirectorioArt9 where
  | comandanteGeneralFAE
  | vocalOficialFAE
  | directorDIAFSecretario
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1, Art. 2, Art. 3 y Art. 4
def naturalezaDIAFValidaArt1
    (adscritaComandanciaFAE personeriaYAutonomia patrimonioPropios : Bool) : Bool :=
  adscritaComandanciaFAE && personeriaYAutonomia && patrimonioPropios

def domicilioPrincipalValidoArt2 (esCiudadQuito : Bool) : Bool :=
  esCiudadQuito

def establecimientoSucursalValidoArt3 (dentroOFueraDelPais : Bool) : Bool :=
  dentroOFueraDelPais

def actividadEnObjetoAeronauticoArt4 (mantenimientoConstruccionOTransporteAereo : Bool) : Bool :=
  mantenimientoConstruccionOTransporteAereo

-- Art. 5 y Art. 6
def habilitadaProduccionBienesArt5
    (noProducidoIndustriaPrivada noSatisfagaConsumoNacional noCubraExportacion : Bool) : Bool :=
  noProducidoIndustriaPrivada || noSatisfagaConsumoNacional || noCubraExportacion

def facultadOperativaDIAFArt6 (investigacionOTalleres mercadoExteriorTrasDemandaInterna : Bool) : Bool :=
  investigacionOTalleres || mercadoExteriorTrasDemandaInterna

-- Art. 7 y Art. 8
def modalidadAsociacionValidaArt7
    (m : ModalidadOperacionArt7) (cumpleLeyesAplicables aprobacionMinDefensa : Bool) : Bool :=
  match m with
  | .porCuentaPropia => cumpleLeyesAplicables
  | .asocioSectorPublicoOPrivado => cumpleLeyesAplicables
  | .constitucionSociedadLeyCompanias => cumpleLeyesAplicables && aprobacionMinDefensa

def inversionFinancieraValidaArt8 (aseguraProduccionProductividadOCalidad cumpleNormas : Bool) : Bool :=
  aseguraProduccionProductividadOCalidad && cumpleNormas

-- Art. 9: 1 Comandante General (Presidente) + 4 oficiales FAE = 5 miembros con voto; Director solo voz
def vocalesOficialesFAEArt9 : Nat := 4
def totalMiembrosConVotoArt9 : Nat := 1 + vocalesOficialesFAEArt9

def directorioConformadoArt9 (comandantePresente : Bool) (vocalesOficiales : Nat) : Bool :=
  comandantePresente && decide (vocalesOficiales == vocalesOficialesFAEArt9) &&
    totalMiembrosConVotoArt9 == 5

def tieneVotoEnDirectorioArt9 (m : MiembroDirectorioArt9) : Bool :=
  match m with
  | .comandanteGeneralFAE => true
  | .vocalOficialFAE => true
  | .directorDIAFSecretario => false

-- Art. 10: plazo de 90 días para presentar reglamentos al Presidente
def plazoPresentacionReglamentosDiasArt10 : Dias := ⟨90⟩

def presentacionReglamentosEnPlazoArt10 (diasDesdePromulgacion : Dias) (alPresidente : Bool) : Bool :=
  alPresidente && decide (diasDesdePromulgacion.valor ≤ plazoPresentacionReglamentosDiasArt10.valor)

-- Art. 11, Art. 12, Art. 13, Art. 14 y Disposición Final
def designacionDirectorValidaArt11 (designadoPorDirectorio deTernaComandoGeneralFAE : Bool) : Bool :=
  designadoPorDirectorio && deTernaComandoGeneralFAE

def integraPatrimonioInicialArt12 (enInventarioCorteLey bienesOEquiposDIAF : Bool) : Bool :=
  enInventarioCorteLey && bienesOEquiposDIAF

def recursoDIAFValidoArt13 (asignacionPGEOBeneficioODonacionOTituloLicito : Bool) : Bool :=
  asignacionPGEOBeneficioODonacionOTituloLicito

def regimenContratacionYFinanzasArt14 (sujetoALeyReglamentoPresidenteYInterno : Bool) : Bool :=
  sujetoALeyReglamentoPresidenteYInterno

def leyVigenteYPrevalenteDFU (publicadaEnRO prevaleceSobreOpuestas : Bool) : Bool :=
  publicadaEnRO && prevaleceSobreOpuestas

-- ============================================================================
-- 4. Clasificación exhaustiva 16/16
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación de la DIAF como entidad de derecho público adscrita a Comandancia General FAE con personería y autonomía."
    , funcionesAsociadas := ["naturalezaDIAFValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Fijación del domicilio principal de la DIAF en la ciudad de Quito."
    , funcionesAsociadas := ["domicilioPrincipalValidoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Facultad de establecer sucursales, agencias y oficinas dentro o fuera del país."
    , funcionesAsociadas := ["establecimientoSucursalValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Objeto social de mantenimiento, construcción, ensamblaje y aprovisionamiento aeronáutico."
    , funcionesAsociadas := ["actividadEnObjetoAeronauticoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Habilitación de producción de bienes no cubiertos o insuficientes en industria privada nacional o exportación."
    , funcionesAsociadas := ["habilitadaProduccionBienesArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Facultades operativas: investigación, talleres especializados y apertura de mercados exteriores tras demanda interna."
    , funcionesAsociadas := ["facultadOperativaDIAFArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_derrotable
    , resumen := "Operación propia o en asocio; la participación en sociedades bajo Ley de Compañías requiere aprobación del Min. Defensa."
    , funcionesAsociadas := ["modalidadAsociacionValidaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Participación en capital societario e inversiones financieras orientadas a productividad y calidad aeronáutica."
    , funcionesAsociadas := ["inversionFinancieraValidaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Conformación del Directorio (Comandante General + 4 oficiales FAE con voto) y Secretaría del Director con voz informativa."
    , funcionesAsociadas := ["vocalesOficialesFAEArt9", "totalMiembrosConVotoArt9", "directorioConformadoArt9", "tieneVotoEnDirectorioArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días desde la promulgación para presentar los reglamentos al Presidente de la República."
    , funcionesAsociadas := ["plazoPresentacionReglamentosDiasArt10", "presentacionReglamentosEnPlazoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Representación legal y administrativa del Director designado por el Directorio de terna del Comando General FAE."
    , funcionesAsociadas := ["designacionDirectorValidaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Integración del patrimonio inicial por bienes muebles, inmuebles y equipos inventariados al corte de la ley."
    , funcionesAsociadas := ["integraPatrimonioInicialArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Fuentes de recursos: asignaciones FAE/PGE, beneficios empresariales, donaciones y adquisiciones lícitas."
    , funcionesAsociadas := ["recursoDIAFValidoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Sujeción en contratación y finanzas a Ley Constitutiva, reglamentos presidenciales y Reglamento Interno."
    , funcionesAsociadas := ["regimenContratacionYFinanzasArt14"] }
  , { unidadId := "art-15"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia a partir de la publicación en el Registro Oficial y prevalencia sobre cualquier norma opuesta."
    , funcionesAsociadas := ["leyVigenteYPrevalenteDFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_sociedad_companias_requiere_aprobacion_mindef_art7 :
    ∀ (ley : Bool),
      modalidadAsociacionValidaArt7 .constitucionSociedadLeyCompanias ley false = false := by
  intro ley
  unfold modalidadAsociacionValidaArt7
  simp

theorem thm_director_secretario_sin_voto_art9 :
    tieneVotoEnDirectorioArt9 .directorDIAFSecretario = false := by
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    naturalezaDIAFValidaArt1 true true true = true ∧
    domicilioPrincipalValidoArt2 true = true ∧
    establecimientoSucursalValidoArt3 true = true ∧
    actividadEnObjetoAeronauticoArt4 true = true ∧
    habilitadaProduccionBienesArt5 true false false = true ∧
    facultadOperativaDIAFArt6 true false = true ∧
    modalidadAsociacionValidaArt7 .constitucionSociedadLeyCompanias true true = true ∧
    inversionFinancieraValidaArt8 true true = true ∧
    -- Art. 9 fronteras 3/4/5 vocales oficiales
    directorioConformadoArt9 true 3 = false ∧
    directorioConformadoArt9 true 4 = true ∧
    directorioConformadoArt9 true 5 = false ∧
    tieneVotoEnDirectorioArt9 .comandanteGeneralFAE = true ∧
    -- Art. 10 frontera 89/90/91 días
    presentacionReglamentosEnPlazoArt10 ⟨89⟩ true = true ∧
    presentacionReglamentosEnPlazoArt10 ⟨90⟩ true = true ∧
    presentacionReglamentosEnPlazoArt10 ⟨91⟩ true = false ∧
    -- Art. 11 - 14 y Disposición Final
    designacionDirectorValidaArt11 true true = true ∧
    integraPatrimonioInicialArt12 true true = true ∧
    recursoDIAFValidoArt13 true = true ∧
    regimenContratacionYFinanzasArt14 true = true ∧
    leyVigenteYPrevalenteDFU true true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ConstitutivaDeLaDireccionDeIndustriaAeronauticaDeLaF
