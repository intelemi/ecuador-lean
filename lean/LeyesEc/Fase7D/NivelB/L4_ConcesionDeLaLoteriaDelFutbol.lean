import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ConcesionDeLaLoteriaDelFutbol

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley para la Concesión de la Lotería del Fútbol**
(R.O. 99, 02-07-1997; 26/26 unidades).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 9: sesiones ordinarias en la segunda quincena (días `16..31`) de enero (`1`), abril (`4`), julio (`7`) y octubre (`10`); extraordinarias convocadas por Presidente o al menos `2` integrantes.
  - Art. 12: comisión mensual mínima al Consejo `≥ 15 %` (`1500` bps) de ingresos brutos y reparto mínimo de premios `≥ 35 %` (`3500` bps) de ingresos brutos.
  - Art. 13: depósito de valores dentro de las `72` horas siguientes al concurso.
  - Art. 14–15: distribución sin deducción `50 %` (`5000` bps) al Consejo Nacional de Deportes y `50 %` (`5000` bps) a la FEF en plazo máximo de `8` días desde el depósito.
  - Art. 16: distribución del Consejo Nacional de Deportes (`20 %`, `55 %`, `15 %`, `10 %` = `100 %`).
  - Art. 17 y DT5/DT6: distribución de la FEF (`53 %`, `14 %`, `10 %`, `15 %`, `2 %`, `3 %`, `2 %`, `0.5 %`, `0.5 %` = `100 %`), con acumulación de `14 %` a Serie A si se suprime Serie B (DT5) y de `2 %` a divisiones menores mientras no se constituya AFE (DT6).
  - DT1–DT4: plazos transitorios de `30` días (reglamento), `90` días (convocatoria), `60` días (liquidación ENPRODE), compensación `2 × remuneración × años` con tope `400` SMV para personal con `> 2` años ininterrumpidos.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ConcesionDeLaLoteriaDelFutbol

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (26/26 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-para-la-concesion-de-la-loteria-del-futbol"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 26
  , fechaVigenciaDesde := 19970702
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

inductive MiembroConsejoLoteriaArt5 where
  | ministroEducacionPresidente
  | representanteFinanzas
  | secretarioConsejoDeportes
  | presidenteFEF
  | secretarioExterno
  deriving DecidableEq, Repr, BEq

inductive BeneficiarioCNDArt16 where
  | actividadesPropiasCND
  | federacionesNacionalesDeporte
  | deporteEstudiantil
  | deporteBarrial
  deriving DecidableEq, Repr, BEq

inductive BeneficiarioFEFArt17 where
  | clubesSerieA
  | clubesSerieB
  | clubesSegundaCategoria
  | divisionesMenoresYSelecciones
  | controlAntidoping
  | futbolAficionado
  | asociacionFutbolistasAFE
  | asociacionEntrenadores
  | asociacionArbitros
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt10SolvenciaYCapacidad : FormalisationBoundary :=
  { unidadId := "art-10"
  , conceptoIndeterminado := "Debida solvencia económica, experiencia y capacidad tecnológica de punta"
  , motivoAbstencion :=
      "La verificación técnica y financiera de solvencia y capacidad tecnológica corresponde a la evaluación del concurso público regulado por reglamento."
  , autoridadInterprete := "Consejo de la Lotería del Fútbol en bases del concurso"
  }

-- ============================================================================
-- 4. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1..8
def esJuegoLoteriaFutbolArt1 (pronosticoEventosFutbol premioEconomico : Bool) : Bool :=
  pronosticoEventosFutbol && premioEconomico

def cumpleFinalidadDeportivaArt2 (generaRecursos fomentaDeporte : Bool) : Bool :=
  generaRecursos && fomentaDeporte

def concesionExclusivaEstadoArt3 (empresaPrivada previaConcesionConcurso : Bool) : Bool :=
  empresaPrivada && previaConcesionConcurso

def controlFiscalizacionConsejoArt4 (ejercidoPorConsejoLoteria : Bool) : Bool :=
  ejercidoPorConsejoLoteria

def tieneVotoConsejoArt5 (m : MiembroConsejoLoteriaArt5) : Bool :=
  match m with
  | .secretarioExterno => false
  | _ => true

def representacionLegalPresidenteArt6 (esMinistroEducacion : Bool) : Bool :=
  esMinistroEducacion

def facultadRegulacionTransparenciaArt7 (garantizaTransparenciaPremios : Bool) : Bool :=
  garantizaTransparenciaPremios

def sinAsignacionPresupuestoGeneralArt8 (recibeAsignacionPGE : Bool) : Bool :=
  !recibeAsignacionPGE

-- Art. 9..13
def diaInicioSegundaQuincenaArt9 : Nat := 16
def minimoIntegrantesPedidoExtraArt9 : Nat := 2

def sesionOrdinariaEnFechaArt9 (mes dia : Nat) : Bool :=
  let mesValido := mes == 1 || mes == 4 || mes == 7 || mes == 10
  mesValido && decide (dia ≥ diaInicioSegundaQuincenaArt9)

def sesionExtraordinariaValidaArt9 (convocaPresidente : Bool) (integrantesSolicitantes : Nat) : Bool :=
  convocaPresidente || decide (integrantesSolicitantes ≥ minimoIntegrantesPedidoExtraArt9)

def participanteConcursoValidoArt10 (esPersonaJuridica acreditaSolvenciaTecnologia : Bool) : Bool :=
  esPersonaJuridica && acreditaSolvenciaTecnologia

def excluidoLeyContratacionPublicaArt11 (aplicaReglamentoEspecialConcurso : Bool) : Bool :=
  aplicaReglamentoEspecialConcurso

def comisionMinimaConsejoBpsArt12 : PuntosBase := ⟨1500⟩
def repartoMinimoPremiosBpsArt12 : PuntosBase := ⟨3500⟩

def contratoConcesionCumplePisosArt12
    (ingresosBrutos comisionPactada premiosDestinados : Nat) (garantiasYAuditoria : Bool) : Bool :=
  let pisoComision := aplicarPuntosBase ingresosBrutos comisionMinimaConsejoBpsArt12
  let pisoPremios := aplicarPuntosBase ingresosBrutos repartoMinimoPremiosBpsArt12
  decide (comisionPactada ≥ pisoComision) &&
  decide (premiosDestinados ≥ pisoPremios) &&
  garantiasYAuditoria

def plazoDepositoHorasArt13 : Horas := ⟨72⟩

def depositoEnPlazoArt13 (horasDesdeConcurso : Horas) : Bool :=
  decide (horasDesdeConcurso.valor ≤ plazoDepositoHorasArt13.valor)

-- Art. 14..19
def porcentajeCNDBpsArt14 : PuntosBase := ⟨5000⟩
def porcentajeFEFBpsArt14 : PuntosBase := ⟨5000⟩

def asignarComisionCNDYFEFArt14 (comisionTotal : Nat) : Nat × Nat :=
  (aplicarPuntosBase comisionTotal porcentajeCNDBpsArt14,
   aplicarPuntosBase comisionTotal porcentajeFEFBpsArt14)

def plazoEntregaConsejoDiasArt15 : Dias := ⟨8⟩

def entregaOportunaACNDYFEFArt15 (diasDesdeDeposito : Dias) : Bool :=
  decide (diasDesdeDeposito.valor ≤ plazoEntregaConsejoDiasArt15.valor)

def porcentajeCNDArt16 (b : BeneficiarioCNDArt16) : PuntosBase :=
  match b with
  | .actividadesPropiasCND => ⟨2000⟩
  | .federacionesNacionalesDeporte => ⟨5500⟩
  | .deporteEstudiantil => ⟨1500⟩
  | .deporteBarrial => ⟨1000⟩

def montoDistribucionCNDArt16 (montoCND : Nat) (b : BeneficiarioCNDArt16) : Nat :=
  aplicarPuntosBase montoCND (porcentajeCNDArt16 b)

def porcentajeFEFBaseArt17 (b : BeneficiarioFEFArt17) : PuntosBase :=
  match b with
  | .clubesSerieA => ⟨5300⟩
  | .clubesSerieB => ⟨1400⟩
  | .clubesSegundaCategoria => ⟨1000⟩
  | .divisionesMenoresYSelecciones => ⟨1500⟩
  | .controlAntidoping => ⟨200⟩
  | .futbolAficionado => ⟨300⟩
  | .asociacionFutbolistasAFE => ⟨200⟩
  | .asociacionEntrenadores => ⟨50⟩
  | .asociacionArbitros => ⟨50⟩

def montoDistribucionFEFArt17 (montoFEF : Nat) (b : BeneficiarioFEFArt17) : Nat :=
  aplicarPuntosBase montoFEF (porcentajeFEFBaseArt17 b)

def recursosCNDAdicionalesArt18 (noCompensaOtrosFondos : Bool) : Bool :=
  noCompensaOtrosFondos

def derogatoriaNormasAnterioresArt19 (normaDerogada : Bool) : Bool :=
  normaDerogada

-- Disposiciones Transitorias y Final
def plazoReglamentoDiasDT1 : Dias := ⟨30⟩
def plazoConvocatoriaDiasDT2 : Dias := ⟨90⟩
def plazoLiquidacionEnprodeDiasDT3 : Dias := ⟨60⟩

def reglamentoConcursoEnPlazoDT1 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoReglamentoDiasDT1.valor)

