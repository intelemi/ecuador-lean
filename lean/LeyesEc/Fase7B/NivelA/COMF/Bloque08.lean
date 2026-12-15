import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COMF.Bloque08

Formalización granular integral de las 106 unidades del Bloque08 del
**Código Orgánico Monetario y Financiero (COMF)**, Libro II (Ley de Mercado de Valores)
(`codigo-organico-monetario-y-financiero`, Arts. 151–222.9, Disposiciones Generales 2ª–22ª,
Disposiciones Transitorias, Disposición Final y Transitorias de la Ley Reformatoria):
- Titularización: calificación de riesgo (≥ 1), agente pagador, prospecto, reglamento de gestión, tratamiento tributario, garantías soberanas y 5 modalidades (Arts. 151–159.2)
- Emisión de obligaciones: largo plazo (> 360 días) vs papel comercial (< 360 días), calificación, garantías general/específica/sindicada, representante de obligacionistas, asamblea (20 % convocatoria, 8 días, 50 % / 2/3 / unanimidad) y convertibilidad (Arts. 160–175)
- Calificadoras de riesgo y calificación de riesgo: capital 100 %, aviso (5 días), rotación (3 años), comité impar (≥ 3 titulares y 3 suplentes, aviso 2 días), tope de ingresos (25 %), inhabilidades (USD 13.144,50 / 5 % / USD 105.156 / 6 meses) y empresas vinculadas (> 50 % subsidiaria, 20–50 % afiliada) (Arts. 176–193)
- Auditoría externa: independencia (≤ 5 % capital, tope 20 % ingresos desde 2.º año), inhabilidades (USD 10.515,60 / 5 % / USD 39.433,50 / 1 año), archivo (7 años) y prohibición de asesoría (Arts. 195–202.1)
- Responsabilidad, infracciones, sanciones (6–12 / 13–208 / 209–418 SBU, 20 % / 50 %, 1 / 4 / 10 años), reincidencia (1 / 3 años), recurso de revisión (7 / 60 días), caducidad (7 años), prescripción (10 años) e intervención (Arts. 203–222.9)
- Tributación y disposiciones generales/transitorias: exención registro, aranceles (0,25 ‰ con tope USD 788,67; 0,5 % SBU / 20 SBU), sigilo bursátil, títulos ejecutivos, depósito transitorio (2 años) y plazos de transición (30 / 180 / 90 días).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COMF.Bloque08

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-monetario-y-financiero"
def codigoPadre : String := "COMF"
def bloqueId : String := "Bloque08"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "libro-ii-ley-de-mercado-de-valores-codif--art-151"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-152"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-157"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-158"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-159"
  , "art-159-innum-1"
  , "art-159-innum-2"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-160"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-161"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-162"
  , "art-162-innum-1"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-163"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-164"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-165"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-166"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-167"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-168"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-169"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-170"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-171"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-172"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-173"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-174"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-175"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-176"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-177"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-178"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-179"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-180"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-181"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-182"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-183"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-184"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-185"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-186"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-187"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-188"
  , "art-188-innum-1"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-189"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-190"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-191"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-192"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-193"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-195"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-196"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-197"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-198"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-199"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-200"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-202"
  , "art-202-innum-1"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-203"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-205"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-206"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-207"
  , "art-207-innum-1"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-208"
  , "art-208-innum-1"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-209"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-210"
  , "art-210-innum-1"
  , "art-210-innum-2"
  , "art-210-innum-3"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-212"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-216"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-218"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-219"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-220"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-221"
  , "libro-ii-ley-de-mercado-de-valores-codif--art-222"
  , "art-222-innum-1"
  , "art-222-innum-2"
  , "art-222-innum-3"
  , "art-222-innum-4"
  , "art-222-innum-5"
  , "art-222-innum-6"
  , "art-222-innum-7"
  , "art-222-innum-8"
  , "art-222-innum-9"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-segunda"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-tercera"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-cuarta"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-quinta"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-sexta"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-septima"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-octava"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-novena"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-primera"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-segunda"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-tercera"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-cuarta"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-quinta"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-sexta"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-septima"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-octava"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-novena"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-vigesima"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-vigesima-primera"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-vigesima-segunda"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-transitoria-primera"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-transitoria-segunda"
  , "libro-ii-ley-de-mercado-de-valores-codif--disposicion-final-unica"
  , "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-primera"
  , "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-segunda"
  , "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-tercera"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico del Bloque08
-- ============================================================================

inductive ClaseTitularizacionArt159_2 where
  | cartera
  | inmuebles
  | proyectosInmobiliarios
  | derechosExistentesFlujosFuturos
  | ventasFuturasEsperadas
  deriving DecidableEq, Repr, BEq

inductive TipoAcuerdoAsambleaObligacionistasArt168 where
  | reformaOrdinariaPropuestaEmisor
  | modificacionTasaPlazoGarantiaOModalidad
  deriving DecidableEq, Repr, BEq

inductive TipoValorCalificacionArt186 where
  | obligacionODeudaGeneral
  | titularizacion
  | papelComercialOGiroFinanciero
  | facturaComercialNegociable
  | tituloBceOMinFinanzas
  | accionOValorPatrimonial
  | cuotaFondoAdministrado
  deriving DecidableEq, Repr, BEq

inductive VinculoSocietarioArt193 where
  | subsidiaria
  | afiliada
  | sinVinculoDominio
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionLMVArt208 where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive TipoCirculacionValorDG11 where
  | nominativo
  | aLaOrden
  | alPortador
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes numéricas legales exactas del Bloque08
-- ============================================================================

def minCalificacionesTitularizacionArt151 : Nat := 1
def umbralDiasObligacionLargoPlazoArt160 : Dias := ⟨360⟩
def bpsConvocatoriaAsambleaObligacionistasArt169 : PuntosBase := ⟨2000⟩
def diasAnticipacionAsambleaObligacionistasArt170 : Dias := ⟨8⟩
def bpsQuorumPrimeraConvocatoriaObligacionistasArt170 : PuntosBase := ⟨5000⟩
def bpsMayoriaAbsolutaSustitucionRepArt170 : PuntosBase := ⟨5000⟩
def umbralDiasPapelComercialArt174 : Dias := ⟨360⟩

def bpsCapitalPagadoCalificadoraArt176 : PuntosBase := ⟨10000⟩
def terminoAvisoIncumplimientoCalificadoraArt176 : Dias := ⟨5⟩
def maxAniosConsecutivosCalificacionArt178 : Anios := ⟨3⟩
def minMiembrosComiteCalificacionArt180 : Nat := 3
def diasAvisoSesionCalificacionArt180 : Dias := ⟨2⟩
def bpsTopeIngresosClienteCalificadoraArt187 : PuntosBase := ⟨2500⟩

def umbralPersonaNaturalCalifCentavosArt190 : CentavosUSD := ⟨1314450⟩
def bpsUmbralActivoJuridicaCalifArt190 : PuntosBase := ⟨500⟩
def umbralPersonaJuridicaCalifCentavosArt190 : CentavosUSD := ⟨10515600⟩
def ventanaRelacionComercialCalifMesesArt190 : Meses := ⟨6⟩
def gradoConsanguinidadInhabilidadArt190 : Nat := 4
def gradoAfinidadInhabilidadArt190 : Nat := 2

def bpsUmbralSubsidiariaArt193 : PuntosBase := ⟨5000⟩
def bpsMinAfiliadaArt193 : PuntosBase := ⟨2000⟩

def bpsMaxParticipacionAuditoraEnAuditadaArt196 : PuntosBase := ⟨500⟩
def bpsTopeIngresosClienteAuditoraArt196 : PuntosBase := ⟨2000⟩
def anioInicioTopeIngresosAuditoraArt196 : Anios := ⟨2⟩

def umbralPersonaNaturalAuditCentavosArt197 : CentavosUSD := ⟨1051560⟩
def bpsUmbralActivoJuridicaAuditArt197 : PuntosBase := ⟨500⟩
def umbralPersonaJuridicaAuditCentavosArt197 : CentavosUSD := ⟨3943350⟩
def ventanaRelacionComercialAuditAniosArt197 : Anios := ⟨1⟩
def minAniosArchivoAuditoriaArt202 : Anios := ⟨7⟩

def minMultaLeveSBUArt208 : SBU := ⟨6⟩
def maxMultaLeveSBUArt208 : SBU := ⟨12⟩
def minMultaGraveSBUArt208 : SBU := ⟨13⟩
def maxMultaGraveSBUArt208 : SBU := ⟨208⟩
def bpsTopeTransaccionGraveArt208 : PuntosBase := ⟨2000⟩
def maxInhabilitacionGraveAniosArt208 : Anios := ⟨4⟩
def maxSuspensionGraveAniosArt208 : Anios := ⟨1⟩
def minMultaMuyGraveSBUArt208 : SBU := ⟨209⟩
def maxMultaMuyGraveSBUArt208 : SBU := ⟨418⟩
def bpsTopeTransaccionMuyGraveArt208 : PuntosBase := ⟨5000⟩
def maxInhabilitacionMuyGraveAniosArt208 : Anios := ⟨10⟩

def ventanaReincidenciaLeveAniosArt209 : Anios := ⟨1⟩
def ventanaReincidenciaGraveAniosArt209 : Anios := ⟨3⟩
def terminoRecursoRevisionDiasArt210 : Dias := ⟨7⟩
def plazoResolucionRevisionDiasArt210 : Dias := ⟨60⟩
def plazoCaducidadSancionAniosArt210_1 : Anios := ⟨7⟩
def plazoPrescripcionRespCivilAniosArt210_3 : Anios := ⟨10⟩

def porCienMilArancelRegistroArt221 : Nat := 25
def topeArancelRegistroCentavosArt221 : CentavosUSD := ⟨78867⟩
def gradoConsanguinidadRegistroArt222_2 : Nat := 2
def gradoAfinidadRegistroArt222_2 : Nat := 1

def bpsTopeArancelCesionIndividualDG20 : PuntosBase := ⟨50⟩
def topeArancelCesionMultipleSBUArtDG20 : SBU := ⟨20⟩
def minAniosDepositoTransitorioDT1 : Anios := ⟨2⟩
def anioAplicacionTopeAuditoraDT2 : Anios := ⟨2⟩
def bpsTopeIngresosAuditoraDT2 : PuntosBase := ⟨2000⟩
def anioAplicacionTopeCalificadoraDT2 : Anios := ⟨2⟩
def bpsTopeIngresosCalificadoraDT2 : PuntosBase := ⟨2500⟩
def plazoIntegracionJPRMFDiasLeySN_DT1 : Dias := ⟨30⟩
def plazoRatificacionNormasDiasLeySN_DT2 : Dias := ⟨180⟩
def plazoTransicionBolsaSADiasLeySN_DT3 : Dias := ⟨90⟩

-- ============================================================================
-- 3. Funciones ejecutables puras y totales por artículo
-- ============================================================================

/-- Art. 151 COMF Libro II: calificación obligatoria (≥ 1) por calificadora autorizada,
    sin ponderar solvencia de originador/agente, más calificación del originador en ventas futuras. -/
def calificacionRiesgoTitularizacionValidaArt151
    (numCalificaciones : Nat) (consideraSolvenciaOriginadorOAgente : Bool)
    (esVentasFuturasEsperadas tieneCalifOriginador : Bool) : Bool :=
  decide (numCalificaciones ≥ minCalificacionesTitularizacionArt151) &&
  !consideraSolvenciaOriginadorOAgente &&
  (!esVentasFuturasEsperadas || tieneCalifOriginador)

/-- Art. 152 COMF Libro II: designación de agente pagador autorizado y prohibición de que
    el agente pagador integre el comité de vigilancia. -/
def comiteYAgentePagadorTitularizacionValidosArt152
    (agentePagadorAutorizado agentePagadorEnComiteVigilancia : Bool) : Bool :=
  agentePagadorAutorizado && !agentePagadorEnComiteVigilancia

/-- Art. 157 COMF Libro II: aprobación previa del prospecto de oferta pública de
    titularización por parte de la SCVS. -/
def prospectoTitularizacionAprobadoArt157
    (aprobadoPorSCVS informacionCabalCondiciones : Bool) : Bool :=
  aprobadoPorSCVS && informacionCabalCondiciones

/-- Art. 158 COMF Libro II: contenido mínimo obligatorio del reglamento de gestión de
    cada proceso de titularización. -/
def reglamentoGestionTitularizacionCompletoArt158
    (regulaFlujosYRemanentes regulaRedencionYPuntoEquilibrio : Bool) : Bool :=
  regulaFlujosYRemanentes && regulaRedencionYPuntoEquilibrio

/-- Art. 159 COMF Libro II: exención tributaria de transferencia y restitución por falta
    de equilibrio, frente a tributación ordinaria sobre ingresos del patrimonio exclusivo. -/
def regimenTributarioTitularizacionArt159
    (esTransferenciaORestitucionTitularizacion esIngresoPatrimonioExclusivo : Bool) : (Bool × Bool) :=
  (esTransferenciaORestitucionTitularizacion, esIngresoPatrimonioExclusivo)

/-- Art. 159.1 COMF Libro II: requisitos especiales del agente de manejo y opción de
    garantía soberana subsidiaria cuando el originador es del sector público o empresa pública. -/
def normasEspecialesAgenteManejoArt159_1
    (modelosVerificados activosLibresGravamenes : Bool)
    (originadorPublico tieneGarantiaSoberana tieneMecanismoGarantiaOrdinario : Bool) : Bool :=
  modelosVerificados && activosLibresGravamenes &&
  (tieneMecanismoGarantiaOrdinario || (originadorPublico && tieneGarantiaSoberana))

/-- Art. 159.2 COMF Libro II: cinco clases de titularización, prohibición de subsumir
    cartera/inmuebles/proyectos bajo flujos futuros, y doble respaldo en ventas futuras. -/
