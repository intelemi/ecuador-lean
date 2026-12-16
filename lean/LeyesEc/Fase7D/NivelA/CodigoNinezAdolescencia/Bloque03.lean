import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoNinezAdolescencia.Bloque03

Formalización granular integral de las 105 unidades del Bloque03 del
**Código de la Niñez y Adolescencia** (`codigo-de-la-ninez-y-adolescencia`,
`art-179` a `art-280`):
- Seguimiento post-adopción nacional (5 años: 3/2/1 informes) y adopción internacional
  (<3 años residencia, entidades autorizadas, UTE 30/60 días, La Haya Art. 17.d,
  seguimiento 2 años cuatrimestral/semestral, convenios y equiparación) (Arts. 179–189)
- Sistema Nacional Descentralizado de Protección Integral (SNDPINA): 3 niveles,
  interoperabilidad y anonimización de datos de reclutamiento, 5 tipos de políticas,
  competencias del ente rector, Juntas Cantonales (3 miembros, 3 años, alerta 48 h),
  Defensorías y Policía Especializada, organismos de ejecución (registro 2 años,
  fiscalización anual 12 meses, multas USD 500–5000, suspensión 3–24 meses) (Arts. 190–214)
- Medidas de protección administrativas y judiciales: acumulación, custodia de emergencia
  72 h, competencia, investigación 3er grado, acogimiento familiar (pobreza insuficiente,
  aporte semestral 3er grado, prelación, prohibición de lucro) y acogimiento institucional
  (último recurso) (Arts. 215–234)
- Procedimiento administrativo de protección: legitimación (4to/2do grado), avocamiento 48 h,
  prueba 5 días, receso 3 días, resolución 2 días, cumplimiento 5 días, reposición y
  apelación (3 días, 48 h, 72 h, 5 días), duración máxima 30 días hábiles, multas
  (USD 50–100, USD 100–500, USD 3/día), suspensión entidades (5 días / 1 mes / clausura),
  proselitismo <16 y alcohol/tabaco <18 (Arts. 235–254)
- Administración de Justicia Especializada, acción judicial de protección (>15 años),
  investigación policial (3er grado, 2 meses + 1 mes prórroga, aclaración 3 días,
  citación policial, reinserción máx. 6 meses) y 20 artículos derogados (Arts. 255–280).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoNinezAdolescencia.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-de-la-ninez-y-adolescencia"
def codigoPadre : String := "CodigoNinezAdolescencia"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-179", "art-180", "art-181", "art-182", "art-183", "art-184", "art-185", "art-186"
  , "art-187", "art-188", "art-189", "art-190", "art-191", "art-192", "art-192-1", "art-193"
  , "art-194", "art-195", "art-196", "art-197", "art-198", "art-199", "art-200", "art-201"
  , "art-202", "art-203", "art-204", "art-205", "art-206", "art-207", "art-208", "art-209"
  , "art-210", "art-211", "art-212", "art-213", "art-214", "art-215", "art-216", "art-217"
  , "art-218", "art-218-1", "art-219", "art-220", "art-221", "art-222", "art-223", "art-224"
  , "art-225", "art-226", "art-227", "art-228", "art-229", "art-230", "art-231", "art-232"
  , "art-233", "art-234", "art-235", "art-236", "art-237", "art-238", "art-239", "art-240"
  , "art-241", "art-242", "art-243", "art-244", "art-245", "art-246", "art-247", "art-248"
  , "art-249", "art-250", "art-251", "art-252", "art-253", "art-254", "art-255", "art-256"
  , "art-257", "art-258", "art-259", "art-260", "art-261", "art-262", "art-263", "art-264"
  , "art-265", "art-266", "art-267", "art-268", "art-269", "art-269-1", "art-270", "art-271"
  , "art-272", "art-273", "art-274", "art-275", "art-276", "art-277", "art-278", "art-279"
  , "art-280"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive NivelOrganismoSNDPINAArt192 where
  | rectoriaPlanificacionControl
  | proteccionDefensaExigibilidad
  | ejecucionPoliticasProgramas
  deriving DecidableEq, Repr, BEq

inductive TipoPoliticaProteccionArt193 where
  | socialesBasicas
  | atencionEmergente
  | proteccionEspecial
  | defensaYExigibilidad
  | participacionCiudadana
  deriving DecidableEq, Repr, BEq

inductive CompetenciaRectorArt195 where
  | politicaNacionalProteccion
  | politicaNacionalAdopciones
  | comitesAsignacionFamiliar
  | autoridadesCentralesConvenios
  | representantesInternacionales
  | promoverInstrumentosInternacionales
  deriving DecidableEq, Repr, BEq

inductive OrganismoComplementarioArt208 where
  | defensoriaDelPueblo
  | defensoriasComunitarias
  | policiaEspecializadaNNA
  deriving DecidableEq, Repr, BEq

inductive TipoMedidaProteccionArt217 where
  | administrativaApoyoFamiliar
  | administrativaCuidadoHogar
  | administrativaReinsercionFamiliar
  | administrativaInsercionPrograma
  | administrativaAlejamientoAgresor
  | administrativaCustodiaEmergencia
  | administrativaEspecializadaReclutamiento
  | administrativaReforzadaTestimonio
  | judicialAcogimientoFamiliar
  | judicialAcogimientoInstitucional
  | judicialAdopcion
  deriving DecidableEq, Repr, BEq

inductive AutoridadMedidaArt218 where
  | juezNinezYAdolescencia
  | juntaCantonalProteccion
  | entidadAtencion
  deriving DecidableEq, Repr, BEq

inductive PrelacionAcogimientoArt225 where
  | familiaEntregadaPorProgenitores
  | familiaAfinEtniaCultura
  deriving DecidableEq, Repr, BEq

inductive DerechoDeberAcogidoArt228 where
  | serInformadoYOpinar
  | recibirCuidadoYAtencion
  | participarProyectoVida
  | respetarYColaborar
  deriving DecidableEq, Repr, BEq

inductive CausalFinAcogimientoFamiliarArt229 where
  | reinsercionFamiliaBiologica
  | adopcion
  | emancipacionLegalCC328
  | resolucionAutoridad
  deriving DecidableEq, Repr, BEq

inductive CausalFinAcogimientoInstitucionalArt233 where
  | reinsercionFamiliaBiologica
  | acogimientoFamiliar
  | adopcion
  | emancipacionLegal
  | resolucionAutoridadCompetente
  deriving DecidableEq, Repr, BEq

inductive AsuntoProcedimientoAdminArt235 where
  | medidasProteccionAmenazaOViolacion
  | infraccionesSancionadasConAmonestacion
  | irregularidadesEntidadesAtencion
  deriving DecidableEq, Repr, BEq

inductive OrganoCompetenteAdminArt235 where
  | juntaCantonalProteccion
  | organoRegistroYAutorizacion
  deriving DecidableEq, Repr, BEq

inductive SujetoInfractorArt245 where
  | particularOEntidadInfraccionMulta
  | miembroConsejoOJunta
  | infractorPenaPrivativaLibertad
  deriving DecidableEq, Repr, BEq

inductive AutoridadSancionadoraArt245 where
  | juntaProteccionCanton
  | juezNinezYAdolescencia
  | jurisdiccionPenal
  deriving DecidableEq, Repr, BEq

inductive SancionProgresivaEntidadArt247 where
  | suspensionCincoDias
  | suspensionUnMes
  | clausuraDefinitiva
  deriving DecidableEq, Repr, BEq

inductive InfraccionEducativaArt249 where
  | negarParticipacionEstudiantil
  | negarseAOirNNA
  | discriminacionIngreso
  | negarMatriculaInjustificadamente
  | expulsionSinDebidoProceso
  | sancionDisciplinariaSinDefensa
  | violacionDiversidadCultural
  deriving DecidableEq, Repr, BEq

inductive InfraccionMediosYEspectaculosArt250 where
  | omitirClasificacionEdad
  | publicacionesProhibidasArt46
  | admitirMenoresEspectaculoInadecuado
  | participacionContenidosInadecuados
  deriving DecidableEq, Repr, BEq

inductive InfraccionPrivacidadImagenArt251 where
  | identificarAdolescenteProcesoPenal
  | exhibirIdentidadVictimaMaltratoOAbuso
  | divulgarAntecedentesAdolescenteArt53
  | usarImagenSinAutorizacion
  | explotarImagenDiscapacidad
  deriving DecidableEq, Repr, BEq

inductive TipoServidorInfractorArt252 where
  | servidorPublicoAdministrativo
  | servidorFuncionJudicial
  deriving DecidableEq, Repr, BEq

inductive OrganoJusticiaEspecializadaArt259 where
  | juzgadoNinezYAdolescencia
  | juzgadoAdolescentesInfractores
  deriving DecidableEq, Repr, BEq

inductive CriterioFueroProteccionArt266 where
  | lugarViolacionDerecho
  | domicilioDemandado
  | domicilioAccionante
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 179 CONA: seguimiento post-adopción nacional durante 5 años:
    año 1 = 3 informes, año 2 = 2 informes, años 3–5 = 1 informe por año. -/
def duracionSeguimientoNacionalAniosArt179 : Anios := ⟨5⟩
def informesAnio1Art179 : Nat := 3
def informesAnio2Art179 : Nat := 2
def informesAnio3a5Art179 : Nat := 1

def informesMinimosSeguimientoNacionalArt179 (anio : Nat) : Nat :=
  if anio ≥ 3 && anio ≤ duracionSeguimientoNacionalAniosArt179.valor then informesAnio3a5Art179
  else if anio == 2 then informesAnio2Art179
  else if anio == 1 then informesAnio1Art179
  else 0

/-- Art. 180 CONA: adopción internacional (domicilio habitual en otro Estado con convenio,
    o extranjeros domiciliados en Ecuador < 3 años; residencia mínima 3 años en tercer país). -/
def umbralDomicilioEcuadorAniosArt180 : Anios := ⟨3⟩
def minResidenciaTercerPaisAniosArt180 : Anios := ⟨3⟩

def esAdopcionInternacionalYCumpleResidenciaArt180
    (domicilioEnOtroEstadoConvenio extranjeroEnEcuador : Bool)
    (aniosDomicilioEcuador aniosResidenciaTercerPaisConvenio : Anios)
    (domiciliadoEnPaisOrigen : Bool) : Bool :=
  let califica :=
    domicilioEnOtroEstadoConvenio ||
    (extranjeroEnEcuador && decide (aniosDomicilioEcuador.valor < umbralDomicilioEcuadorAniosArt180.valor))
  let residenciaOk :=
    domiciliadoEnPaisOrigen ||
    decide (aniosResidenciaTercerPaisConvenio.valor ≥ minResidenciaTercerPaisAniosArt180.valor)
  califica && residenciaOk

/-- Art. 181 CONA: adopción internacional solo por entidades creadas y autorizadas exclusivamente. -/
def entidadAutorizadaAdopcionInternacionalArt181 (creadaYAutorizadaExclusivamente : Bool) : Bool :=
  creadaYAutorizadaExclusivamente

/-- Art. 182 CONA: requisitos concurrentes de la adopción internacional (convenios CDN y La Haya,
    garantías equivalentes, requisitos Art. 159 y generales). -/
def adopcionInternacionalAdmisibleArt182
    (convenioVigenteConCDNLaHaya garantiasIgualesOSuperiores cumpleArt159YGenerales : Bool) : Bool :=
  convenioVigenteConCDNLaHaya && garantiasIgualesOSuperiores && cumpleArt159YGenerales

/-- Art. 183 CONA: canal institucional autorizado para presentar solicitud desde el extranjero. -/
def canalPresentacionSolicitudExtranjeroValidoArt183
    (institucionPublicaDomicilio institucionPrivadaAcreditadaYAutorizadaMIES : Bool) : Bool :=
  institucionPublicaDomicilio || institucionPrivadaAcreditadaYAutorizadaMIES

/-- Art. 184 CONA: UTE emite informe e idoneidad en máx. 30 días; subsanación de omisiones en máx. 60 días. -/
def plazoInformeUTEInternacionalDiasArt184 : Dias := ⟨30⟩
def plazoSubsanacionInternacionalDiasArt184 : Dias := ⟨60⟩

def tramiteAdopcionInternacionalEnPlazoArt184
    (diasInformeUTE : Dias) (tuvoOmisiones : Bool) (diasSubsanacion : Dias) : Bool :=
  decide (diasInformeUTE.valor ≤ plazoInformeUTEInternacionalDiasArt184.valor) &&
  (!tuvoOmisiones || decide (diasSubsanacion.valor ≤ plazoSubsanacionInternacionalDiasArt184.valor))

