import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_InstitutoOceanograficoDeLaArmada

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos)
de la **Ley del Instituto Oceanográfico de la Armada**
(Decreto Ley, R.O. 108, 25-07-1972, emitido el 18-07-1972; 17/17 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 1 crea el Instituto con sede en Guayaquil, jurisdicción nacional, dependencia de la
    Comandancia General de Marina, personería jurídica, patrimonio y fondos propios.
  - Art. 5 exige que el Director sea Oficial General de la Armada especializado en Hidrografía
    y Oceanografía; Art. 6 exige que el Subdirector sea Oficial Superior con igual especialidad.
  - Art. 13 fija el plazo de `60` días para que la Comandancia General de Marina elabore y
    presente el Reglamento Orgánico y Funcional al Ministerio de Defensa Nacional.
  - Art. 16 dispone vigencia inmediata desde su expedición (`18-07-1972`), sin perjuicio de
    su publicación en el Registro Oficial, y prevalencia sobre leyes generales y especiales.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_InstitutoOceanograficoDeLaArmada

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (17/17 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-del-instituto-oceanografico-de-la-armada"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 17
  , fechaVigenciaDesde := 19720718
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
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive DependenciaINOCARArt3 where
  | director
  | subdirector
  | departamentoHidrografia
  | departamentoCienciasMar
  | departamentoAyudasNavegacion
  | departamentoServicios
  | consejoTecnico
  deriving DecidableEq, Repr, BEq

inductive GradoArmadaArt5y6 where
  | oficialGeneral
  | oficialSuperior
  | otroGrado
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1, Art. 2, Art. 3 y Art. 4
def constitucionINOCARValidaArt1
    (sedeGuayaquil jurisdiccionNacional dependienteComandanciaMarina personeriaYPatrimonioPropios : Bool) : Bool :=
  sedeGuayaquil && jurisdiccionNacional && dependienteComandanciaMarina && personeriaYPatrimonioPropios

def esFuncionPrivativaINOCARArt2 (investigacionHidroOceanografica senalizacionMaritima representacionEstatal : Bool) : Bool :=
  investigacionHidroOceanografica || senalizacionMaritima || representacionEstatal

def integraOrganicaINOCARArt3 (_d : DependenciaINOCARArt3) : Bool :=
  true

def consejoTecnicoValidoArt4 (incluyeComisionHidrografia incluyeComisionOceanografica : Bool) : Bool :=
  incluyeComisionHidrografia && incluyeComisionOceanografica

-- Art. 5, Art. 6 y Art. 7
def calificaDirectorINOCARArt5
    (grado : GradoArmadaArt5y6) (especializadoHidroOceanografia nombradoAcuerdoMinisterial : Bool) : Bool :=
  (grado == .oficialGeneral) && especializadoHidroOceanografia && nombradoAcuerdoMinisterial

def calificaSubdirectorINOCARArt6
    (grado : GradoArmadaArt5y6) (especializadoHidroOceanografia : Bool) : Bool :=
  (grado == .oficialSuperior) && especializadoHidroOceanografia

def subrogaDirectorArt7 (ausenciaOcasionalOTemporal esSubdirector : Bool) : Bool :=
  ausenciaOcasionalOTemporal && esSubdirector

-- Art. 8 y Art. 9
def recursoPatrimonialValidoArt8 (provenienciaLicitaLegadaORecaudada : Bool) : Bool :=
  provenienciaLicitaLegadaORecaudada

def depositoCuentaEspecialValidoArt9
    (enBancoCentralYSucursales cuentaEspecialINOCAR bajoResponsabilidadDirector : Bool) : Bool :=
  enBancoCentralYSucursales && cuentaEspecialINOCAR && bajoResponsabilidadDirector

-- Art. 10, Art. 11 y Art. 12
def representacionEstatalValidaArt10 (aprobadaComandanciaMarina aTravesComandancia : Bool) : Bool :=
  aprobadaComandanciaMarina && aTravesComandancia

def programaInternacionalAprobadoArt11 (coordinaOrganismoInternacional realizadoEnPais : Bool) : Bool :=
  coordinaOrganismoInternacional && (!realizadoEnPais || coordinaOrganismoInternacional)

def colaboracionAcademicaNacionalArt12 (conUniversidadesOPolitecnicas formacionTecnicaOSuperior : Bool) : Bool :=
  conUniversidadesOPolitecnicas && formacionTecnicaOSuperior

-- Art. 13: plazo de 60 días para presentar el Reglamento Orgánico y Funcional
def plazoReglamentoDiasArt13 : Dias := ⟨60⟩

def reglamentoPresentadoEnPlazoArt13
    (diasTranscurridos : Dias) (elaboradoComandanciaMarina aprobadoMinDefensa : Bool) : Bool :=
  elaboradoComandanciaMarina && aprobadoMinDefensa &&
    decide (diasTranscurridos.valor ≤ plazoReglamentoDiasArt13.valor)

-- Art. 14, Art. 15, Art. 16 y Art. 17
def sucesionSinLiquidacionArt14
    (extingueServicioPrevio traspasaBienesYPersonal legalizaContraloria : Bool) : Bool :=
  extingueServicioPrevio && traspasaBienesYPersonal && legalizaContraloria

def sustituyeDenominacionLegalArt15 (mencionabaServicioAnterior : Bool) : Bool :=
  mencionabaServicioAnterior

def fechaExpedicionDecretoArt16 : FechaCalendario := ⟨1972, 7, 18⟩

def leyVigenteYPrevalenteArt16 (fechaConsulta : FechaCalendario) (prevaleceSobreOpuestas : Bool) : Bool :=
  fechaLe fechaExpedicionDecretoArt16 fechaConsulta && prevaleceSobreOpuestas

def ejecucionMinisterialArt17 (encargadoMinistroDefensa : Bool) : Bool :=
  encargadoMinistroDefensa

-- ============================================================================
-- 4. Clasificación exhaustiva 17/17
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del INOCAR con sede en Guayaquil, jurisdicción nacional, dependencia naval y personería propia."
    , funcionesAsociadas := ["constitucionINOCARValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Funciones privativas de investigación oceanográfica, cartografía náutica, señalización marítima y representación."
    , funcionesAsociadas := ["esFuncionPrivativaINOCARArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Estructura orgánica del Instituto: Dirección, Subdirección, cuatro Departamentos y Consejo Técnico."
    , funcionesAsociadas := ["integraOrganicaINOCARArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Conformación del Consejo Técnico por la Comisión de Hidrografía/Ayudas y la Comisión Nacional Oceanográfica."
    , funcionesAsociadas := ["consejoTecnicoValidoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Requisitos y 15 atribuciones del Director: Oficial General de la Armada especializado en Hidrografía y Oceanografía."
    , funcionesAsociadas := ["calificaDirectorINOCARArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Requisitos y atribuciones del Subdirector: Oficial Superior especializado en Hidrografía y Oceanografía."
    , funcionesAsociadas := ["calificaSubdirectorINOCARArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Subrogación del Director por el Subdirector en casos de ausencia ocasional o temporal."
    , funcionesAsociadas := ["subrogaDirectorArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Constitución patrimonial y fuentes de ingresos: servicio de señalización, Armada, PGE, contratos y donaciones."
    , funcionesAsociadas := ["recursoPatrimonialValidoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Depósito obligatorio de fondos en Cuenta Especial del Banco Central bajo responsabilidad exclusiva del Director."
    , funcionesAsociadas := ["depositoCuentaEspecialValidoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Ejercicio de representación oficial estatal (Art. 2.e) con aprobación y a través de la Comandancia General de Marina."
    , funcionesAsociadas := ["representacionEstatalValidaArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Coordinación, supervisión y ejecución nacional de programas oceanográficos regionales y multinacionales."
    , funcionesAsociadas := ["programaInternacionalAprobadoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Colaboración con organismos nacionales, universidades y escuelas politécnicas en formación técnica y superior."
    , funcionesAsociadas := ["colaboracionAcademicaNacionalArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para elaboración del Reglamento Orgánico y Funcional por la Comandancia General de Marina."
    , funcionesAsociadas := ["plazoReglamentoDiasArt13", "reglamentoPresentadoEnPlazoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Extinción del Servicio Hidrográfico previo, traspaso patrimonial legalizado por Contraloría y continuidad sin liquidación."
    , funcionesAsociadas := ["sucesionSinLiquidacionArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Reforma automática de menciones legales del servicio anterior sustituyéndolas por el INOCAR."
    , funcionesAsociadas := ["sustituyeDenominacionLegalArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Prevalencia normativa y vigencia desde su expedición (18-07-1972) sin perjuicio de publicación en el Registro Oficial."
    , funcionesAsociadas := ["fechaExpedicionDecretoArt16", "leyVigenteYPrevalenteArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Encargo de ejecución de la Ley al Ministro de Defensa Nacional."
    , funcionesAsociadas := ["ejecucionMinisterialArt17"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_director_requiere_oficial_general_art5 :
    ∀ (g : GradoArmadaArt5y6) (esp nom : Bool),
      g ≠ .oficialGeneral →
      calificaDirectorINOCARArt5 g esp nom = false := by
  intro g esp nom hg
  unfold calificaDirectorINOCARArt5
  cases g with
  | oficialGeneral => exact False.elim (hg rfl)
  | oficialSuperior => rfl
  | otroGrado => rfl

theorem thm_deposito_fuera_banco_central_invalido_art9 :
    ∀ (cta resp : Bool),
      depositoCuentaEspecialValidoArt9 false cta resp = false := by
  intro cta resp
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    constitucionINOCARValidaArt1 true true true true = true ∧
    esFuncionPrivativaINOCARArt2 true false false = true ∧
    integraOrganicaINOCARArt3 .consejoTecnico = true ∧
    consejoTecnicoValidoArt4 true true = true ∧
    calificaDirectorINOCARArt5 .oficialGeneral true true = true ∧
    calificaSubdirectorINOCARArt6 .oficialSuperior true = true ∧
    subrogaDirectorArt7 true true = true ∧
    recursoPatrimonialValidoArt8 true = true ∧
    depositoCuentaEspecialValidoArt9 true true true = true ∧
    representacionEstatalValidaArt10 true true = true ∧
    programaInternacionalAprobadoArt11 true true = true ∧
    colaboracionAcademicaNacionalArt12 true true = true ∧
    -- Art. 13 frontera 59/60/61 días
    reglamentoPresentadoEnPlazoArt13 ⟨59⟩ true true = true ∧
    reglamentoPresentadoEnPlazoArt13 ⟨60⟩ true true = true ∧
    reglamentoPresentadoEnPlazoArt13 ⟨61⟩ true true = false ∧
    -- Art. 14 - 17 (frontera 1972-07-17 / 1972-07-18)
    sucesionSinLiquidacionArt14 true true true = true ∧
    sustituyeDenominacionLegalArt15 true = true ∧
    leyVigenteYPrevalenteArt16 ⟨1972, 7, 17⟩ true = false ∧
    leyVigenteYPrevalenteArt16 ⟨1972, 7, 18⟩ true = true ∧
    ejecucionMinisterialArt17 true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_InstitutoOceanograficoDeLaArmada
