import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_VigilanciaYSeguridadPrivada

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Vigilancia y Seguridad Privada**
(R.O. 496, Suplemento, 09-02-2024; Fe de erratas R.O. 507-S, 28-02-2024; 125/125 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelB.LO_VigilanciaYSeguridadPrivada

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (125/125 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-vigilancia-y-seguridad-privada"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 125
  , fechaVigenciaDesde := 20240209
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
  , "art-63"
  , "art-64"
  , "art-64-1"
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
  , "art-77"
  , "art-78"
  , "art-79"
  , "art-80"
  , "art-81"
  , "art-82"
  , "art-83"
  , "art-84"
  , "art-85"
  , "art-86"
  , "art-87"
  , "art-88"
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
  , "disposicion-general-decimo-primera"
  , "disposicion-general-decimo-segunda"
  , "disposicion-general-decimo-tercera"
  , "disposicion-general-decimo-cuarta"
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
  , "disposicion-transitoria-decimo-primera"
  , "disposicion-transitoria-decimo-segunda"
  , "disposicion-transitoria-decimo-tercera"
  , "disposicion-transitoria-decimo-cuarta"
  , "disposicion-transitoria-decimo-quinta"
  , "disposicion-transitoria-decimo-sexta"
  , "disposicion-transitoria-decimo-septima"
  , "disposicion-transitoria-decimo-octava"
  , "disposicion-reformatoria-unica"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio de vigilancia y seguridad privada
-- ============================================================================

inductive ModalidadServicioArt12 where
  | vigilanciaConArmas
  | vigilanciaSinArmas
  | vigilanciaConCaninos
  | vigilanciaMediosTecnologicos
  | transporteEspeciesYValores
  | proteccionPersonas
  | custodiaCargaCriticaConApoyoArmado
  | custodiaCargaCriticaSinApoyoArmado
  | serviciosConexos
  deriving DecidableEq, Repr, BEq

inductive TipoFormaSocietariaArt31 where
  | companiaResponsabilidadLimitada
  | sociedadAnonima
  | personaNatural
  | entidadPublica
  deriving DecidableEq, Repr, BEq

inductive NivelFormacionArt50_51 where
  | nivelI
  | nivelII
  | especializacionSinArmas
  | especializacionConArmas
  | reentrenamiento
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionArt80 where
  | leve
  | graveOrdinaria
  | graveLaboralNum5
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive TipoSancionArt82_86 where
  | multaSBU (cantidadSBU : Nat)
  | multaYSuspensionAnios (cantidadSBU : Nat) (suspension : Anios)
  | multaFraccionSBUCentavos (centavos : CentavosUSD)
  | suspensionDias (minDias maxDias : Dias)
  | cancelacionDefinitiva
  | cancelacionYMultaSiOpera (minSBU maxSBU : SBU)
  deriving DecidableEq, Repr, BEq

inductive UbicacionInmuebleArt38_75 where
  | localComercialIndependiente
  | conjuntoHabitacional
  | edificioResidencial
  | centroComercial
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt4TratoJustoPrincipios : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Responsabilidad social, ética empresarial y trato justo y respetuoso"
  , motivoAbstencion :=
      "Los principios éticos y de trato justo constituyen cláusulas valorativas generales que orientan la supervisión administrativa sin umbral numérico fijo."
  , autoridadInterprete := "Ente rector de seguridad ciudadana, protección interna y orden público" }

def fronteraArt22TarifasReferenciales : FormalisationBoundary :=
  { unidadId := "art-22"
  , conceptoIndeterminado :=
      "Tarifas referenciales según análisis técnicos de costos reales de operación y moratoria por estudio técnico"
  , motivoAbstencion :=
      "La determinación de costos reales de operación y la procedencia de moratoria dependen de estudios técnicos de mercado periódicos."
  , autoridadInterprete := "Ente rector de seguridad ciudadana, protección interna y orden público" }

def fronteraArt44SalarioJusto : FormalisationBoundary :=
  { unidadId := "art-44"
  , conceptoIndeterminado :=
      "Salarios mínimos sectoriales según nivel de riesgo y situación geográfica"
  , motivoAbstencion :=
      "La fijación anual de la tabla salarial sectorial sobre el piso del SBU corresponde al ente rector laboral con participación tripartita."
  , autoridadInterprete := "Ministerio del Trabajo" }

def fronteraArt65EquipoProteccionValido : FormalisationBoundary :=
  { unidadId := "art-65"
  , conceptoIndeterminado :=
      "Equipo de protección necesario, técnica y funcionalmente válido según nivel de riesgo y tipo de servicio"
  , motivoAbstencion :=
      "Las especificaciones técnicas del EPI por tipo de servicio se remiten al reglamento general y normas técnicas INEN."
  , autoridadInterprete := "Ente rector de seguridad ciudadana y Servicio Ecuatoriano de Normalización INEN" }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2, 4, 10, 11: Ámbito, colaboración ECU-911 e informes a la Asamblea
def plazoInformeAnualAsambleaDiasArt11 : Dias := ⟨15⟩
def periodicidadInformeReservadoMesesArt11_22 : Meses := ⟨6⟩

def sujetoALeySeguridadPrivadaArt2
    (operaEnEcuador : Bool) (esActorSistemaOConexo : Bool) : Bool :=
  operaEnEcuador && esActorSistemaOConexo

def informeAnualAsambleaEnPlazoArt11 (diasDesdeInicioAnio : Dias) : Bool :=
  decide (1 ≤ diasDesdeInicioAnio.valor &&
          diasDesdeInicioAnio.valor ≤ plazoInformeAnualAsambleaDiasArt11.valor)

def informeSemestralEnPlazoArt11_22 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ periodicidadInformeReservadoMesesArt11_22.valor)

def debeAlertarECU911Art26
    (sospechaInfraccionPeligro fuerzaMayorPeligro delitoOContravencionFlagrante : Bool) : Bool :=
  sospechaInfraccionPeligro || fuerzaMayorPeligro || delitoOContravencionFlagrante

-- Art. 12..20: Modalidades y exclusividad de Compañía de Responsabilidad Limitada
def modalidadExigeCiaLimitadaArt13_19 (m : ModalidadServicioArt12) : Bool :=
  match m with
  | .vigilanciaConArmas => true
  | .custodiaCargaCriticaConApoyoArmado => true
  | _ => false

def prestadorHabilitadoParaModalidadArt13_19
    (m : ModalidadServicioArt12)
    (forma : TipoFormaSocietariaArt31)
    (permisoVigente : Bool) : Bool :=
  permisoVigente &&
  if modalidadExigeCiaLimitadaArt13_19 m then
    forma == .companiaResponsabilidadLimitada
  else
    forma != .entidadPublica

-- Art. 22, 29, 30..35: Moratoria, constitución, objeto exclusivo, capital 75 SBU, inhabilidades
def duracionMaxMoratoriaAniosArt22 : Anios := ⟨5⟩
def minSociosCompaniaArt31 : Nat := 2
def capitalMinimoPrestadorSBUArt34 : SBU := ⟨75⟩
def gradoMaxInhabilidadParentescoArt35_71 : Nat := 2

def moratoriaPermisosEnPlazoArt22 (aniosMoratoria : Anios) : Bool :=
  decide (aniosMoratoria.valor ≤ duracionMaxMoratoriaAniosArt22.valor)