/-- Art. 185 CONA: salida del país del adoptado requiere compañía de adoptante y certificado Art. 17.d La Haya. -/
def salidaAdoptadoInternacionalAutorizadaArt185
    (acompanadoPorAdoptante certificadoLaHayaArt17d : Bool) : Bool :=
  acompanadoPorAdoptante && certificadoLaHayaArt17d

/-- Art. 186 CONA: seguimiento internacional durante 2 años (cada 4 meses en año 1; cada 6 meses en año 2). -/
def duracionSeguimientoInternacionalAniosArt186 : Anios := ⟨2⟩
def periodicidadPrimerAnioMesesArt186 : Meses := ⟨4⟩
def periodicidadSegundoAnioMesesArt186 : Meses := ⟨6⟩

def seguimientoInternacionalCumplidoArt186
    (anio : Nat) (intervaloMeses : Meses) (informePresentado : Bool) : Bool :=
  if anio > duracionSeguimientoInternacionalAniosArt186.valor then true
  else if anio == 1 then
    informePresentado && decide (intervaloMeses.valor ≤ periodicidadPrimerAnioMesesArt186.valor)
  else if anio == 2 then
    informePresentado && decide (intervaloMeses.valor ≤ periodicidadSegundoAnioMesesArt186.valor)
  else false

/-- Art. 187 CONA: 7 obligaciones concurrentes de entidades de adopción internacional. -/
def entidadInternacionalCumpleObligacionesArt187
    (repLegalEcuador convenioVigente autorizacionPaisDomicilio registroMIES capacidadSeguimiento informaGastos accesoControl : Bool) : Bool :=
  repLegalEcuador && convenioVigente && autorizacionPaisDomicilio &&
  registroMIES && capacidadSeguimiento && informaGastos && accesoControl

/-- Art. 188 CONA: requisitos mínimos de convenios internacionales de adopción. -/
def convenioAdopcionInternacionalValidoArt188
    (requisitosNoInferioresNacionales evaluacion rendicionCuentas remisionInformes : Bool) : Bool :=
  requisitosNoInferioresNacionales && evaluacion && rendicionCuentas && remisionInformes

/-- Art. 189 CONA: equiparación plena de derechos de adoptados extranjeros radicados en Ecuador. -/
def equiparacionDerechosAdoptadoExtranjeroArt189 (radicadoDefinitivamente : Bool) : Bool :=
  radicadoDefinitivamente

/-- Art. 190 CONA: finalidad articuladora del Sistema Nacional Descentralizado de Protección Integral. -/
def integraSistemaProteccionIntegralArt190 (coordinaPoliticasYRestitucion : Bool) : Bool :=
  coordinaPoliticasYRestitucion

/-- Art. 192 CONA: 3 niveles de organismos del SNDPINA. -/
def totalNivelesSNDPINAArt192 : Nat := 3

def nivelPerteneceOrganismoArt192 (n : NivelOrganismoSNDPINAArt192) (nivelNumero : Nat) : Bool :=
  match n with
  | .rectoriaPlanificacionControl => decide (nivelNumero == 1)
  | .proteccionDefensaExigibilidad => decide (nivelNumero == 2)
  | .ejecucionPoliticasProgramas => decide (nivelNumero == totalNivelesSNDPINAArt192)

/-- Art. 192.1 CONA: interoperabilidad de registros para prevenir reclutamiento de NNA,
    prohibición de criminalizar/estigmatizar y anonimización para estadísticas. -/
def usoDatosInteroperablesPermitidoArt192_1
    (estrictamenteNecesario finCriminalizanteOEstigmatizante esUsoEstadistico anonimizado : Bool) : Bool :=
  estrictamenteNecesario && !finCriminalizanteOEstigmatizante && (!esUsoEstadistico || anonimizado)

/-- Art. 193 CONA: 5 tipos de políticas de protección integral del SNDPINA. -/
def totalTiposPoliticaArt193 : Nat := 5

def politicaProteccionReconocidaArt193 (_ : TipoPoliticaProteccionArt193) (cantidadTipos : Nat) : Bool :=
  decide (cantidadTipos ≤ totalTiposPoliticaArt193)

/-- Art. 195 CONA: competencias vigentes del Ministerio rector de inclusión económica y social. -/
def competenciaAsignadaRectorArt195 (c : CompetenciaRectorArt195) (esMinisterioRector : Bool) : Bool :=
  match c with
  | .politicaNacionalProteccion => esMinisterioRector
  | .politicaNacionalAdopciones => esMinisterioRector
  | .comitesAsignacionFamiliar => esMinisterioRector
  | .autoridadesCentralesConvenios => esMinisterioRector
  | .representantesInternacionales => esMinisterioRector
  | .promoverInstrumentosInternacionales => esMinisterioRector

/-- Art. 205 CONA: Juntas Cantonales de Protección con autonomía administrativa/funcional y financiamiento municipal. -/
def juntaCantonalValidaArt205 (autonomiaAdminYFuncional financiadaPorMunicipio : Bool) : Bool :=
  autonomiaAdminYFuncional && financiadaPorMunicipio

/-- Art. 206 CONA: atribuciones de Juntas Cantonales y reporte de alerta de reclutamiento en máx. 48 horas. -/
def plazoReporteAlertaReclutamientoHorasArt206 : Horas := ⟨48⟩

def reporteAlertaReclutamientoEnPlazoArt206 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoReporteAlertaReclutamientoHorasArt206.valor)

/-- Art. 207 CONA: integración de Junta Cantonal (3 principales, 3 años, máx. 1 reelección = 2 períodos). -/
def miembrosPrincipalesJuntaArt207 : Nat := 3
def duracionPeriodoJuntaAniosArt207 : Anios := ⟨3⟩
def maxPeriodosConReeleccionArt207 : Nat := 2

def integracionYReeleccionJuntaValidaArt207
    (miembrosPrincipales : Nat) (duracionAnios : Anios) (periodosTotales : Nat) : Bool :=
  decide (miembrosPrincipales == miembrosPrincipalesJuntaArt207) &&
  decide (duracionAnios.valor == duracionPeriodoJuntaAniosArt207.valor) &&
  decide (periodosTotales ≥ 1 && periodosTotales ≤ maxPeriodosConReeleccionArt207)

/-- Art. 208 CONA: otros organismos del sistema y especialización obligatoria de la Policía Especializada. -/
def habilitadoOrganismoComplementarioArt208
    (o : OrganismoComplementarioArt208) (aproboCursoEspecializacion : Bool) : Bool :=
  match o with
  | .defensoriaDelPueblo => true
  | .defensoriasComunitarias => true
  | .policiaEspecializadaNNA => aproboCursoEspecializacion

/-- Art. 209 CONA: organismos de ejecución integrados por entidades públicas y privadas de atención. -/
def esOrganismoEjecucionArt209 (esEntidadAtencionAutorizada : Bool) : Bool :=
  esEntidadAtencionAutorizada

/-- Art. 211 CONA: obligaciones generales de entidades de atención (incl. notificación simultánea por reclutamiento). -/
def entidadCumpleObligacionesGeneralesArt211
    (cumpleEstandaresCalidadHigiene mantieneExpedientes notificaAmenazaYReclutamiento : Bool) : Bool :=
  cumpleEstandaresCalidadHigiene && mantieneExpedientes && notificaAmenazaYReclutamiento

/-- Art. 212 CONA: vigencia de 2 años renovables del registro de entidades de atención. -/
def vigenciaRegistroEntidadAniosArt212 : Anios := ⟨2⟩

def registroEntidadVigenteArt212 (aniosDesdeRegistro : Anios) (revocadoMotivadamente : Bool) : Bool :=
  !revocadoMotivadamente && decide (aniosDesdeRegistro.valor ≤ vigenciaRegistroEntidadAniosArt212.valor)

/-- Art. 213 CONA: control al menos 1 vez al año (≤ 12 meses), multas USD 500–5000 (doble reincidencia),
    y suspensión de 3 meses a 2 años (24 meses). -/
def maxIntervaloFiscalizacionMesesArt213 : Meses := ⟨12⟩
def minMultaEntidadUSDArt213 : DolaresUSD := ⟨500⟩
def maxMultaEntidadUSDArt213 : DolaresUSD := ⟨5000⟩
def minSuspensionEntidadMesesArt213 : Meses := ⟨3⟩
def maxSuspensionEntidadMesesArt213 : Meses := ⟨24⟩
def factorReincidenciaMultaEntidadArt213 : Nat := 2

def fiscalizacionOportunaArt213 (mesesDesdeUltima : Meses) : Bool :=
  decide (mesesDesdeUltima.valor ≤ maxIntervaloFiscalizacionMesesArt213.valor)

def multaEntidadEnRangoArt213 (multaUSD : DolaresUSD) (reincidente : Bool) : Bool :=
  let mult := if reincidente then factorReincidenciaMultaEntidadArt213 else 1
  decide (multaUSD.valor ≥ minMultaEntidadUSDArt213.valor * mult &&
          multaUSD.valor ≤ maxMultaEntidadUSDArt213.valor * mult)

def suspensionEntidadEnRangoArt213 (mesesSuspension : Meses) : Bool :=
  decide (mesesSuspension.valor ≥ minSuspensionEntidadMesesArt213.valor &&
          mesesSuspension.valor ≤ maxSuspensionEntidadMesesArt213.valor)

/-- Art. 214 CONA: deber de entidades educativas y de salud de cumplir medidas de protección y estándares. -/
def cumplimientoObligatorioEducacionYSaludArt214 (cumpleMedidasYResoluciones cumpleEstandares : Bool) : Bool :=
  cumpleMedidasYResoluciones && cumpleEstandares

/-- Art. 215 CONA: preferencia de medidas que protejan y desarrollen vínculos familiares y comunitarios. -/
def medidaProteccionPreferenteArt215 (protegeVinculosFamiliaresYComunitarios : Bool) : Bool :=
  protegeVinculosFamiliaresYComunitarios

/-- Art. 216 CONA: posibilidad de decretar una o más medidas simultáneas o sucesivas sin obstar sanciones. -/
def minMedidasAcumulablesArt216 : Nat := 1

def medidasAcumulablesValidoArt216 (cantidadMedidas : Nat) : Bool :=
  decide (cantidadMedidas ≥ minMedidasAcumulablesArt216)

/-- Art. 217 CONA: clasificación de medidas administrativas/judiciales y custodia de emergencia hasta 72 horas. -/
def maxCustodiaEmergenciaHorasArt217 : Horas := ⟨72⟩

def esMedidaJudicialArt217 (m : TipoMedidaProteccionArt217) : Bool :=
  match m with
  | .judicialAcogimientoFamiliar => true
  | .judicialAcogimientoInstitucional => true
  | .judicialAdopcion => true
  | _ => false

def custodiaEmergenciaEnPlazoArt217 (horas : Horas) : Bool :=
  decide (horas.valor ≤ maxCustodiaEmergenciaHorasArt217.valor)

/-- Art. 218 CONA: competencia por tipo de medida (medidas judiciales exclusivas de Jueces). -/
def autoridadCompetenteMedidaArt218
    (auth : AutoridadMedidaArt218) (esMedidaJudicial casoExpresoEntidad : Bool) : Bool :=
  match auth with
  | .juezNinezYAdolescencia => true
  | .juntaCantonalProteccion => !esMedidaJudicial
  | .entidadAtencion => !esMedidaJudicial && casoExpresoEntidad

/-- Art. 218.1 CONA: al calificar medida judicial, juez ordena investigación Art. 268 y oficios
    para ubicar progenitores y parientes hasta 3er grado de consanguinidad. -/
def gradoBusquedaParientesMedidaArt218_1 : Nat := 3

def calificacionMedidaJudicialCompletaArt218_1
    (ordenaInvestigacionArt268 oficiaRegistrosPublicos : Bool) (gradoBusqueda : Nat) : Bool :=
  ordenaInvestigacionArt268 && oficiaRegistrosPublicos &&
  decide (gradoBusqueda == gradoBusquedaParientesMedidaArt218_1)

/-- Art. 219 CONA: seguimiento periódico y sustitución/modificación/revocatoria por la autoridad emisora. -/
def modificacionMedidaPorAutoridadArt219 (esAutoridadQueImpuso realizaSeguimiento : Bool) : Bool :=
  esAutoridadQueImpuso && realizaSeguimiento

