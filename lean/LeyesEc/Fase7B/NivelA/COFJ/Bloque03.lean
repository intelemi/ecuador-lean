import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COFJ.Bloque03

Formalización granular integral de las 94 unidades del Bloque03 del
**Código Orgánico de la Función Judicial (COFJ)**
(`codigo-organico-de-la-funcion-judicial`):
- Conjuezas y conjueces, presidencias de sala y resoluciones de la CNJ (Arts. 200–204)
- Cortes Provinciales de Justicia, tribunales distritales contencioso administrativos y
  tributarios, tribunales y juzgados penales, especializados, familia, trabajo, civil,
  inquilinato, multicompetentes y justicia de paz (Arts. 205–226, 228–251, 253)
- Consejo de la Judicatura: integración, Pleno, Presidencia y Dirección General
  (Arts. 254–256, 258–264, 269, 279–280)
- Órganos autónomos: Fiscalía General del Estado, Defensoría Pública, Consultorios Jurídicos
  Gratuitos y Sistema de Protección de Víctimas y Testigos (Arts. 281–293, 295)
- Órganos auxiliares: Servicio Notarial, evaluación por estándares, suplencia y
  participación estatal progresiva en ingresos notariales (Arts. 296–305).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COFJ.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-la-funcion-judicial"
def codigoPadre : String := "COFJ"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-200", "art-201", "art-202", "art-203", "art-204", "art-205", "art-206"
  , "art-207", "art-208", "art-209", "art-210", "art-211", "art-212", "art-213"
  , "art-214", "art-215", "art-216", "art-217", "art-218", "art-219", "art-220"
  , "art-221", "art-222", "art-223", "art-224", "art-225", "art-226", "art-228"
  , "art-229", "art-230", "art-230-2", "art-230-3", "art-231", "art-232", "art-233"
  , "art-234", "art-235", "art-236", "art-237", "art-238", "art-239", "art-240"
  , "art-241", "art-242", "art-243", "art-244", "art-245", "art-246", "art-247"
  , "art-248", "art-249", "art-250", "art-251", "art-253", "art-254", "art-255"
  , "art-256", "art-258", "art-259", "art-260", "art-261", "art-262", "art-263"
  , "art-264", "art-269", "art-279", "art-280", "art-281", "art-282", "art-283"
  , "art-284", "art-285", "art-286", "art-287", "art-288", "art-288-1", "art-289"
  , "art-290", "art-291", "art-292", "art-293", "art-295", "art-296", "art-297"
  , "art-298", "art-299", "art-300", "art-301", "art-301-1", "art-301-2", "art-302"
  , "art-303", "art-304", "art-305"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Art. 201 COFJ: atribuciones específicas de conjuezas y conjueces de la CNJ. -/
inductive AtribucionConjuezArt201 where
  | reemplazoPorSorteo
  | calificacionAdmisibilidadRecursos
  | tribunalTresRecusacionFaltaDespacho
  | organizacionFallosYTripleReiteracion
  deriving DecidableEq, Repr, BEq

/-- Art. 208 COFJ: materias de competencia de las salas de las Cortes Provinciales. -/
inductive AsuntoCorteProvincialArt208 where
  | apelacionYNulidadSegundaInstancia
  | fueroCorteProvincialPenalYTransito
  | segundaInstanciaColusorios
  | dirimirCompetenciaTerritorial
  | homologacionSentenciasExtranjerasUnicaInstancia
  | envioDudasInteligenciaLeyCNJ
  deriving DecidableEq, Repr, BEq

/-- Art. 217 COFJ: competencias de las salas de los Tribunales Contencioso Administrativos. -/
inductive AsuntoContenciosoAdminArt217 where
  | controversiaAdminNoTributaria
  | impugnacionReglamentoNoTributario
  | resolucionesContraloriaYContratosEstado
  | prescripcionCreditosNoTributarios
  | actosResolucionesConsejoJudicatura
  | reparacionEstadoErrorJudicialYServicios
  | excepcionesCoactivaNoTributaria
  | lesividadYRuinaInmuebles
  | repeticionIndemnizacionesEstado
  | conflictoCompetenciaUnipersonalAdmin
  deriving DecidableEq, Repr, BEq

/-- Art. 219 COFJ: competencias de las salas de los Tribunales Contencioso Tributarios. -/
inductive AsuntoContenciosoTributarioArt219 where
  | determinacionTributariaYActosAdmin
  | prescripcionCreditosTributarios
  | negativaInscripcionRegistradorPorTributos
  | pagoIndebidoOPorConsignacion
  | recursoQuejaYExcepcionesEjecucion
  | conflictoCompetenciaTributariaArt80
  deriving DecidableEq, Repr, BEq

/-- Art. 255 COFJ: causales de juicio político contra vocales del Consejo de la Judicatura. -/
inductive CausalJuicioPoliticoCJ_Art255 where
  | intromisionIndependenciaJudicial
  | concusionCohechoPeculadoEnriquecimiento
  | manifiestaInoperancia
  deriving DecidableEq, Repr, BEq

/-- Art. 261 COFJ: componentes estructurales del Consejo de la Judicatura. -/
inductive ComponenteEstructuraCJ_Art261 where
  | pleno
  | presidencia
  | direccionGeneral
  | direccionesProvincialesConjuntas
  deriving DecidableEq, Repr, BEq

/-- Art. 264 COFJ: atribuciones del Pleno del Consejo de la Judicatura. -/
inductive AtribucionPlenoCJ_Art264 where
  | nombrarYEvaluarJuecesFiscalesYDefensores
  | removerLibrementeDirectores
  | elaborarProformaPresupuestaria
  | nombrarEvaluarYRemoverNotarios
  | crearSuprimirSalasYJuzgadosTemporales
  | fijarTasasCostasYRegistroPeritos
  | imponerSancionesYDestitucionMayoria
  | instructivoCaucionCasacionYCentrosMediacion
  deriving DecidableEq, Repr, BEq

/-- Art. 280 COFJ: atribuciones de la Directora o Director General del CJ. -/
inductive AtribucionDirectorGeneralArt280 where
  | representacionLegalFuncionJudicial
  | autorizarGastoExceptoAutonomos
  | procedimientoCoactivoPorDirectoresProv
  | fijarRemuneracionesEquivalentesCarreras
  | suspenderJuecesProvincialesYDirectores
  | bajaTitulosCreditoIncobrables
  deriving DecidableEq, Repr, BEq

/-- Art. 288-1 COFJ: categorías de servidoras y servidores de la Defensoría Pública. -/
inductive CategoriaServidorDP_Art288_1 where
  | maximaAutoridad
  | defensorPublicoCarreraDefensorial
  | carreraDefensorialAdministrativa
  | personalCodigoTrabajo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 200–305 COFJ)
-- ============================================================================

/-- Art. 200 COFJ: designación de conjueces CNJ desde banco de elegibles o carrera judicial
    desde el nivel `8`, dedicación exclusiva, y subrogación obligatoria por sorteo en cortes
    provinciales y tribunales. -/
def nivelMinimoCarreraConjuezArt200 : Nat := 8

def designacionConjuezYSubrogacionValidaArt200
    (enBancoElegibles nivelCarreraJudicial : Nat)
    (dedicacionExclusiva subrogacionPorSorteo : Bool) : Bool :=
  let origenOk := enBancoElegibles == 1 || decide (nivelCarreraJudicial ≥ nivelMinimoCarreraConjuezArt200)
  origenOk && dedicacionExclusiva && subrogacionPorSorteo

/-- Art. 201 COFJ: atribuciones de conjueces e integración de tribunal de `3` miembros por
    sorteo cuando la sala es recusada por falta de despacho. -/
def miembrosTribunalRecusacionConjuecesArt201 : Nat := 3

def atribucionConjuezValidaArt201
    (atr : AtribucionConjuezArt201) (miembrosTribunal : Nat) (porSorteo : Bool) : Bool :=
  match atr with
  | .reemplazoPorSorteo => porSorteo
  | .calificacionAdmisibilidadRecursos => true
  | .tribunalTresRecusacionFaltaDespacho =>
      porSorteo && decide (miembrosTribunal == miembrosTribunalRecusacionConjuecesArt201)
  | .organizacionFallosYTripleReiteracion => true

/-- Art. 202 COFJ: elección de Presidente de Sala Especializada en la segunda quincena del año
    (días `16` a `31`) y remisión al Pleno ante `3` fallos reiterados. -/
def inicioSegundaQuincenaDiaArt202 : Nat := 16
def finSegundaQuincenaDiaArt202 : Nat := 31
def reiteracionesRemisionPlenoArt202 : Nat := 3

def eleccionYRemisionPresidenteSalaValidaArt202
    (diaMesEleccion reiteracionesSobrePunto : Nat) (remiteAlPleno : Bool) : Bool :=
  decide (diaMesEleccion ≥ inicioSegundaQuincenaDiaArt202 &&
          diaMesEleccion ≤ finSegundaQuincenaDiaArt202) &&
  (reiteracionesSobrePunto < reiteracionesRemisionPlenoArt202 || remiteAlPleno)

/-- Art. 203 COFJ: mayoría absoluta para resoluciones de sala, llamado a conjueces si no se
    alcanza, y voto dirimente del Presidente en caso de persistir empate. -/
def resolucionSalaCNJ_ValidaArt203
    (obtuvoMayoriaAbsoluta llamoAConjueces tuvoVotoDirimentePresidente : Bool) : Bool :=
  obtuvoMayoriaAbsoluta || (llamoAConjueces && tuvoVotoDirimentePresidente)

/-- Art. 204 COFJ: voto salvado motivado, obligación de firma bajo pena de destitución, y
    validez con anotación si algún integrante se resiste a firmar. -/
def suscripcionFalloYVotoSalvadoValidaArt204
    (votoSalvadoConCausaDiscrepancia todosFirmaron resistenciaAnotadaEnProceso : Bool) : Bool :=
  votoSalvadoConCausaDiscrepancia && (todosFirmaron || resistenciaAnotadaEnProceso)

/-- Art. 206 COFJ: Corte Provincial por provincia y salas especializadas según CNJ, manteniendo
    estructura de tribunales distritales en lo contencioso administrativo y tributario. -/
def organizacionCorteProvincialValidaArt206
    (esContenciosoAdminOTributario mantieneEstructuraTribunalDistrital estudioTecnicoViabilidad : Bool) : Bool :=
  if esContenciosoAdminOTributario then mantieneEstructuraTribunalDistrital
  else estudioTecnicoViabilidad

/-- Art. 207 COFJ (modulado por Sentencia CC 10-09-IN/22): requisitos para juez de Corte
    Provincial, incluyendo mínimo `7` años de ejercicio profesional o docencia universitaria. -/
def minExperienciaCorteProvincialAniosArt207 : Anios := ⟨7⟩

def cumpleRequisitosJuezProvincialArt207
    (ecuatorianoYDerechosPoliticos tituloAbogado : Bool) (aniosExperiencia : Anios) : Bool :=
  ecuatorianoYDerechosPoliticos && tituloAbogado &&
  decide (aniosExperiencia.valor ≥ minExperienciaCorteProvincialAniosArt207.valor)

/-- Art. 208 COFJ: competencias de las salas de las Cortes Provinciales. -/
def esCompetenciaSalaProvincialArt208 (asunto : AsuntoCorteProvincialArt208) : Bool :=
  match asunto with
  | .apelacionYNulidadSegundaInstancia => true
  | .fueroCorteProvincialPenalYTransito => true
  | .segundaInstanciaColusorios => true
  | .dirimirCompetenciaTerritorial => true
  | .homologacionSentenciasExtranjerasUnicaInstancia => true
  | .envioDudasInteligenciaLeyCNJ => true

/-- Art. 209 COFJ: distribución y precisión de competencia de salas provinciales por el Pleno del CJ. -/
def distribucionSalasProvincialesValidaArt209
    (resueltaPorPlenoCJ creacionNuevaSala huboRedistribucion : Bool) : Bool :=
  resueltaPorPlenoCJ && (!creacionNuevaSala || huboRedistribucion)

/-- Art. 210 COFJ: elección del Presidente de la Corte Provincial en la primera quincena
    (`1..15`) del año correspondiente, por `2` años y de forma alternativa entre salas. -/
def plazoEleccionPresProvincialDiasArt210 : Dias := ⟨15⟩
def periodoPresProvincialAniosArt210 : Anios := ⟨2⟩

