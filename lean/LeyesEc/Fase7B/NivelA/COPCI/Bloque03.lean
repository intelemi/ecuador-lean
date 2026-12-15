import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COPCI.Bloque03

Formalización granular integral de las 95 unidades del Bloque03 del
**Código Orgánico de la Producción, Comercio e Inversiones (COPCI)**
(`codigo-organico-de-la-produccion-comercio-e-inversiones`):
- Delitos, contravenciones aduaneras (150 SBU / 10 SBU), faltas reglamentarias (50 % / 10 % SBU)
  y sanciones administrativas a operadores de comercio exterior (60 días, 3 ocasiones, 10 %, 6 meses)
  (Arts. 188–200)
- Subasta pública, adjudicación gratuita, destrucción (30 días) y liquidación tras 1 año / 15 días
  (Arts. 202–204.1)
- Potestad aduanera, SENAE, atribuciones de Director General y distritales (5 días PI),
  información (15 días) y auxiliares (agentes 5 años / 60 días / 12 meses, OEA, Comité)
  (Arts. 205–231-innum-1)
- Sostenibilidad ambiental (Arts. 232–236) y Buenas Prácticas Regulatorias (Arts. 237–251)
- Disposiciones Generales (1–9) y Disposiciones Transitorias (1–3, 6–25).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COPCI.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-la-produccion-comercio-e-inversiones"
def codigoPadre : String := "COPCI"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-188", "art-189", "art-190", "art-192", "art-193", "art-194", "art-195", "art-196"
  , "art-197", "art-198", "art-199", "art-200", "art-202", "art-203", "art-204", "art-204-1"
  , "art-205", "art-206", "art-207", "art-208", "art-209", "art-210", "art-211", "art-212"
  , "art-213", "art-214", "art-215", "art-216", "art-217", "art-218", "art-219", "art-220"
  , "art-222", "art-223", "art-224", "art-225", "art-226", "art-227", "art-228", "art-229"
  , "art-230", "art-231", "art-231-innum-1", "art-232", "art-233", "art-234", "art-235"
  , "art-236", "art-237", "art-238", "art-239", "art-240", "art-241", "art-242", "art-243"
  , "art-244", "art-245", "art-246", "art-247", "art-248", "art-249", "art-250", "art-251"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-transitoria-decima"
  , "disposicion-transitoria-undecima", "disposicion-transitoria-decima-segunda"
  , "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta"
  , "disposicion-transitoria-decima-quinta", "disposicion-transitoria-decima-sexta"
  , "disposicion-transitoria-decima-septima", "disposicion-transitoria-decima-octava"
  , "disposicion-transitoria-decima-novena", "disposicion-transitoria-vigesima"
  , "disposicion-transitoria-vigesima-primera", "disposicion-transitoria-vigesima-segunda"
  , "disposicion-transitoria-vigesima-tercera", "disposicion-transitoria-vigesima-cuarta"
  , "disposicion-transitoria-vigesima-quinta"
  ]

-- ============================================================================
-- 1. Tipos de dominio jurídico del bloque
-- ============================================================================

inductive LiteralContravencionArt190 where
  | ingresoZonaPrimariaSinReglamento
  | transmisionTardiaManifiesto
  | entregaTardiaMercanciasDescarga
  | entregaInfoConfidencialServidor
  | noEntregaListadoPasajeros
  | noEntregaMercanciaManifiesto
  | obstaculizarControlAduanero
  | incumplirPlazoTransbordoOReembarque
  | noPresentarDocumentosAcompanamiento
  | incumplirPlazosRegimenesEspeciales
  | literalKSinTextoVigente
  | ingresoDepositoTemporalSinDocumentos
  | noEntregaInventarioBodegas
  | receptacionDefraudacionMalUsoHasta150SBU
  | contrabandoMenor10SBU
  | comercializarPVPMenorImpuestosYAranceles
  deriving DecidableEq, Repr, BEq

inductive LiteralFaltaReglamentariaArt193 where
  | errorTransmisionManifiestoNoCorregible
  | transmisionTardiaAgenteOConsolidador
  | errorTransmisionDeclaracionNoCorregible
  | incumplimientoReglamentoPublicadoRO
  | incumplimientoEstipulacionContractual
  deriving DecidableEq, Repr, BEq

inductive TipoOperadorOCEArt198 where
  | depositoTemporal
  | depositoAduaneroOPerfeccionamientoActivo
  | almacenLibre
  | courier
  deriving DecidableEq, Repr, BEq

inductive CausalCancelacionOCEArt199 where
  | incumpleRequisitosOperar
  | destinoAreaDistintoAlAutorizado
  | delitoAduaneroLavadoOTraficoEjecutoriado
  | inactividadSeisMesesConsecutivos
  | suspensionMasDosVecesEjercicio
  | incumpleSancionSuspension
  deriving DecidableEq, Repr, BEq

inductive RolPostorSubastaArt202 where
  | terceroHabilitado
  | autorOCompliceInfraccion
  | servidorAduaneroOCVA
  | servidorJudicialPenalOFiscalOMiembroFuerzaPublica
  deriving DecidableEq, Repr, BEq

inductive CategoriaBienAdjudicacionArt203 where
  | emergenciaONecesidadNacional
  | alimentosVestirCalzado
  | medicamentosEquipoMedico
  | agropecuarioYVeterinario
  | maquinariaEquipoEducativo
  | transporteTerrestreYPartes
  | dieselGasolinasGas
  | perjudicialParaSalud
  | otroBienComun
  deriving DecidableEq, Repr, BEq

inductive CausalDestruccionArt204 where
  | caducada
  | noAptaConsumoOSinRegistroSanitario
  | nocivaSaludOMedioAmbiente
  | atentaMoralOrdenOSoberania
  | bebidaAlcoholicaOCigarrillo
  | normaExpresa
  | armaOMunicionOUniforme
  deriving DecidableEq, Repr, BEq

inductive AccionLiquidacionBienesArt204_1 where
  | esperarCustodia
  | devolverALegitimoTitular
  | subastarEnDepositoHastaFinJuicio
  | adjudicarOSubastarCuentaUnica
  | destruirSinValorComercial
  | donarRopaProhibidaPoliticaSocial
  deriving DecidableEq, Repr, BEq

inductive AtribucionDirectorGeneralArt216 where
  | representacionLegal
  | administracionRecursos
  | quejasYRevisionDistritales
  | reclamosPropios
  | delimitarTraficoFronterizo
  | puntosControlEspecial
  | licenciasAgentesAduana
  | resolucionesAnticipadasYConsultas
  | revisionOficio
  | autorizarOperadoresEspeciales
  | autoridadNominadora
  | expedirReglamentosYTasasLiteralL
  | otrasDeLey
  deriving DecidableEq, Repr, BEq

inductive SancionAgenteAduanaArt229 where
  | sinSancion
  | suspensionHasta60Dias
  | cancelacionLicencia
  deriving DecidableEq, Repr, BEq

inductive BeneficioOEAArt231 where
  | reduccionExoneracionGarantias
  | declaracionUnicaMensual
  | recepcionDirectaSinDepositoTemporal
  deriving DecidableEq, Repr, BEq

inductive CalidadMiembroComiteArt231Innum1 where
  | presidenciaSecretariaProduccion
  | vicepresidenciaAduana
  | integrantePublicoTitular
  | actorConvocadoVozSinVoto
  deriving DecidableEq, Repr, BEq

inductive TipoFuenteFinanciamientoSENAEArt226 where
  | asignacionPresupuestoGeneralEstado
  | tasasServiciosAduanerosCuentaUnica
  | contratosLicenciasRegalias
  | fondosNoReembolsablesOrganismosInternacionales
  | otrosIngresosLegitimos
  deriving DecidableEq, Repr, BEq

inductive EstadoFideicomisoCORPEIArtDT7 where
  | pendienteConstitucion
  | constituidoEnPlazo
  | vencidoPlazoConstitucion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 188 COPCI: FF.AA. y Policía Nacional asignan permanentemente personal integrado en SENAE. -/
def asignacionIntegradaFuerzaPublicaArt188 (requeridoPorSENAE integradoEnSENAE : Bool) : Bool :=
  !requeridoPorSENAE || integradoEnSENAE

/-- Art. 189 COPCI: no injerencia judicial en competencias privativas de SENAE para desaduanización. -/
def injerenciaJudicialDesaduanizacionProhibidaArt189 (intervieneEnDesaduanizacion : Bool) : Bool :=
  !intervieneEnDesaduanizacion

/-- Art. 190 COPCI: contravenciones aduaneras a)–p) (k sin texto vigente), umbrales 150 SBU y 10 SBU. -/
def esContravencionAduaneraArt190
    (lit : LiteralContravencionArt190) (cuantiaMercancia : SBU)
    (autorizadoAduanaTieneGarantia crisisLiquidacionOCaducidad : Bool)
    (pvpCentavos impuestosYArancelesCentavos : CentavosUSD) : Bool :=
  match lit with
  | .literalKSinTextoVigente => false
  | .noEntregaMercanciaManifiesto => !autorizadoAduanaTieneGarantia
  | .noPresentarDocumentosAcompanamiento => !autorizadoAduanaTieneGarantia
  | .receptacionDefraudacionMalUsoHasta150SBU =>
      decide (cuantiaMercancia.cantidad ≥ 1 && cuantiaMercancia.cantidad ≤ 150)
  | .contrabandoMenor10SBU =>
      decide (cuantiaMercancia.cantidad ≥ 1 && cuantiaMercancia.cantidad < 10)
  | .comercializarPVPMenorImpuestosYAranceles =>
      !crisisLiquidacionOCaducidad && decide (pvpCentavos.valor < impuestosYArancelesCentavos.valor)
  | _ => true

/-- Art. 192 COPCI: clausura por no entregar información y acto urgente judicial (30 días / 48 horas). -/
def clausuraPorNoEntregaInfoArt192 (informacionEntregada : Bool) : Bool :=
  !informacionEntregada

def evaluarActoUrgenteEntregaInfoArt192
    (sancionadoClausura infoEntregada : Bool) (diasTranscurridos : Dias) (horasDespachoJuez : Horas) : Bool :=
  sancionadoClausura && !infoEntregada &&
  decide (diasTranscurridos.valor ≥ 30) && decide (horasDespachoJuez.valor ≤ 48)

/-- Art. 193 COPCI: faltas reglamentarias a)–e) y sus exclusiones específicas. -/
def constituyeFaltaReglamentariaArt193
    (lit : LiteralFaltaReglamentariaArt193)
    (susceptibleCorreccion envioTardioTransportistaEfectivo infraccionMayor sancionContractual : Bool) : Bool :=
  match lit with
  | .errorTransmisionManifiestoNoCorregible => !susceptibleCorreccion
  | .transmisionTardiaAgenteOConsolidador => !envioTardioTransportistaEfectivo
  | .errorTransmisionDeclaracionNoCorregible => !susceptibleCorreccion
  | .incumplimientoReglamentoPublicadoRO => !infraccionMayor
  | .incumplimientoEstipulacionContractual => !sancionContractual

/-- Art. 194 COPCI: 50 % SBU por regla general; 10 % SBU si es literal c) en exp./reexp. o imp. < 10 SBU. -/
def porcentajeMultaFaltaReglamentariaArt194
    (esLiteralC esExportacionOReexportacion : Bool) (valorAduana : SBU) : PuntosBase :=
  if esLiteralC && (esExportacionOReexportacion || decide (valorAduana.cantidad < 10)) then
    ⟨1000⟩
  else
    ⟨5000⟩

def multaFaltaReglamentariaCentavosArt194
    (sbuCentavos : CentavosUSD) (esLiteralC esExportacionOReexportacion : Bool)
    (valorAduana : SBU) : Nat :=
  aplicarPuntosBase sbuCentavos.valor
    (porcentajeMultaFaltaReglamentariaArt194 esLiteralC esExportacionOReexportacion valorAduana)