def convocatoriaEnPlazoDT2 (diasDesdeAprobacionReglamento : Dias) : Bool :=
  decide (diasDesdeAprobacionReglamento.valor ≤ plazoConvocatoriaDiasDT2.valor)

def liquidacionEnprodeEnPlazoDT3 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoLiquidacionEnprodeDiasDT3.valor)

def factorMultiplicadorAniosDT4 : Nat := 2
def topeCompensacionSMVDT4 : Nat := 400
def minimoAniosIninterrumpidosDT4 : Anios := ⟨2⟩

def liquidacionPersonalEnprodeDT4
    (remuneracionMensual smvGeneral aniosSectorPublico : Nat)
    (aniosEnprode : Anios) (incorporadoMinisterio libreRemocion : Bool) : Nat :=
  if incorporadoMinisterio || libreRemocion ||
     decide (aniosEnprode.valor ≤ minimoAniosIninterrumpidosDT4.valor) then
    0
  else
    let calculado := remuneracionMensual * factorMultiplicadorAniosDT4 * aniosSectorPublico
    let tope := topeCompensacionSMVDT4 * smvGeneral
    if calculado ≤ tope then calculado else tope

def porcentajeFEFConSupresionSerieBDT5
    (serieBSuprimida : Bool) (b : BeneficiarioFEFArt17) : PuntosBase :=
  if !serieBSuprimida then porcentajeFEFBaseArt17 b
  else
    match b with
    | .clubesSerieA =>
        ⟨(porcentajeFEFBaseArt17 .clubesSerieA).valor + (porcentajeFEFBaseArt17 .clubesSerieB).valor⟩
    | .clubesSerieB => ⟨0⟩
    | _ => porcentajeFEFBaseArt17 b

