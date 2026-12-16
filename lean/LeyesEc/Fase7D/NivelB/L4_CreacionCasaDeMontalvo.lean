import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionCasaDeMontalvo

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley de Creación de la Casa de Montalvo**
(R.O. No. 153, 21 de marzo de 1989; 14/14 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 4 integra la Junta Directiva con `7` miembros, presidida por el Alcalde de Ambato.
  - Art. 6 lit. d) fija período de `4` años para Director General y Directores Administrativo-Financiero y Académico.
  - Arts. 10 y 11 establecen exoneraciones tributarias fiscales, municipales y arancelarias, con excepción
    de derechos notariales, de registro, tasas portuarias y tasas de servicios.
  - Art. 12 fija plazo máximo de `90` días desde la promulgación para expedir el Reglamento.
  - Disposición Transitoria Única asigna `30.000.000` de sucres para el ejercicio de 1989.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionCasaDeMontalvo

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (14/14 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-de-la-casa-de-montalvo"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 14
  , fechaVigenciaDesde := 19890321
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
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive OrganoCasaMontalvoArt3 where
  | juntaDirectiva
  | consejoDirectivo
  | direccionGeneral
  deriving DecidableEq, Repr, BEq

inductive MiembroJuntaArt4 where
  | alcaldeAmbato
  | prefectoTungurahua
  | rectorUta
  | directorProvincialEducacion
  | presidenteCasaCulturaTungurahua
  | presidenteConsejoAcademicoEducacionUta
  | directorCulturaMunicipioAmbato
  deriving DecidableEq, Repr, BEq

inductive TributoOperacionArt11 where
  | impuestoFiscal
  | impuestoMunicipal
  | arancelAduanero
  | derechoNotarialORegistro
  | tasaPortuariaOServicio
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def estatutoJuridicoCasaMontalvoArt1 (sedeAmbato derechoPublico autonomia : Bool) : Bool :=
  sedeAmbato && derechoPublico && autonomia

def esOrganoDireccionArt3 (o : OrganoCasaMontalvoArt3) : Bool :=
  match o with
  | .juntaDirectiva => true
  | .consejoDirectivo => true
  | .direccionGeneral => true

def presideJuntaArt4 (m : MiembroJuntaArt4) : Bool :=
  match m with
  | .alcaldeAmbato => true
  | _ => false

def secretarioConVozInformativaArt5 (esDirectorGeneral : Bool) : Bool :=
  esDirectorGeneral

def aniosPeriodoDirectoresArt6 : Anios := ⟨4⟩

def designacionDirectoresEnPeriodoArt6 (designadoPorJunta : Bool) (aniosPeriodo : Anios) : Bool :=
  designadoPorJunta && decide (aniosPeriodo.valor ≤ aniosPeriodoDirectoresArt6.valor)

def esRepresentanteLegalArt7 (esDirectorGeneral subroganteLegal : Bool) : Bool :=
  esDirectorGeneral || subroganteLegal

def aporteDeducibleImpuestoRentaArt8 (destinadoACasaMontalvo : Bool) : Bool :=
  destinadoACasaMontalvo

def usoPatrimonioPermitidoArt9 (conformeFinesLey : Bool) : Bool :=
  conformeFinesLey

def exoneracionTransferenciaMunicipioArt10
    (transferidoPorMunicipioAmbato esDerechoNotarialORegistro : Bool) : Bool :=
  transferidoPorMunicipioAmbato && !esDerechoNotarialORegistro

def exoneracionOperacionesArt11 (paraFinesLey : Bool) (t : TributoOperacionArt11) : Bool :=
  paraFinesLey &&
  (match t with
   | .impuestoFiscal => true
   | .impuestoMunicipal => true
   | .arancelAduanero => true
   | .derechoNotarialORegistro => false
   | .tasaPortuariaOServicio => false)

def plazoReglamentoArt12 : Dias := ⟨90⟩

def reglamentoEnPlazoArt12 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ plazoReglamentoArt12.valor)

def asignacionTransitoriaSucresDTU : Nat := 30000000

def asignacionTransitoriaValidaDTU (montoSucres : Nat) (pge1990Aprobado : Bool) : Bool :=
  pge1990Aprobado || decide (montoSucres == asignacionTransitoriaSucresDTU)

def leyVigenteYPrevalenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaActual

