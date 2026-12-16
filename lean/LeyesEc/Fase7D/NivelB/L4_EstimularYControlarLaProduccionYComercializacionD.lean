import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EstimularYControlarLaProduccionYComercializacionD

Formalización pura en Lean 4.36.0 (sin Mathlib, sin postulados externos, sin evaluación nativa externa)
de la **Ley para Estimular y Controlar la Producción y Comercialización del Banano, Plátano
(Barraganete) y otras Musáceas Afines, Destinadas a la Exportación**
(Codificación, R.O. Suplemento No. 315, 16-04-2004; 14/14 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 1: fijación de precio mínimo de sustentación y FOB referencial (`7` días sin acuerdo),
    caución mínima de `30` días (excepciones para comercializadoras que compran a sus productores
    y exportadoras exentas tras análisis técnico), y contrato escrito obligatorio.
  - Art. 4: multa de `25` a `50` veces el monto evadido; escala de suspensión dentro de `12` meses
    (`15` días primera, `30` segunda, `60` tercera + prohibición por marcas `60` días, definitiva cuarta);
    pago obligatorio en `8` días calendario vía SPI del BCE.
  - Art. 5: recurso de revisión solo en efecto devolutivo resuelto en `10` días.
  - Art. 7: multa del `500%` por descuentos no autorizados.
  - Art. 8 y Art. 9: multa de `150` SMV/ha por nuevas siembras no autorizadas; `300%` por fruta no inscrita.
  - Art. 10: plan provisional `48` horas antes y definitivo dentro de `72` horas después; multa `200` SMV.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EstimularYControlarLaProduccionYComercializacionD

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (14/14 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 14
  , fechaVigenciaDesde := 20040416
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
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive SancionSuspensionArt4 where
  | ninguna
  | suspensionTemporal (dias : Dias)
  | suspensionDefinitiva
  deriving DecidableEq, Repr, BEq

inductive LugarCalificacionArt2 where
  | fincaProduccion
  | puertoEmbarque
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def plazoFijacionSinAcuerdoDiasArt1 : Dias := ⟨7⟩
def vigenciaMinimaCaucionDiasArt1 : Dias := ⟨30⟩

def puedeExportarConContratoYCaucionArt1
    (tieneContratoCompraventa esComercializadoraAPropioProductor exentaPorAnalisisTecnico : Bool)
    (vigenciaCaucionDias : Dias) : Bool :=
  if !tieneContratoCompraventa then false
  else if esComercializadoraAPropioProductor || exentaPorAnalisisTecnico then true
  else decide (vigenciaCaucionDias.valor ≥ vigenciaMinimaCaucionDiasArt1.valor)

def fijacionSubsidiariaHabilitadaArt1 (sinAcuerdoMesas : Bool) (diasTranscurridos : Dias) : Bool :=
  sinAcuerdoMesas && decide (diasTranscurridos.valor ≤ plazoFijacionSinAcuerdoDiasArt1.valor)

def pagoYCalificacionValidosArt2 (precioPagadoCentavos precioMinimoCentavos : CentavosUSD)
    (lugar : LugarCalificacionArt2) : Bool :=
  match lugar with
  | .fincaProduccion => decide (precioPagadoCentavos.valor ≥ precioMinimoCentavos.valor)
  | .puertoEmbarque => false

def inspeccionPermitidaArt3 (exhibeDocumentacion permiteRevision : Bool) : Bool :=
  exhibeDocumentacion && permiteRevision

def multiplicadorMinMultaArt4 : Nat := 25
def multiplicadorMaxMultaArt4 : Nat := 50
def ventanaReincidenciaMesesArt4 : Meses := ⟨12⟩
def diasSuspension1raArt4 : Dias := ⟨15⟩
def diasSuspension2daArt4 : Dias := ⟨30⟩
def diasSuspension3raArt4 : Dias := ⟨60⟩
def plazoPagoSPIDiasArt4 : Dias := ⟨8⟩

def multaEvasionEnRangoArt4 (montoEvadidoCentavos multaAplicadaCentavos : CentavosUSD) : Bool :=
  decide (
    montoEvadidoCentavos.valor * multiplicadorMinMultaArt4 ≤ multaAplicadaCentavos.valor &&
    multaAplicadaCentavos.valor ≤ montoEvadidoCentavos.valor * multiplicadorMaxMultaArt4
  )

def sancionReincidenciaArt4 (incumplimientosPrevios : Nat) (mesesDesdeUltimo : Meses) : SancionSuspensionArt4 :=
  let n := if mesesDesdeUltimo.valor ≤ ventanaReincidenciaMesesArt4.valor then incumplimientosPrevios + 1 else 1
  if n == 1 then .suspensionTemporal diasSuspension1raArt4
  else if n == 2 then .suspensionTemporal diasSuspension2daArt4
  else if n == 3 then .suspensionTemporal diasSuspension3raArt4
  else .suspensionDefinitiva

def pagoSPIEnPlazoArt4 (diasDesdeEmbarque : Dias) (medianteSPI : Bool) : Bool :=
  medianteSPI && decide (diasDesdeEmbarque.valor ≤ plazoPagoSPIDiasArt4.valor)

def terminoResolucionRevisionDiasArt5 : Dias := ⟨10⟩

def resolucionRevisionEnTerminoArt5 (soloEfectoDevolutivo : Bool) (diasTranscurridos : Dias) : Bool :=
  soloEfectoDevolutivo && decide (diasTranscurridos.valor ≤ terminoResolucionRevisionDiasArt5.valor)

def procedeDevolucionYCompensacionArt6 (resolucionMinistroFavorable : Bool) (cobraIntereses : Bool) : Bool :=
  resolucionMinistroFavorable && !cobraIntereses

def porcentajeMultaDescuentoIndebidoArt7 : Nat := 5

def multaDescuentoIndebidoArt7 (_renunciaEstipulada : Bool) (descuentoIndebidoCentavos : CentavosUSD) : CentavosUSD :=
  ⟨descuentoIndebidoCentavos.valor * porcentajeMultaDescuentoIndebidoArt7⟩

def multaSmvPorHectareaSiembraArt8 : Nat := 150

def multaSiembraNoAutorizadaArt8 (autorizada : Bool) (hectareas : Nat) : Nat :=
  if autorizada then 0 else hectareas * multaSmvPorHectareaSiembraArt8

def factorMultaPlantacionNoInscritaArt9 : Nat := 3

def multaComercializacionNoInscritaArt9 (plantacionInscrita : Bool) (valorFrutaCentavos : CentavosUSD) : CentavosUSD :=
  if plantacionInscrita then ⟨0⟩ else ⟨valorFrutaCentavos.valor * factorMultaPlantacionNoInscritaArt9⟩

def horasAvisoProvisionalMinArt10 : Horas := ⟨48⟩
def horasPlanDefinitivoMaxArt10 : Horas := ⟨72⟩
def multaSmvPlanEmbarqueArt10 : Nat := 200

def multaPlanEmbarqueArt10 (horasAntesProvisional horasDespuesDefinitivo : Horas)
    (documentacionFalsa : Bool) : Nat :=
  if documentacionFalsa ||
     horasAntesProvisional.valor < horasAvisoProvisionalMinArt10.valor ||
     horasDespuesDefinitivo.valor > horasPlanDefinitivoMaxArt10.valor then
    multaSmvPlanEmbarqueArt10
  else 0

def medidaPrecautelarImpideTransferenciaMarcaArt11 (suspensionProvisionalVigente : Bool) : Bool :=
  !suspensionProvisionalVigente

def habilitadoParaComercializarArt12 (calificadoEnMAGAP : Bool) : Bool :=
  calificadoEnMAGAP

def prevaleceLeyEspecialArt13 (esNormaGeneralOpuesta : Bool) : Bool :=
  esNormaGeneralOpuesta

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacion.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 14/14
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_mixta
    , resumen := "Fijación de precio mínimo de sustentación y FOB (7 días sin acuerdo), caución mínima de 30 días con excepciones y contrato obligatorio."
    , funcionesAsociadas := ["puedeExportarConContratoYCaucionArt1", "fijacionSubsidiariaHabilitadaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Prohibición de pago inferior al mínimo y calificación de fruta exclusiva en finca."
    , funcionesAsociadas := ["pagoYCalificacionValidosArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Inspecciones periódicas de las Subsecretarías del Litoral y deber de exhibición documental."
    , funcionesAsociadas := ["inspeccionPermitidaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Multa 25–50x, escala de suspensión (15/30/60 días y definitiva) dentro de 12 meses y pago obligatorio vía SPI en 8 días calendario."
    , funcionesAsociadas := ["multaEvasionEnRangoArt4", "sancionReincidenciaArt4", "pagoSPIEnPlazoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Recurso de revisión ante el Ministro en efecto devolutivo resuelto en el término de 10 días."
    , funcionesAsociadas := ["resolucionRevisionEnTerminoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Devolución de multas y deducción sin intereses ni recargos tras resolución ministerial favorable."
    , funcionesAsociadas := ["procedeDevolucionYCompensacionArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Nulidad de renuncias, prohibición de descuentos no autorizados y multa del 500 % con restitución al productor."
    , funcionesAsociadas := ["multaDescuentoIndebidoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Prohibición de nuevas siembras sin autorización previa sancionada con 150 SMV por hectárea."
    , funcionesAsociadas := ["multaSiembraNoAutorizadaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Prohibición de comercializar fruta de plantaciones no inscritas con multa equivalente al 300 % del valor comprado."
    , funcionesAsociadas := ["multaComercializacionNoInscritaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Planes de embarque provisional (≥ 48h antes) y definitivo (≤ 72h después) bajo multa de 200 SMV."
    , funcionesAsociadas := ["multaPlanEmbarqueArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Trámite sancionatorio, destinación exclusiva de recaudación y prohibición de transferir marcas durante suspensión provisional."
    , funcionesAsociadas := ["medidaPrecautelarImpideTransferenciaMarcaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Obligación de calificación previa ante el MAGAP para comercializar fruta destinada a exportación."
    , funcionesAsociadas := ["habilitadoParaComercializarArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Carácter especial de la ley y prevalencia sobre normas generales opuestas."
    , funcionesAsociadas := ["prevaleceLeyEspecialArt13"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la codificación y sus reformas desde la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_sin_contrato_nunca_exporta_art1 :
    ∀ (c e : Bool) (v : Dias),
      puedeExportarConContratoYCaucionArt1 false c e v = false := by
  intro c e v
  rfl

theorem thm_calificacion_en_puerto_prohibida_art2 :
    ∀ (p m : CentavosUSD),
      pagoYCalificacionValidosArt2 p m .puertoEmbarque = false := by
  intro p m
  rfl

theorem thm_pago_fuera_spi_o_plazo_invalido_art4 :
    ∀ (d : Dias),
      d.valor > 8 → pagoSPIEnPlazoArt4 d true = false := by
  intro d hd
  unfold pagoSPIEnPlazoArt4 plazoPagoSPIDiasArt4
  have hle : ¬ (d.valor ≤ 8) := by omega
  simp [hle]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 1: 30 días caución (29 / 30 / 31) y 7 días fijación (6 / 7 / 8)
    puedeExportarConContratoYCaucionArt1 true false false ⟨29⟩ = false ∧
    puedeExportarConContratoYCaucionArt1 true false false ⟨30⟩ = true ∧
    puedeExportarConContratoYCaucionArt1 true false false ⟨31⟩ = true ∧
    puedeExportarConContratoYCaucionArt1 true true false ⟨0⟩ = true ∧
    fijacionSubsidiariaHabilitadaArt1 true ⟨6⟩ = true ∧
    fijacionSubsidiariaHabilitadaArt1 true ⟨7⟩ = true ∧
    fijacionSubsidiariaHabilitadaArt1 true ⟨8⟩ = false ∧
    -- Art. 2 y Art. 3
    pagoYCalificacionValidosArt2 ⟨650⟩ ⟨650⟩ .fincaProduccion = true ∧
    pagoYCalificacionValidosArt2 ⟨649⟩ ⟨650⟩ .fincaProduccion = false ∧
    inspeccionPermitidaArt3 true true = true ∧
    -- Art. 4: multas 25x–50x, ventana 12m (11/12/13), suspensiones 15/30/60, SPI 8d (7/8/9)
    multaEvasionEnRangoArt4 ⟨100⟩ ⟨2499⟩ = false ∧
    multaEvasionEnRangoArt4 ⟨100⟩ ⟨2500⟩ = true ∧
    multaEvasionEnRangoArt4 ⟨100⟩ ⟨5000⟩ = true ∧
    multaEvasionEnRangoArt4 ⟨100⟩ ⟨5001⟩ = false ∧
    sancionReincidenciaArt4 0 ⟨12⟩ = .suspensionTemporal ⟨15⟩ ∧
    sancionReincidenciaArt4 1 ⟨11⟩ = .suspensionTemporal ⟨30⟩ ∧
    sancionReincidenciaArt4 1 ⟨12⟩ = .suspensionTemporal ⟨30⟩ ∧
    sancionReincidenciaArt4 1 ⟨13⟩ = .suspensionTemporal ⟨15⟩ ∧
    sancionReincidenciaArt4 2 ⟨12⟩ = .suspensionTemporal ⟨60⟩ ∧
    sancionReincidenciaArt4 3 ⟨12⟩ = .suspensionDefinitiva ∧
    pagoSPIEnPlazoArt4 ⟨7⟩ true = true ∧
    pagoSPIEnPlazoArt4 ⟨8⟩ true = true ∧
    pagoSPIEnPlazoArt4 ⟨9⟩ true = false ∧
    -- Art. 5: 10 días (9 / 10 / 11) y Art. 6
    resolucionRevisionEnTerminoArt5 true ⟨9⟩ = true ∧
    resolucionRevisionEnTerminoArt5 true ⟨10⟩ = true ∧
    resolucionRevisionEnTerminoArt5 true ⟨11⟩ = false ∧
    procedeDevolucionYCompensacionArt6 true false = true ∧
    -- Art. 7 (500%), Art. 8 (150 SMV), Art. 9 (300%)
    multaDescuentoIndebidoArt7 true ⟨100⟩ = ⟨500⟩ ∧
    multaSiembraNoAutorizadaArt8 false 1 = 150 ∧
    multaComercializacionNoInscritaArt9 false ⟨100⟩ = ⟨300⟩ ∧
    -- Art. 10: 48h antes (47/48/49), 72h después (71/72/73), multa 200 SMV
    multaPlanEmbarqueArt10 ⟨47⟩ ⟨72⟩ false = 200 ∧
    multaPlanEmbarqueArt10 ⟨48⟩ ⟨72⟩ false = 0 ∧
    multaPlanEmbarqueArt10 ⟨49⟩ ⟨71⟩ false = 0 ∧
    multaPlanEmbarqueArt10 ⟨48⟩ ⟨73⟩ false = 200 ∧
    -- Art. 11 - 13 y DFU
    medidaPrecautelarImpideTransferenciaMarcaArt11 false = true ∧
    habilitadoParaComercializarArt12 true = true ∧
    prevaleceLeyEspecialArt13 true = true ∧
    leyVigenteDesdeRO true ⟨10⟩ ⟨10⟩ = true ∧
    leyVigenteDesdeRO true ⟨9⟩ ⟨10⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EstimularYControlarLaProduccionYComercializacionD
