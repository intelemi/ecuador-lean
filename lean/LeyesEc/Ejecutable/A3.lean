-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Ejecutable.Particion
import LeyesEc.Ejecutable.A3.CodigoCivil
import LeyesEc.Ejecutable.A3.CodigoComercio
import LeyesEc.Ejecutable.A3.LeyCompanias
import LeyesEc.Ejecutable.A3.ContratacionCompetencia
import LeyesEc.Ejecutable.A3.LeyesEspecialesA3
import LeyesEc.Ejecutable.A3.Normas01
import LeyesEc.Ejecutable.A3.Normas02
import LeyesEc.Ejecutable.A3.Normas03
import LeyesEc.Ejecutable.A3.Normas04
import LeyesEc.Ejecutable.A3.Normas05
import LeyesEc.Ejecutable.A3.Normas06

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A3

open LeyesEc.Ejecutable
open LeyesEc.Ejecutable.A3.CodigoCivil

def modelosA3 : List ModeloNorma :=
  Normas01.modelosShard01 ++
  Normas02.modelosShard02 ++
  Normas03.modelosShard03 ++
  Normas04.modelosShard04 ++
  Normas05.modelosShard05 ++
  Normas06.modelosShard06

def buscarModeloA3 (slug : String) : Option ModeloNorma :=
  modelosA3.find? (fun m => m.slug == slug)

def resumenUnidadesA3 : ResumenUnidadesArea :=
  resumenDeModelos modelosA3

/-- Trazabilidad exacta por tipo societario (P2-01). -/
def trazaSociosPorTipo : LeyCompanias.TipoSociedadA3 → Trazabilidad
  | .ciaLtda => ⟨LeyCompanias.slugLC, "art-95"⟩
  | .sociedadAnonima => ⟨LeyCompanias.slugLC, "art-143"⟩
  | .sas => ⟨LeyCompanias.slugLC, "art-317-innum-2"⟩
  | .eurl => ⟨LeyCompanias.slugEURL, "art-4"⟩

def trazaQuorumPorTipo : LeyCompanias.TipoJuntaLC → Trazabilidad
  | .ciaLtda => ⟨LeyCompanias.slugLC, "art-116"⟩
  | .saOrdinaria => ⟨LeyCompanias.slugLC, "art-237"⟩
  | .saEspecialArt240 => ⟨LeyCompanias.slugLC, "art-240"⟩
  | .sasOrdinaria => ⟨LeyCompanias.slugLC, "art-317-innum-37"⟩

/-- Despachador profundo de Área 3: evalúa casos tipados contra los 5 motores de dominio
    con trazabilidad exacta a `(slug, articulo_id)` y abstención L4 en los hallazgos
    recalificados (`EA05`–`EA07`) o cuando faltan presupuestos normativos decisivos. -/
inductive ConsultaProfundaA3 where
  | ccLesionEnorme (precioCtv justoPrecioCtv : Nat) (esBienInmueble esVentaJudicial : Bool)
  | ccPruebaTestimonial (caso : CodigoCivil.CasoPruebaTestimonialCC)
  | ccPrescripcionAdq (tipo : CodigoCivil.TipoPrescripcionAdqCC) (fInicio fActual : FechaCivil) (diasAusente : Nat)
  | ccomFacturaAceptacionTacita (recepcionAcreditada : Bool) (diasCompletos : Nat) (huboReclamoValido : Bool)
  | ccomPrescripcion (caso : CodigoComercio.CasoPrescripcionCCom)
  | ccomCaducidadSeguro (mod : CodigoComercio.ModalidadSeguroCaducidad) (fUltimoPago fActual : FechaCivil)
  | lcQuorumInstalacion (tj : LeyCompanias.TipoJuntaLC) (conv presenteBase totalBase : Nat) (habilitado : Bool) (sinRefuerzoEst : Option Bool)
  | lcNumeroSocios (tipo : LeyCompanias.TipoSociedadA3) (n : Nat)
  | lcCapitalInicial (caso : LeyCompanias.CasoCapitalInicialA3)
  | losncpMultaRetencionArt114 (valorRetenidoCtv sbuCtv : Nat)
  | losncpModificacionesObra (compPct difPct ordPct : Nat) (informeCGE : Bool)
  | loepsExcedentesArt54 (tipo : ContratacionCompetencia.TipoCooperativaLOEPS) (reservaPct sepsPct : Nat)
  | calidadReincidencia (ev : LeyesEspecialesA3.EventoReincidenciaCalidad)
  | inquilinatoPrescripcionExceso (canonSucres : Nat) (fInicio fActual : FechaCivil)
  | coescciConvenioPago (montoAdeudadoCtv : Nat) (esPersonaProtegida : Bool)
  deriving Repr, DecidableEq, BEq

def evaluarProfundoA3 : ConsultaProfundaA3 → Veredicto
  | .ccLesionEnorme precio jp inmu jud =>
      let tr := ⟨CodigoCivil.slugCC, "art-1829"⟩
      match CodigoCivil.evaluarLesionEnormeCC precio jp inmu jud with
      | .noAplicaArt1831 => .noAplica ⟨CodigoCivil.slugCC, "art-1831"⟩
      | .justoPrecioInvalido => .indeterminadoL4 tr "justo_precio_cero_invalido"
      | .lesionVendedor => .incumple tr "cc_art1829_lesion_enorme_vendedor"
      | .lesionComprador => .incumple tr "cc_art1829_lesion_enorme_comprador"
      | .sinLesionEnorme => .cumple tr "cc_art1829_sin_lesion_enorme"
  | .ccPruebaTestimonial c =>
      let tr := ⟨CodigoCivil.slugCC, "art-1725"⟩
      match CodigoCivil.evaluarPruebaTestimonialCC c with
      | some true => .cumple tr "cc_arts1725_1728_prueba_testimonial_admisible"
      | some false => .incumple tr "cc_arts1725_1728_prueba_testimonial_inadmisible"
      | none => .indeterminadoL4 tr "excepcion_codigo_especial_desconocida"
  | .ccPrescripcionAdq tipo f1 f2 daus =>
      let tr := ⟨CodigoCivil.slugCC, "art-2408"⟩
      match CodigoCivil.cumplePrescripcionAdqCivil tipo f1 f2 daus with
      | some true => .cumple tr "cc_prescripcion_adquisitiva_cumplida"
      | some false => .incumple tr "cc_prescripcion_adquisitiva_no_cumplida"
      | none => .indeterminadoL4 tr "fechas_civiles_o_ausencia_invalidas"
  | .ccomFacturaAceptacionTacita rec d recl =>
      let tr := ⟨CodigoComercio.slugCCom, "art-202"⟩
      match CodigoComercio.facturaAceptadaTacitamenteCCom rec d recl with
      | some true => .cumple tr "ccom_art202_factura_aceptada_tacitamente"
      | some false => .noAplica tr
      | none => .indeterminadoL4 tr "recepcion_o_notificacion_no_acreditada"
  | .ccomPrescripcion c =>
      let tr := ⟨CodigoComercio.slugCCom, "art-293"⟩
      match CodigoComercio.evaluarPrescripcionCCom c with
      | some true => .incumple tr "ccom_accion_prescrita"
      | some false => .cumple tr "ccom_accion_vigente_o_no_opuesta"
      | none => .indeterminadoL4 tr "faltan_premisas_interrupcion_impedimento_o_fechas"
  | .ccomCaducidadSeguro mod f1 f2 =>
      let tr := ⟨CodigoComercio.slugCCom, "art-780"⟩
      match CodigoComercio.evaluarCaducidadSeguroCCom mod f1 f2 with
      | some true => .incumple tr "ccom_seguro_caducado"
      | some false => .cumple tr "ccom_seguro_vigente"
      | none => .indeterminadoL4 tr "regimen_especial_salud_o_fechas_invalidas"
  | .lcQuorumInstalacion tj conv pres tot hab sinRef =>
      let tr := trazaQuorumPorTipo tj
      match LeyCompanias.quorumInstalacionLegalSupletorio tj conv pres tot hab sinRef with
      | some true => .cumple tr "lc_quorum_instalacion_valido"
      | some false => .incumple tr "lc_quorum_insuficiente"
      | none => .indeterminadoL4 tr "requiere_verificar_quorum_estatutario_reforzado"
  | .lcNumeroSocios tipo n =>
      let tr := trazaSociosPorTipo tipo
      if LeyCompanias.numeroSociosValido tipo n then
        .cumple tr "numero_socios_valido"
      else
        .incumple tr "numero_socios_fuera_rango"
  | .lcCapitalInicial c =>
      let tr := match c.tipo with
        | .ciaLtda => ⟨LeyCompanias.slugLC, "art-102"⟩
        | .sociedadAnonima => ⟨LeyCompanias.slugLC, "art-147"⟩
        | .sas => ⟨LeyCompanias.slugLC, "art-317-innum-17"⟩
        | .eurl => ⟨LeyCompanias.slugEURL, "art-20"⟩
      if LeyCompanias.capitalInicialValido c then
        .cumple tr "capital_inicial_valido"
      else
        .incumple tr "capital_inicial_invalido"
  | .losncpMultaRetencionArt114 valRet sbu =>
      let tr := ⟨ContratacionCompetencia.slugLOSNCP, "art-114"⟩
      if sbu == 0 || valRet == 0 then
        .indeterminadoL4 tr "parametro_sbu_o_valor_retenido_invalido_cero"
      else if ContratacionCompetencia.rangoMultaArt114LOSNCPNoVacio valRet sbu then
        .sancion tr (Int.ofNat (10 * sbu)) (Int.ofNat (valRet / 10))
      else
        .indeterminadoL4 tr "EA05_inviabilidad_condicionada_intervalo_10SBU_10pct"
  | .losncpModificacionesObra c d o inf =>
      let tr := ⟨ContratacionCompetencia.slugLOSNCP, "art-101"⟩
      match ContratacionCompetencia.evaluarModificacionesObraLOSNCP c d o inf with
      | .valida => .cumple tr "losncp_art101_modificaciones_dentro_tope"
      | .invalida => .incumple tr "losncp_art101_excede_tope_modificaciones"
      | .indeterminadoSublimitesExcepcionalL4 =>
          .indeterminadoL4 tr "losncp_art101_103_composicion_excepcional_requiere_interpretacion"
  | .loepsExcedentesArt54 tipo res seps =>
      let tr := ⟨ContratacionCompetencia.slugLOEPS, "art-54"⟩
      match ContratacionCompetencia.distribucionExcedentesLOEPS tipo res seps with
      | none => .noAplica tr
      | some true => .cumple tr "loeps_art54_distribucion_valida_100pct"
      | some false => .incumple tr "loeps_art54_distribucion_invalida"
  | .calidadReincidencia ev =>
      let tr := ⟨LeyesEspecialesA3.slugCalidad, "art-56"⟩
      if !LeyesEspecialesA3.eventoCalidadValido ev then
        .indeterminadoL4 tr "fechas_sancion_no_ordenadas_o_invalidas"
      else
        let r56 := LeyesEspecialesA3.esReincidenteCalidadArt56 ev
        let r56i3 := LeyesEspecialesA3.esReincidenteCalidadArt56i3 ev
        if r56 != r56i3 then
          .indeterminadoL4 tr "EA06_divergencia_criterios_reincidencia_art56_vs_art56i3"
        else if r56 then
          .incumple tr "calidad_reincidente_consensuado"
        else
          .cumple tr "calidad_no_reincidente_consensuado"
  | .inquilinatoPrescripcionExceso canonSucres f1 f2 =>
      let tr := ⟨LeyesEspecialesA3.slugInquilinato, "art-19"⟩
      match LeyesEspecialesA3.prescritoInquilinatoArt19Fecha f1 f2,
            LeyesEspecialesA3.prescritoInquilinatoArt50Fecha canonSucres f1 f2 with
      | some p19, some p50 =>
          if p19 != p50 then
            .indeterminadoL4 tr "EA07_solapamiento_aparente_art19_2anios_vs_art50_6meses"
          else if p19 then
            .incumple tr "inquilinato_accion_prescrita_consensuada"
          else
            .cumple tr "inquilinato_accion_vigente_consensuada"
      | _, _ => .indeterminadoL4 tr "fechas_civiles_invalidas"
  | .coescciConvenioPago monto prot =>
      let tr := ⟨LeyesEspecialesA3.slugCOESCCI, "art-32-4"⟩
      match LeyesEspecialesA3.plazoConvenioCOESCCIMeses monto prot with
      | some m => .plazo tr m .calendario .meses
      | none => .noAplica tr

