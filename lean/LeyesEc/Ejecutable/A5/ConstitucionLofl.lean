-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Ejecutable.A3.CodigoCivil

namespace LeyesEc.Ejecutable.A5.ConstitucionLofl

open LeyesEc.Ejecutable
open LeyesEc.Ejecutable.A3.CodigoCivil

def slugConstitucion : String := "constitucion-de-la-republica-del-ecuador"
def slugLOFL : String := "ley-organica-de-la-funcion-legislativa"

/-- Los 9 niveles del orden jerárquico abstracto del art. 425 CRE (P1-13):
    se limita estrictamente a jerarquía abstracta (el principio de competencia del art. 425 inc. 3
    y el régimen de tratados de derechos humanos más favorables del art. 424 se declaran fuera de este orden lineal). -/
inductive JerarquiaArt425 where
  | constitucion
  | tratadosConveniosInternacionales
  | leyesOrganicas
  | leyesOrdinarias
  | normasRegionalesOrdenanzasDistritales
  | decretosReglamentos
  | ordenanzas
  | acuerdosResoluciones
  | demasActosDecisionesPoderesPublicos
  deriving Repr, DecidableEq, BEq

def rangoJerarquiaArt425 : JerarquiaArt425 → Nat
  | .constitucion => 1
  | .tratadosConveniosInternacionales => 2
  | .leyesOrganicas => 3
  | .leyesOrdinarias => 4
  | .normasRegionalesOrdenanzasDistritales => 5
  | .decretosReglamentos => 6
  | .ordenanzas => 7
  | .acuerdosResoluciones => 8
  | .demasActosDecisionesPoderesPublicos => 9

def prevaleceJerarquiaAbstractaArt425 (a b : JerarquiaArt425) : Bool :=
  rangoJerarquiaArt425 a < rangoJerarquiaArt425 b

/-- Mayorías legislativas según LOFL art. 8 (se rechaza `0` integrantes/presentes):
    - `mayoriaSimpleLOFL8 N = ⌈N/2 + 1⌉ = (N + 1)/2 + 1` (redondeo al entero inmediato superior)
    - `mayoriaAbsolutaEstricta N = ⌊N/2⌋ + 1`
    - `mayoriaAbsolutaTechoLOFL8 N = ⌈N/2 + 1⌉ = (N + 1)/2 + 1`
    - `mayoriaCalificadaLOFL8 N = ⌈2N/3⌉ = (2*N + 2)/3` -/
def mayoriaSimpleLOFL8 (presentes : Nat) : Option Nat :=
  if presentes == 0 then none else some (((presentes + 1) / 2) + 1)

def mayoriaAbsolutaEstricta (integrantes : Nat) : Option Nat :=
  if integrantes == 0 then none else some ((integrantes / 2) + 1)

def mayoriaAbsolutaTechoLOFL8 (integrantes : Nat) : Option Nat :=
  if integrantes == 0 then none else some (((integrantes + 1) / 2) + 1)

def mayoriaCalificadaLOFL8 (integrantes : Nat) : Option Nat :=
  if integrantes == 0 then none else some ((2 * integrantes + 2) / 3)

def cuartaParteAsamblea (integrantes : Nat) : Option Nat :=
  if integrantes == 0 then none else some ((integrantes + 3) / 4)

def terceraParteAsamblea (integrantes : Nat) : Option Nat :=
  if integrantes == 0 then none else some ((integrantes + 2) / 3)

inductive TipoObjecionPresidencial where
  | total
  | parcial
  | inconstitucionalidad
  deriving Repr, DecidableEq, BEq

inductive AccionAsambleaObjecion where
  | allanarse
  | ratificar
  | sinPronunciamiento
  deriving Repr, DecidableEq, BEq

/-- Resultado tipado del dictamen de la Corte Constitucional (Const. art. 139, LOFL art. 65, P0-09). -/
inductive DictamenInconstitucionalidadCCE where
  | pendiente
  | inconstitucionalidadTotal
  | inconstitucionalidadParcial
  | sinInconstitucionalidad
  deriving Repr, DecidableEq, BEq

