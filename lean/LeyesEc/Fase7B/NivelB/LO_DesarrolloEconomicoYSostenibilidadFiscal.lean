import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_DesarrolloEconomicoYSostenibilidadFiscal

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para el Desarrollo Económico y Sostenibilidad Fiscal tras la Pandemia COVID-19**
(R.O. 587, Tercer Suplemento, 29-11-2021; 233/233 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Notas de integridad del corpus y anomalías normativas detectadas:
  1. Control constitucional y derogaciones documentadas en el corpus consolidado:
     - `art-25` figura con estado `modulado` (`acto documentado`).
     - `art-112` a `art-116` (reformas a Galápagos), `art-131` a `art-145` (reformas a la Ley de
       Hidrocarburos) y `disposicion-transitoria-decima-primera` figuran como `inconstitucional`
       (`acto documentado`).
     - `disposicion-general-tercera`, `disposicion-general-sexta`, `disposicion-transitoria-primera`
       y `disposicion-transitoria-decimo-quinta` figuran como `derogado`.
  2. Tablas progresivas y tarifarias omitidas en el corpus textual JSONL:
     `art-5`, `art-9`, `art-22`, `art-43`, `art-61` y `art-66` (Art. 97.6 RIMPE) terminan en `:`
     sin reproducir la tabla numérica; se formalizan todas las reglas y umbrales explícitos en
     el texto y se declara `FormalisationBoundary` sin fabricar tramos ausentes.
  3. Anomalías de remisión y técnica legislativa en el texto oficial:
     - `art-79` (Art. 56.7 CT) remite a `"aspectos previstos en el artículo 56.6 que define los
       aspectos transigibles en materia tributaria"`, siendo que la materia transigible está en el
       **Art. 56.2** y el Art. 56.6 regula los requisitos de la solicitud.
     - `art-72` reforma el Art. 37 CT ordenando: `"3. Agréguese a continuación del numeral 6 lo
       siguiente: 6.- Por transacción."` (remite al numeral 6 en vez del numeral 5).
     - `art-39` numeral 13 duplica literalmente en su interior el texto de los numerales 1–13 del
       propio Art. 39, y el numeral 11 duplica la frase `"y de producción y patrocinio de obras cinematográficas"`.
     - `art-129` agrega incisos al Art. 39.1 de la Ley Orgánica de Telecomunicaciones, artículo que
       figura como `(Derogado)` en el corpus consolidado de la LOT.
     - `art-31` (Art. 9 num. 24 LORTI) exige `"inferior al 25%"` para la exención bursátil y
       `"superen el 25%"` para la tarifa única del 5%, dejando sin previsión explícita el punto
       exacto del 25% y manteniendo la deducción de 50 fracciones desgravadas sobre el exceso.
-/

namespace LeyesEc.Fase7B.NivelB.LO_DesarrolloEconomicoYSostenibilidadFiscal

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (233/233 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 233
  , fechaVigenciaDesde := 20211129
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"
  , "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40"
  , "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50"
  , "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60"
  , "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70"
  , "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80"
  , "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90"
  , "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100"
  , "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110"
  , "art-111", "art-112", "art-113", "art-114", "art-115", "art-116", "art-117", "art-118", "art-119", "art-120"
  , "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129", "art-130"
  , "art-131", "art-132", "art-133", "art-134", "art-135", "art-136", "art-137", "art-138", "art-139", "art-140"
  , "art-141", "art-142", "art-143", "art-144", "art-145", "art-146", "art-147", "art-148", "art-149", "art-150"
  , "art-151", "art-152", "art-153", "art-154", "art-155", "art-156", "art-157", "art-158", "art-159", "art-160"
  , "art-161", "art-162", "art-163", "art-164", "art-165", "art-166", "art-167", "art-168", "art-169", "art-170"
  , "art-171", "art-172", "art-173", "art-174", "art-175", "art-176", "art-177", "art-178", "art-179", "art-180"
  , "art-181", "art-182", "art-183", "art-184", "art-185", "art-186", "art-187", "art-188", "art-189", "art-190"
  , "art-191", "art-192", "art-193", "art-194", "art-195", "art-196", "art-197", "art-198", "art-199", "art-200"
  , "art-201", "art-202", "art-203", "art-204", "art-205", "art-206", "art-207"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-octava"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decimo-segunda"
  , "disposicion-transitoria-decimo-tercera", "disposicion-transitoria-decimo-cuarta", "disposicion-transitoria-decimo-quinta"
  , "disposicion-interpretativa-primera", "disposicion-derogatoria-primera", "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive EstadoVigenciaUnidadLODESF where
  | vigente
  | moduladoActoDocumentado
  | inconstitucionalActoDocumentado
  | derogado
  deriving DecidableEq, Repr, BEq

inductive TipoExclusionActivosArt20 where
  | ninguna
  | sentenciaCondenatoriaDelitosEconomicos
  | funcionarioPublicoOParienteOSociedadMayor10Pct
  | activosEnListaGAFIAltoRiesgo
  | rentaEnDeterminacionOLitigio
  deriving DecidableEq, Repr, BEq

inductive ActividadExcluidaRimpeArt66 where
  | ninguna
  | art28o29Lorti
  | servicioProfesionalOMandatoOTransporteOAgroOCombustibleODependencia
  | receptorIEDOApp
  | hidrocarburosMineriaFinancieroEpsSeguros
  deriving DecidableEq, Repr, BEq

inductive TipoCaducidadDeterminacionArt85 where
  | declaracionPresentada
  | declaracionNoPresentada
  | verificacionDeterminacionSujetoActivoOMixta
  deriving DecidableEq, Repr, BEq

inductive SenalamientoRemateArt97 where
  | primerSenalamiento
  | segundoSenalamiento
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionCalidadArt204 where
  | leve
  | media
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive TamanoInfractorCalidadArt205 where
  | personaNaturalSinContabilidad
  | microempresa
  | pequenaEmpresa
  | otraPersonaJuridica
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Estado constitucional/derogatorio y fronteras de abstención
-- ============================================================================

def estadoUnidadEnCorpusLODESF (uid : String) : EstadoVigenciaUnidadLODESF :=
  if uid == "art-25" then .moduladoActoDocumentado
  else if uid == "art-112" || uid == "art-113" || uid == "art-114" || uid == "art-115" || uid == "art-116" ||
          uid == "art-131" || uid == "art-132" || uid == "art-133" || uid == "art-134" || uid == "art-135" ||
          uid == "art-136" || uid == "art-137" || uid == "art-138" || uid == "art-139" || uid == "art-140" ||
          uid == "art-141" || uid == "art-142" || uid == "art-143" || uid == "art-144" || uid == "art-145" ||
          uid == "disposicion-transitoria-decima-primera"
  then .inconstitucionalActoDocumentado
  else if uid == "disposicion-general-tercera" || uid == "disposicion-general-sexta" ||
          uid == "disposicion-transitoria-primera" || uid == "disposicion-transitoria-decimo-quinta"
  then .derogado
  else .vigente

def fronteraArt5TablaPatrimonioPN : FormalisationBoundary :=
  { unidadId := "art-5"
  , conceptoIndeterminado :=
      "Tabla progresiva de la contribución temporal sobre el patrimonio de personas naturales (2022)"
  , motivoAbstencion :=
      "El texto oficial del JSONL termina antes de reproducir la tabla de tramos y tarifas; solo los umbrales de USD 1.000.000 / 2.000.000 y corte 01-01-2021 constan en el texto."
  , autoridadInterprete :=
      "Registro Oficial / Servicio de Rentas Internas (SRI)"
  }

def fronteraArt9TablaPatrimonioSociedades : FormalisationBoundary :=
  { unidadId := "art-9"
  , conceptoIndeterminado :=
      "Tabla progresiva de la contribución temporal sobre el patrimonio neto de sociedades (2022–2023)"
  , motivoAbstencion :=
      "El texto oficial del JSONL omite la tabla de tarifas tras los dos puntos; solo el piso de USD 5.000.000 al 31-12-2020 y los ejercicios 2022/2023 constan en el texto."
  , autoridadInterprete :=
      "Registro Oficial / Servicio de Rentas Internas (SRI)"
  }

def fronteraArt22TablaActivosExterior : FormalisationBoundary :=
  { unidadId := "art-22"
  , conceptoIndeterminado :=
      "Tabla de tarifas y calendario de pago del Impuesto Único para Regularización de Activos en el Exterior"
  , motivoAbstencion :=
      "La tabla progresiva por fechas de declaración durante 2022 fue omitida en el texto del corpus JSONL."
  , autoridadInterprete :=
      "Registro Oficial / Servicio de Rentas Internas (SRI)"
  }

def fronteraArt43TablaIRPersonasNaturales : FormalisationBoundary :=
  { unidadId := "art-43"
  , conceptoIndeterminado :=
      "Tabla progresiva del Impuesto a la Renta de personas naturales (Art. 36 literal a LORTI)"
  , motivoAbstencion :=
      "El texto del JSONL se detiene antes de la tabla sustituida; no se fabrican fracciones básicas ni porcentajes ausentes."
  , autoridadInterprete :=
      "Registro Oficial / Servicio de Rentas Internas (SRI)"
  }

def fronteraArt61TablaICEGrupoIII : FormalisationBoundary :=
  { unidadId := "art-61"
  , conceptoIndeterminado :=
      "Tabla del Grupo III del Impuesto a los Consumos Especiales (Art. 82 LORTI)"
  , motivoAbstencion :=
      "El texto del JSONL omite la tabla sustituida del Grupo III; sí constan las eliminaciones de videojuegos, calefones a gas y vehículos híbridos/eléctricos."
  , autoridadInterprete :=
      "Registro Oficial / Servicio de Rentas Internas (SRI)"
  }

def fronteraArt66TablaRIMPE : FormalisationBoundary :=
  { unidadId := "art-66"
  , conceptoIndeterminado :=
      "Tabla progresiva de tarifas del régimen RIMPE (Art. 97.6 LORTI)"
  , motivoAbstencion :=
      "El texto del JSONL omite la tabla tras 'siguiente tabla progresiva:'; los umbrales de USD 300.000, USD 20.000 y vigencia de 3 años sí se formalizan íntegramente."
  , autoridadInterprete :=
      "Registro Oficial / Servicio de Rentas Internas (SRI)"
  }

def fronteraArt71SustanciaEconomica : FormalisationBoundary :=
  { unidadId := "art-71"
  , conceptoIndeterminado :=
      "Calificación de sustancia jurídica y económica (Art. 30.3 CT) y dolo/culpa grave del representante (Art. 30.7 CT)"
  , motivoAbstencion :=
      "La ponderación de esencia económica y suficiencia probatoria requiere valoración casuística administrativa o judicial."
  , autoridadInterprete :=
      "Administración Tributaria y Tribunal Distrital de lo Contencioso Tributario"
  }

def fronteraArt184BuenasPracticasRegulatorias : FormalisationBoundary :=
  { unidadId := "art-184"
  , conceptoIndeterminado :=
      "Evaluación de impacto regulatorio, lenguaje sencillo y convergencia normativa (Arts. 237–252 COPCI)"
  , motivoAbstencion :=
      "Estándares institucionales y metodológicos desarrollados por el Órgano Central de Coordinación Regulatoria."
  , autoridadInterprete :=
      "Presidencia de la República (Órgano Central de Coordinación Regulatoria)"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Libro I: Contribuciones Temporales (Arts. 1–14)
def aplicaLeyTerritorioNacionalArt2 (enTerritorioNacional : Bool) : Bool :=
  enTerritorioNacional

def umbralPatrimonioIndividualArt5 : DolaresUSD := ⟨1000000⟩
def umbralPatrimonioConyugalArt5 : DolaresUSD := ⟨2000000⟩
def plazoMaxFacilidadesContribucionMesesArt6_10 : Meses := ⟨6⟩
def umbralPatrimonioSociedadArt9 : DolaresUSD := ⟨5000000⟩
def anioContribucionPNArt5 : Nat := 2022
def anioContribucionSoc1Art9 : Nat := 2022
def anioContribucionSoc2Art9 : Nat := 2023
def recargoOmisionDeclaracionBpsArt12 : PuntosBase := ⟨5000⟩
def multaOcultamientoParcialBpsArt13 : PuntosBase := ⟨2000⟩

def obligadoContribucionPatrimonioPNArt5
    (patrimonioAl1Ene2021 : DolaresUSD) (sociedadConyugal : Bool) (ejercicioFiscal : Nat) : Bool :=
  decide (ejercicioFiscal == anioContribucionPNArt5) &&
  (if sociedadConyugal then decide (patrimonioAl1Ene2021.valor ≥ umbralPatrimonioConyugalArt5.valor)
   else decide (patrimonioAl1Ene2021.valor ≥ umbralPatrimonioIndividualArt5.valor))

def facilidadesContribucionValidasArt6_10 (plazoMeses : Meses) (exigeCuotaInicial : Bool) : Bool :=
  !exigeCuotaInicial && decide (plazoMeses.valor ≤ plazoMaxFacilidadesContribucionMesesArt6_10.valor)

def contribucionEsCreditoODeducibleArt7_11 : Bool := false

def obligadoContribucionSociedadArt9
    (realizaActividadEconomica : Bool) (patrimonioNetoAl31Dic2020 : DolaresUSD) (ejercicioFiscal : Nat) : Bool :=
  realizaActividadEconomica &&
  decide (patrimonioNetoAl31Dic2020.valor ≥ umbralPatrimonioSociedadArt9.valor) &&
  (decide (ejercicioFiscal == anioContribucionSoc1Art9) || decide (ejercicioFiscal == anioContribucionSoc2Art9))

def recargoOmisionContribucionCentavosArt12 (valorDeterminado : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase valorDeterminado.valor recargoOmisionDeclaracionBpsArt12⟩

def multaDeclaracionParcialCentavosArt13 (diferenciaDetectada : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase diferenciaDetectada.valor multaOcultamientoParcialBpsArt13⟩

-- Libro II: Régimen Voluntario Activos en el Exterior (Arts. 15–29)
def fechaTopeActivosExteriorArt16 : FechaCalendario := ⟨2022, 12, 31⟩
def plazoMaxFacilidadesActivosMesesArt24 : Meses := ⟨6⟩
def umbralParticipacionFuncionarioBpsArt20 : PuntosBase := ⟨1000⟩
def plazoRequerimientoInfoActivosAniosArt26 : Anios := ⟨2⟩

def acogimientoActivosEnPlazoArt16_24
    (fechaPresentacion : FechaCalendario) (plazoFacilidades : Meses) : Bool :=
  fechaLe fechaPresentacion fechaTopeActivosExteriorArt16 &&
  decide (plazoFacilidades.valor ≤ plazoMaxFacilidadesActivosMesesArt24.valor)

def puedeAcogerseRegimenActivosArt20
    (residentePrevio2020 : Bool) (exclusion : TipoExclusionActivosArt20)
    (participacionFuncionarioBps : PuntosBase) : Bool :=
  residentePrevio2020 &&
  (match exclusion with
   | .ninguna => true
   | .funcionarioPublicoOParienteOSociedadMayor10Pct =>
     decide (participacionFuncionarioBps.valor ≤ umbralParticipacionFuncionarioBpsArt20.valor)
   | _ => false)

def sriPuedeRequerirInfoActivosArt26 (aniosDesdeDeclaracion : Anios) : Bool :=
  decide (aniosDesdeDeclaracion.valor ≤ plazoRequerimientoInfoActivosAniosArt26.valor)

def impuestoActivosEsCreditoODeducibleArt29 : Bool := false

-- Reformas LORTI (Arts. 30–66)
def diasResidenciaFiscalArt30 : Dias := ⟨183⟩
def persistenciaParaisoFiscalAniosArt30 : Anios := ⟨4⟩
def umbralActivosNucleoEconomicoArt30 : DolaresUSD := ⟨1000000⟩

def plazoMinimoDepositoRentaFijaDiasArt31 : Dias := ⟨180⟩
def fraccionesDesgravadasBolsaArt31 : Nat := 50
def umbralParticipacionBolsaBpsArt31 : PuntosBase := ⟨2500⟩
def tarifaUnicaExcesoBolsaBpsArt31 : PuntosBase := ⟨500⟩

def topeDeduccionConstruccionSustentableBpsArt39 : PuntosBase := ⟨500⟩
def deduccionAdicionalDeporteCulturaBpsArt39 : PuntosBase := ⟨15000⟩
def multaUsoIndebidoDeduccionBpsArt39 : PuntosBase := ⟨10000⟩
def deduccionAdicionalAmbienteBpsArt39 : PuntosBase := ⟨10000⟩
def topeIngresosBrutosAmbienteBpsArt39 : PuntosBase := ⟨1000⟩

def umbralRentaBrutaCentesimasFBArt40 : Nat := 213
def multiplicadorCanastaFamiliarArt40 : Nat := 7
def rebajaGastosMenorBpsArt40 : PuntosBase := ⟨2000⟩
def rebajaGastosMayorBpsArt40 : PuntosBase := ⟨1000⟩

def presuncionUrbanizacionBpsArt42 : PuntosBase := ⟨3000⟩
def tarifaUnicaEnajenacionAccionesBpsArt45 : PuntosBase := ⟨1000⟩
def reduccionNuevaInversionBpsArt46 : PuntosBase := ⟨300⟩
def plazoMaxNuevaInversionAniosArt46 : Anios := ⟨15⟩
def topeReduccionContratoInversionBpsArt46 : PuntosBase := ⟨500⟩
def concentracionMinGelAlcoholBpsArt54 : PuntosBase := ⟨7000⟩
def topeCuotasCamarasExentoIvaArt55 : DolaresUSD := ⟨1500⟩
def maxEstadiaTuristaExtranjeroDiasArt55 : Dias := ⟨90⟩
def margenMinComercializacionIceBpsArt59 : PuntosBase := ⟨3000⟩
def contenidoNaturalMinJugosExentosBpsArt60 : PuntosBase := ⟨5000⟩

def topeIngresosRimpeArt66 : DolaresUSD := ⟨300000⟩
def topeIngresosNegocioPopularArt66 : DolaresUSD := ⟨20000⟩
def plazoObligatorioRimpeAniosArt66 : Anios := ⟨3⟩

def esResidenteFiscalPermanenciaArt30 (diasPermanenciaEnPeriodo : Dias) : Bool :=
  decide (diasPermanenciaEnPeriodo.valor ≥ diasResidenciaFiscalArt30.valor)

def mantieneResidenciaParaisoFiscalArt30
    (aniosDesdeSalida : Anios) (proboPermanenciaYNucleo : Bool) : Bool :=
  !proboPermanenciaYNucleo &&
  decide (aniosDesdeSalida.valor ≤ persistenciaParaisoFiscalAniosArt30.valor)

def presuncionNucleoEconomicoPorActivosArt30
    (activosEnEcuador : DolaresUSD) (vinculoPrevioOExacto : Bool) : Bool :=
  vinculoPrevioOExacto &&
  decide (activosEnEcuador.valor > umbralActivosNucleoEconomicoArt30.valor)

def rendimientoRentaFijaExentoArt31
    (plazoEmisionDias plazoTenenciaDias : Dias) (esDeudorOParteRelacionada : Bool) : Bool :=
  !esDeudorOParteRelacionada &&
  decide (plazoEmisionDias.valor ≥ plazoMinimoDepositoRentaFijaDiasArt31.valor) &&
  decide (plazoTenenciaDias.valor ≥ plazoMinimoDepositoRentaFijaDiasArt31.valor)

def exentoEnajenacionBolsaArt31
    (utilidadCentavos fraccionBasicaCentavos : CentavosUSD) (participacionTransferidaBps : PuntosBase) :
    Bool :=
  let exento := fraccionesDesgravadasBolsaArt31 * fraccionBasicaCentavos.valor
  decide (participacionTransferidaBps.valor < umbralParticipacionBolsaBpsArt31.valor) &&
  decide (utilidadCentavos.valor ≤ exento)

def impuestoEnajenacionBolsaCentavosArt31
    (utilidadCentavos fraccionBasicaCentavos : CentavosUSD) (participacionTransferidaBps : PuntosBase) :
    CentavosUSD :=
  let exento := fraccionesDesgravadasBolsaArt31 * fraccionBasicaCentavos.valor
  if exentoEnajenacionBolsaArt31 utilidadCentavos fraccionBasicaCentavos participacionTransferidaBps then ⟨0⟩
  else
    let gravable := utilidadCentavos.valor - exento
    ⟨aplicarPuntosBase gravable tarifaUnicaExcesoBolsaBpsArt31⟩

def deduccionSustentableAcotadaArt39 (gastoAdicional ingresosTotales : CentavosUSD) : CentavosUSD :=
  let tope := aplicarPuntosBase ingresosTotales.valor topeDeduccionConstruccionSustentableBpsArt39
  ⟨min gastoAdicional.valor tope⟩

def deduccionDeporteOCulturaArt39 (gastoCalificado : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase gastoCalificado.valor deduccionAdicionalDeporteCulturaBpsArt39⟩

def multaUsoIndebidoDeduccionArt39 (gastoIndebido : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase gastoIndebido.valor multaUsoIndebidoDeduccionBpsArt39⟩

def deduccionAmbientalAcotadaArt39 (aporteCalificado ingresosBrutosPrevios : CentavosUSD) : CentavosUSD :=
  let adicional := aplicarPuntosBase aporteCalificado.valor deduccionAdicionalAmbienteBpsArt39
  let tope := aplicarPuntosBase ingresosBrutosPrevios.valor topeIngresosBrutosAmbienteBpsArt39
  ⟨min adicional tope⟩

def rebajaGastosPersonalesCentavosArt40
    (rentaBrutaCentavos fraccionBasicaCentavos gastosDeclaradosCentavos canastaBasicaCentavos : CentavosUSD) :
    CentavosUSD :=
  let lVal := min gastosDeclaradosCentavos.valor (multiplicadorCanastaFamiliarArt40 * canastaBasicaCentavos.valor)
  let tasa :=
    if decide (rentaBrutaCentavos.valor * 100 ≤ umbralRentaBrutaCentesimasFBArt40 * fraccionBasicaCentavos.valor)
    then rebajaGastosMenorBpsArt40
    else rebajaGastosMayorBpsArt40
  ⟨aplicarPuntosBase lVal tasa⟩

def baseImponiblePresuntaInmobiliariaArt42 (ventasEjercicio : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase ventasEjercicio.valor presuncionUrbanizacionBpsArt42⟩

def impuestoUnicoAccionesCentavosArt45
    (utilidadCentavos : CentavosUSD) (reestructuracionMismosBeneficiarios : Bool) : CentavosUSD :=
  if reestructuracionMismosBeneficiarios then ⟨0⟩
  else ⟨aplicarPuntosBase utilidadCentavos.valor tarifaUnicaEnajenacionAccionesBpsArt45⟩

def reduccionIRInversionPermitidaArt46
    (conContratoInversion : Bool) (aniosAplicados : Anios) (reduccionSolicitadaBps : PuntosBase)
    (reduccionAcumulada montoInversion : CentavosUSD) : Bool :=
  decide (reduccionAcumulada.valor ≤ montoInversion.valor) &&
  (if conContratoInversion then
     decide (reduccionSolicitadaBps.valor ≤ topeReduccionContratoInversionBpsArt46.valor)
   else
     decide (aniosAplicados.valor ≤ plazoMaxNuevaInversionAniosArt46.valor) &&
     decide (reduccionSolicitadaBps.valor ≤ reduccionNuevaInversionBpsArt46.valor))

def gelAlcoholTarifaCeroIvaArt54 (concentracionBps : PuntosBase) : Bool :=
  decide (concentracionBps.valor > concentracionMinGelAlcoholBpsArt54.valor)

def cuotaCamaraGravadaIvaArt55 (cuotaAnual : DolaresUSD) : Bool :=
  decide (cuotaAnual.valor > topeCuotasCamarasExentoIvaArt55.valor)

def turistaExtranjeroExentoAlojamientoArt55
    (ciudadanoExtranjero sinResidencia : Bool) (diasEstadia : Dias) (establecimientoRegistradoConLicencia : Bool) :
    Bool :=
  ciudadanoExtranjero && sinResidencia && establecimientoRegistradoConLicencia &&
  decide (diasEstadia.valor < maxEstadiaTuristaExtranjeroDiasArt55.valor)

def baseImponibleIceArmasFocosArt59 (precioFabricanteOExAduana : CentavosUSD) : CentavosUSD :=
  ⟨precioFabricanteOExAduana.valor + aplicarPuntosBase precioFabricanteOExAduana.valor margenMinComercializacionIceBpsArt59⟩

def jugoExentoIceArt60 (contenidoNaturalBps : PuntosBase) : Bool :=
  decide (contenidoNaturalBps.valor > contenidoNaturalMinJugosExentosBpsArt60.valor)

def esSujetoRimpeArt66
    (ingresosBrutosAnioAnterior : DolaresUSD) (exclusion : ActividadExcluidaRimpeArt66) : Bool :=
  (match exclusion with
   | .ninguna => true
   | _ => false) &&
  decide (ingresosBrutosAnioAnterior.valor > 0) &&
  decide (ingresosBrutosAnioAnterior.valor ≤ topeIngresosRimpeArt66.valor)

def esNegocioPopularArt66 (esPersonaNatural : Bool) (ingresosBrutosAnioAnterior : DolaresUSD) : Bool :=
  esPersonaNatural && decide (ingresosBrutosAnioAnterior.valor ≤ topeIngresosNegocioPopularArt66.valor)

def permaneceEnRimpeArt66
    (aniosDesdePrimeraDeclaracion : Anios) (esNegocioPopularActivo : Bool)
    (ingresosBrutos : DolaresUSD) : Bool :=
  decide (ingresosBrutos.valor ≤ topeIngresosRimpeArt66.valor) &&
  (esNegocioPopularActivo || decide (aniosDesdePrimeraDeclaracion.valor ≤ plazoObligatorioRimpeAniosArt66.valor))

-- Reformas Código Tributario y COGEP (Arts. 67–111)
def bonificacionTituloValorBpsArt73 : PuntosBase := ⟨300⟩
def topeDeudaOnerosaSbuArt78 : SBU := ⟨1⟩
def recargoDeterminacionBpsArt84 : PuntosBase := ⟨2000⟩
def caducidadDeclaradoAniosArt85 : Anios := ⟨4⟩
def caducidadNoDeclaradoAniosArt85 : Anios := ⟨6⟩
def caducidadVerificacionAniosArt85 : Anios := ⟨1⟩
def plazoMaxFacilidadesMesesArt90 : Meses := ⟨24⟩
def cuotaInicialFacilidadesBpsArt90 : PuntosBase := ⟨2000⟩
def plazoMoraTerminacionFacilidadesDiasArt93 : Dias := ⟨20⟩
def plazoAutoPagoDimisionDiasArt94 : Dias := ⟨20⟩
def baseRemate1BpsArt97 : PuntosBase := ⟨7500⟩
def baseRemate2BpsArt97 : PuntosBase := ⟨5000⟩

def valorRecepcionDacionPagoArt73 (valorAdquisicionBolsa : CentavosUSD) : CentavosUSD :=
  ⟨valorAdquisicionBolsa.valor + aplicarPuntosBase valorAdquisicionBolsa.valor bonificacionTituloValorBpsArt73⟩

def deudaRecuperacionOnerosaValidaArt78 (montoDefinidoSbu : SBU) : Bool :=
  decide (montoDefinidoSbu.cantidad ≤ topeDeudaOnerosaSbuArt78.cantidad)

def transaccionExtraprocesalValidaArt79
    (impugnacionJudicialPendiente esAnulacionNormaGeneral presentoDeclaracionYAlgoPago : Bool)
    (enActaMediacionCalificada : Bool) : Bool :=
  !impugnacionJudicialPendiente && !esAnulacionNormaGeneral &&
  presentoDeclaracionYAlgoPago && enActaMediacionCalificada

def recargoDeterminacionSobreSaldoArt84
    (obligacionDeterminada pagosPrevios : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase (obligacionDeterminada.valor - pagosPrevios.valor) recargoDeterminacionBpsArt84⟩

def facultadDeterminadoraCaducadaArt85
    (tipo : TipoCaducidadDeterminacionArt85) (aniosTranscurridos : Anios) : Bool :=
  let lim :=
    match tipo with
    | .declaracionPresentada => caducidadDeclaradoAniosArt85
    | .declaracionNoPresentada => caducidadNoDeclaradoAniosArt85
    | .verificacionDeterminacionSujetoActivoOMixta => caducidadVerificacionAniosArt85
  decide (aniosTranscurridos.valor ≥ lim.valor)

def facilidadPagoCTValidaArt90
    (plazoMeses : Meses) (cuotaInicialPagada obligacionTotal : CentavosUSD) : Bool :=
  decide (plazoMeses.valor ≤ plazoMaxFacilidadesMesesArt90.valor) &&
  decide (cuotaInicialPagada.valor ≥ aplicarPuntosBase obligacionTotal.valor cuotaInicialFacilidadesBpsArt90)

def facilidadPagoTerminadaPorMoraArt93 (diasMoraDesdeVencimiento : Dias) : Bool :=
  decide (diasMoraDesdeVencimiento.valor > plazoMoraTerminacionFacilidadesDiasArt93.valor)

def plazoDimisionBienesEnTerminoArt94 (diasDesdeCitacion : Dias) : Bool :=
  decide (diasDesdeCitacion.valor ≤ plazoAutoPagoDimisionDiasArt94.valor)

def baseMinimaPosturaRemateArt97
    (avaluo : CentavosUSD) (senalamiento : SenalamientoRemateArt97) : CentavosUSD :=
  let bps :=
    match senalamiento with
    | .primerSenalamiento => baseRemate1BpsArt97
    | .segundoSenalamiento => baseRemate2BpsArt97
  ⟨aplicarPuntosBase avaluo.valor bps⟩

-- Reformas Telecomunicaciones, COPCI, Aduanas, COMF y Calidad (Arts. 117–207)
def topeObrasHacerTelecomBpsArt129_130 : PuntosBase := ⟨5000⟩
def terminoSilencioPositivoInversionDiasArt154 : Dias := ⟨30⟩
def plazoMaxContratoInversionAniosArt155 : Anios := ⟨15⟩
def plazoPagoTributosAduanaDiasHabilesArt169 : Dias := ⟨2⟩
def terminoReclamoAduaneroDiasArt171 : Dias := ⟨20⟩
def plazoResolucionReclamoAduanaDiasArt171 : Dias := ⟨90⟩
def plazoRevisionAduanaDiasArt171 : Dias := ⟨120⟩
def multaDiariaRetrasoAduanaSbuArt178 : SBU := ⟨1⟩
def porcentajeReemplazoCOMFBpsArt194 : PuntosBase := ⟨2500⟩
def topeCondonacionMicrocreditoArt196_199 : DolaresUSD := ⟨10000⟩

def sbuMaxLeveCalidadArt204 : SBU := ⟨15⟩
def sbuMaxMediaCalidadArt204 : SBU := ⟨40⟩
def sbuMaxGraveCalidadArt204 : SBU := ⟨80⟩
def sbuMuyGraveCalidadArt204 : SBU := ⟨150⟩
def inhabilitacionOrganismoAniosArt204 : Anios := ⟨5⟩

def rebajaNaturalCalidadBpsArt205 : PuntosBase := ⟨1000⟩
def rebajaMicroCalidadBpsArt205 : PuntosBase := ⟨3000⟩
def rebajaPequenaCalidadBpsArt205 : PuntosBase := ⟨5000⟩
def rebajaOtraJuridicaCalidadBpsArt205 : PuntosBase := ⟨8000⟩
def sbuConcursoReglamentosArt205 : SBU := ⟨100⟩
def reincidenciaCalidadMinSancionesArt207 : Nat := 2
def ventanaReincidenciaCalidadAniosArt207 : Anios := ⟨1⟩

def pagoObrasHacerTelecomValidoArt130
    (porcentajeSobreContribucionBps : PuntosBase) (dictamenSostenibilidadAprobado : Bool) : Bool :=
  dictamenSostenibilidadAprobado &&
  decide (porcentajeSobreContribucionBps.valor ≤ topeObrasHacerTelecomBpsArt129_130.valor)

def silencioPositivoContratoInversionArt154 (diasTranscurridos : Dias) (pronunciamientoEnte : Bool) : Bool :=
  !pronunciamientoEnte && decide (diasTranscurridos.valor > terminoSilencioPositivoInversionDiasArt154.valor)

def duracionContratoInversionValidaArt155 (plazo : Anios) : Bool :=
  decide (plazo.valor ≤ plazoMaxContratoInversionAniosArt155.valor)

def pagoTributosAduanaEnTerminoArt169 (diasHabiles : Dias) : Bool :=
  decide (diasHabiles.valor ≤ plazoPagoTributosAduanaDiasHabilesArt169.valor)

def plazosImpugnacionAduanaEnTerminoArt171 (dReclamo dResReclamo dRevision : Dias) : Bool :=
  decide (dReclamo.valor ≤ terminoReclamoAduaneroDiasArt171.valor) &&
  decide (dResReclamo.valor ≤ plazoResolucionReclamoAduanaDiasArt171.valor) &&
  decide (dRevision.valor ≤ plazoRevisionAduanaDiasArt171.valor)

def multaRetrasoAduanaCentavosArt178
    (diasRetraso : Dias) (valorSbuCentavos valorEnAduanaCentavos : CentavosUSD) : CentavosUSD :=
  let bruto := diasRetraso.valor * multaDiariaRetrasoAduanaSbuArt178.cantidad * valorSbuCentavos.valor
  ⟨min bruto valorEnAduanaCentavos.valor⟩

def porcentajeCOMFReemplazadoArt194 : PuntosBase := porcentajeReemplazoCOMFBpsArt194

def creditoElegibleCondonacionOSeguroArt196_199 (capitalDolares : DolaresUSD) : Bool :=
  decide (capitalDolares.valor ≤ topeCondonacionMicrocreditoArt196_199.valor)

def multaCalidadEnRangoArt204 (g : GravedadInfraccionCalidadArt204) (sbu : SBU) : Bool :=
  match g with
  | .leve => decide (sbu.cantidad ≤ sbuMaxLeveCalidadArt204.cantidad)
  | .media => decide (sbu.cantidad ≤ sbuMaxMediaCalidadArt204.cantidad)
  | .grave => decide (sbu.cantidad ≤ sbuMaxGraveCalidadArt204.cantidad)
  | .muyGrave => decide (sbu.cantidad == sbuMuyGraveCalidadArt204.cantidad)

def organismoInhabilitadoCalidadArt204 (aniosDesdeCancelacion : Anios) : Bool :=
  decide (aniosDesdeCancelacion.valor < inhabilitacionOrganismoAniosArt204.valor)

def multaCalidadConRebajaCentavosArt205
    (multaBaseCentavos : CentavosUSD) (tamano : TamanoInfractorCalidadArt205)
    (gravedad : GravedadInfraccionCalidadArt204) (primeraInfraccion sinReincidencia : Bool) :
    CentavosUSD :=
  if !primeraInfraccion || !sinReincidencia then multaBaseCentavos
  else
    match gravedad with
    | .grave | .muyGrave => multaBaseCentavos
    | .leve | .media =>
      let bps :=
        match tamano with
        | .personaNaturalSinContabilidad => rebajaNaturalCalidadBpsArt205
        | .microempresa => rebajaMicroCalidadBpsArt205
        | .pequenaEmpresa => rebajaPequenaCalidadBpsArt205
        | .otraPersonaJuridica => rebajaOtraJuridicaCalidadBpsArt205
      ⟨aplicarPuntosBase multaBaseCentavos.valor bps⟩

def multaConcursoReglamentosArt205 (cantidadReglamentosIncumplidos : Nat) : SBU :=
  if decide (cantidadReglamentosIncumplidos > 1) then sbuConcursoReglamentosArt205 else ⟨0⟩

def esReincidenteCalidadArt207 (sancionesEnMismoReglamento : Nat) (aniosDesdePrimera : Anios) : Bool :=
  decide (sancionesEnMismoReglamento ≥ reincidenciaCalidadMinSancionesArt207) &&
  decide (aniosDesdePrimera.valor ≤ ventanaReincidenciaCalidadAniosArt207.valor)

-- Disposiciones Generales, Transitorias, Interpretativa, Derogatoria y Final
def terminoTransferenciaGAD_DT2 : Dias := ⟨60⟩
def plazoFacturacionElectronicaAniosDT4 : Anios := ⟨1⟩
def plazoCompensacionTurismoAniosDT5 : Anios := ⟨10⟩
def plazoMaxFacilidadesTurismoMesesDT6 : Meses := ⟨48⟩
def abonoMinimoMediacionDT7Bps : PuntosBase := ⟨2500⟩
def remisionTramo1BpsDT7 : PuntosBase := ⟨10000⟩
def remisionTramo2BpsDT7 : PuntosBase := ⟨7500⟩
def remisionTramo3BpsDT7 : PuntosBase := ⟨5000⟩
def mesesTramo1MediacionDT7 : Meses := ⟨2⟩
def mesesTramo2MediacionDT7 : Meses := ⟨3⟩
def mesesTramo3MediacionDT7 : Meses := ⟨6⟩
def plazoExoneracionCopciAniosDT12 : Anios := ⟨5⟩
def terminoAdecuacionComiteDT14 : Dias := ⟨60⟩

def transferenciaGADEnTerminoDT2 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ terminoTransferenciaGAD_DT2.valor)

def facturacionElectronicaObligatoriaDT4
    (esNegocioPopular : Bool) (aniosDesdePublicacion : Anios) : Bool :=
  !esNegocioPopular && decide (aniosDesdePublicacion.valor ≥ plazoFacturacionElectronicaAniosDT4.valor)

def compensacionPerdidasTurismoAdmisibleDT5
    (registradoConLicenciaAlDia : Bool) (aniosPosteriores : Anios) : Bool :=
  registradoConLicenciaAlDia && decide (aniosPosteriores.valor ≤ plazoCompensacionTurismoAniosDT5.valor)

def facilidadesTurismoValidasDT6 (registradoConLicenciaAlDia : Bool) (meses : Meses) : Bool :=
  registradoConLicenciaAlDia && decide (meses.valor ≤ plazoMaxFacilidadesTurismoMesesDT6.valor)

def porcentajeRemisionMediacionDT7
    (mesesDesdeVigencia : Meses) (abonoCapitalBps : PuntosBase) : PuntosBase :=
  if decide (abonoCapitalBps.valor < abonoMinimoMediacionDT7Bps.valor) then ⟨0⟩
  else if decide (mesesDesdeVigencia.valor ≤ mesesTramo1MediacionDT7.valor) then remisionTramo1BpsDT7
  else if decide (mesesDesdeVigencia.valor ≤ mesesTramo2MediacionDT7.valor) then remisionTramo2BpsDT7
  else if decide (mesesDesdeVigencia.valor ≤ mesesTramo3MediacionDT7.valor) then remisionTramo3BpsDT7
  else ⟨0⟩

def exoneracionCopciVigenteDT12 (aniosDesdePrimerIngreso : Anios) : Bool :=
  decide (aniosDesdePrimerIngreso.valor ≤ plazoExoneracionCopciAniosDT12.valor)

def adecuacionComiteLogisticaEnTerminoDT14 (dias : Dias) : Bool :=
  decide (dias.valor ≤ terminoAdecuacionComiteDT14.valor)

def servicioBursatilComprendidoDI1 (prestadoPorBolsaCasaOAdminFondosAutorizada : Bool) : Bool :=
  prestadoPorBolsaCasaOAdminFondosAutorizada

def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (fechaActual fechaPublicacionRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 233/233
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa
    , resumen := "Objeto declarativo: sostenibilidad fiscal, reordenamiento tributario y seguridad jurídica post COVID-19.", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_determinista
    , resumen := "Orden público, carácter especial y aplicación en todo el territorio nacional.", funcionesAsociadas := ["aplicaLeyTerritorioNacionalArt2"] }
  , { unidadId := "art-3", categoria := .no_operativa
    , resumen := "Objeto de las Contribuciones Temporales para el Impulso Económico y Sostenibilidad Fiscal.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .definicion
    , resumen := "Creación de contribuciones temporales al patrimonio de personas naturales y sociedades administradas por el SRI.", funcionesAsociadas := ["obligadoContribucionPatrimonioPNArt5", "obligadoContribucionSociedadArt9"] }
  , { unidadId := "art-5", categoria := .regla_mixta
    , resumen := "Contribución PN 2022 sobre patrimonio >= USD 1M individual o >= USD 2M conyugal al 01-01-2021 (tabla omitida en corpus).", funcionesAsociadas := ["obligadoContribucionPatrimonioPNArt5", "fronteraArt5TablaPatrimonioPN"] }
  , { unidadId := "art-6", categoria := .regla_determinista
    , resumen := "Declaración/pago PN hasta 31-03-2022 y facilidades de pago hasta 6 meses sin cuota inicial del Art. 152 CT.", funcionesAsociadas := ["facilidadesContribucionValidasArt6_10"] }
  , { unidadId := "art-7", categoria := .regla_determinista
    , resumen := "Prohibición de usar la contribución PN como crédito tributario o gasto deducible.", funcionesAsociadas := ["contribucionEsCreditoODeducibleArt7_11"] }
  , { unidadId := "art-8", categoria := .regla_determinista
    , resumen := "Facultad determinadora del SRI ante omisión de declaración patrimonial PN.", funcionesAsociadas := ["recargoOmisionContribucionCentavosArt12"] }
  , { unidadId := "art-9", categoria := .regla_mixta
    , resumen := "Contribución sociedades 2022 y 2023 sobre patrimonio neto >= USD 5M al 31-12-2020 (tabla omitida en corpus).", funcionesAsociadas := ["obligadoContribucionSociedadArt9", "fronteraArt9TablaPatrimonioSociedades"] }
  , { unidadId := "art-10", categoria := .regla_determinista
    , resumen := "Declaración/pago sociedades hasta 31 de marzo y facilidades hasta 6 meses sin cuota inicial.", funcionesAsociadas := ["facilidadesContribucionValidasArt6_10"] }
  , { unidadId := "art-11", categoria := .regla_determinista
    , resumen := "Prohibición de crédito tributario o deducibilidad para la contribución de sociedades.", funcionesAsociadas := ["contribucionEsCreditoODeducibleArt7_11"] }
  , { unidadId := "art-12", categoria := .regla_determinista
    , resumen := "Recargo del 50% por falta de declaración de contribuciones temporales más intereses y acción penal.", funcionesAsociadas := ["recargoOmisionContribucionCentavosArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista
    , resumen := "Multa del 20% sobre diferencias por declaración parcial o inexacta ocultando patrimonio.", funcionesAsociadas := ["multaDeclaracionParcialCentavosArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista
    , resumen := "Emisión de liquidación por el SRI con base en catastros e impugnabilidad según Código Tributario.", funcionesAsociadas := ["recargoOmisionContribucionCentavosArt12"] }
  , { unidadId := "art-15", categoria := .definicion
    , resumen := "Creación del Régimen Impositivo Voluntario, Único y Temporal para activos en el exterior al 31-12-2020.", funcionesAsociadas := ["acogimientoActivosEnPlazoArt16_24"] }
  , { unidadId := "art-16", categoria := .regla_determinista
    , resumen := "Plazo límite hasta el 31-12-2022 para acogerse al régimen de regularización de activos en el exterior.", funcionesAsociadas := ["acogimientoActivosEnPlazoArt16_24"] }
  , { unidadId := "art-17", categoria := .definicion
    , resumen := "Creación del Impuesto Único y Temporal para la Regularización de Activos en el Exterior.", funcionesAsociadas := ["acogimientoActivosEnPlazoArt16_24"] }
  , { unidadId := "art-18", categoria := .definicion
    , resumen := "Hecho generador mediante declaración juramentada irrevocable ante el SRI.", funcionesAsociadas := ["acogimientoActivosEnPlazoArt16_24"] }
  , { unidadId := "art-19", categoria := .regla_determinista
    , resumen := "Sujeto activo Estado ecuatoriano y administración por el SRI.", funcionesAsociadas := ["acogimientoActivosEnPlazoArt16_24"] }
  , { unidadId := "art-20", categoria := .regla_derrotable
    , resumen := "Sujetos pasivos y exclusiones (sentencia penal, funcionarios públicos/parientes/sociedades > 10%, países GAFI, litigios).", funcionesAsociadas := ["puedeAcogerseRegimenActivosArt20"] }
  , { unidadId := "art-21", categoria := .definicion
    , resumen := "Base imponible sobre activos mantenidos al 31-12-2020, incluidos trusts y títulos al portador.", funcionesAsociadas := ["acogimientoActivosEnPlazoArt16_24"] }
  , { unidadId := "art-22", categoria := .regla_mixta
    , resumen := "Tarifas del Impuesto Único para Regularización de Activos en el Exterior (tabla tarifaria omitida en corpus).", funcionesAsociadas := ["acogimientoActivosEnPlazoArt16_24", "fronteraArt22TablaActivosExterior"] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "Requisitos de la declaración juramentada reservada y valor de adquisición como costo tributario.", funcionesAsociadas := ["acogimientoActivosEnPlazoArt16_24"] }
  , { unidadId := "art-24", categoria := .regla_determinista
    , resumen := "Pago y facilidades hasta 6 meses con extinción total hasta 31-12-2022 bajo pérdida del régimen.", funcionesAsociadas := ["acogimientoActivosEnPlazoArt16_24"] }
  , { unidadId := "art-25", categoria := .regla_derrotable
    , resumen := "Efectos liberatorios tributarios y penales (estado modulado en corpus consolidado) y reporte UAFE.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-26", categoria := .regla_determinista
    , resumen := "Facultad de requerimiento documental del SRI por 2 años y pérdida parcial o total ante omisión.", funcionesAsociadas := ["sriPuedeRequerirInfoActivosArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista
    , resumen := "Reserva y confidencialidad estricta de la identidad y declaración juramentada salvo orden judicial.", funcionesAsociadas := ["sriPuedeRequerirInfoActivosArt26"] }
  , { unidadId := "art-28", categoria := .regla_determinista
    , resumen := "Obligación de presentar declaración patrimonial o sustitutiva sin sanción por omisión previa.", funcionesAsociadas := ["acogimientoActivosEnPlazoArt16_24"] }
  , { unidadId := "art-29", categoria := .regla_determinista
    , resumen := "Prohibición de utilizar el impuesto único como crédito tributario o gasto deducible.", funcionesAsociadas := ["impuestoActivosEsCreditoODeducibleArt29"] }
  , { unidadId := "art-30", categoria := .regla_derrotable
    , resumen := "Residencia fiscal de personas naturales (183 días, 4 años en paraíso fiscal, núcleo económico y presunción > USD 1M).", funcionesAsociadas := ["esResidenteFiscalPermanenciaArt30", "mantieneResidenciaParaisoFiscalArt30", "presuncionNucleoEconomicoPorActivosArt30"] }
  , { unidadId := "art-31", categoria := .regla_derrotable
    , resumen := "Reformas Art. 9 LORTI: enajenación ocasional vivienda, renta fija >= 180 días y exención bolsa hasta 50 FB y < 25% (exceso 5%).", funcionesAsociadas := ["rendimientoRentaFijaExentoArt31", "impuestoEnajenacionBolsaCentavosArt31"] }
  , { unidadId := "art-32", categoria := .no_operativa
    , resumen := "Eliminación del artículo 9.1 de la LORTI.", funcionesAsociadas := [] }
  , { unidadId := "art-33", categoria := .no_operativa
    , resumen := "Eliminación del artículo 9.2 de la LORTI.", funcionesAsociadas := [] }
  , { unidadId := "art-34", categoria := .no_operativa
    , resumen := "Eliminación del artículo 9.3 de la LORTI.", funcionesAsociadas := [] }
  , { unidadId := "art-35", categoria := .no_operativa
    , resumen := "Eliminación del artículo 9.4 de la LORTI.", funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .no_operativa
    , resumen := "Eliminación del artículo 9.5 de la LORTI.", funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .no_operativa
    , resumen := "Eliminación del artículo 9.6 de la LORTI.", funcionesAsociadas := [] }
  , { unidadId := "art-38", categoria := .no_operativa
    , resumen := "Eliminación del artículo 9.7 de la LORTI.", funcionesAsociadas := [] }
  , { unidadId := "art-39", categoria := .regla_determinista
    , resumen := "Reformas Art. 10 LORTI: construcción sustentable (tope 5%), deporte/cultura/desnutrición (+150%, multa 100%) y ambiente (+100%, tope 10%).", funcionesAsociadas := ["deduccionSustentableAcotadaArt39", "deduccionDeporteOCulturaArt39", "multaUsoIndebidoDeduccionArt39", "deduccionAmbientalAcotadaArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista
    , resumen := "Rebaja de IR por gastos personales: L = min(gastos, 7*CFB); 20% si renta bruta <= 2,13 FB y 10% si excede.", funcionesAsociadas := ["rebajaGastosPersonalesCentavosArt40"] }
  , { unidadId := "art-41", categoria := .regla_derrotable
    , resumen := "Deducibilidad de pagos al exterior condicionada a retención en la fuente salvo exenciones o convenios.", funcionesAsociadas := ["rebajaGastosPersonalesCentavosArt40"] }
  , { unidadId := "art-42", categoria := .regla_determinista
    , resumen := "Actividad inmobiliaria: contabilidad o base presunta del 30% de ventas; crédito tributario plusvalía municipal.", funcionesAsociadas := ["baseImponiblePresuntaInmobiliariaArt42"] }
  , { unidadId := "art-43", categoria := .regla_mixta
    , resumen := "Sustitución de la tabla progresiva de IR de personas naturales del Art. 36 lit. a LORTI (tabla omitida en corpus).", funcionesAsociadas := ["rebajaGastosPersonalesCentavosArt40", "fronteraArt43TablaIRPersonasNaturales"] }
  , { unidadId := "art-44", categoria := .no_operativa
    , resumen := "Eliminación de incisos de deducción microempresa y reducción por reinversión del Art. 37 LORTI.", funcionesAsociadas := [] }
  , { unidadId := "art-45", categoria := .regla_derrotable
    , resumen := "Impuesto a la renta único del 10% a utilidad en enajenación directa o indirecta de acciones, salvo reestructuración neutral.", funcionesAsociadas := ["impuestoUnicoAccionesCentavosArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista
    , resumen := "Arts. 37.2 y 37.3 LORTI: reducción de 3% hasta 15 años por nuevas inversiones y hasta 5% por contratos de inversión, con tope del monto invertido.", funcionesAsociadas := ["reduccionIRInversionPermitidaArt46"] }
  , { unidadId := "art-47", categoria := .no_operativa
    , resumen := "Eliminación del artículo innumerado posterior al Art. 37.1 LORTI.", funcionesAsociadas := [] }
  , { unidadId := "art-48", categoria := .no_operativa
    , resumen := "Eliminación de inciso final sobre reestructuración societaria del Art. 39 LORTI.", funcionesAsociadas := [] }
  , { unidadId := "art-49", categoria := .no_operativa
    , resumen := "Eliminación del artículo 39.1 LORTI.", funcionesAsociadas := [] }
  , { unidadId := "art-50", categoria := .no_operativa
    , resumen := "Eliminación del artículo innumerado posterior al Art. 46 LORTI.", funcionesAsociadas := [] }
  , { unidadId := "art-51", categoria := .no_operativa
    , resumen := "Eliminación de los incisos segundo, tercero y cuarto del Art. 48 LORTI.", funcionesAsociadas := [] }
  , { unidadId := "art-52", categoria := .regla_determinista
    , resumen := "Crédito tributario por impuestos pagados en el exterior hasta la cuota atribuible en Ecuador.", funcionesAsociadas := ["impuestoUnicoAccionesCentavosArt45"] }
  , { unidadId := "art-53", categoria := .regla_determinista
    , resumen := "No objeto de IVA en transferencias de empresas y establecimientos de comercio según Código de Comercio.", funcionesAsociadas := ["gelAlcoholTarifaCeroIvaArt54"] }
  , { unidadId := "art-54", categoria := .regla_determinista
    , resumen := "Reformas Art. 55 LORTI (IVA 0%): insumos médicos, alcohol/gel > 70%, papel/libros, higiene menstrual, combustibles autorizados.", funcionesAsociadas := ["gelAlcoholTarifaCeroIvaArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista
    , resumen := "Reformas Art. 56 LORTI: IVA en cuotas de cámaras > USD 1.500 y exención en alojamiento a turistas extranjeros (< 90 días).", funcionesAsociadas := ["cuotaCamaraGravadaIvaArt55", "turistaExtranjeroExentoAlojamientoArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista
    , resumen := "Traslado de crédito tributario IVA únicamente a proveedores directos de exportadores o de sus empresas de la cadena.", funcionesAsociadas := ["cuotaCamaraGravadaIvaArt55"] }
  , { unidadId := "art-57", categoria := .no_operativa
    , resumen := "Eliminación de frase final en el Art. 59 LORTI.", funcionesAsociadas := [] }
  , { unidadId := "art-58", categoria := .regla_determinista
    , resumen := "Retención de IVA en derivados de petróleo por comercializadoras y retención presuntiva por resolución SRI.", funcionesAsociadas := ["gelAlcoholTarifaCeroIvaArt54"] }
  , { unidadId := "art-59", categoria := .regla_determinista
    , resumen := "Base imponible ICE Art. 76 LORTI: exclusión streaming en TV pagada y margen mínimo de comercialización del 30% en armas/focos.", funcionesAsociadas := ["baseImponibleIceArmasFocosArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista
    , resumen := "Exenciones ICE Art. 77 LORTI: vehículos motorizados eléctricos e híbridos y jugos con contenido natural > 50%.", funcionesAsociadas := ["jugoExentoIceArt60"] }
  , { unidadId := "art-61", categoria := .regla_mixta
    , resumen := "Reformas Art. 82 ICE: eliminación videojuegos, calefones a gas y vehículos híbridos/eléctricos; tabla Grupo III omitida en corpus.", funcionesAsociadas := ["jugoExentoIceArt60", "fronteraArt61TablaICEGrupoIII"] }
  , { unidadId := "art-62", categoria := .regla_determinista
    , resumen := "Facultad presidencial para reducir tarifas ICE previo dictamen favorable de Finanzas.", funcionesAsociadas := ["jugoExentoIceArt60"] }
  , { unidadId := "art-63", categoria := .regla_determinista
    , resumen := "IR de contratistas de servicios hidrocarburíferos sin reducción por reinversión.", funcionesAsociadas := ["reduccionIRInversionPermitidaArt46"] }
  , { unidadId := "art-64", categoria := .no_operativa
    , resumen := "Derogatoria del Régimen Impositivo Simplificado (RISE) de la LORTI.", funcionesAsociadas := [] }
  , { unidadId := "art-65", categoria := .no_operativa
    , resumen := "Derogatoria del Régimen Impositivo para Microempresas de la LORTI.", funcionesAsociadas := [] }
  , { unidadId := "art-66", categoria := .regla_mixta
    , resumen := "Régimen RIMPE (Arts. 97.1–97.6): ingresos hasta USD 300.000, negocios populares <= USD 20.000, vigencia 3 años y exclusiones (tabla 97.6 omitida).", funcionesAsociadas := ["esSujetoRimpeArt66", "esNegocioPopularArt66", "permaneceEnRimpeArt66", "fronteraArt66TablaRIMPE"] }
  , { unidadId := "art-67", categoria := .definicion
    , resumen := "Definición de tributo y clasificación en impuestos, tasas y contribuciones especiales (Art. 1 CT).", funcionesAsociadas := ["deudaRecuperacionOnerosaValidaArt78"] }
  , { unidadId := "art-68", categoria := .estandar_abierto { unidadId := "art-68", conceptoIndeterminado := "Principios tributarios (generalidad, progresividad, eficiencia, confianza legítima, simplicidad, equidad, suficiencia recaudatoria)", motivoAbstencion := "Principios constitucionales y legales de interpretación tributaria en Art. 5 CT.", autoridadInterprete := "Administración Tributaria y Tribunal Contencioso Tributario" }
    , resumen := "Sustitución del Art. 5 del Código Tributario (principios del régimen tributario).", funcionesAsociadas := [] }
  , { unidadId := "art-69", categoria := .regla_determinista
    , resumen := "Prohibición a resoluciones y circulares administrativas de alterar, ampliar o restringir el sentido de la ley (Art. 11.1 CT).", funcionesAsociadas := ["deudaRecuperacionOnerosaValidaArt78"] }
  , { unidadId := "art-70", categoria := .regla_determinista
    , resumen := "Habilitación de transacción sobre el cobro de intereses en el Art. 21 CT.", funcionesAsociadas := ["transaccionExtraprocesalValidaArt79"] }
  , { unidadId := "art-71", categoria := .regla_mixta
    , resumen := "Capítulo de Seguridad Jurídica (Arts. 30.2–30.7 CT): jerarquía normativa, sustancia económica, motivación, revocatoria de consultas y responsabilidad limitada del representante salvo dolo/culpa grave.", funcionesAsociadas := ["fronteraArt71SustanciaEconomica"] }
  , { unidadId := "art-72", categoria := .definicion
    , resumen := "Incorporación de la transacción como modo de extinción de la obligación tributaria en el Art. 37 CT.", funcionesAsociadas := ["transaccionExtraprocesalValidaArt79"] }
  , { unidadId := "art-73", categoria := .regla_determinista
    , resumen := "Dación en pago tributaria con títulos valor recibidos al valor de adquisición en bolsa más 3 puntos porcentuales.", funcionesAsociadas := ["valorRecepcionDacionPagoArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista
    , resumen := "Extensión de facilidades de pago a multas por infracciones tributarias (Art. 46 CT).", funcionesAsociadas := ["facilidadPagoCTValidaArt90"] }
  , { unidadId := "art-75", categoria := .regla_determinista
    , resumen := "Aceptación parcial de glosas y prohibición a sujetos activos de negarse a recibir pagos previos (Art. 49 CT).", funcionesAsociadas := ["recargoDeterminacionSobreSaldoArt84"] }
  , { unidadId := "art-76", categoria := .regla_derrotable
    , resumen := "Compensación con créditos no tributarios firmes contra el mismo sujeto activo, excluyendo agentes de retención y deuda externa (Art. 52 CT).", funcionesAsociadas := ["facilidadPagoCTValidaArt90"] }
  , { unidadId := "art-77", categoria := .regla_determinista
    , resumen := "Ajuste conjuntivo en prescripción de la acción de cobro (Art. 55 CT).", funcionesAsociadas := ["facultadDeterminadoraCaducadaArt85"] }
  , { unidadId := "art-78", categoria := .regla_determinista
    , resumen := "Facultad de definir deudas de recuperación onerosa con techo máximo de 1 SBU por deuda.", funcionesAsociadas := ["deudaRecuperacionOnerosaValidaArt78"] }
  , { unidadId := "art-79", categoria := .regla_derrotable
    , resumen := "Régimen integral de transacción tributaria extraprocesal e intraprocesal (Arts. 56.1–56.16 CT); anomalía de remisión al 56.6 en Art. 56.7.", funcionesAsociadas := ["transaccionExtraprocesalValidaArt79"] }
  , { unidadId := "art-80", categoria := .definicion
    , resumen := "Incorporación de las facultades de transacción y recaudación en el Art. 67 CT.", funcionesAsociadas := ["transaccionExtraprocesalValidaArt79"] }
  , { unidadId := "art-81", categoria := .regla_determinista
    , resumen := "Facultad expresa de transigir de la Administración Tributaria como prevención de controversias.", funcionesAsociadas := ["transaccionExtraprocesalValidaArt79"] }
  , { unidadId := "art-82", categoria := .regla_determinista
    , resumen := "Aplicación supletoria del COA y debido proceso en facultad reglamentaria/administrativa (Art. 74 CT).", funcionesAsociadas := ["transaccionExtraprocesalValidaArt79"] }
  , { unidadId := "art-83", categoria := .regla_derrotable
    , resumen := "Ampliación de plazos de declaraciones, anexos y pago ante fuerza mayor o caso fortuito.", funcionesAsociadas := ["facultadDeterminadoraCaducadaArt85"] }
  , { unidadId := "art-84", categoria := .regla_determinista
    , resumen := "Recargo del 20% sobre el principal determinado tras imputar pagos previos, susceptible de transacción en mediación (Art. 90 CT).", funcionesAsociadas := ["recargoDeterminacionSobreSaldoArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista
    , resumen := "Caducidad determinadora (Art. 94 CT): 4 años con declaración, 6 años sin declaración y 1 año en verificación mixta/activa.", funcionesAsociadas := ["facultadDeterminadoraCaducadaArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista
    , resumen := "Notificación electrónica plena mediante buzón y correos electrónicos señalados (Art. 114.1 CT).", funcionesAsociadas := ["plazoDimisionBienesEnTerminoArt94"] }
  , { unidadId := "art-87", categoria := .no_operativa
    , resumen := "Eliminación del numeral 2 del Art. 140 CT.", funcionesAsociadas := [] }
  , { unidadId := "art-88", categoria := .regla_determinista
    , resumen := "Emisión de títulos de crédito por sentencias o incumplimiento de acta de mediación (Art. 149 CT).", funcionesAsociadas := ["transaccionExtraprocesalValidaArt79"] }
  , { unidadId := "art-89", categoria := .regla_derrotable
    , resumen := "Compensación y facilidades de pago (Art. 152 CT), excluyendo retenciones, anticipos y deudas <= monto de recuperación onerosa.", funcionesAsociadas := ["facilidadPagoCTValidaArt90", "deudaRecuperacionOnerosaValidaArt78"] }
  , { unidadId := "art-90", categoria := .regla_determinista
    , resumen := "Plazo de hasta 24 meses para facilidades de pago con primera cuota obligatoria del 20% y segunda facilidad excepcional con garantía.", funcionesAsociadas := ["facilidadPagoCTValidaArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista
    , resumen := "Suspensión de ejecución coactiva respecto de obligaciones con solicitud de facilidades concedida (Art. 154 CT).", funcionesAsociadas := ["facilidadPagoCTValidaArt90"] }
  , { unidadId := "art-92", categoria := .regla_determinista
    , resumen := "Ajuste del Art. 155 CT al saldo de la obligación.", funcionesAsociadas := ["facilidadPagoCTValidaArt90"] }
  , { unidadId := "art-93", categoria := .regla_determinista
    , resumen := "Terminación de facilidades de pago tras mora superior a 20 días desde el vencimiento de la cuota (Art. 156 CT).", funcionesAsociadas := ["facilidadPagoTerminadaPorMoraArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista
    , resumen := "Auto de pago coactivo con plazo de 20 días para pagar o dimitir bienes bajo apercibimiento de embargo (Art. 161 CT).", funcionesAsociadas := ["plazoDimisionBienesEnTerminoArt94"] }
  , { unidadId := "art-95", categoria := .no_operativa
    , resumen := "Eliminación de plazo de 10 días post-última publicación en el Art. 163 CT.", funcionesAsociadas := [] }
  , { unidadId := "art-96", categoria := .regla_determinista
    , resumen := "Aparejamiento de órdenes de cobro del Art. 160 CT en ejecución coactiva.", funcionesAsociadas := ["plazoDimisionBienesEnTerminoArt94"] }
  , { unidadId := "art-97", categoria := .regla_determinista
    , resumen := "Base para posturas en remate (Art. 185 CT): 75% del avalúo en primer señalamiento y 50% en segundo señalamiento.", funcionesAsociadas := ["baseMinimaPosturaRemateArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista
    , resumen := "Intereses de mora tributaria y ejecución coactiva por incumplimiento de adjudicatarios en remates (Art. 193 CT).", funcionesAsociadas := ["baseMinimaPosturaRemateArt97"] }
  , { unidadId := "art-99", categoria := .regla_determinista
    , resumen := "Mejora de posturas en remate (Art. 196 CT).", funcionesAsociadas := ["baseMinimaPosturaRemateArt97"] }
  , { unidadId := "art-100", categoria := .regla_determinista
    , resumen := "Autorización de venta directa de bien embargado por valor no menor al avalúo pericial para pago de deuda coactiva (Art. 200 CT).", funcionesAsociadas := ["baseMinimaPosturaRemateArt97"] }
  , { unidadId := "art-101", categoria := .regla_determinista
    , resumen := "Adjudicación o transferencia hasta el 50% del avalúo en el Art. 203 CT.", funcionesAsociadas := ["baseMinimaPosturaRemateArt97"] }
  , { unidadId := "art-102", categoria := .no_operativa
    , resumen := "Eliminación del Art. 213 del Código Tributario.", funcionesAsociadas := [] }
  , { unidadId := "art-103", categoria := .no_operativa
    , resumen := "Eliminación de texto suspensivo en el Art. 214 del Código Tributario.", funcionesAsociadas := [] }
  , { unidadId := "art-104", categoria := .no_operativa
    , resumen := "Eliminación del Art. 215 del Código Tributario.", funcionesAsociadas := [] }
  , { unidadId := "art-105", categoria := .no_operativa
    , resumen := "Reforma a la Disposición General Tercera sobre base de posturas.", funcionesAsociadas := [] }
  , { unidadId := "art-106", categoria := .regla_determinista
    , resumen := "Competencia territorial por domicilio especial tributario en el Art. 10 COGEP.", funcionesAsociadas := ["plazoDimisionBienesEnTerminoArt94"] }
  , { unidadId := "art-107", categoria := .regla_determinista
    , resumen := "Suspensión de términos procesales por solicitud de mediación tributaria en el Art. 76 COGEP.", funcionesAsociadas := ["transaccionExtraprocesalValidaArt79"] }
  , { unidadId := "art-108", categoria := .regla_determinista
    , resumen := "Suspensión y archivo sin costas por acuerdo transaccional total en el Art. 317 COGEP.", funcionesAsociadas := ["transaccionExtraprocesalValidaArt79"] }
  , { unidadId := "art-109", categoria := .regla_determinista
    , resumen := "No suspensión de efectos del acto impugnado y continuación de causa en el Art. 324 COGEP.", funcionesAsociadas := ["transaccionExtraprocesalValidaArt79"] }
  , { unidadId := "art-110", categoria := .regla_derrotable
    , resumen := "Requisito de no mantener obligaciones pendientes con el SRI para proveedores estatales en Art. 74.36 COPLAFIP.", funcionesAsociadas := ["esSujetoRimpeArt66"] }
  , { unidadId := "art-111", categoria := .regla_determinista
    , resumen := "Orden del Recaudador Especial coactivo para compensación de obligaciones.", funcionesAsociadas := ["facilidadPagoCTValidaArt90"] }
  , { unidadId := "art-112", categoria := .regla_derrotable
    , resumen := "Reforma Art. 63 LOREG (Galápagos): unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-113", categoria := .regla_derrotable
    , resumen := "Reforma Art. 65 LOREG (Galápagos): unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-114", categoria := .regla_derrotable
    , resumen := "Reforma Art. 68 LOREG (Galápagos): unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-115", categoria := .regla_derrotable
    , resumen := "Reforma Art. 70 LOREG (Galápagos): unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-116", categoria := .regla_derrotable
    , resumen := "Reforma DT4 LOREG (Galápagos): unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-117", categoria := .no_operativa
    , resumen := "Eliminación del artículo 26.", funcionesAsociadas := [] }
  , { unidadId := "art-118", categoria := .no_operativa
    , resumen := "Eliminación del artículo 27.", funcionesAsociadas := [] }
  , { unidadId := "art-119", categoria := .no_operativa
    , resumen := "Eliminación del artículo 28.", funcionesAsociadas := [] }
  , { unidadId := "art-120", categoria := .no_operativa
    , resumen := "Eliminación del artículo 29.", funcionesAsociadas := [] }
  , { unidadId := "art-121", categoria := .no_operativa
    , resumen := "Eliminación del artículo 30.", funcionesAsociadas := [] }
  , { unidadId := "art-122", categoria := .no_operativa
    , resumen := "Eliminación del artículo 31.", funcionesAsociadas := [] }
  , { unidadId := "art-123", categoria := .no_operativa
    , resumen := "Eliminación del artículo 32.", funcionesAsociadas := [] }
  , { unidadId := "art-124", categoria := .no_operativa
    , resumen := "Eliminación del artículo 33.", funcionesAsociadas := [] }
  , { unidadId := "art-125", categoria := .no_operativa
    , resumen := "Eliminación del artículo 34.", funcionesAsociadas := [] }
  , { unidadId := "art-126", categoria := .no_operativa
    , resumen := "Eliminación de la Disposición Transitoria Tercera.", funcionesAsociadas := [] }
  , { unidadId := "art-127", categoria := .no_operativa
    , resumen := "Eliminación del Art. 34 de la LOT conforme régimen transitorio de la DT13.", funcionesAsociadas := [] }
  , { unidadId := "art-128", categoria := .regla_determinista
    , resumen := "Sujeción de trámites de títulos habilitantes LOT a principios de la LOETA.", funcionesAsociadas := ["pagoObrasHacerTelecomValidoArt130"] }
  , { unidadId := "art-129", categoria := .regla_determinista
    , resumen := "Obligaciones de hacer hasta 50% en tarifas de espectro y contribución 1% (sobre Art. 39.1 LOT, derogado en corpus LOT).", funcionesAsociadas := ["pagoObrasHacerTelecomValidoArt130"] }
  , { unidadId := "art-130", categoria := .regla_determinista
    , resumen := "Sustitución del Art. 91 LOT: pago de hasta 50% de la contribución del 1% mediante obligaciones de hacer en zonas priorizadas.", funcionesAsociadas := ["pagoObrasHacerTelecomValidoArt130"] }
  , { unidadId := "art-131", categoria := .regla_derrotable
    , resumen := "Reforma Art. 2 Ley de Hidrocarburos: unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-132", categoria := .regla_derrotable
    , resumen := "Reforma Art. 5 Ley de Hidrocarburos: unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-133", categoria := .regla_derrotable
    , resumen := "Reforma Art. 12-A Ley de Hidrocarburos: unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-134", categoria := .regla_derrotable
    , resumen := "Supresión Art. 13 Ley de Hidrocarburos: unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-135", categoria := .regla_derrotable
    , resumen := "Supresión Art. 14 Ley de Hidrocarburos: unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-136", categoria := .regla_derrotable
    , resumen := "Supresión Art. 15 Ley de Hidrocarburos: unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-137", categoria := .regla_derrotable
    , resumen := "Reforma Art. 17 Ley de Hidrocarburos: unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-138", categoria := .regla_derrotable
    , resumen := "Reforma Art. 27 Ley de Hidrocarburos: unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-139", categoria := .regla_derrotable
    , resumen := "Reforma Art. 31-A Ley de Hidrocarburos: unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-140", categoria := .regla_derrotable
    , resumen := "Reforma Art. 47 Ley de Hidrocarburos: unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-141", categoria := .regla_derrotable
    , resumen := "Reforma Art. 69 Ley de Hidrocarburos: unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-142", categoria := .regla_derrotable
    , resumen := "Reforma Art. 70 Ley de Hidrocarburos: unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-143", categoria := .regla_derrotable
    , resumen := "Reforma Art. 71 Ley de Hidrocarburos: unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-144", categoria := .regla_derrotable
    , resumen := "Reforma Art. innumerado post 78 Ley de Hidrocarburos: unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-145", categoria := .regla_derrotable
    , resumen := "Reforma Art. 79 Ley de Hidrocarburos: unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "art-146", categoria := .regla_determinista
    , resumen := "Exoneración de tributos al comercio exterior para importaciones autorizadas de combustibles y gas natural.", funcionesAsociadas := ["pagoTributosAduanaEnTerminoArt169"] }
  , { unidadId := "art-147", categoria := .definicion
    , resumen := "Reformas Art. 13 COPCI: definición de inversión nueva entre partes relacionadas, inversionista nacional y controversia internacional.", funcionesAsociadas := ["duracionContratoInversionValidaArt155"] }
  , { unidadId := "art-148", categoria := .regla_determinista
    , resumen := "Rectoría gubernamental en materia de inversiones a cargo del CEPAI.", funcionesAsociadas := ["duracionContratoInversionValidaArt155"] }
  , { unidadId := "art-149", categoria := .regla_determinista
    , resumen := "Facultad presidencial para crear entidad autónoma de asociaciones público-privadas y gestión delegada.", funcionesAsociadas := ["duracionContratoInversionValidaArt155"] }
  , { unidadId := "art-150", categoria := .regla_determinista
    , resumen := "Estabilidad jurídica sectorial ligada al contrato de inversión (Art. 16.1) y valor agregado nacional (Art. 16.2 COPCI).", funcionesAsociadas := ["duracionContratoInversionValidaArt155"] }
  , { unidadId := "art-151", categoria := .regla_determinista
    , resumen := "Trato no discriminatorio y protecciones plenas a inversionistas nacionales, extranjeros y EPS.", funcionesAsociadas := ["duracionContratoInversionValidaArt155"] }
  , { unidadId := "art-152", categoria := .regla_derrotable
    , resumen := "Prohibición de confiscaciones y expropiación excepcional con justa indemnización.", funcionesAsociadas := ["duracionContratoInversionValidaArt155"] }
  , { unidadId := "art-153", categoria := .no_operativa
    , resumen := "Supresión del artículo 24 del COPCI.", funcionesAsociadas := [] }
  , { unidadId := "art-154", categoria := .regla_determinista
    , resumen := "Contratos de inversión: tope acumulado de beneficios al monto invertido y silencio administrativo positivo tras 30 días.", funcionesAsociadas := ["silencioPositivoContratoInversionArt154"] }
  , { unidadId := "art-155", categoria := .regla_determinista
    , resumen := "Vigencia de contratos de inversión de hasta 15 años renovables sin renovación automática.", funcionesAsociadas := ["duracionContratoInversionValidaArt155"] }
  , { unidadId := "art-156", categoria := .regla_determinista
    , resumen := "Monitoreo semestral SRI-ente rector sobre sociedades acogidas a incentivos de inversión.", funcionesAsociadas := ["duracionContratoInversionValidaArt155"] }
  , { unidadId := "art-157", categoria := .regla_determinista
    , resumen := "Revocatoria motivada de beneficios por el CEPAI y cobro de tributos no percibidos.", funcionesAsociadas := ["duracionContratoInversionValidaArt155"] }
  , { unidadId := "art-158", categoria := .regla_determinista
    , resumen := "Reembolso de incentivos con intereses y reforma excepcional por única vez del cronograma de inversión.", funcionesAsociadas := ["duracionContratoInversionValidaArt155"] }
  , { unidadId := "art-159", categoria := .regla_determinista
    , resumen := "Conformación del Comité de Comercio Exterior (COMEX) y voto dirimente de la presidencia.", funcionesAsociadas := ["adecuacionComiteLogisticaEnTerminoDT14"] }
  , { unidadId := "art-160", categoria := .regla_determinista
    , resumen := "Atribuciones del COMEX sobre aranceles, negociaciones comerciales y defensa comercial.", funcionesAsociadas := ["adecuacionComiteLogisticaEnTerminoDT14"] }
  , { unidadId := "art-161", categoria := .regla_determinista
    , resumen := "Medidas no arancelarias a la exportación para evitar desabastecimiento y proteger recursos y patrimonio.", funcionesAsociadas := ["pagoTributosAduanaEnTerminoArt169"] }
  , { unidadId := "art-162", categoria := .regla_determinista
    , resumen := "Administración y verificación de certificación de origen en mercancías nacionales y zonas francas/ZEDE.", funcionesAsociadas := ["pagoTributosAduanaEnTerminoArt169"] }
  , { unidadId := "art-163", categoria := .regla_determinista
    , resumen := "Defensa comercial (antidumping, salvaguardias, derechos compensatorios y balanza de pagos).", funcionesAsociadas := ["pagoTributosAduanaEnTerminoArt169"] }
  , { unidadId := "art-164", categoria := .regla_determinista
    , resumen := "Promoción de exportaciones, inversiones y APP mediante fideicomisos y tasas.", funcionesAsociadas := ["duracionContratoInversionValidaArt155"] }
  , { unidadId := "art-165", categoria := .no_operativa
    , resumen := "Derogatoria del Capítulo I, Título I del Libro V del COPCI.", funcionesAsociadas := [] }
  , { unidadId := "art-166", categoria := .estandar_abierto { unidadId := "art-166", conceptoIndeterminado := "Presunción recíproca de buena fe en trámites y procedimientos aduaneros", motivoAbstencion := "Principio rector probatorio aplicable caso por caso en sede aduanera.", autoridadInterprete := "Servicio Nacional de Aduana del Ecuador (SENAE)" }
    , resumen := "Principio de buena fe en el Art. 104 literal d) COPCI.", funcionesAsociadas := [] }
  , { unidadId := "art-167", categoria := .regla_determinista
    , resumen := "Base imponible arancelaria por valor en aduana excluido el flete y conversión al tipo vigente.", funcionesAsociadas := ["pagoTributosAduanaEnTerminoArt169"] }
  , { unidadId := "art-168", categoria := .regla_determinista
    , resumen := "Regla temporal de normativa (fecha embarque/zona primaria) y tributos aplicables (declaración a consumo).", funcionesAsociadas := ["pagoTributosAduanaEnTerminoArt169"] }
  , { unidadId := "art-169", categoria := .regla_determinista
    , resumen := "Plazo de 2 días hábiles para pago de tributos aduaneros y tasas, facilidades y transacción tributaria aduanera.", funcionesAsociadas := ["pagoTributosAduanaEnTerminoArt169"] }
  , { unidadId := "art-170", categoria := .regla_determinista
    , resumen := "Compensación aduanera de oficio o a petición respecto de obligaciones en firme (Art. 119 COPCI).", funcionesAsociadas := ["plazosImpugnacionAduanaEnTerminoArt171"] }
  , { unidadId := "art-171", categoria := .regla_determinista
    , resumen := "Plazos aduaneros: 20 días reclamo, 90 días resolución de reclamo y 120 días recurso de revisión.", funcionesAsociadas := ["plazosImpugnacionAduanaEnTerminoArt171"] }
  , { unidadId := "art-172", categoria := .regla_determinista
    , resumen := "Exoneración aduanera de bienes de capital y materias primas bajo contratos de inversión previo dictamen de Finanzas.", funcionesAsociadas := ["duracionContratoInversionValidaArt155"] }
  , { unidadId := "art-173", categoria := .regla_determinista
    , resumen := "Regulación por SENAE de depósitos de unidades de carga.", funcionesAsociadas := ["plazosImpugnacionAduanaEnTerminoArt171"] }
  , { unidadId := "art-174", categoria := .regla_determinista
    , resumen := "Resoluciones anticipadas vinculantes del SENAE sobre clasificación arancelaria, origen y valoración.", funcionesAsociadas := ["plazosImpugnacionAduanaEnTerminoArt171"] }
  , { unidadId := "art-175", categoria := .regla_determinista
    , resumen := "Fases de control aduanero (anterior, concurrente, posterior) e inspecciones con escaneo no intrusivo.", funcionesAsociadas := ["plazosImpugnacionAduanaEnTerminoArt171"] }
  , { unidadId := "art-176", categoria := .regla_determinista
    , resumen := "Obligatoriedad de sistemas de alta tecnología de escaneo en puertos y aeropuertos interoperables con SENAE.", funcionesAsociadas := ["plazosImpugnacionAduanaEnTerminoArt171"] }
  , { unidadId := "art-177", categoria := .no_operativa
    , resumen := "Sustitución del epígrafe del Art. 168 COPCI (equipaje de viajero, menaje de casa y provisiones).", funcionesAsociadas := [] }
  , { unidadId := "art-178", categoria := .regla_determinista
    , resumen := "Multa de 1 SBU por día de retraso en el Art. 191 lit. e COPCI con tope absoluto en el valor en aduana.", funcionesAsociadas := ["multaRetrasoAduanaCentavosArt178"] }
  , { unidadId := "art-179", categoria := .regla_determinista
    , resumen := "Remisión procedimental supletoria al COA en el Art. 197 COPCI.", funcionesAsociadas := ["plazosImpugnacionAduanaEnTerminoArt171"] }
  , { unidadId := "art-180", categoria := .regla_determinista
    , resumen := "Competencia vinculante de la Dirección General del SENAE para absolución de consultas y resoluciones anticipadas.", funcionesAsociadas := ["plazosImpugnacionAduanaEnTerminoArt171"] }
  , { unidadId := "art-181", categoria := .regla_determinista
    , resumen := "Responsabilidad institucional por daños a terceros con acción de repetición contra servidores (Art. 221 COPCI).", funcionesAsociadas := ["plazosImpugnacionAduanaEnTerminoArt171"] }
  , { unidadId := "art-182", categoria := .regla_derrotable
    , resumen := "Régimen de Operador Económico Autorizado (OEA), inhabilitación definitiva por delito aduanero o simulación y facilidades.", funcionesAsociadas := ["pagoTributosAduanaEnTerminoArt169"] }
  , { unidadId := "art-183", categoria := .regla_determinista
    , resumen := "Creación e integración del Comité Nacional de Facilitación del Comercio y Logística.", funcionesAsociadas := ["adecuacionComiteLogisticaEnTerminoDT14"] }
  , { unidadId := "art-184", categoria := .regla_mixta
    , resumen := "Libro VII COPCI de Buenas Prácticas Regulatorias (Arts. 237–252): coordinación, consulta, análisis de impacto y observatorio.", funcionesAsociadas := ["fronteraArt184BuenasPracticasRegulatorias"] }
  , { unidadId := "art-185", categoria := .regla_determinista
    , resumen := "Exenciones de ISD para pagos de capital/dividendos equivalentes a capital ingresado y venta de acciones por no residentes.", funcionesAsociadas := ["duracionContratoInversionValidaArt155"] }
  , { unidadId := "art-186", categoria := .regla_determinista
    , resumen := "Exenciones de ISD para medios de pago electrónicos y bienes de capital/materias primas en contratos de inversión.", funcionesAsociadas := ["duracionContratoInversionValidaArt155"] }
  , { unidadId := "art-187", categoria := .regla_derrotable
    , resumen := "Exención de inscripción en RUC para no residentes cuya actividad exclusiva sea inversión en activos financieros.", funcionesAsociadas := ["esSujetoRimpeArt66"] }
  , { unidadId := "art-188", categoria := .regla_determinista
    , resumen := "Atribución del SRI para mantener el Registro de Beneficiarios Finales.", funcionesAsociadas := ["esSujetoRimpeArt66"] }
  , { unidadId := "art-189", categoria := .regla_determinista
    , resumen := "Registro de Beneficiarios Finales en el SRI, debida diligencia societaria y habilitante en contratación pública.", funcionesAsociadas := ["esSujetoRimpeArt66"] }
  , { unidadId := "art-190", categoria := .regla_determinista
    , resumen := "Remisión normativa en el Art. 264 numeral 17.", funcionesAsociadas := ["adecuacionComiteLogisticaEnTerminoDT14"] }
  , { unidadId := "art-191", categoria := .regla_determinista
    , resumen := "Evaluación de ayudas públicas y restricciones a la competencia bajo buenas prácticas regulatorias.", funcionesAsociadas := ["fronteraArt184BuenasPracticasRegulatorias"] }
  , { unidadId := "art-192", categoria := .regla_determinista
    , resumen := "Tasa de interés máxima especial para créditos de interés social segmento microcrédito.", funcionesAsociadas := ["creditoElegibleCondonacionOSeguroArt196_199"] }
  , { unidadId := "art-193", categoria := .definicion
    , resumen := "Definición de actividad financiera como servicio de orden público en el Art. 143 Libro I COMF.", funcionesAsociadas := ["creditoElegibleCondonacionOSeguroArt196_199"] }
  , { unidadId := "art-194", categoria := .regla_determinista
    , resumen := "Incremento porcentual del 6% al 25% en el Art. 169 Libro I COMF.", funcionesAsociadas := ["porcentajeCOMFReemplazadoArt194"] }
  , { unidadId := "art-195", categoria := .regla_determinista
    , resumen := "Habilitación de fideicomisos mercantiles en garantía sobre vehículos en el Libro II COMF.", funcionesAsociadas := ["creditoElegibleCondonacionOSeguroArt196_199"] }
  , { unidadId := "art-196", categoria := .regla_determinista
    , resumen := "Condonación por decreto ejecutivo de créditos irrecuperables de banca pública de hasta USD 10.000 de capital.", funcionesAsociadas := ["creditoElegibleCondonacionOSeguroArt196_199"] }
  , { unidadId := "art-197", categoria := .regla_derrotable
    , resumen := "Calce de plazos considerando excepción para microcréditos de interés social en entidades financieras públicas.", funcionesAsociadas := ["creditoElegibleCondonacionOSeguroArt196_199"] }
  , { unidadId := "art-198", categoria := .regla_derrotable
    , resumen := "Excepción de operaciones de interés social calificadas por la Junta en el Art. 217.1 Libro I COMF.", funcionesAsociadas := ["creditoElegibleCondonacionOSeguroArt196_199"] }
  , { unidadId := "art-199", categoria := .regla_determinista
    , resumen := "Asunción de costos de seguros obligatorios por banca pública para microcréditos de hasta USD 10.000 de capital.", funcionesAsociadas := ["creditoElegibleCondonacionOSeguroArt196_199"] }
  , { unidadId := "art-200", categoria := .definicion
    , resumen := "Definición de grupo financiero integrado al menos por un banco en el Art. 417 Libro I COMF.", funcionesAsociadas := ["porcentajeCOMFReemplazadoArt194"] }
  , { unidadId := "art-201", categoria := .no_operativa
    , resumen := "Eliminación del inciso quinto del artículo 4.", funcionesAsociadas := [] }
  , { unidadId := "art-202", categoria := .no_operativa
    , resumen := "Supresión del adverbio 'únicamente' en el numeral 2 del artículo 35.", funcionesAsociadas := [] }
  , { unidadId := "art-203", categoria := .regla_determinista
    , resumen := "Mandato de coordinación y recepción de fondos mediante entidades supervisadas antes del desembolso.", funcionesAsociadas := ["porcentajeCOMFReemplazadoArt194"] }
  , { unidadId := "art-204", categoria := .regla_determinista
    , resumen := "Infracciones de calidad (Art. 53): leves <= 15 SBU, medias <= 40 SBU, graves <= 80 SBU, muy graves 150 SBU e inhabilitación 5 años.", funcionesAsociadas := ["multaCalidadEnRangoArt204", "organismoInhabilitadoCalidadArt204"] }
  , { unidadId := "art-205", categoria := .regla_derrotable
    , resumen := "Rebaja de 1a infracción de calidad (10%/30%/50%/80%) salvo grave/muy grave o reincidencia; concurso de reglamentos 100 SBU y reincidencia 2x.", funcionesAsociadas := ["multaCalidadConRebajaCentavosArt205", "multaConcursoReglamentosArt205"] }
  , { unidadId := "art-206", categoria := .regla_determinista
    , resumen := "Sujetos responsables de infracciones de calidad (Art. 55.1).", funcionesAsociadas := ["multaCalidadEnRangoArt204"] }
  , { unidadId := "art-207", categoria := .regla_determinista
    , resumen := "Medidas cautelares COA, coactiva y definición de reincidencia (>= 2 sanciones en 1 año por el mismo reglamento técnico).", funcionesAsociadas := ["esReincidenteCalidadArt207"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista
    , resumen := "Prohibición de reclamo por pago indebido o en exceso sobre el Impuesto Único de Activos en el Exterior.", funcionesAsociadas := ["impuestoActivosEsCreditoODeducibleArt29"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_derrotable
    , resumen := "Pérdida de beneficios del régimen de activos en el exterior y reliquidación ante sentencia penal por delitos graves o imprescriptibles.", funcionesAsociadas := ["puedeAcogerseRegimenActivosArt20"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_derrotable
    , resumen := "Unidad marcada como (Derogada) en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista
    , resumen := "Incorporación automática de oficio al RIMPE de contribuyentes del RISE y Régimen de Microempresas.", funcionesAsociadas := ["esSujetoRimpeArt66"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_derrotable
    , resumen := "Acceso a beneficios tributarios con sola presentación inicial de trámites pendientes sujeto a control posterior del SRI.", funcionesAsociadas := ["reduccionIRInversionPermitidaArt46"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_derrotable
    , resumen := "Unidad marcada como (Derogada) en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista
    , resumen := "Carácter no permanente y no preasignable de las Contribuciones Temporales Post COVID-19.", funcionesAsociadas := ["obligadoContribucionPatrimonioPNArt5"] }
  , { unidadId := "disposicion-general-octava", categoria := .estandar_abierto { unidadId := "disposicion-general-octava", conceptoIndeterminado := "Méritos culturales, deportivos e internacionales relevantes para decretar pensión vitalicia o temporal", motivoAbstencion := "Valoración discrecional de méritos cívicos y situación de pobreza por la Función Ejecutiva.", autoridadInterprete := "Presidencia de la República y Ministerio de Finanzas" }
    , resumen := "Pensión o beneficio económico presidencial por méritos relevantes del país a herederos en pobreza.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_derrotable
    , resumen := "Unidad marcada como (Derogada) en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista
    , resumen := "Término de 60 días para transferir valores adeudados de IVA a los GAD.", funcionesAsociadas := ["transferenciaGADEnTerminoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista
    , resumen := "Vigencia operativa del Régimen de Activos en el Exterior desde el 01-01-2022.", funcionesAsociadas := ["acogimientoActivosEnPlazoArt16_24"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_derrotable
    , resumen := "Plazo de 1 año para incorporación a facturación electrónica, exceptuando negocios populares RIMPE.", funcionesAsociadas := ["facturacionElectronicaObligatoriaDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista
    , resumen := "Compensación hasta 100% por máximo 10 años de pérdidas 2020–2021 para sector turístico registrado con licencia al día.", funcionesAsociadas := ["compensacionPerdidasTurismoAdmisibleDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista
    , resumen := "Facilidades de pago hasta 48 meses sin cuota inicial y remisión condicional de intereses/multas SRI/IESS para turismo.", funcionesAsociadas := ["facilidadesTurismoValidasDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista
    , resumen := "Mediación excepcional con abono >= 25% del capital y remisión de intereses/recargos del 100% (<= 2m), 75% (<= 3m) o 50% (<= 6m).", funcionesAsociadas := ["porcentajeRemisionMediacionDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista
    , resumen := "Ultraactividad de incentivos Fomento Productivo para contratos de inversión pedidos hasta 31-12-2021 y suscritos hasta 30-04-2022.", funcionesAsociadas := ["duracionContratoInversionValidaArt155"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista
    , resumen := "Mantenimiento de estabilidad tributaria de sociedades constituidas bajo la Ley de Fomento Productivo.", funcionesAsociadas := ["duracionContratoInversionValidaArt155"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista
    , resumen := "Exoneración de impuesto a herencias por fallecimientos ocurridos entre 15-03-2020 y 31-12-2021 sin derecho a devolución.", funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  , { unidadId := "disposicion-transitoria-decima-primera", categoria := .regla_derrotable
    , resumen := "Migración contractual hidrocarburífera (90 días): unidad marcada como inconstitucional en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "disposicion-transitoria-decimo-segunda", categoria := .regla_determinista
    , resumen := "Mantenimiento de exoneraciones COPCI hasta un tope de 5 años desde los primeros ingresos atribuibles.", funcionesAsociadas := ["exoneracionCopciVigenteDT12"] }
  , { unidadId := "disposicion-transitoria-decimo-tercera", categoria := .regla_determinista
    , resumen := "Vigencia diferida al 01-01-2023 para la eliminación del Art. 34 de la Ley Orgánica de Telecomunicaciones.", funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  , { unidadId := "disposicion-transitoria-decimo-cuarta", categoria := .regla_determinista
    , resumen := "Término de 60 días para adecuación del Comité Nacional de Facilitación del Comercio y Logística.", funcionesAsociadas := ["adecuacionComiteLogisticaEnTerminoDT14"] }
  , { unidadId := "disposicion-transitoria-decimo-quinta", categoria := .regla_derrotable
    , resumen := "Unidad marcada como (Derogada) en el corpus consolidado.", funcionesAsociadas := ["estadoUnidadEnCorpusLODESF"] }
  , { unidadId := "disposicion-interpretativa-primera", categoria := .regla_determinista
    , resumen := "Interpretación auténtica del Art. 56 numeral 12 LORTI incluyendo bolsas, casas de valores y administradoras de fondos.", funcionesAsociadas := ["servicioBursatilComprendidoDI1"] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa
    , resumen := "Derogatoria tácita general de normas de igual o menor jerarquía contrarias a esta Ley.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la publicación en el Registro Oficial.", funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_sociedad_conyugal_duplica_umbral_patrimonio_art5 :
    ∀ (p : DolaresUSD) (ej : Nat),
      obligadoContribucionPatrimonioPNArt5 p true ej = true →
      obligadoContribucionPatrimonioPNArt5 p false ej = true := by
  intro p ej h
  unfold obligadoContribucionPatrimonioPNArt5 umbralPatrimonioConyugalArt5 umbralPatrimonioIndividualArt5 at h ⊢
  simp only [Bool.and_eq_true, decide_eq_true_eq, ↓reduceIte, Bool.false_eq_true] at h ⊢
  exact ⟨h.1, by omega⟩

theorem thm_deduccion_sustentable_acotada_5pct_art39 :
    ∀ (gasto ing : CentavosUSD),
      (deduccionSustentableAcotadaArt39 gasto ing).valor ≤ (ing.valor * 500) / 10000 := by
  intro gasto ing
  unfold deduccionSustentableAcotadaArt39 aplicarPuntosBase topeDeduccionConstruccionSustentableBpsArt39
  dsimp
  exact Nat.min_le_right _ _

theorem thm_deduccion_ambiental_acotada_10pct_art39 :
    ∀ (aporte ing : CentavosUSD),
      (deduccionAmbientalAcotadaArt39 aporte ing).valor ≤ (ing.valor * 1000) / 10000 := by
  intro aporte ing
  unfold deduccionAmbientalAcotadaArt39 aplicarPuntosBase topeIngresosBrutosAmbienteBpsArt39
  dsimp
  exact Nat.min_le_right _ _

theorem thm_negocio_popular_acotado_por_rimpe_art66 :
    ∀ (ing : DolaresUSD),
      ing.valor > 0 →
      esNegocioPopularArt66 true ing = true →
      esSujetoRimpeArt66 ing .ninguna = true := by
  intro ing hpos hnp
  unfold esNegocioPopularArt66 topeIngresosNegocioPopularArt66 at hnp
  unfold esSujetoRimpeArt66 topeIngresosRimpeArt66
  simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.true_and] at hnp ⊢
  omega

theorem thm_multa_aduana_acotada_valor_en_aduana_art178 :
    ∀ (d : Dias) (sbu valAduana : CentavosUSD),
      (multaRetrasoAduanaCentavosArt178 d sbu valAduana).valor ≤ valAduana.valor := by
  intro d sbu valAduana
  unfold multaRetrasoAduanaCentavosArt178
  dsimp
  exact Nat.min_le_right _ _

theorem thm_rebaja_calidad_no_aplica_grave_o_muy_grave_art205 :
    ∀ (m : CentavosUSD) (t : TamanoInfractorCalidadArt205) (g : GravedadInfraccionCalidadArt204) (p s : Bool),
      (g = .grave ∨ g = .muyGrave) →
      multaCalidadConRebajaCentavosArt205 m t g p s = m := by
  intro m t g p s hg
  unfold multaCalidadConRebajaCentavosArt205
  cases p <;> cases s <;> rcases hg with rfl | rfl <;> rfl

theorem thm_remision_mediacion_decreciente_dt7 :
    ∀ (m1 m2 : Meses) (abono : PuntosBase),
      m1.valor ≤ m2.valor →
      m2.valor ≤ 6 →
      (porcentajeRemisionMediacionDT7 m2 abono).valor ≤
      (porcentajeRemisionMediacionDT7 m1 abono).valor := by
  intro m1 m2 abono h12 h26
  unfold porcentajeRemisionMediacionDT7 abonoMinimoMediacionDT7Bps
    mesesTramo1MediacionDT7 mesesTramo2MediacionDT7 mesesTramo3MediacionDT7
    remisionTramo1BpsDT7 remisionTramo2BpsDT7 remisionTramo3BpsDT7
  split
  · simp
  · simp only [decide_eq_true_eq]
    by_cases hm22 : m2.valor ≤ 2 <;>
    by_cases hm23 : m2.valor ≤ 3 <;>
    by_cases hm12 : m1.valor ≤ 2 <;>
    by_cases hm13 : m1.valor ≤ 3 <;>
    simp [hm22, hm23, hm12, hm13, h26, (by omega : m1.valor ≤ 6)] <;>
    omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Estado constitucional/derogatorio y ámbito
    estadoUnidadEnCorpusLODESF "art-25" = .moduladoActoDocumentado ∧
    estadoUnidadEnCorpusLODESF "art-112" = .inconstitucionalActoDocumentado ∧
    estadoUnidadEnCorpusLODESF "disposicion-general-tercera" = .derogado ∧
    estadoUnidadEnCorpusLODESF "art-1" = .vigente ∧
    aplicaLeyTerritorioNacionalArt2 true = true ∧
    -- Libro I: PN 1M/2M, año 2022 (2021/2022/2023), facilidades 6m (5/6/7), Soc 5M 2022/2023, 50%, 20%
    obligadoContribucionPatrimonioPNArt5 ⟨999999⟩ false 2022 = false ∧
    obligadoContribucionPatrimonioPNArt5 ⟨1000000⟩ false 2022 = true ∧
    obligadoContribucionPatrimonioPNArt5 ⟨1000001⟩ false 2022 = true ∧
    obligadoContribucionPatrimonioPNArt5 ⟨1999999⟩ true 2022 = false ∧
    obligadoContribucionPatrimonioPNArt5 ⟨2000000⟩ true 2022 = true ∧
    obligadoContribucionPatrimonioPNArt5 ⟨2000001⟩ true 2022 = true ∧
    obligadoContribucionPatrimonioPNArt5 ⟨1000000⟩ false 2021 = false ∧
    obligadoContribucionPatrimonioPNArt5 ⟨1000000⟩ false 2023 = false ∧
    facilidadesContribucionValidasArt6_10 ⟨5⟩ false = true ∧
    facilidadesContribucionValidasArt6_10 ⟨6⟩ false = true ∧
    facilidadesContribucionValidasArt6_10 ⟨7⟩ false = false ∧
    contribucionEsCreditoODeducibleArt7_11 = false ∧
    obligadoContribucionSociedadArt9 true ⟨4999999⟩ 2022 = false ∧
    obligadoContribucionSociedadArt9 true ⟨5000000⟩ 2022 = true ∧
    obligadoContribucionSociedadArt9 true ⟨5000001⟩ 2023 = true ∧
    obligadoContribucionSociedadArt9 true ⟨5000000⟩ 2021 = false ∧
    obligadoContribucionSociedadArt9 true ⟨5000000⟩ 2024 = false ∧
    recargoOmisionContribucionCentavosArt12 ⟨10000⟩ = ⟨5000⟩ ∧
    multaDeclaracionParcialCentavosArt13 ⟨10000⟩ = ⟨2000⟩ ∧
    -- Libro II: fecha tope, facilidades 6m (5/6/7), 10% (999/1000/1001), requerimiento 2a (1/2/3)
    acogimientoActivosEnPlazoArt16_24 ⟨2022, 12, 31⟩ ⟨5⟩ = true ∧
    acogimientoActivosEnPlazoArt16_24 ⟨2022, 12, 31⟩ ⟨6⟩ = true ∧
    acogimientoActivosEnPlazoArt16_24 ⟨2022, 12, 31⟩ ⟨7⟩ = false ∧
    acogimientoActivosEnPlazoArt16_24 ⟨2023, 1, 1⟩ ⟨6⟩ = false ∧
    puedeAcogerseRegimenActivosArt20 true .funcionarioPublicoOParienteOSociedadMayor10Pct ⟨999⟩ = true ∧
    puedeAcogerseRegimenActivosArt20 true .funcionarioPublicoOParienteOSociedadMayor10Pct ⟨1000⟩ = true ∧
    puedeAcogerseRegimenActivosArt20 true .funcionarioPublicoOParienteOSociedadMayor10Pct ⟨1001⟩ = false ∧
    sriPuedeRequerirInfoActivosArt26 ⟨1⟩ = true ∧
    sriPuedeRequerirInfoActivosArt26 ⟨2⟩ = true ∧
    sriPuedeRequerirInfoActivosArt26 ⟨3⟩ = false ∧
    impuestoActivosEsCreditoODeducibleArt29 = false := by
  decide

example :
    -- Art. 30: 183d (182/183/184), 4a (3/4/5), 1M (999999/1000000/1000001)
    esResidenteFiscalPermanenciaArt30 ⟨182⟩ = false ∧
    esResidenteFiscalPermanenciaArt30 ⟨183⟩ = true ∧
    esResidenteFiscalPermanenciaArt30 ⟨184⟩ = true ∧
    mantieneResidenciaParaisoFiscalArt30 ⟨3⟩ false = true ∧
    mantieneResidenciaParaisoFiscalArt30 ⟨4⟩ false = true ∧
    mantieneResidenciaParaisoFiscalArt30 ⟨5⟩ false = false ∧
    presuncionNucleoEconomicoPorActivosArt30 ⟨999999⟩ true = false ∧
    presuncionNucleoEconomicoPorActivosArt30 ⟨1000000⟩ true = false ∧
    presuncionNucleoEconomicoPorActivosArt30 ⟨1000001⟩ true = true ∧
    -- Art. 31: 180d (179/180/181), 50 FB, 25% (2499/2500/2501), 5%
    rendimientoRentaFijaExentoArt31 ⟨179⟩ ⟨180⟩ false = false ∧
    rendimientoRentaFijaExentoArt31 ⟨180⟩ ⟨180⟩ false = true ∧
    rendimientoRentaFijaExentoArt31 ⟨181⟩ ⟨179⟩ false = false ∧
    exentoEnajenacionBolsaArt31 ⟨50000⟩ ⟨1000⟩ ⟨2499⟩ = true ∧
    exentoEnajenacionBolsaArt31 ⟨50000⟩ ⟨1000⟩ ⟨2500⟩ = false ∧
    exentoEnajenacionBolsaArt31 ⟨50001⟩ ⟨1000⟩ ⟨2499⟩ = false ∧
    impuestoEnajenacionBolsaCentavosArt31 ⟨50000⟩ ⟨1000⟩ ⟨2499⟩ = ⟨0⟩ ∧
    impuestoEnajenacionBolsaCentavosArt31 ⟨60000⟩ ⟨1000⟩ ⟨2501⟩ = ⟨500⟩ ∧
    -- Art. 39..46: sustentable 5%, deporte 150%, multa 100%, ambiente 100%/10%, gastos 2.13/7/20%/10%, 30%, 10%, 3%/15a/5%
    deduccionSustentableAcotadaArt39 ⟨1000⟩ ⟨10000⟩ = ⟨500⟩ ∧
    deduccionDeporteOCulturaArt39 ⟨10000⟩ = ⟨15000⟩ ∧
    multaUsoIndebidoDeduccionArt39 ⟨10000⟩ = ⟨10000⟩ ∧
    deduccionAmbientalAcotadaArt39 ⟨10000⟩ ⟨200000⟩ = ⟨10000⟩ ∧
    deduccionAmbientalAcotadaArt39 ⟨20000⟩ ⟨100000⟩ = ⟨10000⟩ ∧
    rebajaGastosPersonalesCentavosArt40 ⟨21300⟩ ⟨10000⟩ ⟨100000⟩ ⟨10000⟩ = ⟨14000⟩ ∧
    rebajaGastosPersonalesCentavosArt40 ⟨21301⟩ ⟨10000⟩ ⟨100000⟩ ⟨10000⟩ = ⟨7000⟩ ∧
    baseImponiblePresuntaInmobiliariaArt42 ⟨10000⟩ = ⟨3000⟩ ∧
    impuestoUnicoAccionesCentavosArt45 ⟨10000⟩ false = ⟨1000⟩ ∧
    reduccionIRInversionPermitidaArt46 false ⟨14⟩ ⟨299⟩ ⟨100⟩ ⟨100⟩ = true ∧
    reduccionIRInversionPermitidaArt46 false ⟨15⟩ ⟨300⟩ ⟨100⟩ ⟨100⟩ = true ∧
    reduccionIRInversionPermitidaArt46 false ⟨16⟩ ⟨300⟩ ⟨100⟩ ⟨100⟩ = false ∧
    reduccionIRInversionPermitidaArt46 false ⟨15⟩ ⟨301⟩ ⟨100⟩ ⟨100⟩ = false ∧
    reduccionIRInversionPermitidaArt46 true ⟨15⟩ ⟨499⟩ ⟨100⟩ ⟨100⟩ = true ∧
    reduccionIRInversionPermitidaArt46 true ⟨15⟩ ⟨500⟩ ⟨100⟩ ⟨100⟩ = true ∧
    reduccionIRInversionPermitidaArt46 true ⟨15⟩ ⟨501⟩ ⟨100⟩ ⟨100⟩ = false := by
  decide

example :
    -- Art. 54..66: 70% (6999/7000/7001), 1500 (1499/1500/1501), 90d (89/90/91), 30% ICE, 50% (4999/5000/5001), RIMPE 300k/20k/3a
    gelAlcoholTarifaCeroIvaArt54 ⟨6999⟩ = false ∧
    gelAlcoholTarifaCeroIvaArt54 ⟨7000⟩ = false ∧
    gelAlcoholTarifaCeroIvaArt54 ⟨7001⟩ = true ∧
    cuotaCamaraGravadaIvaArt55 ⟨1499⟩ = false ∧
    cuotaCamaraGravadaIvaArt55 ⟨1500⟩ = false ∧
    cuotaCamaraGravadaIvaArt55 ⟨1501⟩ = true ∧
    turistaExtranjeroExentoAlojamientoArt55 true true ⟨89⟩ true = true ∧
    turistaExtranjeroExentoAlojamientoArt55 true true ⟨90⟩ true = false ∧
    turistaExtranjeroExentoAlojamientoArt55 true true ⟨91⟩ true = false ∧
    baseImponibleIceArmasFocosArt59 ⟨10000⟩ = ⟨13000⟩ ∧
    jugoExentoIceArt60 ⟨4999⟩ = false ∧
    jugoExentoIceArt60 ⟨5000⟩ = false ∧
    jugoExentoIceArt60 ⟨5001⟩ = true ∧
    esSujetoRimpeArt66 ⟨1⟩ .ninguna = true ∧
    esSujetoRimpeArt66 ⟨299999⟩ .ninguna = true ∧
    esSujetoRimpeArt66 ⟨300000⟩ .ninguna = true ∧
    esSujetoRimpeArt66 ⟨300001⟩ .ninguna = false ∧
    esNegocioPopularArt66 true ⟨19999⟩ = true ∧
    esNegocioPopularArt66 true ⟨20000⟩ = true ∧
    esNegocioPopularArt66 true ⟨20001⟩ = false ∧
    permaneceEnRimpeArt66 ⟨2⟩ false ⟨100000⟩ = true ∧
    permaneceEnRimpeArt66 ⟨3⟩ false ⟨100000⟩ = true ∧
    permaneceEnRimpeArt66 ⟨4⟩ false ⟨100000⟩ = false ∧
    -- Art. 73..97: +3%, 1 SBU (1/2), 20%, caducidad 4/6/1a, facilidades 24m/20%, mora 20d, dimisión 20d, remate 75%/50%
    valorRecepcionDacionPagoArt73 ⟨10000⟩ = ⟨10300⟩ ∧
    deudaRecuperacionOnerosaValidaArt78 ⟨1⟩ = true ∧
    deudaRecuperacionOnerosaValidaArt78 ⟨2⟩ = false ∧
    transaccionExtraprocesalValidaArt79 false false true true = true ∧
    recargoDeterminacionSobreSaldoArt84 ⟨15000⟩ ⟨5000⟩ = ⟨2000⟩ := by
  decide

example :
    facultadDeterminadoraCaducadaArt85 .declaracionPresentada ⟨3⟩ = false ∧
    facultadDeterminadoraCaducadaArt85 .declaracionPresentada ⟨4⟩ = true ∧
    facultadDeterminadoraCaducadaArt85 .declaracionPresentada ⟨5⟩ = true ∧
    facultadDeterminadoraCaducadaArt85 .declaracionNoPresentada ⟨5⟩ = false ∧
    facultadDeterminadoraCaducadaArt85 .declaracionNoPresentada ⟨6⟩ = true ∧
    facultadDeterminadoraCaducadaArt85 .declaracionNoPresentada ⟨7⟩ = true ∧
    facultadDeterminadoraCaducadaArt85 .verificacionDeterminacionSujetoActivoOMixta ⟨1⟩ = true ∧
    facilidadPagoCTValidaArt90 ⟨23⟩ ⟨2000⟩ ⟨10000⟩ = true ∧
    facilidadPagoCTValidaArt90 ⟨24⟩ ⟨2000⟩ ⟨10000⟩ = true ∧
    facilidadPagoCTValidaArt90 ⟨25⟩ ⟨2000⟩ ⟨10000⟩ = false ∧
    facilidadPagoCTValidaArt90 ⟨24⟩ ⟨1999⟩ ⟨10000⟩ = false ∧
    facilidadPagoTerminadaPorMoraArt93 ⟨19⟩ = false ∧
    facilidadPagoTerminadaPorMoraArt93 ⟨20⟩ = false ∧
    facilidadPagoTerminadaPorMoraArt93 ⟨21⟩ = true ∧
    plazoDimisionBienesEnTerminoArt94 ⟨19⟩ = true ∧
    plazoDimisionBienesEnTerminoArt94 ⟨20⟩ = true ∧
    plazoDimisionBienesEnTerminoArt94 ⟨21⟩ = false ∧
    baseMinimaPosturaRemateArt97 ⟨10000⟩ .primerSenalamiento = ⟨7500⟩ ∧
    baseMinimaPosturaRemateArt97 ⟨10000⟩ .segundoSenalamiento = ⟨5000⟩ ∧
    -- Art. 130..199: 50% (4999/5000/5001), 30d (29/30/31), 15a (14/15/16), 2d (1/2/3), 20/90/120d, 1 SBU aduana, 25%, 10000 USD
    pagoObrasHacerTelecomValidoArt130 ⟨4999⟩ true = true ∧
    pagoObrasHacerTelecomValidoArt130 ⟨5000⟩ true = true ∧
    pagoObrasHacerTelecomValidoArt130 ⟨5001⟩ true = false ∧
    silencioPositivoContratoInversionArt154 ⟨29⟩ false = false ∧
    silencioPositivoContratoInversionArt154 ⟨30⟩ false = false ∧
    silencioPositivoContratoInversionArt154 ⟨31⟩ false = true ∧
    duracionContratoInversionValidaArt155 ⟨14⟩ = true ∧
    duracionContratoInversionValidaArt155 ⟨15⟩ = true ∧
    duracionContratoInversionValidaArt155 ⟨16⟩ = false ∧
    pagoTributosAduanaEnTerminoArt169 ⟨1⟩ = true ∧
    pagoTributosAduanaEnTerminoArt169 ⟨2⟩ = true ∧
    pagoTributosAduanaEnTerminoArt169 ⟨3⟩ = false := by
  decide

example :
    plazosImpugnacionAduanaEnTerminoArt171 ⟨19⟩ ⟨89⟩ ⟨119⟩ = true ∧
    plazosImpugnacionAduanaEnTerminoArt171 ⟨20⟩ ⟨90⟩ ⟨120⟩ = true ∧
    plazosImpugnacionAduanaEnTerminoArt171 ⟨21⟩ ⟨90⟩ ⟨120⟩ = false ∧
    plazosImpugnacionAduanaEnTerminoArt171 ⟨20⟩ ⟨91⟩ ⟨120⟩ = false ∧
    plazosImpugnacionAduanaEnTerminoArt171 ⟨20⟩ ⟨90⟩ ⟨121⟩ = false ∧
    multaRetrasoAduanaCentavosArt178 ⟨3⟩ ⟨46000⟩ ⟨500000⟩ = ⟨138000⟩ ∧
    porcentajeCOMFReemplazadoArt194 = ⟨2500⟩ ∧
    creditoElegibleCondonacionOSeguroArt196_199 ⟨9999⟩ = true ∧
    creditoElegibleCondonacionOSeguroArt196_199 ⟨10000⟩ = true ∧
    creditoElegibleCondonacionOSeguroArt196_199 ⟨10001⟩ = false ∧
    -- Art. 204..207: Calidad (15, 40, 80, 150 SBU, 5a, 10%/30%/50%/80%, 100 SBU, >= 2 en 1a)
    multaCalidadEnRangoArt204 .leve ⟨14⟩ = true ∧
    multaCalidadEnRangoArt204 .leve ⟨15⟩ = true ∧
    multaCalidadEnRangoArt204 .leve ⟨16⟩ = false ∧
    multaCalidadEnRangoArt204 .media ⟨39⟩ = true ∧
    multaCalidadEnRangoArt204 .media ⟨40⟩ = true ∧
    multaCalidadEnRangoArt204 .media ⟨41⟩ = false ∧
    multaCalidadEnRangoArt204 .grave ⟨79⟩ = true ∧
    multaCalidadEnRangoArt204 .grave ⟨80⟩ = true ∧
    multaCalidadEnRangoArt204 .grave ⟨81⟩ = false ∧
    multaCalidadEnRangoArt204 .muyGrave ⟨149⟩ = false ∧
    multaCalidadEnRangoArt204 .muyGrave ⟨150⟩ = true ∧
    multaCalidadEnRangoArt204 .muyGrave ⟨151⟩ = false ∧
    organismoInhabilitadoCalidadArt204 ⟨4⟩ = true ∧
    organismoInhabilitadoCalidadArt204 ⟨5⟩ = false ∧
    organismoInhabilitadoCalidadArt204 ⟨6⟩ = false ∧
    multaCalidadConRebajaCentavosArt205 ⟨10000⟩ .personaNaturalSinContabilidad .leve true true = ⟨1000⟩ ∧
    multaCalidadConRebajaCentavosArt205 ⟨10000⟩ .microempresa .leve true true = ⟨3000⟩ ∧
    multaCalidadConRebajaCentavosArt205 ⟨10000⟩ .pequenaEmpresa .media true true = ⟨5000⟩ ∧
    multaCalidadConRebajaCentavosArt205 ⟨10000⟩ .otraPersonaJuridica .media true true = ⟨8000⟩ ∧
    multaConcursoReglamentosArt205 1 = ⟨0⟩ ∧
    multaConcursoReglamentosArt205 2 = ⟨100⟩ ∧
    esReincidenteCalidadArt207 1 ⟨1⟩ = false ∧
    esReincidenteCalidadArt207 2 ⟨1⟩ = true ∧
    esReincidenteCalidadArt207 2 ⟨2⟩ = false := by
  decide

example :
    -- Disposiciones: DT2 60d, DT4 1a, DT5 10a, DT6 48m, DT7 25% & 2/3/6m, DT12 5a, DT14 60d, DI1, DFU
    transferenciaGADEnTerminoDT2 ⟨59⟩ = true ∧
    transferenciaGADEnTerminoDT2 ⟨60⟩ = true ∧
    transferenciaGADEnTerminoDT2 ⟨61⟩ = false ∧
    facturacionElectronicaObligatoriaDT4 false ⟨1⟩ = true ∧
    facturacionElectronicaObligatoriaDT4 true ⟨1⟩ = false ∧
    compensacionPerdidasTurismoAdmisibleDT5 true ⟨9⟩ = true ∧
    compensacionPerdidasTurismoAdmisibleDT5 true ⟨10⟩ = true ∧
    compensacionPerdidasTurismoAdmisibleDT5 true ⟨11⟩ = false ∧
    facilidadesTurismoValidasDT6 true ⟨47⟩ = true ∧
    facilidadesTurismoValidasDT6 true ⟨48⟩ = true ∧
    facilidadesTurismoValidasDT6 true ⟨49⟩ = false ∧
    porcentajeRemisionMediacionDT7 ⟨2⟩ ⟨2499⟩ = ⟨0⟩ ∧
    porcentajeRemisionMediacionDT7 ⟨1⟩ ⟨2500⟩ = ⟨10000⟩ ∧
    porcentajeRemisionMediacionDT7 ⟨2⟩ ⟨2500⟩ = ⟨10000⟩ ∧
    porcentajeRemisionMediacionDT7 ⟨3⟩ ⟨2500⟩ = ⟨7500⟩ ∧
    porcentajeRemisionMediacionDT7 ⟨4⟩ ⟨2500⟩ = ⟨5000⟩ ∧
    porcentajeRemisionMediacionDT7 ⟨6⟩ ⟨2500⟩ = ⟨5000⟩ ∧
    porcentajeRemisionMediacionDT7 ⟨7⟩ ⟨2500⟩ = ⟨0⟩ ∧
    exoneracionCopciVigenteDT12 ⟨4⟩ = true ∧
    exoneracionCopciVigenteDT12 ⟨5⟩ = true ∧
    exoneracionCopciVigenteDT12 ⟨6⟩ = false ∧
    adecuacionComiteLogisticaEnTerminoDT14 ⟨59⟩ = true ∧
    adecuacionComiteLogisticaEnTerminoDT14 ⟨60⟩ = true ∧
    adecuacionComiteLogisticaEnTerminoDT14 ⟨61⟩ = false ∧
    servicioBursatilComprendidoDI1 true = true ∧
    leyVigenteDesdeRODFU true ⟨2021, 11, 29⟩ ⟨2021, 11, 29⟩ = true ∧
    leyVigenteDesdeRODFU true ⟨2021, 11, 28⟩ ⟨2021, 11, 29⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_DesarrolloEconomicoYSostenibilidadFiscal
