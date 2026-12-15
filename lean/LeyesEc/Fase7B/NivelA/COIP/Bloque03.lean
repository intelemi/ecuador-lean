import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COIP.Bloque03

Formalización granular integral de las 99 unidades del Bloque03 del
**Código Orgánico Integral Penal (COIP)** (`codigo-organico-integral-penal`, Arts. 212–306):
- Libro I, Título IV, Capítulo II: Delitos contra los derechos de libertad (suplantación de
  identidad y tráfico ilícito de migrantes, Arts. 212–213)
- Libro I, Título IV, Capítulo III: Delitos contra los derechos del buen vivir (manipulación
  genética, salud, medicamentos caducados/falsificados, desatención médica, sustancias
  catalogadas sujetas a fiscalización, delitos informáticos y ciberseguridad, engaño al
  comprador, juegos de azar, patrimonio cultural, seguridad social, Arts. 214–244)
- Libro I, Título IV, Capítulo IV: Delitos contra el ambiente y la naturaleza o Pacha Mama
  (áreas protegidas, incendios, flora y fauna, patrimonio genético, fauna urbana, agua,
  suelo, desechos peligrosos, falsedad ambiental, personas jurídicas, minería ilícita e
  hidrocarburos, Arts. 245–267.1)
- Libro I, Título IV, Capítulo V: Delitos contra la responsabilidad ciudadana (prevaricato,
  perjurio y falso testimonio, obstrucción a la justicia, fraude procesal, evasión, ingreso
  de artículos prohibidos, omisión de denuncia, peculado, enriquecimiento ilícito, cohecho,
  concusión, incumplimiento de decisiones, ataque o resistencia, tráfico de influencias,
  testaferrismo, delitos militares/policiales, enriquecimiento privado no justificado,
  defraudación tributaria y aduanera, falsificación de moneda, Arts. 268–306).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COIP.Bloque03

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-integral-penal"
def codigoPadre : String := "COIP"
def bloqueId : String := "Bloque03"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-212", "art-213", "art-214", "art-215", "art-216", "art-217", "art-217-1", "art-218"
  , "art-219", "art-220", "art-221", "art-222", "art-223", "art-224", "art-225", "art-228"
  , "art-229", "art-230", "art-231", "art-232", "art-233", "art-234", "art-234-1", "art-234-2"
  , "art-234-3", "art-234-4", "art-235", "art-236", "art-237", "art-238", "art-239", "art-240"
  , "art-241", "art-242", "art-243", "art-244", "art-245", "art-246", "art-247", "art-248"
  , "art-249", "art-250", "art-250-1", "art-250-2", "art-250-3", "art-250-4", "art-251", "art-252"
  , "art-254", "art-255", "art-257", "art-258", "art-260", "art-261", "art-262", "art-263"
  , "art-264", "art-264-1", "art-265", "art-266", "art-267", "art-267-1", "art-268", "art-269"
  , "art-270", "art-270-1", "art-271", "art-272", "art-273", "art-274", "art-275", "art-276"
  , "art-277", "art-278", "art-279", "art-280", "art-281", "art-282", "art-283", "art-284"
  , "art-285", "art-286", "art-287", "art-288", "art-289", "art-290", "art-291", "art-292"
  , "art-293", "art-294", "art-295", "art-297", "art-298", "art-299", "art-302", "art-303"
  , "art-304", "art-305", "art-306"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Rango tipado de sanción penal en su unidad legal exacta. -/
inductive RangoPena where
  | exento
  | dias (minimo maximo : Dias)
  | meses (minimo maximo : Meses)
  | anios (minimo maximo : Anios)
  | trabajoComunitario (minimo maximo : Horas)
  deriving DecidableEq, Repr, BEq

/-- Rango de multa expresado en Salarios Básicos Unificados (SBU). -/
structure RangoMultaSBU where
  minimo : SBU
  maximo : SBU
  deriving DecidableEq, Repr, BEq

/-- Sanción aplicable a persona jurídica según la configuración típica. -/
inductive SancionPersonaJuridica where
  | ninguna
  | extincion
  | disolucion
  | clausuraTemporalHastaPago
  | multaYExtincion (multa : RangoMultaSBU)
  | multaYDisolucionLiquidacion (multa : RangoMultaSBU)
  | multaYClausuraTemporal (multa : RangoMultaSBU)
  | multaYClausuraTemporalDias (multa : RangoMultaSBU) (diasMin diasMax : Dias)
  | multaYClausuraDefinitiva (multa : RangoMultaSBU)
  | multaSola (multa : RangoMultaSBU)
  | intervencionYMultaPorEmpleado (multaPorEmpleado : RangoMultaSBU)
  deriving DecidableEq, Repr, BEq

/-- Escala cuantitativa legal para sustancias catalogadas o hidrocarburos. -/
inductive EscalaTrafico where
  | minima
  | mediana
  | alta
  | gran
  deriving DecidableEq, Repr, BEq

/-- Modalidad de manipulación genética (Art. 214). -/
inductive ModalidadGeneticaArt214 where
  | manipulacionGenotipo
  | terapiaCelulasGerminales
  | clonacionHumana
  deriving DecidableEq, Repr, BEq

/-- Categoría de productos caducados (Art. 217). -/
inductive TipoProductoCaducadoArt217 where
  | medicamentoODispositivo
  | productoUsoOConsumoHumano
  deriving DecidableEq, Repr, BEq

/-- Conceptos informáticos definidos legalmente (Art. 234.4). -/
inductive ConceptoInformaticoArt234_4 where
  | contenidoDigital
  | datosDeTrafico
  | proveedorDeServicios
  | sistemaInformatico
  deriving DecidableEq, Repr, BEq

/-- Modalidades de ataque a bienes informáticos (Art. 234.2). -/
inductive DelitoBaseInfraCriticaArt234_2 where
  | integridadSistemaGeneralArt232
  | integridadSistemaPublicoOSeguridadArt232
  | accesoNoConsentidoArt234
  | falsificacionInformaticaArt234_1
  deriving DecidableEq, Repr, BEq

/-- Modalidad de atentado al patrimonio genético (Art. 248). -/
inductive ModalidadPatrimonioGeneticoArt248 where
  | accesoNoAutorizado
  | erosionGenetica
  | perdidaGenetica
  deriving DecidableEq, Repr, BEq

/-- Nivel de desabastecimiento de hidrocarburos (Art. 262). -/
inductive AlcanceDesabastecimientoArt262 where
  | localOParcial
  | cantonMismaProvinciaOServiciosEsenciales
  | dosOMasProvinciasOFinGDO
  deriving DecidableEq, Repr, BEq

/-- Grupo de numerales de defraudación tributaria (Art. 298). -/
inductive GrupoDefraudacionArt298 where
  | numerales1a11
  | numerales12a14
  | numerales15a17
  | numerales18a20
  deriving DecidableEq, Repr, BEq

/-- Resultado estructurado de pena privativa y multa en SBU. -/
structure SancionPenalYSBU where
  pena : RangoPena
  multa : Option RangoMultaSBU
  inhabilitacionMeses : Meses
  deriving DecidableEq, Repr, BEq

/-- Fija el rango al máximo legal (`max` en la misma unidad). -/
def fijarMaximoRango (r : RangoPena) : RangoPena :=
  match r with
  | .exento => .exento
  | .dias _ maxD => .dias maxD maxD
  | .meses _ maxM => .meses maxM maxM
  | .anios _ maxA => .anios maxA maxA
  | .trabajoComunitario _ maxH => .trabajoComunitario maxH maxH

/-- Aumenta el máximo del rango en un tercio de forma entera exacta (convirtiendo años a meses). -/
def aumentarMaximoUnTercio (r : RangoPena) : RangoPena :=
  match r with
  | .exento => .exento
  | .dias _ maxD =>
      let m := maxD.valor + maxD.valor / 3
      .dias ⟨m⟩ ⟨m⟩
  | .meses _ maxM =>
      let m := maxM.valor + maxM.valor / 3
      .meses ⟨m⟩ ⟨m⟩
  | .anios _ maxA =>
      let m := maxA.valor * 16
      .meses ⟨m⟩ ⟨m⟩
  | .trabajoComunitario _ maxH =>
      let m := maxH.valor + maxH.valor / 3
      .trabajoComunitario ⟨m⟩ ⟨m⟩

-- ============================================================================
-- 2. Funciones ejecutables por artículo o grupo estrecho
-- ============================================================================

/-- Art. 212: suplantación de identidad para beneficio en perjuicio de persona (`1` a `3` años). -/
def penaSuplantacionIdentidadArt212 (conBeneficioYPerjuicio : Bool) : RangoPena :=
  if conBeneficioYPerjuicio then .anios ⟨1⟩ ⟨3⟩ else .exento

/-- Art. 213: tráfico ilícito de migrantes (`7`–`10`, `10`–`13` NNA/vulnerable, `22`–`26` muerte). -/
def penaTraficoMigrantesArt213
    (conFinEconomicoOFacilitacion sobreNNAOVulnerable provocoMuerte : Bool) : RangoPena :=
  if !conFinEconomicoOFacilitacion then .exento
  else if provocoMuerte then .anios ⟨22⟩ ⟨26⟩
  else if sobreNNAOVulnerable then .anios ⟨10⟩ ⟨13⟩
  else .anios ⟨7⟩ ⟨10⟩

def sancionJuridicaTraficoMigrantesArt213 (responsable : Bool) : SancionPersonaJuridica :=
  if responsable then .extincion else .ninguna

/-- Art. 214: manipulación genética, terapia germinal y clonación humana. -/
def penaManipulacionGeneticaArt214
    (mod : ModalidadGeneticaArt214) (finalidadPrevenirOCombatirEnfermedad : Bool) : RangoPena :=
  match mod with
  | .manipulacionGenotipo =>
      if finalidadPrevenirOCombatirEnfermedad then .exento else .anios ⟨3⟩ ⟨5⟩
  | .terapiaCelulasGerminales =>
      if finalidadPrevenirOCombatirEnfermedad then .exento else .anios ⟨5⟩ ⟨7⟩
  | .clonacionHumana => .anios ⟨7⟩ ⟨10⟩

/-- Art. 215: daño permanente a la salud con elementos biológicos, químicos o radioactivos. -/
def penaDanoPermanenteSaludArt215 (danoIrreparablePermanente : Bool) : RangoPena :=
  if danoIrreparablePermanente then .anios ⟨7⟩ ⟨10⟩ else .exento

/-- Art. 216: alteración de alimentos o bebidas (`3`–`5` años doloso; `2`–`6` meses culposo). -/
def penaContaminacionAlimentosArt216 (poneEnRiesgoVidaOSalud esCulposa : Bool) : RangoPena :=
  if !poneEnRiesgoVidaOSalud then .exento
  else if esCulposa then .meses ⟨2⟩ ⟨6⟩
  else .anios ⟨3⟩ ⟨5⟩

/-- Art. 217: medicamentos o productos de consumo humano caducados. -/
def penaProductosCaducadosArt217
    (tipo : TipoProductoCaducadoArt217)
    (esProfesionalSalud provocoMuerte : Bool) : SancionPenalYSBU :=
  if provocoMuerte then
    { pena := .anios ⟨10⟩ ⟨13⟩, multa := none, inhabilitacionMeses := ⟨0⟩ }
  else
    match tipo with
    | .medicamentoODispositivo =>
        if esProfesionalSalud then
          { pena := .anios ⟨3⟩ ⟨5⟩, multa := none, inhabilitacionMeses := ⟨6⟩ }
        else
          { pena := .meses ⟨6⟩ ⟨24⟩, multa := none, inhabilitacionMeses := ⟨0⟩ }
    | .productoUsoOConsumoHumano =>
        { pena := .meses ⟨6⟩ ⟨12⟩, multa := none, inhabilitacionMeses := ⟨0⟩ }

def sancionJuridicaCaducadosArt217 (responsable : Bool) : SancionPersonaJuridica :=
  if responsable then .multaYExtincion { minimo := ⟨30⟩, maximo := ⟨50⟩ } else .ninguna

/-- Art. 217.1: medicamentos, dispositivos o productos falsificados o adulterados. -/
def penaProductosFalsificadosArt217_1
    (esProfesionalSalud provocoMuerte : Bool) : SancionPenalYSBU :=
  if provocoMuerte then
    { pena := .anios ⟨10⟩ ⟨13⟩, multa := none, inhabilitacionMeses := ⟨0⟩ }
  else if esProfesionalSalud then
    { pena := .anios ⟨7⟩ ⟨10⟩, multa := none, inhabilitacionMeses := ⟨12⟩ }
  else
    { pena := .anios ⟨5⟩ ⟨7⟩, multa := none, inhabilitacionMeses := ⟨0⟩ }

def sancionJuridicaFalsificadosArt217_1 (responsable : Bool) : SancionPersonaJuridica :=
  if responsable then .multaYExtincion { minimo := ⟨50⟩, maximo := ⟨100⟩ } else .ninguna

/-- Art. 218: desatención del servicio de salud en emergencia (`1`–`3` años; `13`–`16` si muerte). -/
def penaDesatencionEmergenciaArt218
    (enObligacionYCapacidadDeAtender provocoMuerte : Bool) : RangoPena :=
  if !enObligacionYCapacidadDeAtender then .exento
  else if provocoMuerte then .anios ⟨13⟩ ⟨16⟩
  else .anios ⟨1⟩ ⟨3⟩

def sancionJuridicaDesatencionArt218 (responsable : Bool) : SancionPersonaJuridica :=
  if responsable then .multaYClausuraTemporal { minimo := ⟨30⟩, maximo := ⟨50⟩ } else .ninguna

/-- Art. 219: producción ilícita de sustancias estupefacientes/psicotrópicas o precursores. -/
def penaProduccionIlicitaSustanciasArt219
    (tieneAutorizacion esPrecursorQuimico : Bool) : SancionPenalYSBU :=
  if tieneAutorizacion then
    { pena := .exento, multa := none, inhabilitacionMeses := ⟨0⟩ }
  else if esPrecursorQuimico then
    { pena := .anios ⟨7⟩ ⟨10⟩, multa := some { minimo := ⟨20⟩, maximo := ⟨30⟩ }, inhabilitacionMeses := ⟨0⟩ }
  else
    { pena := .anios ⟨13⟩ ⟨16⟩, multa := none, inhabilitacionMeses := ⟨0⟩ }

/-- Art. 220: tráfico ilícito de sustancias catalogadas por escalas, precursores y eximentes. -/
def penaBaseEscalaSustanciasArt220 (escala : EscalaTrafico) : RangoPena :=
  match escala with
  | .minima => .anios ⟨3⟩ ⟨5⟩
  | .mediana => .anios ⟨5⟩ ⟨7⟩
  | .alta => .anios ⟨19⟩ ⟨22⟩
  | .gran => .anios ⟨22⟩ ⟨26⟩

def penaTraficoSustanciasArt220
    (tieneAutorizacion usoConsumoPersonal cannabisTerapeuticoConDiagnostico : Bool)
    (esPrecursor entregaANinosNinasAdolescentes : Bool)
    (escala : EscalaTrafico) : RangoPena :=
  if tieneAutorizacion || usoConsumoPersonal || cannabisTerapeuticoConDiagnostico then .exento
  else
    let base := if esPrecursor then .anios ⟨7⟩ ⟨10⟩ else penaBaseEscalaSustanciasArt220 escala
    if entregaANinosNinasAdolescentes then aumentarMaximoUnTercio base else base

/-- Art. 221: organización o financiamiento de producción o tráfico ilícito (`16`–`19` años, `600`–`1200` SBU). -/
def sancionFinanciamientoTraficoArt221 (participaEnFinanciamientoODireccion : Bool) : SancionPenalYSBU :=
  if participaEnFinanciamientoODireccion then
    { pena := .anios ⟨16⟩ ⟨19⟩, multa := some { minimo := ⟨600⟩, maximo := ⟨1200⟩ }, inhabilitacionMeses := ⟨0⟩ }
  else
    { pena := .exento, multa := none, inhabilitacionMeses := ⟨0⟩ }

/-- Art. 222: siembra o cultivo con fines de comercialización (`1`–`3` años salvo excepción legal). -/
def penaSiembraCultivoArt222 (finesComercializacion excepcionLeyDrogas : Bool) : RangoPena :=
  if !finesComercializacion || excepcionLeyDrogas then .exento else .anios ⟨1⟩ ⟨3⟩

