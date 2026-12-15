import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COIP.Bloque04

Formalización granular integral de las 102 unidades del Bloque04 del
**Código Orgánico Integral Penal (COIP)** (`codigo-organico-integral-penal`, Arts. 307–404):
- Libro I, Título IV, Capítulo V (cont.): Delitos económicos, financieros, bursátiles, de
  lavado de activos, corrupción privada, fe pública y delitos electorales (Arts. 307–335)
- Libro I, Título IV, Capítulo VI: Delitos contra la estructura del Estado constitucional
  (rebelión, sedición, sabotaje, traición a la patria, espionaje, deserción, tenencia y
  porte de armas de uso civil y privativo, tráfico de armas, uso indebido de uniformes,
  instigación, incendio, apología, Arts. 336–365)
- Libro I, Título IV, Capítulo VII: Terrorismo y su financiación (Arts. 366–367)
- Libro I, Título IV, Capítulo VIII: Delincuencia organizada y asociación ilícita,
  reclutamiento de NNA y adultos, pertenencia funcional y sumergibles (Arts. 369–370.1)
- Libro I, Título IV, Capítulo IX: Infracciones y contravenciones de tránsito (Arts. 371–392)
- Libro I, Título IV, Capítulo X: Contravenciones penales y deportivas (Arts. 393–397)
- Libro II, Título I: Jurisdicción y competencia en materia penal (Arts. 398–404).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COIP.Bloque04

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-integral-penal"
def codigoPadre : String := "COIP"
def bloqueId : String := "Bloque04"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-307", "art-308", "art-309", "art-310", "art-311", "art-312", "art-313", "art-314"
  , "art-315", "art-316", "art-317", "art-319", "art-320", "art-320-1", "art-321", "art-322"
  , "art-323", "art-324", "art-325", "art-326", "art-327", "art-328", "art-328-1", "art-329"
  , "art-330", "art-331", "art-332", "art-333", "art-334", "art-335", "art-336", "art-337"
  , "art-338", "art-339", "art-340", "art-341", "art-342", "art-343", "art-344", "art-345"
  , "art-346", "art-347", "art-348", "art-349", "art-350", "art-351", "art-352", "art-353"
  , "art-354", "art-355", "art-356", "art-357", "art-358", "art-360", "art-360-1", "art-361"
  , "art-362", "art-362-1", "art-362-2", "art-363", "art-364", "art-365", "art-366", "art-367"
  , "art-369", "art-369-1", "art-369-2", "art-369-3", "art-369-4", "art-370", "art-370-1", "art-371"
  , "art-372", "art-373", "art-374", "art-375", "art-376", "art-377", "art-378", "art-379"
  , "art-380", "art-381", "art-382", "art-384", "art-385", "art-388", "art-389", "art-390"
  , "art-391", "art-392", "art-393", "art-394", "art-395", "art-396", "art-397", "art-398"
  , "art-399", "art-400", "art-401", "art-402", "art-403", "art-404"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Rango tipado de sanción penal en su unidad legal exacta. -/
inductive RangoPena where
  | exento
  | dias (minimo maximo : Dias)
  | meses (minimo maximo : Meses)
  | anios (minimo maximo : Anios)
  | trabajoComunitario (minimo maximo : Horas)
  deriving DecidableEq, Repr, BEq

/-- Rango de multa en Salarios Básicos Unificados (SBU). -/
structure RangoMultaSBU where
  minimo : SBU
  maximo : SBU
  deriving DecidableEq, Repr, BEq

/-- Sanción aplicable a persona jurídica en delitos financieros y económicos. -/
inductive SancionPersonaJuridica where
  | ninguna
  | extincion
  | multaSola (multa : RangoMultaSBU)
  | multaYClausuraDefinitiva (multa : RangoMultaSBU)
  | multaYExtincion (multa : RangoMultaSBU)
  | multaYDisolucionLiquidacion (multa : RangoMultaSBU)
  deriving DecidableEq, Repr, BEq

/-- Modalidad de sedición militar o policial (Art. 342). -/
inductive ModalidadSedicionArt342 where
  | alzamientoConArmas
  | incitacion
  | apologiaONoEvitar
  deriving DecidableEq, Repr, BEq

/-- Nivel de gravedad en tráfico ilícito de armas (Art. 362). -/
inductive ModalidadTraficoArmasArt362 where
  | baseSinAutorizacion
  | patrocinioODireccion
  | quimicaBiologicaNuclearOConflictoBelico
  deriving DecidableEq, Repr, BEq

/-- Modalidad de terrorismo (Art. 366). -/
inductive ModalidadTerrorismoArt366 where
  | base
  | numeral1a9
  | conMuerte
  deriving DecidableEq, Repr, BEq

/-- Rol dentro de un grupo de delincuencia organizada (Art. 369). -/
inductive RolGDOArt369 where
  | integranteConstituyente
  | direccionMandoOFinanciamiento
  | colaboradorExterno
  deriving DecidableEq, Repr, BEq

/-- Resultado de infracción de tránsito con sanciones accesorias y puntos. -/
structure SancionTransito where
  penaPrivativa : RangoPena
  multaSBU : SBU
  multaBpsSBU : PuntosBase
  reduccionPuntos : Nat
  suspensionLicenciaMeses : Meses
  suspensionLicenciaDias : Dias
  revocatoriaDefinitiva : Bool
  retencionVehiculoHoras : Horas
  deriving DecidableEq, Repr, BEq

/-- Órgano competente determinado conforme las reglas del Art. 404. -/
inductive CompetenciaPenalArt404 where
  | juezLugarInfraccion
  | juezLugarConsumacion
  | juezAprehension
  | juezDomicilioProcesado
  | juezCapitalRepublica
  | corteProvincial
  | corteNacional
  | sinFueroViolenciaFamiliar
  deriving DecidableEq, Repr, BEq

/-- Fija el rango al máximo legal. -/
def fijarMaximoRango (r : RangoPena) : RangoPena :=
  match r with
  | .exento => .exento
  | .dias _ maxD => .dias maxD maxD
  | .meses _ maxM => .meses maxM maxM
  | .anios _ maxA => .anios maxA maxA
  | .trabajoComunitario _ maxH => .trabajoComunitario maxH maxH

/-- Incrementa el máximo del rango en un tercio de forma exacta (años convertidos a meses). -/
def aumentarMaximoUnTercio (r : RangoPena) : RangoPena :=
  match r with
  | .exento => .exento
  | .dias _ maxD =>
      let m := maxD.valor + maxD.valor / 3
      .dias ⟨m⟩ ⟨m⟩
  | .meses _ maxM =>
      let m := maxM.valor + maxM.valor / 3
      .meses ⟨m⟩ ⟨m⟩
  | .anios _ maxA =>
      let m := maxA.valor * 16
      .meses ⟨m⟩ ⟨m⟩
  | .trabajoComunitario _ maxH =>
      let m := maxH.valor + maxH.valor / 3
      .trabajoComunitario ⟨m⟩ ⟨m⟩

-- ============================================================================
-- 2. Funciones ejecutables por artículo o grupo estrecho
-- ============================================================================

/-- Art. 307: pánico económico (`5`–`7` años). -/
def penaPanicoEconomicoArt307 (causaDanoEconomicoAlteraPrecios : Bool) : RangoPena :=
  if causaDanoEconomicoAlteraPrecios then .anios ⟨5⟩ ⟨7⟩ else .exento

/-- Art. 308: agiotaje, incumplimiento de precio mínimo de sustentación y comercio justo (`1`–`3` años). -/
def penaAgiotajeYComercioJustoArt308 (incurreEnCausal1a4 : Bool) : RangoPena :=
  if incurreEnCausal1a4 then .anios ⟨1⟩ ⟨3⟩ else .exento

/-- Art. 309: usura (`5`–`7` años; `7`–`10` años si perjuicio se extiende a más de `5` personas). -/
def umbralPersonasAgravanteUsuraArt309 : Nat := 5

def penaUsuraArt309 (personasPerjudicadas : Nat) : RangoPena :=
  if personasPerjudicadas == 0 then .exento
  else if personasPerjudicadas > umbralPersonasAgravanteUsuraArt309 then .anios ⟨7⟩ ⟨10⟩
  else .anios ⟨5⟩ ⟨7⟩

/-- Art. 310: divulgación de información financiera reservada (`3`–`5` años). -/
def penaDivulgacionInfoFinancieraReservadaArt310 (generaCondicionesDesfavorables : Bool) : RangoPena :=
  if generaCondicionesDesfavorables then .anios ⟨3⟩ ⟨5⟩ else .exento

/-- Art. 311: ocultamiento de información económica o financiera en captación masiva (`3`–`5` años). -/
def penaOcultamientoInfoFinancieraArt311 (ocultaObligado : Bool) : RangoPena :=
  if ocultaObligado then .anios ⟨3⟩ ⟨5⟩ else .exento

/-- Art. 312: falsedad documental o informativa en el mercado de valores (`3`–`5` años). -/
def penaFalsedadMercadoValoresArt312 (daInfoFalsaOFraudulenta : Bool) : RangoPena :=
  if daInfoFalsaOFraudulenta then .anios ⟨3⟩ ⟨5⟩ else .exento

/-- Art. 313: defraudaciones bursátiles (`3`–`5` años; num 7 salvo autorización previa y expresa). -/
def penaDefraudacionesBursatilesArt313
    (conductaNumeral1a8 esNumeral7ConAutorizacionExpresa : Bool) : RangoPena :=
  if !conductaNumeral1a8 || esNumeral7ConAutorizacionExpresa then .exento
  else .anios ⟨3⟩ ⟨5⟩

/-- Art. 314: falsedades e irregularidades en el Registro del Mercado de Valores (`3`–`5`, `7`–`10` servidor). -/
def penaFalsedadesRegistroValoresArt314 (esNumeral1PorServidorPublico : Bool) : RangoPena :=
  if esNumeral1PorServidorPublico then .anios ⟨7⟩ ⟨10⟩ else .anios ⟨3⟩ ⟨5⟩

/-- Art. 315: autorización de contratos de seguro/reaseguro con déficit de margen de solvencia (`3`–`5` años). -/
def penaDeficitSolvenciaSegurosArt315 (autorizaConDeficitSolvencia : Bool) : RangoPena :=
  if autorizaConDeficitSolvencia then .anios ⟨3⟩ ⟨5⟩ else .exento

/-- Art. 316: operaciones de seguros sin autorización o cobro de falsos siniestros (`1`–`3` años). -/
def penaSegurosIlicitosArt316 (sinAutorizacionOFalsoSiniestro : Bool) : RangoPena :=
  if sinAutorizacionOFalsoSiniestro then .anios ⟨1⟩ ⟨3⟩ else .exento

/-- Art. 317: lavado de activos (tramos `< 100`, `>= 100`, `> 200` SBU; agravantes; multa `5x` monto). -/
def umbralBajoLavadoSBUArt317 : SBU := ⟨100⟩
def umbralAltoLavadoSBUArt317 : SBU := ⟨200⟩
def factorMultaLavadoArt317 : Nat := 5

def sancionLavadoActivosArt317
    (montoActivos : SBU)
    (conAsociacionMedianteSociedades conInstitucionPublicaODignidad : Bool)
    (conAsociacionSinSociedades conInstitucionFinancieraOSeguros : Bool)
    (operacionesCambioComercioExteriorOMercancias : Bool) : RangoPena × SBU :=
  let base : RangoPena :=
    if montoActivos.cantidad > umbralAltoLavadoSBUArt317.cantidad
        || conAsociacionMedianteSociedades || conInstitucionPublicaODignidad then
      .anios ⟨19⟩ ⟨22⟩
    else if montoActivos.cantidad ≥ umbralBajoLavadoSBUArt317.cantidad
        || conAsociacionSinSociedades || conInstitucionFinancieraOSeguros then
      .anios ⟨10⟩ ⟨13⟩
    else
      .anios ⟨5⟩ ⟨7⟩
  let pena := if operacionesCambioComercioExteriorOMercancias then fijarMaximoRango base else base
  (pena, ⟨montoActivos.cantidad * factorMultaLavadoArt317⟩)

def penaLavadoSinAsociacionArt317 (sinAsociacionParaDelinquir : Bool) : RangoPena :=
  if sinAsociacionParaDelinquir then .anios ⟨7⟩ ⟨10⟩ else .anios ⟨10⟩ ⟨13⟩

/-- Art. 319: omisión de control de prevención de lavado de activos (`6` a `12` meses). -/
def penaOmisionControlLavadoArt319 (trabajadorEncargadoOmiteControl : Bool) : RangoPena :=
  if trabajadorEncargadoOmiteControl then .meses ⟨6⟩ ⟨12⟩ else .exento

/-- Art. 320: simulación de exportaciones o importaciones para subvenciones o incentivos (`3`–`5` años). -/
def penaSimulacionComercioExteriorArt320 (ficticiaODestinoDiferente : Bool) : RangoPena :=
  if ficticiaODestinoDiferente then .anios ⟨3⟩ ⟨5⟩ else .exento

/-- Art. 320.1: actos de corrupción en el sector privado (`5`–`7` o `7`–`10` años, `500`–`1000` SBU). -/
def sancionCorrupcionPrivadaArt320_1
    (ejecutaOmiteOSeApropia beneficioTerceroEmergenciaOSectorPublico : Bool) : RangoPena × RangoMultaSBU :=
  let base : RangoPena := if ejecutaOmiteOSeApropia then .anios ⟨7⟩ ⟨10⟩ else .anios ⟨5⟩ ⟨7⟩
  let pena := if beneficioTerceroEmergenciaOSectorPublico then fijarMaximoRango base else base
  (pena, { minimo := ⟨500⟩, maximo := ⟨1000⟩ })

def sancionJuridicaCorrupcionPrivadaArt320_1 (soloBeneficioNaturalOTerceroAjeno : Bool) : SancionPersonaJuridica :=
  if soloBeneficioNaturalOTerceroAjeno then .ninguna
  else .multaYDisolucionLiquidacion { minimo := ⟨500⟩, maximo := ⟨1000⟩ }

/-- Art. 321: alza injustificada de productos sujetos a precio oficial (`15` a `30` días). -/
def penaAlzaPrecioOficialArt321 (incrementoSinAutorizacion : Bool) : RangoPena :=
  if incrementoSinAutorizacion then .dias ⟨15⟩ ⟨30⟩ else .exento

/-- Art. 322: pánico financiero mediante noticias falsas (`5`–`7` años). -/
def penaPanicoFinancieroArt322 (provocaRetiroMasivoYPeligroOCierre : Bool) : RangoPena :=
  if provocaRetiroMasivoYPeligroOCierre then .anios ⟨5⟩ ⟨7⟩ else .exento

/-- Art. 323: captación ilegal de dinero (`5`–`7` años) y operaciones cambiarias sin autorización (`3`–`5` años). -/
def penaCaptacionIlegalOCambiariaArt323 (esCaptacionHabitualMasivaDinero : Bool) : RangoPena :=
  if esCaptacionHabitualMasivaDinero then .anios ⟨5⟩ ⟨7⟩ else .anios ⟨3⟩ ⟨5⟩