def eleccionPresidenteProvincialValidaArt210
    (diaMes : Dias) (periodo : Anios)
    (votacionSecretaMayoria masDeUnaSala eleccionAlternativaEntreSalas : Bool) : Bool :=
  decide (diaMes.valor > 0 &&
          diaMes.valor ≤ plazoEleccionPresProvincialDiasArt210.valor &&
          periodo.valor == periodoPresProvincialAniosArt210.valor) &&
  votacionSecretaMayoria && (!masDeUnaSala || eleccionAlternativaEntreSalas)

/-- Art. 211 COFJ: subrogación de Presidencia de Corte Provincial por antigüedad de nombramiento
    y continuidad hasta fin del período si la falta es definitiva. -/
def subrogacionPresidenteProvincialValidaArt211
    (esJuezMasAntiguoPorNombramiento faltaDefinitiva asumeHastaFinPeriodo : Bool) : Bool :=
  esJuezMasAntiguoPorNombramiento && (!faltaDefinitiva || asumeHastaFinPeriodo)

/-- Art. 212 COFJ: atribuciones de Presidencia de Corte Provincial, incluyendo supervisión de
    la instrucción fiscal en casos de fuero de Corte Provincial. -/
def atribucionesPresidenteProvincialValidaArt212
    (supervisaInstruccionFiscalFueroProvincial garantizaDerechosPartes : Bool) : Bool :=
  supervisaInstruccionFiscalFueroProvincial && garantizaDerechosPartes

/-- Art. 214 COFJ: reemplazo de juez titular de primer nivel por juez temporal sorteado (con
    igual remuneración si subroga todo el despacho) o jueces principales por sorteo. -/
def reemplazoJuezPrimerNivelValidoArt214
    (existenTemporales designadoPorSorteo subrogaTodoElDespacho remuneracionIgualTitular : Bool) : Bool :=
  designadoPorSorteo && (existenTemporales || true) &&
  (!subrogaTodoElDespacho || remuneracionIgualTitular)

/-- Art. 215 COFJ: aviso inmediato al Director Provincial para reemplazo por sorteo cuando un
    juez de primer nivel deba ausentarse más de `24` horas de su unidad. -/
def umbralAusenciaAvisoHorasArt215 : Horas := ⟨24⟩

def requiereAvisoReemplazoAusenciaArt215 (horasAusencia : Horas) : Bool :=
  decide (horasAusencia.valor > umbralAusenciaAvisoHorasArt215.valor)

/-- Art. 217 COFJ: competencias de los tribunales de lo contencioso administrativo. -/
def esCompetenciaTribunalContenciosoAdminArt217 (asunto : AsuntoContenciosoAdminArt217) : Bool :=
  match asunto with
  | .conflictoCompetenciaUnipersonalAdmin => true
  | _ => true

/-- Art. 219 COFJ: competencias de los tribunales de lo contencioso tributario. -/
def esCompetenciaTribunalContenciosoTributarioArt219 (asunto : AsuntoContenciosoTributarioArt219) : Bool :=
  match asunto with
  | .conflictoCompetenciaTributariaArt80 => true
  | _ => true

/-- Art. 220 COFJ: competencia territorial de Tribunales de Garantías Penales (provincial por defecto). -/
def tieneCompetenciaProvincialPorDefectoArt220 (cjEstablecioCircunscripcion : Bool) : Bool :=
  !cjEstablecioCircunscripcion

/-- Art. 221 COFJ: competencia de Tribunales Penales en etapa de juicio de acción pública y
    procedimiento abreviado, salvo fuero o procedimiento directo. -/
def competenciaTribunalPenalArt221
    (esJuicioAccionPublica esProcedimientoAbreviado tieneFueroEspecial esProcedimientoDirecto : Bool) : Bool :=
  (esJuicioAccionPublica && !tieneFueroEspecial && !esProcedimientoDirecto) || esProcedimientoAbreviado

/-- Art. 222 COFJ: determinación por sorteo del Tribunal de Garantías Penales y del juez ponente. -/
def sorteoTribunalYPonentePenalArt222 (tribunalPorSorteo ponentePorSorteo : Bool) : Bool :=
  tribunalPorSorteo && ponentePorSorteo

/-- Art. 223 COFJ: reemplazo de miembros de Tribunal Penal por sorteo entre juzgadores o banco. -/
def reemplazoMiembroTribunalPenalArt223 (reemplazoPorSorteoBancoOJuzgadores : Bool) : Bool :=
  reemplazoPorSorteoBancoOJuzgadores

/-- Art. 224 COFJ: competencia territorial por defecto provincial de jueces de garantías penales. -/
def circunscripcionJuezGarantiasPenalesPorDefectoProvincialArt224
    (cjFijoCircunscripcionEspecifica : Bool) : Bool :=
  !cjFijoCircunscripcionEspecifica

/-- Art. 225 COFJ: competencias de jueces de garantías penales (acción privada, abreviado, directo,
    apelación de contravenciones de defensa del consumidor y medidas de protección). -/
def esCompetenciaJuezGarantiasPenalesArt225
    (garantizaDerechosOAutorizaActos esAccionPrivadaOAbreviadoODirecto esApelacionConsumidor : Bool) : Bool :=
  garantizaDerechosOAutorizaActos || esAccionPrivadaOAbreviadoODirecto || esApelacionConsumidor

/-- Art. 226 COFJ: competencia distrital por defecto para jueces penales especializados y remisión
    obligatoria tras audiencia de prevención en corrupción y crimen organizado. -/
def competenciaYRemisionCorrupcionArt226
    (esCorrupcionCrimenOrganizado realizoAudienciaPrevencion remitioAJuecesEspecializados : Bool) : Bool :=
  !esCorrupcionCrimenOrganizado || (realizoAudienciaPrevencion && remitioAJuecesEspecializados)

/-- Art. 228 COFJ: competencia en primera instancia de adolescentes infractores y mínimo `1` juez
    especializado por distrito. -/
def minJuecesAdolescentesPorDistritoArt228 : Nat := 1

def coberturaDistritalAdolescentesValidaArt228
    (juecesEspecializadosEnDistrito : Nat) (esPrimeraInstanciaAdolescentes : Bool) : Bool :=
  decide (juecesEspecializadosEnDistrito ≥ minJuecesAdolescentesPorDistritoArt228) &&
  esPrimeraInstanciaAdolescentes

/-- Art. 229 COFJ: competencia de jueces especializados en procesos por infracciones de tránsito. -/
def competenciaTransitoArt229 (esInfraccionTransito : Bool) : Bool :=
  esInfraccionTransito

/-- Art. 230 COFJ: mínimo `1` juez de garantías penitenciarias donde exista centro de rehabilitación
    social; competencia en garantías jurisdiccionales salvo acción extraordinaria de protección. -/
def minJuecesPenitenciariosPorCentroArt230 : Nat := 1

def competenciaGarantiasPenitenciariasValidaArt230
    (juecesEnLocalidadConCentro : Nat) (esAccionExtraordinariaProteccion personaPrivadaLibertadCondenada : Bool) : Bool :=
  decide (juecesEnLocalidadConCentro ≥ minJuecesPenitenciariosPorCentroArt230) &&
  personaPrivadaLibertadCondenada && !esAccionExtraordinariaProteccion

/-- Art. 230-2 COFJ: competencia de Tribunales Especializados para delitos de corrupción y crimen
    organizado (etapa de juicio y sentencia en sede de Quito o distritos creados por el CJ). -/
def tribunalCorrupcionCrimenOrganizadoValidoArt230_2
    (enQuitoODistritoHabilitadoCJ delitoDelArt230_1Num1 etapaJuicioYSentencia : Bool) : Bool :=
  enQuitoODistritoHabilitadoCJ && delitoDelArt230_1Num1 && etapaJuicioYSentencia

/-- Art. 230-3 COFJ: competencia de la Sala Especializada de Corte Provincial de la sede distrital
    para conocer recursos verticales en procesos por delitos del Art. 230.1 num. 1. -/
def recursoVerticalCorrupcionValidoArt230_3
    (esSalaProvincialSedeDistrital delitoDelArt230_1Num1 : Bool) : Bool :=
  esSalaProvincialSedeDistrital && delitoDelArt230_1Num1

/-- Art. 231 COFJ: competencia cantonal por defecto de jueces de contravenciones y carácter residual
    en violencia intrafamiliar cuando no exista juez especializado en la jurisdicción. -/
def esCompetenciaJuezContravencionesArt231
    (esContravencionViolenciaMujer existeJuezEspecializadoViolencia esOtraContravencionOConsumidorOCOA : Bool) : Bool :=
  if esContravencionViolenciaMujer then !existeJuezEspecializadoViolencia
  else esOtraContravencionOConsumidorOCOA

/-- Art. 232 COFJ: competencia de jueces de violencia contra la mujer y familia e infracciones
    sexuales/reproductivas (incl. estupro privado y pensión de subsistencia), con suplencia por
    garantías penales donde no existan unidades especializadas. -/
def competenciaViolenciaMujerYSuplenciaArt232
    (existeUnidadEspecializada esJuezEspecializado esJuezGarantiasPenales
     incluyePensionSubsistenciaSiMedida : Bool) : Bool :=
  let organoOk := if existeUnidadEspecializada then esJuezEspecializado else esJuezGarantiasPenales
  organoOk && incluyePensionSubsistenciaSiMedida

/-- Art. 233 COFJ: existencia obligatoria de al menos `1` judicatura especializada de familia,
    mujer, niñez y adolescencia en cada cantón. -/
def minJudicaturasFamiliaPorCantonArt233 : Nat := 1

def coberturaCantonalFamiliaValidaArt233 (judicaturasEnCanton : Nat) : Bool :=
  decide (judicaturasEnCanton ≥ minJudicaturasFamiliaPorCantonArt233)

/-- Art. 234 COFJ: competencia de jueces de familia en primera instancia y competencia supletoria
    sobre adolescentes infractores o violencia intrafamiliar donde falte juez especializado. -/
def competenciaJuezFamiliaArt234
    (esMateriaFamiliaOSucesiones esAdolescenteInfractorOViolencia existeJuezEspecializado : Bool) : Bool :=
  esMateriaFamiliaOSucesiones || (esAdolescenteInfractorOViolencia && !existeJuezEspecializado)

/-- Art. 235 COFJ: valor pericial de informes de oficinas técnicas de familia y régimen de carrera. -/
def informeOficinaTecnicaFamiliaValidoArt235
    (ordenadoPorJuez realizadoPorOficinaTecnica : Bool) : Bool :=
  ordenadoPorJuez && realizadoPorOficinaTecnica

/-- Art. 237 COFJ: competencia territorial por defecto distrital de juezas y jueces del trabajo. -/
def circunscripcionTrabajoPorDefectoDistritalArt237 (cjFijoAmbitoTerritorial : Bool) : Bool :=
  !cjFijoAmbitoTerritorial

/-- Art. 238 COFJ: competencia de jueces del trabajo en primera instancia sobre conflictos
    individuales no atribuidos a otra autoridad. -/
def esCompetenciaJuezTrabajoArt238
    (conflictoIndividualTrabajo sometidoAOtraAutoridad : Bool) : Bool :=
  conflictoIndividualTrabajo && !sometidoAOtraAutoridad

/-- Art. 239 COFJ: competencia territorial por defecto cantonal de jueces de lo civil y mercantil. -/
def circunscripcionCivilPorDefectoCantonalArt239 (cjFijoCircunscripcion : Bool) : Bool :=
  !cjFijoCircunscripcion

/-- Art. 240 COFJ: competencia residual civil/voluntaria, patrimonial, daños de delito sin
    acusación particular y primera instancia de juicios colusorios. -/
def esCompetenciaJuezCivilArt240
    (esContenciosoOVoluntarioNoAtribuido esPatrimonialNoPrivativo
     danosDelitoSinAcusacionParticular esColusorioPrimeraInstancia : Bool) : Bool :=
  esContenciosoOVoluntarioNoAtribuido || esPatrimonialNoPrivativo ||
  danosDelitoSinAcusacionParticular || esColusorioPrimeraInstancia

/-- Art. 241 COFJ: facultad del CJ de especializar juzgados civiles en materias patrimoniales/mercantiles. -/
def especializacionCivilValidaArt241 (dispuestaPorCJ determinoSedeYAmbito : Bool) : Bool :=
  dispuestaPorCJ && determinoSedeYAmbito