-- ============================================================================
-- 4. Clasificación exhaustiva 14/14
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación de la Casa de Montalvo en Ambato como entidad pública con autonomía administrativa y financiera."
    , funcionesAsociadas := ["estatutoJuridicoCasaMontalvoArt1"] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Finalidad declarativa: promover el estudio y difusión permanente del pensamiento de Juan Montalvo."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Estructura orgánica: Junta Directiva, Consejo Directivo y Dirección General."
    , funcionesAsociadas := ["esOrganoDireccionArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Integración de la Junta Directiva con siete miembros, presidida por el Alcalde de Ambato."
    , funcionesAsociadas := ["presideJuntaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Elección de Vicepresidente y secretaría con voz informativa del Director General."
    , funcionesAsociadas := ["secretarioConVozInformativaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de la Junta Directiva y designación de Directores por un período de cuatro años."
    , funcionesAsociadas := ["designacionDirectoresEnPeriodoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Representación legal ejercida por el Director General o su subrogante."
    , funcionesAsociadas := ["esRepresentanteLegalArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Integración del patrimonio y deducibilidad tributaria de aportes y donaciones."
    , funcionesAsociadas := ["aporteDeducibleImpuestoRentaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Destinación exclusiva del patrimonio institucional a los fines previstos en la Ley."
    , funcionesAsociadas := ["usoPatrimonioPermitidoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Transferencia de bienes municipales exonerada de impuestos, salvo derechos notariales y de registro."
    , funcionesAsociadas := ["exoneracionTransferenciaMunicipioArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_derrotable
    , resumen := "Exoneración fiscal, municipal y arancelaria de contratos e importaciones, salvo tasas y derechos registrales."
    , funcionesAsociadas := ["exoneracionOperacionesArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días desde la promulgación para expedir el Reglamento."
    , funcionesAsociadas := ["reglamentoEnPlazoArt12"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Asignación transitoria de 30 millones de sucres para 1989 hasta inclusión en PGE 1990."
    , funcionesAsociadas := ["asignacionTransitoriaValidaDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde la publicación en el Registro Oficial y prevalencia sobre normas opuestas."
    , funcionesAsociadas := ["leyVigenteYPrevalenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_derechos_notariales_no_exonerados_art10_art11 :
    ∀ (m f : Bool),
      exoneracionTransferenciaMunicipioArt10 m true = false ∧
      exoneracionOperacionesArt11 f .derechoNotarialORegistro = false ∧
      exoneracionOperacionesArt11 f .tasaPortuariaOServicio = false := by
  intro m f
  cases m <;> cases f <;> simp [exoneracionTransferenciaMunicipioArt10, exoneracionOperacionesArt11]

theorem thm_reglamento_fuera_90_dias_art12 :
    ∀ (d : Dias), d.valor > 90 → reglamentoEnPlazoArt12 d = false := by
  intro d hd
  unfold reglamentoEnPlazoArt12 plazoReglamentoArt12
  simp only [decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    estatutoJuridicoCasaMontalvoArt1 true true true = true ∧
    esOrganoDireccionArt3 .juntaDirectiva = true ∧
    presideJuntaArt4 .alcaldeAmbato = true ∧
    presideJuntaArt4 .rectorUta = false ∧
    secretarioConVozInformativaArt5 true = true ∧
    designacionDirectoresEnPeriodoArt6 true ⟨3⟩ = true ∧
    designacionDirectoresEnPeriodoArt6 true ⟨4⟩ = true ∧
    designacionDirectoresEnPeriodoArt6 true ⟨5⟩ = false ∧
    esRepresentanteLegalArt7 false true = true ∧
    aporteDeducibleImpuestoRentaArt8 true = true ∧
    usoPatrimonioPermitidoArt9 true = true ∧
    exoneracionTransferenciaMunicipioArt10 true false = true ∧
    exoneracionTransferenciaMunicipioArt10 true true = false ∧
    exoneracionOperacionesArt11 true .arancelAduanero = true ∧
    exoneracionOperacionesArt11 true .tasaPortuariaOServicio = false ∧
    reglamentoEnPlazoArt12 ⟨89⟩ = true ∧
    reglamentoEnPlazoArt12 ⟨90⟩ = true ∧
    reglamentoEnPlazoArt12 ⟨91⟩ = false ∧
    asignacionTransitoriaValidaDTU 29999999 false = false ∧
    asignacionTransitoriaValidaDTU 30000000 false = true ∧
    asignacionTransitoriaValidaDTU 30000001 false = false ∧
    leyVigenteYPrevalenteDesdeRO true ⟨1989, 3, 21⟩ ⟨1989, 3, 21⟩ = true ∧
    leyVigenteYPrevalenteDesdeRO true ⟨1989, 3, 20⟩ ⟨1989, 3, 21⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionCasaDeMontalvo
