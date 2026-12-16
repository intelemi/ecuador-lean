import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ProduccionImportacionComercializacionYExpendioDeMe

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos, sin evaluación nativa)
de la **Ley de Producción, Importación, Comercialización y Expendio de Medicamentos Genéricos de Uso Humano**
(Codificación 2005-019, R.O. 162, 09-12-2005; 32/32 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Arts. 4, 7, 8, 9, 10 y 11 constan en el corpus con `estado = "derogado"` y se clasifican
    como `.no_operativa` con `funcionesAsociadas := []`.
  - Art. 22 permanece `vigente` en el corpus tipificando la sanción escalonada (`1` mes, `2` meses
    sin remuneración y destitución a la `3.ª` ocasión) por omisión del Director del Instituto Nacional
    de Higiene respecto a la resolución que preveía el derogado Art. 10.
  - Art. 16 exige a los laboratorios farmacéuticos nacionales producir al menos el `20 %` (`2000` bps)
    de medicamentos genéricos de acuerdo a su especialidad.
  - Arts. 19–27 formalizan las penas privativas de libertad (en meses), multas (en USD),
    suspensiones y clausuras por infracciones de calidad, expiración (`< 12` meses), prescripción,
    existencia, sobreprecio y acuerdos fraudulentos.
-/

set_option maxRecDepth 200000
set_option maxHeartbeats 400000

namespace LeyesEc.Fase7D.NivelB.L4_ProduccionImportacionComercializacionYExpendioDeMe

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (32/32 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-produccion-importacion-comercializacion-y-expendio-de-me"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 32
  , fechaVigenciaDesde := 20051209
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive IntegranteConsejoPreciosArt3 where
  | ministroSaludPublica
  | ministroComercioExterior
  | delegadoQuimicosFarmaceuticos
  | asoprofar
  | alafar
  | alfe
  | juntaBeneficenciaGuayaquil
  | solca
  | federacionPropietariosFarmacias
  | federacionMedicaNacional
  | decanoFacultadesMedicina
  | directorGeneralIESS
  | otraEntidad
  deriving DecidableEq, Repr, BEq

inductive RolConsejoPreciosArt3 where
  | miembroPlenoVozYVoto
  | participanteVozSinVoto
  | noIntegrante
  deriving DecidableEq, Repr, BEq

inductive CausalAdquisicionMarcaArt6 where
  | ninguna
  | medicamentoEspecialFueraCNMB
  | marcaSimilarCalidadMenorPrecio
  | emergenciaSanitariaOFuerzaMayor
  deriving DecidableEq, Repr, BEq

inductive NivelReincidencia where
  | primeraVez
  | segundaVez
  | terceraOMas
  deriving DecidableEq, Repr, BEq

inductive MedidaComplementariaSancion where
  | ninguna
  | suspensionPermisoAnio (meses : Meses)
  | inhabilitacionContratosPublicoPrivado
  | destitucionCargo
  | suspensionProfesionalDias (minDias maxDias : Dias)
  | suspensionPermisoLocal (meses : Meses)
  | clausuraDefinitivaOSuspensionImportacion
  | clausuraLocalFarmaceutico
  deriving DecidableEq, Repr, BEq

structure SancionMedicamentos where
  aplica : Bool
  prisionMesesMin : Meses
  prisionMesesMax : Meses
  multaUSDMin : DolaresUSD
  multaUSDMax : DolaresUSD
  sinRemuneracionMeses : Meses
  medidaComplementaria : MedidaComplementariaSancion
  deriving DecidableEq, Repr, BEq

def sancionNula : SancionMedicamentos :=
  { aplica := false
  , prisionMesesMin := ⟨0⟩
  , prisionMesesMax := ⟨0⟩
  , multaUSDMin := ⟨0⟩
  , multaUSDMax := ⟨0⟩
  , sinRemuneracionMeses := ⟨0⟩
  , medidaComplementaria := .ninguna
  }

inductive AutoridadAdministrativaArt28 where
  | ministroSaludPublica
  | directorGeneralSalud
  | directorProvincialDelegado
  | otraAutoridad
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt19GravedadPena : FormalisationBoundary :=
  { unidadId := "art-19"
  , conceptoIndeterminado :=
      "Graduación de la pena privativa de libertad entre 6 y 12 meses según la gravedad de la infracción"
  , motivoAbstencion :=
      "La dosimetría penal concreta dentro del rango de 6 a 12 meses depende de la gravedad fáctica apreciada por el juzgador."
  , autoridadInterprete :=
      "Juez competente en materia penal"
  }

def fronteraArt23GraduacionMultaYSuspension : FormalisationBoundary :=
  { unidadId := "art-23"
  , conceptoIndeterminado :=
      "Graduación de la multa (25 a 50 USD) y de la suspensión profesional (30 a 90 días) previo informe del Tribunal de Honor"
  , motivoAbstencion :=
      "La determinación exacta del monto y días de suspensión dentro del rango legal exige valoración disciplinaria individualizada."
  , autoridadInterprete :=
      "Ministerio de Salud Pública previo informe del Tribunal de Honor del colegio médico respectivo"
  }

def fronteraArt25MargenYGravedadSobreprecio : FormalisationBoundary :=
  { unidadId := "art-25"
  , conceptoIndeterminado :=
      "Graduación de prisión (6 a 24 meses) y multa (2.000 a 10.000 USD) por elevación sobre precio y margen oficial"
  , motivoAbstencion :=
      "La individualización de la pena y multa dentro de los márgenes legales depende de las circunstancias del alza."
  , autoridadInterprete :=
      "Autoridad de salud competente y juez penal"
  }

-- ============================================================================
-- 4. Funciones ejecutables y constantes por unidad normativa
-- ============================================================================

-- Art. 2
def esMedicamentoGenericoValidoArt2
    (registradoYComercializadoConDCIOCanonico : Bool)
    (patenteInvencionExpirada : Bool)
    (mantieneCalidadSeguridadEficaciaMarca : Bool) : Bool :=
  registradoYComercializadoConDCIOCanonico &&
  patenteInvencionExpirada &&
  mantieneCalidadSeguridadEficaciaMarca

-- Art. 3
def rolEnConsejoPreciosArt3 (i : IntegranteConsejoPreciosArt3) : RolConsejoPreciosArt3 :=
  match i with
  | .ministroSaludPublica => .miembroPlenoVozYVoto
  | .ministroComercioExterior => .miembroPlenoVozYVoto
  | .delegadoQuimicosFarmaceuticos => .miembroPlenoVozYVoto
  | .asoprofar => .participanteVozSinVoto
  | .alafar => .participanteVozSinVoto
  | .alfe => .participanteVozSinVoto
  | .juntaBeneficenciaGuayaquil => .participanteVozSinVoto
  | .solca => .participanteVozSinVoto
  | .federacionPropietariosFarmacias => .participanteVozSinVoto
  | .federacionMedicaNacional => .participanteVozSinVoto
  | .decanoFacultadesMedicina => .participanteVozSinVoto
  | .directorGeneralIESS => .participanteVozSinVoto
  | .otraEntidad => .noIntegrante

def fijaPrecioMedicamentoConsumidorArt3
    (i : IntegranteConsejoPreciosArt3) (sedeQuitoJurisdiccionNacional : Bool) : Bool :=
  rolEnConsejoPreciosArt3 i == .miembroPlenoVozYVoto && sedeQuitoJurisdiccionNacional

-- Art. 5
def precioVentaPermitidoArt5 (pvpCentavos precioFijadoCentavos : CentavosUSD) : Bool :=
  decide (pvpCentavos.valor ≤ precioFijadoCentavos.valor)

-- Art. 6
def puedeAdquirirMedicamentoMarcaSectorPublicoArt6
    (esGenericoCNMB : Bool)
    (causal : CausalAdquisicionMarcaArt6)
    (cantidadImportante autorizacionAutoridadInmediataSuperior : Bool) : Bool :=
  if esGenericoCNMB then true
  else
    match causal with
    | .ninguna => false
    | .emergenciaSanitariaOFuerzaMayor => true
    | .medicamentoEspecialFueraCNMB =>
        if cantidadImportante then autorizacionAutoridadInmediataSuperior else true
    | .marcaSimilarCalidadMenorPrecio =>
        if cantidadImportante then autorizacionAutoridadInmediataSuperior else true

-- Art. 12 y Art. 13
def registroTerapeuticoCompletoArt12
    (elaboradoPorConasa actualizadoPermanente incluyeGenericosNacImp propiedadesDciYEquivMarca : Bool) : Bool :=
  elaboradoPorConasa && actualizadoPermanente && incluyeGenericosNacImp && propiedadesDciYEquivMarca

def cumpleDifusionRegistroArt13
    (difundeAProfesionalesYFarmacias campanasConsumoMedios : Bool) : Bool :=
  difundeAProfesionalesYFarmacias && campanasConsumoMedios

-- Art. 14 y Art. 15
def recetaCumplePrescripcionGenericoArt14
    (esEmergenciaMedica incluyeMarcaYGenerico : Bool) : Bool :=
  esEmergenciaMedica || incluyeMarcaYGenerico

def establecimientoOfreceEquivalenteArt15
    (autorizadoParaVenta ofreceEquivalenteGenerico : Bool) : Bool :=
  autorizadoParaVenta && ofreceEquivalenteGenerico

-- Art. 16: al menos 20 % (2000 bps) de medicamentos genéricos según especialidad
def cuotaMinimaGenericosBpsArt16 : PuntosBase := ⟨2000⟩

def cumpleCuotaProduccionGenericosArt16
    (esLaboratorioNacional : Bool)
    (produccionGenericos produccionTotal : Nat) : Bool :=
  if !esLaboratorioNacional then true
  else if produccionTotal == 0 then false
  else decide (produccionGenericos * 10000 ≥ produccionTotal * cuotaMinimaGenericosBpsArt16.valor)

-- Art. 17 y Art. 18
def propagandaPermitidaArt17 (esPropagandaNegativaSobreGenericos : Bool) : Bool :=
  !esPropagandaNegativaSobreGenericos

def puedeDenunciarYDestinoMultaArt18
    (cualquierCiudadanoDenuncia multasDestinadasPromocionGenericos : Bool) : Bool :=
  cualquierCiudadanoDenuncia && multasDestinadasPromocionGenericos

-- Art. 19: prisión 6 a 12 meses, multa 15.000 USD; reincidencia: suspensión permiso 12 meses (1 año)
def prisionMinArt19 : Meses := ⟨6⟩
def prisionMaxArt19 : Meses := ⟨12⟩
def multaArt19 : DolaresUSD := ⟨15000⟩
def suspensionReincidenciaMesesArt19 : Meses := ⟨12⟩

def sancionProduccionDefectuosaArt19
    (incumpleCalidadCantidadEficacia reincidencia : Bool) : SancionMedicamentos :=
  if !incumpleCalidadCantidadEficacia then sancionNula
  else
    { aplica := true
    , prisionMesesMin := prisionMinArt19
    , prisionMesesMax := prisionMaxArt19
    , multaUSDMin := multaArt19
    , multaUSDMax := multaArt19
    , sinRemuneracionMeses := ⟨0⟩
    , medidaComplementaria :=
        if reincidencia then .suspensionPermisoAnio suspensionReincidenciaMesesArt19
        else .ninguna
    }

-- Art. 20: importación dolosa sin calidad/cantidad/eficacia/seguridad: 6 a 12 meses, 15.000 USD, inhabilitación
def prisionMinArt20 : Meses := ⟨6⟩
def prisionMaxArt20 : Meses := ⟨12⟩
def multaArt20 : DolaresUSD := ⟨15000⟩

def sancionImportacionDolosaArt20
    (doloEIncumpleNormas : Bool) : SancionMedicamentos :=
  if !doloEIncumpleNormas then sancionNula
  else
    { aplica := true
    , prisionMesesMin := prisionMinArt20
    , prisionMesesMax := prisionMaxArt20
    , multaUSDMin := multaArt20
    , multaUSDMax := multaArt20
    , sinRemuneracionMeses := ⟨0⟩
    , medidaComplementaria := .inhabilitacionContratosPublicoPrivado
    }

-- Art. 21: expiración < 12 meses (1 año) desde recepción en sector público (salvo degradables): 1 a 12 meses, 15.000 USD
def expiracionMinimaMesesArt21 : Meses := ⟨12⟩
def prisionMinArt21 : Meses := ⟨1⟩
def prisionMaxArt21 : Meses := ⟨12⟩
def multaArt21 : DolaresUSD := ⟨15000⟩

def sancionMedicinasProximasExpirarArt21
    (entidadSectorPublico : Bool)
    (mesesHastaExpiracion : Meses)
    (seDegradaPorNaturaleza : Bool) : SancionMedicamentos :=
  if !entidadSectorPublico || seDegradaPorNaturaleza then sancionNula
  else if mesesHastaExpiracion.valor < expiracionMinimaMesesArt21.valor then
    { aplica := true
    , prisionMesesMin := prisionMinArt21
    , prisionMesesMax := prisionMaxArt21
    , multaUSDMin := multaArt21
    , multaUSDMax := multaArt21
    , sinRemuneracionMeses := ⟨0⟩
    , medidaComplementaria := .ninguna
    }
  else sancionNula

-- Art. 22: omisión Director INH: 1 mes sin remuneración (1.ª), 2 meses (2.ª), destitución (3.ª)
def mesesSinRemuneracionPrimeraArt22 : Meses := ⟨1⟩
def mesesSinRemuneracionSegundaArt22 : Meses := ⟨2⟩

def sancionOmisionResolucionDirectorINHArt22
    (omitioEnPlazo : Bool) (nivel : NivelReincidencia) : SancionMedicamentos :=
  if !omitioEnPlazo then sancionNula
  else
    match nivel with
    | .primeraVez =>
        { sancionNula with aplica := true, sinRemuneracionMeses := mesesSinRemuneracionPrimeraArt22 }
    | .segundaVez =>
        { sancionNula with aplica := true, sinRemuneracionMeses := mesesSinRemuneracionSegundaArt22 }
    | .terceraOMas =>
        { sancionNula with aplica := true, medidaComplementaria := .destitucionCargo }

-- Art. 23: incumplimiento Art. 14: 25-50 USD; 2.ª doble (50-100); 3.ª suspensión 30-90 días
def multaMinPrimeraArt23 : DolaresUSD := ⟨25⟩
def multaMaxPrimeraArt23 : DolaresUSD := ⟨50⟩
def suspensionMinDiasArt23 : Dias := ⟨30⟩
def suspensionMaxDiasArt23 : Dias := ⟨90⟩

def sancionIncumplimientoRecetaArt23
    (incumplioArt14 : Bool) (nivel : NivelReincidencia) : SancionMedicamentos :=
  if !incumplioArt14 then sancionNula
  else
    match nivel with
    | .primeraVez =>
        { sancionNula with aplica := true, multaUSDMin := multaMinPrimeraArt23, multaUSDMax := multaMaxPrimeraArt23 }
    | .segundaVez =>
        { sancionNula with
            aplica := true
            multaUSDMin := ⟨multaMinPrimeraArt23.valor * 2⟩
            multaUSDMax := ⟨multaMaxPrimeraArt23.valor * 2⟩ }
    | .terceraOMas =>
        { sancionNula with
            aplica := true
            medidaComplementaria := .suspensionProfesionalDias suspensionMinDiasArt23 suspensionMaxDiasArt23 }

-- Art. 24: falta stock equivalente genérico (salvo no comercializado en país o no en CNMB):
-- 50-500 USD; 2.ª doble (100-1000); 3.ª suspensión permiso 6 meses
def multaMinPrimeraArt24 : DolaresUSD := ⟨50⟩
def multaMaxPrimeraArt24 : DolaresUSD := ⟨500⟩
def suspensionTerceraMesesArt24 : Meses := ⟨6⟩

def sancionFaltaStockGenericoArt24
    (noMantieneGenerico comercializadoEnPais constaEnCNMB : Bool)
    (nivel : NivelReincidencia) : SancionMedicamentos :=
  if !noMantieneGenerico || !comercializadoEnPais || !constaEnCNMB then sancionNula
  else
    match nivel with
    | .primeraVez =>
        { sancionNula with aplica := true, multaUSDMin := multaMinPrimeraArt24, multaUSDMax := multaMaxPrimeraArt24 }
    | .segundaVez =>
        { sancionNula with
            aplica := true
            multaUSDMin := ⟨multaMinPrimeraArt24.valor * 2⟩
            multaUSDMax := ⟨multaMaxPrimeraArt24.valor * 2⟩ }
    | .terceraOMas =>
        { sancionNula with
            aplica := true
            medidaComplementaria := .suspensionPermisoLocal suspensionTerceraMesesArt24 }

-- Art. 25: sobreprecio: prisión 6 a 24 meses (6 meses a 2 años) y multa 2.000-10.000 USD;
-- reincidencia: doble multa + clausura definitiva o suspensión permiso importación
def prisionMinArt25 : Meses := ⟨6⟩
def prisionMaxArt25 : Meses := ⟨24⟩
def multaMinArt25 : DolaresUSD := ⟨2000⟩
def multaMaxArt25 : DolaresUSD := ⟨10000⟩

def sancionSobreprecioArt25
    (elevoSobrePrecioOMargenOficial reincidencia : Bool) : SancionMedicamentos :=
  if !elevoSobrePrecioOMargenOficial then sancionNula
  else
    { aplica := true
    , prisionMesesMin := prisionMinArt25
    , prisionMesesMax := prisionMaxArt25
    , multaUSDMin := if reincidencia then ⟨multaMinArt25.valor * 2⟩ else multaMinArt25
    , multaUSDMax := if reincidencia then ⟨multaMaxArt25.valor * 2⟩ else multaMaxArt25
    , sinRemuneracionMeses := ⟨0⟩
    , medidaComplementaria := if reincidencia then .clausuraDefinitivaOSuspensionImportacion else .ninguna
    }

-- Art. 26: incumplimiento Arts. 15 y 17: 2.000-10.000 USD; 2.ª doble; 3.ª clausura local farmacéutico
def multaMinArt26 : DolaresUSD := ⟨2000⟩
def multaMaxArt26 : DolaresUSD := ⟨10000⟩

def sancionIncumplimientoArts15Y17Art26
    (incumplioArt15O17 : Bool) (nivel : NivelReincidencia) : SancionMedicamentos :=
  if !incumplioArt15O17 then sancionNula
  else
    match nivel with
    | .primeraVez =>
        { sancionNula with aplica := true, multaUSDMin := multaMinArt26, multaUSDMax := multaMaxArt26 }
    | .segundaVez =>
        { sancionNula with
            aplica := true
            multaUSDMin := ⟨multaMinArt26.valor * 2⟩
            multaUSDMax := ⟨multaMaxArt26.valor * 2⟩ }
    | .terceraOMas =>
        { sancionNula with aplica := true, medidaComplementaria := .clausuraLocalFarmaceutico }

-- Art. 27: acuerdo fraudulento de precios: prisión 6 a 24 meses (6 meses a 2 años)
def prisionMinArt27 : Meses := ⟨6⟩
def prisionMaxArt27 : Meses := ⟨24⟩

def sancionAcuerdoFraudulentoPreciosArt27
    (acuerdoFraudulentoIncrementoPrecio : Bool) : SancionMedicamentos :=
  if !acuerdoFraudulentoIncrementoPrecio then sancionNula
  else
    { sancionNula with
        aplica := true
        prisionMesesMin := prisionMinArt27
        prisionMesesMax := prisionMaxArt27
    }

-- Art. 28
def autoridadSancionadoraCompetenteArt28
    (a : AutoridadAdministrativaArt28) (delegacionExpresa : Bool) : Bool :=
  match a with
  | .ministroSaludPublica => true
  | .directorGeneralSalud => true
  | .directorProvincialDelegado => delegacionExpresa
  | .otraAutoridad => false

-- Disposiciones Transitorias y Final
def cumpleCapacitacionPersonalDT1 (esEstablecimientoAutorizado capacitoInmediatamente : Bool) : Bool :=
  !esEstablecimientoAutorizado || capacitoInmediatamente

def programaNacionalGenericosHabilitadoDT2
    (ejecutaMSP usaLabNacionalesEImportados : Bool) : Bool :=
  ejecutaMSP && usaLabNacionalesEImportados

def laboratorioAcreditadoPruebasCalidadDT3
    (normadoPorMSP colaboraConINH : Bool) : Bool :=
  normadoPorMSP && colaboraConINH

def ley152DerogadaYVigenciaDFU
    (publicadaEnRO : Bool) (diaActual diaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacion.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 32/32
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Mandato programático de promoción estatal de medicamentos genéricos de uso humano."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Definición legal de medicamento genérico (DCI de OMS o convencional, patente expirada, calidad, seguridad y eficacia)."
    , funcionesAsociadas := ["esMedicamentoGenericoValidoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Creación, sede, jurisdicción e integración con voz y voto o solo voz del Consejo Nacional de Fijación y Revisión de Precios."
    , funcionesAsociadas := ["rolEnConsejoPreciosArt3", "fijaPrecioMedicamentoConsumidorArt3"] }
  , { unidadId := "art-4"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el corpus vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Control del MSP sobre el PVP para que no exceda el precio fijado por el Consejo."
    , funcionesAsociadas := ["precioVentaPermitidoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_derrotable
    , resumen := "Obligación del sector público de adquirir exclusivamente genéricos del CNMB salvo tres excepciones y autorización previa en cantidades importantes."
    , funcionesAsociadas := ["puedeAdquirirMedicamentoMarcaSectorPublicoArt6"] }
  , { unidadId := "art-7"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el corpus vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el corpus vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-9"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el corpus vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-10"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el corpus vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-11"
    , categoria := .no_operativa
    , resumen := "Artículo derogado en el corpus vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Elaboración y actualización permanente del Registro Terapéutico Nacional por el Consejo Nacional de Salud."
    , funcionesAsociadas := ["registroTerapeuticoCompletoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Difusión permanente del Registro Terapéutico Nacional por el MSP y campañas en medios."
    , funcionesAsociadas := ["cumpleDifusionRegistroArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_derrotable
    , resumen := "Obligación de prescribir medicamento de marca y genérico respectivo en recetas, salvo emergencia médica."
    , funcionesAsociadas := ["recetaCumplePrescripcionGenericoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Obligación de establecimientos farmacéuticos autorizados de ofrecer en venta el equivalente genérico solicitado."
    , funcionesAsociadas := ["establecimientoOfreceEquivalenteArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Cuota mínima del 20 % (2000 bps) de producción de medicamentos genéricos para laboratorios nacionales."
    , funcionesAsociadas := ["cuotaMinimaGenericosBpsArt16", "cumpleCuotaProduccionGenericosArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Prohibición de propaganda negativa directa o indirecta sobre medicamentos genéricos."
    , funcionesAsociadas := ["propagandaPermitidaArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Acción popular para denunciar incumplimientos, control de Salud Pública y destino promocional de multas."
    , funcionesAsociadas := ["puedeDenunciarYDestinoMultaArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_mixta
    , resumen := "Sanción de prisión (6 a 12 meses), multa (15.000 USD) y suspensión de permiso (1 año) en reincidencia por producción defectuosa."
    , funcionesAsociadas := ["sancionProduccionDefectuosaArt19", "fronteraArt19GravedadPena"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Sanción de prisión (6 a 12 meses), multa (15.000 USD) e inhabilitación contractual por importación dolosa defectuosa."
    , funcionesAsociadas := ["sancionImportacionDolosaArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_derrotable
    , resumen := "Sanción de prisión (1 a 12 meses) y multa (15.000 USD) por medicinas públicas con expiración menor a 1 año, salvo degradables."
    , funcionesAsociadas := ["sancionMedicinasProximasExpirarArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Sanción progresiva (1 mes, 2 meses sin remuneración y destitución) al Director del INH por omisión de resolución."
    , funcionesAsociadas := ["sancionOmisionResolucionDirectorINHArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_mixta
    , resumen := "Sanción progresiva a profesionales por incumplir Art. 14: multa 25–50 USD, doble, y suspensión 30–90 días."
    , funcionesAsociadas := ["sancionIncumplimientoRecetaArt23", "fronteraArt23GraduacionMultaYSuspension"] }
  , { unidadId := "art-24"
    , categoria := .regla_derrotable
    , resumen := "Sanción progresiva (50–500 USD, doble, suspensión 6 meses) por no mantener existencia del equivalente genérico del CNMB."
    , funcionesAsociadas := ["sancionFaltaStockGenericoArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_mixta
    , resumen := "Sanción por sobreprecio (6 a 24 meses de prisión, multa 2.000–10.000 USD, doble y clausura/suspensión en reincidencia)."
    , funcionesAsociadas := ["sancionSobreprecioArt25", "fronteraArt25MargenYGravedadSobreprecio"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Sanción progresiva por incumplir Arts. 15 y 17: multa 2.000–10.000 USD, doble y clausura del local."
    , funcionesAsociadas := ["sancionIncumplimientoArts15Y17Art26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Prisión de 6 a 24 meses por acuerdo fraudulento tendiente a incrementar injustificadamente precios de medicinas."
    , funcionesAsociadas := ["sancionAcuerdoFraudulentoPreciosArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Competencia administrativa resolutiva y sancionadora del Ministro y Director General de Salud, delegable a directores provinciales."
    , funcionesAsociadas := ["autoridadSancionadoraCompetenteArt28"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Capacitación inmediata del personal de establecimientos farmacéuticos y autorizados."
    , funcionesAsociadas := ["cumpleCapacitacionPersonalDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Facultad del MSP para continuar implementando el Programa Nacional de Medicamentos Genéricos."
    , funcionesAsociadas := ["programaNacionalGenericosHabilitadoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Regulación por MSP de acreditación de universidades, politécnicas y laboratorios para pruebas de registro y calidad con INH."
    , funcionesAsociadas := ["laboratorioAcreditadoPruebasCalidadDT3"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de la Ley No. 152 (R.O. 927, 04-05-1992) y vigencia desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["ley152DerogadaYVigenciaDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_emergencia_derrota_receta_marca_generico_art14 :
    ∀ (incluye : Bool),
      recetaCumplePrescripcionGenericoArt14 true incluye = true := by
  intro incluye
  rfl

theorem thm_degradables_exentos_sancion_expiracion_art21 :
    ∀ (pub : Bool) (m : Meses),
      sancionMedicinasProximasExpirarArt21 pub m true = sancionNula := by
  intro pub m
  cases pub <;> rfl

theorem thm_expiracion_menor_12_meses_sector_publico_sancionable_art21 :
    ∀ (m : Meses),
      m.valor < 12 →
      (sancionMedicinasProximasExpirarArt21 true m false).aplica = true := by
  intro m hm
  unfold sancionMedicinasProximasExpirarArt21 expiracionMinimaMesesArt21
  simp [hm]

theorem thm_expiracion_desde_12_meses_no_sancionable_art21 :
    ∀ (m : Meses),
      12 ≤ m.valor →
      sancionMedicinasProximasExpirarArt21 true m false = sancionNula := by
  intro m hm
  unfold sancionMedicinasProximasExpirarArt21 expiracionMinimaMesesArt21
  have hlt : ¬ (m.valor < 12) := by omega
  simp [hlt]

theorem thm_cuota_laboratorio_extranjero_exento_art16 :
    ∀ (g t : Nat),
      cumpleCuotaProduccionGenericosArt16 false g t = true := by
  intro g t
  rfl

theorem thm_reincidencia_art23_duplica_multa :
    ∀ (s1 s2 : SancionMedicamentos),
      s1 = sancionIncumplimientoRecetaArt23 true .primeraVez →
      s2 = sancionIncumplimientoRecetaArt23 true .segundaVez →
      s2.multaUSDMin.valor = 2 * s1.multaUSDMin.valor ∧
      s2.multaUSDMax.valor = 2 * s1.multaUSDMax.valor := by
  intro s1 s2 h1 h2
  subst h1 h2
  decide

theorem thm_reincidencia_art24_duplica_multa :
    ∀ (s1 s2 : SancionMedicamentos),
      s1 = sancionFaltaStockGenericoArt24 true true true .primeraVez →
      s2 = sancionFaltaStockGenericoArt24 true true true .segundaVez →
      s2.multaUSDMin.valor = 2 * s1.multaUSDMin.valor ∧
      s2.multaUSDMax.valor = 2 * s1.multaUSDMax.valor := by
  intro s1 s2 h1 h2
  subst h1 h2
  decide

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 3, 5, 6, 12, 13, 14, 15
    esMedicamentoGenericoValidoArt2 true true true = true ∧
    rolEnConsejoPreciosArt3 .ministroSaludPublica = .miembroPlenoVozYVoto ∧
    rolEnConsejoPreciosArt3 .solca = .participanteVozSinVoto ∧
    fijaPrecioMedicamentoConsumidorArt3 .delegadoQuimicosFarmaceuticos true = true ∧
    fijaPrecioMedicamentoConsumidorArt3 .directorGeneralIESS true = false ∧
    precioVentaPermitidoArt5 ⟨99⟩ ⟨100⟩ = true ∧
    precioVentaPermitidoArt5 ⟨100⟩ ⟨100⟩ = true ∧
    precioVentaPermitidoArt5 ⟨101⟩ ⟨100⟩ = false ∧
    puedeAdquirirMedicamentoMarcaSectorPublicoArt6 false .ninguna false false = false ∧
    puedeAdquirirMedicamentoMarcaSectorPublicoArt6 false .medicamentoEspecialFueraCNMB true false = false ∧
    puedeAdquirirMedicamentoMarcaSectorPublicoArt6 false .medicamentoEspecialFueraCNMB true true = true ∧
    puedeAdquirirMedicamentoMarcaSectorPublicoArt6 false .emergenciaSanitariaOFuerzaMayor true false = true ∧
    registroTerapeuticoCompletoArt12 true true true true = true ∧
    cumpleDifusionRegistroArt13 true true = true ∧
    recetaCumplePrescripcionGenericoArt14 false false = false ∧
    recetaCumplePrescripcionGenericoArt14 false true = true ∧
    establecimientoOfreceEquivalenteArt15 true true = true ∧
    -- Art. 16 frontera exacta 20 % = 2000 bps (1999 / 2000 / 2001 sobre 10000)
    cumpleCuotaProduccionGenericosArt16 true 1999 10000 = false ∧
    cumpleCuotaProduccionGenericosArt16 true 2000 10000 = true ∧
    cumpleCuotaProduccionGenericosArt16 true 2001 10000 = true ∧
    cumpleCuotaProduccionGenericosArt16 true 1 0 = false ∧
    -- Art. 17, 18
    propagandaPermitidaArt17 false = true ∧
    propagandaPermitidaArt17 true = false ∧
    puedeDenunciarYDestinoMultaArt18 true true = true ∧
    -- Art. 19 fronteras exactas: 6, 12 meses; 15000 USD; reincidencia 12 meses
    sancionProduccionDefectuosaArt19 true false =
      { aplica := true, prisionMesesMin := ⟨6⟩, prisionMesesMax := ⟨12⟩
      , multaUSDMin := ⟨15000⟩, multaUSDMax := ⟨15000⟩
      , sinRemuneracionMeses := ⟨0⟩, medidaComplementaria := .ninguna } ∧
    sancionProduccionDefectuosaArt19 true true =
      { aplica := true, prisionMesesMin := ⟨6⟩, prisionMesesMax := ⟨12⟩
      , multaUSDMin := ⟨15000⟩, multaUSDMax := ⟨15000⟩
      , sinRemuneracionMeses := ⟨0⟩, medidaComplementaria := .suspensionPermisoAnio ⟨12⟩ } ∧
    -- Art. 20 fronteras exactas: 6, 12 meses; 15000 USD
    sancionImportacionDolosaArt20 true =
      { aplica := true, prisionMesesMin := ⟨6⟩, prisionMesesMax := ⟨12⟩
      , multaUSDMin := ⟨15000⟩, multaUSDMax := ⟨15000⟩
      , sinRemuneracionMeses := ⟨0⟩, medidaComplementaria := .inhabilitacionContratosPublicoPrivado } ∧
    -- Art. 21 fronteras exactas: expiración 11 / 12 / 13 meses; prisión 1, 12 meses; 15000 USD
    sancionMedicinasProximasExpirarArt21 true ⟨11⟩ false =
      { aplica := true, prisionMesesMin := ⟨1⟩, prisionMesesMax := ⟨12⟩
      , multaUSDMin := ⟨15000⟩, multaUSDMax := ⟨15000⟩
      , sinRemuneracionMeses := ⟨0⟩, medidaComplementaria := .ninguna } ∧
    sancionMedicinasProximasExpirarArt21 true ⟨12⟩ false = sancionNula ∧
    sancionMedicinasProximasExpirarArt21 true ⟨13⟩ false = sancionNula ∧
    -- Art. 22 fronteras exactas: 1 mes, 2 meses, destitución
    sancionOmisionResolucionDirectorINHArt22 true .primeraVez =
      { sancionNula with aplica := true, sinRemuneracionMeses := ⟨1⟩ } ∧
    sancionOmisionResolucionDirectorINHArt22 true .segundaVez =
      { sancionNula with aplica := true, sinRemuneracionMeses := ⟨2⟩ } ∧
    sancionOmisionResolucionDirectorINHArt22 true .terceraOMas =
      { sancionNula with aplica := true, medidaComplementaria := .destitucionCargo } ∧
    -- Art. 23 fronteras exactas: 25, 50 USD; 50, 100 USD; 30, 90 días
    sancionIncumplimientoRecetaArt23 true .primeraVez =
      { sancionNula with aplica := true, multaUSDMin := ⟨25⟩, multaUSDMax := ⟨50⟩ } ∧
    sancionIncumplimientoRecetaArt23 true .segundaVez =
      { sancionNula with aplica := true, multaUSDMin := ⟨50⟩, multaUSDMax := ⟨100⟩ } ∧
    sancionIncumplimientoRecetaArt23 true .terceraOMas =
      { sancionNula with aplica := true, medidaComplementaria := .suspensionProfesionalDias ⟨30⟩ ⟨90⟩ } ∧
    -- Art. 24 fronteras exactas: 50, 500 USD; 100, 1000 USD; 6 meses
    sancionFaltaStockGenericoArt24 true true true .primeraVez =
      { sancionNula with aplica := true, multaUSDMin := ⟨50⟩, multaUSDMax := ⟨500⟩ } ∧
    sancionFaltaStockGenericoArt24 true true true .segundaVez =
      { sancionNula with aplica := true, multaUSDMin := ⟨100⟩, multaUSDMax := ⟨1000⟩ } ∧
    sancionFaltaStockGenericoArt24 true true true .terceraOMas =
      { sancionNula with aplica := true, medidaComplementaria := .suspensionPermisoLocal ⟨6⟩ } ∧
    sancionFaltaStockGenericoArt24 true true false .primeraVez = sancionNula ∧
    -- Art. 25 fronteras exactas: 6, 24 meses; 2000, 10000 USD; reincidencia 4000, 20000 USD
    sancionSobreprecioArt25 true false =
      { aplica := true, prisionMesesMin := ⟨6⟩, prisionMesesMax := ⟨24⟩
      , multaUSDMin := ⟨2000⟩, multaUSDMax := ⟨10000⟩
      , sinRemuneracionMeses := ⟨0⟩, medidaComplementaria := .ninguna } ∧
    sancionSobreprecioArt25 true true =
      { aplica := true, prisionMesesMin := ⟨6⟩, prisionMesesMax := ⟨24⟩
      , multaUSDMin := ⟨4000⟩, multaUSDMax := ⟨20000⟩
      , sinRemuneracionMeses := ⟨0⟩, medidaComplementaria := .clausuraDefinitivaOSuspensionImportacion } ∧
    -- Art. 26 fronteras exactas: 2000, 10000 USD; 4000, 20000 USD; clausura
    sancionIncumplimientoArts15Y17Art26 true .primeraVez =
      { sancionNula with aplica := true, multaUSDMin := ⟨2000⟩, multaUSDMax := ⟨10000⟩ } ∧
    sancionIncumplimientoArts15Y17Art26 true .segundaVez =
      { sancionNula with aplica := true, multaUSDMin := ⟨4000⟩, multaUSDMax := ⟨20000⟩ } ∧
    sancionIncumplimientoArts15Y17Art26 true .terceraOMas =
      { sancionNula with aplica := true, medidaComplementaria := .clausuraLocalFarmaceutico } ∧
    -- Art. 27 fronteras exactas: 6, 24 meses
    sancionAcuerdoFraudulentoPreciosArt27 true =
      { sancionNula with aplica := true, prisionMesesMin := ⟨6⟩, prisionMesesMax := ⟨24⟩ } ∧
    -- Art. 28 y Disposiciones
    autoridadSancionadoraCompetenteArt28 .ministroSaludPublica false = true ∧
    autoridadSancionadoraCompetenteArt28 .directorProvincialDelegado false = false ∧
    autoridadSancionadoraCompetenteArt28 .directorProvincialDelegado true = true ∧
    cumpleCapacitacionPersonalDT1 true true = true ∧
    programaNacionalGenericosHabilitadoDT2 true true = true ∧
    laboratorioAcreditadoPruebasCalidadDT3 true true = true ∧
    ley152DerogadaYVigenciaDFU true ⟨100⟩ ⟨100⟩ = true ∧
    ley152DerogadaYVigenciaDFU true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ProduccionImportacionComercializacionYExpendioDeMe
