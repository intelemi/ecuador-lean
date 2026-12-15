import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COESCOP.Bloque03

Formalización granular integral de las 98 unidades del Bloque03 del
**Código Orgánico de las Entidades de Seguridad Ciudadana y Orden Público (COESCOP)**
(`codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico`):
- Entidades Complementarias de Seguridad de la Función Ejecutiva (CTE y CSVP):
  Grupos Especiales ≥4a (Art. 266-F), reincorporación ISSPOL cohorte 3a (Art. 266-F.1),
  inhabilidades 4to/2do grado con PPL (Art. 266-G) (Arts. 260–266-I)
- Entidades Complementarias de los GAD (Control Municipal, ACT y Bomberos):
  autonomía bomberil, informe trimestral 3m, Comité 4 miembros / ≥1 sesión anual / mitad más uno
  (Arts. 267–286)
- Régimen Administrativo Disciplinario General y Específico de Entidades Complementarias:
  faltas 24h/2d/3d+, reincidencia 365d, Comisión 3 miembros, procedimiento 2d/3d/365d/3d/8d
  y sumario 3d/3d/10d/7d/2 inasistencias/3d/3d/8d (Arts. 287–305)
- Disposiciones Generales (1–15, incluidas 6-innum-1 y 6-innum-3 sobre uso progresivo de la fuerza,
  subrogación máx. 30d en DG 13) y Disposiciones Transitorias (1–24: 30d, 90d, 120d, 180d, 360d,
  365d, 1a, 20a CTE, tope USD 53100 CTG).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COESCOP.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico"
def codigoPadre : String := "COESCOP"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-260", "art-261", "art-262", "art-263", "art-264", "art-264-a", "art-264-b", "art-264-c"
  , "art-265", "art-266", "art-266-a", "art-266-b", "art-266-c", "art-266-d", "art-266-e", "art-266-f"
  , "art-266-f-1", "art-266-g", "art-266-h", "art-266-i", "art-267", "art-268", "art-269", "art-270"
  , "art-271", "art-272", "art-273", "art-274", "art-275", "art-276", "art-277", "art-278"
  , "art-279", "art-280", "art-281", "art-282", "art-283", "art-284", "art-285", "art-286"
  , "art-287", "art-288", "art-289", "art-290", "art-291", "art-292", "art-293", "art-294"
  , "art-295", "art-296", "art-297", "art-298", "art-299", "art-300", "art-301", "art-302"
  , "art-303", "art-304", "art-305"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-sexta-innum-1", "disposicion-general-sexta-innum-3"
  , "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"
  , "disposicion-general-decima", "disposicion-general-decima-primera"
  , "disposicion-general-decima-segunda", "disposicion-general-decima-tercera"
  , "disposicion-general-decima-cuarta", "disposicion-general-decima-quinta"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera"
  , "disposicion-transitoria-decima-segunda", "disposicion-transitoria-decima-tercera"
  , "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta"
  , "disposicion-transitoria-decima-sexta", "disposicion-transitoria-decima-septima"
  , "disposicion-transitoria-decima-octava", "disposicion-transitoria-vigesima"
  , "disposicion-transitoria-vigesima-primera", "disposicion-transitoria-vigesimo-segunda"
  , "disposicion-transitoria-vigesima-tercera", "disposicion-transitoria-vigesima-cuarta"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Art. 264-A COESCOP: conceptos clave del Cuerpo de Seguridad y Vigilancia Penitenciaria. -/
inductive ConceptoPenitenciarioArt264A where
  | comando
  | antiguedad
  | nivelDeGestion
  | rol
  deriving DecidableEq, Repr, BEq

/-- Art. 266-A COESCOP: roles del nivel directivo del CSVP. -/
inductive RolDirectivoCSVPArt266A where
  | mandoInstitucional
  | controlEstrategicoOperacional
  deriving DecidableEq, Repr, BEq

/-- Art. 266-B COESCOP: roles del nivel operativo del CSVP. -/
inductive RolOperativoCSVPArt266B where
  | supervisionOperativa
  | ejecucionOperativa
  deriving DecidableEq, Repr, BEq

/-- Art. 267 COESCOP: entidades complementarias de seguridad de los GAD municipales/metropolitanos. -/
inductive EntidadComplementariaGADArt267 where
  | cuerpoControlMunicipalMetropolitano
  | cuerpoAgentesCivilesTransito
  | cuerpoBomberos
  deriving DecidableEq, Repr, BEq

/-- Art. 287 COESCOP: clasificación tripartita de faltas administrativas en entidades complementarias. -/
inductive NivelFaltaComplementariaArt287 where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

/-- Art. 296 COESCOP: órgano sancionador para faltas leves según exista o no reiteración. -/
inductive OrganoSancionadorLevesCompArt296 where
  | maximaAutoridadNivelDirectivoODelegado
  | comisionAdministracionDisciplinaria
  deriving DecidableEq, Repr, BEq

/-- Disposición General Sexta Innumerada Tercera: 5 niveles de uso progresivo o racional de la fuerza. -/
inductive NivelUsoFuerzaDG6_3 where
  | presenciaPolicial
  | verbalizacion
  | controlFisico
  | tecnicasDefensivasNoLetales
  | fuerzaPotencialLetal
  deriving DecidableEq, Repr, BEq

/-- Disposición Transitoria Novena / Undécima: régimen normativo aplicable según fecha de inicio. -/
inductive RegimenTransitorioAplicable where
  | normativaAnteriorAlInicio
  | codigoOrganicoCOESCOP
  deriving DecidableEq, Repr, BEq

/-- Disposición Transitoria Vigésimo Segunda: prestación de cesantía para el Cuerpo de Vigilantes CTE. -/
inductive PrestacionCesantiaCTEDT22 where
  | prestacionComplementariaActuarial
  | entregaAportesPersonales
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (sin catch-alls ni constantes muertas)
-- ============================================================================

/-- Art. 262 COESCOP: operaciones del Cuerpo de Vigilancia de la CTE en red vial estatal y troncales. -/
def competenciaVigilanciaCTEArt262 (enRedVialEstatalOTroncal sujetaRegulacionNacional : Bool) : Bool :=
  enRedVialEstatalOTroncal && sujetaRegulacionNacional

/-- Art. 264-C COESCOP: rectoría del Organismo Técnico del SNRS sobre el CSVP. -/
def rectoriaOrganismoTecnicoCSVPArt264C (porOrganismoTecnicoSNRS : Bool) : Bool :=
  porOrganismoTecnicoSNRS

/-- Art. 265 COESCOP: apoyo inmediato de Policía Nacional y complementario de FFAA en amotinamientos
    con amenaza inminente a la vida/integridad cuando se superen las capacidades del CSVP. -/
def apoyoFuerzaPublicaMotinArt265 (amenazaInminenteVidaOIntegridad superadaCapacidadCSVP : Bool) :
    Bool :=
  amenazaInminenteVidaOIntegridad && superadaCapacidadCSVP

/-- Art. 266-C COESCOP: designación y remoción del Jefe de Seguridad Penitenciaria por la máxima
    autoridad del Organismo Técnico de entre los servidores del Cuerpo. -/
def designacionJefePenitenciarioArt266C (deEntreServidoresCSVP
    porMaximaAutoridadOrganismoTecnico cumpleRequisitos : Bool) : Bool :=
  deEntreServidoresCSVP && porMaximaAutoridadOrganismoTecnico && cumpleRequisitos

/-- Art. 266-D COESCOP: atribuciones del Jefe de Seguridad Penitenciaria en línea única de mando. -/
def atribucionJefeCSVPValidaArt266D (lineaUnicaMando sujetaDirectricesOrganismoTecnico : Bool) :
    Bool :=
  lineaUnicaMando && sujetaDirectricesOrganismoTecnico

/-- Art. 266-E COESCOP: actuación en centros de adultos y en centros de adolescentes infractores
    únicamente a través del grupo especializado conforme al CONA. -/
def asignacionCentroCSVPValidaArt266E (esCentroAdolescentes porGrupoEspecializado : Bool) : Bool :=
  !esCentroAdolescentes || porGrupoEspecializado

/-- Art. 266-F COESCOP: al menos `4` años de experiencia en seguridad y custodia en centros de
    privación de libertad para integrar Grupos Especiales de Seguridad Penitenciaria. -/
def minExperienciaGrupoEspecialAniosArt266F : Anios := ⟨4⟩

def elegibleGrupoEspecialPenitenciarioArt266F (aniosExperienciaCustodia : Anios) : Bool :=
  decide (aniosExperienciaCustodia.valor ≥ minExperienciaGrupoEspecialAniosArt266F.valor)

/-- Art. 266-F (1) COESCOP: reincorporación de pensionistas ISSPOL policiales/militares hasta
    culminación de primera cohorte regular de `3` años y reliquidación mínima igual a la original. -/
def duracionCohorteRegularAniosArt266F1 : Anios := ⟨3⟩

def reincorporacionISSPOLPermitidaArt266F1 (aproboProgramaIntensivo noAfectaEscalafon : Bool)
    (aniosDesdeInicioCohorte : Anios) : Bool :=
  aproboProgramaIntensivo && noAfectaEscalafon &&
  decide (aniosDesdeInicioCohorte.valor ≤ duracionCohorteRegularAniosArt266F1.valor)

def reliquidacionMinimaValidaArt266F1 (liquidacionOriginal nuevaReliquidacion : CentavosUSD) : Bool :=
  decide (nuevaReliquidacion.valor ≥ liquidacionOriginal.valor)

/-- Art. 266-G COESCOP: inhabilidades específicas del CSVP (sentencia COIP, datos falsos, o
    parentesco hasta `4`to grado de consanguinidad o `2`do de afinidad o dependencia económica con PPL). -/
def maxConsanguinidadInhabilPPLArt266G : Nat := 4
def maxAfinidadInhabilPPLArt266G : Nat := 2

