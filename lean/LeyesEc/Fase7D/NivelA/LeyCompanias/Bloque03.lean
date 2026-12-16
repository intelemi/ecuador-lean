import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque03

Formalización granular integral de las 105 unidades del Bloque03 de la
**Ley de Compañías** (`ley-de-companias`, Arts. 192–271, excluyendo el núcleo
artesanal `art-198`, `art-237`, `art-238`, `art-240`):
- Compañía anónima (cont.): readquisición de acciones (plazo enajenación 5 años),
  prenda y dividendos, amortización (tope 50 %), reposición por extravío (3/15 días),
  reducción de capital y solvencia, fundadores/promotores (ventajas 10 %, 1/3 duración,
  convocatoria 6 meses) (Arts. 192–206; `art-192-1` derogado)
- Derechos del accionista, representación, convocatoria minoritaria (10 %, 15 días),
  impugnación de acuerdos (1/5 años), suspensión administrativa por Supercias
  (10/5/3/5/10/3/10 días) y acción judicial de nulidad, mora en aportes, reclamo de
  pagos indebidos (5 años), accionista extranjera (exclusión 2 años) y partes
  beneficiarias (15 años, 10 %, 2/3, 30 días) (Arts. 207–229)
- Junta general de accionistas: competencias y activo esencial (>25 %), junta ordinaria
  (3 meses), inclusión en orden del día (5 %, 72/24 horas, máx. 5 puntos, 5 días),
  convocatoria (5 días / 21 días en bolsa), acuerdos sin sesión (5 días), votaciones,
  prohibición de voto, actas (15 días), derecho de información (3 días, 50 %), apelación
  (30 días, multa 5 % / 12 SBU), carga dinámica, opresión de minorías (1 año) y
  procurador común (≥2) (Arts. 230–250)
- Administración S.A.: representación, inhabilidades, operaciones con partes relacionadas
  (4to/2do, ≥51 %, 75 %; en bolsa ≥10 %, perito 15 días, rescisión 4 años), regla de
  discrecionalidad, lealtad (secreto 1 año), conflicto de interés (75 %), grupos
  empresariales, entrega-recepción (5 días, 12 SBU), exención por inconformidad (10 días),
  administradores conjuntos (2 / ≥3), renuncia/reemplazo (15/30 días, 3 SBU/mes),
  acefalía y Directorio (Arts. 251–271).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-companias"
def codigoPadre : String := "LeyCompanias"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-192", "art-192-1", "art-193", "art-194", "art-195", "art-196", "art-197", "art-199"
  , "art-199-1", "art-199-2", "art-199-3", "art-200", "art-201", "art-202", "art-203", "art-204"
  , "art-205", "art-206", "art-207", "art-208", "art-209", "art-210", "art-211", "art-212"
  , "art-213", "art-214", "art-215", "art-215-1", "art-216", "art-216-1", "art-216-2", "art-216-3"
  , "art-216-4", "art-216-5", "art-216-6", "art-216-7", "art-217", "art-218", "art-219", "art-220"
  , "art-221", "art-221-innum-1", "art-222", "art-223", "art-224", "art-225", "art-226", "art-227"
  , "art-228", "art-229", "art-230", "art-231", "art-232", "art-233", "art-234", "art-235"
  , "art-236", "art-238-1", "art-239", "art-241", "art-242", "art-243", "art-244", "art-245"
  , "art-246", "art-247", "art-248", "art-249", "art-249-1", "art-249-2", "art-249-3", "art-250"
  , "art-251", "art-252", "art-253", "art-254", "art-255", "art-256", "art-257", "art-258"
  , "art-259", "art-260", "art-261", "art-261-1", "art-261-2", "art-261-3", "art-262", "art-262-1"
  , "art-262-2", "art-262-3", "art-262-4", "art-262-5", "art-262-6", "art-262-7", "art-262-8", "art-263"
  , "art-264", "art-265", "art-266", "art-267", "art-268", "art-269", "art-269-1", "art-270"
  , "art-271"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ExcepcionCapitalNoPagadoArt199_1 where
  | anulacionPorMoraArt219
  | amortizacionAcciones
  | derechoSeparacion
  | exclusionSocioSRLOAccionistaExtranjero
  deriving DecidableEq, Repr, BEq

inductive AccionContraSuscriptorMorosoArt206 where
  | exigirCumplimientoJudicial
  | tenerPorNoSuscritasAcciones
  deriving DecidableEq, Repr, BEq

inductive DerechoFundamentalAccionistaArt207 where
  | calidadDeSocio
  | participarBeneficiosSociales
  | participarAcervoLiquidacion
  | intervenirYVotarEnJuntas
  | integrarOrganosAdminOFiscalizacion
  | preferenciaSuscripcionAumento
  | impugnarApelarNulidadOSuspension
  | negociarLibrementeAcciones
  deriving DecidableEq, Repr, BEq

inductive CausalImprocedenciaImpugnacionArt215_1 where
  | vicioMeramenteProcedimental
  | infoIncompletaNoEsencial
  | participacionNoLegitimadoNoDeterminante
  | votoInvalidoOErrorComputoNoDeterminante
  deriving DecidableEq, Repr, BEq

inductive OpcionCobroMorosoArt219 where
  | reclamarViaVerbalSumariaEInteres
  | ejecucionDirectaBienes
  | enajenacionCertificadosProvisionales
  | rescisionYAnulacionTrasVentaFrustrada
  deriving DecidableEq, Repr, BEq

inductive CausalNulidadJuntaArt247 where
  | faltaCapacidadFinalidadEstatutaria
  | infraccionArts221_233_236_237_238_240_243
  | faltaQuorumLegalOEstatutario
  | objetoIlicitoImposibleOInmoral
  | incompatibleNaturalezaSAOProteccionAcreedores
  | omisionConvocatoriaComisarios
  | otroMotivoNulidadLegal
  deriving DecidableEq, Repr, BEq

inductive CausalResponsabilidadSolidariaAdminArt256 where
  | verdadCapitalSuscritoYEntregaBienes
  | existenciaRealDividendosDeclarados
  | existenciaYExactitudLibros
  | exactoCumplimientoAcuerdosJunta
  | cumplimientoFormalidadesExistencia
  deriving DecidableEq, Repr, BEq

inductive SupuestoConflictoProhibidoArt262_2 where
  | participarVotacionConConflicto
  | usarNombreCargoParaInfluirPrivado
  | usarActivosOInfoConfidencialFinesPrivados
  | aprovecharOportunidadesNegocioSociedad
  | interesEconomicoSustancialPropioOAjeno
  | obtenerVentajasTercerosNoCortesia
  | competenciaEfectivaActualOPotencial
  deriving DecidableEq, Repr, BEq

inductive CausalExtincionRespAdminArt265 where
  | aprobacionBalanceYAnexos
  | cumplimientoAcuerdosJunta
  | aprobacionGestionRenunciaOTransaccion
  | constanciaOposicionArt264
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 192 Ley de Compañías: readquisición de acciones liberadas con cargo a utilidades/reservas
    libres, sin reducir capital y con enajenación obligatoria dentro de `5` años. -/
def plazoMaxEnajenacionReadquiridasAniosArt192 : Anios := ⟨5⟩

def readquisicionAccionesValidaArt192
    (mayoriaConcurrentes consentimientoAccionista cargoUtilidadesOReservasLibres
     accionesLiberadas noDisminuyeCapital : Bool)
    (aniosEnPoderCompania : Anios) : Bool :=
  mayoriaConcurrentes && consentimientoAccionista && cargoUtilidadesOReservasLibres &&
  accionesLiberadas && noDisminuyeCapital &&
  decide (aniosEnPoderCompania.valor ≤ plazoMaxEnajenacionReadquiridasAniosArt192.valor)

/-- Art. 193 Ley de Compañías: prohibición de préstamos o anticipos sobre acciones propias,
    salvo la excepción del Art. 297. -/
def prestamoSobreAccionesPropiasPermitidoArt193 (excepcionArt297 : Bool) : Bool :=
  excepcionArt297

/-- Art. 194 Ley de Compañías: en prenda de acciones, derechos de accionista y dividendos
    corresponden al propietario salvo estipulación en contrario. -/
def propietarioEjerceDerechosEnPrendaArt194 (estipulacionEnContrario : Bool) : Bool :=
  !estipulacionEnContrario

/-- Art. 195 Ley de Compañías: dividendos de certificado provisional y acciones en proporción
    a la parte pagada del capital suscrito a la fecha del balance. -/
def dividendoProporcionalPagadoArt195 (dividendoTotal capitalSuscrito capitalPagado : Nat) : Nat :=
  if capitalSuscrito == 0 then 0
  else (dividendoTotal * capitalPagado) / capitalSuscrito

/-- Art. 196 Ley de Compañías: amortización de acciones con cargo al capital no podrá exceder
    del `50 %` (`5000` bps) del capital social y exige acuerdo previo de reducción. -/
def limiteAmortizacionAccionesBpsArt196 : PuntosBase := ⟨5000⟩

def amortizacionAccionesSAValidaArt196
    (acuerdoPrevioReduccion : Bool) (capitalSocial montoAmortizado : CentavosUSD) : Bool :=
  acuerdoPrevioReduccion &&
  capitalSocial.valor > 0 &&
  decide (montoAmortizado.valor * 10000 ≤ capitalSocial.valor * limiteAmortizacionAccionesBpsArt196.valor)

/-- Art. 197 Ley de Compañías: reposición de título o certificado extraviado/destruido tras
    `3` días consecutivos de publicación en portal Supercias y `15` días desde último aviso. -/
def diasPublicacionExtravioArt197 : Dias := ⟨3⟩
def esperaAnulacionExtravioDiasArt197 : Dias := ⟨15⟩

def anulacionTituloExtraviadoValidaArt197 (diasPublicados diasDesdeUltimoAviso : Dias) : Bool :=
  decide (diasPublicados.valor ≥ diasPublicacionExtravioArt197.valor) &&
  decide (diasDesdeUltimoAviso.valor ≥ esperaAnulacionExtravioDiasArt197.valor)

/-- Art. 199 Ley de Compañías: reducción de capital suscrito con resolución de junta, aprobación
    Supercias e informe de solvencia; improcedente si patrimonio neto resultante es negativo. -/
def reduccionCapitalSAValidaArt199
    (resolucionJunta aprobacionSupercias informeSolvencia : Bool)
    (patrimonioAntes montoReduccion : CentavosUSD) : Bool :=
  resolucionJunta && aprobacionSupercias && informeSolvencia &&
  decide (patrimonioAntes.valor ≥ montoReduccion.valor)

/-- Art. 199.1 Ley de Compañías: disminución de capital exige capital íntegramente pagado,
    salvo excepciones legales expresas. -/
def reduccionCapitalPagadoRequeridoArt199_1
    (capitalPagadoTotalmente : Bool) (excepcion : Option ExcepcionCapitalNoPagadoArt199_1) : Bool :=
  capitalPagadoTotalmente || excepcion.isSome

/-- Art. 199.2 Ley de Compañías: derecho de reparto proporcional en descapitalización, renunciable
    únicamente de forma expresa y escrita, e irrestringible por estatuto. -/
def renunciaRepartoDescapitalizacionValidaArt199_2
    (renunciaExpresaEscrita restringidoPorEstatuto : Bool) : Bool :=
  !restringidoPorEstatuto && renunciaExpresaEscrita

/-- Art. 199.3 Ley de Compañías: devolución de capital con afectación a caja o bancos requiere
    aprobación de forma y cronograma de pago por junta general. -/
def devolucionCajaBancosValidaArt199_3 (afectaCajaOBancos aproboFormaYCronograma : Bool) : Bool :=
  !afectaCajaOBancos || aproboFormaYCronograma

/-- Art. 200 Ley de Compañías: reconocimiento de calidad de socio por inscripción en Libro de
    Acciones y Accionistas. -/
def esAccionistaReconocidoArt200 (inscritoEnLibroAcciones : Bool) : Bool :=
  inscritoEnLibroAcciones

/-- Art. 201 Ley de Compañías: responsabilidad solidaria e ilimitada de fundadores/promotores
    y derecho de repetición tras aprobación constitutiva. -/
def fundadorRepiteGastosConstitucionArt201 (companiaAprobadaConstituida : Bool) : Bool :=
  companiaAprobadaConstituida

/-- Art. 202 Ley de Compañías: obligación de entregar a administradores documentos, bienes y
    dinero de integración inicial. -/
def entregaConstitucionAdministradoresArt202 (entregoDocumentos entregoEspeciesYDinero : Bool) : Bool :=
  entregoDocumentos && entregoEspeciesYDinero

/-- Art. 203 Ley de Compañías: ventajas de fundadores/promotores hasta `10 %` (`1000` bps) de
    beneficios netos y por tiempo no mayor a `1/3` de duración de la compañía; prohibida en acciones. -/
def topeBeneficiosFundadoresBpsArt203 : PuntosBase := ⟨1000⟩
def divisorDuracionMaxVentajasArt203 : Nat := 3

def ventajaFundadoresValidaArt203
    (porcentajeBeneficiosBps : PuntosBase) (aniosVentaja duracionCompaniaAnios : Nat)
    (enAccionesOObligaciones : Bool) : Bool :=
  !enAccionesOObligaciones &&
  duracionCompaniaAnios > 0 &&
  decide (porcentajeBeneficiosBps.valor ≤ topeBeneficiosFundadoresBpsArt203.valor) &&
  decide (aniosVentaja * divisorDuracionMaxVentajasArt203 ≤ duracionCompaniaAnios)

/-- Art. 204 Ley de Compañías: actos previos a inscripción obligan a la compañía solo mediante
    ratificación expresa. -/
def actoPrevioObligaCompaniaArt204 (ratificadoExpresamente : Bool) : Bool :=
  ratificadoExpresamente

/-- Art. 205 Ley de Compañías: promotores obligados a convocar junta constitutiva en plazo
    máximo de `6` meses desde la escritura de promoción. -/
def plazoConvocatoriaPromotoresMesesArt205 : Meses := ⟨6⟩

def convocatoriaJuntaPromotoresOportunaArt205 (mesesDesdeEscrituraPromocion : Meses) : Bool :=
  decide (mesesDesdeEscrituraPromocion.valor ≤ plazoConvocatoriaPromotoresMesesArt205.valor)

/-- Art. 206 Ley de Compañías: remedios frente al suscriptor incumplido y resarcimiento de daños. -/
def remedioSuscriptorIncumplidoArt206
    (accion : AccionContraSuscriptorMorosoArt206) (incluyeDanosYPerjuicios : Bool) : Bool :=
  match accion with
  | .exigirCumplimientoJudicial => incluyeDanosYPerjuicios
  | .tenerPorNoSuscritasAcciones => incluyeDanosYPerjuicios

/-- Art. 207 Ley de Compañías: ocho derechos fundamentales intangibles del accionista, salvo
    suspensión por incumplimiento del Art. 221 innumerado 1. -/
def derechoFundamentalVigenteArt207
    (d : DerechoFundamentalAccionistaArt207) (suspendidoPor221Innum1 : Bool) : Bool :=
  match d with
  | .intervenirYVotarEnJuntas => !suspendidoPor221Innum1
  | _ => true