/-- Art. 324: falsedad de información financiera al público en captación habitual/masiva (`3`–`5` años). -/
def penaInfoFinancieraFalsaAlPublicoArt324 (conFinBeneficioPropioOTerceros : Bool) : RangoPena :=
  if conFinBeneficioPropioOTerceros then .anios ⟨3⟩ ⟨5⟩ else .exento

/-- Art. 325: sanciones a personas jurídicas en sección financiera (`<5`, `<=10`, `<=13`, `>13` años). -/
def umbralMenor5AniosArt325 : Anios := ⟨5⟩
def umbralHasta10AniosArt325 : Anios := ⟨10⟩
def umbralHasta13AniosArt325 : Anios := ⟨13⟩

def sancionJuridicaFinancieraArt325 (penaMaximaPrivativa : Anios) : SancionPersonaJuridica :=
  if penaMaximaPrivativa.valor < umbralMenor5AniosArt325.valor then
    .multaSola { minimo := ⟨100⟩, maximo := ⟨200⟩ }
  else if penaMaximaPrivativa.valor ≤ umbralHasta10AniosArt325.valor then
    .multaSola { minimo := ⟨200⟩, maximo := ⟨500⟩ }
  else if penaMaximaPrivativa.valor ≤ umbralHasta13AniosArt325.valor then
    .multaYClausuraDefinitiva { minimo := ⟨500⟩, maximo := ⟨1000⟩ }
  else
    .multaYExtincion { minimo := ⟨1000⟩, maximo := ⟨5000⟩ }

/-- Art. 326: descuentos o recortes arbitarios a cuentahabientes (`10`–`20` SBU entidad; `1`–`3` años autorizador). -/
def sancionDescuentosArbitrariosArt326 (sinAutorizacionNiAvisoOportuno : Bool) : RangoPena × SancionPersonaJuridica :=
  if sinAutorizacionNiAvisoOportuno then
    (.anios ⟨1⟩ ⟨3⟩, .multaSola { minimo := ⟨10⟩, maximo := ⟨20⟩ })
  else
    (.exento, .ninguna)

/-- Art. 327: falsificación o alteración de firmas (`1`–`3` privado, `3`–`5` público). -/
def penaFalsificacionFirmaArt327 (esInstrumentoPublico : Bool) : RangoPena :=
  if esInstrumentoPublico then .anios ⟨3⟩ ⟨5⟩ else .anios ⟨1⟩ ⟨3⟩

/-- Art. 328: falsificación y uso de documento falso (`5`–`7` público/timbres/sellos; `3`–`5` privado). -/
def penaFalsificacionDocumentoArt328 (esDocumentoPrivado : Bool) : RangoPena :=
  if esDocumentoPrivado then .anios ⟨3⟩ ⟨5⟩ else .anios ⟨5⟩ ⟨7⟩

/-- Art. 328.1: falsedad en recetas, certificados o exámenes médicos (`5`–`10` SBU). -/
def multaFalsedadCertificadoMedicoArt328_1 (consignaDatosFalsosParaTercero : Bool) : Option RangoMultaSBU :=
  if consignaDatosFalsosParaTercero then some { minimo := ⟨5⟩, maximo := ⟨10⟩ } else none

/-- Art. 329: falsificación o alteración de recetas médicas (`6` a `24` meses). -/
def penaFalsificacionRecetasArt329 (falsificaOUtilizaComercialODrogas : Bool) : RangoPena :=
  if falsificaOUtilizaComercialODrogas then .meses ⟨6⟩ ⟨24⟩ else .exento

/-- Art. 330: ejercicio ilegal de la profesión (`6`–`24` meses; profesional que favorece `3`–`12`m + `6`m inhabilitación). -/
def sancionEjercicioIlegalProfesionArt330 (esProfesionalQueFavorece : Bool) : RangoPena × Meses :=
  if esProfesionalQueFavorece then (.meses ⟨3⟩ ⟨12⟩, ⟨6⟩)
  else (.meses ⟨6⟩ ⟨24⟩, ⟨0⟩)

/-- Art. 331: obstaculización de proceso electoral con violencia/amenaza (`3`–`5` años; `2x` inhabilitación servidor). -/
def sancionObstaculizacionElectoralArt331 (esServidorPublico : Bool) (penaImpuestaAnios : Anios) : RangoPena × Anios :=
  let inhab := if esServidorPublico then ⟨2 * penaImpuestaAnios.valor⟩ else ⟨0⟩
  (.anios ⟨3⟩ ⟨5⟩, inhab)

/-- Art. 332: sustracción o sustitución fraudulenta de papeletas de votación (`6` a `24` meses). -/
def penaSustraccionPapeletasArt332 (sustraeOSustituye : Bool) : RangoPena :=
  if sustraeOSustituye then .meses ⟨6⟩ ⟨24⟩ else .exento

/-- Art. 333: voto fraudulento con nombre supuesto o en dos o más juntas (`1`–`3` años). -/
def penaVotoFraudulentoArt333 (nombreSupuestoOMultiplesJuntas : Bool) : RangoPena :=
  if nombreSupuestoOMultiplesJuntas then .anios ⟨1⟩ ⟨3⟩ else .exento

/-- Art. 334: alteración de resultados electorales o impedimento de escrutinio (`5`–`7` años; `2x` servidor). -/
def sancionAlteracionResultadosElectoralesArt334 (esServidorPublico : Bool) (penaImpuestaAnios : Anios) : RangoPena × Anios :=
  let inhab := if esServidorPublico then ⟨2 * penaImpuestaAnios.valor⟩ else ⟨0⟩
  (.anios ⟨5⟩ ⟨7⟩, inhab)

/-- Art. 335: pérdida adicional de derechos de participación por `6` meses en delitos electorales. -/
def perdidaDerechosParticipacionMesesArt335 (delitoSeccionElectoral : Bool) : Meses :=
  if delitoSeccionElectoral then ⟨6⟩ else ⟨0⟩

/-- Art. 336: rebelión (`5`–`7` años; `7`–`10` numerales 1-4; eximente legítimo derecho a la resistencia). -/
def penaRebelionArt336 (legitimoDerechoResistencia esNumeral1a4 : Bool) : RangoPena :=
  if legitimoDerechoResistencia then .exento
  else if esNumeral1a4 then .anios ⟨7⟩ ⟨10⟩
  else .anios ⟨5⟩ ⟨7⟩

/-- Art. 337: destrucción o inutilización de bienes de seguridad pública o defensa nacional (`1`–`3` años). -/
def penaDestruccionBienesDefensaArt337 (poneEnPeligroSeguridadEstado : Bool) : RangoPena :=
  if poneEnPeligroSeguridadEstado then .anios ⟨1⟩ ⟨3⟩ else .exento

/-- Art. 338: usurpación o retención ilegal de mando (`5`–`7` años + inhabilitación `6` meses). -/
def sancionUsurpacionMandoArt338 (tomaORetieneSinAutorizacion : Bool) : RangoPena × Meses :=
  if tomaORetieneSinAutorizacion then (.anios ⟨5⟩ ⟨7⟩, ⟨6⟩) else (.exento, ⟨0⟩)

/-- Art. 339: actos hostiles contra el Estado o participación en conflicto armado (`10`–`13` años). -/
def penaActosHostilesEstadoArt339 (incurreEnCausal1a3 : Bool) : RangoPena :=
  if incurreEnCausal1a3 then .anios ⟨10⟩ ⟨13⟩ else .exento

/-- Art. 340: quebrantamiento de tregua o armisticio (`3`–`5` años). -/
def penaQuebrantamientoTreguaArt340 (quebrantaInstrumentoInternacional : Bool) : RangoPena :=
  if quebrantaInstrumentoInternacional then .anios ⟨3⟩ ⟨5⟩ else .exento

/-- Art. 341: tentativa de asesinato contra Presidente o Jefe de Estado/Gobierno (`10`–`13` años). -/
def penaTentativaMagninicidioArt341 (contraPresidenteOJefeEstado : Bool) : RangoPena :=
  if contraPresidenteOJefeEstado then .anios ⟨10⟩ ⟨13⟩ else .exento

/-- Art. 342: sedición militar o policial (`1`–`3`, `6`–`12`m, `5`–`7` en peligro o conflicto/excepción). -/
def penaSedicionArt342
    (mod : ModalidadSedicionArt342) (enPeligroUnidadConflictoOExcepcion : Bool) : RangoPena :=
  if enPeligroUnidadConflictoOExcepcion then .anios ⟨5⟩ ⟨7⟩
  else match mod with
    | .alzamientoConArmas => .anios ⟨1⟩ ⟨3⟩
    | .incitacion => .anios ⟨1⟩ ⟨3⟩
    | .apologiaONoEvitar => .meses ⟨6⟩ ⟨12⟩

/-- Art. 343: insubordinación militar o policial (`1`–`3` años; `3`–`5` años con uso de armas). -/
def penaInsubordinacionArt343 (conUsoDeArmas : Bool) : RangoPena :=
  if conUsoDeArmas then .anios ⟨3⟩ ⟨5⟩ else .anios ⟨1⟩ ⟨3⟩

/-- Art. 344: abstención de ejecutar operaciones en tiempo de conmoción interna (`1`–`3` años). -/
def penaAbstencionOperacionesConmocionArt344 (sinJustificacion : Bool) : RangoPena :=
  if sinJustificacion then .anios ⟨1⟩ ⟨3⟩ else .exento

/-- Art. 345: sabotaje (`5`–`7` años; `7`–`10` años sobre infraestructura de sectores estratégicos). -/
def penaSabotajeArt345 (infraestructuraSectoresEstrategicos : Bool) : RangoPena :=
  if infraestructuraSectoresEstrategicos then .anios ⟨7⟩ ⟨10⟩ else .anios ⟨5⟩ ⟨7⟩

/-- Art. 346: paralización de un servicio público o toma de edificio público (`1`–`3` años). -/
def penaParalizacionServicioPublicoArt346 (impideOTomaPorFuerza : Bool) : RangoPena :=
  if impideOTomaPorFuerza then .anios ⟨1⟩ ⟨3⟩ else .exento

/-- Art. 347: destrucción de registros auténticos, instrumentos originales o procesos judiciales (`7`–`10` años). -/
def penaDestruccionRegistrosPublicosArt347 (destruyeRegistrosOProcesos : Bool) : RangoPena :=
  if destruyeRegistrosOProcesos then .anios ⟨7⟩ ⟨10⟩ else .exento

/-- Art. 348: instigación a la discordia armada entre ciudadanos (`1`–`3` años). -/
def penaDiscordiaCiudadanaArt348 (armaOIncitaAArmarse : Bool) : RangoPena :=
  if armaOIncitaAArmarse then .anios ⟨1⟩ ⟨3⟩ else .exento

/-- Art. 349: grupos subversivos o células terroristas (`5`–`7` años). -/
def penaGruposSubversivosArt349 (promueveDirigeOParticipa : Bool) : RangoPena :=
  if promueveDirigeOParticipa then .anios ⟨5⟩ ⟨7⟩ else .exento

/-- Art. 350: instrucción militar sin permiso de autoridad competente (`6` a `24` meses). -/
def penaInstruccionMilitarSinPermisoArt350 (sinPermisoCompetente : Bool) : RangoPena :=
  if sinPermisoCompetente then .meses ⟨6⟩ ⟨24⟩ else .exento

/-- Art. 351: ingreso injustificado a zonas de seguridad prohibidas (`6` a `24` meses). -/
def penaIngresoZonaSeguridadArt351 (injustificadamente : Bool) : RangoPena :=
  if injustificadamente then .meses ⟨6⟩ ⟨24⟩ else .exento

/-- Art. 352: sustracción o inutilización de medios de socorro en calamidad (`3`–`5` años). -/
def penaObstaculizacionSocorroCalamidadArt352 (sustraeOInutilizaMediosSocorro : Bool) : RangoPena :=
  if sustraeOInutilizaMediosSocorro then .anios ⟨3⟩ ⟨5⟩ else .exento

/-- Art. 353: traición a la Patria (`7`–`10` años en tiempo de paz; `10`–`13` años en conflicto armado). -/
def penaTraicionPatriaArt353 (enConflictoArmado : Bool) : RangoPena :=
  if enConflictoArmado then .anios ⟨10⟩ ⟨13⟩ else .anios ⟨7⟩ ⟨10⟩

/-- Art. 354: espionaje (`7`–`10` años en tiempo de paz; `10`–`13` años en conflicto armado). -/
def penaEspionajeArt354 (enConflictoArmado : Bool) : RangoPena :=
  if enConflictoArmado then .anios ⟨10⟩ ⟨13⟩ else .anios ⟨7⟩ ⟨10⟩

/-- Art. 355: omisión de abastecimiento a las tropas poniendo en riesgo seguridad del Estado (`3`–`5` años). -/
def penaOmisionAbastecimientoTropasArt355 (obligadoPoneEnRiesgo : Bool) : RangoPena :=
  if obligadoPoneEnRiesgo then .anios ⟨3⟩ ⟨5⟩ else .exento

/-- Art. 356: atentado contra seguridad de operaciones militares/policiales y reservista (`5` días). -/
def plazoPresentacionReservistaDiasArt356 : Dias := ⟨5⟩

def penaSeguridadOperacionesMilitaresArt356
    (esReservistaLlamadoEnConflicto : Bool) (diasDesdeLlamado : Dias)
    (enConflictoArmadoInternacional : Bool) : RangoPena :=
  let base : RangoPena :=
    if esReservistaLlamadoEnConflicto then
      if diasDesdeLlamado.valor ≤ plazoPresentacionReservistaDiasArt356.valor then .exento
      else .anios ⟨1⟩ ⟨3⟩
    else
      .anios ⟨3⟩ ⟨5⟩
  if enConflictoArmadoInternacional then fijarMaximoRango base else base

/-- Art. 357: deserción en tiempo de conflicto armado (ausencia `> 8` días -> `3`–`12`m, máx complot/enemigo). -/
def umbralAusenciaDesercionDiasArt357 : Dias := ⟨8⟩

def penaDesercionArt357
    (enConflictoArmado : Bool) (diasAusencia : Dias) (complotOTerritorioEnemigo : Bool) : RangoPena :=
  if !enConflictoArmado || decide (diasAusencia.valor ≤ umbralAusenciaDesercionDiasArt357.valor) then
    .exento
  else
    let base : RangoPena := .meses ⟨3⟩ ⟨12⟩
    if complotOTerritorioEnemigo then fijarMaximoRango base else base

/-- Art. 358: omisión de aviso de deserción por superior (`3`–`12` meses; máximo complot/enemigo). -/
def penaOmisionAvisoDesercionArt358 (complotOTerritorioEnemigo : Bool) : RangoPena :=
  let base : RangoPena := .meses ⟨3⟩ ⟨12⟩
  if complotOTerritorioEnemigo then fijarMaximoRango base else base

/-- Art. 360: tenencia (`6`–`12`m) y porte (`3`–`5`a) de armas de uso civil; eximente renovación `<= 90` días. -/
def plazoAnterioridadRenovacionDiasArt360 : Dias := ⟨90⟩

