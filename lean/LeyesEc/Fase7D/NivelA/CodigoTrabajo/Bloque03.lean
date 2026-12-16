import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque03

Formalización granular integral de las 105 unidades del Bloque03 del
**Código del Trabajo** (`codigo-del-trabajo`, Arts. 191–291, excluyendo los
núcleos artesanales `art-196` y `art-216` ya formalizados en el módulo padre):
- Indemnización por separación por causas del trabajador, cambio de ocupación
  sin consentimiento (60 días), liquidación de negocios (1 mes / 1 año) y
  contrato por obra o destajo (Arts. 191–195)
- Despido ineficaz por embarazo, maternidad o dirigencia sindical: acción (30 días),
  recargo del 10 %, indemnización adicional de 1 año y discriminación (Arts. 195-1–195-3)
- Fondo de reserva, cómputo acumulado, solidaridad patronal, inembargabilidad,
  depósito en IESS, pago directo con interés 6 % y recargo judicial 50 %,
  préstamos hipotecarios (6 %, 3 dividendos, compensación 10 %/90 %) y
  pensiones jubilares (Arts. 197–219)
- Contratación colectiva, legitimación (>50 %, máx. 15), plazos de negociación
  (48h, 15d, 30d) y restricciones en sector público (240h), Tribunal de
  Conciliación y Arbitraje (24h, 3d, 48h, 6d, 3d, 2d), protección frente a
  despido (12 meses), revisión (2 años, 60 días) y contrato colectivo
  obligatorio por rama y provincia (2/3 partes, 15 días oposición, 2 años) (Arts. 220–261)
- Modalidades especiales: trabajo remunerado del hogar (edad 18/15 años, 5 días / 40h),
  trabajo a domicilio (libreta, multa tope 1/6, inspección >5 obreros) y
  trabajo artesanal (15 operarios, 5 aprendices, maestro ≥18 años) (Arts. 262–291).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-del-trabajo"
def codigoPadre : String := "CodigoTrabajo"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-191", "art-192", "art-193", "art-194", "art-195", "art-195-1", "art-195-2", "art-195-3"
  , "art-197", "art-198", "art-199", "art-200", "art-201", "art-202", "art-203", "art-204"
  , "art-205", "art-206", "art-207", "art-208", "art-209", "art-210", "art-211", "art-212"
  , "art-213", "art-214", "art-215", "art-217", "art-218", "art-219", "art-220", "art-221"
  , "art-222", "art-223", "art-224", "art-225", "art-226", "art-227", "art-228", "art-229"
  , "art-230", "art-231", "art-232", "art-233", "art-234", "art-235", "art-236", "art-237"
  , "art-238", "art-239", "art-240", "art-241", "art-242", "art-243", "art-244", "art-245"
  , "art-246", "art-247", "art-247-innum-1", "art-248", "art-249", "art-250", "art-251", "art-252"
  , "art-253", "art-254", "art-255", "art-256", "art-257", "art-258", "art-259", "art-260"
  , "art-261", "art-262", "art-262-1", "art-263", "art-264", "art-265", "art-266", "art-267"
  , "art-268", "art-268-innum-1", "art-269", "art-270", "art-271", "art-272", "art-273", "art-274"
  , "art-275", "art-276", "art-277", "art-278", "art-279", "art-280", "art-281", "art-282"
  , "art-283", "art-284", "art-285", "art-286", "art-287", "art-288", "art-289", "art-290"
  , "art-291"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive CausalDespidoIneficazArt195_1 where
  | embarazoGestacionOMaternidad
  | dirigenteSindicalEnFuncionesArt187
  deriving DecidableEq, Repr, BEq

inductive ExcepcionEmbargoFondoReservaArt200 where
  | retencionIndemnizacionAbandonoODelito
  | compensacionPrestamoHipotecarioParagrafo2
  deriving DecidableEq, Repr, BEq

inductive FinPrestamoHipotecarioArt206 where
  | adquisicionOConstruccionCasaSinVivienda
  | adquisicionFincaAgricolaSinFinca
  | reparacionAmpliacionOMejoraViviendaFamiliar
  deriving DecidableEq, Repr, BEq

structure ReclamacionColectivaArt226 where
  designaAutoridad : Bool
  identificaReclamantesYCredenciales : Bool
  identificaRequeridoYLugarNotificacion : Bool
  fundamentosYPuntosEnDesacuerdo : Bool
  designaYAceptaVocalesTribunal : Bool
  domicilioLegalYAcompanaPruebas : Bool
  deriving DecidableEq, Repr, BEq

structure ContestacionReclamacionArt228 where
  designaAutoridad : Bool
  pronunciamientoExpresoAdmiteONiega : Bool
  deduceExcepciones : Bool
  designaYAceptaVocalesTribunal : Bool
  fijaDomicilioLegal : Bool
  acompanaPruebasYRepresentacion : Bool
  deriving DecidableEq, Repr, BEq

structure ContenidoMinimoContratoColectivoArt237 where
  horasTrabajo : Bool
  montoRemuneraciones : Bool
  intensidadYCalidad : Bool
  descansosYVacaciones : Bool
  subsidioFamiliar : Bool
  demasCondiciones : Bool
  deriving DecidableEq, Repr, BEq

inductive DuracionContratoColectivoArt239 where
  | tiempoIndefinido
  | tiempoFijo
  | duracionEmpresaUObraDeterminada
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 191 CT: trabajador que se separa por causas del Art. 173 tiene derecho a
    indemnizaciones de los Arts. 187 y 188 y bonificaciones del capítulo. -/
def derechoIndemnizacionDespidoIndirectoArt191 (separaPorCausalArt173 : Bool) : Bool :=
  separaPorCausalArt173

/-- Art. 192 CT: cambio de ocupación actual sin consentimiento equivale a despido
    intempestivo si reclama dentro de `60` días; excepción de bomberos por profesión. -/
def plazoReclamoCambioOcupacionDiasArt192 : Dias := ⟨60⟩

def cambioOcupacionEsDespidoArt192
    (esObreroBomberosPorProfesion consentimientoTrabajador : Bool)
    (diasDesdeOrden : Dias) : Bool :=
  !esObreroBomberosPorProfesion &&
  !consentimientoTrabajador &&
  decide (diasDesdeOrden.valor ≤ plazoReclamoCambioOcupacionDiasArt192.valor)

/-- Art. 193 CT: liquidación definitiva de negocios con aviso previo de `1` mes;
    reapertura dentro de `1` año obliga a readmitir en mismas o mejores condiciones. -/
def anticipacionAvisoLiquidacionMesesArt193 : Meses := ⟨1⟩
def plazoReaperturaObligaReadmisionAniosArt193 : Anios := ⟨1⟩

def avisoLiquidacionValidoArt193
    (mesesAnticipacion : Meses) (pagaBonif185EIndemn188 : Bool) : Bool :=
  decide (mesesAnticipacion.valor ≥ anticipacionAvisoLiquidacionMesesArt193.valor) &&
  pagaBonif185EIndemn188

def obligadoReadmitirPorReaperturaArt193
    (reabreMismaEmpresa : Bool) (aniosDesdeCierre : Anios) : Bool :=
  reabreMismaEmpresa &&
  decide (aniosDesdeCierre.valor ≤ plazoReaperturaObligaReadmisionAniosArt193.valor)

/-- Art. 194 CT: incumplimiento o interrupción patronal en obra o destajo obliga a
    pagar parte ejecutada más recargo discrecional fijado por autoridad. -/
def pagoObraInterrumpidaArt194
    (empleadorIncumpleOInterrumpe esRegimenArtesanalEspecial : Bool)
    (valorEjecutado : CentavosUSD) (recargoAutoridadBps : PuntosBase) : CentavosUSD :=
  if empleadorIncumpleOInterrumpe && !esRegimenArtesanalEspecial then
    ⟨valorEjecutado.valor + aplicarPuntosBase valorEjecutado.valor recargoAutoridadBps⟩
  else ⟨0⟩

/-- Art. 195 CT: si el trabajador rehúye concluir la obra, rebaja del `1 %` (`100` bps)
    sobre el precio pactado por cada día de retardo hasta la entrega. -/
def rebajaDiariaRetardoObraBpsArt195 : PuntosBase := ⟨100⟩

def rebajaPorRetardoObraArt195
    (precioPactado : CentavosUSD) (diasRetardo : Dias) : CentavosUSD :=
  ⟨(precioPactado.valor * rebajaDiariaRetardoObraBpsArt195.valor * diasRetardo.valor) / 10000⟩

/-- Art. 195-1 CT: ineficacia del despido de embarazadas/maternidad y dirigentes sindicales. -/
def despidoEsIneficazArt195_1 (causal : CausalDespidoIneficazArt195_1) (enAmparoLegal : Bool) : Bool :=
  match causal with
  | .embarazoGestacionOMaternidad => enAmparoLegal
  | .dirigenteSindicalEnFuncionesArt187 => enAmparoLegal

/-- Art. 195-2 CT: acción de despido ineficaz ante Juez del Trabajo en máximo `30` días. -/
def plazoAccionDespidoIneficazDiasArt195_2 : Dias := ⟨30⟩

def accionDespidoIneficazEnPlazoArt195_2
    (diasDesdeDespido : Dias) (anteJuezTrabajoJurisdiccionDespido : Bool) : Bool :=
  anteJuezTrabajoJurisdiccionDespido &&
  decide (diasDesdeDespido.valor ≤ plazoAccionDespidoIneficazDiasArt195_2.valor)

/-- Art. 195-3 CT: recargo del `10 %` (`1000` bps) sobre remuneraciones pendientes e
    indemnización adicional de `1` año (`12` meses) por no reintegro o discriminación. -/
def recargoRemuneracionesIneficazBpsArt195_3 : PuntosBase := ⟨1000⟩
def mesesIndemnizacionAdicionalIneficazArt195_3 : Meses := ⟨12⟩

def remuneracionesPendientesConRecargoArt195_3 (remuneracionPendiente : CentavosUSD) : CentavosUSD :=
  ⟨remuneracionPendiente.valor + aplicarPuntosBase remuneracionPendiente.valor recargoRemuneracionesIneficazBpsArt195_3⟩

def indemnizacionAdicionalIneficazArt195_3
    (optaNoContinuarOEsDiscriminacion : Bool) (remuneracionMensual : CentavosUSD) : CentavosUSD :=
  if optaNoContinuarOEsDiscriminacion then
    ⟨remuneracionMensual.valor * mesesIndemnizacionAdicionalIneficazArt195_3.valor⟩
  else ⟨0⟩

/-- Art. 197 CT: suma del tiempo anterior y posterior con el mismo empleador para superar
    el umbral de `1` año (`12` meses) de fondo de reserva. -/
def umbralMesesFondoReservaArt197 : Meses := ⟨12⟩

def acumulaFondoReservaConRetornoArt197
    (mesesAnteriores mesesPosteriores : Meses) (mismoEmpleador : Bool) : Bool :=
  let total := if mismoEmpleador then mesesAnteriores.valor + mesesPosteriores.valor else mesesPosteriores.valor
  decide (total > umbralMesesFondoReservaArt197.valor)

/-- Art. 198 CT: sucesor es solidariamente responsable por fondo de reserva adeudado y
    el cambio de empleador no interrumpe el cómputo de años de servicio. -/
def sucesorSolidarioFondoReservaArt198 (cambioDuenoOTenedor : Bool) : Bool :=
  cambioDuenoOTenedor

/-- Art. 199 CT: indisponibilidad del fondo de reserva fuera de los casos expresos del Código. -/
def disposicionFondoReservaValidaArt199 (casoExpresoCodigo : Bool) : Bool :=
  casoExpresoCodigo

/-- Art. 200 CT: inembargabilidad e irrenunciabilidad del fondo de reserva, salvo retención
    por abandono/delito en sentencia o compensación por préstamos hipotecarios. -/
def afectacionFondoReservaPermitidaArt200 (ex : Option ExcepcionEmbargoFondoReservaArt200) : Bool :=
  match ex with
  | some .retencionIndemnizacionAbandonoODelito => true
  | some .compensacionPrestamoHipotecarioParagrafo2 => true
  | none => false

/-- Art. 201 CT: depósito mensual en el IESS cuando está afiliado y no eligió pago mensual directo. -/
def debeDepositarEnIESSArt201 (afiliadoIESS eligioPagoMensualDirecto : Bool) : Bool :=
  afiliadoIESS && !eligioPagoMensualDirecto

/-- Art. 202 CT: entrega directa a no afiliado con interés del `6 %` (`600` bps) anual y
    recargo judicial del `50 %` (`5000` bps) si la sentencia acepta la demanda en todo o parte. -/