/-- Art. 223: suministro de sustancias mediante engaño, violencia o sin consentimiento (`1`–`3` años). -/
def penaSuministroIlicitoArt223 (enganoViolenciaOSinConsentimiento : Bool) : RangoPena :=
  if enganoViolenciaOSinConsentimiento then .anios ⟨1⟩ ⟨3⟩ else .exento

/-- Art. 224: prescripción injustificada (`1`–`3` años; `3`–`5` a grupo de atención prioritaria). -/
def penaPrescripcionInjustificadaArt224
    (sinCausaJustificada destinatarioVulnerable : Bool) : RangoPena :=
  if !sinCausaJustificada then .exento
  else if destinatarioVulnerable then .anios ⟨3⟩ ⟨5⟩
  else .anios ⟨1⟩ ⟨3⟩

/-- Art. 225: acciones de mala fe para incriminar (`5`–`7` años; máximo si servidor público o finge). -/
def penaIncriminacionMalaFeArt225 (servidorOFingeOrdenes : Bool) : RangoPena :=
  let base : RangoPena := .anios ⟨5⟩ ⟨7⟩
  if servidorOFingeOrdenes then fijarMaximoRango base else base

/-- Art. 229: revelación ilegal de base de datos (`1`–`3` años; `3`–`5` servidor/financiero/contratista). -/
def penaRevelacionBaseDatosArt229 (servidorFinancieroOContratista : Bool) : RangoPena :=
  if servidorFinancieroOContratista then .anios ⟨3⟩ ⟨5⟩ else .anios ⟨1⟩ ⟨3⟩

/-- Art. 230: interceptación ilegal de datos, phishing o clonación de tarjetas (`3`–`5` años). -/
def penaInterceptacionYPhishingArt230 (tieneOrdenJudicialPrevia : Bool) : RangoPena :=
  if tieneOrdenJudicialPrevia then .exento else .anios ⟨3⟩ ⟨5⟩

/-- Art. 231: transferencia electrónica de activo patrimonial no consentida (`3`–`5` años). -/
def penaTransferenciaElectronicaIlicitaArt231 (animoLucroYNoConsentida : Bool) : RangoPena :=
  if animoLucroYNoConsentida then .anios ⟨3⟩ ⟨5⟩ else .exento

/-- Art. 232: ataque a la integridad de sistemas informáticos (`3`–`5`, `5`–`7` servicio público/seguridad). -/
def penaAtaqueIntegridadInformaticaArt232
    (evaluacionSeguridadConsentidaLeyCiberseguridad servicioPublicoOSeguridad : Bool) : RangoPena :=
  if evaluacionSeguridadConsentidaLeyCiberseguridad then .exento
  else if servicioPublicoOSeguridad then .anios ⟨5⟩ ⟨7⟩
  else .anios ⟨3⟩ ⟨5⟩

/-- Art. 233: delitos contra información pública clasificada o reservada. -/
def penaInfoClasificadaArt233
    (destruyeOInutiliza servidorObtienePorMedioElectronico revelaReservadaSeguridadEstado : Bool) : SancionPenalYSBU :=
  if revelaReservadaSeguridadEstado then
    { pena := .anios ⟨7⟩ ⟨10⟩, multa := none, inhabilitacionMeses := ⟨6⟩ }
  else if destruyeOInutiliza then
    { pena := .anios ⟨5⟩ ⟨7⟩, multa := none, inhabilitacionMeses := ⟨0⟩ }
  else if servidorObtienePorMedioElectronico then
    { pena := .anios ⟨3⟩ ⟨5⟩, multa := none, inhabilitacionMeses := ⟨0⟩ }
  else
    { pena := .exento, multa := none, inhabilitacionMeses := ⟨0⟩ }

/-- Art. 234: acceso no consentido a sistema informático, telemático o de telecomunicaciones (`3`–`5` años). -/
def penaAccesoNoConsentidoArt234 (sinAutorizacionOContraVoluntad : Bool) : RangoPena :=
  if sinAutorizacionOContraVoluntad then .anios ⟨3⟩ ⟨5⟩ else .exento

/-- Art. 234.1: falsificación informática de datos o documentos (`3`–`5` años). -/
def penaFalsificacionInformaticaArt234_1 (intencionEnganoOPerjuicio : Bool) : RangoPena :=
  if intencionEnganoOPerjuicio then .anios ⟨3⟩ ⟨5⟩ else .exento

/-- Art. 234.2: agravante de un tercio de la pena máxima sobre infraestructura crítica. -/
def penaAgravadaInfraCriticaArt234_2
    (base : DelitoBaseInfraCriticaArt234_2) (perturbaGraveODuraderaInfraCritica : Bool) : RangoPena :=
  let r : RangoPena := match base with
    | .integridadSistemaGeneralArt232 => .anios ⟨3⟩ ⟨5⟩
    | .integridadSistemaPublicoOSeguridadArt232 => .anios ⟨5⟩ ⟨7⟩
    | .accesoNoConsentidoArt234 => .anios ⟨3⟩ ⟨5⟩
    | .falsificacionInformaticaArt234_1 => .anios ⟨3⟩ ⟨5⟩
  if perturbaGraveODuraderaInfraCritica then aumentarMaximoUnTercio r else r

/-- Art. 234.4: catálogo cerrado de cuatro conceptos informáticos definidos. -/
def esConceptoInformaticoDefinidoArt234_4 (c : ConceptoInformaticoArt234_4) : Bool :=
  match c with
  | .contenidoDigital => true
  | .datosDeTrafico => true
  | .proveedorDeServicios => true
  | .sistemaInformatico => true

/-- Art. 235: engaño al comprador (`6` meses a `1` año; persona jurídica `10`–`15` SBU). -/
def penaEnganoCompradorArt235 (entregaFraudulenta : Bool) : RangoPena :=
  if entregaFraudulenta then .meses ⟨6⟩ ⟨12⟩ else .exento

def sancionJuridicaEnganoCompradorArt235 (responsable : Bool) : SancionPersonaJuridica :=
  if responsable then .multaSola { minimo := ⟨10⟩, maximo := ⟨15⟩ } else .ninguna

/-- Art. 236: casinos, salas de juego y apuestas (`1`–`3` años; simulando sin lucro `3`–`5` años). -/
def penaCasinosJuegosAzarArt236 (simulaSinFinesDeLucro : Bool) : RangoPena :=
  if simulaSinFinesDeLucro then .anios ⟨3⟩ ⟨5⟩ else .anios ⟨1⟩ ⟨3⟩

/-- Art. 237: destrucción de bienes del patrimonio cultural (`1`–`3` años; máximo si irreparable). -/
def penaDestruccionPatrimonioCulturalArt237 (imposibleReconstruccionORestauracion : Bool) : RangoPena :=
  let base : RangoPena := .anios ⟨1⟩ ⟨3⟩
  if imposibleReconstruccionORestauracion then fijarMaximoRango base else base

def sancionJuridicaPatrimonioCulturalArt237 (responsable : Bool) : SancionPersonaJuridica :=
  if responsable then .disolucion else .ninguna

/-- Art. 238: transporte y comercialización ilícita de patrimonio cultural (`5`–`7` años; `7`–`10` arqueológicos). -/
def penaTraficoPatrimonioCulturalArt238 (esBienArqueologico : Bool) : RangoPena :=
  if esBienArqueologico then .anios ⟨7⟩ ⟨10⟩ else .anios ⟨5⟩ ⟨7⟩

/-- Art. 239: falsificación o adulteración de bienes del patrimonio cultural (`6` meses a `2` años). -/
def penaFalsificacionPatrimonioCulturalArt239 (falsificaOAdultera : Bool) : RangoPena :=
  if falsificaOAdultera then .meses ⟨6⟩ ⟨24⟩ else .exento

/-- Art. 240: sustracción de bienes del patrimonio cultural (`3`–`5`, `5`–`7` fuerza, `7`–`10` violencia). -/
def penaSustraccionPatrimonioCulturalArt240 (conFuerzaEnCosas conViolenciaOAmenaza : Bool) : RangoPena :=
  if conViolenciaOAmenaza then .anios ⟨7⟩ ⟨10⟩
  else if conFuerzaEnCosas then .anios ⟨5⟩ ⟨7⟩
  else .anios ⟨3⟩ ⟨5⟩

/-- Art. 241: impedimento o limitación del derecho a huelga (`2`–`6` meses; `6`–`12` meses con violencia). -/
def penaImpedimentoHuelgaArt241 (conFuerzaViolenciaOIntimidacion : Bool) : RangoPena :=
  if conFuerzaViolenciaOIntimidacion then .meses ⟨6⟩ ⟨12⟩ else .meses ⟨2⟩ ⟨6⟩

/-- Art. 242: retención ilegal de aportes o descuentos del IESS por más de `90` días (`1`–`3` años). -/
def plazoMaximoDepositoIESSDiasArt242 : Dias := ⟨90⟩

def penaRetencionAportesIESSArt242 (diasDesdeRetencion : Dias) (depositado : Bool) : RangoPena :=
  if !depositado && decide (diasDesdeRetencion.valor > plazoMaximoDepositoIESSDiasArt242.valor) then
    .anios ⟨1⟩ ⟨3⟩
  else
    .exento

def sancionJuridicaRetencionIESSArt242 (responsable : Bool) : SancionPersonaJuridica :=
  if responsable then .clausuraTemporalHastaPago else .ninguna

/-- Art. 243: falta de afiliación al IESS por persona jurídica tras `48` horas desde notificación (`3`–`5` SBU/empleado). -/
def terminoPagoNotificacionIESSHorasArt243 : Horas := ⟨48⟩

def sancionJuridicaFaltaAfiliacionArt243
    (horasDesdeNotificacion : Horas) (abonoValor : Bool) : SancionPersonaJuridica :=
  if !abonoValor && decide (horasDesdeNotificacion.valor > terminoPagoNotificacionIESSHorasArt243.valor) then
    .intervencionYMultaPorEmpleado { minimo := ⟨3⟩, maximo := ⟨5⟩ }
  else
    .ninguna

/-- Art. 244: falta de afiliación por empleador (`30` días desde inicio + `48` horas tras notificación, `3`–`7` días). -/
def plazoAfiliacionInicialDiasArt244 : Dias := ⟨30⟩
def terminoPagoTrasNotificacionHorasArt244 : Horas := ⟨48⟩

def penaFaltaAfiliacionEmpleadorArt244
    (diasLabores : Dias) (horasDesdeNotificacion : Horas) (abonoValor : Bool) : RangoPena :=
  if !abonoValor
      && decide (diasLabores.valor > plazoAfiliacionInicialDiasArt244.valor)
      && decide (horasDesdeNotificacion.valor > terminoPagoTrasNotificacionHorasArt244.valor) then
    .dias ⟨3⟩ ⟨7⟩
  else
    .exento

/-- Art. 245: invasión de áreas del SNAP o ecosistemas frágiles (`1`–`3` años; máximo agravado). -/
def penaInvasionAreasProtegidasArt245 (danosGravesOEngano : Bool) : RangoPena :=
  let base : RangoPena := .anios ⟨1⟩ ⟨3⟩
  if danosGravesOEngano then fijarMaximoRango base else base

/-- Art. 246: incendios forestales y de vegetación (`1`–`3`, máximo `+1/3` en SNAP/frágiles, `3`–`6`m culposo, `13`–`16` muerte). -/
def penaIncendiosForestalesArt246
    (quemaComunitariaPermitida seVolvioIncontrolableCulposa enSNAPConErosionOEspecies provocoMuerte : Bool) : RangoPena :=
  if provocoMuerte then .anios ⟨13⟩ ⟨16⟩
  else if quemaComunitariaPermitida then
    if seVolvioIncontrolableCulposa then .meses ⟨3⟩ ⟨6⟩ else .exento
  else
    let base : RangoPena := .anios ⟨1⟩ ⟨3⟩
    if enSNAPConErosionOEspecies then aumentarMaximoUnTercio base else base

/-- Art. 247: delitos contra la flora y fauna silvestres (`1`–`3` años, máximo agravado, eximente subsistencia). -/
def penaFloraFaunaSilvestreArt247
    (subsistenciaOMedicinaTradicionalNoComercial tieneAgravanteAmbiental : Bool) : RangoPena :=
  if subsistenciaOMedicinaTradicionalNoComercial then .exento
  else
    let base : RangoPena := .anios ⟨1⟩ ⟨3⟩
    if tieneAgravanteAmbiental then fijarMaximoRango base else base

/-- Art. 248: atentado contra el patrimonio genético (`3`–`5` años; acceso con fin comercial `+1/3`). -/
def penaPatrimonioGeneticoArt248
    (mod : ModalidadPatrimonioGeneticoArt248) (finalidadComercial : Bool) : RangoPena :=
  let base : RangoPena := .anios ⟨3⟩ ⟨5⟩
  match mod with
  | .accesoNoAutorizado => if finalidadComercial then aumentarMaximoUnTercio base else base
  | .erosionGenetica => base
  | .perdidaGenetica => base

/-- Art. 249: lesiones a animal de fauna urbana (`2`–`6`m o `6`–`12`m crueldad; máximo agravado; eximente fuerza mayor). -/
def penaLesionesFaunaUrbanaArt249
    (excepcionMedicaOFuerzaMayorConEspecialista crueldadOTortura algunaCircunstanciaAgravante : Bool) : RangoPena :=
  if excepcionMedicaOFuerzaMayorConEspecialista then .exento
  else
    let base : RangoPena := if crueldadOTortura then .meses ⟨6⟩ ⟨12⟩ else .meses ⟨2⟩ ⟨6⟩
    if algunaCircunstanciaAgravante then fijarMaximoRango base else base

/-- Art. 250: abuso sexual contra animal de fauna urbana (`6`–`12` meses; `1`–`3` años si muerte). -/
def penaAbusoSexualAnimalArt250 (provocoMuerte : Bool) : RangoPena :=
  if provocoMuerte then .anios ⟨1⟩ ⟨3⟩ else .meses ⟨6⟩ ⟨12⟩

/-- Art. 250.1: muerte a animal de fauna urbana (`6`–`12` meses; `1`–`3` años crueldad; máximo agravado). -/
def penaMuerteAnimalArt250_1
    (excepcionEutanasiaOConsumoConEspecialista actosDeCrueldad algunaCircunstanciaAgravante : Bool) : RangoPena :=
  if excepcionEutanasiaOConsumoConEspecialista then .exento
  else
    let base : RangoPena := if actosDeCrueldad then .anios ⟨1⟩ ⟨3⟩ else .meses ⟨6⟩ ⟨12⟩
    if algunaCircunstanciaAgravante then fijarMaximoRango base else base

/-- Art. 250.2: peleas de perros u otros animales de fauna urbana (`2`–`6`m, `6`–`12`m mutilación, `1`–`3`a muerte). -/
def penaPeleasAnimalesArt250_2
    (espectaculoAutorizadoSinFinMuerte causoMutilacionOLesionPermanente causoMuerte : Bool) : RangoPena :=
  if espectaculoAutorizadoSinFinMuerte then .exento
  else if causoMuerte then .anios ⟨1⟩ ⟨3⟩
  else if causoMutilacionOLesionPermanente then .meses ⟨6⟩ ⟨12⟩
  else .meses ⟨2⟩ ⟨6⟩

/-- Art. 250.3: abandono de animal de compañía (`20` a `50` horas de trabajo comunitario). -/
def penaAbandonoAnimalArt250_3 (abandonoAnimalCompania : Bool) : RangoPena :=
  if abandonoAnimalCompania then .trabajoComunitario ⟨20⟩ ⟨50⟩ else .exento

/-- Art. 250.4: daño temporal o deterioro grave a salud de animal de fauna urbana (`50` a `100` horas). -/
def penaMaltratoTemporalAnimalArt250_4 (danoTemporalOSaludGrave : Bool) : RangoPena :=
  if danoTemporalOSaludGrave then .trabajoComunitario ⟨50⟩ ⟨100⟩ else .exento

/-- Art. 251: delitos contra el agua (`3`–`5` años; máximo si SNAP, lucro o daños extensos/permanentes). -/
def penaDelitoContraAguaArt251 (enSNAPAnimoLucroODanosExtensos : Bool) : RangoPena :=
  let base : RangoPena := .anios ⟨3⟩ ⟨5⟩
  if enSNAPAnimoLucroODanosExtensos then fijarMaximoRango base else base