theorem a3_total_normas : modelosA3.length = 37 := by
  decide +kernel

theorem a3_cobertura_100 :
    modelosA3.map ModeloNorma.slug = slugsDeArea .a3SocietarioMercantilCivil := by
  decide +kernel

theorem a3_fidelidad_corpus_todas :
    Normas01.shard01FielAlCorpus = true ∧
    Normas02.shard02FielAlCorpus = true ∧
    Normas03.shard03FielAlCorpus = true ∧
    Normas04.shard04FielAlCorpus = true ∧
    Normas05.shard05FielAlCorpus = true ∧
    Normas06.shard06FielAlCorpus = true := by
  exact ⟨Normas01.shard01_fiel_al_corpus, Normas02.shard02_fiel_al_corpus, Normas03.shard03_fiel_al_corpus, Normas04.shard04_fiel_al_corpus, Normas05.shard05_fiel_al_corpus, Normas06.shard06_fiel_al_corpus⟩

theorem a3_balance_unidades_global :
    resumenUnidadesA3 =
      { totalCorpus := 7033
        totalVigentes := 6840
        ejecutables := 1936
        l4 := 4615
        estructurales := 289
        totalReglas := 2456
        reglasDirectas := 1124
        reglasContextuales := 1332 } := by
  decide +kernel