def modalidadTitularizacionValidaArt159_2
    (clase : ClaseTitularizacionArt159_2)
    (esActivoCarteraInmuebleOProyecto garantiaSolidariaYEspecifica : Bool) : Bool :=
  match clase with
  | .derechosExistentesFlujosFuturos => !esActivoCarteraInmuebleOProyecto
  | .ventasFuturasEsperadas => garantiaSolidariaYEspecifica
  | _ => true

/-- Art. 160 COMF Libro II: escritura pública de emisión y calificación de obligaciones
    de largo plazo cuando su plazo exceda de 360 días. -/
def emisionObligacionesValidaYPlazoArt160
    (porEscrituraPublica : Bool) (plazoDias : Dias) : (Bool × Bool) :=
  (porEscrituraPublica, decide (plazoDias.valor > umbralDiasObligacionLargoPlazoArt160.valor))

/-- Art. 161 COMF Libro II: calificación de riesgo obligatoria y mantenida actualizada
    durante toda la vigencia de la emisión de obligaciones. -/
def calificacionRiesgoObligacionVigenteArt161
    (calificadoraInscritaCatastro calificacionActualizada : Bool) : Bool :=
  calificadoraInscritaCatastro && calificacionActualizada

/-- Art. 162 COMF Libro II: respaldo obligatorio con garantía general sobre activos no
    gravados y admisibilidad de garantías específicas válidas. -/
def garantiaEmisionObligacionesValidaArt162
    (tieneGarantiaGeneralActivosNoGravados tieneGarantiaEspecifica garantiaEspecificaValida : Bool) : Bool :=
  tieneGarantiaGeneralActivosNoGravados && (!tieneGarantiaEspecifica || garantiaEspecificaValida)

/-- Art. 162.1 COMF Libro II: obligaciones sindicadas exigen garantía general y específica
    solidaria y prohíben absolutamente su convertibilidad en acciones. -/
def emisionObligacionesSindicadasValidaArt162_1
    (garantiaGeneralYESpecificaSolidaria esConvertibleEnAcciones : Bool) : Bool :=
  garantiaGeneralYESpecificaSolidaria && !esConvertibleEnAcciones

/-- Art. 163 COMF Libro II: disposición parcial proporcional o sustitución de garantías
    con aceptación del representante de obligacionistas y SCVS e inscripción en Catastro. -/
def disposicionOSustitucionGarantiaArt163
    (autorizacionRepresentante aceptacionSCVSInscritaCatastro : Bool) : Bool :=
  autorizacionRepresentante && aceptacionSCVSInscritaCatastro

/-- Art. 164 COMF Libro II: resolución de junta, menciones mínimas, aprobación SCVS y reglas
    especiales para sucursales extranjeras (solo garantía específica, plazo ≤ domiciliación). -/
def contratoYAutorizacionObligacionesArt164
    (resolucionJuntaYMenciones prospectoAprobadoSCVS esSucursalExtranjera
     soloGarantiaEspecifica plazoDentroDomiciliacion apoderadoSolidarioDomiciliado : Bool) : Bool :=
  resolucionJuntaYMenciones && prospectoAprobadoSCVS &&
  (!esSucursalExtranjera ||
    (soloGarantiaEspecifica && plazoDentroDomiciliacion && apoderadoSolidarioDomiciliado))

/-- Art. 165 COMF Libro II: representante de obligacionistas sin vínculo alguno con
    emisor, asesor, agente pagador, garante ni compañías relacionadas. -/
def representanteObligacionistasIdoneoArt165
    (esPersonaJuridicaEspecializada repLegalSolidario tieneVinculoConEmisorOGarante : Bool) : Bool :=
  esPersonaJuridicaEspecializada && repLegalSolidario && !tieneVinculoConEmisorOGarante

/-- Art. 166 COMF Libro II: obligación del emisor de entregar información pública periódica
    al representante y notificar inmediatamente todo incumplimiento contractual. -/
def deberInformacionARepresentanteArt166
    (entregaInfoPublicaPeriodica informaIncumplimientoInmediato : Bool) : Bool :=
  entregaInfoPublicaPeriodica && informaIncumplimientoInmediato

/-- Art. 167 COMF Libro II: cumplimiento de los deberes especiales de verificación, informe
    y vigilancia de pago equitativo del representante de obligacionistas. -/
def cumpleDeberesRepresentanteObligacionistasArt167
    (verificaCumplimientoYUsoFondos velaPagoEquitativoEInforma : Bool) : Bool :=
  verificaCumplimientoYUsoFondos && velaPagoEquitativoEInforma

/-- Art. 168 COMF Libro II: mayorías en asamblea de obligacionistas (2/3 para reformas
    ordinarias; unanimidad para tasa, plazo, amortización, intereses, garantías o pago). -/
def acuerdoAsambleaObligacionistasValidoArt168
    (tipo : TipoAcuerdoAsambleaObligacionistasArt168)
    (votosAFavor totalVotosEmitidos totalObligacionesClase : Nat) : Bool :=
  if totalObligacionesClase == 0 || totalVotosEmitidos == 0 then false
  else match tipo with
    | .reformaOrdinariaPropuestaEmisor =>
      decide (votosAFavor * 3 ≥ totalVotosEmitidos * 2)
    | .modificacionTasaPlazoGarantiaOModalidad =>
      decide (votosAFavor == totalObligacionesClase)

/-- Art. 169 COMF Libro II: legitimación para convocar asamblea por representante, emisor,
    SCVS o obligacionistas que reúnan al menos el 20 % del valor nominal en circulación. -/
def legitimadoConvocarAsambleaObligacionistasArt169
    (esRepOEmisorOSCVS : Bool) (bpsSolicitantes : PuntosBase) : Bool :=
  esRepOEmisorOSCVS ||
  decide (bpsSolicitantes.valor ≥ bpsConvocatoriaAsambleaObligacionistasArt169.valor)

/-- Art. 170 COMF Libro II: aviso de 8 días en web SCVS, quórum 1ra convocatoria ≥ 50 %
    (mayoría simple), 2da convocatoria 2/3 presentes y sustitución de rep > 50 % total. -/
def asambleaObligacionistasValidaArt170
    (diasAnticipacion : Dias) (primeraConvocatoria : Bool)
    (obligacionesPresentes obligacionesAFavor totalCirculacion : Nat)
    (resuelveSustitucionRep : Bool) : Bool :=
  let avisoOk := decide (diasAnticipacion.valor ≥ diasAnticipacionAsambleaObligacionistasArt170.valor)
  let quorumOk :=
    if totalCirculacion == 0 then false
    else if resuelveSustitucionRep then
      decide (obligacionesAFavor > aplicarPuntosBase totalCirculacion bpsMayoriaAbsolutaSustitucionRepArt170)
    else if primeraConvocatoria then
      decide (obligacionesPresentes ≥ aplicarPuntosBase totalCirculacion bpsQuorumPrimeraConvocatoriaObligacionistasArt170) &&
      decide (obligacionesAFavor * 2 > obligacionesPresentes)
    else
      decide (obligacionesPresentes > 0) &&
      decide (obligacionesAFavor * 3 ≥ obligacionesPresentes * 2)
  avisoOk && quorumOk

/-- Art. 171 COMF Libro II: emisión de obligaciones convertibles por S.A. con aumento de
    capital implícito y derecho preferente de accionistas y tenedores anteriores. -/
def emisionObligacionesConvertiblesValidaArt171
    (esSociedadAnonima aumentoCapitalImplicito respetaPreferenciaAccionistasYTenedores : Bool) : Bool :=
  esSociedadAnonima && aumentoCapitalImplicito && respetaPreferenciaAccionistasYTenedores

/-- Art. 172 COMF Libro II: efectos inmediatos de la conversión por comunicación escrita y
    registro contable y accionario con reporte periódico a SCVS. -/
def conversionObligacionEnAccionValidaArt172
    (comunicacionEscrita reducePasivoYAumentaCapital inscritoLibroAccionistas : Bool) : Bool :=
  comunicacionEscrita && reducePasivoYAumentaCapital && inscritoLibroAccionistas

/-- Art. 173 COMF Libro II: inmutabilidad del factor de conversión salvo aceptación unánime
    de los obligacionistas de la clase afectada y del emisor. -/
def modificacionFactorConversionValidaArt173
    (constaEnEscritura unanimidadObligacionistasClase aceptacionEmisor : Bool) : Bool :=
  constaEnEscritura && unanimidadObligacionistasClase && aceptacionEmisor

/-- Art. 174 COMF Libro II: papel comercial con plazo estrictamente inferior a 360 días,
    garantía general, circular con certificación juramentada y calificación de riesgo. -/
def papelComercialValidoArt174
    (inscritoCatastro garantiaGeneral : Bool) (plazoDias : Dias)
    (circularConCertificacionJuramentada tieneCalificacionRiesgo : Bool) : Bool :=
  inscritoCatastro && garantiaGeneral &&
  decide (plazoDias.valor < umbralDiasPapelComercialArt174.valor) &&
  circularConCertificacionJuramentada && tieneCalificacionRiesgo

/-- Art. 175 COMF Libro II: pago íntegro de las obligaciones como requisito para que SCVS
    autorice el levantamiento de garantías reales. -/
def levantamientoGarantiaObligacionesProcedeArt175
    (pagoTotalDemostradoAnteSCVS : Bool) : Bool :=
  pagoTotalDemostradoAnteSCVS

/-- Art. 176 COMF Libro II: constitución de calificadoras (S.A. o Cía. Ltda.), capital
    100 % en numerario y aviso de incumplimiento reglamentario dentro de 5 días. -/
def calificadoraRiesgoValidaYEnTerminoArt176
    (esSAoCiaLtda : Bool) (bpsCapitalPagadoNumerario : PuntosBase)
    (huboIncumplimiento : Bool) (diasAviso : Dias) : Bool :=
  esSAoCiaLtda &&
  decide (bpsCapitalPagadoNumerario.valor ≥ bpsCapitalPagadoCalificadoraArt176.valor) &&
  (!huboIncumplimiento || decide (diasAviso.valor ≤ terminoAvisoIncumplimientoCalificadoraArt176.valor))

/-- Art. 177 COMF Libro II: obligatoriedad de evaluación de riesgos específicos (operativos,
    tecnológicos, gestión) para autorización y operación de AFF, casas y bolsas de valores. -/
def evaluacionRiesgoEspecificoValidaArt177
    (esEntidadSujeta evaluacionRiesgosEspecificosRealizada : Bool) : Bool :=
  !esEntidadSujeta || evaluacionRiesgosEspecificosRealizada

/-- Art. 178 COMF Libro II: prohibiciones de asesoría/estructuración/participación y límite
    de hasta 3 años consecutivos calificando al mismo sujeto. -/
def actuacionCalificadoraPermitidaArt178
    (daAsesoriaOEstructura esSocioEntidadRegulada : Bool)
    (aniosConsecutivosMismoSujeto : Anios) : Bool :=
  !daAsesoriaOEstructura && !esSocioEntidadRegulada &&
  decide (aniosConsecutivosMismoSujeto.valor ≤ maxAniosConsecutivosCalificacionArt178.valor)

/-- Art. 179 COMF Libro II: prohibición absoluta a instituciones financieras, entidades
    reguladas por LMV o vinculadas de poseer capital en calificadoras de riesgo. -/
def participacionEnCalificadoraPermitidaArt179
    (esInstitucionFinancieraOReguladaLMVOVinculada : Bool) : Bool :=
  !esInstitucionFinancieraOReguladaLMVOVinculada

/-- Art. 180 COMF Libro II: comité de calificación con al menos 3 miembros titulares y 3
    suplentes en número impar, y aviso previo de 2 días hábiles a SCVS antes de sesionar. -/
def comiteYSesionCalificacionValidosArt180
    (numTitulares numSuplentes : Nat) (diasAnticipacionAvisoSCVS : Dias) : Bool :=
  decide (numTitulares ≥ minMiembrosComiteCalificacionArt180) &&
  decide (numSuplentes ≥ minMiembrosComiteCalificacionArt180) &&
  decide (numTitulares % 2 == 1) &&
  decide (diasAnticipacionAvisoSCVS.valor ≥ diasAvisoSesionCalificacionArt180.valor)

/-- Art. 181 COMF Libro II: reserva de información no pública recibida por calificadoras,
    actualización periódica hasta redención y facultad de SCVS de designar calificador adicional. -/
def revisionYReservaCalificacionArt181
    (mantieneReservaNoPublica actualizadaHastaRedencion : Bool) : Bool :=
  mantieneReservaNoPublica && actualizadaHastaRedencion

/-- Art. 182 COMF Libro II: publicidad obligatoria de las calificaciones de riesgo conforme
    a la forma y periodicidad determinadas por la Junta. -/
def publicidadCalificacionRiesgoValidaArt182
    (publicadaConformeJunta : Bool) : Bool :=
  publicadaConformeJunta

/-- Art. 183 COMF Libro II: inscripción en Catastro Público y exigencia de resolución
    fundamentada de SCVS para suspender o cancelar una calificadora. -/
def controlCalificadoraSCVSValidoArt183
    (inscritaCatastro esSuspensionOCancelacion resolucionFundamentada : Bool) : Bool :=
  inscritaCatastro && (!esSuspensionOCancelacion || resolucionFundamentada)

/-- Art. 186 COMF Libro II: obligatoriedad de calificación de riesgo según tipo de valor
    (exime facturas, BCE/MinFinanzas, acciones y fondos administrados salvo orden fundada). -/