/-- Art. 208 Ley de Compañías: reparto de utilidades en proporción al valor pagado, solo de
    beneficio líquido y percibido, y prohibición de pagar intereses. -/
def repartoUtilidadesSAValidoArt208
    (proporcionalValorPagado soloBeneficioLiquidoPercibido pagaIntereses : Bool) : Bool :=
  proporcionalValorPagado && soloBeneficioLiquidoPercibido && !pagaIntereses

/-- Art. 209 Ley de Compañías: crédito exigible del accionista frente a la compañía una vez
    acordada la distribución de dividendos por junta general. -/
def tieneCreditoExigibleDividendoArt209 (acuerdoJuntaDistribucion : Bool) : Bool :=
  acuerdoJuntaDistribucion

/-- Art. 210 Ley de Compañías: voto proporcional al valor pagado, nulidad de restricción
    estatutaria y validez de acuerdos de accionistas legales. -/
def restriccionVotoValidaArt210 (enEstatutoSocial enAcuerdoAccionistasLegal : Bool) : Bool :=
  !enEstatutoSocial && enAcuerdoAccionistasLegal

/-- Art. 211 Ley de Compañías: representación indivisible (`1` representante) e inhabilidad de
    administradores, comisarios y auditores externos salvo representación legal. -/
def maxRepresentantesPorAccionistaArt211 : Nat := 1

def representanteAccionistaHabilArt211
    (numRepresentantesPorAccionista : Nat)
    (esAdminComisarioOAuditorExt esRepresentanteLegalAccionista : Bool) : Bool :=
  decide (numRepresentantesPorAccionista == maxRepresentantesPorAccionistaArt211) &&
  (!esAdminComisarioOAuditorExt || esRepresentanteLegalAccionista)

/-- Art. 212 Ley de Compañías: petición a administradores/comisarios por omisión de balance y
    recurso a Supercias tras `15` días sin convocatoria. -/
def esperaConvocatoriaBalanceDiasArt212 : Dias := ⟨15⟩

def puedeRecurrirASuperciasPorBalanceArt212
    (solicitoAAdminOComisario : Bool) (diasSinConvocatoria : Dias) : Bool :=
  solicitoAAdminOComisario &&
  decide (diasSinConvocatoria.valor ≥ esperaConvocatoriaBalanceDiasArt212.valor)

/-- Art. 213 Ley de Compañías: minoría `≥ 10 %` (`1000` bps) solicita convocatoria y recurre al
    Superintendente si hay negativa o transcurren `15` días sin convocar. -/
def umbralMinoriaConvocatoriaSABpsArt213 : PuntosBase := ⟨1000⟩
def esperaConvocatoriaMinoriaDiasArt213 : Dias := ⟨15⟩

def solicitudConvocatoriaMinoriaValidaArt213
    (capitalSocial capitalSolicitante : CentavosUSD)
    (diasSinConvocatoria : Dias) (rehusadaExpresamente : Bool) : Bool :=
  capitalSocial.valor > 0 &&
  decide (capitalSolicitante.valor * 10000 ≥ capitalSocial.valor * umbralMinoriaConvocatoriaSABpsArt213.valor) &&
  (rehusadaExpresamente || decide (diasSinConvocatoria.valor ≥ esperaConvocatoriaMinoriaDiasArt213.valor))

/-- Art. 214 Ley de Compañías: denuncia escrita de accionista ante comisarios e inclusión
    obligatoria en informe a junta general. -/
def denunciaAnteComisariosValidaArt214 (porEscrito incluidaEnInformeComisario : Bool) : Bool :=
  porEscrito && incluidaEnInformeComisario

/-- Art. 215 Ley de Compañías: impugnación de acuerdos en `1` año (ordinaria) o `5` años
    (contrarios al orden público), salvo sustitución válida previa. -/
def plazoImpugnacionOrdinariaAniosArt215 : Anios := ⟨1⟩
def plazoImpugnacionOrdenPublicoAniosArt215 : Anios := ⟨5⟩

def impugnacionAcuerdoProcedenteArt215
    (contrarioOrdenPublico : Bool) (aniosTranscurridos : Anios)
    (sustituidoAntesDemanda legitimado : Bool) : Bool :=
  !sustituidoAntesDemanda && legitimado &&
  if contrarioOrdenPublico then
    decide (aniosTranscurridos.valor ≤ plazoImpugnacionOrdenPublicoAniosArt215.valor)
  else
    decide (aniosTranscurridos.valor ≤ plazoImpugnacionOrdinariaAniosArt215.valor)

/-- Art. 215.1 Ley de Compañías: improcedencia de impugnación por defectos menores salvo
    carácter esencial o determinante. -/
def procedeImpugnacionPorVicioArt215_1
    (c : CausalImprocedenciaImpugnacionArt215_1) (fueDeterminanteOEsencial : Bool) : Bool :=
  match c with
  | _ => fueDeterminanteOEsencial

/-- Art. 216 Ley de Compañías: suspensión administrativa por Supercias ante contravención o
    abuso de votación, siempre que el acuerdo no se haya ejecutado al recibirse la petición. -/
def suspensionSuperciasProcedenteArt216
    (contravencionOAbusoVoto ejecutadaAlRecibirPeticion : Bool) : Bool :=
  contravencionOAbusoVoto && !ejecutadaAlRecibirPeticion

/-- Art. 216.1 Ley de Compañías: término de solicitud de suspensión de `10` días tras clausura
    o `5` días desde recepción de acta sin sesión formal. -/
def terminoSolicitudSuspensionOrdinarioDiasArt216_1 : Dias := ⟨10⟩
def terminoSolicitudSuspensionNoInstaladaDiasArt216_1 : Dias := ⟨5⟩

def solicitudSuspensionEnTerminoArt216_1
    (esJuntaNoInstalada : Bool) (diasHabilesTranscurridos : Dias) (noConcurrioOVotoEnContra : Bool) : Bool :=
  noConcurrioOVotoEnContra &&
  if esJuntaNoInstalada then
    decide (diasHabilesTranscurridos.valor ≤ terminoSolicitudSuspensionNoInstaladaDiasArt216_1.valor)
  else
    decide (diasHabilesTranscurridos.valor ≤ terminoSolicitudSuspensionOrdinarioDiasArt216_1.valor)

/-- Art. 216.2 Ley de Compañías: calificación de admisibilidad en `3` días término y
    subsanación/aclaración del peticionario en `3` días término. -/
def terminoAdmisionSuperciasDiasArt216_2 : Dias := ⟨3⟩
def terminoAclaracionPeticionarioDiasArt216_2 : Dias := ⟨3⟩

def tramiteAdmisibilidadSuspensionArt216_2
    (diasCalificacion diasAclaracion : Dias) (cumpleRequisitosOCorrigio : Bool) : Bool :=
  cumpleRequisitosOCorrigio &&
  decide (diasCalificacion.valor ≤ terminoAdmisionSuperciasDiasArt216_2.valor) &&
  decide (diasAclaracion.valor ≤ terminoAclaracionPeticionarioDiasArt216_2.valor)

/-- Art. 216.3 Ley de Compañías: notificación de la admisión a la compañía dentro de `5` días
    término posteriores a la admisión. -/
def terminoNotificacionCompaniaDiasArt216_3 : Dias := ⟨5⟩

def notificacionAdmisionEnTerminoArt216_3 (admitida : Bool) (diasHabilesNotificacion : Dias) : Bool :=
  admitida && decide (diasHabilesNotificacion.valor ≤ terminoNotificacionCompaniaDiasArt216_3.valor)

/-- Art. 216.4 Ley de Compañías: término de `5` días adicionales para contestación de la compañía. -/
def terminoContestacionCompaniaDiasArt216_4 : Dias := ⟨5⟩

def contestacionCompaniaEnTerminoArt216_4 (diasHabilesContestacion : Dias) : Bool :=
  decide (diasHabilesContestacion.valor ≤ terminoContestacionCompaniaDiasArt216_4.valor)

/-- Art. 216.5 Ley de Compañías: conclusiones preliminares en `10` días término, término común de
    descargos de `3` días y resolución administrativa final en `10` días posteriores. -/
def terminoConclusionesPrelimDiasArt216_5 : Dias := ⟨10⟩
def terminoComunDescargosDiasArt216_5 : Dias := ⟨3⟩
def terminoResolucionFinalDiasArt216_5 : Dias := ⟨10⟩

def plazosResolucionSuspensionCumplidosArt216_5
    (diasConclusiones diasDescargos diasResolucion : Dias) : Bool :=
  decide (diasConclusiones.valor ≤ terminoConclusionesPrelimDiasArt216_5.valor) &&
  decide (diasDescargos.valor ≤ terminoComunDescargosDiasArt216_5.valor) &&
  decide (diasResolucion.valor ≤ terminoResolucionFinalDiasArt216_5.valor)

/-- Art. 216.6 Ley de Compañías: impugnación judicial en procedimiento sumario dentro de `10`
    días término desde la notificación, con efecto únicamente devolutivo. -/
def terminoImpugnacionJudicialDiasArt216_6 : Dias := ⟨10⟩

def impugnacionResolucionSuperciasValidaArt216_6
    (diasHabilesDesdeNotif : Dias) (efectoSuspensivoSolicitado : Bool) : Bool :=
  !efectoSuspensivoSolicitado &&
  decide (diasHabilesDesdeNotif.valor ≤ terminoImpugnacionJudicialDiasArt216_6.valor)

/-- Art. 216.7 Ley de Compañías: acción judicial de nulidad en procedimiento sumario y medida
    cautelar de suspensión previa a ejecución sin paralizar actividades ni perjudicar terceros. -/
def accionNulidadJudicialProcedenteArt216_7
    (aproboResolucion ejecutoSabiendoVicio alertoDefectoOportuno : Bool) : Bool :=
  !aproboResolucion && !ejecutoSabiendoVicio && alertoDefectoOportuno

def medidaCautelarSuspensionNulidadArt216_7
    (paralizaActividades motivosGraves perjuicioTerceros yaEjecutada : Bool) : Bool :=
  !paralizaActividades && motivosGraves && !perjuicioTerceros && !yaEjecutada

/-- Art. 217 Ley de Compañías: prohibición de obligar a aumentar aporte salvo previsión
    estatutaria o reforma aprobada por unanimidad de todos los accionistas. -/
def obligacionAumentarAporteValidaArt217
    (previstoEnEstatutoOriginal aprobadoPorUnanimidadTotal : Bool) : Bool :=
  previstoEnEstatutoOriginal || aprobadoPorUnanimidadTotal

/-- Art. 218 Ley de Compañías: responsabilidad personal del suscriptor por pago íntegro no
    obstante cesión o traspaso. -/
def responsablePagoIntegroAccionArt218 (esSuscriptorOriginal : Bool) : Bool :=
  esSuscriptorOriginal

/-- Art. 219 Ley de Compañías: opciones de cobro frente al accionista moroso y rescisión/anulación
    únicamente si no se pudo efectuar la venta de certificados. -/
def remedioMoraAccionistaValidoArt219
    (op : OpcionCobroMorosoArt219) (ventaFrustradaParaAnulacion : Bool) : Bool :=
  match op with
  | .rescisionYAnulacionTrasVentaFrustrada => ventaFrustradaParaAnulacion
  | _ => true

/-- Art. 220 Ley de Compañías: reclamo de pagos recibidos en infracción legal prescribe en `5`
    años, salvo percepción de buena fe de participación de beneficios. -/
def prescripcionReclamoPagosIndebidosAniosArt220 : Anios := ⟨5⟩

def accionReclamoPagoIndebidoProcedeArt220
    (percibidoBuenaFeComoBeneficio : Bool) (aniosDesdePago : Anios) : Bool :=
  !percibidoBuenaFeComoBeneficio &&
  decide (aniosDesdePago.valor ≤ prescripcionReclamoPagosIndebidosAniosArt220.valor)

/-- Art. 221 Ley de Compañías: nulidad de cláusulas estatutarias que supriman o disminuyan
    derechos de terceros, de crédito o de minorías. -/
def clausulaEstatutariaIntangibilidadValidaArt221
    (afectaTercerosOCredito suprimeDerechosMinorias : Bool) : Bool :=
  !afectaTercerosOCredito && !suprimeDerechosMinorias

/-- Art. 221 innumerado 1 Ley de Compañías: obligación anual en diciembre de accionista sociedad
    extranjera; suspensión de voto si omite antes de junta y exclusión tras `≥ 2` años consecutivos. -/
def aniosIncumplimientoExclusionSAArt221_1 : Anios := ⟨2⟩

def accionistaExtranjeraExcluibleSAArt221_1
    (entregoCertificacionAntesJunta : Bool) (aniosIncumplimientoConsecutivos : Anios) : Bool :=
  !entregoCertificacionAntesJunta &&
  decide (aniosIncumplimientoConsecutivos.valor ≥ aniosIncumplimientoExclusionSAArt221_1.valor)

/-- Art. 222 Ley de Compañías: partes beneficiarias hasta `15` años y hasta `10 %` (`1000` bps)
    de beneficios anuales, con preferencia tras provisión de reserva legal. -/
def maxDuracionPartesBeneficiariasAniosArt222 : Anios := ⟨15⟩
def maxParticipacionPartesBeneficiariasBpsArt222 : PuntosBase := ⟨1000⟩

def emisionParteBeneficiariaValidaArt222
    (aniosDuracion : Anios) (porcentajeUtilidadesBps : PuntosBase) (hechaReservaLegal : Bool) : Bool :=
  hechaReservaLegal &&
  decide (aniosDuracion.valor ≤ maxDuracionPartesBeneficiariasAniosArt222.valor) &&
  decide (porcentajeUtilidadesBps.valor ≤ maxParticipacionPartesBeneficiariasBpsArt222.valor)

/-- Art. 223 Ley de Compañías: título de parte beneficiaria en castellano con menciones legales. -/
def tituloParteBeneficiariaCompletoArt223
    (enCastellano indicaCapitalYPorcentaje indicaPlazoYFirma : Bool) : Bool :=
  enCastellano && indicaCapitalYPorcentaje && indicaPlazoYFirma

/-- Art. 225 Ley de Compañías: extinción futura por disolución subsistiendo cobro de beneficios
    no percibidos hasta la fecha de disolución. -/
def cobroParteBeneficiariaProcedeArt225
    (companiaDisuelta devengadoAntesDisolucion : Bool) : Bool :=
  !companiaDisuelta || devengadoAntesDisolucion

/-- Art. 226 Ley de Compañías: titulares de partes beneficiarias no gozan de derechos de accionistas. -/
def tieneDerechosAccionistaPorParteBenefArt226 (esAccionistaAdemas : Bool) : Bool :=
  esAccionistaAdemas

/-- Art. 227 Ley de Compañías: impugnación por tenedores de `≥ 2/3` de partes beneficiarias con
    depósito judicial de títulos dentro de `30` días desde el acuerdo. -/
def numeradorQuorumImpugnacionPBArt227 : Nat := 2
def denominadorQuorumImpugnacionPBArt227 : Nat := 3
def plazoImpugnacionPBDiasArt227 : Dias := ⟨30⟩

