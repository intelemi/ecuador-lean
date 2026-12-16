import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_FavoreceALaPoblacionYSectoresTuristicoArtesanal

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley que favorece a la población y sectores turístico, artesanal, comercial, agrícola, avícola, pecuario y ganadero de las zonas de influencia del volcán Tungurahua**
(R.O. 29, 2 de marzo de 2000; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldano`: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 1 delimita taxativamente los cantones amparados en Tungurahua, Chimborazo, Pastaza, Bolívar y Cotopaxi,
    condicionando el amparo a la calificación de "deterioro significativo" y "daño significativo" (frontera abierta).
  - Art. 2 obliga a CFN, BNF, BEV e instituciones dentro de la AGD a reprogramar obligaciones a 8 años plazo
    con 2 años de gracia (capital e intereses).
  - Art. 3 exonera el 100 % (`10000` bps) de planillas municipales básicas para evacuados y el 50 % (`5000` bps)
    para pobladores afectados que ocupan sus inmuebles.
  - Disposición Transitoria Segunda destina no menos de USD 20.000.000 con incremento anual del 5 % (`500` bps)
    mientras dure el proceso eruptivo.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_FavoreceALaPoblacionYSectoresTuristicoArtesanal

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-que-favorece-a-la-poblacion-y-sectores-turistico-artesanal"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 20000302
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ZonaAmparadaArt1 where
  | banos | pelileo | pillaro | patate | quero | tisaleo | mocha | cevallos
  | penipe | guano | zonaRuralRiobamba
  | pastaza | mera
  | guaranda
  | pangua
  | otraZonaNoAmparada
  deriving DecidableEq, Repr, BEq

inductive EntidadFinancieraArt2 where
  | cfn
  | bnf
  | bev
  | institucionEnAGD
  | bancoDelEstado
  | bancoPrivado
  deriving DecidableEq, Repr, BEq

inductive SituacionPobladorArt3 where
  | evacuadoHastaRetornoOCese
  | afectadoOcupandoInmueble
  | noAfectado
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Frontera explícita de abstención
-- ============================================================================

def fronteraArt1DeterioroSignificativo : FormalisationBoundary :=
  { unidadId := "art-1"
  , conceptoIndeterminado := "Deterioro significativo de actividades productivas y daño significativo en viviendas"
  , motivoAbstencion := "La apreciación de significatividad económica del deterioro productivo y del daño en viviendas depende de peritaje o verificación fáctica de cada caso."
  , autoridadInterprete := "Directores provinciales de Defensa Civil, municipalidades cantonales e instituciones financieras competentes"
  }

-- ============================================================================
-- 4. Constantes normativas y funciones ejecutables por unidad (0 muertos)
-- ============================================================================

-- Art. 1: domicilio permanente en zona amparada + evacuación/afectación + pérdidas comprobables y daño significativo
def esBeneficiarioAmparadoArt1
    (zona : ZonaAmparadaArt1)
    (domicilioPermanente evacuadoOAfectado deterioroYPerdidaComprobable danoViviendaSignificativo : Bool) : Bool :=
  let enZona := match zona with
    | .otraZonaNoAmparada => false
    | _ => true
  enZona && domicilioPermanente && evacuadoOAfectado && deterioroYPerdidaComprobable && danoViviendaSignificativo

-- Art. 2: reprogramación obligatoria a 8 años plazo con 2 años de gracia
def plazoReprogramacionAniosArt2 : Anios := ⟨8⟩
def graciaReprogramacionAniosArt2 : Anios := ⟨2⟩

def reprogramacionConformeArt2
    (entidad : EntidadFinancieraArt2) (plazoConcedido graciaConcedida : Anios) : Bool :=
  match entidad with
  | .cfn | .bnf | .bev | .institucionEnAGD =>
    decide (plazoConcedido.valor == plazoReprogramacionAniosArt2.valor) &&
    decide (graciaConcedida.valor == graciaReprogramacionAniosArt2.valor)
  | .bancoDelEstado | .bancoPrivado =>
    decide (plazoConcedido.valor ≥ plazoReprogramacionAniosArt2.valor)

-- Art. 3: exoneración 100 % (10000 bps) evacuados y 50 % (5000 bps) afectados ocupantes
def exoneracionEvacuadoBpsArt3 : PuntosBase := ⟨10000⟩
def exoneracionAfectadoOcupanteBpsArt3 : PuntosBase := ⟨5000⟩

def montoExoneradoPlanillaArt3
    (situacion : SituacionPobladorArt3) (procesoActivo : Bool) (planillaCentavos : CentavosUSD) : Nat :=
  if !procesoActivo then 0
  else
    match situacion with
    | .evacuadoHastaRetornoOCese => aplicarPuntosBase planillaCentavos.valor exoneracionEvacuadoBpsArt3
    | .afectadoOcupandoInmueble => aplicarPuntosBase planillaCentavos.valor exoneracionAfectadoOcupanteBpsArt3
    | .noAfectado => 0

-- Art. 4: vigencia desde promulgación en Registro Oficial (02-03-2000)
def fechaVigenciaROArt4 : Nat := 20000302

def leyVigenteEnFechaArt4 (fechaConsulta : Nat) : Bool :=
  decide (fechaVigenciaROArt4 ≤ fechaConsulta)

-- Disposición Transitoria Primera: notificación conjunta Defensa Civil provincial y municipalidades
def notificacionBeneficiariosValidaDT1
    (esDirectorProvincialDefensaCivil esMunicipalidadCanton : Bool) : Bool :=
  esDirectorProvincialDefensaCivil && esMunicipalidadCanton

-- Disposición Transitoria Segunda: mínimo USD 20.000.000 e incremento anual del 5 % (500 bps)
def montoMinimoReconversionUSD_DT2 : DolaresUSD := ⟨20000000⟩
def incrementoAnualEruptivoBpsDT2 : PuntosBase := ⟨500⟩

def asignacionMinimaConIncrementoDT2 (asignadoUSD : DolaresUSD) (procesoEruptivoActivo : Bool) : Nat :=
  if asignadoUSD.valor < montoMinimoReconversionUSD_DT2.valor then 0
  else if procesoEruptivoActivo then
    asignadoUSD.valor + aplicarPuntosBase asignadoUSD.valor incrementoAnualEruptivoBpsDT2
  else
    asignadoUSD.valor

-- ============================================================================
-- 5. Clasificación exhaustiva 100 % (6/6 unidades)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_mixta
    , resumen := "Delimita las zonas y sectores amparados frente a la erupción del volcán Tungurahua, sujeto a calificación de deterioro y daño significativo."
    , funcionesAsociadas := ["esBeneficiarioAmparadoArt1", "fronteraArt1DeterioroSignificativo"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Obliga a CFN, BNF, BEV e instituciones de la AGD a reprogramar de inmediato créditos vencidos o por vencer a 8 años plazo con 2 de gracia."
    , funcionesAsociadas := ["plazoReprogramacionAniosArt2", "graciaReprogramacionAniosArt2", "reprogramacionConformeArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Exonera el 100 % de planillas municipales básicas a evacuados y el 50 % a pobladores afectados ocupantes hasta el cese determinado por Defensa Civil o IG-EPN."
    , funcionesAsociadas := ["exoneracionEvacuadoBpsArt3", "exoneracionAfectadoOcupanteBpsArt3", "montoExoneradoPlanillaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Dispone la vigencia de la Ley desde su promulgación en el Registro Oficial (02-03-2000)."
    , funcionesAsociadas := ["fechaVigenciaROArt4", "leyVigenteEnFechaArt4"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Encomienda a directores provinciales de Defensa Civil y municipalidades notificar la nómina de evacuados y afectados."
    , funcionesAsociadas := ["notificacionBeneficiariosValidaDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Destina no menos de USD 20.000.000 para reconversión productiva con incremento anual del 5 % mientras dure el proceso eruptivo."
    , funcionesAsociadas := ["montoMinimoReconversionUSD_DT2", "incrementoAnualEruptivoBpsDT2", "asignacionMinimaConIncrementoDT2"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_zona_no_amparada_excluida_art1 :
    ∀ (d e p v : Bool), esBeneficiarioAmparadoArt1 .otraZonaNoAmparada d e p v = false := by
  intro d e p v
  rfl

theorem thm_exoneracion_cero_si_ceso_actividad_art3 :
    ∀ (s : SituacionPobladorArt3) (c : CentavosUSD),
      montoExoneradoPlanillaArt3 s false c = 0 := by
  intro s c
  rfl

theorem thm_asignacion_bajo_minimo_rechazada_dt2 :
    ∀ (m : DolaresUSD) (act : Bool),
      m.valor < 20000000 → asignacionMinimaConIncrementoDT2 m act = 0 := by
  intro m act hm
  unfold asignacionMinimaConIncrementoDT2 montoMinimoReconversionUSD_DT2
  simp [hm]

theorem thm_vigencia_desde_publicacion_art4 :
    ∀ (f : Nat), f < fechaVigenciaROArt4 → leyVigenteEnFechaArt4 f = false := by
  intro f hf
  unfold leyVigenteEnFechaArt4
  simp [Nat.not_le_of_gt hf]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esBeneficiarioAmparadoArt1 .banos true true true true = true ∧
    -- Art. 2 fronteras exactas: 7/8/9 años plazo y 1/2/3 años gracia
    reprogramacionConformeArt2 .cfn ⟨7⟩ ⟨2⟩ = false ∧
    reprogramacionConformeArt2 .cfn ⟨8⟩ ⟨2⟩ = true ∧
    reprogramacionConformeArt2 .cfn ⟨9⟩ ⟨2⟩ = false ∧
    reprogramacionConformeArt2 .bnf ⟨8⟩ ⟨1⟩ = false ∧
    reprogramacionConformeArt2 .bnf ⟨8⟩ ⟨3⟩ = false ∧
    -- Art. 3 fronteras exactas: 100 % (10000 bps) y 50 % (5000 bps) sobre 10000 centavos
    montoExoneradoPlanillaArt3 .evacuadoHastaRetornoOCese true ⟨10000⟩ = 10000 ∧
    montoExoneradoPlanillaArt3 .evacuadoHastaRetornoOCese true ⟨10000⟩ ≠ 9999 ∧
    montoExoneradoPlanillaArt3 .evacuadoHastaRetornoOCese true ⟨10000⟩ ≠ 10001 ∧
    montoExoneradoPlanillaArt3 .afectadoOcupandoInmueble true ⟨10000⟩ = 5000 ∧
    montoExoneradoPlanillaArt3 .afectadoOcupandoInmueble true ⟨10000⟩ ≠ 4999 ∧
    montoExoneradoPlanillaArt3 .afectadoOcupandoInmueble true ⟨10000⟩ ≠ 5001 ∧
    -- Art. 4 fronteras exactas: 20000301 / 20000302 / 20000303
    leyVigenteEnFechaArt4 20000301 = false ∧
    leyVigenteEnFechaArt4 20000302 = true ∧
    leyVigenteEnFechaArt4 20000303 = true ∧
    -- DT1
    notificacionBeneficiariosValidaDT1 true true = true ∧
    -- DT2 fronteras exactas: 19999999 / 20000000 / 20000001 y +5 % (500 bps -> 21000000)
    asignacionMinimaConIncrementoDT2 ⟨19999999⟩ true = 0 ∧
    asignacionMinimaConIncrementoDT2 ⟨20000000⟩ false = 20000000 ∧
    asignacionMinimaConIncrementoDT2 ⟨20000000⟩ true = 21000000 ∧
    asignacionMinimaConIncrementoDT2 ⟨20000000⟩ true ≠ 20980000 ∧
    asignacionMinimaConIncrementoDT2 ⟨20000000⟩ true ≠ 21020000 ∧
    asignacionMinimaConIncrementoDT2 ⟨20000001⟩ false = 20000001 := by
  decide

end LeyesEc.Fase7D.NivelB.L4_FavoreceALaPoblacionYSectoresTuristicoArtesanal