def requiereCalificacionRiesgoValorArt186
    (tipo : TipoValorCalificacionArt186) (ordenadaPorJuntaConCausa : Bool) : Bool :=
  match tipo with
  | .obligacionODeudaGeneral => true
  | .titularizacion => true
  | .papelComercialOGiroFinanciero => true
  | .facturaComercialNegociable => false
  | .tituloBceOMinFinanzas => false
  | .accionOValorPatrimonial => ordenadaPorJuntaConCausa
  | .cuotaFondoAdministrado => false

/-- Art. 187 COMF Libro II: tope del 25 % de ingresos anuales provenientes de un mismo
    cliente o vinculadas, y publicación previa en web SCVS antes de negociación. -/
def ingresosYPublicacionCalificadoraValidosArt187
    (ingresosCliente ingresosTotales : CentavosUSD) (publicadaEnWebSCVSPrevioNegociacion : Bool) : Bool :=
  decide (ingresosCliente.valor ≤ aplicarPuntosBase ingresosTotales.valor bpsTopeIngresosClienteCalificadoraArt187) &&
  publicadaEnWebSCVSPrevioNegociacion

/-- Art. 188 COMF Libro II: inscripción previa en Catastro de metodologías y prohibición
    de ponderar solvencia de originador o agente en procesos de titularización. -/
def metodologiaCalificacionValidaArt188
    (metodologiaInscritaCatastro esTitularizacion consideraSolvenciaOriginadorOAgente : Bool) : Bool :=
  metodologiaInscritaCatastro && (!esTitularizacion || !consideraSolvenciaOriginadorOAgente)

/-- Art. 188.1 COMF Libro II: responsabilidad solidaria de miembros del comité y personal
    técnico junto con la calificadora por daños derivados de su actuación. -/
def responsabilidadSolidariaComiteCalifArt188_1
    (participoEnProcesoCalificacion : Bool) : Bool :=
  participoEnProcesoCalificacion

/-- Art. 189 COMF Libro II: suspensión de revisión de calificación únicamente por retiro de
    circulación o cancelación en Catastro con notificación previa. -/
def suspensionRevisionCalificacionPermitidaArt189
    (retiradosCirculacionOCanceladosCatastro notificacionPreviaAutoridades : Bool) : Bool :=
  retiradosCirculacionOCanceladosCatastro && notificacionPreviaAutoridades

/-- Art. 190 COMF Libro II: inhabilidades para calificar riesgo por tenencia de valores
    (> USD 13.144,50 natural; > 5 % activo o > USD 105.156 jurídica), relación en 6 meses o parentesco. -/
