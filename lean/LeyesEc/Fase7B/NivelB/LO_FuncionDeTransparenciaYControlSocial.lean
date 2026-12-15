import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_FuncionDeTransparenciaYControlSocial

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de la Función de Transparencia y Control Social**
(R.O. 53, Segundo Suplemento, 07-08-2013; 29/29 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Modela la composición institucional de la Función (Art. 5, paramétrica en el número de
  superintendencias legalmente constituidas), el Comité de Coordinación (Arts. 6–8), el sistema
  rotativo anual y subrogación de Presidencia/Vicepresidencia (Arts. 9–11), la Secretaría Técnica
  (Arts. 12–15), la prohibición de dietas adicionales (Art. 16), las unidades de coordinación
  internas (Art. 17), el Sistema Nacional Integrado (Arts. 18–19), el intercambio interinstitucional
  de información sin sigilo salvo ley (Art. 20) y las disposiciones generales, transitorias y final.
-/

namespace LeyesEc.Fase7B.NivelB.LO_FuncionDeTransparenciaYControlSocial

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (29/29 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-la-funcion-de-transparencia-y-control-social"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 29
  , fechaVigenciaDesde := 20130807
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CategoriaEnteArt2 where
  | organoIntegranteFTCS
  | instanciaCreadaParaFTCS
  | enteAjeno
  deriving DecidableEq, Repr, BEq

inductive PrincipioFTCS where
  | independencia
  | autonomia
  | transparencia
  | controlSocial
  | rendicionCuentas
  | participacionCiudadana
  | equidad
  | responsabilidad
  | coordinacionCooperacion
  deriving DecidableEq, Repr, BEq

inductive SujetoRendicionArt3 where
  | institucionPublica
  | autoridadElecta
  | privadoServicioPublico
  | privadoInteresPublico
  | privadoComun
  deriving DecidableEq, Repr, BEq

inductive EntidadIntegranteFTCS where
  | cpccs
  | defensoriaDelPueblo
  | contraloriaGeneralEstado
  | superintendencia (codigo : Nat) (legalmenteConstituida : Bool)
  deriving DecidableEq, Repr, BEq

inductive OrganoComiteArt6 where
  | presidencia
  | vicepresidencia
  | secretariaTecnica
  deriving DecidableEq, Repr, BEq

inductive EstadoAusenciaCargoArt9 where
  | enFunciones
  | ausenciaTemporal
  | ausenciaDefinitiva
  deriving DecidableEq, Repr, BEq

inductive AutoridadEnEjercicioArt9 where
  | presidenteTitular
  | vicepresidenteSubrogante (completaPeriodo : Bool) (conservaTurnoRotacion : Bool)
  | integranteDesignadoComite
  deriving DecidableEq, Repr, BEq

inductive ActoPresidenciaArt10 where
  | representacionFuncion
  | informeAnualAsamblea
  | presentacionProyectoLey (aprobadoPorComite : Bool)
  | convocatoriaYOrdenDia
  | firmaConjuntaActaNormativa (firmaSecretarioTecnico : Bool)
  deriving DecidableEq, Repr, BEq

inductive RangoAdministrativoArt13 where
  | subsecretarioDeEstado
  | otroRango
  deriving DecidableEq, Repr, BEq

inductive CausalCeseSecretarioArt15 where
  | ninguna
  | cumplimientoPeriodo
  | renunciaVoluntaria (aceptadaPorComite : Bool)
  | causalArt48Losep
  deriving DecidableEq, Repr, BEq

inductive ComponenteSistemaIntegradoArt18 where
  | politicas
  | normas
  | metodos
  | procedimientos
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt3EstandaresCualitativos : FormalisationBoundary :=
  { unidadId := "art-3"
  , conceptoIndeterminado :=
      "Lenguaje asequible, oportunidad de informes, medidas para alcanzar la equidad y reparación por violación de derechos"
  , motivoAbstencion :=
      "La suficiencia del lenguaje asequible, la oportunidad y las medidas de equidad o reparación integral dependen de valoración cualitativa casuística; solo el deber anual mínimo (>= 1 informe/año) y la no intervención externa son deterministas."
  , autoridadInterprete :=
      "Órganos de la Función de Transparencia y Control Social y jueces competentes"
  }

def fronteraArt13ConocimientoPertinente : FormalisationBoundary :=
  { unidadId := "art-13"
  , conceptoIndeterminado :=
      "Acreditar conocimiento en las materias propias de la Función de Transparencia y Control Social"
  , motivoAbstencion :=
      "La calificación cualitativa de idoneidad técnica en materias propias de la FTCS corresponde al Comité de Coordinación al evaluar la terna; la ciudadanía, goce de derechos políticos, título de tercer nivel, experiencia mínima de 3 años y periodo de 5 años son deterministas."
  , autoridadInterprete :=
      "Comité de Coordinación de la Función de Transparencia y Control Social"
  }

def fronteraArt19RespetoAutonomia : FormalisationBoundary :=
  { unidadId := "art-19"
  , conceptoIndeterminado :=
      "Regulación de la participación en el Sistema Nacional Integrado con respeto a la autonomía y competencias propias constitucionales y legales"
  , motivoAbstencion :=
      "El alcance concreto de la autonomía institucional frente a cada regla de articulación depende de las leyes orgánicas sectoriales de cada miembro y de la Constitución."
  , autoridadInterprete :=
      "Comité de Coordinación y Corte Constitucional en control competencial"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2
def aplicaLeyArt2 (c : CategoriaEnteArt2) : Bool :=
  match c with
  | .organoIntegranteFTCS => true
  | .instanciaCreadaParaFTCS => true
  | .enteAjeno => false

-- Art. 3
def frecuenciaMinimaRendicionAnualArt3 : Nat := 1

def sujetoObligadoRendicionArt3 (s : SujetoRendicionArt3) : Bool :=
  match s with
  | .institucionPublica => true
  | .autoridadElecta => true
  | .privadoServicioPublico => true
  | .privadoInteresPublico => true
  | .privadoComun => false

def cumpleRendicionCuentasAnualArt3 (s : SujetoRendicionArt3) (informesEnElAnio : Nat) : Bool :=
  !sujetoObligadoRendicionArt3 s || decide (frecuenciaMinimaRendicionAnualArt3 ≤ informesEnElAnio)

def intervencionExternaPermitidaArt3 (esFuncionUOrganismoExterno : Bool) : Bool :=
  !esFuncionUOrganismoExterno

def principioGarantizaPublicidadArt3 (p : PrincipioFTCS) : Bool :=
  match p with
  | .transparencia | .rendicionCuentas | .controlSocial => true
  | _ => false

-- Art. 5
def entidadesFijasFTCSArt5 : Nat := 3

def esEntidadIntegranteValidaArt5 (e : EntidadIntegranteFTCS) : Bool :=
  match e with
  | .cpccs => true
  | .defensoriaDelPueblo => true
  | .contraloriaGeneralEstado => true
  | .superintendencia _ legalmenteConstituida => legalmenteConstituida

def totalEntidadesFTCSArt5 (numSuperintendenciasLegales : Nat) : Nat :=
  entidadesFijasFTCSArt5 + numSuperintendenciasLegales

-- Art. 6
def integraComiteCoordinacionArt6 (esTitular : Bool) (entidad : EntidadIntegranteFTCS) : Bool :=
  esTitular && esEntidadIntegranteValidaArt5 entidad

def organoPerteneceAComiteArt6 (o : OrganoComiteArt6) : Bool :=
  match o with
  | .presidencia | .vicepresidencia | .secretariaTecnica => true

-- Art. 7
def tamanoTernaSecretarioArt7 : Nat := 3
def periodicidadSesionOrdinariaMesesArt7 : Meses := ⟨2⟩
def minimoTitularesExtraordinariaArt7 : Nat := 3
def periodicidadInformeGestionSecretariaArt7 : Meses := ⟨6⟩

def esTernaValidaArt7 (numCandidatos : Nat) : Bool :=
  decide (numCandidatos == tamanoTernaSecretarioArt7)

def sesionOrdinariaEnPlazoArt7 (mesesDesdeUltimaSesion : Meses) : Bool :=
  decide (mesesDesdeUltimaSesion.valor ≤ periodicidadSesionOrdinariaMesesArt7.valor)

def procedeSesionExtraordinariaArt7
    (solicitaPresidente : Bool) (titularesSolicitantes : Nat) : Bool :=
  solicitaPresidente || decide (minimoTitularesExtraordinariaArt7 ≤ titularesSolicitantes)

def puedeAsistirComiteArt7 (esTitular subroganteLegalmenteDesignado : Bool) : Bool :=
  esTitular || subroganteLegalmenteDesignado

def informeGestionSecretariaEnPlazoArt7 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ periodicidadInformeGestionSecretariaArt7.valor)

-- Art. 8
def quorumInstalacionComiteArt8 (totalIntegrantes : Nat) : Nat :=
  if totalIntegrantes == 0 then 0 else totalIntegrantes / 2 + 1

def tieneQuorumInstalacionArt8 (asistentes totalIntegrantes : Nat) : Bool :=
  0 < totalIntegrantes && decide (quorumInstalacionComiteArt8 totalIntegrantes ≤ asistentes)

def decisionAprobadaComiteArt8
    (quorumInstalado : Bool) (votosAFavor votosEnContra : Nat)
    (votoDirimentePresidenciaAFavor : Bool) : Bool :=
  quorumInstalado &&
    (if votosAFavor == votosEnContra then votoDirimentePresidenciaAFavor
     else decide (votosEnContra < votosAFavor))

-- Art. 9
def mesEleccionArt9 : Nat := 1
def diaInicioEleccionEneroArt9 : Nat := 1
def diaFinEleccionEneroArt9 : Nat := 15
def duracionPresidenciaVicepresidenciaArt9 : Anios := ⟨1⟩

def enVentanaEleccionAnualArt9 (f : FechaCalendario) : Bool :=
  f.mes == mesEleccionArt9 &&
  decide (diaInicioEleccionEneroArt9 ≤ f.dia && f.dia ≤ diaFinEleccionEneroArt9)

def mandatoPresidenciaEnPlazoArt9 (aniosEjercidos : Anios) : Bool :=
  decide (aniosEjercidos.valor ≤ duracionPresidenciaVicepresidenciaArt9.valor)

def quienEjercePresidenciaArt9 (pres vice : EstadoAusenciaCargoArt9) : AutoridadEnEjercicioArt9 :=
  match pres, vice with
  | .enFunciones, _ => .presidenteTitular
  | .ausenciaTemporal, .enFunciones => .vicepresidenteSubrogante false true
  | .ausenciaDefinitiva, .enFunciones => .vicepresidenteSubrogante true true
  | _, _ => .integranteDesignadoComite

-- Art. 10
def periodicidadInformeAsambleaMesesArt10 : Meses := ⟨12⟩

def actoPresidenciaValidoArt10 (a : ActoPresidenciaArt10) : Bool :=
  match a with
  | .presentacionProyectoLey aprobadoPorComite => aprobadoPorComite
  | .firmaConjuntaActaNormativa firmaSecretarioTecnico => firmaSecretarioTecnico
  | _ => true

def informeAsambleaAnualEnPlazoArt10 (mesesDesdeUltimoInforme : Meses) : Bool :=
  decide (mesesDesdeUltimoInforme.valor ≤ periodicidadInformeAsambleaMesesArt10.valor)

-- Art. 11
def vicepresidentePuedeActuarArt11
    (estadoPresidente : EstadoAusenciaCargoArt9) (existeDelegacion : Bool) : Bool :=
  match estadoPresidente with
  | .ausenciaTemporal => true
  | .ausenciaDefinitiva => true
  | .enFunciones => existeDelegacion

-- Art. 12
def estructuraSecretariaTecnicaValidaArt12
    (autonomiaAdmin autonomiaFinanciera maximaAutoridadEsSecretario : Bool) : Bool :=
  autonomiaAdmin && autonomiaFinanciera && maximaAutoridadEsSecretario

-- Art. 13
def duracionSecretarioTecnicoArt13 : Anios := ⟨5⟩
def experienciaMinimaSecretarioArt13 : Anios := ⟨3⟩

def periodoSecretarioEnPlazoArt13 (aniosEnCargo : Anios) : Bool :=
  decide (aniosEnCargo.valor ≤ duracionSecretarioTecnicoArt13.valor)

def cumpleRequisitosSecretarioArt13
    (ecuatoriano goceDerechosPoliticos tituloTercerNivel conocimientoAcreditado : Bool)
    (experiencia : Anios) : Bool :=
  ecuatoriano && goceDerechosPoliticos && tituloTercerNivel && conocimientoAcreditado &&
  decide (experienciaMinimaSecretarioArt13.valor ≤ experiencia.valor)

def tieneRangoSubsecretarioArt13 (r : RangoAdministrativoArt13) : Bool :=
  match r with
  | .subsecretarioDeEstado => true
  | .otroRango => false

-- Art. 14
def periodicidadInformeSemestralArt14 : Meses := ⟨6⟩

def informeSemestralSecretarioEnPlazoArt14 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ periodicidadInformeSemestralArt14.valor)

def suscripcionNormaInternaValidaArt14 (firmaPresidente firmaSecretario : Bool) : Bool :=
  firmaPresidente && firmaSecretario

def representacionComiteYSecretariaArt14 (actuaSecretarioTecnico : Bool) : Bool :=
  actuaSecretarioTecnico

-- Art. 15
def secretarioDebeCesarArt15 (c : CausalCeseSecretarioArt15) : Bool :=
  match c with
  | .ninguna => false
  | .cumplimientoPeriodo => true
  | .renunciaVoluntaria aceptadaPorComite => aceptadaPorComite
  | .causalArt48Losep => true

def puedeSerReelegidoSecretarioArt15 (cumplioPeriodoPrevio : Bool) : Bool :=
  !cumplioPeriodoPrevio

-- Art. 16
def percibeDietaAdicionalAdmisibleArt16
    (esTitularEntidadFTCS : Bool) (montoAdicional : CentavosUSD) : Bool :=
  !esTitularEntidadFTCS || montoAdicional.valor == 0

-- Art. 17
def cumpleUnidadCoordinacionInternaArt17
    (esEntidadFTCS tieneUnidadEnEstructuraOrganica : Bool) : Bool :=
  !esEntidadFTCS || tieneUnidadEnEstructuraOrganica

-- Art. 18
def integraSistemaNacionalArt18
    (c : ComponenteSistemaIntegradoArt18) (articulado : Bool) : Bool :=
  match c with
  | .politicas | .normas | .metodos | .procedimientos => articulado

-- Art. 19
def regulacionParticipacionSistemaValidaArt19
    (respetaAutonomia respetaCompetenciasConstitucionalesYLegales : Bool) : Bool :=
  respetaAutonomia && respetaCompetenciasConstitucionalesYLegales

-- Art. 20
def obligadoIntercambiarInfoArt20
    (relacionadaConPlanesFTCS reservaLegalExpresa : Bool) : Bool :=
  relacionadaConPlanesFTCS && !reservaLegalExpresa

def puedeAducirSigiloArt20 (reservaLegalExpresa : Bool) : Bool :=
  reservaLegalExpresa

-- Disposición General Primera
def tieneCompetenciaNormativaComiteDG1 (relacionadoConEstructuraOrganicaLey : Bool) : Bool :=
  relacionadoConEstructuraOrganicaLey

-- Disposición General Segunda
def asignacionRecursosFinanzasDG2 (conformePresupuestoAprobadoComite : Bool) : Bool :=
  conformePresupuestoAprobadoComite

-- Disposición Transitoria Primera
def anioRenovacionTransitoriaDT1 : Nat := 2014
def mesRenovacionTransitoriaDT1 : Nat := 1
def diaLimiteSegundaSemanaEneroDT1 : Nat := 14

def prorrogaAutoridadesVigenteDT1 (f : FechaCalendario) : Bool :=
  fechaLe f ⟨anioRenovacionTransitoriaDT1, mesRenovacionTransitoriaDT1, diaLimiteSegundaSemanaEneroDT1⟩

-- Disposición Transitoria Segunda
def comisionServiciosProvisionalValidaDT2
    (autorizadaPorTitular personalDefinitivoPosesionado : Bool) : Bool :=
  autorizadaPorTitular && !personalDefinitivoPosesionado

-- Disposición Transitoria Tercera
def plazoUnidadCoordinacionMesesDT3 : Meses := ⟨6⟩
def plazoNombramientoSecretarioDiasDT3 : Dias := ⟨60⟩

def unidadCoordinacionEnPlazoDT3 (mesesDesdePublicacion : Meses) : Bool :=
  decide (mesesDesdePublicacion.valor ≤ plazoUnidadCoordinacionMesesDT3.valor)

def nombramientoSecretarioEnPlazoDT3 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoNombramientoSecretarioDiasDT3.valor)