def interesAnualFondoReservaBpsArt202 : PuntosBase := ⟨600⟩
def recargoJudicialFondoReservaBpsArt202 : PuntosBase := ⟨5000⟩

def liquidacionDirectaFondoReservaArt202
    (noAfiliadoIESS esTrabajadorAgricola sentenciaFavorable : Bool)
    (capital : CentavosUSD) (aniosDevengados : Anios) : CentavosUSD :=
  if noAfiliadoIESS && !esTrabajadorAgricola then
    let interes := (capital.valor * interesAnualFondoReservaBpsArt202.valor * aniosDevengados.valor) / 10000
    let subtotal := capital.valor + interes
    let recargo := if sentenciaFavorable then aplicarPuntosBase subtotal recargoJudicialFondoReservaBpsArt202 else 0
    ⟨subtotal + recargo⟩
  else ⟨0⟩

/-- Art. 203 CT: derecho de los deudos al fondo de reserva por fallecimiento del trabajador. -/
def derechoDeudosFondoReservaArt203 (fallecioTrabajador esDeudoHabilitado : Bool) : Bool :=
  fallecioTrabajador && esDeudoHabilitado

/-- Art. 204 CT: sin prueba plena del monto adeudado, se toma el promedio de los `3` últimos años. -/
def aniosPromedioSupletorioArt204 : Anios := ⟨3⟩

def basePromedioSinPruebaPlenaArt204 (montoAcumuladoUltimosTresAnios : CentavosUSD) : CentavosUSD :=
  ⟨montoAcumuladoUltimosTresAnios.valor / aniosPromedioSupletorioArt204.valor⟩

/-- Art. 205 CT: facultad patronal de conceder préstamos hipotecarios a pedido de la mayoría
    cuando no tiene obligación de depositar en el IESS. -/
def puedeConcederPrestamoHipotecarioArt205
    (sinObligacionDepositoIESS pedidoMayoriaTrabajadores : Bool) : Bool :=
  sinObligacionDepositoIESS && pedidoMayoriaTrabajadores

/-- Art. 206 CT: fines taxativos para los cuales pueden concederse préstamos hipotecarios. -/
def finPrestamoHipotecarioValidoArt206
    (fin : FinPrestamoHipotecarioArt206) (yaPoseeViviendaOFinca : Bool) : Bool :=
  match fin with
  | .adquisicionOConstruccionCasaSinVivienda => !yaPoseeViviendaOFinca
  | .adquisicionFincaAgricolaSinFinca => !yaPoseeViviendaOFinca
  | .reparacionAmpliacionOMejoraViviendaFamiliar => true

/-- Art. 207 CT: interés máximo del `6 %` (`600` bps) anual e inversión exclusiva en trabajadores. -/
def tasaMaxInteresPrestamoBpsArt207 : PuntosBase := ⟨600⟩

def interesPrestamoValidoArt207
    (tasaBps : PuntosBase) (beneficioExclusivoTrabajadores : Bool) : Bool :=
  decide (tasaBps.valor ≤ tasaMaxInteresPrestamoBpsArt207.valor) && beneficioExclusivoTrabajadores

/-- Art. 208 CT: obligación de seguro de desgravamen en IESS; falta de pago de `3`
    dividendos da lugar a caducidad del seguro y terminación del contrato. -/
def dividendosMoraCaducidadSeguroArt208 : Nat := 3

def caducaSeguroDesgravamenArt208 (tieneSeguroIESS : Bool) (dividendosImpagos : Nat) : Bool :=
  tieneSeguroIESS && decide (dividendosImpagos ≥ dividendosMoraCaducidadSeguroArt208)

/-- Art. 209 CT: préstamo de amortización gradual cuando examen médico impide seguro de desgravamen. -/
def procedeAmortizacionGradualArt209 (rechazadoPorExamenMedico : Bool) : Bool :=
  rechazadoPorExamenMedico

/-- Art. 210 CT: cancelación de deuda hipotecaria y gravamen a la muerte del deudor o vencimiento. -/
def cancelaDeudaYGravamenArt210 (muerteDeudorOVencimientoPlazo : Bool) : Bool :=
  muerteDeudorOVencimientoPlazo

/-- Art. 211 CT: obligación de mantener reservas necesarias pese a inversión hipotecaria. -/
def reservaLiquidezObligatoriaArt211 (mantieneReservasSeparacion : Bool) : Bool :=
  mantieneReservasSeparacion

/-- Art. 212 CT: compensación al separarse debiendo préstamo: `10 %` (`1000` bps) a deuda
    hipotecaria y `90 %` (`9000` bps) al trabajador. -/
def porcentajeRetencionHipotecaBpsArt212 : PuntosBase := ⟨1000⟩
def porcentajeEntregaTrabajadorBpsArt212 : PuntosBase := ⟨9000⟩

def distribucionFondoConPrestamoArt212 (fondo : CentavosUSD) : CentavosUSD × CentavosUSD :=
  ( ⟨aplicarPuntosBase fondo.valor porcentajeRetencionHipotecaBpsArt212⟩
  , ⟨aplicarPuntosBase fondo.valor porcentajeEntregaTrabajadorBpsArt212⟩ )

/-- Art. 213 CT: el trabajador puede pactar un porcentaje mayor al `10 %` (`1000` bps) para
    amortizar su préstamo hipotecario, hasta el `100 %` (`10000` bps). -/
def porcentajeMinimoCompensacionBpsArt213 : PuntosBase := ⟨1000⟩
def porcentajeMaximoCompensacionBpsArt213 : PuntosBase := ⟨10000⟩

def porcentajePactadoCompensacionValidoArt213 (porcentajeBps : PuntosBase) : Bool :=
  decide (porcentajeBps.valor ≥ porcentajeMinimoCompensacionBpsArt213.valor &&
          porcentajeBps.valor ≤ porcentajeMaximoCompensacionBpsArt213.valor)

/-- Art. 214 CT: reglamentación presidencial del descuento de títulos hipotecarios previo
    dictamen del Consejo Directivo del IESS. -/
def reglamentacionDescuentoTitulosValidaArt214
    (dictamenPrevioConsejoIESS expedidaPorPresidente : Bool) : Bool :=
  dictamenPrevioConsejoIESS && expedidaPorPresidente

/-- Art. 215 CT: disponibilidad del fondo para aún no incorporados con obligación de depósito IESS. -/
def disponibilidadFondoNoIncorporadoArt215
    (obligacionDepositoIESS cumpleNormasAfiliados : Bool) : Bool :=
  obligacionDepositoIESS && cumpleNormasAfiliados

/-- Art. 217 CT: fallecimiento de jubilado otorga a herederos pensión igual durante `1` año (`12` meses). -/
def duracionPensionHerederosMesesArt217 : Meses := ⟨12⟩

def pensionHerederosJubiladoArt217
    (enGocePensionJubilar : Bool) (mesesTranscurridos : Meses) (pensionCausante : CentavosUSD) : CentavosUSD :=
  if enGocePensionJubilar && mesesTranscurridos.valor ≤ duracionPensionHerederosMesesArt217.valor then
    pensionCausante
  else ⟨0⟩

/-- Art. 219 CT: exención absoluta de impuestos sobre las pensiones jubilares (`0` centavos). -/
def impuestoPensionJubilarPermitidoArt219 (impuestoCentavos : CentavosUSD) : Bool :=
  decide (impuestoCentavos.valor == 0)

/-- Art. 220 CT: el contrato colectivo ampara a todos los trabajadores de la entidad o empresa
    sin discriminación, estén o no sindicalizados. -/
def amparaContratoColectivoArt220 (perteneceAEntidadOEmpresa _sindicalizado : Bool) : Bool :=
  perteneceAEntidadOEmpresa

/-- Art. 221 CT: legitimación sindical (> `50 %`, `5000` bps) y tope de `15` representantes
    principales en comité central único del sector público o finalidad social. -/
def umbralRepresentacionBpsArt221 : PuntosBase := ⟨5000⟩
def maxRepresentantesComiteCentralArt221 : Nat := 15

def legitimadoContratoColectivoArt221
    (esSectorPublicoOFinalidadSocial existeComiteEmpresa : Bool)
    (afiliadosBps : PuntosBase) (numRepresentantesPrincipales : Nat) : Bool :=
  if esSectorPublicoOFinalidadSocial then
    decide (afiliadosBps.valor > umbralRepresentacionBpsArt221.valor &&
            afiliadosBps.valor ≤ 10000 &&
            numRepresentantesPrincipales ≥ 1 &&
            numRepresentantesPrincipales ≤ maxRepresentantesComiteCentralArt221)
  else if existeComiteEmpresa then
    true
  else
    decide (afiliadosBps.valor > umbralRepresentacionBpsArt221.valor && afiliadosBps.valor ≤ 10000)

/-- Art. 222 CT: justificación de capacidad de representantes de trabajadores y empleadores. -/
def capacidadRepresentacionColectivaArt222
    (esParteTrabajadora tieneEstatutosYNombramiento conformeDerechoComun : Bool) : Bool :=
  if esParteTrabajadora then tieneEstatutosYNombramiento else conformeDerechoComun

/-- Art. 223 CT: notificación del proyecto de contrato colectivo en el término de `48` horas. -/
def terminoNotificacionProyectoHorasArt223 : Horas := ⟨48⟩

def notificacionProyectoEnTerminoArt223 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ terminoNotificacionProyectoHorasArt223.valor)

/-- Art. 224 CT: inicio de negociación tras `15` días, conclusión en máximo `30` días
    (salvo prórroga), y prohibiciones del sector público incluyendo base de `240` horas. -/
def plazoInicioNegociacionDiasArt224 : Dias := ⟨15⟩
def plazoMaxNegociacionDiasArt224 : Dias := ⟨30⟩
def horasBaseMensualExtraArt224 : Horas := ⟨240⟩

def negociacionColectivaValidaArt224
    (diasDesdeNotificacion diasDuracionNegociacion : Dias)
    (acuerdoProrroga esSectorPublico superaMandatosOLey : Bool)
    (horasBaseCalculo : Horas) : Bool :=
  let tiempoOk :=
    decide (diasDesdeNotificacion.valor ≥ plazoInicioNegociacionDiasArt224.valor) &&
    (acuerdoProrroga || decide (diasDuracionNegociacion.valor ≤ plazoMaxNegociacionDiasArt224.valor))
  let sectorPublicoOk :=
    !esSectorPublico ||
    (!superaMandatosOLey && decide (horasBaseCalculo.valor == horasBaseMensualExtraArt224.valor))
  tiempoOk && sectorPublicoOk

/-- Art. 225 CT: falta de acuerdo remite exclusivamente los puntos en desacuerdo al Tribunal. -/
def competenciaTribunalArbitrajeArt225 (acuerdoTotal esPuntoEnDesacuerdo : Bool) : Bool :=
  !acuerdoTotal && esPuntoEnDesacuerdo

/-- Art. 226 CT: verificación de los seis requisitos de contenido y prueba de la reclamación. -/
def reclamacionColectivaCompletaArt226 (r : ReclamacionColectivaArt226) : Bool :=
  r.designaAutoridad && r.identificaReclamantesYCredenciales &&
  r.identificaRequeridoYLugarNotificacion && r.fundamentosYPuntosEnDesacuerdo &&
  r.designaYAceptaVocalesTribunal && r.domicilioLegalYAcompanaPruebas

/-- Art. 227 CT: notificación dentro de `24` horas y `3` días para contestar la reclamación. -/
def plazoNotificacionDirectorHorasArt227 : Horas := ⟨24⟩
def plazoContestacionDiasArt227 : Dias := ⟨3⟩

def tramiteNotificacionReclamacionValidoArt227
    (horasNotificacion : Horas) (diasConcedidosContestacion : Dias) : Bool :=
  decide (horasNotificacion.valor ≤ plazoNotificacionDirectorHorasArt227.valor &&
          diasConcedidosContestacion.valor == plazoContestacionDiasArt227.valor)

/-- Art. 228 CT: verificación de los seis requisitos de la contestación a la reclamación. -/
def contestacionCompletaArt228 (c : ContestacionReclamacionArt228) : Bool :=
  c.designaAutoridad && c.pronunciamientoExpresoAdmiteONiega && c.deduceExcepciones &&
  c.designaYAceptaVocalesTribunal && c.fijaDomicilioLegal && c.acompanaPruebasYRepresentacion

/-- Art. 229 CT: contestación totalmente favorable habilita convocatoria directa a suscripción. -/
def procedeSuscripcionDirectaArt229 (contestacionTotalmenteFavorable : Bool) : Bool :=
  contestacionTotalmenteFavorable

/-- Art. 230 CT: convocatoria a audiencia de conciliación dentro de las `48` horas subsiguientes. -/
def terminoAudienciaConciliacionHorasArt230 : Horas := ⟨48⟩