/-- Art. 252: delitos contra el suelo (`3`–`5` años; máximo si SNAP, lucro o daños extensos/permanentes). -/
def penaDelitoContraSueloArt252 (enSNAPAnimoLucroODanosExtensos : Bool) : RangoPena :=
  let base : RangoPena := .anios ⟨3⟩ ⟨5⟩
  if enSNAPAnimoLucroODanosExtensos then fijarMaximoRango base else base

/-- Art. 254: gestión prohibida de sustancias, residuos o desechos peligrosos (`1`–`3`, `3`–`5`, `16`–`19` muerte). -/
def penaSustanciasPeligrosasArt254 (supuestoGraveNum1a4 provocoMuerte : Bool) : RangoPena :=
  if provocoMuerte then .anios ⟨16⟩ ⟨19⟩
  else if supuestoGraveNum1a4 then .anios ⟨3⟩ ⟨5⟩
  else .anios ⟨1⟩ ⟨3⟩

/-- Art. 255: falsedad u ocultamiento de información ambiental (`1`–`3` años; máximo servidor público). -/
def penaFalsedadAmbientalArt255 (esServidorPublicoEnFunciones : Bool) : RangoPena :=
  let base : RangoPena := .anios ⟨1⟩ ⟨3⟩
  if esServidorPublicoEnFunciones then fijarMaximoRango base else base

/-- Art. 257: obligación concomitante de restauración integral e indemnización y repetición estatal. -/
def exigeRestauracionYRepeticionAmbientalArt257
    (delitoAmbientalCometido estadoAsumioReparacion : Bool) : Bool × Bool :=
  (delitoAmbientalCometido, delitoAmbientalCometido && estadoAsumioReparacion)

/-- Art. 258: escala de sanciones a personas jurídicas en delitos ambientales según pena máxima privativa. -/
def umbralPenaMediaAmbientalAniosArt258 : Anios := ⟨3⟩
def umbralPenaGraveAmbientalAniosArt258 : Anios := ⟨5⟩

def sancionJuridicaAmbientalArt258 (penaMaximaPrivativaAnios : Anios) : SancionPersonaJuridica :=
  if penaMaximaPrivativaAnios.valor > umbralPenaGraveAmbientalAniosArt258.valor then
    .multaYClausuraDefinitiva { minimo := ⟨500⟩, maximo := ⟨1000⟩ }
  else if penaMaximaPrivativaAnios.valor > umbralPenaMediaAmbientalAniosArt258.valor then
    .multaYClausuraTemporal { minimo := ⟨200⟩, maximo := ⟨500⟩ }
  else
    .multaYClausuraTemporal { minimo := ⟨100⟩, maximo := ⟨300⟩ }

/-- Art. 260: actividad ilícita de recursos mineros (`16`–`20`, `13`–`16` artesanal, `22`–`26` daño ambiental, `26`–`30` GDO). -/
def sancionMineriaIlicitaArt260
    (esMineriaArtesanal tienePermisoLicito sinVinculoGDO ocasionoDanosAmbiente parteDeGDOOGrupoArmado : Bool) : SancionPenalYSBU :=
  if parteDeGDOOGrupoArmado then
    { pena := .anios ⟨26⟩ ⟨30⟩, multa := some { minimo := ⟨1000⟩, maximo := ⟨1500⟩ }, inhabilitacionMeses := ⟨0⟩ }
  else if ocasionoDanosAmbiente then
    { pena := .anios ⟨22⟩ ⟨26⟩, multa := none, inhabilitacionMeses := ⟨0⟩ }
  else if esMineriaArtesanal then
    if tienePermisoLicito && sinVinculoGDO then
      { pena := .exento, multa := none, inhabilitacionMeses := ⟨0⟩ }
    else
      { pena := .anios ⟨13⟩ ⟨16⟩, multa := none, inhabilitacionMeses := ⟨0⟩ }
  else
    { pena := .anios ⟨16⟩ ⟨20⟩, multa := none, inhabilitacionMeses := ⟨0⟩ }

/-- Art. 261: financiamiento o suministro de maquinaria para minería ilícita (`3`–`5` años). -/
def penaFinanciamientoMineriaIlicitaArt261 (financiaOSuministraMaquinaria : Bool) : RangoPena :=
  if financiaOSuministraMaquinaria then .anios ⟨3⟩ ⟨5⟩ else .exento

/-- Art. 262: paralización o suspensión injustificada de abastecimiento de hidrocarburos. -/
def penaParalizacionHidrocarburosArt262 (alcance : AlcanceDesabastecimientoArt262) : RangoPena :=
  match alcance with
  | .localOParcial => .anios ⟨1⟩ ⟨3⟩
  | .cantonMismaProvinciaOServiciosEsenciales => .anios ⟨3⟩ ⟨5⟩
  | .dosOMasProvinciasOFinGDO => .anios ⟨5⟩ ⟨7⟩

/-- Art. 263: adulteración fraudulenta o clandestina de calidad o cantidad de hidrocarburos (`1`–`3` años). -/
def penaAdulteracionHidrocarburosArt263 (adulteraCalidadOCantidad : Bool) : RangoPena :=
  if adulteraCalidadOCantidad then .anios ⟨1⟩ ⟨3⟩ else .exento

/-- Art. 264: tráfico/almacenamiento/comercialización ilegal de hidrocarburos por escalas. -/
def penaHidrocarburosArt264
    (transporteComunalSinReventa estructuraModificada finGDO : Bool)
    (escala : EscalaTrafico) : RangoPena :=
  if transporteComunalSinReventa then .exento
  else
    let base : RangoPena := match escala with
      | .minima => .anios ⟨1⟩ ⟨3⟩
      | .mediana => .anios ⟨3⟩ ⟨5⟩
      | .alta => .anios ⟨5⟩ ⟨7⟩
      | .gran => .anios ⟨7⟩ ⟨10⟩
    if finGDO then aumentarMaximoUnTercio base
    else if estructuraModificada then fijarMaximoRango base
    else base

/-- Art. 264.1: hidrocarburos en cantidades inferiores a la mínima escala (`30` días). -/
def penaHidrocarburosMenorMinimaArt264_1 (inferiorAMinimaEscala : Bool) : RangoPena :=
  if inferiorAMinimaEscala then .dias ⟨30⟩ ⟨30⟩ else .exento

/-- Art. 265: conductas del art. 264 en provincias fronterizas, puertos o mar territorial. -/
def penaHidrocarburosFronteraArt265
    (transporteComunalSinReventa finGDOOEvasionFrontera : Bool)
    (escala : EscalaTrafico) : RangoPena :=
  if transporteComunalSinReventa then .exento
  else
    let base : RangoPena := match escala with
      | .minima => .anios ⟨3⟩ ⟨5⟩
      | .mediana => .anios ⟨5⟩ ⟨7⟩
      | .alta => .anios ⟨7⟩ ⟨10⟩
      | .gran => .anios ⟨10⟩ ⟨13⟩
    if finGDOOEvasionFrontera then aumentarMaximoUnTercio base else base

/-- Art. 266: sustracción de hidrocarburos por escalas y agravante por peligro/daño (`+1/3`). -/
def penaSustraccionHidrocarburosArt266
    (peligroVidaDanoInfraODanoAmbiental : Bool)
    (escala : EscalaTrafico) : RangoPena :=
  let base : RangoPena := match escala with
    | .minima => .anios ⟨3⟩ ⟨5⟩
    | .mediana => .anios ⟨5⟩ ⟨7⟩
    | .alta => .anios ⟨7⟩ ⟨10⟩
    | .gran => .anios ⟨10⟩ ⟨13⟩
  if peligroVidaDanoInfraODanoAmbiental then aumentarMaximoUnTercio base else base

/-- Art. 267: responsabilidad de persona jurídica en hidrocarburos (`500`–`1000` SBU + `30`–`180`d o disolución). -/
def sancionJuridicaHidrocarburosArt267
    (constituidaParaDelinquir esReincidente : Bool) : SancionPersonaJuridica :=
  if constituidaParaDelinquir then .disolucion
  else if esReincidente then .multaYClausuraDefinitiva { minimo := ⟨500⟩, maximo := ⟨1000⟩ }
  else .multaYClausuraTemporalDias { minimo := ⟨500⟩, maximo := ⟨1000⟩ } ⟨30⟩ ⟨180⟩

/-- Art. 267.1: servidor público que revela información institucional hidrocarburífera (`3`–`5` años). -/
def penaRevelacionInfoHidrocarburosArt267_1 (servidorPublicoParaFacilitar : Bool) : RangoPena :=
  if servidorPublicoParaFacilitar then .anios ⟨3⟩ ⟨5⟩ else .exento

/-- Art. 268: prevaricato de jueces o árbitros (`5`–`7` años, `20`–`30` SBU, `12`m; `7`–`10` GDO/adm. pública). -/
def sancionPrevaricatoJuezArt268 (beneficioGDOODelitoAdminPublica : Bool) : SancionPenalYSBU :=
  let pena : RangoPena := if beneficioGDOODelitoAdminPublica then .anios ⟨7⟩ ⟨10⟩ else .anios ⟨5⟩ ⟨7⟩
  { pena := pena, multa := some { minimo := ⟨20⟩, maximo := ⟨30⟩ }, inhabilitacionMeses := ⟨12⟩ }

/-- Art. 269: prevaricato de abogados, defensores o procuradores (`1`–`3` años). -/
def penaPrevaricatoAbogadoArt269 (revelaSecretosOAbandonaYDefiendeOtra : Bool) : RangoPena :=
  if revelaSecretosOAbandonaYDefiendeOtra then .anios ⟨1⟩ ⟨3⟩ else .exento

/-- Art. 270: perjurio y falso testimonio (`1`–`3`, `3`–`5`, `5`–`7`, `7`–`10`; eximente procesado). -/
def penaPerjurioYFalsoTestimonioArt270
    (esSospechosoOProcesado bajoJuramento enCausaPenal : Bool) : RangoPena :=
  if esSospechosoOProcesado then .exento
  else if bajoJuramento then
    if enCausaPenal then .anios ⟨7⟩ ⟨10⟩ else .anios ⟨3⟩ ⟨5⟩
  else
    if enCausaPenal then .anios ⟨5⟩ ⟨7⟩ else .anios ⟨1⟩ ⟨3⟩

/-- Art. 270.1: obstrucción a la justicia (`5`–`7` años, `24`–`40` SBU; máximo en emergencia/excepción). -/
def sancionObstruccionJusticiaArt270_1 (enEmergenciaOEstadoExcepcion : Bool) : SancionPenalYSBU :=
  let base : RangoPena := .anios ⟨5⟩ ⟨7⟩
  let pena := if enEmergenciaOEstadoExcepcion then fijarMaximoRango base else base
  { pena := pena, multa := some { minimo := ⟨24⟩, maximo := ⟨40⟩ }, inhabilitacionMeses := ⟨0⟩ }

/-- Art. 271: acusación o denuncia declarada judicialmente maliciosa (`6`–`12` meses). -/
def penaDenunciaMaliciosaArt271 (declaradaMaliciosa : Bool) : RangoPena :=
  if declaradaMaliciosa then .meses ⟨6⟩ ⟨12⟩ else .exento

/-- Art. 272: fraude procesal y ocultamiento o alteración de pruebas (`1`–`3` años). -/
def penaFraudeProcesalArt272 (ocultaAlteraOEncubrePruebas : Bool) : RangoPena :=
  if ocultaAlteraOEncubrePruebas then .anios ⟨1⟩ ⟨3⟩ else .exento

/-- Art. 273: revelación de identidad de agente encubierto, informante, testigo o protegido. -/
def sancionRevelacionIdentidadProtegidoArt273 (ocasionoMuerteOLesionesGraves : Bool) : SancionPenalYSBU :=
  if ocasionoMuerteOLesionesGraves then
    { pena := .anios ⟨7⟩ ⟨10⟩, multa := some { minimo := ⟨40⟩, maximo := ⟨80⟩ }, inhabilitacionMeses := ⟨0⟩ }
  else
    { pena := .anios ⟨5⟩ ⟨7⟩, multa := some { minimo := ⟨24⟩, maximo := ⟨40⟩ }, inhabilitacionMeses := ⟨0⟩ }

/-- Art. 274: evasión o fuga (`1`–`3`, `3`–`5` servidor público, `6`–`12` meses culposa). -/
def penaEvasionFugaArt274 (esCulposa esServidorPublico : Bool) : RangoPena :=
  if esCulposa then .meses ⟨6⟩ ⟨12⟩
  else if esServidorPublico then .anios ⟨3⟩ ⟨5⟩
  else .anios ⟨1⟩ ⟨3⟩

/-- Art. 275: ingreso de artículos prohibidos a centros de privación de libertad. -/
def penaIngresoArticulosProhibidosArt275
    (autorizadoSNAISeguridadOMedico esArmaMunicionExplosivo esEquipoComunicacion esServidorVinculado : Bool) : RangoPena :=
  if autorizadoSNAISeguridadOMedico then .exento
  else if esServidorVinculado then
    -- Doble de la pena máxima establecida según categoría (14 años para armas, 10 comunicación, 6 resto).
    if esArmaMunicionExplosivo then .anios ⟨14⟩ ⟨14⟩
    else if esEquipoComunicacion then .anios ⟨10⟩ ⟨10⟩
    else .anios ⟨6⟩ ⟨6⟩
  else if esArmaMunicionExplosivo then .anios ⟨5⟩ ⟨7⟩
  else if esEquipoComunicacion then .anios ⟨3⟩ ⟨3⟩
  else .anios ⟨1⟩ ⟨3⟩

/-- Art. 276: omisión de denuncia en educación/salud/religión/deporte (`2`–`6`m, `6`m titular, `8`m NNA). -/
def penaOmisionDenunciaEspecialArt276 (sobreNNA propietarioORepLegal : Bool) : RangoPena :=
  let base : RangoPena := .meses ⟨2⟩ ⟨6⟩
  if sobreNNA then aumentarMaximoUnTercio base
  else if propietarioORepLegal then fijarMaximoRango base
  else base

/-- Art. 277: omisión de denuncia por servidor público fuera de los casos del art. 276 (`15`–`30` días). -/
def penaOmisionDenunciaServidorArt277 (esServidorPublicoYNoDenuncia : Bool) : RangoPena :=
  if esServidorPublicoYNoDenuncia then .dias ⟨15⟩ ⟨30⟩ else .exento

/-- Art. 278: peculado (`5`–`7`, `7`–`10`, `10`–`13`; agravantes máximo; umbrales `10%` y `25%` empresas públicas). -/
def umbralReduccionIngresosPeculadoBpsArt278 : PuntosBase := ⟨1000⟩
def umbralPerdidaOperacionalPeculadoBpsArt278 : PuntosBase := ⟨2500⟩

def configuraPeculadoEmpresaPublicaArt278
    (reduccionIngresosBps perdidaOperacionalBps : PuntosBase)
    (sinJustificacion enBeneficioPropioOTerceros : Bool) : Bool :=
  sinJustificacion && enBeneficioPropioOTerceros &&
    (decide (reduccionIngresosBps.valor > umbralReduccionIngresosPeculadoBpsArt278.valor) ||
     decide (perdidaOperacionalBps.valor > umbralPerdidaOperacionalPeculadoBpsArt278.valor))

def penaPeculadoArt278 (nivelGravedad : Nat) (conAgravanteEmergenciaOSocial : Bool) : RangoPena :=
  let base : RangoPena :=
    if nivelGravedad == 1 then .anios ⟨5⟩ ⟨7⟩
    else if nivelGravedad == 2 then .anios ⟨7⟩ ⟨10⟩
    else .anios ⟨10⟩ ⟨13⟩
  if conAgravanteEmergenciaOSocial then fijarMaximoRango base else base

/-- Art. 279: enriquecimiento ilícito (`<= 200` SBU `3`–`5`; `201..399` SBU `5`–`7`; `> 400` SBU `7`–`10`).
    Nota legal fiel: el texto vigente deja `400` SBU exactos fuera de los dos tramos superiores. -/
def umbralBajoEnriquecimientoSBUArt279 : SBU := ⟨200⟩
def umbralAltoEnriquecimientoSBUArt279 : SBU := ⟨400⟩