def incurreInhabilidadPenitenciariaArt266G (gradoConsangPPL gradoAfinidadPPL : Nat)
    (sentenciaCOIP infoFalsa vinculoConyugalOHechoPPL dependenciaEconomicaPPL : Bool) : Bool :=
  sentenciaCOIP || infoFalsa || vinculoConyugalOHechoPPL || dependenciaEconomicaPPL ||
  decide (gradoConsangPPL ≥ 1 && gradoConsangPPL ≤ maxConsanguinidadInhabilPPLArt266G) ||
  decide (gradoAfinidadPPL ≥ 1 && gradoAfinidadPPL ≤ maxAfinidadInhabilPPLArt266G)

/-- Art. 266-H COESCOP: 5 requisitos de ingreso de aspirantes al CSVP. -/
def aspiranteCSVPElegibleArt266H (declaracionPatrimonial declaracionNoCorrupcion
    libreInhabilidades sinAntecedentesNiVinculosCriminales : Bool) : Bool :=
  declaracionPatrimonial && declaracionNoCorrupcion && libreInhabilidades &&
  sinAntecedentesNiVinculosCriminales

/-- Art. 269 COESCOP: funciones cantonales de Agentes de Control Municipal o Metropolitano. -/
def funcionAgenteControlMunicipalArt269 (dentroJurisdiccionCantonal
    cumpleOrdenAutoridadCompetente : Bool) : Bool :=
  dentroJurisdiccionCantonal && cumpleOrdenAutoridadCompetente

/-- Art. 272 COESCOP: competencias de Agentes Civiles de Tránsito según planificación GAD
    enmarcada en disposiciones de la autoridad nacional de tránsito. -/
def competenciaAgentesTransitoArt272 (enCircunscripcionGAD
    enmarcadaEnAutoridadNacional : Bool) : Bool :=
  enCircunscripcionGAD && enmarcadaEnAutoridadNacional

/-- Art. 274 COESCOP: autonomía jurídica/financiera y transferencia directa a cuentas de Bomberos. -/
def autonomiaYTransferenciaBomberosArt274 (adscritoGAD transferenciaDirectaCuentaPropia : Bool) :
    Bool :=
  adscritoGAD && transferenciaDirectaCuentaPropia

/-- Art. 275 COESCOP: articulación de gestión cantonal contra incendios con rectoría nacional. -/
def competenciaServicioBomberosArt275 (gestionCantonalGAD articuladoRectorRiesgos : Bool) : Bool :=
  gestionCantonalGAD && articuladoRectorRiesgos

/-- Art. 276 COESCOP: competencias operativas de prevención, extinción, socorro y salvamento. -/
def funcionCuerpoBomberosValidaArt276 (protocolosRiesgos enCircunscripcion : Bool) : Bool :=
  protocolosRiesgos && enCircunscripcion

/-- Art. 277 COESCOP: informe trimestral (`3` meses) de GAD al ente rector en gestión de riesgos
    sobre personal de bomberos remunerado y voluntario. -/
def periodicidadInformeBomberosMesesArt277 : Meses := ⟨3⟩

def informeBomberosEnPlazoArt277 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≤ periodicidadInformeBomberosMesesArt277.valor)

/-- Art. 278 COESCOP: régimen del bombero voluntario (sin relación laboral, dotación obligatoria
    salvo recursos propios y puntaje adicional para ingresar como remunerado). -/
def regimenBomberoVoluntarioArt278 (debidamenteRegistrado cuentaConRecursosPropios
    dotadoSeguroUniformeEPP : Bool) : Bool :=
  debidamenteRegistrado && (cuentaConRecursosPropios || dotadoSeguroUniformeEPP)

/-- Art. 281 COESCOP: Comité de Administración y Planificación integrado por `4` miembros
    con voto dirimente de la máxima autoridad del Cuerpo de Bomberos. -/
def miembrosComiteBomberosArt281 : Nat := 4

def integracionComiteBomberosValidaArt281 (numMiembros : Nat)
    (presideMaximaAutoridadConVotoDirimente : Bool) : Bool :=
  decide (numMiembros == miembrosComiteBomberosArt281) && presideMaximaAutoridadConVotoDirimente

/-- Art. 282 COESCOP: atribuciones del Comité (incluye solo estímulos no económicos). -/
def competenciaComiteBomberosArt282 (esEstimuloEconomico : Bool) : Bool :=
  !esEstimuloEconomico

/-- Art. 283 COESCOP: sesiones ordinarias del Comité al menos `1` vez al año. -/
def minSesionesOrdinariasAnioArt283 : Nat := 1

def sesionesAnualesComiteValidasArt283 (sesionesOrdinariasAnuales : Nat)
    (convocadasPorMaximaAutoridad : Bool) : Bool :=
  convocadasPorMaximaAutoridad &&
  decide (sesionesOrdinariasAnuales ≥ minSesionesOrdinariasAnioArt283)

/-- Art. 284 COESCOP: aprobación de resoluciones con votos afirmativos de la mitad más uno de
    los miembros asistentes. -/
def resolucionComiteAprobadaArt284 (miembrosAsistentes votosAfirmativos : Nat) : Bool :=
  miembrosAsistentes > 0 &&
  decide (votosAfirmativos ≤ miembrosAsistentes) &&
  decide (votosAfirmativos ≥ miembrosAsistentes / 2 + 1)

/-- Art. 288 COESCOP: falta leve general en entidades complementarias por ausencia injustificada
    hasta por `24` horas sin afectar el servicio. -/
def maxHorasAusenciaLeveCompArt288 : Horas := ⟨24⟩

def esFaltaLeveCompArt288 (horasAusencia : Horas) (justificada afectaServicio : Bool) : Bool :=
  !justificada && !afectaServicio && horasAusencia.valor > 0 &&
  decide (horasAusencia.valor ≤ maxHorasAusenciaLeveCompArt288.valor)

/-- Art. 289 COESCOP: falta grave general por ausencia injustificada de `2` días consecutivos. -/
def diasAusenciaGraveCompArt289 : Dias := ⟨2⟩

def esFaltaGraveCompArt289 (diasAusenciaConsecutivos : Dias) (justificada : Bool) : Bool :=
  !justificada && decide (diasAusenciaConsecutivos.valor == diasAusenciaGraveCompArt289.valor)

/-- Art. 290 COESCOP: falta muy grave general por ausencia injustificada de `3` o más días consecutivos. -/
def minDiasAusenciaMuyGraveCompArt290 : Dias := ⟨3⟩

def esFaltaMuyGraveCompArt290 (diasAusenciaConsecutivos : Dias) (justificada : Bool) : Bool :=
  !justificada && decide (diasAusenciaConsecutivos.valor ≥ minDiasAusenciaMuyGraveCompArt290.valor)

/-- Art. 291 COESCOP: faltas graves específicas del Cuerpo de Vigilancia de la CTE. -/
def esFaltaGraveCTEArt291 (contravencionTransitoEnConduccion noNotificoBoleta
    boletaIncompletaQueLimitaDerechos : Bool) : Bool :=
  contravencionTransitoEnConduccion || noNotificoBoleta || boletaIncompletaQueLimitaDerechos

/-- Art. 292 COESCOP: faltas muy graves específicas del Cuerpo de Vigilancia de la CTE. -/
def esFaltaMuyGraveCTEArt292 (boletaFicticiaParaAfectarTercero dadivaPorParteSesgado : Bool) : Bool :=
  boletaFicticiaParaAfectarTercero || dadivaPorParteSesgado

/-- Art. 293 COESCOP: régimen específico del CSVP (extensión a centros de adolescentes infractores
    y agravación automática por reincidencia dentro de `365` días). -/
def ventanaReincidenciaCSVPArt293 : Dias := ⟨365⟩

def calificarFaltaConReincidenciaCSVPArt293 (nivelBase : NivelFaltaComplementariaArt287)
    (reincidenciaPreviaMismoNivel : Bool) (diasDesdePrimeraFalta : Dias) :
    NivelFaltaComplementariaArt287 :=
  if !reincidenciaPreviaMismoNivel ||
     diasDesdePrimeraFalta.valor > ventanaReincidenciaCSVPArt293.valor then
    nivelBase
  else match nivelBase with
  | .leve => .grave
  | .grave => .muyGrave
  | .muyGrave => .muyGrave

/-- Art. 294 COESCOP: faltas graves específicas de los Cuerpos de Agentes Civiles de Tránsito. -/
def esFaltaGraveACTArt294 (boletaIncompletaLimitaDerechos noNotificoBoleta
    contravencionEnJornada : Bool) : Bool :=
  boletaIncompletaLimitaDerechos || noNotificoBoleta || contravencionEnJornada

/-- Art. 295 COESCOP: faltas muy graves específicas de los Cuerpos de Agentes Civiles de Tránsito. -/
def esFaltaMuyGraveACTArt295 (boletaFicticiaParaAfectarTercero dadivaPorParteSesgado : Bool) : Bool :=
  boletaFicticiaParaAfectarTercero || dadivaPorParteSesgado

/-- Art. 296 COESCOP: órgano competente para sancionar faltas leves según exista reiteración. -/
def organoCompetenteLevesCompArt296 (existeReiteracion : Bool) : OrganoSancionadorLevesCompArt296 :=
  if existeReiteracion then .comisionAdministracionDisciplinaria
  else .maximaAutoridadNivelDirectivoODelegado

/-- Art. 297 COESCOP: Comisión de Administración Disciplinaria (`3` miembros + secretaría jurídica,
    sin conflictos de intereses). -/
def miembrosComisionDisciplinariaCompArt297 : Nat := 3

def comisionDisciplinariaCompValidaArt297 (numMiembros : Nat)
    (secretariaJuridica sinConflictoIntereses : Bool) : Bool :=
  decide (numMiembros == miembrosComisionDisciplinariaCompArt297) &&
  secretariaJuridica && sinConflictoIntereses

