import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_MaternidadGratuitaYAtencionALaInfancia

Formalización pura en Lean 4.36.0 (sin Mathlib, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Maternidad Gratuita y Atención a la Infancia**
(Codificación, R.O. Suplemento No. 349, 05-09-2006; reforma COMF R.O. 332-2S, 12-09-2014; 14/14 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 1: cobertura gratuita a toda mujer en embarazo, parto y post-parto y a recién nacidos
    y niños/niñas menores de `5` años (`edad.valor < 5`).
  - Art. 2: prestaciones de maternidad (esquemas básicos ETS con excepción de SIDA; cáncer
    cérvico uterino y regulación de fecundidad) y estrategia AIEPI para `< 5` años.
  - Art. 4: asignación PGE no menor a la del año inmediato anterior más incremento proyectado.
  - Art. 5: derogado por COMF (`R.O. 332-2S, 12-09-2014`), clasificado como `.no_operativa`.
  - Art. 7 lit. c): uso de Fondos Solidarios Locales de Salud exige `2` firmas registradas
    (alcalde y jefe de área de salud).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_MaternidadGratuitaYAtencionALaInfancia

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (14/14 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-maternidad-gratuita-y-atencion-a-la-infancia"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 14
  , fechaVigenciaDesde := 20060905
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
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive GrupoBeneficiarioArt1 where
  | mujerEmbarazoPartoPostParto
  | recienNacidoONino
  | otroUsuario
  deriving DecidableEq, Repr, BEq

inductive PrestacionSolicitadaArt2 where
  | controlPrenatalPartoEmergencia
  | etsEsquemaBasico
  | tratamientoSida
  | deteccionCancerCervicoRegulacionFecundidad
  | atencionRecienNacidoOAiepi
  deriving DecidableEq, Repr, BEq

inductive TipoEstablecimientoArt3 where
  | ministerioSaludPublica
  | otroSectorPublico
  | entidadSinFinesLucro
  | entidadConFinesLucro
  deriving DecidableEq, Repr, BEq

inductive OrganoGobernanzaArt7 where
  | ministerioSaludUnidadEjecutora
  | comiteApoyoSeguimiento
  | direccionProvincialSalud
  | fondoSolidarioLocalSalud
  | comiteUsuarios
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt9PriorizacionGeografica : FormalisationBoundary :=
  { unidadId := "art-9"
  , conceptoIndeterminado :=
      "Áreas geográficas con mayores tasas de mortalidad materna e infantil y más deprimidas económicamente"
  , motivoAbstencion :=
      "La jerarquización epidemiológica y socioeconómica de cantones o áreas requiere series estadísticas oficiales periódicas."
  , autoridadInterprete :=
      "Ministerio de Salud Pública y autoridad nacional de estadística"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def edadLimiteInfanciaArt1 : Anios := ⟨5⟩

def tieneDerechoAtencionGratuitaArt1 (grupo : GrupoBeneficiarioArt1) (edad : Anios) : Bool :=
  match grupo with
  | .mujerEmbarazoPartoPostParto => true
  | .recienNacidoONino => decide (edad.valor < edadLimiteInfanciaArt1.valor)
  | .otroUsuario => false

def prestacionCubiertaArt2 (grupo : GrupoBeneficiarioArt1) (edad : Anios)
    (p : PrestacionSolicitadaArt2) : Bool :=
  if !tieneDerechoAtencionGratuitaArt1 grupo edad then false
  else
    match p with
    | .controlPrenatalPartoEmergencia => grupo == .mujerEmbarazoPartoPostParto
    | .etsEsquemaBasico => grupo == .mujerEmbarazoPartoPostParto
    | .tratamientoSida => false
    | .deteccionCancerCervicoRegulacionFecundidad => grupo == .mujerEmbarazoPartoPostParto
    | .atencionRecienNacidoOAiepi => grupo == .recienNacidoONino

def establecimientoAplicaLeyArt3 (t : TipoEstablecimientoArt3)
    (acreditadoMSP convenioGestion : Bool) : Bool :=
  match t with
  | .ministerioSaludPublica => true
  | .otroSectorPublico => true
  | .entidadSinFinesLucro => acreditadoMSP && convenioGestion
  | .entidadConFinesLucro => false

def asignacionPresupuestariaValidaArt4
    (asignacionAnterior asignacionActual : CentavosUSD)
    (planificacionPresentada : Bool) : Bool :=
  planificacionPresentada && decide (asignacionAnterior.valor ≤ asignacionActual.valor)

def municipioPuedeEjecutarTransporteRuralArt6
    (coordinadoMSP cumpleNormasMSP zonaRuralDispersa : Bool) : Bool :=
  coordinadoMSP && cumpleNormasMSP && zonaRuralDispersa

def firmasRequeridasFondoLocalArt7 : Nat := 2

def retiroFondoLocalAutorizadoArt7 (firmaAlcalde firmaJefeArea : Bool)
    (cantidadFirmasRegistradas : Nat) : Bool :=
  firmaAlcalde && firmaJefeArea && decide (cantidadFirmasRegistradas ≥ firmasRequeridasFondoLocalArt7)

def rolOrganoArt7Valido (o : OrganoGobernanzaArt7) : Bool :=
  match o with
  | .ministerioSaludUnidadEjecutora => true
  | .comiteApoyoSeguimiento => true
  | .direccionProvincialSalud => true
  | .fondoSolidarioLocalSalud => true
  | .comiteUsuarios => true

def priorizaAreaVulnerableArt9 (altaMortalidadMaternoInfantil deprimidaEconomicamente : Bool) : Bool :=
  altaMortalidadMaternoInfantil || deprimidaEconomicamente

def puedeAgregarPrestacionLocalArt10
    (requeridaPorEpidemiologia tieneFuenteAdicional usaRecursosLey : Bool) : Bool :=
  requeridaPorEpidemiologia && tieneFuenteAdicional && !usaRecursosLey

def viabilizaPorMancomunidadArt11 (dificultadOperativaMunicipal integraConsorcioOMancomunidad : Bool) : Bool :=
  dificultadOperativaMunicipal && integraConsorcioOMancomunidad

def reglamentoCompetenciaEjecutivoArt12 (expedidoPorPresidente : Bool) : Bool :=
  expedidoPorPresidente

def decreto502DerogadoEnContradiccionDDU (contradiceEstaLey : Bool) : Bool :=
  contradiceEstaLey

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacion.valor ≤ fechaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 14/14
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Derecho a atención gratuita de salud para mujeres (embarazo, parto, post-parto y SSR) y recién nacidos o menores de 5 años."
    , funcionesAsociadas := ["tieneDerechoAtencionGratuitaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Cobertura financiera de prestaciones de maternidad (ETS excepto SIDA) y estrategia AIEPI infantil hasta antes de los 5 años."
    , funcionesAsociadas := ["prestacionCubiertaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Aplicación obligatoria en establecimientos del MSP, regímenes propios del sector público y entidades sin fines de lucro acreditadas con convenio."
    , funcionesAsociadas := ["establecimientoAplicaLeyArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Garantía presupuestaria estatal con cargo al PGE no menor al ejercicio anterior más incremento proyectado por cobertura."
    , funcionesAsociadas := ["asignacionPresupuestariaValidaArt4"] }
  , { unidadId := "art-5"
    , categoria := .no_operativa
    , resumen := "Artículo derogado expresamente por el Código Orgánico Monetario y Financiero (R.O. 332-2S, 12-09-2014)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Programas municipales de promoción y transporte oportuno de emergencias en zonas rurales dispersas en coordinación con el MSP."
    , funcionesAsociadas := ["municipioPuedeEjecutarTransporteRuralArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Estructura institucional (MSP, Unidad Ejecutora, Comité de Apoyo, Direcciones Provinciales, Fondos Locales con dos firmas y comités de usuarios)."
    , funcionesAsociadas := ["retiroFondoLocalAutorizadoArt7", "rolOrganoArt7Valido"] }
  , { unidadId := "art-8"
    , categoria := .no_operativa
    , resumen := "Cláusula general residual de derogación de normas opuestas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-9"
    , categoria := .regla_mixta
    , resumen := "Priorización territorial de áreas con mayores tasas de mortalidad materna e infantil y mayor depresión económica."
    , funcionesAsociadas := ["priorizaAreaVulnerableArt9", "fronteraArt9PriorizacionGeografica"] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Facultad de fondos locales de agregar prestaciones epidemiológicas solo con financiamiento adicional distinto al asignado por la ley."
    , funcionesAsociadas := ["puedeAgregarPrestacionLocalArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Viabilización mediante consorcios o mancomunidades municipales ante dificultad operativa."
    , funcionesAsociadas := ["viabilizaPorMancomunidadArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Potestad reglamentaria del Presidente de la República."
    , funcionesAsociadas := ["reglamentoCompetenciaEjecutivoArt12"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria del Decreto Ejecutivo No. 502 (R.O. 118, 28-01-1999) en lo que se contraponga a la ley."
    , funcionesAsociadas := ["decreto502DerogadoEnContradiccionDDU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la codificación, reformas y derogatorias desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_infancia_desde_5_anios_sin_cobertura_art1 :
    ∀ (e : Anios), e.valor ≥ 5 →
      tieneDerechoAtencionGratuitaArt1 .recienNacidoONino e = false := by
  intro e he
  unfold tieneDerechoAtencionGratuitaArt1 edadLimiteInfanciaArt1
  simp [he]

theorem thm_sida_excluido_art2 :
    ∀ (g : GrupoBeneficiarioArt1) (e : Anios),
      prestacionCubiertaArt2 g e .tratamientoSida = false := by
  intro g e
  unfold prestacionCubiertaArt2
  cases h : tieneDerechoAtencionGratuitaArt1 g e <;> simp

theorem thm_fondo_local_sin_dos_firmas_bloqueado_art7 :
    ∀ (a j : Bool) (n : Nat),
      n < 2 → retiroFondoLocalAutorizadoArt7 a j n = false := by
  intro a j n hn
  unfold retiroFondoLocalAutorizadoArt7 firmasRequeridasFondoLocalArt7
  have hge : ¬ (n ≥ 2) := by omega
  simp [hge]

theorem thm_prestacion_adicional_no_usa_recursos_ley_art10 :
    ∀ (epi fuente : Bool),
      puedeAgregarPrestacionLocalArt10 epi fuente true = false := by
  intro epi fuente
  unfold puedeAgregarPrestacionLocalArt10
  simp

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 1 y Art. 2: umbral 5 años (4 / 5 / 6) y exclusión SIDA
    tieneDerechoAtencionGratuitaArt1 .mujerEmbarazoPartoPostParto ⟨30⟩ = true ∧
    tieneDerechoAtencionGratuitaArt1 .recienNacidoONino ⟨4⟩ = true ∧
    tieneDerechoAtencionGratuitaArt1 .recienNacidoONino ⟨5⟩ = false ∧
    tieneDerechoAtencionGratuitaArt1 .recienNacidoONino ⟨6⟩ = false ∧
    prestacionCubiertaArt2 .mujerEmbarazoPartoPostParto ⟨25⟩ .etsEsquemaBasico = true ∧
    prestacionCubiertaArt2 .mujerEmbarazoPartoPostParto ⟨25⟩ .tratamientoSida = false ∧
    prestacionCubiertaArt2 .recienNacidoONino ⟨4⟩ .atencionRecienNacidoOAiepi = true ∧
    -- Art. 3 y Art. 4
    establecimientoAplicaLeyArt3 .ministerioSaludPublica false false = true ∧
    establecimientoAplicaLeyArt3 .entidadSinFinesLucro true true = true ∧
    establecimientoAplicaLeyArt3 .entidadSinFinesLucro true false = false ∧
    asignacionPresupuestariaValidaArt4 ⟨1000⟩ ⟨1000⟩ true = true ∧
    asignacionPresupuestariaValidaArt4 ⟨1000⟩ ⟨999⟩ true = false ∧
    -- Art. 6 y Art. 7: umbral 2 firmas (1 / 2 / 3)
    municipioPuedeEjecutarTransporteRuralArt6 true true true = true ∧
    retiroFondoLocalAutorizadoArt7 true true 1 = false ∧
    retiroFondoLocalAutorizadoArt7 true true 2 = true ∧
    retiroFondoLocalAutorizadoArt7 true true 3 = true ∧
    retiroFondoLocalAutorizadoArt7 true false 2 = false ∧
    rolOrganoArt7Valido .comiteUsuarios = true ∧
    -- Art. 9 - 12 y Disposiciones
    priorizaAreaVulnerableArt9 true false = true ∧
    puedeAgregarPrestacionLocalArt10 true true false = true ∧
    viabilizaPorMancomunidadArt11 true true = true ∧
    reglamentoCompetenciaEjecutivoArt12 true = true ∧
    decreto502DerogadoEnContradiccionDDU true = true ∧
    leyVigenteDesdeRO true ⟨10⟩ ⟨10⟩ = true ∧
    leyVigenteDesdeRO true ⟨9⟩ ⟨10⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_MaternidadGratuitaYAtencionALaInfancia
