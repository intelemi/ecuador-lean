import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque02

Formalización granular integral de las 105 unidades del Bloque02 de la
**Ley de Compañías** (`ley-de-companias`, Arts. 103–191, excluyendo el núcleo
artesanal `art-143`, `art-147`, `art-150`, `art-152`):
- Compañía de responsabilidad limitada: aportes en numerario/especie, prohibición de
  suscripción pública, participaciones, obligaciones adicionales, fondo de reserva (5 %
  hasta 20 %), reducción y amortización (máx. 50 %), cesión y exclusión, derechos y
  obligaciones de socios, junta general (quórum >50 %), gerentes/administradores,
  reporte de socias extranjeras (conservación 7 años), renuncia/remoción (2/3, 15/30 días),
  prescripción (3 meses), comisión de vigilancia (>10 socios, 3 miembros), escritura y
  cláusulas de separación/arbitraje (100 %) (Arts. 103–142; `art-140` derogado)
- Compañía anónima: denominación, capacidad y prohibición al portador, constitución
  simultánea/sucesiva/electrónica, juntas constitutivas (8–15 días, 1/4, 30 días),
  capital autorizado y aportes en especie (100 %, prescripción 5 años), capital insoluto
  (máx. 24 meses), certificados provisionales (máx. 2 años), acciones ordinarias y
  preferidas (tope 50 %), expedición de títulos (60/180 días), suscripción preferente
  (30/15 días), aumentos de capital y compensación, transferencia, inscripción (3 días
  hábiles, multa 2 %), sucesión/partición y pactos de accionistas (Arts. 144–191;
  `art-183` derogado).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-companias"
def codigoPadre : String := "LeyCompanias"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-108-1", "art-108-2"
  , "art-108-3", "art-108-4", "art-109", "art-110", "art-111", "art-112", "art-113", "art-113-1"
  , "art-114", "art-115", "art-116", "art-117", "art-118", "art-119", "art-120", "art-121"
  , "art-122", "art-123", "art-124", "art-125", "art-126", "art-127", "art-128", "art-129"
  , "art-130", "art-131", "art-132", "art-133", "art-134", "art-135", "art-136", "art-137"
  , "art-137-1", "art-137-2", "art-138", "art-139", "art-140", "art-141", "art-142", "art-144"
  , "art-145", "art-146", "art-146-1", "art-146-2", "art-148", "art-149", "art-151", "art-153"
  , "art-154", "art-155", "art-156", "art-157", "art-158", "art-159", "art-160", "art-161"
  , "art-162", "art-163", "art-164", "art-165", "art-166", "art-167", "art-168", "art-169"
  , "art-170", "art-170-1", "art-170-2", "art-170-3", "art-170-4", "art-171", "art-172", "art-173"
  , "art-174", "art-175", "art-176", "art-177", "art-178", "art-179", "art-180", "art-181"
  , "art-181-1", "art-181-2", "art-181-3", "art-182", "art-183", "art-183-1", "art-183-2", "art-183-3"
  , "art-184", "art-185", "art-186", "art-187", "art-188", "art-189", "art-190", "art-190-1"
  , "art-191"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive TipoObligacionAdicionalArt108 where
  | aportacionSuplementariaDinero
  | prestacionAccesoriaDarBienesNoDinero
  | prestacionAccesoriaHacerServicioProfesionalSocio
  | prestacionAccesoriaNoHacer
  deriving DecidableEq, Repr, BEq

inductive CausalReduccionCapitalSRLArt111 where
  | exclusionSocioConDevolucion
  | absorcionPerdidasConCargoCapital
  | amortizacionParticipaciones
  | condonacionCapitalSuscritoNoPagado
  | eliminacionExcedenteInnecesario
  deriving DecidableEq, Repr, BEq

inductive DerechoSocioSRLArt114 where
  | intervenirYVotarEnAsambleas
  | percibirBeneficiosProrrata
  | limitarResponsabilidadAlAporte
  | noDevolverGananciasBuenaFe
  | noSerObligadoAAumentarAporte
  | preferenciaAdquisicionParticipaciones
  | solicitarRevocacionAdminsCausaGrave
  | impugnarAcuerdosSociales
  | pedirConvocatoriaDecimaParte
  | accionReintegroPatrimonioSocial
  deriving DecidableEq, Repr, BEq

inductive CausalResponsabilidadAdminSRLArt128 where
  | doloOAbusoFacultades
  | negligenciaGraveOIncumplimiento
  | lesionDirectaAcreedoresOSocios
  | dividendosFicticiosOInventariosFraudulentos
  deriving DecidableEq, Repr, BEq

inductive FormaConstitucionSAArt148 where
  | simultaneaEnUnSoloActo
  | sucesivaSuscripcionPublica
  | simplificadaViaElectronica
  deriving DecidableEq, Repr, BEq

inductive RolConstituyenteSAArt149 where
  | fundador
  | promotor
  deriving DecidableEq, Repr, BEq

inductive ClaseAccionArt170 where
  | ordinaria
  | preferida
  deriving DecidableEq, Repr, BEq

inductive AsuntoJuntaPreferidasArt170_3 where
  | asuntoOrdinario
  | cambioObjetoSocial
  | disolucionVoluntariaAnticipada
  | procesoAbreviadoDisolucion
  deriving DecidableEq, Repr, BEq

inductive ModalidadAumentoCapitalArt182 where
  | emisionNuevasAcciones
  | elevacionValorEmitidas
  deriving DecidableEq, Repr, BEq

inductive FuenteElevacionValorArt184 where
  | nuevasAportacionesNumerarioOEspecie
  | capitalizacionUtilidades
  | capitalizacionReservas
  | compensacionCreditos
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 103 Ley de Compañías: declaración juramentada de depósito bancario en aportes
    en numerario y verificación posterior por la Superintendencia vía balance inicial. -/
def declaracionDepositoNumerarioValidaArt103
    (esNumerario declaraBajoJuramento presentaBalanceInicial : Bool) : Bool :=
  !esNumerario || (declaraBajoJuramento && presentaBalanceInicial)

/-- Art. 104 Ley de Compañías: aportación en especie en SRL requiere constancia del bien,
    valor, transferencia de dominio y avalúo incorporado; solidaridad por el valor asignado. -/
def aportacionEspecieSRLValidaArt104
    (constaBienYValor constaTransferenciaDominio avaluoIncorporado : Bool) : Bool :=
  constaBienYValor && constaTransferenciaDominio && avaluoIncorporado

def responsabilidadSolidariaAvaluoEspecieArt104 (esSocioAportanteOEvaluador : Bool) : Bool :=
  esSocioAportanteOEvaluador

/-- Art. 105 Ley de Compañías: prohibición de constituir o aumentar capital de SRL mediante
    suscripción pública. -/
def integracionCapitalSRLPermitidaArt105 (medianteSuscripcionPublica : Bool) : Bool :=
  !medianteSuscripcionPublica

/-- Art. 106 Ley de Compañías: participaciones iguales, acumulativas e indivisibles; prohibición
    de interés fijo; certificado de aportación con carácter no negociable y número. -/
def certificadoAportacionSRLValidoArt106
    (igualesYIndivisibles admiteInteresFijo constaNoNegociableYNumero : Bool) : Bool :=
  igualesYIndivisibles && !admiteInteresFijo && constaNoNegociableYNumero

/-- Art. 107 Ley de Compañías: participación transmisible por herencia; pluralidad de herederos
    representada por un designado común; partes sociales indivisibles. -/
def minHerederosRepresentacionComunArt107 : Nat := 2

def representacionHerederosSRLValidaArt107
    (numHerederos : Nat) (designaronRepresentanteComun : Bool) : Bool :=
  numHerederos ≥ 1 && (decide (numHerederos < minHerederosRepresentacionComunArt107) || designaronRepresentanteComun)

/-- Art. 108 Ley de Compañías: obligaciones adicionales solo proceden en el caso y proporción
    previstos en el contrato social. -/
def obligacionAdicionalAdmitidaArt108
    (tipo : TipoObligacionAdicionalArt108) (establecidaEnContratoSocial fijaProporcion : Bool) : Bool :=
  match tipo with
  | _ => establecidaEnContratoSocial && fijaProporcion

/-- Art. 108.1 Ley de Compañías: delimitación objetiva y subjetiva de prestaciones accesorias y
    aportaciones suplementarias (solo socios frente a la compañía, nunca la compañía ni terceros). -/
def obligacionAdicionalValidaArt108_1
    (tipo : TipoObligacionAdicionalArt108)
    (esDinero esServicioProfesionalSocio contraidaPorSocioFrenteACompania : Bool) : Bool :=
  contraidaPorSocioFrenteACompania &&
  match tipo with
  | .aportacionSuplementariaDinero => esDinero
  | .prestacionAccesoriaDarBienesNoDinero => !esDinero
  | .prestacionAccesoriaHacerServicioProfesionalSocio => esServicioProfesionalSocio
  | .prestacionAccesoriaNoHacer => true

/-- Art. 108.2 Ley de Compañías: inclusión de obligación adicional requiere contrato inscrito
    y consentimiento unánime salvo quórum distinto fijado previamente en el estatuto. -/
def inclusionObligacionAdicionalValidaArt108_2
    (instrumentadaEInscrita unanimidadSocios estatutoFijaQuorumDiferente cumpleQuorumEstatutario : Bool) : Bool :=
  instrumentadaEInscrita &&
  (unanimidadSocios || (estatutoFijaQuorumDiferente && cumpleQuorumEstatutario))

/-- Art. 108.3 Ley de Compañías: responsabilidad incrementada por obligaciones adicionales de dar;
    modificación o extinción exige unanimidad salvo quórum estatutario y razón marginal. -/
def responsabilidadConObligacionAdicionalArt108_3
    (tipo : TipoObligacionAdicionalArt108) (aporteCapital montoObligacion : CentavosUSD) : CentavosUSD :=
  match tipo with
  | .aportacionSuplementariaDinero => ⟨aporteCapital.valor + montoObligacion.valor⟩
  | .prestacionAccesoriaDarBienesNoDinero => ⟨aporteCapital.valor + montoObligacion.valor⟩
  | .prestacionAccesoriaHacerServicioProfesionalSocio => aporteCapital
  | .prestacionAccesoriaNoHacer => aporteCapital

def reformaObligacionAdicionalValidaArt108_3
    (unanimidadCapital estatutoFijaQuorum cumpleQuorumEstatuto razonAlMargen : Bool) : Bool :=
  razonAlMargen && (unanimidadCapital || (estatutoFijaQuorum && cumpleQuorumEstatuto))

/-- Art. 108.4 Ley de Compañías: cesión en SRL con régimen de obligaciones adicionales exige
    aceptación inexcusable del cesionario. -/
def cesionConObligacionAdicionalValidaArt108_4
    (tieneRegimenObligAdicionales cesionarioAceptaInexcusablemente : Bool) : Bool :=
  !tieneRegimenObligAdicionales || cesionarioAceptaInexcusablemente

/-- Art. 109 Ley de Compañías: fondo de reserva SRL hasta alcanzar >= `20 %` (`2000` bps) del
    capital social mediante segregación anual del `5 %` (`500` bps) de utilidades líquidas. -/
def metaFondoReservaSRLBpsArt109 : PuntosBase := ⟨2000⟩
def tasaAnualReservaSRLBpsArt109 : PuntosBase := ⟨500⟩

def cumpleReservaLegalSRLArt109
    (capitalSocial fondoActual utilidadesLiquidas aporteAnual : CentavosUSD) : Bool :=
  if fondoActual.valor * 10000 ≥ capitalSocial.valor * metaFondoReservaSRLBpsArt109.valor then true
  else decide (aporteAnual.valor * 10000 ≥ utilidadesLiquidas.valor * tasaAnualReservaSRLBpsArt109.valor)

/-- Art. 110 Ley de Compañías: derecho de preferencia de socios en aumento de capital en proporción
    a aportes, salvo estipulación contraria en contrato social. -/
def tieneDerechoPreferenciaSRLArt110 (esSocioActual contratoSocialExcluye : Bool) : Bool :=
  esSocioActual && !contratoSocialExcluye

/-- Art. 111 Ley de Compañías: cinco causales taxativas de reducción de capital en SRL. -/
def reduccionCapitalSRLPermitidaArt111
    (causal : CausalReduccionCapitalSRLArt111) (previaLiquidacionAporte : Bool) : Bool :=
  match causal with
  | .exclusionSocioConDevolucion => previaLiquidacionAporte
  | .absorcionPerdidasConCargoCapital => true
  | .amortizacionParticipaciones => true
  | .condonacionCapitalSuscritoNoPagado => true
  | .eliminacionExcedenteInnecesario => true

/-- Art. 112 Ley de Compañías: amortización de participaciones con cargo al capital no podrá
    exceder del `50 %` (`5000` bps) del capital social y exige acuerdo previo de reducción. -/
def limiteAmortizacionParticipacionesBpsArt112 : PuntosBase := ⟨5000⟩

def amortizacionParticipacionesValidaArt112
    (acuerdoPrevioReduccion : Bool) (capitalSocial montoAmortizado : CentavosUSD) : Bool :=
  acuerdoPrevioReduccion &&
  capitalSocial.valor > 0 &&
  decide (montoAmortizado.valor * 10000 ≤ capitalSocial.valor * limiteAmortizacionParticipacionesBpsArt112.valor)

