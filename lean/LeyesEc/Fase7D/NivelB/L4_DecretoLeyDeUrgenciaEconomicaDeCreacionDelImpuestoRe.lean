import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_DecretoLeyDeUrgenciaEconomicaDeCreacionDelImpuestoRe

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos)
del **Decreto-Ley de Urgencia Económica de Creación del Impuesto Redimible a las Botellas
Plásticas No Retornables**
(R.O. 401, Quinto Suplemento, 21-09-2023; 16/16 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 7 fija la tarifa exacta de `2` centavos USD (`0.02 USD`) por cada botella PET no
    retornable gravada, y dispone la devolución total únicamente al reciclador transformador
    con certificación conjunta de los entes rectores de producción y ambiente.
  - Art. 8 exime del impuesto al embotellamiento o importación de productos lácteos y
    medicamentos en botellas PET no retornables.
  - Art. 9 fija la declaración dentro del mes siguiente (`≤ 1` mes) y el pago previo al
    despacho aduanero en importaciones.
  - Disposición Transitoria Primera fija el término de `30` días para emitir el Reglamento.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_DecretoLeyDeUrgenciaEconomicaDeCreacionDelImpuestoRe

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (16/16 unidades)
-- ============================================================================

def slugNorma : String :=
  "decreto-ley-de-urgencia-economica-de-creacion-del-impuesto-redimi"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 16
  , fechaVigenciaDesde := 20230921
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoBebidaOProductoArt3y8 where
  | bebidaGravada
  | productoLacteo
  | medicamento
  deriving DecidableEq, Repr, BEq

inductive OperacionGravadaArt3y5 where
  | embotellamientoNacional
  | importacionRegimenConsumo
  deriving DecidableEq, Repr, BEq

inductive TerminoTecnicoArt13 where
  | botellaPET
  | botellaNoRetornable
  | reciclajeInclusivo
  | economiaCircular
  | recicladorDeBase
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 2, Art. 3, Art. 4, Art. 5 y Art. 6
def dentroAmbitoLeyArt2 (enMercadoNacional esBotellaPETNoRetornable : Bool) : Bool :=
  enMercadoNacional && esBotellaPETNoRetornable

def configuraHechoGeneradorArt3
    (op : OperacionGravadaArt3y5) (esBotellaPETNoRetornable desaduanizadaSiImporta : Bool) : Bool :=
  match op with
  | .embotellamientoNacional => esBotellaPETNoRetornable
  | .importacionRegimenConsumo => esBotellaPETNoRetornable && desaduanizadaSiImporta

def administradoPorSRIArt4 (sujetoActivoEsEstado administradoSRI : Bool) : Bool :=
  sujetoActivoEsEstado && administradoSRI

def esSujetoPasivoArt5 (op : OperacionGravadaArt3y5) (embotellaOImportaConsumo : Bool) : Bool :=
  match op with
  | .embotellamientoNacional => embotellaOImportaConsumo
  | .importacionRegimenConsumo => embotellaOImportaConsumo

def baseImponibleUnidadesArt6 (unidadesEmbotelladasOImportadas : Nat) : Nat :=
  unidadesEmbotelladasOImportadas

-- Art. 7 y Art. 8: tarifa = 2 centavos USD (0.02 USD); exención lácteos y medicamentos
def tarifaCentavosPorBotellaArt7 : CentavosUSD := ⟨2⟩

def estaExentoImpuestoArt8 (producto : TipoBebidaOProductoArt3y8) : Bool :=
  match producto with
  | .bebidaGravada => false
  | .productoLacteo => true
  | .medicamento => true

def liquidarImpuestoCentavosArt7y9
    (producto : TipoBebidaOProductoArt3y8) (unidades : Nat) : CentavosUSD :=
  if estaExentoImpuestoArt8 producto then ⟨0⟩
  else ⟨baseImponibleUnidadesArt6 unidades * tarifaCentavosPorBotellaArt7.valor⟩

def procedeDevolucionTotalArt7
    (esRecicladorTransformador certificacionConjuntaProdYAmbiente cumpleTrazabilidad : Bool) : Bool :=
  esRecicladorTransformador && certificacionConjuntaProdYAmbiente && cumpleTrazabilidad

-- Art. 9: declaración dentro del mes siguiente (≤ 1 mes)
def plazoMesesDeclaracionArt9 : Meses := ⟨1⟩

def declaracionYPagoEnReglaArt9
    (op : OperacionGravadaArt3y5) (mesesDesdeOperacion : Meses) (pagadoPrevioDespachoAduana : Bool) : Bool :=
  let enMesSiguiente := decide (mesesDesdeOperacion.valor ≤ plazoMesesDeclaracionArt9.valor)
  match op with
  | .embotellamientoNacional => enMesSiguiente
  | .importacionRegimenConsumo => enMesSiguiente && pagadoPrevioDespachoAduana

-- Art. 10, Art. 11, Art. 12 y Art. 13
def esGastoDeducibleIRArt10 : Bool := false

def facultadDeterminadoraValidaArt11 (ejercidaPorAdminTributaria conformeCodigoTributario : Bool) : Bool :=
  ejercidaPorAdminTributaria && conformeCodigoTributario

def sancionTributariaValidaArt12 (entidadCompetente conformeCodigoTributario : Bool) : Bool :=
  entidadCompetente && conformeCodigoTributario

def cumpleDefinicionTecnicaArt13 (_t : TerminoTecnicoArt13) (esPEToReciclajeInclusivo : Bool) : Bool :=
  esPEToReciclajeInclusivo

-- Disposiciones Transitorias y Final
def plazoReglamentoDiasDT1 : Dias := ⟨30⟩

def reglamentoEnPlazoDT1 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReglamentoDiasDT1.valor)

