import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ElUsoYProteccionDelEmblemaDeLaCruzRojaYDeLa

Formalización pura en Lean 4.36.0 (sin Mathlib, sin postulados externos, sin evaluación nativa externa)
de la **Ley sobre el Uso y Protección del Emblema de la Cruz Roja y de la Media Luna Roja**
(R.O. 166, 10-09-2007; 14/14 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 2: distinción entre uso protector (solo en conflicto armado, mayores dimensiones posibles)
    y uso indicativo (dimensiones pequeñas con leyenda del componente).
  - Arts. 3–8: reglas de uso por FF.AA., personal/unidades civiles (con reconocimiento MSP y
    autorización CRE), Cruz Roja Ecuatoriana, CICR/Federación y sociedades extranjeras.
  - Art. 9: prohibición absoluta de registro marcario, societario o comercial de emblemas y
    denominaciones "cruz roja" y "media luna roja".
  - Art. 12: plazo máximo de `90` días para expedición del Reglamento mediante Decreto Ejecutivo.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ElUsoYProteccionDelEmblemaDeLaCruzRojaYDeLa

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (14/14 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-sobre-el-uso-y-proteccion-del-emblema-de-la-cruz-roja-y-de-la"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 14
  , fechaVigenciaDesde := 20070910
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
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TituloUsoEmblemaArt2 where
  | protector
  | indicativo
  deriving DecidableEq, Repr, BEq

inductive ContextoTemporalEmblemaArt2 where
  | tiempoPaz
  | conflictoArmado
  deriving DecidableEq, Repr, BEq

inductive TipoRegistroProhibidoArt9 where
  | asociacion
  | razonComercial
  | marcaFabricaOComercio
  | patenteOLemaComercial
  | dibujoOModeloIndustrial
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def cumpleFormatoTituloUsoArt2 (titulo : TituloUsoEmblemaArt2)
    (ctx : ContextoTemporalEmblemaArt2) (dimensionesGrandes llevaLeyendaComponente : Bool) : Bool :=
  match titulo with
  | .protector => ctx == .conflictoArmado && dimensionesGrandes && !llevaLeyendaComponente
  | .indicativo => !dimensionesGrandes && llevaLeyendaComponente

def usoServicioSaludFFAAPermitidoArt3 (_ctx : ContextoTemporalEmblemaArt2)
    (brazaleteYTarjetaMinDefensa indicaNombreRama : Bool) : Bool :=
  brazaleteYTarjetaMinDefensa && indicaNombreRama

def usoCivilAutorizadoConflictoArt4 (ctx : ContextoTemporalEmblemaArt2)
    (reconocidoMSP autorizadoCruzRojaEc destinoExclusivoHeridos : Bool) : Bool :=
  ctx == .conflictoArmado && reconocidoMSP && autorizadoCruzRojaEc && destinoExclusivoHeridos

def colaboracionHumanitariaFuerzaPublicaArt5
    (disponibilidadRecursos accionExclusivaHumanitaria respetaPrincipios : Bool) : Bool :=
  disponibilidadRecursos && accionExclusivaHumanitaria && respetaPrincipios

def usoIndicativoCruzRojaEcValidoArt6
    (dimensionesPequenas conformeReglamentosInternosEInternacionales : Bool) : Bool :=
  dimensionesPequenas && conformeReglamentosInternosEInternacionales

def usoCICRoFederacionPermitidoArt7 (_ctx : ContextoTemporalEmblemaArt2) : Bool :=
  true

def sociedadExtranjeraAutorizadaArt8 (autorizacionCruzRojaEc cumpleLey : Bool) : Bool :=
  autorizacionCruzRojaEc && cumpleLey

def registroMarcarioPermitidoArt9 (_t : TipoRegistroProhibidoArt9) (usaEmblemaODenominacion : Bool) : Bool :=
  !usaEmblemaODenominacion

def procedenAccionesPorUsoIndebidoArt10 (usoIndebidoOImitacionConfusa esDelitoTipificado : Bool) : Bool :=
  usoIndebidoOImitacionConfusa || esDelitoTipificado

def derogaDecreto1923Art11 (seOponeALaLey : Bool) : Bool :=
  seOponeALaLey

def plazoReglamentoDiasArt12 : Dias := ⟨90⟩

def reglamentoEnPlazoArt12 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoDiasArt12.valor)

def difusionYCurriculoObligatorioArt13 (incluyeEnProgramasMineduc : Bool) : Bool :=
  incluyeEnProgramasMineduc

def leyVigenteDesdeROArt14 (publicadaEnRO : Bool) (fechaActual fechaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacion.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 14/14
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo de protección de emblemas y denominaciones de Cruz Roja y Media Luna Roja conforme a los Convenios de Ginebra."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Definición operativa del uso a título protector (conflicto armado, máxima dimensión, sin leyenda) e indicativo (pequeño, con leyenda)."
    , funcionesAsociadas := ["cumpleFormatoTituloUsoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Uso del emblema por el servicio de salud y personal religioso de FF.AA. en tiempo de paz y conflicto armado."
    , funcionesAsociadas := ["usoServicioSaludFFAAPermitidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Identificación protectora de personal y unidades civiles en conflicto armado bajo reconocimiento MSP y autorización de Cruz Roja Ecuatoriana."
    , funcionesAsociadas := ["usoCivilAutorizadoConflictoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Uso protector por Cruz Roja Ecuatoriana y colaboración humanitaria con Fuerza Pública sujeta a disponibilidad y principios."
    , funcionesAsociadas := ["colaboracionHumanitariaFuerzaPublicaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Facultad de Cruz Roja Ecuatoriana para usar el emblema a título indicativo conforme reglamentos nacionales e internacionales."
    , funcionesAsociadas := ["usoIndicativoCruzRojaEcValidoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Autorización irrestricta en todo tiempo y circunstancia para el CICR y la Federación Internacional."
    , funcionesAsociadas := ["usoCICRoFederacionPermitidoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Condiciones de uso por Sociedades extranjeras en Ecuador previa autorización de Cruz Roja Ecuatoriana."
    , funcionesAsociadas := ["sociedadExtranjeraAutorizadaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Control estatal (MSP, MinDefensa, IEPI) y prohibición absoluta de registro comercial, marcario o societario."
    , funcionesAsociadas := ["registroMarcarioPermitidoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Acciones administrativas, civiles y penales frente a uso indebido o imitación que preste a confusión."
    , funcionesAsociadas := ["procedenAccionesPorUsoIndebidoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Derogación expresa del Decreto Legislativo de 1923 (R.O. 893) y demás cuerpos opuestos."
    , funcionesAsociadas := ["derogaDecreto1923Art11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Término máximo de 90 días para que el Presidente de la República expida el Reglamento."
    , funcionesAsociadas := ["reglamentoEnPlazoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Difusión amplia e inclusión obligatoria en planes y programas de estudio del Ministerio de Educación."
    , funcionesAsociadas := ["difusionYCurriculoObligatorioArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeROArt14"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_titulo_protector_imposible_en_paz_art2 :
    ∀ (g l : Bool),
      cumpleFormatoTituloUsoArt2 .protector .tiempoPaz g l = false := by
  intro g l
  rfl

theorem thm_registro_marcario_con_emblema_prohibido_art9 :
    ∀ (t : TipoRegistroProhibidoArt9),
      registroMarcarioPermitidoArt9 t true = false := by
  intro t
  rfl

theorem thm_cicr_siempre_habilitado_art7 :
    ∀ (ctx : ContextoTemporalEmblemaArt2),
      usoCICRoFederacionPermitidoArt7 ctx = true := by
  intro ctx
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    cumpleFormatoTituloUsoArt2 .protector .conflictoArmado true false = true ∧
    cumpleFormatoTituloUsoArt2 .indicativo .tiempoPaz false true = true ∧
    usoServicioSaludFFAAPermitidoArt3 .tiempoPaz true true = true ∧
    usoCivilAutorizadoConflictoArt4 .conflictoArmado true true true = true ∧
    usoCivilAutorizadoConflictoArt4 .tiempoPaz true true true = false ∧
    colaboracionHumanitariaFuerzaPublicaArt5 true true true = true ∧
    usoIndicativoCruzRojaEcValidoArt6 true true = true ∧
    usoCICRoFederacionPermitidoArt7 .conflictoArmado = true ∧
    sociedadExtranjeraAutorizadaArt8 true true = true ∧
    registroMarcarioPermitidoArt9 .marcaFabricaOComercio false = true ∧
    registroMarcarioPermitidoArt9 .marcaFabricaOComercio true = false ∧
    procedenAccionesPorUsoIndebidoArt10 true false = true ∧
    derogaDecreto1923Art11 true = true ∧
    -- Art. 12: 90 días (89 / 90 / 91)
    reglamentoEnPlazoArt12 ⟨89⟩ = true ∧
    reglamentoEnPlazoArt12 ⟨90⟩ = true ∧
    reglamentoEnPlazoArt12 ⟨91⟩ = false ∧
    difusionYCurriculoObligatorioArt13 true = true ∧
    leyVigenteDesdeROArt14 true ⟨10⟩ ⟨10⟩ = true ∧
    leyVigenteDesdeROArt14 true ⟨9⟩ ⟨10⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ElUsoYProteccionDelEmblemaDeLaCruzRojaYDeLa