def habilitadoParaCalificarRiesgoArt190
    (impedimentoReguladorOEmpleado : Bool)
    (tenenciaNatural : CentavosUSD)
    (tenenciaJuridica activoCirculanteEmisor : CentavosUSD)
    (tuvoRelacionSignificativa : Bool) (mesesDesdeRelacion : Meses)
    (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  let sinImpedimentoSubjetivo := !impedimentoReguladorOEmpleado
  let naturalOk := decide (tenenciaNatural.valor ≤ umbralPersonaNaturalCalifCentavosArt190.valor)
  let tope5PorCiento := aplicarPuntosBase activoCirculanteEmisor.valor bpsUmbralActivoJuridicaCalifArt190
  let juridicaOk :=
    decide (tenenciaJuridica.valor ≤ tope5PorCiento) &&
    decide (tenenciaJuridica.valor ≤ umbralPersonaJuridicaCalifCentavosArt190.valor)
  let relacionOk := !tuvoRelacionSignificativa ||
    decide (mesesDesdeRelacion.valor > ventanaRelacionComercialCalifMesesArt190.valor)
  let parentescoOk :=
    (gradoConsanguinidad == 0 || decide (gradoConsanguinidad > gradoConsanguinidadInhabilidadArt190)) &&
    (gradoAfinidad == 0 || decide (gradoAfinidad > gradoAfinidadInhabilidadArt190))
  sinImpedimentoSubjetivo && naturalOk && juridicaOk && relacionOk && parentescoOk

/-- Art. 193 COMF Libro II: clasificación de vínculo societario según porcentaje de capital
    (> 50 % subsidiaria; 20 %–50 % sin control afiliada; o influencia de gestión). -/
def clasificarVinculoSocietarioArt193
    (bpsParticipacion : PuntosBase) (ejerceControl influenciaGestion : Bool) : VinculoSocietarioArt193 :=
  if bpsParticipacion.valor > bpsUmbralSubsidiariaArt193.valor then .subsidiaria
  else if (!ejerceControl && bpsParticipacion.valor ≥ bpsMinAfiliadaArt193.valor &&
      bpsParticipacion.valor ≤ bpsUmbralSubsidiariaArt193.valor) || influenciaGestion then .afiliada
  else .sinVinculoDominio

/-- Art. 195 COMF Libro II: inscripción obligatoria de firmas auditoras externas en el
    Catastro Público del Mercado de Valores y sujeción a revisión de papeles de trabajo. -/
def auditoriaExternaHabilitadaArt195
    (inscritaEnCatastro facilitaRevisionPapelesSCVS : Bool) : Bool :=
  inscritaEnCatastro && facilitaRevisionPapelesSCVS

/-- Art. 196 COMF Libro II: independencia patrimonial (≤ 5 % capital de auditada) y tope de
    ingresos de un mismo cliente (≤ 20 % anual desde el 2.º año de inscripción). -/
def independenciaYTopeIngresosAuditoraArt196
    (bpsParticipacionEnAuditada : PuntosBase) (anioDesdeInscripcion : Anios)
    (ingresosCliente ingresosTotales : CentavosUSD) : Bool :=
  let indepOk := decide (bpsParticipacionEnAuditada.valor ≤ bpsMaxParticipacionAuditoraEnAuditadaArt196.valor)
  let ingresosOk :=
    if anioDesdeInscripcion.valor < anioInicioTopeIngresosAuditoraArt196.valor then true
    else decide (ingresosCliente.valor ≤ aplicarPuntosBase ingresosTotales.valor bpsTopeIngresosClienteAuditoraArt196)
  indepOk && ingresosOk

/-- Art. 197 COMF Libro II: inhabilidades para auditoría externa por tenencia de valores
    (> USD 10.515,60 natural; > max(5 % activo corriente, USD 39.433,50) jurídica), relación 1 año o parentesco. -/
def habilitadoParaAuditoriaExternaArt197
    (impedimentoReguladorOVinculado : Bool)
    (tenenciaNatural : CentavosUSD)
    (tenenciaJuridica activoCorrienteEmisor : CentavosUSD)
    (tuvoRelacionSignificativaUltimoAnio : Bool) (aniosDesdeRelacion : Anios)
    (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  let subjOk := !impedimentoReguladorOVinculado
  let natOk := decide (tenenciaNatural.valor ≤ umbralPersonaNaturalAuditCentavosArt197.valor)
  let umbralJuridica := max
    (aplicarPuntosBase activoCorrienteEmisor.valor bpsUmbralActivoJuridicaAuditArt197)
    umbralPersonaJuridicaAuditCentavosArt197.valor
  let jurOk := decide (tenenciaJuridica.valor ≤ umbralJuridica)
  let relOk := !tuvoRelacionSignificativaUltimoAnio ||
    decide (aniosDesdeRelacion.valor ≥ ventanaRelacionComercialAuditAniosArt197.valor)
  let parOk :=
    (gradoConsanguinidad == 0 || decide (gradoConsanguinidad > gradoConsanguinidadInhabilidadArt190)) &&
    (gradoAfinidad == 0 || decide (gradoAfinidad > gradoAfinidadInhabilidadArt190))
  subjOk && natOk && jurOk && relOk && parOk

/-- Art. 199 COMF Libro II: facultad de examen de libros e inclusive de subsidiarias y
    obligación de enviar el informe completo de auditoría y dictámenes al Catastro. -/
def accesoYRemisionInformeAuditoriaArt199
    (accesoCompletoYSubsidiarias informeYDictamenesEnviadosCatastro : Bool) : Bool :=
  accesoCompletoYSubsidiarias && informeYDictamenesEnviadosCatastro

/-- Art. 200 COMF Libro II: reserva previa a la entrega formal sin infringir sigilo bancario
    o bursátil y ejecución in situ en oficinas de la auditada sin condicionamientos. -/
def reservaYEjecucionAuditoriaEnSitioArt200
    (difundidaATercerosAntesEntrega revisadaEnOficinasSinTrabas : Bool) : Bool :=
  !difundidaATercerosAntesEntrega && revisadaEnOficinasSinTrabas

/-- Art. 202 COMF Libro II: conservación de antecedentes de auditoría por al menos 7 años
    desde la fecha del dictamen y veracidad de opiniones. -/
def deberesYArchivoAuditoriaExternaArt202
    (cumpleNormasYVeracidad : Bool) (aniosConservacionAntecedentes : Anios) : Bool :=
  cumpleNormasYVeracidad &&
  decide (aniosConservacionAntecedentes.valor ≥ minAniosArchivoAuditoriaArt202.valor)

/-- Art. 202.1 COMF Libro II: prohibición a auditoras externas y sus socios de prestar
    asesoría a compañías que auditen, limitándose a opinar sobre operaciones ya realizadas. -/
def asesoriaPorAuditorExternoPermitidaArt202_1
    (auditaALaCompania soloOpinaSobreOperacionesRealizadas : Bool) : Bool :=
  !auditaALaCompania && soloOpinaSobreOperacionesRealizadas

/-- Art. 205 COMF Libro II: responsabilidad civil solidaria por daños a terceros y derecho
    de repetición institucional contra funcionarios directamente responsables. -/
def responsabilidadCivilSolidariaMercadoArt205
    (infraccionCausoDanioATerceros : Bool) : Bool :=
  infraccionCausoDanioATerceros

/-- Art. 206 COMF Libro II: calificación general de transgresiones a la LMV, reglamentos
    y estatutos como infracciones administrativas sancionables por la SCVS. -/
def infraccionAdministrativaSancionableSCVSArt206
    (transgredeLeyReglamentoOEstatuto : Bool) : Bool :=
  transgredeLeyReglamentoOEstatuto

/-- Art. 207 COMF Libro II: verificación de tipicidad dentro de las 29 causales específicas
    de infracción administrativa del mercado de valores. -/
def esInfraccionAdministrativaCatalogadaArt207 (numCausal : Nat) : Bool :=
  decide (numCausal ≥ 1) && decide (numCausal ≤ 29)

/-- Art. 208 COMF Libro II: validez de rangos sancionatorios en SBU, porcentajes sobre
    transacción, años de inhabilitación y suspensión según gravedad (leve, grave, muy grave). -/
def sancionAdministrativaValidaArt208
    (gravedad : GravedadInfraccionLMVArt208)
    (multaSBU : SBU) (esRelacionadaATransaccion : Bool)
    (multaCentavos valorTransaccionCentavos : CentavosUSD)
    (aniosInhabilitacion aniosSuspension : Anios) : Bool :=
  match gravedad with
  | .leve =>
    decide (multaSBU.cantidad ≥ minMultaLeveSBUArt208.cantidad) &&
    decide (multaSBU.cantidad ≤ maxMultaLeveSBUArt208.cantidad) &&
    decide (aniosInhabilitacion.valor == 0) &&
    decide (aniosSuspension.valor == 0)
  | .grave =>
    let multaOk :=
      decide (multaSBU.cantidad ≥ minMultaGraveSBUArt208.cantidad) &&
      decide (multaSBU.cantidad ≤ maxMultaGraveSBUArt208.cantidad) &&
      (!esRelacionadaATransaccion ||
        decide (multaCentavos.valor ≤ aplicarPuntosBase valorTransaccionCentavos.valor bpsTopeTransaccionGraveArt208))
    multaOk &&
    decide (aniosInhabilitacion.valor ≤ maxInhabilitacionGraveAniosArt208.valor) &&
    decide (aniosSuspension.valor ≤ maxSuspensionGraveAniosArt208.valor)
  | .muyGrave =>
    let multaOk :=
      decide (multaSBU.cantidad ≥ minMultaMuyGraveSBUArt208.cantidad) &&
      decide (multaSBU.cantidad ≤ maxMultaMuyGraveSBUArt208.cantidad) &&
      (!esRelacionadaATransaccion ||
        decide (multaCentavos.valor ≤ aplicarPuntosBase valorTransaccionCentavos.valor bpsTopeTransaccionMuyGraveArt208))
    multaOk &&
    decide (aniosInhabilitacion.valor ≤ maxInhabilitacionMuyGraveAniosArt208.valor)

/-- Art. 208.1 COMF Libro II: sanciones por deficiencias en auditoría y mandato de cambio
    obligatorio de firma auditora ante suspensión o descalificación. -/
def sancionAuditoraYCambioFirmaArt208_1
    (nivelDeficiencia : Nat) (ordenaCambioFirma : Bool) : Bool :=
  if nivelDeficiencia == 1 then true
  else if nivelDeficiencia == 2 || nivelDeficiencia == 3 then ordenaCambioFirma
  else false

/-- Art. 209 COMF Libro II: escalamiento de gravedad por reincidencia (leve en 1 año → grave;
    grave en 3 años → muy grave; muy grave → cancelación de inscripción en Catastro). -/
def efectoReincidenciaInfraccionArt209
    (gravedadPrevia : GravedadInfraccionLMVArt208)
    (mismoInfractorMismaNormaMismaGravedad : Bool) (aniosEntreInfracciones : Anios) : String :=
  if !mismoInfractorMismaNormaMismaGravedad then "sin_reincidencia"
  else match gravedadPrevia with
    | .leve =>
      if aniosEntreInfracciones.valor ≤ ventanaReincidenciaLeveAniosArt209.valor then "escala_a_grave"
      else "fuera_de_ventana"
    | .grave =>
      if aniosEntreInfracciones.valor ≤ ventanaReincidenciaGraveAniosArt209.valor then "escala_a_muy_grave"
      else "fuera_de_ventana"
    | .muyGrave => "cancelacion_catastro"

/-- Art. 210 COMF Libro II: recurso de revisión en 7 días (sin efecto suspensivo) y
    resolución motivada en 60 días bajo silencio administrativo positivo. -/
def recursoRevisionYResolucionArt210
    (diasInterposicion diasParaResolver : Dias) : (Bool × Bool) :=
  let interpuestoEnTermino := decide (diasInterposicion.valor ≤ terminoRecursoRevisionDiasArt210.valor)
  let aceptadoPorSilencio := interpuestoEnTermino &&
    decide (diasParaResolver.valor > plazoResolucionRevisionDiasArt210.valor)
  (interpuestoEnTermino, aceptadoPorSilencio)

/-- Art. 210.1 COMF Libro II: caducidad de la facultad sancionadora de la SCVS en 7 años
    contados desde la fecha de comisión de la infracción. -/
def potestadSancionadoraCaducadaArt210_1 (aniosDesdeInfraccion : Anios) : Bool :=
  decide (aniosDesdeInfraccion.valor ≥ plazoCaducidadSancionAniosArt210_1.valor)

/-- Art. 210.2 COMF Libro II: declaratoria de caducidad de oficio o a petición de parte por
    el Superintendente de Compañías o Tribunales de lo Contencioso Administrativo. -/
def declaratoriaCaducidadProcedeArt210_2
    (caducidadConfigurada deOficioOPeticionParte : Bool) : Bool :=
  caducidadConfigurada && deOficioOPeticionParte

/-- Art. 210.3 COMF Libro II: prescripción de obligaciones nacidas en responsabilidades
    civiles culposas en 10 años desde su ejecutoria. -/
def responsabilidadCivilPrescritaArt210_3 (aniosDesdeEjecutoria : Anios) : Bool :=
  decide (aniosDesdeEjecutoria.valor ≥ plazoPrescripcionRespCivilAniosArt210_3.valor)

/-- Art. 212 COMF Libro II: obligación inmediata de la SCVS o Junta de poner en
    conocimiento de la autoridad penal cualquier indicio de delito detectado. -/
def debeRemitirIndicioPenalArt212 (indicioDelitoDetectado : Bool) : Bool :=
  indicioDelitoDetectado

/-- Art. 216 COMF Libro II: presunción de quiebra fraudulenta del intermediario cuyas
    pérdidas por cuenta propia impidan cumplir obligaciones por cuenta de comitentes. -/
def presumeQuiebraFraudulentaIntermediarioArt216
    (quiebraPorCuentaPropia impideCumplirAComitentes : Bool) : Bool :=
  quiebraPorCuentaPropia && impideCumplirAComitentes

/-- Art. 218 COMF Libro II: afectación exclusiva de multas recaudadas al fondo de
    promoción del mercado de valores y capacitación técnica. -/
def destinoMultasFondoPromocionArt218 (ingresadoAFondoPromocionYCapacitacion : Bool) : Bool :=
  ingresadoAFondoPromocionYCapacitacion

/-- Art. 219 COMF Libro II: exoneración de impuesto a la renta sobre ganancias o utilidades
    distribuidas por fondos de inversión a sus partícipes. -/
def distribucionFondoExentaImpuestoRentaArt219
    (esGananciaDistribuidaAParticipe : Bool) : Bool :=
  esGananciaDistribuidaAParticipe

/-- Art. 220 COMF Libro II: exención del impuesto de registro y sus adicionales para las
    inscripciones de actos contemplados en la LMV incluyendo garantías. -/
def exencionImpuestoRegistroLMVArt220 (esActoOConstitucionGarantiaLMV : Bool) : Bool :=
  esActoOConstitucionGarantiaLMV

/-- Art. 221 COMF Libro II: cálculo del arancel máximo de registradores mercantiles y de
    la propiedad (0,25 ‰ de la cuantía con tope absoluto de USD 788,67). -/
def arancelMaximoRegistroLMVArt221 (cuantiaActoCentavos : CentavosUSD) : CentavosUSD :=
  let proporcional := (cuantiaActoCentavos.valor * porCienMilArancelRegistroArt221) / 100000
  ⟨min proporcional topeArancelRegistroCentavosArt221.valor⟩

/-- Art. 221 COMF Libro II: verificación de cobro dentro del límite legal bajo sanción de
    destitución del registrador infractor. -/
def arancelRegistroEnTopeArt221 (cobroCentavos cuantiaActoCentavos : CentavosUSD) : Bool :=
  decide (cobroCentavos.valor ≤ (arancelMaximoRegistroLMVArt221 cuantiaActoCentavos).valor)

/-- Art. 222 COMF Libro II: inscripción obligatoria de emisiones en el Catastro Público con
    derechos fijados mediante resolución general de la Junta. -/
def inscripcionEmisionCatastroArt222
    (inscritaEnCatastro derechosPagadosConformeJunta : Bool) : Bool :=
  inscritaEnCatastro && derechosPagadosConformeJunta

/-- Art. 222.2 COMF Libro II: cumplimiento de deberes frente a conflictos de interés,
    incluyendo registro de parientes hasta 2.º grado de consanguinidad y 1.º de afinidad. -/
def cumpleDeberesConflictoInteresArt222_2
    (tratoJustoOAbstencion advierteYEvitaFrontRunning : Bool)
    (gradoConsanguinidadRegistrado gradoAfinidadRegistrado : Nat) : Bool :=
  tratoJustoOAbstencion && advierteYEvitaFrontRunning &&
  decide (gradoConsanguinidadRegistrado ≥ gradoConsanguinidadRegistroArt222_2) &&
  decide (gradoAfinidadRegistrado ≥ gradoAfinidadRegistroArt222_2)

/-- Art. 222.3 COMF Libro II: prohibición de desempeño simultáneo en entidades del grupo
    económico o participantes del mercado e independencia física y operativa total. -/
def directivoEInfraestructuraSinConflictoGrupoArt222_3
    (ejerceEnOtraEntidadGrupoOParticipante exentoPorLey independenciaTotalGrupo : Bool) : Bool :=
  (!ejerceEnOtraEntidadGrupoOParticipante || exentoPorLey) && independenciaTotalGrupo

/-- Art. 222.4 COMF Libro II: revelación inmediata por escrito a SCVS, bolsas y clientes
    al detectar cualquier conflicto o indicio de conflicto de interés. -/
def revelacionConflictoInteresValidaArt222_4
    (revelacionInmediataEscrita : Bool) : Bool :=
  revelacionInmediataEscrita

/-- Art. 222.5 COMF Libro II: suspensión obligatoria de actos alterables al existir
    presunción de conflicto de interés y notificación a SCVS y contrapartes. -/
def suspensionActoPresuntoConflictoArt222_5
    (presuncionConflicto actosSuspendidosYComunicados : Bool) : Bool :=
  !presuncionConflicto || actosSuspendidosYComunicados

/-- Art. 222.6 COMF Libro II: previsión obligatoria en normas internas o de autorregulación
    de procedimientos para prevenir y resolver conflictos de interés. -/
def procedimientoInternoConflictosArt222_6 (previstoEnNormaInterna : Bool) : Bool :=
  previstoEnNormaInterna

/-- Art. 222.7 COMF Libro II: procedencia de declaratoria de intervención por SCVS al
    verificarse cualquiera de las causales legales (1 a 9). -/
def procedeIntervencionSCVSArt222_7 (causalPresente : Nat) : Bool :=
  decide (causalPresente ≥ 1) && decide (causalPresente ≤ 9)

/-- Art. 222.8 COMF Libro II: invalidez para la entidad intervenida de actos sin visto bueno
    y firma del interventor cuando estos fueren requeridos. -/
def validezActoEntidadIntervenidaArt222_8
    (requiereVistoBuenoInterventor tieneVistoBuenoYFirma : Bool) : Bool :=
  !requiereVistoBuenoInterventor || tieneVistoBuenoYFirma

/-- Disposición General Segunda LMV: uso exclusivo de denominaciones reservadas y
    prohibición de expresiones fonética o semánticamente confundibles. -/
def denominacionExclusivaMercadoPermitidaDG2
    (usaExpresionReservadaOSimilar autorizadaPorLMV : Bool) : Bool :=
  !usaExpresionReservadaOSimilar || autorizadaPorLMV

/-- Disposición General Tercera LMV: obligatoriedad de contar con Reglamento de Operaciones
    conforme a normas generales de la Junta. -/
def cuentaConReglamentoOperacionesDG3 (tieneReglamentoConformeJunta : Bool) : Bool :=
  tieneReglamentoConformeJunta

/-- Disposición General Quinta LMV: sigilo bursátil y confidencialidad indefinida aun
    después de cesada la relación laboral o comercial, salvo excepciones legales. -/
def revelacionInfoSigiloBursatilPermitidaDG5
    (relacionCesada esInspeccionSuperintendenciaOBolsa ordenJudicial autorizacionExpresaComitente : Bool) : Bool :=
  let _persiste := relacionCesada
  esInspeccionSuperintendenciaOBolsa || ordenJudicial || autorizacionExpresaComitente

/-- Disposición General Sexta LMV: prohibición de publicidad que pueda inducir a error,
    equívoco o confusión sobre valores de oferta pública o emisores. -/
def publicidadMercadoValoresPermitidaDG6 (induceErrorOConfusion : Bool) : Bool :=
  !induceErrorOConfusion

/-- Disposición General Séptima LMV: obligación de aseguradoras de ejecutar en bolsa sus
    inversiones en valores inscritos salvo inversiones obligatorias en el sector público. -/
def inversionAseguradoraEnBolsaValidaDG7
    (esInversionObligatoriaSectorPublico valorInscritoCatastroYBolsa ejecutadaEnBolsa : Bool) : Bool :=
  esInversionObligatoriaSectorPublico || !valorInscritoCatastroYBolsa || ejecutadaEnBolsa

/-- Disposición General Octava LMV: ejecutoria administrativa de la resolución de revisión
    e impugnabilidad judicial ante el Tribunal Distrital de lo Contencioso Administrativo. -/
def impugnacionContenciosaResolucionDG8 (recursoRevisionResuelto : Bool) : Bool :=
  recursoRevisionResuelto

/-- Disposición General Novena LMV: cumplimiento permanente de parámetros, índices y normas
    de prudencia de la Junta por parte de todos los partícipes inscritos en Catastro. -/
def cumpleNormasPrudenciaMercadoDG9
    (inscritoCatastro cumpleParametrosPrudencia : Bool) : Bool :=
  !inscritoCatastro || cumpleParametrosPrudencia

/-- Disposición General Décima LMV: deber de los entes regulados de prestar facilidades
    necesarias para control y supervisión de la SCVS. -/
def prestaFacilidadesControlSCVSDG10 (facilitaControlSuperintendencia : Bool) : Bool :=
  facilitaControlSuperintendencia

/-- Disposición General Décima Primera LMV: eficacia ejecutiva de valores del Art. 2 y
    regla de circulación según sean nominativos, a la orden o al portador. -/
def circulacionYEficaciaValorDG11
    (tipo : TipoCirculacionValorDG11) (portadorLegitimado : Bool) : (Bool × String) :=
  let leyCirculacion := match tipo with
    | .nominativo => "cesion_cambiaria_inscrita"
    | .aLaOrden => "endoso"
    | .alPortador => "simple_entrega"
  (portadorLegitimado, leyCirculacion)

/-- Disposición General Décima Segunda LMV: perfeccionamiento de transmisión y gravamen
    prendario de valores representados en anotaciones en cuenta. -/
def transferenciaYGravamenAnotacionCuentaDG12
    (inscripcionContableEfectuada ordenEscritaOElectronicaSiDepositado : Bool) : Bool :=
  inscripcionContableEfectuada && ordenEscritaOElectronicaSiDepositado

/-- Disposición General Décima Tercera LMV: sometimiento facultativo a arbitraje de
    controversias entre participantes conforme a la Ley de Arbitraje y Mediación. -/
def arbitrajeMercadoValoresProcedeDG13
    (controversiaEntreParticipantes pactoArbitral : Bool) : Bool :=
  controversiaEntreParticipantes && pactoArbitral

/-- Disposición General Décima Cuarta LMV: prevalencia orgánica de la LMV sobre cualquier
    disposición contraria en materia de mercado de valores. -/
def prevaleceLeyMercadoValoresDG14 (existeContradiccionNormativa : Bool) : Bool :=
  existeContradiccionNormativa

/-- Disposición General Décima Sexta LMV: equivalencia funcional de comprobantes
    electrónicos SRI como facturas comerciales negociables cumpliendo requisitos JPRF. -/
def comprobanteElectronicoNegociableDG16
    (autorizadoPorSRI cumpleRequisitosJPRF : Bool) : Bool :=
  autorizadoPorSRI && cumpleRequisitosJPRF

/-- Disposición General Décima Séptima LMV: prohibición de eludir impedimentos propios
    o trasladar potestades públicas mediante fideicomisos mercantiles. -/
def actoMedianteFideicomisoPermitidoDG17
    (impedidoDirectamenteOTrasladaPotestad : Bool) : Bool :=
  !impedidoDirectamenteOTrasladaPotestad

/-- Disposición General Décima Octava LMV: potestad de JPRF de disponer la creación de una
    Bolsa de Valores Pública si las bolsas privadas incumplen sus facultades legales. -/
def procedeCreacionBolsaPublicaDG18 (bolsasPrivadasIncumplenFacultades : Bool) : Bool :=
  bolsasPrivadasIncumplenFacultades

/-- Disposición General Vigésima LMV: topes arancelarios registrales por cesión de
    hipotecas o garantías (0,5 % de 1 SBU por cesión individual; máx. 20 SBU en múltiples). -/
def arancelCesionGarantiaEnTopeDG20
    (esCesionMultipleMismaFechaYPartes : Bool)
    (arancelCobradoCentavos sbuCentavos : CentavosUSD) : Bool :=
  if !esCesionMultipleMismaFechaYPartes then
    decide (arancelCobradoCentavos.valor ≤ aplicarPuntosBase sbuCentavos.valor bpsTopeArancelCesionIndividualDG20)
  else
    decide (arancelCobradoCentavos.valor ≤ topeArancelCesionMultipleSBUArtDG20.cantidad * sbuCentavos.valor)

/-- Disposición Transitoria Primera LMV: depósito obligatorio en depósito centralizado por
    al menos 2 años desde la autorización de funcionamiento para valores inscritos en Catastro. -/
def depositoTransitorioCumplePlazoDT1
    (inscritoCatastro : Bool) (aniosDeposito : Anios) : Bool :=
  !inscritoCatastro || decide (aniosDeposito.valor ≥ minAniosDepositoTransitorioDT1.valor)

/-- Disposición Transitoria Segunda LMV: topes de ingresos por cliente desde el 2.º año
    (20 % en auditoría externa; 25 % tras 2 años en calificadoras de riesgo). -/
def topesConcentracionIngresosTransitoriaDT2
    (esAuditora : Bool) (aniosVigencia : Anios)
    (ingresosCliente ingresosTotales : CentavosUSD) : Bool :=
  if esAuditora then
    if aniosVigencia.valor < anioAplicacionTopeAuditoraDT2.valor then true
    else decide (ingresosCliente.valor ≤ aplicarPuntosBase ingresosTotales.valor bpsTopeIngresosAuditoraDT2)
  else
    if aniosVigencia.valor < anioAplicacionTopeCalificadoraDT2.valor then true
    else decide (ingresosCliente.valor ≤ aplicarPuntosBase ingresosTotales.valor bpsTopeIngresosCalificadoraDT2)

/-- Disposición Transitoria Primera (Ley Reformatoria): integración de la Junta dentro de
    los 30 días siguientes a la publicación de la reforma. -/
def integracionJPRFEnPlazoLeySN_DT1 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoIntegracionJPRMFDiasLeySN_DT1.valor)

/-- Disposición Transitoria Segunda (Ley Reformatoria): plazo de hasta 180 días para que
    la Junta ratifique normas del CNV y expida normativa de aplicación. -/
def ratificacionNormasEnPlazoLeySN_DT2 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoRatificacionNormasDiasLeySN_DT2.valor)