/-- Art. 195 COPCI: potestad sancionadora de SENAE en contravenciones y faltas reglamentarias, con notificación informática. -/
def competenciaSancionYNotificacionArt195 (procedimientoReglamentario notificadoSistema : Bool) : Bool :=
  procedimientoReglamentario && notificadoSistema

/-- Art. 196 COPCI: competencia de Directora/Director General para suspender o revocar a OCE, agentes y OEA. -/
def competenciaDirectorGeneralSancionOCEArt196 (esDirectorGeneral sancionSuspensionORevocatoria : Bool) : Bool :=
  esDirectorGeneral && sancionSuspensionORevocatoria

/-- Art. 197 COPCI: inicio de procedimiento administrativo conforme COA/ERJAFE/Reglamento. -/
def procedimientoAdminIniciadoArt197 (conocimientoInfraccion respetaDebidoProcesoCOA : Bool) : Bool :=
  conocimientoInfraccion && respetaDebidoProcesoCOA

/-- Art. 198 COPCI: suspensión hasta 60 días; Courier por 3 fraccionamientos o > 10 % faltas en el mes. -/
def causalCourierExcede10PorCientoArt198 (faltasMes declaracionesMes : Nat) : Bool :=
  declaracionesMes > 0 && decide (faltasMes * 10 > declaracionesMes)

def suspensionOperadorHasta60DiasArt198
    (op : TipoOperadorOCEArt198) (diasSuspension : Dias)
    (fraccionamientosCourier faltasMesCourier declaracionesMesCourier : Nat)
    (otraCausalAcreditada : Bool) : Bool :=
  decide (diasSuspension.valor ≥ 1 && diasSuspension.valor ≤ 60) &&
  match op with
  | .courier =>
      otraCausalAcreditada ||
      decide (fraccionamientosCourier ≥ 3) ||
      causalCourierExcede10PorCientoArt198 faltasMesCourier declaracionesMesCourier
  | _ => otraCausalAcreditada

/-- Art. 199 COPCI: cancelación de autorización/permiso por 6 meses de inactividad, > 2 suspensiones en ejercicio, etc. -/
def causalCancelacionOperadorArt199
    (causal : CausalCancelacionOCEArt199) (sentenciaEjecutoriada : Bool)
    (mesesInactivo : Meses) (suspensionesEnEjercicio : Nat) : Bool :=
  match causal with
  | .delitoAduaneroLavadoOTraficoEjecutoriado => sentenciaEjecutoriada
  | .inactividadSeisMesesConsecutivos => decide (mesesInactivo.valor ≥ 6)
  | .suspensionMasDosVecesEjercicio => decide (suspensionesEnEjercicio > 2)
  | _ => true

/-- Art. 200 COPCI: prescripción en 5 años de la facultad para imponer sanciones por contravenciones y faltas. -/
def prescribioFacultadSancionadoraArt200 (aniosDesdeInfraccionOUltimoActo : Anios) : Bool :=
  decide (aniosDesdeInfraccionOUltimoActo.valor ≥ 5)

/-- Art. 202 COPCI: última instancia para subasta pública e inhabilidades hasta 4° consanguinidad / 2° afinidad. -/
def habilitaSubastaPublicaArt202 (esUltimaInstancia masBeneficiosaEstado respetaPI informeTecnicoEconomico : Bool) : Bool :=
  esUltimaInstancia && masBeneficiosaEstado && respetaPI && informeTecnicoEconomico

def inhabilitadoParticiparSubastaArt202
    (rol : RolPostorSubastaArt202) (gradoConsanguinidad gradoAfinidad : Nat)
    (esConyugeOConviviente porInterpuestaPersona : Bool) : Bool :=
  match rol with
  | .terceroHabilitado => false
  | _ =>
      esConyugeOConviviente || porInterpuestaPersona ||
      decide (gradoConsanguinidad ≤ 4 && gradoConsanguinidad ≥ 1) ||
      decide (gradoAfinidad ≤ 2 && gradoAfinidad ≥ 1) ||
      (gradoConsanguinidad == 0 && gradoAfinidad == 0)

/-- Art. 203 COPCI: adjudicación gratuita prioritaria al sector público y por tipo de mercancía; destrucción si daña salud. -/
def destinoAdjudicacionGratuitaArt203
    (cat : CategoriaBienAdjudicacionArt203) (esProhibidaImportacion sirveActividadPublica : Bool) : String :=
  match cat with
  | .perjudicialParaSalud => "destruccion_obligatoria"
  | _ =>
      if esProhibidaImportacion && !sirveActividadPublica then "destruccion_por_prohibicion"
      else
        match cat with
        | .emergenciaONecesidadNacional => "estado_o_gad"
        | .alimentosVestirCalzado => "mies_o_asistenciales"
        | .medicamentosEquipoMedico => "ministerio_salud"
        | .agropecuarioYVeterinario => "ministerio_agricultura"
        | .maquinariaEquipoEducativo => "ministerio_educacion"
        | .transporteTerrestreYPartes => "mtop_o_prevencion_ffaa_pn"
        | .dieselGasolinasGas => "prevencion_aduanera_ffaa_pn"
        | .otroBienComun => "entidades_publicas_o_ong_habilitadas"
        | .perjudicialParaSalud => "destruccion_obligatoria"

/-- Art. 204 COPCI: destrucción de mercancías perjudiciales dentro de 30 días del decomiso; armas a autoridad militar. -/
def evaluarDestruccionMercanciaArt204
    (causal : CausalDestruccionArt204) (diasDesdeDecomiso : Dias) (tieneInformeTecnico : Bool) : Bool :=
  match causal with
  | .armaOMunicionOUniforme => false
  | _ => tieneInformeTecnico && decide (diasDesdeDecomiso.valor ≥ 1 && diasDesdeDecomiso.valor ≤ 30)

/-- Art. 204.1 COPCI: liquidación tras > 1 año (> 12 meses), 3 publicaciones, 15 días para acreditar derechos. -/
def evaluarLiquidacionBienesAlmacenadosArt204_1
    (mesesAlmacenado : Meses) (publicaciones : Nat) (diasDesdeUltimaPublicacion : Dias)
    (acreditaDerechosLegitimos existeProcesoPenal sinValorComercial esRopaProhibida : Bool) : AccionLiquidacionBienesArt204_1 :=
  if decide (mesesAlmacenado.valor ≤ 12) || decide (publicaciones < 3) || decide (diasDesdeUltimaPublicacion.valor ≤ 15) then
    .esperarCustodia
  else if acreditaDerechosLegitimos then
    .devolverALegitimoTitular
  else if esRopaProhibida then
    .donarRopaProhibidaPoliticaSocial
  else if sinValorComercial then
    .destruirSinValorComercial
  else if existeProcesoPenal then
    .subastarEnDepositoHastaFinJuicio
  else
    .adjudicarOSubastarCuentaUnica

/-- Art. 206 COPCI: competencia del SENAE para ejecutar política aduanera mediante Directora/Director General. -/
def competenciaPoliticaAduaneraArt206 (esSENAE medianteDirectorGeneral : Bool) : Bool :=
  esSENAE && medianteDirectorGeneral

/-- Art. 208 COPCI: presunción de origen extranjero de mercancías perecibles o animales si no se justifica origen. -/
def presuncionOrigenExtranjeroArt208 (esPerecibleOAnimal justificaOrigen : Bool) : Bool :=
  esPerecibleOAnimal && !justificaOrigen

/-- Art. 209 COPCI: sujeción a potestad aduanera exige formalidades y pago de tributos/gravámenes. -/
def cumpleSujecionPotestadAduaneraArt209 (cumpleFormalidades pagoTributosYGravamenes : Bool) : Bool :=
  cumpleFormalidades && pagoTributosYGravamenes

/-- Art. 210 COPCI: contratos de servicios aduaneros no pueden limitar responsabilidad civil ni penal. -/
def contratoServicioAduaneroValidoArt210 (contieneCausalesYSanciones limitaRespCivilOPenal : Bool) : Bool :=
  contieneCausalesYSanciones && !limitaRespCivilOPenal

/-- Art. 211 COPCI: ejercicio válido de atribuciones aduaneras en zona primaria/secundaria y coactiva/coordinación. -/
def atribucionAduanaValidaArt211 (enZonaAduaneraOCompetencia guardaReservaInfoRecibida : Bool) : Bool :=
  enZonaAduaneraOCompetencia && guardaReservaInfoRecibida

/-- Art. 214 COPCI: Directora/Director General participa en Consejos de Política cuando es convocado por Presidente. -/
def participaEnConsejoPoliticaArt214 (convocadoPorPresidente : Bool) : Bool :=
  convocadoPorPresidente

/-- Art. 215 COPCI: requisitos base de Directora/Director General (libre nombramiento, nacionalidad, tercer nivel, experiencia). -/
def cumpleRequisitosBaseDirectorArt215
    (ecuatorianoEnGoceDerechos tituloTercerNivel altaPreparacionYExperiencia : Bool) : Bool :=
  ecuatorianoEnGoceDerechos && tituloTercerNivel && altaPreparacionYExperiencia

/-- Art. 216 COPCI: delegabilidad de atribuciones del Director General excepto literal l) (errata "1)" en texto oficial). -/
def atribucionDirectorDelegableArt216 (atr : AtribucionDirectorGeneralArt216) : Bool :=
  match atr with
  | .expedirReglamentosYTasasLiteralL => false
  | _ => true

/-- Art. 217 COPCI: creación, supresión o modificación de direcciones distritales requiere resolución publicada en RO. -/
def direccionDistritalValidaArt217 (resolucionDirectorGeneral publicadaEnRegistroOficial : Bool) : Bool :=
  resolucionDirectorGeneral && publicadaEnRegistroOficial

/-- Art. 218 COPCI: suspensión distrital por indicios de violación PI hasta un máximo de 5 días, con aviso inmediato. -/
def suspensionPIPorDistritalValidaArt218
    (indiciosViolacionPI informoAutoridadYTitulares : Bool) (diasSuspension : Dias) : Bool :=
  indiciosViolacionPI && informoAutoridadYTitulares &&
  decide (diasSuspension.valor ≥ 1 && diasSuspension.valor ≤ 5)

/-- Art. 219 COPCI: notificaciones vía sistema informático SENAE surten plenos efectos jurídicos. -/
def notificacionInformaticaValidaArt219 (emitidaPorSistemaInformaticoSENAE : Bool) : Bool :=
  emitidaPorSistemaInformaticoSENAE

/-- Art. 220 COPCI: personal SENAE bajo LOSEP; funciones operativas temporales sin traslado y horas extra remuneradas. -/
def asignacionOperativaPersonalSENAEArt220
    (necesidadInstitucional fueraJornadaHabitual remuneradaSegunLey : Bool) : Bool :=
  necesidadInstitucional && (!fueraJornadaHabitual || remuneradaSegunLey)

/-- Art. 222 COPCI: competencia de la Unidad de Vigilancia Aduanera en prevención/investigación con apoyo a Fiscalía. -/
def competenciaUnidadVigilanciaArt222 (prevencionOInvestigacionDelitoAduanero bajoAutoridadDirectorGeneral : Bool) : Bool :=
  prevencionOInvestigacionDelitoAduanero && bajoAutoridadDirectorGeneral

/-- Art. 223 COPCI: estructura orgánica y atribuciones de unidades fijadas por Directora/Director General. -/
def competenciaEstructuraOrganicaArt223 (aprobadaPorDirectorGeneral : Bool) : Bool :=
  aprobadaPorDirectorGeneral

/-- Art. 224 COPCI: gratuidad de estadísticas web y término improrrogable máximo de 15 días para entregar info requerida. -/
def accesoEstadisticaPortalValidoArt224 (formatoPortalWeb cobraTasaPorFormatoDistinto : Bool) : Bool :=
  formatoPortalWeb || cobraTasaPorFormatoDistinto

def terminoEntregaInfoRequeridaValidoArt224 (diasConcedidos : Dias) : Bool :=
  decide (diasConcedidos.valor ≥ 1 && diasConcedidos.valor ≤ 15)

