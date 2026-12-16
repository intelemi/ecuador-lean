import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_Libro

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley del Libro**
(R.O. 277, 24-05-2006; 25/25 unidades).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Arts. 3 a 8 tienen `estado = "derogado"` en el corpus oficial, por lo que se clasifican como `.no_operativa` con `funcionesAsociadas := []`.
  - Art. 17: precio uniforme de venta al consumidor impreso/etiquetado en contraportada, independiente del punto de venta, salvo ofertas/promociones con precio final inferior al precio impreso.
  - Art. 18: colecciones admiten precio fijo distinto entre unidad individual y conjunto, sin exigir igualdad con la suma de títulos.
  - Art. 19: libro con complementos constituye una unidad comercial única, impidiendo su venta por separado.
  - Art. 20: siete categorías exceptuadas del precio único (edición limitada numerada, libros artísticos/artesanales, antiguos/colección, usados, fuera de catálogo, saldo importado saldado en origen, preventa para costear edición).
  - DG1: requisitos editoriales mínimos en todo libro editado en Ecuador; omisión genera presunción legal de clandestinidad.
  - DG3: entrega obligatoria de `3` ejemplares de cada libro impreso a las instituciones públicas reglamentarias.
  - DFU: derogatoria de la Ley de Fomento al Libro de 1987 excepto sus Arts. `6, 7, 8, 9, 10, 11, 12, 15, 17, 19` en lo que no se opongan.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_Libro

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (25/25 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-del-libro"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 25
  , fechaVigenciaDesde := 20060524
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
  , "art-18"
  , "art-19"
  , "art-20"
  , "art-21"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ExcepcionPrecioLibreArt20 where
  | libroOrdinario
  | edicionLimitadaNumerada
  | libroArtisticoOArtesanal
  | libroAntiguoOColeccion
  | libroUsado
  | fueraDeCatalogoEditor
  | importadoASaldoEnOrigen
  | preventaCosteoEdicion
  deriving DecidableEq, Repr, BEq

structure PieDeImprentaDG1 where
  nombreAutor : Bool
  lugarYFechaImpresion : Bool
  numeroEdicion : Bool
  nombreDomicilioEditorEImpresor : Bool
  codigoBarrasISBN : Bool
  tituloOriginal : Bool
  anioYRegistroDerechosAutor : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt10EspaciosMedios : FormalisationBoundary :=
  { unidadId := "art-10"
  , conceptoIndeterminado := "Espacios necesarios y libros impresos que por su valor cultural enriquezcan la cultura nacional"
  , motivoAbstencion :=
      "La determinación del valor cultural y la asignación concreta de espacios comunicacionales dependen de convenios suscritos con la Comisión Nacional del Libro."
  , autoridadInterprete := "Comisión Nacional del Libro y medios de comunicación convenientes"
  }

-- ============================================================================
-- 4. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1, 2, 9..16
def amparadoPorLeyLibroArt1 (esLibroOMaterialDidacticoConjunto : Bool) : Bool :=
  esLibroOMaterialDidacticoConjunto

def cumpleObjetivoCulturalArt2 (respetaPropiedadIntelectual : Bool) : Bool :=
  respetaPropiedadIntelectual

def fomentoLecturaEducacionArt9 (utilizaMediosYMaterialesAccesibles : Bool) : Bool :=
  utilizaMediosYMaterialesAccesibles

def difusionMediosValidaArt10 (convenioComisionLibro : Bool) : Bool :=
  convenioComisionLibro

def calificaBeneficiosLeyLibroArt11
    (objetoPrincipalEditorialOLibreria certificacionComisionLibro : Bool) : Bool :=
  objetoPrincipalEditorialOLibreria && certificacionComisionLibro

def accesoCreditoPreferenteArt12 (inversionEnLibreriaOEditorial : Bool) : Bool :=
  inversionEnLibreriaOEditorial

def agrupaGremioCamaraLibroArt13 (esLibreroDistribuidorOEditor : Bool) : Bool :=
  esLibreroDistribuidorOEditor

def rolAsesorCamaraLibroArt14 (asesoraConsejoNacionalLibro : Bool) : Bool :=
  asesoraConsejoNacionalLibro

def auspicioFeriaInternacionalArt15 (organizadaPorCamaraLibro : Bool) : Bool :=
  organizadaPorCamaraLibro

def defensaContraPirateriaArt16 (combatePirateriaYReprografia : Bool) : Bool :=
  combatePirateriaYReprografia

-- Art. 17..21
def precioVentaConsumidorValidoArt17
    (etiquetadoEnContraportada : Bool) (precioImpresoCentavos precioFinalCentavos : CentavosUSD)
    (esOfertaOPromocion : Bool) : Bool :=
  etiquetadoEnContraportada &&
  (if esOfertaOPromocion then
    decide (precioFinalCentavos.valor < precioImpresoCentavos.valor)
   else
    decide (precioFinalCentavos.valor == precioImpresoCentavos.valor))

def precioColeccionValidoArt18
    (precioIndividual precioTotalColeccion : CentavosUSD) : Bool :=
  precioIndividual.valor > 0 && precioTotalColeccion.valor > 0

def ventaUnidadConComplementosValidaArt19
    (tieneComplementos vendidaComoConjunto : Bool) : Bool :=
  if tieneComplementos then vendidaComoConjunto else true

def tienePrecioComercialLibreArt20
    (e : ExcepcionPrecioLibreArt20) (saldadoEnPaisOrigen : Bool) : Bool :=
  match e with
  | .libroOrdinario => false
  | .importadoASaldoEnOrigen => saldadoEnPaisOrigen
  | _ => true

def habilitaAccionesLegalesArt21 (violacionMandatoLey : Bool) : Bool :=
  violacionMandatoLey

-- Disposiciones Generales y Final
def cumplePieDeImprentaLegalDG1 (p : PieDeImprentaDG1) (violaNormaLegal : Bool) : Bool :=
  p.nombreAutor &&
  p.lugarYFechaImpresion &&
  p.numeroEdicion &&
  p.nombreDomicilioEditorEImpresor &&
  p.codigoBarrasISBN &&
  p.tituloOriginal &&
  p.anioYRegistroDerechosAutor &&
  !violaNormaLegal

def tallerGraficoPuedeImprimirDG2
    (registroInscripcionIEPI depositoLegalIEPI codigoBarrasCamara : Bool) : Bool :=
  registroInscripcionIEPI && depositoLegalIEPI && codigoBarrasCamara

def ejemplaresDepositoObligatorioDG3 : Nat := 3

def cumpleEntregaEjemplaresDG3 (ejemplaresEntregados : Nat) : Bool :=
  decide (ejemplaresEntregados ≥ ejemplaresDepositoObligatorioDG3)

def articulosUltractivosLey1987DFU : List Nat := [6, 7, 8, 9, 10, 11, 12, 15, 17, 19]

def articuloLey1987SubsisteDFU (numArt : Nat) (seOponeALeyOPrincipiosTributarios : Bool) : Bool :=
  !seOponeALeyOPrincipiosTributarios && articulosUltractivosLey1987DFU.contains numArt

-- ============================================================================
-- 5. Clasificación exhaustiva 25/25
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Declaratoria de interés nacional y alcance al libro y sus materiales complementarios didácticos."
    , funcionesAsociadas := ["amparadoPorLeyLibroArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Objetivos de protección editorial, propiedad intelectual, patrimonio bibliográfico y bibliotecas."
    , funcionesAsociadas := ["cumpleObjetivoCulturalArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el corpus consolidado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el corpus consolidado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el corpus consolidado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-6"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el corpus consolidado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-7"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el corpus consolidado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el corpus consolidado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Recursos y acciones del Ministerio de Educación y Cultura para el fomento a la lectura."
    , funcionesAsociadas := ["fomentoLecturaEducacionArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_mixta
    , resumen := "Facilitación de espacios en medios de comunicación mediante convenios con la Comisión Nacional del Libro."
    , funcionesAsociadas := ["difusionMediosValidaArt10", "fronteraArt10EspaciosMedios"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Requisitos de objeto social principal y certificación de la Comisión Nacional del Libro para acceder a beneficios."
    , funcionesAsociadas := ["calificaBeneficiosLeyLibroArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Apertura de líneas de crédito preferentes para inversión en librerías y editoriales."
    , funcionesAsociadas := ["accesoCreditoPreferenteArt12"] }
  , { unidadId := "art-13"
    , categoria := .definicion
    , resumen := "Definición gremial de la Cámara Ecuatoriana del Libro."
    , funcionesAsociadas := ["agrupaGremioCamaraLibroArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Carácter de organismo asesor principal del Consejo Nacional del Libro."
    , funcionesAsociadas := ["rolAsesorCamaraLibroArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Auspicio estatal presupuestario a la Feria Internacional del Libro organizada por la Cámara."
    , funcionesAsociadas := ["auspicioFeriaInternacionalArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Regulación gremial y combate contra piratería y reprografía ilícita."
    , funcionesAsociadas := ["defensaContraPirateriaArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_derrotable
    , resumen := "Régimen de precio uniforme etiquetado en contraportada, derrotado solo por ofertas/promociones con precio inferior."
    , funcionesAsociadas := ["precioVentaConsumidorValidoArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Libertad de fijación diferenciada entre precio individual y total en colecciones."
    , funcionesAsociadas := ["precioColeccionValidoArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Unidad comercial inseparable entre libro y complementos; prohibición de venta por separado."
    , funcionesAsociadas := ["ventaUnidadConComplementosValidaArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_derrotable
    , resumen := "Siete categorías exceptuadas del precio fijo con valor comercial libre."
    , funcionesAsociadas := ["tienePrecioComercialLibreArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Habilitación de acciones constitucionales, civiles, administrativas, penales y de propiedad intelectual."
    , funcionesAsociadas := ["habilitaAccionesLegalesArt21"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Menciones editoriales obligatorias (ISBN, autor, editor, registro) cuya omisión presume libro clandestino."
    , funcionesAsociadas := ["cumplePieDeImprentaLegalDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Obligación previa de talleres gráficos de exigir depósito legal IEPI y código de barras de la Cámara."
    , funcionesAsociadas := ["tallerGraficoPuedeImprimirDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Obligación del editor de entregar 3 ejemplares de cada libro impreso."
    , funcionesAsociadas := ["cumpleEntregaEjemplaresDG3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_derrotable
    , resumen := "Derogatoria de la Ley de Fomento al Libro de 1987, salvo Arts. 6-12, 15, 17 y 19 en lo no opuesto."
    , funcionesAsociadas := ["articuloLey1987SubsisteDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_oferta_no_puede_superar_precio_impreso_art17 :
    ∀ (pImp pFin : CentavosUSD),
      pFin.valor ≥ pImp.valor →
      precioVentaConsumidorValidoArt17 true pImp pFin true = false := by
  intro pImp pFin hge
  unfold precioVentaConsumidorValidoArt17
  have h : ¬ (pFin.valor < pImp.valor) := by omega
  simp [h]

theorem thm_complementos_prohiben_venta_separada_art19 :
    ventaUnidadConComplementosValidaArt19 true false = false := by
  rfl

theorem thm_menos_de_3_ejemplares_incumple_dg3 :
    ∀ (n : Nat),
      n < 3 →
      cumpleEntregaEjemplaresDG3 n = false := by
  intro n hn
  unfold cumpleEntregaEjemplaresDG3 ejemplaresDepositoObligatorioDG3
  have h : ¬ (n ≥ 3) := by omega
  simp [h]

theorem thm_saldo_importado_sin_saldo_origen_no_libre_art20 :
    tienePrecioComercialLibreArt20 .importadoASaldoEnOrigen false = false := by
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    amparadoPorLeyLibroArt1 true = true ∧
    cumpleObjetivoCulturalArt2 true = true ∧
    fomentoLecturaEducacionArt9 true = true ∧
    difusionMediosValidaArt10 true = true ∧
    calificaBeneficiosLeyLibroArt11 true true = true ∧
    accesoCreditoPreferenteArt12 true = true ∧
    agrupaGremioCamaraLibroArt13 true = true ∧
    rolAsesorCamaraLibroArt14 true = true ∧
    auspicioFeriaInternacionalArt15 true = true ∧
    defensaContraPirateriaArt16 true = true ∧
    -- Art. 17..21
    precioVentaConsumidorValidoArt17 true ⟨1000⟩ ⟨1000⟩ false = true ∧
    precioVentaConsumidorValidoArt17 true ⟨1000⟩ ⟨999⟩ true = true ∧
    precioVentaConsumidorValidoArt17 true ⟨1000⟩ ⟨1000⟩ true = false ∧
    precioColeccionValidoArt18 ⟨500⟩ ⟨2000⟩ = true ∧
    ventaUnidadConComplementosValidaArt19 true true = true ∧
    tienePrecioComercialLibreArt20 .libroOrdinario true = false ∧
    tienePrecioComercialLibreArt20 .edicionLimitadaNumerada false = true ∧
    tienePrecioComercialLibreArt20 .importadoASaldoEnOrigen true = true ∧
    habilitaAccionesLegalesArt21 true = true ∧
    -- Disposiciones: DG1, DG2, DG3 (2/3/4 ejemplares), DFU (cada artículo de la lista [6,7,8,9,10,11,12,15,17,19] con x-1, x, x+1)
    cumplePieDeImprentaLegalDG1 ⟨true, true, true, true, true, true, true⟩ false = true ∧
    tallerGraficoPuedeImprimirDG2 true true true = true ∧
    cumpleEntregaEjemplaresDG3 2 = false ∧
    cumpleEntregaEjemplaresDG3 3 = true ∧
    cumpleEntregaEjemplaresDG3 4 = true ∧
    articuloLey1987SubsisteDFU 5 false = false ∧
    articuloLey1987SubsisteDFU 6 false = true ∧
    articuloLey1987SubsisteDFU 7 false = true ∧
    articuloLey1987SubsisteDFU 8 false = true ∧
    articuloLey1987SubsisteDFU 9 false = true ∧
    articuloLey1987SubsisteDFU 10 false = true ∧
    articuloLey1987SubsisteDFU 11 false = true ∧
    articuloLey1987SubsisteDFU 12 false = true ∧
    articuloLey1987SubsisteDFU 13 false = false ∧
    articuloLey1987SubsisteDFU 14 false = false ∧
    articuloLey1987SubsisteDFU 15 false = true ∧
    articuloLey1987SubsisteDFU 16 false = false ∧
    articuloLey1987SubsisteDFU 17 false = true ∧
    articuloLey1987SubsisteDFU 18 false = false ∧
    articuloLey1987SubsisteDFU 19 false = true ∧
    articuloLey1987SubsisteDFU 20 false = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_Libro