/-- Art. 298 COESCOP: procedimiento falta leve (`2` días descargos, `3` días resolución motivada). -/
def terminoDescargosLeveCompDiasArt298 : Dias := ⟨2⟩
def terminoResolucionLeveCompDiasArt298 : Dias := ⟨3⟩

def evaluarProcedimientoLeveCompArt298 (diasDescargos diasResolucion : Dias)
    (motivada : Bool) : Bool :=
  motivada &&
  decide (diasDescargos.valor ≤ terminoDescargosLeveCompDiasArt298.valor) &&
  decide (diasResolucion.valor ≤ terminoResolucionLeveCompDiasArt298.valor)

/-- Art. 299 COESCOP: reincidencia falta leve en `365` días (`3` días audiencia, `3` días apelación,
    `8` días resolución definitiva). -/
def ventanaReincidenciaCompDiasArt299 : Dias := ⟨365⟩
def terminoAudienciaReincidenciaCompDiasArt299 : Dias := ⟨3⟩
def terminoApelacionReincidenciaCompDiasArt299 : Dias := ⟨3⟩
def terminoResolucionApelacionCompDiasArt299 : Dias := ⟨8⟩

def evaluarReincidenciaCompArt299 (diasEntreFaltas diasAudiencia
    diasApelacion diasResolucionApelacion : Dias) : Bool :=
  decide (diasEntreFaltas.valor ≤ ventanaReincidenciaCompDiasArt299.valor) &&
  decide (diasAudiencia.valor ≤ terminoAudienciaReincidenciaCompDiasArt299.valor) &&
  decide (diasApelacion.valor ≤ terminoApelacionReincidenciaCompDiasArt299.valor) &&
  decide (diasResolucionApelacion.valor ≤ terminoResolucionApelacionCompDiasArt299.valor)

/-- Art. 300 COESCOP: doble instancia administrativa en faltas graves y muy graves. -/
def instanciasSumarioCompArt300 (primeraInstanciaComision segundaInstanciaMaximaAutoridadRectora :
    Bool) : Bool :=
  primeraInstanciaComision && segundaInstanciaMaximaAutoridadRectora

/-- Art. 301 COESCOP: inicio de sumario (`3` días auto inicial, `3` días notificación, `10` días
    contestación; rebeldía no suspende). -/
def terminoAutoInicialCompDiasArt301 : Dias := ⟨3⟩
def terminoNotificacionAutoCompDiasArt301 : Dias := ⟨3⟩
def terminoContestacionCompDiasArt301 : Dias := ⟨10⟩

def evaluarInicioSumarioCompArt301 (diasAuto diasNotif diasContestacion : Dias) : Bool :=
  decide (diasAuto.valor ≤ terminoAutoInicialCompDiasArt301.valor) &&
  decide (diasNotif.valor ≤ terminoNotificacionAutoCompDiasArt301.valor) &&
  decide (diasContestacion.valor ≤ terminoContestacionCompDiasArt301.valor)

/-- Art. 302 COESCOP: audiencia en sumario (fijación máx. `7` días desde notificación,
    `2` ocasiones de inasistencia imputable al sumariado). -/
def terminoFijacionAudienciaCompDiasArt302 : Dias := ⟨7⟩
def maxInasistenciasAudienciaCompArt302 : Nat := 2

def evaluarAudienciaCompArt302 (diasFijacion : Dias) (inasistenciasSumariado : Nat) :
    Bool × Bool :=
  ( decide (diasFijacion.valor ≤ terminoFijacionAudienciaCompDiasArt302.valor)
  , inasistenciasSumariado ≥ maxInasistenciasAudienciaCompArt302
  )

/-- Art. 303 COESCOP: notificación de resolución motivada escrita en `3` días desde audiencia. -/
def terminoNotifResolucionCompDiasArt303 : Dias := ⟨3⟩

def notificacionResolucionCompValidaArt303 (diasDesdeAudiencia : Dias) (escritaYMotivada : Bool) :
    Bool :=
  escritaYMotivada &&
  decide (diasDesdeAudiencia.valor ≤ terminoNotifResolucionCompDiasArt303.valor)

/-- Art. 304 COESCOP: notificación por correo institucional y forma personal en trabajo o domicilio. -/
def notificacionEscritaCompCompletaArt304 (correoInstitucional notificacionPersonal
    denuncianteSenaloDomicilio notificadoDenunciante : Bool) : Bool :=
  correoInstitucional && notificacionPersonal &&
  (!denuncianteSenaloDomicilio || notificadoDenunciante)

/-- Art. 305 COESCOP: apelación en entidades complementarias (término máx. `3` días suspensivo,
    resolución definitiva en `8` días). -/
def terminoApelacionCompDiasArt305 : Dias := ⟨3⟩
def terminoResolucionApelacionCompDiasArt305 : Dias := ⟨8⟩

def evaluarApelacionCompArt305 (diasApelacion diasResolucion : Dias) : Bool :=
  decide (diasApelacion.valor ≤ terminoApelacionCompDiasArt305.valor) &&
  decide (diasResolucion.valor ≤ terminoResolucionApelacionCompDiasArt305.valor)

/-- DG 1 COESCOP: uniformes y colores distintos a Policía Nacional y Fuerzas Armadas. -/
def uniformeDistintoPNFFAA_DG1 (coloresDistintosPNyFFAA : Bool) : Bool :=
  coloresDistintosPNyFFAA

/-- DG 2 COESCOP: uso de armas letales limitado a Policía Nacional y CSVP (o autorización expresa). -/
def usoArmasPermitidoDG2 (esPoliciaNacional esCSVP esArmaLetal autorizacionControlArmas : Bool) :
    Bool :=
  !esArmaLetal || esPoliciaNacional || esCSVP || autorizacionControlArmas

/-- DG 3 COESCOP: reconocimiento de tiempo de servicio previo al incorporarse al SNMLCF o SPP. -/
def reconocimientoTiempoServicioDG3 (cumpleRequisitosIngreso : Bool) (aniosPrevios : Anios) :
    Anios :=
  if cumpleRequisitosIngreso then aniosPrevios else ⟨0⟩

/-- DG 6 COESCOP: trato preferente y homologación para ciudadanos ecuatorianos retornados,
    excepto en la Policía Nacional. -/
def aplicaTratoPreferenteRetornadosDG6 (esPoliciaNacional ciudadanoEcuatorianoRetornado
    tituloReconocidoExterior : Bool) : Bool :=
  !esPoliciaNacional && ciudadanoEcuatorianoRetornado && tituloReconocidoExterior

/-- DG 6-innum-1 COESCOP: trazabilidad, autorización e inutilización/destrucción de bienes en desuso. -/
def gestionUniformesYDestruccionValidaDG6_1 (registroTrazable proveedorAutorizado
    bienEnDesuso inutilizadoODestruido : Bool) : Bool :=
  registroTrazable && proveedorAutorizado && (!bienEnDesuso || inutilizadoODestruido)

/-- DG 6-innum-3 COESCOP: evaluación del uso progresivo/racional de la fuerza y asistencia inmediata
    médica/psicológica cuando el uso de arma de fuego letal cause lesión o muerte. -/
def evaluarUsoFuerzaYAsistenciaDG6_3 (nivel : NivelUsoFuerzaDG6_3)
    (peligroActualRealInminenteVida causoLesionOMuerte recibioAsistenciaInmediata : Bool) :
    Bool :=
  let nivelPermitido :=
    match nivel with
    | .fuerzaPotencialLetal => peligroActualRealInminenteVida
    | _ => true
  let asistenciaOk :=
    match nivel with
    | .fuerzaPotencialLetal => !causoLesionOMuerte || recibioAsistenciaInmediata
    | _ => true
  nivelPermitido && asistenciaOk

/-- DG 9 COESCOP: cargos especializados no policiales ocupados por personal civil bajo LOSEP. -/
def contratacionPersonalCivilPolicialDG9 (cargoEspecializadoNoOcupablePorPolicial
    sujetoALOSEPyManual : Bool) : Bool :=
  cargoEspecializadoNoOcupablePorPolicial && sujetoALOSEPyManual

/-- DG 10 COESCOP: continuidad de carrera y ascensos policiales durante traslado a SNI o SNMLCF. -/
def continuidadCarreraEnTrasladoDG10 (trasladadoASNIoSNMLCF : Bool) : Bool :=
  trasladadoASNIoSNMLCF

/-- DG 11 COESCOP: variantes GAD en estructuras de carrera con estudios técnicos y parámetros del Código. -/
def varianteCarreraGADValidaDG11 (conEstudiosTecnicos respetaParametrosCOESCOP : Bool) : Bool :=
  conEstudiosTecnicos && respetaParametrosCOESCOP

/-- DG 13 COESCOP: subrogación de vacante de máxima autoridad por funcionario de mayor antigüedad
    por un tiempo no mayor a `30` días. -/
def maxDiasSubrogacionMaximaAutoridadDG13 : Dias := ⟨30⟩

def subrogacionMaximaAutoridadEnPlazoDG13 (esMayorAntiguedad : Bool) (diasSubrogacion : Dias) :
    Bool :=
  esMayorAntiguedad &&
  decide (diasSubrogacion.valor ≤ maxDiasSubrogacionMaximaAutoridadDG13.valor)

/-- DT 1 COESCOP: `180` días para expedición de reglamentos y aplicación más favorable entretanto. -/
def plazoReglamentosDiasDT1 : Dias := ⟨180⟩

def reglamentosEnPlazoDT1 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReglamentosDiasDT1.valor)

/-- DT 2 COESCOP: plazo no mayor a `360` días para estudios actuariales MRL/IESS. -/
def plazoEstudiosActuarialesDiasDT2 : Dias := ⟨360⟩

def estudiosActuarialesEnPlazoDT2 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoEstudiosActuarialesDiasDT2.valor)

/-- DT 3 COESCOP: `180` días para coordinación de acreditación ante educación superior. -/
def plazoAcreditacionEducSuperiorDiasDT3 : Dias := ⟨180⟩