def normativaSecundariaVigenteDT2 (nuevoReglamentoEnVigor : Bool) : Bool :=
  !nuevoReglamentoEnVigor

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaConsulta fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 16/16
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo de reducción de contaminación, aprovechamiento de botellas PET post consumo y economía circular."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Ámbito sobre botellas PET no retornables en mercado nacional y supervisión ambiental, productiva y tributaria."
    , funcionesAsociadas := ["dentroAmbitoLeyArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Hecho generador: embotellar bebidas en botellas PET no retornables o su desaduanización bajo régimen de consumo."
    , funcionesAsociadas := ["configuraHechoGeneradorArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Sujeto activo: el Estado, con administración tributaria a cargo del Servicio de Rentas Internas."
    , funcionesAsociadas := ["administradoPorSRIArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Sujetos pasivos: embotelladores e importadores bajo régimen de consumo de botellas PET gravadas."
    , funcionesAsociadas := ["esSujetoPasivoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Base imponible igual al número de unidades embotelladas o importadas."
    , funcionesAsociadas := ["baseImponibleUnidadesArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Tarifa de USD 0,02 (2 centavos) por botella y devolución total solo al reciclador transformador certificado."
    , funcionesAsociadas := ["tarifaCentavosPorBotellaArt7", "procedeDevolucionTotalArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_derrotable
    , resumen := "Exención objetiva del impuesto para embotellamiento o importación de productos lácteos y medicamentos."
    , funcionesAsociadas := ["estaExentoImpuestoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Declaración dentro del mes siguiente, liquidación por tarifa y pago previo al despacho en importaciones."
    , funcionesAsociadas := ["liquidarImpuestoCentavosArt7y9", "plazoMesesDeclaracionArt9", "declaracionYPagoEnReglaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Prohibición de considerar el pago de este impuesto como gasto deducible del Impuesto a la Renta."
    , funcionesAsociadas := ["esGastoDeducibleIRArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Ejercicio de facultad determinadora por la Administración Tributaria conforme al Código Tributario."
    , funcionesAsociadas := ["facultadDeterminadoraValidaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Potestad sancionadora de entidades competentes conforme al Código Tributario."
    , funcionesAsociadas := ["sancionTributariaValidaArt12"] }
  , { unidadId := "art-13"
    , categoria := .definicion
    , resumen := "Definiciones legales de botella PET, no retornable, reciclaje inclusivo, economía circular y reciclador de base."
    , funcionesAsociadas := ["cumpleDefinicionTecnicaArt13"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Término de 30 días desde la entrada en vigor para que el Presidente emita el Reglamento."
    , funcionesAsociadas := ["plazoReglamentoDiasDT1", "reglamentoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Ultraactividad transitoria de normativa secundaria de devolución hasta la vigencia del nuevo Reglamento."
    , funcionesAsociadas := ["normativaSecundariaVigenteDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia del Decreto-Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_lacteos_y_medicamentos_exentos_art8 :
    ∀ (u : Nat),
      liquidarImpuestoCentavosArt7y9 .productoLacteo u = ⟨0⟩ ∧
      liquidarImpuestoCentavosArt7y9 .medicamento u = ⟨0⟩ := by
  intro u
  exact ⟨rfl, rfl⟩

theorem thm_devolucion_requiere_certificacion_conjunta_art7 :
    ∀ (rec traz : Bool),
      procedeDevolucionTotalArt7 rec false traz = false := by
  intro rec traz
  unfold procedeDevolucionTotalArt7
  simp

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    dentroAmbitoLeyArt2 true true = true ∧
    configuraHechoGeneradorArt3 .importacionRegimenConsumo true true = true ∧
    administradoPorSRIArt4 true true = true ∧
    esSujetoPasivoArt5 .embotellamientoNacional true = true ∧
    -- Art. 7 y 9: tarifa exacta 2 centavos USD (frontera 0/1/2/3 unidades)
    liquidarImpuestoCentavosArt7y9 .bebidaGravada 0 = ⟨0⟩ ∧
    liquidarImpuestoCentavosArt7y9 .bebidaGravada 1 = ⟨2⟩ ∧
    liquidarImpuestoCentavosArt7y9 .bebidaGravada 2 = ⟨4⟩ ∧
    liquidarImpuestoCentavosArt7y9 .bebidaGravada 100 = ⟨200⟩ ∧
    liquidarImpuestoCentavosArt7y9 .productoLacteo 100 = ⟨0⟩ ∧
    procedeDevolucionTotalArt7 true true true = true ∧
    -- Art. 9 frontera 0/1/2 meses
    declaracionYPagoEnReglaArt9 .embotellamientoNacional ⟨0⟩ false = true ∧
    declaracionYPagoEnReglaArt9 .embotellamientoNacional ⟨1⟩ false = true ∧
    declaracionYPagoEnReglaArt9 .embotellamientoNacional ⟨2⟩ false = false ∧
    declaracionYPagoEnReglaArt9 .importacionRegimenConsumo ⟨1⟩ false = false ∧
    declaracionYPagoEnReglaArt9 .importacionRegimenConsumo ⟨1⟩ true = true ∧
    -- Art. 10 - 13 y Disposiciones (frontera 29/30/31 días)
    esGastoDeducibleIRArt10 = false ∧
    facultadDeterminadoraValidaArt11 true true = true ∧
    sancionTributariaValidaArt12 true true = true ∧
    cumpleDefinicionTecnicaArt13 .economiaCircular true = true ∧
    reglamentoEnPlazoDT1 ⟨29⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨30⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨31⟩ = false ∧
    normativaSecundariaVigenteDT2 false = true ∧
    leyVigenteDesdeRO true ⟨2023, 9, 21⟩ ⟨2023, 9, 21⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_DecretoLeyDeUrgenciaEconomicaDeCreacionDelImpuestoRe