/-- Disposición Transitoria Tercera (Ley Reformatoria): transición de bolsas de valores a
    S.A. en 90 días con sistema único integrado; habilita bolsa pública tras vencimiento. -/
def transicionBolsaSAAutorizadaLeySN_DT3
    (cumpleRequisitosYSIUB : Bool) (diasDesdeResolucion : Dias) : (Bool × Bool) :=
  let autorizadaSA := cumpleRequisitosYSIUB &&
    decide (diasDesdeResolucion.valor ≤ plazoTransicionBolsaSADiasLeySN_DT3.valor)
  let habilitaBolsaPublica := !autorizadaSA &&
    decide (diasDesdeResolucion.valor > plazoTransicionBolsaSADiasLeySN_DT3.valor)
  (autorizadaSA, habilitaBolsaPublica)

-- ============================================================================
-- 4. Clasificación 100 % exhaustiva del Bloque08 (106/106 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-151", categoria := .regla_determinista, resumen := "Calificación de riesgo obligatoria (≥ 1) en titularización sin considerar solvencia del originador ni del agente de manejo.", funcionesAsociadas := ["calificacionRiesgoTitularizacionValidaArt151"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-152", categoria := .regla_determinista, resumen := "Atribuciones del comité de vigilancia y designación de agente pagador excluido de integrar dicho comité.", funcionesAsociadas := ["comiteYAgentePagadorTitularizacionValidosArt152"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-157", categoria := .regla_determinista, resumen := "Aprobación previa del prospecto de oferta pública de titularización por parte de la SCVS.", funcionesAsociadas := ["prospectoTitularizacionAprobadoArt157"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-158", categoria := .regla_determinista, resumen := "Contenido mínimo obligatorio del reglamento de gestión de cada proceso de titularización.", funcionesAsociadas := ["reglamentoGestionTitularizacionCompletoArt158"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-159", categoria := .regla_mixta, resumen := "Exención tributaria en transferencias y restituciones de titularización frente a tributación ordinaria del patrimonio exclusivo.", funcionesAsociadas := ["regimenTributarioTitularizacionArt159"] }
  , { unidadId := "art-159-innum-1", categoria := .regla_derrotable, resumen := "Normas especiales del agente de manejo y sustitución de garantías por garantías soberanas cuando el originador es público.", funcionesAsociadas := ["normasEspecialesAgenteManejoArt159_1"] }
  , { unidadId := "art-159-innum-2", categoria := .regla_determinista, resumen := "Cinco modalidades de titularización, exclusión de cartera/inmuebles en flujos futuros y doble garantía en ventas futuras.", funcionesAsociadas := ["modalidadTitularizacionValidaArt159_2"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-160", categoria := .regla_mixta, resumen := "Definición de obligaciones, escritura pública, calificación de largo plazo (> 360 días) y emisiones sindicadas.", funcionesAsociadas := ["emisionObligacionesValidaYPlazoArt160"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-161", categoria := .regla_determinista, resumen := "Calificación de riesgo obligatoria y actualización continua durante toda la vigencia de la emisión de obligaciones.", funcionesAsociadas := ["calificacionRiesgoObligacionVigenteArt161"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-162", categoria := .regla_determinista, resumen := "Garantía general obligatoria sobre activos no gravados y modalidades admisibles de garantía específica.", funcionesAsociadas := ["garantiaEmisionObligacionesValidaArt162"] }
  , { unidadId := "art-162-innum-1", categoria := .regla_determinista, resumen := "Garantía general y específica solidaria en obligaciones sindicadas y prohibición de convertibilidad en acciones.", funcionesAsociadas := ["emisionObligacionesSindicadasValidaArt162_1"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-163", categoria := .regla_determinista, resumen := "Disposición proporcional o sustitución de garantías con aprobación de representante de obligacionistas y SCVS.", funcionesAsociadas := ["disposicionOSustitucionGarantiaArt163"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-164", categoria := .regla_mixta, resumen := "Resolución societaria, contenido de escritura, aprobación SCVS y régimen específico para sucursales extranjeras.", funcionesAsociadas := ["contratoYAutorizacionObligacionesArt164"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-165", categoria := .regla_determinista, resumen := "Convenio con representante de obligacionistas sin vínculos con emisor o garantes y solidaridad de su representante legal.", funcionesAsociadas := ["representanteObligacionistasIdoneoArt165"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-166", categoria := .regla_determinista, resumen := "Obligación del emisor de entregar información pública y notificar inmediatamente cualquier incumplimiento al representante.", funcionesAsociadas := ["deberInformacionARepresentanteArt166"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-167", categoria := .regla_determinista, resumen := "Deberes especiales de verificación, uso de fondos, vigilancia de pagos e informe de gestión del representante.", funcionesAsociadas := ["cumpleDeberesRepresentanteObligacionistasArt167"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-168", categoria := .regla_determinista, resumen := "Mayoría de 2/3 para reformas ordinarias y unanimidad de la clase para alterar tasas, plazos, amortización, garantías o pagos.", funcionesAsociadas := ["acuerdoAsambleaObligacionistasValidoArt168"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-169", categoria := .regla_determinista, resumen := "Legitimación para convocar a asamblea de obligacionistas incluyendo tenedores de al menos 20 % del valor nominal.", funcionesAsociadas := ["legitimadoConvocarAsambleaObligacionistasArt169"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-170", categoria := .regla_mixta, resumen := "Convocatoria de 8 días, quórum ≥ 50 % en primera, 2/3 en segunda y mayoría > 50 % total para sustituir al representante.", funcionesAsociadas := ["asambleaObligacionistasValidaArt170"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-171", categoria := .regla_determinista, resumen := "Emisión de obligaciones convertibles en acciones por S.A. con aumento implícito de capital y derecho preferente.", funcionesAsociadas := ["emisionObligacionesConvertiblesValidaArt171"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-172", categoria := .regla_determinista, resumen := "Conversión inmediata a accionista desde la comunicación escrita y registro en el libro de acciones y accionistas.", funcionesAsociadas := ["conversionObligacionEnAccionValidaArt172"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-173", categoria := .regla_determinista, resumen := "Fijación del factor de conversión en escritura y modificación únicamente por unanimidad de la clase afectada y emisor.", funcionesAsociadas := ["modificacionFactorConversionValidaArt173"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-174", categoria := .regla_determinista, resumen := "Papel comercial de corto plazo (< 360 días) con garantía general, circular juramentada sin escritura y calificación de riesgo.", funcionesAsociadas := ["papelComercialValidoArt174"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-175", categoria := .regla_determinista, resumen := "Pago íntegro de obligaciones y autorización de levantamiento de garantía real ante demostración en la SCVS.", funcionesAsociadas := ["levantamientoGarantiaObligacionesProcedeArt175"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-176", categoria := .regla_mixta, resumen := "Constitución de calificadoras (S.A. o Cía. Ltda.) con capital 100 % en numerario y aviso de incumplimiento dentro de 5 días.", funcionesAsociadas := ["calificadoraRiesgoValidaYEnTerminoArt176"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-177", categoria := .regla_determinista, resumen := "Facultades de calificadoras incluyendo evaluación obligatoria de riesgos específicos de AFF, casas y bolsas de valores.", funcionesAsociadas := ["evaluacionRiesgoEspecificoValidaArt177"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-178", categoria := .regla_determinista, resumen := "Prohibiciones de asesoría, estructuración y participación y tope de 3 años consecutivos calificando al mismo sujeto.", funcionesAsociadas := ["actuacionCalificadoraPermitidaArt178"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-179", categoria := .regla_determinista, resumen := "Prohibición absoluta a instituciones financieras, reguladas por LMV y vinculadas de participar en capital de calificadoras.", funcionesAsociadas := ["participacionEnCalificadoraPermitidaArt179"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-180", categoria := .regla_determinista, resumen := "Comité de calificación impar con al menos 3 titulares y 3 suplentes y aviso previo de 2 días hábiles a la SCVS.", funcionesAsociadas := ["comiteYSesionCalificacionValidosArt180"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-181", categoria := .regla_determinista, resumen := "Revisión periódica, confidencialidad sin vulnerar sigilo y actualización hasta redención de los títulos.", funcionesAsociadas := ["revisionYReservaCalificacionArt181"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-182", categoria := .regla_determinista, resumen := "Publicación obligatoria de calificaciones de riesgo conforme a la forma y periodicidad dictada por la Junta.", funcionesAsociadas := ["publicidadCalificacionRiesgoValidaArt182"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-183", categoria := .regla_determinista, resumen := "Inscripción en Catastro Público, supervisión de SCVS y exigencia de resolución fundamentada para suspensión o cancelación.", funcionesAsociadas := ["controlCalificadoraSCVSValidoArt183"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-184", categoria := .no_operativa, resumen := "Norma remisoria a la Ley de Compañías para la disolución y liquidación de calificadoras de riesgo.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-185", categoria := .definicion, resumen := "Definición legal de calificación de riesgo como opinión técnica sobre solvencia y probabilidad de pago del emisor.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-186", categoria := .regla_derrotable, resumen := "Sujeción obligatoria a calificación de riesgo con excepciones (facturas, BCE/MinFinanzas, acciones y fondos administrados).", funcionesAsociadas := ["requiereCalificacionRiesgoValorArt186"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-187", categoria := .regla_determinista, resumen := "Tope del 25 % de ingresos provenientes de un mismo cliente o vinculadas y publicación previa en la web de la SCVS.", funcionesAsociadas := ["ingresosYPublicacionCalificadoraValidosArt187"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-188", categoria := .regla_determinista, resumen := "Sistemas y categorías de calificación inscritos previamente en Catastro y exclusión de solvencia del originador en titularización.", funcionesAsociadas := ["metodologiaCalificacionValidaArt188"] }
  , { unidadId := "art-188-innum-1", categoria := .regla_determinista, resumen := "Responsabilidad solidaria de miembros del comité de calificación y personal técnico con la calificadora por daños.", funcionesAsociadas := ["responsabilidadSolidariaComiteCalifArt188_1"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-189", categoria := .regla_determinista, resumen := "Causales taxativas de suspensión de revisión de calificación por retiro de circulación o cancelación en Catastro.", funcionesAsociadas := ["suspensionRevisionCalificacionPermitidaArt189"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-190", categoria := .regla_determinista, resumen := "Inhabilidades para calificar por cargo regulatorio, tenencia (> USD 13.144,50 / 5 % / USD 105.156), relación (6 meses) y parentesco.", funcionesAsociadas := ["habilitadoParaCalificarRiesgoArt190"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-191", categoria := .definicion, resumen := "Definición conceptual de empresas vinculadas por propiedad, administración, responsabilidad crediticia o resultados.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-192", categoria := .definicion, resumen := "Definición de control societario y acuerdo de actuación conjunta con criterios de determinación por la SCVS.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-193", categoria := .definicion, resumen := "Definiciones cuantitativas de sociedad matriz, subsidiaria (> 50 % capital) y afiliada (20 %–50 % sin control o influencia).", funcionesAsociadas := ["clasificarVinculoSocietarioArt193"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-195", categoria := .regla_determinista, resumen := "Inscripción obligatoria de firmas auditoras externas en el Catastro Público y revisión de papeles de trabajo por SCVS.", funcionesAsociadas := ["auditoriaExternaHabilitadaArt195"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-196", categoria := .regla_determinista, resumen := "Independencia de auditoras (≤ 5 % del capital de la auditada) y tope del 20 % de ingresos por cliente desde el segundo año.", funcionesAsociadas := ["independenciaYTopeIngresosAuditoraArt196"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-197", categoria := .regla_determinista, resumen := "Inhabilidades para auditoría externa por cargo, tenencia (> USD 10.515,60 / max(5 %, USD 39.433,50)), relación (1 año) y parentesco.", funcionesAsociadas := ["habilitadoParaAuditoriaExternaArt197"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-198", categoria := .estandar_abierto { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-198", conceptoIndeterminado := "Responsabilidad civil de las sociedades auditoras externas y su personal hasta por culpa leve en dictámenes e informes.", motivoAbstencion := "La determinación de culpa leve técnica en la aplicación de normas de auditoría sobre hechos específicos exige peritaje y valoración judicial.", autoridadInterprete := "Juez competente de lo Civil y Superintendencia de Compañías, Valores y Seguros" }, resumen := "Responsabilidad hasta por culpa leve de firmas auditoras externas por perjuicios derivados de informes y dictámenes.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-199", categoria := .regla_determinista, resumen := "Facultades amplias de examen de libros e inclusive de subsidiarias y remisión obligatoria del informe al Catastro Público.", funcionesAsociadas := ["accesoYRemisionInformeAuditoriaArt199"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-200", categoria := .regla_determinista, resumen := "Reserva previa a la entrega formal sin infracción al sigilo y ejecución de auditoría en oficinas sin condicionamientos.", funcionesAsociadas := ["reservaYEjecucionAuditoriaEnSitioArt200"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-202", categoria := .regla_determinista, resumen := "Deberes de auditoría externa incluyendo conservación documental por al menos 7 años y eventual auditoría adicional.", funcionesAsociadas := ["deberesYArchivoAuditoriaExternaArt202"] }
  , { unidadId := "art-202-innum-1", categoria := .regla_determinista, resumen := "Prohibición a firmas auditoras y sus socios de prestar asesoría a compañías que auditen, limitándose a hechos ejecutados.", funcionesAsociadas := ["asesoriaPorAuditorExternoPermitidaArt202_1"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-203", categoria := .no_operativa, resumen := "Principio remisorio general de responsabilidad civil, administrativa o penal por infracciones en el mercado de valores.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-205", categoria := .regla_determinista, resumen := "Responsabilidad civil solidaria por daños a terceros independiente de otras sanciones y derecho de repetición institucional.", funcionesAsociadas := ["responsabilidadCivilSolidariaMercadoArt205"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-206", categoria := .regla_determinista, resumen := "Calificación general de transgresiones a la ley, reglamentos y estatutos como infracciones administrativas sancionadas por SCVS.", funcionesAsociadas := ["infraccionAdministrativaSancionableSCVSArt206"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-207", categoria := .regla_determinista, resumen := "Tipificación taxativa de 29 causales específicas de infracción administrativa en el mercado de valores.", funcionesAsociadas := ["esInfraccionAdministrativaCatalogadaArt207"] }
  , { unidadId := "art-207-innum-1", categoria := .estandar_abierto { unidadId := "art-207-innum-1", conceptoIndeterminado := "Doce criterios simultáneos de graduación sancionatoria (antecedentes, repercusión, colaboración, lucro y debida diligencia).", motivoAbstencion := "La ponderación cualitativa y proporcional de los 12 factores en los informes técnicos de sanción corresponde a discrecionalidad motivada del regulador.", autoridadInterprete := "Superintendencia de Compañías, Valores y Seguros" }, resumen := "Criterios de graduación sancionatoria que deben constar en los informes técnicos de la SCVS.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-208", categoria := .regla_determinista, resumen := "Escala de sanciones administrativas leves (6–12 SBU), graves (13–208 SBU / 20 % / 4 años / 1 año) y muy graves (209–418 SBU / 50 % / 10 años).", funcionesAsociadas := ["sancionAdministrativaValidaArt208"] }
  , { unidadId := "art-208-innum-1", categoria := .regla_determinista, resumen := "Sanciones escalonadas por deficiencias de auditoría y cambio obligatorio de firma auditora ante suspensión o descalificación.", funcionesAsociadas := ["sancionAuditoraYCambioFirmaArt208_1"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-209", categoria := .regla_determinista, resumen := "Requisitos de reincidencia y agravamiento (leve en 1 año a grave; grave en 3 años a muy grave; muy grave a cancelación).", funcionesAsociadas := ["efectoReincidenciaInfraccionArt209"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-210", categoria := .regla_determinista, resumen := "Recurso de revisión en 7 días sin efecto suspensivo y resolución indelegable en 60 días bajo silencio positivo.", funcionesAsociadas := ["recursoRevisionYResolucionArt210"] }
  , { unidadId := "art-210-innum-1", categoria := .regla_determinista, resumen := "Caducidad de la facultad sancionadora administrativa de la SCVS en 7 años desde la comisión de la infracción.", funcionesAsociadas := ["potestadSancionadoraCaducadaArt210_1"] }
  , { unidadId := "art-210-innum-2", categoria := .regla_determinista, resumen := "Declaratoria de caducidad de oficio o a petición de parte en sede administrativa o contencioso-administrativa.", funcionesAsociadas := ["declaratoriaCaducidadProcedeArt210_2"] }
  , { unidadId := "art-210-innum-3", categoria := .regla_determinista, resumen := "Prescripción en 10 años de obligaciones derivadas de responsabilidades civiles culposas desde su ejecutoria.", funcionesAsociadas := ["responsabilidadCivilPrescritaArt210_3"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-212", categoria := .regla_determinista, resumen := "Obligación inmediata de poner en conocimiento de la autoridad penal los indicios de delitos hallados en investigaciones.", funcionesAsociadas := ["debeRemitirIndicioPenalArt212"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-216", categoria := .regla_determinista, resumen := "Presunción de quiebra fraudulenta del intermediario por pérdidas en operaciones por cuenta propia que impidan cumplir a comitentes.", funcionesAsociadas := ["presumeQuiebraFraudulentaIntermediarioArt216"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-218", categoria := .regla_determinista, resumen := "Destinación exclusiva de multas recaudadas por SCVS al fondo de promoción y capacitación del mercado de valores.", funcionesAsociadas := ["destinoMultasFondoPromocionArt218"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-219", categoria := .regla_derrotable, resumen := "Calificación societaria de fondos bajo LRTI con exoneración de impuesto a la renta en utilidades distribuidas a partícipes.", funcionesAsociadas := ["distribucionFondoExentaImpuestoRentaArt219"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-220", categoria := .regla_determinista, resumen := "Exención del impuesto de registro y adicionales para inscripciones de actos y garantías contemplados en la LMV.", funcionesAsociadas := ["exencionImpuestoRegistroLMVArt220"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-221", categoria := .regla_determinista, resumen := "Tope máximo registral de 0,25 ‰ de la cuantía o USD 788,67 para actos LMV bajo sanción de destitución del registrador.", funcionesAsociadas := ["arancelMaximoRegistroLMVArt221", "arancelRegistroEnTopeArt221"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--art-222", categoria := .regla_determinista, resumen := "Inscripción obligatoria de emisiones en el Catastro Público con sujeción a derechos establecidos por la Junta.", funcionesAsociadas := ["inscripcionEmisionCatastroArt222"] }
  , { unidadId := "art-222-innum-1", categoria := .definicion, resumen := "Definición legal de conflicto de interés y supuestos de contraposición entre utilidad propia/vinculada, clientes y transparencia.", funcionesAsociadas := [] }
  , { unidadId := "art-222-innum-2", categoria := .regla_determinista, resumen := "Siete deberes de conducta ante conflictos de interés incluyendo registro de parientes (2.º consanguinidad, 1.º afinidad).", funcionesAsociadas := ["cumpleDeberesConflictoInteresArt222_2"] }
  , { unidadId := "art-222-innum-3", categoria := .regla_derrotable, resumen := "Incompatibilidad de cargos directivos en grupos económicos o participantes del mercado e independencia operativa total.", funcionesAsociadas := ["directivoEInfraestructuraSinConflictoGrupoArt222_3"] }
  , { unidadId := "art-222-innum-4", categoria := .regla_determinista, resumen := "Deber de revelación inmediata por escrito a SCVS, bolsas y clientes sobre todo conflicto o indicio de conflicto de interés.", funcionesAsociadas := ["revelacionConflictoInteresValidaArt222_4"] }
  , { unidadId := "art-222-innum-5", categoria := .regla_determinista, resumen := "Suspensión inmediata de actos alterables ante presunción de conflicto de interés y notificación a SCVS y afectados.", funcionesAsociadas := ["suspensionActoPresuntoConflictoArt222_5"] }
  , { unidadId := "art-222-innum-6", categoria := .regla_determinista, resumen := "Obligación de incluir procedimientos de prevención y resolución de conflictos de interés en normas internas o de autorregulación.", funcionesAsociadas := ["procedimientoInternoConflictosArt222_6"] }
  , { unidadId := "art-222-innum-7", categoria := .regla_determinista, resumen := "Potestad interventora de la SCVS y catálogo de las nueve causales de intervención en entidades del mercado de valores.", funcionesAsociadas := ["procedeIntervencionSCVSArt222_7"] }
  , { unidadId := "art-222-innum-8", categoria := .regla_determinista, resumen := "Facultades del interventor e invalidez para la compañía de actos que carezcan de su visto bueno y firma cuando fuere exigible.", funcionesAsociadas := ["validezActoEntidadIntervenidaArt222_8"] }
  , { unidadId := "art-222-innum-9", categoria := .no_operativa, resumen := "Facultad administrativa del Superintendente de designar interventores y mantenimiento de su registro especializado.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-segunda", categoria := .regla_determinista, resumen := "Uso exclusivo de denominaciones reservadas en el mercado de valores y prohibición de términos fonética o semánticamente similares.", funcionesAsociadas := ["denominacionExclusivaMercadoPermitidaDG2"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-tercera", categoria := .regla_determinista, resumen := "Obligación de bolsas, casas, AFF, depósitos y calificadoras de contar con un Reglamento de Operaciones conforme a la Junta.", funcionesAsociadas := ["cuentaConReglamentoOperacionesDG3"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-cuarta", categoria := .no_operativa, resumen := "Atribución de la JPRF para fijar parámetros de comisiones, honorarios o tarifas de las instituciones reguladas.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-quinta", categoria := .regla_derrotable, resumen := "Sigilo bursátil y deber indefinido de reserva de información privilegiada aun tras cesar el vínculo laboral o comercial.", funcionesAsociadas := ["revelacionInfoSigiloBursatilPermitidaDG5"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-sexta", categoria := .regla_determinista, resumen := "Prohibición de publicidad, propaganda o difusión engañosa o confusa sobre valores de oferta pública o emisores.", funcionesAsociadas := ["publicidadMercadoValoresPermitidaDG6"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-septima", categoria := .regla_derrotable, resumen := "Ejecución bursátil obligatoria para inversiones de aseguradoras en valores inscritos salvo inversiones obligatorias públicas.", funcionesAsociadas := ["inversionAseguradoraEnBolsaValidaDG7"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-octava", categoria := .regla_determinista, resumen := "Ejecutoria administrativa de la resolución del recurso de revisión e impugnabilidad ante el Tribunal Contencioso Administrativo.", funcionesAsociadas := ["impugnacionContenciosaResolucionDG8"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-novena", categoria := .regla_determinista, resumen := "Sujeción obligatoria de los participantes inscritos en el Catastro Público a parámetros e índices prudenciales de la Junta.", funcionesAsociadas := ["cumpleNormasPrudenciaMercadoDG9"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima", categoria := .regla_determinista, resumen := "Deber de los entes regulados de prestar todas las facilidades necesarias para control y supervisión de la SCVS.", funcionesAsociadas := ["prestaFacilidadesControlSCVSDG10"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-primera", categoria := .regla_mixta, resumen := "Carácter de títulos valor ejecutivos bajo COGEP, presunción de licitud y ley de circulación nominativa, a la orden o al portador.", funcionesAsociadas := ["circulacionYEficaciaValorDG11"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-segunda", categoria := .regla_determinista, resumen := "Transmisión contable equivalente a tradición y prenda por registro en cuenta de valores en anotaciones en cuenta.", funcionesAsociadas := ["transferenciaYGravamenAnotacionCuentaDG12"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-tercera", categoria := .regla_determinista, resumen := "Sometimiento facultativo a arbitraje de controversias entre participantes del mercado bajo Ley de Arbitraje y Mediación.", funcionesAsociadas := ["arbitrajeMercadoValoresProcedeDG13"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-cuarta", categoria := .regla_determinista, resumen := "Prevalencia jerárquica orgánica de la Ley de Mercado de Valores y catálogo de normas supletorias.", funcionesAsociadas := ["prevaleceLeyMercadoValoresDG14"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-quinta", categoria := .no_operativa, resumen := "Delegación a la JPRF para normar el funcionamiento y requisitos de los fideicomisos con participación del sector público.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-sexta", categoria := .regla_determinista, resumen := "Equivalencia funcional de comprobantes electrónicos SRI como facturas comerciales negociables cumpliendo requisitos JPRF.", funcionesAsociadas := ["comprobanteElectronicoNegociableDG16"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-septima", categoria := .regla_determinista, resumen := "Prohibición de utilizar fideicomisos mercantiles para eludir impedimentos propios o trasladar potestades públicas.", funcionesAsociadas := ["actoMedianteFideicomisoPermitidoDG17"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-octava", categoria := .regla_determinista, resumen := "Potestad de la JPRF para crear una Bolsa de Valores Pública ante incumplimiento funcional de las bolsas privadas.", funcionesAsociadas := ["procedeCreacionBolsaPublicaDG18"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-decima-novena", categoria := .no_operativa, resumen := "Disposición interpretativa de sustitución de denominaciones orgánicas (CNV por JRMV; Superintendencia de Compañías por SCVS).", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-vigesima", categoria := .regla_determinista, resumen := "Topes registrales por anotación marginal de cesión de garantías (0,5 % de 1 SBU individual y máximo 20 SBU en múltiples).", funcionesAsociadas := ["arancelCesionGarantiaEnTopeDG20"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-vigesima-primera", categoria := .estandar_abierto { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-vigesima-primera", conceptoIndeterminado := "Auditoría obligatoria de ambas calificaciones de riesgo cuando exista una «significante variación» respecto de una misma emisión.", motivoAbstencion := "El texto legal no fija un umbral numérico de escalones o muescas que defina qué variación entre dos calificaciones resulta «significante».", autoridadInterprete := "Superintendencia de Compañías, Valores y Seguros" }, resumen := "Evaluación semestral de calificadoras y auditoría obligatoria ante «significante variación» entre dos calificaciones.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-general-vigesima-segunda", categoria := .no_operativa, resumen := "Disposición interpretativa unificadora de denominación hacia «Junta de Política y Regulación Financiera y Monetaria».", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Depósito obligatorio en depósito centralizado por al menos 2 años desde autorización para valores inscritos en Catastro.", funcionesAsociadas := ["depositoTransitorioCumplePlazoDT1"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Aplicación del tope de ingresos por cliente de 20 % (auditoras desde 2.º año) y 25 % (calificadoras tras 2 años).", funcionesAsociadas := ["topesConcentracionIngresosTransitoriaDT2"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--disposicion-final-unica", categoria := .no_operativa, resumen := "Disposición final de la Codificación 2006 sobre exclusión de artículos derogatorios previos y vigencia desde su publicación.", funcionesAsociadas := [] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Integración de la Junta dentro de los 30 días siguientes a la publicación y vigencia transitoria de resoluciones del CNV.", funcionesAsociadas := ["integracionJPRFEnPlazoLeySN_DT1"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Plazo de hasta 180 días para ratificación normativa del CNV y expedición de regulación secundaria por la Junta.", funcionesAsociadas := ["ratificacionNormasEnPlazoLeySN_DT2"] }
  , { unidadId := "libro-ii-ley-de-mercado-de-valores-codif--ley-sn-disposicion-transitoria-tercera", categoria := .regla_derrotable, resumen := "Transición de bolsas a sociedades anónimas en 90 días con SIUB, suspensión temporal de límites accionarios y bolsa pública supletoria.", funcionesAsociadas := ["transicionBolsaSAAutorizadaLeySN_DT3"] }
  ]

-- ============================================================================
-- 5. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_comf_b8_obligaciones_sindicadas_prohiben_convertibilidad_art162_1 :
    ∀ (gar : Bool),
      emisionObligacionesSindicadasValidaArt162_1 gar true = false := by
  intro gar
  cases gar <;> rfl

theorem thm_comf_b8_largo_plazo_y_papel_comercial_disjuntos_art160_174 :
    ∀ (d : Dias) (escr insc gar circ calif : Bool),
      (emisionObligacionesValidaYPlazoArt160 escr d).2 = true →
      papelComercialValidoArt174 insc gar d circ calif = false := by
  intro d escr insc gar circ calif hlong
  unfold emisionObligacionesValidaYPlazoArt160 at hlong
  unfold papelComercialValidoArt174
  simp only [decide_eq_true_eq] at hlong
  have hlt : decide (d.valor < umbralDiasPapelComercialArt174.valor) = false := by
    apply decide_eq_false
    unfold umbralDiasObligacionLargoPlazoArt160 at hlong
    unfold umbralDiasPapelComercialArt174
    omega
  simp [hlt]

theorem thm_comf_b8_instituciones_financieras_prohibidas_en_calificadoras_art179 :
    participacionEnCalificadoraPermitidaArt179 true = false ∧
    participacionEnCalificadoraPermitidaArt179 false = true := by
  decide

theorem thm_comf_b8_auditoria_externa_prohibe_asesoria_simultanea_art202_1 :
    ∀ (opReal : Bool),
      asesoriaPorAuditorExternoPermitidaArt202_1 true opReal = false := by
  intro opReal
  rfl

theorem thm_comf_b8_arancel_registro_nunca_supera_tope_art221 :
    ∀ (c : CentavosUSD),
      (arancelMaximoRegistroLMVArt221 c).valor ≤ topeArancelRegistroCentavosArt221.valor := by
  intro c
  unfold arancelMaximoRegistroLMVArt221
  exact Nat.min_le_right _ _

theorem thm_comf_b8_arancel_registro_monotono_art221 :
    ∀ (c1 c2 : CentavosUSD),
      c1.valor ≤ c2.valor →
      (arancelMaximoRegistroLMVArt221 c1).valor ≤ (arancelMaximoRegistroLMVArt221 c2).valor := by
  intro c1 c2 h
  unfold arancelMaximoRegistroLMVArt221
  have hmul : c1.valor * porCienMilArancelRegistroArt221 ≤ c2.valor * porCienMilArancelRegistroArt221 :=
    Nat.mul_le_mul_right porCienMilArancelRegistroArt221 h
  have hdiv : (c1.valor * porCienMilArancelRegistroArt221) / 100000 ≤
      (c2.valor * porCienMilArancelRegistroArt221) / 100000 :=
    Nat.div_le_div_right hmul
  exact Nat.le_min.mpr ⟨Nat.le_trans (Nat.min_le_left _ _) hdiv, Nat.min_le_right _ _⟩

theorem thm_comf_b8_recurso_revision_silencio_positivo_tras_60_dias_art210 :
    ∀ (di dr : Dias),
      di.valor ≤ terminoRecursoRevisionDiasArt210.valor →
      dr.valor > plazoResolucionRevisionDiasArt210.valor →
      recursoRevisionYResolucionArt210 di dr = (true, true) := by
  intro di dr hdi hdr
  unfold recursoRevisionYResolucionArt210
  simp [hdi, hdr]

theorem thm_comf_b8_entidad_publica_no_puede_eludir_impedimentos_via_fideicomiso_dg17 :
    ∀ (imp : Bool),
      actoMedianteFideicomisoPermitidoDG17 imp = !imp := by
  intro imp
  rfl

-- ============================================================================
-- 6. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    calificacionRiesgoTitularizacionValidaArt151 0 false false false = false ∧
    calificacionRiesgoTitularizacionValidaArt151 1 false false false = true ∧
    calificacionRiesgoTitularizacionValidaArt151 2 false true true = true ∧
    comiteYAgentePagadorTitularizacionValidosArt152 true false = true ∧
    comiteYAgentePagadorTitularizacionValidosArt152 true true = false ∧
    prospectoTitularizacionAprobadoArt157 true true = true ∧
    reglamentoGestionTitularizacionCompletoArt158 true true = true ∧
    regimenTributarioTitularizacionArt159 true true = (true, true) ∧
    normasEspecialesAgenteManejoArt159_1 true true true true false = true ∧
    modalidadTitularizacionValidaArt159_2 .derechosExistentesFlujosFuturos true false = false ∧
    modalidadTitularizacionValidaArt159_2 .ventasFuturasEsperadas false true = true ∧
    emisionObligacionesValidaYPlazoArt160 true ⟨360⟩ = (true, false) ∧
    emisionObligacionesValidaYPlazoArt160 true ⟨361⟩ = (true, true) ∧
    calificacionRiesgoObligacionVigenteArt161 true true = true ∧
    garantiaEmisionObligacionesValidaArt162 true true true = true ∧
    emisionObligacionesSindicadasValidaArt162_1 true false = true ∧
    emisionObligacionesSindicadasValidaArt162_1 true true = false ∧
    disposicionOSustitucionGarantiaArt163 true true = true ∧
    contratoYAutorizacionObligacionesArt164 true true true true true true = true ∧
    representanteObligacionistasIdoneoArt165 true true false = true ∧
    deberInformacionARepresentanteArt166 true true = true ∧
    cumpleDeberesRepresentanteObligacionistasArt167 true true = true := by
  decide

example :
    acuerdoAsambleaObligacionistasValidoArt168 .reformaOrdinariaPropuestaEmisor 2 3 10 = true ∧
    acuerdoAsambleaObligacionistasValidoArt168 .reformaOrdinariaPropuestaEmisor 1 3 10 = false ∧
    acuerdoAsambleaObligacionistasValidoArt168 .modificacionTasaPlazoGarantiaOModalidad 10 10 10 = true ∧
    acuerdoAsambleaObligacionistasValidoArt168 .modificacionTasaPlazoGarantiaOModalidad 9 10 10 = false ∧
    legitimadoConvocarAsambleaObligacionistasArt169 false ⟨1999⟩ = false ∧
    legitimadoConvocarAsambleaObligacionistasArt169 false ⟨2000⟩ = true ∧
    legitimadoConvocarAsambleaObligacionistasArt169 false ⟨2001⟩ = true ∧
    asambleaObligacionistasValidaArt170 ⟨7⟩ true 6000 4000 10000 false = false ∧
    asambleaObligacionistasValidaArt170 ⟨8⟩ true 4999 3000 10000 false = false ∧
    asambleaObligacionistasValidaArt170 ⟨8⟩ true 5000 2501 10000 false = true ∧
    asambleaObligacionistasValidaArt170 ⟨8⟩ false 3000 2000 10000 false = true ∧
    asambleaObligacionistasValidaArt170 ⟨8⟩ false 3000 1999 10000 false = false ∧
    asambleaObligacionistasValidaArt170 ⟨8⟩ false 6000 5000 10000 true = false ∧
    asambleaObligacionistasValidaArt170 ⟨8⟩ false 6000 5001 10000 true = true ∧
    emisionObligacionesConvertiblesValidaArt171 true true true = true ∧
    conversionObligacionEnAccionValidaArt172 true true true = true ∧
    modificacionFactorConversionValidaArt173 true true true = true ∧
    papelComercialValidoArt174 true true ⟨359⟩ true true = true ∧
    papelComercialValidoArt174 true true ⟨360⟩ true true = false ∧
    levantamientoGarantiaObligacionesProcedeArt175 true = true := by
  decide

example :
    calificadoraRiesgoValidaYEnTerminoArt176 true ⟨9999⟩ false ⟨0⟩ = false ∧
    calificadoraRiesgoValidaYEnTerminoArt176 true ⟨10000⟩ true ⟨5⟩ = true ∧
    calificadoraRiesgoValidaYEnTerminoArt176 true ⟨10000⟩ true ⟨6⟩ = false ∧
    evaluacionRiesgoEspecificoValidaArt177 true true = true ∧
    actuacionCalificadoraPermitidaArt178 false false ⟨3⟩ = true ∧
    actuacionCalificadoraPermitidaArt178 false false ⟨4⟩ = false ∧
    participacionEnCalificadoraPermitidaArt179 false = true ∧
    comiteYSesionCalificacionValidosArt180 2 3 ⟨2⟩ = false ∧
    comiteYSesionCalificacionValidosArt180 3 2 ⟨2⟩ = false ∧
    comiteYSesionCalificacionValidosArt180 3 3 ⟨1⟩ = false ∧
    comiteYSesionCalificacionValidosArt180 3 3 ⟨2⟩ = true ∧
    comiteYSesionCalificacionValidosArt180 4 3 ⟨2⟩ = false ∧
    comiteYSesionCalificacionValidosArt180 5 3 ⟨2⟩ = true ∧
    revisionYReservaCalificacionArt181 true true = true ∧
    publicidadCalificacionRiesgoValidaArt182 true = true ∧
    controlCalificadoraSCVSValidoArt183 true true true = true ∧
    requiereCalificacionRiesgoValorArt186 .titularizacion false = true ∧
    requiereCalificacionRiesgoValorArt186 .facturaComercialNegociable true = false ∧
    ingresosYPublicacionCalificadoraValidosArt187 ⟨2500⟩ ⟨10000⟩ true = true ∧
    ingresosYPublicacionCalificadoraValidosArt187 ⟨2501⟩ ⟨10000⟩ true = false ∧
    metodologiaCalificacionValidaArt188 true true false = true ∧
    responsabilidadSolidariaComiteCalifArt188_1 true = true ∧
    suspensionRevisionCalificacionPermitidaArt189 true true = true := by
  decide

example :
    habilitadoParaCalificarRiesgoArt190 false ⟨1314450⟩ ⟨500⟩ ⟨10000⟩ true ⟨7⟩ 5 3 = true ∧
    habilitadoParaCalificarRiesgoArt190 false ⟨1314451⟩ ⟨500⟩ ⟨10000⟩ false ⟨0⟩ 0 0 = false ∧
    habilitadoParaCalificarRiesgoArt190 false ⟨0⟩ ⟨501⟩ ⟨10000⟩ false ⟨0⟩ 0 0 = false ∧
    habilitadoParaCalificarRiesgoArt190 false ⟨0⟩ ⟨10515600⟩ ⟨300000000⟩ false ⟨0⟩ 0 0 = true ∧
    habilitadoParaCalificarRiesgoArt190 false ⟨0⟩ ⟨10515601⟩ ⟨300000000⟩ false ⟨0⟩ 0 0 = false ∧
    habilitadoParaCalificarRiesgoArt190 false ⟨0⟩ ⟨0⟩ ⟨10000⟩ true ⟨6⟩ 0 0 = false ∧
    habilitadoParaCalificarRiesgoArt190 false ⟨0⟩ ⟨0⟩ ⟨10000⟩ false ⟨0⟩ 4 0 = false ∧
    habilitadoParaCalificarRiesgoArt190 false ⟨0⟩ ⟨0⟩ ⟨10000⟩ false ⟨0⟩ 5 2 = false ∧
    clasificarVinculoSocietarioArt193 ⟨5000⟩ false false = .afiliada ∧
    clasificarVinculoSocietarioArt193 ⟨5001⟩ false false = .subsidiaria ∧
    clasificarVinculoSocietarioArt193 ⟨1999⟩ false false = .sinVinculoDominio ∧
    clasificarVinculoSocietarioArt193 ⟨2000⟩ false false = .afiliada ∧
    auditoriaExternaHabilitadaArt195 true true = true ∧
    independenciaYTopeIngresosAuditoraArt196 ⟨500⟩ ⟨2⟩ ⟨2000⟩ ⟨10000⟩ = true ∧
    independenciaYTopeIngresosAuditoraArt196 ⟨501⟩ ⟨2⟩ ⟨2000⟩ ⟨10000⟩ = false ∧
    independenciaYTopeIngresosAuditoraArt196 ⟨500⟩ ⟨1⟩ ⟨5000⟩ ⟨10000⟩ = true ∧
    independenciaYTopeIngresosAuditoraArt196 ⟨500⟩ ⟨2⟩ ⟨2001⟩ ⟨10000⟩ = false := by
  decide

example :
    habilitadoParaAuditoriaExternaArt197 false ⟨1051560⟩ ⟨500⟩ ⟨10000⟩ true ⟨1⟩ 5 3 = true ∧
    habilitadoParaAuditoriaExternaArt197 false ⟨1051561⟩ ⟨500⟩ ⟨10000⟩ true ⟨1⟩ 5 3 = false ∧
    habilitadoParaAuditoriaExternaArt197 false ⟨0⟩ ⟨3943350⟩ ⟨10000⟩ false ⟨0⟩ 0 0 = true ∧
    habilitadoParaAuditoriaExternaArt197 false ⟨0⟩ ⟨3943351⟩ ⟨10000⟩ false ⟨0⟩ 0 0 = false ∧
    habilitadoParaAuditoriaExternaArt197 false ⟨0⟩ ⟨5000000⟩ ⟨100000000⟩ false ⟨0⟩ 0 0 = true ∧
    habilitadoParaAuditoriaExternaArt197 false ⟨0⟩ ⟨5000001⟩ ⟨100000000⟩ false ⟨0⟩ 0 0 = false ∧
    habilitadoParaAuditoriaExternaArt197 false ⟨0⟩ ⟨0⟩ ⟨10000⟩ true ⟨0⟩ 0 0 = false ∧
    habilitadoParaAuditoriaExternaArt197 false ⟨0⟩ ⟨0⟩ ⟨10000⟩ false ⟨0⟩ 4 0 = false ∧
    habilitadoParaAuditoriaExternaArt197 false ⟨0⟩ ⟨0⟩ ⟨10000⟩ false ⟨0⟩ 0 2 = false ∧
    accesoYRemisionInformeAuditoriaArt199 true true = true ∧
    reservaYEjecucionAuditoriaEnSitioArt200 false true = true ∧
    deberesYArchivoAuditoriaExternaArt202 true ⟨6⟩ = false ∧
    deberesYArchivoAuditoriaExternaArt202 true ⟨7⟩ = true ∧
    deberesYArchivoAuditoriaExternaArt202 true ⟨8⟩ = true ∧
    asesoriaPorAuditorExternoPermitidaArt202_1 false true = true ∧
    responsabilidadCivilSolidariaMercadoArt205 true = true ∧
    infraccionAdministrativaSancionableSCVSArt206 true = true ∧
    esInfraccionAdministrativaCatalogadaArt207 0 = false ∧
    esInfraccionAdministrativaCatalogadaArt207 1 = true ∧
    esInfraccionAdministrativaCatalogadaArt207 29 = true ∧
    esInfraccionAdministrativaCatalogadaArt207 30 = false := by
  decide

example :
    sancionAdministrativaValidaArt208 .leve ⟨5⟩ false ⟨0⟩ ⟨0⟩ ⟨0⟩ ⟨0⟩ = false ∧
    sancionAdministrativaValidaArt208 .leve ⟨6⟩ false ⟨0⟩ ⟨0⟩ ⟨0⟩ ⟨0⟩ = true ∧
    sancionAdministrativaValidaArt208 .leve ⟨12⟩ false ⟨0⟩ ⟨0⟩ ⟨0⟩ ⟨0⟩ = true ∧
    sancionAdministrativaValidaArt208 .leve ⟨13⟩ false ⟨0⟩ ⟨0⟩ ⟨0⟩ ⟨0⟩ = false ∧
    sancionAdministrativaValidaArt208 .grave ⟨12⟩ false ⟨0⟩ ⟨0⟩ ⟨4⟩ ⟨1⟩ = false ∧
    sancionAdministrativaValidaArt208 .grave ⟨13⟩ true ⟨2000⟩ ⟨10000⟩ ⟨4⟩ ⟨1⟩ = true ∧
    sancionAdministrativaValidaArt208 .grave ⟨208⟩ false ⟨0⟩ ⟨0⟩ ⟨4⟩ ⟨1⟩ = true ∧
    sancionAdministrativaValidaArt208 .grave ⟨208⟩ true ⟨2001⟩ ⟨10000⟩ ⟨4⟩ ⟨1⟩ = false ∧
    sancionAdministrativaValidaArt208 .grave ⟨209⟩ false ⟨0⟩ ⟨0⟩ ⟨4⟩ ⟨1⟩ = false ∧
    sancionAdministrativaValidaArt208 .grave ⟨208⟩ false ⟨0⟩ ⟨0⟩ ⟨5⟩ ⟨1⟩ = false ∧
    sancionAdministrativaValidaArt208 .grave ⟨208⟩ false ⟨0⟩ ⟨0⟩ ⟨4⟩ ⟨2⟩ = false ∧
    sancionAdministrativaValidaArt208 .muyGrave ⟨208⟩ false ⟨0⟩ ⟨0⟩ ⟨10⟩ ⟨0⟩ = false ∧
    sancionAdministrativaValidaArt208 .muyGrave ⟨209⟩ true ⟨5000⟩ ⟨10000⟩ ⟨10⟩ ⟨0⟩ = true ∧
    sancionAdministrativaValidaArt208 .muyGrave ⟨418⟩ false ⟨0⟩ ⟨0⟩ ⟨10⟩ ⟨0⟩ = true ∧
    sancionAdministrativaValidaArt208 .muyGrave ⟨418⟩ true ⟨5001⟩ ⟨10000⟩ ⟨10⟩ ⟨0⟩ = false ∧
    sancionAdministrativaValidaArt208 .muyGrave ⟨419⟩ false ⟨0⟩ ⟨0⟩ ⟨10⟩ ⟨0⟩ = false ∧
    sancionAdministrativaValidaArt208 .muyGrave ⟨418⟩ false ⟨0⟩ ⟨0⟩ ⟨11⟩ ⟨0⟩ = false := by
  decide

example :
    sancionAuditoraYCambioFirmaArt208_1 1 false = true ∧
    sancionAuditoraYCambioFirmaArt208_1 2 true = true ∧
    sancionAuditoraYCambioFirmaArt208_1 2 false = false ∧
    sancionAuditoraYCambioFirmaArt208_1 3 true = true ∧
    sancionAuditoraYCambioFirmaArt208_1 4 true = false ∧
    efectoReincidenciaInfraccionArt209 .leve true ⟨1⟩ = "escala_a_grave" ∧
    efectoReincidenciaInfraccionArt209 .leve true ⟨2⟩ = "fuera_de_ventana" ∧
    efectoReincidenciaInfraccionArt209 .grave true ⟨3⟩ = "escala_a_muy_grave" ∧
    efectoReincidenciaInfraccionArt209 .grave true ⟨4⟩ = "fuera_de_ventana" ∧
    efectoReincidenciaInfraccionArt209 .muyGrave true ⟨10⟩ = "cancelacion_catastro" ∧
    recursoRevisionYResolucionArt210 ⟨7⟩ ⟨60⟩ = (true, false) ∧
    recursoRevisionYResolucionArt210 ⟨8⟩ ⟨60⟩ = (false, false) ∧
    recursoRevisionYResolucionArt210 ⟨7⟩ ⟨61⟩ = (true, true) ∧
    potestadSancionadoraCaducadaArt210_1 ⟨6⟩ = false ∧
    potestadSancionadoraCaducadaArt210_1 ⟨7⟩ = true ∧
    declaratoriaCaducidadProcedeArt210_2 true true = true ∧
    responsabilidadCivilPrescritaArt210_3 ⟨9⟩ = false ∧
    responsabilidadCivilPrescritaArt210_3 ⟨10⟩ = true ∧
    debeRemitirIndicioPenalArt212 true = true ∧
    presumeQuiebraFraudulentaIntermediarioArt216 true true = true ∧
    destinoMultasFondoPromocionArt218 true = true ∧
    distribucionFondoExentaImpuestoRentaArt219 true = true ∧
    exencionImpuestoRegistroLMVArt220 true = true := by
  decide

example :
    arancelMaximoRegistroLMVArt221 ⟨10000000⟩ = ⟨2500⟩ ∧
    arancelMaximoRegistroLMVArt221 ⟨400000000⟩ = ⟨78867⟩ ∧
    arancelRegistroEnTopeArt221 ⟨78867⟩ ⟨400000000⟩ = true ∧
    arancelRegistroEnTopeArt221 ⟨78868⟩ ⟨400000000⟩ = false ∧
    inscripcionEmisionCatastroArt222 true true = true ∧
    cumpleDeberesConflictoInteresArt222_2 true true 1 1 = false ∧
    cumpleDeberesConflictoInteresArt222_2 true true 2 0 = false ∧
    cumpleDeberesConflictoInteresArt222_2 true true 2 1 = true ∧
    directivoEInfraestructuraSinConflictoGrupoArt222_3 false false true = true ∧
    revelacionConflictoInteresValidaArt222_4 true = true ∧
    suspensionActoPresuntoConflictoArt222_5 true true = true ∧
    procedimientoInternoConflictosArt222_6 true = true ∧
    procedeIntervencionSCVSArt222_7 0 = false ∧
    procedeIntervencionSCVSArt222_7 1 = true ∧
    procedeIntervencionSCVSArt222_7 9 = true ∧
    procedeIntervencionSCVSArt222_7 10 = false ∧
    validezActoEntidadIntervenidaArt222_8 true true = true ∧
    validezActoEntidadIntervenidaArt222_8 true false = false ∧
    denominacionExclusivaMercadoPermitidaDG2 true false = false ∧
    cuentaConReglamentoOperacionesDG3 true = true ∧
    revelacionInfoSigiloBursatilPermitidaDG5 true false true false = true ∧
    publicidadMercadoValoresPermitidaDG6 false = true := by
  decide

example :
    inversionAseguradoraEnBolsaValidaDG7 false true true = true ∧
    inversionAseguradoraEnBolsaValidaDG7 false true false = false ∧
    impugnacionContenciosaResolucionDG8 true = true ∧
    cumpleNormasPrudenciaMercadoDG9 true true = true ∧
    prestaFacilidadesControlSCVSDG10 true = true ∧
    circulacionYEficaciaValorDG11 .aLaOrden true = (true, "endoso") ∧
    transferenciaYGravamenAnotacionCuentaDG12 true true = true ∧
    arbitrajeMercadoValoresProcedeDG13 true true = true ∧
    prevaleceLeyMercadoValoresDG14 true = true ∧
    comprobanteElectronicoNegociableDG16 true true = true ∧
    actoMedianteFideicomisoPermitidoDG17 false = true ∧
    procedeCreacionBolsaPublicaDG18 true = true ∧
    arancelCesionGarantiaEnTopeDG20 false ⟨50⟩ ⟨10000⟩ = true ∧
    arancelCesionGarantiaEnTopeDG20 false ⟨51⟩ ⟨10000⟩ = false ∧
    arancelCesionGarantiaEnTopeDG20 true ⟨2000⟩ ⟨100⟩ = true ∧
    arancelCesionGarantiaEnTopeDG20 true ⟨2001⟩ ⟨100⟩ = false ∧
    depositoTransitorioCumplePlazoDT1 true ⟨1⟩ = false ∧
    depositoTransitorioCumplePlazoDT1 true ⟨2⟩ = true ∧
    topesConcentracionIngresosTransitoriaDT2 true ⟨1⟩ ⟨5000⟩ ⟨10000⟩ = true ∧
    topesConcentracionIngresosTransitoriaDT2 true ⟨2⟩ ⟨2000⟩ ⟨10000⟩ = true ∧
    topesConcentracionIngresosTransitoriaDT2 true ⟨2⟩ ⟨2001⟩ ⟨10000⟩ = false ∧
    topesConcentracionIngresosTransitoriaDT2 false ⟨1⟩ ⟨5000⟩ ⟨10000⟩ = true ∧
    topesConcentracionIngresosTransitoriaDT2 false ⟨2⟩ ⟨2500⟩ ⟨10000⟩ = true ∧
    topesConcentracionIngresosTransitoriaDT2 false ⟨2⟩ ⟨2501⟩ ⟨10000⟩ = false ∧
    integracionJPRFEnPlazoLeySN_DT1 ⟨30⟩ = true ∧
    integracionJPRFEnPlazoLeySN_DT1 ⟨31⟩ = false ∧
    ratificacionNormasEnPlazoLeySN_DT2 ⟨180⟩ = true ∧
    ratificacionNormasEnPlazoLeySN_DT2 ⟨181⟩ = false ∧
    transicionBolsaSAAutorizadaLeySN_DT3 true ⟨90⟩ = (true, false) ∧
    transicionBolsaSAAutorizadaLeySN_DT3 true ⟨91⟩ = (false, true) := by
  decide

end LeyesEc.Fase7B.NivelA.COMF.Bloque08