theorem a3_troncales_presentes :
    (buscarModeloA3 CodigoCivil.slugCC).isSome = true ∧
    (buscarModeloA3 CodigoComercio.slugCCom).isSome = true ∧
    (buscarModeloA3 LeyCompanias.slugLC).isSome = true ∧
    (buscarModeloA3 ContratacionCompetencia.slugLOSNCP).isSome = true ∧
    (buscarModeloA3 ContratacionCompetencia.slugLOEPS).isSome = true ∧
    (buscarModeloA3 LeyesEspecialesA3.slugCalidad).isSome = true ∧
    (buscarModeloA3 LeyesEspecialesA3.slugInquilinato).isSome = true ∧
    (buscarModeloA3 LeyesEspecialesA3.slugCOESCCI).isSome = true := by
  decide +kernel

/-- Escenarios EA05, EA06, EA07 y regresiones P0 en el despachador profundo. -/
theorem a3_despachador_ea05_ea06_ea07_y_p0 :
    evaluarProfundoA3 (.losncpMultaRetencionArt114 1000000 46000) =
      .indeterminadoL4 ⟨ContratacionCompetencia.slugLOSNCP, "art-114"⟩
        "EA05_inviabilidad_condicionada_intervalo_10SBU_10pct" ∧
    evaluarProfundoA3 (.losncpMultaRetencionArt114 1000000 0) =
      .indeterminadoL4 ⟨ContratacionCompetencia.slugLOSNCP, "art-114"⟩
        "parametro_sbu_o_valor_retenido_invalido_cero" ∧
    evaluarProfundoA3 (.losncpMultaRetencionArt114 5000000 46000) =
      .sancion ⟨ContratacionCompetencia.slugLOSNCP, "art-114"⟩ 460000 500000 ∧
    evaluarProfundoA3 (.calidadReincidencia ⟨⟨2025, 11, 1⟩, ⟨2026, 2, 1⟩, true, true⟩) =
      .indeterminadoL4 ⟨LeyesEspecialesA3.slugCalidad, "art-56"⟩
        "EA06_divergencia_criterios_reincidencia_art56_vs_art56i3" ∧
    evaluarProfundoA3 (.calidadReincidencia ⟨⟨2026, 2, 1⟩, ⟨2026, 5, 1⟩, true, false⟩) =
      .indeterminadoL4 ⟨LeyesEspecialesA3.slugCalidad, "art-56"⟩
        "EA06_divergencia_criterios_reincidencia_art56_vs_art56i3" ∧
    evaluarProfundoA3 (.inquilinatoPrescripcionExceso 7500000 ⟨2025, 1, 15⟩ ⟨2026, 1, 15⟩) =
      .indeterminadoL4 ⟨LeyesEspecialesA3.slugInquilinato, "art-19"⟩
        "EA07_solapamiento_aparente_art19_2anios_vs_art50_6meses" ∧
    evaluarProfundoA3 (.loepsExcedentesArt54 .ahorroYCreditoCOAC 30 5) =
      .noAplica ⟨ContratacionCompetencia.slugLOEPS, "art-54"⟩ ∧
    evaluarProfundoA3 (.coescciConvenioPago 5500001 true) =
      .plazo ⟨LeyesEspecialesA3.slugCOESCCI, "art-32-4"⟩ 360 .calendario .meses ∧
    evaluarProfundoA3 (.losncpModificacionesObra 0 0 35 true) =
      .indeterminadoL4 ⟨ContratacionCompetencia.slugLOSNCP, "art-101"⟩
        "losncp_art101_103_composicion_excepcional_requiere_interpretacion" := by
  decide +kernel

