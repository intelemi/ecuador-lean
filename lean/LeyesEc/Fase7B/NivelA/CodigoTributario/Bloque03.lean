import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.CodigoTributario.Bloque03

Formalización granular en Lean 4.36.0 puro (sin Mathlib) del Bloque 03 del
**Código Orgánico Tributario** (`codigo-tributario`, `102` unidades:
`art-169` a `disposicion-transitoria-unica`, excluyendo unidades ya formalizadas
en el módulo base).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre:
  - Libro Segundo, Título II, Cap. V Sec. 2a. Par. 2o.–Sec. 5a. (Arts. 169–216):
    embargo de créditos (3 días), descerrajamiento (3 días, 2 testigos), prelación,
    tercerías (3 días apelación, 10–30 días título), avalúo y peritos (2/5 días,
    30 días bolsa), remate de inmuebles (3 avisos, 75 % / 50 % en Art. 185 vs.
    2/3 y 1/2 en Art. 188, 15–18 h, 10 % consignación, máx. 5 años, 3 días
    calificación, 15 min / 3 mejoras, 3 días / 48 h / 10 días apelación, 5 días
    saldo), remate de muebles (3 mejoras, 3 pregones cada 1 min, 20 %), venta
    directa (5 días, 24 h, 50 %), prohibiciones (4°/2°) y nulidad (6 meses),
    excepciones a la coactiva (20 días) y queja (20–400 USD).
  - Libro Tercero (Arts. 217–309): jurisdicción contencioso-tributaria, partes,
    trámite de excepciones (5 días), tercerías (48 h, 10 días, 10 días), pago por
    consignación (10 días), conflictos de competencia (48 h), queja judicial (5/5 días,
    40–400 USD), pago indebido/exceso (3 años, 60 días reembolso) y casación.
  - Libro Cuarto y Disposiciones (Arts. 310–364 y DG/DT): principios penales
    tributarios, responsabilidad solidaria, penas (clausura 3 meses, rehabilitación
    1 año, suspensión cargo 30 días), prescripción (3 años acción, 5 años pena),
    faltas reglamentarias (6 %–2 SBU), sumario sancionador (5 días), Gaceta
    Tributaria Digital, baja hasta 1 SBU con mora >= 1 año y Transitoria Única (180 días).
-/

namespace LeyesEc.Fase7B.NivelA.CodigoTributario.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo del Bloque 03 (102/102 unidades)
-- ============================================================================

def slugNorma : String := "codigo-tributario"
def codigoPadre : String := "CodigoTributario"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-169", "art-170", "art-171", "art-172", "art-173", "art-174", "art-175"
  , "art-176", "art-177", "art-178", "art-179", "art-180", "art-181", "art-182"
  , "art-183", "art-184", "art-185", "art-186", "art-187", "art-188", "art-189"
  , "art-190", "art-191", "art-192", "art-193", "art-194", "art-195", "art-196"
  , "art-197", "art-198", "art-199", "art-200", "art-201", "art-202", "art-203"
  , "art-204", "art-205", "art-206", "art-207", "art-208", "art-209", "art-210"
  , "art-211", "art-212", "art-214", "art-216", "art-217", "art-222-a", "art-227"
  , "art-279", "art-286", "art-287", "art-288", "art-289", "art-290", "art-295"
  , "art-297", "art-298", "art-301", "art-302", "art-303", "art-304", "art-305"
  , "art-305-innum-1", "art-306", "art-307", "art-308", "art-309", "art-310"
  , "art-311", "art-312", "art-313", "art-314", "art-315", "art-316", "art-317"
  , "art-321", "art-322", "art-323", "art-329", "art-329-innum-1", "art-329-innum-2"
  , "art-329-innum-4", "art-329-innum-5", "art-329-innum-6", "art-329-innum-7"
  , "art-329-innum-8", "art-338", "art-340", "art-341", "art-348", "art-351"
  , "art-351-innum-1", "art-352", "art-355", "art-362", "art-363", "art-364"
  , "disposicion-general-primera", "disposicion-general-segunda"
  , "disposicion-general-primera-2", "disposicion-transitoria-unica"
  ]

-- ============================================================================
-- 2. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive TipoBienAvaluoArt180 where
  | muebleOrdinario
  | inmueble
  | tituloValorEnBolsa
  deriving DecidableEq, Repr, BEq

inductive CausalVentaDirectaArt200 where
  | semovientesMantenimientoOneroso
  | bienesFungiblesODescomposicion
  | dosSubastasSinPosturasAdmisibles
  | solicitudCoactivadoAValorPericial
  deriving DecidableEq, Repr, BEq

inductive CausalExcepcionCoactivaArt212 where
  | incompetenciaEjecutor
  | ilegitimidadPersoneria
  | inexistenciaObligacionPorLeyOExencion
  | noDeudorNiResponsable
  | extincionObligacionArt37
  | reclamoORecursoPendiente
  | facilidadPagoEnTramiteOVigente
  | demandaContenciosaPresentada
  | duplicacionTitulos
  | nulidadTituloOProcedimiento
  deriving DecidableEq, Repr, BEq

inductive ParteContenciosoTributarioArt227 where
  | actor
  | demandado
  | terceroPerjudicado
  deriving DecidableEq, Repr, BEq

inductive TipoInfraccionTributariaArt315 where
  | contravencion
  | faltaReglamentaria
  deriving DecidableEq, Repr, BEq

inductive PenaTributariaArt323 where
  | multa
  | clausuraEstablecimiento
  | suspensionActividades
  | decomiso
  | incautacionDefinitiva
  | suspensionOCancelacionRegistros
  | suspensionOCancelacionPatentes
  | suspensionODestitucionCargoPublico
  deriving DecidableEq, Repr, BEq

inductive CausalExtincionInfraccionArt338 where
  | muerteInfractor
  | prescripcion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables puras y totales + constantes exactas
-- ============================================================================

/-- Art. 169 COT: responsabilidad solidaria del deudor del coactivado si en `3` días no
    opone objeción admisible o si paga a su acreedor después de notificado el embargo. -/
def plazoObjecionCreditoEmbargadoDiasArt169 : Dias := ⟨3⟩

def responsabilidadSolidariaDeudorCreditoArt169
    (notificadoRetencion opusoObjecionAdmisible : Bool)
    (diasParaObjecion : Dias) (pagoAlAcreedorTrasNotif : Bool) : Bool :=
  notificadoRetencion &&
  (pagoAlAcreedorTrasNotif ||
   !opusoObjecionAdmisible ||
   decide (diasParaObjecion.valor > plazoObjecionCreditoEmbargadoDiasArt169.valor))

/-- Art. 170 COT: obligación de autoridades civiles y fuerza pública de prestar auxilio. -/
def auxilioFuerzaPublicaObligatorioArt170 (solicitadoPorRecaudador : Bool) : Bool :=
  solicitadoPorRecaudador

/-- Art. 171 COT: descerrajamiento con orden de allanamiento; apertura de cofres sellados dentro
    de `3` días ante ejecutor, secretario, alguacil, depositario y `2` testigos si no acude deudor. -/
def plazoAperturaMueblesSelladosDiasArt171 : Dias := ⟨3⟩
def numTestigosAperturaCofresArt171 : Nat := 2

def descerrajamientoYAperturaValidosArt171
    (ordenAllanamiento requiereAperturaCofres : Bool) (diasApertura : Dias)
    (acudioDeudor : Bool) (numTestigos : Nat) : Bool :=
  ordenAllanamiento &&
  (!requiereAperturaCofres ||
   (decide (diasApertura.valor ≤ plazoAperturaMueblesSelladosDiasArt171.valor) &&
    (acudioDeudor || decide (numTestigos ≥ numTestigosAperturaCofresArt171))))

/-- Art. 172 COT: embargo coactivo prevalece sobre medidas judiciales si crédito tiene
    preferencia Art. 57; en otro caso procede tercería coadyuvante en sede judicial. -/
def prelacionEmbargoCoactivoSobreJudicialArt172 (tienePreferenciaArt57 : Bool) : Bool :=
  tienePreferenciaArt57

/-- Art. 173 COT: subsistencia de medidas judiciales hasta ejecutoria de adjudicación en remate,
    momento en el que quedan canceladas. -/
def subsistenciaYCancelacionMedidasJudicialesArt173
    (remateYAutoAdjudicacionEjecutoriado : Bool) : Bool :=
  remateYAutoAdjudicacionEjecutoriado

/-- Art. 174 COT: embargo coactivo previo de una administración no se cancela por embargo
    coactivo posterior de otra administración tributaria. -/
def embargoCoactivoPrevioNoSeCancelaPorOtraAdminArt174 (embargoPrevioVigente : Bool) : Bool :=
  embargoPrevioVigente

/-- Art. 175 COT: pago a terceristas coadyuvantes particulares con sobrante del remate. -/
def terceriaCoadyuvanteParticularProcedeArt175
    (desdeEmbargoAntesRemate adjuntoTitulo consintioDeudorPorEscrito sinTerceristasTributarios : Bool) : Bool :=
  desdeEmbargoAntesRemate && adjuntoTitulo && consintioDeudorPorEscrito && sinTerceristasTributarios

/-- Art. 176 COT: apelación ante Tribunal Distrital de lo Fiscal dentro de `3` días sobre
    resolución de preferencia de créditos. -/
def plazoApelacionPreferenciaCreditosDiasArt176 : Dias := ⟨3⟩

def apelacionPreferenciaCreditosEnPlazoArt176 (diasDesdeNotif : Dias) : Bool :=
  decide (diasDesdeNotif.valor ≤ plazoApelacionPreferenciaCreditosDiasArt176.valor)

/-- Art. 177 COT: tercería excluyente de dominio con título o protesta jurada en plazo no menor
    de `10` días ni mayor de `30` días. -/
def plazoMinPresentacionTituloTerceriaDiasArt177 : Dias := ⟨10⟩
def plazoMaxPresentacionTituloTerceriaDiasArt177 : Dias := ⟨30⟩

def terceriaExcluyenteAdmisibleArt177
    (presentaTituloInicial protestoConJuramento : Bool) (plazoConcedidoDias : Dias) : Bool :=
  presentaTituloInicial ||
  (protestoConJuramento &&
   decide (plazoConcedidoDias.valor ≥ plazoMinPresentacionTituloTerceriaDiasArt177.valor &&
           plazoConcedidoDias.valor ≤ plazoMaxPresentacionTituloTerceriaDiasArt177.valor))

/-- Art. 178 COT: suspensión de coactiva por tercería excluyente con título (salvo embargo de otros
    bienes o supuesto de Ley Defensa Derechos Laborales sin orden judicial). -/
def suspendeCoactivaPorTerceriaExcluyenteArt178
    (presentoTitulo ejecutorEmbargoOtrosBienes esEmbargoDerechosLaborales ordenSuspensionTribunal : Bool) : Bool :=
  if esEmbargoDerechosLaborales then ordenSuspensionTribunal
  else presentoTitulo && !ejecutorEmbargoOtrosBienes

/-- Art. 179 COT: efectos de aceptación (cancelación y restitución) o rechazo (costas e
    intereses al postor preferente) de tercería excluyente. -/
def efectoResolucionTerceriaExcluyenteArt179 (aceptada : Bool) : Bool :=
  !aceptada

/-- Art. 180 COT: reglas de piso mínimo de avalúo pericial según tipo de bien. -/
def avaluoPericialValidoArt180
    (tipo : TipoBienAvaluoArt180)
    (avaluoPericialCentavos pisoMunicipalOBolsaCentavos : CentavosUSD)
    (impugnacionJustificada : Bool) : Bool :=
  match tipo with
  | .muebleOrdinario => true
  | .inmueble =>
    impugnacionJustificada || decide (avaluoPericialCentavos.valor ≥ pisoMunicipalOBolsaCentavos.valor)
  | .tituloValorEnBolsa =>
    decide (avaluoPericialCentavos.valor ≥ pisoMunicipalOBolsaCentavos.valor)