def acreditacionEducSuperiorEnPlazoDT3 (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ plazoAcreditacionEducSuperiorDiasDT3.valor)

/-- DT 4 COESCOP: `1` año para homologación de perfiles y salarios. -/
def plazoHomologacionAniosDT4 : Anios := ⟨1⟩

def homologacionSalariosEnPlazoDT4 (aniosDesdeVigencia : Anios)
    (estudioTrabajo dictamenFavorableFinanzas : Bool) : Bool :=
  estudioTrabajo && dictamenFavorableFinanzas &&
  decide (aniosDesdeVigencia.valor ≤ plazoHomologacionAniosDT4.valor)

/-- DT 7 COESCOP: respeto de contratos vigentes de prestación de servicios policiales hasta plazo convenido. -/
def contratoServiciosPolicialesVigenteDT7 (suscritoAntesVigencia dentroPlazoConvenio : Bool) : Bool :=
  suscritoAntesVigencia && dentroPlazoConvenio

/-- DT 8 COESCOP: `365` días para reintegro de servidores policiales en entidades ajenas a misión. -/
def plazoReintegroPolicialDiasDT8 : Dias := ⟨365⟩

def reintegroPolicialEnPlazoDT8 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReintegroPolicialDiasDT8.valor)

/-- DT 9 COESCOP: ultraactividad de ley vigente al inicio de sumarios y procesos de ascenso en trámite. -/
def leyAplicableProcesoEnTramiteDT9 (iniciadoAntesVigencia : Bool) : RegimenTransitorioAplicable :=
  if iniciadoAntesVigencia then .normativaAnteriorAlInicio else .codigoOrganicoCOESCOP

/-- DT 10 COESCOP: `1` año para unificación de periodos de ascensos y reorganización de promociones. -/
def plazoUnificacionAscensosAniosDT10 : Anios := ⟨1⟩

def unificacionAscensosEnPlazoDT10 (aniosDesdePublicacion : Anios) : Bool :=
  decide (aniosDesdePublicacion.valor ≤ plazoUnificacionAscensosAniosDT10.valor)

/-- DT 11 COESCOP: ultraactividad de tiempos de permanencia del Art. 85 Ley de Personal 1998 hasta
    el ascenso al grado inmediato superior. -/
def tiemposPermanenciaAplicablesDT11 (yaAscendioBajoCOESCOP : Bool) : RegimenTransitorioAplicable :=
  if yaAscendioBajoCOESCOP then .codigoOrganicoCOESCOP else .normativaAnteriorAlInicio

/-- DT 12 COESCOP: `1` año para transición de carrera del Personal de Servicios PN. -/
def plazoTransicionServiciosAniosDT12 : Anios := ⟨1⟩

def transicionServiciosEnPlazoDT12 (aniosDesdePublicacion : Anios) : Bool :=
  decide (aniosDesdePublicacion.valor ≤ plazoTransicionServiciosAniosDT12.valor)

/-- DT 13 COESCOP: `90` días del CES para asegurar ingreso civil y policial al ITSPN. -/
def plazoIngresoITSPNDiasDT13 : Dias := ⟨90⟩

def normativaIngresoITSPNEnPlazoDT13 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoIngresoITSPNDiasDT13.valor)

/-- DT 14 COESCOP: `180` días del CES para estudios de carreras universitarias en seguridad ciudadana. -/
def plazoEstudiosCESDiasDT14 : Dias := ⟨180⟩

def estudiosCESEnPlazoDT14 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoEstudiosCESDiasDT14.valor)

/-- DT 15 COESCOP: `180` días para adscripción del ITSPN a SENESCYT. -/
def plazoAdscripcionITSPNDiasDT15 : Dias := ⟨180⟩

def adscripcionITSPNEnPlazoDT15 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoAdscripcionITSPNDiasDT15.valor)

/-- DT 16 COESCOP: `30` días desde la adscripción para convocar concurso de rector del ITSPN. -/
def plazoConcursoRectorITSPNDiasDT16 : Dias := ⟨30⟩

def concursoRectorITSPNEnPlazoDT16 (diasDesdeAdscripcion : Dias) : Bool :=
  decide (diasDesdeAdscripcion.valor ≤ plazoConcursoRectorITSPNDiasDT16.valor)

/-- DT 17 COESCOP: `90` días para gestiones presupuestarias del SNMLCF. -/
def plazoPresupuestoSNMLCFDiasDT17 : Dias := ⟨90⟩

def presupuestoSNMLCFEnPlazoDT17 (diasDesdeExpedicion : Dias) : Bool :=
  decide (diasDesdeExpedicion.valor ≤ plazoPresupuestoSNMLCFDiasDT17.valor)

/-- DT 18 COESCOP: `120` días para transferencia integral de bienes y partidas al Servicio Forense. -/
def plazoTransferenciaForenseDiasDT18 : Dias := ⟨120⟩

def transferenciaForenseEnPlazoDT18 (diasDesdeExpedicion : Dias) : Bool :=
  decide (diasDesdeExpedicion.valor ≤ plazoTransferenciaForenseDiasDT18.valor)

/-- DT 20 COESCOP: ratificación de máxima autoridad directiva hasta por `1` período adicional. -/
def maxPeriodosAdicionalesDT20 : Nat := 1

def ratificacionPeriodoAdicionalValidaDT20 (periodosAdicionales : Nat) : Bool :=
  decide (periodosAdicionales ≤ maxPeriodosAdicionalesDT20)

/-- DT 21 COESCOP: responsabilidad subsidiaria del Estado Central por cesantía CTE únicamente
    cuando el FCPC carezca de recursos económicos para obligaciones en curso de pago. -/
def responsabilidadSubsidiariaFCPC_DT21 (saldoCuentaIndividual disponibleEnFCPC : CentavosUSD) :
    Bool :=
  disponibleEnFCPC.valor < saldoCuentaIndividual.valor

/-- DT 22 COESCOP: `20` o más años de servicio en Cuerpo de Vigilantes CTE -> prestación
    complementaria actuarial; `< 20` años -> entrega de aportes personales. -/
def umbralServicioCesantiaCTEAniosDT22 : Anios := ⟨20⟩

def prestacionCesantiaCTEDT22 (aniosServicioCTE : Anios) : PrestacionCesantiaCTEDT22 :=
  if aniosServicioCTE.valor ≥ umbralServicioCesantiaCTEAniosDT22.valor then
    .prestacionComplementariaActuarial
  else .entregaAportesPersonales

/-- DT 23 COESCOP: indexación anual de transferencia solidaria CTE según inflación anual anterior. -/
def calculoTransferenciaSolidariaIndexadaDT23 (montoBase : CentavosUSD)
    (inflacionAnualBps : PuntosBase) : CentavosUSD :=
  ⟨montoBase.valor + aplicarPuntosBase montoBase.valor inflacionAnualBps⟩

/-- DT 24 COESCOP: liquidación del extinto Fondo de Cesantía y Mortuoria de Empleados Civiles CTG
    con tope máximo de USD `53100` y excedentes al patrimonio del FCPC. -/
def topeLiquidacionFondoCTG_DolaresDT24 : DolaresUSD := ⟨53100⟩