def convocatoriaAudienciaConciliacionEnTerminoArt230
    (contestacionTotalmenteFavorable : Bool) (horasDesdeVencimiento : Horas) : Bool :=
  !contestacionTotalmenteFavorable &&
  decide (horasDesdeVencimiento.valor ≤ terminoAudienciaConciliacionHorasArt230.valor)

/-- Art. 231 CT: término de `6` días para indagaciones, `3` días para resolución y `2` días
    para pedir y resolver aclaración o ampliación. -/
def terminoIndagacionesDiasArt231 : Dias := ⟨6⟩
def terminoResolucionArbitralDiasArt231 : Dias := ⟨3⟩
def terminoAclaracionAmpliacionDiasArt231 : Dias := ⟨2⟩

def plazosResolucionArbitralValidosArt231
    (diasIndagacion diasResolucion diasPedidoAclaracion diasResolucionAclaracion : Dias) : Bool :=
  decide (diasIndagacion.valor ≤ terminoIndagacionesDiasArt231.valor &&
          diasResolucion.valor ≤ terminoResolucionArbitralDiasArt231.valor &&
          diasPedidoAclaracion.valor ≤ terminoAclaracionAmpliacionDiasArt231.valor &&
          diasResolucionAclaracion.valor ≤ terminoAclaracionAmpliacionDiasArt231.valor)

/-- Art. 232 CT: efectos obligatorios de contestación afirmativa, acuerdo o fallo arbitral. -/
def tieneEfectoContratoColectivoArt232
    (contestacionAfirmativa acuerdoConciliacion resolucionTribunal : Bool) : Bool :=
  contestacionAfirmativa || acuerdoConciliacion || resolucionTribunal

/-- Art. 233 CT: indemnización de `12` meses por despido de trabajador estable durante trámites
    y prohibición de presentar pliego sobre asuntos en negociación. -/
def mesesIndemnizacionDespidoNegociacionArt233 : Meses := ⟨12⟩

def indemnizacionDespidoDuranteNegociacionArt233
    (despidoDuranteTramite esTrabajadorEstable : Bool) (remuneracionMensual : CentavosUSD) : CentavosUSD :=
  if despidoDuranteTramite && esTrabajadorEstable then
    ⟨remuneracionMensual.valor * mesesIndemnizacionDespidoNegociacionArt233.valor⟩
  else ⟨0⟩

def pliegoSobreAsuntoEnNegociacionAdmisibleArt233 (enNegociacion : Bool) : Bool :=
  !enNegociacion

/-- Art. 234 CT: archivo inmediato de pliego que contenga temas del contrato colectivo vigente. -/
def debeArchivarPliegoDuplicadoArt234 (contratoVigente contieneTemasDelContrato : Bool) : Bool :=
  contratoVigente && contieneTemasDelContrato

/-- Art. 235 CT: facultad de declarar huelga si notificada la revisión se despide trabajadores. -/
def habilitadaHuelgaPorDespidoEnRevisionArt235
    (proyectoRevisionNotificado despidioTrabajador : Bool) : Bool :=
  proyectoRevisionNotificado && despidioTrabajador

/-- Art. 236 CT: contrato colectivo por escrito, ante autoridad competente y por triplicado (`3`). -/
def ejemplaresContratoColectivoArt236 : Nat := 3

def formalidadContratoColectivoValidaArt236
    (porEscrito anteAutoridadCompetente : Bool) (numEjemplares : Nat) : Bool :=
  porEscrito && anteAutoridadCompetente &&
  decide (numEjemplares == ejemplaresContratoColectivoArt236)

/-- Art. 237 CT: verificación de los seis elementos mínimos del contrato colectivo. -/
def contenidoMinimoCompletoArt237 (c : ContenidoMinimoContratoColectivoArt237) : Bool :=
  c.horasTrabajo && c.montoRemuneraciones && c.intensidadYCalidad &&
  c.descansosYVacaciones && c.subsidioFamiliar && c.demasCondiciones

/-- Art. 238 CT: indicación obligatoria de empresas/dependencias y circunscripción territorial. -/
def determinaAmbitoTerritorialYEmpresarialArt238
    (indicaEmpresa indicaCircunscripcion : Bool) : Bool :=
  indicaEmpresa && indicaCircunscripcion

/-- Art. 239 CT: modalidades temporales admitidas para la celebración del contrato colectivo. -/
def modalidadDuracionAdmitidaArt239 (d : DuracionContratoColectivoArt239) : Bool :=
  match d with
  | .tiempoIndefinido => true
  | .tiempoFijo => true
  | .duracionEmpresaUObraDeterminada => true

/-- Art. 240 CT: fijación del número de miembros de la asociación y del total de trabajadores. -/
def constanciaNumericaColectivoValidaArt240
    (fijaMiembrosAsociacion fijaTotalTrabajadores : Bool) : Bool :=
  fijaMiembrosAsociacion && fijaTotalTrabajadores

/-- Art. 241 CT: estipulación de suspensión temporal, plazo máximo y efecto remunerativo. -/
def clausulaSuspensionColectivoValidaArt241
    (admiteSuspension fijaTiempoMaximo determinaRemuneracion : Bool) : Bool :=
  !admiteSuspension || (fijaTiempoMaximo && determinaRemuneracion)

/-- Art. 242 CT: legitimación activa de la asociación en nombre propio y acción personal individual. -/
def puedeEjercerAccionColectivaArt242
    (esAsociacionParte esTrabajadorAccionPersonal : Bool) : Bool :=
  esAsociacionParte || esTrabajadorAccionPersonal

/-- Art. 243 CT: continuidad laboral en condiciones pactadas tras disolución de la asociación. -/
def subsistenCondicionesTrasDisolucionAsociacionArt243 (asociacionDisuelta : Bool) : Bool :=
  asociacionDisuelta

/-- Art. 244 CT: prevalencia de cláusulas del contrato colectivo sobre contratos individuales contrarios. -/
def prevaleceClausulaColectivaArt244 (contratoIndividualContravieneColectivo : Bool) : Bool :=
  contratoIndividualContravieneColectivo

/-- Art. 245 CT: edad mínima de `18` años para intervenir como representante sindical. -/
def edadMinimaRepresentanteColectivoArt245 : Anios := ⟨18⟩

def representanteAsociacionHabilArt245 (edad : Anios) : Bool :=
  decide (edad.valor ≥ edadMinimaRepresentanteColectivoArt245.valor)

/-- Art. 247 CT: exclusión de directivos o administrativos en entidades con finalidad social/pública. -/
def amparadoPorContratoColectivoPublicoArt247
    (entidadFinanciamientoPublicoOSocial esNivelDirectivoOAdmin : Bool) : Bool :=
  !entidadFinanciamientoPublicoOSocial || !esNivelDirectivoOAdmin

/-- Art. 247-innum-1 CT: habilitación en sector público restringida a trabajadores previos al
    `21/12/2015` (R.O. 653) que no hayan cambiado de régimen laboral. -/
def fechaEnmiendasConstitucionales2015Art247_1 : FechaCalendario := ⟨2015, 12, 21⟩

def habilitadoContratacionColectivaPublicaArt247_1
    (fechaVinculacion : FechaCalendario) (eraTrabajadorSectorPublico mantuvoRegimen : Bool) : Bool :=
  eraTrabajadorSectorPublico && mantuvoRegimen &&
  fechaLt fechaVinculacion fechaEnmiendasConstitucionales2015Art247_1

/-- Art. 248 CT: revisión cada `2` años en defecto de plazo, con mayoría > `50 %` (`5000` bps)
    y solicitud presentada al menos `60` días antes del vencimiento. -/
def periodoRevisionDefectoAniosArt248 : Anios := ⟨2⟩
def umbralMayoriaRevisionBpsArt248 : PuntosBase := ⟨5000⟩
def anticipacionMinimaRevisionDiasArt248 : Dias := ⟨60⟩

def solicitudRevisionColectivaValidaArt248
    (aniosDesdeVigencia : Anios) (porcentajeRepresentadoBps : PuntosBase) (diasAnticipacion : Dias) : Bool :=
  decide (aniosDesdeVigencia.valor ≥ periodoRevisionDefectoAniosArt248.valor &&
          porcentajeRepresentadoBps.valor > umbralMayoriaRevisionBpsArt248.valor &&
          porcentajeRepresentadoBps.valor ≤ 10000 &&
          diasAnticipacion.valor ≥ anticipacionMinimaRevisionDiasArt248.valor)

/-- Art. 249 CT: separación de empleador disconforme con revisión obliga a celebrar propio contrato. -/
def separacionEmpleadorEnRevisionArt249 (aceptaReforma celebraPropioContrato : Bool) : Bool :=
  aceptaReforma || celebraPropioContrato

/-- Art. 250 CT: terminación por causales aplicables del Art. 169 o extinción de asociación sin sucesora. -/
def terminaContratoColectivoArt250
    (causalArt169Aplicable asociacionExtintaSinSucesora : Bool) : Bool :=
  causalArt169Aplicable || asociacionExtintaSinSucesora

/-- Art. 251 CT: opción de parte cumplidora ante incumplimiento salvo estipulación expresa. -/
def opcionAnteIncumplimientoColectivoArt251
    (hayEstipulacionExpresa parteCumplidora : Bool) : Bool :=
  hayEstipulacionExpresa || parteCumplidora

/-- Art. 252 CT: contrato colectivo obligatorio con `2/3` de empleadores y trabajadores en
    rama y provincia y expedición de Decreto Ejecutivo. -/
def mayoriaCalificadaDosTerciosArt252 (parte total : Nat) : Bool :=
  total > 0 && decide (parte * 3 ≥ total * 2)

def puedeDeclararseObligatorioArt252
    (empleadoresPartes totalEmpleadores trabajadoresPartes totalTrabajadores : Nat)
    (mismaRamaYProvincia decretoEjecutivo : Bool) : Bool :=
  mayoriaCalificadaDosTerciosArt252 empleadoresPartes totalEmpleadores &&
  mayoriaCalificadaDosTerciosArt252 trabajadoresPartes totalTrabajadores &&
  mismaRamaYProvincia && decretoEjecutivo

/-- Art. 253 CT: publicación de solicitud en periódico o carteles durante `3` días. -/
def diasCartelesPublicacionArt253 : Dias := ⟨3⟩

def publicacionSolicitudObligatoriaValidaArt253
    (verificadaMayoria publicadaEnPeriodico : Bool) (diasCarteles : Dias) : Bool :=
  verificadaMayoria &&
  (publicadaEnPeriodico || decide (diasCarteles.valor ≥ diasCartelesPublicacionArt253.valor))

/-- Art. 254 CT: oposición motivada dentro de los `15` días siguientes a la publicación. -/
def plazoOposicionObligatorioDiasArt254 : Dias := ⟨15⟩

def oposicionContratoObligatorioEnPlazoArt254
    (diasDesdePublicacion : Dias) (esMotivada : Bool) : Bool :=
  esMotivada && decide (diasDesdePublicacion.valor ≤ plazoOposicionObligatorioDiasArt254.valor)

/-- Art. 255 CT: transcurridos `15` días sin oposición, decreto declara obligatoriedad salvo orden público. -/
def plazoEsperaSinOposicionDiasArt255 : Dias := ⟨15⟩

def procedeDecretoSinOposicionArt255
    (diasTranscurridos : Dias) (huboOposicion oponeOrdenPublico : Bool) : Bool :=
  decide (diasTranscurridos.valor > plazoEsperaSinOposicionDiasArt255.valor) &&
  !huboOposicion && !oponeOrdenPublico

/-- Art. 256 CT: decreto cuando oposición resulta desprovista de fundamento tras audiencia y dictamen. -/
def procedeDecretoConOposicionArt256
    (audienciaYDictamen oposicionDesprovistaFundamento : Bool) : Bool :=
  audienciaYDictamen && oposicionDesprovistaFundamento

/-- Art. 257 CT: prevalencia del contrato obligatorio salvo estipulación más favorable al trabajador. -/
def prevaleceContratoObligatorioArt257 (estipulacionEsMasFavorable : Bool) : Bool :=
  !estipulacionEsMasFavorable

/-- Art. 258 CT: vigencia máxima de `2` años; prórroga automática salvo mayoría antes de `3` meses. -/
def plazoMaxContratoObligatorioAniosArt258 : Anios := ⟨2⟩
def anticipacionTerminacionMesesArt258 : Meses := ⟨3⟩