-- Disposición Transitoria Cuarta
def plazoEstructuraOrganicaDiasDT4 : Dias := ⟨60⟩

def estructuraOrganicaEnPlazoDT4 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoEstructuraOrganicaDiasDT4.valor)

-- Disposición Transitoria Quinta
def plazoCreacionPartidasDiasDT5 : Dias := ⟨90⟩

def creacionPartidasEnPlazoDT5 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoCreacionPartidasDiasDT5.valor)

-- Disposición Transitoria Sexta
def anioFiscalVigenciaDT6 : Nat := 2013

def aplicaAsignacionRestoAnioFiscalDT6
    (f fechaPublicacionRO : FechaCalendario) : Bool :=
  f.anio == anioFiscalVigenciaDT6 && fechaLe fechaPublicacionRO f

-- Disposición Final Única
def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 29/29
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: regular estructura y funcionamiento de la FTCS y Comité de Coordinación conforme a la Constitución."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito de aplicación sobre todos los órganos e instituciones de la FTCS y los creados para sus obligaciones."
    , funcionesAsociadas := ["aplicaLeyArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Nueve principios rectores (independencia, autonomía, rendición anual >= 1 vez/año y estándares cualitativos abiertos)."
    , funcionesAsociadas := ["sujetoObligadoRendicionArt3", "cumpleRendicionCuentasAnualArt3", "intervencionExternaPermitidaArt3", "principioGarantizaPublicidadArt3", "fronteraArt3EstandaresCualitativos"] }
  , { unidadId := "art-4"
    , categoria := .no_operativa
    , resumen := "Objetivos programáticos de la FTCS: control de lo público/interés público, participación, derechos y prevención de corrupción."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .definicion
    , resumen := "Conformación institucional de la FTCS: CPCCS, Defensoría del Pueblo, Contraloría y superintendencias legalmente constituidas."
    , funcionesAsociadas := ["esEntidadIntegranteValidaArt5", "totalEntidadesFTCSArt5"] }
  , { unidadId := "art-6"
    , categoria := .definicion
    , resumen := "Conformación del Comité de Coordinación por titulares de la FTCS y sus órganos internos (Presidencia, Vicepresidencia, Secretaría Técnica)."
    , funcionesAsociadas := ["integraComiteCoordinacionArt6", "organoPerteneceAComiteArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Atribuciones del Comité: terna de 3 candidatos, sesiones ordinarias cada 2 meses, extraordinarias (>= 3 titulares o Presidente), informe semestral de 6 meses y subrogación."
    , funcionesAsociadas := ["esTernaValidaArt7", "sesionOrdinariaEnPlazoArt7", "procedeSesionExtraordinariaArt7", "puedeAsistirComiteArt7", "informeGestionSecretariaEnPlazoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Quórum de instalación de mitad más uno, decisiones por mayoría simple y voto dirimente de quien presida en empate."
    , funcionesAsociadas := ["quorumInstalacionComiteArt8", "tieneQuorumInstalacionArt8", "decisionAprobadaComiteArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Elección rotativa anual en primera quincena de enero (días 1–15), identidad de dignidades y subrogación sin pérdida de turno de rotación."
    , funcionesAsociadas := ["enVentanaEleccionAnualArt9", "mandatoPresidenciaEnPlazoArt9", "quienEjercePresidenciaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_mixta
    , resumen := "Atribuciones de la Presidencia: representación de la FTCS, informe anual (12 meses), proyectos de ley aprobados por Comité y firma conjunta con Secretario Técnico."
    , funcionesAsociadas := ["actoPresidenciaValidoArt10", "informeAsambleaAnualEnPlazoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Atribuciones de la Vicepresidencia: subrogación temporal, asunción definitiva y delegación por el Comité o Presidencia."
    , funcionesAsociadas := ["vicepresidentePuedeActuarArt11"] }
  , { unidadId := "art-12"
    , categoria := .definicion
    , resumen := "Definición de la Secretaría Técnica como órgano operativo con autonomía administrativa y financiera, dirigida por el Secretario Técnico."
    , funcionesAsociadas := ["estructuraSecretariaTecnicaValidaArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_mixta
    , resumen := "Periodo de 5 años, rango de Subsecretario de Estado y requisitos del Secretario Técnico (ciudadanía, tercer nivel, 3 años de experiencia y conocimiento)."
    , funcionesAsociadas := ["periodoSecretarioEnPlazoArt13", "cumpleRequisitosSecretarioArt13", "tieneRangoSubsecretarioArt13", "fronteraArt13ConocimientoPertinente"] }
  , { unidadId := "art-14"
    , categoria := .regla_mixta
    , resumen := "Atribuciones del Secretario Técnico: representación legal/judicial/extrajudicial, informes semestrales (6 meses) y suscripción conjunta con Presidencia."
    , funcionesAsociadas := ["informeSemestralSecretarioEnPlazoArt14", "suscripcionNormaInternaValidaArt14", "representacionComiteYSecretariaArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Causales de cese del Secretario Técnico: cumplimiento de periodo sin reelección, renuncia aceptada por Comité y Art. 48 LOSEP."
    , funcionesAsociadas := ["secretarioDebeCesarArt15", "puedeSerReelegidoSecretarioArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Prohibición absoluta de ingresos o dietas adicionales para titulares de la FTCS por sesiones o encargos del Comité."
    , funcionesAsociadas := ["percibeDietaAdicionalAdmisibleArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Obligación de cada entidad de la FTCS de establecer una unidad de coordinación en su estructura orgánica de procesos."
    , funcionesAsociadas := ["cumpleUnidadCoordinacionInternaArt17"] }
  , { unidadId := "art-18"
    , categoria := .definicion
    , resumen := "Definición del Sistema Nacional Integrado de la FTCS: políticas, normas, métodos y procedimientos de articulación."
    , funcionesAsociadas := ["integraSistemaNacionalArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_mixta
    , resumen := "Regulación por el Comité de la participación en el Sistema Nacional Integrado con respeto a autonomía y competencias propias."
    , funcionesAsociadas := ["regulacionParticipacionSistemaValidaArt19", "fronteraArt19RespetoAutonomia"] }
  , { unidadId := "art-20"
    , categoria := .regla_derrotable
    , resumen := "Deber de intercambio de información entre entidades de la FTCS sin aducir sigilo, derrotable solo por excepción establecida en ley."
    , funcionesAsociadas := ["obligadoIntercambiarInfoArt20", "puedeAducirSigiloArt20"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Competencia normativa del Comité de Coordinación para dependencias y funcionarios de la estructura orgánica regulada por la Ley."
    , funcionesAsociadas := ["tieneCompetenciaNormativaComiteDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Obligación del Ministerio de Finanzas de asignar recursos conforme al presupuesto aprobado por el Comité de Coordinación."
    , funcionesAsociadas := ["asignacionRecursosFinanzasDG2"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Prórroga de Presidencia y Vicepresidencia actuales hasta la segunda semana de enero de 2014 para su renovación."
    , funcionesAsociadas := ["prorrogaAutoridadesVigenteDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_derrotable
    , resumen := "Comisiones de servicios de personal provisional autorizadas por titulares, cesando al posesionarse el personal definitivo."
    , funcionesAsociadas := ["comisionServiciosProvisionalValidaDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo transitorio de 6 meses para crear unidades de coordinación (Art. 17) y de 60 días para nombrar al Secretario Técnico."
    , funcionesAsociadas := ["unidadCoordinacionEnPlazoDT3", "nombramientoSecretarioEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días desde publicación para que el Comité de Coordinación cree la estructura orgánica de la Secretaría Técnica."
    , funcionesAsociadas := ["estructuraOrganicaEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que Ministerio del Trabajo y Ministerio de Finanzas creen las partidas necesarias para la Secretaría Técnica."
    , funcionesAsociadas := ["creacionPartidasEnPlazoDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Asignación económica por el Ministerio de Finanzas durante el resto del año fiscal de entrada en vigencia (2013)."
    , funcionesAsociadas := ["aplicaAsignacionRestoAnioFiscalDT6"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_quorum_art8_mayoria_estricta_y_acotado :
    ∀ (n : Nat),
      0 < n →
      quorumInstalacionComiteArt8 n ≤ n ∧ n < 2 * quorumInstalacionComiteArt8 n := by
  intro n hn
  unfold quorumInstalacionComiteArt8
  have hne : (n == 0) = false := by
    cases n with
    | zero => omega
    | succ _ => rfl
  rw [hne]
  simp only [Bool.false_eq_true, ↓reduceIte]
  omega

theorem thm_empate_art8_resuelto_por_presidencia :
    ∀ (quorum : Bool) (votos : Nat) (dirimenteAFavor : Bool),
      decisionAprobadaComiteArt8 quorum votos votos dirimenteAFavor =
        (quorum && dirimenteAFavor) := by
  intro quorum votos dirimenteAFavor
  unfold decisionAprobadaComiteArt8
  simp

theorem thm_superintendencias_amplian_ftcs_art5 :
    ∀ (s1 s2 : Nat),
      s1 ≤ s2 →
      totalEntidadesFTCSArt5 s1 ≤ totalEntidadesFTCSArt5 s2 ∧
      3 ≤ totalEntidadesFTCSArt5 s1 := by
  intro s1 s2 h
  unfold totalEntidadesFTCSArt5 entidadesFijasFTCSArt5
  omega

theorem thm_subrogacion_conserva_rotacion_art9 :
    ∀ (pres vice : EstadoAusenciaCargoArt9) (completa conservaRot : Bool),
      quienEjercePresidenciaArt9 pres vice = .vicepresidenteSubrogante completa conservaRot →
      conservaRot = true := by
  intro pres vice completa conservaRot h
  cases pres <;> cases vice <;> simp [quienEjercePresidenciaArt9] at h
  · exact h.2
  · exact h.2

theorem thm_proyecto_ley_requiere_aprobacion_comite_art10 :
    ∀ (aprobado : Bool),
      actoPresidenciaValidoArt10 (.presentacionProyectoLey aprobado) = true →
      aprobado = true := by
  intro aprobado h
  simpa [actoPresidenciaValidoArt10] using h

theorem thm_firma_conjunta_obligatoria_art14 :
    ∀ (fPres fSec : Bool),
      suscripcionNormaInternaValidaArt14 fPres fSec = true →
      fPres = true ∧ fSec = true := by
  intro fPres fSec h
  unfold suscripcionNormaInternaValidaArt14 at h
  simp only [Bool.and_eq_true] at h
  exact h

theorem thm_secretario_no_reelegible_art15 :
    ∀ (cumplioPeriodo : Bool),
      puedeSerReelegidoSecretarioArt15 cumplioPeriodo = true →
      cumplioPeriodo = false := by
  intro cumplioPeriodo h
  cases cumplioPeriodo
  · rfl
  · simp [puedeSerReelegidoSecretarioArt15] at h

theorem thm_titular_ftcs_sin_dieta_adicional_art16 :
    ∀ (monto : CentavosUSD),
      percibeDietaAdicionalAdmisibleArt16 true monto = true →
      monto.valor = 0 := by
  intro monto h
  unfold percibeDietaAdicionalAdmisibleArt16 at h
  simp at h
  exact h

theorem thm_sigilo_derrotado_salvo_ley_art20 :
    ∀ (relacionada reservaLegal : Bool),
      obligadoIntercambiarInfoArt20 relacionada reservaLegal = true →
      relacionada = true ∧ reservaLegal = false := by
  intro relacionada reservaLegal h
  unfold obligadoIntercambiarInfoArt20 at h
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at h
  exact h

theorem thm_comision_provisional_cesa_al_posesionarse_dt2 :
    ∀ (autorizada : Bool),
      comisionServiciosProvisionalValidaDT2 autorizada true = false := by
  intro autorizada
  cases autorizada <;> rfl

theorem thm_prorroga_dt1_dentro_primera_quincena_art9 :
    ∀ (f : FechaCalendario),
      f.anio = 2014 →
      f.mes = 1 →
      1 ≤ f.dia →
      prorrogaAutoridadesVigenteDT1 f = true →
      enVentanaEleccionAnualArt9 f = true := by
  intro f hanio hmes hdia hprorr
  unfold prorrogaAutoridadesVigenteDT1 fechaLe fechaAEntero at hprorr
  unfold anioRenovacionTransitoriaDT1 mesRenovacionTransitoriaDT1 diaLimiteSegundaSemanaEneroDT1 at hprorr
  unfold enVentanaEleccionAnualArt9 mesEleccionArt9 diaInicioEleccionEneroArt9 diaFinEleccionEneroArt9
  simp only [decide_eq_true_eq] at hprorr
  rw [hanio] at hprorr
  rw [hmes] at hprorr ⊢
  simp only [beq_self_eq_true, Bool.true_and, decide_eq_true_eq, Bool.and_eq_true]
  exact ⟨by omega, by omega⟩

theorem thm_tension_transitoria_dt3_dt5_partidas_posteriores :
    ∀ (d : Dias),
      nombramientoSecretarioEnPlazoDT3 d = true →
      creacionPartidasEnPlazoDT5 d = true ∧
      plazoNombramientoSecretarioDiasDT3.valor + 30 ≤ plazoCreacionPartidasDiasDT5.valor := by
  intro d h
  unfold nombramientoSecretarioEnPlazoDT3 plazoNombramientoSecretarioDiasDT3 at h
  unfold creacionPartidasEnPlazoDT5 plazoCreacionPartidasDiasDT5 plazoNombramientoSecretarioDiasDT3
  simp only [decide_eq_true_eq] at h ⊢
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2 y Art. 3 (frecuencia mínima anual = 1: pruebas en 0, 1, 2)
    aplicaLeyArt2 .organoIntegranteFTCS = true ∧
    aplicaLeyArt2 .instanciaCreadaParaFTCS = true ∧
    aplicaLeyArt2 .enteAjeno = false ∧
    cumpleRendicionCuentasAnualArt3 .institucionPublica 0 = false ∧
    cumpleRendicionCuentasAnualArt3 .institucionPublica 1 = true ∧
    cumpleRendicionCuentasAnualArt3 .institucionPublica 2 = true ∧
    cumpleRendicionCuentasAnualArt3 .privadoComun 0 = true ∧
    intervencionExternaPermitidaArt3 true = false ∧
    intervencionExternaPermitidaArt3 false = true ∧
    principioGarantizaPublicidadArt3 .transparencia = true ∧
    principioGarantizaPublicidadArt3 .independencia = false ∧
    -- Art. 5 y Art. 6 (3 entidades fijas: 0 superint = 3, 1 superint = 4)
    esEntidadIntegranteValidaArt5 .cpccs = true ∧
    esEntidadIntegranteValidaArt5 (.superintendencia 1 true) = true ∧
    esEntidadIntegranteValidaArt5 (.superintendencia 2 false) = false ∧
    totalEntidadesFTCSArt5 0 = 3 ∧
    totalEntidadesFTCSArt5 1 = 4 ∧
    integraComiteCoordinacionArt6 true .defensoriaDelPueblo = true ∧
    integraComiteCoordinacionArt6 false .defensoriaDelPueblo = false ∧
    organoPerteneceAComiteArt6 .secretariaTecnica = true ∧
    -- Art. 7 (terna 2/3/4, ordinaria 1/2/3 meses, extraordinaria 2/3/4 titulares, informe 5/6/7 meses)
    esTernaValidaArt7 2 = false ∧
    esTernaValidaArt7 3 = true ∧
    esTernaValidaArt7 4 = false ∧
    sesionOrdinariaEnPlazoArt7 ⟨1⟩ = true ∧
    sesionOrdinariaEnPlazoArt7 ⟨2⟩ = true ∧
    sesionOrdinariaEnPlazoArt7 ⟨3⟩ = false ∧
    procedeSesionExtraordinariaArt7 false 2 = false ∧
    procedeSesionExtraordinariaArt7 false 3 = true ∧
    procedeSesionExtraordinariaArt7 false 4 = true ∧
    procedeSesionExtraordinariaArt7 true 0 = true ∧
    puedeAsistirComiteArt7 false true = true ∧
    informeGestionSecretariaEnPlazoArt7 ⟨5⟩ = true ∧
    informeGestionSecretariaEnPlazoArt7 ⟨6⟩ = true ∧
    informeGestionSecretariaEnPlazoArt7 ⟨7⟩ = false := by
  decide

example :
    -- Art. 8 (quórum mitad más uno y voto dirimente)
    quorumInstalacionComiteArt8 0 = 0 ∧
    quorumInstalacionComiteArt8 3 = 2 ∧
    quorumInstalacionComiteArt8 4 = 3 ∧
    quorumInstalacionComiteArt8 5 = 3 ∧
    quorumInstalacionComiteArt8 8 = 5 ∧
    tieneQuorumInstalacionArt8 2 4 = false ∧
    tieneQuorumInstalacionArt8 3 4 = true ∧
    decisionAprobadaComiteArt8 true 3 3 true = true ∧
    decisionAprobadaComiteArt8 true 3 3 false = false ∧
    decisionAprobadaComiteArt8 true 4 3 false = true ∧
    -- Art. 9 (ventana enero 1..15: fronteras día 0, 1, 15, 16; mes 1, 2; duración 1, 2 años)
    enVentanaEleccionAnualArt9 ⟨2025, 1, 0⟩ = false ∧
    enVentanaEleccionAnualArt9 ⟨2025, 1, 1⟩ = true ∧
    enVentanaEleccionAnualArt9 ⟨2025, 1, 15⟩ = true ∧
    enVentanaEleccionAnualArt9 ⟨2025, 1, 16⟩ = false ∧
    enVentanaEleccionAnualArt9 ⟨2025, 2, 10⟩ = false ∧
    mandatoPresidenciaEnPlazoArt9 ⟨1⟩ = true ∧
    mandatoPresidenciaEnPlazoArt9 ⟨2⟩ = false ∧
    quienEjercePresidenciaArt9 .ausenciaTemporal .enFunciones = .vicepresidenteSubrogante false true ∧
    quienEjercePresidenciaArt9 .ausenciaDefinitiva .ausenciaTemporal = .integranteDesignadoComite ∧
    -- Art. 10, 11, 12 (informe anual 11/12/13 meses)
    actoPresidenciaValidoArt10 (.presentacionProyectoLey false) = false ∧
    actoPresidenciaValidoArt10 (.firmaConjuntaActaNormativa true) = true ∧
    informeAsambleaAnualEnPlazoArt10 ⟨11⟩ = true ∧
    informeAsambleaAnualEnPlazoArt10 ⟨12⟩ = true ∧
    informeAsambleaAnualEnPlazoArt10 ⟨13⟩ = false ∧
    vicepresidentePuedeActuarArt11 .enFunciones false = false ∧
    vicepresidentePuedeActuarArt11 .enFunciones true = true ∧
    estructuraSecretariaTecnicaValidaArt12 true true true = true ∧
    -- Art. 13 (duración 4/5/6 años; experiencia 2/3/4 años; rango subsecretario)
    periodoSecretarioEnPlazoArt13 ⟨4⟩ = true ∧
    periodoSecretarioEnPlazoArt13 ⟨5⟩ = true ∧
    periodoSecretarioEnPlazoArt13 ⟨6⟩ = false ∧
    cumpleRequisitosSecretarioArt13 true true true true ⟨2⟩ = false ∧
    cumpleRequisitosSecretarioArt13 true true true true ⟨3⟩ = true ∧
    cumpleRequisitosSecretarioArt13 true true true true ⟨4⟩ = true ∧
    tieneRangoSubsecretarioArt13 .subsecretarioDeEstado = true ∧
    tieneRangoSubsecretarioArt13 .otroRango = false := by
  decide

example :
    -- Art. 14 (informe semestral 5/6/7 meses), Art. 15, 16, 17, 18, 19, 20
    informeSemestralSecretarioEnPlazoArt14 ⟨5⟩ = true ∧
    informeSemestralSecretarioEnPlazoArt14 ⟨6⟩ = true ∧
    informeSemestralSecretarioEnPlazoArt14 ⟨7⟩ = false ∧
    suscripcionNormaInternaValidaArt14 true true = true ∧
    representacionComiteYSecretariaArt14 true = true ∧
    secretarioDebeCesarArt15 .ninguna = false ∧
    secretarioDebeCesarArt15 (.renunciaVoluntaria false) = false ∧
    secretarioDebeCesarArt15 (.renunciaVoluntaria true) = true ∧
    secretarioDebeCesarArt15 .causalArt48Losep = true ∧
    puedeSerReelegidoSecretarioArt15 false = true ∧
    puedeSerReelegidoSecretarioArt15 true = false ∧
    percibeDietaAdicionalAdmisibleArt16 true ⟨0⟩ = true ∧
    percibeDietaAdicionalAdmisibleArt16 true ⟨1⟩ = false ∧
    cumpleUnidadCoordinacionInternaArt17 true false = false ∧
    cumpleUnidadCoordinacionInternaArt17 true true = true ∧
    integraSistemaNacionalArt18 .politicas true = true ∧
    regulacionParticipacionSistemaValidaArt19 true true = true ∧
    obligadoIntercambiarInfoArt20 true false = true ∧
    obligadoIntercambiarInfoArt20 true true = false ∧
    puedeAducirSigiloArt20 true = true ∧
    -- Disposiciones Generales, Transitorias y Final (fronteras exactas)
    tieneCompetenciaNormativaComiteDG1 true = true ∧
    asignacionRecursosFinanzasDG2 true = true ∧
    prorrogaAutoridadesVigenteDT1 ⟨2014, 1, 14⟩ = true ∧
    prorrogaAutoridadesVigenteDT1 ⟨2014, 1, 15⟩ = false ∧
    comisionServiciosProvisionalValidaDT2 true false = true ∧
    comisionServiciosProvisionalValidaDT2 true true = false ∧
    unidadCoordinacionEnPlazoDT3 ⟨5⟩ = true ∧
    unidadCoordinacionEnPlazoDT3 ⟨6⟩ = true ∧
    unidadCoordinacionEnPlazoDT3 ⟨7⟩ = false ∧
    nombramientoSecretarioEnPlazoDT3 ⟨59⟩ = true ∧
    nombramientoSecretarioEnPlazoDT3 ⟨60⟩ = true ∧
    nombramientoSecretarioEnPlazoDT3 ⟨61⟩ = false ∧
    estructuraOrganicaEnPlazoDT4 ⟨59⟩ = true ∧
    estructuraOrganicaEnPlazoDT4 ⟨60⟩ = true ∧
    estructuraOrganicaEnPlazoDT4 ⟨61⟩ = false ∧
    creacionPartidasEnPlazoDT5 ⟨89⟩ = true ∧
    creacionPartidasEnPlazoDT5 ⟨90⟩ = true ∧
    creacionPartidasEnPlazoDT5 ⟨91⟩ = false ∧
    aplicaAsignacionRestoAnioFiscalDT6 ⟨2013, 12, 31⟩ ⟨2013, 8, 7⟩ = true ∧
    aplicaAsignacionRestoAnioFiscalDT6 ⟨2014, 1, 1⟩ ⟨2013, 8, 7⟩ = false ∧
    aplicaAsignacionRestoAnioFiscalDT6 ⟨2013, 8, 6⟩ ⟨2013, 8, 7⟩ = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_FuncionDeTransparenciaYControlSocial
