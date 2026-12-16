import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_RegimenDeMaquila

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Régimen de Maquila**
(R.O. S. 493, 03-08-1990; 61/61 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño 4 Art. 425 CRE: `.leyOrdinaria`
- Cobertura exacta artículo-por-artículo: 61/61 unidades oficiales del corpus
  (Arts. 63–68, 71–72 derogados y notas de reformas ya incorporadas Arts. 62, 69, 70, 73, 74
  clasificados honestamente como `.no_operativa`).
-/

namespace LeyesEc.Fase7D.NivelB.L4_RegimenDeMaquila

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (61/61 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-regimen-de-maquila"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 61
  , fechaVigenciaDesde := 19900803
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
  , "art-29"
  , "art-30"
  , "art-31"
  , "art-32"
  , "art-33"
  , "art-34"
  , "art-35"
  , "art-36"
  , "art-37"
  , "art-38"
  , "art-39"
  , "art-40"
  , "art-41"
  , "art-42"
  , "art-43"
  , "art-44"
  , "art-45"
  , "art-46"
  , "art-47"
  , "art-48"
  , "art-49"
  , "art-50"
  , "art-51"
  , "art-52"
  , "art-53"
  , "art-54"
  , "art-55"
  , "art-56"
  , "art-57"
  , "art-58"
  , "art-59"
  , "art-60"
  , "art-61"
  , "art-62"
  , "art-63"
  , "art-64"
  , "art-65"
  , "art-66"
  , "art-67"
  , "art-68"
  , "art-69"
  , "art-70"
  , "art-71"
  , "art-72"
  , "art-73"
  , "art-74"
  , "art-75"
  , "art-76"
  , "disposicion-transitoria-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CategoriaBienMaquilaArt5 where
  | materiasPrimasInsumosEnvases
  | herramientasEquiposSeguridad
  | maquinariasRepuestosControlCalidad
  deriving DecidableEq, Repr, BEq

inductive DestinoDesperdicioArt6 where
  | destruccion
  | retornoExterior
  | nacionalizacion
  deriving DecidableEq, Repr, BEq

inductive CausalSancionMaquilaArt9 where
  | ninguna
  | incumplimientoLeyOPrograma
  | documentosOInformesFalsos
  | destinoNoAutorizadoBienes
  | produccionSustanciasContaminantes
  deriving DecidableEq, Repr, BEq

inductive MateriaApelacionArt11 where
  | administrativaGeneral
  | tributariaAduanera
  deriving DecidableEq, Repr, BEq

inductive TribunalApelacionArt11 where
  | tribunalContenciosoAdministrativo
  | tribunalFiscal
  deriving DecidableEq, Repr, BEq

inductive ResultadoSuspensionArt38 where
  | suspensionAutorizadaSinRemuneracion
  | terminacionConFiniquitoSinObligacion
  | despidoIntempestivo
  | sinDesabastecimientoExterno
  deriving DecidableEq, Repr, BEq

inductive ModalidadContratoParcialArt60 where
  | plazoFijo
  | tiempoIndefinido
  deriving DecidableEq, Repr, BEq

inductive ResultadoTerminacionParcialArt60 where
  | validaSinIndemnizacion
  | invalidaConIndemnizacion50Pct
  | invalidaPorFaltaDesahucio
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt12FuerzaMayor : FormalisationBoundary :=
  { unidadId := "art-12"
  , conceptoIndeterminado :=
      "Imposibilidad de reexportación por caso fortuito o fuerza mayor"
  , motivoAbstencion :=
      "La existencia de caso fortuito o fuerza mayor que impide la reexportación requiere prueba fáctica del evento imprevisto e irresistible."
  , autoridadInterprete :=
      "Ministerio de Finanzas y Crédito Público conforme al Reglamento"
  }

def fronteraArt37ContratacionFraudulenta : FormalisationBoundary :=
  { unidadId := "art-37"
  , conceptoIndeterminado :=
      "Contratación fraudulenta de trabajadores bajo el sistema temporal de maquila"
  , motivoAbstencion :=
      "La calificación de fraude laboral exige investigar la realidad operativa frente al programa autorizado."
  , autoridadInterprete :=
      "Autoridades del Trabajo competentes"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1
def esOperacionYContratoMaquilaValidoArt1
    (bienesExtranjerosAdmisionTemporal paraReexportacion : Bool)
    (contratoLegalizadoYProtocolizado programaDescrito : Bool) : Bool :=
  bienesExtranjerosAdmisionTemporal && paraReexportacion &&
  contratoLegalizadoYProtocolizado && programaDescrito

-- Art. 3 y Art. 4
def plazoMaxCalificacionDiasArt3 : Dias := ⟨10⟩

def calificacionMaquiladoraEnPlazoArt3
    (reuneRequisitosReglamento : Bool) (diasResolucionMICIP : Dias) : Bool :=
  reuneRequisitosReglamento &&
  diasResolucionMICIP.valor ≥ 1 &&
  diasResolucionMICIP.valor ≤ plazoMaxCalificacionDiasArt3.valor

def atribucionMICIPProcedeArt4
    (autorizarPrograma imponerSancionComunicarFinanzas : Bool) : Bool :=
  autorizarPrograma || imponerSancionComunicarFinanzas

-- Art. 5 y Art. 6
def puedeIngresarBienMaquilaArt5
    (_cat : CategoriaBienMaquilaArt5) (necesarioParaPrograma : Bool)
    (nocivoParaSalud contaminaAmbiente : Bool) : Bool :=
  necesarioParaPrograma && !nocivoParaSalud && !contaminaAmbiente

def tratamientoDesperdicioValidoArt6
    (destino : DestinoDesperdicioArt6) (autorizacionMICIP : Bool)
    (permitidaImportacion noContaminante : Bool) : Bool :=
  match destino with
  | .destruccion => true
  | .retornoExterior => true
  | .nacionalizacion => autorizacionMICIP && permitidaImportacion && noContaminante

-- Art. 7 a Art. 12
def plazoMaxImportacionMesesArt7 : Meses := ⟨6⟩

def importacionBienesEnPlazoArt7
    (mesesDesdeAutorizacion : Meses) (prorrogaAutorizadaMICIPComunicoBCE : Bool) : Bool :=
  mesesDesdeAutorizacion.valor ≤ plazoMaxImportacionMesesArt7.valor ||
  prorrogaAutorizadaMICIPComunicoBCE

def diasAnticipacionCancelacionMinArt8 : Dias := ⟨30⟩

def procedeCancelacionYRetornoArt8
    (diasAnticipacionSolicitud cumplioObligacionesLaboralesYLegales tieneCertificadoCancelacion : Bool) : Bool :=
  diasAnticipacionSolicitud && cumplioObligacionesLaboralesYLegales && tieneCertificadoCancelacion

def procedeCancelacionConDiasArt8
    (diasAnticipacion : Dias) (cumplioObligacionesLaboralesYLegales : Bool) : Bool :=
  diasAnticipacion.valor ≥ diasAnticipacionCancelacionMinArt8.valor &&
  cumplioObligacionesLaboralesYLegales

def procedeSancionSuspensionMaquilaArt9 (causal : CausalSancionMaquilaArt9) : Bool :=
  match causal with
  | .ninguna => false
  | .incumplimientoLeyOPrograma
  | .documentosOInformesFalsos
  | .destinoNoAutorizadoBienes
  | .produccionSustanciasContaminantes => true

def puedeProrrogarOTerminarAnticipadamenteArt10
    (autorizacionMICIP conformeReglamento : Bool) : Bool :=
  autorizacionMICIP && conformeReglamento

def tribunalCompetenteApelacionArt11 (m : MateriaApelacionArt11) : TribunalApelacionArt11 :=
  match m with
  | .administrativaGeneral => .tribunalContenciosoAdministrativo
  | .tributariaAduanera => .tribunalFiscal

def procedeNacionalizacionExcepcionalArt12
    (noProhibidaImportacion esResiduoORechazoArt6 casoFortuitoOFuerzaMayor : Bool) : Bool :=
  noProhibidaImportacion && esResiduoORechazoArt6 && casoFortuitoOFuerzaMayor

-- Art. 29 a Art. 42 (Relación laboral en maquila)
def autoridadPoliticaLaboralArt29 (esMinisterioTrabajo : Bool) (sujetaALeyYCT : Bool) : Bool :=
  esMinisterioTrabajo && sujetaALeyYCT

def contratoTrabajoMaquiladoValidoArt30
    (duracionContratoTrabajo duracionContratoMaquilado : Dias)
    (maquiladoraCalificadaYAutorizada : Bool) : Bool :=
  maquiladoraCalificadaYAutorizada &&
  duracionContratoTrabajo.valor ≤ duracionContratoMaquilado.valor

def formalidadContratoMaquiladoArt31
    (porEscrito requisitosArt20CT registradoEnInspectoria : Bool) : Bool :=
  porEscrito && requisitosArt20CT && registradoEnInspectoria

def diasPruebaMaxArt32 : Dias := ⟨90⟩
def duracionMinContratoPruebaDiasArt32 : Dias := ⟨365⟩

def periodoPruebaValidoArt32
    (duracionContratoDias diasPruebaEstipulados : Dias) (estipuladoPorUnicaVez : Bool) : Bool :=
  estipuladoPorUnicaVez &&
  duracionContratoDias.valor ≥ duracionMinContratoPruebaDiasArt32.valor &&
  diasPruebaEstipulados.valor ≤ diasPruebaMaxArt32.valor

def remuneracionMaquiladoValidaArt33
    (remuneracionCentavos pisoSectorialOMinimoCentavos : CentavosUSD)
    (incluyeCompensacionesYBonificaciones : Bool) : Bool :=
  incluyeCompensacionesYBonificaciones &&
  remuneracionCentavos.valor ≥ pisoSectorialOMinimoCentavos.valor

def terminacionContratoMaquiladoValidaArt34
    (concluyoPlazoMaquilado causalArt169CT terminacionMaquiladoNoImputable : Bool) : Bool :=
  concluyoPlazoMaquilado || causalArt169CT || terminacionMaquiladoNoImputable

def procedenIndemnizacionesCTArt35 (despidoOSuspensionImputableAlMargen : Bool) : Bool :=
  despidoOSuspensionImputableAlMargen

def renovacionOContratoNuevoArt36
    (variaronCondiciones avisoEscritoConjuntoInspeccion nuevoContratoFormalizado : Bool) : Bool :=
  if variaronCondiciones then nuevoContratoFormalizado
  else avisoEscritoConjuntoInspeccion

def procedeInscripcionTrabajoMaquilaArt37
    (existeAutorizacionPrograma esContratacionFraudulenta : Bool) : Bool :=
  existeAutorizacionPrograma && !esContratacionFraudulenta

def evaluarSuspensionDesabastecimientoArt38
    (causaNoAtribuibleObligaParalizar acuerdoExpreso autorizacionPreviaInspector finiquitoSuscrito : Bool) :
    ResultadoSuspensionArt38 :=
  if !causaNoAtribuibleObligaParalizar then .sinDesabastecimientoExterno
  else if !autorizacionPreviaInspector then .despidoIntempestivo
  else if acuerdoExpreso then .suspensionAutorizadaSinRemuneracion
  else if finiquitoSuscrito then .terminacionConFiniquitoSinObligacion
  else .despidoIntempestivo

def terminoMaxSolicitudParalizacionDiasArt39 : Dias := ⟨3⟩

def solicitudParalizacionEnTerminoArt39 (diasDesdeDesabastecimiento : Dias) : Bool :=
  diasDesdeDesabastecimiento.valor ≤ terminoMaxSolicitudParalizacionDiasArt39.valor

def terminoMaxComunicacionYReinicioDiasArt40 : Dias := ⟨3⟩

def reanudacionActividadesEnTerminoArt40
    (diasAvisoAlInspector diasReinicioDesdeNotificacion : Dias) : Bool :=
  diasAvisoAlInspector.valor ≤ terminoMaxComunicacionYReinicioDiasArt40.valor &&
  diasReinicioDesdeNotificacion.valor ≤ terminoMaxComunicacionYReinicioDiasArt40.valor

def supletoriedadJornadaYDescansosCTArt41 (noReguladoExpresamente : Bool) : Bool :=
  noReguladoExpresamente

def afiliacionIESSObligatoriaArt42 (esTrabajadorMaquilador afiliadoIESS : Bool) : Bool :=
  !esTrabajadorMaquilador || afiliadoIESS

-- Art. 43 a Art. 49 (Disposiciones especiales)
def terminoCopiaBCEDiasArt43 : Dias := ⟨2⟩

def importacionEspecialValidaArt43
    (autorizadaPorMICIP diasEntregaCopiaBCE : Dias) (autorizada : Bool) : Bool :=
  let _ := autorizadaPorMICIP
  autorizada && diasEntregaCopiaBCE.valor ≤ terminoCopiaBCEDiasArt43.valor

def importacionSinPermisoBCEValidaArt43
    (autorizadaPorMICIP : Bool) (diasEntregaCopiaBCE : Dias) : Bool :=
  autorizadaPorMICIP && diasEntregaCopiaBCE.valor ≤ terminoCopiaBCEDiasArt43.valor

def reexportacionEspecialValidaArt44
    (declaracionPresentadaAduanas : Bool) (diasEntregaCopiaBCE : Dias) : Bool :=
  declaracionPresentadaAduanas && diasEntregaCopiaBCE.valor ≤ terminoCopiaBCEDiasArt43.valor

def remesaUtilidadesSinLimitacionArt45
    (utilidadesAnualesNetasComprobadas operacionAutorizada : Bool) : Bool :=
  utilidadesAnualesNetasComprobadas && operacionAutorizada

def exentoReservaCargaMaritimaArt46 (bienesParaProgramaMaquilado : Bool) : Bool :=
  bienesParaProgramaMaquilado

def plazoMaxManualesDiasArt47 : Dias := ⟨30⟩

def manualesOperacionEnPlazoArt47
    (expedidosConjuntamenteMICIPFinanzas : Bool) (diasDesdeVigencia : Dias) : Bool :=
  expedidosConjuntamenteMICIPFinanzas &&
  diasDesdeVigencia.valor ≤ plazoMaxManualesDiasArt47.valor

def regimenCambiarioMaquilaArt48 (aplicaArt12CambiosInternacionales : Bool) : Bool :=
  aplicaArt12CambiosInternacionales

def aplicaSupletoriedadGeneralArt49
    (noPrevistoEnLeyMaquila noContrarieEspecificidad : Bool) : Bool :=
  noPrevistoEnLeyMaquila && noContrarieEspecificidad

-- Art. 50 a Art. 61 (Contratación laboral a tiempo parcial)
def contratoTiempoParcialDiasPermitidosArt50
    (sabadoDomingoODescansoObligatorio : Bool) : Bool :=
  sabadoDomingoODescansoObligatorio

def reconocimientoDerechosParcialArt51
    (derechoDivisible : Bool) (proporcionalAlTiempo integradoTotalmente : Bool) : Bool :=
  if derechoDivisible then proporcionalAlTiempo else integradoTotalmente

def salarioTiempoParcialValidoArt52
    (salarioCentavos minimoProporcionalCentavos : CentavosUSD)
    (incluyeProporcionalSemanaIntegral : Bool) : Bool :=
  incluyeProporcionalSemanaIntegral &&
  salarioCentavos.valor ≥ minimoProporcionalCentavos.valor

def jornadaOrdinariaDiaHorasArt53 : Horas := ⟨8⟩
def horasSuplementariasMaxDiaArt53 : Horas := ⟨4⟩
def recargoSuplementarioPctArt53 : Nat := 50

def horasYRecargoParcialValidoArt53
    (horasOrdinarias horasSuplementarias : Horas) (tarifaHoraCentavos : CentavosUSD) : Nat :=
  if horasOrdinarias.valor ≤ jornadaOrdinariaDiaHorasArt53.valor &&
     horasSuplementarias.valor ≤ horasSuplementariasMaxDiaArt53.valor then
    horasOrdinarias.valor * tarifaHoraCentavos.valor +
    (horasSuplementarias.valor * tarifaHoraCentavos.valor * (100 + recargoSuplementarioPctArt53)) / 100
  else 0

def puedeContratarTiempoParcialArt54
    (permanentesNoDeseanLaborarEsosDias paraCubrirHorasNoLaborables : Bool) : Bool :=
  permanentesNoDeseanLaborarEsosDias || paraCubrirHorasNoLaborables

def formalidadContratoParcialArt55
    (porEscritoAnteJuezTrabajo denominacionExacta constaDiasYHorario requisitosCT : Bool) : Bool :=
  porEscritoAnteJuezTrabajo && denominacionExacta && constaDiasYHorario && requisitosCT

def consecuenciaViolacionTituloIIArt56 (violaDisposicionesTituloII : Bool) : Bool :=
  -- Devuelve true si la relación pasa a sujetarse al régimen laboral general
  violaDisposicionesTituloII

def jornadaOrdinariaSemanalMaxArt57 : Horas := ⟨40⟩

def trabajadorAptoTiempoParcialArt57 (horasJornadaOrdinariaActual : Horas) : Bool :=
  horasJornadaOrdinariaActual.valor < jornadaOrdinariaSemanalMaxArt57.valor

def multiplesContratosParcialesPermitidoArt58 (distintosEmpleadores : Bool) : Bool :=
  distintosEmpleadores

def edadMinimaTiempoParcialArt59 : Anios := ⟨15⟩

def edadPermitidaTiempoParcialArt59 (edadTrabajador : Anios) : Bool :=
  edadTrabajador.valor ≥ edadMinimaTiempoParcialArt59.valor

def indemnizacionTerminacionAnticipadaPctArt60 : Nat := 50
def desahucioTrabajadorMinDiasArt60 : Dias := ⟨15⟩
def desahucioEmpleadorMinDiasArt60 : Dias := ⟨30⟩

def evaluarTerminacionParcialArt60
    (modalidad : ModalidadContratoParcialArt60)
    (vistoBuenoCausasCT esTrabajador : Bool)
    (diasAnticipacionAviso : Dias) (notificadoPorInspector : Bool) :
    ResultadoTerminacionParcialArt60 :=
  match modalidad with
  | .plazoFijo =>
    if vistoBuenoCausasCT then .validaSinIndemnizacion
    else .invalidaConIndemnizacion50Pct
  | .tiempoIndefinido =>
    let minDias := if esTrabajador then desahucioTrabajadorMinDiasArt60.valor
                   else desahucioEmpleadorMinDiasArt60.valor
    if notificadoPorInspector && diasAnticipacionAviso.valor ≥ minDias then
      .validaSinIndemnizacion
    else
      .invalidaPorFaltaDesahucio

def montoIndemnizacionIncumplimientoPlazoFijoArt60 (remuneracionTotalRestante : Nat) : Nat :=
  (remuneracionTotalRestante * indemnizacionTerminacionAnticipadaPctArt60) / 100

def organizacionSindicalParcialValidaArt61 (soloTrabajadoresTiempoParcial : Bool) : Bool :=
  soloTrabajadoresTiempoParcial

-- Disposiciones finales y transitoria
def plazoMaxReglamentoDiasArt75 : Dias := ⟨90⟩

def reglamentoMaquilaEnPlazoArt75 (diasDesdePublicacion : Dias) : Bool :=
  diasDesdePublicacion.valor ≤ plazoMaxReglamentoDiasArt75.valor

def leyVigenteYPrevalenteArt76 (publicadaEnRO _existeNormaOpuesta : Bool) : Bool :=
  publicadaEnRO

def plazoMaxNormativaIESSDiasDTU : Dias := ⟨60⟩

def normativaIESSEnPlazoDTU (diasDesdeVigencia : Dias) : Bool :=
  diasDesdeVigencia.valor ≤ plazoMaxNormativaIESSDiasDTU.valor

-- ============================================================================
-- 5. Clasificación exhaustiva 61/61
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Definiciones legales de Operación de Maquila, Maquiladora, Contrato de Maquilado y Programa de Maquila."
    , funcionesAsociadas := ["esOperacionYContratoMaquilaValidoArt1"] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Directrices programáticas generales de las operaciones de maquilado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Solicitud previa de calificación y registro ante el MICIP y término máximo de 10 días para resolver."
    , funcionesAsociadas := ["calificacionMaquiladoraEnPlazoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del MICIP para autorizar programas, sancionar y comunicar infracciones a Finanzas."
    , funcionesAsociadas := ["atribucionMICIPProcedeArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Categorías de bienes admisibles bajo régimen especial, derrotada para bienes nocivos para salud o ambiente."
    , funcionesAsociadas := ["puedeIngresarBienMaquilaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_mixta
    , resumen := "Definición y tratamiento de mermas, desperdicios, envases y autorización de nacionalización no contaminante."
    , funcionesAsociadas := ["tratamientoDesperdicioValidoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_derrotable
    , resumen := "Plazo máximo de 6 meses para realizar importaciones de herramientas y maquinarias, prorrogable por MICIP."
    , funcionesAsociadas := ["importacionBienesEnPlazoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Solicitud de cancelación con al menos 30 días de anticipación y certificado indispensable para retorno."
    , funcionesAsociadas := ["procedeCancelacionYRetornoArt8", "procedeCancelacionConDiasArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Causales de suspensión temporal o definitiva por MICIP y remisión tributaria aduanera."
    , funcionesAsociadas := ["procedeSancionSuspensionMaquilaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Competencia del MICIP para autorizar prórroga o terminación anticipada de programas de maquila."
    , funcionesAsociadas := ["puedeProrrogarOTerminarAnticipadamenteArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Agotamiento de vía administrativa y apelación ante Tribunal Contencioso Administrativo o Tribunal Fiscal."
    , funcionesAsociadas := ["tribunalCompetenteApelacionArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_mixta
    , resumen := "Nacionalización excepcional de residuos o rechazos ante imposibilidad de reexportación por fuerza mayor."
    , funcionesAsociadas := ["procedeNacionalizacionExcepcionalArt12", "fronteraArt12FuerzaMayor"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Ejecución de la política laboral en maquila por el Ministerio de Trabajo con sujeción a esta Ley y Código del Trabajo."
    , funcionesAsociadas := ["autoridadPoliticaLaboralArt29"] }
  , { unidadId := "art-30"
    , categoria := .definicion
    , resumen := "Definición del Contrato de Trabajo de Maquilado acotado a la duración del Contrato de Maquilado."
    , funcionesAsociadas := ["contratoTrabajoMaquiladoValidoArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Celebración escrita del contrato de trabajo de maquilado, requisitos del Código del Trabajo y registro en Inspectoría."
    , funcionesAsociadas := ["formalidadContratoMaquiladoArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Período de prueba único de hasta 90 días cuando el contrato tenga duración de al menos un año."
    , funcionesAsociadas := ["periodoPruebaValidoArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Piso salarial sectorial o mínimo vital con compensaciones y pago proporcional en jornadas menores a un mes."
    , funcionesAsociadas := ["remuneracionMaquiladoValidaArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Causales de terminación del contrato de trabajo de maquilado y exclusión de estabilidad del Art. 14 CT."
    , funcionesAsociadas := ["terminacionContratoMaquiladoValidaArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Procedencia de indemnizaciones del Código del Trabajo ante despido o suspensión imputable al empleador."
    , funcionesAsociadas := ["procedenIndemnizacionesCTArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Renovación contractual por aviso escrito conjunto a Inspección del Trabajo o nuevo contrato si cambian condiciones."
    , funcionesAsociadas := ["renovacionOContratoNuevoArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_mixta
    , resumen := "Verificación previa de autorización del programa para inscribir contratos y sanción por contratación fraudulenta."
    , funcionesAsociadas := ["procedeInscripcionTrabajoMaquilaArt37", "fronteraArt37ContratacionFraudulenta"] }
  , { unidadId := "art-38"
    , categoria := .regla_derrotable
    , resumen := "Suspensión no remunerada por desabastecimiento externo previa autorización del Inspector, o despido intempestivo sin ella."
    , funcionesAsociadas := ["evaluarSuspensionDesabastecimientoArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Término máximo de 3 días desde el desabastecimiento para solicitar autorización de paralización al Inspector."
    , funcionesAsociadas := ["solicitudParalizacionEnTerminoArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Términos máximos de 3 días para avisar superación del desabastecimiento y reiniciar actividades."
    , funcionesAsociadas := ["reanudacionActividadesEnTerminoArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Remisión al Código del Trabajo sobre jornada, horas suplementarias/extraordinarias, descanso y vacaciones."
    , funcionesAsociadas := ["supletoriedadJornadaYDescansosCTArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Afiliación obligatoria de trabajadores maquiladores al IESS."
    , funcionesAsociadas := ["afiliacionIESSObligatoriaArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Exoneración de permiso previo del BCE en importaciones autorizadas por MICIP y entrega de copia al BCE en 2 días."
    , funcionesAsociadas := ["importacionSinPermisoBCEValidaArt43", "importacionEspecialValidaArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Reexportación mediante declaración de exportación ante Aduanas y entrega de copia al BCE en 2 días."
    , funcionesAsociadas := ["reexportacionEspecialValidaArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Libre remesa de utilidades anuales netas comprobadas de inversionistas extranjeros sin tope de Decisión 220."
    , funcionesAsociadas := ["remesaUtilidadesSinLimitacionArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Inaplicabilidad de reserva de carga marítima y otras al transporte de bienes de maquila."
    , funcionesAsociadas := ["exentoReservaCargaMaritimaArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 30 días para expedición conjunta de manuales operativos por MICIP y Finanzas."
    , funcionesAsociadas := ["manualesOperacionEnPlazoArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Sujeción cambiaria al artículo 12 de la Ley sobre Cambios Internacionales."
    , funcionesAsociadas := ["regimenCambiarioMaquilaArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_derrotable
    , resumen := "Aplicación supletoria de Código Tributario, Aduanas y Trabajo mientras no contraríen la especificidad de maquila."
    , funcionesAsociadas := ["aplicaSupletoriedadGeneralArt49"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Contratación laboral a tiempo parcial para sábados, domingos y días de descanso obligatorio."
    , funcionesAsociadas := ["contratoTiempoParcialDiasPermitidosArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Proporcionalidad de derechos en contrato a tiempo parcial y otorgamiento íntegro de derechos indivisibles."
    , funcionesAsociadas := ["reconocimientoDerechosParcialArt51"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Piso salarial proporcional en tiempo parcial y derecho a parte proporcional de semana integral."
    , funcionesAsociadas := ["salarioTiempoParcialValidoArt52"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Jornada ordinaria de 8 horas más hasta 4 horas suplementarias diarias con recargo del 50%."
    , funcionesAsociadas := ["horasYRecargoParcialValidoArt53"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Condición habilitante para contratar a tiempo parcial cuando trabajadores permanentes no laboren esos días o horas."
    , funcionesAsociadas := ["puedeContratarTiempoParcialArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Solemnidad escrita del contrato a tiempo parcial ante el Juez del Trabajo con denominación, días y horario."
    , funcionesAsociadas := ["formalidadContratoParcialArt55"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Conversión al régimen laboral general por violación de las disposiciones del Título II."
    , funcionesAsociadas := ["consecuenciaViolacionTituloIIArt56"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Restricción subjetiva: solo personas que no laboren bajo régimen ordinario de 40 horas semanales."
    , funcionesAsociadas := ["trabajadorAptoTiempoParcialArt57"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Permisibilidad de celebrar múltiples contratos a tiempo parcial con distintos empleadores."
    , funcionesAsociadas := ["multiplesContratosParcialesPermitidoArt58"] }
  , { unidadId := "art-59"
    , categoria := .regla_determinista
    , resumen := "Prohibición de celebrar contratos a tiempo parcial con menores de 15 años."
    , funcionesAsociadas := ["edadPermitidaTiempoParcialArt59"] }
  , { unidadId := "art-60"
    , categoria := .regla_derrotable
    , resumen := "Indemnización del 50% por terminación anticipada en plazo fijo sin visto bueno y desahucio de 15/30 días en indefinido."
    , funcionesAsociadas := ["evaluarTerminacionParcialArt60", "montoIndemnizacionIncumplimientoPlazoFijoArt60"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Derecho de organización sindical exclusivo entre trabajadores contratados a tiempo parcial."
    , funcionesAsociadas := ["organizacionSindicalParcialValidaArt61"] }
  , { unidadId := "art-62"
    , categoria := .no_operativa
    , resumen := "Nota de reforma al Código del Trabajo ya incorporada en el cuerpo laboral correspondiente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-63"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-64"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-65"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-66"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-67"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-68"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-69"
    , categoria := .no_operativa
    , resumen := "Nota de reforma a los Arts. 8 y 14 de la Ley de Consultoría ya incorporada en otro cuerpo legal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-70"
    , categoria := .no_operativa
    , resumen := "Nota de reforma aditiva a la Ley de Consultoría ya incorporada en otro cuerpo legal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-71"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por el Decreto Ley 04 (R.O. 396, 10-03-1994)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-72"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por el Decreto Ley 04 (R.O. 396, 10-03-1994)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-73"
    , categoria := .no_operativa
    , resumen := "Nota de reforma a la Ley de Creación del Sistema de Garantía Crediticia ya incorporada en otro cuerpo legal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-74"
    , categoria := .no_operativa
    , resumen := "Nota de reforma a la Ley Orgánica del Servicio Exterior ya incorporada en otro cuerpo legal."
    , funcionesAsociadas := [] }
  , { unidadId := "art-75"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días desde la publicación en Registro Oficial para dictar Reglamentos."
    , funcionesAsociadas := ["reglamentoMaquilaEnPlazoArt75"] }
  , { unidadId := "art-76"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde publicación en Registro Oficial y prevalencia sobre normas opuestas."
    , funcionesAsociadas := ["leyVigenteYPrevalenteArt76"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 60 días para que el Consejo Superior del IESS regule afiliación, aportes y prestaciones de tiempo parcial."
    , funcionesAsociadas := ["normativaIESSEnPlazoDTU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_bienes_nocivos_o_contaminantes_excluidos_art5 :
    ∀ (c : CategoriaBienMaquilaArt5) (nec noc cont : Bool),
      (noc = true ∨ cont = true) →
      puedeIngresarBienMaquilaArt5 c nec noc cont = false := by
  intro c nec noc cont hBad
  unfold puedeIngresarBienMaquilaArt5
  rcases hBad with rfl | rfl <;> simp

theorem thm_suspension_sin_autorizacion_es_despido_art38 :
    ∀ (acuerdo finiquito : Bool),
      evaluarSuspensionDesabastecimientoArt38 true acuerdo false finiquito = .despidoIntempestivo := by
  intro acuerdo finiquito
  rfl

theorem thm_trabajador_40h_excluido_tiempo_parcial_art57 :
    ∀ (h : Horas),
      h.valor ≥ 40 →
      trabajadorAptoTiempoParcialArt57 h = false := by
  intro h hh
  unfold trabajadorAptoTiempoParcialArt57 jornadaOrdinariaSemanalMaxArt57
  simp only [decide_eq_false_iff_not, Nat.not_lt]
  exact hh

theorem thm_menor_15_prohibido_tiempo_parcial_art59 :
    ∀ (edad : Anios),
      edad.valor < 15 →
      edadPermitidaTiempoParcialArt59 edad = false := by
  intro edad h
  unfold edadPermitidaTiempoParcialArt59 edadMinimaTiempoParcialArt59
  simp only [decide_eq_false_iff_not, Nat.not_le]
  exact h

theorem thm_plazo_fijo_sin_visto_bueno_indemniza_art60 :
    ∀ (esTrab : Bool) (d : Dias) (notInf : Bool),
      evaluarTerminacionParcialArt60 .plazoFijo false esTrab d notInf =
      .invalidaConIndemnizacion50Pct := by
  intro esTrab d notInf
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 - 12 (umbrales 10 días, 6 meses, 30 días)
    esOperacionYContratoMaquilaValidoArt1 true true true true = true ∧
    calificacionMaquiladoraEnPlazoArt3 true ⟨0⟩ = false ∧
    calificacionMaquiladoraEnPlazoArt3 true ⟨1⟩ = true ∧
    calificacionMaquiladoraEnPlazoArt3 true ⟨9⟩ = true ∧
    calificacionMaquiladoraEnPlazoArt3 true ⟨10⟩ = true ∧
    calificacionMaquiladoraEnPlazoArt3 true ⟨11⟩ = false ∧
    atribucionMICIPProcedeArt4 true false = true ∧
    puedeIngresarBienMaquilaArt5 .materiasPrimasInsumosEnvases true false false = true ∧
    tratamientoDesperdicioValidoArt6 .nacionalizacion true true true = true ∧
    importacionBienesEnPlazoArt7 ⟨5⟩ false = true ∧
    importacionBienesEnPlazoArt7 ⟨6⟩ false = true ∧
    importacionBienesEnPlazoArt7 ⟨7⟩ false = false ∧
    importacionBienesEnPlazoArt7 ⟨7⟩ true = true ∧
    procedeCancelacionYRetornoArt8 true true true = true ∧
    procedeCancelacionConDiasArt8 ⟨29⟩ true = false ∧
    procedeCancelacionConDiasArt8 ⟨30⟩ true = true ∧
    procedeCancelacionConDiasArt8 ⟨31⟩ true = true ∧
    procedeSancionSuspensionMaquilaArt9 .ninguna = false ∧
    procedeSancionSuspensionMaquilaArt9 .documentosOInformesFalsos = true ∧
    puedeProrrogarOTerminarAnticipadamenteArt10 true true = true ∧
    tribunalCompetenteApelacionArt11 .tributariaAduanera = .tribunalFiscal ∧
    procedeNacionalizacionExcepcionalArt12 true true true = true := by
  decide

example :
    -- Art. 29 - 49 (90/365, 3, 2, 30)
    autoridadPoliticaLaboralArt29 true true = true ∧
    contratoTrabajoMaquiladoValidoArt30 ⟨180⟩ ⟨365⟩ true = true ∧
    formalidadContratoMaquiladoArt31 true true true = true ∧
    periodoPruebaValidoArt32 ⟨364⟩ ⟨90⟩ true = false ∧
    periodoPruebaValidoArt32 ⟨365⟩ ⟨90⟩ true = true ∧
    periodoPruebaValidoArt32 ⟨366⟩ ⟨90⟩ true = true ∧
    periodoPruebaValidoArt32 ⟨365⟩ ⟨89⟩ true = true ∧
    periodoPruebaValidoArt32 ⟨365⟩ ⟨91⟩ true = false ∧
    remuneracionMaquiladoValidaArt33 ⟨50000⟩ ⟨46000⟩ true = true ∧
    terminacionContratoMaquiladoValidaArt34 true false false = true ∧
    procedenIndemnizacionesCTArt35 true = true ∧
    renovacionOContratoNuevoArt36 false true false = true ∧
    procedeInscripcionTrabajoMaquilaArt37 true false = true ∧
    evaluarSuspensionDesabastecimientoArt38 true true true false = .suspensionAutorizadaSinRemuneracion ∧
    solicitudParalizacionEnTerminoArt39 ⟨2⟩ = true ∧
    solicitudParalizacionEnTerminoArt39 ⟨3⟩ = true ∧
    solicitudParalizacionEnTerminoArt39 ⟨4⟩ = false ∧
    reanudacionActividadesEnTerminoArt40 ⟨3⟩ ⟨2⟩ = true ∧
    reanudacionActividadesEnTerminoArt40 ⟨3⟩ ⟨3⟩ = true ∧
    reanudacionActividadesEnTerminoArt40 ⟨3⟩ ⟨4⟩ = false ∧
    reanudacionActividadesEnTerminoArt40 ⟨4⟩ ⟨3⟩ = false ∧
    supletoriedadJornadaYDescansosCTArt41 true = true ∧
    afiliacionIESSObligatoriaArt42 true true = true ∧
    importacionEspecialValidaArt43 ⟨1⟩ ⟨2⟩ true = true ∧
    importacionSinPermisoBCEValidaArt43 true ⟨1⟩ = true ∧
    importacionSinPermisoBCEValidaArt43 true ⟨2⟩ = true ∧
    importacionSinPermisoBCEValidaArt43 true ⟨3⟩ = false ∧
    reexportacionEspecialValidaArt44 true ⟨1⟩ = true ∧
    reexportacionEspecialValidaArt44 true ⟨2⟩ = true ∧
    reexportacionEspecialValidaArt44 true ⟨3⟩ = false ∧
    remesaUtilidadesSinLimitacionArt45 true true = true ∧
    exentoReservaCargaMaritimaArt46 true = true ∧
    manualesOperacionEnPlazoArt47 true ⟨29⟩ = true ∧
    manualesOperacionEnPlazoArt47 true ⟨30⟩ = true ∧
    manualesOperacionEnPlazoArt47 true ⟨31⟩ = false ∧
    regimenCambiarioMaquilaArt48 true = true ∧
    aplicaSupletoriedadGeneralArt49 true true = true := by
  decide

example :
    -- Art. 50 - 76 y Transitoria Única (8/4/50%, 40, 15, 50%/15/30, 90, 60)
    contratoTiempoParcialDiasPermitidosArt50 true = true ∧
    reconocimientoDerechosParcialArt51 false false true = true ∧
    salarioTiempoParcialValidoArt52 ⟨25000⟩ ⟨23000⟩ true = true ∧
    horasYRecargoParcialValidoArt53 ⟨7⟩ ⟨4⟩ ⟨100⟩ = 1300 ∧
    horasYRecargoParcialValidoArt53 ⟨8⟩ ⟨4⟩ ⟨100⟩ = 1400 ∧
    horasYRecargoParcialValidoArt53 ⟨9⟩ ⟨4⟩ ⟨100⟩ = 0 ∧
    horasYRecargoParcialValidoArt53 ⟨8⟩ ⟨3⟩ ⟨100⟩ = 1250 ∧
    horasYRecargoParcialValidoArt53 ⟨8⟩ ⟨5⟩ ⟨100⟩ = 0 ∧
    puedeContratarTiempoParcialArt54 true false = true ∧
    formalidadContratoParcialArt55 true true true true = true ∧
    consecuenciaViolacionTituloIIArt56 true = true ∧
    trabajadorAptoTiempoParcialArt57 ⟨39⟩ = true ∧
    trabajadorAptoTiempoParcialArt57 ⟨40⟩ = false ∧
    trabajadorAptoTiempoParcialArt57 ⟨41⟩ = false ∧
    multiplesContratosParcialesPermitidoArt58 true = true ∧
    edadPermitidaTiempoParcialArt59 ⟨14⟩ = false ∧
    edadPermitidaTiempoParcialArt59 ⟨15⟩ = true ∧
    edadPermitidaTiempoParcialArt59 ⟨16⟩ = true ∧
    evaluarTerminacionParcialArt60 .tiempoIndefinido false true ⟨14⟩ true = .invalidaPorFaltaDesahucio ∧
    evaluarTerminacionParcialArt60 .tiempoIndefinido false true ⟨15⟩ true = .validaSinIndemnizacion ∧
    evaluarTerminacionParcialArt60 .tiempoIndefinido false true ⟨16⟩ true = .validaSinIndemnizacion ∧
    evaluarTerminacionParcialArt60 .tiempoIndefinido false false ⟨29⟩ true = .invalidaPorFaltaDesahucio ∧
    evaluarTerminacionParcialArt60 .tiempoIndefinido false false ⟨30⟩ true = .validaSinIndemnizacion ∧
    evaluarTerminacionParcialArt60 .tiempoIndefinido false false ⟨31⟩ true = .validaSinIndemnizacion ∧
    montoIndemnizacionIncumplimientoPlazoFijoArt60 1000 = 500 ∧
    organizacionSindicalParcialValidaArt61 true = true ∧
    reglamentoMaquilaEnPlazoArt75 ⟨89⟩ = true ∧
    reglamentoMaquilaEnPlazoArt75 ⟨90⟩ = true ∧
    reglamentoMaquilaEnPlazoArt75 ⟨91⟩ = false ∧
    leyVigenteYPrevalenteArt76 true true = true ∧
    normativaIESSEnPlazoDTU ⟨59⟩ = true ∧
    normativaIESSEnPlazoDTU ⟨60⟩ = true ∧
    normativaIESSEnPlazoDTU ⟨61⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_RegimenDeMaquila