structure CasoObjecionPresidencial where
  tipo : TipoObjecionPresidencial
  accion : AccionAsambleaObjecion
  integrantesAsamblea : Nat
  asistentesSesion : Nat
  votosFavor : Nat
  fechaObjecion : FechaCivil
  fechaConsultaOResolucion : FechaCivil
  concurreInconstitucionalidad : Bool := false
  dictamenCCE : DictamenInconstitucionalidadCCE := .sinInconstitucionalidad
  fechaNotificacionDictamen : Option FechaCivil := none
  deriving Repr, DecidableEq, BEq

inductive ResultadoObjecionPresidencial where
  | entradaInvalida
  | sinQuorumLOFLArt7
  | suspendidoPendienteDictamenCCE
  | archivarPorInconstitucionalidadTotal
  | enmendarPorInconstitucionalidadParcial
  | promulgarSinInconstitucionalidad
  | plazoIncumplidoTotalAntesDeUnAnio
  | pendienteEnPlazo30Dias
  | allanamientoTacitoPorPlazo30d
  | allanadoEnmendado
  | fronteraInterpretativaMayoriaAsistentes
  | ratificadoConsensuado
  | noAlcanzaMayoria
  | divergenciaEA12ConstAbsolutaVsLOFLCalificada
  deriving Repr, DecidableEq, BEq

/-- Evalúa objeción presidencial total, parcial y por inconstitucionalidad
    (Const. arts. 138–139; LOFL arts. 7, 8, 64 y 65; P0-07, P0-08, P0-09, P1-08, P1-09).
    - Exige `votosFavor ≤ asistentesSesion ≤ integrantesAsamblea` y quórum de mayoría absoluta (LOFL art. 7)
      para toda votación en sesión.
    - En `.inconstitucionalidad`, tipifica archivo total, enmienda parcial o promulgación sin inconstitucionalidad.
    - En `.parcial` concurrente con inconstitucionalidad, reinicia los 30 días desde `fechaNotificacionDictamen`.
    - En `.sinPronunciamiento` dentro de los 30 días devuelve `pendienteEnPlazo30Dias` (nunca allanamiento anticipado). -/