/-- Art. 181 COT: nominación de perito del coactivado dentro de `2` días y presentación de
    informe en plazo no mayor de `5` días, salvo casos especiales. -/
def plazoNominacionPeritoCoactivadoDiasArt181 : Dias := ⟨2⟩
def plazoMaxInformePericialDiasArt181 : Dias := ⟨5⟩

def designacionEInformePericialValidoArt181
    (coactivadoNominoPerito : Bool) (diasNominacion diasInforme : Dias) (esCasoEspecial : Bool) : Bool :=
  (!coactivadoNominoPerito || decide (diasNominacion.valor ≤ plazoNominacionPeritoCoactivadoDiasArt181.valor)) &&
  (esCasoEspecial || decide (diasInforme.valor ≤ plazoMaxInformePericialDiasArt181.valor))

/-- Art. 182 COT: resolución de discordia pericial con tercer perito sin vinculación obligatoria. -/
def resolucionDiscordiaPericialValidaArt182
    (designoTercerPerito adoptoInformeOPromedioAcordeMercado : Bool) : Bool :=
  designoTercerPerito && adoptoInformeOPromedioAcordeMercado

/-- Art. 183 COT: negociación en Bolsa de bonos/valores; si no se vende en `30` días, remate común. -/
def plazoVentaBolsaValoresDiasArt183 : Dias := ⟨30⟩

def procedeRemateComunValoresArt183
    (permitidaCancelacionDirecta vendidoEnBolsa : Bool) (diasEnBolsa : Dias) : Bool :=
  !permitidaCancelacionDirecta && !vendidoEnBolsa &&
  decide (diasEnBolsa.valor ≥ plazoVentaBolsaValoresDiasArt183.valor)

/-- Art. 184 COT: avisos de remate/subasta/venta directa por `3` veces en días distintos sin
    hacer constar el nombre del deudor. -/
def numPublicacionesAvisoRemateArt184 : Nat := 3

def avisoRemateValidoArt184
    (numPublicaciones : Nat) (diasDistintos incluyeNombreDeudor describeBienesYAvaluo : Bool) : Bool :=
  decide (numPublicaciones ≥ numPublicacionesAvisoRemateArt184) &&
  diasDistintos && !incluyeNombreDeudor && describeBienesYAvaluo

/-- Art. 185 COT: base de posturas `75 %` (`7500` bps) en primer señalamiento y `50 %` (`5000` bps)
    en segundo señalamiento. -/
def basePrimerSenalamientoBpsArt185 : PuntosBase := ⟨7500⟩
def baseSegundoSenalamientoBpsArt185 : PuntosBase := ⟨5000⟩

def baseMinimaPosturaArt185 (esSegundoSenalamiento : Bool) (avaluoCentavos : CentavosUSD) : CentavosUSD :=
  let bps := if esSegundoSenalamiento then baseSegundoSenalamientoBpsArt185 else basePrimerSenalamientoBpsArt185
  ⟨aplicarPuntosBase avaluoCentavos.valor bps⟩

/-- Art. 186 COT: presentación de ofertas de remate de inmuebles/naves/aeronaves/maquinaria
    industrial de `15` a `18` horas ante Secretario de la coactiva. -/
def horaInicioOfertasRemateArt186 : Horas := ⟨15⟩
def horaFinOfertasRemateArt186 : Horas := ⟨18⟩

def ofertaEnHorarioRemateArt186 (horaPresentacion : Horas) (anteSecretario : Bool) : Bool :=
  anteSecretario &&
  decide (horaPresentacion.valor ≥ horaInicioOfertasRemateArt186.valor &&
          horaPresentacion.valor ≤ horaFinOfertasRemateArt186.valor)

/-- Art. 187 COT: requisitos formales de la postura escrita (la falta de domicilio no la anula). -/
def posturaEscritaValidaArt187
    (nombreYApellido valorYFormaPago firmaPostor : Bool) : Bool :=
  nombreYApellido && valorYFormaPago && firmaPostor

/-- Art. 188 COT: admisibilidad de postura en remate: consignación >= `10 %` (`1000` bps) de
    la oferta; oferta >= `2/3` del avalúo en 1er señalamiento o >= `1/2` en 2do señalamiento;
    plazo máximo `5` años. (Nota: coexiste con la base del 75 % del Art. 185). -/
def consignacionMinPosturaBpsArt188 : PuntosBase := ⟨1000⟩
def plazoMaxPagoPosturaAniosArt188 : Anios := ⟨5⟩

def posturaAdmisibleArt188
    (esSegundoSenalamiento : Bool)
    (avaluoCentavos ofertaCentavos consignadoCentavos : CentavosUSD)
    (plazoPagoAnios : Anios) : Bool :=
  let minConsignacion := aplicarPuntosBase ofertaCentavos.valor consignacionMinPosturaBpsArt188
  let cumplePiso :=
    if !esSegundoSenalamiento then ofertaCentavos.valor * 3 ≥ avaluoCentavos.valor * 2
    else ofertaCentavos.valor * 2 ≥ avaluoCentavos.valor
  cumplePiso &&
  decide (consignadoCentavos.valor ≥ minConsignacion) &&
  decide (plazoPagoAnios.valor ≤ plazoMaxPagoPosturaAniosArt188.valor)

/-- Art. 189 COT: examen y calificación de posturas dentro de `3` días posteriores al remate. -/
def plazoCalificacionPosturasDiasArt189 : Dias := ⟨3⟩

def calificacionPosturasEnPlazoArt189 (diasDesdeRemate : Dias) : Bool :=
  decide (diasDesdeRemate.valor ≤ plazoCalificacionPosturasDiasArt189.valor)

/-- Art. 190 COT: subasta entre postores admitidos: `15` minutos para mejorar ofertas hasta `3`
    veces consecutivas. -/
def duracionMejoraSubastaMinutosArt190 : Nat := 15
def maxMejorasConsecutivasArt190 : Nat := 3

def intervencionSubastaValidaArt190 (minutosTranscurridos mejorasRealizadas : Nat) : Bool :=
  decide (minutosTranscurridos ≤ duracionMejoraSubastaMinutosArt190 &&
          mejorasRealizadas ≤ maxMejorasConsecutivasArt190)

/-- Art. 191 COT: mejor postura en `3` días; apelación en `3` días; concesión y remisión en
    `48` horas cada una; resolución del Tribunal dentro de `10` días. -/
def plazoResolucionMejorPosturaDiasArt191 : Dias := ⟨3⟩
def plazoApelacionPosturaDiasArt191 : Dias := ⟨3⟩
def plazoConcesionYRemisionHorasArt191 : Horas := ⟨48⟩
def plazoResolucionTribunalPosturaDiasArt191 : Dias := ⟨10⟩

def tramiteCalificacionYApelacionPosturaArt191
    (diasResolucionPostura diasApelacion : Dias)
    (horasConcesion horasRemision : Horas)
    (diasResolucionTribunal : Dias) : Bool :=
  decide (diasResolucionPostura.valor ≤ plazoResolucionMejorPosturaDiasArt191.valor &&
          diasApelacion.valor ≤ plazoApelacionPosturaDiasArt191.valor &&
          horasConcesion.valor ≤ plazoConcesionYRemisionHorasArt191.valor &&
          horasRemision.valor ≤ plazoConcesionYRemisionHorasArt191.valor &&
          diasResolucionTribunal.valor ≤ plazoResolucionTribunalPosturaDiasArt191.valor)

/-- Art. 192 COT: consignación del saldo de contado por postor preferente dentro de `5` días. -/
def plazoConsignacionSaldoPostorDiasArt192 : Dias := ⟨5⟩

def consignacionPostorEnPlazoArt192 (diasDesdeDisposicion : Dias) : Bool :=
  decide (diasDesdeDisposicion.valor ≤ plazoConsignacionSaldoPostorDiasArt192.valor)

/-- Art. 193 COT: adjudicación libre de gravámenes tras consignación del valor de contado y
    constitución de hipoteca/prenda por saldo a plazo con interés máximo Art. 21. -/
def adjudicacionYGravamenValidoArt193
    (consignoContado tieneSaldoAPlazo inscribioHipotecaOPrenda : Bool) : Bool :=
  consignoContado && (!tieneSaldoAPlazo || inscribioHipotecaOPrenda)

/-- Art. 194 COT: monto de responsabilidad del postor fallido por quiebra del remate. -/
def responsabilidadQuiebraRemateArt194
    (precioOfrecidoCentavos precioSiguientePostorCentavos : CentavosUSD) : CentavosUSD :=
  ⟨precioOfrecidoCentavos.valor - precioSiguientePostorCentavos.valor⟩

/-- Art. 195 COT: validez de subasta pública de bienes muebles al mejor postor y de contado. -/
def subastaMueblesModalidadValidaArt195 (deContado constabaModalidadEnAvisos : Bool) : Bool :=
  deContado && constabaModalidadEnAvisos

/-- Art. 196 COT: subasta de muebles: mejora hasta `3` veces; última postura pregonada `3` veces
    con intervalos de `1` minuto. -/
def maxMejorasMueblesArt196 : Nat := 3
def pregonesCierreMueblesArt196 : Nat := 3
def intervaloPregonMinutosArt196 : Nat := 1

def cierreSubastaMueblesValidoArt196
    (mejorasRealizadas pregonesUltimaPostura intervaloMinutos : Nat) : Bool :=
  decide (mejorasRealizadas ≤ maxMejorasMueblesArt196 &&
          pregonesUltimaPostura == pregonesCierreMueblesArt196 &&
          intervaloMinutos == intervaloPregonMinutosArt196)

/-- Art. 197 COT: capacidad de postor en subasta de muebles y consignación mínima del `20 %`
    (`2000` bps) de la base inicial del remate. -/
def consignacionMinSubastaMueblesBpsArt197 : PuntosBase := ⟨2000⟩

def postorSubastaMueblesAdmisibleArt197
    (mayorEdadCapaz noProhibidoArt206 : Bool)
    (baseInicialCentavos consignadoCentavos : CentavosUSD) : Bool :=
  let minConsignar := aplicarPuntosBase baseInicialCentavos.valor consignacionMinSubastaMueblesBpsArt197
  mayorEdadCapaz && noProhibidoArt206 && decide (consignadoCentavos.valor ≥ minConsignar)

/-- Art. 198 COT: pago inmediato del saldo en subasta de muebles; si desiste se adjudica al
    siguiente postor imputando la diferencia a la suma consignada. -/
def adjudicacionSubastaMueblesArt198
    (pagoSaldoEnElActo devolvioAOtrosPostores : Bool) : Bool :=
  pagoSaldoEnElActo && devolvioAOtrosPostores

/-- Art. 199 COT: acta de subasta inscrita como título de propiedad cancelando gravámenes previos. -/
def tituloPropiedadSubastaMueblesArt199 (copiaCertificadaInscrita : Bool) : Bool :=
  copiaCertificadaInscrita

/-- Art. 200 COT: causales de venta directa fuera de subasta; en num. 4 exige valor no menor al
    avalúo pericial y destino al pago tributario. -/
def procedeVentaDirectaArt200
    (causal : CausalVentaDirectaArt200)
    (precioVentaCentavos avaluoPericialCentavos : CentavosUSD) : Bool :=
  match causal with
  | .solicitudCoactivadoAValorPericial =>
    decide (precioVentaCentavos.valor ≥ avaluoPericialCentavos.valor)
  | _ => true