def liquidacionFondoCivilesCTG_DT24 (montoLiquidado : DolaresUSD) : DolaresUSD :=
  ⟨min montoLiquidado.valor topeLiquidacionFondoCTG_DolaresDT24.valor⟩

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque03 (98/98 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-260", categoria := .no_operativa, resumen := "Enunciado de estructura orgánica del CVA truncado sin tabla en texto consolidado.", funcionesAsociadas := [] }
  , { unidadId := "art-261", categoria := .definicion, resumen := "Definición institucional del Cuerpo de Vigilancia de la Comisión de Tránsito del Ecuador.", funcionesAsociadas := [] }
  , { unidadId := "art-262", categoria := .regla_determinista, resumen := "Competencias operativas de tránsito de la CTE en red vial estatal y troncales.", funcionesAsociadas := ["competenciaVigilanciaCTEArt262"] }
  , { unidadId := "art-263", categoria := .no_operativa, resumen := "Enunciado de estructura orgánica de la CTE truncado sin tabla en texto consolidado.", funcionesAsociadas := [] }
  , { unidadId := "art-264", categoria := .definicion, resumen := "Naturaleza jurídica civil, armada y especializada del Cuerpo de Seguridad Penitenciaria.", funcionesAsociadas := [] }
  , { unidadId := "art-264-a", categoria := .definicion, resumen := "Definiciones legales de comando, antigüedad, nivel de gestión y rol en CSVP.", funcionesAsociadas := ["ConceptoPenitenciarioArt264A"] }
  , { unidadId := "art-264-b", categoria := .no_operativa, resumen := "Remisión al régimen jurídico especial reglamentario del CSVP.", funcionesAsociadas := [] }
  , { unidadId := "art-264-c", categoria := .regla_determinista, resumen := "Rectoría del Organismo Técnico del SNRS sobre el CSVP.", funcionesAsociadas := ["rectoriaOrganismoTecnicoCSVPArt264C"] }
  , { unidadId := "art-265", categoria := .regla_derrotable, resumen := "Funciones del CSVP y apoyo de PN y FFAA en amotinamientos con peligro inminente.", funcionesAsociadas := ["apoyoFuerzaPublicaMotinArt265"] }
  , { unidadId := "art-266", categoria := .no_operativa, resumen := "Enunciado de estructura orgánica del CSVP truncado sin tabla en texto consolidado.", funcionesAsociadas := [] }
  , { unidadId := "art-266-a", categoria := .definicion, resumen := "Roles del nivel directivo del CSVP: Mando Institucional y Control Estratégico.", funcionesAsociadas := ["RolDirectivoCSVPArt266A"] }
  , { unidadId := "art-266-b", categoria := .definicion, resumen := "Roles del nivel operativo del CSVP: Supervisión y Ejecución Operativa.", funcionesAsociadas := ["RolOperativoCSVPArt266B"] }
  , { unidadId := "art-266-c", categoria := .regla_determinista, resumen := "Designación y remoción del Jefe de Seguridad Penitenciaria por Organismo Técnico.", funcionesAsociadas := ["designacionJefePenitenciarioArt266C"] }
  , { unidadId := "art-266-d", categoria := .regla_determinista, resumen := "Atribuciones funcionales y línea única de mando de la máxima autoridad del CSVP.", funcionesAsociadas := ["atribucionJefeCSVPValidaArt266D"] }
  , { unidadId := "art-266-e", categoria := .regla_determinista, resumen := "Ámbito de servidores de carrera CSVP y grupo especializado en adolescentes infractores.", funcionesAsociadas := ["asignacionCentroCSVPValidaArt266E"] }
  , { unidadId := "art-266-f", categoria := .regla_determinista, resumen := "Grupos Especiales de Seguridad Penitenciaria: mínimo 4 años de experiencia.", funcionesAsociadas := ["minExperienciaGrupoEspecialAniosArt266F", "elegibleGrupoEspecialPenitenciarioArt266F"] }
  , { unidadId := "art-266-f-1", categoria := .regla_determinista, resumen := "Reincorporación de pensionistas ISSPOL hasta cohorte de 3 años y reliquidación mínima.", funcionesAsociadas := ["duracionCohorteRegularAniosArt266F1", "reincorporacionISSPOLPermitidaArt266F1", "reliquidacionMinimaValidaArt266F1"] }
  , { unidadId := "art-266-g", categoria := .regla_determinista, resumen := "Inhabilidades específicas CSVP: COIP, falsedad y parentesco 4to/2do grado con PPL.", funcionesAsociadas := ["maxConsanguinidadInhabilPPLArt266G", "maxAfinidadInhabilPPLArt266G", "incurreInhabilidadPenitenciariaArt266G"] }
  , { unidadId := "art-266-h", categoria := .regla_determinista, resumen := "Requisitos específicos de ingreso al CSVP y declaraciones juramentadas.", funcionesAsociadas := ["aspiranteCSVPElegibleArt266H"] }
  , { unidadId := "art-266-i", categoria := .definicion, resumen := "Definición del Centro de Formación y Capacitación Penitenciaria.", funcionesAsociadas := [] }
  , { unidadId := "art-267", categoria := .definicion, resumen := "Enumeración de las 3 entidades complementarias de seguridad de los GAD.", funcionesAsociadas := ["EntidadComplementariaGADArt267"] }
  , { unidadId := "art-268", categoria := .definicion, resumen := "Definición operativa de los Cuerpos de Agentes de Control Municipal o Metropolitano.", funcionesAsociadas := [] }
  , { unidadId := "art-269", categoria := .regla_determinista, resumen := "Funciones cantonales de control del espacio público y riesgos de Control Municipal.", funcionesAsociadas := ["funcionAgenteControlMunicipalArt269"] }
  , { unidadId := "art-270", categoria := .no_operativa, resumen := "Enunciado de estructura orgánica de Control Municipal truncado sin tabla.", funcionesAsociadas := [] }
  , { unidadId := "art-271", categoria := .definicion, resumen := "Definición operativa de los Cuerpos de Agentes Civiles de Tránsito.", funcionesAsociadas := [] }
  , { unidadId := "art-272", categoria := .regla_determinista, resumen := "Competencias y planificación operativa de Agentes Civiles de Tránsito en GAD.", funcionesAsociadas := ["competenciaAgentesTransitoArt272"] }
  , { unidadId := "art-273", categoria := .no_operativa, resumen := "Enunciado de estructura orgánica de Agentes Civiles de Tránsito truncado sin tabla.", funcionesAsociadas := [] }
  , { unidadId := "art-274", categoria := .regla_determinista, resumen := "Autonomía patrimonial/presupuestaria y transferencia directa a Cuerpos de Bomberos.", funcionesAsociadas := ["autonomiaYTransferenciaBomberosArt274"] }
  , { unidadId := "art-275", categoria := .regla_determinista, resumen := "Rectoría nacional de gestión de riesgos y gestión cantonal contra incendios.", funcionesAsociadas := ["competenciaServicioBomberosArt275"] }
  , { unidadId := "art-276", categoria := .regla_determinista, resumen := "Funciones de prevención, extinción de incendios y salvamento de Bomberos.", funcionesAsociadas := ["funcionCuerpoBomberosValidaArt276"] }
  , { unidadId := "art-277", categoria := .regla_determinista, resumen := "Integración de bomberos remunerados/voluntarios e informe trimestral cada 3 meses.", funcionesAsociadas := ["periodicidadInformeBomberosMesesArt277", "informeBomberosEnPlazoArt277"] }
  , { unidadId := "art-278", categoria := .regla_derrotable, resumen := "Régimen del bombero voluntario: sin relación laboral y dotación salvo recursos propios.", funcionesAsociadas := ["regimenBomberoVoluntarioArt278"] }
  , { unidadId := "art-279", categoria := .definicion, resumen := "Definición del bombero remunerado perteneciente a la carrera de bomberos.", funcionesAsociadas := [] }
  , { unidadId := "art-280", categoria := .no_operativa, resumen := "Enunciado de estructura orgánica de Cuerpos de Bomberos truncado sin tabla.", funcionesAsociadas := [] }
  , { unidadId := "art-281", categoria := .regla_determinista, resumen := "Comité de Administración y Planificación de Bomberos integrado por 4 miembros.", funcionesAsociadas := ["miembrosComiteBomberosArt281", "integracionComiteBomberosValidaArt281"] }
  , { unidadId := "art-282", categoria := .regla_determinista, resumen := "Atribuciones del Comité de Administración y estímulos no económicos.", funcionesAsociadas := ["competenciaComiteBomberosArt282"] }
  , { unidadId := "art-283", categoria := .regla_determinista, resumen := "Convocatoria y mínimo de 1 sesión ordinaria anual del Comité de Administración.", funcionesAsociadas := ["minSesionesOrdinariasAnioArt283", "sesionesAnualesComiteValidasArt283"] }
  , { unidadId := "art-284", categoria := .regla_determinista, resumen := "Quórum decisorio del Comité/Consejo de Administración: mitad más uno de asistentes.", funcionesAsociadas := ["resolucionComiteAprobadaArt284"] }
  , { unidadId := "art-285", categoria := .no_operativa, resumen := "Remisión del modelo de gestión a categorización de planificación y riesgos.", funcionesAsociadas := [] }
  , { unidadId := "art-286", categoria := .no_operativa, resumen := "Facultad de promover brigadas de rescate acuático, subacuático y montaña/selva.", funcionesAsociadas := [] }
  , { unidadId := "art-287", categoria := .definicion, resumen := "Clasificación tripartita de faltas administrativas: leves, graves y muy graves.", funcionesAsociadas := ["NivelFaltaComplementariaArt287"] }
  , { unidadId := "art-288", categoria := .regla_derrotable, resumen := "Faltas leves generales: ausencia injustificada hasta por 24 horas sin afectar servicio.", funcionesAsociadas := ["maxHorasAusenciaLeveCompArt288", "esFaltaLeveCompArt288"] }
  , { unidadId := "art-289", categoria := .regla_derrotable, resumen := "Faltas graves generales: ausencia injustificada por 2 días consecutivos.", funcionesAsociadas := ["diasAusenciaGraveCompArt289", "esFaltaGraveCompArt289"] }
  , { unidadId := "art-290", categoria := .regla_derrotable, resumen := "Faltas muy graves generales: ausencia injustificada por 3 o más días consecutivos.", funcionesAsociadas := ["minDiasAusenciaMuyGraveCompArt290", "esFaltaMuyGraveCompArt290"] }
  , { unidadId := "art-291", categoria := .regla_determinista, resumen := "Faltas graves específicas del Cuerpo de Vigilancia de la CTE.", funcionesAsociadas := ["esFaltaGraveCTEArt291"] }
  , { unidadId := "art-292", categoria := .regla_determinista, resumen := "Faltas muy graves específicas del Cuerpo de Vigilancia de la CTE.", funcionesAsociadas := ["esFaltaMuyGraveCTEArt292"] }
  , { unidadId := "art-293", categoria := .regla_determinista, resumen := "Faltas específicas del CSVP y agravación por reincidencia en 365 días.", funcionesAsociadas := ["ventanaReincidenciaCSVPArt293", "calificarFaltaConReincidenciaCSVPArt293"] }
  , { unidadId := "art-294", categoria := .regla_determinista, resumen := "Faltas graves específicas de los Cuerpos de Agentes Civiles de Tránsito.", funcionesAsociadas := ["esFaltaGraveACTArt294"] }
  , { unidadId := "art-295", categoria := .regla_determinista, resumen := "Faltas muy graves específicas de los Cuerpos de Agentes Civiles de Tránsito.", funcionesAsociadas := ["esFaltaMuyGraveACTArt295"] }
  , { unidadId := "art-296", categoria := .regla_determinista, resumen := "Competencia sancionadora en faltas leves y traslado a Comisión por reiteración.", funcionesAsociadas := ["organoCompetenteLevesCompArt296"] }
  , { unidadId := "art-297", categoria := .regla_determinista, resumen := "Conformación de la Comisión de Administración Disciplinaria con 3 miembros.", funcionesAsociadas := ["miembrosComisionDisciplinariaCompArt297", "comisionDisciplinariaCompValidaArt297"] }
  , { unidadId := "art-298", categoria := .regla_determinista, resumen := "Procedimiento faltas leves: 2 días de descargos y 3 días para resolución motivada.", funcionesAsociadas := ["terminoDescargosLeveCompDiasArt298", "terminoResolucionLeveCompDiasArt298", "evaluarProcedimientoLeveCompArt298"] }
  , { unidadId := "art-299", categoria := .regla_determinista, resumen := "Reincidencia leve en 365 días: audiencia en 3d, apelación 3d y resolución en 8d.", funcionesAsociadas := ["ventanaReincidenciaCompDiasArt299", "terminoAudienciaReincidenciaCompDiasArt299", "terminoApelacionReincidenciaCompDiasArt299", "terminoResolucionApelacionCompDiasArt299", "evaluarReincidenciaCompArt299"] }
  , { unidadId := "art-300", categoria := .regla_determinista, resumen := "Doble instancia administrativa en sumarios por faltas graves y muy graves.", funcionesAsociadas := ["instanciasSumarioCompArt300"] }
  , { unidadId := "art-301", categoria := .regla_determinista, resumen := "Sumario administrativo: 3d auto inicial, 3d notificación y 10d contestación.", funcionesAsociadas := ["terminoAutoInicialCompDiasArt301", "terminoNotificacionAutoCompDiasArt301", "terminoContestacionCompDiasArt301", "evaluarInicioSumarioCompArt301"] }
  , { unidadId := "art-302", categoria := .regla_determinista, resumen := "Audiencia de sumario: fijación máxima en 7 días y 2 inasistencias del sumariado.", funcionesAsociadas := ["terminoFijacionAudienciaCompDiasArt302", "maxInasistenciasAudienciaCompArt302", "evaluarAudienciaCompArt302"] }
  , { unidadId := "art-303", categoria := .regla_determinista, resumen := "Reducción a escrito y notificación de resolución motivada en 3 días.", funcionesAsociadas := ["terminoNotifResolucionCompDiasArt303", "notificacionResolucionCompValidaArt303"] }
  , { unidadId := "art-304", categoria := .regla_determinista, resumen := "Notificación escrita por correo institucional, personal y al denunciante.", funcionesAsociadas := ["notificacionEscritaCompCompletaArt304"] }
  , { unidadId := "art-305", categoria := .regla_determinista, resumen := "Apelación suspensiva en término máximo de 3 días y resolución en 8 días.", funcionesAsociadas := ["terminoApelacionCompDiasArt305", "terminoResolucionApelacionCompDiasArt305", "evaluarApelacionCompArt305"] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Homologación de uniformes con colores distintos a Policía Nacional y FFAA.", funcionesAsociadas := ["uniformeDistintoPNFFAA_DG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_derrotable, resumen := "Uso exclusivo de armas menos letales salvo PN, CSVP o autorización de control.", funcionesAsociadas := ["usoArmasPermitidoDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Reconocimiento de tiempo de servicio previo al incorporarse al SNMLCF o SPP.", funcionesAsociadas := ["reconocimientoTiempoServicioDG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .no_operativa, resumen := "Adecuación progresiva de espacios de lactancia, cuidados infantiles y salud.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-quinta", categoria := .no_operativa, resumen := "Desarrollo institucional del Sistema de Información Integral de Seguridad.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_derrotable, resumen := "Trato preferente y homologación de retornados ecuatorianos salvo Policía Nacional.", funcionesAsociadas := ["aplicaTratoPreferenteRetornadosDG6"] }
  , { unidadId := "disposicion-general-sexta-innum-1", categoria := .regla_determinista, resumen := "Trazabilidad, autorización e inutilización/destrucción de uniformes e insignias en desuso.", funcionesAsociadas := ["gestionUniformesYDestruccionValidaDG6_1"] }
  , { unidadId := "disposicion-general-sexta-innum-3", categoria := .regla_determinista, resumen := "Cinco niveles de uso progresivo de la fuerza y asistencia tras fuerza letal.", funcionesAsociadas := ["NivelUsoFuerzaDG6_3", "evaluarUsoFuerzaYAsistenciaDG6_3"] }
  , { unidadId := "disposicion-general-septima", categoria := .no_operativa, resumen := "Remisión de seguridad social policial a la ley y reglamentos del ISSPOL.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-octava", categoria := .definicion, resumen := "Definición de la Orden General como órgano oficial de publicación de la PN.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-novena", categoria := .regla_determinista, resumen := "Ocupación de cargos especializados no policiales por personal civil bajo LOSEP.", funcionesAsociadas := ["contratacionPersonalCivilPolicialDG9"] }
  , { unidadId := "disposicion-general-decima", categoria := .regla_determinista, resumen := "Continuidad de carrera y ascensos policiales durante traslado a SNI o SNMLCF.", funcionesAsociadas := ["continuidadCarreraEnTrasladoDG10"] }
  , { unidadId := "disposicion-general-decima-primera", categoria := .regla_determinista, resumen := "Variantes de carrera GAD mediante estudios técnicos manteniendo parámetros del Código.", funcionesAsociadas := ["varianteCarreraGADValidaDG11"] }
  , { unidadId := "disposicion-general-decima-segunda", categoria := .no_operativa, resumen := "Facultad de crear cuerpos colegiados sin personería jurídica en entidades GAD.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-tercera", categoria := .regla_determinista, resumen := "Subrogación de vacante de máxima autoridad por mayor antigüedad hasta 30 días.", funcionesAsociadas := ["maxDiasSubrogacionMaximaAutoridadDG13", "subrogacionMaximaAutoridadEnPlazoDG13"] }
  , { unidadId := "disposicion-general-decima-cuarta", categoria := .no_operativa, resumen := "Remisión del régimen de Bomberos Aeronáuticos civiles al Libro IV.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-quinta", categoria := .no_operativa, resumen := "Facultad de promover brigadas de rescate acuático, subacuático y montaña/selva.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Plazo de 180 días para reglamentos y aplicación más favorable entretanto.", funcionesAsociadas := ["plazoReglamentosDiasDT1", "reglamentosEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Plazo máximo de 360 días para estudios técnicos y actuariales MRL/IESS.", funcionesAsociadas := ["plazoEstudiosActuarialesDiasDT2", "estudiosActuarialesEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Plazo de 180 días para acreditación de centros de formación en educación superior.", funcionesAsociadas := ["plazoAcreditacionEducSuperiorDiasDT3", "acreditacionEducSuperiorEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .regla_determinista, resumen := "Plazo de 1 año para homologación de perfiles y escalas salariales.", funcionesAsociadas := ["plazoHomologacionAniosDT4", "homologacionSalariosEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .no_operativa, resumen := "Mandato general de directrices del MRL para servidores sin perfil del puesto.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_determinista, resumen := "Respeto de contratos vigentes de servicios policiales hasta el plazo convenido.", funcionesAsociadas := ["contratoServiciosPolicialesVigenteDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Plazo de 365 días para reintegro policial desde entidades ajenas a la misión.", funcionesAsociadas := ["plazoReintegroPolicialDiasDT8", "reintegroPolicialEnPlazoDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Ultraactividad de ley anterior en sumarios disciplinarios y ascensos en trámite.", funcionesAsociadas := ["leyAplicableProcesoEnTramiteDT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Plazo de 1 año para unificación de periodos de ascensos y reorganización de promociones.", funcionesAsociadas := ["plazoUnificacionAscensosAniosDT10", "unificacionAscensosEnPlazoDT10"] }
  , { unidadId := "disposicion-transitoria-decima-primera", categoria := .regla_determinista, resumen := "Ultraactividad de tiempos de permanencia de la Ley de 1998 hasta el ascenso.", funcionesAsociadas := ["tiemposPermanenciaAplicablesDT11"] }
  , { unidadId := "disposicion-transitoria-decima-segunda", categoria := .regla_determinista, resumen := "Plazo de 1 año para transición de carrera del Personal de Servicios policial.", funcionesAsociadas := ["plazoTransicionServiciosAniosDT12", "transicionServiciosEnPlazoDT12"] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .regla_determinista, resumen := "Plazo de 90 días del CES para ingreso civil y policial al ITSPN.", funcionesAsociadas := ["plazoIngresoITSPNDiasDT13", "normativaIngresoITSPNEnPlazoDT13"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .regla_determinista, resumen := "Plazo de 180 días del CES para estudios de carreras de seguridad ciudadana.", funcionesAsociadas := ["plazoEstudiosCESDiasDT14", "estudiosCESEnPlazoDT14"] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .regla_determinista, resumen := "Plazo de 180 días para adscripción del ITSPN a SENESCYT.", funcionesAsociadas := ["plazoAdscripcionITSPNDiasDT15", "adscripcionITSPNEnPlazoDT15"] }
  , { unidadId := "disposicion-transitoria-decima-sexta", categoria := .regla_determinista, resumen := "Plazo de 30 días desde adscripción para concurso público de rector del ITSPN.", funcionesAsociadas := ["plazoConcursoRectorITSPNDiasDT16", "concursoRectorITSPNEnPlazoDT16"] }
  , { unidadId := "disposicion-transitoria-decima-septima", categoria := .regla_determinista, resumen := "Plazo de 90 días para gestiones presupuestarias del SNMLCF.", funcionesAsociadas := ["plazoPresupuestoSNMLCFDiasDT17", "presupuestoSNMLCFEnPlazoDT17"] }
  , { unidadId := "disposicion-transitoria-decima-octava", categoria := .regla_determinista, resumen := "Plazo de 120 días para transferencia de bienes y partidas al Servicio Forense.", funcionesAsociadas := ["plazoTransferenciaForenseDiasDT18", "transferenciaForenseEnPlazoDT18"] }
  , { unidadId := "disposicion-transitoria-vigesima", categoria := .regla_determinista, resumen := "Ratificación de máxima autoridad directiva hasta por 1 período adicional.", funcionesAsociadas := ["maxPeriodosAdicionalesDT20", "ratificacionPeriodoAdicionalValidaDT20"] }
  , { unidadId := "disposicion-transitoria-vigesima-primera", categoria := .regla_derrotable, resumen := "Cesantía CTE en FCPC y responsabilidad subsidiaria estatal solo ante insuficiencia.", funcionesAsociadas := ["responsabilidadSubsidiariaFCPC_DT21"] }
  , { unidadId := "disposicion-transitoria-vigesimo-segunda", categoria := .regla_determinista, resumen := "Cesantía CTE: 20 o más años prestación actuarial; menos de 20 años aportes.", funcionesAsociadas := ["umbralServicioCesantiaCTEAniosDT22", "prestacionCesantiaCTEDT22"] }
  , { unidadId := "disposicion-transitoria-vigesima-tercera", categoria := .regla_determinista, resumen := "Transferencia solidaria CTE con indexación anual por inflación.", funcionesAsociadas := ["calculoTransferenciaSolidariaIndexadaDT23"] }
  , { unidadId := "disposicion-transitoria-vigesima-cuarta", categoria := .regla_determinista, resumen := "Liquidación del extinto Fondo de Empleados Civiles CTG con tope de USD 53100.", funcionesAsociadas := ["topeLiquidacionFondoCTG_DolaresDT24", "liquidacionFondoCivilesCTG_DT24"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coesc_b3_tope_liquidacion_ctg_53100_dt24 :
    ∀ (m : DolaresUSD), (liquidacionFondoCivilesCTG_DT24 m).valor ≤ 53100 := by
  intro m
  unfold liquidacionFondoCivilesCTG_DT24 topeLiquidacionFondoCTG_DolaresDT24
  exact Nat.min_le_right m.valor 53100

theorem thm_coesc_b3_reincidencia_csvp_agrava_en_365_art293 :
    ∀ (d : Dias),
      d.valor ≤ 365 →
      calificarFaltaConReincidenciaCSVPArt293 .leve true d = .grave ∧
      calificarFaltaConReincidenciaCSVPArt293 .grave true d = .muyGrave := by
  intro d hd
  unfold calificarFaltaConReincidenciaCSVPArt293 ventanaReincidenciaCSVPArt293
  have hnot : ¬ (d.valor > 365) := by omega
  simp [hnot]

theorem thm_coesc_b3_reincidencia_csvp_no_agrava_tras_365_art293 :
    ∀ (n : NivelFaltaComplementariaArt287) (d : Dias),
      d.valor > 365 →
      calificarFaltaConReincidenciaCSVPArt293 n true d = n := by
  intro n d hd
  unfold calificarFaltaConReincidenciaCSVPArt293 ventanaReincidenciaCSVPArt293
  simp [hd]

theorem thm_coesc_b3_armas_letales_restringidas_dg2 :
    ∀ (autorizado : Bool),
      usoArmasPermitidoDG2 false false true autorizado = autorizado := by
  intro autorizado
  rfl

theorem thm_coesc_b3_trato_retornados_excluido_policia_dg6 :
    ∀ (retornado titulo : Bool),
      aplicaTratoPreferenteRetornadosDG6 true retornado titulo = false := by
  intro retornado titulo
  rfl

theorem thm_coesc_b3_quorum_mitad_mas_uno_estricto_art284 :
    ∀ (asist votos : Nat),
      resolucionComiteAprobadaArt284 asist votos = true →
      votos * 2 > asist := by
  intro asist votos h
  unfold resolucionComiteAprobadaArt284 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  omega

theorem thm_coesc_b3_transferencia_indexada_monotona_dt23 :
    ∀ (m : CentavosUSD) (inf1 inf2 : PuntosBase),
      inf1.valor ≤ inf2.valor →
      (calculoTransferenciaSolidariaIndexadaDT23 m inf1).valor ≤
      (calculoTransferenciaSolidariaIndexadaDT23 m inf2).valor := by
  intro m inf1 inf2 h
  unfold calculoTransferenciaSolidariaIndexadaDT23 aplicarPuntosBase
  have h1 : m.valor * inf1.valor ≤ m.valor * inf2.valor := Nat.mul_le_mul_left m.valor h
  have h2 : (m.valor * inf1.valor) / 10000 ≤ (m.valor * inf2.valor) / 10000 :=
    Nat.div_le_div_right h1
  exact Nat.add_le_add_left h2 m.valor

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    competenciaVigilanciaCTEArt262 true true = true ∧
    competenciaVigilanciaCTEArt262 false true = false ∧
    rectoriaOrganismoTecnicoCSVPArt264C true = true ∧
    rectoriaOrganismoTecnicoCSVPArt264C false = false ∧
    apoyoFuerzaPublicaMotinArt265 true true = true ∧
    apoyoFuerzaPublicaMotinArt265 true false = false ∧
    designacionJefePenitenciarioArt266C true true true = true ∧
    designacionJefePenitenciarioArt266C false true true = false ∧
    atribucionJefeCSVPValidaArt266D true true = true ∧
    atribucionJefeCSVPValidaArt266D true false = false ∧
    asignacionCentroCSVPValidaArt266E true true = true ∧
    asignacionCentroCSVPValidaArt266E true false = false ∧
    elegibleGrupoEspecialPenitenciarioArt266F ⟨3⟩ = false ∧
    elegibleGrupoEspecialPenitenciarioArt266F ⟨4⟩ = true ∧
    elegibleGrupoEspecialPenitenciarioArt266F ⟨5⟩ = true ∧
    reincorporacionISSPOLPermitidaArt266F1 true true ⟨2⟩ = true ∧
    reincorporacionISSPOLPermitidaArt266F1 true true ⟨3⟩ = true ∧
    reincorporacionISSPOLPermitidaArt266F1 true true ⟨4⟩ = false ∧
    reliquidacionMinimaValidaArt266F1 ⟨1000⟩ ⟨999⟩ = false ∧
    reliquidacionMinimaValidaArt266F1 ⟨1000⟩ ⟨1000⟩ = true ∧
    reliquidacionMinimaValidaArt266F1 ⟨1000⟩ ⟨1001⟩ = true ∧
    incurreInhabilidadPenitenciariaArt266G 0 0 false false false false = false ∧
    incurreInhabilidadPenitenciariaArt266G 1 0 false false false false = true ∧
    incurreInhabilidadPenitenciariaArt266G 3 0 false false false false = true ∧
    incurreInhabilidadPenitenciariaArt266G 4 0 false false false false = true ∧
    incurreInhabilidadPenitenciariaArt266G 5 0 false false false false = false ∧
    incurreInhabilidadPenitenciariaArt266G 0 1 false false false false = true ∧
    incurreInhabilidadPenitenciariaArt266G 0 2 false false false false = true ∧
    incurreInhabilidadPenitenciariaArt266G 0 3 false false false false = false ∧
    aspiranteCSVPElegibleArt266H true true true true = true ∧
    aspiranteCSVPElegibleArt266H true true false true = false := by
  decide

example :
    funcionAgenteControlMunicipalArt269 true true = true ∧
    funcionAgenteControlMunicipalArt269 false true = false ∧
    competenciaAgentesTransitoArt272 true true = true ∧
    competenciaAgentesTransitoArt272 true false = false ∧
    autonomiaYTransferenciaBomberosArt274 true true = true ∧
    autonomiaYTransferenciaBomberosArt274 true false = false ∧
    competenciaServicioBomberosArt275 true true = true ∧
    competenciaServicioBomberosArt275 false true = false ∧
    funcionCuerpoBomberosValidaArt276 true true = true ∧
    funcionCuerpoBomberosValidaArt276 true false = false ∧
    informeBomberosEnPlazoArt277 ⟨2⟩ = true ∧
    informeBomberosEnPlazoArt277 ⟨3⟩ = true ∧
    informeBomberosEnPlazoArt277 ⟨4⟩ = false ∧
    regimenBomberoVoluntarioArt278 true false true = true ∧
    regimenBomberoVoluntarioArt278 true false false = false ∧
    integracionComiteBomberosValidaArt281 3 true = false ∧
    integracionComiteBomberosValidaArt281 4 true = true ∧
    integracionComiteBomberosValidaArt281 5 true = false ∧
    competenciaComiteBomberosArt282 false = true ∧
    competenciaComiteBomberosArt282 true = false ∧
    sesionesAnualesComiteValidasArt283 0 true = false ∧
    sesionesAnualesComiteValidasArt283 1 true = true ∧
    sesionesAnualesComiteValidasArt283 2 true = true ∧
    resolucionComiteAprobadaArt284 4 2 = false ∧
    resolucionComiteAprobadaArt284 4 3 = true ∧
    resolucionComiteAprobadaArt284 4 4 = true ∧
    resolucionComiteAprobadaArt284 4 5 = false ∧
    esFaltaLeveCompArt288 ⟨23⟩ false false = true ∧
    esFaltaLeveCompArt288 ⟨24⟩ false false = true ∧
    esFaltaLeveCompArt288 ⟨25⟩ false false = false ∧
    esFaltaGraveCompArt289 ⟨1⟩ false = false ∧
    esFaltaGraveCompArt289 ⟨2⟩ false = true ∧
    esFaltaGraveCompArt289 ⟨3⟩ false = false ∧
    esFaltaMuyGraveCompArt290 ⟨2⟩ false = false ∧
    esFaltaMuyGraveCompArt290 ⟨3⟩ false = true ∧
    esFaltaMuyGraveCompArt290 ⟨4⟩ false = true := by
  decide

example :
    esFaltaGraveCTEArt291 true false false = true ∧
    esFaltaGraveCTEArt291 false false false = false ∧
    esFaltaMuyGraveCTEArt292 true false = true ∧
    esFaltaMuyGraveCTEArt292 false false = false ∧
    calificarFaltaConReincidenciaCSVPArt293 .leve true ⟨364⟩ = .grave ∧
    calificarFaltaConReincidenciaCSVPArt293 .leve true ⟨365⟩ = .grave ∧
    calificarFaltaConReincidenciaCSVPArt293 .leve true ⟨366⟩ = .leve ∧
    esFaltaGraveACTArt294 true false false = true ∧
    esFaltaGraveACTArt294 false false false = false ∧
    esFaltaMuyGraveACTArt295 false true = true ∧
    esFaltaMuyGraveACTArt295 false false = false ∧
    organoCompetenteLevesCompArt296 false = .maximaAutoridadNivelDirectivoODelegado ∧
    organoCompetenteLevesCompArt296 true = .comisionAdministracionDisciplinaria ∧
    comisionDisciplinariaCompValidaArt297 2 true true = false ∧
    comisionDisciplinariaCompValidaArt297 3 true true = true ∧
    comisionDisciplinariaCompValidaArt297 4 true true = false ∧
    evaluarProcedimientoLeveCompArt298 ⟨1⟩ ⟨2⟩ true = true ∧
    evaluarProcedimientoLeveCompArt298 ⟨2⟩ ⟨3⟩ true = true ∧
    evaluarProcedimientoLeveCompArt298 ⟨3⟩ ⟨3⟩ true = false ∧
    evaluarProcedimientoLeveCompArt298 ⟨2⟩ ⟨4⟩ true = false ∧
    evaluarReincidenciaCompArt299 ⟨364⟩ ⟨2⟩ ⟨2⟩ ⟨7⟩ = true ∧
    evaluarReincidenciaCompArt299 ⟨365⟩ ⟨3⟩ ⟨3⟩ ⟨8⟩ = true ∧
    evaluarReincidenciaCompArt299 ⟨366⟩ ⟨3⟩ ⟨3⟩ ⟨8⟩ = false ∧
    evaluarReincidenciaCompArt299 ⟨365⟩ ⟨4⟩ ⟨3⟩ ⟨8⟩ = false ∧
    evaluarReincidenciaCompArt299 ⟨365⟩ ⟨3⟩ ⟨4⟩ ⟨8⟩ = false ∧
    evaluarReincidenciaCompArt299 ⟨365⟩ ⟨3⟩ ⟨3⟩ ⟨9⟩ = false ∧
    instanciasSumarioCompArt300 true true = true ∧
    instanciasSumarioCompArt300 true false = false ∧
    evaluarInicioSumarioCompArt301 ⟨2⟩ ⟨2⟩ ⟨9⟩ = true ∧
    evaluarInicioSumarioCompArt301 ⟨3⟩ ⟨3⟩ ⟨10⟩ = true ∧
    evaluarInicioSumarioCompArt301 ⟨4⟩ ⟨3⟩ ⟨10⟩ = false ∧
    evaluarInicioSumarioCompArt301 ⟨3⟩ ⟨4⟩ ⟨10⟩ = false ∧
    evaluarInicioSumarioCompArt301 ⟨3⟩ ⟨3⟩ ⟨11⟩ = false := by
  decide

example :
    evaluarAudienciaCompArt302 ⟨6⟩ 1 = (true, false) ∧
    evaluarAudienciaCompArt302 ⟨7⟩ 2 = (true, true) ∧
    evaluarAudienciaCompArt302 ⟨8⟩ 2 = (false, true) ∧
    notificacionResolucionCompValidaArt303 ⟨2⟩ true = true ∧
    notificacionResolucionCompValidaArt303 ⟨3⟩ true = true ∧
    notificacionResolucionCompValidaArt303 ⟨4⟩ true = false ∧
    notificacionEscritaCompCompletaArt304 true true true true = true ∧
    notificacionEscritaCompCompletaArt304 true true true false = false ∧
    evaluarApelacionCompArt305 ⟨2⟩ ⟨7⟩ = true ∧
    evaluarApelacionCompArt305 ⟨3⟩ ⟨8⟩ = true ∧
    evaluarApelacionCompArt305 ⟨4⟩ ⟨8⟩ = false ∧
    evaluarApelacionCompArt305 ⟨3⟩ ⟨9⟩ = false ∧
    uniformeDistintoPNFFAA_DG1 true = true ∧
    uniformeDistintoPNFFAA_DG1 false = false ∧
    usoArmasPermitidoDG2 false true true false = true ∧
    usoArmasPermitidoDG2 false false true false = false ∧
    reconocimientoTiempoServicioDG3 true ⟨10⟩ = ⟨10⟩ ∧
    reconocimientoTiempoServicioDG3 false ⟨10⟩ = ⟨0⟩ ∧
    aplicaTratoPreferenteRetornadosDG6 false true true = true ∧
    gestionUniformesYDestruccionValidaDG6_1 true true true true = true ∧
    gestionUniformesYDestruccionValidaDG6_1 true true true false = false ∧
    evaluarUsoFuerzaYAsistenciaDG6_3 .fuerzaPotencialLetal true true true = true ∧
    evaluarUsoFuerzaYAsistenciaDG6_3 .fuerzaPotencialLetal false false false = false ∧
    evaluarUsoFuerzaYAsistenciaDG6_3 .fuerzaPotencialLetal true true false = false ∧
    contratacionPersonalCivilPolicialDG9 true true = true ∧
    continuidadCarreraEnTrasladoDG10 true = true ∧
    varianteCarreraGADValidaDG11 true true = true ∧
    subrogacionMaximaAutoridadEnPlazoDG13 true ⟨29⟩ = true ∧
    subrogacionMaximaAutoridadEnPlazoDG13 true ⟨30⟩ = true ∧
    subrogacionMaximaAutoridadEnPlazoDG13 true ⟨31⟩ = false := by
  decide

example :
    reglamentosEnPlazoDT1 ⟨179⟩ = true ∧
    reglamentosEnPlazoDT1 ⟨180⟩ = true ∧
    reglamentosEnPlazoDT1 ⟨181⟩ = false ∧
    estudiosActuarialesEnPlazoDT2 ⟨359⟩ = true ∧
    estudiosActuarialesEnPlazoDT2 ⟨360⟩ = true ∧
    estudiosActuarialesEnPlazoDT2 ⟨361⟩ = false ∧
    acreditacionEducSuperiorEnPlazoDT3 ⟨179⟩ = true ∧
    acreditacionEducSuperiorEnPlazoDT3 ⟨180⟩ = true ∧
    acreditacionEducSuperiorEnPlazoDT3 ⟨181⟩ = false ∧
    homologacionSalariosEnPlazoDT4 ⟨1⟩ true true = true ∧
    homologacionSalariosEnPlazoDT4 ⟨2⟩ true true = false ∧
    contratoServiciosPolicialesVigenteDT7 true true = true ∧
    reintegroPolicialEnPlazoDT8 ⟨364⟩ = true ∧
    reintegroPolicialEnPlazoDT8 ⟨365⟩ = true ∧
    reintegroPolicialEnPlazoDT8 ⟨366⟩ = false ∧
    leyAplicableProcesoEnTramiteDT9 true = .normativaAnteriorAlInicio ∧
    unificacionAscensosEnPlazoDT10 ⟨1⟩ = true ∧
    unificacionAscensosEnPlazoDT10 ⟨2⟩ = false ∧
    tiemposPermanenciaAplicablesDT11 false = .normativaAnteriorAlInicio ∧
    transicionServiciosEnPlazoDT12 ⟨1⟩ = true ∧
    transicionServiciosEnPlazoDT12 ⟨2⟩ = false ∧
    normativaIngresoITSPNEnPlazoDT13 ⟨89⟩ = true ∧
    normativaIngresoITSPNEnPlazoDT13 ⟨90⟩ = true ∧
    normativaIngresoITSPNEnPlazoDT13 ⟨91⟩ = false ∧
    estudiosCESEnPlazoDT14 ⟨179⟩ = true ∧
    estudiosCESEnPlazoDT14 ⟨180⟩ = true ∧
    estudiosCESEnPlazoDT14 ⟨181⟩ = false ∧
    adscripcionITSPNEnPlazoDT15 ⟨179⟩ = true ∧
    adscripcionITSPNEnPlazoDT15 ⟨180⟩ = true ∧
    adscripcionITSPNEnPlazoDT15 ⟨181⟩ = false ∧
    concursoRectorITSPNEnPlazoDT16 ⟨29⟩ = true ∧
    concursoRectorITSPNEnPlazoDT16 ⟨30⟩ = true ∧
    concursoRectorITSPNEnPlazoDT16 ⟨31⟩ = false ∧
    presupuestoSNMLCFEnPlazoDT17 ⟨89⟩ = true ∧
    presupuestoSNMLCFEnPlazoDT17 ⟨90⟩ = true ∧
    presupuestoSNMLCFEnPlazoDT17 ⟨91⟩ = false ∧
    transferenciaForenseEnPlazoDT18 ⟨119⟩ = true ∧
    transferenciaForenseEnPlazoDT18 ⟨120⟩ = true ∧
    transferenciaForenseEnPlazoDT18 ⟨121⟩ = false ∧
    ratificacionPeriodoAdicionalValidaDT20 1 = true ∧
    ratificacionPeriodoAdicionalValidaDT20 2 = false ∧
    responsabilidadSubsidiariaFCPC_DT21 ⟨1000⟩ ⟨999⟩ = true ∧
    responsabilidadSubsidiariaFCPC_DT21 ⟨1000⟩ ⟨1000⟩ = false ∧
    prestacionCesantiaCTEDT22 ⟨19⟩ = .entregaAportesPersonales ∧
    prestacionCesantiaCTEDT22 ⟨20⟩ = .prestacionComplementariaActuarial ∧
    prestacionCesantiaCTEDT22 ⟨21⟩ = .prestacionComplementariaActuarial ∧
    calculoTransferenciaSolidariaIndexadaDT23 ⟨10000⟩ ⟨400⟩ = ⟨10400⟩ ∧
    liquidacionFondoCivilesCTG_DT24 ⟨53099⟩ = ⟨53099⟩ ∧
    liquidacionFondoCivilesCTG_DT24 ⟨53100⟩ = ⟨53100⟩ ∧
    liquidacionFondoCivilesCTG_DT24 ⟨53101⟩ = ⟨53100⟩ := by
  decide

end LeyesEc.Fase7B.NivelA.COESCOP.Bloque03