def penaArmaUsoCivilArt360
    (esPorte solicitudRenovacionEnTramite : Bool) (diasAnterioridadRenovacion : Dias) : RangoPena :=
  if solicitudRenovacionEnTramite
      && decide (diasAnterioridadRenovacion.valor ≤ plazoAnterioridadRenovacionDiasArt360.valor) then
    .exento
  else if esPorte then
    .anios ⟨3⟩ ⟨5⟩
  else
    .meses ⟨6⟩ ⟨12⟩

/-- Art. 360.1: tenencia (`10`–`13` años) y porte (`19`–`22` años) de armas de uso privativo FF.AA./Policía. -/
def penaArmaUsoPrivativoArt360_1 (esPorte : Bool) : RangoPena :=
  if esPorte then .anios ⟨19⟩ ⟨22⟩ else .anios ⟨10⟩ ⟨13⟩

/-- Art. 361: armas de fuego, municiones y explosivos no autorizados (`5`–`7`; `7`–`10` incremento letalidad). -/
def penaArmasNoAutorizadasArt361 (alteracionIncrementaLetalidad : Bool) : RangoPena :=
  if alteracionIncrementaLetalidad then .anios ⟨7⟩ ⟨10⟩ else .anios ⟨5⟩ ⟨7⟩

/-- Art. 362: tráfico ilícito de armas de fuego, químicas, biológicas o nucleares (`16`–`19`, `19`–`22`, `22`–`26`). -/
def penaTraficoArmasArt362 (mod : ModalidadTraficoArmasArt362) : RangoPena :=
  match mod with
  | .baseSinAutorizacion => .anios ⟨16⟩ ⟨19⟩
  | .patrocinioODireccion => .anios ⟨19⟩ ⟨22⟩
  | .quimicaBiologicaNuclearOConflictoBelico => .anios ⟨22⟩ ⟨26⟩

/-- Art. 362.1: uso indebido de uniformes o distintivos (`1`–`3`, `3`–`5` COESCOP error, `5`–`7` FF.AA./PN error). -/
def penaUsoIndebidoUniformesArt362_1
    (finAcademicoCulturalOProtocolarioSinError induceErrorActuacion esPoliciaOFFAA : Bool) : RangoPena :=
  if finAcademicoCulturalOProtocolarioSinError then .exento
  else if induceErrorActuacion then
    if esPoliciaOFFAA then .anios ⟨5⟩ ⟨7⟩ else .anios ⟨3⟩ ⟨5⟩
  else
    .anios ⟨1⟩ ⟨3⟩

/-- Art. 362.2: fabricación, importación o comercialización ilegal de uniformes/insignias (`1`–`3`, `3`–`5`, `5`–`7`). -/
def penaComercioIlegalUniformesArt362_2 (esServidorInstitucionOCustodio esPoliciaOFFAA : Bool) : RangoPena :=
  if esServidorInstitucionOCustodio then .anios ⟨5⟩ ⟨7⟩
  else if esPoliciaOFFAA then .anios ⟨3⟩ ⟨5⟩
  else .anios ⟨1⟩ ⟨3⟩

/-- Art. 363: instigación pública a cometer un delito sin ser copartícipe (`6` a `24` meses). -/
def penaInstigacionPublicaArt363 (instigaSinSerCoparticipe : Bool) : RangoPena :=
  if instigaSinSerCoparticipe then .meses ⟨6⟩ ⟨24⟩ else .exento

/-- Art. 364: incendio de embarcaciones, aeronaves, habitaciones ocupadas o depósitos de pólvora (`10`–`13` años). -/
def penaIncendioArt364 (enBienesOLugaresEnumerados : Bool) : RangoPena :=
  if enBienesOLugaresEnumerados then .anios ⟨10⟩ ⟨13⟩ else .exento

/-- Art. 365: apología de un delito o de persona sentenciada por delito (`15` a `30` días). -/
def penaApologiaArt365 (haceApologia : Bool) : RangoPena :=
  if haceApologia then .dias ⟨15⟩ ⟨30⟩ else .exento

/-- Art. 366: terrorismo (`19`–`22`, `22`–`26` num 1-9, `26`–`30` muerte; `+1/3` máximo desde/en centro privación). -/
def penaTerrorismoArt366 (mod : ModalidadTerrorismoArt366) (desdeOEnCentroPrivacion : Bool) : RangoPena :=
  let base : RangoPena := match mod with
    | .base => .anios ⟨19⟩ ⟨22⟩
    | .numeral1a9 => .anios ⟨22⟩ ⟨26⟩
    | .conMuerte => .anios ⟨26⟩ ⟨30⟩
  if desdeOEnCentroPrivacion then aumentarMaximoUnTercio base else base

/-- Art. 367: financiación del terrorismo (`22`–`26` años, multa `2x` fondos, inhabilitación `2x` condena). -/
def sancionFinanciacionTerrorismoArt367
    (fondosCentavos : CentavosUSD) (esServidorOFinanciero : Bool) (condenaAnios : Anios) :
    RangoPena × CentavosUSD × Anios :=
  let inhab := if esServidorOFinanciero then ⟨2 * condenaAnios.valor⟩ else ⟨0⟩
  (.anios ⟨22⟩ ⟨26⟩, ⟨2 * fondosCentavos.valor⟩, inhab)

/-- Art. 369: delincuencia organizada (`>= 3` personas, delitos `> 5` años; base `22`–`26`, dirección `26`–`30`, colaborador `10`–`13`). -/
def minimoIntegrantesGDOArt369 : Nat := 3
def umbralPenaDelitoFinGDOAniosArt369 : Anios := ⟨5⟩

def penaDelincuenciaOrganizadaArt369
    (numIntegrantes : Nat) (penaMaximaDelitoFin : Anios)
    (defensaOServicioProfesionalLicitoSolo delCatalogoGrave : Bool)
    (rol : RolGDOArt369) : RangoPena :=
  if defensaOServicioProfesionalLicitoSolo
      || numIntegrantes < minimoIntegrantesGDOArt369
      || penaMaximaDelitoFin.valor ≤ umbralPenaDelitoFinGDOAniosArt369.valor then
    .exento
  else
    match rol with
    | .integranteConstituyente => if delCatalogoGrave then .anios ⟨26⟩ ⟨30⟩ else .anios ⟨22⟩ ⟨26⟩
    | .direccionMandoOFinanciamiento => if delCatalogoGrave then .anios ⟨30⟩ ⟨34⟩ else .anios ⟨26⟩ ⟨30⟩
    | .colaboradorExterno => if delCatalogoGrave then .anios ⟨19⟩ ⟨22⟩ else .anios ⟨10⟩ ⟨13⟩

/-- Art. 369.1: reclutamiento o uso de niñas, niños y adolescentes para cometer delitos (`22`–`26` años). -/
def penaReclutamientoNNAArt369_1 (reclutaOUtilizaNNA : Bool) : RangoPena :=
  if reclutaOUtilizaNNA then .anios ⟨22⟩ ⟨26⟩ else .exento

/-- Art. 369.2: captación o entrenamiento de personas de `18` años o más para GDO (`10`–`13`; `13`–`16` abuso). -/
def edadMinimaAdultoArt369_2 : Anios := ⟨18⟩

def penaReclutamientoAdultosGDOArt369_2
    (edadPersonaCaptada : Anios) (conAbusoAutoridadOConfianza : Bool) : RangoPena :=
  if edadPersonaCaptada.valor < edadMinimaAdultoArt369_2.valor then .exento
  else if conAbusoAutoridadOConfianza then .anios ⟨13⟩ ⟨16⟩
  else .anios ⟨10⟩ ⟨13⟩

/-- Art. 369.3: facilitación de inmuebles o infraestructura física para GDO (`10`–`13`; `13`–`16` agravado). -/
def penaFacilitacionInfraGDOArt369_3 (paraArmasDrogasMineriaActivosORetenidos : Bool) : RangoPena :=
  if paraArmasDrogasMineriaActivosORetenidos then .anios ⟨13⟩ ⟨16⟩ else .anios ⟨10⟩ ⟨13⟩

/-- Art. 369.4: pertenencia funcional estable o reiterada a GDO (`13`–`16`; `22`–`26` delitos graves). -/
def penaPertenenciaFuncionalGDOArt369_4
    (soloRelacionFamiliarOLaboral delCatalogoGrave : Bool) : RangoPena :=
  if soloRelacionFamiliarOLaboral then .exento
  else if delCatalogoGrave then .anios ⟨22⟩ ⟨26⟩
  else .anios ⟨13⟩ ⟨16⟩

/-- Art. 370: asociación ilícita (`>= 2` personas para delitos `< 5` años -> `3`–`5` años). -/
def minimoIntegrantesAsociacionArt370 : Nat := 2
def topePenaDelitoFinAsociacionAniosArt370 : Anios := ⟨5⟩

def penaAsociacionIlicitaArt370 (numPersonas : Nat) (penaDelitoFin : Anios) : RangoPena :=
  if numPersonas ≥ minimoIntegrantesAsociacionArt370
      && penaDelitoFin.valor < topePenaDelitoFinAsociacionAniosArt370.valor then
    .anios ⟨3⟩ ⟨5⟩
  else
    .exento

/-- Art. 370.1: construcción, financiamiento o uso ilícito de semisumergibles o sumergibles. -/
def sancionSemisumergiblesArt370_1
    (esPescaArtesanal usoParaDrogasODelitos esServidorOExFuerzas : Bool) : RangoPena × RangoMultaSBU :=
  if esPescaArtesanal then
    (.exento, { minimo := ⟨0⟩, maximo := ⟨0⟩ })
  else
    let (base, multa) : RangoPena × RangoMultaSBU :=
      if usoParaDrogasODelitos then (.anios ⟨10⟩ ⟨13⟩, { minimo := ⟨600⟩, maximo := ⟨600⟩ })
      else (.anios ⟨7⟩ ⟨10⟩, { minimo := ⟨200⟩, maximo := ⟨500⟩ })
    let pena := if esServidorOExFuerzas then aumentarMaximoUnTercio base else base
    (pena, multa)

