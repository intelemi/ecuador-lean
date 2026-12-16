import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CondonacionDelPagoDeLosInteresesNormalesYDeMoraD

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos,
sin evaluación nativa externa) de la **Ley de Condonación del Pago de los Intereses Normales y de Mora D**
(R.O. S. 323, 22-05-1998; 2/2 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 1 condona por única ocasión intereses normales y de mora de préstamos reembolsables
    otorgados a escritores, artistas, músicos, investigadores y demás intelectuales por el
    Consejo Nacional de Cultura vía FONCULTURA desde el 15 de julio de 1988 que estén en mora,
    siempre que la obra sea en beneficio social y cultural, previa calificación del Comité
    Ejecutivo, renegociación y comunicación al Banco del Estado.
  - Art. 2 delimita el beneficio a préstamos en mora hasta la fecha de promulgación de la Ley
    (22 de mayo de 1998) y designa al Consejo Nacional de Cultura como responsable del cumplimiento.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CondonacionDelPagoDeLosInteresesNormalesYDeMoraD

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (2/2 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-condonacion-del-pago-de-los-intereses-normales-y-de-mora-d"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 2
  , fechaVigenciaDesde := 19980522
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive BeneficiarioIntelectualArt1 where
  | escritor
  | artista
  | musico
  | investigador
  | otroIntelectual
  | noIntelectual
  deriving DecidableEq, Repr, BEq

inductive EntidadCulturalArt1 where
  | consejoNacionalDeCultura
  | comiteEjecutivoCNC
  | bancoDelEstado
  | otraEntidad
  deriving DecidableEq, Repr, BEq

structure SolicitudCondonacionArt1 where
  beneficiario : BeneficiarioIntelectualArt1
  prestamoReembolsableFoncultura : Bool
  fechaOtorgamiento : FechaCalendario
  enMora : Bool
  obraBeneficioSocialCultural : Bool
  calificadoPorComiteEjecutivo : Bool
  deriving DecidableEq, Repr, BEq

inductive ResultadoCondonacionArt1 where
  | condonadoYRenegociable
  | rechazadoNoElegible
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt1BeneficioSocialCultural : FormalisationBoundary :=
  { unidadId := "art-1"
  , conceptoIndeterminado :=
      "Calificación de que la obra financiada haya sido en beneficio social y cultural"
  , motivoAbstencion :=
      "La valoración sustantiva del mérito y beneficio social y cultural de la obra intelectual corresponde caso por caso al Comité Ejecutivo del Consejo Nacional de Cultura."
  , autoridadInterprete :=
      "Comité Ejecutivo del Consejo Nacional de Cultura"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

def fechaInicioPrestamosElegiblesArt1 : FechaCalendario := ⟨1988, 7, 15⟩
def fechaPromulgacionLeyArt2 : FechaCalendario := ⟨1998, 5, 22⟩

def esBeneficiarioIntelectualArt1 (b : BeneficiarioIntelectualArt1) : Bool :=
  match b with
  | .noIntelectual => false
  | _ => true

def evaluarCondonacionPrestamoArt1 (s : SolicitudCondonacionArt1) : ResultadoCondonacionArt1 :=
  if esBeneficiarioIntelectualArt1 s.beneficiario &&
     s.prestamoReembolsableFoncultura &&
     fechaLe fechaInicioPrestamosElegiblesArt1 s.fechaOtorgamiento &&
     s.enMora &&
     s.obraBeneficioSocialCultural &&
     s.calificadoPorComiteEjecutivo
  then .condonadoYRenegociable
  else .rechazadoNoElegible

def renegociarYComunicarBancoEstadoArt1
    (s : SolicitudCondonacionArt1)
    (entidadRenegociadora entidadNotificada : EntidadCulturalArt1) : Bool :=
  decide (evaluarCondonacionPrestamoArt1 s = .condonadoYRenegociable) &&
  decide (entidadRenegociadora = .consejoNacionalDeCultura) &&
  decide (entidadNotificada = .bancoDelEstado)

def moraEnVentanaPromulgacionArt2
    (fechaOtorgamiento fechaMora : FechaCalendario) : Bool :=
  fechaLe fechaInicioPrestamosElegiblesArt1 fechaOtorgamiento &&
  fechaLe fechaMora fechaPromulgacionLeyArt2

def esResponsableCumplimientoArt2 (e : EntidadCulturalArt1) : Bool :=
  decide (e = .consejoNacionalDeCultura)

-- ============================================================================
-- 5. Clasificación 100 % del corpus oficial
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_mixta
    , resumen := "Condonación por única vez de intereses normales y de mora para préstamos reembolsables de FONCULTURA otorgados desde el 15-07-1988 a intelectuales, previa calificación del Comité Ejecutivo, renegociación por el Consejo Nacional de Cultura y comunicación al Banco del Estado."
    , funcionesAsociadas := ["evaluarCondonacionPrestamoArt1", "renegociarYComunicarBancoEstadoArt1", "fronteraArt1BeneficioSocialCultural"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Límite temporal de mora hasta la promulgación de la Ley (22-05-1998) y asignación de responsabilidad de cumplimiento al Consejo Nacional de Cultura."
    , funcionesAsociadas := ["moraEnVentanaPromulgacionArt2", "esResponsableCumplimientoArt2"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_no_intelectual_siempre_rechazado_art1 :
    ∀ (reemb enMora benef calif : Bool) (f : FechaCalendario),
      evaluarCondonacionPrestamoArt1
        ⟨.noIntelectual, reemb, f, enMora, benef, calif⟩ = .rechazadoNoElegible := by
  intro reemb enMora benef calif f
  rfl

theorem thm_sin_calificacion_comite_rechazado_art1 :
    ∀ (b : BeneficiarioIntelectualArt1) (reemb enMora benef : Bool) (f : FechaCalendario),
      evaluarCondonacionPrestamoArt1
        ⟨b, reemb, f, enMora, benef, false⟩ = .rechazadoNoElegible := by
  intro b reemb enMora benef f
  unfold evaluarCondonacionPrestamoArt1
  simp [Bool.and_false]

theorem thm_renegociacion_exige_cnc_y_banco_estado_art1 :
    ∀ (s : SolicitudCondonacionArt1) (e1 e2 : EntidadCulturalArt1),
      renegociarYComunicarBancoEstadoArt1 s e1 e2 = true →
      e1 = .consejoNacionalDeCultura ∧ e2 = .bancoDelEstado := by
  intro s e1 e2 h
  unfold renegociarYComunicarBancoEstadoArt1 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.2, h.2⟩

theorem thm_mora_posterior_promulgacion_excluida_art2 :
    ∀ (fOtorg fMora : FechaCalendario),
      fechaAEntero fMora > fechaAEntero fechaPromulgacionLeyArt2 →
      moraEnVentanaPromulgacionArt2 fOtorg fMora = false := by
  intro fOtorg fMora hgt
  unfold moraEnVentanaPromulgacionArt2 fechaLe
  have hnot : ¬ (fechaAEntero fMora ≤ fechaAEntero fechaPromulgacionLeyArt2) := by omega
  simp [hnot]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    let solBase : SolicitudCondonacionArt1 :=
      ⟨.escritor, true, ⟨1988, 7, 15⟩, true, true, true⟩
    esBeneficiarioIntelectualArt1 .artista = true ∧
    esBeneficiarioIntelectualArt1 .musico = true ∧
    esBeneficiarioIntelectualArt1 .investigador = true ∧
    esBeneficiarioIntelectualArt1 .otroIntelectual = true ∧
    esBeneficiarioIntelectualArt1 .noIntelectual = false ∧
    -- Frontera exacta fecha otorgamiento: 14-07-1988 / 15-07-1988 / 16-07-1988
    evaluarCondonacionPrestamoArt1 { solBase with fechaOtorgamiento := ⟨1988, 7, 14⟩ } = .rechazadoNoElegible ∧
    evaluarCondonacionPrestamoArt1 solBase = .condonadoYRenegociable ∧
    evaluarCondonacionPrestamoArt1 { solBase with fechaOtorgamiento := ⟨1988, 7, 16⟩ } = .condonadoYRenegociable ∧
    renegociarYComunicarBancoEstadoArt1 solBase .consejoNacionalDeCultura .bancoDelEstado = true ∧
    renegociarYComunicarBancoEstadoArt1 solBase .comiteEjecutivoCNC .bancoDelEstado = false ∧
    -- Frontera exacta fecha promulgación: 21-05-1998 / 22-05-1998 / 23-05-1998
    moraEnVentanaPromulgacionArt2 ⟨1988, 7, 15⟩ ⟨1998, 5, 21⟩ = true ∧
    moraEnVentanaPromulgacionArt2 ⟨1988, 7, 15⟩ ⟨1998, 5, 22⟩ = true ∧
    moraEnVentanaPromulgacionArt2 ⟨1988, 7, 15⟩ ⟨1998, 5, 23⟩ = false ∧
    moraEnVentanaPromulgacionArt2 ⟨1988, 7, 14⟩ ⟨1998, 5, 22⟩ = false ∧
    esResponsableCumplimientoArt2 .consejoNacionalDeCultura = true ∧
    esResponsableCumplimientoArt2 .bancoDelEstado = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CondonacionDelPagoDeLosInteresesNormalesYDeMoraD