/-- Art. 225 COPCI: acceso libre e irrestricto de SENAE y SRI a bases de comercio exterior; obstáculo implica destitución. -/
def accesoInterinstitucionalDatosArt225 (solicitanteEsSENAEoSRI entidadRequeridaObstaculiza : Bool) : Bool :=
  solicitanteEsSENAEoSRI && !entidadRequeridaObstaculiza

/-- Art. 227 COPCI: licencia de agente de aduana por 5 años renovables y exclusión de responsabilidad por valoración. -/
def licenciaAgenteAduanaVigenteArt227 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor ≤ 5)

def agenteResponsableSolidarioValoracionArt227 (esValoracionMercancias : Bool) : Bool :=
  !esValoracionMercancias

/-- Art. 228 COPCI: reconocimiento nacional y deber principal del agente de aduana. -/
def derechoYDeberAgenteAduanaArt228 (cumpleNormativaYAsesora : Bool) : Bool :=
  cumpleNormativaYAsesora

/-- Art. 229 COPCI: suspensión hasta 60 días (3 faltas o 3 contravenciones en 12 meses) y cancelación por reincidencia/delito. -/
def evaluarSancionAgenteAduanaArt229
    (esDelitoOContravencionDirecta sentenciaDelitoAduanero reincideSuspension12M noConservaArchivo : Bool)
    (faltasReglamentarias12M contravenciones190gyi12M : Nat) (mesesVentana : Meses) (diasSuspension : Dias) : SancionAgenteAduanaArt229 :=
  if esDelitoOContravencionDirecta then
    if sentenciaDelitoAduanero then .cancelacionLicencia else .sinSancion
  else if sentenciaDelitoAduanero || reincideSuspension12M || noConservaArchivo then
    .cancelacionLicencia
  else if decide (mesesVentana.valor ≤ 12) &&
      (decide (faltasReglamentarias12M ≥ 3) || decide (contravenciones190gyi12M ≥ 3)) &&
      decide (diasSuspension.valor ≥ 1 && diasSuspension.valor ≤ 60) then
    .suspensionHasta60Dias
  else
    .sinSancion

/-- Art. 230 COPCI: auxiliar de agente actúa en representación salvo firma de declaración; vigencia sujeta a agente. -/
def actuacionAuxiliarAgenteValidaArt230
    (agenteVigente prestaServiciosAlAgente esFirmaDeclaracionAduanera sentenciadoDelitoAduanero : Bool) : Bool :=
  agenteVigente && prestaServiciosAlAgente && !esFirmaDeclaracionAduanera && !sentenciadoDelitoAduanero

/-- Art. 231 COPCI: OEA requiere cumplimiento de normas de seguridad logística y ausencia de sentencia/simulación. -/
def calificaOEAArt231
    (cumpleNormasSeguridadLogistica sentenciadoDelitoAduanero socioORepresentanteIncurso usoSimulacion : Bool) : Bool :=
  cumpleNormasSeguridadLogistica && !sentenciadoDelitoAduanero && !socioORepresentanteIncurso && !usoSimulacion

def beneficioOEAAplicableArt231 (b : BeneficioOEAArt231) (cumpleRiesgoYSolvencia : Bool) : Bool :=
  match b with
  | .reduccionExoneracionGarantias => cumpleRiesgoYSolvencia
  | .declaracionUnicaMensual => true
  | .recepcionDirectaSinDepositoTemporal => true

/-- Art. 231-innum-1 COPCI: Comité Nacional de Facilitación del Comercio y Logística: actores externos solo tienen voz. -/
def tieneDerechoVotoComiteArt231Innum1 (miembro : CalidadMiembroComiteArt231Innum1) : Bool :=
  match miembro with
  | .actorConvocadoVozSinVoto => false
  | _ => true

/-- Art. 239 COPCI: órgano central de coordinación regulatoria emite normas obligatorias para autoridades reguladoras. -/
def actoOrganoCoordinacionRegulatoriaValidoArt239 (esOrganoCentralPresidencia dirigidoAAutoridadReguladora : Bool) : Bool :=
  esOrganoCentralPresidencia && dirigidoAAutoridadReguladora

/-- Art. 240 COPCI: consulta, coordinación, examen de antinomias y publicación en línea de procesos internos. -/
def cumpleConsultaYTransparenciaRegulatoriaArt240
    (preveConsultaCoordinacion analizaAntinomiasYComercio publicadoEnLinea : Bool) : Bool :=
  preveConsultaCoordinacion && analizaAntinomiasYComercio && publicadoEnLinea

/-- Art. 241 COPCI: sustento científico/técnico/económico/académico e identificación pública salvo reserva. -/
def sustentoTecnicoRegulacionValidoArt241
    (tieneSustentoTecnico identificadaFuente esReservadaOConfidencial : Bool) : Bool :=
  tieneSustentoTecnico && (identificadaFuente || esReservadaOConfidencial)

/-- Art. 242 COPCI: agenda regulatoria en línea actualizada anualmente (≤ 12 meses). -/
def agendaRegulatoriaActualizadaArt242 (publicadaEnLinea : Bool) (mesesDesdeUltimaActualizacion : Meses) : Bool :=
  publicadaEnLinea && decide (mesesDesdeUltimaActualizacion.valor ≤ 12)

/-- Art. 243 COPCI: Sistema Único de Información de Regulaciones y Trámites gratuito, público y abierto a comentarios. -/
def sistemaInfoRegulacionesValidoArt243 (esGratuito accesoPublico permiteComentariosPublicos : Bool) : Bool :=
  esGratuito && accesoPublico && permiteComentariosPublicos

/-- Art. 245 COPCI: asesoramiento de expertos consta en expediente y no sustituye comentarios públicos. -/
def asesoramientoExpertosValidoArt245 (constaEnExpediente sustituyeComentariosPublicos : Bool) : Bool :=
  constaEnExpediente && !sustituyeComentariosPublicos

/-- Art. 246 COPCI: análisis de impacto regulatorio obligatorio si la propuesta crea costos de cumplimiento. -/
def cumpleAnalisisImpactoRegulatorioArt246 (creaCostosCumplimiento realizoAnalisisImpacto : Bool) : Bool :=
  !creaCostosCumplimiento || realizoAnalisisImpacto

/-- Art. 247 COPCI: revisión ex post de regulaciones vigentes con criterios a)–e) y publicación en línea. -/
def revisionRegulacionValidaArt247 (evaluaEficaciaCargasYPymes publicaPlanYResultados : Bool) : Bool :=
  evaluaEficaciaCargasYPymes && publicaPlanYResultados

/-- Art. 248 COPCI: solicitud escrita ciudadana de emisión/modificación/derogación obliga respuesta administrativa. -/
def solicitudRevisionCiudadanaAdmisibleArt248 (presentadaPorEscrito autoridadDioRespuesta : Bool) : Bool :=
  presentadaPorEscrito && autoridadDioRespuesta

/-- Art. 249 COPCI: publicación actualizada de procesos, formularios, autoridad de inspección y tasas en el sistema único. -/
def transparenciaSistemaRegulacionesArt249
    (publicaFuncionesYOficinas publicaFormularios publicaAutoridadInspeccion publicaTasasYTarifas : Bool) : Bool :=
  publicaFuncionesYOficinas && publicaFormularios && publicaAutoridadInspeccion && publicaTasasYTarifas

/-- Disposición General Primera COPCI: emisión de reglamentos específicos en plazo de 90 días. -/
def reglamentoEnPlazoDG1 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ 90)

/-- Disposición General Segunda COPCI: derechos, obligaciones y contratos anteriores subsisten por el plazo concedido. -/
def derechoAdquiridoSubsisteDG2 (legalmenteCelebradoAntesCodigo dentroPlazoConcedido : Bool) : Bool :=
  legalmenteCelebradoAntesCodigo && dentroPlazoConcedido

/-- Disposición General Tercera COPCI: subrogación CAE -> SENAE y Policía Militar Aduanera/SVA -> UVA/SENAE, con excepción legal. -/
def subrogacionDenominacionAduaneraDG3 (esLeyEspecialReincorporacionExPMA : Bool) : String :=
  if esLeyEspecialReincorporacionExPMA then "excepcion_ley_especial"
  else "SENAE_y_Unidad_Vigilancia_Aduanera"

/-- Disposición General Cuarta COPCI: Directorio CAE y Gerente General se leen como Directora o Director General SENAE. -/
def subrogacionOrganoDirectivoDG4 (organoAnteriorCAE : String) : String :=
  if organoAnteriorCAE == "Directorio" || organoAnteriorCAE == "Gerente General" then
    "Directora_o_Director_General_SENAE"
  else
    organoAnteriorCAE

/-- Disposición General Quinta COPCI: SENAE sucesora de bienes de CAE con inscripción de oficio sin tasas ni gravamen. -/
def sucesionBienesCAESinGravamenDG5 (inscripcionDeOficio cobraTasaOGravamen : Bool) : Bool :=
  inscripcionDeOficio && !cobraTasaOGravamen

/-- Disposición General Sexta COPCI: normas de control de ingreso a zona primaria presentadas en 90 días. -/
def normasIngresoZonaPrimariaEnPlazoDG6 (diasTranscurridos : Dias) (aprobadoPorDirectorGeneral : Bool) : Bool :=
  decide (diasTranscurridos.valor ≤ 90) && aprobadoPorDirectorGeneral

/-- Disposición General Séptima COPCI: inscripción obligatoria en MAGAP de plantaciones de banano, plátano y musáceas. -/
def requiereInscripcionMusaceasDG7 (esPlantacionMusacea : Bool) : Bool :=
  esPlantacionMusacea

/-- Disposición General Octava COPCI: ente rector de telecomunicaciones define actividades TIC/software para incentivos. -/
def actividadTICElegibleIncentivosDG8 (definidaPorRectorTelecomunicaciones : Bool) : Bool :=
  definidaPorRectorTelecomunicaciones

/-- Disposición General Novena COPCI: interoperabilidad IMEI; viajeros registran IMEI y están exentos de homologación LOT. -/
def terminalCelularHabilitadoRedDG9
    (imeiRegistradoEnSistema nacionalizado ingresoComoEfectoPersonalViajero homologadoLOT : Bool) : Bool :=
  imeiRegistradoEnSistema &&
  (nacionalizado || ingresoComoEfectoPersonalViajero) &&
  (homologadoLOT || ingresoComoEfectoPersonalViajero)

/-- Disposición Transitoria Primera COPCI: tarifa progresiva IR Sociedades (2011: 24 %, 2012: 23 %, ≥ 2013: 22 %). -/
def tarifaIRSociedadesDT1 (ejercicioFiscal : Nat) : Option PuntosBase :=
  if ejercicioFiscal ≥ 2013 then some ⟨2200⟩
  else if ejercicioFiscal == 2012 then some ⟨2300⟩
  else if ejercicioFiscal == 2011 then some ⟨2400⟩
  else none

/-- Disposición Transitoria Segunda COPCI: desinversión estatal en 180 días fuera de sectores estratégicos. -/
def desinversionEstatalValidaDT2
    (esSectorEstrategicoCRE preferenciaTrabajadores : Bool) (diasTranscurridos : Dias) : Bool :=
  !esSectorEstrategicoCRE && preferenciaTrabajadores && decide (diasTranscurridos.valor ≤ 180)

/-- Disposición Transitoria Tercera COPCI: concesiones de zonas francas vigentes continúan sujetas al COPCI. -/
def zonaFrancaExistenteHabilitadaDT3 (concesionVigente sujetaOperativamenteCOPCI : Bool) : Bool :=
  concesionVigente && sujetaOperativamenteCOPCI

/-- Disposición Transitoria Sexta COPCI: transición CORPEI (reforma estatutos ≤ 90 días, resolución MRECI ≤ 30 días). -/
def transicionCORPEIEnPlazoDT6 (diasReformaEstatutos diasResolucionMRECI : Dias) : Bool :=
  decide (diasReformaEstatutos.valor ≤ 90) && decide (diasResolucionMRECI.valor ≤ 30)