def evaluarObjecionPresidencial (c : CasoObjecionPresidencial) : ResultadoObjecionPresidencial :=
  if c.integrantesAsamblea == 0 || c.asistentesSesion > c.integrantesAsamblea ||
     !fechaCivilValida c.fechaObjecion || !fechaCivilValida c.fechaConsultaOResolucion then
    .entradaInvalida
  else if fechaADias c.fechaConsultaOResolucion < fechaADias c.fechaObjecion then
    .entradaInvalida
  else
    match c.tipo with
    | .inconstitucionalidad =>
        match c.dictamenCCE with
        | .pendiente => .suspendidoPendienteDictamenCCE
        | .inconstitucionalidadTotal => .archivarPorInconstitucionalidadTotal
        | .inconstitucionalidadParcial => .enmendarPorInconstitucionalidadParcial
        | .sinInconstitucionalidad => .promulgarSinInconstitucionalidad
    | .total =>
        if c.votosFavor > c.asistentesSesion then .entradaInvalida
        else
          let fechaUnAnio := sumarMesesCivil c.fechaObjecion 12
          if fechaADias c.fechaConsultaOResolucion < fechaADias fechaUnAnio then
            .plazoIncumplidoTotalAntesDeUnAnio
          else match mayoriaAbsolutaTechoLOFL8 c.integrantesAsamblea, mayoriaCalificadaLOFL8 c.integrantesAsamblea with
          | some quorumMin, some reqCal =>
              if c.asistentesSesion < quorumMin then .sinQuorumLOFLArt7
              else if c.accion == .ratificar && c.votosFavor ≥ reqCal then .ratificadoConsensuado
              else .noAlcanzaMayoria
          | _, _ => .entradaInvalida
    | .parcial =>
        if c.concurreInconstitucionalidad && c.dictamenCCE == .pendiente then
          .suspendidoPendienteDictamenCCE
        else if c.concurreInconstitucionalidad && c.dictamenCCE == .inconstitucionalidadTotal then
          .archivarPorInconstitucionalidadTotal
        else
          let origenOpt : Option FechaCivil :=
            if c.concurreInconstitucionalidad then c.fechaNotificacionDictamen
            else some c.fechaObjecion
          match origenOpt with
          | none => .entradaInvalida
          | some fOrigen =>
              if !fechaCivilValida fOrigen || fechaADias fOrigen < fechaADias c.fechaObjecion ||
                 fechaADias c.fechaConsultaOResolucion < fechaADias fOrigen then
                .entradaInvalida
              else
                let diasDesdeOrigen := fechaADias c.fechaConsultaOResolucion - fechaADias fOrigen
                if c.accion == .sinPronunciamiento then
                  if diasDesdeOrigen > 30 then .allanamientoTacitoPorPlazo30d
                  else .pendienteEnPlazo30Dias
                else if diasDesdeOrigen > 30 then
                  .allanamientoTacitoPorPlazo30d
                else if c.votosFavor > c.asistentesSesion then
                  .entradaInvalida
                else match mayoriaAbsolutaTechoLOFL8 c.integrantesAsamblea, mayoriaCalificadaLOFL8 c.integrantesAsamblea with
                | some quorumMin, some reqCal =>
                    if c.asistentesSesion < quorumMin then .sinQuorumLOFLArt7
                    else match c.accion with
                    | .allanarse =>
                        let reqEst := (c.asistentesSesion / 2) + 1
                        let reqLofl8 := ((c.asistentesSesion + 1) / 2) + 1
                        if c.votosFavor ≥ reqLofl8 then .allanadoEnmendado
                        else if c.votosFavor ≥ reqEst then .fronteraInterpretativaMayoriaAsistentes
                        else .noAlcanzaMayoria
                    | .ratificar =>
                        if c.votosFavor ≥ reqCal then .ratificadoConsensuado
                        else if c.votosFavor ≥ quorumMin then .divergenciaEA12ConstAbsolutaVsLOFLCalificada
                        else .noAlcanzaMayoria
                    | .sinPronunciamiento => .pendienteEnPlazo30Dias
                | _, _ => .entradaInvalida

/-- Trámite de proyecto económico urgente (Const. art. 140, LOFL arts. 59 y 62, P1-10):
    distingue estado pendiente dentro de 30 días vs. expiración (> 30 días sin resolución → decreto-ley). -/
inductive ResultadoUrgenciaEconomica where
  | informePrematuroMenor5Dias
  | informeTardioMayor10Dias
  | resueltoEnPlazo30Dias
  | pendienteEnPlazo30Dias
  | decretoLeyPorMinisterioDeLaLey
  deriving Repr, DecidableEq, BEq

def evaluarUrgenciaEconomica (diasInformeComision diasTranscurridos : Nat) (asambleaResolvio : Bool) :
    ResultadoUrgenciaEconomica :=
  if diasInformeComision < 5 then .informePrematuroMenor5Dias
  else if diasInformeComision > 10 then .informeTardioMayor10Dias
  else if asambleaResolvio && diasTranscurridos ≤ 30 then .resueltoEnPlazo30Dias
  else if !asambleaResolvio && diasTranscurridos ≤ 30 then .pendienteEnPlazo30Dias
  else .decretoLeyPorMinisterioDeLaLey

/-- Estado de excepción (Const. art. 166, LOFL arts. 45–46, P1-11):
    verifica notificación inicial ≤ 48 h, vigencia ≤ 60 d, y renovación condicionada a
    persistencia de causas + notificación + ≤ 30 d, sin ocultar vicios previos ante revocatoria. -/
structure CasoEstadoExcepcion where
  horasNotificacion : Nat
  diasIniciales : Nat
  tieneProrroga : Bool
  diasProrroga : Nat
  causasPersisten : Bool := true
  renovacionNotificada : Bool := true
  revocadoPorAsamblea : Bool := false
  integrantesAsamblea : Nat := 137
  votosRevocatoria : Nat := 0
  deriving Repr, DecidableEq, BEq

