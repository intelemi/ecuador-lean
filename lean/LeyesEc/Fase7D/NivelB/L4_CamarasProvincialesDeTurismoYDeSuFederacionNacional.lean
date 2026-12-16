import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CamarasProvincialesDeTurismoYDeSuFederacionNacional

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos)
de la **Ley de Cámaras Provinciales de Turismo y de su Federación Nacional**
(R.O. 689, 05-05-1995; última reforma 14-05-2008; 30/30 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldaño`: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Arts. 4, 5, 7, 25 y Disposición Transitoria Tercera figuran declarados inconstitucionales sin texto operativo vigente en el corpus consolidado y se clasifican como `.no_operativa`.
  - Arts. 3 y 6 figuran marcados como `inconstitucional` por su remisión al Art. 4; se formalizan sus umbrales estructurales remanentes (`2` años, `20` miembros/establecimientos, `3` sectores, `5 %` de aporte) con compuerta explícita de vigencia constitucional no afectada.
  - Arts. 12, 13, 16, 18, 20, 22, DT1 y DT3-A: período de `2` años de autoridades, `3` primeros meses para Asamblea Ordinaria, `25 %` (`1/4`) para convocar Extraordinaria, `2` miembros para sesión extraordinaria del Consejo Directivo, `5 %` (`500` bps) de contribución de Cámaras a la Federación y `90` días de plazo reglamentario/estatutario.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CamarasProvincialesDeTurismoYDeSuFederacionNacional

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (30/30 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 30
  , fechaVigenciaDesde := 19950505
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
  , "art-22"
  , "art-23"
  , "art-24"
  , "art-25"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-tercera-a"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive OrganoFederacionArt10 where
  | asambleaGeneral
  | consejoDirectivo
  | presidenciaFederacion
  | secretariaEjecutivaNacional
  deriving DecidableEq, Repr, BEq

inductive MiembroConsejoDirectivoArt15 where
  | presidenteFederacion
  | presidenteCamaraCosta
  | presidenteCamaraSierra
  | presidenteCamaraOriente
  | presidenteCamaraGalapagos
  | secretarioEjecutivoNacional
  | otroNoIntegrante
  deriving DecidableEq, Repr, BEq

inductive SolicitanteExtraordinariaArt12 where
  | cuartaParteCamaras (camarasSolicitantes totalCamaras : Nat)
  | consejoDirectivo
  | presidenteFederacion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1 y Art. 2
def esCamaraTurismoValidaArt1
    (domicilioCapitalProvincial personaDerechoPrivado sinFinesLucro : Bool)
    (realizaActividadPoliticaOReligiosa : Bool) : Bool :=
  domicilioCapitalProvincial && personaDerechoPrivado && sinFinesLucro &&
  !realizaActividadPoliticaOReligiosa

def actividadPermitidaCamaraArt2
    (esFomentoTurismoOCapacitacionODefensaGremial : Bool)
    (actividadLucrativaOPolitica : Bool) : Bool :=
  esFomentoTurismoOCapacitacionODefensaGremial && !actividadLucrativaOPolitica

-- Art. 3 y Art. 6 (umbrales estructurales con compuerta de estado constitucional)
def duracionMandatoCamaraAniosArt3 : Anios := ⟨2⟩

def mandatoCamaraEnPeriodoArt3
    (clausulaNoAfectadaInconstitucionalidad : Bool) (aniosEjercidos : Anios) : Bool :=
  clausulaNoAfectadaInconstitucionalidad &&
  decide (aniosEjercidos.valor ≤ duracionMandatoCamaraAniosArt3.valor)

def minPersonasCamaraArt6 : Nat := 20
def minSectoresCapituloArt6 : Nat := 3
def minEstablecimientosCapituloArt6 : Nat := 20
def aporteCapituloBpsArt6 : PuntosBase := ⟨500⟩

def cumpleConstitucionCamaraArt6
    (clausulaNoAfectadaInconstitucionalidad : Bool) (personasActividadTuristica : Nat) : Bool :=
  clausulaNoAfectadaInconstitucionalidad &&
  decide (personasActividadTuristica ≥ minPersonasCamaraArt6)

def cumpleCapituloCantonalArt6
    (clausulaNoAfectadaInconstitucionalidad : Bool)
    (aprobacionAsambleaProvincial : Bool) (nSectores nEstab : Nat) : Bool :=
  clausulaNoAfectadaInconstitucionalidad &&
  aprobacionAsambleaProvincial &&
  decide (nSectores ≥ minSectoresCapituloArt6) &&
  decide (nEstab ≥ minEstablecimientosCapituloArt6)

def aporteCapituloACamaraArt6 (cuotaOrdinariaCapitulo : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase cuotaOrdinariaCapitulo.valor aporteCapituloBpsArt6⟩

-- Art. 8, Art. 9, Art. 10 y Art. 11
def federacionNacionalConstituidaArt8
    (sedeCiudadPresidente secretarioEnQuito personeriaPrivada : Bool) : Bool :=
  sedeCiudadPresidente && secretarioEnQuito && personeriaPrivada

def competenciaFederacionArt9
    (cohesionEcoturismoReformaOLegal : Bool) (finLucrativoPartidista : Bool) : Bool :=
  cohesionEcoturismoReformaOLegal && !finLucrativoPartidista

def esOrganoFederacionArt10 (o : OrganoFederacionArt10) : Bool :=
  match o with
  | .asambleaGeneral | .consejoDirectivo
  | .presidenciaFederacion | .secretariaEjecutivaNacional => true

def integraAsambleaGeneralArt11
    (esPresidenteCamaraProvincial esPresidenteAsociacionNacionalTurismo : Bool) : Bool :=
  esPresidenteCamaraProvincial || esPresidenteAsociacionNacionalTurismo

-- Art. 12: Asamblea ordinaria (3 primeros meses) y extraordinaria (cuarta parte = 25 %)
def mesMaxAsambleaOrdinariaArt12 : Meses := ⟨3⟩
def quorumConvocatoriaExtraBpsArt12 : PuntosBase := ⟨2500⟩

def asambleaOrdinariaEnPlazoArt12 (mesSesion : Meses) : Bool :=
  decide (mesSesion.valor ≥ 1 && mesSesion.valor ≤ mesMaxAsambleaOrdinariaArt12.valor)

def convocatoriaExtraordinariaValidaArt12
    (sol : SolicitanteExtraordinariaArt12) (soloAsuntosConvocatoria : Bool) : Bool :=
  soloAsuntosConvocatoria &&
  match sol with
  | .consejoDirectivo | .presidenteFederacion => true
  | .cuartaParteCamaras solicitantes total =>
      total > 0 && decide (solicitantes * 10000 ≥ total * quorumConvocatoriaExtraBpsArt12.valor)

-- Art. 13, Art. 14, Art. 15 y Art. 16
def periodoAutoridadFederacionAniosArt13 : Anios := ⟨2⟩

def designacionAutoridadAsambleaArt13
    (esDelegadoOCamaraProvincial : Bool) (aniosPeriodo : Anios) : Bool :=
  esDelegadoOCamaraProvincial &&
  decide (aniosPeriodo.valor ≤ periodoAutoridadFederacionAniosArt13.valor)

def quorumConformeEstatutoArt14 (cumpleQuorumYConvocatoriaEstatutaria : Bool) : Bool :=
  cumpleQuorumYConvocatoriaEstatutaria

def integraConsejoDirectivoArt15 (m : MiembroConsejoDirectivoArt15) : Bool :=
  match m with
  | .otroNoIntegrante => false
  | _ => true

def periodoConsejoDirectivoValidoArt16
    (aniosEjercidos : Anios) (suplenteMismaRegion : Bool) : Bool :=
  decide (aniosEjercidos.valor ≤ periodoAutoridadFederacionAniosArt13.valor) && suplenteMismaRegion

-- Art. 17, Art. 18, Art. 19, Art. 20 y Art. 21
def atribucionConsejoDirectivoArt17 (autorizaGastosExtraordinariosOEjecutaAsamblea : Bool) : Bool :=
  autorizaGastosExtraordinariosOEjecutaAsamblea

def minSolicitantesSesionExtraArt18 : Nat := 2

def sesionConsejoDirectivoValidaArt18
    (esOrdinariaMensual : Bool) (convocadaPorPresidente : Bool)
    (miembrosSolicitantes : Nat) : Bool :=
  esOrdinariaMensual || convocadaPorPresidente ||
  decide (miembrosSolicitantes ≥ minSolicitantesSesionExtraArt18)

def atribucionPresidenteFederacionArt19 (ejerceRepresentacionOTernaOFormuloPresupuesto : Bool) : Bool :=
  ejerceRepresentacionOTernaOFormuloPresupuesto

def nombramientoSecretarioEjecutivoArt20
    (enTernaPresidente nombradoPorConsejoDirectivo : Bool) (aniosPeriodo : Anios) : Bool :=
  enTernaPresidente && nombradoPorConsejoDirectivo &&
  decide (aniosPeriodo.valor ≤ periodoAutoridadFederacionAniosArt13.valor)

def atribucionSecretarioEjecutivoArt21 (vozInformativaUnicamente certificaYLlevaArchivos : Bool) : Bool :=
  vozInformativaUnicamente && certificaYLlevaArchivos

-- Art. 22, Art. 23 y Art. 24
def pctAporteFederacionBpsArt22 : PuntosBase := ⟨500⟩

def contribucionCamaraFederacionArt22
    (cuotasSocialesOrdinarias : CentavosUSD) (deficitProrrata : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase cuotasSocialesOrdinarias.valor pctAporteFederacionBpsArt22 + deficitProrrata.valor⟩

def exentoImpuestosActosContratosArt23 (esCamaraOFederacion : Bool) : Bool :=
  esCamaraOFederacion

def gozaFranquiciaPostalBoletinesArt24 (esCamaraOFederacion esBoletin : Bool) : Bool :=
  esCamaraOFederacion && esBoletin

-- Disposiciones Transitorias y Final
def plazoReglamentoDiasDT1 : Dias := ⟨90⟩

def reglamentoEnPlazoDT1 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoDiasDT1.valor)

def constitucionInicialCamaraDT2
    (convocatoriaMinistroTurismo actaFirmadaMinistroYDelegados acuerdoConstitutivo : Bool) : Bool :=
  convocatoriaMinistroTurismo && actaFirmadaMinistroYDelegados && acuerdoConstitutivo

def plazoAdecuacionEstatutoDT3a : Dias := ⟨90⟩

def adecuacionEstatutoEnPlazoDT3a (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoAdecuacionEstatutoDT3a.valor)

def leyVigenteDesdeRO_DFU
    (publicadaEnRO : Bool) (fechaConsulta fechaPublicacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacion fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 30/30
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_derrotable
    , resumen := "Constitución de Cámaras de Turismo provinciales de derecho privado sin fines de lucro, con prohibición de actividad política o religiosa."
    , funcionesAsociadas := ["esCamaraTurismoValidaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Objetivos y atribuciones gremiales, de promoción turística, capacitación y defensa de las Cámaras de Turismo."
    , funcionesAsociadas := ["actividadPermitidaCamaraArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_derrotable
    , resumen := "Organización de Cámaras Provinciales (Asamblea, Directorio, Presidente y Secretario a 2 años); unidad marcada inconstitucional parcialmente en corpus por remisión al Art. 4."
    , funcionesAsociadas := ["mandatoCamaraEnPeriodoArt3", "duracionMandatoCamaraAniosArt3"] }
  , { unidadId := "art-4"
    , categoria := .no_operativa
    , resumen := "Disposición declarada inconstitucional sin texto operativo vigente en el corpus consolidado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .no_operativa
    , resumen := "Disposición declarada inconstitucional sin texto operativo vigente en el corpus consolidado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-6"
    , categoria := .regla_derrotable
    , resumen := "Mínimo de 20 personas para Cámara Provincial, Capítulos Cantonales (≥ 3 sectores, ≥ 20 establecimientos) y aporte del 5 %; unidad marcada inconstitucional parcialmente en corpus por remisión al Art. 4."
    , funcionesAsociadas := ["cumpleConstitucionCamaraArt6", "cumpleCapituloCantonalArt6", "aporteCapituloACamaraArt6"] }
  , { unidadId := "art-7"
    , categoria := .no_operativa
    , resumen := "Disposición declarada inconstitucional sin texto operativo vigente en el corpus consolidado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Creación de la Federación Nacional de Cámaras Provinciales de Turismo con personería jurídica de derecho privado y sede ejecutiva en Quito."
    , funcionesAsociadas := ["federacionNacionalConstituidaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_mixta
    , resumen := "Atribuciones de cohesión gremial, ecoturismo, iniciativa normativa y coordinación estatal de la Federación."
    , funcionesAsociadas := ["competenciaFederacionArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Estructura orgánica de la Federación: Asamblea General, Consejo Directivo, Presidencia y Secretaría Ejecutiva Nacional."
    , funcionesAsociadas := ["esOrganoFederacionArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Integración de la Asamblea General con presidentes de cámaras provinciales y asociaciones nacionales turísticas."
    , funcionesAsociadas := ["integraAsambleaGeneralArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Sesión ordinaria dentro de los 3 primeros meses del año y extraordinaria convocada por al menos la cuarta parte de Cámaras, Consejo Directivo o Presidente."
    , funcionesAsociadas := ["asambleaOrdinariaEnPlazoArt12", "convocatoriaExtraordinariaValidaArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de Asamblea General Ordinaria: nombramiento de Consejo Directivo y Presidente por 2 años, informes y presupuesto."
    , funcionesAsociadas := ["designacionAutoridadAsambleaArt13", "periodoAutoridadFederacionAniosArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_mixta
    , resumen := "Remisión estatutaria para el quórum de asambleas generales y procedimiento de convocatorias."
    , funcionesAsociadas := ["quorumConformeEstatutoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Integración regional del Consejo Directivo de la Federación (Costa, Sierra, Oriente, Galápagos, Presidencia y Secretaría)."
    , funcionesAsociadas := ["integraConsejoDirectivoArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Período de 2 años para miembros del Consejo Directivo y régimen de suplencia regional."
    , funcionesAsociadas := ["periodoConsejoDirectivoValidoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_mixta
    , resumen := "Atribuciones ejecutivas, presupuestarias, de comisiones y gastos extraordinarios del Consejo Directivo."
    , funcionesAsociadas := ["atribucionConsejoDirectivoArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Sesiones ordinarias mensuales del Consejo Directivo y extraordinarias a pedido del Presidente o al menos 2 miembros."
    , funcionesAsociadas := ["sesionConsejoDirectivoValidaArt18", "minSolicitantesSesionExtraArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Atribuciones de representación legal, convocatoria, autorización de pagos, terna de Secretario y presupuesto del Presidente."
    , funcionesAsociadas := ["atribucionPresidenteFederacionArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Nombramiento remunerado del Secretario Ejecutivo Nacional por 2 años de entre la terna presidencial."
    , funcionesAsociadas := ["nombramientoSecretarioEjecutivoArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del Secretario Ejecutivo Nacional con voz informativa únicamente, archivo, actas y coordinación."
    , funcionesAsociadas := ["atribucionSecretarioEjecutivoArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Contribución ordinaria del 5 % de las cuotas sociales de cada Cámara a la Federación y aportes extraordinarios a prorrata."
    , funcionesAsociadas := ["contribucionCamaraFederacionArt22", "pctAporteFederacionBpsArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Exoneración de impuestos fiscales, provinciales, municipales y contribuciones especiales a Cámaras y Federación."
    , funcionesAsociadas := ["exentoImpuestosActosContratosArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Franquicia postal para el reparto de boletines publicados por Cámaras y Federación."
    , funcionesAsociadas := ["gozaFranquiciaPostalBoletinesArt24"] }
  , { unidadId := "art-25"
    , categoria := .no_operativa
    , resumen := "Disposición declarada inconstitucional sin texto operativo vigente en el corpus consolidado."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que el Presidente de la República expida el Reglamento."
    , funcionesAsociadas := ["reglamentoEnPlazoDT1", "plazoReglamentoDiasDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Convocatoria del Ministro de Turismo a Primera Asamblea Constitutiva y declaratoria por Acuerdo Ministerial."
    , funcionesAsociadas := ["constitucionInicialCamaraDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .no_operativa
    , resumen := "Disposición transitoria declarada inconstitucional sin texto operativo vigente en el corpus consolidado."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-tercera-a"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que la Federación Nacional adecue su estatuto a la ley."
    , funcionesAsociadas := ["adecuacionEstatutoEnPlazoDT3a", "plazoAdecuacionEstatutoDT3a"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de normas opuestas y vigencia desde la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO_DFU"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_art1_actividad_politica_o_religiosa_prohibida :
    ∀ (dom priv sfl : Bool),
      esCamaraTurismoValidaArt1 dom priv sfl true = false := by
  intro dom priv sfl
  unfold esCamaraTurismoValidaArt1
  simp

theorem thm_art12_asamblea_ordinaria_primer_trimestre :
    ∀ (m : Meses),
      m.valor > 3 → asambleaOrdinariaEnPlazoArt12 m = false := by
  intro m hm
  unfold asambleaOrdinariaEnPlazoArt12 mesMaxAsambleaOrdinariaArt12
  simp only [decide_eq_false_iff_not, Bool.and_eq_true, decide_eq_true_eq]
  omega

theorem thm_art22_contribucion_no_menor_a_5_pct :
    ∀ (cuotas defic : CentavosUSD),
      (contribucionCamaraFederacionArt22 cuotas defic).valor ≥
      aplicarPuntosBase cuotas.valor ⟨500⟩ := by
  intro cuotas defic
  unfold contribucionCamaraFederacionArt22 pctAporteFederacionBpsArt22
  exact Nat.le_add_right _ _

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 - 3 (frontera 1/2/3 años)
    esCamaraTurismoValidaArt1 true true true false = true ∧
    actividadPermitidaCamaraArt2 true false = true ∧
    mandatoCamaraEnPeriodoArt3 true ⟨1⟩ = true ∧
    mandatoCamaraEnPeriodoArt3 true ⟨2⟩ = true ∧
    mandatoCamaraEnPeriodoArt3 true ⟨3⟩ = false ∧
    -- Art. 6 (fronteras 19/20/21, 2/3/4 sectores, 19/20/21 estab, 500 bps sobre 10000)
    cumpleConstitucionCamaraArt6 true 19 = false ∧
    cumpleConstitucionCamaraArt6 true 20 = true ∧
    cumpleConstitucionCamaraArt6 true 21 = true ∧
    cumpleCapituloCantonalArt6 true true 2 20 = false ∧
    cumpleCapituloCantonalArt6 true true 3 20 = true ∧
    cumpleCapituloCantonalArt6 true true 4 20 = true ∧
    cumpleCapituloCantonalArt6 true true 3 19 = false ∧
    cumpleCapituloCantonalArt6 true true 3 21 = true ∧
    aporteCapituloACamaraArt6 ⟨10000⟩ = ⟨500⟩ ∧
    -- Art. 8 - 11
    federacionNacionalConstituidaArt8 true true true = true ∧
    competenciaFederacionArt9 true false = true ∧
    esOrganoFederacionArt10 .asambleaGeneral = true ∧
    integraAsambleaGeneralArt11 true false = true ∧
    -- Art. 12 (meses 0/1..3/4 y cuarta parte 2499/2500/2501 sobre 10000)
    asambleaOrdinariaEnPlazoArt12 ⟨0⟩ = false ∧
    asambleaOrdinariaEnPlazoArt12 ⟨1⟩ = true ∧
    asambleaOrdinariaEnPlazoArt12 ⟨2⟩ = true ∧
    asambleaOrdinariaEnPlazoArt12 ⟨3⟩ = true ∧
    asambleaOrdinariaEnPlazoArt12 ⟨4⟩ = false ∧
    convocatoriaExtraordinariaValidaArt12 (.cuartaParteCamaras 2499 10000) true = false ∧
    convocatoriaExtraordinariaValidaArt12 (.cuartaParteCamaras 2500 10000) true = true ∧
    convocatoriaExtraordinariaValidaArt12 (.cuartaParteCamaras 2501 10000) true = true ∧
    -- Art. 13 - 17 (frontera 1/2/3 años)
    designacionAutoridadAsambleaArt13 true ⟨1⟩ = true ∧
    designacionAutoridadAsambleaArt13 true ⟨2⟩ = true ∧
    designacionAutoridadAsambleaArt13 true ⟨3⟩ = false ∧
    quorumConformeEstatutoArt14 true = true ∧
    integraConsejoDirectivoArt15 .presidenteCamaraGalapagos = true ∧
    integraConsejoDirectivoArt15 .otroNoIntegrante = false ∧
    periodoConsejoDirectivoValidoArt16 ⟨2⟩ true = true ∧
    periodoConsejoDirectivoValidoArt16 ⟨3⟩ true = false ∧
    atribucionConsejoDirectivoArt17 true = true ∧
    -- Art. 18 - 24 (frontera 1/2/3 miembros; 2 años secretario; 500 bps sobre 10000)
    sesionConsejoDirectivoValidaArt18 false false 1 = false ∧
    sesionConsejoDirectivoValidaArt18 false false 2 = true ∧
    sesionConsejoDirectivoValidaArt18 false false 3 = true ∧
    atribucionPresidenteFederacionArt19 true = true ∧
    nombramientoSecretarioEjecutivoArt20 true true ⟨2⟩ = true ∧
    nombramientoSecretarioEjecutivoArt20 true true ⟨3⟩ = false ∧
    atribucionSecretarioEjecutivoArt21 true true = true ∧
    contribucionCamaraFederacionArt22 ⟨10000⟩ ⟨100⟩ = ⟨600⟩ ∧
    exentoImpuestosActosContratosArt23 true = true ∧
    gozaFranquiciaPostalBoletinesArt24 true true = true ∧
    -- DT1 (89/90/91), DT2, DT3-A (89/90/91), DFU
    reglamentoEnPlazoDT1 ⟨89⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨90⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨91⟩ = false ∧
    constitucionInicialCamaraDT2 true true true = true ∧
    adecuacionEstatutoEnPlazoDT3a ⟨89⟩ = true ∧
    adecuacionEstatutoEnPlazoDT3a ⟨90⟩ = true ∧
    adecuacionEstatutoEnPlazoDT3a ⟨91⟩ = false ∧
    leyVigenteDesdeRO_DFU true ⟨1995, 5, 5⟩ ⟨1995, 5, 5⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CamarasProvincialesDeTurismoYDeSuFederacionNacional
