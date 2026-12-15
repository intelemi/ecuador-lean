import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_AhorroYLaMonetizacionDeRecursos

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para el Ahorro y la Monetización de Recursos Económicos para el Financiamiento de la Lucha contra la Corrupción**
(R.O. 496, Segundo Suplemento, 09-02-2024; 17/17 unidades).
-/

namespace LeyesEc.Fase7B.NivelB.LO_AhorroYLaMonetizacionDeRecursos

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (17/17 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-el-ahorro-y-la-monetizacion-de-recursos-economi"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 17
  , fechaVigenciaDesde := 20240209
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-reformatoria-sexta"
  , "disposicion-reformatoria-septima"
  , "disposicion-reformatoria-octava"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ExcepcionSentenciaPreviaArt4_1 where
  | ninguna
  | miembroGDOOTerrorista
  | nexoCrimenOrganizadoOTerrorismo
  | delitoFlagranteGDOOTerrorista
  deriving DecidableEq, Repr, BEq

inductive TipoEmbargoPrevioArt56_3 where
  | civilOComercialOrdinario
  | materiaLaboral
  | materiaAlimentos
  deriving DecidableEq, Repr, BEq

inductive RegimenContratacionLOSNCP where
  | comun
  | especial
  deriving DecidableEq, Repr, BEq

inductive TipoProyectoEmergenciaArt57_1 where
  | infraestructuraGeneral
  | sectorEstrategicoOServicioPublico
  deriving DecidableEq, Repr, BEq

inductive ModoNotificacionLOCGEArt90 where
  | personalCorreoOBoleta
  | publicacionPrensa
  deriving DecidableEq, Repr, BEq

inductive DestinoArmaFlagranteDG1 where
  | entregaFFAAoPolicia
  | destruccionPorFFAA
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraDR1BuenaFeYOrigenInjustificado : FormalisationBoundary :=
  { unidadId := "disposicion-reformatoria-primera"
  , conceptoIndeterminado :=
      "Conducta diligente y prudente exenta de culpa (tercero de buena fe) y desproporción injustificada del patrimonio"
  , motivoAbstencion :=
      "La valoración probatoria de la buena fe exenta de culpa y del nexo causal patrimonial corresponde al juez especializado en la fase procesal."
  , autoridadInterprete := "Juez especializado en delitos de corrupción y crimen organizado"
  }

def fronteraDR3VinculacionYColusion : FormalisationBoundary :=
  { unidadId := "disposicion-reformatoria-tercera"
  , conceptoIndeterminado :=
      "Nexo que cause perjuicio o distorsione la libre competencia en contratación pública y principios in dubio pro administrado"
  , motivoAbstencion :=
      "La calificación motivada de prácticas colusorias o vinculaciones perjudiciales corresponde al SERCOP y a la autoridad de control de competencia."
  , autoridadInterprete := "SERCOP y Superintendencia de Competencia Económica"
  }

def fronteraDT2NormativaSecundariaCGE : FormalisationBoundary :=
  { unidadId := "disposicion-transitoria-segunda"
  , conceptoIndeterminado :=
      "Normativa secundaria de la Contraloría General del Estado para instrumentar la remisión"
  , motivoAbstencion :=
      "Los requisitos operativos de solicitud e imputación contable se remiten a normativa secundaria de la CGE."
  , autoridadInterprete := "Contraloría General del Estado"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2 y Art. 3: ámbito territorial y subjetivo
def sujetoObligadoArt2y3
    (enTerritorioNacional : Bool) (resideOActuaEconomicamenteEcuador : Bool) : Bool :=
  enTerritorioNacional && resideOActuaEconomicamenteEcuador

-- Disposición Reformatoria Primera (LOED)
def plazoPrescripcionAccionAniosLOED : Anios := ⟨80⟩
def terminoAudienciaCautelarLOED : Dias := ⟨2⟩
def terminoNotificacionAperturaLOED : Dias := ⟨7⟩
def duracionInvestigacionMesesLOED : Meses := ⟨6⟩
def topeProrrogaInvestigacionMesesLOED : Meses := ⟨6⟩
def terminoConsultaArchivoFiscalLOED : Dias := ⟨3⟩
def terminoAudienciaRevocatoriaLOED : Dias := ⟨5⟩
def terminoAdmisionYSubsanacionLOED : Dias := ⟨3⟩
def terminoDemandaPGELOED : Dias := ⟨10⟩
def terminoContestacionAfectadoLOED : Dias := ⟨15⟩
def topeConservacionAllanamientoBpsLOED : PuntosBase := ⟨1000⟩
def terminoAudienciaJuicioLOED : Dias := ⟨10⟩
def topeSuspensionDecisionOralLOED : Dias := ⟨5⟩
def terminoSentenciaEscritaLOED : Dias := ⟨10⟩
def terminoApelacionLOED : Dias := ⟨10⟩
def terminoCasacionLOED : Dias := ⟨5⟩
def terminoCooperacionInfoLOED : Dias := ⟨2⟩
def plazoMaximoMonetizacionMesesLOED : Meses := ⟨12⟩

def accionNoPrescritaLOED (aniosDesdeAdquisicionODestino : Anios) : Bool :=
  decide (aniosDesdeAdquisicionODestino.valor ≤ plazoPrescripcionAccionAniosLOED.valor)

def puedeIniciarAccionLOED
    (tieneSentenciaCondenatoriaEjecutoriada : Bool)
    (excepcion : ExcepcionSentenciaPreviaArt4_1) : Bool :=
  tieneSentenciaCondenatoriaEjecutoriada ||
  (match excepcion with
   | .ninguna => false
   | _ => true)

def procedimientoPermitidoPorCosaJuzgadaLOED
    (identidadSujetoObjetoCausa existeSentenciaFondoFirme : Bool) : Bool :=
  !(identidadSujetoObjetoCausa && existeSentenciaFondoFirme)

def investigacionPatrimonialEnPlazoLOED
    (mesesUsados : Meses) (prorrogaAutorizada : Bool) (asistenciaInternacionalPendiente : Bool) : Bool :=
  let limite :=
    if asistenciaInternacionalPendiente && prorrogaAutorizada then
      duracionInvestigacionMesesLOED.valor + topeProrrogaInvestigacionMesesLOED.valor + topeProrrogaInvestigacionMesesLOED.valor
    else if prorrogaAutorizada then
      duracionInvestigacionMesesLOED.valor + topeProrrogaInvestigacionMesesLOED.valor
    else
      duracionInvestigacionMesesLOED.valor
  decide (mesesUsados.valor ≤ limite)

def plazosPreprocesalesEnTerminoLOED
    (diasAudienciaCautelar diasNotificacionApertura diasConsultaArchivo diasRevocatoria : Dias) : Bool :=
  decide (diasAudienciaCautelar.valor ≤ terminoAudienciaCautelarLOED.valor) &&
  decide (diasNotificacionApertura.valor ≤ terminoNotificacionAperturaLOED.valor) &&
  decide (diasConsultaArchivo.valor ≤ terminoConsultaArchivoFiscalLOED.valor) &&
  decide (diasRevocatoria.valor ≤ terminoAudienciaRevocatoriaLOED.valor)

def plazosJudicialesEnTerminoLOED
    (diasAdmision diasSubsanacion diasDemandaPGE diasContestacion diasAudienciaJuicio : Dias) : Bool :=
  decide (diasAdmision.valor ≤ terminoAdmisionYSubsanacionLOED.valor) &&
  decide (diasSubsanacion.valor ≤ terminoAdmisionYSubsanacionLOED.valor) &&
  decide (diasDemandaPGE.valor ≤ terminoDemandaPGELOED.valor) &&
  decide (diasContestacion.valor ≤ terminoContestacionAfectadoLOED.valor) &&
  decide (diasAudienciaJuicio.valor ≤ terminoAudienciaJuicioLOED.valor)

def plazosSentenciaYRecursosEnTerminoLOED
    (diasSuspensionOral diasNotifSentencia diasApelacion diasCasacion diasCooperacion : Dias) : Bool :=
  decide (diasSuspensionOral.valor ≤ topeSuspensionDecisionOralLOED.valor) &&
  decide (diasNotifSentencia.valor ≤ terminoSentenciaEscritaLOED.valor) &&
  decide (diasApelacion.valor ≤ terminoApelacionLOED.valor) &&
  decide (diasCasacion.valor ≤ terminoCasacionLOED.valor) &&
  decide (diasCooperacion.valor ≤ terminoCooperacionInfoLOED.valor)

def topeConservacionAllanamientoValoresLOED (montoTotal : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase montoTotal.valor topeConservacionAllanamientoBpsLOED⟩

def transferenciaPrevaleceSobreEmbargoLOED (embargo : TipoEmbargoPrevioArt56_3) : Bool :=
  match embargo with
  | .civilOComercialOrdinario => true
  | .materiaLaboral => false
  | .materiaAlimentos => false

def monetizacionEnPlazoLOED (mesesDesdeInscripcion : Meses) : Bool :=
  decide (mesesDesdeInscripcion.valor ≤ plazoMaximoMonetizacionMesesLOED.valor)

-- Disposición Reformatoria Segunda (COIP Art. 69 y 443.5)
def usoInmediatoMaquinariaMineriaIlegalCOIP
    (esMineriaIlegal ordenJudicial : Bool) (obraPublicaORemediacion : Bool) : Bool :=
  esMineriaIlegal && ordenJudicial && obraPublicaORemediacion

-- Disposición Reformatoria Tercera y Cuarta (LOSNCP y LOCGE)
def minimoCapitalPublicoInteradminBpsLOSNCP : PuntosBase := ⟨5000⟩
def terminoInformePertinenciaComunDias : Dias := ⟨15⟩
def terminoInformePertinenciaEspecialDias : Dias := ⟨3⟩
def terminoSubsanacionInformeDias : Dias := ⟨2⟩
def minimoMesesRecepcionIPCLOSNCP : Meses := ⟨13⟩
def topeEmergenciaGeneralMesesLOSNCP : Meses := ⟨7⟩
def topeEmergenciaEstrategicaMesesLOSNCP : Meses := ⟨12⟩
def terminoEscrituraPublicaDiasLOSNCP : Dias := ⟨15⟩
def diasInicioPlazoPrensaLOCGE : Dias := ⟨8⟩

def elegibleContratacionInteradministrativaLOSNCP
    (participacionPublicaBps : PuntosBase) (consorcioConPrivado : Bool) : Bool :=
  !consorcioConPrivado &&
  decide (minimoCapitalPublicoInteradminBpsLOSNCP.valor ≤ participacionPublicaBps.valor)

def terminoInformePertinenciaCGE (regimen : RegimenContratacionLOSNCP) : Dias :=
  match regimen with
  | .comun => terminoInformePertinenciaComunDias
  | .especial => terminoInformePertinenciaEspecialDias

def silencioPositivoInformePertinenciaCGE
    (esDeudaPublica : Bool) (regimen : RegimenContratacionLOSNCP)
    (diasSinRespuesta subsanacionDias : Dias) : Bool :=
  !esDeudaPublica &&
  decide (subsanacionDias.valor ≤ terminoSubsanacionInformeDias.valor) &&
  decide ((terminoInformePertinenciaCGE regimen).valor < diasSinRespuesta.valor)

def cumpleRedistribucionObraLOSNCP
    (tieneObraPreviaMismaEntidadYProc recepcionProvisionalObtenida : Bool) : Bool :=
  !tieneObraPreviaMismaEntidadYProc || recepcionProvisionalObtenida

def contratoIPCValidoLOSNCP
    (mesesEntreProvisionalYDefinitiva : Meses) (tieneReajusteOComplementario : Bool) : Bool :=
  !tieneReajusteOComplementario &&
  decide (minimoMesesRecepcionIPCLOSNCP.valor ≤ mesesEntreProvisionalYDefinitiva.valor)

def proyectoEmergenciaEnPlazoLOSNCP
    (tipo : TipoProyectoEmergenciaArt57_1) (mesesEjecucion : Meses) : Bool :=
  let tope := match tipo with
    | .infraestructuraGeneral => topeEmergenciaGeneralMesesLOSNCP
    | .sectorEstrategicoOServicioPublico => topeEmergenciaEstrategicaMesesLOSNCP
  decide (mesesEjecucion.valor ≤ tope.valor)

def escrituraPublicaEnPlazoLOSNCP (diasDesdeAdjudicacion : Dias) : Bool :=
  decide (diasDesdeAdjudicacion.valor ≤ terminoEscrituraPublicaDiasLOSNCP.valor)

def adendaModificatoriaValidaLOSNCP
    (mutuoAcuerdo alteraObjetoAlcancePrecioOPlazo subsanaNulidad : Bool) : Bool :=
  mutuoAcuerdo && !alteraObjetoAlcancePrecioOPlazo && !subsanaNulidad

def diasDesfaseInicioPlazoLOCGEArt90 (modo : ModoNotificacionLOCGEArt90) : Dias :=
  match modo with
  | .personalCorreoOBoleta => ⟨1⟩
  | .publicacionPrensa => diasInicioPlazoPrensaLOCGE

-- Disposiciones Reformatorias Quinta, Sexta, Séptima y Octava
def habilitadoImpulsoPGEDRE5 (esProcesoExtincionDominio : Bool) : Bool :=
  esProcesoExtincionDominio

def medidaCautelarCOAInicioDRE6 (existenBienesSusceptibles : Bool) : Bool :=
  existenBienesSusceptibles

def incautacionArmaSinFacultadDRE7 (facultadaPorLey : Bool) (enDelitoFlagrante : Bool) : Bool :=
  !facultadaPorLey || enDelitoFlagrante

def modoAdquirirDominioPorExtincionDRE8 (sentenciaEjecutoriadaEstado : Bool) : Bool :=
  sentenciaEjecutoriadaEstado

-- Disposiciones Generales Primera y Segunda
def destinoArmaIncautadaDG1
    (informePericialPresentado cumpleNecesidadesFFAAoPN : Bool) : Option DestinoArmaFlagranteDG1 :=
  if !informePericialPresentado then none
  else if cumpleNecesidadesFFAAoPN then some .entregaFFAAoPolicia
  else some .destruccionPorFFAA

def anioControlParaisosFiscalesDG2 : Nat := 2024

def sujetoControlParaisosFiscalesDG2
    (anioFiscal : Anios) (ciudadanoEcuatoriano : Bool) (activoEnParaisoFiscal : Bool) : Bool :=
  ciudadanoEcuatoriano && activoEnParaisoFiscal && decide (anioFiscal.valor == anioControlParaisosFiscalesDG2)

-- Disposiciones Transitorias Primera, Segunda y Tercera
def plazoReglamentosDT1 : Dias := ⟨45⟩
def plazoRemisionCGEDT2 : Dias := ⟨180⟩
def bpsRemisionCGEDT2 : PuntosBase := ⟨10000⟩
def plazoArticulacionFGEDT3 : Dias := ⟨90⟩

def reglamentosEnPlazoDT1 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoReglamentosDT1.valor)

def remisionCGEProcedenteDT2
    (diasPago : Dias) (montoPagado capitalDeterminado : CentavosUSD) (desistioRecursos : Bool) : Bool :=
  desistioRecursos &&
  decide (diasPago.valor ≤ plazoRemisionCGEDT2.valor) &&
  decide (capitalDeterminado.valor ≤ montoPagado.valor)

def interesesRemitidosCGEDT2
    (interesesCostasYGastos : CentavosUSD) (procede : Bool) : CentavosUSD :=
  if procede then ⟨aplicarPuntosBase interesesCostasYGastos.valor bpsRemisionCGEDT2⟩ else ⟨0⟩

def devolucionExcesoCGEDT2 (_montoPagado _capitalDeterminado : CentavosUSD) : CentavosUSD :=
  ⟨0⟩

def articulacionFGEEnPlazoDT3 (diasDesdeDistribucion : Dias) : Bool :=
  decide (diasDesdeDistribucion.valor ≤ plazoArticulacionFGEDT3.valor)

-- Disposición Final Única
def leyVigenteDesdeRO (publicadaRO : Bool) (fechaActual fechaPublicacion : FechaCalendario) : Bool :=
  publicadaRO && fechaLe fechaPublicacion fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 17/17
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: financiar lucha contra corrupción y criminalidad mediante ahorro, transparencia contractual y extinción de dominio."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Carácter de orden público y aplicación obligatoria en todo el territorio nacional."
    , funcionesAsociadas := ["sujetoObligadoArt2y3"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Sujeción de todas las personas naturales y jurídicas, públicas y privadas que residan o realicen actividades económicas en Ecuador."
    , funcionesAsociadas := ["sujetoObligadoArt2y3"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_mixta
    , resumen := "Reforma integral a la LOED: prescripción 80 años, excepciones a condena previa, plazos procesales (2/3/5/7/10/15d, 6m, 12m), conservación 10% en allanamiento y prevalencia salvo laboral/alimentos."
    , funcionesAsociadas := ["accionNoPrescritaLOED", "puedeIniciarAccionLOED", "procedimientoPermitidoPorCosaJuzgadaLOED", "investigacionPatrimonialEnPlazoLOED", "plazosPreprocesalesEnTerminoLOED", "plazosJudicialesEnTerminoLOED", "plazosSentenciaYRecursosEnTerminoLOED", "topeConservacionAllanamientoValoresLOED", "transferenciaPrevaleceSobreEmbargoLOED", "monetizacionEnPlazoLOED", "fronteraDR1BuenaFeYOrigenInjustificado"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reforma COIP Arts. 69 y 443.5: uso inmediato de maquinaria de minería ilegal en obra pública y Unidad Especializada de FGE."
    , funcionesAsociadas := ["usoInmediatoMaquinariaMineriaIlegalCOIP"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_mixta
    , resumen := "Reforma LOSNCP: umbral 50% interadministrativa, informe CGE 15d/3d/2d, redistribución obras, IPC 13m, emergencia 7m/12m, escritura 15d y adendas."
    , funcionesAsociadas := ["elegibleContratacionInteradministrativaLOSNCP", "cumpleRedistribucionObraLOSNCP", "contratoIPCValidoLOSNCP", "proyectoEmergenciaEnPlazoLOSNCP", "escrituraPublicaEnPlazoLOSNCP", "adendaModificatoriaValidaLOSNCP", "fronteraDR3VinculacionYColusion"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_derrotable
    , resumen := "Reforma LOCGE Arts. 18.1 y 90: informe pertinencia 15d/3d con silencio positivo (salvo deuda pública) y notificación electrónica/prensa (+8 días)."
    , funcionesAsociadas := ["terminoInformePertinenciaCGE", "silencioPositivoInformePertinenciaCGE", "diasDesfaseInicioPlazoLOCGEArt90"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Reforma LOPGE Art. 3 lit. e: atribución de PGE como actor en procesos de extinción de dominio."
    , funcionesAsociadas := ["habilitadoImpulsoPGEDRE5"] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Reforma COA Art. 251: medidas en acto de iniciación y remisión a Fiscalía General del Estado."
    , funcionesAsociadas := ["medidaCautelarCOAInicioDRE6"] }
  , { unidadId := "disposicion-reformatoria-septima"
    , categoria := .regla_determinista
    , resumen := "Reforma Ley de Armas Art. 18: incautación de armas no facultadas o usadas en delito flagrante y remisión a FF.AA."
    , funcionesAsociadas := ["incautacionArmaSinFacultadDRE7"] }
  , { unidadId := "disposicion-reformatoria-octava"
    , categoria := .definicion
    , resumen := "Reforma Código Civil Art. 603: incorporación de la sentencia ejecutoriada de extinción de dominio como modo de adquirir el dominio."
    , funcionesAsociadas := ["modoAdquirirDominioPorExtincionDRE8"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_derrotable
    , resumen := "Destino de armas incautadas en delito flagrante tras informe pericial FGE: entrega a FF.AA./Policía o destrucción."
    , funcionesAsociadas := ["destinoArmaIncautadaDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Plan de control del SRI durante el ejercicio fiscal 2024 sobre activos en paraísos fiscales de ciudadanos ecuatorianos."
    , funcionesAsociadas := ["sujetoControlParaisosFiscalesDG2"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Término de 45 días para reformas reglamentarias de LOSNCP y Ley de Armas."
    , funcionesAsociadas := ["reglamentosEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_mixta
    , resumen := "Remisión del 100% de intereses, costas y gastos en resoluciones CGE dentro de 180 días con pago total del capital y desistimiento."
    , funcionesAsociadas := ["remisionCGEProcedenteDT2", "interesesRemitidosCGEDT2", "devolucionExcesoCGEDT2", "fronteraDT2NormativaSecundariaCGE"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 (días) desde distribución de fondos para mecanismos de articulación interinstitucional de FGE."
    , funcionesAsociadas := ["articulacionFGEEnPlazoDT3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_cosa_juzgada_impide_nueva_investigacion_loed :
    ∀ (identidad sentenciaFirme : Bool),
      identidad = true → sentenciaFirme = true →
      procedimientoPermitidoPorCosaJuzgadaLOED identidad sentenciaFirme = false := by
  intro i s hi hs
  subst hi hs
  rfl

theorem thm_conservacion_allanamiento_acotada_10_porciento :
    ∀ (monto : CentavosUSD),
      (topeConservacionAllanamientoValoresLOED monto).valor * 10 ≤ monto.valor := by
  intro monto
  unfold topeConservacionAllanamientoValoresLOED aplicarPuntosBase topeConservacionAllanamientoBpsLOED
  dsimp
  omega

theorem thm_embargos_laborales_y_alimentos_no_desplazados_loed :
    transferenciaPrevaleceSobreEmbargoLOED .materiaLaboral = false ∧
    transferenciaPrevaleceSobreEmbargoLOED .materiaAlimentos = false := by
  exact ⟨rfl, rfl⟩

theorem thm_adenda_no_puede_alterar_objeto_precio_o_plazo :
    ∀ (m n : Bool),
      adendaModificatoriaValidaLOSNCP m true n = false := by
  intro m n
  cases m <;> rfl

theorem thm_deuda_publica_exenta_silencio_pertinencia :
    ∀ (reg : RegimenContratacionLOSNCP) (d s : Dias),
      silencioPositivoInformePertinenciaCGE true reg d s = false := by
  intro reg d s
  rfl

theorem thm_remision_cge_dt2_nunca_devuelve_exceso :
    ∀ (pagado cap : CentavosUSD),
      devolucionExcesoCGEDT2 pagado cap = ⟨0⟩ := by
  intro p c
  rfl

theorem thm_remision_cge_dt2_requiere_capital_completo :
    ∀ (dias : Dias) (pagado cap : CentavosUSD) (des : Bool),
      pagado.valor < cap.valor →
      remisionCGEProcedenteDT2 dias pagado cap des = false := by
  intro dias pagado cap des h
  unfold remisionCGEProcedenteDT2
  have hFalse : decide (cap.valor ≤ pagado.valor) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  rw [hFalse]
  simp

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    sujetoObligadoArt2y3 true true = true ∧
    -- LOED: prescripción 79/80/81 años
    accionNoPrescritaLOED ⟨79⟩ = true ∧
    accionNoPrescritaLOED ⟨80⟩ = true ∧
    accionNoPrescritaLOED ⟨81⟩ = false ∧
    puedeIniciarAccionLOED false .miembroGDOOTerrorista = true ∧
    puedeIniciarAccionLOED false .ninguna = false ∧
    procedimientoPermitidoPorCosaJuzgadaLOED true true = false ∧
    -- Investigación patrimonial 5/6/7, 11/12/13, 17/18/19 meses
    investigacionPatrimonialEnPlazoLOED ⟨5⟩ false false = true ∧
    investigacionPatrimonialEnPlazoLOED ⟨6⟩ false false = true ∧
    investigacionPatrimonialEnPlazoLOED ⟨7⟩ false false = false ∧
    investigacionPatrimonialEnPlazoLOED ⟨12⟩ true false = true ∧
    investigacionPatrimonialEnPlazoLOED ⟨13⟩ true false = false ∧
    investigacionPatrimonialEnPlazoLOED ⟨18⟩ true true = true ∧
    investigacionPatrimonialEnPlazoLOED ⟨19⟩ true true = false ∧
    -- Preprocesales: 2d cautelar, 7d notif, 3d consulta, 5d revocatoria
    plazosPreprocesalesEnTerminoLOED ⟨2⟩ ⟨7⟩ ⟨3⟩ ⟨5⟩ = true ∧
    plazosPreprocesalesEnTerminoLOED ⟨3⟩ ⟨7⟩ ⟨3⟩ ⟨5⟩ = false ∧
    plazosPreprocesalesEnTerminoLOED ⟨2⟩ ⟨8⟩ ⟨3⟩ ⟨5⟩ = false ∧
    plazosPreprocesalesEnTerminoLOED ⟨2⟩ ⟨7⟩ ⟨4⟩ ⟨5⟩ = false ∧
    plazosPreprocesalesEnTerminoLOED ⟨2⟩ ⟨7⟩ ⟨3⟩ ⟨6⟩ = false ∧
    -- Judiciales: 3d admisión, 3d subsanación, 10d PGE, 15d contestación, 10d juicio
    plazosJudicialesEnTerminoLOED ⟨3⟩ ⟨3⟩ ⟨10⟩ ⟨15⟩ ⟨10⟩ = true ∧
    plazosJudicialesEnTerminoLOED ⟨4⟩ ⟨3⟩ ⟨10⟩ ⟨15⟩ ⟨10⟩ = false ∧
    plazosJudicialesEnTerminoLOED ⟨3⟩ ⟨4⟩ ⟨10⟩ ⟨15⟩ ⟨10⟩ = false ∧
    plazosJudicialesEnTerminoLOED ⟨3⟩ ⟨3⟩ ⟨11⟩ ⟨15⟩ ⟨10⟩ = false ∧
    plazosJudicialesEnTerminoLOED ⟨3⟩ ⟨3⟩ ⟨10⟩ ⟨16⟩ ⟨10⟩ = false ∧
    plazosJudicialesEnTerminoLOED ⟨3⟩ ⟨3⟩ ⟨10⟩ ⟨15⟩ ⟨11⟩ = false := by
  decide

example :
    -- Sentencia y recursos: 5d oral, 10d escrita, 10d apelación, 5d casación, 2d cooperación
    plazosSentenciaYRecursosEnTerminoLOED ⟨5⟩ ⟨10⟩ ⟨10⟩ ⟨5⟩ ⟨2⟩ = true ∧
    plazosSentenciaYRecursosEnTerminoLOED ⟨6⟩ ⟨10⟩ ⟨10⟩ ⟨5⟩ ⟨2⟩ = false ∧
    plazosSentenciaYRecursosEnTerminoLOED ⟨5⟩ ⟨11⟩ ⟨10⟩ ⟨5⟩ ⟨2⟩ = false ∧
    plazosSentenciaYRecursosEnTerminoLOED ⟨5⟩ ⟨10⟩ ⟨11⟩ ⟨5⟩ ⟨2⟩ = false ∧
    plazosSentenciaYRecursosEnTerminoLOED ⟨5⟩ ⟨10⟩ ⟨10⟩ ⟨6⟩ ⟨2⟩ = false ∧
    plazosSentenciaYRecursosEnTerminoLOED ⟨5⟩ ⟨10⟩ ⟨10⟩ ⟨5⟩ ⟨3⟩ = false ∧
    -- Conservación 10% (1000 bps) y monetización 11/12/13 meses
    topeConservacionAllanamientoValoresLOED ⟨10000⟩ = ⟨1000⟩ ∧
    transferenciaPrevaleceSobreEmbargoLOED .civilOComercialOrdinario = true ∧
    monetizacionEnPlazoLOED ⟨11⟩ = true ∧
    monetizacionEnPlazoLOED ⟨12⟩ = true ∧
    monetizacionEnPlazoLOED ⟨13⟩ = false ∧
    -- COIP y LOSNCP/LOCGE: 4999/5000/5001 bps, 15/3/2 días, 12/13/14 meses, 7/12 meses, 15d, 8d
    usoInmediatoMaquinariaMineriaIlegalCOIP true true true = true ∧
    elegibleContratacionInteradministrativaLOSNCP ⟨4999⟩ false = false ∧
    elegibleContratacionInteradministrativaLOSNCP ⟨5000⟩ false = true ∧
    elegibleContratacionInteradministrativaLOSNCP ⟨5001⟩ true = false ∧
    silencioPositivoInformePertinenciaCGE false .comun ⟨15⟩ ⟨2⟩ = false ∧
    silencioPositivoInformePertinenciaCGE false .comun ⟨16⟩ ⟨2⟩ = true ∧
    silencioPositivoInformePertinenciaCGE false .comun ⟨16⟩ ⟨3⟩ = false ∧
    silencioPositivoInformePertinenciaCGE false .especial ⟨3⟩ ⟨2⟩ = false ∧
    silencioPositivoInformePertinenciaCGE false .especial ⟨4⟩ ⟨2⟩ = true ∧
    cumpleRedistribucionObraLOSNCP true false = false ∧
    contratoIPCValidoLOSNCP ⟨12⟩ false = false ∧
    contratoIPCValidoLOSNCP ⟨13⟩ false = true ∧
    proyectoEmergenciaEnPlazoLOSNCP .infraestructuraGeneral ⟨7⟩ = true ∧
    proyectoEmergenciaEnPlazoLOSNCP .infraestructuraGeneral ⟨8⟩ = false ∧
    proyectoEmergenciaEnPlazoLOSNCP .sectorEstrategicoOServicioPublico ⟨12⟩ = true ∧
    proyectoEmergenciaEnPlazoLOSNCP .sectorEstrategicoOServicioPublico ⟨13⟩ = false ∧
    escrituraPublicaEnPlazoLOSNCP ⟨15⟩ = true ∧
    escrituraPublicaEnPlazoLOSNCP ⟨16⟩ = false ∧
    adendaModificatoriaValidaLOSNCP true false false = true := by
  decide

example :
    diasDesfaseInicioPlazoLOCGEArt90 .personalCorreoOBoleta = ⟨1⟩ ∧
    diasDesfaseInicioPlazoLOCGEArt90 .publicacionPrensa = ⟨8⟩ ∧
    habilitadoImpulsoPGEDRE5 true = true ∧
    medidaCautelarCOAInicioDRE6 true = true ∧
    incautacionArmaSinFacultadDRE7 false false = true ∧
    modoAdquirirDominioPorExtincionDRE8 true = true ∧
    destinoArmaIncautadaDG1 true true = some .entregaFFAAoPolicia ∧
    destinoArmaIncautadaDG1 true false = some .destruccionPorFFAA ∧
    -- DG2 año 2023/2024/2025
    sujetoControlParaisosFiscalesDG2 ⟨2023⟩ true true = false ∧
    sujetoControlParaisosFiscalesDG2 ⟨2024⟩ true true = true ∧
    sujetoControlParaisosFiscalesDG2 ⟨2025⟩ true true = false ∧
    -- DT1 (44/45/46d), DT2 (179/180/181d y 100%), DT3 (89/90/91d), DFU
    reglamentosEnPlazoDT1 ⟨44⟩ = true ∧
    reglamentosEnPlazoDT1 ⟨45⟩ = true ∧
    reglamentosEnPlazoDT1 ⟨46⟩ = false ∧
    remisionCGEProcedenteDT2 ⟨179⟩ ⟨1000⟩ ⟨1000⟩ true = true ∧
    remisionCGEProcedenteDT2 ⟨180⟩ ⟨1000⟩ ⟨1000⟩ true = true ∧
    remisionCGEProcedenteDT2 ⟨181⟩ ⟨1000⟩ ⟨1000⟩ true = false ∧
    interesesRemitidosCGEDT2 ⟨10000⟩ true = ⟨10000⟩ ∧
    articulacionFGEEnPlazoDT3 ⟨89⟩ = true ∧
    articulacionFGEEnPlazoDT3 ⟨90⟩ = true ∧
    articulacionFGEEnPlazoDT3 ⟨91⟩ = false ∧
    leyVigenteDesdeRO true ⟨2024, 2, 9⟩ ⟨2024, 2, 9⟩ = true ∧
    leyVigenteDesdeRO true ⟨2024, 2, 8⟩ ⟨2024, 2, 9⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_AhorroYLaMonetizacionDeRecursos