inductive ResultadoEstadoExcepcion where
  | entradaInvalida
  | notificacionExtemporanea
  | vigenciaExcedida
  | caducadoSinNotificacionOJustificacionRenovacion
  | revocadoPorAsamblea
  | conformeConstitucion
  deriving Repr, DecidableEq, BEq

def evaluarEstadoExcepcion (c : CasoEstadoExcepcion) : ResultadoEstadoExcepcion :=
  if c.integrantesAsamblea == 0 || c.votosRevocatoria > c.integrantesAsamblea then .entradaInvalida
  else if c.horasNotificacion > 48 then .notificacionExtemporanea
  else if c.diasIniciales == 0 || c.diasIniciales > 60 then .vigenciaExcedida
  else if !c.tieneProrroga && c.diasProrroga > 0 then .vigenciaExcedida
  else if c.tieneProrroga && (c.diasProrroga == 0 || c.diasProrroga > 30) then .vigenciaExcedida
  else if c.tieneProrroga && (!c.causasPersisten || !c.renovacionNotificada) then
    .caducadoSinNotificacionOJustificacionRenovacion
  else if c.revocadoPorAsamblea then
    match mayoriaAbsolutaTechoLOFL8 c.integrantesAsamblea with
    | some req => if c.votosRevocatoria ≥ req then .revocadoPorAsamblea else .entradaInvalida
    | none => .entradaInvalida
  else .conformeConstitucion

/-- Juicio político (Const. arts. 129, 131 y LOFL arts. 78–95, P1-12):
    emplea fechas civiles exactas (`sumarAniosCivil fCese 1`) y distingue destitución inmediata
    (en funciones) de censura con inhabilitación por 2 años (ex-autoridad, LOFL art. 85). -/
inductive CargoJuicioPolitico where
  | presidenteOVicepresidente
  | ministroOElectoralOJudicatura
  | otraAutoridadArt131
  deriving Repr, DecidableEq, BEq

structure CasoJuicioPolitico where
  cargo : CargoJuicioPolitico
  integrantesAsamblea : Nat
  firmasSolicitud : Nat
  votosCensura : Nat
  fechaCeseCargo : Option FechaCivil
  fechaSolicitud : FechaCivil
  tieneDictamenAdmisibilidadCCE : Bool
  deriving Repr, DecidableEq, BEq

inductive ResultadoJuicioPolitico where
  | entradaInvalida
  | extemporaneoMasDeUnAnio
  | sinFirmasSuficientes
  | faltaDictamenCCE
  | censuradoYDestituido
  | censuradoExAutoridadInhabilitacion2Anios
  | noAlcanzaMayoriaCensura
  deriving Repr, DecidableEq, BEq

def evaluarJuicioPolitico (c : CasoJuicioPolitico) : ResultadoJuicioPolitico :=
  if c.integrantesAsamblea == 0 || c.firmasSolicitud > c.integrantesAsamblea ||
     c.votosCensura > c.integrantesAsamblea || !fechaCivilValida c.fechaSolicitud then
    .entradaInvalida
  else
    let estadoTiempo : Option Bool :=
      match c.fechaCeseCargo with
      | none => some false
      | some fCese =>
          if !fechaCivilValida fCese || fechaADias c.fechaSolicitud < fechaADias fCese then none
          else
            let limite := sumarAniosCivil fCese 1
            some (fechaADias c.fechaSolicitud > fechaADias limite)
    match estadoTiempo with
    | none => .entradaInvalida
    | some true => .extemporaneoMasDeUnAnio
    | some false =>
        let reqFirmasOpt := match c.cargo with
          | .presidenteOVicepresidente => terceraParteAsamblea c.integrantesAsamblea
          | _ => cuartaParteAsamblea c.integrantesAsamblea
        match reqFirmasOpt with
        | none => .entradaInvalida
        | some reqFirmas =>
            if c.firmasSolicitud < reqFirmas then .sinFirmasSuficientes
            else if c.cargo == .presidenteOVicepresidente && !c.tieneDictamenAdmisibilidadCCE then .faltaDictamenCCE
            else
              let reqCensuraOpt := match c.cargo with
                | .otraAutoridadArt131 => mayoriaAbsolutaTechoLOFL8 c.integrantesAsamblea
                | _ => mayoriaCalificadaLOFL8 c.integrantesAsamblea
              match reqCensuraOpt with
              | none => .entradaInvalida
              | some reqCens =>
                  if c.votosCensura ≥ reqCens then
                    match c.fechaCeseCargo with
                    | none => .censuradoYDestituido
                    | some _ => .censuradoExAutoridadInhabilitacion2Anios
                  else .noAlcanzaMayoriaCensura