/-- Art. 113 Ley de Compañías: cesión libre entre socios; cesión a terceros o prenda exige
    consentimiento unánime del capital social, documento privado e inscripción en Libro. -/
def cesionOPrendaParticipacionesValidaArt113
    (esPrenda entreSocios consentimientoUnanimeCapital documentoPrivado inscritaEnLibro : Bool) : Bool :=
  inscritaEnLibro &&
  if esPrenda then consentimientoUnanimeCapital
  else documentoPrivado && (entreSocios || consentimientoUnanimeCapital)

/-- Art. 113.1 Ley de Compañías: exclusión del socio no administrador ausente que requerido
    no vuelve ni justifica su ausencia. -/
def procedeExclusionPorAusenciaArt113_1
    (esAdministrador ausente requeridoNoVuelve justificaAusencia : Bool) : Bool :=
  !esAdministrador && ausente && requeridoNoVuelve && !justificaAusencia

/-- Art. 114 Ley de Compañías: derechos fundamentales del socio SRL y umbral de `10 %`
    (`1000` bps) del capital social para solicitar convocatoria a junta general. -/
def umbralConvocatoriaMinoriaSRLBpsArt114 : PuntosBase := ⟨1000⟩

def puedeSolicitarJuntaSRLArt114 (capitalTotal capitalSolicitante : CentavosUSD) : Bool :=
  capitalTotal.valor > 0 &&
  decide (capitalSolicitante.valor * 10000 ≥ capitalTotal.valor * umbralConvocatoriaMinoriaSRLBpsArt114.valor)

def derechoSocioSRLIntangibleArt114 (d : DerechoSocioSRLArt114) (juntaAproboCuentas : Bool) : Bool :=
  match d with
  | .accionReintegroPatrimonioSocial => !juntaAproboCuentas
  | _ => true

/-- Art. 115 Ley de Compañías: prohibición de pactar trabajo/servicio como prestación accesoria,
    no injerencia en administración y exclusión de socia extranjera omisa por >= `2` años. -/
def aniosIncumplimientoExclusionExtranjeraArt115 : Anios := ⟨2⟩

def obligacionesSocioSRLCumplidasArt115
    (sinInjerenciaAdmin pactaTrabajoComoPrestacionAccesoria : Bool) : Bool :=
  sinInjerenciaAdmin && !pactaTrabajoComoPrestacionAccesoria

def sociaExtranjeraExcluibleSRLArt115
    (presentoDocsAntesJunta : Bool) (aniosIncumplimientoConsecutivos : Anios) : Bool :=
  !presentoDocsAntesJunta &&
  decide (aniosIncumplimientoConsecutivos.valor ≥ aniosIncumplimientoExclusionExtranjeraArt115.valor)

/-- Art. 116 Ley de Compañías: quórum de junta general SRL en primera convocatoria superior a
    la mitad (`> 5000` bps) del capital social; en segunda con los socios presentes. -/
def quorumPrimeraConvocatoriaSRLBpsArt116 : PuntosBase := ⟨5000⟩

def quorumJuntaSRLArt116
    (esPrimeraConvocatoria : Bool) (capitalTotal capitalPresente : CentavosUSD)
    (numSociosPresentes : Nat) (advirtioSegundaEnConvocatoria : Bool) : Bool :=
  if esPrimeraConvocatoria then
    capitalTotal.valor > 0 &&
    decide (capitalPresente.valor * 10000 > capitalTotal.valor * quorumPrimeraConvocatoriaSRLBpsArt116.valor)
  else
    advirtioSegundaEnConvocatoria && numSociosPresentes > 0

/-- Art. 117 Ley de Compañías: resoluciones por mayoría absoluta de presentes; votos en blanco
    y abstenciones se suman a la mayoría. -/
def resolucionJuntaSRLAprobadaArt117
    (votosAFavor votosEnContra votosBlancoOAbstencion : Nat) : Bool :=
  let total := votosAFavor + votosEnContra + votosBlancoOAbstencion
  total > 0 && votosAFavor > votosEnContra && (votosAFavor + votosBlancoOAbstencion) * 2 > total

/-- Art. 118 Ley de Compañías: exclusión de socio (apelación en `1` año, reducción de capital
    en `90` días tras inscripción de sentencia/laudo) y acción de minoría (`≥ 20 %` = `2000` bps). -/
def plazoApelacionExclusionAniosArt118 : Anios := ⟨1⟩
def plazoReduccionCapitalTrasLaudoDiasArt118 : Dias := ⟨90⟩
def umbralMinoriaAccionAdminSRLBpsArt118 : PuntosBase := ⟨2000⟩

def apelacionExclusionEnPlazoArt118 (esNulidad : Bool) (aniosDesdeAcuerdo : Anios) : Bool :=
  esNulidad || decide (aniosDesdeAcuerdo.valor ≤ plazoApelacionExclusionAniosArt118.valor)

def reduccionTrasLaudoEnPlazoArt118 (diasDesdeInscripcionLaudo : Dias) : Bool :=
  decide (diasDesdeInscripcionLaudo.valor ≤ plazoReduccionCapitalTrasLaudoDiasArt118.valor)

def minoriaHabilitadaAccionAdminArt118 (capitalTotal capitalMinoria : CentavosUSD) : Bool :=
  capitalTotal.valor > 0 &&
  decide (capitalMinoria.valor * 10000 ≥ capitalTotal.valor * umbralMinoriaAccionAdminSRLBpsArt118.valor)

/-- Art. 119 Ley de Compañías: convocatoria SRL por correo electrónico con al menos `5` días
    de anticipación; solo asuntos puntualizados en el orden del día. -/
def anticipacionMinConvocatoriaSRLDiasArt119 : Dias := ⟨5⟩

def convocatoriaJuntaSRLValidaArt119
    (diasAnticipacion : Dias) (asuntoEnOrdenDelDia convocoPorCorreoElectronico : Bool) : Bool :=
  convocoPorCorreoElectronico && asuntoEnOrdenDelDia &&
  decide (diasAnticipacion.valor ≥ anticipacionMinConvocatoriaSRLDiasArt119.valor)

/-- Art. 120 Ley de Compañías: socios con >= `10 %` (`1000` bps) del capital o consejo de
    vigilancia en caso de urgencia y omisión pueden promover convocatoria. -/
def umbralMinoriasConvocatoriaSRLBpsArt120 : PuntosBase := ⟨1000⟩

def puedePromoverConvocatoriaSRLArt120
    (capitalTotal capitalSolicitante : CentavosUSD) (convocaVigilanciaUrgenciaYOmision : Bool) : Bool :=
  convocaVigilanciaUrgenciaYOmision ||
  (capitalTotal.valor > 0 &&
   decide (capitalSolicitante.valor * 10000 ≥ capitalTotal.valor * umbralMinoriasConvocatoriaSRLBpsArt120.valor))

/-- Art. 121 Ley de Compañías: concurrencia personal o mediante representante con poder escrito
    especial para cada junta o poder general legalmente conferido. -/
def representacionEnJuntaSRLValidaArt121
    (asistePersonalmente poderEscritoEspecial poderGeneralLegal : Bool) : Bool :=
  asistePersonalmente || poderEscritoEspecial || poderGeneralLegal

/-- Art. 122 Ley de Compañías: acta firmada por presidente y secretario y formación de
    expediente completo con justificativos de convocatoria y documentos conocidos. -/
def actaYExpedienteSRLValidosArt122
    (firmaPresidente firmaSecretario incluyeJustificativosYDocs : Bool) : Bool :=
  firmaPresidente && firmaSecretario && incluyeJustificativosYDocs

/-- Art. 123 Ley de Compañías: ámbito supletorio de facultades de administradores/gerentes SRL. -/
def actoAdministradorSRLEnFacultadesArt123
    (autorizadoContratoOJunta esExtranoAlContrato impideFines implicaReformaEstatuto : Bool) : Bool :=
  autorizadoContratoOJunta || (!esExtranoAlContrato && !impideFines && !implicaReformaEstatuto)

/-- Art. 124 Ley de Compañías: presentación de balance anual, pérdidas y ganancias y propuesta
    de beneficios dentro de `60` días desde la terminación del ejercicio económico. -/
def plazoPresentacionBalanceSRLDiasArt124 : Dias := ⟨60⟩

def presentacionBalanceSRLOportunaArt124
    (diasDesdeFinEjercicio : Dias) (incluyeBalancePYGYPropuesta : Bool) : Bool :=
  incluyeBalancePYGYPropuesta &&
  decide (diasDesdeFinEjercicio.valor ≤ plazoPresentacionBalanceSRLDiasArt124.valor)

/-- Art. 125 Ley de Compañías: exención de responsabilidad del administrador SRL cuando procedió
    conforme a resolución de junta habiendo formulado observación oportuna. -/
def exentoResponsabilidadAdminSRLArt125
    (procedioConformeResolucionJunta observoOportunamenteAJunta : Bool) : Bool :=
  procedioConformeResolucionJunta && observoOportunamenteAJunta

/-- Art. 126 Ley de Compañías: faltas graves que generan responsabilidad civil y penal de
    administradores/gerentes SRL. -/
def incurreFaltaGraveAdminSRLArt126
    (datosInexactosRM datosFalsosDisminucion balancesOInventariosFalsos ocultacionBienes : Bool) : Bool :=
  datosInexactosRM || datosFalsosDisminucion || balancesOInventariosFalsos || ocultacionBienes

/-- Art. 128 Ley de Compañías: supuestos de responsabilidad especial ante compañía, socios y
    acreedores, incluyendo estafa por dividendos ficticios o inventarios fraudulentos. -/
def responsabilidadEspecialAdminSRLArt128 (c : CausalResponsabilidadAdminSRLArt128) : Bool :=
  match c with
  | .doloOAbusoFacultades => true
  | .negligenciaGraveOIncumplimiento => true
  | .lesionDirectaAcreedoresOSocios => true
  | .dividendosFicticiosOInventariosFraudulentos => true

/-- Art. 129 Ley de Compañías: más de `2` administradores resuelven por mayoría de votos, salvo
    cláusula contractual de obrar conjuntamente (unanimidad). -/
def umbralPluralidadGerentesArt129 : Nat := 2

def resolucionAdministradoresSRLValidaArt129
    (numAdmins votosAFavor : Nat) (obrarConjuntamenteEstatuto : Bool) : Bool :=
  numAdmins > umbralPluralidadGerentesArt129 &&
  if obrarConjuntamenteEstatuto then decide (votosAFavor == numAdmins)
  else votosAFavor * 2 > numAdmins

/-- Art. 130 Ley de Compañías: prohibición de dedicarse al mismo género de comercio salvo
    autorización expresa de la junta general. -/
def actividadComercialAdminSRLPermitidaArt130
    (mismoGeneroComercio autorizacionExpresaJunta : Bool) : Bool :=
  !mismoGeneroComercio || autorizacionExpresaJunta

/-- Art. 131 Ley de Compañías: reporte anual en febrero de socias extranjeras hasta beneficiario
    final, suspensión de dividendos a remisas y conservación de registros por `7` años. -/
def plazoConservacionRegistrosAniosArt131 : Anios := ⟨7⟩

def cumpleReporteSociasExtranjerasSRLArt131
    (presentoEnFebrero declaroBajoJuramento suspendioDividendosARemisa : Bool)
    (aniosConservacion : Anios) : Bool :=
  presentoEnFebrero && declaroBajoJuramento && suspendioDividendosARemisa &&
  decide (aniosConservacion.valor ≥ plazoConservacionRegistrosAniosArt131.valor)

/-- Art. 133 Ley de Compañías: renuncia de administrador SRL (junta en `15` días), remoción por
    `≥ 2/3` del capital concurrente, prórroga de administrador único `30` días y minoría `≥ 10 %`
    (`1000` bps) para remoción judicial/arbitral. -/
def plazoReunionJuntaRenunciaDiasArt133 : Dias := ⟨15⟩
def plazoProrrogaAdminUnicoDiasArt133 : Dias := ⟨30⟩
def numeradorMayoriaRemocionSRLArt133 : Nat := 2
def denominadorMayoriaRemocionSRLArt133 : Nat := 3
def umbralMinoriaRemocionJudicialBpsArt133 : PuntosBase := ⟨1000⟩

def remocionYRenunciaAdminSRLArt133
    (capitalConcurrente votosRemocion : Nat)
    (diasSinReunionJunta : Dias) (esAdminUnico reemplazoInscrito : Bool)
    (diasProrroga : Dias) : Bool :=
  capitalConcurrente > 0 &&
  decide (votosRemocion * denominadorMayoriaRemocionSRLArt133 ≥ capitalConcurrente * numeradorMayoriaRemocionSRLArt133) &&
  decide (diasSinReunionJunta.valor ≤ plazoReunionJuntaRenunciaDiasArt133.valor) &&
  (!esAdminUnico || (reemplazoInscrito && decide (diasProrroga.valor ≤ plazoProrrogaAdminUnicoDiasArt133.valor)))

def minoriaRemocionJudicialSRLHabilitadaArt133 (capitalTotal capitalMinoria : CentavosUSD) : Bool :=
  capitalTotal.valor > 0 &&
  decide (capitalMinoria.valor * 10000 ≥ capitalTotal.valor * umbralMinoriaRemocionJudicialBpsArt133.valor)

/-- Art. 134 Ley de Compañías: prescripción en `3` meses de toda acción para solicitar remoción
    de gerentes o administradores. -/
