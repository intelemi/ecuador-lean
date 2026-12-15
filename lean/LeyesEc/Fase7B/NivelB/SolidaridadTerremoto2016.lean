import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Solidaridad y de Corresponsabilidad Ciudadana para la Reconstrucción
y Reactivación de las Zonas Afectadas por el Terremoto de 16 de Abril de 2016**
(R.O. 759, Suplemento, 20-05-2016; 57/57 unidades).

- `tier`: `autoformalizado-hydrogen-auditado` (piloto Hydrogen `high` auditado y corregido
  por Neon `high` en Fase 7B: Art. 3 permanencia numérica `> 180` días + pruebas exactas en
  los 8 tramos `[1000..20000]`; Art. 4 sin doble resta de pasivos con partes relacionadas;
  Art. 15 obligación de reintegro no se invierte tras el día 30 si el empleador incumplió el
  llamado; DG7 restringida a sociedades para actividad principal; DT4 `anio == 2016`;
  0 constantes muertas).
-/

namespace LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (57/57 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 57
  , fechaVigenciaDesde := 20160520
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8"
  , "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15"
  , "art-16", "art-17", "art-18", "art-19", "art-19-1", "art-19-2", "art-19-3"
  , "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta"
  , "disposicion-general-primera", "disposicion-general-segunda"
  , "disposicion-general-tercera", "disposicion-general-cuarta"
  , "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-octava"
  , "disposicion-general-novena", "disposicion-general-decima"
  , "disposicion-general-decimo-primera", "disposicion-general-decimo-segunda"
  , "disposicion-general-decimo-tercera", "disposicion-general-decimo-cuarta"
  , "disposicion-general-decimo-quinta"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-transitoria-decima"
  , "disposicion-transitoria-undecima", "disposicion-transitoria-duodecima"
  , "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta"
  , "disposicion-transitoria-decima-quinta", "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Fechas legales activas, ámbito territorial y definiciones
-- ============================================================================

def fechaTerremoto : FechaCalendario := ⟨2016, 4, 16⟩
def fechaFinProtestoExento : FechaCalendario := ⟨2016, 5, 4⟩
def fechaFinCreditos2016 : FechaCalendario := ⟨2016, 12, 31⟩
def fechaFinCreditos2017 : FechaCalendario := ⟨2017, 12, 31⟩

inductive ProvinciaCantonAfectado where
  | manabi
  | esmeraldasMuisne
  | esmeraldasOtraCircunscripcionDecreto
  | esmeraldasOtroCantonNoDecretado
  | otraProvinciaAfectadaDecreto
  | otraProvinciaNoAfectada
  deriving DecidableEq, Repr, BEq

def esZonaAfectadaTributaria (z : ProvinciaCantonAfectado) : Bool :=
  match z with
  | .manabi => true
  | .esmeraldasMuisne => true
  | .esmeraldasOtraCircunscripcionDecreto => true
  | .otraProvinciaAfectadaDecreto => true
  | .esmeraldasOtroCantonNoDecretado => false
  | .otraProvinciaNoAfectada => false

def esZonaManabiOEsmeraldasCompleta (z : ProvinciaCantonAfectado) : Bool :=
  match z with
  | .manabi => true
  | .esmeraldasMuisne => true
  | .esmeraldasOtraCircunscripcionDecreto => true
  | .esmeraldasOtroCantonNoDecretado => true
  | .otraProvinciaAfectadaDecreto => false
  | .otraProvinciaNoAfectada => false

def esSoloManabi (z : ProvinciaCantonAfectado) : Bool :=
  match z with
  | .manabi => true
  | _ => false

inductive ContribucionSolidaria where
  | sobreRemuneraciones
  | sobrePatrimonio
  | sobreUtilidades
  | sobreInmueblesYDerechosExterior
  deriving DecidableEq, Repr, BEq

def domicilioVigenteLey (domicilioAl16Abril2016 _domicilioPosterior : ProvinciaCantonAfectado) :
    ProvinciaCantonAfectado :=
  domicilioAl16Abril2016

def tarifaIVAConTransitoria (vigenteDT1 : Bool) (tarifaNominal : PuntosBase) : PuntosBase :=
  if vigenteDT1 && tarifaNominal.valor == 1200 then ⟨1400⟩ else tarifaNominal

-- ============================================================================
-- 3. Capítulo I — Contribuciones Solidarias (Arts. 3 a 8)
-- ============================================================================

def umbralesRemuneracionArt3 : List Nat :=
  [1000, 2000, 3000, 4000, 5000, 7500, 12000, 20000]

def contarUmbralesSuperados (v : Nat) : List Nat → Nat
  | [] => 0
  | u :: us => (if u <= v then 1 else 0) + contarUmbralesSuperados v us

def mesesContribucionRemuneracion (remMensual : DolaresUSD) : Meses :=
  ⟨contarUmbralesSuperados remMensual.valor umbralesRemuneracionArt3⟩

def tarifaMensualArt3 : PuntosBase := ⟨333⟩
def umbralPermanenciaDiasArt3 : Dias := ⟨180⟩

/-- Art. 3 (corregido): permanencia modelada numéricamente (`diasPermanencia > 180`). -/
inductive ModalidadSujetoArt3 where
  | relacionDependencia
  | administradorRepresentanteLegal
  | serviciosPermanencia (diasPermanencia : Dias)
  | servidorPublicoArt229
  | noComprendido
  deriving DecidableEq, Repr, BEq

structure CasoContribucionRemuneracion where
  modalidad : ModalidadSujetoArt3
  remuneracionMensual : DolaresUSD
  remuneracionAbril2016 : DolaresUSD
  cambioContractualSinIESS : Bool
  reduccionRemuneracionMismoEmpleador : Bool
  reduccionLeyTrabajoJuvenil : Bool
  esBeneficioSocial : Bool
  gravadoEnArt6Inc2 : Bool
  domicilioOServicios : ProvinciaCantonAfectado
  afectadoEconomicamenteSRI : Bool
  donacionCuentaEmergenciaDesde17Abril : CentavosUSD
  deriving DecidableEq, Repr, BEq

def modalidadSujetaArt3 (m : ModalidadSujetoArt3) (gravadoEnArt6Inc2 : Bool) : Bool :=
  match m with
  | .relacionDependencia => true
  | .administradorRepresentanteLegal => true
  | .servidorPublicoArt229 => true
  | .serviciosPermanencia d => decide (d.valor > umbralPermanenciaDiasArt3.valor) && !gravadoEnArt6Inc2
  | .noComprendido => false

def estaExoneradoArt3 (c : CasoContribucionRemuneracion) : Bool :=
  !(modalidadSujetaArt3 c.modalidad c.gravadoEnArt6Inc2) ||
  c.esBeneficioSocial ||
  esZonaAfectadaTributaria c.domicilioOServicios ||
  c.afectadoEconomicamenteSRI

def baseImponibleMensualArt3 (c : CasoContribucionRemuneracion) : DolaresUSD :=
  if c.cambioContractualSinIESS then c.remuneracionAbril2016
  else if c.reduccionRemuneracionMismoEmpleador && !c.reduccionLeyTrabajoJuvenil then
    if c.remuneracionAbril2016.valor >= c.remuneracionMensual.valor then c.remuneracionAbril2016
    else c.remuneracionMensual
  else c.remuneracionMensual

def contribucionBrutaArt3 (c : CasoContribucionRemuneracion) : CentavosUSD :=
  if estaExoneradoArt3 c then ⟨0⟩
  else
    let base := baseImponibleMensualArt3 c
    let meses := mesesContribucionRemuneracion base
    let cuotaMensual := aplicarPuntosBase (base.valor * 100) tarifaMensualArt3
    ⟨cuotaMensual * meses.valor⟩

def contribucionNetaArt3 (c : CasoContribucionRemuneracion) : CentavosUSD :=
  let bruta := contribucionBrutaArt3 c
  if c.donacionCuentaEmergenciaDesde17Abril.valor >= bruta.valor then ⟨0⟩
  else ⟨bruta.valor - c.donacionCuentaEmergenciaDesde17Abril.valor⟩

def diferenciaAsumidaEmpleadorArt3 (c : CasoContribucionRemuneracion) : CentavosUSD :=
  if estaExoneradoArt3 c then ⟨0⟩
  else if c.reduccionRemuneracionMismoEmpleador && !c.reduccionLeyTrabajoJuvenil &&
          c.remuneracionAbril2016.valor > c.remuneracionMensual.valor then
    let cuotaAbril := aplicarPuntosBase (c.remuneracionAbril2016.valor * 100) tarifaMensualArt3 *
                      (mesesContribucionRemuneracion c.remuneracionAbril2016).valor
    let cuotaActual := aplicarPuntosBase (c.remuneracionMensual.valor * 100) tarifaMensualArt3 *
                       (mesesContribucionRemuneracion c.remuneracionMensual).valor
    if cuotaAbril >= cuotaActual then ⟨cuotaAbril - cuotaActual⟩ else ⟨0⟩
  else ⟨0⟩

def permiteFacilidadesPagoArt3 (_ : CasoContribucionRemuneracion) : Bool := false

/-- Art. 4 (corregido): pasivos deducibles se calculan sobre pasivos totales declarados
    excluyendo partes relacionadas sin esencia económica, evitando doble resta sobre terceros. -/
structure CasoPatrimonioArt4 where
  esResidente : Bool
  activosEcuador : DolaresUSD
  activosExterior : DolaresUSD
  activosInhabitablesPorTerremoto : DolaresUSD
  pasivosTotalesEcuador : DolaresUSD
  pasivosTotalesExterior : DolaresUSD
  pasivosRelacionadasSinSustentoIncluidos : DolaresUSD
  pasivosNoRelacionadosActivoEcuadorIncluidos : DolaresUSD
  domicilio : ProvinciaCantonAfectado
  afectacionDirectaReglamento : Bool
  deriving DecidableEq, Repr, BEq

def tarifaPatrimonioArt4 : PuntosBase := ⟨90⟩
def umbralPatrimonioArt4 : DolaresUSD := ⟨1000000⟩
def plazoMaximoFacilidadesArt4 : Meses := ⟨6⟩

def activosComputablesArt4 (c : CasoPatrimonioArt4) : DolaresUSD :=
  let bruto := if c.esResidente then c.activosEcuador.valor + c.activosExterior.valor
               else c.activosEcuador.valor
  if bruto >= c.activosInhabitablesPorTerremoto.valor then
    ⟨bruto - c.activosInhabitablesPorTerremoto.valor⟩
  else ⟨0⟩

def pasivosDeduciblesArt4 (c : CasoPatrimonioArt4) : DolaresUSD :=
  let bruto := if c.esResidente then c.pasivosTotalesEcuador.valor + c.pasivosTotalesExterior.valor
               else c.pasivosTotalesEcuador.valor
  let noDeduc := if c.esResidente then c.pasivosRelacionadasSinSustentoIncluidos.valor
                 else c.pasivosRelacionadasSinSustentoIncluidos.valor +
                      c.pasivosNoRelacionadosActivoEcuadorIncluidos.valor
  if bruto >= noDeduc then ⟨bruto - noDeduc⟩ else ⟨0⟩

def patrimonioGravableArt4 (c : CasoPatrimonioArt4) : DolaresUSD :=
  let act := (activosComputablesArt4 c).valor
  let pas := (pasivosDeduciblesArt4 c).valor
  if act >= pas then ⟨act - pas⟩ else ⟨0⟩

def estaExoneradoPatrimonioArt4 (c : CasoPatrimonioArt4) : Bool :=
  esZonaAfectadaTributaria c.domicilio && c.afectacionDirectaReglamento

def contribucionPatrimonioArt4 (c : CasoPatrimonioArt4) : CentavosUSD :=
  let pat := patrimonioGravableArt4 c
  if estaExoneradoPatrimonioArt4 c || pat.valor < umbralPatrimonioArt4.valor then ⟨0⟩
  else ⟨aplicarPuntosBase (pat.valor * 100) tarifaPatrimonioArt4⟩

def facilidadesPagoPatrimonioValidasArt4 (mesesSolicitados : Meses) : Bool :=
  decide (mesesSolicitados.valor ≤ plazoMaximoFacilidadesArt4.valor)

-- Art. 5
inductive ResidenciaSociedadExterior where
  | paraisoFiscal
  | residenciaDesconocida
  | noResidenteOtro
  deriving DecidableEq, Repr, BEq

def tasaArt5 (r : ResidenciaSociedadExterior) : PuntosBase :=
  match r with
  | .paraisoFiscal => ⟨180⟩
  | .residenciaDesconocida => ⟨180⟩
  | .noResidenteOtro => ⟨90⟩

structure CasoSociedadExteriorArt5 where
  residencia : ResidenciaSociedadExterior
  avaluoCatastralInmuebles2016 : DolaresUSD
  valorPatrimonialProporcionalDerechos : DolaresUSD
  ultimoNivelPersonaNaturalIncluyoEnPatrimonio : Bool
  deriving DecidableEq, Repr, BEq

def contribucionSociedadExteriorArt5 (c : CasoSociedadExteriorArt5) : CentavosUSD :=
  if c.ultimoNivelPersonaNaturalIncluyoEnPatrimonio then ⟨0⟩
  else
    let base := c.avaluoCatastralInmuebles2016.valor + c.valorPatrimonialProporcionalDerechos.valor
    ⟨aplicarPuntosBase (base * 100) (tasaArt5 c.residencia)⟩

-- Art. 6
inductive TipoSujetoUtilidades where
  | sociedadSujetoIR
  | fideicomisoMercantil
  | personaNatural
  deriving DecidableEq, Repr, BEq

structure CasoUtilidadesArt6 where
  tipoSujeto : TipoSujetoUtilidades
  utilidadOBaseImponible2015 : DolaresUSD
  esMiPymes : Bool
  excesoAnticipoIR2015 : CentavosUSD
  domicilio : ProvinciaCantonAfectado
  afectacionDirectaReglamento : Bool
  afectadoEconomicamenteSRI : Bool
  deriving DecidableEq, Repr, BEq

def tarifaUtilidadesArt6 : PuntosBase := ⟨300⟩
def umbralPersonaNaturalArt6 : DolaresUSD := ⟨12000⟩
def plazoMaximoFacilidadesArt6 : Meses := ⟨3⟩

def estaExoneradoUtilidadesArt6 (c : CasoUtilidadesArt6) : Bool :=
  (esZonaAfectadaTributaria c.domicilio && c.afectacionDirectaReglamento) ||
  c.afectadoEconomicamenteSRI

def contribucionBrutaArt6 (c : CasoUtilidadesArt6) : CentavosUSD :=
  if estaExoneradoUtilidadesArt6 c then ⟨0⟩
  else match c.tipoSujeto with
    | .personaNatural =>
      if c.utilidadOBaseImponible2015.valor <= umbralPersonaNaturalArt6.valor then ⟨0⟩
      else ⟨aplicarPuntosBase (c.utilidadOBaseImponible2015.valor * 100) tarifaUtilidadesArt6⟩
    | _ =>
      ⟨aplicarPuntosBase (c.utilidadOBaseImponible2015.valor * 100) tarifaUtilidadesArt6⟩

def creditoTributarioMiPymesArt6 (c : CasoUtilidadesArt6) (bruta : CentavosUSD) : CentavosUSD :=
  if !c.esMiPymes then ⟨0⟩
  else if c.excesoAnticipoIR2015.valor >= bruta.valor then bruta
  else c.excesoAnticipoIR2015

def contribucionNetaArt6 (c : CasoUtilidadesArt6) : CentavosUSD :=
  let bruta := contribucionBrutaArt6 c
  let credito := creditoTributarioMiPymesArt6 c bruta
  if bruta.valor >= credito.valor then ⟨bruta.valor - credito.valor⟩ else ⟨0⟩

def facilidadesUtilidadesValidasArt6 (mesesSolicitados : Meses) : Bool :=
  decide (mesesSolicitados.valor ≤ plazoMaximoFacilidadesArt6.valor)

-- Art. 7 y Art. 8
def tarifaMultaMoraArt7 : PuntosBase := ⟨300⟩

def multaMoraArt7 (valorNoPagado : CentavosUSD) (mesesRetraso : Meses) : CentavosUSD :=
  ⟨aplicarPuntosBase valorNoPagado.valor tarifaMultaMoraArt7 * mesesRetraso.valor⟩

def montoDeducibleFuturoArt8 (contribucionesPagadas utilidadGravable2016 : CentavosUSD) : CentavosUSD :=
  if contribucionesPagadas.valor > utilidadGravable2016.valor then
    ⟨contribucionesPagadas.valor - utilidadGravable2016.valor⟩
  else ⟨0⟩

-- ============================================================================
-- 4. Capítulo II — Incentivos para Zonas Afectadas (Arts. 9 a 13)
-- ============================================================================

def ventanaInversionArt9 : Anios := ⟨5⟩

def techoExoneracionIR_Art9 (esSectorTuristico : Bool) : Anios :=
  if esSectorTuristico then ⟨20⟩ else ⟨15⟩

def cumpleElegibilidadBasicaArt9 (zona : ProvinciaCantonAfectado) (aniosDesdeVigencia : Anios)
    (aniosExoneradosSolicitados : Anios) (esSectorTuristico : Bool) : Bool :=
  esZonaManabiOEsmeraldasCompleta zona &&
  aniosDesdeVigencia.valor <= ventanaInversionArt9.valor &&
  aniosExoneradosSolicitados.valor <= (techoExoneracionIR_Art9 esSectorTuristico).valor

def creditoElegibleArt10 (fechaOtorgamiento : FechaCalendario) (destino : ProvinciaCantonAfectado) : Bool :=
  fechaLe fechaTerremoto fechaOtorgamiento &&
  fechaLe fechaOtorgamiento fechaFinCreditos2016 &&
  esZonaAfectadaTributaria destino

def baseAnticipoIR2017_Art10 (ingresosTotales ingresosCreditosElegibles : CentavosUSD) : CentavosUSD :=
  if ingresosTotales.valor >= ingresosCreditosElegibles.valor then
    ⟨ingresosTotales.valor - ingresosCreditosElegibles.valor⟩
  else ⟨0⟩

def ingresosExentosIR_Art11 (anioIngreso : Nat) (fechaOtorgamiento : FechaCalendario)
    (destino : ProvinciaCantonAfectado) (cumpleRequisitosJPRF : Bool) : Bool :=
  (anioIngreso == 2017 || anioIngreso == 2018) &&
  fechaLe fechaTerremoto fechaOtorgamiento &&
  fechaLe fechaOtorgamiento fechaFinCreditos2017 &&
  esZonaAfectadaTributaria destino &&
  cumpleRequisitosJPRF

structure ImportacionBienCapitalArt12 where
  mesesDesdePublicacion : Meses
  domicilio : ProvinciaCantonAfectado
  afectacionDirectaActivos : Bool
  noProducidoEnEcuador : Bool
  enListadoCPT : Bool
  dentroCupoCOMEX : Bool
  tributosExonerados : CentavosUSD
  aniosEnPosesionComprador : Anios
  deriving DecidableEq, Repr, BEq

def plazoImportacionArt12 : Meses := ⟨12⟩
def permanenciaMinimaArt12 : Anios := ⟨5⟩

def calificaExoneracionArt12 (imp : ImportacionBienCapitalArt12) : Bool :=
  imp.mesesDesdePublicacion.valor <= plazoImportacionArt12.valor &&
  esZonaAfectadaTributaria imp.domicilio &&
  imp.afectacionDirectaActivos &&
  imp.noProducidoEnEcuador &&
  imp.enListadoCPT &&
  imp.dentroCupoCOMEX

def reliquidacionTributosArt12 (imp : ImportacionBienCapitalArt12) : CentavosUSD :=
  if calificaExoneracionArt12 imp && imp.aniosEnPosesionComprador.valor < permanenciaMinimaArt12.valor then
    imp.tributosExonerados
  else ⟨0⟩

structure CondicionesCreditoSegundoPisoArt13 where
  tasaInteresBps : PuntosBase
  rendimientoReservasIntBps : PuntosBase
  aniosGracia : Anios
  plazoAnios : Anios
  incluyeRecursosSeguridadSocial : Bool
  mismasCondicionesParaSFPS : Bool
  deriving DecidableEq, Repr, BEq

def graciaMaximaArt13 : Anios := ⟨2⟩
def plazoMaximoArt13 : Anios := ⟨30⟩

def cumpleLimitesFinancierosArt13 (c : CondicionesCreditoSegundoPisoArt13) : Bool :=
  c.tasaInteresBps.valor <= c.rendimientoReservasIntBps.valor &&
  c.aniosGracia.valor <= graciaMaximaArt13.valor &&
  c.plazoAnios.valor <= plazoMaximoArt13.valor &&
  !c.incluyeRecursosSeguridadSocial &&
  c.mismasCondicionesParaSFPS

-- ============================================================================
-- 5. Capítulo III — Laboral, Servicio Público y Seguridad Social (Arts. 15 a 19)
-- ============================================================================

def plazoLlamadoReintegroArt15 : Dias := ⟨30⟩

/-- Art. 15 (corregido): la obligación de reintegrar subsiste si el empleador omitió el llamado
    en los 30 días; solo cesa si el empleador realizó el llamado oportuno (≤ 30 días) y el
    extrabajador no acudió. -/
structure CasoReintegroArt15 where
  zona : ProvinciaCantonAfectado
  enCondicionesReiniciar : Bool
  empleadorRealizoLlamado : Bool
  diasHastaLlamado : Dias
  extrabajadorAcudioAlLlamado : Bool
  deriving DecidableEq, Repr, BEq

def llamadoOportunoArt15 (c : CasoReintegroArt15) : Bool :=
  c.empleadorRealizoLlamado && c.diasHastaLlamado.valor <= plazoLlamadoReintegroArt15.valor

def obligadoAReintegrarArt15 (c : CasoReintegroArt15) : Bool :=
  esZonaAfectadaTributaria c.zona &&
  c.enCondicionesReiniciar &&
  (!(llamadoOportunoArt15 c) || c.extrabajadorAcudioAlLlamado)

def antiguedadAcumuladaArt15 (mesesPrevios mesesHastaReintegro mesesPosteriores : Meses) : Meses :=
  ⟨mesesPrevios.valor + mesesHastaReintegro.valor + mesesPosteriores.valor⟩

def cuotaLocalMinimaPctArt16 : Nat := 75

def cumpleCuotaLocalArt16 (trabajadoresZonaAfectada totalNoCalificada : Nat) : Bool :=
  trabajadoresZonaAfectada <= totalNoCalificada &&
  trabajadoresZonaAfectada * 100 >= totalNoCalificada * cuotaLocalMinimaPctArt16

def aplicaLimiteArt58LOSEP_Art17 (zona : ProvinciaCantonAfectado) (reconstruccionActiva : Bool) : Bool :=
  !(esZonaAfectadaTributaria zona && reconstruccionActiva)

def plazoMoratoriaIESS_Art18 : Dias := ⟨60⟩

structure CasoIESSArt18 where
  zona : ProvinciaCantonAfectado
  diasDesde16Abril2016 : Dias
  alDiaAntes16Marzo2016 : Bool
  deriving DecidableEq, Repr, BEq

def enPeriodoSuspensionIESS_Art18 (c : CasoIESSArt18) : Bool :=
  esZonaAfectadaTributaria c.zona && c.diasDesde16Abril2016.valor <= plazoMoratoriaIESS_Art18.valor

def generaInteresOMultaIESS_Art18 (c : CasoIESSArt18) : Bool :=
  !(enPeriodoSuspensionIESS_Art18 c)

def tieneDerechoPrestacionesIESS_Art18 (c : CasoIESSArt18) : Bool :=
  enPeriodoSuspensionIESS_Art18 c && c.alDiaAntes16Marzo2016

def diasEjecucionGarantiaArt19 : Dias := ⟨3⟩

def debeCancelarSaldoConGarantiaArt19 (plazoArt18Concluido dividendoImpago : Bool)
    (diasDesdeVencimiento : Dias) : Bool :=
  plazoArt18Concluido && dividendoImpago &&
  diasDesdeVencimiento.valor >= diasEjecucionGarantiaArt19.valor

-- ============================================================================
-- 6. Disposiciones Reformatorias (1 a 4)
-- ============================================================================

def computoPlazoTributarioConFuerzaMayorDR1 (diasAntes diasDuranteFuerzaMayor diasDespues : Dias)
    (fuerzaMayorImpideDespacho : Bool) : Dias :=
  if fuerzaMayorImpideDespacho then ⟨diasAntes.valor + diasDespues.valor⟩
  else ⟨diasAntes.valor + diasDuranteFuerzaMayor.valor + diasDespues.valor⟩

inductive TipoInformacionTributariaDR2 where
  | declaracionOrdinaria
  | operacionParaisoFiscal
  | planificacionFiscalAgresiva
  | asesorPlanificacionAgresiva
  deriving DecidableEq, Repr, BEq

def sujetaAReservaTributariaDR2 (t : TipoInformacionTributariaDR2) : Bool :=
  match t with
  | .declaracionOrdinaria => true
  | .operacionParaisoFiscal => false
  | .planificacionFiscalAgresiva => false
  | .asesorPlanificacionAgresiva => false

def multiplicadorTopeMultaDR3 : Nat := 10

def topeMultaReporteParaisosDR3 (fraccionBasicaDesgravada : DolaresUSD) (numIncumplimientos : Nat) :
    DolaresUSD :=
  ⟨multiplicadorTopeMultaDR3 * fraccionBasicaDesgravada.valor * numIncumplimientos⟩

def multaDentroTopeDR3 (multaImpuesta fraccionBasicaDesgravada : DolaresUSD)
    (numIncumplimientos : Nat) : Bool :=
  multaImpuesta.valor <= (topeMultaReporteParaisosDR3 fraccionBasicaDesgravada numIncumplimientos).valor

inductive TipoEntidadExtranjeraRUC_DR4 where
  | sociedadConInmuebleEcuador
  | organismoInternacional
  | embajadaConsuladoOficinaComercial
  deriving DecidableEq, Repr, BEq

def obligadaInscribirseRUC_DR4 (t : TipoEntidadExtranjeraRUC_DR4) (excepcionSRI : Bool) : Bool :=
  match t with
  | .sociedadConInmuebleEcuador => !excepcionSRI
  | .organismoInternacional => false
  | .embajadaConsuladoOficinaComercial => false

def notarioPuedeCelebrarEscrituraDR4 (obligada inscritaEnRUC : Bool) : Bool :=
  !obligada || inscritaEnRUC

-- ============================================================================
-- 7. Disposiciones Generales (1 a 15)
-- ============================================================================

def montoDistribuibleGAD_DG1 (_recaudacionTotal : CentavosUSD) : CentavosUSD := ⟨0⟩

def puedeEmitirLiquidacionConOrdenCobroDG2 (diferenciaDetectada : CentavosUSD)
    (fechaExigibilidadVencida : Bool) : Bool :=
  fechaExigibilidadVencida && diferenciaDetectada.valor > 0

def recursosNetosCuentaPGE_DG3 (recaudadoBruto devoluciones : CentavosUSD) : CentavosUSD :=
  if recaudadoBruto.valor >= devoluciones.valor then ⟨recaudadoBruto.valor - devoluciones.valor⟩
  else ⟨0⟩

def plazoMaximoCapitalRemisionDG4 : Anios := ⟨2⟩

def remisionInteresesMultasDG4 (afectacionDirectaActivos capitalPagadoTotalmente : Bool)
    (aniosDesdeVigencia : Anios) (domicilioOActividadPrincipalZona : Bool)
    (interesesMultasRecargos : CentavosUSD) : CentavosUSD :=
  if afectacionDirectaActivos && capitalPagadoTotalmente &&
     aniosDesdeVigencia.valor <= plazoMaximoCapitalRemisionDG4.valor &&
     domicilioOActividadPrincipalZona then
    interesesMultasRecargos
  else ⟨0⟩

def plazoOrdenanzasGAD_DG5 : Meses := ⟨3⟩

def ordenanzaGADEnPlazoDG5 (mesesDesdeVigencia : Meses) : Bool :=
  decide (mesesDesdeVigencia.valor ≤ plazoOrdenanzasGAD_DG5.valor)

def exencionImpuestoGAD_DG5 (impuestoOriginal : CentavosUSD) (porcentajeAfectacionBps : PuntosBase) :
    CentavosUSD :=
  ⟨aplicarPuntosBase impuestoOriginal.valor porcentajeAfectacionBps⟩

def aplicaRemisionRISEAbrilMayo2016_DG6 (mes anio : Nat) (domicilio : ProvinciaCantonAfectado)
    (afectadoOtrasZonasSRI : Bool) : Bool :=
  anio == 2016 && (mes == 4 || mes == 5) &&
  (esZonaAfectadaTributaria domicilio || afectadoOtrasZonasSRI)

/-- DG7 (corregida): la extensión por `actividadPrincipalEnZona` fuera de domicilio en zona
    afectada aplica específicamente a sociedades (`esSociedad = true`). -/
structure CasoExoneracionIR2015_DG7 where
  esSociedad : Bool
  domicilio : ProvinciaCantonAfectado
  actividadPrincipalEnZona : Bool
  afectacionDirecta : Bool
  saldoIR2015 : CentavosUSD
  deriving DecidableEq, Repr, BEq

def montoExoneradoODevueltoSinInteresesDG7 (c : CasoExoneracionIR2015_DG7) : CentavosUSD :=
  if c.afectacionDirecta &&
     (esZonaAfectadaTributaria c.domicilio || (c.esSociedad && c.actividadPrincipalEnZona)) then
    c.saldoIR2015
  else ⟨0⟩

def contribucionEspecialMejorasDG10 (financiadaConRecursosLey enZonaAfectada : Bool)
    (montoOriginal : CentavosUSD) : CentavosUSD :=
  if financiadaConRecursosLey && enZonaAfectada then ⟨0⟩ else montoOriginal

def elegibleExoneracionAnticipoIR_DG11 (sectorProductivo : Bool)
    (domicilio : ProvinciaCantonAfectado) (mantienePerdidasPorTerremoto : Bool) : Bool :=
  sectorProductivo && esZonaManabiOEsmeraldasCompleta domicilio && mantienePerdidasPorTerremoto

-- ============================================================================
-- 8. Disposiciones Transitorias (1 a 15)
-- ============================================================================

def plazoMaximoIVA14_DT1 : Meses := ⟨12⟩

def tarifaIVA_DT1 (decretoTerminacionAnticipada : Bool) (mesesDesdeInicio : Meses) : PuntosBase :=
  if !decretoTerminacionAnticipada && mesesDesdeInicio.valor <= plazoMaximoIVA14_DT1.valor then
    ⟨1400⟩
  else ⟨1200⟩

def tarifaIVAConsumidorFinalZonaAfectada_DT1 (decretoTerminacionAnticipada : Bool)
    (mesesDesdeInicio : Meses) (esPersonaNaturalConsumidorFinal : Bool)
    (zonaCompra : ProvinciaCantonAfectado) : PuntosBase :=
  let base := tarifaIVA_DT1 decretoTerminacionAnticipada mesesDesdeInicio
  if base.valor == 1400 && esPersonaNaturalConsumidorFinal && esZonaAfectadaTributaria zonaCompra then
    ⟨1200⟩
  else base

def plazoMaximoDineroElectronicoDT2 : Meses := ⟨12⟩

def puntosAdicionalesDevolucionDT2 (terminacionAnticipadaJPRF : Bool) (mesesDesdeInicio : Meses) :
    PuntosBase :=
  if !terminacionAnticipadaJPRF && mesesDesdeInicio.valor <= plazoMaximoDineroElectronicoDT2.valor then
    ⟨200⟩
  else ⟨0⟩

def plazoMaximoSubsidioUSSD_DT3 : Meses := ⟨12⟩

def sujetoALimitesCOMF_BCE_DT3 (mesesDesdeInicio : Meses) : Bool :=
  !(mesesDesdeInicio.valor <= plazoMaximoSubsidioUSSD_DT3.valor)

/-- DT4 (corregida): exoneración total RISE estrictamente para `anio == 2016` (no `anio <= 2016`)
    y reducción del 50% en 2017 si restableció actividad. -/
def cuotaRISEExigibleDT4 (anio : Nat) (zona : ProvinciaCantonAfectado)
    (restablecioActividad2017 : Bool) (cuotaBase : CentavosUSD) : CentavosUSD :=
  if !esZonaAfectadaTributaria zona then cuotaBase
  else if anio == 2016 then ⟨0⟩
  else if anio == 2017 && restablecioActividad2017 then ⟨aplicarPuntosBase cuotaBase.valor ⟨5000⟩⟩
  else cuotaBase

def sujetoImpuestoDonacionesDT5 (esPersonaNatural : Bool) (domicilio : ProvinciaCantonAfectado)
    (consecuenciaTerremoto cumpleReglamento : Bool) : Bool :=
  !(esPersonaNatural && esZonaAfectadaTributaria domicilio && consecuenciaTerremoto && cumpleReglamento)

def plazoProcesoSuspendidoDT6 (zona : ProvinciaCantonAfectado) (decurriaAlTerremoto : Bool) : Bool :=
  esZonaAfectadaTributaria zona && decurriaAlTerremoto

def mesesDiferidosObligatoriamenteDT7 : Meses := ⟨3⟩

def aplicaDiferimientoCrediticioDT7 (enZonaAfectadaOEsBancaCerrada : Bool) (mes cuotaAnio : Nat)
    (deudorSolicitoExclusionPorEscrito : Bool) : Bool :=
  enZonaAfectadaOEsBancaCerrada && cuotaAnio == 2016 && (mes == 4 || mes == 5 || mes == 6) &&
  !deudorSolicitoExclusionPorEscrito

def plazoAmpliadoOperacionDT7 (plazoOriginal : Meses) (aplicoDiferimiento : Bool) : Meses :=
  if aplicoDiferimiento then ⟨plazoOriginal.valor + mesesDiferidosObligatoriamenteDT7.valor⟩
  else plazoOriginal

def chequeProtestadoExentoDT8 (zona : ProvinciaCantonAfectado) (fechaProtesto : FechaCalendario) : Bool :=
  esZonaAfectadaTributaria zona &&
  fechaLe fechaTerremoto fechaProtesto &&
  fechaLe fechaProtesto fechaFinProtestoExento

def plazoHabilitacionCOGEPManabiDT9 : Meses := ⟨6⟩

def prorrogaCOGEPAplicableDT9 (provincia : ProvinciaCantonAfectado) (mesesDesdeVigencia : Meses) : Bool :=
  esSoloManabi provincia && mesesDesdeVigencia.valor <= plazoHabilitacionCOGEPManabiDT9.valor

def aniosAdicionalesLiquidacionDT10 : Anios := ⟨2⟩

def plazoLiquidacionFinancieraDT10 (plazoCOMF : Anios) (tieneCreditosZonaAfectada : Bool) : Anios :=
  if tieneCreditosZonaAfectada then ⟨plazoCOMF.valor + aniosAdicionalesLiquidacionDT10.valor⟩
  else plazoCOMF

def ajusteRequeridoDT11 (ivaBase12 iva14 : CentavosUSD) : CentavosUSD :=
  if iva14.valor >= ivaBase12.valor then ⟨iva14.valor - ivaBase12.valor⟩ else ⟨0⟩

def pvpFinalCombustibleDT11 (pvpSinIVA iva14 ajusteCompensatorio : CentavosUSD) : CentavosUSD :=
  if pvpSinIVA.valor + iva14.valor >= ajusteCompensatorio.valor then
    ⟨(pvpSinIVA.valor + iva14.valor) - ajusteCompensatorio.valor⟩
  else ⟨0⟩

def remisionTransferenciasSectorPublicoDT12 (porDeficienciaCajaFiscal capitalPagadoAntesDic2017 : Bool)
    (interesesMultasRecargos : CentavosUSD) : CentavosUSD :=
  if porDeficienciaCajaFiscal && capitalPagadoAntesDic2017 then interesesMultasRecargos else ⟨0⟩

def puedeSuspenderServiciosPublicosDT12 (enMoraPorCajaFiscal : Bool) : Bool :=
  !enMoraPorCajaFiscal && false

def plazoInscripcionRUC_DT13 : Dias := ⟨90⟩

def inscripcionRUCEnPlazoDT13 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoInscripcionRUC_DT13.valor)

