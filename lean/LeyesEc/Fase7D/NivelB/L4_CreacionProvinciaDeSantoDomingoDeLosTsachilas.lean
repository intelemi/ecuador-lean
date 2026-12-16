import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionProvinciaDeSantoDomingoDeLosTsachilas

Formalización pura en Lean 4.36.0 (sin Mathlib, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación de la Provincia de Santo Domingo de los Tsáchilas**
(R.O. Suplemento 205, 06-11-2007; reforma 21-06-2013; 11/11 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 1 y Art. 2: creación provincial con respeto inalterable de las circunscripciones
    territoriales ancestrales Tsáchila; capital: ciudad de Santo Domingo.
  - Art. 3 y Art. 4: límites integrados con los del cantón La Concordia (anexado por Consulta
    Popular de 5 de febrero de 2012) con `59` puntos y regla de prevalencia de linderación.
  - DG único: anexo de `3` fojas útiles sobre límites con Sigchos (Cotopaxi).
  - DT2: plazo de `90` días para convocatoria electoral por el TSE.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionProvinciaDeSantoDomingoDeLosTsachilas

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (11/11 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-de-la-provincia-de-santo-domingo-de-los-tsachilas"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 11
  , fechaVigenciaDesde := 20071106
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-general-unica"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CantonSantoDomingoArt3 where
  | santoDomingo
  | laConcordia
  | otroCanton
  deriving DecidableEq, Repr, BEq

inductive FuentePrevalenteLinderoArt4 where
  | unidadDeLinderacion
  | coordenadaGeografica
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def territorioYComunidadesRespetadasArt1
    (esTerritorioProvincial respetaCircunscripcionTsachila : Bool) : Bool :=
  esTerritorioProvincial && respetaCircunscripcionTsachila

def esCapitalProvincialArt2 (ciudadEsSantoDomingo : Bool) : Bool :=
  ciudadEsSantoDomingo

def integraLimitesProvincialesArt3 (c : CantonSantoDomingoArt3) (consultaPopular2012 : Bool) : Bool :=
  match c with
  | .santoDomingo => true
  | .laConcordia => consultaPopular2012
  | .otroCanton => false

def totalPuntosLaConcordiaArt4 : Nat := 59

def puntoLaConcordiaValidoYPrevalenciaArt4 (puntoNumero : Nat)
    (unidadEsLaCoordenada : Bool) : Option FuentePrevalenteLinderoArt4 :=
  if 1 ≤ puntoNumero && puntoNumero ≤ totalPuntosLaConcordiaArt4 then
    if unidadEsLaCoordenada then some .coordenadaGeografica else some .unidadDeLinderacion
  else none

def fojasAnexoSigchosDGU : Nat := 3

def limiteConSigchosValidoDGU (fojasAnexoOficioSC154 : Nat) : Bool :=
  decide (fojasAnexoOficioSC154 == fojasAnexoSigchosDGU)

def miembrosComisionTransicionDT1 : Nat := 4

def comisionTransicionHabilitadaDT1 (integrantes : Nat) (presideGobernador posesionadoConsejo : Bool) : Bool :=
  presideGobernador && !posesionadoConsejo && decide (integrantes == miembrosComisionTransicionDT1)

def plazoConvocatoriaEleccionesDiasDT2 : Dias := ⟨90⟩

def convocatoriaEleccionesEnPlazoDT2 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoConvocatoriaEleccionesDiasDT2.valor)

def transferenciaRecursosTrasPosesionDT3 (autoridadesPosesionadas : Bool) : Bool :=
  autoridadesPosesionadas

def traspasoBienesYContratosPichinchaDT4 (enJurisdiccionSantoDomingo cumpleContratos : Bool) : Bool :=
  enJurisdiccionSantoDomingo && cumpleContratos

def asignacionIndemnizacionesPersonalDT5 (recursosAsignadosPorMEF : Bool) : Bool :=
  recursosAsignadosPorMEF

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacion.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 11/11
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación de la provincia de Santo Domingo de los Tsáchilas e inalterabilidad de las circunscripciones ancestrales Tsáchila."
    , funcionesAsociadas := ["territorioYComunidadesRespetadasArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Designación de la ciudad de Santo Domingo como capital provincial."
    , funcionesAsociadas := ["esCapitalProvincialArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Integración de límites con el cantón Santo Domingo y el cantón La Concordia tras la Consulta Popular de 2012."
    , funcionesAsociadas := ["integraLimitesProvincialesArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Delimitación en 59 puntos del cantón La Concordia y regla de prevalencia de unidad de linderación sobre coordenadas."
    , funcionesAsociadas := ["puntoLaConcordiaValidoYPrevalenciaArt4"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_determinista
    , resumen := "Fijación de límites con el cantón Sigchos (Cotopaxi) conforme anexo de 3 fojas del oficio SC-154-FEM."
    , funcionesAsociadas := ["limiteConSigchosValidoDGU"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Comisión Interinstitucional de 4 autoridades presidida por el Gobernador durante la transición administrativa."
    , funcionesAsociadas := ["comisionTransicionHabilitadaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que el TSE convoque a elecciones de prefecto y consejeros provinciales."
    , funcionesAsociadas := ["convocatoriaEleccionesEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Transferencia proporcional de recursos (15 %, FODESEC y FONDEPRO) desde la posesión de autoridades."
    , funcionesAsociadas := ["transferenciaRecursosTrasPosesionDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Traspaso de empresas, vías, unidades educativas y contratos del Consejo Provincial de Pichincha en la jurisdicción."
    , funcionesAsociadas := ["traspasoBienesYContratosPichinchaDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Asignación económica nacional al Consejo de Pichincha para liquidaciones e indemnizaciones laborales."
    , funcionesAsociadas := ["asignacionIndemnizacionesPersonalDT5"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_otro_canton_no_integra_art3 :
    ∀ (cp : Bool), integraLimitesProvincialesArt3 .otroCanton cp = false := by
  intro cp
  rfl

theorem thm_punto_fuera_59_invalido_art4 :
    ∀ (p : Nat) (c : Bool), p > 59 → puntoLaConcordiaValidoYPrevalenciaArt4 p c = none := by
  intro p c hp
  unfold puntoLaConcordiaValidoYPrevalenciaArt4 totalPuntosLaConcordiaArt4
  have hle : ¬ (p ≤ 59) := by omega
  simp [hle]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    territorioYComunidadesRespetadasArt1 true true = true ∧
    esCapitalProvincialArt2 true = true ∧
    integraLimitesProvincialesArt3 .santoDomingo false = true ∧
    integraLimitesProvincialesArt3 .laConcordia true = true ∧
    integraLimitesProvincialesArt3 .otroCanton true = false ∧
    -- Art. 4: puntos 1..59 (0 / 1 / 58 / 59 / 60)
    puntoLaConcordiaValidoYPrevalenciaArt4 0 false = none ∧
    puntoLaConcordiaValidoYPrevalenciaArt4 1 false = some .unidadDeLinderacion ∧
    puntoLaConcordiaValidoYPrevalenciaArt4 58 true = some .coordenadaGeografica ∧
    puntoLaConcordiaValidoYPrevalenciaArt4 59 false = some .unidadDeLinderacion ∧
    puntoLaConcordiaValidoYPrevalenciaArt4 60 false = none ∧
    -- DGU: 3 fojas (2 / 3 / 4) y DT1: 4 miembros (3 / 4 / 5)
    limiteConSigchosValidoDGU 2 = false ∧
    limiteConSigchosValidoDGU 3 = true ∧
    limiteConSigchosValidoDGU 4 = false ∧
    comisionTransicionHabilitadaDT1 3 true false = false ∧
    comisionTransicionHabilitadaDT1 4 true false = true ∧
    comisionTransicionHabilitadaDT1 5 true false = false ∧
    -- DT2: 90 días (89 / 90 / 91)
    convocatoriaEleccionesEnPlazoDT2 ⟨89⟩ = true ∧
    convocatoriaEleccionesEnPlazoDT2 ⟨90⟩ = true ∧
    convocatoriaEleccionesEnPlazoDT2 ⟨91⟩ = false ∧
    transferenciaRecursosTrasPosesionDT3 true = true ∧
    traspasoBienesYContratosPichinchaDT4 true true = true ∧
    asignacionIndemnizacionesPersonalDT5 true = true ∧
    leyVigenteDesdeRO true ⟨10⟩ ⟨10⟩ = true ∧
    leyVigenteDesdeRO true ⟨9⟩ ⟨10⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionProvinciaDeSantoDomingoDeLosTsachilas
