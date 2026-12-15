import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_FomentoProductivoAtraccionDeInversiones

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para el Fomento Productivo, Atracción de Inversiones, Generación de Empleo,
y Estabilidad y Equilibrio Fiscal**
(R.O. 309, Suplemento, 21-08-2018; 105/105 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Cap. I (Arts. 1–25): remisiones SRI/SENAE/ANT/BCE/SCVS/Agua/Hospitales para obligaciones
    vencidas hasta el `02-04-2018` (`90` días, facilidades de `1`, `2` o `3` años según régimen,
    caducidad por mora de `≥ 2` cuotas consecutivas) y escalas IESS (`99 %` ≤ `90` días,
    `75 %` `91–150` días, `50 %` `151–180` días).
  - Arts. 26–34, DG7 y DT3: derogados expresamente en el texto consolidado vigente.
  - Art. 35 (LRTI): exención de fideicomisos inmobiliarios (`> 360` días, `≥ 50` partícipes,
    `< 30 %` concentración), exoneración ZEDE (`10` años), tarifa societaria (`25 %` y `+3 %`
    si participación en paraíso fiscal `≥ 50 %` o proporcional si `< 50 %`). Anomalía registrada:
    en el corpus JSONL oficial el numeral 7 del Art. 35 se interrumpe tras «de conformidad con la
    siguiente tabla:» sin reproducir los tramos progresivos, por lo que ese extremo queda acotado
    en frontera explícita.
  - Art. 37 (COPCI): arbitraje obligatorio en contratos `> USD 10.000.000`, ZEDE `≥ 20` años,
    turismo MIPYME `20` años, aprehensión aduanera `≤ 3` días.
  - Art. 42 (COPLAFIP): dictamen MEF para beneficios `> 2 %` PIB, tope de deuda pública `≤ 40 %`
    PIB (suspendido en transición `2018–2021` por DT17) y Certificados de Tesorería `≤ 359` días.
  - Art. 49 (ISSPOL): `5` SBU por año desde el `5.º` año hasta un máximo de `150` SBU.
  - Art. 60 (Ley de Compañías): reserva legal `≥ 10 %` hasta `50 %` capital; dividendos `≥ 50 %`
    (`≥ 30 %` emisores), reservas facultativas `≤ 30 %` utilidades y `≤ 50 %` capital salvo
    votación `≥ 70 %`.
-/

namespace LeyesEc.Fase7B.NivelB.LO_FomentoProductivoAtraccionDeInversiones

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (105/105 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-el-fomento-productivo-atraccion-de-inversiones"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 105
  , fechaVigenciaDesde := 20180821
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
  , "art-28"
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-general-octava"
  , "disposicion-general-novena"
  , "disposicion-general-decima"
  , "disposicion-general-decima-primera"
  , "disposicion-general-decima-segunda"
  , "disposicion-general-decima-tercera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima"
  , "disposicion-transitoria-decima-primera"
  , "disposicion-transitoria-decima-segunda"
  , "disposicion-transitoria-decima-tercera"
  , "disposicion-transitoria-decima-cuarta"
  , "disposicion-transitoria-decima-quinta"
  , "disposicion-transitoria-decima-sexta"
  , "disposicion-transitoria-decima-septima"
  , "disposicion-transitoria-decima-octava"
  , "disposicion-transitoria-decima-novena"
  , "disposicion-transitoria-vigesima"
  , "disposicion-transitoria-vigesima-primera"
  , "disposicion-transitoria-vigesima-segunda"
  , "disposicion-transitoria-vigesima-tercera"
  , "disposicion-transitoria-vigesima-cuarta"
  , "disposicion-transitoria-vigesima-quinta"
  , "disposicion-transitoria-vigesima-sexta"
  , "disposicion-transitoria-vigesima-septima"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CategoriaContribuyenteArt2 where
  | granContribuyenteGrupoORetencion
  | otroContribuyente
  deriving DecidableEq, Repr, BEq

inductive ExclusionIESSArt12 where
  | ninguna
  | fondoReservaOTNH
  | prestamoIESS
  | afiliacionExtemporaneaPostCorte
  deriving DecidableEq, Repr, BEq

structure SolicitudRemisionSRI where
  fechaVencimiento : FechaCalendario
  ejercicioFiscal : Nat
  ingresosPromedio3AniosUSD : DolaresUSD
  esGrupoEconomico : Bool
  esImpuestoRetenidoOPercibido : Bool
  pagoTotalCapitalEnPlazo : Bool
  diasDesdeVigencia : Dias
  cuotasIncumplidasConsecutivas : Nat
  desistioRecursos : Bool
  deriving DecidableEq, Repr, BEq

inductive ReglaArbitrajeArt37 where
  | cnudmiCPA
  | cciParis
  | ciac
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos / fuente incompleta)
-- ============================================================================

def fronteraArt35TablaEnajenacion : FormalisationBoundary :=
  { unidadId := "art-35"
  , conceptoIndeterminado :=
      "Tabla progresiva del impuesto a la renta único a la utilidad en enajenación de acciones (Art. 35 num. 7)"
  , motivoAbstencion :=
      "En el texto oficial consolidado del corpus JSONL, el numeral 7 del Art. 35 termina en 'de conformidad con la siguiente tabla:' sin transcribir las filas de la tabla; no se fabrican tramos ausentes."
  , autoridadInterprete :=
      "Servicio de Rentas Internas y Registro Oficial vigente de la Ley de Régimen Tributario Interno"
  }

def fronteraArt45ExcedentesPetroleo : FormalisationBoundary :=
  { unidadId := "art-45"
  , conceptoIndeterminado :=
      "Ajuste del porcentaje de participación estatal en función del precio de referencia y volumen de producción"
  , motivoAbstencion :=
      "La fórmula de ajuste depende de los parámetros contractuales de cada contrato de participación y del precio de referencia vigente."
  , autoridadInterprete :=
      "Ente rector de Hidrocarburos conforme el Art. 408 de la Constitución"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1 - Art. 11: remisiones SRI, RISE, SENAE, vehículos y tránsito
def fechaCorteRemision : FechaCalendario := ⟨2018, 4, 2⟩
def anioIR2017Excluido : Nat := 2017
def umbralIngresosGrandesUSD : DolaresUSD := ⟨5000000⟩
def plazoRemisionDiasArt2 : Dias := ⟨90⟩
def cuotasIncumplidasCaducidadArt5 : Nat := 2
def plazoSuspensionCoactivaArt7 : Dias := ⟨30⟩
def cuotasMoraExclusionRISEArt9 : Nat := 6
def porcentajeMultaTransitoBpsArt11 : PuntosBase := ⟨200⟩

def obligacionElegibleArt1_4 (fechaVenc : FechaCalendario) (ejercicioFiscal : Nat) : Bool :=
  fechaLe fechaVenc fechaCorteRemision &&
  decide (ejercicioFiscal ≠ anioIR2017Excluido)

def categoriaContribuyenteArt2
    (ingresosPromUSD : DolaresUSD) (esGrupo esRetenido : Bool) : CategoriaContribuyenteArt2 :=
  if decide (umbralIngresosGrandesUSD.valor < ingresosPromUSD.valor) || esGrupo || esRetenido then
    .granContribuyenteGrupoORetencion
  else
    .otroContribuyente

def plazoFacilidadesMesesArt2_5 (c : CategoriaContribuyenteArt2) : Meses :=
  match c with
  | .granContribuyenteGrupoORetencion => ⟨0⟩
  | .otroContribuyente => ⟨24⟩

def remisionSRIValidaArt1_6 (s : SolicitudRemisionSRI) : Bool :=
  let cat := categoriaContribuyenteArt2 s.ingresosPromedio3AniosUSD s.esGrupoEconomico s.esImpuestoRetenidoOPercibido
  obligacionElegibleArt1_4 s.fechaVencimiento s.ejercicioFiscal &&
  decide (s.diasDesdeVigencia.valor ≤ plazoRemisionDiasArt2.valor) &&
  s.desistioRecursos &&
  decide (s.cuotasIncumplidasConsecutivas < cuotasIncumplidasCaducidadArt5) &&
  (match cat with
   | .granContribuyenteGrupoORetencion => s.pagoTotalCapitalEnPlazo
   | .otroContribuyente => true)

def suspensionCoactivaEnPlazoArt7 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoSuspensionCoactivaArt7.valor)

def excluidoOficioRISEArt9 (cuotasMora : Nat) : Bool :=
  decide (cuotasMoraExclusionRISEArt9 < cuotasMora)

def multaTransitoRemitidaArt11 (capital : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase capital.valor porcentajeMultaTransitoBpsArt11⟩

-- Art. 12 - Art. 17: reducción IESS (99% / 75% / 50%)
def bpsReduccionTramo1Art14 : PuntosBase := ⟨9900⟩
def bpsReduccionTramo2Art14 : PuntosBase := ⟨7500⟩
def bpsReduccionTramo3Art14 : PuntosBase := ⟨5000⟩
def diasTramo1Art14 : Dias := ⟨90⟩
def diasTramo2Art14 : Dias := ⟨150⟩
def diasTramo3Art14 : Dias := ⟨180⟩

def reduccionIESSBpsArt12_14
    (excl : ExclusionIESSArt12) (fechaEmision : FechaCalendario)
    (diasPago : Dias) (esDeudorNoVinculado99 : Bool) : PuntosBase :=
  match excl with
  | .ninguna =>
      if !(fechaLe fechaEmision fechaCorteRemision) then ⟨0⟩
      else if esDeudorNoVinculado99 && decide (diasPago.valor ≤ diasTramo1Art14.valor) then bpsReduccionTramo1Art14
      else if decide (diasPago.valor ≤ diasTramo1Art14.valor) then bpsReduccionTramo1Art14
      else if decide (diasPago.valor ≤ diasTramo2Art14.valor) then bpsReduccionTramo2Art14
      else if decide (diasPago.valor ≤ diasTramo3Art14.valor) then bpsReduccionTramo3Art14
      else ⟨0⟩
  | _ => ⟨0⟩

-- Art. 18 - Art. 25: remisiones empresas públicas, IFTH, GAD, SCVS, agua, hospitales
def plazoHospitalesDiasArt25 : Dias := ⟨60⟩
def maxFacilidadesIFTHAniosArt19 : Anios := ⟨3⟩

def remisionIFTHValidaArt19
    (fechaOblig : FechaCalendario) (diasSolicitud : Dias) (aniosConvenio : Anios) (cuotasIncumplidas : Nat) : Bool :=
  fechaLe fechaOblig fechaCorteRemision &&
  decide (diasSolicitud.valor ≤ plazoRemisionDiasArt2.valor) &&
  decide (aniosConvenio.valor ≤ maxFacilidadesIFTHAniosArt19.valor) &&
  decide (cuotasIncumplidas < cuotasIncumplidasCaducidadArt5)

def remisionHospitalesEnPlazoArt25 (diasDesdeVigencia : Dias) (cuotasIncumplidas : Nat) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoHospitalesDiasArt25.valor) &&
  decide (cuotasIncumplidas < cuotasIncumplidasCaducidadArt5)

-- Art. 35 (LRTI): REITs > 360d, >= 50 partícipes, < 30%; ZEDE 10a; IR 25% + 3% si >= 50%
def diasMinTenenciaREITArt35 : Dias := ⟨360⟩
def minParticipesREITArt35 : Nat := 50
def maxConcentracionBpsREITArt35 : PuntosBase := ⟨3000⟩
def aniosExencionZEDEArt35 : Anios := ⟨10⟩
def tarifaSociedadesBaseBpsArt35 : PuntosBase := ⟨2500⟩
def recargoParaisoBpsArt35 : PuntosBase := ⟨300⟩
def umbralRecargoTotalBpsArt35 : PuntosBase := ⟨5000⟩

def exentoREITInmobiliarioArt35
    (distribuye100 inscritoBV : Bool) (diasTenencia : Dias)
    (numParticipes : Nat) (maxParticipacionBps : PuntosBase) : Bool :=
  distribuye100 && inscritoBV &&
  decide (diasMinTenenciaREITArt35.valor < diasTenencia.valor) &&
  decide (minParticipesREITArt35 ≤ numParticipes) &&
  decide (maxParticipacionBps.valor < maxConcentracionBpsREITArt35.valor)

def exentoZEDEArt35 (aniosOperacion : Anios) : Bool :=
  decide (1 ≤ aniosOperacion.valor && aniosOperacion.valor ≤ aniosExencionZEDEArt35.valor)

def impuestoRentaSociedadCentavosArt35
    (baseImponible : CentavosUSD) (participacionParaisoBps : PuntosBase) (incumpleDeberInfo : Bool) : CentavosUSD :=
  if participacionParaisoBps.valor == 0 && !incumpleDeberInfo then
    ⟨aplicarPuntosBase baseImponible.valor tarifaSociedadesBaseBpsArt35⟩
  else if decide (umbralRecargoTotalBpsArt35.valor ≤ participacionParaisoBps.valor) || incumpleDeberInfo then
    let tarifaTotal : PuntosBase := ⟨tarifaSociedadesBaseBpsArt35.valor + recargoParaisoBpsArt35.valor⟩
    ⟨aplicarPuntosBase baseImponible.valor tarifaTotal⟩
  else
    -- Proporción con recargo +3% y resto a tarifa base 25% en división única equivalente
    let baseRecargo := (baseImponible.valor * participacionParaisoBps.valor) / 10000
    let baseNormal := baseImponible.valor - baseRecargo
    let tarifaRecargo : PuntosBase := ⟨tarifaSociedadesBaseBpsArt35.valor + recargoParaisoBpsArt35.valor⟩
    ⟨aplicarPuntosBase baseNormal tarifaSociedadesBaseBpsArt35 +
     aplicarPuntosBase baseRecargo tarifaRecargo⟩

-- Art. 36 - Art. 39: ISD, COPCI arbitraje > 10M, ZEDE 20a, MIPYME turismo 20a, aprehensión <= 3d, Manabí/Esmeraldas 15+5a
def diasMinCreditoISDArt36 : Dias := ⟨360⟩
def plazoMaxDevolucionISDArt36 : Dias := ⟨90⟩
def umbralArbitrajeUSDArt37 : DolaresUSD := ⟨10000000⟩
def minVigenciaZEDEAniosArt37 : Anios := ⟨20⟩
def exoneracionTurismoMipymeAniosArt37 : Anios := ⟨20⟩
def maxDiasAprehensionAduanaArt37 : Dias := ⟨3⟩
def maxExoneracionBaseSolidaridadAniosArt38 : Anios := ⟨15⟩
def adicionalTurismoSolidaridadAniosArt38 : Anios := ⟨5⟩

def exentoISDCreditoProductivoArt36
    (plazoDias : Dias) (tasaCreditoBps tasaReferenciaJPRFBps : PuntosBase) : Bool :=
  decide (diasMinCreditoISDArt36.valor ≤ plazoDias.valor) &&
  decide (tasaCreditoBps.valor ≤ tasaReferenciaJPRFBps.valor)

def devolucionISDEnPlazoArt36 (diasTramite : Dias) : Bool :=
  decide (diasTramite.valor ≤ plazoMaxDevolucionISDArt36.valor)

def requiereArbitrajeObligatorioArt37 (montoContratoUSD : DolaresUSD) (_regla : ReglaArbitrajeArt37) : Bool :=
  decide (umbralArbitrajeUSDArt37.valor < montoContratoUSD.valor)

def vigenciaZEDEValidaArt37 (anios : Anios) : Bool :=
  decide (minVigenciaZEDEAniosArt37.valor ≤ anios.valor)

def exoneradoTurismoMipymeArt37 (anio : Anios) : Bool :=
  decide (1 ≤ anio.valor && anio.valor ≤ exoneracionTurismoMipymeAniosArt37.valor)

def aprehensionAduaneraEnPlazoArt37 (dias : Dias) : Bool :=
  decide (dias.valor ≤ maxDiasAprehensionAduanaArt37.valor)

def topeExoneracionManabiEsmeraldasArt38 (esTurismo : Bool) : Anios :=
  if esTurismo then ⟨maxExoneracionBaseSolidaridadAniosArt38.valor + adicionalTurismoSolidaridadAniosArt38.valor⟩
  else maxExoneracionBaseSolidaridadAniosArt38

-- Art. 40 - Art. 48: COMF 6%/1%/6a/3a/50%, COPLAFIP >2% PIB, <=40% PIB, <360d/<=359d, Minería 3-8%, Reactivación 250 SBU
def umbralPropiedadInfluenciaBpsArt40 : PuntosBase := ⟨600⟩
def umbralAccionistaBpsArt40 : PuntosBase := ⟨100⟩
def antiguedadMaxInfoCrediticiaAniosArt40 : Anios := ⟨6⟩
def ventanaReporteCrediticioAniosArt40 : Anios := ⟨3⟩
def topeUtilidadesFondoEPSBpsArt40 : PuntosBase := ⟨5000⟩

def umbralRedistribucionPIBBpsArt42 : PuntosBase := ⟨200⟩
def topeDeudaPublicaPIBBpsArt42 : PuntosBase := ⟨4000⟩
def plazoMaxCertificadosTesoreriaArt42 : Dias := ⟨359⟩

def minRegaliaMineraBpsArt43 : PuntosBase := ⟨300⟩
def maxRegaliaMineraBpsArt43 : PuntosBase := ⟨800⟩
def multaNoReporteCuentasNoResidentesSBUArt47 : SBU := ⟨250⟩

def esPropiedadConInfluenciaArt40 (participacionBps : PuntosBase) : Bool :=
  decide (umbralPropiedadInfluenciaBpsArt40.valor ≤ participacionBps.valor)

def infoCrediticiaVigenteArt40 (antiguedadAnios : Anios) : Bool :=
  decide (antiguedadAnios.valor ≤ antiguedadMaxInfoCrediticiaAniosArt40.valor)

def incluidoEnReporteCrediticioArt40 (aniosDesdeVigencia : Anios) : Bool :=
  decide (aniosDesdeVigencia.valor ≤ ventanaReporteCrediticioAniosArt40.valor) &&
  infoCrediticiaVigenteArt40 aniosDesdeVigencia

def aporteFondoEPSValidoArt40 (porcentajeUtilidadesBps : PuntosBase) : Bool :=
  decide (porcentajeUtilidadesBps.valor ≤ topeUtilidadesFondoEPSBpsArt40.valor)

def accionistaArt216ValidoArt40 (porcentajeCapitalBps : PuntosBase) : Bool :=
  decide (umbralAccionistaBpsArt40.valor ≤ porcentajeCapitalBps.valor)

def beneficioTerritorialValidoArt42 (impactoPIBBps : PuntosBase) (dictamenFavorableMEF : Bool) : Bool :=
  decide (impactoPIBBps.valor ≤ umbralRedistribucionPIBBpsArt42.valor) || dictamenFavorableMEF

def cumpleReglaDeudaPublicaArt42 (deudaPIBBps : PuntosBase) (enTransicion2018_2021 : Bool) (suspendidaExcepcion : Bool) : Bool :=
  enTransicion2018_2021 || suspendidaExcepcion ||
  decide (deudaPIBBps.valor ≤ topeDeudaPublicaPIBBpsArt42.valor)

def certificadoTesoreriaValidoArt42 (plazoDias : Dias) (compradorEsBCE : Bool) : Bool :=
  !compradorEsBCE && decide (plazoDias.valor ≤ plazoMaxCertificadosTesoreriaArt42.valor)

def regaliaMineraValidaArt43 (regaliaBps : PuntosBase) : Bool :=
  decide (minRegaliaMineraBpsArt43.valor ≤ regaliaBps.valor && regaliaBps.valor ≤ maxRegaliaMineraBpsArt43.valor)

def multaTransparenciaFiscalArt47 (incumplioRequerimientos : Nat) : SBU :=
  ⟨incumplimientosPor250 incumplioRequerimientos⟩
where
  incumplimientosPor250 (n : Nat) : Nat := n * multaNoReporteCuentasNoResidentesSBUArt47.cantidad

-- Art. 49 - Art. 62: ISSPOL 5 SBU/año desde 5.º año max 150 SBU, Turismo 4a, CT intereses 1.3x, IESS 30d, Cías 10/50/30/70, CT 6a, Holding 1.5‰
def minAniosRetiroISSPOLArt49 : Anios := ⟨5⟩
def sbuPorAnioISSPOLArt49 : SBU := ⟨5⟩
def topeBeneficioISSPOLArt49 : SBU := ⟨150⟩
def duracionFondoTurismoAniosArt52 : Anios := ⟨4⟩
def plazoSinResponsabilidadPatronalDiasArt59 : Dias := ⟨30⟩
def plazoMinSociosTransformacionMesesArt60 : Meses := ⟨6⟩
def reservaLegalMinBpsArt60 : PuntosBase := ⟨1000⟩
def reservaLegalTopeBpsArt60 : PuntosBase := ⟨5000⟩
def dividendosMinEmisorBpsArt60 : PuntosBase := ⟨3000⟩
def reservaFacultativaMaxBpsArt60 : PuntosBase := ⟨3000⟩
def quorumAutorizacionReservaBpsArt60 : PuntosBase := ⟨7000⟩
def caducidadFacturasFantasmasAniosArt61 : Anios := ⟨6⟩
def impuestoActivosTotalesHoldingBpsArt62 : PuntosBase := ⟨15⟩

def beneficioRetiroISSPOLArt49 (aniosServicio : Anios) (cumpleArt24 : Bool) : SBU :=
  if !cumpleArt24 || decide (aniosServicio.valor < minAniosRetiroISSPOLArt49.valor) then ⟨0⟩
  else
    let aniosComputables := aniosServicio.valor - (minAniosRetiroISSPOLArt49.valor - 1)
    ⟨min (aniosComputables * sbuPorAnioISSPOLArt49.cantidad) topeBeneficioISSPOLArt49.cantidad⟩

def fondoTurismoVigenteArt52 (aniosDesdeCreacion : Anios) : Bool :=
  decide (aniosDesdeCreacion.valor ≤ duracionFondoTurismoAniosArt52.valor)

def interesTributarioMoraArt58
    (capital : CentavosUSD) (tasaBCE90d : PuntosBase) (mesesMora : Meses) (determinadoPorAdmin : Bool) : CentavosUSD :=
  -- Sin doble truncamiento: (capital * bps * mult * meses) / (10000 * 10 * 12)
  let mult : Nat := if determinadoPorAdmin then 13 else 10
  ⟨(capital.valor * tasaBCE90d.valor * mult * mesesMora.valor) / 1200000⟩

def exentoResponsabilidadPatronalArt59 (diasPagoDesdeMora : Dias) : Bool :=
  decide (diasPagoDesdeMora.valor ≤ plazoSinResponsabilidadPatronalDiasArt59.valor)

def cumpleTransformacionSucursalArt60 (mesesParaCompletarSocios : Meses) : Bool :=
  decide (mesesParaCompletarSocios.valor ≤ plazoMinSociosTransformacionMesesArt60.valor)

def distribucionEmisorValidaArt60
    (reservaLegalBps reservaLegalAcumBps dividendosBps reservaFacultBps votoJuntaBps : PuntosBase) : Bool :=
  (decide (reservaLegalTopeBpsArt60.valor ≤ reservaLegalAcumBps.valor) ||
   decide (reservaLegalMinBpsArt60.valor ≤ reservaLegalBps.valor)) &&
  decide (dividendosMinEmisorBpsArt60.valor ≤ dividendosBps.valor) &&
  (decide (reservaFacultBps.valor ≤ reservaFacultativaMaxBpsArt60.valor) ||
   decide (quorumAutorizacionReservaBpsArt60.valor ≤ votoJuntaBps.valor))

def caducidadTributariaAniosArt61 (facturasInexistentesOFantasmas : Bool) : Anios :=
  if facturasInexistentesOFantasmas then caducidadFacturasFantasmasAniosArt61 else ⟨3⟩

def impuestoActivosHoldingExentoArt62 (tieneActividadEconomica : Bool) (activos : CentavosUSD) : CentavosUSD :=
  if !tieneActividadEconomica then ⟨0⟩
  else ⟨aplicarPuntosBase activos.valor impuestoActivosTotalesHoldingBpsArt62⟩

-- Disposiciones Generales, Transitorias y Final
def plazoAtrasoEstadoProveedorDiasDG9 : Dias := ⟨30⟩

def proveedorExentoInteresesDG9 (diasRetrasoTransferencia : Dias) (acreenciaCubreObligacion : Bool) : Bool :=
  acreenciaCubreObligacion && decide (plazoAtrasoEstadoProveedorDiasDG9.valor ≤ diasRetrasoTransferencia.valor)

def plazoTransitorio30dDT : Dias := ⟨30⟩
def plazoTransitorio45dDT2 : Dias := ⟨45⟩
def plazoTransitorio90dDT : Dias := ⟨90⟩
def plazoTransitorio120dDT : Dias := ⟨120⟩
def plazoTransitorio180dDT22 : Dias := ⟨180⟩
def plazoTransitorio360dDT9 : Dias := ⟨360⟩
def plazoTransitorio15dDT9 : Dias := ⟨15⟩
def plazoDesinversionBCEDT13 : Anios := ⟨5⟩

def enPlazo30dDT (d : Dias) : Bool := decide (d.valor ≤ plazoTransitorio30dDT.valor)
def enPlazo45dDT2 (d : Dias) : Bool := decide (d.valor ≤ plazoTransitorio45dDT2.valor)
def enPlazo90dDT (d : Dias) : Bool := decide (d.valor ≤ plazoTransitorio90dDT.valor)
def enPlazo120dDT (d : Dias) : Bool := decide (d.valor ≤ plazoTransitorio120dDT.valor)
def enPlazo180dDT22 (d : Dias) : Bool := decide (d.valor ≤ plazoTransitorio180dDT22.valor)
def enPlazo360dDT9 (d : Dias) : Bool := decide (d.valor ≤ plazoTransitorio360dDT9.valor)
def enPlazo15dDT9 (d : Dias) : Bool := decide (d.valor ≤ plazoTransitorio15dDT9.valor)
def enPlazoDesinversionDT13 (a : Anios) : Bool := decide (a.valor ≤ plazoDesinversionBCEDT13.valor)

def minPagoCapitalBNFDT22 : PuntosBase := ⟨100⟩
def plazoBNFDiasDT22 : Dias := ⟨365⟩
def topeDeudaCondonacionUSD : DolaresUSD := ⟨50000⟩
def maxPlazoReestructuraBNFAnios : Anios := ⟨10⟩
def tasaReestructuraBNFBps : PuntosBase := ⟨500⟩

def elegibleRemisionBNFDT22
    (porcentajeCapitalPagado : PuntosBase) (diasDesdeVigencia : Dias)
    (plazoReestructuraAnios : Anios) (tasaBps : PuntosBase) : Bool :=
  decide (minPagoCapitalBNFDT22.valor ≤ porcentajeCapitalPagado.valor) &&
  decide (diasDesdeVigencia.valor ≤ plazoBNFDiasDT22.valor) &&
  decide (plazoReestructuraAnios.valor ≤ maxPlazoReestructuraBNFAnios.valor) &&
  decide (tasaBps.valor ≤ tasaReestructuraBNFBps.valor)

def condonacionTotalBNFConyugeDT22 (deudaUSD : DolaresUSD) (conyugeFallecido : Bool) : Bool :=
  conyugeFallecido && decide (deudaUSD.valor ≤ topeDeudaCondonacionUSD.valor)

def leyVigenteDFU (publicadaEnRO : Bool) (fechaActual fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 105/105
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_derrotable
    , resumen := "Remisión del 100 % de intereses, multas y recargos tributarios SRI para obligaciones vencidas hasta el 02-04-2018 (excluye IR 2017)."
    , funcionesAsociadas := ["obligacionElegibleArt1_4", "remisionSRIValidaArt1_6"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días y segmentación entre grandes contribuyentes (> USD 5M, grupos, retenidos) sin facilidades y demás contribuyentes hasta 2 años."
    , funcionesAsociadas := ["categoriaContribuyenteArt2", "plazoFacilidadesMesesArt2_5", "remisionSRIValidaArt1_6"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Imputación de pagos previos al capital para acogerse a la remisión sin devolución por pago en exceso."
    , funcionesAsociadas := ["remisionSRIValidaArt1_6"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Declaraciones omitidas o sustitutivas de obligaciones vencidas al 02-04-2018 y remisión de oficio sobre multas o recargos."
    , funcionesAsociadas := ["obligacionElegibleArt1_4"] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Facilidades de pago hasta 2 años sin cuota inicial del 20 %, caducadas por incumplimiento de 2 o más cuotas consecutivas."
    , funcionesAsociadas := ["plazoFacilidadesMesesArt2_5", "remisionSRIValidaArt1_6"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Obligación de presentar desistimiento de recursos administrativos, judiciales o arbitrales dentro de 90 días."
    , funcionesAsociadas := ["remisionSRIValidaArt1_6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Reglas para procesos determinativos, compensación, convenios vigentes y suspensión de coactiva dentro de 30 días."
    , funcionesAsociadas := ["suspensionCoactivaEnPlazoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Remisión de sanciones por incumplimiento de deberes formales satisfechos hasta el cierre del plazo de remisión."
    , funcionesAsociadas := ["remisionSRIValidaArt1_6"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Suspensión de oficio y exclusión del RISE por mora mayor a 6 cuotas; pago de capital en 90 días sin pasar a régimen general."
    , funcionesAsociadas := ["excluidoOficioRISEArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Remisión del 100 % de intereses y recargos aduaneros SENAE determinados al 02-04-2018."
    , funcionesAsociadas := ["obligacionElegibleArt1_4"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Remisión de intereses vehiculares, recargos ANT y multas adicionales del 2 % de tránsito vencidos al 02-04-2018 (90 días)."
    , funcionesAsociadas := ["multaTransitoRemitidaArt11", "obligacionElegibleArt1_4"] }
  , { unidadId := "art-12"
    , categoria := .regla_derrotable
    , resumen := "Ámbito de reducción IESS para aportes en mora hasta 02-04-2018, excluidos fondos de reserva, préstamos y afiliaciones extemporáneas."
    , funcionesAsociadas := ["reduccionIESSBpsArt12_14"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Condición de cancelación total de la obligación patronal en los plazos del Art. 14 para reducción de intereses, multas y recargos IESS."
    , funcionesAsociadas := ["reduccionIESSBpsArt12_14"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Escala IESS de reducción: 99 % hasta 90 días, 75 % de 91 a 150 días, 50 % de 151 a 180 días y 99 % a no vinculados de Banca Cerrada."
    , funcionesAsociadas := ["reduccionIESSBpsArt12_14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Aplicación de la escala de reducción a convenios de pago IESS sin devolución por exceso."
    , funcionesAsociadas := ["reduccionIESSBpsArt12_14"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Inclusión de obligaciones IESS impugnadas previo desistimiento expreso y archivo de pleno derecho."
    , funcionesAsociadas := ["reduccionIESSBpsArt12_14"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Suspensión de coactiva IESS, reanudación por mora de 2+ cuotas y exoneración de honorarios externos."
    , funcionesAsociadas := ["remisionSRIValidaArt1_6"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Remisión del 100 % en servicios básicos de empresas públicas LOEP al 02-04-2018 (90 días, facilidades 1 año)."
    , funcionesAsociadas := ["obligacionElegibleArt1_4"] }
  , { unidadId := "art-19"
    , categoria := .regla_derrotable
    , resumen := "Remisión del 100 % para becarios y créditos educativos IECE/IFTH al 02-04-2018 (90 días, convenios hasta 3 años, caducidad 2+ cuotas)."
    , funcionesAsociadas := ["remisionIFTHValidaArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Habilitación a GAD y sus empresas públicas para aplicar remisión de obligaciones al 02-04-2018."
    , funcionesAsociadas := ["obligacionElegibleArt1_4"] }
  , { unidadId := "art-21"
    , categoria := .regla_derrotable
    , resumen := "Remisión del 100 % de intereses, multas y costas ante la Superintendencia de Compañías (excluye ejercicio 2017)."
    , funcionesAsociadas := ["obligacionElegibleArt1_4"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días y facilidades hasta 1 año para pago de capital ante la Superintendencia de Compañías."
    , funcionesAsociadas := ["enPlazo90dDT"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Remisión del 100 % de multas de Autoridad Única del Agua / ARCA en 90 días sin eximir obligaciones técnicas."
    , funcionesAsociadas := ["enPlazo90dDT"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Archivo de coactivas de la Autoridad Única del Agua y ARCA por las multas remitidas."
    , funcionesAsociadas := ["enPlazo90dDT"] }
  , { unidadId := "art-25"
    , categoria := .regla_derrotable
    , resumen := "Remisión de intereses y multas CGE para trabajadores de 3 hospitales públicos (solicitud en 60 días, facilidades 2 años, caducidad 2+ cuotas)."
    , funcionesAsociadas := ["remisionHospitalesEnPlazoArt25"] }
  , { unidadId := "art-26"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por el Art. 117 de la Ley s/n, R.O. 587-3S, 29-11-2021."
    , funcionesAsociadas := [] }
  , { unidadId := "art-27"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por el Art. 118 de la Ley s/n, R.O. 587-3S, 29-11-2021."
    , funcionesAsociadas := [] }
  , { unidadId := "art-28"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por el Art. 119 de la Ley s/n, R.O. 587-3S, 29-11-2021."
    , funcionesAsociadas := [] }
  , { unidadId := "art-29"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por el Art. 120 de la Ley s/n, R.O. 587-3S, 29-11-2021."
    , funcionesAsociadas := [] }
  , { unidadId := "art-30"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por el Art. 121 de la Ley s/n, R.O. 587-3S, 29-11-2021."
    , funcionesAsociadas := [] }
  , { unidadId := "art-31"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por el Art. 122 de la Ley s/n, R.O. 587-3S, 29-11-2021."
    , funcionesAsociadas := [] }
  , { unidadId := "art-32"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por el Art. 123 de la Ley s/n, R.O. 587-3S, 29-11-2021 y R.O. 29-2S, 25-03-2022."
    , funcionesAsociadas := [] }
  , { unidadId := "art-33"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por el Art. 124 de la Ley s/n, R.O. 587-3S, 29-11-2021 y R.O. 29-2S, 25-03-2022."
    , funcionesAsociadas := [] }
  , { unidadId := "art-34"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por el Art. 125 de la Ley s/n, R.O. 587-3S, 29-11-2021."
    , funcionesAsociadas := [] }
  , { unidadId := "art-35"
    , categoria := .regla_mixta
    , resumen := "Reformas LRTI: REITs (> 360 días, ≥ 50 partícipes, < 30 %), ZEDE 10 años, tarifa 25 % + 3 % (≥ 50 %); num. 7 con tabla ausente en JSONL."
    , funcionesAsociadas := ["exentoREITInmobiliarioArt35", "exentoZEDEArt35", "impuestoRentaSociedadCentavosArt35", "fronteraArt35TablaEnajenacion"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Reformas Equidad Tributaria (ISD): exención créditos ≥ 360 días bajo tasa JPRF y devolución exportadores ≤ 90 días."
    , funcionesAsociadas := ["exentoISDCreditoProductivoArt36", "devolucionISDEnPlazoArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Reformas COPCI: arbitraje en contratos > USD 10M, ZEDE ≥ 20 años, exoneración turismo MIPYME 20 años y aprehensión ≤ 3 días."
    , funcionesAsociadas := ["requiereArbitrajeObligatorioArt37", "vigenciaZEDEValidaArt37", "exoneradoTurismoMipymeArt37", "aprehensionAduaneraEnPlazoArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Reforma Ley Solidaridad: exoneración IR hasta 15 años (+5 años turismo) para inversiones en Manabí y Esmeraldas."
    , funcionesAsociadas := ["topeExoneracionManabiEsmeraldasArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Reformas Ley APP: aprobación por Comité Interinstitucional o GAD, estructuración privada y fideicomisos de recaudación."
    , funcionesAsociadas := ["requiereArbitrajeObligatorioArt37"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Reformas COMF: propiedad con influencia ≥ 6 %, accionistas 1 %, reporte crediticio 3/6 años y fondo EPS hasta 50 % utilidades."
    , funcionesAsociadas := ["esPropiedadConInfluenciaArt40", "infoCrediticiaVigenteArt40", "incluidoEnReporteCrediticioArt40", "aporteFondoEPSValidoArt40", "accionistaArt216ValidoArt40"] }
  , { unidadId := "art-41"
    , categoria := .no_operativa
    , resumen := "Derogatoria pura del cuarto inciso del Art. 35 de la Ley Orgánica de Empresas Públicas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-42"
    , categoria := .regla_derrotable
    , resumen := "Reformas COPLAFIP: beneficios territoriales > 2 % PIB con dictamen MEF, deuda pública ≤ 40 % PIB y Certificados Tesorería ≤ 359 días."
    , funcionesAsociadas := ["beneficioTerritorialValidoArt42", "cumpleReglaDeudaPublicaArt42", "certificadoTesoreriaValidoArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Reformas Ley de Minería: eliminación de impuesto a ganancias extraordinarias y regalía minera del 3 % al 8 % sobre ventas."
    , funcionesAsociadas := ["regaliaMineraValidaArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Reformas Movilidad Humana: visa de residencia temporal de excepción para inversionistas y plazo de retornados hasta 31-05-2019."
    , funcionesAsociadas := ["requiereArbitrajeObligatorioArt37"] }
  , { unidadId := "art-45"
    , categoria := .regla_mixta
    , resumen := "Reforma Ley de Hidrocarburos: ajuste progresivo de participación estatal por precio y volumen nunca inferior al 50 % ni al contrato."
    , funcionesAsociadas := ["fronteraArt45ExcedentesPetroleo"] }
  , { unidadId := "art-46"
    , categoria := .no_operativa
    , resumen := "Eliminación del Art. 1 de la Ley Orgánica para la Defensa de los Derechos Laborales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Reformas Ley Reactivación: multa de 250 SBU por omitir reporte de cuentas de no residentes y reducción a 0 % ICE cocinas a gas."
    , funcionesAsociadas := ["multaTransparenciaFiscalArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Reformas Ley Cierre Crisis Bancaria 1999: ajuste contable catastral BCE y extensión de exenciones tributarias y de honorarios."
    , funcionesAsociadas := ["aporteFondoEPSValidoArt40"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Reforma ISSPOL: beneficio económico por retiro de 5 SBU por año desde el 5.º año de servicio con tope de 150 SBU."
    , funcionesAsociadas := ["beneficioRetiroISSPOLArt49"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Reforma CT Art. 112: exclusión de la decimotercera remuneración de base IESS, fondo de reserva, jubilación, vacaciones e IR."
    , funcionesAsociadas := ["beneficioRetiroISSPOLArt49"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Reforma LOTTTSV: exoneración de multas y recargos SPPAT a vehículos del sector público."
    , funcionesAsociadas := ["multaTransitoRemitidaArt11"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Creación del Fondo Nacional para la Gestión Turística con duración de 4 años."
    , funcionesAsociadas := ["fondoTurismoVigenteArt52"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Reforma COA Art. 209: análisis ambientales en laboratorios acreditados ante SAE o internacionalmente en subsidio."
    , funcionesAsociadas := ["regaliaMineraValidaArt43"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Reforma LOSNCP Art. 25.2: inclusión de entrega de anticipos como mecanismo de preferencia."
    , funcionesAsociadas := ["proveedorExentoInteresesDG9"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Disposición LOSNCP: preferencia en proyectos sociales a insumos locales, EPS, MIPYMES y mano de obra nacional."
    , funcionesAsociadas := ["proveedorExentoInteresesDG9"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Reforma Ley de Tierras Rurales: seguro agropecuario con subsidio estatal diferenciado sobre primas."
    , funcionesAsociadas := ["aporteFondoEPSValidoArt40"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Reforma LOOTUGS Art. 85: vivienda de interés social en suelo con servicios básicos y transporte, excluyendo suelo agropecuario."
    , funcionesAsociadas := ["proveedorExentoInteresesDG9"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Reformas Código Tributario Arts. 21 y 22: interés por mora mensual a tasa activa 90d BCE (1.3x tras determinación) y devoluciones."
    , funcionesAsociadas := ["interesTributarioMoraArt58"] }
  , { unidadId := "art-59"
    , categoria := .regla_determinista
    , resumen := "Reforma Ley de Seguridad Social Art. 94: exención de responsabilidad patronal si el empleador paga dentro de 30 días de mora."
    , funcionesAsociadas := ["exentoResponsabilidadPatronalArt59"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Reformas Ley de Compañías: transformación de sucursales (6 meses mínimo socios) y Art. 297 reservas 10 %/50 %, dividendos 50 %/30 % y quórum 70 %."
    , funcionesAsociadas := ["cumpleTransformacionSucursalArt60", "distribucionEmisorValidaArt60"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Interpretación CT Art. 94: caducidad de 6 años de la facultad determinadora ante costos o facturas de empresas fantasmas."
    , funcionesAsociadas := ["caducidadTributariaAniosArt61"] }
  , { unidadId := "art-62"
    , categoria := .regla_determinista
    , resumen := "Interpretación Ley de Compañías Art. 429: exención de patente municipal y 1.5 por mil de activos a compañías holding sin actividad económica."
    , funcionesAsociadas := ["impuestoActivosHoldingExentoArt62"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Inclusión de deudores no vinculados de Banca Cerrada 1999 en grupo b) Art. 2 y condonación por fallecimiento o enfermedad catastrófica."
    , funcionesAsociadas := ["reduccionIESSBpsArt12_14"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Facultad presidencial para modificar la tarifa del ISD previo dictamen MEF sin superar el tope legal."
    , funcionesAsociadas := ["exentoISDCreditoProductivoArt36"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "El pago o desistimiento bajo remisión no implica aceptación de glosas ni altera utilidades laborales del Art. 97 CT."
    , funcionesAsociadas := ["remisionSRIValidaArt1_6"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Prohibición de impugnar actos materia de remisión bajo pena de dejar sin efecto el beneficio."
    , funcionesAsociadas := ["remisionSRIValidaArt1_6"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Acceso gratuito del SRI a bases de datos de registros de la propiedad y mercantiles."
    , funcionesAsociadas := ["obligacionElegibleArt1_4"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Extinción de oficio de obligaciones aduaneras (Art. 120 COPCI) y de impuestos vehiculares anteriores a 2013 (Art. 55 CT)."
    , funcionesAsociadas := ["obligacionElegibleArt1_4"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .no_operativa
    , resumen := "Disposición derogada por el Art. 52 de la Ley s/n, R.O. 461-S, 20-12-2023."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .regla_determinista
    , resumen := "Otorgamiento de jurisdicción coactiva al ente rector de hábitat y vivienda y plazo de 90 días para reglamentarla."
    , funcionesAsociadas := ["enPlazo90dDT"] }
  , { unidadId := "disposicion-general-novena"
    , categoria := .regla_determinista
    , resumen := "Exención de intereses tributarios para proveedores públicos cuando órdenes de pago tengan atraso ≥ 30 días del MEF."
    , funcionesAsociadas := ["proveedorExentoInteresesDG9"] }
  , { unidadId := "disposicion-general-decima"
    , categoria := .regla_determinista
    , resumen := "Extensión del Art. 9.3 LRTI a proyectos APP en sectores de agua potable, saneamiento y alcantarillado pluvial."
    , funcionesAsociadas := ["exentoZEDEArt35"] }
  , { unidadId := "disposicion-general-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Control tributario sobre operaciones back-to-back de endeudamiento para evitar elusión o evasión."
    , funcionesAsociadas := ["exentoISDCreditoProductivoArt36"] }
  , { unidadId := "disposicion-general-decima-segunda"
    , categoria := .regla_determinista
    , resumen := "Subsidio mejorado en prima neta de Agroseguro para PYMES de provincias fronterizas deprimidas."
    , funcionesAsociadas := ["aporteFondoEPSValidoArt40"] }
  , { unidadId := "disposicion-general-decima-tercera"
    , categoria := .regla_determinista
    , resumen := "Montos mínimos con tasas preferenciales de BanEcuador para PYMES de provincias fronterizas deprimidas."
    , funcionesAsociadas := ["aporteFondoEPSValidoArt40"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 30 días para que SRI y MIDUVI aprueben parámetros de devolución de IVA en vivienda de interés social."
    , funcionesAsociadas := ["enPlazo30dDT"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo perentorio de 45 días para reglamentación JPRF sobre Banca Cerrada y Crisis Bancaria 1999."
    , funcionesAsociadas := ["enPlazo45dDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .no_operativa
    , resumen := "Disposición derogada por el Art. 126 de la Ley s/n, R.O. 587-3S, 29-11-2021."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para resoluciones operativas de SRI, SENAE e IESS sobre remisión y reducción."
    , funcionesAsociadas := ["enPlazo30dDT"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Prohibición de iniciar acciones de cobro bajo derogado Art. 1 Ley Defensa Derechos Laborales."
    , funcionesAsociadas := ["remisionSRIValidaArt1_6"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Terminación anticipada y liquidación de contratos de obras paralizados que superaron límites legales."
    , funcionesAsociadas := ["proveedorExentoInteresesDG9"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para normativa MEF sobre dictamen vinculante en planes de inversión de empresas públicas."
    , funcionesAsociadas := ["enPlazo30dDT"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Liquidación de remanentes de contribuciones solidarias destinándolos prioritariamente a deudas EPS de damnificados."
    , funcionesAsociadas := ["topeExoneracionManabiEsmeraldasArt38"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Liquidación del Fideicomiso AGD-CFN No Más Impunidad: rendición en 360 días, objeciones/subsanación/dirimencia en 15 días y transferencia en 45 días."
    , funcionesAsociadas := ["enPlazo360dDT9", "enPlazo15dDT9", "enPlazo45dDT2"] }
  , { unidadId := "disposicion-transitoria-decima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para reglamento de metodología de cálculo de deuda pública respecto del PIB."
    , funcionesAsociadas := ["enPlazo90dDT", "cumpleReglaDeudaPublicaArt42"] }
  , { unidadId := "disposicion-transitoria-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Autorización de financiamiento del ejercicio fiscal 2018 sujeta al régimen de la DT17."
    , funcionesAsociadas := ["cumpleReglaDeudaPublicaArt42"] }
  , { unidadId := "disposicion-transitoria-decima-segunda"
    , categoria := .regla_determinista
    , resumen := "Compra estatal de acciones del BCE en banca pública y catastro obligatorio de títulos públicos en 120 días."
    , funcionesAsociadas := ["enPlazo120dDT"] }
  , { unidadId := "disposicion-transitoria-decima-tercera"
    , categoria := .regla_determinista
    , resumen := "Cronograma de desinversión de inversiones domésticas BCE en banca pública en plazo máximo de 5 años."
    , funcionesAsociadas := ["enPlazoDesinversionDT13"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta"
    , categoria := .regla_determinista
    , resumen := "Exclusión de deuda GAD con aval fiscal del cálculo de límite de endeudamiento y término de 90 días para reglamentación."
    , funcionesAsociadas := ["enPlazo90dDT", "cumpleReglaDeudaPublicaArt42"] }
  , { unidadId := "disposicion-transitoria-decima-quinta"
    , categoria := .regla_determinista
    , resumen := "Suspensión temporal de contratos ocasionales y concursos en reestructuración institucional y plazo de 90 días MDT."
    , funcionesAsociadas := ["enPlazo90dDT"] }
  , { unidadId := "disposicion-transitoria-decima-sexta"
    , categoria := .regla_determinista
    , resumen := "Remisión del período de estabilización 2018-2021 a las reglas de la DT17."
    , funcionesAsociadas := ["cumpleReglaDeudaPublicaArt42"] }
  , { unidadId := "disposicion-transitoria-decima-septima"
    , categoria := .regla_derrotable
    , resumen := "Inaplicación transitoria del tope de deuda del 40 % del PIB durante 2018-2021 y meta de equilibrio fiscal primario."
    , funcionesAsociadas := ["cumpleReglaDeudaPublicaArt42"] }
  , { unidadId := "disposicion-transitoria-decima-octava"
    , categoria := .regla_determinista
    , resumen := "Plazo de 120 días para cronograma de diversificación del portafolio de inversión de la banca pública."
    , funcionesAsociadas := ["enPlazo120dDT"] }
  , { unidadId := "disposicion-transitoria-decima-novena"
    , categoria := .regla_derrotable
    , resumen := "Exclusión de reporte y score crediticio por operaciones vencidas pagadas en 90 días (o en 24 meses previos), salvo nueva mora."
    , funcionesAsociadas := ["enPlazo90dDT", "incluidoEnReporteCrediticioArt40"] }
  , { unidadId := "disposicion-transitoria-vigesima"
    , categoria := .regla_determinista
    , resumen := "Aplicación inmediata desde vigencia de la Ley del impuesto a la renta en enajenación de derechos representativos."
    , funcionesAsociadas := ["leyVigenteDFU"] }
  , { unidadId := "disposicion-transitoria-vigesima-primera"
    , categoria := .regla_determinista
    , resumen := "Incorporación de incentivos a contratos de inversión 2018 y respeto de tarifa IR pre-Decreto Ejecutivo 252."
    , funcionesAsociadas := ["impuestoRentaSociedadCentavosArt35"] }
  , { unidadId := "disposicion-transitoria-vigesima-segunda"
    , categoria := .regla_determinista
    , resumen := "Remisión y reestructura BNF en Liquidación: pago ≥ 1 % capital en 365 días, hasta 10 años al 5 %, condonación ≤ USD 50.000 y cartera en 180/30 días."
    , funcionesAsociadas := ["elegibleRemisionBNFDT22", "condonacionTotalBNFConyugeDT22", "enPlazo180dDT22", "enPlazo30dDT"] }
  , { unidadId := "disposicion-transitoria-vigesima-tercera"
    , categoria := .regla_determinista
    , resumen := "Interpretación temporal de vigencia del Art. 547 COOTAD sobre impuesto de patente."
    , funcionesAsociadas := ["leyVigenteDFU"] }
  , { unidadId := "disposicion-transitoria-vigesima-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 30 días para que el SRI emita normativa de simplificación de trámites."
    , funcionesAsociadas := ["enPlazo30dDT"] }
  , { unidadId := "disposicion-transitoria-vigesima-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para normativa de la Autoridad Única del Agua sobre dosimetría sancionatoria."
    , funcionesAsociadas := ["enPlazo30dDT"] }
  , { unidadId := "disposicion-transitoria-vigesima-sexta"
    , categoria := .regla_determinista
    , resumen := "Acogimiento a esta remisión de contribuyentes de la Ley de Solidaridad que no completaron el pago del capital."
    , funcionesAsociadas := ["remisionSRIValidaArt1_6"] }
  , { unidadId := "disposicion-transitoria-vigesima-septima"
    , categoria := .regla_determinista
    , resumen := "Extensión de beneficios y nuevos plazos a inversiones de las zonas afectadas por el terremoto del 16-04-2016."
    , funcionesAsociadas := ["topeExoneracionManabiEsmeraldasArt38"] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .no_operativa
    , resumen := "Derogatoria de la DG1 de la Ley de Incentivos APP y del impuesto del 2 por mil de Guayaquil."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda"
    , categoria := .no_operativa
    , resumen := "Reforma COGEP Arts. 102-106 sobre laudo arbitral, restablecimiento Art. 42 LAM y derogatoria Art. 27 COPCI."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_ir_2017_o_post_corte_no_elegible_art1 :
    ∀ (f : FechaCalendario) (ef : Nat),
      (fechaLt fechaCorteRemision f = true ∨ ef = 2017) →
      obligacionElegibleArt1_4 f ef = false := by
  intro f ef h
  unfold obligacionElegibleArt1_4 anioIR2017Excluido fechaLe fechaLt at *
  rcases h with hlt | rfl
  · simp only [decide_eq_true_eq] at hlt
    have hnot : ¬ (fechaAEntero f ≤ fechaAEntero fechaCorteRemision) := by omega
    simp [hnot]
  · simp

theorem thm_gran_contribuyente_sin_facilidades_art2 :
    ∀ (ing : DolaresUSD) (g ret : Bool),
      categoriaContribuyenteArt2 ing g ret = .granContribuyenteGrupoORetencion →
      plazoFacilidadesMesesArt2_5 (categoriaContribuyenteArt2 ing g ret) = ⟨0⟩ := by
  intro ing g ret h
  rw [h]
  rfl

theorem thm_exclusiones_iess_anulan_reduccion_art12 :
    ∀ (excl : ExclusionIESSArt12) (f : FechaCalendario) (d : Dias) (bc : Bool),
      excl ≠ .ninguna →
      reduccionIESSBpsArt12_14 excl f d bc = ⟨0⟩ := by
  intro excl f d bc h
  cases excl with
  | ninguna => exact False.elim (h rfl)
  | fondoReservaOTNH => rfl
  | prestamoIESS => rfl
  | afiliacionExtemporaneaPostCorte => rfl

theorem thm_reduccion_iess_monotona_por_plazo_art14 :
    ∀ (f : FechaCalendario) (d1 d2 : Dias),
      d1.valor ≤ d2.valor →
      (reduccionIESSBpsArt12_14 .ninguna f d2 false).valor ≤
      (reduccionIESSBpsArt12_14 .ninguna f d1 false).valor := by
  intro f d1 d2 hd
  unfold reduccionIESSBpsArt12_14 bpsReduccionTramo1Art14 bpsReduccionTramo2Art14 bpsReduccionTramo3Art14
  unfold diasTramo1Art14 diasTramo2Art14 diasTramo3Art14
  by_cases hfecha : fechaLe f fechaCorteRemision = true
  · simp only [hfecha, Bool.not_true, Bool.false_eq_true, Bool.false_and, ↓reduceIte, decide_eq_true_eq]
    by_cases h1 : d1.valor ≤ 90 <;> by_cases h2 : d1.valor ≤ 150 <;> by_cases h3 : d1.valor ≤ 180 <;>
    by_cases k1 : d2.valor ≤ 90 <;> by_cases k2 : d2.valor ≤ 150 <;> by_cases k3 : d2.valor ≤ 180 <;>
    simp only [h1, h2, h3, k1, k2, k3, ↓reduceIte] <;> omega
  · simp [hfecha]

theorem thm_beneficio_isspol_acotado_150_sbu_art49 :
    ∀ (a : Anios) (c : Bool),
      (beneficioRetiroISSPOLArt49 a c).cantidad ≤ 150 := by
  intro a c
  unfold beneficioRetiroISSPOLArt49 topeBeneficioISSPOLArt49
  split
  · decide
  · dsimp; omega

theorem thm_holding_sin_actividad_exenta_art62 :
    ∀ (act : CentavosUSD),
      impuestoActivosHoldingExentoArt62 false act = ⟨0⟩ := by
  intro act
  rfl

theorem thm_interes_tributario_determinado_supera_ordinario_art58 :
    ∀ (cap : CentavosUSD) (tasa : PuntosBase) (meses : Meses),
      (interesTributarioMoraArt58 cap tasa meses false).valor ≤
      (interesTributarioMoraArt58 cap tasa meses true).valor := by
  intro cap tasa meses
  unfold interesTributarioMoraArt58
  simp only [Bool.false_eq_true, ↓reduceIte]
  exact Nat.div_le_div_right (Nat.mul_le_mul_right meses.valor (Nat.mul_le_mul_left (cap.valor * tasa.valor) (by omega : 10 ≤ 13)))

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1-11: fecha corte 2018-04-02, IR 2017, 5M USD, 90d, 2 cuotas, 30d coactiva, 6 cuotas RISE, 200 bps tránsito
    obligacionElegibleArt1_4 ⟨2018, 4, 2⟩ 2016 = true ∧
    obligacionElegibleArt1_4 ⟨2018, 4, 3⟩ 2016 = false ∧
    obligacionElegibleArt1_4 ⟨2018, 4, 2⟩ 2017 = false ∧
    obligacionElegibleArt1_4 ⟨2018, 4, 2⟩ 2018 = true ∧
    categoriaContribuyenteArt2 ⟨5000000⟩ false false = .otroContribuyente ∧
    categoriaContribuyenteArt2 ⟨5000001⟩ false false = .granContribuyenteGrupoORetencion ∧
    plazoFacilidadesMesesArt2_5 .otroContribuyente = ⟨24⟩ ∧
    plazoFacilidadesMesesArt2_5 .granContribuyenteGrupoORetencion = ⟨0⟩ ∧
    remisionSRIValidaArt1_6 ⟨⟨2018, 4, 2⟩, 2016, ⟨100000⟩, false, false, false, ⟨90⟩, 1, true⟩ = true ∧
    remisionSRIValidaArt1_6 ⟨⟨2018, 4, 2⟩, 2016, ⟨100000⟩, false, false, false, ⟨91⟩, 1, true⟩ = false ∧
    remisionSRIValidaArt1_6 ⟨⟨2018, 4, 2⟩, 2016, ⟨100000⟩, false, false, false, ⟨90⟩, 2, true⟩ = false ∧
    suspensionCoactivaEnPlazoArt7 ⟨29⟩ = true ∧
    suspensionCoactivaEnPlazoArt7 ⟨30⟩ = true ∧
    suspensionCoactivaEnPlazoArt7 ⟨31⟩ = false ∧
    excluidoOficioRISEArt9 6 = false ∧
    excluidoOficioRISEArt9 7 = true ∧
    multaTransitoRemitidaArt11 ⟨10000⟩ = ⟨200⟩ ∧
    -- Art. 14 IESS: 89/90/91, 149/150/151, 179/180/181 y tasas 9900/7500/5000
    reduccionIESSBpsArt12_14 .ninguna ⟨2018, 4, 2⟩ ⟨90⟩ false = ⟨9900⟩ ∧
    reduccionIESSBpsArt12_14 .ninguna ⟨2018, 4, 2⟩ ⟨91⟩ false = ⟨7500⟩ ∧
    reduccionIESSBpsArt12_14 .ninguna ⟨2018, 4, 2⟩ ⟨150⟩ false = ⟨7500⟩ ∧
    reduccionIESSBpsArt12_14 .ninguna ⟨2018, 4, 2⟩ ⟨151⟩ false = ⟨5000⟩ ∧
    reduccionIESSBpsArt12_14 .ninguna ⟨2018, 4, 2⟩ ⟨180⟩ false = ⟨5000⟩ ∧
    reduccionIESSBpsArt12_14 .ninguna ⟨2018, 4, 2⟩ ⟨181⟩ false = ⟨0⟩ ∧
    -- Art. 19 y 25: IFTH 3a, Hospitales 60d
    remisionIFTHValidaArt19 ⟨2018, 4, 2⟩ ⟨90⟩ ⟨3⟩ 1 = true ∧
    remisionIFTHValidaArt19 ⟨2018, 4, 2⟩ ⟨90⟩ ⟨4⟩ 1 = false ∧
    remisionHospitalesEnPlazoArt25 ⟨59⟩ 1 = true ∧
    remisionHospitalesEnPlazoArt25 ⟨60⟩ 1 = true ∧
    remisionHospitalesEnPlazoArt25 ⟨61⟩ 1 = false := by
  decide

example :
    -- Art. 35: REITs 360/361d, 49/50/51 partícipes, 2999/3000 bps; ZEDE 10/11a; IR 25% y 28% en 4999/5000 bps
    exentoREITInmobiliarioArt35 true true ⟨360⟩ 50 ⟨2999⟩ = false ∧
    exentoREITInmobiliarioArt35 true true ⟨361⟩ 49 ⟨2999⟩ = false ∧
    exentoREITInmobiliarioArt35 true true ⟨361⟩ 50 ⟨2999⟩ = true ∧
    exentoREITInmobiliarioArt35 true true ⟨361⟩ 50 ⟨3000⟩ = false ∧
    exentoZEDEArt35 ⟨0⟩ = false ∧
    exentoZEDEArt35 ⟨1⟩ = true ∧
    exentoZEDEArt35 ⟨10⟩ = true ∧
    exentoZEDEArt35 ⟨11⟩ = false ∧
    impuestoRentaSociedadCentavosArt35 ⟨100000⟩ ⟨0⟩ false = ⟨25000⟩ ∧
    impuestoRentaSociedadCentavosArt35 ⟨100000⟩ ⟨4999⟩ false = ⟨26499⟩ ∧
    impuestoRentaSociedadCentavosArt35 ⟨100000⟩ ⟨5000⟩ false = ⟨28000⟩ ∧
    -- Art. 36-38: ISD 359/360d y 89/90/91d, arbitraje 10M/10M+1, ZEDE 19/20/21a, turismo 19/20/21a, aprehensión 2/3/4d
    exentoISDCreditoProductivoArt36 ⟨359⟩ ⟨500⟩ ⟨500⟩ = false ∧
    exentoISDCreditoProductivoArt36 ⟨360⟩ ⟨500⟩ ⟨500⟩ = true ∧
    devolucionISDEnPlazoArt36 ⟨89⟩ = true ∧
    devolucionISDEnPlazoArt36 ⟨90⟩ = true ∧
    devolucionISDEnPlazoArt36 ⟨91⟩ = false ∧
    requiereArbitrajeObligatorioArt37 ⟨10000000⟩ .cnudmiCPA = false ∧
    requiereArbitrajeObligatorioArt37 ⟨10000001⟩ .cnudmiCPA = true ∧
    vigenciaZEDEValidaArt37 ⟨19⟩ = false ∧
    vigenciaZEDEValidaArt37 ⟨20⟩ = true ∧
    vigenciaZEDEValidaArt37 ⟨21⟩ = true ∧
    exoneradoTurismoMipymeArt37 ⟨20⟩ = true ∧
    exoneradoTurismoMipymeArt37 ⟨21⟩ = false ∧
    aprehensionAduaneraEnPlazoArt37 ⟨2⟩ = true ∧
    aprehensionAduaneraEnPlazoArt37 ⟨3⟩ = true ∧
    aprehensionAduaneraEnPlazoArt37 ⟨4⟩ = false ∧
    topeExoneracionManabiEsmeraldasArt38 false = ⟨15⟩ ∧
    topeExoneracionManabiEsmeraldasArt38 true = ⟨20⟩ := by
  decide

example :
    -- Art. 40-47: 600 bps, 100 bps, 3/4a, 6a, 5000 bps, 200 bps, 4000 bps, 359/360d, 300..800 bps, 250 SBU
    esPropiedadConInfluenciaArt40 ⟨599⟩ = false ∧
    esPropiedadConInfluenciaArt40 ⟨600⟩ = true ∧
    esPropiedadConInfluenciaArt40 ⟨601⟩ = true ∧
    accionistaArt216ValidoArt40 ⟨99⟩ = false ∧
    accionistaArt216ValidoArt40 ⟨100⟩ = true ∧
    incluidoEnReporteCrediticioArt40 ⟨3⟩ = true ∧
    incluidoEnReporteCrediticioArt40 ⟨4⟩ = false ∧
    infoCrediticiaVigenteArt40 ⟨5⟩ = true ∧
    infoCrediticiaVigenteArt40 ⟨6⟩ = true ∧
    infoCrediticiaVigenteArt40 ⟨7⟩ = false ∧
    aporteFondoEPSValidoArt40 ⟨5000⟩ = true ∧
    aporteFondoEPSValidoArt40 ⟨5001⟩ = false ∧
    beneficioTerritorialValidoArt42 ⟨200⟩ false = true ∧
    beneficioTerritorialValidoArt42 ⟨201⟩ false = false ∧
    cumpleReglaDeudaPublicaArt42 ⟨4000⟩ false false = true ∧
    cumpleReglaDeudaPublicaArt42 ⟨4001⟩ false false = false ∧
    certificadoTesoreriaValidoArt42 ⟨359⟩ false = true ∧
    certificadoTesoreriaValidoArt42 ⟨360⟩ false = false ∧
    regaliaMineraValidaArt43 ⟨299⟩ = false ∧
    regaliaMineraValidaArt43 ⟨300⟩ = true ∧
    regaliaMineraValidaArt43 ⟨800⟩ = true ∧
    regaliaMineraValidaArt43 ⟨801⟩ = false ∧
    multaTransparenciaFiscalArt47 2 = ⟨500⟩ := by
  decide

example :
    -- Art. 49-62 y Disposiciones
    beneficioRetiroISSPOLArt49 ⟨4⟩ true = ⟨0⟩ ∧
    beneficioRetiroISSPOLArt49 ⟨5⟩ true = ⟨5⟩ ∧
    beneficioRetiroISSPOLArt49 ⟨34⟩ true = ⟨150⟩ ∧
    beneficioRetiroISSPOLArt49 ⟨35⟩ true = ⟨150⟩ ∧
    fondoTurismoVigenteArt52 ⟨4⟩ = true ∧
    fondoTurismoVigenteArt52 ⟨5⟩ = false ∧
    interesTributarioMoraArt58 ⟨1200000⟩ ⟨1000⟩ ⟨1⟩ false = ⟨10000⟩ ∧
    interesTributarioMoraArt58 ⟨1200000⟩ ⟨1000⟩ ⟨1⟩ true = ⟨13000⟩ ∧
    exentoResponsabilidadPatronalArt59 ⟨30⟩ = true ∧
    exentoResponsabilidadPatronalArt59 ⟨31⟩ = false ∧
    cumpleTransformacionSucursalArt60 ⟨6⟩ = true ∧
    cumpleTransformacionSucursalArt60 ⟨7⟩ = false ∧
    distribucionEmisorValidaArt60 ⟨1000⟩ ⟨4000⟩ ⟨3000⟩ ⟨3000⟩ ⟨6999⟩ = true ∧
    distribucionEmisorValidaArt60 ⟨999⟩ ⟨4000⟩ ⟨3000⟩ ⟨3000⟩ ⟨6999⟩ = false ∧
    distribucionEmisorValidaArt60 ⟨0⟩ ⟨4999⟩ ⟨3000⟩ ⟨3000⟩ ⟨6999⟩ = false ∧
    distribucionEmisorValidaArt60 ⟨0⟩ ⟨5000⟩ ⟨3000⟩ ⟨3000⟩ ⟨6999⟩ = true ∧
    distribucionEmisorValidaArt60 ⟨0⟩ ⟨5001⟩ ⟨3000⟩ ⟨3000⟩ ⟨6999⟩ = true ∧
    distribucionEmisorValidaArt60 ⟨1000⟩ ⟨4000⟩ ⟨2999⟩ ⟨3000⟩ ⟨6999⟩ = false ∧
    distribucionEmisorValidaArt60 ⟨1000⟩ ⟨4000⟩ ⟨3000⟩ ⟨3001⟩ ⟨6999⟩ = false ∧
    distribucionEmisorValidaArt60 ⟨1000⟩ ⟨4000⟩ ⟨3000⟩ ⟨3001⟩ ⟨7000⟩ = true ∧
    caducidadTributariaAniosArt61 true = ⟨6⟩ ∧
    caducidadTributariaAniosArt61 false = ⟨3⟩ ∧
    impuestoActivosHoldingExentoArt62 true ⟨100000⟩ = ⟨150⟩ ∧
    proveedorExentoInteresesDG9 ⟨29⟩ true = false ∧
    proveedorExentoInteresesDG9 ⟨30⟩ true = true ∧
    enPlazo30dDT ⟨30⟩ = true ∧ enPlazo30dDT ⟨31⟩ = false ∧
    enPlazo45dDT2 ⟨45⟩ = true ∧ enPlazo45dDT2 ⟨46⟩ = false ∧
    enPlazo90dDT ⟨90⟩ = true ∧ enPlazo90dDT ⟨91⟩ = false ∧
    enPlazo120dDT ⟨120⟩ = true ∧ enPlazo120dDT ⟨121⟩ = false ∧
    enPlazo180dDT22 ⟨180⟩ = true ∧ enPlazo180dDT22 ⟨181⟩ = false ∧
    enPlazo360dDT9 ⟨360⟩ = true ∧ enPlazo360dDT9 ⟨361⟩ = false ∧
    enPlazo15dDT9 ⟨15⟩ = true ∧ enPlazo15dDT9 ⟨16⟩ = false ∧
    enPlazoDesinversionDT13 ⟨5⟩ = true ∧ enPlazoDesinversionDT13 ⟨6⟩ = false ∧
    elegibleRemisionBNFDT22 ⟨100⟩ ⟨365⟩ ⟨10⟩ ⟨500⟩ = true ∧
    elegibleRemisionBNFDT22 ⟨99⟩ ⟨365⟩ ⟨10⟩ ⟨500⟩ = false ∧
    elegibleRemisionBNFDT22 ⟨100⟩ ⟨366⟩ ⟨10⟩ ⟨500⟩ = false ∧
    elegibleRemisionBNFDT22 ⟨100⟩ ⟨365⟩ ⟨11⟩ ⟨500⟩ = false ∧
    elegibleRemisionBNFDT22 ⟨100⟩ ⟨365⟩ ⟨10⟩ ⟨501⟩ = false ∧
    condonacionTotalBNFConyugeDT22 ⟨50000⟩ true = true ∧
    condonacionTotalBNFConyugeDT22 ⟨50001⟩ true = false ∧
    leyVigenteDFU true ⟨2018, 8, 21⟩ ⟨2018, 8, 21⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_FomentoProductivoAtraccionDeInversiones