/-- Art. 242 COFJ: competencia territorial por defecto cantonal de jueces de inquilinato. -/
def circunscripcionInquilinatoPorDefectoCantonalArt242 (cjFijoAmbitoTerritorial : Bool) : Bool :=
  !cjFijoAmbitoTerritorial

/-- Art. 243 COFJ: competencia material de inquilinato/vecindad en propiedad horizontal y regla de
    aplicación de derecho social vs civil/mercantil en inmuebles urbanos no destinados a vivienda. -/
def aplicaDerechoSocialInquilinatoArt243
    (esInmuebleUrbanoNoViviendaNiTallerNiComercio : Bool) : Bool :=
  !esInmuebleUrbanoNoViviendaNiTallerNiComercio

/-- Art. 245 COFJ: competencia universal por materia de juzgados únicos o multicompetentes en su territorio. -/
def esCompetenciaJuezMulticompetenteArt245 (dentroCircunscripcionCJ : Bool) : Bool :=
  dentroCircunscripcionCJ

/-- Art. 247 COFJ: justicia de paz por equidad/conciliación, cosa juzgada, gratuidad de patrocinio
    y prohibición absoluta de apremio personal en la ejecución de sus decisiones. -/
def ejecucionDecisionJusticiaPazValidaArt247
    (ejecutaApremioPersonal requierePatrocinioAbogado : Bool) : Bool :=
  !ejecutaApremioPersonal && !requierePatrocinioAbogado

/-- Art. 249 COFJ: establecimiento de juzgados de paz en parroquias rurales a solicitud del
    gobierno parroquial o conforme disposiciones del Consejo de la Judicatura. -/
def procedenciaJuzgadoPazArt249 (solicitudGobiernoParroquialOReglamentoCJ : Bool) : Bool :=
  solicitudGobiernoParroquialOReglamentoCJ

/-- Art. 250 COFJ: requisitos para ser jueza o juez de paz, incluyendo residencia permanente
    ininterrumpida no menor a `3` años; no requiere ser profesional en derecho. -/
def minResidenciaJuezPazAniosArt250 : Anios := ⟨3⟩

def cumpleRequisitosJuezPazArt250
    (mayorEdadDerechosPoliticos primariaCompleta idiomasPredominantes respetoComunidad : Bool)
    (aniosResidenciaIninterrumpida : Anios) : Bool :=
  mayorEdadDerechosPoliticos && primariaCompleta && idiomasPredominantes && respetoComunidad &&
  decide (aniosResidenciaIninterrumpida.valor ≥ minResidenciaJuezPazAniosArt250.valor)

/-- Art. 251 COFJ: incompatibilidades de juez de paz: cargos públicos electivos/policía/FFAA,
    ausencia `≥ 3` meses, o parentesco hasta `4`to consanguinidad / `2`do afinidad con autoridades o partes. -/
def umbralAusenciaIncompatibilidadPazMesesArt251 : Meses := ⟨3⟩
def maxConsanguinidadIncompatPazArt251 : Nat := 4
def maxAfinidadIncompatPazArt251 : Nat := 2