def prescripcionRemocionAdminMesesArt134 : Meses := ⟨3⟩

def accionRemocionAdminSRLVigenteArt134 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ prescripcionRemocionAdminMesesArt134.valor)

/-- Art. 135 Ley de Compañías: comisión de vigilancia facultativa si socios exceden de `10`,
    integrada por `3` miembros. -/
def minSociosComisionVigilanciaArt135 : Nat := 10
def miembrosComisionVigilanciaArt135 : Nat := 3

def comisionVigilanciaSRLValidaArt135 (numSocios numMiembrosComision : Nat) : Bool :=
  numSocios > minSociosComisionVigilanciaArt135 &&
  decide (numMiembrosComision == miembrosComisionVigilanciaArt135)

/-- Art. 136 Ley de Compañías: personalidad jurídica desde inscripción en RM, operación desde RUC
    del SRI y nulidad de todo pacto reservado. -/
def constitucionYOperacionSRLValidaArt136
    (escrituraPublicaOSimplificada inscritaRM obtuvoRUC tienePactoReservado : Bool) : Bool :=
  escrituraPublicaOSimplificada && inscritaRM && obtuvoRUC && !tienePactoReservado

/-- Art. 137 Ley de Compañías: contenido esencial de la escritura de constitución SRL. -/
def escrituraConstitucionSRLCompletaArt137
    (declaraIdentidadYDomicilio objetoConcretado capitalYParticipaciones
     declaracionJuradaLicitud docsSociaExtranjera : Bool) : Bool :=
  declaraIdentidadYDomicilio && objetoConcretado && capitalYParticipaciones &&
  declaracionJuradaLicitud && docsSociaExtranjera

/-- Art. 137.1 Ley de Compañías: separación voluntaria de socios SRL; reforma estatutaria exige
    consentimiento del `100 %` (`10000` bps) del capital social. -/
def quorumSeparacionVoluntariaSRLBpsArt137_1 : PuntosBase := ⟨10000⟩

def reformaSeparacionVoluntariaSRLValidaArt137_1
    (porcentajeCapitalBps : PuntosBase) (anuenciaExpresaSocio : Bool) : Bool :=
  anuenciaExpresaSocio &&
  decide (porcentajeCapitalBps.valor == quorumSeparacionVoluntariaSRLBpsArt137_1.valor)

/-- Art. 137.2 Ley de Compañías: mediación y arbitraje estatutario en SRL; incorporación, reforma
    o supresión requiere el `100 %` (`10000` bps) del capital social sin afectar a terceros. -/
def quorumClausulaArbitralSRLBpsArt137_2 : PuntosBase := ⟨10000⟩

def clausulaArbitralSRLValidaArt137_2
    (porcentajeCapitalBps : PuntosBase) (afectaDerechosTerceros : Bool) : Bool :=
  !afectaDerechosTerceros &&
  decide (porcentajeCapitalBps.valor == quorumClausulaArbitralSRLBpsArt137_2.valor)

/-- Art. 138 Ley de Compañías: inscripción de escritura de constitución SRL dentro de `30` días
    desde su otorgamiento. -/
def plazoInscripcionEscrituraSRLDiasArt138 : Dias := ⟨30⟩

def solicitudInscripcionSRLOportunaArt138
    (diasDesdeOtorgamiento : Dias) (solicitadoPorAdminOSocio : Bool) : Bool :=
  solicitadoPorAdminOSocio &&
  decide (diasDesdeOtorgamiento.valor ≤ plazoInscripcionEscrituraSRLDiasArt138.valor)

/-- Art. 139 Ley de Compañías: designación de administradores en contrato constitutivo y efecto
    de remoción desde inscripción en el Registro Mercantil. -/
def remocionAdminSRLEficazArt139 (esRemocion inscritoEnRM : Bool) : Bool :=
  !esRemocion || inscritoEnRM

/-- Art. 144 Ley de Compañías: denominación de S.A. con indicación legal/siglas no confundible
    con compañía preexistente; prohibición de uso indebido de siglas. -/
def denominacionSAValidaArt144
    (contieneIndicacionSA confundibleConPreexistente cumpleConstitucionSA : Bool) : Bool :=
  contieneIndicacionSA && !confundibleConPreexistente && cumpleConstitucionSA

/-- Art. 145 Ley de Compañías: capacidad civil para fundador/promotor y requisito de capital
    exclusivamente nominativo para accionistas o fundadoras extranjeras. -/
def capacidadFundadorSAValidaArt145
    (tieneCapacidadCivil esSociedadExtranjera capitalExclusivamenteNominativo : Bool) : Bool :=
  tieneCapacidadCivil && (!esSociedadExtranjera || capitalExclusivamenteNominativo)

/-- Art. 146 Ley de Compañías: escritura pública inscrita en RM, obtención de RUC para operar
    y nulidad de todo pacto reservado en S.A. -/
def constitucionYOperacionSAValidaArt146
    (escrituraInscritaRM obtuvoRUC pactoReservado : Bool) : Bool :=
  escrituraInscritaRM && obtuvoRUC && !pactoReservado

/-- Art. 146.1 Ley de Compañías: mediación y arbitraje en S.A.; cláusula estatutaria requiere
    unanimidad del `100 %` (`10000` bps) del capital social, incluso en bolsa. -/
def quorumClausulaArbitralSABpsArt146_1 : PuntosBase := ⟨10000⟩

def clausulaArbitralSAValidaArt146_1
    (enEstatuto : Bool) (porcentajeCapitalBps : PuntosBase) (acuerdoAccionistasValido : Bool) : Bool :=
  if enEstatuto then decide (porcentajeCapitalBps.valor == quorumClausulaArbitralSABpsArt146_1.valor)
  else acuerdoAccionistasValido

/-- Art. 146.2 Ley de Compañías: causales de separación voluntaria en S.A. siguen procedimiento
    aplicable a SRL. -/
def separacionVoluntariaSAValidaArt146_2
    (preveCausalEnEstatuto anuenciaExpresaAccionista : Bool) : Bool :=
  preveCausalEnEstatuto && anuenciaExpresaAccionista

/-- Art. 148 y Art. 149 Ley de Compañías: formas de constitución de S.A. y correspondencia
    entre forma simultánea/sucesiva y calidad de fundador/promotor. -/
def rolCorrespondeAFormaArt149 (f : FormaConstitucionSAArt148) (r : RolConstituyenteSAArt149) : Bool :=
  match f, r with
  | .simultaneaEnUnSoloActo, .fundador => true
  | .sucesivaSuscripcionPublica, .promotor => true
  | .simplificadaViaElectronica, .fundador => true
  | _, _ => false

/-- Art. 151 Ley de Compañías: presentación de `3` copias notariales al Registro Mercantil con
    nombramientos de administradores, o constitución simplificada electrónica. -/
def copiasNotarialesRMArt151 : Nat := 3

def registroEscrituraSAValidoArt151
    (esElectronicaSimplificada : Bool) (copiasNotariales : Nat) (incluyeNombramientos : Bool) : Bool :=
  incluyeNombramientos &&
  (esElectronicaSimplificada || decide (copiasNotariales ≥ copiasNotarialesRMArt151))

/-- Art. 153 Ley de Compañías: contenido de escritura de convenio de promoción y estatuto en
    constitución sucesiva. -/
def escrituraPromocionSACompletaArt153
    (identidadPromotores capitalYAcciones plazoYBancoDepositario plazoFundacionYDomicilio : Bool) : Bool :=
  identidadPromotores && capitalYAcciones && plazoYBancoDepositario && plazoFundacionYDomicilio

/-- Art. 154 Ley de Compañías: prohibición a suscriptores de modificar estatuto o condiciones de
    promoción antes de autorización de escritura definitiva. -/
def modificacionEstatutoPreviaPermitidaArt154 (autorizadaEscrituraDefinitiva : Bool) : Bool :=
  autorizadaEscrituraDefinitiva

/-- Art. 155 Ley de Compañías: aprobación por Supercias, inscripción y publicación de escritura
    de promoción conforme Ley de Mercado de Valores. -/
def promocionPublicaSAAprobadaArt155 (aprobadaSupercias inscritaYPublicadaLMV : Bool) : Bool :=
  aprobadaSupercias && inscritaYPublicadaLMV

/-- Art. 156 Ley de Compañías: junta general constitutiva convocada con `8` a `15` días de
    anticipación; fe notarial de boletines y exclusión de voto del aportante en especie. -/
def minDiasConvocatoriaConstitutivaArt156 : Dias := ⟨8⟩
def maxDiasConvocatoriaConstitutivaArt156 : Dias := ⟨15⟩

def juntaConstitutivaSAValidaArt156
    (feNotarialBoletines : Bool) (diasAnticipacion : Dias) (aportanteVotaSuEspecie : Bool) : Bool :=
  feNotarialBoletines && !aportanteVotaSuEspecie &&
  decide (diasAnticipacion.valor ≥ minDiasConvocatoriaConstitutivaArt156.valor) &&
  decide (diasAnticipacion.valor ≤ maxDiasConvocatoriaConstitutivaArt156.valor)

/-- Art. 157 Ley de Compañías: acuerdos de junta constitutiva por al menos la cuarta parte
    (`2500` bps) de suscriptores concurrentes y del capital suscrito. -/
def minCuartaParteConstitutivaBpsArt157 : PuntosBase := ⟨2500⟩

def acuerdoJuntaConstitutivaSAValidoArt157
    (suscriptoresConc votosAFavorSuscriptores capitalSuscrito capitalAFavor : Nat) : Bool :=
  suscriptoresConc > 0 && capitalSuscrito > 0 &&
  decide (votosAFavorSuscriptores * 10000 ≥ suscriptoresConc * minCuartaParteConstitutivaBpsArt157.valor) &&
  decide (capitalAFavor * 10000 ≥ capitalSuscrito * minCuartaParteConstitutivaBpsArt157.valor)

/-- Art. 158 Ley de Compañías: otorgamiento de escritura definitiva dentro de `30` días desde
    la reunión de la junta constitutiva. -/
def plazoEscrituraDefinitivaDiasArt158 : Dias := ⟨30⟩

def otorgamientoEscrituraDefinitivaEnPlazoArt158
    (diasDesdeJunta : Dias) (esSegundaJunta : Bool) : Bool :=
  (!esSegundaJunta || decide (diasDesdeJunta.valor ≤ plazoEscrituraDefinitivaDiasArt158.valor)) &&
  decide (diasDesdeJunta.valor ≤ plazoEscrituraDefinitivaDiasArt158.valor)

/-- Art. 159 Ley de Compañías: causales de nulidad absoluta de constitución (Arts. 147, 151, 162
    y en sucesiva Arts. 153, 155, 156); no oponible por asociados a terceros. -/
def constitucionSANulaArt159
    (infringe147_151_162 esSucesiva infringe153_155_156 : Bool) : Bool :=
  infringe147_151_162 || (esSucesiva && infringe153_155_156)

/-- Art. 160 Ley de Compañías: capital autorizado e incrementos de suscrito/pagado hasta el tope
    autorizado exentos de autorización previa pero informados a Supercias. -/
def aumentoHastaCapitalAutorizadoValidoArt160
    (autorizadoInscritoRM informadoSupercias : Bool)
    (capitalAutorizado nuevoCapitalSuscrito : CentavosUSD) : Bool :=
  autorizadoInscritoRM && informadoSupercias &&
  decide (nuevoCapitalSuscrito.valor ≤ capitalAutorizado.valor)

/-- Art. 161 Ley de Compañías: aportación de muebles o inmuebles solo si corresponden al género
    de comercio de la compañía. -/
def aporteEspeciePertinenteArt161 (esDinero bienCorrespondeAlGiroComercio : Bool) : Bool :=
  esDinero || bienCorrespondeAlGiroComercio

/-- Art. 162 Ley de Compañías: aportes en especie integrados al `100 %` (`10000` bps) al suscribir,
    aprobados sin voto del aportante; acción de responsabilidad prescribe en `5` años. -/
def integracionTotalEspecieBpsArt162 : PuntosBase := ⟨10000⟩
def prescripcionResponsabilidadEspecieAniosArt162 : Anios := ⟨5⟩

def aporteEspecieSAValidoArt162
    (porcentajeIntegradoBps : PuntosBase) (aprobadoMayoriaSinAportante : Bool) : Bool :=
  aprobadoMayoriaSinAportante &&
  decide (porcentajeIntegradoBps.valor == integracionTotalEspecieBpsArt162.valor)

def accionResponsabilidadEspecieEnPlazoArt162 (aniosDesdeAporte : Anios) : Bool :=
  decide (aniosDesdeAporte.valor ≤ prescripcionResponsabilidadEspecieAniosArt162.valor)

/-- Art. 163 Ley de Compañías: depósito bancario con declaración juramentada y pago íntegro
    del capital insoluto en plazo no mayor a `24` meses desde inscripción en RM. -/
def plazoMaxCapitalInsolutoMesesArt163 : Meses := ⟨24⟩

def pagoCapitalInsolutoEnPlazoArt163
    (depositoDeclaradoJuramento : Bool) (mesesDesdeInscripcionRM : Meses) : Bool :=
  depositoDeclaradoJuramento &&
  decide (mesesDesdeInscripcionRM.valor ≤ plazoMaxCapitalInsolutoMesesArt163.valor)

/-- Art. 164 Ley de Compañías: nulidad de emisión de acciones bajo valor nominal o por encima del
    capital aportado. -/