def penaEnriquecimientoIlicitoArt279 (incremento : SBU) : Option RangoPena :=
  if incremento.cantidad == 0 then some .exento
  else if incremento.cantidad ≤ umbralBajoEnriquecimientoSBUArt279.cantidad then
    some (.anios ⟨3⟩ ⟨5⟩)
  else if incremento.cantidad < umbralAltoEnriquecimientoSBUArt279.cantidad then
    some (.anios ⟨5⟩ ⟨7⟩)
  else if incremento.cantidad > umbralAltoEnriquecimientoSBUArt279.cantidad then
    some (.anios ⟨7⟩ ⟨10⟩)
  else
    none

/-- Art. 280: cohecho activo y pasivo (`3`–`5`, `5`–`7` ejecuta/omite, `7`–`10` otro delito; máximo emergencia). -/
def penaCohechoArt280
    (ejecutaUOmiteActoDebido paraCometerOtroDelito enEmergenciaOEstadoExcepcion : Bool) : RangoPena :=
  let base : RangoPena :=
    if paraCometerOtroDelito then .anios ⟨7⟩ ⟨10⟩
    else if ejecutaUOmiteActoDebido then .anios ⟨5⟩ ⟨7⟩
    else .anios ⟨3⟩ ⟨5⟩
  if enEmergenciaOEstadoExcepcion then fijarMaximoRango base else base

def sancionJuridicaCohechoArt280 (responsable : Bool) : SancionPersonaJuridica :=
  if responsable then .multaYDisolucionLiquidacion { minimo := ⟨500⟩, maximo := ⟨1000⟩ } else .ninguna

/-- Art. 281: concusión (`3`–`5` años; `5`–`7` con violencias o amenazas; máximo emergencia/excepción). -/
def penaConcusionArt281 (conViolenciasOAmenazas enEmergenciaOEstadoExcepcion : Bool) : RangoPena :=
  let base : RangoPena := if conViolenciasOAmenazas then .anios ⟨5⟩ ⟨7⟩ else .anios ⟨3⟩ ⟨5⟩
  if enEmergenciaOEstadoExcepcion then fijarMaximoRango base else base

/-- Art. 282: incumplimiento de decisiones legítimas de autoridad competente (`1`–`3`, `3`–`5`, máx `5`). -/
def penaIncumplimientoDecisionArt282
    (esMilitarOPolicial desobedecePoliciaAuxiliarFiscalia : Bool) : RangoPena :=
  if !esMilitarOPolicial then .anios ⟨1⟩ ⟨3⟩
  else if desobedecePoliciaAuxiliarFiscalia then .anios ⟨5⟩ ⟨5⟩
  else .anios ⟨3⟩ ⟨5⟩

/-- Art. 283: ataque o resistencia (`6`–`24`m, `1`–`3` concierto, `3`–`5` armas, `+1/3` incitar, `5`–`7` lesiones, `22`–`26` muerte). -/
def penaAtaqueResistenciaArt283
    (conciertoMuchasPersonas estabanArmadas incitoAFuerzaPublica huboLesiones huboMuerte : Bool) : RangoPena :=
  if huboMuerte then .anios ⟨22⟩ ⟨26⟩
  else if huboLesiones then .anios ⟨5⟩ ⟨7⟩
  else
    let base : RangoPena :=
      if estabanArmadas then .anios ⟨3⟩ ⟨5⟩
      else if conciertoMuchasPersonas then .anios ⟨1⟩ ⟨3⟩
      else .meses ⟨6⟩ ⟨24⟩
    if incitoAFuerzaPublica then aumentarMaximoUnTercio base else base

/-- Art. 284: ruptura de sellos impuestos por autoridad competente (`1`–`3` años). -/
def penaRupturaSellosArt284 (paraIncumplirMedida : Bool) : RangoPena :=
  if paraIncumplirMedida then .anios ⟨1⟩ ⟨3⟩ else .exento

/-- Art. 285: tráfico de influencias (`3`–`5` años; máximo emergencia; persona jurídica disolución + `500`–`1000` SBU). -/
def penaTraficoInfluenciasArt285 (enEmergenciaOEstadoExcepcion : Bool) : RangoPena :=
  let base : RangoPena := .anios ⟨3⟩ ⟨5⟩
  if enEmergenciaOEstadoExcepcion then fijarMaximoRango base else base

def sancionJuridicaTraficoInfluenciasArt285 (responsable : Bool) : SancionPersonaJuridica :=
  if responsable then .multaYDisolucionLiquidacion { minimo := ⟨500⟩, maximo := ⟨1000⟩ } else .ninguna

/-- Art. 286: oferta de realizar tráfico de influencias (`3`–`5` años; máximo en emergencia/excepción). -/
def penaOfertaTraficoInfluenciasArt286 (enEmergenciaOEstadoExcepcion : Bool) : RangoPena :=
  let base : RangoPena := .anios ⟨3⟩ ⟨5⟩
  if enEmergenciaOEstadoExcepcion then fijarMaximoRango base else base

/-- Art. 287: usurpación o simulación de funciones públicas (`1`–`3` años; `6`–`12`m tras destitución/suspensión). -/
def penaUsurpacionFuncionesArt287 (continuoTrasNotificacionDestitucionOSuspension : Bool) : RangoPena :=
  if continuoTrasNotificacionDestitucionOSuspension then .meses ⟨6⟩ ⟨12⟩ else .anios ⟨1⟩ ⟨3⟩

/-- Art. 288: uso de la fuerza pública contra órdenes legítimas de autoridad (`1`–`3` años). -/
def penaUsoFuerzaPublicaContraOrdenesArt288 (contradiceConstitucionOOrdenes : Bool) : RangoPena :=
  if contradiceConstitucionOOrdenes then .anios ⟨1⟩ ⟨3⟩ else .exento

/-- Art. 289: testaferrismo (`3`–`5` años o pena delito encubierto; persona jurídica extinción + `500`–`1000` SBU). -/
def penaTestaferrismoArt289 (provieneDeDelitoGraveEncubierto : Bool) (penaDelitoEncubierto : RangoPena) : RangoPena :=
  if provieneDeDelitoGraveEncubierto then penaDelitoEncubierto else .anios ⟨3⟩ ⟨5⟩

def sancionJuridicaTestaferrismoArt289 (responsable : Bool) : SancionPersonaJuridica :=
  if responsable then .multaYExtincion { minimo := ⟨500⟩, maximo := ⟨1000⟩ } else .ninguna

/-- Art. 290: delitos contra bienes institucionales de FF.AA., Policía Nacional o SNAI (`1`–`3` años). -/
def penaDelitosBienesFuerzaPublicaArt290 (riesgoSeguridadOOcultaAveriaGrave : Bool) : RangoPena :=
  if riesgoSeguridadOOcultaAveriaGrave then .anios ⟨1⟩ ⟨3⟩ else .exento

/-- Art. 291: elusión de responsabilidades en actos de servicio causando daños (`6`–`12` meses). -/
def penaElusionServicioArt291 (omisionCausoDanosAPersona : Bool) : RangoPena :=
  if omisionCausoDanosAPersona then .meses ⟨6⟩ ⟨12⟩ else .exento

/-- Art. 292: alteración o destrucción de vestigios, evidencias o elementos de prueba (`1`–`3` años). -/
def penaAlteracionEvidenciasArt292 (alteraODestruyeParaInvestigacion : Bool) : RangoPena :=
  if alteraODestruyeParaInvestigacion then .anios ⟨1⟩ ⟨3⟩ else .exento

/-- Art. 293: extralimitación en la ejecución de acto de servicio (`7`–`10` años si muerte sin grave violación DDHH). -/
def penaExtralimitacionServicioArt293 (produjoMuerteSinGraveViolacionDDHH : Bool) : RangoPena :=
  if produjoMuerteSinGraveViolacionDDHH then .anios ⟨7⟩ ⟨10⟩ else .exento

/-- Art. 294: abuso de facultades de mando en FF.AA. o Policía Nacional (`1`–`3` años). -/
def penaAbusoFacultadesMandoArt294 (incurreEnCausal1a6 : Bool) : RangoPena :=
  if incurreEnCausal1a6 then .anios ⟨1⟩ ⟨3⟩ else .exento

/-- Art. 295: negativa de FF.AA. o Policía a prestar auxilio requerido por autoridad civil (`15`–`30` días). -/
def penaNegativaAuxilioArt295 (requeridaLegalmenteSeNiega : Bool) : RangoPena :=
  if requeridaLegalmenteSeNiega then .dias ⟨15⟩ ⟨30⟩ else .exento

/-- Art. 297: enriquecimiento privado no justificado superior a `200` SBU (`3`–`5` años). -/
def umbralEnriquecimientoPrivadoSBUArt297 : SBU := ⟨200⟩

def penaEnriquecimientoPrivadoArt297 (incrementoNoJustificado : SBU) : RangoPena :=
  if incrementoNoJustificado.cantidad > umbralEnriquecimientoPrivadoSBUArt297.cantidad then
    .anios ⟨3⟩ ⟨5⟩
  else
    .exento

/-- Art. 298: defraudación tributaria por grupo de numerales, umbral `100` SBU, eximente `1` año (num 6) y `10` días (num 18). -/
def umbralDefraudacionTributariaSBUArt298 : SBU := ⟨100⟩
def plazoSustitutivaDiasArt298 : Dias := ⟨365⟩
def plazoRetencionAgenteDiasArt298 : Dias := ⟨10⟩

def penaDefraudacionTributariaArt298
    (grupo : GrupoDefraudacionArt298)
    (montoComprobantesOImpuestos : SBU)
    (esNumeral6SustitutivaEnPlazo : Bool) (diasDesdeDeclaracion : Dias)
    (esNumeral18 : Bool) (diasDemoraRetencion : Dias)
    (participaServidorTributario : Bool) : RangoPena :=
  if esNumeral6SustitutivaEnPlazo && decide (diasDesdeDeclaracion.valor ≤ plazoSustitutivaDiasArt298.valor) then
    .exento
  else if esNumeral18 && decide (diasDemoraRetencion.valor ≤ plazoRetencionAgenteDiasArt298.valor) then
    .exento
  else
    let supera100 := decide (montoComprobantesOImpuestos.cantidad > umbralDefraudacionTributariaSBUArt298.cantidad)
    let r : RangoPena := match grupo with
      | .numerales1a11 => .anios ⟨1⟩ ⟨3⟩
      | .numerales12a14 =>
          let b : RangoPena := .anios ⟨3⟩ ⟨5⟩
          if supera100 then fijarMaximoRango b else b
      | .numerales15a17 =>
          let b : RangoPena := .anios ⟨5⟩ ⟨7⟩
          if supera100 then fijarMaximoRango b else b
      | .numerales18a20 =>
          if supera100 then .anios ⟨7⟩ ⟨10⟩ else .anios ⟨5⟩ ⟨7⟩
    if participaServidorTributario then fijarMaximoRango r else r

def sancionJuridicaDefraudacionTributariaArt298 (responsable : Bool) : SancionPersonaJuridica :=
  if responsable then .multaYExtincion { minimo := ⟨50⟩, maximo := ⟨100⟩ } else .ninguna

/-- Art. 299: defraudación aduanera (`> 150` SBU, `6`–`24` meses, multa `10x` tributos, ventana `12`m). -/
def umbralCuantiaAduaneraSBUArt299 : SBU := ⟨150⟩
def ventanaFraccionamientoMesesArt299 : Meses := ⟨12⟩
def factorMultaAduaneraArt299 : Nat := 10

def sancionDefraudacionAduaneraArt299
    (cuantiaMercancias : SBU) (tributosEvadidosCentavos : CentavosUSD)
    (involucraServidorPublico : Bool) : RangoPena × CentavosUSD :=
  if cuantiaMercancias.cantidad > umbralCuantiaAduaneraSBUArt299.cantidad then
    let base : RangoPena := .meses ⟨6⟩ ⟨24⟩
    let pena := if involucraServidorPublico then fijarMaximoRango base else base
    (pena, ⟨tributosEvadidosCentavos.valor * factorMultaAduaneraArt299⟩)
  else
    (.exento, ⟨0⟩)

def enVentanaFraccionamientoAduaneroArt299 (mesesDesdeActo : Meses) : Bool :=
  decide (mesesDesdeActo.valor ≤ ventanaFraccionamientoMesesArt299.valor)

/-- Art. 302: mal uso de exenciones o suspensiones aduaneras (`> 150` SBU; `3`–`5` vendedor, `1`–`3` adquirente). -/
def umbralCuantiaExencionAduaneraSBUArt302 : SBU := ⟨150⟩

def penaMalUsoExencionAduaneraArt302
    (cuantiaMercancias : SBU) (esVendedorOTransferente : Bool) : RangoPena :=
  if cuantiaMercancias.cantidad > umbralCuantiaExencionAduaneraSBUArt302.cantidad then
    if esVendedorOTransferente then .anios ⟨3⟩ ⟨5⟩ else .anios ⟨1⟩ ⟨3⟩
  else
    .exento

/-- Art. 303: agravantes en delitos aduaneros (tributos `> 300` SBU -> máximo; incapacidad `2x` servidor). -/
def umbralTributosAgravanteAduaneroSBUArt303 : SBU := ⟨300⟩

def aplicarAgravanteAduaneroArt303
    (penaBase : RangoPena) (tributosCausados : SBU) (otraCausal1a7 : Bool) : RangoPena :=
  if otraCausal1a7 || decide (tributosCausados.cantidad > umbralTributosAgravanteAduaneroSBUArt303.cantidad) then
    fijarMaximoRango penaBase
  else
    penaBase

def incapacidadServidorAduaneroAniosArt303 (penaPrivativaAnios : Anios) : Anios :=
  ⟨2 * penaPrivativaAnios.valor⟩

/-- Art. 304: tráfico de moneda adulterada, modificada o falseada (`1`–`3` años). -/
def penaTraficoMonedaArt304 (circulaMonedaAdulterada : Bool) : RangoPena :=
  if circulaMonedaAdulterada then .anios ⟨1⟩ ⟨3⟩ else .exento

/-- Art. 305: producción, tenencia y tráfico de instrumentos para falsificación monetaria (`3`–`5` años). -/
def penaInstrumentosFalsificacionMonedaArt305 (destinadosAFalsificar : Bool) : RangoPena :=
  if destinadosAFalsificar then .anios ⟨3⟩ ⟨5⟩ else .exento