/-- Teorema EA12 (universal para toda Asamblea con N ≥ 10): la mayoría absoluta (incluso bajo
    redondeo superior de LOFL art. 8) es estrictamente inferior a la mayoría calificada (2/3). -/
theorem ea12_brecha_estricta_para_todo_N_ge_10 (N : Nat) (hN : N ≥ 10) :
    ((N + 1) / 2) + 1 < (2 * N + 2) / 3 := by
  omega

theorem ea12_testigos_quorum_silencio_y_suspension :
    evaluarObjecionPresidencial ⟨.parcial, .ratificar, 137, 137, 80, ⟨2025, 3, 1⟩, ⟨2025, 3, 20⟩, false, .sinInconstitucionalidad, none⟩ =
      .divergenciaEA12ConstAbsolutaVsLOFLCalificada ∧
    evaluarObjecionPresidencial ⟨.parcial, .ratificar, 151, 151, 85, ⟨2025, 6, 1⟩, ⟨2025, 6, 20⟩, false, .sinInconstitucionalidad, none⟩ =
      .divergenciaEA12ConstAbsolutaVsLOFLCalificada ∧
    -- P0-07: votos > asistentes y falta de quórum rechazados
    evaluarObjecionPresidencial ⟨.parcial, .ratificar, 137, 1, 100, ⟨2026, 1, 1⟩, ⟨2026, 1, 2⟩, false, .sinInconstitucionalidad, none⟩ =
      .entradaInvalida ∧
    evaluarObjecionPresidencial ⟨.parcial, .ratificar, 137, 60, 60, ⟨2026, 1, 1⟩, ⟨2026, 1, 2⟩, false, .sinInconstitucionalidad, none⟩ =
      .sinQuorumLOFLArt7 ∧
    -- P0-08: sin pronunciamiento el día 1 o día 29 sigue pendiente, día 31 opera allanamiento tácito
    evaluarObjecionPresidencial ⟨.parcial, .sinPronunciamiento, 137, 0, 0, ⟨2026, 1, 1⟩, ⟨2026, 1, 2⟩, false, .sinInconstitucionalidad, none⟩ =
      .pendienteEnPlazo30Dias ∧
    evaluarObjecionPresidencial ⟨.parcial, .sinPronunciamiento, 137, 0, 0, ⟨2026, 1, 1⟩, ⟨2026, 1, 30⟩, false, .sinInconstitucionalidad, none⟩ =
      .pendienteEnPlazo30Dias ∧
    evaluarObjecionPresidencial ⟨.parcial, .sinPronunciamiento, 137, 0, 0, ⟨2026, 1, 1⟩, ⟨2026, 2, 1⟩, false, .sinInconstitucionalidad, none⟩ =
      .allanamientoTacitoPorPlazo30d ∧
    -- P1-08: concurrencia con inconstitucionalidad reinicia 30 días desde notificación del dictamen CCE
    evaluarObjecionPresidencial ⟨.parcial, .ratificar, 137, 137, 92, ⟨2025, 1, 1⟩, ⟨2025, 3, 10⟩, true, .sinInconstitucionalidad, some ⟨2025, 2, 20⟩⟩ =
      .ratificadoConsensuado ∧
    -- P0-09: dictamen inconstitucionalidad total archiva y parcial ordena enmiendas
    evaluarObjecionPresidencial ⟨.inconstitucionalidad, .ratificar, 137, 137, 92, ⟨2025, 1, 1⟩, ⟨2025, 1, 20⟩, true, .inconstitucionalidadTotal, some ⟨2025, 1, 20⟩⟩ =
      .archivarPorInconstitucionalidadTotal ∧
    evaluarObjecionPresidencial ⟨.inconstitucionalidad, .ratificar, 137, 137, 92, ⟨2025, 1, 1⟩, ⟨2025, 1, 20⟩, true, .inconstitucionalidadParcial, some ⟨2025, 1, 20⟩⟩ =
      .enmendarPorInconstitucionalidadParcial := by
  decide +kernel