/-- Art. 201 COT: comunicación a instituciones preferentes con `5` días para manifestar interés. -/
def plazoInteresInstitucionesVentaDirectaDiasArt201 : Dias := ⟨5⟩

def ventaDirectaPreferenteEnPlazoArt201
    (deContado enOrdenPreferencia : Bool) (diasRespuesta : Dias) : Bool :=
  deContado && enOrdenPreferencia &&
  decide (diasRespuesta.valor ≤ plazoInteresInstitucionesVentaDirectaDiasArt201.valor)

/-- Art. 202 COT: venta directa a particulares tras desinterés institucional, con depósito del
    saldo en `24` horas. -/
def plazoDepositoSaldoVentaDirectaHorasArt202 : Horas := ⟨24⟩

def ventaDirectaParticularesEnPlazoArt202 (horasDeposito : Horas) : Bool :=
  decide (horasDeposito.valor ≤ plazoDepositoSaldoVentaDirectaHorasArt202.valor)

/-- Art. 203 COT: imputación de hasta el `50 %` (`5000` bps) del avalúo a la deuda tributaria
    cuando no existen interesados en compra directa. -/
def imputacionMaxAvaluoDeudaBpsArt203 : PuntosBase := ⟨5000⟩

def imputacionBienSinPostoresValidaArt203
    (avaluoCentavos montoImputadoCentavos : CentavosUSD) : Bool :=
  let maxImputable := aplicarPuntosBase avaluoCentavos.valor imputacionMaxAvaluoDeudaBpsArt203
  decide (montoImputadoCentavos.valor ≤ maxImputable)

/-- Art. 204 COT: procedencia del segundo señalamiento para remate. -/
def procedeSegundoSenalamientoArt204
    (sinPostoresEnPrimero posturasInadmisiblesEnPrimero : Bool) : Bool :=
  sinPostoresEnPrimero || posturasInadmisiblesEnPrimero

/-- Art. 205 COT: liberación de bienes pagando deuda, intereses y costas antes del cierre. -/
def puedeLiberarBienesArt205 (antesCierreRemateOSubasta pagoTotalDeudaInteresesCostas : Bool) : Bool :=
  antesCierreRemateOSubasta && pagoTotalDeudaInteresesCostas

/-- Art. 206 COT: prohibición de adquirir bienes en remate/subasta para intervinientes,
    funcionarios, abogados, cónyuges/convivientes y parientes hasta `4to` grado consanguinidad y
    `2do` afinidad (salvo terceristas coadyuvantes). -/
def maxGradoConsanguinidadProhibidoRemateArt206 : Nat := 4
def maxGradoAfinidadProhibidoRemateArt206 : Nat := 2