/-- Art. 306: falsificación de moneda y documentos equivalentes de pago (`5`–`7` años). -/
def penaFalsificacionMonedaYDocumentosArt306 (falsificaOForja : Bool) : RangoPena :=
  if falsificaOForja then .anios ⟨5⟩ ⟨7⟩ else .exento

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % del Bloque03 (99/99 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-212", categoria := .regla_determinista, resumen := "Suplantación de identidad para beneficio propio o de tercero en perjuicio de otro (1 a 3 años).", funcionesAsociadas := ["penaSuplantacionIdentidadArt212"] }
  , { unidadId := "art-213", categoria := .regla_determinista, resumen := "Tráfico ilícito de migrantes (7-10, 10-13 NNA/vulnerable, 22-26 muerte; extinción persona jurídica).", funcionesAsociadas := ["penaTraficoMigrantesArt213", "sancionJuridicaTraficoMigrantesArt213"] }
  , { unidadId := "art-214", categoria := .regla_derrotable, resumen := "Manipulación genética y terapia germinal (salvo prevención/combate de enfermedad) y clonación.", funcionesAsociadas := ["ModalidadGeneticaArt214", "penaManipulacionGeneticaArt214"] }
  , { unidadId := "art-215", categoria := .regla_determinista, resumen := "Daño irreparable o permanente a la salud con elementos biológicos, químicos o radioactivos (7 a 10 años).", funcionesAsociadas := ["penaDanoPermanenteSaludArt215"] }
  , { unidadId := "art-216", categoria := .regla_determinista, resumen := "Contaminación de alimentos o bebidas (3 a 5 años doloso; 2 a 6 meses culposo).", funcionesAsociadas := ["penaContaminacionAlimentosArt216"] }
  , { unidadId := "art-217", categoria := .regla_determinista, resumen := "Medicamentos o productos de consumo caducados, agravantes por profesional/muerte y multa 30-50 SBU.", funcionesAsociadas := ["TipoProductoCaducadoArt217", "penaProductosCaducadosArt217", "sancionJuridicaCaducadosArt217"] }
  , { unidadId := "art-217-1", categoria := .regla_determinista, resumen := "Medicamentos o productos falsificados o adulterados (5-7, 7-10 profesional, 10-13 muerte, 50-100 SBU).", funcionesAsociadas := ["penaProductosFalsificadosArt217_1", "sancionJuridicaFalsificadosArt217_1"] }
  , { unidadId := "art-218", categoria := .regla_determinista, resumen := "Desatención del servicio de salud en emergencia (1-3 años, 13-16 si muerte, 30-50 SBU).", funcionesAsociadas := ["penaDesatencionEmergenciaArt218", "sancionJuridicaDesatencionArt218"] }
  , { unidadId := "art-219", categoria := .regla_derrotable, resumen := "Producción ilícita de estupefacientes/psicotrópicos (13-16 años) o precursores (7-10 años, 20-30 SBU) sin autorización.", funcionesAsociadas := ["penaProduccionIlicitaSustanciasArt219"] }
  , { unidadId := "art-220", categoria := .regla_mixta, resumen := "Tráfico ilícito de sustancias por escalas, precursores, agravante +1/3 NNA y eximentes de consumo/terapia.", funcionesAsociadas := ["penaBaseEscalaSustanciasArt220", "penaTraficoSustanciasArt220"] }
  , { unidadId := "art-221", categoria := .regla_determinista, resumen := "Organización o financiamiento para producción o tráfico ilícito de drogas (16-19 años, 600-1200 SBU).", funcionesAsociadas := ["sancionFinanciamientoTraficoArt221"] }
  , { unidadId := "art-222", categoria := .regla_derrotable, resumen := "Siembra o cultivo para producción de drogas con fines de comercialización (1-3 años salvo excepción legal).", funcionesAsociadas := ["penaSiembraCultivoArt222"] }
  , { unidadId := "art-223", categoria := .regla_determinista, resumen := "Suministro de sustancias mediante engaño, violencia o sin consentimiento (1 a 3 años).", funcionesAsociadas := ["penaSuministroIlicitoArt223"] }
  , { unidadId := "art-224", categoria := .regla_determinista, resumen := "Prescripción injustificada de sustancias sujetas a fiscalización (1-3 años, 3-5 a vulnerables).", funcionesAsociadas := ["penaPrescripcionInjustificadaArt224"] }
  , { unidadId := "art-225", categoria := .regla_determinista, resumen := "Colocación de sustancias para incriminar de mala fe (5-7 años, máximo si servidor público).", funcionesAsociadas := ["penaIncriminacionMalaFeArt225"] }
  , { unidadId := "art-228", categoria := .no_operativa, resumen := "Remisión normativa sobre tenencia o posesión para consumo personal.", funcionesAsociadas := [] }
  , { unidadId := "art-229", categoria := .regla_determinista, resumen := "Revelación ilegal de base de datos (1 a 3 años; 3 a 5 servidor público, bancario o contratista).", funcionesAsociadas := ["penaRevelacionBaseDatosArt229"] }
  , { unidadId := "art-230", categoria := .regla_derrotable, resumen := "Interceptación ilegal de datos, suplantación de sitios y clonación de tarjetas (3 a 5 años sin orden judicial).", funcionesAsociadas := ["penaInterceptacionYPhishingArt230"] }
  , { unidadId := "art-231", categoria := .regla_determinista, resumen := "Transferencia electrónica de activo patrimonial no consentida (3 a 5 años).", funcionesAsociadas := ["penaTransferenciaElectronicaIlicitaArt231"] }
  , { unidadId := "art-232", categoria := .regla_derrotable, resumen := "Ataque a la integridad de sistemas informáticos (3-5, 5-7 servicio público; eximente ciberseguridad consentida).", funcionesAsociadas := ["penaAtaqueIntegridadInformaticaArt232"] }
  , { unidadId := "art-233", categoria := .regla_determinista, resumen := "Delitos contra información pública clasificada o reservada (3-5, 5-7, 7-10 años e inhabilitación 6 meses).", funcionesAsociadas := ["penaInfoClasificadaArt233"] }
  , { unidadId := "art-234", categoria := .regla_determinista, resumen := "Acceso no consentido a sistema informático, telemático o de telecomunicaciones (3 a 5 años).", funcionesAsociadas := ["penaAccesoNoConsentidoArt234"] }
  , { unidadId := "art-234-1", categoria := .regla_determinista, resumen := "Falsificación informática de datos o documentos (3 a 5 años).", funcionesAsociadas := ["penaFalsificacionInformaticaArt234_1"] }
  , { unidadId := "art-234-2", categoria := .regla_determinista, resumen := "Agravante de un tercio de pena máxima cuando se perturba infraestructura crítica (arts. 232, 234, 234.1).", funcionesAsociadas := ["DelitoBaseInfraCriticaArt234_2", "penaAgravadaInfraCriticaArt234_2"] }
  , { unidadId := "art-234-3", categoria := .no_operativa, resumen := "Remisión normativa sobre responsabilidad penal de los arts. 49 y 71 COIP.", funcionesAsociadas := [] }
  , { unidadId := "art-234-4", categoria := .definicion, resumen := "Definiciones de contenido digital, datos de tráfico, proveedor de servicios y sistema informático.", funcionesAsociadas := ["ConceptoInformaticoArt234_4", "esConceptoInformaticoDefinidoArt234_4"] }
  , { unidadId := "art-235", categoria := .regla_determinista, resumen := "Engaño al comprador sobre identidad, calidad u origen (6 meses a 1 año; 10-15 SBU persona jurídica).", funcionesAsociadas := ["penaEnganoCompradorArt235", "sancionJuridicaEnganoCompradorArt235"] }
  , { unidadId := "art-236", categoria := .regla_determinista, resumen := "Casinos, salas de juego y apuestas (1-3 años; 3-5 simulando sin fines de lucro).", funcionesAsociadas := ["penaCasinosJuegosAzarArt236"] }
  , { unidadId := "art-237", categoria := .regla_determinista, resumen := "Destrucción de bienes del patrimonio cultural (1-3 años, máximo si irreparable; disolución persona jurídica).", funcionesAsociadas := ["penaDestruccionPatrimonioCulturalArt237", "sancionJuridicaPatrimonioCulturalArt237"] }
  , { unidadId := "art-238", categoria := .regla_determinista, resumen := "Transporte y comercialización ilícitos de patrimonio cultural (5-7 años; 7-10 bienes arqueológicos).", funcionesAsociadas := ["penaTraficoPatrimonioCulturalArt238"] }
  , { unidadId := "art-239", categoria := .regla_determinista, resumen := "Falsificación o adulteración de bienes del patrimonio cultural (6 meses a 2 años).", funcionesAsociadas := ["penaFalsificacionPatrimonioCulturalArt239"] }
  , { unidadId := "art-240", categoria := .regla_determinista, resumen := "Sustracción de bienes del patrimonio cultural (3-5 años, 5-7 con fuerza, 7-10 con violencia/amenaza).", funcionesAsociadas := ["penaSustraccionPatrimonioCulturalArt240"] }
  , { unidadId := "art-241", categoria := .regla_determinista, resumen := "Impedimento o limitación del derecho a huelga (2-6 meses, 6-12 meses con violencia).", funcionesAsociadas := ["penaImpedimentoHuelgaArt241"] }
  , { unidadId := "art-242", categoria := .regla_determinista, resumen := "Retención ilegal de aportes IESS no depositados en 90 días (1-3 años y clausura hasta cancelación).", funcionesAsociadas := ["penaRetencionAportesIESSArt242", "sancionJuridicaRetencionIESSArt242"] }
  , { unidadId := "art-243", categoria := .regla_derrotable, resumen := "Falta de afiliación al IESS por persona jurídica sin pago dentro de 48h (intervención y 3-5 SBU/empleado).", funcionesAsociadas := ["sancionJuridicaFaltaAfiliacionArt243"] }
  , { unidadId := "art-244", categoria := .regla_derrotable, resumen := "Falta de afiliación al IESS dentro de 30 días sin abono dentro de 48h tras notificación (3-7 días).", funcionesAsociadas := ["penaFaltaAfiliacionEmpleadorArt244"] }
  , { unidadId := "art-245", categoria := .regla_determinista, resumen := "Invasión de áreas del SNAP o ecosistemas frágiles (1-3 años, máximo por daños graves o engaño).", funcionesAsociadas := ["penaInvasionAreasProtegidasArt245"] }
  , { unidadId := "art-246", categoria := .regla_derrotable, resumen := "Incendios forestales (1-3 años, máximo +1/3 en SNAP, 3-6m culposo, 13-16 muerte; eximente quema comunitaria).", funcionesAsociadas := ["penaIncendiosForestalesArt246"] }
  , { unidadId := "art-247", categoria := .regla_derrotable, resumen := "Delitos contra flora y fauna silvestres (1-3 años, máximo agravado; eximente subsistencia/tradición).", funcionesAsociadas := ["penaFloraFaunaSilvestreArt247"] }
  , { unidadId := "art-248", categoria := .regla_determinista, resumen := "Atentado contra patrimonio genético nacional (3-5 años; +1/3 en acceso con finalidad comercial).", funcionesAsociadas := ["ModalidadPatrimonioGeneticoArt248", "penaPatrimonioGeneticoArt248"] }
  , { unidadId := "art-249", categoria := .regla_derrotable, resumen := "Lesiones a animal de fauna urbana (2-6m o 6-12m crueldad; máximo agravado; eximente médica/fuerza mayor).", funcionesAsociadas := ["penaLesionesFaunaUrbanaArt249"] }
  , { unidadId := "art-250", categoria := .regla_determinista, resumen := "Abuso sexual contra animales de fauna urbana (6 meses a 1 año; 1 a 3 años si muerte).", funcionesAsociadas := ["penaAbusoSexualAnimalArt250"] }
  , { unidadId := "art-250-1", categoria := .regla_derrotable, resumen := "Muerte a animal de fauna urbana (6-12 meses, 1-3 años crueldad, máximo agravado; eximente eutanasia/consumo).", funcionesAsociadas := ["penaMuerteAnimalArt250_1"] }
  , { unidadId := "art-250-2", categoria := .regla_derrotable, resumen := "Peleas de perros u otros animales de fauna urbana (2-6m, 6-12m mutilación, 1-3a muerte; eximente GAD).", funcionesAsociadas := ["penaPeleasAnimalesArt250_2"] }
  , { unidadId := "art-250-3", categoria := .regla_determinista, resumen := "Abandono de animal de compañía (trabajo comunitario de 20 a 50 horas).", funcionesAsociadas := ["penaAbandonoAnimalArt250_3"] }
  , { unidadId := "art-250-4", categoria := .regla_determinista, resumen := "Daño temporal o deterioro grave a salud animal sin lesiones ni muerte (50 a 100 horas trabajo comunitario).", funcionesAsociadas := ["penaMaltratoTemporalAnimalArt250_4"] }
  , { unidadId := "art-251", categoria := .regla_determinista, resumen := "Delitos contra el agua (3-5 años, máximo en SNAP, ánimo de lucro o daños extensos/permanentes).", funcionesAsociadas := ["penaDelitoContraAguaArt251"] }
  , { unidadId := "art-252", categoria := .regla_determinista, resumen := "Delitos contra el suelo forestal o nativo (3-5 años, máximo en SNAP, ánimo de lucro o daños extensos).", funcionesAsociadas := ["penaDelitoContraSueloArt252"] }
  , { unidadId := "art-254", categoria := .regla_determinista, resumen := "Gestión prohibida de productos, residuos y sustancias peligrosas (1-3, 3-5, 16-19 si muerte).", funcionesAsociadas := ["penaSustanciasPeligrosasArt254"] }
  , { unidadId := "art-255", categoria := .regla_determinista, resumen := "Falsedad u ocultamiento de información ambiental (1-3 años, máximo si servidor público).", funcionesAsociadas := ["penaFalsedadAmbientalArt255"] }
  , { unidadId := "art-257", categoria := .regla_determinista, resumen := "Obligación concomitante de restauración integral, reparación y repetición estatal.", funcionesAsociadas := ["exigeRestauracionYRepeticionAmbientalArt257"] }
  , { unidadId := "art-258", categoria := .regla_determinista, resumen := "Penas para personas jurídicas en delitos ambientales (100-300, 200-500 y 500-1000 SBU y clausura).", funcionesAsociadas := ["sancionJuridicaAmbientalArt258"] }
  , { unidadId := "art-260", categoria := .regla_derrotable, resumen := "Actividad ilícita de recursos mineros (16-20, 13-16 artesanal salvo permiso, 22-26 daño ambiental, 26-30 GDO).", funcionesAsociadas := ["sancionMineriaIlicitaArt260"] }
  , { unidadId := "art-261", categoria := .regla_determinista, resumen := "Financiamiento o suministro de maquinaria para extracción ilícita de recursos mineros (3 a 5 años).", funcionesAsociadas := ["penaFinanciamientoMineriaIlicitaArt261"] }
  , { unidadId := "art-262", categoria := .regla_determinista, resumen := "Paralización o suspensión injustificada de abastecimiento de hidrocarburos (1-3, 3-5, 5-7 años).", funcionesAsociadas := ["AlcanceDesabastecimientoArt262", "penaParalizacionHidrocarburosArt262"] }
  , { unidadId := "art-263", categoria := .regla_determinista, resumen := "Adulteración fraudulenta o clandestina de calidad o cantidad de hidrocarburos (1 a 3 años).", funcionesAsociadas := ["penaAdulteracionHidrocarburosArt263"] }
  , { unidadId := "art-264", categoria := .regla_mixta, resumen := "Tráfico/almacenamiento ilegal de hidrocarburos por escalas (1-3 a 7-10, +1/3 GDO, exclusión comunal).", funcionesAsociadas := ["penaHidrocarburosArt264"] }
  , { unidadId := "art-264-1", categoria := .regla_determinista, resumen := "Almacenamiento o transporte de hidrocarburos en cantidades inferiores a mínima escala (30 días).", funcionesAsociadas := ["penaHidrocarburosMenorMinimaArt264_1"] }
  , { unidadId := "art-265", categoria := .regla_derrotable, resumen := "Conductas del art. 264 en frontera, puertos o mar territorial (3-5 a 10-13, +1/3 GDO/evasión, exclusión comunal).", funcionesAsociadas := ["penaHidrocarburosFronteraArt265"] }
  , { unidadId := "art-266", categoria := .regla_determinista, resumen := "Sustracción de hidrocarburos por escalas (3-5 a 10-13 años, +1/3 por peligro, daño o impacto ambiental).", funcionesAsociadas := ["penaSustraccionHidrocarburosArt266"] }
  , { unidadId := "art-267", categoria := .regla_determinista, resumen := "Sanciones a persona jurídica en hidrocarburos (500-1000 SBU, clausura 30-180d, reincidencia o disolución).", funcionesAsociadas := ["sancionJuridicaHidrocarburosArt267"] }
  , { unidadId := "art-267-1", categoria := .regla_determinista, resumen := "Revelación o uso de información institucional hidrocarburífera por servidor público (3 a 5 años).", funcionesAsociadas := ["penaRevelacionInfoHidrocarburosArt267_1"] }
  , { unidadId := "art-268", categoria := .regla_determinista, resumen := "Prevaricato de jueces o árbitros (5-7 años, 20-30 SBU, 12m inhabilitación; 7-10 si beneficia GDO/adm. pública).", funcionesAsociadas := ["sancionPrevaricatoJuezArt268"] }
  , { unidadId := "art-269", categoria := .regla_determinista, resumen := "Prevaricato de abogados, defensores o procuradores (1 a 3 años).", funcionesAsociadas := ["penaPrevaricatoAbogadoArt269"] }
  , { unidadId := "art-270", categoria := .regla_derrotable, resumen := "Perjurio y falso testimonio (1-3, 3-5, 5-7 y 7-10 en causa penal; eximente sospechoso o procesado).", funcionesAsociadas := ["penaPerjurioYFalsoTestimonioArt270"] }
  , { unidadId := "art-270-1", categoria := .regla_determinista, resumen := "Obstrucción a la justicia (5-7 años, 24-40 SBU; máximo en emergencia o estado de excepción).", funcionesAsociadas := ["sancionObstruccionJusticiaArt270_1"] }
  , { unidadId := "art-271", categoria := .regla_determinista, resumen := "Acusación o denuncia declarada judicialmente como maliciosa (6 meses a 1 año).", funcionesAsociadas := ["penaDenunciaMaliciosaArt271"] }
  , { unidadId := "art-272", categoria := .regla_determinista, resumen := "Fraude procesal y ocultamiento o alteración de pruebas (1 a 3 años).", funcionesAsociadas := ["penaFraudeProcesalArt272"] }
  , { unidadId := "art-273", categoria := .regla_determinista, resumen := "Revelación de identidad de agente, testigo o protegido (5-7 años, 24-40 SBU; 7-10, 40-80 SBU muerte/lesión).", funcionesAsociadas := ["sancionRevelacionIdentidadProtegidoArt273"] }
  , { unidadId := "art-274", categoria := .regla_determinista, resumen := "Evasión o fuga (1-3 años, 3-5 servidor público, 6-12 meses culposa).", funcionesAsociadas := ["penaEvasionFugaArt274"] }
  , { unidadId := "art-275", categoria := .regla_derrotable, resumen := "Ingreso de artículos prohibidos a centros de privación (1-3, máximo art. 274, 5-7 armas; 2x servidor; autorización).", funcionesAsociadas := ["penaIngresoArticulosProhibidosArt275"] }
  , { unidadId := "art-276", categoria := .regla_determinista, resumen := "Omisión de denuncia en educación, salud y otros ámbitos (2-6m, máximo titular, +1/3 sobre NNA).", funcionesAsociadas := ["penaOmisionDenunciaEspecialArt276"] }
  , { unidadId := "art-277", categoria := .regla_determinista, resumen := "Omisión de denuncia de servidor público fuera del art. 276 (15 a 30 días).", funcionesAsociadas := ["penaOmisionDenunciaServidorArt277"] }
  , { unidadId := "art-278", categoria := .regla_mixta, resumen := "Peculado (5-7, 7-10, 10-13 años, máximo emergencia/social, umbrales 10% y 25% en empresas públicas).", funcionesAsociadas := ["configuraPeculadoEmpresaPublicaArt278", "penaPeculadoArt278"] }
  , { unidadId := "art-279", categoria := .regla_determinista, resumen := "Enriquecimiento ilícito por tramos (<=200 SBU: 3-5a; 201..399: 5-7a; >400: 7-10a; laguna en 400 exactos).", funcionesAsociadas := ["penaEnriquecimientoIlicitoArt279"] }
  , { unidadId := "art-280", categoria := .regla_determinista, resumen := "Cohecho activo y pasivo (3-5, 5-7, 7-10 años; máximo emergencia; persona jurídica disolución + 500-1000 SBU).", funcionesAsociadas := ["penaCohechoArt280", "sancionJuridicaCohechoArt280"] }
  , { unidadId := "art-281", categoria := .regla_determinista, resumen := "Concusión (3-5 años, 5-7 con violencias o amenazas, máximo en emergencia o excepción).", funcionesAsociadas := ["penaConcusionArt281"] }
  , { unidadId := "art-282", categoria := .regla_determinista, resumen := "Incumplimiento de decisiones legítimas de autoridad competente (1-3 años, 3-5 militar/policial, máx 5).", funcionesAsociadas := ["penaIncumplimientoDecisionArt282"] }
  , { unidadId := "art-283", categoria := .regla_determinista, resumen := "Ataque o resistencia (6-24m, 1-3 concierto, 3-5 armas, +1/3 incitación, 5-7 lesiones, 22-26 muerte).", funcionesAsociadas := ["penaAtaqueResistenciaArt283"] }
  , { unidadId := "art-284", categoria := .regla_determinista, resumen := "Ruptura o retiro de sellos impuestos por autoridad competente (1 a 3 años).", funcionesAsociadas := ["penaRupturaSellosArt284"] }
  , { unidadId := "art-285", categoria := .regla_determinista, resumen := "Tráfico de influencias (3-5 años, máximo emergencia; disolución + 500-1000 SBU persona jurídica).", funcionesAsociadas := ["penaTraficoInfluenciasArt285", "sancionJuridicaTraficoInfluenciasArt285"] }
  , { unidadId := "art-286", categoria := .regla_determinista, resumen := "Oferta de realizar tráfico de influencias (3-5 años, máximo en emergencia o estado de excepción).", funcionesAsociadas := ["penaOfertaTraficoInfluenciasArt286"] }
  , { unidadId := "art-287", categoria := .regla_determinista, resumen := "Usurpación o simulación de funciones públicas (1-3 años; 6-12m si continúa tras notificación).", funcionesAsociadas := ["penaUsurpacionFuncionesArt287"] }
  , { unidadId := "art-288", categoria := .regla_determinista, resumen := "Uso de la fuerza pública contra órdenes legítimas de autoridad competente (1 a 3 años).", funcionesAsociadas := ["penaUsoFuerzaPublicaContraOrdenesArt288"] }
  , { unidadId := "art-289", categoria := .regla_determinista, resumen := "Testaferrismo (3-5 años o pena del delito encubierto; extinción y 500-1000 SBU persona jurídica).", funcionesAsociadas := ["penaTestaferrismoArt289", "sancionJuridicaTestaferrismoArt289"] }
  , { unidadId := "art-290", categoria := .regla_determinista, resumen := "Delitos contra bienes institucionales de FF.AA., Policía o SNAI (1 a 3 años).", funcionesAsociadas := ["penaDelitosBienesFuerzaPublicaArt290"] }
  , { unidadId := "art-291", categoria := .regla_determinista, resumen := "Elusión de responsabilidades en actos de servicio causando daños (6 meses a 1 año).", funcionesAsociadas := ["penaElusionServicioArt291"] }
  , { unidadId := "art-292", categoria := .regla_determinista, resumen := "Alteración o destrucción de vestigios o evidencias de investigación (1 a 3 años).", funcionesAsociadas := ["penaAlteracionEvidenciasArt292"] }
  , { unidadId := "art-293", categoria := .regla_determinista, resumen := "Extralimitación en ejecución de acto de servicio con resultado de muerte (7 a 10 años).", funcionesAsociadas := ["penaExtralimitacionServicioArt293"] }
  , { unidadId := "art-294", categoria := .regla_determinista, resumen := "Abuso de facultades de mando en FF.AA. o Policía Nacional (1 a 3 años).", funcionesAsociadas := ["penaAbusoFacultadesMandoArt294"] }
  , { unidadId := "art-295", categoria := .regla_determinista, resumen := "Negativa a prestar auxilio requerido por autoridad civil (15 a 30 días).", funcionesAsociadas := ["penaNegativaAuxilioArt295"] }
  , { unidadId := "art-297", categoria := .regla_determinista, resumen := "Enriquecimiento privado no justificado superior a 200 SBU (3 a 5 años).", funcionesAsociadas := ["penaEnriquecimientoPrivadoArt297"] }
  , { unidadId := "art-298", categoria := .regla_derrotable, resumen := "Defraudación tributaria por grupos de numerales, umbral 100 SBU, eximente 1 año y demora > 10 días.", funcionesAsociadas := ["GrupoDefraudacionArt298", "penaDefraudacionTributariaArt298", "sancionJuridicaDefraudacionTributariaArt298"] }
  , { unidadId := "art-299", categoria := .regla_determinista, resumen := "Defraudación aduanera (> 150 SBU, 6-24 meses, multa 10x tributos, ventana fraccionamiento 12 meses).", funcionesAsociadas := ["sancionDefraudacionAduaneraArt299", "enVentanaFraccionamientoAduaneroArt299"] }
  , { unidadId := "art-302", categoria := .regla_determinista, resumen := "Mal uso de exenciones o suspensiones tributarias aduaneras (> 150 SBU: 3-5 vendedor, 1-3 adquirente).", funcionesAsociadas := ["penaMalUsoExencionAduaneraArt302"] }
  , { unidadId := "art-303", categoria := .regla_determinista, resumen := "Agravantes aduaneros (tributos > 300 SBU fija máximo; incapacidad de servidor 2x pena).", funcionesAsociadas := ["aplicarAgravanteAduaneroArt303", "incapacidadServidorAduaneroAniosArt303"] }
  , { unidadId := "art-304", categoria := .regla_determinista, resumen := "Tráfico de moneda adulterada, modificada o falseada (1 a 3 años).", funcionesAsociadas := ["penaTraficoMonedaArt304"] }
  , { unidadId := "art-305", categoria := .regla_determinista, resumen := "Producción, tenencia y tráfico de instrumentos para falsificación de moneda (3 a 5 años).", funcionesAsociadas := ["penaInstrumentosFalsificacionMonedaArt305"] }
  , { unidadId := "art-306", categoria := .regla_determinista, resumen := "Falsificación de moneda y documentos equivalentes de pago (5 a 7 años).", funcionesAsociadas := ["penaFalsificacionMonedaYDocumentosArt306"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coip_b3_consumo_personal_y_cannabis_terapeutico_exentos_art220 :
    ∀ (aut esPrec nna : Bool) (esc : EscalaTrafico),
      penaTraficoSustanciasArt220 aut true false esPrec nna esc = .exento ∧
      penaTraficoSustanciasArt220 aut false true esPrec nna esc = .exento := by
  intro aut esPrec nna esc
  constructor <;> simp [penaTraficoSustanciasArt220]

theorem thm_coip_b3_clonacion_humana_nunca_exenta_art214 :
    ∀ (finEnf : Bool),
      penaManipulacionGeneticaArt214 .clonacionHumana finEnf = .anios ⟨7⟩ ⟨10⟩ := by
  intro finEnf
  rfl

theorem thm_coip_b3_enriquecimiento_ilicito_gap_400_sbu_art279 :
    penaEnriquecimientoIlicitoArt279 ⟨400⟩ = none ∧
    ∀ (n : Nat), n > 400 → penaEnriquecimientoIlicitoArt279 ⟨n⟩ = some (.anios ⟨7⟩ ⟨10⟩) := by
  constructor
  · decide
  · intro n hn
    unfold penaEnriquecimientoIlicitoArt279 umbralBajoEnriquecimientoSBUArt279 umbralAltoEnriquecimientoSBUArt279
    have h1 : (n == 0) = false := by
      cases n with
      | zero => omega
      | succ _ => rfl
    have h2 : ¬(n ≤ 200) := by omega
    have h3 : ¬(n < 400) := by omega
    have h4 : n > 400 := hn
    simp [h1, h2, h3, h4]

theorem thm_coip_b3_hidrocarburos_transporte_comunal_excluido_art264_265 :
    ∀ (modif finGdo : Bool) (esc : EscalaTrafico),
      penaHidrocarburosArt264 true modif finGdo esc = .exento ∧
      penaHidrocarburosFronteraArt265 true finGdo esc = .exento := by
  intro modif finGdo esc
  constructor <;> rfl

theorem thm_coip_b3_incapacidad_servidor_aduanero_doble_pena_art303 :
    ∀ (a : Anios),
      (incapacidadServidorAduaneroAniosArt303 a).valor = 2 * a.valor := by
  intro a
  rfl

theorem thm_coip_b3_sancion_juridica_ambiental_monotona_art258 :
    ∀ (a : Anios),
      a.valor > 5 →
      sancionJuridicaAmbientalArt258 a = .multaYClausuraDefinitiva { minimo := ⟨500⟩, maximo := ⟨1000⟩ } := by
  intro a ha
  unfold sancionJuridicaAmbientalArt258 umbralPenaGraveAmbientalAniosArt258
  simp [ha]

theorem thm_coip_b3_retencion_iess_dentro_90_dias_exenta_art242 :
    ∀ (d : Dias) (dep : Bool),
      d.valor ≤ 90 →
      penaRetencionAportesIESSArt242 d dep = .exento := by
  intro d dep hd
  unfold penaRetencionAportesIESSArt242 plazoMaximoDepositoIESSDiasArt242
  have hgt : ¬(d.valor > 90) := by omega
  simp [hgt]

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    penaSuplantacionIdentidadArt212 true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaSuplantacionIdentidadArt212 false = .exento ∧
    penaTraficoMigrantesArt213 true false false = .anios ⟨7⟩ ⟨10⟩ ∧
    penaTraficoMigrantesArt213 true true false = .anios ⟨10⟩ ⟨13⟩ ∧
    penaTraficoMigrantesArt213 true false true = .anios ⟨22⟩ ⟨26⟩ ∧
    penaTraficoMigrantesArt213 false true true = .exento ∧
    sancionJuridicaTraficoMigrantesArt213 true = .extincion ∧
    sancionJuridicaTraficoMigrantesArt213 false = .ninguna ∧
    penaManipulacionGeneticaArt214 .manipulacionGenotipo false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaManipulacionGeneticaArt214 .manipulacionGenotipo true = .exento ∧
    penaManipulacionGeneticaArt214 .terapiaCelulasGerminales false = .anios ⟨5⟩ ⟨7⟩ ∧
    penaManipulacionGeneticaArt214 .terapiaCelulasGerminales true = .exento ∧
    penaManipulacionGeneticaArt214 .clonacionHumana true = .anios ⟨7⟩ ⟨10⟩ ∧
    penaDanoPermanenteSaludArt215 true = .anios ⟨7⟩ ⟨10⟩ ∧
    penaDanoPermanenteSaludArt215 false = .exento ∧
    penaContaminacionAlimentosArt216 true false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaContaminacionAlimentosArt216 true true = .meses ⟨2⟩ ⟨6⟩ ∧
    penaContaminacionAlimentosArt216 false true = .exento ∧
    penaProductosCaducadosArt217 .medicamentoODispositivo false false = { pena := .meses ⟨6⟩ ⟨24⟩, multa := none, inhabilitacionMeses := ⟨0⟩ } ∧
    penaProductosCaducadosArt217 .medicamentoODispositivo true false = { pena := .anios ⟨3⟩ ⟨5⟩, multa := none, inhabilitacionMeses := ⟨6⟩ } ∧
    penaProductosCaducadosArt217 .productoUsoOConsumoHumano false false = { pena := .meses ⟨6⟩ ⟨12⟩, multa := none, inhabilitacionMeses := ⟨0⟩ } ∧
    penaProductosCaducadosArt217 .productoUsoOConsumoHumano true true = { pena := .anios ⟨10⟩ ⟨13⟩, multa := none, inhabilitacionMeses := ⟨0⟩ } ∧
    sancionJuridicaCaducadosArt217 true = .multaYExtincion { minimo := ⟨30⟩, maximo := ⟨50⟩ } ∧
    sancionJuridicaCaducadosArt217 false = .ninguna ∧
    penaProductosFalsificadosArt217_1 false false = { pena := .anios ⟨5⟩ ⟨7⟩, multa := none, inhabilitacionMeses := ⟨0⟩ } ∧
    penaProductosFalsificadosArt217_1 true false = { pena := .anios ⟨7⟩ ⟨10⟩, multa := none, inhabilitacionMeses := ⟨12⟩ } ∧
    penaProductosFalsificadosArt217_1 true true = { pena := .anios ⟨10⟩ ⟨13⟩, multa := none, inhabilitacionMeses := ⟨0⟩ } ∧
    sancionJuridicaFalsificadosArt217_1 true = .multaYExtincion { minimo := ⟨50⟩, maximo := ⟨100⟩ } ∧
    sancionJuridicaFalsificadosArt217_1 false = .ninguna ∧
    penaDesatencionEmergenciaArt218 true false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaDesatencionEmergenciaArt218 true true = .anios ⟨13⟩ ⟨16⟩ ∧
    penaDesatencionEmergenciaArt218 false true = .exento ∧
    sancionJuridicaDesatencionArt218 true = .multaYClausuraTemporal { minimo := ⟨30⟩, maximo := ⟨50⟩ } ∧
    sancionJuridicaDesatencionArt218 false = .ninguna := by
  decide

example :
    penaProduccionIlicitaSustanciasArt219 false false = { pena := .anios ⟨13⟩ ⟨16⟩, multa := none, inhabilitacionMeses := ⟨0⟩ } ∧
    penaProduccionIlicitaSustanciasArt219 false true = { pena := .anios ⟨7⟩ ⟨10⟩, multa := some { minimo := ⟨20⟩, maximo := ⟨30⟩ }, inhabilitacionMeses := ⟨0⟩ } ∧
    penaProduccionIlicitaSustanciasArt219 true false = { pena := .exento, multa := none, inhabilitacionMeses := ⟨0⟩ } ∧
    penaTraficoSustanciasArt220 false false false false false .minima = .anios ⟨3⟩ ⟨5⟩ ∧
    penaTraficoSustanciasArt220 false false false false false .mediana = .anios ⟨5⟩ ⟨7⟩ ∧
    penaTraficoSustanciasArt220 false false false false false .alta = .anios ⟨19⟩ ⟨22⟩ ∧
    penaTraficoSustanciasArt220 false false false false false .gran = .anios ⟨22⟩ ⟨26⟩ ∧
    penaTraficoSustanciasArt220 false false false true false .minima = .anios ⟨7⟩ ⟨10⟩ ∧
    penaTraficoSustanciasArt220 false false false false true .minima = .meses ⟨80⟩ ⟨80⟩ ∧
    penaTraficoSustanciasArt220 false true false false false .gran = .exento ∧
    sancionFinanciamientoTraficoArt221 true = { pena := .anios ⟨16⟩ ⟨19⟩, multa := some { minimo := ⟨600⟩, maximo := ⟨1200⟩ }, inhabilitacionMeses := ⟨0⟩ } ∧
    sancionFinanciamientoTraficoArt221 false = { pena := .exento, multa := none, inhabilitacionMeses := ⟨0⟩ } ∧
    penaSiembraCultivoArt222 true false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaSiembraCultivoArt222 true true = .exento ∧
    penaSuministroIlicitoArt223 true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaSuministroIlicitoArt223 false = .exento ∧
    penaPrescripcionInjustificadaArt224 true false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaPrescripcionInjustificadaArt224 true true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaPrescripcionInjustificadaArt224 false true = .exento ∧
    penaIncriminacionMalaFeArt225 false = .anios ⟨5⟩ ⟨7⟩ ∧
    penaIncriminacionMalaFeArt225 true = .anios ⟨7⟩ ⟨7⟩ ∧
    penaRevelacionBaseDatosArt229 false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaRevelacionBaseDatosArt229 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaInterceptacionYPhishingArt230 false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaInterceptacionYPhishingArt230 true = .exento ∧
    penaTransferenciaElectronicaIlicitaArt231 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaTransferenciaElectronicaIlicitaArt231 false = .exento ∧
    penaAtaqueIntegridadInformaticaArt232 false false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaAtaqueIntegridadInformaticaArt232 false true = .anios ⟨5⟩ ⟨7⟩ ∧
    penaAtaqueIntegridadInformaticaArt232 true true = .exento ∧
    penaInfoClasificadaArt233 true false false = { pena := .anios ⟨5⟩ ⟨7⟩, multa := none, inhabilitacionMeses := ⟨0⟩ } ∧
    penaInfoClasificadaArt233 false true false = { pena := .anios ⟨3⟩ ⟨5⟩, multa := none, inhabilitacionMeses := ⟨0⟩ } ∧
    penaInfoClasificadaArt233 false false true = { pena := .anios ⟨7⟩ ⟨10⟩, multa := none, inhabilitacionMeses := ⟨6⟩ } ∧
    penaInfoClasificadaArt233 false false false = { pena := .exento, multa := none, inhabilitacionMeses := ⟨0⟩ } := by
  decide

example :
    penaAccesoNoConsentidoArt234 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaAccesoNoConsentidoArt234 false = .exento ∧
    penaFalsificacionInformaticaArt234_1 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaFalsificacionInformaticaArt234_1 false = .exento ∧
    penaAgravadaInfraCriticaArt234_2 .integridadSistemaGeneralArt232 false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaAgravadaInfraCriticaArt234_2 .integridadSistemaGeneralArt232 true = .meses ⟨80⟩ ⟨80⟩ ∧
    penaAgravadaInfraCriticaArt234_2 .integridadSistemaPublicoOSeguridadArt232 false = .anios ⟨5⟩ ⟨7⟩ ∧
    penaAgravadaInfraCriticaArt234_2 .integridadSistemaPublicoOSeguridadArt232 true = .meses ⟨112⟩ ⟨112⟩ ∧
    penaAgravadaInfraCriticaArt234_2 .accesoNoConsentidoArt234 false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaAgravadaInfraCriticaArt234_2 .accesoNoConsentidoArt234 true = .meses ⟨80⟩ ⟨80⟩ ∧
    penaAgravadaInfraCriticaArt234_2 .falsificacionInformaticaArt234_1 false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaAgravadaInfraCriticaArt234_2 .falsificacionInformaticaArt234_1 true = .meses ⟨80⟩ ⟨80⟩ ∧
    esConceptoInformaticoDefinidoArt234_4 .contenidoDigital = true ∧
    esConceptoInformaticoDefinidoArt234_4 .sistemaInformatico = true ∧
    penaEnganoCompradorArt235 true = .meses ⟨6⟩ ⟨12⟩ ∧
    penaEnganoCompradorArt235 false = .exento ∧
    sancionJuridicaEnganoCompradorArt235 true = .multaSola { minimo := ⟨10⟩, maximo := ⟨15⟩ } ∧
    sancionJuridicaEnganoCompradorArt235 false = .ninguna ∧
    penaCasinosJuegosAzarArt236 false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaCasinosJuegosAzarArt236 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaDestruccionPatrimonioCulturalArt237 false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaDestruccionPatrimonioCulturalArt237 true = .anios ⟨3⟩ ⟨3⟩ ∧
    sancionJuridicaPatrimonioCulturalArt237 true = .disolucion ∧
    sancionJuridicaPatrimonioCulturalArt237 false = .ninguna ∧
    penaTraficoPatrimonioCulturalArt238 false = .anios ⟨5⟩ ⟨7⟩ ∧
    penaTraficoPatrimonioCulturalArt238 true = .anios ⟨7⟩ ⟨10⟩ ∧
    penaFalsificacionPatrimonioCulturalArt239 true = .meses ⟨6⟩ ⟨24⟩ ∧
    penaFalsificacionPatrimonioCulturalArt239 false = .exento ∧
    penaSustraccionPatrimonioCulturalArt240 false false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaSustraccionPatrimonioCulturalArt240 true false = .anios ⟨5⟩ ⟨7⟩ ∧
    penaSustraccionPatrimonioCulturalArt240 false true = .anios ⟨7⟩ ⟨10⟩ ∧
    penaImpedimentoHuelgaArt241 false = .meses ⟨2⟩ ⟨6⟩ ∧
    penaImpedimentoHuelgaArt241 true = .meses ⟨6⟩ ⟨12⟩ ∧
    penaRetencionAportesIESSArt242 ⟨89⟩ false = .exento ∧
    penaRetencionAportesIESSArt242 ⟨90⟩ false = .exento ∧
    penaRetencionAportesIESSArt242 ⟨91⟩ false = .anios ⟨1⟩ ⟨3⟩ ∧
    sancionJuridicaRetencionIESSArt242 true = .clausuraTemporalHastaPago ∧
    sancionJuridicaRetencionIESSArt242 false = .ninguna ∧
    sancionJuridicaFaltaAfiliacionArt243 ⟨47⟩ false = .ninguna ∧
    sancionJuridicaFaltaAfiliacionArt243 ⟨48⟩ false = .ninguna ∧
    sancionJuridicaFaltaAfiliacionArt243 ⟨49⟩ false = .intervencionYMultaPorEmpleado { minimo := ⟨3⟩, maximo := ⟨5⟩ } ∧
    penaFaltaAfiliacionEmpleadorArt244 ⟨29⟩ ⟨49⟩ false = .exento ∧
    penaFaltaAfiliacionEmpleadorArt244 ⟨30⟩ ⟨49⟩ false = .exento ∧
    penaFaltaAfiliacionEmpleadorArt244 ⟨31⟩ ⟨48⟩ false = .exento ∧
    penaFaltaAfiliacionEmpleadorArt244 ⟨31⟩ ⟨49⟩ false = .dias ⟨3⟩ ⟨7⟩ := by
  decide

example :
    penaInvasionAreasProtegidasArt245 false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaInvasionAreasProtegidasArt245 true = .anios ⟨3⟩ ⟨3⟩ ∧
    penaIncendiosForestalesArt246 false false false false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaIncendiosForestalesArt246 false false true false = .meses ⟨48⟩ ⟨48⟩ ∧
    penaIncendiosForestalesArt246 true false false false = .exento ∧
    penaIncendiosForestalesArt246 true true false false = .meses ⟨3⟩ ⟨6⟩ ∧
    penaIncendiosForestalesArt246 false false false true = .anios ⟨13⟩ ⟨16⟩ ∧
    penaFloraFaunaSilvestreArt247 false false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaFloraFaunaSilvestreArt247 false true = .anios ⟨3⟩ ⟨3⟩ ∧
    penaFloraFaunaSilvestreArt247 true true = .exento ∧
    penaPatrimonioGeneticoArt248 .accesoNoAutorizado false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaPatrimonioGeneticoArt248 .accesoNoAutorizado true = .meses ⟨80⟩ ⟨80⟩ ∧
    penaPatrimonioGeneticoArt248 .erosionGenetica true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaPatrimonioGeneticoArt248 .perdidaGenetica false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaLesionesFaunaUrbanaArt249 false false false = .meses ⟨2⟩ ⟨6⟩ ∧
    penaLesionesFaunaUrbanaArt249 false true false = .meses ⟨6⟩ ⟨12⟩ ∧
    penaLesionesFaunaUrbanaArt249 false true true = .meses ⟨12⟩ ⟨12⟩ ∧
    penaLesionesFaunaUrbanaArt249 true true true = .exento ∧
    penaAbusoSexualAnimalArt250 false = .meses ⟨6⟩ ⟨12⟩ ∧
    penaAbusoSexualAnimalArt250 true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaMuerteAnimalArt250_1 false false false = .meses ⟨6⟩ ⟨12⟩ ∧
    penaMuerteAnimalArt250_1 false true false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaMuerteAnimalArt250_1 false true true = .anios ⟨3⟩ ⟨3⟩ ∧
    penaMuerteAnimalArt250_1 true true true = .exento ∧
    penaPeleasAnimalesArt250_2 false false false = .meses ⟨2⟩ ⟨6⟩ ∧
    penaPeleasAnimalesArt250_2 false true false = .meses ⟨6⟩ ⟨12⟩ ∧
    penaPeleasAnimalesArt250_2 false false true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaPeleasAnimalesArt250_2 true true true = .exento ∧
    penaAbandonoAnimalArt250_3 true = .trabajoComunitario ⟨20⟩ ⟨50⟩ ∧
    penaAbandonoAnimalArt250_3 false = .exento ∧
    penaMaltratoTemporalAnimalArt250_4 true = .trabajoComunitario ⟨50⟩ ⟨100⟩ ∧
    penaMaltratoTemporalAnimalArt250_4 false = .exento ∧
    penaDelitoContraAguaArt251 false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaDelitoContraAguaArt251 true = .anios ⟨5⟩ ⟨5⟩ ∧
    penaDelitoContraSueloArt252 false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaDelitoContraSueloArt252 true = .anios ⟨5⟩ ⟨5⟩ ∧
    penaSustanciasPeligrosasArt254 false false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaSustanciasPeligrosasArt254 true false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaSustanciasPeligrosasArt254 false true = .anios ⟨16⟩ ⟨19⟩ ∧
    penaFalsedadAmbientalArt255 false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaFalsedadAmbientalArt255 true = .anios ⟨3⟩ ⟨3⟩ ∧
    exigeRestauracionYRepeticionAmbientalArt257 true true = (true, true) ∧
    exigeRestauracionYRepeticionAmbientalArt257 true false = (true, false) ∧
    sancionJuridicaAmbientalArt258 ⟨2⟩ = .multaYClausuraTemporal { minimo := ⟨100⟩, maximo := ⟨300⟩ } ∧
    sancionJuridicaAmbientalArt258 ⟨3⟩ = .multaYClausuraTemporal { minimo := ⟨100⟩, maximo := ⟨300⟩ } ∧
    sancionJuridicaAmbientalArt258 ⟨4⟩ = .multaYClausuraTemporal { minimo := ⟨200⟩, maximo := ⟨500⟩ } ∧
    sancionJuridicaAmbientalArt258 ⟨5⟩ = .multaYClausuraTemporal { minimo := ⟨200⟩, maximo := ⟨500⟩ } ∧
    sancionJuridicaAmbientalArt258 ⟨6⟩ = .multaYClausuraDefinitiva { minimo := ⟨500⟩, maximo := ⟨1000⟩ } := by
  decide

example :
    sancionMineriaIlicitaArt260 false false false false false = { pena := .anios ⟨16⟩ ⟨20⟩, multa := none, inhabilitacionMeses := ⟨0⟩ } ∧
    sancionMineriaIlicitaArt260 true true true false false = { pena := .exento, multa := none, inhabilitacionMeses := ⟨0⟩ } ∧
    sancionMineriaIlicitaArt260 true false false false false = { pena := .anios ⟨13⟩ ⟨16⟩, multa := none, inhabilitacionMeses := ⟨0⟩ } ∧
    sancionMineriaIlicitaArt260 false false false true false = { pena := .anios ⟨22⟩ ⟨26⟩, multa := none, inhabilitacionMeses := ⟨0⟩ } ∧
    sancionMineriaIlicitaArt260 false false false true true = { pena := .anios ⟨26⟩ ⟨30⟩, multa := some { minimo := ⟨1000⟩, maximo := ⟨1500⟩ }, inhabilitacionMeses := ⟨0⟩ } ∧
    penaFinanciamientoMineriaIlicitaArt261 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaFinanciamientoMineriaIlicitaArt261 false = .exento ∧
    penaParalizacionHidrocarburosArt262 .localOParcial = .anios ⟨1⟩ ⟨3⟩ ∧
    penaParalizacionHidrocarburosArt262 .cantonMismaProvinciaOServiciosEsenciales = .anios ⟨3⟩ ⟨5⟩ ∧
    penaParalizacionHidrocarburosArt262 .dosOMasProvinciasOFinGDO = .anios ⟨5⟩ ⟨7⟩ ∧
    penaAdulteracionHidrocarburosArt263 true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaAdulteracionHidrocarburosArt263 false = .exento ∧
    penaHidrocarburosArt264 false false false .minima = .anios ⟨1⟩ ⟨3⟩ ∧
    penaHidrocarburosArt264 false false false .mediana = .anios ⟨3⟩ ⟨5⟩ ∧
    penaHidrocarburosArt264 false false false .alta = .anios ⟨5⟩ ⟨7⟩ ∧
    penaHidrocarburosArt264 false false false .gran = .anios ⟨7⟩ ⟨10⟩ ∧
    penaHidrocarburosArt264 false true false .minima = .anios ⟨3⟩ ⟨3⟩ ∧
    penaHidrocarburosArt264 false false true .minima = .meses ⟨48⟩ ⟨48⟩ ∧
    penaHidrocarburosMenorMinimaArt264_1 true = .dias ⟨30⟩ ⟨30⟩ ∧
    penaHidrocarburosMenorMinimaArt264_1 false = .exento ∧
    penaHidrocarburosFronteraArt265 false false .minima = .anios ⟨3⟩ ⟨5⟩ ∧
    penaHidrocarburosFronteraArt265 false false .mediana = .anios ⟨5⟩ ⟨7⟩ ∧
    penaHidrocarburosFronteraArt265 false false .alta = .anios ⟨7⟩ ⟨10⟩ ∧
    penaHidrocarburosFronteraArt265 false false .gran = .anios ⟨10⟩ ⟨13⟩ ∧
    penaHidrocarburosFronteraArt265 false true .gran = .meses ⟨208⟩ ⟨208⟩ ∧
    penaSustraccionHidrocarburosArt266 false .minima = .anios ⟨3⟩ ⟨5⟩ ∧
    penaSustraccionHidrocarburosArt266 false .mediana = .anios ⟨5⟩ ⟨7⟩ ∧
    penaSustraccionHidrocarburosArt266 false .alta = .anios ⟨7⟩ ⟨10⟩ ∧
    penaSustraccionHidrocarburosArt266 false .gran = .anios ⟨10⟩ ⟨13⟩ ∧
    penaSustraccionHidrocarburosArt266 true .minima = .meses ⟨80⟩ ⟨80⟩ ∧
    sancionJuridicaHidrocarburosArt267 true false = .disolucion ∧
    sancionJuridicaHidrocarburosArt267 false true = .multaYClausuraDefinitiva { minimo := ⟨500⟩, maximo := ⟨1000⟩ } ∧
    sancionJuridicaHidrocarburosArt267 false false = .multaYClausuraTemporalDias { minimo := ⟨500⟩, maximo := ⟨1000⟩ } ⟨30⟩ ⟨180⟩ ∧
    penaRevelacionInfoHidrocarburosArt267_1 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaRevelacionInfoHidrocarburosArt267_1 false = .exento := by
  decide

example :
    sancionPrevaricatoJuezArt268 false = { pena := .anios ⟨5⟩ ⟨7⟩, multa := some { minimo := ⟨20⟩, maximo := ⟨30⟩ }, inhabilitacionMeses := ⟨12⟩ } ∧
    sancionPrevaricatoJuezArt268 true = { pena := .anios ⟨7⟩ ⟨10⟩, multa := some { minimo := ⟨20⟩, maximo := ⟨30⟩ }, inhabilitacionMeses := ⟨12⟩ } ∧
    penaPrevaricatoAbogadoArt269 true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaPrevaricatoAbogadoArt269 false = .exento ∧
    penaPerjurioYFalsoTestimonioArt270 false false false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaPerjurioYFalsoTestimonioArt270 false false true = .anios ⟨5⟩ ⟨7⟩ ∧
    penaPerjurioYFalsoTestimonioArt270 false true false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaPerjurioYFalsoTestimonioArt270 false true true = .anios ⟨7⟩ ⟨10⟩ ∧
    penaPerjurioYFalsoTestimonioArt270 true true true = .exento ∧
    sancionObstruccionJusticiaArt270_1 false = { pena := .anios ⟨5⟩ ⟨7⟩, multa := some { minimo := ⟨24⟩, maximo := ⟨40⟩ }, inhabilitacionMeses := ⟨0⟩ } ∧
    sancionObstruccionJusticiaArt270_1 true = { pena := .anios ⟨7⟩ ⟨7⟩, multa := some { minimo := ⟨24⟩, maximo := ⟨40⟩ }, inhabilitacionMeses := ⟨0⟩ } ∧
    penaDenunciaMaliciosaArt271 true = .meses ⟨6⟩ ⟨12⟩ ∧
    penaDenunciaMaliciosaArt271 false = .exento ∧
    penaFraudeProcesalArt272 true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaFraudeProcesalArt272 false = .exento ∧
    sancionRevelacionIdentidadProtegidoArt273 false = { pena := .anios ⟨5⟩ ⟨7⟩, multa := some { minimo := ⟨24⟩, maximo := ⟨40⟩ }, inhabilitacionMeses := ⟨0⟩ } ∧
    sancionRevelacionIdentidadProtegidoArt273 true = { pena := .anios ⟨7⟩ ⟨10⟩, multa := some { minimo := ⟨40⟩, maximo := ⟨80⟩ }, inhabilitacionMeses := ⟨0⟩ } ∧
    penaEvasionFugaArt274 false false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaEvasionFugaArt274 false true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaEvasionFugaArt274 true true = .meses ⟨6⟩ ⟨12⟩ ∧
    penaIngresoArticulosProhibidosArt275 true false false false = .exento ∧
    penaIngresoArticulosProhibidosArt275 false false false false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaIngresoArticulosProhibidosArt275 false false true false = .anios ⟨3⟩ ⟨3⟩ ∧
    penaIngresoArticulosProhibidosArt275 false true false false = .anios ⟨5⟩ ⟨7⟩ ∧
    penaIngresoArticulosProhibidosArt275 false false false true = .anios ⟨6⟩ ⟨6⟩ ∧
    penaIngresoArticulosProhibidosArt275 false false true true = .anios ⟨10⟩ ⟨10⟩ ∧
    penaIngresoArticulosProhibidosArt275 false true false true = .anios ⟨14⟩ ⟨14⟩ ∧
    penaOmisionDenunciaEspecialArt276 false false = .meses ⟨2⟩ ⟨6⟩ ∧
    penaOmisionDenunciaEspecialArt276 false true = .meses ⟨6⟩ ⟨6⟩ ∧
    penaOmisionDenunciaEspecialArt276 true false = .meses ⟨8⟩ ⟨8⟩ ∧
    penaOmisionDenunciaServidorArt277 true = .dias ⟨15⟩ ⟨30⟩ ∧
    penaOmisionDenunciaServidorArt277 false = .exento := by
  decide

example :
    configuraPeculadoEmpresaPublicaArt278 ⟨999⟩ ⟨2499⟩ true true = false ∧
    configuraPeculadoEmpresaPublicaArt278 ⟨1000⟩ ⟨2500⟩ true true = false ∧
    configuraPeculadoEmpresaPublicaArt278 ⟨1001⟩ ⟨2500⟩ true true = true ∧
    configuraPeculadoEmpresaPublicaArt278 ⟨1000⟩ ⟨2501⟩ true true = true ∧
    penaPeculadoArt278 1 false = .anios ⟨5⟩ ⟨7⟩ ∧
    penaPeculadoArt278 2 false = .anios ⟨7⟩ ⟨10⟩ ∧
    penaPeculadoArt278 3 false = .anios ⟨10⟩ ⟨13⟩ ∧
    penaPeculadoArt278 3 true = .anios ⟨13⟩ ⟨13⟩ ∧
    penaEnriquecimientoIlicitoArt279 ⟨0⟩ = some .exento ∧
    penaEnriquecimientoIlicitoArt279 ⟨1⟩ = some (.anios ⟨3⟩ ⟨5⟩) ∧
    penaEnriquecimientoIlicitoArt279 ⟨199⟩ = some (.anios ⟨3⟩ ⟨5⟩) ∧
    penaEnriquecimientoIlicitoArt279 ⟨200⟩ = some (.anios ⟨3⟩ ⟨5⟩) ∧
    penaEnriquecimientoIlicitoArt279 ⟨201⟩ = some (.anios ⟨5⟩ ⟨7⟩) ∧
    penaEnriquecimientoIlicitoArt279 ⟨399⟩ = some (.anios ⟨5⟩ ⟨7⟩) ∧
    penaEnriquecimientoIlicitoArt279 ⟨400⟩ = none ∧
    penaEnriquecimientoIlicitoArt279 ⟨401⟩ = some (.anios ⟨7⟩ ⟨10⟩) ∧
    penaCohechoArt280 false false false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaCohechoArt280 true false false = .anios ⟨5⟩ ⟨7⟩ ∧
    penaCohechoArt280 false true false = .anios ⟨7⟩ ⟨10⟩ ∧
    penaCohechoArt280 false true true = .anios ⟨10⟩ ⟨10⟩ ∧
    sancionJuridicaCohechoArt280 true = .multaYDisolucionLiquidacion { minimo := ⟨500⟩, maximo := ⟨1000⟩ } ∧
    sancionJuridicaCohechoArt280 false = .ninguna ∧
    penaConcusionArt281 false false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaConcusionArt281 true false = .anios ⟨5⟩ ⟨7⟩ ∧
    penaConcusionArt281 true true = .anios ⟨7⟩ ⟨7⟩ ∧
    penaIncumplimientoDecisionArt282 false false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaIncumplimientoDecisionArt282 true false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaIncumplimientoDecisionArt282 true true = .anios ⟨5⟩ ⟨5⟩ ∧
    penaAtaqueResistenciaArt283 false false false false false = .meses ⟨6⟩ ⟨24⟩ ∧
    penaAtaqueResistenciaArt283 true false false false false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaAtaqueResistenciaArt283 false true false false false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaAtaqueResistenciaArt283 false false true false false = .meses ⟨32⟩ ⟨32⟩ ∧
    penaAtaqueResistenciaArt283 false false false true false = .anios ⟨5⟩ ⟨7⟩ ∧
    penaAtaqueResistenciaArt283 false false false false true = .anios ⟨22⟩ ⟨26⟩ := by
  decide

example :
    penaRupturaSellosArt284 true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaRupturaSellosArt284 false = .exento ∧
    penaTraficoInfluenciasArt285 false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaTraficoInfluenciasArt285 true = .anios ⟨5⟩ ⟨5⟩ ∧
    sancionJuridicaTraficoInfluenciasArt285 true = .multaYDisolucionLiquidacion { minimo := ⟨500⟩, maximo := ⟨1000⟩ } ∧
    sancionJuridicaTraficoInfluenciasArt285 false = .ninguna ∧
    penaOfertaTraficoInfluenciasArt286 false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaOfertaTraficoInfluenciasArt286 true = .anios ⟨5⟩ ⟨5⟩ ∧
    penaUsurpacionFuncionesArt287 false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaUsurpacionFuncionesArt287 true = .meses ⟨6⟩ ⟨12⟩ ∧
    penaUsoFuerzaPublicaContraOrdenesArt288 true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaUsoFuerzaPublicaContraOrdenesArt288 false = .exento ∧
    penaTestaferrismoArt289 false (.anios ⟨10⟩ ⟨13⟩) = .anios ⟨3⟩ ⟨5⟩ ∧
    penaTestaferrismoArt289 true (.anios ⟨10⟩ ⟨13⟩) = .anios ⟨10⟩ ⟨13⟩ ∧
    sancionJuridicaTestaferrismoArt289 true = .multaYExtincion { minimo := ⟨500⟩, maximo := ⟨1000⟩ } ∧
    sancionJuridicaTestaferrismoArt289 false = .ninguna ∧
    penaDelitosBienesFuerzaPublicaArt290 true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaDelitosBienesFuerzaPublicaArt290 false = .exento ∧
    penaElusionServicioArt291 true = .meses ⟨6⟩ ⟨12⟩ ∧
    penaElusionServicioArt291 false = .exento ∧
    penaAlteracionEvidenciasArt292 true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaAlteracionEvidenciasArt292 false = .exento ∧
    penaExtralimitacionServicioArt293 true = .anios ⟨7⟩ ⟨10⟩ ∧
    penaExtralimitacionServicioArt293 false = .exento ∧
    penaAbusoFacultadesMandoArt294 true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaAbusoFacultadesMandoArt294 false = .exento ∧
    penaNegativaAuxilioArt295 true = .dias ⟨15⟩ ⟨30⟩ ∧
    penaNegativaAuxilioArt295 false = .exento ∧
    penaEnriquecimientoPrivadoArt297 ⟨199⟩ = .exento ∧
    penaEnriquecimientoPrivadoArt297 ⟨200⟩ = .exento ∧
    penaEnriquecimientoPrivadoArt297 ⟨201⟩ = .anios ⟨3⟩ ⟨5⟩ := by
  decide

example :
    penaDefraudacionTributariaArt298 .numerales1a11 ⟨50⟩ true ⟨364⟩ false ⟨0⟩ false = .exento ∧
    penaDefraudacionTributariaArt298 .numerales1a11 ⟨50⟩ true ⟨365⟩ false ⟨0⟩ false = .exento ∧
    penaDefraudacionTributariaArt298 .numerales1a11 ⟨50⟩ true ⟨366⟩ false ⟨0⟩ false = .anios ⟨1⟩ ⟨3⟩ ∧
    penaDefraudacionTributariaArt298 .numerales18a20 ⟨50⟩ false ⟨0⟩ true ⟨9⟩ false = .exento ∧
    penaDefraudacionTributariaArt298 .numerales18a20 ⟨50⟩ false ⟨0⟩ true ⟨10⟩ false = .exento ∧
    penaDefraudacionTributariaArt298 .numerales18a20 ⟨50⟩ false ⟨0⟩ true ⟨11⟩ false = .anios ⟨5⟩ ⟨7⟩ ∧
    penaDefraudacionTributariaArt298 .numerales12a14 ⟨99⟩ false ⟨0⟩ false ⟨0⟩ false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaDefraudacionTributariaArt298 .numerales12a14 ⟨100⟩ false ⟨0⟩ false ⟨0⟩ false = .anios ⟨3⟩ ⟨5⟩ ∧
    penaDefraudacionTributariaArt298 .numerales12a14 ⟨101⟩ false ⟨0⟩ false ⟨0⟩ false = .anios ⟨5⟩ ⟨5⟩ ∧
    penaDefraudacionTributariaArt298 .numerales15a17 ⟨100⟩ false ⟨0⟩ false ⟨0⟩ false = .anios ⟨5⟩ ⟨7⟩ ∧
    penaDefraudacionTributariaArt298 .numerales15a17 ⟨101⟩ false ⟨0⟩ false ⟨0⟩ false = .anios ⟨7⟩ ⟨7⟩ ∧
    penaDefraudacionTributariaArt298 .numerales18a20 ⟨100⟩ false ⟨0⟩ false ⟨0⟩ false = .anios ⟨5⟩ ⟨7⟩ ∧
    penaDefraudacionTributariaArt298 .numerales18a20 ⟨101⟩ false ⟨0⟩ false ⟨0⟩ false = .anios ⟨7⟩ ⟨10⟩ ∧
    penaDefraudacionTributariaArt298 .numerales18a20 ⟨101⟩ false ⟨0⟩ false ⟨0⟩ true = .anios ⟨10⟩ ⟨10⟩ ∧
    sancionJuridicaDefraudacionTributariaArt298 true = .multaYExtincion { minimo := ⟨50⟩, maximo := ⟨100⟩ } ∧
    sancionJuridicaDefraudacionTributariaArt298 false = .ninguna ∧
    sancionDefraudacionAduaneraArt299 ⟨149⟩ ⟨1000⟩ false = (.exento, ⟨0⟩) ∧
    sancionDefraudacionAduaneraArt299 ⟨150⟩ ⟨1000⟩ false = (.exento, ⟨0⟩) ∧
    sancionDefraudacionAduaneraArt299 ⟨151⟩ ⟨1000⟩ false = (.meses ⟨6⟩ ⟨24⟩, ⟨10000⟩) ∧
    sancionDefraudacionAduaneraArt299 ⟨151⟩ ⟨1000⟩ true = (.meses ⟨24⟩ ⟨24⟩, ⟨10000⟩) ∧
    enVentanaFraccionamientoAduaneroArt299 ⟨11⟩ = true ∧
    enVentanaFraccionamientoAduaneroArt299 ⟨12⟩ = true ∧
    enVentanaFraccionamientoAduaneroArt299 ⟨13⟩ = false ∧
    penaMalUsoExencionAduaneraArt302 ⟨149⟩ true = .exento ∧
    penaMalUsoExencionAduaneraArt302 ⟨150⟩ true = .exento ∧
    penaMalUsoExencionAduaneraArt302 ⟨151⟩ true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaMalUsoExencionAduaneraArt302 ⟨151⟩ false = .anios ⟨1⟩ ⟨3⟩ ∧
    aplicarAgravanteAduaneroArt303 (.anios ⟨3⟩ ⟨5⟩) ⟨299⟩ false = .anios ⟨3⟩ ⟨5⟩ ∧
    aplicarAgravanteAduaneroArt303 (.anios ⟨3⟩ ⟨5⟩) ⟨300⟩ false = .anios ⟨3⟩ ⟨5⟩ ∧
    aplicarAgravanteAduaneroArt303 (.anios ⟨3⟩ ⟨5⟩) ⟨301⟩ false = .anios ⟨5⟩ ⟨5⟩ ∧
    aplicarAgravanteAduaneroArt303 (.anios ⟨3⟩ ⟨5⟩) ⟨100⟩ true = .anios ⟨5⟩ ⟨5⟩ ∧
    incapacidadServidorAduaneroAniosArt303 ⟨3⟩ = ⟨6⟩ ∧
    penaTraficoMonedaArt304 true = .anios ⟨1⟩ ⟨3⟩ ∧
    penaTraficoMonedaArt304 false = .exento ∧
    penaInstrumentosFalsificacionMonedaArt305 true = .anios ⟨3⟩ ⟨5⟩ ∧
    penaInstrumentosFalsificacionMonedaArt305 false = .exento ∧
    penaFalsificacionMonedaYDocumentosArt306 true = .anios ⟨5⟩ ⟨7⟩ ∧
    penaFalsificacionMonedaYDocumentosArt306 false = .exento := by
  decide

end LeyesEc.Fase7B.NivelA.COIP.Bloque03