def impugnacionParteBeneficiariaValidaArt227
    (totalPB pbImpugnantes : Nat) (titulosDepositados : Bool) (diasDesdeAcuerdo : Dias) : Bool :=
  totalPB > 0 && titulosDepositados &&
  decide (pbImpugnantes * denominadorQuorumImpugnacionPBArt227 ≥ totalPB * numeradorQuorumImpugnacionPBArt227) &&
  decide (diasDesdeAcuerdo.valor ≤ plazoImpugnacionPBDiasArt227.valor)

/-- Art. 228 Ley de Compañías: base de cálculo de utilidades de partes beneficiarias según
    declaraciones de impuesto a la renta de la compañía. -/
def baseCalculoParteBeneficiariaValidaArt228 (usaDeclaracionIR : Bool) : Bool :=
  usaDeclaracionIR

/-- Art. 229 Ley de Compañías: exclusión de utilidades de partes beneficiarias para cálculo de
    indemnizaciones del Art. 95 del Código del Trabajo. -/
def incluyePBEnIndemnizacionLaboralArt229 (esUtilidadDeParteBeneficiaria : Bool) : Bool :=
  !esUtilidadDeParteBeneficiaria

/-- Art. 230 Ley de Compañías: obligatoriedad de resoluciones válidas de junta general e
    independencia frente a nulidad de medios probatorios. -/
def resolucionJuntaSAObligatoriaArt230 (adoptadaValidamente : Bool) : Bool :=
  adoptadaValidamente

/-- Art. 231 Ley de Compañías: competencias de junta general y presunción de activo esencial
    cuando operación supera el `25 %` (`2500` bps) de los activos del último balance aprobado. -/
def umbralActivoEsencialBpsArt231 : PuntosBase := ⟨2500⟩

def requiereAprobacionJuntaPorActivoEsencialArt231
    (activosTotales valorOperacion : CentavosUSD) : Bool :=
  activosTotales.valor > 0 &&
  decide (valorOperacion.valor * 10000 > activosTotales.valor * umbralActivoEsencialBpsArt231.valor)

/-- Art. 233 Ley de Compañías: lugar físico/telemático, verificación de presencia y votación y
    grabación magnética obligatoria salvo junta universal sin pedido expreso. -/
def sesionJuntaSAValidaArt233
    (enDomicilioOTelematica verificadaPresenciaYVoto esUniversal solicitaGrabacion grabada : Bool) : Bool :=
  enDomicilioOTelematica && verificadaPresenciaYVoto &&
  (grabada || (esUniversal && !solicitaGrabacion))

/-- Art. 234 Ley de Compañías: junta ordinaria al menos anual dentro de los `3` meses posteriores
    al fin del ejercicio; remoción de administradores aun fuera del orden del día. -/
def plazoJuntaOrdinariaMesesArt234 : Meses := ⟨3⟩

def juntaOrdinariaEnPlazoArt234 (mesesDesdeFinEjercicio : Meses) : Bool :=
  decide (mesesDesdeFinEjercicio.valor ≤ plazoJuntaOrdinariaMesesArt234.valor)

/-- Art. 235 Ley de Compañías: inclusión en orden del día por minoría `≥ 5 %` (`500` bps) dentro
    de `72` horas, máximo `5` puntos, traslado en `24` horas e instalación tras `5` días. -/
def umbralInclusionOrdenDiaBpsArt235 : PuntosBase := ⟨500⟩
def plazoSolicitudInclusionHorasArt235 : Horas := ⟨72⟩
def maxPuntosAdicionalesJuntaArt235 : Nat := 5
def plazoTrasladoInclusionHorasArt235 : Horas := ⟨24⟩
def esperaInstalacionDiasArt235 : Dias := ⟨5⟩

def solicitudInclusionOrdenDiaValidaArt235
    (capitalSocial capitalMinoritario : CentavosUSD)
    (horasDesdeConvocatoria : Horas) (puntosAcumulados : Nat)
    (horasTraslado : Horas) (diasEsperaInstalacion : Dias) : Bool :=
  capitalSocial.valor > 0 &&
  decide (capitalMinoritario.valor * 10000 ≥ capitalSocial.valor * umbralInclusionOrdenDiaBpsArt235.valor) &&
  decide (horasDesdeConvocatoria.valor ≤ plazoSolicitudInclusionHorasArt235.valor) &&
  decide (puntosAcumulados ≥ 1 && puntosAcumulados ≤ maxPuntosAdicionalesJuntaArt235) &&
  decide (horasTraslado.valor ≤ plazoTrasladoInclusionHorasArt235.valor) &&
  decide (diasEsperaInstalacion.valor ≥ esperaInstalacionDiasArt235.valor)

/-- Art. 236 Ley de Compañías: convocatoria mínima `5` días (`21` días si cotiza en bolsa),
    reporte Art. 20 en primeros `5` meses en bolsa y exención de reunión en unipersonales. -/
def anticipacionConvocatoriaSADiasArt236 : Dias := ⟨5⟩
def anticipacionConvocatoriaBolsaDiasArt236 : Dias := ⟨21⟩
def plazoInfoArt20BolsaMesesArt236 : Meses := ⟨5⟩

def convocatoriaJuntaSAValidaArt236
    (cotizaEnBolsa esUnipersonal : Bool) (diasAnticipacion : Dias) : Bool :=
  esUnipersonal ||
  if cotizaEnBolsa then decide (diasAnticipacion.valor ≥ anticipacionConvocatoriaBolsaDiasArt236.valor)
  else decide (diasAnticipacion.valor ≥ anticipacionConvocatoriaSADiasArt236.valor)

def infoArt20BolsaEnPlazoArt236 (mesesTranscurridosAnio : Meses) : Bool :=
  decide (mesesTranscurridosAnio.valor ≥ 1 && mesesTranscurridosAnio.valor ≤ plazoInfoArt20BolsaMesesArt236.valor)

/-- Art. 238.1 Ley de Compañías: acuerdos sin sesión formal en plazo `≤ 5` días, conformidad y
    voto de todos los accionistas, mayoría de capital pagado e informe en `≤ 5` días. -/
def maxDiasRespuestaSinSesionArt238_1 : Dias := ⟨5⟩
def maxDiasInformeSinSesionArt238_1 : Dias := ⟨5⟩

def acuerdoSinSesionFormalValidoArt238_1
    (diasRespuesta diasInforme : Dias) (conformidadTotalAccionistas mayoriaCapitalPagado : Bool) : Bool :=
  conformidadTotalAccionistas && mayoriaCapitalPagado &&
  decide (diasRespuesta.valor ≤ maxDiasRespuestaSinSesionArt238_1.valor) &&
  decide (diasInforme.valor ≤ maxDiasInformeSinSesionArt238_1.valor)

/-- Art. 239 Ley de Compañías: formación de lista de asistentes por secretario antes de instalar
    junta, firmada por secretario y presidente. -/
def listaAsistentesValidaArt239 (formadaAntesInstalacion firmadaPresidenteYSecretario : Bool) : Bool :=
  formadaAntesInstalacion && firmadaPresidenteYSecretario

/-- Art. 241 Ley de Compañías: mayoría de votos del capital pagado concurrente; blancos y
    abstenciones se suman a la mayoría numérica. -/
def decisionJuntaSAAprobadaArt241 (votosAFavor votosEnContra votosBlancoOAbstencion : Nat) : Bool :=
  let total := votosAFavor + votosEnContra + votosBlancoOAbstencion
  total > 0 && votosAFavor > votosEnContra && (votosAFavor + votosBlancoOAbstencion) * 2 > total

/-- Art. 242 Ley de Compañías: convocatoria individual a comisarios y no diferimiento por su inasistencia. -/
def reunionValidaPeseInasistenciaComisarioArt242 (comisarioConvocadoIndividualmente : Bool) : Bool :=
  comisarioConvocadoIndividualmente

/-- Art. 243 Ley de Compañías: prohibición de votar de administradores/fiscalizadores en cuentas,
    remoción, responsabilidad e interés opuesto; nulidad solo si voto prohibido fue determinante. -/
def resolucionSinVotoProhibidoValidaArt243
    (esUnipersonalOTodosAdmins votoInhabilitadoDeterminante : Bool) : Bool :=
  esUnipersonalOTodosAdmins || !votoInhabilitadoDeterminante

/-- Art. 244 Ley de Compañías: presidencia y secretaría estatutaria o ad-hoc por mayoría de presentes. -/
def mesaDirectivaJuntaSAValidaArt244 (presidenteDesignadoOAdHoc secretarioLegalOAdHoc : Bool) : Bool :=
  presidenteDesignadoOAdHoc && secretarioLegalOAdHoc

/-- Art. 245 Ley de Compañías: obligatoriedad de resoluciones para todos los accionistas aun
    ausentes, salvo ejercicio del derecho de oposición legal. -/
def resolucionObligaAusenteArt245 (ejercioOposicionLegal : Bool) : Bool :=
  !ejercioOposicionLegal

/-- Art. 246 Ley de Compañías: acta firmada por presidente y secretario, expediente completo y
    extensión/firma dentro de los `15` días posteriores a la reunión. -/
def plazoMaxFirmaActaDiasArt246 : Dias := ⟨15⟩

def actaJuntaSACompletaArt246
    (firmadaPresidenteYSecretario expedienteCompleto : Bool) (diasHastaFirma : Dias) : Bool :=
  firmadaPresidenteYSecretario && expedienteCompleto &&
  decide (diasHastaFirma.valor ≤ plazoMaxFirmaActaDiasArt246.valor)

/-- Art. 247 Ley de Compañías: siete causales taxativas de nulidad de resoluciones de junta S.A. -/
def resolucionJuntaSANulaArt247 (c : CausalNulidadJuntaArt247) : Bool :=
  match c with
  | _ => true

/-- Art. 248 Ley de Compañías: solicitud de información previa hasta `3` días antes, no negativa
    desde `50 %` (`5000` bps) del capital pagado y diferimiento hasta `3` días (improcedente si
    convocó comisario urgente o Supercias). -/
def diasAnticipacionInfoPreviaArt248 : Dias := ⟨3⟩
def maxDiasDiferimientoJuntaArt248 : Dias := ⟨3⟩
def umbralNoNegativaInfoBpsArt248 : PuntosBase := ⟨5000⟩

def solicitudInfoPreviaOportunaArt248 (diasAntesJunta : Dias) : Bool :=
  decide (diasAntesJunta.valor ≥ diasAnticipacionInfoPreviaArt248.valor)

def procedeDiferimientoPorInfoArt248
    (convocadaUrgenteComisarioOSupercias solicitoPreviamenteNoRespondida : Bool)
    (capitalPagado capitalSolicitante : CentavosUSD) (diasDiferimiento : Dias) : Bool :=
  !convocadaUrgenteComisarioOSupercias &&
  decide (diasDiferimiento.valor ≥ 1 && diasDiferimiento.valor ≤ maxDiasDiferimientoJuntaArt248.valor) &&
  (solicitoPreviamenteNoRespondida ||
   (capitalPagado.valor > 0 &&
    decide (capitalSolicitante.valor * 10000 ≥ capitalPagado.valor * umbralNoNegativaInfoBpsArt248.valor)))

/-- Art. 249 Ley de Compañías: apelación en `30` días término, repetición derivada tras `1` mes y
    multa por demanda abusiva hasta `5 %` (`500` bps) del patrimonio o `12` SBU si negativo. -/
def terminoApelacionJuntaDiasArt249 : Dias := ⟨30⟩
def plazoRepeticionDerivadaMesesArt249 : Meses := ⟨1⟩
def topeMultaAbusoPatrimonioBpsArt249 : PuntosBase := ⟨500⟩
def topeMultaAbusoSBUArt249 : SBU := ⟨12⟩

def apelacionAccionistaAdmisibleArt249
    (diasHabilesDesdeClausura : Dias) (noAsistioOVotoEnContra sobreResponsabilidadAdmin : Bool) : Bool :=
  noAsistioOVotoEnContra && !sobreResponsabilidadAdmin &&
  decide (diasHabilesDesdeClausura.valor ≤ terminoApelacionJuntaDiasArt249.valor)

def repeticionDerivadaHabilitadaArt249 (mesesDesdeSolicitudAdmin : Meses) : Bool :=
  decide (mesesDesdeSolicitudAdmin.valor ≥ plazoRepeticionDerivadaMesesArt249.valor)

def multaAbusoDemandaEnTopeArt249
    (patrimonioNegativo : Bool) (patrimonio multaCentavos : CentavosUSD) (multaSBU : SBU) : Bool :=
  if patrimonioNegativo then decide (multaSBU.cantidad ≤ topeMultaAbusoSBUArt249.cantidad)
  else decide (multaCentavos.valor * 10000 ≤ patrimonio.valor * topeMultaAbusoPatrimonioBpsArt249.valor)

/-- Art. 249.1 Ley de Compañías: desplazamiento dinámico de carga probatoria salvo carga legal fija. -/
def desplazamientoCargaPruebaProcedeArt249_1
    (solicitadoEnDemandaOContestacion otraParteEnMejorPosicion cargaFijadaPorLey : Bool) : Bool :=
  solicitadoEnDemandaOContestacion && otraParteEnMejorPosicion && !cargaFijadaPorLey

/-- Art. 249.2 Ley de Compañías: acción de opresión de minoritarios prescribe en `1` año; multa
    por abuso hasta `5 %` (`500` bps) del patrimonio o `12` SBU si patrimonio negativo. -/
def prescripcionOpresionAniosArt249_2 : Anios := ⟨1⟩
def topeMultaOpresionBpsArt249_2 : PuntosBase := ⟨500⟩
def topeMultaOpresionSBUArt249_2 : SBU := ⟨12⟩

def accionOpresionMinoritariaEnPlazoArt249_2
    (esMinoritarioSinControl : Bool) (aniosDesdeResolucion : Anios) : Bool :=
  esMinoritarioSinControl &&
  decide (aniosDesdeResolucion.valor ≤ prescripcionOpresionAniosArt249_2.valor)

def multaOpresionEnTopeArt249_2
    (patrimonioNegativo : Bool) (patrimonio multaCentavos : CentavosUSD) (multaSBU : SBU) : Bool :=
  if patrimonioNegativo then decide (multaSBU.cantidad ≤ topeMultaOpresionSBUArt249_2.cantidad)
  else decide (multaCentavos.valor * 10000 ≤ patrimonio.valor * topeMultaOpresionBpsArt249_2.valor)

/-- Art. 249.3 Ley de Compañías: procurador común obligatorio si `≥ 2` accionistas de misma clase
    actúan sin pretensiones contrapuestas. -/
def minAccionistasProcuradorComunArt249_3 : Nat := 2

def requiereProcuradorComunArt249_3
    (numAccionistas : Nat) (mismaClase pretensionesContrapuestas : Bool) : Bool :=
  mismaClase && !pretensionesContrapuestas &&
  decide (numAccionistas ≥ minAccionistasProcuradorComunArt249_3)

/-- Art. 250 Ley de Compañías: intangibilidad de derechos adquiridos de buena fe por terceros en
    ejecución de la resolución impugnada. -/
def derechoTerceroBuenaFeProtegidoArt250 (adquiridoDeBuenaFeEnEjecucion : Bool) : Bool :=
  adquiridoDeBuenaFeEnEjecucion

