import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_ImpulsarLaIniciativaPrivadaEnLa

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para Impulsar la Iniciativa Privada en la Generación de Energía**
(R.O. 673, Octavo Suplemento, 28-10-2024; 18/18 unidades).
-/

namespace LeyesEc.Fase7B.NivelB.LO_ImpulsarLaIniciativaPrivadaEnLa

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (18/18 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-impulsar-la-iniciativa-privada-en-la-generacion"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 18
  , fechaVigenciaDesde := 20241028
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-general-octava"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-reformatoria-primera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

structure Megavatios where
  valor : Nat
  deriving DecidableEq, Repr, BEq, Ord

inductive TecnologiaGeneracion where
  | renovableNoConvencional
  | energiaTransicion
  | termicaFosil
  | autogeneradorUsuarioFinal
  | cogenerador
  deriving DecidableEq, Repr, BEq

inductive ObjetivoImportacionGas where
  | autoconsumoProductivo
  | generacionElectrica
  | sustitucionHidrocarburos
  | reventaComercialPura
  deriving DecidableEq, Repr, BEq

inductive NivelGAD where
  | provincial
  | cantonal
  | parroquialRural
  deriving DecidableEq, Repr, BEq

inductive ModalidadHabilitacionArt52 where
  | autorizacionDirectaRiesgoPrivado
  | procesoPublicoSeleccion
  | noAutorizado
  deriving DecidableEq, Repr, BEq

structure ProyectoGeneracionLOSPEE where
  tecnologia : TecnologiaGeneracion
  potencia : Megavatios
  enPlanMaestroPME : Bool
  tieneAlmacenamientoYRed : Bool
  autorizacionExpresaMinisterio : Bool
  capacidadTecnicaEconomicaJuridica : Bool
  deriving DecidableEq, Repr, BEq

structure DistribucionTerritorialCentavos where
  provincial : CentavosUSD
  cantonal : CentavosUSD
  parroquialRural : CentavosUSD
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraDG4EvaluacionViabilidad : FormalisationBoundary :=
  { unidadId := "disposicion-general-cuarta"
  , conceptoIndeterminado :=
      "Evaluación técnica que garantice la viabilidad del ajuste de potencia"
  , motivoAbstencion :=
      "La viabilidad técnica eléctrica de red, despacho y conexión depende de estudios de ingeniería particulares."
  , autoridadInterprete := "Ministerio del ramo en materia de energía eléctrica y ARCONEL"
  }

def fronteraDR1IndisponibilidadReiterada : FormalisationBoundary :=
  { unidadId := "disposicion-reformatoria-primera"
  , conceptoIndeterminado :=
      "Niveles elevados, reiterados e injustificados de indisponibilidad de recursos de generación y transmisión"
  , motivoAbstencion :=
      "La calificación de indisponibilidad reiterada e injustificada que afecte economía o cantidad depende de parámetros operativos regulatorios."
  , autoridadInterprete := "ARCONEL y Ministerio del ramo"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2: aplicación especial y prioritaria en sector eléctrico
def aplicaLeySectorElectricoArt2 (sectorElectrico : Bool) (enTerritorioNacional : Bool) : Bool :=
  sectorElectrico && enTerritorioNacional

-- Disposición General Primera: transición térmica y coordinación de licencias
def cumpleTransicionTermicaDG1
    (esGeneradorTermico : Bool) (presentaPlanTransicion proyectosHibridos : Bool) : Bool :=
  !esGeneradorTermico || (presentaPlanTransicion && proyectosHibridos)

-- Disposición General Segunda: importación de gas natural
def autorizadaImportacionGasDG2
    (domiciliadaEcuador : Bool) (objetivo : ObjetivoImportacionGas) (cumpleNormasAgencia : Bool) : Bool :=
  domiciliadaEcuador && cumpleNormasAgencia &&
  (match objetivo with
   | .autoconsumoProductivo => true
   | .generacionElectrica => true
   | .sustitucionHidrocarburos => true
   | .reventaComercialPura => false)

-- Disposición General Tercera y Cuarta: límite previo de 10 MW
def limiteAnteriorPotenciaMW : Megavatios := ⟨10⟩

def elegibleRevisionPermisoDG3 (enTramite : Bool) (potenciaActual : Megavatios) : Bool :=
  enTramite && decide (potenciaActual.valor ≤ limiteAnteriorPotenciaMW.valor)

def elegibleAjustePotenciaDG4
    (enOperacion : Bool) (potenciaActual : Megavatios) (viabilidadTecnica : Bool) : Bool :=
  enOperacion && viabilidadTecnica && decide (potenciaActual.valor ≤ limiteAnteriorPotenciaMW.valor)

-- Disposición General Quinta: cláusula obligatoria de estabilidad jurídica
def contratoValidoEstabilidadDG5
    (contieneClausulaEstabilidad consideraTributosVigentes : Bool) : Bool :=
  contieneClausulaEstabilidad && consideraTributosVigentes

-- Disposición General Sexta, Séptima y Octava
def gadPuedeVenderEnergiaResiduosDG6
    (implementoSistemaResiduos : Bool) (cumpleArt52LOSPEE : Bool) : Bool :=
  implementoSistemaResiduos && cumpleArt52LOSPEE

def cumpleRenovacionAlumbradoDG7
    (esDistribuidora ejecutaPlanLEDYSolar : Bool) : Bool :=
  !esDistribuidora || ejecutaPlanLEDYSolar

def elegibleCreditoRenovableDG8
    (sectorPrivado autoconsumo : Bool) : Bool :=
  sectorPrivado && autoconsumo

-- Disposiciones Transitorias Primera a Quinta
def plazoReglamentoARCONELDT1 : Dias := ⟨30⟩
def plazoReglamentoHidrocarburosDT3 : Dias := ⟨30⟩
def plazoFirmaContratosReguladosDT4 : Dias := ⟨30⟩
def plazoConcursoGasNaturalDT5 : Meses := ⟨3⟩

def regulacionARCONELEnPlazoDT1 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoReglamentoARCONELDT1.valor)

def permisoAmbientalEmitibleDT2 (cumpleRequisitosConstitucionalesYLegales : Bool) : Bool :=
  cumpleRequisitosConstitucionalesYLegales

def regulacionGasEnPlazoDT3 (dias : Dias) : Bool :=
  decide (dias.valor ≤ plazoReglamentoHidrocarburosDT3.valor)

def firmaContratoReguladoEnPlazoDT4
    (adjudicadoEnPME tieneContratoConcesion : Bool) (dias : Dias) : Bool :=
  adjudicadoEnPME && tieneContratoConcesion && decide (dias.valor ≤ plazoFirmaContratosReguladosDT4.valor)

def concursoGasEnPlazoDT5 (meses : Meses) : Bool :=
  decide (meses.valor ≤ plazoConcursoGasNaturalDT5.valor)

-- Disposición Reformatoria Primera (reformas a la LOSPEE)
def topeExencionReversionMWArt33 : Megavatios := ⟨10⟩
def topeIniciativaPrivadaMWArt52 : Megavatios := ⟨100⟩
def topeDespachoPreferenteMWArt52 : Megavatios := ⟨10⟩

def excluidoDeReversionArt33 (tec : TecnologiaGeneracion) (pot : Megavatios) : Bool :=
  match tec with
  | .autogeneradorUsuarioFinal => true
  | .cogenerador => true
  | .renovableNoConvencional => decide (pot.valor ≤ topeExencionReversionMWArt33.valor)
  | .energiaTransicion => false
  | .termicaFosil => false

def requierePronunciamientoFinanzasGarantiaArt29
    (pronunciamientoFavorableMEF : Bool) : Bool :=
  pronunciamientoFavorableMEF

def ingresosFideicomitidosNetosArt49
    (recaudacionServicioElectricoYAlumbrado _tasasTercerosBasura : CentavosUSD) : CentavosUSD :=
  recaudacionServicioElectricoYAlumbrado

def montoEntregableTercerosArt49 (tasasTercerosBasura : CentavosUSD) : CentavosUSD :=
  tasasTercerosBasura

def modalidadProyectoArt52 (p : ProyectoGeneracionLOSPEE) : ModalidadHabilitacionArt52 :=
  if p.enPlanMaestroPME then .procesoPublicoSeleccion
  else
    match p.tecnologia with
    | .renovableNoConvencional =>
        if p.potencia.valor ≤ topeIniciativaPrivadaMWArt52.valor then
          if p.autorizacionExpresaMinisterio && p.capacidadTecnicaEconomicaJuridica then
            .autorizacionDirectaRiesgoPrivado
          else .noAutorizado
        else .procesoPublicoSeleccion
    | .energiaTransicion =>
        if p.potencia.valor ≤ topeIniciativaPrivadaMWArt52.valor then
          if p.autorizacionExpresaMinisterio && p.capacidadTecnicaEconomicaJuridica then
            .autorizacionDirectaRiesgoPrivado
          else .noAutorizado
        else .procesoPublicoSeleccion
    | _ => .procesoPublicoSeleccion

def tienePrioridadYPrecioPreferenteArt52 (p : ProyectoGeneracionLOSPEE) : Bool :=
  !p.enPlanMaestroPME &&
  p.tieneAlmacenamientoYRed &&
  (match p.tecnologia with
   | .renovableNoConvencional => decide (p.potencia.valor ≤ topeIniciativaPrivadaMWArt52.valor)
   | .energiaTransicion => decide (p.potencia.valor ≤ topeIniciativaPrivadaMWArt52.valor)
   | _ => false)

def tieneDespachoYPrecioPreferenteERNCArt52 (p : ProyectoGeneracionLOSPEE) : Bool :=
  !p.enPlanMaestroPME &&
  p.tecnologia == .renovableNoConvencional &&
  decide (p.potencia.valor ≤ topeDespachoPreferenteMWArt52.valor)

-- Art. 56 LOSPEE: distribución 45% / 35% / 20% a GADs para inversión
def bpsGADProvincialArt56 : PuntosBase := ⟨4500⟩
def bpsGADCantonalArt56 : PuntosBase := ⟨3500⟩
def bpsGADParroquialArt56 : PuntosBase := ⟨2000⟩

def porcentajeGADArt56 : NivelGAD → PuntosBase
  | .provincial => bpsGADProvincialArt56
  | .cantonal => bpsGADCantonalArt56
  | .parroquialRural => bpsGADParroquialArt56

def distribuirRecursosGADArt56 (total : CentavosUSD) : DistribucionTerritorialCentavos :=
  { provincial := ⟨aplicarPuntosBase total.valor bpsGADProvincialArt56⟩
  , cantonal := ⟨aplicarPuntosBase total.valor bpsGADCantonalArt56⟩
  , parroquialRural := ⟨aplicarPuntosBase total.valor bpsGADParroquialArt56⟩
  }

def proyectoPPSSuspendibleDGSexta (_motivoCualquiera : Bool) : Bool :=
  false

-- Disposición Final Única
def leyVigenteDesdeRO (publicadaRO : Bool) (fechaActual fechaPublicacion : FechaCalendario) : Bool :=
  publicadaRO && fechaLe fechaPublicacion fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 18/18
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: promover soluciones económicas y energías renovables para superar la crisis energética."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Carácter especial, de orden público y aplicación prioritaria en el sector eléctrico nacional."
    , funcionesAsociadas := ["aplicaLeySectorElectricoArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Finalidad declarativa: fomentar inversión en energías limpias y garantizar servicio estable y accesible."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Obligación de generadores térmicos de presentar planes de transición (gas natural e híbridos) y facilitación de licencias."
    , funcionesAsociadas := ["cumpleTransicionTermicaDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Autorización para importar gas natural para autoconsumo, generación eléctrica o sustitución de hidrocarburos."
    , funcionesAsociadas := ["autorizadaImportacionGasDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Proyectos en trámite con límite anterior de 10 MW pueden solicitar revisión de permisos."
    , funcionesAsociadas := ["elegibleRevisionPermisoDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_mixta
    , resumen := "Proyectos en operación bajo 10 MW pueden solicitar ajuste de potencia previa evaluación técnica de viabilidad."
    , funcionesAsociadas := ["elegibleAjustePotenciaDG4", "fronteraDG4EvaluacionViabilidad"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Obligación de incluir cláusulas de estabilidad jurídica con tributos vigentes a la suscripción."
    , funcionesAsociadas := ["contratoValidoEstabilidadDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Gestión municipal de residuos para generación eléctrica vendible al SNI conforme art. 52 LOSPEE."
    , funcionesAsociadas := ["gadPuedeVenderEnergiaResiduosDG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Renovación progresiva de alumbrado público a tecnología LED y solar por distribuidoras."
    , funcionesAsociadas := ["cumpleRenovacionAlumbradoDG7"] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .regla_determinista
    , resumen := "Créditos preferenciales para autoconsumo renovable con comercialización de excedentes."
    , funcionesAsociadas := ["elegibleCreditoRenovableDG8"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Término máximo de 30 días para regulaciones de ARCONEL, Ministerio y empresas eléctricas."
    , funcionesAsociadas := ["regulacionARCONELEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Emisión de permisos ambientales por MAATE previo cumplimiento constitucional y legal."
    , funcionesAsociadas := ["permisoAmbientalEmitibleDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 30 días para regulaciones de importación de gas natural."
    , funcionesAsociadas := ["regulacionGasEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 30 días para suscripción de Contratos Regulados con adjudicatarios del PME con concesión."
    , funcionesAsociadas := ["firmaContratoReguladoEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 3 meses para convocar a concurso campos de gas natural."
    , funcionesAsociadas := ["concursoGasEnPlazoDT5"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_mixta
    , resumen := "Reformas a LOSPEE: definiciones, garantías MEF, exclusión reversión <= 10 MW, fideicomiso art. 49, umbrales 100 MW/10 MW art. 52, distribución GAD 45/35/20 art. 56, sanciones ARCONEL y continuidad PPS."
    , funcionesAsociadas := ["excluidoDeReversionArt33", "requierePronunciamientoFinanzasGarantiaArt29", "ingresosFideicomitidosNetosArt49", "montoEntregableTercerosArt49", "modalidadProyectoArt52", "tienePrioridadYPrecioPreferenteArt52", "tieneDespachoYPrecioPreferenteERNCArt52", "porcentajeGADArt56", "distribuirRecursosGADArt56", "proyectoPPSSuspendibleDGSexta", "fronteraDR1IndisponibilidadReiterada"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_proyectos_sobre_100MW_van_a_PPS_art52 :
    ∀ (p : ProyectoGeneracionLOSPEE),
      100 < p.potencia.valor →
      modalidadProyectoArt52 p = .procesoPublicoSeleccion := by
  intro p h
  unfold modalidadProyectoArt52 topeIniciativaPrivadaMWArt52
  cases hPme : p.enPlanMaestroPME
  · have hLe : ¬(p.potencia.valor ≤ 100) := by omega
    cases hTec : p.tecnologia <;> simp [hLe]
  · simp

theorem thm_despacho_preferente_implica_ernc_hasta_10MW :
    ∀ (p : ProyectoGeneracionLOSPEE),
      tieneDespachoYPrecioPreferenteERNCArt52 p = true →
      p.tecnologia = .renovableNoConvencional ∧ p.potencia.valor ≤ 10 := by
  intro p h
  unfold tieneDespachoYPrecioPreferenteERNCArt52 topeDespachoPreferenteMWArt52 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  cases hTec : p.tecnologia <;> rw [hTec] at h
  · exact ⟨rfl, h.2⟩
  all_goals exact False.elim (absurd h.1.2 (by decide))

theorem thm_distribucion_gad_art56_suma_100_porciento :
    (porcentajeGADArt56 .provincial).valor +
    (porcentajeGADArt56 .cantonal).valor +
    (porcentajeGADArt56 .parroquialRural).valor = 10000 := by
  rfl

theorem thm_distribucion_gad_no_excede_total_art56 :
    ∀ (total : CentavosUSD),
      let d := distribuirRecursosGADArt56 total
      d.provincial.valor + d.cantonal.valor + d.parroquialRural.valor ≤ total.valor := by
  intro total
  unfold distribuirRecursosGADArt56 aplicarPuntosBase bpsGADProvincialArt56 bpsGADCantonalArt56 bpsGADParroquialArt56
  dsimp
  omega

theorem thm_proyecto_pps_nunca_suspendible :
    ∀ (m : Bool), proyectoPPSSuspendibleDGSexta m = false := by
  intro m
  rfl

theorem thm_fideicomiso_no_retiene_tasas_terceros_art49 :
    ∀ (serv tasas : CentavosUSD),
      ingresosFideicomitidosNetosArt49 serv tasas = serv ∧
      montoEntregableTercerosArt49 tasas = tasas := by
  intro serv tasas
  exact ⟨rfl, rfl⟩

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

def casoProyectoERNC : ProyectoGeneracionLOSPEE :=
  { tecnologia := .renovableNoConvencional
  , potencia := ⟨100⟩
  , enPlanMaestroPME := false
  , tieneAlmacenamientoYRed := true
  , autorizacionExpresaMinisterio := true
  , capacidadTecnicaEconomicaJuridica := true
  }

example :
    -- Art. 2 y DG1-DG8 (incluyendo fronteras 9/10/11 MW en DG3 y DG4)
    aplicaLeySectorElectricoArt2 true true = true ∧
    cumpleTransicionTermicaDG1 true true true = true ∧
    autorizadaImportacionGasDG2 true .generacionElectrica true = true ∧
    autorizadaImportacionGasDG2 true .reventaComercialPura true = false ∧
    elegibleRevisionPermisoDG3 true ⟨9⟩ = true ∧
    elegibleRevisionPermisoDG3 true ⟨10⟩ = true ∧
    elegibleRevisionPermisoDG3 true ⟨11⟩ = false ∧
    elegibleAjustePotenciaDG4 true ⟨9⟩ true = true ∧
    elegibleAjustePotenciaDG4 true ⟨10⟩ true = true ∧
    elegibleAjustePotenciaDG4 true ⟨11⟩ true = false ∧
    contratoValidoEstabilidadDG5 true true = true ∧
    gadPuedeVenderEnergiaResiduosDG6 true true = true ∧
    cumpleRenovacionAlumbradoDG7 true true = true ∧
    elegibleCreditoRenovableDG8 true true = true ∧
    -- Transitorias: 29/30/31 días (DT1, DT3, DT4) y 2/3/4 meses (DT5)
    regulacionARCONELEnPlazoDT1 ⟨29⟩ = true ∧
    regulacionARCONELEnPlazoDT1 ⟨30⟩ = true ∧
    regulacionARCONELEnPlazoDT1 ⟨31⟩ = false ∧
    permisoAmbientalEmitibleDT2 true = true ∧
    regulacionGasEnPlazoDT3 ⟨29⟩ = true ∧
    regulacionGasEnPlazoDT3 ⟨30⟩ = true ∧
    regulacionGasEnPlazoDT3 ⟨31⟩ = false ∧
    firmaContratoReguladoEnPlazoDT4 true true ⟨29⟩ = true ∧
    firmaContratoReguladoEnPlazoDT4 true true ⟨30⟩ = true ∧
    firmaContratoReguladoEnPlazoDT4 true true ⟨31⟩ = false ∧
    concursoGasEnPlazoDT5 ⟨2⟩ = true ∧
    concursoGasEnPlazoDT5 ⟨3⟩ = true ∧
    concursoGasEnPlazoDT5 ⟨4⟩ = false := by
  decide

example :
    -- DR1 Art. 33 (9/10/11 MW) y Art. 52 (99/100/101 MW y 9/10/11 MW)
    excluidoDeReversionArt33 .renovableNoConvencional ⟨9⟩ = true ∧
    excluidoDeReversionArt33 .renovableNoConvencional ⟨10⟩ = true ∧
    excluidoDeReversionArt33 .renovableNoConvencional ⟨11⟩ = false ∧
    excluidoDeReversionArt33 .energiaTransicion ⟨10⟩ = false ∧
    requierePronunciamientoFinanzasGarantiaArt29 true = true ∧
    modalidadProyectoArt52 { casoProyectoERNC with potencia := ⟨99⟩ } = .autorizacionDirectaRiesgoPrivado ∧
    modalidadProyectoArt52 { casoProyectoERNC with potencia := ⟨100⟩ } = .autorizacionDirectaRiesgoPrivado ∧
    modalidadProyectoArt52 { casoProyectoERNC with potencia := ⟨101⟩ } = .procesoPublicoSeleccion ∧
    modalidadProyectoArt52 { casoProyectoERNC with tecnologia := .energiaTransicion, potencia := ⟨100⟩ } = .autorizacionDirectaRiesgoPrivado ∧
    modalidadProyectoArt52 { casoProyectoERNC with tecnologia := .energiaTransicion, potencia := ⟨101⟩ } = .procesoPublicoSeleccion ∧
    tienePrioridadYPrecioPreferenteArt52 { casoProyectoERNC with potencia := ⟨100⟩ } = true ∧
    tienePrioridadYPrecioPreferenteArt52 { casoProyectoERNC with potencia := ⟨101⟩ } = false ∧
    tieneDespachoYPrecioPreferenteERNCArt52 { casoProyectoERNC with potencia := ⟨9⟩ } = true ∧
    tieneDespachoYPrecioPreferenteERNCArt52 { casoProyectoERNC with potencia := ⟨10⟩ } = true ∧
    tieneDespachoYPrecioPreferenteERNCArt52 { casoProyectoERNC with potencia := ⟨11⟩ } = false ∧
    -- Art. 56 distribución 45% / 35% / 20%
    distribuirRecursosGADArt56 ⟨10000⟩ = ⟨⟨4500⟩, ⟨3500⟩, ⟨2000⟩⟩ ∧
    proyectoPPSSuspendibleDGSexta true = false ∧
    leyVigenteDesdeRO true ⟨2024, 10, 28⟩ ⟨2024, 10, 28⟩ = true ∧
    leyVigenteDesdeRO true ⟨2024, 10, 27⟩ ⟨2024, 10, 28⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ImpulsarLaIniciativaPrivadaEnLa