/-- Disposición Transitoria Séptima COPCI: cuotas redimibles CORPEI hasta 31-12-2010, fideicomiso 90d, 500 USD, 2a/5a/10a. -/
def cuotaRedimibleRecaudableDT7 (fecha : FechaCalendario) : Bool :=
  fechaLe fecha ⟨2010, 12, 31⟩

def fideicomisoCORPEIEnPlazoDT7 (diasConstitucion : Dias) (enFinancieraPublica : Bool) : EstadoFideicomisoCORPEIArtDT7 :=
  if !enFinancieraPublica then .pendienteConstitucion
  else if decide (diasConstitucion.valor ≤ 90) then .constituidoEnPlazo
  else .vencidoPlazoConstitucion

def plazoPagoCertificadoCORPEIAniosDT7 (cuponesCompletados : DolaresUSD) : Anios :=
  if decide (cuponesCompletados.valor ≥ 500) then ⟨10⟩ else ⟨5⟩

def canjeCuponesCORPEIEnPlazoDT7 (aniosDesdePublicacion : Anios) (mesesFrecuenciaConvocatoria : Meses) : Bool :=
  decide (aniosDesdePublicacion.valor ≤ 2) && decide (mesesFrecuenciaConvocatoria.valor ≤ 3)

/-- Disposición Transitoria Octava COPCI: Directorio CAE continúa por 90 días; luego pasa a Director General SENAE. -/
def competenciaTransitoriaDirectorioCAEDT8 (diasDesdePromulgacion : Dias) : String :=
  if decide (diasDesdePromulgacion.valor ≤ 90) then "Directorio_CAE"
  else "Director_General_SENAE"

/-- Disposición Transitoria Novena COPCI: traspaso de servidores CAE y SVA a SENAE respetando remuneración y estabilidad. -/
def traspasoServidoresCAESinPerjuicioDT9 (respetaRemuneracionYEstabilidad : Bool) : Bool :=
  respetaRemuneracionYEstabilidad

/-- Disposición Transitoria Décima COPCI: Gerente General CAE asume interinamente Director General SENAE hasta posesión. -/
def subrogacionInterinaGerenteCAEDT10 (posesionadoNuevoDirectorGeneral : Bool) : Bool :=
  !posesionadoNuevoDirectorGeneral

/-- Disposición Transitoria Undécima COPCI: stock CAE (3 pub., 8 días entre pub., 20 días término para acreditar derechos). -/
def liquidacionStockCAEDT11
    (publicaciones : Nat) (diasEntrePublicaciones diasDesdeUltimaNotificacion : Dias)
    (acreditaDerechos sinValorComercial esRopaProhibida enProcesoJudicial : Bool) : String :=
  if decide (publicaciones < 3) || decide (diasEntrePublicaciones.valor < 8) || decide (diasDesdeUltimaNotificacion.valor ≤ 20) then
    "en_tramite_publicacion"
  else if acreditaDerechos then
    "tramite_titular_legitimo"
  else if esRopaProhibida then
    "donacion_politica_social"
  else if sinValorComercial then
    "destruccion"
  else if enProcesoJudicial then
    "subasta_deposito_SENAE"
  else
    "subasta_cuenta_unica_tesoro"

/-- Disposición Transitoria Duodécima COPCI: archivo de oficio de procesos hasta año 2000 con cuantía ≤ USD 1000. -/
def archivoOficioProcesoAduaneroDT12 (anioProceso : Nat) (cuantia : DolaresUSD) : Bool :=
  decide (anioProceso ≤ 2000) && decide (cuantia.valor ≤ 1000)

/-- Disposición Transitoria Décima Tercera COPCI: ultraactividad del Art. 157 RLOA para perecibles hasta nuevo reglamento. -/
def aplicaReglamentoUltraactivoPereciblesDT13 (esPerecibleOAnimalVivo dictadoNuevoReglamento : Bool) : Bool :=
  esPerecibleOAnimalVivo && !dictadoNuevoReglamento

/-- Disposición Transitoria Décima Cuarta COPCI: traslado o traspaso administrativo de personal dispuesto por Director General. -/
def trasladoAdministrativoValidoDT14 (dispuestoPorDirectorGeneral sujetoALeyYNecesidad : Bool) : Bool :=
  dispuestoPorDirectorGeneral && sujetoALeyYNecesidad

/-- Disposición Transitoria Décima Quinta COPCI: contratos modificatorios con concesionarias aduaneras en 90 días. -/
def contratoModificatorioEnPlazoDT15 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ 90)

/-- Disposición Transitoria Décima Sexta COPCI: reglamento de la Unidad de Vigilancia Aduanera en 90 días. -/
def reglamentoUVAEnPlazoDT16 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ 90)

/-- Disposición Transitoria Décima Octava COPCI: designación ente rector capacitación en 60 días; sistema en 18 meses. -/
def plazoEnteCapacitacionValidoDT18 (diasDesignacion : Dias) (mesesConsolidacionSistema : Meses) : Bool :=
  decide (diasDesignacion.valor ≤ 60) && decide (mesesConsolidacionSistema.valor ≤ 18)

/-- Disposición Transitoria Décima Novena COPCI: reparto de recursos previos Puerto de Manta (10 % Comisión / 90 % APM). -/
def montoComisionMantaDT19 (recursoTotalCentavos : CentavosUSD) (anteriorAVigencia : Bool) : Nat :=
  if anteriorAVigencia then aplicarPuntosBase recursoTotalCentavos.valor ⟨1000⟩
  else 0

def montoAutoridadPortuariaMantaDT19 (recursoTotalCentavos : CentavosUSD) (anteriorAVigencia : Bool) : Nat :=
  if anteriorAVigencia then aplicarPuntosBase recursoTotalCentavos.valor ⟨9000⟩
  else recursoTotalCentavos.valor

/-- Disposición Transitoria Vigésima COPCI: compensación económica temporal hasta alcanzar el Salario Digno. -/
def compensacionSalarioDignoCentavosDT20 (sbuMasComponentes salarioDigno : CentavosUSD) : Nat :=
  if decide (sbuMasComponentes.valor < salarioDigno.valor) then
    salarioDigno.valor - sbuMasComponentes.valor
  else 0

/-- Disposición Transitoria Vigésima Primera COPCI: declaración y pago de Impuesto a Tierras Rurales 2010 hasta 31-12-2010. -/
def enPlazoTierrasRurales2010DT21 (ejercicioFiscal : Nat) (fechaPago : FechaCalendario) : Bool :=
  ejercicioFiscal == 2010 && fechaLe fechaPago ⟨2010, 12, 31⟩

/-- Disposición Transitoria Vigésima Tercera COPCI: transferencia de COMEXI en 60 días y continuidad de resoluciones. -/
def transferenciaCOMEXIEnPlazoDT23 (diasTransferencia : Dias) (derogadaExpresaOTacitamente : Bool) : Bool :=
  decide (diasTransferencia.valor ≤ 60) && !derogadaExpresaOTacitamente

/-- Disposición Transitoria Vigésima Cuarta COPCI: transferencia de Calidad/INEN/OAE a MIPRO en 60 días. -/
def transferenciaCalidadEnPlazoDT24 (diasTransferencia : Dias) (derogadaPorComiteOMIPRO : Bool) : Bool :=
  decide (diasTransferencia.valor ≤ 60) && !derogadaPorComiteOMIPRO