/-- Art. 251 Ley de Compañías: determinación de estructura administrativa en el contrato social. -/
def fijaEstructuraAdministrativaEstatutoArt251 (constaEnContratoSocial : Bool) : Bool :=
  constaEnContratoSocial

/-- Art. 252 Ley de Compañías: prohibición registral de inscribir escritura sin determinación
    clara de representante legal (organismo actúa mediante presidente). -/
def inscripcionEscrituraAdminValidaArt252
    (determinaRepresentanteLegal esOrganismoSocial tienePresidente : Bool) : Bool :=
  determinaRepresentanteLegal && (!esOrganismoSocial || tienePresidente)

/-- Art. 253 Ley de Compañías: autorización de junta general necesaria para enajenar o hipotecar
    bienes sociales salvo objeto social principal o previsión estatutaria. -/
def enajenacionOHipotecaAutorizadaArt253
    (autorizacionJunta esObjetoPrincipalOEstatutario : Bool) : Bool :=
  autorizacionJunta || esObjetoPrincipalOEstatutario

/-- Art. 254 Ley de Compañías: nombramiento de administradores necesariamente temporal y revocable. -/
def nombramientoAdminSAValidoArt254 (esTemporal esRevocable : Bool) : Bool :=
  esTemporal && esRevocable

/-- Art. 255 Ley de Compañías: nulidad de estipulaciones que absuelvan o limiten responsabilidad
    de administradores y ausencia de obligación personal por negocios sociales. -/
def clausulaResponsabilidadAdminValidaArt255 (absuelveOLimitaResponsabilidad : Bool) : Bool :=
  !absuelveOLimitaResponsabilidad

/-- Art. 256 Ley de Compañías: responsabilidad solidaria limitada a los administradores en sus
    respectivos períodos de gestión. -/
def responsabilidadAdminPorPeriodoArt256
    (c : CausalResponsabilidadSolidariaAdminArt256) (ocurrioEnSuPeriodo : Bool) : Bool :=
  match c with
  | _ => ocurrioEnSuPeriodo

/-- Art. 257 Ley de Compañías: competencia supletoria de junta general para nombrar administradores,
    fijar número y exigir garantías cuando el contrato no lo haga. -/
def competenciaJuntaNombrarAdminsArt257 (fijadoPorContratoSocial : Bool) : Bool :=
  !fijadoPorContratoSocial

/-- Art. 258 Ley de Compañías: inhabilidad de banqueros, arrendatarios, constructores o
    suministradores y requisito de capacidad mercantil. -/
def administradorSAElegibleArt258
    (esBanqueroArrendatarioConstructorOSuministrador tieneCapacidadComercio : Bool) : Bool :=
  !esBanqueroArrendatarioConstructorOSuministrador && tieneCapacidadComercio

/-- Art. 259 Ley de Compañías: continuidad en funciones del administrador vencido mientras su
    sucesor tome posesión del cargo. -/
def adminContinuaEnFuncionesArt259 (plazoVencido sucesorTomoPosesion : Bool) : Bool :=
  !plazoVencido || !sucesorTomoPosesion

/-- Art. 260 Ley de Compañías: autorización para poder general o factores, exención de suplentes
    sin actuación y de administradores no participantes, y separación patrimonial laboral. -/
def actuacionYResponsabilidadAdminArt260
    (esPoderGeneral autorizacionOrganoElector participoEnAccionPerjudicial : Bool) : Bool :=
  (!esPoderGeneral || autorizacionOrganoElector) && !participoEnAccionPerjudicial

/-- Art. 261 Ley de Compañías: contratación con partes relacionadas (4to consanguinidad, 2do
    afinidad, `≥ 51 %` = `5100` bps en entidad) y aprobación por `≥ 75 %` (`7500` bps) de
    habilitados sin voto del interesado. -/
def maxGradoConsangRelacionadoArt261 : Nat := 4
def maxGradoAfinidadRelacionadoArt261 : Nat := 2
def umbralInteresRelevanteBpsArt261 : PuntosBase := ⟨5100⟩
def quorumAprobacionRelacionadaBpsArt261 : PuntosBase := ⟨7500⟩

def esParteRelacionadaIndirectaArt261
    (gradoConsang gradoAfinidad : Nat) (porcentajeParticipacionBps : PuntosBase) : Bool :=
  (gradoConsang ≥ 1 && gradoConsang ≤ maxGradoConsangRelacionadoArt261) ||
  (gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxGradoAfinidadRelacionadoArt261) ||
  decide (porcentajeParticipacionBps.valor ≥ umbralInteresRelevanteBpsArt261.valor)

def operacionParteRelacionadaValidaArt261
    (excepcionMercadoOLey : Bool) (votoFavorableHabilitadosBps : PuntosBase)
    (votoInteresadoComputado : Bool) : Bool :=
  excepcionMercadoOLey ||
  (!votoInteresadoComputado &&
   decide (votoFavorableHabilitadosBps.valor ≥ quorumAprobacionRelacionadaBpsArt261.valor))

/-- Art. 261.1 Ley de Compañías: en compañías que cotizan en bolsa, operación `≥ 10 %` (`1000` bps)
    de activos con partes vinculadas exige informe de perito independiente `≥ 15` días antes. -/
def umbralActivoVinculadaBolsaBpsArt261_1 : PuntosBase := ⟨1000⟩
def diasAnticipacionInformePeritoArt261_1 : Dias := ⟨15⟩

def transaccionBolsaParteVinculadaValidaArt261_1
    (porcentajeActivosBps : PuntosBase) (tieneInformePeritoIndep : Bool)
    (diasAnticipacionInforme : Dias) : Bool :=
  decide (porcentajeActivosBps.valor < umbralActivoVinculadaBolsaBpsArt261_1.valor) ||
  (tieneInformePeritoIndep &&
   decide (diasAnticipacionInforme.valor ≥ diasAnticipacionInformePeritoArt261_1.valor))

/-- Art. 261.2 Ley de Compañías: prescripción en `4` años de la acción rescisoria por nulidad
    relativa de enajenación o gravamen `≥ 10 %` en bolsa sin revisión independiente. -/
def prescripcionRescisionVinculadaBolsaAniosArt261_2 : Anios := ⟨4⟩

def accionRescisoriaBolsaEnPlazoArt261_2 (aniosDesdeAprobacion : Anios) : Bool :=
  decide (aniosDesdeAprobacion.valor ≤ prescripcionRescisionVinculadaBolsaAniosArt261_2.valor)

/-- Art. 261.3 Ley de Compañías: divulgación previa de condiciones de la transacción y reporte
    anual de hechos materiales asociados a conflicto de interés. -/
def transparenciaConflictoInteresCumplidaArt261_3
    (reveloAAutorizantes divulgoEnInformeAnual : Bool) : Bool :=
  reveloAAutorizantes && divulgoEnInformeAnual

/-- Art. 262 Ley de Compañías: regla de discrecionalidad empresarial (amparo de decisión con
    información suficiente y procedimiento adecuado, salvo mala fe, ilegalidad o conflicto). -/
def protegidoPorDiscrecionalidadArt262
    (infoSuficienteObjetiva procAdecuado malaFeOIlegalidadOConflicto : Bool) : Bool :=
  infoSuficienteObjetiva && procAdecuado && !malaFeOIlegalidadOConflicto

/-- Art. 262.1 Ley de Compañías: deber de lealtad y obligación de guardar secreto hasta por `1`
    año contado desde la desvinculación del administrador. -/
def duracionSecretoPostCeseAniosArt262_1 : Anios := ⟨1⟩

def obligacionSecretoVigenteArt262_1
    (aniosDesdeDesvinculacion : Anios) (permitidoORequeridoPorLey : Bool) : Bool :=
  !permitidoORequeridoPorLey &&
  decide (aniosDesdeDesvinculacion.valor ≤ duracionSecretoPostCeseAniosArt262_1.valor)

/-- Art. 262.2 Ley de Compañías: siete supuestos específicos prohibidos por conflicto de interés,
    salvo atenciones de mera cortesía. -/
def prohibicionConflictoInteresArt262_2
    (s : SupuestoConflictoProhibidoArt262_2) (esMeraCortesia : Bool) : Bool :=
  match s with
  | .obtenerVentajasTercerosNoCortesia => !esMeraCortesia
  | _ => true

/-- Art. 262.3 Ley de Compañías: deber de no competencia y dispensa expresa por `≥ 75 %` (`7500`
    bps) de accionistas concurrentes no interesados, excluidas oportunidades rechazadas. -/
def quorumDispensaNoCompetenciaBpsArt262_3 : PuntosBase := ⟨7500⟩

def dispensaNoCompetenciaValidaArt262_3
    (oportunidadRechazadaSinInteresado : Bool)
    (votoFavorableNoInteresadosBps : PuntosBase) (votoInteresadoComputado : Bool) : Bool :=
  oportunidadRechazadaSinInteresado ||
  (!votoInteresadoComputado &&
   decide (votoFavorableNoInteresadosBps.valor ≥ quorumDispensaNoCompetenciaBpsArt262_3.valor))

/-- Art. 262.4 Ley de Compañías: deber de no competencia de accionistas fundado en estatuto o
    acuerdo de accionistas salvo autorización de junta general. -/
def deberNoCompetenciaAccionistaAplicaArt262_4
    (enEstatuto enAcuerdoAccionistas autorizadoPorJunta : Bool) : Bool :=
  (enEstatuto || enAcuerdoAccionistas) && !autorizadoPorJunta

/-- Art. 262.5 Ley de Compañías: autorización previa de operación con conflicto de interés por
    `≥ 75 %` (`7500` bps) de accionistas habilitados sin voto del interesado. -/
def quorumAutorizacionConflictoBpsArt262_5 : PuntosBase := ⟨7500⟩

def autorizacionConflictoInteresValidaArt262_5
    (reveloEIncluyoEnOrdenDelDia : Bool) (votoFavorableHabilitadosBps : PuntosBase)
    (votoInteresadoComputado : Bool) : Bool :=
  reveloEIncluyoEnOrdenDelDia && !votoInteresadoComputado &&
  decide (votoFavorableHabilitadosBps.valor ≥ quorumAutorizacionConflictoBpsArt262_5.valor)

/-- Art. 262.6 Ley de Compañías: exención de responsabilidad del administrador con `≥ 75 %` (`7500`
    bps) de votos desinteresados (o directores independientes) y condiciones normales de mercado. -/
def quorumExencionConflictoBpsArt262_6 : PuntosBase := ⟨7500⟩

def adminExentoPorAutorizacionArt262_6
    (votoFavorableDesinteresadosBps : PuntosBase)
    (mayoriaDirectoresIndepEstatuto condicionesMercado : Bool) : Bool :=
  condicionesMercado &&
  (mayoriaDirectoresIndepEstatuto ||
   decide (votoFavorableDesinteresadosBps.valor ≥ quorumExencionConflictoBpsArt262_6.valor))

/-- Art. 262.7 Ley de Compañías: nulidad absoluta y responsabilidad por autorización obtenida con
    dolo, mala fe o información incompleta/falsa. -/
def autorizacionViciadaPorDoloArt262_7 (doloMalaFeOInfoFalsa : Bool) : Bool :=
  doloMalaFeOInfoFalsa

/-- Art. 262.8 Ley de Compañías: contratos intragrupo en grupo empresarial inscrito sin trámite
    previo bajo condiciones de giro ordinario, onerosidad, equilibrio financiero y liquidez. -/
def operacionGrupoEmpresarialValidaArt262_8
    (grupoInscrito giroOrdinario oneroso desequilibrioFinanciero riesgoLiquidezCorriente : Bool) : Bool :=
  grupoInscrito && giroOrdinario && oneroso && !desequilibrioFinanciero && !riesgoLiquidezCorriente

/-- Art. 263 Ley de Compañías: entrega-recepción de libros y respaldos (multa hasta `12` SBU si
    retardo supera `5` días desde notificación escrita). -/
def plazoEntregaRecepcionAdminDiasArt263 : Dias := ⟨5⟩
def topeMultaRetardoEntregaSBUArt263 : SBU := ⟨12⟩

def entregaRecepcionYMultaAdminArt263 (diasRetardo : Dias) (multaImpuestaSBU : SBU) : Bool :=
  if decide (diasRetardo.valor ≤ plazoEntregaRecepcionAdminDiasArt263.valor) then
    decide (multaImpuestaSBU.cantidad == 0)
  else
    decide (multaImpuestaSBU.cantidad ≤ topeMultaRetardoEntregaSBUArt263.cantidad)

/-- Art. 264 Ley de Compañías: exención de responsabilidad del administrador exento de culpa que
    hace constar su inconformidad dentro de `10` días y avisa de inmediato a los comisarios. -/
def plazoInconformidadAdminDiasArt264 : Dias := ⟨10⟩

def exentoPorInconformidadOportunaArt264
    (exentoDeCulpa : Bool) (diasHastaInconformidad : Dias) (avisoInmediatoComisarios : Bool) : Bool :=
  exentoDeCulpa && avisoInmediatoComisarios &&
  decide (diasHastaInconformidad.valor ≤ plazoInconformidadAdminDiasArt264.valor)

/-- Art. 265 Ley de Compañías: extinción de responsabilidad frente a la compañía salvo datos no
    verídicos, reserva expresa o acuerdos notoriamente ilegales. -/
def responsabilidadAdminExtinguidaArt265
    (c : CausalExtincionRespAdminArt265) (datosNoVeridicosOReserva acuerdoNotoriamenteIlegal : Bool) : Bool :=
  match c with
  | .aprobacionBalanceYAnexos => !datosNoVeridicosOReserva
  | .cumplimientoAcuerdosJunta => !acuerdoNotoriamenteIlegal
  | .aprobacionGestionRenunciaOTransaccion => true
  | .constanciaOposicionArt264 => true

/-- Art. 266 Ley de Compañías: administrador provisional nombrado vía Supercias ante falta de
    administrador sin suplencia estatutaria, limitado a concluir operaciones pendientes. -/
def adminProvisionalDesignacionYLimiteArt266
    (comunicoSupercias realizaNuevasOperaciones : Bool) : Bool :=
  comunicoSupercias && !realizaNuevasOperaciones

/-- Art. 267 Ley de Compañías: administradores conjuntos (`2` requieren unanimidad / sin oposición;
    `≥ 3` obran por mayoría de votos). -/
def umbralAdminsConjuntosTresArt267 : Nat := 3

def actoAdminsConjuntosAutorizadoArt267
    (numAdmins votosAFavor : Nat) (hayOposicionDeUno : Bool) : Bool :=
  if decide (numAdmins ≥ umbralAdminsConjuntosTresArt267) then votosAFavor * 2 > numAdmins
  else if numAdmins == 2 then !hayOposicionDeUno && decide (votosAFavor == 2)
  else numAdmins == 1 && votosAFavor == 1

/-- Art. 268 Ley de Compañías: eficacia frente a terceros de buena fe del acto conjunto ejecutado
    en contravención del Art. 267. -/
def actoConjuntoIrregularEficazTercerosArt268 (terceroBuenaFe : Bool) : Bool :=
  terceroBuenaFe

/-- Art. 269 Ley de Compañías: renuncia inscrita en RM (`15` días junta/órgano), prórroga de
    administrador único hasta `30` días, inscripción condicionada de reemplazo (`30` días) y
    multa de hasta `3` SBU por mes de retardo. -/