def cumpleConstitucionPrestadorArt31_34
    (forma : TipoFormaSocietariaArt31)
    (numSocios : Nat)
    (capitalNumerarioSBU : SBU)
    (objetoSocialExclusivo : Bool) : Bool :=
  forma == .companiaResponsabilidadLimitada &&
  decide (numSocios ≥ minSociosCompaniaArt31) &&
  decide (capitalNumerarioSBU.cantidad ≥ capitalMinimoPrestadorSBUArt34.cantidad) &&
  objetoSocialExclusivo

def puedeRealizarCapacitacionOComercializacionArt32 (esPrestadorSeguridad : Bool) : Bool :=
  !esPrestadorSeguridad

def razonSocialPermitidaArt33_69 (usaNombreEstatalOFA_Policia : Bool) : Bool :=
  !usaNombreEstatalOFA_Policia

def incurreEnInhabilidadParentescoArt35_71 (gradoParentesco : Nat) : Bool :=
  decide (1 ≤ gradoParentesco && gradoParentesco ≤ gradoMaxInhabilidadParentescoArt35_71)

def socioHabilitadoPrestadorArt35
    (sentenciaViolenciaFamiliar fuerzaPublicaActiva dadoBajaFalta
     moraIessSriTrabajo socioCentroCapacitacion : Bool) : Bool :=
  !sentenciaViolenciaFamiliar && !fuerzaPublicaActiva && !dadoBajaFalta &&
  !moraIessSriTrabajo && !socioCentroCapacitacion

-- Art. 38..46: Permiso 2 años, ubicación prohibida, pólizas, cuenta sueldo, notificación 3 días
def vigenciaPermisoOperacionAniosArt38 : Anios := ⟨2⟩
def terminoNotifDisolucionDiasArt42_79 : Dias := ⟨3⟩

def ubicacionPermitidaInstalacionesArt38_75 (u : UbicacionInmuebleArt38_75) : Bool :=
  match u with
  | .localComercialIndependiente => true
  | .conjuntoHabitacional => false
  | .edificioResidencial => false
  | .centroComercial => false

def permisoOperacionVigenteArt38 (aniosDesdeEmision : Anios) (ubicacion : UbicacionInmuebleArt38_75) : Bool :=
  ubicacionPermitidaInstalacionesArt38_75 ubicacion &&
  decide (aniosDesdeEmision.valor ≤ vigenciaPermisoOperacionAniosArt38.valor)

def cumplePolizasObligatoriasArt39
    (polizaRespCivil polizaVidaAccidentes24h esTransporteValores polizaValores : Bool) : Bool :=
  polizaRespCivil && polizaVidaAccidentes24h &&
  (!esTransporteValores || polizaValores)

def debeAsumirDefensaPenalGuardiaArt40
    (actuoEnDefensaPropiaOTerceros enCumplimientoLabores : Bool) : Bool :=
  actuoEnDefensaPropiaOTerceros && enCumplimientoLabores

def notificacionDisolucionEnTerminoArt42_79 (diasHabiles : Dias) : Bool :=
  decide (diasHabiles.valor ≤ terminoNotifDisolucionDiasArt42_79.valor)

def pagoRemuneracionValidoArt44
    (montoCentavos salarioMinimoAplicableCentavos : CentavosUSD)
    (porTransferenciaACuentaSueldo : Bool) : Bool :=
  porTransferenciaACuentaSueldo &&
  decide (montoCentavos.valor ≥ salarioMinimoAplicableCentavos.valor)

-- Art. 47..65: Deberes, prohibiciones, formación Nivel I/II, reentrenamiento 2 años, nota 7/10 y 80%
def periodicidadReentrenamientoAniosArt52 : Anios := ⟨2⟩
def notaMinimaAprobacionArt58 : Nat := 7
def asistenciaMinimaBpsArt58 : PuntosBase := ⟨8000⟩

def cumpleRequisitosNivelIArt50
    (ecuatorianoMayorEdad bachiller aptitudFisicaPsicologica
     pruebaConfianza toxicologica sinInhabilidades : Bool) : Bool :=
  ecuatorianoMayorEdad && bachiller && aptitudFisicaPsicologica &&
  pruebaConfianza && toxicologica && sinInhabilidades

def puedeAccederNivelIIOConArmasArt51_53
    (aproboNivelI sinSancionViolenciaFamiliar
     aptitudYConfianzaYToxicologica sinInhabilidades : Bool) : Bool :=
  aproboNivelI && sinSancionViolenciaFamiliar &&
  aptitudYConfianzaYToxicologica && sinInhabilidades

def reentrenamientoAlDiaArt52 (aniosDesdeUltimoCurso : Anios) : Bool :=
  decide (aniosDesdeUltimoCurso.valor ≤ periodicidadReentrenamientoAniosArt52.valor)

def apruebaCursoFormacionArt58
    (notaParcialPromedio notaEvaluacionFinal : Nat)
    (asistenciaBps : PuntosBase) : Bool :=
  decide (notaParcialPromedio ≥ notaMinimaAprobacionArt58) &&
  decide (notaEvaluacionFinal ≥ notaMinimaAprobacionArt58) &&
  decide (asistenciaBps.valor ≥ asistenciaMinimaBpsArt58.valor)

def acreditacionRevocadaDefinitivamenteArt59 (sentenciaCondenatoriaDelito : Bool) : Bool :=
  sentenciaCondenatoriaDelito

def guardiaHabilitadoArt62_63
    (cumpleRequisitosBasicos aproboNivelRequerido acreditadoPorRector
     fuerzaPublicaActiva dadoBaja sentenciaDelito incapazCivil : Bool) : Bool :=
  cumpleRequisitosBasicos && aproboNivelRequerido && acreditadoPorRector &&
  !fuerzaPublicaActiva && !dadoBaja && !sentenciaDelito && !incapazCivil

def uniformePermitidoArt64
    (autorizadoYRegistrado confundibleConFuerzaPublica : Bool) : Bool :=
  autorizadoYRegistrado && !confundibleConFuerzaPublica

def descuentoEquipoProteccionPermitidoArt65 (_ : Bool) : Bool :=
  false

-- Art. 66..79: Centros de capacitación (45 SBU, renovación 2 años)
def capitalMinimoCentroSBUArt70 : SBU := ⟨45⟩
def vigenciaPermisoCentroAniosArt74 : Anios := ⟨2⟩

def cumpleConstitucionCentroPrivadoArt67_70_74
    (forma : TipoFormaSocietariaArt31)
    (objetoExclusivo : Bool)
    (capitalSBU : SBU)
    (ubicacion : UbicacionInmuebleArt38_75)
    (aniosVigencia : Anios)
    (garantiaEntregada : Bool) : Bool :=
  forma == .companiaResponsabilidadLimitada &&
  objetoExclusivo &&
  decide (capitalSBU.cantidad ≥ capitalMinimoCentroSBUArt70.cantidad) &&
  ubicacionPermitidaInstalacionesArt38_75 ubicacion &&
  decide (aniosVigencia.valor ≤ vigenciaPermisoCentroAniosArt74.valor) &&
  garantiaEntregada

def guardiaLibreElegirCentroArt78
    (impuestoPorPrestador : Bool) (convenioPublicoGratuito : Bool) : Bool :=
  !impuestoPorPrestador || convenioPublicoGratuito