/-- Disposición Transitoria Vigésima Quinta COPCI: eliminación de oficio de multas SICE hasta 30-10-2010 con excepciones. -/
def aplicaEliminacionMultaSICEDT25
    (fechaRegistro : FechaCalendario) (porDeclaracionTardia porNoFacilidadesControl pagada cobroLegalIniciado : Bool) : Bool :=
  fechaLe fechaRegistro ⟨2010, 10, 30⟩ &&
  !porDeclaracionTardia && !porNoFacilidadesControl && !pagada && !cobroLegalIniciado

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % de las 95 unidades del Bloque03
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-188", categoria := .regla_determinista, resumen := "Asignación permanente e integrada de FF.AA. y Policía Nacional al control aduanero en SENAE.", funcionesAsociadas := ["asignacionIntegradaFuerzaPublicaArt188"] }
  , { unidadId := "art-189", categoria := .regla_determinista, resumen := "Deber de no injerencia de la Función Judicial en desaduanización privativa de SENAE.", funcionesAsociadas := ["injerenciaJudicialDesaduanizacionProhibidaArt189"] }
  , { unidadId := "art-190", categoria := .regla_mixta, resumen := "Tipificación de contravenciones aduaneras (≤ 150 SBU, < 10 SBU, PVP < tributos salvo crisis/liquidación; k sin texto vigente).", funcionesAsociadas := ["esContravencionAduaneraArt190"] }
  , { unidadId := "art-192", categoria := .regla_determinista, resumen := "Clausura por falta de entrega de información y acto urgente judicial tras 30 días (orden en 48 horas).", funcionesAsociadas := ["clausuraPorNoEntregaInfoArt192", "evaluarActoUrgenteEntregaInfoArt192"] }
  , { unidadId := "art-193", categoria := .regla_derrotable, resumen := "Tipificación de faltas reglamentarias con exclusiones por error corregible o hecho ajeno.", funcionesAsociadas := ["constituyeFaltaReglamentariaArt193"] }
  , { unidadId := "art-194", categoria := .regla_mixta, resumen := "Multa de 50 % SBU para faltas reglamentarias y 10 % SBU para literal c) en exp./reexp. o imp. < 10 SBU.", funcionesAsociadas := ["porcentajeMultaFaltaReglamentariaArt194", "multaFaltaReglamentariaCentavosArt194"] }
  , { unidadId := "art-195", categoria := .regla_determinista, resumen := "Competencia sancionadora de SENAE y validez de notificación vía sistema informático.", funcionesAsociadas := ["competenciaSancionYNotificacionArt195"] }
  , { unidadId := "art-196", categoria := .regla_determinista, resumen := "Competencia de Directora/Director General para suspender o revocar autorizaciones a OCE, agentes y OEA.", funcionesAsociadas := ["competenciaDirectorGeneralSancionOCEArt196"] }
  , { unidadId := "art-197", categoria := .regla_determinista, resumen := "Sustanciación del procedimiento administrativo sancionador conforme COA y reglamento.", funcionesAsociadas := ["procedimientoAdminIniciadoArt197"] }
  , { unidadId := "art-198", categoria := .regla_mixta, resumen := "Suspensión hasta 60 días de operadores de comercio exterior (Courier: 3 fraccionamientos o > 10 % faltas).", funcionesAsociadas := ["causalCourierExcede10PorCientoArt198", "suspensionOperadorHasta60DiasArt198"] }
  , { unidadId := "art-199", categoria := .regla_determinista, resumen := "Causales de cancelación de autorización a operadores (6 meses inactivos, > 2 suspensiones en ejercicio, delito ejecutoriado).", funcionesAsociadas := ["causalCancelacionOperadorArt199"] }
  , { unidadId := "art-200", categoria := .regla_determinista, resumen := "Prescripción en 5 años de la facultad sancionadora de contravenciones y faltas reglamentarias.", funcionesAsociadas := ["prescribioFacultadSancionadoraArt200"] }
  , { unidadId := "art-202", categoria := .regla_mixta, resumen := "Subasta pública en última instancia e inhabilidades hasta 4° grado consanguinidad y 2° afinidad.", funcionesAsociadas := ["habilitaSubastaPublicaArt202", "inhabilitadoParticiparSubastaArt202"] }
  , { unidadId := "art-203", categoria := .regla_derrotable, resumen := "Prioridad de adjudicación gratuita al sector público y asignación sectorial por tipo de mercancía.", funcionesAsociadas := ["destinoAdjudicacionGratuitaArt203"] }
  , { unidadId := "art-204", categoria := .regla_mixta, resumen := "Destrucción dentro de 30 días de mercancías ilícitas perjudiciales; armas y municiones a autoridad militar.", funcionesAsociadas := ["evaluarDestruccionMercanciaArt204"] }
  , { unidadId := "art-204-1", categoria := .regla_mixta, resumen := "Liquidación de mercancías almacenadas > 1 año: avalúo, 3 publicaciones y término de 15 días para acreditar derechos.", funcionesAsociadas := ["evaluarLiquidacionBienesAlmacenadosArt204_1"] }
  , { unidadId := "art-205", categoria := .definicion, resumen := "Definición del servicio de aduana como potestad pública ejercida por SENAE y su objeto institucional.", funcionesAsociadas := [] }
  , { unidadId := "art-206", categoria := .regla_determinista, resumen := "Ejecución de política aduanera y emisión de normas por SENAE a través de Directora/Director General.", funcionesAsociadas := ["competenciaPoliticaAduaneraArt206"] }
  , { unidadId := "art-207", categoria := .definicion, resumen := "Definición legal de potestad aduanera privativa de SENAE.", funcionesAsociadas := [] }
  , { unidadId := "art-208", categoria := .regla_derrotable, resumen := "Sujeción a potestad aduanera y presunción de origen extranjero de perecibles o animales sin justificación.", funcionesAsociadas := ["presuncionOrigenExtranjeroArt208"] }
  , { unidadId := "art-209", categoria := .regla_determinista, resumen := "Alcance de sujeción a potestad aduanera: cumplimiento de formalidades y pago de tributos.", funcionesAsociadas := ["cumpleSujecionPotestadAduaneraArt209"] }
  , { unidadId := "art-210", categoria := .regla_determinista, resumen := "Contratación de servicios aduaneros sin limitación contractual de responsabilidades civiles ni penales.", funcionesAsociadas := ["contratoServicioAduaneroValidoArt210"] }
  , { unidadId := "art-211", categoria := .regla_determinista, resumen := "Catálogo de atribuciones operativas, investigativas, coactivas y de coordinación de la Aduana.", funcionesAsociadas := ["atribucionAduanaValidaArt211"] }
  , { unidadId := "art-212", categoria := .definicion, resumen := "Naturaleza jurídica pública, duración indefinida, autonomía, domicilio en Guayaquil y competencia nacional de SENAE.", funcionesAsociadas := [] }
  , { unidadId := "art-213", categoria := .definicion, resumen := "Representación legal y máxima autoridad de SENAE ejercida por Directora o Director General.", funcionesAsociadas := [] }
  , { unidadId := "art-214", categoria := .regla_determinista, resumen := "Participación de Directora/Director General de SENAE en Consejos de Política convocados por Presidencia.", funcionesAsociadas := ["participaEnConsejoPoliticaArt214"] }
  , { unidadId := "art-215", categoria := .regla_mixta, resumen := "Requisitos legales para designación de Directora o Director General de SENAE.", funcionesAsociadas := ["cumpleRequisitosBaseDirectorArt215"] }
  , { unidadId := "art-216", categoria := .regla_determinista, resumen := "Atribuciones de Directora/Director General; todas delegables salvo potestad reglamentaria y de tasas (literal l).", funcionesAsociadas := ["atribucionDirectorDelegableArt216"] }
  , { unidadId := "art-217", categoria := .regla_determinista, resumen := "Creación, supresión y modificación de direcciones distritales por resolución publicada en Registro Oficial.", funcionesAsociadas := ["direccionDistritalValidaArt217"] }
  , { unidadId := "art-218", categoria := .regla_mixta, resumen := "Atribuciones distritales incluyendo suspensión máxima de 5 días por indicios de violación de propiedad intelectual.", funcionesAsociadas := ["suspensionPIPorDistritalValidaArt218"] }
  , { unidadId := "art-219", categoria := .regla_determinista, resumen := "Plenos efectos jurídicos de las notificaciones efectuadas por el sistema informático de SENAE.", funcionesAsociadas := ["notificacionInformaticaValidaArt219"] }
  , { unidadId := "art-220", categoria := .regla_mixta, resumen := "Régimen LOSEP del personal de SENAE, funciones operativas temporales y remuneración de horas extraordinarias.", funcionesAsociadas := ["asignacionOperativaPersonalSENAEArt220"] }
  , { unidadId := "art-222", categoria := .regla_determinista, resumen := "Competencias y mando de la Unidad de Vigilancia Aduanera en prevención e investigación.", funcionesAsociadas := ["competenciaUnidadVigilanciaArt222"] }
  , { unidadId := "art-223", categoria := .regla_determinista, resumen := "Competencia de Directora/Director General para establecer la estructura orgánica de SENAE.", funcionesAsociadas := ["competenciaEstructuraOrganicaArt223"] }
  , { unidadId := "art-224", categoria := .regla_determinista, resumen := "Gratuidad estadística web, tasa por formatos distintos y término improrrogable máximo de 15 días.", funcionesAsociadas := ["accesoEstadisticaPortalValidoArt224", "terminoEntregaInfoRequeridaValidoArt224"] }
  , { unidadId := "art-225", categoria := .regla_determinista, resumen := "Acceso irrestricto de SENAE y SRI a bases de comercio exterior bajo sanción de destitución.", funcionesAsociadas := ["accesoInterinstitucionalDatosArt225"] }
  , { unidadId := "art-226", categoria := .definicion, resumen := "Composición del patrimonio y fuentes de financiamiento institucional del SENAE.", funcionesAsociadas := ["TipoFuenteFinanciamientoSENAEArt226"] }
  , { unidadId := "art-227", categoria := .regla_mixta, resumen := "Agente de aduana: licencia por 5 años renovable, fedatario y responsable solidario salvo valoración.", funcionesAsociadas := ["licenciaAgenteAduanaVigenteArt227", "agenteResponsableSolidarioValoracionArt227"] }
  , { unidadId := "art-228", categoria := .regla_determinista, resumen := "Reconocimiento nacional y deber de cumplimiento normativo del agente de aduana.", funcionesAsociadas := ["derechoYDeberAgenteAduanaArt228"] }
  , { unidadId := "art-229", categoria := .regla_mixta, resumen := "Suspensión hasta 60 días (3 faltas o contravenciones en 12 meses) y cancelación de licencia de agente.", funcionesAsociadas := ["evaluarSancionAgenteAduanaArt229"] }
  , { unidadId := "art-230", categoria := .regla_mixta, resumen := "Auxiliares de agente de aduana: representación sin firma de declaración y causales de cancelación.", funcionesAsociadas := ["actuacionAuxiliarAgenteValidaArt230"] }
  , { unidadId := "art-231", categoria := .regla_mixta, resumen := "Operadores Económicos Autorizados (OEA): habilitación, prohibición por delito/simulación y beneficios.", funcionesAsociadas := ["calificaOEAArt231", "beneficioOEAAplicableArt231"] }
  , { unidadId := "art-231-innum-1", categoria := .regla_determinista, resumen := "Composición y reglas de voto del Comité Nacional de Facilitación del Comercio y Logística.", funcionesAsociadas := ["tieneDerechoVotoComiteArt231Innum1"] }
  , { unidadId := "art-232", categoria := .definicion, resumen := "Definición de procesos productivos eficientes mediante tecnologías limpias y energías alternativas.", funcionesAsociadas := [] }
  , { unidadId := "art-233", categoria := .estandar_abierto { unidadId := "art-233", conceptoIndeterminado := "Postulados del desarrollo sustentable en procesos productivos", motivoAbstencion := "Estándar constitucional y convencional abierto sin umbrales técnicos cuantitativos propios en el artículo.", autoridadInterprete := "Autoridad Ambiental Nacional y Ministerio rector de la producción" }, resumen := "Deber abierto de ejecutar procesos productivos según postulados del desarrollo sustentable.", funcionesAsociadas := [] }
  , { unidadId := "art-234", categoria := .estandar_abierto { unidadId := "art-234", conceptoIndeterminado := "Medidas ejemplificativas de producción más limpia y mejor tecnología disponible", motivoAbstencion := "Lista ilustrativa ('como por ejemplo') y principios ambientales abiertos sin parámetros cuantitativos.", autoridadInterprete := "Autoridad Ambiental Nacional y Ministerio rector de la producción" }, resumen := "Principios ambientales y ejemplos no taxativos para sustitución hacia producción más limpia.", funcionesAsociadas := [] }
  , { unidadId := "art-235", categoria := .no_operativa, resumen := "Norma programática que remite incentivos tributarios y mercado de permisos negociables al reglamento.", funcionesAsociadas := [] }
  , { unidadId := "art-236", categoria := .estandar_abierto { unidadId := "art-236", conceptoIndeterminado := "Tecnologías ambientalmente adecuadas para adaptación al cambio climático", motivoAbstencion := "Concepto técnico evolutivo sin criterio determinista cerrado en el texto legal.", autoridadInterprete := "Autoridad Ambiental Nacional" }, resumen := "Deber abierto de adoptar tecnologías ambientalmente adecuadas frente al cambio climático.", funcionesAsociadas := [] }
  , { unidadId := "art-237", categoria := .no_operativa, resumen := "Objeto del Libro VII y mandato programático general de aplicar buenas prácticas regulatorias.", funcionesAsociadas := [] }
  , { unidadId := "art-238", categoria := .definicion, resumen := "Definiciones legales de 'Regulación' y 'Autoridad reguladora' (Función Ejecutiva) para el Libro VII.", funcionesAsociadas := [] }
  , { unidadId := "art-239", categoria := .regla_determinista, resumen := "Atribución normativa obligatoria del órgano central de coordinación regulatoria designado por Presidencia.", funcionesAsociadas := ["actoOrganoCoordinacionRegulatoriaValidoArt239"] }
  , { unidadId := "art-240", categoria := .regla_determinista, resumen := "Obligación de consulta, coordinación interna, examen de antinomias y publicación en línea de procesos.", funcionesAsociadas := ["cumpleConsultaYTransparenciaRegulatoriaArt240"] }
  , { unidadId := "art-241", categoria := .regla_derrotable, resumen := "Sustento técnico/científico obligatorio de regulaciones e identificación de fuentes salvo reserva.", funcionesAsociadas := ["sustentoTecnicoRegulacionValidoArt241"] }
  , { unidadId := "art-242", categoria := .regla_determinista, resumen := "Publicación en línea y actualización anual (≤ 12 meses) de la agenda de regulaciones.", funcionesAsociadas := ["agendaRegulatoriaActualizadaArt242"] }
  , { unidadId := "art-243", categoria := .regla_determinista, resumen := "Sistema Único de Información de Regulaciones y Trámites gratuito, público y habilitado para comentarios.", funcionesAsociadas := ["sistemaInfoRegulacionesValidoArt243"] }
  , { unidadId := "art-244", categoria := .estandar_abierto { unidadId := "art-244", conceptoIndeterminado := "Claridad, concisión y evitación de lenguaje técnico innecesario en regulaciones", motivoAbstencion := "Estándar cualitativo de técnica legislativa y redacción administrativa no cuantificable.", autoridadInterprete := "Órgano central de coordinación regulatoria y autoridades reguladoras" }, resumen := "Estándar cualitativo de claridad y concisión en redacción de regulaciones.", funcionesAsociadas := [] }
  , { unidadId := "art-245", categoria := .regla_determinista, resumen := "Asesoramiento oficial de expertos en expediente sin sustituir el procedimiento de comentarios públicos.", funcionesAsociadas := ["asesoramientoExpertosValidoArt245"] }
  , { unidadId := "art-246", categoria := .regla_determinista, resumen := "Obligatoriedad de análisis de impacto regulatorio en propuestas que generen costos de cumplimiento.", funcionesAsociadas := ["cumpleAnalisisImpactoRegulatorioArt246"] }
  , { unidadId := "art-247", categoria := .regla_determinista, resumen := "Procedimiento de revisión ex post de regulaciones vigentes con criterios de eficacia y publicación en línea.", funcionesAsociadas := ["revisionRegulacionValidaArt247"] }
  , { unidadId := "art-248", categoria := .regla_determinista, resumen := "Derecho a solicitar por escrito revisión regulatoria y deber de respuesta administrativa.", funcionesAsociadas := ["solicitudRevisionCiudadanaAdmisibleArt248"] }
  , { unidadId := "art-249", categoria := .regla_determinista, resumen := "Publicación en línea actualizada de funciones, formularios, autoridad de inspección y tasas en el sistema único.", funcionesAsociadas := ["transparenciaSistemaRegulacionesArt249"] }
  , { unidadId := "art-250", categoria := .no_operativa, resumen := "Cláusula declarativa de compatibilidad y complementariedad con normativa nacional e internacional.", funcionesAsociadas := [] }
  , { unidadId := "art-251", categoria := .no_operativa, resumen := "Disposición programática de promoción de convergencia regulatoria internacional.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Plazo de 90 días para expedir reglamentos específicos por cada libro del COPCI.", funcionesAsociadas := ["reglamentoEnPlazoDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Subsistencia temporal de derechos, obligaciones y contratos previos al COPCI por el plazo concedido.", funcionesAsociadas := ["derechoAdquiridoSubsisteDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_derrotable, resumen := "Subrogación de denominaciones CAE y SVA hacia SENAE y UVA con excepción de ley especial.", funcionesAsociadas := ["subrogacionDenominacionAduaneraDG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista, resumen := "Subrogación de referencias a Directorio CAE y Gerente General hacia Directora o Director General SENAE.", funcionesAsociadas := ["subrogacionOrganoDirectivoDG4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "Sucesión universal de SENAE respecto de bienes y obligaciones de CAE con inscripción exenta de gravamen.", funcionesAsociadas := ["sucesionBienesCAESinGravamenDG5"] }
  , { unidadId := "disposicion-general-sexta", categoria := .regla_determinista, resumen := "Plazo de 90 días para presentar normas de ingreso a zona primaria ante el Director General SENAE.", funcionesAsociadas := ["normasIngresoZonaPrimariaEnPlazoDG6"] }
  , { unidadId := "disposicion-general-septima", categoria := .regla_determinista, resumen := "Inscripción obligatoria en el ministerio agrario de plantaciones de banano, plátano y musáceas.", funcionesAsociadas := ["requiereInscripcionMusaceasDG7"] }
  , { unidadId := "disposicion-general-octava", categoria := .regla_determinista, resumen := "Definición por el rector de telecomunicaciones de actividades TIC y software elegibles para incentivos.", funcionesAsociadas := ["actividadTICElegibleIncentivosDG8"] }
  , { unidadId := "disposicion-general-novena", categoria := .regla_mixta, resumen := "Registro interoperable de IMEI, bloqueo de equipos no registrados y exención de homologación a viajeros.", funcionesAsociadas := ["terminalCelularHabilitadoRedDG9"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Reducción progresiva de tarifa de Impuesto a la Renta de Sociedades (2011: 24 %, 2012: 23 %, ≥ 2013: 22 %).", funcionesAsociadas := ["tarifaIRSociedadesDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_mixta, resumen := "Plazo de 180 días para mecanismos de desinversión estatal fuera de sectores estratégicos con preferencia laboral.", funcionesAsociadas := ["desinversionEstatalValidaDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .regla_determinista, resumen := "Continuidad de concesiones vigentes de zonas francas bajo sujeción operativa al COPCI.", funcionesAsociadas := ["zonaFrancaExistenteHabilitadaDT3"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .regla_determinista, resumen := "Transición CORPEI–MRECI: reforma estatutaria en 90 días y resolución ministerial en 30 días.", funcionesAsociadas := ["transicionCORPEIEnPlazoDT6"] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .regla_mixta, resumen := "Régimen de cuotas redimibles CORPEI (hasta 31-12-2010), fideicomiso 90d, canje 2a y pago 5/10 años según USD 500.", funcionesAsociadas := ["cuotaRedimibleRecaudableDT7", "fideicomisoCORPEIEnPlazoDT7", "plazoPagoCertificadoCORPEIAniosDT7", "canjeCuponesCORPEIEnPlazoDT7"] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .regla_determinista, resumen := "Continuidad del Directorio CAE por 90 días y traspaso posterior al Director General SENAE.", funcionesAsociadas := ["competenciaTransitoriaDirectorioCAEDT8"] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .regla_determinista, resumen := "Traspaso de servidores del Directorio CAE y SVA a SENAE respetando remuneración y estabilidad.", funcionesAsociadas := ["traspasoServidoresCAESinPerjuicioDT9"] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .regla_determinista, resumen := "Ejercicio interino de Gerente General CAE como Director General SENAE hasta posesión del titular.", funcionesAsociadas := ["subrogacionInterinaGerenteCAEDT10"] }
  , { unidadId := "disposicion-transitoria-undecima", categoria := .regla_mixta, resumen := "Liquidación de stock CAE: avalúo, 3 publicaciones cada 8 días y término de 20 días para reclamar derechos.", funcionesAsociadas := ["liquidacionStockCAEDT11"] }
  , { unidadId := "disposicion-transitoria-decima-segunda", categoria := .regla_determinista, resumen := "Archivo de oficio de procesos aduaneros hasta el año 2000 con cuantía no superior a USD 1000.", funcionesAsociadas := ["archivoOficioProcesoAduaneroDT12"] }
  , { unidadId := "disposicion-transitoria-decima-tercera", categoria := .regla_determinista, resumen := "Ultraactividad temporal del Art. 157 RLOA para perecibles y animales vivos hasta expedición de nuevo reglamento.", funcionesAsociadas := ["aplicaReglamentoUltraactivoPereciblesDT13"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta", categoria := .regla_determinista, resumen := "Facultad del Director General SENAE para disponer traslado o traspaso administrativo de servidores.", funcionesAsociadas := ["trasladoAdministrativoValidoDT14"] }
  , { unidadId := "disposicion-transitoria-decima-quinta", categoria := .regla_determinista, resumen := "Plazo de 90 días para suscribir contratos modificatorios con concesionarias de servicios aduaneros.", funcionesAsociadas := ["contratoModificatorioEnPlazoDT15"] }
  , { unidadId := "disposicion-transitoria-decima-sexta", categoria := .regla_determinista, resumen := "Plazo de 90 días para dictar el Reglamento de la Unidad de Vigilancia Aduanera.", funcionesAsociadas := ["reglamentoUVAEnPlazoDT16"] }
  , { unidadId := "disposicion-transitoria-decima-septima", categoria := .no_operativa, resumen := "Disposición organizativa transitoria de integración de recursos y personal de CONAZOFRA al control de ZEDE.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima-octava", categoria := .regla_determinista, resumen := "Designación en 60 días del ente rector de capacitación y consolidación del sistema en máximo 18 meses.", funcionesAsociadas := ["plazoEnteCapacitacionValidoDT18"] }
  , { unidadId := "disposicion-transitoria-decima-novena", categoria := .regla_determinista, resumen := "Reparto de recursos previos Ley Reformatoria Puerto de Manta: 10 % Comisión Especial y 90 % Autoridad Portuaria.", funcionesAsociadas := ["montoComisionMantaDT19", "montoAutoridadPortuariaMantaDT19"] }
  , { unidadId := "disposicion-transitoria-vigesima", categoria := .regla_determinista, resumen := "Cálculo de compensación económica temporal cuando SBU más componentes sea inferior al Salario Digno.", funcionesAsociadas := ["compensacionSalarioDignoCentavosDT20"] }
  , { unidadId := "disposicion-transitoria-vigesima-primera", categoria := .regla_determinista, resumen := "Plazo de declaración y pago del Impuesto a las Tierras Rurales 2010 hasta el 31 de diciembre de 2010.", funcionesAsociadas := ["enPlazoTierrasRurales2010DT21"] }
  , { unidadId := "disposicion-transitoria-vigesima-segunda", categoria := .estandar_abierto { unidadId := "disposicion-transitoria-vigesima-segunda", conceptoIndeterminado := "Tabla omitida de hectáreas no gravadas en la Región Amazónica", motivoAbstencion := "El texto oficial vigente en el corpus termina en 'previsto en la siguiente tabla:' sin contener la tabla numérica.", autoridadInterprete := "Servicio de Rentas Internas y Función Ejecutiva" }, resumen := "Remisión a tabla de hectáreas amazónicas no gravadas ausente en el texto del corpus oficial.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-vigesima-tercera", categoria := .regla_determinista, resumen := "Transferencia administrativa y de personal del COMEXI en 60 días y continuidad de sus resoluciones.", funcionesAsociadas := ["transferenciaCOMEXIEnPlazoDT23"] }
  , { unidadId := "disposicion-transitoria-vigesima-cuarta", categoria := .regla_determinista, resumen := "Transferencia del Consejo Nacional de Calidad, INEN y OAE al MIPRO en 60 días y continuidad normativa.", funcionesAsociadas := ["transferenciaCalidadEnPlazoDT24"] }
  , { unidadId := "disposicion-transitoria-vigesima-quinta", categoria := .regla_derrotable, resumen := "Eliminación de oficio de multas SICE hasta 30-10-2010 salvo declaración tardía, falta de facilidades, pago o cobro.", funcionesAsociadas := ["aplicaEliminacionMultaSICEDT25"] }
  ]

-- ============================================================================
-- 4. Teoremas universales y pruebas exhaustivas de fronteras
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_copci_b3_literal_k_sin_texto_no_es_contravencion_art190 :
    ∀ (c : SBU) (g cr : Bool) (pvp imp : CentavosUSD),
      esContravencionAduaneraArt190 .literalKSinTextoVigente c g cr pvp imp = false := by
  intro c g cr pvp imp
  rfl

theorem thm_copci_b3_contravencion_contrabando_exige_menor_10_sbu_art190 :
    ∀ (c : SBU) (g cr : Bool) (pvp imp : CentavosUSD),
      c.cantidad ≥ 10 →
      esContravencionAduaneraArt190 .contrabandoMenor10SBU c g cr pvp imp = false := by
  intro c g cr pvp imp hc
  unfold esContravencionAduaneraArt190
  simp only [decide_eq_false_iff_not, Bool.and_eq_true, decide_eq_true_eq]
  omega

theorem thm_copci_b3_reglamentos_director_general_indelegables_art216 :
    atribucionDirectorDelegableArt216 .expedirReglamentosYTasasLiteralL = false := by
  rfl

theorem thm_copci_b3_injerencia_judicial_desaduanizacion_prohibida_art189 :
    ∀ (interviene : Bool),
      injerenciaJudicialDesaduanizacionProhibidaArt189 interviene = true → interviene = false := by
  intro interviene h
  cases interviene <;> simp_all [injerenciaJudicialDesaduanizacionProhibidaArt189]

theorem thm_copci_b3_auxiliar_agente_nunca_firma_declaracion_art230 :
    ∀ (vig serv sent : Bool),
      actuacionAuxiliarAgenteValidaArt230 vig serv true sent = false := by
  intro vig serv sent
  simp [actuacionAuxiliarAgenteValidaArt230]

theorem thm_copci_b3_puerto_manta_reparto_previo_conserva_total_dt19 :
    ∀ (total : CentavosUSD),
      montoComisionMantaDT19 total true + montoAutoridadPortuariaMantaDT19 total true ≤ total.valor := by
  intro total
  unfold montoComisionMantaDT19 montoAutoridadPortuariaMantaDT19 aplicarPuntosBase
  simp only [↓reduceIte]
  omega

theorem thm_copci_b3_armas_no_se_destruyen_art204 :
    ∀ (d : Dias) (inf : Bool),
      evaluarDestruccionMercanciaArt204 .armaOMunicionOUniforme d inf = false := by
  intro d inf
  rfl

theorem thm_copci_b3_contrato_aduanero_no_limita_responsabilidad_art210 :
    ∀ (caus : Bool),
      contratoServicioAduaneroValidoArt210 caus true = false := by
  intro caus
  simp [contratoServicioAduaneroValidoArt210]

-- Pruebas de fronteras exactas (x-1, x, x+1) para todas las funciones y umbrales

example :
    asignacionIntegradaFuerzaPublicaArt188 true true = true ∧
    asignacionIntegradaFuerzaPublicaArt188 true false = false ∧
    injerenciaJudicialDesaduanizacionProhibidaArt189 false = true ∧
    injerenciaJudicialDesaduanizacionProhibidaArt189 true = false ∧
    esContravencionAduaneraArt190 .receptacionDefraudacionMalUsoHasta150SBU ⟨0⟩ false false ⟨0⟩ ⟨0⟩ = false ∧
    esContravencionAduaneraArt190 .receptacionDefraudacionMalUsoHasta150SBU ⟨1⟩ false false ⟨0⟩ ⟨0⟩ = true ∧
    esContravencionAduaneraArt190 .receptacionDefraudacionMalUsoHasta150SBU ⟨149⟩ false false ⟨0⟩ ⟨0⟩ = true ∧
    esContravencionAduaneraArt190 .receptacionDefraudacionMalUsoHasta150SBU ⟨150⟩ false false ⟨0⟩ ⟨0⟩ = true ∧
    esContravencionAduaneraArt190 .receptacionDefraudacionMalUsoHasta150SBU ⟨151⟩ false false ⟨0⟩ ⟨0⟩ = false ∧
    esContravencionAduaneraArt190 .contrabandoMenor10SBU ⟨0⟩ false false ⟨0⟩ ⟨0⟩ = false ∧
    esContravencionAduaneraArt190 .contrabandoMenor10SBU ⟨1⟩ false false ⟨0⟩ ⟨0⟩ = true ∧
    esContravencionAduaneraArt190 .contrabandoMenor10SBU ⟨9⟩ false false ⟨0⟩ ⟨0⟩ = true ∧
    esContravencionAduaneraArt190 .contrabandoMenor10SBU ⟨10⟩ false false ⟨0⟩ ⟨0⟩ = false ∧
    esContravencionAduaneraArt190 .comercializarPVPMenorImpuestosYAranceles ⟨1⟩ false false ⟨99⟩ ⟨100⟩ = true ∧
    esContravencionAduaneraArt190 .comercializarPVPMenorImpuestosYAranceles ⟨1⟩ false false ⟨100⟩ ⟨100⟩ = false ∧
    esContravencionAduaneraArt190 .comercializarPVPMenorImpuestosYAranceles ⟨1⟩ false true ⟨50⟩ ⟨100⟩ = false ∧
    esContravencionAduaneraArt190 .noEntregaMercanciaManifiesto ⟨1⟩ true false ⟨0⟩ ⟨0⟩ = false ∧
    esContravencionAduaneraArt190 .ingresoZonaPrimariaSinReglamento ⟨1⟩ false false ⟨0⟩ ⟨0⟩ = true ∧
    clausuraPorNoEntregaInfoArt192 false = true ∧
    clausuraPorNoEntregaInfoArt192 true = false ∧
    evaluarActoUrgenteEntregaInfoArt192 true false ⟨29⟩ ⟨48⟩ = false ∧
    evaluarActoUrgenteEntregaInfoArt192 true false ⟨30⟩ ⟨48⟩ = true ∧
    evaluarActoUrgenteEntregaInfoArt192 true false ⟨31⟩ ⟨48⟩ = true ∧
    evaluarActoUrgenteEntregaInfoArt192 true false ⟨30⟩ ⟨47⟩ = true ∧
    evaluarActoUrgenteEntregaInfoArt192 true false ⟨30⟩ ⟨49⟩ = false := by
  decide

example :
    constituyeFaltaReglamentariaArt193 .errorTransmisionManifiestoNoCorregible true false false false = false ∧
    constituyeFaltaReglamentariaArt193 .errorTransmisionManifiestoNoCorregible false false false false = true ∧
    constituyeFaltaReglamentariaArt193 .transmisionTardiaAgenteOConsolidador false true false false = false ∧
    constituyeFaltaReglamentariaArt193 .incumplimientoEstipulacionContractual false false false true = false ∧
    porcentajeMultaFaltaReglamentariaArt194 false false ⟨20⟩ = ⟨5000⟩ ∧
    porcentajeMultaFaltaReglamentariaArt194 true false ⟨9⟩ = ⟨1000⟩ ∧
    porcentajeMultaFaltaReglamentariaArt194 true false ⟨10⟩ = ⟨5000⟩ ∧
    porcentajeMultaFaltaReglamentariaArt194 true true ⟨10⟩ = ⟨1000⟩ ∧
    multaFaltaReglamentariaCentavosArt194 ⟨10000⟩ false false ⟨20⟩ = 5000 ∧
    multaFaltaReglamentariaCentavosArt194 ⟨10000⟩ true false ⟨9⟩ = 1000 ∧
    competenciaSancionYNotificacionArt195 true true = true ∧
    competenciaSancionYNotificacionArt195 true false = false ∧
    competenciaDirectorGeneralSancionOCEArt196 true true = true ∧
    competenciaDirectorGeneralSancionOCEArt196 false true = false ∧
    procedimientoAdminIniciadoArt197 true true = true ∧
    procedimientoAdminIniciadoArt197 true false = false ∧
    causalCourierExcede10PorCientoArt198 1 10 = false ∧
    causalCourierExcede10PorCientoArt198 1 9 = true ∧
    causalCourierExcede10PorCientoArt198 2 10 = true ∧
    suspensionOperadorHasta60DiasArt198 .depositoTemporal ⟨0⟩ 0 0 0 true = false ∧
    suspensionOperadorHasta60DiasArt198 .depositoTemporal ⟨1⟩ 0 0 0 true = true ∧
    suspensionOperadorHasta60DiasArt198 .depositoTemporal ⟨60⟩ 0 0 0 true = true ∧
    suspensionOperadorHasta60DiasArt198 .depositoTemporal ⟨61⟩ 0 0 0 true = false ∧
    suspensionOperadorHasta60DiasArt198 .courier ⟨30⟩ 2 0 10 false = false ∧
    suspensionOperadorHasta60DiasArt198 .courier ⟨30⟩ 3 0 10 false = true := by
  decide

example :
    causalCancelacionOperadorArt199 .inactividadSeisMesesConsecutivos false ⟨5⟩ 0 = false ∧
    causalCancelacionOperadorArt199 .inactividadSeisMesesConsecutivos false ⟨6⟩ 0 = true ∧
    causalCancelacionOperadorArt199 .inactividadSeisMesesConsecutivos false ⟨7⟩ 0 = true ∧
    causalCancelacionOperadorArt199 .suspensionMasDosVecesEjercicio false ⟨0⟩ 2 = false ∧
    causalCancelacionOperadorArt199 .suspensionMasDosVecesEjercicio false ⟨0⟩ 3 = true ∧
    causalCancelacionOperadorArt199 .delitoAduaneroLavadoOTraficoEjecutoriado false ⟨0⟩ 0 = false ∧
    causalCancelacionOperadorArt199 .delitoAduaneroLavadoOTraficoEjecutoriado true ⟨0⟩ 0 = true ∧
    prescribioFacultadSancionadoraArt200 ⟨4⟩ = false ∧
    prescribioFacultadSancionadoraArt200 ⟨5⟩ = true ∧
    prescribioFacultadSancionadoraArt200 ⟨6⟩ = true ∧
    habilitaSubastaPublicaArt202 true true true true = true ∧
    habilitaSubastaPublicaArt202 false true true true = false ∧
    inhabilitadoParticiparSubastaArt202 .terceroHabilitado 1 1 true true = false ∧
    inhabilitadoParticiparSubastaArt202 .autorOCompliceInfraccion 1 0 false false = true ∧
    inhabilitadoParticiparSubastaArt202 .autorOCompliceInfraccion 4 0 false false = true ∧
    inhabilitadoParticiparSubastaArt202 .autorOCompliceInfraccion 5 0 false false = false ∧
    inhabilitadoParticiparSubastaArt202 .servidorAduaneroOCVA 0 1 false false = true ∧
    inhabilitadoParticiparSubastaArt202 .servidorAduaneroOCVA 0 2 false false = true ∧
    inhabilitadoParticiparSubastaArt202 .servidorAduaneroOCVA 0 3 false false = false ∧
    destinoAdjudicacionGratuitaArt203 .alimentosVestirCalzado false false = "mies_o_asistenciales" ∧
    destinoAdjudicacionGratuitaArt203 .medicamentosEquipoMedico true false = "destruccion_por_prohibicion" ∧
    destinoAdjudicacionGratuitaArt203 .perjudicialParaSalud false true = "destruccion_obligatoria" ∧
    evaluarDestruccionMercanciaArt204 .caducada ⟨0⟩ true = false ∧
    evaluarDestruccionMercanciaArt204 .caducada ⟨1⟩ true = true ∧
    evaluarDestruccionMercanciaArt204 .caducada ⟨30⟩ true = true ∧
    evaluarDestruccionMercanciaArt204 .caducada ⟨31⟩ true = false := by
  decide

example :
    evaluarLiquidacionBienesAlmacenadosArt204_1 ⟨12⟩ 3 ⟨16⟩ false false false false = .esperarCustodia ∧
    evaluarLiquidacionBienesAlmacenadosArt204_1 ⟨13⟩ 2 ⟨16⟩ false false false false = .esperarCustodia ∧
    evaluarLiquidacionBienesAlmacenadosArt204_1 ⟨13⟩ 3 ⟨15⟩ false false false false = .esperarCustodia ∧
    evaluarLiquidacionBienesAlmacenadosArt204_1 ⟨13⟩ 3 ⟨16⟩ false false false false = .adjudicarOSubastarCuentaUnica ∧
    evaluarLiquidacionBienesAlmacenadosArt204_1 ⟨13⟩ 3 ⟨16⟩ false true false false = .subastarEnDepositoHastaFinJuicio ∧
    evaluarLiquidacionBienesAlmacenadosArt204_1 ⟨13⟩ 3 ⟨16⟩ true false false false = .devolverALegitimoTitular ∧
    competenciaPoliticaAduaneraArt206 true true = true ∧
    competenciaPoliticaAduaneraArt206 true false = false ∧
    presuncionOrigenExtranjeroArt208 true false = true ∧
    presuncionOrigenExtranjeroArt208 true true = false ∧
    cumpleSujecionPotestadAduaneraArt209 true true = true ∧
    cumpleSujecionPotestadAduaneraArt209 true false = false ∧
    contratoServicioAduaneroValidoArt210 true false = true ∧
    contratoServicioAduaneroValidoArt210 true true = false ∧
    atribucionAduanaValidaArt211 true true = true ∧
    atribucionAduanaValidaArt211 true false = false ∧
    participaEnConsejoPoliticaArt214 true = true ∧
    participaEnConsejoPoliticaArt214 false = false ∧
    cumpleRequisitosBaseDirectorArt215 true true true = true ∧
    cumpleRequisitosBaseDirectorArt215 true false true = false ∧
    atribucionDirectorDelegableArt216 .representacionLegal = true ∧
    atribucionDirectorDelegableArt216 .expedirReglamentosYTasasLiteralL = false ∧
    direccionDistritalValidaArt217 true true = true ∧
    direccionDistritalValidaArt217 true false = false ∧
    suspensionPIPorDistritalValidaArt218 true true ⟨0⟩ = false ∧
    suspensionPIPorDistritalValidaArt218 true true ⟨1⟩ = true ∧
    suspensionPIPorDistritalValidaArt218 true true ⟨5⟩ = true ∧
    suspensionPIPorDistritalValidaArt218 true true ⟨6⟩ = false := by
  decide

example :
    notificacionInformaticaValidaArt219 true = true ∧
    notificacionInformaticaValidaArt219 false = false ∧
    asignacionOperativaPersonalSENAEArt220 true true true = true ∧
    asignacionOperativaPersonalSENAEArt220 true true false = false ∧
    competenciaUnidadVigilanciaArt222 true true = true ∧
    competenciaUnidadVigilanciaArt222 true false = false ∧
    competenciaEstructuraOrganicaArt223 true = true ∧
    competenciaEstructuraOrganicaArt223 false = false ∧
    accesoEstadisticaPortalValidoArt224 true false = true ∧
    accesoEstadisticaPortalValidoArt224 false false = false ∧
    terminoEntregaInfoRequeridaValidoArt224 ⟨0⟩ = false ∧
    terminoEntregaInfoRequeridaValidoArt224 ⟨1⟩ = true ∧
    terminoEntregaInfoRequeridaValidoArt224 ⟨15⟩ = true ∧
    terminoEntregaInfoRequeridaValidoArt224 ⟨16⟩ = false ∧
    accesoInterinstitucionalDatosArt225 true false = true ∧
    accesoInterinstitucionalDatosArt225 true true = false ∧
    licenciaAgenteAduanaVigenteArt227 ⟨5⟩ = true ∧
    licenciaAgenteAduanaVigenteArt227 ⟨6⟩ = false ∧
    agenteResponsableSolidarioValoracionArt227 true = false ∧
    agenteResponsableSolidarioValoracionArt227 false = true ∧
    derechoYDeberAgenteAduanaArt228 true = true ∧
    derechoYDeberAgenteAduanaArt228 false = false ∧
    evaluarSancionAgenteAduanaArt229 false false false false 2 0 ⟨12⟩ ⟨60⟩ = .sinSancion ∧
    evaluarSancionAgenteAduanaArt229 false false false false 3 0 ⟨12⟩ ⟨60⟩ = .suspensionHasta60Dias ∧
    evaluarSancionAgenteAduanaArt229 false false false false 3 0 ⟨13⟩ ⟨60⟩ = .sinSancion ∧
    evaluarSancionAgenteAduanaArt229 false false false false 3 0 ⟨12⟩ ⟨61⟩ = .sinSancion ∧
    evaluarSancionAgenteAduanaArt229 false false false false 3 0 ⟨12⟩ ⟨0⟩ = .sinSancion ∧
    evaluarSancionAgenteAduanaArt229 false false false false 3 0 ⟨12⟩ ⟨1⟩ = .suspensionHasta60Dias ∧
    evaluarSancionAgenteAduanaArt229 false false false false 0 2 ⟨12⟩ ⟨30⟩ = .sinSancion ∧
    evaluarSancionAgenteAduanaArt229 false false false false 0 3 ⟨12⟩ ⟨30⟩ = .suspensionHasta60Dias ∧
    evaluarSancionAgenteAduanaArt229 false false true false 0 0 ⟨1⟩ ⟨1⟩ = .cancelacionLicencia := by
  decide

example :
    actuacionAuxiliarAgenteValidaArt230 true true false false = true ∧
    actuacionAuxiliarAgenteValidaArt230 true true true false = false ∧
    calificaOEAArt231 true false false false = true ∧
    calificaOEAArt231 true false false true = false ∧
    beneficioOEAAplicableArt231 .reduccionExoneracionGarantias true = true ∧
    beneficioOEAAplicableArt231 .reduccionExoneracionGarantias false = false ∧
    tieneDerechoVotoComiteArt231Innum1 .integrantePublicoTitular = true ∧
    tieneDerechoVotoComiteArt231Innum1 .actorConvocadoVozSinVoto = false ∧
    actoOrganoCoordinacionRegulatoriaValidoArt239 true true = true ∧
    actoOrganoCoordinacionRegulatoriaValidoArt239 false true = false ∧
    cumpleConsultaYTransparenciaRegulatoriaArt240 true true true = true ∧
    cumpleConsultaYTransparenciaRegulatoriaArt240 true false true = false ∧
    sustentoTecnicoRegulacionValidoArt241 true true false = true ∧
    sustentoTecnicoRegulacionValidoArt241 true false true = true ∧
    sustentoTecnicoRegulacionValidoArt241 true false false = false ∧
    agendaRegulatoriaActualizadaArt242 true ⟨12⟩ = true ∧
    agendaRegulatoriaActualizadaArt242 true ⟨13⟩ = false ∧
    sistemaInfoRegulacionesValidoArt243 true true true = true ∧
    sistemaInfoRegulacionesValidoArt243 true true false = false ∧
    asesoramientoExpertosValidoArt245 true false = true ∧
    asesoramientoExpertosValidoArt245 true true = false ∧
    cumpleAnalisisImpactoRegulatorioArt246 true true = true ∧
    cumpleAnalisisImpactoRegulatorioArt246 true false = false ∧
    revisionRegulacionValidaArt247 true true = true ∧
    revisionRegulacionValidaArt247 true false = false ∧
    solicitudRevisionCiudadanaAdmisibleArt248 true true = true ∧
    solicitudRevisionCiudadanaAdmisibleArt248 true false = false ∧
    transparenciaSistemaRegulacionesArt249 true true true true = true ∧
    transparenciaSistemaRegulacionesArt249 true true true false = false := by
  decide

example :
    reglamentoEnPlazoDG1 ⟨90⟩ = true ∧
    reglamentoEnPlazoDG1 ⟨91⟩ = false ∧
    derechoAdquiridoSubsisteDG2 true true = true ∧
    derechoAdquiridoSubsisteDG2 true false = false ∧
    subrogacionDenominacionAduaneraDG3 false = "SENAE_y_Unidad_Vigilancia_Aduanera" ∧
    subrogacionDenominacionAduaneraDG3 true = "excepcion_ley_especial" ∧
    subrogacionOrganoDirectivoDG4 "Directorio" = "Directora_o_Director_General_SENAE" ∧
    subrogacionOrganoDirectivoDG4 "Otro" = "Otro" ∧
    sucesionBienesCAESinGravamenDG5 true false = true ∧
    sucesionBienesCAESinGravamenDG5 true true = false ∧
    normasIngresoZonaPrimariaEnPlazoDG6 ⟨90⟩ true = true ∧
    normasIngresoZonaPrimariaEnPlazoDG6 ⟨91⟩ true = false ∧
    requiereInscripcionMusaceasDG7 true = true ∧
    requiereInscripcionMusaceasDG7 false = false ∧
    actividadTICElegibleIncentivosDG8 true = true ∧
    actividadTICElegibleIncentivosDG8 false = false ∧
    terminalCelularHabilitadoRedDG9 true false true false = true ∧
    terminalCelularHabilitadoRedDG9 true false false true = false ∧
    tarifaIRSociedadesDT1 2010 = none ∧
    tarifaIRSociedadesDT1 2011 = some ⟨2400⟩ ∧
    tarifaIRSociedadesDT1 2012 = some ⟨2300⟩ ∧
    tarifaIRSociedadesDT1 2013 = some ⟨2200⟩ ∧
    tarifaIRSociedadesDT1 2014 = some ⟨2200⟩ ∧
    desinversionEstatalValidaDT2 false true ⟨180⟩ = true ∧
    desinversionEstatalValidaDT2 false true ⟨181⟩ = false ∧
    zonaFrancaExistenteHabilitadaDT3 true true = true ∧
    zonaFrancaExistenteHabilitadaDT3 true false = false ∧
    transicionCORPEIEnPlazoDT6 ⟨90⟩ ⟨30⟩ = true ∧
    transicionCORPEIEnPlazoDT6 ⟨91⟩ ⟨30⟩ = false ∧
    transicionCORPEIEnPlazoDT6 ⟨90⟩ ⟨31⟩ = false := by
  decide

example :
    cuotaRedimibleRecaudableDT7 ⟨2010, 12, 31⟩ = true ∧
    cuotaRedimibleRecaudableDT7 ⟨2011, 1, 1⟩ = false ∧
    fideicomisoCORPEIEnPlazoDT7 ⟨90⟩ true = .constituidoEnPlazo ∧
    fideicomisoCORPEIEnPlazoDT7 ⟨91⟩ true = .vencidoPlazoConstitucion ∧
    plazoPagoCertificadoCORPEIAniosDT7 ⟨499⟩ = ⟨5⟩ ∧
    plazoPagoCertificadoCORPEIAniosDT7 ⟨500⟩ = ⟨10⟩ ∧
    canjeCuponesCORPEIEnPlazoDT7 ⟨2⟩ ⟨3⟩ = true ∧
    canjeCuponesCORPEIEnPlazoDT7 ⟨3⟩ ⟨3⟩ = false ∧
    canjeCuponesCORPEIEnPlazoDT7 ⟨2⟩ ⟨4⟩ = false ∧
    competenciaTransitoriaDirectorioCAEDT8 ⟨90⟩ = "Directorio_CAE" ∧
    competenciaTransitoriaDirectorioCAEDT8 ⟨91⟩ = "Director_General_SENAE" ∧
    traspasoServidoresCAESinPerjuicioDT9 true = true ∧
    traspasoServidoresCAESinPerjuicioDT9 false = false ∧
    subrogacionInterinaGerenteCAEDT10 false = true ∧
    subrogacionInterinaGerenteCAEDT10 true = false ∧
    liquidacionStockCAEDT11 2 ⟨8⟩ ⟨21⟩ false false false false = "en_tramite_publicacion" ∧
    liquidacionStockCAEDT11 3 ⟨7⟩ ⟨21⟩ false false false false = "en_tramite_publicacion" ∧
    liquidacionStockCAEDT11 3 ⟨8⟩ ⟨20⟩ false false false false = "en_tramite_publicacion" ∧
    liquidacionStockCAEDT11 3 ⟨8⟩ ⟨21⟩ false false false false = "subasta_cuenta_unica_tesoro" ∧
    archivoOficioProcesoAduaneroDT12 2000 ⟨1000⟩ = true ∧
    archivoOficioProcesoAduaneroDT12 2001 ⟨1000⟩ = false ∧
    archivoOficioProcesoAduaneroDT12 2000 ⟨1001⟩ = false ∧
    aplicaReglamentoUltraactivoPereciblesDT13 true false = true ∧
    aplicaReglamentoUltraactivoPereciblesDT13 true true = false ∧
    trasladoAdministrativoValidoDT14 true true = true ∧
    trasladoAdministrativoValidoDT14 true false = false := by
  decide

example :
    contratoModificatorioEnPlazoDT15 ⟨90⟩ = true ∧
    contratoModificatorioEnPlazoDT15 ⟨91⟩ = false ∧
    reglamentoUVAEnPlazoDT16 ⟨90⟩ = true ∧
    reglamentoUVAEnPlazoDT16 ⟨91⟩ = false ∧
    plazoEnteCapacitacionValidoDT18 ⟨60⟩ ⟨18⟩ = true ∧
    plazoEnteCapacitacionValidoDT18 ⟨61⟩ ⟨18⟩ = false ∧
    plazoEnteCapacitacionValidoDT18 ⟨60⟩ ⟨19⟩ = false ∧
    montoComisionMantaDT19 ⟨10000⟩ true = 1000 ∧
    montoComisionMantaDT19 ⟨10000⟩ false = 0 ∧
    montoAutoridadPortuariaMantaDT19 ⟨10000⟩ true = 9000 ∧
    montoAutoridadPortuariaMantaDT19 ⟨10000⟩ false = 10000 ∧
    compensacionSalarioDignoCentavosDT20 ⟨45000⟩ ⟨50000⟩ = 5000 ∧
    compensacionSalarioDignoCentavosDT20 ⟨50000⟩ ⟨50000⟩ = 0 ∧
    enPlazoTierrasRurales2010DT21 2010 ⟨2010, 12, 31⟩ = true ∧
    enPlazoTierrasRurales2010DT21 2011 ⟨2010, 12, 31⟩ = false ∧
    enPlazoTierrasRurales2010DT21 2010 ⟨2011, 1, 1⟩ = false ∧
    transferenciaCOMEXIEnPlazoDT23 ⟨60⟩ false = true ∧
    transferenciaCOMEXIEnPlazoDT23 ⟨61⟩ false = false ∧
    transferenciaCalidadEnPlazoDT24 ⟨60⟩ false = true ∧
    transferenciaCalidadEnPlazoDT24 ⟨61⟩ false = false ∧
    aplicaEliminacionMultaSICEDT25 ⟨2010, 10, 30⟩ false false false false = true ∧
    aplicaEliminacionMultaSICEDT25 ⟨2010, 10, 31⟩ false false false false = false ∧
    aplicaEliminacionMultaSICEDT25 ⟨2010, 10, 30⟩ true false false false = false := by
  decide

end LeyesEc.Fase7B.NivelA.COPCI.Bloque03