/-- Art. 220 CONA: naturaleza temporal del acogimiento familiar orientada a la reinserción biológica. -/
def acogimientoFamiliarNaturalezaValidaArt220 (esMedidaTemporal buscaReinsercion : Bool) : Bool :=
  esMedidaTemporal && buscaReinsercion

/-- Art. 221 CONA: la sola pobreza de progenitores o parientes hasta 3er grado no justifica acogimiento familiar. -/
def gradoParientesPobrezaNoSuficienteArt221 : Nat := 3

def procedeAcogimientoPorSolaPobrezaArt221 (gradoConsanguinidad : Nat) (otraCausalGrave : Bool) : Bool :=
  if gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ gradoParientesPobrezaNoSuficienteArt221 then
    otraCausalGrave
  else true

/-- Art. 222 CONA: 4 condiciones obligatorias de ejecución del acogimiento familiar. -/
def acogimientoCumpleCondicionesArt222
    (hogarCalificado viviendaComunitaria socializacionYEstabilidad contextoPersonalizado : Bool) : Bool :=
  hogarCalificado && viviendaComunitaria && socializacionYEstabilidad && contextoPersonalizado

/-- Art. 223 CONA: aporte económico mensual de parientes hasta 3er grado (o Estado/GAD),
    fijado semestralmente (cada 6 meses) por el Juez. -/
def gradoFamiliaresAporteArt223 : Nat := 3
def periodicidadFijacionAporteMesesArt223 : Meses := ⟨6⟩

def fijacionAporteAcogimientoValidaArt223
    (gradoConsanguinidad : Nat) (subsidioEstatalPorImposibilidad : Bool) (mesesDesdeUltimaFijacion : Meses) : Bool :=
  let obligadoOk :=
    (gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ gradoFamiliaresAporteArt223) ||
    subsidioEstatalPorImposibilidad
  obligadoOk && decide (mesesDesdeUltimaFijacion.valor ≤ periodicidadFijacionAporteMesesArt223.valor)

/-- Art. 224 CONA: ejecución a través de familias registradas en entidad autorizada con programa de formación. -/
def entidadEjecutoraAcogimientoAutorizadaArt224 (familiaRegistrada programaFormacion : Bool) : Bool :=
  familiaRegistrada && programaFormacion

/-- Art. 225 CONA: prelación de familia acogiente e inscripción obligatoria en programa de capacitación. -/
def prelacionAcogimientoValidaArt225
    (p : PrelacionAcogimientoArt225) (existeFamiliaEntregada inscritaEnPrograma : Bool) : Bool :=
  match p with
  | .familiaEntregadaPorProgenitores => inscritaEnPrograma
  | .familiaAfinEtniaCultura => !existeFamiliaEntregada && inscritaEnPrograma

/-- Art. 226 CONA: obligaciones específicas de entidades que ejecutan acogimiento familiar. -/
def entidadCumpleObligacionesAcogimientoArt226
    (presentoProyectos informaPeriodicamente participaEsclarecimiento agotaReinsercion : Bool) : Bool :=
  presentoProyectos && informaPeriodicamente && participaEsclarecimiento && agotaReinsercion

/-- Art. 227 CONA: derechos y deberes en acogimiento familiar de progenitores y parientes hasta 3er grado. -/
def gradoFamiliaresDerechosDeberesArt227 : Nat := 3

def titularDerechosDeberesAcogimientoArt227
    (esProgenitor : Bool) (gradoConsanguinidad : Nat) (familiaPreviaPorAusencia : Bool) : Bool :=
  esProgenitor ||
  (gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ gradoFamiliaresDerechosDeberesArt227) ||
  familiaPreviaPorAusencia

/-- Art. 228 CONA: derechos y deberes específicos del NNA en acogimiento familiar. -/
def derechoAcogidoReconocidoArt228 (_ : DerechoDeberAcogidoArt228) (enAcogimientoFamiliar : Bool) : Bool :=
  enAcogimientoFamiliar

/-- Art. 229 CONA: causales taxativas de terminación del acogimiento familiar. -/
def terminaAcogimientoFamiliarArt229 (_ : CausalFinAcogimientoFamiliarArt229) (verificada : Bool) : Bool :=
  verificada

/-- Art. 230 CONA: prohibición absoluta de lucro en el acogimiento familiar. -/
def lucroAcogimientoPermitidoArt230 (obtieneLucro : Bool) : Bool :=
  !obtieneLucro

/-- Art. 231 CONA: opción prioritaria para adopción a favor de acogientes familiares que cumplan requisitos. -/
def tieneOpcionPrioritariaAdopcionArt231 (tuvoEnAcogimientoFamiliar cumpleRequisitosLegales : Bool) : Bool :=
  tuvoEnAcogimientoFamiliar && cumpleRequisitosLegales

/-- Art. 232 CONA: acogimiento institucional solo como último recurso cuando no sea posible el familiar. -/
def procedeAcogimientoInstitucionalArt232 (posibleAcogimientoFamiliar entidadAutorizada : Bool) : Bool :=
  !posibleAcogimientoFamiliar && entidadAutorizada

/-- Art. 233 CONA: causales taxativas de terminación del acogimiento institucional. -/
def terminaAcogimientoInstitucionalArt233
    (_ : CausalFinAcogimientoInstitucionalArt233) (verificada : Bool) : Bool :=
  verificada

/-- Art. 235 CONA: distribución de competencia en el procedimiento administrativo de protección. -/
def organoCompetenteAsuntoAdminArt235 (a : AsuntoProcedimientoAdminArt235) : OrganoCompetenteAdminArt235 :=
  match a with
  | .medidasProteccionAmenazaOViolacion => .juntaCantonalProteccion
  | .infraccionesSancionadasConAmonestacion => .juntaCantonalProteccion
  | .irregularidadesEntidadesAtencion => .organoRegistroYAutorizacion

/-- Art. 236 CONA: legitimación activa en acción administrativa (familia hasta 4to consanguinidad y 2do afinidad). -/
def maxConsangAccionAdminArt236 : Nat := 4
def maxAfinidadAccionAdminArt236 : Nat := 2

def legitimadoAccionAdminArt236
    (esNNAAfectado esDefensoriaPuebloOComunitaria tieneInteres : Bool)
    (gradoConsang gradoAfinidad : Nat) : Bool :=
  let famConsang := gradoConsang ≥ 1 && gradoConsang ≤ maxConsangAccionAdminArt236
  let famAfin := gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxAfinidadAccionAdminArt236
  esNNAAfectado || esDefensoriaPuebloOComunitaria || tieneInteres || famConsang || famAfin

/-- Art. 237 CONA: avocamiento y señalamiento de audiencia dentro de las 48 horas de conocida la denuncia. -/
def plazoAvocamientoDenunciaHorasArt237 : Horas := ⟨48⟩

def avocamientoEnPlazoArt237 (horasDesdeDenuncia : Horas) (citacionValida : Bool) : Bool :=
  decide (horasDesdeDenuncia.valor ≤ plazoAvocamientoDenunciaHorasArt237.valor) && citacionValida

/-- Art. 238 CONA: audiencia de contestación y convocatoria a audiencia de prueba dentro de 5 días hábiles. -/
def plazoAudienciaPruebaDiasArt238 : Dias := ⟨5⟩

def audienciaPruebaEnPlazoArt238 (diasHabilesDesdeAudiencia : Dias) (conciliaron : Bool) : Bool :=
  conciliaron || decide (diasHabilesDesdeAudiencia.valor ≤ plazoAudienciaPruebaDiasArt238.valor)

/-- Art. 239 CONA: receso probatorio excepcional de hasta 3 días hábiles. -/
def maxRecesoPruebaDiasArt239 : Dias := ⟨3⟩

def recesoPruebaValidoArt239 (diasHabilesReceso : Dias) : Bool :=
  decide (diasHabilesReceso.valor ≤ maxRecesoPruebaDiasArt239.valor)

/-- Art. 240 CONA: resolución definitiva en máx. 2 días hábiles y cumplimiento en máx. 5 días (o inmediato si urgente). -/
def plazoResolucionAdminDiasArt240 : Dias := ⟨2⟩
def plazoCumplimientoNoUrgenteDiasArt240 : Dias := ⟨5⟩

def resolucionYCumplimientoEnPlazoArt240
    (diasResolucion : Dias) (esUrgente cumplimientoInmediato : Bool) (diasCumplimiento : Dias) : Bool :=
  decide (diasResolucion.valor ≤ plazoResolucionAdminDiasArt240.valor) &&
  (if esUrgente then cumplimientoInmediato
   else decide (diasCumplimiento.valor ≤ plazoCumplimientoNoUrgenteDiasArt240.valor))

/-- Art. 241 CONA: plazos de recursos de reposición y apelación (sin efecto suspensivo):
    interposición 3 días, resolución reposición 48 h, remisión apelación 48 h,
    audiencia apelación 72 h, sentencia apelación 5 días. -/
def terminoInterposicionRecursoDiasArt241 : Dias := ⟨3⟩
def terminoResolucionReposicionHorasArt241 : Horas := ⟨48⟩
def plazoRemisionApelacionHorasArt241 : Horas := ⟨48⟩
def terminoAudienciaApelacionHorasArt241 : Horas := ⟨72⟩
def plazoSentenciaApelacionDiasArt241 : Dias := ⟨5⟩

def recursoAdminEnPlazosArt241
    (diasInterposicion : Dias) (horasReposicion horasRemision horasAudiencia : Horas)
    (diasSentencia : Dias) (suspendeEjecucion : Bool) : Bool :=
  !suspendeEjecucion &&
  decide (diasInterposicion.valor ≤ terminoInterposicionRecursoDiasArt241.valor) &&
  decide (horasReposicion.valor ≤ terminoResolucionReposicionHorasArt241.valor) &&
  decide (horasRemision.valor ≤ plazoRemisionApelacionHorasArt241.valor) &&
  decide (horasAudiencia.valor ≤ terminoAudienciaApelacionHorasArt241.valor) &&
  decide (diasSentencia.valor ≤ plazoSentenciaApelacionDiasArt241.valor)

/-- Art. 242 CONA: continuación de oficio tras desistimiento cuando es necesario para proteger derechos. -/
def puedeContinuarTrasDesistimientoArt242 (necesarioParaProteccion : Bool) : Bool :=
  necesarioParaProteccion

/-- Art. 243 CONA: duración máxima absoluta de 30 días hábiles del procedimiento administrativo. -/
def duracionMaximaProcedimientoAdminDiasArt243 : Dias := ⟨30⟩

def duracionProcedimientoAdminValidaArt243 (diasHabilesTotales : Dias) : Bool :=
  decide (diasHabilesTotales.valor ≤ duracionMaximaProcedimientoAdminDiasArt243.valor)

/-- Art. 244 CONA: multa de USD 50 a 100 por denegación indebida de trámite. -/
def minMultaDenegacionUSDArt244 : DolaresUSD := ⟨50⟩
def maxMultaDenegacionUSDArt244 : DolaresUSD := ⟨100⟩

def multaDenegacionTramiteEnRangoArt244 (multaUSD : DolaresUSD) : Bool :=
  decide (multaUSD.valor ≥ minMultaDenegacionUSDArt244.valor &&
          multaUSD.valor ≤ maxMultaDenegacionUSDArt244.valor)

/-- Art. 245 CONA: distribución de competencia sancionadora según el sujeto infractor. -/
def autoridadSancionadoraArt245 (s : SujetoInfractorArt245) : AutoridadSancionadoraArt245 :=
  match s with
  | .particularOEntidadInfraccionMulta => .juntaProteccionCanton
  | .miembroConsejoOJunta => .juezNinezYAdolescencia
  | .infractorPenaPrivativaLibertad => .jurisdiccionPenal

/-- Art. 246 CONA: destino al Fondo de Protección y jurisdicción coactiva municipal ante mora. -/
def cobroCoactivoMunicipalProcedeArt246 (enMoraPagoMulta : Bool) : Bool :=
  enMoraPagoMulta

/-- Art. 247 CONA: sanción progresiva adicional a entidades de atención (1ra: 5 días, 2da: 1 mes, 3ra: clausura). -/
def suspensionPrimeraVezDiasArt247 : Dias := ⟨5⟩
def suspensionSegundaVezMesesArt247 : Meses := ⟨1⟩
def umbralClausuraReincidenciaArt247 : Nat := 3

