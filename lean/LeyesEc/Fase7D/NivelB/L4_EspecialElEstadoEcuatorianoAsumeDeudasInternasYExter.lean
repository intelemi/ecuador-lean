import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EspecialElEstadoEcuatorianoAsumeDeudasInternasYExter

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Especial mediante la cual el Estado Ecuatoriano asume las deudas internas y externas de la ECAPAG y regula indemnizaciones**
(R.O. 378, Suplemento, 07-08-1998; 5/5 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 5 unidades oficiales (`art-1` a `art-5`).
- Modela la asunción estatal del servicio de deuda externa (USD 112'625.762) e interna con Banco del Estado
  (S/. 34.823'522.000) de la ECAPAG desde la concesión (Art. 1), el fideicomiso en el BCE con cargo al PGE
  y débito de la Cuenta Corriente Única del Tesoro Nacional (Art. 2), la indemnización laboral por despido intempestivo
  según el Código del Trabajo con opción alternativa de renuncia voluntaria contractual (Art. 3),
  la sustitución de indemnizaciones de contratos colectivos (Art. 4) y la prevalencia especial (Art. 5).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EspecialElEstadoEcuatorianoAsumeDeudasInternasYExter

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (5/5 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-especial-el-estado-ecuatoriano-asume-deudas-internas-y-extern"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 5
  , fechaVigenciaDesde := 19980807
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  ]

-- ============================================================================
-- 2. Tipos de dominio financiero y laboral ECAPAG
-- ============================================================================

inductive AcreedorDeudaECAPAG where
  | externoBID
  | externoGobiernosYProveedores
  | externoBancoMundial
  | externoBancos
  | internoBancoDelEstado
  | otroAcreedorNoListado
  deriving DecidableEq, Repr, BEq

inductive OpcionSalidaTrabajadorECAPAG where
  | despidoIntempestivoCodigoTrabajo
  | renunciaVoluntariaContractual
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Saldos autorizados asumidos por el Estado desde la concesión de ECAPAG
def saldoDeudaExternaAsumidaUSDArt1 : DolaresUSD := ⟨112625762⟩
def saldoDeudaInternaAsumidaSucresArt1 : Nat := 34823522000

def deudaComprendidaEnAsuncionArt1
    (acreedor : AcreedorDeudaECAPAG) (concesionVigente : Bool) : Bool :=
  concesionVigente &&
  (match acreedor with
   | .otroAcreedorNoListado => false
   | _ => true)

def montoMaximoAsumidoArt1 (acreedor : AcreedorDeudaECAPAG) : Nat :=
  match acreedor with
  | .internoBancoDelEstado => saldoDeudaInternaAsumidaSucresArt1
  | .otroAcreedorNoListado => 0
  | _ => saldoDeudaExternaAsumidaUSDArt1.valor

-- Art. 2: Cargo al PGE Capítulo Deuda Pública y fideicomiso BCE con débito de Cuenta Corriente Única
def servicioDeudaFideicomisoValidoArt2
    (cargoPGE_DeudaPublica fideicomisoBCE autorizaDebitoCuentaUnicaTesoro : Bool) : Bool :=
  cargoPGE_DeudaPublica && fideicomisoBCE && autorizaDebitoCuentaUnicaTesoro

-- Art. 3: Indemnización Código del Trabajo o renuncia voluntaria contractual para quien no continúa tras concesión
def indemnizacionAplicableTrabajadorArt3
    (noContinuaPorConcesion : Bool) (opcion : OpcionSalidaTrabajadorECAPAG)
    (montoCodigoTrabajoCentavos montoRenunciaContractualCentavos : CentavosUSD) : CentavosUSD :=
  if !noContinuaPorConcesion then
    ⟨0⟩
  else
    match opcion with
    | .despidoIntempestivoCodigoTrabajo => montoCodigoTrabajoCentavos
    | .renunciaVoluntariaContractual => montoRenunciaContractualCentavos

-- Art. 4: Sustitución de indemnizaciones por despido intempestivo de contratos colectivos
def sustituyeContratoColectivoArt4 (opcion : OpcionSalidaTrabajadorECAPAG) : Bool :=
  match opcion with
  | .despidoIntempestivoCodigoTrabajo => true
  | .renunciaVoluntariaContractual => false

-- Art. 5: Carácter especial y prevalencia sobre cualquier otra de igual o menor jerarquía
def prevaleceSobreNormaArt5 (peldanoOtra : Peldano425) : Bool :=
  peldanoSuperiorOIgual .leyOrdinaria peldanoOtra

-- ============================================================================
-- 4. Clasificación exhaustiva 5/5
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Autorización para que el Estado asuma el servicio de la deuda externa (USD 112'625.762) e interna (S/. 34.823'522.000) de ECAPAG desde la concesión."
    , funcionesAsociadas := ["saldoDeudaExternaAsumidaUSDArt1", "saldoDeudaInternaAsumidaSucresArt1", "deudaComprendidaEnAsuncionArt1", "montoMaximoAsumidoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Pago con cargo al Presupuesto del Gobierno Central (Deuda Pública) mediante fideicomiso en el BCE y débito de la Cuenta Corriente Única."
    , funcionesAsociadas := ["servicioDeudaFideicomisoValidoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Indemnización según Código del Trabajo para trabajadores no continuantes por concesión, con opción alternativa de renuncia voluntaria contractual."
    , funcionesAsociadas := ["indemnizacionAplicableTrabajadorArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Sustitución de las indemnizaciones por despido intempestivo previstas en los contratos colectivos de ECAPAG."
    , funcionesAsociadas := ["sustituyeContratoColectivoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Prevalencia de la Ley especial sobre cualquier otra de igual o menor jerarquía que se le oponga."
    , funcionesAsociadas := ["prevaleceSobreNormaArt5"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_deuda_externa_ecapag_fijada :
    montoMaximoAsumidoArt1 .externoBID = 112625762 ∧
    montoMaximoAsumidoArt1 .internoBancoDelEstado = 34823522000 := by
  exact ⟨rfl, rfl⟩

theorem thm_trabajador_que_continua_no_percibe_indemnizacion_art3 :
    ∀ (op : OpcionSalidaTrabajadorECAPAG) (m1 m2 : CentavosUSD),
      indemnizacionAplicableTrabajadorArt3 false op m1 m2 = ⟨0⟩ := by
  intro op m1 m2
  rfl

theorem thm_no_prevalece_sobre_ley_organica_ni_constitucion :
    prevaleceSobreNormaArt5 .leyOrganica = false ∧
    prevaleceSobreNormaArt5 .constitucion = false ∧
    prevaleceSobreNormaArt5 .leyOrdinaria = true := by
  exact ⟨rfl, rfl, rfl⟩

-- ============================================================================
-- 6. Pruebas de fronteras exactas
-- ============================================================================

example :
    deudaComprendidaEnAsuncionArt1 .externoBancoMundial true = true ∧
    deudaComprendidaEnAsuncionArt1 .otroAcreedorNoListado true = false ∧
    montoMaximoAsumidoArt1 .externoGobiernosYProveedores = 112625762 ∧
    montoMaximoAsumidoArt1 .internoBancoDelEstado = 34823522000 ∧
    servicioDeudaFideicomisoValidoArt2 true true true = true ∧
    servicioDeudaFideicomisoValidoArt2 true false true = false ∧
    indemnizacionAplicableTrabajadorArt3 true .despidoIntempestivoCodigoTrabajo ⟨500000⟩ ⟨300000⟩ = ⟨500000⟩ ∧
    indemnizacionAplicableTrabajadorArt3 true .renunciaVoluntariaContractual ⟨500000⟩ ⟨300000⟩ = ⟨300000⟩ ∧
    sustituyeContratoColectivoArt4 .despidoIntempestivoCodigoTrabajo = true ∧
    sustituyeContratoColectivoArt4 .renunciaVoluntariaContractual = false ∧
    prevaleceSobreNormaArt5 .decretoReglamento = true ∧
    prevaleceSobreNormaArt5 .leyOrganica = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EspecialElEstadoEcuatorianoAsumeDeudasInternasYExter