def emisionAccionesNominalValidaArt164
    (valorNominal precioEmision capitalAportado montoEmitido : CentavosUSD) : Bool :=
  valorNominal.valor > 0 &&
  decide (precioEmision.valor ≥ valorNominal.valor) &&
  decide (montoEmitido.valor ≤ capitalAportado.valor)

/-- Art. 165 Ley de Compañías: contrato de suscripción se perfecciona por la suscripción y toda
    condición o modalidad se tiene por no escrita. -/
def suscripcionAccionesPerfeccionadaArt165 (suscritoPorSuscriptor : Bool) : Bool :=
  suscritoPorSuscriptor

/-- Art. 166 Ley de Compañías: boletín de suscripción extendido por duplicado con menciones
    obligatorias. -/
def boletinSuscripcionCompletoArt166
    (extendidoDuplicado contieneIdentidadYAcciones contieneFormaPagoYDeclaracion : Bool) : Bool :=
  extendidoDuplicado && contieneIdentidadYAcciones && contieneFormaPagoYDeclaracion

/-- Art. 167 Ley de Compañías: certificados provisionales negociables en bolsa expresan capital
    suscrito y plazo de pago no mayor a `2` años desde su emisión. -/
def plazoMaxCertificadoProvisionalAniosArt167 : Anios := ⟨2⟩

def certificadoProvisionalNegociableValidoArt167
    (indicaProvisional expresaCapitalYPlazo : Bool) (aniosPlazoPago : Anios) : Bool :=
  indicaProvisional && expresaCapitalYPlazo &&
  decide (aniosPlazoPago.valor ≤ plazoMaxCertificadoProvisionalAniosArt167.valor)

/-- Art. 168 Ley de Compañías: acciones nominativas y emisión de títulos definitivos prohibida
    mientras no estén totalmente pagadas (liberadas). -/
def tituloDefinitivoPermitidoArt168 (esNominativa totalmentePagada : Bool) : Bool :=
  esNominativa && totalmentePagada

/-- Art. 169 Ley de Compañías: nulidad de títulos/certificados sin efectivo aporte patrimonial o
    emitidos antes de inscripción del contrato. -/
def emisionCertificadosValidaArt169 (representaAporteEfectivo contratoInscritoRM : Bool) : Bool :=
  representaAporteEfectivo && contratoInscritoRM

/-- Art. 170 Ley de Compañías: acciones ordinarias vs preferidas; nula toda preferencia de interés
    o dividendo fijo, salvo dividendos acumulativos. -/
def preferenciaAccionValidaArt170
    (clase : ClaseAccionArt170) (interesODividendoFijoNoAcumulativo : Bool) : Bool :=
  match clase with
  | .ordinaria => !interesODividendoFijoNoAcumulativo
  | .preferida => !interesODividendoFijoNoAcumulativo

/-- Art. 170.1 Ley de Compañías: supresión o modificación de privilegios de acciones preferidas
    requiere consentimiento unánime de accionistas preferidos. -/
def reformaPrivilegiosPreferidasValidaArt170_1
    (acuerdoJuntaGeneral consentimientoUnanimePreferidos : Bool) : Bool :=
  acuerdoJuntaGeneral && consentimientoUnanimePreferidos

/-- Art. 170.2 Ley de Compañías: conversión de acciones preferidas en ordinarias requiere voto
    favorable y unánime de tenedores de preferidas en circulación. -/
def conversionPreferidasAOrdinariasValidaArt170_2
    (previstoEnEstatuto votoUnanimePreferidosEnCirculacion : Bool) : Bool :=
  previstoEnEstatuto && votoUnanimePreferidosEnCirculacion

/-- Art. 170.3 Ley de Compañías: voto excepcional de acciones preferidas solo en cambio de objeto,
    disolución voluntaria anticipada o procesos abreviados; sin voto no computan en quórum. -/
def preferidaComputaEnQuorumYVotoArt170_3
    (asunto : AsuntoJuntaPreferidasArt170_3) (estatutoConcedeVoto : Bool) : Bool :=
  estatutoConcedeVoto &&
  match asunto with
  | .asuntoOrdinario => false
  | .cambioObjetoSocial => true
  | .disolucionVoluntariaAnticipada => true
  | .procesoAbreviadoDisolucion => true

/-- Art. 170.4 Ley de Compañías: constancia obligatoria de privilegios al dorso de los títulos de
    acciones preferidas. -/
def tituloPreferidaValidoArt170_4 (constanPrivilegiosAlDorso : Bool) : Bool :=
  constanPrivilegiosAlDorso

/-- Art. 171 Ley de Compañías: el monto de las acciones preferidas no podrá exceder del `50 %`
    (`5000` bps) del capital suscrito de la compañía. -/
def topeAccionesPreferidasBpsArt171 : PuntosBase := ⟨5000⟩

def montoAccionesPreferidasValidoArt171 (capitalSuscrito montoPreferidas : CentavosUSD) : Bool :=
  capitalSuscrito.valor > 0 &&
  decide (montoPreferidas.valor * 10000 ≤ capitalSuscrito.valor * topeAccionesPreferidasBpsArt171.valor)

/-- Art. 172 Ley de Compañías: prohibición de constituir o aumentar capital mediante aportaciones
    recíprocas en acciones de propia emisión. -/
def aportacionCapitalPermitidaArt172 (medianteAccionesReciprocasPropiaEmision : Bool) : Bool :=
  !medianteAccionesReciprocasPropiaEmision

/-- Art. 173 Ley de Compañías: expedición de títulos dentro de `60` días desde inscripción en
    constitución simultánea y `180` días en sucesiva; nulos antes de inscripción. -/
def plazoTitulosSimultaneaDiasArt173 : Dias := ⟨60⟩
def plazoTitulosSucesivaDiasArt173 : Dias := ⟨180⟩

def expedicionTituloAccionEnPlazoArt173
    (esSucesiva inscritaEnRM : Bool) (diasDesdeInscripcion : Dias) : Bool :=
  inscritaEnRM &&
  if esSucesiva then decide (diasDesdeInscripcion.valor ≤ plazoTitulosSucesivaDiasArt173.valor)
  else decide (diasDesdeInscripcion.valor ≤ plazoTitulosSimultaneaDiasArt173.valor)

/-- Art. 174 Ley de Compañías: si el pago de acciones se hiciere a plazos, deberá pagarse al menos
    la cuarta parte (`2500` bps) del valor al momento de suscribir. -/
def cuotaMinimaSuscripcionPlazosBpsArt174 : PuntosBase := ⟨2500⟩

def pagoInicialSuscripcionValidoArt174
    (esPagoAPlazos : Bool) (valorAccion montoPagadoInicial : CentavosUSD) : Bool :=
  valorAccion.valor > 0 &&
  if esPagoAPlazos then
    decide (montoPagadoInicial.valor * 10000 ≥ valorAccion.valor * cuotaMinimaSuscripcionPlazosBpsArt174.valor)
  else decide (montoPagadoInicial.valor == valorAccion.valor)

/-- Art. 175 Ley de Compañías: aumento de capital exige haber pagado >= `50 %` (`5000` bps) del
    capital inicial o aumento anterior; accionistas morosos no ejercen preferencia. -/
def minCapitalPagadoParaAumentoBpsArt175 : PuntosBase := ⟨5000⟩

def puedeAumentarCapitalYEjercerPreferenciaArt175
    (capitalBase capitalPagado : CentavosUSD) (accionistaEnMora : Bool) : Bool :=
  capitalBase.valor > 0 && !accionistaEnMora &&
  decide (capitalPagado.valor * 10000 ≥ capitalBase.valor * minCapitalPagadoParaAumentoBpsArt175.valor)

/-- Art. 176 Ley de Compañías: títulos de acción en idioma castellano con menciones obligatorias. -/
def tituloAccionCompletoArt176
    (enCastellano datosCompaniaYCapital datosAccionYPropietario firmaAutorizada : Bool) : Bool :=
  enCastellano && datosCompaniaYCapital && datosAccionYPropietario && firmaAutorizada

/-- Art. 177 Ley de Compañías: emisión en libros talonarios numerados e inscripción en Libro de
    Acciones y Accionistas. -/
def registroTalonarioYLibroValidoArt177
    (enLibroTalonarioNumerado suscritoPorAccionista inscritoEnLibroAcciones : Bool) : Bool :=
  enLibroTalonarioNumerado && suscritoPorAccionista && inscritoEnLibroAcciones

/-- Art. 178 Ley de Compañías: la acción confiere a su titular legítimo la calidad de accionista
    y los derechos fundamentales derivados. -/
def calidadAccionistaLegitimoArt178 (esTitularLegitimoAccion : Bool) : Bool :=
  esTitularLegitimoAccion

/-- Art. 179 Ley de Compañías: indivisibilidad de la acción y designación obligatoria de apoderado
    o administrador común cuando existan `2` o más copropietarios. -/
def minCopropietariosApoderadoComunArt179 : Nat := 2

def copropiedadAccionValidaArt179
    (numCopropietarios : Nat) (nombroApoderadoOAdminComun : Bool) : Bool :=
  numCopropietarios ≥ 1 &&
  (decide (numCopropietarios < minCopropietariosApoderadoComunArt179) || nombroApoderadoOAdminComun)

/-- Art. 180 Ley de Compañías: usufructo de acciones (calidad de accionista en nudo propietario;
    ganancias y reparto mínimo para usufructuario salvo pacto en contrario). -/
def usufructuarioPercibeGananciasArt180 (esUsufructuario pactoEnContrario : Bool) : Bool :=
  esUsufructuario && !pactoEnContrario

/-- Art. 181 Ley de Compañías: derecho de suscripción preferente ejercible dentro de `30` días
    desde publicación en portal Supercias; certificado puesto a disposición en `15` días hábiles. -/
def plazoEjercicioPreferenciaDiasArt181 : Dias := ⟨30⟩
def plazoEmisionCertificadoPreferenciaDiasArt181 : Dias := ⟨15⟩

def ejercicioPreferenciaEnPlazoArt181
    (enMoraArt175 : Bool) (diasDesdeAvisoPortal diasHabilesCertificado : Dias) : Bool :=
  !enMoraArt175 &&
  decide (diasDesdeAvisoPortal.valor ≤ plazoEjercicioPreferenciaDiasArt181.valor) &&
  decide (diasHabilesCertificado.valor ≤ plazoEmisionCertificadoPreferenciaDiasArt181.valor)

/-- Art. 181.1 Ley de Compañías: preferencia por clase de acciones (ordinarias sobre ordinarias
    y preferidas sobre preferidas). -/
def suscripcionPreferentePorClaseValidaArt181_1 (claseTitular claseNueva : ClaseAccionArt170) : Bool :=
  claseTitular == claseNueva

/-- Art. 181.2 Ley de Compañías: capitalización simultánea de saldos acreedores patrimoniales
    por mayoría del capital concurrente, salvo quórum reforzado estatutario. -/
def capitalizacionCuentasPatrimonialesValidaArt181_2
    (votosAFavor capitalConcurrente : Nat) (quorumReforzadoEstatuto cumpleReforzado : Bool) : Bool :=
  capitalConcurrente > 0 &&
  if quorumReforzadoEstatuto then cumpleReforzado
  else votosAFavor * 2 > capitalConcurrente

/-- Art. 181.3 Ley de Compañías: procedencia del derecho de acrecimiento por estatuto o junta. -/
def derechoAcrecimientoAplicaArt181_3 (reconocidoEnEstatuto concedidoPorJunta : Bool) : Bool :=
  reconocidoEnEstatuto || concedidoPorJunta

/-- Art. 182 Ley de Compañías: modalidades de aumento de capital social. -/
def esModalidadAumentoValidaArt182 (m : ModalidadAumentoCapitalArt182) : Bool :=
  match m with
  | .emisionNuevasAcciones => true
  | .elevacionValorEmitidas => true

/-- Art. 183.1 Ley de Compañías: aumento por compensación de créditos exige créditos registrados
    en pasivos, resolución de junta y consentimiento expreso del acreedor. -/
def aumentoPorCompensacionValidoArt183_1
    (creditoPreexistenteEnPasivos resolucionJunta consentimientoExpresoAcreedor : Bool) : Bool :=
  creditoPreexistenteEnPasivos && resolucionJunta && consentimientoExpresoAcreedor

/-- Art. 183.2 Ley de Compañías: atribución en estricta prorrata irrenunciable y tributación
    previa en aumento con aplicación a cuentas patrimoniales. -/
def aumentoCuentasPatrimonialesValidoArt183_2
    (atribucionEstrictaProrrata tributacionPreviaCumplida : Bool) : Bool :=
  atribucionEstrictaProrrata && tributacionPreviaCumplida

/-- Art. 183.3 Ley de Compañías: prohibición de distribuir utilidades mientras existan pérdidas
    operacionales no cubiertas por reservas disponibles. -/
def distribucionUtilidadesPermitidaArt183_3
    (perdidasOperacionales reservasDisponibles : CentavosUSD) : Bool :=
  decide (perdidasOperacionales.valor ≤ reservasDisponibles.valor)

/-- Art. 184 Ley de Compañías: quórum para aumento por elevación del valor de acciones (unanimidad
    para nuevas aportaciones o capitalización de utilidades; mayoría para reservas o compensación). -/