def plazoConocimientoRenunciaDiasArt269 : Dias := ⟨15⟩
def plazoProrrogaAdminUnicoSADiasArt269 : Dias := ⟨30⟩
def topeMultaRetardoReemplazoMensualSBUArt269 : SBU := ⟨3⟩

def renunciaYReemplazoAdminSAValidoArt269
    (esAdminUnico reemplazoInscrito : Bool)
    (diasSinJunta diasDesdeInscripcionRenuncia diasDesdeAcuerdoReemplazo : Dias)
    (multaMensualSBU : SBU) : Bool :=
  decide (diasSinJunta.valor ≤ plazoConocimientoRenunciaDiasArt269.valor) &&
  decide (multaMensualSBU.cantidad ≤ topeMultaRetardoReemplazoMensualSBUArt269.cantidad) &&
  (!esAdminUnico ||
   (reemplazoInscrito &&
    decide (diasDesdeInscripcionRenuncia.valor ≤ plazoProrrogaAdminUnicoSADiasArt269.valor) &&
    decide (diasDesdeAcuerdoReemplazo.valor ≤ plazoProrrogaAdminUnicoSADiasArt269.valor)))

/-- Art. 269.1 Ley de Compañías: facultad de cualquier accionista de solicitar convocatoria a
    Supercias cuando la sociedad anónima quede en acefalía. -/
def puedePedirConvocatoriaAcefaliaArt269_1 (enAcefalia esAccionista : Bool) : Bool :=
  enAcefalia && esAccionista

/-- Art. 270 Ley de Compañías: libre separabilidad de los administradores en cualquier tiempo por
    acuerdo de junta general. -/
def juntaPuedeSepararAdminEnCualquierTiempoArt270 (acordadoPorJunta : Bool) : Bool :=
  acordadoPorJunta

/-- Art. 271 Ley de Compañías: conformación de Directorio cuando la administración se confía
    conjuntamente a varias (`≥ 2`) personas. -/
def minIntegrantesDirectorioArt271 : Nat := 2

