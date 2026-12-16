import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_DerechosConsulares

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley de Derechos Consulares**
(Codificación R.O. No. 138, 4 de noviembre de 2005; vigencia original 20-06-1976; 14/14 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 3 fija derechos en dólares de EE. UU., permitiendo otra moneda solo con autorización expresa
    y tipo de cambio de Cancillería, y prohíbe absolutamente a los cónsules imprimir especies valoradas.
  - Art. 6 fija plazo de los `8` primeros días hábiles subsiguientes al mes para remitir cuentas consulares
    y valores recaudados.
  - Art. 9 exige legalización consular de documentos de navegación de naves con destino al Ecuador,
    exceptuando los manifiestos de carga internacional.
  - Art. 10 fija despacho inmediato y, en casos excepcionales, máximo `2` días hábiles desde presentación.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_DerechosConsulares

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (14/14 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-derechos-consulares"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 14
  , fechaVigenciaDesde := 20051104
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

inductive MonedaCobroArt3 where
  | dolaresUsd
  | otraMonedaConAutorizacionYTipoCambioCancilleria
  | otraMonedaSinAutorizacion
  deriving DecidableEq, Repr, BEq

inductive DocumentoMaritimoArt9 where
  | documentosNavegacionNave
  | manifiestoCargaInternacional
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def cobroDerechoAutorizadoArt1 (enArancelConsularOEnLeyEspecial : Bool) : Bool :=
  enArancelConsularOEnLeyEspecial

def procedeLegalizacionGratuitaArt2 (casoPrevistoEnReglamento : Bool) : Bool :=
  casoPrevistoEnReglamento

def monedaCobroValidaArt3 (m : MonedaCobroArt3) : Bool :=
  match m with
  | .dolaresUsd => true
  | .otraMonedaConAutorizacionYTipoCambioCancilleria => true
  | .otraMonedaSinAutorizacion => false

def impresionEspeciesPorConsulPermitidaArt3 (_emergenciaLocal : Bool) : Bool :=
  false

def depositoDiarioEnReglaArt4 (depositadoElMismoDiaEnCuentaEspecial : Bool) : Bool :=
  depositadoElMismoDiaEnCuentaEspecial

def contabilidadConsularValidaArt5 (conformeReglamentoCancilleriaConInformeCGE : Bool) : Bool :=
  conformeReglamentoCancilleriaConInformeCGE

def diasMaxEnvioCuentasHabilesArt6 : Dias := ⟨8⟩

def envioCuentasEnPlazoArt6 (diasHabilesMesSiguiente : Dias) (esFondoAutogestion : Bool) : Bool :=
  esFondoAutogestion && decide (diasHabilesMesSiguiente.valor ≤ diasMaxEnvioCuentasHabilesArt6.valor)

def totalActuacionFueraResidenciaArt7
    (derechoArancelario gastosViaje gastosPermanencia : CentavosUSD) : CentavosUSD :=
  ⟨derechoArancelario.valor + gastosViaje.valor + gastosPermanencia.valor⟩

def asignacionConsulAdHonoremValidaArt8
    (percibeSueldoFijo justificacionOficina aprobadaMef : Bool) : Bool :=
  !percibeSueldoFijo && (!justificacionOficina || aprobadaMef)

def requiereVisacionConsularArt9 (doc : DocumentoMaritimoArt9) : Bool :=
  match doc with
  | .documentosNavegacionNave => true
  | .manifiestoCargaInternacional => false

def diasMaxDespachoExcepcionalHabilesArt10 : Dias := ⟨2⟩

def despachoConsularEnPlazoArt10 (esInmediato esCasoExcepcional : Bool) (diasHabiles : Dias) : Bool :=
  if esInmediato then true
  else esCasoExcepcional && decide (diasHabiles.valor ≤ diasMaxDespachoExcepcionalHabilesArt10.valor)

def reformaArancelValidaArt11 (acuerdoMinisterialCancilleria informeFavorableMef : Bool) : Bool :=
  acuerdoMinisterialCancilleria && informeFavorableMef

def procedeSancionConsularArt12 (incumpleLey : Bool) : Bool :=
  incumpleLey

def fechaVigenciaOriginal1976 : FechaCalendario := ⟨1976, 6, 20⟩

def leyVigenteDesde1976DFU (fechaActual : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaOriginal1976 fechaActual

-- ============================================================================
-- 4. Clasificación exhaustiva 14/14
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Taxatividad de derechos consulares según el Arancel Consular y Diplomático y leyes especiales."
    , funcionesAsociadas := ["cobroDerechoAutorizadoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Legalización gratuita limitada exclusivamente a los casos determinados en el Reglamento."
    , funcionesAsociadas := ["procedeLegalizacionGratuitaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_derrotable
    , resumen := "Fijación en USD salvo autorización expresa de Cancillería; prohibición absoluta de imprimir especies valoradas."
    , funcionesAsociadas := ["monedaCobroValidaArt3", "impresionEspeciesPorConsulPermitidaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Obligación de depósito diario de lo recaudado en cuenta especial del consulado."
    , funcionesAsociadas := ["depositoDiarioEnReglaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Contabilidad consular regida por Reglamento de Cancillería previo informe favorable de Contraloría."
    , funcionesAsociadas := ["contabilidadConsularValidaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Remisión de cuentas y valores dentro de los 8 primeros días hábiles del mes siguiente y naturaleza de autogestión."
    , funcionesAsociadas := ["envioCuentasEnPlazoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Abono por el interesado de gastos de viaje y permanencia en actuaciones fuera de la residencia consular."
    , funcionesAsociadas := ["totalActuacionFueraResidenciaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de sueldo fijo a cónsules ad-honórem; asignación justificada para oficina solo con aprobación del MEF."
    , funcionesAsociadas := ["asignacionConsulAdHonoremValidaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_derrotable
    , resumen := "Exigencia de legalización consular a documentos de navegación, exceptuando manifiestos de carga internacional."
    , funcionesAsociadas := ["requiereVisacionConsularArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Despacho consular inmediato y, en casos excepcionales, en máximo 2 días hábiles desde la presentación."
    , funcionesAsociadas := ["despachoConsularEnPlazoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Expedición y reforma del Arancel Consular por Cancillería previo informe favorable del MEF."
    , funcionesAsociadas := ["reformaArancelValidaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Sanción disciplinaria conforme Ley Orgánica del Servicio Exterior sin perjuicio de acción penal."
    , funcionesAsociadas := ["procedeSancionConsularArt12"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .no_operativa
    , resumen := "Derogatoria expresa del D.S. No. 607 de 1965 y sus reformas y cláusula de prevalencia."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde el 20 de junio de 1976 y de las reformas desde sus publicaciones en Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesde1976DFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_impresion_especies_nunca_permitida_art3 :
    ∀ (e : Bool), impresionEspeciesPorConsulPermitidaArt3 e = false := by
  intro e
  rfl

theorem thm_manifiesto_carga_exento_visacion_art9 :
    requiereVisacionConsularArt9 .manifiestoCargaInternacional = false := by
  rfl

theorem thm_despacho_no_inmediato_mayor_2_dias_fuera_plazo_art10 :
    ∀ (ex : Bool) (d : Dias),
      d.valor > 2 → despachoConsularEnPlazoArt10 false ex d = false := by
  intro ex d hd
  unfold despachoConsularEnPlazoArt10 diasMaxDespachoExcepcionalHabilesArt10
  dsimp only
  have hFalse : decide (d.valor ≤ 2) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hFalse]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    cobroDerechoAutorizadoArt1 true = true ∧
    procedeLegalizacionGratuitaArt2 true = true ∧
    procedeLegalizacionGratuitaArt2 false = false ∧
    monedaCobroValidaArt3 .dolaresUsd = true ∧
    monedaCobroValidaArt3 .otraMonedaConAutorizacionYTipoCambioCancilleria = true ∧
    monedaCobroValidaArt3 .otraMonedaSinAutorizacion = false ∧
    impresionEspeciesPorConsulPermitidaArt3 false = false ∧
    depositoDiarioEnReglaArt4 true = true ∧
    contabilidadConsularValidaArt5 true = true ∧
    envioCuentasEnPlazoArt6 ⟨7⟩ true = true ∧
    envioCuentasEnPlazoArt6 ⟨8⟩ true = true ∧
    envioCuentasEnPlazoArt6 ⟨9⟩ true = false ∧
    totalActuacionFueraResidenciaArt7 ⟨5000⟩ ⟨3000⟩ ⟨2000⟩ = ⟨10000⟩ ∧
    asignacionConsulAdHonoremValidaArt8 false false false = true ∧
    asignacionConsulAdHonoremValidaArt8 true false false = false ∧
    asignacionConsulAdHonoremValidaArt8 false true false = false ∧
    asignacionConsulAdHonoremValidaArt8 false true true = true ∧
    requiereVisacionConsularArt9 .documentosNavegacionNave = true ∧
    requiereVisacionConsularArt9 .manifiestoCargaInternacional = false ∧
    despachoConsularEnPlazoArt10 true false ⟨0⟩ = true ∧
    despachoConsularEnPlazoArt10 false true ⟨1⟩ = true ∧
    despachoConsularEnPlazoArt10 false true ⟨2⟩ = true ∧
    despachoConsularEnPlazoArt10 false true ⟨3⟩ = false ∧
    reformaArancelValidaArt11 true true = true ∧
    procedeSancionConsularArt12 true = true ∧
    leyVigenteDesde1976DFU ⟨1976, 6, 20⟩ = true ∧
    leyVigenteDesde1976DFU ⟨1976, 6, 19⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_DerechosConsulares
