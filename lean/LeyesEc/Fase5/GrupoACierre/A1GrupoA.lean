-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.GrupoACierre.Base5C
import LeyesEc.Corpus.C13
import LeyesEc.Corpus.C16
import LeyesEc.Corpus.C17
import LeyesEc.Corpus.C19
import LeyesEc.Corpus.C20
import LeyesEc.Corpus.C21

/-!
# LeyesEc.Fase5.GrupoACierre.A1GrupoA — 12 leyes sustantivas restantes de A1 + certificación `GA01`

Cierra el 100 % del Grupo A en el Área A1 (`10` en Fase 4D + `12` en Fase 5C = `22/22`) y
certifica en kernel el defecto `GA01` (`ley-de-reforma-tributaria` `art-62` → `art-64` inexistente;
referente material propuesto `art-61`).
-/

namespace LeyesEc.Fase5.GrupoACierre

open LeyesEc

/-- Anclas `.vigente` verificadas en kernel para `ley-de-reforma-tributaria`. -/
def anclas5C_a1_01 : List (String × Nat) := [("art-6", 5), ("art-7", 6), ("art-9", 8), ("art-61", 17), ("art-62", 18)]
/-- Anclas `.vigente` verificadas en kernel para `ley-de-regulacion-del-costo-maximo-efectivo-del-credito`. -/
def anclas5C_a1_02 : List (String × Nat) := [("art-5", 4), ("art-12", 11), ("disposicion-transitoria-segunda", 21), ("disposicion-transitoria-tercera", 22)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud`. -/
def anclas5C_a1_03 : List (String × Nat) := [("art-4", 3), ("art-7", 6), ("art-12", 11), ("art-18", 17), ("disposicion-transitoria-segunda", 53)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2`. -/
def anclas5C_a1_04 : List (String × Nat) := [("art-3", 2), ("art-4", 3), ("art-5", 4), ("art-6", 5), ("art-7", 6), ("art-16", 15)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador`. -/
def anclas5C_a1_05 : List (String × Nat) := [("art-3", 2), ("disposicion-transitoria-segunda", 9), ("disposicion-transitoria-octava", 15), ("disposicion-transitoria-decima-quinta", 22), ("disposicion-transitoria-vigesima-tercera", 30)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999`. -/
def anclas5C_a1_06 : List (String × Nat) := [("art-9", 10), ("art-13", 14), ("art-14", 15), ("disposicion-general-quinta", 39)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-para-el-equilibrio-de-las-finanzas-publicas`. -/
def anclas5C_a1_07 : List (String × Nat) := [("disposicion-transitoria-segunda", 10), ("disposicion-transitoria-quinta", 13), ("disposicion-transitoria-sexta", 14), ("disposicion-transitoria-duodecima", 20)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-para-el-fomento-productivo-atraccion-de-inversiones`. -/
def anclas5C_a1_08 : List (String × Nat) := [("art-2", 1), ("art-5", 4), ("art-14", 13), ("disposicion-general-novena", 70)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento`. -/
def anclas5C_a1_09 : List (String × Nat) := [("disposicion-general-decima", 26), ("disposicion-transitoria-octava", 36), ("disposicion-transitoria-novena", 37), ("disposicion-transitoria-decima-cuarta", 42)]
/-- Anclas `.vigente` verificadas en kernel para `ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p`. -/
def anclas5C_a1_10 : List (String × Nat) := [("art-3", 2), ("art-5", 4), ("art-6", 5), ("art-7", 6), ("art-11", 10), ("art-15", 14), ("art-16", 15)]
/-- Anclas `.vigente` verificadas en kernel para `ley-para-la-reforma-de-las-finanzas-publicas`. -/
def anclas5C_a1_11 : List (String × Nat) := [("art-41", 40), ("art-46", 45), ("art-48", 47), ("disposicion-general-quinta", 64), ("disposicion-transitoria-sexta", 72)]
/-- Anclas `.vigente` verificadas en kernel para `ley-para-la-transformacion-economica-del-ecuador-ley-trole-i`. -/
def anclas5C_a1_12 : List (String × Nat) := [("disposicion-general-sexta", 108), ("disposicion-general-decima-tercera", 115), ("disposicion-general-decima-quinta", 117), ("disposicion-transitoria-decima-quinta", 134)]
/-- Total derivado de anclas `.vigente` verificadas en `a1`. -/
def totalAnclas5C_a1 : Nat := anclas5C_a1_01.length + anclas5C_a1_02.length + anclas5C_a1_03.length + anclas5C_a1_04.length + anclas5C_a1_05.length + anclas5C_a1_06.length + anclas5C_a1_07.length + anclas5C_a1_08.length + anclas5C_a1_09.length + anclas5C_a1_10.length + anclas5C_a1_11.length + anclas5C_a1_12.length
/-- Slugs de las leyes sustantivas del Grupo A cerradas en `a1`. -/
def slugs5C_a1 : List String := ["ley-de-reforma-tributaria", "ley-de-regulacion-del-costo-maximo-efectivo-del-credito", "ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud", "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador", "ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999", "ley-organica-para-el-equilibrio-de-las-finanzas-publicas", "ley-organica-para-el-fomento-productivo-atraccion-de-inversiones", "ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento", "ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p", "ley-para-la-reforma-de-las-finanzas-publicas", "ley-para-la-transformacion-economica-del-ecuador-ley-trole-i"]

/-- Categoría jurídica diferenciada de beneficio vehicular (Reforma Tributaria arts. 6, 7 y 9).
    Separa exención total, porcentaje sobre impuesto causado y rebaja sobre fracción básica de base imponible. -/
inductive BeneficioVehicularLRT where
  | exentoTotal (literalArt6 : String)
  | rebajaImpuestoCausado (pct : Q5C)
  | rebajaBaseFraccionBasica (pctFraccionBasica : Q5C)
  | sinBeneficio
  deriving DecidableEq, Repr

/-- Supuestos expresos de exención del art. 6 (lits. a–e) y rebajas de los arts. 7 y 9 de la Ley de Reforma Tributaria. -/
inductive SupuestoVehicularLRT where
  | sectorPublicoNoEmpresaPublica
  | turismoOTransitoHasta3Meses (mesesPermanencia : Nat)
  | servicioPublicoChoferOOperadora (vehiculoUnicoOTitularOperadora : Bool)
  | cruzRojaSolcaOJbg
  | electricoUsoParticularCeroEmisionesNoMoto
  | servicioPublicoNoExentoArt7a
  | carga1ToneladaUsoExclusivoProductivo (toneladas : Nat) (usoExclusivoProductivo : Bool)
  | adultoMayorUnicoVehiculo (aplicaAjusteDepreciacionAnual : Bool)
  | discapacidadUsoTraslado
  | generalSinBeneficio
  deriving DecidableEq, Repr

/-- Reforma Tributaria arts. 6, 7 y 9: separa exención total (art. 6 a–e), rebaja del `80 %` del
    impuesto causado (art. 7 a–b) y rebaja especial de `70 %` de fracción básica sobre base imponible
    para adulto mayor (art. 9, con abstención `.indeterminadoL4` si aplica tabla de depreciación/valor
    residual o régimen de discapacidad). -/
def reformaTributariaVehiculoExencionYRebaja (sup : SupuestoVehicularLRT) : Eval5C BeneficioVehicularLRT :=
  match sup with
  | .sectorPublicoNoEmpresaPublica => .determinado (.exentoTotal "art-6-a")
  | .turismoOTransitoHasta3Meses meses =>
      if meses ≤ 3 then .determinado (.exentoTotal "art-6-b") else .determinado .sinBeneficio
  | .servicioPublicoChoferOOperadora ok =>
      if ok then .determinado (.exentoTotal "art-6-c") else .determinado .sinBeneficio
  | .cruzRojaSolcaOJbg => .determinado (.exentoTotal "art-6-d")
  | .electricoUsoParticularCeroEmisionesNoMoto => .determinado (.exentoTotal "art-6-e")
  | .servicioPublicoNoExentoArt7a => .determinado (.rebajaImpuestoCausado { num := 80, den := 100 })
  | .carga1ToneladaUsoExclusivoProductivo ton excl =>
      if ton ≥ 1 && excl then .determinado (.rebajaImpuestoCausado { num := 80, den := 100 })
      else .determinado .sinBeneficio
  | .adultoMayorUnicoVehiculo aplicaDepr =>
      if aplicaDepr then
        .indeterminadoL4 "Art. 9 inc. 1 reduce anualmente la rebaja del 70 % FB según tabla de depreciación hasta valor residual"
      else .determinado (.rebajaBaseFraccionBasica { num := 70, den := 100 })
  | .discapacidadUsoTraslado =>
      .indeterminadoL4 "Art. 9 inc. 2 sujeta la rebaja de 1 FB por discapacidad a depreciación legal y procedimiento reglamentario"
  | .generalSinBeneficio => .determinado .sinBeneficio

/-- Resultado tipado de la compensación presupuestaria del art. 62 (separa límite superior «hasta por el 110 %»,
    exclusión del inciso 1 y régimen municipal especial del inciso 2). -/
inductive ResultadoCompensacionArt62 where
  | topePresupuestarioHasta (techo : Q5C)
  | excluidoIncisoPrimero
  | regimenMunicipalIncisoSegundo (base2001 : Nat)
  deriving DecidableEq, Repr

/-- Detector objetivo `GA01`: identifica la remisión literal del art. 62 al inexistente art. 64. -/
def reformaTributariaEsRemisionRotaArt62 (artCitado : Nat) : Bool :=
  artCitado == 64

/-- Reforma Tributaria arts. 61 y 62 (`GA01`): si se evalúa la remisión literal al inexistente art. 64
    devuelve `.entradaInvalida`; sobre el referente material propuesto `art. 61` devuelve el límite
    superior presupuestario (`hasta por el 110 %`), la exclusión expresa de los numerales `4, 6, 7, 8, 9, 10`,
    el régimen municipal especial del inciso 2 para el numeral `2`, y abstención `.indeterminadoL4` si el
    numeral `11` carece de acreditación de naturaleza tributaria compensable. -/
def reformaTributariaTopeCompensacionArt62
    (artEvaluado numeralImpuesto valor2001 : Nat) (naturalezaTributariaConfirmada : Bool) :
    Eval5C ResultadoCompensacionArt62 :=
  if reformaTributariaEsRemisionRotaArt62 artEvaluado || artEvaluado != 61 then
    .entradaInvalida "Remisión rota GA01: el art. 62 cita el inexistente art. 64; referente material propuesto art. 61"
  else if numeralImpuesto == 0 || numeralImpuesto > 12 then
    .entradaInvalida "El art. 61 solo contiene numerales del 1 al 12"
  else if numeralImpuesto == 2 then
    .determinado (.regimenMunicipalIncisoSegundo valor2001)
  else if [4, 6, 7, 8, 9, 10].contains numeralImpuesto then
    .determinado .excluidoIncisoPrimero
  else if numeralImpuesto == 11 && !naturalezaTributariaConfirmada then
    .indeterminadoL4 "Numeral 11 (art. 245 Código de la Salud) exige acreditar naturaleza tributaria compensable"
  else
    .determinado (.topePresupuestarioHasta { num := valor2001 * 110, den := 100 })

/-- Costo Máximo Efectivo del Crédito art. 5 y DT 2.ª/3.ª: reposición en ≤ 8 días y normativa/CFN en ≤ 30 días. -/
def costoMaximoCreditoReposicionYPlazos (diasReposicion diasNormativa : Nat) : Eval5C Bool :=
  .determinado (diasReposicion ≤ 8 && diasNormativa ≤ 30)

/-- Costo Máximo Efectivo del Crédito art. 12: la tasa efectiva pactada no puede exceder la tasa máxima BCE
    correspondiente al segmento vigente a la fecha del reajuste (abstención `.indeterminadoL4` si falta publicación o segmento/fecha). -/
def costoMaximoCreditoTasaValida
    (tasaPactadaPb tasaMaxBcePb : Nat) (tasaBcePublicada segmentoYFechaReajusteVerificados : Bool) : Eval5C Bool :=
  if !tasaBcePublicada || !segmentoYFechaReajusteVerificados then
    .indeterminadoL4 "Art. 12 remite a la tasa efectiva máxima por segmento publicada por el BCE vigente a la fecha del reajuste"
  else .determinado (tasaPactadaPb ≤ tasaMaxBcePb)

/-- Incentivos a la Producción art. 4 (Art. 4.1 LRTI): residencia fiscal de persona natural cubriendo
    los cuatro literales independientes (a: ≥ 183 d en mismo ejercicio con ausencias esporádicas;
    b: ≥ 183 d en 12 meses dentro de dos ejercicios con excepción de residencia fiscal exterior salvo paraíso fiscal < 4 años;
    c: núcleo principal de actividades/intereses económicos; d: vínculos familiares más estrechos en Ecuador). -/
def incentivosResidenciaFiscalArt4
    (diasMismoEjercicio diasEn12MesesDosEjercicios : Nat)
    (acreditaResidenciaExterior ultimoParaisoFiscalMenos4Anios nucleoEconomicoEcuador vinculosFamiliaresEcuador : Bool) :
    Eval5C Bool :=
  if diasMismoEjercicio > 366 || diasEn12MesesDosEjercicios > 366 then
    .entradaInvalida "Los días computados no pueden exceder 366 en un período anual"
  else
    let litA := diasMismoEjercicio ≥ 183
    let litB := diasEn12MesesDosEjercicios ≥ 183 && (!acreditaResidenciaExterior || ultimoParaisoFiscalMenos4Anios)
    .determinado (litA || litB || nucleoEconomicoEcuador || vinculosFamiliaresEcuador)

/-- Incentivos a la Producción art. 7 (Art. 9.2 LRTI): exoneración IR industrias básicas = 10 años (+2 en cantones fronterizos = 12). -/
def incentivosExoneracionIndustriaBasicaAnios (enCantonFronterizo : Bool) : Eval5C Nat :=
  .determinado (if enCantonFronterizo then 12 else 10)

/-- Incentivos a la Producción art. 18 (texto reformatorio histórico 2014 del Art. 37 LRTI): tarifa IR sociedades
    `22 %` general y `25 %` si participación en paraíso fiscal ≥ 50 % o incumple informar.
    Nota lex posterior: el texto consolidado posterior en LRTI art. 37 fija tarifa general `25 %`. -/
def incentivosTarifaSociedadesHistorica2014Art18 (pctParaisoFiscal : Nat) (incumpleInformar : Bool) : Eval5C Q5C :=
  if pctParaisoFiscal > 100 then .entradaInvalida "El porcentaje de participación no puede exceder 100 %"
  else if incumpleInformar || pctParaisoFiscal ≥ 50 then .determinado { num := 25, den := 100 }
  else if pctParaisoFiscal > 0 then .indeterminadoL4 "Art. 18 (texto 2014) aplica 25 % proporcionalmente según reglamento cuando participación < 50 %"
  else .determinado { num := 22, den := 100 }

/-- Solidaridad Terremoto art. 3: número de meses de contribución de 1 día según tabla de 8 tramos de remuneración USD,
    incorporando la exoneración territorial expresa de Manabí y Esmeraldas. -/
def solidaridadMesesRemuneracionArt3 (remuneracionUsd : Nat) (exoneradoTerritorialManabiEsmeraldas : Bool) : Eval5C Nat :=
  if exoneradoTerritorialManabiEsmeraldas then .determinado 0
  else if remuneracionUsd < 1000 then .determinado 0
  else if remuneracionUsd < 2000 then .determinado 1
  else if remuneracionUsd < 3000 then .determinado 2
  else if remuneracionUsd < 4000 then .determinado 3
  else if remuneracionUsd < 5000 then .determinado 4
  else if remuneracionUsd < 7500 then .determinado 5
  else if remuneracionUsd < 12000 then .determinado 6
  else if remuneracionUsd < 20000 then .determinado 7
  else .determinado 8

/-- Solidaridad Terremoto art. 7: multa exacta del `3 %` mensual por cada mes de retraso sobre valores no pagados. -/
def solidaridadMultaMoraMensualQ (valorNoPagado mesesRetraso : Nat) : Eval5C Q5C :=
  .determinado { num := valorNoPagado * 3 * mesesRetraso, den := 100 }

/-- Solidaridad Terremoto art. 16: contratación prioritaria de al menos `75 %` de mano de obra no calificada de zonas afectadas
    (si no consta verificación de regulación laboral secundaria → `.indeterminadoL4`). -/
def solidaridadCuotaManoObra75 (locales totalNoCalificada : Nat) (regulacionLaboralVerificada : Bool) : Eval5C Bool :=
  if totalNoCalificada == 0 then .entradaInvalida "El total de mano de obra no calificada debe ser positivo"
  else if locales > totalNoCalificada then .entradaInvalida "El personal local no puede exceder el total"
  else if !regulacionLaboralVerificada then
    .indeterminadoL4 "Art. 16 sujeta la cuota de mano de obra local a la regulación laboral aplicable"
  else .determinado (locales * 100 ≥ totalNoCalificada * 75)

/-- Alivio Financiero art. 3: elegibilidad del seguro de desempleo temporal excepcional exigiendo causa ajena a la voluntad,
    aviso de salida en ventana nov-2024 a feb-2025, ≥ 24 aportes acumulados no simultáneos, ≥ 6 continuos e inmediatamente
    anteriores, desempleo ≥ 10 días, coherencia cronológica (`diaSolicitud ≤ diasDesempleado`) y solicitud en `[10, 100]` días. -/
def alivioSeguroDesempleoElegible
    (aportesAcumNoSimultaneos aportesContinuosInmediatos diasDesempleado diaSolicitud : Nat)
    (causaAjenaVoluntad avisoEnVentanaNov24Feb25 esJubilado avisoSalidaVerificado : Bool) : Eval5C Bool :=
  if aportesContinuosInmediatos > aportesAcumNoSimultaneos then
    .entradaInvalida "Aportes continuos inmediatos no pueden superar los aportes acumulados"
  else if diaSolicitud > diasDesempleado then
    .entradaInvalida "El día de solicitud no puede exceder los días efectivos en situación de desempleo"
  else .determinado (
    causaAjenaVoluntad &&
    avisoEnVentanaNov24Feb25 &&
    aportesAcumNoSimultaneos ≥ 24 &&
    aportesContinuosInmediatos ≥ 6 &&
    diasDesempleado ≥ 10 &&
    diaSolicitud ≥ 10 &&
    diaSolicitud ≤ 100 &&
    !esJubilado &&
    avisoSalidaVerificado
  )

/-- Alivio Financiero DT 2.ª, 15.ª y 23.ª: plan excepcional SRI hasta 12 meses en cuotas iguales, solicitado en ≤ 60 días
    calendario, exclusivamente para impuestos retenidos o percibidos en mora al 31 de octubre de 2024. -/
def alivioPlanPagosSriValido
    (mesesPlan diasDesdeVigencia : Nat)
    (esImpuestoRetenidoOPercibido enMoraAl31Oct2024 cuotasIguales incumplioCuota : Bool) : Eval5C Bool :=
  .determinado (
    esImpuestoRetenidoOPercibido &&
    enMoraAl31Oct2024 &&
    cuotasIguales &&
    mesesPlan ≥ 1 &&
    mesesPlan ≤ 12 &&
    diasDesdeVigencia ≤ 60 &&
    !incumplioCuota
  )

/-- Cierre Crisis Bancaria 1999 arts. 9 y 13: pago en efectivo hasta tope agregado de USD 75.000 por acreedor
    y por una sola vez, exigiendo identificación del beneficiario, reclamo en ≤ 180 días y plazo global ≤ 365 días. -/
def crisisBancariaPagoAcreenciaTope75k
    (montoUsd montoPrevioAcreedorUsd diasDesdeConvocatoria diasProcesoGlobal : Nat)
    (esVinculado beneficiarioIdentificado : Bool) : Eval5C Nat :=
  if esVinculado || !beneficiarioIdentificado || diasDesdeConvocatoria > 180 || diasProcesoGlobal > 365 then
    .determinado 0
  else if montoPrevioAcreedorUsd ≥ 75000 then
    .determinado 0
  else
    .determinado (min montoUsd (75000 - montoPrevioAcreedorUsd))

/-- Sanción tipada a administradoras de fondos y fideicomisos (Crisis Bancaria 1999 DG 5.ª). -/
inductive SancionFiduciariaCrisis where
  | multaSbu (sbu : Nat)
  | suspensionAutorizacionHastaCumplir
  deriving DecidableEq, Repr

/-- Cierre Crisis Bancaria 1999 DG 5.ª: 20 SBU primera infracción; reiteración impone suspensión de autorización hasta cumplir. -/
def crisisBancariaSancionFiduciaria (reiteracion : Bool) : Eval5C SancionFiduciariaCrisis :=
  if reiteracion then .determinado .suspensionAutorizacionHastaCumplir
  else .determinado (.multaSbu 20)

/-- Equilibrio Finanzas Públicas DT 5.ª: remisión de intereses CGE (`100 %` en 1..60 d hábiles; `50 %` en 61..90 d; `0 %` fuera),
    condicionada al pago íntegro del capital y a realizarse antes del cierre del remate en coactiva. -/
def equilibrioRemisionInteresesCgePct
    (diasHabiles : Nat) (pagoTotalCapital antesDeCierreRemate : Bool) : Eval5C Q5C :=
  if diasHabiles == 0 then .entradaInvalida "El día hábil de pago debe ser al menos 1"
  else if !pagoTotalCapital || !antesDeCierreRemate then .determinado { num := 0, den := 100 }
  else if diasHabiles ≤ 60 then .determinado { num := 100, den := 100 }
  else if diasHabiles ≤ 90 then .determinado { num := 50, den := 100 }
  else .determinado { num := 0, den := 100 }

/-- Equilibrio Finanzas Públicas DT 12.ª: rebaja 5 pp ICE únicamente para vehículos terminados o CKD que al 25-abr-2016
    estaban físicamente en el país, comercializados hasta 31-dic-2016 sin causación previa de ICE, PVP ≤ USD 30.000
    y traslado ≥ 140 % del beneficio. -/
def equilibrioRebajaIceVehiculo30k
    (precioPvpUsd trasladoBeneficioPct : Nat)
    (fisicamenteEnPais25Abr2016 comercializadoHasta31Dic2016 terminadoOCkd sinCausacionPreviaIce : Bool) : Eval5C Bool :=
  .determinado (
    fisicamenteEnPais25Abr2016 &&
    comercializadoHasta31Dic2016 &&
    terminadoOCkd &&
    sinCausacionPreviaIce &&
    precioPvpUsd ≤ 30000 &&
    trasladoBeneficioPct ≥ 140
  )

/-- Fomento Productivo art. 14: reducción de intereses, multas y recargos IESS (`99 %` en 1..90 d, `75 %` en 91..150 d,
    `50 %` en 151..180 d) e incorporación expresa del régimen especial lit. d (`99 %` Deudores No Vinculados Banca Cerrada 1999). -/
def fomentoReduccionIessPct (diasDesdePublicacion : Nat) (esDeudorNoVinculadoBancaCerrada1999 : Bool) : Eval5C Q5C :=
  if diasDesdePublicacion == 0 then .entradaInvalida "El día de pago debe ser positivo"
  else if esDeudorNoVinculadoBancaCerrada1999 then .determinado { num := 99, den := 100 }
  else if diasDesdePublicacion ≤ 90 then .determinado { num := 99, den := 100 }
  else if diasDesdePublicacion ≤ 150 then .determinado { num := 75, den := 100 }
  else if diasDesdePublicacion ≤ 180 then .determinado { num := 50, den := 100 }
  else .determinado { num := 0, den := 100 }

/-- Fomento Productivo arts. 2 y 5: facilidades de pago hasta 24 meses; incumplir ≥ 2 cuotas consecutivas extingue la remisión. -/
def fomentoFacilidadesSubsistentes (mesesPlazo cuotasIncumplidasConsecutivas : Nat) : Eval5C Bool :=
  .determinado (mesesPlazo ≥ 1 && mesesPlazo ≤ 24 && cuotasIncumplidasConsecutivas < 2)

/-- Reactivación Económica DT 8.ª y 14.ª: deudas SRI en `[0.5 SBU, 100 SBU]` (`50..10000` centésimas) solicitadas en ≤ 120 d
    hasta 48 meses (excluidos retenidos/percibidos); régimen fronterizo DT 14.ª acotado a IR/ISD en ≤ 90 d hasta 72 meses. -/
def reactivacionPlanPagosRangoSbu
    (deudaCentesimasSbu mesesPlan diasSolicitud : Nat)
    (esRetenidoOPercibido esFronterizo esIrOIsd : Bool) : Eval5C Bool :=
  if esRetenidoOPercibido then .determinado false
  else if esFronterizo then
    .determinado (esIrOIsd && diasSolicitud ≤ 90 && mesesPlan ≥ 1 && mesesPlan ≤ 72)
  else
    .determinado (
      diasSolicitud ≤ 120 &&
      deudaCentesimasSbu ≥ 50 &&
      deudaCentesimasSbu ≤ 10000 &&
      mesesPlan ≥ 1 &&
      mesesPlan ≤ 48
    )

/-- Reactivación Económica DT 9.ª: tope legal de rebaja de hasta 2 SBU en impuesto a tierras rurales para predios ≤ 100 ha
    vigente únicamente para el ejercicio fiscal 2017; la liquidación concreta requiere parámetros reglamentarios → `.indeterminadoL4`. -/
def reactivacionRebajaTierrasRuralesTope
    (hectareas ejercicioFiscal : Nat) (parametrosReglamentariosCompletos : Bool) : Eval5C Nat :=
  if ejercicioFiscal != 2017 || hectareas > 100 then .determinado 0
  else if !parametrosReglamentariosCompletos then
    .indeterminadoL4 "DT 9.ª remite desgravaciones, equivalencias y liquidación efectiva al Reglamento (tope máximo legal 2 SBU)"
  else .determinado 2

/-- Reestructuración Deudas Banca Pública arts. 5 y 16: plazo hasta 12 años (crédito hipotecario incluye hasta 1 año de gracia)
    y tasa de interés fija `5 %`. -/
def reestructuracionPlazoYTasa5Pct
    (aniosPlazo aniosGraciaIncluidos : Nat) (esCreditoHipotecario : Bool) : Eval5C Q5C :=
  if aniosPlazo == 0 || aniosPlazo > 12 || aniosGraciaIncluidos > aniosPlazo then
    .entradaInvalida "El plazo máximo legal es de 12 años y la gracia no puede superar el plazo"
  else if esCreditoHipotecario && aniosGraciaIncluidos > 1 then
    .entradaInvalida "Art. 5 limita la gracia incluida en créditos hipotecarios a 1 año"
  else .determinado { num := 5, den := 100 }

/-- Reestructuración Deudas Banca Pública art. 6: mora estrictamente superior a 6 meses reactiva coactivas. -/
def reestructuracionReactivaCoactiva6m (mesesIncumplimiento : Nat) (concurrioSuscripcion : Bool) : Eval5C Bool :=
  .determinado (mesesIncumplimiento > 6 || !concurrioSuscripcion)

/-- Reestructuración Deudas Banca Pública art. 11: deudores vinculados acceden al recálculo hasta capital acumulado de USD 25.000. -/
def reestructuracionVinculado25k (capitalAcumuladoUsd : Nat) : Eval5C Bool :=
  .determinado (capitalAcumuladoUsd ≤ 25000)

/-- Reforma Finanzas Públicas art. 46: multa exacta `3 %` mensual por mora en impuesto al patrimonio. -/
def finanzasPublicasMultaPatrimonio3Pct (tributoCausado mesesMora : Nat) : Eval5C Q5C :=
  .determinado { num := tributoCausado * 3 * mesesMora, den := 100 }

/-- Reforma Finanzas Públicas art. 48 y DT 6.ª: transferencia anual `10 %` de ingresos propios limitada a las instituciones enumeradas en art. 48. -/
def finanzasPublicasTransferencia10Pct (ingresosPropios : Nat) (esEntidadEnumeradaArt48 : Bool) : Eval5C Q5C :=
  if !esEntidadEnumeradaArt48 then .determinado { num := 0, den := 100 }
  else .determinado { num := ingresosPropios * 10, den := 100 }

/-- Trole I DG 15.ª: límite de venta al sector privado de hasta `51 %` del capital social total en enajenaciones del Fondo de Solidaridad. -/
def troleLimiteVentaSectorPrivado51 (pctVenta : Nat) (enajenacionPorFondoSolidaridad : Bool) : Eval5C Bool :=
  if pctVenta > 100 then .entradaInvalida "El porcentaje accionario no puede exceder 100 %"
  else if !enajenacionPorFondoSolidaridad then
    .indeterminadoL4 "DG 15.ª acota el límite del 51 % a enajenaciones efectuadas por el Fondo de Solidaridad"
  else .determinado (pctVenta ≤ 51)

/-- Trole I DG 6.ª y DG 13.ª: tasas de interés pactadas exclusivamente en dólares y prohibición absoluta de congelación de depósitos. -/
def troleTasasInteresDolarYNoCongelacion (tasasInteresEnUsd congelacionDepositos : Bool) : Eval5C Bool :=
  .determinado (tasasInteresEnUsd && !congelacionDepositos)

/-- Certifica en kernel (`decide +kernel`) que las 57 anclas de las 12 leyes de A1 existen en su índice exacto y estado `.vigente`. -/
theorem f5c_a1_anclas_vigentes :
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-de-reforma-tributaria» anclas5C_a1_01 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-de-regulacion-del-costo-maximo-efectivo-del-credito» anclas5C_a1_02 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud» anclas5C_a1_03 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2» anclas5C_a1_04 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador» anclas5C_a1_05 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999» anclas5C_a1_06 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-para-el-equilibrio-de-las-finanzas-publicas» anclas5C_a1_07 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-para-el-fomento-productivo-atraccion-de-inversiones» anclas5C_a1_08 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento» anclas5C_a1_09 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p» anclas5C_a1_10 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-para-la-reforma-de-las-finanzas-publicas» anclas5C_a1_11 = true ∧
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-para-la-transformacion-economica-del-ecuador-ley-trole-i» anclas5C_a1_12 = true := by
  decide +kernel

/-- Certifica en kernel `GA01`: `art-61` y `art-62` están vigentes en `ley-de-reforma-tributaria`,
    `art-64` no existe en ninguna unidad del corpus, el detector `reformaTributariaEsRemisionRotaArt62`
    marca `64` y el límite presupuestario del art. 62 separa tope «hasta 110 %», régimen municipal (numeral 2),
    exclusiones (`4,6,7,8,9,10`) y abstención de numeral `11`. -/
theorem f5c_a1_GA01_lrt62_kernel :
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-de-reforma-tributaria» anclas5C_a1_01 = true ∧
    articuloAusenteEnNorma5C LeyesEc.Corpus.«ley-de-reforma-tributaria» "art-64" = true ∧
    reformaTributariaEsRemisionRotaArt62 64 = true ∧
    reformaTributariaEsRemisionRotaArt62 61 = false ∧
    reformaTributariaTopeCompensacionArt62 64 1 1000 true =
      .entradaInvalida "Remisión rota GA01: el art. 62 cita el inexistente art. 64; referente material propuesto art. 61" ∧
    reformaTributariaTopeCompensacionArt62 61 1 1000 true =
      .determinado (.topePresupuestarioHasta { num := 110000, den := 100 }) ∧
    reformaTributariaTopeCompensacionArt62 61 2 1000 true =
      .determinado (.regimenMunicipalIncisoSegundo 1000) ∧
    reformaTributariaTopeCompensacionArt62 61 4 1000 true = .determinado .excluidoIncisoPrimero ∧
    reformaTributariaTopeCompensacionArt62 61 11 1000 false =
      .indeterminadoL4 "Numeral 11 (art. 245 Código de la Salud) exige acreditar naturaleza tributaria compensable" := by
  decide +kernel

/-- Teorema universal A1: en `solidaridadMesesRemuneracionArt3`, el resultado determinado nunca excede 8 meses. -/
theorem f5c_a1_solidaridad_universal_max_8_meses :
    ∀ (r : Nat) (ex : Bool), ∃ m, solidaridadMesesRemuneracionArt3 r ex = .determinado m ∧ m ≤ 8 := by
  intro r ex
  unfold solidaridadMesesRemuneracionArt3
  cases ex
  · simp only [Bool.false_eq_true, ↓reduceIte]
    repeat (first | exact ⟨_, rfl, by decide⟩ | split)
  · exact ⟨0, rfl, by decide⟩

/-- Teorema universal A1: en `alivioSeguroDesempleoElegible`, sin causa involuntaria o fuera de la ventana
    nov-2024..feb-2025 o con menos de 10 días de desempleo, nunca se concede `.determinado true`. -/
theorem f5c_a1_alivio_universal_guardas :
    ∀ (a c d s : Nat) (caj vent jub av : Bool),
      (caj = false ∨ vent = false ∨ d < 10) →
      alivioSeguroDesempleoElegible a c d s caj vent jub av ≠ .determinado true := by
  intro a c d s caj vent jub av h
  unfold alivioSeguroDesempleoElegible
  split
  · simp
  · split
    · simp
    · rcases h with rfl | rfl | hd
      · simp
      · simp
      · intro heq
        simp [Bool.and_eq_true] at heq
        omega

/-- Teorema universal A1: en `troleLimiteVentaSectorPrivado51`, toda venta del Fondo de Solidaridad > 51 % y ≤ 100 % es falsa. -/
theorem f5c_a1_trole_universal_limite_51 :
    ∀ pct : Nat, pct > 51 → pct ≤ 100 →
      troleLimiteVentaSectorPrivado51 pct true = .determinado false := by
  intro pct hgt hle
  unfold troleLimiteVentaSectorPrivado51
  have h1 : ¬(pct > 100) := by omega
  have h2 : ¬(pct ≤ 51) := by omega
  simp [h1, h2]

/-- Certifica reglas ejecutables de Reforma Tributaria, Costo del Crédito, Incentivos y Solidaridad. -/
theorem f5c_a1_reforma_credito_incentivos_solidaridad :
    reformaTributariaVehiculoExencionYRebaja .cruzRojaSolcaOJbg = .determinado (.exentoTotal "art-6-d") ∧
    reformaTributariaVehiculoExencionYRebaja .electricoUsoParticularCeroEmisionesNoMoto = .determinado (.exentoTotal "art-6-e") ∧
    reformaTributariaVehiculoExencionYRebaja (.carga1ToneladaUsoExclusivoProductivo 2 true) =
      .determinado (.rebajaImpuestoCausado { num := 80, den := 100 }) ∧
    reformaTributariaVehiculoExencionYRebaja (.carga1ToneladaUsoExclusivoProductivo 2 false) = .determinado .sinBeneficio ∧
    reformaTributariaVehiculoExencionYRebaja (.adultoMayorUnicoVehiculo false) =
      .determinado (.rebajaBaseFraccionBasica { num := 70, den := 100 }) ∧
    reformaTributariaVehiculoExencionYRebaja .discapacidadUsoTraslado =
      .indeterminadoL4 "Art. 9 inc. 2 sujeta la rebaja de 1 FB por discapacidad a depreciación legal y procedimiento reglamentario" ∧
    costoMaximoCreditoReposicionYPlazos 8 30 = .determinado true ∧
    costoMaximoCreditoTasaValida 1500 1600 true true = .determinado true ∧
    costoMaximoCreditoTasaValida 1500 1600 true false =
      .indeterminadoL4 "Art. 12 remite a la tasa efectiva máxima por segmento publicada por el BCE vigente a la fecha del reajuste" ∧
    incentivosResidenciaFiscalArt4 183 0 false false false false = .determinado true ∧
    incentivosResidenciaFiscalArt4 100 183 false false false false = .determinado true ∧
    incentivosResidenciaFiscalArt4 100 183 true false false false = .determinado false ∧
    incentivosResidenciaFiscalArt4 100 183 true true false false = .determinado true ∧
    incentivosResidenciaFiscalArt4 50 50 false false false true = .determinado true ∧
    incentivosExoneracionIndustriaBasicaAnios false = .determinado 10 ∧
    incentivosExoneracionIndustriaBasicaAnios true = .determinado 12 ∧
    incentivosTarifaSociedadesHistorica2014Art18 0 false = .determinado { num := 22, den := 100 } ∧
    incentivosTarifaSociedadesHistorica2014Art18 50 false = .determinado { num := 25, den := 100 } ∧
    solidaridadMesesRemuneracionArt3 20000 true = .determinado 0 ∧
    solidaridadMesesRemuneracionArt3 20000 false = .determinado 8 ∧
    solidaridadMultaMoraMensualQ 1000 2 = .determinado { num := 6000, den := 100 } ∧
    solidaridadCuotaManoObra75 75 100 true = .determinado true ∧
    solidaridadCuotaManoObra75 74 100 true = .determinado false := by
  decide +kernel

/-- Certifica reglas ejecutables de Alivio Financiero, Crisis Bancaria 1999, Equilibrio y Fomento Productivo. -/
theorem f5c_a1_alivio_crisis_equilibrio_fomento :
    alivioSeguroDesempleoElegible 24 6 10 10 true true false true = .determinado true ∧
    alivioSeguroDesempleoElegible 24 6 10 10 false true false true = .determinado false ∧
    alivioSeguroDesempleoElegible 24 6 9 10 true true false true =
      .entradaInvalida "El día de solicitud no puede exceder los días efectivos en situación de desempleo" ∧
    alivioPlanPagosSriValido 12 60 true true true false = .determinado true ∧
    alivioPlanPagosSriValido 12 60 false true true false = .determinado false ∧
    crisisBancariaPagoAcreenciaTope75k 90000 20000 180 365 false true = .determinado 55000 ∧
    crisisBancariaPagoAcreenciaTope75k 50000 0 180 366 false true = .determinado 0 ∧
    crisisBancariaSancionFiduciaria false = .determinado (.multaSbu 20) ∧
    crisisBancariaSancionFiduciaria true = .determinado .suspensionAutorizacionHastaCumplir ∧
    equilibrioRemisionInteresesCgePct 60 true true = .determinado { num := 100, den := 100 } ∧
    equilibrioRemisionInteresesCgePct 61 true true = .determinado { num := 50, den := 100 } ∧
    equilibrioRemisionInteresesCgePct 60 false true = .determinado { num := 0, den := 100 } ∧
    equilibrioRebajaIceVehiculo30k 30000 140 true true true true = .determinado true ∧
    equilibrioRebajaIceVehiculo30k 29000 140 true false true true = .determinado false ∧
    fomentoReduccionIessPct 90 false = .determinado { num := 99, den := 100 } ∧
    fomentoReduccionIessPct 91 false = .determinado { num := 75, den := 100 } ∧
    fomentoReduccionIessPct 200 true = .determinado { num := 99, den := 100 } ∧
    fomentoFacilidadesSubsistentes 24 1 = .determinado true ∧
    fomentoFacilidadesSubsistentes 24 2 = .determinado false := by
  decide +kernel

/-- Certifica reglas ejecutables de Reactivación, Reestructuración Banca Pública, Reforma Finanzas Públicas y Trole I. -/
theorem f5c_a1_reactivacion_reestructuracion_finanzas_trole :
    reactivacionPlanPagosRangoSbu 50 48 120 false false false = .determinado true ∧
    reactivacionPlanPagosRangoSbu 50 72 90 false true true = .determinado true ∧
    reactivacionPlanPagosRangoSbu 50 72 90 false true false = .determinado false ∧
    reactivacionRebajaTierrasRuralesTope 100 2017 true = .determinado 2 ∧
    reactivacionRebajaTierrasRuralesTope 100 2017 false =
      .indeterminadoL4 "DT 9.ª remite desgravaciones, equivalencias y liquidación efectiva al Reglamento (tope máximo legal 2 SBU)" ∧
    reactivacionRebajaTierrasRuralesTope 100 2018 true = .determinado 0 ∧
    reestructuracionPlazoYTasa5Pct 12 1 true = .determinado { num := 5, den := 100 } ∧
    reestructuracionPlazoYTasa5Pct 12 2 true =
      .entradaInvalida "Art. 5 limita la gracia incluida en créditos hipotecarios a 1 año" ∧
    reestructuracionReactivaCoactiva6m 6 true = .determinado false ∧
    reestructuracionReactivaCoactiva6m 7 true = .determinado true ∧
    reestructuracionVinculado25k 25000 = .determinado true ∧
    reestructuracionVinculado25k 25001 = .determinado false ∧
    finanzasPublicasMultaPatrimonio3Pct 1000 3 = .determinado { num := 9000, den := 100 } ∧
    finanzasPublicasTransferencia10Pct 5000 true = .determinado { num := 50000, den := 100 } ∧
    finanzasPublicasTransferencia10Pct 5000 false = .determinado { num := 0, den := 100 } ∧
    troleLimiteVentaSectorPrivado51 51 true = .determinado true ∧
    troleLimiteVentaSectorPrivado51 52 true = .determinado false ∧
    troleTasasInteresDolarYNoCongelacion true false = .determinado true ∧
    troleTasasInteresDolarYNoCongelacion true true = .determinado false := by
  decide +kernel

end LeyesEc.Fase5.GrupoACierre