/-- Art. 372: pena natural en tránsito hasta 4to grado de consanguinidad o 2do grado de afinidad. -/
def procedePenaNaturalTransitoArt372
    (penaNaturalProbada : Bool) (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  penaNaturalProbada &&
    ((gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ 4) ||
     (gradoAfinidad ≥ 1 && gradoAfinidad ≤ 2))

/-- Art. 373: responsabilidad de peatón, pasajero o controlador (no aplica pérdida de puntos). -/
def aplicaPerdidaPuntosNoConductorArt373 (esConductor : Bool) : Bool :=
  esConductor

/-- Art. 374: circunstancias agravantes en tránsito (num 1-3 máximo; num 4 vehículo sustraído máximo + 1/2). -/
def aplicarAgravanteTransitoArt374 (penaMaximaMeses : Meses) (vehiculoSustraido otraCausal1a3 : Bool) : Meses :=
  if vehiculoSustraido then ⟨penaMaximaMeses.valor + penaMaximaMeses.valor / 2⟩
  else if otraCausal1a3 then penaMaximaMeses
  else penaMaximaMeses

/-- Art. 375: suspensión de licencia por el tiempo de la condena si el vehículo fue medio para delito. -/
def suspensionLicenciaVehiculoDelitoMesesArt375 (vehiculoMedioDelito : Bool) (duracionCondenaMeses : Meses) : Meses :=
  if vehiculoMedioDelito then duracionCondenaMeses else ⟨0⟩

/-- Art. 376: muerte causada por conductor en estado de embriaguez o sustancias (`10`–`12` años + revocatoria). -/
def sancionMuerteEmbriaguezTransitoArt376 (enEstadoEmbriaguezOSustancias : Bool) : SancionTransito :=
  if enEstadoEmbriaguezOSustancias then
    { penaPrivativa := .anios ⟨10⟩ ⟨12⟩, multaSBU := ⟨0⟩, multaBpsSBU := ⟨0⟩,
      reduccionPuntos := 0, suspensionLicenciaMeses := ⟨0⟩, suspensionLicenciaDias := ⟨0⟩,
      revocatoriaDefinitiva := true, retencionVehiculoHoras := ⟨0⟩ }
  else
    { penaPrivativa := .exento, multaSBU := ⟨0⟩, multaBpsSBU := ⟨0⟩,
      reduccionPuntos := 0, suspensionLicenciaMeses := ⟨0⟩, suspensionLicenciaDias := ⟨0⟩,
      revocatoriaDefinitiva := false, retencionVehiculoHoras := ⟨0⟩ }

/-- Art. 377: muerte culposa en tránsito (`1`–`3` años + `6`m suspensión; `3`–`5` acciones peligrosas num 1-5). -/
def sancionMuerteCulposaTransitoArt377 (accionesPeligrosasNum1a5 : Bool) : SancionTransito :=
  let pena : RangoPena := if accionesPeligrosasNum1a5 then .anios ⟨3⟩ ⟨5⟩ else .anios ⟨1⟩ ⟨3⟩
  { penaPrivativa := pena, multaSBU := ⟨0⟩, multaBpsSBU := ⟨0⟩,
    reduccionPuntos := 0, suspensionLicenciaMeses := ⟨6⟩, suspensionLicenciaDias := ⟨0⟩,
    revocatoriaDefinitiva := false, retencionVehiculoHoras := ⟨0⟩ }

/-- Art. 378: muerte por negligencia de contratista o ejecutor de obra en vía pública (`3`–`5` años). -/
def penaMuerteObraViaPublicaArt378 (infringeDeberCuidadoObra : Bool) : RangoPena :=
  if infringeDeberCuidadoObra then .anios ⟨3⟩ ⟨5⟩ else .exento

/-- Art. 379: lesiones en tránsito (reducción `1/4` mínimo art. 152 + `-10` pts; embriaguez: máx `+1/3` + `1/2` susp.). -/
def ajusteLesionesTransitoArt379
    (minimoArt152Meses maximoArt152Meses : Meses) (enEmbriaguezOSustancias : Bool) :
    Meses × Nat × Meses :=
  if enEmbriaguezOSustancias then
    let pena := maximoArt152Meses.valor + maximoArt152Meses.valor / 3
    (⟨pena⟩, 0, ⟨pena / 2⟩)
  else
    let pena := minimoArt152Meses.valor - minimoArt152Meses.valor / 4
    (⟨pena⟩, 10, ⟨0⟩)

/-- Art. 380: daños materiales en tránsito (`>2..6` SBU y `>6` SBU; licencia suspendida; embriaguez `30`–`45`d). -/
def umbralBajoDanosSBUArt380 : SBU := ⟨2⟩
def umbralAltoDanosSBUArt380 : SBU := ⟨6⟩

def sancionDanosMaterialesTransitoArt380
    (costoReparacion : SBU) (licenciaSuspendida enEmbriaguezOSustancias : Bool) : SancionTransito :=
  if costoReparacion.cantidad ≤ umbralBajoDanosSBUArt380.cantidad then
    { penaPrivativa := .exento, multaSBU := ⟨0⟩, multaBpsSBU := ⟨0⟩,
      reduccionPuntos := 0, suspensionLicenciaMeses := ⟨0⟩, suspensionLicenciaDias := ⟨0⟩,
      revocatoriaDefinitiva := false, retencionVehiculoHoras := ⟨0⟩ }
  else if costoReparacion.cantidad ≤ umbralAltoDanosSBUArt380.cantidad then
    let multa : SBU := if licenciaSuspendida then ⟨5⟩ else ⟨2⟩
    let multaFinal : SBU := if enEmbriaguezOSustancias then ⟨multa.cantidad + multa.cantidad / 3⟩ else multa
    let pena : RangoPena := if enEmbriaguezOSustancias then .dias ⟨30⟩ ⟨45⟩ else .exento
    { penaPrivativa := pena, multaSBU := multaFinal, multaBpsSBU := ⟨0⟩,
      reduccionPuntos := 6, suspensionLicenciaMeses := ⟨0⟩, suspensionLicenciaDias := ⟨0⟩,
      revocatoriaDefinitiva := false, retencionVehiculoHoras := ⟨0⟩ }
  else
    let multa : SBU := if licenciaSuspendida then ⟨7⟩ else ⟨4⟩
    let multaFinal : SBU := if enEmbriaguezOSustancias then ⟨multa.cantidad + multa.cantidad / 3⟩ else multa
    let pena : RangoPena := if enEmbriaguezOSustancias then .dias ⟨30⟩ ⟨45⟩ else .exento
    { penaPrivativa := pena, multaSBU := multaFinal, multaBpsSBU := ⟨0⟩,
      reduccionPuntos := 9, suspensionLicenciaMeses := ⟨0⟩, suspensionLicenciaDias := ⟨0⟩,
      revocatoriaDefinitiva := false, retencionVehiculoHoras := ⟨0⟩ }

/-- Art. 381: conducción de transporte público con exceso de pasajeros (`6`–`12` meses y suspensión igual). -/
def sancionExcesoPasajerosArt381 (excesoPasajeros : Bool) : RangoPena × Meses × Meses :=
  if excesoPasajeros then (.meses ⟨6⟩ ⟨12⟩, ⟨6⟩, ⟨12⟩) else (.exento, ⟨0⟩, ⟨0⟩)

/-- Art. 382: transporte público con daños mecánicos previsibles (`30`–`180` días y suspensión igual). -/
def sancionDanosMecanicosArt382 (poneEnPeligroPasajeros : Bool) : RangoPena × Dias × Dias :=
  if poneEnPeligroPasajeros then (.dias ⟨30⟩ ⟨180⟩, ⟨30⟩, ⟨180⟩) else (.exento, ⟨0⟩, ⟨0⟩)

/-- Art. 384: conducción bajo efectos de estupefacientes/psicotrópicos (`-15` pts, `30` días, `24`h retención). -/
def sancionConduccionSustanciasArt384 (bajoEfectosSustancias : Bool) : SancionTransito :=
  if bajoEfectosSustancias then
    { penaPrivativa := .dias ⟨30⟩ ⟨30⟩, multaSBU := ⟨0⟩, multaBpsSBU := ⟨0⟩,
      reduccionPuntos := 15, suspensionLicenciaMeses := ⟨0⟩, suspensionLicenciaDias := ⟨0⟩,
      revocatoriaDefinitiva := false, retencionVehiculoHoras := ⟨24⟩ }
  else
    { penaPrivativa := .exento, multaSBU := ⟨0⟩, multaBpsSBU := ⟨0⟩,
      reduccionPuntos := 0, suspensionLicenciaMeses := ⟨0⟩, suspensionLicenciaDias := ⟨0⟩,
      revocatoriaDefinitiva := false, retencionVehiculoHoras := ⟨0⟩ }

/-- Art. 385: conducción en estado de embriaguez (`mg/L`: `300..800`, `801..1200`, `>1200`; transporte público `>100`). -/
def umbralAlcoholPublicoMgLArt385 : Nat := 100
def umbralAlcoholMinMgLArt385 : Nat := 300
def umbralAlcoholMedioMgLArt385 : Nat := 800
def umbralAlcoholAltoMgLArt385 : Nat := 1200

def sancionEmbriaguezTransitoArt385
    (alcoholMgPorLitro : Nat) (esTransportePublicoComercialOCarga consumeSustancias : Bool) : SancionTransito :=
  if esTransportePublicoComercialOCarga then
    if consumeSustancias || alcoholMgPorLitro > umbralAlcoholPublicoMgLArt385 then
      { penaPrivativa := .dias ⟨90⟩ ⟨90⟩, multaSBU := ⟨0⟩, multaBpsSBU := ⟨0⟩,
        reduccionPuntos := 30, suspensionLicenciaMeses := ⟨0⟩, suspensionLicenciaDias := ⟨0⟩,
        revocatoriaDefinitiva := false, retencionVehiculoHoras := ⟨24⟩ }
    else
      { penaPrivativa := .exento, multaSBU := ⟨0⟩, multaBpsSBU := ⟨0⟩,
        reduccionPuntos := 0, suspensionLicenciaMeses := ⟨0⟩, suspensionLicenciaDias := ⟨0⟩,
        revocatoriaDefinitiva := false, retencionVehiculoHoras := ⟨0⟩ }
  else if alcoholMgPorLitro < umbralAlcoholMinMgLArt385 then
    { penaPrivativa := .exento, multaSBU := ⟨0⟩, multaBpsSBU := ⟨0⟩,
      reduccionPuntos := 0, suspensionLicenciaMeses := ⟨0⟩, suspensionLicenciaDias := ⟨0⟩,
      revocatoriaDefinitiva := false, retencionVehiculoHoras := ⟨0⟩ }
  else if alcoholMgPorLitro ≤ umbralAlcoholMedioMgLArt385 then
    { penaPrivativa := .dias ⟨5⟩ ⟨5⟩, multaSBU := ⟨1⟩, multaBpsSBU := ⟨0⟩,
      reduccionPuntos := 5, suspensionLicenciaMeses := ⟨0⟩, suspensionLicenciaDias := ⟨0⟩,
      revocatoriaDefinitiva := false, retencionVehiculoHoras := ⟨24⟩ }
  else if alcoholMgPorLitro ≤ umbralAlcoholAltoMgLArt385 then
    { penaPrivativa := .dias ⟨15⟩ ⟨15⟩, multaSBU := ⟨2⟩, multaBpsSBU := ⟨0⟩,
      reduccionPuntos := 10, suspensionLicenciaMeses := ⟨0⟩, suspensionLicenciaDias := ⟨0⟩,
      revocatoriaDefinitiva := false, retencionVehiculoHoras := ⟨24⟩ }
  else
    { penaPrivativa := .dias ⟨30⟩ ⟨30⟩, multaSBU := ⟨3⟩, multaBpsSBU := ⟨0⟩,
      reduccionPuntos := 0, suspensionLicenciaMeses := ⟨0⟩, suspensionLicenciaDias := ⟨60⟩,
      revocatoriaDefinitiva := false, retencionVehiculoHoras := ⟨24⟩ }

/-- Art. 388: contravención de tránsito de tercera clase (`40%` SBU = `4000` bps; excepciones balde y playa). -/
def multaTerceraClaseTransitoBpsArt388 : PuntosBase := ⟨4000⟩

def multaContravencionTransito3Art388
    (enBaldeAgropecuarioOPesquero enAreaPlayaHabilitadaOEmergencia : Bool) : PuntosBase :=
  if enBaldeAgropecuarioOPesquero || enAreaPlayaHabilitadaOEmergencia then ⟨0⟩
  else multaTerceraClaseTransitoBpsArt388

/-- Art. 389: contravención de tránsito de cuarta clase (`30%` SBU; plazo `30` días placa nuevo; taxi fletado). -/
def multaCuartaClaseTransitoBpsArt389 : PuntosBase := ⟨3000⟩
def plazoPlacasVehiculoNuevoDiasArt389 : Dias := ⟨30⟩

def multaContravencionTransito4Art389
    (taxiFletadoSinRutaFrecuencia vehiculoNuevoDentroDePlazo : Bool) (diasDesdeAdquisicion : Dias) : PuntosBase :=
  if taxiFletadoSinRutaFrecuencia then ⟨0⟩
  else if vehiculoNuevoDentroDePlazo && decide (diasDesdeAdquisicion.valor ≤ plazoPlacasVehiculoNuevoDiasArt389.valor) then ⟨0⟩
  else multaCuartaClaseTransitoBpsArt389

/-- Art. 390: contravención de tránsito de quinta clase (`15%` SBU = `1500` bps). -/
def multaQuintaClaseTransitoBpsArt390 : PuntosBase := ⟨1500⟩

def multaContravencionTransito5Art390 (incurreEnCausal1a22 : Bool) : PuntosBase :=
  if incurreEnCausal1a22 then multaQuintaClaseTransitoBpsArt390 else ⟨0⟩

/-- Art. 391: contravención de tránsito de sexta clase (`10%` SBU = `1000` bps; umbral `65` años tarifa). -/
def multaSextaClaseTransitoBpsArt391 : PuntosBase := ⟨1000⟩
def edadAdultoMayorTarifaPreferencialArt391 : Anios := ⟨65⟩

def multaContravencionTransito6Art391 (esIncumplimientoTarifaAdultoMayor : Bool) (edadPasajero : Anios) : PuntosBase :=
  if esIncumplimientoTarifaAdultoMayor then
    if edadPasajero.valor ≥ edadAdultoMayorTarifaPreferencialArt391.valor then multaSextaClaseTransitoBpsArt391 else ⟨0⟩
  else
    multaSextaClaseTransitoBpsArt391

/-- Art. 392: contravención de tránsito de séptima clase (`5%` SBU = `500` bps; `30` días traspaso dominio). -/
def multaSeptimaClaseTransitoBpsArt392 : PuntosBase := ⟨500⟩
def plazoRegistroTraspasoDiasArt392 : Dias := ⟨30⟩

def multaContravencionTransito7Art392 (esOmisionTraspasoDominio : Bool) (diasDesdeContrato : Dias) : PuntosBase :=
  if esOmisionTraspasoDominio then
    if diasDesdeContrato.valor > plazoRegistroTraspasoDiasArt392.valor then multaSeptimaClaseTransitoBpsArt392 else ⟨0⟩
  else
    multaSeptimaClaseTransitoBpsArt392

/-- Art. 393: contravenciones de primera clase (`<= 50` horas trabajo comunitario o `1`–`5` días; justa defensa). -/
def penaContravencion1Art393 (justaDefensaPropiaOTercero prefiereTrabajoComunitario : Bool) : RangoPena :=
  if justaDefensaPropiaOTercero then .exento
  else if prefiereTrabajoComunitario then .trabajoComunitario ⟨1⟩ ⟨50⟩
  else .dias ⟨1⟩ ⟨5⟩

/-- Art. 394: contravenciones de segunda clase (`5` a `10` días privación de libertad). -/
def penaContravencion2Art394 (incurreEnCausal1o2 : Bool) : RangoPena :=
  if incurreEnCausal1o2 then .dias ⟨5⟩ ⟨10⟩ else .exento

/-- Art. 395: contravenciones de tercera clase (`10` a `15` días privación de libertad). -/
def penaContravencion3Art395 (incurreEnCausal1o2 : Bool) : RangoPena :=
  if incurreEnCausal1o2 then .dias ⟨10⟩ ⟨15⟩ else .exento

/-- Art. 396: contravenciones de cuarta clase (`15`–`30` días; num 4 lesiones/incapacidad `<= 3` días). -/
def topeIncapacidadContravencionDiasArt396 : Dias := ⟨3⟩

def penaContravencion4Art396 (esLesionOIncapacidad : Bool) (diasIncapacidad : Dias) : RangoPena :=
  if esLesionOIncapacidad then
    if diasIncapacidad.valor ≥ 1 && diasIncapacidad.valor ≤ topeIncapacidadContravencionDiasArt396.valor then
      .dias ⟨15⟩ ⟨30⟩
    else
      .exento
  else
    .dias ⟨15⟩ ⟨30⟩

/-- Art. 397: violencia en escenarios deportivos (`50`–`100`h o `1`–`10`d + `25%` SBU + prohibición `12`m). -/
def multaEscenarioDeportivoBpsArt397 : PuntosBase := ⟨2500⟩
def prohibicionIngresoEscenariosMesesArt397 : Meses := ⟨12⟩

def sancionEscenarioDeportivoArt397 (arrojaObjetosOIntroduceArmasPirotecnia : Bool) :
    RangoPena × PuntosBase × Meses :=
  if arrojaObjetosOIntroduceArmasPirotecnia then
    (.dias ⟨1⟩ ⟨10⟩, multaEscenarioDeportivoBpsArt397, prohibicionIngresoEscenariosMesesArt397)
  else
    (.trabajoComunitario ⟨50⟩ ⟨100⟩, ⟨0⟩, prohibicionIngresoEscenariosMesesArt397)

/-- Art. 400: ámbito de la jurisdicción penal ecuatoriana y excepción diplomática notificada. -/
def bajoJurisdiccionPenalEcuadorArt400
    (enTerritorioONaveEcuatorianaODiplomaticoEcODelitoInternacionalNoJuzgado : Bool)
    (jefeEstadoODiplomaticoExtranjeroConNominaNotificada : Bool) : Bool :=
  enTerritorioONaveEcuatorianaODiplomaticoEcODelitoInternacionalNoJuzgado &&
  !jefeEstadoODiplomaticoExtranjeroConNominaNotificada

/-- Art. 401: jurisdicción sobre delitos contra la humanidad salvo juzgamiento previo extranjero/CPI. -/
def procedeJurisdiccionLesaHumanidadArt401 (yaJuzgadoEnOtroEstadoOCorteInternacional : Bool) : Bool :=
  !yaJuzgadoEnOtroEstadoOCorteInternacional

/-- Art. 403: improrrogabilidad de la competencia penal salvo casos expresamente señalados en ley. -/
def esProrrogableCompetenciaPenalArt403 (casoExpresoEnLey : Bool) : Bool :=
  casoExpresoEnLey

/-- Art. 404: determinación de competencia territorial y por fuero (sin fuero en violencia intrafamiliar). -/
def determinarCompetenciaPenalArt404
    (esViolenciaMujerONucleoFamiliar hayFueroCorteNacional hayFueroCorteProvincial : Bool)
    (lugarInfraccionConocido consumadoEnOtroLugar lugarAprehensionConocido domicilioConocido : Bool) :
    CompetenciaPenalArt404 :=
  if esViolenciaMujerONucleoFamiliar then .sinFueroViolenciaFamiliar
  else if hayFueroCorteNacional then .corteNacional
  else if hayFueroCorteProvincial then .corteProvincial
  else if lugarInfraccionConocido then
    if consumadoEnOtroLugar then .juezLugarConsumacion else .juezLugarInfraccion
  else if lugarAprehensionConocido then .juezAprehension
  else if domicilioConocido then .juezDomicilioProcesado
  else .juezCapitalRepublica

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % del Bloque04 (102/102 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-307", categoria := .regla_determinista, resumen := "Pánico económico mediante noticias falsas que dañan economía y alteran precios (5 a 7 años).", funcionesAsociadas := ["penaPanicoEconomicoArt307"] }
  , { unidadId := "art-308", categoria := .regla_determinista, resumen := "Agiotaje, incumplimiento de precio mínimo de sustentación y prácticas contra comercio justo (1 a 3 años).", funcionesAsociadas := ["penaAgiotajeYComercioJustoArt308"] }
  , { unidadId := "art-309", categoria := .regla_determinista, resumen := "Usura (5 a 7 años; 7 a 10 años cuando perjuicio se extienda a más de 5 personas).", funcionesAsociadas := ["penaUsuraArt309"] }
  , { unidadId := "art-310", categoria := .regla_determinista, resumen := "Divulgación de información financiera reservada del ente rector de finanzas públicas (3 a 5 años).", funcionesAsociadas := ["penaDivulgacionInfoFinancieraReservadaArt310"] }
  , { unidadId := "art-311", categoria := .regla_determinista, resumen := "Ocultamiento de información financiera de entidad de captación habitual y masiva (3 a 5 años).", funcionesAsociadas := ["penaOcultamientoInfoFinancieraArt311"] }
  , { unidadId := "art-312", categoria := .regla_determinista, resumen := "Falsedad documental o informativa en el mercado de valores y oferta pública (3 a 5 años).", funcionesAsociadas := ["penaFalsedadMercadoValoresArt312"] }
  , { unidadId := "art-313", categoria := .regla_derrotable, resumen := "Defraudaciones bursátiles (3 a 5 años; salvedad de autorización previa en fraccionamiento).", funcionesAsociadas := ["penaDefraudacionesBursatilesArt313"] }
  , { unidadId := "art-314", categoria := .regla_determinista, resumen := "Falsedades e irregularidades en el Registro del Mercado de Valores (3 a 5 años; 7 a 10 servidor).", funcionesAsociadas := ["penaFalsedadesRegistroValoresArt314"] }
  , { unidadId := "art-315", categoria := .regla_determinista, resumen := "Autorización de contratos de seguro o reaseguro con déficit en margen de solvencia (3 a 5 años).", funcionesAsociadas := ["penaDeficitSolvenciaSegurosArt315"] }
  , { unidadId := "art-316", categoria := .regla_determinista, resumen := "Operaciones de seguros sin autorización y cobro fraudulento de falsos siniestros (1 a 3 años).", funcionesAsociadas := ["penaSegurosIlicitosArt316"] }
  , { unidadId := "art-317", categoria := .regla_mixta, resumen := "Lavado de activos (5-7, 7-10, 10-13, 19-22 años según monto SBU/asociación/institución; multa 5x).", funcionesAsociadas := ["sancionLavadoActivosArt317", "penaLavadoSinAsociacionArt317"] }
  , { unidadId := "art-319", categoria := .regla_determinista, resumen := "Omisión de obligaciones de prevención y control de lavado de activos (6 meses a 1 año).", funcionesAsociadas := ["penaOmisionControlLavadoArt319"] }
  , { unidadId := "art-320", categoria := .regla_determinista, resumen := "Simulación de exportaciones o importaciones para obtener subvenciones o incentivos (3 a 5 años).", funcionesAsociadas := ["penaSimulacionComercioExteriorArt320"] }
  , { unidadId := "art-320-1", categoria := .regla_derrotable, resumen := "Corrupción en el sector privado (5-7 o 7-10 años, 500-1000 SBU; exclusión si beneficio solo natural).", funcionesAsociadas := ["sancionCorrupcionPrivadaArt320_1", "sancionJuridicaCorrupcionPrivadaArt320_1"] }
  , { unidadId := "art-321", categoria := .regla_determinista, resumen := "Incremento no autorizado de productos sujetos a precio oficial (15 a 30 días).", funcionesAsociadas := ["penaAlzaPrecioOficialArt321"] }
  , { unidadId := "art-322", categoria := .regla_determinista, resumen := "Pánico financiero por noticias falsas que provocan retiro masivo de depósitos (5 a 7 años).", funcionesAsociadas := ["penaPanicoFinancieroArt322"] }
  , { unidadId := "art-323", categoria := .regla_determinista, resumen := "Captación ilegal habitual/masiva de dinero (5 a 7 años) y operaciones cambiarias sin autorización (3 a 5).", funcionesAsociadas := ["penaCaptacionIlegalOCambiariaArt323"] }
  , { unidadId := "art-324", categoria := .regla_determinista, resumen := "Entrega de información financiera falsa al público por entidad de captación (3 a 5 años).", funcionesAsociadas := ["penaInfoFinancieraFalsaAlPublicoArt324"] }
  , { unidadId := "art-325", categoria := .regla_determinista, resumen := "Escala de sanciones a personas jurídicas en sección financiera (<5, <=10, <=13, >13 años).", funcionesAsociadas := ["sancionJuridicaFinancieraArt325"] }
  , { unidadId := "art-326", categoria := .regla_determinista, resumen := "Descuentos o recortes sin autorización ni aviso oportuno (10-20 SBU entidad; 1-3 años directivo).", funcionesAsociadas := ["sancionDescuentosArbitrariosArt326"] }
  , { unidadId := "art-327", categoria := .regla_determinista, resumen := "Falsificación o alteración de firma en instrumento privado (1 a 3 años) o público (3 a 5 años).", funcionesAsociadas := ["penaFalsificacionFirmaArt327"] }
  , { unidadId := "art-328", categoria := .regla_determinista, resumen := "Falsificación y uso de documento falso (5 a 7 años público/timbres/sellos; 3 a 5 años privado).", funcionesAsociadas := ["penaFalsificacionDocumentoArt328"] }
  , { unidadId := "art-328-1", categoria := .regla_determinista, resumen := "Falsedad en recetas, certificados o exámenes médicos por profesional de la salud (5 a 10 SBU).", funcionesAsociadas := ["multaFalsedadCertificadoMedicoArt328_1"] }
  , { unidadId := "art-329", categoria := .regla_determinista, resumen := "Falsificación o alteración de recetas médicas para comercio o drogas (6 meses a 2 años).", funcionesAsociadas := ["penaFalsificacionRecetasArt329"] }
  , { unidadId := "art-330", categoria := .regla_determinista, resumen := "Ejercicio ilegal de la profesión (6m-2a; 3m-1a e inhabilitación 6m al profesional favorecedor).", funcionesAsociadas := ["sancionEjercicioIlegalProfesionArt330"] }
  , { unidadId := "art-331", categoria := .regla_determinista, resumen := "Obstaculización de proceso electoral con violencia o amenaza (3 a 5 años; 2x inhabilitación servidor).", funcionesAsociadas := ["sancionObstaculizacionElectoralArt331"] }
  , { unidadId := "art-332", categoria := .regla_determinista, resumen := "Sustracción o sustitución fraudulenta de papeletas de votación (6 meses a 2 años).", funcionesAsociadas := ["penaSustraccionPapeletasArt332"] }
  , { unidadId := "art-333", categoria := .regla_determinista, resumen := "Voto con nombre supuesto o en dos o más juntas receptoras (1 a 3 años).", funcionesAsociadas := ["penaVotoFraudulentoArt333"] }
  , { unidadId := "art-334", categoria := .regla_determinista, resumen := "Alteración de resultados electorales o impedimento de escrutinio (5 a 7 años; 2x inhabilitación).", funcionesAsociadas := ["sancionAlteracionResultadosElectoralesArt334"] }
  , { unidadId := "art-335", categoria := .regla_determinista, resumen := "Pena adicional de pérdida de derechos de participación por 6 meses en delitos electorales.", funcionesAsociadas := ["perdidaDerechosParticipacionMesesArt335"] }
  , { unidadId := "art-336", categoria := .regla_derrotable, resumen := "Rebelión (5-7 o 7-10 años; salvedad de legítimo derecho a la resistencia).", funcionesAsociadas := ["penaRebelionArt336"] }
  , { unidadId := "art-337", categoria := .regla_determinista, resumen := "Destrucción o inutilización injustificada de bienes de seguridad pública o defensa (1 a 3 años).", funcionesAsociadas := ["penaDestruccionBienesDefensaArt337"] }
  , { unidadId := "art-338", categoria := .regla_determinista, resumen := "Usurpación o retención ilegal de mando político, militar o policial (5 a 7 años; 6m inhabilitación).", funcionesAsociadas := ["sancionUsurpacionMandoArt338"] }
  , { unidadId := "art-339", categoria := .regla_determinista, resumen := "Actos de hostilidad o conflicto armado contra el Estado (10 a 13 años).", funcionesAsociadas := ["penaActosHostilesEstadoArt339"] }
  , { unidadId := "art-340", categoria := .regla_determinista, resumen := "Quebrantamiento de tregua o armisticio en instrumento internacional (3 a 5 años).", funcionesAsociadas := ["penaQuebrantamientoTreguaArt340"] }
  , { unidadId := "art-341", categoria := .regla_determinista, resumen := "Tentativa de asesinato contra Presidente de la República o Jefe de Estado/Gobierno (10 a 13 años).", funcionesAsociadas := ["penaTentativaMagninicidioArt341"] }
  , { unidadId := "art-342", categoria := .regla_determinista, resumen := "Sedición militar o policial (1-3 años, 6-12m apología/omisión, 5-7 años peligro o conflicto/excepción).", funcionesAsociadas := ["ModalidadSedicionArt342", "penaSedicionArt342"] }
  , { unidadId := "art-343", categoria := .regla_determinista, resumen := "Insubordinación militar o policial (1 a 3 años; 3 a 5 años con uso de armas).", funcionesAsociadas := ["penaInsubordinacionArt343"] }
  , { unidadId := "art-344", categoria := .regla_determinista, resumen := "Abstención injustificada de ejecutar operaciones en tiempo de conmoción interna (1 a 3 años).", funcionesAsociadas := ["penaAbstencionOperacionesConmocionArt344"] }
  , { unidadId := "art-345", categoria := .regla_determinista, resumen := "Sabotaje económico o de orden público (5 a 7 años; 7 a 10 años en sectores estratégicos).", funcionesAsociadas := ["penaSabotajeArt345"] }
  , { unidadId := "art-346", categoria := .regla_determinista, resumen := "Paralización de servicio público o toma forzosa de edificio o instalación pública (1 a 3 años).", funcionesAsociadas := ["penaParalizacionServicioPublicoArt346"] }
  , { unidadId := "art-347", categoria := .regla_determinista, resumen := "Destrucción de registros auténticos, instrumentos públicos o procesos judiciales (7 a 10 años).", funcionesAsociadas := ["penaDestruccionRegistrosPublicosArt347"] }
  , { unidadId := "art-348", categoria := .regla_determinista, resumen := "Promoción de discordia armada o incitación a armarse entre ciudadanos (1 a 3 años).", funcionesAsociadas := ["penaDiscordiaCiudadanaArt348"] }
  , { unidadId := "art-349", categoria := .regla_determinista, resumen := "Promoción, dirección o participación en grupos armados o células terroristas (5 a 7 años).", funcionesAsociadas := ["penaGruposSubversivosArt349"] }
  , { unidadId := "art-350", categoria := .regla_determinista, resumen := "Instrucción militar impartida o recibida sin permiso competente (6 meses a 2 años).", funcionesAsociadas := ["penaInstruccionMilitarSinPermisoArt350"] }
  , { unidadId := "art-351", categoria := .regla_determinista, resumen := "Ingreso injustificado en zonas de seguridad cuyo acceso al público está prohibido (6m a 2 años).", funcionesAsociadas := ["penaIngresoZonaSeguridadArt351"] }
  , { unidadId := "art-352", categoria := .regla_determinista, resumen := "Sustracción o inutilización de medios de socorro y salvamento en calamidad (3 a 5 años).", funcionesAsociadas := ["penaObstaculizacionSocorroCalamidadArt352"] }
  , { unidadId := "art-353", categoria := .regla_determinista, resumen := "Traición a la Patria (7 a 10 años en tiempo de paz; 10 a 13 años en conflicto armado).", funcionesAsociadas := ["penaTraicionPatriaArt353"] }
  , { unidadId := "art-354", categoria := .regla_determinista, resumen := "Espionaje militar o policial (7 a 10 años en tiempo de paz; 10 a 13 años en conflicto armado).", funcionesAsociadas := ["penaEspionajeArt354"] }
  , { unidadId := "art-355", categoria := .regla_determinista, resumen := "Omisión de abastecimiento a las tropas poniendo en riesgo seguridad del Estado (3 a 5 años).", funcionesAsociadas := ["penaOmisionAbastecimientoTropasArt355"] }
  , { unidadId := "art-356", categoria := .regla_determinista, resumen := "Atentado a operaciones militares/policiales (3-5 años; reservista > 5 días 1-3 años; máximo conflicto).", funcionesAsociadas := ["penaSeguridadOperacionesMilitaresArt356"] }
  , { unidadId := "art-357", categoria := .regla_determinista, resumen := "Deserción en conflicto armado por ausencia mayor a 8 días (3-12 meses; máximo complot/enemigo).", funcionesAsociadas := ["penaDesercionArt357"] }
  , { unidadId := "art-358", categoria := .regla_determinista, resumen := "Omisión del superior de dar parte de deserción (3-12 meses; máximo complot o territorio enemigo).", funcionesAsociadas := ["penaOmisionAvisoDesercionArt358"] }
  , { unidadId := "art-360", categoria := .regla_derrotable, resumen := "Tenencia (6-12m) y porte (3-5a) de arma de uso civil sin autorización; eximente renovación <= 90 días.", funcionesAsociadas := ["penaArmaUsoCivilArt360"] }
  , { unidadId := "art-360-1", categoria := .regla_determinista, resumen := "Tenencia (10 a 13 años) y porte (19 a 22 años) de armas, municiones o componentes de uso privativo.", funcionesAsociadas := ["penaArmaUsoPrivativoArt360_1"] }
  , { unidadId := "art-361", categoria := .regla_determinista, resumen := "Armas de fuego, municiones y explosivos prohibidos o no autorizados (5-7 años; 7-10 mayor letalidad).", funcionesAsociadas := ["penaArmasNoAutorizadasArt361"] }
  , { unidadId := "art-362", categoria := .regla_determinista, resumen := "Tráfico ilícito de armas (16-19 años; 19-22 dirección/financiamiento; 22-26 NBQ o conflicto).", funcionesAsociadas := ["ModalidadTraficoArmasArt362", "penaTraficoArmasArt362"] }
  , { unidadId := "art-362-1", categoria := .regla_derrotable, resumen := "Uso indebido de uniformes o distintivos (1-3, 3-5 COESCOP, 5-7 FF.AA./PN; eximente cultural/académico).", funcionesAsociadas := ["penaUsoIndebidoUniformesArt362_1"] }
  , { unidadId := "art-362-2", categoria := .regla_determinista, resumen := "Fabricación, importación o comercialización ilegal de uniformes/distintivos (1-3, 3-5, 5-7 años).", funcionesAsociadas := ["penaComercioIlegalUniformesArt362_2"] }
  , { unidadId := "art-363", categoria := .regla_determinista, resumen := "Instigación pública a cometer un delito sin ser copartícipe (6 meses a 2 años).", funcionesAsociadas := ["penaInstigacionPublicaArt363"] }
  , { unidadId := "art-364", categoria := .regla_determinista, resumen := "Incendio de naves, aeronaves, edificios habitados o depósitos de explosivos (10 a 13 años).", funcionesAsociadas := ["penaIncendioArt364"] }
  , { unidadId := "art-365", categoria := .regla_determinista, resumen := "Apología de un delito o de una persona sentenciada por un delito (15 a 30 días).", funcionesAsociadas := ["penaApologiaArt365"] }
  , { unidadId := "art-366", categoria := .regla_determinista, resumen := "Terrorismo (19-22, 22-26 num 1-9, 26-30 muerte; +1/3 máximo desde o en centros de privación).", funcionesAsociadas := ["ModalidadTerrorismoArt366", "penaTerrorismoArt366"] }
  , { unidadId := "art-367", categoria := .regla_determinista, resumen := "Financiación del terrorismo (22-26 años, multa 2x fondos, extinción jurídica, 2x inhabilitación).", funcionesAsociadas := ["sancionFinanciacionTerrorismoArt367"] }
  , { unidadId := "art-369", categoria := .regla_derrotable, resumen := "Delincuencia organizada (>= 3 personas, delitos > 5 años; 22-26, 26-30, 30-34, 10-13, 19-22; defensa lícita).", funcionesAsociadas := ["RolGDOArt369", "penaDelincuenciaOrganizadaArt369"] }
  , { unidadId := "art-369-1", categoria := .regla_determinista, resumen := "Reclutamiento o utilización de niñas, niños y adolescentes para cometer delitos (22 a 26 años).", funcionesAsociadas := ["penaReclutamientoNNAArt369_1"] }
  , { unidadId := "art-369-2", categoria := .regla_determinista, resumen := "Captación o entrenamiento de personas >= 18 años para GDO (10-13 años; 13-16 con abuso).", funcionesAsociadas := ["penaReclutamientoAdultosGDOArt369_2"] }
  , { unidadId := "art-369-3", categoria := .regla_determinista, resumen := "Facilitación de inmuebles o infraestructura para GDO (10-13 años; 13-16 armas/drogas/minería/retenidos).", funcionesAsociadas := ["penaFacilitacionInfraGDOArt369_3"] }
  , { unidadId := "art-369-4", categoria := .regla_derrotable, resumen := "Pertenencia funcional a GDO (13-16 años; 22-26 delitos graves; exclusión por solo vínculo familiar/laboral).", funcionesAsociadas := ["penaPertenenciaFuncionalGDOArt369_4"] }
  , { unidadId := "art-370", categoria := .regla_determinista, resumen := "Asociación ilícita (>= 2 personas para delitos < 5 años -> 3 a 5 años).", funcionesAsociadas := ["penaAsociacionIlicitaArt370"] }
  , { unidadId := "art-370-1", categoria := .regla_derrotable, resumen := "Semisumergibles o sumergibles (7-10 años y 200-500 SBU; 10-13 y 600 SBU; +1/3 servidor; pesca artesanal).", funcionesAsociadas := ["sancionSemisumergiblesArt370_1"] }
  , { unidadId := "art-371", categoria := .definicion, resumen := "Definición de infracciones de tránsito como acciones u omisiones culposas en transporte y seguridad vial.", funcionesAsociadas := [] }
  , { unidadId := "art-372", categoria := .regla_derrotable, resumen := "Pena natural probada en tránsito respecto a parientes hasta 4to consanguinidad o 2do afinidad.", funcionesAsociadas := ["procedePenaNaturalTransitoArt372"] }
  , { unidadId := "art-373", categoria := .regla_determinista, resumen := "Responsabilidad de peatón, pasajero o controlador con exclusión de pérdida de puntos de licencia.", funcionesAsociadas := ["aplicaPerdidaPuntosNoConductorArt373"] }
  , { unidadId := "art-374", categoria := .regla_determinista, resumen := "Agravantes de tránsito (máximo en num 1-3; máximo aumentado en la mitad en vehículo sustraído).", funcionesAsociadas := ["aplicarAgravanteTransitoArt374"] }
  , { unidadId := "art-375", categoria := .regla_determinista, resumen := "Suspensión de licencia de conducir por el tiempo de la condena cuando vehículo fue medio del delito.", funcionesAsociadas := ["suspensionLicenciaVehiculoDelitoMesesArt375"] }
  , { unidadId := "art-376", categoria := .regla_determinista, resumen := "Muerte causada por conductor en embriaguez o sustancias (10 a 12 años y revocatoria definitiva).", funcionesAsociadas := ["sancionMuerteEmbriaguezTransitoArt376"] }
  , { unidadId := "art-377", categoria := .regla_determinista, resumen := "Muerte culposa en tránsito (1-3 años y 6m suspensión; 3-5 años por acciones peligrosas num 1-5).", funcionesAsociadas := ["sancionMuerteCulposaTransitoArt377"] }
  , { unidadId := "art-378", categoria := .regla_determinista, resumen := "Muerte provocada por negligencia de contratista o ejecutor de obra en vía pública (3 a 5 años).", funcionesAsociadas := ["penaMuerteObraViaPublicaArt378"] }
  , { unidadId := "art-379", categoria := .regla_determinista, resumen := "Lesiones de tránsito (-1/4 mínimo art. 152 y -10 pts; embriaguez: máximo +1/3 y suspensión 1/2 pena).", funcionesAsociadas := ["ajusteLesionesTransitoArt379"] }
  , { unidadId := "art-380", categoria := .regla_determinista, resumen := "Daños materiales en tránsito (>2..6 y >6 SBU, licencia suspendida, +1/3 y 30-45 días si embriaguez).", funcionesAsociadas := ["sancionDanosMaterialesTransitoArt380"] }
  , { unidadId := "art-381", categoria := .regla_determinista, resumen := "Transporte público con exceso de pasajeros (6 meses a 1 año y suspensión de licencia por igual plazo).", funcionesAsociadas := ["sancionExcesoPasajerosArt381"] }
  , { unidadId := "art-382", categoria := .regla_determinista, resumen := "Transporte público con daños mecánicos previsibles poniendo en peligro (30-180 días y suspensión igual).", funcionesAsociadas := ["sancionDanosMecanicosArt382"] }
  , { unidadId := "art-384", categoria := .regla_determinista, resumen := "Conducción bajo efectos de sustancias estupefacientes/psicotrópicas (-15 pts, 30d, retención 24h).", funcionesAsociadas := ["sancionConduccionSustanciasArt384"] }
  , { unidadId := "art-385", categoria := .regla_determinista, resumen := "Conducción en estado de embriaguez por grados (0.3-0.8, >0.8-1.2, >1.2 g/L; público >0.1 g/L).", funcionesAsociadas := ["sancionEmbriaguezTransitoArt385"] }
  , { unidadId := "art-388", categoria := .regla_derrotable, resumen := "Contravenciones de tránsito de tercera clase (multa 40% SBU; excepciones balde agropecuario y playa).", funcionesAsociadas := ["multaContravencionTransito3Art388"] }
  , { unidadId := "art-389", categoria := .regla_derrotable, resumen := "Contravenciones de tránsito de cuarta clase (multa 30% SBU; taxi fletado; 30 días placas nuevo).", funcionesAsociadas := ["multaContravencionTransito4Art389"] }
  , { unidadId := "art-390", categoria := .regla_determinista, resumen := "Contravenciones de tránsito de quinta clase (multa 15% SBU).", funcionesAsociadas := ["multaContravencionTransito5Art390"] }
  , { unidadId := "art-391", categoria := .regla_determinista, resumen := "Contravenciones de tránsito de sexta clase (multa 10% SBU; tarifa preferencial desde 65 años).", funcionesAsociadas := ["multaContravencionTransito6Art391"] }
  , { unidadId := "art-392", categoria := .regla_determinista, resumen := "Contravenciones de tránsito de séptima clase (multa 5% SBU; registro traspaso dominio en 30 días).", funcionesAsociadas := ["multaContravencionTransito7Art392"] }
  , { unidadId := "art-393", categoria := .regla_derrotable, resumen := "Contravenciones de primera clase (hasta 50 horas trabajo comunitario o 1 a 5 días; justa defensa).", funcionesAsociadas := ["penaContravencion1Art393"] }
  , { unidadId := "art-394", categoria := .regla_determinista, resumen := "Contravenciones de segunda clase (5 a 10 días privación de libertad).", funcionesAsociadas := ["penaContravencion2Art394"] }
  , { unidadId := "art-395", categoria := .regla_determinista, resumen := "Contravenciones de tercera clase (10 a 15 días privación de libertad).", funcionesAsociadas := ["penaContravencion3Art395"] }
  , { unidadId := "art-396", categoria := .regla_determinista, resumen := "Contravenciones de cuarta clase (15 a 30 días; lesiones o incapacidad laboral hasta 3 días).", funcionesAsociadas := ["penaContravencion4Art396"] }
  , { unidadId := "art-397", categoria := .regla_determinista, resumen := "Contravenciones en escenarios deportivos (50-100h o 1-10d + 25% SBU + prohibición ingreso hasta 1 año).", funcionesAsociadas := ["sancionEscenarioDeportivoArt397"] }
  , { unidadId := "art-398", categoria := .definicion, resumen := "Definición de jurisdicción penal y ejercicio exclusivo por juzgadores determinados por ley.", funcionesAsociadas := [] }
  , { unidadId := "art-399", categoria := .no_operativa, resumen := "Remisión de estructura y competencias jurisdiccionales penales al COFJ.", funcionesAsociadas := [] }
  , { unidadId := "art-400", categoria := .regla_derrotable, resumen := "Ámbito de la jurisdicción penal ecuatoriana y excepción diplomática con nómina notificada.", funcionesAsociadas := ["bajoJurisdiccionPenalEcuadorArt400"] }
  , { unidadId := "art-401", categoria := .regla_derrotable, resumen := "Jurisdicción sobre delitos contra la humanidad salvo juzgamiento previo en otro Estado o corte.", funcionesAsociadas := ["procedeJurisdiccionLesaHumanidadArt401"] }
  , { unidadId := "art-402", categoria := .no_operativa, resumen := "Remisión de la división de la competencia penal al COFJ.", funcionesAsociadas := [] }
  , { unidadId := "art-403", categoria := .regla_derrotable, resumen := "Improrrogabilidad de la competencia penal salvo casos expresamente señalados en ley.", funcionesAsociadas := ["esProrrogableCompetenciaPenalArt403"] }
  , { unidadId := "art-404", categoria := .regla_determinista, resumen := "Reglas deterministas de competencia territorial, por fuero y exclusión de fuero en violencia familiar.", funcionesAsociadas := ["CompetenciaPenalArt404", "determinarCompetenciaPenalArt404"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coip_b4_gdo_requiere_tres_integrantes_y_pena_mayor_5_art369 :
    ∀ (n : Nat) (p : Anios) (rol : RolGDOArt369) (grav : Bool),
      (n < 3 ∨ p.valor ≤ 5) →
      penaDelincuenciaOrganizadaArt369 n p false grav rol = .exento := by
  intro n p rol grav h
  unfold penaDelincuenciaOrganizadaArt369 minimoIntegrantesGDOArt369 umbralPenaDelitoFinGDOAniosArt369
  cases h with
  | inl hn =>
      have hb : decide (n < 3) = true := decide_eq_true hn
      simp [hb]
  | inr hp =>
      have hb : decide (p.valor ≤ 5) = true := decide_eq_true hp
      simp [hb]

theorem thm_coip_b4_reclutamiento_adultos_exige_18_anios_art369_2 :
    ∀ (edad : Anios) (abuso : Bool),
      edad.valor < 18 →
      penaReclutamientoAdultosGDOArt369_2 edad abuso = .exento := by
  intro edad abuso hedad
  unfold penaReclutamientoAdultosGDOArt369_2 edadMinimaAdultoArt369_2
  simp [hedad]

theorem thm_coip_b4_violencia_familiar_nunca_reconoce_fuero_art404 :
    ∀ (fn fp li co ap dom : Bool),
      determinarCompetenciaPenalArt404 true fn fp li co ap dom = .sinFueroViolenciaFamiliar := by
  intro fn fp li co ap dom
  rfl

theorem thm_coip_b4_embriaguez_transito_publico_tolerancia_max_100_mgL_art385 :
    ∀ (alc : Nat),
      alc ≤ 100 →
      (sancionEmbriaguezTransitoArt385 alc true false).penaPrivativa = .exento := by
  intro alc halc
  unfold sancionEmbriaguezTransitoArt385 umbralAlcoholPublicoMgLArt385
  have hnot : ¬(alc > 100) := by omega
  simp [hnot]

theorem thm_coip_b4_danos_materiales_hasta_2_sbu_exentos_art380 :
    ∀ (c : SBU) (susp emb : Bool),
      c.cantidad ≤ 2 →
      (sancionDanosMaterialesTransitoArt380 c susp emb).penaPrivativa = .exento ∧
      (sancionDanosMaterialesTransitoArt380 c susp emb).multaSBU = ⟨0⟩ := by
  intro c susp emb hc
  unfold sancionDanosMaterialesTransitoArt380 umbralBajoDanosSBUArt380
  simp [hc]

theorem thm_coip_b4_desercion_hasta_8_dias_exenta_art357 :
    ∀ (conf comp : Bool) (d : Dias),
      d.valor ≤ 8 →
      penaDesercionArt357 conf d comp = .exento := by
  intro conf comp d hd
  unfold penaDesercionArt357 umbralAusenciaDesercionDiasArt357
  have hdec : decide (d.valor ≤ 8) = true := decide_eq_true hd
  simp [hdec]

theorem thm_coip_b4_arma_civil_renovacion_dentro_90_dias_exenta_art360 :
    ∀ (porte : Bool) (d : Dias),
      d.valor ≤ 90 →
      penaArmaUsoCivilArt360 porte true d = .exento := by
  intro porte d hd
  unfold penaArmaUsoCivilArt360 plazoAnterioridadRenovacionDiasArt360
  have hdec : decide (d.valor ≤ 90) = true := decide_eq_true hd
  simp [hdec]

theorem thm_coip_b4_no_conductor_sin_perdida_puntos_art373 :
    aplicaPerdidaPuntosNoConductorArt373 false = false ∧
    aplicaPerdidaPuntosNoConductorArt373 true = true := by
  constructor <;> rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    penaPanicoEconomicoArt307 true = .anios ⟨5⟩ ⟨7⟩ ∧
    penaPanicoEconomicoArt307 false = .exento ∧
    penaAgiotajeYComercioJustoArt308 true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaAgiotajeYComercioJustoArt308 false = .exento ∧
    penaUsuraArt309 0 = .exento ∧
    penaUsuraArt309 4 = .anios ⟨5⟩ ⟨7⟩ ∧
    penaUsuraArt309 5 = .anios ⟨5⟩ ⟨7⟩ ∧
    penaUsuraArt309 6 = .anios ⟨7⟩ ⟨10⟩ ∧
    penaDivulgacionInfoFinancieraReservadaArt310 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaDivulgacionInfoFinancieraReservadaArt310 false = .exento ∧
    penaOcultamientoInfoFinancieraArt311 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaOcultamientoInfoFinancieraArt311 false = .exento ∧
    penaFalsedadMercadoValoresArt312 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaFalsedadMercadoValoresArt312 false = .exento ∧
    penaDefraudacionesBursatilesArt313 true false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaDefraudacionesBursatilesArt313 true true = .exento ∧
    penaFalsedadesRegistroValoresArt314 false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaFalsedadesRegistroValoresArt314 true = .anios ⟨7⟩ ⟨10⟩ ∧
    penaDeficitSolvenciaSegurosArt315 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaDeficitSolvenciaSegurosArt315 false = .exento ∧
    penaSegurosIlicitosArt316 true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaSegurosIlicitosArt316 false = .exento ∧
    sancionLavadoActivosArt317 ⟨99⟩ false false false false false = (.anios ⟨5⟩ ⟨7⟩, ⟨495⟩) ∧
    sancionLavadoActivosArt317 ⟨100⟩ false false false false false = (.anios ⟨10⟩ ⟨13⟩, ⟨500⟩) ∧
    sancionLavadoActivosArt317 ⟨200⟩ false false false false false = (.anios ⟨10⟩ ⟨13⟩, ⟨1000⟩) ∧
    sancionLavadoActivosArt317 ⟨201⟩ false false false false false = (.anios ⟨19⟩ ⟨22⟩, ⟨1005⟩) ∧
    sancionLavadoActivosArt317 ⟨201⟩ false false false false true = (.anios ⟨22⟩ ⟨22⟩, ⟨1005⟩) ∧
    penaLavadoSinAsociacionArt317 true = .anios ⟨7⟩ ⟨10⟩ ∧
    penaLavadoSinAsociacionArt317 false = .anios ⟨10⟩ ⟨13⟩ ∧
    penaOmisionControlLavadoArt319 true = .meses ⟨6⟩ ⟨12⟩ ∧
    penaOmisionControlLavadoArt319 false = .exento ∧
    penaSimulacionComercioExteriorArt320 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaSimulacionComercioExteriorArt320 false = .exento ∧
    sancionCorrupcionPrivadaArt320_1 false false = (.anios ⟨5⟩ ⟨7⟩, { minimo := ⟨500⟩, maximo := ⟨1000⟩ }) ∧
    sancionCorrupcionPrivadaArt320_1 true false = (.anios ⟨7⟩ ⟨10⟩, { minimo := ⟨500⟩, maximo := ⟨1000⟩ }) ∧
    sancionCorrupcionPrivadaArt320_1 true true = (.anios ⟨10⟩ ⟨10⟩, { minimo := ⟨500⟩, maximo := ⟨1000⟩ }) ∧
    sancionJuridicaCorrupcionPrivadaArt320_1 true = .ninguna ∧
    sancionJuridicaCorrupcionPrivadaArt320_1 false = .multaYDisolucionLiquidacion { minimo := ⟨500⟩, maximo := ⟨1000⟩ } := by
  decide

example :
    penaAlzaPrecioOficialArt321 true = .dias ⟨15⟩ ⟨30⟩ ∧
    penaAlzaPrecioOficialArt321 false = .exento ∧
    penaPanicoFinancieroArt322 true = .anios ⟨5⟩ ⟨7⟩ ∧
    penaPanicoFinancieroArt322 false = .exento ∧
    penaCaptacionIlegalOCambiariaArt323 true = .anios ⟨5⟩ ⟨7⟩ ∧
    penaCaptacionIlegalOCambiariaArt323 false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaInfoFinancieraFalsaAlPublicoArt324 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaInfoFinancieraFalsaAlPublicoArt324 false = .exento ∧
    sancionJuridicaFinancieraArt325 ⟨4⟩ = .multaSola { minimo := ⟨100⟩, maximo := ⟨200⟩ } ∧
    sancionJuridicaFinancieraArt325 ⟨5⟩ = .multaSola { minimo := ⟨200⟩, maximo := ⟨500⟩ } ∧
    sancionJuridicaFinancieraArt325 ⟨9⟩ = .multaSola { minimo := ⟨200⟩, maximo := ⟨500⟩ } ∧
    sancionJuridicaFinancieraArt325 ⟨10⟩ = .multaSola { minimo := ⟨200⟩, maximo := ⟨500⟩ } ∧
    sancionJuridicaFinancieraArt325 ⟨11⟩ = .multaYClausuraDefinitiva { minimo := ⟨500⟩, maximo := ⟨1000⟩ } ∧
    sancionJuridicaFinancieraArt325 ⟨12⟩ = .multaYClausuraDefinitiva { minimo := ⟨500⟩, maximo := ⟨1000⟩ } ∧
    sancionJuridicaFinancieraArt325 ⟨13⟩ = .multaYClausuraDefinitiva { minimo := ⟨500⟩, maximo := ⟨1000⟩ } ∧
    sancionJuridicaFinancieraArt325 ⟨14⟩ = .multaYExtincion { minimo := ⟨1000⟩, maximo := ⟨5000⟩ } ∧
    sancionDescuentosArbitrariosArt326 true = (.anios ⟨1⟩ ⟨3⟩, .multaSola { minimo := ⟨10⟩, maximo := ⟨20⟩ }) ∧
    sancionDescuentosArbitrariosArt326 false = (.exento, .ninguna) ∧
    penaFalsificacionFirmaArt327 false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaFalsificacionFirmaArt327 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaFalsificacionDocumentoArt328 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaFalsificacionDocumentoArt328 false = .anios ⟨5⟩ ⟨7⟩ ∧
    multaFalsedadCertificadoMedicoArt328_1 true = some { minimo := ⟨5⟩, maximo := ⟨10⟩ } ∧
    multaFalsedadCertificadoMedicoArt328_1 false = none ∧
    penaFalsificacionRecetasArt329 true = .meses ⟨6⟩ ⟨24⟩ ∧
    penaFalsificacionRecetasArt329 false = .exento ∧
    sancionEjercicioIlegalProfesionArt330 false = (.meses ⟨6⟩ ⟨24⟩, ⟨0⟩) ∧
    sancionEjercicioIlegalProfesionArt330 true = (.meses ⟨3⟩ ⟨12⟩, ⟨6⟩) ∧
    sancionObstaculizacionElectoralArt331 false ⟨4⟩ = (.anios ⟨3⟩ ⟨5⟩, ⟨0⟩) ∧
    sancionObstaculizacionElectoralArt331 true ⟨4⟩ = (.anios ⟨3⟩ ⟨5⟩, ⟨8⟩) ∧
    penaSustraccionPapeletasArt332 true = .meses ⟨6⟩ ⟨24⟩ ∧
    penaSustraccionPapeletasArt332 false = .exento ∧
    penaVotoFraudulentoArt333 true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaVotoFraudulentoArt333 false = .exento ∧
    sancionAlteracionResultadosElectoralesArt334 false ⟨6⟩ = (.anios ⟨5⟩ ⟨7⟩, ⟨0⟩) ∧
    sancionAlteracionResultadosElectoralesArt334 true ⟨6⟩ = (.anios ⟨5⟩ ⟨7⟩, ⟨12⟩) ∧
    perdidaDerechosParticipacionMesesArt335 true = ⟨6⟩ ∧
    perdidaDerechosParticipacionMesesArt335 false = ⟨0⟩ := by
  decide

example :
    penaRebelionArt336 true false = .exento ∧
    penaRebelionArt336 false false = .anios ⟨5⟩ ⟨7⟩ ∧
    penaRebelionArt336 false true = .anios ⟨7⟩ ⟨10⟩ ∧
    penaDestruccionBienesDefensaArt337 true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaDestruccionBienesDefensaArt337 false = .exento ∧
    sancionUsurpacionMandoArt338 true = (.anios ⟨5⟩ ⟨7⟩, ⟨6⟩) ∧
    sancionUsurpacionMandoArt338 false = (.exento, ⟨0⟩) ∧
    penaActosHostilesEstadoArt339 true = .anios ⟨10⟩ ⟨13⟩ ∧
    penaActosHostilesEstadoArt339 false = .exento ∧
    penaQuebrantamientoTreguaArt340 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaQuebrantamientoTreguaArt340 false = .exento ∧
    penaTentativaMagninicidioArt341 true = .anios ⟨10⟩ ⟨13⟩ ∧
    penaTentativaMagninicidioArt341 false = .exento ∧
    penaSedicionArt342 .alzamientoConArmas false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaSedicionArt342 .incitacion false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaSedicionArt342 .apologiaONoEvitar false = .meses ⟨6⟩ ⟨12⟩ ∧
    penaSedicionArt342 .apologiaONoEvitar true = .anios ⟨5⟩ ⟨7⟩ ∧
    penaInsubordinacionArt343 false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaInsubordinacionArt343 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaAbstencionOperacionesConmocionArt344 true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaAbstencionOperacionesConmocionArt344 false = .exento ∧
    penaSabotajeArt345 false = .anios ⟨5⟩ ⟨7⟩ ∧
    penaSabotajeArt345 true = .anios ⟨7⟩ ⟨10⟩ ∧
    penaParalizacionServicioPublicoArt346 true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaParalizacionServicioPublicoArt346 false = .exento ∧
    penaDestruccionRegistrosPublicosArt347 true = .anios ⟨7⟩ ⟨10⟩ ∧
    penaDestruccionRegistrosPublicosArt347 false = .exento ∧
    penaDiscordiaCiudadanaArt348 true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaDiscordiaCiudadanaArt348 false = .exento ∧
    penaGruposSubversivosArt349 true = .anios ⟨5⟩ ⟨7⟩ ∧
    penaGruposSubversivosArt349 false = .exento ∧
    penaInstruccionMilitarSinPermisoArt350 true = .meses ⟨6⟩ ⟨24⟩ ∧
    penaInstruccionMilitarSinPermisoArt350 false = .exento ∧
    penaIngresoZonaSeguridadArt351 true = .meses ⟨6⟩ ⟨24⟩ ∧
    penaIngresoZonaSeguridadArt351 false = .exento ∧
    penaObstaculizacionSocorroCalamidadArt352 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaObstaculizacionSocorroCalamidadArt352 false = .exento := by
  decide

example :
    penaTraicionPatriaArt353 false = .anios ⟨7⟩ ⟨10⟩ ∧
    penaTraicionPatriaArt353 true = .anios ⟨10⟩ ⟨13⟩ ∧
    penaEspionajeArt354 false = .anios ⟨7⟩ ⟨10⟩ ∧
    penaEspionajeArt354 true = .anios ⟨10⟩ ⟨13⟩ ∧
    penaOmisionAbastecimientoTropasArt355 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaOmisionAbastecimientoTropasArt355 false = .exento ∧
    penaSeguridadOperacionesMilitaresArt356 true ⟨4⟩ false = .exento ∧
    penaSeguridadOperacionesMilitaresArt356 true ⟨5⟩ false = .exento ∧
    penaSeguridadOperacionesMilitaresArt356 true ⟨6⟩ false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaSeguridadOperacionesMilitaresArt356 true ⟨6⟩ true = .anios ⟨3⟩ ⟨3⟩ ∧
    penaSeguridadOperacionesMilitaresArt356 false ⟨0⟩ false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaSeguridadOperacionesMilitaresArt356 false ⟨0⟩ true = .anios ⟨5⟩ ⟨5⟩ ∧
    penaDesercionArt357 true ⟨7⟩ false = .exento ∧
    penaDesercionArt357 true ⟨8⟩ false = .exento ∧
    penaDesercionArt357 true ⟨9⟩ false = .meses ⟨3⟩ ⟨12⟩ ∧
    penaDesercionArt357 true ⟨9⟩ true = .meses ⟨12⟩ ⟨12⟩ ∧
    penaOmisionAvisoDesercionArt358 false = .meses ⟨3⟩ ⟨12⟩ ∧
    penaOmisionAvisoDesercionArt358 true = .meses ⟨12⟩ ⟨12⟩ ∧
    penaArmaUsoCivilArt360 false true ⟨89⟩ = .exento ∧
    penaArmaUsoCivilArt360 false true ⟨90⟩ = .exento ∧
    penaArmaUsoCivilArt360 false true ⟨91⟩ = .meses ⟨6⟩ ⟨12⟩ ∧
    penaArmaUsoCivilArt360 true true ⟨91⟩ = .anios ⟨3⟩ ⟨5⟩ ∧
    penaArmaUsoPrivativoArt360_1 false = .anios ⟨10⟩ ⟨13⟩ ∧
    penaArmaUsoPrivativoArt360_1 true = .anios ⟨19⟩ ⟨22⟩ ∧
    penaArmasNoAutorizadasArt361 false = .anios ⟨5⟩ ⟨7⟩ ∧
    penaArmasNoAutorizadasArt361 true = .anios ⟨7⟩ ⟨10⟩ ∧
    penaTraficoArmasArt362 .baseSinAutorizacion = .anios ⟨16⟩ ⟨19⟩ ∧
    penaTraficoArmasArt362 .patrocinioODireccion = .anios ⟨19⟩ ⟨22⟩ ∧
    penaTraficoArmasArt362 .quimicaBiologicaNuclearOConflictoBelico = .anios ⟨22⟩ ⟨26⟩ ∧
    penaUsoIndebidoUniformesArt362_1 true true true = .exento ∧
    penaUsoIndebidoUniformesArt362_1 false false false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaUsoIndebidoUniformesArt362_1 false true false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaUsoIndebidoUniformesArt362_1 false true true = .anios ⟨5⟩ ⟨7⟩ ∧
    penaComercioIlegalUniformesArt362_2 false false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaComercioIlegalUniformesArt362_2 false true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaComercioIlegalUniformesArt362_2 true true = .anios ⟨5⟩ ⟨7⟩ ∧
    penaInstigacionPublicaArt363 true = .meses ⟨6⟩ ⟨24⟩ ∧
    penaInstigacionPublicaArt363 false = .exento ∧
    penaIncendioArt364 true = .anios ⟨10⟩ ⟨13⟩ ∧
    penaIncendioArt364 false = .exento ∧
    penaApologiaArt365 true = .dias ⟨15⟩ ⟨30⟩ ∧
    penaApologiaArt365 false = .exento := by
  decide

example :
    penaTerrorismoArt366 .base false = .anios ⟨19⟩ ⟨22⟩ ∧
    penaTerrorismoArt366 .numeral1a9 false = .anios ⟨22⟩ ⟨26⟩ ∧
    penaTerrorismoArt366 .conMuerte false = .anios ⟨26⟩ ⟨30⟩ ∧
    penaTerrorismoArt366 .conMuerte true = .meses ⟨480⟩ ⟨480⟩ ∧
    sancionFinanciacionTerrorismoArt367 ⟨5000⟩ true ⟨22⟩ = (.anios ⟨22⟩ ⟨26⟩, ⟨10000⟩, ⟨44⟩) ∧
    sancionFinanciacionTerrorismoArt367 ⟨5000⟩ false ⟨22⟩ = (.anios ⟨22⟩ ⟨26⟩, ⟨10000⟩, ⟨0⟩) ∧
    penaDelincuenciaOrganizadaArt369 2 ⟨6⟩ false false .integranteConstituyente = .exento ∧
    penaDelincuenciaOrganizadaArt369 3 ⟨5⟩ false false .integranteConstituyente = .exento ∧
    penaDelincuenciaOrganizadaArt369 3 ⟨6⟩ false false .integranteConstituyente = .anios ⟨22⟩ ⟨26⟩ ∧
    penaDelincuenciaOrganizadaArt369 3 ⟨6⟩ false true .integranteConstituyente = .anios ⟨26⟩ ⟨30⟩ ∧
    penaDelincuenciaOrganizadaArt369 3 ⟨6⟩ false false .direccionMandoOFinanciamiento = .anios ⟨26⟩ ⟨30⟩ ∧
    penaDelincuenciaOrganizadaArt369 3 ⟨6⟩ false true .direccionMandoOFinanciamiento = .anios ⟨30⟩ ⟨34⟩ ∧
    penaDelincuenciaOrganizadaArt369 3 ⟨6⟩ false false .colaboradorExterno = .anios ⟨10⟩ ⟨13⟩ ∧
    penaDelincuenciaOrganizadaArt369 3 ⟨6⟩ false true .colaboradorExterno = .anios ⟨19⟩ ⟨22⟩ ∧
    penaDelincuenciaOrganizadaArt369 4 ⟨7⟩ true true .colaboradorExterno = .exento ∧
    penaReclutamientoNNAArt369_1 true = .anios ⟨22⟩ ⟨26⟩ ∧
    penaReclutamientoNNAArt369_1 false = .exento ∧
    penaReclutamientoAdultosGDOArt369_2 ⟨17⟩ false = .exento ∧
    penaReclutamientoAdultosGDOArt369_2 ⟨18⟩ false = .anios ⟨10⟩ ⟨13⟩ ∧
    penaReclutamientoAdultosGDOArt369_2 ⟨19⟩ true = .anios ⟨13⟩ ⟨16⟩ ∧
    penaFacilitacionInfraGDOArt369_3 false = .anios ⟨10⟩ ⟨13⟩ ∧
    penaFacilitacionInfraGDOArt369_3 true = .anios ⟨13⟩ ⟨16⟩ ∧
    penaPertenenciaFuncionalGDOArt369_4 true true = .exento ∧
    penaPertenenciaFuncionalGDOArt369_4 false false = .anios ⟨13⟩ ⟨16⟩ ∧
    penaPertenenciaFuncionalGDOArt369_4 false true = .anios ⟨22⟩ ⟨26⟩ ∧
    penaAsociacionIlicitaArt370 1 ⟨4⟩ = .exento ∧
    penaAsociacionIlicitaArt370 2 ⟨5⟩ = .exento ∧
    penaAsociacionIlicitaArt370 2 ⟨4⟩ = .anios ⟨3⟩ ⟨5⟩ ∧
    penaAsociacionIlicitaArt370 3 ⟨4⟩ = .anios ⟨3⟩ ⟨5⟩ ∧
    sancionSemisumergiblesArt370_1 true true true = (.exento, { minimo := ⟨0⟩, maximo := ⟨0⟩ }) ∧
    sancionSemisumergiblesArt370_1 false false false = (.anios ⟨7⟩ ⟨10⟩, { minimo := ⟨200⟩, maximo := ⟨500⟩ }) ∧
    sancionSemisumergiblesArt370_1 false true false = (.anios ⟨10⟩ ⟨13⟩, { minimo := ⟨600⟩, maximo := ⟨600⟩ }) ∧
    sancionSemisumergiblesArt370_1 false true true = (.meses ⟨208⟩ ⟨208⟩, { minimo := ⟨600⟩, maximo := ⟨600⟩ }) := by
  decide

example :
    procedePenaNaturalTransitoArt372 true 0 0 = false ∧
    procedePenaNaturalTransitoArt372 true 1 0 = true ∧
    procedePenaNaturalTransitoArt372 true 4 0 = true ∧
    procedePenaNaturalTransitoArt372 true 5 0 = false ∧
    procedePenaNaturalTransitoArt372 true 0 1 = true ∧
    procedePenaNaturalTransitoArt372 true 0 2 = true ∧
    procedePenaNaturalTransitoArt372 true 0 3 = false ∧
    aplicaPerdidaPuntosNoConductorArt373 false = false ∧
    aplicaPerdidaPuntosNoConductorArt373 true = true ∧
    aplicarAgravanteTransitoArt374 ⟨24⟩ false true = ⟨24⟩ ∧
    aplicarAgravanteTransitoArt374 ⟨24⟩ true false = ⟨36⟩ ∧
    suspensionLicenciaVehiculoDelitoMesesArt375 true ⟨36⟩ = ⟨36⟩ ∧
    suspensionLicenciaVehiculoDelitoMesesArt375 false ⟨36⟩ = ⟨0⟩ ∧
    (sancionMuerteEmbriaguezTransitoArt376 true).penaPrivativa = .anios ⟨10⟩ ⟨12⟩ ∧
    (sancionMuerteEmbriaguezTransitoArt376 true).revocatoriaDefinitiva = true ∧
    (sancionMuerteEmbriaguezTransitoArt376 false).penaPrivativa = .exento ∧
    (sancionMuerteCulposaTransitoArt377 false).penaPrivativa = .anios ⟨1⟩ ⟨3⟩ ∧
    (sancionMuerteCulposaTransitoArt377 false).suspensionLicenciaMeses = ⟨6⟩ ∧
    (sancionMuerteCulposaTransitoArt377 true).penaPrivativa = .anios ⟨3⟩ ⟨5⟩ ∧
    penaMuerteObraViaPublicaArt378 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaMuerteObraViaPublicaArt378 false = .exento ∧
    ajusteLesionesTransitoArt379 ⟨12⟩ ⟨36⟩ false = (⟨9⟩, 10, ⟨0⟩) ∧
    ajusteLesionesTransitoArt379 ⟨12⟩ ⟨36⟩ true = (⟨48⟩, 0, ⟨24⟩) ∧
    (sancionDanosMaterialesTransitoArt380 ⟨1⟩ false false).multaSBU = ⟨0⟩ ∧
    (sancionDanosMaterialesTransitoArt380 ⟨2⟩ false false).multaSBU = ⟨0⟩ ∧
    (sancionDanosMaterialesTransitoArt380 ⟨3⟩ false false).multaSBU = ⟨2⟩ ∧
    (sancionDanosMaterialesTransitoArt380 ⟨3⟩ false false).reduccionPuntos = 6 ∧
    (sancionDanosMaterialesTransitoArt380 ⟨3⟩ true false).multaSBU = ⟨5⟩ ∧
    (sancionDanosMaterialesTransitoArt380 ⟨6⟩ false false).multaSBU = ⟨2⟩ ∧
    (sancionDanosMaterialesTransitoArt380 ⟨7⟩ false false).multaSBU = ⟨4⟩ ∧
    (sancionDanosMaterialesTransitoArt380 ⟨7⟩ false false).reduccionPuntos = 9 ∧
    (sancionDanosMaterialesTransitoArt380 ⟨7⟩ true false).multaSBU = ⟨7⟩ ∧
    (sancionDanosMaterialesTransitoArt380 ⟨3⟩ false true).penaPrivativa = .dias ⟨30⟩ ⟨45⟩ ∧
    (sancionDanosMaterialesTransitoArt380 ⟨7⟩ false true).penaPrivativa = .dias ⟨30⟩ ⟨45⟩ ∧
    sancionExcesoPasajerosArt381 true = (.meses ⟨6⟩ ⟨12⟩, ⟨6⟩, ⟨12⟩) ∧
    sancionExcesoPasajerosArt381 false = (.exento, ⟨0⟩, ⟨0⟩) ∧
    sancionDanosMecanicosArt382 true = (.dias ⟨30⟩ ⟨180⟩, ⟨30⟩, ⟨180⟩) ∧
    sancionDanosMecanicosArt382 false = (.exento, ⟨0⟩, ⟨0⟩) ∧
    (sancionConduccionSustanciasArt384 true).penaPrivativa = .dias ⟨30⟩ ⟨30⟩ ∧
    (sancionConduccionSustanciasArt384 true).reduccionPuntos = 15 ∧
    (sancionConduccionSustanciasArt384 true).retencionVehiculoHoras = ⟨24⟩ ∧
    (sancionConduccionSustanciasArt384 false).penaPrivativa = .exento := by
  decide

example :
    (sancionEmbriaguezTransitoArt385 299 false false).penaPrivativa = .exento ∧
    (sancionEmbriaguezTransitoArt385 300 false false).penaPrivativa = .dias ⟨5⟩ ⟨5⟩ ∧
    (sancionEmbriaguezTransitoArt385 300 false false).multaSBU = ⟨1⟩ ∧
    (sancionEmbriaguezTransitoArt385 300 false false).reduccionPuntos = 5 ∧
    (sancionEmbriaguezTransitoArt385 300 false false).retencionVehiculoHoras = ⟨24⟩ ∧
    (sancionEmbriaguezTransitoArt385 800 false false).penaPrivativa = .dias ⟨5⟩ ⟨5⟩ ∧
    (sancionEmbriaguezTransitoArt385 801 false false).penaPrivativa = .dias ⟨15⟩ ⟨15⟩ ∧
    (sancionEmbriaguezTransitoArt385 801 false false).multaSBU = ⟨2⟩ ∧
    (sancionEmbriaguezTransitoArt385 801 false false).reduccionPuntos = 10 ∧
    (sancionEmbriaguezTransitoArt385 801 false false).retencionVehiculoHoras = ⟨24⟩ ∧
    (sancionEmbriaguezTransitoArt385 1200 false false).penaPrivativa = .dias ⟨15⟩ ⟨15⟩ ∧
    (sancionEmbriaguezTransitoArt385 1201 false false).penaPrivativa = .dias ⟨30⟩ ⟨30⟩ ∧
    (sancionEmbriaguezTransitoArt385 1201 false false).multaSBU = ⟨3⟩ ∧
    (sancionEmbriaguezTransitoArt385 1201 false false).suspensionLicenciaDias = ⟨60⟩ ∧
    (sancionEmbriaguezTransitoArt385 1201 false false).retencionVehiculoHoras = ⟨24⟩ ∧
    (sancionEmbriaguezTransitoArt385 99 true false).penaPrivativa = .exento ∧
    (sancionEmbriaguezTransitoArt385 100 true false).penaPrivativa = .exento ∧
    (sancionEmbriaguezTransitoArt385 101 true false).penaPrivativa = .dias ⟨90⟩ ⟨90⟩ ∧
    (sancionEmbriaguezTransitoArt385 101 true false).reduccionPuntos = 30 ∧
    (sancionEmbriaguezTransitoArt385 101 true false).retencionVehiculoHoras = ⟨24⟩ ∧
    (sancionEmbriaguezTransitoArt385 0 true true).penaPrivativa = .dias ⟨90⟩ ⟨90⟩ ∧
    multaContravencionTransito3Art388 false false = ⟨4000⟩ ∧
    multaContravencionTransito3Art388 true false = ⟨0⟩ ∧
    multaContravencionTransito4Art389 false true ⟨29⟩ = ⟨0⟩ ∧
    multaContravencionTransito4Art389 false true ⟨30⟩ = ⟨0⟩ ∧
    multaContravencionTransito4Art389 false true ⟨31⟩ = ⟨3000⟩ ∧
    multaContravencionTransito4Art389 true false ⟨40⟩ = ⟨0⟩ ∧
    multaContravencionTransito5Art390 true = ⟨1500⟩ ∧
    multaContravencionTransito5Art390 false = ⟨0⟩ ∧
    multaContravencionTransito6Art391 true ⟨64⟩ = ⟨0⟩ ∧
    multaContravencionTransito6Art391 true ⟨65⟩ = ⟨1000⟩ ∧
    multaContravencionTransito6Art391 true ⟨66⟩ = ⟨1000⟩ ∧
    multaContravencionTransito6Art391 false ⟨20⟩ = ⟨1000⟩ ∧
    multaContravencionTransito7Art392 true ⟨29⟩ = ⟨0⟩ ∧
    multaContravencionTransito7Art392 true ⟨30⟩ = ⟨0⟩ ∧
    multaContravencionTransito7Art392 true ⟨31⟩ = ⟨500⟩ ∧
    multaContravencionTransito7Art392 false ⟨0⟩ = ⟨500⟩ := by
  decide

example :
    penaContravencion1Art393 true false = .exento ∧
    penaContravencion1Art393 false true = .trabajoComunitario ⟨1⟩ ⟨50⟩ ∧
    penaContravencion1Art393 false false = .dias ⟨1⟩ ⟨5⟩ ∧
    penaContravencion2Art394 true = .dias ⟨5⟩ ⟨10⟩ ∧
    penaContravencion2Art394 false = .exento ∧
    penaContravencion3Art395 true = .dias ⟨10⟩ ⟨15⟩ ∧
    penaContravencion3Art395 false = .exento ∧
    penaContravencion4Art396 true ⟨0⟩ = .exento ∧
    penaContravencion4Art396 true ⟨1⟩ = .dias ⟨15⟩ ⟨30⟩ ∧
    penaContravencion4Art396 true ⟨2⟩ = .dias ⟨15⟩ ⟨30⟩ ∧
    penaContravencion4Art396 true ⟨3⟩ = .dias ⟨15⟩ ⟨30⟩ ∧
    penaContravencion4Art396 true ⟨4⟩ = .exento ∧
    penaContravencion4Art396 false ⟨0⟩ = .dias ⟨15⟩ ⟨30⟩ ∧
    sancionEscenarioDeportivoArt397 false = (.trabajoComunitario ⟨50⟩ ⟨100⟩, ⟨0⟩, ⟨12⟩) ∧
    sancionEscenarioDeportivoArt397 true = (.dias ⟨1⟩ ⟨10⟩, ⟨2500⟩, ⟨12⟩) ∧
    bajoJurisdiccionPenalEcuadorArt400 true false = true ∧
    bajoJurisdiccionPenalEcuadorArt400 true true = false ∧
    procedeJurisdiccionLesaHumanidadArt401 false = true ∧
    procedeJurisdiccionLesaHumanidadArt401 true = false ∧
    esProrrogableCompetenciaPenalArt403 true = true ∧
    esProrrogableCompetenciaPenalArt403 false = false ∧
    determinarCompetenciaPenalArt404 true true true true true true true = .sinFueroViolenciaFamiliar ∧
    determinarCompetenciaPenalArt404 false true true true true true true = .corteNacional ∧
    determinarCompetenciaPenalArt404 false false true true true true true = .corteProvincial ∧
    determinarCompetenciaPenalArt404 false false false true false false false = .juezLugarInfraccion ∧
    determinarCompetenciaPenalArt404 false false false true true false false = .juezLugarConsumacion ∧
    determinarCompetenciaPenalArt404 false false false false false true false = .juezAprehension ∧
    determinarCompetenciaPenalArt404 false false false false false false true = .juezDomicilioProcesado ∧
    determinarCompetenciaPenalArt404 false false false false false false false = .juezCapitalRepublica := by
  decide

end LeyesEc.Fase7B.NivelA.COIP.Bloque04