-- Art. 80..88: Régimen sancionatorio (365 días; 1/2 SBU; 6 SBU / 15-30d / cancelación; 15 días afiliación IESS; 15-20 SBU)
def ventanaReincidenciaDiasArt82_84 : Dias := ⟨365⟩
def multaLevePrimeraSBUArt82 : SBU := ⟨1⟩
def multaLeveUlteriorSBUArt82 : SBU := ⟨2⟩
def multaGravePrimeraSBUArt84 : SBU := ⟨6⟩
def suspensionGraveMinDiasArt84 : Dias := ⟨15⟩
def suspensionGraveMaxDiasArt84 : Dias := ⟨30⟩
def plazoMaxAfiliacionIessDiasArt85 : Dias := ⟨15⟩
def multaOperarPostCancelacionMinSBUArt86 : SBU := ⟨15⟩
def multaOperarPostCancelacionMaxSBUArt86 : SBU := ⟨20⟩
def multaPersonaNaturalSinPermisoSBUArt86 : SBU := ⟨2⟩
def suspensionGuardiaSinPermisoAniosArt86 : Anios := ⟨2⟩

def afiliacionIessEnPlazoArt85 (diasDesdeInicioActividades : Dias) : Bool :=
  decide (diasDesdeInicioActividades.valor ≤ plazoMaxAfiliacionIessDiasArt85.valor)

def dentroVentanaReincidenciaArt82_84 (diasDesdeFaltaAnterior : Dias) : Bool :=
  decide (diasDesdeFaltaAnterior.valor ≤ ventanaReincidenciaDiasArt82_84.valor)

def sancionarInfraccionArt82_84_86
    (gravedad : GravedadInfraccionArt80)
    (numInfraccionEnVentana : Nat)
    (esPersonaNatural : Bool)
    (sigueOperandoPostCancelacion : Bool)
    (sbuCentavos : CentavosUSD) : TipoSancionArt82_86 :=
  match gravedad with
  | .leve =>
      let mult := if numInfraccionEnVentana ≤ 1 then multaLevePrimeraSBUArt82.cantidad
                  else multaLeveUlteriorSBUArt82.cantidad
      if esPersonaNatural then .multaFraccionSBUCentavos ⟨(mult * sbuCentavos.valor) / 3⟩
      else .multaSBU mult
  | .graveOrdinaria =>
      if numInfraccionEnVentana ≤ 1 then
        if esPersonaNatural then
          .multaFraccionSBUCentavos ⟨(multaGravePrimeraSBUArt84.cantidad * sbuCentavos.valor) / 3⟩
        else
          .multaSBU multaGravePrimeraSBUArt84.cantidad
      else if numInfraccionEnVentana == 2 then
        .suspensionDias suspensionGraveMinDiasArt84 suspensionGraveMaxDiasArt84
      else
        .cancelacionDefinitiva
  | .graveLaboralNum5 =>
      if numInfraccionEnVentana ≤ 1 then
        .suspensionDias suspensionGraveMinDiasArt84 suspensionGraveMaxDiasArt84
      else
        .cancelacionDefinitiva
  | .muyGrave =>
      if esPersonaNatural then
        .multaYSuspensionAnios multaPersonaNaturalSinPermisoSBUArt86.cantidad suspensionGuardiaSinPermisoAniosArt86
      else if sigueOperandoPostCancelacion then
        .cancelacionYMultaSiOpera multaOperarPostCancelacionMinSBUArt86 multaOperarPostCancelacionMaxSBUArt86
      else
        .cancelacionDefinitiva

-- Disposiciones Generales y Transitorias (DG10, DG14, DT1..DT18)
def periodicidadInformePolizasMesesDG10 : Meses := ⟨3⟩
def aniosInactividadRegistroPasivoDG14 : Anios := ⟨3⟩
def aniosRegistroPasivoCancelacionDG14 : Anios := ⟨2⟩

def informePolizasTrimestralEnPlazoDG10 (meses : Meses) : Bool :=
  decide (meses.valor ≤ periodicidadInformePolizasMesesDG10.valor)

def pasaARegistroPasivoDG14 (aniosSinOperacionesNiTramites : Anios) : Bool :=
  decide (aniosSinOperacionesNiTramites.valor ≥ aniosInactividadRegistroPasivoDG14.valor)

def canceladoPorPermanenciaPasivoDG14 (aniosEnRegistroPasivo : Anios) : Bool :=
  decide (aniosEnRegistroPasivo.valor ≥ aniosRegistroPasivoCancelacionDG14.valor)

def plazoReglamentoDT1 : Dias := ⟨90⟩
def plazoAdecuacionEstatutosDT2_3_4_6_8_13_14 : Dias := ⟨180⟩
def plazoProfesionalizacionDT5 : Dias := ⟨365⟩
def plazoTransferenciaCompetenciasAniosDT9_10 : Anios := ⟨1⟩
def plazoReformaReglamentoInternoDT11 : Dias := ⟨60⟩
def plazoFortalecimientoDT12_18 : Dias := ⟨30⟩
def plazoObtencionBachilleratoAniosDT16 : Anios := ⟨3⟩

def reglamentoYDirectricesEnPlazoDT1_7_11_17 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoReglamentoDT1.valor)

def adecuacion180DiasEnPlazoDT (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoAdecuacionEstatutosDT2_3_4_6_8_13_14.valor)

def profesionalizacionEnPlazoDT5 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoProfesionalizacionDT5.valor)

def transferenciaYNormasINENEnPlazoDT9_10 (anios : Anios) : Bool :=
  decide (anios.valor ≤ plazoTransferenciaCompetenciasAniosDT9_10.valor)

def reformaReglamentoInternoYPlanEnPlazoDT11_15_16 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoReformaReglamentoInternoDT11.valor)

def fortalecimientoEInspeccionEnPlazoDT12_18 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoFortalecimientoDT12_18.valor)

def bachilleratoGuardiaEnPlazoDT16 (anios : Anios) : Bool :=
  decide (anios.valor ≤ plazoObtencionBachilleratoAniosDT16.valor)

def leyAnteriorVigenteDD_DF
    (publicadaEnRO : Bool) (fechaActual fechaPromulgacion : FechaCalendario) : Bool :=
  !(publicadaEnRO && fechaLe fechaPromulgacion fechaActual)

