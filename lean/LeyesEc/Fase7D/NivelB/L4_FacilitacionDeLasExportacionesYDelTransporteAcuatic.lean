import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_FacilitacionDeLasExportacionesYDelTransporteAcuatic

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos)
de la **Ley de Facilitación de las Exportaciones y del Transporte Acuático**
(R.O. 901, 25-03-1992; reforma Ley 12, R.O. 82-S, 09-06-1997; 29/29 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldaño`: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 15: reserva total de carga de hidrocarburos para empresas navieras nacionales, estatales o mixtas con participación estatal `≥ 51 %` del capital social, salvo reciprocidad y convenios.
  - Arts. 21 y 22: multas de hasta el `50 %` del valor del flete vigente a la fecha de la infracción.
  - Art. 23: resolución de liberación de reserva de carga en `≤ 72` horas; silencio administrativo positivo.
  - Disposición Transitoria Única: `60` días para establecer la Ventanilla Única e implementar el Formulario Único de Exportación.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_FacilitacionDeLasExportacionesYDelTransporteAcuatic

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (29/29 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 29
  , fechaVigenciaDesde := 19920325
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
  , "art-22"
  , "art-23"
  , "art-24"
  , "art-25"
  , "art-26"
  , "art-27"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoExportacionArt1 where
  | productoNoPetrolero
  | bienOServicioGeneral
  | hidrocarburos
  deriving DecidableEq, Repr, BEq

inductive RegimenExportacionArt1 where
  | regimenGeneralLeyFacilitacion
  | legislacionEspecialYCapituloII
  deriving DecidableEq, Repr, BEq

inductive TipoExportadorArt5 where
  | habitual
  | ocasional
  | organoSectorPublico
  deriving DecidableEq, Repr, BEq

inductive CategoriaProductoArt10 where
  | productoGeneral
  | patrimonioNacionalCulturalHistorico
  | floraFaunaEnExtincion
  deriving DecidableEq, Repr, BEq

inductive PlazoFinanciamientoArt12 where
  | corto
  | mediano
  | largo
  deriving DecidableEq, Repr, BEq

inductive ModalidadAdquisicionNaveArt16 where
  | pagoContado
  | arrendamientoMercantilLeasing
  | fletamentoLegal
  | otraSinRegistro
  deriving DecidableEq, Repr, BEq

inductive ResultadoLiberacionCargaArt23 where
  | resueltaExpresa (favorable : Bool)
  | aprobadaPorSilencio72h
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1 y Art. 2
def regimenAplicableExportacionArt1 (t : TipoExportacionArt1) : RegimenExportacionArt1 :=
  match t with
  | .productoNoPetrolero | .bienOServicioGeneral => .regimenGeneralLeyFacilitacion
  | .hidrocarburos => .legislacionEspecialYCapituloII

def exentoPatenteEImpuestoExportacionArt2 (t : TipoExportacionArt1) : Bool :=
  match t with
  | .hidrocarburos => false
  | .productoNoPetrolero | .bienOServicioGeneral => true

-- Art. 3, Art. 4 y Art. 5
def tramiteEnVentanillaUnicaBCEArt3 (enBCEVentanillaUnica : Bool) : Bool :=
  enBCEVentanillaUnica

def formularioUnicoCompletoArt4
    (compromisoVentaDivisasFOB procedimientoAduanero : Bool) : Bool :=
  compromisoVentaDivisasFOB && procedimientoAduanero

def formularioUnicoValidoArt5
    (tipo : TipoExportadorArt5) (tieneRUC tieneCedula tieneCodigoCatastro : Bool)
    (facturaComercial vistoBuenoVentanilla : Bool) : Bool :=
  let idValido :=
    match tipo with
    | .habitual => tieneRUC
    | .ocasional => tieneCedula
    | .organoSectorPublico => tieneCodigoCatastro
  idValido && facturaComercial && vistoBuenoVentanilla

-- Art. 6, Art. 7, Art. 8 y Art. 9
def aforoCertificadoAduanaArt6 (certificadoYRegistradoEnFormulario : Bool) : Bool :=
  certificadoYRegistradoEnFormulario

def habilitadoActoUnicoAforoArt7
    (formularioUnico copiaFactura documentoEmbarque : Bool) : Bool :=
  formularioUnico && copiaFactura && documentoEmbarque

def requiereReliquidacionAforoArt8 (cantidadesDifieren valoresDifieren : Bool) : Bool :=
  cantidadesDifieren || valoresDifieren

def cumpleRemisionSemanalAduanaArt9
    (remitidoPrimerDiaHabilSemana : Bool) (copiaFormulariosYEmbarques : Bool) : Bool :=
  remitidoPrimerDiaHabilSemana && copiaFormulariosYEmbarques

-- Art. 10 y Art. 11
def esProductoExportableArt10
    (cat : CategoriaProductoArt10)
    (finesCientificosEducativosCITES cuotaConvenioInternacionalIncumplida : Bool) : Bool :=
  if cuotaConvenioInternacionalIncumplida then
    false
  else
    match cat with
    | .productoGeneral => true
    | .patrimonioNacionalCulturalHistorico => false
    | .floraFaunaEnExtincion => finesCientificosEducativosCITES

def competenciaNormativaRestriccionesArt11
    (micipCoordinaMinisterioRamo cumpleConvenioInternacional : Bool) : Bool :=
  micipCoordinaMinisterioRamo && cumpleConvenioInternacional

-- Art. 12, Art. 13 y Art. 14
def habilitaFinanciamientoExportacionArt12
    (_plazo : PlazoFinanciamientoArt12) (esExportador : Bool) (mecanismoCaptacionPublica : Bool) : Bool :=
  esExportador && mecanismoCaptacionPublica

def cumpleMarcoTransporteInternacionalArt13
    (reciprocidadEfectiva : Bool) (conformeConvencionesRatificadas : Bool) : Bool :=
  reciprocidadEfectiva && conformeConvencionesRatificadas

def existeReciprocidadEfectivaArt14
    (accesoEquivalentePaisExtranjero afectaLibreCompetenciaExportacion : Bool) : Bool :=
  accesoEquivalentePaisExtranjero && !afectaLibreCompetenciaExportacion

def procedeRestriccionTransitoriaCNMMPArt14
    (paisContraparteImponeRestricciones afectaLibreCompetenciaExportacion : Bool) : Bool :=
  paisContraparteImponeRestricciones && !afectaLibreCompetenciaExportacion

-- Art. 15: reserva de carga de hidrocarburos (participación estatal ≥ 51 %)
def participacionEstatalMinBpsArt15 : PuntosBase := ⟨5100⟩

def habilitadaReservaHidrocarburosArt15
    (esNavieraNacionalEstatalOMixta : Bool)
    (participacionEstatalBps : PuntosBase)
    (exceptuadaPorReciprocidadOConvenio : Bool) : Bool :=
  if exceptuadaPorReciprocidadOConvenio then
    false
  else
    esNavieraNacionalEstatalOMixta &&
    decide (participacionEstatalBps.valor ≥ participacionEstatalMinBpsArt15.valor)

-- Art. 16, Art. 17, Art. 18, Art. 19 y Art. 20
def esNaveBanderaEcuatorianaArt16
    (modalidad : ModalidadAdquisicionNaveArt16) (registradaMarinaMercante : Bool) : Bool :=
  registradaMarinaMercante &&
  match modalidad with
  | .pagoContado | .arrendamientoMercantilLeasing | .fletamentoLegal => true
  | .otraSinRegistro => false

def autorizadoCabotajeInternoArt16
    (modalidad : ModalidadAdquisicionNaveArt16) (registradaMarinaMercante : Bool) : Bool :=
  esNaveBanderaEcuatorianaArt16 modalidad registradaMarinaMercante

def libertadTraficoNavieroNacionalArt17
    (armadorONavieraNacional : Bool) (usaNaveExtranjeraBajoArrendamientoOFletamento : Bool) : Bool :=
  armadorONavieraNacional && usaNaveExtranjeraBajoArrendamientoOFletamento

def convenioNavieroValidoArt18
    (navieraNacionalTraficoInternacional : Bool) (registradoEnDIGMER : Bool) : Bool :=
  navieraNacionalTraficoInternacional && registradoEnDIGMER

def organoEjecutorMedidaCNMMPArt19 (esAduanasODIGMER : Bool) (dispuestoPorCNMMP : Bool) : Bool :=
  esAduanasODIGMER && dispuestoPorCNMMP

def cumpleRegistroTarifasDIGMERArt20
    (tarifasRegistradasPreviamente contratosInformados : Bool) : Bool :=
  tarifasRegistradasPreviamente && contratosInformados

-- Art. 21 y Art. 22: multas de hasta el 50 % del valor del flete
def porcentajeMultaMaxBpsArt21 : PuntosBase := ⟨5000⟩

def multaDentroTopeLegalArt21
    (notificadoAfectado : Bool) (valorFlete multaImpuesta : CentavosUSD) : Bool :=
  notificadoAfectado &&
  decide (multaImpuesta.valor ≤ aplicarPuntosBase valorFlete.valor porcentajeMultaMaxBpsArt21)

def multaFleteNoRegistradoDentroTopeArt22
    (cobroTarifaDiferente : Bool) (valorFlete multaImpuesta : CentavosUSD) : Bool :=
  cobroTarifaDiferente &&
  decide (multaImpuesta.valor ≤ aplicarPuntosBase valorFlete.valor porcentajeMultaMaxBpsArt21)

-- Art. 23: término de 72 horas con silencio administrativo positivo
def horasResolucionLiberacionMaxArt23 : Horas := ⟨72⟩

def evaluarLiberacionReservaCargaArt23
    (solicitudResuelta : Bool) (favorableExpresa : Bool)
    (horasTranscurridas : Horas) : ResultadoLiberacionCargaArt23 :=
  if solicitudResuelta && decide (horasTranscurridas.valor ≤ horasResolucionLiberacionMaxArt23.valor) then
    .resueltaExpresa favorableExpresa
  else if decide (horasTranscurridas.valor > horasResolucionLiberacionMaxArt23.valor) then
    .aprobadaPorSilencio72h
  else
    .resueltaExpresa favorableExpresa

-- Art. 24, Art. 25, Art. 26 y Art. 27
def multaCoactivaBaseFleteArt24
    (fleteVigenteFechaInfraccion : CentavosUSD) (pctAplicadoBps : PuntosBase)
    (destinadaArmadaNacional : Bool) : CentavosUSD :=
  if destinadaArmadaNacional && decide (pctAplicadoBps.valor ≤ porcentajeMultaMaxBpsArt21.valor) then
    ⟨aplicarPuntosBase fleteVigenteFechaInfraccion.valor pctAplicadoBps⟩
  else
    ⟨0⟩

def cumpleEnvioManifiestosDIGMERArt25 (copiaManifiestoEnviada : Bool) : Bool :=
  copiaManifiestoEnviada

def sistemaConsultaReguladoArt26 (participanArmadoresYUsuarios reguladoPorCNMMP : Bool) : Bool :=
  participanArmadoresYUsuarios && reguladoPorCNMMP

def normaDerogadaPorArt27 (esDS3667ONormaOpuesta : Bool) (esAcuerdo731O122 : Bool) : Bool :=
  esDS3667ONormaOpuesta && !esAcuerdo731O122

-- Disposición Transitoria Única (60 días para BCE) y Disposición Final Única
def plazoVentanillaDiasDTU : Dias := ⟨60⟩

def implementacionVentanillaEnPlazoDTU (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoVentanillaDiasDTU.valor)

def leyVigenteDesdeRO_DFU
    (publicadaEnRO : Bool) (fechaConsulta fechaPublicacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacion fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 29/29
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_derrotable
    , resumen := "Ámbito de aplicación a la exportación de bienes, productos y servicios, con régimen especial para hidrocarburos."
    , funcionesAsociadas := ["regimenAplicableExportacionArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Eliminación de patentes, impuestos y requisitos especiales de exportación, exceptuados los hidrocarburos."
    , funcionesAsociadas := ["exentoPatenteEImpuestoExportacionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Centralización documentaria de exportaciones en el Banco Central mediante Ventanilla Única."
    , funcionesAsociadas := ["tramiteEnVentanillaUnicaBCEArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Diseño del Formulario Único de Exportación por el MICIP y el BCE con compromiso de divisas FOB y procedimiento aduanero."
    , funcionesAsociadas := ["formularioUnicoCompletoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Requisitos habilitantes de validez del Formulario Único según categoría del exportador, factura y visto bueno."
    , funcionesAsociadas := ["formularioUnicoValidoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Competencia de la Administración de Aduanas para aforar, certificar y registrar en el Formulario Único."
    , funcionesAsociadas := ["aforoCertificadoAduanaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Acto único de aforo para embarque y documentos exigibles al exportador."
    , funcionesAsociadas := ["habilitadoActoUnicoAforoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Reliquidación inmediata en el mismo Formulario Único cuando difieran cantidades o valores en el aforo."
    , funcionesAsociadas := ["requiereReliquidacionAforoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Obligación semanal de Aduanas de remitir formularios liquidados y documentos de embarque el primer día hábil."
    , funcionesAsociadas := ["cumpleRemisionSemanalAduanaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Principio de libre exportación derrotado por patrimonio cultural/histórico, especies en extinción salvo fines CITES, y cuotas internacionales."
    , funcionesAsociadas := ["esProductoExportableArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Expedición por el MICIP de normas, registros y nóminas restringidas en coordinación con el ministerio del ramo."
    , funcionesAsociadas := ["competenciaNormativaRestriccionesArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_mixta
    , resumen := "Impulso financiero a las exportaciones a corto, mediano y largo plazo mediante Ministerio de Finanzas, BCE y CFN."
    , funcionesAsociadas := ["habilitaFinanciamientoExportacionArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_mixta
    , resumen := "Sujeción del transporte acuático internacional al principio de reciprocidad efectiva y convenciones internacionales."
    , funcionesAsociadas := ["cumpleMarcoTransporteInternacionalArt13"] }
  , { unidadId := "art-14"
    , categoria := .definicion
    , resumen := "Definición de reciprocidad efectiva y facultad del CNMMP de adoptar restricciones transitorias sin afectar la libre competencia."
    , funcionesAsociadas := ["existeReciprocidadEfectivaArt14", "procedeRestriccionTransitoriaCNMMPArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_derrotable
    , resumen := "Reserva total de carga de hidrocarburos para navieras nacionales, estatales o mixtas con al menos 51 % de capital estatal."
    , funcionesAsociadas := ["habilitadaReservaHidrocarburosArt15", "participacionEstatalMinBpsArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Reserva exclusiva de cabotaje interno y criterios legales para considerar naves de bandera ecuatoriana."
    , funcionesAsociadas := ["esNaveBanderaEcuatorianaArt16", "autorizadoCabotajeInternoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Libertad de tráfico para armadores nacionales en cabotaje e internacional con naves extranjeras arrendadas o fletadas."
    , funcionesAsociadas := ["libertadTraficoNavieroNacionalArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Habilitación de convenios de distribución de carga o utilidades entre navieras nacionales y extranjeras registrados en DIGMER."
    , funcionesAsociadas := ["convenioNavieroValidoArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Ejecución de medidas dispuestas por el CNMMP a cargo de Aduanas y DIGMER."
    , funcionesAsociadas := ["organoEjecutorMedidaCNMMPArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Registro previo de tarifas de fletes e información de contratos en DIGMER por las empresas navieras."
    , funcionesAsociadas := ["cumpleRegistroTarifasDIGMERArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Sanción de multa de hasta 50 % del flete al importador o exportador que incumpla reserva de carga, apelable ante CNMMP."
    , funcionesAsociadas := ["multaDentroTopeLegalArt21", "porcentajeMultaMaxBpsArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Sanción de multa de hasta 50 % del flete a armadores y navieras que cobren tarifas distintas a las registradas en DIGMER."
    , funcionesAsociadas := ["multaFleteNoRegistradoDentroTopeArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Solicitud de liberación de reserva de carga ante DIGMER con resolución en 72 horas y silencio administrativo positivo."
    , funcionesAsociadas := ["evaluarLiberacionReservaCargaArt23", "horasResolucionLiberacionMaxArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción coactiva de DIGMER, base de cálculo en fletes vigentes y destino de multas a la Armada Nacional."
    , funcionesAsociadas := ["multaCoactivaBaseFleteArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Obligación de remitir a DIGMER copias de los manifiestos de carga de toda nave que arribe o zarpe."
    , funcionesAsociadas := ["cumpleEnvioManifiestosDIGMERArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_mixta
    , resumen := "Sistema de consulta entre armadores y usuarios regulado por el CNMMP."
    , funcionesAsociadas := ["sistemaConsultaReguladoArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_derrotable
    , resumen := "Derogatoria de la Ley de Reserva de Carga (D.S. 3667) y normas opuestas, salvo Acuerdos Interministeriales 731 y 122."
    , funcionesAsociadas := ["normaDerogadaPorArt27"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para que el Banco Central establezca la Ventanilla Única e implemente el Formulario Único."
    , funcionesAsociadas := ["implementacionVentanillaEnPlazoDTU", "plazoVentanillaDiasDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la ley desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO_DFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_art15_reserva_hidrocarburos_exige_51_pct :
    ∀ (nav : Bool) (pct : PuntosBase) (exc : Bool),
      habilitadaReservaHidrocarburosArt15 nav pct exc = true →
      exc = false ∧ pct.valor ≥ 5100 := by
  intro nav pct exc h
  unfold habilitadaReservaHidrocarburosArt15 participacionEstatalMinBpsArt15 at h
  cases exc with
  | true => simp at h
  | false =>
    simp only [Bool.false_eq_true, ↓reduceIte, Bool.and_eq_true, decide_eq_true_eq] at h
    exact ⟨rfl, h.2⟩

theorem thm_art23_silencio_positivo_superadas_72h :
    ∀ (res fav : Bool) (h : Horas),
      h.valor > 72 →
      evaluarLiberacionReservaCargaArt23 res fav h = .aprobadaPorSilencio72h := by
  intro res fav h hh
  unfold evaluarLiberacionReservaCargaArt23 horasResolucionLiberacionMaxArt23
  have hle : ¬ (h.valor ≤ 72) := by omega
  simp [hle, hh]

theorem thm_art27_salva_acuerdos_731_122 :
    ∀ (op : Bool),
      normaDerogadaPorArt27 op true = false := by
  intro op
  unfold normaDerogadaPorArt27
  simp

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 - 14
    regimenAplicableExportacionArt1 .hidrocarburos = .legislacionEspecialYCapituloII ∧
    exentoPatenteEImpuestoExportacionArt2 .productoNoPetrolero = true ∧
    exentoPatenteEImpuestoExportacionArt2 .hidrocarburos = false ∧
    tramiteEnVentanillaUnicaBCEArt3 true = true ∧
    formularioUnicoCompletoArt4 true true = true ∧
    formularioUnicoValidoArt5 .habitual true false false true true = true ∧
    aforoCertificadoAduanaArt6 true = true ∧
    habilitadoActoUnicoAforoArt7 true true true = true ∧
    requiereReliquidacionAforoArt8 true false = true ∧
    cumpleRemisionSemanalAduanaArt9 true true = true ∧
    esProductoExportableArt10 .patrimonioNacionalCulturalHistorico true false = false ∧
    esProductoExportableArt10 .floraFaunaEnExtincion true false = true ∧
    competenciaNormativaRestriccionesArt11 true true = true ∧
    habilitaFinanciamientoExportacionArt12 .mediano true true = true ∧
    cumpleMarcoTransporteInternacionalArt13 true true = true ∧
    existeReciprocidadEfectivaArt14 true false = true ∧
    procedeRestriccionTransitoriaCNMMPArt14 true false = true ∧
    -- Art. 15 frontera 5099/5100/5101
    habilitadaReservaHidrocarburosArt15 true ⟨5099⟩ false = false ∧
    habilitadaReservaHidrocarburosArt15 true ⟨5100⟩ false = true ∧
    habilitadaReservaHidrocarburosArt15 true ⟨5101⟩ false = true ∧
    -- Art. 16 - 20
    autorizadoCabotajeInternoArt16 .arrendamientoMercantilLeasing true = true ∧
    libertadTraficoNavieroNacionalArt17 true true = true ∧
    convenioNavieroValidoArt18 true true = true ∧
    organoEjecutorMedidaCNMMPArt19 true true = true ∧
    cumpleRegistroTarifasDIGMERArt20 true true = true ∧
    -- Art. 21 & 22 frontera 5000 bps (4999/5000/5001 sobre flete 10000)
    multaDentroTopeLegalArt21 true ⟨10000⟩ ⟨4999⟩ = true ∧
    multaDentroTopeLegalArt21 true ⟨10000⟩ ⟨5000⟩ = true ∧
    multaDentroTopeLegalArt21 true ⟨10000⟩ ⟨5001⟩ = false ∧
    multaFleteNoRegistradoDentroTopeArt22 true ⟨10000⟩ ⟨5000⟩ = true ∧
    multaFleteNoRegistradoDentroTopeArt22 true ⟨10000⟩ ⟨5001⟩ = false ∧
    -- Art. 23 frontera 71/72/73 horas
    evaluarLiberacionReservaCargaArt23 true false ⟨71⟩ = .resueltaExpresa false ∧
    evaluarLiberacionReservaCargaArt23 true false ⟨72⟩ = .resueltaExpresa false ∧
    evaluarLiberacionReservaCargaArt23 true false ⟨73⟩ = .aprobadaPorSilencio72h ∧
    -- Art. 24 - 27
    multaCoactivaBaseFleteArt24 ⟨10000⟩ ⟨5000⟩ true = ⟨5000⟩ ∧
    multaCoactivaBaseFleteArt24 ⟨10000⟩ ⟨5001⟩ true = ⟨0⟩ ∧
    cumpleEnvioManifiestosDIGMERArt25 true = true ∧
    sistemaConsultaReguladoArt26 true true = true ∧
    normaDerogadaPorArt27 true false = true ∧
    -- DTU frontera 59/60/61 días y DFU
    implementacionVentanillaEnPlazoDTU ⟨59⟩ = true ∧
    implementacionVentanillaEnPlazoDTU ⟨60⟩ = true ∧
    implementacionVentanillaEnPlazoDTU ⟨61⟩ = false ∧
    leyVigenteDesdeRO_DFU true ⟨1992, 3, 25⟩ ⟨1992, 3, 25⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_FacilitacionDeLasExportacionesYDelTransporteAcuatic