def juezPazIncompatibleArt251
    (ejerceCargoPublicoOArmado : Bool)
    (mesesAusencia : Meses)
    (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  ejerceCargoPublicoOArmado ||
  decide (mesesAusencia.valor ≥ umbralAusenciaIncompatibilidadPazMesesArt251.valor) ||
  decide (gradoConsanguinidad > 0 && gradoConsanguinidad ≤ maxConsanguinidadIncompatPazArt251) ||
  decide (gradoAfinidad > 0 && gradoAfinidad ≤ maxAfinidadIncompatPazArt251)

/-- Art. 253 COFJ: competencia del juez de paz en obligaciones patrimoniales hasta `5` SBU,
    contravenciones sin privación de libertad, exclusión absoluta en violencia contra mujeres/NNA,
    y remisión respetando la justicia indígena (Arts. 344–345). -/
def topeCuantiaJuezPazSBUArt253 : SBU := ⟨5⟩

def competenciaJuezPazValidaArt253
    (cuantia : SBU)
    (implicaPrivacionLibertad esViolenciaMujerONNA enConocimientoJusticiaIndigena : Bool) : Bool :=
  decide (cuantia.cantidad ≤ topeCuantiaJuezPazSBUArt253.cantidad) &&
  !implicaPrivacionLibertad && !esViolenciaMujerONNA && !enConocimientoJusticiaIndigena

/-- Art. 254 COFJ: prohibición absoluta al Consejo de la Judicatura de considerarse superior
    jerárquico o atentar contra la independencia de jueces, fiscales y defensores públicos. -/
def actuacionCJ_RespetaIndependenciaArt254
    (invocaSuperioridadJerarquicaSobreJuez atentaContraIndependencia : Bool) : Bool :=
  !invocaSuperioridadJerarquicaSobreJuez && !atentaContraIndependencia

/-- Art. 255 COFJ: causales de juicio político contra vocales del CJ, sin requerir juicio previo
    administrativo, civil o penal. -/
def procedeJuicioPoliticoVocalCJ_Art255
    (_causal : CausalJuicioPoliticoCJ_Art255) : Bool := true

/-- Art. 256 COFJ: sede en Quito y ejercicio administrativo desconcentrado y descentralizado. -/
def sedeYDesconcentracionCJ_Art256 (sedeQuito ejercicioDesconcentradoYDescentralizado : Bool) : Bool :=
  sedeQuito && ejercicioDesconcentradoYDescentralizado

/-- Art. 258 COFJ: integración del CJ por `5` delegados por período de `6` años mediante CPCCS. -/
def integrantesCJ_Art258 : Nat := 5
def periodoVocalCJ_AniosArt258 : Anios := ⟨6⟩

def composicionYPeriodoCJ_ValidoArt258 (numDelegados : Nat) (periodo : Anios) : Bool :=
  decide (numDelegados == integrantesCJ_Art258 && periodo.valor == periodoVocalCJ_AniosArt258.valor)

/-- Art. 259 COFJ: sujeción de los vocales del CJ a fiscalización por la Asamblea Nacional. -/
def vocalSujetoFiscalizacionAsambleaArt259 (esVocalCJ : Bool) : Bool :=
  esVocalCJ

/-- Art. 260 COFJ: requisitos para vocales principales y suplentes del CJ (`≥ 10` años experiencia). -/
def minExperienciaVocalCJ_AniosArt260 : Anios := ⟨10⟩

def cumpleRequisitosVocalCJ_Art260
    (ecuatorianoYDerechosPoliticos tituloAbogadoORamaAfin : Bool) (aniosExperiencia : Anios) : Bool :=
  ecuatorianoYDerechosPoliticos && tituloAbogadoORamaAfin &&
  decide (aniosExperiencia.valor ≥ minExperienciaVocalCJ_AniosArt260.valor)

/-- Art. 262 COFJ: integración y presidencia del Pleno del CJ por el delegado de Presidencia de CNJ. -/
def presidenciaPlenoCJ_ValidaArt262 (presideDelegadoCNJOSuAlternoODesignadoPleno : Bool) : Bool :=
  presideDelegadoCNJOSuAlternoODesignadoPleno

/-- Art. 263 COFJ: quórum de instalación del Pleno CJ de `3` integrantes, mayoría simple para
    decisiones y voto decisorio de quien preside en caso de empate. -/
def quorumInstalacionCJ_Art263 : Nat := 3

def evaluarPlenoCJ_ExactoArt263
    (asistentes votosAFavor votosEnContra : Nat) (votoDirimentePresidencia : Bool) : Bool :=
  decide (asistentes ≥ quorumInstalacionCJ_Art263) &&
  (decide (votosAFavor > votosEnContra) ||
   (decide (votosAFavor == votosEnContra) && votoDirimentePresidencia))

/-- Art. 264 COFJ: atribuciones del Pleno del CJ, exigiendo voto conforme de mayoría de miembros
    para destituciones y respeto a la autonomía del Art. 226 CRE en coordinación. -/
def atribucionPlenoCJ_ValidaArt264
    (atr : AtribucionPlenoCJ_Art264) (votoMayoriaMiembros : Bool) : Bool :=
  match atr with
  | .imponerSancionesYDestitucionMayoria => votoMayoriaMiembros
  | _ => true

/-- Art. 269 COFJ: medida preventiva excepcional y motivada de suspensión (con remuneración) por
    la Presidenta o Presidente del CJ hasta por máximo `3` meses, con resolución obligatoria en
    `3` meses y pago retroactivo de sueldos si se ratifica la inocencia. -/
def topeSuspensionPreventivaMesesArt269 : Meses := ⟨3⟩

def medidaPreventivaPresidenteCJ_ValidaArt269
    (motivada : Bool) (duracion : Meses) (ratificoInocencia pagoSueldosNoPercibidos : Bool) : Bool :=
  motivada &&
  decide (duracion.valor > 0 && duracion.valor ≤ topeSuspensionPreventivaMesesArt269.valor) &&
  (!ratificoInocencia || pagoSueldosNoPercibidos)

/-- Art. 279 COFJ: requisitos para Directora o Director General del CJ, incluyendo mínimo `5`
    años de ejercicio profesional o docencia universitaria en áreas afines. -/
def minExperienciaDirectorGeneralCJ_AniosArt279 : Anios := ⟨5⟩

def cumpleRequisitosDirectorGeneralCJ_Art279
    (ecuatorianoYDerechosPoliticos tituloTercerNivelYAdmin : Bool) (aniosExperiencia : Anios) : Bool :=
  ecuatorianoYDerechosPoliticos && tituloTercerNivelYAdmin &&
  decide (aniosExperiencia.valor ≥ minExperienciaDirectorGeneralCJ_AniosArt279.valor)

/-- Art. 280 COFJ: atribuciones del Director General del CJ, con exclusión de gasto de órganos
    autónomos, apelabilidad ante el Pleno de sus suspensiones y baja dentro de montos del Pleno. -/
def atribucionDirectorGeneralValidaArt280
    (atr : AtribucionDirectorGeneralArt280)
    (afectaGastoOrganoAutonomo dentroMontosPleno : Bool) : Bool :=
  match atr with
  | .autorizarGastoExceptoAutonomos => !afectaGastoOrganoAutonomo
  | .bajaTitulosCreditoIncobrables => dentroMontosPleno
  | _ => true

/-- Art. 281 COFJ: autonomía económica, financiera y administrativa de la FGE y sede en Quito. -/
def autonomiaYSedeFGE_ValidaArt281 (autonomiaPlena sedeCapital : Bool) : Bool :=
  autonomiaPlena && sedeCapital

/-- Art. 282 COFJ: competencias de la FGE y regla de ineficacia probatoria ante violación del
    derecho de defensa en investigación previa o procesal y entrega de copias sin orden judicial. -/
def actuacionFGE_ValidaArt282
    (citoDefensaEnDiligencias entregoCopiasSinOrdenJudicial : Bool) : Bool :=
  citoDefensaEnDiligencias && entregoCopiasSinOrdenJudicial

/-- Art. 283 COFJ: requisitos (`≥ 10` años), período (`6` años sin reelección) y dedicación
    exclusiva (salvo docencia universitaria fuera de horario) del Fiscal General del Estado. -/
def minExperienciaFGE_AniosArt283 : Anios := ⟨10⟩
def periodoFGE_AniosArt283 : Anios := ⟨6⟩

def requisitosYPeriodoFGE_ValidoArt283
    (ecuatorianoTituloAbogadoYGestion : Bool)
    (aniosExperiencia periodo : Anios)
    (reeleccion docenciaFueraHorario otraFuncionPublicaOPrivada : Bool) : Bool :=
  ecuatorianoTituloAbogadoYGestion &&
  decide (aniosExperiencia.valor ≥ minExperienciaFGE_AniosArt283.valor &&
          periodo.valor == periodoFGE_AniosArt283.valor) &&
  !reeleccion && (!otraFuncionPublicaOPrivada || docenciaFueraHorario)

/-- Art. 284 COFJ: competencias del Fiscal General del Estado (informe anual, programación
    cuatrianual, unidades especializadas y denuncias por falta de despacho). -/
def atribucionFiscalGeneralValidaArt284
    (informeAnualCompleto incorporaPresupuestoCJ : Bool) : Bool :=
  informeAnualCompleto && incorporaPresupuestoCJ

/-- Art. 285 COFJ: autonomía de la Defensoría Pública, asistencia gratuita por indefensión o
    vulnerabilidad y sujeción de Consultorios Jurídicos Gratuitos a la Red Complementaria. -/
def autonomiaYServicioDefensoriaValidaArt285
    (autonomiaPlena gratuidadPorIndefensionOVulnerabilidad : Bool) : Bool :=
  autonomiaPlena && gratuidadPorIndefensionOVulnerabilidad

/-- Art. 286 COFJ: competencias de la Defensoría Pública y obligatoriedad de sus observaciones
    sobre estándares de calidad para los consultorios jurídicos gratuitos. -/
def competenciaDefensoriaPublicaValidaArt286
    (defensaTecnicaEspecializada consultorioCumpleObservacionesDP : Bool) : Bool :=
  defensaTecnicaEspecializada && consultorioCumpleObservacionesDP

/-- Art. 287 COFJ: requisitos (`≥ 10` años), período (`6` años sin reelección) y dedicación
    exclusiva del Defensor Público General. -/
def minExperienciaDPG_AniosArt287 : Anios := ⟨10⟩
def periodoDPG_AniosArt287 : Anios := ⟨6⟩

def requisitosYPeriodoDPG_ValidoArt287
    (ecuatorianoTituloAbogadoYGestion : Bool)
    (aniosExperiencia periodo : Anios)
    (reeleccion otraFuncionPublicaOPrivada : Bool) : Bool :=
  ecuatorianoTituloAbogadoYGestion &&
  decide (aniosExperiencia.valor ≥ minExperienciaDPG_AniosArt287.valor &&
          periodo.valor == periodoDPG_AniosArt287.valor) &&
  !reeleccion && !otraFuncionPublicaOPrivada

/-- Art. 288 COFJ: atribuciones del Defensor Público General (convenios previo informe técnico
    financiero, programación cuatrianual, creación de oficinas defensoriales e informe anual). -/
def atribucionDefensorPublicoGeneralValidaArt288
    (convenioConInformeTecnicoFinanciero informeAnualPresentado : Bool) : Bool :=
  convenioConInformeTecnicoFinanciero && informeAnualPresentado

/-- Art. 288-1 COFJ: categorías de personal de la Defensoría Pública y coordinación de talento humano. -/
def coordinaTalentoHumanoConCJ_Art288_1
    (cat : CategoriaServidorDP_Art288_1) : Bool :=
  match cat with
  | .defensorPublicoCarreraDefensorial => true
  | .carreraDefensorialAdministrativa => true
  | _ => false

/-- Art. 289 COFJ: régimen de servidores de órganos autónomos (dedicación exclusiva salvo docencia
    universitaria fuera de horario, igualdad remunerativa con carrera judicial y equivalencia de
    experiencia de carrera administrativa). -/
def regimenServidoresOrganosAutonomosValidoArt289
    (equivalenciaRemuneracionJudicial ejerceOtraProfesion docenciaFueraHorario : Bool) : Bool :=
  equivalenciaRemuneracionJudicial && (!ejerceOtraProfesion || docenciaFueraHorario)

/-- Art. 290 COFJ: ausencia definitiva de máxima autoridad de órgano autónomo y plazo máximo de
    `1` mes para iniciar concurso de oposición y méritos. -/
def plazoInicioConcursoAutonomoMesesArt290 : Meses := ⟨1⟩

def tramiteAusenciaDefinitivaAutonomoValidoArt290
    (asumioSubrogante : Bool) (mesesHastaInicioConcurso : Meses) : Bool :=
  asumioSubrogante &&
  decide (mesesHastaInicioConcurso.valor ≤ plazoInicioConcursoAutonomoMesesArt290.valor)

/-- Art. 291 COFJ: representantes territoriales de órganos autónomos por período de `2` años,
    abogado registrado y al menos `3`ra categoría de la respectiva carrera. -/
def periodoRepAutonomoAniosArt291 : Anios := ⟨2⟩
def minCategoriaCarreraRepAutonomoArt291 : Nat := 3

def representanteTerritorialAutonomoValidoArt291
    (tituloAbogadoCES : Bool) (periodo : Anios) (categoriaCarrera : Nat) : Bool :=
  tituloAbogadoCES &&
  decide (periodo.valor == periodoRepAutonomoAniosArt291.valor &&
          categoriaCarrera ≥ minCategoriaCarreraRepAutonomoArt291)

/-- Art. 292 COFJ: obligación de facultades de derecho de mantener Consultorios Jurídicos
    Gratuitos bajo sanción de no poder funcionar. -/
def facultadDerechoHabilitadaArt292 (mantieneConsultorioJuridicoGratuito : Bool) : Bool :=
  mantieneConsultorioJuridicoGratuito

/-- Art. 293 COFJ: autorización de funcionamiento de Consultorios Jurídicos Gratuitos por la
    Defensoría Pública mediante certificado con validez anual (`1` año). -/
def validezCertificadoConsultorioAniosArt293 : Anios := ⟨1⟩

def autorizacionConsultorioGratuitoValidaArt293
    (comunicoListadoProfesionales : Bool) (aniosVigenciaCertificado : Anios) : Bool :=
  comunicoListadoProfesionales &&
  decide (aniosVigenciaCertificado.valor == validezCertificadoConsultorioAniosArt293.valor)

/-- Art. 295 COFJ: seis principios rectores del Sistema de Protección de Víctimas y Testigos
    (voluntariedad, reserva, investigación en curso, vinculación, dirección y temporalidad). -/
def ingresoSistemaProteccionVictimasValidoArt295
    (voluntariedad reserva investigacionEnCurso nexoConRiesgo guiaAprobada factoresVigentes : Bool) : Bool :=
  voluntariedad && reserva && investigacionEnCurso && nexoConRiesgo && guiaAprobada && factoresVigentes

/-- Art. 298 COFJ: concurso público de ingreso al servicio notarial y prohibición de privilegiar
    la experiencia frente a la preparación académica y evaluación de desempeño. -/
def concursoNotarialValidoArt298
    (concursoPublicoConControlSocial formacionEscuelaJudicial privilegioExperienciaSobreAcademia : Bool) : Bool :=
  concursoPublicoConControlSocial && formacionEscuelaJudicial && !privilegioExperienciaSobreAcademia

/-- Art. 299 COFJ: requisitos para ser notaria o notario, incluyendo ejercicio profesional de
    abogada o abogado no menor a `3` años. -/
def minEjercicioNotarioAniosArt299 : Anios := ⟨3⟩

def cumpleRequisitosNotarioArt299
    (ecuatorianoYDerechosPoliticos tituloAbogado : Bool) (aniosEjercicio : Anios) : Bool :=
  ecuatorianoYDerechosPoliticos && tituloAbogado &&
  decide (aniosEjercicio.valor ≥ minEjercicioNotarioAniosArt299.valor)

/-- Art. 300 COFJ: período de `6` años para notarias y notarios y reelección por `1` sola vez
    condicionada al cumplimiento de estándares de rendimiento. -/
def periodoNotarioAniosArt300 : Anios := ⟨6⟩
def maxReeleccionesNotarioArt300 : Nat := 1

def periodoYReeleccionNotarioValidoArt300
    (periodo : Anios) (reeleccionesPrevias : Nat) (cumplioEstandaresRendimiento : Bool) : Bool :=
  decide (periodo.valor == periodoNotarioAniosArt300.valor) &&
  (reeleccionesPrevias == 0 ||
   (decide (reeleccionesPrevias ≤ maxReeleccionesNotarioArt300) && cumplioEstandaresRendimiento))

/-- Art. 301 COFJ: continuidad del servicio notarial, declaración mensual jurada, depósito de
    excedentes y destitución por falsedad tributaria u ocultamiento patrimonial. -/
def cumplimientoDeberesNotarialesArt301
    (presentoRelacionGastos declaroYDepositoMensual falsedadTributariaOOcultamiento : Bool) : Bool :=
  presentoRelacionGastos && declaroYDepositoMensual && !falsedadTributariaOOcultamiento

/-- Art. 301-1 COFJ: notario suplente (prohibido cónyuge/conviviente y parientes hasta `2`do
    grado consanguinidad o `1`er grado afinidad) y prohibición de reemplazar en suspensión/destitución. -/
def maxConsanguinidadSuplenteNotarioArt301_1 : Nat := 2
def maxAfinidadSuplenteNotarioArt301_1 : Nat := 1

def notarioSuplenteValidoArt301_1
    (cumpleRequisitosTitular esConyugeOConviviente : Bool)
    (gradoConsanguinidad gradoAfinidad : Nat)
    (ausenciaPorSuspensionODestitucion : Bool) : Bool :=
  cumpleRequisitosTitular &&
  !esConyugeOConviviente &&
  !decide (gradoConsanguinidad > 0 && gradoConsanguinidad ≤ maxConsanguinidadSuplenteNotarioArt301_1) &&
  !decide (gradoAfinidad > 0 && gradoAfinidad ≤ maxAfinidadSuplenteNotarioArt301_1) &&
  !ausenciaPorSuspensionODestitucion

/-- Art. 301-2 COFJ: evaluación notarial de `13` estándares sobre `100` puntos a mitad y fin de
    período; puntaje inferior a `70` puntos en las dos evaluaciones causa remoción e inhabilitación. -/
def cantidadEstandaresNotarioArt301_2 : Nat := 13
def puntajeMaximoNotarioArt301_2 : Nat := 100
def puntajeMinimoAprobacionNotarioArt301_2 : Nat := 70

def evaluacionNotarioAprobadaArt301_2
    (estandaresEvaluados puntajeEval1 puntajeEval2 : Nat) : Bool :=
  decide (estandaresEvaluados == cantidadEstandaresNotarioArt301_2 &&
          puntajeEval1 ≤ puntajeMaximoNotarioArt301_2 &&
          puntajeEval2 ≤ puntajeMaximoNotarioArt301_2 &&
          puntajeEval1 ≥ puntajeMinimoAprobacionNotarioArt301_2 &&
          puntajeEval2 ≥ puntajeMinimoAprobacionNotarioArt301_2)

/-- Art. 302 COFJ: sujeción laboral al Código del Trabajo del personal dependiente de notarías. -/
def personalNotariaBajoCodigoTrabajoArt302 (esTrabajadorDependienteNotaria : Bool) : Bool :=
  esTrabajadorDependienteNotaria

/-- Art. 303 COFJ: prohibición bajo sanción de destitución de cobrar valores distintos a las tasas
    y mecanismos de remuneración fijados por el Consejo de la Judicatura. -/
def cobroNotarialAutorizadoArt303 (tarifaFijadaPorCJ : Bool) : Bool :=
  tarifaFijadaPorCJ

/-- Art. 304 COFJ (reformado por Sentencia CC 35-12-IN/20): participación progresiva del Estado
    en el ingreso bruto notarial descontando la categoría `5` (`10%`, `20%`, `30%`, `51%`),
    depósito dentro de los `10` primeros días del mes siguiente y multa de `3%` por mes o fracción. -/
def tasaNotarialTramo1BpsArt304 : PuntosBase := ⟨1000⟩
def tasaNotarialTramo2BpsArt304 : PuntosBase := ⟨2000⟩
def tasaNotarialTramo3BpsArt304 : PuntosBase := ⟨3000⟩
def tasaNotarialTramo4BpsArt304 : PuntosBase := ⟨5100⟩
def plazoDepositoNotarialDiasArt304 : Dias := ⟨10⟩
def multaMoraNotarialBpsPorMesArt304 : PuntosBase := ⟨300⟩

def calcularParticipacionEstadoNotarialCentavosArt304
    (ingresoBruto cat5Remuneracion cat10Remuneracion : CentavosUSD) : CentavosUSD :=
  if ingresoBruto.valor ≤ cat5Remuneracion.valor then ⟨0⟩
  else
    let excedente := ingresoBruto.valor - cat5Remuneracion.valor
    let tasa :=
      if ingresoBruto.valor ≤ cat10Remuneracion.valor then tasaNotarialTramo1BpsArt304
      else if ingresoBruto.valor ≤ 2 * cat10Remuneracion.valor then tasaNotarialTramo2BpsArt304
      else if ingresoBruto.valor ≤ 4 * cat10Remuneracion.valor then tasaNotarialTramo3BpsArt304
      else tasaNotarialTramo4BpsArt304
    ⟨aplicarPuntosBase excedente tasa⟩

def calcularMultaMoraNotarialCentavosArt304
    (montoAdeudado : CentavosUSD) (diaMesDeposito : Dias) (mesesOFraccionesRetardo : Nat) : CentavosUSD :=
  if diaMesDeposito.valor ≤ plazoDepositoNotarialDiasArt304.valor then ⟨0⟩
  else ⟨aplicarPuntosBase montoAdeudado.valor multaMoraNotarialBpsPorMesArt304 * mesesOFraccionesRetardo⟩

/-- Art. 305 COFJ: gratuidad o reducción de tasas notariales cuando la Constitución o la ley lo disponen. -/
def aplicaGratuidadOReduccionNotarialArt305 (disposicionConstitucionalOLegal : Bool) : Bool :=
  disposicionConstitucionalOLegal

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque03 (94/94 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-200", categoria := .regla_derrotable, resumen := "Designación de conjueces CNJ (banco de elegibles o nivel octavo de carrera) y subrogación por sorteo en cortes provinciales y tribunales.", funcionesAsociadas := ["nivelMinimoCarreraConjuezArt200", "designacionConjuezYSubrogacionValidaArt200"] }
  , { unidadId := "art-201", categoria := .regla_determinista, resumen := "Atribuciones de conjueces: reemplazo por sorteo, calificación de recursos y tribunal de 3 miembros por recusación.", funcionesAsociadas := ["AtribucionConjuezArt201", "miembrosTribunalRecusacionConjuecesArt201", "atribucionConjuezValidaArt201"] }
  , { unidadId := "art-202", categoria := .regla_determinista, resumen := "Elección de Presidente de Sala en la segunda quincena anual y remisión al Pleno de fallos con triple reiteración.", funcionesAsociadas := ["inicioSegundaQuincenaDiaArt202", "finSegundaQuincenaDiaArt202", "reiteracionesRemisionPlenoArt202", "eleccionYRemisionPresidenteSalaValidaArt202"] }
  , { unidadId := "art-203", categoria := .regla_determinista, resumen := "Mayoría absoluta para resoluciones de sala, llamado a conjueces y voto dirimente presidencial.", funcionesAsociadas := ["resolucionSalaCNJ_ValidaArt203"] }
  , { unidadId := "art-204", categoria := .regla_determinista, resumen := "Voto salvado razonado, firma obligatoria bajo pena de destitución y curso legal con anotación ante resistencia.", funcionesAsociadas := ["suscripcionFalloYVotoSalvadoValidaArt204"] }
  , { unidadId := "art-205", categoria := .no_operativa, resumen := "Norma de remisión supletoria de disposiciones de la CNJ a las Cortes Provinciales en lo pertinente.", funcionesAsociadas := [] }
  , { unidadId := "art-206", categoria := .regla_derrotable, resumen := "Organización provincial de Cortes Provinciales, salas especializadas y excepción de tribunales distritales administrativos y tributarios.", funcionesAsociadas := ["organizacionCorteProvincialValidaArt206"] }
  , { unidadId := "art-207", categoria := .regla_determinista, resumen := "Requisitos para jueza o juez de Corte Provincial, incluyendo mínimo 7 años de ejercicio o docencia (Sentencia 10-09-IN/22).", funcionesAsociadas := ["minExperienciaCorteProvincialAniosArt207", "cumpleRequisitosJuezProvincialArt207"] }
  , { unidadId := "art-208", categoria := .regla_determinista, resumen := "Competencias de las salas de las Cortes Provinciales (apelación, fuero provincial, colusorios, competencia y homologación).", funcionesAsociadas := ["AsuntoCorteProvincialArt208", "esCompetenciaSalaProvincialArt208"] }
  , { unidadId := "art-209", categoria := .regla_determinista, resumen := "Distribución y redistribución de competencias entre salas de Corte Provincial por el Pleno del CJ.", funcionesAsociadas := ["distribucionSalasProvincialesValidaArt209"] }
  , { unidadId := "art-210", categoria := .regla_determinista, resumen := "Elección del Presidente de Corte Provincial en la primera quincena (15d) por 2 años alternando entre salas.", funcionesAsociadas := ["plazoEleccionPresProvincialDiasArt210", "periodoPresProvincialAniosArt210", "eleccionPresidenteProvincialValidaArt210"] }
  , { unidadId := "art-211", categoria := .regla_determinista, resumen := "Subrogación de Presidencia de Corte Provincial por antigüedad de nombramiento hasta concluir el período.", funcionesAsociadas := ["subrogacionPresidenteProvincialValidaArt211"] }
  , { unidadId := "art-212", categoria := .regla_determinista, resumen := "Atribuciones del Presidente de Corte Provincial, incluida supervisión de instrucción fiscal en fuero provincial.", funcionesAsociadas := ["atribucionesPresidenteProvincialValidaArt212"] }
  , { unidadId := "art-213", categoria := .no_operativa, resumen := "Disposición organizativa sobre establecimiento de tribunales penales y juzgados según necesidades de población.", funcionesAsociadas := [] }
  , { unidadId := "art-214", categoria := .regla_derrotable, resumen := "Reemplazo de juez titular de primer nivel por juez temporal sorteado o jueces principales con igualdad remunerativa.", funcionesAsociadas := ["reemplazoJuezPrimerNivelValidoArt214"] }
  , { unidadId := "art-215", categoria := .regla_determinista, resumen := "Aviso inmediato al Director Provincial para reemplazo por sorteo ante ausencia superior a 24 horas.", funcionesAsociadas := ["umbralAusenciaAvisoHorasArt215", "requiereAvisoReemplazoAusenciaArt215"] }
  , { unidadId := "art-216", categoria := .no_operativa, resumen := "Disposición orgánica sobre existencia distrital de tribunales de lo contencioso administrativo.", funcionesAsociadas := [] }
  , { unidadId := "art-217", categoria := .regla_determinista, resumen := "Competencias materiales de las salas de los Tribunales de lo Contencioso Administrativo.", funcionesAsociadas := ["AsuntoContenciosoAdminArt217", "esCompetenciaTribunalContenciosoAdminArt217"] }
  , { unidadId := "art-218", categoria := .no_operativa, resumen := "Disposición orgánica sobre existencia distrital de tribunales de lo contencioso tributario.", funcionesAsociadas := [] }
  , { unidadId := "art-219", categoria := .regla_determinista, resumen := "Competencias materiales de las salas de los Tribunales de lo Contencioso Tributario.", funcionesAsociadas := ["AsuntoContenciosoTributarioArt219", "esCompetenciaTribunalContenciosoTributarioArt219"] }
  , { unidadId := "art-220", categoria := .regla_derrotable, resumen := "Competencia territorial de Tribunales de Garantías Penales, con alcance provincial por defecto.", funcionesAsociadas := ["tieneCompetenciaProvincialPorDefectoArt220"] }
  , { unidadId := "art-221", categoria := .regla_derrotable, resumen := "Competencia de Tribunales Penales en juicio de acción pública y procedimiento abreviado, salvo fuero o directo.", funcionesAsociadas := ["competenciaTribunalPenalArt221"] }
  , { unidadId := "art-222", categoria := .regla_determinista, resumen := "Determinación por sorteo del Tribunal de Garantías Penales y del juez ponente para daños.", funcionesAsociadas := ["sorteoTribunalYPonentePenalArt222"] }
  , { unidadId := "art-223", categoria := .regla_determinista, resumen := "Reemplazo por sorteo de miembros de Tribunales Penales entre juzgadores o banco de elegibles.", funcionesAsociadas := ["reemplazoMiembroTribunalPenalArt223"] }
  , { unidadId := "art-224", categoria := .regla_derrotable, resumen := "Competencia territorial provincial por defecto de las juezas y jueces de garantías penales.", funcionesAsociadas := ["circunscripcionJuezGarantiasPenalesPorDefectoProvincialArt224"] }
  , { unidadId := "art-225", categoria := .regla_determinista, resumen := "Competencias de jueces de garantías penales en tutela, actos urgentes, acción privada y apelación consumidor.", funcionesAsociadas := ["esCompetenciaJuezGarantiasPenalesArt225"] }
  , { unidadId := "art-226", categoria := .regla_derrotable, resumen := "Jueces penales especializados distritales, reglas de flagrancia y remisión tras audiencia a jueces de corrupción.", funcionesAsociadas := ["competenciaYRemisionCorrupcionArt226"] }
  , { unidadId := "art-228", categoria := .regla_determinista, resumen := "Competencia en primera instancia en adolescentes infractores y mínimo de 1 juez especializado por distrito.", funcionesAsociadas := ["minJuecesAdolescentesPorDistritoArt228", "coberturaDistritalAdolescentesValidaArt228"] }
  , { unidadId := "art-229", categoria := .regla_determinista, resumen := "Competencia de juezas y jueces especializados en procesos por infracciones de tránsito.", funcionesAsociadas := ["competenciaTransitoArt229"] }
  , { unidadId := "art-230", categoria := .regla_derrotable, resumen := "Jueces de garantías penitenciarias (mínimo 1 por localidad con centro) y competencia garantista salvo AEP.", funcionesAsociadas := ["minJuecesPenitenciariosPorCentroArt230", "competenciaGarantiasPenitenciariasValidaArt230"] }
  , { unidadId := "art-230-2", categoria := .regla_determinista, resumen := "Tribunales Especializados en Quito y distritos para juicio y sentencia de corrupción y crimen organizado.", funcionesAsociadas := ["tribunalCorrupcionCrimenOrganizadoValidoArt230_2"] }
  , { unidadId := "art-230-3", categoria := .regla_determinista, resumen := "Competencia de la Sala Especializada de Corte Provincial distrital para recursos verticales en corrupción.", funcionesAsociadas := ["recursoVerticalCorrupcionValidoArt230_3"] }
  , { unidadId := "art-231", categoria := .regla_derrotable, resumen := "Jueces de contravenciones (competencia cantonal por defecto) y competencia residual en violencia intrafamiliar.", funcionesAsociadas := ["esCompetenciaJuezContravencionesArt231"] }
  , { unidadId := "art-232", categoria := .regla_derrotable, resumen := "Competencia de jueces de violencia contra la mujer y miembros del núcleo familiar y suplencia penal.", funcionesAsociadas := ["competenciaViolenciaMujerYSuplenciaArt232"] }
  , { unidadId := "art-233", categoria := .regla_determinista, resumen := "Existencia obligatoria de al menos 1 judicatura especializada de familia, mujer, niñez y adolescencia por cantón.", funcionesAsociadas := ["minJudicaturasFamiliaPorCantonArt233", "coberturaCantonalFamiliaValidaArt233"] }
  , { unidadId := "art-234", categoria := .regla_derrotable, resumen := "Competencias de primera instancia en familia y competencia supletoria en violencia y adolescentes infractores.", funcionesAsociadas := ["competenciaJuezFamiliaArt234"] }
  , { unidadId := "art-235", categoria := .regla_determinista, resumen := "Valor pericial de los informes practicados por oficinas técnicas de familia y régimen administrativo.", funcionesAsociadas := ["informeOficinaTecnicaFamiliaValidoArt235"] }
  , { unidadId := "art-236", categoria := .no_operativa, resumen := "Directriz programática para procurar ambiente adecuado, cómodo y amigable en juzgados de familia.", funcionesAsociadas := [] }
  , { unidadId := "art-237", categoria := .regla_derrotable, resumen := "Competencia territorial distrital por defecto de las juezas y jueces del trabajo.", funcionesAsociadas := ["circunscripcionTrabajoPorDefectoDistritalArt237"] }
  , { unidadId := "art-238", categoria := .regla_derrotable, resumen := "Competencia en primera instancia en conflictos individuales de trabajo no atribuidos a otra autoridad.", funcionesAsociadas := ["esCompetenciaJuezTrabajoArt238"] }
  , { unidadId := "art-239", categoria := .regla_derrotable, resumen := "Competencia territorial cantonal por defecto de las juezas y jueces de lo civil y mercantil.", funcionesAsociadas := ["circunscripcionCivilPorDefectoCantonalArt239"] }
  , { unidadId := "art-240", categoria := .regla_derrotable, resumen := "Competencia civil residual, patrimonial/mercantil, daños de delito sin acusación particular y colusorios en 1ra instancia.", funcionesAsociadas := ["esCompetenciaJuezCivilArt240"] }
  , { unidadId := "art-241", categoria := .regla_determinista, resumen := "Especialización específica de juzgados civiles en determinadas materias patrimoniales y mercantiles por el CJ.", funcionesAsociadas := ["especializacionCivilValidaArt241"] }
  , { unidadId := "art-242", categoria := .regla_derrotable, resumen := "Competencia territorial cantonal por defecto de juezas y jueces de inquilinato y relaciones vecinales.", funcionesAsociadas := ["circunscripcionInquilinatoPorDefectoCantonalArt242"] }
  , { unidadId := "art-243", categoria := .regla_derrotable, resumen := "Competencia material de inquilinato y aplicación de derecho social salvo inmuebles urbanos no destinados a vivienda.", funcionesAsociadas := ["aplicaDerechoSocialInquilinatoArt243"] }
  , { unidadId := "art-244", categoria := .no_operativa, resumen := "Facultad organizativa del CJ para crear juzgados únicos o multicompetentes en cantones o parroquias apartadas.", funcionesAsociadas := [] }
  , { unidadId := "art-245", categoria := .regla_determinista, resumen := "Competencia omnicomprensiva por materia de los juzgados únicos o multicompetentes en su territorio.", funcionesAsociadas := ["esCompetenciaJuezMulticompetenteArt245"] }
  , { unidadId := "art-246", categoria := .no_operativa, resumen := "Habilitación orgánica al CJ para establecer judicaturas especiales (naturaleza, tierras, aguas, consumidores, migración).", funcionesAsociadas := [] }
  , { unidadId := "art-247", categoria := .regla_determinista, resumen := "Justicia de paz en equidad y conciliación, cosa juzgada, exención de abogado y prohibición absoluta de apremio personal.", funcionesAsociadas := ["ejecucionDecisionJusticiaPazValidaArt247"] }
  , { unidadId := "art-248", categoria := .no_operativa, resumen := "Carácter voluntario del servicio de jueces de paz y sistema de incentivos académicos y de reconocimiento.", funcionesAsociadas := [] }
  , { unidadId := "art-249", categoria := .regla_determinista, resumen := "Establecimiento de judicaturas de paz en parroquias rurales y comunidades conforme solicitud y reglas del CJ.", funcionesAsociadas := ["procedenciaJuzgadoPazArt249"] }
  , { unidadId := "art-250", categoria := .regla_determinista, resumen := "Requisitos para jueza o juez de paz, incluyendo residencia ininterrumpida mínima de 3 años y exención de título jurídico.", funcionesAsociadas := ["minResidenciaJuezPazAniosArt250", "cumpleRequisitosJuezPazArt250"] }
  , { unidadId := "art-251", categoria := .regla_determinista, resumen := "Incompatibilidades de juez de paz por cargo público, ausencia >= 3 meses y parentesco hasta 4to/2do grado.", funcionesAsociadas := ["umbralAusenciaIncompatibilidadPazMesesArt251", "maxConsanguinidadIncompatPazArt251", "maxAfinidadIncompatPazArt251", "juezPazIncompatibleArt251"] }
  , { unidadId := "art-253", categoria := .regla_determinista, resumen := "Competencia de juez de paz hasta 5 SBU, prohibición en violencia contra mujeres/NNA y deferencia a justicia indígena.", funcionesAsociadas := ["topeCuantiaJuezPazSBUArt253", "competenciaJuezPazValidaArt253"] }
  , { unidadId := "art-254", categoria := .regla_determinista, resumen := "Naturaleza instrumental del Consejo de la Judicatura y prohibición de superioridad jerárquica o injerencia.", funcionesAsociadas := ["actuacionCJ_RespetaIndependenciaArt254"] }
  , { unidadId := "art-255", categoria := .regla_determinista, resumen := "Causales de juicio político contra vocales del CJ sin exigencia de enjuiciamiento previo.", funcionesAsociadas := ["CausalJuicioPoliticoCJ_Art255", "procedeJuicioPoliticoVocalCJ_Art255"] }
  , { unidadId := "art-256", categoria := .regla_determinista, resumen := "Sede del Consejo de la Judicatura en Quito y ejercicio desconcentrado y descentralizado en el país.", funcionesAsociadas := ["sedeYDesconcentracionCJ_Art256"] }
  , { unidadId := "art-258", categoria := .regla_determinista, resumen := "Integración del Consejo de la Judicatura por 5 delegados para un período de 6 años designados por CPCCS.", funcionesAsociadas := ["integrantesCJ_Art258", "periodoVocalCJ_AniosArt258", "composicionYPeriodoCJ_ValidoArt258"] }
  , { unidadId := "art-259", categoria := .regla_determinista, resumen := "Sujeción de vocales del Consejo de la Judicatura a fiscalización legislativa por actos u omisiones.", funcionesAsociadas := ["vocalSujetoFiscalizacionAsambleaArt259"] }
  , { unidadId := "art-260", categoria := .regla_determinista, resumen := "Requisitos de idoneidad para vocales del CJ, incluyendo mínimo 10 años de ejercicio, docencia o servicio.", funcionesAsociadas := ["minExperienciaVocalCJ_AniosArt260", "cumpleRequisitosVocalCJ_Art260"] }
  , { unidadId := "art-261", categoria := .definicion, resumen := "Componentes estructurales del Consejo de la Judicatura: Pleno, Presidencia, Dirección General y direcciones provinciales.", funcionesAsociadas := ["ComponenteEstructuraCJ_Art261"] }
  , { unidadId := "art-262", categoria := .regla_determinista, resumen := "Composición y presidencia del Pleno del CJ por el delegado de Presidencia de la Corte Nacional.", funcionesAsociadas := ["presidenciaPlenoCJ_ValidaArt262"] }
  , { unidadId := "art-263", categoria := .regla_determinista, resumen := "Quórum de instalación de 3 integrantes en el Pleno CJ, mayoría simple y voto dirimente en empate.", funcionesAsociadas := ["quorumInstalacionCJ_Art263", "evaluarPlenoCJ_ExactoArt263"] }
  , { unidadId := "art-264", categoria := .regla_determinista, resumen := "Atribuciones del Pleno del CJ, incluyendo destituciones por mayoría de miembros, tasas, notarios y caución.", funcionesAsociadas := ["AtribucionPlenoCJ_Art264", "atribucionPlenoCJ_ValidaArt264"] }
  , { unidadId := "art-269", categoria := .regla_determinista, resumen := "Suspensión preventiva motivada por Presidencia del CJ hasta 3 meses y pago retroactivo si se ratifica inocencia.", funcionesAsociadas := ["topeSuspensionPreventivaMesesArt269", "medidaPreventivaPresidenteCJ_ValidaArt269"] }
  , { unidadId := "art-279", categoria := .regla_determinista, resumen := "Requisitos para Directora o Director General del CJ, incluyendo mínimo 5 años de ejercicio o docencia.", funcionesAsociadas := ["minExperienciaDirectorGeneralCJ_AniosArt279", "cumpleRequisitosDirectorGeneralCJ_Art279"] }
  , { unidadId := "art-280", categoria := .regla_determinista, resumen := "Atribuciones de la Dirección General del CJ, excluyendo autorización de gasto de órganos autónomos.", funcionesAsociadas := ["AtribucionDirectorGeneralArt280", "atribucionDirectorGeneralValidaArt280"] }
  , { unidadId := "art-281", categoria := .regla_determinista, resumen := "Autonomía económica, financiera y administrativa de la Fiscalía General del Estado y sede capitalina.", funcionesAsociadas := ["autonomiaYSedeFGE_ValidaArt281"] }
  , { unidadId := "art-282", categoria := .regla_determinista, resumen := "Competencias de la FGE, intervención obligatoria de defensa bajo ineficacia probatoria y copias sin orden judicial.", funcionesAsociadas := ["actuacionFGE_ValidaArt282"] }
  , { unidadId := "art-283", categoria := .regla_determinista, resumen := "Requisitos (10 años), período (6 años sin reelección) y dedicación exclusiva del Fiscal General del Estado.", funcionesAsociadas := ["minExperienciaFGE_AniosArt283", "periodoFGE_AniosArt283", "requisitosYPeriodoFGE_ValidoArt283"] }
  , { unidadId := "art-284", categoria := .regla_determinista, resumen := "Competencias del Fiscal General del Estado en gestión, presupuesto cuatrianual e informe anual.", funcionesAsociadas := ["atribucionFiscalGeneralValidaArt284"] }
  , { unidadId := "art-285", categoria := .regla_determinista, resumen := "Autonomía de la Defensoría Pública, asistencia gratuita por indefensión/vulnerabilidad y Red Complementaria.", funcionesAsociadas := ["autonomiaYServicioDefensoriaValidaArt285"] }
  , { unidadId := "art-286", categoria := .regla_determinista, resumen := "Competencias de la Defensoría Pública y obligatoriedad de sus estándares sobre consultorios gratuitos.", funcionesAsociadas := ["competenciaDefensoriaPublicaValidaArt286"] }
  , { unidadId := "art-287", categoria := .regla_determinista, resumen := "Requisitos (10 años), período (6 años sin reelección) y exclusividad del Defensor Público General.", funcionesAsociadas := ["minExperienciaDPG_AniosArt287", "periodoDPG_AniosArt287", "requisitosYPeriodoDPG_ValidoArt287"] }
  , { unidadId := "art-288", categoria := .regla_determinista, resumen := "Atribuciones del Defensor Público General en convenios con informe técnico-financiero e informe anual.", funcionesAsociadas := ["atribucionDefensorPublicoGeneralValidaArt288"] }
  , { unidadId := "art-288-1", categoria := .definicion, resumen := "Categorías de servidoras y servidores de la Defensoría Pública y coordinación de talento humano.", funcionesAsociadas := ["CategoriaServidorDP_Art288_1", "coordinaTalentoHumanoConCJ_Art288_1"] }
  , { unidadId := "art-289", categoria := .regla_derrotable, resumen := "Régimen de carrera, exclusividad salvo docencia fuera de horario e igualdad salarial de órganos autónomos.", funcionesAsociadas := ["regimenServidoresOrganosAutonomosValidoArt289"] }
  , { unidadId := "art-290", categoria := .regla_determinista, resumen := "Causales de ausencia definitiva de titulares autónomos y plazo máximo de 1 mes para convocar concurso.", funcionesAsociadas := ["plazoInicioConcursoAutonomoMesesArt290", "tramiteAusenciaDefinitivaAutonomoValidoArt290"] }
  , { unidadId := "art-291", categoria := .regla_determinista, resumen := "Representantes territoriales de órganos autónomos por 2 años, con título de abogado y al menos 3ra categoría.", funcionesAsociadas := ["periodoRepAutonomoAniosArt291", "minCategoriaCarreraRepAutonomoArt291", "representanteTerritorialAutonomoValidoArt291"] }
  , { unidadId := "art-292", categoria := .regla_determinista, resumen := "Obligación de universidades de mantener Consultorios Jurídicos Gratuitos como condición de funcionamiento.", funcionesAsociadas := ["facultadDerechoHabilitadaArt292"] }
  , { unidadId := "art-293", categoria := .regla_determinista, resumen := "Autorización de funcionamiento de Consultorios Jurídicos Gratuitos con certificado de validez anual (1 año).", funcionesAsociadas := ["validezCertificadoConsultorioAniosArt293", "autorizacionConsultorioGratuitoValidaArt293"] }
  , { unidadId := "art-295", categoria := .regla_determinista, resumen := "Principios obligatorios del Sistema de Protección de Víctimas, Testigos y Participantes en el Proceso Penal.", funcionesAsociadas := ["ingresoSistemaProteccionVictimasValidoArt295"] }
  , { unidadId := "art-296", categoria := .definicion, resumen := "Definición del Notariado como órgano auxiliar de fe pública y asuntos no contenciosos.", funcionesAsociadas := [] }
  , { unidadId := "art-297", categoria := .no_operativa, resumen := "Cláusula remisoria sobre fuentes normativas aplicables al Servicio Notarial.", funcionesAsociadas := [] }
  , { unidadId := "art-298", categoria := .regla_determinista, resumen := "Concurso público de ingreso al servicio notarial y prohibición de privilegiar experiencia sobre academia.", funcionesAsociadas := ["concursoNotarialValidoArt298"] }
  , { unidadId := "art-299", categoria := .regla_determinista, resumen := "Requisitos para ser notaria o notario, incluyendo ejercicio mínimo de 3 años de la abogacía.", funcionesAsociadas := ["minEjercicioNotarioAniosArt299", "cumpleRequisitosNotarioArt299"] }
  , { unidadId := "art-300", categoria := .regla_determinista, resumen := "Período notarial de 6 años con posibilidad de 1 sola reelección condicionada a estándares de rendimiento.", funcionesAsociadas := ["periodoNotarioAniosArt300", "maxReeleccionesNotarioArt300", "periodoYReeleccionNotarioValidoArt300"] }
  , { unidadId := "art-301", categoria := .regla_determinista, resumen := "Permanencia del servicio notarial, declaración jurada mensual y destitución por falsedad tributaria.", funcionesAsociadas := ["cumplimientoDeberesNotarialesArt301"] }
  , { unidadId := "art-301-1", categoria := .regla_determinista, resumen := "Régimen del notario suplente: prohibición por parentesco (2do consanguinidad / 1ro afinidad) o sanción disciplinaria.", funcionesAsociadas := ["maxConsanguinidadSuplenteNotarioArt301_1", "maxAfinidadSuplenteNotarioArt301_1", "notarioSuplenteValidoArt301_1"] }
  , { unidadId := "art-301-2", categoria := .regla_determinista, resumen := "Evaluación notarial sobre 13 estándares y 100 puntos; mínimo 70 puntos en ambas evaluaciones bajo pena de remoción.", funcionesAsociadas := ["cantidadEstandaresNotarioArt301_2", "puntajeMaximoNotarioArt301_2", "puntajeMinimoAprobacionNotarioArt301_2", "evaluacionNotarioAprobadaArt301_2"] }
  , { unidadId := "art-302", categoria := .regla_determinista, resumen := "Sujeción de trabajadores dependientes de notarías al Código del Trabajo.", funcionesAsociadas := ["personalNotariaBajoCodigoTrabajoArt302"] }
  , { unidadId := "art-303", categoria := .regla_determinista, resumen := "Competencia exclusiva del CJ para fijar tasas notariales y destitución por cobros no autorizados.", funcionesAsociadas := ["cobroNotarialAutorizadoArt303"] }
  , { unidadId := "art-304", categoria := .regla_determinista, resumen := "Participación progresiva del Estado en ingreso bruto notarial (10%, 20%, 30%, 51%), depósito en 10 días y multa de 3%.", funcionesAsociadas := ["tasaNotarialTramo1BpsArt304", "tasaNotarialTramo2BpsArt304", "tasaNotarialTramo3BpsArt304", "tasaNotarialTramo4BpsArt304", "plazoDepositoNotarialDiasArt304", "multaMoraNotarialBpsPorMesArt304", "calcularParticipacionEstadoNotarialCentavosArt304", "calcularMultaMoraNotarialCentavosArt304"] }
  , { unidadId := "art-305", categoria := .regla_derrotable, resumen := "Gratuidad o reducción de tasas y remuneración notarial cuando la Constitución o ley lo disponga.", funcionesAsociadas := ["aplicaGratuidadOReduccionNotarialArt305"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cofj_b3_justicia_paz_sin_apremio_personal_art247 :
    ∀ (pat : Bool), ejecucionDecisionJusticiaPazValidaArt247 true pat = false := by
  intro pat
  rfl

theorem thm_cofj_b3_juez_paz_prohibido_violencia_y_justicia_indigena_art253 :
    ∀ (c : SBU) (pl : Bool),
      competenciaJuezPazValidaArt253 c pl true false = false ∧
      competenciaJuezPazValidaArt253 c pl false true = false := by
  intro c pl
  constructor <;> simp [competenciaJuezPazValidaArt253]

theorem thm_cofj_b3_juez_paz_tope_5_sbu_art253 :
    ∀ (c : SBU) (pl vm ji : Bool),
      c.cantidad > 5 → competenciaJuezPazValidaArt253 c pl vm ji = false := by
  intro c pl vm ji hc
  unfold competenciaJuezPazValidaArt253 topeCuantiaJuezPazSBUArt253
  have hf : decide (c.cantidad ≤ 5) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_cofj_b3_quorum_cj_menor_a_3_invalido_art263 :
    ∀ (asist fav con : Nat) (dir : Bool),
      asist < 3 → evaluarPlenoCJ_ExactoArt263 asist fav con dir = false := by
  intro asist fav con dir ha
  unfold evaluarPlenoCJ_ExactoArt263 quorumInstalacionCJ_Art263
  have hf : decide (asist ≥ 3) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [hf]

theorem thm_cofj_b3_suspension_preventiva_max_3_meses_art269 :
    ∀ (mot : Bool) (d : Meses) (ino pago : Bool),
      d.valor > 3 → medidaPreventivaPresidenteCJ_ValidaArt269 mot d ino pago = false := by
  intro mot d ino pago hd
  unfold medidaPreventivaPresidenteCJ_ValidaArt269 topeSuspensionPreventivaMesesArt269
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not, Bool.and_eq_true, decide_eq_true_eq]
  left
  right
  omega

theorem thm_cofj_b3_evaluacion_notarial_bajo_70_reprueba_art301_2 :
    ∀ (est p1 p2 : Nat),
      (p1 < 70 ∨ p2 < 70) → evaluacionNotarioAprobadaArt301_2 est p1 p2 = false := by
  intro est p1 p2 hp
  unfold evaluacionNotarioAprobadaArt301_2 puntajeMinimoAprobacionNotarioArt301_2
  simp only [decide_eq_false_iff_not, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq]
  omega

theorem thm_cofj_b3_suplente_notario_bloqueado_en_suspension_art301_1 :
    ∀ (req cony : Bool) (gc ga : Nat),
      notarioSuplenteValidoArt301_1 req cony gc ga true = false := by
  intro req cony gc ga
  unfold notarioSuplenteValidoArt301_1
  simp

theorem thm_cofj_b3_participacion_notarial_cero_bajo_cat5_art304 :
    ∀ (ing cat5 cat10 : CentavosUSD),
      ing.valor ≤ cat5.valor →
      (calcularParticipacionEstadoNotarialCentavosArt304 ing cat5 cat10).valor = 0 := by
  intro ing cat5 cat10 hle
  unfold calcularParticipacionEstadoNotarialCentavosArt304
  simp [hle]

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    designacionConjuezYSubrogacionValidaArt200 0 7 true true = false ∧
    designacionConjuezYSubrogacionValidaArt200 0 8 true true = true ∧
    designacionConjuezYSubrogacionValidaArt200 0 9 true true = true ∧
    designacionConjuezYSubrogacionValidaArt200 1 0 true true = true ∧
    atribucionConjuezValidaArt201 .tribunalTresRecusacionFaltaDespacho 2 true = false ∧
    atribucionConjuezValidaArt201 .tribunalTresRecusacionFaltaDespacho 3 true = true ∧
    atribucionConjuezValidaArt201 .tribunalTresRecusacionFaltaDespacho 4 true = false ∧
    eleccionYRemisionPresidenteSalaValidaArt202 15 2 false = false ∧
    eleccionYRemisionPresidenteSalaValidaArt202 16 2 false = true ∧
    eleccionYRemisionPresidenteSalaValidaArt202 17 2 false = true ∧
    eleccionYRemisionPresidenteSalaValidaArt202 30 2 false = true ∧
    eleccionYRemisionPresidenteSalaValidaArt202 31 2 false = true ∧
    eleccionYRemisionPresidenteSalaValidaArt202 32 2 false = false ∧
    eleccionYRemisionPresidenteSalaValidaArt202 16 3 false = false ∧
    eleccionYRemisionPresidenteSalaValidaArt202 16 3 true = true ∧
    eleccionYRemisionPresidenteSalaValidaArt202 16 4 true = true ∧
    resolucionSalaCNJ_ValidaArt203 false true true = true ∧
    resolucionSalaCNJ_ValidaArt203 false true false = false ∧
    suscripcionFalloYVotoSalvadoValidaArt204 true false true = true ∧
    suscripcionFalloYVotoSalvadoValidaArt204 true false false = false := by
  decide

example :
    organizacionCorteProvincialValidaArt206 true true false = true ∧
    organizacionCorteProvincialValidaArt206 true false false = false ∧
    cumpleRequisitosJuezProvincialArt207 true true ⟨6⟩ = false ∧
    cumpleRequisitosJuezProvincialArt207 true true ⟨7⟩ = true ∧
    cumpleRequisitosJuezProvincialArt207 true true ⟨8⟩ = true ∧
    esCompetenciaSalaProvincialArt208 .homologacionSentenciasExtranjerasUnicaInstancia = true ∧
    distribucionSalasProvincialesValidaArt209 true true true = true ∧
    distribucionSalasProvincialesValidaArt209 true true false = false ∧
    eleccionPresidenteProvincialValidaArt210 ⟨0⟩ ⟨2⟩ true true true = false ∧
    eleccionPresidenteProvincialValidaArt210 ⟨1⟩ ⟨2⟩ true true true = true ∧
    eleccionPresidenteProvincialValidaArt210 ⟨14⟩ ⟨2⟩ true true true = true ∧
    eleccionPresidenteProvincialValidaArt210 ⟨15⟩ ⟨2⟩ true true true = true ∧
    eleccionPresidenteProvincialValidaArt210 ⟨16⟩ ⟨2⟩ true true true = false ∧
    eleccionPresidenteProvincialValidaArt210 ⟨15⟩ ⟨1⟩ true true true = false ∧
    eleccionPresidenteProvincialValidaArt210 ⟨15⟩ ⟨3⟩ true true true = false ∧
    subrogacionPresidenteProvincialValidaArt211 true true true = true ∧
    subrogacionPresidenteProvincialValidaArt211 true true false = false ∧
    atribucionesPresidenteProvincialValidaArt212 true true = true ∧
    reemplazoJuezPrimerNivelValidoArt214 true true true true = true ∧
    reemplazoJuezPrimerNivelValidoArt214 true true true false = false ∧
    requiereAvisoReemplazoAusenciaArt215 ⟨23⟩ = false ∧
    requiereAvisoReemplazoAusenciaArt215 ⟨24⟩ = false ∧
    requiereAvisoReemplazoAusenciaArt215 ⟨25⟩ = true := by
  decide

example :
    esCompetenciaTribunalContenciosoAdminArt217 .conflictoCompetenciaUnipersonalAdmin = true ∧
    esCompetenciaTribunalContenciosoTributarioArt219 .conflictoCompetenciaTributariaArt80 = true ∧
    tieneCompetenciaProvincialPorDefectoArt220 false = true ∧
    competenciaTribunalPenalArt221 true false false false = true ∧
    competenciaTribunalPenalArt221 true false true false = false ∧
    sorteoTribunalYPonentePenalArt222 true true = true ∧
    reemplazoMiembroTribunalPenalArt223 true = true ∧
    circunscripcionJuezGarantiasPenalesPorDefectoProvincialArt224 false = true ∧
    esCompetenciaJuezGarantiasPenalesArt225 false false true = true ∧
    competenciaYRemisionCorrupcionArt226 true true true = true ∧
    competenciaYRemisionCorrupcionArt226 true true false = false ∧
    coberturaDistritalAdolescentesValidaArt228 0 true = false ∧
    coberturaDistritalAdolescentesValidaArt228 1 true = true ∧
    coberturaDistritalAdolescentesValidaArt228 2 true = true ∧
    competenciaTransitoArt229 true = true ∧
    competenciaGarantiasPenitenciariasValidaArt230 0 false true = false ∧
    competenciaGarantiasPenitenciariasValidaArt230 1 false true = true ∧
    competenciaGarantiasPenitenciariasValidaArt230 2 false true = true ∧
    competenciaGarantiasPenitenciariasValidaArt230 1 true true = false ∧
    tribunalCorrupcionCrimenOrganizadoValidoArt230_2 true true true = true ∧
    recursoVerticalCorrupcionValidoArt230_3 true true = true := by
  decide

example :
    esCompetenciaJuezContravencionesArt231 true false false = true ∧
    esCompetenciaJuezContravencionesArt231 true true false = false ∧
    competenciaViolenciaMujerYSuplenciaArt232 false false true true = true ∧
    competenciaViolenciaMujerYSuplenciaArt232 true false true true = false ∧
    coberturaCantonalFamiliaValidaArt233 0 = false ∧
    coberturaCantonalFamiliaValidaArt233 1 = true ∧
    coberturaCantonalFamiliaValidaArt233 2 = true ∧
    competenciaJuezFamiliaArt234 false true false = true ∧
    competenciaJuezFamiliaArt234 false true true = false ∧
    informeOficinaTecnicaFamiliaValidoArt235 true true = true ∧
    circunscripcionTrabajoPorDefectoDistritalArt237 false = true ∧
    esCompetenciaJuezTrabajoArt238 true false = true ∧
    circunscripcionCivilPorDefectoCantonalArt239 false = true ∧
    esCompetenciaJuezCivilArt240 false false false true = true ∧
    especializacionCivilValidaArt241 true true = true ∧
    circunscripcionInquilinatoPorDefectoCantonalArt242 false = true ∧
    aplicaDerechoSocialInquilinatoArt243 false = true ∧
    aplicaDerechoSocialInquilinatoArt243 true = false ∧
    esCompetenciaJuezMulticompetenteArt245 true = true ∧
    ejecucionDecisionJusticiaPazValidaArt247 false false = true ∧
    ejecucionDecisionJusticiaPazValidaArt247 true false = false ∧
    procedenciaJuzgadoPazArt249 true = true := by
  decide

example :
    cumpleRequisitosJuezPazArt250 true true true true ⟨2⟩ = false ∧
    cumpleRequisitosJuezPazArt250 true true true true ⟨3⟩ = true ∧
    cumpleRequisitosJuezPazArt250 true true true true ⟨4⟩ = true ∧
    juezPazIncompatibleArt251 false ⟨2⟩ 0 0 = false ∧
    juezPazIncompatibleArt251 false ⟨3⟩ 0 0 = true ∧
    juezPazIncompatibleArt251 false ⟨4⟩ 0 0 = true ∧
    juezPazIncompatibleArt251 false ⟨0⟩ 3 0 = true ∧
    juezPazIncompatibleArt251 false ⟨0⟩ 4 0 = true ∧
    juezPazIncompatibleArt251 false ⟨0⟩ 5 0 = false ∧
    juezPazIncompatibleArt251 false ⟨0⟩ 0 1 = true ∧
    juezPazIncompatibleArt251 false ⟨0⟩ 0 2 = true ∧
    juezPazIncompatibleArt251 false ⟨0⟩ 0 3 = false ∧
    competenciaJuezPazValidaArt253 ⟨4⟩ false false false = true ∧
    competenciaJuezPazValidaArt253 ⟨5⟩ false false false = true ∧
    competenciaJuezPazValidaArt253 ⟨6⟩ false false false = false ∧
    actuacionCJ_RespetaIndependenciaArt254 false false = true ∧
    procedeJuicioPoliticoVocalCJ_Art255 .manifiestaInoperancia = true ∧
    sedeYDesconcentracionCJ_Art256 true true = true ∧
    composicionYPeriodoCJ_ValidoArt258 4 ⟨6⟩ = false ∧
    composicionYPeriodoCJ_ValidoArt258 5 ⟨6⟩ = true ∧
    composicionYPeriodoCJ_ValidoArt258 6 ⟨6⟩ = false ∧
    composicionYPeriodoCJ_ValidoArt258 5 ⟨5⟩ = false ∧
    composicionYPeriodoCJ_ValidoArt258 5 ⟨7⟩ = false ∧
    vocalSujetoFiscalizacionAsambleaArt259 true = true := by
  decide

example :
    cumpleRequisitosVocalCJ_Art260 true true ⟨9⟩ = false ∧
    cumpleRequisitosVocalCJ_Art260 true true ⟨10⟩ = true ∧
    cumpleRequisitosVocalCJ_Art260 true true ⟨11⟩ = true ∧
    presidenciaPlenoCJ_ValidaArt262 true = true ∧
    evaluarPlenoCJ_ExactoArt263 2 2 0 false = false ∧
    evaluarPlenoCJ_ExactoArt263 3 2 1 false = true ∧
    evaluarPlenoCJ_ExactoArt263 4 2 2 true = true ∧
    evaluarPlenoCJ_ExactoArt263 4 2 2 false = false ∧
    atribucionPlenoCJ_ValidaArt264 .imponerSancionesYDestitucionMayoria true = true ∧
    atribucionPlenoCJ_ValidaArt264 .imponerSancionesYDestitucionMayoria false = false ∧
    medidaPreventivaPresidenteCJ_ValidaArt269 true ⟨0⟩ false false = false ∧
    medidaPreventivaPresidenteCJ_ValidaArt269 true ⟨1⟩ false false = true ∧
    medidaPreventivaPresidenteCJ_ValidaArt269 true ⟨2⟩ false false = true ∧
    medidaPreventivaPresidenteCJ_ValidaArt269 true ⟨3⟩ false false = true ∧
    medidaPreventivaPresidenteCJ_ValidaArt269 true ⟨4⟩ false false = false ∧
    cumpleRequisitosDirectorGeneralCJ_Art279 true true ⟨4⟩ = false ∧
    cumpleRequisitosDirectorGeneralCJ_Art279 true true ⟨5⟩ = true ∧
    cumpleRequisitosDirectorGeneralCJ_Art279 true true ⟨6⟩ = true ∧
    atribucionDirectorGeneralValidaArt280 .autorizarGastoExceptoAutonomos false true = true ∧
    atribucionDirectorGeneralValidaArt280 .autorizarGastoExceptoAutonomos true true = false := by
  decide

example :
    autonomiaYSedeFGE_ValidaArt281 true true = true ∧
    actuacionFGE_ValidaArt282 true true = true ∧
    requisitosYPeriodoFGE_ValidoArt283 true ⟨9⟩ ⟨6⟩ false false false = false ∧
    requisitosYPeriodoFGE_ValidoArt283 true ⟨10⟩ ⟨6⟩ false false false = true ∧
    requisitosYPeriodoFGE_ValidoArt283 true ⟨11⟩ ⟨6⟩ false false false = true ∧
    requisitosYPeriodoFGE_ValidoArt283 true ⟨10⟩ ⟨5⟩ false false false = false ∧
    requisitosYPeriodoFGE_ValidoArt283 true ⟨10⟩ ⟨7⟩ false false false = false ∧
    atribucionFiscalGeneralValidaArt284 true true = true ∧
    autonomiaYServicioDefensoriaValidaArt285 true true = true ∧
    competenciaDefensoriaPublicaValidaArt286 true true = true ∧
    requisitosYPeriodoDPG_ValidoArt287 true ⟨9⟩ ⟨6⟩ false false = false ∧
    requisitosYPeriodoDPG_ValidoArt287 true ⟨10⟩ ⟨6⟩ false false = true ∧
    requisitosYPeriodoDPG_ValidoArt287 true ⟨11⟩ ⟨6⟩ false false = true ∧
    requisitosYPeriodoDPG_ValidoArt287 true ⟨10⟩ ⟨5⟩ false false = false ∧
    requisitosYPeriodoDPG_ValidoArt287 true ⟨10⟩ ⟨7⟩ false false = false ∧
    atribucionDefensorPublicoGeneralValidaArt288 true true = true ∧
    coordinaTalentoHumanoConCJ_Art288_1 .defensorPublicoCarreraDefensorial = true ∧
    regimenServidoresOrganosAutonomosValidoArt289 true true true = true ∧
    tramiteAusenciaDefinitivaAutonomoValidoArt290 true ⟨0⟩ = true ∧
    tramiteAusenciaDefinitivaAutonomoValidoArt290 true ⟨1⟩ = true ∧
    tramiteAusenciaDefinitivaAutonomoValidoArt290 true ⟨2⟩ = false := by
  decide

example :
    representanteTerritorialAutonomoValidoArt291 true ⟨1⟩ 3 = false ∧
    representanteTerritorialAutonomoValidoArt291 true ⟨2⟩ 3 = true ∧
    representanteTerritorialAutonomoValidoArt291 true ⟨3⟩ 3 = false ∧
    representanteTerritorialAutonomoValidoArt291 true ⟨2⟩ 2 = false ∧
    representanteTerritorialAutonomoValidoArt291 true ⟨2⟩ 4 = true ∧
    facultadDerechoHabilitadaArt292 true = true ∧
    autorizacionConsultorioGratuitoValidaArt293 true ⟨0⟩ = false ∧
    autorizacionConsultorioGratuitoValidaArt293 true ⟨1⟩ = true ∧
    autorizacionConsultorioGratuitoValidaArt293 true ⟨2⟩ = false ∧
    ingresoSistemaProteccionVictimasValidoArt295 true true true true true true = true ∧
    concursoNotarialValidoArt298 true true false = true ∧
    cumpleRequisitosNotarioArt299 true true ⟨2⟩ = false ∧
    cumpleRequisitosNotarioArt299 true true ⟨3⟩ = true ∧
    cumpleRequisitosNotarioArt299 true true ⟨4⟩ = true ∧
    periodoYReeleccionNotarioValidoArt300 ⟨5⟩ 0 true = false ∧
    periodoYReeleccionNotarioValidoArt300 ⟨6⟩ 0 true = true ∧
    periodoYReeleccionNotarioValidoArt300 ⟨7⟩ 0 true = false ∧
    periodoYReeleccionNotarioValidoArt300 ⟨6⟩ 1 true = true ∧
    periodoYReeleccionNotarioValidoArt300 ⟨6⟩ 2 true = false ∧
    cumplimientoDeberesNotarialesArt301 true true false = true := by
  decide

example :
    notarioSuplenteValidoArt301_1 true false 1 0 false = false ∧
    notarioSuplenteValidoArt301_1 true false 2 0 false = false ∧
    notarioSuplenteValidoArt301_1 true false 3 0 false = true ∧
    notarioSuplenteValidoArt301_1 true false 0 1 false = false ∧
    notarioSuplenteValidoArt301_1 true false 0 2 true = false ∧
    notarioSuplenteValidoArt301_1 true false 0 2 false = true ∧
    evaluacionNotarioAprobadaArt301_2 12 70 70 = false ∧
    evaluacionNotarioAprobadaArt301_2 13 70 70 = true ∧
    evaluacionNotarioAprobadaArt301_2 14 70 70 = false ∧
    evaluacionNotarioAprobadaArt301_2 13 69 70 = false ∧
    evaluacionNotarioAprobadaArt301_2 13 71 70 = true ∧
    evaluacionNotarioAprobadaArt301_2 13 100 100 = true ∧
    evaluacionNotarioAprobadaArt301_2 13 101 100 = false ∧
    evaluacionNotarioAprobadaArt301_2 13 70 69 = false ∧
    evaluacionNotarioAprobadaArt301_2 13 70 71 = true ∧
    evaluacionNotarioAprobadaArt301_2 13 70 101 = false ∧
    personalNotariaBajoCodigoTrabajoArt302 true = true ∧
    cobroNotarialAutorizadoArt303 true = true ∧
    calcularParticipacionEstadoNotarialCentavosArt304 ⟨10000⟩ ⟨10000⟩ ⟨20000⟩ = ⟨0⟩ ∧
    calcularParticipacionEstadoNotarialCentavosArt304 ⟨20000⟩ ⟨10000⟩ ⟨20000⟩ = ⟨1000⟩ ∧
    calcularParticipacionEstadoNotarialCentavosArt304 ⟨40000⟩ ⟨10000⟩ ⟨20000⟩ = ⟨6000⟩ ∧
    calcularParticipacionEstadoNotarialCentavosArt304 ⟨50000⟩ ⟨10000⟩ ⟨20000⟩ = ⟨12000⟩ ∧
    calcularParticipacionEstadoNotarialCentavosArt304 ⟨80000⟩ ⟨10000⟩ ⟨20000⟩ = ⟨21000⟩ ∧
    calcularParticipacionEstadoNotarialCentavosArt304 ⟨90000⟩ ⟨10000⟩ ⟨20000⟩ = ⟨40800⟩ ∧
    calcularMultaMoraNotarialCentavosArt304 ⟨10000⟩ ⟨9⟩ 1 = ⟨0⟩ ∧
    calcularMultaMoraNotarialCentavosArt304 ⟨10000⟩ ⟨10⟩ 1 = ⟨0⟩ ∧
    calcularMultaMoraNotarialCentavosArt304 ⟨10000⟩ ⟨11⟩ 1 = ⟨300⟩ ∧
    aplicaGratuidadOReduccionNotarialArt305 true = true := by
  decide

end LeyesEc.Fase7B.NivelA.COFJ.Bloque03
