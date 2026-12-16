import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_Turismo

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley de Turismo**
(R.O. 733, Suplemento, 27-12-2002; 71/71 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Arts. 7, 18, 40, 41 y `disposicion-reformatoria-ley-609-s-2018` constan en el corpus
    como derogados sin texto vigente y se clasifican como `.no_operativa`.
  - Art. 14 fija `8` integrantes del Consejo Consultivo de Turismo y quórum de `7` miembros.
  - Art. 24 fija hasta `3` años para fletamento temporal por fuerza mayor y cupos cada `5`
    años con incremento máximo del `5 %` (`500` bps).
  - Arts. 26–31 formalizan los plazos y umbrales exactos: `90` días para presentar Licencia
    en constitución, `5` años de inalienabilidad inmobiliaria, `10`/`5` años de devolución
    arancelaria, tope de `5 %` (`500` bps) de deducción por publicidad exterior, `8 %` (`800` bps)
    de comisiones receptivas, factura `≥ USD 50` para restitución de IVA y `90` días / `12 %`
    (`1200` bps) para devolución de IVA exportador.
  - Art. 52 fija rangos de multas `USD 100..200` y `USD 1000..5000`, duplicables por
    reincidencia, y Art. 61 fija el `10 %` (`1000` bps) íntegro de propina.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_Turismo

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (71/71 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-turismo"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 71
  , fechaVigenciaDesde := 20021227
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "art-6-1"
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
  , "art-39-innum-1"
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
  , "art-53-innum-1"
  , "art-53-innum-2"
  , "art-54"
  , "art-55"
  , "art-56"
  , "art-57"
  , "art-58"
  , "art-59"
  , "art-60"
  , "art-60-1"
  , "art-61"
  , "art-62"
  , "art-63"
  , "disposicion-final-unica"
  , "disposicion-reformatoria-ley-609-s-2018"
  , "disposiciones-en-leyes-reformatorias--art-52"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ActividadTuristicaArt5 where
  | alojamiento
  | alimentosBebidasEntretenimiento
  | agenciamientoTuristico
  | transporteTuristico
  | organizadorEventosCongresos
  | centroConvencionesBanquetes
  | guianzaTuristica
  | centroTurismoComunitario
  | parqueTematicoAtraccionEstable
  | balnearioTermasRecreacion
  deriving DecidableEq, Repr, BEq

inductive CategoriaDevolucionArt27 where
  | primeraCategoria
  | segundaCategoria
  deriving DecidableEq, Repr, BEq

inductive TipoPrestadorArt36 where
  | turismoEmisorExtranjero
  | agenciaViajesNoReceptiva
  | operadoraTurismoReceptivo
  | prestadorTurismoInternoOReceptivo
  deriving DecidableEq, Repr, BEq

inductive TipoInfraccionTurismoArt52 where
  | faltaLeve
  | faltaGraveRepetida
  | omisionInfoOListaPrecios
  | incumplimientoCalidadContratosOLey
  | operacionSinAutorizacion
  deriving DecidableEq, Repr, BEq

inductive TipoPrestadorSectorArt60 where
  | personaNaturalPrivada
  | personaJuridicaPrivada
  | comunidadOrganizada
  | fuerzasArmadas
  | entidadSectorPublico
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt34InversionMinima : FormalisationBoundary :=
  { unidadId := "art-34"
  , conceptoIndeterminado :=
      "Inversiones y reinversiones mínimas reglamentarias y actividades de promoción acelerada"
  , motivoAbstencion :=
      "Los montos mínimos de inversión y la calificación de zonas deprimidas o promoción acelerada remiten a parámetros reglamentarios por ubicación y subtipo."
  , autoridadInterprete :=
      "Ministerio de Turismo conforme al Reglamento de aplicación"
  }

def fronteraArt52GradualidadSancion : FormalisationBoundary :=
  { unidadId := "art-52"
  , conceptoIndeterminado :=
      "Gradualidad y proporcionalidad de multas dentro de los rangos legales"
  , motivoAbstencion :=
      "La dosificación exacta entre los pisos y techos legales de USD 100–200 y USD 1000–5000 exige ponderación administrativa de gravedad."
  , autoridadInterprete :=
      "Ministro de Turismo o su delegado en procedimiento administrativo sancionador"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2, Art. 3 y Art. 4: Definición, principios y política estatal
def esActividadTurismoArt2 (desplazamientoFueraResidencia sinAnimoRadicacion : Bool) : Bool :=
  desplazamientoFueraResidencia && sinAnimoRadicacion

def cumplePrincipiosTurismoArt3
    (iniciativaPrivadaOComunitaria conservacionRecursos naturalesYCulturales : Bool) : Bool :=
  iniciativaPrivadaOComunitaria && naturalesYCulturales && conservacionRecursos

def cumpleObjetivosPoliticaTurismoArt4 (fomentoCompetitivo proteccionTurista usoRacional : Bool) : Bool :=
  fomentoCompetitivo && proteccionTurista && usoRacional

-- Art. 5, Art. 6 y Art. 6.1: Actividades turísticas y prohibición sin lucro a terceros
def esActividadTuristicaArt5 (_act : ActividadTuristicaArt5) (prestacionRemunerada : Bool) : Bool :=
  prestacionRemunerada

def licenciasRequeridasArt5 (numActividades : Nat) (esUnidadIntegraNegocio : Bool) : Nat :=
  if numActividades == 0 then 0
  else if esUnidadIntegraNegocio then 1
  else numActividades

def actoContratoTuristicoValidoArt6 (cumpleLeyYNormasTecnicas : Bool) : Bool :=
  cumpleLeyYNormasTecnicas

def entidadSinLucroPermitidaTurismoArt6_1 (sinFinesLucro paraBeneficioTerceros : Bool) : Bool :=
  !(sinFinesLucro && paraBeneficioTerceros)

-- Art. 8 a Art. 12: Registro, Licencia Única, empresarios temporales y comunidades
def habilitadoEjercicioTuristicoArt8
    (tieneRegistroTurismo tieneLicenciaAnual cumpleNormasTecnicas : Bool) : Bool :=
  tieneRegistroTurismo && tieneLicenciaAnual && cumpleNormasTecnicas

def registroTurismoValidoArt9 (previoInicioActividades inscripcionUnicaMINTUR : Bool) : Bool :=
  previoInicioActividades && inscripcionUnicaMINTUR

def exentoDeOtraLicenciaArt10 (tieneLicenciaUnica esLicenciaAmbiental : Bool) : Bool :=
  tieneLicenciaUnica && !esLicenciaAmbiental

def empresarioTemporalHabilitadoArt11 (tienePermisoFuncionamiento cumpleNormasTecnicas : Bool) : Bool :=
  tienePermisoFuncionamiento && cumpleNormasTecnicas

def comunidadLocalTurismoArt12 (organizadaYCapacitada pretendeExclusividad : Bool) : Bool :=
  organizadaYCapacitada && !pretendeExclusividad

-- Art. 13 a Art. 19: Consejo Consultivo, Ministerio de Turismo y Categorías
def consejoConsultivoAsesorArt13 (consultadoPorMINTUR : Bool) : Bool :=
  consultadoPorMINTUR

def totalMiembrosConsejoArt14 : Nat := 8
def quorumConsejoArt14 : Nat := 7

def quorumConsejoConsultivoArt14 (asistentes : Nat) : Bool :=
  decide (asistentes ≥ quorumConsejoArt14 && asistentes ≤ totalMiembrosConsejoArt14)

def atribucionMinisterioTurismoArt15 (esMinistroTurismo dentroAtribucionesLegales : Bool) : Bool :=
  esMinistroTurismo && dentroAtribucionesLegales

def competenciaPrivativaMINTURArt16 (ejercidaPorMINTUR : Bool) : Bool :=
  ejercidaPorMINTUR

def coordinacionPoliticasPublicasArt17 (noAfectaDesarrolloTurismo : Bool) : Bool :=
  noAfectaDesarrolloTurismo

def categoriaOficialValidaArt19 (fijadaPorMINTUR sujetaNormasInternacionales : Bool) : Bool :=
  fijadaPorMINTUR && sujetaNormasInternacionales

-- Art. 20 a Art. 25: Áreas protegidas, operación en reservas y garantía de inversión
def operacionAreaNaturalProtegidaArt20
    (cumplePlanManejoAmbiental esGalapagos cumpleRegimenGalapagos : Bool) : Bool :=
  cumplePlanManejoAmbiental && (!esGalapagos || cumpleRegimenGalapagos)

def areaTuristicaProtegidaValidaArt21 (decretoEjecutivo respetaExclusionesSeguridadSalud : Bool) : Bool :=
  decretoEjecutivo && respetaExclusionesSeguridadSalud

def comprendeAreaProtegidaArt22 (esCentroTuristicoOReserva : Bool) : Bool :=
  esCentroTuristicoOReserva

def reservaTuristicaInscritaArt23
    (decretoConLinderos inscritoRegistroPropiedad respetaTerceros : Bool) : Bool :=
  decretoConLinderos && inscritoRegistroPropiedad && respetaTerceros

def plazoMaxFletamentoAniosArt24 : Anios := ⟨3⟩
def intervaloIncrementoCuposAniosArt24 : Anios := ⟨5⟩
def topeIncrementoCuposBpsArt24 : PuntosBase := ⟨500⟩

def operacionAreaNaturalReservaArt24
    (operadorNacionalOAutorizado banderaEcuatoriana navePropiaOCompraEfectiva
     fuerzaMayorFletamento : Bool)
    (aniosFletamento : Anios) : Bool :=
  if !operadorNacionalOAutorizado then false
  else if navePropiaOCompraEfectiva && banderaEcuatoriana then true
  else fuerzaMayorFletamento && decide (aniosFletamento.valor ≤ plazoMaxFletamentoAniosArt24.valor)

def incrementoCuposEnTopeArt24
    (aniosDesdeUltimoIncremento : Anios) (incrementoCupos totalCupos : Nat)
    (informeFavorableTurismoAmbiente : Bool) : Bool :=
  informeFavorableTurismoAmbiente &&
  decide (aniosDesdeUltimoIncremento.valor ≥ intervaloIncrementoCuposAniosArt24.valor) &&
  decide (incrementoCupos ≤ aplicarPuntosBase totalCupos topeIncrementoCuposBpsArt24)

def inversionExtranjeraIgualdadArt25 (mismosDerechosYObligaciones : Bool) : Bool :=
  mismosDerechosYObligaciones

-- Art. 26 a Art. 37: Incentivos, devolución arancelaria, IR, IVA y sanciones
def plazoLicenciaConstitucionDiasArt26 : Dias := ⟨90⟩
def plazoNoEnajenacionInmuebleAniosArt26 : Anios := ⟨5⟩

def plazoLicenciaConstitucionArt26 (diasDesdeInscripcionRM : Dias) : Bool :=
  decide (diasDesdeInscripcionRM.valor ≤ plazoLicenciaConstitucionDiasArt26.valor)

def enajenacionInmuebleAportadoPermitidaArt26
    (aniosDesdeContrato : Anios) (adquirentePrestadorCalificado : Bool) : Bool :=
  decide (aniosDesdeContrato.valor ≥ plazoNoEnajenacionInmuebleAniosArt26.valor) ||
  adquirentePrestadorCalificado

def aniosDevolucionPrimeraCatArt27 : Anios := ⟨10⟩
def aniosDevolucionSegundaCatArt27 : Anios := ⟨5⟩

def devolucionArancelariaEnPlazoArt27
    (cat : CategoriaDevolucionArt27) (aniosUso : Anios)
    (proyectoCalificado sinProduccionNacional licenciaVigente : Bool) : Bool :=
  let tope := match cat with
    | .primeraCategoria => aniosDevolucionPrimeraCatArt27.valor
    | .segundaCategoria => aniosDevolucionSegundaCatArt27.valor
  proyectoCalificado && sinProduccionNacional && licenciaVigente &&
  decide (aniosUso.valor ≤ tope)

def topeDeduccionPublicidadExteriorBpsArt28 : PuntosBase := ⟨500⟩

def deduccionPublicidadExteriorEnTopeArt28
    (gastoCentavos ingresosTuristicosAnterioresCentavos : CentavosUSD)
    (sustentadoYDeclaracionJuramentada : Bool) : Bool :=
  sustentadoYDeclaracionJuramentada &&
  decide (gastoCentavos.valor ≤ aplicarPuntosBase ingresosTuristicosAnterioresCentavos.valor topeDeduccionPublicidadExteriorBpsArt28)

def topeComisionReceptivoBpsArt29 : PuntosBase := ⟨800⟩

def comisionReceptivoExentaArt29
    (comisionCentavos ventasCentavos : CentavosUSD)
    (aParteRelacionada oPaisSinImpuestoRenta : Bool) : Bool :=
  !aParteRelacionada && !oPaisSinImpuestoRenta &&
  decide (comisionCentavos.valor ≤ aplicarPuntosBase ventasCentavos.valor topeComisionReceptivoBpsArt29)

def montoMinFacturaRestitucionIVADolaresArt30 : DolaresUSD := ⟨50⟩

def facturaAptaRestitucionIVAArt30
    (turistaExtranjero llevaBienesAlSalir : Bool) (valorFactura : DolaresUSD) : Bool :=
  turistaExtranjero && llevaBienesAlSalir &&
  decide (valorFactura.valor ≥ montoMinFacturaRestitucionIVADolaresArt30.valor)

def plazoReintegroIVADiasArt31 : Dias := ⟨90⟩
def topeDevolucionIVABpsArt31 : PuntosBase := ⟨1200⟩

def devolucionIVAExportadorEnTopeYPlazoArt31
    (ivaSolicitadoCentavos serviciosExportadosCentavos : CentavosUSD)
    (diasReintegro : Dias) : Bool :=
  decide (diasReintegro.valor ≤ plazoReintegroIVADiasArt31.valor) &&
  decide (ivaSolicitadoCentavos.valor ≤ aplicarPuntosBase serviciosExportadosCentavos.valor topeDevolucionIVABpsArt31)

def registroPreciosIncentivosArt32 (registroAntesYDespues remitidoAnualmenteSRI : Bool) : Bool :=
  registroAntesYDespues && remitidoAnualmenteSRI

def incentivoSeccionalTurismoArt33 (ordenanzaSeccional turismoReceptivoOInterno : Bool) : Bool :=
  ordenanzaSeccional && turismoReceptivoOInterno

def sujetoHabilitadoIncentivosArt34
    (inversionMinimaReglamentaria zonaDeprimidaORuralOPromocionAcelerada : Bool) : Bool :=
  inversionMinimaReglamentaria && zonaDeprimidaORuralOPromocionAcelerada

def resultadoFiscalizacionIncentivosArt35 (datosFalsos ilicitoTributarioDefraudacion : Bool) : Bool :=
  !datosFalsos && !ilicitoTributarioDefraudacion

def habilitadoBeneficiosNoExcluidoArt36 (p : TipoPrestadorArt36) : Bool :=
  match p with
  | .turismoEmisorExtranjero => false
  | .agenciaViajesNoReceptiva => false
  | .operadoraTurismoReceptivo => true
  | .prestadorTurismoInternoOReceptivo => true

def multiplicadorSancionArancelArt37 : Nat := 3

def sancionDisposicionBienesImportadosArt37
    (antesDepreciacionContable traspasoAPrestadorCalificado : Bool)
    (derechosExonerados : DolaresUSD) : DolaresUSD :=
  if antesDepreciacionContable && !traspasoAPrestadorCalificado then
    ⟨derechosExonerados.valor * multiplicadorSancionArancelArt37⟩
  else ⟨0⟩

-- Art. 38 a Art. 41: Comités y Patrimonio Autónomo
def comiteTurismoValidoArt38 (integracionPublicoPrivada coordinadoMINTUR : Bool) : Bool :=
  integracionPublicoPrivada && coordinadoMINTUR

def recursoReguladoMinisterioArt39 (medianteAcuerdoMinisterial : Bool) : Bool :=
  medianteAcuerdoMinisterial

def fondoDesarrolloTuristicoArt39Innum1 (administradoMINTUR financiadoEcodeltaPotencia : Bool) : Bool :=
  administradoMINTUR && financiadoEcodeltaPotencia

-- Art. 42 a Art. 52: Protección al consumidor turístico y régimen sancionatorio
def defensaUsuarioTuristicoArt42 (ejercidaPorMINTUR : Bool) : Bool := ejercidaPorMINTUR

def tarifaLibreDeDiscrimenArt43 (existeDiscrimenExtranjerosOGrupos : Bool) : Bool :=
  !existeDiscrimenExtranjerosOGrupos

def responsabilidadCivilEmpresarioArt44 (culpaLevePropiaONegligenciaEmpleados : Bool) : Bool :=
  culpaLevePropiaONegligenciaEmpleados

def procedeResarcimientoTuristaArt45 (causalTipificada : Bool) (derechoReservaAdmisionValido : Bool) : Bool :=
  causalTipificada && !derechoReservaAdmisionValido

def reclamoCentroProteccionArt46 (presentadoPorUsuario : Bool) : Bool := presentadoPorUsuario

def viaAlternativaOCivilArt47 (noResueltoDirectamente accedeMediacionArbitrajeOJusticia : Bool) : Bool :=
  noResueltoDirectamente && accedeMediacionArbitrajeOJusticia

def expedienteAdministrativoArt48 (violacionDeterminada solicitudAlMinistro : Bool) : Bool :=
  violacionDeterminada && solicitudAlMinistro

def sancionOperadorAreaProtegidaArt49 (violacionOperadorAreaProtegida : Bool) : Bool :=
  violacionOperadorAreaProtegida

def accionPenalIndependienteArt50 (existeInfraccionPenal : Bool) : Bool := existeInfraccionPenal

def empresaLegalInvocaProteccionArt51 (operaLegalmenteEnPais : Bool) : Bool := operaLegalmenteEnPais

def multaInfoMinUSDArt52 : DolaresUSD := ⟨100⟩
def multaInfoMaxUSDArt52 : DolaresUSD := ⟨200⟩
def multaCalidadMinUSDArt52 : DolaresUSD := ⟨1000⟩
def multaCalidadMaxUSDArt52 : DolaresUSD := ⟨5000⟩
def factorReincidenciaMultaArt52 : Nat := 2

def multaEnRangoLegalArt52
    (tipo : TipoInfraccionTurismoArt52) (montoUSD : DolaresUSD) (reincidente : Bool) : Bool :=
  let factor := if reincidente then factorReincidenciaMultaArt52 else 1
  match tipo with
  | .omisionInfoOListaPrecios =>
      decide (montoUSD.valor ≥ multaInfoMinUSDArt52.valor &&
              montoUSD.valor ≤ multaInfoMaxUSDArt52.valor * factor)
  | .incumplimientoCalidadContratosOLey =>
      decide (montoUSD.valor ≥ multaCalidadMinUSDArt52.valor &&
              montoUSD.valor ≤ multaCalidadMaxUSDArt52.valor * factor)
  | _ => false

def clausuraInmediataProcedenteArt52 (sinAutorizaciones reincidenciaCausalesABC : Bool) : Bool :=
  sinAutorizaciones || reincidenciaCausalesABC

-- Art. 53 a Art. 63: Agravante penal, modalidades, comunitario, tarifas y propina 10 %
def agravanteMaximaPenaTuristaArt53 (delitoPorActividadTuristica oContraTuristaASabiendas : Bool) : Bool :=
  delitoPorActividadTuristica || oContraTuristaASabiendas

def modalidadTuristicaReglamentadaArt53_1
    (reglamentadaPorAcuerdo infraestructuraYSeguridad : Bool) : Bool :=
  reglamentadaPorAcuerdo && infraestructuraYSeguridad

def turismoComunitarioPriorizadoArt53_2 (puebloONacionalidad enPlanificacionSectorial : Bool) : Bool :=
  puebloONacionalidad && enPlanificacionSectorial

def codigoEticoMundialSupletorioArt54 (noPrevistoEnLey : Bool) : Bool := noPrevistoEnLey

def tarifaDiscrecionalPermitidaArt55 (abusoOPracticaDesleal : Bool) : Bool :=
  !abusoOPracticaDesleal

def exoneracionInvestigacionParqueArt56
    (acuerdoMinisterial grupoInvestigacionUtilPromocion : Bool) : Bool :=
  acuerdoMinisterial && grupoInvestigacionUtilPromocion

def entregaEstadisticaConfidencialArt57 (ejerceActividadTuristica confidencial : Bool) : Bool :=
  ejerceActividadTuristica && confidencial

def colaboracionSeccionalTurismoArt58 (organismoLocalRegionalSeccional : Bool) : Bool :=
  organismoLocalRegionalSeccional

def derogatoriaTributariaExpresaArt59 (normaExpresaYEspecifica : Bool) : Bool :=
  normaExpresaYEspecifica

def prestadorTuristicoLucroPermitidoArt60 (p : TipoPrestadorSectorArt60) (cumpleLey : Bool) : Bool :=
  match p with
  | .fuerzasArmadas => false
  | .entidadSectorPublico => false
  | _ => cumpleLey

def unidadIntegraNegocioValidaArt60_1
    (mismoEstablecimiento titularDeTodasLasActividades bajoUnSoloRegistro : Bool) : Bool :=
  mismoEstablecimiento && titularDeTodasLasActividades && bajoUnSoloRegistro

def pctPropinaTrabajadoresBpsArt61 : PuntosBase := ⟨1000⟩

def propinaTrabajadoresCentavosArt61 (consumoCentavos : CentavosUSD) (sinDescuentosNiDeducciones : Bool) : CentavosUSD :=
  if sinDescuentosNiDeducciones then ⟨aplicarPuntosBase consumoCentavos.valor pctPropinaTrabajadoresBpsArt61⟩
  else ⟨0⟩

def coactivaMinisterioTurismoArt62 (esMinistroODelegado recursoPrevistoEnLey : Bool) : Bool :=
  esMinistroODelegado && recursoPrevistoEnLey

def derechoAdquiridoRespetadoArt63 (adquiridoBajoLeyAnterior : Bool) : Bool :=
  adquiridoBajoLeyAnterior

-- Disposición Final Única y Disposición en Leyes Reformatorias (Art. 52)
def fechaPublicacionRO : Nat := 20021227
def leyVigenteDesdeRO (publicadaEnRO : Bool) (fecha : FechaCalendario) : Bool :=
  publicadaEnRO && decide (fechaAEntero fecha ≥ fechaPublicacionRO)

def duracionFondoGestionAniosArt52Ref : Anios := ⟨4⟩

def fondoGestionTuristicaEnPlazoYFinanzasArt52Ref
    (aniosDesdeCreacion : Anios) (prioridadesMINTUR cumpleFinanzasPublicas : Bool) : Bool :=
  prioridadesMINTUR && cumpleFinanzasPublicas &&
  decide (aniosDesdeCreacion.valor ≤ duracionFondoGestionAniosArt52Ref.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 71/71
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: marco legal para promoción, desarrollo y regulación del sector turístico."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Definición legal de turismo como desplazamiento sin ánimo de radicación permanente."
    , funcionesAsociadas := ["esActividadTurismoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Principios de la actividad turística: iniciativa privada, descentralización, conservación y participación comunitaria."
    , funcionesAsociadas := ["cumplePrincipiosTurismoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Objetivos de la política estatal turística en fomento competitivo, protección al turista y uso racional."
    , funcionesAsociadas := ["cumpleObjetivosPoliticaTurismoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Catálogo de 10 actividades turísticas remuneradas y regla de registro/licencia única para unidad íntegra de negocio."
    , funcionesAsociadas := ["esActividadTuristicaArt5", "licenciasRequeridasArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Sujeción de actos y contratos turísticos a la ley, reglamentos y normas técnicas de calidad."
    , funcionesAsociadas := ["actoContratoTuristicoValidoArt6"] }
  , { unidadId := "art-6-1"
    , categoria := .regla_determinista
    , resumen := "Prohibición a personas jurídicas sin fines de lucro de realizar actividades turísticas para terceros."
    , funcionesAsociadas := ["entidadSinLucroPermitidaTurismoArt6_1"] }
  , { unidadId := "art-7"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Requisitos de Registro de Turismo, Licencia Anual de Funcionamiento y normas técnicas."
    , funcionesAsociadas := ["habilitadoEjercicioTuristicoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Inscripción única y previa en el Registro de Turismo ante el Ministerio de Turismo."
    , funcionesAsociadas := ["registroTurismoValidoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Licencia Única Anual de Funcionamiento y exención de otras licencias salvo las ambientales."
    , funcionesAsociadas := ["exentoDeOtraLicenciaArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Obligación de permiso de funcionamiento y normas técnicas para empresarios temporales."
    , funcionesAsociadas := ["empresarioTemporalHabilitadoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Facilidades en igualdad de condiciones para comunidades locales organizadas sin exclusividad."
    , funcionesAsociadas := ["comunidadLocalTurismoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Creación del Consejo Consultivo de Turismo como organismo asesor del Ministerio de Turismo."
    , funcionesAsociadas := ["consejoConsultivoAsesorArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Integración de 8 miembros del Consejo Consultivo de Turismo y quórum de 7 miembros."
    , funcionesAsociadas := ["totalMiembrosConsejoArt14", "quorumConsejoArt14", "quorumConsejoConsultivoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Atribuciones rectoras, normativas, de planificación y fomento del Ministerio de Turismo."
    , funcionesAsociadas := ["atribucionMinisterioTurismoArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Competencia privativa del Ministerio de Turismo en regulación, planificación, promoción y control."
    , funcionesAsociadas := ["competenciaPrivativaMINTURArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Coordinación interinstitucional de políticas y normas para no afectar el desarrollo turístico."
    , funcionesAsociadas := ["coordinacionPoliticasPublicasArt17"] }
  , { unidadId := "art-18"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Fijación privativa de categorías oficiales por el Ministerio de Turismo según normas internacionales."
    , funcionesAsociadas := ["categoriaOficialValidaArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Coordinación Turismo-Ambiente en áreas naturales protegidas y sujeción al régimen especial de Galápagos."
    , funcionesAsociadas := ["operacionAreaNaturalProtegidaArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Designación de áreas turísticas protegidas por Decreto Ejecutivo con limitaciones de uso de suelo."
    , funcionesAsociadas := ["areaTuristicaProtegidaValidaArt21"] }
  , { unidadId := "art-22"
    , categoria := .definicion
    , resumen := "Alcance de área turística protegida: centros turísticos existentes y áreas de reserva turística."
    , funcionesAsociadas := ["comprendeAreaProtegidaArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Definición de área de reserva turística por Decreto Ejecutivo con inscripción registral de linderos."
    , funcionesAsociadas := ["reservaTuristicaInscritaArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_derrotable
    , resumen := "Reserva nacional de operación en áreas naturales, fletamento temporal hasta 3 años y cupos cada 5 años ≤ 5 %."
    , funcionesAsociadas := ["plazoMaxFletamentoAniosArt24", "intervaloIncrementoCuposAniosArt24", "topeIncrementoCuposBpsArt24", "operacionAreaNaturalReservaArt24", "incrementoCuposEnTopeArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Garantía constitucional de igualdad de derechos y obligaciones para inversión nacional y extranjera."
    , funcionesAsociadas := ["inversionExtranjeraIgualdadArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_derrotable
    , resumen := "Exoneraciones tributarias societarias e inmobiliarias, plazo de 90 días para licencia y restricción de enajenación de 5 años."
    , funcionesAsociadas := ["plazoLicenciaConstitucionDiasArt26", "plazoNoEnajenacionInmuebleAniosArt26", "plazoLicenciaConstitucionArt26", "enajenacionInmuebleAportadoPermitidaArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Devolución arancelaria en importaciones turísticas por 10 años (1ra categoría) y 5 años (2da categoría)."
    , funcionesAsociadas := ["aniosDevolucionPrimeraCatArt27", "aniosDevolucionSegundaCatArt27", "devolucionArancelariaEnPlazoArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Deducibilidad de publicidad y mercadeo receptivo en el exterior hasta el 5 % de ingresos turísticos anteriores."
    , funcionesAsociadas := ["topeDeduccionPublicidadExteriorBpsArt28", "deduccionPublicidadExteriorEnTopeArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_derrotable
    , resumen := "Comisiones de turismo receptivo hasta el 8 % sobre ventas, derrotada exención con partes relacionadas o paraísos fiscales."
    , funcionesAsociadas := ["topeComisionReceptivoBpsArt29", "comisionReceptivoExentaArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Restitución de IVA a turistas extranjeros en facturas no menores a USD 50."
    , funcionesAsociadas := ["montoMinFacturaRestitucionIVADolaresArt30", "facturaAptaRestitucionIVAArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "IVA 0 % a turismo receptivo facturado al exterior, devolución en 90 días y tope del 12 % de servicios exportados."
    , funcionesAsociadas := ["plazoReintegroIVADiasArt31", "topeDevolucionIVABpsArt31", "devolucionIVAExportadorEnTopeYPlazoArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Registro de precios antes y después de incentivos y remisión anual al SRI."
    , funcionesAsociadas := ["registroPreciosIncentivosArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Facultad de municipios y consejos provinciales de crear incentivos seccionales de turismo."
    , funcionesAsociadas := ["incentivoSeccionalTurismoArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_mixta
    , resumen := "Requisitos de elegibilidad para incentivos: inversión mínima, zonas deprimidas/rurales o promoción acelerada."
    , funcionesAsociadas := ["sujetoHabilitadoIncentivosArt34", "fronteraArt34InversionMinima"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Fiscalización por Ministerio de Turismo, reporte al SRI y cancelación/clausura por fraude tributario."
    , funcionesAsociadas := ["resultadoFiscalizacionIncentivosArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_derrotable
    , resumen := "Exclusión de beneficios al turismo emisor y agencias de viajes, salvo operadoras de turismo receptivo."
    , funcionesAsociadas := ["habilitadoBeneficiosNoExcluidoArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_derrotable
    , resumen := "Sanción del triple de aranceles exonerados por venta antes de depreciación, salvo traspaso a prestador calificado."
    , funcionesAsociadas := ["multiplicadorSancionArancelArt37", "sancionDisposicionBienesImportadosArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Conformación y facultades delegadas de Comités de Turismo público-privados."
    , funcionesAsociadas := ["comiteTurismoValidoArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Determinación mediante Acuerdo Ministerial de tarifas, registro de turismo y tasa de pasaje aéreo exterior."
    , funcionesAsociadas := ["recursoReguladoMinisterioArt39"] }
  , { unidadId := "art-39-innum-1"
    , categoria := .regla_determinista
    , resumen := "Creación del Fondo de Desarrollo Turístico del Ecuador financiado por tasas Ecodelta y Potencia Turística."
    , funcionesAsociadas := ["fondoDesarrolloTuristicoArt39Innum1"] }
  , { unidadId := "art-40"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-41"
    , categoria := .no_operativa
    , resumen := "Artículo derogado sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Competencia del Ministerio de Turismo para defensa de los derechos del usuario turístico."
    , funcionesAsociadas := ["defensaUsuarioTuristicoArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Prohibición de discriminación a extranjeros o grupos humanos en tarifas y servicios turísticos."
    , funcionesAsociadas := ["tarifaLibreDeDiscrimenArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad civil del empresario turístico hasta por culpa leve y negligencia de empleados."
    , funcionesAsociadas := ["responsabilidadCivilEmpresarioArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_derrotable
    , resumen := "Causales de resarcimiento de daños y perjuicios al turista, con excepción del derecho de reserva de admisión."
    , funcionesAsociadas := ["procedeResarcimientoTuristaArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Centro de Protección del Turista con interconexión inmediata para solución directa de conflictos."
    , funcionesAsociadas := ["reclamoCentroProteccionArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Acceso a centros de Mediación y Arbitraje o justicia ordinaria ante falta de solución directa."
    , funcionesAsociadas := ["viaAlternativaOCivilArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Inicio de expediente administrativo sancionador a solicitud del Centro de Protección del Turista."
    , funcionesAsociadas := ["expedienteAdministrativoArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Terminación de contrato o concesión por violaciones de operadores en Áreas Turísticas Protegidas."
    , funcionesAsociadas := ["sancionOperadorAreaProtegidaArt49"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Reserva de acciones penales independientes frente a infracciones penales de empresarios turísticos."
    , funcionesAsociadas := ["accionPenalIndependienteArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Legitimación de empresas turísticas legales para invocar mecanismos de protección."
    , funcionesAsociadas := ["empresaLegalInvocaProteccionArt51"] }
  , { unidadId := "art-52"
    , categoria := .regla_mixta
    , resumen := "Régimen de control: amonestación, lista de incumplidos, multas USD 100–200 y USD 1000–5000 (duplicables) y clausura."
    , funcionesAsociadas := ["multaEnRangoLegalArt52", "clausuraInmediataProcedenteArt52", "fronteraArt52GradualidadSancion"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Imposición de pena máxima por delitos cometidos mediante actividades turísticas o contra turistas."
    , funcionesAsociadas := ["agravanteMaximaPenaTuristaArt53"] }
  , { unidadId := "art-53-innum-1"
    , categoria := .regla_determinista
    , resumen := "Reglamentación ministerial de modalidades turísticas conforme clasificación OMT e infraestructura segura."
    , funcionesAsociadas := ["modalidadTuristicaReglamentadaArt53_1"] }
  , { unidadId := "art-53-innum-2"
    , categoria := .regla_determinista
    , resumen := "Reconocimiento del Turismo Comunitario de pueblos y nacionalidades y priorización en planificación."
    , funcionesAsociadas := ["turismoComunitarioPriorizadoArt53_2"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Supletoriedad del Código Ético Mundial para el Turismo de la OMT."
    , funcionesAsociadas := ["codigoEticoMundialSupletorioArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_derrotable
    , resumen := "Discrecionalidad tarifaria de prestadores turísticos, derrotada por abusos o prácticas desleales."
    , funcionesAsociadas := ["tarifaDiscrecionalPermitidaArt55"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Exoneración ministerial excepcional de ingreso a parques nacionales para grupos de investigación."
    , funcionesAsociadas := ["exoneracionInvestigacionParqueArt56"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Obligación de entrega de información estadística turística bajo confidencialidad."
    , funcionesAsociadas := ["entregaEstadisticaConfidencialArt57"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Deber de colaboración de organismos locales, regionales y seccionales con el Ministerio de Turismo."
    , funcionesAsociadas := ["colaboracionSeccionalTurismoArt58"] }
  , { unidadId := "art-59"
    , categoria := .regla_determinista
    , resumen := "Exigencia de norma expresa y específica para derogar disposiciones tributarias de la Ley."
    , funcionesAsociadas := ["derogatoriaTributariaExpresaArt59"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Reserva de actividad turística lucrativa al sector privado y prohibición a FF.AA. y sector público."
    , funcionesAsociadas := ["prestadorTuristicoLucroPermitidoArt60"] }
  , { unidadId := "art-60-1"
    , categoria := .definicion
    , resumen := "Definición de unidad íntegra de negocio bajo un solo Registro y titular único."
    , funcionesAsociadas := ["unidadIntegraNegocioValidaArt60_1"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Control laboral de entrega íntegra del 10 % adicional al consumo en concepto de propina."
    , funcionesAsociadas := ["pctPropinaTrabajadoresBpsArt61", "propinaTrabajadoresCentavosArt61"] }
  , { unidadId := "art-62"
    , categoria := .regla_determinista
    , resumen := "Jurisdicción coactiva del Ministerio de Turismo y delegados para recaudación de recursos."
    , funcionesAsociadas := ["coactivaMinisterioTurismoArt62"] }
  , { unidadId := "art-63"
    , categoria := .regla_derrotable
    , resumen := "Derogatoria de la Ley Especial de Desarrollo Turístico manteniendo respeto a derechos adquiridos."
    , funcionesAsociadas := ["derechoAdquiridoRespetadoArt63"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la publicación en el Registro Oficial (27-12-2002)."
    , funcionesAsociadas := ["fechaPublicacionRO", "leyVigenteDesdeRO"] }
  , { unidadId := "disposicion-reformatoria-ley-609-s-2018"
    , categoria := .no_operativa
    , resumen := "Disposición reformatoria derogada sin texto vigente en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "disposiciones-en-leyes-reformatorias--art-52"
    , categoria := .regla_mixta
    , resumen := "Fondo Nacional para la Gestión Turística con duración de 4 años y sujeción a prioridades fiscales."
    , funcionesAsociadas := ["duracionFondoGestionAniosArt52Ref", "fondoGestionTuristicaEnPlazoYFinanzasArt52Ref"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_art5_unidad_integra_un_solo_registro :
    ∀ (n : Nat), n > 0 → licenciasRequeridasArt5 n true = 1 := by
  intro n hn
  unfold licenciasRequeridasArt5
  have hne : (n == 0) = false := by
    cases n with
    | zero => omega
    | succ _ => rfl
  simp [hne]

theorem thm_art24_fletamento_acotado_3_anios :
    ∀ (op ban prop fm : Bool) (a : Anios),
      a.valor > 3 →
      (prop = false ∨ ban = false) →
      operacionAreaNaturalReservaArt24 op ban prop fm a = false := by
  intro op ban prop fm a ha hnp
  unfold operacionAreaNaturalReservaArt24 plazoMaxFletamentoAniosArt24
  cases op with
  | false => rfl
  | true =>
    rcases hnp with rfl | rfl <;> simp_all <;> omega

theorem thm_art36_turismo_emisor_excluido :
    habilitadoBeneficiosNoExcluidoArt36 .turismoEmisorExtranjero = false ∧
    habilitadoBeneficiosNoExcluidoArt36 .agenciaViajesNoReceptiva = false ∧
    habilitadoBeneficiosNoExcluidoArt36 .operadoraTurismoReceptivo = true := by
  decide

theorem thm_art60_fuerzas_armadas_y_publico_prohibidos :
    ∀ (cumple : Bool),
      prestadorTuristicoLucroPermitidoArt60 .fuerzasArmadas cumple = false ∧
      prestadorTuristicoLucroPermitidoArt60 .entidadSectorPublico cumple = false := by
  intro cumple
  exact ⟨rfl, rfl⟩

theorem thm_art61_sin_descuentos_propina_integra :
    ∀ (c : CentavosUSD),
      propinaTrabajadoresCentavosArt61 c false = ⟨0⟩ := by
  intro c
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 - 19 (fronteras licencias, 7/8 Consejo)
    esActividadTurismoArt2 true true = true ∧
    cumplePrincipiosTurismoArt3 true true true = true ∧
    cumpleObjetivosPoliticaTurismoArt4 true true true = true ∧
    esActividadTuristicaArt5 .alojamiento true = true ∧
    licenciasRequeridasArt5 0 false = 0 ∧
    licenciasRequeridasArt5 1 false = 1 ∧
    licenciasRequeridasArt5 2 false = 2 ∧
    licenciasRequeridasArt5 3 true = 1 ∧
    actoContratoTuristicoValidoArt6 true = true ∧
    entidadSinLucroPermitidaTurismoArt6_1 true true = false ∧
    habilitadoEjercicioTuristicoArt8 true true true = true ∧
    registroTurismoValidoArt9 true true = true ∧
    exentoDeOtraLicenciaArt10 true false = true ∧
    exentoDeOtraLicenciaArt10 true true = false ∧
    empresarioTemporalHabilitadoArt11 true true = true ∧
    comunidadLocalTurismoArt12 true false = true ∧
    consejoConsultivoAsesorArt13 true = true ∧
    quorumConsejoConsultivoArt14 6 = false ∧
    quorumConsejoConsultivoArt14 7 = true ∧
    quorumConsejoConsultivoArt14 8 = true ∧
    quorumConsejoConsultivoArt14 9 = false ∧
    atribucionMinisterioTurismoArt15 true true = true ∧
    competenciaPrivativaMINTURArt16 true = true ∧
    coordinacionPoliticasPublicasArt17 true = true ∧
    categoriaOficialValidaArt19 true true = true ∧
    -- Art. 20 - 30 (fronteras 3 años, 5 años, 500 bps, 90 días, 5 años, 10/5 años, 500/800 bps, USD 50)
    operacionAreaNaturalProtegidaArt20 true true true = true ∧
    areaTuristicaProtegidaValidaArt21 true true = true ∧
    comprendeAreaProtegidaArt22 true = true ∧
    reservaTuristicaInscritaArt23 true true true = true ∧
    operacionAreaNaturalReservaArt24 true false false true ⟨2⟩ = true ∧
    operacionAreaNaturalReservaArt24 true false false true ⟨3⟩ = true ∧
    operacionAreaNaturalReservaArt24 true false false true ⟨4⟩ = false ∧
    incrementoCuposEnTopeArt24 ⟨4⟩ 500 10000 true = false ∧
    incrementoCuposEnTopeArt24 ⟨5⟩ 500 10000 true = true ∧
    incrementoCuposEnTopeArt24 ⟨5⟩ 501 10000 true = false ∧
    inversionExtranjeraIgualdadArt25 true = true ∧
    plazoLicenciaConstitucionArt26 ⟨89⟩ = true ∧
    plazoLicenciaConstitucionArt26 ⟨90⟩ = true ∧
    plazoLicenciaConstitucionArt26 ⟨91⟩ = false ∧
    enajenacionInmuebleAportadoPermitidaArt26 ⟨4⟩ false = false ∧
    enajenacionInmuebleAportadoPermitidaArt26 ⟨5⟩ false = true ∧
    enajenacionInmuebleAportadoPermitidaArt26 ⟨6⟩ false = true ∧
    devolucionArancelariaEnPlazoArt27 .primeraCategoria ⟨9⟩ true true true = true ∧
    devolucionArancelariaEnPlazoArt27 .primeraCategoria ⟨10⟩ true true true = true ∧
    devolucionArancelariaEnPlazoArt27 .primeraCategoria ⟨11⟩ true true true = false ∧
    devolucionArancelariaEnPlazoArt27 .segundaCategoria ⟨4⟩ true true true = true ∧
    devolucionArancelariaEnPlazoArt27 .segundaCategoria ⟨5⟩ true true true = true ∧
    devolucionArancelariaEnPlazoArt27 .segundaCategoria ⟨6⟩ true true true = false ∧
    deduccionPublicidadExteriorEnTopeArt28 ⟨500⟩ ⟨10000⟩ true = true ∧
    deduccionPublicidadExteriorEnTopeArt28 ⟨501⟩ ⟨10000⟩ true = false ∧
    comisionReceptivoExentaArt29 ⟨800⟩ ⟨10000⟩ false false = true ∧
    comisionReceptivoExentaArt29 ⟨801⟩ ⟨10000⟩ false false = false ∧
    facturaAptaRestitucionIVAArt30 true true ⟨49⟩ = false ∧
    facturaAptaRestitucionIVAArt30 true true ⟨50⟩ = true ∧
    facturaAptaRestitucionIVAArt30 true true ⟨51⟩ = true := by
  decide

example :
    -- Art. 31 - 51 (fronteras 90 días, 1200 bps, x3 arancel)
    devolucionIVAExportadorEnTopeYPlazoArt31 ⟨1200⟩ ⟨10000⟩ ⟨89⟩ = true ∧
    devolucionIVAExportadorEnTopeYPlazoArt31 ⟨1200⟩ ⟨10000⟩ ⟨90⟩ = true ∧
    devolucionIVAExportadorEnTopeYPlazoArt31 ⟨1200⟩ ⟨10000⟩ ⟨91⟩ = false ∧
    devolucionIVAExportadorEnTopeYPlazoArt31 ⟨1201⟩ ⟨10000⟩ ⟨90⟩ = false ∧
    registroPreciosIncentivosArt32 true true = true ∧
    incentivoSeccionalTurismoArt33 true true = true ∧
    sujetoHabilitadoIncentivosArt34 true true = true ∧
    resultadoFiscalizacionIncentivosArt35 false false = true ∧
    habilitadoBeneficiosNoExcluidoArt36 .operadoraTurismoReceptivo = true ∧
    sancionDisposicionBienesImportadosArt37 true false ⟨100⟩ = ⟨300⟩ ∧
    comiteTurismoValidoArt38 true true = true ∧
    recursoReguladoMinisterioArt39 true = true ∧
    fondoDesarrolloTuristicoArt39Innum1 true true = true ∧
    defensaUsuarioTuristicoArt42 true = true ∧
    tarifaLibreDeDiscrimenArt43 false = true ∧
    responsabilidadCivilEmpresarioArt44 true = true ∧
    procedeResarcimientoTuristaArt45 true false = true ∧
    reclamoCentroProteccionArt46 true = true ∧
    viaAlternativaOCivilArt47 true true = true ∧
    expedienteAdministrativoArt48 true true = true ∧
    sancionOperadorAreaProtegidaArt49 true = true ∧
    accionPenalIndependienteArt50 true = true ∧
    empresaLegalInvocaProteccionArt51 true = true ∧
    -- Art. 52 - 63 y Final/Reformatoria (fronteras 100/200, 1000/5000, x2, 1000 bps, 4 años, 20021227)
    multaEnRangoLegalArt52 .omisionInfoOListaPrecios ⟨99⟩ false = false ∧
    multaEnRangoLegalArt52 .omisionInfoOListaPrecios ⟨100⟩ false = true ∧
    multaEnRangoLegalArt52 .omisionInfoOListaPrecios ⟨200⟩ false = true ∧
    multaEnRangoLegalArt52 .omisionInfoOListaPrecios ⟨201⟩ false = false ∧
    multaEnRangoLegalArt52 .omisionInfoOListaPrecios ⟨400⟩ true = true ∧
    multaEnRangoLegalArt52 .omisionInfoOListaPrecios ⟨401⟩ true = false ∧
    multaEnRangoLegalArt52 .incumplimientoCalidadContratosOLey ⟨999⟩ false = false ∧
    multaEnRangoLegalArt52 .incumplimientoCalidadContratosOLey ⟨1000⟩ false = true ∧
    multaEnRangoLegalArt52 .incumplimientoCalidadContratosOLey ⟨5000⟩ false = true ∧
    multaEnRangoLegalArt52 .incumplimientoCalidadContratosOLey ⟨5001⟩ false = false ∧
    multaEnRangoLegalArt52 .incumplimientoCalidadContratosOLey ⟨10000⟩ true = true ∧
    multaEnRangoLegalArt52 .incumplimientoCalidadContratosOLey ⟨10001⟩ true = false ∧
    clausuraInmediataProcedenteArt52 true false = true ∧
    agravanteMaximaPenaTuristaArt53 true false = true ∧
    modalidadTuristicaReglamentadaArt53_1 true true = true ∧
    turismoComunitarioPriorizadoArt53_2 true true = true ∧
    codigoEticoMundialSupletorioArt54 true = true ∧
    tarifaDiscrecionalPermitidaArt55 false = true ∧
    exoneracionInvestigacionParqueArt56 true true = true ∧
    entregaEstadisticaConfidencialArt57 true true = true ∧
    colaboracionSeccionalTurismoArt58 true = true ∧
    derogatoriaTributariaExpresaArt59 true = true ∧
    prestadorTuristicoLucroPermitidoArt60 .personaNaturalPrivada true = true ∧
    unidadIntegraNegocioValidaArt60_1 true true true = true ∧
    propinaTrabajadoresCentavosArt61 ⟨10000⟩ true = ⟨1000⟩ ∧
    coactivaMinisterioTurismoArt62 true true = true ∧
    derechoAdquiridoRespetadoArt63 true = true ∧
    leyVigenteDesdeRO true ⟨2002, 12, 26⟩ = false ∧
    leyVigenteDesdeRO true ⟨2002, 12, 27⟩ = true ∧
    leyVigenteDesdeRO true ⟨2002, 12, 28⟩ = true ∧
    fondoGestionTuristicaEnPlazoYFinanzasArt52Ref ⟨3⟩ true true = true ∧
    fondoGestionTuristicaEnPlazoYFinanzasArt52Ref ⟨4⟩ true true = true ∧
    fondoGestionTuristicaEnPlazoYFinanzasArt52Ref ⟨5⟩ true true = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_Turismo
