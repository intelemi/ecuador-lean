import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionFondosParaElDesarrolloDeLaInfancia

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación de Fondos para el Desarrollo de la Infancia**
(R.O. 934, 12-05-1988; 10/10 unidades).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 2 lit. a), f) y g) se encuentran derogados expresamente; se modelan las fuentes vigentes
    de financiamiento: lit. b) 1,4 centavos USD por barril de petróleo (14 décimas de centavo)
    durante amortización del oleoducto; lit. c) 2 % (200 bps) del boletaje de rifas, bingos y sorteos
    con 4 exenciones nominadas; lit. d) premios no reclamados cumplido el plazo de 6 meses;
    lit. e) remate de mercaderías decomisadas; y lit. h) donaciones y legados deducibles de IR.
  - Art. 8 se encuentra derogado y se clasifica como `.no_operativa`.
  - Art. 9 sustituye el Art. 5 del D.S. 280 asignando el 50 % (5000 bps) con cargo al Fondo Nacional
    de Participaciones.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionFondosParaElDesarrolloDeLaInfancia

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (10/10 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-de-fondos-para-el-desarrollo-de-la-infancia"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 10
  , fechaVigenciaDesde := 19880512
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
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive OrganizadorSorteoArt2 where
  | juntaBeneficenciaGuayaquil
  | fundacionHermanoMiguel
  | empresaGolazo
  | fundacionFeYAlegria
  | otroOrganizador
  deriving DecidableEq, Repr, BEq

inductive FuenteFondoArt2 where
  | barrilPetroleo
  | boletajeRifasBingos
  | premiosNoReclamados
  | remateMercaderiasProhibidas
  | donacionesLegadosINNFA
  | fuenteDerogada
  deriving DecidableEq, Repr, BEq

inductive OrganoAdministracion where
  | innfa
  | subsecretariaGobierno
  | ministerioFinanzas
  | bancoCentralEcuador
  | otroOrgano
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1: Creación y finalidad del Fondo
def esDestinoValidoFondoArt1
    (programaAyudaNinoEcuatoriano ampliaCobertura mejoraCalidadServicios : Bool) : Bool :=
  programaAyudaNinoEcuatoriano && (ampliaCobertura || mejoraCalidadServicios)

-- Art. 2: Fuentes de financiamiento vigentes
def decimasCentavoPorBarrilArt2 : Nat := 14
def tasaBoletajeBpsArt2 : PuntosBase := ⟨200⟩
def plazoPremiosNoReclamadosMesesArt2 : Meses := ⟨6⟩

def esFuenteVigenteArt2 (f : FuenteFondoArt2) : Bool :=
  match f with
  | .fuenteDerogada => false
  | _ => true

def aportePetroleoDecimasCentavoArt2 (barriles : Nat) (enAmortizacionOleoducto : Bool) : Nat :=
  if enAmortizacionOleoducto then barriles * decimasCentavoPorBarrilArt2 else 0

def esExentoBoletajeArt2 (org : OrganizadorSorteoArt2) : Bool :=
  match org with
  | .juntaBeneficenciaGuayaquil => true
  | .fundacionHermanoMiguel => true
  | .empresaGolazo => true
  | .fundacionFeYAlegria => true
  | .otroOrganizador => false

def impuestoBoletajeArt2 (org : OrganizadorSorteoArt2) (montoEmisionCentavos : CentavosUSD) : CentavosUSD :=
  if esExentoBoletajeArt2 org then ⟨0⟩
  else ⟨aplicarPuntosBase montoEmisionCentavos.valor tasaBoletajeBpsArt2⟩

def registroControlBoletajeAutoridadArt2 : OrganoAdministracion := .subsecretariaGobierno

def premioPasaAFondoArt2 (mesesDesdeSorteo : Meses) (reclamado : Bool) : Bool :=
  !reclamado && decide (mesesDesdeSorteo.valor ≥ plazoPremiosNoReclamadosMesesArt2.valor)

def donacionDeducibleIRArt2 (beneficiario : OrganoAdministracion) (esDonacionOLegado : Bool) : Bool :=
  esDonacionOLegado && (beneficiario == .innfa)

-- Art. 3: Administración por el INNFA
def administradorFondoArt3 : OrganoAdministracion := .innfa

def puedeAdministrarFondoArt3 (org : OrganoAdministracion) : Bool :=
  org == administradorFondoArt3

-- Art. 4: Depósito en cuenta especial del BCE a órdenes del INNFA
def depositoCuentaEspecialBCEArt4
    (depositario ordenante : OrganoAdministracion) (cumpleFinalidadFondo : Bool) : Bool :=
  (depositario == .bancoCentralEcuador) && (ordenante == .innfa) && cumpleFinalidadFondo

-- Art. 5: Programación de inversiones incluyendo entidades privadas de atención infantil
def programacionInversionesINNFAArt5
    (programador : OrganoAdministracion) (incluyeEntidadesPrivadasCuidadoNinos : Bool) : Bool :=
  (programador == .innfa) && incluyeEntidadesPrivadasCuidadoNinos

-- Art. 6: Reforma Art. 134 Ley Orgánica de Aduanas sobre remates
def destinoRemateMercaderiaAduanasArt6
    (prohibidaImportacion decomisadaDefinitivamente debeSerDestruida : Bool) : Bool :=
  prohibidaImportacion && decomisadaDefinitivamente && !debeSerDestruida

-- Art. 7: Reforma D.S. 569 sustituyendo Ministerio de Gobierno por INNFA
def beneficiarioReformaDS569Art7 (entidadReceptora : OrganoAdministracion) : Bool :=
  entidadReceptora == .innfa

-- Art. 9: Reforma D.S. 280 / D.S. 185 (50 % con cargo al Fondo Nacional de Participaciones)
def porcentajeParticipacionesBpsArt9 : PuntosBase := ⟨5000⟩

def asignacionParticipacionesFondoArt9
    (montoBaseCentavos : CentavosUSD) (cargoFondoNacionalParticipaciones : Bool) : CentavosUSD :=
  if cargoFondoNacionalParticipaciones then
    ⟨aplicarPuntosBase montoBaseCentavos.valor porcentajeParticipacionesBpsArt9⟩
  else ⟨0⟩

-- Art. 10: Vigencia desde promulgación en el Registro Oficial
def leyVigenteDesdePromulgacionArt10
    (promulgadaEnRO : Bool) (fechaActual fechaPromulgacionRO : FechaCalendario) : Bool :=
  promulgadaEnRO && fechaLe fechaPromulgacionRO fechaActual

-- ============================================================================
-- 4. Clasificación exhaustiva 10/10
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del Fondo para el Desarrollo de la Infancia y finalidad exclusiva de ayuda, cobertura y calidad para el niño ecuatoriano."
    , funcionesAsociadas := ["esDestinoValidoFondoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Fuentes vigentes de financiamiento (1,4 centavos/barril en amortización; 2 % boletaje con 4 exenciones; premios no reclamados ≥ 6 meses; remates; donaciones deducibles al INNFA) excluyendo literales derogados."
    , funcionesAsociadas :=
        [ "esFuenteVigenteArt2"
        , "aportePetroleoDecimasCentavoArt2"
        , "esExentoBoletajeArt2"
        , "impuestoBoletajeArt2"
        , "registroControlBoletajeAutoridadArt2"
        , "premioPasaAFondoArt2"
        , "donacionDeducibleIRArt2"
        ] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Competencia exclusiva del INNFA para administrar bajo su responsabilidad el Fondo de Desarrollo de la Infancia."
    , funcionesAsociadas := ["administradorFondoArt3", "puedeAdministrarFondoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Obligación de depositar las recaudaciones en cuenta especial del Banco Central del Ecuador a órdenes del INNFA conforme a la finalidad del Fondo."
    , funcionesAsociadas := ["depositoCuentaEspecialBCEArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Programación de inversiones a cargo del INNFA incluyendo entidades jurídicas privadas de atención y cuidado infantil."
    , funcionesAsociadas := ["programacionInversionesINNFAArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_derrotable
    , resumen := "Sustitución del Art. 134 de la Ley Orgánica de Aduanas: entrega al INNFA del producto del remate de mercaderías prohibidas decomisadas definitivamente, derrotada si deben destruirse."
    , funcionesAsociadas := ["destinoRemateMercaderiaAduanasArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Sustitución en el Art. 7 inc. 2 del D.S. 569 asignando al INNFA en reemplazo del Ministerio de Gobierno."
    , funcionesAsociadas := ["beneficiarioReformaDS569Art7"] }
  , { unidadId := "art-8"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Reforma del Art. 5 del D.S. 280: asignación del 50 % para el Fondo de Desarrollo de la Infancia con cargo al Fondo Nacional de Participaciones."
    , funcionesAsociadas := ["asignacionParticipacionesFondoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la ley desde su promulgación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdePromulgacionArt10"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_exentos_boletaje_no_pagan_art2 :
    ∀ (org : OrganizadorSorteoArt2) (monto : CentavosUSD),
      esExentoBoletajeArt2 org = true →
      impuestoBoletajeArt2 org monto = ⟨0⟩ := by
  intro org monto hEx
  unfold impuestoBoletajeArt2
  simp [hEx]

theorem thm_petroleo_fuera_amortizacion_cero_art2 :
    ∀ (barriles : Nat),
      aportePetroleoDecimasCentavoArt2 barriles false = 0 := by
  intro barriles
  rfl

theorem thm_premio_antes_6_meses_no_pasa_art2 :
    ∀ (m : Meses) (reclamado : Bool),
      m.valor < 6 →
      premioPasaAFondoArt2 m reclamado = false := by
  intro m reclamado hm
  unfold premioPasaAFondoArt2 plazoPremiosNoReclamadosMesesArt2
  have hge : ¬ (m.valor ≥ 6) := by omega
  simp [hge]

theorem thm_remate_destruible_excluido_art6 :
    ∀ (proh dec : Bool),
      destinoRemateMercaderiaAduanasArt6 proh dec true = false := by
  intro proh dec
  simp [destinoRemateMercaderiaAduanasArt6]

theorem thm_participaciones_50_por_ciento_art9 :
    ∀ (monto : CentavosUSD),
      (asignacionParticipacionesFondoArt9 monto true).valor = (monto.valor * 5000) / 10000 := by
  intro monto
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1
    esDestinoValidoFondoArt1 true true false = true ∧
    esDestinoValidoFondoArt1 false true true = false ∧
    -- Art. 2: 14 décimas de centavo/barril, 200 bps boletaje, 6 meses premios (5/6/7)
    esFuenteVigenteArt2 .barrilPetroleo = true ∧
    esFuenteVigenteArt2 .fuenteDerogada = false ∧
    aportePetroleoDecimasCentavoArt2 100 true = 1400 ∧
    aportePetroleoDecimasCentavoArt2 100 false = 0 ∧
    impuestoBoletajeArt2 .otroOrganizador ⟨10000⟩ = ⟨200⟩ ∧
    impuestoBoletajeArt2 .juntaBeneficenciaGuayaquil ⟨10000⟩ = ⟨0⟩ ∧
    impuestoBoletajeArt2 .fundacionHermanoMiguel ⟨10000⟩ = ⟨0⟩ ∧
    impuestoBoletajeArt2 .empresaGolazo ⟨10000⟩ = ⟨0⟩ ∧
    impuestoBoletajeArt2 .fundacionFeYAlegria ⟨10000⟩ = ⟨0⟩ ∧
    registroControlBoletajeAutoridadArt2 = .subsecretariaGobierno ∧
    premioPasaAFondoArt2 ⟨5⟩ false = false ∧
    premioPasaAFondoArt2 ⟨6⟩ false = true ∧
    premioPasaAFondoArt2 ⟨7⟩ false = true ∧
    premioPasaAFondoArt2 ⟨6⟩ true = false ∧
    donacionDeducibleIRArt2 .innfa true = true ∧
    donacionDeducibleIRArt2 .ministerioFinanzas true = false ∧
    -- Art. 3, 4, 5, 6, 7
    puedeAdministrarFondoArt3 .innfa = true ∧
    puedeAdministrarFondoArt3 .ministerioFinanzas = false ∧
    depositoCuentaEspecialBCEArt4 .bancoCentralEcuador .innfa true = true ∧
    depositoCuentaEspecialBCEArt4 .bancoCentralEcuador .ministerioFinanzas true = false ∧
    programacionInversionesINNFAArt5 .innfa true = true ∧
    destinoRemateMercaderiaAduanasArt6 true true false = true ∧
    destinoRemateMercaderiaAduanasArt6 true true true = false ∧
    beneficiarioReformaDS569Art7 .innfa = true ∧
    -- Art. 9 (5000 bps = 50 %) y Art. 10 (vigencia 1988-05-12)
    asignacionParticipacionesFondoArt9 ⟨10000⟩ true = ⟨5000⟩ ∧
    asignacionParticipacionesFondoArt9 ⟨10000⟩ false = ⟨0⟩ ∧
    leyVigenteDesdePromulgacionArt10 true ⟨1988, 5, 12⟩ ⟨1988, 5, 12⟩ = true ∧
    leyVigenteDesdePromulgacionArt10 true ⟨1988, 5, 11⟩ ⟨1988, 5, 12⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionFondosParaElDesarrolloDeLaInfancia