def vigenciaYProrrogaObligatorioArt258
    (plazoFijadoAnios : Anios) (mesesAntesExpiracion : Meses) (mayoriaExpresaTerminacion : Bool) : Bool :=
  decide (plazoFijadoAnios.valor ≥ 1 && plazoFijadoAnios.valor ≤ plazoMaxContratoObligatorioAniosArt258.valor) &&
  (!mayoriaExpresaTerminacion || decide (mesesAntesExpiracion.valor ≥ anticipacionTerminacionMesesArt258.valor))

/-- Art. 259 CT: revisión dentro de `3` meses previos o en cualquier tiempo por razones económicas con `2/3`. -/
def mesesVentanaRevisionArt259 : Meses := ⟨3⟩

def procedeRevisionContratoObligatorioArt259
    (mesesAntesExpiracion : Meses) (justificacionEconomica mayoriaDosTercios : Bool) : Bool :=
  mayoriaDosTercios &&
  (justificacionEconomica || decide (mesesAntesExpiracion.valor ≤ mesesVentanaRevisionArt259.valor))

/-- Art. 260 CT: falta de acuerdo de mayoría de `2/3` pone fin al contrato colectivo obligatorio. -/
def terminaObligatorioPorFaltaAcuerdoArt260 (acuerdoMayoriaDosTercios : Bool) : Bool :=
  !acuerdoMayoriaDosTercios

/-- Art. 261 CT: acción de daños y perjuicios por incumplimiento del contrato colectivo obligatorio. -/
def procedeAccionDanosObligatorioArt261 (incumplimientoEstipulacion : Bool) : Bool :=
  incumplimientoEstipulacion

/-- Art. 262 CT: trabajo remunerado del hogar: afiliación IESS obligatoria, edad mínima `18` años
    (excepción emancipados > `15` años) y prohibición de colocación familiar encubierta. -/
def edadMinimaGeneralHogarAniosArt262 : Anios := ⟨18⟩
def edadMinimaEmancipadoHogarAniosArt262 : Anios := ⟨15⟩

def contratacionTrabajoHogarValidaArt262
    (edad : Anios) (emancipado afiliadoIESS esColocacionFamiliar : Bool) : Bool :=
  let edadOk :=
    decide (edad.valor ≥ edadMinimaGeneralHogarAniosArt262.valor) ||
    (emancipado && decide (edad.valor > edadMinimaEmancipadoHogarAniosArt262.valor))
  edadOk && afiliadoIESS && !esColocacionFamiliar

/-- Art. 262-1 CT: acceso preferencial de hijos de trabajadoras del hogar a centros de cuidado y educación. -/
def accesoPreferencialCuidadoEducacionArt262_1 (esHijoTrabajadorHogar : Bool) : Bool :=
  esHijoTrabajadorHogar

/-- Art. 263 CT: exclusión de servicios en hoteles, bares, fondas, posadas, hospitales o análogos. -/
def esTrabajadorRemuneradoHogarArt263
    (enHogarPrivado enEstablecimientoComercialOHotel : Bool) : Bool :=
  enHogarPrivado && !enEstablecimientoComercialOHotel

/-- Art. 265 CT: conversión a indefinido tras período de prueba y base de indemnización. -/
def convierteEnIndefinidoHogarArt265 (periodoPruebaVencido : Bool) : Bool :=
  periodoPruebaVencido

/-- Art. 266 CT: denuncia (incluso anónima) activa obligatoriamente acciones administrativas de oficio. -/
def procedeAccionOficioHogarArt266 (denunciaRecibida _esAnonima : Bool) : Bool :=
  denunciaRecibida

/-- Art. 267 CT: subsistencia del contrato del hogar con herederos tras fallecimiento del empleador. -/
def subsisteContratoHogarConHerederosArt267 (fallecioEmpleador causalValidaDifunto : Bool) : Bool :=
  fallecioEmpleador && !causalValidaDifunto

/-- Art. 268 CT: alimentación y albergue salvo pacto en contrario, más protección educativa de
    adolescentes que hayan cumplido `15` años. -/
def edadAdolescenteProtegidoHogarArt268 : Anios := ⟨15⟩

def cumpleObligacionesHogarArt268
    (proveeAlimentacionYAlbergue pactoEnContrario : Bool)
    (edadTrabajador : Anios) (respetaEducacionYSalud : Bool) : Bool :=
  (proveeAlimentacionYAlbergue || pactoEnContrario) &&
  (decide (edadTrabajador.valor < edadAdolescenteProtegidoHogarArt268.valor) || respetaEducacionYSalud)

/-- Art. 268-innum-1 CT: jornada máxima de `5` días a la semana y `40` horas hebdomadarias;
    descanso sábado y domingo o tiempo igual por acuerdo. -/
def diasTrabajoSemanaHogarArt268_1 : Dias := ⟨5⟩
def horasSemanaHogarArt268_1 : Horas := ⟨40⟩

def jornadaTrabajoHogarValidaArt268_1
    (diasTrabajados : Dias) (horasSemanales : Horas)
    (descansoSabadoYDomingo descansoCompensatorioAcordado : Bool) : Bool :=
  decide (diasTrabajados.valor ≤ diasTrabajoSemanaHogarArt268_1.valor &&
          horasSemanales.valor ≤ horasSemanaHogarArt268_1.valor) &&
  (descansoSabadoYDomingo || descansoCompensatorioAcordado)

/-- Art. 270 CT: prohibición de despedir a doméstico imposibilitado por largo servicio. -/
def proteccionImposibilidadLargoServicioArt270
    (imposibilitadoPorLargoServicio proveeSubsistenciaOJubila : Bool) : Bool :=
  !imposibilitadoPorLargoServicio || proveeSubsistenciaOJubila

/-- Art. 271 CT: definición de trabajo a domicilio en residencia del trabajador. -/
def esTrabajoADomicilioArt271
    (habitualOProfesional porCuentaEstablecimiento enResidenciaTrabajador : Bool) : Bool :=
  habitualOProfesional && porCuentaEstablecimiento && enResidenciaTrabajador

/-- Art. 272 CT: calificación de trabajador a domicilio con exclusión de doméstico y familiar. -/
def calificaTrabajadorADomicilioArt272 (esServicioDomestico esTrabajoFamiliar : Bool) : Bool :=
  !esServicioDomestico && !esTrabajoFamiliar

/-- Art. 273 CT: definición de trabajo familiar (misma casa, dirección familiar, no asalariado). -/
def esTrabajoFamiliarArt273
    (mismaFamiliaYCasa bajoDireccionMiembro esAsalariado : Bool) : Bool :=
  mismaFamiliaYCasa && bajoDireccionMiembro && !esAsalariado

/-- Art. 274 CT: empleadores en trabajo a domicilio con independencia de materiales o destajo. -/
def esEmpleadorTrabajoDomicilioArt274
    (encargaTrabajoDomicilio _suministraMateriales : Bool) : Bool :=
  encargaTrabajoDomicilio

/-- Art. 275 CT: registro obligatorio de trabajadores a domicilio a disposición de inspectores. -/
def cumpleRegistroTrabajoDomicilioArt275 (llevaRegistroCompleto accesibleInspectores : Bool) : Bool :=
  llevaRegistroCompleto && accesibleInspectores

/-- Art. 276 CT: libreta obligatoria en trabajo a domicilio con condiciones de obra, pago y fiador. -/
def libretaTrabajoDomicilioValidaArt276
    (entregadaAlRecibir tieneDatosObraYPrecio anotadaDevolucionYFiador : Bool) : Bool :=
  entregadaAlRecibir && tieneDatosObraYPrecio && anotadaDevolucionYFiador

/-- Art. 278 CT: multa judicial por obra defectuosa no puede superar la sexta parte (`1/6`) de
    la remuneración pagada por la obra. -/
def denominadorTopeMultaObraArt278 : Nat := 6

def multaObraDefectuosaValidaArt278
    (impuestaPorJuezAPeticion : Bool) (multaCentavos remuneracionObraCentavos : CentavosUSD) : Bool :=
  impuestaPorJuezAPeticion &&
  decide (multaCentavos.valor * denominadorTopeMultaObraArt278 ≤ remuneracionObraCentavos.valor)

/-- Art. 279 CT: decisiones de comisiones sectoriales por mayoría presente o voto dirimente del presidente. -/
def decisionComisionSalariosValidaArt279
    (votosFavor votosPresentes : Nat) (votoPresidenteAFavor : Bool) : Bool :=
  votosPresentes > 0 &&
  (decide (votosFavor * 2 > votosPresentes) ||
   (decide (votosFavor * 2 == votosPresentes) && votoPresidenteAFavor))

/-- Art. 280 CT: criterios obligatorios de fijación salarial en trabajo a domicilio. -/
def criteriosFijacionTarifaDomicilioArt280 (consideraArt126YCuatroCriterios : Bool) : Bool :=
  consideraArt126YCuatroCriterios

/-- Art. 281 CT: pago íntegro sin deducción (`0` centavos) para retribución de empresario o contratista. -/
def pagoIntegroDomicilioValidoArt281 (deduccionEmpresarioCentavos : CentavosUSD) : Bool :=
  decide (deduccionEmpresarioCentavos.valor == 0)

/-- Art. 282 CT: publicación de tarifas en Registro Oficial y fijación visible en locales de entrega y recibo. -/
def publicidadTarifaDomicilioValidaArt282
    (publicadaRO fijadaEnLocalEntregaYRecibo : Bool) : Bool :=
  publicadaRO && fijadaEnLocalEntregaYRecibo

/-- Art. 283 CT: inspecciones periódicas cuando laboren juntos más de `5` obreros o ante denuncia. -/
def umbralObrerosInspeccionPeriodicaArt283 : Nat := 5

def requiereInspeccionTallerDomicilioArt283
    (obrerosJuntos : Nat) (denunciaPeligrosoOInsalubre : Bool) : Bool :=
  decide (obrerosJuntos > umbralObrerosInspeccionPeriodicaArt283) || denunciaPeligrosoOInsalubre

/-- Art. 284 CT: aviso obligatorio a Dirección Regional y autoridad sanitaria por enfermedad contagiosa. -/
def notificacionEnfermedadContagiosaArt284
    (existeEnfermedadContagiosa avisoDireccionRegional avisoAutoridadSanitaria : Bool) : Bool :=
  !existeEnfermedadContagiosa || (avisoDireccionRegional && avisoAutoridadSanitaria)

/-- Art. 285 CT: definición de artesano con tope de `15` operarios y `5` aprendices. -/
def maxOperariosArtesanoArt285 : Nat := 15
def maxAprendicesArtesanoArt285 : Nat := 5

def calificaComoArtesanoArt285
    (inversionDentroLimiteLey : Bool) (numOperarios numAprendices : Nat) : Bool :=
  inversionDentroLimiteLey &&
  decide (numOperarios ≤ maxOperariosArtesanoArt285 && numAprendices ≤ maxAprendicesArtesanoArt285)

/-- Art. 286 CT: requisitos para maestro de taller: mayor de `18` años, título legal, taller
    abierto al público e inscripción en DNERH extensible a operarios y aprendices. -/
def edadMinimaMaestroTallerArt286 : Anios := ⟨18⟩

def cumpleRequisitosMaestroTallerArt286
    (edad : Anios)
    (tituloProfesionalLegal tallerAlPublico inscritoDNERH inscritosOperariosYAprendices : Bool) : Bool :=
  decide (edad.valor > edadMinimaMaestroTallerArt286.valor) &&
  tituloProfesionalLegal && tallerAlPublico && inscritoDNERH && inscritosOperariosYAprendices

/-- Art. 287 CT: definición de artesano autónomo (cuenta propia, sin título de maestro ni taller). -/
def esArtesanoAutonomoArt287 (porCuentaPropia tieneTituloMaestro tieneTaller : Bool) : Bool :=
  porCuentaPropia && !tieneTituloMaestro && !tieneTaller

/-- Art. 288 CT: definición de operario bajo dirección del maestro que dejó de ser aprendiz. -/
def esOperarioTallerArt288 (bajoDireccionMaestro esAprendiz : Bool) : Bool :=
  bajoDireccionMaestro && !esAprendiz

/-- Art. 289 CT: definición de contratista en obra artesanal. -/
def esContratistaArtesanalArt289 (encargaObraAArtesano : Bool) : Bool :=
  encargaObraAArtesano

/-- Art. 290 CT: ejercicio del artesanado e integración de operarios/aprendices en cooperativas JNDA. -/
def puedeEjercerArtesanadoArt290 (maestroTitulado artesanoAutonomo : Bool) : Bool :=
  maestroTitulado || artesanoAutonomo

def puedeIntegrarCooperativaJNDAArt290 (esAprendizOOperario : Bool) : Bool :=
  esAprendizOOperario

