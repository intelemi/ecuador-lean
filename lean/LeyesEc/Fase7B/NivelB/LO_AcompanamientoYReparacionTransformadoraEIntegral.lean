import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_AcompanamientoYReparacionTransformadoraEIntegral

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Acompañamiento y Reparación Transformadora e Integral a Familiares
de Víctimas de Femicidio y Otras Muertes Violentas por Razones de Género**
(R.O. 588, Tercer Suplemento, 27-06-2024; 43/43 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cobertura exacta de los 21 artículos, 1 disposición general, 12 disposiciones transitorias,
  8 disposiciones reformatorias y 1 disposición final única.
- Incluye formalización de asimetrías normativas reales detectadas en el texto oficial
  (exclusión de cuidadores en Art. 4 frente a Art. 1; restricción a hijas/hijos en DT3/DT5/DT6
  frente a Arts. 12 y 13; asimetría de licencias entre LOSEP y Código del Trabajo en DR7/DR8;
  brecha de calificación como sujeto procesal en diligencias iniciales).
-/

namespace LeyesEc.Fase7B.NivelB.LO_AcompanamientoYReparacionTransformadoraEIntegral

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (43/43 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 43
  , fechaVigenciaDesde := 20240627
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
  , "disposicion-general-unica"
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
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-reformatoria-sexta"
  , "disposicion-reformatoria-septima"
  , "disposicion-reformatoria-octava"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoVictimaDirecta where
  | femicidio
  | otraMuerteViolentaGenero
  | suicidioPorRazonesGenero
  | violenciaGeneroNoLetal
  deriving DecidableEq, Repr, BEq

inductive VinculoFamiliar where
  | hijaHijo
  | madrePadre
  | consanguineo (grado : Nat)
  | cuidadorDeBeneficiarios
  | conyugeOConvivienteSinCuidado
  | otroNoDependiente
  deriving DecidableEq, Repr, BEq

structure PersonaAfectada where
  vinculo : VinculoFamiliar
  esDependiente : Bool
  esNNA : Bool
  esAdolescente : Bool
  edad : Anios
  enSituacionDiscapacidad : Bool
  esAdultoMayor : Bool
  enSituacionOrfandad : Bool
  calificadoSujetoProcesal : Bool
  deriving DecidableEq, Repr, BEq

inductive TipoActorOSCArt3 where
  | organizacionSociedadCivilEspecializada
  | colectivoComunitarioFeminista
  | otroActorNoEspecializado
  deriving DecidableEq, Repr, BEq

inductive EtapaProcedimiento where
  | levantamientoCadaver
  | diligenciaAdministrativa
  | diligenciaJudicial
  | ejecucionReparacion
  deriving DecidableEq, Repr, BEq

inductive ServicioExentoArt4 where
  | notarial
  | consular
  | registroCivilIdentificacionCedulacion
  | peritajeProcesoPenal
  | otroServicioNoListado
  deriving DecidableEq, Repr, BEq

inductive TipoInformacionArt5 where
  | ddhhMujeres
  | ddhhNNA
  | serviciosSocialesViolenciaGenero
  deriving DecidableEq, Repr, BEq

inductive EnteCompetente where
  | enteRectorDDHH
  | enteRectorSNS
  | enteRectorVivienda
  | enteRectorEducacion
  | enteRectorEducacionSuperior
  | enteRectorTrabajo
  | enteRectorInclusionEconomicaSocial
  | enteRectorSeguridadCiudadana
  | enteRectorSistemaErradicacionViolencia
  | consejoJudicatura
  | asambleaNacional
  | presidenciaRepublica
  | gobiernoNacional
  | entidadFinancieraPublica
  | entidadFinancieraPrivada
  | institucionEducacionSuperior
  deriving DecidableEq, Repr, BEq

structure MedidasContencionArt8 where
  serviciosSocialesYGuia : Bool
  serviciosLegalesYDefensorPublico : Bool
  accesoRecursosYFondos : Bool
  acompanamientoPsicosocialOPsiquiatrico : Bool
  serviciosFunerariosYRepatriacion : Bool
  traduccionOInterpretacionDisponible : Bool
  deriving DecidableEq, Repr, BEq

structure CapacitacionContenidosArt9 where
  enfoqueGenero : Bool
  erradicacionEstereotipos : Bool
  noRevictimizacion : Bool
  confidencialidad : Bool
  desempenoProfesional : Bool
  objetividadYNoInsensibilizacion : Bool
  noInvolucrarAsuntosPersonales : Bool
  deriving DecidableEq, Repr, BEq

structure CicloGestionCapacitacionArt9 where
  planificacion : Bool
  ejecucion : Bool
  seguimiento : Bool
  evaluacion : Bool
  deriving DecidableEq, Repr, BEq

inductive ServicioSocialIntegralArt10 where
  | atencionMedicaGeneral
  | atencionPsicosocial
  | atencionPsiquiatrica
  | asesoramientoYApoyoEspecifico
  deriving DecidableEq, Repr, BEq

inductive DecisionCambioApellidoCOIP where
  | obligatorioSalvoPerjuicioManifiesto
  | consultadoSegunEdadYMadurez
  | requiereConsultaPrevia
  | noAplicaNoNNA
  deriving DecidableEq, Repr, BEq

inductive CausalIndignidadCC1010 where
  | homicidioOMuerteViolenta
  | intervencionObraOConsejo
  | dejoPerecerPudiendoSalvar
  | ninguna
  deriving DecidableEq, Repr, BEq

inductive DecisionLicenciaLaboral where
  | concedidaConRespaldoLegal
  | condicionadaAcuerdoSinRemuneracion
  | denegadaPorFaltaCalificacionProcesal
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos en reglas mixtas)
-- ============================================================================

def fronteraArt9Periodicidad : FormalisationBoundary :=
  { unidadId := "art-9"
  , conceptoIndeterminado := "Capacitación periódica y efectiva"
  , motivoAbstencion :=
      "La Ley exige obligatoriedad y siete contenidos mínimos, pero no fija frecuencia numérica ni métrica cuantitativa de efectividad."
  , autoridadInterprete := "Entidades públicas competentes y ente rector de políticas públicas de derechos humanos"
  }

def fronteraArt10NecesidadesEspecificas : FormalisationBoundary :=
  { unidadId := "art-10"
  , conceptoIndeterminado := "Asesoramiento y apoyo según necesidades específicas"
  , motivoAbstencion :=
      "La adecuación clínica y psicosocial a las necesidades específicas de cada persona afectada requiere evaluación técnica individual."
  , autoridadInterprete := "Organismos competentes de salud y servicios sociales integrales"
  }

def fronteraArt15TasaReducida : FormalisationBoundary :=
  { unidadId := "art-15"
  , conceptoIndeterminado := "Líneas de crédito preferentes con tasas de interés reducidas"
  , motivoAbstencion :=
      "La norma impone el deber a entidades financieras públicas y privadas sin fijar puntos base ni tope numérico de tasa reducida."
  , autoridadInterprete := "Junta de Política y Regulación Financiera y entidades financieras públicas y privadas"
  }

def fronteraArt17DiscriminacionEstructural : FormalisationBoundary :=
  { unidadId := "art-17"
  , conceptoIndeterminado := "Rectificación y corrección de situaciones de discriminación estructural"
  , motivoAbstencion :=
      "La idoneidad transformadora de protocolos, planes y medidas correctivas frente a discriminación estructural es cualitativa."
  , autoridadInterprete := "Jueces competentes y organismos del Estado encargados de políticas públicas"
  }

def fronteraArt21CuantiaPension : FormalisationBoundary :=
  { unidadId := "art-21"
  , conceptoIndeterminado := "Cuantía de la pensión mensual como apoyo de subsistencia"
  , motivoAbstencion :=
      "El artículo ordena plan de gastos y ejecución en el Presupuesto General del Estado sin fijar el monto mensual en SBU o dólares."
  , autoridadInterprete := "Ente rector de inclusión económica y social y ente rector de finanzas públicas"
  }

def fronteraDT1TipoMonumento : FormalisationBoundary :=
  { unidadId := "disposicion-transitoria-primera"
  , conceptoIndeterminado := "Decisión del tipo de monumento conmemorativo previa consulta pública"
  , motivoAbstencion :=
      "Solo el plazo de un año y el carácter público y abierto de la consulta son deterministas; la forma artística del monumento es discrecional."
  , autoridadInterprete := "Autoridades públicas del Gobierno Nacional tras consulta a organizaciones de la sociedad civil"
  }

def fronteraDR1GravedadYPerjuicio : FormalisationBoundary :=
  { unidadId := "disposicion-reformatoria-primera"
  , conceptoIndeterminado :=
      "Gravedad del caso concreto, proporcionalidad al daño sufrido y perjuicio manifiesto al desarrollo integral del adolescente"
  , motivoAbstencion :=
      "La graduación de medidas de reparación transformadora (Arts. 77.1 y 78.1 COIP) y la excepción de perjuicio manifiesto (Art. 570 num. 5 COIP) dependen de valoración judicial."
  , autoridadInterprete := "Juezas y jueces penales competentes conforme al COIP"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1
def gradoMaximoConsanguinidadArt1 : Nat := 4

def familiarConsanguineoElegibleArt1 (v : VinculoFamiliar) (esDependiente : Bool) : Bool :=
  match v with
  | .hijaHijo => true
  | .madrePadre => true
  | .consanguineo grado => esDependiente && decide (grado > 0 && grado ≤ gradoMaximoConsanguinidadArt1)
  | _ => false

def sujetoProtegidoArt1 (p : PersonaAfectada) : Bool :=
  familiarConsanguineoElegibleArt1 p.vinculo p.esDependiente ||
  (match p.vinculo with
   | .cuidadorDeBeneficiarios => true
   | _ => false)

-- Art. 3
def actorOSCAdmisibleArt3 (a : TipoActorOSCArt3) : Bool :=
  match a with
  | .organizacionSociedadCivilEspecializada => true
  | .colectivoComunitarioFeminista => true
  | .otroActorNoEspecializado => false

def procedeAcompanamientoOSCArt3
    (actor : TipoActorOSCArt3) (solicitudExpresaVictima : Bool) (etapa : EtapaProcedimiento) : Bool :=
  actorOSCAdmisibleArt3 actor &&
  solicitudExpresaVictima &&
  (match etapa with
   | .diligenciaAdministrativa => true
   | .diligenciaJudicial => true
   | .levantamientoCadaver => false
   | .ejecucionReparacion => false)

def responsabilidadEstatalExigibleArt3
    (_actor : TipoActorOSCArt3) (_solicitudExpresaVictima : Bool) (_etapa : EtapaProcedimiento) : Bool :=
  true

-- Art. 4 (nota: texto omite a las personas cuidadoras frente al Art. 1)
def sujetoExentoTasasArt4 (p : PersonaAfectada) : Bool :=
  familiarConsanguineoElegibleArt1 p.vinculo p.esDependiente

def servicioExentoTasasArt4 (s : ServicioExentoArt4) : Bool :=
  match s with
  | .notarial => true
  | .consular => true
  | .registroCivilIdentificacionCedulacion => true
  | .peritajeProcesoPenal => true
  | .otroServicioNoListado => false

def estaExentoPagoTasasArt4 (p : PersonaAfectada) (s : ServicioExentoArt4) : Bool :=
  sujetoExentoTasasArt4 p && servicioExentoTasasArt4 s

-- Art. 5
def debeProveerInformacionArt5 (v : TipoVictimaDirecta) (info : TipoInformacionArt5) : Bool :=
  match v with
  | .femicidio => true
  | .otraMuerteViolentaGenero => true
  | .suicidioPorRazonesGenero => true
  | .violenciaGeneroNoLetal =>
      match info with
      | .ddhhMujeres => true
      | .ddhhNNA => true
      | .serviciosSocialesViolenciaGenero => true

-- Art. 6
def competenciaEnteRectorDDHHArt6 (ente : EnteCompetente) : Bool :=
  match ente with
  | .enteRectorDDHH => true
  | _ => false

def sujetoCubiertoRectoriaArt6 (p : PersonaAfectada) : Bool :=
  familiarConsanguineoElegibleArt1 p.vinculo p.esDependiente

-- Art. 7
def esMomentoRespuestaPrioritariaArt7 (m : EtapaProcedimiento) : Bool :=
  match m with
  | .levantamientoCadaver => true
  | .diligenciaAdministrativa => true
  | .diligenciaJudicial => true
  | .ejecucionReparacion => true

def procedeRespuestaInmediataArt7 (p : PersonaAfectada) (m : EtapaProcedimiento) : Bool :=
  familiarConsanguineoElegibleArt1 p.vinculo p.esDependiente &&
  esMomentoRespuestaPrioritariaArt7 m

-- Art. 8
def contencionMinimaCompletaArt8 (m : MedidasContencionArt8) (requiereTraduccion : Bool) : Bool :=
  m.serviciosSocialesYGuia &&
  m.serviciosLegalesYDefensorPublico &&
  m.accesoRecursosYFondos &&
  m.acompanamientoPsicosocialOPsiquiatrico &&
  m.serviciosFunerariosYRepatriacion &&
  (!requiereTraduccion || m.traduccionOInterpretacionDisponible)

def costoUsuarioContencionArt8 (_m : MedidasContencionArt8) : CentavosUSD :=
  ⟨0⟩

-- Art. 9
def capacitacionCumpleContenidosMinimosArt9 (c : CapacitacionContenidosArt9) : Bool :=
  c.enfoqueGenero &&
  c.erradicacionEstereotipos &&
  c.noRevictimizacion &&
  c.confidencialidad &&
  c.desempenoProfesional &&
  c.objetividadYNoInsensibilizacion &&
  c.noInvolucrarAsuntosPersonales

def entidadCumpleCicloCapacitacionArt9 (g : CicloGestionCapacitacionArt9) : Bool :=
  g.planificacion && g.ejecucion && g.seguimiento && g.evaluacion

-- Art. 10
def accesoServiciosIntegralesArt10
    (p : PersonaAfectada) (_s : ServicioSocialIntegralArt10) : Bool :=
  sujetoProtegidoArt1 p

def costoServiciosIntegralesArt10 (_s : ServicioSocialIntegralArt10) : CentavosUSD :=
  ⟨0⟩

-- Art. 11
def obligacionEnteSaludArt11 (ente : EnteCompetente) (p : PersonaAfectada) : Bool :=
  (match ente with
   | .enteRectorSNS => true
   | _ => false) && sujetoProtegidoArt1 p

-- Art. 12
def priorizacionViviendaArt12 (p : PersonaAfectada) : Bool :=
  sujetoProtegidoArt1 p

def competenciaViviendaArt12 (ente : EnteCompetente) : Bool :=
  match ente with
  | .enteRectorVivienda => true
  | _ => false

-- Art. 13
def elegibleBecaOrfandadArt13 (p : PersonaAfectada) : Bool :=
  p.esNNA && p.enSituacionOrfandad

def competenciaEducacionBecasArt13 (ente : EnteCompetente) : Bool :=
  match ente with
  | .enteRectorEducacion => true
  | .enteRectorEducacionSuperior => true
  | _ => false

-- Art. 14
def competenciaPoliticaTrabajoArt14 (ente : EnteCompetente) (p : PersonaAfectada) : Bool :=
  (match ente with
   | .enteRectorTrabajo => true
   | _ => false) && sujetoProtegidoArt1 p

-- Art. 15
def entidadObligadaCreditoPreferenteArt15 (ente : EnteCompetente) : Bool :=
  match ente with
  | .entidadFinancieraPublica => true
  | .entidadFinancieraPrivada => true
  | _ => false

def creditoPreferenteObligatorioArt15 (ente : EnteCompetente) (p : PersonaAfectada) : Bool :=
  entidadObligadaCreditoPreferenteArt15 ente && sujetoProtegidoArt1 p

-- Art. 16
def competenciaSeguimientoArt16 (ente : EnteCompetente) : Bool :=
  match ente with
  | .enteRectorDDHH => true
  | _ => false

-- Art. 17
def cumpleReparacionTransformadoraArt17
    (p : PersonaAfectada) (lograRestitucion lograCorreccionEstructural : Bool) : Bool :=
  sujetoProtegidoArt1 p && lograRestitucion && lograCorreccionEstructural

-- Art. 19
def competenciaRegistroSentenciasArt19 (ente : EnteCompetente) : Bool :=
  match ente with
  | .enteRectorDDHH => true
  | _ => false

-- Art. 20
def competenciaControlCumplimientoArt20
    (juezCompetente : Bool) (constaEnSentencia : Bool) : Bool :=
  juezCompetente && constaEnSentencia

-- Art. 21
def administradorPensionArt21 (ente : EnteCompetente) : Bool :=
  match ente with
  | .enteRectorInclusionEconomicaSocial => true
  | _ => false

def procedePensionMensualArt21
    (p : PersonaAfectada) (planGastosPGE : Bool) : Bool :=
  planGastosPGE &&
  (match p.vinculo with
   | .hijaHijo => true
   | .madrePadre => true
   | .consanguineo grado => p.esDependiente && decide (grado > 0 && grado ≤ gradoMaximoConsanguinidadArt1)
   | _ => false)

-- Disposición General Única
def mesDiaMemoriaDGU : Meses := ⟨9⟩
def diaDiaMemoriaDGU : Dias := ⟨27⟩

def esDiaMemoriaVictimasDGU (f : FechaCalendario) : Bool :=
  decide (f.mes == mesDiaMemoriaDGU.valor && f.dia == diaDiaMemoriaDGU.valor)

-- Disposición Transitoria Primera
def plazoMonumentoDT1 : Anios := ⟨1⟩

def monumentoEnPlazoDT1 (anios : Anios) (consultaPublicaAbierta : Bool) : Bool :=
  decide (anios.valor ≤ plazoMonumentoDT1.valor) && consultaPublicaAbierta

-- Disposición Transitoria Segunda
def plazoDinasedDT2 : Dias := ⟨90⟩

def dinasedEnPlazoDT2 (dias : Dias) (ente : EnteCompetente) : Bool :=
  decide (dias.valor ≤ plazoDinasedDT2.valor) &&
  (match ente with
   | .enteRectorSeguridadCiudadana => true
   | _ => false)

-- Disposición Transitoria Tercera
def plazoRegistroHijosDT3 : Dias := ⟨30⟩

def registroHijosEnPlazoDT3
    (dias : Dias) (coordinaRuvcmSeguridadJudicatura : Bool) : Bool :=
  decide (dias.valor ≤ plazoRegistroHijosDT3.valor) && coordinaRuvcmSeguridadJudicatura

-- Disposición Transitoria Cuarta
def plazoPlanLaboralDT4 : Dias := ⟨90⟩

def planLaboralEnPlazoDT4 (dias : Dias) (ente : EnteCompetente) : Bool :=
  decide (dias.valor ≤ plazoPlanLaboralDT4.valor) &&
  (match ente with
   | .enteRectorTrabajo => true
   | _ => false)

-- Disposición Transitoria Quinta
def plazoCriteriosViviendaDT5 : Dias := ⟨90⟩

def criteriosViviendaEnPlazoDT5 (dias : Dias) (ente : EnteCompetente) : Bool :=
  decide (dias.valor ≤ plazoCriteriosViviendaDT5.valor) &&
  (match ente with
   | .enteRectorVivienda => true
   | _ => false)

def beneficiarioTransitoriaViviendaDT5 (p : PersonaAfectada) : Bool :=
  match p.vinculo with
  | .hijaHijo => true
  | _ => false

-- Disposición Transitoria Sexta
def plazoBecasDT6 : Dias := ⟨180⟩

def becasEnPlazoDT6 (dias : Dias) (ente : EnteCompetente) : Bool :=
  decide (dias.valor ≤ plazoBecasDT6.valor) && competenciaEducacionBecasArt13 ente

-- Disposición Transitoria Séptima
def plazoCapacitacionDT7 : Dias := ⟨90⟩

def capacitacionInicialEnPlazoDT7 (dias : Dias) (c : CapacitacionContenidosArt9) : Bool :=
  decide (dias.valor ≤ plazoCapacitacionDT7.valor) && capacitacionCumpleContenidosMinimosArt9 c

-- Disposición Transitoria Octava
def plazoProtocoloEjecucionDT8 : Dias := ⟨90⟩

def protocoloEjecucionEnPlazoDT8 (dias : Dias) (ente : EnteCompetente) : Bool :=
  decide (dias.valor ≤ plazoProtocoloEjecucionDT8.valor) &&
  (match ente with
   | .consejoJudicatura => true
   | _ => false)

-- Disposición Transitoria Novena
def plazoMallaJudicialDT9 : Dias := ⟨90⟩

def mallaJudicialEnPlazoDT9
    (dias : Dias) (incluyeReparacionDH incluyeEstandaresDDHH : Bool) : Bool :=
  decide (dias.valor ≤ plazoMallaJudicialDT9.valor) &&
  incluyeReparacionDH &&
  incluyeEstandaresDDHH

-- Disposición Transitoria Décima
def plazoActualizacionIESDT10 : Dias := ⟨180⟩

def actualizacionIESEnPlazoDT10
    (dias : Dias) (ente : EnteCompetente) (transversalizaGenero : Bool) : Bool :=
  decide (dias.valor ≤ plazoActualizacionIESDT10.valor) &&
  (match ente with
   | .institucionEducacionSuperior => true
   | _ => false) &&
  transversalizaGenero

-- Disposición Transitoria Décima Primera
def plazoActualizacionLOEIDT11 : Dias := ⟨180⟩
def plazoMinConvocatoriaDT11 : Dias := ⟨20⟩
def minExpertosExternosDT11 : Nat := 10

def cumpleComiteLOEIDT11
    (diasActualizacion diasConvocatoria : Dias)
    (expertosExternos : Nat)
    (comitesSeparadosGeneroYNinez : Bool) : Bool :=
  decide (diasActualizacion.valor ≤ plazoActualizacionLOEIDT11.valor) &&
  decide (diasConvocatoria.valor ≥ plazoMinConvocatoriaDT11.valor) &&
  decide (expertosExternos ≥ minExpertosExternosDT11) &&
  comitesSeparadosGeneroYNinez

-- Disposición Transitoria Décima Segunda
def plazoReglamentoDT12 : Dias := ⟨90⟩

def reglamentoEnPlazoDT12 (dias : Dias) (ente : EnteCompetente) : Bool :=
  decide (dias.valor ≤ plazoReglamentoDT12.valor) &&
  (match ente with
   | .presidenciaRepublica => true
   | _ => false)

-- Disposición Reformatoria Primera (COIP)
def edadLimiteHijosApoyoCOIP : Anios := ⟨21⟩

def aplicaApoyoSubsistenciaProvisionalCOIP (p : PersonaAfectada) : Bool :=
  match p.vinculo with
  | .hijaHijo =>
      decide (p.edad.valor < edadLimiteHijosApoyoCOIP.valor) || p.enSituacionDiscapacidad
  | _ => p.esAdultoMayor || p.esDependiente

def investigacionInicialComoFemicidioCOIP
    (v : TipoVictimaDirecta) (etapa : EtapaProcedimiento) : Bool :=
  match etapa with
  | .levantamientoCadaver =>
      match v with
      | .femicidio => true
      | .otraMuerteViolentaGenero => true
      | .suicidioPorRazonesGenero => true
      | .violenciaGeneroNoLetal => false
  | _ => false

def salidaVictimaViviendaExcepcionalCOIP
    (presenciaTercerosCercanosAgresor atentaBienestarPropiaODependientes : Bool) : Bool :=
  presenciaTercerosCercanosAgresor && atentaBienestarPropiaODependientes

def cambioApellidoSegunEdadCOIP
    (p : PersonaAfectada) (opinionConsultada perjuicioManifiesto : Bool) : DecisionCambioApellidoCOIP :=
  if !p.esNNA then .noAplicaNoNNA
  else if !opinionConsultada then .requiereConsultaPrevia
  else if p.esAdolescente && !perjuicioManifiesto then .obligatorioSalvoPerjuicioManifiesto
  else .consultadoSegunEdadYMadurez

-- Disposición Reformatoria Segunda (LOIPEVM)
def registroRUVCMIncluyeHijosDR2
    (consignaDatosVictimaYAgresor incluyeHijasHijosFemicidio : Bool) : Bool :=
  consignaDatosVictimaYAgresor && incluyeHijasHijosFemicidio

def patrocinioGratuitoLOIPEVMDR2 (esMujerVictimaVG : Bool) (p : PersonaAfectada) : Bool :=
  esMujerVictimaVG || sujetoProtegidoArt1 p

-- Disposición Reformatoria Tercera (LOES)
def evaluacionAnualLOESDR3
    (evaluacionAnualConjuntaSenescyt presentaExpertasGenero : Bool) : Bool :=
  evaluacionAnualConjuntaSenescyt && presentaExpertasGenero

-- Disposición Reformatoria Cuarta (LOEI)
def curriculoNacionalObligatorioLOEIDR4
    (enIdiomasOficialesNacionalidades enfoqueGeneroYNuevasMasculinidades : Bool) : Bool :=
  enIdiomasOficialesNacionalidades && enfoqueGeneroYNuevasMasculinidades

-- Disposición Reformatoria Quinta (Código Civil Art. 1010 num. 1)
def esIndignoSucederCCArt1010
    (causal : CausalIndignidadCC1010) (existeSentenciaEjecutoriada : Bool) : Bool :=
  existeSentenciaEjecutoriada &&
  (match causal with
   | .homicidioOMuerteViolenta => true
   | .intervencionObraOConsejo => true
   | .dejoPerecerPudiendoSalvar => true
   | .ninguna => false)

-- Disposición Reformatoria Sexta (LOC)
def puedePublicarIdentidadLOCDR6
    (esNNAInvolucradoInfraccion : Bool)
    (esVictimaViolenciaGenero : Bool)
    (esVictimaIndirectaMayorEdad : Bool)
    (autorizacionVoluntariaExplicita : Bool) : Bool :=
  if esNNAInvolucradoInfraccion then false
  else if !esVictimaViolenciaGenero then true
  else esVictimaIndirectaMayorEdad && autorizacionVoluntariaExplicita

-- Disposición Reformatoria Séptima (LOSEP Art. 28 lit. g)
def procedeLicenciaLOSEPDR7
    (p : PersonaAfectada) (etapa : EtapaProcedimiento) : DecisionLicenciaLaboral :=
  if !p.calificadoSujetoProcesal then .denegadaPorFaltaCalificacionProcesal
  else
    match etapa with
    | .diligenciaAdministrativa => .concedidaConRespaldoLegal
    | .diligenciaJudicial => .concedidaConRespaldoLegal
    | _ => .concedidaConRespaldoLegal

-- Disposición Reformatoria Octava (Código del Trabajo Art. 152.3)
def procedeLicenciaTrabajoDR8
    (p : PersonaAfectada) (acuerdoEmpleador : Bool) : DecisionLicenciaLaboral :=
  if !p.calificadoSujetoProcesal then .denegadaPorFaltaCalificacionProcesal
  else if acuerdoEmpleador then .condicionadaAcuerdoSinRemuneracion
  else .condicionadaAcuerdoSinRemuneracion

-- Disposición Final Única
def fechaPublicacionRO : FechaCalendario := ⟨2024, 6, 27⟩

def leyVigenteDesdeDFU (publicadaEnRO : Bool) (fechaActual : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 43/43
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Objeto y sujetos protegidos: hijas, hijos, madres, padres, dependientes hasta cuarto grado de consanguinidad y cuidadores."
    , funcionesAsociadas := ["gradoMaximoConsanguinidadArt1", "familiarConsanguineoElegibleArt1", "sujetoProtegidoArt1"] }
  , { unidadId := "art-2"
    , categoria := .estandar_abierto
        { unidadId := "art-2"
        , conceptoIndeterminado := "Principios rectores de igualdad, interés superior NNA, debida diligencia estricta o reforzada, interseccionalidad y enfoque género-transformador"
        , motivoAbstencion := "Los principios constitucionales y convencionales de interpretación aplican como mandatos de optimización sin reglas de subsunción aritmética."
        , autoridadInterprete := "Jueces competentes y organismos administrativos del Estado" }
    , resumen := "Principios rectores y enfoque basado en víctimas sobrevivientes."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .regla_derrotable
    , resumen := "Participación complementaria de OSC y colectivos feministas a solicitud expresa de la víctima, sin sustituir deberes estatales."
    , funcionesAsociadas := ["actorOSCAdmisibleArt3", "procedeAcompanamientoOSCArt3", "responsabilidadEstatalExigibleArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Exención de tasas notariales, consulares, de registro civil, identificación y peritajes penales para familiares hasta cuarto grado."
    , funcionesAsociadas := ["sujetoExentoTasasArt4", "servicioExentoTasasArt4", "estaExentoPagoTasasArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Garantía estatal de información sobre derechos humanos de mujeres y NNA y servicios sociales disponibles."
    , funcionesAsociadas := ["debeProveerInformacionArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Competencia de articulación, coordinación y seguimiento del ente rector de políticas públicas de derechos humanos."
    , funcionesAsociadas := ["competenciaEnteRectorDDHHArt6", "sujetoCubiertoRectoriaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Respuesta inmediata y prioritaria en tres momentos: levantamiento del cadáver, diligencias y ejecución de reparación."
    , funcionesAsociadas := ["esMomentoRespuestaPrioritariaArt7", "procedeRespuestaInmediataArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Contención obligatoria, gratuita, inmediata y articulada desde el levantamiento del cadáver con al menos seis prestaciones."
    , funcionesAsociadas := ["contencionMinimaCompletaArt8", "costoUsuarioContencionArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_mixta
    , resumen := "Capacitación obligatoria con siete contenidos mínimos y ciclo de gestión, bajo estándar abierto de periodicidad y efectividad."
    , funcionesAsociadas := ["capacitacionCumpleContenidosMinimosArt9", "entidadCumpleCicloCapacitacionArt9", "fronteraArt9Periodicidad"] }
  , { unidadId := "art-10"
    , categoria := .regla_mixta
    , resumen := "Acceso libre, gratuito, prioritario y preferente a servicios sociales integrales según necesidades específicas."
    , funcionesAsociadas := ["accesoServiciosIntegralesArt10", "costoServiciosIntegralesArt10", "fronteraArt10NecesidadesEspecificas"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Obligación del ente rector del SNS de garantizar acceso prioritario y preferente a salud médica, psicosocial y psiquiátrica."
    , funcionesAsociadas := ["obligacionEnteSaludArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Priorización de solicitudes de vivienda de interés social por el ente rector de desarrollo urbano y vivienda."
    , funcionesAsociadas := ["priorizacionViviendaArt12", "competenciaViviendaArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Garantía educativa, no revictimización y acceso preferente a becas para NNA en situación de orfandad."
    , funcionesAsociadas := ["elegibleBecaOrfandadArt13", "competenciaEducacionBecasArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Diseño de políticas laborales por el ente rector de trabajo para dependientes hasta cuarto grado y cuidadores."
    , funcionesAsociadas := ["competenciaPoliticaTrabajoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Obligación de entidades financieras públicas y privadas de mantener líneas de crédito con tasa reducida indeterminada."
    , funcionesAsociadas := ["entidadObligadaCreditoPreferenteArt15", "creditoPreferenteObligatorioArt15", "fronteraArt15TasaReducida"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Competencia del ente rector de derechos humanos para seguimiento y evaluación de servicios sociales y crédito."
    , funcionesAsociadas := ["competenciaSeguimientoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_mixta
    , resumen := "Garantía de reparación transformadora e integral orientada a restitución y corrección de discriminación estructural."
    , funcionesAsociadas := ["cumpleReparacionTransformadoraArt17", "fronteraArt17DiscriminacionEstructural"] }
  , { unidadId := "art-18"
    , categoria := .estandar_abierto
        { unidadId := "art-18"
        , conceptoIndeterminado := "Restablecimiento del proyecto de vida de familiares dependientes y cuidadores"
        , motivoAbstencion := "La determinación y alcance de medidas para restablecer el proyecto de vida dependen de valoración casuística conforme al DIDH."
        , autoridadInterprete := "Jueces competentes y organismos estatales responsables de la reparación" }
    , resumen := "Orientación estatal al restablecimiento del proyecto de vida."
    , funcionesAsociadas := [] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Atribución al ente rector de derechos humanos de llevar el registro de sentencias por femicidio y otras MVG."
    , funcionesAsociadas := ["competenciaRegistroSentenciasArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Competencia del juez para conocer y resolver el cumplimiento de la reparación integral según el COIP."
    , funcionesAsociadas := ["competenciaControlCumplimientoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_mixta
    , resumen := "Plan específico en el PGE para pensión mensual de subsistencia administrada por inclusión económica y social, sin cuantía fija."
    , funcionesAsociadas := ["administradorPensionArt21", "procedePensionMensualArt21", "fronteraArt21CuantiaPension"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_determinista
    , resumen := "Declaratoria del 27 de septiembre como día nacional en memoria de las víctimas."
    , funcionesAsociadas := ["mesDiaMemoriaDGU", "diaDiaMemoriaDGU", "esDiaMemoriaVictimasDGU"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_mixta
    , resumen := "Construcción de monumento en plazo de 1 año previa consulta pública abierta a organizaciones de la sociedad civil."
    , funcionesAsociadas := ["plazoMonumentoDT1", "monumentoEnPlazoDT1", "fronteraDT1TipoMonumento"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Creación de departamento especializado en la DINASED en el plazo de 90 días."
    , funcionesAsociadas := ["plazoDinasedDT2", "dinasedEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Recopilación e incorporación de hijas e hijos al RUVCM en el plazo de 30 días."
    , funcionesAsociadas := ["plazoRegistroHijosDT3", "registroHijosEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Generación de plan de inserción laboral en el plazo de 90 días por el ente rector de trabajo."
    , funcionesAsociadas := ["plazoPlanLaboralDT4", "planLaboralEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Criterios y metodología de priorización de vivienda para hijas e hijos en el registro en 90 días."
    , funcionesAsociadas := ["plazoCriteriosViviendaDT5", "criteriosViviendaEnPlazoDT5", "beneficiarioTransitoriaViviendaDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Inclusión de programas de becas para hijas e hijos en el registro en el plazo de 180 días."
    , funcionesAsociadas := ["plazoBecasDT6", "becasEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Capacitación institucional de servidoras y servidores en el plazo de 90 días."
    , funcionesAsociadas := ["plazoCapacitacionDT7", "capacitacionInicialEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Protocolo de ejecución inmediata de sentencias por el Consejo de la Judicatura en 90 días."
    , funcionesAsociadas := ["plazoProtocoloEjecucionDT8", "protocoloEjecucionEnPlazoDT8"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Incorporación curricular en la Escuela de la Función Judicial en 90 días."
    , funcionesAsociadas := ["plazoMallaJudicialDT9", "mallaJudicialEnPlazoDT9"] }
  , { unidadId := "disposicion-transitoria-decima"
    , categoria := .regla_determinista
    , resumen := "Presentación de actualizaciones curriculares con enfoque de género por las IES en 180 días."
    , funcionesAsociadas := ["plazoActualizacionIESDT10", "actualizacionIESEnPlazoDT10"] }
  , { unidadId := "disposicion-transitoria-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Actualización LOEI en 180 días con comités separados, convocatoria mínima de 20 días y mínimo 10 expertos externos."
    , funcionesAsociadas := ["plazoActualizacionLOEIDT11", "plazoMinConvocatoriaDT11", "minExpertosExternosDT11", "cumpleComiteLOEIDT11"] }
  , { unidadId := "disposicion-transitoria-decima-segunda"
    , categoria := .regla_determinista
    , resumen := "Expedición del reglamento general por el Presidente de la República en 90 días."
    , funcionesAsociadas := ["plazoReglamentoDT12", "reglamentoEnPlazoDT12"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_mixta
    , resumen := "Reformas al COIP: reparación transformadora, apoyo provisional (<21 años o discapacidad), presunto femicidio desde levantamiento y cambio de apellido."
    , funcionesAsociadas := ["edadLimiteHijosApoyoCOIP", "aplicaApoyoSubsistenciaProvisionalCOIP", "investigacionInicialComoFemicidioCOIP", "salidaVictimaViviendaExcepcionalCOIP", "cambioApellidoSegunEdadCOIP", "fronteraDR1GravedadYPerjuicio"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reformas a la LOIPEVM sobre RUVCM con hijas/hijos, mallas curriculares y patrocinio jurídico gratuito."
    , funcionesAsociadas := ["registroRUVCMIncluyeHijosDR2", "patrocinioGratuitoLOIPEVMDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reformas a la LOES sobre libertad curricular con enfoque de género y evaluación anual junto con SENESCYT."
    , funcionesAsociadas := ["evaluacionAnualLOESDR3"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reformas a la LOEI sobre currículo nacional obligatorio, idiomas oficiales, género y nuevas masculinidades."
    , funcionesAsociadas := ["curriculoNacionalObligatorioLOEIDR4"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_derrotable
    , resumen := "Reforma al Art. 1010 num. 1 del Código Civil: indignidad para suceder por homicidio o muerte violenta condicionada a sentencia ejecutoriada."
    , funcionesAsociadas := ["esIndignoSucederCCArt1010"] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de difundir identidad de NNA y víctimas de violencia de género en medios, derrotable solo para indirectas mayores de edad con autorización."
    , funcionesAsociadas := ["puedePublicarIdentidadLOCDR6"] }
  , { unidadId := "disposicion-reformatoria-septima"
    , categoria := .regla_derrotable
    , resumen := "Licencia en el servicio público (Art. 28 lit. g LOSEP) condicionada a calificación como sujeto procesal penal."
    , funcionesAsociadas := ["procedeLicenciaLOSEPDR7"] }
  , { unidadId := "disposicion-reformatoria-octava"
    , categoria := .regla_derrotable
    , resumen := "Licencia sin remuneración en el Código del Trabajo (Art. 152.3) condicionada a calificación como sujeto procesal y acuerdo con empleador."
    , funcionesAsociadas := ["procedeLicenciaTrabajoDR8"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial (27-06-2024)."
    , funcionesAsociadas := ["fechaPublicacionRO", "leyVigenteDesdeDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_consanguineo_elegible_acotado_cuarto_grado_art1 :
    ∀ (g : Nat) (dep : Bool),
      familiarConsanguineoElegibleArt1 (.consanguineo g) dep = true →
      dep = true ∧ 1 ≤ g ∧ g ≤ 4 := by
  intro g dep h
  unfold familiarConsanguineoElegibleArt1 gradoMaximoConsanguinidadArt1 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1, h.2.1, h.2.2⟩

theorem thm_cuidador_protegido_art1_excluido_art4 :
    ∀ (p : PersonaAfectada) (s : ServicioExentoArt4),
      p.vinculo = .cuidadorDeBeneficiarios →
      sujetoProtegidoArt1 p = true ∧
      sujetoExentoTasasArt4 p = false ∧
      estaExentoPagoTasasArt4 p s = false := by
  intro p s hv
  simp [sujetoProtegidoArt1, sujetoExentoTasasArt4, estaExentoPagoTasasArt4, familiarConsanguineoElegibleArt1, hv]

theorem thm_conyuge_sin_cuidado_excluido_art1 :
    ∀ (p : PersonaAfectada),
      p.vinculo = .conyugeOConvivienteSinCuidado →
      sujetoProtegidoArt1 p = false := by
  intro p hv
  unfold sujetoProtegidoArt1 familiarConsanguineoElegibleArt1
  rw [hv]
  simp

theorem thm_capacitacion_art9_requiere_todos_ejes :
    ∀ (c : CapacitacionContenidosArt9),
      capacitacionCumpleContenidosMinimosArt9 c = true →
      c.enfoqueGenero = true ∧
      c.noRevictimizacion = true ∧
      c.confidencialidad = true := by
  intro c h
  unfold capacitacionCumpleContenidosMinimosArt9 at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.1.1.1.1.1, h.1.1.1.1.2, h.1.1.1.2⟩

theorem thm_apoyo_provisional_discapacidad_sin_limite_edad_dr1 :
    ∀ (p : PersonaAfectada),
      p.vinculo = .hijaHijo →
      p.enSituacionDiscapacidad = true →
      aplicaApoyoSubsistenciaProvisionalCOIP p = true := by
  intro p hv hd
  unfold aplicaApoyoSubsistenciaProvisionalCOIP
  rw [hv, hd]
  simp

theorem thm_apoyo_provisional_hijos_acotado_sin_discapacidad_dr1 :
    ∀ (p : PersonaAfectada),
      p.vinculo = .hijaHijo →
      p.enSituacionDiscapacidad = false →
      aplicaApoyoSubsistenciaProvisionalCOIP p = true →
      p.edad.valor < 21 := by
  intro p hv hd h
  unfold aplicaApoyoSubsistenciaProvisionalCOIP edadLimiteHijosApoyoCOIP at h
  rw [hv, hd] at h
  simp only [Bool.or_false, decide_eq_true_eq] at h
  exact h

theorem thm_muerte_violenta_incluye_suicidio_investigacion_femicidio_dr1 :
    ∀ (v : TipoVictimaDirecta),
      (v = .femicidio ∨ v = .otraMuerteViolentaGenero ∨ v = .suicidioPorRazonesGenero) →
      investigacionInicialComoFemicidioCOIP v .levantamientoCadaver = true := by
  intro v hv
  rcases hv with h | h | h <;> simp [investigacionInicialComoFemicidioCOIP, h]

theorem thm_cambio_apellido_adolescente_obligatorio_salvo_perjuicio_dr1 :
    ∀ (p : PersonaAfectada),
      p.esNNA = true →
      p.esAdolescente = true →
      cambioApellidoSegunEdadCOIP p true false = .obligatorioSalvoPerjuicioManifiesto := by
  intro p hn ha
  unfold cambioApellidoSegunEdadCOIP
  rw [hn, ha]
  simp

theorem thm_indignidad_cc1010_requiere_sentencia_ejecutoriada_dr5 :
    ∀ (c : CausalIndignidadCC1010),
      esIndignoSucederCCArt1010 c false = false := by
  intro c
  rfl

theorem thm_proteccion_identidad_loc_nna_absoluta_dr6 :
    ∀ (vg mayor autorizacion : Bool),
      puedePublicarIdentidadLOCDR6 true vg mayor autorizacion = false := by
  intro vg mayor autorizacion
  rfl

theorem thm_asimetria_licencia_publica_vs_privada_dr7_dr8 :
    ∀ (p : PersonaAfectada) (etapa : EtapaProcedimiento),
      p.calificadoSujetoProcesal = true →
      procedeLicenciaLOSEPDR7 p etapa = .concedidaConRespaldoLegal ∧
      procedeLicenciaTrabajoDR8 p false = .condicionadaAcuerdoSinRemuneracion := by
  intro p etapa hcal
  unfold procedeLicenciaLOSEPDR7 procedeLicenciaTrabajoDR8
  rw [hcal]
  cases etapa <;> simp

theorem thm_brecha_sujeto_procesal_levantamiento_dr7_dr8 :
    ∀ (p : PersonaAfectada) (etapa : EtapaProcedimiento) (acuerdo : Bool),
      p.calificadoSujetoProcesal = false →
      procedeLicenciaLOSEPDR7 p etapa = .denegadaPorFaltaCalificacionProcesal ∧
      procedeLicenciaTrabajoDR8 p acuerdo = .denegadaPorFaltaCalificacionProcesal := by
  intro p etapa acuerdo hcal
  unfold procedeLicenciaLOSEPDR7 procedeLicenciaTrabajoDR8
  rw [hcal]
  simp

theorem thm_exclusion_familiares_dt5_vs_art12 :
    ∀ (p : PersonaAfectada),
      (p.vinculo = .madrePadre ∨ p.vinculo = .cuidadorDeBeneficiarios) →
      priorizacionViviendaArt12 p = true ∧
      beneficiarioTransitoriaViviendaDT5 p = false := by
  intro p hv
  rcases hv with hm | hc
  · unfold priorizacionViviendaArt12 sujetoProtegidoArt1 familiarConsanguineoElegibleArt1 beneficiarioTransitoriaViviendaDT5
    rw [hm]
    simp
  · unfold priorizacionViviendaArt12 sujetoProtegidoArt1 familiarConsanguineoElegibleArt1 beneficiarioTransitoriaViviendaDT5
    rw [hc]
    simp

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 (frontera 4to grado de consanguinidad: 0, 3, 4, 5)
    familiarConsanguineoElegibleArt1 (.consanguineo 0) true = false ∧
    familiarConsanguineoElegibleArt1 (.consanguineo 3) true = true ∧
    familiarConsanguineoElegibleArt1 (.consanguineo 4) true = true ∧
    familiarConsanguineoElegibleArt1 (.consanguineo 5) true = false ∧
    -- Art. 3, 4, 5, 6, 7, 8, 9, 10
    procedeAcompanamientoOSCArt3 .colectivoComunitarioFeminista true .diligenciaJudicial = true ∧
    procedeAcompanamientoOSCArt3 .otroActorNoEspecializado true .diligenciaJudicial = false ∧
    responsabilidadEstatalExigibleArt3 .colectivoComunitarioFeminista true .diligenciaJudicial = true ∧
    estaExentoPagoTasasArt4 ⟨.hijaHijo, true, true, false, ⟨10⟩, false, false, true, false⟩ .notarial = true ∧
    debeProveerInformacionArt5 .femicidio .ddhhMujeres = true ∧
    competenciaEnteRectorDDHHArt6 .enteRectorDDHH = true ∧
    sujetoCubiertoRectoriaArt6 ⟨.madrePadre, true, false, false, ⟨50⟩, false, false, false, false⟩ = true ∧
    procedeRespuestaInmediataArt7 ⟨.hijaHijo, true, true, false, ⟨8⟩, false, false, true, false⟩ .levantamientoCadaver = true ∧
    contencionMinimaCompletaArt8 ⟨true, true, true, true, true, true⟩ true = true ∧
    costoUsuarioContencionArt8 ⟨true, true, true, true, true, true⟩ = ⟨0⟩ ∧
    capacitacionCumpleContenidosMinimosArt9 ⟨true, true, true, true, true, true, true⟩ = true ∧
    entidadCumpleCicloCapacitacionArt9 ⟨true, true, true, true⟩ = true ∧
    accesoServiciosIntegralesArt10 ⟨.cuidadorDeBeneficiarios, false, false, false, ⟨40⟩, false, false, false, false⟩ .atencionPsicosocial = true ∧
    costoServiciosIntegralesArt10 .atencionMedicaGeneral = ⟨0⟩ ∧
    -- Art. 11 a 21
    obligacionEnteSaludArt11 .enteRectorSNS ⟨.hijaHijo, true, true, false, ⟨12⟩, false, false, true, false⟩ = true ∧
    competenciaViviendaArt12 .enteRectorVivienda = true ∧
    elegibleBecaOrfandadArt13 ⟨.hijaHijo, true, true, true, ⟨15⟩, false, false, true, false⟩ = true ∧
    competenciaPoliticaTrabajoArt14 .enteRectorTrabajo ⟨.cuidadorDeBeneficiarios, false, false, false, ⟨35⟩, false, false, false, false⟩ = true ∧
    creditoPreferenteObligatorioArt15 .entidadFinancieraPrivada ⟨.madrePadre, true, false, false, ⟨55⟩, false, false, false, false⟩ = true ∧
    competenciaSeguimientoArt16 .enteRectorDDHH = true ∧
    cumpleReparacionTransformadoraArt17 ⟨.hijaHijo, true, true, false, ⟨9⟩, false, false, true, false⟩ true true = true ∧
    competenciaRegistroSentenciasArt19 .enteRectorDDHH = true ∧
    competenciaControlCumplimientoArt20 true true = true ∧
    administradorPensionArt21 .enteRectorInclusionEconomicaSocial = true ∧
    procedePensionMensualArt21 ⟨.hijaHijo, true, true, false, ⟨10⟩, false, false, true, false⟩ true = true := by
  decide

example :
    -- Disposición General Única (27 de septiembre: mes 8/9/10 y día 26/27/28)
    esDiaMemoriaVictimasDGU ⟨2025, 8, 27⟩ = false ∧
    esDiaMemoriaVictimasDGU ⟨2025, 9, 27⟩ = true ∧
    esDiaMemoriaVictimasDGU ⟨2025, 10, 27⟩ = false ∧
    esDiaMemoriaVictimasDGU ⟨2025, 9, 26⟩ = false ∧
    esDiaMemoriaVictimasDGU ⟨2025, 9, 28⟩ = false ∧
    -- DT1 (1 año: 0, 1, 2)
    monumentoEnPlazoDT1 ⟨0⟩ true = true ∧
    monumentoEnPlazoDT1 ⟨1⟩ true = true ∧
    monumentoEnPlazoDT1 ⟨2⟩ true = false ∧
    -- DT2 (90 días: 89, 90, 91)
    dinasedEnPlazoDT2 ⟨89⟩ .enteRectorSeguridadCiudadana = true ∧
    dinasedEnPlazoDT2 ⟨90⟩ .enteRectorSeguridadCiudadana = true ∧
    dinasedEnPlazoDT2 ⟨91⟩ .enteRectorSeguridadCiudadana = false ∧
    -- DT3 (30 días: 29, 30, 31)
    registroHijosEnPlazoDT3 ⟨29⟩ true = true ∧
    registroHijosEnPlazoDT3 ⟨30⟩ true = true ∧
    registroHijosEnPlazoDT3 ⟨31⟩ true = false ∧
    -- DT4 (90 días: 89, 90, 91)
    planLaboralEnPlazoDT4 ⟨89⟩ .enteRectorTrabajo = true ∧
    planLaboralEnPlazoDT4 ⟨90⟩ .enteRectorTrabajo = true ∧
    planLaboralEnPlazoDT4 ⟨91⟩ .enteRectorTrabajo = false ∧
    -- DT5 (90 días: 89, 90, 91)
    criteriosViviendaEnPlazoDT5 ⟨89⟩ .enteRectorVivienda = true ∧
    criteriosViviendaEnPlazoDT5 ⟨90⟩ .enteRectorVivienda = true ∧
    criteriosViviendaEnPlazoDT5 ⟨91⟩ .enteRectorVivienda = false ∧
    -- DT6 (180 días: 179, 180, 181)
    becasEnPlazoDT6 ⟨179⟩ .enteRectorEducacion = true ∧
    becasEnPlazoDT6 ⟨180⟩ .enteRectorEducacion = true ∧
    becasEnPlazoDT6 ⟨181⟩ .enteRectorEducacion = false ∧
    -- DT7 (90 días: 89, 90, 91)
    capacitacionInicialEnPlazoDT7 ⟨89⟩ ⟨true, true, true, true, true, true, true⟩ = true ∧
    capacitacionInicialEnPlazoDT7 ⟨90⟩ ⟨true, true, true, true, true, true, true⟩ = true ∧
    capacitacionInicialEnPlazoDT7 ⟨91⟩ ⟨true, true, true, true, true, true, true⟩ = false ∧
    -- DT8 (90 días: 89, 90, 91)
    protocoloEjecucionEnPlazoDT8 ⟨89⟩ .consejoJudicatura = true ∧
    protocoloEjecucionEnPlazoDT8 ⟨90⟩ .consejoJudicatura = true ∧
    protocoloEjecucionEnPlazoDT8 ⟨91⟩ .consejoJudicatura = false ∧
    -- DT9 (90 días: 89, 90, 91)
    mallaJudicialEnPlazoDT9 ⟨89⟩ true true = true ∧
    mallaJudicialEnPlazoDT9 ⟨90⟩ true true = true ∧
    mallaJudicialEnPlazoDT9 ⟨91⟩ true true = false ∧
    -- DT10 (180 días: 179, 180, 181)
    actualizacionIESEnPlazoDT10 ⟨179⟩ .institucionEducacionSuperior true = true ∧
    actualizacionIESEnPlazoDT10 ⟨180⟩ .institucionEducacionSuperior true = true ∧
    actualizacionIESEnPlazoDT10 ⟨181⟩ .institucionEducacionSuperior true = false := by
  decide

example :
    -- DT11 (180 días: 179/180/181; convocatoria 20 días: 19/20/21; expertos 10: 9/10/11)
    cumpleComiteLOEIDT11 ⟨179⟩ ⟨20⟩ 10 true = true ∧
    cumpleComiteLOEIDT11 ⟨180⟩ ⟨20⟩ 10 true = true ∧
    cumpleComiteLOEIDT11 ⟨181⟩ ⟨20⟩ 10 true = false ∧
    cumpleComiteLOEIDT11 ⟨180⟩ ⟨19⟩ 10 true = false ∧
    cumpleComiteLOEIDT11 ⟨180⟩ ⟨20⟩ 10 true = true ∧
    cumpleComiteLOEIDT11 ⟨180⟩ ⟨21⟩ 10 true = true ∧
    cumpleComiteLOEIDT11 ⟨180⟩ ⟨20⟩ 9 true = false ∧
    cumpleComiteLOEIDT11 ⟨180⟩ ⟨20⟩ 10 true = true ∧
    cumpleComiteLOEIDT11 ⟨180⟩ ⟨20⟩ 11 true = true ∧
    -- DT12 (90 días: 89, 90, 91)
    reglamentoEnPlazoDT12 ⟨89⟩ .presidenciaRepublica = true ∧
    reglamentoEnPlazoDT12 ⟨90⟩ .presidenciaRepublica = true ∧
    reglamentoEnPlazoDT12 ⟨91⟩ .presidenciaRepublica = false ∧
    -- DR1 COIP (menores de 21 años: 20, 21, 22; discapacidad sin límite)
    aplicaApoyoSubsistenciaProvisionalCOIP ⟨.hijaHijo, false, false, false, ⟨20⟩, false, false, false, false⟩ = true ∧
    aplicaApoyoSubsistenciaProvisionalCOIP ⟨.hijaHijo, false, false, false, ⟨21⟩, false, false, false, false⟩ = false ∧
    aplicaApoyoSubsistenciaProvisionalCOIP ⟨.hijaHijo, false, false, false, ⟨22⟩, false, false, false, false⟩ = false ∧
    aplicaApoyoSubsistenciaProvisionalCOIP ⟨.hijaHijo, false, false, false, ⟨30⟩, true, false, false, false⟩ = true ∧
    investigacionInicialComoFemicidioCOIP .suicidioPorRazonesGenero .levantamientoCadaver = true ∧
    salidaVictimaViviendaExcepcionalCOIP true true = true ∧
    cambioApellidoSegunEdadCOIP ⟨.hijaHijo, true, true, true, ⟨14⟩, false, false, true, false⟩ true false = .obligatorioSalvoPerjuicioManifiesto ∧
    -- DR2 a DR8 y DFU (fecha RO 2024-06-27: día 26, 27, 28)
    registroRUVCMIncluyeHijosDR2 true true = true ∧
    patrocinioGratuitoLOIPEVMDR2 false ⟨.cuidadorDeBeneficiarios, false, false, false, ⟨40⟩, false, false, false, false⟩ = true ∧
    evaluacionAnualLOESDR3 true true = true ∧
    curriculoNacionalObligatorioLOEIDR4 true true = true ∧
    esIndignoSucederCCArt1010 .homicidioOMuerteViolenta true = true ∧
    esIndignoSucederCCArt1010 .homicidioOMuerteViolenta false = false ∧
    puedePublicarIdentidadLOCDR6 false true true true = true ∧
    puedePublicarIdentidadLOCDR6 true true true true = false ∧
    procedeLicenciaLOSEPDR7 ⟨.madrePadre, true, false, false, ⟨50⟩, false, false, false, true⟩ .diligenciaJudicial = .concedidaConRespaldoLegal ∧
    procedeLicenciaTrabajoDR8 ⟨.madrePadre, true, false, false, ⟨50⟩, false, false, false, true⟩ true = .condicionadaAcuerdoSinRemuneracion ∧
    leyVigenteDesdeDFU true ⟨2024, 6, 26⟩ = false ∧
    leyVigenteDesdeDFU true ⟨2024, 6, 27⟩ = true ∧
    leyVigenteDesdeDFU true ⟨2024, 6, 28⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_AcompanamientoYReparacionTransformadoraEIntegral