def sancionEntidadPorReincidenciaArt247 (numeroInfraccion : Nat) (diasSusp mesesSusp : Nat) : SancionProgresivaEntidadArt247 :=
  if numeroInfraccion ≥ umbralClausuraReincidenciaArt247 then .clausuraDefinitiva
  else if numeroInfraccion == 2 && mesesSusp ≤ suspensionSegundaVezMesesArt247.valor then .suspensionUnMes
  else if diasSusp ≤ suspensionPrimeraVezDiasArt247.valor then .suspensionCincoDias
  else .suspensionUnMes

/-- Art. 248 CONA: multa general residual de USD 100 a 500 por cada amenaza o violación sin sanción especial. -/
def minMultaGeneralUSDArt248 : DolaresUSD := ⟨100⟩
def maxMultaGeneralUSDArt248 : DolaresUSD := ⟨500⟩

def multaGeneralEnRangoArt248 (multaUSD : DolaresUSD) : Bool :=
  decide (multaUSD.valor ≥ minMultaGeneralUSDArt248.valor &&
          multaUSD.valor ≤ maxMultaGeneralUSDArt248.valor)

/-- Art. 249 CONA: infracciones de establecimientos educativos sancionadas con multa de USD 100 a 500
    sin eximir la restitución del derecho violado. -/
def sancionInfraccionEducativaValidaArt249
    (_ : InfraccionEducativaArt249) (multaUSD : DolaresUSD) (restituyeDerecho : Bool) : Bool :=
  multaGeneralEnRangoArt248 multaUSD && restituyeDerecho

/-- Art. 250 CONA: infracciones de medios de comunicación y espectáculos sancionadas con multa Art. 249. -/
def sancionInfraccionMediosValidaArt250
    (_ : InfraccionMediosYEspectaculosArt250) (multaUSD : DolaresUSD) : Bool :=
  multaGeneralEnRangoArt248 multaUSD

/-- Art. 251 CONA: infracciones de privacidad, imagen y datos sancionadas con multa Art. 248. -/
def sancionInfraccionImagenValidaArt251
    (_ : InfraccionPrivacidadImagenArt251) (multaUSD : DolaresUSD) : Bool :=
  multaGeneralEnRangoArt248 multaUSD

/-- Art. 252 CONA: infracciones en adopción y retardo injustificado (multa Art. 248 / Art. 105.2 COFJ;
    destitución por reincidencia previo debido proceso). -/
def sancionAdopcionYRetardoValidaArt252
    (t : TipoServidorInfractorArt252) (reincidente destituidoConDebProceso : Bool) (multaUSD : DolaresUSD) : Bool :=
  if reincidente then destituidoConDebProceso
  else match t with
       | .servidorPublicoAdministrativo => multaGeneralEnRangoArt248 multaUSD
       | .servidorFuncionJudicial => !destituidoConDebProceso

/-- Art. 253 CONA: infracciones varias (incl. proselitismo < 16 años y venta de alcohol/cigarrillos a < 18 años). -/
def edadMinimaProselitismoArt253 : Nat := 16
def edadMinimaAlcoholCigarrillosArt253 : Nat := 18

def constituyeInfraccionProselitismoOVentaArt253
    (esProselitismo edadNNAProselitismo : Nat) (esVentaAlcoholOCigarrillos edadComprador : Nat) : Bool :=
  (esProselitismo == 1 && decide (edadNNAProselitismo < edadMinimaProselitismoArt253)) ||
  (esVentaAlcoholOCigarrillos == 1 && decide (edadComprador < edadMinimaAlcoholCigarrillosArt253))

/-- Art. 254 CONA: multa de USD 3 por cada día hábil o fracción de retardo injustificado. -/
def multaPorDiaRetardoUSDArt254 : DolaresUSD := ⟨3⟩

def calcularMultaRetardoUSDArt254 (diasHabilesOFraccionExceso : Dias) : DolaresUSD :=
  ⟨diasHabilesOFraccionExceso.valor * multaPorDiaRetardoUSDArt254.valor⟩

/-- Art. 257 CONA: garantías del debido proceso en todo procedimiento judicial bajo COGEP. -/
def garantiasDebidoProcesoCumplidasArt257
    (defensa contradiccion impugnacion inmediacion derechoOido : Bool) : Bool :=
  defensa && contradiccion && impugnacion && inmediacion && derechoOido

/-- Art. 258 CONA: declaración reservada y sin juramento de NNA ofendido por infracción penal. -/
def declaracionNNAVictimaValidaArt258
    (sinJuramento conRepresentanteOCurador reservada atentaInteresSuperior presenciaPartes : Bool) : Bool :=
  sinJuramento && conRepresentanteOCurador && reservada && (!presenciaPartes || !atentaInteresSuperior)

/-- Art. 259 CONA: órganos de la Administración de Justicia Especializada de Niñez y Adolescencia. -/
def organoJusticiaEspecializadaValidoArt259
    (o : OrganoJusticiaEspecializadaArt259) (esAsuntoResponsabilidadAdolescente : Bool) : Bool :=
  match o with
  | .juzgadoNinezYAdolescencia => !esAsuntoResponsabilidadAdolescente
  | .juzgadoAdolescentesInfractores => esAsuntoResponsabilidadAdolescente

/-- Art. 260 CONA: valor pericial de informes de la Oficina Técnica auxiliar. -/
def informeOficinaTecnicaTieneValorPericialArt260 (emitidoPorOficinaTecnica : Bool) : Bool :=
  emitidoPorOficinaTecnica

/-- Art. 262 CONA: competencia de Jueces de Adolescentes Infractores y supletoria de Juez de Familia/Niñez. -/
def juezCompetenteAdolescentesInfractoresArt262
    (existeJuezAdolescentesEnCanton esJuezAdolescentes esJuezFamiliaNinez : Bool) : Bool :=
  if existeJuezAdolescentesEnCanton then esJuezAdolescentes
  else esJuezAdolescentes || esJuezFamiliaNinez

/-- Art. 263 CONA: requisitos de concurso de oposición y merecimientos especializado para Juez de Niñez. -/
def candidatoJuezNinezAptoArt263 (cumpleLOFJ aproboConcursoEspecializadoCONA : Bool) : Bool :=
  cumpleLOFJ && aproboConcursoEspecializadoCONA

/-- Art. 264 CONA: objeto de la acción judicial de protección para derechos colectivos y difusos. -/
def objetoAccionJudicialProteccionArt264 (derechoColectivoODifuso conductaPosible : Bool) : Bool :=
  derechoColectivoODifuso && conductaPosible

/-- Art. 265 CONA: legitimación activa en acción judicial de protección (Junta, Defensoría del Pueblo,
    o cualquier persona > 15 años con patrocinio de abogado). -/
def edadMinimaAccionJudicialProteccionArt265 : Nat := 15

def legitimadoAccionJudicialProteccionArt265
    (esJuntaODefensoriaPueblo : Bool) (edadPersona : Nat) (patrocinioAbogado : Bool) : Bool :=
  esJuntaODefensoriaPueblo ||
  (decide (edadPersona > edadMinimaAccionJudicialProteccionArt265) && patrocinioAbogado)

/-- Art. 266 CONA: competencia territorial electiva para acción judicial de protección. -/
def fueroJudicialProteccionValidoArt266
    (c : CriterioFueroProteccionArt266) (elegidoPorAccionante : Bool) : Bool :=
  match c with
  | .lugarViolacionDerecho => elegidoPorAccionante
  | .domicilioDemandado => elegidoPorAccionante
  | .domicilioAccionante => elegidoPorAccionante

/-- Art. 267 CONA: sustanciación en procedimiento sumario garantizando contradicción y tutela efectiva. -/
def tramiteAccionProteccionSumarioValidoArt267
    (esProcedimientoSumario garantizaContradiccionYDebProceso : Bool) : Bool :=
  esProcedimientoSumario && garantizaContradiccionYDebProceso

/-- Art. 268 CONA: investigación policial y técnica para ubicar NNA y parientes hasta 3er grado. -/
def gradoParientesInvestigacionArt268 : Nat := 3

def objetoInvestigacionPolicialValidoArt268 (ubicarNNA : Bool) (gradoParienteBuscado : Nat) : Bool :=
  ubicarNNA || decide (gradoParienteBuscado ≥ 1 && gradoParienteBuscado ≤ gradoParientesInvestigacionArt268)

/-- Art. 269 CONA: plazo máximo de informe de investigación (2 meses, prórroga única máx. 1 mes,
    aclaración/ampliación en término de 3 días). -/
def plazoInvestigacionMesesArt269 : Meses := ⟨2⟩
def maxProrrogaInvestigacionMesesArt269 : Meses := ⟨1⟩
def terminoAclaracionInvestigacionDiasArt269 : Dias := ⟨3⟩

def investigacionPolicialEnPlazoArt269
    (mesesInforme : Meses) (conProrrogaJustificada : Bool) (mesesProrroga : Meses) (diasAclaracion : Dias) : Bool :=
  let limiteMeses :=
    if conProrrogaJustificada then
      plazoInvestigacionMesesArt269.valor + Nat.min mesesProrroga.valor maxProrrogaInvestigacionMesesArt269.valor
    else plazoInvestigacionMesesArt269.valor
  (!conProrrogaJustificada || decide (mesesProrroga.valor ≤ maxProrrogaInvestigacionMesesArt269.valor)) &&
  decide (mesesInforme.valor ≤ limiteMeses) &&
  decide (diasAclaracion.valor ≤ terminoAclaracionInvestigacionDiasArt269.valor)

/-- Art. 269.1 CONA: citación por Policía Especializada a parientes hasta 3er grado con validez plena. -/
def gradoParientesCitacionPolicialArt269_1 : Nat := 3

def citacionPolicialSurtidaArt269_1
    (gradoConsanguinidad : Nat) (avisoPrivacionYAdoptabilidad : Bool) : Bool :=
  decide (gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ gradoParientesCitacionPolicialArt269_1) &&
  avisoPrivacionYAdoptabilidad

/-- Art. 270 CONA: reinserción familiar (máx. 6 meses; prohibida en violencia sexual/reproductiva),
    tutela de parientes hasta 3er grado sin presunción biológica, y nulidad por omitir informe en
    demanda de privación por ausencia. -/
def gradoParientesTutelaArt270 : Nat := 3
def maxMesesReinsercionFamiliarArt270 : Meses := ⟨6⟩

def procedeReinsercionOTutelaArt270
    (separadoPorViolenciaSexualOReproductiva valoracionIndividualizadaFavorable : Bool)
    (mesesReinsercion : Meses) (esTutelaPariente : Bool) (gradoPariente : Nat) : Bool :=
  if separadoPorViolenciaSexualOReproductiva then false
  else if !valoracionIndividualizadaFavorable then false
  else if esTutelaPariente then
    decide (gradoPariente ≥ 1 && gradoPariente ≤ gradoParientesTutelaArt270)
  else
    decide (mesesReinsercion.valor ≤ maxMesesReinsercionFamiliarArt270.valor)