def porcentajeFEFConAFEConstituidaDT6
    (afeConstituida : Bool) (b : BeneficiarioFEFArt17) : PuntosBase :=
  if afeConstituida then porcentajeFEFBaseArt17 b
  else
    match b with
    | .divisionesMenoresYSelecciones =>
        ⟨(porcentajeFEFBaseArt17 .divisionesMenoresYSelecciones).valor +
         (porcentajeFEFBaseArt17 .asociacionFutbolistasAFE).valor⟩
    | .asociacionFutbolistasAFE => ⟨0⟩
    | _ => porcentajeFEFBaseArt17 b

def vigenciaDesdeRODFU (publicadaRO : Bool) : Bool :=
  publicadaRO

-- ============================================================================
-- 5. Clasificación exhaustiva 26/26
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Definición de la Lotería del Fútbol como juego de azar y pronósticos deportivos con premio económico."
    , funcionesAsociadas := ["esJuegoLoteriaFutbolArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Finalidades económicas y de fomento deportivo."
    , funcionesAsociadas := ["cumpleFinalidadDeportivaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Reserva estatal de explotación y ejecución por empresa privada mediante concesión por concurso público."
    , funcionesAsociadas := ["concesionExclusivaEstadoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Competencia del Consejo de la Lotería del Fútbol sobre concesión, control y fiscalización."
    , funcionesAsociadas := ["controlFiscalizacionConsejoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Integración de 4 miembros con voto (Presidente con voto dirimente) y Secretario externo sin voto."
    , funcionesAsociadas := ["tieneVotoConsejoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Representación legal, judicial y extrajudicial por el Ministro de Educación como Presidente."
    , funcionesAsociadas := ["representacionLegalPresidenteArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Facultad residual del Consejo para garantizar transparencia de pronósticos y premios."
    , funcionesAsociadas := ["facultadRegulacionTransparenciaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Prohibición de asignaciones del Presupuesto General del Estado al Consejo."
    , funcionesAsociadas := ["sinAsignacionPresupuestoGeneralArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Sesiones ordinarias en segunda quincena de enero, abril, julio y octubre; extraordinarias por Presidente o ≥2 miembros."
    , funcionesAsociadas := ["sesionOrdinariaEnFechaArt9", "sesionExtraordinariaValidaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_mixta
    , resumen := "Participación exclusiva en concurso público de personas jurídicas con solvencia y capacidad tecnológica."
    , funcionesAsociadas := ["participanteConcursoValidoArt10", "fronteraArt10SolvenciaYCapacidad"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Sujeción del concurso a reglamento aprobado por el Presidente y exclusión de Ley de Contratación Pública."
    , funcionesAsociadas := ["excluidoLeyContratacionPublicaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Contenido mínimo de concesión: comisión ≥15% de ingresos brutos, reparto de premios ≥35%, garantías y auditoría."
    , funcionesAsociadas := ["contratoConcesionCumplePisosArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Depósito obligatorio de valores en 72 horas desde cada concurso en cuenta auxiliar."
    , funcionesAsociadas := ["depositoEnPlazoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Reparto íntegro 50% al Consejo Nacional de Deportes y 50% a la Federación Ecuatoriana de Fútbol."
    , funcionesAsociadas := ["asignarComisionCNDYFEFArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 8 días desde el depósito para entregar valores al CND y a la FEF."
    , funcionesAsociadas := ["entregaOportunaACNDYFEFArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Distribución interna del CND: 20% propio, 55% federaciones, 15% estudiantil y 10% barrial."
    , funcionesAsociadas := ["montoDistribucionCNDArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Distribución interna de la FEF: 53% Serie A, 14% Serie B, 10% Segunda, 15% menores, 2% antidoping, 3% aficionado, 2% AFE, 0.5% entrenadores, 0.5% árbitros."
    , funcionesAsociadas := ["montoDistribucionFEFArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Carácter adicional e independiente de los recursos asignados al CND."
    , funcionesAsociadas := ["recursosCNDAdicionalesArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Derogatoria expresa del Decreto Supremo 2138 y Ley 84."
    , funcionesAsociadas := ["derogatoriaNormasAnterioresArt19"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días para elaborar Reglamento de Selección y someterlo al Presidente."
    , funcionesAsociadas := ["reglamentoConcursoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días tras aprobación reglamentaria para convocar el concurso público."
    , funcionesAsociadas := ["convocatoriaEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para liquidación de ENPRODE y traspaso de activos/pasivos."
    , funcionesAsociadas := ["liquidacionEnprodeEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_derrotable
    , resumen := "Liquidación de personal ENPRODE con >2 años ininterrumpidos: 2 remuneraciones por año con tope de 400 SMV."
    , funcionesAsociadas := ["liquidacionPersonalEnprodeDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_derrotable
    , resumen := "Traslado del 14% de Serie B a clubes de Serie A en caso de supresión de Serie B."
    , funcionesAsociadas := ["porcentajeFEFConSupresionSerieBDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_derrotable
    , resumen := "Acumulación temporal del 2% de AFE al 15% de divisiones menores hasta aprobación estatutaria de AFE."
    , funcionesAsociadas := ["porcentajeFEFConAFEConstituidaDT6"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde la publicación en el Registro Oficial."
    , funcionesAsociadas := ["vigenciaDesdeRODFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_suma_porcentajes_cnd_exacta_10000_art16 :
    (porcentajeCNDArt16 .actividadesPropiasCND).valor +
    (porcentajeCNDArt16 .federacionesNacionalesDeporte).valor +
    (porcentajeCNDArt16 .deporteEstudiantil).valor +
    (porcentajeCNDArt16 .deporteBarrial).valor = 10000 := by
  rfl

theorem thm_suma_porcentajes_fef_exacta_10000_art17 :
    (porcentajeFEFBaseArt17 .clubesSerieA).valor +
    (porcentajeFEFBaseArt17 .clubesSerieB).valor +
    (porcentajeFEFBaseArt17 .clubesSegundaCategoria).valor +
    (porcentajeFEFBaseArt17 .divisionesMenoresYSelecciones).valor +
    (porcentajeFEFBaseArt17 .controlAntidoping).valor +
    (porcentajeFEFBaseArt17 .futbolAficionado).valor +
    (porcentajeFEFBaseArt17 .asociacionFutbolistasAFE).valor +
    (porcentajeFEFBaseArt17 .asociacionEntrenadores).valor +
    (porcentajeFEFBaseArt17 .asociacionArbitros).valor = 10000 := by
  rfl

theorem thm_liquidacion_enprode_acotada_400_smv_dt4 :
    ∀ (rem smv aniosPub : Nat) (aniosEnp : Anios) (inc lib : Bool),
      liquidacionPersonalEnprodeDT4 rem smv aniosPub aniosEnp inc lib ≤ 400 * smv := by
  intro rem smv aniosPub aniosEnp inc lib
  unfold liquidacionPersonalEnprodeDT4 topeCompensacionSMVDT4
  split
  · exact Nat.zero_le _
  · dsimp only
    split
    · rename_i hle
      exact hle
    · exact Nat.le_refl _

theorem thm_secretario_sin_voto_art5 :
    tieneVotoConsejoArt5 .secretarioExterno = false := by
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    esJuegoLoteriaFutbolArt1 true true = true ∧
    cumpleFinalidadDeportivaArt2 true true = true ∧
    concesionExclusivaEstadoArt3 true true = true ∧
    controlFiscalizacionConsejoArt4 true = true ∧
    tieneVotoConsejoArt5 .ministroEducacionPresidente = true ∧
    tieneVotoConsejoArt5 .secretarioExterno = false ∧
    representacionLegalPresidenteArt6 true = true ∧
    facultadRegulacionTransparenciaArt7 true = true ∧
    sinAsignacionPresupuestoGeneralArt8 false = true ∧
    -- Art. 9 fronteras: mes 1/4/7/10 (probar 0/1/2, 3/4/5, 6/7/8, 9/10/11), día 15/16/17, integrantes 1/2/3
    sesionOrdinariaEnFechaArt9 0 16 = false ∧
    sesionOrdinariaEnFechaArt9 1 16 = true ∧
    sesionOrdinariaEnFechaArt9 2 16 = false ∧
    sesionOrdinariaEnFechaArt9 3 16 = false ∧
    sesionOrdinariaEnFechaArt9 4 16 = true ∧
    sesionOrdinariaEnFechaArt9 5 16 = false ∧
    sesionOrdinariaEnFechaArt9 6 16 = false ∧
    sesionOrdinariaEnFechaArt9 7 16 = true ∧
    sesionOrdinariaEnFechaArt9 8 16 = false ∧
    sesionOrdinariaEnFechaArt9 9 16 = false ∧
    sesionOrdinariaEnFechaArt9 10 16 = true ∧
    sesionOrdinariaEnFechaArt9 11 16 = false ∧
    sesionOrdinariaEnFechaArt9 1 15 = false ∧
    sesionOrdinariaEnFechaArt9 1 17 = true ∧
    sesionExtraordinariaValidaArt9 false 1 = false ∧
    sesionExtraordinariaValidaArt9 false 2 = true ∧
    sesionExtraordinariaValidaArt9 false 3 = true ∧
    -- Art. 10, 11, 12 (1499/1500/1501 y 3499/3500/3501), 13 (71/72/73)
    participanteConcursoValidoArt10 true true = true ∧
    excluidoLeyContratacionPublicaArt11 true = true ∧
    contratoConcesionCumplePisosArt12 10000 1499 3500 true = false ∧
    contratoConcesionCumplePisosArt12 10000 1500 3500 true = true ∧
    contratoConcesionCumplePisosArt12 10000 1500 3499 true = false ∧
    contratoConcesionCumplePisosArt12 10000 1501 3501 true = true ∧
    depositoEnPlazoArt13 ⟨71⟩ = true ∧
    depositoEnPlazoArt13 ⟨72⟩ = true ∧
    depositoEnPlazoArt13 ⟨73⟩ = false ∧
    -- Art. 14 (5000/5000), 15 (7/8/9 días), 16, 17 (todos los porcentajes exactos sobre 10000)
    asignarComisionCNDYFEFArt14 10000 = (5000, 5000) ∧
    entregaOportunaACNDYFEFArt15 ⟨7⟩ = true ∧
    entregaOportunaACNDYFEFArt15 ⟨8⟩ = true ∧
    entregaOportunaACNDYFEFArt15 ⟨9⟩ = false ∧
    montoDistribucionCNDArt16 10000 .actividadesPropiasCND = 2000 ∧
    montoDistribucionCNDArt16 10000 .federacionesNacionalesDeporte = 5500 ∧
    montoDistribucionCNDArt16 10000 .deporteEstudiantil = 1500 ∧
    montoDistribucionCNDArt16 10000 .deporteBarrial = 1000 ∧
    montoDistribucionFEFArt17 10000 .clubesSerieA = 5300 ∧
    montoDistribucionFEFArt17 10000 .clubesSerieB = 1400 ∧
    montoDistribucionFEFArt17 10000 .clubesSegundaCategoria = 1000 ∧
    montoDistribucionFEFArt17 10000 .divisionesMenoresYSelecciones = 1500 ∧
    montoDistribucionFEFArt17 10000 .controlAntidoping = 200 ∧
    montoDistribucionFEFArt17 10000 .futbolAficionado = 300 ∧
    montoDistribucionFEFArt17 10000 .asociacionFutbolistasAFE = 200 ∧
    montoDistribucionFEFArt17 10000 .asociacionEntrenadores = 50 ∧
    montoDistribucionFEFArt17 10000 .asociacionArbitros = 50 ∧
    recursosCNDAdicionalesArt18 true = true ∧
    derogatoriaNormasAnterioresArt19 true = true := by
  decide

example :
    -- Disposiciones: DT1 (29/30/31), DT2 (89/90/91), DT3 (59/60/61), DT4 (años 1/2/3, factor 2, tope 400), DT5, DT6, DFU
    reglamentoConcursoEnPlazoDT1 ⟨29⟩ = true ∧
    reglamentoConcursoEnPlazoDT1 ⟨30⟩ = true ∧
    reglamentoConcursoEnPlazoDT1 ⟨31⟩ = false ∧
    convocatoriaEnPlazoDT2 ⟨89⟩ = true ∧
    convocatoriaEnPlazoDT2 ⟨90⟩ = true ∧
    convocatoriaEnPlazoDT2 ⟨91⟩ = false ∧
    liquidacionEnprodeEnPlazoDT3 ⟨59⟩ = true ∧
    liquidacionEnprodeEnPlazoDT3 ⟨60⟩ = true ∧
    liquidacionEnprodeEnPlazoDT3 ⟨61⟩ = false ∧
    liquidacionPersonalEnprodeDT4 10 1 5 ⟨2⟩ false false = 0 ∧
    liquidacionPersonalEnprodeDT4 10 1 5 ⟨3⟩ false false = 100 ∧
    liquidacionPersonalEnprodeDT4 100 1 5 ⟨3⟩ false false = 400 ∧
    porcentajeFEFConSupresionSerieBDT5 true .clubesSerieA = ⟨6700⟩ ∧
    porcentajeFEFConAFEConstituidaDT6 false .divisionesMenoresYSelecciones = ⟨1700⟩ ∧
    vigenciaDesdeRODFU true = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ConcesionDeLaLoteriaDelFutbol