def constituyeDirectorioArt271 (numAdministradoresConjuntos : Nat) : Bool :=
  decide (numAdministradoresConjuntos ≥ minIntegrantesDirectorioArt271)

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque03 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-192", categoria := .regla_determinista, resumen := "Readquisición de propias acciones liberadas con utilidades/reservas libres y enajenación en máx. 5 años.", funcionesAsociadas := ["plazoMaxEnajenacionReadquiridasAniosArt192", "readquisicionAccionesValidaArt192"] }
  , { unidadId := "art-192-1", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-193", categoria := .regla_derrotable, resumen := "Prohibición de préstamos o anticipos sobre acciones propias salvo caso del Art. 297.", funcionesAsociadas := ["prestamoSobreAccionesPropiasPermitidoArt193"] }
  , { unidadId := "art-194", categoria := .regla_derrotable, resumen := "Ejercicio de derechos y percepción de dividendos por el propietario en prenda salvo pacto.", funcionesAsociadas := ["propietarioEjerceDerechosEnPrendaArt194"] }
  , { unidadId := "art-195", categoria := .regla_determinista, resumen := "Cómputo de dividendos en proporción a la parte pagada del capital suscrito.", funcionesAsociadas := ["dividendoProporcionalPagadoArt195"] }
  , { unidadId := "art-196", categoria := .regla_determinista, resumen := "Amortización de acciones con acuerdo previo de reducción y tope del 50 % del capital social.", funcionesAsociadas := ["limiteAmortizacionAccionesBpsArt196", "amortizacionAccionesSAValidaArt196"] }
  , { unidadId := "art-197", categoria := .regla_determinista, resumen := "Anulación y reposición de título extraviado tras 3 días de aviso y 15 días de espera.", funcionesAsociadas := ["diasPublicacionExtravioArt197", "esperaAnulacionExtravioDiasArt197", "anulacionTituloExtraviadoValidaArt197"] }
  , { unidadId := "art-199", categoria := .regla_derrotable, resumen := "Reducción de capital suscrito, aprobación Supercias, informe de solvencia y límite de patrimonio negativo.", funcionesAsociadas := ["reduccionCapitalSAValidaArt199"] }
  , { unidadId := "art-199-1", categoria := .regla_derrotable, resumen := "Requisito de pago íntegro del capital para disminuirlo salvo excepciones taxativas.", funcionesAsociadas := ["ExcepcionCapitalNoPagadoArt199_1", "reduccionCapitalPagadoRequeridoArt199_1"] }
  , { unidadId := "art-199-2", categoria := .regla_determinista, resumen := "Derecho de reparto proporcional en descapitalización y renuncia escrita irrestringible.", funcionesAsociadas := ["renunciaRepartoDescapitalizacionValidaArt199_2"] }
  , { unidadId := "art-199-3", categoria := .regla_determinista, resumen := "Aprobación de forma y cronograma de pago en devolución con cargo a caja o bancos.", funcionesAsociadas := ["devolucionCajaBancosValidaArt199_3"] }
  , { unidadId := "art-200", categoria := .definicion, resumen := "Criterio registral de socio en S.A. por inscripción en el Libro de Acciones y Accionistas.", funcionesAsociadas := ["esAccionistaReconocidoArt200"] }
  , { unidadId := "art-201", categoria := .regla_derrotable, resumen := "Responsabilidad solidaria e ilimitada de fundadores/promotores y repetición tras aprobación.", funcionesAsociadas := ["fundadorRepiteGastosConstitucionArt201"] }
  , { unidadId := "art-202", categoria := .regla_determinista, resumen := "Deber de entrega de documentos, especies y dinero de integración inicial a administradores.", funcionesAsociadas := ["entregaConstitucionAdministradoresArt202"] }
  , { unidadId := "art-203", categoria := .regla_determinista, resumen := "Ventajas a fundadores/promotores hasta 10 % de beneficios y hasta 1/3 de duración social.", funcionesAsociadas := ["topeBeneficiosFundadoresBpsArt203", "divisorDuracionMaxVentajasArt203", "ventajaFundadoresValidaArt203"] }
  , { unidadId := "art-204", categoria := .regla_determinista, resumen := "Imputación a la compañía de actos previos mediante ratificación expresa.", funcionesAsociadas := ["actoPrevioObligaCompaniaArt204"] }
  , { unidadId := "art-205", categoria := .regla_determinista, resumen := "Convocatoria obligatoria a junta constitutiva por promotores en máximo 6 meses.", funcionesAsociadas := ["plazoConvocatoriaPromotoresMesesArt205", "convocatoriaJuntaPromotoresOportunaArt205"] }
  , { unidadId := "art-206", categoria := .regla_determinista, resumen := "Acciones de cumplimiento o resolución contra suscriptor incumplido más daños y perjuicios.", funcionesAsociadas := ["AccionContraSuscriptorMorosoArt206", "remedioSuscriptorIncumplidoArt206"] }
  , { unidadId := "art-207", categoria := .definicion, resumen := "Catálogo de los ocho derechos fundamentales intangibles del accionista.", funcionesAsociadas := ["DerechoFundamentalAccionistaArt207", "derechoFundamentalVigenteArt207"] }
  , { unidadId := "art-208", categoria := .regla_determinista, resumen := "Reparto de utilidades proporcional al valor pagado sobre beneficio líquido y prohibición de interés.", funcionesAsociadas := ["repartoUtilidadesSAValidoArt208"] }
  , { unidadId := "art-209", categoria := .regla_determinista, resumen := "Nacimiento de crédito exigible de dividendos tras acuerdo de distribución en junta.", funcionesAsociadas := ["tieneCreditoExigibleDividendoArt209"] }
  , { unidadId := "art-210", categoria := .regla_determinista, resumen := "Voto proporcional, nulidad de restricción estatutaria y validez de acuerdos de accionistas.", funcionesAsociadas := ["restriccionVotoValidaArt210"] }
  , { unidadId := "art-211", categoria := .regla_derrotable, resumen := "Representación indivisible (1 representante) e incompatibilidad de administradores, comisarios y auditores.", funcionesAsociadas := ["maxRepresentantesPorAccionistaArt211", "representanteAccionistaHabilArt211"] }
  , { unidadId := "art-212", categoria := .regla_determinista, resumen := "Convocatoria subsidiaria ante Supercias por omisión de balance tras espera de 15 días.", funcionesAsociadas := ["esperaConvocatoriaBalanceDiasArt212", "puedeRecurrirASuperciasPorBalanceArt212"] }
  , { unidadId := "art-213", categoria := .regla_determinista, resumen := "Solicitud de convocatoria por minoría ≥ 10 % y recurso ante Superintendente tras 15 días.", funcionesAsociadas := ["umbralMinoriaConvocatoriaSABpsArt213", "esperaConvocatoriaMinoriaDiasArt213", "solicitudConvocatoriaMinoriaValidaArt213"] }
  , { unidadId := "art-214", categoria := .regla_determinista, resumen := "Denuncia escrita ante comisarios y obligación de mención en informe a junta general.", funcionesAsociadas := ["denunciaAnteComisariosValidaArt214"] }
  , { unidadId := "art-215", categoria := .regla_derrotable, resumen := "Impugnación de acuerdos sociales en 1 año o 5 años si contrarios al orden público.", funcionesAsociadas := ["plazoImpugnacionOrdinariaAniosArt215", "plazoImpugnacionOrdenPublicoAniosArt215", "impugnacionAcuerdoProcedenteArt215"] }
  , { unidadId := "art-215-1", categoria := .regla_derrotable, resumen := "Causales de improcedencia de impugnación por infracciones no determinantes ni esenciales.", funcionesAsociadas := ["CausalImprocedenciaImpugnacionArt215_1", "procedeImpugnacionPorVicioArt215_1"] }
  , { unidadId := "art-216", categoria := .regla_determinista, resumen := "Suspensión administrativa de decisiones ilegales o abusivas no ejecutadas por el Superintendente.", funcionesAsociadas := ["suspensionSuperciasProcedenteArt216"] }
  , { unidadId := "art-216-1", categoria := .regla_determinista, resumen := "Término de 10 días (o 5 días sin sesión) para solicitar suspensión administrativa.", funcionesAsociadas := ["terminoSolicitudSuspensionOrdinarioDiasArt216_1", "terminoSolicitudSuspensionNoInstaladaDiasArt216_1", "solicitudSuspensionEnTerminoArt216_1"] }
  , { unidadId := "art-216-2", categoria := .regla_determinista, resumen := "Admisibilidad en 3 días y término de 3 días para aclaración o archivo de petición.", funcionesAsociadas := ["terminoAdmisionSuperciasDiasArt216_2", "terminoAclaracionPeticionarioDiasArt216_2", "tramiteAdmisibilidadSuspensionArt216_2"] }
  , { unidadId := "art-216-3", categoria := .regla_determinista, resumen := "Notificación de admisión de solicitud de suspensión a la compañía en 5 días término.", funcionesAsociadas := ["terminoNotificacionCompaniaDiasArt216_3", "notificacionAdmisionEnTerminoArt216_3"] }
  , { unidadId := "art-216-4", categoria := .regla_determinista, resumen := "Término de 5 días adicionales para contestación de la compañía en trámite de suspensión.", funcionesAsociadas := ["terminoContestacionCompaniaDiasArt216_4", "contestacionCompaniaEnTerminoArt216_4"] }
  , { unidadId := "art-216-5", categoria := .regla_determinista, resumen := "Plazos procesales de conclusiones (10 días), descargos (3 días) y resolución final (10 días).", funcionesAsociadas := ["terminoConclusionesPrelimDiasArt216_5", "terminoComunDescargosDiasArt216_5", "terminoResolucionFinalDiasArt216_5", "plazosResolucionSuspensionCumplidosArt216_5"] }
  , { unidadId := "art-216-6", categoria := .regla_determinista, resumen := "Impugnación con efecto devolutivo en sede judicial sumaria dentro de 10 días término.", funcionesAsociadas := ["terminoImpugnacionJudicialDiasArt216_6", "impugnacionResolucionSuperciasValidaArt216_6"] }
  , { unidadId := "art-216-7", categoria := .regla_derrotable, resumen := "Acción judicial sumaria de nulidad de acuerdos y requisitos de medida cautelar suspensiva.", funcionesAsociadas := ["accionNulidadJudicialProcedenteArt216_7", "medidaCautelarSuspensionNulidadArt216_7"] }
  , { unidadId := "art-217", categoria := .regla_derrotable, resumen := "Prohibición de imponer aumento de aporte salvo previsión estatutaria o unanimidad total.", funcionesAsociadas := ["obligacionAumentarAporteValidaArt217"] }
  , { unidadId := "art-218", categoria := .regla_determinista, resumen := "Responsabilidad personal del suscriptor por pago íntegro pese a cesión de acciones.", funcionesAsociadas := ["responsablePagoIntegroAccionArt218"] }
  , { unidadId := "art-219", categoria := .regla_determinista, resumen := "Vías de cobro frente al accionista moroso y anulación con pérdida tras venta frustrada.", funcionesAsociadas := ["OpcionCobroMorosoArt219", "remedioMoraAccionistaValidoArt219"] }
  , { unidadId := "art-220", categoria := .regla_derrotable, resumen := "Responsabilidad por pagos ilegales (prescripción 5 años) salvo percepción de buena fe.", funcionesAsociadas := ["prescripcionReclamoPagosIndebidosAniosArt220", "accionReclamoPagoIndebidoProcedeArt220"] }
  , { unidadId := "art-221", categoria := .regla_determinista, resumen := "Intangibilidad de derechos de terceros, créditos y minorías frente a estatuto y junta.", funcionesAsociadas := ["clausulaEstatutariaIntangibilidadValidaArt221"] }
  , { unidadId := "art-221-innum-1", categoria := .regla_mixta, resumen := "Deber anual de accionista sociedad extranjera, suspensión de voto y exclusión tras 2 años.", funcionesAsociadas := ["aniosIncumplimientoExclusionSAArt221_1", "accionistaExtranjeraExcluibleSAArt221_1"] }
  , { unidadId := "art-222", categoria := .regla_determinista, resumen := "Emisión de partes beneficiarias: máximo 15 años y tope del 10 % de utilidades tras reserva.", funcionesAsociadas := ["maxDuracionPartesBeneficiariasAniosArt222", "maxParticipacionPartesBeneficiariasBpsArt222", "emisionParteBeneficiariaValidaArt222"] }
  , { unidadId := "art-223", categoria := .regla_determinista, resumen := "Contenido obligatorio en castellano de títulos de partes beneficiarias.", funcionesAsociadas := ["tituloParteBeneficiariaCompletoArt223"] }
  , { unidadId := "art-224", categoria := .no_operativa, resumen := "Remisión normativa pura al Art. 197 para extravío o destrucción de parte beneficiaria.", funcionesAsociadas := [] }
  , { unidadId := "art-225", categoria := .regla_determinista, resumen := "Terminación de partes beneficiarias por disolución subsistiendo cobro de devengados previos.", funcionesAsociadas := ["cobroParteBeneficiariaProcedeArt225"] }
  , { unidadId := "art-226", categoria := .regla_determinista, resumen := "Exclusión de derechos de accionista para titulares de partes beneficiarias.", funcionesAsociadas := ["tieneDerechosAccionistaPorParteBenefArt226"] }
  , { unidadId := "art-227", categoria := .regla_determinista, resumen := "Impugnación por 2/3 de tenedores de partes beneficiarias en 30 días depositando títulos.", funcionesAsociadas := ["numeradorQuorumImpugnacionPBArt227", "denominadorQuorumImpugnacionPBArt227", "plazoImpugnacionPBDiasArt227", "impugnacionParteBeneficiariaValidaArt227"] }
  , { unidadId := "art-228", categoria := .regla_determinista, resumen := "Determinación de utilidades de partes beneficiarias según declaraciones de impuesto a la renta.", funcionesAsociadas := ["baseCalculoParteBeneficiariaValidaArt228"] }
  , { unidadId := "art-229", categoria := .regla_determinista, resumen := "Exclusión de utilidades de partes beneficiarias en cálculo de indemnizaciones laborales.", funcionesAsociadas := ["incluyePBEnIndemnizacionLaboralArt229"] }
  , { unidadId := "art-230", categoria := .regla_determinista, resumen := "Carácter supremo y obligatorio de resoluciones de junta pese a nulidad de medios probatorios.", funcionesAsociadas := ["resolucionJuntaSAObligatoriaArt230"] }
  , { unidadId := "art-231", categoria := .regla_determinista, resumen := "Competencias de junta general S.A. y presunción de activo esencial superior al 25 %.", funcionesAsociadas := ["umbralActivoEsencialBpsArt231", "requiereAprobacionJuntaPorActivoEsencialArt231"] }
  , { unidadId := "art-232", categoria := .no_operativa, resumen := "Remisión normativa pura a los Arts. 156 y 157 para junta en constitución sucesiva.", funcionesAsociadas := [] }
  , { unidadId := "art-233", categoria := .regla_derrotable, resumen := "Sesiones físicas/telemáticas, verificación de voto y grabación obligatoria salvo junta universal.", funcionesAsociadas := ["sesionJuntaSAValidaArt233"] }
  , { unidadId := "art-234", categoria := .regla_determinista, resumen := "Junta general ordinaria anual dentro de 3 meses del cierre del ejercicio económico.", funcionesAsociadas := ["plazoJuntaOrdinariaMesesArt234", "juntaOrdinariaEnPlazoArt234"] }
  , { unidadId := "art-235", categoria := .regla_determinista, resumen := "Inclusión de hasta 5 puntos por minoría ≥ 5 % en 72 horas, traslado 24 horas y espera 5 días.", funcionesAsociadas := ["umbralInclusionOrdenDiaBpsArt235", "plazoSolicitudInclusionHorasArt235", "maxPuntosAdicionalesJuntaArt235", "plazoTrasladoInclusionHorasArt235", "esperaInstalacionDiasArt235", "solicitudInclusionOrdenDiaValidaArt235"] }
  , { unidadId := "art-236", categoria := .regla_derrotable, resumen := "Convocatoria con 5 días (21 días en bolsa), plazo de 5 meses en bolsa y regla unipersonal.", funcionesAsociadas := ["anticipacionConvocatoriaSADiasArt236", "anticipacionConvocatoriaBolsaDiasArt236", "plazoInfoArt20BolsaMesesArt236", "convocatoriaJuntaSAValidaArt236", "infoArt20BolsaEnPlazoArt236"] }
  , { unidadId := "art-238-1", categoria := .regla_determinista, resumen := "Acuerdos directos sin sesión formal en máximo 5 días con conformidad total e informe en 5 días.", funcionesAsociadas := ["maxDiasRespuestaSinSesionArt238_1", "maxDiasInformeSinSesionArt238_1", "acuerdoSinSesionFormalValidoArt238_1"] }
  , { unidadId := "art-239", categoria := .regla_determinista, resumen := "Formación previa de lista de asistentes por secretario con firmas de presidente y secretario.", funcionesAsociadas := ["listaAsistentesValidaArt239"] }
  , { unidadId := "art-241", categoria := .regla_derrotable, resumen := "Mayoría de capital pagado concurrente y suma de votos en blanco/abstenciones a la mayoría.", funcionesAsociadas := ["decisionJuntaSAAprobadaArt241"] }
  , { unidadId := "art-242", categoria := .regla_determinista, resumen := "Convocatoria individual a comisarios y validez de reunión pese a su inasistencia.", funcionesAsociadas := ["reunionValidaPeseInasistenciaComisarioArt242"] }
  , { unidadId := "art-243", categoria := .regla_derrotable, resumen := "Prohibición de votar a administradores/fiscalizadores en cuentas/responsabilidad/conflicto.", funcionesAsociadas := ["resolucionSinVotoProhibidoValidaArt243"] }
  , { unidadId := "art-244", categoria := .regla_derrotable, resumen := "Presidencia y secretaría estatutaria o ad-hoc de la junta general.", funcionesAsociadas := ["mesaDirectivaJuntaSAValidaArt244"] }
  , { unidadId := "art-245", categoria := .regla_derrotable, resumen := "Obligatoriedad de resoluciones de junta para ausentes salvo derecho de oposición.", funcionesAsociadas := ["resolucionObligaAusenteArt245"] }
  , { unidadId := "art-246", categoria := .regla_determinista, resumen := "Actas, expediente completo y término máximo de 15 días para extensión y firma.", funcionesAsociadas := ["plazoMaxFirmaActaDiasArt246", "actaJuntaSACompletaArt246"] }
  , { unidadId := "art-247", categoria := .regla_determinista, resumen := "Causales taxativas de nulidad de las resoluciones de junta general S.A.", funcionesAsociadas := ["CausalNulidadJuntaArt247", "resolucionJuntaSANulaArt247"] }
  , { unidadId := "art-248", categoria := .regla_derrotable, resumen := "Derecho de información (3 días antes), umbral 50 % y diferimiento hasta 3 días.", funcionesAsociadas := ["diasAnticipacionInfoPreviaArt248", "maxDiasDiferimientoJuntaArt248", "umbralNoNegativaInfoBpsArt248", "solicitudInfoPreviaOportunaArt248", "procedeDiferimientoPorInfoArt248"] }
  , { unidadId := "art-249", categoria := .regla_derrotable, resumen := "Apelación judicial (30 días), repetición derivada (1 mes) y multa por abuso (5 % / 12 SBU).", funcionesAsociadas := ["terminoApelacionJuntaDiasArt249", "plazoRepeticionDerivadaMesesArt249", "topeMultaAbusoPatrimonioBpsArt249", "topeMultaAbusoSBUArt249", "apelacionAccionistaAdmisibleArt249", "repeticionDerivadaHabilitadaArt249", "multaAbusoDemandaEnTopeArt249"] }
  , { unidadId := "art-249-1", categoria := .regla_derrotable, resumen := "Carga dinámica de la prueba en procesos societarios y administrativos salvo carga legal fija.", funcionesAsociadas := ["desplazamientoCargaPruebaProcedeArt249_1"] }
  , { unidadId := "art-249-2", categoria := .regla_determinista, resumen := "Acción de opresión de minoritarios (prescripción 1 año) y multa por abuso (5 % / 12 SBU).", funcionesAsociadas := ["prescripcionOpresionAniosArt249_2", "topeMultaOpresionBpsArt249_2", "topeMultaOpresionSBUArt249_2", "accionOpresionMinoritariaEnPlazoArt249_2", "multaOpresionEnTopeArt249_2"] }
  , { unidadId := "art-249-3", categoria := .regla_determinista, resumen := "Designación de procurador común para 2 o más accionistas de igual clase y pretensión.", funcionesAsociadas := ["minAccionistasProcuradorComunArt249_3", "requiereProcuradorComunArt249_3"] }
  , { unidadId := "art-250", categoria := .regla_determinista, resumen := "Recursos legales y salvaguarda de derechos adquiridos de buena fe por terceros.", funcionesAsociadas := ["derechoTerceroBuenaFeProtegidoArt250"] }
  , { unidadId := "art-251", categoria := .regla_determinista, resumen := "Fijación estatutaria obligatoria de la estructura administrativa de la compañía.", funcionesAsociadas := ["fijaEstructuraAdministrativaEstatutoArt251"] }
  , { unidadId := "art-252", categoria := .regla_determinista, resumen := "Requisito registral de determinación de representante legal o presidente de organismo.", funcionesAsociadas := ["inscripcionEscrituraAdminValidaArt252"] }
  , { unidadId := "art-253", categoria := .regla_derrotable, resumen := "Extensión de representación al giro social y autorización de junta para enajenar o hipotecar.", funcionesAsociadas := ["enajenacionOHipotecaAutorizadaArt253"] }
  , { unidadId := "art-254", categoria := .regla_determinista, resumen := "Temporalidad y revocabilidad esenciales en nombramiento de administradores y agentes.", funcionesAsociadas := ["nombramientoAdminSAValidoArt254"] }
  , { unidadId := "art-255", categoria := .regla_determinista, resumen := "Libre designación/remoción y nulidad de cláusulas eximentes o limitativas de responsabilidad.", funcionesAsociadas := ["clausulaResponsabilidadAdminValidaArt255"] }
  , { unidadId := "art-256", categoria := .regla_determinista, resumen := "Responsabilidad solidaria de administradores limitada a sus respectivos períodos.", funcionesAsociadas := ["CausalResponsabilidadSolidariaAdminArt256", "responsabilidadAdminPorPeriodoArt256"] }
  , { unidadId := "art-257", categoria := .regla_derrotable, resumen := "Competencia supletoria de junta general para nombrar administradores, número y garantías.", funcionesAsociadas := ["competenciaJuntaNombrarAdminsArt257"] }
  , { unidadId := "art-258", categoria := .regla_determinista, resumen := "Inhabilidades de banqueros, arrendatarios, constructores o suministradores e incapacidad mercantil.", funcionesAsociadas := ["administradorSAElegibleArt258"] }
  , { unidadId := "art-259", categoria := .regla_determinista, resumen := "Continuidad automática en funciones del administrador vencido hasta posesión del sucesor.", funcionesAsociadas := ["adminContinuaEnFuncionesArt259"] }
  , { unidadId := "art-260", categoria := .regla_derrotable, resumen := "Apoderados/factores, prohibición de delegar, exención de suplentes y separación patrimonial.", funcionesAsociadas := ["actuacionYResponsabilidadAdminArt260"] }
  , { unidadId := "art-261", categoria := .regla_mixta, resumen := "Partes relacionadas (4to/2do, ≥51 %) y aprobación al 75 % de accionistas habilitados sin voto interesado.", funcionesAsociadas := ["maxGradoConsangRelacionadoArt261", "maxGradoAfinidadRelacionadoArt261", "umbralInteresRelevanteBpsArt261", "quorumAprobacionRelacionadaBpsArt261", "esParteRelacionadaIndirectaArt261", "operacionParteRelacionadaValidaArt261"] }
  , { unidadId := "art-261-1", categoria := .regla_determinista, resumen := "Revisión por perito independiente (15 días antes) en operaciones ≥ 10 % de activos en bolsa.", funcionesAsociadas := ["umbralActivoVinculadaBolsaBpsArt261_1", "diasAnticipacionInformePeritoArt261_1", "transaccionBolsaParteVinculadaValidaArt261_1"] }
  , { unidadId := "art-261-2", categoria := .regla_determinista, resumen := "Nulidad relativa en bolsa y prescripción de 4 años para acción rescisoria.", funcionesAsociadas := ["prescripcionRescisionVinculadaBolsaAniosArt261_2", "accionRescisoriaBolsaEnPlazoArt261_2"] }
  , { unidadId := "art-261-3", categoria := .regla_determinista, resumen := "Deber de transparencia previa y divulgación anual de conflictos de interés.", funcionesAsociadas := ["transparenciaConflictoInteresCumplidaArt261_3"] }
  , { unidadId := "art-262", categoria := .regla_derrotable, resumen := "Regla de discrecionalidad empresarial en decisiones estratégicas informadas y de buena fe.", funcionesAsociadas := ["protegidoPorDiscrecionalidadArt262"] }
  , { unidadId := "art-262-1", categoria := .regla_determinista, resumen := "Deber de lealtad del administrador y reserva de secreto hasta por 1 año tras su desvinculación.", funcionesAsociadas := ["duracionSecretoPostCeseAniosArt262_1", "obligacionSecretoVigenteArt262_1"] }
  , { unidadId := "art-262-2", categoria := .regla_determinista, resumen := "Conductas prohibidas por conflicto de interés del administrador salvo mera cortesía.", funcionesAsociadas := ["SupuestoConflictoProhibidoArt262_2", "prohibicionConflictoInteresArt262_2"] }
  , { unidadId := "art-262-3", categoria := .regla_derrotable, resumen := "Deber de no competencia y dispensa por junta con 75 % de accionistas no interesados.", funcionesAsociadas := ["quorumDispensaNoCompetenciaBpsArt262_3", "dispensaNoCompetenciaValidaArt262_3"] }
  , { unidadId := "art-262-4", categoria := .regla_determinista, resumen := "Deber de no competencia de accionistas por estatuto o acuerdo de accionistas.", funcionesAsociadas := ["deberNoCompetenciaAccionistaAplicaArt262_4"] }
  , { unidadId := "art-262-5", categoria := .regla_determinista, resumen := "Procedimiento de revelación y autorización de conflicto de interés con voto del 75 % habilitado.", funcionesAsociadas := ["quorumAutorizacionConflictoBpsArt262_5", "autorizacionConflictoInteresValidaArt262_5"] }
  , { unidadId := "art-262-6", categoria := .regla_derrotable, resumen := "Exención de responsabilidad por autorización del 75 % desinteresado en condiciones de mercado.", funcionesAsociadas := ["quorumExencionConflictoBpsArt262_6", "adminExentoPorAutorizacionArt262_6"] }
  , { unidadId := "art-262-7", categoria := .regla_determinista, resumen := "Nulidad absoluta y responsabilidad por autorización obtenida con dolo, mala fe o falsedad.", funcionesAsociadas := ["autorizacionViciadaPorDoloArt262_7"] }
  , { unidadId := "art-262-8", categoria := .regla_determinista, resumen := "Exención procedimental en operaciones intragrupo onerosas y sin desequilibrio ni iliquidez.", funcionesAsociadas := ["operacionGrupoEmpresarialValidaArt262_8"] }
  , { unidadId := "art-263", categoria := .regla_determinista, resumen := "Obligaciones especiales, entrega-recepción en 5 días (multa hasta 12 SBU) y reporte febrero.", funcionesAsociadas := ["plazoEntregaRecepcionAdminDiasArt263", "topeMultaRetardoEntregaSBUArt263", "entregaRecepcionYMultaAdminArt263"] }
  , { unidadId := "art-264", categoria := .regla_determinista, resumen := "Exención de responsabilidad por constancia de inconformidad en 10 días y aviso a comisarios.", funcionesAsociadas := ["plazoInconformidadAdminDiasArt264", "exentoPorInconformidadOportunaArt264"] }
  , { unidadId := "art-265", categoria := .regla_derrotable, resumen := "Causales de extinción de responsabilidad frente a la compañía y excepciones por ilegalidad/falsedad.", funcionesAsociadas := ["CausalExtincionRespAdminArt265", "responsabilidadAdminExtinguidaArt265"] }
  , { unidadId := "art-266", categoria := .regla_determinista, resumen := "Administrador provisional en falta de titular y prohibición de nuevas operaciones.", funcionesAsociadas := ["adminProvisionalDesignacionYLimiteArt266"] }
  , { unidadId := "art-267", categoria := .regla_derrotable, resumen := "Oposición impeditiva entre 2 administradores conjuntos y regla de mayoría desde 3.", funcionesAsociadas := ["umbralAdminsConjuntosTresArt267", "actoAdminsConjuntosAutorizadoArt267"] }
  , { unidadId := "art-268", categoria := .regla_determinista, resumen := "Eficacia frente a terceros de buena fe de actos conjuntos irregulares.", funcionesAsociadas := ["actoConjuntoIrregularEficazTercerosArt268"] }
  , { unidadId := "art-269", categoria := .regla_mixta, resumen := "Renuncia (15 días), prórroga/reemplazo de administrador único (30 días) y multa hasta 3 SBU/mes.", funcionesAsociadas := ["plazoConocimientoRenunciaDiasArt269", "plazoProrrogaAdminUnicoSADiasArt269", "topeMultaRetardoReemplazoMensualSBUArt269", "renunciaYReemplazoAdminSAValidoArt269"] }
  , { unidadId := "art-269-1", categoria := .regla_determinista, resumen := "Solicitud de convocatoria a junta ante Supercias por cualquier accionista en acefalía.", funcionesAsociadas := ["puedePedirConvocatoriaAcefaliaArt269_1"] }
  , { unidadId := "art-270", categoria := .regla_determinista, resumen := "Separabilidad de administradores en cualquier tiempo por acuerdo de junta general.", funcionesAsociadas := ["juntaPuedeSepararAdminEnCualquierTiempoArt270"] }
  , { unidadId := "art-271", categoria := .definicion, resumen := "Constitución del Directorio por administración conjunta de 2 o más personas y régimen aplicable.", funcionesAsociadas := ["minIntegrantesDirectorioArt271", "constituyeDirectorioArt271"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_lc_b3_dividendo_nulo_si_capital_cero_art195 :
    ∀ (d p : Nat), dividendoProporcionalPagadoArt195 d 0 p = 0 := by
  intro d p
  rfl

theorem thm_lc_b3_reduccion_improcedente_si_patrimonio_negativo_art199 :
    ∀ (r a i : Bool) (pat red : CentavosUSD),
      pat.valor < red.valor →
      reduccionCapitalSAValidaArt199 r a i pat red = false := by
  intro r a i pat red h
  unfold reduccionCapitalSAValidaArt199
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  omega

theorem thm_lc_b3_suspension_improcedente_si_ya_ejecutada_art216 :
    ∀ (c : Bool), suspensionSuperciasProcedenteArt216 c true = false := by
  intro c
  unfold suspensionSuperciasProcedenteArt216
  simp

theorem thm_lc_b3_partes_beneficiarias_no_exceden_15_anios_art222 :
    ∀ (a : Anios) (bps : PuntosBase) (res : Bool),
      a.valor > 15 →
      emisionParteBeneficiariaValidaArt222 a bps res = false := by
  intro a bps res h
  unfold emisionParteBeneficiariaValidaArt222 maxDuracionPartesBeneficiariasAniosArt222
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
  left; right
  omega

theorem thm_lc_b3_voto_interesado_invalida_operacion_relacionada_art261 :
    ∀ (bps : PuntosBase),
      operacionParteRelacionadaValidaArt261 false bps true = false := by
  intro bps
  rfl

theorem thm_lc_b3_mala_fe_desactiva_discrecionalidad_art262 :
    ∀ (info proc : Bool),
      protegidoPorDiscrecionalidadArt262 info proc true = false := by
  intro info proc
  unfold protegidoPorDiscrecionalidadArt262
  simp

theorem thm_lc_b3_entrega_en_plazo_sin_multa_art263 :
    ∀ (d : Dias) (m : SBU),
      d.valor ≤ 5 →
      m.cantidad > 0 →
      entregaRecepcionYMultaAdminArt263 d m = false := by
  intro d m hd hm
  unfold entregaRecepcionYMultaAdminArt263 plazoEntregaRecepcionAdminDiasArt263
  have hle : decide (d.valor ≤ 5) = true := by
    simp [hd]
  rw [hle]
  simp only [↓reduceIte, decide_eq_false_iff_not, beq_iff_eq]
  omega

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    readquisicionAccionesValidaArt192 true true true true true ⟨4⟩ = true ∧
    readquisicionAccionesValidaArt192 true true true true true ⟨5⟩ = true ∧
    readquisicionAccionesValidaArt192 true true true true true ⟨6⟩ = false ∧
    prestamoSobreAccionesPropiasPermitidoArt193 true = true ∧
    prestamoSobreAccionesPropiasPermitidoArt193 false = false ∧
    propietarioEjerceDerechosEnPrendaArt194 false = true ∧
    dividendoProporcionalPagadoArt195 1000 100 25 = 250 ∧
    amortizacionAccionesSAValidaArt196 true ⟨10000⟩ ⟨4999⟩ = true ∧
    amortizacionAccionesSAValidaArt196 true ⟨10000⟩ ⟨5000⟩ = true ∧
    amortizacionAccionesSAValidaArt196 true ⟨10000⟩ ⟨5001⟩ = false ∧
    anulacionTituloExtraviadoValidaArt197 ⟨2⟩ ⟨15⟩ = false ∧
    anulacionTituloExtraviadoValidaArt197 ⟨3⟩ ⟨15⟩ = true ∧
    anulacionTituloExtraviadoValidaArt197 ⟨4⟩ ⟨15⟩ = true ∧
    anulacionTituloExtraviadoValidaArt197 ⟨3⟩ ⟨14⟩ = false ∧
    anulacionTituloExtraviadoValidaArt197 ⟨3⟩ ⟨16⟩ = true ∧
    reduccionCapitalSAValidaArt199 true true true ⟨100⟩ ⟨100⟩ = true ∧
    reduccionCapitalSAValidaArt199 true true true ⟨99⟩ ⟨100⟩ = false ∧
    reduccionCapitalPagadoRequeridoArt199_1 false (some .amortizacionAcciones) = true ∧
    renunciaRepartoDescapitalizacionValidaArt199_2 true false = true ∧
    devolucionCajaBancosValidaArt199_3 true true = true ∧
    esAccionistaReconocidoArt200 true = true ∧
    fundadorRepiteGastosConstitucionArt201 true = true ∧
    entregaConstitucionAdministradoresArt202 true true = true := by
  decide

example :
    ventajaFundadoresValidaArt203 ⟨999⟩ 10 30 false = true ∧
    ventajaFundadoresValidaArt203 ⟨1000⟩ 10 30 false = true ∧
    ventajaFundadoresValidaArt203 ⟨1001⟩ 10 30 false = false ∧
    ventajaFundadoresValidaArt203 ⟨1000⟩ 10 29 false = false ∧
    ventajaFundadoresValidaArt203 ⟨1000⟩ 10 31 false = true ∧
    ventajaFundadoresValidaArt203 ⟨1000⟩ 5 20 false = true ∧
    actoPrevioObligaCompaniaArt204 true = true ∧
    convocatoriaJuntaPromotoresOportunaArt205 ⟨5⟩ = true ∧
    convocatoriaJuntaPromotoresOportunaArt205 ⟨6⟩ = true ∧
    convocatoriaJuntaPromotoresOportunaArt205 ⟨7⟩ = false ∧
    remedioSuscriptorIncumplidoArt206 .exigirCumplimientoJudicial true = true ∧
    derechoFundamentalVigenteArt207 .intervenirYVotarEnJuntas false = true ∧
    repartoUtilidadesSAValidoArt208 true true false = true ∧
    tieneCreditoExigibleDividendoArt209 true = true ∧
    restriccionVotoValidaArt210 false true = true ∧
    representanteAccionistaHabilArt211 1 false false = true ∧
    representanteAccionistaHabilArt211 2 false false = false ∧
    puedeRecurrirASuperciasPorBalanceArt212 true ⟨14⟩ = false ∧
    puedeRecurrirASuperciasPorBalanceArt212 true ⟨15⟩ = true ∧
    puedeRecurrirASuperciasPorBalanceArt212 true ⟨16⟩ = true ∧
    solicitudConvocatoriaMinoriaValidaArt213 ⟨10000⟩ ⟨999⟩ ⟨15⟩ false = false ∧
    solicitudConvocatoriaMinoriaValidaArt213 ⟨10000⟩ ⟨1000⟩ ⟨14⟩ false = false ∧
    solicitudConvocatoriaMinoriaValidaArt213 ⟨10000⟩ ⟨1000⟩ ⟨15⟩ false = true ∧
    solicitudConvocatoriaMinoriaValidaArt213 ⟨10000⟩ ⟨1001⟩ ⟨16⟩ false = true ∧
    denunciaAnteComisariosValidaArt214 true true = true := by
  decide

example :
    impugnacionAcuerdoProcedenteArt215 false ⟨1⟩ false true = true ∧
    impugnacionAcuerdoProcedenteArt215 false ⟨2⟩ false true = false ∧
    impugnacionAcuerdoProcedenteArt215 true ⟨4⟩ false true = true ∧
    impugnacionAcuerdoProcedenteArt215 true ⟨5⟩ false true = true ∧
    impugnacionAcuerdoProcedenteArt215 true ⟨6⟩ false true = false ∧
    procedeImpugnacionPorVicioArt215_1 .vicioMeramenteProcedimental true = true ∧
    suspensionSuperciasProcedenteArt216 true false = true ∧
    solicitudSuspensionEnTerminoArt216_1 false ⟨9⟩ true = true ∧
    solicitudSuspensionEnTerminoArt216_1 false ⟨10⟩ true = true ∧
    solicitudSuspensionEnTerminoArt216_1 false ⟨11⟩ true = false ∧
    solicitudSuspensionEnTerminoArt216_1 true ⟨4⟩ true = true ∧
    solicitudSuspensionEnTerminoArt216_1 true ⟨5⟩ true = true ∧
    solicitudSuspensionEnTerminoArt216_1 true ⟨6⟩ true = false ∧
    tramiteAdmisibilidadSuspensionArt216_2 ⟨2⟩ ⟨3⟩ true = true ∧
    tramiteAdmisibilidadSuspensionArt216_2 ⟨3⟩ ⟨3⟩ true = true ∧
    tramiteAdmisibilidadSuspensionArt216_2 ⟨4⟩ ⟨3⟩ true = false ∧
    tramiteAdmisibilidadSuspensionArt216_2 ⟨3⟩ ⟨2⟩ true = true ∧
    tramiteAdmisibilidadSuspensionArt216_2 ⟨3⟩ ⟨4⟩ true = false ∧
    notificacionAdmisionEnTerminoArt216_3 true ⟨4⟩ = true ∧
    notificacionAdmisionEnTerminoArt216_3 true ⟨5⟩ = true ∧
    notificacionAdmisionEnTerminoArt216_3 true ⟨6⟩ = false ∧
    contestacionCompaniaEnTerminoArt216_4 ⟨4⟩ = true ∧
    contestacionCompaniaEnTerminoArt216_4 ⟨5⟩ = true ∧
    contestacionCompaniaEnTerminoArt216_4 ⟨6⟩ = false := by
  decide

example :
    plazosResolucionSuspensionCumplidosArt216_5 ⟨9⟩ ⟨3⟩ ⟨10⟩ = true ∧
    plazosResolucionSuspensionCumplidosArt216_5 ⟨10⟩ ⟨3⟩ ⟨10⟩ = true ∧
    plazosResolucionSuspensionCumplidosArt216_5 ⟨11⟩ ⟨3⟩ ⟨10⟩ = false ∧
    plazosResolucionSuspensionCumplidosArt216_5 ⟨10⟩ ⟨2⟩ ⟨10⟩ = true ∧
    plazosResolucionSuspensionCumplidosArt216_5 ⟨10⟩ ⟨4⟩ ⟨10⟩ = false ∧
    plazosResolucionSuspensionCumplidosArt216_5 ⟨10⟩ ⟨3⟩ ⟨9⟩ = true ∧
    plazosResolucionSuspensionCumplidosArt216_5 ⟨10⟩ ⟨3⟩ ⟨11⟩ = false ∧
    impugnacionResolucionSuperciasValidaArt216_6 ⟨9⟩ false = true ∧
    impugnacionResolucionSuperciasValidaArt216_6 ⟨10⟩ false = true ∧
    impugnacionResolucionSuperciasValidaArt216_6 ⟨11⟩ false = false ∧
    accionNulidadJudicialProcedenteArt216_7 false false true = true ∧
    medidaCautelarSuspensionNulidadArt216_7 false true false false = true ∧
    obligacionAumentarAporteValidaArt217 false true = true ∧
    responsablePagoIntegroAccionArt218 true = true ∧
    remedioMoraAccionistaValidoArt219 .rescisionYAnulacionTrasVentaFrustrada true = true ∧
    accionReclamoPagoIndebidoProcedeArt220 false ⟨4⟩ = true ∧
    accionReclamoPagoIndebidoProcedeArt220 false ⟨5⟩ = true ∧
    accionReclamoPagoIndebidoProcedeArt220 false ⟨6⟩ = false ∧
    clausulaEstatutariaIntangibilidadValidaArt221 false false = true ∧
    accionistaExtranjeraExcluibleSAArt221_1 false ⟨1⟩ = false ∧
    accionistaExtranjeraExcluibleSAArt221_1 false ⟨2⟩ = true ∧
    accionistaExtranjeraExcluibleSAArt221_1 false ⟨3⟩ = true := by
  decide

example :
    emisionParteBeneficiariaValidaArt222 ⟨14⟩ ⟨1000⟩ true = true ∧
    emisionParteBeneficiariaValidaArt222 ⟨15⟩ ⟨1000⟩ true = true ∧
    emisionParteBeneficiariaValidaArt222 ⟨16⟩ ⟨1000⟩ true = false ∧
    emisionParteBeneficiariaValidaArt222 ⟨15⟩ ⟨999⟩ true = true ∧
    emisionParteBeneficiariaValidaArt222 ⟨15⟩ ⟨1001⟩ true = false ∧
    tituloParteBeneficiariaCompletoArt223 true true true = true ∧
    cobroParteBeneficiariaProcedeArt225 true true = true ∧
    tieneDerechosAccionistaPorParteBenefArt226 false = false ∧
    impugnacionParteBeneficiariaValidaArt227 3 1 true ⟨30⟩ = false ∧
    impugnacionParteBeneficiariaValidaArt227 3 2 true ⟨30⟩ = true ∧
    impugnacionParteBeneficiariaValidaArt227 4 2 true ⟨30⟩ = false ∧
    impugnacionParteBeneficiariaValidaArt227 3 2 true ⟨29⟩ = true ∧
    impugnacionParteBeneficiariaValidaArt227 3 2 true ⟨31⟩ = false ∧
    baseCalculoParteBeneficiariaValidaArt228 true = true ∧
    incluyePBEnIndemnizacionLaboralArt229 true = false ∧
    resolucionJuntaSAObligatoriaArt230 true = true ∧
    requiereAprobacionJuntaPorActivoEsencialArt231 ⟨10000⟩ ⟨2500⟩ = false ∧
    requiereAprobacionJuntaPorActivoEsencialArt231 ⟨10000⟩ ⟨2501⟩ = true ∧
    sesionJuntaSAValidaArt233 true true true false false = true ∧
    juntaOrdinariaEnPlazoArt234 ⟨2⟩ = true ∧
    juntaOrdinariaEnPlazoArt234 ⟨3⟩ = true ∧
    juntaOrdinariaEnPlazoArt234 ⟨4⟩ = false := by
  decide

example :
    solicitudInclusionOrdenDiaValidaArt235 ⟨10000⟩ ⟨499⟩ ⟨72⟩ 5 ⟨24⟩ ⟨5⟩ = false ∧
    solicitudInclusionOrdenDiaValidaArt235 ⟨10000⟩ ⟨500⟩ ⟨72⟩ 5 ⟨24⟩ ⟨5⟩ = true ∧
    solicitudInclusionOrdenDiaValidaArt235 ⟨10000⟩ ⟨501⟩ ⟨71⟩ 1 ⟨23⟩ ⟨6⟩ = true ∧
    solicitudInclusionOrdenDiaValidaArt235 ⟨10000⟩ ⟨500⟩ ⟨73⟩ 5 ⟨24⟩ ⟨5⟩ = false ∧
    solicitudInclusionOrdenDiaValidaArt235 ⟨10000⟩ ⟨500⟩ ⟨72⟩ 0 ⟨24⟩ ⟨5⟩ = false ∧
    solicitudInclusionOrdenDiaValidaArt235 ⟨10000⟩ ⟨500⟩ ⟨72⟩ 6 ⟨24⟩ ⟨5⟩ = false ∧
    solicitudInclusionOrdenDiaValidaArt235 ⟨10000⟩ ⟨500⟩ ⟨72⟩ 5 ⟨25⟩ ⟨5⟩ = false ∧
    solicitudInclusionOrdenDiaValidaArt235 ⟨10000⟩ ⟨500⟩ ⟨72⟩ 5 ⟨24⟩ ⟨4⟩ = false ∧
    convocatoriaJuntaSAValidaArt236 false false ⟨4⟩ = false ∧
    convocatoriaJuntaSAValidaArt236 false false ⟨5⟩ = true ∧
    convocatoriaJuntaSAValidaArt236 false false ⟨6⟩ = true ∧
    convocatoriaJuntaSAValidaArt236 true false ⟨20⟩ = false ∧
    convocatoriaJuntaSAValidaArt236 true false ⟨21⟩ = true ∧
    convocatoriaJuntaSAValidaArt236 true false ⟨22⟩ = true ∧
    infoArt20BolsaEnPlazoArt236 ⟨0⟩ = false ∧
    infoArt20BolsaEnPlazoArt236 ⟨1⟩ = true ∧
    infoArt20BolsaEnPlazoArt236 ⟨4⟩ = true ∧
    infoArt20BolsaEnPlazoArt236 ⟨5⟩ = true ∧
    infoArt20BolsaEnPlazoArt236 ⟨6⟩ = false ∧
    acuerdoSinSesionFormalValidoArt238_1 ⟨4⟩ ⟨5⟩ true true = true ∧
    acuerdoSinSesionFormalValidoArt238_1 ⟨5⟩ ⟨5⟩ true true = true ∧
    acuerdoSinSesionFormalValidoArt238_1 ⟨6⟩ ⟨5⟩ true true = false ∧
    acuerdoSinSesionFormalValidoArt238_1 ⟨5⟩ ⟨4⟩ true true = true ∧
    acuerdoSinSesionFormalValidoArt238_1 ⟨5⟩ ⟨6⟩ true true = false := by
  decide

example :
    listaAsistentesValidaArt239 true true = true ∧
    decisionJuntaSAAprobadaArt241 4 3 1 = true ∧
    decisionJuntaSAAprobadaArt241 4 4 2 = false ∧
    reunionValidaPeseInasistenciaComisarioArt242 true = true ∧
    resolucionSinVotoProhibidoValidaArt243 false false = true ∧
    mesaDirectivaJuntaSAValidaArt244 true true = true ∧
    resolucionObligaAusenteArt245 false = true ∧
    actaJuntaSACompletaArt246 true true ⟨14⟩ = true ∧
    actaJuntaSACompletaArt246 true true ⟨15⟩ = true ∧
    actaJuntaSACompletaArt246 true true ⟨16⟩ = false ∧
    resolucionJuntaSANulaArt247 .faltaQuorumLegalOEstatutario = true ∧
    solicitudInfoPreviaOportunaArt248 ⟨2⟩ = false ∧
    solicitudInfoPreviaOportunaArt248 ⟨3⟩ = true ∧
    solicitudInfoPreviaOportunaArt248 ⟨4⟩ = true ∧
    procedeDiferimientoPorInfoArt248 false false ⟨10000⟩ ⟨4999⟩ ⟨3⟩ = false ∧
    procedeDiferimientoPorInfoArt248 false false ⟨10000⟩ ⟨5000⟩ ⟨0⟩ = false ∧
    procedeDiferimientoPorInfoArt248 false false ⟨10000⟩ ⟨5000⟩ ⟨1⟩ = true ∧
    procedeDiferimientoPorInfoArt248 false false ⟨10000⟩ ⟨5000⟩ ⟨2⟩ = true ∧
    procedeDiferimientoPorInfoArt248 false false ⟨10000⟩ ⟨5001⟩ ⟨3⟩ = true ∧
    procedeDiferimientoPorInfoArt248 false false ⟨10000⟩ ⟨5000⟩ ⟨4⟩ = false ∧
    apelacionAccionistaAdmisibleArt249 ⟨29⟩ true false = true ∧
    apelacionAccionistaAdmisibleArt249 ⟨30⟩ true false = true ∧
    apelacionAccionistaAdmisibleArt249 ⟨31⟩ true false = false ∧
    repeticionDerivadaHabilitadaArt249 ⟨1⟩ = true ∧
    multaAbusoDemandaEnTopeArt249 false ⟨10000⟩ ⟨500⟩ ⟨0⟩ = true ∧
    multaAbusoDemandaEnTopeArt249 false ⟨10000⟩ ⟨501⟩ ⟨0⟩ = false ∧
    multaAbusoDemandaEnTopeArt249 true ⟨0⟩ ⟨0⟩ ⟨11⟩ = true ∧
    multaAbusoDemandaEnTopeArt249 true ⟨0⟩ ⟨0⟩ ⟨12⟩ = true ∧
    multaAbusoDemandaEnTopeArt249 true ⟨0⟩ ⟨0⟩ ⟨13⟩ = false := by
  decide

example :
    desplazamientoCargaPruebaProcedeArt249_1 true true false = true ∧
    accionOpresionMinoritariaEnPlazoArt249_2 true ⟨1⟩ = true ∧
    accionOpresionMinoritariaEnPlazoArt249_2 true ⟨2⟩ = false ∧
    multaOpresionEnTopeArt249_2 false ⟨10000⟩ ⟨499⟩ ⟨0⟩ = true ∧
    multaOpresionEnTopeArt249_2 false ⟨10000⟩ ⟨500⟩ ⟨0⟩ = true ∧
    multaOpresionEnTopeArt249_2 false ⟨10000⟩ ⟨501⟩ ⟨0⟩ = false ∧
    multaOpresionEnTopeArt249_2 true ⟨0⟩ ⟨0⟩ ⟨11⟩ = true ∧
    multaOpresionEnTopeArt249_2 true ⟨0⟩ ⟨0⟩ ⟨12⟩ = true ∧
    multaOpresionEnTopeArt249_2 true ⟨0⟩ ⟨0⟩ ⟨13⟩ = false ∧
    requiereProcuradorComunArt249_3 1 true false = false ∧
    requiereProcuradorComunArt249_3 2 true false = true ∧
    requiereProcuradorComunArt249_3 3 true false = true ∧
    derechoTerceroBuenaFeProtegidoArt250 true = true ∧
    fijaEstructuraAdministrativaEstatutoArt251 true = true ∧
    inscripcionEscrituraAdminValidaArt252 true true true = true ∧
    enajenacionOHipotecaAutorizadaArt253 true false = true ∧
    nombramientoAdminSAValidoArt254 true true = true ∧
    clausulaResponsabilidadAdminValidaArt255 false = true ∧
    responsabilidadAdminPorPeriodoArt256 .existenciaYExactitudLibros true = true ∧
    competenciaJuntaNombrarAdminsArt257 false = true ∧
    administradorSAElegibleArt258 false true = true ∧
    adminContinuaEnFuncionesArt259 true false = true ∧
    actuacionYResponsabilidadAdminArt260 true true false = true := by
  decide

example :
    esParteRelacionadaIndirectaArt261 0 0 ⟨5099⟩ = false ∧
    esParteRelacionadaIndirectaArt261 1 0 ⟨0⟩ = true ∧
    esParteRelacionadaIndirectaArt261 4 0 ⟨0⟩ = true ∧
    esParteRelacionadaIndirectaArt261 5 0 ⟨0⟩ = false ∧
    esParteRelacionadaIndirectaArt261 0 1 ⟨0⟩ = true ∧
    esParteRelacionadaIndirectaArt261 0 2 ⟨0⟩ = true ∧
    esParteRelacionadaIndirectaArt261 0 3 ⟨0⟩ = false ∧
    esParteRelacionadaIndirectaArt261 0 0 ⟨5100⟩ = true ∧
    esParteRelacionadaIndirectaArt261 0 0 ⟨5101⟩ = true ∧
    operacionParteRelacionadaValidaArt261 false ⟨7499⟩ false = false ∧
    operacionParteRelacionadaValidaArt261 false ⟨7500⟩ false = true ∧
    operacionParteRelacionadaValidaArt261 false ⟨7501⟩ false = true ∧
    transaccionBolsaParteVinculadaValidaArt261_1 ⟨999⟩ false ⟨0⟩ = true ∧
    transaccionBolsaParteVinculadaValidaArt261_1 ⟨1000⟩ true ⟨14⟩ = false ∧
    transaccionBolsaParteVinculadaValidaArt261_1 ⟨1000⟩ true ⟨15⟩ = true ∧
    transaccionBolsaParteVinculadaValidaArt261_1 ⟨1001⟩ true ⟨16⟩ = true ∧
    accionRescisoriaBolsaEnPlazoArt261_2 ⟨3⟩ = true ∧
    accionRescisoriaBolsaEnPlazoArt261_2 ⟨4⟩ = true ∧
    accionRescisoriaBolsaEnPlazoArt261_2 ⟨5⟩ = false ∧
    transparenciaConflictoInteresCumplidaArt261_3 true true = true ∧
    protegidoPorDiscrecionalidadArt262 true true false = true ∧
    obligacionSecretoVigenteArt262_1 ⟨1⟩ false = true ∧
    obligacionSecretoVigenteArt262_1 ⟨2⟩ false = false ∧
    prohibicionConflictoInteresArt262_2 .obtenerVentajasTercerosNoCortesia false = true := by
  decide

example :
    dispensaNoCompetenciaValidaArt262_3 false ⟨7499⟩ false = false ∧
    dispensaNoCompetenciaValidaArt262_3 false ⟨7500⟩ false = true ∧
    dispensaNoCompetenciaValidaArt262_3 false ⟨7501⟩ false = true ∧
    deberNoCompetenciaAccionistaAplicaArt262_4 true false false = true ∧
    autorizacionConflictoInteresValidaArt262_5 true ⟨7499⟩ false = false ∧
    autorizacionConflictoInteresValidaArt262_5 true ⟨7500⟩ false = true ∧
    autorizacionConflictoInteresValidaArt262_5 true ⟨7501⟩ false = true ∧
    adminExentoPorAutorizacionArt262_6 ⟨7499⟩ false true = false ∧
    adminExentoPorAutorizacionArt262_6 ⟨7500⟩ false true = true ∧
    adminExentoPorAutorizacionArt262_6 ⟨7501⟩ false true = true ∧
    autorizacionViciadaPorDoloArt262_7 true = true ∧
    operacionGrupoEmpresarialValidaArt262_8 true true true false false = true ∧
    entregaRecepcionYMultaAdminArt263 ⟨4⟩ ⟨0⟩ = true ∧
    entregaRecepcionYMultaAdminArt263 ⟨5⟩ ⟨0⟩ = true ∧
    entregaRecepcionYMultaAdminArt263 ⟨6⟩ ⟨11⟩ = true ∧
    entregaRecepcionYMultaAdminArt263 ⟨6⟩ ⟨12⟩ = true ∧
    entregaRecepcionYMultaAdminArt263 ⟨6⟩ ⟨13⟩ = false ∧
    exentoPorInconformidadOportunaArt264 true ⟨9⟩ true = true ∧
    exentoPorInconformidadOportunaArt264 true ⟨10⟩ true = true ∧
    exentoPorInconformidadOportunaArt264 true ⟨11⟩ true = false ∧
    responsabilidadAdminExtinguidaArt265 .aprobacionBalanceYAnexos false false = true ∧
    adminProvisionalDesignacionYLimiteArt266 true false = true ∧
    actoAdminsConjuntosAutorizadoArt267 1 1 false = true ∧
    actoAdminsConjuntosAutorizadoArt267 1 2 false = false ∧
    actoAdminsConjuntosAutorizadoArt267 2 2 false = true ∧
    actoAdminsConjuntosAutorizadoArt267 2 2 true = false ∧
    actoAdminsConjuntosAutorizadoArt267 2 1 false = false ∧
    actoAdminsConjuntosAutorizadoArt267 2 3 false = false ∧
    actoAdminsConjuntosAutorizadoArt267 3 2 false = true ∧
    actoAdminsConjuntosAutorizadoArt267 3 1 false = false ∧
    actoConjuntoIrregularEficazTercerosArt268 true = true ∧
    renunciaYReemplazoAdminSAValidoArt269 true true ⟨14⟩ ⟨29⟩ ⟨30⟩ ⟨2⟩ = true ∧
    renunciaYReemplazoAdminSAValidoArt269 true true ⟨15⟩ ⟨30⟩ ⟨30⟩ ⟨3⟩ = true ∧
    renunciaYReemplazoAdminSAValidoArt269 true true ⟨16⟩ ⟨30⟩ ⟨30⟩ ⟨3⟩ = false ∧
    renunciaYReemplazoAdminSAValidoArt269 true true ⟨15⟩ ⟨31⟩ ⟨30⟩ ⟨3⟩ = false ∧
    renunciaYReemplazoAdminSAValidoArt269 true true ⟨15⟩ ⟨30⟩ ⟨31⟩ ⟨3⟩ = false ∧
    renunciaYReemplazoAdminSAValidoArt269 true true ⟨15⟩ ⟨30⟩ ⟨30⟩ ⟨4⟩ = false ∧
    puedePedirConvocatoriaAcefaliaArt269_1 true true = true ∧
    juntaPuedeSepararAdminEnCualquierTiempoArt270 true = true ∧
    constituyeDirectorioArt271 1 = false ∧
    constituyeDirectorioArt271 2 = true ∧
    constituyeDirectorioArt271 3 = true := by
  decide

end LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque03