/-- Art. 291 CT: exigencia de inscripción en DNERH para artesanos autónomos. -/
def artesanoAutonomoHabilitadoArt291 (inscritoDNERH : Bool) : Bool :=
  inscritoDNERH

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque03 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-191", categoria := .regla_determinista, resumen := "Derecho a indemnizaciones (Arts. 187 y 188) y bonificaciones por separación causada (Art. 173).", funcionesAsociadas := ["derechoIndemnizacionDespidoIndirectoArt191"] }
  , { unidadId := "art-192", categoria := .regla_derrotable, resumen := "Cambio de ocupación sin consentimiento como despido si se reclama en 60 días; excepción bomberos.", funcionesAsociadas := ["plazoReclamoCambioOcupacionDiasArt192", "cambioOcupacionEsDespidoArt192"] }
  , { unidadId := "art-193", categoria := .regla_determinista, resumen := "Aviso de liquidación de negocios (1 mes) y obligación de readmisión ante reapertura en 1 año.", funcionesAsociadas := ["anticipacionAvisoLiquidacionMesesArt193", "plazoReaperturaObligaReadmisionAniosArt193", "avisoLiquidacionValidoArt193", "obligadoReadmitirPorReaperturaArt193"] }
  , { unidadId := "art-194", categoria := .regla_mixta, resumen := "Pago de parte ejecutada más porcentaje discrecional por incumplimiento patronal en obra o destajo.", funcionesAsociadas := ["pagoObraInterrumpidaArt194"] }
  , { unidadId := "art-195", categoria := .regla_determinista, resumen := "Rebaja diaria del 1 % sobre precio pactado cuando el trabajador rehúye concluir la obra.", funcionesAsociadas := ["rebajaDiariaRetardoObraBpsArt195", "rebajaPorRetardoObraArt195"] }
  , { unidadId := "art-195-1", categoria := .regla_determinista, resumen := "Ineficacia del despido de embarazadas/maternidad y dirigentes sindicales en funciones.", funcionesAsociadas := ["CausalDespidoIneficazArt195_1", "despidoEsIneficazArt195_1"] }
  , { unidadId := "art-195-2", categoria := .regla_determinista, resumen := "Procedimiento y plazo máximo de 30 días para deducir acción por despido ineficaz.", funcionesAsociadas := ["plazoAccionDespidoIneficazDiasArt195_2", "accionDespidoIneficazEnPlazoArt195_2"] }
  , { unidadId := "art-195-3", categoria := .regla_determinista, resumen := "Recargo del 10 % sobre remuneraciones pendientes e indemnización adicional de 1 año.", funcionesAsociadas := ["recargoRemuneracionesIneficazBpsArt195_3", "mesesIndemnizacionAdicionalIneficazArt195_3", "remuneracionesPendientesConRecargoArt195_3", "indemnizacionAdicionalIneficazArt195_3"] }
  , { unidadId := "art-197", categoria := .regla_determinista, resumen := "Cómputo acumulado de servicios anterior y posterior para fondo de reserva tras 1 año.", funcionesAsociadas := ["umbralMesesFondoReservaArt197", "acumulaFondoReservaConRetornoArt197"] }
  , { unidadId := "art-198", categoria := .regla_determinista, resumen := "Responsabilidad solidaria del sucesor por fondo de reserva y continuidad del cómputo.", funcionesAsociadas := ["sucesorSolidarioFondoReservaArt198"] }
  , { unidadId := "art-199", categoria := .regla_derrotable, resumen := "Indisponibilidad del fondo de reserva y nulidad de entregas contrarias al Código.", funcionesAsociadas := ["disposicionFondoReservaValidaArt199"] }
  , { unidadId := "art-200", categoria := .regla_derrotable, resumen := "Inembargabilidad del fondo de reserva salvo retención por abandono/delito o préstamos hipotecarios.", funcionesAsociadas := ["ExcepcionEmbargoFondoReservaArt200", "afectacionFondoReservaPermitidaArt200"] }
  , { unidadId := "art-201", categoria := .regla_determinista, resumen := "Depósito mensual en IESS cuando el afiliado no opta por pago mensual directo.", funcionesAsociadas := ["debeDepositarEnIESSArt201"] }
  , { unidadId := "art-202", categoria := .regla_determinista, resumen := "Entrega directa a no afiliado con interés del 6 % anual y recargo judicial del 50 %.", funcionesAsociadas := ["interesAnualFondoReservaBpsArt202", "recargoJudicialFondoReservaBpsArt202", "liquidacionDirectaFondoReservaArt202"] }
  , { unidadId := "art-203", categoria := .regla_determinista, resumen := "Transmisión del derecho al fondo de reserva a los deudos por fallecimiento del trabajador.", funcionesAsociadas := ["derechoDeudosFondoReservaArt203"] }
  , { unidadId := "art-204", categoria := .regla_determinista, resumen := "Liquidación supletoria con promedio de los 3 últimos años ante falta de prueba plena.", funcionesAsociadas := ["aniosPromedioSupletorioArt204", "basePromedioSinPruebaPlenaArt204"] }
  , { unidadId := "art-205", categoria := .regla_determinista, resumen := "Facultad de otorgar préstamos hipotecarios con fondos acumulados a pedido de mayoría.", funcionesAsociadas := ["puedeConcederPrestamoHipotecarioArt205"] }
  , { unidadId := "art-206", categoria := .regla_determinista, resumen := "Fines exclusivos autorizados para préstamos hipotecarios con fondos de reserva.", funcionesAsociadas := ["FinPrestamoHipotecarioArt206", "finPrestamoHipotecarioValidoArt206"] }
  , { unidadId := "art-207", categoria := .regla_determinista, resumen := "Tope de interés del 6 % anual e inversión exclusiva en beneficio de trabajadores.", funcionesAsociadas := ["tasaMaxInteresPrestamoBpsArt207", "interesPrestamoValidoArt207"] }
  , { unidadId := "art-208", categoria := .regla_determinista, resumen := "Seguro de desgravamen obligatorio en IESS y caducidad por falta de pago de 3 dividendos.", funcionesAsociadas := ["dividendosMoraCaducidadSeguroArt208", "caducaSeguroDesgravamenArt208"] }
  , { unidadId := "art-209", categoria := .regla_determinista, resumen := "Préstamo de amortización gradual si examen médico excluye seguro de desgravamen.", funcionesAsociadas := ["procedeAmortizacionGradualArt209"] }
  , { unidadId := "art-210", categoria := .regla_determinista, resumen := "Cancelación de deuda hipotecaria y gravamen por seguro al fallecer o vencer plazo.", funcionesAsociadas := ["cancelaDeudaYGravamenArt210"] }
  , { unidadId := "art-211", categoria := .regla_determinista, resumen := "Mantenimiento obligatorio de reservas líquidas pese a inversión hipotecaria.", funcionesAsociadas := ["reservaLiquidezObligatoriaArt211"] }
  , { unidadId := "art-212", categoria := .regla_determinista, resumen := "Compensación del 10 % a préstamo hipotecario y entrega del 90 % restante al trabajador.", funcionesAsociadas := ["porcentajeRetencionHipotecaBpsArt212", "porcentajeEntregaTrabajadorBpsArt212", "distribucionFondoConPrestamoArt212"] }
  , { unidadId := "art-213", categoria := .regla_derrotable, resumen := "Facultad contractual del trabajador de pactar compensación superior al 10 %.", funcionesAsociadas := ["porcentajeMinimoCompensacionBpsArt213", "porcentajeMaximoCompensacionBpsArt213", "porcentajePactadoCompensacionValidoArt213"] }
  , { unidadId := "art-214", categoria := .regla_determinista, resumen := "Reglamentación presidencial de descuento de títulos hipotecarios previo dictamen IESS.", funcionesAsociadas := ["reglamentacionDescuentoTitulosValidaArt214"] }
  , { unidadId := "art-215", categoria := .regla_determinista, resumen := "Sujeción a normas de afiliados para trabajadores aún no incorporados con depósito IESS.", funcionesAsociadas := ["disponibilidadFondoNoIncorporadoArt215"] }
  , { unidadId := "art-217", categoria := .regla_determinista, resumen := "Pensión a herederos del jubilado fallecido durante 1 año (12 meses) en igual monto.", funcionesAsociadas := ["duracionPensionHerederosMesesArt217", "pensionHerederosJubiladoArt217"] }
  , { unidadId := "art-218", categoria := .no_operativa, resumen := "Remisión a tabla actuarial de coeficientes de jubilación del Art. 216 (sin tabla tabulada en el texto del corpus).", funcionesAsociadas := [] }
  , { unidadId := "art-219", categoria := .regla_determinista, resumen := "Exención tributaria absoluta sobre las pensiones jubilares.", funcionesAsociadas := ["impuestoPensionJubilarPermitidoArt219"] }
  , { unidadId := "art-220", categoria := .definicion, resumen := "Definición de contrato colectivo y amparo general sin discriminación a todos los trabajadores.", funcionesAsociadas := ["amparaContratoColectivoArt220"] }
  , { unidadId := "art-221", categoria := .regla_determinista, resumen := "Legitimación para contratar colectivamente (>50 %) y tope de 15 representantes públicos.", funcionesAsociadas := ["umbralRepresentacionBpsArt221", "maxRepresentantesComiteCentralArt221", "legitimadoContratoColectivoArt221"] }
  , { unidadId := "art-222", categoria := .regla_determinista, resumen := "Acreditación de capacidad representativa de trabajadores y empleadores.", funcionesAsociadas := ["capacidadRepresentacionColectivaArt222"] }
  , { unidadId := "art-223", categoria := .regla_determinista, resumen := "Presentación del proyecto colectivo y notificación al empleador en 48 horas.", funcionesAsociadas := ["terminoNotificacionProyectoHorasArt223", "notificacionProyectoEnTerminoArt223"] }
  , { unidadId := "art-224", categoria := .regla_derrotable, resumen := "Plazos de negociación (15d inicio, 30d máx.) y límites en sector público (240h, Mandatos).", funcionesAsociadas := ["plazoInicioNegociacionDiasArt224", "plazoMaxNegociacionDiasArt224", "horasBaseMensualExtraArt224", "negociacionColectivaValidaArt224"] }
  , { unidadId := "art-225", categoria := .regla_determinista, resumen := "Sometimiento obligatorio al Tribunal de Conciliación y Arbitraje sobre puntos en desacuerdo.", funcionesAsociadas := ["competenciaTribunalArbitrajeArt225"] }
  , { unidadId := "art-226", categoria := .regla_determinista, resumen := "Requisitos formales y documentales de la reclamación colectiva.", funcionesAsociadas := ["ReclamacionColectivaArt226", "reclamacionColectivaCompletaArt226"] }
  , { unidadId := "art-227", categoria := .regla_determinista, resumen := "Notificación en 24 horas y término de 3 días para contestar la reclamación.", funcionesAsociadas := ["plazoNotificacionDirectorHorasArt227", "plazoContestacionDiasArt227", "tramiteNotificacionReclamacionValidoArt227"] }
  , { unidadId := "art-228", categoria := .regla_determinista, resumen := "Requisitos formales y probatorios de la contestación a la reclamación colectiva.", funcionesAsociadas := ["ContestacionReclamacionArt228", "contestacionCompletaArt228"] }
  , { unidadId := "art-229", categoria := .regla_determinista, resumen := "Convocatoria directa a suscripción cuando la contestación es totalmente favorable.", funcionesAsociadas := ["procedeSuscripcionDirectaArt229"] }
  , { unidadId := "art-230", categoria := .regla_determinista, resumen := "Convocatoria a audiencia de conciliación dentro de las 48 horas subsiguientes.", funcionesAsociadas := ["terminoAudienciaConciliacionHorasArt230", "convocatoriaAudienciaConciliacionEnTerminoArt230"] }
  , { unidadId := "art-231", categoria := .regla_determinista, resumen := "Términos arbitrales: 6 días indagaciones, 3 días fallo y 2 días aclaración/ampliación.", funcionesAsociadas := ["terminoIndagacionesDiasArt231", "terminoResolucionArbitralDiasArt231", "terminoAclaracionAmpliacionDiasArt231", "plazosResolucionArbitralValidosArt231"] }
  , { unidadId := "art-232", categoria := .regla_determinista, resumen := "Equiparación de efectos obligatorios de contestación afirmativa, acuerdo o resolución.", funcionesAsociadas := ["tieneEfectoContratoColectivoArt232"] }
  , { unidadId := "art-233", categoria := .regla_determinista, resumen := "Prohibición de despido (indemnización de 12 meses) y de pliegos paralelos durante trámite.", funcionesAsociadas := ["mesesIndemnizacionDespidoNegociacionArt233", "indemnizacionDespidoDuranteNegociacionArt233", "pliegoSobreAsuntoEnNegociacionAdmisibleArt233"] }
  , { unidadId := "art-234", categoria := .regla_determinista, resumen := "Archivo inmediato de pliegos sobre materias contempladas en contrato colectivo vigente.", funcionesAsociadas := ["debeArchivarPliegoDuplicadoArt234"] }
  , { unidadId := "art-235", categoria := .regla_determinista, resumen := "Facultad de huelga si notificado el proyecto de revisión el empleador despide trabajadores.", funcionesAsociadas := ["habilitadaHuelgaPorDespidoEnRevisionArt235"] }
  , { unidadId := "art-236", categoria := .regla_determinista, resumen := "Solemnidad escrita, autoridad competente y triplicado (3 ejemplares) bajo pena de nulidad.", funcionesAsociadas := ["ejemplaresContratoColectivoArt236", "formalidadContratoColectivoValidaArt236"] }
  , { unidadId := "art-237", categoria := .regla_determinista, resumen := "Contenido mínimo obligatorio del contrato colectivo de trabajo.", funcionesAsociadas := ["ContenidoMinimoContratoColectivoArt237", "contenidoMinimoCompletoArt237"] }
  , { unidadId := "art-238", categoria := .regla_determinista, resumen := "Determinación obligatoria de empresas, dependencias y circunscripción territorial.", funcionesAsociadas := ["determinaAmbitoTerritorialYEmpresarialArt238"] }
  , { unidadId := "art-239", categoria := .definicion, resumen := "Modalidades temporales permitidas: indefinido, fijo o duración de empresa u obra.", funcionesAsociadas := ["DuracionContratoColectivoArt239", "modalidadDuracionAdmitidaArt239"] }
  , { unidadId := "art-240", categoria := .regla_determinista, resumen := "Constancia numérica de asociados y total de trabajadores al suscribir el pacto.", funcionesAsociadas := ["constanciaNumericaColectivoValidaArt240"] }
  , { unidadId := "art-241", categoria := .regla_determinista, resumen := "Estipulación sobre suspensión temporal por causas no imputables y duración máxima.", funcionesAsociadas := ["clausulaSuspensionColectivoValidaArt241"] }
  , { unidadId := "art-242", categoria := .regla_determinista, resumen := "Legitimación procesal de la asociación parte sin perjuicio de acciones individuales.", funcionesAsociadas := ["puedeEjercerAccionColectivaArt242"] }
  , { unidadId := "art-243", categoria := .regla_determinista, resumen := "Subsistencia de condiciones pactadas pese a disolución de la asociación contratante.", funcionesAsociadas := ["subsistenCondicionesTrasDisolucionAsociacionArt243"] }
  , { unidadId := "art-244", categoria := .regla_determinista, resumen := "Incorporación automática y prevalencia del contrato colectivo sobre los individuales.", funcionesAsociadas := ["prevaleceClausulaColectivaArt244"] }
  , { unidadId := "art-245", categoria := .regla_determinista, resumen := "Mayoría de edad de 18 años para representar a asociaciones en contratación colectiva.", funcionesAsociadas := ["edadMinimaRepresentanteColectivoArt245", "representanteAsociacionHabilArt245"] }
  , { unidadId := "art-246", categoria := .no_operativa, resumen := "Remisión normativa pura al Art. 40 sobre efectos de la nulidad de los contratos.", funcionesAsociadas := [] }
  , { unidadId := "art-247", categoria := .regla_determinista, resumen := "Exclusión de directivos o administrativos en entidades con finalidad social o pública.", funcionesAsociadas := ["amparadoPorContratoColectivoPublicoArt247"] }
  , { unidadId := "art-247-innum-1", categoria := .regla_determinista, resumen := "Ámbito temporal en sector público restringido a trabajadores previos al 21/12/2015.", funcionesAsociadas := ["fechaEnmiendasConstitucionales2015Art247_1", "habilitadoContratacionColectivaPublicaArt247_1"] }
  , { unidadId := "art-248", categoria := .regla_derrotable, resumen := "Revisión cada 2 años, con mayoría >50 % y solicitud con al menos 60 días de antelación.", funcionesAsociadas := ["periodoRevisionDefectoAniosArt248", "umbralMayoriaRevisionBpsArt248", "anticipacionMinimaRevisionDiasArt248", "solicitudRevisionColectivaValidaArt248"] }
  , { unidadId := "art-249", categoria := .regla_determinista, resumen := "Separación del empleador disconforme tras revisión con obligación de contrato propio.", funcionesAsociadas := ["separacionEmpleadorEnRevisionArt249"] }
  , { unidadId := "art-250", categoria := .regla_determinista, resumen := "Causales de terminación del contrato colectivo y disolución sin asociación sucesora.", funcionesAsociadas := ["terminaContratoColectivoArt250"] }
  , { unidadId := "art-251", categoria := .regla_derrotable, resumen := "Efectos del incumplimiento del pacto colectivo a falta de estipulación expresa.", funcionesAsociadas := ["opcionAnteIncumplimientoColectivoArt251"] }
  , { unidadId := "art-252", categoria := .regla_determinista, resumen := "Declaratoria obligatoria de contrato colectivo con 2/3 de empleadores y trabajadores.", funcionesAsociadas := ["mayoriaCalificadaDosTerciosArt252", "puedeDeclararseObligatorioArt252"] }
  , { unidadId := "art-253", categoria := .regla_determinista, resumen := "Solicitud ministerial y publicación por periódico o carteles durante 3 días.", funcionesAsociadas := ["diasCartelesPublicacionArt253", "publicacionSolicitudObligatoriaValidaArt253"] }
  , { unidadId := "art-254", categoria := .regla_determinista, resumen := "Plazo de 15 días tras publicación para presentar oposición motivada.", funcionesAsociadas := ["plazoOposicionObligatorioDiasArt254", "oposicionContratoObligatorioEnPlazoArt254"] }
  , { unidadId := "art-255", categoria := .regla_determinista, resumen := "Expedición de Decreto Ejecutivo transcurridos 15 días sin oposición ni contravención.", funcionesAsociadas := ["plazoEsperaSinOposicionDiasArt255", "procedeDecretoSinOposicionArt255"] }
  , { unidadId := "art-256", categoria := .regla_determinista, resumen := "Trámite de oposición ante Dirección Regional y Ministro antes del decreto.", funcionesAsociadas := ["procedeDecretoConOposicionArt256"] }
  , { unidadId := "art-257", categoria := .regla_derrotable, resumen := "Prevalencia del contrato colectivo obligatorio salvo norma más favorable al trabajador.", funcionesAsociadas := ["prevaleceContratoObligatorioArt257"] }
  , { unidadId := "art-258", categoria := .regla_determinista, resumen := "Vigencia máxima de 2 años y prórroga tácita salvo oposición mayoritaria a 3 meses.", funcionesAsociadas := ["plazoMaxContratoObligatorioAniosArt258", "anticipacionTerminacionMesesArt258", "vigenciaYProrrogaObligatorioArt258"] }
  , { unidadId := "art-259", categoria := .regla_derrotable, resumen := "Revisión del contrato obligatorio en ventana de 3 meses o por razones económicas (2/3).", funcionesAsociadas := ["mesesVentanaRevisionArt259", "procedeRevisionContratoObligatorioArt259"] }
  , { unidadId := "art-260", categoria := .regla_determinista, resumen := "Extinción del contrato obligatorio ante falta de nuevo acuerdo de la mayoría 2/3.", funcionesAsociadas := ["terminaObligatorioPorFaltaAcuerdoArt260"] }
  , { unidadId := "art-261", categoria := .regla_determinista, resumen := "Acción de daños y perjuicios por incumplimiento del contrato colectivo obligatorio.", funcionesAsociadas := ["procedeAccionDanosObligatorioArt261"] }
  , { unidadId := "art-262", categoria := .regla_derrotable, resumen := "Trabajo remunerado del hogar: afiliación IESS y edad mínima 18 años (15 emancipados).", funcionesAsociadas := ["edadMinimaGeneralHogarAniosArt262", "edadMinimaEmancipadoHogarAniosArt262", "contratacionTrabajoHogarValidaArt262"] }
  , { unidadId := "art-262-1", categoria := .regla_determinista, resumen := "Acceso preferencial de hijos de trabajadoras del hogar a cuidado y educación.", funcionesAsociadas := ["accesoPreferencialCuidadoEducacionArt262_1"] }
  , { unidadId := "art-263", categoria := .regla_determinista, resumen := "Exclusión de hoteles, bares, fondas, posadas, hospitales y establecimientos análogos.", funcionesAsociadas := ["esTrabajadorRemuneradoHogarArt263"] }
  , { unidadId := "art-264", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-265", categoria := .regla_determinista, resumen := "Conversión a contrato indefinido tras prueba y base remunerativa de indemnización.", funcionesAsociadas := ["convierteEnIndefinidoHogarArt265"] }
  , { unidadId := "art-266", categoria := .regla_determinista, resumen := "Denuncia directa o anónima y activación obligatoria de acciones administrativas de oficio.", funcionesAsociadas := ["procedeAccionOficioHogarArt266"] }
  , { unidadId := "art-267", categoria := .regla_determinista, resumen := "Continuidad contractual del trabajo del hogar con los herederos del empleador.", funcionesAsociadas := ["subsisteContratoHogarConHerederosArt267"] }
  , { unidadId := "art-268", categoria := .regla_derrotable, resumen := "Alimentación, albergue salvo pacto y protección educativa de adolescentes de 15 años.", funcionesAsociadas := ["edadAdolescenteProtegidoHogarArt268", "cumpleObligacionesHogarArt268"] }
  , { unidadId := "art-268-innum-1", categoria := .regla_derrotable, resumen := "Jornada del hogar de 5 días y 40 horas semanales con descanso en sábado y domingo.", funcionesAsociadas := ["diasTrabajoSemanaHogarArt268_1", "horasSemanaHogarArt268_1", "jornadaTrabajoHogarValidaArt268_1"] }
  , { unidadId := "art-269", categoria := .no_operativa, resumen := "Artículo derogado por Ley s/n, R.O. 797-2S, 26-IX-2012.", funcionesAsociadas := [] }
  , { unidadId := "art-270", categoria := .regla_determinista, resumen := "Prohibición de despido y obligación de subsistencia o jubilación ante imposibilidad.", funcionesAsociadas := ["proteccionImposibilidadLargoServicioArt270"] }
  , { unidadId := "art-271", categoria := .definicion, resumen := "Definición de trabajo a domicilio ejecutado en residencia del trabajador.", funcionesAsociadas := ["esTrabajoADomicilioArt271"] }
  , { unidadId := "art-272", categoria := .definicion, resumen := "Concepto de trabajadores a domicilio con exclusión de servicio doméstico y familiar.", funcionesAsociadas := ["calificaTrabajadorADomicilioArt272"] }
  , { unidadId := "art-273", categoria := .definicion, resumen := "Definición de trabajo familiar bajo dirección de miembro en la misma casa sin salario.", funcionesAsociadas := ["esTrabajoFamiliarArt273"] }
  , { unidadId := "art-274", categoria := .definicion, resumen := "Caracterización de empleadores en trabajo a domicilio sin importar materiales o destajo.", funcionesAsociadas := ["esEmpleadorTrabajoDomicilioArt274"] }
  , { unidadId := "art-275", categoria := .regla_determinista, resumen := "Registro obligatorio de trabajadores a domicilio disponible para inspectores.", funcionesAsociadas := ["cumpleRegistroTrabajoDomicilioArt275"] }
  , { unidadId := "art-276", categoria := .regla_determinista, resumen := "Libreta obligatoria de entrega de obra, plazo, precio, devolución y fiador.", funcionesAsociadas := ["libretaTrabajoDomicilioValidaArt276"] }
  , { unidadId := "art-277", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-278", categoria := .regla_determinista, resumen := "Tope máximo de 1/6 de la remuneración en multa judicial por obra defectuosa.", funcionesAsociadas := ["denominadorTopeMultaObraArt278", "multaObraDefectuosaValidaArt278"] }
  , { unidadId := "art-279", categoria := .regla_determinista, resumen := "Fijación salarial por comisiones sectoriales con mayoría o voto dirimente presidencial.", funcionesAsociadas := ["decisionComisionSalariosValidaArt279"] }
  , { unidadId := "art-280", categoria := .regla_mixta, resumen := "Criterios obligatorios del Art. 126 y cuatro factores para tarifas a domicilio.", funcionesAsociadas := ["criteriosFijacionTarifaDomicilioArt280"] }
  , { unidadId := "art-281", categoria := .regla_determinista, resumen := "Pago íntegro sin deducciones para empresario o contratista en trabajo a domicilio.", funcionesAsociadas := ["pagoIntegroDomicilioValidoArt281"] }
  , { unidadId := "art-282", categoria := .regla_determinista, resumen := "Publicación de tarifas en R.O. y exhibición en locales de entrega y recibo.", funcionesAsociadas := ["publicidadTarifaDomicilioValidaArt282"] }
  , { unidadId := "art-283", categoria := .regla_determinista, resumen := "Inspección de libreta, tarifa y visitas periódicas si laboran juntos más de 5 obreros.", funcionesAsociadas := ["umbralObrerosInspeccionPeriodicaArt283", "requiereInspeccionTallerDomicilioArt283"] }
  , { unidadId := "art-284", categoria := .regla_determinista, resumen := "Deber de notificar enfermedades contagiosas a Dirección Regional y autoridad sanitaria.", funcionesAsociadas := ["notificacionEnfermedadContagiosaArt284"] }
  , { unidadId := "art-285", categoria := .regla_determinista, resumen := "Definición de artesano y límites de hasta 15 operarios y 5 aprendices.", funcionesAsociadas := ["maxOperariosArtesanoArt285", "maxAprendicesArtesanoArt285", "calificaComoArtesanoArt285"] }
  , { unidadId := "art-286", categoria := .regla_determinista, resumen := "Requisitos de maestro de taller: mayor de 18 años, título, taller e inscripción DNERH.", funcionesAsociadas := ["edadMinimaMaestroTallerArt286", "cumpleRequisitosMaestroTallerArt286"] }
  , { unidadId := "art-287", categoria := .definicion, resumen := "Definición de artesano autónomo sin título de maestro ni taller.", funcionesAsociadas := ["esArtesanoAutonomoArt287"] }
  , { unidadId := "art-288", categoria := .definicion, resumen := "Definición de operario bajo dirección del maestro que dejó de ser aprendiz.", funcionesAsociadas := ["esOperarioTallerArt288"] }
  , { unidadId := "art-289", categoria := .definicion, resumen := "Definición de contratista como quien encarga la ejecución de obra a un artesano.", funcionesAsociadas := ["esContratistaArtesanalArt289"] }
  , { unidadId := "art-290", categoria := .regla_determinista, resumen := "Habilitación artesanal y participación de operarios y aprendices en cooperativas JNDA.", funcionesAsociadas := ["puedeEjercerArtesanadoArt290", "puedeIntegrarCooperativaJNDAArt290"] }
  , { unidadId := "art-291", categoria := .regla_determinista, resumen := "Exigencia de inscripción DNERH (Art. 286.3) para artesanos autónomos.", funcionesAsociadas := ["artesanoAutonomoHabilitadoArt291"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ct_b3_cambio_ocupacion_fuera_60_dias_no_reclama_art192 :
    ∀ (b c : Bool) (d : Dias),
      d.valor > 60 →
      cambioOcupacionEsDespidoArt192 b c d = false := by
  intro b c d hd
  unfold cambioOcupacionEsDespidoArt192 plazoReclamoCambioOcupacionDiasArt192
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  omega

theorem thm_ct_b3_despido_ineficaz_exige_30_dias_art195_2 :
    ∀ (d : Dias) (j : Bool),
      d.valor > 30 →
      accionDespidoIneficazEnPlazoArt195_2 d j = false := by
  intro d j hd
  unfold accionDespidoIneficazEnPlazoArt195_2 plazoAccionDespidoIneficazDiasArt195_2
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  omega

theorem thm_ct_b3_compensacion_prestamo_suma_exacta_art212 :
    ∀ (f : CentavosUSD),
      (distribucionFondoConPrestamoArt212 f).1.valor +
      (distribucionFondoConPrestamoArt212 f).2.valor ≤ f.valor := by
  intro f
  unfold distribucionFondoConPrestamoArt212 aplicarPuntosBase
  unfold porcentajeRetencionHipotecaBpsArt212 porcentajeEntregaTrabajadorBpsArt212
  dsimp
  omega

theorem thm_ct_b3_pension_jubilado_sin_impuestos_art219 :
    ∀ (c : CentavosUSD),
      c.valor > 0 →
      impuestoPensionJubilarPermitidoArt219 c = false := by
  intro c hc
  unfold impuestoPensionJubilarPermitidoArt219
  simp only [decide_eq_false_iff_not, beq_iff_eq]
  omega

theorem thm_ct_b3_colectivo_publico_requiere_240h_art224 :
    ∀ (d1 d2 : Dias) (ap sup : Bool) (h : Horas),
      h.valor ≠ 240 →
      negociacionColectivaValidaArt224 d1 d2 ap true sup h = false := by
  intro d1 d2 ap sup h hh
  unfold negociacionColectivaValidaArt224 horasBaseMensualExtraArt224
  simp only [Bool.and_eq_false_iff, Bool.or_eq_false_iff, Bool.not_eq_false', decide_eq_false_iff_not, beq_iff_eq]
  exact Or.inr ⟨trivial, Or.inr hh⟩

theorem thm_ct_b3_hogar_menor_o_igual_15_prohibido_art262 :
    ∀ (e : Anios) (em af col : Bool),
      e.valor ≤ 15 →
      contratacionTrabajoHogarValidaArt262 e em af col = false := by
  intro e em af col he
  unfold contratacionTrabajoHogarValidaArt262 edadMinimaGeneralHogarAniosArt262 edadMinimaEmancipadoHogarAniosArt262
  have h1 : decide (e.valor ≥ 18) = false := by simp only [decide_eq_false_iff_not]; omega
  have h2 : decide (e.valor > 15) = false := by simp only [decide_eq_false_iff_not]; omega
  simp [h1, h2]

theorem thm_ct_b3_multa_domicilio_acotada_sexta_parte_art278 :
    ∀ (m r : CentavosUSD),
      m.valor * 6 > r.valor →
      multaObraDefectuosaValidaArt278 true m r = false := by
  intro m r hmr
  unfold multaObraDefectuosaValidaArt278 denominadorTopeMultaObraArt278
  simp only [Bool.true_and, decide_eq_false_iff_not]
  omega

theorem thm_ct_b3_artesano_excede_15_operarios_no_califica_art285 :
    ∀ (inv : Bool) (op ap : Nat),
      op > 15 →
      calificaComoArtesanoArt285 inv op ap = false := by
  intro inv op ap hop
  unfold calificaComoArtesanoArt285 maxOperariosArtesanoArt285
  have hne : decide (op ≤ 15 ∧ ap ≤ maxAprendicesArtesanoArt285) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hne]

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    derechoIndemnizacionDespidoIndirectoArt191 true = true ∧
    derechoIndemnizacionDespidoIndirectoArt191 false = false ∧
    cambioOcupacionEsDespidoArt192 false false ⟨59⟩ = true ∧
    cambioOcupacionEsDespidoArt192 false false ⟨60⟩ = true ∧
    cambioOcupacionEsDespidoArt192 false false ⟨61⟩ = false ∧
    cambioOcupacionEsDespidoArt192 true false ⟨10⟩ = false ∧
    avisoLiquidacionValidoArt193 ⟨0⟩ true = false ∧
    avisoLiquidacionValidoArt193 ⟨1⟩ true = true ∧
    avisoLiquidacionValidoArt193 ⟨2⟩ true = true ∧
    obligadoReadmitirPorReaperturaArt193 true ⟨0⟩ = true ∧
    obligadoReadmitirPorReaperturaArt193 true ⟨1⟩ = true ∧
    obligadoReadmitirPorReaperturaArt193 true ⟨2⟩ = false ∧
    pagoObraInterrumpidaArt194 true false ⟨10000⟩ ⟨1000⟩ = ⟨11000⟩ ∧
    rebajaPorRetardoObraArt195 ⟨10000⟩ ⟨1⟩ = ⟨100⟩ ∧
    despidoEsIneficazArt195_1 .embarazoGestacionOMaternidad true = true ∧
    despidoEsIneficazArt195_1 .dirigenteSindicalEnFuncionesArt187 false = false ∧
    accionDespidoIneficazEnPlazoArt195_2 ⟨29⟩ true = true ∧
    accionDespidoIneficazEnPlazoArt195_2 ⟨30⟩ true = true ∧
    accionDespidoIneficazEnPlazoArt195_2 ⟨31⟩ true = false ∧
    remuneracionesPendientesConRecargoArt195_3 ⟨10000⟩ = ⟨11000⟩ ∧
    indemnizacionAdicionalIneficazArt195_3 true ⟨100⟩ = ⟨1200⟩ ∧
    acumulaFondoReservaConRetornoArt197 ⟨6⟩ ⟨6⟩ true = false ∧
    acumulaFondoReservaConRetornoArt197 ⟨6⟩ ⟨7⟩ true = true ∧
    sucesorSolidarioFondoReservaArt198 true = true ∧
    disposicionFondoReservaValidaArt199 false = false ∧
    afectacionFondoReservaPermitidaArt200 (some .retencionIndemnizacionAbandonoODelito) = true ∧
    afectacionFondoReservaPermitidaArt200 none = false ∧
    debeDepositarEnIESSArt201 true false = true ∧
    debeDepositarEnIESSArt201 true true = false := by
  decide

example :
    liquidacionDirectaFondoReservaArt202 true false false ⟨10000⟩ ⟨1⟩ = ⟨10600⟩ ∧
    liquidacionDirectaFondoReservaArt202 true false true ⟨10000⟩ ⟨0⟩ = ⟨15000⟩ ∧
    derechoDeudosFondoReservaArt203 true true = true ∧
    basePromedioSinPruebaPlenaArt204 ⟨900⟩ = ⟨300⟩ ∧
    puedeConcederPrestamoHipotecarioArt205 true true = true ∧
    finPrestamoHipotecarioValidoArt206 .adquisicionOConstruccionCasaSinVivienda false = true ∧
    finPrestamoHipotecarioValidoArt206 .adquisicionOConstruccionCasaSinVivienda true = false ∧
    interesPrestamoValidoArt207 ⟨599⟩ true = true ∧
    interesPrestamoValidoArt207 ⟨600⟩ true = true ∧
    interesPrestamoValidoArt207 ⟨601⟩ true = false ∧
    caducaSeguroDesgravamenArt208 true 2 = false ∧
    caducaSeguroDesgravamenArt208 true 3 = true ∧
    caducaSeguroDesgravamenArt208 true 4 = true ∧
    procedeAmortizacionGradualArt209 true = true ∧
    cancelaDeudaYGravamenArt210 true = true ∧
    reservaLiquidezObligatoriaArt211 true = true ∧
    distribucionFondoConPrestamoArt212 ⟨10000⟩ = (⟨1000⟩, ⟨9000⟩) ∧
    porcentajePactadoCompensacionValidoArt213 ⟨999⟩ = false ∧
    porcentajePactadoCompensacionValidoArt213 ⟨1000⟩ = true ∧
    porcentajePactadoCompensacionValidoArt213 ⟨1001⟩ = true ∧
    porcentajePactadoCompensacionValidoArt213 ⟨9999⟩ = true ∧
    porcentajePactadoCompensacionValidoArt213 ⟨10000⟩ = true ∧
    porcentajePactadoCompensacionValidoArt213 ⟨10001⟩ = false ∧
    reglamentacionDescuentoTitulosValidaArt214 true true = true ∧
    disponibilidadFondoNoIncorporadoArt215 true true = true ∧
    pensionHerederosJubiladoArt217 true ⟨11⟩ ⟨50000⟩ = ⟨50000⟩ ∧
    pensionHerederosJubiladoArt217 true ⟨12⟩ ⟨50000⟩ = ⟨50000⟩ ∧
    pensionHerederosJubiladoArt217 true ⟨13⟩ ⟨50000⟩ = ⟨0⟩ ∧
    impuestoPensionJubilarPermitidoArt219 ⟨0⟩ = true ∧
    impuestoPensionJubilarPermitidoArt219 ⟨1⟩ = false := by
  decide

example :
    amparaContratoColectivoArt220 true false = true ∧
    legitimadoContratoColectivoArt221 true false ⟨5000⟩ 10 = false ∧
    legitimadoContratoColectivoArt221 true false ⟨5001⟩ 0 = false ∧
    legitimadoContratoColectivoArt221 true false ⟨5001⟩ 1 = true ∧
    legitimadoContratoColectivoArt221 true false ⟨5001⟩ 14 = true ∧
    legitimadoContratoColectivoArt221 true false ⟨5001⟩ 15 = true ∧
    legitimadoContratoColectivoArt221 true false ⟨5001⟩ 16 = false ∧
    legitimadoContratoColectivoArt221 true false ⟨10000⟩ 5 = true ∧
    legitimadoContratoColectivoArt221 true false ⟨10001⟩ 5 = false ∧
    legitimadoContratoColectivoArt221 false false ⟨5000⟩ 0 = false ∧
    legitimadoContratoColectivoArt221 false false ⟨5001⟩ 0 = true ∧
    legitimadoContratoColectivoArt221 false false ⟨10000⟩ 0 = true ∧
    legitimadoContratoColectivoArt221 false false ⟨10001⟩ 0 = false ∧
    capacidadRepresentacionColectivaArt222 true true false = true ∧
    notificacionProyectoEnTerminoArt223 ⟨47⟩ = true ∧
    notificacionProyectoEnTerminoArt223 ⟨48⟩ = true ∧
    notificacionProyectoEnTerminoArt223 ⟨49⟩ = false ∧
    negociacionColectivaValidaArt224 ⟨14⟩ ⟨20⟩ false true false ⟨240⟩ = false ∧
    negociacionColectivaValidaArt224 ⟨15⟩ ⟨29⟩ false true false ⟨240⟩ = true ∧
    negociacionColectivaValidaArt224 ⟨16⟩ ⟨30⟩ false true false ⟨240⟩ = true ∧
    negociacionColectivaValidaArt224 ⟨15⟩ ⟨31⟩ false true false ⟨240⟩ = false ∧
    negociacionColectivaValidaArt224 ⟨15⟩ ⟨20⟩ false true false ⟨239⟩ = false ∧
    negociacionColectivaValidaArt224 ⟨15⟩ ⟨20⟩ false true false ⟨241⟩ = false ∧
    competenciaTribunalArbitrajeArt225 false true = true ∧
    reclamacionColectivaCompletaArt226 ⟨true, true, true, true, true, true⟩ = true ∧
    tramiteNotificacionReclamacionValidoArt227 ⟨23⟩ ⟨3⟩ = true ∧
    tramiteNotificacionReclamacionValidoArt227 ⟨24⟩ ⟨3⟩ = true ∧
    tramiteNotificacionReclamacionValidoArt227 ⟨25⟩ ⟨3⟩ = false ∧
    tramiteNotificacionReclamacionValidoArt227 ⟨24⟩ ⟨2⟩ = false ∧
    tramiteNotificacionReclamacionValidoArt227 ⟨24⟩ ⟨4⟩ = false ∧
    contestacionCompletaArt228 ⟨true, true, true, true, true, true⟩ = true ∧
    procedeSuscripcionDirectaArt229 true = true ∧
    convocatoriaAudienciaConciliacionEnTerminoArt230 false ⟨47⟩ = true ∧
    convocatoriaAudienciaConciliacionEnTerminoArt230 false ⟨48⟩ = true ∧
    convocatoriaAudienciaConciliacionEnTerminoArt230 false ⟨49⟩ = false := by
  decide

example :
    plazosResolucionArbitralValidosArt231 ⟨5⟩ ⟨2⟩ ⟨1⟩ ⟨1⟩ = true ∧
    plazosResolucionArbitralValidosArt231 ⟨6⟩ ⟨3⟩ ⟨2⟩ ⟨2⟩ = true ∧
    plazosResolucionArbitralValidosArt231 ⟨7⟩ ⟨3⟩ ⟨2⟩ ⟨2⟩ = false ∧
    plazosResolucionArbitralValidosArt231 ⟨6⟩ ⟨4⟩ ⟨2⟩ ⟨2⟩ = false ∧
    plazosResolucionArbitralValidosArt231 ⟨6⟩ ⟨3⟩ ⟨3⟩ ⟨2⟩ = false ∧
    plazosResolucionArbitralValidosArt231 ⟨6⟩ ⟨3⟩ ⟨2⟩ ⟨3⟩ = false ∧
    tieneEfectoContratoColectivoArt232 false true false = true ∧
    indemnizacionDespidoDuranteNegociacionArt233 true true ⟨100⟩ = ⟨1200⟩ ∧
    pliegoSobreAsuntoEnNegociacionAdmisibleArt233 true = false ∧
    debeArchivarPliegoDuplicadoArt234 true true = true ∧
    habilitadaHuelgaPorDespidoEnRevisionArt235 true true = true ∧
    formalidadContratoColectivoValidaArt236 true true 2 = false ∧
    formalidadContratoColectivoValidaArt236 true true 3 = true ∧
    formalidadContratoColectivoValidaArt236 true true 4 = false ∧
    contenidoMinimoCompletoArt237 ⟨true, true, true, true, true, true⟩ = true ∧
    determinaAmbitoTerritorialYEmpresarialArt238 true true = true ∧
    modalidadDuracionAdmitidaArt239 .tiempoIndefinido = true ∧
    constanciaNumericaColectivoValidaArt240 true true = true ∧
    clausulaSuspensionColectivoValidaArt241 true true true = true ∧
    puedeEjercerAccionColectivaArt242 true false = true ∧
    subsistenCondicionesTrasDisolucionAsociacionArt243 true = true ∧
    prevaleceClausulaColectivaArt244 true = true ∧
    representanteAsociacionHabilArt245 ⟨17⟩ = false ∧
    representanteAsociacionHabilArt245 ⟨18⟩ = true ∧
    representanteAsociacionHabilArt245 ⟨19⟩ = true ∧
    amparadoPorContratoColectivoPublicoArt247 true false = true ∧
    amparadoPorContratoColectivoPublicoArt247 true true = false ∧
    habilitadoContratacionColectivaPublicaArt247_1 ⟨2015, 12, 20⟩ true true = true ∧
    habilitadoContratacionColectivaPublicaArt247_1 ⟨2015, 12, 21⟩ true true = false := by
  decide

example :
    solicitudRevisionColectivaValidaArt248 ⟨1⟩ ⟨6000⟩ ⟨60⟩ = false ∧
    solicitudRevisionColectivaValidaArt248 ⟨2⟩ ⟨5000⟩ ⟨60⟩ = false ∧
    solicitudRevisionColectivaValidaArt248 ⟨2⟩ ⟨5001⟩ ⟨59⟩ = false ∧
    solicitudRevisionColectivaValidaArt248 ⟨2⟩ ⟨5001⟩ ⟨60⟩ = true ∧
    solicitudRevisionColectivaValidaArt248 ⟨3⟩ ⟨10000⟩ ⟨61⟩ = true ∧
    solicitudRevisionColectivaValidaArt248 ⟨2⟩ ⟨10001⟩ ⟨60⟩ = false ∧
    separacionEmpleadorEnRevisionArt249 false true = true ∧
    terminaContratoColectivoArt250 true false = true ∧
    opcionAnteIncumplimientoColectivoArt251 false true = true ∧
    puedeDeclararseObligatorioArt252 66 100 67 100 true true = false ∧
    puedeDeclararseObligatorioArt252 67 100 67 100 true true = true ∧
    publicacionSolicitudObligatoriaValidaArt253 true false ⟨2⟩ = false ∧
    publicacionSolicitudObligatoriaValidaArt253 true false ⟨3⟩ = true ∧
    publicacionSolicitudObligatoriaValidaArt253 true false ⟨4⟩ = true ∧
    oposicionContratoObligatorioEnPlazoArt254 ⟨14⟩ true = true ∧
    oposicionContratoObligatorioEnPlazoArt254 ⟨15⟩ true = true ∧
    oposicionContratoObligatorioEnPlazoArt254 ⟨16⟩ true = false ∧
    procedeDecretoSinOposicionArt255 ⟨14⟩ false false = false ∧
    procedeDecretoSinOposicionArt255 ⟨15⟩ false false = false ∧
    procedeDecretoSinOposicionArt255 ⟨16⟩ false false = true ∧
    procedeDecretoConOposicionArt256 true true = true ∧
    prevaleceContratoObligatorioArt257 false = true ∧
    vigenciaYProrrogaObligatorioArt258 ⟨0⟩ ⟨3⟩ true = false ∧
    vigenciaYProrrogaObligatorioArt258 ⟨1⟩ ⟨3⟩ true = true ∧
    vigenciaYProrrogaObligatorioArt258 ⟨2⟩ ⟨2⟩ true = false ∧
    vigenciaYProrrogaObligatorioArt258 ⟨2⟩ ⟨3⟩ true = true ∧
    vigenciaYProrrogaObligatorioArt258 ⟨2⟩ ⟨4⟩ true = true ∧
    vigenciaYProrrogaObligatorioArt258 ⟨3⟩ ⟨3⟩ false = false ∧
    procedeRevisionContratoObligatorioArt259 ⟨2⟩ false true = true ∧
    procedeRevisionContratoObligatorioArt259 ⟨3⟩ false true = true ∧
    procedeRevisionContratoObligatorioArt259 ⟨4⟩ false true = false ∧
    terminaObligatorioPorFaltaAcuerdoArt260 false = true ∧
    procedeAccionDanosObligatorioArt261 true = true := by
  decide

example :
    contratacionTrabajoHogarValidaArt262 ⟨15⟩ true true false = false ∧
    contratacionTrabajoHogarValidaArt262 ⟨16⟩ true true false = true ∧
    contratacionTrabajoHogarValidaArt262 ⟨17⟩ false true false = false ∧
    contratacionTrabajoHogarValidaArt262 ⟨18⟩ false true false = true ∧
    contratacionTrabajoHogarValidaArt262 ⟨19⟩ false true false = true ∧
    accesoPreferencialCuidadoEducacionArt262_1 true = true ∧
    esTrabajadorRemuneradoHogarArt263 true false = true ∧
    esTrabajadorRemuneradoHogarArt263 true true = false ∧
    convierteEnIndefinidoHogarArt265 true = true ∧
    procedeAccionOficioHogarArt266 true true = true ∧
    subsisteContratoHogarConHerederosArt267 true false = true ∧
    cumpleObligacionesHogarArt268 true false ⟨14⟩ false = true ∧
    cumpleObligacionesHogarArt268 true false ⟨15⟩ false = false ∧
    cumpleObligacionesHogarArt268 true false ⟨15⟩ true = true ∧
    cumpleObligacionesHogarArt268 true false ⟨16⟩ true = true ∧
    jornadaTrabajoHogarValidaArt268_1 ⟨4⟩ ⟨39⟩ true false = true ∧
    jornadaTrabajoHogarValidaArt268_1 ⟨5⟩ ⟨40⟩ true false = true ∧
    jornadaTrabajoHogarValidaArt268_1 ⟨6⟩ ⟨40⟩ true false = false ∧
    jornadaTrabajoHogarValidaArt268_1 ⟨5⟩ ⟨41⟩ true false = false ∧
    proteccionImposibilidadLargoServicioArt270 true true = true ∧
    esTrabajoADomicilioArt271 true true true = true ∧
    calificaTrabajadorADomicilioArt272 false false = true ∧
    esTrabajoFamiliarArt273 true true false = true ∧
    esEmpleadorTrabajoDomicilioArt274 true false = true ∧
    cumpleRegistroTrabajoDomicilioArt275 true true = true ∧
    libretaTrabajoDomicilioValidaArt276 true true true = true ∧
    multaObraDefectuosaValidaArt278 true ⟨100⟩ ⟨600⟩ = true ∧
    multaObraDefectuosaValidaArt278 true ⟨101⟩ ⟨600⟩ = false ∧
    decisionComisionSalariosValidaArt279 2 4 true = true ∧
    criteriosFijacionTarifaDomicilioArt280 true = true ∧
    pagoIntegroDomicilioValidoArt281 ⟨0⟩ = true ∧
    pagoIntegroDomicilioValidoArt281 ⟨1⟩ = false ∧
    publicidadTarifaDomicilioValidaArt282 true true = true ∧
    requiereInspeccionTallerDomicilioArt283 4 false = false ∧
    requiereInspeccionTallerDomicilioArt283 5 false = false ∧
    requiereInspeccionTallerDomicilioArt283 6 false = true ∧
    notificacionEnfermedadContagiosaArt284 true true true = true ∧
    calificaComoArtesanoArt285 true 14 4 = true ∧
    calificaComoArtesanoArt285 true 15 5 = true ∧
    calificaComoArtesanoArt285 true 16 5 = false ∧
    calificaComoArtesanoArt285 true 15 6 = false ∧
    cumpleRequisitosMaestroTallerArt286 ⟨17⟩ true true true true = false ∧
    cumpleRequisitosMaestroTallerArt286 ⟨18⟩ true true true true = false ∧
    cumpleRequisitosMaestroTallerArt286 ⟨19⟩ true true true true = true ∧
    esArtesanoAutonomoArt287 true false false = true ∧
    esOperarioTallerArt288 true false = true ∧
    esContratistaArtesanalArt289 true = true ∧
    puedeEjercerArtesanadoArt290 true false = true ∧
    puedeIntegrarCooperativaJNDAArt290 true = true ∧
    artesanoAutonomoHabilitadoArt291 true = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque03