-- Regresiones P0-01: CC arts. 1709, 1855 y 1971 abstienen L4 en el evaluador genérico (nunca .cumple)
theorem a3_regresion_p0_01_cc_1709_1855_1971 :
    let r1709 := evaluarNorma Normas01.modelo_codigo_civil
      { filtroArticulo := some "art-1709", plazoCantidad := some 16, unidadPlazo := .anios }
    let r1855 := evaluarNorma Normas01.modelo_codigo_civil
      { filtroArticulo := some "art-1855", plazoCantidad := some 10, unidadPlazo := .dias }
    let r1971 := evaluarNorma Normas01.modelo_codigo_civil
      { filtroArticulo := some "art-1971", plazoCantidad := some 4, unidadPlazo := .meses }
    r1709.length > 0 ∧ r1709.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true ∧
    r1855.length > 0 ∧ r1855.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true ∧
    r1971.length > 0 ∧ r1971.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true := by
  decide +kernel

theorem a3_eval_cc_art1_l4 :
    evaluarNorma Normas01.modelo_codigo_civil { filtroArticulo := some "art-1" } =
      [.indeterminadoL4 ⟨"codigo-civil", "art-1"⟩ "principio_abierto_o_declarativo_L4"] := by
  decide +kernel

theorem a3_eval_losncp_art114_contextual :
    let res := evaluarNorma Normas05.modelo_ley_organica_del_sistema_nacional_de_contratacion_publica
      { filtroArticulo := some "art-114" }
    res.length > 0 ∧
    res.all (fun v =>
      match v with
      | .indeterminadoL4 tr _ => tr == ⟨"ley-organica-del-sistema-nacional-de-contratacion-publica", "art-114"⟩
      | _ => false) = true := by
  decide +kernel

theorem a3_eval_calidad_art56_contextual :
    let res := evaluarNorma Normas04.modelo_ley_del_sistema_ecuatoriano_de_la_calidad
      { filtroArticulo := some "art-56" }
    res.length > 0 ∧
    res.all (fun v =>
      match v with
      | .indeterminadoL4 tr _ => tr == ⟨"ley-del-sistema-ecuatoriano-de-la-calidad", "art-56"⟩
      | _ => false) = true := by
  decide +kernel

end LeyesEc.Ejecutable.A3