theorem const_art425_nueve_niveles_abstractos :
    rangoJerarquiaArt425 .acuerdosResoluciones = 8 ∧
    rangoJerarquiaArt425 .demasActosDecisionesPoderesPublicos = 9 ∧
    prevaleceJerarquiaAbstractaArt425 .constitucion .leyesOrganicas = true ∧
    prevaleceJerarquiaAbstractaArt425 .acuerdosResoluciones .demasActosDecisionesPoderesPublicos = true := by
  decide +kernel

theorem const_art166_estado_excepcion_renovacion_y_notificacion :
    evaluarEstadoExcepcion ⟨48, 60, true, 30, true, true, false, 137, 0⟩ = .conformeConstitucion ∧
    evaluarEstadoExcepcion ⟨24, 60, true, 30, true, false, false, 137, 0⟩ = .caducadoSinNotificacionOJustificacionRenovacion ∧
    evaluarEstadoExcepcion ⟨49, 60, false, 0, true, true, true, 137, 70⟩ = .notificacionExtemporanea ∧
    evaluarEstadoExcepcion ⟨24, 30, false, 0, true, true, true, 137, 70⟩ = .revocadoPorAsamblea := by
  decide +kernel

theorem const_lofl_juicio_politico_fechas_civiles_y_exautoridad :
    evaluarJuicioPolitico ⟨.presidenteOVicepresidente, 137, 46, 92, none, ⟨2025, 5, 1⟩, false⟩ = .faltaDictamenCCE ∧
    evaluarJuicioPolitico ⟨.presidenteOVicepresidente, 137, 46, 92, none, ⟨2025, 5, 1⟩, true⟩ = .censuradoYDestituido ∧
    evaluarJuicioPolitico ⟨.otraAutoridadArt131, 137, 35, 70, some ⟨2024, 5, 1⟩, ⟨2025, 5, 1⟩, false⟩ =
      .censuradoExAutoridadInhabilitacion2Anios ∧
    evaluarJuicioPolitico ⟨.otraAutoridadArt131, 137, 35, 70, some ⟨2024, 5, 1⟩, ⟨2025, 5, 2⟩, false⟩ =
      .extemporaneoMasDeUnAnio := by
  decide +kernel

theorem const_lofl_urgencia_pendiente_y_bisiesto_objecion_total :
    evaluarUrgenciaEconomica 5 10 false = .pendienteEnPlazo30Dias ∧
    evaluarUrgenciaEconomica 10 30 true = .resueltoEnPlazo30Dias ∧
    evaluarUrgenciaEconomica 10 31 false = .decretoLeyPorMinisterioDeLaLey ∧
    -- Aniversario civil bisiesto: 2024-02-29 + 12 meses = 2025-02-28 (CC art. 33)
    evaluarObjecionPresidencial ⟨.total, .ratificar, 137, 137, 92, ⟨2024, 2, 29⟩, ⟨2025, 2, 27⟩, false, .sinInconstitucionalidad, none⟩ =
      .plazoIncumplidoTotalAntesDeUnAnio ∧
    evaluarObjecionPresidencial ⟨.total, .ratificar, 137, 137, 92, ⟨2024, 2, 29⟩, ⟨2025, 2, 28⟩, false, .sinInconstitucionalidad, none⟩ =
      .ratificadoConsensuado := by
  decide +kernel

end LeyesEc.Ejecutable.A5.ConstitucionLofl