def prohibidoAdquirirEnRemateArt206
    (esIntervinienteOFuncionario esTerceristaCoadyuvante conyugeOConviviente : Bool)
    (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  if esTerceristaCoadyuvante then false
  else
    let parienteProhibido :=
      (gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxGradoConsanguinidadProhibidoRemateArt206) ||
      (gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxGradoAfinidadProhibidoRemateArt206)
    esIntervinienteOFuncionario || conyugeOConviviente || parienteProhibido

/-- Art. 207 COT: nulidad de remate (causales 1–4); acción directa en caso 4 dentro de `6` meses. -/
def plazoAccionNulidadRemateCaso4MesesArt207 : Meses := ⟨6⟩

def procedeNulidadRemateArt207
    (esCaso4RematistaProhibido otroPostorAdmitido : Bool)
    (mesesDesdeRemate : Meses) (juntoConApelacionArt191 : Bool) : Bool :=
  if esCaso4RematistaProhibido then
    !otroPostorAdmitido && decide (mesesDesdeRemate.valor ≤ plazoAccionNulidadRemateCaso4MesesArt207.valor)
  else juntoConApelacionArt191

/-- Art. 208 COT: derecho preferente de adjudicación de acreedores tributarios antes de
    ejecutoria de calificación o cierre de subasta. -/
def adjudicacionPreferenteAcreedorValidaArt208 (oportunaAntesEjecutoriaOCierre : Bool) : Bool :=
  oportunaAntesEjecutoriaOCierre

/-- Art. 209 COT: apelación ante Tribunal sobre entrega material de bienes dentro de `3` días. -/
def plazoApelacionEntregaRemateDiasArt209 : Dias := ⟨3⟩

def apelacionEntregaRemateEnPlazoArt209 (diasDesdeNotif : Dias) : Bool :=
  decide (diasDesdeNotif.valor ≤ plazoApelacionEntregaRemateDiasArt209.valor)

/-- Art. 210 COT: costas de recaudación a cargo del coactivado. -/
def costasRecaudacionACargoCoactivadoArt210 (reguladasConformeLey : Bool) : Bool :=
  reguladasConformeLey

/-- Art. 211 COT: imputación del producto del remate conforme Arts. 47 y 48. -/
def imputacionProductoRemateValidaArt211 (aplicaArts47y48 : Bool) : Bool :=
  aplicaArts47y48

/-- Art. 212 COT: admisibilidad taxativa de las 10 excepciones a la ejecución coactiva. -/
def excepcionCoactivaAdmisibleArt212 (c : CausalExcepcionCoactivaArt212) : Bool :=
  match c with
  | .incompetenciaEjecutor => true
  | .ilegitimidadPersoneria => true
  | .inexistenciaObligacionPorLeyOExencion => true
  | .noDeudorNiResponsable => true
  | .extincionObligacionArt37 => true
  | .reclamoORecursoPendiente => true
  | .facilidadPagoEnTramiteOVigente => true
  | .demandaContenciosaPresentada => true
  | .duplicacionTitulos => true
  | .nulidadTituloOProcedimiento => true

/-- Art. 214 COT: interposición de demanda de excepciones dentro de `20` días desde día hábil
    siguiente a notificación del auto de pago. -/
def plazoExcepcionesCoactivaDiasArt214 : Dias := ⟨20⟩

def demandaExcepcionesEnPlazoArt214 (diasHabilesDesdeNotif : Dias) : Bool :=
  decide (diasHabilesDesdeNotif.valor ≤ plazoExcepcionesCoactivaDiasArt214.valor)

/-- Art. 216 COT: queja por negativa o retardo en excepciones: multa de `20` a `400` USD o
    destitución por reincidencia. -/
def multaMinQuejaEjecutorUSDArt216 : DolaresUSD := ⟨20⟩
def multaMaxQuejaEjecutorUSDArt216 : DolaresUSD := ⟨400⟩

def sancionQuejaEjecutorValidaArt216
    (infraccionEjecutor reincidencia destitucion : Bool) (multaUSD : DolaresUSD) : Bool :=
  if !infraccionEjecutor then decide (multaUSD.valor == 0 && !destitucion)
  else if reincidencia then destitucion
  else decide (multaUSD.valor ≥ multaMinQuejaEjecutorUSDArt216.valor &&
               multaUSD.valor ≤ multaMaxQuejaEjecutorUSDArt216.valor)

/-- Art. 227 COT: identificación de parte procesal contencioso-tributaria. -/
def esParteContenciosaValidaArt227 (p : ParteContenciosoTributarioArt227) : Bool :=
  match p with
  | .actor => true
  | .demandado => true
  | .terceroPerjudicado => true

/-- Art. 279 COT: remisión por el ejecutor de copia del proceso coactivo y excepciones al
    Tribunal dentro de `5` días. -/
def plazoRemisionExcepcionesTribunalDiasArt279 : Dias := ⟨5⟩

def remisionExcepcionesEnPlazoArt279 (diasParaRemitir : Dias) : Bool :=
  decide (diasParaRemitir.valor ≤ plazoRemisionExcepcionesTribunalDiasArt279.valor)

/-- Art. 286 COT: remisión de tercería excluyente al Tribunal dentro de `48` horas. -/
def plazoRemisionTerceriaHorasArt286 : Horas := ⟨48⟩

def remisionTerceriaEnPlazoArt286 (horasParaRemitir : Horas) : Bool :=
  decide (horasParaRemitir.valor ≤ plazoRemisionTerceriaHorasArt286.valor)

/-- Art. 287 COT: contestación de la demanda de tercería excluyente por coactivado en `10` días. -/
def plazoContestacionTerceriaDiasArt287 : Dias := ⟨10⟩

def contestacionTerceriaEnPlazoArt287 (diasContestacion : Dias) : Bool :=
  decide (diasContestacion.valor ≤ plazoContestacionTerceriaDiasArt287.valor)

/-- Art. 288 COT: término probatorio en tercería excluyente por el plazo de `10` días. -/
def terminoPruebaTerceriaDiasArt288 : Dias := ⟨10⟩

def terminoPruebaTerceriaValidoArt288 (hayHechosQueJustificar : Bool) (diasPrueba : Dias) : Bool :=
  !hayHechosQueJustificar || decide (diasPrueba.valor ≤ terminoPruebaTerceriaDiasArt288.valor)

/-- Art. 289 COT: comisión de sustanciación de tercería o diligencias a juez civil ordinario
    donde se hallen los bienes. -/
def comisionJuezCivilTerceriaValidaArt289 (juezLugarDeLosBienes : Bool) : Bool :=
  juezLugarDeLosBienes

/-- Art. 290 COT: pago por consignación ante negativa del recaudador y depósito judicial. -/
def pagoPorConsignacionValidoArt290
    (negativaRecaudador depositoCuentaJudicatura adjuntoComprobante : Bool) : Bool :=
  negativaRecaudador && depositoCuentaJudicatura && adjuntoComprobante

/-- Art. 295 COT: consignación ante pretensión simultánea de dos o más administraciones y
    plazo de `10` días para contestación. -/
def plazoContestacionConsignacionDobleDiasArt295 : Dias := ⟨10⟩

def contestacionConsignacionDobleEnPlazoArt295
    (variasAdminsPretendenTributo : Bool) (diasContestacion : Dias) : Bool :=
  variasAdminsPretendenTributo &&
  decide (diasContestacion.valor ≤ plazoContestacionConsignacionDobleDiasArt295.valor)

/-- Art. 297 COT: exención de cobro de intereses desde la demanda de pago por consignación. -/
def devengaInteresesConsignacionArt297 (desdePresentacionDemandaConsignacion : Bool) : Bool :=
  !desdePresentacionDemandaConsignacion

/-- Art. 301 COT: remisión de actuaciones en conflictos de competencia dentro de `48` horas. -/
def plazoRemisionConflictoCompetenciaHorasArt301 : Horas := ⟨48⟩

def remisionConflictoCompetenciaEnPlazoArt301 (horasRemision : Horas) : Bool :=
  decide (horasRemision.valor ≤ plazoRemisionConflictoCompetenciaHorasArt301.valor)

/-- Art. 302 COT: queja judicial con traslado por `5` días y resolución en `5` días. -/
def plazoAudienciaQuejaJudicialDiasArt302 : Dias := ⟨5⟩
def plazoResolucionQuejaJudicialDiasArt302 : Dias := ⟨5⟩

def tramiteQuejaJudicialEnPlazoArt302 (diasAudiencia diasResolucion : Dias) : Bool :=
  decide (diasAudiencia.valor ≤ plazoAudienciaQuejaJudicialDiasArt302.valor &&
          diasResolucion.valor ≤ plazoResolucionQuejaJudicialDiasArt302.valor)

/-- Art. 303 COT: requisitos formales del escrito de queja judicial. -/
def escritoQuejaJudicialCompletoArt303
    (nombresYCedula identificacionReclamo actoUOmision firmaYDomicilioJudicial : Bool) : Bool :=
  nombresYCedula && identificacionReclamo && actoUOmision && firmaYDomicilioJudicial

/-- Art. 304 COT: sanción por queja judicial infundada: multa de `40` a `400` USD. -/
def multaMinQuejaInfundadaUSDArt304 : DolaresUSD := ⟨40⟩
def multaMaxQuejaInfundadaUSDArt304 : DolaresUSD := ⟨400⟩

def sancionQuejaInfundadaValidaArt304 (quejaInfundada : Bool) (multaUSD : DolaresUSD) : Bool :=
  if !quejaInfundada then decide (multaUSD.valor == 0)
  else decide (multaUSD.valor ≥ multaMinQuejaInfundadaUSDArt304.valor &&
               multaUSD.valor ≤ multaMaxQuejaInfundadaUSDArt304.valor)

/-- Art. 305 COT: prescripción de la acción de pago indebido o en exceso en `3` años desde el pago. -/
def prescripcionPagoIndebidoAniosArt305 : Anios := ⟨3⟩

def accionPagoIndebidoEnPlazoArt305
    (aniosDesdePago : Anios) (interrumpidaPorReclamoODemanda : Bool) : Bool :=
  interrumpidaPorReclamoODemanda || decide (aniosDesdePago.valor ≤ prescripcionPagoIndebidoAniosArt305.valor)

/-- Art. 305 inn. 1 COT: devolución de oficio en acto resolutivo si no pasaron más de `3` años
    desde el pago a la presentación de la acción o recurso. -/
def plazoMaxDevolucionOficioAniosArt305_1 : Anios := ⟨3⟩

def procedeDevolucionOficioImpugnacionArt305_1
    (valoresAFavorDeDiferencias : Bool) (aniosEntrePagoYRecurso : Anios) : Bool :=
  valoresAFavorDeDiferencias &&
  decide (aniosEntrePagoYRecurso.valor ≤ plazoMaxDevolucionOficioAniosArt305_1.valor)

/-- Art. 306 COT: procedencia de reclamo administrativo de pago indebido o en exceso. -/
def procedeReclamoAdminPagoIndebidoArt306
    (pagoPorActoErroneoNoReclamado pagoObligacionInexistente : Bool) : Bool :=
  pagoPorActoErroneoNoReclamado || pagoObligacionInexistente

/-- Art. 307 COT: procedencia de acción directa de pago indebido ante Tribunal cuando el pago
    se realizó después de dictada la resolución administrativa del reclamo. -/
def procedeAccionDirectaPagoIndebidoArt307 (pagoPosteriorAResolucionAdmin : Bool) : Bool :=
  pagoPosteriorAResolucionAdmin

/-- Art. 308 COT: reembolso tras aceptación en término máximo de `60` días desde ejecutoria;
    compensación directa si no se emite nota de crédito. -/
def terminoMaxReembolsoPagoIndebidoDiasArt308 : Dias := ⟨60⟩

def reembolsoOCompensacionValidaArt308
    (emitioNotaOCheque : Bool) (diasDesdeEjecutoria : Dias) (compensaDirectoEnDeclaracion : Bool) : Bool :=
  if emitioNotaOCheque then decide (diasDesdeEjecutoria.valor ≤ terminoMaxReembolsoPagoIndebidoDiasArt308.valor)
  else compensaDirectoEnDeclaracion

/-- Art. 310 COT: supletoriedad del derecho penal común solo a falta de disposición tributaria. -/
def aplicaDerechoPenalComunSupletorioArt310 (existeDisposicionTributariaExpresa : Bool) : Bool :=
  !existeDisposicionTributariaExpresa

/-- Art. 311 COT: irretroactividad punitiva salvo norma más benigna o prescripción más breve. -/
def aplicaNormaPunitivaRetroactivaArt311
    (suprimeInfraccion penaMasBenigna prescripcionMasBreve : Bool) : Bool :=
  suprimeInfraccion || penaMasBenigna || prescripcionMasBreve

/-- Art. 312 COT: presunción de derecho de conocimiento de ley penal tributaria y salvedad. -/
def excusableDesconocimientoPenalTributarioArt312
    (errorCulpaODoloPorInstruccionExpresa : Bool) : Bool :=
  errorCulpaODoloPorInstruccionExpresa

/-- Art. 313 COT: jurisdicción ecuatoriana por infracción cometida en el país o en el exterior
    con efectos en el Ecuador. -/
def infraccionBajoJurisdiccionEcuatorianaArt313
    (cometidaEnTerritorioEcuatoriano produceEfectosEnEcuador : Bool) : Bool :=
  cometidaEnTerritorioEcuatoriano || produceEfectosEnEcuador

/-- Art. 314 COT: definición y principio de legalidad previa de la infracción tributaria. -/
def esInfraccionTributariaArt314 (violaNormaTributaria penaEstablecidaPreviamente : Bool) : Bool :=
  violaNormaTributaria && penaEstablecidaPreviamente

/-- Art. 315 COT: clasificación de infracciones tributarias en contravención y falta reglamentaria. -/
def esInfraccionClasificadaArt315 (t : TipoInfraccionTributariaArt315) : Bool :=
  match t with
  | .contravencion => true
  | .faltaReglamentaria => true

/-- Art. 316 COT: para contravenciones y faltas reglamentarias basta la transgresión de la norma. -/
def bastaTransgresionParaSancionArt316 (transgredioNorma : Bool) : Bool :=
  transgredioNorma

/-- Art. 317 COT: autoría mediata por engaño responde quien instó al hecho. -/
def responsablePorEnganoArt317 (enganoEInstoAlHecho : Bool) : Bool :=
  enganoEInstoAlHecho

/-- Art. 321 COT: responsabilidad solidaria real de empresas y empleadores por sanciones pecuniarias
    de representantes o dependientes en ejercicio del cargo. -/
def responsabilidadSolidariaEntidadArt321 (cometidaEnEjercicioCargoOANombreEntidad : Bool) : Bool :=
  cometidaEnEjercicioCargoOANombreEntidad

/-- Art. 322 COT: extensión de responsabilidad por sanciones pecuniarias a costas procesales. -/
def incluyeCostasProcesalesArt322 (responsableSancionPecuniaria : Bool) : Bool :=
  responsableSancionPecuniaria

/-- Art. 323 COT: validez de pena dentro del catálogo legal vigente (literales a–h). -/
def esPenaTributariaLegalArt323 (p : PenaTributariaArt323) (sinPerjuicioTributosEIntereses : Bool) : Bool :=
  let _ := p
  sinPerjuicioTributosEIntereses

/-- Art. 329 COT: criterio de imposición de sanciones pecuniarias (valor de tributos evadidos o
    valor de mercado el día de comisión). -/
def criterioBaseSancionPecuniariaArt329 (proporcionalTributoOBienesDiaComision : Bool) : Bool :=
  proporcionalTributoOBienesDiaComision

/-- Art. 329 inn. 1 COT: clausura de establecimiento no excede de `3` meses salvo casos especiales. -/
def duracionMaxClausuraMesesArt329_1 : Meses := ⟨3⟩

def clausuraEstablecimientoValidaArt329_1
    (mesesClausura : Meses) (casoEspecialLegal : Bool) : Bool :=
  casoEspecialLegal || decide (mesesClausura.valor ≥ 1 && mesesClausura.valor ≤ duracionMaxClausuraMesesArt329_1.valor)

/-- Art. 329 inn. 2 COT: suspensión de actividades cuando por naturaleza económica no cabe clausura. -/
def procedeSuspensionActividadesSustitutivaArt329_2 (imposibleAplicarClausura : Bool) : Bool :=
  imposibleAplicarClausura

/-- Art. 329 inn. 5 COT: rehabilitación de inscripción/autorización/patente transcurrido `1` año
    desde ejecutoria sin nueva condena tributaria. -/
def plazoRehabilitacionPatenteAniosArt329_5 : Anios := ⟨1⟩

def procedeRehabilitacionPatenteArt329_5
    (aniosDesdeEjecutoria : Anios) (nuevaCondenaEnLapso : Bool) : Bool :=
  !nuevaCondenaEnLapso && decide (aniosDesdeEjecutoria.valor ≥ plazoRehabilitacionPatenteAniosArt329_5.valor)

/-- Art. 329 inn. 6 COT: suspensión en desempeño de cargos públicos hasta `30` días sin sueldo. -/
def duracionMaxSuspensionCargoDiasArt329_6 : Dias := ⟨30⟩

def suspensionCargoPublicoValidaArt329_6
    (diasSuspension : Dias) (percibeRemuneracion : Bool) : Bool :=
  !percibeRemuneracion &&
  decide (diasSuspension.valor ≥ 1 && diasSuspension.valor ≤ duracionMaxSuspensionCargoDiasArt329_6.valor)

/-- Art. 329 inn. 7 COT: destitución de cargo público por delito o reincidencia en contravenciones. -/
def procedeDestitucionCargoArt329_7
    (responsableDelitoTributario reincidenteEnContravenciones : Bool) : Bool :=
  responsableDelitoTributario || reincidenteEnContravenciones

/-- Art. 329 inn. 8 COT: ejecución forzosa mediante suspensión de sueldo por Contralor/Auditor. -/
def controlEjecucionSancionPublicaArt329_8
    (notificadaAutoridades incumplidaPorNominadora ordenRetencionContralor : Bool) : Bool :=
  notificadaAutoridades && (!incumplidaPorNominadora || ordenRetencionContralor)

/-- Art. 338 COT: extinción de acciones y sanciones por muerte del infractor o prescripción. -/
def extingueAccionOSancionTributariaArt338 (c : CausalExtincionInfraccionArt338) : Bool :=
  match c with
  | .muerteInfractor => true
  | .prescripcion => true

/-- Art. 340 COT: prescripción de acciones por contravenciones y faltas reglamentarias en `3` años. -/
def prescripcionAccionContravencionAniosArt340 : Anios := ⟨3⟩

def accionContravencionPrescritaArt340 (aniosDesdeComision : Anios) : Bool :=
  decide (aniosDesdeComision.valor ≥ prescripcionAccionContravencionAniosArt340.valor)

/-- Art. 341 COT: prescripción de penas pecuniarias en `5` años desde ejecutoria, interrumpida
    por citación del auto de pago. -/
def prescripcionPenaPecuniariaAniosArt341 : Anios := ⟨5⟩

def penaPecuniariaPrescritaArt341 (aniosDesdeEjecutoria : Anios) (interrumpidaAutoPago : Bool) : Bool :=
  !interrumpidaAutoPago && decide (aniosDesdeEjecutoria.valor ≥ prescripcionPenaPecuniariaAniosArt341.valor)

/-- Art. 351 inn. 1 COT: multa por falta reglamentaria entre `6 %` (`600` bps) de 1 SBU y `2` SBU
    (`20000` bps). -/
def multaFaltaReglamentariaMinBpsSBUArt351_1 : PuntosBase := ⟨600⟩
def multaFaltaReglamentariaMaxBpsSBUArt351_1 : PuntosBase := ⟨20000⟩

def multaFaltaReglamentariaValidaArt351_1 (sbuCentavos multaCentavos : CentavosUSD) : Bool :=
  let lo := aplicarPuntosBase sbuCentavos.valor multaFaltaReglamentariaMinBpsSBUArt351_1
  let hi := aplicarPuntosBase sbuCentavos.valor multaFaltaReglamentariaMaxBpsSBUArt351_1
  decide (lo ≤ multaCentavos.valor && multaCentavos.valor ≤ hi)

/-- Art. 352 COT: pago de multa por falta reglamentaria no exime de cumplir la obligación omitida. -/
def subsisteDeberTrasPagoMultaArt352 (pagoMulta : Bool) : Bool :=
  pagoMulta

/-- Art. 355 COT: imposición de sanciones contravencionales/reglamentarias por resolución escrita. -/
def sancionPorResolucionEscritaValidaArt355 (esResolucionEscritaDeAdmin : Bool) : Bool :=
  esResolucionEscritaDeAdmin

/-- Art. 362 COT: acción pública de oficio o por denuncia para sancionar contravenciones y faltas. -/
def procedeEjercicioAccionContravencionalArt362
    (comprobacionDeOficio denunciaCualquierPersona : Bool) : Bool :=
  comprobacionDeOficio || denunciaCualquierPersona

/-- Art. 363 COT: procedimiento sumario sancionador concediendo término de `5` días para defensa
    y pruebas de descargo. -/
def terminoDefensaSumarioContravencionalDiasArt363 : Dias := ⟨5⟩

def sumarioSancionadorValidoArt363 (notificacionPrevia : Bool) (terminoDefensaDias : Dias) : Bool :=
  notificacionPrevia &&
  decide (terminoDefensaDias.valor ≥ terminoDefensaSumarioContravencionalDiasArt363.valor)

/-- Art. 364 COT: impugnación de sanciones por los mismos recursos y acciones de determinación. -/
def impugnacionSancionAdmisibleArt364 (recursoOAccionDeterminacion : Bool) : Bool :=
  recursoOAccionDeterminacion

/-- DG 2da COT: Gaceta Tributaria Digital aplicable únicamente en supuestos de prensa. -/
def gacetaDigitalAplicableDG2 (esSupuestoNotificacionPrensa publicadaEnWebAdmin : Bool) : Bool :=
  esSupuestoNotificacionPrensa && publicadaEnWebAdmin

/-- DG 1ra (Ley s/n R.O. 94-S) COT: baja de obligaciones que sumadas (tributo + intereses +
    multas) no superen `1` SBU y estén prescritas o en mora por `1` año o más. -/
def topeBajaObligacionSBUArtDG1_2 : SBU := ⟨1⟩
def moraMinimaBajaAniosArtDG1_2 : Anios := ⟨1⟩

def procedeBajaObligacionMenorUnSBUDG1_2
    (tributoInteresMultaCentavos sbuCentavos : CentavosUSD)
    (prescrita : Bool) (aniosEnMora : Anios) : Bool :=
  decide (tributoInteresMultaCentavos.valor ≤ topeBajaObligacionSBUArtDG1_2.cantidad * sbuCentavos.valor) &&
  (prescrita || decide (aniosEnMora.valor ≥ moraMinimaBajaAniosArtDG1_2.valor))

/-- DT Única (R.O. 392, 19-10-2026) COT: resolución de recursos de revisión pendientes en `180`
    días desde el día siguiente a publicación; caso contrario negativa tácita (Art. 147). -/
def plazoResolucionRevisionTransitoriaDiasDTU : Dias := ⟨180⟩

def configuraNegativaTacitaTransitoriaDTU
    (recursoPendienteALaPublicacion resolucionNotificada : Bool)
    (diasDesdeSiguienteAPublicacion : Dias) : Bool :=
  recursoPendienteALaPublicacion && !resolucionNotificada &&
  decide (diasDesdeSiguienteAPublicacion.valor > plazoResolucionRevisionTransitoriaDiasDTU.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % del Bloque 03 (102/102 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-169", categoria := .regla_derrotable, resumen := "Embargo de crédito y solidaridad del deudor del coactivado sin objeción en 3 días.", funcionesAsociadas := ["plazoObjecionCreditoEmbargadoDiasArt169", "responsabilidadSolidariaDeudorCreditoArt169"] }
  , { unidadId := "art-170", categoria := .regla_determinista, resumen := "Auxilio obligatorio de autoridades civiles y fuerza pública a recaudadores.", funcionesAsociadas := ["auxilioFuerzaPublicaObligatorioArt170"] }
  , { unidadId := "art-171", categoria := .regla_determinista, resumen := "Descerrajamiento con allanamiento y apertura de cofres sellados en 3 días ante 2 testigos.", funcionesAsociadas := ["descerrajamientoYAperturaValidosArt171"] }
  , { unidadId := "art-172", categoria := .regla_derrotable, resumen := "Preeminencia del embargo coactivo sobre judicial si existe preferencia Art. 57.", funcionesAsociadas := ["prelacionEmbargoCoactivoSobreJudicialArt172"] }
  , { unidadId := "art-173", categoria := .regla_determinista, resumen := "Subsistencia de medidas judiciales y cancelación tras ejecutoria de adjudicación.", funcionesAsociadas := ["subsistenciaYCancelacionMedidasJudicialesArt173"] }
  , { unidadId := "art-174", categoria := .regla_determinista, resumen := "Intangibilidad del embargo coactivo previo frente a embargos de otras administraciones.", funcionesAsociadas := ["embargoCoactivoPrevioNoSeCancelaPorOtraAdminArt174"] }
  , { unidadId := "art-175", categoria := .regla_determinista, resumen := "Tercería coadyuvante de acreedores particulares sobre sobrante con consentimiento del deudor.", funcionesAsociadas := ["terceriaCoadyuvanteParticularProcedeArt175"] }
  , { unidadId := "art-176", categoria := .regla_determinista, resumen := "Decisión de preferencia crediticia por ejecutor y apelación dentro de 3 días.", funcionesAsociadas := ["plazoApelacionPreferenciaCreditosDiasArt176", "apelacionPreferenciaCreditosEnPlazoArt176"] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Tercería excluyente con título o protesta jurada por plazo de 10 a 30 días.", funcionesAsociadas := ["terceriaExcluyenteAdmisibleArt177"] }
  , { unidadId := "art-178", categoria := .regla_derrotable, resumen := "Efecto suspensivo de tercería excluyente y salvedad en embargos laborales.", funcionesAsociadas := ["suspendeCoactivaPorTerceriaExcluyenteArt178"] }
  , { unidadId := "art-179", categoria := .regla_determinista, resumen := "Costas e intereses por rechazo de tercería excluyente o restitución por aceptación.", funcionesAsociadas := ["efectoResolucionTerceriaExcluyenteArt179"] }
  , { unidadId := "art-180", categoria := .regla_derrotable, resumen := "Avalúo pericial y pisos mínimos según catastro municipal o Bolsa de Valores.", funcionesAsociadas := ["avaluoPericialValidoArt180"] }
  , { unidadId := "art-181", categoria := .regla_derrotable, resumen := "Nominación de perito del coactivado en 2 días e informe pericial máximo en 5 días.", funcionesAsociadas := ["designacionEInformePericialValidoArt181"] }
  , { unidadId := "art-182", categoria := .regla_determinista, resumen := "Tercer perito en discordia y facultad valorativa del ejecutor.", funcionesAsociadas := ["resolucionDiscordiaPericialValidaArt182"] }
  , { unidadId := "art-183", categoria := .regla_determinista, resumen := "Pago con dinero embargado y venta en bolsa de valores en 30 días antes del remate.", funcionesAsociadas := ["plazoVentaBolsaValoresDiasArt183", "procedeRemateComunValoresArt183"] }
  , { unidadId := "art-184", categoria := .regla_determinista, resumen := "Publicación de aviso de remate por 3 veces en días distintos sin nombre del deudor.", funcionesAsociadas := ["numPublicacionesAvisoRemateArt184", "avisoRemateValidoArt184"] }
  , { unidadId := "art-185", categoria := .regla_determinista, resumen := "Base de posturas del 75% del avalúo en primer señalamiento y 50% en el segundo.", funcionesAsociadas := ["baseMinimaPosturaArt185"] }
  , { unidadId := "art-186", categoria := .regla_determinista, resumen := "Presentación de ofertas de remate de inmuebles de 15 a 18 horas ante Secretario.", funcionesAsociadas := ["ofertaEnHorarioRemateArt186"] }
  , { unidadId := "art-187", categoria := .regla_derrotable, resumen := "Requisitos esenciales de postura escrita (omisión de domicilio no anula).", funcionesAsociadas := ["posturaEscritaValidaArt187"] }
  , { unidadId := "art-188", categoria := .regla_determinista, resumen := "Admisibilidad de postura: 10% consignación, 2/3 o 1/2 del avalúo y plazo <= 5 años.", funcionesAsociadas := ["posturaAdmisibleArt188"] }
  , { unidadId := "art-189", categoria := .regla_determinista, resumen := "Calificación y orden de preferencia de posturas dentro de 3 días tras remate.", funcionesAsociadas := ["plazoCalificacionPosturasDiasArt189", "calificacionPosturasEnPlazoArt189"] }
  , { unidadId := "art-190", categoria := .regla_determinista, resumen := "Subasta verbal entre postores admitidos: 15 minutos y hasta 3 mejoras.", funcionesAsociadas := ["intervencionSubastaValidaArt190"] }
  , { unidadId := "art-191", categoria := .regla_determinista, resumen := "Mejor postura en 3 días; apelación en 3 días, concesión/remisión 48 h, fallo 10 días.", funcionesAsociadas := ["tramiteCalificacionYApelacionPosturaArt191"] }
  , { unidadId := "art-192", categoria := .regla_determinista, resumen := "Consignación del saldo de contado dentro de 5 días bajo pena de quiebra del remate.", funcionesAsociadas := ["plazoConsignacionSaldoPostorDiasArt192", "consignacionPostorEnPlazoArt192"] }
  , { unidadId := "art-193", categoria := .regla_determinista, resumen := "Auto de adjudicación libre de gravámenes e hipoteca/prenda por saldo a plazo.", funcionesAsociadas := ["adjudicacionYGravamenValidoArt193"] }
  , { unidadId := "art-194", categoria := .regla_determinista, resumen := "Responsabilidad del postor fallido por diferencia de la quiebra del remate.", funcionesAsociadas := ["responsabilidadQuiebraRemateArt194"] }
  , { unidadId := "art-195", categoria := .regla_determinista, resumen := "Subasta pública de bienes muebles de contado y al mejor postor.", funcionesAsociadas := ["subastaMueblesModalidadValidaArt195"] }
  , { unidadId := "art-196", categoria := .regla_determinista, resumen := "Subasta de muebles: 3 mejoras y 3 pregones finales con intervalos de 1 minuto.", funcionesAsociadas := ["cierreSubastaMueblesValidoArt196"] }
  , { unidadId := "art-197", categoria := .regla_determinista, resumen := "Capacidad de postor en subasta de muebles y consignación mínima del 20%.", funcionesAsociadas := ["consignacionMinSubastaMueblesBpsArt197", "postorSubastaMueblesAdmisibleArt197"] }
  , { unidadId := "art-198", categoria := .regla_determinista, resumen := "Pago inmediato del saldo de muebles y adjudicación al siguiente postor por desistimiento.", funcionesAsociadas := ["adjudicacionSubastaMueblesArt198"] }
  , { unidadId := "art-199", categoria := .regla_determinista, resumen := "Acta de subasta de muebles como título de propiedad e inscripción sin gravámenes.", funcionesAsociadas := ["tituloPropiedadSubastaMueblesArt199"] }
  , { unidadId := "art-200", categoria := .regla_determinista, resumen := "Causales de venta directa fuera de subasta y requisito de avalúo pericial en num. 4.", funcionesAsociadas := ["procedeVentaDirectaArt200"] }
  , { unidadId := "art-201", categoria := .regla_determinista, resumen := "Preferencia institucional en venta directa dentro del término de 5 días.", funcionesAsociadas := ["plazoInteresInstitucionesVentaDirectaDiasArt201", "ventaDirectaPreferenteEnPlazoArt201"] }
  , { unidadId := "art-202", categoria := .regla_determinista, resumen := "Venta directa a particulares por prensa y depósito del saldo en 24 horas.", funcionesAsociadas := ["plazoDepositoSaldoVentaDirectaHorasArt202", "ventaDirectaParticularesEnPlazoArt202"] }
  , { unidadId := "art-203", categoria := .regla_determinista, resumen := "Imputación de hasta 50% del avalúo a deuda tributaria a falta de compradores.", funcionesAsociadas := ["imputacionMaxAvaluoDeudaBpsArt203", "imputacionBienSinPostoresValidaArt203"] }
  , { unidadId := "art-204", categoria := .regla_determinista, resumen := "Procedencia del segundo señalamiento para remate.", funcionesAsociadas := ["procedeSegundoSenalamientoArt204"] }
  , { unidadId := "art-205", categoria := .regla_determinista, resumen := "Liberación de bienes embargados pagando deuda, intereses y costas antes del cierre.", funcionesAsociadas := ["puedeLiberarBienesArt205"] }
  , { unidadId := "art-206", categoria := .regla_derrotable, resumen := "Prohibición de adquirir bienes en remate (intervinientes, funcionarios y 4°/2° grado).", funcionesAsociadas := ["prohibidoAdquirirEnRemateArt206"] }
  , { unidadId := "art-207", categoria := .regla_determinista, resumen := "Causales de nulidad del remate y acción directa en caso 4 dentro de 6 meses.", funcionesAsociadas := ["plazoAccionNulidadRemateCaso4MesesArt207", "procedeNulidadRemateArt207"] }
  , { unidadId := "art-208", categoria := .regla_determinista, resumen := "Derecho preferente de adjudicación de los acreedores tributarios.", funcionesAsociadas := ["adjudicacionPreferenteAcreedorValidaArt208"] }
  , { unidadId := "art-209", categoria := .regla_determinista, resumen := "Entrega material de bienes rematados y apelación dentro de 3 días.", funcionesAsociadas := ["plazoApelacionEntregaRemateDiasArt209", "apelacionEntregaRemateEnPlazoArt209"] }
  , { unidadId := "art-210", categoria := .regla_determinista, resumen := "Costas de recaudación y honorarios a cargo del coactivado.", funcionesAsociadas := ["costasRecaudacionACargoCoactivadoArt210"] }
  , { unidadId := "art-211", categoria := .regla_determinista, resumen := "Imputación del producto del remate conforme Arts. 47 y 48.", funcionesAsociadas := ["imputacionProductoRemateValidaArt211"] }
  , { unidadId := "art-212", categoria := .regla_determinista, resumen := "Diez excepciones taxativas oponibles a la ejecución coactiva.", funcionesAsociadas := ["CausalExcepcionCoactivaArt212", "excepcionCoactivaAdmisibleArt212"] }
  , { unidadId := "art-214", categoria := .regla_determinista, resumen := "Demanda de excepciones en 20 días y suspensión de competencia del ejecutor.", funcionesAsociadas := ["plazoExcepcionesCoactivaDiasArt214", "demandaExcepcionesEnPlazoArt214"] }
  , { unidadId := "art-216", categoria := .regla_determinista, resumen := "Queja al Tribunal contra ejecutor y multa de 20 a 400 USD o destitución.", funcionesAsociadas := ["sancionQuejaEjecutorValidaArt216"] }
  , { unidadId := "art-217", categoria := .definicion, resumen := "Definición de la jurisdicción contencioso-tributaria.", funcionesAsociadas := [] }
  , { unidadId := "art-222-a", categoria := .no_operativa, resumen := "Remisión procesal de acciones contenciosas al COGEP.", funcionesAsociadas := [] }
  , { unidadId := "art-227", categoria := .definicion, resumen := "Definición de partes procesales ante el Tribunal (actor, demandado, tercero).", funcionesAsociadas := ["ParteContenciosoTributarioArt227", "esParteContenciosaValidaArt227"] }
  , { unidadId := "art-279", categoria := .regla_determinista, resumen := "Remisión del proceso coactivo y excepciones al Tribunal dentro de 5 días.", funcionesAsociadas := ["plazoRemisionExcepcionesTribunalDiasArt279", "remisionExcepcionesEnPlazoArt279"] }
  , { unidadId := "art-286", categoria := .regla_determinista, resumen := "Suspensión de coactiva y remisión de tercería excluyente dentro de 48 horas.", funcionesAsociadas := ["plazoRemisionTerceriaHorasArt286", "remisionTerceriaEnPlazoArt286"] }
  , { unidadId := "art-287", categoria := .regla_determinista, resumen := "Traslado de tercería excluyente al coactivado para contestación en 10 días.", funcionesAsociadas := ["plazoContestacionTerceriaDiasArt287", "contestacionTerceriaEnPlazoArt287"] }
  , { unidadId := "art-288", categoria := .regla_determinista, resumen := "Término probatorio de 10 días en el trámite de tercería excluyente.", funcionesAsociadas := ["terminoPruebaTerceriaDiasArt288", "terminoPruebaTerceriaValidoArt288"] }
  , { unidadId := "art-289", categoria := .regla_determinista, resumen := "Comisión de sustanciación de tercería a jueces civiles de la ubicación del bien.", funcionesAsociadas := ["comisionJuezCivilTerceriaValidaArt289"] }
  , { unidadId := "art-290", categoria := .regla_determinista, resumen := "Pago por consignación ante negativa del recaudador a recibir el pago.", funcionesAsociadas := ["pagoPorConsignacionValidoArt290"] }
  , { unidadId := "art-295", categoria := .regla_determinista, resumen := "Consignación ante conflicto entre administraciones y contestación en 10 días.", funcionesAsociadas := ["plazoContestacionConsignacionDobleDiasArt295", "contestacionConsignacionDobleEnPlazoArt295"] }
  , { unidadId := "art-297", categoria := .regla_determinista, resumen := "Suspensión de intereses desde la demanda de pago por consignación.", funcionesAsociadas := ["devengaInteresesConsignacionArt297"] }
  , { unidadId := "art-298", categoria := .no_operativa, resumen := "Remisión procedimental del recurso de apelación ante Tribunal al COGEP.", funcionesAsociadas := [] }
  , { unidadId := "art-301", categoria := .regla_determinista, resumen := "Remisión de conflictos de competencia a sala contenciosa dentro de 48 horas.", funcionesAsociadas := ["plazoRemisionConflictoCompetenciaHorasArt301", "remisionConflictoCompetenciaEnPlazoArt301"] }
  , { unidadId := "art-302", categoria := .regla_determinista, resumen := "Recurso de queja judicial: traslado por 5 días y resolución en 5 días.", funcionesAsociadas := ["tramiteQuejaJudicialEnPlazoArt302"] }
  , { unidadId := "art-303", categoria := .regla_determinista, resumen := "Requisitos formales del escrito de queja judicial.", funcionesAsociadas := ["escritoQuejaJudicialCompletoArt303"] }
  , { unidadId := "art-304", categoria := .regla_determinista, resumen := "Multa de 40 a 400 USD por interposición de queja judicial infundada.", funcionesAsociadas := ["sancionQuejaInfundadaValidaArt304"] }
  , { unidadId := "art-305", categoria := .regla_derrotable, resumen := "Legitimación y prescripción de 3 años para acción de pago indebido o en exceso.", funcionesAsociadas := ["prescripcionPagoIndebidoAniosArt305", "accionPagoIndebidoEnPlazoArt305"] }
  , { unidadId := "art-305-innum-1", categoria := .regla_determinista, resumen := "Interrupción por determinación y devolución de oficio dentro de 3 años del pago.", funcionesAsociadas := ["plazoMaxDevolucionOficioAniosArt305_1", "procedeDevolucionOficioImpugnacionArt305_1"] }
  , { unidadId := "art-306", categoria := .regla_determinista, resumen := "Supuestos de procedencia del reclamo administrativo de pago indebido/exceso.", funcionesAsociadas := ["procedeReclamoAdminPagoIndebidoArt306"] }
  , { unidadId := "art-307", categoria := .regla_determinista, resumen := "Acción directa ante Tribunal cuando el pago se realiza tras resolución del reclamo.", funcionesAsociadas := ["procedeAccionDirectaPagoIndebidoArt307"] }
  , { unidadId := "art-308", categoria := .regla_determinista, resumen := "Reembolso en término máximo de 60 días desde ejecutoria o compensación directa.", funcionesAsociadas := ["terminoMaxReembolsoPagoIndebidoDiasArt308", "reembolsoOCompensacionValidaArt308"] }
  , { unidadId := "art-309", categoria := .no_operativa, resumen := "Remisión del recurso de casación en materia tributaria al COGEP.", funcionesAsociadas := [] }
  , { unidadId := "art-310", categoria := .regla_determinista, resumen := "Aplicación preferente del Código Tributario y supletoriedad penal común.", funcionesAsociadas := ["aplicaDerechoPenalComunSupletorioArt310"] }
  , { unidadId := "art-311", categoria := .regla_derrotable, resumen := "Irretroactividad de normas punitivas salvo favorabilidad penal tributaria.", funcionesAsociadas := ["aplicaNormaPunitivaRetroactivaArt311"] }
  , { unidadId := "art-312", categoria := .regla_derrotable, resumen := "Presunción de conocimiento penal tributario y salvedad por instrucción oficial.", funcionesAsociadas := ["excusableDesconocimientoPenalTributarioArt312"] }
  , { unidadId := "art-313", categoria := .regla_determinista, resumen := "Territorialidad y efectos en el país de las infracciones tributarias.", funcionesAsociadas := ["infraccionBajoJurisdiccionEcuatorianaArt313"] }
  , { unidadId := "art-314", categoria := .definicion, resumen := "Definición de infracción tributaria y principio de legalidad previa.", funcionesAsociadas := ["esInfraccionTributariaArt314"] }
  , { unidadId := "art-315", categoria := .definicion, resumen := "Clasificación de infracciones tributarias en contravenciones y faltas reglamentarias.", funcionesAsociadas := ["TipoInfraccionTributariaArt315", "esInfraccionClasificadaArt315"] }
  , { unidadId := "art-316", categoria := .regla_determinista, resumen := "Suficiencia de transgresión formal para sancionar contravenciones y faltas.", funcionesAsociadas := ["bastaTransgresionParaSancionArt316"] }
  , { unidadId := "art-317", categoria := .regla_determinista, resumen := "Responsabilidad de quien instó a cometer la infracción mediante engaño.", funcionesAsociadas := ["responsablePorEnganoArt317"] }
  , { unidadId := "art-321", categoria := .regla_determinista, resumen := "Responsabilidad personal y solidaridad real de empresas y empleadores.", funcionesAsociadas := ["responsabilidadSolidariaEntidadArt321"] }
  , { unidadId := "art-322", categoria := .regla_determinista, resumen := "Extensión de responsabilidad pecuniaria a las costas procesales.", funcionesAsociadas := ["incluyeCostasProcesalesArt322"] }
  , { unidadId := "art-323", categoria := .definicion, resumen := "Catálogo de penas aplicables sin perjuicio del cobro de tributos e intereses.", funcionesAsociadas := ["PenaTributariaArt323", "esPenaTributariaLegalArt323"] }
  , { unidadId := "art-329", categoria := .regla_determinista, resumen := "Criterios de proporcionalidad de sanciones pecuniarias y valor de mercado.", funcionesAsociadas := ["criterioBaseSancionPecuniariaArt329"] }
  , { unidadId := "art-329-innum-1", categoria := .regla_derrotable, resumen := "Límite máximo de 3 meses de clausura de establecimiento salvo casos especiales.", funcionesAsociadas := ["duracionMaxClausuraMesesArt329_1", "clausuraEstablecimientoValidaArt329_1"] }
  , { unidadId := "art-329-innum-2", categoria := .regla_determinista, resumen := "Suspensión sustitutiva de actividades cuando no cabe clausura física.", funcionesAsociadas := ["procedeSuspensionActividadesSustitutivaArt329_2"] }
  , { unidadId := "art-329-innum-4", categoria := .definicion, resumen := "Definición de incautación definitiva como pérdida del derecho de dominio.", funcionesAsociadas := [] }
  , { unidadId := "art-329-innum-5", categoria := .regla_determinista, resumen := "Suspensión/cancelación de patentes y rehabilitación tras 1 año sin nueva condena.", funcionesAsociadas := ["plazoRehabilitacionPatenteAniosArt329_5", "procedeRehabilitacionPatenteArt329_5"] }
  , { unidadId := "art-329-innum-6", categoria := .regla_determinista, resumen := "Suspensión en cargos públicos hasta por 30 días sin remuneración.", funcionesAsociadas := ["duracionMaxSuspensionCargoDiasArt329_6", "suspensionCargoPublicoValidaArt329_6"] }
  , { unidadId := "art-329-innum-7", categoria := .regla_determinista, resumen := "Destitución de cargo público por delito tributario o reincidencia en contravenciones.", funcionesAsociadas := ["procedeDestitucionCargoArt329_7"] }
  , { unidadId := "art-329-innum-8", categoria := .regla_determinista, resumen := "Notificación y ejecución forzosa de suspensión/destitución de servidores públicos.", funcionesAsociadas := ["controlEjecucionSancionPublicaArt329_8"] }
  , { unidadId := "art-338", categoria := .regla_determinista, resumen := "Extinción de acciones y sanciones tributarias por muerte del infractor o prescripción.", funcionesAsociadas := ["CausalExtincionInfraccionArt338", "extingueAccionOSancionTributariaArt338"] }
  , { unidadId := "art-340", categoria := .regla_determinista, resumen := "Prescripción en 3 años de acciones por contravenciones y faltas reglamentarias.", funcionesAsociadas := ["prescripcionAccionContravencionAniosArt340", "accionContravencionPrescritaArt340"] }
  , { unidadId := "art-341", categoria := .regla_derrotable, resumen := "Prescripción en 5 años de penas pecuniarias e interrupción por auto de pago.", funcionesAsociadas := ["prescripcionPenaPecuniariaAniosArt341", "penaPecuniariaPrescritaArt341"] }
  , { unidadId := "art-348", categoria := .definicion, resumen := "Definición legal de contravenciones tributarias.", funcionesAsociadas := [] }
  , { unidadId := "art-351", categoria := .definicion, resumen := "Definición legal de faltas reglamentarias tributarias.", funcionesAsociadas := [] }
  , { unidadId := "art-351-innum-1", categoria := .regla_determinista, resumen := "Multa por falta reglamentaria entre 6% de 1 SBU y 2 SBU.", funcionesAsociadas := ["multaFaltaReglamentariaValidaArt351_1"] }
  , { unidadId := "art-352", categoria := .regla_determinista, resumen := "Subsistencia del deber formal u obligación tras el pago de la multa reglamentaria.", funcionesAsociadas := ["subsisteDeberTrasPagoMultaArt352"] }
  , { unidadId := "art-355", categoria := .regla_determinista, resumen := "Imposición de sanciones por contravenciones y faltas mediante resolución escrita.", funcionesAsociadas := ["sancionPorResolucionEscritaValidaArt355"] }
  , { unidadId := "art-362", categoria := .regla_determinista, resumen := "Acción pública de oficio o por denuncia para sancionar contravenciones y faltas.", funcionesAsociadas := ["procedeEjercicioAccionContravencionalArt362"] }
  , { unidadId := "art-363", categoria := .regla_determinista, resumen := "Procedimiento sumario sancionador con término de 5 días para defensa y descargos.", funcionesAsociadas := ["terminoDefensaSumarioContravencionalDiasArt363", "sumarioSancionadorValidoArt363"] }
  , { unidadId := "art-364", categoria := .regla_determinista, resumen := "Impugnación de sanciones por contravenciones y faltas en igualdad de recursos.", funcionesAsociadas := ["impugnacionSancionAdmisibleArt364"] }
  , { unidadId := "disposicion-general-primera", categoria := .no_operativa, resumen := "Creación orgánica del Fondo de Estabilización Petrolera sujeta a regulación legal.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda", categoria := .definicion, resumen := "Definición y ámbito de la Gaceta Tributaria Digital para notificaciones tipo prensa.", funcionesAsociadas := ["gacetaDigitalAplicableDG2"] }
  , { unidadId := "disposicion-general-primera-2", categoria := .regla_determinista, resumen := "Baja de títulos y obligaciones hasta 1 SBU prescritos o en mora >= 1 año.", funcionesAsociadas := ["procedeBajaObligacionMenorUnSBUDG1_2"] }
  , { unidadId := "disposicion-transitoria-unica", categoria := .regla_determinista, resumen := "Resolución en 180 días de recursos de revisión pendientes o negativa tácita Art. 147.", funcionesAsociadas := ["plazoResolucionRevisionTransitoriaDiasDTU", "configuraNegativaTacitaTransitoriaDTU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales (cobertura 100 % y propiedades sustantivas)
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ct_b3_base_primer_senalamiento_domina_segundo_art185 :
    ∀ (av : CentavosUSD),
      (baseMinimaPosturaArt185 true av).valor ≤ (baseMinimaPosturaArt185 false av).valor := by
  intro av
  unfold baseMinimaPosturaArt185 basePrimerSenalamientoBpsArt185 baseSegundoSenalamientoBpsArt185
  simp only [Bool.false_eq_true, ↓reduceIte]
  unfold aplicarPuntosBase
  exact Nat.div_le_div_right (Nat.mul_le_mul_left av.valor (by decide : 5000 ≤ 7500))

theorem thm_ct_b3_consignacion_no_devenga_intereses_art297 :
    devengaInteresesConsignacionArt297 true = false := by
  rfl

theorem thm_ct_b3_pena_interrumpida_no_prescribe_art341 :
    ∀ (a : Anios), penaPecuniariaPrescritaArt341 a true = false := by
  intro a
  rfl

theorem thm_ct_b3_rehabilitacion_requiere_sin_nueva_condena_art329_5 :
    ∀ (a : Anios), procedeRehabilitacionPatenteArt329_5 a true = false := by
  intro a
  rfl

theorem thm_ct_b3_prohibido_remate_exime_tercerista_coadyuvante_art206 :
    ∀ (f c : Bool) (gc ga : Nat),
      prohibidoAdquirirEnRemateArt206 f true c gc ga = false := by
  intro f c gc ga
  rfl

theorem thm_ct_b3_multa_reglamentaria_extremos_art351_1 :
    multaFaltaReglamentariaValidaArt351_1 ⟨46000⟩ ⟨2760⟩ = true ∧
    multaFaltaReglamentariaValidaArt351_1 ⟨46000⟩ ⟨2759⟩ = false ∧
    multaFaltaReglamentariaValidaArt351_1 ⟨46000⟩ ⟨92000⟩ = true ∧
    multaFaltaReglamentariaValidaArt351_1 ⟨46000⟩ ⟨92001⟩ = false := by
  decide

theorem thm_ct_b3_venta_directa_coactivado_respeta_avaluo_art200 :
    ∀ (p a : CentavosUSD),
      p.valor < a.valor →
      procedeVentaDirectaArt200 .solicitudCoactivadoAValorPericial p a = false := by
  intro p a hlt
  unfold procedeVentaDirectaArt200
  simp only [decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    responsabilidadSolidariaDeudorCreditoArt169 true true ⟨3⟩ false = false ∧
    responsabilidadSolidariaDeudorCreditoArt169 true true ⟨4⟩ false = true ∧
    auxilioFuerzaPublicaObligatorioArt170 true = true ∧
    auxilioFuerzaPublicaObligatorioArt170 false = false ∧
    descerrajamientoYAperturaValidosArt171 true true ⟨3⟩ false 1 = false ∧
    descerrajamientoYAperturaValidosArt171 true true ⟨3⟩ false 2 = true ∧
    descerrajamientoYAperturaValidosArt171 true true ⟨4⟩ false 2 = false ∧
    prelacionEmbargoCoactivoSobreJudicialArt172 true = true ∧
    prelacionEmbargoCoactivoSobreJudicialArt172 false = false ∧
    subsistenciaYCancelacionMedidasJudicialesArt173 true = true ∧
    embargoCoactivoPrevioNoSeCancelaPorOtraAdminArt174 true = true ∧
    terceriaCoadyuvanteParticularProcedeArt175 true true true true = true ∧
    apelacionPreferenciaCreditosEnPlazoArt176 ⟨3⟩ = true ∧
    apelacionPreferenciaCreditosEnPlazoArt176 ⟨4⟩ = false ∧
    terceriaExcluyenteAdmisibleArt177 false true ⟨9⟩ = false ∧
    terceriaExcluyenteAdmisibleArt177 false true ⟨10⟩ = true ∧
    terceriaExcluyenteAdmisibleArt177 false true ⟨30⟩ = true ∧
    terceriaExcluyenteAdmisibleArt177 false true ⟨31⟩ = false ∧
    suspendeCoactivaPorTerceriaExcluyenteArt178 true false false false = true ∧
    suspendeCoactivaPorTerceriaExcluyenteArt178 true false true false = false ∧
    efectoResolucionTerceriaExcluyenteArt179 false = true ∧
    avaluoPericialValidoArt180 .inmueble ⟨10000⟩ ⟨10000⟩ false = true ∧
    avaluoPericialValidoArt180 .inmueble ⟨9999⟩ ⟨10000⟩ false = false ∧
    designacionEInformePericialValidoArt181 true ⟨2⟩ ⟨5⟩ false = true ∧
    designacionEInformePericialValidoArt181 true ⟨3⟩ ⟨5⟩ false = false ∧
    designacionEInformePericialValidoArt181 true ⟨2⟩ ⟨6⟩ false = false ∧
    resolucionDiscordiaPericialValidaArt182 true true = true ∧
    procedeRemateComunValoresArt183 false false ⟨29⟩ = false ∧
    procedeRemateComunValoresArt183 false false ⟨30⟩ = true ∧
    avisoRemateValidoArt184 2 true false true = false ∧
    avisoRemateValidoArt184 3 true false true = true ∧
    baseMinimaPosturaArt185 false ⟨10000⟩ = ⟨7500⟩ ∧
    baseMinimaPosturaArt185 true ⟨10000⟩ = ⟨5000⟩ ∧
    ofertaEnHorarioRemateArt186 ⟨14⟩ true = false ∧
    ofertaEnHorarioRemateArt186 ⟨15⟩ true = true ∧
    ofertaEnHorarioRemateArt186 ⟨18⟩ true = true ∧
    ofertaEnHorarioRemateArt186 ⟨19⟩ true = false ∧
    posturaEscritaValidaArt187 true true true = true ∧
    posturaAdmisibleArt188 false ⟨30000⟩ ⟨20000⟩ ⟨2000⟩ ⟨5⟩ = true ∧
    posturaAdmisibleArt188 false ⟨30000⟩ ⟨19999⟩ ⟨2000⟩ ⟨5⟩ = false ∧
    posturaAdmisibleArt188 false ⟨30000⟩ ⟨20000⟩ ⟨1999⟩ ⟨5⟩ = false ∧
    posturaAdmisibleArt188 false ⟨30000⟩ ⟨20000⟩ ⟨2000⟩ ⟨6⟩ = false ∧
    posturaAdmisibleArt188 true ⟨30000⟩ ⟨15000⟩ ⟨1500⟩ ⟨5⟩ = true ∧
    posturaAdmisibleArt188 true ⟨30000⟩ ⟨14999⟩ ⟨1500⟩ ⟨5⟩ = false := by
  decide

example :
    calificacionPosturasEnPlazoArt189 ⟨3⟩ = true ∧
    calificacionPosturasEnPlazoArt189 ⟨4⟩ = false ∧
    intervencionSubastaValidaArt190 15 3 = true ∧
    intervencionSubastaValidaArt190 16 3 = false ∧
    intervencionSubastaValidaArt190 15 4 = false ∧
    tramiteCalificacionYApelacionPosturaArt191 ⟨3⟩ ⟨3⟩ ⟨48⟩ ⟨48⟩ ⟨10⟩ = true ∧
    tramiteCalificacionYApelacionPosturaArt191 ⟨4⟩ ⟨3⟩ ⟨48⟩ ⟨48⟩ ⟨10⟩ = false ∧
    tramiteCalificacionYApelacionPosturaArt191 ⟨3⟩ ⟨4⟩ ⟨48⟩ ⟨48⟩ ⟨10⟩ = false ∧
    tramiteCalificacionYApelacionPosturaArt191 ⟨3⟩ ⟨3⟩ ⟨49⟩ ⟨48⟩ ⟨10⟩ = false ∧
    tramiteCalificacionYApelacionPosturaArt191 ⟨3⟩ ⟨3⟩ ⟨48⟩ ⟨49⟩ ⟨10⟩ = false ∧
    tramiteCalificacionYApelacionPosturaArt191 ⟨3⟩ ⟨3⟩ ⟨48⟩ ⟨48⟩ ⟨11⟩ = false ∧
    consignacionPostorEnPlazoArt192 ⟨5⟩ = true ∧
    consignacionPostorEnPlazoArt192 ⟨6⟩ = false ∧
    adjudicacionYGravamenValidoArt193 true true true = true ∧
    responsabilidadQuiebraRemateArt194 ⟨20000⟩ ⟨15000⟩ = ⟨5000⟩ ∧
    subastaMueblesModalidadValidaArt195 true true = true ∧
    cierreSubastaMueblesValidoArt196 3 3 1 = true ∧
    cierreSubastaMueblesValidoArt196 4 3 1 = false ∧
    cierreSubastaMueblesValidoArt196 3 2 1 = false ∧
    cierreSubastaMueblesValidoArt196 3 4 1 = false ∧
    cierreSubastaMueblesValidoArt196 3 3 0 = false ∧
    cierreSubastaMueblesValidoArt196 3 3 2 = false ∧
    postorSubastaMueblesAdmisibleArt197 true true ⟨10000⟩ ⟨1999⟩ = false ∧
    postorSubastaMueblesAdmisibleArt197 true true ⟨10000⟩ ⟨2000⟩ = true ∧
    adjudicacionSubastaMueblesArt198 true true = true ∧
    tituloPropiedadSubastaMueblesArt199 true = true ∧
    procedeVentaDirectaArt200 .semovientesMantenimientoOneroso ⟨0⟩ ⟨0⟩ = true ∧
    ventaDirectaPreferenteEnPlazoArt201 true true ⟨5⟩ = true ∧
    ventaDirectaPreferenteEnPlazoArt201 true true ⟨6⟩ = false ∧
    ventaDirectaParticularesEnPlazoArt202 ⟨24⟩ = true ∧
    ventaDirectaParticularesEnPlazoArt202 ⟨25⟩ = false ∧
    imputacionBienSinPostoresValidaArt203 ⟨10000⟩ ⟨5000⟩ = true ∧
    imputacionBienSinPostoresValidaArt203 ⟨10000⟩ ⟨5001⟩ = false ∧
    procedeSegundoSenalamientoArt204 true false = true ∧
    puedeLiberarBienesArt205 true true = true ∧
    prohibidoAdquirirEnRemateArt206 false false false 0 0 = false ∧
    prohibidoAdquirirEnRemateArt206 false false false 1 0 = true ∧
    prohibidoAdquirirEnRemateArt206 false false false 4 0 = true ∧
    prohibidoAdquirirEnRemateArt206 false false false 5 0 = false ∧
    prohibidoAdquirirEnRemateArt206 false false false 0 1 = true ∧
    prohibidoAdquirirEnRemateArt206 false false false 0 2 = true ∧
    prohibidoAdquirirEnRemateArt206 false false false 0 3 = false ∧
    procedeNulidadRemateArt207 true false ⟨6⟩ false = true ∧
    procedeNulidadRemateArt207 true false ⟨7⟩ false = false ∧
    adjudicacionPreferenteAcreedorValidaArt208 true = true ∧
    apelacionEntregaRemateEnPlazoArt209 ⟨3⟩ = true ∧
    apelacionEntregaRemateEnPlazoArt209 ⟨4⟩ = false ∧
    costasRecaudacionACargoCoactivadoArt210 true = true ∧
    imputacionProductoRemateValidaArt211 true = true ∧
    excepcionCoactivaAdmisibleArt212 .incompetenciaEjecutor = true ∧
    demandaExcepcionesEnPlazoArt214 ⟨20⟩ = true ∧
    demandaExcepcionesEnPlazoArt214 ⟨21⟩ = false := by
  decide

example :
    sancionQuejaEjecutorValidaArt216 false false false ⟨0⟩ = true ∧
    sancionQuejaEjecutorValidaArt216 true false false ⟨19⟩ = false ∧
    sancionQuejaEjecutorValidaArt216 true false false ⟨20⟩ = true ∧
    sancionQuejaEjecutorValidaArt216 true false false ⟨400⟩ = true ∧
    sancionQuejaEjecutorValidaArt216 true false false ⟨401⟩ = false ∧
    esParteContenciosaValidaArt227 .actor = true ∧
    remisionExcepcionesEnPlazoArt279 ⟨5⟩ = true ∧
    remisionExcepcionesEnPlazoArt279 ⟨6⟩ = false ∧
    remisionTerceriaEnPlazoArt286 ⟨48⟩ = true ∧
    remisionTerceriaEnPlazoArt286 ⟨49⟩ = false ∧
    contestacionTerceriaEnPlazoArt287 ⟨10⟩ = true ∧
    contestacionTerceriaEnPlazoArt287 ⟨11⟩ = false ∧
    terminoPruebaTerceriaValidoArt288 true ⟨10⟩ = true ∧
    terminoPruebaTerceriaValidoArt288 true ⟨11⟩ = false ∧
    comisionJuezCivilTerceriaValidaArt289 true = true ∧
    pagoPorConsignacionValidoArt290 true true true = true ∧
    contestacionConsignacionDobleEnPlazoArt295 true ⟨10⟩ = true ∧
    contestacionConsignacionDobleEnPlazoArt295 true ⟨11⟩ = false ∧
    remisionConflictoCompetenciaEnPlazoArt301 ⟨48⟩ = true ∧
    remisionConflictoCompetenciaEnPlazoArt301 ⟨49⟩ = false ∧
    tramiteQuejaJudicialEnPlazoArt302 ⟨5⟩ ⟨5⟩ = true ∧
    tramiteQuejaJudicialEnPlazoArt302 ⟨6⟩ ⟨5⟩ = false ∧
    tramiteQuejaJudicialEnPlazoArt302 ⟨5⟩ ⟨6⟩ = false ∧
    escritoQuejaJudicialCompletoArt303 true true true true = true ∧
    sancionQuejaInfundadaValidaArt304 false ⟨0⟩ = true ∧
    sancionQuejaInfundadaValidaArt304 true ⟨39⟩ = false ∧
    sancionQuejaInfundadaValidaArt304 true ⟨40⟩ = true ∧
    sancionQuejaInfundadaValidaArt304 true ⟨400⟩ = true ∧
    sancionQuejaInfundadaValidaArt304 true ⟨401⟩ = false ∧
    accionPagoIndebidoEnPlazoArt305 ⟨3⟩ false = true ∧
    accionPagoIndebidoEnPlazoArt305 ⟨4⟩ false = false ∧
    procedeDevolucionOficioImpugnacionArt305_1 true ⟨3⟩ = true ∧
    procedeDevolucionOficioImpugnacionArt305_1 true ⟨4⟩ = false ∧
    procedeReclamoAdminPagoIndebidoArt306 true false = true ∧
    procedeAccionDirectaPagoIndebidoArt307 true = true ∧
    reembolsoOCompensacionValidaArt308 true ⟨60⟩ false = true ∧
    reembolsoOCompensacionValidaArt308 true ⟨61⟩ false = false := by
  decide

example :
    aplicaDerechoPenalComunSupletorioArt310 false = true ∧
    aplicaNormaPunitivaRetroactivaArt311 true false false = true ∧
    excusableDesconocimientoPenalTributarioArt312 true = true ∧
    infraccionBajoJurisdiccionEcuatorianaArt313 true false = true ∧
    esInfraccionTributariaArt314 true true = true ∧
    esInfraccionClasificadaArt315 .contravencion = true ∧
    bastaTransgresionParaSancionArt316 true = true ∧
    responsablePorEnganoArt317 true = true ∧
    responsabilidadSolidariaEntidadArt321 true = true ∧
    incluyeCostasProcesalesArt322 true = true ∧
    esPenaTributariaLegalArt323 .multa true = true ∧
    criterioBaseSancionPecuniariaArt329 true = true ∧
    clausuraEstablecimientoValidaArt329_1 ⟨0⟩ false = false ∧
    clausuraEstablecimientoValidaArt329_1 ⟨1⟩ false = true ∧
    clausuraEstablecimientoValidaArt329_1 ⟨3⟩ false = true ∧
    clausuraEstablecimientoValidaArt329_1 ⟨4⟩ false = false ∧
    procedeSuspensionActividadesSustitutivaArt329_2 true = true ∧
    procedeRehabilitacionPatenteArt329_5 ⟨0⟩ false = false ∧
    procedeRehabilitacionPatenteArt329_5 ⟨1⟩ false = true ∧
    suspensionCargoPublicoValidaArt329_6 ⟨0⟩ false = false ∧
    suspensionCargoPublicoValidaArt329_6 ⟨1⟩ false = true ∧
    suspensionCargoPublicoValidaArt329_6 ⟨30⟩ false = true ∧
    suspensionCargoPublicoValidaArt329_6 ⟨31⟩ false = false ∧
    procedeDestitucionCargoArt329_7 true false = true ∧
    controlEjecucionSancionPublicaArt329_8 true true true = true ∧
    extingueAccionOSancionTributariaArt338 .prescripcion = true ∧
    accionContravencionPrescritaArt340 ⟨2⟩ = false ∧
    accionContravencionPrescritaArt340 ⟨3⟩ = true ∧
    penaPecuniariaPrescritaArt341 ⟨4⟩ false = false ∧
    penaPecuniariaPrescritaArt341 ⟨5⟩ false = true ∧
    subsisteDeberTrasPagoMultaArt352 true = true ∧
    sancionPorResolucionEscritaValidaArt355 true = true ∧
    procedeEjercicioAccionContravencionalArt362 true false = true ∧
    sumarioSancionadorValidoArt363 true ⟨4⟩ = false ∧
    sumarioSancionadorValidoArt363 true ⟨5⟩ = true ∧
    impugnacionSancionAdmisibleArt364 true = true ∧
    gacetaDigitalAplicableDG2 true true = true ∧
    procedeBajaObligacionMenorUnSBUDG1_2 ⟨46000⟩ ⟨46000⟩ false ⟨0⟩ = false ∧
    procedeBajaObligacionMenorUnSBUDG1_2 ⟨46000⟩ ⟨46000⟩ false ⟨1⟩ = true ∧
    procedeBajaObligacionMenorUnSBUDG1_2 ⟨46001⟩ ⟨46000⟩ false ⟨1⟩ = false ∧
    configuraNegativaTacitaTransitoriaDTU true false ⟨180⟩ = false ∧
    configuraNegativaTacitaTransitoriaDTU true false ⟨181⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelA.CodigoTributario.Bloque03