def quorumElevacionValorValidoArt184
    (fuente : FuenteElevacionValorArt184) (unanimidad mayoriaVotos : Bool) : Bool :=
  match fuente with
  | .nuevasAportacionesNumerarioOEspecie => unanimidad
  | .capitalizacionUtilidades => unanimidad
  | .capitalizacionReservas => mayoriaVotos
  | .compensacionCreditos => mayoriaVotos

/-- Art. 185 Ley de Compañías: requisitos del aviso de promoción en oferta pública de nuevas
    acciones y observancia de Ley de Mercado de Valores. -/
def avisoSuscripcionPublicaValidoArt185
    (contieneSeisMenciones inscritaEnRMV cumpleLMV : Bool) : Bool :=
  contieneSeisMenciones && (!inscritaEnRMV || cumpleLMV)

/-- Art. 186 Ley de Compañías: cambio de tipo de acciones implica reforma del contrato social. -/
def cambioTipoAccionesValidoArt186 (reformaContratoSocial : Bool) : Bool :=
  reformaContratoSocial

/-- Art. 187 Ley de Compañías: eficacia inter partes del contrato privado y oponibilidad frente a
    compañía y terceros desde inscripción en Libro de Acciones y Accionistas. -/
def transferenciaOponibleTercerosArt187 (contratoCelebrado inscritaEnLibroAcciones : Bool) : Bool :=
  contratoCelebrado && inscritaEnLibroAcciones

/-- Art. 188 Ley de Compañías: transferencia física o electrónica y autorización expresa del otro
    cónyuge para acciones pertenecientes a la sociedad conyugal. -/
def cesionAccionesConyugalValidaArt188
    (formaEscritaOElectronica perteneceSociedadConyugal autorizacionOtroConyuge : Bool) : Bool :=
  formaEscritaOElectronica && (!perteneceSociedadConyugal || autorizacionOtroConyuge)

/-- Art. 189 Ley de Compañías: inscripción en Libro dentro de `3` días hábiles desde recepción,
    multa del `2 %` (`200` bps) sobre valor nominal por retardo y nulidad de trabas estatutarias. -/
def plazoInscripcionTransferenciaDiasArt189 : Dias := ⟨3⟩
def multaRetardoInscripcionBpsArt189 : PuntosBase := ⟨200⟩

def inscripcionTransferenciaValidaArt189
    (diasHabilesTranscurridos : Dias) (exigeRequisitoEstatutarioExtra : Bool) : Bool :=
  !exigeRequisitoEstatutarioExtra &&
  decide (diasHabilesTranscurridos.valor ≤ plazoInscripcionTransferenciaDiasArt189.valor)

def calcularMultaRetardoInscripcionArt189
    (valorNominal : CentavosUSD) (enRetardo : Bool) : CentavosUSD :=
  if enRetardo then ⟨aplicarPuntosBase valorNominal.valor multaRetardoInscripcionBpsArt189⟩
  else ⟨0⟩

/-- Art. 190 Ley de Compañías: representación de acciones relictas por albacea testamentario o
    administrador común designado ante notario o por juez. -/
def representacionAccionesRelictasValidaArt190
    (esTestada tieneAlbacea tieneAdminComunONombradoJuez : Bool) : Bool :=
  if esTestada then (tieneAlbacea || tieneAdminComunONombradoJuez)
  else tieneAdminComunONombradoJuez

/-- Art. 190.1 Ley de Compañías: partición de acciones relictas ante Notario (con acuerdo) o
    Juez Civil (sin acuerdo) e inscripción de copia certificada en el Libro. -/
def particionAccionesRelictasValidaArt190_1
    (hayAcuerdo anteNotario anteJuezCivil copiaInscritaEnLibro : Bool) : Bool :=
  copiaInscritaEnLibro && (if hayAcuerdo then anteNotario else anteJuezCivil)

/-- Art. 191 Ley de Compañías: prohibición de limitar libre negociación en estatuto; validez de
    pactos de accionistas inter partes y oponibilidad a tercero que conocía de su existencia. -/