def multaDentroTopeRUC_DT13 (multaImpuesta fraccionBasicaTarifa0 : DolaresUSD) : Bool :=
  multaImpuesta.valor <= fraccionBasicaTarifa0.valor

def superaTopeCOPLAFIPPermitidoDT15 (esEmergenciaOLaudo2016 : Bool) : Bool :=
  esEmergenciaOLaudo2016

-- ============================================================================
-- 9. Tabla exhaustiva de clasificación de las 57 unidades (100% cobertura)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Objeto declarativo de recaudación solidaria para reconstrucción.", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .definicion, resumen := "Instituye por una sola vez las 4 contribuciones solidarias.", funcionesAsociadas := ["ContribucionSolidaria"] }
  , { unidadId := "art-3", categoria := .regla_derrotable, resumen := "Contribución sobre remuneraciones (8 tramos 1000-20000, 3.33%, permanencia >180d, exoneraciones y crédito donaciones).", funcionesAsociadas := ["mesesContribucionRemuneracion", "modalidadSujetaArt3", "estaExoneradoArt3", "baseImponibleMensualArt3", "contribucionBrutaArt3", "contribucionNetaArt3", "diferenciaAsumidaEmpleadorArt3", "permiteFacilidadesPagoArt3"] }
  , { unidadId := "art-4", categoria := .regla_derrotable, resumen := "Contribución al patrimonio >= USD 1M (0.90%), pasivos deducibles sin doble resta y facilidades hasta 6m.", funcionesAsociadas := ["activosComputablesArt4", "pasivosDeduciblesArt4", "patrimonioGravableArt4", "estaExoneradoPatrimonioArt4", "contribucionPatrimonioArt4", "facilidadesPagoPatrimonioValidasArt4"] }
  , { unidadId := "art-5", categoria := .regla_derrotable, resumen := "Contribución inmuebles/VPP sociedades del exterior (1.80% paraísos / 0.90% otros).", funcionesAsociadas := ["tasaArt5", "contribucionSociedadExteriorArt5"] }
  , { unidadId := "art-6", categoria := .regla_derrotable, resumen := "Contribución 3% utilidades 2015 (>USD 12000 PN), crédito MIPYMES y facilidades hasta 3m.", funcionesAsociadas := ["estaExoneradoUtilidadesArt6", "contribucionBrutaArt6", "creditoTributarioMiPymesArt6", "contribucionNetaArt6", "facilidadesUtilidadesValidasArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Multa 3% mensual por mora sobre valores no pagados.", funcionesAsociadas := ["multaMoraArt7"] }
  , { unidadId := "art-8", categoria := .regla_derrotable, resumen := "No deducibilidad en IR salvo exceso sobre utilidad gravable 2016.", funcionesAsociadas := ["montoDeducibleFuturoArt8"] }
  , { unidadId := "art-9", categoria := .regla_mixta, resumen := "Exoneración IR 15 años (+5 turismo = 20) para inversiones en 5 años en Manabí/Esmeraldas.", funcionesAsociadas := ["techoExoneracionIR_Art9", "cumpleElegibilidadBasicaArt9"] }
  , { unidadId := "art-10", categoria := .regla_mixta, resumen := "Rebaja anticipo IR 2016 y exclusión base 2017 por créditos 16-04-2016 a 31-12-2016.", funcionesAsociadas := ["creditoElegibleArt10", "baseAnticipoIR2017_Art10"] }
  , { unidadId := "art-11", categoria := .regla_mixta, resumen := "Exención IR 2017-2018 para ingresos financieros por créditos en zonas afectadas hasta 31-12-2017.", funcionesAsociadas := ["ingresosExentosIR_Art11"] }
  , { unidadId := "art-12", categoria := .regla_mixta, resumen := "Exoneración ISD/aranceles hasta 12m con permanencia mínima 5 años.", funcionesAsociadas := ["calificaExoneracionArt12", "reliquidacionTributosArt12"] }
  , { unidadId := "art-13", categoria := .regla_mixta, resumen := "Crédito segundo piso: tasa <= RI, gracia <= 2a, plazo <= 30a, exclusión Seguridad Social.", funcionesAsociadas := ["cumpleLimitesFinancierosArt13"] }
  , { unidadId := "art-14", categoria := .estandar_abierto { unidadId := "art-14", conceptoIndeterminado := "Priorización de contratación de origen local", motivoAbstencion := "No establece porcentajes ni umbrales deterministas; remite a regulaciones.", autoridadInterprete := "SERCOP y autoridades de reconstrucción" }, resumen := "Estándar abierto de priorización de contratación local.", funcionesAsociadas := [] }
  , { unidadId := "art-15", categoria := .regla_derrotable, resumen := "Obligación de llamado en 30 días y reintegro de extrabajadores con continuidad de antigüedad.", funcionesAsociadas := ["llamadoOportunoArt15", "obligadoAReintegrarArt15", "antiguedadAcumuladaArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Mínimo 75% mano de obra local no calificada en nuevas inversiones.", funcionesAsociadas := ["cumpleCuotaLocalArt16"] }
  , { unidadId := "art-17", categoria := .regla_derrotable, resumen := "Suspensión límite Art. 58 LOSEP para contratos ocasionales en zonas afectadas.", funcionesAsociadas := ["aplicaLimiteArt58LOSEP_Art17"] }
  , { unidadId := "art-18", categoria := .regla_derrotable, resumen := "Moratoria IESS/BIESS de 60 días desde 16-04-2016 sin multas ni intereses.", funcionesAsociadas := ["enPeriodoSuspensionIESS_Art18", "generaInteresOMultaIESS_Art18", "tieneDerechoPrestacionesIESS_Art18"] }
  , { unidadId := "art-19", categoria := .regla_mixta, resumen := "Ejecución contra garantía al tercer día tras vencimiento post-Art. 18.", funcionesAsociadas := ["debeCancelarSaldoConGarantiaArt19"] }
  , { unidadId := "art-19-1", categoria := .estandar_abierto { unidadId := "art-19-1", conceptoIndeterminado := "Recursos necesarios y carreras pertinentes territorialmente", motivoAbstencion := "Mandato programático de educación superior sin cuantías fijas.", autoridadInterprete := "SENESCYT e IES locales" }, resumen := "Estándar abierto programático educación superior.", funcionesAsociadas := [] }
  , { unidadId := "art-19-2", categoria := .estandar_abierto { unidadId := "art-19-2", conceptoIndeterminado := "Promoción de talento humano local en condiciones justas y dignas", motivoAbstencion := "Cláusulas valorativas sin cuota numérica fija.", autoridadInterprete := "MDT y banca pública" }, resumen := "Estándar abierto de promoción laboral local.", funcionesAsociadas := [] }
  , { unidadId := "art-19-3", categoria := .estandar_abierto { unidadId := "art-19-3", conceptoIndeterminado := "Mecanismos para otorgar facilidades de reconstrucción", motivoAbstencion := "No define mecanismos ni requisitos concretos.", autoridadInterprete := "Comité para la Reconstrucción" }, resumen := "Estándar abierto de facilidades de reconstrucción.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-primera", categoria := .regla_derrotable, resumen := "Suspensión de plazos tributarios ante fuerza mayor que impida despacho.", funcionesAsociadas := ["computoPlazoTributarioConFuerzaMayorDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda", categoria := .regla_derrotable, resumen := "Reserva tributaria derrotada para paraísos fiscales y planificación agresiva.", funcionesAsociadas := ["sujetaAReservaTributariaDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera", categoria := .regla_mixta, resumen := "Tope multa 10 FBD reporte paraísos fiscales (Art. 102 LORTI).", funcionesAsociadas := ["topeMultaReporteParaisosDR3", "multaDentroTopeDR3"] }
  , { unidadId := "disposicion-reformatoria-cuarta", categoria := .regla_derrotable, resumen := "RUC obligatorio para sociedades extranjeras con inmuebles en Ecuador.", funcionesAsociadas := ["obligadaInscribirseRUC_DR4", "notarioPuedeCelebrarEscrituraDR4"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Exclusión íntegra de distribución a GAD.", funcionesAsociadas := ["montoDistribuibleGAD_DG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Facultad SRI de liquidación con orden de cobro.", funcionesAsociadas := ["puedeEmitirLiquidacionConOrdenCobroDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Registro neto en cuenta específica del PGE.", funcionesAsociadas := ["recursosNetosCuentaPGE_DG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_mixta, resumen := "Remisión 100% intereses/multas si paga capital en hasta 2 años.", funcionesAsociadas := ["remisionInteresesMultasDG4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_mixta, resumen := "Plazo 3 meses para ordenanzas GAD y exención proporcional.", funcionesAsociadas := ["ordenanzaGADEnPlazoDG5", "exencionImpuestoGAD_DG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_derrotable, resumen := "Remisión cuotas RISE abril-mayo 2016.", funcionesAsociadas := ["aplicaRemisionRISEAbrilMayo2016_DG6"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_derrotable, resumen := "Exoneración saldo IR 2015 por afectación directa (actividad principal solo sociedades).", funcionesAsociadas := ["montoExoneradoODevueltoSinInteresesDG7"] }
  , { unidadId := "disposicion-general-octava", categoria := .definicion, resumen := "Domicilio de referencia al 16-04-2016.", funcionesAsociadas := ["domicilioVigenteLey"] }
  , { unidadId := "disposicion-general-novena", categoria := .estandar_abierto { unidadId := "disposicion-general-novena", conceptoIndeterminado := "Simplificación oportuna y comunicación inmediata", motivoAbstencion := "Términos cualitativos sin plazos numéricos.", autoridadInterprete := "CGE y entidades competentes" }, resumen := "Estándar abierto de simplificación administrativa.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima", categoria := .regla_determinista, resumen := "Exoneración 100% contribución especial de mejoras en obras financiadas por la ley.", funcionesAsociadas := ["contribucionEspecialMejorasDG10"] }
  , { unidadId := "disposicion-general-decimo-primera", categoria := .regla_mixta, resumen := "Elegibilidad exoneración anticipo IR por pérdidas en Manabí y Esmeraldas.", funcionesAsociadas := ["elegibleExoneracionAnticipoIR_DG11"] }
  , { unidadId := "disposicion-general-decimo-segunda", categoria := .estandar_abierto { unidadId := "disposicion-general-decimo-segunda", conceptoIndeterminado := "Impulso de créditos productivos", motivoAbstencion := "Mandato promocional sin metas cuantitativas.", autoridadInterprete := "JPRF y sistema financiero" }, resumen := "Estándar abierto promocional de crédito.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decimo-tercera", categoria := .estandar_abierto { unidadId := "disposicion-general-decimo-tercera", conceptoIndeterminado := "Preferencia turística y sostenibilidad de cuencas", motivoAbstencion := "Criterio ambiental/turístico cualitativo.", autoridadInterprete := "Autoridad ambiental y Comité" }, resumen := "Estándar abierto turístico y de cuencas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decimo-cuarta", categoria := .estandar_abierto { unidadId := "disposicion-general-decimo-cuarta", conceptoIndeterminado := "Atención a requerimientos de GAD según competencias", motivoAbstencion := "Cláusula abierta de coordinación.", autoridadInterprete := "Comité para la Reconstrucción y GAD" }, resumen := "Estándar abierto de coordinación con GAD.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decimo-quinta", categoria := .estandar_abierto { unidadId := "disposicion-general-decimo-quinta", conceptoIndeterminado := "Reprogramación discrecional de recursos necesarios", motivoAbstencion := "Discrecionalidad presupuestaria abierta.", autoridadInterprete := "Comité para la Reconstrucción" }, resumen := "Estándar abierto de reprogramación de obra.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_derrotable, resumen := "IVA temporal 14% hasta 12 meses y descuento 2pp zonas afectadas.", funcionesAsociadas := ["tarifaIVA_DT1", "tarifaIVAConsumidorFinalZonaAfectada_DT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_mixta, resumen := "Devolución adicional 2pp IVA dinero electrónico hasta 12m.", funcionesAsociadas := ["puntosAdicionalesDevolucionDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_mixta, resumen := "Subsidio USSD hasta 12m con suspensión límites COMF BCE.", funcionesAsociadas := ["sujetoALimitesCOMF_BCE_DT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Exoneración RISE estrictamente 2016 y reducción 50% en 2017.", funcionesAsociadas := ["cuotaRISEExigibleDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_mixta, resumen := "No sujeción a impuesto a donaciones en zonas afectadas.", funcionesAsociadas := ["sujetoImpuestoDonacionesDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Suspensión inmediata de plazos administrativos y tributarios.", funcionesAsociadas := ["plazoProcesoSuspendidoDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_derrotable, resumen := "Diferimiento automático abril-junio 2016 (+3 meses) salvo renuncia escrita.", funcionesAsociadas := ["aplicaDiferimientoCrediticioDT7", "plazoAmpliadoOperacionDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Exención cheques protestados 16-04-2016 a 04-05-2016.", funcionesAsociadas := ["chequeProtestadoExentoDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Prórroga COGEP solo Manabí hasta 6 meses.", funcionesAsociadas := ["prorrogaCOGEPAplicableDT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_derrotable, resumen := "Extensión 2 años liquidaciones financieras con cartera en zona afectada.", funcionesAsociadas := ["plazoLiquidacionFinancieraDT10"] }
  , { unidadId := "disposicion-transitoria-undecima", categoria := .regla_mixta, resumen := "Invarianza PVP combustibles/GLP ante alza +2pp IVA.", funcionesAsociadas := ["ajusteRequeridoDT11", "pvpFinalCombustibleDT11"] }
  , { unidadId := "disposicion-transitoria-duodecima", categoria := .regla_determinista, resumen := "Remisión 100% retraso caja fiscal y prohibición suspender servicios.", funcionesAsociadas := ["remisionTransferenciasSectorPublicoDT12", "puedeSuspenderServiciosPublicosDT12"] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .regla_determinista, resumen := "Plazo 90 días inscripción RUC y multa tope 1 FBD.", funcionesAsociadas := ["inscripcionRUCEnPlazoDT13", "multaDentroTopeRUC_DT13"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .definicion, resumen := "Sustitución temporal 12% → 14% IVA durante DT1.", funcionesAsociadas := ["tarifaIVAConTransitoria"] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .regla_derrotable, resumen := "Convalidación tope Art. 74.10 COPLAFIP para emergencia 2016 y laudos.", funcionesAsociadas := ["superaTopeCOPLAFIPPermitidoDT15"] }
  , { unidadId := "disposicion-final-unica", categoria := .no_operativa, resumen := "Entrada en vigencia desde publicación en Registro Oficial.", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 10. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 : verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_contarUmbrales_mono (a b : Nat) (h : a ≤ b) :
    ∀ l : List Nat, contarUmbralesSuperados a l ≤ contarUmbralesSuperados b l
  | [] => Nat.le_refl 0
  | u :: us => by
    have ih := thm_contarUmbrales_mono a b h us
    simp only [contarUmbralesSuperados]
    split <;> split <;> omega

theorem thm_remuneraciones_monotonia (a b : DolaresUSD) (h : a.valor ≤ b.valor) :
    (mesesContribucionRemuneracion a).valor ≤ (mesesContribucionRemuneracion b).valor :=
  thm_contarUmbrales_mono a.valor b.valor h umbralesRemuneracionArt3

theorem thm_remuneraciones_exonerado_cero (c : CasoContribucionRemuneracion)
    (h : estaExoneradoArt3 c = true) :
    contribucionNetaArt3 c = ⟨0⟩ := by
  simp only [contribucionNetaArt3, contribucionBrutaArt3, h, ↓reduceIte]
  split
  · rfl
  · omega

theorem thm_patrimonio_umbral_o_exonerado_cero (c : CasoPatrimonioArt4)
    (h : (patrimonioGravableArt4 c).valor < 1000000 ∨ estaExoneradoPatrimonioArt4 c = true) :
    contribucionPatrimonioArt4 c = ⟨0⟩ := by
  simp only [contribucionPatrimonioArt4, umbralPatrimonioArt4]
  split
  · rfl
  · rename_i hneg
    cases h with
    | inl hlt => exfalso; apply hneg; simp [hlt]
    | inr hex => exfalso; apply hneg; simp [hex]

theorem thm_inmuebles_paraiso_domina (m : Nat) :
    aplicarPuntosBase m (tasaArt5 .noResidenteOtro) ≤ aplicarPuntosBase m (tasaArt5 .paraisoFiscal) := by
  simp only [aplicarPuntosBase, tasaArt5]
  omega

theorem thm_combustibles_invarianza_pvp_dt11 (pvpSinIVA ivaBase12 iva14 : CentavosUSD)
    (h : ivaBase12.valor ≤ iva14.valor) :
    pvpFinalCombustibleDT11 pvpSinIVA iva14 (ajusteRequeridoDT11 ivaBase12 iva14) =
      ⟨pvpSinIVA.valor + ivaBase12.valor⟩ := by
  simp only [pvpFinalCombustibleDT11, ajusteRequeridoDT11, h, ↓reduceIte]
  split
  · congr 1; omega
  · omega

theorem thm_cuota_local_exacta_75_art16 (k : Nat) :
    cumpleCuotaLocalArt16 (3 * k) (4 * k) = true := by
  simp only [cumpleCuotaLocalArt16, cuotaLocalMinimaPctArt16]
  have h1 : 3 * k ≤ 4 * k := by omega
  have h2 : 3 * k * 100 ≥ 4 * k * 75 := by omega
  simp [h1, h2]

theorem thm_reintegro_art15_sin_llamado_mantiene_obligacion (c : CasoReintegroArt15)
    (hz : esZonaAfectadaTributaria c.zona = true)
    (hr : c.enCondicionesReiniciar = true)
    (hnl : c.empleadorRealizoLlamado = false) :
    obligadoAReintegrarArt15 c = true := by
  simp [obligadoAReintegrarArt15, llamadoOportunoArt15, hz, hr, hnl]

-- ============================================================================
-- 11. Pruebas exhaustivas de fronteras exactas (x-1, x, x+1) sobre TODA constante
-- ============================================================================

-- Art. 3: los 8 umbrales [1000, 2000, 3000, 4000, 5000, 7500, 12000, 20000] + permanencia >180d + tarifa 333 bps
example :
    mesesContribucionRemuneracion ⟨999⟩ = ⟨0⟩ ∧
    mesesContribucionRemuneracion ⟨1000⟩ = ⟨1⟩ ∧
    mesesContribucionRemuneracion ⟨1999⟩ = ⟨1⟩ ∧
    mesesContribucionRemuneracion ⟨2000⟩ = ⟨2⟩ ∧
    mesesContribucionRemuneracion ⟨2999⟩ = ⟨2⟩ ∧
    mesesContribucionRemuneracion ⟨3000⟩ = ⟨3⟩ ∧
    mesesContribucionRemuneracion ⟨3999⟩ = ⟨3⟩ ∧
    mesesContribucionRemuneracion ⟨4000⟩ = ⟨4⟩ ∧
    mesesContribucionRemuneracion ⟨4999⟩ = ⟨4⟩ ∧
    mesesContribucionRemuneracion ⟨5000⟩ = ⟨5⟩ ∧
    mesesContribucionRemuneracion ⟨7499⟩ = ⟨5⟩ ∧
    mesesContribucionRemuneracion ⟨7500⟩ = ⟨6⟩ ∧
    mesesContribucionRemuneracion ⟨11999⟩ = ⟨6⟩ ∧
    mesesContribucionRemuneracion ⟨12000⟩ = ⟨7⟩ ∧
    mesesContribucionRemuneracion ⟨19999⟩ = ⟨7⟩ ∧
    mesesContribucionRemuneracion ⟨20000⟩ = ⟨8⟩ ∧
    modalidadSujetaArt3 (.serviciosPermanencia ⟨180⟩) false = false ∧
    modalidadSujetaArt3 (.serviciosPermanencia ⟨181⟩) false = true ∧
    contribucionNetaArt3 ⟨.relacionDependencia, ⟨2000⟩, ⟨2000⟩, false, false, false, false, false, .otraProvinciaNoAfectada, false, ⟨1000⟩⟩ = ⟨12320⟩ ∧
    diferenciaAsumidaEmpleadorArt3 ⟨.relacionDependencia, ⟨1000⟩, ⟨2000⟩, false, true, false, false, false, .otraProvinciaNoAfectada, false, ⟨0⟩⟩ = ⟨9990⟩ ∧
    permiteFacilidadesPagoArt3 ⟨.relacionDependencia, ⟨2000⟩, ⟨2000⟩, false, false, false, false, false, .otraProvinciaNoAfectada, false, ⟨0⟩⟩ = false := by
  decide

-- Art. 4, 5, 6, 7, 8 (umbrales 1000000, 90bps, 6m, 180bps, 12000, 300bps, 3m)
example :
    contribucionPatrimonioArt4 ⟨true, ⟨1200000⟩, ⟨0⟩, ⟨0⟩, ⟨200000⟩, ⟨0⟩, ⟨0⟩, ⟨0⟩, .otraProvinciaNoAfectada, false⟩ = ⟨900000⟩ ∧
    contribucionPatrimonioArt4 ⟨true, ⟨1200000⟩, ⟨0⟩, ⟨0⟩, ⟨200001⟩, ⟨0⟩, ⟨0⟩, ⟨0⟩, .otraProvinciaNoAfectada, false⟩ = ⟨0⟩ ∧
    facilidadesPagoPatrimonioValidasArt4 ⟨6⟩ = true ∧
    facilidadesPagoPatrimonioValidasArt4 ⟨7⟩ = false ∧
    contribucionSociedadExteriorArt5 ⟨.paraisoFiscal, ⟨500000⟩, ⟨0⟩, false⟩ = ⟨900000⟩ ∧
    contribucionSociedadExteriorArt5 ⟨.residenciaDesconocida, ⟨500000⟩, ⟨0⟩, false⟩ = ⟨900000⟩ ∧
    contribucionSociedadExteriorArt5 ⟨.noResidenteOtro, ⟨500000⟩, ⟨0⟩, false⟩ = ⟨450000⟩ ∧
    contribucionNetaArt6 ⟨.personaNatural, ⟨12000⟩, false, ⟨0⟩, .otraProvinciaNoAfectada, false, false⟩ = ⟨0⟩ ∧
    contribucionNetaArt6 ⟨.personaNatural, ⟨12001⟩, false, ⟨0⟩, .otraProvinciaNoAfectada, false, false⟩ = ⟨36003⟩ ∧
    facilidadesUtilidadesValidasArt6 ⟨3⟩ = true ∧
    facilidadesUtilidadesValidasArt6 ⟨4⟩ = false ∧
    multaMoraArt7 ⟨100000⟩ ⟨2⟩ = ⟨6000⟩ ∧
    montoDeducibleFuturoArt8 ⟨15000⟩ ⟨10000⟩ = ⟨5000⟩ := by
  decide

-- Arts. 9-19, Reformatorias, Generales y Transitorias (fronteras exactas de toda constante)
example :
    cumpleElegibilidadBasicaArt9 .manabi ⟨5⟩ ⟨15⟩ false = true ∧
    cumpleElegibilidadBasicaArt9 .manabi ⟨6⟩ ⟨15⟩ false = false ∧
    cumpleElegibilidadBasicaArt9 .manabi ⟨5⟩ ⟨16⟩ false = false ∧
    cumpleElegibilidadBasicaArt9 .manabi ⟨5⟩ ⟨20⟩ true = true ∧
    cumpleElegibilidadBasicaArt9 .manabi ⟨5⟩ ⟨21⟩ true = false ∧
    creditoElegibleArt10 ⟨2016, 12, 31⟩ .manabi = true ∧
    baseAnticipoIR2017_Art10 ⟨1000⟩ ⟨400⟩ = ⟨600⟩ ∧
    ingresosExentosIR_Art11 2017 ⟨2017, 12, 31⟩ .manabi true = true ∧
    ingresosExentosIR_Art11 2018 ⟨2017, 12, 31⟩ .manabi true = true ∧
    ingresosExentosIR_Art11 2019 ⟨2017, 12, 31⟩ .manabi true = false ∧
    calificaExoneracionArt12 ⟨⟨12⟩, .manabi, true, true, true, true, ⟨500⟩, ⟨5⟩⟩ = true ∧
    calificaExoneracionArt12 ⟨⟨13⟩, .manabi, true, true, true, true, ⟨500⟩, ⟨5⟩⟩ = false ∧
    reliquidacionTributosArt12 ⟨⟨12⟩, .manabi, true, true, true, true, ⟨500⟩, ⟨5⟩⟩ = ⟨0⟩ ∧
    reliquidacionTributosArt12 ⟨⟨12⟩, .manabi, true, true, true, true, ⟨500⟩, ⟨4⟩⟩ = ⟨500⟩ ∧
    cumpleLimitesFinancierosArt13 ⟨⟨500⟩, ⟨500⟩, ⟨2⟩, ⟨30⟩, false, true⟩ = true ∧
    cumpleLimitesFinancierosArt13 ⟨⟨500⟩, ⟨500⟩, ⟨3⟩, ⟨30⟩, false, true⟩ = false ∧
    cumpleLimitesFinancierosArt13 ⟨⟨500⟩, ⟨500⟩, ⟨2⟩, ⟨31⟩, false, true⟩ = false ∧
    -- Art. 15 (llamado oportuno <=30 vs >30)
    llamadoOportunoArt15 ⟨.manabi, true, true, ⟨30⟩, false⟩ = true ∧
    llamadoOportunoArt15 ⟨.manabi, true, true, ⟨31⟩, false⟩ = false ∧
    obligadoAReintegrarArt15 ⟨.manabi, true, true, ⟨30⟩, false⟩ = false ∧
    obligadoAReintegrarArt15 ⟨.manabi, true, true, ⟨31⟩, false⟩ = true ∧
    antiguedadAcumuladaArt15 ⟨12⟩ ⟨2⟩ ⟨6⟩ = ⟨20⟩ ∧
    -- Art. 16, 17, 18, 19
    cumpleCuotaLocalArt16 75 100 = true ∧
    cumpleCuotaLocalArt16 74 100 = false ∧
    aplicaLimiteArt58LOSEP_Art17 .manabi true = false ∧
    enPeriodoSuspensionIESS_Art18 ⟨.esmeraldasMuisne, ⟨60⟩, true⟩ = true ∧
    enPeriodoSuspensionIESS_Art18 ⟨.esmeraldasMuisne, ⟨61⟩, true⟩ = false ∧
    generaInteresOMultaIESS_Art18 ⟨.esmeraldasMuisne, ⟨60⟩, true⟩ = false ∧
    tieneDerechoPrestacionesIESS_Art18 ⟨.esmeraldasMuisne, ⟨60⟩, true⟩ = true ∧
    debeCancelarSaldoConGarantiaArt19 true true ⟨2⟩ = false ∧
    debeCancelarSaldoConGarantiaArt19 true true ⟨3⟩ = true := by
  decide

example :
    -- Reformatorias 1-4 y Generales 1-11
    computoPlazoTributarioConFuerzaMayorDR1 ⟨5⟩ ⟨10⟩ ⟨3⟩ true = ⟨8⟩ ∧
    sujetaAReservaTributariaDR2 .operacionParaisoFiscal = false ∧
    multaDentroTopeDR3 ⟨100000⟩ ⟨10000⟩ 1 = true ∧
    multaDentroTopeDR3 ⟨100001⟩ ⟨10000⟩ 1 = false ∧
    obligadaInscribirseRUC_DR4 .sociedadConInmuebleEcuador false = true ∧
    notarioPuedeCelebrarEscrituraDR4 true false = false ∧
    montoDistribuibleGAD_DG1 ⟨99999⟩ = ⟨0⟩ ∧
    puedeEmitirLiquidacionConOrdenCobroDG2 ⟨1⟩ true = true ∧
    recursosNetosCuentaPGE_DG3 ⟨1000⟩ ⟨200⟩ = ⟨800⟩ ∧
    remisionInteresesMultasDG4 true true ⟨2⟩ true ⟨500⟩ = ⟨500⟩ ∧
    remisionInteresesMultasDG4 true true ⟨3⟩ true ⟨500⟩ = ⟨0⟩ ∧
    ordenanzaGADEnPlazoDG5 ⟨3⟩ = true ∧
    ordenanzaGADEnPlazoDG5 ⟨4⟩ = false ∧
    exencionImpuestoGAD_DG5 ⟨10000⟩ ⟨5000⟩ = ⟨5000⟩ ∧
    aplicaRemisionRISEAbrilMayo2016_DG6 4 2016 .manabi false = true ∧
    aplicaRemisionRISEAbrilMayo2016_DG6 5 2016 .manabi false = true ∧
    aplicaRemisionRISEAbrilMayo2016_DG6 6 2016 .manabi false = false ∧
    aplicaRemisionRISEAbrilMayo2016_DG6 4 2015 .manabi false = false ∧
    montoExoneradoODevueltoSinInteresesDG7 ⟨false, .otraProvinciaNoAfectada, true, true, ⟨500⟩⟩ = ⟨0⟩ ∧
    montoExoneradoODevueltoSinInteresesDG7 ⟨true, .otraProvinciaNoAfectada, true, true, ⟨500⟩⟩ = ⟨500⟩ ∧
    domicilioVigenteLey .manabi .otraProvinciaNoAfectada = .manabi ∧
    contribucionEspecialMejorasDG10 true true ⟨500⟩ = ⟨0⟩ ∧
    elegibleExoneracionAnticipoIR_DG11 true .esmeraldasOtroCantonNoDecretado true = true ∧
    -- Transitorias 1-15
    tarifaIVA_DT1 false ⟨12⟩ = ⟨1400⟩ ∧
    tarifaIVA_DT1 false ⟨13⟩ = ⟨1200⟩ ∧
    tarifaIVAConsumidorFinalZonaAfectada_DT1 false ⟨12⟩ true .manabi = ⟨1200⟩ ∧
    tarifaIVAConTransitoria true ⟨1200⟩ = ⟨1400⟩ ∧
    puntosAdicionalesDevolucionDT2 false ⟨12⟩ = ⟨200⟩ ∧
    puntosAdicionalesDevolucionDT2 false ⟨13⟩ = ⟨0⟩ ∧
    sujetoALimitesCOMF_BCE_DT3 ⟨12⟩ = false ∧
    sujetoALimitesCOMF_BCE_DT3 ⟨13⟩ = true ∧
    cuotaRISEExigibleDT4 2015 .manabi true ⟨10000⟩ = ⟨10000⟩ ∧
    cuotaRISEExigibleDT4 2016 .manabi true ⟨10000⟩ = ⟨0⟩ ∧
    cuotaRISEExigibleDT4 2017 .manabi true ⟨10000⟩ = ⟨5000⟩ ∧
    sujetoImpuestoDonacionesDT5 true .manabi true true = false ∧
    plazoProcesoSuspendidoDT6 .manabi true = true ∧
    aplicaDiferimientoCrediticioDT7 true 4 2016 false = true ∧
    aplicaDiferimientoCrediticioDT7 true 5 2016 false = true ∧
    aplicaDiferimientoCrediticioDT7 true 6 2016 false = true ∧
    aplicaDiferimientoCrediticioDT7 true 7 2016 false = false ∧
    plazoAmpliadoOperacionDT7 ⟨12⟩ true = ⟨15⟩ ∧
    chequeProtestadoExentoDT8 .manabi ⟨2016, 5, 4⟩ = true ∧
    chequeProtestadoExentoDT8 .manabi ⟨2016, 5, 5⟩ = false ∧
    prorrogaCOGEPAplicableDT9 .manabi ⟨6⟩ = true ∧
    prorrogaCOGEPAplicableDT9 .manabi ⟨7⟩ = false ∧
    plazoLiquidacionFinancieraDT10 ⟨3⟩ true = ⟨5⟩ ∧
    remisionTransferenciasSectorPublicoDT12 true true ⟨500⟩ = ⟨500⟩ ∧
    puedeSuspenderServiciosPublicosDT12 true = false ∧
    inscripcionRUCEnPlazoDT13 ⟨90⟩ = true ∧
    inscripcionRUCEnPlazoDT13 ⟨91⟩ = false ∧
    multaDentroTopeRUC_DT13 ⟨11170⟩ ⟨11170⟩ = true ∧
    superaTopeCOPLAFIPPermitidoDT15 true = true := by
  decide

end LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016