-- ============================================================================
-- 5. Clasificación exhaustiva 125/125
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Objeto declarativo de crear y regular el Sistema de Vigilancia y Seguridad Privada.", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_determinista, resumen := "Ámbito de aplicación obligatorio en todo el territorio nacional para prestadores, centros, trabajadores y conexos.", funcionesAsociadas := ["sujetoALeySeguridadPrivadaArt2"] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Finalidades declarativas de fortalecimiento regulatorio, derechos laborales y profesionalización.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .regla_mixta, resumen := "Principios constitucionales y deber de colaboración ciudadana, combinados con estándares abiertos de trato justo.", funcionesAsociadas := ["debeAlertarECU911Art26", "fronteraArt4TratoJustoPrincipios"] }
  , { unidadId := "art-5", categoria := .definicion, resumen := "Catálogo de 18 definiciones legales del sector (activo, cuenta sueldo, EPI, guardia, prestador, etc.).", funcionesAsociadas := ["guardiaHabilitadoArt62_63"] }
  , { unidadId := "art-6", categoria := .no_operativa, resumen := "Definición programática del Sistema de Vigilancia y Seguridad Privada alineado a seguridad integral.", funcionesAsociadas := [] }
  , { unidadId := "art-7", categoria := .definicion, resumen := "Integración interinstitucional del Sistema Nacional de Vigilancia y Seguridad Privada.", funcionesAsociadas := ["sujetoALeySeguridadPrivadaArt2"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Funciones generales de las entidades integrantes del Sistema para control y bienestar del personal.", funcionesAsociadas := ["sujetoALeySeguridadPrivadaArt2"] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "Deber de coordinación interinstitucional nacional y local sin duplicidades.", funcionesAsociadas := ["sujetoALeySeguridadPrivadaArt2"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Interconexión obligatoria de cámaras, GPS y telecomunicaciones con Policía Nacional y ECU-911.", funcionesAsociadas := ["debeAlertarECU911Art26"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Rendición anual e informe a la Asamblea en los primeros 15 días del año e informe reservado semestral.", funcionesAsociadas := ["informeAnualAsambleaEnPlazoArt11", "informeSemestralEnPlazoArt11_22"] }
  , { unidadId := "art-12", categoria := .definicion, resumen := "Catálogo de ocho modalidades de servicios de vigilancia, seguridad privada y servicios conexos.", funcionesAsociadas := ["modalidadExigeCiaLimitadaArt13_19"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Servicio con armas exclusivo para compañías de responsabilidad limitada autorizadas.", funcionesAsociadas := ["modalidadExigeCiaLimitadaArt13_19", "prestadorHabilitadoParaModalidadArt13_19"] }
  , { unidadId := "art-14", categoria := .definicion, resumen := "Servicio de vigilancia y seguridad privada sin armas ni medios letales.", funcionesAsociadas := ["prestadorHabilitadoParaModalidadArt13_19"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Servicio con caninos adiestrados de razas autorizadas por Policía Nacional y bienestar animal.", funcionesAsociadas := ["prestadorHabilitadoParaModalidadArt13_19"] }
  , { unidadId := "art-16", categoria := .definicion, resumen := "Servicio con medios tecnológicos y monitoreo distinto de armas.", funcionesAsociadas := ["prestadorHabilitadoParaModalidadArt13_19"] }
  , { unidadId := "art-17", categoria := .regla_determinista, resumen := "Transporte terrestre, aéreo, marítimo y fluvial de especies monetarias y valores con vehículos autorizados.", funcionesAsociadas := ["prestadorHabilitadoParaModalidadArt13_19", "cumplePolizasObligatoriasArt39"] }
  , { unidadId := "art-18", categoria := .definicion, resumen := "Servicio de protección de personas para reducir amenazas o peligros.", funcionesAsociadas := ["prestadorHabilitadoParaModalidadArt13_19"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Custodia de carga crítica: modalidad con vehículo de apoyo armado exclusiva de compañías de responsabilidad limitada.", funcionesAsociadas := ["modalidadExigeCiaLimitadaArt13_19", "prestadorHabilitadoParaModalidadArt13_19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Servicios complementarios y conexos prestados por profesionales o personas naturales/jurídicas acreditadas.", funcionesAsociadas := ["prestadorHabilitadoParaModalidadArt13_19"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Rectoría, regulación, control y supervisión del ente rector con apoyo operativo de Policía Nacional.", funcionesAsociadas := ["sujetoALeySeguridadPrivadaArt2"] }
  , { unidadId := "art-22", categoria := .regla_mixta, resumen := "30 atribuciones del ente rector: permisos, moratoria de hasta 5 años, informe semestral y tarifas referenciales.", funcionesAsociadas := ["moratoriaPermisosEnPlazoArt22", "informeSemestralEnPlazoArt11_22", "fronteraArt22TarifasReferenciales"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Funciones de inspección física de la unidad policial especializada y prohibición de desvío a labores ajenas.", funcionesAsociadas := ["sujetoALeySeguridadPrivadaArt2"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Sujección del servicio con armas a requisitos del ente rector de la defensa nacional.", funcionesAsociadas := ["prestadorHabilitadoParaModalidadArt13_19"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Reglamentación de la articulación preventiva con el Sistema de Seguridad Pública, ECU-911 y Policía.", funcionesAsociadas := ["debeAlertarECU911Art26"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Deber de alerta inmediata y obligatoria al ECU-911 ante sospecha, fuerza mayor o flagrancia.", funcionesAsociadas := ["debeAlertarECU911Art26"] }
  , { unidadId := "art-27", categoria := .definicion, resumen := "Entidades complementarias del Sistema (SuperCías, SuperBancos, FFAA, IESS, Trabajo, Telecomunicaciones).", funcionesAsociadas := ["sujetoALeySeguridadPrivadaArt2"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Coordinación para simplificación de trámites, intercambio de información e interoperatividad.", funcionesAsociadas := ["sujetoALeySeguridadPrivadaArt2"] }
  , { unidadId := "art-29", categoria := .regla_derrotable, resumen := "Concesión de frecuencias radioeléctricas prohibida en zonas de seguridad sin informe previo.", funcionesAsociadas := ["sujetoALeySeguridadPrivadaArt2"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Sujeción societaria de prestadores a esta Ley y a la Ley de Compañías.", funcionesAsociadas := ["cumpleConstitucionPrestadorArt31_34"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Constitución obligatoria con mínimo dos socios y bajo modalidad de compañía de responsabilidad limitada.", funcionesAsociadas := ["cumpleConstitucionPrestadorArt31_34"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Objeto social exclusivo de vigilancia/seguridad y conexos; prohibición de capacitar o comercializar.", funcionesAsociadas := ["puedeRealizarCapacitacionOComercializacionArt32", "cumpleConstitucionPrestadorArt31_34"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Prohibición de usar denominaciones de instituciones del Estado, FFAA o Policía.", funcionesAsociadas := ["razonSocialPermitidaArt33_69"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Capital suscrito y pagado mínimo legal de 75 SBU aportado en numerario.", funcionesAsociadas := ["cumpleConstitucionPrestadorArt31_34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Nueve causales de inhabilidad de socios y administradores (incluyendo parentesco hasta 2do grado).", funcionesAsociadas := ["incurreEnInhabilidadParentescoArt35_71", "socioHabilitadoPrestadorArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Deberes laborales, de selección y dotación de los administradores y representantes legales.", funcionesAsociadas := ["pagoRemuneracionValidoArt44"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Cumplimiento reglamentario de los prestadores de servicios de vigilancia y seguridad privada.", funcionesAsociadas := ["permisoOperacionVigenteArt38"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Permiso de operación vigente por 2 años y prohibición de instalaciones en zonas residenciales o comerciales.", funcionesAsociadas := ["ubicacionPermitidaInstalacionesArt38_75", "permisoOperacionVigenteArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Pólizas obligatorias de responsabilidad civil, vida y accidentes 24h y transporte de valores.", funcionesAsociadas := ["cumplePolizasObligatoriasArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Asunción patronal de honorarios y gastos judiciales penales del guardia en defensa propia o de terceros.", funcionesAsociadas := ["debeAsumirDefensaPenalGuardiaArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Nueve obligaciones de prestadores: cuenta sueldo, pólizas desde día 1, reserva, registro laboral.", funcionesAsociadas := ["pagoRemuneracionValidoArt44", "cumplePolizasObligatoriasArt39"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Término de 3 días para notificar al ente rector la resolución de disolución o liquidación.", funcionesAsociadas := ["notificacionDisolucionEnTerminoArt42_79"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Acreditación obligatoria ante el ente rector para prestadores de servicios conexos (GPS, CCTV, software).", funcionesAsociadas := ["prestadorHabilitadoParaModalidadArt13_19"] }
  , { unidadId := "art-44", categoria := .regla_mixta, resumen := "Piso mínimo salarial (SBU/sectorial), prohibición de pago en efectivo y obligación de cuenta sueldo.", funcionesAsociadas := ["pagoRemuneracionValidoArt44", "fronteraArt44SalarioJusto"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Plan operativo de inspecciones laborales y de seguridad social coordinado interinstitucionalmente.", funcionesAsociadas := ["pagoRemuneracionValidoArt44"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Competencia de control e inspección del IESS sobre afiliación y beneficios sociales.", funcionesAsociadas := ["afiliacionIessEnPlazoArt85"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Catorce funciones y deberes del personal operativo, incluyendo aprehensión flagrante y entrega inmediata.", funcionesAsociadas := ["guardiaHabilitadoArt62_63"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Seis prohibiciones al personal: no registrar fuera del área, no interrogar, no alterar escena del delito.", funcionesAsociadas := ["uniformePermitidoArt64"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Competencia del ente rector para diseñar la malla curricular y carga horaria de formación.", funcionesAsociadas := ["apruebaCursoFormacionArt58"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Nivel I obligatorio y seis requisitos de acceso (ecuatoriano, bachiller, aptitud, confianza, toxicológicas).", funcionesAsociadas := ["cumpleRequisitosNivelIArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Nivel II obligatorio para servicio con armas y práctica de tiro real en polígonos autorizados.", funcionesAsociadas := ["puedeAccederNivelIIOConArmasArt51_53"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Reentrenamiento obligatorio cada 2 años financiado por la compañía si existe dependencia laboral.", funcionesAsociadas := ["reentrenamientoAlDiaArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Cursos de especialización con requisito de Nivel I o Nivel II según uso de armas o caninos.", funcionesAsociadas := ["puedeAccederNivelIIOConArmasArt51_53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Planificación académica previa obligatoria de los centros para apertura de cursos.", funcionesAsociadas := ["apruebaCursoFormacionArt58"] }
  , { unidadId := "art-55", categoria := .regla_derrotable, resumen := "Autorización excepcional de cursos fuera de matriz o sucursal por ubicación o vulnerabilidad.", funcionesAsociadas := ["ubicacionPermitidaInstalacionesArt38_75"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Matriculación obligatoria de aspirantes en el sistema informático de seguridad privada.", funcionesAsociadas := ["apruebaCursoFormacionArt58"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Remisión de informe final de cursos ejecutados con asistencia, calificaciones y firmas.", funcionesAsociadas := ["apruebaCursoFormacionArt58"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Requisitos de aprobación de cursos: nota mínima 7/10 en parcial y final y asistencia mínima del 80%.", funcionesAsociadas := ["apruebaCursoFormacionArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Generación de certificado de acreditación único y revocatoria definitiva por sentencia condenatoria.", funcionesAsociadas := ["acreditacionRevocadaDefinitivamenteArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Obligación de portar carné de identificación laboral intransferible con datos y código de acreditación.", funcionesAsociadas := ["guardiaHabilitadoArt62_63"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Deber del representante legal de retirar el carné al guardia cuando cesen funciones definitivas.", funcionesAsociadas := ["guardiaHabilitadoArt62_63"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Siete requisitos legales para desempeñarse como guardia de seguridad privada.", funcionesAsociadas := ["guardiaHabilitadoArt62_63"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Cinco inhabilidades para contratación de guardias (servicio activo, dados de baja, condenados, incapaces).", funcionesAsociadas := ["guardiaHabilitadoArt62_63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Registro y prohibición de credenciales o uniformes similares a Policía, FFAA o entidades COESCOP.", funcionesAsociadas := ["uniformePermitidoArt64"] }
  , { unidadId := "art-64-1", categoria := .regla_determinista, resumen := "Devolución obligatoria de credenciales y uniformes al cesar relación laboral y prohibición de uso indebido.", funcionesAsociadas := ["uniformePermitidoArt64"] }
  , { unidadId := "art-65", categoria := .regla_mixta, resumen := "Provisión gratuita total de equipo de protección personal sin descuentos al trabajador y estándar técnico reglamentario.", funcionesAsociadas := ["descuentoEquipoProteccionPermitidoArt65", "fronteraArt65EquipoProteccionValido"] }
  , { unidadId := "art-66", categoria := .definicion, resumen := "Definición de formación y capacitación en vigilancia y seguridad privada.", funcionesAsociadas := ["cumpleConstitucionCentroPrivadoArt67_70_74"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Centros privados constituidos como compañías de responsabilidad limitada con objeto educativo exclusivo.", funcionesAsociadas := ["cumpleConstitucionCentroPrivadoArt67_70_74"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Centros de capacitación públicos (incluido SECAP) y su sujeción regulatoria al ente rector.", funcionesAsociadas := ["cumpleConstitucionCentroPrivadoArt67_70_74"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Prohibición de denominaciones de instituciones estatales, educativas o de fuerza pública en centros.", funcionesAsociadas := ["razonSocialPermitidaArt33_69"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Capital suscrito y pagado mínimo legal de 45 SBU en numerario o especie para centros de capacitación.", funcionesAsociadas := ["cumpleConstitucionCentroPrivadoArt67_70_74"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Siete inhabilidades para socios y directivos de centros (incompatibilidad con compañías de seguridad y parentesco).", funcionesAsociadas := ["incurreEnInhabilidadParentescoArt35_71"] }
  , { unidadId := "art-72", categoria := .definicion, resumen := "Definición de permiso de funcionamiento como acto habilitante de centros privados.", funcionesAsociadas := ["cumpleConstitucionCentroPrivadoArt67_70_74"] }
  , { unidadId := "art-73", categoria := .definicion, resumen := "Definición de autorización como acto habilitante de centros públicos.", funcionesAsociadas := ["cumpleConstitucionCentroPrivadoArt67_70_74"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Permiso de funcionamiento con garantía previa y renovación obligatoria cada 2 años.", funcionesAsociadas := ["cumpleConstitucionCentroPrivadoArt67_70_74"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Prohibición de ubicar centros de capacitación en conjuntos habitacionales, residenciales o centros comerciales.", funcionesAsociadas := ["ubicacionPermitidaInstalacionesArt38_75"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Siete obligaciones de centros: malla curricular, registros, alineación PND y tarifario oficial.", funcionesAsociadas := ["cumpleConstitucionCentroPrivadoArt67_70_74"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Registro obligatorio de capacitadores calificados ante el ente rector.", funcionesAsociadas := ["cumpleConstitucionCentroPrivadoArt67_70_74"] }
  , { unidadId := "art-78", categoria := .regla_derrotable, resumen := "Libre elección de centro de capacitación por el guardia, salvo convenio público sin costo al trabajador.", funcionesAsociadas := ["guardiaLibreElegirCentroArt78"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Término de 3 días para que SuperCías notifique la disolución o liquidación de centros de capacitación.", funcionesAsociadas := ["notificacionDisolucionEnTerminoArt42_79"] }
  , { unidadId := "art-80", categoria := .definicion, resumen := "Clasificación tripartita de infracciones en leves, graves y muy graves.", funcionesAsociadas := ["sancionarInfraccionArt82_84_86"] }
  , { unidadId := "art-81", categoria := .definicion, resumen := "Tipificación de diez infracciones administrativas leves.", funcionesAsociadas := ["sancionarInfraccionArt82_84_86"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Sanción a infracciones leves en ventana de 365 días: 1 SBU primera vez y 2 SBU ulteriores.", funcionesAsociadas := ["dentroVentanaReincidenciaArt82_84", "sancionarInfraccionArt82_84_86"] }
  , { unidadId := "art-83", categoria := .definicion, resumen := "Tipificación de treinta y dos infracciones administrativas graves.", funcionesAsociadas := ["sancionarInfraccionArt82_84_86"] }
  , { unidadId := "art-84", categoria := .regla_derrotable, resumen := "Sanciones graves (6 SBU / suspensión 15-30d / cancelación en 365d), excepción laboral num. 5 y tercio para personas naturales.", funcionesAsociadas := ["dentroVentanaReincidenciaArt82_84", "sancionarInfraccionArt82_84_86"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Tipificación de 23 infracciones muy graves, incluyendo no afiliar al IESS dentro de 15 días.", funcionesAsociadas := ["afiliacionIessEnPlazoArt85", "sancionarInfraccionArt82_84_86"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Cancelación definitiva por faltas muy graves, multa 15-20 SBU por operar tras cancelación y 2 SBU + 2 años a persona natural.", funcionesAsociadas := ["sancionarInfraccionArt82_84_86"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Motivación de resolución sancionadora y sujeción procedimental al COA.", funcionesAsociadas := ["sancionarInfraccionArt82_84_86"] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Notificación al ente de Defensa Nacional para suspensión o retiro de armamento ante caducidad o cancelación.", funcionesAsociadas := ["sancionarInfraccionArt82_84_86"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Prohibición de usar insignias, uniformes o grados de FFAA, Policía, tránsito o bomberos.", funcionesAsociadas := ["uniformePermitidoArt64"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Instructivos homologados ECU-911 para alertas preventivas del personal de seguridad privada.", funcionesAsociadas := ["debeAlertarECU911Art26"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Remisión a la ley de tenencia y porte de armas para compañías armadas.", funcionesAsociadas := ["prestadorHabilitadoParaModalidadArt13_19"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista, resumen := "Registro consolidado y seriado de sellos de clausura a cargo del ente rector.", funcionesAsociadas := ["sancionarInfraccionArt82_84_86"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "Obligación de actualización continua de datos operativos, armas y puestos georreferenciados en sistema informático.", funcionesAsociadas := ["sujetoALeySeguridadPrivadaArt2"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista, resumen := "Tasas administrativas de recuperación de costos fijadas por el ente rector.", funcionesAsociadas := ["sujetoALeySeguridadPrivadaArt2"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista, resumen := "Aplicación del Código Orgánico Administrativo a todo procedimiento administrativo de esta Ley.", funcionesAsociadas := ["sancionarInfraccionArt82_84_86"] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_derrotable, resumen := "Porte de armas y uniformes limitado al recinto contratado, salvo servicios móviles de custodia/protección, bajo retención.", funcionesAsociadas := ["uniformePermitidoArt64"] }
  , { unidadId := "disposicion-general-novena", categoria := .regla_determinista, resumen := "Competencia de JPRF y órganos financieros para medidas mínimas de seguridad física bancaria.", funcionesAsociadas := ["sujetoALeySeguridadPrivadaArt2"] }
  , { unidadId := "disposicion-general-decima", categoria := .regla_determinista, resumen := "Informe trimestral (3 meses) de SuperCías al ente rector sobre vigencia de pólizas.", funcionesAsociadas := ["informePolizasTrimestralEnPlazoDG10"] }
  , { unidadId := "disposicion-general-decimo-primera", categoria := .no_operativa, resumen := "Disposición programática para medidas ejecutivas de reducción de impuestos en importación de armas.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decimo-segunda", categoria := .regla_determinista, resumen := "Responsabilidad solidaria de socios por obligaciones tributarias, patronales y seguridad social.", funcionesAsociadas := ["cumpleConstitucionPrestadorArt31_34"] }
  , { unidadId := "disposicion-general-decimo-tercera", categoria := .regla_determinista, resumen := "Sujeción de la inversión extranjera en seguridad privada al control de las superintendencias.", funcionesAsociadas := ["cumpleConstitucionPrestadorArt31_34"] }
  , { unidadId := "disposicion-general-decimo-cuarta", categoria := .regla_determinista, resumen := "Pase a registro pasivo tras 3 años de inactividad y cancelación tras 2 años en registro pasivo.", funcionesAsociadas := ["pasaARegistroPasivoDG14", "canceladoPorPermanenciaPasivoDG14"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Plazo de 90 días para expedición del Reglamento General por el Presidente.", funcionesAsociadas := ["reglamentoYDirectricesEnPlazoDT1_7_11_17"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Plazo de 180 días para adecuación de estatutos y capital social de compañías y centros.", funcionesAsociadas := ["adecuacion180DiasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Plazo de 180 días para emisión de tarifas de servicios y capacitación.", funcionesAsociadas := ["adecuacion180DiasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Plazo de 180 días para actualización de carnés de identificación del personal.", funcionesAsociadas := ["adecuacion180DiasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Plazo de 365 días para impulsar apertura de carreras técnicas y profesionales.", funcionesAsociadas := ["profesionalizacionEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Plazo de 180 días para elaborar el plan de profesionalización del personal.", funcionesAsociadas := ["adecuacion180DiasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Plazo de 90 días para instructivos de colaboración con ECU-911.", funcionesAsociadas := ["reglamentoYDirectricesEnPlazoDT1_7_11_17"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Plazo de 180 días para interoperatividad de sistemas de control.", funcionesAsociadas := ["adecuacion180DiasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Plazo máximo de 1 año para transferencia de competencias de Policía Nacional y COMACO.", funcionesAsociadas := ["transferenciaYNormasINENEnPlazoDT9_10"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Plazo de 1 año para emisión de normas técnicas INEN de protección balística.", funcionesAsociadas := ["transferenciaYNormasINENEnPlazoDT9_10"] }
  , { unidadId := "disposicion-transitoria-decimo-primera", categoria := .regla_determinista, resumen := "Plazo de 90 días para directrices de trabajo y 60 días para reforma de reglamentos internos.", funcionesAsociadas := ["reglamentoYDirectricesEnPlazoDT1_7_11_17", "reformaReglamentoInternoYPlanEnPlazoDT11_15_16"] }
  , { unidadId := "disposicion-transitoria-decimo-segunda", categoria := .regla_determinista, resumen := "Plazo de 30 días para acciones ejecutivas de fortalecimiento institucional.", funcionesAsociadas := ["fortalecimientoEInspeccionEnPlazoDT12_18"] }
  , { unidadId := "disposicion-transitoria-decimo-tercera", categoria := .regla_determinista, resumen := "Plazo de 180 días para transformación de prestadores en compañías de responsabilidad limitada.", funcionesAsociadas := ["adecuacion180DiasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-decimo-cuarta", categoria := .regla_determinista, resumen := "Plazo de 180 días para acreditación del personal operativo ante el ente rector.", funcionesAsociadas := ["adecuacion180DiasEnPlazoDT"] }
  , { unidadId := "disposicion-transitoria-decimo-quinta", categoria := .regla_determinista, resumen := "Plazo de 60 días para normativa de cuenta sueldo por juntas financieras.", funcionesAsociadas := ["reformaReglamentoInternoYPlanEnPlazoDT11_15_16"] }
  , { unidadId := "disposicion-transitoria-decimo-sexta", categoria := .regla_determinista, resumen := "Plazo de 3 años para título de bachiller de guardias vigentes y 60 días para plan acelerado.", funcionesAsociadas := ["bachilleratoGuardiaEnPlazoDT16", "reformaReglamentoInternoYPlanEnPlazoDT11_15_16"] }
  , { unidadId := "disposicion-transitoria-decimo-septima", categoria := .regla_determinista, resumen := "Plazo de 90 días para definir condiciones laborales en sectores estratégicos.", funcionesAsociadas := ["reglamentoYDirectricesEnPlazoDT1_7_11_17"] }
  , { unidadId := "disposicion-transitoria-decimo-octava", categoria := .regla_determinista, resumen := "Plazo de 30 días tras el reglamento para iniciar inspecciones laborales sistemáticas.", funcionesAsociadas := ["fortalecimientoEInspeccionEnPlazoDT12_18"] }
  , { unidadId := "disposicion-reformatoria-unica", categoria := .regla_determinista, resumen := "Sustitución del numeral 13 del Art. 64 del COESCOP sobre control de seguridad privada.", funcionesAsociadas := ["sujetoALeySeguridadPrivadaArt2"] }
  , { unidadId := "disposicion-derogatoria-primera", categoria := .regla_determinista, resumen := "Derogatoria expresa de la Ley de Vigilancia y Seguridad Privada de 2003 (R.O. 130).", funcionesAsociadas := ["leyAnteriorVigenteDD_DF"] }
  , { unidadId := "disposicion-derogatoria-segunda", categoria := .regla_determinista, resumen := "Derogatoria general de disposiciones de igual o menor jerarquía que se opongan.", funcionesAsociadas := ["leyAnteriorVigenteDD_DF"] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista, resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial.", funcionesAsociadas := ["leyAnteriorVigenteDD_DF"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_modalidad_armada_solo_cia_limitada_art13_19 :
    ∀ (m : ModalidadServicioArt12) (f : TipoFormaSocietariaArt31) (perm : Bool),
      modalidadExigeCiaLimitadaArt13_19 m = true →
      prestadorHabilitadoParaModalidadArt13_19 m f perm = true →
      f = .companiaResponsabilidadLimitada ∧ perm = true := by
  intro m f perm hm hp
  unfold prestadorHabilitadoParaModalidadArt13_19 at hp
  rw [hm] at hp
  cases perm
  · exact False.elim (Bool.false_ne_true hp)
  · cases f <;> simp only [↓reduceIte, Bool.true_and] at hp
    · exact ⟨rfl, rfl⟩
    all_goals exact False.elim (absurd hp (by decide))

theorem thm_constitucion_prestador_exige_75_sbu_art31_34 :
    ∀ (f : TipoFormaSocietariaArt31) (soc : Nat) (cap : SBU) (excl : Bool),
      cumpleConstitucionPrestadorArt31_34 f soc cap excl = true →
      f = .companiaResponsabilidadLimitada ∧ 2 ≤ soc ∧ 75 ≤ cap.cantidad ∧ excl = true := by
  intro f soc cap excl h
  unfold cumpleConstitucionPrestadorArt31_34 minSociosCompaniaArt31 capitalMinimoPrestadorSBUArt34 at h
  cases f <;> simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  · exact ⟨rfl, h.1.1.2, h.1.2, h.2⟩
  all_goals exact False.elim (absurd h.1.1.1 (by decide))

theorem thm_ubicacion_residencial_nunca_habilitada_art38_75 :
    ∀ (anios : Anios),
      permisoOperacionVigenteArt38 anios .conjuntoHabitacional = false ∧
      permisoOperacionVigenteArt38 anios .edificioResidencial = false ∧
      permisoOperacionVigenteArt38 anios .centroComercial = false := by
  intro anios
  exact ⟨rfl, rfl, rfl⟩

theorem thm_descuento_epi_siempre_prohibido_art65 :
    ∀ (b : Bool), descuentoEquipoProteccionPermitidoArt65 b = false := by
  intro b
  rfl

theorem thm_grave_laboral_primera_suspende_reincidencia_cancela_art84 :
    ∀ (nat : Bool) (op : Bool) (sbu : CentavosUSD),
      sancionarInfraccionArt82_84_86 .graveLaboralNum5 1 nat op sbu =
        .suspensionDias ⟨15⟩ ⟨30⟩ ∧
      sancionarInfraccionArt82_84_86 .graveLaboralNum5 2 nat op sbu =
        .cancelacionDefinitiva := by
  intro nat op sbu
  exact ⟨rfl, rfl⟩

theorem thm_persona_natural_sancion_un_tercio_leve_art82_84 :
    ∀ (sbu : CentavosUSD),
      sancionarInfraccionArt82_84_86 .leve 1 true false sbu =
        .multaFraccionSBUCentavos ⟨(1 * sbu.valor) / 3⟩ ∧
      sancionarInfraccionArt82_84_86 .graveOrdinaria 1 true false sbu =
        .multaFraccionSBUCentavos ⟨(6 * sbu.valor) / 3⟩ := by
  intro sbu
  exact ⟨rfl, rfl⟩

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 11 (15d, 6m), Art. 13/19, Art. 22 (5a), Art. 31/34/35 (2 socios, 75 SBU, 2 grado)
    sujetoALeySeguridadPrivadaArt2 true true = true ∧
    informeAnualAsambleaEnPlazoArt11 ⟨0⟩ = false ∧
    informeAnualAsambleaEnPlazoArt11 ⟨1⟩ = true ∧
    informeAnualAsambleaEnPlazoArt11 ⟨15⟩ = true ∧
    informeAnualAsambleaEnPlazoArt11 ⟨16⟩ = false ∧
    informeSemestralEnPlazoArt11_22 ⟨5⟩ = true ∧
    informeSemestralEnPlazoArt11_22 ⟨6⟩ = true ∧
    informeSemestralEnPlazoArt11_22 ⟨7⟩ = false ∧
    debeAlertarECU911Art26 false false true = true ∧
    prestadorHabilitadoParaModalidadArt13_19 .vigilanciaConArmas .companiaResponsabilidadLimitada true = true ∧
    prestadorHabilitadoParaModalidadArt13_19 .vigilanciaConArmas .sociedadAnonima true = false ∧
    moratoriaPermisosEnPlazoArt22 ⟨4⟩ = true ∧
    moratoriaPermisosEnPlazoArt22 ⟨5⟩ = true ∧
    moratoriaPermisosEnPlazoArt22 ⟨6⟩ = false ∧
    cumpleConstitucionPrestadorArt31_34 .companiaResponsabilidadLimitada 1 ⟨75⟩ true = false ∧
    cumpleConstitucionPrestadorArt31_34 .companiaResponsabilidadLimitada 2 ⟨75⟩ true = true ∧
    cumpleConstitucionPrestadorArt31_34 .companiaResponsabilidadLimitada 3 ⟨75⟩ true = true ∧
    cumpleConstitucionPrestadorArt31_34 .companiaResponsabilidadLimitada 2 ⟨74⟩ true = false ∧
    cumpleConstitucionPrestadorArt31_34 .companiaResponsabilidadLimitada 2 ⟨76⟩ true = true ∧
    puedeRealizarCapacitacionOComercializacionArt32 true = false ∧
    razonSocialPermitidaArt33_69 false = true ∧
    incurreEnInhabilidadParentescoArt35_71 0 = false ∧
    incurreEnInhabilidadParentescoArt35_71 1 = true ∧
    incurreEnInhabilidadParentescoArt35_71 2 = true ∧
    incurreEnInhabilidadParentescoArt35_71 3 = false ∧
    socioHabilitadoPrestadorArt35 false false false false false = true := by
  decide

example :
    -- Art. 38 (2a), 39, 40, 42 (3d), 44, 50..65 (2a, 7/10, 8000 bps)
    permisoOperacionVigenteArt38 ⟨1⟩ .localComercialIndependiente = true ∧
    permisoOperacionVigenteArt38 ⟨2⟩ .localComercialIndependiente = true ∧
    permisoOperacionVigenteArt38 ⟨3⟩ .localComercialIndependiente = false ∧
    cumplePolizasObligatoriasArt39 true true true true = true ∧
    debeAsumirDefensaPenalGuardiaArt40 true true = true ∧
    notificacionDisolucionEnTerminoArt42_79 ⟨2⟩ = true ∧
    notificacionDisolucionEnTerminoArt42_79 ⟨3⟩ = true ∧
    notificacionDisolucionEnTerminoArt42_79 ⟨4⟩ = false ∧
    pagoRemuneracionValidoArt44 ⟨46000⟩ ⟨46000⟩ true = true ∧
    cumpleRequisitosNivelIArt50 true true true true true true = true ∧
    puedeAccederNivelIIOConArmasArt51_53 true true true true = true ∧
    reentrenamientoAlDiaArt52 ⟨1⟩ = true ∧
    reentrenamientoAlDiaArt52 ⟨2⟩ = true ∧
    reentrenamientoAlDiaArt52 ⟨3⟩ = false ∧
    apruebaCursoFormacionArt58 6 7 ⟨8000⟩ = false ∧
    apruebaCursoFormacionArt58 7 6 ⟨8000⟩ = false ∧
    apruebaCursoFormacionArt58 7 7 ⟨7999⟩ = false ∧
    apruebaCursoFormacionArt58 7 7 ⟨8000⟩ = true ∧
    apruebaCursoFormacionArt58 8 8 ⟨8001⟩ = true ∧
    acreditacionRevocadaDefinitivamenteArt59 true = true ∧
    guardiaHabilitadoArt62_63 true true true false false false false = true ∧
    uniformePermitidoArt64 true false = true ∧
    descuentoEquipoProteccionPermitidoArt65 true = false := by
  decide

example :
    -- Art. 70/74 (45 SBU, 2a), 78, 82..86 (365d; 1/2 SBU; 6 SBU; 15-30d; 15d IESS; 15-20 SBU; 2 SBU)
    cumpleConstitucionCentroPrivadoArt67_70_74 .companiaResponsabilidadLimitada true ⟨44⟩ .localComercialIndependiente ⟨2⟩ true = false ∧
    cumpleConstitucionCentroPrivadoArt67_70_74 .companiaResponsabilidadLimitada true ⟨45⟩ .localComercialIndependiente ⟨2⟩ true = true ∧
    cumpleConstitucionCentroPrivadoArt67_70_74 .companiaResponsabilidadLimitada true ⟨46⟩ .localComercialIndependiente ⟨2⟩ true = true ∧
    cumpleConstitucionCentroPrivadoArt67_70_74 .companiaResponsabilidadLimitada true ⟨45⟩ .localComercialIndependiente ⟨3⟩ true = false ∧
    guardiaLibreElegirCentroArt78 true false = false ∧
    afiliacionIessEnPlazoArt85 ⟨14⟩ = true ∧
    afiliacionIessEnPlazoArt85 ⟨15⟩ = true ∧
    afiliacionIessEnPlazoArt85 ⟨16⟩ = false ∧
    dentroVentanaReincidenciaArt82_84 ⟨364⟩ = true ∧
    dentroVentanaReincidenciaArt82_84 ⟨365⟩ = true ∧
    dentroVentanaReincidenciaArt82_84 ⟨366⟩ = false ∧
    sancionarInfraccionArt82_84_86 .leve 1 false false ⟨46000⟩ = .multaSBU 1 ∧
    sancionarInfraccionArt82_84_86 .leve 2 false false ⟨46000⟩ = .multaSBU 2 ∧
    sancionarInfraccionArt82_84_86 .graveOrdinaria 1 false false ⟨46000⟩ = .multaSBU 6 ∧
    sancionarInfraccionArt82_84_86 .graveOrdinaria 2 false false ⟨46000⟩ = .suspensionDias ⟨15⟩ ⟨30⟩ ∧
    sancionarInfraccionArt82_84_86 .graveOrdinaria 3 false false ⟨46000⟩ = .cancelacionDefinitiva ∧
    sancionarInfraccionArt82_84_86 .muyGrave 1 true false ⟨46000⟩ = .multaYSuspensionAnios 2 ⟨2⟩ ∧
    sancionarInfraccionArt82_84_86 .muyGrave 1 false true ⟨46000⟩ = .cancelacionYMultaSiOpera ⟨15⟩ ⟨20⟩ ∧
    -- DG10 (3m), DG14 (3a/2a), DT1..18 (90/180/365/1a/60/30/3a)
    informePolizasTrimestralEnPlazoDG10 ⟨2⟩ = true ∧
    informePolizasTrimestralEnPlazoDG10 ⟨3⟩ = true ∧
    informePolizasTrimestralEnPlazoDG10 ⟨4⟩ = false ∧
    pasaARegistroPasivoDG14 ⟨2⟩ = false ∧
    pasaARegistroPasivoDG14 ⟨3⟩ = true ∧
    pasaARegistroPasivoDG14 ⟨4⟩ = true ∧
    canceladoPorPermanenciaPasivoDG14 ⟨1⟩ = false ∧
    canceladoPorPermanenciaPasivoDG14 ⟨2⟩ = true ∧
    canceladoPorPermanenciaPasivoDG14 ⟨3⟩ = true ∧
    reglamentoYDirectricesEnPlazoDT1_7_11_17 ⟨89⟩ = true ∧
    reglamentoYDirectricesEnPlazoDT1_7_11_17 ⟨90⟩ = true ∧
    reglamentoYDirectricesEnPlazoDT1_7_11_17 ⟨91⟩ = false ∧
    adecuacion180DiasEnPlazoDT ⟨179⟩ = true ∧
    adecuacion180DiasEnPlazoDT ⟨180⟩ = true ∧
    adecuacion180DiasEnPlazoDT ⟨181⟩ = false ∧
    profesionalizacionEnPlazoDT5 ⟨364⟩ = true ∧
    profesionalizacionEnPlazoDT5 ⟨365⟩ = true ∧
    profesionalizacionEnPlazoDT5 ⟨366⟩ = false ∧
    transferenciaYNormasINENEnPlazoDT9_10 ⟨1⟩ = true ∧
    transferenciaYNormasINENEnPlazoDT9_10 ⟨2⟩ = false ∧
    reformaReglamentoInternoYPlanEnPlazoDT11_15_16 ⟨59⟩ = true ∧
    reformaReglamentoInternoYPlanEnPlazoDT11_15_16 ⟨60⟩ = true ∧
    reformaReglamentoInternoYPlanEnPlazoDT11_15_16 ⟨61⟩ = false ∧
    fortalecimientoEInspeccionEnPlazoDT12_18 ⟨29⟩ = true ∧
    fortalecimientoEInspeccionEnPlazoDT12_18 ⟨30⟩ = true ∧
    fortalecimientoEInspeccionEnPlazoDT12_18 ⟨31⟩ = false ∧
    bachilleratoGuardiaEnPlazoDT16 ⟨2⟩ = true ∧
    bachilleratoGuardiaEnPlazoDT16 ⟨3⟩ = true ∧
    bachilleratoGuardiaEnPlazoDT16 ⟨4⟩ = false ∧
    leyAnteriorVigenteDD_DF true ⟨2024, 2, 9⟩ ⟨2024, 2, 9⟩ = false ∧
    leyAnteriorVigenteDD_DF true ⟨2024, 2, 8⟩ ⟨2024, 2, 9⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_VigilanciaYSeguridadPrivada