def limitacionNegociacionAccionesValidaArt191
    (enEstatutoSocial enPactoAccionistasLicito terceroConociaPacto : Bool) : Bool :=
  !enEstatutoSocial && enPactoAccionistasLicito && terceroConociaPacto

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque02 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-103", categoria := .regla_determinista, resumen := "Declaración juramentada de depósito bancario en numerario y verificación de balance inicial.", funcionesAsociadas := ["declaracionDepositoNumerarioValidaArt103"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Aportación en especie SRL: avalúo incorporado, transferencia y responsabilidad solidaria.", funcionesAsociadas := ["aportacionEspecieSRLValidaArt104", "responsabilidadSolidariaAvaluoEspecieArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Prohibición de constitución o aumento de capital SRL mediante suscripción pública.", funcionesAsociadas := ["integracionCapitalSRLPermitidaArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Participaciones iguales/indivisibles, prohibición de interés fijo y certificado no negociable.", funcionesAsociadas := ["certificadoAportacionSRLValidoArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "Transmisibilidad hereditaria e indivisibilidad de participaciones con representante común.", funcionesAsociadas := ["minHerederosRepresentacionComunArt107", "representacionHerederosSRLValidaArt107"] }
  , { unidadId := "art-108", categoria := .definicion, resumen := "Definición de obligaciones adicionales (aportaciones suplementarias y prestaciones accesorias).", funcionesAsociadas := ["TipoObligacionAdicionalArt108", "obligacionAdicionalAdmitidaArt108"] }
  , { unidadId := "art-108-1", categoria := .regla_determinista, resumen := "Objeto permitido y límites subjetivos de prestaciones accesorias y aportaciones suplementarias.", funcionesAsociadas := ["obligacionAdicionalValidaArt108_1"] }
  , { unidadId := "art-108-2", categoria := .regla_derrotable, resumen := "Formalización e inclusión estatutaria de obligaciones adicionales por unanimidad salvo quórum previo.", funcionesAsociadas := ["inclusionObligacionAdicionalValidaArt108_2"] }
  , { unidadId := "art-108-3", categoria := .regla_mixta, resumen := "Responsabilidad incrementada en obligaciones de dar y requisitos de modificación/extinción.", funcionesAsociadas := ["responsabilidadConObligacionAdicionalArt108_3", "reformaObligacionAdicionalValidaArt108_3"] }
  , { unidadId := "art-108-4", categoria := .regla_determinista, resumen := "Aceptación inexcusable del cesionario y cláusulas penales en obligaciones adicionales.", funcionesAsociadas := ["cesionConObligacionAdicionalValidaArt108_4"] }
  , { unidadId := "art-109", categoria := .regla_determinista, resumen := "Fondo de reserva SRL: segregación anual del 5 % hasta alcanzar el 20 % del capital social.", funcionesAsociadas := ["metaFondoReservaSRLBpsArt109", "tasaAnualReservaSRLBpsArt109", "cumpleReservaLegalSRLArt109"] }
  , { unidadId := "art-110", categoria := .regla_derrotable, resumen := "Derecho de preferencia proporcional en aumento de capital salvo estipulación contraria.", funcionesAsociadas := ["tieneDerechoPreferenciaSRLArt110"] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "Causales taxativas de reducción del capital social en SRL.", funcionesAsociadas := ["CausalReduccionCapitalSRLArt111", "reduccionCapitalSRLPermitidaArt111"] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Amortización de participaciones con tope del 50 % del capital social y acuerdo previo.", funcionesAsociadas := ["limiteAmortizacionParticipacionesBpsArt112", "amortizacionParticipacionesValidaArt112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "Cesión de participaciones (libre entre socios, unánime a terceros), prenda e inscripción en Libro.", funcionesAsociadas := ["cesionOPrendaParticipacionesValidaArt113"] }
  , { unidadId := "art-113-1", categoria := .regla_derrotable, resumen := "Exclusión de socio no administrador ausente injustificadamente tras requerimiento.", funcionesAsociadas := ["procedeExclusionPorAusenciaArt113_1"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Derechos irrenunciables de socios SRL y umbral del 10 % para solicitar junta general.", funcionesAsociadas := ["DerechoSocioSRLArt114", "umbralConvocatoriaMinoriaSRLBpsArt114", "puedeSolicitarJuntaSRLArt114", "derechoSocioSRLIntangibleArt114"] }
  , { unidadId := "art-115", categoria := .regla_mixta, resumen := "Obligaciones de socios SRL, prohibición de trabajo accesorio y exclusión de socia extranjera omisa tras 2 años.", funcionesAsociadas := ["aniosIncumplimientoExclusionExtranjeraArt115", "obligacionesSocioSRLCumplidasArt115", "sociaExtranjeraExcluibleSRLArt115"] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "Quórum de junta general SRL: >50 % en primera convocatoria y presentes en segunda.", funcionesAsociadas := ["quorumPrimeraConvocatoriaSRLBpsArt116", "quorumJuntaSRLArt116"] }
  , { unidadId := "art-117", categoria := .regla_derrotable, resumen := "Mayoría absoluta de presentes en junta SRL y suma de blancos/abstenciones a la mayoría.", funcionesAsociadas := ["resolucionJuntaSRLAprobadaArt117"] }
  , { unidadId := "art-118", categoria := .regla_determinista, resumen := "Atribuciones de junta SRL, apelación de exclusión (1 año), reducción tras laudo (90 días) y minoría (20 %).", funcionesAsociadas := ["plazoApelacionExclusionAniosArt118", "plazoReduccionCapitalTrasLaudoDiasArt118", "umbralMinoriaAccionAdminSRLBpsArt118", "apelacionExclusionEnPlazoArt118", "reduccionTrasLaudoEnPlazoArt118", "minoriaHabilitadaAccionAdminArt118"] }
  , { unidadId := "art-119", categoria := .regla_derrotable, resumen := "Convocatoria a junta SRL por correo electrónico con al menos 5 días de anticipación.", funcionesAsociadas := ["anticipacionMinConvocatoriaSRLDiasArt119", "convocatoriaJuntaSRLValidaArt119"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Convocatoria solicitada por minoría del 10 % o por consejo de vigilancia en urgencia.", funcionesAsociadas := ["umbralMinoriasConvocatoriaSRLBpsArt120", "puedePromoverConvocatoriaSRLArt120"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Concurrencia personal o por representante con poder escrito especial o general.", funcionesAsociadas := ["representacionEnJuntaSRLValidaArt121"] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "Firmas de acta de junta SRL y conformación del expediente societario.", funcionesAsociadas := ["actaYExpedienteSRLValidosArt122"] }
  , { unidadId := "art-123", categoria := .regla_derrotable, resumen := "Facultades de gestión y representación judicial/extrajudicial de administradores SRL.", funcionesAsociadas := ["actoAdministradorSRLEnFacultadesArt123"] }
  , { unidadId := "art-124", categoria := .regla_determinista, resumen := "Presentación de balance anual y propuesta de beneficios dentro de 60 días del cierre.", funcionesAsociadas := ["plazoPresentacionBalanceSRLDiasArt124", "presentacionBalanceSRLOportunaArt124"] }
  , { unidadId := "art-125", categoria := .regla_derrotable, resumen := "Diligencia ordinaria y eximente de responsabilidad por observación oportuna a resolución de junta.", funcionesAsociadas := ["exentoResponsabilidadAdminSRLArt125"] }
  , { unidadId := "art-126", categoria := .regla_determinista, resumen := "Responsabilidad civil y penal por datos falsos, inventarios falsos u ocultación de bienes.", funcionesAsociadas := ["incurreFaltaGraveAdminSRLArt126"] }
  , { unidadId := "art-127", categoria := .no_operativa, resumen := "Remisión normativa pura a los Arts. 264, 265 y Sección VI sobre extinción de responsabilidad.", funcionesAsociadas := [] }
  , { unidadId := "art-128", categoria := .regla_determinista, resumen := "Responsabilidad especial por dolo, abuso o negligencia grave y estafa por dividendos ficticios.", funcionesAsociadas := ["CausalResponsabilidadAdminSRLArt128", "responsabilidadEspecialAdminSRLArt128"] }
  , { unidadId := "art-129", categoria := .regla_derrotable, resumen := "Regla de decisión por mayoría cuando hay más de 2 administradores salvo obrar conjunto.", funcionesAsociadas := ["umbralPluralidadGerentesArt129", "resolucionAdministradoresSRLValidaArt129"] }
  , { unidadId := "art-130", categoria := .regla_derrotable, resumen := "Prohibición de competencia mercantil de administradores SRL salvo autorización de junta.", funcionesAsociadas := ["actividadComercialAdminSRLPermitidaArt130"] }
  , { unidadId := "art-131", categoria := .regla_determinista, resumen := "Reporte anual en febrero de socias extranjeras hasta beneficiario final y archivo por 7 años.", funcionesAsociadas := ["plazoConservacionRegistrosAniosArt131", "cumpleReporteSociasExtranjerasSRLArt131"] }
  , { unidadId := "art-132", categoria := .no_operativa, resumen := "Remisión normativa pura a los Arts. 129 al 133 del Código de Comercio.", funcionesAsociadas := [] }
  , { unidadId := "art-133", categoria := .regla_mixta, resumen := "Renuncia (15 días), remoción por 2/3 del capital concurrente, prórroga de 30 días y minoría 10 %.", funcionesAsociadas := ["plazoReunionJuntaRenunciaDiasArt133", "plazoProrrogaAdminUnicoDiasArt133", "numeradorMayoriaRemocionSRLArt133", "denominadorMayoriaRemocionSRLArt133", "umbralMinoriaRemocionJudicialBpsArt133", "remocionYRenunciaAdminSRLArt133", "minoriaRemocionJudicialSRLHabilitadaArt133"] }
  , { unidadId := "art-134", categoria := .regla_determinista, resumen := "Prescripción en 3 meses de toda acción para solicitar remoción de gerentes o administradores.", funcionesAsociadas := ["prescripcionRemocionAdminMesesArt134", "accionRemocionAdminSRLVigenteArt134"] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Comisión de vigilancia de 3 miembros cuando la SRL excede de 10 socios.", funcionesAsociadas := ["minSociosComisionVigilanciaArt135", "miembrosComisionVigilanciaArt135", "comisionVigilanciaSRLValidaArt135"] }
  , { unidadId := "art-136", categoria := .regla_determinista, resumen := "Constitución SRL mediante escritura inscrita en RM, obtención de RUC y nulidad de pacto reservado.", funcionesAsociadas := ["constitucionYOperacionSRLValidaArt136"] }
  , { unidadId := "art-137", categoria := .regla_determinista, resumen := "Declaraciones obligatorias de la escritura de constitución de la SRL.", funcionesAsociadas := ["escrituraConstitucionSRLCompletaArt137"] }
  , { unidadId := "art-137-1", categoria := .regla_determinista, resumen := "Causales estatutarias de separación voluntaria SRL con consentimiento del 100 % del capital.", funcionesAsociadas := ["quorumSeparacionVoluntariaSRLBpsArt137_1", "reformaSeparacionVoluntariaSRLValidaArt137_1"] }
  , { unidadId := "art-137-2", categoria := .regla_determinista, resumen := "Mediación y arbitraje estatutario SRL con aprobación unánime del 100 % del capital social.", funcionesAsociadas := ["quorumClausulaArbitralSRLBpsArt137_2", "clausulaArbitralSRLValidaArt137_2"] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Plazo de 30 días para solicitar inscripción de escritura constitutiva SRL en RM.", funcionesAsociadas := ["plazoInscripcionEscrituraSRLDiasArt138", "solicitudInscripcionSRLOportunaArt138"] }
  , { unidadId := "art-139", categoria := .regla_determinista, resumen := "Designación de administradores en contrato constitutivo y eficacia registral de su remoción.", funcionesAsociadas := ["remocionAdminSRLEficazArt139"] }
  , { unidadId := "art-140", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-141", categoria := .no_operativa, resumen := "Remisión normativa pura al Capítulo 9, Sección VI sobre funcionarios de fiscalización.", funcionesAsociadas := [] }
  , { unidadId := "art-142", categoria := .no_operativa, resumen := "Remisión supletoria pura a la Sección VI de la Ley.", funcionesAsociadas := [] }
  , { unidadId := "art-144", categoria := .regla_determinista, resumen := "Denominación obligatoria de S.A., exclusión de confusión y sanción por uso indebido de siglas.", funcionesAsociadas := ["denominacionSAValidaArt144"] }
  , { unidadId := "art-145", categoria := .regla_determinista, resumen := "Capacidad civil de fundadores/promotores y capital nominativo exclusivo en sociedades extranjeras.", funcionesAsociadas := ["capacidadFundadorSAValidaArt145"] }
  , { unidadId := "art-146", categoria := .regla_determinista, resumen := "Personalidad jurídica de S.A. desde inscripción en RM, operación con RUC y nulidad de pacto reservado.", funcionesAsociadas := ["constitucionYOperacionSAValidaArt146"] }
  , { unidadId := "art-146-1", categoria := .regla_determinista, resumen := "Mediación y arbitraje en S.A. con aprobación estatutaria unánime del 100 % del capital.", funcionesAsociadas := ["quorumClausulaArbitralSABpsArt146_1", "clausulaArbitralSAValidaArt146_1"] }
  , { unidadId := "art-146-2", categoria := .regla_determinista, resumen := "Causales estatutarias de separación voluntaria en S.A. siguiendo régimen de SRL.", funcionesAsociadas := ["separacionVoluntariaSAValidaArt146_2"] }
  , { unidadId := "art-148", categoria := .definicion, resumen := "Formas de constitución de S.A.: simultánea, sucesiva por suscripción pública y electrónica.", funcionesAsociadas := ["FormaConstitucionSAArt148"] }
  , { unidadId := "art-149", categoria := .definicion, resumen := "Distinción entre fundadores (constitución simultánea) y promotores (constitución sucesiva).", funcionesAsociadas := ["RolConstituyenteSAArt149", "rolCorrespondeAFormaArt149"] }
  , { unidadId := "art-151", categoria := .regla_determinista, resumen := "Presentación de 3 copias notariales y nombramientos al RM o vía electrónica simplificada.", funcionesAsociadas := ["copiasNotarialesRMArt151", "registroEscrituraSAValidoArt151"] }
  , { unidadId := "art-153", categoria := .regla_determinista, resumen := "Contenido obligatorio de escritura pública de convenio de promoción en constitución sucesiva.", funcionesAsociadas := ["escrituraPromocionSACompletaArt153"] }
  , { unidadId := "art-154", categoria := .regla_determinista, resumen := "Inalterabilidad de estatuto y condiciones de promoción antes de autorización definitiva.", funcionesAsociadas := ["modificacionEstatutoPreviaPermitidaArt154"] }
  , { unidadId := "art-155", categoria := .regla_determinista, resumen := "Aprobación por Supercias, inscripción y publicación de escritura de promoción.", funcionesAsociadas := ["promocionPublicaSAAprobadaArt155"] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Junta constitutiva convocada con 8 a 15 días de anticipación y prohibición de voto del aportante.", funcionesAsociadas := ["minDiasConvocatoriaConstitutivaArt156", "maxDiasConvocatoriaConstitutivaArt156", "juntaConstitutivaSAValidaArt156"] }
  , { unidadId := "art-157", categoria := .regla_determinista, resumen := "Mayoría de al menos cuarta parte de suscriptores y capital suscrito en junta constitutiva.", funcionesAsociadas := ["minCuartaParteConstitutivaBpsArt157", "acuerdoJuntaConstitutivaSAValidoArt157"] }
  , { unidadId := "art-158", categoria := .regla_determinista, resumen := "Plazo de 30 días para otorgar escritura definitiva tras junta general constitutiva.", funcionesAsociadas := ["plazoEscrituraDefinitivaDiasArt158", "otorgamientoEscrituraDefinitivaEnPlazoArt158"] }
  , { unidadId := "art-159", categoria := .regla_determinista, resumen := "Nulidad absoluta de S.A. por infracción de requisitos constitutivos esenciales.", funcionesAsociadas := ["constitucionSANulaArt159"] }
  , { unidadId := "art-160", categoria := .regla_determinista, resumen := "Capital autorizado y aumento de suscrito/pagado hasta el tope autorizado sin trámite previo.", funcionesAsociadas := ["aumentoHastaCapitalAutorizadoValidoArt160"] }
  , { unidadId := "art-161", categoria := .regla_determinista, resumen := "Pertinencia de aportes en bienes muebles o inmuebles al género de comercio social.", funcionesAsociadas := ["aporteEspeciePertinenteArt161"] }
  , { unidadId := "art-162", categoria := .regla_derrotable, resumen := "Aportes en especie integrados al 100 % y prescripción de responsabilidad en 5 años.", funcionesAsociadas := ["integracionTotalEspecieBpsArt162", "prescripcionResponsabilidadEspecieAniosArt162", "aporteEspecieSAValidoArt162", "accionResponsabilidadEspecieEnPlazoArt162"] }
  , { unidadId := "art-163", categoria := .regla_determinista, resumen := "Depósito bancario jurado y plazo máximo de 24 meses para integrar capital insoluto.", funcionesAsociadas := ["plazoMaxCapitalInsolutoMesesArt163", "pagoCapitalInsolutoEnPlazoArt163"] }
  , { unidadId := "art-164", categoria := .regla_determinista, resumen := "Prohibición de emitir acciones bajo valor nominal o por monto mayor al capital aportado.", funcionesAsociadas := ["emisionAccionesNominalValidaArt164"] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Perfeccionamiento puro del contrato de suscripción de acciones sin condiciones ni modalidades.", funcionesAsociadas := ["suscripcionAccionesPerfeccionadaArt165"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Boletines de suscripción por duplicado con ocho requisitos legales obligatorios.", funcionesAsociadas := ["boletinSuscripcionCompletoArt166"] }
  , { unidadId := "art-167", categoria := .regla_determinista, resumen := "Certificados provisionales negociables en bolsa con plazo máximo de pago de 2 años.", funcionesAsociadas := ["plazoMaxCertificadoProvisionalAniosArt167", "certificadoProvisionalNegociableValidoArt167"] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Acciones nominativas y prohibición de títulos definitivos hasta pago total (liberadas).", funcionesAsociadas := ["tituloDefinitivoPermitidoArt168"] }
  , { unidadId := "art-169", categoria := .regla_determinista, resumen := "Nulidad de títulos o certificados sin aporte efectivo o anteriores a inscripción registral.", funcionesAsociadas := ["emisionCertificadosValidaArt169"] }
  , { unidadId := "art-170", categoria := .definicion, resumen := "Clasificación de acciones en ordinarias/preferidas y nulidad de interés o dividendo fijo no acumulativo.", funcionesAsociadas := ["ClaseAccionArt170", "preferenciaAccionValidaArt170"] }
  , { unidadId := "art-170-1", categoria := .regla_determinista, resumen := "Consentimiento unánime de accionistas preferidos para suprimir o modificar sus privilegios.", funcionesAsociadas := ["reformaPrivilegiosPreferidasValidaArt170_1"] }
  , { unidadId := "art-170-2", categoria := .regla_determinista, resumen := "Conversión de acciones preferidas a ordinarias con voto unánime de preferidas en circulación.", funcionesAsociadas := ["conversionPreferidasAOrdinariasValidaArt170_2"] }
  , { unidadId := "art-170-3", categoria := .regla_determinista, resumen := "Casos taxativos de voto de acciones preferidas y exclusión de cómputo en quórum.", funcionesAsociadas := ["AsuntoJuntaPreferidasArt170_3", "preferidaComputaEnQuorumYVotoArt170_3"] }
  , { unidadId := "art-170-4", categoria := .regla_determinista, resumen := "Constancia de privilegios al dorso de los títulos de acciones preferidas.", funcionesAsociadas := ["tituloPreferidaValidoArt170_4"] }
  , { unidadId := "art-171", categoria := .regla_determinista, resumen := "Tope máximo de acciones preferidas del 50 % del capital suscrito de la compañía.", funcionesAsociadas := ["topeAccionesPreferidasBpsArt171", "montoAccionesPreferidasValidoArt171"] }
  , { unidadId := "art-172", categoria := .regla_determinista, resumen := "Prohibición de aportaciones recíprocas en acciones de propia emisión.", funcionesAsociadas := ["aportacionCapitalPermitidaArt172"] }
  , { unidadId := "art-173", categoria := .regla_determinista, resumen := "Expedición de títulos en 60 días (simultánea) o 180 días (sucesiva) desde inscripción.", funcionesAsociadas := ["plazoTitulosSimultaneaDiasArt173", "plazoTitulosSucesivaDiasArt173", "expedicionTituloAccionEnPlazoArt173"] }
  , { unidadId := "art-174", categoria := .regla_determinista, resumen := "Reglamento de emisión y pago inicial mínimo de 25 % (1/4) cuando la suscripción es a plazos.", funcionesAsociadas := ["cuotaMinimaSuscripcionPlazosBpsArt174", "pagoInicialSuscripcionValidoArt174"] }
  , { unidadId := "art-175", categoria := .regla_determinista, resumen := "Aumento de capital exige 50 % pagado previo; morosos sin derecho preferente hasta pagar.", funcionesAsociadas := ["minCapitalPagadoParaAumentoBpsArt175", "puedeAumentarCapitalYEjercerPreferenciaArt175"] }
  , { unidadId := "art-176", categoria := .regla_determinista, resumen := "Títulos de acción en castellano con ocho declaraciones obligatorias.", funcionesAsociadas := ["tituloAccionCompletoArt176"] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Extensión en libros talonarios numerados e inscripción en Libro de Acciones y Accionistas.", funcionesAsociadas := ["registroTalonarioYLibroValidoArt177"] }
  , { unidadId := "art-178", categoria := .definicion, resumen := "Atribución de la calidad de accionista y derechos fundamentales al titular legítimo.", funcionesAsociadas := ["calidadAccionistaLegitimoArt178"] }
  , { unidadId := "art-179", categoria := .regla_determinista, resumen := "Indivisibilidad de la acción y designación obligatoria de apoderado común entre copropietarios.", funcionesAsociadas := ["minCopropietariosApoderadoComunArt179", "copropiedadAccionValidaArt179"] }
  , { unidadId := "art-180", categoria := .regla_derrotable, resumen := "Distribución de derechos políticos y ganancias entre nudo propietario y usufructuario.", funcionesAsociadas := ["usufructuarioPercibeGananciasArt180"] }
  , { unidadId := "art-181", categoria := .regla_determinista, resumen := "Suscripción preferente dentro de 30 días desde aviso en portal y certificado en 15 días hábiles.", funcionesAsociadas := ["plazoEjercicioPreferenciaDiasArt181", "plazoEmisionCertificadoPreferenciaDiasArt181", "ejercicioPreferenciaEnPlazoArt181"] }
  , { unidadId := "art-181-1", categoria := .regla_determinista, resumen := "Proporcionalidad y ejercicio por clase (ordinarias/preferidas) del derecho de preferencia.", funcionesAsociadas := ["suscripcionPreferentePorClaseValidaArt181_1"] }
  , { unidadId := "art-181-2", categoria := .regla_derrotable, resumen := "Capitalización simultánea de cuentas patrimoniales por mayoría concurrente salvo refuerzo estatutario.", funcionesAsociadas := ["capitalizacionCuentasPatrimonialesValidaArt181_2"] }
  , { unidadId := "art-181-3", categoria := .regla_derrotable, resumen := "Reconocimiento del derecho de acrecimiento por estatuto o junta general.", funcionesAsociadas := ["derechoAcrecimientoAplicaArt181_3"] }
  , { unidadId := "art-182", categoria := .definicion, resumen := "Modalidades de aumento de capital: nuevas acciones o elevación del valor nominal.", funcionesAsociadas := ["ModalidadAumentoCapitalArt182", "esModalidadAumentoValidaArt182"] }
  , { unidadId := "art-183", categoria := .no_operativa, resumen := "Artículo derogado sin efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-183-1", categoria := .regla_determinista, resumen := "Compensación de créditos con pasivos registrados y consentimiento expreso del acreedor.", funcionesAsociadas := ["aumentoPorCompensacionValidoArt183_1"] }
  , { unidadId := "art-183-2", categoria := .regla_determinista, resumen := "Atribución irrenunciable en estricta prorrata y tributación previa en cuentas patrimoniales.", funcionesAsociadas := ["aumentoCuentasPatrimonialesValidoArt183_2"] }
  , { unidadId := "art-183-3", categoria := .regla_determinista, resumen := "Absorción de pérdidas operacionales con reservas y prohibición de repartir utilidades.", funcionesAsociadas := ["distribucionUtilidadesPermitidaArt183_3"] }
  , { unidadId := "art-184", categoria := .regla_determinista, resumen := "Quórum unánime o mayoritario según fuente en aumento por elevación de valor de acciones.", funcionesAsociadas := ["FuenteElevacionValorArt184", "quorumElevacionValorValidoArt184"] }
  , { unidadId := "art-185", categoria := .regla_determinista, resumen := "Aviso de promoción para suscripción pública de nuevas acciones y sujeción a LMV.", funcionesAsociadas := ["avisoSuscripcionPublicaValidoArt185"] }
  , { unidadId := "art-186", categoria := .regla_determinista, resumen := "Cambio de clase o tipo de acciones exige reforma del contrato social.", funcionesAsociadas := ["cambioTipoAccionesValidoArt186"] }
  , { unidadId := "art-187", categoria := .regla_determinista, resumen := "Propiedad registral en Libro de Acciones y Accionistas y oponibilidad a terceros.", funcionesAsociadas := ["transferenciaOponibleTercerosArt187"] }
  , { unidadId := "art-188", categoria := .regla_determinista, resumen := "Cesión física o electrónica de acciones y autorización del cónyuge en sociedad conyugal.", funcionesAsociadas := ["cesionAccionesConyugalValidaArt188"] }
  , { unidadId := "art-189", categoria := .regla_determinista, resumen := "Inscripción de cesión en 3 días hábiles, multa del 2 % por retardo y prohibición de trabas.", funcionesAsociadas := ["plazoInscripcionTransferenciaDiasArt189", "multaRetardoInscripcionBpsArt189", "inscripcionTransferenciaValidaArt189", "calcularMultaRetardoInscripcionArt189"] }
  , { unidadId := "art-190", categoria := .regla_determinista, resumen := "Transmisión hereditaria de acciones y representación por albacea o administrador común.", funcionesAsociadas := ["representacionAccionesRelictasValidaArt190"] }
  , { unidadId := "art-190-1", categoria := .regla_determinista, resumen := "Partición de acciones relictas ante Notario o Juez Civil e inscripción en el Libro.", funcionesAsociadas := ["particionAccionesRelictasValidaArt190_1"] }
  , { unidadId := "art-191", categoria := .regla_derrotable, resumen := "Nulidad de trabas estatutarias a libre negociación y oponibilidad de pactos a terceros sabedores.", funcionesAsociadas := ["limitacionNegociacionAccionesValidaArt191"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_lc_b2_srl_prohibe_suscripcion_publica_art105 :
    integracionCapitalSRLPermitidaArt105 true = false := by
  rfl

theorem thm_lc_b2_fondo_reserva_srl_alcanza_meta_art109 :
    ∀ (cap fondo util aporte : CentavosUSD),
      fondo.valor * 10000 ≥ cap.valor * 2000 →
      cumpleReservaLegalSRLArt109 cap fondo util aporte = true := by
  intro cap fondo util aporte h
  unfold cumpleReservaLegalSRLArt109 metaFondoReservaSRLBpsArt109
  simp [h]

theorem thm_lc_b2_amortizacion_excede_mitad_invalida_art112 :
    ∀ (acuerdo : Bool) (cap amort : CentavosUSD),
      amort.valor * 10000 > cap.valor * 5000 →
      amortizacionParticipacionesValidaArt112 acuerdo cap amort = false := by
  intro acuerdo cap amort h
  unfold amortizacionParticipacionesValidaArt112 limiteAmortizacionParticipacionesBpsArt112
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  omega

theorem thm_lc_b2_preferidas_no_exceden_mitad_capital_art171 :
    ∀ (cap pref : CentavosUSD),
      pref.valor * 10000 > cap.valor * 5000 →
      montoAccionesPreferidasValidoArt171 cap pref = false := by
  intro cap pref h
  unfold montoAccionesPreferidasValidoArt171 topeAccionesPreferidasBpsArt171
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  omega

theorem thm_lc_b2_aportes_reciprocos_propia_emision_prohibidos_art172 :
    aportacionCapitalPermitidaArt172 true = false := by
  rfl

theorem thm_lc_b2_perdidas_sin_reservas_impiden_dividendos_art183_3 :
    ∀ (perd res : CentavosUSD),
      perd.valor > res.valor →
      distribucionUtilidadesPermitidaArt183_3 perd res = false := by
  intro perd res h
  unfold distribucionUtilidadesPermitidaArt183_3
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_lc_b2_sin_retardo_multa_inscripcion_nula_art189 :
    ∀ (vn : CentavosUSD),
      calcularMultaRetardoInscripcionArt189 vn false = ⟨0⟩ := by
  intro vn
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    declaracionDepositoNumerarioValidaArt103 true true true = true ∧
    declaracionDepositoNumerarioValidaArt103 true false true = false ∧
    aportacionEspecieSRLValidaArt104 true true true = true ∧
    responsabilidadSolidariaAvaluoEspecieArt104 true = true ∧
    integracionCapitalSRLPermitidaArt105 false = true ∧
    certificadoAportacionSRLValidoArt106 true false true = true ∧
    certificadoAportacionSRLValidoArt106 true true true = false ∧
    representacionHerederosSRLValidaArt107 0 false = false ∧
    representacionHerederosSRLValidaArt107 1 false = true ∧
    representacionHerederosSRLValidaArt107 2 false = false ∧
    representacionHerederosSRLValidaArt107 2 true = true ∧
    representacionHerederosSRLValidaArt107 3 false = false ∧
    obligacionAdicionalAdmitidaArt108 .aportacionSuplementariaDinero true true = true ∧
    obligacionAdicionalValidaArt108_1 .prestacionAccesoriaDarBienesNoDinero false false true = true ∧
    obligacionAdicionalValidaArt108_1 .aportacionSuplementariaDinero false false true = false ∧
    inclusionObligacionAdicionalValidaArt108_2 true true false false = true ∧
    responsabilidadConObligacionAdicionalArt108_3 .aportacionSuplementariaDinero ⟨100⟩ ⟨50⟩ = ⟨150⟩ ∧
    responsabilidadConObligacionAdicionalArt108_3 .prestacionAccesoriaNoHacer ⟨100⟩ ⟨50⟩ = ⟨100⟩ ∧
    reformaObligacionAdicionalValidaArt108_3 true false false true = true ∧
    cesionConObligacionAdicionalValidaArt108_4 true true = true ∧
    cesionConObligacionAdicionalValidaArt108_4 true false = false ∧
    cumpleReservaLegalSRLArt109 ⟨10000⟩ ⟨1999⟩ ⟨10000⟩ ⟨499⟩ = false ∧
    cumpleReservaLegalSRLArt109 ⟨10000⟩ ⟨1999⟩ ⟨10000⟩ ⟨500⟩ = true ∧
    cumpleReservaLegalSRLArt109 ⟨10000⟩ ⟨1999⟩ ⟨10000⟩ ⟨501⟩ = true ∧
    cumpleReservaLegalSRLArt109 ⟨10000⟩ ⟨2000⟩ ⟨1000⟩ ⟨0⟩ = true ∧
    cumpleReservaLegalSRLArt109 ⟨10000⟩ ⟨2001⟩ ⟨1000⟩ ⟨0⟩ = true ∧
    tieneDerechoPreferenciaSRLArt110 true false = true ∧
    tieneDerechoPreferenciaSRLArt110 true true = false := by
  decide

example :
    reduccionCapitalSRLPermitidaArt111 .exclusionSocioConDevolucion true = true ∧
    reduccionCapitalSRLPermitidaArt111 .exclusionSocioConDevolucion false = false ∧
    amortizacionParticipacionesValidaArt112 true ⟨10000⟩ ⟨4999⟩ = true ∧
    amortizacionParticipacionesValidaArt112 true ⟨10000⟩ ⟨5000⟩ = true ∧
    amortizacionParticipacionesValidaArt112 true ⟨10000⟩ ⟨5001⟩ = false ∧
    cesionOPrendaParticipacionesValidaArt113 false true false true true = true ∧
    cesionOPrendaParticipacionesValidaArt113 true false false true true = false ∧
    procedeExclusionPorAusenciaArt113_1 false true true false = true ∧
    procedeExclusionPorAusenciaArt113_1 true true true false = false ∧
    puedeSolicitarJuntaSRLArt114 ⟨10000⟩ ⟨999⟩ = false ∧
    puedeSolicitarJuntaSRLArt114 ⟨10000⟩ ⟨1000⟩ = true ∧
    puedeSolicitarJuntaSRLArt114 ⟨10000⟩ ⟨1001⟩ = true ∧
    derechoSocioSRLIntangibleArt114 .accionReintegroPatrimonioSocial false = true ∧
    derechoSocioSRLIntangibleArt114 .accionReintegroPatrimonioSocial true = false ∧
    obligacionesSocioSRLCumplidasArt115 true false = true ∧
    sociaExtranjeraExcluibleSRLArt115 false ⟨1⟩ = false ∧
    sociaExtranjeraExcluibleSRLArt115 false ⟨2⟩ = true ∧
    sociaExtranjeraExcluibleSRLArt115 false ⟨3⟩ = true ∧
    quorumJuntaSRLArt116 true ⟨10000⟩ ⟨5000⟩ 1 false = false ∧
    quorumJuntaSRLArt116 true ⟨10000⟩ ⟨5001⟩ 1 false = true ∧
    quorumJuntaSRLArt116 false ⟨10000⟩ ⟨100⟩ 1 true = true ∧
    resolucionJuntaSRLAprobadaArt117 4 3 1 = true ∧
    resolucionJuntaSRLAprobadaArt117 4 4 2 = false ∧
    apelacionExclusionEnPlazoArt118 false ⟨1⟩ = true ∧
    apelacionExclusionEnPlazoArt118 false ⟨2⟩ = false ∧
    reduccionTrasLaudoEnPlazoArt118 ⟨89⟩ = true ∧
    reduccionTrasLaudoEnPlazoArt118 ⟨90⟩ = true ∧
    reduccionTrasLaudoEnPlazoArt118 ⟨91⟩ = false ∧
    minoriaHabilitadaAccionAdminArt118 ⟨10000⟩ ⟨1999⟩ = false ∧
    minoriaHabilitadaAccionAdminArt118 ⟨10000⟩ ⟨2000⟩ = true ∧
    minoriaHabilitadaAccionAdminArt118 ⟨10000⟩ ⟨2001⟩ = true := by
  decide

example :
    convocatoriaJuntaSRLValidaArt119 ⟨4⟩ true true = false ∧
    convocatoriaJuntaSRLValidaArt119 ⟨5⟩ true true = true ∧
    convocatoriaJuntaSRLValidaArt119 ⟨6⟩ true true = true ∧
    puedePromoverConvocatoriaSRLArt120 ⟨10000⟩ ⟨999⟩ false = false ∧
    puedePromoverConvocatoriaSRLArt120 ⟨10000⟩ ⟨1000⟩ false = true ∧
    puedePromoverConvocatoriaSRLArt120 ⟨10000⟩ ⟨1001⟩ false = true ∧
    representacionEnJuntaSRLValidaArt121 false true false = true ∧
    actaYExpedienteSRLValidosArt122 true true true = true ∧
    actoAdministradorSRLEnFacultadesArt123 false false false false = true ∧
    actoAdministradorSRLEnFacultadesArt123 false true false false = false ∧
    presentacionBalanceSRLOportunaArt124 ⟨59⟩ true = true ∧
    presentacionBalanceSRLOportunaArt124 ⟨60⟩ true = true ∧
    presentacionBalanceSRLOportunaArt124 ⟨61⟩ true = false ∧
    exentoResponsabilidadAdminSRLArt125 true true = true ∧
    incurreFaltaGraveAdminSRLArt126 true false false false = true ∧
    responsabilidadEspecialAdminSRLArt128 .dividendosFicticiosOInventariosFraudulentos = true ∧
    resolucionAdministradoresSRLValidaArt129 2 2 false = false ∧
    resolucionAdministradoresSRLValidaArt129 3 2 false = true ∧
    resolucionAdministradoresSRLValidaArt129 4 3 false = true ∧
    actividadComercialAdminSRLPermitidaArt130 true false = false ∧
    cumpleReporteSociasExtranjerasSRLArt131 true true true ⟨6⟩ = false ∧
    cumpleReporteSociasExtranjerasSRLArt131 true true true ⟨7⟩ = true ∧
    cumpleReporteSociasExtranjerasSRLArt131 true true true ⟨8⟩ = true := by
  decide

example :
    remocionYRenunciaAdminSRLArt133 3 1 ⟨15⟩ true true ⟨30⟩ = false ∧
    remocionYRenunciaAdminSRLArt133 3 2 ⟨15⟩ true true ⟨30⟩ = true ∧
    remocionYRenunciaAdminSRLArt133 4 2 ⟨15⟩ true true ⟨30⟩ = false ∧
    remocionYRenunciaAdminSRLArt133 3 2 ⟨14⟩ true true ⟨30⟩ = true ∧
    remocionYRenunciaAdminSRLArt133 3 2 ⟨16⟩ true true ⟨30⟩ = false ∧
    remocionYRenunciaAdminSRLArt133 3 2 ⟨15⟩ true true ⟨29⟩ = true ∧
    remocionYRenunciaAdminSRLArt133 3 2 ⟨15⟩ true true ⟨31⟩ = false ∧
    minoriaRemocionJudicialSRLHabilitadaArt133 ⟨10000⟩ ⟨999⟩ = false ∧
    minoriaRemocionJudicialSRLHabilitadaArt133 ⟨10000⟩ ⟨1000⟩ = true ∧
    minoriaRemocionJudicialSRLHabilitadaArt133 ⟨10000⟩ ⟨1001⟩ = true ∧
    accionRemocionAdminSRLVigenteArt134 ⟨2⟩ = true ∧
    accionRemocionAdminSRLVigenteArt134 ⟨3⟩ = true ∧
    accionRemocionAdminSRLVigenteArt134 ⟨4⟩ = false ∧
    comisionVigilanciaSRLValidaArt135 9 3 = false ∧
    comisionVigilanciaSRLValidaArt135 10 3 = false ∧
    comisionVigilanciaSRLValidaArt135 11 2 = false ∧
    comisionVigilanciaSRLValidaArt135 11 3 = true ∧
    comisionVigilanciaSRLValidaArt135 11 4 = false ∧
    constitucionYOperacionSRLValidaArt136 true true true false = true ∧
    escrituraConstitucionSRLCompletaArt137 true true true true true = true ∧
    reformaSeparacionVoluntariaSRLValidaArt137_1 ⟨9999⟩ true = false ∧
    reformaSeparacionVoluntariaSRLValidaArt137_1 ⟨10000⟩ true = true ∧
    reformaSeparacionVoluntariaSRLValidaArt137_1 ⟨10001⟩ true = false ∧
    clausulaArbitralSRLValidaArt137_2 ⟨9999⟩ false = false ∧
    clausulaArbitralSRLValidaArt137_2 ⟨10000⟩ false = true ∧
    clausulaArbitralSRLValidaArt137_2 ⟨10001⟩ false = false ∧
    solicitudInscripcionSRLOportunaArt138 ⟨29⟩ true = true ∧
    solicitudInscripcionSRLOportunaArt138 ⟨30⟩ true = true ∧
    solicitudInscripcionSRLOportunaArt138 ⟨31⟩ true = false ∧
    remocionAdminSRLEficazArt139 true true = true := by
  decide

example :
    denominacionSAValidaArt144 true false true = true ∧
    capacidadFundadorSAValidaArt145 true true true = true ∧
    constitucionYOperacionSAValidaArt146 true true false = true ∧
    clausulaArbitralSAValidaArt146_1 true ⟨9999⟩ false = false ∧
    clausulaArbitralSAValidaArt146_1 true ⟨10000⟩ false = true ∧
    clausulaArbitralSAValidaArt146_1 true ⟨10001⟩ false = false ∧
    separacionVoluntariaSAValidaArt146_2 true true = true ∧
    rolCorrespondeAFormaArt149 .simultaneaEnUnSoloActo .fundador = true ∧
    rolCorrespondeAFormaArt149 .sucesivaSuscripcionPublica .promotor = true ∧
    registroEscrituraSAValidoArt151 false 2 true = false ∧
    registroEscrituraSAValidoArt151 false 3 true = true ∧
    registroEscrituraSAValidoArt151 false 4 true = true ∧
    escrituraPromocionSACompletaArt153 true true true true = true ∧
    modificacionEstatutoPreviaPermitidaArt154 false = false ∧
    promocionPublicaSAAprobadaArt155 true true = true ∧
    juntaConstitutivaSAValidaArt156 true ⟨7⟩ false = false ∧
    juntaConstitutivaSAValidaArt156 true ⟨8⟩ false = true ∧
    juntaConstitutivaSAValidaArt156 true ⟨9⟩ false = true ∧
    juntaConstitutivaSAValidaArt156 true ⟨14⟩ false = true ∧
    juntaConstitutivaSAValidaArt156 true ⟨15⟩ false = true ∧
    juntaConstitutivaSAValidaArt156 true ⟨16⟩ false = false ∧
    acuerdoJuntaConstitutivaSAValidoArt157 10000 2499 10000 2500 = false ∧
    acuerdoJuntaConstitutivaSAValidoArt157 10000 2500 10000 2499 = false ∧
    acuerdoJuntaConstitutivaSAValidoArt157 10000 2500 10000 2500 = true ∧
    acuerdoJuntaConstitutivaSAValidoArt157 10000 2501 10000 2501 = true ∧
    otorgamientoEscrituraDefinitivaEnPlazoArt158 ⟨29⟩ false = true ∧
    otorgamientoEscrituraDefinitivaEnPlazoArt158 ⟨30⟩ false = true ∧
    otorgamientoEscrituraDefinitivaEnPlazoArt158 ⟨31⟩ false = false ∧
    constitucionSANulaArt159 false true true = true := by
  decide

example :
    aumentoHastaCapitalAutorizadoValidoArt160 true true ⟨1000⟩ ⟨1000⟩ = true ∧
    aporteEspeciePertinenteArt161 false true = true ∧
    aporteEspecieSAValidoArt162 ⟨9999⟩ true = false ∧
    aporteEspecieSAValidoArt162 ⟨10000⟩ true = true ∧
    aporteEspecieSAValidoArt162 ⟨10001⟩ true = false ∧
    accionResponsabilidadEspecieEnPlazoArt162 ⟨4⟩ = true ∧
    accionResponsabilidadEspecieEnPlazoArt162 ⟨5⟩ = true ∧
    accionResponsabilidadEspecieEnPlazoArt162 ⟨6⟩ = false ∧
    pagoCapitalInsolutoEnPlazoArt163 true ⟨23⟩ = true ∧
    pagoCapitalInsolutoEnPlazoArt163 true ⟨24⟩ = true ∧
    pagoCapitalInsolutoEnPlazoArt163 true ⟨25⟩ = false ∧
    emisionAccionesNominalValidaArt164 ⟨100⟩ ⟨100⟩ ⟨1000⟩ ⟨1000⟩ = true ∧
    suscripcionAccionesPerfeccionadaArt165 true = true ∧
    boletinSuscripcionCompletoArt166 true true true = true ∧
    certificadoProvisionalNegociableValidoArt167 true true ⟨1⟩ = true ∧
    certificadoProvisionalNegociableValidoArt167 true true ⟨2⟩ = true ∧
    certificadoProvisionalNegociableValidoArt167 true true ⟨3⟩ = false ∧
    tituloDefinitivoPermitidoArt168 true true = true ∧
    emisionCertificadosValidaArt169 true true = true ∧
    preferenciaAccionValidaArt170 .preferida false = true ∧
    reformaPrivilegiosPreferidasValidaArt170_1 true true = true ∧
    conversionPreferidasAOrdinariasValidaArt170_2 true true = true ∧
    preferidaComputaEnQuorumYVotoArt170_3 .cambioObjetoSocial true = true ∧
    preferidaComputaEnQuorumYVotoArt170_3 .asuntoOrdinario true = false ∧
    tituloPreferidaValidoArt170_4 true = true ∧
    montoAccionesPreferidasValidoArt171 ⟨10000⟩ ⟨4999⟩ = true ∧
    montoAccionesPreferidasValidoArt171 ⟨10000⟩ ⟨5000⟩ = true ∧
    montoAccionesPreferidasValidoArt171 ⟨10000⟩ ⟨5001⟩ = false := by
  decide

example :
    expedicionTituloAccionEnPlazoArt173 false true ⟨59⟩ = true ∧
    expedicionTituloAccionEnPlazoArt173 false true ⟨60⟩ = true ∧
    expedicionTituloAccionEnPlazoArt173 false true ⟨61⟩ = false ∧
    expedicionTituloAccionEnPlazoArt173 true true ⟨179⟩ = true ∧
    expedicionTituloAccionEnPlazoArt173 true true ⟨180⟩ = true ∧
    expedicionTituloAccionEnPlazoArt173 true true ⟨181⟩ = false ∧
    pagoInicialSuscripcionValidoArt174 true ⟨10000⟩ ⟨2499⟩ = false ∧
    pagoInicialSuscripcionValidoArt174 true ⟨10000⟩ ⟨2500⟩ = true ∧
    pagoInicialSuscripcionValidoArt174 true ⟨10000⟩ ⟨2501⟩ = true ∧
    puedeAumentarCapitalYEjercerPreferenciaArt175 ⟨10000⟩ ⟨4999⟩ false = false ∧
    puedeAumentarCapitalYEjercerPreferenciaArt175 ⟨10000⟩ ⟨5000⟩ false = true ∧
    puedeAumentarCapitalYEjercerPreferenciaArt175 ⟨10000⟩ ⟨5001⟩ false = true ∧
    tituloAccionCompletoArt176 true true true true = true ∧
    registroTalonarioYLibroValidoArt177 true true true = true ∧
    calidadAccionistaLegitimoArt178 true = true ∧
    copropiedadAccionValidaArt179 0 false = false ∧
    copropiedadAccionValidaArt179 1 false = true ∧
    copropiedadAccionValidaArt179 2 false = false ∧
    copropiedadAccionValidaArt179 2 true = true ∧
    copropiedadAccionValidaArt179 3 false = false ∧
    usufructuarioPercibeGananciasArt180 true false = true ∧
    ejercicioPreferenciaEnPlazoArt181 false ⟨29⟩ ⟨15⟩ = true ∧
    ejercicioPreferenciaEnPlazoArt181 false ⟨30⟩ ⟨15⟩ = true ∧
    ejercicioPreferenciaEnPlazoArt181 false ⟨31⟩ ⟨15⟩ = false ∧
    ejercicioPreferenciaEnPlazoArt181 false ⟨30⟩ ⟨14⟩ = true ∧
    ejercicioPreferenciaEnPlazoArt181 false ⟨30⟩ ⟨16⟩ = false := by
  decide

example :
    suscripcionPreferentePorClaseValidaArt181_1 .ordinaria .ordinaria = true ∧
    suscripcionPreferentePorClaseValidaArt181_1 .ordinaria .preferida = false ∧
    capitalizacionCuentasPatrimonialesValidaArt181_2 51 100 false false = true ∧
    derechoAcrecimientoAplicaArt181_3 true false = true ∧
    esModalidadAumentoValidaArt182 .emisionNuevasAcciones = true ∧
    aumentoPorCompensacionValidoArt183_1 true true true = true ∧
    aumentoCuentasPatrimonialesValidoArt183_2 true true = true ∧
    distribucionUtilidadesPermitidaArt183_3 ⟨100⟩ ⟨100⟩ = true ∧
    distribucionUtilidadesPermitidaArt183_3 ⟨101⟩ ⟨100⟩ = false ∧
    quorumElevacionValorValidoArt184 .capitalizacionUtilidades true false = true ∧
    quorumElevacionValorValidoArt184 .capitalizacionReservas false true = true ∧
    avisoSuscripcionPublicaValidoArt185 true true true = true ∧
    cambioTipoAccionesValidoArt186 true = true ∧
    transferenciaOponibleTercerosArt187 true true = true ∧
    cesionAccionesConyugalValidaArt188 true true true = true ∧
    inscripcionTransferenciaValidaArt189 ⟨2⟩ false = true ∧
    inscripcionTransferenciaValidaArt189 ⟨3⟩ false = true ∧
    inscripcionTransferenciaValidaArt189 ⟨4⟩ false = false ∧
    calcularMultaRetardoInscripcionArt189 ⟨10000⟩ true = ⟨200⟩ ∧
    representacionAccionesRelictasValidaArt190 true true false = true ∧
    particionAccionesRelictasValidaArt190_1 true true false true = true ∧
    limitacionNegociacionAccionesValidaArt191 false true true = true := by
  decide

end LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque02