def demandaPrivacionPorAusenciaValidaArt270 (acompanaCopiaCertificadaInvestigacion : Bool) : Bool :=
  acompanaCopiaCertificadaInvestigacion

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque03 (105/105 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-179", categoria := .regla_determinista, resumen := "Seguimiento post-adopción nacional por 5 años (3 informes año 1, 2 año 2, 1 años 3–5).", funcionesAsociadas := ["duracionSeguimientoNacionalAniosArt179", "informesAnio1Art179", "informesAnio2Art179", "informesAnio3a5Art179", "informesMinimosSeguimientoNacionalArt179"] }
  , { unidadId := "art-180", categoria := .definicion, resumen := "Definición de adopción internacional y umbral de residencia menor o mínima de 3 años.", funcionesAsociadas := ["umbralDomicilioEcuadorAniosArt180", "minResidenciaTercerPaisAniosArt180", "esAdopcionInternacionalYCumpleResidenciaArt180"] }
  , { unidadId := "art-181", categoria := .regla_determinista, resumen := "Exclusividad de entidades expresamente creadas y autorizadas para adopción internacional.", funcionesAsociadas := ["entidadAutorizadaAdopcionInternacionalArt181"] }
  , { unidadId := "art-182", categoria := .regla_derrotable, resumen := "Requisitos de la adopción internacional (convenios CDN/La Haya, garantías equivalentes y Art. 159).", funcionesAsociadas := ["adopcionInternacionalAdmisibleArt182"] }
  , { unidadId := "art-183", categoria := .regla_determinista, resumen := "Presentación de solicitud de adoptantes domiciliados en el extranjero por entidades acreditadas.", funcionesAsociadas := ["canalPresentacionSolicitudExtranjeroValidoArt183"] }
  , { unidadId := "art-184", categoria := .regla_determinista, resumen := "Plazos UTE en adopción internacional: 30 días para informe e idoneidad y 60 días para rectificación.", funcionesAsociadas := ["plazoInformeUTEInternacionalDiasArt184", "plazoSubsanacionInternacionalDiasArt184", "tramiteAdopcionInternacionalEnPlazoArt184"] }
  , { unidadId := "art-185", categoria := .regla_determinista, resumen := "Requisitos de autorización judicial de salida del país en adopción internacional (La Haya Art. 17.d).", funcionesAsociadas := ["salidaAdoptadoInternacionalAutorizadaArt185"] }
  , { unidadId := "art-186", categoria := .regla_determinista, resumen := "Seguimiento internacional durante 2 años (cada 4 meses año 1, cada 6 meses año 2).", funcionesAsociadas := ["duracionSeguimientoInternacionalAniosArt186", "periodicidadPrimerAnioMesesArt186", "periodicidadSegundoAnioMesesArt186", "seguimientoInternacionalCumplidoArt186"] }
  , { unidadId := "art-187", categoria := .regla_determinista, resumen := "Siete obligaciones de las entidades intermediarias de adopción internacional.", funcionesAsociadas := ["entidadInternacionalCumpleObligacionesArt187"] }
  , { unidadId := "art-188", categoria := .regla_determinista, resumen := "Cláusulas mínimas obligatorias en convenios internacionales sobre adopción.", funcionesAsociadas := ["convenioAdopcionInternacionalValidoArt188"] }
  , { unidadId := "art-189", categoria := .regla_determinista, resumen := "Equiparación de derechos de NNA extranjeros adoptados radicados definitivamente en Ecuador.", funcionesAsociadas := ["equiparacionDerechosAdoptadoExtranjeroArt189"] }
  , { unidadId := "art-190", categoria := .definicion, resumen := "Definición del Sistema Nacional Descentralizado de Protección Integral (SNDPINA).", funcionesAsociadas := ["integraSistemaProteccionIntegralArt190"] }
  , { unidadId := "art-191", categoria := .no_operativa, resumen := "Principios generales programáticos rectores del SNDPINA.", funcionesAsociadas := [] }
  , { unidadId := "art-192", categoria := .definicion, resumen := "Estructura del SNDPINA integrada por 3 niveles de organismos.", funcionesAsociadas := ["NivelOrganismoSNDPINAArt192", "totalNivelesSNDPINAArt192", "nivelPerteneceOrganismoArt192"] }
  , { unidadId := "art-192-1", categoria := .regla_determinista, resumen := "Interoperabilidad de registros contra reclutamiento de NNA, no criminalización y anonimización.", funcionesAsociadas := ["usoDatosInteroperablesPermitidoArt192_1"] }
  , { unidadId := "art-193", categoria := .definicion, resumen := "Clasificación de los 5 tipos de políticas de protección integral.", funcionesAsociadas := ["TipoPoliticaProteccionArt193", "totalTiposPoliticaArt193", "politicaProteccionReconocidaArt193"] }
  , { unidadId := "art-194", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-195", categoria := .regla_determinista, resumen := "Competencias vigentes del Ministerio rector de inclusión económica y social en el Sistema.", funcionesAsociadas := ["CompetenciaRectorArt195", "competenciaAsignadaRectorArt195"] }
  , { unidadId := "art-196", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-197", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-198", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-199", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-200", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-201", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-202", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-203", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-204", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-205", categoria := .regla_determinista, resumen := "Autonomía administrativa y funcional y financiamiento municipal de Juntas Cantonales.", funcionesAsociadas := ["juntaCantonalValidaArt205"] }
  , { unidadId := "art-206", categoria := .regla_determinista, resumen := "Atribuciones de Juntas Cantonales y plazo máximo de 48 horas para reportar alertas de reclutamiento.", funcionesAsociadas := ["plazoReporteAlertaReclutamientoHorasArt206", "reporteAlertaReclutamientoEnPlazoArt206"] }
  , { unidadId := "art-207", categoria := .regla_determinista, resumen := "Integración de Junta Cantonal (3 principales, 3 años, reelección por 1 sola vez).", funcionesAsociadas := ["miembrosPrincipalesJuntaArt207", "duracionPeriodoJuntaAniosArt207", "maxPeriodosConReeleccionArt207", "integracionYReeleccionJuntaValidaArt207"] }
  , { unidadId := "art-208", categoria := .definicion, resumen := "Otros organismos del Sistema y requisito de especialización de Policía Especializada.", funcionesAsociadas := ["OrganismoComplementarioArt208", "habilitadoOrganismoComplementarioArt208"] }
  , { unidadId := "art-209", categoria := .definicion, resumen := "Definición de organismos de ejecución como entidades públicas y privadas de atención.", funcionesAsociadas := ["esOrganismoEjecucionArt209"] }
  , { unidadId := "art-210", categoria := .no_operativa, resumen := "Deber programático general de entidades de atención.", funcionesAsociadas := [] }
  , { unidadId := "art-211", categoria := .regla_determinista, resumen := "Obligaciones generales de entidades de atención y notificación simultánea por reclutamiento.", funcionesAsociadas := ["entidadCumpleObligacionesGeneralesArt211"] }
  , { unidadId := "art-212", categoria := .regla_determinista, resumen := "Registro de entidades de atención con vigencia de 2 años renovables indefinidamente.", funcionesAsociadas := ["vigenciaRegistroEntidadAniosArt212", "registroEntidadVigenteArt212"] }
  , { unidadId := "art-213", categoria := .regla_mixta, resumen := "Control anual (≤12 meses) y sanciones a entidades (multa USD 500–5000, suspensión 3–24 meses).", funcionesAsociadas := ["maxIntervaloFiscalizacionMesesArt213", "minMultaEntidadUSDArt213", "maxMultaEntidadUSDArt213", "minSuspensionEntidadMesesArt213", "maxSuspensionEntidadMesesArt213", "factorReincidenciaMultaEntidadArt213", "fiscalizacionOportunaArt213", "multaEntidadEnRangoArt213", "suspensionEntidadEnRangoArt213"] }
  , { unidadId := "art-214", categoria := .regla_determinista, resumen := "Obligación de entidades de educación y salud de acatar medidas de protección y estándares.", funcionesAsociadas := ["cumplimientoObligatorioEducacionYSaludArt214"] }
  , { unidadId := "art-215", categoria := .definicion, resumen := "Concepto y preferencia de medidas de protección que fortalezcan vínculos familiares y comunitarios.", funcionesAsociadas := ["medidaProteccionPreferenteArt215"] }
  , { unidadId := "art-216", categoria := .regla_determinista, resumen := "Acumulación simultánea o sucesiva de medidas de protección sin perjuicio de sanciones.", funcionesAsociadas := ["minMedidasAcumulablesArt216", "medidasAcumulablesValidoArt216"] }
  , { unidadId := "art-217", categoria := .regla_determinista, resumen := "Catálogo de medidas administrativas y judiciales, incluyendo custodia de emergencia hasta 72 horas.", funcionesAsociadas := ["TipoMedidaProteccionArt217", "maxCustodiaEmergenciaHorasArt217", "esMedidaJudicialArt217", "custodiaEmergenciaEnPlazoArt217"] }
  , { unidadId := "art-218", categoria := .regla_determinista, resumen := "Competencia de Jueces, Juntas Cantonales y entidades según naturaleza judicial o administrativa.", funcionesAsociadas := ["AutoridadMedidaArt218", "autoridadCompetenteMedidaArt218"] }
  , { unidadId := "art-218-1", categoria := .regla_determinista, resumen := "Orden obligatoria de investigación y oficios a registros públicos hasta 3er grado al calificar medida judicial.", funcionesAsociadas := ["gradoBusquedaParientesMedidaArt218_1", "calificacionMedidaJudicialCompletaArt218_1"] }
  , { unidadId := "art-219", categoria := .regla_determinista, resumen := "Seguimiento periódico y facultad de sustitución, modificación o revocatoria de medidas.", funcionesAsociadas := ["modificacionMedidaPorAutoridadArt219"] }
  , { unidadId := "art-220", categoria := .definicion, resumen := "Naturaleza temporal del acogimiento familiar orientada a la reinserción biológica.", funcionesAsociadas := ["acogimientoFamiliarNaturalezaValidaArt220"] }
  , { unidadId := "art-221", categoria := .regla_determinista, resumen := "La pobreza de progenitores o parientes hasta 3er grado no basta para disponer acogimiento familiar.", funcionesAsociadas := ["gradoParientesPobrezaNoSuficienteArt221", "procedeAcogimientoPorSolaPobrezaArt221"] }
  , { unidadId := "art-222", categoria := .regla_determinista, resumen := "Cuatro condiciones obligatorias de ejecución del acogimiento familiar.", funcionesAsociadas := ["acogimientoCumpleCondicionesArt222"] }
  , { unidadId := "art-223", categoria := .regla_determinista, resumen := "Aporte económico en acogimiento familiar (hasta 3er grado o Estado) fijado cada 6 meses.", funcionesAsociadas := ["gradoFamiliaresAporteArt223", "periodicidadFijacionAporteMesesArt223", "fijacionAporteAcogimientoValidaArt223"] }
  , { unidadId := "art-224", categoria := .regla_determinista, resumen := "Ejecución del acogimiento familiar mediante entidades autorizadas con programa de formación.", funcionesAsociadas := ["entidadEjecutoraAcogimientoAutorizadaArt224"] }
  , { unidadId := "art-225", categoria := .regla_determinista, resumen := "Orden de prelación para el acogimiento familiar e inscripción obligatoria en programa.", funcionesAsociadas := ["PrelacionAcogimientoArt225", "prelacionAcogimientoValidaArt225"] }
  , { unidadId := "art-226", categoria := .regla_determinista, resumen := "Obligaciones específicas de las entidades ejecutoras de acogimiento familiar.", funcionesAsociadas := ["entidadCumpleObligacionesAcogimientoArt226"] }
  , { unidadId := "art-227", categoria := .regla_determinista, resumen := "Derechos y deberes de progenitores y parientes hasta 3er grado en acogimiento familiar.", funcionesAsociadas := ["gradoFamiliaresDerechosDeberesArt227", "titularDerechosDeberesAcogimientoArt227"] }
  , { unidadId := "art-228", categoria := .definicion, resumen := "Derechos y responsabilidades específicas del NNA en acogimiento familiar.", funcionesAsociadas := ["DerechoDeberAcogidoArt228", "derechoAcogidoReconocidoArt228"] }
  , { unidadId := "art-229", categoria := .regla_determinista, resumen := "Causales taxativas de terminación del acogimiento familiar.", funcionesAsociadas := ["CausalFinAcogimientoFamiliarArt229", "terminaAcogimientoFamiliarArt229"] }
  , { unidadId := "art-230", categoria := .regla_determinista, resumen := "Prohibición absoluta de obtener lucro del acogimiento familiar.", funcionesAsociadas := ["lucroAcogimientoPermitidoArt230"] }
  , { unidadId := "art-231", categoria := .regla_derrotable, resumen := "Opción prioritaria de adopción para acogientes familiares que reúnan requisitos legales.", funcionesAsociadas := ["tieneOpcionPrioritariaAdopcionArt231"] }
  , { unidadId := "art-232", categoria := .regla_derrotable, resumen := "Acogimiento institucional transitorio como último recurso cuando no quepa acogimiento familiar.", funcionesAsociadas := ["procedeAcogimientoInstitucionalArt232"] }
  , { unidadId := "art-233", categoria := .regla_determinista, resumen := "Causales taxativas de terminación del acogimiento institucional.", funcionesAsociadas := ["CausalFinAcogimientoInstitucionalArt233", "terminaAcogimientoInstitucionalArt233"] }
  , { unidadId := "art-234", categoria := .no_operativa, resumen := "Remisión normativa de las disposiciones de acogimiento familiar al institucional.", funcionesAsociadas := [] }
  , { unidadId := "art-235", categoria := .regla_determinista, resumen := "Ámbito y órgano competente del procedimiento administrativo de protección de derechos.", funcionesAsociadas := ["AsuntoProcedimientoAdminArt235", "OrganoCompetenteAdminArt235", "organoCompetenteAsuntoAdminArt235"] }
  , { unidadId := "art-236", categoria := .regla_determinista, resumen := "Legitimación activa en acción administrativa (familiares hasta 4to consanguinidad y 2do afinidad).", funcionesAsociadas := ["maxConsangAccionAdminArt236", "maxAfinidadAccionAdminArt236", "legitimadoAccionAdminArt236"] }
  , { unidadId := "art-237", categoria := .regla_determinista, resumen := "Inicio del procedimiento administrativo y avocamiento dentro de las 48 horas.", funcionesAsociadas := ["plazoAvocamientoDenunciaHorasArt237", "avocamientoEnPlazoArt237"] }
  , { unidadId := "art-238", categoria := .regla_determinista, resumen := "Audiencia de contestación, conciliación y audiencia de prueba dentro de 5 días hábiles.", funcionesAsociadas := ["plazoAudienciaPruebaDiasArt238", "audienciaPruebaEnPlazoArt238"] }
  , { unidadId := "art-239", categoria := .regla_determinista, resumen := "Rendición de pruebas en audiencia y receso máximo de hasta 3 días hábiles.", funcionesAsociadas := ["maxRecesoPruebaDiasArt239", "recesoPruebaValidoArt239"] }
  , { unidadId := "art-240", categoria := .regla_determinista, resumen := "Resolución definitiva en máx. 2 días hábiles y cumplimiento en máx. 5 días o inmediato.", funcionesAsociadas := ["plazoResolucionAdminDiasArt240", "plazoCumplimientoNoUrgenteDiasArt240", "resolucionYCumplimientoEnPlazoArt240"] }
  , { unidadId := "art-241", categoria := .regla_determinista, resumen := "Recursos de reposición y apelación (3 días, 48 h, 72 h, 5 días) sin efecto suspensivo.", funcionesAsociadas := ["terminoInterposicionRecursoDiasArt241", "terminoResolucionReposicionHorasArt241", "plazoRemisionApelacionHorasArt241", "terminoAudienciaApelacionHorasArt241", "plazoSentenciaApelacionDiasArt241", "recursoAdminEnPlazosArt241"] }
  , { unidadId := "art-242", categoria := .regla_derrotable, resumen := "Continuación de oficio pese a desistimiento cuando sea necesario para proteger derechos.", funcionesAsociadas := ["puedeContinuarTrasDesistimientoArt242"] }
  , { unidadId := "art-243", categoria := .regla_determinista, resumen := "Duración máxima de 30 días hábiles del procedimiento administrativo ante organismo.", funcionesAsociadas := ["duracionMaximaProcedimientoAdminDiasArt243", "duracionProcedimientoAdminValidaArt243"] }
  , { unidadId := "art-244", categoria := .regla_determinista, resumen := "Sanción de multa de USD 50 a 100 por denegación indebida de trámite.", funcionesAsociadas := ["minMultaDenegacionUSDArt244", "maxMultaDenegacionUSDArt244", "multaDenegacionTramiteEnRangoArt244"] }
  , { unidadId := "art-245", categoria := .regla_determinista, resumen := "Competencia sancionadora de Juntas Cantonales, Jueces de Niñez y jurisdicción penal.", funcionesAsociadas := ["SujetoInfractorArt245", "AutoridadSancionadoraArt245", "autoridadSancionadoraArt245"] }
  , { unidadId := "art-246", categoria := .regla_determinista, resumen := "Depósito de multas en el Fondo para la Protección y cobro coactivo municipal en mora.", funcionesAsociadas := ["cobroCoactivoMunicipalProcedeArt246"] }
  , { unidadId := "art-247", categoria := .regla_determinista, resumen := "Sanción progresiva a entidades: 5 días (1ra), 1 mes (2da) y clausura definitiva (3ra).", funcionesAsociadas := ["suspensionPrimeraVezDiasArt247", "suspensionSegundaVezMesesArt247", "umbralClausuraReincidenciaArt247", "SancionProgresivaEntidadArt247", "sancionEntidadPorReincidenciaArt247"] }
  , { unidadId := "art-248", categoria := .regla_determinista, resumen := "Multa residual de USD 100 a 500 por cada amenaza o violación de derechos sin sanción especial.", funcionesAsociadas := ["minMultaGeneralUSDArt248", "maxMultaGeneralUSDArt248", "multaGeneralEnRangoArt248"] }
  , { unidadId := "art-249", categoria := .regla_determinista, resumen := "Infracciones educativas sancionadas con multa USD 100–500 sin eximir restitución.", funcionesAsociadas := ["InfraccionEducativaArt249", "sancionInfraccionEducativaValidaArt249"] }
  , { unidadId := "art-250", categoria := .regla_determinista, resumen := "Infracciones de medios de comunicación y espectáculos sancionadas con multa USD 100–500.", funcionesAsociadas := ["InfraccionMediosYEspectaculosArt250", "sancionInfraccionMediosValidaArt250"] }
  , { unidadId := "art-251", categoria := .regla_determinista, resumen := "Infracciones sobre privacidad, datos e imagen sancionadas con multa USD 100–500.", funcionesAsociadas := ["InfraccionPrivacidadImagenArt251", "sancionInfraccionImagenValidaArt251"] }
  , { unidadId := "art-252", categoria := .regla_determinista, resumen := "Infracciones en adopción y retardo de plazos; destitución por reincidencia.", funcionesAsociadas := ["TipoServidorInfractorArt252", "sancionAdopcionYRetardoValidaArt252"] }
  , { unidadId := "art-253", categoria := .regla_determinista, resumen := "Infracciones varias (incl. proselitismo < 16 años y alcohol/cigarrillos a < 18 años).", funcionesAsociadas := ["edadMinimaProselitismoArt253", "edadMinimaAlcoholCigarrillosArt253", "constituyeInfraccionProselitismoOVentaArt253"] }
  , { unidadId := "art-254", categoria := .regla_determinista, resumen := "Multa de USD 3 por cada día hábil o fracción de exceso en sustanciación.", funcionesAsociadas := ["multaPorDiaRetardoUSDArt254", "calcularMultaRetardoUSDArt254"] }
  , { unidadId := "art-255", categoria := .no_operativa, resumen := "Norma orgánica de creación de la Administración de Justicia Especializada.", funcionesAsociadas := [] }
  , { unidadId := "art-256", categoria := .no_operativa, resumen := "Principios orientadores programáticos de la Administración de Justicia Especializada.", funcionesAsociadas := [] }
  , { unidadId := "art-257", categoria := .regla_determinista, resumen := "Garantías del debido proceso en procedimientos judiciales bajo COGEP.", funcionesAsociadas := ["garantiasDebidoProcesoCumplidasArt257"] }
  , { unidadId := "art-258", categoria := .regla_derrotable, resumen := "Declaración reservada sin juramento de NNA víctima de infracción penal.", funcionesAsociadas := ["declaracionNNAVictimaValidaArt258"] }
  , { unidadId := "art-259", categoria := .definicion, resumen := "Órganos especializados: Juzgados de Niñez y Adolescencia y de Adolescentes Infractores.", funcionesAsociadas := ["OrganoJusticiaEspecializadaArt259", "organoJusticiaEspecializadaValidoArt259"] }
  , { unidadId := "art-260", categoria := .regla_determinista, resumen := "Oficina técnica auxiliar interdisciplinaria y valor pericial de sus informes.", funcionesAsociadas := ["informeOficinaTecnicaTieneValorPericialArt260"] }
  , { unidadId := "art-261", categoria := .no_operativa, resumen := "Remisión supletoria a la Ley Orgánica de la Función Judicial.", funcionesAsociadas := [] }
  , { unidadId := "art-262", categoria := .regla_determinista, resumen := "Competencia de Jueces de Adolescentes Infractores y supletoria de Familia, Mujer, Niñez y Adolescencia.", funcionesAsociadas := ["juezCompetenteAdolescentesInfractoresArt262"] }
  , { unidadId := "art-263", categoria := .regla_determinista, resumen := "Concurso de oposición y merecimientos especializado para Juez de Niñez y Adolescencia.", funcionesAsociadas := ["candidatoJuezNinezAptoArt263"] }
  , { unidadId := "art-264", categoria := .definicion, resumen := "Objeto de la acción judicial de protección para derechos colectivos y difusos.", funcionesAsociadas := ["objetoAccionJudicialProteccionArt264"] }
  , { unidadId := "art-265", categoria := .regla_determinista, resumen := "Legitimación activa en acción judicial de protección (Juntas, Defensoría, >15 años con abogado).", funcionesAsociadas := ["edadMinimaAccionJudicialProteccionArt265", "legitimadoAccionJudicialProteccionArt265"] }
  , { unidadId := "art-266", categoria := .regla_determinista, resumen := "Fuero territorial electivo en la acción judicial de protección.", funcionesAsociadas := ["CriterioFueroProteccionArt266", "fueroJudicialProteccionValidoArt266"] }
  , { unidadId := "art-267", categoria := .regla_determinista, resumen := "Sustanciación por procedimiento sumario garantizando contradicción y tutela efectiva.", funcionesAsociadas := ["tramiteAccionProteccionSumarioValidoArt267"] }
  , { unidadId := "art-268", categoria := .definicion, resumen := "Objeto de investigación policial y técnica hasta 3er grado de consanguinidad.", funcionesAsociadas := ["gradoParientesInvestigacionArt268", "objetoInvestigacionPolicialValidoArt268"] }
  , { unidadId := "art-269", categoria := .regla_derrotable, resumen := "Plazo de informe policial de 2 meses (prórroga única hasta 1 mes; aclaración en 3 días).", funcionesAsociadas := ["plazoInvestigacionMesesArt269", "maxProrrogaInvestigacionMesesArt269", "terminoAclaracionInvestigacionDiasArt269", "investigacionPolicialEnPlazoArt269"] }
  , { unidadId := "art-269-1", categoria := .regla_determinista, resumen := "Citación por Policía Especializada a parientes hasta 3er grado con validez para privación derivada.", funcionesAsociadas := ["gradoParientesCitacionPolicialArt269_1", "citacionPolicialSurtidaArt269_1"] }
  , { unidadId := "art-270", categoria := .regla_mixta, resumen := "Reinserción familiar (máx. 6 meses, prohibida por violencia sexual), tutela hasta 3er grado y nulidad sin informe.", funcionesAsociadas := ["gradoParientesTutelaArt270", "maxMesesReinsercionFamiliarArt270", "procedeReinsercionOTutelaArt270", "demandaPrivacionPorAusenciaValidaArt270"] }
  , { unidadId := "art-271", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-272", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-273", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-274", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-275", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-276", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-277", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-278", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-279", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-280", categoria := .no_operativa, resumen := "Artículo derogado sin contenido operativo vigente.", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cona_b3_prohibido_lucro_acogimiento_familiar_art230 :
    lucroAcogimientoPermitidoArt230 true = false := by
  rfl

theorem thm_cona_b3_medidas_judiciales_reservadas_a_jueces_art218 :
    autoridadCompetenteMedidaArt218 .juntaCantonalProteccion true false = false ∧
    autoridadCompetenteMedidaArt218 .entidadAtencion true true = false := by
  decide

theorem thm_cona_b3_datos_interoperables_prohiben_criminalizar_art192_1 :
    ∀ (nec est anon : Bool),
      usoDatosInteroperablesPermitidoArt192_1 nec true est anon = false := by
  intro nec est anon
  cases nec <;> rfl

theorem thm_cona_b3_prohibida_reinsercion_por_violencia_sexual_art270 :
    ∀ (val esTut : Bool) (m : Meses) (g : Nat),
      procedeReinsercionOTutelaArt270 true val m esTut g = false := by
  intro val esTut m g
  rfl

theorem thm_cona_b3_acogimiento_institucional_ultimo_recurso_art232 :
    ∀ (aut : Bool), procedeAcogimientoInstitucionalArt232 true aut = false := by
  intro aut
  rfl

theorem thm_cona_b3_recursos_admin_no_suspenden_medidas_art241 :
    ∀ (d1 d2 : Dias) (h1 h2 h3 : Horas),
      recursoAdminEnPlazosArt241 d1 h1 h2 h3 d2 true = false := by
  intro d1 d2 h1 h2 h3
  rfl

theorem thm_cona_b3_multa_retardo_proporcional_tres_usd_art254 :
    ∀ (d : Dias), (calcularMultaRetardoUSDArt254 d).valor = d.valor * 3 := by
  intro d
  rfl

theorem thm_cona_b3_seguimiento_nacional_cinco_anios_ocho_informes_art179 :
    informesMinimosSeguimientoNacionalArt179 1 +
    informesMinimosSeguimientoNacionalArt179 2 +
    informesMinimosSeguimientoNacionalArt179 3 +
    informesMinimosSeguimientoNacionalArt179 4 +
    informesMinimosSeguimientoNacionalArt179 5 = 8 := by
  decide

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    informesMinimosSeguimientoNacionalArt179 0 = 0 ∧
    informesMinimosSeguimientoNacionalArt179 1 = 3 ∧
    informesMinimosSeguimientoNacionalArt179 2 = 2 ∧
    informesMinimosSeguimientoNacionalArt179 3 = 1 ∧
    informesMinimosSeguimientoNacionalArt179 4 = 1 ∧
    informesMinimosSeguimientoNacionalArt179 5 = 1 ∧
    informesMinimosSeguimientoNacionalArt179 6 = 0 ∧
    esAdopcionInternacionalYCumpleResidenciaArt180 false true ⟨2⟩ ⟨3⟩ true = true ∧
    esAdopcionInternacionalYCumpleResidenciaArt180 false true ⟨3⟩ ⟨3⟩ true = false ∧
    esAdopcionInternacionalYCumpleResidenciaArt180 true false ⟨0⟩ ⟨2⟩ false = false ∧
    esAdopcionInternacionalYCumpleResidenciaArt180 true false ⟨0⟩ ⟨3⟩ false = true ∧
    esAdopcionInternacionalYCumpleResidenciaArt180 true false ⟨0⟩ ⟨4⟩ false = true ∧
    entidadAutorizadaAdopcionInternacionalArt181 true = true ∧
    entidadAutorizadaAdopcionInternacionalArt181 false = false ∧
    adopcionInternacionalAdmisibleArt182 true true true = true ∧
    adopcionInternacionalAdmisibleArt182 false true true = false ∧
    canalPresentacionSolicitudExtranjeroValidoArt183 false true = true ∧
    canalPresentacionSolicitudExtranjeroValidoArt183 false false = false ∧
    tramiteAdopcionInternacionalEnPlazoArt184 ⟨29⟩ false ⟨0⟩ = true ∧
    tramiteAdopcionInternacionalEnPlazoArt184 ⟨30⟩ false ⟨0⟩ = true ∧
    tramiteAdopcionInternacionalEnPlazoArt184 ⟨31⟩ false ⟨0⟩ = false ∧
    tramiteAdopcionInternacionalEnPlazoArt184 ⟨30⟩ true ⟨59⟩ = true ∧
    tramiteAdopcionInternacionalEnPlazoArt184 ⟨30⟩ true ⟨60⟩ = true ∧
    tramiteAdopcionInternacionalEnPlazoArt184 ⟨30⟩ true ⟨61⟩ = false ∧
    salidaAdoptadoInternacionalAutorizadaArt185 true true = true ∧
    salidaAdoptadoInternacionalAutorizadaArt185 true false = false ∧
    seguimientoInternacionalCumplidoArt186 1 ⟨3⟩ true = true ∧
    seguimientoInternacionalCumplidoArt186 1 ⟨4⟩ true = true ∧
    seguimientoInternacionalCumplidoArt186 1 ⟨5⟩ true = false ∧
    seguimientoInternacionalCumplidoArt186 2 ⟨5⟩ true = true ∧
    seguimientoInternacionalCumplidoArt186 2 ⟨6⟩ true = true ∧
    seguimientoInternacionalCumplidoArt186 2 ⟨7⟩ true = false ∧
    seguimientoInternacionalCumplidoArt186 3 ⟨12⟩ true = true ∧
    entidadInternacionalCumpleObligacionesArt187 true true true true true true true = true ∧
    entidadInternacionalCumpleObligacionesArt187 true true true false true true true = false ∧
    convenioAdopcionInternacionalValidoArt188 true true true true = true ∧
    convenioAdopcionInternacionalValidoArt188 false true true true = false ∧
    equiparacionDerechosAdoptadoExtranjeroArt189 true = true ∧
    equiparacionDerechosAdoptadoExtranjeroArt189 false = false := by
  decide

example :
    integraSistemaProteccionIntegralArt190 true = true ∧
    integraSistemaProteccionIntegralArt190 false = false ∧
    nivelPerteneceOrganismoArt192 .rectoriaPlanificacionControl 1 = true ∧
    nivelPerteneceOrganismoArt192 .proteccionDefensaExigibilidad 2 = true ∧
    nivelPerteneceOrganismoArt192 .ejecucionPoliticasProgramas 2 = false ∧
    nivelPerteneceOrganismoArt192 .ejecucionPoliticasProgramas 3 = true ∧
    nivelPerteneceOrganismoArt192 .ejecucionPoliticasProgramas 4 = false ∧
    usoDatosInteroperablesPermitidoArt192_1 true false true true = true ∧
    usoDatosInteroperablesPermitidoArt192_1 true false true false = false ∧
    politicaProteccionReconocidaArt193 .proteccionEspecial 4 = true ∧
    politicaProteccionReconocidaArt193 .proteccionEspecial 5 = true ∧
    politicaProteccionReconocidaArt193 .proteccionEspecial 6 = false ∧
    competenciaAsignadaRectorArt195 .politicaNacionalAdopciones true = true ∧
    competenciaAsignadaRectorArt195 .comitesAsignacionFamiliar false = false ∧
    juntaCantonalValidaArt205 true true = true ∧
    juntaCantonalValidaArt205 true false = false ∧
    reporteAlertaReclutamientoEnPlazoArt206 ⟨47⟩ = true ∧
    reporteAlertaReclutamientoEnPlazoArt206 ⟨48⟩ = true ∧
    reporteAlertaReclutamientoEnPlazoArt206 ⟨49⟩ = false ∧
    integracionYReeleccionJuntaValidaArt207 2 ⟨3⟩ 1 = false ∧
    integracionYReeleccionJuntaValidaArt207 3 ⟨3⟩ 1 = true ∧
    integracionYReeleccionJuntaValidaArt207 4 ⟨3⟩ 1 = false ∧
    integracionYReeleccionJuntaValidaArt207 3 ⟨2⟩ 1 = false ∧
    integracionYReeleccionJuntaValidaArt207 3 ⟨4⟩ 1 = false ∧
    integracionYReeleccionJuntaValidaArt207 3 ⟨3⟩ 2 = true ∧
    integracionYReeleccionJuntaValidaArt207 3 ⟨3⟩ 3 = false ∧
    habilitadoOrganismoComplementarioArt208 .policiaEspecializadaNNA true = true ∧
    habilitadoOrganismoComplementarioArt208 .policiaEspecializadaNNA false = false ∧
    esOrganismoEjecucionArt209 true = true ∧
    esOrganismoEjecucionArt209 false = false ∧
    entidadCumpleObligacionesGeneralesArt211 true true true = true ∧
    entidadCumpleObligacionesGeneralesArt211 true true false = false ∧
    registroEntidadVigenteArt212 ⟨1⟩ false = true ∧
    registroEntidadVigenteArt212 ⟨2⟩ false = true ∧
    registroEntidadVigenteArt212 ⟨3⟩ false = false := by
  decide

example :
    fiscalizacionOportunaArt213 ⟨11⟩ = true ∧
    fiscalizacionOportunaArt213 ⟨12⟩ = true ∧
    fiscalizacionOportunaArt213 ⟨13⟩ = false ∧
    multaEntidadEnRangoArt213 ⟨499⟩ false = false ∧
    multaEntidadEnRangoArt213 ⟨500⟩ false = true ∧
    multaEntidadEnRangoArt213 ⟨501⟩ false = true ∧
    multaEntidadEnRangoArt213 ⟨4999⟩ false = true ∧
    multaEntidadEnRangoArt213 ⟨5000⟩ false = true ∧
    multaEntidadEnRangoArt213 ⟨5001⟩ false = false ∧
    multaEntidadEnRangoArt213 ⟨10000⟩ true = true ∧
    multaEntidadEnRangoArt213 ⟨10001⟩ true = false ∧
    suspensionEntidadEnRangoArt213 ⟨2⟩ = false ∧
    suspensionEntidadEnRangoArt213 ⟨3⟩ = true ∧
    suspensionEntidadEnRangoArt213 ⟨4⟩ = true ∧
    suspensionEntidadEnRangoArt213 ⟨23⟩ = true ∧
    suspensionEntidadEnRangoArt213 ⟨24⟩ = true ∧
    suspensionEntidadEnRangoArt213 ⟨25⟩ = false ∧
    cumplimientoObligatorioEducacionYSaludArt214 true true = true ∧
    cumplimientoObligatorioEducacionYSaludArt214 false true = false ∧
    medidaProteccionPreferenteArt215 true = true ∧
    medidaProteccionPreferenteArt215 false = false ∧
    medidasAcumulablesValidoArt216 0 = false ∧
    medidasAcumulablesValidoArt216 1 = true ∧
    medidasAcumulablesValidoArt216 2 = true ∧
    esMedidaJudicialArt217 .judicialAcogimientoFamiliar = true ∧
    esMedidaJudicialArt217 .administrativaCustodiaEmergencia = false ∧
    custodiaEmergenciaEnPlazoArt217 ⟨71⟩ = true ∧
    custodiaEmergenciaEnPlazoArt217 ⟨72⟩ = true ∧
    custodiaEmergenciaEnPlazoArt217 ⟨73⟩ = false ∧
    autoridadCompetenteMedidaArt218 .juezNinezYAdolescencia true false = true ∧
    autoridadCompetenteMedidaArt218 .entidadAtencion false false = false ∧
    calificacionMedidaJudicialCompletaArt218_1 true true 2 = false ∧
    calificacionMedidaJudicialCompletaArt218_1 true true 3 = true ∧
    calificacionMedidaJudicialCompletaArt218_1 true true 4 = false ∧
    modificacionMedidaPorAutoridadArt219 true true = true ∧
    modificacionMedidaPorAutoridadArt219 false true = false := by
  decide

example :
    acogimientoFamiliarNaturalezaValidaArt220 true true = true ∧
    acogimientoFamiliarNaturalezaValidaArt220 false true = false ∧
    procedeAcogimientoPorSolaPobrezaArt221 2 false = false ∧
    procedeAcogimientoPorSolaPobrezaArt221 3 false = false ∧
    procedeAcogimientoPorSolaPobrezaArt221 4 true = true ∧
    acogimientoCumpleCondicionesArt222 true true true true = true ∧
    acogimientoCumpleCondicionesArt222 true false true true = false ∧
    fijacionAporteAcogimientoValidaArt223 2 false ⟨5⟩ = true ∧
    fijacionAporteAcogimientoValidaArt223 3 false ⟨6⟩ = true ∧
    fijacionAporteAcogimientoValidaArt223 3 false ⟨7⟩ = false ∧
    fijacionAporteAcogimientoValidaArt223 4 false ⟨6⟩ = false ∧
    entidadEjecutoraAcogimientoAutorizadaArt224 true true = true ∧
    entidadEjecutoraAcogimientoAutorizadaArt224 true false = false ∧
    prelacionAcogimientoValidaArt225 .familiaEntregadaPorProgenitores true true = true ∧
    prelacionAcogimientoValidaArt225 .familiaAfinEtniaCultura true true = false ∧
    entidadCumpleObligacionesAcogimientoArt226 true true true true = true ∧
    entidadCumpleObligacionesAcogimientoArt226 true true false true = false ∧
    titularDerechosDeberesAcogimientoArt227 false 2 false = true ∧
    titularDerechosDeberesAcogimientoArt227 false 3 false = true ∧
    titularDerechosDeberesAcogimientoArt227 false 4 false = false ∧
    derechoAcogidoReconocidoArt228 .serInformadoYOpinar true = true ∧
    derechoAcogidoReconocidoArt228 .serInformadoYOpinar false = false ∧
    terminaAcogimientoFamiliarArt229 .adopcion true = true ∧
    terminaAcogimientoFamiliarArt229 .adopcion false = false ∧
    lucroAcogimientoPermitidoArt230 false = true ∧
    tieneOpcionPrioritariaAdopcionArt231 true true = true ∧
    tieneOpcionPrioritariaAdopcionArt231 true false = false ∧
    procedeAcogimientoInstitucionalArt232 false true = true ∧
    terminaAcogimientoInstitucionalArt233 .reinsercionFamiliaBiologica true = true ∧
    terminaAcogimientoInstitucionalArt233 .acogimientoFamiliar false = false := by
  decide

example :
    organoCompetenteAsuntoAdminArt235 .medidasProteccionAmenazaOViolacion = .juntaCantonalProteccion ∧
    organoCompetenteAsuntoAdminArt235 .irregularidadesEntidadesAtencion = .organoRegistroYAutorizacion ∧
    legitimadoAccionAdminArt236 false false false 3 0 = true ∧
    legitimadoAccionAdminArt236 false false false 4 0 = true ∧
    legitimadoAccionAdminArt236 false false false 5 0 = false ∧
    legitimadoAccionAdminArt236 false false false 0 1 = true ∧
    legitimadoAccionAdminArt236 false false false 0 2 = true ∧
    legitimadoAccionAdminArt236 false false false 0 3 = false ∧
    avocamientoEnPlazoArt237 ⟨47⟩ true = true ∧
    avocamientoEnPlazoArt237 ⟨48⟩ true = true ∧
    avocamientoEnPlazoArt237 ⟨49⟩ true = false ∧
    audienciaPruebaEnPlazoArt238 ⟨4⟩ false = true ∧
    audienciaPruebaEnPlazoArt238 ⟨5⟩ false = true ∧
    audienciaPruebaEnPlazoArt238 ⟨6⟩ false = false ∧
    recesoPruebaValidoArt239 ⟨2⟩ = true ∧
    recesoPruebaValidoArt239 ⟨3⟩ = true ∧
    recesoPruebaValidoArt239 ⟨4⟩ = false ∧
    resolucionYCumplimientoEnPlazoArt240 ⟨1⟩ false false ⟨5⟩ = true ∧
    resolucionYCumplimientoEnPlazoArt240 ⟨2⟩ false false ⟨5⟩ = true ∧
    resolucionYCumplimientoEnPlazoArt240 ⟨3⟩ false false ⟨5⟩ = false ∧
    resolucionYCumplimientoEnPlazoArt240 ⟨2⟩ false false ⟨4⟩ = true ∧
    resolucionYCumplimientoEnPlazoArt240 ⟨2⟩ false false ⟨6⟩ = false ∧
    recursoAdminEnPlazosArt241 ⟨2⟩ ⟨48⟩ ⟨48⟩ ⟨72⟩ ⟨5⟩ false = true ∧
    recursoAdminEnPlazosArt241 ⟨3⟩ ⟨48⟩ ⟨48⟩ ⟨72⟩ ⟨5⟩ false = true ∧
    recursoAdminEnPlazosArt241 ⟨4⟩ ⟨48⟩ ⟨48⟩ ⟨72⟩ ⟨5⟩ false = false ∧
    recursoAdminEnPlazosArt241 ⟨3⟩ ⟨47⟩ ⟨48⟩ ⟨72⟩ ⟨5⟩ false = true ∧
    recursoAdminEnPlazosArt241 ⟨3⟩ ⟨49⟩ ⟨48⟩ ⟨72⟩ ⟨5⟩ false = false ∧
    recursoAdminEnPlazosArt241 ⟨3⟩ ⟨48⟩ ⟨47⟩ ⟨72⟩ ⟨5⟩ false = true ∧
    recursoAdminEnPlazosArt241 ⟨3⟩ ⟨48⟩ ⟨49⟩ ⟨72⟩ ⟨5⟩ false = false ∧
    recursoAdminEnPlazosArt241 ⟨3⟩ ⟨48⟩ ⟨48⟩ ⟨71⟩ ⟨5⟩ false = true ∧
    recursoAdminEnPlazosArt241 ⟨3⟩ ⟨48⟩ ⟨48⟩ ⟨73⟩ ⟨5⟩ false = false ∧
    recursoAdminEnPlazosArt241 ⟨3⟩ ⟨48⟩ ⟨48⟩ ⟨72⟩ ⟨4⟩ false = true ∧
    recursoAdminEnPlazosArt241 ⟨3⟩ ⟨48⟩ ⟨48⟩ ⟨72⟩ ⟨6⟩ false = false := by
  decide

example :
    puedeContinuarTrasDesistimientoArt242 true = true ∧
    puedeContinuarTrasDesistimientoArt242 false = false ∧
    duracionProcedimientoAdminValidaArt243 ⟨29⟩ = true ∧
    duracionProcedimientoAdminValidaArt243 ⟨30⟩ = true ∧
    duracionProcedimientoAdminValidaArt243 ⟨31⟩ = false ∧
    multaDenegacionTramiteEnRangoArt244 ⟨49⟩ = false ∧
    multaDenegacionTramiteEnRangoArt244 ⟨50⟩ = true ∧
    multaDenegacionTramiteEnRangoArt244 ⟨51⟩ = true ∧
    multaDenegacionTramiteEnRangoArt244 ⟨99⟩ = true ∧
    multaDenegacionTramiteEnRangoArt244 ⟨100⟩ = true ∧
    multaDenegacionTramiteEnRangoArt244 ⟨101⟩ = false ∧
    autoridadSancionadoraArt245 .particularOEntidadInfraccionMulta = .juntaProteccionCanton ∧
    autoridadSancionadoraArt245 .miembroConsejoOJunta = .juezNinezYAdolescencia ∧
    cobroCoactivoMunicipalProcedeArt246 true = true ∧
    cobroCoactivoMunicipalProcedeArt246 false = false ∧
    sancionEntidadPorReincidenciaArt247 1 4 0 = .suspensionCincoDias ∧
    sancionEntidadPorReincidenciaArt247 1 5 0 = .suspensionCincoDias ∧
    sancionEntidadPorReincidenciaArt247 1 6 0 = .suspensionUnMes ∧
    sancionEntidadPorReincidenciaArt247 2 5 0 = .suspensionUnMes ∧
    sancionEntidadPorReincidenciaArt247 2 5 1 = .suspensionUnMes ∧
    sancionEntidadPorReincidenciaArt247 2 5 2 = .suspensionCincoDias ∧
    sancionEntidadPorReincidenciaArt247 3 5 1 = .clausuraDefinitiva ∧
    multaGeneralEnRangoArt248 ⟨99⟩ = false ∧
    multaGeneralEnRangoArt248 ⟨100⟩ = true ∧
    multaGeneralEnRangoArt248 ⟨101⟩ = true ∧
    multaGeneralEnRangoArt248 ⟨499⟩ = true ∧
    multaGeneralEnRangoArt248 ⟨500⟩ = true ∧
    multaGeneralEnRangoArt248 ⟨501⟩ = false ∧
    sancionInfraccionEducativaValidaArt249 .negarMatriculaInjustificadamente ⟨250⟩ true = true ∧
    sancionInfraccionEducativaValidaArt249 .negarMatriculaInjustificadamente ⟨250⟩ false = false ∧
    sancionInfraccionMediosValidaArt250 .omitirClasificacionEdad ⟨300⟩ = true ∧
    sancionInfraccionMediosValidaArt250 .omitirClasificacionEdad ⟨50⟩ = false ∧
    sancionInfraccionImagenValidaArt251 .usarImagenSinAutorizacion ⟨400⟩ = true ∧
    sancionInfraccionImagenValidaArt251 .usarImagenSinAutorizacion ⟨600⟩ = false ∧
    sancionAdopcionYRetardoValidaArt252 .servidorPublicoAdministrativo false false ⟨200⟩ = true ∧
    sancionAdopcionYRetardoValidaArt252 .servidorFuncionJudicial true true ⟨0⟩ = true := by
  decide

example :
    constituyeInfraccionProselitismoOVentaArt253 1 15 0 20 = true ∧
    constituyeInfraccionProselitismoOVentaArt253 1 16 0 20 = false ∧
    constituyeInfraccionProselitismoOVentaArt253 1 17 0 20 = false ∧
    constituyeInfraccionProselitismoOVentaArt253 0 20 1 17 = true ∧
    constituyeInfraccionProselitismoOVentaArt253 0 20 1 18 = false ∧
    constituyeInfraccionProselitismoOVentaArt253 0 20 1 19 = false ∧
    calcularMultaRetardoUSDArt254 ⟨2⟩ = ⟨6⟩ ∧
    garantiasDebidoProcesoCumplidasArt257 true true true true true = true ∧
    garantiasDebidoProcesoCumplidasArt257 true true false true true = false ∧
    declaracionNNAVictimaValidaArt258 true true true false true = true ∧
    declaracionNNAVictimaValidaArt258 true true true true true = false ∧
    organoJusticiaEspecializadaValidoArt259 .juzgadoAdolescentesInfractores true = true ∧
    organoJusticiaEspecializadaValidoArt259 .juzgadoNinezYAdolescencia true = false ∧
    informeOficinaTecnicaTieneValorPericialArt260 true = true ∧
    informeOficinaTecnicaTieneValorPericialArt260 false = false ∧
    juezCompetenteAdolescentesInfractoresArt262 false false true = true ∧
    juezCompetenteAdolescentesInfractoresArt262 true false true = false ∧
    candidatoJuezNinezAptoArt263 true true = true ∧
    candidatoJuezNinezAptoArt263 true false = false ∧
    objetoAccionJudicialProteccionArt264 true true = true ∧
    objetoAccionJudicialProteccionArt264 false true = false ∧
    legitimadoAccionJudicialProteccionArt265 false 14 true = false ∧
    legitimadoAccionJudicialProteccionArt265 false 15 true = false ∧
    legitimadoAccionJudicialProteccionArt265 false 16 true = true ∧
    fueroJudicialProteccionValidoArt266 .domicilioAccionante true = true ∧
    fueroJudicialProteccionValidoArt266 .domicilioDemandado false = false ∧
    tramiteAccionProteccionSumarioValidoArt267 true true = true ∧
    tramiteAccionProteccionSumarioValidoArt267 false true = false := by
  decide

example :
    objetoInvestigacionPolicialValidoArt268 false 2 = true ∧
    objetoInvestigacionPolicialValidoArt268 false 3 = true ∧
    objetoInvestigacionPolicialValidoArt268 false 4 = false ∧
    investigacionPolicialEnPlazoArt269 ⟨1⟩ false ⟨0⟩ ⟨3⟩ = true ∧
    investigacionPolicialEnPlazoArt269 ⟨2⟩ false ⟨0⟩ ⟨3⟩ = true ∧
    investigacionPolicialEnPlazoArt269 ⟨3⟩ false ⟨0⟩ ⟨3⟩ = false ∧
    investigacionPolicialEnPlazoArt269 ⟨3⟩ true ⟨0⟩ ⟨3⟩ = false ∧
    investigacionPolicialEnPlazoArt269 ⟨3⟩ true ⟨1⟩ ⟨3⟩ = true ∧
    investigacionPolicialEnPlazoArt269 ⟨3⟩ true ⟨2⟩ ⟨3⟩ = false ∧
    investigacionPolicialEnPlazoArt269 ⟨2⟩ false ⟨0⟩ ⟨2⟩ = true ∧
    investigacionPolicialEnPlazoArt269 ⟨2⟩ false ⟨0⟩ ⟨4⟩ = false ∧
    citacionPolicialSurtidaArt269_1 2 true = true ∧
    citacionPolicialSurtidaArt269_1 3 true = true ∧
    citacionPolicialSurtidaArt269_1 4 true = false ∧
    procedeReinsercionOTutelaArt270 false true ⟨5⟩ false 0 = true ∧
    procedeReinsercionOTutelaArt270 false true ⟨6⟩ false 0 = true ∧
    procedeReinsercionOTutelaArt270 false true ⟨7⟩ false 0 = false ∧
    procedeReinsercionOTutelaArt270 false true ⟨0⟩ true 2 = true ∧
    procedeReinsercionOTutelaArt270 false true ⟨0⟩ true 3 = true ∧
    procedeReinsercionOTutelaArt270 false true ⟨0⟩ true 4 = false ∧
    demandaPrivacionPorAusenciaValidaArt270 true = true ∧
    demandaPrivacionPorAusenciaValidaArt270 false = false := by
  decide

example :
    procedeAcogimientoPorSolaPobrezaArt221 1 false = false ∧
    procedeAcogimientoPorSolaPobrezaArt221 4 false = true ∧
    fijacionAporteAcogimientoValidaArt223 1 false ⟨6⟩ = true ∧
    titularDerechosDeberesAcogimientoArt227 false 1 false = true ∧
    legitimadoAccionAdminArt236 false false false 1 0 = true ∧
    objetoInvestigacionPolicialValidoArt268 false 1 = true ∧
    citacionPolicialSurtidaArt269_1 1 true = true ∧
    procedeReinsercionOTutelaArt270 false true ⟨0⟩ true 1 = true := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoNinezAdolescencia.Bloque03
